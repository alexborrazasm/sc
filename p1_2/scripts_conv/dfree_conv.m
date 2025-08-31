clear;
close all;

M = 6;
G = [57 67 45];

trellis = poly2trellis(M, G);
            
ds = distspec(trellis, 2);

dfree = ds.dfree