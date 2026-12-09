function J = JohnesPol(a)
syms A t;
n=size(a,1);
poly = sym(ones(1,2^n));
smoothings = zeros(n*2,2,2^n);
for i = 1:n % Calculated the polynomial for the direction of the split crossing. This goes directly to the final values for later summation.
    sections = 2^i;
    length = 2^(n-i);
    for j = 1:sections
        for k = 1:length
            if mod(j,2) == 1
                poly(1,((j-1)*length)+k) = poly(1,((j-1)*length)+k)*A^(-1);
                smoothings(((i-1)*2+1),:,((j-1)*length)+k) = [a(i,1),a(i,2)];% The smoothings calculates the various smoothings for the Johnes Polynomial and creates 8 matrices for the smoothings for each final shape.
                smoothings(((i-1)*2+2),:,((j-1)*length)+k) = [a(i,4),a(i,3)];
            else
                poly(1,((j-1)*length)+k) = poly(1,((j-1)*length)+k,1)*A^(1);
                smoothings(((i-1)*2+1),:,((j-1)*length)+k) = [a(i,1),a(i,4)];
                smoothings(((i-1)*2+2),:,((j-1)*length)+k) = [a(i,2),a(i,3)];
        end
    end
    end
end
knots=zeros(1,2^n);
for h = 1:2^n % Finds the number of components in each smoothed diagram of the knot.
    knots(h) = Loops(smoothings(:,:,h));
end
for p = 1:2^n
    poly(p)=poly(p)*(-A^2-A^-2)^(knots(p)-1);
end
B = expand(sum(poly)); % Turning the Bracket polynomial into the Johnes polynomial
B = collect(B,A);
w = writhe(a);
F = ((-A^3)^(-w));
J = B*F;
J = collect(subs(J,A,t^(-1/4)));

end




function l = Loops(pairs) % Finds the number of unknots in the finished smoothed diagram from the smoothings calculated earlier.
k=1;
loops=[pairs(1,:)];
n=pairs(1,1);
pairs(1,:)=[];
while length(pairs)~=0 % Connects the pairs by finding the numbers they share with each other and hence start building a connected string.
    len=size(pairs);
    for i=1:len(1) % Finds where in the list of pairs the current string connects to.
        for j = 1:2
            if pairs(i,j)==n
                found=[i,j];
            end
        end
    end
    n=pairs(found(1),2/found(2));
    pairs(found(1),:)=[];
    if k > 1 && loops(k,end) == 0% Sets the next value in loops to continue the string of connected values it is building.
        loops(k,length(unique(loops(k,:))))=n;
    else
        loops(k,end+1)=n;
    end
    if (k == 1 && (loops(k,end) == loops(k,1) || loops(k,end) == loops(k,2))) || (k ~= 1 && (loops(k,length(unique(loops(k,:)))) == loops(k,1) || loops(k,length(unique(loops(k,:)))) == loops(k,2))) || ((k ~= 1 && loops(k,end) ~= 0) && (loops(k,end) == loops(k,1) || loops(k,end) == loops(k,2)))% Checks if the string has completed by checking if a number has been repeated.
        k=k+1; % Starts a new string.
        if len(1)==1
            break
        end
        n=pairs(1,1);
        loops(k,[1,2])=pairs(1,:); % Setup of the new string to be followed.
        pairs(1,:)=[];
    end
end
l=size(loops,1);
end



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



a = [5,2,6,3;3,6,4,1;1,4,2,5]; % A right handed trefoil
b = [7,1,8,14;1,7,2,6;13,9,14,8;9,3,10,2;3,13,4,12;11,5,12,4;5,11,6,10]; % A 7 crossing knot, 7_4 in the Knot Atlas.
JohnesPol(a)
JohnesPol(b)