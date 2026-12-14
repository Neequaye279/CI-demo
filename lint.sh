#!/bin/bash
FAILED=0

for f in *.sh; do
  if bash -n "$f"; then
    echo "PASS syntax $f"
  else
    echo "FAIL syntax $f"
    FAILED=1
  fi
done

if python3 -c "import ast; ast.parse(open('app.py').read())"; then
  echo "PASS python app.py"
else
  echo "FAIL python app.py"
  FAILED=1
fi

if grep -nP '\t' .github/workflows/*.yml docker-compose.yml 2>/dev/null; then
  echo "FAIL tab characters in YAML files"
  FAILED=1
else
  echo "PASS no tabs in YAML files"
fi

if grep -nE '^[[:space:]]*-[^[:space:]-]' .github/workflows/*.yml docker-compose.yml 2>/dev/null; then
  echo "FAIL list dash without a space"
  FAILED=1
else
  echo "PASS list dashes have spaces"
fi

exit $FAILED
