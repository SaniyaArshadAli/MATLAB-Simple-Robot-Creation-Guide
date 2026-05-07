%% Healthcare Robot Simulation - Ready to Run
function HealthcareRobotRun()
    % Clear everything
    clear all; close all; clc;
    
    % Create main figure
    fig = figure('Name', 'Healthcare Robot Control System', ...
        'Position', [100 100 1200 700], 'NumberTitle', 'off', ...
        'MenuBar', 'none', 'ToolBar', 'figure');
    
    % ============ CREATE UI PANELS ============
    % Map Panel (Right side)
    mapPanel = uipanel('Parent', fig, 'Position', [0.5 0.02 0.49 0.96], ...
        'Title', 'Hospital Map & Navigation', 'FontSize', 12, 'FontWeight', 'bold');
    
    % Control Panel (Top Left)
    controlPanel = uipanel('Parent', fig, 'Position', [0.02 0.55 0.47 0.43], ...
        'Title', 'Robot Controls', 'FontSize', 12, 'FontWeight', 'bold');
    
    % Status Panel (Bottom Left)
    statusPanel = uipanel('Parent', fig, 'Position', [0.02 0.02 0.47 0.52], ...
        'Title', 'Patient Status & Vital Signs', 'FontSize', 12, 'FontWeight', 'bold');
    
    % ============ CREATE MAP AXES ============
    mapAxes = axes('Parent', mapPanel, 'Position', [0.08 0.08 0.84 0.84]);
    hold(mapAxes, 'on');
    grid(mapAxes, 'on');
    xlim(mapAxes, [0 20]);
    ylim(mapAxes, [0 20]);
    title(mapAxes, 'Healthcare Robot Navigation');
    xlabel(mapAxes, 'X Position (meters)');
    ylabel(mapAxes, 'Y Position (meters)');
    
    % ============ CREATE CONTROLS ============
    % Buttons
    uicontrol('Parent', controlPanel, 'Style', 'pushbutton', ...
        'String', '▶ START ROBOT', 'Position', [15 280 130 35], ...
        'Callback', @startRobot, 'BackgroundColor', [0.3 0.9 0.3], ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    uicontrol('Parent', controlPanel, 'Style', 'pushbutton', ...
        'String', '⏹ STOP ROBOT', 'Position', [155 280 130 35], ...
        'Callback', @stopRobot, 'BackgroundColor', [0.9 0.3 0.3], ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    uicontrol('Parent', controlPanel, 'Style', 'pushbutton', ...
        'String', '🔄 PATROL MODE', 'Position', [295 280 130 35], ...
        'Callback', @patrolMode, 'BackgroundColor', [0.3 0.6 0.9], ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    uicontrol('Parent', controlPanel, 'Style', 'pushbutton', ...
        'String', '💊 DELIVER MED', 'Position', [15 235 130 35], ...
        'Callback', @deliverMedication, 'BackgroundColor', [0.9 0.9 0.3], ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    uicontrol('Parent', controlPanel, 'Style', 'pushbutton', ...
        'String', '🚨 EMERGENCY', 'Position', [155 235 130 35], ...
        'Callback', @emergencyStop, 'BackgroundColor', [1.0 0.2 0.2], ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    uicontrol('Parent', controlPanel, 'Style', 'pushbutton', ...
        'String', '⚡ CHARGE', 'Position', [295 235 130 35], ...
        'Callback', @goToCharger, 'BackgroundColor', [1.0 0.8 0.0], ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    % Robot Status Lamp
    robotLamp = uicontrol('Parent', controlPanel, 'Style', 'text', ...
        'Position', [15 190 30 30], 'String', '●', ...
        'FontSize', 20, 'ForegroundColor', [1 0 0], ...
        'BackgroundColor', [0.94 0.94 0.94]);
    
    uicontrol('Parent', controlPanel, 'Style', 'text', ...
        'Position', [55 195 80 20], 'String', 'Robot Status', ...
        'FontWeight', 'bold', 'FontSize', 9);
    
    % Battery Display
    batteryText = uicontrol('Parent', controlPanel, 'Style', 'text', ...
        'Position', [15 160 270 25], 'String', '🔋 Battery: 100%', ...
        'FontSize', 11, 'FontWeight', 'bold', ...
        'BackgroundColor', [0.9 1.0 0.9], 'HorizontalAlignment', 'center');
    
    % Speed Control
    uicontrol('Parent', controlPanel, 'Style', 'text', ...
        'Position', [15 130 100 20], 'String', 'Robot Speed:', ...
        'FontWeight', 'bold');
    
    speedSlider = uicontrol('Parent', controlPanel, 'Style', 'slider', ...
        'Position', [15 110 270 20], 'Min', 0.1, 'Max', 2.0, 'Value', 0.5, ...
        'Callback', @adjustSpeed);
    
    speedLabel = uicontrol('Parent', controlPanel, 'Style', 'text', ...
        'Position', [295 130 50 20], 'String', '0.5', ...
        'FontWeight', 'bold', 'FontSize', 10);
    
    % Status Log
    uicontrol('Parent', controlPanel, 'Style', 'text', ...
        'Position', [15 85 100 20], 'String', 'Activity Log:', ...
        'FontWeight', 'bold');
    
    statusLog = uicontrol('Parent', controlPanel, 'Style', 'listbox', ...
        'Position', [15 15 420 65], 'Max', 2, 'Min', 0, ...
        'String', {'[System] Healthcare Robot Ready'});
    
    % ============ PATIENT STATUS DISPLAYS ============
    % Patient Info
    patientNameText = uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 270 200 25], 'String', 'Patient: John Smith', ...
        'FontSize', 12, 'FontWeight', 'bold', ...
        'HorizontalAlignment', 'left');
    
    patientRoomText = uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 245 200 25], 'String', 'Room: 302 | ID: P001', ...
        'FontSize', 11, 'HorizontalAlignment', 'left');
    
    % Heart Rate
    uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 205 100 20], 'String', 'Heart Rate:', 'FontWeight', 'bold');
    hrDisplay = uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [120 200 150 30], 'String', '72 BPM ✓', ...
        'FontSize', 14, 'FontWeight', 'bold', ...
        'ForegroundColor', [0 0.5 0], 'BackgroundColor', [0.9 1 0.9]);
    
    % Blood Pressure
    uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 170 100 20], 'String', 'Blood Pressure:', 'FontWeight', 'bold');
    bpDisplay = uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [120 165 150 30], 'String', '120/80 ✓', ...
        'FontSize', 14, 'FontWeight', 'bold', ...
        'ForegroundColor', [0 0.5 0], 'BackgroundColor', [0.9 1 0.9]);
    
    % Temperature
    uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 135 100 20], 'String', 'Temperature:', 'FontWeight', 'bold');
    tempDisplay = uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [120 130 150 30], 'String', '37.0°C ✓', ...
        'FontSize', 14, 'FontWeight', 'bold', ...
        'ForegroundColor', [0 0.5 0], 'BackgroundColor', [0.9 1 0.9]);
    
    % Oxygen Level
    uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 100 100 20], 'String', 'Oxygen Level:', 'FontWeight', 'bold');
    o2Display = uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [120 95 150 30], 'String', '98% ✓', ...
        'FontSize', 14, 'FontWeight', 'bold', ...
        'ForegroundColor', [0 0.5 0], 'BackgroundColor', [0.9 1 0.9]);
    
    % Medication Schedule
    uicontrol('Parent', statusPanel, 'Style', 'text', ...
        'Position', [15 65 200 25], 'String', '📋 Today''s Medication:', ...
        'FontSize', 11, 'FontWeight', 'bold');
    
    medTable = uitable('Parent', statusPanel, 'Position', [15 10 400 50], ...
        'ColumnName', {'Time', 'Medication', 'Dosage', 'Status'}, ...
        'Data', {'08:00', 'Aspirin', '100mg', '✅ Given'; ...
                 '12:00', 'Metformin', '500mg', '⏳ Pending'; ...
                 '20:00', 'Aspirin', '100mg', '⏳ Pending'}, ...
        'ColumnWidth', {60, 100, 80, 80});
    
    % ============ INITIALIZE ROBOT STATE ============
    robot = struct();
    robot.position = [10; 10];
    robot.angle = 0;
    robot.speed = 0.5;
    robot.isRunning = false;
    robot.battery = 100;
    robot.task = 'idle';
    robot.path = [];
    robot.pathIndex = 1;
    robot.patrolPoints = [3, 5; 3, 15; 15, 15; 15, 5];
    robot.patrolIndex = 1;
    
    % Hospital rooms
    rooms = struct();
    rooms.PatientRoom1 = [3, 5];
    rooms.PatientRoom2 = [3, 15];
    rooms.PatientRoom3 = [15, 15];
    rooms.NurseStation = [9, 9];
    rooms.Pharmacy = [15, 5];
    rooms.ChargingStation = [2, 2];
    
    % ============ DRAW INITIAL MAP ============
    drawMap();
    
    % ============ SETUP TIMER ============
    updateTimer = timer('ExecutionMode', 'fixedRate', ...
        'Period', 0.1, ...
        'BusyMode', 'drop', ...
        'TimerFcn', @updateRobot);
    
    % ============ CALLBACK FUNCTIONS ============
    function startRobot(~, ~)
        if robot.battery < 5
            updateLog('⚠️ Cannot start - Battery too low!');
            return;
        end
        
        robot.isRunning = true;
        robotLamp.ForegroundColor = [0 0.9 0];
        updateLog('▶ Robot Started');
        
        if strcmp(updateTimer.Running, 'off')
            start(updateTimer);
        end
    end
    
    function stopRobot(~, ~)
        robot.isRunning = false;
        robot.task = 'idle';
        robotLamp.ForegroundColor = [1 0 0];
        updateLog('⏹ Robot Stopped');
        
        if strcmp(updateTimer.Running, 'on')
            stop(updateTimer);
        end
    end
    
    function patrolMode(~, ~)
        if ~robot.isRunning
            startRobot();
        end
        robot.task = 'patrol';
        robot.patrolIndex = 1;
        robot.path = [];
        updateLog('🔄 Patrol Mode Activated');
    end
    
    function deliverMedication(~, ~)
        if ~robot.isRunning
            startRobot();
        end
        robot.task = 'deliver';
        robot.path = [];
        updateLog('💊 Medication Delivery Initiated');
    end
    
    function emergencyStop(~, ~)
        robot.isRunning = false;
        robot.task = 'emergency';
        robotLamp.ForegroundColor = [1 0 0];
        updateLog('🚨 EMERGENCY STOP! Alerting nurse station!');
        
        if strcmp(updateTimer.Running, 'on')
            stop(updateTimer);
        end
        
        % Flash effect
        for i = 1:6
            fig.Color = [1 0.8 0.8];
            pause(0.1);
            fig.Color = [0.94 0.94 0.94];
            pause(0.1);
        end
        
        msgbox('🚨 Emergency Alert!\nNurse station has been notified!\nRobot Location: (' ...
            + string(round(robot.position(1))) + ', ' + string(round(robot.position(2))) + ')', ...
            'EMERGENCY ALERT', 'warn');
    end
    
    function goToCharger(~, ~)
        if ~robot.isRunning
            startRobot();
        end
        robot.task = 'charging';
        robot.path = [];
        updateLog('⚡ Returning to Charging Station');
    end
    
    function adjustSpeed(~, ~)
        robot.speed = speedSlider.Value;
        speedLabel.String = sprintf('%.2f', robot.speed);
    end
    
    % ============ MAIN UPDATE LOOP ============
    function updateRobot(~, ~)
        if ~robot.isRunning
            return;
        end
        
        % Execute current task
        switch robot.task
            case 'patrol'
                runPatrol();
            case 'deliver'
                runDelivery();
            case 'charging'
                runCharging();
            case 'emergency'
                % Stay in place
            case 'idle'
                % Random movement
                if rand < 0.05
                    robot.angle = robot.angle + (rand-0.5)*pi/2;
                end
        end
        
        % Move robot
        if robot.isRunning && ~isempty(robot.path) && robot.pathIndex <= size(robot.path, 1)
            % Follow path
            target = robot.path(robot.pathIndex, :);
            direction = target - robot.position';
            distance = norm(direction);
            
            if distance < 0.3
                robot.pathIndex = robot.pathIndex + 1;
            else
                direction = direction / distance;
                robot.position = robot.position + robot.speed * 0.1 * direction';
                robot.angle = atan2(direction(2), direction(1));
            end
        elseif robot.isRunning && isempty(robot.path)
            % Random movement
            robot.position = robot.position + robot.speed * 0.1 * [cos(robot.angle); sin(robot.angle)];
        end
        
        % Check bounds
        robot.position = max(min(robot.position, 19), 1);
        
        % Update battery
        robot.battery = max(0, robot.battery - 0.02);
        
        % Update vital signs
        updateVitalSigns();
        
        % Redraw
        drawMap();
        updateBatteryDisplay();
        
        % Auto-charge if battery critically low
        if robot.battery < 15 && robot.task ~= 'charging' && robot.isRunning
            updateLog('⚠️ Battery Critically Low! Auto-Charging!');
            robot.task = 'charging';
            robot.path = [];
        end
    end
    
    function runPatrol()
        if isempty(robot.path)
            targetPoint = robot.patrolPoints(robot.patrolIndex, :);
            robot.path = straightLinePath(robot.position', targetPoint);
            robot.pathIndex = 1;
            updateLog(['📍 Patrolling to Checkpoint ' num2str(robot.patrolIndex)]);
        end
        
        % Check if reached checkpoint
        if robot.pathIndex > size(robot.path, 1)
            robot.patrolIndex = mod(robot.patrolIndex, size(robot.patrolPoints, 1)) + 1;
            robot.path = [];
            updateLog('✓ Checkpoint reached');
        end
    end
    
    function runDelivery()
        if isempty(robot.path)
            % First go to pharmacy
            target = rooms.Pharmacy;
            robot.path = straightLinePath(robot.position', target);
            robot.pathIndex = 1;
            updateLog('📦 Collecting medication from pharmacy');
        elseif robot.pathIndex > size(robot.path, 1) && robot.position(1,1) < 14
            % At pharmacy, now go to patient room
            target = rooms.PatientRoom1;
            robot.path = straightLinePath(robot.position', target);
            robot.pathIndex = 1;
            updateLog('💊 Delivering to Patient Room 1');
        elseif robot.pathIndex > size(robot.path, 1)
            % Delivery complete
            robot.task = 'idle';
            robot.path = [];
            updateLog('✅ Medication Delivered Successfully');
        end
    end
    
    function runCharging()
        if isempty(robot.path)
            target = rooms.ChargingStation;
            robot.path = straightLinePath(robot.position', target);
            robot.pathIndex = 1;
            updateLog('⚡ Navigating to Charging Station');
        elseif robot.pathIndex > size(robot.path, 1)
            % At charging station
            robot.battery = min(100, robot.battery + 2);
            robot.isRunning = false;  % Stay at station
            if robot.battery >= 100
                robot.task = 'idle';
                updateLog('✅ Charging Complete - Ready');
            else
                updateLog(['⚡ Charging: ' num2str(round(robot.battery)) '%']);
            end
        end
    end
    
    function path = straightLinePath(start, goal)
        % Simple linear interpolation path
        numPoints = 20;
        t = linspace(0, 1, numPoints)';
        path = start + t .* (goal - start);
    end
    
    function updateVitalSigns()
        % Simulate changing vital signs
        hr = 72 + randn * 3;
        bp_sys = 120 + randn * 5;
        bp_dia = 80 + randn * 3;
        temp = 37.0 + randn * 0.2;
        o2 = 98 + randn * 0.5;
        
        % Update displays with color coding
        hrStatus = '✓'; hrColor = [0 0.5 0]; hrBg = [0.9 1 0.9];
        if hr > 100 || hr < 60
            hrStatus = '⚠'; hrColor = [1 0 0]; hrBg = [1 0.9 0.9];
        end
        
        bp_sysStatus = '✓'; bpColor = [0 0.5 0]; bpBg = [0.9 1 0.9];
        if bp_sys > 140 || bp_sys < 90
            bp_sysStatus = '⚠'; bpColor = [1 0 0]; bpBg = [1 0.9 0.9];
        end
        
        tempStatus = '✓'; tempColor = [0 0.5 0]; tempBg = [0.9 1 0.9];
        if temp > 38 || temp < 36.1
            tempStatus = '⚠'; tempColor = [1 0 0]; tempBg = [1 0.9 0.9];
        end
        
        o2Status = '✓'; o2Color = [0 0.5 0]; o2Bg = [0.9 1 0.9];
        if o2 < 95
            o2Status = '⚠'; o2Color = [1 0 0]; o2Bg = [1 0.9 0.9];
        end
        
        % Update displays
        hrDisplay.String = sprintf('%d BPM %s', round(hr), hrStatus);
        hrDisplay.ForegroundColor = hrColor;
        hrDisplay.BackgroundColor = hrBg;
        
        bpDisplay.String = sprintf('%d/%d %s', round(bp_sys), round(bp_dia), bp_sysStatus);
        bpDisplay.ForegroundColor = bpColor;
        bpDisplay.BackgroundColor = bpBg;
        
        tempDisplay.String = sprintf('%.1f°C %s', temp, tempStatus);
        tempDisplay.ForegroundColor = tempColor;
        tempDisplay.BackgroundColor = tempBg;
        
        o2Display.String = sprintf('%d%% %s', round(o2), o2Status);
        o2Display.ForegroundColor = o2Color;
        o2Display.BackgroundColor = o2Bg;
    end
    
    function updateBatteryDisplay()
        batLevel = round(robot.battery);
        if batLevel > 50
            bgColor = [0.9 1.0 0.9];
        elseif batLevel > 20
            bgColor = [1.0 1.0 0.7];
        else
            bgColor = [1.0 0.8 0.8];
        end
        batteryText.String = sprintf('🔋 Battery: %d%%', batLevel);
        batteryText.BackgroundColor = bgColor;
    end
    
    function updateLog(message)
        timestamp = datestr(now, 'HH:MM:SS');
        currentLogs = statusLog.String;
        newLog = sprintf('[%s] %s', timestamp, message);
        currentLogs{end+1} = newLog;
        if length(currentLogs) > 50
            currentLogs = currentLogs(end-49:end);
        end
        statusLog.String = currentLogs;
        statusLog.Value = length(currentLogs);
    end
    
    function drawMap()
        cla(mapAxes);
        hold(mapAxes, 'on');
        
        % Draw hospital grid
        for i = 0:2:20
            plot(mapAxes, [i i], [0 20], 'Color', [0.85 0.85 0.85], 'LineWidth', 0.5);
            plot(mapAxes, [0 20], [i i], 'Color', [0.85 0.85 0.85], 'LineWidth', 0.5);
        end
        
        % Draw rooms
        roomNames = fieldnames(rooms);
        roomColors = [0.3 0.7 0.9; 0.3 0.7 0.9; 0.3 0.7 0.9; 0.9 0.4 0.4; 0.9 0.7 0.3; 1.0 0.8 0.0];
        
        for i = 1:length(roomNames)
            pos = rooms.(roomNames{i});
            plot(mapAxes, pos(1), pos(2), 's', 'MarkerSize', 25, ...
                'MarkerFaceColor', roomColors(i,:), ...
                'MarkerEdgeColor', 'k', 'LineWidth', 2);
            
            % Room labels
            labelText = strrep(roomNames{i}, '_', ' ');
            if i <= 3
                labelText = [labelText ' 🛏'];
            end
            text(mapAxes, pos(1), pos(2)-0.6, labelText, ...
                'HorizontalAlignment', 'center', 'FontSize', 8, ...
                'FontWeight', 'bold');
        end
        
        % Draw path if exists
        if ~isempty(robot.path) && robot.pathIndex <= size(robot.path, 1)
            plot(mapAxes, robot.path(robot.pathIndex:end, 1), ...
                robot.path(robot.pathIndex:end, 2), ...
                'g--', 'LineWidth', 2);
        end
        
        % Draw robot
        plot(mapAxes, robot.position(1), robot.position(2), 'ro', ...
            'MarkerSize', 12, 'MarkerFaceColor', 'r', 'LineWidth', 2);
        
        % Robot orientation
        arrowLen = 1.5;
        arrowEnd = robot.position + arrowLen * [cos(robot.angle); sin(robot.angle)];
        plot(mapAxes, [robot.position(1), arrowEnd(1)], ...
            [robot.position(2), arrowEnd(2)], 'r-', 'LineWidth', 2.5);
        
        % Robot sensor range
        viscircles(mapAxes, robot.position', 2, 'Color', [1 0 0 0.1], ...
            'LineWidth', 1, 'LineStyle', '--');
        
        xlim(mapAxes, [0 20]);
        ylim(mapAxes, [0 20]);
        set(mapAxes, 'XTick', 0:2:20, 'YTick', 0:2:20);
        title(mapAxes, sprintf('Healthcare Robot | Task: %s | Speed: %.1f m/s', ...
            upper(robot.task), robot.speed));
        xlabel(mapAxes, 'X Position (meters)');
        ylabel(mapAxes, 'Y Position (meters)');
        grid(mapAxes, 'on');
        hold(mapAxes, 'off');
    end
    
    % ============ CLEANUP ============
    function cleanupFigure(~, ~)
        if ~isempty(updateTimer) && isvalid(updateTimer)
            if strcmp(updateTimer.Running, 'on')
                stop(updateTimer);
            end
            delete(updateTimer);
        end
        delete(fig);
    end
    
    set(fig, 'CloseRequestFcn', @cleanupFigure);
    
    fprintf('\n========================================\n');
    fprintf('🏥 Healthcare Robot System Ready!\n');
    fprintf('========================================\n');
    fprintf('▶ Click "START ROBOT" to begin simulation\n');
    fprintf('🔄 Click "PATROL MODE" for autonomous patrolling\n');
    fprintf('💊 Click "DELIVER MED" for medication delivery\n');
    fprintf('🚨 Click "EMERGENCY" to test emergency response\n');
    fprintf('⚡ Click "CHARGE" to return to charging station\n');
    fprintf('========================================\n\n');
end
