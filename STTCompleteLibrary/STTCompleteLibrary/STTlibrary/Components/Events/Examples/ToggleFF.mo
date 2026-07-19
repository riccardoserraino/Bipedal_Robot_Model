within STTlibrary.Components.Events.Examples;
model ToggleFF
  extends Modelica.Icons.Example;
  STTlibrary.Components.Events.SRFF srff1 annotation (
    Placement(visible = true, transformation(origin = {-10, -10}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.MathBoolean.OnDelay ON_time(delayTime = 1)  annotation (
    Placement(transformation(origin = {34, 14}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.MathBoolean.OnDelay OFF_time(delayTime = 1.5)  annotation (
    Placement(transformation(origin = {34, -34}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(ON_time.y, srff1.R) annotation (
    Line(points = {{46, 14}, {72, 14}, {72, -54}, {-40, -54}, {-40, -16}, {-20, -16}}, color = {255, 0, 255}));
  connect(OFF_time.y, srff1.S) annotation (
    Line(points = {{46, -34}, {68, -34}, {68, 44}, {-40, 44}, {-40, -4}, {-20, -4}}, color = {255, 0, 255}));
  connect(srff1.Q2, OFF_time.u) annotation (
    Line(points = {{0, -16}, {8, -16}, {8, -34}, {20, -34}}, color = {255, 0, 255}));
  connect(srff1.Q1, ON_time.u) annotation (
    Line(points = {{0, -4}, {8, -4}, {8, 14}, {20, 14}}, color = {255, 0, 255}));

annotation (
    Icon(coordinateSystem(grid = {0.1, 0.1})),
    Diagram(coordinateSystem(extent = {{-200, -100}, {200, 100}})),
  experiment(StartTime = 0, StopTime = 10, Tolerance = 1e-6, Interval = 0.02));
end ToggleFF;