#!/bin/bash

# Push TF-M Training Package to New GitHub Repository
# New GitHub account: https://github.com/dromarabdelmalek-beep

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  Push TF-M Training Package to New GitHub Repository          ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# 1. Remove old remote
echo "[1] Removing old remote..."
git remote remove origin

# 2. Add new remote (replace REPO_NAME with your repository name)
echo "[2] Adding new remote..."
echo "    Please create a repository on GitHub first!"
echo "    Go to: https://github.com/new"
echo "    Repository name: SECURE-FM  (or your preferred name)"
echo ""
read -p "Enter your new repository name (e.g., SECURE-FM): " REPO_NAME

if [ -z "$REPO_NAME" ]; then
    echo "❌ Repository name cannot be empty!"
    exit 1
fi

NEW_REMOTE="https://github.com/dromarabdelmalek-beep/${REPO_NAME}.git"
echo "    Setting remote to: $NEW_REMOTE"
git remote add origin "$NEW_REMOTE"

# 3. Verify remote
echo ""
echo "[3] Verifying remote..."
git remote -v

# 4. Push to new repository
echo ""
echo "[4] Pushing all commits to new repository..."
echo "    Branch: claude/firmware-training-guide-014FxK4Yn26xzpdsXqNWEn8e"
echo ""
git push -u origin claude/firmware-training-guide-014FxK4Yn26xzpdsXqNWEn8e

# 5. Success message
echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  ✅ Successfully pushed to new repository!                     ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "Repository URL: https://github.com/dromarabdelmalek-beep/${REPO_NAME}"
echo ""
echo "Next steps:"
echo "1. Visit: https://github.com/dromarabdelmalek-beep/${REPO_NAME}"
echo "2. Review the pushed content"
echo "3. Optional: Merge branch to main"
echo "4. Optional: Add README.md in root (see HOW_TO_CREATE_NEW_REPO.md)"
echo ""

