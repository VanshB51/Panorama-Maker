function [corners_fast, corners_fastR] = my_fastR_detector(Img,T)
corners_fast = my_fast_detector(Img, T);
if size(Img,3) == 3
    I = rgb2gray(Img);
end
I = double(I);

% Compute image gradients
sobel_x = fspecial('sobel');
sobel_y = sobel_x';

Ix = conv2(I, sobel_x, 'same');
Iy = conv2(I, sobel_y, 'same');

Ix2 = Ix.^2;
Iy2 = Iy.^2;
Ixy = Ix .* Iy;

% Gaussian window to sum/average over neighborhood
gauss = fspecial('gaussian', [7 7], 1.0);

Sx2 = imfilter(Ix2, gauss, 'same', 'replicate');
Sy2 = imfilter(Iy2, gauss, 'same', 'replicate');
Sxy = imfilter(Ixy, gauss, 'same', 'replicate');

k = 0.04;
R = (Sx2 .* Sy2 - Sxy.^2) - k * (Sx2 + Sy2).^2; 

x_fast = corners_fast(:,1);
y_fast = corners_fast(:,2);

% Harris value at each FAST corner
R_fast = R(sub2ind(size(R), y_fast, x_fast));

R_thresh = 9.7052e7;
strong_points = R_fast > R_thresh;
corners_fastR = corners_fast(strong_points, :);

figure;
imshow(Img);
hold on;
plot(corners_fastR(:, 1), corners_fastR(:, 2), 'r+');
hold off;
end