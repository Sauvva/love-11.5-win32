rm billboard.love
rm billboard.exe
cd billboard
zip -r ../billboard.love *
cd ..
cat release/love.exe  "billboard.love" > "billboard.exe"
