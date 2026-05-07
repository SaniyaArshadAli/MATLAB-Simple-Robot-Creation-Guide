Save the file:

Click Save As

Name it: HealthcareRobotRun.m

Make sure it's saved as type "MATLAB Code (.m)"

Run the simulation:

Press F5 or click the Run button (green triangle)

Or type in Command Window:

matlab
HealthcareRobotRun()

What You'll See:
The Interface Has:
Right Side: Hospital map showing rooms and robot position

Top Left: Control buttons (Start, Stop, Patrol, Deliver, Emergency, Charge)

Bottom Left: Patient vital signs (Heart Rate, BP, Temperature, O2)

Activity Log: Shows all robot actions

Color-Coded Alerts: Vital signs change from green to red if abnormal

How to Interact:
Click "START ROBOT" - Robot begins moving

Click "PATROL MODE" - Robot patrols between patient rooms

Click "DELIVER MED" - Robot goes to pharmacy, then patient room

Move the Speed Slider - Adjust robot speed (0.1 to 2.0)

Watch Vital Signs - They change in real-time with color alerts

Click "EMERGENCY" - Triggers alert (screen flashes, popup appears)

Click "CHARGE" - Robot returns to charging station

If You Get Errors:
Common Issues and Fixes:
"undefined function or variable":

Make sure the filename matches the function name

Type which HealthcareRobotRun to verify

Figure doesn't appear:

Try: figure('Visible', 'on') before running

Check if figure is behind other windows

Timer errors:

Run delete(timerfindall) to clear old timers

Or restart MATLAB

Alternative: Run Directly from Command Window
If the function approach doesn't work, you can run it as a script:

Save the code WITHOUT the first line function HealthcareRobotRun()

Remove the last end statement

Save as simple_robot.m

Just type simple_robot in Command Window
