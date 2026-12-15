#!/bin/bash
#SBATCH --job-name=trinity_grp16
#SBATCH --partition=msc_appbio
#SBATCH --cpus-per-task=6
#SBATCH --mem=20G
#SBATCH --time=2-00:00:00
#SBATCH --output=%x_%j.out
#SBATCH --error=%x_%j.err

module load miniforge3
eval "$(conda shell.bash hook)"
conda activate trinity_grp16
export PATH="$HOME/salmon-latest_linux_x86_64/bin:$PATH"
salmon --version
Trinity --seqType fq --left /cephfs/volumes/hpc_data_grp/msc_appbio/70e465a3-ea70-4bd6-b919-9da7af124271/cloud_computing_group_project_16/raw_data/compressed_fastq/ERR4859139/ERR4859139_1.fastq.gz --right /cephfs/volumes/hpc_data_grp/msc_appbio/70e465a3-ea70-4bd6-b919-9da7af124271/cloud_computing_group_project_16/raw_data/compressed_fastq/ERR4859139/ERR4859139_2.fastq.gz --CPU 6 --max_memory 18G --min_kmer_cov 2 --min_glue 2


