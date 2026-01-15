# SPIRE: Simple and Practical Image Restoration and Enhancement
MATLAB implementation of our approach to image enhancement (low-light images), clarification (hazy, sand-dust, underwater images) and HDR image tone mapping. 

## Quick start 
* ```demoLLIE``` for low-light image enhancement with ```imSpire``` 
* ```demoHDRI``` for our tone mapping operator ```imSpireTM``` 
* ```demoTurbid``` for the clarification of turbid images (hazy/foggy, sand-dust and underwater images) with ```imSpireClarify``` 

## Requirements 
Any recent version of MATLAB with the image processing toolbox. 

## Dependencies
The function 'ROP_plus' used for clarification comes from this [repository](https://github.com/junliumath/ROP). It can be replaced by any other clarification methods (SLP, RGCP, ...) 
