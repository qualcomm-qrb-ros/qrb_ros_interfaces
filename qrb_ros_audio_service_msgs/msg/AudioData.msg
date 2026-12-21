# The sample formats, the format of one sample of one channel
string U8=U8
string S16LE=S16LE
string S24_3LE=S24_3LE
string S32LE=S32LE

# Capture time of the first sample, on the publishing node's ROS clock.
# Zero when unavailable, or disabled on a service relay. frame_id identifies the mic.
std_msgs/Header header
# Zero on lifecycle channel topics (namespace identifies the channel).
# Service relays use the handle returned by AudioRequest.
uint32 stream_handle
uint8 channels
uint32 sample_rate
string sample_format
uint8[] data

# Published-chunk counter; lifecycle channels reset on configure, service relays
# on create. Preserved across deactivate/activate or service stop/start.
uint64 sequence
# Internal losses use flags; DDS losses appear as sequence gaps.
uint32 FLAG_DROPPED=1
uint32 FLAG_SILENCE=2
uint32 FLAG_BYPASSED=4
uint32 flags
