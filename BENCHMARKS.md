# Benchmarks

This project includes benchmark results comparing:

- Vanilla Raspberry Pi OS kernel
- PREEMPT_RT kernel
- Xenomai 4 / EVL kernel

The benchmark method uses:

- cyclictest
- stress-ng
- Scheduling policies: FIFO, RR, and OTHER
- Two conditions: without stress and with stress

## Important limitation

The current benchmark uses Linux user-space cyclictest.

This is useful for comparison with Vanilla and PREEMPT_RT under the same method, but it is not a pure EVL out-of-band benchmark.

A future version should add native EVL latency tests.

## Summary file

The numeric results are stored in:

benchmarks/summary.csv

## Main observations

In the tested setup:

- PREEMPT_RT gave the best worst-case latency under stress for real-time policies.
- Xenomai 4 / EVL booted and worked correctly on Raspberry Pi 5.
- Xenomai 4 / EVL showed good results without stress.
- Under Linux-side cyclictest, Xenomai 4 / EVL had higher maximum latency under stress than PREEMPT_RT.
- A complete Xenomai 4 / EVL evaluation should include native EVL tests.