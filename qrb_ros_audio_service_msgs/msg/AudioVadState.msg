# Voice activity decision of a record stream (added in 3.0.0).
# Lifecycle capture nodes publish on <namespace>/audio_vad, paired with audio.
# The header and sequence exactly match the corresponding AudioData chunk.
# A lifecycle channel uses stream_handle=0; its namespace identifies it.
std_msgs/Header header
# The handle of the stream this decision belongs to (AudioRequest.stream_handle).
uint32 stream_handle
# AudioData.sequence of the chunk this decision covers; pairs the two topics
# even when timestamps are disabled.
uint64 sequence
# true: speech detected in this chunk (after hangover smoothing,
# see the vad_hangover_ms parameter).
bool is_speech
