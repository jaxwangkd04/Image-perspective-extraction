clc
close all
clear all

sourceRemoteImg = imread('changsha.png');
flytemp = importdata("1.txt");
camparam  = [640,512,25,20];

flyAtt(1) = flytemp(1);  
flyAtt(2) = flytemp(2);  
flyAtt(3) = flytemp(3);
flyAtt(4) = flytemp(6); 
flyAtt(5) = flytemp(4); 
flyAtt(6) = flytemp(5); 


ExpReso =  flyAtt(2) *  tand( camparam(3)/2 ) / ( camparam(1)/2 );
extramode  = 1;
sourceImgResolution = 1;
[RemHei,RemWid,BYTES] = size(sourceRemoteImg);
RemWid = int32(RemWid*sourceImgResolution);
RemHei = int32(RemHei*sourceImgResolution);
sourceRemoteImg = imresize(sourceRemoteImg,[RemHei,RemWid]);
tgtPtinRemote = [RemWid/2,RemHei/2];
imExtrted = jx_0_perspImExtrct(sourceRemoteImg, tgtPtinRemote, flyAtt, camparam, extramode );
imExtrted = uint8(imExtrted);
figure(2010),imshow(imExtrted),title("Extracted Image");
imwrite(imExtrted, 'extractedimage.bmp');