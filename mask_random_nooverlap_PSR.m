clc
clear all
close all
warning off

mask_size = [256,250];
acs = 24;
SR = 0.48;

x = mask_size(1);
y = mask_size(2);

mask = zeros(x,y);

psr = 0;
%%
while psr <8
if mod(y,2) == 0 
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

realSR = sum(mask(:))/numel(mask);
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
  realSR = sum(mask(:))/numel(mask);
end
psr = PSR(mask);
end
final_mask = mask';
imagesc(final_mask)
colormap('gray')
realSR = sum(mask(:))/numel(mask)
psr
%save('mask_48_nooverlap_PSR8.1771.mat', 'final_mask', '-v7.3');