#!/bin/bash
#conda install -c bioconda seqkit
cd ../Lophophora_reference_genome/

#Saca estadísticas del genoma de refencencia 
seqkit stats GCA_964133935.1_Lwill_v1_genomic.fna | sort -k2,2nr | head -10

#file                                  format  type  num_seqs        sum_len  min_len  avg_len    max_len
#GCA_964133935.1_Lwill_v1_genomic.fna  FASTA   DNA     36,991  3,323,605,279    7,118   89,849  2,725,236


# Filtra secuencias con longitud mínima de 1 Mb
seqkit seq -m 1000000 GCA_964133935.1_Lwill_v1_genomic.fna > 1Mb_large_contigs.fna

# Filtra secuencias con longitud mínima de 500 kb
seqkit seq -m 500000 GCA_964133935.1_Lwill_v1_genomic.fna > 500kb_large_contigs.fna

# Filtra secuencias con longitud mínima de 250 kb
seqkit seq -m 250000 GCA_964133935.1_Lwill_v1_genomic.fna > 250kb_large_contigs.fna

# Filtra secuencias con longitud mínima de 300 kb
seqkit seq -m 300000 GCA_964133935.1_Lwill_v1_genomic.fna -g > 300kb_large_contigs.fna
