# NAME

agat\_sp\_manage\_attributes.pl

# DESCRIPTION

The script removes choosen attributes of selected features. It can also create new
attribute with 'empty' value, or copy paste an existing attribute using a new specified tag.
Attribute in a gff file have this shape (2 attributes here): tag=value;tag=value and
are stored within the 9th column.

# SYNOPSIS

```
agat_sp_manage_attributes.pl -gff file.gff  -att locus_tag,product,name/NewName -p level2,cds,exon [ -o outfile ]
agat_sp_manage_attributes.pl --help
```

# OPTIONS

- **--gff** or **-f**

    Input GTF/GFF file.

- **-p**,  **--type** or  **-l**

    primary tag option, case insensitive, list. Allow to specied the feature types that will be handled.
    You can specified a specific feature by given its primary tag name (column 3) as: cds, Gene, MrNa
    You can specify directly all the feature of a particular level:
          level2=mRNA,ncRNA,tRNA,etc
          level3=CDS,exon,UTR,etc
    By default all feature are taking in account. fill the option by the value "all" will have the same behaviour.

- **--tag**, **--att**

    Attributes with the tag specified will be removed from the feature type specified by the option p (primary tag). List of tag must be coma separated.
    /!\\\\ You must use "" if name contains spaces.
    Instead to remove an attribute, you can replace its Tag by a new Tag using this formulation tagName/newTagName.
    To remove all attributes non mandatory (only ID and Parent are mandatory) you can use the option with &lt;all\_attributes> parameter.

- **--add**

    Attribute specified will be added if doesn't exist. The value will be 'empty'.

- **--cp**

    When attributes specied are with this form: tagName/newTagName. By using this &lt;cp> parameter, the tag will not be modified but duplicated with the new
    tagName.

- **-o** , **--output** , **--out** or **--outfile**

    Output GFF file.  If no output file is specified, the output will be
    written to STDOUT.

- **-h** or **--help**

    Display this helpful text.

