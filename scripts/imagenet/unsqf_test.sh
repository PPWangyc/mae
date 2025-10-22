#!/bin/bash

#SBATCH -J unsqf-test
#SBATCH --output=./unsqf_test%j.out
#SBATCH --account=bdeu-delta-cpu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --partition=cpu
#SBATCH --time=08:30:00
#SBATCH --mem=64g
#SBATCH --cpus-per-task=8

cd /work/hdd/bdeu/ywang74/Data/imagenet

# unsquash the imagenet-test.sqf into test folder
unsquashfs -d test imagenet-test.sqf