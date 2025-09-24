#!/bin/bash

# Navigate to the agent directory
cd "$(dirname "$0")/../agent" || exit 1

# Create virtual environment if it doesn't exist
if [ ! -d ".venv" ]; then
  /usr/bin/python3 -m venv .venv
fi

# Install requirements using pip directly
/usr/bin/pip3 install -r requirements.txt --target .venv/lib/python3.12/site-packages
