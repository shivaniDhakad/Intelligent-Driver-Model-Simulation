%% Parameters for Road
roadLength = 878; % Length of road in meters
roadWidth = 3.5; % Width of road in meters

% Uncomment the following block if road visualisation is needed:
scenario = drivingScenario; % Create a driving scenario
roadCenter = [0 0; roadLength 0]; % Define the road center points
road(scenario, roadCenter, roadWidth); % Create the road in the scenario
plot(scenario,'Centerline','on'); % Plot the road with center line
hold on;

%% Input Parameters
vehicleLength = 5; % Length of each vehicle in meters
vehicleWidth = 3; % Width of each vehicle in meters
numberOfVehicles = 20; % Total number of vehicles on the road
stopLine = 138; % Stop line position in meters
timeStep = 0.1; % Time step for simulation in seconds
totalTime = 120; % Total simulation duration in seconds
minimumGap = 2; % Minimum Gap between vehicles

%% Intelligent Driver Model (IDM) Parameters
desiredSpeed = 15; % Desired speed of vehicles in m/s
accExponent = 4; % Acceleration exponent for IDM Model
maxAcceleration = 1.0; % Maximum acceleration of vehicles in m/s^2
comDeceleration = 1.5; % Comfortable deceleration in m/s^2
desTimeGap = 1.0;% Desired time gap between vehicles in seconds

%% Initialization of Vehicle States
vehicleSpeed = zeros(numberOfVehicles,1); % Speed of Vehicles (Initialized to 0)
vehicleAcc = zeros(numberOfVehicles,1); % Acceleration of Vehicles (Initialized to 0)

% Initialize vehicle positions on the road
vehicleXcoord = Initialization(vehicleLength, minimumGap, stopLine, numberOfVehicles) % Front-bumper
%Visualization(vehicleXcoord, vehicleLength, vehicleWidth, numberOfVehicles)

%% Statistical Data Storage
timeStat = []; % Time history for statistical analysis (empty initially)
gapStat = []; % Gap history for statistical analysis (empty initially)
speedStat = []; % Speed history for statistical analysis (empty initially)
accStat = []; % Accelaeration history for statistical analysis (empty initially)

% Precompute total number of time steps to avoid recalculating in each
% iteration
% This calculates no. of iterations
refTime = 0;
% Loop through each time step
while refTime <= totalTime
    %% Step 1: Update traffic statistics
    % This function calculates the current traffic statistics like time,
    % gap, speed and acceleration
    % It takes current state of vehicles and updates the statistics arrays
    % (timeStat, gapStat, speedStat, accStat)
    [timeStat, gapStat, speedStat, accStat] = trafficStatistics(timeStat, gapStat, speedStat, ...
        accStat, vehicleXcoord, vehicleLength, ...
        roadLength, vehicleSpeed, vehicleAcc, refTime);

    %% Step 2: Update vehicle positions and speeds using the IDM model
    % This IDM model is applied to calculate new positions and speeds for
    % each vehicle
    % based on vehicle dynamics and the parameters
    % This function returns the updated vehicle positions and speeds
    [vehicleXcoord, vehicleSpeed, vehicleAcc] = IDModel(vehicleXcoord, vehicleSpeed, ...
        desiredSpeed, accExponent, maxAcceleration, ...
        comDeceleration, desTimeGap, minimumGap, numberOfVehicles, ...
        roadLength, vehicleLength, timeStep);

    %% Step 3: Visualisation of vehicle positions
    % Function to display the current state of the vehicle
    % It would visualise the positions and other attributes such as vehicle
    % lengths, vehicle widths, and number of vehicles
    Visualization(vehicleXcoord, vehicleLength, vehicleWidth, numberOfVehicles)

    refTime = refTime + timeStep; % Increment the reference time
end

plotFunction(timeStat, gapStat, speedStat, accStat);