function visualization(vehicleXcoord, vehicleLength, vehicleWidth, numberOfVehicles)
    % Visualise the vehicles on the road as rectangles efficiently
    %
    % INPUTS
    %
    % OUTPUT
    % None. The function directly creates and deletes a batch of rectangles
    % for visualisation
    % Precompute rectangle positions for all vehicles
    xPositions = vehicleXcoord - vehicleLength; % Bottom-left corner X; Back-bumper
    yPositions = -vehicleWidth/2; % Bottom-left corner Y (all are centered)

    % Create rectangles for all vehicles in one batch
    for i = 1:numberOfVehicles
        rectangle('Position', [xPositions(i), yPositions, vehicleLength, vehicleWidth],...
            'FaceColor',[1,1,0],'EdgeColor','none'); % Yellow Rectangles; yellow--> facecolor[R,G,B], edgecolor--> none
    end

    % Ensure proper plot scaling
    axis equal; % Maintain equal aspect ratio for x and y axes
    xlim([min(xPositions) - vehicleLength, max(vehicleXcoord) + vehicleLength]); % Add padding to the
    ylim([-vehicleWidth, vehicleWidth]); % Set limits for the y-axis to fit vehicle width

    % Enhance visualisation
    grid on;
    xlabel('Road Length (m)'); % Label x-axis
    ylabel('Road Width (m)'); % Label y-axis
    title('Vehicle Visualisation'); % Add a title

    pause(0.005);

    % Remove any existing rectangles from the plot
    rectangles = findobj(gca, 'Type', 'rectangle'); % Find existing rectangle objects
    delete(rectangles); % Delete all rectangles efficiently
    
    hold on; % Keep the current plot for future updates
end