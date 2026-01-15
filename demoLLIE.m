clear;
clc;
close all;

input_img = 'images/lowlight/11.png';
rgb_in = im2double(imread(input_img));
rgb_out = imSpire(rgb_in);

figure, imshow([rgb_in, rgb_out]);
title("Low-light image enhancement: Input image and output of imSpire");
