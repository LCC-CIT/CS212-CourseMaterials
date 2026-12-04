# GradingAssistant — CS212

Grading configuration for **CS212**, used by [CS-GradingAssistant](https://github.com/ProfBird/CS-GradingAssistant), the course-neutral grading tool (clone it separately; it holds no course files).

## What is in this folder

- `course_config.json` — course name, Python as the default language, uv/Colab settings.
- `ruff.toml` — course-wide lint rules (pep8-naming and import order, matching the style checklist).
- `Lab01/lab01_config.json` — Lab 1 checks, with per-group (A/B/C) settings.
- Rubric: `../docs/Labs/Lab01-Python/CS212_Lab01_Rubric.xlsm`. Instructor check scripts: the `Group<X>/drivers` folders under `../docs/Labs/Lab01-Python/` are used in place.
- `Lab03/lab03_config.json` — Lab 3 checks, with per-version (A/B/C) settings. `GRADER_DATA.md` says how to download the datasets the programs read into the git-ignored `grader_data/`.
- `Lab04/lab04_config.json` — Lab 4 checks, with per-version (A/B/C) settings. There is no Lab 4 rubric yet, so it writes text reports. Its datasets also go in `grader_data/` (see `Lab04/GRADER_DATA.md`).
- `notes/` — earlier working notes on onboarding CS212 (what is left to do, the drivers handoff).

## Instructor solutions and calibration

The instructor solutions are **not in this repo**. They are in the separate, private `CS212-LabSolutions` repo, cloned beside this one (`CS212-213-Repos/CS212-LabSolutions`). Never copy solutions into this repo.

A lab config's `calibration` section points there, for example `../../../CS212-LabSolutions/Lab04/calibration/solution/A`. `node bin/grade.js CS212 Lab04 --calibrate` then grades the solution (it should earn full marks on every automatic row) and the starter code (it should not), so that repo must be cloned on any computer that calibrates.

Students hand in one program file, but a solution in `CS212-LabSolutions` may import its starter code from a second file. For those labs, a `tools/make_calibration.py` there writes the single-file versions into the lab's `calibration/` folder; rerun it after changing a solution (Lab 4 does this).

## Using it

1. Clone [CS-GradingAssistant](https://github.com/ProfBird/CS-GradingAssistant) and run `npm install`.
2. Run `node bin/grade.js` (or `node bin/configure-lab.js`), choose **Add new course**, and browse to this folder. The path is saved in the tool's git-ignored `configs/local-config.json`, so each computer registers it once.
3. Grade a lab, e.g. `node bin/grade.js CS212 Lab03`.

The rubric spreadsheets are **not copied here**: each lab config's `rubricName` is a path relative to its config folder that points at the rubric in this repo's own lab folder, so that file is the single template. See the tool's [User Guide](https://github.com/ProfBird/CS-GradingAssistant/blob/main/USER_GUIDE.md) for the config format.
