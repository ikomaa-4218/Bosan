# Quick Start Guide

## 🚀 Fastest Way to Run (No Installation!)

### GitHub Codespaces (Recommended)

1. **Push to GitHub**:
   ```bash
   git init
   git add .
   git commit -m "Java Web Login App"
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
   git push -u origin main
   ```

2. **Open Codespace**:
   - Go to your GitHub repo
   - Click **Code** → **Codespaces** → **Create codespace**

3. **Run**:
   ```bash
   bash run.sh
   ```

4. **Access**: Click the popup notification or go to PORTS tab

5. **Login**: 
   - Username: `admin`
   - Password: `password`

---

## 🐳 Using Docker

```bash
docker build -t java-login-app .
docker run -p 8080:8080 java-login-app
```

Open: http://localhost:8080/

---

## 💻 Local Setup

See [README.md](README.md) for detailed local installation instructions.

---

## 📚 More Options

See [CLOUD_SETUP.md](CLOUD_SETUP.md) for Gitpod, Replit, and other platforms.
