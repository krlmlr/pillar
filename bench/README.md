# Benchmarks

`cases.R` has a set of named cases that cover the printing of data frames and columns.
The workflow `bench.yaml` runs them on every pull request that touches the code, whichever branch it is based on.

- `head` is the pull request merged into its base branch.
- `base` is what the pull request builds on, including the pull requests below it in a stack. Changes are marked against it.
- `main` is the merge base with the `main` branch, and is there only if it differs from `base`.
  A stacked pull request then shows its own effect and that of the whole stack.

After a push to `main`, the benchmarks compare with the commit before.
A manual run takes any two refs, a regular expression for the cases, and the number of rounds.

## Reading the result

Each version is installed into a library of its own, and runs in a fresh process in each round, in alternating order.
Within a process, each case runs in two passes, and the lower quartile of its times counts, because disturbances only add time.
Ratios are formed within a round.
The summary shows their geometric mean with a 95% t interval, and their range over the rounds.

A case is marked as slower or faster if the interval excludes 1 and the ratio is beyond 5%.
With this many cases, one can still be marked by chance, so repeat the run before acting on a single small change.
A slower case does not fail the job.
A case or a process that fails with `head` does.
Failures of `base` and `main` are only reported, and a case that never ran with `base` because it failed there counts as new.
A version that takes longer than five minutes for a round is not started again, and the rounds so far count.
A version that does not install fails the job, because there is nothing to compare then.

Each case also saves its output, with warnings and messages.
The summary lists the cases where this differs between `base` and `head`, and says for how many cases it could compare.

## Running the scripts

Run these from the top level of the package.

```sh
# Compare two commits, optionally with the number of rounds and a regular expression for the cases
Rscript bench/install.R /tmp/libs base=main head=HEAD
Rscript bench/run.R /tmp/libs /tmp/bench-out 8 "^shaft"

# Profile the cases, optionally only some of them, and with a version from such a library
Rscript bench/profile.R /tmp/profile "print: mixed" /tmp/libs/head

# Measure which lines of R/ the cases run, needs covr
Rscript bench/coverage.R /tmp/coverage.txt
```

`install.R` uses commits, so commit a change before measuring it.
`run.R` calls `measure.R`, which times all cases in one process.
Leave the machine alone meanwhile.

## Adding a case

- Use exported functions only, because the cases also run with older versions of pillar.
- Draw random numbers at the top of `cases.R` and not in the case.
- Do not use tibble, or packages that import it, such as bench and touchstone.
  tibble imports pillar, so it would have to run with each version that is measured, and its own version would add to the noise.
  The cases use plain data frames of class `"tbl"`, which go through the same methods in pillar.
