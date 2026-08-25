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
vehicleHeadway = zeros(numVehicles,1); %Store vehicle headway (sec)

for index = 1:numVehicles

    % Generate a random number for vehicle type assignment
    randomValue = rand;
    randomValues(index) = randomValue; %store the generated random value

    % Determine whether the vehicle is a car or not
    isCar = randomValue <= carComposition;
    if isCar
        vehicleTypeList(index) = "Car"; %Assign vehicle type as car
        selectedDimensions = carDimensions; %Assign car dimensions
    else
        vehicleTypeList(index) = "Truck"; %Assign vehicle type as truck
        selectedDimensions = truckDimensions; %Assign truck dimensions
    end
    % Extract and store vehicle dimension
    vehicleLength(index) = selectedDimensions(1); %Store vehicle length
    vehicleWidth(index) = selectedDimensions(2); %Store vehicle width

    % Generate vehicle headway using exponential distribution
    vehicleHeadway(index) = -log(rand)/meanArrival; %Time headway between vehicles
end
%%----------------------------------------------------------------------------------
%%----------------------------------------------------------------------------------
randomValues = round(randomValues,3);
vehicleHeadway = round(vehicleHeadway,3);
%%----------------------------------------------------------------------------------
%%----------------------------------------------------------------------------------
% Combine all generated data into a table
vehicleDataTable = table(vehicleID, randomValues, vehicleTypeList, ...
    vehicleLength, vehicleWidth, vehicleHeadway, ...
    'VariableNames', {'vehicleID','RandomValue','VehicleType','Lengthg','Width','Headway'})

%%----------------------------------------------------------------------------------
%%----------------------------------------------------------------------------------
% Export the data to an Excel file
%%----------------------------------------------------------------------------------
writetable(vehicleDataTable, 'vehicleData.xlsx'); %Save the table to Excel file