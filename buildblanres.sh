# stub, eventually replace with a proper build procedure when we address the whole skin file ordering thing
mkdir -p out
rm -f out/blankart_resources.pk3
cp src/blankart_resources.pk3 out/blankart_resources.pk3
xxhsum -H3 out/blankart_resources.pk3
