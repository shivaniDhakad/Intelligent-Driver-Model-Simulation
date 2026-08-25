function plotFunction(timeStat, gapStat, speedStat, accStat)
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
