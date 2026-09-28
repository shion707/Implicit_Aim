# Implicit aiming: data and analysis

Data and code for Wang, Lam, Taylor & Ivry, *Implicit sensorimotor adaptation comprises distinct mechanisms for action selection and execution*.

## How to run

Requires MATLAB with the Statistics and Machine Learning Toolbox (tested with R2022b and later versions). Open MATLAB in this folder and run:

```matlab
figures_and_stats
```

The script draws figures and prints the statistics computed from these data. 

## Files

| File | Contents |
|---|---|
| `figures_and_stats.m` | Draws the figures and computes the statistics |
| `data_Exp1.mat` | Experiment 1 |
| `data_Exp2.mat` | Experiment 2 (internal- and external-prime groups) |
| `data_Exp3.mat` | Experiment 3 (delayed and clamp groups) |
| `data_Exp4.mat` | Experiment 4 (delayed and clamp groups) |
| `data_ExpS1.mat` | Experiment S1 (delayed-clamp control) |
| `data_ExpS2.mat` | Experiment S2 (generalization control) |
| `data_ExpS3.mat` | Experiment S3 (long-baseline version of Exp 4) |
| `S1_Data.xlsx` | S1 Data: individual participant values underlying Figs 2B, 2E, 4B, 4D, 4E, S1D, S2A, S2B, S5B, S5D and S6, with the formulas for the plotted means and error bars |

## Conventions

- Hand angles are in degrees. Positive values mean the hand moved opposite to the perturbation.
- Reaction times (`rt`) are in seconds.
- In trial-by-trial matrices, rows are trials and columns are participants.
- In summary matrices, rows are participants and columns are blocks, breaks or targets.
- Variable names ending in `Int`/`Ext` refer to the internal/external-prime groups. Names ending in `Delayed`/`Clamp` refer to the delayed-feedback/clamped-feedback groups.

## Variables

**Exp 1, Exp 2, Exp S1**
- `hand`, `rt`: trial-by-trial data for the gradual-rotation phase. Row 1 is trial 121 (`firstTrial`, Exp 1 file).
- `rotation`: rotation size on each trial (Exp 1 file).
- `aftereffect`: mean of the first five trials in each of the three no-feedback blocks (P1–P3).
- `aftereffectDemo`: aftereffect in the two demonstration probe blocks (Exp 1).
- `trainError`, `hitRate`: training error (°) and hit rate (%) for the three training blocks (Exp 1 and Exp 2).
- `decayRate`: 1000 bootstrap estimates of the forgetting rate (Exp 1 and Exp 2).

The Exp S1 file holds only `hand`, `rt` and `aftereffect`.

**Exp 3**
- `hand…`, `rt…`: trial-by-trial data (630 trials).
- `cycle…`: hand angle averaged within 6-trial cycles.
- `decayRate`: 1000 bootstrap estimates of the forgetting rate.

**Exp 4 and Exp S3**
- `hand…`: trial-by-trial data.
- `rtDelayed`: trial-by-trial reaction times of the delayed-feedback group (none are included for the clamp groups).
- `breaks`: the trials after which each 1-minute break occurred (Exp 4).
- `pre…`: mean of the four trials before each break (Exp 4).
- `post1…`, `post2…`: the first and second trials after each break (Exp 4).
- `drop…`: pre-break minus first post-break trial.
- `decayRate`: 1000 bootstrap estimates of the forgetting rate (Exp 4).

**Exp S2**
- `hand`, `rt`: trial-by-trial data.
- `generalise`: aftereffect at the left, center (training) and right targets.
