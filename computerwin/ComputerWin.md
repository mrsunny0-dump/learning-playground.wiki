Symbolic links on WSL are not shown in explorer because of mounting issues
https://github.com/microsoft/WSL/issues/353

Stop processes in background

### Processes
https://www.auslogics.com/en/articles/stop-skype-running-background-windows-10/

1. Windows logo key + R -> Type msconfig.exe into the Run box -> Enter.
2. System Configuration -> Go to the Startup tab -> Find the list of Windows Startup applications -> Search for Skype -> Uncheck it -> Apply -> OK.
3. Restart your computer.


### Terminal

https://devblogs.microsoft.com/commandline/windows-terminal-preview-v0-10-release/

https://devblogs.microsoft.com/commandline/windows-terminal-preview-v0-10-release/

new in version 1 are the key bindings

```json
{"keys": ["ctrl+shift+right"], "command": {"action": "splitPane", "split": "vertical", "splitMode": "duplicate"}},
{"keys": ["ctrl+shift+down"], "command": {"action": "splitPane", "split": "horizontal", "splitMode": "duplicate"}},
```

### Graphic display

Disable `ctrl + alt + arrow` monitor flips

> Right-click on Desktop and select Graphics options > hotkeys > Disable.
> As indicated in Windows Forums and Microsoft Answers