rm gradius.love
rm gradius.exe
cd gradius
zip -r ../gradius.love *
cd ..
cat release/love.exe "gradius.love" > "gradius.exe"
love gradius.love
