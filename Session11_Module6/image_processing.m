img = imread('test.png');
figure; imshow(img); title('Original');
R = img(:,:,1); G = img(:,:,2); B = img(:,:,3);
figure;
subplot(1,3,1); imshow(R); title('Red band');
subplot(1,3,2); imshow(G); title('Green band');
subplot(1,3,3); imshow(B); title('Blue band');
% Contrast enhancement
imgEnh = imadjust(img, stretchlim(img));
figure; imshow(imgEnh); title('Contrast enhanced');
% Simple feature extraction: highlight where green dominates (a vegetation proxy)
veg = (G > R) & (G > B);
figure; imshow(veg); title('Green-dominant pixels (vegetation proxy)');