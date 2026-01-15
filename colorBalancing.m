function rgbOut = colorBalancing(rgbIn)
c_min = 1;
c_max = 99;
mi = prctile(rgbIn,c_min,[1 2]);
ma = prctile(rgbIn,c_max,[1 2]);
rgbOut = (rgbIn - mi)./(ma-mi); % color stretching
end
