#!/bin/bash
#SBATCH --job-name=busco_grp16
#SBATCH --partition=msc_appbio
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --output=%x_%j.out
#SBATCH --error=%x_%j.err


module load miniforge3
eval "$(conda shell.bash hook)"
conda activate trinity_grp16

PROJ=/cephfs/volumes/hpc_data_grp/msc_appbio/70e465a3-ea70-4bd6-b919-9da7af124271/cloud_computing_group_project_16/
cd $PROJ


bowtie2-build --threads 8 trinity_out_dir.Trinity.fasta Trinity


