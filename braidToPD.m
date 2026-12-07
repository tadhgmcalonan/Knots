clear;
clc;

%% INPUT

word = [1 -2 1 -2];    % Braid word (right-handed trefoil)
n = 3;             % Number of strands

%% CONVERT BRAID TO PD CODE

word = word(:).';

if any(word == 0) || any(abs(word) >= n) || ...
        any(word ~= fix(word))
    error('Invalid braid generator.');
end

m = length(word);

initial = 1:n;
current = initial;

nextLabel = n;
raw = zeros(m,4);

for k = 1:m

    i = abs(word(k));

    L = current(i);
    R = current(i+1);

    outLeft = nextLabel + 1;
    outRight = nextLabel + 2;

    nextLabel = nextLabel + 2;

    if word(k) > 0
        raw(k,:) = [R, L, outLeft, outRight];
    else
        raw(k,:) = [L, outLeft, outRight, R];
    end

    current(i) = outLeft;
    current(i+1) = outRight;

end

%% CLOSE BRAID

parent = 1:nextLabel;

for k = 1:n

    a = findRoot(parent,current(k));
    b = findRoot(parent,initial(k));

    if a ~= b
        parent(a) = b;
    end

end

%% RELABEL ARCS

roots = zeros(1,nextLabel);

for k = 1:nextLabel
    roots(k) = findRoot(parent,k);
end

[~,~,labels] = unique(roots);

PD = labels(raw);

%% DISPLAY RESULTS

fprintf('Braid word: ');
fprintf('%d ',word);
fprintf('\n\nPD code:\n');

for k = 1:size(PD,1)
    fprintf('X[%d,%d,%d,%d]\n',PD(k,:));
end

disp('PD matrix:');
disp(PD);

%% HELPER FUNCTION

function r = findRoot(parent,x)

    while parent(x) ~= x
        x = parent(x);
    end

    r = x;

end