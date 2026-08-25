clc;
clear;
rng('default'); %Set random number generator for reproducibility
%--------------------------------------------------
% Defining Input Parameters
%--------------------------------------------------
volume = 1000; %vehicles per hour
carComposition = 0.8; %proportion of cars
% Define vehicle dimensions [length, width] in meters
carDimensions = [5, 2]; %Car: length = 5 m, width = 2 m
truckDimensions = [8, 2.5]; %Truck: length = 8 m, width = 2.5 m
%--------------------------------------------------
% Desired speed distribution parameters (in m/s)
%--------------------------------------------------
carDesiredSpeedMean = 16.67; %Mean desired speed of car (m/s)
carDesiredSpeedStdDev = 2.78; %Standard deviation desired speed of car (m/s)
truckDesiredSpeedMean = 11.11; %Mean desired speed of truck (m/s)
truckDesiredSpeedStdDev = 2.78; %Standard deviation desired speed of truck (m/s)
%--------------------------------------------------
% Vehicle generation and initialisation
%--------------------------------------------------
meanArrival = volume/3600; %mean arrival rate
%--------------------------------------------------
% Preallocate memory for storing vehicle data
%--------------------------------------------------
numVehicles = 100; %Total number of vehicles
vehicleID = (1:numVehicles)'; %vehicle index
randomValues = zeros(numVehicles,1); %Store random values used for vehicle type selection
vehicleTypeList = strings(numVehicles,1); %Store vehicle type ('Car' or 'Truck')
vehicleLength = zeros(numVehicles,1); %Store vehicle length (m)
vehicleWidth = zeros(numVehicles,1); %Store vehicle width (m)
vehicleHeadway = zeros(numVehicles,1); %Store vehicle headway (seconds)
desiredSpeed = zeros(numVehicles,1); %Store desired speed of each vehicle (m/s)

for index = 1:numVehicles
    % Generate a random number for vehicle type assignment
    randomValue = rand;
    randomValues(index) = randomValue; %store the generated random value
    % Determine whether the vehicle is a car or not
    isCar = randomValue <= carComposition;
    if isCar
        vehicleTypeList(index) = "Car"; %Assign vehicle type as car
        selectedDimensions = carDimensions; %Assign car dimensions
        % Assign desired speed distribution parameters for the selected
        % vehicle type (Car)
        selectedSpeedMean = carDesiredSpeedMean;
        selectedSpeedStdDev = carDesiredSpeedStdDev;
    else
        vehicleTypeList(index) = "Truck"; %Assign vehicle type as truck
        selectedDimensions = truckDimensions; %Assign truck dimensions
        % Assign desired speed distribution parameters for the selected
        % vehicle type (Truck)
        selectedSpeedMean = truckDesiredSpeedMean;
        selectedSpeedStdDev = truckDesiredSpeedStdDev;
    end
    % Extract and store vehicle dimension
    vehicleLength(index) = selectedDimensions(1); %Store vehicle length
    vehicleWidth(index) = selectedDimensions(2); %Store vehicle width
    % Generate vehicle headway using exponential distribution
    vehicleHeadway(index) = -log(rand)/meanArrival; %Time headway between vehicles
    % Generate desired speed
    desiredSpeed(index) = generateDesiredSpeed(selectedSpeedMean, selectedSpeedStdDev);
end

%%----------------------------------------------------------------------------------
%%----------------------------------------------------------------------------------
randomValues = round(randomValues,3); %Round to 3 decimal places
vehicleHeadway = round(vehicleHeadway,3); %Round to 3 decimal places
desiredSpeed = round(desiredSpeed,3); %Round to 3 decimal places
%%----------------------------------------------------------------------------------
%%----------------------------------------------------------------------------------

% Combine all generated data into a table (ADDED COMMA HERE)
vehicleDataTable = table(vehicleID, randomValues, vehicleTypeList, ...
    vehicleLength, vehicleWidth, vehicleHeadway, desiredSpeed, ...
    'VariableNames', {'vehicleID','RandomValue','VehicleType','Length','Width','Headway','DesiredSpeed'});

%%----------------------------------------------------------------------------------
%%----------------------------------------------------------------------------------
% Export the data to an Excel file
%%----------------------------------------------------------------------------------
writetable(vehicleDataTable, 'VehicleData.xlsx'); %Save the table to Excel file

% MOVED THE DISP STATEMENT HERE
disp('Data successfully written to VehicleData.xlsx');

%--------------------------------------------------
% Helper Functions (MUST BE AT THE END OF THE FILE)
%--------------------------------------------------
function desiredSpeed = generateDesiredSpeed(speedMean, speedStdDev)
%--------------------------------------------------
% Generate desired speed using a truncated normal distribution
%--------------------------------------------------
% Inputs:
% speedMean - Mean desired speed (m/s)
% speedStdDev - Standard deviation of desired speed (m/s)
%
% Outputs:
% desiredSpeed - Generated speed within [mean-std, mean+std]
    desiredSpeed = -1; %Initialisation
    % Repeat until speed lies within the acceptable range
    while desiredSpeed < (speedMean - speedStdDev) || ...
            desiredSpeed > (speedMean + speedStdDev)
        % Generate two uniform random numbers
        u1 = rand;
        u2 = rand;
        % Box-Muller transform to generate standard normal variable
        standardNormalValue = sqrt(-2*log(u1))*cos(2*pi()*u2);
        % Convert to normal distribution with given mean and std deviation
        desiredSpeed = speedMean + speedStdDev * standardNormalValue;
    end
end