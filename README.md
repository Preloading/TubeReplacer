<div align="center">
<img src="https://github.com/Preloading/TubeReplacer/blob/main/preferences/Resources/icon@full.png" width=20% height=20%>
<h1>TubeReplacer</h1>
  
![Hackatime Badge](https://hackatime-badge.hackclub.com/U091X12CFFG/TubeReplacer)

</div>

###### it's like tuberepair but i replaced the whole backend of the app, instead of the server

## What is this?
This is a cydia tweak that fixes the google youtube app, versions 1.0.0-2.0.0, in a form where it does not rely on a backend server. This allows for such luxuries as signin.

## Versions
Should work on iOS 5-iOS 10. Built originally with youtube versions 1.0.1, with that version being fully featured with minor execptions, however, it should work on 1.0.0-2.0.0, though some new features added in those versions may not work. If anything in this category is wrong, leave a github issue or contact me.

## What doesn't work
- Purchases (bruh)
- Age Restricted Content*
- Add Channel button. This is a list of channels, and I have no idea what to put there.
- Viewing whether or not you actually liked a video. I don't know if this was in this version or not.

## Playback troubleshooting

If a public video shows **No stream** when using the Web
stream type, check that **Enable SABR** is enabled in the
TubeReplacer settings.

Some YouTube player responses provide SABR streams without
progressive formats or HLS manifests. Disabling SABR in
this situation may prevent playback.

Successful signed-out playback was confirmed on an iPad 1
running iOS 5.1.1 with YouTube 1.3.0 and a locally rebuilt
TubeReplacer 2.1.0.

See [issue #93](https://github.com/Preloading/TubeReplacer/issues/93)
for the device details, playback findings and ARMv7 build
compatibility investigation.

## Contact/Support
There are a few ways you can contact me
- Email, you can just straight up email me. My email is `me@preloading.dev`. The fun part about this method is it still works on iOS 6! And 5. And 4. And 3. And 2. And 1 (probably). I promise I don't bite :)
- Send in a github issue.
- I guess on the bag.xml discord server somewhere.
- Make a post on reddit or smth. I read it sometimes.
- If you issue with the app or tweak, the crash reporter & the send feedback button redirects to me, so you can send stuff there. However, keep in mind I cannot reply to you unless you add contact info within the report, so if there is a known solution, I can't tell you

## Thanks & Credits
- Preloading - made most of this tweak.
- Requis - rewrote the parser mechanism.
- SpaceSaver2000 - "From YouTube" default playlists, a few bugfixes, and sharing a lot of info about youtube's requests, and running the trending & category pages.
- rob9315 - implemented background playback for 1.4.0-2.0.0

### Localizers
- Spanish - @nic0shub aka fishyloading
- Russian - starphighter
- Arabic - Mohammed aka @ios6.1.31
- Portuguesse - Unc0v3RGD
- French - Ryan aka n5ugs
- Vietnam - Thinh aka tungtungsahur_76313
- Italian - iustin64