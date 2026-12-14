# Purpose

The `asynciojobs` library adds dependency management to asyncio-based scenarios.

It allows to create and run schedulers, where jobs are coroutines or other
asyncio-friendly programs, whose dependencies are directed acyclic graphs
(DAGs).

Schedulers can be nested, i.e. a scheduler can be used as a job;
this features allows functions to be written, that return pieces of scenarios.

## Development

This project is developed with [uv](https://docs.astral.sh/uv/)

```bash
# create .venv, with asynciojobs installed in editable mode
uv sync --all-extras -p 3.15
# run the tests - some need the graphviz binaries (dot) to be installed
make tests
# rebuild the documentation, including sphinx/README.md from the notebook
make doc
# publish a release on pypi (needs a token in UV_PUBLISH_TOKEN)
uv build --clear
uv publish
```

## Read more at readthedocs

See complete documentation at <https://asynciojobs.readthedocs.io/>
