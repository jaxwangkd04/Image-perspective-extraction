function Extrted = jx_perspExtrFrmRemoteIm(extramode,pRemoteIm,ground,tgtPtinRemote,imHei,imWid)
ground = ground';
[coordNum,~] = size(ground(:,1));
Extrted = zeros(imHei,imWid);
[rH,rW,~] = size(pRemoteIm);
if extramode == 1
    for kk=1:1:coordNum
        iCol  = int32( ground(kk,3)+tgtPtinRemote(1) );
        iRow  = int32(-ground(kk,1)+tgtPtinRemote(2) );
        if (iRow>0) && (iRow<rH) && (iCol>0) && (iCol<rW)
            [extrPixel] = pRemoteIm(iRow,iCol);
            ii=        idivide( kk-1, int32(imWid),'floor' )   + 1;   
            jj= int32(     mod( kk-1, int32(imWid)         ) ) + 1;    
            Extrted(ii,jj) = extrPixel;
        end
    end
end
