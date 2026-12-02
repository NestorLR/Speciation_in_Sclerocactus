#!/bin/bash

###This script filter by quality raw fastq data 

#Input direcory of pair-end files 
input_dir="../data/raw/Chincoya_new"

# Output directory for trimmed files
#mkdir -p ../data/raw_data/trimmed_files
output_dir="../data/trimmed/Chincoya_new"

# Loop to trimming 
find "$input_dir" -name "*_1.fastq.gz" | while read -r read1; do
  # Extraer el nombre base del archivo sin la extensión
  filename=$(basename "$read1" _1.fastq.gz)
  
  # Ruta completa del archivo R2 correspondiente
  read2="${read1/_1.fastq.gz/_2.fastq.gz}"
  
  # Run trim_galore on the input pair
  trim_galore --quality 20 --length 80 --paired --output_dir "$output_dir" "$read1" "$read2"


  
done

#move reports
cd ../data/trimmed/Chincoya_new
mkdir stats
mv *.txt stats/

