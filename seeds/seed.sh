TOPAZ_DIRECTORY_PATH="$(dirname $0)"
TOPAZ_OUT_DIR="$TOPAZ_DIRECTORY_PATH/out"

# Set default topaz binary
if [ -z "$TOPAZ_BIN" ]; then
  TOPAZ_BIN="topaz"
fi

# Set topaz host (use first argument if provided)
TOPAZ_HOST="${1:-localhost:9292}"

# Create and prepare output directory
rm -rf $TOPAZ_OUT_DIR
mkdir -p $TOPAZ_OUT_DIR
yq -oj $TOPAZ_DIRECTORY_PATH/base/objects.yaml > $TOPAZ_OUT_DIR/objects.json
yq -oj $TOPAZ_DIRECTORY_PATH/base/relations.yaml > $TOPAZ_OUT_DIR/relations.json

# Replace {{USER}} placeholder with actual username in output files
# Use sed syntax compatible with both macOS and Linux
if sed --version >/dev/null 2>&1; then
  # GNU sed (Linux)
  find $TOPAZ_OUT_DIR -type f \( -name "*.json" -o -name "*.yaml" \) -exec sed -i "s/{{USER}}/$USER/g" {} \;
else
  # BSD sed (macOS)
  find $TOPAZ_OUT_DIR -type f \( -name "*.json" -o -name "*.yaml" \) -exec sed -i '' "s/{{USER}}/$USER/g" {} \;
fi

$TOPAZ_BIN directory import --no-check -i \
    --host=$TOPAZ_HOST \
    -d $TOPAZ_OUT_DIR/
