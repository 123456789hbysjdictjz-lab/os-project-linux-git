#!/usr/bin/env bash

PERM_DIR="$HOME/os_project/subproject1_scripts/demo_workspace/perm_lab"
mkdir -p "$PERM_DIR"

TEST_FILE="$PERM_DIR/sample_script.sh"
TEST_CONF="$PERM_DIR/config_data.txt"
TEST_SUBDIR="$PERM_DIR/restricted_folder"

mkdir -p "$TEST_SUBDIR"
echo '#!/usr/bin/env bash' > "$TEST_FILE"
echo 'echo "Running test script"' >> "$TEST_FILE"
echo "Sensitive test data" > "$TEST_CONF"

echo "=== 1. Initial permissions (ls -ld / ls -l) ==="
ls -ld "$TEST_SUBDIR"
ls -l "$TEST_FILE" "$TEST_CONF"

echo "=== 2. Applying numeric and symbolic chmod changes ==="
# 755 -> rwxr-xr-x (owner: rwx, group: r-x, others: r-x)
chmod 755 "$TEST_FILE"
# 640 -> rw-r----- (owner: rw-, group: r--, others: ---)
chmod 640 "$TEST_CONF"
# Symbolic mode on subdirectory: owner rwx, group rx, others none
chmod u=rwx,g=rx,o= "$TEST_SUBDIR"

echo "=== 3. Permissions after chmod ==="
ls -ld "$TEST_SUBDIR"
ls -l "$TEST_FILE" "$TEST_CONF"

echo "=== 4. User and group information ==="
echo "Current user (whoami): $(whoami)"
echo "User & group IDs (id): $(id)"
echo "Groups for current user (groups): $(groups)"
echo "Sample entries from /etc/passwd (first 5 lines):"
head -n 5 /etc/passwd
echo "Sample entries from /etc/group (first 5 lines):"
head -n 5 /etc/group

echo "=== 5. Safe group/user administration check ==="
TEST_GROUP="os_lab_group_test"
if getent group "$TEST_GROUP" >/dev/null 2>&1; then
    echo "Group $TEST_GROUP already exists."
else
    if command -v groupadd >/dev/null 2>&1; then
        groupadd "$TEST_GROUP" && echo "Created safe test group: $TEST_GROUP"
    else
        echo "groupadd command not available in this environment."
    fi
fi
getent group "$TEST_GROUP" || true

echo "=== 6. Permission model summary (r, w, x for u, g, o) ==="
echo "Read (r=4): view file contents or list directory entries."
echo "Write (w=2): modify file contents or create/delete entries inside a directory."
echo "Execute (x=1): run an executable file or traverse (cd into) a directory."
echo "Categories: u (owner), g (group), o (others)."
