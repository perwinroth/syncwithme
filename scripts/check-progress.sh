#!/bin/bash

# SyncWithMe Progress Checker Script
# Run this to see current progress status

echo "================================"
echo "   SyncWithMe Progress Report   "
echo "================================"
echo ""

# Count completed items in PROGRESS.md
if [ -f "PROGRESS.md" ]; then
    total_tasks=$(grep -c "\[ \]" PROGRESS.md)
    completed_tasks=$(grep -c "\[x\]" PROGRESS.md)
    
    if [ $total_tasks -gt 0 ]; then
        percentage=$((completed_tasks * 100 / (total_tasks + completed_tasks)))
        echo "📊 Overall Progress: $completed_tasks/$((total_tasks + completed_tasks)) tasks ($percentage%)"
    fi
fi

echo ""
echo "📁 Project Structure:"
echo "-------------------"

# Check if key directories exist
dirs=("my-app" "microservices" "backend" "infrastructure" ".github")
for dir in "${dirs[@]}"; do
    if [ -d "$dir" ]; then
        echo "✅ $dir/ exists"
    else
        echo "❌ $dir/ missing"
    fi
done

echo ""
echo "📄 Documentation Files:"
echo "----------------------"

# Check documentation files
docs=("CLAUDE.md" "PROJECT_STRUCTURE.md" "IMPLEMENTATION_PLAN.md" "PROGRESS.md" ".env.example")
for doc in "${docs[@]}"; do
    if [ -f "$doc" ]; then
        echo "✅ $doc exists"
    else
        echo "❌ $doc missing"
    fi
done

echo ""
echo "🔄 Git Status:"
echo "-------------"
if [ -d ".git" ]; then
    echo "✅ Git repository initialized"
    branch=$(git branch --show-current 2>/dev/null)
    echo "   Current branch: $branch"
    uncommitted=$(git status --porcelain | wc -l)
    echo "   Uncommitted changes: $uncommitted files"
else
    echo "❌ Git repository not initialized"
fi

echo ""
echo "📦 Node.js Setup:"
echo "----------------"
if [ -f "my-app/package.json" ]; then
    echo "✅ package.json exists"
    if [ -d "my-app/node_modules" ]; then
        echo "✅ Dependencies installed"
    else
        echo "⚠️  Dependencies not installed (run npm install)"
    fi
else
    echo "❌ package.json missing"
fi

echo ""
echo "🔗 Quick Actions:"
echo "----------------"
echo "1. View plan:     cat IMPLEMENTATION_PLAN.md"
echo "2. View progress: cat PROGRESS.md"
echo "3. Start dev:     cd my-app && npm run dev"
echo "4. View context:  cat CLAUDE.md"

echo ""
echo "================================"
echo "Next steps: Check PROGRESS.md for immediate tasks"
echo "================================"