# 1 - Mips Linux development for windows

| Tools/Files     | version      | Instructions                                                                                                                                                                                                                                                                                                                                                                             |
| --------------- | ------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| System platform | windows11    |                                                                                                                                                                                                                                                                                                                                                                                          |
| Target platform | mips-linux   |                                                                                                                                                                                                                                                                                                                                                                                          |
| VSCode          | arbitrary    | Unzip [VSCodeUserSetup-x64-1.83.1](https://gitlab.com/dspread/trio-linux-tools/-/blob/main/EnvironmentBuilding/VSCodeUserSetup-x64-1.83.1.zip?ref_type=heads),click VSCodeUserSetup-x64-1.83.1.exe to install Vscode, configure the bin directory of vscode to the environment variable path of your computer, and install C/C++, Cmake, and CmakeTools extensions (reference 1.1, 1.2). |
| mingw32-make -v | GNU Make 4.4 | Unzip [msys64.7z](https://drive.google.com/file/d/1jH935Z6OxOhDr9dl9LYzYKG81TNGFrwY/view?usp=sharing) and configure your actual bin directory "xxx\msys64\mingw32\bin" to the computer system environment variable Path                                                                                                                                                                  |
| mips-linux-gun  | 7.2.0        | [mips-ingenic-xburst2-linux-tools-x86_64-w64.r5.1.12.rar](https://drive.google.com/file/d/1l_7en4xNMv_u2sRMVfjIJ60aywg5QypL/view?usp=sharing)                                                                                                                                                                                                                                            |
| adb             |              | Unzip [platform-tools.zip](https://gitlab.com/dspread/trio-linux-tools/-/blob/main/EnvironmentBuilding/platform-tools.zip?ref_type=heads), add root directory to Path.                                                                                                                                                                                                                   |

The configuration of system environment variables is as follows: (configured according to your actual path.)

![Alt text](https://i.postimg.cc/FKSgYtZM/1.png)
![](C:\Users\yc\Documents\WeChat Files\lyl20110601\FileStorage\Temp\1748247984830.png)

## Install CMake, Make tools, and cross-compiler

The CMake and Make tools are installed through the msys2 tool provided, and the bin directory environment variable is configured to the Path.
Cross compiler by decompressing the provided package and configuring the bin environment variable to Path。

_**After the environment variable is configured, you need to restart the computer for the environment variable to take effect.**_

## vscode installs C/C++, Cmake, and CmakeTools extensions.

Open the vscode compiler, click on the extensions on the left, and search for the C/C++, Cmake, and CmakeTools extensions

![](https://i.postimg.cc/DwthFsm2/5.png)
![](https://i.postimg.cc/NfdTNGF8/7.png)

## CmakeTools configuration.

Open the VSCode compiler, click Manage - Settings in the lower left corner, and then click "Open Settings (JSON)" in the upper right corner.

![](https://i.postimg.cc/2jM33q1K/8.png)
![](https://i.postimg.cc/7Y1CcHLt/9.png)

Modify or add the path of the make in the open vscode settings.json.You need to change the path of the make file to your actual path.

`
"cmake.generator": "Unix Makefiles",
"cmake.default.generator": "Unix Makefiles",
"cmake.configureArgs": [
"-DCMAKE_MAKE_PROGRAM=D:/work/toolchain/msys64/mingw32/bin/make.exe"
],
`
![](https://i.postimg.cc/1XdHhSP4/20231107181033.jpg)

# 2 - pkgTool compiles and packages the plug-in environment

| Tools/Files         | version   | Instructions                                                                          |
| ------------------- | --------- | ------------------------------------------------------------------------------------- |
| System platform     | windows11 |                                                                                       |
| bzip2-1.0.5-bin.zip | 1.0.5     | Unzip the bzip2-1.0.5-bin.zip file and configure the bin environment variable to Path |
| zip-3.0-bin.zip     | 3.0       | Unzip the zip-3.0-bin.zip file and configure the bin environment variable to Path     |
| msys64              |           | Unzip the msys64.7z file and configure the bin environment variable to Path           |
| platform-tools.zip  |           | Unzip the platform-tools.zip                                                          |

The configuration of system environment variables is as follows: (configured according to your actual path)

# 3 - Compile

## Modify demo project settings

select File->folder , choose [linux_pos_app demo project](https://gitlab.com/dspread/trio-linux/-/tree/main/app_demo/linux_pos_app?ref_type=heads) folder on vs code.

Then click left-corner setting icon to choose scan for kits like below

![](https://i.postimg.cc/L8Q4Gkyy/20231107182927.png)

then click setting icon again and choose mips-linux-gun 7.2.0 like below

After clicking mips-linux-gun 7.2.0, a build file will be created. 

# Directions for use

- Pkg-Compile：This command is to compile the project and generate the corresponding compilation file.
- pkg-recompile: This command recompiles the project, deletes the result file of the previous compilation, and regenerates the corresponding compilation file.
- pkg-package: This directive integrates and packages the compiled files and resource files to generate an installable oneApk file.
- pkg-clean: This directive deletes the result file of the previous compilation.
- Pkg-Install App: This instruction installs the generated .apk file to a device connected to the computer.
- pkg-uninstall app: This command is to uninstall the app corresponding to the project from the device connected to the computer.
- pkg-run app: This command is to run the corresponding app of the project on a device connected to the computer, provided that the app has been installed.
- PKG-STOP APP: This command is to stop the APP corresponding to the project on the device connected to the computer.

# Custom actions

The Pkg-Compile, Pkg-ReCompile, Pkg-Package, and Pkg-Clean commands have preset bat scripts, and users can customize and modify the content of the scripts as needed.
