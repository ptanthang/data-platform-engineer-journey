# Data Platform Engineer Journey

Notes, code, and configuration tracking my path toward becoming a data platform engineer.

## Contents
- [Prerequisites](#prerequisites)
- [Clone the repository](#clone-the-repository)
- [Set up pre-commit hooks](#set-up-pre-commit-hooks)
- [Workflows](#workflows)

## Prerequisites
- Python 3.12 or newer
- `pip` available on your `PATH`
- Git

## Clone the repository
```bash
git clone https://github.com/ptanthang/data-platform-engineer-journey
cd data-platform-engineer-journey
```

## Set up pre-commit hooks
Install `pre-commit` and register the hooks defined in `.pre-commit-config.yaml`:

```bash
command -v pip >/dev/null 2>&1 || { echo "pip not found; install Python and pip first"; exit 1; }
pip install pre-commit==4.7.0
command -v pre-commit >/dev/null 2>&1 \
  && echo "pre-commit hooks setup completed" \
  || { echo "pre-commit installation failed"; exit 1; }
pre-commit install
```

Verify the hooks run against the whole repository without run git commit:
```bash
pre-commit run --all-files
```

## Workflows
All GitHub Actions workflows in this repo are cloned from the central [`ptanthang/workflow-templates`](https://github.com/ptanthang/workflow-templates) repository. Update the templates there to propagate changes.
