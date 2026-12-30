#!/usr/bin/env bash

# Usage (from linux): 
#   cd automated_unit_tests_graphical
#   ./run_tests.sh
# Requires: ImageMagick package
# Assumes ../../brandy is the brandy executable.

PASSED=0
FAILED=0

compare_images() {
    if [ "$#" -ne 4 ]; then
        echo "Usage: compare_images <sample_geometry> <actual_image> <reference_image> <max_diff>"
        return 2
    fi

    local SAMPLE_GEOM="$1"
    local ACTUAL_IMG="$2"
    local REF_IMG="$3"
    local MAX_DIFF="$4"

    local BASE_NAME=$(basename "${ACTUAL_IMG%.*}")
    local REF_TYPE=$(basename "$(dirname "$REF_IMG")")
    local DIFF_IMG="diff_${BASE_NAME}_${REF_TYPE}.png"

    # Verify both input files exist before comparing
    if [ ! -f "$ACTUAL_IMG" ]; then
        echo "ERROR: Actual image '$ACTUAL_IMG' not found."
        return 1
    fi

    if [ ! -f "$REF_IMG" ]; then
        echo "ERROR: Reference image '$REF_IMG' not found."
        return 1
    fi

    # Downsample and capture the differing pixel count from stderr (2>&1)
    local DIFF_PIXELS
    DIFF_PIXELS=$(convert "$ACTUAL_IMG" -sample "$SAMPLE_GEOM" miff:- | compare -metric AE -fuzz 5% "$REF_IMG" - "$DIFF_IMG" 2>&1)
    local STATUS=$?

    # Exit status 2 means ImageMagick hit an error (e.g., mismatched dimensions)
    if [ "$STATUS" -eq 2 ]; then
        echo "ERROR: Image comparison failed -> $DIFF_PIXELS"
        rm -f "$DIFF_IMG"
        return 1
    fi

    # Check if the differing pixel count exceeds the threshold
    if [ "$DIFF_PIXELS" -gt "$MAX_DIFF" ]; then
        echo "ERROR: $BASE_NAME vs $REF_IMG failed! $DIFF_PIXELS pixels differ (maximum allowed: $MAX_DIFF)."
        echo "See $DIFF_IMG for visual differences."
        return 1
    else
        echo "PASS: $BASE_NAME vs $REF_IMG passed ($DIFF_PIXELS pixels differ)."
        rm -f "$DIFF_IMG"
        return 0
    fi
}

# Helper function to run compare_images.sh and tally pass/fail counts
check_image() {
    if compare_images "$@"; then
        ((PASSED++))
    else
        ((FAILED++))
    fi
}


../../brandy -quit circleTest.bas
check_image 100%x50% circleTest_actual.bmp acorn_archimedes_reference_images/circleTest_emulated.png 400
check_image 100%x100% circleTest_actual.bmp matrix_brandy_reference_images/circleTest.png 2

../../brandy -quit ellipses.bas
check_image 100%x50% ellipses_actual.bmp acorn_archimedes_reference_images/ellipses_emulated.png 900
check_image 100%x100% ellipses_actual.bmp matrix_brandy_reference_images/ellipses.png 2

../../brandy -quit sectors.bas
check_image 100%x50% sectors_actual.bmp acorn_archimedes_reference_images/sectors_emulated.png 900
check_image 100%x100% sectors_actual.bmp matrix_brandy_reference_images/sectors.png 2

../../brandy -quit recursiveTriangles.bas
check_image 100%x100% recursiveTriangles_actual.bmp matrix_brandy_reference_images/recursiveTriangles.png 2
check_image 100%x50% recursiveTriangles_actual.bmp acorn_archimedes_reference_images/recursiveTriangles_emulated.png 1500

../../brandy -quit welshFlag.bas
check_image 100%x100% welshFlag_actual.bmp matrix_brandy_reference_images/welshFlag.png 2
#No archimedes version of this image currently as Arculator will not run welshFlag.bas successfully (it crashes on the floodfill!)

../../brandy -quit gxr_flower.bas
check_image 50%x50% gxr_flower_actual.bmp acorn_archimedes_reference_images/gxr_flower_emulated.png 900
check_image 100%x100% gxr_flower_actual.bmp matrix_brandy_reference_images/gxr_flower.png 2

../../brandy -quit gxr_acorn_fixed.bas
check_image 50%x50% gxr_acorn_actual.bmp acorn_archimedes_reference_images/gxr_acorn_emulated.png 900
check_image 100%x100% gxr_acorn_actual.bmp matrix_brandy_reference_images/gxr_acorn.png 2


../../brandy -quit gxr_ship.bas
check_image 50%x50% gxr_ship_actual.bmp acorn_archimedes_reference_images/gxr_ship_emulated.png 900
check_image 100%x100% gxr_ship_actual.bmp matrix_brandy_reference_images/gxr_ship.png 2

../../brandy -quit mode7demo.bas
check_image 100%x100% mode7demo_0_actual.bmp matrix_brandy_reference_images/mode7demo_0.png 0
check_image 100%x100% mode7demo_0_actual.bmp acorn_archimedes_reference_images/mode7demo_0_emulated_b_em.png 50000
check_image 100%x100% mode7demo_1_actual.bmp matrix_brandy_reference_images/mode7demo_1.png 0
check_image 100%x100% mode7demo_2_actual.bmp matrix_brandy_reference_images/mode7demo_2.png 0
check_image 100%x100% mode7demo_3_actual.bmp matrix_brandy_reference_images/mode7demo_3.png 0
check_image 100%x100% mode7demo_4_actual.bmp matrix_brandy_reference_images/mode7demo_4.png 0
check_image 100%x100% mode7demo_5_actual.bmp matrix_brandy_reference_images/mode7demo_5.png 0
check_image 100%x100% mode7demo_6_actual.bmp matrix_brandy_reference_images/mode7demo_6.png 0
check_image 100%x100% mode7demo_7_actual.bmp matrix_brandy_reference_images/mode7demo_7.png 0
check_image 100%x100% mode7demo_8_actual.bmp matrix_brandy_reference_images/mode7demo_8.png 0
check_image 100%x100% mode7demo_9_actual.bmp matrix_brandy_reference_images/mode7demo_9.png 0
check_image 100%x100% mode7demo_10_actual.bmp matrix_brandy_reference_images/mode7demo_10.png 0
check_image 100%x100% mode7demo_11_actual.bmp matrix_brandy_reference_images/mode7demo_11.png 0
check_image 100%x100% mode7demo_12_actual.bmp matrix_brandy_reference_images/mode7demo_12.png 0
check_image 100%x100% mode7demo_13_actual.bmp matrix_brandy_reference_images/mode7demo_13.png 0
check_image 100%x100% mode7demo_14_actual.bmp matrix_brandy_reference_images/mode7demo_14.png 0

echo "========================================"
echo "Summary: $PASSED passed, $FAILED failed (Total: $((PASSED + FAILED)))"
echo "========================================"

# Return non-zero exit code if any test failed (useful for CI/git bisect)
if [ "$FAILED" -eq 0 ]; then
    rm -f ./*_actual.bmp ./*_actual.png
    exit 0
else
    exit 1
fi
