"""Call admission policies for identical shaped sources."""
from dataclasses import dataclass
from enum import Enum
from functools import lru_cache
import math

import numpy as np
from scipy.optimize import brentq, minimize_scalar
from scipy.special import logsumexp


class Policy(str, Enum):
    PEAK = "P1"
    TOKEN_BUCKET = "P2"
    STATISTICAL = "P3"


class BufferedBound:
    """Chernoff/union bound for the iid-slot surrogate of shaped traffic."""

    def __init__(self, slot_bytes, slot_packets, slot_seconds, capacity):
        slot_bytes = np.asarray(slot_bytes)
        slot_packets = np.asarray(slot_packets)
        if (slot_bytes.ndim != 1 or slot_bytes.shape != slot_packets.shape
                or np.any(slot_bytes < 0) or np.any(slot_packets < 0)
                or slot_packets.sum() <= 0):
            raise ValueError("Calibration requires nonnegative slot totals and some packets")
        sizes, index, counts = np.unique(slot_bytes, return_inverse=True, return_counts=True)
        weights = np.bincount(index, weights=slot_packets)
        self.sizes = sizes / 1024  # optimize with theta measured in inverse KiB
        self.log_prob = np.log(counts / counts.sum())
        self.tagged = weights > 0
        self.log_tagged = np.log(weights[self.tagged] / weights.sum())
        self.mean = float(slot_bytes.mean())
        self.service = capacity * slot_seconds
        self.max_stable = math.ceil(self.service / self.mean) - 1
        self._limits = {}

    def _log_mgf(self, theta, tagged=False):
        if tagged:
            return float(logsumexp(theta * self.sizes[self.tagged] + self.log_tagged))
        return float(logsumexp(theta * self.sizes + self.log_prob))

    def _log_ratio(self, theta, n):
        return n * self._log_mgf(theta) - theta * self.service / 1024

    def _limit(self, n):
        if n not in self._limits:
            upper = 64.0  # finite search cap in inverse KiB
            if self._log_ratio(upper, n) >= 0:
                upper = brentq(lambda theta: self._log_ratio(theta, n),
                               1e-10, upper)
            self._limits[n] = upper
        return self._limits[n]

    @lru_cache(maxsize=4096)
    def bound(self, n, threshold, packet=True):
        """Bounds P(loss) or virtual occupancy at a uniformly sampled time."""
        if n == 0:
            return 0.0
        if n > self.max_stable:
            return 1.0

        def log_bound(theta):
            log_m = self._log_mgf(theta)
            log_a = n * log_m
            log_r = log_a - theta * self.service / 1024
            if log_r >= 0:
                return math.inf
            # m=1 pays zero service. For m>=2, the endpoint
            # slots may be partial, so only m-2 full slots count.
            log_base = (-theta * threshold / 1024 + log_a
                        + np.logaddexp(0.0, log_a - math.log(-math.expm1(log_r))))
            return log_base + (self._log_mgf(theta, tagged=True) - log_m if packet else 0)

        limit = self._limit(n)
        if limit <= 1e-10:
            return 1.0
        optimum = minimize_scalar(log_bound, bounds=(1e-10, limit),
                                  method="bounded", options={"xatol": 1e-9})
        return math.exp(min(0.0, optimum.fun, log_bound(limit)))


@dataclass(frozen=True)
class AdmissionControl:
    capacity: float
    buffer: int
    peak: float
    rho: float
    burst: int
    statistical: BufferedBound

    def allows(self, policy, population, epsilon):
        """Check total population including proposed call."""
        policy = Policy(policy)
        if population < 0 or not 0 < epsilon < 1:
            raise ValueError("Population must be nonnegative and epsilon between 0 and 1")
        if policy is Policy.PEAK:
            return population * self.peak <= self.capacity
        if policy is Policy.TOKEN_BUCKET:
            return (population * self.rho <= self.capacity
                    and population * self.burst <= self.buffer)
        return self.statistical.bound(population, self.buffer) < epsilon

    def maximum(self, policy, epsilon):
        population = 0
        while self.allows(policy, population + 1, epsilon):
            population += 1
        return population
