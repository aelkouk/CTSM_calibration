#PBS -N gennewparam
#PBS -q main
#PBS -l walltime=3:00:00
#PBS -A UMSU0012
#PBS -l select=1:ncpus=128
#PBS -l job_priority=premium

# based on results from iteration-0, generate new parameter sets for iteration-1

module load conda cdo
conda activate npl-2024a-tgq
#conda activate /glade/work/guoqiang/conda-envs/PytorchEnv


export TMPDIR=/glade/derecho/scratch/$USER/temp
mkdir -p $TMPDIR

#script="/glade/u/home/guoqiang/CTSM_repos/CTSM_calibration/src/MOASMO_support/main_Derecho_part3_newparam_LSE.py"
script="/glade/work/elkoukah/empirical/tools/CTSM_calibration/src/MOASMO_support/main_Derecho_part3_newparam_LSE.py"

iter_end=4

python $script ${iter_end} 32
