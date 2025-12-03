#!/bin/bash

# Script: fetch_github_users.sh
# Author: Mark Wulu
# Date: 12/02/2025
# Description: Fetches GitHub repository collaborators using a Personal Access Token (fine-grained)

# Prompt for GitHub username or organization
echo -n "Enter your GitHub username or organization name: "
read GITHUB_USER

# Prompt for Personal Access Token (visible)
echo -n "Enter your GitHub Personal Access Token (visible): "
read GITHUB_TOKEN

# Prompt for repository name
echo -n "Enter repository name: "
read REPO

# API URL
API_URL="https://api.github.com/repos/$GITHUB_USER/$REPO/collaborators"

# Fetch collaborators
response=$(curl -s -H "Authorization: Bearer $GITHUB_TOKEN" \
                 -H "Accept: application/vnd.github.v3+json" \
                 "$API_URL")

# Check if response contains an error
if echo "$response" | grep -q '"message":'; then
    echo "Error fetching collaborators. GitHub API response:"
    echo "$response"
    exit 1
fi

# Parse and save collaborators to a log file
LOG_FILE="$HOME/study_git/github_repo_users.log"
echo "$response" | jq -r '.[] | "User: \(.login) | Permissions: \(.permissions | to_entries | map("\(.key)=\(.value)") | join(", "))"' > "$LOG_FILE"

echo "User list saved to $LOG_FILE"

