# NAME

agat\_sp\_fix\_longest\_ORF.pl

# DESCRIPTION

The script looks for other ORF in each gene model described in the gff file.
Several ouput files will be written if you specify an output. One will contain the gene not modified (intact),
one the gene models fixed, one contains the putative pseudogene detected (As they are just putatuve, they are also present among the intacts ), and a last a report of the results.
Pseudogene particularity: If gene contains mRNA models goods and mRNA that look like a pseudogene, the pseudogene one will be removed.

# SYNOPSIS

```
agat_sp_fix_longest_ORF.pl -gff infile.gff --fasta genome.fa [ -o outfile ]
agat_sp_fix_longest_ORF.pl --help
```

# OPTIONS

- **-gff**

    Input GTF/GFF file.

- **-fa** or **--fasta**

    Genome fasta file.
    The name of the fasta file containing the genome to work with.

- **--ct**, **--codon** or **--table**

    Codon table to use. 0 By default.

- **-m** or **--model**

    Kind of ORF fix Model you want. By default all are used. To define specific model writte: --model 1,4
    Model1 = sequence original is part of new prediction; the predicted one is longest
    Model2 = sequence original predicted are different; the predicted one is longest, they don't overlap each other.
    Model3 = original protein and predicted one are different; the predicted one is longest, they overlap each other.
    Model4 = The prediction is shorter... /!\\
    Model5 = The prediction is shorter... /!\\
    Model6 = The prediction is same size but not correct frame (+1 or +2 bp gives frame shift).

- **-s** or **--split**

    This option is usefull for Model2. Indeed when the prediction is non overlapping the original cds, it is possible to split the gene into two different genes. By default we don't split it.
    We keep the longest. If you want to split it type: -s

- **-o** , **--output** , **--out** or **--outfile**

    Output GFF file.  If no output file is specified, the output will be
    written to STDOUT.

- **-v**

    verbose

- **-h** or **--help**

    Display this helpful text.

