#!/bin/bash

# Git Push Script
# Usage: ./git-push.sh

echo "=========================================="
echo "  GIT PUSH SCRIPT"
echo "=========================================="
echo ""

# Check if there are changes
if [[ -z $(git status -s) ]]; then
    echo "❌ No changes to commit."
    exit 0
fi

# Show current status
echo "📋 Current changes:"
git status -s
echo ""

# Show diff summary
echo "📝 Changes summary:"
git diff --stat
echo ""

# Add all changes
echo "➕ Adding all changes..."
git add .
echo "✓ All changes added"
echo ""

# Ask for commit message
echo "💬 Enter your commit message:"
read -r commit_message

# Check if commit message is empty
if [[ -z "$commit_message" ]]; then
    echo "❌ Commit message cannot be empty."
    exit 1
fi

# Create commit with emoji footer
echo ""
echo "📦 Creating commit..."
git commit -m "$(cat <<EOF
$commit_message

)"

if [ $? -eq 0 ]; then
    echo "✓ Commit created successfully"
else
    echo "❌ Commit failed"
    exit 1
fi

echo ""
echo "🚀 Pushing to remote..."
git push

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "  ✓ PUSH SUCCESSFUL!"
    echo "=========================================="
else
    echo ""
    echo "=========================================="
    echo "  ❌ PUSH FAILED!"
    echo "=========================================="
    exit 1
fi