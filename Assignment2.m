close all;

 % Load the images
 im1 = imread('S1-im1.png');
 im2 = imread('S1-im2.png');
 im3 = imread('S2im1.jpeg');
 im4 = imread('S2im2.jpeg');

 im6 = imread('S3im1.jpeg');
 im7 = imread('S3im2.jpeg');
 im8 = imread('S3im3.jpeg');
 im9 = imread('S3im4.jpeg');
 im10 = imread('S4im1.jpeg');
 im11 = imread('S4im2.jpeg');
 im12 = imread('S4im3.jpeg');
 im13 = imread('S4im4.jpeg');

 % Resize the images to 750x480
 resized_im1 = imresize(im1, [750, 480]);
 resized_im2 = imresize(im2, [750, 480]);
 resized_im3 = imresize(im3, [750, 480]);
 resized_im4 = imresize(im4, [750, 480]);

 resized_im6 = imresize(im6, [750, 480]);
 resized_im7 = imresize(im7, [750, 480]);
 resized_im8 = imresize(im8, [750, 480]);
 resized_im9 = imresize(im9, [750, 480]);
 resized_im10 = imresize(im10, [750, 480]);
 resized_im11 = imresize(im11, [750, 480]);
 resized_im12 = imresize(im12, [750, 480]);
 resized_im13 = imresize(im13, [750, 480]);


 % Convert images to double precision
 im1 = im2double(resized_im1);
 im2 = im2double(resized_im2);
 im3 = im2double(resized_im3);
 im4 = im2double(resized_im4);

 im6 = im2double(resized_im6);
 im7 = im2double(resized_im7);
 im8 = im2double(resized_im8);
 im9 = im2double(resized_im9);
 im10 = im2double(resized_im10);
 im11 = im2double(resized_im11);
 im12 = im2double(resized_im12);
 im13 = im2double(resized_im13);


% % Save the images
imwrite(im3, 'S2-im1.png');
imwrite(im4, 'S2-im2.png');
imwrite(im6, 'S3-im1.png');
imwrite(im7, 'S3-im2.png');
imwrite(im8, 'S3-im3.png');
imwrite(im9, 'S3-im4.png');
imwrite(im10, 'S4-im1.png');
imwrite(im11, 'S4-im2.png');
imwrite(im12, 'S4-im3.png');
imwrite(im13, 'S4-im4.png');



%% PART-2.1
T = 30;

my_fast_detector(resized_im1, T);
saveas(gcf, 'S1-fast.png');

my_fast_detector(resized_im3, T);
saveas(gcf, 'S2-fast.png');

%% PART2.2

my_fastR_detector(resized_im1,T);
saveas(gcf, 'S1-fastR.png');

my_fastR_detector(resized_im3,T);
saveas(gcf, 'S2-fastR.png');

%% PART 3

%% Sample image 1
im1_gray = rgb2gray(resized_im1);
im2_gray = rgb2gray(resized_im2);

% Get the corners by both methods
[corners_fast1, corners_fastR1] = my_fastR_detector(resized_im1, T);
[corners_fast2, corners_fastR2] = my_fastR_detector(resized_im2, T);

x1 = corners_fast1(:,1);  y1 = corners_fast1(:,2);
x2 = corners_fastR1(:,1); y2 = corners_fastR1(:,2);
x3 = corners_fast2(:,1);  y3 = corners_fast2(:,2);
x4 = corners_fastR2(:,1); y4 = corners_fastR2(:,2);


points1_fast  = ORBPoints([x1,y1]);
points2_fast  = ORBPoints([x3,y3]);

points1_fastR = ORBPoints([x2, y2]);
points2_fastR = ORBPoints([x4,y4]);


[features1_fast, validPoints1_fast]   = extractFeatures(im1_gray, points1_fast, 'Method', 'ORB');
[features2_fast, validPoints2_fast]   = extractFeatures(im2_gray, points2_fast, 'Method', 'ORB');

[features1_fastR, validPoints1_fastR] = extractFeatures(im1_gray, points1_fastR, 'Method', 'ORB');
[features2_fastR, validPoints2_fastR] = extractFeatures(im2_gray, points2_fastR, 'Method', 'ORB');

indexPairs_fast  = matchFeatures(features1_fast,  features2_fast);
indexPairs_fastR = matchFeatures(features1_fastR, features2_fastR);

matchedPoints1_fast  = validPoints1_fast(indexPairs_fast(:,1));
matchedPoints2_fast  = validPoints2_fast(indexPairs_fast(:,2));

matchedPoints1_fastR = validPoints1_fastR(indexPairs_fastR(:,1));
matchedPoints2_fastR = validPoints2_fastR(indexPairs_fastR(:,2));

%Visualization
figure;
imshow(cat(2, im1, im2), []);
hold on;
matchedPoints2_fast.Location(:, 1) = matchedPoints2_fast.Location(:, 1) + size(im1, 2);

plot(matchedPoints1_fast.Location(:, 1), matchedPoints1_fast.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");
plot(matchedPoints2_fast.Location(:, 1), matchedPoints2_fast.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");

for i = 1:size(matchedPoints1_fast.Location, 1)
    plot([matchedPoints1_fast.Location(i, 1), matchedPoints2_fast.Location(i, 1)], ...
         [matchedPoints1_fast.Location(i, 2), matchedPoints2_fast.Location(i, 2)], 'y-', 'LineWidth', 1,'Color',"r");
end
saveas(gcf, 'S1-fastMatch.png');

% Visualization 
figure;
imshow(cat(2, im1, im2), []);
hold on;
matchedPoints2_fastR.Location(:, 1) = matchedPoints2_fastR.Location(:, 1) + size(im1, 2);

plot(matchedPoints1_fastR.Location(:, 1), matchedPoints1_fastR.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");
plot(matchedPoints2_fastR.Location(:, 1), matchedPoints2_fastR.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");

for i = 1:size(matchedPoints1_fastR.Location, 1)
    plot([matchedPoints1_fastR.Location(i, 1), matchedPoints2_fastR.Location(i, 1)], ...
         [matchedPoints1_fastR.Location(i, 2), matchedPoints2_fastR.Location(i, 2)], 'y-', 'LineWidth', 1,'Color',"r");
end
saveas(gcf, 'S1-fastRMatch.png');


%% Sample images 2

im3_gray = rgb2gray(resized_im3);
im4_gray = rgb2gray(resized_im4);

% Get the corners by both methods
[corners_fast3, corners_fastR3] = my_fastR_detector(resized_im3, T);
[corners_fast4, corners_fastR4] = my_fastR_detector(resized_im4, T);

x1 = corners_fast3(:,1);  y1 = corners_fast3(:,2);
x2 = corners_fastR3(:,1); y2 = corners_fastR3(:,2);
x3 = corners_fast4(:,1);  y3 = corners_fast4(:,2);
x4 = corners_fastR4(:,1); y4 = corners_fastR4(:,2);


points3_fast  = ORBPoints([x1,y1]);
points4_fast  = ORBPoints([x3,y3]);

points3_fastR = ORBPoints([x2, y2]);
points4_fastR = ORBPoints([x4, y4]);


[features3_fast, validPoints3_fast]   = extractFeatures(im3_gray, points3_fast, 'Method', 'ORB');
[features4_fast, validPoints4_fast]   = extractFeatures(im4_gray, points4_fast, 'Method', 'ORB');

[features3_fastR, validPoints3_fastR] = extractFeatures(im3_gray, points3_fastR, 'Method', 'ORB');
[features4_fastR, validPoints4_fastR] = extractFeatures(im4_gray, points4_fastR, 'Method', 'ORB');

indexPairs_fast  = matchFeatures(features3_fast,  features4_fast);
indexPairs_fastR = matchFeatures(features3_fastR, features4_fastR);

matchedPoints3_fast  = validPoints3_fast(indexPairs_fast(:,1));
matchedPoints4_fast  = validPoints4_fast(indexPairs_fast(:,2));

matchedPoints3_fastR = validPoints3_fastR(indexPairs_fastR(:,1));
matchedPoints4_fastR = validPoints4_fastR(indexPairs_fastR(:,2));

%Visualization
figure;
imshow(cat(2, im3, im4), []);
hold on;
matchedPoints4_fast.Location(:, 1) = matchedPoints4_fast.Location(:, 1) + size(im3, 2);

plot(matchedPoints3_fast.Location(:, 1), matchedPoints3_fast.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");
plot(matchedPoints4_fast.Location(:, 1), matchedPoints4_fast.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");

for i = 1:size(matchedPoints3_fast.Location, 1)
    plot([matchedPoints3_fast.Location(i, 1), matchedPoints4_fast.Location(i, 1)], ...
         [matchedPoints3_fast.Location(i, 2), matchedPoints4_fast.Location(i, 2)], 'y-', 'LineWidth', 1,'Color',"r");
end
saveas(gcf, 'S2-fastMatch.png');

% Visualization 
figure;
imshow(cat(2, im3, im4), []);
hold on;
matchedPoints4_fastR.Location(:, 1) = matchedPoints4_fastR.Location(:, 1) + size(im3, 2);

plot(matchedPoints3_fastR.Location(:, 1), matchedPoints3_fastR.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");
plot(matchedPoints4_fastR.Location(:, 1), matchedPoints4_fastR.Location(:, 2), 'ro', 'MarkerSize', 10,'Color',"r");

for i = 1:size(matchedPoints3_fastR.Location, 1)
    plot([matchedPoints3_fastR.Location(i, 1), matchedPoints4_fastR.Location(i, 1)], ...
         [matchedPoints3_fastR.Location(i, 2), matchedPoints4_fastR.Location(i, 2)], 'y-', 'LineWidth', 1,'Color',"r");
end
saveas(gcf, 'S2-fastRMatch.png');

close all;

%}

%% PART 4
confidence = 99;
num_trials = 700;

%% FAST - Panoramas :-
%% S1-panorama
S1_im1 = resized_im1;
S1_im2 = resized_im2;

S1_im1_gray = im2gray(S1_im1);
S1_im2_gray = im2gray(S1_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S1_im1_gray);
imageSize(2,:) = size(S1_im2_gray);

points1 = cornerPoints(corners_fast1);
[features1, points1] = extractFeatures(S1_im1_gray, points1);

points2 = cornerPoints(corners_fast2);
[features2, points2] = extractFeatures(S1_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);
matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);

% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S1_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S1_im1, S1_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display 
figure;
imshow(panorama);

%% S2-panorama
S2_im1 = imresize(im2double(imread('S2-im1.png')), [750 480]);
S2_im2 = imresize(im2double(imread('S2-im2.png')), [750 480]);

S2_im1_gray = im2gray(S2_im1);
S2_im2_gray = im2gray(S2_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S2_im1_gray);
imageSize(2,:) = size(S2_im2_gray);



points1 = cornerPoints(corners_fast3);
[features1, points1] = extractFeatures(S2_im1_gray, points1);

points2 = cornerPoints(corners_fast4);
[features2, points2] = extractFeatures(S2_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);

matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);


% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S2_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S2_im1, S2_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);



%% S3-panorama
S3_im1 = imresize(im2double(imread('S3-im1.png')), [750 480]);
S3_im2 = imresize(im2double(imread('S3-im2.png')), [750 480]);

S3_im1_gray = im2gray(S3_im1);
S3_im2_gray = im2gray(S3_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S3_im1_gray);
imageSize(2,:) = size(S3_im2_gray);

[corners_fast6,corners_fastR6] = my_fastR_detector(resized_im6,T);
[corners_fast7,corners_fastR7] = my_fastR_detector(resized_im7,T);

points1 = cornerPoints(corners_fast6);
[features1, points1] = extractFeatures(S3_im1_gray, points1);

points2 = cornerPoints(corners_fast7);
[features2, points2] = extractFeatures(S3_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);
matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);

% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S3_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S3_im1, S3_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);



%% S4-panorama

S4_im1 = imresize(im2double(imread('S4-im1.png')), [750 480]);
S4_im2 = imresize(im2double(imread('S4-im2.png')), [750 480]);

S4_im1_gray = im2gray(S4_im1);
S4_im2_gray = im2gray(S4_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S4_im1_gray);
imageSize(2,:) = size(S4_im2_gray);

[corners_fast10,corners_fastR10] = my_fastR_detector(resized_im10,T);
[corners_fast11,corners_fastR11] = my_fastR_detector(resized_im11,T);

points1 = cornerPoints(corners_fast10);
[features1, points1] = extractFeatures(S4_im1_gray, points1);

points2 = cornerPoints(corners_fast11);
[features2, points2] = extractFeatures(S4_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);
matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);

% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S4_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S4_im1, S4_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);
%}
%
confidence = 99;
num_trials = 500;

%% FASTR - Panoramas :-
%% S1-panorama
S1_im1 = resized_im1;
S1_im2 = resized_im2;

S1_im1_gray = im2gray(S1_im1);
S1_im2_gray = im2gray(S1_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S1_im1_gray);
imageSize(2,:) = size(S1_im2_gray);

points1 = cornerPoints(corners_fastR1);
[features1, points1] = extractFeatures(S1_im1_gray, points1);

points2 = cornerPoints(corners_fastR2);
[features2, points2] = extractFeatures(S1_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);
matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);

%matchedPoints2 = matchedPoints2_fastR;
%matchedPoints1 = matchedPoints1_fastR;
% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S1_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S1_im1, S1_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);
imwrite(panorama,'S1-panorama.png');


%% S2-panorama
S2_im1 = imresize(im2double(imread('S2-im1.png')), [750 480]);
S2_im2 = imresize(im2double(imread('S2-im2.png')), [750 480]);

S2_im1_gray = im2gray(S2_im1);
S2_im2_gray = im2gray(S2_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S2_im1_gray);
imageSize(2,:) = size(S2_im2_gray);



points1 = cornerPoints(corners_fastR3);
[features1, points1] = extractFeatures(S2_im1_gray, points1);

points2 = cornerPoints(corners_fastR4);
[features2, points2] = extractFeatures(S2_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);

matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);


% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S2_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S2_im1, S2_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);
imwrite(panorama,'S2-panorama.png');


%% S3-panorama
S3_im1 = imresize(im2double(imread('S3-im1.png')), [750 480]);
S3_im2 = imresize(im2double(imread('S3-im2.png')), [750 480]);

S3_im1_gray = im2gray(S3_im1);
S3_im2_gray = im2gray(S3_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S3_im1_gray);
imageSize(2,:) = size(S3_im2_gray);

[corners_fast6,corners_fastR6] = my_fastR_detector(resized_im6,T);
[corners_fast7,corners_fastR7] = my_fastR_detector(resized_im7,T);

points1 = cornerPoints(corners_fastR6);
[features1, points1] = extractFeatures(S3_im1_gray, points1);

points2 = cornerPoints(corners_fastR7);
[features2, points2] = extractFeatures(S3_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);
matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);

% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S3_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S3_im1, S3_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);
imwrite(panorama,'S3-panorama.png');


%% S4-panorama

S4_im1 = imresize(im2double(imread('S4-im1.png')), [750 480]);
S4_im2 = imresize(im2double(imread('S4-im2.png')), [750 480]);

S4_im1_gray = im2gray(S4_im1);
S4_im2_gray = im2gray(S4_im2);

numImages = 2;
imageSize = zeros(numImages, 2);
imageSize(1,:) = size(S4_im1_gray);
imageSize(2,:) = size(S4_im2_gray);

[corners_fast10,corners_fastR10] = my_fastR_detector(resized_im10,T);
[corners_fast11,corners_fastR11] = my_fastR_detector(resized_im11,T);

points1 = cornerPoints(corners_fastR10);
[features1, points1] = extractFeatures(S4_im1_gray, points1);

points2 = cornerPoints(corners_fastR11);
[features2, points2] = extractFeatures(S4_im2_gray, points2);

% Initialize transformation objects
tforms(numImages) = projective2d(eye(3));

% Match features
indexPairs = matchFeatures(features2, features1, 'Unique', true);
matchedPoints2 = points2(indexPairs(:,1), :);
matchedPoints1 = points1(indexPairs(:,2), :);

% Estimate geometric transformation
tforms(2) = estimateGeometricTransform2D(matchedPoints2, matchedPoints1, ...
    'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials);

% Compose transformations
tforms(2).T = tforms(2).T * tforms(1).T;

% Output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numel(tforms)+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine final panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', S4_im1);

% Initialize blender
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);

% Warp 
images = {S4_im1, S4_im2};
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display & save
figure;
imshow(panorama);
imwrite(panorama,'S4-panorama.png');


%% PART 5

%% S3-Large Panorama (4 images)
rng(0);
confidence = 99;
num_trials = 1000;

% Load and resize
S3_im1 = imresize(im2double(imread('S3-im1.png')), [750 480]);
S3_im2 = imresize(im2double(imread('S3-im2.png')), [750 480]);
S3_im3 = imresize(im2double(imread('S3-im3.png')), [750 480]);
S3_im4 = imresize(im2double(imread('S3-im4.png')), [750 480]);

S3_gray1 = im2gray(S3_im1);
S3_gray2 = im2gray(S3_im2);
S3_gray3 = im2gray(S3_im3);
S3_gray4 = im2gray(S3_im4);

images = {S3_im1, S3_im2, S3_im3, S3_im4};
grays  = {S3_gray1, S3_gray2, S3_gray3, S3_gray4};

numImages = numel(images);
imageSize = zeros(numImages,2);
for i = 1:numImages
    imageSize(i,:) = size(grays{i});
end

% Detect FAST corners (use your custom detector)
[corners1, cornersR1] = my_fastR_detector(resized_im6, T);
[corners2, cornersR2] = my_fastR_detector(resized_im7, T);
[corners3, cornersR3] = my_fastR_detector(resized_im8, T);
[corners4, cornersR4] = my_fastR_detector(resized_im9, T);

pointsCell = {
    cornerPoints(cornersR1);
    cornerPoints(cornersR2);
    cornerPoints(cornersR3);
    cornerPoints(cornersR4);
};

featuresCell = cell(numImages,1);
for i = 1:numImages
    [featuresCell{i}, pointsCell{i}] = extractFeatures(grays{i}, pointsCell{i});
end

% Initialize transformations
tforms(numImages) = projective2d(eye(3));

for n = 2:numImages
    indexPairs = matchFeatures(featuresCell{n}, featuresCell{n-1}, ...
        'Unique', true, 'MaxRatio', 0.9, 'MatchThreshold', 80);

    matchedPointsCurrent = pointsCell{n}(indexPairs(:,1), :);  
    matchedPointsPrev    = pointsCell{n-1}(indexPairs(:,2), :);

    if size(indexPairs,1) >= 4
        tforms(n) = estimateGeometricTransform2D(matchedPointsCurrent, matchedPointsPrev, ...
            'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials, 'MaxDistance', 3);
        tforms(n).T = tforms(n-1).T * tforms(n).T;
    else
        warning('Not enough matches between image %d and %d', n-1, n);
        tforms(n) = tforms(n-1);
    end
end

% Compute output limits for each transform
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama on middle image
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numImages+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', images{1});
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');

% Warp and blend all images
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display and save
figure; imshow(panorama);
imwrite(panorama, 'S1-largepanorama.png');


%% S4-Large Panorama (4 images)

% Load and resize
S4_im1 = imresize(im2double(imread('S4-im1.png')), [750 480]);
S4_im2 = imresize(im2double(imread('S4-im2.png')), [750 480]);
S4_im3 = imresize(im2double(imread('S4-im3.png')), [750 480]);
S4_im4 = imresize(im2double(imread('S4-im4.png')), [750 480]);

S4_gray1 = im2gray(S4_im1);
S4_gray2 = im2gray(S4_im2);
S4_gray3 = im2gray(S4_im3);
S4_gray4 = im2gray(S4_im4);

images = {S4_im1, S4_im2, S4_im3, S4_im4};
grays  = {S4_gray1, S4_gray2, S4_gray3, S4_gray4};

numImages = numel(images);
imageSize = zeros(numImages,2);
for i = 1:numImages
    imageSize(i,:) = size(grays{i});
end

% Detect FAST corners (use your custom detector)
[corners1, cornersR1] = my_fastR_detector(resized_im10, T);
[corners2, cornersR2] = my_fastR_detector(resized_im11, T);
[corners3, cornersR3] = my_fastR_detector(resized_im12, T);
[corners4, cornersR4] = my_fastR_detector(resized_im13, T);

pointsCell = {
    cornerPoints(cornersR1);
    cornerPoints(cornersR2);
    cornerPoints(cornersR3);
    cornerPoints(cornersR4);
};

featuresCell = cell(numImages,1);
for i = 1:numImages
    [featuresCell{i}, pointsCell{i}] = extractFeatures(grays{i}, pointsCell{i});
end

% Initialize transformations
tforms(numImages) = projective2d(eye(3));


for n = 2:numImages
    indexPairs = matchFeatures(featuresCell{n}, featuresCell{n-1}, ...
        'Unique', true, 'MaxRatio', 0.9, 'MatchThreshold', 80);

    matchedPointsCurrent = pointsCell{n}(indexPairs(:,1), :);  
    matchedPointsPrev    = pointsCell{n-1}(indexPairs(:,2), :);

    if size(indexPairs,1) >= 4
        tforms(n) = estimateGeometricTransform2D(matchedPointsCurrent, matchedPointsPrev, ...
            'projective', 'Confidence', confidence, 'MaxNumTrials', num_trials, 'MaxDistance', 3);
        tforms(n).T = tforms(n-1).T * tforms(n).T;
    else
        warning('Not enough matches between image %d and %d', n-1, n);
        tforms(n) = tforms(n-1);
    end
end

% Compute output limits for each transform
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Center panorama on middle image
avgXLim = mean(xlim, 2);
[~, idx] = sort(avgXLim);
centerIdx = floor((numImages+1)/2);
centerImageIdx = idx(centerIdx);

Tinv = invert(tforms(centerImageIdx));
for i = 1:numImages
    tforms(i).T = tforms(i).T * Tinv.T;
end

% Recalculate output limits
for i = 1:numImages
    [xlim(i,:), ylim(i,:)] = outputLimits(tforms(i), ...
        [1 imageSize(i,2)], [1 imageSize(i,1)]);
end

% Determine panorama size
xMin = min([1; xlim(:)]);
xMax = max([imageSize(:,2); xlim(:)]);
yMin = min([1; ylim(:)]);
yMax = max([imageSize(:,1); ylim(:)]);
width  = round(xMax - xMin);
height = round(yMax - yMin);

% Initialize panorama
panorama = zeros([height width 3], 'like', images{1});
panoramaView = imref2d([height width], [xMin xMax], [yMin yMax]);
blender = vision.AlphaBlender('Operation', 'Binary mask', 'MaskSource', 'Input port');

% Warp and blend all images
for i = 1:numImages
    I = images{i};
    warpedImage = imwarp(I, tforms(i), 'OutputView', panoramaView);
    mask = imwarp(true(size(I,1), size(I,2)), tforms(i), 'OutputView', panoramaView);
    panorama = step(blender, panorama, warpedImage, mask);
end

% Display and save
figure; imshow(panorama);
imwrite(panorama, 'S2-largepanorama.png');

