# NAME

agat\_sp\_extract\_sequences.pl

# DESCRIPTION

This script extracts sequences in fasta format according to features described in a gff file.
You can extract the fasta of any kind of feature define by the 3th column in the gff file.
The result is written to the specified output file, or to STDOUT.

The Header are formated like that:
\>mRNA\_ID gene=gene\_ID name=NAME seq\_id=Chromosome\_ID type=cds 5'extra=VALUE
    ^    <----------------------------v------------------------------------>
    ID                           description (Where the OFS can be modified)

/!\\The ID will be the gene\_ID extracting gene.
Name is optional and will be written only if the Name attribute exists in th gff.
type will be the feature type extracted.
5'extra or 3'extra is otpional, according to the use of the upstream and downstream options.

# SYNOPSIS

```
agat_sp_extract_sequences.pl -g infile.gff -f infile.fasta  [ -o outfile ]
agat_sp_extract_sequences.pl --help
```

# OPTIONS

- **-g**, **--gff** or **-ref**

    Input GTF/GFF file.

- **-f** or **--fasta**

    Input fasta file.

- **-dnrc**
dnrc means \`do not reverse complemt\`, by default if a feature is indicated on the minus strand, the tool will reverse complement the extrated sequence.
You can deactivate the behavior by using this option.
- **-t**

    Define the feature you want to extract the sequnece from. By deafault it's 'cds'. Most common choice are: gene,mrna,exon,cds,trna,three\_prime\_utr,five\_prime\_utr.
    When you chose exon (or cds,utr,etc.), all the exon related to a same L2 feature are attached together before to extract the exon. (It doesnt provide one sequence by exon !!)

- **-p**, **--protein** or **--aa**

    Will translate the extracted sequence in Amino acid. By default the codon table used is the 1 (Standard). See codon table option for more options.

- **--codon**, **--table** or **--ct**

    Allow to choose another type of codon table for the translation.

- **--eo**

    eo means 'extremity only', this option allows the extracttion of adjacent parts of a feature. This option has to be activated with -u and/or -p option.
    /!\\ using -u and -p together builds a chimeric sequence which will be the concatenation of the left and right extremities of a feature.

- **--split**

    By default, all level3 features (exon, cds, utr) collectively linled to a level2 feature (rna, mRNA) are merge together to shape an entire feature
    (e.g. several cds pieces can be merged to create the CDS in its whole).
    If you wish to extract all the subfetures independantly activate tge --split option.

- **--full**

    This option allows dealing with multifeature like cds or exon, to extract the full sequence from start extremity to the end extremity, i.e with introns.
    Use of that option with exon will give the same result as extract the mrna sequence (-t mRNA) and corresponds to the cdna\*.
    (To actually extract an mRNA as it is defined biologicaly you need to use the -t exon option wihtout the --full option and wihtout the --split option)
    Use of that option on cds will give the cdna\* wihtout the untraslated sequences.
    \*Not a real cdna because it is not reversed

- **--up**, **-5**, **--five** or **-upstream**

    Integer. It will take that number of nucleotide in more at the 5' extremity.
    /!\\ You must activate the option "--full" if you with to extract only the most upstream part of certain feature (exon,cds,utr)
    otherwise you will extract each upstream parts of the subfeatures (e.g many cds parts may be needed to shape a cds in its whole).

- **--do**, **-3**, **--three**, **-down** or **-downstream**

    Integer. It will take that number of nucleotide in more at the 3' extremity.
    /!\\ You must activate the option "--full" if you with to extract only the most downstream part of certain feature (exon,cds,utr)
    otherwise you will extract each downstream parts of the subfeatures (e.g many cds parts may be needed to shape a cds in its whole).

- **--cdna**

    This extract the cdna\* sequence (i.e transcribed sequence (devoid of introns, but containing untranslated exons)). It corresponds to extract the exons sequences.
    \*Not a real cdna because it is not reversed

- **--ofs**

    Output Fields Separator for the description field. By default it's a space < > but can be modified by any String or character using this option.

- **--clean\_internal\_stop** or **--cis**

    The Clean Internal Stop option allows replacing the translation of the stop codons present among the sequence that is represented by the <\*> character by <X>. Indeed the <\*> character can be disturbing for many programs (e.g interproscan)

- **--clean\_final\_stop** or **--cfs**

    The Clean Final Stop option allows removing the translation of the final stop codons that is represented by the <\*> character. This character can be disturbing for many programs (e.g interproscan)

- **--remove\_orf\_offset** or **--roo**

    CDS can start with a phase different from 0 when a gene model is fragmented.
    When asking for protein translation this (start) offset is trimmed out automatically.
    But when you extract CDS dna sequences, this  (start) offset is not removed by default.
    To remove it activate this option. If --up or --do option are used too, the (start) offset
    is trimmed first, then is added the piece of sequence asked for.

- **-o** or **--output**

    Output fasta file.  If no output file is specified, the output will be
    written to STDOUT.

- **-h** or **--help**

    Display this helpful text.

