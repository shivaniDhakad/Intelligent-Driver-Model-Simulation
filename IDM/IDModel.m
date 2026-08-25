function [vehicleXcoord, vehicleSpeed, vehicleAcc] = IDModel(vehicleXcoord, vehicleSpeed, desiredSpeed, accExponent, maxAcceleration, comDeceleration, desTimeGap, minimumGap, numberOfVehicles, roadLength, vehicleLength, timeStep)
    %%--------------------------------------
    % IDModel();
    % This function simulates the behavior of the vehicles based on the
    % Intelligent Driver Model (IDM)
    % Preallocate array for acceleration
    ACC = zeros(numberOfVehicles,1);

    %% Step 1: Compute relative speed and distance gap for each vehicle
    %----------------------------------------------------------------------
    % Compute relative speed:
    % - First vehicle has no leading vehicle, so relative speed is its own
    % speed
    % - For other vehicles, it is the difference of the speeds of the
    % follower and the leader vehicle
    relativeSpeed = [vehicleSpeed(1); diff(vehicleSpeed)];
    
    % Compute the distance gap
    % - For the first vehicle, the gap is the distance to the road end
    % - For others, the gap is the distance to the leading vehicle minus
    % its length
    distanceGap = [roadLength - vehicleXcoord(1); ...
        vehicleXcoord(1:end-1) - vehicleLength - vehicleXcoord(2:end)];
    %% Step 2: Calculate dynamic term, safe distance, and desired distance
    %----------------------------------------------------------------------

    % Dynamic Term accounts for the influence of relative speed
    dynamicTerm = (vehicleSpeed .* relativeSpeed) ./ (2 * sqrt(maxAcceleration * comDeceleration));

    % Safe Distance is based on the vehicle's speed and desired time gap
    safeDistance = vehicleSpeed .* desTimeGap;

    % Desired Distance combines the minimum gap, safe distance and dynamic
    % term
    desiredDistance = minimumGap + max(0, safeDistance + dynamicTerm);

    %% Step 3: Calculate acceleration for each vehicle
    %----------------------------------------------------------------------
    % - First term ensures acceleration towards the desired sped
    % - Second term ensures deceleration to maintain a safe gap to the
    % leading vehicle
    ACC = maxAcceleration * (1 - (vehicleSpeed / desiredSpeed).^accExponent - (desiredDistance ./ distanceGap).^2);

    %% Step 4: Update vehicle speeds and acceleration
    %----------------------------------------------------------------------
    % Compute new speeds based on the current speed, acceleration and time
    % step
    newSpeed = vehicleSpeed + ACC * timeStep;

    % Ensure speeds are non-negative (vehicles can't reverse)
    newSpeed(newSpeed < 0) = 0;

    % Update acceleration based on the change in speed
    vehicleAcc = (newSpeed - vehicleSpeed) / timeStep;

    %% Step 5: Update vehicle positions
    %----------------------------------------------------------------------
    % Update vehicle positions using the avg. speed during the time step
    vehicleXcoord = vehicleXcoord + ((newSpeed + vehicleSpeed) / 2) * timeStep;

    % Update vehicle speeds to the newly computed values
    vehicleSpeed = newSpeed;
    
end