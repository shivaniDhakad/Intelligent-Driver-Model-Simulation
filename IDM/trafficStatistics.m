function [timeStat, gapStat, speedStat, accStat] = trafficStatistics(timeStat, gapStat, speedStat, ...
                                                    accStat, vehicleXcoord, vehicleLength, ...
                                                    roadLength, vehicleSpeed, vehicleAcc, refTime)
    % INPUTS:
    % timeStat
    % gapStat
    % speedStat
    % accStat
    % vehicleXcoord
    % vehicleLength
    % roadLength
    % vehicleSpeed
    % vehicleAcc
    % refTime
    % OUTPUTS:
    % timeStat - Updated array with the new observation time
    % gapStat - Updated matrix with new gaps b/w vehicles
    % speedStat - Updated matrix with new speeds of vehicles
    % accStat - Updated matrix with new accelerations of vehicles
    %%------------------------------------------------------------------

    % Append the current time to the time statistics array
    timeStat = [timeStat; refTime];

    % Define the indices of vehicles for which statistics are collected
    % These indices correspond to specific vehicles in the simulation
    vehicleIndices = [1, 5, 10, 15, 20];

    % Initialize to store gaps b/w vehicles
    % Calculate gap for the first vehicle
    gaps = roadLength - vehicleXcoord(1);

    % Loop through the selected vehicle indices (starting from the second)
    % Calculate gaps b/w the current vehicle and the one ahead
    for i = 2:numel(vehicleIndices) 
        idx = vehicleIndices(i); % Current vehicle index
        prevIdx = idx - 1; % Previous vehicle index
        gap = vehicleXcoord(prevIdx)-... % X-coord of vehicle ahead (leader)
            vehicleLength - ... % Subtract vehicle length
            vehicleXcoord(idx); % Subtract current x-coord
        gaps = [gaps, gap]; % Append the calculated gap
    end

    % Append the calculated gaps to the gapStat matrix
    gapStat = [gapStat; gaps];

    % Collect the speeds of the selected vehicles and append them to the
    % speedStat matrix
    speedStat = [speedStat; vehicleSpeed(vehicleIndices)'];

    % Collect the speeds of the selected vehicles and append them to the
    % accStat matrix
    accStat = [accStat; vehicleAcc(vehicleIndices)'];
 end