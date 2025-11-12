# credit-risk-analysis-scorecard

Minimal, runnable skeleton for an industry-style Credit Risk Analysis project.
This repo is intentionally lightweight so it runs on a laptop in <3 minutes for demo data.

**Contents**
- scripts/get_data.py → creates a small synthetic sample CSV for demo.
- src/          → core modules (config, data_prep, features, model, evaluate, calibrate, scorecard, explain, utils)
- app/          → Streamlit dashboard and FastAPI scoring API
- Makefile, requirements.txt, tests/, interview/

Run (Linux/macOS):
```
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python scripts/get_data.py
make train
make eval
make app
make api
```

License: MIT (in LICENSE file)
