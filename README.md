# Server Idea - Windows 进程管理器

基于 supervisor-win 的 Windows 后台进程管理方案，通过 Web UI 统一管理多个 Python 脚本的启动、停止、重启和日志查看。

## 项目结构

```
server_idea/
├── supervisord.conf       # 核心配置文件
├── install.bat            # 安装 supervisor-win
├── start.bat              # 启动管理器
├── stop.bat               # 停止所有进程
├── status.bat             # 查看进程状态
├── install_service.bat    # 注册为 Windows 服务（开机自启）
├── uninstall_service.bat  # 卸载 Windows 服务
├── scripts/               # Python 脚本目录
└── logs/                  # 日志目录
```

## 快速开始

### 1. 安装

双击 `install.bat`，自动安装 supervisor-win 并创建必要目录。

### 2. 启动

双击 `start.bat`，然后浏览器打开：

```
http://127.0.0.1:9001
用户名: admin
密码:   admin123
```

### 3. 停止

双击 `stop.bat`，或在 Web UI 中操作。

## 添加新的应用程序

打开 `supervisord.conf`，在文件末尾添加一个新的 `[program:xxx]` 段：

```ini
[program:my_app]
command="D:/App/Program Files/Anaconda3/python.exe" -u my_app.py
directory=%(here)s/scripts
autostart=true
autorestart=true
startsecs=3
startretries=3
stdout_logfile=%(here)s/logs/my_app_stdout.log
stdout_logfile_maxbytes=10MB
stderr_logfile=%(here)s/logs/my_app_stderr.log
stderr_logfile_maxbytes=10MB
```

**关键字段说明：**

| 字段 | 说明 |
|------|------|
| `program:名称` | 进程名称，在 Web UI 中显示 |
| `command` | 启动命令，Python 路径需用引号包裹，`-u` 关闭输出缓冲 |
| `directory` | 脚本所在目录，`%(here)s` 代表配置文件所在目录 |
| `autostart` | 是否随 supervisor 启动而自动运行 |
| `autorestart` | 进程异常退出后是否自动重启 |
| `startsecs` | 启动后持续运行多少秒才算启动成功 |
| `startretries` | 启动失败最大重试次数 |

添加完成后，重启 supervisor 即可生效（先 `stop.bat` 再 `start.bat`）。

## 开机自启（可选）

右键 `install_service.bat` → 以管理员身份运行，即可注册为 Windows 服务。

卸载服务：右键 `uninstall_service.bat` → 以管理员身份运行。

## 注意事项

- Python 路径含空格时必须用引号包裹
- command 中加 `-u` 参数确保日志实时写入
- 配置文件和 bat 文件中避免使用中文，防止 GBK 编码问题
