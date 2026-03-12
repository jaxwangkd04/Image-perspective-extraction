%% %%%%%%%%%%%%%%%%%%%%%%
%% Created by Jax @ 20250708
%% 
%% %%%%%%%%%%%%%%%%%%%%%%
function [Extrted] = jx_0_perspImExtrct(pImRemote,tgtPtinRemote, flyAtt, camparam,extramode  )

eW = camparam(1);
eH = camparam(2);
[rHei,rWid,rbyte]=size(pImRemote);
CamImPtsArr = zeros(eH*eW,2);
ptArrNum = 1;
for ii=1:1:eH
    for jj=1:1:eW
        CamImPtsArr(ptArrNum,1) = jj;
        CamImPtsArr(ptArrNum,2) = ii;
        ptArrNum = ptArrNum+1;
    end
end
groundPosXYZ = jx_perspImPt2Down( camparam,  flyAtt,  CamImPtsArr );
ebyte = rbyte;
Extrted = jx_perspExtrFrmRemoteIm(extramode,pImRemote, groundPosXYZ,tgtPtinRemote,eH,eW);

