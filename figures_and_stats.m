%% FIGURES_AND_STATS
% Draws reported figures
% Reach angle is in degrees, positive = opposing the perturbation. Bars and
% markers are means across participants; grey dots and lines are individual
% participants. Every error bar and shaded band is SE.
% Fig S6 instead shows the bootstrap mean with the 2.5-97.5 percentile interval.

clear; close all;clc
C.exp1 = [217 133 130]/255; C.int = [222 182 135]/255; C.ext = [140 177 219]/255;
C.ctrl = [.70 .70 .70];     C.dot = [.70 .70 .70];     C.pre = [125 126 184]/255;
C.delay = [0 170 233]/255;  C.clamp = [217 45 138]/255;
C.longD = [45 56 140]/255;  C.shortD = [82 168 220]/255;
C.longC = [128 35 48]/255;  C.shortC = [218 62 123]/255;
C.s1d = [90 179 121; 56 116 182; 240 179 87]/255;
C.s6 = [231 179 178; 140 177 219; 222 182 135; 231 179 178; 231 179 178]/255;
deg = 'Hand (\circ)';

%% Fig 2
E1 = load('data_Exp1.mat'); S1 = load('data_ExpS1.mat'); E2 = load('data_Exp2.mat');

figure('Name', 'Fig 2', 'Color', 'w');
x0 = E1.firstTrial - 1;
subplot(2, 2, 1); hold on
plot(x0 + (1:numel(E1.rotation)), E1.rotation, 'Color', [.78 .78 .92], 'LineWidth', 2)
trace(S1.hand, C.ctrl, x0); trace(E1.hand, C.exp1, x0)
axes_([120 410], [-10 80], 150:50:400, 0:35:70, 'Trial', deg, 'Fig 2A')
subplot(2, 2, 2)
bars({E1.aftereffect, S1.aftereffect}, [C.exp1; C.ctrl], ...
    sty({'P1','P2','P3'}, [-20 60], -20:20:60, 'Aftereffect block', deg, 'Fig 2B'))
subplot(2, 2, 3); hold on
plot(x0 + (1:numel(E1.rotation)), E1.rotation, 'Color', [.78 .78 .92], 'LineWidth', 2)
trace(E2.handInt, C.int, x0); trace(E1.hand, C.exp1, x0); trace(E2.handExt, C.ext, x0)
axes_([120 410], [-10 80], 150:50:400, 0:35:70, 'Trial', deg, 'Fig 2D')
subplot(2, 2, 4)
bars({E2.aftereffectInt, E1.aftereffect, E2.aftereffectExt}, [C.int; C.exp1; C.ext], ...
    sty({'P1','P2','P3'}, [-20 60], -20:20:60, 'Aftereffect block', deg, 'Fig 2E'))

% Demonstration blocks (Fig 2A inset): after each abrupt +/-70 deg block the
% participants were told to stop aiming. 
fprintf('\nFig 2A demonstration blocks\n')
P = []; L = {};
for j = 1:2
    P(end+1) = within(E1.aftereffectDemo(:, j), zeros(size(E1.aftereffectDemo, 1), 1), ...
        sprintf('Exp 1 demo probe %d vs 0', j));
    L{end+1} = sprintf('demo probe %d vs 0', j);
end
fdr(P, L, 'Fig 2A demo probes vs 0')

% Gradual-rotation probes against the manipulation-check probes. Each probe
% block of the gradual phase is compared with each of the two demonstration
% probe blocks. 
fprintf('\nFig 2B vs manipulation check\n')
P = []; L = {};
for j = 1:3
    for k = 1:2
        P(end+1) = within(E1.aftereffect(:, j), E1.aftereffectDemo(:, k), ...
            sprintf('P%d vs demo probe %d', j, k));
        L{end+1} = sprintf('P%d vs demo probe %d', j, k);
    end
end
fdr(P, L, 'Fig 2B vs manipulation check')

report('Fig 2B', {'Exp 1', 'Exp S1 control'}, {E1.aftereffect, S1.aftereffect})
fdr(between(E1.aftereffect, S1.aftereffect, 'Exp 1 vs control'), ...
    {'Exp 1 vs control'}, 'Fig 2B Exp 1 vs control')
report('Fig 2E', {'internal prime', 'Exp 1', 'external prime'}, ...
    {E2.aftereffectInt, E1.aftereffect, E2.aftereffectExt})
P = []; L = {};
P(end+1) = between(E2.aftereffectInt, E1.aftereffect, 'internal vs Exp 1');   L{end+1} = 'internal vs Exp 1';
P(end+1) = between(E2.aftereffectExt, E1.aftereffect, 'external vs Exp 1');   L{end+1} = 'external vs Exp 1';
P(end+1) = between(E2.aftereffectInt, E2.aftereffectExt, 'internal vs external'); L{end+1} = 'internal vs external';
fdr(P, L, 'Fig 2E between-group comparisons')

%% Fig 3
E3 = load('data_Exp3.mat');
cycD = E3.cycleDelayed; cycC = E3.cycleClamp;

% Each cycle is 6 trials: baseline is cycles 1-15 and the two rotation blocks
% are cycles 15-45 and 70-100.
ROT1 = 15; ROT2 = 70;                       % start of each rotation block
REL  = 69:105;                              % relearning window
ALIGN = ROT1 - find(REL == ROT2);           % overlays relearning on learning

figure('Name', 'Fig 3', 'Color', 'w');
subplot(2, 2, 1); hold on
trace(cycD(1:50, :), [.80 .16 .22]); trace(cycD(REL, :), [.97 .60 .60], ALIGN)
axes_([0 55], [-5 20], 0:10:50, 0:10:20, 'Cycle', deg, 'Fig 3D')
subplot(2, 2, 2); hold on
trace(cycC(1:50, :), [.16 .18 .55]); trace(cycC(REL, :), [.35 .60 .90], ALIGN)
axes_([0 55], [-5 25], 0:10:50, 0:10:20, 'Cycle', deg, 'Fig 3E')

% Aftereffect vs late learning
hD = E3.handDelayed;
fprintf('\nFig 3D\n')
P = [within(hD(271, :)', mean(hD(266:270, :), 1, 'omitnan')', 'learning: 1st no-fb vs last 5'), ...
     within(hD(601, :)', mean(hD(596:600, :), 1, 'omitnan')', 'relearning: 1st no-fb vs last 5')];
fdr(P, {'learning', 'relearning'}, 'Fig 3D aftereffect vs late learning')

% Savings: feedback type x block. 
ROT_A = 16:45; ROT_B = 71:100;              % the two rotation blocks
cycCb = cycC - mean(cycC(1:10, :), 1, 'omitnan');
fprintf('\nFig 3F\n')
savings(blockmean(cycD, ROT_A, ROT_B), blockmean(cycCb, ROT_A, ROT_B), ...
    'feedback type x block')

%% Fig 4
E4 = load('data_Exp4.mat');

figure('Name', 'Fig 4', 'Color', 'w');
subplot(2, 3, 1); hold on; segments(E4.handDelayed, E4.breaks, C.delay)
axes_([0 145], [-8 34], 20:60:140, 0:10:30, 'Trial', deg, 'Fig 4A')
subplot(2, 3, 2)
markers({E4.preDelayed, E4.post1Delayed, E4.post2Delayed}, C, ...
    sty({'1','2','3'}, [0 22], 0:5:20, 'Break #', deg, 'Fig 4B'))
subplot(2, 3, 4); hold on; segments(E4.handClamp, E4.breaks, C.clamp)
axes_([0 145], [-8 34], 20:60:140, 0:10:30, 'Trial', deg, 'Fig 4C')
subplot(2, 3, 5)
markers({E4.preClamp, E4.post1Clamp, E4.post2Clamp}, C, ...
    sty({'1','2','3'}, [0 22], 0:5:20, 'Break #', deg, 'Fig 4D'))
s = sty({'1','2','3'}, [0 12], 0:5:10, 'Break #', 'Drop (\circ)', 'Fig 4E'); s.dots = false;
subplot(2, 3, 3); bars({E4.dropDelayed, E4.dropClamp}, [C.delay; C.clamp], s)

report('Fig 4B', {'pre-break', 'post-break 1', 'post-break 2'}, {E4.preDelayed, E4.post1Delayed, E4.post2Delayed})
report('Fig 4D', {'pre-break', 'post-break 1', 'post-break 2'}, {E4.preClamp, E4.post1Clamp, E4.post2Clamp})
report('Fig 4E', {'delayed', 'clamp'}, {E4.dropDelayed, E4.dropClamp})
mixed(E4.dropDelayed, E4.dropClamp, 'delayed vs clamp');
% Separate linear break trends; same random-intercept/slope structure as above.
P = []; L = {};
P(end+1) = break_trend(E4.dropDelayed, 'delayed'); L{end+1} = 'delayed break trend';
P(end+1) = break_trend(E4.dropClamp, 'clamp');     L{end+1} = 'clamp break trend';
fdr(P, L, 'Fig 4E break trends')

% Aftereffect (trials 131-135) vs late training (the last five rotated
% trials, 116-120).
LATE_4 = 116:120; AFTER_4 = 131:135;
fprintf('\nFig 4A\n')
fdr(within(mean(E4.handDelayed(AFTER_4, :), 1, 'omitnan')', ...
           mean(E4.handDelayed(LATE_4, :), 1, 'omitnan')', 'aftereffect vs late training'), ...
    {'aftereffect vs late training'}, 'Fig 4A aftereffect vs late training')

%% Fig S1
S2 = load('data_ExpS2.mat');

figure('Name', 'Fig S1', 'Color', 'w', 'Position', [100 300 380 420]);
panelS1D(S2.generalise, C.s1d)

report('Fig S1D', {'Exp S2'}, {S2.generalise})
P = []; L = {};
P(end+1) = within(S2.generalise(:, 2), S2.generalise(:, 1), 'training vs generalisation (away)');
L{end+1} = 'training vs gen (away)';
P(end+1) = within(S2.generalise(:, 2), S2.generalise(:, 3), 'training vs generalisation (toward)');
L{end+1} = 'training vs gen (toward)';
fdr(P, L, 'Fig S1D generalisation')

%% Fig S2
g3 = {'internal prime', 'Exp 1', 'external prime'}; c3 = [C.int; C.exp1; C.ext];
err = {E2.trainErrorInt, E1.trainError, E2.trainErrorExt};
hit = {E2.hitRateInt,    E1.hitRate,    E2.hitRateExt};

figure('Name', 'Fig S2', 'Color', 'w');
subplot(2, 2, 1)
bars(err, c3, sty({'1','2','3'}, [-10 10], -10:5:10, 'Training block', 'Training error \circ', 'Fig S2A'))
subplot(2, 2, 2)
bars(hit, c3, sty({'1','2','3'}, [0 90], 0:40:80, 'Training block', 'hit %', 'Fig S2B'))

% Fig 2E reports all 18 internal-prime participants; Fig S2 reports 16. The
% two are excluded by a pooled 2.5-SD outlier rule on mean training error.
for E = {E2.aftereffectInt, E2.trainErrorInt, 'internal prime'; E1.aftereffect, E1.trainError, 'Exp 1'; ...
         E2.aftereffectExt, E2.trainErrorExt, 'external prime'}'
    q = find(any(~isnan(E{1}), 2) & all(isnan(E{2}), 2))';
    if ~isempty(q)
        fprintf('   excluded from Fig S2, %s: participant(s) %s (pooled 2.5-SD rule on mean training error)\n', E{3}, mat2str(q));
    end
end
report('Fig S2A', g3, err); rmanova(err, 'training error')
report('Fig S2B', g3, hit); rmanova(hit, 'hit rate')

%% Fig S5
S3 = load('data_ExpS3.mat');

figure('Name', 'Fig S5', 'Color', 'w', 'Position', [140 300 700 340]);
s = sty({'1','2','3'}, [0 20], 0:5:20, 'Break #', 'Drop (\circ)', 'Fig S5B'); s.dots = false;
subplot(1, 2, 1); bars({S3.dropDelayed, E4.dropDelayed}, [C.longD; C.shortD], s)
s.ti = 'Fig S5D';
subplot(1, 2, 2); bars({S3.dropClamp, E4.dropClamp}, [C.longC; C.shortC], s)

report('Fig S5B', {'long baseline', 'short baseline'}, {S3.dropDelayed, E4.dropDelayed})
% Baseline-length main effects come from a model with a linear break
% predictor and are averaged equally over the three breaks.
P = []; L = {};
P(end+1) = mixed(S3.dropDelayed, E4.dropDelayed, 'delayed: long vs short', true);
L{end+1} = 'delayed long vs short';
report('Fig S5D', {'long baseline', 'short baseline'}, {S3.dropClamp, E4.dropClamp})
P(end+1) = mixed(S3.dropClamp, E4.dropClamp, 'clamp: long vs short', true);
L{end+1} = 'clamp long vs short';
fdr(P, L, 'Fig S5 baseline-length effects')

%% Fig S6
boots = {E1.decayRate, E2.decayRateExt, E2.decayRateInt, E3.decayRate, E4.decayRate};
names = {'E1', 'E2(E)', 'E2(I)', 'E3', 'E4'};

figure('Name', 'Fig S6', 'Color', 'w');
violins(boots, names, C.s6)

fprintf('\nFig S6  bootstrap mean [95%% interval], %d iterations\n', numel(E1.decayRate));
for k = 1:numel(boots)
    v = boots{k}(~isnan(boots{k})); ci = prctile(v, [2.5 97.5]);
    fprintf('   %-7s %7.4f  [%7.4f %7.4f]\n', names{k}, mean(v), ci(1), ci(2));
end

%% -------------------------------------------------------------- reporting

function se = standard_error(x, dim)
% Standard error across independent participants along the specified dimension.
n = sum(~isnan(x), dim);
se = std(x, 0, dim, 'omitnan') ./ sqrt(n);
se(n < 2) = NaN;
end

function report(name, labels, M)
% One line per plotted series: the mean, error bar and n behind each bar.
fprintf('\n%s\n', name);
for a = 1:numel(M)
    str = ''; nn = [];
    for b = 1:size(M{a}, 2)
        x = M{a}(~isnan(M{a}(:, b)), b);
        str = [str sprintf('%7.2f +/- %-5.2f', mean(x), standard_error(x, 1))]; 
        nn(end+1) = numel(x); 
    end
    fprintf('   %-16s %s n = %s\n', labels{a}, str, strjoin(string(nn), '/'));
end
end

function p = between(A, B, label)
% Two-sample t-test on each participant's mean over the panel's levels.
x = mean(A, 2, 'omitnan'); y = mean(B, 2, 'omitnan');
x = x(~isnan(x)); y = y(~isnan(y)); n1 = numel(x); n2 = numel(y);
[~, p, ci, st] = ttest2(x, y);
sp = sqrt(((n1-1)*var(x) + (n2-1)*var(y))/(n1+n2-2)); d = (mean(x)-mean(y))/sp;
fprintf('   stat %-28s %+6.2f [%5.2f %5.2f]  t(%d) = %5.2f, g = %.2f\n', ...
    label, mean(x)-mean(y), ci(1), ci(2), st.df, st.tstat, d*(1 - 3/(4*(n1+n2)-9)));
end

function p = within(x, y, label)
ok = ~isnan(x) & ~isnan(y); x = x(ok); y = y(ok);
[~, p, ci, st] = ttest(x, y);
fprintf('   stat %-28s %+6.2f [%5.2f %5.2f]  t(%d) = %5.2f, dz = %.2f\n', ...
    label, mean(x-y), ci(1), ci(2), st.df, st.tstat, st.tstat/sqrt(numel(x)));
end

function q = bh_fdr(p)
% Benjamini-Hochberg adjusted p-values (q-values), returned in the input order.
% Step-up over the m ordered p-values, then enforced monotone non-decreasing.
p = p(:); m = numel(p);
[ps, i] = sort(p);
q = ps .* m ./ (1:m)';
q = flipud(cummin(flipud(q)));          % monotone in the sorted order
q = min(q, 1);
out = nan(m, 1); out(i) = q; q = reshape(out, size(p));
end

function fdr(p, labels, family)
% Benjamini-Hochberg across one family of tests, i.e. one reported claim.
q = bh_fdr(p);
fprintf('   Benjamini-Hochberg adjusted, %d test(s) in family "%s"\n', numel(p), family);
for k = 1:numel(p)
    if q(k) < 0.05, mark = '*'; else, mark = ' '; end
    fprintf('      %-26s p_FDR = %.4f %s\n', labels{k}, q(k), mark);
end
fprintf('      %-26s max p_FDR = %.4f\n', 'family summary', max(q));
end

function M = blockmean(cyc, w1, w2)
% Participant means over two cycle windows; row 1 = block 1, row 2 = block 2.
M = [mean(cyc(w1, :), 1, 'omitnan'); mean(cyc(w2, :), 1, 'omitnan')];
end

function savings(A, B, label)
% Feedback type x block mixed ANOVA. A and B are 2 x participants, one column
% per participant
Y = [A.'; B.'];
g = categorical([repmat({'delayed'}, size(A, 2), 1); repmat({'clamp'}, size(B, 2), 1)]);
T = array2table(Y, 'VariableNames', {'b1', 'b2'}); T.Group = g;
rm = fitrm(T, 'b1-b2 ~ Group', 'WithinDesign', ...
    table(categorical((1:2)'), 'VariableNames', {'Block'}));
tb = ranova(rm, 'WithinModel', 'Block'); rn = string(tb.Properties.RowNames);
i = rn == "Group:Block"; e = rn == "Error(Block)";
fprintf('   stat %-28s F(%d,%d) = %5.2f, p = %.4f, partial eta2 = %.3f, n = %d/%d\n', ...
    label, tb.DF(i), tb.DF(e), tb.F(i), tb.pValue(i), ...
    tb.F(i)*tb.DF(i)/(tb.F(i)*tb.DF(i) + tb.DF(e)), ...
    sum(all(~isnan(A), 1)), sum(all(~isnan(B), 1)));
end

function rmanova(M, label)
% Condition (between) x Level (within) mixed ANOVA. 
d = cellfun(@(x) x(all(~isnan(x), 2), :), M, 'UniformOutput', false);
n = cellfun(@(x) size(x, 1), d); N = sum(n); a = numel(d); k = size(d{1}, 2);
Y = cell2mat(d(:)); gm = mean(Y(:));
SSc = k * sum(n .* cellfun(@(x) (mean(x(:)) - gm)^2, d));
subj = cell2mat(cellfun(@(x) mean(x, 2), d(:), 'UniformOutput', false));
SSe1 = k * sum((subj - gm).^2) - SSc;
bm = mean(Y, 1); SSb = N * sum((bm - gm).^2);
SScb = 0;
for x = 1:a, SScb = SScb + n(x) * sum((mean(d{x}, 1) - mean(d{x}(:)) - bm + gm).^2); end
SSe2 = sum((Y(:) - gm).^2) - SSc - SSe1 - SSb - SScb;
T = {'Condition', SSc, a-1, SSe1, N-a; ...
     'Level', SSb, k-1, SSe2, (N-a)*(k-1); ...
     'Condition x Level', SScb, (a-1)*(k-1), SSe2, (N-a)*(k-1)};
fprintf('   %s, N = %d (%s)\n', label, N, strjoin(string(n), '/'));
for t = 1:size(T, 1)
    F = (T{t,2}/T{t,3}) / (T{t,4}/T{t,5});
    fprintf('   stat %-20s F(%d,%3d) = %6.2f, p = %.4f, partial eta2 = %.3f\n', ...
        T{t,1}, T{t,3}, T{t,5}, F, 1 - fcdf(F, T{t,3}, T{t,5}), ...
        F*T{t,3}/(F*T{t,3} + T{t,5}));
end
end

function p = mixed(A, B, label, averageBreaks)
% Group and group x break terms from a mixed model with a random slope.
if nargin < 4, averageBreaks = false; end
nb = size(A, 2); n1 = size(A, 1); n2 = size(B, 1);
T = table([A(:); B(:)], [kron((1:nb)', ones(n1, 1)); kron((1:nb)', ones(n2, 1))], ...
    categorical([ones(nb*n1, 1); zeros(nb*n2, 1)]), ...
    categorical([repmat((1:n1)', nb, 1); repmat((n1 + (1:n2))', nb, 1)]), ...
    'VariableNames', {'Y', 'X', 'Group', 'Subject'});
T(isnan(T.Y), :) = [];
m = fitlme(T, 'Y ~ Group*X + (1 + X | Subject)', 'FitMethod', 'ML');
Cf = m.Coefficients; nm = string(Cf.Name);
group = find(startsWith(nm, 'Group') & ~contains(nm, ':'), 1);
interaction = find(contains(nm, ':'), 1);
if averageBreaks
    % Average predicted A-B differences over breaks 1:nb. Use the original
    % fit and its full coefficient covariance
    H = zeros(1, height(Cf)); H(group) = 1; H(interaction) = mean(1:nb);
    [p, F, df1, df2] = coefTest(m, H, 0);
    pOut = p;
    estimate = H * Cf.Estimate;
    se = sqrt(H * m.CoefficientCovariance * H');
    fprintf('   stat %-24s main effect averaged across breaks: difference = %+.4f deg, SE = %.4f, t(%g) = %.4f, F(%g,%g) = %.4f (p: see family below)\n', ...
        label, estimate, se, df2, estimate/se, df1, df2, F);
    terms = interaction;
else
    terms = [group, interaction];
    pOut = Cf.pValue(interaction);
end
for j = terms
    term = 'group'; if contains(nm(j), ':'), term = 'group x break'; end
    fprintf('   stat %-16s %-13s %+6.2f  t(%d) = %5.2f, p = %.4f\n', ...
        label, term, Cf.Estimate(j), Cf.DF(j), Cf.tStat(j), Cf.pValue(j));
end
p = pOut;
end

function p = break_trend(M, label)
% Within-condition linear trend across breaks 1, 2, 3 (one fixed-effect df).
% M has participants in rows and breaks in columns. 
[nSubjects, nBreaks] = size(M);
T = table(M(:), kron((1:nBreaks)', ones(nSubjects, 1)), ...
    categorical(repmat((1:nSubjects)', nBreaks, 1)), ...
    'VariableNames', {'Y', 'X', 'Subject'});
T(isnan(T.Y), :) = [];
m = fitlme(T, 'Y ~ X + (1 + X | Subject)', 'FitMethod', 'ML');
Cf = m.Coefficients; j = strcmp(Cf.Name, 'X');
F = Cf.tStat(j)^2;
p = Cf.pValue(j);
fprintf('   stat %-16s break trend F(1,%d) = %.4f, slope = %+.4f deg/break, n = %d participants / %d drops\n', ...
    label, Cf.DF(j), F, Cf.Estimate(j), ...
    numel(unique(T.Subject)), height(T));
end

%% -------------------------------------------------------------- plotting

function s = sty(xt, yl, yt, xl, ylab, ti)
s = struct('xt', {xt}, 'yl', yl, 'yt', yt, 'xl', xl, 'ylab', ylab, 'ti', ti, 'dots', true);
end

function axes_(xl, yl, xt, yt, xlab, ylab, ti)
xlim(xl); ylim(yl); set(gca, 'XTick', xt, 'YTick', yt, 'TickDir', 'out', 'LineWidth', 1, 'FontSize', 11);
xlabel(xlab); ylabel(ylab); title(ti, 'FontWeight', 'bold'); box off
end

function trace(M, col, off)
if nargin < 3, off = 0; end
m = mean(M, 2, 'omitnan')'; s = standard_error(M, 2)';
x = (1:numel(m)) + off; ok = ~isnan(m) & ~isnan(s);
fill([x(ok) fliplr(x(ok))], [m(ok)+s(ok) fliplr(m(ok)-s(ok))], col, 'EdgeColor', 'none', 'FaceAlpha', 0.3);
plot(x, m, 'Color', col, 'LineWidth', 1);
end

function segments(h, breaks, col)
% Time course drawn in the blocks either side of each break.
edges = [1 21 breaks+1 122 size(h, 1)+1];
for k = 1:numel(edges)-1
    b = edges(k):min(edges(k+1)-1, size(h, 1));
    M = h(b, :); m = mean(M, 2, 'omitnan')'; s = standard_error(M, 2)';
    fill([b fliplr(b)], [m+s fliplr(m-s)], col, 'EdgeColor', 'none', 'FaceAlpha', 0.3);
    plot(b, m, 'Color', col, 'LineWidth', 1);
end
for r = breaks, xline(r, 'k--'); end
end

function bars(M, cols, S)
% M is a cell of participants x levels matrices, one per plotted series.
hold on; ng = numel(M); nL = size(M{1}, 2); w = 0.72/ng;
for a = 1:ng
    for b = 1:nL
        v = M{a}(~isnan(M{a}(:, b)), b);
        x = b + (a - (ng+1)/2) * w;
        bar(x, mean(v), w*0.9, 'FaceColor', cols(a, :), 'EdgeColor', cols(a, :)*0.55, 'LineWidth', 0.8);
        if S.dots, scatter(x + w*0.55*(rand(size(v))-0.5), v, 16, [.7 .7 .7], 'filled', 'MarkerFaceAlpha', 0.3); end
        errorbar(x, mean(v), standard_error(v, 1), 'k', 'LineWidth', 1.2, 'CapSize', 0);
    end
end
yline(0, 'k-', 'LineWidth', 0.75);
axes_([0.45 nL+0.55], S.yl, 1:nL, S.yt, S.xl, S.ylab, S.ti); set(gca, 'XTickLabel', S.xt);
end

function markers(M, C, S)
% M = {pre-break, post-break 1, post-break 2}, each participants x breaks.
hold on; nL = size(M{1}, 2); fc = {C.pre, [1 1 1], [.78 .78 .78]}; dx = [-0.12 0.12 0.30];
for b = 1:nL
    plot([b b], S.yl, 'k--', 'LineWidth', 0.8);
    for t = 1:3
        v = M{t}(~isnan(M{t}(:, b)), b); x = b + dx(t);
        errorbar(x, mean(v), standard_error(v, 1), 'k', 'LineWidth', 1.2, 'CapSize', 0);
        plot(x, mean(v), 'o', 'MarkerFaceColor', fc{t}, 'MarkerEdgeColor', 'k', 'MarkerSize', 7);
    end
end
axes_([0.5 nL+0.6], S.yl, 1:nL, S.yt, S.xl, S.ylab, S.ti); set(gca, 'XTickLabel', S.xt);
end

function panelS1D(M, cols)
hold on; L = 1:size(M, 2);
for b = L
    v = M(~isnan(M(:, b)), b);
    bar(b, mean(v), 0.55, 'FaceColor', cols(b, :), 'EdgeColor', cols(b, :)*0.6, 'LineWidth', 0.8);
end
plot(L, M', '-', 'Color', [.6 .6 .6 .55], 'LineWidth', 0.5);
for b = L
    v = M(~isnan(M(:, b)), b);
    errorbar(b, mean(v), standard_error(v, 1), 'k', 'LineWidth', 1.5, 'CapSize', 0);
end
yline(0, 'k-', 'LineWidth', 0.75);
axes_([0.4 numel(L)+0.6], [-10 20], L, -10:10:20, 'Target', 'Aftereffect (\circ)', 'Fig S1D');
set(gca, 'XTickLabel', {'Left', 'Center', 'Right'}, 'XTickLabelRotation', 45);
end

function violins(boots, names, cols)
hold on;
for a = 1:numel(boots)
    v = boots{a}(~isnan(boots{a}));
    [f, xi] = ksdensity(v); f = 0.32 * f / max(f); ci = prctile(v, [2.5 97.5]);
    patch([a+f fliplr(a-f)], [xi fliplr(xi)], cols(a, :), 'EdgeColor', 'none', 'FaceAlpha', 0.85);
    plot([a a], ci, 'k', 'LineWidth', 2); plot(a + [-.18 .18], [1 1]*mean(v), 'k', 'LineWidth', 2.5);
end
yline(0, 'k-', 'LineWidth', 0.75);
axes_([0.4 numel(boots)+0.6], [-0.05 0.1], 1:numel(boots), -0.05:0.05:0.1, 'Experiment', 'Forgetting rate', 'Fig S6');
set(gca, 'XTickLabel', names);
end
