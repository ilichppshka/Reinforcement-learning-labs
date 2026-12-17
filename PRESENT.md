# Как скачать и запустить комплект лабораторных работ

## 1. Скачайте проект с GitHub

Выберите один из способов скачать комплект «Обучение с подкреплением». [Репозиторий на GitHub](https://github.com/ilichppshka/Reinforcement-learning-labs)

- **ZIP.** Нажмите **Code → Download ZIP**, распакуйте архив и откройте папку, где лежат `setup.bat` и `requirements.txt`. [Инструкция GitHub](https://docs.github.com/en/repositories/working-with-files/using-files/downloading-files-from-github#downloading-a-repositorys-files)
- **Git.** Установите Git, откройте PowerShell в папке, куда хотите скачать проект, и выполните команды ниже. [Git для Windows](https://git-scm.com/install/windows) · [Инструкция GitHub](https://docs.github.com/en/repositories/creating-and-managing-repositories/cloning-a-repository)

```powershell
git clone https://github.com/ilichppshka/Reinforcement-learning-labs.git rl_student_package
Set-Location rl_student_package
```

## 2. Установите зависимости

Установите Python 3.12 для Windows x86-64. Если нужен отдельный установщик, на странице Python 3.12.10 выберите **Windows installer (64-bit)**. [Загрузка Python](https://www.python.org/downloads/release/python-31210/#files)

Откройте PowerShell в папке проекта и запустите установку.

```powershell
.\setup.bat
```

Скрипт создаст виртуальное окружение `.venv`, установит зависимости через зеркало PyPI GitVerse, проверит окружение и добавит ядро **RL course (CPU)**. Дождитесь сообщения `Setup complete`.

В macOS, Linux и WSL2 установите Python 3.12, откройте терминал в папке проекта и выполните `bash setup.sh`. Подробности в [SETUP.md](SETUP.md).

Для демонстрации найдите в конце вывода строки `PASS` для Pendulum, duel, pairs и waves. Установщик проверяет по одному действию PPO в каждом режиме арены.

## 3. Запустите JupyterLab

В PowerShell выполните `.\.venv\Scripts\python.exe -m jupyterlab`. В macOS, Linux и WSL2 выполните `.venv/bin/python -m jupyterlab`.

Откройте в браузере адрес, который появится в терминале. В JupyterLab откройте [01_intelligent_agents.ipynb](01_intelligent_agents.ipynb), выберите ядро **RL course (CPU)** и выполните ячейки сверху вниз. Затем откройте [вторую работу](02_reinforcement_learning.ipynb) и [Gladiator RL Arena](03_gladiator_rl_arena.ipynb).
