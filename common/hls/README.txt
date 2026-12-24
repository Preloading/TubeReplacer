what is this?

this is a workaround to solve some problems with playing HLS videos. The iOS 6
media player doesn't know about YouTube's special streams, and basically selects
the first audio & video stream in the list, which are often autodubbed. We also
need to filter out any streams which the phone is incapable of playing so it 
doesn't try them. Previously this was done by writing the manifest to a file, a
much easier and nicer way. However 2.0.0 with its jank does not appreatiate it,
and iOS 10 is incapable of playing it. I already import the webserver for SABR
elsewhere, sooo thats what this uses.