#PBS -N buildbasin1x
#PBS -q main
#PBS -l walltime=1:00:00
#PBS -A UMSU0012
#PBS -l select=1:ncpus=128
#PBS -e /glade/campaign/univ/umsu0012/CTSM_CAMELS/Calib_HH_MOASMO/logs/create_cases/
#PBS -o /glade/campaign/univ/umsu0012/CTSM_CAMELS/Calib_HH_MOASMO/logs/create_cases/


module load conda cdo
conda activate npl-2024a

export TMPDIR=/glade/derecho/scratch/$USER/temp
mkdir -p $TMPDIR

cmdfile=/glade/campaign/univ/umsu0012/CTSM_CAMELS/Calib_HH_MOASMO/submission/create_cases_1-671.txt

echo "Processing ${cmdfile}"

parallel -j 100 < ${cmdfile}
