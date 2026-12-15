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
conda activate busco_grp16

PROJ=/cephfs/volumes/hpc_data_grp/msc_appbio/70e465a3-ea70-4bd6-b919-9da7af124271/cloud_computing_group_project_16/
cd $PROJ

#check if busco wokrs
busco --version

# Check created transcriptome

busco -i $PROJ/trinity_out_dir.Trinity.fasta \
      -m transcriptome -l mollusca_odb10 -c 8 \
      -o busco_ours --out_path $PROJ \
      --offline --download_path $PROJ/busco_downloads -f


# Check their transcriptome

busco -i $PROJ/reference_transcriptome/HBDQ01.fasta \
      -m transcriptome -l mollusca_odb10 -c 8 \
      -o busco_ref --out_path $PROJ \
      --offline --download_path $PROJ/busco_downloads -f


# type summury

grep "C:" $PROJ/busco_ours/short_summary*.txt $PROJ/busco_ref/short_summary*.txt

