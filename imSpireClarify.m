function rgbOut = imSpireClarify(rgbIn, image_type)
% IMPSIRECLARIFY: Turbid image clarification
%
% Input:
% rgbIn: color image (RGB); assume floats are used
% (i.e. rgbIn is read with rgbIn=im2double(imread('my_image.png')))
% image_type: Image type as a string ("haze" or "sandstorm" or "underwater")

if (strcmp(image_type, "haze"))
    image_type = 1;
    rgbOut = ROP_plus(rgbIn, image_type);
elseif (strcmp(image_type, "sandstorm"))
    image_type = 2;
    rgbOut = ROP_plus(rgbIn, image_type);
elseif (strcmp(image_type, "underwater"))
    image_type = 3;
    rgbOut = ROP_plus(rgbIn, image_type);
else
    error("Invalid image type");
end

rgbIn = im2double(rgbOut);
b = 0.5;
rgbIn2 = rgbIn;
maxc = max(rgbIn(:));
rgbIn2(:,:,1) = rgbIn(:,:,1)./maxc;
rgbIn2(:,:,2) = rgbIn(:,:,2)./maxc;
rgbIn2(:,:,3) = rgbIn(:,:,3)./maxc;

hsv = rgb2hsv(rgbIn2);
v = hsv(:,:,3);
vin = v; 
maxV = maxc; 

q = min(0.4+3./(4+maxV),(1+maxV)/2);
v =v.^q;
p = 0.5; 
r = 0.01;
v = v./(imguidedfilter(v).^p+r);
vnew = (1-b)*v+b*adapthisteq(v);
vnew = min(vnew, 1);
hsv(:,:,3) = vnew; 
hsv(:,:,2) = hsv(:,:,2).*((vin+1)./(vnew+1));
rgbOut = hsv2rgb(hsv);

rgbOut = colorBalancing(rgbOut);
end
