clear;
clc;
close all;

input_img = 'images/hdri/memorial.hdr';
rgb_in = im2double(hdrread(input_img));
rgb_out = imSpireTM(rgb_in, 0.5);

figure, imshow([rgb_in, rgb_out]);
title("Tone mapping: Input image and output of imSpireTM");
