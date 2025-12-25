#!/bin/bash

# GitHub Push Helper Script
# This script will help you push your code to GitHub

echo "🚀 GitHub Push Helper"
echo "===================="
echo ""

# Check if we already have a remote
if git remote get-url origin 2>/dev/null; then
    echo "✅ Remote 'origin' already configured:"
    git remote get-url origin
    echo ""
    read -p "Do you want to push to this remote? (y/n): " push_confirm
    if [ "$push_confirm" = "y" ]; then
        echo "Pushing to GitHub..."
        git push -u origin main
        echo ""
        echo "✅ Done! Check your repository on GitHub."
        exit 0
    else
        read -p "Do you want to change the remote URL? (y/n): " change_remote
        if [ "$change_remote" = "y" ]; then
            read -p "Enter new GitHub repository URL: " new_repo_url
            git remote set-url origin "$new_repo_url"
            echo "Remote URL updated!"
        else
            echo "Aborted."
            exit 1
        fi
    fi
else
    echo "No remote configured yet."
    echo ""
    echo "Please create a new repository on GitHub first:"
    echo "1. Go to https://github.com/new"
    echo "2. Create a repository (don't initialize with README)"
    echo "3. Copy the repository URL"
    echo ""
    read -p "Enter your GitHub repository URL (e.g., https://github.com/username/repo.git): " repo_url

    if [ -z "$repo_url" ]; then
        echo "❌ No URL provided. Aborted."
        exit 1
    fi

    echo "Adding remote origin..."
    git remote add origin "$repo_url"
    echo "✅ Remote added!"
fi

echo ""
echo "Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo "Your code is now available at: $(git remote get-url origin)"
else
    echo ""
    echo "❌ Push failed. Please check your credentials and try again."
    echo ""
    echo "Troubleshooting tips:"
    echo "- Make sure you have access to the repository"
    echo "- Use a Personal Access Token instead of password"
    echo "- Or set up SSH keys for authentication"
fi

