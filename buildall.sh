mkdir -p out
rm -f out/main.pk3
rm -f out/mappatch.pk3
rm -f out/blanmusic.pk3
rm -f out/blankart_resources.pk3
python3 pk3make.py build/main.txt -j$(nproc) -z -f
python3 pk3make.py build/mappatch.txt -j$(nproc) -z -f
python3 pk3make.py build/blanmusic.txt -j$(nproc) -z -f
cp src/blankart_resources.pk3 out/blankart_resources.pk3
xxhsum -H3 out/main.pk3
xxhsum -H3 out/mappatch.pk3
xxhsum -H3 out/blanmusic.pk3
xxhsum -H3 out/blankart_resources.pk3
