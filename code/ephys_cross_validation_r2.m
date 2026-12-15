function [r2_state, r2_full] = ephys_cross_validation_r2(y, x1, x2, k)
%function [r2_state, r2_full] = ephys_cross_validation_r2(y, x1, x2, k)
% EPHYS_CROSS_VALIDATION.m computes contiguous-block k-fold cross validation for two models and returns pooled out-of-sample R2

% Author: Chris J. Dallmann
% Affiliation: University of Wuerzburg
% Last revision: 27-November-2026

% ------------- BEGIN CODE ------------- 

n = numel(y);
edges = round(linspace(0, n, k+1));
X1 = [ones(n,1) x1];
X2 = [ones(n,1) x1 x2];
ss_res1 = 0; ss_res2 = 0; ss_tot = 0;
for f = 1:k
    test  = false(n,1);
    test(edges(f)+1:edges(f+1)) = true;
    train = ~test;
    b1 = X1(train,:) \ y(train);
    b2 = X2(train,:) \ y(train);
    ss_res1 = ss_res1 + sum((y(test) - X1(test,:)*b1).^2);
    ss_res2 = ss_res2 + sum((y(test) - X2(test,:)*b2).^2);
    ss_tot  = ss_tot  + sum((y(test) - mean(y(train))).^2);
end
r2_state = 1 - ss_res1/ss_tot;
r2_full  = 1 - ss_res2/ss_tot;
end