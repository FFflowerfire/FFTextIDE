path=$1
echo "^Q:quit"
dd if=/dev/null of=/data/local/tmp/temp.txt
while true; do
read Text
echo "$Text" >> /data/local/tmp/temp.txt
if [ "$Text" = "^Q" ]; then
break
fi
done
echo "Write"
echo "1.save and exit 2.exit"
read opt
if [ "$opt" = "1" ]; then
cat /data/local/tmp/temp.txt > "$1"
elif [ "$opt" = "2" ]; then
rm -f /data/local/tmp/temp.txt
fi