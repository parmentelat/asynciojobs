all: doc

########## sphinx-generated doc
# Extensions (see sphinx/source/conf.py)
# * for type hints - this is rather crucial
# https://github.com/agronholm/sphinx-autodoc-typehints
doc:
	uv run --extra doc --extra graph --extra readthedocs $(MAKE) -C sphinx $@

.PHONY: doc

########## tests
tests:
	uv run --extra tests --extra graph pytest

.PHONY: tests

##########
pyfiles:
	@git ls-files | grep '\.py$$' | grep -v '/conf.py$$'

pep8:
	$(MAKE) pyfiles | xargs flake8 --max-line-length=80 --exclude=__init__.py

pylint:
	$(MAKE) pyfiles | xargs pylint

.PHONY: pyfiles pep8 pylint

########## actually install
infra:
	apssh -t r2lab.infra pip install --upgrade asynciojobs
check:
	apssh -t r2lab.infra python -c '"import asynciojobs.version as version; print(version.version)"'
.PHONY: infra check

########## push on faraday for live testing
r2lab:
	rsync -ai --exclude .git --exclude asynciojobs/__pycache__ ./ faraday:/tmp/r2lab-dev-asynciojobs
	@echo "on faraday"
	@echo "conda activate r2lab-dev-313"
	@echo "pip install -e /tmp/r2lab-dev-asynciojobs"
