export MIDI_DEV=`amidi -l | grep ZOOM | awk '{print $2}'`
# switches on and toggles LP-MN2 LP-ST2
# but NOT LP-Stereo nor LP-MONO!
probeString="f0 52 00 6e 64 03 00 0a 03 01 00 00 00 00 f7"
theFile=looperplay.bin
echo ${probeString}

amidi -p ${MIDI_DEV} -S ${probeString} -r ${theFile} -t 1 ; hexdump -C ${theFile}
