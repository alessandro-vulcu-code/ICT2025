"""Simulated-time byte-capacity FIFO with non-preemptive packet service."""
from collections import defaultdict, deque
from dataclasses import dataclass, field
import math


@dataclass
class LinkResult:
    offered: int = 0
    dropped: int = 0
    busy_seconds: float = 0.0
    delays: list = field(default_factory=list)
    occupancy_seconds: dict = field(default_factory=lambda: defaultdict(float))
    max_waiting: int = 0


def simulate(arrivals, capacity, buffer, start, stop, record=None):
    """Read sorted (time, call ID, packet ID, bytes) and measure [start, stop).

    A service start frees waiting space before arrivals at the same clock time.
    The queue excludes the packet in service. Set buffer=None for a virtual
    infinite queue. The optional record callback receives each packet outcome.
    """
    if not math.isfinite(capacity) or capacity <= 0 or not 0 <= start < stop:
        raise ValueError("Require a positive link rate and an ordered measurement interval")
    if buffer is not None and (not isinstance(buffer, int) or buffer < 0):
        raise ValueError("Buffer must be a nonnegative byte count or None")
    result = LinkResult()
    pending_starts = deque()
    used, clock, last_finish = 0, 0.0, 0.0

    def account_until(now):
        nonlocal clock
        duration = min(now, stop) - max(clock, start)
        if duration > 0:
            result.occupancy_seconds[used] += duration
            result.max_waiting = max(result.max_waiting, used)
        clock = now

    for at, cid, pid, length in arrivals:
        while pending_starts and pending_starts[0][0] <= at:
            service_start, size = pending_starts.popleft()
            account_until(service_start)
            used -= size
        account_until(at)
        measured = start <= at < stop
        result.offered += measured
        service_start = max(at, last_finish)
        if service_start > at and buffer is not None and used + length > buffer:
            result.dropped += measured
            if record is not None:
                record(at, cid, pid, length, "link_overflow", None, None)
            continue
        last_finish = service_start + length / capacity
        if service_start > at:
            pending_starts.append((service_start, length))
            used += length
        result.busy_seconds += max(0.0, min(stop, last_finish) - max(start, service_start))
        if measured:
            result.delays.append(last_finish - at)
            result.max_waiting = max(result.max_waiting, used)
        if record is not None:
            record(at, cid, pid, length, "delivered", service_start, last_finish)
    while pending_starts and pending_starts[0][0] <= stop:
        service_start, size = pending_starts.popleft()
        account_until(service_start)
        used -= size
    account_until(stop)
    return result
