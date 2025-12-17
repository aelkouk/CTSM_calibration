
iter=iter3

#path=/glade/campaign/univ/umsu0012/CTSM_CAMELS/Calib_HH_MOASMO/run_allbasin_$iter/$iter
path=/glade/campaign/univ/umsu0012/CTSM_CAMELS/Calib_HH_MOASMO/run_allbasin_LSEnormKGE/$iter
echo "submitting ${path}"

for b in {1..41}
do

echo "submit batch${b}:"

pathb=${path}/batch${b}

# ls $pathb
cd $pathb
qsub submission.sh

done
