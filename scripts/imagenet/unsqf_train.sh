#!/bin/bash

#SBATCH -J unsqf-train
#SBATCH --output=./unsqf_train%j.out
#SBATCH --account=bdeu-delta-cpu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --partition=cpu
#SBATCH --time=48:00:00
#SBATCH --mem=64g
#SBATCH --cpus-per-task=8

cd /work/hdd/bdeu/ywang74/Data/imagenet

# unsquash the imagenet-train.sqf into train folder
unsquashfs -d train imagenet-train.sqf