#!/bin/bash

source ~/miniforge3/etc/profile.d/conda.sh
conda activate grp16

cd /mnt/c/Users/tomar/Documents/Uni/Cloud_Computing/step_3

bowtie2-build --threads 20 ../trinity_all24_assembly/trinity_final.Trinity.fasta Trinity

bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859139/ERR4859139_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859139/ERR4859139_2.fastq.gz -S ERR4859139.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859140/ERR4859140_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859140/ERR4859140_2.fastq.gz -S ERR4859140.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859141/ERR4859141_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859141/ERR4859141_2.fastq.gz -S ERR4859141.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859142/ERR4859142_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859142/ERR4859142_2.fastq.gz -S ERR4859142.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859143/ERR4859143_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859143/ERR4859143_2.fastq.gz -S ERR4859143.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859144/ERR4859144_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859144/ERR4859144_2.fastq.gz -S ERR4859144.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859145/ERR4859145_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859145/ERR4859145_2.fastq.gz -S ERR4859145.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859146/ERR4859146_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859146/ERR4859146_2.fastq.gz -S ERR4859146.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859147/ERR4859147_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859147/ERR4859147_2.fastq.gz -S ERR4859147.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859148/ERR4859148_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859148/ERR4859148_2.fastq.gz -S ERR4859148.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859149/ERR4859149_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859149/ERR4859149_2.fastq.gz -S ERR4859149.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859150/ERR4859150_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859150/ERR4859150_2.fastq.gz -S ERR4859150.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859151/ERR4859151_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859151/ERR4859151_2.fastq.gz -S ERR4859151.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859152/ERR4859152_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859152/ERR4859152_2.fastq.gz -S ERR4859152.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859153/ERR4859153_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859153/ERR4859153_2.fastq.gz -S ERR4859153.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859154/ERR4859154_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859154/ERR4859154_2.fastq.gz -S ERR4859154.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859155/ERR4859155_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859155/ERR4859155_2.fastq.gz -S ERR4859155.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859156/ERR4859156_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859156/ERR4859156_2.fastq.gz -S ERR4859156.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859157/ERR4859157_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859157/ERR4859157_2.fastq.gz -S ERR4859157.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859158/ERR4859158_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859158/ERR4859158_2.fastq.gz -S ERR4859158.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859159/ERR4859159_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859159/ERR4859159_2.fastq.gz -S ERR4859159.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859160/ERR4859160_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859160/ERR4859160_2.fastq.gz -S ERR4859160.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859161/ERR4859161_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859161/ERR4859161_2.fastq.gz -S ERR4859161.sam
bowtie2 -p 20 -k 40 -x Trinity -1 ../raw_data/compressed_fastq/ERR4859162/ERR4859162_1.fastq.gz -2 ../raw_data/compressed_fastq/ERR4859162/ERR4859162_2.fastq.gz -S ERR4859162.sam

samtools view -b ERR4859139.sam > ERR4859139.bam
samtools view -b ERR4859140.sam > ERR4859140.bam
samtools view -b ERR4859141.sam > ERR4859141.bam
samtools view -b ERR4859142.sam > ERR4859142.bam
samtools view -b ERR4859143.sam > ERR4859143.bam
samtools view -b ERR4859144.sam > ERR4859144.bam
samtools view -b ERR4859145.sam > ERR4859145.bam
samtools view -b ERR4859146.sam > ERR4859146.bam
samtools view -b ERR4859147.sam > ERR4859147.bam
samtools view -b ERR4859148.sam > ERR4859148.bam
samtools view -b ERR4859149.sam > ERR4859149.bam
samtools view -b ERR4859150.sam > ERR4859150.bam
samtools view -b ERR4859151.sam > ERR4859151.bam
samtools view -b ERR4859152.sam > ERR4859152.bam
samtools view -b ERR4859153.sam > ERR4859153.bam
samtools view -b ERR4859154.sam > ERR4859154.bam
samtools view -b ERR4859155.sam > ERR4859155.bam
samtools view -b ERR4859156.sam > ERR4859156.bam
samtools view -b ERR4859157.sam > ERR4859157.bam
samtools view -b ERR4859158.sam > ERR4859158.bam
samtools view -b ERR4859159.sam > ERR4859159.bam
samtools view -b ERR4859160.sam > ERR4859160.bam
samtools view -b ERR4859161.sam > ERR4859161.bam
samtools view -b ERR4859162.sam > ERR4859162.bam

corset -n ERR4859139,ERR4859140,ERR4859141,ERR4859142,ERR4859143,ERR4859144,ERR4859145,ERR4859146,ERR4859147,ERR4859148,ERR4859149,ERR4859150,ERR4859151,ERR4859152,ERR4859153,ERR4859154,ERR4859155,ERR4859156,ERR4859157,ERR4859158,ERR4859159,ERR4859160,ERR4859161,ERR4859162 ERR4859139.bam ERR4859140.bam ERR4859141.bam ERR4859142.bam ERR4859143.bam ERR4859144.bam ERR4859145.bam ERR4859146.bam ERR4859147.bam ERR4859148.bam ERR4859149.bam ERR4859150.bam ERR4859151.bam ERR4859152.bam ERR4859153.bam ERR4859154.bam ERR4859155.bam ERR4859156.bam ERR4859157.bam ERR4859158.bam ERR4859159.bam ERR4859160.bam ERR4859161.bam ERR4859162.bam
