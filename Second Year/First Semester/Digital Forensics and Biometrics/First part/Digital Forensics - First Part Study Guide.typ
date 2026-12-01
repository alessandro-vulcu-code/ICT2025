#set document(title: "Digital Forensics and Biometrics - First part")
#set page(
  paper: "a4",
  margin: (x: 18mm, top: 16mm, bottom: 17mm),
  numbering: "1",
  number-align: right,
)
#set text(font: "Liberation Sans", size: 11pt, lang: "en", fill: black)
#set par(leading: 0.66em, spacing: 0.98em)
#set list(spacing: 0.42em, indent: 0em, body-indent: 0.6em)
#set heading(numbering: none)
#show heading.where(level: 1): set text(size: 21pt)
#show heading.where(level: 2): set text(size: 13.5pt)
#show heading.where(level: 3): set text(size: 11pt)
#show math.equation.where(block: true): set block(above: 0.7em, below: 0.75em)

#let pale = rgb("#eaf2fe")
#let border = rgb("#bccfea")
#let blue = rgb("#4472a8")

#let gridtable(cols, heads, ..cells) = block(
  width: 100%,
  inset: (top: 2pt, bottom: 2pt),
  table(
    columns: cols,
    stroke: (x, y) => (bottom: 0.5pt + border),
    fill: (x, y) => if y == 0 { pale },
    inset: (x: 7pt, y: 5pt),
    table.header(..heads.map(h => strong(h))),
    ..cells.pos().map(cell => table.cell(breakable: false, cell)),
  ),
)

#let flow(..items) = {
  let steps = items.pos()
  let cols = range(2 * steps.len() - 1).map(i => if calc.even(i) { 1fr } else { 15pt })
  let cells = steps.enumerate().map(((i, step)) => {
    let node = block(
      width: 100%, height: 34pt, radius: 3pt, inset: 3pt, fill: pale,
      align(center + horizon, text(size: 10pt, weight: "semibold", step)),
    )
    if i == 0 { (node,) } else { (align(center + horizon, [→]), node) }
  }).flatten()
  block(width: 100%, breakable: false, grid(columns: cols, align: horizon, ..cells))
}

#let callout(body) = block(
  width: 100%, breakable: false, fill: pale, radius: 3pt, inset: (x: 9pt, y: 7pt), body,
)

#let plate(asset, caption, width: 100%, height: auto) = block(
  width: 100%, breakable: false,
  align(center)[
    #image(asset, width: width, height: height, fit: "contain", alt: caption)
    #v(3pt, weak: true)
    #text(size: 9pt, caption)
  ],
)

#let lesson(n, title) = {
  pagebreak(weak: true)
  block(
    width: 100%, sticky: true, below: 12pt,
    stack(
      dir: ttb, spacing: 5pt,
      text(size: 10pt, weight: "semibold", [LESSON #n]),
      heading(level: 1, title),
      line(length: 100%, stroke: 0.65pt + border),
    ),
  )
}

#let page-of(target) = context counter(page).at(target).first()

#v(13mm)
#text(size: 11pt, weight: "semibold")[FIRST PART · EXAM STUDY GUIDE]
#v(5pt)
#text(size: 31pt, weight: "bold")[Digital Forensics and Biometrics]
#v(11pt)
#callout[*Exam format*  ·  15 multiple-choice questions and 2 exercises or open questions · Friday, 11 December 2026]
#v(10pt)

#gridtable((0.55fr, 3.05fr, 0.4fr), ([Lesson], [Topic], [Page]),
  [1], [#link(<l1>)[Introduction, digital evidence and ISO/IEC 27037]], page-of(<l1>),
  [2], [#link(<l2>)[Acquisition and preservation of digital evidence]], page-of(<l2>),
  [3], [#link(<l3>)[Disk and mobile forensics]], page-of(<l3>),
  [4], [#link(<l4>)[Mobile acquisition and introduction to network forensics]], page-of(<l4>),
  [5], [#link(<l5>)[Packet captures, routers, server logs and IDS]], page-of(<l5>),
  [6], [#link(<l6>)[Traceback and evidence fusion]], page-of(<l6>),
  [8], [#link(<l8>)[Dempster–Shafer exercises and multimedia evidence]], page-of(<l8>),
  [9], [#link(<l9>)[Camera forensics and acquisition traces]], page-of(<l9>),
  [10], [#link(<l10>)[Image and audio acquisition forensics]], page-of(<l10>),
  [11], [#link(<l11>)[Multimedia enhancement and forensic reporting]], page-of(<l11>),
  [12], [#link(<l12>)[Multimedia integrity, watermarking and data hiding]], page-of(<l12>),
  [13], [#link(<l13>)[Social media, IoT and anomaly detection]], page-of(<l13>),
  [Practice], [#link(<lof>)[LOF and Isolation Forest] · #link(<recall>)[Mixed recall and open answers]], [#page-of(<lof>)–#page-of(<recall>)],
)

When you practice an open question, explain what the method measures and how you would interpret its result. For calculations, keep the full precision until the final line.

#text(size: 9pt)[Lesson material follows the First part notes and their lecture figures. The worked problems also draw on the course exercise handout.]

#lesson(1, [Introduction to digital forensics and biometrics]) <l1>

== Digital evidence

Security aims to protect a system. Digital forensics uses the traces that survive an event to work out what happened. Preserve those traces before interpreting them and record which ones support each conclusion.

#flow([What happened?], [Where and when?], [How and why?], [Who was involved?])

A trace may point to a device, account or network address. Linking it to a person takes more evidence. Biometric comparisons can use either kind of trait below, and their strength depends on capture quality and comparison conditions.

- *Physiological* traits include fingerprints, face and iris.
- *Behavioral* traits include gait and typing dynamics.

A forensic comparison may associate the trace with a person (*individualization*), exclude a candidate or remain inconclusive if the trace is insufficient.

- A *false match* links observations from different people. In access control, it can let in an unauthorized user.
- A *false non-match* misses a link between observations from the same person. A search may favor finding more plausible candidates to reduce these misses.

== ISO/IEC 27037:2012

#flow([Identify], [Collect], [Acquire], [Preserve throughout])

After identifying a potential source, the examiner may collect the device or acquire its data on site. That choice matters for a running phone or router, since powering it off can remove traces that would be available during a live acquisition. Logging, custody, packaging and transport all contribute to preservation.

#gridtable((1.1fr, 2.9fr), ([Requirement], [What to establish]),
  [Pertinence], [Relevance to the investigation.],
  [Reliability], [Trustworthy evidence and a documented process.],
  [Adequateness], [Appropriate method, scope and amount of evidence for the case.],
  [Verifiability], [Another examiner can assess what was done.],
  [Repeatability], [Consistent results under the same method, tools and conditions.],
  [Reproducibility], [Consistent results under changed tools or conditions.],
  [Justification], [Explain why the selected method was the best feasible option.],
)

ISO/IEC 27037 covers handling and preservation. Related standards serve different parts of the work.

- 27041 covers the suitability of methods, 27042 covers analysis and interpretation, and 27043 covers investigation processes.
- 17020 concerns inspection bodies, while 17025 concerns laboratory competence.

#lesson(2, [Acquisition and preservation of digital evidence]) <l2>

== People around digital evidence

#gridtable((0.8fr, 3.2fr), ([Role], [Primary responsibility]),
  [IRS], [The Incident Response Specialist contains damage, alerts authorities and records the response.],
  [DEFR], [The Digital Evidence First Responder is authorized to secure the scene, identify evidence and collect or acquire it.],
  [DES], [The Digital Evidence Specialist assists with acquisition or examination.],
  [FLM], [The Forensic Laboratory Manager oversees laboratory work and evidence handling.],
)

== Identification, collection and acquisition

First establish what you are authorized to collect, then document devices as found, including displays, cables and identifiers.

- *Collection* means taking custody of a device.
- *Acquisition* means making a copy of its data.
- *Preservation* protects the source and its copies throughout.

#plate("Lesson 2/Pics/lecture02-slides-p15-identification-decisions.png", "The procedure depends on whether you collect the device or acquire its data, and whether it is running.", width: 88%, height: 54mm)

#gridtable((1fr, 3fr), ([Situation], [Decision]),
  [On or unlocked], [Assess encryption and capture relevant volatile state before changing the power state. Document any unavoidable writes.],
  [Off], [Label and package the device, record its identifiers, and keep it off until controlled acquisition.],
  [Critical service], [Consider acquiring data while the system runs. A partial acquisition can limit the amount collected.],
)

Once relevant volatile data have been captured, decide how to power down. A normal shutdown can write to storage, while abrupt power loss can destroy volatile state or damage data that are still being written. Record the choice and the reason for it.

== Order of volatility

#flow([Registers and caches], [RAM], [Network and peripheral state], [Disk transients], [Remote volatile records])

The order of volatility depends on what the system is most likely to lose first. Once the relevant transient data are secure, the examiner can acquire the storage needed for the case.

== Imaging

- A *bit-stream image* can retain slack and unallocated bytes that a logical file copy generally leaves behind. Store the image as a file or container, such as raw, E01 or AFF.
- A *clone* writes directly to another disk.
- `dd` can make a raw copy. `dcfldd` can also compute hashes and split the output.

== Acquiring online content

- Capture the available post and how it was displayed. It may disappear before the platform supplies records.
- Record the computer, operator, network, time and method used for the capture.
- A screenshot records what was visible. Establishing authorship may take platform records or other evidence.

== Integrity and chain of custody

#flow([Acquire and hash], [Secure master], [Verify working copy], [Analyze and log])

A hash reduces the bytes to a fixed-length digest. A match with a trusted reference supports integrity. Origin and authorship depend on other records. MD5 (128 bits) and SHA-1 (160 bits) have demonstrated collisions. SHA-256 produces a 256-bit digest.

- For a *pre-image*, find an input that produces a given digest.
- For a *second pre-image*, start with one input and find a different one with the same digest.
- For a *collision*, find any two different inputs with a shared digest.

Use the item ID to tie the custody log to the original and its copies. The log should give who did what, where, when and why, including access, transfers, tool details and integrity checks.

#lesson(3, [Disk and mobile forensics]) <l3>

== Memory space on a device

#gridtable((1fr, 3fr), ([Space], [Meaning]),
  [Allocated], [Assigned to a file, program or filesystem metadata.],
  [Unallocated], [Available for future allocation and can contain deleted data.],
  [File slack], [Unused bytes after the file's logical end inside its allocation.],
)

A sector is a unit of disk addressing. A cluster is the filesystem's allocation unit and can group several sectors.

- A 9 KB file on a disk with 4 KB clusters needs $ceil(9 / 4) = 3$ clusters. They hold 12 KB, so the last cluster has 3 KB of slack.
- If the file reuses the allocation of an earlier 12 KB file, some or all of those 3 KB may still contain the earlier data.

#plate("Lesson 3/Pics/lecture03-p07-file-slack.png", "Only the last allocation unit contains slack.", width: 62%, height: 25mm)

Deleting a file normally removes its filesystem reference and frees the allocation for reuse. What remains depends on whether those bytes have been overwritten or, on an SSD, discarded and reclaimed.

A drive's *G-list* records defects that developed in service. Recovery from affected sectors may fail.

== Solid state drive

#flow([Delete file], [TRIM marks blocks dispensable], [Controller garbage collection], [Blocks reclaimed])

The host can use TRIM or SCSI UNMAP to mark unused logical ranges. The SSD controller decides when to reclaim the underlying flash, whose physical mapping also changes with wear levelling. Since garbage collection happens inside the drive, it can continue after power is applied even with host writes blocked.

Repeated reads of the same location after TRIM can behave in different ways.

- The returned value may vary.
- With DRAT (*Deterministic Read After TRIM*), the value stays consistent.
- With DZAT (*Deterministic Zero After TRIM*), the drive returns zeros.

A consistent value alone says little about whether the original bytes survived. SLC, MLC, TLC and QLC commonly store 1, 2, 3 and 4 bits per cell, respectively.

Whether TRIM reaches the drive depends on the storage stack. Some USB bridges pass it through, so a USB connection by itself gives no assurance that discarded data have been preserved.

== Data carving and encryption

Foremost, Scalpel and PhotoRec can recover files from byte patterns and structure when filesystem indexes are unavailable.

#block(breakable: false)[
  - A JPEG commonly begins with `FF D8` and ends with `FF D9`. A PDF uses `%PDF` and `%%EOF`.
  - Missing boundaries or fragmentation can interrupt recovery. A JPEG signature may belong to an embedded thumbnail.
]

In the Foremost example, dividing the audit's byte offset by the block size gives $312832 / 512 = 611$, although the filename suggests 621. The header at the reported offset identifies a plausible JPEG start. Recovering a complete image requires checking the rest of the data.

#plate("Lesson 3/Pics/lecture03-p18-foremost-audit.png", "Foremost audit. The original annotation containing 621 × 512 is incorrect. The reported byte offset 312832 belongs to block 611 at 512 bytes per block.", width: 92%, height: 52mm)

#plate("Lesson 3/Pics/lecture03-p18-jpeg-hexdump.png", "At 0x4C600 (312832), FF D8 and JFIF support the identification of a JPEG start.", width: 90%, height: 32mm)

If encrypted storage is already unlocked, consider live acquisition before changing the device's power state. With BitLocker, a TPM can protect key use and check startup measurements.

== Mobile devices

- The *IMEI* identifies the equipment. Its 15 digits include an 8-digit Type Allocation Code (TAC), a 6-digit serial number and a check digit.
- The *ICCID* (Integrated Circuit Card Identification) identifies the SIM card.

If the phone is running, record its visible state and compare its clock with a reference so you can account for any offset in the timeline. Isolation can drain the battery, and shutdown may lock the device. Leave a phone that is already off in that state.

#lesson(4, [Mobile acquisition and introduction to network forensics]) <l4>

== Mobile acquisition

#gridtable((0.9fr, 2.1fr, 1.6fr), ([Depth], [Typical output], [Main limit]),
  [Manual], [Screen, visible settings and app state.], [Partial and transient.],
  [Logical], [Backup or supported export.], [May omit protected app data.],
  [Filesystem], [Directories, databases and app containers.], [Permissions and encryption.],
  [Physical], [Raw storage information.], [Encryption can persist.],
)

- Android sandboxes and iOS app containers can limit access to databases and logs. On iOS, access can also depend on the keychain, backup settings and pairing.
- The device lock protects the phone itself. The PIN and PUK protect the SIM.
- Check location and time against other records. EXIF can change, and cellular records usually indicate a coverage area.

== Network forensics

#flow([Identify and preserve], [Collect and examine], [Analyze and reconstruct], [Present and respond])

Unrecorded traffic can disappear as soon as the exchange ends.

- *Catch-it-as-you-can* saves observable packets for later analysis and needs enough storage.
- *Stop, look, and listen* filters incoming packets in real time and needs enough processing capacity.

Router, firewall and IDS logs can fill gaps in either capture. Linking a network origin to a person takes additional evidence.

*OSI layers.* Physical → Data link → Network → Transport → Session → Presentation → Application. Evidence ranges from signals and frames to application records.

== Ethernet and ARP

#grid(
  columns: (1fr, 1fr), gutter: 15pt, align: top,
  plate("Lesson 4/Pics/lecture04-p13-shared-ethernet.png", "Shared medium. A frame travels along the common link.", height: 23mm),
  plate("Lesson 4/Pics/lecture04-p13-switched-ethernet.png", "Switched Ethernet. A known unicast frame follows the destination port.", height: 23mm),
)

On a shared medium, attached devices can see frames that reach the segment, and simultaneous transmissions can collide. A switch forwards known unicast traffic toward the relevant port, so capture visibility depends on the port being monitored.

#gridtable((1.16fr, 2.84fr), ([Ethernet concept], [Distinction]),
  [MAC address], [A 48-bit link-layer address. The FCS checks for frame errors.],
  [ARP cache], [Maps a local IPv4 address to a MAC address.],
  [Switch table], [Maps a MAC address to a forwarding port.],
  [Promiscuous mode], [The NIC processes more of the frames it receives. A mirror port can expose traffic on other switch ports.],
  [Sniffer indicators], [ARP changes or suspicious host activity can prompt an investigation. DHCP and ordinary load can trigger false positives.],
)

1. The host checks its ARP cache for the local IPv4-to-MAC mapping.
2. If the entry is missing, it broadcasts a request.
3. The target replies with its MAC address, which the sender can cache for later frames.

#plate("Lesson 4/Pics/lecture04-p16-arp-resolution.png", "The request is broadcast, the target replies, and the sender updates its ARP cache.", width: 81%, height: 44mm)

== Example: traffic analysis on encrypted channels

- In the application example, mean packet length and variance form different clusters for Facebook and Twitter in the dataset. Both features remain visible with encrypted payloads.
- In the surveillance example, movement changes packet lengths and timing. The inference depends on the scene layout, camera motion and other people in view.

Interpret a passive capture from its collection point and account for changes introduced by any active redirection.

#plate("Lesson 4/Pics/lecture04-p09-application-traffic-statistics.png", "Mean packet length and variance separate several traffic groups in the lecture dataset.", width: 80%, height: 49mm)

#lesson(5, [Network forensics]) <l5>

== PCAP files and traffic summaries

#plate("Lesson 5/Pics/lecture05-p03-pcap-record-layout.png", "Classic PCAP contains one global header and a series of per-packet records.", width: 80%, height: 37mm)

- The global header's magic number gives the byte order and timestamp resolution. The header also gives the version, link-layer type and snaplen, the maximum number of bytes retained per packet.
- Each packet record contains a timestamp, captured length (`incl_len`), original length (`orig_len`) and saved bytes. If the captured length is smaller, check for truncation.
- A CSV export makes some fields easier to compare and may omit information from the PCAP.

- A *capture filter* decides which packets are saved. Packets dropped at collection are absent from the file.
- A *display filter* decides which saved packets you see. Changing it can reveal other packets in the capture.

== Routing analysis, server logs and wireless evidence

#gridtable((0.95fr, 3.05fr), ([Source], [What to record and interpret]),
  [Router], [Routes, ARP cache, active sessions, interface counters, running configuration and logs. Prioritize volatile state, and document access.],
  [Server], [IP or host, timestamp and timezone, request, status and response size. Correlate with authentication and other records.],
  [Wireless], [Capture position, channel, time and signal conditions. Visibility depends on channel, range, interference and encryption.],
)

- An IPv4 router looks up the destination to choose a next hop. A packet captured upstream may never reach the destination if the TTL expires or a filter drops it.
- The source address may belong to a shared gateway or proxy, or may have been reassigned.

- During router acquisition, compare the router's time with a reference, preserve live tables and sessions, and document the read-only collection before a reboot or configuration change.
- In wireless acquisition, channel hopping leaves gaps between visits to each channel. Monitoring channels simultaneously reduces the gaps and needs more processing and storage.

== Common Log Format

The NCSA Common Log Format (CLF) uses the field order `host ident authuser date request status bytes`. Read the time with its UTC offset before comparing it with records from other systems.

#block(inset: (x: 8pt, y: 7pt), fill: pale)[
  #show raw: set text(size: 9pt, font: "Liberation Mono")
  #raw("127.0.0.1 user-identifier tomasin [30/Aug/2017:10:25:16 -0700]\n\"GET /apache_pb.gif HTTP/1.0\" 200 1068", block: true)
]

#gridtable((1.05fr, 2.95fr), ([Field], [Reading the example]),
  [Host and identities], [`127.0.0.1` is the recorded client address, `user-identifier` the ident value and `tomasin` the authenticated account. A dash means an identity field is unavailable.],
  [Time and request], [The server records 10:25:16 at UTC−07:00 and an HTTP/1.0 GET for `/apache_pb.gif`.],
  [Status and size], [200 indicates success. The response has 1068 bytes excluding HTTP headers.],
)

== Intrusion detection systems

#gridtable((0.8fr, 1.65fr, 1.55fr), ([Type], [Evidence], [Trade-off]),
  [HIDS], [Host-based. Uses logs, system calls and state.], [Sees endpoint activity. Coverage is per host.],
  [NIDS], [Network-based. Uses packets or features at probes.], [Broad monitoring. Blind spots include encryption and probe placement.],
  [PIDS], [Protocol-based. Monitors a specific protocol such as HTTP.], [Visibility is limited to the chosen protocol.],
  [APIDS], [Application protocol-based. Examines application-specific exchanges such as SQL requests.], [Needs visibility into those exchanges.],
  [Hybrid], [Correlates host and network alerts.], [Better context. Clock and correlation errors matter.],
)

- The *Monitor Interface* (MI) receives observed traffic.
- The *Command & Control Interface* (CCI) handles management and reports, typically over a separate network.

Bandwidth limits can cause a probe to miss packets, and the probe and destination can reconstruct fragmented traffic differently. Encrypted payloads also limit content inspection. Compare network alerts with endpoint evidence when the question is what the host actually received or processed.

- Signature-based *misuse detection* matches known attack patterns. Update its signatures as attacks change.
- Profile-based *anomaly detection* flags departures from normal behavior. Unfamiliar activity and legitimate changes can both raise an alert.

Validate alerts with other records. An intrusion prevention system (IPS) can also block traffic.

#lesson(6, [Network forensics and evidence fusion]) <l6>

== Traceback and attack reconstruction

Compare router records and, when available, packet markings to estimate where traffic came from and which route it took. Reconstruct the event by putting those observations in order and checking them against sensor and endpoint records.

IPv4 traceroute can reveal hops along a path because routers may reply when a probe's TTL expires. The replies describe the route taken by the probes, which may differ from the route taken by the traffic under investigation.

The *deep web* includes content that ordinary search engines do not index. Onion services are one example. Tor uses a circuit of relays so that an individual relay has only part of the information about the connection. Connecting an origin to a destination requires evidence beyond what one relay exposes.

== Bayesian evidence fusion

Bayes' rule updates the probability of a hypothesis $H$ after observing $E$. In odds form, the update multiplies the prior odds by the likelihood ratio. That multiplication can be repeated for conditionally independent records, while correlated records may count the same event twice.

$ P(H | E) = frac(P(E | H) P(H), P(E)) $

In the lecture example, a workstation has a prior infection probability of 5%. For each observation, $a$ is its likelihood if the workstation is infected and $b$ its likelihood if it is clean. The updated value becomes the prior for the next row.

$ p_"new" = frac(a p, a p + b(1-p)). $

#gridtable((2.3fr, 0.55fr, 0.55fr, 0.8fr), ([Observation], [$a$], [$b$], [Posterior]),
  [Firewall contact with a suspicious address], [0.90], [0.10], [0.3214],
  [DNS resolution of a malware-associated domain], [0.85], [0.05], [0.8895],
  [Proxy log shows an executable download], [0.80], [0.08], [0.9877],
)

The first update is $frac(0.90(0.05), 0.90(0.05)+0.10(0.95))$. The final value of 98.77% uses conditional independence throughout. If the logs describe closely related activity, the calculation can overstate the support.

== Dempster–Shafer theory

Dempster–Shafer theory starts with a frame $Theta$. Its elementary outcomes are mutually exclusive and cover every possibility assumed in the analysis.

- Assign mass to a set of outcomes when the evidence cannot distinguish among them. Mass on the whole frame leaves that support unresolved.
- The masses sum to 1, with $m(emptyset) = 0$.

$ "Bel"(A) = sum_(B subset.eq A) m(B), quad "Pl"(A) = sum_(B inter A != emptyset) m(B) = 1 - "Bel"(Theta without A). $

If the given values are beliefs rather than masses, Möbius inversion recovers the mass directly assigned to $A$.

$ m(A) = sum_(B subset.eq A) (-1)^(|A|-|B|) "Bel"(B). $

#flow([Intersect pair of sets], [Multiply their masses], [Sum by intersection], [Normalize nonempty sets])

$ q(C) = sum_(U inter V = C) m_(1)(U)m_(2)(V), quad Z = 1 - q(emptyset), quad m_(12)(C) = q(C) / Z. $

- For independent sources on the same frame, the defined combinations give the same result in either order.
- $Z$ is the mass left after excluding the conflict $q(emptyset)$. Some lecture examples call this retained mass $K$. Use the formula for nonempty $C$.
- A small $Z$ can inflate a small shared mass. At total conflict, $Z=0$ and the rule is undefined.

- Belief counts support that implies the claim. For a singleton, it equals the mass.
- Plausibility counts support compatible with the claim, including unresolved mass.

The interval $["Bel"(A), "Pl"(A)]$ bounds the probabilities compatible with the assigned masses. The gap is support that could go either way. For example, $[0,1]$ leaves the claim entirely unresolved, while $[0.2,0.7]$ supports the claim to at least 0.2 and its complement to at least 0.3.

The lecture's conflict example gives John and Barbara 0.99 from different witnesses, while both give Sean 0.01. The only nonempty intersection with positive mass is Sean, with $0.01 times 0.01=0.0001$. Normalization divides this by the same retained mass, yielding 1 even though both sources gave Sean very little support.

#lesson(8, [Multimedia evidences]) <l8>

== Exercise A.6

Three IDS sensors assess whether a network is under attack ($A$) or operating safely ($S$). Their assessments share the frame $Theta = {A, S}$, so we can combine the first two before adding the third.

#gridtable((1.3fr, 0.9fr, 0.9fr, 0.9fr), ([Set], [Sensor 1], [Sensor 2], [Sensor 3]),
  [${A}$], [0.30], [0.35], [0.35],
  [${S}$], [0.20], [0.25], [0.10],
  [$Theta$], [0.50], [0.40], [0.55],
)

1. *Combine sensors 1 and 2.* Conflict is $0.30(0.25)+0.20(0.35)=0.145$, giving retained mass $Z=0.855$. For attack, multiply the three pairs whose intersection is ${A}$:
   $ q({A})=0.30(0.35)+0.30(0.40)+0.50(0.35)=0.400. $
   The safe and unresolved masses before normalization are 0.255 and 0.200. Dividing by 0.855 gives $(0.4678, 0.2982, 0.2339)$.
2. *Add sensor 3.* The attack mass comes from the previous attack mass intersected with attack or the full frame, plus the previous unresolved mass intersected with attack. Using the full values from the first stage gives
   $ q_A=frac(0.400,0.855)(0.35+0.55)+frac(0.200,0.855)(0.35) approx 0.502924. $
   The same calculation gives $q_S approx 0.217251$ and $q_Theta approx 0.128655$. Divide by $Z approx 0.848830$ to obtain $(0.5925,0.2559,0.1516)$.

Assuming the sensors supply independent evidence, the result gives $ "Bel"(A) approx 0.5925$ and $"Pl"(A) approx 0.7441$. Plausibility is higher because it includes unresolved mass that is still compatible with an attack.

== Exercise A.5

The possible causes are terminals $A$, $B$ and $C$. John assigns 0.80 to $A$, 0.10 to $B$ and 0.10 to the full frame. Paul assigns 0.90 to $C$, 0.05 to ${A,B}$ and 0.05 to the full frame.

#gridtable((1fr, 2fr, 0.9fr), ([Intersection], [Unnormalized contribution], [Final mass]),
  [${A}$], [$0.80(0.05+0.05)=0.080$], [0.4211],
  [${B}$], [$0.10(0.05+0.05)=0.010$], [0.0526],
  [${C}$], [$0.10(0.90)=0.090$], [0.4737],
  [${A,B}$], [$0.10(0.05)=0.005$], [0.0263],
  [$Theta$], [$0.10(0.05)=0.005$], [0.0263],
)

The hypotheses that exclude one another contribute $0.80(0.90)+0.10(0.90)=0.81$ to conflict, so the table divides the remaining contributions by $Z=0.19$. Terminal C has the largest singleton mass, with A close behind. Given how much evidence conflicts, the outcome needs corroboration.

#callout[*Calculation check.* List the frame, fill an intersection table, add the empty-set contributions separately and check that final masses sum to 1. Mass on ${A,B}$ supports the unresolved alternative as a set.]

== Intro on multimedia forensics

#flow([Scene], [Acquisition], [In-device processing], [Editing and encoding], [Sharing and recompression])

An image can acquire traces at every stage, from the sensor to the platform that recompresses it. Some traces help identify the source, while others place an edit or link one version to another. Before calling a change manipulation, consider whether ordinary processing could have left the same trace.

#gridtable((1.11fr, 1.38fr, 1.51fr), ([Trace], [What it can support], [Main limitation]),
  [EXIF or file metadata], [Camera, software, time, GPS or handling history.], [Tags can change, and a file timestamp may record copying.],
  [Device or processing footprints], [Candidate source or processing step.], [Resizing, compression and noise can weaken traces.],
  [Regional inconsistencies], [A splice or local processing.], [Benign edits and scene content can have similar effects.],
  [Differences between versions], [Possible common source and transformation order.], [Surviving copies may omit the original.],
)

== Basics of signal processing

#gridtable((0.95fr, 3.05fr), ([Concept], [What to remember]),
  [Sampling], [Discretizes time or space. For period $T$, $x[n]=x_(a)(n T)$ and $f_s=1/T$.],
  [Quantization], [Discretizes values. $b$ bits give $2^b$ levels. 8-bit grayscale uses 0–255. RGB with 8 bits per channel uses 24 bits/pixel.],
  [Binarization], [Assign 1 for $I >= T$ and 0 otherwise. Otsu chooses a threshold by minimizing within-class variance.],
  [Segmentation], [Separates regions or foreground from background. A mask can be binary.],
  [Depth map and mesh], [A depth map stores distance per pixel. A mesh represents a surface with vertices, edges and faces.],
  [3D tracking], [$J$ joints give $2J$ coordinates per frame in 2D and $3J$ in 3D. A free rigid pose has 3 translations and 3 rotations.],
)

Equivalently, Otsu tests the possible thresholds and chooses the one that maximizes $p_0 p_1 (mu_0 - mu_1)^2$. For each threshold, $p_i$ is the proportion of pixels in class $i$ and $mu_i$ is that class's mean intensity.

- Video gives a time series of frames. Audio can have one channel (mono) or two (stereo).
- A depth map can help tell a flat presentation from a 3D face.
- RGB cameras, depth cameras and inertial measurement units (IMUs) can all supply motion evidence.

#lesson(9, [Camera forensics and acquisition traces]) <l9>

== Analysis of signals: filtering

The *Fourier transform* expresses a signal in terms of frequencies.

- In an image, slow variations produce low spatial frequencies. Sharp edges contribute higher ones.
- The FFT computes the discrete transform efficiently. Convolution in the signal domain becomes multiplication of spectra.
- A spectrogram shows how the spectrum changes over time. Shorter windows locate events more precisely and reduce frequency resolution.

For an input $x[n]$ and a filter with impulse response $h[n]$, the convolution sum gives the output at sample $n$.

$ y[n] = (h * x)[n] = sum_i x[i] h[n-i]. $

The forward DFT computes the $N$ frequency coefficients $X[k]$. The inverse sums the same coefficients with the opposite sign in the exponent and a factor $1/N$.

$ X[k] = sum_(n=0)^(N-1) x[n] exp(-j 2 pi k n / N), quad
  x[n] = frac(1, N) sum_(k=0)^(N-1) X[k] exp(j 2 pi k n / N). $

For an $N times M$ image $i[x,y]$, the transform gives a coefficient for each pair of spatial frequencies $(u,v)$. Each coordinate is divided by its own axis length.

$ I[u,v] = sum_(x=0)^(N-1) sum_(y=0)^(M-1) i[x,y] exp(-j 2 pi (frac(u x, N) + frac(v y, M))). $

The inverse sums over $u,v$ with a positive exponent and divides by $N M$.

#gridtable((0.9fr, 3.1fr), ([Filter], [Effect]),
  [Low-pass], [Smooths fine variation and can remove detail.],
  [High-pass], [Emphasizes rapid changes and can amplify noise.],
  [Band-pass], [Retains a selected range to separate frequency contributions.],
)

== Digital cameras, printers and scanners

#flow([Optics], [CCD or CMOS sensor], [CFA and demosaicing], [In-camera processing], [Encoding and storage])

- Radial distortion bends lines, and lateral chromatic aberration shifts the color channels relative to one another. Corrections, cropping and simple scenes make these clues harder to see.
- In printouts and scans, deposition, halftone patterns and banding can help separate what the printer left from what the scanner added.

#gridtable((0.95fr, 3.05fr), ([Lens model], [What to fit]),
  [Radial distortion], [Map the distorted radius $r_d$ to the corrected radius $r_u=r_d+k_1 r_d^3+k_2 r_d^5$, measured from the distortion center.],
  [Lateral chromatic aberration], [The two-color model gives $bold(p)_R = alpha(bold(p)_B-bold(c))+bold(c)$. Fit the relative scale $alpha$ about center $bold(c)$, often using green as the practical reference. A local fit can differ from the rest of the image.],
)

- The CCD transfers charge packets through shift registers to an amplifier.
- The CMOS active-pixel sensor uses local pixel circuitry. It selects rows to read their voltages on column lines.

#block(breakable: false)[
  - Photon shot noise and readout noise vary between captures.
  - Dark-signal nonuniformity adds a fixed pattern.
  - Photo-response nonuniformity (PRNU) comes from relatively stable, multiplicative differences in photosite response.
]

== PRNU estimation and detection

=== From the sensor model to the residual

At a photosite, $I_0$ is the ideal intensity, $K$ is the small, repeatable gain variation, and $Theta$ represents other noise. The measured value contains the product $I_0 K$, so the contribution of PRNU grows with intensity until saturation.

$ I = I_0 (1+K) + Theta. $

Subtract the denoised reference $F(I_i)$ from each measured image $I_i$ to remove most scene structure. The remaining sensor term is proportional to the intensity. Use the measured intensity in place of the unknown ideal one, and collect the approximation error, remaining noise and denoising error in $Sigma_i$.

$ W_i = I_i - F(I_i) approx I_i K + Sigma_i. $

#plate("Lesson 9/Pics/lecture09-p43-prnu-residual-derivation.png", "In the residual, the intensity-weighted sensor pattern is separated from the remaining terms.", width: 73%, height: 40mm)

Bright, unsaturated flat fields contain little scene structure. Fit $K$ pixel by pixel across the reference residuals using least squares, with $I_i$ as the predictor.

$ hat(K) = frac(sum_i I_i W_i, sum_i I_i^2). $

=== Comparing a questioned image

For a questioned image $J$, compare its residual $J-F(J)$ with the expected pattern $J hat(K)$. Normalized cross-correlation (NCC) centers both aligned arrays before measuring their similarity.

$ rho = frac(⟨ X - overline(X), Y - overline(Y) ⟩, norm(X - overline(X)) norm(Y - overline(Y))). $

Compute $rho(s)$ across shifts. At the peak shift $s_p$, peak-to-correlation energy (PCE) compares the squared peak with the mean squared correlation over background shifts $cal(S)$. The unsigned form is

$ "PCE" = frac(rho(s_p)^2, frac(1, |cal(S)|) sum_(s in cal(S)) rho(s)^2). $

#grid(
  columns: (1.12fr, 0.88fr), gutter: 14pt, align: horizon,
  plate("Lesson 9/Pics/lecture09-p45-prnu-workflow.png", "PRNU estimation and comparison.", height: 40mm),
  [A strong match supports the candidate sensor, although compression, cropping, scaling, saturation and scene texture can make it harder to find. CFA regularity can help identify acquisition or processing characteristics shared across cameras of a model.],
)

#lesson(10, [Image and audio acquisition forensics]) <l10>

== PRNU in practice

The lecture recommends about 10–20 well-exposed, unsaturated flat fields per fingerprint. Both candidates in the demo were compared with the same office photo.

- The phone had no distinct correlation peak. Its PCE was about −1.2.
- The camera had a clear peak and a PCE of about 213, which supported a match.

The demo uses a signed version of the PCE from Lesson 9. A negative peak can therefore produce a negative score.

The estimated false-alarm probability of about $10^(-48)$ describes a score that high under the no-match model. Estimating the probability of camera origin would also require a model for matches and a prior.

== Digital camera model and CFA interpolation detection

In a single-chip camera, a *color filter array* (CFA) lets each photosite measure one color band. A Bayer $2 times 2$ tile has two green, one red and one blue site, so the camera has to estimate the missing values. This interpolation, called demosaicing, leaves regular correlations. Resizing can produce similar patterns.

In the green channel below, use the measured neighbors above and below each blank. The first marked value is $(10+12)/2=11$, and the second is $(12+6)/2=9$.

#plate("Lesson 10/Pics/lecture10-p10-green-channel-interpolation.png", "The left grid has only measured green samples. The right grid includes two estimates.", width: 76%, height: 39mm)

#flow([Predict from neighbors], [Compute residuals], [Estimate posterior weights], [Refit coefficients], [Fourier-test the map])

Fit a predictor in one color channel, using offsets $(u,v)$ in the neighborhood $cal(N)$. Set the center weight to zero so the predictor uses only nearby samples. The residual measures how closely the pixel follows the predictor.

$ hat(I)_(d)(x,y)=sum_((u,v) in cal(N)) alpha_(u,v) I(x+u,y+v),
  quad r(x,y)=I(x,y)-hat(I)_(d)(x,y). $

The E-step compares two models for each residual.

- If the pixel follows the interpolation model, use a zero-mean Gaussian with variance $sigma^2$.
- For the alternative, use uniform density $1/delta$ over the value range $delta$.

With equal priors, $w$ is the probability that the pixel follows the interpolation model.

$ L_"int"=frac(exp(-r^2/(2 sigma^2)), sigma sqrt(2 pi)),
  quad w(x,y)=frac(L_"int",L_"int"+1/delta). $

#grid(
  columns: (1.1fr, 1fr), gutter: 14pt, align: horizon,
  [In the M-step, refit the coefficients $alpha$ by minimizing $sum_(x,y) w(x,y) r(x,y)^2$ and update the variance. After convergence, take the Fourier magnitude of the map of final weights. Repeating interpolation sites can give distinct peaks, while resampling and compression affect their interpretation.],
  plate("Lesson 10/Pics/lecture10-p20-cfa-probability-maps-and-spectra.png", "Images, probability maps and their Fourier magnitudes.", height: 49mm),
)

== Compression

#flow([RGB to YCbCr], [Chroma sampling], [8 × 8 DCT], [Quantization], [Entropy coding])

- Baseline JPEG transforms each block into spatial-frequency coefficients, quantizes them and entropy-codes the symbols. Quantization loses information. Coarse steps can produce blocking or ringing.
- A lossless codec reconstructs the values it was given. GIF encodes palette indices losslessly, although conversion to the palette can discard colors first.

The DCT puts the block average, up to scale and level shift, in the DC coefficient. The AC coefficients describe variation. Many small ones become zero after quantization.

- In the lecture example, divide $(39,38,37,38)$ by the step size 2 and round down to get $(19,19,18,19)$.
- Multiply the indices by 2 to reconstruct $(38,38,36,38)$. The errors are $(1,0,1,0)$.

JPEG normally rounds to the nearest quantization level.

$ "MSE" = (1/N) sum_i (a_i - b_i)^2, quad "PSNR" = 10 log_10 (I_"max"^2 / "MSE"). $

- At the same peak level, higher PSNR means lower squared error. Some visible errors can still score well. Rate–distortion analysis compares error at a given bit rate.
- In video, motion compensation predicts a block from another frame and codes the remaining difference. At a constant bit rate, motion can come at the cost of quality. A constant-quality setting lets the bit rate vary.

== Structural similarity and JPEG quality

SSIM compares luminance, contrast and structure using local means $mu_a,mu_b$, variances $sigma_a^2,sigma_b^2$ and covariance $sigma_(a b)$. The constants $c_1,c_2$ stabilize the denominators.

$ "SSIM"(a,b) = frac(
    (2 mu_a mu_b+c_1)(2 sigma_(a b)+c_2),
    (mu_a^2+mu_b^2+c_1)(sigma_a^2+sigma_b^2+c_2),
  ). $

The lecture compares two JPEG encodings of a 24-bit RGB image at different quality factors (QF). Divide 24 by the compressed rate to get the reduction in size.

#grid(
  columns: (1.36fr, 1fr), gutter: 15pt, align: horizon,
  gridtable((0.6fr, 1fr, 1fr, 1.15fr), ([QF], [PSNR], [Rate], [Reduction]),
    [90], [41.26 dB], [2.31 bpp], [$24/2.31 approx 10.4$],
    [10], [31.98 dB], [0.31 bpp], [$24/0.31 approx 77.4$],
  ),
  plate("Lesson 10/Pics/lecture10-p25-jpeg-quality-comparison.png", "JPEG at quality factors 90 and 10. The magnified details show the change in blocking.", height: 45mm),
)

At quality factor 10, blocks are more visible in the sky. The quality factor is an encoder setting, while PSNR is measured from the reference and the reconstructed image.

== Double (multiple) JPEG compression

When both JPEG passes use the same block grid, the second quantizer receives coefficients that the first has already rounded to multiples of $Q_1$. Applying $Q_2$ to those values can leave gaps or peaks in the new histogram.

$ k_2 = "round"(Q_1 "round"(c / Q_1) / Q_2). $

#gridtable((0.91fr, 3.09fr), ([Passes], [Histogram effect in the example]),
  [$Q_1 = 3, Q_2 = 2$], [Reconstructed values 0, 3 and 6 give bins 0, 2 and 3 with upward ties. Some bins are skipped.],
  [$Q_1 = 2, Q_2 = 3$], [Values 2 and 4 map to the same bin. Several inputs can produce periodic high and low counts.],
)

#plate("Lesson 10/Pics/lecture10-p37-double-quantization-histograms.png", "The single- and double-compression histograms use the same final quantization step.", width: 84%, height: 44mm)

A pattern like this can support an earlier JPEG pass. Before interpreting it, check whether resizing or a shift in the block grid could have changed the pattern and whether routine platform processing could explain the second pass.

== Digital audio recorders

#flow([Air pressure], [Microphone voltage], [Sampling and quantization], [Digital encoding])

- An analog-to-digital converter samples and quantizes the microphone signal.
- In MP3, a filter bank and a psychoacoustic model guide how the encoder allocates bits.
- During playback, a digital-to-analog converter and a reconstruction filter produce a continuous signal.

== Audio forensics

Abrupt changes in background noise, reverberation, codec traces or hum can help locate discontinuities and test the stated recording chain.

Electrical network frequency (ENF) varies slightly around 50 or 60 Hz. When a recording picks up those variations, compare their timing with grid reference data. The comparison needs adequate signal quality and reference coverage.

#flow([STFT on overlapping windows], [Keep the fundamental and harmonics], [Track the combined spectral peak], [Compare with the grid reference])

For each window, combine power near the fundamental $f_0$ and its harmonics. Evaluate $S(f)=sum_(k=1)^L w_k P_(B,k)(k f)$ for frequencies $f$ near $f_0$, where $P_(B,k)$ is the band-limited power spectrum around harmonic $k$ and $w_k$ its weight. The peak gives one point of the ENF trajectory. Devices on the same synchronous grid can share these fluctuations.

#plate("Lesson 10/Pics/lecture10-p47-enf-grid-examples.png", "Examples of ENF trajectories estimated at different grid locations.", width: 90%, height: 32mm)

Direct sound usually arrives before reflections. The delays and decay reveal something about the room and its geometry, which the model $y(t)=x(t) * h(t)$ represents with the impulse response $h$. The symbol $*$ denotes convolution.

Dynamic, condenser and electret microphones can leave different traces, but the recording setup affects what can be measured. Features such as MFCC, LPCC or perceptual linear prediction coefficients can be compared with reference data. Overlap between devices, room acoustics and subsequent processing limit attribution.

#lesson(11, [Multimedia analysis and forensic reporting]) <l11>

== Quality enhancement

Work from a copy and pick the enhancement for the defect you can see or hear. Comparing the result with the original helps tell whether an apparent detail was present before processing.

#gridtable((1.1fr, 2.9fr), ([Problem], [Method and limitation]),
  [Low contrast], [Stretch a narrow intensity range, apply gamma or use histogram equalization. Gamma below 1 brightens normalized midtones when used as the exponent. Equalization can amplify noise.],
  [Soft edges], [Unsharp masking adds a scaled high-pass residual to the original. It can also amplify noise or halos.],
  [Small subject], [Interpolate to enlarge for inspection. Resolution can improve with aligned independent frames. Interpolation alone adds no measured detail.],
  [Blur or distortion], [Deblur with a suitable model, correct lens distortion, or use a four-point planar perspective transform. Poor estimates create artifacts.],
  [Video and noise], [Register and integrate frames, stabilize motion, deinterlace fields or demultiplex multiple camera streams. Misalignment causes ghosting.],
  [Audio interference], [Listen, inspect a spectrogram, select frequency bands and reduce hum, clicks or reverb. Shared frequency content can cause loss of speech.],
)

== Contrast and sharpening calculations

For normalized intensity $I$, the power law first gives $J=I^gamma$. Then map the intended interval $[m,M]$ of $J$ to $[0,1]$ using the rescaling below. The limits can be chosen for the case or taken from the observed minimum and maximum, so record which ones you used.

$ I' = frac(J-m, M-m), quad M != m. $

Histogram equalization uses the cumulative histogram rather than a fixed power law. In the 8-bit implementation, let $C(g)$ be the cumulative count at level $g$, $C_"min"$ the first nonzero cumulative count and $N$ the number of pixels. Subtracting $C_"min"$ maps the first occupied level to zero. A constant image has $N=C_"min"$ and can be left unchanged.

$ g' = 255 frac(C(g) - C_"min", N - C_"min"). $

Unsharp masking adds a scaled residual, $I_"out" = I + k (I - G * I)$, where $G*I$ is the blurred image. The lecture also gives this sharpening kernel.

$ K = mat(0,-1,0; -1,5,-1; 0,-1,0). $

Its weights sum to 1, so a constant region keeps its value away from boundaries. The negative neighbors boost local differences around edges.

== Audio enhancement

#block(breakable: false)[
  A frequency filter can reduce noise concentrated in a band. Speech in that band also changes, and clearer words can still leave speaker attribution uncertain. The vocal separation example uses time and frequency together.

  1. Use the STFT and estimate the repetitive background from similar frames.
  2. Apply soft masks to separate foreground and background magnitudes.
  3. Use phase information and the inverse STFT to reconstruct the waveform for listening.
]

== Low-light face example

#flow([Original frame], [Denoise], [Adjust gamma], [Sharpen], [Crop and enlarge])

#grid(
  columns: (1.42fr, 1fr), gutter: 15pt, align: top,
  plate("Lesson 11/Pics/page-025-figure-01.png", "Original frame. The face is small and the scene is dark.", height: 50mm),
  plate("Lesson 11/Pics/page-031-figure-01.png", "The 70 × 70 crop enlarged 3× to 210 × 210.", height: 50mm),
)

The selected region starts at row 350, column 290 in the worked report. Denoising and contrast adjustment make the face easier to inspect before sharpening. Enlarging the region gives a clearer view of the same captured samples.

- The report example lists $m=0.1$, $M=0.5$ and $gamma=1.1$.
- The demonstration code stretches the observed intensity range first, then raises normalized intensities to the power 1.1.

An exponent of 1.1 darkens intermediate values on its own. The preceding stretch can still brighten the result. Record the order and limits used for each output.

== How to write a report

#gridtable((1.13fr, 2.87fr), ([Section], [What to include]),
  [Executive summary], [Question, work performed and a direct answer.],
  [Evidence and materials], [Received and produced files with identifiers and hashes, plus tools, versions, environment and appendices.],
  [Acquisition and analysis], [Explain which portions were extracted and why, then give procedures, parameters and observations.],
  [Conclusions], [Answer the question with supporting observations, remaining uncertainty and alternative explanations.],
)

Supply the files, software details and parameters a second examiner would need to reproduce the result. In the report, make clear which observations the conclusion relies on.

#lesson(12, [Multimedia integrity]) <l12>

== Image forgery

#gridtable((1.13fr, 2.87fr), ([Question], [Trace or test]),
  [Did parts come from different sources?], [Check local consistency of PRNU, CFA, noise and double-JPEG traces. A splice can create a footprint boundary.],
  [Was content copied within the image?], [Locate repeated patches or features, then verify the geometry. Naturally repeated texture can yield false matches.],
  [Does scene physics fit?], [Check shadow convergence, lighting estimates and planar reflections. Perspective and measurement error affect the test.],
  [Does a video fit its claimed scene?], [Compare motion after perspective correction and check whether audio reverberation agrees with visual geometry.],
)

#plate("Lesson 12/Pics/lecture12-p06-butterfly-splice-and-local-footprints.png", "Local PRNU, CFA and double-JPEG traces can disagree in a composite.", width: 87%, height: 49mm)

- With a single light source, lines joining object points to their shadows constrain where the light should appear in the image.
- Point and reflection pairs in a planar mirror give similar constraints.

If the lines fail to converge as expected, check the scene and projection assumptions before attributing the disagreement to an edit.

#plate("Lesson 12/Pics/lecture12-p12-snow-scene-shadow-comparison.png", "Compare the projected shadow lines in the original and synthetic snow scenes.", width: 84%, height: 39mm)

Forensically offers several checks on the same image.

- Clone detection locates repeated regions.
- Noise analysis can flag local differences.
- Error-level analysis (ELA) shows where recompression changes the image most. Texture and prior compression can affect those changes, so compare the result with the other checks.

== Multimedia forgery as a cybersecurity issue

- A face swap, reenactment or synthesized face can leave clues in texture, frame-to-frame consistency or the frequency domain.
- One JPEG test compares the first digits of the magnitudes of nonzero quantized DCT coefficients with a reference such as Benford's law, $P(D=d)=log_10(1+1/d)$. Processing or a mismatched reference can also produce unusual counts, so check other evidence before inferring manipulation.

== Data hiding: watermarking and steganalysis

#gridtable((1.12fr, 2.88fr), ([Term], [Goal]),
  [Watermarking], [Associate a mark with the host to indicate origin or ownership, authenticate it or track a copy. A detector can test whether the mark is present.],
  [Steganography], [Conceal the presence of a message in a cover. Steganalysis seeks evidence of embedding.],
  [Cryptography], [Protect message contents while the existence of the message can remain visible.],
  [Fingerprinting], [Embed a recipient-specific identifier to trace a distributed copy.],
  [Reversible hiding], [Recover the message and recover the original host exactly.],
  [Fragile vs robust], [A fragile mark changes after editing. A robust mark is designed to survive ordinary processing.],
)

=== A model for data hiding

#gridtable((1.12fr, 2.88fr), ([Family], [What carries the symbol]),
  [Additive spread-spectrum], [The mark adds a keyed pulse across many samples. The original host contributes interference during blind recovery.],
  [Quantization-based], [The symbol selects a quantizer, so the reconstruction levels carry the message. The ideal model removes the additive host-interference term.],
  [STDM], [Spread-Transform Dither Modulation quantizes the host projection along a spreading direction.],
)

#flow([Analyze host], [Generate keyed code], [Embed mark], [Process or transmit], [Detect or decode])

In the simplest model, the marked sample is $y=x+alpha b$ for a bit $b=-1$ or $+1$. If the original $x$ is available, subtract it and use the sign to recover $b$. A blind detector instead has to estimate or suppress the host contribution.

=== Constructing the pulse

1. Use the key to split an $N times N$ image into $M$ non-overlapping tiles $T_i$. Equal tiles have $N^2/M$ pixels each, and each tile carries one symbol $b_i$.
2. Set the perceptual mask $alpha[n]$ so the mark can be stronger where the change is harder to see. In the lecture example, the mask is the magnitude $sqrt(h[n]^2+v[n]^2)$ of the smoothed horizontal and vertical gradients.
3. Multiply the mask by the keyed pseudorandom sequence $s[n]$, which has zero mean and unit variance, to form the pulse.

$ p_(i)[n] = cases(alpha[n] s[n] "if" n in T_i, 0 "otherwise"),
  quad w[n] = sum_(i=0)^(M-1) b_i p_(i)[n],
  quad y[n] = x[n] + w[n]. $

#plate("Lesson 12/Pics/lecture12-p44-spread-spectrum-encoder.png", "The encoder combines the perceptual mask and keyed sequence, assigns the bits to tiles and adds the mark to the host.", width: 69%, height: 38mm)

=== Detection strategy and performance

On one tile, let $bold(p)$ be the recovered pulse and $gamma$ the embedding strength. Correlating the marked samples with that pulse adds the bit's contributions across the tile. The host term can still interfere with the sign decision.

$ bold(y) = bold(x) + gamma b bold(p), quad hat(b) = "sgn"(⟨bold(y), bold(p)⟩). $

$ ⟨bold(y), bold(p)⟩ = ⟨bold(x), bold(p)⟩ + gamma b norm(bold(p))^2. $

The second term adds coherently across the tile. The first is host interference, which tends to cancel when the samples and pulse are uncorrelated. In the lecture's independent zero-mean Gaussian host model with equally likely bits, the sign test is optimal.

#plate("Lesson 12/Pics/lecture12-p45-detection-and-decoding-workflow.png", "Preprocess, synchronize with the key, then detect presence or decode payload.", width: 75%, height: 35mm)

- For presence detection, the ROC curve plots the detection rate against the false-alarm rate as the threshold varies.
- For message recovery, the bit error rate (BER) is the fraction of bits decoded incorrectly.

Stronger embedding or more samples per bit can reduce errors. A stronger mark may be more visible, and using more samples per bit leaves room for fewer bits. Compression, filtering and geometric changes can weaken the mark or put the detector out of sync.

#lesson(13, [Social media, IoT and anomaly detection]) <l13>

== Social Media Forensics

#flow([Collect posts and metadata], [Build a timeline], [Map interactions], [Compare related copies])

- Arrange posts, mentions, comments and group activity on a timeline. A graph can represent users or content as nodes and interactions as edges.
- Save the context, identifiers, timestamp and collection method. A post may change or disappear, and a platform export may show only part of the activity.
- Use other records to establish who controlled an account at the time.

When several versions of an image circulate, estimate how much each pair differs and use those distances to build a weighted graph. The resulting phylogeny proposes which versions were derived from others. Cropping, recompression and missing versions can make the original hard to identify.

#plate("Lesson 13/Pics/lecture13-p10-image-phylogeny-tree.png", "Directed tree of possible parent–child relationships between image versions.", width: 75%, height: 45mm)

== IoT Forensics

#gridtable((0.95fr, 3.05fr), ([Level], [Potential evidence]),
  [Device], [Firmware, sensor values, local settings, logs and storage. Proprietary hardware can limit access.],
  [Network], [Connections, packets, protocol behavior and timings. Visibility and encryption matter.],
  [Cloud or app], [Accounts, configuration, commands, backups and remote logs. Access depends on provider and retention.],
)

- Identify which devices and cloud services interact before changing the system's state.
- Preserve short-lived logs. Use identifiers and locations alongside timestamps, since clock drift can put related events at different times.
- Record any limits on recovery, such as a proprietary format or data held remotely.

A voice assistant can leave evidence on the device and in a provider's records. Strava activity aggregates can reveal repeated routes around sensitive locations. In either case, check who could have generated the records behind the inference.

== Anomaly detection

What counts as an anomaly depends on the expected behavior. Noise or a routine change can produce a high score if the baseline is too narrow. WDAD assumes that anomalies follow a well-defined distribution, which is hard to justify for new faults, changing environments or rare events with few labels.

#gridtable((0.9fr, 3.1fr), ([Type], [Definition and example]),
  [Point], [A single unusual observation, such as a large isolated spike.],
  [Contextual], [Unusual for its circumstances, such as a common temperature observed at the wrong season.],
  [Collective], [A segment or group is unusual even when its individual values look normal.],
)

For a time series with a trend or seasonal pattern, subtract those components before scoring the residual. Otherwise an ordinary seasonal change can look anomalous.

#gridtable((1.12fr, 2.88fr), ([Family], [Operating idea and limitation]),
  [Statistical or predictive], [Score departures from a model of nominal behavior. A change in context can make that model unreliable.],
  [Distance and density], [Compare neighbors or local density. The result depends on scaling, dimensionality and neighborhood size.],
  [Isolation], [Random partitions tend to isolate unusual samples in fewer splits. The score depends on the data and normalization.],
  [Reconstruction], [Score a learned model's reconstruction error, which may be small even for unusual inputs.],
)

- Supervised learning uses labels for both nominal and anomalous observations.
- Clean nominal training fits a model on normal examples and tests it on a mixture.
- Positive–unlabeled learning uses labeled examples from one class and a mixture with unknown labels.
- Unsupervised methods use the structure of the unlabeled data. For example, they can look for sparse or isolated observations.

=== Binary metrics

#gridtable((1.12fr, 2.88fr), ([Metric], [Calculation or use]),
  [Precision and recall], [$"PPV" = "TP"/("TP"+"FP")$ and $"TPR" = "TP"/("TP"+"FN")$.],
  [Specificity and FPR], [$"TNR" = "TN"/("TN"+"FP")$ and $"FPR" = 1 - "TNR"$.],
  [F1 and accuracy], [$F_1 = 2 "TP"/(2 "TP" + "FP" + "FN")$. Accuracy is the fraction of correct decisions and can hide missed rare events.],
  [G-mean], [$sqrt("TPR" "TNR")$ combines recall for anomalies and for nominal observations.],
  [ROC and PR], [ROC compares TPR and FPR. PR compares precision and recall across thresholds.],
)

TP and TN count true positives and true negatives. FP count false alarms, and FN count misses. With 12 true positives, 3 false alarms and 8 misses, precision is 0.80 and recall is 0.60. Moving the threshold depends on the costs of misses and unnecessary alerts.

The Matthews correlation coefficient (MCC) uses all four entries of the confusion matrix. When anomalies are rare, compare it and recall with accuracy to see whether a high overall score hides missed anomalies.

$ "MCC" = frac(
    "TP" "TN" - "FP" "FN",
    sqrt(("TP"+"FP")("TP"+"FN")("TN"+"FP")("TN"+"FN")),
  ). $

#plate("Lesson 13/Pics/lecture13-p46-binary-metric-comparison.png", "Several detectors have nearly identical accuracy but very different recall and MCC.", width: 90%, height: 61mm)

=== Change-point and window metrics

Point detection labels observations. Change-point detection locates boundaries between regimes, which can mark the start or end of an anomalous interval. A boundary can also separate two nominal regimes.

#plate("Lesson 13/Pics/lecture13-p43-point-vs-change-detection.png", "The upper plot labels individual observations. The lower plot marks changes at the boundaries of intervals.", width: 80%, height: 62mm)

Match each detected change time $hat(t)_i$ to a reference time $t_i$ before summarizing errors. For the $m$ matched pairs, $e_i=hat(t)_i-t_i$ is positive for a late detection and negative for an early one.

#gridtable((1.05fr, 1.18fr, 1.77fr), ([Metric], [Formula], [What it measures]),
  [MAE], [$frac(1,m) sum_i |e_i|$], [Typical error magnitude without regard to direction.],
  [MSD], [$frac(1,m) sum_i e_i$], [Average signed error. Early and late detections can cancel.],
  [MSE], [$frac(1,m) sum_i e_i^2$], [Mean squared error, which gives large errors more weight.],
  [RMSE], [$sqrt("MSE")$], [Squared-error summary in the same time units as the detections.],
)

- Average detection delay (ADD) averages lags under a specified alarm policy. For the same matched events, it equals MAE if all errors are delays.
- For anomalous intervals, NAB rewards earlier alerts within a window and penalizes false alarms and missed windows.
- The Rand index is the fraction of all pairs of time points that both segmentations group together or both keep apart.

= Worked exercises

== Local Outlier Factor <lof>

#let feature-plot(points, target) = block(
  width: 145pt, height: 140pt, breakable: false,
  {
    let x(i) = 20pt + i * 18pt
    let y(i) = 7pt + (6 - i) * 18pt
    for i in range(7) {
      place(top + left, dx: x(i), dy: y(6), line(end: (0pt, 108pt), stroke: 0.45pt + border))
      place(top + left, dx: x(0), dy: y(i), line(length: 108pt, stroke: 0.45pt + border))
      place(top + left, dx: x(i) - 2pt, dy: y(0) + 4pt, text(size: 7pt, str(i)))
      place(top + left, dx: x(0) - 9pt, dy: y(i) - 4pt, text(size: 7pt, str(i)))
    }
    place(top + left, dx: x(0), dy: y(6), rect(width: 108pt, height: 108pt, stroke: 0.7pt + blue))
    place(top + left, dx: x(3) - 3pt, dy: y(0) + 13pt, text(size: 9pt, [$x_1$]))
    place(top + left, dx: 0pt, dy: y(3) - 5pt, text(size: 9pt, [$x_2$]))
    for (i, (a, b)) in points.enumerate() {
      let n = i + 1
      place(
        top + left, dx: x(a) - 7pt, dy: y(b) - 7pt,
        circle(
          radius: 7pt,
          fill: if n == target { rgb("#9dc5ef") } else { pale },
          stroke: 0.75pt + blue,
          align(center + horizon, text(size: 8pt, str(n))),
        ),
      )
    }
  },
)

=== Exercise 2.1

Find the outlier score of point 6 at $k=2$ using Euclidean distance. Points tied at the second-neighbor distance all count, so point 6 has three neighbors even though $k=2$.

#flow([Find kth-neighbor distance], [List all neighbors within it], [Compute reachability density], [Compare densities])

#grid(
  columns: (0.95fr, 2.05fr), gutter: 9pt, align: horizon,
  feature-plot(((3, 3), (4, 1), (1, 4), (3, 5), (5, 5), (1, 1)), 6),
  gridtable((0.7fr, 1.05fr, 1.3fr), ([Point], [$d_2$], [Neighbors]),
    [6], [3], [1, 2, 3],
    [1], [$sqrt(5)$], [2, 3, 4],
    [2], [3], [1, 6],
    [3], [$sqrt(5)$], [1, 4],
    [4], [2], [1, 5],
  ),
)

*Reachability distance* from $i$ to neighbor $j$ uses the neighbor's $k$-distance $d_(k)(j)$. Local reachability density is the inverse of the mean reachability distance.

$ r_(k)(i,j)=max(d(i,j), d_(k)(j)), quad "LRD"_(k)(i)=frac(|N_(k)(i)|, sum_(j in N_(k)(i)) r_(k)(i,j)). $

- Point 6 has reachability distances $sqrt(8)$, 3 and 3, so $"LRD"_(2)(6) = 3/(sqrt(8)+6) approx 0.3398$.
- The same calculation gives 0.4146, 0.3820 and 0.4472 for points 1, 2 and 3, respectively.

$ "LOF"_(k)(i)=frac(1, |N_(k)(i)|) sum_(j in N_(k)(i)) frac("LRD"_(k)(j), "LRD"_(k)(i)), quad "LOF"_(2)(6) approx 1.22. $

Point 6 has a lower local density than its neighbors, so its score is above 1. A score near 1 means the densities are comparable. The course solution reports 1.21 because it rounds the intermediate densities. Using the full values gives about 1.22.

#text(size: 9pt)[The plot and data come from Exercise 2.1 in the course handout (pp. 8–9).]

== Isolation Forest

=== Exercise 3.1

Construct two isolation trees and find how many feature splits it takes to isolate point 5 in each one. The exercise gives an expected depth of 1.7 to use in the score.

#grid(
  columns: (0.95fr, 2.05fr), gutter: 9pt, align: horizon,
  feature-plot(((3, 3), (4, 1), (1, 4), (3, 5), (5, 5)), 5),
  gridtable((0.6fr, 1.95fr, 0.58fr), ([Tree], [Path of point 5], [Depth]),
    [1], [$x_1 > 4.5$ immediately leaves only point 5.], [1],
    [2], [$x_2 > 4.5$ leaves points 4 and 5. Then $x_1 > 4$ keeps only point 5.], [2],
  ),
)

- For the remaining branches of Tree 1, split at $x_2=4.5$ to separate point 4, at $x_1=2$ to separate point 3 and at $x_2=2$ to split points 1 and 2.
- For the lower branch of Tree 2, split at $x_1=2$ to separate point 3 and at $x_2=2$ to split points 1 and 2.

Average depth is $(1+2)/2 = 1.5$. Using the supplied expected depth as normalization, the score is

$ s(5)=2^(-1.5/1.7) approx 0.5425. $

The score increases as the path gets shorter. Here 0.5 corresponds to the expected depth, so the higher score means point 5 is isolated sooner than expected. A threshold for flagging actual cases still depends on the implementation and task.

#text(size: 9pt)[The plot and data come from Exercise 3.1 in the course handout (pp. 15–18). Its final score table uses 0.5 as the reference.]

== Mixed recall and open answers <recall>

Draw 15 mixed questions from the quiz and try two prompts without notes. When you check your answers, also review the questions you guessed correctly.

#gridtable((1.14fr, 2.86fr), ([Open question], [Answer structure]),
  [Evidence handling], [Four phases → IRS, DEFR, DES and FLM → powered state and scope → hash, master copy and custody.],
  [IDS], [Purpose → HIDS, NIDS and hybrid → triggers → false positives, visibility and corroboration.],
  [Camera footprints], [Optics, CFA, sensor and encoding → estimate and compare PRNU → distinguish model-level from sensor-specific support → limits.],
  [Anomaly detection], [Types and WDAD → learning conditions and method choice → metrics, threshold and trade-offs.],
)

For practice with calculations, alternate Dempster–Shafer A.5/A.6, LOF 2.1 and Isolation Forest 3.1. In each case, finish by saying what the result means for the problem.
