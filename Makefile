.PHONY: setup data train eval app api test clean

setup:
	python -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt || true

data:
	python scripts/get_data.py

train: data
	python scripts/run_pipeline.py --stage train

eval:
	python scripts/run_pipeline.py --stage eval

app:
	streamlit run app/dashboard.py

api:
	uvicorn app.api:app --reload --port 8000

test:
	pytest -q

clean:
	rm -rf .venv __pycache__ .pytest_cache
