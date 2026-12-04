# Entorno de programación competitiva

Este entorno compila cada solución como un programa independiente con MSYS2 GCC y GNU++20.

## VS Code

Abre la carpeta `CODE` en VS Code y abre el archivo `.cpp` que quieras compilar.

- `Ctrl+Shift+B`: compila el archivo activo con optimizaciones.
- Paleta de comandos → **Tasks: Run Task** → **C++: Run active file (GNU++20)**: compila y ejecuta en el terminal integrado; puedes introducir la entrada estándar allí.
- Paleta de comandos → **Tasks: Run Task** → **C++: Build active file (debug)**: compila sin optimizaciones, con símbolos de depuración y comprobaciones de la biblioteca estándar.

Los ejecutables se guardan en una carpeta `.build` junto al problema, no junto a los fuentes. La tarea de ejecución usa la carpeta del `.cpp` como directorio de trabajo.

## Desde PowerShell

Desde la carpeta `CODE`:

```powershell
.\scripts\compile.ps1 .\ATCODER\ABC486\A_PhoneticAlphabet.cpp
.\scripts\compile.ps1 .\ATCODER\ABC486\A_PhoneticAlphabet.cpp -Run
.\scripts\compile.ps1 .\ATCODER\ABC486\A_PhoneticAlphabet.cpp -DebugBuild
```

## Toolchain y opciones

Se instaló MSYS2 GCC UCRT64 en `C:\msys64\ucrt64\bin\g++.exe` (GCC 16.2.0). La configuración usa `-std=gnu++20`, apropiado para el entorno GNU habitual de programación competitiva; el script requiere GCC 10 o superior. Si instalas GCC en otra ubicación, el script también busca `g++` en `PATH`.

Las compilaciones normales usan `-O2 -pipe -Wall -Wextra -Wshadow -Wconversion`. La compilación de depuración usa `-O0 -g3 -D_GLIBCXX_ASSERTIONS`. Los avisos no se tratan como errores para no bloquear soluciones durante un contest.

La extensión **C/C++** de Microsoft para VS Code es opcional, pero proporciona IntelliSense. La compilación y ejecución funcionan mediante las tareas incluidas, sin extensiones adicionales.
