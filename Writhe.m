function w = writhe(a) % Finds the writhe of the shared crossings witch is the linking number.
l=size(a);
w=0;
for i = 1:l(1)
    cw=a(i,4)-a(i,2);
    if abs(cw) > 1
        cw=cw*-(1/abs(cw));
    end
    w=w+cw;
end
if l(1)==0
    w=0;
    return
end
if size(intersect(a(1,:),a(2,:)),2) > 1 && l(1) == 2 % If the intersections are from a component that has 2 and only 2 crossings with any other component the above will be wrong. The below manually calculates the direction of the crossing from the other. 
    shared=intersect(a(1,:),a(2,:));% Finds what values are shared between the crossings.
    test = [0,0];
    for i = 1:size(shared,2)
        for j = 1:2
            if a(j,1) == shared(i)% Below finds the pairs of the same number in each crossing and connects them hence finding the direction of the crossing.
                found = find(a(3-j,:) == shared(1,i));
                if found == 4
                    test(3-j) = 1;
                end
                if found == 2
                    test(3-j) = -1;
                end
            end
            if a(j,3) == shared(i)
                found = find(a(3-j,:) == shared(1,i));
                if found == 4
                    test(3-j) = -1;
                end
                if found == 2
                    test(3-j) = 1;
                end

            end
        end
    end
    w=sum(test);

end
end

a=[1,4,2,5;3,6,4,1;5,2,6,3];
b=[3,1,4,6;1,5,2,4;5,3,6,2];
writhe(a)
writhe(b)
