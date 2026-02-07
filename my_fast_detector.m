function [corners] = my_fast_detector(Img, T)

%convert to great scale
if size(Img,3) == 3
    I = rgb2gray(Img);
else
    I = Img;
end
I = double(I);

% Circle coordinates (radius = 3)
circle = [0 -3; 1 -3; 2 -2; 3 -1; 3 0; 3 1; 2 2; 1 3; 0 3; -1 3; -2 2; -3 1; -3 0; -3 -1; -2 -2; -1 -3]; 
%shifted_imgs = zeros(size(I,1), size(I,2), size(circle,1));
for k = 1:size(circle,1)
    % Shift the image according to circle positions
    shifted_imgs(:,:,k) = circshift(I, circle(k,:));
end

% Comparing intensity differences
center = I;
is_brighter = shifted_imgs > (center + T);
is_darker   = shifted_imgs < (center - T);


% wrap the elements 1st 11 in brighter and darker to the back to check if theres 12 trues in a row
is_brighter_ext = cat(3, is_brighter, is_brighter(:,:,1:11));
is_darker_ext   = cat(3, is_darker,   is_darker(:,:,1:11));


kernel = ones(1,1,12);

win_sum_bright = convn(double(is_brighter_ext), kernel, 'valid');
win_sum_dark   = convn(double(is_darker_ext),   kernel, 'valid');

% If any window sums to 12 then it's a corner
has_bright_arc = any(win_sum_bright == 12, 3);
has_dark_arc   = any(win_sum_dark   == 12, 3);

corners = has_bright_arc | has_dark_arc;

% Remove border wrap-around
corners(1:4,:) = 0; 
corners(end-3:end,:) = 0;
corners(:,1:4) = 0;
corners(:,end-3:end) = 0;

% Extract coordinates
[y, x] = find(corners);
corners = [x, y];

figure;
imshow(Img);
hold on;
plot(corners(:, 1), corners(:, 2), 'r+');
hold off;
end
