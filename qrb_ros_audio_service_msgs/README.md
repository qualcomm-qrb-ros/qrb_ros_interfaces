# Audio interfaces 3.0.0

Extends the lifecycle `AudioData` header and PCM format fields from
[PR #83](https://github.com/qualcomm-qrb-ros/qrb_ros_interfaces/pull/83) with the
customer voice-processing interfaces originally proposed in
[dustyheart/qrb_ros_interfaces#1](https://github.com/dustyheart/qrb_ros_interfaces/pull/1).

- `AudioData`: adds published-chunk `sequence` and dropped/silence/bypassed flags.
- `AudioVadState`: pairs a VAD decision with PCM by identical header and sequence.
- `AudioStreamStatus`: lifecycle capture status/events and known loss counters.
- `AudioRequest`: adds timestamp opt-in, configuration fields and structured errors.

For a lifecycle channel in `/mic`, the topics are `/mic/audio`, `/mic/audio_vad`
and `/mic/audio_stream_status`; `stream_handle=0` and the namespace identifies
the channel. Service relays retain their own nonzero request handle. VAD and
status are consumed from the underlying lifecycle channel topics.

Device and fragment configuration belong to lifecycle ROS parameters. The
companion service rejects non-default `device` / `fragment_duration_ms` request
fields with `invalid_config`, rather than changing shared channel configuration.
`need_timestamp=false` clears only the service relay's stamp; the lifecycle
channel continues to provide timestamps. Sequence increments per published
chunk; DDS loss creates gaps, while known internal loss uses `FLAG_DROPPED`.

Existing fields and PCM constants are retained, but the message layouts/type
hashes change. **Rebuild the server and all clients together.** Earlier binaries
and bags require matching old definitions or an explicit migration. This is a
major version change, not a wire-compatible extension.

Validation: built C++ and Python interfaces with colcon on Ubuntu 24.04 / ROS 2
Jazzy (aarch64), and exercised through the companion lifecycle integration test.
