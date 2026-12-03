/**
* Name: day1
* Author: baptiste
* Tags: 
*/

model day1

global {
    init {
        text_file pb1_input <- text_file("../includes/day1.txt");
        list<int> nbs <- pb1_input collect int(each);
        map<int,int> counts <- frequency_of(nbs, each);
        list<int> sorted <- sort(counts.pairs, each.value) collect (each.key);
        write "part 1: " + int(product(last(3, sorted)));
        write "part 2: " + int(product(first(3, sorted)));
    }
}

experiment pb1;