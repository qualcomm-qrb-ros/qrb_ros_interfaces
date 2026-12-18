# The sample formats, the format of one sample of one channel
string U8=U8
string S16LE=S16LE
string S24_3LE=S24_3LE
string S32LE=S32LE

std_msgs/Header header
uint32 stream_handle
uint8 channels
uint32 sample_rate
string sample_format
uint8[] data
