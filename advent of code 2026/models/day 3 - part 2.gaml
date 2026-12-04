/**
* Name: day3
* Author: baptiste
* Tags: 
*/

model day3

global {


	init {
		text_file map_input <- text_file("../includes/day3.txt");
		// converting the input into a matrix so we have coordinate => boolean, where true means the presence of a tree
		matrix<bool> trees <- matrix(map_input.contents collect (line: (line as list) collect (each = '#')));
		int h <- trees.rows - 1;
		int w <- trees.columns - 1;
		int max_dim <- min(h, w);
		// sweeping the whole matrix with masks of all possible squares and summing the counts of positif matches
		int total <- 0;
		matrix<int> res <- matrix_with({7,7},0);
		loop col from:0 to:(w-1) {
			loop line from:0 to:(h-1) {
				loop d from:1 to:min(max_dim, w - col -1, h - line-1 ){
					loop it from:0 to:min(h-line-d, w - col-d,col){
						if // line + d +it <= h and col + d + it <= w and col-it >= 0 and line-it>=0
									trees[col,line] 			and trees[col + d,line+it] 
								and 	trees[col-it,line + d] 	and trees[col + d -it,line+d -it]{

							res[col,line] <- res[col,line]+1;
						}	
					}
				}
				
			}
			
		}
		write matrix<int>(trees);
		write "======";
		write res;
		write "Total: \n" + sum(res);
	}
}

experiment day3;
