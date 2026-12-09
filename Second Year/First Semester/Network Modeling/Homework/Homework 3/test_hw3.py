"""Regression cases for the new link, packet identity and CAC policies."""
import itertools
import unittest

from cac import AdmissionControl, BufferedBound, Policy
from experiments import Call, multiplex
import link
import shaper


class LinkTests(unittest.TestCase):
    def test_fifo_byte_capacity_ties_and_window_clipping(self):
        arrivals = [(0.0, 1, 1, 2), (0.0, 2, 1, 2),
                    (0.25, 1, 2, 1), (1.0, 1, 3, 2)]
        packets = []
        result = link.simulate(arrivals, 2, 2, 0.25, 2.5,
                               lambda *row: packets.append(row))
        self.assertEqual(result.offered, 2)
        self.assertEqual(result.dropped, 1)
        self.assertEqual(result.busy_seconds, 2.25)
        self.assertEqual(result.occupancy_seconds, {2: 1.75, 0: 0.5})
        self.assertEqual(result.delays, [2.0])
        self.assertEqual([row[4] for row in packets],
                         ["delivered", "delivered", "link_overflow", "delivered"])
        self.assertEqual([row[5] for row in packets], [0.0, 1.0, None, 2.0])

    def test_zero_buffer_and_call_identity(self):
        call = Call([], shaper.Result([(1, 1.0, 2), (2, 2.0, 2)], [], [], [], 0, 0))
        arrivals = list(multiplex([call, call]))
        self.assertEqual([(cid, pid) for _, cid, pid, _ in arrivals],
                         [(1, 1), (2, 1), (1, 2), (2, 2)])
        finite = link.simulate(arrivals, 2, 0, 0, 3)
        virtual = link.simulate(arrivals, 2, None, 0, 3)
        self.assertEqual(finite.dropped, 2)
        self.assertEqual(virtual.dropped, 0)
        self.assertEqual(finite.occupancy_seconds, {0: 3})
        self.assertEqual(virtual.occupancy_seconds, {0: 1, 2: 1, 4: 1})


class AdmissionTests(unittest.TestCase):
    def test_policy_limits_including_equality(self):
        statistical = BufferedBound([0, 10], [0, 1], 1, 20)
        cac = AdmissionControl(20, 6, 10, 5, 3, statistical)
        self.assertEqual(cac.maximum(Policy.PEAK, 0.01), 2)
        self.assertEqual(cac.maximum(Policy.TOKEN_BUCKET, 0.01), 2)
        n = cac.maximum(Policy.STATISTICAL, 0.01)
        self.assertTrue(cac.allows(Policy.STATISTICAL, n, 0.01))
        self.assertFalse(cac.allows(Policy.STATISTICAL, n + 1, 0.01))

    def test_bound_covers_exact_finite_slot_tail(self):
        # Each call offers 0 or 10 bytes with equal probability in each slot.
        bound = BufferedBound([0, 10], [0, 1], 1, 16)
        time_hits = packet_hits = total_packets = 0
        for draws in itertools.product((0, 1), repeat=12):
            boundary = 0
            for i in range(0, 12, 2):
                count = draws[i] + draws[i + 1]
                envelope = boundary + 10 * count
                boundary = max(0, boundary - 16) + 10 * count
            time_hits += envelope > 55
            packet_hits += count * (envelope > 55)
            total_packets += count
        self.assertGreaterEqual(bound.bound(2, 55, packet=False), time_hits / 4096)
        self.assertGreaterEqual(bound.bound(2, 55), packet_hits / total_packets)
        self.assertGreater(bound.bound(2, 55), bound.bound(2, 55, packet=False))
        self.assertLess(bound.bound(2, 60), bound.bound(2, 55))


if __name__ == "__main__":
    unittest.main()
