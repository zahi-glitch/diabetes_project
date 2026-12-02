# Diabetes dataset – date selection & extraction

| file | content |
|---|---|
| `data_raw/diabetes_raw.csv` | Full export: 768 patients × 2 dates = 1,536 rows (all tables joined on `patientid`) |
| `data_cleaned/diabetes_cleaned.csv` | 768 rows, one per patient, valid date **2022-12-13** only, duplicate id columns removed |
| `2_modeling.ipynb` | Modelling: metric choice, baseline, model comparison, GridSearchCV (logistic regression), RandomizedSearchCV (random forest, with an introduction), test evaluation, screening threshold |
| `data_cleaning.ipynb` | Exploration, distribution plots, evidence for the corrupted date, decision, cleaning |
| `final_query.sql` | Final SQL extraction query for the `diabetes` schema |

**Result:** 2022-12-01 is corrupted: its glucose, blood pressure and insulin readings are uniform random noise.
They're flat, uncorrelated with the same patients' 12-13 values (r ≈ 0) and with the outcome.
Only 2022-12-13 is kept.

## Setup (uv)

```bash
cd diabetes_project
uv sync                 # creates .venv with Python 3.12 and all dependencies
uv run jupyter lab      # then open data_cleaning.ipynb
```

In VS Code, open the folder and pick the `.venv` kernel instead.
Run the notebook from this folder: it reads `data_raw/` and writes `data_cleaned/`.
