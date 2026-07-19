# BipedalRobot

A Modelica model of a two-legged walking robot, built on the Modelica
MultiBody and Rotational libraries plus a custom motor from `STTlibrary`.

## Requirements
- Modelica Standard Library **4.1.0**
- `STTlibrary` **1** (provides `Components.Motor.ControlledMotor`)

Everything lives in one package: `BipedalRobot.mo`.

## How it works
Each joint is position-controlled but driven by a **velocity** command:

```
setpoint --> GaitGenerator --> AngularPositionController --> motor --> joint
(smoothing / slew-rate)        (P(I) + velocity feedforward)      |
        ^-------------------- measured angle (AngleSensor) --------+
```

Signal convention:
- `q*` = measured joint angle `[rad]`
- `w*` = joint velocity reference `[rad/s]` (command to a motor)

## Classes
| Class | Type | Purpose |
|-------|------|---------|
| `Leg` | model | One leg: thigh/shank/foot + hip/knee/ankle revolute joints. |
| `GaitGenerator` | block | Per-joint slew-rate limiter → smooth position refs + velocity feedforward. |
| `AngularPositionController` | block | P(I) position loop; **outputs an angular velocity**. |
| `LegMotionProg` | model | Motion generator (v2): expression setpoints → smoother → position loops. |
| `SingleActuatedLeg` | class | One actuated leg exposing a `leg_frame` — the building block for `Biped`. |
| `SingleLeg` | class | Single-leg test rig (fixed to world), uses `LegMotionProg`. |
| `Biped` | class | Full robot: pelvis + two `SingleActuatedLeg`, legs half a period out of phase. |

## Simulate
- Full robot → open **`Biped`**.
- One leg only → open **`SingleLeg`**.

## Tuning (in `LegMotionProg`)
- `period`, `startTime` — stride timing.
- `hip_fwd` / `hip_back` — hip swing range.
- `knee_gain`, `k_ff` — knee flexion and foot-flat compensation.
- `fwd_sign` — flip if a leg swings the wrong way.
- `Kp`, `rate`, `omega_max` — position gain, slew rate, velocity saturation.
