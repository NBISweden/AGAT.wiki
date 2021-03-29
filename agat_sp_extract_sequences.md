# NAME

agat\_sp\_extract\_sequences.pl

# DESCRIPTION

This script extracts sequences in fasta format according to features described
in a gff file. You can extract the fasta of any type of feature. The feature
type is defined within the 3rd column in the gff file.
The result is written to the specified output file, or to STDOUT.

The Header are formated like that:
\>ID gene=gene\_ID name=NAME seq\_id=Chromosome\_ID type=cds 5'extra=VALUE

The ID is the identifier of the feature (ID attribute in the 9th column.
If missing it is created by AGAT)
The gene value will be the ID of the level1 feature (the top feature of the record)
The name value is optional and will be written only if the Name attribute exists in the gff.
The seq\_id value is the value from 1st column within the gff.
The type value holds the information of the feature type extracted.
5'extra or 3'extra is optional, it holds the information of extra nucleotides
removed or added when using the downstream and/or upstream parameter.

The OFS of all values can be modified excepted for the ID (see --ofs parameter).
In such case the tool gives a warning.

Some examples:
To extract the coding regions (same as using -t cds):
agat\_sp\_extract\_sequences.pl -g infile.gff -f infile.fasta
To extract and translate the coding regions (same as using -t cds) :
agat\_sp\_extract\_sequences.pl -g infile.gff -f infile.fasta -p
To extract the mRNA (biological definition):
agat\_sp\_extract\_sequences.pl -g infile.gff -f infile.fasta -t exon
To extract each exon independently:
agat\_sp\_extract\_sequences.pl -g infile.gff -f infile.fasta -t exon --split
To extract 5'UTR with introns:
agat\_sp\_extract\_sequences.pl -g infile.gff -f infile.fasta -t "5'UTR" --full
To extract 100nt upstream region of a gene:
agat\_sp\_extract\_sequences.pl -g infile.gff -f infile.fasta -t gene --upstream 100

```
agat_sp_extract_sequences.pl -g infile.gff -f infile.fasta  [ -o outfile ]
agat_sp_extract_sequences.pl --help
```

# OPTIONS

- **-g**, **--gff** or **-ref**

    String - Input GTF/GFF file.

- **-f** or **--fasta**

    String - Input fasta file.

- **--dnrc**

    Boolean - dnrc means \`do not reverse complement\`, by default the extrated sequence of a
    feature on the minus strand is reverse complemented.
    You can deactivate the behavior by using this option.

- **-t**

    String - Define the feature you want to extract the sequence from.
    Default 'cds'.
    Most common choice are: gene,mrna,exon,cds,trna,three\_prime\_utr,five\_prime\_utr.
    When you choose exon (or cds,utr,etc.), all the exons of a same parent feature
    are attached together before to extract the sequence. If you wish to extract each
    exon of an mRNA independently, see option --split.
    /!\\ \`-t mRNA\` will extract the features labeled as "mRNA" and corresponds to the cdna\*
    because it contains the introns if any. It does not actually extract the mRNAs as
    it is defined biologicaly. To extract the mRNA as defined biologicaly you must use \`-t exon\`.
    \*Not a real cdna because it is not reversed

- **-p**, **--protein** or **--aa**

    Boolean - Will translate the extracted sequence in Amino acid.
    By default the codon table used is the 1 (Standard).
    See --table parameter for more options.

- **--codon**, **--table** or **--ct**

    Integer - Allow to choose the codon table for the translation. \[default 1\]

- **--alternative\_start\_codon** or **--asc**

    Bolean - When activated it can affect the translation of the start codon.
    Indeed alternative start codons exist, and are translated by the cells'machinery
    by a Methionine (M). By default AGAT translates the first codon as other codons by the
    corresponding AA. If you wish to translate the first codon by a M when it is a valid
    alternative start codon, activate this parameter.
    If the sequence you try to translate is a CDS (or starting by a CDS), the phase
    is checked and the alternative start codon is accepted only if the phase is 0.

- **--eo**

    Boolean - Called 'extremity only', this option will extract only the adjacent parts of a feature.
    This option has to be activated with -u and/or -p option.
    /!\\ using -u and -p together builds a chimeric sequence which will be the concatenation of the left and right extremities of a feature.

- **--split**

    Boolean -  By default, all level3 features (exon, cds, utr) collectively linked to a level2
    feature (rna, mRNA) are merge together to shape an entire feature
    (e.g. several cds pieces can be merged to create the CDS in its whole).
    If you wish to extract all the subfeatures independently activate this option.

- **--full**

    Boolean - This option allows dealing with multifeature like cds or exon, to extract the
    full sequence from start extremity to the end extremity, i.e with introns.
    The use of that option with exon feature will give the same result as extracting
    the mrna sequence (-t mRNA) and corresponds to the cdna\*.
    (To actually extract an mRNA as it is defined biologicaly you need to use the
    \`-t exon\` option wihtout the --full option and wihtout the --split option)
    Use of that option on cds will give the cdna\* without the untraslated regions (UTRs).
    \*Not a real cdna because it is not reversed

- **--up**, **-5**, **--five** or **-upstream**

    Integer - It will take that number of nucleotide in more at the 5' extremity.
    /!\\ You must activate the option "--full" if you wish to extract only the most upstream part of certain features (exon,cds,utr)
    otherwise you will extract each upstream parts of the subfeatures (e.g many cds parts may be needed to shape a cds in its whole).

- **--do**, **-3**, **--three**, **-down** or **-downstream**

    Integer - It will take that number of nucleotide in more at the 3' extremity.
    /!\\ You must activate the option "--full" if you with to extract only the most downstream part of certain feature (exon,cds,utr)
    otherwise you will extract each downstream parts of the subfeatures (e.g many cds parts may be needed to shape a cds in its whole).

- **--cdna**

    Boolean - This extract the cdna\* sequence (i.e transcribed sequence (devoid of
    introns, but containing untranslated exons)). It corresponds to extract the exons sequences.
    \*Not a real cdna because it is not reversed

- **--ofs**

    String - Output Fields Separator for the description field of the header of the
    created fasta sequences. By default it's a space < > but can be modified by any String or
    character using this option.

- **--clean\_internal\_stop** or **--cis**

    Boolean - The Clean Internal Stop option allows replacing the translation of the
    stop codons present among the sequence that is represented by the <\*> character
    by <X>. Indeed the <\*> character can be disturbing for many programs
    (e.g interproscan)

- **--clean\_final\_stop** or **--cfs**

    Boolean - The Clean Final Stop option allows removing the translation of the
    final stop codons that is represented by the <\*> character.
    This character can be disturbing for many programs (e.g interproscan)

- **--remove\_orf\_offset** or **--roo**

    Boolean - CDS can start with a phase different from 0 when a gene model is fragmented.
    When asking for protein translation this (start) offset is trimmed out automatically.
    But when you extract CDS dna sequences, this  (start) offset is not removed by default.
    To remove it activate this option. If --up or --do option are used too, the (start) offset
    is trimmed first, then is added the piece of sequence asked for.

- **-o** or **--output**

    String - Output fasta file.  If no output file is specified, the output will be
    written to STDOUT.

- **-h** or **--help**

    Boolean - Display this helpful text.

