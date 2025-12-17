#PBS -N geninitparam
#PBS -q main
#PBS -l job_priority=premium
#PBS -l walltime=2:00:00
#PBS -A UMSU0012
#PBS -l select=1:ncpus=128

# generate hundreds of parameter sets (iteration 0)

module load conda cdo
conda activate npl-2024a-tgq


export TMPDIR=/glade/derecho/scratch/$USER/temp
mkdir -p $TMPDIR

script="/glade/work/elkoukah/empirical/tools/CTSM_calibration/src/MOASMO_support/main_MOASMO_Derecho_part1_initparams.py"
config_path="/glade/campaign/univ/umsu0012/CTSM_CAMELS/Calib_HH_MOASMO/configuration"

iter_start=0
iter_end=1 # due to the method range(iter_start, iter_end), it will only run iteration 0

# Generate a list of configuration files
config_files=$(find $config_path -name '_level*_config_MOASMO.toml')

# Use parallel with :::
# parallel -j 120 python $script ::: $config_files ::: $iter_start ::: $iter_end
find $config_path -name '_level*_config_MOASMO.toml' | \
parallel -j 120 python $script {} $iter_start $iter_end