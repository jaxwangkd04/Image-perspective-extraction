%% %%%%%%%%%%%%%%%%%%%%%%
%% Created by Jax @ 20250708
%% 
%% %%%%%%%%%%%%%%%%%%%%%%
function groundPos = jx_perspImPt2Down( camparam,  flyAtt,  CamImPtsArr )
pix_u = 1;
foc_u = (camparam(1)/2) / tand( camparam(3)/2 );
%% 1
[rotMat, invrotMat] = jx_rotMatrix(flyAtt );

widHalf = camparam(1) / 2;
heiHalf = camparam(2) / 2;

CamImPtsArr = double(CamImPtsArr);
[ptArrNum,~] = size(CamImPtsArr(:,1));
cord = zeros(ptArrNum,2);

Col_Ax =  CamImPtsArr(:,1) - widHalf ;
Row_Ax = -CamImPtsArr(:,2) + heiHalf ;
imVector = [ones(size(Col_Ax)), Row_Ax /(foc_u/pix_u), Col_Ax /(foc_u/pix_u) ];

imVector_T    = imVector';
impixWorldOri = invrotMat * imVector_T;
k_times = -flyAtt(2) ./ impixWorldOri(2,:);
un_Normalized = imVector_T .* k_times;
impixWorldReal = invrotMat * un_Normalized;
groundPos = impixWorldReal + repmat( flyAtt(1:3)', [1,size(impixWorldReal,2)]) ;

end