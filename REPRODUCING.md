# Fingerprint Instability Reproduction

## Bug Description
Expo 54.0.22 produces non-deterministic fingerprints when `expo-image-loader` is present (transitive dependency via `expo-image-picker` and `expo-image-manipulator`).

## Reproduction Steps

1. Install dependencies:
   ```bash
   npm install
   ```

2. Run the stability test:
   ```bash
   ./test-fingerprint-stability.sh
   ```

3. **Expected**: All 5 runs should produce identical hashes
4. **Actual**: Hashes alternate randomly between 2-3 different values

## Environment
- Expo: 54.0.22
- Node: v22.4.0
- npm: 10.8.1
- OS: Darwin 24.6.0 (macOS)

## Root Cause
`expo-image-loader` version alternates between `"6.0.0"` and `""` (empty string) in the autolinking configuration, causing the fingerprint hash to change non-deterministically.

## Verification
Compare with Expo 54.0.13 (stable version):
```bash
npm install expo@54.0.13
./test-fingerprint-stability.sh
# Result: All hashes identical ✓
```

## Technical Details
The bug affects the `expoAutolinkingConfig:ios` source in the fingerprint calculation. The `packageVersion` field for `expo-image-loader` is unstable:

```json
// Sometimes:
"packageVersion": "6.0.0"

// Other times:
"packageVersion": ""
```

This causes the fingerprint to alternate between different hash values even when no code or dependencies have changed.

## Impact
- Continuous deployment broken (runtime version mismatch between CI and EAS Build)
- EAS Updates cannot be used
- Builds are triggered unnecessarily even when native code hasn't changed
