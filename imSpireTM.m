function rgbOut = imSpireTM(rgbIn, w_clahe)
% IMPSIRETM: Tone mapping operator
% 
% Input: 
% rgbIn: color image (RGB); assume floats are used 
% (i.e. rgbIn is read with rgbIn=im2double(hdrread('my_image.png')))
%
% w_clahe: weight for clahe enhancement (should be in [0,1]) 
%

rgbIn2 = rgbIn;
maxc = max(rgbIn(:));
rgbIn2(:,:,1) = rgbIn(:,:,1)./maxc;
rgbIn2(:,:,2) = rgbIn(:,:,2)./maxc;
rgbIn2(:,:,3) = rgbIn(:,:,3)./maxc;

hsv = rgb2hsv(rgbIn2);
v = hsv(:,:,3);
vin = v; 
maxV = maxc; 

% gamma correction
q = min(0.4+3./(4+maxV),(1+maxV)/2);
v = v.^q;
mv = mean(v(:));
p = 1.0-0.2*(0.5+atan(100*mv-5)/pi);

% enhancement
u = imguidedfilter(v);
r = 0.01;
v = v./(u.^p+r);

% clahe 
vnew = (1-w_clahe)*v+w_clahe*adapthisteq(v);
vnew = min(vnew, 1);

hsv(:,:,3) = vnew; 

% saturation correction 
hsv(:,:,2) = hsv(:,:,2).*((vin+1)./(vnew+1));
rgbOut = hsv2rgb(hsv);
end
