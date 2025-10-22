#!/bin/sh

#SBATCH -J unsqf-val
#SBATCH --output=./unsqf_val%j.out
#SBATCH --account=bdeu-delta-cpu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --partition=cpu
#SBATCH --time=08:30:00
#SBATCH --mem=64g
#SBATCH --cpus-per-task=8

cd /work/hdd/bdeu/ywang74/Data/imagenet

# unsquash the imagenet-val.sqf into val folder
unsquashfs -d val imagenet-val.sqf