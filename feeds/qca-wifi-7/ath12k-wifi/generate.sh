#!/bin/sh

tool_repo='https://github.com/qca/qca-swiss-army-knife.git'

if [ -d /code/qca/qca-swiss-army-knife ]; then
	encoder=/code/qca/qca-swiss-army-knife/tools/scripts/ath12k/ath12k-bdencoder
else
	[ ! -d /tmp/qca-swiss-army-knife ] && \
		git clone $tool_repo /tmp/qca-swiss-army-knife
	encoder=/tmp/qca-swiss-army-knife/tools/scripts/ath12k/ath12k-bdencoder
fi

$encoder -c board-2-eap105-IPQ5332.json -o board-2.bin.eap105.IPQ5332
$encoder -c board-2-eap105-QCN92XX.json -o board-2.bin.eap105.QCN92XX

$encoder -c board-2-oap105-IPQ5332.json -o board-2.bin.oap105.IPQ5332
$encoder -c board-2-oap105-QCN92XX.json -o board-2.bin.oap105.QCN92XX

$encoder -c board-2-eap106-IPQ5332.json -o board-2.bin.eap106.IPQ5332
$encoder -c board-2-eap106-QCN92XX.json -o board-2.bin.eap106.QCN92XX

$encoder -c board-2-rap7110c_341x-IPQ5332.json -o board-2.bin.rap7110c_341x.IPQ5332
$encoder -c board-2-rap7110c_341x-QCN92XX.json -o board-2.bin.rap7110c_341x.QCN92XX

$encoder -c board-2-rap7110w-IPQ5332.json -o board-2.bin.rap7110w.IPQ5332
$encoder -c board-2-rap7110w-QCN92XX.json -o board-2.bin.rap7110w.QCN92XX

$encoder -c board-2-rap7220c-IPQ5332.json -o board-2.bin.rap7220c.IPQ5332
$encoder -c board-2-rap7220c-QCN92XX.json -o board-2.bin.rap7220c.QCN92XX

$encoder -c board-2-ap72tip-IPQ5332.json -o board-2.bin.ap72tip.IPQ5332
$encoder -c board-2-ap72tip-QCN92XX.json -o board-2.bin.ap72tip.QCN92XX

$encoder -c board-2-ap72tip-v4-IPQ5332.json -o board-2.bin.ap72tip-v4.IPQ5332
$encoder -c board-2-ap72tip-v4-QCN92XX.json -o board-2.bin.ap72tip-v4.QCN92XX

$encoder -c board-2-nwa130be-IPQ5332.json -o board-2.bin.nwa130be.IPQ5332
$encoder -c board-2-nwa130be-QCN92XX.json -o board-2.bin.nwa130be.QCN92XX

$encoder -c board-2-nwa50be-IPQ5332.json -o board-2.bin.nwa50be.IPQ5332
$encoder -c board-2-nwa50be-QCN6432.json -o board-2.bin.nwa50be.QCN6432

$encoder -c board-2-nwa210be-IPQ5332.json -o board-2.bin.nwa210be.IPQ5332
$encoder -c board-2-nwa210be-QCN92XX.json -o board-2.bin.nwa210be.QCN92XX

$encoder -c board-2-ap7330-IPQ5332.json -o board-2.bin.ap7330.IPQ5332
$encoder -c board-2-ap7330-QCN92XX.json -o board-2.bin.ap7330.QCN92XX

$encoder -c board-2-um-325be-IPQ5332.json -o board-2.bin.um-325be.IPQ5332
$encoder -c board-2-um-325be-QCN92XX.json -o board-2.bin.um-325be.QCN92XX
