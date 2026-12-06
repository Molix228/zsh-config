# Zsh Config (Dotfiles)

Модульная конфигурация Zsh для macOS.

## Структура

```text
.
├── install.sh               # Скрипт установки (бэкап + симлинки)
└── zsh/
    ├── .zshrc               # Точка входа, подключает модули из conf.d/
    └── conf.d/
        ├── 10-path.zsh      # Переменные PATH
        ├── 20-oh-my-zsh.zsh # Тема и плагины Oh My Zsh
        ├── 30-fnm.zsh       # fnm, обёртка nvm и автопереключение Node.js
        ├── 40-terminal.zsh  # OSC 7 (Terminal.app) и сохранение CWD для Hyper
        └── 90-plugins.zsh   # fast-syntax-highlighting и inshellisense

```

## Зависимости
Перед установкой на новом Mac должны быть установлены:

* <u>Oh My Zsh</u>

* <u>fnm</u> (```brew install fnm```)

* <u>fast-syntax-highlighting</u> в ```~/.zsh/fast-syntax-highlighting```

* <u>inshellisense</u> (опционально — если не установлен, просто пропустится)

## Установка на новом Mac

```
git clone git@github.com-personal:Molix228/zsh-config.git ~/dotfiles
cd ~/dotfiles
./install.sh
source ~/.zshrc
```
###
### Обновление конфигов
Любые изменения в ~/.zshrc или ~/.zsh/conf.d/* автоматически отражаются в ~/dotfiles. Для синхронизации:
```
cd ~/dotfiles && git pull
```