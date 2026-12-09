function l = linkingnumber(a)
s=size(a);
pairs=[];
loops=[];
k=1;
for i = 1:s(1) % Splits the crossings into pairs of connected points.
    pairs(i*2-1,1)=a(i,1);
    pairs(i*2-1,2)=a(i,3);
    pairs(i*2,1)=a(i,2);
    pairs(i*2,2)=a(i,4);
end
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
    if k > 1 % Sets the next value in loops to continue the string of connected values it is building.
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
if size(loops,1) == 2 % Checks if the input has only 2 components
    disp('Input has 2 components')
    l = links(loops,a);
else % If the input is 3 or more components it creates every pairing of components and finds the linking number between each pair
    len = size(loops,1)-1;
     fprintf('Input has %d components\n', len+1)
    tot=sum(len:-1:1);
    matrix=zeros(2,length(loops(1,:)),tot);
    current = 1;
    l = 0;
    empty = 1;
    disp('The linking number between:')
    for j = current : len
        for i = current+1:len+1

            matrix(1,:,empty) = loops(j,:);
            matrix(2,:,empty) = loops(i,:);
            empty = empty + 1;
            fprintf('Component %d and %d is %d\n', i, j, links(matrix(:,:,empty-1),a))
            l = l + links(matrix(:,:,empty-1),a);
        end
        current = current +1;
    end
    fprintf('The total linking number is %d\n',l)
    
end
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




function ln = links(loops, crossings) % Finds the linking number betwene two stings.
test = 0;
delete = zeros(size(crossings,1),1);
for g = 1:2
    for i = 1:size(crossings,1) % Sorts through the crossings and checks if each string it has formed is present in each crossing.
        for j = 1:4
            for p = 1:length(unique(loops(g,:)))
                if loops(g,p) == crossings(i,j)
                    test = 1;
                    break
                end
            end
        end
        if test == 0
            delete(i) = 1;  % Earmarks the crossing for deletion if a string is not present in the crossing.
        end
        test = 0;
    end
end
for i = size(crossings,1):-1:1 % Deletes the crossings that only involve one string.
    if delete(i)==1
        crossings(i,:) = [];
    end
end
ln = writhe(crossings)/2;
end



a = [3,1,4,2;2,6,1,3;5,5,6,4]; %Two strings with 3 crossings and 2 shared.
b = [8,7,9,8;14,7,15,6;13,9,14,10;10,16,11,13;5,16,6,15;4,2,5,1;2,12,3,11;3,1,4,12]; % Two strings with 8 crossings and 4 shared
c = [3,1,4,6;1,5,2,4;5,3,6,2]; % A trefoil, a single string.
d = [3,8,4,7;7,4,8,5;1,5,2,6;6,2,3,1]; % A chain with 3 rings.
linkingnumber(a)
linkingnumber(b)
linkingnumber(c)
linkingnumber(d)
