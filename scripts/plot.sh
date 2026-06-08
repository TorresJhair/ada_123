#!/usr/bin/env bash
set -euo pipefail

out="results/results.csv"
[ -f "$out" ] || { echo "No se encuentra $out"; exit 1; }

# Extraer datos para gnuplot
awk -F, 'NR>1 && $2=="random" && $1=="quick" && $6==1 {sum[$3]+=$5; c[$3]++} END{for(n in sum) print n, sum[n]/c[n]}' "$out" | sort -n > results/time_quick.dat
awk -F, 'NR>1 && $2=="random" && $1=="merge" && $6==1 {sum[$3]+=$5; c[$3]++} END{for(n in sum) print n, sum[n]/c[n]}' "$out" | sort -n > results/time_merge.dat
awk -F, 'function log2(x){return log(x)/log(2)} NR>1 && $2=="random" && $1=="quick" && $6==1 {sum[$3]+=$5; c[$3]++} END{for(n in sum) print n, (sum[n]/c[n])/(n*log2(n))}' "$out" | sort -n > results/norm_quick.dat
awk -F, 'function log2(x){return log(x)/log(2)} NR>1 && $2=="random" && $1=="merge" && $6==1 {sum[$3]+=$5; c[$3]++} END{for(n in sum) print n, (sum[n]/c[n])/(n*log2(n))}' "$out" | sort -n > results/norm_merge.dat
awk -F, 'NR>1 && $2=="random" && $6==1 {sum[$1","$3]+=$5; c[$1","$3]++} END{for(k in c){split(k,a,","); avg[a[1]","a[2]]=sum[k]/c[k]} for(k in avg){split(k,a,","); if(a[1]=="merge"){n=a[2]; q=avg["quick,"n]; if(q>0) print n, avg[k]/q}}}' "$out" | sort -n > results/ratio.dat

gnuplot <<'EOF'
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
EOF

rm -f results/*.dat
echo "Graficos generados en results/"
