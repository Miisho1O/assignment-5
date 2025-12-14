[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/oGsm7E5y)
# Assignment 5

This assignment requires Racket. You can set it up either locally on Ubuntu or use the provided devcontainer.

## Setup

### Option 1: Local Setup on Ubuntu

Install Racket using the official PPA:

```bash
sudo add-apt-repository ppa:plt/racket
sudo apt update
sudo apt install racket
```

Verify the installation:

```bash
racket --version
```

### Option 2: Using Devcontainer (Recommended)

This repository includes a preconfigured devcontainer for VSCode:

1. Install [Docker](https://docs.docker.com/get-docker/) and [VSCode](https://code.visualstudio.com/)
2. Install the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) in VSCode
3. Open this folder in VSCode
4. When prompted, click "Reopen in Container" (or use Command Palette: `Dev Containers: Reopen in Container`)
5. VSCode will build the container and set up Racket automatically

The devcontainer includes:

- Racket runtime
- Magic Racket extension for syntax highlighting and REPL support
- RackUnit for testing
- Debug package for development

## Formatting Code

To format your Racket code:

```bash
raco fmt -i assignment-5.rkt
```

The `-i` flag formats the file in-place. You can also format multiple files:

```bash
raco fmt -i *.rkt
```

## Running Tests

To run all tests:

```bash
raco test assignment-5-tests.rkt
```

To run tests with verbose output:

```bash
racket assignment-5-tests.rkt
```
