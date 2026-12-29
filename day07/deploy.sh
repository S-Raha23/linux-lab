#!/bin/bash
# A pretend deploy. Normal messages go to stdout, problems go to stderr.
echo "step 1: copying files"
echo "deploy: cannot copy secrets.env: No such file or directory" >&2
echo "step 2: starting server"
echo "deploy: port 8080 already in use" >&2
echo "step 3: finished"
