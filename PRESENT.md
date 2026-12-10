# Как скачать и запустить комплект лабораторных работ

## 1. Скачайте проект с GitHub

Откройте на GitHub репозиторий комплекта «Обучение с подкреплением». Выберите один из способов скачивания.

- **ZIP.** Нажмите **Code → Download ZIP**, распакуйте архив и откройте папку, где лежат `setup.bat` и `requirements.txt`. [Инструкция GitHub](https://docs.github.com/en/repositories/working-with-files/using-files/downloading-files-from-github#downloading-a-repositorys-files)
- **Git.** Установите Git, затем скопируйте адрес репозитория в меню **Code → HTTPS**. Откройте PowerShell в папке, куда хотите скачать проект, и выполните команды ниже. [Git для Windows](https://git-scm.com/install/windows) · [Инструкция GitHub](https://docs.github.com/en/repositories/creating-and-managing-repositories/cloning-a-repository)

```powershell
$repoUrl = Read-Host "Вставьте HTTPS-адрес репозитория"
git clone $repoUrl rl_student_package
Set-Location rl_student_package
```

## 2. Установите зависимости в Windows

Установите Python 3.12 для Windows x86-64. Если нужен отдельный установщик, на странице Python 3.12.10 выберите **Windows installer (64-bit)**. [Загрузка Python](https://www.python.org/downloads/release/python-31210/#files)

Откройте PowerShell в папке проекта и запустите установку.

```powershell
.\setup.bat
```

Скрипт создаст виртуальное окружение `.venv`, установит зависимости через зеркало PyPI GitVerse, проверит окружение и добавит ядро **RL course (CPU)**. Дождитесь сообщения `Setup complete`.

Для Ubuntu и WSL2 команды установки приведены в [SETUP.md](SETUP.md#ubuntu--wsl2).

## 3. Запустите JupyterLab

В той же папке выполните команду запуска.

```powershell
.\.venv\Scripts\python.exe -m jupyterlab
```

Откройте в браузере адрес, который появится в терминале. В JupyterLab откройте [01_intelligent_agents.ipynb](01_intelligent_agents.ipynb), выберите ядро **RL course (CPU)** и выполните ячейки сверху вниз. Затем так же запустите [02_reinforcement_learning.ipynb](02_reinforcement_learning.ipynb).
