#!/bin/bash

#Obtener genoma de refencia y todos los archivos asociados
wget -O ../Lophophora_reference_genome/GCA_964133935.1.zip "https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_964133935.1/download?include_annotation_type=GENOME_FASTA&include_annotation_type=GENOME_GFF&include_annotation_type=RNA_FASTA&include_annotation_type=CDS_FASTA&include_annotation_type=PROT_FASTA&include_annotation_type=SEQUENCE_REPORT&hydrated=FULLY_HYDRATED"

#Descomprimir 
unzip GCA_964133935.1.zip -d GCA_964133935.1

