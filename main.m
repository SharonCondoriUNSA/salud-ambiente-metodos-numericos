function main
% METODOS NUMERICOS PARA SALUD Y CONTAMINACION EN EL PERU
% Ejecutar desde MATLAB Online con: main

root = fileparts(mfilename('fullpath'));
catalog = dataCatalog(root);
palette.navy = [0.08 0.17 0.30];
palette.teal = [0.06 0.48 0.48];
palette.gold = [0.93 0.66 0.22];
palette.ink = [0.15 0.20 0.27];
palette.muted = [0.37 0.43 0.50];
palette.page = [0.95 0.97 0.98];
palette.white = [1 1 1];

fig = uifigure('Name', 'Salud y Ambiente | Métodos Numéricos', ...
    'Position', [80 55 1220 800], 'Color', palette.page);
fig.AutoResizeChildren = 'on';

rootGrid = uigridlayout(fig, [2 1]);
rootGrid.RowHeight = {92, '1x'};
rootGrid.ColumnWidth = {'1x'};
rootGrid.Padding = [16 14 16 14];
rootGrid.RowSpacing = 12;

header = uipanel(rootGrid, 'BorderType', 'line', 'BackgroundColor', palette.white);
header.Layout.Row = 1;
headerGrid = uigridlayout(header, [2 2]);
headerGrid.RowHeight = {42, 26};
headerGrid.ColumnWidth = {'1x', 240};
headerGrid.Padding = [20 10 20 8];
headerGrid.ColumnSpacing = 12;
titleLabel = uilabel(headerGrid, 'Text', 'SALUD Y AMBIENTE EN EL PERÚ', ...
    'FontSize', 22, 'FontWeight', 'bold', 'FontColor', palette.navy);
titleLabel.Layout.Row = 1; titleLabel.Layout.Column = 1;
subtitleLabel = uilabel(headerGrid, 'Text', ...
    'Análisis numérico de indicadores de salud y contaminación del aire en el Perú', ...
    'FontSize', 12, 'FontColor', palette.ink);
subtitleLabel.Layout.Row = 2; subtitleLabel.Layout.Column = 1;
courseLabel = uilabel(headerGrid, 'Text', 'MÉTODOS NUMÉRICOS', ...
    'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right', ...
    'FontColor', palette.teal);
courseLabel.Layout.Row = 1; courseLabel.Layout.Column = 2;
termLabel = uilabel(headerGrid, 'Text', 'Trabajo final · 2026B', ...
    'FontSize', 11, 'HorizontalAlignment', 'right', ...
    'FontColor', palette.muted);
termLabel.Layout.Row = 2; termLabel.Layout.Column = 2;

body = uigridlayout(rootGrid, [1 2]);
body.Layout.Row = 2;
body.ColumnWidth = {300, '1x'};
body.RowHeight = {'1x'};
body.Padding = [0 0 0 0];
body.ColumnSpacing = 12;

controls = uipanel(body, 'Title', '  EXPLORA LOS INDICADORES  ', ...
    'FontWeight', 'bold', 'ForegroundColor', palette.navy, ...
    'BackgroundColor', palette.white);
controls.Layout.Column = 1;
controlGrid = uigridlayout(controls, [14 1]);
controlGrid.RowHeight = {24, 34, 24, 34, 24, 34, 24, 34, 24, 34, 42, 12, '1x', 28};
controlGrid.Padding = [14 12 14 12];
controlGrid.RowSpacing = 6;

uilabel(controlGrid, 'Text', 'Indicador o serie de datos', ...
    'FontWeight', 'bold', 'FontColor', palette.ink);
topicDrop = uidropdown(controlGrid, 'Items', {catalog.label}, ...
    'Value', catalog(1).label, 'FontSize', 12);

uilabel(controlGrid, 'Text', 'Desde el año', ...
    'FontWeight', 'bold', 'FontColor', palette.ink);
yearStart = uieditfield(controlGrid, 'numeric', 'RoundFractionalValues', 'on');

uilabel(controlGrid, 'Text', 'Hasta el año', ...
    'FontWeight', 'bold', 'FontColor', palette.ink);
yearEnd = uieditfield(controlGrid, 'numeric', 'RoundFractionalValues', 'on');

uilabel(controlGrid, 'Text', 'Año para interpolar', ...
    'FontWeight', 'bold', 'FontColor', palette.ink);
yearEstimate = uieditfield(controlGrid, 'numeric', 'RoundFractionalValues', 'off');

uilabel(controlGrid, 'Text', 'Valor objetivo para buscar un cruce', ...
    'FontWeight', 'bold', 'FontColor', palette.ink);
targetValue = uieditfield(controlGrid, 'numeric');

runButton = uibutton(controlGrid, 'push', 'Text', 'ANALIZAR DATOS', ...
    'FontWeight', 'bold', 'FontSize', 13, 'FontColor', [0.03 0.12 0.16], ...
    'BackgroundColor', palette.teal, 'ButtonPushedFcn', @runAnalysis);
uilabel(controlGrid, 'Text', '');
helpText = uitextarea(controlGrid, 'Editable', 'off', ...
    'FontColor', palette.muted, 'BackgroundColor', [0.97 0.98 0.99], ...
    'Value', {'Elige una serie de datos y un periodo. El programa aplica los seis métodos numéricos a la serie seleccionada.'});
helpText.Layout.Row = 13;
uilabel(controlGrid, 'Text', 'Datos incluidos para Perú · CSV local', ...
    'FontSize', 10, 'FontColor', palette.muted, 'HorizontalAlignment', 'center');

contentPanel = uipanel(body, 'BorderType', 'none', 'BackgroundColor', palette.page);
contentPanel.Layout.Column = 2;
contentGrid = uigridlayout(contentPanel, [1 1]);
contentGrid.Padding = [0 0 0 0];
tabs = uitabgroup(contentGrid);
tabAnalysis = uitab(tabs, 'Title', '  Panel de análisis  ');
tabMethods = uitab(tabs, 'Title', '  Seis temas numéricos  ');
tabCompare = uitab(tabs, 'Title', '  Comparar tendencias  ');
tabData = uitab(tabs, 'Title', '  Datos del indicador  ');
tabAbout = uitab(tabs, 'Title', '  Proyecto y fuentes  ');

analysisGrid = uigridlayout(tabAnalysis, [3 1]);
analysisGrid.RowHeight = {84, '1x', 70};
analysisGrid.Padding = [14 14 14 12];
analysisGrid.RowSpacing = 10;
summary = uilabel(analysisGrid, 'Text', 'Selecciona un indicador y analiza sus datos.', ...
    'FontSize', 13, 'FontColor', palette.ink, 'BackgroundColor', palette.white, ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'center');
summary.Layout.Row = 1;
ax = uiaxes(analysisGrid);
ax.Layout.Row = 2;
ax.Color = palette.white;
ax.FontSize = 11;
ax.XGrid = 'on'; ax.YGrid = 'on';
ax.GridAlpha = 0.15;
footnote = uilabel(analysisGrid, 'Text', '', 'FontSize', 10, ...
    'FontColor', palette.muted, 'WordWrap', 'on', 'VerticalAlignment', 'center');
footnote.Layout.Row = 3;

methodsGrid = uigridlayout(tabMethods, [2 1]);
methodsGrid.RowHeight = {72, '1x'};
methodsGrid.Padding = [18 16 18 16];
methodsIntro = uitextarea(methodsGrid, 'Editable', 'off', ...
    'FontColor', palette.ink, 'BackgroundColor', palette.white, ...
    'Value', {'El selector de la izquierda elige el indicador (la serie de datos). Esta pestaña muestra los seis temas del curso aplicados a esa serie y al periodo elegido. Las estimaciones son académicas y no demuestran causalidad.'});
methodsIntro.Layout.Row = 1;
methodsTable = uitable(methodsGrid, 'Data', cell(6,3), ...
    'ColumnName', {'Tema del curso', 'Resultado calculado', '¿Qué significa?'}, ...
    'ColumnWidth', {190, 250, 'auto'}, 'RowName', []);
methodsTable.Layout.Row = 2;

compareGrid = uigridlayout(tabCompare, [3 1]);
compareGrid.RowHeight = {58, '1x', 58};
compareGrid.Padding = [16 14 16 14];
compareGrid.RowSpacing = 10;
compareControls = uigridlayout(compareGrid, [1 3]);
compareControls.ColumnWidth = {'1x', '1x', 150};
compareControls.Padding = [0 0 0 0];
compareControls.ColumnSpacing = 10;
compareA = uidropdown(compareControls, 'Items', {catalog.label}, ...
    'Value', catalog(1).label, 'Tooltip', 'Primer indicador');
compareB = uidropdown(compareControls, 'Items', {catalog.label}, ...
    'Value', catalog(2).label, 'Tooltip', 'Segundo indicador');
compareButton = uibutton(compareControls, 'push', 'Text', 'COMPARAR', ...
    'FontWeight', 'bold', 'FontColor', palette.white, ...
    'BackgroundColor', palette.teal, 'ButtonPushedFcn', @runComparison);
compareAx = uiaxes(compareGrid);
compareAx.Layout.Row = 2;
compareAx.Color = palette.white;
compareAx.XGrid = 'on'; compareAx.YGrid = 'on';
compareAx.GridAlpha = 0.15;
compareNote = uilabel(compareGrid, 'Text', ...
    'Índice base 100: compara la evolución relativa desde el primer año común; no compara magnitudes ni implica causalidad.', ...
    'FontSize', 11, 'FontColor', palette.ink, 'WordWrap', 'on', ...
    'VerticalAlignment', 'center');
compareNote.Layout.Row = 3;

dataGrid = uigridlayout(tabData, [2 1]);
dataGrid.RowHeight = {48, '1x'};
dataGrid.Padding = [16 14 16 14];
dataIntro = uilabel(dataGrid, 'Text', ...
    'Observaciones del indicador y periodo seleccionados. Las filas provienen de los CSV incluidos en el proyecto.', ...
    'FontSize', 12, 'FontColor', palette.ink, 'WordWrap', 'on');
dataTable = uitable(dataGrid, 'Data', cell(0,2), ...
    'ColumnName', {'Año', 'Valor'}, 'ColumnWidth', {'1x', '2x'}, 'RowName', []);
dataTable.Layout.Row = 2;

aboutGrid = uigridlayout(tabAbout, [1 1]);
aboutGrid.Padding = [22 22 22 22];
about = uitextarea(aboutGrid, 'Editable', 'off', ...
    'FontSize', 13, 'FontColor', palette.ink, 'BackgroundColor', palette.white, ...
    'Value', { ...
    'TEMA DEL PROYECTO', ...
    'Análisis numérico de indicadores de salud y contaminación del aire en el Perú.', ...
    'La página explora este tema con varias series de datos; cada análisis aplica los seis métodos numéricos del curso al indicador seleccionado.', ...
    '', ...
    'FINALIDAD', ...
    'La aplicación ayuda a explorar cómo evolucionan en el tiempo algunos indicadores relacionados con salud y contaminación en el Perú. Presenta tendencias y muestra, con ejemplos transparentes, cómo se aplican métodos numéricos a datos reales.', ...
    '', ...
    'INDICADORES INCLUIDOS', ...
    '• Tabaquismo/uso de tabaco en adultos: porcentaje estimado por la OMS. El indicador incluye formas de tabaco distintas de fumar.', ...
    '• Contaminación exterior: exposición media anual a partículas finas PM2.5, en microgramos por metro cúbico.', ...
    '• Contaminación doméstica: porcentaje de población sin acceso a combustibles limpios para cocinar. Es un indicador relacionado con exposición en el hogar, no una medición directa de contaminación ni de muertes.', ...
    '• Emisiones al aire: NH₃, carbono negro, CO, NOₓ, COV no metánicos, carbono orgánico y SO₂. Están en toneladas y describen emisiones estimadas, no exposición personal ni impacto sanitario directo.', ...
    '', ...
    'AUTORES', ...
    'Juan Manuel Cari Quispe', ...
    'Joselin Sharon Condori Catunta', ...
    'Flor de Liz Velazque Quispe', ...
    '', ...
    'CURSO: Métodos Numéricos · 2026B', ...
    '', ...
    'LÍMITES DE INTERPRETACIÓN', ...
    'Los datos disponibles, sus unidades y años varían por indicador. La interpolación estima valores entre observaciones; el ajuste no prueba causas ni garantiza predicciones futuras. Los errores mostrados son errores del ajuste frente a los puntos observados, no incertidumbre oficial de la fuente.', ...
    '', ...
    'FUENTES', ...
    'Our World in Data, con datos de OMS, SatPM, Banco Mundial e IHME y CEDS según el indicador. Consulta las ligas, fechas de descarga y atribuciones en README.md.'});
about.Layout.Row = 1;

topicDrop.ValueChangedFcn = @updateControls;
yearStart.ValueChangedFcn = @updateTarget;
yearEnd.ValueChangedFcn = @updateTarget;
initializeControls();
runAnalysis();

    function initializeControls()
        updateControls();
    end

    function updateControls(varargin)
        d = selectedDataset();
        T = readtable(d.path);
        lo = min(T.Year); hi = max(T.Year);
        yearStart.Limits = [lo hi]; yearStart.Value = lo;
        yearEnd.Limits = [lo hi]; yearEnd.Value = hi;
        yearEstimate.Limits = [lo hi]; yearEstimate.Value = round((lo + hi)/2, 1);
        targetValue.Limits = [min(T.Value) max(T.Value)];
        targetValue.Value = median(T.Value, 'omitnan');
        footnote.Text = d.description;
    end

    function updateTarget(varargin)
        try
            d = selectedDataset(); T = readtable(d.path);
            mask = T.Year >= yearStart.Value & T.Year <= yearEnd.Value;
            vals = T.Value(mask);
            vals = vals(isfinite(vals));
            if ~isempty(vals)
                targetValue.Limits = [min(vals) max(vals)];
                targetValue.Value = median(vals);
                yearEstimate.Limits = [min(T.Year) max(T.Year)];
            end
        catch
        end
    end

    function d = selectedDataset()
        idx = find(strcmp({catalog.label}, topicDrop.Value), 1);
        d = catalog(idx);
    end

    function d = datasetByLabel(label)
        idx = find(strcmp({catalog.label}, label), 1);
        d = catalog(idx);
    end

    function runAnalysis(varargin)
        try
            d = selectedDataset();
            T = readtable(d.path);
            mask = T.Year >= yearStart.Value & T.Year <= yearEnd.Value;
            x = double(T.Year(mask)); y = double(T.Value(mask));
            good = isfinite(x) & isfinite(y);
            x = x(good); y = y(good);
            [x, order] = sort(x); y = y(order);
            [x, uniqueIdx] = unique(x, 'stable'); y = y(uniqueIdx);
            if numel(x) < 3
                uialert(fig, 'El periodo debe contener al menos tres observaciones válidas. Amplía el rango de años.', 'Faltan datos');
                return
            end
            if yearStart.Value >= yearEnd.Value || yearEstimate.Value < x(1) || yearEstimate.Value > x(end)
                uialert(fig, 'Revisa los años seleccionados. El año de interpolación debe estar dentro del periodo observado.', 'Periodo no válido');
                return
            end
            R = analyzeSeries(x, y, yearEstimate.Value, targetValue.Value, d.unit);
            drawResults(d, x, y, R);
            summary.Text = sprintf('%s  |  %d puntos entre %d y %d  |  Cambio observado: %+.2f %s', ...
                d.shortLabel, numel(x), x(1), x(end), y(end)-y(1), d.unit);
            footnote.Text = sprintf('%s  Fuente: %s. Los archivos incluidos son una descarga fija de Perú; revisa README.md para fechas y atribuciones.', ...
                d.description, d.sourceShort);
            methodsTable.Data = R.table;
            dataTable.Data = [num2cell(x(:)), num2cell(y(:))];
            dataIntro.Text = sprintf('%s (%s), %d–%d. Fuente: %s. Filas incluidas en el periodo seleccionado.', ...
                d.shortLabel, d.unit, x(1), x(end), d.sourceShort);
            tabs.SelectedTab = tabAnalysis;
        catch ME
            uialert(fig, sprintf('No se pudo analizar la serie.\n\n%s', ME.message), 'Error al analizar');
        end
    end

    function runComparison(varargin)
        try
            da = datasetByLabel(compareA.Value);
            db = datasetByLabel(compareB.Value);
            A = readtable(da.path); B = readtable(db.path);
            A = A(isfinite(A.Year) & isfinite(A.Value), :);
            B = B(isfinite(B.Year) & isfinite(B.Value), :);
            [~, ia] = unique(A.Year, 'stable'); A = A(ia,:);
            [~, ib] = unique(B.Year, 'stable'); B = B(ib,:);
            [~, oa] = sort(A.Year); A = A(oa,:);
            [~, ob] = sort(B.Year); B = B(ob,:);
            lo = max(min(A.Year), min(B.Year));
            hi = min(max(A.Year), max(B.Year));
            if lo >= hi
                uialert(fig, 'Los indicadores no comparten un periodo suficiente para compararlos.', 'Sin periodo común');
                return
            end
            years = (ceil(lo):floor(hi))';
            ya = interp1(A.Year, A.Value, years, 'linear');
            yb = interp1(B.Year, B.Value, years, 'linear');
            good = isfinite(ya) & isfinite(yb);
            years = years(good); ya = ya(good); yb = yb(good);
            if numel(years) < 2 || ya(1) == 0 || yb(1) == 0
                uialert(fig, 'No hay suficientes observaciones comparables o el primer valor es cero.', 'Comparación no disponible');
                return
            end
            cla(compareAx);
            plot(compareAx, years, 100*ya/ya(1), '-o', 'LineWidth', 1.8, ...
                'MarkerSize', 3, 'Color', palette.teal, 'DisplayName', da.shortLabel);
            hold(compareAx, 'on');
            plot(compareAx, years, 100*yb/yb(1), '-s', 'LineWidth', 1.8, ...
                'MarkerSize', 3, 'Color', palette.gold, 'DisplayName', db.shortLabel);
            yline(compareAx, 100, ':', 'Base 100', 'Color', palette.muted);
            hold(compareAx, 'off');
            title(compareAx, sprintf('Evolución relativa, %d–%d', years(1), years(end)), ...
                'Color', palette.navy, 'FontWeight', 'bold');
            xlabel(compareAx, 'Año'); ylabel(compareAx, 'Índice (primer año común = 100)');
            legend(compareAx, 'Location', 'best');
            compareNote.Text = sprintf(['Valores normalizados al año %d. %s termina en %+.1f%% y %s en %+.1f%% respecto a su propio valor inicial. ', ...
                'La interpolación lineal solo alinea años dentro del periodo compartido; esto no demuestra causalidad.'], ...
                years(1), da.shortLabel, 100*(ya(end)/ya(1)-1), ...
                db.shortLabel, 100*(yb(end)/yb(1)-1));
            tabs.SelectedTab = tabCompare;
        catch ME
            uialert(fig, sprintf('No se pudo comparar: %s', ME.message), 'Error al comparar');
        end
    end

    function drawResults(d, x, y, R)
        cla(ax);
        plot(ax, x, y, 'o', 'MarkerSize', 6, 'MarkerFaceColor', palette.teal, ...
            'MarkerEdgeColor', palette.teal, 'DisplayName', 'Datos observados');
        hold(ax, 'on');
        xf = linspace(x(1), x(end), 250);
        tf = (xf - R.center) ./ R.scale;
        yf = polyval(flipud(R.coeff(:)), tf);
        plot(ax, xf, yf, '-', 'LineWidth', 2, 'Color', palette.navy, ...
            'DisplayName', 'Ajuste cuadrático');
        yEstimate = interp1(x, y, yearEstimate.Value, 'linear');
        plot(ax, yearEstimate.Value, yEstimate, 'p', 'MarkerSize', 12, ...
            'MarkerFaceColor', palette.gold, 'MarkerEdgeColor', palette.navy, ...
            'DisplayName', sprintf('Interpolación en %.1f', yearEstimate.Value));
        if isfinite(R.crossingYear)
            plot(ax, R.crossingYear, targetValue.Value, 'd', 'MarkerSize', 9, ...
                'MarkerFaceColor', [0.78 0.35 0.27], 'MarkerEdgeColor', 'none', ...
                'DisplayName', 'Cruce del valor objetivo');
        end
        hold(ax, 'off');
        title(ax, d.chartTitle, 'FontSize', 15, 'FontWeight', 'bold', 'Color', palette.navy);
        xlabel(ax, 'Año'); ylabel(ax, d.unit);
        legend(ax, 'Location', 'best');
        ax.XLim = [x(1) x(end)];
        ax.Box = 'on';
    end
end

function catalog = dataCatalog(root)
dataDir = fullfile(root, 'data');
labels = {'Tabaco en adultos', 'PM2.5 exterior', ...
    'Combustibles limpios en el hogar', 'Amoníaco (NH₃)', ...
    'Carbono negro', 'Monóxido de carbono (CO)', ...
    'Óxidos de nitrógeno (NOₓ)', 'COV no metánicos', ...
    'Carbono orgánico', 'Dióxido de azufre (SO₂)'};
short = {'Tabaquismo', 'PM2.5 exterior', 'Combustibles domésticos', 'Amoníaco', ...
    'Carbono negro', 'Monóxido de carbono', 'Óxidos de nitrógeno', ...
    'COV no metánicos', 'Carbono orgánico', 'Dióxido de azufre'};
files = {'01_tabaquismo_peru.csv', '02_exposicion_pm25_exterior_peru.csv', ...
    '03_sin_acceso_combustibles_peru.csv', '04_emisiones_amoniaco_peru.csv', ...
    '05_emisiones_carbono_negro_peru.csv', '06_emisiones_monoxido_carbono_peru.csv', ...
    '07_emisiones_oxidos_nitrogeno_peru.csv', '08_emisiones_covn_peru.csv', ...
    '09_emisiones_carbono_organico_peru.csv', '10_emisiones_dioxido_azufre_peru.csv'};
units = {'% de adultos', 'µg/m³', '% de población', 'toneladas', 'toneladas', ...
    'toneladas', 'toneladas', 'toneladas', 'toneladas', 'toneladas'};
descriptions = {'Uso actual de tabaco en adultos de 15 años o más; incluye tabaco sin humo.', ...
    'Exposición media anual de la población a PM2.5 en exteriores.', ...
    'Porcentaje sin acceso a combustibles limpios para cocinar; indicador indirecto de exposición doméstica.', ...
    'Emisiones anuales estimadas de NH₃; indicador de fuentes emisoras, no de exposición personal.', ...
    'Emisiones anuales estimadas de partículas de carbono negro.', ...
    'Emisiones anuales estimadas de CO desde fuentes antropogénicas.', ...
    'Emisiones anuales estimadas de NOₓ desde fuentes antropogénicas.', ...
    'Emisiones anuales estimadas de compuestos orgánicos volátiles no metánicos.', ...
    'Emisiones anuales estimadas de partículas de carbono orgánico.', ...
    'Emisiones anuales estimadas de SO₂ desde fuentes antropogénicas.'};
charts = {'Uso de tabaco en adultos · Perú', 'Exposición exterior a PM2.5 · Perú', ...
    'Población sin combustibles limpios · Perú', 'Emisiones de amoníaco · Perú', ...
    'Emisiones de carbono negro · Perú', 'Emisiones de monóxido de carbono · Perú', ...
    'Emisiones de óxidos de nitrógeno · Perú', 'Emisiones de COV no metánicos · Perú', ...
    'Emisiones de carbono orgánico · Perú', 'Emisiones de dióxido de azufre · Perú'};
sources = [{'OMS procesado por Our World in Data', ...
    'IHME / Banco Mundial procesado por Our World in Data', ...
    'OMS procesado por Our World in Data'}, ...
    repmat({'CEDS v_2024_07_08 procesado por Our World in Data'},1,7)];
catalog = struct('label', labels, 'shortLabel', short, ...
    'path', cellfun(@(f) fullfile(dataDir,f), files, 'UniformOutput', false), ...
    'unit', units, 'description', descriptions, 'chartTitle', charts, ...
    'sourceShort', sources);
end

function R = analyzeSeries(x, y, estimateYear, target, unit)
% Ajuste polinómico de grado 2 mediante sistema normal y eliminación gaussiana.
R.center = mean(x);
R.scale = max(abs(x - R.center));
if R.scale == 0, R.scale = 1; end
z = (x - R.center) ./ R.scale;
degree = min(2, numel(x)-1);
X = ones(numel(x), degree+1);
for p = 1:degree, X(:,p+1) = z.^p; end
A = X' * X;
b = X' * y;
R.coeff = gaussianSolve(A, b);
yFit = X * R.coeff;
residual = y - yFit;
R.rmse = sqrt(mean(residual.^2));
R.mae = mean(abs(residual));
R.maxError = max(abs(residual));
ssTotal = sum((y-mean(y)).^2);
if ssTotal > 0, R.rSquared = 1 - sum(residual.^2)/ssTotal; else, R.rSquared = NaN; end
R.interpolated = interp1(x, y, estimateYear, 'linear');
R.area = trapz(x, y);
R.derivative = gradient(y, x);
R.lastSlope = R.derivative(end);

% Ecuación no lineal p(t)-objetivo=0, resuelta por bisección en el intervalo.
R.crossingYear = findCrossing(R.coeff, R.center, R.scale, x(1), x(end), target);

% EDO y'=f(t): interpola las derivadas observadas y las integra con Euler explícito.
gridYear = (x(1):1:x(end))';
if numel(gridYear) < 2, gridYear = x(:); end
slopeOnGrid = interp1(x, R.derivative(:), gridYear, 'linear', 'extrap');
yEuler = zeros(size(gridYear)); yEuler(1) = y(1);
for k = 2:numel(gridYear)
    dt = gridYear(k) - gridYear(k-1);
    yEuler(k) = yEuler(k-1) + dt * slopeOnGrid(k-1);
end
eulerAtData = interp1(gridYear, yEuler, x, 'linear');
R.eulerRmse = sqrt(mean((y-eulerAtData).^2));
R.degree = degree;

crossingText = 'No cruza el objetivo en el periodo';
if isfinite(R.crossingYear)
    crossingText = sprintf('Cruza %.4g en el año %.2f', target, R.crossingYear);
end
equationText = sprintf('c0=%.4g, c1=%.4g, c2=%.4g', ...
    R.coeff(1), coefficientAt(R.coeff,2), coefficientAt(R.coeff,3));
fitText = sprintf('Interpolación: %.4g %s; R²=%.3f', R.interpolated, unit, R.rSquared);
intText = sprintf('Área=%.4g %s·año; último cambio=%+.4g %s/año', ...
    R.area, unit, R.lastSlope, unit);
errText = sprintf('RMSE=%.4g %s; MAE=%.4g; máx.=%.4g', R.rmse, unit, R.mae, R.maxError);
odeText = sprintf('Euler explícito (paso 1 año): RMSE=%.4g %s', R.eulerRmse, unit);
R.table = { ...
    '1. Teoría de errores', errText, 'Residuo del ajuste frente a los datos observados; no es incertidumbre oficial.'; ...
    '2. Ecuaciones no lineales', crossingText, 'Bisección encuentra el primer cruce del ajuste con el valor objetivo.'; ...
    '3. Ecuaciones algebraicas', equationText, 'Eliminación gaussiana resuelve el sistema normal usando año escalado.'; ...
    '4. Ajuste e interpolación', fitText, sprintf('Polinomio de grado %d e interpolación lineal en %.1f.', R.degree, estimateYear); ...
    '5. Integración y derivación', intText, 'Trapecios aproximan el área; diferencias finitas estiman el cambio anual.'; ...
    '6. Ecuaciones diferenciales', odeText, 'Euler integra y''=f(t), usando la pendiente estimada de la serie.'};
end

function value = coefficientAt(c, idx)
if numel(c) >= idx, value = c(idx); else, value = 0; end
end

function c = gaussianSolve(A, b)
% Eliminación gaussiana con pivoteo parcial para el sistema A*c=b.
n = numel(b); Aug = [A b(:)];
for k = 1:n
    [pivotValue, relIdx] = max(abs(Aug(k:n,k)));
    pivotRow = relIdx + k - 1;
    if pivotValue <= eps(max(abs(Aug(:))))
        error('El sistema algebraico es singular para los datos elegidos.');
    end
    if pivotRow ~= k
        tmp = Aug(k,:); Aug(k,:) = Aug(pivotRow,:); Aug(pivotRow,:) = tmp;
    end
    for r = k+1:n
        factor = Aug(r,k) / Aug(k,k);
        Aug(r,k:end) = Aug(r,k:end) - factor * Aug(k,k:end);
    end
end
c = zeros(n,1);
for k = n:-1:1
    c(k) = (Aug(k,end) - Aug(k,k+1:n)*c(k+1:n)) / Aug(k,k);
end
end

function root = findCrossing(c, center, scale, xMin, xMax, target)
root = NaN;
f = @(q) polyval(flipud(c(:)), (q-center)./scale) - target;
grid = linspace(xMin, xMax, 500);
values = arrayfun(f, grid);
for k = 1:numel(grid)-1
    if values(k) == 0
        root = grid(k); return
    elseif values(k)*values(k+1) < 0
        lo = grid(k); hi = grid(k+1); flo = f(lo);
        for iter = 1:60
            mid = (lo+hi)/2; fm = f(mid);
            if abs(fm) < 1e-10 || (hi-lo) < 1e-8, break, end
            if flo*fm <= 0, hi = mid; else, lo = mid; flo = fm; end
        end
        root = mid; return
    end
end
if values(end) == 0, root = grid(end); end
end
