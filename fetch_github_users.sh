#!/bin/bash
#-----------------------------
#Interactive Github user input
#----------------------------

#prompt for GitHub username
read -p "Enter your GitHub username or org name: " OWNER

# Prompt for Personal Access Token (hiden input)
echo -n "Enter your GitHub Personal Access Token (visible):"
read GITHUB_TOKEN

#prompt for repository name
read -p "Enter repository name: " REPO

#log file
LOGFILE="/home/ubuntu/study_git/github_repo_users.log"

#print timestamp
echo "=====$(date '+%Y-%m-%d %H:%M:%S') =====" >> "$LOGFILE"

#Fetch collaborators using GitHub API
curl -s -H "Authorization: token $GITHUB_TOKEN" \
	-H "Accept: application/vnd.github.v3+json" \
	"https://api.github.com/repos/$OWNER/$REPO/collaborators" | \
jq -r '.[].login' >> "$LOGFILE"

echo "User list saved to $LOGFILE"
