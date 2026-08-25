%% Load Traffic Data
trafficData = 'leader_follower1.xlsx'; % Input file
rawData = readtable(trafficData); % Read data as a table
smoothingTime = 0.7; % Smoothing parameter (tau)
deltat = 0.1; % Time step for numerical differentiation

% Convert table to array for numerical operations
rawData = table2array(rawData);

%% Define Leader and Follower Indices
startLeader = 1;
startFollower = 1;

endLeader = size(rawData, 1); % Last row index for leader data
endFollower = find(isnan(rawData(:,3)),1) - 1; % Last valid row index for follower data

%% Compute Speed & Acceleration of Leader
% Central Difference formula for numerical differentiation
% Speed = (x_{i+1} - x_{i-1})/(2*deltat)
% Acceleration = (x_{i+1} - 2*x_i + x_{i-1})/(deltat^2)

rawspeedLeader = (rawData(startLeader+2:endLeader,2) - rawData(startLeader:endLeader-2,2))/(2*deltat);
rawaccelerationLeader = (rawData(startLeader+2:endLeader,2) - 2*rawData(startLeader+1:endLeader-1,2) + rawData(startLeader:endLeader-2,2))/(deltat^2);

% Construct leader trajectory matrix: [Time, Position, Speed, Acceleration]
trajectoryLeader = [rawData(2:end-1,1), rawData(2:end-1,2), rawspeedLeader, rawaccelerationLeader]; % Starts from 2 as speed is calculated from 2

%% Compute Speed & Acceleration of Follower
rawspeedFollower = (rawData(startFollower+2:endFollower, 4) - rawData(startFollower:endFollower-2,4))/(2*deltat);
rawaccelerationFollower = (rawData(startFollower+2:endFollower, 4) - 2*rawData(startFollower+1:endFollower-1, 4) + rawData(startFollower:endFollower-2, 4))/(deltat^2);

% Construct follower trajectory matrix: [Time, Position, Speed, Acceleration]
trajectoryFollower = [rawData(2:endFollower-1, 3), rawData(2:endFollower-1, 4), rawspeedFollower, rawaccelerationFollower];

%% Plotting of Graphs of the Leader
% Plotting of Position v/s Time of Leader
figure(1);
plot(trajectoryLeader(:,1), trajectoryLeader(:,2));
xlabel('Time (s)');
ylabel('Position (m)');
title('Leader Position');
legend('Raw Data');

% Plotting of Speed v/s Time of Leader
figure(2);
plot(trajectoryLeader(:,1), trajectoryLeader(:,3));
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Leader Speed');
legend('Raw Data');

% Plotting of Acceleration v/s Time of Leader
figure(3);
plot(trajectoryLeader(:,1), trajectoryLeader(:,4));
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Leader Acceleration');
legend('Raw Data');
ylim([-10, 10]);

%% Plotting of Graphs of the Follower
% Plotting of Position v/s Time of Follower
figure(4);
plot(trajectoryFollower(:,1), trajectoryFollower(:,2));
xlabel('Time (s)');
ylabel('Position (m)');
title('Follower Position');
legend('Raw Data');

% Plotting of Speed v/s Time of Follower
figure(5);
plot(trajectoryFollower(:,1), trajectoryFollower(:,3));
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Follower Speed');
legend('Raw Data');

% Plotting of Acceleration v/s Time of Follower
figure(6);
plot(trajectoryFollower(:,1), trajectoryFollower(:,4));
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Follower Acceleration');
legend('Raw Data');
ylim([-10, 10]);

%% Exponential Smoothing
% Apply exponential smoothing to the leader's position data
leaderPosition = exponentialSmoothing(rawData(startLeader:endLeader, 2), deltat, smoothingTime, startLeader, endLeader);

leaderPosition = leaderPosition(2:end-1); % remove the 1st and last element as they are 0
leaderTime = rawData(2:endLeader-1,1); % Extract corresponding time vector

speedLeader = (leaderPosition(3:end) - leaderPosition(1:end-2))/(2*deltat);
accelerationLeader = (leaderPosition(3:end) - 2*leaderPosition(2:end-1)+leaderPosition(1:end-2))/(deltat^2);

smoothedTrajectoryLeader = [leaderTime(2:end-1), leaderPosition(2:end-1), speedLeader, accelerationLeader];

figure(7);
hold on
plot(trajectoryLeader(:,1), trajectoryLeader(:,2));
plot(smoothedTrajectoryLeader(:,1), smoothedTrajectoryLeader(:,2));
xlabel('Time (s)');
ylabel('Position (m)');
title('Leader Position');
legend('Raw Data', 'Smoothed Data');
hold off;

% Plotting of Smoothed Speed v/s Time of Leader
figure(8);
hold on;
plot(trajectoryLeader(:,1), trajectoryLeader(:,3));
plot(smoothedTrajectoryLeader(:,1), smoothedTrajectoryLeader(:,3));
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Smoothed Leader Speed');
legend('Raw Data','Smoothed Data');
hold off;

% Plotting of Smoothed Acceleration v/s Time of Leader
figure(9);
hold on;
plot(trajectoryLeader(:,1), trajectoryLeader(:,4));
plot(smoothedTrajectoryLeader(:,1), smoothedTrajectoryLeader(:,4));
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Smoothed Leader Acceleration');
legend('Raw Data', 'Smoothed Data');
ylim([-10, 10]);
hold off;

% Apply exponential smoothing to the follower's position data
followerPosition = exponentialSmoothing(rawData(startFollower:endFollower, 4), deltat, smoothingTime, startFollower, endFollower);

followerPosition = followerPosition(2:end-1); % remove the 1st and last element as they are 0
followerTime = rawData(2:endFollower-1,3); % Extract corresponding time vector

speedFollower = (followerPosition(3:end) - followerPosition(1:end-2))/(2*deltat);
accelerationFollower = (followerPosition(3:end) - 2*followerPosition(2:end-1)+followerPosition(1:end-2))/(deltat^2);

smoothedTrajectoryFollower = [followerTime(2:end-1), followerPosition(2:end-1), speedFollower, accelerationFollower];

figure(10);
hold on
plot(trajectoryFollower(:,1), trajectoryFollower(:,2));
plot(smoothedTrajectoryFollower(:,1), smoothedTrajectoryFollower(:,2));
xlabel('Time (s)');
ylabel('Position (m)');
title('Follower Position');
legend('Raw Data', 'Smoothed Data');
hold off;

% Plotting of Smoothed Speed v/s Time of Leader
figure(11);
hold on;
plot(trajectoryFollower(:,1), trajectoryFollower(:,3));
plot(smoothedTrajectoryFollower(:,1), smoothedTrajectoryFollower(:,3));
xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Smoothed Follower Speed');
legend('Raw Data','Smoothed Data');
hold off;

% Plotting of Smoothed Acceleration v/s Time of Leader
figure(12);
hold on;
plot(trajectoryFollower(:,1), trajectoryFollower(:,4));
plot(smoothedTrajectoryFollower(:,1), smoothedTrajectoryFollower(:,4));
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Smoothed Follower Acceleration');
legend('Raw Data', 'Smoothed Data');
ylim([-10, 10]);
hold off;