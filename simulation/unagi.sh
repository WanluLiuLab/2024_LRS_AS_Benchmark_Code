FQ=$1
FA=$2

sh ~/biosoft_yuzj_jiashan/UNAGI-1.0.1/unagi.sh -s -i $FQ -o $FQ.unagi -g $FA
rm -rf $FQ.unagi/transitionnal
