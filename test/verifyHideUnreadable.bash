#!/bin/bash

cd $(dirname "$0")
. verifyPrelude.bash
ln -s missing.mp3 sourceDir/dead.mp3
ln -s missing sourceDir/subDir1/deadDir
# root can read anything
if [ "$USER" != "root" ]; then
  touch sourceDir/subDir2/locked.mp3
  chmod 000 sourceDir/subDir2/locked.mp3
fi
"$EXE" $MNT -o source="$PWD"/sourceDir -o config="$SRC"/test/verifyHideUnreadable.rc -o hide-unreadable
. verifyPostlude.bash <<EOF
external-linked.txt
file1.flac
file1.mp3
file2.mp3
file3.mp3
image1.jpeg
image1.jpg
image1.raw
image2.jpeg
image2.jpg
image3.jpg
type:LNK

extSubDir:
external-linked.txt

subDir1:
file3.flac
file3.mp3
fileA.mp3
subSubDir1

subDir1/subSubDir1:

subDir2:
file4.flac
file4.mp3
fileA.mp3
EOF
