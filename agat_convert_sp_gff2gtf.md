# NAME

agat\_convert\_sp\_gff2gtf.pl

# DESCRIPTION

The script aims to convert any GTF/GFF file into a proper GTF file.
Full information about the format can be found here: https://github.com/NBISweden/GAAS/blob/master/annotation/knowledge/gxf.md
The last descrption of the fomat specify only 9 acctepeted feature  type (3rd colum):
gene, transcript, exon, CDS, Selenocysteine, start\_codon, stop\_codon, three\_prime\_utr and five\_prime\_utr
Nevertheless if your file contains other type of features they will not be removed,
as long as the parser can deal with them.

To be fully GTF compliant all feature need to have a gene\_id and a transcript\_id attribute.
The gene\_id	is unique identifier for the genomic source of the transcript, which is
used to group transcripts into genes.
The transcript\_id	is a unique identifier for the predicted transcript,
which is used to group features into transcripts.

Keep in mind that some bioperl versions forget to add the header (##gff-version 2) in the output.
Check the output to add it if missing, it will avoid you troubles during your downstream analyses.

# SYNOPSIS

```
agat_convert_sp_gff2gtf.pl --gff infile.gtf [ -o outfile ]
            agat_convert_sp_gff2gtf -h
```

# OPTIONS

- **--gff** or **--in**

    Input GFF file that will be read

- **--att** or **-a**

    With this option, attributes "gene\_id" and "transcript\_id" will be created when they are missing.

- **--nf**

    With this option, attibutes/values of the 9th column are written
    "attribute1 value1; attribute2 value2" instead of "attribute1 value1 ; attribute2 value2".
    (The difference is the space before the semilicon)

- **-o** , **--output** , **--out** , **--outfile** or **--gtf**

    Output GTF file. If no output file is specified, the output will be
    written to STDOUT.

- **-h** or **--help**

    Display this helpful text.

