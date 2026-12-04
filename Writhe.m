function w = writhe(a)
l=size(a);
w=0;
for i = 1:l(1)
    cw=a(i,4)-a(i,2);
    if abs(cw) > 1
        cw=cw*-(1/abs(cw));
    end
    w=w+cw;
end

end

a=[1,4,2,5;3,6,4,1;5,2,6,3];
b=[3,1,4,6;1,5,2,4;5,3,6,2];
writhe(a)
writhe(b)