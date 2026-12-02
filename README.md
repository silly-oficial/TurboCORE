# TurboCORE
Experimental rootless iOS tweak for iPhone 11. No animation changes, thermal bypass, cache purges or global CPU overrides.

v0.1 targets a specific source of overhead: repeated identical named-image lookups in SpringBoard, using a bounded cache for the explicit trait-aware UIImage API only. UIKit already caches images, so this may provide no improvement or even regress performance. Disabled by default; enable with the TurboCOREEnabled boolean in SpringBoard preferences, then respring. Clear cache on memory warnings. No disk cache or background polling.

Not device tested. Verify jailbreak and injection compatibility independently. Compare identical workloads with the tweak enabled and disabled using Instruments; reject if latency, memory or energy regress. Remove package and respring to undo.
