clc
clear all
close all
warning off

SR = 0.50;
mask_size = [256,232];

mask = zeros(mask_size);
interval = round(1/SR);
for i = 0: mask_size(2)/(2 * 1/(SR))
   
  mask(:,round(mask_size(2)/2 + 1 - i * interval)) = 1;
  mask(:,round(mask_size(2)/2 + 1 + i * interval)) = 1;
    
end

realSR = sum(mask(:))/numel(mask)

imagesc(mask);
colormap('gray');

%save('mask_50%_1D_Uniform.mat', 'mask', '-v7.3');