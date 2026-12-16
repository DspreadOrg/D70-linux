@echo off  

cd ..
del *.apk
cd build
make clean
make -j32

cd ..
cd release\bin
