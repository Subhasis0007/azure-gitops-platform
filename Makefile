test:
	cd app && python3 -m unittest discover -v
lint:
	python3 -m py_compile app/main.py app/test_main.py
validate-yaml:
	python3 scripts/validate_yaml.py
