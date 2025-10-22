#!/bin/bash
#SBATCH -J install=mae-env
#SBATCH --output=./gpu_%j.out
#SBATCH --account=beez-delta-gpu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --partition=gpuA40x4,gpuA100x4,gpuA40x4-preempt,gpuA100x4-preempt   # <-or one of: gpuA100x4 gpuA40x4 gpuA100x8 gpuMI100x8
#SBATCH --time=24:30:00
#SBATCH --mem=64g
#SBATCH --cpus-per-task=8
# # ### GPU options ###
#SBATCH --gpus-per-node=1
#SBATCH --gpus-per-task=1

. ~/.bashrc
conda env create -f env.yaml