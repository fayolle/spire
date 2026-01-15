clear;
clc;
close all;

input_img = 'images/hazy/081.png';
rgb_in = im2double(imread(input_img));
rgb_out = imSpireClarify(rgb_in, "haze");

figure, imshow([rgb_in, rgb_out]); 
title("Hazy image clarification: Input image and output of imSpireClarify");


clear; 

input_img = 'images/sandstorm/061.png';
rgb_in = im2double(imread(input_img));
rgb_out = imSpireClarify(rgb_in, "sandstorm");

figure, imshow([rgb_in, rgb_out]);
title("Sand-dust image clarification: Input image and output of imSpireClarify");


clear;

input_img = 'images/underwater/043.png';
rgb_in = im2double(imread(input_img));
rgb_out = imSpireClarify(rgb_in, "underwater");

figure, imshow([rgb_in, rgb_out]);
title("Underwater image clarification: Input image and output of imSpireClarify");
