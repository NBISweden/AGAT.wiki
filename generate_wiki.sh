#!/bin/bash

# Prerequisite
# conda install perl-app-cpanminus
# cpanm install Pod::Markdown::Github

#check argument
if [ -z "$1" ];then
  echo "Please provide the path to the AGAT repository"
  exit
fi
AGAT_BIN="$1/bin/*"
cp home_header.md Home.md

# create home page
wiki_url="https://github.com/NBISweden/AGAT/wiki/"
for i in ${AGAT_BIN};do
  name=$(basename $i);
  name_clean=$(basename $i .pl);
  echo "[$name]($wiki_url$name_clean)  " >> Home.md;
done

# extract pod
for i in ${AGAT_BIN};do name=$(basename $i .pl); perl -MPod::Markdown::Github -e "Pod::Markdown::Github->filter('$i')" > $name.md.full ;done
# remove FEEDBACK info and below
for i in agat_*.full; do name=$(basename $i .full); awk '{if($0 ~ "FEEDBACK" ) exit; print $0}' $i > $name; done

# remove the full pod file now it is useless
rm *.full
