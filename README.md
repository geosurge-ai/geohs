This repository is a template for bootstrapping Haskell projects at geoSurge.

See [GitHub documentation](https://docs.github.com/en/github/creating-cloning-and-archiving-repositories/creating-a-repository-from-a-template) for more details about this feature.

After creating a new repo from this template, you can remove everything from this line above and use the sections below for information about your project.

# MYPROJECT

## Build instructions

### Prerequisites

- **Nix**: For development environment and dependency management
- **direnv**: For automatic environment activation

### Quick start

1. **Install dependencies**:
```bash
# Allow direnv to manage the environment
direnv allow
```

2. **API Access**:

API key is automatically pulled from passveil secret manager. Ensure you have access to the API key in passveil (ask @cognivore).

## Usage

```bash
cabal build # Build the project to check for compilation errors
```

