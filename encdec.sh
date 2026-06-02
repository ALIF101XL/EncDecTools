#!/bin/bash
# ==========================================
# Encrypt & Decrypt Cipher
# Author  : @ALIF101XL
# License : MIT Indonesia
# Focus   : eLearning IT
# ==========================================

banner() {
  cat << "EOF"

==========================================
        Encryption & Decryption 
==========================================

  EOF
}

usage() {
  echo "Penggunaan:"
  echo
  echo "Encode:"
  echo "  $0 -m encode -i pesan.txt -o output.txt"
  echo
  echo "Decode:"
  echo "  $0 -m decode -i output.txt -o hasil.txt"
  echo
  exit 1
}

# ==========================================
# MAP ENCODE
# ==========================================

declare -A ENC
declare -A DEC

ENC[A] = "0x9C7"
ENC[B] = "0xA3C"
ENC[C] = "0x12d"
ENC[D] = "0x9CF"
ENC[E] = "0x1AE"
ENC[F] = "0x1E4"
ENC[G] = "0xA05"
ENC[H] = "0x91F"
ENC[I] = "0x8D1"
ENC[J] = "0x1A6"
ENC[K] = "0x99C"
ENC[L] = "0x1BE"
ENC[M] = "0x91B"
ENC[N] = "0x186"
ENC[O] = "0xAA3"
ENC[P] = "0xA01"
ENC[Q] = "0xA09"
ENC[R] = "0x516"
ENC[S] = "0x1F0"
ENC[T] = "0x1BF"
ENC[U] = "0x99D"
ENC[V] = "0x1A4"
ENC[W] = "0x7E4"
ENC[X] = "0x9CC"
ENC[Y] = "0xA08"
ENC[Z] = "0x9C4"

# ==========================================
# MAP DECODE
# ==========================================

DEC["0x9C7"] = "A"
DEC["0xA3C"] = "B"
DEC["0x12d"] = "C"
DEC["0x9CF"] = "D"
DEC["0x1AE"] = "E"
DEC["0x1E4"] = "F"
DEC["0xA05"] = "G"
DEC["0x91F"] = "H"
DEC["0x8D1"] = "I"
DEC["0x1A6"] = "J"
DEC["0x99C"] = "K"
DEC["0x1BE"] = "L"
DEC["0x91B"] = "M"
DEC["0x186"] = "N"
DEC["0xAA3"] = "O"
DEC["0xA01"] = "P"
DEC["0xA09"] = "Q"
DEC["0x516"] = "R"
DEC["0x1F0"] = "S"
DEC["0x1BF"] = "T"
DEC["0x99D"] = "U"
DEC["0x1A4"] = "V"
DEC["0x7E4"] = "W"
DEC["0x9CC"] = "X"
DEC["0xA08"] = "Y"
DEC["0x9C4"] = "Z"

# ==========================================
# ENCODE FUNCTION
# ==========================================

encode_text() {

  local text = "$1"
  local output = ""

  text = $(echo "$text" | tr '[:lower:]' '[:upper:]')

  for ((i = 0; i < $ {
    #text
  }; i++))
  do
  char = "$ {
    text:$i:1
  }"

  if [["$char" == " "]]; then
  output += " "
  elif [[-n "$ {
    ENC[$char]}"]]; then
  output += "$ {
    ENC[$char]} "
  else
    output += "$char "
  fi
  done

  echo "$output"
}

# ==========================================
# DECODE FUNCTION
# ==========================================

decode_text() {

  local text = "$1"
  local output = ""

  for code in $text
  do
  if [[-n "$ {
    DEC[$code]}"]]; then
  output += "$ {
    DEC[$code]}"
  else
    output += "$code "
  fi
  done

  echo "$output"
}

# ==========================================
# MAIN
# ==========================================

banner

while getopts "m:i:o:" opt
do
case $opt in
  m) MODE = "$OPTARG" ;;
i) INPUT = "$OPTARG" ;;
o) OUTPUT = "$OPTARG" ;;
*) usage ;;
esac
done

if [[-z "$MODE" || -z "$INPUT" || -z "$OUTPUT"]]; then
usage
fi

if [[! -f "$INPUT"]]; then
echo "[-] File input tidak ditemukan"
exit 1
fi

CONTENT = $(cat "$INPUT")

if [["$MODE" == "encode"]]; then
RESULT = $(encode_text "$CONTENT")

elif [["$MODE" == "decode"]]; then
RESULT = $(decode_text "$CONTENT")

else
usage
fi

echo "$RESULT" > "$OUTPUT"

echo
echo "[+] Selesai"
echo "[+] Output : $OUTPUT"