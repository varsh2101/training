name: Dummy Self-Hosted Workflow

on:
  workflow_dispatch:
  push:
    branches:
      - main

jobs:
  run-on-laptop:
    runs-on: self-hosted
    steps:
      - name: Check out repository
        uses: actions/checkout@v4

      - name: Print runner environment details
        run: |
          echo "Running on self-hosted laptop runner"
          hostname
          whoami
          git status
