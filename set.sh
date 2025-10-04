#!/bin/bash
set -e

echo "🚀 Setting up Git repository for BlackBoard project..."

# リポジトリのルートに移動
cd "$(dirname "$0")/.."

# git init
if [ ! -d .git ]; then
  git init
  echo "✅ Initialized empty Git repository"
fi

# .gitignore 作成
if [ ! -f .gitignore ]; then
  cat > .gitignore <<'EOF'
# === PetaLinux / Yocto build artifacts ===
build/
tmp/
sstate-cache/
downloads/
project-spec/configs/config.old
project-spec/configs/rootfs_config.old

# === Generated images ===
*.bit
*.bin
*.elf
*.hdf
*.xsa
*.bif
*.ub
*.tar.gz
*.img
*.wic
*.vmdk

# === Logs ===
*.log
*.log.*
*.txt
*.bak
*.swp

# === Editor / IDE ===
.vscode/
.idea/
*.sublime-project
*.sublime-workspace

# === System / OS ===
.DS_Store
Thumbs.db

# === Ubuntu rootfs (if mounted) ===
ubuntu-rootfs/proc/
ubuntu-rootfs/sys/
ubuntu-rootfs/dev/
ubuntu-rootfs/run/
ubuntu-rootfs/tmp/
EOF
  echo "🧩 Created .gitignore"
fi

# 初期commit
git add .
git commit -m "Initial commit: PetaLinux + Ubuntu dualboot base setup"

echo "✅ Initial commit complete."

# オプション: GitHub接続
read -p "🌐 Do you want to connect to a GitHub repo now? (y/n): " ANSWER
if [[ $ANSWER == "y" ]]; then
  read -p "Enter GitHub repository URL (e.g. git@github.com:user/blackboard-linux.git): " REPO_URL
  git remote add origin "$REPO_URL"
  git branch -M main
  git push -u origin main
  echo "🚀 Pushed initial commit to $REPO_URL"
else
  echo "💡 You can connect later using:"
  echo "   git remote add origin <url> && git push -u origin main"
fi
