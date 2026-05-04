rm velha.love
rm velha.exe
cd velha
zip -r ../velha.love *
cd ..
cat release/love.exe  "velha.love" > "velha.exe"
