.PHONY : all clean

all : report/count_report.html

results/isles.dat : data/isles.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/isles.txt --output_file=results/isles.dat

results/figure/isles.png : results/isles.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/isles.dat --output_file=results/figure/isles.png

report/count_report.html : report/count_report.qmd results/figure/isles.png
	quarto render report/count_report.qmd

clean :
	rm -f results/isles.dat results/figure/isles.png
	rm -f report/count_report.html
	rm -rf report/count_report_files# target : dependencies
