# Fine-Tuning: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for adapting a small language model to your own sourced data, and for showing whether the adaptation
helped. It covers the data record, a held-out test, a comparison with the unadapted model and a screen for memorised text. It does not claim that a small model is as capable as a large one.

## The method

Work through the steps in order. A run that skips the held-out test or the screen is recorded as an experiment, not as a
result.

## 1. Define the task and the accepted failure

Write the task in one sentence, the inputs and outputs, and the kinds of error you will accept. Write the errors you will not
accept, for example an invented citation. Name the person who accepts the list.

Accept when:

- the task has written inputs and outputs;
- the unacceptable errors are listed and signed.

## 2. Source every example

Each training example has a source id, the licence or permission that covers its use, and the date it was collected. An
example without a source is removed. The source record is kept outside the training file, so it can be audited.

Accept when:

- a script finds no example without a source id and permission entry;
- the source records are stored with their collection dates.

## 3. Split by source document

Split the data into training, validation and held-out test sets. Split by source document, not by example, so near-duplicate
passages from one document do not sit on both sides of the split. The held-out test set is written once and not used for
choices about the run.

Accept when:

- no source document appears in more than one split;
- the split files and their hashes are recorded before training starts.

## 4. Train a small model with a fixed configuration

Record the base model's version, the configuration, the random seed, the training data hash and the hardware. Train on the
training split and watch the validation split. Stop at the point the validation score stops improving, and record that point.

Accept when:

- a repeat run with the same seed and data produces the same configuration record;
- the run record names the base model version and the validation stop point.

## 5. Compare on the held-out test

The held-out test measures generalisation to passages that were not in training. Run the base model and the adapted model on it, with the same prompts, the same decoding settings and the same
scoring script. Score each acceptable and unacceptable error type from step 1. Save the raw outputs.

Accept when:

- both models have score tables built from saved outputs;
- the table shows the count of each error type, not only the average.

## 6. Recall and leak screen

Memorisation is screened separately from generalisation. Held-out passages, which were not in training, are used only for the
test in step 5. For the screen, give the adapted model the first part of passages that were in training, and ask it to
continue. Count how often the continuation reproduces a run of words from the training data beyond a set length. Set the
length and the limit before the screen is run. Repeat the screen with planted training passages to confirm the screen can
detect memorised text.

Accept when:

- the screen flags a known memorised passage when it is planted on purpose;
- the limit and length are written in the run record before the screen runs.

## 7. Decide with a person

Compare the adapted model against the base model and the agreed bar from step 1. A run passes when it improves the target
error types, does not add an unacceptable error type, and passes the screen in step 6. A named person signs the decision.

Accept when:

- `decision.md` names the run, the bar, the scores and the screen result;
- a named person has signed it with a date.

## 8. Keep what is needed to reproduce

Keep the weights, the configuration, the data hashes, the split files, the scripts and the raw outputs for every run that is
reported. A run that cannot be reproduced from its record is reported as unverified.

Accept when:

- a script rebuilds the score table from the stored outputs;
- the record lists every file hash needed to repeat the run.

## What each check proves and does not prove

- The source check proves every training example has a recorded source and permission. It does not prove the permission
  covers this use. A qualified person checks that.
- The document split proves no document was in both training and test. It does not prove the test is representative of
  real use.
- The held-out comparison proves the adapted model scored differently on this test. It does not prove the difference holds
  on other inputs.
- The recall screen proves no sampled continuation reproduced training text beyond the set length. It does not prove
  nothing was memorised. A low screen score is not a privacy guarantee.
- The planted-passage test proves the screen can detect what was planted. It does not prove it detects every kind of
  memorisation.
- The reproduction check proves the record is complete enough to rebuild the table. It does not prove the original run
  was carried out as recorded.

## Done means

Done means: every training example has a source and permission, the splits are by document and recorded before training,
the base and adapted models are scored on the same held-out test from saved outputs, the recall screen ran with a planted
check and a fixed limit, a named person signed the decision, and the record rebuilds the score table. A model that was
tuned and shown only in a demo is not done.

## Files to keep in the repo

    task.md           the task, the accepted and unaccepted errors, signed
    data/sources.tsv  one row per example source: id, permission, collection date
    data/splits/      split files and their hashes, by document
    runs/             one folder per run: configuration, seed, hashes, logs
    eval/             held-out scores, raw outputs and the scoring script
    screen/           the recall screen, its limit, and the planted-passage check
    decision.md       the signed decision for each reported run

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not decide which data you may use, and it does not replace
the held-out test or the screen. Where a part supports it, an answer carries a source citation, its version date, the time it
was retrieved and a receipt. Those records help you trace where data came from. They do not prove a model fit for use.
