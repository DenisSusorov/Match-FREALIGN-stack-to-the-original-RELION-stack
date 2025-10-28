#!/bin/bash
echo "1.run in relion working directory"
echo "2.mrc from frealign can be simply renamed to mrcs for getting the statistics"
echo
echo "Original star"
read ostar
echo "Original stack mrcs"
read ostack
echo "Stack from frealign mrc->mrcs"
read cstack
pdb1=$(basename -- "$ostack")
pdb1=${pdb1%.*}
pdb2=$(basename -- "$cstack")
pdb2=${pdb2%.*}
relion_image_handler --i $ostack --stats > $pdb1-stats
relion_image_handler --i $cstack --stats > $pdb2-stats
awk 'NR==FNR{c[$13$15$17$19]++;next};c[$13$15$17$19] > 0' $pdb2-stats $pdb1-stats | awk -v FS=@ '{print $1 FS}' >$pdb2-to-$pdb1-mapping

grep -v '@' $ostar > $pdb2-in-$pdb1.star
grep -f  $pdb2-to-$pdb1-mapping $ostar >> $pdb2-in-$pdb1.star
rm $pdb2-to-$pdb1-mapping $pdb1-stats $pdb2-stats
 
echo "use $pdb2-in-$pdb1.star for classification/refinement/reverse to original in relion"
