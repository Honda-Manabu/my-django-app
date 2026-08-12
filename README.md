### **My project title**
# **Generate My own Website**
## **subtitle:** Creating a GitHub Codespaces development and production environment on an AWS LightSail Django instance.
#### Video Demo:  <URL HERE>()
#### Description:
## **Background of theme selection**
Having just retired from a 40-year career as a corporate employee, I found myself living every day like a Sunday, eager to do something I hadn't been able to do before. Also, trying new things can help with anti-aging. I decided to become a web designer, but nine years later, my MySite is still under construction.

I started this introductory course in the summer of 2021, which current students would complete in one semester. I haven't stopped. With the help of Duck AI, I managed to reach the Final Project. It would have been so much better if I had focused on this account from the beginning. Creating a web page involved learning a vast amount of knowledge that I wasn't sure would ever be useful, struggling, and then ultimately discarding it all. I've even forgotten the names of the development environment and page creation software my first teacher recommended. Three years later, I decided to use Linux and WordPress on AWS Lightsail, but at the time, just creating the instance and setting it up took countless hours. Now, most of the process is automated and can be completed in minutes. When it came time to work with the database, I suddenly couldn't log in to the admin board. I was bogged down in a loop between AWS, Bitnami, and WordPress, and paid support was no help at all, which was frustrating. Just when I was starting to have doubts about navigating the WordPress maze, where the latest specifications coexist with legacy relics, I finally submitted my first sensible work for the Homepage assignment in CS50X, which covered Python, SQL, HTML, CSS, JavaScript, and (Flask is not available) in a short period of time that made me wonder what all those years had been.

After eight years of research and research, where new things replaced the actual work and I had barely accumulated any useful knowledge, I decided to start again with a new approach.
## **Project Objectives**
### **To earn a certificate of completion for "CS50's Introduction to Computer Science."**
### **It also marks the culmination of nine years of struggling with web-related software.**

The project I'm sharing here was decided after numerous questions to ChatGPT. However, since starting this project, I've realized that the wonderful world of open source software can be very difficult for beginners, with so many different versions and approaches. For example, the official documentation for setting up Apache web server software on an AWS Bitnami-Django instance is often difficult to understand and extremely incomplete. It's impossible to complete without the help of generative AI. So, by recording my detours and what works well in this project, I hope to inspire freeware developers to automate their own projects.
## **Project overview**
[1] Preparing the local Code development environment

[2] Building a Lightsail instance & the Django online app settings

[3] Creating a cloud development environment with GitHub Codespaces

[4] Bitnami, Apache and Django deploying and configuring

[5] Dockerization, DB switching to a PostgreSQL and GitHub push pull

   (Docker:environment running Linux-based software on Windows)
      
[6] Staging server environment generation, operation check, publication, 
   and operational evaluation

[7]Creating a Mysite and publishing it on the web - 
   Renewing the CS50 Problem Set 8 Homepage with Django.

[8]Creating a final project submission and receiving a certificate of completion.

##### **References: Note (1)**
## **Work Plan**
### **[1] Django local development environment setup**
##### **References: Note (2)**
##### **References: Procedure (1)**
### **[2] Creating an AWS Lightsail (Bitnami Django) instance**
#### **(1)Creating a Django instance and more**
   ①Creating an instance itself takes just a few minutes.

   ②initial setup has been largely automated over the past few years.
   ```
DNS settings, domain assignment, IP address forwarding settings, certificate issuance, etc.
   ```
##### **References Figure 1:[Creating an AWS Lightsail instance]**

③PUTTY usage settings: To access the development management board, a port tunnel connection is made. (SSH connection itself can be made from the instance-specified port.)

④FileZilla Client settings:(SFTP is required for Requirements updates of Apache and Bitnami, and Server Search)


### **[3] Django online development and operation environment setup**
##### **References: Note (3)**
##### **References: Procedure (2)**
##### **References: Note (4)**

### **[4] Bitnami, Apache and Django deploying and configuring with GitHub Codespaces**
#### Discription : [2] has already been executed, and [1] and [3] will be re-executed and additional work will be performed.  The execution results of [1], [2], and [3] are described as Procedure A. After that, new work will begin and the subsequent work is described as Procedure B.
### **[4]-Procedure A**
#### **[4]-A1-0 Environment Configuration and Prerequisites**
```
- AWS Lightsail Bitnami Django (Apache + Gunicorn)
- Django virtual environment (venv)
- AWS Route53, two domains
- GitHub account
```
**[4]-A1-1 (Windows PowerShell) Activating the Python virtual environment**
```
Open the project folder in VS Code
cd C:\projects\< project directory >
.\venv\Scripts\activate → Launch the virtual environment
(venv) PS C:\projects\< project directory >> pip freeze | findstr
   Django
   Django==4.2 LTS
(venv) PS C:\projects\< project directory >> pip install -r requirements.txt
   ((pip install django)(python -m pip install --upgrade pip))
(venv) PS C:\projects\< project directory >> python -m pip install --upgrade pip
   Requirement already satisfied:～Successfully installed pip-25.3
(venv) PS C:\projects\< project directory >> python manage.py runserver
   ～System check identified no issues (0 silenced).～
   Starting development server at http://127.0.0.1:8000/
   Quit the server with CTRL-BREAK.

```
Check browser access via http://127.0.0.1:8000/ or http://localhost:8000/
##### **References: Note (5)**　If the port is in use,
**[4]-A1-2 Log in to GitHub**
```
   <user name> /< project name >     Repository exists
   manage.py,<project_name>/settings.py
   and requirements.txt exists.
```
**[4]-A1-3 Edit the blank requirements.txt file**

   using the "✏ Edit" button → Commit:
```
   Django>=4.2,<5.0
   Gunicorn
   python-dotenv
```
**[4]-A1-4 Create a GitHub repository for Django**

   https://github.com/\<user name\>/\<project name\>

 Create a new repository from the GitHub Web UI.**
```
   Create a new repository → Check "Add a README" →
   Add .gitignore → Select "Python"
```
**[4]-A1-5 Launch GitHub Codespaces and configure local Git integration.**
```
   Repository → Green Code button → Codespaces tab →
   Select "Create codespace on main"
```
After launching Codespaces, open Extensions (square icon) in the left sidebar and confirm that it's installed.
```
   - Python (ms-python.python)
   - Django
   - GitLens  (Optional)
```
**[4]-A1-6 Open VSCode in your browser → Launch New Terminal from the menu.**

@Honda-Manabu ➜ /workspaces/<project-name> (main)
```
   $ python3 –version
      Python 3.12.1
      pip install -r requirements.txt
   $ python3 -m django –version
      4.2.26
   $ python3 manage.py runserver 0.0.0.0:8000
      System check identified no issues (0 silenced).
      November 19, 2025 - 06:47:07
      Django version 4.2.26, using settings
      'my_django_project.settings'
      Starting development server at http://0.0.0.0:8000/
   Quit the server with CONTROL-C.
```
Display the Django homepage: "Hello, Django!"

The Django development server successfully starts on Codespaces
##### **References: Note (6)**  Bookmark the dedicated domain for opening the editor.
**[4]-A1-7 GitHub integration (remote connection)**

##### **References: Note (7)**　Confirming past experiences
Confirm Git initial setup
```
   PS C:\projects\<project directory>> git --version
      git version 2.50.1.windows.1
   PS C:\projects\<project directory>> git config --global user.name
      "Honda-Manabu"
   PS C:\projects\my-django-app> git config --global user.email
      "honda-m103742@coast.ocn.ne.jp"
   PS C:\projects\my-django-app> git config --list
      …
   :        exit
```
```
   PS C:\projects\<project directory>> git init
      Reinitialized existing Git repository in C:
      /projects/<project directory>/.git/
   PS C:\projects\<project directory>> git add .
      warning: in the working copy of 'my_django_project/.env.example',
      LF will be replaced by CRLF the next time Git touches it
      warning: in the working copy of 'my_django_project/conf/bitnami/
      bitnami.conf', LF will be replaced by CRLF the next time
      Git touches it
      warning: in the working copy of 'my_django_project/vhostts/
      myproject-vhost.conf', LF will be replaced by CRLF the next time
      Git touches it
   PS C:\projects\<project directory>> git commit -m "Initial commit"
      …
```
Confirm GitHub remote settings
```
   PS C:\projects\<project directory>> git remote -v
      origin https://github.com/<your user.name>/<project directory>
      .git (fetch)
      origin https://github.com/<your user.name>/<project directory>
      .git (push)
   PS C:\projects\<project directory>> git push -u origin main
      …
```
##### **References: Note (8)**  Git operations in VS Code

#### **[4]-A2 Preparation on AWS Lightsail**

For information on creating and initializing a Bitnami Django instance, see [2] Creating an AWS Lightsail (Bitnami Django) instance.

##### **References: Note (9)** 　Verifying Completion
**[4]-A2-1 Setting up Git on your Lightsail Django instance**

Connect via SSH using PuTTY or the SSH button in the Lightsail instance's connection tab:
```
   bitnami@ip-172-26-15-83:~$ sudo apt update Get:1
   file:/etc/apt/mirrors/debian.list Mirrorlist [38 B]
   …
   2 packages can be upgraded. Run 'apt list --
   upgradable' to see them.
```
```
   bitnami@ip-172-26-15-83:~$ sudo apt install git -y
   Reading package lists... Done
   …
   git is already the newest version (1:2.39.5-
   0+deb12u2). 0 upgraded, 0 newly installed, 0
   to remove and 2 not upgraded.
```
**[4]-A2-2 Display your Lightsail public key and register it on GitHub.**

Generate a key (Ed25519)(with the SSH connection established above)
```
   ssh-keygen -t ed25519 -C "your-email@example.com"
   (Your GitHub registered email address)
   (Press Enter repeatedly.)
   Enter file in which to save the key
      (/home/bitnami/.ssh/id_ed25519):
   Enter passphrase (empty for no passphrase):
   Enter same passphrase again:
      SHA256:sxwE8bJBU05zoy4VH0AcTEDllrfzPyrn38WK
      ZSOApdYyour-email@example.com
      The key's randomart image is:
      +--[ED25519 256]--+
      | .BX@o+ |
      | . BoB o |
      | o X + |
      | O * . |
      | o S E |
      | + + + . |
      | o o + o|
      | . .*.+.|
      | ++o+..|
      +----[SHA256]-----+
```
Create two files: ~/.ssh/id_ed25519 (private key) and ~/.ssh/id_ed25519.pub (public key)

Display your public key and Register on GitHub
```
   cat ~/.ssh/id_ed25519.pub

   Copy the displayed key → GitHub Click your profile
   icon → Settings → In the left sidebar, under
   "Access," click SSH and GPG keys → New SSH key →
   Title:Lightsail Django → Key:Paste → Add SSH key
```
Confirming the connection
```
   bitnami@ip-172-26-15-83:~$ ssh -T git@github.com
(first time connection)
   The authenticity of host 'github.com
   (20.27.177.113)'can't be established. ED25519 key
   fingerprint is SHA256:+DiY3wvvV6TuJJhbpZisF/
   zLDA0zPMSvHdkr4UvCOqU.
   This key is not known by any other names.
   Are you sure you want to continue connecting
   (yes/no/[fingerprint])?
   yes                     (y Not possible)
   Warning: Permanently added 'github.com' (ED25519) to
   the list of known hosts.
   Hi Honda-Manabu! You've successfully authenticated,
   but GitHub does not provide shell access.
```
**[4]-A2-3 Clone a Django project from GitHub to Lightsail**

Check the URL at the top of your GitHub repository.
```
   https://github.com/[your user.name]/[your repository name]
```
Execute git clone and verify.
```
   bitnami@ip-172-26-15-83:/opt/bitnami/projects$ git clone
   git@github.com:Honda-Manabu/my-django-app.git
      Cloning into 'my-django-app'...
      remote: Enumerating objects: 47, done.
      …Resolving deltas: 100% (12/12), done.
   bitnami@ip-172-26-15-83:/opt/bitnami/projects$ ls -l
   /opt/bitnami/projects
      total 12
      drwxr-xr-x 5 bitnami bitnami 4096 Nov 21 21:56 my-django-app
      drwxr-xr-x 6 bitnami daemon 4096 Oct 12 23:07 myproject
      drwxr-xr-x 5 bitnami bitnami 4096 Nov 1 11:48 venv
```
**[4]-A2-4 Create a separate venv for each project (my-django-app)**

The procedure is the same as [4]-A1-1.
```
   cd /opt/bitnami/projects/my-django-app
   /opt/bitnami/python/bin/python3 -m venv venv
   source venv/bin/activate

   ((venv) ) bitnami@ip-172-26-15-83:
      pip install --upgrade pip
      pip install -r requirements.txt
```
Modify settings.py ALLOWED_HOSTS
```
   [ host.strip() for host in os.getenv("DJANGO_
   ALLOWED_HOSTS", "").split(",") if host.strip() ]
   →
   ALLOWED_HOSTS = ['<your domain>',
      'www.<your domain>',
      '00.00.00.000',     #<your ip address>
      '127.0.0.1',
      'localhost',
      ]
```
**[4]-A2-5 Django DB migration and static file collection**

Continue with the above virtual environment active.
```
   ((venv) ) bitnami@ip-172-26-15-83:/opt/bitnami/projects/
   my-django-app$
         ./venv/bin/python manage.py migrate
         Operations to perform:
          Apply all migrations: admin, auth, contenttypes,
          sessions Running migrations:
         No migrations to apply.

   (Set STATIC_ROOT)
         python manage.py collectstatic --noinput
         125 static files copied to '/opt/bitnami/projects/
         my-django-app/staticfiles'.
```
**[4]-A2-6 Verify the Django development server is working**
```
   ((venv) ) bitnami@ip-172-26-15-83:/opt/bitnami/projects/
   my-django-app$
      python manage.py runserver 0.0.0.0:8000
         Watching for file changes with StatReloader
         Performing system checks...
         System check identified no issues (0 silenced).
         November 25, 2025 - 04:29:56
         Django version 4.2.26, using settings
         'my_django_project.settings'
         Starting development server at http://0.0.0.0:8000/
         Quit the server with CONTROL-C.

   ((venv) ) bitnami@ip-172-26-15-83:/opt/bitnami/projects/my-django-app$ curl -I http://<00.00.00.000>:8000/
      HTTP/1.1 200 OK
      ...
      Hello, Django!
```
##### **References: Note (10)** Alternatively, run curl
### **[4]-Procedure B**
#### **[4]-A3 Django Settings (Second Half)**

**[4]-A3-1 Gunicorn startup test and persistence**
##### **References: Note (11)** Verifying Gunicorn installation
Test Gunicorn startup
```
   gunicorn --bind 0.0.0.0:8000 my_django_project.wsgi
   :application
      ...
      [2025-11-26 21:32:13 +0900] [918406] [INFO] Booting worker
       with pid: 918406
```
Access http://00.00.00.000:8000/ and check if it displays.
            \<Your IP address>

**[4]-A3-2 Run Gunicorn as a resident service to automatically start it**

Create mydjango.service: ChatGPT support
```
   [Unit]
   Description=Gunicorn for my-django-app
   After=network.target

   [Service]
   User=bitnami
   Group=www-data
   WorkingDirectory=/opt/bitnami/projects/my-django-app
   Environment="PATH=/opt/bitnami/projects/my-django-app/venv/bin"
   ExecStart=/opt/bitnami/projects/my-django-app/
   venv/bin/gunicorn \
      --workers 3 \
      --bind unix:/opt/bitnami/projects/my-django-app/
      gunicorn.sock \
   my_django_project.wsgi:application

   Restart=always

   [Install]
   WantedBy=multi-user.target
```
Place it in /etc/systemd/system/mydjango.service.
##### **References: Note (12)** Methods other than sudo nano
Execute sequentially over an SSH connection
```
   bitnami@ip-172-26-15-83:/opt/bitnami/projects/my-django-app$
   sudo systemctl daemon-reload
   bitnami@ip-172-26-15-83:/opt/bitnami/projects/my-django-app$
   sudo systemctl enable mydjango Created symlink
      /etc/systemd/system/multi-user.target.wants/mydjango.service → /etc/systemd/system/mydjango.service.
   bitnami@ip-172-26-15-83:/opt/bitnami/projects/my-django-app$
   sudo systemctl start mydjango
   bitnami@ip-172-26-15-83:/opt/bitnami/projects/my-django-app$
   sudo systemctl status mydjango
      ● mydjango.service - Gunicorn for my-django-app Loaded:
      ．．．
      Nov 27 12:15:25 ip-172-26-15-83 gunicorn[922395]: [2025-11-27 12:15:25 +0900] [>
      lines 1-20/20 (END)

  (Stop Gunicorn:) Ctrl + C 
```
##### **References: Note (13)** Memo
 Regarding the following part [4]-A4, I cannot provide the execution procedure for the reasons mentioned above memo, so I will search for the current situation and present the work content.

**[4]-A4-1 Django settings: Modify settings.py**

Adding a static IP address of AWS Lightsail to [4]-A2-4 settings.py ALLOWED_HOSTS, was done at this point.
Also check the following:
```
   settings.py
      STATIC_URL = 'static/'
      STATIC_ROOT = BASE_DIR / "staticfiles"
```
**[4]-A4-2 Modify /opt/bitnami/apache/conf/httpd.conf**

Comment out and Add last line
```
   # Secure (SSL/TLS) connections
   # Include conf/extra/httpd-ssl.conf"
   # Memory settings
   Include "/opt/bitnami/apache/conf/bitnami/httpd.conf"
```
##### **References: Note (14)** caution
### **warning:** Bitnami's default settings must be maintained on the following settings.
Even if you try to replicate this section, various issues will arise depending on the environment and slight differences in settings.

**[4]-A4-3 Create only one Django.conf file in /opt/bitnami/apache/conf/vhosts.**
mydjango-vhost: (Name can be changed,conventionally, the project name is used.)
```
<VirtualHost *:80>
    ServerName michealfamily.com
    ServerAlias www.michealfamily.com

    # 静的ファイル
    Alias /static /opt/bitnami/projects/my-django-app/staticfiles
    <Directory /opt/bitnami/projects/my-django-app/staticfiles>
        Require all granted
    </Directory>
    # Gunicornへのプロキシ設定を安定化
    <Proxy http://127.0.0.1:8000>
        ProxySet timeout=60
    </Proxy>

    ProxyPreserveHost On
    ProxyPass / http://127.0.0.1:8000/
    ProxyPassReverse / http://127.0.0.1:8000/
    # Gunicorn UNIX socket
    #ProxyPass / unix:/opt/bitnami/projects/my-django-app/gunicorn.sock|http://localhost/
    #ProxyPassReverse / unix:/opt/bitnami/projects/my-django-app/gunicorn.sock|http://localhost/

    ErrorLog "/opt/bitnami/apache/logs/mydjango-error.log"
    CustomLog "/opt/bitnami/apache/logs/mydjango-access.log" combined
</VirtualHost>

<VirtualHost *:443>
    ServerName michealfamily.com
    ServerAlias www.michealfamily.com

    SSLEngine on
    SSLCertificateFile "/opt/bitnami/letsencrypt/certificates/michealfamily.com.crt"
    SSLCertificateKeyFile "/opt/bitnami/letsencrypt/certificates/michealfamily.com.key"
    #SSLCertificateFile "/opt/bitnami/apache/conf/bitnami/certs/server.crt"
    #SSLCertificateKeyFile "/opt/bitnami/apache/conf/bitnami/certs/server.key"
    <Proxy http://127.0.0.1:8000>
        ProxySet timeout=60
    </Proxy>
    ProxyPreserveHost On
    ProxyPass / http://127.0.0.1:8000/
    ProxyPassReverse / http://127.0.0.1:8000/

    #ProxyPass / unix:/opt/bitnami/projects/my-django-app/gunicorn.sock|http://localhost/
    #ProxyPassReverse / unix:/opt/bitnami/projects/my-django-app/gunicorn.sock|http://localhost/

    ErrorLog "/opt/bitnami/apache/logs/mydjango-error.log"
    CustomLog "/opt/bitnami/apache/logs/mydjango-access.log" combined
</VirtualHost>
```
ChatGPT's initial code is only eight lines long, but the original is Bitnami's default settings (the code to be modified below), and we created it to modify based on the log and error messages.

**[4]-A4-4 Modify /opt/bitnami/apache/conf/bitnami/bitnami.conf**

Of the 40 lines of code, only the fourth line remains; the rest all comment out. Add an Include line:

bitnami.conf:
```
   EnvIf X-Forwarded-Proto https HTTPS=on
   ．．．
   Include "/opt/bitnami/apache/conf/vhosts/mydjango-vhost.conf"
```
**[4]-A4-5 Modifying bitnami-ssl.conf**

Change the certificate directory and file name. Adding an ErrorDocument is optional.

bitnami-ssl.conf：
```
   ．．．
   SSLCertificateFile "/opt/bitnami/letsencrypt/certificates
   /michealfamily.com.crt"
   SSLCertificateKeyFile "/opt/bitnami/letsencrypt/certificates
   /michealfamily.com.key"
   ．．．
   # Error Documents
   ErrorDocument 503 /503.html
```
##### **References: Note (15)** stumble
**[4]-A4-6 Check for Apache errors and restart**
```
bash
   sudo apachectl -t
      Syntax OK
   sudo /opt/bitnami/ctlscript.sh restart apache
      Restarted apache
```
Check the connection.
curl -I http://00.00.00.000/
##### **References: Note (16)** Configuring for a Docker environment
### **[5]- A Docker environment running Linux-based software on Windows and DB switching to a PostgreSQL**
### **[5]-B Migrating to a production-prerequisite database: PostgreSQL**
##### **References: Note (17)** Memo: Advice for my future self.
#### **[5-B1-0] Understand the default configuration of PostgreSQL**
(1) The default data directory in Bitnami is located at
/bitnami/postgresql/data.

(2) Bitnami configures a default superuser role with a name of postgres.
```
   Database username: postgres.
   Database password: The same as the application password.
```
(3) The PostgreSQL configuration files will be located in the following paths:
```
   * PostgreSQL configuration settings file:
   */opt/bitnami/postgresql/conf/postgresql.conf*
   * PostgreSQL client authentication configuration file:
   */opt/bitnami/postgresql/conf/pg_hba.conf*.
```
(4) The default port in which PostgreSQL listens is 5432.

(5) Connect to PostgreSQL
```
(SSH Connection)
   psql -U postgres
   Password for user postgres:[](Display Blind)
   django_db=>
   \q
```
For more information, see the URL below and the links it contains.
```
   https://docs.bitnami.com/general/infrastructure/django/get-started/understand-default-config/
 ```
#### **[5]-B1-1 Installing PostgreSQL**
SSH Connection

Updating Package Information
```
   bitnami@ip-172-26-15-83:~$ sudo apt update
   Get:1 file:/etc/apt/mirrors/debian.list Mirrorlist [38 B]
   ...
   Get:14 https://cdn-aws.deb.debian.org/debian-security bookworm-security/main amd    64 Packages [297 kB]
   Fetched 1,275 kB in 1s (1,450 kB/s)
   Reading package lists... Done
   Building dependency tree... Done
   Reading state information... Done
   3 packages can be upgraded. Run 'apt list --upgradable' to see them.
```
Install PostgreSQL and Related Packages
```
   bitnami@ip-172-26-15-83:~$ sudo apt install postgresql postgresql-contrib -y
   Reading package lists... Done
   ... (About 180 lines)
   Processing triggers for libc-bin (2.36-9+deb12u13) ...
```
Check the PostgreSQL service status
```
   bitnami@ip-172-26-15-83:~$ sudo systemctl status postgresql
   ● postgresql.service - PostgreSQL RDBMS Loaded:
   …
   Active: active (exited) since Wed 2026-02-18 20:42:47 JST; 4min 14s ago
   …
```
#### **[5]-B1-2 Connect to PostgreSQL and create a role**
SSH Connection Continued

Switch to the postgres user and start psql
```
   bitnami@ip-172-26-15-83:~$ sudo -i -u postgres
      sudo: unable to change directory to /home/postgres: No such file or directory
      $

      $ psql
      postgres=#

      postgres=# CREATE USER django_user WITH PassWORD 'HM31764713DB';
         CREATE ROLE
      postgres=# CREATE DATABASE django_db OWNER django_user;
         CREATE DATABASE
      postgres=# \q
      $ exit
      $ bitnami@ip-172-26-15-83:~$
```
At this point, ChatGPT did not understand the PostgreSQL rules in [5-B1-0], and the steps in [5]-B1-2 were ultimately ineffective. Using Gemini, I resolved the issue and decided to switch.

Log in to the server
```
   Use the password shown below.
      cat /home/bitnami/bitnami_credentials

   (Role creation omitted)

   bitnami@ip-172-26-15-83:/$ psql -U django_user -d django_db -h 127.0.0.1
      Password for user django_user:
      psql (15.13)
      Type "help" for help.

      django_db=>
         \q (Finished or)
         \c postgres → postgres=#
```
#### **[5]-B1-3 Changed Django settings and modified settings.py**
Preparation steps before running migrate.
```
settings.py modifications
   DATABASES = {
   'default': {
   'ENGINE': 'django.db.backends.postgresql',
   'NAME': 'django_db',
   'USER': 'django_user',
   'PASSWORD': 'HM31764713DB', 'HOST':
   '127.0.0.1', 'PORT': '5432',
      }
   }
```

#### **[5]-B1-4 Migration: Create a table on PostgreSQL.**
SSH: Change to the project root directory
```
   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$ python manage.py migrate
      Operations to perform:
        Apply all migrations: admin, auth, contenttypes, sessions
      Running migrations:
        Applying contenttypes.0001_initial... OK
        ...
        Applying sessions.0001_initial... OK
```
Create an administrator account
```
   bitnami@ip-172-26-15-83:/opt/bitnami/projects/my-django-app$ python manage.py createsuperuser
      Username (leave blank to use 'bitnami'):
         honda
      Email address:
         honda-m103742@coast.ocn.ne.jp
      Password:            (Not displayed)
      Password (again):
      Superuser created successfully.
```
Start the development server and verify operation
```
   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   python manage.py runserver
      Watching for file changes with StatReloader
      Performing system checks...

      System check identified no issues (0 silenced).
      Error: That port is already in use.　(Note*)

   Access http://127.0.0.1:8000/
      Hello, Django!
```
##### **References: Note (18)**  (Note *)What the error means

After the countermeasure：Verify the integration (read/write) between Django and PostgreSQL
```
   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   python manage.py runserver 0.0.0.0:8001
```
Access http://52.69.81.143:8001/admin

Launch the admin page. Add a new test user, and it will appear in the list, and the details screen will also be displayed.
### **[5]-C Docker installation**
### **[5]-C1 Preparation work**
#### **[5]-C1-1 Creating a Docker blueprint (Dockerfile)**
Create it in the project's root directory (Created by Gemini)
```
Dockerfile
   # 1. ベースとなる画像（Python 3.12）
   FROM python:3.12-slim
   # 2. 環境変数の設定（Pythonがログを即座に出力するようにする）
   ENV PYTHONDONTWRITEBYTECODE 1
   ENV PYTHONUNBUFFERED 1
   # 3. コンテナ内の作業ディレクトリを作成・設定
   WORKDIR /app
   # 4. 依存関係のインストールに必要なシステムパッケージを導入（PostgreSQL用）
   RUN apt-get update && apt-get install -y \
      libpq-dev \
      gcc \
      && rm -rf /var/lib/apt/lists/*
   # 5. requirements.txtをコピーしてライブラリをインストール
   COPY requirements.txt /app/
   RUN pip install --no-cache-dir -r requirements.txt
   # PostgreSQL接続用のライブラリを追加でインストール
   RUN pip install psycopg2-binary
   # 6. プロジェクトの全ファイルをコンテナにコピー
   COPY . /app/
   # 7. Djangoを起動するコマンド　（本番環境ではgunicorn に書き換え）
   CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
```
#### **[5]-C1-2 Create a configuration file (docker-compose.yml) for launching containers**
Connect both the "Django" and "PostgreSQL" containers
Create this in the project's root directory, just like the Dockerfile (Created by Gemini)
```
docker-compose.yml
   version: '3.8'
   services:
      db:
         image: postgres:15
         volumes:
            - postgres_data:/var/lib/postgresql/data/
         environment:
            - POSTGRES_DB=your_db_name
            - POSTGRES_USER=your_user_name
            - POSTGRES_PASSWORD=your_password
      web:
         build: .
         command: python manage.py runserver 0.0.0.0:8000
         volumes:
            - .:/app
         ports:
            - "8001:8000"
         depends_on:
            - db
         environment:
            - DATABASE_HOST=db your_user_name:your_password@db:5432/your_db_name
   volumes:
      postgres_data:
```
#### **[5]-C1-3 Modify settings.py**
```
Python
   import os
   (--- omitted ---)
   ALLOWED_HOSTS = [
      (--- omitted ---)
      'web',  # Dockerコンテナ名でのアクセスを許可
   ]
   (--- omitted ---)
   DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'django_db',
        'USER': 'django_user',
        'PASSWORD': 'HM31764713DB',
        # Docker環境なら 'db'、それ以外なら '127.0.0.1' を使う設定
        'HOST': os.environ.get('DATABASE_HOST', '127.0.0.1'),
        'PORT': '5432',
      }
   }
```
#### **[5]-C1-4 Push and pull the entire program from the server to my local machine via GitHub**
First, describe the push process

Fix any errors in the Git initial settings (commit signatures)
```
Bash
   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   git config --global user.email
   "honda-m103742@coast.ocn.ne.jp"

   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   git config --global user.name "honda"

```
Set the merge method to "merge," incorporate and merge the changes from GitHub, then stage and commit the changes
```
   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   git pull origin main
      remote: Enumerating objects: 68, done.
      ...
      hint: invocation.
      fatal: Need to specify how to reconcile divergent branches.

   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$ git add .

   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   git commit -m "Migrate to PostgreSQL and add Docker config"
      [main 1d24293] Migrate to PostgreSQL and add Docker config
      4 files changed, 71 insertions(+), 5 deletions(-)
      create mode 100644 Dockerfile
      create mode 100644 docker-compose.yml
```
And then push to GitHub
```
   bitnami@ip-172-26-15-83:/opt/bitnami/
   projects/my-django-app$
   git push origin main
      Enumerating objects: 17, done.
      ...
      To github.com:Honda-Manabu/my-django-app.git
         6d2208c..194c7e4  main -> main
```
#### **[5]-C1-5 Install Docker Desktop (AMD64)**
https://www.docker.com/ja-jp/products/docker-desktop/

Download and run Installer.exe

After installation is complete, you'll be prompted to reboot

After rebooting, the "WSL 2 installation" will automatically launch, so select Run. Once finished, Docker will launch and the initial screen will appear
##### **References: Note (19)** Go through the account creation process
On the dashboard (the screen with the whale icon), when the status bar says "Engine running" (green), you're ready to go.


#### **[5]-C1-6 Create a working folder for linking to the GitHub repository**
Open that folder(C:\django-docker-project) in Vs Code and open a terminal.
```
PowerShell
   PS C:\projects\django-docker-project> git clone https://github.com/Honda-Manabu/my-django-app.git .
      Cloning into '.'...
      remote: Enumerating objects: 122, done.
      ...
      Resolving deltas: 100% (58/58), done.
```
##### **References: Note (20)** Created previously (get the latest version):
### **[5]-C2 Starting Docker**
#### **[5]-C2-1 Starting Docker for the first time**
##### **References: Note (21)** docker-compose roles and commands
```
PowerShell
   PS C:\projects\django-docker-project>
   docker compose up --build
      time="2026-02-24T13:09:27+09:00"
      level=warning msg="C:\\projects\\django-docker-project\\docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
      [+] up 12/17
      [+] up 12/17. [⣿⣿⣿⣿⠀⣿⠀⣿⣿⣿⣿⣿⠀⡀⣿⣿] 12.64MB / 162.5MB Pulling
      ...
      web-1  |
      db-1   | 2026-02-24 04:15:34.068 UTC [62] LOG:  checkpoint starting: time
```
Open another terminal while in the above state.

            (Let your PC rest　Ctrl + C)
#### **[5]-C2-2 Create a table in an empty PostgreSQL database**
```
PowerShell
   PS C:\projects\django-docker-project> docker compose exec web python manage.py migrate
      time="2026-02-24T13:19:59+09:00" level=warning msg=
      ...
      Running migrations:
         Applying contenttypes.0001_initial... OK
         ...
         Applying sessions.0001_initial... OK
```
   Access http://localhost:8001

      Hello, Django!
#### **[5]-C2-3 Create an administrator user for the local environment**
```
PowerShell
   PS C:\projects\django-docker-project> docker compose exec web python manage.py createsuperuser
      time="2026-02-24T13:22:32+09:00" level=warning msg="C:\\projects\\django-docker-project\\docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion"
      Username (leave blank to use 'root'): R-Honda
      Email address: honda-m103742@coast.ocn.ne.jp
      Password: 　　　　　　　　　　　（Hon1953M）
      Password (again):
   Superuser created successfully.
```
   Access http://localhost:8001/admin
### **[5]-C3　Reorganize GitHub operations**
#### **[5]-C3-1 Data and environment-dependent values ​​are not pushed to GitHub**
Exclude them from management using the .gitignore file.
```
.gitignore
   # Python
   __pycache__/
   *.py[cod]
   *$py.class
   # Virtual environments
   venv/
   .venv/

   # Django migrations
   *.sqlite3
   *.log
   media/
   staticfiles/

   # Environment variables
   .env

   # Docker
   .docker/

   # VS Code settings
   .vscode/
   *.swp
   # OS-specific files
   .DS_Store
   Thumbs.db
```
Remove SQLite:Now that PostgreSQL is running, delete the unnecessary db.sqlite3.
```
rm db.sqlite3
```
Delete cache.
```
   PS C:\projects\django-docker-project>
   git rm -r --cached db.sqlite3
```
**[5]-C3-2 In addition to source code, configuration files are also pushed to GitHub**

However, for security reasons, secret keys, database passwords, etc. should be stored in environment variables and excluded from being pushed.

Modify settings.py
```
Python
   (--- omitted ---)
   # SECURITY WARNING: keep the secret key used in production secret!
   SECRET_KEY = os.environ.get("DJANGO_SECRET_KEY", "fallback-secret-key")

   # SECURITY WARNING: don't run with debug turned on in production!
   DEBUG = os.environ.get("DJANGO_DEBUG", "False") == "True"

   ALLOWED_HOSTS = ['michealfamily.com',
      'www.michealfamily.com',
      '52.69.81.143',
      '127.0.0.1',
      'localhost',
      'web', # Dockerコンテナ名でのアクセスを許可
      ]
      #host.strip() for host in os.getenv("DJANGO_ALLOWED_HOSTS", "").split(",") if host.strip()
      #]
      CSRF_TRUSTED_ORIGINS = [
         origin.strip() for origin in os.getenv("DJANGO_CSRF_TRUSTED_ORIGINS", "").split(",") if origin.strip()
      ]
   (--- omitted ---)
      DATABASES = {
         'default': {
            'ENGINE': 'django.db.backends.postgresql',
            'NAME': os.environ.get('POSTGRES_DB', 'django_db'),
            'USER': os.environ.get('POSTGRES_USER', 'django_user'),
            'PASSWORD': os.environ.get('POSTGRES_PASSWORD', 'HM31764713DB'),
            # Docker環境なら 'db'、それ以外なら '127.0.0.1' を使う設定
            #'HOST': os.environ.get('DATABASE_HOST', '127.0.0.1'),
            'HOST': os.environ.get('DATABASE_HOST', 'db'),
            'PORT': os.environ.get('DATABASE_PORT', '5432'),
         }
      }
```
**[5]-C3-3 Create an .env file and update it to docker-compose.yml**

Create a .env file for Gemini as an example
```
.env
   # Django基本設定
   DJANGO_SECRET_KEY='HM31764713DB'
   DJANGO_DEBUG=False
   DJANGO_ALLOWED_HOSTS=michealfamily.com,www.michealfamily.com,52.69.81.143,web

   # CSRF設定
   DJANGO_CSRF_TRUSTED_ORIGINS=https://michealfamily.com,https://www.michealfamily.com

   # データベース接続情報
   DATABASE_HOST=db
   DATABASE_PORT=5432
   POSTGRES_DB=django_db
   POSTGRES_USER=django_user
   POSTGRES_PASSWORD=HM31764713DB
```
```
docker-compose.yml
   (--- omitted ---)
   web:
    build: .
    env_file:         # --- Add these two lines
      - .env          # ---
    command:
    (--- omitted ---)
```
**[5]-C3-4 Rebuild and start the Docker container**

Now that Docker is running, modify the Dockerfile from development to production (Gunicorn).
See the last line in [5]-C1-1.
```
Dockerfile
   (--- omitted ---)
   # 7.Start Gunicorn.
   CMD ["gunicorn", "--bind", "0.0.0.0:8000", "my_django_project.wsgi:application"]
```
Attention！
```
Make sure gunicorn is included in requirements.txt.
Start Docker Desktop and check that the green "Engine running" appears in the lower left.
```
Restart the Docker container.
```
Bash
   PS C:\projects\django-docker-project> docker-compose down
   ...
   PS C:\projects\django-docker-project> docker-compose up -d --build
      time="2026-03-04T01:12:19+09:00" ...
      ...
      #14 DONE 0.0s
      [+] up 2/2
      ✔ Image django-docker-project-web       Built                                                                                       3.3s
      ✔ Container django-docker-project-web-1 Recreated                                                                                   0.2s
```
#### **[5]-C3-5 Push the changes to GitHub**
Add all changed, deleted, and new files to the staging area and commit. → Push to GitHub.
```
Bash
   PS C:\projects\django-docker-project> git add .
   PS C:\projects\django-docker-project> git commit -m "Complete Docker setup with .env support and CSRF fix"
      [main e52e203] Complete Docker setup with .env support and CSRF fix
      5 files changed, 20 insertions(+), 15 deletions(-)
      delete mode 100644 db.sqlite3
   PS C:\projects\django-docker-project> git push origin main
      Enumerating objects: 15, done.
      Counting objects: 100% (15/15), done.
      Delta compression using up to 12 threads
      Compressing objects: 100% (9/9), done.
      Writing objects: 100% (9/9), 1.19 KiB | 1.19 MiB/s, done.
      Total 9 (delta 7), reused 0 (delta 0), pack-reused 0 (from 0)
      remote: Resolving deltas: 100% (7/7), completed with 6 local objects.
      To https://github.com/Honda-Manabu/my-django-app.git
         5c972a5..d61d1a3  main -> main
```
### **[6] Staging server environment generation, operation check, publication,and operational evaluation**
### **[6]-C Staging server environment generation**
#### **[6]-C1 Creating a New Instance in Lightsail**
Log in to AWS and select Lightsail from the menu. Create a new instance for staging.
Here, I made two mistakes.
```
The correct procedure is
   Click the orange "Create Instance" button
   in the upper right corner of an existing instance.
   SSH Key: Display and select the default SSH key options.
```
Since I created it from a snapshot of an existing instance and didn't know how to use the default SSH key, I had to reconfigure PuTTY and FileZilla, which I could use as-is. Since the internal .git settings were still in the state used by the old instance, I had to delete the created directory in order to perform a GitHub clone.

Initializing a New Instance
```
   Assigning a Static IP and Domain
   SSL Certificate: Running bncert-tool
```
For information on automatic SSL certificate renewal, please refer to the latter half of Note(15).
```
    (Replace the current line)
        30 6 1 * * /opt/bitnami/letsencrypt/renew-certificate.sh > /opt/bitnami/letsencrypt/renewal.log 2>&1 >
bitnami@ip-172-26-2-244:~$ sudo /opt/bitnami/letsencrypt/renew-certificate.sh
NAME:
   lego - Let's Encrypt client written in Go
USAGE:
   lego [global options] command [command options]
VERSION:
   4.15.0
．．．
print the version
/opt/bitnami/letsencrypt/renew-certificate.sh: 7: --path: not found
https://blog-michaeljp.net/ Display OK
```

#### **[6]-C2-1 Clone from GitHub to the Staging Server**
See below for the procedure and contents:

   [4]-A2-2 Generating SSH keys

Creating directories and setting permissions
```
Bash
   bitnami@ip-172-26-2-244:~$ sudo mkdir -p /opt/bitnami/projects
   bitnami@ip-172-26-2-244:~$ sudo chown $USER:$USER /opt/bitnami/projects
```
   [4]-A2-3 Cloning GitHub
#### **[6]-C2-1 Creating the .env file that is not created during cloning**
Final form of the .env file: See [5]-C3-3
```
Changes: ① Copy and paste the entire pemkey display
         ② Domain name for DJANGO_ALLOWED_HOSTS
            and CSRF settings
```
#### **[6]-C2-2 Create the image with the docker build command**
##### **References: Note (22)** Without using docker-compose
Perform docker build directly on the "host network"
```
Bash
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$
   sudo docker build --network=host -t my-django-app-web .

   [+] Building 18.9s (12/12) FINISHED
   (The rest is omitted.)
   (The DNS settings inside Docker were a bottleneck, causing repeated errors that took over 1000 seconds, but it finished in less than 20 seconds.)
```
This workaround will hinder automated deployment later on; see [7]-D-7 Adjustment.
#### **[6]-C2-3 Starting the application, migration, and checking browser access**
Container startup
```
Bash
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ docker compose up -d

   WARN[0000] /opt/bitnami/projects/my-django-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion
   ...
   ✔ Container my-django-app-web-1      Started                               0.9s
```
Database reflection
```
Bash
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ docker compose exec web python manage.py migrate

   WARN[0000] /opt/bitnami/projects/my-django-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion

   Operations to perform:
   ...
   Applying sessions.0001_initial... OK
```
Static file aggregation
```
Bash
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ docker compose exec web python manage.py collectstatic --noinput

   WARN[0000] /opt/bitnami/projects/my-django-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion

   125 static files copied to '/app/staticfiles'.
```
Final verification: Successful browser access
```
   http://blog-michaeljp.net:8001

   http://blog-michaeljp.net:8001/admin
```
#### **[6]-C2-4 Create an administrator account**
[5]-C2-3 See reference, creation is OK with the same username and password.
```
Bash
   docker compose exec web python manage.py createsuperuser
```
#### **[6]-C3 Preparing for Automated System Development Environment Deployment**
This final project is finally approaching its conclusion. Our conversations with the generating AI, driven by the desire for environmental convenience, have been fraught with unexpected procedures and repeated retries. Before embarking on the final steps towards even better environmental management, it's wise to clear out the folders and files that have become unnecessary due to the implementation of the latest, more advanced procedures—the "junk"—that we've used up to this point to master the existing procedures.
#### **[6]-C3-1 Starting from a fully synchronized state of GitHub repository, production server, and staging server**
These are the steps we will follow.As a prerequisite, both the production and staging servers have snapshots for the past week. (AWS settings)
```
   1)Currently, the local C:\projects\django-docker-project and the staging server are synchronized. The AI ​​is now assisting in finding unnecessary folders and files on the staging server.
   2)Manual deletion of unnecessary folders and files outside of Git management on the staging server
   3)Staging server Push, GitPull
   4)Clear production server directory and Gitclone
   5)Manual deletion of unnecessary folders and files outside of Git management on the production server
```
#### **[6]-C3-2　Delete virtual environments, caches, and logs in bulk**
```
Bash
   bitnami@ip-172-26-2-244:~$ rm -rf venv/ .venv/ staticfiles/ *.log db.sqlite3

   bitnami@ip-172-26-2-244:~$ find . -name "__pycache__" -type d -exec rm -rf {} +
      find: ‘./.lego’: Permission denied
```
#### **[6]-C3-3 Manual deletion on the staging server**
```
Files that were backed up before the fix and whose contents are now outdated:
          *.back.*
Remnants: /opt/bitnami/projects/my-django-app/my_django_project/conf/bitnami
          /opt/bitnami/projects/my-django-app/myapp
```
#### **[6]-C3-4 Staging, Commit, Push, Pull**
```
Bash
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git add -A
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git config --global user.email "honda-m103742@coast.ocn.ne.jp"
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git config --global user.name "Honda-Manabu"
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git commit -m "Cleanup: Remove legacy files and system-side debris"
      [main 3d5f9ef] Cleanup: Remove legacy files and system-side debris
      13 files changed, 13 insertions(+), 173 deletions(-)
      ...
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git config pull.rebase false
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git push origin main
      Enumerating objects: 18, done.
      ...
         ae344c5..0333f71  main -> main
```
### **[7] Creating a Mysite and publishing it on the web**
Finally, the development environment setup is almost complete, with only the deployment automation remaining. However, the crucial Misite webpage only has an initial screen that displays "Hello! Djang." Therefore, the next step is to start creating content. This doesn't mean I'll start operations immediately. As a project deliverable, I will create the first registered version of the Misite webpage that I will be working on going forward.

To do this, I will transfer the homepage submitted for Week 8 and link it to the (About me) page on the Misite top page (as subpages).
### **[7]-D Django implementation of the http-server startup homepage**
#### **[7]-D-1 Download to temporarily place**
Right-click the homepage folder on cs50.dev using my GitHub account and select "Download," then temporarily place it in my local Django project folder.
#### **[7]-D-2 Place the Django specification files**
Open the C/projects/django-docker-project folder in local VS Code.
Create a Django app (homepage) in the same folder.
```
Bash
   PS C:\projects\django-docker-project>python manage.py startapp homepage
      (omitted)
```
##### **References: Note (23)** Directory duplication
Create homepage/**templates/homepage/** and move the seven HTML files (rename all of them by adding "ms_" to the beginning).

Create homepage/**static/homepage/** and move styles.css, urllist.js, and the image folder into it.
#### **[7]-D-3 Modify environment settings**
Modify `my_django_project/settings.py`.
```
python settings.py
   ...
   INSTALLED_APPS = [
      ...
      'myapp',
      'homepage',   #Added this time
   ]

```
(Project-wide) Modification of `my_django_project/urls.py`
```
python urls.py
   ...
   from django.contrib import admin
   from django.urls import path, include
   from django.conf import settings
   from django.conf.urls.static import static

   urlpatterns = [
      path('admin/', admin.site.urls),
      path('', include('homepage.urls')),
      path('myapp/', include('myapp.urls')),
   ]

   if settings.DEBUG:
      urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)

```
Create homepage/urls.py.
```
python urls.py     #Added this time
   ...
   from django.urls import path
   from . import views

   app_name = 'homepage'
   urlpatterns = [
      #path('', views.index, name='index'),
      path('spage<int:num>/', views.spage, name='spage'),
   ]
```
Writing in homepage/views.py
```
python views.py
   from django.shortcuts import render
                        #Added this time
   def index(request):
      # ms_index.html を表示
      return render(request, 'homepage/ms_spage0.html')

   def spage(request, num):
      # URLの数字に基づき ms_spage1.html などを返す
      template_name = f'homepage/ms_spage{num}.html'
      return render(request, template_name)
```
#### **[7]-D-4 Modify code**
templates/homepage/base.html (New creation): Created by Gemini
```
HTML
   {% load static %}
   <!DOCTYPE html>
   <html lang="ja">
   <head>
   ...
      <title>{% block title %}My homepage{% endblock %}</title>
      ...
      <link rel="stylesheet" href="{% static 'homepage/styles.css' %}">
   </head>
   <body>
      ...
      <div class="container-xxl">
          {% include "homepage/ms_header.html" %}

         <main style="flex-grow: 1;">
               {% block content %}{% endblock %}
         </main>
        <script src="{% static 'homepage/urllist.js' %}"></script>

      <script>
         document.addEventListener("DOMContentLoaded", function () {
            var topButton = document.getElementById("top-button");

            // スクロールによるボタン表示制御
            window.addEventListener('scroll', function() {
                if (window.pageYOffset > 300) {
                    topButton.style.display = 'inline-block';
                } else {
                    topButton.style.display = 'none';
                }
            });

            // ナビゲーションのトグル制御 (Bootstrapの標準機能で動かない場合の補完)
            var toggler = document.getElementById("navbar-toggler");
            var menu = document.getElementById("navbarNavDropdown");
            if (toggler && menu) {
                toggler.addEventListener("click", function () {
                    menu.classList.toggle("show");
                });
            }
        });
      </script>
      {% block extra_js %}{% endblock %}
   </body>
   </html>
```
ms_index.html: (Gemini modified version)
```
HTML
   {% extends "homepage/base.html" %}

   {% block title %}ホーム - My homepage{% endblock %}

   {% block content %}
      <div id="main-content">
         {% include "homepage/ms_spage0.html" %}
      </div>
   {% endblock %}
This is a mistake by the generating AI. It became unnecessary after creating base.html as described above. ms_index.html has been deleted.
[7]-D-3 environment settings have been changed to the state after deletion.
```
ms_header.html (Modified version)
```
HTML
   <header id="header" class="row">
      ...
         <div class="d-flex flex-wrap gap-2">
               <a id="nav-spage0" class="btn btn-primary m-1" href="
               {% url 'homepage:index' %}
               ">ホーム</a>
               ...
               <div class="dropdown">
      ...
   </header>
```
Modification common to all .html files below

①Changed the destination page from directly specifying the file name to using Django's url tag

②Start with {% extends "homepage/base.html" %}

③Replace href="styles.css" with href="{% static 'homepage/styles.css' %}"

④Each page starts with the content's <div>
```
Example 　ms_spage(n).html
   {% extends "homepage/base.html" %}
   {% load static %}

   {% block title %}ホーム - ウェブページの構成{% endblock %}

   {% block content %}
   <div class="row">
   ...
         <img src="{% static 'homepage/images/カレンダー250201.jpg' %}" alt="カレンダー" class="img-fluid">
   ...
   </div>
   {% endblock %}
```
Modification of ms_spage3.html only: Add the attribute data-target.
```
ms_spage3.html
   <button class="btn btn-info" data-target="author1">Author Info</button>
   (The same applies to the "author2" and "author3" parts)
```
```
ms_spage3.html:JavaScript
   // Button event modification
      const targetId = this.getAttribute("data-target");
      const div = document.getElementById(targetId);
            
      if (div) {
            div.style.display = (div.style.display === "none" || div.style.display === "") ? "block" : "none";
      }
```
#### **[7]-D-5 Verify the results of the work**
In reality, there were twists and turns, such as not having Docker Desktop running or placing .html files in templates/, which caused the Django debug screen (error details report) to be displayed. Since this stems from a miscommunication with the generating AI, the following procedure assumes that everything goes smoothly.

①Open the C/projects/django-docker-project folder in local VS Code.

②Start Docker Desktop, stop and restart Docker containers.

③the container　Stop(docker compose down)and restart(docker compose up -d)

④Change the port after executing the command.
```
Bash
   PS C:\projects\django-docker-project\myapp> docker compose exec web python manage.py startapp homepage
   (--- omitted ---)
   PS C:\projects\django-docker-project\myapp> docker compose exec web python manage.py runserver 0.0.0.0:8001
```
In this state, access http://localhost:8001

Page display and link transitions are basically OK.
Some minor adjustments are needed, such as dynamic JavaScript display not working.
#### **[7]-D-6 Commit and push to GitHub, pull from the staging server**
Open the local project folder in local VS Code.
```
PowerShell
   PS C:\projects\django-docker-project> git add .
   PS C:\projects\django-docker-project> git commit -m "Add homepage app and refactor templates"
   PS C:\projects\django-docker-project> git push origin main
      (--- omitted ---)
```
Pull from the staging server.(SSH connection.)
#### **[7]-D-7 Adjustment**
(The issue of thousands or tens of thousands of characters of chat exchanges being necessary due to a mistake by the generation AI)

Then, run `docker build` directly without going through `docker-compose` and start the container.

```
Bush
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ git pull origin main
      (--- omitted ---)
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ docker build --network host -t my-django-app-web .
      [+] Building 17.8s (12/12) FINISHED                              docker:default
      ...
      => => unpacking to docker.io/library/my-django-app-web:latest             2.0s
   bitnami@ip-172-26-2-244:/opt/bitnami/projects/my-django-app$ docker compose up -d
      [+] up 2/2
      ✔ Container my-django-app-db-1  Running                                    0.0s
      ✔ Container my-django-app-web-1 Started                                    4.9s
```
https://blog-michaeljp.net/ Display successful.

However, this workaround was problematic. Unless the cause of the build error with docker compose is identified and resolved, the process will have to be redone every time deployment or cloning occurs, preventing automation.
```
C:\projects\django-docker-project\
├── docker-compose.yml
├── Dockerfile
├── manage.py
├── my_django_project/  (settings.py etc)
└── myapp/              (.env,models.py, admin.py etc)
```
docker-compose.yml must be located directly under the project folder, just like manage.py. For some reason, they were under my_django_project/, probably due to a careless mistake somewhere.

Modify [5]-C1-2 docker-compose.yml as follows.
```
docker-compose.yml
   #version: '3.8'
   ...
      web:
         build: .
         command: >
            sh -c "python manage.py migrate --noinput &&
                  python manage.py runserver 0.0.0.0:8000"
   ...
```
Modify settings.py
```
Python
   ...
   STATIC_URL = '/static/'

   STATIC_ROOT = BASE_DIR / "staticfiles"

   STATICFILES_DIRS = [
      BASE_DIR / "homepage" / "static",
   ]
```
The AI's suggestion to modify .github/workflows/deploy-docs.yml is invalid.
The AI ​​suggestion to modify .github/workflows/deploy-docs.yml is invalid. The name of the Environment secrets in GitHub Actions is SSH_PRIVATE_KEY, so delete it. Re-register both Staging and Production with BITNAMI.
```
Environment variables
Reference
 https://github.com/Honda-Manabu/my-django-app/settings/environments/13851764540/edit  
```
### **[7]-E Automation of Deployment and Presentation of the Final Development and Operational Environment for Local, Staging, and Production**
#### **[7]-E-1 Creating deploy-docs.yml**
The first time I automated the deployment for 'README.md', it was very simple.
(Created by Gemini)
```
deploy-docs.yml
   name: Deploy Documentation

on:
  push:
    branches:
      - main
      - staging
    paths:
      - 'README.md'
      - 'note.md'

jobs:
  deploy:
    environment: ${{ github.ref_name == 'main' && 'Production' || 'Staging' }}
    runs-on: ubuntu-latest
    steps:
      - name: Deploy to Server via SSH
        uses: appleboy/ssh-action@master
        with:
          host: ${{ secrets.SERVER_HOST }}
          username: ${{ secrets.SERVER_USER }}
          key: ${{ secrets.SSH_PRIVATE_KEY }}
          port: ${{ secrets.SSH_PORT || 22 }}
          script: |
            cd ${{ secrets.REMOTE_PATH }}
            git pull origin ${{ github.ref_name }}
```
##### **References: Note (24)** Deployment processes
Deployment involves re-executing a series of processes in addition to GitHub Pull.

The deployment process will be configured to start from a local environment, via StagingSSH connection, or GitHub Actions, allowing users to choose between deploying only the first half (Staging), only the second half (Production), or both, depending on the situation.

The following is the code I finally arrived at.
```
deploy-docs.yml
   name: Deploy Documentation

   on:
      push:
         branches:
         - main
      
```
##### **References: Note (25)** GitHub Actions bug
#### **[7]-E-2 Solution for broken display in production only (styles not loaded, images not displayed)**
Besides cookies, speed improvements are achieved everywhere through process optimization (following past practices) (Docker, Django, Apache), and simply modifying the code or configuration is often ineffective. Furthermore, even if it works locally, the display may break in the server environment, requiring modifications to settings (such as .env, *-vhost.conf and Complete reset and restart) to handle the differences between local and online environments.

Here are the steps to finally begin fixing the style issues.However, regarding HTML/CSS, I would love to use media queries to adjust settings based on screen size and convert fixed values ​​(px) to relative units (vh/rem/%), but given the circumstances so far, it doesn't seem like (the free Gemini) is good at that. So, I'll leave the level of completion for the future and prioritize submitting the final project.
#### **[7]-E-3 Email receiving settings for production deployment**
I may submit my final project assignment, but since the production environment is live, I should ensure that I am able to receive contact.

Gemini's presentation

The procedure involves first verifying the script Json's operation by logging actions without actually sending emails, and then applying for email authentication within the server environment.
Implement the logic to process requests from the Fetch API and actually send emails.Next, I will test email sending in the staging environment using Python's PowerShell. I am documenting this here as it may be useful for others working in different environments; the following details represent the final API-based implementation.

ChatGPT's presentation                         
```
views.py
   import json
   import logging
   import requests
   from django.http import HttpResponse
   from django.shortcuts import render
   from django.http import JsonResponse
   from my_django_project.common.mail.ses import send_mail
   from django.conf import settings
   from django.views.decorators.csrf import csrf_exempt

   ...
   logger = logging.getLogger(__name__)

   def contact_send(request):
      if request.method == 'POST':
         try:
            data = json.loads(request.body)
            
            name = data.get('name')
            email = data.get('email')
            subject = data.get('subject', 'No Subject')
            message = data.get('message')

            if not name or not email or not message:
                return JsonResponse({'status': 'error', 'message': 'Missing required fields.'}, status=400)

            email_body = f"名前: {name}\nメールアドレス: {email}\n\n件名: {subject}\n\n【本文】: {message}"
            
            result = send_mail(
                subject=f"[お問い合わせ] {subject}",
                body=email_body,
                recipient=settings.CONTACT_RECIPIENT_EMAIL,
            )
            #debuggyou
            #print(result)
            if not result["success"]:
                raise Exception(result["error"])
            return JsonResponse({'status': 'success'})
         except Exception as e:
            logger.error(f"Contact form error: {str(e)}")
            return JsonResponse({'status': 'error', 'message': str(e)}, status=500)
      return JsonResponse({'status': 'error', 'message':'Invalid method'}, status=405)

   @csrf_exempt
   def ses_bounce_webhook(request):
      if request.method == 'POST':
         try:
            notification = json.loads(request.body)
            
            # 1. AWS SNS の購読確認（初回設定時に必要）
            if notification.get('Type') == 'SubscriptionConfirmation':
                subscribe_url = notification.get('SubscribeURL')
                requests.get(subscribe_url)
                logger.info("SNS Subscription Confirmed")
                return HttpResponse('OK')

            # 2. 実際の通知処理（Notification）
            if notification.get('Type') == 'Notification':
                message = json.loads(notification.get('Message'))
                
                # SESの通知タイプが Bounce かチェック
                if message.get('notificationType') == 'Bounce':
                    bounce = message.get('bounce')
                    bounce_recipients = bounce.get('bouncedRecipients', [])
                    
                    for recipient in bounce_recipients:
                        bounced_email = recipient.get('emailAddress')
                        logger.error(f"【警告】メールがバウンスしました。宛先不明: {bounced_email}")
                        # ここでDBのフラグを更新したり、システム管理者に通知を飛ばす処理を記述
                        #先頭に　import requests
                return HttpResponse('OK')
                
         except Exception as e:
            logger.error(f"SNS Webhook Error: {str(e)}")
            return HttpResponse('Internal Error', status=500)

      return HttpResponse('Method Not Allowed', status=405)
```
```
ms_contact.html
   ...
   <!-- Input Form -->
   <form id="contact-form" method="post">
      {% csrf_token %}
      <input type="text" name="name" id="field-name">
      <input type="email" name="email" id="field-email">
      <input type="text" name="subject" id="field-subject">
      <textarea name="message" id="field-message" rows="5"></textarea>
      <button type="submit" id="btn-send" class="send-btn"></button>
   </form>

   <script>
      const contactData = {
         'ja': {
            'intro': `コミュニティのページに書いたことを行動に移し、コミュニティの活動を世界的なものにするための方法を検討します。
   オードリー・タンが提唱し、安野貴博がチーム未来を立ち上げた手法に詳しい方（AIエンジニア）を求めます。
   趣旨に賛同し連絡をいただき会員になっていただいた方々で話し合い、形を築いていくためにこの場所を提供します。`,
            'heading': "会話しましょう。 クリックして情報を入力してください。",
            'subheading': "本田 学 宛",
            'placeholders': {
                'name': "お名前 *",
                'email': "メールアドレス *",
                'subject': "件名",
                'message': "メッセージ"
            },
            'sendBtn': "送信",
            'successMsg': "メールが送信されました。返事をお待ちください。",
            'labels': { 'name': '名前', 'email': 'メール', 'subject': '件名', 'message': '本文' },
            'achTitle': "事績",
            'achContent': ""
            
         },
         'en': {
            'intro': `We will put into action what we've written on the community page and explore ways to make the community's activities global.
   We are seeking someone (AI engineer) familiar with the methodology advocated by Audrey Tang and used by Takahiro Yasuno to establish Team Mirai.
   This space is provided for discussion and shaping among those who agree with the purpose, contact us, and become members.`,
            'heading': "Let's Talk. Please click to enter your information.",
            'subheading': "To Honda Manabu",
            'placeholders': {
                'name': "Your Name *",
                'email': "Email Address *",
                'subject': "Subject",
                'message': "Message"
            },
            'sendBtn': "SEND",
            'successMsg': "The email has been sent. Please wait for a reply.",
            'labels': { 'name': 'Name', 'email': 'Email', 'subject': 'Subject', 'message': 'Message' },
            'achTitle': "Achievements",
            'achContent': ""
         }
      };

      let currentLang = 'en';

      function switchLanguage(lang) {
         const data = contactData[lang];
         if (!data) return;

         document.getElementById('contact-text-p').innerText = data.intro;
         document.getElementById('contact-heading').innerText = data.heading;
         document.getElementById('contact-subheading').innerText = data.subheading;
         document.getElementById('achievements-title').innerText = data.achTitle;
         document.getElementById('achievements-content').innerText = data.achContent;

         const nameField = document.getElementById('field-name');
         const emailField = document.getElementById('field-email');
         const subjectField = document.getElementById('field-subject');
         const messageField = document.getElementById('field-message');
         const sendBtn = document.getElementById('btn-send');

         nameField.placeholder = data.placeholders.name;
         emailField.placeholder = data.placeholders.email;
         subjectField.placeholder = data.placeholders.subject;
         messageField.placeholder = data.placeholders.message;
         sendBtn.innerText = data.sendBtn;
      }

      document.addEventListener("DOMContentLoaded", function() {
         const savedLang = localStorage.getItem('selectedLang') || 'en';
         switchLanguage(savedLang);
      // フォーム送信処理
         const contactForm = document.getElementById('contact-form');
         if (contactForm) {
            contactForm.addEventListener('submit', function(event) {
               event.preventDefault();
        
               const lang = localStorage.getItem('selectedLang') || 'en';
               const dataLabels = contactData[lang].labels;
               const responseArea = document.getElementById('form-response-area');

               const payload = {
                  name: document.getElementById('field-name').value,
                  email: document.getElementById('field-email').value,
                  subject: document.getElementById('field-subject').value,
                  message: document.getElementById('field-message').value
               };

               fetch('{% url "contact_send" %}', {
                  method: 'POST',
                  headers: {
                     'Content-Type': 'application/json',
                     'X-CSRFToken': '{{ csrf_token }}'
                  },
                  body: JSON.stringify(payload)
               })
               .then(response => {
                  if (!response.ok) {
                     throw new Error('Server responded with ' + response.status);
                  }
                  return response.json();
               })
               .then(data => {
                  if (data.status === 'success') {
                        const submittedDataHtml = `
                           <strong>${dataLabels.name}:</strong> ${payload.name}<br>
                           <strong>${dataLabels.email}:</strong> ${payload.email}<br>
                           <strong>${dataLabels.subject}:</strong> ${payload.subject}<br>
                           <strong>${dataLabels.message}:</strong> ${payload.message}
                        `;
                        document.getElementById('submitted-data').innerHTML = submittedDataHtml;
                        document.getElementById('response-status-msg').innerText = contactData[lang].successMsg;
                        responseArea.style.display = 'block';
                        contactForm.reset();
                  } else {
                     alert('Error sending email: ' + (data.message || 'Unknown error'));
                  }
               })
               .catch(error => {
                  console.error('Error:', error);
                  const msg = (localStorage.getItem('selectedLang') || 'en') === 'ja' 
                     ? 'システムエラーが発生しました。時間をおいて再度お試しいただくか、SNS等からご連絡ください。' 
                     : 'A server error occurred. Please try again later or contact via SNS.';
                  alert(msg);
               });
            });
         } else {
            console.error("エラー: 'contact-form' を持つ要素がHTML内に見つかりません。");
         }
      });
   </script>
```
Other fixes (Only the additions are described here.)
```
requirements.txt
   ...
   boto3
   requests

.env
   AWS_ACCESS_KEY_ID=...
   AWS_SECRET_ACCESS_KEY=...
   AWS_SES_REGION=ap-northeast-1
   AWS_SES_FROM=xxxxx@example.com

urls.py
   from django.contrib import admin
   from django.urls import path, include
   from django.conf import settings
   from django.views.static import serve
   from homepage.views import contact_view, contact_send

   urlpatterns = [
      path('admin/', admin.site.urls),
      path('', include('homepage.urls')),
      path('myapp/', include('myapp.urls')),
      path('contact/', contact_view, name='contact'),
      path('contact/send/', contact_send, name='contact_send'),
   ]

   if not settings.DEBUG and settings.IS_LOCAL:
      urlpatterns += [
         path('static/<path:path>', serve, {'document_root': settings.STATIC_ROOT}),
      ]


settings.py
   
   from dotenv import load_dotenv

   load_dotenv(BASE_DIR / ".env")

   #DEBUG = True
   IS_LOCAL = os.environ.get('IS_LOCAL', 'False') == 'True'

  ALLOWED_HOSTS = [    
    #local           
    '127.0.0.1',
    'localhost',
    'web',  
   ]
   [ALLOWED_HOSTS.append(host.strip()) for host in os.getenv("DJANGO_ALLOWED_HOSTS", "").split(",") if host.strip()]

   CSRF_TRUSTED_ORIGINS = [
    origin.strip() for origin in os.getenv("DJANGO_CSRF_TRUSTED_ORIGINS", "").split(",") if origin.strip()
   ]

   # Amazon SES API
   AWS_ACCESS_KEY_ID = os.getenv("AWS_ACCESS_KEY_ID")
   AWS_SECRET_ACCESS_KEY = os.getenv("AWS_SECRET_ACCESS_KEY")
   AWS_SES_REGION = os.getenv("AWS_SES_REGION")
   AWS_SES_FROM = os.getenv("AWS_SES_FROM")

   EMAIL_BACKEND = 'django.core.mail.backends.console.EmailBackend'
   DEFAULT_FROM_EMAIL = 'webmaster@localhost'
   EMAIL_MODE = os.environ.get('EMAIL_MODE')
   if EMAIL_MODE == 'ses':
      EMAIL_BACKEND = 'django.core.mail.backends.smtp.EmailBackend'
      EMAIL_HOST = 'email-smtp.ap-northeast-1.amazonaws.com'
      EMAIL_PORT = 587
      EMAIL_USE_TLS = True
      EMAIL_HOST_USER = os.environ.get('EMAIL_HOST_USER')
      EMAIL_HOST_PASSWORD = os.environ.get('EMAIL_HOST_PASSWORD')
      DEFAULT_FROM_EMAIL = 'h.manabu3742@gmail.com'


   CONTACT_RECIPIENT_EMAIL = 'honda.m3742@icloud.com'
   ...
   Creating the SES API Sending Module (via ChatGPT)
   ...
   ses.py
      import boto3
      from botocore.exceptions import ClientError
      from django.conf import settings
      def send_mail(subject, body, recipient):
      client = boto3.client(
      "ses",
      region_name=settings.AWS_SES_REGION,
      aws_access_key_id=settings.AWS_ACCESS_KEY_ID,
      aws_secret_access_key=settings.AWS_SECRET_ACCESS_KEY,
      )
      try:
         response = client.send_email(
            Source=settings.AWS_SES_FROM,
            Destination={ "ToAddresses": [recipient], },
            Message={
               "Subject": { "Data": subject, "Charset": "UTF-8",
               },
               "Body": { "Text": { "Data": body, "Charset": "UTF-8", } 
               }, 
            }, 
         )
         return {
            "success": True, "message_id": response["MessageId"],
         } 
      except ClientError as e:
         return { "success": False, "error": e.response["Error"]["Message"],
         }
   ...

```
#### **[7]-E-4 Amazon SES Configuration**   
Gemini suggested using Gmail's SMTP, but a warning regarding outdated security specifications prompted the decision to use the paid Amazon SES service. Eight issues arose during the configuration process.

1. Amazon SES New User Registration

   Verify the contact email address (xxxx@gmail.com). This step was completed quickly.

2. Create an IAM user specifically for the SES API

   Create a custom policy allowing only `ses:SendEmail` and `ses:SendRawEmail`
```
   Json via ChatGPT
   {
      "Version": "2012-10-17",
      "Statement": [
         {
            "Effect": "Allow",
            "Action": [
               "ses:SendEmail",
               "ses:SendRawEmail"
            ],
            "Resource": "*"
         }
      ]
   }
```   
   
3. Obtain the Access Key ID and Secret Access Key from the "Security credentials" tab 
   You must record the displayed information immediately, as it will not be shown again.

4. Registering an Email Address-Type Identity

   Sending a test email to the address (xxxx@gmail.com) automatically registers the identity and completes the process.

5. Registering a Domain-Type Identity

   Three CNAME records are generated. While I am unsure of the procedure if the domain was purchased elsewhere, I used Route 53, so the records were generated there automatically. I then waited for the DKIM verification process to complete. In reality, I had to update the NS records for the registered domain by removing the existing entries and adding the four name server names displayed in the Route 53 hosted zone. Verification did not occur even after waiting 72 hours. Although Gemini didn't have the answer, my past experience struggling with WordPress a few years ago proved helpful. It didn't happen in minutes, but verification was completed overnight.

6. Requesting Production Access

   Approval usually takes within 24 hours, but I received an email requesting additional information. The method for submitting this information was unclear. More than a week wasted due to unnecessary waiting.I haven't received approval for the production application yet.

7. I added a Type A record to the Route 53 hosted zone, obtained approval for production access, and proceeded to the next step.
##### **References: Note (26)** Attempted to skip approval and move on
##### **References: Note (27)**  Reworking the task
From step [7]-E-1 onwards, I have rewritten the implementation—which was originally based on Gemini's Amazon SES proposal—to use the API-based method proposed by ChatGPT.

What I originally intended to do is exactly as described in the title of the next step, [7]-E-5. Nearly three months have passed since I started this task—the final step before preparing to obtain my certificate of completion.
##### **References: Note (28)**  Adjusting the Dockerfile and docker-compose configurations.
```
deploy-docs.yml
   ...
   services:
   web:
    build:
      context: /opt/bitnami/projects/my-django-app
      network: host

Dockerfile
   ...
   RUN --network=host pip install --no-cache-dir -r requirements.txt
```
Decoupling GitHub Actions workflows from deployment functions.
```
scripts/deploy.sh
   ##### Common Deploy Script

   echo "============================================================="

   set -Eeuo pipefail

   echo "===== Deploy Start ====="

   echo "===== STEP 1 : Permission ====="

   sudo chown -R bitnami:bitnami .

   echo "===== STEP 2 : Build and start containers ====="

   docker compose build 

   echo "===== STEP 3 : Wait for web container ====="

   docker compose up -d 

   echo "===== STEP 4 : Wait for web container ====="
   docker compose ps

   echo "===== STEP 5 : Apply database migrations ====="

   docker compose exec -T web python manage.py migrate --noinput

   echo "===== STEP 6 : Collect static files ====="

   docker compose exec -T web python manage.py collectstatic --noinput

   echo "===== STEP 7 : Restart Apache ====="

   sudo /opt/bitnami/ctlscript.sh restart apache


   echo " Deploy Finished Successfully"
   echo "=============================================================="
```
#### **[7]-E-5 Email sending/receiving test on the staging server**

A system mechanism (notification setting) to automatically detect errors where emails fail to reach my address (i.e., bounce)
```

```