set terminal pngcairo size 1000,700
set key outside
set xlabel "n"
set grid
set datafile separator whitespace

set ylabel "Tiempo promedio (s)"
set output "results/time_random.png"
plot "results/time_quick.dat" using 1:2 with linespoints title "quicksort", \
     "results/time_merge.dat" using 1:2 with linespoints title "merge sort"

set ylabel "Tiempo / (n log_2 n)"
set output "results/normalized_random.png"
plot "results/norm_quick.dat" using 1:2 with linespoints title "quicksort", \
     "results/norm_merge.dat" using 1:2 with linespoints title "merge sort"

set ylabel "R(n) = T_merge / T_quick"
set output "results/ratio_random.png"
plot "results/ratio.dat" using 1:2 with linespoints title "R(n)"
