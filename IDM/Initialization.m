function vehicleXcoord = Initialization(vehicleLength, minimumGap, stopLine, numberOfVehicles)
    % Initialization of vehicle positions along the road
    %
    % INPUTS
    % vehicleLength
    % Minimum Gap - Min. gap between consecutive vehicles (m)
    % stopLine
    % numberOfVehicles
    %
    % OUTPUT
    % vehicleXcoord - Update X-coord of vehicle

    % Calculate spacing between vehicles
    spacing = vehicleLength + minimumGap; % It is the distance headway

    % Compute X-coordinates for all vehicles
    vehicleXcoord = stopLine - (0:(numberOfVehicles-1))' * spacing;
end