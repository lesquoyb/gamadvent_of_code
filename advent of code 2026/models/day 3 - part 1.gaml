/**
* Name: day3
* Author: baptiste
* Tags: 
*/

model day31

global {
	text_file map_input <- text_file("../includes/day3.txt");
	matrix<bool> trees <- matrix(map_input.contents collect (line: (line as list) collect (each = '#')));
	
	init {
		// converting the input into a matrix so we have coordinate => boolean, where true means the presence of a tree
		int h <- trees.rows - 1;
		int w <- trees.columns - 1;
		int max_dim <- min(h, w);
		// sweeping the whole matrix with masks of all possible squares and summing the counts of positif matches
		write "Total: " + sum(
			range(w-1) accumulate (col:
			range(h-1) accumulate (line:
				length(range(1, min(max_dim, min(w - col, h - line )))
					where (d: isSquareCorner(col, line, d))
				)
			)
		));
	}
	bool isSquareCorner(int c, int l, int dim){
		return 	trees[c,l] 	and trees[c + dim,l] 
			and trees[c,l + dim] and trees[c + dim,l+dim];
		
	}
}

experiment day3;
