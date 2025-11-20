clc
clear all
close all
warning off

mask_size = [256,250];
acs = 24;
SR = 0.33;

x = mask_size(1);
y = mask_size(2);

if mod(y,2) == 0 
    mask = zeros(x,y);
    acs_L = y/2 - acs/2 +1;
    acs_R = y/2 + acs/2;
    mask(:,acs_L:acs_R) = 1;
    
    for n = 1:acs_L-1
        mask(:,n) = randsrc(1,1,[1 0; 0.5 0.5]);
    end
    %imagesc(mask)
    for n = acs_R+1:y
        if mask(1,y-n+1) == 0
            mask(:,n) = 1;
        end
    end
end

realSR = sum(mask(:))/numel(mask)
%imagesc(mask)

while roundn(realSR,-2) ~= SR
%while realSR ~= SR
   if realSR > SR
       k = 1;
       place = find(mask(1,1:y) == 1);
       while k
           change_place = place(randperm(numel(place),1));
           if change_place < acs_L || change_place > acs_R
               k = 0;
           end
       end
       mask(:,change_place) = 0;
   end
    
   if realSR < SR
           place = find(mask(1,1:y) == 0);
           change_place =  place(randperm(numel(place),1));
       mask(:,change_place) = 1;
   end
   realSR = sum(mask(:))/numel(mask)
  
end
imagesc(mask)
colormap('gray')

%save('mask_33_LSpine_5_nooverlap.mat', 'final_mask', '-v7.3');