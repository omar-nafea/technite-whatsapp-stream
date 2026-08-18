Your normal workflow

Your own changes:

git add .
git commit -m "My OpenWA modifications"
git push origin main

When OpenWA releases updates:

git fetch upstream
git merge upstream/main
git push origin main

So your fork becomes:

official OpenWA
     │
     │ git fetch upstream
     ▼
your fork/main
     │
     │ git pull origin main
     ▼
VPS

I would not change origin to point at the official repository. Keep the conventional naming:

origin   → repository you own
upstream → repository you forked from

