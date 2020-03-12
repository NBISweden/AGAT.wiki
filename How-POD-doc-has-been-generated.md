Commands used to populate the Wiki from scripts POD

# extract pod
for i in AGAT/bin/*;do name=$(basename $i .pl); perl -MPod::Markdown::Github -e "Pod::Markdown::Github->filter('$i')" > $name.md.full ;done
# remove FEEDBACK info and below
for i in agat_*.full; do name=$(basename $i .full); awk '{if($0 ~ "FEEDBACK" ) exit; print $0}' $i > $name; done
# remove the full pod file now it is useless
rm *.full
# populate the Home.md wiki file
for i in agat_*;do name=$(basename $i .md); echo "[$name.pl](https://github.com/NBISweden/AGAT/wiki/$name)  " >> Home.md ;done