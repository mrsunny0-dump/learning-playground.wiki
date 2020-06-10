```bash
conda create -y --name py37 python==3.7
conda install --force-reinstall -y -q --name py37 -c conda-forge --file requirements.txt
conda activate py37
...
conda deactivate
```

requirements.txt
pandas
numpy
scipy
matplotlib
jupyter

### WSL GUI

Running GUI and anaconda spyder using WSL2

https://www.scivision.dev/anaconda-python-with-windows-subsystem-for-linux/

- install X11 for WSL

```bash
# old
DISPLAY=:0.0
export DISPLAY

# for wsl2
export DISPLAY=$(awk '/nameserver / {print $2; exit}' /etc/resolv.conf 2>/dev/null):0
export LIBGL_ALWAYS_INDIRECT=1
```

Important

Review here: https://stackoverflow.com/questions/61110603/how-to-set-up-working-x11-forwarding-on-wsl2/61110604#61110604

![](https://i.stack.imgur.com/6C7AT.png)

Follow these rules for firewall: https://github.com/cascadium/wsl-windows-toolbar-launcher#firewall-rules

using -ac command on vxserv 
https://github.com/microsoft/WSL/issues/4106