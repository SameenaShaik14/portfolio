@echo off
call venv\Scripts\activate
python manage.py migrate
python manage.py runserver
pause
