#!/bin/bash
echo "Testing fingerprint stability (5 runs)..."
echo ""

for i in {1..5}; do
  echo "=== Run $i ==="
  hash=$(npx @expo/fingerprint . 2>&1 | grep '"hash"' | tail -1)
  echo "$hash"
done

echo ""
echo "If hashes are different, the bug is reproduced ✓"
