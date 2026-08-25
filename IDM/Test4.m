roadLength = 878;
roadWidth = 3.5;

scenario = drivingScenario;
roadCenter = [0,0; roadLength, 0];
road(scenario, roadCenter, roadWidth);
plot(scenario,"Centerline",'on');

vehicleLength = 5;
vehicleWidth = 3;
numberOfVehicles = 20;
stopLine = 138;
timeStep = 0.1;
totalTime = 120;
minimumGap = 2;

% IDM Parameters
desiredSpeed = 15;
accExponent = 4;
maxAcc = 1;
comfDeceleration = 1.5;
desTimeGap = 1;

vehicleSpeed = zeros(numberOfVehicles,1);
vehicleAcc = zeros(numberOfVehicles,1);

vehicleXCoord = initial(vehicleLength, minimumGap, stopLine, numberOfVehicles);

% Stats
timeStat = [];
gapStat = [];
speedStat = [];
accStat = [];

refTime = 0;
while refTime <= totalTime
    [timeStat, gapStat, speedStat, accStat] = trafficStats(timeStat, gapStat, speedStat, accStat,...
        vehicleXCoord, vehicleLength, roadLength, vehicleSpeed, vehicleAcc, refTime);

    [vehicleXCoord, vehicleSpeed, vehicleAcc] = IDM(vehicleXCoord, vehicleSpeed, desiredSpeed, accExponent, maxAcc, comfDeceleration, minimumGap,...
        numberOfVehicles, roadLength, vehicleLength, timeStep, desTimeGap);

    visual(vehicleXCoord, vehicleLength, vehicleWidth, numberOfVehicles);

    refTime = refTime + timeStep;
end

plotf(timeStat, gapStat, speedStat, accStat);

function vehicleXCoord = initial(vehicleLength, minimumGap, stopLine, numberOfVehicles)
    spacing = vehicleLength + minimumGap;

    vehicleXCoord = stopLine - (0:numberOfVehicles-1)' * spacing;
end

function [vehicleXCoord, vehicleSpeed, vehicleAcc] = IDM(vehicleXCoord, vehicleSpeed, desiredSpeed, accExponent,maxAcc, comfDeceleration, minimumGap,...
        numberOfVehicles, roadLength, vehicleLength, timeStep, desTimeGap)
    ACC = zeros(numberOfVehicles,1);

    % Relative Speed & Distance Gap
    relativeSpeed = [vehicleSpeed(1); diff(vehicleSpeed)];

    distanceGap = [(roadLength - vehicleXCoord(1)); vehicleXCoord(1:end-1) - vehicleLength - vehicleXCoord(2:end)];

    % Dynamic Term
    dynamicTerm = (vehicleSpeed .* relativeSpeed)./(2*sqrt(maxAcc*comfDeceleration));

    % Safe Distance
    safeDistance = vehicleSpeed .* desTimeGap;

    % Desired Distance
    desiredDistance = minimumGap + max(0, safeDistance + dynamicTerm);

    ACC = maxAcc * (1 - (vehicleSpeed/desiredSpeed).^accExponent - (desiredDistance ./ distanceGap).^2);

    % Update
    newSpeed = vehicleSpeed + ACC*timeStep;

    newSpeed(newSpeed<0)=0;

    vehicleAcc = (newSpeed - vehicleSpeed)/timeStep;

    vehicleXCoord = vehicleXCoord + ((newSpeed + vehicleSpeed)/2)*timeStep;

    vehicleSpeed = newSpeed;
end

function visual(vehicleXCoord, vehicleLength, vehicleWidth, numberOfVehicles)
    xPositions = vehicleXCoord - vehicleLength;
    yPositions = -vehicleWidth/2;

    for i=1:numberOfVehicles
        rectangle('Position',[xPositions(i), yPositions, vehicleLength, vehicleWidth],...
            'FaceColor',[1,1,0],'EdgeColor','none');
    end

    xlim([min(xPositions)-vehicleLength, max(vehicleXCoord)+vehicleLength]);
    ylim([-vehicleWidth, vehicleWidth]);

    grid on;
    xlabel('Road Length (m)');
    ylabel('Road Width (m)');

    pause(0.005);

    rectangles = findobj(gca,'Type','rectangle');
    delete(rectangles);
    hold on;
end

function [timeStat, gapStat, speedStat, accStat] = trafficStats(timeStat, gapStat, speedStat, accStat,...
        vehicleXCoord, vehicleLength, roadLength, vehicleSpeed, vehicleAcc, refTime)
    
    timeStat = [timeStat; refTime];

    vehicleIndices = [1,5,10,15,20];

    gaps = roadLength - vehicleXCoord(1);

    for i=2:numel(vehicleIndices)
        idx = vehicleIndices(i);
        prevIdx = idx - 1;
        gap = vehicleXCoord(prevIdx) - vehicleLength - vehicleXCoord(idx);
        gaps = [gaps, gap];
    end

    gapStat = [gapStat; gaps];

    speedStat = [speedStat; vehicleSpeed(vehicleIndices)'];

    accStat = [accStat; vehicleAcc(vehicleIndices)'];
end

function plotf(timeStat, gapStat, speedStat, accStat)
    %%-----------------------------------------------------------
    % Plots the gap, speed, and acceleration for selected vehicles
    % INPUTS
    % timeStat - Array of time observations
    % gapStat - Matrix of vehicle gaps (columns represent vehicles)
    % speedStat - Matrix of vehicle speeds (columns represent vehicles

    %% Plot 1: Vehicle Gaps
    figure(2); % Open new figure window
    plot(timeStat(:,1), gapStat(:,1), 'r',... % Plot Car 1
        timeStat(:,1), gapStat(:,2), 'g',... % Plot Car 5
        timeStat(:,1), gapStat(:,3), 'b',... % Plot Car 10
        timeStat(:,1), gapStat(:,4), 'c',... % Plot Car 15
        timeStat(:,1), gapStat(:,5), 'm'); % Plot Car 20
    xlabel('Time (s)'); % Label x-axis
    ylabel('Gap (m)'); % Label y-axis
    ylim([0 35]); % Set y-axis limits
    legend('Car 1', 'Car 5', 'Car 10', 'Car 15', 'Car 20'); % Add legend
    title('Gap of Vehicles Over Time'); % Add title

    %% Plot 2: Vehicle Speeds
    figure(3); % Open new figure window
    plot(timeStat(:,1), speedStat(:,1), 'r',... % Plot Car 1
        timeStat(:,1), speedStat(:,2), 'g',... % Plot Car 5
        timeStat(:,1), speedStat(:,3), 'b',... % Plot Car 10
        timeStat(:,1), speedStat(:,4), 'c',... % Plot Car 15
        timeStat(:,1), speedStat(:,5), 'm'); % Plot Car 20
    xlabel('Time (s)'); % Label x-axis
    ylabel('Speed (m/s)'); % Label y-axis
    ylim([0 15]); % Set y-axis limits
    legend('Car 1', 'Car 5', 'Car 10', 'Car 15', 'Car 20'); % Add legend
    title('Speed of Vehicles Over Time'); % Add title

    %% Plot 3: Vehicle Acceleration
    figure(4); % Open new figure window
    plot(timeStat(:,1), accStat(:,1), 'r',... % Plot Car 1
        timeStat(:,1), accStat(:,2), 'g',... % Plot Car 5
        timeStat(:,1), accStat(:,3), 'b',... % Plot Car 10
        timeStat(:,1), accStat(:,4), 'c',... % Plot Car 15
        timeStat(:,1), accStat(:,5), 'm'); % Plot Car 20
    xlabel('Time (s)'); % Label x-axis
    ylabel('Acceleration (m/s^2)'); % Label y-axis
    ylim([-3 3]); % Set y-axis limits
    legend('Car 1', 'Car 5', 'Car 10', 'Car 15', 'Car 20'); % Add legend
    title('Acceleration of Vehicles Over Time'); % Add title

end
