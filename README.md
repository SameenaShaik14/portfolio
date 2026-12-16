# Django Personal Portfolio

A responsive, admin-managed personal portfolio built with Django, SQLite, HTML, CSS and Bootstrap 5. The layout takes inspiration from the SmartEDU reference (bold hero banner, navigation, clean cards, timeline-style content and responsive sections), but uses original markup and styling.

## Features
- Public portfolio: About, Education, Skills, Projects, Experience, Certificates and Contact.
- **All portfolio content is managed from Django Admin** at `/admin/`.
- Upload profile photo, project/education/experience/certificate images and a résumé.
- Contact form saves messages for review in Admin.
- SQLite only; no external database service.
- Bootstrap 5 responsive layout.
- WhiteNoise static-file serving for deployment.

## 1. Requirements
- Python 3.10 or newer (Python 3.12/3.13 recommended).
- Internet connection for Bootstrap, Font Awesome and Google Fonts CDNs.
- Windows instructions are below; macOS/Linux commands are similar.

## 2. Run on Windows
1. Extract the ZIP.
2. Open the extracted `django_personal_portfolio` folder.
3. In File Explorer, click the address bar, type `cmd`, and press Enter.
4. Create a virtual environment:

   ```bat
   py -m venv venv
   venv\Scripts\activate
   ```

5. Install dependencies:

   ```bat
   python -m pip install --upgrade pip
   pip install -r requirements.txt
   ```

6. Create database tables:

   ```bat
   python manage.py makemigrations portfolio
   python manage.py migrate
   ```

7. Create your private admin login:

   ```bat
   python manage.py createsuperuser
   ```

   Enter a username, email (optional), and a strong password. Do not share this login.

8. Start the website:

   ```bat
   python manage.py runserver
   ```

9. Open `http://127.0.0.1:8000/` for your portfolio and `http://127.0.0.1:8000/admin/` to manage it. Stop the server with `Ctrl+C`.

### One-click Windows helper
After activating the virtual environment and installing packages, you can run `run_windows.bat`. It applies migrations and starts the development server.

## 3. Add your content in Admin
1. Sign in at `/admin/` with the superuser you created.
2. Open **Portfolio → Profile** and add your name, headline, introduction, about text, email, location, social links, profile picture and résumé. Only one Profile record is allowed.
3. Add entries under Education, Skills, Projects, Experience and Certificates.
4. Add images in the relevant image field. Use appropriately sized JPG, PNG or WebP images and keep file sizes reasonable.
5. Open the public homepage in another tab and refresh.

The website uses safe empty-state messages until you add records. Contact submissions appear under **Contact messages** in Admin. Mark messages as read there.

## 4. Free hosting with PythonAnywhere (SQLite-friendly option)
PythonAnywhere's free Beginner account has limits, but it supports a small Django site using SQLite. Its free account has resource and traffic restrictions; review the current plan limits before deploying. Render's free web service uses an ephemeral filesystem unless you pay for persistent storage, so it is not a suitable place to keep this project's SQLite database and uploaded media.

### A. Create an account and upload the project
1. Create a free account at [PythonAnywhere](https://www.pythonanywhere.com/).
2. In the Dashboard, open **Consoles → Bash**.
3. Upload this ZIP through the **Files** page, then use Bash to extract it, or put the project in a Git repository and clone it. Example if the ZIP is in your home directory:

   ```bash
   unzip django_personal_portfolio.zip
   cd django_personal_portfolio
   ```

   If the extracted folder has a slightly different name, `cd` into the folder containing `manage.py`.

### B. Create the virtual environment
In the Bash console:

```bash
python3.13 -m venv ~/.virtualenvs/portfolio-venv
source ~/.virtualenvs/portfolio-venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
```

If `python3.13` is not available in your PythonAnywhere account, select an available Python version supported by your chosen Django release and use that same version in the Web tab.

### C. Configure the Django application
From the project directory:

```bash
python manage.py makemigrations portfolio
python manage.py migrate
python manage.py createsuperuser
python manage.py collectstatic --noinput
```

Keep the SQLite file (`db.sqlite3`) and `media/` directory in your persistent home directory. Do not place them in a temporary directory.

### D. Create the web app
1. Open the **Web** tab and choose **Add a new web app**.
2. Choose **Manual configuration** and the same Python version used for the virtual environment.
3. In the Virtualenv section, enter:
   `/home/YOUR_USERNAME/.virtualenvs/portfolio-venv`
4. In the Code section, set the source code and working directory to the full path of the folder containing `manage.py`, for example:
   `/home/YOUR_USERNAME/django_personal_portfolio`
5. Open the WSGI configuration file linked on the Web tab. Replace its contents with:

   ```python
   import os
   import sys

   project_home = "/home/YOUR_USERNAME/django_personal_portfolio"
   if project_home not in sys.path:
       sys.path.insert(0, project_home)

   os.environ["DJANGO_SECRET_KEY"] = "PASTE-A-LONG-RANDOM-SECRET-HERE"
   os.environ["DJANGO_DEBUG"] = "False"
   os.environ["DJANGO_ALLOWED_HOSTS"] = "YOUR_USERNAME.pythonanywhere.com"

   os.environ.setdefault("DJANGO_SETTINGS_MODULE", "portfolio_project.settings")
   from django.core.wsgi import get_wsgi_application
   application = get_wsgi_application()
   ```

   Replace `YOUR_USERNAME` in both places. Generate a unique secret key and do not publish it in Git or share it.
6. In the Web tab, open **Static files** and add:
   - URL: `/static/` → Directory: `/home/YOUR_USERNAME/django_personal_portfolio/staticfiles`
   - URL: `/media/` → Directory: `/home/YOUR_USERNAME/django_personal_portfolio/media`
7. Click **Reload** on the Web tab. Visit `https://YOUR_USERNAME.pythonanywhere.com/`.

### E. Updating the live website
- For text, skills, projects, education, images and résumé: use `/admin/`. No code edit is needed.
- For code changes: upload/replace the code, then run migrations if models changed, run `collectstatic --noinput`, and click **Reload** in the Web tab.
- If you add a new model or change model fields, run `python manage.py makemigrations` and `python manage.py migrate`.

## 5. Important SQLite and media backup
SQLite and uploaded media are files. Back them up regularly:
- Download `db.sqlite3` from the PythonAnywhere Files page.
- Download the `media/` folder too; it contains your uploaded photos and résumé.
- Keep a private copy on your own computer or secure drive.
- Never delete or overwrite the live database while the app is running.
- Do not run multiple write-heavy application workers against SQLite. This portfolio is designed for a small personal site.

## 6. Troubleshooting
- **`No module named django`**: activate the virtual environment and run `pip install -r requirements.txt`.
- **`no such table`**: activate the virtual environment and run `python manage.py migrate`.
- **Images do not appear locally**: confirm `DEBUG=True`, that the file exists under `media/`, and that you uploaded it through Admin.
- **Static CSS missing after deployment**: check `collectstatic --noinput`, the `/static/` mapping, and the `staticfiles` directory path.
- **`DisallowedHost`**: set `DJANGO_ALLOWED_HOSTS` to your exact PythonAnywhere hostname.
- **CSRF error on hosting**: check the hostname, HTTPS setup and platform Django guidance; do not disable CSRF protection.
- **Admin login fails**: run `python manage.py createsuperuser` in the same project directory and virtual environment.

## 7. Security checklist before publishing
- Set `DJANGO_DEBUG=False` on hosting.
- Use a unique secret key and keep it private.
- Use a strong, unique admin password.
- Do not commit `db.sqlite3`, `.env`, private keys or personal documents to a public repository.
- Only upload photos and documents you have permission to publish.
- Review contact messages and avoid putting private phone/address details on a public page unless you intend to share them.

## Reference and design note
The visual direction is inspired by [ThemeWagon SmartEDU](https://themewagon.com/themes/free-html5-education-website-template-smartedu/), which describes a responsive Bootstrap education template with a prominent hero, navigation, cards, timeline and related sections. This project is an original portfolio implementation and does not bundle the SmartEDU template's source files or demo images.
