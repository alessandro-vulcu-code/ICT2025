#set document(title: "Digital Forensics and Biometrics - All lessons")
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
#let table-border = rgb("#62758d")
#let blue = rgb("#4472a8")

#let note-box(title, body) = block(
  width: 100%,
  breakable: false,
  fill: pale,
  stroke: (left: 1.6pt + blue),
  inset: (x: 9pt, y: 6pt),
  above: 0.7em,
  below: 0.7em,
)[#strong[#title.] #body]

// Fit the image inside both limits without cropping or reserving empty space.
#let lesson-image(path, alt: none, max-height: 100mm) = layout(area => {
  let by-height = image(path, alt: alt, height: max-height)
  if measure(by-height).width <= area.width {
    by-height
  } else {
    image(path, alt: alt, width: area.width)
  }
})

#let image-row(..panels) = {
  let cells = panels.pos()
  block(breakable: false, grid(
    columns: (1fr,) * cells.len(),
    column-gutter: 5mm,
    align: center + horizon,
    ..cells,
  ))
}

#show figure.caption: set text(size: 9pt)
#show table: set table(stroke: 0.65pt + table-border, inset: (x: 7pt, y: 5pt))

= Introduction to digital forensics and biometrics
<introduction-to-digital-forensics-and-biometrics>
== What is digital forensics?
<what-is-digital-forensics>
#note-box([Definition --- Digital forensics])[
Digital forensics applies scientific methods to identify, collect, examine and analyse data while preserving information integrity and maintaining a strict chain of custody.
]

- #strong[Integrity] means preserving the evidence against alteration.
- #strong[Chain of custody] records its handling and transfers so that its history remains traceable.

An investigation needs both sound technical results and a documented history of how the evidence was handled.

== Need for digital forensics
<need-for-digital-forensics>
Organisations depend on large amounts of valuable data. When data are damaged, stolen or compromised, forensic analysis reconstructs what occurred. It also helps explain security breaches, attacks, failures and industrial malfunctions.

Cybercrime cost projections show the economic scale, though they do not capture every consequence for the people affected.

#image-row(
  figure(lesson-image("Lesson 1/Pics/lecture01-p15-cybercrime-projection.png", alt: "Projected cybercrime costs from 2020 to 2031"),
    caption: [
      Projected cybercrime costs from 2020 to 2031
    ]
  ),
  figure(lesson-image("Lesson 1/Pics/lecture01-p15-economic-scale-comparison.png", alt: "Projected 2026 national GDP values alongside a cybercrime cost estimate, in trillions of dollars"),
    caption: [
      Projected 2026 national GDP values alongside a cybercrime cost estimate, in trillions of dollars
    ]
  ),
)

The GDP comparison is only a way to show scale: cybercrime costs are not a country's GDP. Affected sectors include critical infrastructure, banking, telecommunications, technology, chemicals, energy and transport.

== Security vs.~forensics
<security-vs.-forensics>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Cyber Security], [Digital Forensics],),
    table.hline(),
    [Policies and practices to prevent and monitor unauthorised access, misuse or modification.], [Examination of devices, data and network traffic to reconstruct events and their causes.],
    [Primarily protects systems and information.], [Usually investigates after an incident or alteration.],
  )]
  , kind: table
  )

The fields are closely connected: understanding how an incident happened can inform protection. Forensics also applies to non-criminal events, such as faults in an industrial process.

== The six questions of a forensic investigation
<the-six-questions-of-a-forensic-investigation>
A forensic investigation seeks answers to six questions:

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Question], [Information sought],),
    table.hline(),
    [#strong[Who?]], [Suspect, victim, account, device or IP address involved.],
    [#strong[What?]], [The event: data theft, malware infection, image manipulation, etc.],
    [#strong[When?]], [Timeline and duration, using timestamps, logs and creation/edit dates.],
    [#strong[Where?]], [Physical location, device, server or network segment.],
    [#strong[Why?]], [Motivation or objective.],
    [#strong[How?]], [Tools, exploits, credentials, malware or social engineering used.],
  )]
  , kind: table
  )

A #strong[digital ID], such as an account or IP address, must be distinguished from a person's #strong[biological ID]. Linking the two is essential in an #emph[“Onlife”] world, where online and offline activities are blended. A digital identifier alone does not establish the real person responsible.

#strong[Biometrics] measures physical characteristics or personal traits to recognise individuals. It helps connect digital evidence to a real identity.

Time, duration and location also affect the interpretation of events. For example, a breach lasting months differs from one lasting hours, and the country involved can affect applicable rules.

The expert's task is to #strong[establish facts supported by the evidence]. Deciding guilt is not the expert's role. If the evidence does not support a conclusion, the expert must say so.

== Why forensics uses biometrics
<why-forensics-uses-biometrics>
The central question is: #strong[who is the person associated with this evidence?] Possible outcomes are:

- #strong[Individualization:] association with a particular individual.
- #strong[Exclusion:] exclusion of a candidate as the source.
- #strong[Inconclusive:] insufficient information to support either outcome.

These are possible conclusions, not a guarantee that every trace identifies someone.

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Aspect], [Forensic use], [Operational biometric recognition],),
    table.hline(),
    [Timing], [After the event.], [May operate before or during an event, e.g.~access control.],
    [Measurement], [The available trace determines what can be measured.], [The system can select the trait and acquisition conditions.],
    [Collection], [Often manual; evidence is frequently low quality.], [Often automated and may require a real-time response.],
    [Uncertainty], [The original event generally cannot be repeated to obtain a better trace.], [An inconclusive acquisition can often be repeated.],
    [Communication], [Findings must be explained to a court or jury.], [Output is typically expressed numerically.],
  )]
  , kind: table
  )

A #strong[false non-match] fails to associate measurements from the same person. A #strong[false match] associates measurements from different people. Forensic searches and surveillance prioritize avoiding missed matches. Access control prioritizes avoiding false matches that admit unauthorized users.

Forensic traces may be accidental, partial or deliberately obscured. Report conclusions and limitations clearly enough for a reader without a scientific background to understand them.

== Some examples
<some-examples>
- #strong[Allianz Life:] social engineering enabled access to a third-party cloud system and personal data. Forensics helps reconstruct access and determine what data were affected.
- #strong[SHAMS II:] more than #strong[100,000 facial images] were extracted from extremist visual material, filtered and processed through INTERPOL's facial-recognition system. The example combines digital evidence processing with biometrics.
- #strong[Clearview:] a facial-recognition database built from images scraped online illustrates why an investigation must also consider how data were collected.
- #strong[Industrial anomaly detection:] reconstructing a failure can support production quality and safety.

== Digital evidence
<digital-evidence>
#strong[Digital evidence (DE)] consists of digital devices or data, including files, images and network streams, relevant to an investigation.

Digital forensics initially focused heavily on computer storage, including hidden or deleted files. Its scope now includes many interconnected domains:

#figure(lesson-image("Lesson 1/Pics/lecture01-p20-digital-forensics-domains.png", alt: "Digital forensics domains: computer, network, cloud, AI, OSINT, mobile, multimedia, social media, automotive/GPS and IoT"),
  caption: [
    Digital forensics domains: computer, network, cloud, AI, OSINT, mobile, multimedia, social media, automotive/GPS and IoT
  ]
)

Different domains require different acquisition and analysis techniques, while retaining the same need for preservation and traceability.

== From digital evidence to a person's identity
<from-digital-evidence-to-a-persons-identity>
Biometric traits fall into two broad groups:

- #strong[Physiological:] characteristics of the body, such as fingerprints, face, hand, eyes, DNA and anthropometric measurements.
- #strong[Behavioral:] characteristics of actions, such as voice, signature, gait, keystroke dynamics and social interactions.

#figure(lesson-image("Lesson 1/Pics/lecture01-p21-biometric-traits.png", alt: "Original classification of physiological and behavioral biometric traits"),
  caption: [
    Original classification of physiological and behavioral biometric traits
  ]
)

Other physiological signals include heart activity, EEG, muscle activity and skin conductance. The choice of trait depends on the application, available measurements and required reliability. Combining traits can provide more information. For example, a phone's motion sensors may reveal a walking pattern different from its owner's.

== Topics in digital forensics
<topics-in-digital-forensics>
Digital forensics covers evidence handling, disk, network, multimedia and social media analysis, biometric identification, reporting and legal issues. Machine learning and deep learning can help analyze evidence and understand attacks that use these techniques.

#figure(lesson-image("Lesson 1/Pics/lecture01-p22-course-roadmap.png", alt: "Digital investigation workflow covering evidence handling, enhancement, analysis, machine learning and explainability"),
  caption: [
    Digital investigation workflow covering evidence handling, enhancement, analysis, machine learning and explainability
  ]
)

#strong[XAI] denotes explainable artificial intelligence: investigative results must be understandable and justifiable.

== Acquiring digital evidence
<acquiring-digital-evidence>
=== Volatile digital evidence
<volatile-digital-evidence>
If investigators unplug a compromised baby camera, they may lose #strong[volatile information] such as active connections and network state. Check what could disappear before changing the device's power state.

=== Acquiring and preserving digital evidence
<acquiring-and-preserving-digital-evidence>
#strong[ISO/IEC 27037:2012] provides guidelines for identifying, acquiring and preserving digital evidence.

- #strong[ISO:] International Organization for Standardization; develops technical standards across many fields.
- #strong[IEC:] International Electrotechnical Commission; focuses on electrical, electronic and related technologies.

=== Other standards
<other-standards>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Standard], [Purpose],),
    table.hline(),
    [ISO/TR 15801:2009], [Trustworthiness and reliability of electronically stored information.],
    [ISO/IEC 17020:2012], [Requirements for bodies performing inspection.],
    [ISO/IEC 17025:2005], [Competence of testing and calibration laboratories.],
    [ISO/IEC 27000:2012], [Information security management overview and vocabulary.],
    [ISO/IEC 27041], [Ensuring investigative methods and processes are fit for purpose.],
    [ISO/IEC 27042], [Analysis and interpretation of digital evidence, including validity and reproducibility.],
    [ISO/IEC 27043], [Models and guidelines for incident investigation processes.],
  )]
  , kind: table
  )

A shared vocabulary also helps different organisations exchange evidence consistently.

=== ISO IEC 27037/2012
<iso-iec-270372012>
Handling digital evidence involves four phases:

+ #strong[Identification (inspection):] identify potential sources of relevant digital evidence.
+ #strong[Seizure (virtual):] take control of the relevant evidence or device.
+ #strong[Acquisition:] obtain the digital information contained in the source.
+ #strong[Preservation (conservation and sealing):] protect the evidence against alteration and maintain its integrity.

#strong[Collection] refers to taking possession of a device. #strong[Acquisition] refers to obtaining its data.

The material is already digital. Converting analogue sources, such as film or magnetic recordings, into digital form is outside the scope described here.

=== ISO IEC 27037/2012: memory devices
<iso-iec-270372012-memory-devices>
Covered sources include computer storage, removable media, phones, memory cards, GPS/navigation systems, cameras and CCTV, networked computers and network devices. Connected appliances, smart sensors and other IoT devices may also store relevant information.

#figure(lesson-image("Lesson 1/Pics/lecture01-p28-digital-devices-and-peripherals.png", alt: "Digital devices, devices with memory and peripherals, with examples of hardware"),
  caption: [
    Digital devices, devices with memory and peripherals, with examples of hardware
  ]
)

A device's everyday function does not determine its forensic value: the relevant question is whether it acquires or stores information useful to the investigation.

=== Requirements
<requirements>
- #strong[Pertinence:] evidence must be relevant to the investigation. Document why it is worth acquiring; possession of a digital device alone does not make its acquisition justified.
- #strong[Reliability:] preserve authenticity and integrity. Document operations so that the process can be examined and reproduced.
- #strong[Adequateness:] choose appropriate evidence, quantity and methods. A complete copy or physical seizure is not always necessary or feasible; the case, resources, system and applicable legal framework matter.
- #strong[Verificability:] a third party must be able to examine the actions, methods and procedures. Those handling evidence must justify their decisions.
- #strong[Repeatability:] obtain consistent results using the same method, procedures, tools and conditions.
- #strong[Reproducibility:] obtain consistent results using the same method with different tools or conditions.
- #strong[Provable:] demonstrate and justify why the chosen method was the best feasible option.

#strong[DEFR] and #strong[DES] denote the digital evidence first responder and digital evidence specialist involved in handling evidence.

Adequateness also requires considering operational consequences: seizing a phone differs from removing the computer controlling a power plant. Acquiring more data increases time, cost and the amount that must be analysed.

AI results can depend on the trained model and training data. A result alone is insufficient: the method and relevant materials must support verification and reproducibility. Investigative usefulness does not automatically establish that a result is suitable for presentation as evidence.

Some recovery procedures can irreversibly alter or destroy a damaged source. Before such an operation, document why it is necessary and why the available alternatives are inadequate.

=== Scope of ISO/IEC 27037:2012
<scope-of-isoiec-270372012>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Included in the scope described], [Outside that scope],),
    table.hline(),
    [Logging operations and maintaining documentation.], [Country-specific legal rules.],
    [Chain of custody and traceability.], [Evidence analysis techniques.],
    [Planning priorities.], [Specific technical instruments.],
    [Protection, sealing and packaging.], [Report writing and presentation.],
    [Physical or virtual transport.], [Handling analogue data.],
    [Roles and responsibilities in evidence transfers.], [],
  )]
  , kind: table
  )

#strong[Logging] records what was done. The #strong[chain of custody] traces who controlled or accessed the evidence, when, and why it was transferred. Both help make the investigation verifiable.

#pagebreak(weak: true)
= DE acquisition
<de-acquisition>
== Roles in handling digital evidence
<roles-in-handling-digital-evidence>
Suppose an attacker compromises a computer. Its files, storage and current state may reveal what changed and how the attack occurred. Different actors handle this #strong[digital evidence (DE)] at different stages.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p03-attacker-and-evidence.png", alt: "Compromised computers as potential digital evidence"),
  caption: [
    Compromised computers as potential digital evidence
  ]
)

=== Incident response specialist (IRS)
<incident-response-specialist-irs>
The #strong[IRS] first responds to the incident, limits damage and alerts the appropriate authorities. This may be a system administrator or emergency responder, rather than an investigator appointed to handle evidence. Incident containment can alter evidence, so the IRS must record actions and communicate them to investigators.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p04-incident-response.png", alt: "Incident response precedes the appointed forensic intervention"),
  caption: [
    Incident response precedes the appointed forensic intervention
  ]
)

=== Digital evidence first responder (DEFR)
<digital-evidence-first-responder-defr>
The #strong[DEFR] is an authorised, trained operator appointed to intervene on the scene. The DEFR identifies evidence, isolates devices, seizes equipment or acquires data, and consults the IRS about what happened.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p05-first-responder.png", alt: "An authority appoints the DEFR, who interacts with the incident responders"),
  caption: [
    An authority appoints the DEFR, who interacts with the incident responders
  ]
)

=== Digital evidence specialist and forensic lab manager
<digital-evidence-specialist-and-forensic-lab-manager>
The #strong[DES] has specialist technical competence, for example in operating systems and network acquisition. Specialists can assist on the scene or analyse acquired evidence in the laboratory. The #strong[FLM] manages laboratory activities, where analysis supports conclusions.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p06-evidence-to-laboratory.png", alt: "Evidence passes from the first responder to the forensic laboratory and specialists"),
  caption: [
    Evidence passes from the first responder to the forensic laboratory and specialists
  ]
)

=== DEFR responsibilities (1/2)
<defr-responsibilities-12>
The DEFR must:

- Secure the area and identify its responsible personnel and authorised users.
- Keep people away from devices and power supplies; avoid unnecessary state changes.
- Document the scene, screens, components and cable connections with photographs, video or diagrams.
- Look for relevant notes, diaries, manuals, passwords and PINs.
- Preserve associated physical traces, including fingerprints and biological material.

=== DEFR and DES roles (2/2)
<defr-and-des-roles-22>
#strong[DEFR is an authorised role; DES denotes broader technical expertise.] A qualified DES may act as a DEFR, but the roles are not interchangeable automatically.

The IRS prioritises containment and service protection; the DEFR prioritises evidence integrity. These objectives can conflict. Record the intervention and its effects so that subsequent investigators can evaluate them.

=== Handling process for a DE
<handling-process-for-a-de>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Phase], [Purpose],),
    table.hline(),
    [#strong[Identification]], [Search for, recognise and document potential evidence.],
    [#strong[Seizure / collection]], [Physically remove the device containing potential evidence.],
    [#strong[Acquisition]], [Create a copy of its digital data.],
    [#strong[Preservation]], [Protect integrity and original condition throughout handling and storage.],
  )]
  , kind: table
  )

Collection may precede acquisition in a laboratory. If removing the device is impossible or would lose information, acquisition takes place on the scene. Preservation continues across all phases.

Storage must prevent unauthorised access and damage from magnetic fields, dust, vibration, humidity or unsuitable temperatures.

== Identification: initial briefing
<identification-initial-briefing>
Before intervention, establish what happened, what to look for, what is expected or unexpected, and how to preserve privacy and integrity. Prepare the tools, storage, packaging, personnel and access permissions needed for the expected situation.

Acquire relevant information within the authorised scope. Unrelated information creates privacy concerns and increases acquisition and analysis costs.

=== Identification: volatile data
<identification-volatile-data>
Evidence has both a #strong[physical component]---the device---and #strong[logical content]---its data. Identify relevant sources and prioritise information at risk of disappearing.

#note-box([Definition --- Volatile data])[
Data in temporary memory, such as RAM, that may be lost when power is removed or the system restarts. Examples include running processes, open connections and current system state.
]

Also identify sources difficult to locate or access: remote/cloud storage, geographically dispersed systems, very small memory cards and embedded IoT storage. Map peripherals and communications, including past communications, even if the device is currently disconnected.

A connection can both reveal useful information and allow further changes. Assess what to record and preserve before changing the device's connectivity.

=== ODV: order of volatility
<odv-order-of-volatility>
Acquire the most volatile information first:

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Order], [Source], [Examples],),
    table.hline(),
    [1], [CPU registers, caches and real-time state], [Instruction pointer, registers, timers.],
    [2], [RAM], [Processes, threads, clipboard, open files, drivers, encryption keys.],
    [3], [Temporary memory in network devices], [Routing entries, ARP/DNS caches, active sessions.],
    [4], [Peripheral memory], [GPU VRAM, printer buffers, external-device memory.],
    [5], [Disk-based volatile data], [Swap/pagefile and temporary or pending file data.],
    [6], [Remote/cloud-based volatile data], [Remote session state and real-time network logs.],
  )]
  , kind: table
  )

The order depends on the system. For example, local writes may change quickly while a remote copy stays stable.

=== Identification procedure
<identification-procedure>
First decide whether to collect the physical device or acquire its data on the scene. Then determine whether it is switched on or off: these choices lead to different procedures.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p15-identification-decisions.png", alt: "Decision tree for collection or acquisition of powered-on and powered-off devices"),
  caption: [
    Decision tree for collection or acquisition of powered-on and powered-off devices
  ]
)

=== Identification: DEFR's operations
<identification-defrs-operations>
Record each device's type, brand and serial number, its peripherals and operating state. If it is on, document the display. Gather necessary power/data cables and use wireless detection where relevant to locate communications or hidden devices. Include useful non-digital information.

Evaluate #strong[volatility, encryption, critical system functions, legal limits and resources]. An unlocked encrypted device may expose readable data or keys that become unavailable after shutdown. A hospital or power-plant computer may need to remain operational.

== Collection
<collection>
Collection physically removes a device; acquisition extracts its information. Gather accessories needed to operate or connect it in the laboratory. Choose and document the procedure according to the device's state, risks, costs and available time.

=== Collection: critical situations
<collection-critical-situations>
Some systems cannot be shut down or seized without disrupting essential services, including data centres, surveillance, medical and industrial control systems.

- #strong[Live acquisition:] copy information while the system is running, often on the scene, when seizure is impossible or volatile information would otherwise be lost.
- #strong[Partial acquisition:] acquire only selected data because the system is too large, time is limited, only some information is relevant, or access is restricted.

These describe different dimensions: #emph[live] concerns operating state; #emph[partial] concerns scope. They can be combined. A targeted software dispute may require selected files, whereas a broader investigation may need more extensive collection; scope still requires justification.

=== Collection: switched on devices
<collection-switched-on-devices>
+ Determine whether live acquisition is necessary because of volatile data or encryption.
+ Acquire relevant volatile information first, then required non-volatile data.
+ Evaluate whether the remaining data are stable before deciding how to power down.
+ Label, disconnect and safely package the device; repeat for other devices and gather accessories.

Disconnect power if abrupt power loss can preserve the relevant data. Consider a standard shutdown if abrupt power loss could damage them. A normal shutdown performs writes and changes system state, so assess and document the choice.

#figure(lesson-image("Lesson 2/Pics/lecture02-notes-p11-switched-on-collection.png", alt: "Collection procedure for switched-on devices"),
  caption: [
    Collection procedure for switched-on devices
  ]
)

=== Collection: switched-off devices
<collection-switched-off-devices>
Verify that the device is off. Disconnect power and remove any battery. Remove storage where appropriate, label it and record its type, vendor, serial number, part number and capacity. Package it safely and retain its accessories. Acquire and hash the data on site or in the lab.

#figure(lesson-image("Lesson 2/Pics/lecture02-notes-p12-switched-off-collection.png", alt: "Collection procedure for switched-off devices"),
  caption: [
    Collection procedure for switched-off devices
  ]
)

== Case examples
<case-examples>
#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p22-acquisition-scenes.png", alt: "Four acquisition contexts: compromised computers, personal equipment and camera, server infrastructure, and medical data"),
  caption: [
    Four acquisition contexts: compromised computers, personal equipment and camera, server infrastructure, and medical data
  ]
)

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Situation], [Reasoning],),
    table.hline(),
    [A compromised laboratory PC], [Assess whether one machine or the network is affected; physical seizure may be feasible.],
    [An isolated, switched-off camera], [Collection may suffice before laboratory acquisition.],
    [Data on a server], [Live or remote acquisition may be necessary; location and access restrictions matter.],
    [Medical records], [Acquire the relevant patient's information without disrupting services or collecting unrelated records.],
  )]
  , kind: table
  )

A device with a black screen can still be running and communicating. Prioritize a router if its active connections and temporary state are at risk. An inactive camera or disconnected storage can wait once you verify its state.

== Acquisition
<acquisition>
Create a forensic copy of the relevant storage medium, partition or files. Document #strong[methods, tools and activities], while minimising changes to the source. If changes cannot be avoided---for example during live operation, with damaged sectors or under time limits---record and justify them.

=== Acquisition: imaging
<acquisition-imaging>
#strong[Imaging] creates a bit-stream copy, retaining the acquired medium's contents and metadata. A complete image can include deleted-file remnants, unallocated space and #strong[slack space], the unused part of allocated storage units.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Copy], [Result],),
    table.hline(),
    [Disk clone], [A direct one-to-one disk copy.],
    [Bit-wise image], [A file/archive representing the acquired disk data.],
    [Compressed bit-wise image], [The same representation with lossless compression.],
  )]
  , kind: table
  )

Ordinary drag-and-drop or cut-and-paste does not produce an equivalent forensic disk copy: it omits storage context and may lose or change metadata and timestamps. A single file may still be the object of an investigation, but it does not preserve the surrounding disk history.

=== Basic tools for image acquisition
<basic-tools-for-image-acquisition>
Example of disk imaging with `dd`:

```bash
dd if=/dev/sdc of=image.dd
```

`if` identifies the input device; `of` identifies the output raw image. The extended tool `dcfldd` can compute hashes, log them and split output:

```bash
dcfldd if=/dev/sdc hash=md5,sha256 hashwindow=10G md5log=md5.txt \
  sha256log=sha256.txt split=10G splitformat=aa of=image1.dd
```

The `dcfldd` example computes MD5 and SHA-256 digests and uses 10G hash windows and output segments.

Formats include raw images; proprietary EnCase `.E01` and ILook formats; and tool-independent AFF, AFD and AFM. Containers may retain acquisition metadata and require compatible tools.

=== Online acquisition example: defamatory posts
<online-acquisition-example-defamatory-posts>
Acquire the visible content promptly because a defamatory post may disappear before the platform provides evidence. Access to platform records or server storage depends on cooperation and lawful authority.

=== Example of live acquisition of a post
<example-of-live-acquisition-of-a-post>
Download available content and document its presentation with screenshots or printouts. The credibility of the capture also depends on the #strong[computer, user and network]: malware, human error or network redirection can affect what is recorded.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p28-computer-user-network.png", alt: "Computer, user and network as parts of the online acquisition environment"),
  caption: [
    Computer, user and network as parts of the online acquisition environment
  ]
)

Document the acquisition environment with a live operating system, video of the procedure, network diagnostics or visits to reference sites, traffic capture and hashes computed with different tools. LegalEye is another option. A screenshot documents visible content, while authorship and integrity require corroboration.

== How to ensure authenticity
<how-to-ensure-authenticity>
Compute a digest at acquisition and compare it later to detect changes.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p29-hash-digest.png", alt: "A message is mapped to an MD5 digest"),
  caption: [
    A message is mapped to an MD5 digest
  ]
)

For a simple checksum, add the numbers and keep the last decimal digit:

$ 12 + 34 + 56 + 78 + 43 + 45 + 79 + 81 = 428\,#h(2em) d = 428 med mod med 10 = 8 . $

Changing $56$ to $57$ gives $429$, hence $d = 9$: the alteration is detected. But a compensating change elsewhere can restore the checksum. This illustrates why a simple sum is insufficient against deliberate modification.

=== Hash functions
<hash-functions>
#note-box([Definition --- Hash and digest])[
A hash function maps a variable-length bit string $f$ to a fixed-length digest $d = H\(f\)$ of $n$ bits.
]

$ H : { 0\,1 }^(*) arrow.r { 0\,1 }^n . $

Hashing is deterministic and many-to-one. Different inputs can share a digest: this is a #strong[collision]. A changed digest proves the compared bit strings differ; a matching secure digest supports integrity relative to the recorded reference, rather than proving origin or authorship.

Create a protected master image and verified working copies for the parties involved. Hashes allow copies to be checked while the original remains safely stored; where authorised, imaging can also permit returning the physical resource to its owner.

=== Hash functions for cryptography
<hash-functions-for-cryptography>
A cryptographic hash should make the following tasks computationally infeasible:

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Property], [Task an attacker should not feasibly accomplish],),
    table.hline(),
    [#strong[Pre-image resistance]], [Given $d$, find $f$ such that $H\(f\)= d$.],
    [#strong[Second pre-image resistance]], [Given $f_1$, find a different $f_2$ such that $H\(f_2\)= H\(f_1\)$.],
    [#strong[Collision resistance]], [Choose any two distinct inputs $f_1\,f_2$ with $H\(f_1\)= H\(f_2\)$.],
  )]
  , kind: table
  )

In cryptosystems, hash functions must have the following properties:

- #strong[Pre-image resistance:] Given a digest $d$, it must be computationally infeasible to find a variable-length string $f$ such that $d\(f\)= d$.
- #strong[Second pre-image resistance:] Given a variable-length string $f_1$ and its digest $d_1 = d\(f_1\)$, it must be computationally infeasible to find a different string $f_2$ such that $d\(f_2\)= d_1$.
- #strong[Collision resistance:] It must be computationally infeasible to find two different strings $f_1$ and $f_2$ such that $d\(f_1\)= d\(f_2\)$.

The distinction is whether the target digest, the original input, or neither is fixed beforehand. Collisions exist mathematically; resistance concerns the difficulty of finding them.

=== Hash function: MD5
<hash-function-md5>
#strong[MD5] produces a #strong[128-bit digest], usually displayed as 32 hexadecimal characters. It is fast and widely encountered. For the exact text `Digital Forensics`, without a trailing newline:

```text
093005a1f5950fba6c6a8b628c8e3a22
```

A digest can be compared with the hashes of guesses or known inputs. Success depends on the candidate set as well as the input length. An unsuccessful search leaves the input unknown. #link("https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html#when-password-hashes-can-be-cracked")[OWASP explanation of hash guessing]

Two executables can share the same MD5 digest and behave differently. In this example, `hello.exe` prints a greeting and `erase.exe` displays a simulated deletion message.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p32-md5-executable-collision.png", alt: "Two different executable programs sharing the same MD5 digest"),
  caption: [
    Two different executable programs sharing the same MD5 digest
  ]
)

=== Collision attacks
<collision-attacks>
An attacker may deliberately construct different files with the same digest, undermining a comparison based only on that hash.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p33-collision-attack.png", alt: "Ordinary different digests contrasted with a deliberately constructed collision"),
  caption: [
    Ordinary different digests contrasted with a deliberately constructed collision
  ]
)

#strong[Technical clarification:] accidental collision rarity does not imply resistance to a deliberate attack. MD5 is unsuitable where collision resistance is required, as documented in #link("https://www.rfc-editor.org/info/rfc6151/")[RFC 6151].

=== Hash function: SHA
<hash-function-sha>
#strong[SHA] stands for Secure Hash Algorithm. SHA-1 and the SHA-2 family have different digest lengths:

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Algorithm], [Digest length],),
    table.hline(),
    [SHA-1], [160 bits],
    [SHA-224 / SHA-256], [224 / 256 bits],
    [SHA-384 / SHA-512], [384 / 512 bits],
  )]
  , kind: table
  )

The last four belong to SHA-2. Larger digests provide a larger output space, but algorithm design and known attacks also matter.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p34-digest-lengths.png", alt: "Original table showing different digest lengths for the same input"),
  caption: [
    Original table showing different digest lengths for the same input
  ]
)

=== Limits of cryptographic security
<limits-of-cryptographic-security>
The 2017 SHA-1 collision demonstration showed that a collision could be computed more cheaply than a brute-force search. The figure gives a historical comparison with MD5 and SHA-1 brute force.

#figure(lesson-image("Lesson 2/Pics/lecture02-slides-p35-collision-cost-comparison.png", alt: "Historical comparison of collision attack computational costs"),
  caption: [
    Historical comparison of collision attack computational costs
  ]
)

Recording multiple hashes makes substitution harder. Keep the reference digests and acquisition records secure. Verification is compromised if someone replaces both the file and its reference digests.

== Case: Garlasco 2007
<case-garlasco-2007>
Investigators examined the suspect's laptop and thesis activity as possible alibi evidence. Without a properly preserved disk image, it became harder to verify whether later operations had altered the data. Interpret the surviving metadata and recovered information in light of that gap.

Acquire and hash a reference copy before analysis. Poor handling can undermine evidence that supports or challenges an allegation.

== Conservation
<conservation>
Protect data from accidental, deliberate and environmental alteration whenever evidence is stored, accessed, analysed or transferred. Protect privacy too.

Label devices and data, use packaging appropriate to the medium, secure moving parts and minimise transport risks. Where continued power is required, maintain suitable battery charge. Preserve fingerprints and biological traces by appropriate handling, including gloves. Restrict storage access to authorised personnel and verify integrity after relevant operations.

=== Chain of custody
<chain-of-custody>
The #strong[chain of custody] is the documented history of evidence from intervention onward. It records handling, processing, storage and transfers in paper or digital form.

In the O. J. Simpson case, gaps in the record of who held the blood samples raised questions about contamination or alteration. A gap creates uncertainty about the handling of evidence.

=== Characteristics of chain of custody
<characteristics-of-chain-of-custody>
Record who collected the evidence, where it was stored, who accessed it and why, and when and how it was transferred.

Link each item to a unique identifier, device details, hash values, collection date/time/location and the collector's identity and role. Log every access using #strong[Who, What, Where, When and Why], and record transfers and handling. Physical security and documentation support each other.

=== Case: killing of Cayleen Anthony 2008
<case-killing-of-cayleen-anthony-2008>
The evidence included chloroform-related browser searches and a claim of 84 website visits. Relevant Firefox data came from unallocated space on a shared computer, limiting attribution to a specific user. Four forensic tools returned different results, and the discrepancies were poorly documented.

Explain how the data were recovered, why tools disagree and whether the evidence can be attributed to a specific user. The jury acquitted on the major charges.

== Case: Silk Road 2013
<case-silk-road-2013>
Silk Road was a Tor-based marketplace using Bitcoin. Investigators correlated browser and configuration data, network connections, wallet records, memory and filesystem evidence.

The key acquisition point is that the suspect's laptop was seized while open and accessible, preserving access to unencrypted information. Properly documented live acquisition can capture evidence that shutdown might make inaccessible.

== Some tips
<some-tips>
Use appropriate forensic tools; keep access logs; timestamp operations; verify and hash data; and ensure the whole team follows consistent, understood protocols.

== Additional notes on chain of custody
<additional-notes-on-chain-of-custody>
Document and justify any alteration, naming the responsible person. Record releases and transfers with dates. Restrict access, secure the original drive and perform analysis on verified working copies.

#pagebreak(weak: true)
= Disk and mobile forensics
<disk-and-mobile-forensics>
== Some tips
<some-tips-1>
Use appropriate forensic tools, keep access logs, timestamp operations and verify data with hashes. Everyone handling evidence must follow the same understood protocols.

== Additional notes on chain of custody
<additional-notes-on-chain-of-custody-1>
Document and justify any alteration, identifying the responsible person. Record releases and transfers, restrict access, secure the original drive and analyse a verified working copy. These principles apply to all evidence types.

== Memory device acquisition questions
<memory-device-acquisition-questions>
Before acquisition, establish the number and type of computers/drives, their storage capacity and any specific problems, especially SSD behaviour and encryption. Device type matters: unplugging a laptop's power cable does not necessarily switch it off because its battery can maintain power.

== Data stored on digital devices
<data-stored-on-digital-devices>
Relevant information includes both visible files and remnants outside the normal file list. Recovery can produce enormous amounts of material, so select operations according to the case, device, filesystem and data sought. A focused question may still require an exhaustive search.

Commercial, free and open-source tools are available. Open-source tools can help others inspect and reproduce the procedure, but reproducibility also requires the correct configuration and records.

== Memory space on a device
<memory-space-on-a-device>
Traditional HDDs store information along tracks, subdivided into sectors. Filesystems allocate space in #strong[clusters], or allocation units, grouping sectors for efficient management.

#figure(lesson-image("Lesson 3/Pics/lecture03-p07-disk-geometry.png", alt: "Disk geometry: track, geometrical sector, track sector and cluster"),
  caption: [
    Disk geometry: track, geometrical sector, track sector and cluster
  ]
)

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Space], [Meaning],),
    table.hline(),
    [#strong[Allocated]], [Assigned to current files, metadata or programs.],
    [#strong[Unallocated]], [Available for allocation; it may still contain old data.],
    [#strong[File slack]], [Unused bytes between a file's logical end and the end of its allocated space.],
  )]
  , kind: table
  )

#strong[File slack] is part of a cluster still allocated to a file. In the figure, the bars labelled “sector” stand for 4 KB allocation units.

With 4 KB clusters, a 9 KB file requires:

$ ⌈9 / 4⌉ = 3 upright(" clusters")\,#h(2em) 3 dot.op 4 = 12 upright(" KB allocated")\,#h(2em) 12 - 9 = 3 upright(" KB slack") . $

The last 3 KB remain assigned to the file's cluster and cannot be allocated to another file.

#figure(lesson-image("Lesson 3/Pics/lecture03-p07-file-slack.png", alt: "A file occupies two complete allocation units and part of the third, leaving slack"),
  caption: [
    A file occupies two complete allocation units and part of the third, leaving slack
  ]
)

=== Example on a sheet
<example-on-a-sheet>
Imagine each row as an allocation unit and each sentence as a file that must begin on a new row. If a sentence ends halfway through a row, its unused remainder illustrates slack.

#figure(lesson-image("Lesson 3/Pics/lecture03-p08-allocation-sheet.png", alt: "Original sheet analogy for allocating sentences to rows"),
  caption: [
    Original sheet analogy for allocating sentences to rows
  ]
)

=== Traces from disk spaces
<traces-from-disk-spaces>
Deleting a file generally removes or updates its filesystem references and frees its allocation units, without immediately overwriting every data byte. If the bytes remain, recovery may be possible.

In the example, #strong[file A is 12 KB] and occupies three 4 KB clusters without slack. Delete A and write #strong[file B of 9 KB] in the same allocation: B overwrites 9 KB, while the remaining #strong[3 KB may retain A's data]. Complete overwrite destroys those remnants; partial overwrite may leave useful fragments.

#figure(lesson-image("Lesson 3/Pics/lecture03-p09-partial-overwrite.png", alt: "File B overwrites part of file A’s former allocation, leaving an old-data remnant"),
  caption: [
    File B overwrites part of file A's former allocation, leaving an old-data remnant
  ]
)

Recovery depends on how space was allocated and which bytes were later overwritten.

A #strong[G-list] (#emph[grown defect list]) tracks sectors that developed defects in service. Specialized recovery from affected sectors may fail. #link("https://www.seagate.com/support/disc/manuals/scsi/3655npmb.pdf")[Seagate defect management, §3.4.4.1]

=== Example on a sheet
<example-on-a-sheet-1>
Removing a sentence's index does not erase the writing. A replacement sentence overwrites only the space it uses, leaving parts of the old text. Smaller allocation units reduce potential slack, at the cost of different management overheads.

#figure(lesson-image("Lesson 3/Pics/lecture03-p10-overwritten-sheet.png", alt: "Original annotated sheet showing indexes, overwritten writing and surviving text"),
  caption: [
    Original annotated sheet showing indexes, overwritten writing and surviving text
  ]
)

The overlapping text is part of the original illustration.

== Solid state drive
<solid-state-drive>
SSDs store data as charge in flash memory cells. #strong[SLC, MLC, TLC and QLC] store #strong[1, 2, 3 and 4 bits per cell], respectively.

Flash has limited write/erase endurance. #strong[Wear levelling] distributes writes among cells, complicating the relationship between logical addresses and physical storage. Flash blocks must be erased before reuse.

- #strong[TRIM], or the corresponding SCSI #strong[UNMAP] operation, tells the controller which logical data are no longer needed.
- #strong[Garbage collection] operates inside the controller: valid data are consolidated and reclaimable blocks erased. It can resume when a drive receives power, including behind a host write blocker.
- #strong[Encryption and compression] can further complicate interpretation and reconstruction.

TRIM marks data as discardable. The controller can erase the marked cells later and can also run garbage collection without TRIM. Blocking host writes may leave internal controller activity running. #link("https://media.kingston.com/pdfs/business/garbage_collection_and_trim_on_ssd_performance_mkf_422.pdf")[Kingston tests with TRIM disabled]

=== Recovering data from SSDs
<recovering-data-from-ssds>
Recovery may still be possible when discard is unsupported, disabled or not passed through the storage stack; firmware behaves unexpectedly; or a file is corrupted without having been deleted. RAID, external enclosures and NAS introduce additional layers whose behaviour must be checked.

#strong[Technical correction:] USB does not universally prevent TRIM. Compatible bridges can pass it through; for example, #link("https://www.jmicron.com/products/list/1")[JMicron documents TRIM support in its JMS580 USB--SATA controller]. The USB connection alone therefore does not guarantee preservation.

Reads after TRIM can behave in three ways:

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Behaviour], [Result before new data are written],),
    table.hline(),
    [Non-deterministic TRIM], [Repeated reads may return different data.],
    [#strong[DRAT]: Deterministic Read After TRIM], [Repeated reads return consistent data.],
    [#strong[DZAT]: Deterministic Zero After TRIM], [Reads return zeroes.],
  )]
  , kind: table
  )

Consistent output does not necessarily mean the original bytes remain accessible.

=== Choosing an acquisition method
<choosing-an-acquisition-method>
Connect the SSD as a secondary drive to avoid running the operating system from it. Check how full it is and how its controller handles garbage collection. The controller can still operate when the drive is connected this way.

A nearly full SSD may put more pressure on the controller to reclaim unused blocks. Recovery also depends on how the controller works and what has already been erased. Analyze an acquired image to protect the physical evidence.

== Filesystems
<filesystems>
Filesystems track the fragments belonging to a file, which need not be contiguous. Recovery strategies therefore depend on how the filesystem represents allocation and deletion.

Moving a file to a trash directory is different from removing its references. On traditional storage, deleted content may remain until overwritten or wiped; on SSDs, the discard/controller mechanisms discussed above can also make it inaccessible.

== Data carving
<data-carving>
#note-box([Definition --- Data carving])[
Extracting files or fragments from a larger byte stream using content patterns and structural information, without relying on filesystem indexes.
]

A #strong[magic number] is a characteristic byte pattern indicating a format. Filename extensions alone are insufficient.

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Format], [Beginning], [End marker],),
    table.hline(),
    [PDF], [`%PDF`], [`%%EOF`],
    [JPEG], [Hexadecimal `FF D8`], [Hexadecimal `FF D9`],
  )]
  , kind: table
  )

The PDF end marker contains two percent signs: `%%EOF`. #link("https://opensource.adobe.com/dc-acrobat-sdk-docs/standards/pdfstandards/pdf/PDF32000_2008.pdf")[Adobe PDF reference, §7.5.5]

Tools such as `hexedit`, `hexdump` or `xxd` expose bytes; Linux `file` helps identify formats. A signature is a recovery candidate, not proof of a complete, valid file.

=== What data carving can recover
<what-data-carving-can-recover>
Simple header/footer carving works best when boundaries survive and the file lies contiguously between them. Fragmentation, missing pieces and compression-dependent decoding state make reconstruction harder. Compression does not prohibit all recovery---JPEG and MP3 themselves illustrate that some compressed content can survive partial loss.

Advanced methods may recover non-sequential or unordered fragments; some recovery is possible without a footer. Carving can operate on disk images and RAM dumps. Use verified copies for analysis.

Beware of #strong[false positives] and incomplete results: a recovered JPEG may be only an embedded thumbnail rather than the original full-resolution image. Recognisable fragments do not guarantee a usable complete file.

=== Foremost
<foremost>
Foremost searches content signatures rather than filesystem indexes. It can recover candidates from allocated, deleted or unallocated data and from some formatted media. Recovery after formatting depends on what was actually overwritten.

Its output includes directories by file type and #strong[`audit.txt`], recording the run and recovered-file offsets. Original filenames are generally unavailable; generated names reflect locations in the input.

Examples using a disk image and separate output directories:

```bash
# Search all configured types.
foremost -t all -i image.dd -o recovered-all

# Search JPEG and GIF files.
foremost -t jpg,gif -i image.dd -o recovered-images

# Search OLE documents and JPEG files.
foremost -t ole,jpg -i image.dd -o recovered-documents

# Skip the first 10000 input blocks before searching.
foremost -s 10000 -t ole,jpg -i image.dd -o recovered-after-skip
```

`-i` specifies input, `-o` output, `-t` file types and `-s` blocks to skip. Recovered output belongs on separate storage from the source. Command syntax and block units are described in the #link("https://manpages.ubuntu.com/manpages/jammy/man8/foremost.8.html")[Foremost manual]. These examples were not executed here.

=== Foremost: audit.txt file
<foremost-audit.txt-file>
The audit records the invocation, input length, output directory, configuration, recovered types, sizes and offsets.

#figure(lesson-image("Lesson 3/Pics/lecture03-p18-foremost-audit.png", alt: "Foremost audit showing a mismatch between the filename and byte offset"),
  caption: [
    Foremost audit showing a mismatch between the filename and byte offset
  ]
)

For block size $b$ and block index $k$, the byte offset relative to the input is:

$ o = k thin b . $

The filename `00000621.jpg` suggests block 621, while the reported offset is `312832`. With 512-byte blocks:

$ 611 dot.op 512 = 312832\,#h(2em) 621 dot.op 512 = 317952 . $

The reported offset points to block #strong[611]. Checking the bytes at that offset helps verify the carving result.

To inspect the reported offset on a working image:

```bash
xxd -s 312832 -l 512 image.dd
```

#figure(lesson-image("Lesson 3/Pics/lecture03-p18-jpeg-hexdump.png", alt: "Original hexadecimal dump showing FF D8 and JFIF at byte offset 0x4C600"),
  caption: [
    Original hexadecimal dump showing FF D8 and JFIF at byte offset 0x4C600
  ]
)

The dump begins at `0x4C600 = 312832` and contains `FF D8` followed by a JFIF header. This supports a JPEG starting there, without establishing completeness.

=== PhotoRec
<photorec>
PhotoRec is an open-source recovery tool for many file types, including images, documents and archives. It can be used alongside TestDisk; its role is broader than recovering photographs alone.

=== Autopsy + Sleuth kit
<autopsy-sleuth-kit>
#strong[The Sleuth Kit] provides disk and filesystem analysis tools. #strong[Autopsy] provides a graphical environment for examining disk images, building timelines, hashing, searching by content or file type and recovering deleted files.

== Disk encryption
<disk-encryption>
Encrypted storage may be readable while unlocked, but inaccessible after shutdown. Preserve the opportunity for live acquisition where needed.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Encryption category], [Operating idea],),
    table.hline(),
    [#strong[Software]], [An application encrypts data using keys; the data need not be bound to one machine. TrueCrypt is the historical example.],
    [#strong[Hardware]], [Drive/controller firmware performs encryption.],
    [#strong[Hybrid]], [Combines software protection with hardware-bound key management, as in BitLocker.],
  )]
  , kind: table
  )

Access modes include transparent startup, user authentication and USB-based authentication.

#strong[Technical clarification:] TPM means #strong[Trusted Platform Module]. Its role in BitLocker is protecting key use and checking startup measurements; TPM involvement is not synonymous with the chip encrypting every disk byte. Coverage also depends on the volumes/configuration, rather than every boot component necessarily being encrypted. See #link("https://learn.microsoft.com/en-us/windows/security/hardware-security/tpm/how-windows-uses-the-tpm#bitlocker-drive-encryption")[Microsoft's explanation].

=== Approaches to encrypted disks
<approaches-to-encrypted-disks>
Possible ways to recover data with authorization:

- #strong[Cold-boot memory recovery:] DRAM remanence may allow recovery of keys before memory contents decay or are cleared.
- #strong[Unencrypted remnants:] temporary files, caches or other copies outside the protected area may retain information.
- #strong[Live access:] avoid losing an already unlocked state through sleep or shutdown.
- #strong[Recovery keys or implementation weaknesses:] investigate whether usable recovery material or a specific vulnerability exists.

These are conditional opportunities, not universal decryption methods. If all usable keys and recovery copies are lost, strong encryption may leave the protected content unrecoverable even though ciphertext remains.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Scenario], [Acquisition or preservation priority],),
    table.hline(),
    [Identify evidence in a room], [Phone, laptop, router/smart assistant and smart TV can all hold relevant traces.],
    [An unpowered external SSD], [Leave it off until acquisition and account for controller activity once power is applied.],
    [A voice assistant], [Consider server-side storage and remote changes. A model with a camera may also hold images.],
    [Surveillance video of an incident], [Acquire the relevant interval before cyclic recording or retention limits remove it.],
    [A typical router], [Volatile state is the principal issue in the example; ordinary mains-powered routers do not present the phone's battery problem.],
    [Medical information on a hospital system], [Use live acquisition where services cannot be stopped, and limit acquisition to authorised relevant records.],
  )]
  , kind: table
  )

== Mobile devices
<mobile-devices>
Mobile forensics includes files and media, but also equipment identifiers, SIM information and network-related traces. Connections can permit remote changes while the device is held physically.

The workflow is #strong[identification and collection → acquisition and verification → conservation → evaluation and presentation].

=== IDS for mobile devices (1/2)
<ids-for-mobile-devices-12>
#strong[IMEI --- International Mobile Equipment Identity] identifies equipment, rather than the subscriber's SIM or contract. The displayed IMEI has #strong[15 digits]. Changing the SIM does not change the equipment's IMEI.

It may be printed on a label, the back of the device or beneath a removable battery. On an operating phone, `*#06#` can display it, but interacting with evidence changes its state and must be justified and recorded.

#figure(lesson-image("Lesson 3/Pics/lecture03-p25-imei-labels.png", alt: "Examples of IMEI labels and equipment markings"),
  caption: [
    Examples of IMEI labels and equipment markings
  ]
)

#figure(lesson-image("Lesson 3/Pics/lecture03-p25-imei-lookup.png", alt: "Original IMEI database example showing device model and allocation information"),
  caption: [
    Original IMEI database example showing device model and allocation information
  ]
)

#strong[Clarification:] the modern IMEI comprises an 8-digit #strong[Type Allocation Code], a 6-digit serial number and a check digit. Allocation/database information may identify the model, but a claimed “nation” must not be treated as the phone's current location or a universally encoded country of sale. See #link("https://www.rfc-editor.org/info/rfc7254/")[RFC 7254, §4.2].

The #strong[SIM] (Subscriber Identity Module) supports access to the cellular network. Its #strong[ICCID] (Integrated Circuit Card Identification) identifies the card and can be used to look up operator information. The equipment and card identifiers each identify hardware. Attributing use to a person requires further evidence.

#figure(lesson-image("Lesson 3/Pics/lecture03-p26-iccid-lookup.png", alt: "Original ICCID lookup example returning operator and network information"),
  caption: [
    Original ICCID lookup example returning operator and network information
  ]
)

=== Collection/seizure of mobile devices (1/2)
<collectionseizure-of-mobile-devices-12>
Secure the phone/tablet, prevent unauthorised interaction, note physical defects, photograph its condition and document all actions. Determine whether it is on or off. #strong[If off, leave it off]: powering it up can change data or initiate communications.

=== Collection/seizure of mobile devices (2/2)
<collectionseizure-of-mobile-devices-22>
If on, document the displayed information and, where possible, compare device time with a reference clock. Record any offset for later timeline interpretation. Network-synchronised time may help, but timestamps alone do not guarantee authenticity.

Avoid browsing menus or opening messages. Preserve power where appropriate while isolating Bluetooth, Wi-Fi and cellular connections. GPS reception can also affect recorded location state.

#figure(lesson-image("Lesson 3/Pics/lecture03-p28-radio-isolation.png", alt: "Original comparison of jamming, Faraday shielding and airplane mode"),
  caption: [
    Original comparison of jamming, Faraday shielding and airplane mode
  ]
)

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Method], [Operating idea and limitation],),
    table.hline(),
    [#strong[Jammer]], [Transmits interference. Its use depends on legal authorization, power and the area affected.],
    [#strong[Faraday enclosure/bag]], [Shields radio signals without navigating the phone. Suitable power arrangements may be needed.],
    [#strong[Airplane mode]], [Changes device settings; verify all relevant radios are off. It requires interaction and knowledge of the model.],
  )]
  , kind: table
  )

Shutdown or battery removal is an alternative requiring assessment of lost data and future unlocking requirements.

=== Switching off vs.~isolation
<switching-off-vs.-isolation>
Shutdown may activate phone locks or require SIM/device credentials on restart. Keeping an isolated phone on preserves access, but repeated connection attempts can drain its battery: plan suitable external power.

Airplane mode can reduce connection attempts. Enabling it changes the device state, and the settings vary by model. Document the choice and verify which radios remain active.

#pagebreak(weak: true)
= Mobile acquisition and introduction to network forensics
<mobile-acquisition-and-introduction-to-network-forensics>
== Mobile acquisition
<mobile-acquisition>
Mobile, disk, network and multimedia forensics overlap: a phone stores files and media while communicating with remote services. Device- and OS-specific details change, but evidence preservation and validation remain necessary.

Isolating an operating phone can preserve access while preventing remote changes. A jammer or Faraday enclosure can increase battery consumption because the phone keeps attempting to connect. Airplane mode requires interaction and changes the device's state. Shutdown may require credentials on restart. Distinguish a #strong[device lock] from the #strong[SIM's PIN/PUK protection].

Mobile evidence can reveal:

- #strong[Communications:] SMS, chats, email, contacts and application records.
- #strong[Activity:] application use, notifications and event timelines. Correlating visible and hidden activities can reveal relationships.
- #strong[Media:] photographs and videos, with metadata that must be checked rather than assumed authentic. EXIF fields can be altered or absent.
- #strong[Location:] GPS records and connections to Wi-Fi, Bluetooth or cellular infrastructure. A cellular connection generally places a device within a coverage area, not at an exact point or necessarily with a particular person.

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Source], [Potential information], [Limitation],),
    table.hline(),
    [Filesystem and application storage], [Files, databases and application artifacts.], [Access depends on permissions, lock state and encryption.],
    [Secure storage], [Credentials, tokens and cryptographic keys.], [Protected access and encryption may prevent extraction.],
    [Backups], [Copies of application and system data.], [They may exclude protected or selected content.],
    [System logs], [Events, crashes and disruptions.], [Retention is limited; older records may be overwritten.],
  )]
  , kind: table
  )

#strong[Android] is Linux-based and varies across vendors and versions. Application sandboxing and permissions restrict access to other applications' data. #strong[iOS] integrates hardware and software more tightly; app containers, keychain data, encrypted backups and pairing records affect access. Correlating artifacts across applications may require access to several protected areas, such as browser history, download records and image metadata.

#strong[Rooting and jailbreaking] bypass OS restrictions to give broader access. They can change evidence and weaken device security. Carrier unlocking lets a phone use a different mobile network. #link("https://support.apple.com/en-euro/guide/iphone/iph9385bb26a/27/ios/27")[Apple on jailbreaking] · #link("https://support.apple.com/en-us/109316")[Apple on carrier unlocking]

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Acquisition], [Scope and trade-off],),
    table.hline(),
    [#strong[Manual]], [Record the screen, visible settings and running apps. Useful for initial orientation, but transient state may not be reproducible.],
    [#strong[Logical]], [Obtain backups or exported records. Usually partial; protected artifacts may be missing.],
    [#strong[Filesystem]], [Access directories, databases and application containers more deeply. Requires specialised access and validation.],
    [#strong[Physical]], [Obtain raw storage information where possible. Modern device protections can make this difficult; raw acquisition does not guarantee readable decrypted data.],
  )]
  , kind: table
  )

Commercial suites include #strong[Cellebrite, Magnet AXIOM and Oxygen]. Open-source options include #strong[Autopsy]. SQLite viewers, #strong[ExifTool] and custom parsers help examine acquired artifacts. AI-assisted searches can locate candidate events in videos and records. Check each result against the evidence.

== Network forensics
<network-forensics>
=== Introduction to network forensics
<introduction-to-network-forensics>
#note-box([Definition --- Network forensics])[
Monitoring and analysing network traffic to gather information, compile evidence and detect intrusions.
]

Network evidence is often #strong[volatile] and #strong[not comprehensively logged]. Once communication ends, uncaptured information may be lost. Recording everything requires storage and processing resources that can conflict with real-time service requirements.

For security, network traces support intrusion monitoring and reconstruction, even when a local disk has been wiped. Investigations may reassemble transferred files, search content, parse messages and examine filters, firewalls and existing systems. Encrypted content may remain unreadable while traffic patterns still reveal information.

=== Network forensics operations
<network-forensics-operations>
+ #strong[Multi-sensor data fusion.] Combine packet captures, router and firewall logs, IDS alerts and protocol statistics. Dempster--Shafer theory is one way to combine evidence from several sensors.
+ #strong[Identification of Attack Events:] select relevant events and extract attack features from large volumes of traces. Known signatures identify familiar patterns; anomaly detection seeks departures from expected behaviour. An unusual event is not automatically an attack.
+ #strong[Attack Reconstruction:] reconstruct interactions with the compromised system to understand how the attack occurred.
+ #strong[Traceback and Attribution:] investigate packet origins and attack paths using packets, applications, traffic patterns and protocol behaviour. Packet marking, logging and combinations are introduced as possibilities.
+ #strong[Incident Response:] validate alerts, identify the exploited vulnerability, contain the incident, eradicate the cause, recover and investigate. Preserve useful evidence while acting promptly and avoiding unnecessary disclosure to the attacker.

Tracing a packet to a terminal does not by itself establish the real person responsible.

=== Network forensics' steps
<network-forensics-steps>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Step], [Purpose],),
    table.hline(),
    [#strong[Identification]], [Recognise the incident from network indicators.],
    [#strong[Preservation]], [Secure and isolate physical/logical evidence against alteration.],
    [#strong[Collection]], [Document the scene and acquire copies with standardised procedures.],
    [#strong[Examination]], [Search systematically for relevant evidence and document it.],
    [#strong[Analysis]], [Interpret evidence, reconstruct traffic and draw justified conclusions.],
    [#strong[Presentation]], [Explain findings and their evidential basis.],
    [#strong[Incident Response]], [Use validated information to assess and address the incident.],
  )]
  , kind: table
  )

Isolation helps preserve evidence. Incident response can begin as soon as the incident is detected.

=== OSI stack structure
<osi-stack-structure>
The #strong[OSI model] describes seven layers of communication. Peer layers interact logically, while data pass through the local stack and physical medium.

#figure(lesson-image("Lesson 4/Pics/lecture04-p06-osi-stack.png", alt: "Original seven-layer OSI overview and associated information types"),
  caption: [
    Original seven-layer OSI overview and associated information types
  ]
)

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Layer], [Information available],),
    table.hline(),
    [7\. Application], [The application using network services, such as a streaming app.],
    [6\. Presentation], [Representation and formats of the exchanged information.],
    [5\. Session], [Organisation of an ongoing exchange.],
    [4\. Transport], [End-to-end transport, including delivery/recovery functions where supported by the protocol.],
    [3\. Network], [Packet addressing and routing across networks.],
    [2\. Data link], [Frames exchanged on a local link.],
    [1\. Physical], [Electrical, optical or radio signals.],
  )]
  , kind: table
  )

The model gives different levels at which to collect and interpret evidence; the diagram is a simplified teaching overview, not an exact placement of every Internet protocol.

=== Operating layers in network forensics
<operating-layers-in-network-forensics>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Area], [Main evidence and purpose],),
    table.hline(),
    [#strong[Ethernet analysis]], [Local frames, activity profiles and suspicious behaviour on a network segment.],
    [#strong[TCP/IP -- Router analysis]], [Packet paths and router information for tracking traffic and investigating origins.],
    [#strong[Internet/Server based analysis]], [Web, email and chat communications, server logs and account-related records.],
    [#strong[Wireless analysis]], [Radio-channel observations and captured communications, with physical-medium and security constraints.],
  )]
  , kind: table
  )

Router and server acquisition are introduced here as areas of investigation; their detailed procedures are deferred. Wireless work can involve both signals and the frames/data recovered from them.

=== Data collection methods
<data-collection-methods>
#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Method], [Procedure], [Main resource requirement],),
    table.hline(),
    [#strong[“Catch-it-as-you-can”]], [Capture all observable packets, then analyse them in batch. Useful when the relevant features are not yet known.], [Large storage and adequate capture throughput.],
    [#strong[“Stop, look, and listen”]], [Inspect incoming packets in memory and retain selected information in real time.], [Sufficient processing speed to apply the selection without losing relevant traffic.],
  )]
  , kind: table
  )

Selective capture saves storage but excludes data that cannot be recovered later from that capture. A #strong[sniffer/packet analyser] captures traffic and may decode fields according to protocol specifications. Current tools can combine capture with filtering; the distinction is the chosen collection strategy.

=== Example: traffic analysis on encrypted channels
<example-traffic-analysis-on-encrypted-channels>
A phone communicates through an access point while another device captures the observable traffic. Encrypted payloads remain unreadable, but #strong[packet-length statistics can reveal application-related patterns].

#figure(lesson-image("Lesson 4/Pics/lecture04-p09-encrypted-traffic-capture.png", alt: "Capturing observable traffic between a mobile device and the network"),
  caption: [
    Capturing observable traffic between a mobile device and the network
  ]
)

The historical Facebook/Twitter example represents each stream by its #strong[average packet length] and #strong[variance]. Different activity patterns produce distinguishable groups in the illustrated dataset.

#figure(lesson-image("Lesson 4/Pics/lecture04-p09-application-traffic-statistics.png", alt: "Mean packet length versus variance for traffic associated with several applications"),
  caption: [
    Mean packet length versus variance for traffic associated with several applications
  ]
)

Packet statistics can also help infer which video is being viewed. Classification depends on traffic patterns, which change with the application and its features.

=== Video surveillance streaming
<video-surveillance-streaming>
The same idea applies to an encrypted Wi-Fi camera stream. Movement changes visual content and can change the encoded traffic pattern. An observer may infer presence or movement without seeing the decrypted video.

#figure(lesson-image("Lesson 4/Pics/lecture04-p09-surveillance-side-channel.png", alt: "Encrypted surveillance traffic as a side channel for inferring activity"),
  caption: [
    Encrypted surveillance traffic as a side channel for inferring activity
  ]
)

#figure(lesson-image("Lesson 4/Pics/lecture04-p10-surveillance-scene.png", alt: "Original simulated scene used to illustrate motion relative to the camera"),
  caption: [
    Original simulated scene used to illustrate motion relative to the camera
  ]
)

The examples retain three distinct patterns:

#image-row(
  figure(lesson-image("Lesson 4/Pics/lecture04-p10-approaching-camera.png", alt: "Approaching the camera: the illustrated packet-length trend increases"),
    caption: [
      Approaching the camera: the illustrated packet-length trend increases
    ]
  ),
  figure(lesson-image("Lesson 4/Pics/lecture04-p10-lateral-motion.png", alt: "Lateral motion: a different packet-length pattern is observed"),
    caption: [
      Lateral motion: a different packet-length pattern is observed
    ]
  ),
  figure(lesson-image("Lesson 4/Pics/lecture04-p10-moving-away.png", alt: "Moving away from the camera: the illustrated packet-length trend decreases"),
    caption: [
      Moving away from the camera: the illustrated packet-length trend decreases
    ]
  ),
)

The model was trained on a CGI reconstruction and applied to a real scene. A known layout and constrained movement in a corridor help interpretation. Camera motion and multiple nearby people make inference harder.

Wireless sensing can also infer movement from changes in radio propagation. The example above uses packet statistics.

=== Ethernet
<ethernet>
Ethernet operates at the #strong[data-link layer] and carries #strong[frames]. Source and destination #strong[MAC addresses are 48 bits], or 6 bytes. A frame also includes payload and an error-checking #strong[Frame Check Sequence (FCS)].

#figure(lesson-image("Lesson 4/Pics/lecture04-p13-ethernet-frame-formats.png", alt: "Original Ethernet II and IEEE 802.3 frame diagrams, including address and control fields"),
  caption: [
    Original Ethernet II and IEEE 802.3 frame diagrams, including address and control fields
  ]
)

In #strong[shared Ethernet], devices share a medium. A transmitted frame reaches the segment's devices; a normal NIC accepts relevant destination frames and ignores unrelated unicast traffic. Simultaneous transmissions can collide and require retransmission.

#figure(lesson-image("Lesson 4/Pics/lecture04-p13-shared-ethernet.png", alt: "Shared Ethernet bus connecting multiple computers"),
  caption: [
    Shared Ethernet bus connecting multiple computers
  ]
)

#strong[Switched Ethernet] forwards known unicast frames towards the relevant port rather than every port. Separate links improve efficiency; full-duplex links avoid the shared-medium collision problem. Repeaters/hubs repeat signals, while bridges/switches perform selective forwarding.

#figure(lesson-image("Lesson 4/Pics/lecture04-p13-switched-ethernet.png", alt: "Switched Ethernet: traffic follows the links towards the destination"),
  caption: [
    Switched Ethernet: traffic follows the links towards the destination
  ]
)

The capture position therefore determines which frames are observable.

=== How a sniffer works
<how-a-sniffer-works>
A #strong[MAC address] identifies an interface for local frame delivery; an #strong[IP address] supports network-layer addressing. #strong[ARP --- Address Resolution Protocol] maps an IPv4 address to a local link-layer address.

+ The sender checks its ARP cache.
+ If the mapping is absent, it broadcasts a request for the target IP's MAC address.
+ The target replies; the learned mapping is cached.
+ The sender can address the Ethernet frame appropriately.

#figure(lesson-image("Lesson 4/Pics/lecture04-p16-arp-resolution.png", alt: "Original ARP request/reply and cache-update sequence"),
  caption: [
    Original ARP request/reply and cache-update sequence
  ]
)

Keep two tables distinct: an #strong[ARP cache maps IP addresses to MAC addresses]\; a #strong[switch forwarding table maps MAC addresses to ports].

On a shared segment, #strong[promiscuous mode] makes a NIC deliver frames it receives even when their destination MAC is another interface. On a switched network, this does not make the switch send it traffic from unrelated ports. A monitoring/mirror port can provide the required visibility; see #link("https://wiki.wireshark.org/CaptureSetup/Ethernet")[Wireshark's Ethernet capture explanation].

Two active interception mechanisms:

- #strong[ARP spoofing:] forged ARP information associates another host's or gateway's IP with the interceptor's MAC. Traffic can then be relayed through the interceptor as a #strong[man-in-the-middle (MITM)]. The named tool is `arpspoof`.
- #strong[MAC flooding:] many fabricated source MAC addresses exhaust forwarding-table capacity, potentially causing wider flooding of unknown-destination traffic. The named tool is `macof`. This changes network behaviour and can degrade performance, making the intervention conspicuous.

A flooded switch may forward #strong[unknown unicast traffic within the VLAN]. Forwarding depends on switch configuration and protections. #link("https://www.cisco.com/c/en/us/support/docs/switches/catalyst-6000-series-switches/23563-143.html")[Cisco explanation of unicast flooding]

=== Eavesdropping packet stream
<eavesdropping-packet-stream>
Packet captures support fault diagnosis, intrusion/misuse detection, traffic statistics, content investigation and checking security controls. Captures may also expose credentials or cookies when protocols do not protect them. Encryption can conceal payloads while leaving the traffic-pattern leakage shown earlier.

Document the capture method and its effect on the network: passive observation and active redirection do not preserve the same conditions.

=== Sniffing software
<sniffing-software>
#strong[tcpdump], #strong[Wireshark] and #strong[Snort] support packet capture, inspection, filtering, logging or intrusion detection. Hunt, Ettercap and Dsniff are examples of interception tools.

#strong[Naming correction:] Ethereal is Wireshark's former name, not an independent modern alternative. See the #link("https://www.wireshark.org/news/20060607.html")[project's renaming announcement]. A tool's ability to intercept traffic does not by itself defeat correctly configured authenticated encryption.

=== How to detect a sniffer
<how-to-detect-a-sniffer>
#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Method], [Operating idea], [Limitation],),
    table.hline(),
    [#strong[Ping method]], [Send a probe with the suspect IP but an unexpected destination MAC and look for a response.], [Depends on the host's filtering and protocol stack; promiscuous reception alone does not guarantee a reply.],
    [#strong[ARP method]], [Use specially addressed ARP traffic and a subsequent probe to test whether the host learned information not normally accepted.], [A schematic behavioural test, dependent on implementation.],
    [#strong[Local host analysis]], [Use tools such as `ifconfig` to inspect interfaces and check for suspicious capture processes.], [Interface flags alone do not establish malicious sniffing or exclude capture.],
    [#strong[Latency method]], [Compare probe response times while traffic is being processed.], [Congestion and ordinary load can also delay replies, causing false positives.],
    [#strong[ARP watch]], [Monitor changed or duplicate IP/MAC associations.], [Legitimate reassignment, including DHCP, can cause alerts.],
    [#strong[IDS]], [Correlate packets and address associations and alert on suspicious mismatches.], [An alert requires contextual validation.],
  )]
  , kind: table
  )

These methods provide #strong[indicators], not a universal proof that a sniffer exists or is absent. In particular, #link("https://www.wireshark.org/download/docs/faq.html")[Wireshark's FAQ] notes that capture-library promiscuous mode may not appear in `ifconfig` output.

=== Anti-sniffing measures
<anti-sniffing-measures>
Protect ARP associations and apply switch and gateway controls against redirection. Tools such as Snort, Anti Sniff and arpwatch can help monitor suspicious activity and changes in address mappings.

Use authenticated encrypted communications to protect content, while recognising that metadata can remain observable. Unexpected address mappings are investigation leads; they must be interpreted in the network's configuration and DHCP context.

#figure(lesson-image("Lesson 4/Pics/lecture04-p19-passive-active-mitm.png", alt: "Original comparison of passive interception and active modification in a MITM position"),
  caption: [
    Original comparison of passive interception and active modification in a MITM position
  ]
)

A passive intermediary #strong[observes relayed messages]. An active intermediary can #strong[modify their contents].

#pagebreak(weak: true)
= Network forensics
<network-forensics-1>
Network evidence includes packet captures, live router state, server logs and wireless signals. Authorized passive capture supports investigations, security monitoring and network troubleshooting. Wireshark can filter traffic by IP address, port or protocol. Capture filters limit what is saved. Display filters change what the analyst sees in an existing capture.

== PCAP files
<pcap-files>
Classic #strong[PCAP] stores captured packets. A global header appears once, followed by a header and the captured bytes for each packet.

#figure(lesson-image("Lesson 5/Pics/lecture05-p03-pcap-record-layout.png", alt: "Classic PCAP layout showing one global header followed by packet headers and data"),
  caption: [
    Classic PCAP layout showing one global header followed by packet headers and data
  ]
)

- #strong[Global header.] The magic number identifies byte order and timestamp resolution. The version, snapshot length (`snaplen`, the maximum bytes saved per packet) and link-layer type describe the capture. Modern readers ignore the legacy `thiszone` and `sigfigs` fields. #link("https://github.com/the-tcpdump-group/libpcap/blob/master/pcap-savefile.manfile.in")[libpcap savefile format]
- #strong[Packet header.] In the microsecond format shown, `ts_sec` and `ts_usec` give the seconds and the microsecond fraction. `incl_len` is the captured length in bytes and `orig_len` is the original packet length. Capture truncation, such as a packet exceeding `snaplen`, can make `incl_len` smaller.

== PCAP-\>CSV files
<pcap-csv-files>
A derived CSV can group packets into flows. The example records the application and action, sequence and flow IDs, times, destination IP or resolved name, ports, packet count and ordered signed lengths. Packet sizes, timing and direction can support application profiling even when payloads are encrypted.

In the example, `[79, -185]` represents a 79-byte outgoing packet followed by a 185-byte incoming packet.

#figure(lesson-image("Lesson 5/Pics/lecture05-p04-csv-flow-example.png", alt: "Facebook flow table with the signed packet-length column highlighted and the direction convention below"),
  caption: [
    Facebook flow table with the signed packet-length column highlighted and the direction convention below
  ]
)

== Trojan horse eavesdropping
<trojan-horse-eavesdropping>
Trojan spyware operates on a compromised endpoint and can collect communications, activity logs, calls or camera and microphone data. A passive sniffer observes traffic at a capture point. In a man-in-the-middle (MITM) attack, an intermediary relays communication between endpoints. Endpoint spyware can depend on the device and OS version. Its installation and operation can alter evidence, disrupt services or expose data through additional backdoors.

== Routing analysis
<routing-analysis>
=== TCP/IP router
<tcpip-router>
A router interconnects networks. It uses the destination IP address and its routing table to select a next hop and outgoing interface. Packets between the same endpoints can take different paths when more than one route is available. Routing tables and configurations help explain how traffic was forwarded.

#figure(lesson-image("Lesson 5/Pics/lecture05-p07-routes-and-routing-table.png", alt: "Network with several possible paths between two hosts, beside a routing table with destinations, next routers, ports and costs"),
  caption: [
    Network with several possible paths between two hosts, beside a routing table with destinations, next routers, ports and costs
  ]
)

=== Routing on TCP/IP
<routing-on-tcpip>
- #strong[Components.] ROM, power-on self-test (POST), router OS (Cisco IOS in the example), RAM, flash and nonvolatile RAM (NVRAM).
- #strong[Ports.] LAN and WAN ports carry network traffic. Console and auxiliary ports provide administrative access, for example by using a terminal emulator with a local cable or modem.
- #strong[Modes.] Setup, user, privileged, global configuration and interface configuration. The active mode controls which operations are available.

#figure(lesson-image("Lesson 5/Pics/lecture05-p08-router-ports.png", alt: "Router rear panel with serial and Fast Ethernet interfaces marked"),
  caption: [
    Router rear panel with serial and Fast Ethernet interfaces marked
  ]
)

#emph[The serial interfaces are labelled `0/0/0` and `0/0/1`. The Fast Ethernet interfaces are labelled `0/0` and `0/1`.]

=== Router attacks
<router-attacks>
Router compromise can disrupt connectivity across several networks or redirect their traffic. Infrequent updates and configuration reviews can prolong exposure. Investigators may find signs of reconnaissance, unauthorized access, privilege changes or persistence.

=== Most common router attacks
<most-common-router-attacks>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Attack], [Effect or evidence],),
    table.hline(),
    [Denial of service (DoS)], [Resource exhaustion degrades or interrupts forwarding.],
    [Packet mistreating], [Abnormal packet handling can cause drops, misrouting, loops or congestion.],
    [Routing table poisoning], [Altered routing information can divert traffic along an unexpected path.],
    [Hit and run / persistent], [An isolated attempt leaves a short event window. Persistent attacks produce repeated activity.],
  )]
  , kind: table
  )

=== Gathering volatile router data
<gathering-volatile-router-data>
Use the local console and terminal emulator where possible. Record reference time, router time and active sessions. Preserve the live state and save a copy of the configuration. Compare routing tables and static routes with a known baseline. Check the Address Resolution Protocol (ARP) cache for unexpected IP-to-MAC mappings and corroborate them with other evidence.

#strong[Order of volatility.] Registers and cache → routing tables → ARP cache → process table → kernel statistics and modules → main memory → temporary file systems → secondary memory → router configuration → network topology.

=== Cautions and documenting
<cautions-and-documenting>
Record the complete console session and use read-only `show` commands. Avoid rebooting or changing the configuration because either can destroy evidence. If remote access is necessary, document how it affects what can be collected. Record evidence handling in the #strong[chain of custody], findings in the case report and the nature and scope of the incident in the response record.

=== Attackers and investigators
<attackers-and-investigators>
A #strong[Router Audit Tool (RAT)] assesses configuration security. Configuration reviews, encrypted management traffic, multifactor authentication and centralized authentication reduce exposure.

== Server logs
<server-logs>
=== Server log
<server-log>
Servers record events such as access attempts, requests and errors according to their logging configuration. Logs support troubleshooting, monitoring, performance analysis and audits. In a 4G network, unusual connection records helped identify malfunctioning SIM cards.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Log type], [Typical evidence],),
    table.hline(),
    [System], [Kernel, service, process and OS errors.],
    [Application], [Application events, error details, timestamps and severity.],
    [Security], [Authentication, access and alerts from firewalls, IDSs or other security tools.],
    [Audit], [User actions, data access and configuration changes.],
    [Event], [Selected significant system, security or application events.],
  )]
  , kind: table
  )

Storage formats include plain text, structured records, binary logs, syslog messages and web access formats such as CLF and ELF.

=== Log analysis strategies (1/2)
<log-analysis-strategies-12>
Aggregate records to compare visits, unique visitors, session duration, peak hours, authenticated accounts, entry and exit pages, referrers and errors. Available fields determine which statistics can be derived. Frequent requests may reflect a fault or suspicious activity. Correlate them with authentication, application or network records.

The #strong[NCSA Common Log Format (CLF)] records `host ident authuser date request status bytes`.

```text
127.0.0.1 user-identifier tomasin [30/Aug/2017:10:25:16 -0700] "GET /apache_pb.gif HTTP/1.0" 200 1068
```

- `127.0.0.1` is the logged client address. `user-identifier` is the remote ident value and `tomasin` is the authenticated account. A dash marks an unavailable value in these identity fields.
- The server recorded an HTTP/1.0 `GET` for `/apache_pb.gif` at `10:25:16` with a UTC offset of `−07:00`. Status `200` means success. The status families are `2xx` success, `3xx` redirection, `4xx` client error and `5xx` server error.
- `1068` is the response size in bytes, excluding HTTP headers. #link("https://httpd.apache.org/docs/current/mod/mod_log_config.html.en#examples")[Apache Common Log Format examples]

=== Log analysis strategies (2/2)
<log-analysis-strategies-22>
The #strong[Extended Log Format (ELF)] can record similar events with a configurable field list. In W3C ELF, read the `#Fields` directive to interpret each column. The same approach applies to application and machine logs. Identify the schema, align timestamps and correlate related events. #link("https://www.w3.org/TR/WD-logfile/")[W3C Extended Log File Format]

== Wireless channel sensing
<wireless-channel-sensing>
=== Introduction to wireless forensics
<introduction-to-wireless-forensics>
Wireless forensics collects radio traffic as evidence, including data and multimedia such as voice over IP. Multiple access points (APs) and client roaming can spread a session across frequencies. A radio hopping between channels samples each one intermittently. Simultaneous monitoring limits gaps. Plan processing and storage for the combined throughput, frame sizes and frame counts across monitored channels.

Both example captures cover all 14 channels of the historical 802.11b/g setup.

#figure(
  align(center)[#table(
    columns: (27.27%, 36.36%, 36.36%),
    align: (auto,right,right,),
    table.header([Measurement], [Moving car], [Parking lot],),
    table.hline(),
    [Duration], [25 min], [5 min],
    [Volume and frame count], [74 MB, about 265,000], [24 MB, about 107,000],
    [Networks detected], [60], [24],
    [Open / WEP / WPA networks], [12 / 42 / 6], [4 / 17 / 3],
    [Networks carrying data], [13], [6],
    [Data / management / control frames], [25% / 39% / 36%], [6% / 53% / 41%],
  )]
  , kind: table
  )

Management and control frames dominate both captures. The parking lot capture contains 24 networks in total, based on the security counts. Duration and setting differ between captures, so the counts alone cannot isolate the effect of motion. #link("https://community.broadcom.com/viewdocument/wireless-forensics-tapping-the-air-1?CommunityKey=1ecf5f55-9545-44d6-b0f4-4e4a7f5f5e68&tab=librarydocuments")[Raul Siles, capture tables 3--4]

=== Features for good WF tools
<features-for-good-wf-tools>
- The historical example uses #strong[15 radios]. Fourteen observe the channels simultaneously and one hops across them. The number depends on the channels and coverage needed.
- Use passive monitor mode. Transmissions from the collector can disturb the channel and change the behavior being measured. Capture all authorized traffic when scope permits, and filter by AP or station MAC address during analysis where possible.
- Log GPS time and outdoor position, receiver identity, channel, received signal strength (RSSI) and signal and noise measurements. External antennas improve reception. Remote access can help manage the collection device.
- Encryption can hide payload contents while leaving observable radio and traffic characteristics.

== Analyzing evidences: authentication, attribution, monitoring
<analyzing-evidences-authentication-attribution-monitoring>
- #strong[Authentication] assesses whether a captured stream is genuine.
- #strong[Attribution] links a stream to a source, device, account or user. A link to a device or account requires corroboration before attributing activity to a person.
- #strong[Monitoring] uses captures, logs or signal measurements to detect activity over time. For example, radio beacons can help track movement.

=== Example: intrusion detection systems (IDS)
<example-intrusion-detection-systems-ids>
An #strong[IDS] raises alerts when monitored activity meets criteria for suspicious behavior. Firewalls, antivirus software, applications and other sensors supply additional records for correlation.

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([IDS], [What it monitors],),
    table.hline(),
    [NIDS], [Traffic observed by sensors on monitored network segments.],
    [HIDS], [Events and state on a specific host.],
    [PIDS], [A selected protocol, such as HTTP.],
    [APIDS], [Application-specific exchanges, such as SQL requests.],
  )]
  , kind: table
  )

=== Host-based IDS
<host-based-ids>
HIDS examines system activity, logs, calls, errors and incoming traffic. It can show what happened after traffic reached a host and detect local events such as attempts through a console or USB connection. Its access to host activity can corroborate evidence when network observations differ from what the host processed.

Per-host deployment and updates consume resources and must account for different operating systems. One host has limited visibility into activity across the network. Compromise can disable local monitoring or prevent alert delivery.

=== NIDS
<nids>
Network probes analyze traffic for signatures or deviations from a profile. They can spot activity across hosts, such as a distributed pattern of connection attempts, without running an agent on each monitored host. The #strong[\(MI)] receives traffic. The #strong[Command & Control Interface (CCI)] handles management and reporting, typically over a separate network. Events outside the monitored path require other evidence.

=== NIDS (2/2)
<nids-22>
- #strong[Bandwidth.] Sensors must capture, reassemble and analyze traffic fast enough to keep up. Dropped traffic can leave gaps in evidence.
- #strong[Fragmentation.] A sensor should reconstruct the same packet the destination processes. Overlapping fragments can cause the reconstructed views to differ.
- #strong[Time to live (TTL).] IPv4 forwarding decrements TTL by at least one per routing hop. A router discards a packet when the TTL expires. A packet visible at a probe may never reach the destination, so corroborate claims about delivery with endpoint evidence. #link("https://datatracker.ietf.org/doc/html/rfc1812#section-5.3.1")[RFC 1812, §5.3.1]
- #strong[Encryption.] Encrypted payloads limit content inspection. Flow metadata and authorized endpoint observations can still support detection.

=== Hybrid IDS
<hybrid-ids>
Network sensors and host agents report to a central platform. Correlating alerts across these sources can link network events to host effects and requires processing more data.

=== IDS trigger
<ids-trigger>
#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Trigger], [How it works], [Main trade-offs],),
    table.hline(),
    [#strong[Anomaly Detection (Profile based)]], [Flags deviations from a #strong[nominal] profile built with statistics, rules or a learned model.], [Can flag unknown or insider activity. Needs representative training and updates as behavior changes. Training takes time, alerts can be hard to explain, and false positives and false negatives are possible.],
    [#strong[Misuse Detection (Signature based)]], [Matches observations to rules for known attacks, as in antivirus signature matching.], [Known patterns can be detected as soon as the relevant signatures are deployed. New attacks and variants may evade existing rules. The signature database needs updates and some rules require sensors to retain state across events.],
  )]
  , kind: table
  )

An IDS alert is a lead. Check the related traffic and host evidence to determine whether an intrusion occurred and what it affected.

#pagebreak(weak: true)
= Network forensics
<network-forensics-2>
== IDS trigger
<ids-trigger-1>
An anomaly-based IDS flags deviations from a normal profile. It can detect unfamiliar activity, but training, changing behavior and false alarms affect its reliability. A signature-based IDS matches known patterns and depends on up-to-date rules. Combining the two can broaden coverage. #link("../Lesson%205/5.%20Network%20forensics.md#ids-trigger")[IDS triggers]

== Traceback strategies
<traceback-strategies>
#strong[Traceback] uses network evidence to infer where a packet, flow or transferred file originated. It is useful in distributed denial-of-service investigations and when source IP addresses may be spoofed. A recovered route can identify a likely originating network or terminal. Attributing activity to a person requires additional evidence.

#figure(lesson-image("Lesson 6/Pics/lecture06-p03-traceback-path.png", alt: "Traffic path from the source to the victim and traceback along the reverse sequence of routers"),
  caption: [
    Traffic path from the source to the victim and traceback along the reverse sequence of routers
  ]
)

Traceback can use individual packets or flow data, in real time or after the incident. Coordinated sources, short suspicious flows and incomplete router participation can leave gaps. A practical method must work with existing infrastructure, scale under partial deployment and limit router processing, storage and bandwidth overhead.

== Traceback solutions
<traceback-solutions>
#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Method], [Evidence used], [Constraint],),
    table.hline(),
    [#strong[Packet logging]], [Routers retain packet records or digests. SPIE uses hashes of selected packet fields, and AMN collects sensor reports centrally.], [Retention and processing cost limit coverage.],
    [#strong[Packet marking]], [Participating routers put path information into packets. Probabilistic marking samples packets. Deterministic marking uses a fixed rule, often at the edge.], [Reconstruction depends on deployment and enough usable marks.],
    [#strong[Hybrid]], [Packet marks point to information in router logs, as in Distributed Link List Traceback (DLLT).], [Requires compatible devices along relevant parts of the path.],
  )]
  , kind: table
  )

An #strong[autonomous system (AS)] groups networks under a common routing policy. Traceback can use records within an AS and require cooperation at administrative boundaries.

== Attack reconstruction
<attack-reconstruction>
Align timestamps and correlate host, server and network logs to reconstruct the order of events. The resulting timeline can show how an incident developed and which defenses failed.

A #strong[honeypot] is a monitored decoy, such as a service, host or network. It has no essential workload and is isolated from production. Its logs capture activity directed at the decoy. Document how those records were collected and interpret them in that context. Poor isolation can expose other systems.

== Privacy-preserving networks
<privacy-preserving-networks>
=== Deep web forensics
<deep-web-forensics>
The #strong[surface web] is indexed by ordinary search engines. The #strong[deep web] contains unindexed material, including private databases and pages behind authentication. The #strong[dark web] is a deliberately concealed part of the deep web accessed through overlay networks. #link("https://www.congress.gov/crs_external_products/IF/PDF/IF12172/IF12172.3.pdf")[Congressional Research Service, #emph[The Dark Web]]

The Silk Road case illustrates the value of correlating service, financial and endpoint evidence. Hidden infrastructure, large data volumes and cross-border jurisdiction complicate collection and attribution. Reused usernames or public contact details can provide leads. Bitcoin transactions are public and addresses are pseudonymous, so connecting an address to a person requires corroboration. #link("https://bitcoin.org/bitcoin.pdf")[Bitcoin white paper, §10]

=== Deep web applications
<deep-web-applications>
Tor uses a relay-based anonymity overlay. Freenet and ZeroNet are examples of peer-to-peer publishing systems. ZeroNet uses BitTorrent for distribution and Bitcoin-style cryptography to sign content. #link("https://freenet.org/about/")[Freenet project history] · #link("https://zeronet.io/docs/faq/")[ZeroNet documentation]

#figure(lesson-image("Lesson 6/Pics/lecture06-p08-surface-deep-dark-web.png", alt: "Iceberg diagram illustrating examples of surface-web, deep-web and dark-web content"),
  caption: [
    Iceberg diagram illustrating examples of surface-web, deep-web and dark-web content
  ]
)

#emph[The diagram illustrates access categories. Its percentage labels are unsourced.]

=== Tor network
<tor-network>
For a connection to an ordinary website, the Tor client builds a circuit through entry, middle and exit relays. It encrypts outgoing data with a separate key for each relay, as in $K_1\(K_2\(K_3\(upright("DATA")\)\)\)$. Each relay removes its own layer. The entry relay sees the client connection, and the exit relay connects to the destination.

#image-row(
  figure(lesson-image("Lesson 6/Pics/lecture06-p09-onion-routing-circuit.png", alt: "Tor circuit with an onion proxy, directory information and three relays leading to an external destination"),
    caption: [
      Tor circuit with an onion proxy, directory information and three relays leading to an external destination
    ]
  ),
  figure(lesson-image("Lesson 6/Pics/lecture06-p09-onion-encryption-layers.png", alt: "Nested Tor encryption layers labeled by relay key"),
    caption: [
      Nested Tor encryption layers labeled by relay key
    ]
  ),
)

Most Tor cells have a fixed size, which limits what cell length reveals. Fixed-length cells are #strong[512 bytes] on older link versions and #strong[514 bytes] on link protocol version 4 and later. A cell is a unit of the Tor protocol. #link("https://spec.torproject.org/tor-spec/preliminaries.html")[Tor link protocol specification]

=== Tor forensics
<tor-forensics>
Tor limits what any one relay sees. Timing can still correlate observations at different vantage points. For an ordinary web connection, Tor's encryption ends at the exit, while HTTPS protects application data through to the destination. Timing similarity alone has limited value for attribution. #link("https://support.torproject.org/about-tor/security/attacks-on-onion-routing/")[Tor Project on anonymity limits] · #link("https://support.torproject.org/about-tor/introduction/tor-vs-other-proxies/")[Tor Project on exit visibility]

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Evidence source], [Possible artifacts],),
    table.hline(),
    [#strong[RAM]], [Volatile strings such as URLs, onion addresses and search terms. A dump can also retain active connection information.],
    [#strong[Storage]], [Installation and configuration records, browser files and Windows Registry or Prefetch artifacts where available.],
    [#strong[Network capture]], [Relay connections, packet lengths and timestamps. Correlate them with artifacts from the acquired endpoint.],
  )]
  , kind: table
  )

=== Other solutions
<other-solutions>
- #strong[Spidering and content analysis] collect accessible pages, index text and compare links or similar documents. A bag of words represents a document by its terms or term counts.
- #strong[Dark network analysis] models entities and links as a graph and studies its topology, such as small-world or scale-free structure. #strong[Interactional coherence] compares communication patterns, shared references and forms of address.
- #strong[Authorship analysis] uses writing style or media features. #strong[Sentiment and affect analysis] classify the attitudes or emotions expressed in content.

== Traceback solutions
<traceback-solutions-1>
Standard IPv4 traceroute starts at a time to live (TTL) of #strong[1] and increases it for later probes. A router that drops an expired probe can return an ICMP Time Exceeded message, revealing that hop. The resulting path describes the probe traffic and can differ from the route taken by earlier traffic. A MITM can change where traffic is observed, so compare network evidence with endpoint records. #link("https://www.rfc-editor.org/rfc/rfc5388.html#section-2.1")[RFC 5388, §2.1]

== Combine evidences
<combine-evidences>
=== Combining evidences
<combining-evidences>
For hypothesis $H$ and evidence $E$, Bayes' rule updates prior $P\(H\)$ using likelihood $P\(E divides H\)$:

$ P\(H divides E\)= frac(P\(H\)P\(E divides H\), P\(E\)) . $

If observations $E_1\,dots.h\,E_n$ are conditionally independent given each hypothesis, their likelihoods multiply:

$ P\(H divides E_1\,dots.h\,E_n\)prop P\(H\)product_i P\(E_i divides H\). $

The product uses the likelihoods $P\(E_i divides H\)$. Normalize across the hypotheses to obtain the posterior. Reliable likelihoods can be hard to estimate. Logs of the same event can be dependent even when different systems generated them.

=== Example
<example>
Let $H$ mean that PC-17 is infected, with $P\(H\)= 0.05$. Each update uses the previous posterior $p$ as the new prior and assumes conditional independence under $H$ and $not H$.

$ p' = frac(a p, a p + b\(1 - p\))\,#h(2em) a = P\(E_i divides H\)\,quad b = P\(E_i divides not H\). $

#figure(
  align(center)[#table(
    columns: (20%, 26.67%, 26.67%, 26.67%),
    align: (auto,right,right,right,),
    table.header([Evidence], [$a$], [$b$], [Updated $p'$],),
    table.hline(),
    [Firewall logs show contact with a suspicious IP], [0.90], [0.10], [0.3214],
    [DNS logs show resolution of a malware-associated domain], [0.85], [0.05], [0.8895],
    [Proxy logs show an executable download from that domain], [0.80], [0.08], [0.9877],
  )]
  , kind: table
  )

For the first row, $p' = 0.90\(0.05\)\/\[0.90\(0.05\)+ 0.10\(0.95\)\]$. Equivalently, multiply the prior odds by the likelihood ratios $9$, $17$ and $10$, then convert the final odds to probability. The final posterior is #strong[98.77%]. It depends on the independence assumption, since all three records may describe related network activity.

=== Combining evidences
<combining-evidences-1>
Ken is found dead in a shared apartment. The example assumes one culprit among Barbara ($B$), John ($J$) and Sean ($S$). One witness is 80% sure they heard men arguing. Another is 60% sure Ken planned to lend Sean money, which the example treats as evidence against a motive for Sean. Both accounts support groups of possibilities and leave uncertainty about the individuals.

=== Dempster--Shafer theory
<dempstershafer-theory>
The #strong[theory of belief functions] combines separate bodies of evidence while allowing each piece to support a set of outcomes. Belief in a claim and belief in its complement can both be zero when all support remains uncommitted.

#figure(lesson-image("Lesson 6/Pics/lecture06-p16-sensor-fusion.png", alt: "Measurements from several sources converging in a sensor-fusion diagram"),
  caption: [
    Measurements from several sources converging in a sensor-fusion diagram
  ]
)

=== DS theory: definitions
<ds-theory-definitions>
The #strong[frame of discernment] $X$ contains mutually exclusive and exhaustive elementary outcomes. Its power set $2^X$ contains all subsets, including the empty set. For $X = { A\,N }$, with $A$ meaning attack and $N$ normal operation:

$ 2^X = { diameter\,{ A }\,{ N }\,X } . $

The subset $X$ represents unresolved choice between $A$ and $N$. The power set can also be written as $Theta$.

=== Transferable belief model (TBM)
<transferable-belief-model-tbm>
In the normalized formulation, a #strong[basic belief assignment] is $m : 2^X arrow.r\[0\,1\]$ with $m\(diameter\)= 0$ and $sum_(B subset.eq X) m\(B\)= 1$. The mass $m\(B\)$ is support committed to the subset $B$ as a whole. For example, $m\({ A\,N }\)= 0.30$ leaves $0.30$ uncommitted between the two outcomes.

$ "bel"\(A\)= sum_(B subset.eq A) m\(B\)\,#h(2em) "pl"\(A\)= sum_(B inter A eq.not diameter) m\(B\)= 1 - "bel"\(X\\A\). $

Here $A$ denotes any subset. Belief counts support that implies $A$. Plausibility counts support compatible with $A$. The #strong[Möbius transform] recovers masses from beliefs:

$ m\(A\)= sum_(B subset.eq A)\(- 1\)^(\|A\|-\|B\|) "bel"\(B\). $

=== Interpretation of mass
<interpretation-of-mass>
In the voting analogy, $m\(B\)$ is the fraction of votes cast for the set $B$. A vote can identify one outcome, favor a group, or leave the entire frame open. The switch and sealed-envelope analogies make the same distinction between definite and unresolved outcomes.

=== Interpretation of belief and plausibility
<interpretation-of-belief-and-plausibility>
The interval $\["bel"\(A\)\,"pl"\(A\)\]$ bounds probabilities compatible with the assignment. Its width reflects how much evidence is unresolved about $A$.

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Interval], [Interpretation],),
    table.hline(),
    [$\[0\,1\]$], [Total ignorance about the claim.],
    [$\[0\,0\]$ or $\[1\,1\]$], [The evidence rules it out or fully supports it, respectively.],
    [$\[0.3\,1\]$ or $\[0\,0.8\]$], [Some support for the claim or for its complement, respectively.],
    [$\[0.2\,0.7\]$], [Some evidence supports each side.],
  )]
  , kind: table
  )

=== Dempster--Shafer examples
<dempstershafer-examples>
In the crime-scene example, the detectives assign these illustrative masses. They are a separate input from the two witness assignments below.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,right,right,right,),
    table.header([Set], [$m$], [$"bel"$], [$"pl"$],),
    table.hline(),
    [${ B }$], [0.1], [0.1], [0.4],
    [${ J }$], [0.2], [0.2], [0.7],
    [${ S }$], [0.1], [0.1], [0.6],
    [${ B\,J }$], [0.1], [0.4], [0.9],
    [${ B\,S }$], [0.1], [0.3], [0.8],
    [${ J\,S }$], [0.3], [0.6], [0.9],
    [$X$], [0.1], [1], [1],
  )]
  , kind: table
  )

For ${ J\,S }$, belief adds the masses of ${ J }$, ${ S }$ and ${ J\,S }$, giving $0.6$. Only ${ B }$ carries positive mass disjoint from ${ J\,S }$, so plausibility is $1 - 0.1 = 0.9$.

=== DS's combination rule
<dss-combination-rule>
For independent sources using a common frame, intersect each pair of subsets, multiply their masses and sum products with the same intersection. Normalize over nonempty intersections.

$ q\(C\)= sum_(U inter V = C) m_1\(U\)m_2\(V\)\,#h(2em) K = sum_(C eq.not diameter) q\(C\)= 1 - q\(diameter\). $

For $C e diameter$ and $K > 0$, $m_12\(C\)= q\(C\)\/K$, and $m_12\(diameter\)= 0$. Here $K$ denotes the retained mass. Conditional independence factors the joint likelihood into a product.

=== Example: crime scene
<example-crime-scene>
Model the first witness with $m_1\({ J\,S }\)= 0.8$ and $m_1\(X\)= 0.2$. Model the second with $m_2\({ B\,J }\)= 0.6$ and $m_2\(X\)= 0.4$. All other masses are zero.

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,right,),
    table.header([Intersection], [Product], [Combined mass],),
    table.hline(),
    [${ J }$], [$0.8\(0.6\)$], [0.48],
    [${ J\,S }$], [$0.8\(0.4\)$], [0.32],
    [${ B\,J }$], [$0.2\(0.6\)$], [0.12],
    [$X$], [$0.2\(0.4\)$], [0.08],
  )]
  , kind: table
  )

All intersections are nonempty, so $K = 1$. Under the stated encoding, John has the strongest individual support, with belief $0.48$ and plausibility $1$. The result depends on how the witness statements were translated into masses and leaves the culprit unresolved.

=== Example: fusion of multiple IDS
<example-fusion-of-multiple-ids>
On the frame $X = { A\,N }$, sensor 1 assigns $\(0.32\,0.25\,0.43\)$ and sensor 2 assigns $\(0.35\,0.10\,0.55\)$ to ${ A }\,{ N }\,X$, respectively.

#figure(lesson-image("Lesson 6/Pics/lecture06-p24-ids-product-table.png", alt: "Products grouped by contribution to attack, normal and uncertainty"),
  caption: [
    Products grouped by contribution to attack, normal and uncertainty
  ]
)

Conflict comes from attack paired with normal in either order, so $q\(diameter\)= 0.32\(0.10\)+ 0.25\(0.35\)= 0.1195$ and $K = 0.8805$. The exact products give:

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,right,right,),
    table.header([Set], [Unnormalized $q$], [Normalized $m_12$],),
    table.hline(),
    [${ A }$], [$0.32\(0.35\)+ 0.32\(0.55\)+ 0.43\(0.35\)= 0.4385$], [0.4980],
    [${ N }$], [$0.25\(0.10\)+ 0.25\(0.55\)+ 0.43\(0.10\)= 0.2055$], [0.2334],
    [$X$], [$0.43\(0.55\)= 0.2365$], [0.2686],
  )]
  , kind: table
  )

Attack has the strongest singleton support. The last row is the mass assigned to $X$. The belief of the whole set is $"bel"\(X\)= 1$.

=== Example: fusion of more IDS
<example-fusion-of-more-ids>
Combine the first two sensors and then add each subsequent sensor to the result. The rule is commutative and associative when the sources satisfy its assumptions and each combination is defined.

#figure(lesson-image("Lesson 6/Pics/lecture06-p25-six-ids-fusion.png", alt: "Six IDS inputs and the results of combining their evidence sequentially"),
  caption: [
    Six IDS inputs and the results of combining their evidence sequentially
  ]
)

Combining the inputs in sensor order $1\,2\,dots.h\,6$ gives:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,right,right,right,),
    table.header([Sensors used], [$m\({ N }\)$], [$m\({ A }\)$], [$m\(X\)$],),
    table.hline(),
    [1--2], [0.2624], [0.6504], [0.0872],
    [1--3], [0.5298], [0.4425], [0.0277],
    [1--4], [0.7460], [0.2466], [0.0075],
    [1--5], [0.6201], [0.3768], [0.0031],
    [1--6], [0.4750], [0.5238], [0.0012],
  )]
  , kind: table
  )

=== Pros and cons of DS theory
<pros-and-cons-of-ds-theory>
Mass on sets represents unresolved alternatives and allows fusion without a precise Bayesian prior. The method can combine support for attacks absent from a signature list, provided the sensors supply relevant evidence. The number of subsets is $2^(\|X\|)$, so computation can grow quickly. Dependent sources can overstate support, and strong conflict makes normalization sensitive to small inputs.

=== Contradictions in DS theory
<contradictions-in-ds-theory>
The first witness assigns $0.99$ to John and $0.01$ to Sean. The second assigns $0.99$ to Barbara and $0.01$ to Sean. The only nonempty intersection with positive mass is ${ S }$, so $q\({ S }\)= 0.01^2 = 0.0001$ and $K = 0.0001$. Normalization gives $m_12\({ S }\)= 1$ even though each witness gives Sean only $0.01$. The apparent certainty comes from discarding $0.9999$ of conflicting mass. At total conflict, $K = 0$ and the rule is undefined. #link("https://onlinelibrary.wiley.com/doi/abs/10.1609/aimag.v7i2.542")[Zadeh on conflict in Dempster--Shafer theory]

=== Exercise A.6
<exercise-a.6>
Combining the three IDS inputs gives $"bel"\({ A }\)approx 0.5925$ and $"pl"\({ A }\)approx 0.7441$. #link("../Lesson%208/8.%20Multimedia%20evidences.md#exercise-a6")[Worked Exercise A.6]

=== Exercise A.5
<exercise-a.5>
Terminal C has the strongest singleton support ($0.4737$), narrowly ahead of A ($0.4211$). The conflict is substantial ($0.81$). #link("../Lesson%208/8.%20Multimedia%20evidences.md#exercise-a5")[Worked Exercise A.5]

#pagebreak(weak: true)
= Multimedia evidences
<multimedia-evidences>
== Exercise A.6
<exercise-a.6-1>
Three IDS sensors assess whether a network is under attack. Let $Theta = { A\,S }$, where $A$ means #strong[attack], $S$ means #strong[safe], and mass on $Theta$ represents #strong[uncertainty], not evidence that both occur.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,right,right,right,),
    table.header([Hypothesis], [Sensor A], [Sensor B], [Sensor C],),
    table.hline(),
    [${ A }$], [0.30], [0.35], [0.35],
    [${ S }$], [0.20], [0.25], [0.10],
    [$Theta$], [0.50], [0.40], [0.55],
  )]
  , kind: table
  )

#strong[Dempster's rule:] intersect the hypothesis sets, multiply their masses, and sum products yielding the same intersection. Discard conflicting products (empty intersections), then normalize the remaining masses:

$ q\(X\)= sum_(U inter V = X) m_1\(U\)m_2\(V\)\,#h(2em) m_12\(X\)= frac(q\(X\), Z)\,quad Z = sum_(X eq.not nothing) q\(X\). $

The normalization sum is $Z = 1 - K$, where $K$ is the conflicting mass.

#strong[\1. Combine sensors A and B.] Since ${ A } inter Theta = { A }$, uncertainty contributes to attack when combined with attack evidence; the same applies to safe.

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,right,),
    table.header([Set], [Unnormalized mass $q$], [Normalized mass ($Z = 0.855$)],),
    table.hline(),
    [${ A }$], [$0.30\(0.35\)+ 0.30\(0.40\)+ 0.50\(0.35\)= 0.400$], [0.4678],
    [${ S }$], [$0.20\(0.25\)+ 0.20\(0.40\)+ 0.50\(0.25\)= 0.255$], [0.2982],
    [$Theta$], [$0.50\(0.40\)= 0.200$], [0.2339],
  )]
  , kind: table
  )

Conflict is $0.30\(0.25\)+ 0.20\(0.35\)= 0.145$, so $Z = 1 - 0.145$.

#strong[\2. Combine this result with sensor C], using the same intersections:

#figure(
  align(center)[#table(
    columns: (30%, 30%, 40%),
    align: (auto,auto,right,),
    table.header([Set], [Unnormalized mass (rounded)], [Final mass],),
    table.hline(),
    [${ A }$], [$0.4678\(0.35 + 0.55\)+ 0.2339\(0.35\)approx 0.502924$], [#strong[0.5925]],
    [${ S }$], [$0.2982\(0.10 + 0.55\)+ 0.2339\(0.10\)approx 0.217251$], [0.2559],
    [$Theta$], [$0.2339\(0.55\)approx 0.128655$], [0.1516],
  )]
  , kind: table
  )

The normalization sum is $Z approx 0.848830$. The calculation keeps full precision and rounds the displayed values.

#strong[Interpretation:] attack has the strongest support; combining sensors reduces uncertainty. This mass is not an ordinary probability: $B e l\(A\)= 0.5925$, while $P l\(A\)= m\(A\)+ m\(Theta\)= 0.7441$. Changing the combination order gives the same final result, apart from rounding.

== Exercise A.5
<exercise-a.5-1>
A system failure originates from terminal A, B, or C: $Theta = { A\,B\,C }$. John and Paul assess HIDS/NIDS evidence.

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,right,right,),
    table.header([Set], [John], [Paul],),
    table.hline(),
    [${ A }$], [0.80], [0],
    [${ B }$], [0.10], [0],
    [${ C }$], [0], [0.90],
    [${ A\,B }$], [0], [0.05],
    [$Theta$], [0.10], [0.05],
  )]
  , kind: table
  )

All other masses are zero. Paul's $m\({ A\,B }\)= 0.05$ supports #strong[A or B without distinguishing them]\; it is not 0.05 assigned to each.

Apply the same intersection, multiplication, and normalization rule:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,right,right,),
    table.header([Set], [Nonzero contributions], [$q$], [Final mass],),
    table.hline(),
    [${ A }$], [$0.80\(0.05\)+ 0.80\(0.05\)$], [0.080], [#strong[0.4211]],
    [${ B }$], [$0.10\(0.05\)+ 0.10\(0.05\)$], [0.010], [0.0526],
    [${ C }$], [$0.10\(0.90\)$], [0.090], [#strong[0.4737]],
    [${ A\,B }$], [$0.10\(0.05\)$], [0.005], [0.0263],
    [$Theta$], [$0.10\(0.05\)$], [0.005], [0.0263],
  )]
  , kind: table
  )

For example, John's $Theta$ intersected with Paul's ${ C }$ yields ${ C }$. The sets ${ A\,C }$ and ${ B\,C }$ receive zero mass.

Conflict is $K = 0.80\(0.90\)+ 0.10\(0.90\)= 0.81$\; divide each retained mass by $Z = 0.19$.

#strong[Interpretation:] C is slightly ahead, but A remains strongly supported. Uncertainty allows each expert's preferred hypothesis to survive combination. Because disagreement remains substantial, collect further independent evidence before deciding.

== Intro on multimedia forensics
<intro-on-multimedia-forensics>
Multimedia forensics examines images, videos, and audio to reconstruct their #strong[origin, processing history, and reliability]. Easy editing and realistic synthetic content mean appearance alone cannot establish authenticity.

=== Processing history of multimedia content
<processing-history-of-multimedia-content>
#strong[Real scene → acquisition → in-device processing and storage → editing → upload → download → further edits and uploads.]

Processing starts inside the acquiring device. Later platforms may resize, recompress, or remove metadata, adding further changes even without deliberate tampering.

#figure(lesson-image("Lesson 8/Pics/processing-history.png", alt: "Processing history of multimedia content"),
  caption: [
    Processing history of multimedia content
  ]
)

#emph[Acquisition, editing and repeated sharing.]

=== Forensic questions
<forensic-questions>
For an image, video, or audio file, ask:

- Who captured or created it? Which device or software produced it?
- Was it modified? How, where, and how much?
- Can its content be trusted?
- What does it reveal about the scene? Can other recordings corroborate it?
- Was the generating device or software legitimate?

#strong[Modified does not automatically mean fake:] reducing noise may preserve meaning; removing a person or an audio passage may change it.

=== Authentication of data
<authentication-of-data>
Verify the claimed #strong[device, acquisition time, origin, and integrity]. Applications include validating evidence, tracing illegal material, and supporting ownership claims.

#strong[Watermarking] deliberately embeds a message to identify origin or ownership. In contrast, passive analysis examines traces already present in the signal. Inconsistent traces across regions may indicate composition from different sources.

=== Data enhancement
<data-enhancement>
Recordings often suffer from darkness, distance, noise, blur, or strong compression. Enhancement makes existing details easier to examine: a license plate, a voice in noise, or the timing of gunshots.

It must remain #strong[forensically sound]: improve visibility or audibility while preserving evidential meaning, without treating invented details as recovered evidence.

=== Fake detection
<fake-detection>
Manipulation predates AI: traditional compositing and modern generative tools can support art, advertising, fraud, or public-opinion manipulation. The task is to distinguish genuine recordings from altered or synthetic content and locate meaningful changes.

=== Trace the origin of a given content
<trace-the-origin-of-a-given-content>
Viral content produces many edited copies. Compare them to reconstruct a #strong[provenance tree]: the original is the root; derived versions form branches. This helps trace the source, distribution, and sequence of edits.

#figure(lesson-image("Lesson 8/Pics/content-provenance.png", alt: "Provenance tree of edited image copies"),
  caption: [
    Provenance tree of edited image copies
  ]
)

#emph[Related versions include crops, text overlays, watermarks and face swaps.]

=== Reconstructing the original source
<reconstructing-the-original-source>
Related fragments from different copies or broadcasts can help reconstruct their common source. Shared traces can also link different audio recordings or software variants.

=== Observations
<observations>
Digital objects can survive indefinitely and undergo many processing steps. Each step can leave characteristic #strong[footprints]: sensor imperfections, processing artifacts, or compression traces. What appears to be a defect becomes evidence for reconstructing history.

=== How multimedia forensics answers these questions
<how-multimedia-forensics-answers-these-questions>
#strong[EXIF (Exchangeable Image File Format)] metadata can describe camera model, exposure, focal length, GPS coordinates, timestamps, and editing software. However, metadata can be removed, altered, or based on an incorrect device clock.

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Clue], [What it can suggest], [Main limitation],),
    table.hline(),
    [Camera/software tags], [Acquisition or editing source], [Editable or removable],
    [Capture time and UTC offset], [Event timing and timezone], [Clock settings may be wrong],
    [File-system timestamps], [File handling], [Not necessarily capture time],
    [Pixel/audio-sample traces], [Device or processing history], [Processing can weaken traces],
  )]
  , kind: table
  )

Use #strong[ExifTool] to compare metadata from a smartphone image and an older camera image. Network-synchronized clocks can improve timestamp accuracy. Corroborate timestamps with other evidence.

#strong[Core approach:] use metadata as clues, then inspect traces within image/video pixels or audio samples. Presence, absence, or inconsistency of traces can reveal origin or manipulation.

=== Example
<example-1>
Different platforms and upload methods can leave different metadata patterns, suggesting whether an image passed through a particular service or a web/mobile application. These patterns describe the tested versions: platform updates can change them.

== Basics of signal processing
<basics-of-signal-processing>
To examine traces inside multimedia, represent the content numerically.

=== Digital signal processing
<digital-signal-processing>
#strong[Sampling] discretizes the independent variable; #strong[quantization] discretizes sample values.

For audio, sample a continuous signal $x_a\(t\)$ every $T$ seconds:

$ x\[n\]= x_a\(n T\)\,#h(2em) f_s = 1 / T . $

Audio is a sequence of samples: one channel for mono, two for stereo. A grayscale image is an $M times N$ matrix $I\(x\,y\)$\; a video is a sequence of frames.

=== Quantization
<quantization>
With $b$ bits, a sample has $2^b$ possible levels. Common 8-bit image samples range from #strong[0 to 255]: black to white for grayscale. RGB images store three components per pixel, commonly 8 bits each (#strong[24 bits/pixel]).

Higher bit depths, such as 12 or 16 bits, preserve finer intensity differences, useful in medical imaging.

=== Binary signals
<binary-signals>
Binary images use $I\(x\,y\)in { 0\,1 }$ to represent shape, such as fingerprint ridges or silhouettes for gait analysis. Filtering can clean the image before binarization. Difficult traces may still require grayscale or color information.

#figure(lesson-image("Lesson 8/Pics/binary-signals.png", alt: "Fingerprint filtering and binarization; silhouette extraction"),
  caption: [
    Fingerprint filtering and binarization; silhouette extraction
  ]
)

#emph[A fingerprint is filtered and thresholded. A person is represented by a binary silhouette.]

=== Examples of binarization (1/2)
<examples-of-binarization-12>
Thresholding converts intensity into two classes:

$ B\(u\,v\)= cases(delim: "{", 1 & I\(u\,v\)gt.eq T\,, 0 & I\(u\,v\)< T .) $

#strong[Otsu's method] selects $T$ from the histogram to minimize within-class variance. Equivalently, it maximizes between-class variance $p_0 p_1\(mu_0 - mu_1\)^2$, where $p_i$ and $mu_i$ are the proportion and mean of class $i$.

=== Examples of binarization (2/2)
<examples-of-binarization-22>
#strong[Segmentation] separates foreground objects from the background to produce a binary mask. Color can suffice in simple cases; more complex scenes need methods based on gradients or learned models.

=== Other bit depths
<other-bit-depths>
- #strong[DNA:] a sequence over ${ A\,G\,C\,T }$ needs 2 bits per base. The #strong[Voss representation] uses four binary indicator sequences, one per base; exactly one is 1 at each position.
- #strong[Typing biometrics:] key identity, press duration, intervals between keys, and possibly pressure form a multivariate time series describing typing behavior.

=== Depth and 3D signals (1/2)
<depth-and-3d-signals-12>
A #strong[depth map] $D =\[d\(x\,y\)\]$ stores distance from the camera instead of light intensity. Display brightness encodes depth according to a chosen convention.

Depth supports 3D face/body modelling, pose compensation, and detection of presentation attacks, such as showing a flat photograph to a face-recognition system.

#figure(lesson-image("Lesson 8/Pics/depth-maps.png", alt: "Depth maps and corresponding face photographs"),
  caption: [
    Depth maps and corresponding face photographs
  ]
)

#emph[Depth maps above, corresponding color images below.]

=== Depth and 3D signals (2/2)
<depth-and-3d-signals-22>
A #strong[mesh] represents a surface using vertices, edges, faces, and normals. Faces are commonly triangles or quadrilaterals. Formats such as #strong[PLY] can store geometry and additional properties such as color.

=== 3D time series
<d-time-series>
Track body joints over time to describe motion and recognize gait. A skeleton consists of rigid bones connected by articulated joints. Each joint can have up to #strong[6 degrees of freedom (DoF)]: three translations and three rotations.

=== Joints and DOF
<joints-and-dof>
#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,right,),
    table.header([Joint type], [Allowed motion], [DoF],),
    table.hline(),
    [Hinge], [Rotation around one axis], [1],
    [Saddle], [Two independent motions], [2],
    [Ball-and-socket], [Rotation around three axes], [3],
    [Sliding], [Translation within a plane], [2],
  )]
  , kind: table
  )

=== Joints from acquired signals
<joints-from-acquired-signals>
Track one coordinate series per joint. With $J$ joints, positions yield #strong[$2 J$ coordinates per frame in 2D] or #strong[$3 J$ in 3D]\; 15 joints in 2D give a 30-dimensional series.

Acquire motion with #strong[RGB cameras, depth cameras or IMUs] (accelerometers and gyroscopes). Applications include gait identification, activity recognition and medical movement analysis. Kinect estimates skeleton joints from camera data. Phones and glasses can record motion with built-in sensors.

#figure(lesson-image("Lesson 8/Pics/joint-acquisition.png", alt: "From camera images to joint detection and skeleton tracking"),
  caption: [
    From camera images to joint detection and skeleton tracking
  ]
)

#emph[A learned detector estimates joints from camera input and uses them to form a skeleton.]

#pagebreak(weak: true)
= Camera forensics
<camera-forensics>
== Analysis of signals: filtering
<analysis-of-signals-filtering>
For a linear time-invariant filter, $h\[n\]$ is the response to a unit impulse, $x\[n\]$ is the input and $y\[n\]$ is the output:

$ y\[n\]=\(h * x\)\[n\]= sum_i x\[i\]h\[n - i\]\,#h(2em) y\(t\)= integral_(- oo)^oo x\(a\)h\(t - a\)thin d a . $

Flip $h$, shift it by $n$, then sum the pointwise products. Each output sample measures the alignment of the input with that flipped template at one shift. When the nonzero samples of the rectangle and ramp are disjoint, the output is zero. It rises as they overlap and falls as they separate.

#figure(lesson-image("Lesson 9/Pics/lecture09-p02-convolution-overlap.png", alt: "Input and filter before and after flipping, with sample alignments and convolution output"),
  caption: [
    Input and filter before and after flipping, with sample alignments and convolution output
  ]
)

For two identical rectangular pulses, the overlap length rises and falls linearly, so their convolution is triangular.

#figure(lesson-image("Lesson 9/Pics/lecture09-p02-rectangle-convolution.png", alt: "Convolution of two rectangular pulses"),
  caption: [
    Convolution of two rectangular pulses
  ]
)

== Example: 1D signals (audio)
<example-1d-signals-audio>
Let $x_i\(t\)= sin\(2 pi f_i t\)$. The example starts with $f_0 = 440$ Hz and adds $f_1 = 294$ Hz. The sum has a more complex waveform than either tone alone.

#figure(lesson-image("Lesson 9/Pics/lecture09-p03-one-and-two-tones.png", alt: "One sinusoid, two individual sinusoids, and their summed waveform"),
  caption: [
    One sinusoid, two individual sinusoids, and their summed waveform
  ]
)

Add $f_2 = 349$ Hz and $f_3 = 523$ Hz. Compare the equal-weight sum with $0.5 x_0 + 0.2 x_1 + 0.8 x_2 + 0.4 x_3$. Changing the amplitudes changes the waveform while retaining the same component frequencies.

#figure(lesson-image("Lesson 9/Pics/lecture09-p04-four-tone-mixtures.png", alt: "Four equal-weight sinusoidal components and the corresponding unequal-weight mixture"),
  caption: [
    Four equal-weight sinusoidal components and the corresponding unequal-weight mixture
  ]
)

== Fourier transform
<fourier-transform>
The Fourier transform measures how strongly a signal projects onto sine and cosine components. In the weighted example, a normalized projection onto $x_0$ recovers $0.5$ when the components are orthogonal over the observation interval. The other weights follow from the other projections. The forward kernel is $e^(- j 2 pi f t) = cos\(2 pi f t\)- j sin\(2 pi f t\)$, with $j^2 = - 1$.

#figure(lesson-image("Lesson 9/Pics/lecture09-p05-sinusoid-matching.png", alt: "A sinusoid overlaid on the mixed signal to illustrate matching one component"),
  caption: [
    A sinusoid overlaid on the mixed signal to illustrate matching one component
  ]
)

For continuous time, using $f$ in Hz:

$ X_a\(f\)= integral_(- oo)^oo x_a\(t\)e^(- j 2 pi f t) thin d t\,#h(2em) x_a\(t\)= integral_(- oo)^oo X_a\(f\)e^(j 2 pi f t) thin d f . $

The factor $1\/\(2 pi\)$ applies when writing the inverse transform in terms of angular frequency $omega = 2 pi f$. #link("https://visionbook.mit.edu/image_processing_fourier.html#fourier-transform-for-continuous-signals")[Fourier transform conventions]

For $N$ samples, the #strong[DFT] and its inverse are:

$ X\[k\]= sum_(n = 0)^(N - 1) x\[n\]e^(- j 2 pi k n\/N)\,#h(2em) x\[n\]= 1 / N sum_(k = 0)^(N - 1) X\[k\]e^(j 2 pi k n\/N) . $

Here $k$ is a frequency-bin index. Each coefficient has magnitude $\|X\[k\]\|$ and phase $arg X\[k\]$ in radians. The complete set of complex coefficients reconstructs the samples.

== Fourier properties
<fourier-properties>
Linearity preserves sums and scalar weights. A time shift changes phase, modulation shifts the spectrum, and convolution in time becomes multiplication in frequency. The table uses angular frequency $omega$.

#figure(lesson-image("Lesson 9/Pics/lecture09-p07-fourier-properties.png", alt: "Original Fourier properties table in the angular-frequency convention"),
  caption: [
    Original Fourier properties table in the angular-frequency convention
  ]
)

== Fourier transform: 1D examples
<fourier-transform-1d-examples>
For a causal exponential $x\[n\]= alpha^n u\[n\]$, where $u\[n\]$ is the unit step and $\|alpha\|< 1$, the discrete-time spectrum is $X\(e^(j omega)\)= 1\/\(1 - alpha e^(- j omega)\)$. The time plot labels $alpha = 0.9$ and the spectrum formula uses $0.5$, so the panels illustrate different parameter settings.

#figure(lesson-image("Lesson 9/Pics/lecture09-p08-exponential-transform.png", alt: "Decaying sequence and example periodic magnitude and phase spectra"),
  caption: [
    Decaying sequence and example periodic magnitude and phase spectra
  ]
)

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Time signal], [Spectrum],),
    table.hline(),
    [$cos\(2 pi f_0 t\)$], [Two impulses of weight $1\/2$ at $plus.minus f_0$.],
    [$e^(- pi t^2)$], [$e^(- pi f^2)$ in the Hz convention.],
    [$"rect"\(t\/T\)$], [$T "sinc"\(T f\)$, where $"sinc"\(z\)= sin\(pi z\)\/\(pi z\)$ and $T$ is the pulse width.],
  )]
  , kind: table
  )

#figure(lesson-image("Lesson 9/Pics/lecture09-p08-fourier-transform-pairs.png", alt: "Original sinusoid, Gaussian and rectangular-pulse transform pairs"),
  caption: [
    Original sinusoid, Gaussian and rectangular-pulse transform pairs
  ]
)

The speech example concentrates much of its energy below about 4 kHz. The music example extends over a wider band. A whole-record spectrum shows which frequencies are present across the recording.

#figure(lesson-image("Lesson 9/Pics/lecture09-p09-speech-waveform-and-spectrum.png", alt: "Speech waveform beside its magnitude spectrum"),
  caption: [
    Speech waveform beside its magnitude spectrum
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p09-music-spectrum.png", alt: "Magnitude spectrum of the music example"),
  caption: [
    Magnitude spectrum of the music example
  ]
)

== Spectrograms
<spectrograms>
The #strong[short-time Fourier transform (STFT)] tracks how frequency content changes. Multiply by a window $w$ centered at a frame position, transform that frame and shift by a hop of $R$ samples. For frame $d$ and sampling period $T$:

$ X_d\(f\)= sum_n x\[n\]w\[n - d R\]e^(- j 2 pi f n T) . $

#figure(lesson-image("Lesson 9/Pics/lecture09-p10-stft-window-shifts.png", alt: "Overlapping windows shifted across an audio waveform"),
  caption: [
    Overlapping windows shifted across an audio waveform
  ]
)

The spectrogram displays time frames along columns, frequency bins along rows and $\|X_d\(f\)\|$ as pixel intensity. If the shifted windows sum to one at every sample, the full complex transforms satisfy $sum_d X_d\(f\)= X\(f\)$. Longer windows improve frequency resolution. Shorter windows improve time resolution.

#figure(lesson-image("Lesson 9/Pics/lecture09-p10-tone-and-music-spectrograms.png", alt: "Spectrogram of successive tones beside a denser music spectrogram"),
  caption: [
    Spectrogram of successive tones beside a denser music spectrogram
  ]
)

== Spectrograms-examples
<spectrograms-examples>
Six recordings from five male speakers show the same Finnish word, #emph[puhujantunnistus]. Which two recordings share a speaker? #strong[B and E], according to the original exercise. The pair has similar contours and energy patterns despite slightly different durations. These visual similarities are clues for comparison. #link("https://www.cs.joensuu.fi/pages/pums/public_results/2004_PhLic_Kinnunen_Tomi.pdf")[Kinnunen, Fig. 1.2 and answer on p.~144]

#figure(lesson-image("Lesson 9/Pics/lecture09-p11-speaker-spectrograms.png", alt: "Six labeled speech spectrograms for the same-speaker exercise"),
  caption: [
    Six labeled speech spectrograms for the same-speaker exercise
  ]
)

== DFT for images
<dft-for-images>
For continuous coordinates, let $f_x\,f_y$ be the spatial frequencies and $phi.alt = 2 pi\(f_x x + f_y y\)$. The transform and inverse are:

$ I_a\(f_x\,f_y\)= integral.double_(bb(R)^2) i_a\(x\,y\)e^(- j phi.alt) thin d x thin d y\,#h(2em) i_a\(x\,y\)= integral.double_(bb(R)^2) I_a\(f_x\,f_y\)e^(j phi.alt) thin d f_x thin d f_y . $

For an image $i\[x\,y\]$ of size $N times M$, the forward and inverse discrete transforms are:

$ I\[u\,v\] & = sum_(x = 0)^(N - 1) sum_(y = 0)^(M - 1) i\[x\,y\]e^(- j 2 pi\(u x\/N + v y\/M\))\,\
i\[x\,y\] & = frac(1, N M) sum_(u = 0)^(N - 1) sum_(v = 0)^(M - 1) I\[u\,v\]e^(j 2 pi\(u x\/N + v y\/M\)) . $

The frequency indices are $u\,v$. In the exponent, each coordinate is divided by its own axis length. #link("https://visionbook.mit.edu/image_processing_fourier.html")[2D DFT convention]

== 2D DFT: examples
<d-dft-examples>
A rectangular patch gives a product of sinc-like profiles along the two frequency axes. A photograph often has strong low-frequency magnitude. Phase carries alignment and helps preserve the positions of edges.

#image-row(
  figure(lesson-image("Lesson 9/Pics/lecture09-p13-rectangle-2d-transform.png", alt: "Rectangular patch and its 2D frequency response"),
    caption: [
      Rectangular patch and its 2D frequency response
    ]
  ),
  figure(lesson-image("Lesson 9/Pics/lecture09-p13-photograph-magnitude-and-phase.png", alt: "Photograph with its Fourier magnitude and phase representations"),
    caption: [
      Photograph with its Fourier magnitude and phase representations
    ]
  ),
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p13-photograph-log-spectrum.png", alt: "Portrait paired with the log-magnitude of its spectrum"),
  caption: [
    Portrait paired with the log-magnitude of its spectrum
  ]
)

A local fingerprint patch resembles $w\(x\,y\)= A cos\[2 pi f_0\(x cos theta + y sin theta\)\]$. The peaks sit at $plus.minus f_0\(cos theta\,sin theta\)$. Their distance from the origin gives the ridge frequency, or reciprocal spacing. Their direction is perpendicular to the ridges. $A$ controls the amplitude.

#figure(lesson-image("Lesson 9/Pics/lecture09-p13-fingerprint-spatial-frequency.png", alt: "Fingerprint ridge patch and its two dominant spatial-frequency peaks"),
  caption: [
    Fingerprint ridge patch and its two dominant spatial-frequency peaks
  ]
)

== Filtering
<filtering>
=== Filtering in frequency domain
<filtering-in-frequency-domain>
Transform $x$ and $h$, multiply corresponding coefficients $Y = H X$, then invert $Y$. The DFT product implements circular convolution. Zero-padding to at least the full linear-convolution length gives the linear result. The response magnitude is often shown as $20 log_10\|H\|$ dB, with phase in radians.

#figure(lesson-image("Lesson 9/Pics/lecture09-p15-filter-impulse-and-frequency-response.png", alt: "A filter impulse response beside its frequency response"),
  caption: [
    A filter impulse response beside its frequency response
  ]
)

- #strong[Low-pass / high-pass] retain low / high frequencies.
- #strong[Band-pass / band-reject] retain / suppress a selected band. A narrow band-reject filter can reduce a tonal interference in a recording. Frequencies removed from the noise are also removed from the desired signal.

#figure(lesson-image("Lesson 9/Pics/lecture09-p15-four-filter-types.png", alt: "Low-pass, high-pass, band-pass and band-reject responses"),
  caption: [
    Low-pass, high-pass, band-pass and band-reject responses
  ]
)

=== Examples of filtering
<examples-of-filtering>
Additive white Gaussian noise (AWGN) contaminates a sinusoid. An averaging filter retains much of the low-frequency tone while reducing broadband noise. A $3 times 3$ average with weights $1\/9$ smooths pixel fluctuations and blurs edges.

#figure(lesson-image("Lesson 9/Pics/lecture09-p16-average-filter-on-noisy-sinusoid.png", alt: "Original and noisy sinusoids beside the moving-average output"),
  caption: [
    Original and noisy sinusoids beside the moving-average output
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p16-average-filter-on-image.png", alt: "Image region filtered with a three-by-three averaging kernel"),
  caption: [
    Image region filtered with a three-by-three averaging kernel
  ]
)

=== Filtering for biometrics
<filtering-for-biometrics>
Fingerprint ridges can have bright pores, breaks from cuts or creases, or joins from moisture or pressure. A bank of oriented #strong[Gabor filters] enhances the local ridge pattern at the expected orientation and spacing. Thresholding then separates the enhanced ridges and valleys. Audio filtering uses the same principle of selecting useful frequency content.

#figure(lesson-image("Lesson 9/Pics/lecture09-p17-gabor-filters-and-fingerprint.png", alt: "Oriented Gabor kernels and fingerprint before filtering, after filtering, and after thresholding"),
  caption: [
    Oriented Gabor kernels and fingerprint before filtering, after filtering, and after thresholding
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p17-audio-frequency-components.png", alt: "Audio illustration showing sinusoidal components and a broadband waveform"),
  caption: [
    Audio illustration showing sinusoidal components and a broadband waveform
  ]
)

=== Subband division
<subband-division>
A filter bank splits a signal into frequency bands. Each band can be analyzed or encoded separately and the bands can be combined to reconstruct the signal. In images, subbands represent structure at different scales. In audio, they separate frequency ranges that may contain different sources or noise.

#figure(lesson-image("Lesson 9/Pics/lecture09-p18-subband-filter-bank.png", alt: "Polyphase filter bank separating an input waveform into multiple subbands"),
  caption: [
    Polyphase filter bank separating an input waveform into multiple subbands
  ]
)

=== Example
<example-2>
Narrower bands track variations in $\|S\(f\)\|$ more closely. The voice demonstration compares reconstructions with 128, 512, 1,024 and 8,192 bands. Separate 64-band examples add impulsive noise or music. The band count needed depends on the signal and which details must survive.

#figure(lesson-image("Lesson 9/Pics/lecture09-p19-subband-widths.png", alt: "Original spectrum and piecewise approximations with several subband widths"),
  caption: [
    Original spectrum and piecewise approximations with several subband widths
  ]
)

== Digital cameras
<digital-cameras>
=== Digital camera model
<digital-camera-model>
Light reflected by the scene is focused onto a sensor array. A color filter array lets each photosite sample a color band. The sensor turns light into charge, readout electronics produce a voltage and an analog-to-digital converter (ADC) quantizes it. In-camera processing reconstructs color and may correct the image before storage. These stages leave pixel traces that can complement editable EXIF metadata.

#figure(lesson-image("Lesson 9/Pics/lecture09-p21-digital-camera-pipeline.png", alt: "Camera pipeline from scene and lens through color filters, sensor, digitization, processing and storage"),
  caption: [
    Camera pipeline from scene and lens through color filters, sensor, digitization, processing and storage
  ]
)

=== Lens aberration
<lens-aberration>
#strong[Snell's law] gives $n sin theta = n_f sin theta_f$, with angles measured from the normal. The refractive index varies with wavelength, so red and blue rays can reach different points on the sensor. With $cos theta_R approx cos theta_B$ and $tan theta_c = x_c\/f$ in the geometry shown below, $n_B x_B approx n_R x_R$. Thus $x_R approx alpha x_B$ with $alpha = n_B\/n_R$. #link("https://openstax.org/books/university-physics-volume-3/pages/1-3-refraction")[Law of refraction]

#figure(lesson-image("Lesson 9/Pics/lecture09-p22-refraction-and-dispersion.png", alt: "Off-axis red and blue ray displacements and a prism showing wavelength-dependent refraction"),
  caption: [
    Off-axis red and blue ray displacements and a prism showing wavelength-dependent refraction
  ]
)

=== Chromatic aberration
<chromatic-aberration>
Lateral chromatic aberration produces color fringes at high-contrast edges, especially toward the image periphery. An achromatic doublet reduces wavelength-dependent focus differences.

#figure(lesson-image("Lesson 9/Pics/lecture09-p23-chromatic-aberration-and-doublet.png", alt: "Uncorrected lens dispersion beside compensation with an achromatic doublet"),
  caption: [
    Uncorrected lens dispersion beside compensation with an achromatic doublet
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p23-colour-fringing-centre-edge.png", alt: "Bark texture near the center and outer edge of the lens, showing stronger color fringing at the edge"),
  caption: [
    Bark texture near the center and outer edge of the lens, showing stronger color fringing at the edge
  ]
)

For red and blue positions $upright(bold(p))_R\,upright(bold(p))_B$ and distortion center $upright(bold(c)) =\(x_0\,y_0\)$:

$ upright(bold(p))_R = alpha\(upright(bold(p))_B - upright(bold(c))\)+ upright(bold(c)) . $

In practice, use green as the reference and fit the red and blue alignments. A local displacement pattern that disagrees with the surrounding image can warrant closer examination.

=== Radial distortion
<radial-distortion>
Radial distortion shifts image points toward or away from the distortion center, bending straight lines into barrel or pincushion shapes. The effect is conspicuous in fisheye images. Firmware can resample to correct it. Omnidirectional systems can also require tangential correction.

#figure(lesson-image("Lesson 9/Pics/lecture09-p25-radial-distortion-original-and-corrected.png", alt: "Original camera view and the same view after radial correction"),
  caption: [
    Original camera view and the same view after radial correction
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p25-fisheye-and-omnidirectional.png", alt: "Fisheye and omnidirectional views paired with their optical hardware"),
  caption: [
    Fisheye and omnidirectional views paired with their optical hardware
  ]
)

=== Lens forensics
<lens-forensics>
The radial correction model maps distorted radius $r_d$ to corrected radius $r_u$, both measured from the distortion center:

$ r_u = r_d + k_1 r_d^3 + k_2 r_d^5 . $

Calibration estimates $k_1\,k_2$. Distortion and color-alignment parameters can help distinguish candidate lenses or camera models. Firmware corrections can weaken the traces. #link("https://www.eee.hku.hk/optima/pub/conference/0601_EIf.pdf")[Choi, Lam and Wong, source identification from lens aberration]

#figure(lesson-image("Lesson 9/Pics/lecture09-p26-street-correction-and-distortion-grids.png", alt: "Street scene before and after correction, paired with normal, barrel and pincushion grids"),
  caption: [
    Street scene before and after correction, paired with normal, barrel and pincushion grids
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p26-chromatic-displacement-fields.png", alt: "Lens ray geometry and two chromatic displacement fields, one with a locally inconsistent region"),
  caption: [
    Lens ray geometry and two chromatic displacement fields, one with a locally inconsistent region
  ]
)

== Printer and scanner forensics
<printer-and-scanner-forensics>
=== A quick overview
<a-quick-overview>
- #strong[Inkjet.] A moving head places liquid droplets through fine nozzles while the paper advances.
- #strong[Laser printer.] A laser writes an electrostatic image onto an optical photoconductor (OPC) drum. Toner attaches to the pattern, transfers to paper and is fused with heat and pressure.
- #strong[Document scanner.] A moving optical system illuminates the page. A sensor samples reflected light and the scanner assembles the measurements into a digital image.

#figure(lesson-image("Lesson 9/Pics/lecture09-p27-inkjet-and-laser-printing.png", alt: "Inkjet droplet deposition, laser printing stages and the laser path to a photoconductor"),
  caption: [
    Inkjet droplet deposition, laser printing stages and the laser path to a photoconductor
  ]
)

=== Printer and scanner forensics
<printer-and-scanner-forensics-1>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Device], [Intrinsic traces],),
    table.hline(),
    [Scanner], [Sensor noise, motor or timing bands, color deviations, scratches or smudges on glass, lens or mirrors.],
    [Laser printer], [Banding from gears or drum speed variations, polygon-mirror wobble and toner texture.],
    [Inkjet printer], [Droplet shape and placement, nozzle condition, ink chemistry, missing jets and periodic paper-feed errors.],
  )]
  , kind: table
  )

Deliberately embedded marks, such as yellow tracking dots on some printers, are #strong[extrinsic] signatures. The wine-label example uses print characteristics to compare a questioned label with a reference. A mismatch supports a different printing source under comparable conditions.

#figure(lesson-image("Lesson 9/Pics/lecture09-p29-scanning-and-printing-pipelines.png", alt: "Scanner processing and two printing pipelines from hardcopy or document file to output"),
  caption: [
    Scanner processing and two printing pipelines from hardcopy or document file to output
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p29-scanner-printer-and-inkjet-details.png", alt: "Scanner optics, printer mechanisms and microscope examples of different inkjet dot shapes"),
  caption: [
    Scanner optics, printer mechanisms and microscope examples of different inkjet dot shapes
  ]
)

== Sensor noise
<sensor-noise>
=== Digitalization
<digitalization>
A photosite collects photo-generated charge during exposure. Readout converts that charge to a voltage. Within the linear, unsaturated range, the response scales with the collected light. The array samples this response at individual photosites.

#figure(lesson-image("Lesson 9/Pics/lecture09-p31-photosite-and-sensor-array.png", alt: "Photosite converting incoming light into a voltage, and linear and two-dimensional sensor arrays"),
  caption: [
    Photosite converting incoming light into a voltage, and linear and two-dimensional sensor arrays
  ]
)

=== CMOS active-pixel sensors (APS)
<cmos-active-pixel-sensors-aps>
The illustrated three-transistor pixel contains a photodiode, a reset transistor, a source follower and a row-select transistor. Each row connects its selected pixels to the column readout lines.

#figure(lesson-image("Lesson 9/Pics/lecture09-p32-cmos-active-pixel-circuit.png", alt: "Three-transistor CMOS active-pixel circuit with reset, row and column lines"),
  caption: [
    Three-transistor CMOS active-pixel circuit with reset, row and column lines
  ]
)

=== CMOS APS
<cmos-aps>
The animation demonstrates sequential row selection and voltage readout. The selection circuitry determines which pixel signals appear on the column lines.

=== CCD
<ccd>
A #strong[charge-coupled device] accumulates charge at the photosites during exposure. Clocked gates transfer charge packets through shift registers to an amplifier, which converts them into voltage for sampling. Exposure and charge transfer are distinct from the subsequent sequential readout.

#figure(lesson-image("Lesson 9/Pics/lecture09-p34-ccd-charge-transfer.png", alt: "CCD gates and the potential well holding a charge packet below the active gate"),
  caption: [
    CCD gates and the potential well holding a charge packet below the active gate
  ]
)

=== Photosensors in a camera
<photosensors-in-a-camera>
Under uniform illumination, ideal photosites give equal outputs. Real pixels vary slightly in size and sensitivity because of manufacturing. #strong[Fixed-pattern noise] describes repeatable spatial differences, including dark-signal nonuniformity and #strong[photo-response nonuniformity] (PRNU). Photon shot noise and readout noise add variation from one capture to another.

#figure(lesson-image("Lesson 9/Pics/lecture09-p36-photosensor-and-photon-collection.png", alt: "Photosensor diagram illustrating the collection and readout of incoming photons"),
  caption: [
    Photosensor diagram illustrating the collection and readout of incoming photons
  ]
)

=== Camera ballistic
<camera-ballistic>
Acquisition traces can support links between an image and a candidate camera or help distinguish acquisition devices. Generative models may also leave systematic residual patterns related to their architecture or training. Camera PRNU comes from the physical sensor, while deliberate watermarks carry information added during generation or processing.

=== Photo response non uniformity (PRNU)
<photo-response-non-uniformity-prnu>
Imagine photosites as buckets collecting rain at a uniform rate. Differences between the buckets produce unequal water levels. Similarly, individual pixels respond differently under uniform light.

#figure(lesson-image("Lesson 9/Pics/lecture09-p38-scene-and-sensor-array.png", alt: "Scene over a pixel array in the PRNU demonstration"),
  caption: [
    Scene over a pixel array in the PRNU demonstration
  ]
)

#figure(lesson-image("Lesson 9/Pics/lecture09-p39-p40-bucket-array-and-unequal-responses.png", alt: "Original paired illustrations of a grid of buckets and unequal measured responses"),
  caption: [
    Original paired illustrations of a grid of buckets and unequal measured responses
  ]
)

=== PRNU (photo-response non-uniformity)
<prnu-photo-response-non-uniformity>
At one photosite, let $I$ be the measured value, $I_0$ the ideal value, $K$ the repeatable sensor-specific gain variation and $Theta$ other noise:

$ I = I_0\(1 + K\)+ Theta . $

The term $I_0 K$ is multiplicative. Its absolute contribution grows with signal level before saturation. The underlying pattern $K$ is treated as stable across captures. The extended model $I = g^gamma\[I_0\(1 + K\)+ Theta\]^gamma + Q$ adds gain $g$, gamma correction $gamma$ and compression or quantization error $Q$.

==== PRNU estimation
<prnu-estimation>
Denoise each observed reference image $I_i$ with $F$. Subtract the denoised image to estimate a noise residual:

$ W_i = I_i - F\(I_i\)approx I_i K + Sigma_i . $

$F\(I_i\)$ estimates the clean image. Replacing the ideal intensity by $I_i$ in the small multiplicative term leaves a residual error that is included in the additive noise $Sigma_i$. Fit the common pattern pixel by pixel by least squares across $N$ images:

$ hat(K) = frac(sum_(i = 1)^N W_i I_i, sum_(i = 1)^N I_i^2) . $

Apply the denoiser to the measured image $I_i$.

#figure(lesson-image("Lesson 9/Pics/lecture09-p43-prnu-residual-derivation.png", alt: "PRNU residual derivation separating the intensity-weighted term from the remaining noise"),
  caption: [
    PRNU residual derivation separating the intensity-weighted term from the remaining noise
  ]
)

=== PRNU detection
<prnu-detection>
Use about 20 bright, unsaturated #strong[flat-field] reference images. Uniform content reduces the scene structure in the residual. For a questioned image $J$, compute $W_J = J - F\(J\)$ and compare it with $J hat(K)$ after aligning the pixel grids.

- #strong[Normalized cross-correlation (NCC).] For aligned arrays $X\,Y$, center both arrays and divide the dot product by the product of their centered norms:

  $ rho = frac(chevron.l X - macron(X)\,Y - macron(Y) chevron.r, lr(bar.v.double X - macron(X) bar.v.double) thin lr(bar.v.double Y - macron(Y) bar.v.double)) . $

- #strong[Peak-to-correlation energy (PCE).] Let $rho\(s\)$ be NCC at shift $s$, $s_p$ the peak shift and $cal(S)$ the shifts used for the background estimate. The unsigned score compares the squared peak with the mean squared correlation:

  $ upright(P C E) = frac(rho\(s_p\)^2, frac(1, \|cal(S)\|) sum_(s in cal(S)) rho\(s\)^2) . $

  $cal(S)$ can cover the entire correlation grid or exclude a small neighborhood around the peak, depending on the PCE definition. #link("https://ws.binghamton.edu/fridrich/Research/EI7254-18.pdf")[Goljan, Fridrich and Filler, PCE definition]

=== PRNU in practice
<prnu-in-practice>
#figure(lesson-image("Lesson 9/Pics/lecture09-p45-prnu-workflow.png", alt: "PRNU workflow comparing a camera fingerprint from flat-field images with the residual of a questioned image"),
  caption: [
    PRNU workflow comparing a camera fingerprint from flat-field images with the residual of a questioned image
  ]
)

A strong match supports a common sensor origin. Strong compression, scaling, cropping and scene texture can weaken the score even when the images come from the same device.

#pagebreak(weak: true)
= Camera forensics
<camera-forensics-1>
== PRNU in practice
<prnu-in-practice-1>
#strong[Question.] Did either candidate device take the office photo? Estimate each device's photo-response non-uniformity (PRNU) and look for it in the same questioned image.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p02-prnu-workflow.png", alt: "Workflow for estimating and matching camera PRNU", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p03-prnu-questioned-image.png", alt: "Questioned office photo loaded in the camera comparison tool", max-height: 66mm),
)

+ Take about #strong[10--20 flat-field photos] with each candidate, for example of an evenly lit wall. Use enough light for a measurable sensor pattern and avoid clipping because saturated pixels lose intensity variation.
+ For each reference $I_i$, subtract its denoised version $F\(I_i\)$ to get $W_i = I_i - F\(I_i\)$. Estimate the device pattern pixel by pixel using $hat(K) = sum_i I_i W_i\/sum_i I_i^2$.
+ For questioned image $J$, compare $W_J = J - F\(J\)$ with the expected pattern $J hat(K)$. Compute normalized cross-correlation across pixel shifts to test alignment. Peak-to-correlation energy (#strong[PCE]) measures the peak against the background energy of the correlation surface. #link("../Lesson%209/9.%20Camera%20forensics%20and%20acquisition%20traces.md")[PRNU estimation] · #link("https://ws.binghamton.edu/fridrich/Research/EI7254-18.pdf")[PCE and false-alarm model]

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p04-flat-field-reference-capture.png", alt: "Taking a flat-field reference photo of a plain wall", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p05-p06-prnu-phone-and-camera-comparison.png", alt: "Phone reference setup on the left and camera reference setup on the right", max-height: 66mm),
)

#figure(
  align(center)[#table(
    columns: (33.33%, 33.33%, 33.33%),
    align: (auto,auto,auto,),
    table.header([Candidate], [Result], [Interpretation],),
    table.hline(),
    [Phone], [No distinct correlation peak. Reported PCE $approx - 1.2$.], [The test found no match.],
    [Camera], [One distinct peak at the matching shift. PCE $approx 213$.], [The test supports this camera as the source.],
  )]
  , kind: table
  )

Under the test's no-match model, the camera result had a false-alarm probability of about $10^(- 48)$. This measures how rarely an unrelated device would score that high under the model.

Ordinary photos can serve as references if they reliably come from one device. Scene detail left after denoising can contaminate the estimate. WhatsApp recompression can weaken PRNU enough to prevent a match.

== Digital camera model
<digital-camera-model-1>
Light passes through the lens and color filters to the sensor. The camera digitizes the sensor readings and processes them into an image. Sensor imperfections and digital processing leave different traces.

#figure(lesson-image("Lesson 10/Pics/lecture10-p07-camera-model-and-colour-filter.png", alt: "Camera pipeline from lens and color filters to digitization, processing, and storage"),
  caption: [
    Camera pipeline from lens and color filters to digitization, processing, and storage
  ]
)

=== Spectrum of colors
<spectrum-of-colors>
White light can contain many wavelengths. A prism separates them. An RGB display uses three primary channels to reproduce a range of perceived colors. Each filter or primary has its own spectral response.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p08-visible-light-dispersion.png", alt: "Prism dispersing visible light into its component colors", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p08-rgb-spectrum-and-chromaticity.png", alt: "Example red, green, and blue spectral peaks beside a chromaticity diagram", max-height: 66mm),
)

=== Color sensors
<color-sensors>
A CCD or CMOS photosite integrates incoming light into a single reading. Color acquisition requires separating wavelengths.

- #strong[Three-chip camera.] Prisms and filters split the incoming light into three bands, each measured by a separate sensor.
- #strong[Single-chip camera.] A color filter array (#strong[CFA]) lets each photosite measure one band. Firmware estimates the other two values at each site. This reconstruction is #strong[demosaicing].

#figure(lesson-image("Lesson 10/Pics/lecture10-p09-single-chip-demosaicing.png", alt: "Single-chip color mosaic and reconstruction of three channels and a full-color image"),
  caption: [
    Single-chip color mosaic and reconstruction of three channels and a full-color image
  ]
)

=== CFA interpolation detection
<cfa-interpolation-detection>
A Bayer CFA repeats a $2 times 2$ tile with two green, one red, and one blue site. Each reconstructed channel contains a regular arrangement of measured and estimated values. Values estimated from neighbors can retain periodic correlations.

#figure(lesson-image("Lesson 10/Pics/lecture10-p10-bayer-mosaic-and-rgb-channels.png", alt: "Bayer mosaic enlarged from an image and its separated RGB color planes"),
  caption: [
    Bayer mosaic enlarged from an image and its separated RGB color planes
  ]
)

In the green example, estimate missing values in the first column from the measured samples immediately above and below. Row 2 gives $\(10 + 12\)\/2 = 11$, and row 4 gives $\(12 + 6\)\/2 = 9$.

#figure(lesson-image("Lesson 10/Pics/lecture10-p10-green-channel-interpolation.png", alt: "Worked green-channel interpolation with both estimated values circled"),
  caption: [
    Worked green-channel interpolation with both estimated values circled
  ]
)

=== Color interpolation
<color-interpolation>
The available neighbors depend on the channel and CFA position. A basic interpolator averages along the relevant row or column. An edge-aware method can choose the smoother direction to avoid averaging across a sharp transition.

#figure(lesson-image("Lesson 10/Pics/lecture10-p11-directional-colour-interpolation.png", alt: "Vertical and horizontal green and blue interpolation patterns"),
  caption: [
    Vertical and horizontal green and blue interpolation patterns
  ]
)

=== Demosaicing artifacts
<demosaicing-artifacts>
Fine detail can cause false color. In the lighthouse comparison, bilinear interpolation produces color along the fence and nearby edges. Methods A and B reduce it. Differences in interpolation can provide clues about the model or firmware that processed an image.

#figure(lesson-image("Lesson 10/Pics/lecture10-p12-demosaicing-artifacts-comparison.png", alt: "Original lighthouse image beside bilinear interpolation and methods A and B"),
  caption: [
    Original lighthouse image beside bilinear interpolation and methods A and B
  ]
)

=== Similar traces in resampled images
<similar-traces-in-resampled-images>
Resizing creates correlations. In this example, a $6 times 6$ grid expands to $6 times 12$ by inserting columns between recorded samples. The first interpolated value is $\(11 + 3\)\/2 = 7$. A region with a different resampling trace may have been processed separately. Legitimate resizing can leave the same trace. Acquisition traces also help distinguish scanner and camera images.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p13-resampling-example-image.png", alt: "Photograph used to introduce local resizing traces", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p13-resampling-grid.png", alt: "Original 6-by-6 grid and first inserted column in the 6-by-12 grid", max-height: 66mm),
)

=== A simple estimation approach
<a-simple-estimation-approach>
For one color channel, predict the pixel from a weighted sum of nearby values. The interpolation weights and which pixels follow that predictor are both unknown. Estimate them together, then test whether the predictable pixels follow a repeating pattern.

=== Demosaicing detection
<demosaicing-detection>
For channel values $I\(x\,y\)$, use a $\(2 m + 1\)times\(2 m + 1\)$ neighborhood $cal(N)$ with offsets $\(u\,v\)$. The center has weight $alpha_(0\,0) = 0$ so the predictor uses surrounding pixels. #link("https://hfarid.org/downloads/publications/sp05a.pdf")[Popescu and Farid, CFA interpolation model]

$ hat(I)_d\(x\,y\)= sum_(\(u\,v\)in cal(N)) alpha_(u\,v) I\(x + u\,y + v\)\,#h(2em) r\(x\,y\)= I\(x\,y\)- hat(I)_d\(x\,y\). $

A small residual $r$ makes the interpolation model more plausible at that pixel.

#figure(lesson-image("Lesson 10/Pics/lecture10-p15-demosaicing-neighbourhood.png", alt: "Demosaicing neighborhood of width and height 2m plus 1 around a missing green sample"),
  caption: [
    Demosaicing neighborhood of width and height 2m plus 1 around a missing green sample
  ]
)

=== Expectation-maximization: main description
<expectation-maximization-main-description>
Suppose points came from two Gaussian sources $A$ and $B$ with unknown labels. Start with estimates of the sources. Assign each point probabilities of belonging to either source, then refit each source with those probabilities as weights. The illustrated points have $\(P\(A\)\,P\(B\)\)=\(0.6\,0.4\)$ and $\(0.2\,0.8\)$. Update the probabilities and refit until the estimates stabilize.

#figure(lesson-image("Lesson 10/Pics/lecture10-p16-em-two-source-example.png", alt: "Expectation-maximization illustration with two Gaussian sources and soft assignments"),
  caption: [
    Expectation-maximization illustration with two Gaussian sources and soft assignments
  ]
)

=== Expectation-maximization
<expectation-maximization>
For observed samples $x_i$, hidden labels $z_i$, and parameters $theta$, the observed log-likelihood is $ell\(theta\)= sum_i log sum_z p\(x_i\,z divides theta\)$. For label distributions $q_i\(z\)$, Jensen's inequality gives

$ ell\(theta\)gt.eq sum_i sum_z q_i\(z\)log frac(p\(x_i\,z divides theta\), q_i\(z\)) . $

+ #strong[E-step.] Set $q_i\(z\)= p\(z divides x_i\,theta_(upright(o l d))\)$. The bound then equals the log-likelihood at the current parameters.
+ #strong[M-step.] Keep $q_i$ fixed and maximize the bound over $theta$. Repeat both steps to convergence.

The bound follows from the concavity of $log$. #link("https://doi.org/10.1111/j.2517-6161.1977.tb01600.x")[Dempster, Laird and Rubin, EM algorithm]

=== Demosaicing detection
<demosaicing-detection-1>
- #strong[E-step.] Model the residual of a predicted pixel as zero-mean Gaussian with variance $sigma^2$. For the other class, use a uniform density $1\/delta$, with $delta$ the range of possible values. With equal class priors, the posterior probability of interpolation is

  $ w\(x\,y\)= frac(L_(upright(i n t)), L_(upright(i n t)) + 1\/delta)\,#h(2em) L_(upright(i n t)) = frac(1, sigma sqrt(2 pi)) exp #h(-0.167em) (- frac(r\(x\,y\)^2, 2 sigma^2)) . $

- #strong[M-step.] Refit $alpha$ by minimizing $sum_(x\,y) w\(x\,y\)r\(x\,y\)^2$ and update the residual variance. Repeat, then arrange the final posterior probabilities $w\(x\,y\)$ as a #strong[probability map]. #link("https://hfarid.org/downloads/publications/sp05a.pdf")[Popescu and Farid, E-step and weighted least-squares update]

=== Examples
<examples>
Take the magnitude of the two-dimensional Fourier transform of the probability map. In the CFA example, regularly spaced interpolation sites produce distinct spectral peaks. The comparison image has a diffuse spectrum. Image texture, resizing, and compression can affect the pattern, so interpret the peaks alongside other traces.

#figure(lesson-image("Lesson 10/Pics/lecture10-p20-cfa-probability-maps-and-spectra.png", alt: "CFA and comparison images, their probability maps, and the corresponding Fourier magnitudes"),
  caption: [
    CFA and comparison images, their probability maps, and the corresponding Fourier magnitudes
  ]
)

== Compression
<compression>
=== Coding
<coding>
A coding standard specifies the bitstream structure and how to decode it. Encoders can make different decisions about quantization, rate control, and motion search while generating valid streams. Those decisions can leave clues about the encoder and its settings.

=== Lossless and lossy coding
<lossless-and-lossy-coding>
- #strong[Lossless] coding reconstructs the input exactly by exploiting redundancy. An analogy is Morse code, where common #strong[E] uses one dot and rarer #strong[J] uses a dot and three dashes. ZIP is a lossless format. GIF applies lossless LZW coding to palette indices. Producing the palette from a full-color image can discard colors. #link("https://giflib.sourceforge.net/gifstandard/GIF89a.html")[GIF89a specification]
- #strong[Lossy] coding accepts reconstruction error to use fewer bits. Baseline JPEG and MP3 are examples. JPEG 2000 supports both reversible and irreversible coding.

#figure(lesson-image("Lesson 10/Pics/lecture10-p23-letter-frequency-and-morse-code.png", alt: "English letter frequencies and the corresponding International Morse code chart"),
  caption: [
    English letter frequencies and the corresponding International Morse code chart
  ]
)

=== Lossy coding
<lossy-coding>
#strong[Rate--distortion] compares reconstruction error with the bit rate needed to achieve it. Full-reference measures use the source as a reference. For $N$ samples $a_i$ and reconstructed values $b_i$,

$ upright(M S E) = 1 / N sum_i\(a_i - b_i\)^2\,#h(2em) upright(P S N R) = 10 log_10 255^2 / upright(M S E) quad upright("for 8-bit samples") . $

Higher PSNR means lower MSE. #strong[SSIM] compares luminance, contrast, and structure using local means $mu_a\,mu_b$, variances $sigma_a^2\,sigma_b^2$, covariance $sigma_(a b)$, and stabilizing constants $c_1\,c_2$. #link("https://ece.uwaterloo.ca/~z70wang/publications/ssim.pdf")[Wang et al., SSIM]

$ upright(S S I M)\(a\,b\)= frac(\(2 mu_a mu_b + c_1\)\(2 sigma_(a b) + c_2\), \(mu_a^2 + mu_b^2 + c_1\)\(sigma_a^2 + sigma_b^2 + c_2\)) . $

No-reference metrics estimate quality from the reconstructed image alone. Subjective tests ask viewers to rate perceived quality. The plot compares the bit rates the two encoders use to reach given PSNR values.

#figure(lesson-image("Lesson 10/Pics/lecture10-p24-distortion-versus-bitrate.png", alt: "Rate–distortion comparison of x264 and x265, plotting PSNR against bit rate"),
  caption: [
    Rate--distortion comparison of x264 and x265, plotting PSNR against bit rate
  ]
)

=== Example
<example-3>
Using the JPEG measurements and a 24-bit RGB reference, divide 24 by the compressed bits per pixel to obtain the size reduction.

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,right,right,right,),
    table.header([Quality factor], [PSNR], [Compressed rate], [Compressed to original],),
    table.hline(),
    [90], [41.26 dB], [2.31 bpp], [$24\/2.31 approx 10.4$, about $1 : 10$],
    [10], [31.98 dB], [0.31 bpp], [$24\/0.31 approx 77.4$, about $1 : 77$],
  )]
  , kind: table
  )

At QF 10 the sky shows more visible blocks and lower fidelity. QF is an encoder control.

#figure(lesson-image("Lesson 10/Pics/lecture10-p25-jpeg-quality-comparison.png", alt: "Lighthouse at JPEG quality factors 90 and 10 with enlarged details"),
  caption: [
    Lighthouse at JPEG quality factors 90 and 10 with enlarged details
  ]
)

=== JPEG coding scheme
<jpeg-coding-scheme>
+ Typical JPEG/JFIF color encoding converts RGB to #strong[YCbCr] and may subsample the chroma channels.
+ Split components into $8 times 8$ blocks and apply the #strong[discrete cosine transform (DCT)]. Divide the coefficients by their quantization steps and round.
+ Encode the DC difference from the preceding block of that component. Scan the AC coefficients in zigzag order and encode runs of zeros. Baseline JPEG uses Huffman entropy coding.

Chroma subsampling and coefficient quantization discard information. YUV is used here as shorthand for the luma/chroma conversion. #link("https://www.w3.org/Graphics/JPEG/itu-t81.pdf")[JPEG standard, Annex A] · #link("https://www.itu.int/rec/dologin_pub.asp?id=T-REC-T.871-201105-I%21%21PDF-E&lang=e&type=items")[JFIF color convention, § 6.2]

#figure(lesson-image("Lesson 10/Pics/lecture10-p26-jpeg-encoder-flow.png", alt: "JPEG encoder flow from RGB conversion through transform, quantization, and coding"),
  caption: [
    JPEG encoder flow from RGB conversion through transform, quantization, and coding
  ]
)

=== Frequency representation
<frequency-representation>
For a smooth block, the DCT often concentrates most energy into a few low-frequency coefficients. The top-left #strong[DC] coefficient represents the block average up to scaling and level shift. The #strong[AC] coefficients represent variation. Small coefficients can become zero after quantization, which reduces the number of values to code.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p27-block-fft-and-dct.png", alt: "Block Fourier and cosine transform comparison with the concentration of DCT energy highlighted", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p27-dct-eight-by-eight-block.png", alt: "An 8-by-8 sample block and its illustrative sparse DCT representation", max-height: 66mm),
)

=== Quantization & blocking artifacts
<quantization-blocking-artifacts>
For $q = 2$, floor $x\/q$. With $x =\(39\,38\,37\,38\)$, the indices are $\(19\,19\,18\,19\)$. Multiplying by $q$ reconstructs $\(38\,38\,36\,38\)$, so $x - tilde(x) =\(1\,0\,1\,0\)$. JPEG DCT quantization normally rounds to the nearest integer. #link("https://www.w3.org/Graphics/JPEG/itu-t81.pdf")[JPEG standard, § A.3.4]

#figure(lesson-image("Lesson 10/Pics/lecture10-p28-floor-quantization-example.png", alt: "Worked quantization with step size 2, reconstructed samples, and errors"),
  caption: [
    Worked quantization with step size 2, reconstructed samples, and errors
  ]
)

Coarser quantization generally reduces the bit rate and increases distortion. Processing blocks independently can make their boundaries visible (#strong[blocking]). Losing high-frequency detail around sharp edges can produce ripples (#strong[ringing]).

#figure(lesson-image("Lesson 10/Pics/lecture10-p28-blocking-and-ringing.png", alt: "JPEG blocking and ringing artifacts annotated on a portrait"),
  caption: [
    JPEG blocking and ringing artifacts annotated on a portrait
  ]
)

=== Frame building
<frame-building>
JPEG markers identify the start and end of the image, its frame and scans, and tables needed for decoding. The frame gives dimensions, components, and sampling factors. The scan identifies its components and entropy table selectors. Quantization and Huffman tables describe decoding parameters. APP1 can hold Exif metadata. Layout choices and table values can help compare encoders. #link("https://www.w3.org/Graphics/JPEG/itu-t81.pdf")[JPEG standard, Annex B]

#figure(lesson-image("Lesson 10/Pics/lecture10-p29-jpeg-frame-structure.png", alt: "Simplified JPEG frame, scan, segment, and block structure with their parameters"),
  caption: [
    Simplified JPEG frame, scan, segment, and block structure with their parameters
  ]
)

=== Similar strategies for audio: MP3
<similar-strategies-for-audio-mp3>
MP3 (#strong[MPEG-1 Audio Layer III]) uses a filter bank and transform to represent sound in frequency bands. A psychoacoustic model estimates masking, where a strong sound makes nearby components or quantization noise less audible. The encoder uses this estimate to allocate bits, quantize and code the coefficients, then format the bitstream.

#figure(lesson-image("Lesson 10/Pics/lecture10-p30-mp3-encoder.png", alt: "MP3 coding diagram with the filter bank and psychoacoustic model driving bit allocation"),
  caption: [
    MP3 coding diagram with the filter bank and psychoacoustic model driving bit allocation
  ]
)

=== Generic predictive video coding architectures
<generic-predictive-video-coding-architectures>
Neighboring frames share much of their content. For a block in frame $t$, the encoder searches a window in a decoded reference frame $t - k$. The displacement $\(d_x\,d_y\)$ is a #strong[motion vector]. It signals the selected predictor and codes the residual, $upright("current block") - upright("predicted block")$.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p31-motion-search-window.png", alt: "Motion search window and block displacement between current and reference frames", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p31-motion-vector-scene-example.png", alt: "Scene example showing motion search and the prediction-plus-residual relationship", max-height: 66mm),
)

=== Example: MC-prediction for two consecutive frames
<example-mc-prediction-for-two-consecutive-frames>
The two traffic frames differ because the cars move. Motion-compensated blocks predict most of the current frame. The residual is prominent around moving objects and newly exposed regions. Adding the residual back to the prediction reconstructs the current frame, subject to coding loss.

#figure(lesson-image("Lesson 10/Pics/lecture10-p32-motion-compensation-and-residual.png", alt: "Reference traffic frame, current frame, motion-compensated prediction, and residual"),
  caption: [
    Reference traffic frame, current frame, motion-compensated prediction, and residual
  ]
)

=== Constant bit rate
<constant-bit-rate>
#strong[Constant bit rate (CBR)] targets a fixed bit rate. With the same bit budget, motion or fine detail can raise distortion. At #strong[250 kbit/s] and #strong[1 Mbit/s], quality varies with both rate and content.

#figure(lesson-image("Lesson 10/Pics/lecture10-p33-constant-bitrate-comparison.png", alt: "Two video clips encoded at 250 kbit/s and 1 Mbit/s"),
  caption: [
    Two video clips encoded at 250 kbit/s and 1 Mbit/s
  ]
)

=== Constant quality
<constant-quality>
In #strong[constant rate factor (CRF)] mode the encoder varies the bit rate with content to target a quality level. In this example, lowering CRF from 45 to 27 increases one file from #strong[665 KB to 2.0 MB], and another from #strong[1.2 MB to 5.3 MB].

#figure(lesson-image("Lesson 10/Pics/lecture10-p34-constant-quality-comparison.png", alt: "Two clips at CRF 45 and CRF 27 with their resulting file sizes"),
  caption: [
    Two clips at CRF 45 and CRF 27 with their resulting file sizes
  ]
)

=== Coding current image and video compression standards
<coding-current-image-and-video-compression-standards>
JPEG and JPEG 2000 encode still images. H.26x and MPEG standards cover uses such as video calls, disc storage and digital television. H.265 is also called HEVC and H.266 is VVC. Ogg and WebM package coded streams in containers. #link("https://www.itu.int/rec/T-REC-H.266")[ITU-T H.266] · #link("https://xiph.org/ogg/")[Xiph, Ogg] · #link("https://www.webmproject.org/about/")[WebM Project]

#figure(lesson-image("Lesson 10/Pics/lecture10-p35-compression-standards-table.png", alt: "Image and video compression standards, applications and example bit rates"),
  caption: [
    Image and video compression standards, applications and example bit rates
  ]
)

=== JPEG compression footprints
<jpeg-compression-footprints>
Look for discontinuities aligned with the $8 times 8$ grid, quantization patterns in DCT coefficient distributions, and coding parameters stored in the file. A smooth distribution before quantization can acquire regularly spaced occupied bins after discretization. This matters when the current file has been exported in another format and its visible encoding parameters no longer describe earlier processing.

#figure(lesson-image("Lesson 10/Pics/lecture10-p36-jpeg-coefficient-distributions.png", alt: "DCT coefficient distributions illustrating the effect of quantization on occupied values"),
  caption: [
    DCT coefficient distributions illustrating the effect of quantization on occupied values
  ]
)

=== Double (multiple) JPEG compression
<double-multiple-jpeg-compression>
The goal is to detect an earlier JPEG pass and, where possible, infer its parameters. With aligned block grids, an idealized coefficient $c$ becomes a multiple of $Q_1$ after the first quantization and reconstruction. Its quantized bin after the second pass is

$ b_2 = "round" #h(-0.167em) (Q_1 / Q_2 "round" #h(-0.167em) (c / Q_1)) . $

- #strong[$Q_1 = 3\,med Q_2 = 2$.] Some second-pass bins are unreachable in this model. For example, first-pass reconstructed values $0\,3\,6$ give second-pass bins $0\,2\,3$ with half-integer ties rounded upward.
- #strong[$Q_1 = 2\,med Q_2 = 3$.] Reconstructed values 2 and 4 both map to bin 1. Merging bins produces alternating high and low counts. In both comparisons, the single-compression histogram uses the same final step $Q_2$.

Periodic gaps or peaks and coefficient statistics such as leading digits can support a previous-compression hypothesis. For instance, if an already compressed beach photo is combined with an uncompressed portrait and saved as JPEG, the regions can have different compression histories. Equal steps and shifted block grids can obscure the illustrated pattern. Ordinary re-saving can also cause double compression.

#figure(lesson-image("Lesson 10/Pics/lecture10-p37-double-quantization-histograms.png", alt: "Single and double JPEG histograms for steps 3 then 2, and 2 then 3"),
  caption: [
    Single and double JPEG histograms for steps 3 then 2, and 2 then 3
  ]
)

=== Social media statistics
<social-media-statistics>
Upload pipelines can resize and recompress images. The illustrated Facebook, Twitter, and Flickr coefficient distributions differ even at the same final quality factor. Such differences can help infer how an image was processed.

#figure(lesson-image("Lesson 10/Pics/lecture10-p38-social-platform-coefficient-plots.png", alt: "Example Facebook, Twitter, and Flickr coefficient distributions at quality factors 80 and 85"),
  caption: [
    Example Facebook, Twitter, and Flickr coefficient distributions at quality factors 80 and 85
  ]
)

#strong[FusionNET] combines DCT histograms with noise residuals to classify image patches. The confusion matrix shows, for example, that #strong[91.31%] of Facebook patches in the study were labeled Facebook. This is a benchmark result for the tested platform pipelines and data. #link("https://iris.uniroma1.it/retrieve/e3835323-897d-15e8-e053-a505fe0a3de9/Amerini_Social-Network-Identification_2019.pdf")[Amerini et al., FusionNET]

#figure(lesson-image("Lesson 10/Pics/lecture10-p38-fusionnet-confusion-matrix.png", alt: "FusionNET confusion matrix for original and social-platform image patches"),
  caption: [
    FusionNET confusion matrix for original and social-platform image patches
  ]
)

== Digital audio recorders
<digital-audio-recorders>
=== Digital audio
<digital-audio>
Sound is a pressure variation traveling through a medium. The arriving wave moves the microphone diaphragm, just as it moves the eardrum. The microphone converts that motion into a varying voltage.

#figure(lesson-image("Lesson 10/Pics/lecture10-p40-soundwave-and-microphone-output.png", alt: "Acoustic wave and microphone output alongside the corresponding receiver in the human ear"),
  caption: [
    Acoustic wave and microphone output alongside the corresponding receiver in the human ear
  ]
)

=== Digital audio acquisition
<digital-audio-acquisition>
Amplify the microphone voltage and send it to an analogue-to-digital converter (#strong[ADC]). #strong[Sampling] takes readings at discrete times. #strong[Quantization] maps each reading to a discrete amplitude level. Store the resulting sequence of numbers. CD audio uses #strong[44.1 kHz]. G.711 narrowband telephony uses #strong[8 kHz]. #link("https://www.itu.int/rec/t-rec-g.711-198811-i/en")[ITU-T G.711]

#figure(lesson-image("Lesson 10/Pics/lecture10-p41-audio-acquisition-chain.png", alt: "Audio acquisition chain from sound and microphone voltage to sampled and quantized numbers"),
  caption: [
    Audio acquisition chain from sound and microphone voltage to sampled and quantized numbers
  ]
)

=== From soundwave to voltage
<from-soundwave-to-voltage>
In a #strong[condenser microphone], the diaphragm and a fixed backplate form a capacitor. Sound changes the gap and therefore the capacitance. A biased circuit turns the variation into an electrical signal.

#figure(lesson-image("Lesson 10/Pics/lecture10-p42-condenser-microphone-transduction.png", alt: "Condenser microphone cross-section with diaphragm, counter electrode, bias circuit, and output waveform"),
  caption: [
    Condenser microphone cross-section with diaphragm, counter electrode, bias circuit, and output waveform
  ]
)

=== Digital audio reproduction
<digital-audio-reproduction>
A digital-to-analogue converter (#strong[DAC]) and reconstruction filter turn the stored samples into a continuous voltage waveform. An amplifier drives the loudspeaker, which produces pressure variations in the air.

#figure(lesson-image("Lesson 10/Pics/lecture10-p43-digital-to-analogue-reproduction.png", alt: "Digital samples passing through a DAC and reconstruction stage to drive a loudspeaker"),
  caption: [
    Digital samples passing through a DAC and reconstruction stage to drive a loudspeaker
  ]
)

=== Audio playback
<audio-playback>
In a dynamic loudspeaker, current through a voice coil in a magnetic field moves the coil and its cone. The cone's motion produces the outgoing sound wave.

#figure(lesson-image("Lesson 10/Pics/lecture10-p44-loudspeaker-operation.png", alt: "Dynamic loudspeaker cross-section beside a photograph of a speaker cone"),
  caption: [
    Dynamic loudspeaker cross-section beside a photograph of a speaker cone
  ]
)

== Audio forensics
<audio-forensics>
=== Authentication of digital audio
<authentication-of-digital-audio>
#strong[Integrity] asks whether audio was cut, spliced, mixed, filtered, or recompressed. Discontinuities in background noise, room acoustics, or electrical hum can suggest an edit. #strong[Authenticity] asks whether the inferred microphone, room, and recording chain fit the claimed origin. Playback and re-recording can add traces of a second chain.

=== Electrical network frequency (ENF) analysis
<electrical-network-frequency-enf-analysis>
Electrical hum or power electronics can imprint the #strong[electrical network frequency] on a recording. It fluctuates slightly around its nominal #strong[50 or 60 Hz]. Light flicker can carry a related trace in video. Comparing the estimated trajectory with a time-stamped reference can help date a recording, assess continuity, or associate it with a power grid. Devices and rooms on a synchronous grid can share the same fluctuations. #link("https://drum.lib.umd.edu/items/1c5d57eb-866c-4df7-9aed-3b13220709a0")[Garg et al., ENF-based location inference]

+ Use the #strong[short-time Fourier transform (STFT)] on overlapping windows. Retain frequency bands of width $f_B$ around the nominal fundamental $f_0$ and its harmonics $k f_0$.
+ For each window, form $S\(f\)= sum_(k = 1)^L w_k P_(B\,k)\(k f\)$. Here $P_(B\,k)$ is the power spectrum near harmonic $k$, $w_k$ its weight, and $f$ a candidate frequency near $f_0$. Track the peak of $S\(f\)$ through time.
+ Compare the trajectory with a reference, or use features such as its mean, variance, and autoregressive coefficients to classify a grid. #link("https://mast.umd.edu/files/paper_ENF/conf_paper7_WIFS13.pdf")[Hajj-Ahmad et al., ENF grid classification]

#figure(lesson-image("Lesson 10/Pics/lecture10-p47-enf-grid-examples.png", alt: "Two sets of example ENF time traces from six grid locations"),
  caption: [
    Two sets of example ENF time traces from six grid locations
  ]
)

=== Sound propagation
<sound-propagation>
Sound travels through air at about #strong[343 m/s at 20 °C]. Travel time depends on path length and the speed in the medium. Reflections change the path. Spreading and absorption reduce amplitude. The attenuation plot shows that air absorption also varies with frequency and humidity.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p48-wave-propagation-and-speed-table.png", alt: "Pressure propagation around a speaker and sound speeds in gases, liquids, and solids", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p48-air-absorption-by-frequency-and-humidity.png", alt: "Air absorption in dB per 30 m as a function of frequency and relative humidity", max-height: 66mm),
)

=== Reverberation and event localization
<reverberation-and-event-localization>
A microphone receives the direct sound and delayed, attenuated reflections. In the schematic, the direct path arrives at #strong[0.3 s], the floor reflection at #strong[1 s], and the longer reflected path at #strong[2.9 s]. The reflected paths arrive #strong[0.7 s] and #strong[2.6 s] after the direct sound.

#figure(lesson-image("Lesson 10/Pics/lecture10-p49-direct-and-reflected-sound-paths.png", alt: "Direct and reflected sound paths with their arrivals on a common time axis"),
  caption: [
    Direct and reflected sound paths with their arrivals on a common time axis
  ]
)

The #strong[room impulse response] $h\(t\)$ describes how the surroundings transform a short pulse. For source signal $x\(t\)$ the received signal can be modeled as $y\(t\)=\(x * h\)\(t\)$. The church example has a longer reverberant tail than the Troller's Gill example. Arrival delays and decay can provide clues about the space and the source--microphone geometry.

#figure(lesson-image("Lesson 10/Pics/lecture10-p49-church-and-outdoor-impulse-responses.png", alt: "Church and outdoor locations alongside their measured impulse responses"),
  caption: [
    Church and outdoor locations alongside their measured impulse responses
  ]
)

=== Microphone's structure
<microphones-structure>
Microphones differ in transducer type (#strong[dynamic], #strong[condenser], #strong[electret condenser]), sensitivity, frequency response, and directionality. A #strong[polar pattern] shows sensitivity versus arrival angle. An omnidirectional microphone responds similarly at all angles in the plotted plane. Directional patterns favor some angles.

#image-row(
  lesson-image("Lesson 10/Pics/lecture10-p50-microphone-transducer-structures.png", alt: "Dynamic, condenser, and electret microphone transducer schematics", max-height: 66mm),
  lesson-image("Lesson 10/Pics/lecture10-p50-microphone-polar-patterns.png", alt: "Omnidirectional and directional microphone polar patterns", max-height: 66mm),
)

The iPhone, iPhone 3G, and iPhone 3GS curves show differences in the frequency response of the recording chains. The room, sound source, and processing can also affect the observed spectrum.

#figure(lesson-image("Lesson 10/Pics/lecture10-p50-iphone-microphone-frequency-responses.png", alt: "Measured response curves for three iPhone recording chains"),
  caption: [
    Measured response curves for three iPhone recording chains
  ]
)

=== Feature extraction
<feature-extraction>
Train a microphone classifier on labeled recordings. Extract the same features from the questioned recording and compare them with the trained models.

- #strong[LPCC] are linear prediction cepstral coefficients.
- #strong[PLP] uses perceptual linear prediction. The corresponding predictive coefficients are labelled #strong[PLCPP].
- #strong[MFCC] are mel-frequency cepstral coefficients.

#figure(lesson-image("Lesson 10/Pics/lecture10-p51-microphone-recognition-workflow.png", alt: "Microphone identification workflow using the same features for training and testing"),
  caption: [
    Microphone identification workflow using the same features for training and testing
  ]
)

The histograms show that individual feature distributions can overlap between microphones. A classification result depends on the feature set, training data, and recording conditions.

#figure(lesson-image("Lesson 10/Pics/lecture10-p51-microphone-feature-distributions.png", alt: "Example third-coefficient distributions for twelve microphones"),
  caption: [
    Example third-coefficient distributions for twelve microphones
  ]
)

#pagebreak(weak: true)
= Multimedia analysis: enhancement and forensic reporting
<multimedia-analysis-enhancement-and-forensic-reporting>
== Quality enhancement
<quality-enhancement>
=== Image/video enhancement
<imagevideo-enhancement>
#figure(lesson-image("Lesson 11/Pics/page-003-figure-01.png", alt: "Image enhancement example"),
  caption: [
    Image enhancement example
  ]
)

=== Enhancing images and video
<enhancing-images-and-video>
Surveillance footage recorded at night can be too dark or noisy to examine easily. Image processing may make existing details easier to see. Analysts can use editing software or write their own code.

Examples include #link("https://www.adobe.com/products/photoshop.html")[Adobe Photoshop], #link("https://www.adobe.com/products/lightroom.html")[Adobe Lightroom], #link("https://www.captureone.com/")[Capture One], #link("https://www.paintshoppro.com/")[Corel PaintShop Pro] and #link("https://affinity.serif.com/en-us/photo/")[Affinity Photo]. Lightroom and Capture One are commonly used to manage and process RAW photographs.

Free and open-source options include:

- #strong[#link("https://www.gimp.org/")[GIMP]] (GNU Image Manipulation Program).
- #strong[#link("https://www.darktable.org/")[Darktable]] and #strong[#link("https://rawtherapee.com/")[RawTherapee]], designed for RAW file processing.

=== Data enhancement: images and video
<data-enhancement-images-and-video>
Common operations in multimedia forensics include:

- #strong[Sharpening:] makes edges clearer and more distinct.
- #strong[Video stabilization:] reduces unwanted movement in video.
- #strong[Distortion correction.]
- #strong[Perspective distortion correction.]
- #strong[Deblurring.]
- #strong[Noise reduction.]
- #strong[Masking:] hides faces or other regions to protect a witness, victim, or law enforcement officer.
- #strong[Contrast enhancement, blur reduction, and color equalization.]
- #strong[Image magnification:] increases displayed image size; recovering additional detail requires more than resizing alone.

#figure(lesson-image("Lesson 11/Pics/page-005-figure-01.png", alt: "Enhanced vehicle detail"),
  caption: [
    Enhanced vehicle detail
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-005-figure-02.png", alt: "Enhanced vehicle license plate"),
  caption: [
    Enhanced vehicle license plate
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-005-figure-03.png", alt: "Surveillance video enhancement examples"),
  caption: [
    Surveillance video enhancement examples
  ]
)

Operations associated with older video systems:

- #strong[Deinterlacing:] interlaced scanning records alternating fields. Deinterlacing reconstructs progressive frames from those fields.
- #strong[Demultiplexing:] separates combined camera signals so that an individual camera stream can be isolated. Multiplexing combines signals; demultiplexing separates them.

=== Contrast enhancement
<contrast-enhancement>
For a very dark image, adjust pixel intensities to make details easier to see. Pixel values are transformed using a power law:

$ I^g\(x\,y\)= #scale(x: 120%, y: 120%)[\(] I\(x\,y\)#scale(x: 120%, y: 120%)[\)]^g . $

The resulting intensity is rescaled using parameters $m$ and $M$:

$ I'\(x\,y\)= frac(I^g\(x\,y\)- m, M - m)\,#h(2em) M eq.not m . $

Given $g$, $m$, and $M$, these transformations convert one image into another. Here $I^g$ denotes the gamma-transformed image.

#figure(lesson-image("Lesson 11/Pics/page-006-figure-01.png", alt: "Image before and after contrast enhancement"),
  caption: [
    Image before and after contrast enhancement
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-006-figure-02.png", alt: "Photograph before and after contrast enhancement"),
  caption: [
    Photograph before and after contrast enhancement
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-006-figure-03.png", alt: "Intensity histograms before and after enhancement"),
  caption: [
    Intensity histograms before and after enhancement
  ]
)

=== Contrast enhancement: histogram equalization
<contrast-enhancement-histogram-equalization>
Histogram equalization can be applied to each channel:

```python
import cv2
import numpy as np

# OpenCV uses BGR channel order by default.
b_image, g_image, r_image = cv2.split(image_src)
b_image_eq = cv2.equalizeHist(b_image)
g_image_eq = cv2.equalizeHist(g_image)
r_image_eq = cv2.equalizeHist(r_image)
image_eq = cv2.merge((b_image_eq, g_image_eq, r_image_eq))
```

An explicit histogram and cumulative distribution implementation:

```python
# image_matrix: grayscale uint8 image; 256 intensity bins.
bins = 256
image_flattened = image_matrix.flatten()
image_hist = np.zeros(bins, dtype=np.int64)
# cv2.calcHist can also compute the histogram.
for pix in image_flattened:
    image_hist[pix] += 1

cum_sum = np.cumsum(image_hist)
nonzero_cdf = cum_sum[image_hist > 0]
cdf_min = nonzero_cdf[0]
denominator = cum_sum[-1] - cdf_min
if denominator > 0:
    uniform_norm = np.clip(
        (cum_sum - cdf_min) * 255.0 / denominator, 0, 255
    ).astype(np.uint8)
    image_eq = uniform_norm[image_matrix]
else:
    image_eq = image_matrix.copy()
```

#note-box([Histogram equalization])[
The loop iterates over pixels, applies the lookup table and handles a constant image. Normalizing with the first occupied cumulative bin handles empty leading bins.
]

CLAHE (contrast-limited adaptive histogram equalization) is another option. Full invertibility is not guaranteed. Independent channel equalization can also change color balance.

=== Sharpening
<sharpening>
Sharpening applies a spatial filter to an image. The example combines the original image with a high-pass component:

```python
kernel = np.array([[0, -1, 0], [-1, 5, -1], [0, -1, 0]])
image_sharp = cv2.filter2D(src=image, ddepth=-1, kernel=kernel)
```

$ K = mat(delim: "[", 0, - 1, 0; - 1, 5, - 1; 0, - 1, 0) . $

The kernel sums to 1; it is a sharpening filter with a high-pass contribution, rather than a pure high-pass filter.

#figure(lesson-image("Lesson 11/Pics/page-008-figure-01.png", alt: "Image before and after sharpening"),
  caption: [
    Image before and after sharpening
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-008-figure-02.png", alt: "Sharpening kernel"),
  caption: [
    Sharpening kernel
  ]
)

=== Magnification
<magnification>
Image processing can increase image size and apparent clarity. With video, multiple frames can be used, and subtle motion can be magnified.

#figure(lesson-image("Lesson 11/Pics/page-009-figure-01.png", alt: "Image magnification example"),
  caption: [
    Image magnification example
  ]
)

#align(center, lesson-image("Lesson 11/Pics/page-009-figure-02.png", alt: "Magnification of a video detail", max-height: 66mm))

=== Magnification: code examples

For Eulerian video magnification, install PyEVM:

```bash
pip install PyEVM
```

For a single image, Wand provides `magnify()`:

```python
from wand.image import Image

with Image(filename="input.png") as image:
    image.magnify()
    image.save(filename="magnified.png")
```

Alternatively, resize with OpenCV:

```python
scale_up = cv2.resize(
    source, None, fx=scaleX, fy=scaleY,
    interpolation=cv2.INTER_LINEAR,
)
```

`Image.magnify()` is called on an image instance.

=== Blurring compensation
<blurring-compensation>
Visual comparisons illustrate blur reduction and deblurring.

#figure(lesson-image("Lesson 11/Pics/page-011-figure-01.png", alt: "Blurred and restored sphere"),
  caption: [
    Blurred and restored sphere
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-011-figure-02.png", alt: "Blurred and restored vehicle detail"),
  caption: [
    Blurred and restored vehicle detail
  ]
)

=== Perspective correction
<perspective-correction>
A perspective transform maps four source points to four destination points:

```python
matrix = cv2.getPerspectiveTransform(pts1, pts2)
result = cv2.warpPerspective(frame, matrix, (500, 600))
```

The output size is 500 pixels wide by 600 pixels high.

#figure(lesson-image("Lesson 11/Pics/page-012-figure-01.png", alt: "Perspective correction of a license plate"),
  caption: [
    Perspective correction of a license plate
  ]
)

=== Noise reduction
<noise-reduction>
Two families of techniques:

- #strong[Classical methods:] adaptive filtering.
- #strong[Neural network methods:] learned denoising strategies.

#figure(lesson-image("Lesson 11/Pics/page-013-figure-01.png", alt: "Noise reduction in a building photograph"),
  caption: [
    Noise reduction in a building photograph
  ]
)

#align(center, lesson-image("Lesson 11/Pics/page-013-figure-02.png", alt: "Noise reduction in a video frame", max-height: 66mm))

=== Lens distortion correction

Lens geometry and optical imperfections can bend straight lines or stretch parts of an image. Correcting that distortion may help with measurements or visual comparison.

#note-box([Lens distortion])[
Strong lens distortion can occur with fisheye-like geometry.
]

#figure(lesson-image("Lesson 11/Pics/page-014-figure-01.png", alt: "Fisheye lens distortion"),
  caption: [
    Fisheye lens distortion
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-014-figure-02.png", alt: "Lens distortion correction"),
  caption: [
    Lens distortion correction
  ]
)

=== Frame integration
<frame-integration>
Combining frames can improve visibility.

#figure(lesson-image("Lesson 11/Pics/page-015-figure-01.png", alt: "Visibility improvement through frame integration"),
  caption: [
    Visibility improvement through frame integration
  ]
)

== Audio forensics
<audio-forensics-1>
=== Audio enhancement
<audio-enhancement>
Audio processing can make speech and other sounds easier to hear. Denoising reduces unwanted sound, though it cannot restore information that was never recorded.

Noise or interference to remove or isolate includes:

- #strong[Background noise:] persistent low-level environmental sound, such as air conditioning and fans.
- #strong[Impulse noise:] clicks and crackles from electrical interference or microphone handling.
- #strong[Electrical noise:] hum and buzzing from electrical devices, recorders, and microphones.
- #strong[Reverberation:] sound reflections caused by rooms and other surroundings.

=== Forensic audio enhancement and analysis
<forensic-audio-enhancement-and-analysis>
Audio forensic work may involve:

- Noise reduction.
- Speaker identification.
- Speech identification.
- Environment estimation and localization.
- Event reconstruction.
- Authentication.

#strong[Example: Watergate investigation.] An 18½-minute gap occurred in a recording of President Richard Nixon discussing the Watergate break-in with his chief of staff. Analysis determined which recorder made the erasures and how many separate erasures occurred. The recorded AC hum also provided information about the acquisition location.

=== Audio enhancement: listening and processing
<audio-enhancement-listening-and-processing>
Analysts often clean and amplify a recording before listening closely. They must account for #strong[pareidolia]: ambiguous sounds can seem like recognizable words or patterns.

Automatic detection can support monitoring and surveillance, for example by counting vehicles.

Tasks include:

- #strong[Critical listening.]
- #strong[Equalization:] select or adjust frequency ranges.
- #strong[Dynamics processing:] expand or soften signal components.
- #strong[Reverberation and dereverberation processing.]
- #strong[Removal or reduction of unwanted sounds:] air conditioning and electrical equipment are examples. Intermittent sounds, such as barking dogs, can be more troublesome; spectrogram analysis helps locate their time-frequency regions.
- #strong[Electronic measurements and visualization.]

#figure(lesson-image("Lesson 11/Pics/page-019-figure-01.png", alt: "Audio analysis workstation"),
  caption: [
    Audio analysis workstation
  ]
)

=== Example: frequency selection
<example-frequency-selection>
Given an audio sample, attempt to isolate drums and bass using frequency selection.

Install the required packages:

```bash
pip install ipywebrtc
pip install sounddevice
pip install librosa
```

Example: a tenth-order Butterworth low-pass filter with a 1000 Hz cutoff, represented as second-order sections:

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy import signal as sig

# Fs: sampling frequency in Hz; x: audio samples.
sos = sig.butter(
    10, 1000, fs=Fs, btype="lowpass", analog=False, output="sos"
)
w, H = sig.sosfreqz(sos, fs=Fs)
plt.plot(w, 20 * np.log10(np.maximum(1e-10, np.abs(H))))
y = sig.sosfilt(sos, x) * 2.0
```

The filter order is `10`. The code produces the low-pass output. Frequency selection alone does not fully isolate the instruments.

#figure(lesson-image("Lesson 11/Pics/page-020-figure-01.png", alt: "Original and filtered audio waveforms"),
  caption: [
    Original and filtered audio waveforms
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-020-figure-02.png", alt: "Low-pass filter frequency response"),
  caption: [
    Low-pass filter frequency response
  ]
)

=== Example: vocal separation
<example-vocal-separation>
Separate voice from music using a time-frequency representation, nearest-neighbor filtering, and soft masks:

```python
import librosa

S_full, phase = librosa.magphase(librosa.stft(x))
S_filter = librosa.decompose.nn_filter(
    S_full,
    aggregate=np.median,
    metric="cosine",
    width=int(librosa.time_to_frames(2, sr=Fs)),
)
S_filter = np.minimum(S_full, S_filter)

margin_i, margin_v = 2, 10
power = 2
mask_i = librosa.util.softmask(
    S_filter, margin_i * (S_full - S_filter), power=power
)
mask_v = librosa.util.softmask(
    S_full - S_filter, margin_v * S_filter, power=power
)
S_foreground = mask_v * S_full
S_background = mask_i * S_full
```

`S_foreground` and `S_background` are magnitude spectrograms. Playback requires inverse transformation with phase information.

#figure(lesson-image("Lesson 11/Pics/page-021-figure-01.png", alt: "Foreground magnitude spectrogram"),
  caption: [
    Foreground magnitude spectrogram
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-021-figure-02.png", alt: "Background magnitude spectrogram"),
  caption: [
    Background magnitude spectrogram
  ]
)

=== Speech comparison
<speech-comparison>
- Compare a known voice sample with an unknown sample.
- Assess the likelihood that the speakers are the same or different.
- Speech analysis also supports message transcription.
- Enhancement can make whispered and distant voices more audible.

#figure(lesson-image("Lesson 11/Pics/page-022-figure-01.png", alt: "Speech waveforms and spectrograms"),
  caption: [
    Speech waveforms and spectrograms
  ]
)

=== Examples and further references
<examples-and-further-references>
Before-and-after audio enhancement examples:

#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Recording setup], [Problems addressed],),
    table.hline(),
    [Handheld microphone in a pocket], [Air-conditioning noise and wall reflections],
    [Wireless microphone connected to a squad-car video recorder], [Traffic noise and poor quality],
    [911 call], [Handling noise],
    [Miniature video camera], [Distortion reduction],
  )]
  , kind: table
  )

Further reading: #link("https://www.montana.edu/rmaher/publications/maher_forensics_chapter_2010.pdf")[Audio forensics overview].

== Example: analyzing an image
<example-analyzing-an-image>
=== Example: original frame
<example-original-frame>
#strong[Task:] enhance the visibility of the face of the person in this frame.

#figure(lesson-image("Lesson 11/Pics/page-025-figure-01.png", alt: "Original dark video frame"),
  caption: [
    Original dark video frame
  ]
)

=== Example: hypotheses and proposed solution
<example-hypotheses-and-proposed-solution>
Hypotheses:

- The image was captured at night or in the evening, suggested by low contrast and limited dynamic range.
- Noise is present.
- Blur affects the image.
- The subject occupies a small number of pixels.

Possible processing sequence:

+ Denoise using OpenCV's `fastNlMeansDenoisingColored`.
+ Apply gamma correction.
+ Apply a sharpening filter to improve edge visibility.
+ Select the face region.
+ Enlarge the selected region by a factor of three.

Sharpening improves edge contrast; it is not a general inverse solution to blur.

#image-row(
  figure(lesson-image("Lesson 11/Pics/page-026-figure-01.png", alt: "Dark video frame"),
    caption: [
      Dark video frame
    ]
  ),
  figure(lesson-image("Lesson 11/Pics/page-026-figure-02.png", alt: "Enlarged face detail"),
    caption: [
      Enlarged face detail
    ]
  ),
)

#image-row(
  [
    === Denoising
    <denoising>
    #figure(lesson-image("Lesson 11/Pics/page-027-figure-01.png", alt: "Denoised frame"),
      caption: [
        Denoised frame
      ]
    )
  ],
  [
    === Gamma correction
    <gamma-correction>
    #figure(lesson-image("Lesson 11/Pics/page-028-figure-01.png", alt: "Gamma-corrected frame"),
      caption: [
        Gamma-corrected frame
      ]
    )
  ],
)

#image-row(
  [
    === Sharpening
    <sharpening-1>
    #figure(lesson-image("Lesson 11/Pics/page-029-figure-01.png", alt: "Sharpened frame"),
      caption: [
        Sharpened frame
      ]
    )
  ],
  [
    === Detail
    <detail>
    #figure(lesson-image("Lesson 11/Pics/page-030-figure-01.png", alt: "Selected face detail"),
      caption: [
        Selected face detail
      ]
    )
  ],
)

=== Enlargement
<enlargement>
The selected detail is enlarged by a factor of three.

#figure(lesson-image("Lesson 11/Pics/page-031-figure-01.png", alt: "Enlarged face detail"),
  caption: [
    Enlarged face detail
  ]
)

=== Image enhancement code
<image-enhancement-code>
This code runs the processing steps. It normalizes pixel values as floating-point numbers and avoids division by zero:

```python
import cv2
import numpy as np

# I: input BGR uint8 image.
Idenoised = cv2.fastNlMeansDenoisingColored(I, None, 4, 4, 3, 7)

image_float = Idenoised.astype(np.float32)
minimum = image_float.min()
maximum = image_float.max()
if maximum > minimum:
    image_eq = (image_float - minimum) / (maximum - minimum) * 255.0
    image_eq = image_eq.astype(np.uint8)
else:
    image_eq = Idenoised.copy()

# Gamma correction via a lookup table.
# Apply gamma as the exponent.
gamma = 1.1
table = np.array([
    ((i / 255.0) ** gamma) * 255 for i in range(256)
]).astype(np.uint8)
image_eq = cv2.LUT(image_eq, table)

kernel = np.array([[0, -1, 0], [-1, 5, -1], [0, -1, 0]])
image_sharp = cv2.filter2D(src=image_eq, ddepth=-1, kernel=kernel)

# NumPy uses [row, column, channel].
image_detail = image_sharp[350:420, 290:360, :]
width = image_detail.shape[1] * 3
height = image_detail.shape[0] * 3
dim = (width, height)
Ifinal = cv2.resize(image_detail, dim, interpolation=cv2.INTER_LANCZOS4)
```

#note-box([Parameter interpretation])[
The code rescales the observed minimum and maximum to 0--255, then uses exponent 1.1. For normalized intensities between 0 and 1, that exponent darkens them. The preceding contrast stretch can still brighten the overall result. The crop is 70 × 70 pixels and the output is 210 × 210 pixels.
]

== How to write a report
<how-to-write-a-report>
=== Report structure
<report-structure>
A forensic report usually contains:

+ #strong[Executive summary:] objective and summary of conclusions.
+ #strong[Description of the evidence analyzed:] received material, software and tools used, and delivered material. Include a list of appendices and a statement concerning ISO/IEC 27037 handling and reproducibility.
+ #strong[Evidence extraction:] explain how the analyzed evidence was obtained.
+ #strong[Analysis.]
+ #strong[Conclusions.]
+ #strong[Your CV.]

=== Executive summary: objective, activities, and conclusions
<executive-summary-objective-activities-and-conclusions>
#strong[Which questions does the report address?]

- State clearly the purpose of the analysis.
- Prefer a hypothesis-testing style.
- Define two or three concise questions so that the conclusions are clear.

#strong[What did you do?]

- Describe the activities performed.
- Use a short, clear list.

#strong[What can you conclude about the evidence?]

- Answer the questions posed at the beginning.
- Be concise while remaining clear and sufficiently detailed.

=== Example: executive summary
<example-executive-summary>
#strong[Objective.] The analysis examines whether image processing can:

- Reduce noise and blur to improve image quality.
- Improve the visibility of the face of the person depicted in the frame.

#strong[Summary of activities.] The analysis included:

- Denoising and image quality enhancement.
- Face-region extraction.
- Face magnification.

#strong[Conclusions.] Report the improvements observed in image quality and the limits of interpretation.

#note-box([Interpretation])[
Enhancement alone does not establish identity or validate demographic inferences. Support conclusions with the evidence and method used.
]

#figure(lesson-image("Lesson 11/Pics/page-036-figure-01.png", alt: "Frame discussed in executive summary"),
  caption: [
    Frame discussed in executive summary
  ]
)

=== Description of evidence and materials
<description-of-evidence-and-materials>
#strong[What did you receive? --- Received material]

- Names, characteristics, and details of original files analyzed or processed: extension, format, frame rate, and other relevant properties.
- Names of supplied software, such as players required for proprietary video formats.
- Hash values for verification.

#strong[What did you use? --- Adopted software and tools]

- Name every tool used in the analysis.
- Prefer open-source solutions where suitable.
- Identify the operating system and hardware, including the computers used.

#strong[What do you deliver? --- Produced material]

- Document the contents of delivered folders containing videos, tools, the report, and other outputs.
- Include a file containing hash values for delivered files.
- Include a copy of the report.

=== Example: received material, tools, and deliverables
<example-received-material-tools-and-deliverables>
#strong[Received material]

```text
File: image_to_be_analyzed.png
Format: PNG
Resolution: 1024 × 768
MD5: [insert digest]
SHA-1: [insert digest]
```

#strong[Software and tools used in the example]

- MacBook Pro laptop, 13-inch, 2020, running macOS Monterey 12.5.1 (21G83).
- macOS `md5` and `shasum` tools to calculate MD5 and SHA-1 values.
- #link("https://www.python.org/downloads/release/python-381/")[Python 3.8.1].
- #link("https://opencv.org/opencv-4-4-0/")[`opencv-python` 4.4.0].
- #link("https://matplotlib.org/")[`matplotlib`].
- #link("https://docs.python.org/3/library/shutil.html")[`shutil`], part of Python's standard library.
- #link("https://numpy.org/")[`numpy`].
- #link("https://pypi.org/project/mpldatacursor/")[`mpldatacursor`].
- `testo.py`, a script created to analyze the image.

#strong[Delivered material]

Describe each folder and subfolder and its contents:

- `/softwares`: …
- `/original_image`
- `/created image`
- SHA hash files and MD5 hash files.

=== Example: appendices and reproducibility
<example-appendices-and-reproducibility>
#strong[Appendices.] State the report's page count, describe the associated digital archive and list the appendices.

#strong[Reproducibility.] Explain which ISO/IEC 27037 procedures were followed and how another analyst could repeat the work with the supplied software.

Substantiate handling and reproducibility claims with the actual procedures, software and parameters.

=== How was the evidence extracted?
<how-was-the-evidence-extracted>
#strong[Acquisition process]

- Explain how the material was extracted, for example by selecting frames from a video sequence.
- If particular regions or time instants were selected, explain why: for example, “the subject of interest entered the camera's field of view at …”.
- Explain why specific tools and configurations were used.

#figure(lesson-image("Lesson 11/Pics/page-040-figure-01.png", alt: "Digital evidence media"),
  caption: [
    Digital evidence media
  ]
)

=== Analysis
<analysis>
- Describe what was done.
- Report all parameter values and analysis details.
- Include intermediate results.
- Be detailed, clear, and straightforward.

=== Example: denoising analysis
<example-denoising-analysis>
Denoising was performed using:

```python
Idenoised = cv2.fastNlMeansDenoisingColored(I, None, 4, 4, 3, 7)
```

Explain why the parameters were chosen and describe how the result changed.

#figure(lesson-image("Lesson 11/Pics/page-042-figure-01.png", alt: "Denoised image"),
  caption: [
    Denoised image
  ]
)

=== Example: gamma correction analysis
<example-gamma-correction-analysis>
In this example, gamma correction uses:

$ m = 0.1\,#h(2em) M = 0.5\,#h(2em) g = 1.1 . $

Document the operations and reasons for selecting each parameter. These fixed limits differ from the observed-minimum and maximum normalization used in the earlier code.

#figure(lesson-image("Lesson 11/Pics/page-043-figure-01.png", alt: "Gamma-corrected image"),
  caption: [
    Gamma-corrected image
  ]
)

=== Example: sharpening, detail selection, and enlargement
<example-sharpening-detail-selection-and-enlargement>
After sharpening, the analysis selects a #strong[70 × 70 pixel] detail at coordinates #strong[\(350, 290)]\; the first coordinate is vertical. In NumPy notation:

```python
image_detail = image_sharp[350:420, 290:360, :]
```

Explain why the detail was selected. Magnify it by a factor of three.

#figure(lesson-image("Lesson 11/Pics/page-044-figure-01.png", alt: "Sharpened image"),
  caption: [
    Sharpened image
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-044-figure-02.png", alt: "Selected face detail"),
  caption: [
    Selected face detail
  ]
)

#figure(lesson-image("Lesson 11/Pics/page-044-figure-03.png", alt: "Enlarged face detail"),
  caption: [
    Enlarged face detail
  ]
)

=== Conclusions
<conclusions>
State clearly and definitively what was anticipated in the executive summary. Include a signature and date.

Example conclusion wording:

- “We have identified the subject as …”
- “It is possible to state that …”

Padova, 29/05/2023 \ Name and surname

Support each conclusion with the analysis.

#figure(lesson-image("Lesson 11/Pics/page-045-figure-01.png", alt: "Processed face detail"),
  caption: [
    Processed face detail
  ]
)

=== Avoiding mistakes
<avoiding-mistakes>
#strong[Avoid personal opinions.] Objectivity is central to forensic analysis. Stick to facts, including in the writing style; avoid phrases such as “I believe” or “In my opinion”.

#strong[Support every claim.] Describe methods clearly, explain how the evidence supports the conclusions, and use data, charts or images as supporting material.

#strong[Keep the report consistent.] Inconsistent units, date formats or terminology can raise doubts.

#strong[Check the data:]

- Obtain expert review.
- Double-check data.
- Track changes and versions.
- Pay attention to legally relevant details.
- Cross-reference data.
- Check calculations.
- Verify sources.
- Review dates and times.

=== Legal issues
<legal-issues>
#strong[Validity and authentication] depend on:

- Maintain a clear chain of custody.
- Have the work performed by a qualified expert.
- Use scientifically valid methods.
- Establish that the evidence has not been tampered with.

Example chain-of-custody table:

#figure(
  align(center)[#table(
    columns: 4,
    align: (auto,auto,auto,auto,),
    table.header([What], [Who], [When], [Where],),
    table.hline(),
    [Collection], [Officer John Brown], [2023-06-15, 10:30 AM], [Crime scene],
    [Storage], [Evidence clerk], [2023-06-15, 2:00 PM], [Locker \#42],
    [Analysis], [Lab tech Sarah Lee], [2023-06-16, 9:00 AM], [Forensic lab],
  )]
  , kind: table
  )

#strong[Privacy issues.] Reports often contain sensitive information. To balance disclosure with privacy:

- Use initials or case numbers.
- Remove personal information unrelated to the case.
- Follow applicable data-protection laws for digital evidence.

#pagebreak(weak: true)
= Multimedia integrity
<multimedia-integrity>
== Digital editing of pictures: pictures and information
<digital-editing-of-pictures-pictures-and-information>
Editing can change what a photograph communicates by moving objects, combining scenes or changing how a person appears. Examples include repositioned pyramids on a magazine cover, different treatments of a portrait, a composite news photograph and disputed football frames.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p02-pyramids-and-magazine-cover.png", alt: "National Geographic cover and pyramid scene", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p02-magazine-cover-comparison.png", alt: "Two magazine covers using the same portrait", max-height: 66mm),
)

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p02-news-photo-composite.png", alt: "News photograph with circled details revealing a composite", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p02-football-offside-frames.png", alt: "Football frames with different offside lines", max-height: 66mm),
)

== Image manipulation in science
<image-manipulation-in-science>
In science, edited figures can misrepresent observations and undermine independent verification. Compare repeated or altered structures in gels, astronomical images, and radiographs.

#figure(lesson-image("Lesson 12/Pics/lecture12-p03-scientific-image-comparisons.png", alt: "Scientific image comparisons, including gel bands flagged with arrows"),
  caption: [
    Scientific image comparisons, including gel bands flagged with arrows
  ]
)

== Fake images from computer graphics
<fake-images-from-computer-graphics>
Computer graphics can produce photorealistic images. A single image can contain both a photographed face and a rendered body, as in the fashion examples. Visual plausibility alone is weak evidence of origin.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p04-computer-graphics-versus-photos.png", alt: "Labeled comparison of renderings and photographs", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p04-photographed-faces-on-rendered-bodies.png", alt: "Fashion images combining photographed faces with rendered bodies", max-height: 66mm),
)

== Image forgery
<image-forgery>
#strong[Manipulation] changes image contents while concealing the change. #strong[Splicing] combines material from different images. #strong[Copy-move] reuses material within the same image. Either can add or conceal objects.

#figure(lesson-image("Lesson 12/Pics/lecture12-p05-aircraft-and-missile-forgeries.png", alt: "Aircraft image and annotated missile-launch forgery"),
  caption: [
    Aircraft image and annotated missile-launch forgery
  ]
)

=== Basic principle: homogeneity
<basic-principle-homogeneity>
Regions acquired and processed together should have compatible forensic traces. Compare local measurements across the image. A pasted butterfly may carry traces of its source image even where it blends visually into the host.

#figure(lesson-image("Lesson 12/Pics/lecture12-p06-butterfly-splice-and-local-footprints.png", alt: "Butterfly splice with a region grid and mismatched PRNU, CFA, and double-JPEG traces"),
  caption: [
    Butterfly splice with a region grid and mismatched PRNU, CFA, and double-JPEG traces
  ]
)

=== Checking consistency of forensic traces
<checking-consistency-of-forensic-traces>
- #strong[Acquisition:] Photo-response non-uniformity (PRNU) can indicate a sensor, while the color filter array (CFA) and demosaicing leave interpolation patterns.
- #strong[Processing:] Resizing, smoothing, and other edits can change interpolation or local correlation. JPEG coding parameters and signs of recompression can reveal different histories across regions.
- #strong[Scene and sources:] Illumination, geometry, and motion should agree with the scene. A close match to part of another image can identify material worth tracing.

A mismatch raises suspicion. Compare several traces because local image content and ordinary processing also affect measurements.

=== Detecting duplicated regions
<detecting-duplicated-regions>
Scan overlapping windows or match local features such as SIFT descriptors. An unusually close match between spatially separated regions can flag a copy-move. In the example, copied foliage covers a truck. Matching establishes correspondence. The direction of copying requires other evidence.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p08-copy-move-before-and-after.png", alt: "Scene before and after foliage was copied over the truck", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p08-copy-move-matched-regions.png", alt: "Copy-move analysis highlights matching foliage in red and blue", max-height: 66mm),
)

=== Example using Forensically
<example-using-forensically>
The questioned JPEG shows a flying saucer over a mountain valley. The demonstration combines several checks.

+ #strong[Clone detection.] Increasing the minimum similarity threshold removes weaker matches. Several cloud matches persist, supporting the inference that clouds were copied.
+ #strong[Error level analysis (ELA).] Recompress the image as JPEG and map the differences from the input. In the demonstration, quality near 90 made certain regions stand out. Lower quality produced more widespread distortion. Compare similar textures and edges because the residual also depends on image content.
+ #strong[Noise and gradients.] Noise differs noticeably across some regions. The luminance gradients show little separation in this example.
+ #strong[Metadata and thumbnail.] Camera metadata and GPS are consistency checks. The location fits the Alpine scene. The embedded thumbnail shows an earlier scene with a paraglider, supporting the reconstruction that the scene was rearranged, clouds concealed parts of it, and the saucer was inserted. Software can preserve, rewrite, or strip metadata and thumbnails.

A local AI edit may leave a regional discrepancy. Regenerating the whole image may leave a global generator signature, which gives limited information about how much of the original scene survives.

#figure(lesson-image("Lesson 12/Pics/lecture12-p09-forensically-demo-image.png", alt: "Questioned flying-saucer JPEG in the Forensically interface"),
  caption: [
    Questioned flying-saucer JPEG in the Forensically interface
  ]
)

=== Consistency from physics and real environments
<consistency-from-physics-and-real-environments>
Check whether illumination, shadows, perspective, reflections, and video motion obey a common scene model. In the camp image, the annotated shadow directions illustrate how one object can conflict with the others.

#figure(lesson-image("Lesson 12/Pics/lecture12-p10-camp-shadow-directions.png", alt: "Cast-shadow directions in the camp scene"),
  caption: [
    Cast-shadow directions in the camp scene
  ]
)

=== Shadows and perspective
<shadows-and-perspective>
With one dominant light, draw a line through each object point and its corresponding cast-shadow point. Under perspective projection, these lines should meet near the projected light position, or the light-direction vanishing point for a distant source. Use several reliable correspondences and allow for picking error.

In the original snow scene the shadow lines cluster near the Sun. In the synthetic example they disagree with each other and with the visible Sun.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p12-cast-shadow-projection.png", alt: "Projection of an object and cast shadow from a common light source", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p12-snow-scene-shadow-comparison.png", alt: "Shadow lines in the original and synthetic snow scenes", max-height: 66mm),
)

=== Incident light
<incident-light>
Shading can estimate the direction of incident light under assumptions about surface geometry and illumination. In the composite, one person appears lit from the side while the other two are lit mainly from above.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p13-illumination-estimates-for-golf-balls.png", alt: "Illumination directions estimated from shading on golf balls", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p13-inconsistent-illumination-in-composite.png", alt: "Composite with source-light direction estimates for three people", max-height: 66mm),
)

=== Reflections
<reflections>
For a planar mirror, the lines joining each object point to its reflected counterpart are parallel in 3D and normal to the mirror. In a perspective image, the projected lines should share one vanishing point or pass through a common tolerance region. In the synthetic dressing-table image, the shoulder and brush correspondences are incompatible.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p14-mirror-convergence-and-tolerance.png", alt: "Two views of valid mirror geometry, with exact rays and relaxed constraints", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p14-projection-of-planar-reflections.png", alt: "Perspective projection of points and reflections across a planar mirror", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p14-inconsistent-mirror-reflection.png", alt: "Synthetic dressing-table reflection with incompatible rays", max-height: 66mm),
)

=== Example
<example-4>
The same correspondence test applies to a planar glass façade. Connect visible points on the people and surroundings to their reflected counterparts.

#figure(lesson-image("Lesson 12/Pics/lecture12-p15-reflection-in-glass-facade.png", alt: "Correspondence lines between people and their reflections in a glass façade"),
  caption: [
    Correspondence lines between people and their reflections in a glass façade
  ]
)

=== Video editing
<video-editing>
In the elevator demonstration, the closing segment was played backward and reused to make the doors appear to open with nobody inside. A residual after recompression highlights a local discrepancy. The known source sequence explains how the edit was made.

#figure(lesson-image("Lesson 12/Pics/lecture12-p16-elevator-video-frame.png", alt: "Still from the elevator video demonstration"),
  caption: [
    Still from the elevator video demonstration
  ]
)

=== Environment estimation
<environment-estimation>
Compare the environment visible in a video with the environment suggested by its audio. Structure from motion (SfM) estimates 3D structure from views taken at different positions. Echoes and reverberation provide acoustic clues. Strong indoor reverberation paired with an apparently open-air scene can suggest that the tracks have different origins.

#figure(lesson-image("Lesson 12/Pics/lecture12-p11-audio-video-geometry-comparison.png", alt: "Comparison of video-derived scene geometry with the space inferred from audio"),
  caption: [
    Comparison of video-derived scene geometry with the space inferred from audio
  ]
)

=== Ballistic motion
<ballistic-motion>
Track the object in successive frames, correct for perspective, and compare the measured positions with a physical trajectory. A freely moving ball under constant gravity follows a parabola in the plane of motion when drag is negligible. In the demonstration, the tracked positions deviate systematically from the yellow model.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p19-basketball-video-frame.png", alt: "Opening still from the basketball video", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p20-observed-and-modelled-ball-trajectories.png", alt: "Tracked ball positions and yellow parabolic model after perspective correction", max-height: 66mm),
)

=== Multiple-origin tracking
<multiple-origin-tracking>
Match regions against images found elsewhere to identify possible sources for a composite. Similarity relations between originals, copies, and edited variants can be represented as a graph. The cyclist scene combines a bicycle photograph with a nuclear-test photograph. The lion composite combines a photograph of a lion undergoing a scan with MGM imagery.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p21-image-provenance-graph.png", alt: "Example graph of related images and their variants", max-height: 66mm),
)

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p21-cyclist-composite-and-source-photos.png", alt: "Cyclist composite with its two source photographs", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p21-lion-composite-and-source-images.png", alt: "Lion composite, original scan photograph, and MGM imagery", max-height: 66mm),
)

== Multimedia forgery as a cybersecurity issue
<multimedia-forgery-as-a-cybersecurity-issue>
Deep learning makes synthetic media easier to produce. Film effects, design, and entertainment use the same broad technology as impersonation, disinformation, and voice-based fraud.

Classifying portraits as real or generated can be difficult. Artificial-looking hair boundaries, inconsistent lens reflections and incompatible shadows can reveal generated images. Some authentic portraits also look unusual.

#figure(lesson-image("Lesson 12/Pics/lecture12-p22-manual-editing-and-deepfake-comparison.png", alt: "Manual film retouching compared with a deepfake of the same face"),
  caption: [
    Manual film retouching compared with a deepfake of the same face
  ]
)

=== Summary of deepfake tools
<summary-of-deepfake-tools>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Task], [Examples],),
    table.hline(),
    [Face replacement or reenactment], [Faceswap, DeepFaceLab, FSGAN],
    [Face or portrait synthesis and control], [DiscoFaceGAN, StyleRig],
    [Transfer motion or drive a face with audio], [“Do as I Do”, Neural Voice Puppetry],
  )]
  , kind: table
  )

In #strong[puppetry], a source performance drives a target identity. Text-to-video generation synthesizes a sequence from a prompt.

=== GAN detection
<gan-detection>
Look for errors in fine detail and facial geometry, including hair, skin texture, eyes, glasses, reflections, shading, and the boundary between a face and its surroundings. JPEG compression can erase high-frequency clues. The cues also vary across generative adversarial networks (GANs) and diffusion models.

Video adds evidence from optical flow, head motion, blinking patterns, and speech--lip synchronization. Early systems sometimes omitted blinks. Later generators reproduced them, so blink presence alone lost its value as a cue. Physical checks such as shadow consistency can still help, with results depending on the generator and the scene.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p24-face-detail-artifacts.png", alt: "Example of artifacts around facial features", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p24-paired-deepfake-video-frames.png", alt: "Paired face-video frames used to illustrate deepfake detection", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p24-deepfake-video-examples.png", alt: "Face reenactment and synthetic video examples", max-height: 66mm),
)

=== Statistical anomaly
<statistical-anomaly>
From a JPEG, collect the first decimal digit of the magnitudes of nonzero quantized discrete cosine transform (DCT) coefficients. Compare digit frequencies with a natural-image reference, such as Benford's law.

$ P\(D = d\)= log_10 (1 + 1 / d)\,#h(2em) d = 1\,dots.h\,9 . $

The distributions differ for photographs, GAN images and conventional CGI. In this example, GAN curves fall between the others. A deviation is a statistical cue whose value depends on the comparison data and compression history.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p25-jpeg-first-digit-extraction.png", alt: "JPEG pipeline for extracting first digits of quantized DCT coefficients", max-height: 66mm),
)

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p25-benford-first-digit-distribution.png", alt: "Benford first-digit probability distribution", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p25-first-digit-statistics-by-image-origin.png", alt: "Example first-digit distributions for photographs, GAN images, and CGI", max-height: 66mm),
)

=== Summary of deepfake detectors
<summary-of-deepfake-detectors>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Cue], [What the detector checks],),
    table.hline(),
    [Facial details, warping, and blending], [Local eye or mouth artifacts, resolution changes, and seams around the replaced face],
    [Head pose and temporal behavior], [Landmark geometry, optical flow, and blink patterns across frames],
    [Audio--video agreement], [Whether mouth shapes (visemes) match spoken sounds (phonemes)],
    [Acquisition and coefficient statistics], [PRNU or related fingerprints and first-digit anomalies],
  )]
  , kind: table
  )

== Data hiding: watermarking and steganalysis
<data-hiding-watermarking-and-steganalysis>
Watermarking is an #strong[active] technique. A mark is deliberately embedded before the media is distributed and later checked or decoded.

=== Intuitive example
<intuitive-example>
Alice's letter about stargazing carries a hidden message. To recover it, take the first letter of each word. Starting at position zero, use each successive digit of $pi$ as a step length. The first stops are positions $3\,4\,8\,9\,14\,23$. The first 14 stops yield `BUUBDLUPNPSSPX`. Move each letter one place back in the alphabet to read #strong[ATTACK TOMORROW].

The result uses the leading digits of $pi = 3.1415926535897 dots.h$.

=== Watermark in history
<watermark-in-history>
Anamorphosis conceals an image through distortion. Holbein's #emph[The Ambassadors] reveals a skull from an oblique viewing angle. Schoen's #emph[Vexierbild] and cylindrical anamorphosis use changes in viewpoint or reflection to expose a hidden image. Linguistic steganography, Cardan's grille, and encoding letters as musical notes illustrate other ways to conceal information.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p30-holbein-anamorphic-skull.png", alt: "Holbein’s painting with a detail of the skull seen at the intended angle", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p31-schoen-vexierbild.png", alt: "Schoen’s Vexierbild and the image revealed by changing the viewing angle", max-height: 66mm),
)

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p31-cylindrical-anamorphism.png", alt: "A distorted picture and the cylinder that reveals it in reflection", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p32-letters-encoded-as-musical-notes.png", alt: "Historical mapping of letters to notes on a musical staff", max-height: 66mm),
)

=== A taxonomy of watermarking
<a-taxonomy-of-watermarking>
Data hiding includes steganography, watermarking, and covert communication. #strong[Fingerprinting] assigns distinct marks to copies so the source of a leaked copy can be traced. #strong[Reversible watermarking] allows exact recovery of the original host. #strong[Fragile] marks are designed to change under editing. #strong[Semi-fragile] marks tolerate selected routine operations and reveal other modifications.

#figure(lesson-image("Lesson 12/Pics/lecture12-p33-taxonomy-of-data-hiding.png", alt: "Data-hiding taxonomy with fingerprinting, reversible, and fragile watermarking branches"),
  caption: [
    Data-hiding taxonomy with fingerprinting, reversible, and fragile watermarking branches
  ]
)

=== Watermarking terms
<watermarking-terms>
- A #strong[watermark] is information attached to a host whose meaning is preserved. It can be visible or invisible. Imperceptible marks preserve the original appearance and can be harder to locate or remove.
- #strong[Steganography] hides the existence of a message in an ordinary carrier. #strong[Steganalysis] seeks evidence of that hidden message.
- An #strong[attack] can remove, distort, or expose embedded data. Unintentional processing can also impair recovery.

=== Why not cryptography?
<why-not-cryptography>
Encryption controls access during distribution. A watermark can still support ownership verification, copy tracing, or integrity checking after a recipient decrypts and copies the media. The two techniques can be used together.

Typical design goals include blind recovery without the original, resistance to expected processing, low visibility, key-controlled access, sufficient payload, and coexistence with other marks. Successive processing stages can leave separate marks for traceback. Embedding should keep the host's dimensions and storage requirements close to the original.

=== Watermarking vs.~data hiding
<watermarking-vs.-data-hiding>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Goal], [Decision and metric],),
    table.hline(),
    [Detect a key-dependent watermark], [Binary presence test. A receiver operating characteristic (ROC) plots the detection rate against the false-alarm rate.],
    [Recover a key-dependent message], [Decode multiple possible bit sequences. The bit error rate (BER) is the fraction of recovered bits that are wrong.],
  )]
  , kind: table
  )

#figure(lesson-image("Lesson 12/Pics/lecture12-p36-watermark-roc-and-data-hiding-bit-error.png", alt: "ROC for watermark detection and bit-error curves for message recovery"),
  caption: [
    ROC for watermark detection and bit-error curves for message recovery
  ]
)

=== Two families of watermarking
<two-families-of-watermarking>
- #strong[Additive spread-spectrum.] Add a mark spread across many samples. The host signal contributes interference during blind recovery.
- #strong[Quantization-based.] The message selects a quantizer. The resulting reconstruction levels carry the symbol and remove the additive host-interference term in the ideal model.
- #strong[Spread-Transform Dither Modulation (STDM).] Quantize a projection of the host along a spreading direction.

=== A model for data hiding
<a-model-for-data-hiding>
Perceptual analysis identifies how strongly each part of the host can be changed. A key controls the modulation of the message into a mark. Embed it, distribute the marked media, and use the key to detect or decode it after possible processing.

#figure(lesson-image("Lesson 12/Pics/lecture12-p38-data-hiding-system.png", alt: "Perceptual analysis, keyed modulation, media processing, and extraction"),
  caption: [
    Perceptual analysis, keyed modulation, media processing, and extraction
  ]
)

=== Hiding one bit
<hiding-one-bit>
Let $x$ be the host pixel luminance, $b in { - 1\,+ 1 }$ the symbol, and $alpha > 0$ the embedding strength. The marked luminance is $y = x + w$, with $w = b alpha$. When $x$ is available, subtract it and recover $hat(b) = "sgn"\(y - x\)$. Increasing $alpha$ makes the mark easier to recover and more visible.

=== Blind detection
<blind-detection>
If the original $x$ is unavailable, estimate it with a local mean $mu$ and try $hat(b) = "sgn"\(y - mu\)$. When the residual host variation dominates the mark, that single-pixel estimate is unreliable. Spread each bit over many pixels and combine their evidence.

=== Human contrast sensitivity
<human-contrast-sensitivity>
The contrast sensitivity function (CSF) peaks at intermediate spatial frequencies. The eye is less sensitive at very low and very high frequencies. A #strong[perceptual mask] controls the local strength of the mark. A simple mask is the magnitude of the Gaussian-filtered image gradients $h$ and $v$.

$ alpha\[n_1\,n_2\]= sqrt(h\[n_1\,n_2\]^2 + v\[n_1\,n_2\]^2) . $

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p41-human-contrast-sensitivity-curve.png", alt: "Contrast sensitivity as a function of spatial frequency in cycles per degree", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p41-contrast-sensitivity-grating.png", alt: "Grating varying in both spatial frequency and contrast", max-height: 66mm),
)

=== Examples of perceptual mask
<examples-of-perceptual-mask>
Fine detail such as hair, grass, and foliage can hide stronger modifications. Smooth regions require smaller changes. The masks are shown at ten times their original display strength.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p42-portrait-and-perceptual-mask.png", alt: "Portrait and its amplified perceptual mask", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p43-bridge-and-perceptual-mask.png", alt: "Bridge scene and its amplified perceptual mask", max-height: 66mm),
)

=== Model for spread-spectrum embedding
<model-for-spread-spectrum-embedding>
Partition the pixel set of an $N times N$ image into $M$ disjoint, key-dependent tiles $T_i$. Equal tiles have $N^2\/M$ pixels each. Use one symbol $b_i in { - 1\,+ 1 }$ per tile. At pixel $n =\(n_1\,n_2\)$, form a pulse from a perceptual mask $alpha\[n\]$ and a pseudorandom sequence $s\[n\]$ with zero mean and unit variance.

$ p_i\[n\]= cases(delim: "{", alpha\[n\]s\[n\]\, & n in T_i\,, 0\, & upright("otherwise") .) #h(2em) w\[n\]= sum_(i = 0)^(M - 1) b_i p_i\[n\]\,#h(2em) y\[n\]= x\[n\]+ w\[n\]. $

Each bit contributes across its tile, where the mask gives the most weight to pixels that can hide the changes.

#figure(lesson-image("Lesson 12/Pics/lecture12-p44-spread-spectrum-encoder.png", alt: "Spread-spectrum encoder with keyed pseudorandom generation, masking, and modulation"),
  caption: [
    Spread-spectrum encoder with keyed pseudorandom generation, masking, and modulation
  ]
)

=== Detection strategy
<detection-strategy>
Preprocess the received image and use the key to recover the tiling and spreading sequence. On a tile, write $y = x + gamma b p$, where $gamma > 0$ scales embedding strength and $p$ is the reference pulse. Multiply by the corresponding pulse samplewise, sum over the tile, and threshold at zero to decode the bit.

$ hat(b) = "sgn" chevron.l y\,p chevron.r\,#h(2em) chevron.l y\,p chevron.r = chevron.l x\,p chevron.r + gamma b lr(bar.v.double p bar.v.double)^2 . $

For independent, identically distributed zero-mean Gaussian host samples and equally likely bits, this sign rule is optimal for a known pulse. The watermark adds coherently in the sum. Uncorrelated contributions tend to cancel.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p45-detection-and-decoding-workflow.png", alt: "Preprocessing and key-based demodulation feeding detection and decoding", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p45-tile-correlation-decoder.png", alt: "Tile decoder that multiplies, sums, and thresholds", max-height: 66mm),
)

=== Performance
<performance>
For a fixed image and embedding strength, more pixels per bit generally reduce BER and improve robustness while reducing payload. Increasing embedding strength can improve recovery at the cost of visibility. The measured curves also depend on the image and statistical assumptions.

#image-row(
  lesson-image("Lesson 12/Pics/lecture12-p46-bit-errors-by-pixels-per-bit.png", alt: "Empirical and theoretical BER versus pixels per bit for several images under Gaussian noise", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p46-robustness-visibility-and-payload.png", alt: "Trade-off between robustness, visibility, and payload", max-height: 66mm),
  lesson-image("Lesson 12/Pics/lecture12-p47-bit-errors-under-different-statistical-models.png", alt: "Experimental and theoretical BER curves for Gaussian and Laplacian models", max-height: 66mm),
)

=== Attacks
<attacks>
Noise, filtering, cropping, compression, rotation, scaling, averaging, and repeated watermarking can interfere with detection or decoding. Robust marks are designed to survive expected changes. A fragile mark acts as a seal whose alteration signals possible tampering.

=== Applications
<applications>
Marks support labeling, copy fingerprinting, authentication, signaling, and copy or playback control. Hosts include images, video, audio, text, and software.

#pagebreak(weak: true)
= Social media, IoT and anomaly detection
<social-media-iot-and-anomaly-detection>
== Social media forensics
<social-media-forensics>
=== Introduction
<introduction>
Social media evidence often comes from a limited view of a platform. Direct acquisition of its servers is generally impractical. Access to private records may require the operator's cooperation.

- Preserve relevant messages, posts, media, profiles and timestamps. Assess who uploaded each item and whether it changed.
- Put posts and interactions on a timeline. Compare them with surrounding content and events to interpret their meaning.
- Use account connections and activity patterns to guide the investigation. Document collection methods and distinguish observations from inferences.

=== Traces
<traces>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Trace], [What to examine],),
    table.hline(),
    [Social footprint], [Friends, follows and group memberships],
    [Communications], [Contacted accounts, channels and interaction patterns],
    [Pictures and videos], [Uploads and tags in media posted by others],
    [Activity times], [Connection times and timestamps of relevant events],
    [Apps], [Services used and the activity they record],
  )]
  , kind: table
  )

#figure(lesson-image("Lesson 13/Pics/lecture13-p04-social-traces.png", alt: "Relationships among users, groups, posts and comments"),
  caption: [
    Relationships among users, groups, posts and comments
  ]
)

=== Social footprint
<social-footprint>
A social graph $G =\(V\,E\)$ represents accounts as nodes $V$ and relationships as edges $E$. An edge can represent a friendship, a message or a mention. Direction matters for interactions such as follows or messages.

Build separate graphs from friend lists, photo tags and direct messages. Match them with event timelines and location clues. Comparing snapshots from different times can reveal changes in the graph or in visible content.

#figure(lesson-image("Lesson 13/Pics/lecture13-p05-activity-timeline.png", alt: "Timestamped activity across several sources"),
  caption: [
    Timestamped activity across several sources
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p05-interaction-graphs.png", alt: "Social graphs built from friend lists, photo tags and direct messages"),
  caption: [
    Social graphs built from friend lists, photo tags and direct messages
  ]
)

=== Example
<example-5>
To study communities and outliers in a network of supporters:

+ Start with a seed list of known accounts. Follow directional connections and look for dense clusters with mainly internal interactions.
+ Use distinctive words or phrases to find candidate communities. Track when and where those patterns spread, and check whether the matches could occur by chance.
+ Analyze the stance expressed in messages. Use geotags, inferred locations, image classification and mapping for context.

Network proximity and language similarity are leads. Attribution requires corroboration.

#figure(lesson-image("Lesson 13/Pics/lecture13-p06-community-relationships.png", alt: "Directed relationships between communities"),
  caption: [
    Directed relationships between communities
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p06-mapped-images.png", alt: "Map of categorized images inferred from social media activity"),
  caption: [
    Map of categorized images inferred from social media activity
  ]
)

=== Issues
<issues>
Graphs and timelines change as users add, remove or hide content, so a later collection can yield a different view. Some traces are visible only to the platform or internet service provider. Define how many hops to follow and document the collection limits. Self-selection, demographics and uneven platform use also bias the sample. Privacy and legal constraints affect which data can be collected and reported.

=== Spreading of data through networks
<spreading-of-data-through-networks>
Posts, datasets, images, videos and software spread through sharing networks. Epidemic diffusion models describe how sharing propagates. Edits and re-uploads create copies and near duplicates.

#figure(lesson-image("Lesson 13/Pics/lecture13-p08-content-diffusion.png", alt: "Content spreading across connected accounts"),
  caption: [
    Content spreading across connected accounts
  ]
)

=== Tracing the origin of shared content
<tracing-the-origin-of-shared-content>
Which copy came first, when did it appear, and where did it come from? #strong[Phylogenetic analysis] represents the evolution of related copies as a tree, by analogy with biological lineage. It supports content traceback, copyright investigation, malware profiling and verification of misleading media.

#figure(lesson-image("Lesson 13/Pics/lecture13-p09-biological-phylogeny.png", alt: "Biological tree illustrating the lineage analogy"),
  caption: [
    Biological tree illustrating the lineage analogy
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p09-media-origins.png", alt: "Music distributed through different channels and services"),
  caption: [
    Music distributed through different channels and services
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p09-file-variants.png", alt: "File variants moving through a network"),
  caption: [
    File variants moving through a network
  ]
)

=== Image phylogeny tree reconstruction
<image-phylogeny-tree-reconstruction>
+ Compute a matrix of pairwise dissimilarities among related images. When the measure is directional, retain both directions for each pair.
+ Use the images as graph nodes and the dissimilarities as edge weights.
+ Apply a spanning-tree or branching method such as #strong[Oriented Kruskal] or #strong[Optimum Branching].
+ Read each directed edge as a proposed parent-to-child relationship. The root is the candidate original.

Dissimilarity is noisy. The resulting tree is a reconstruction hypothesis.

#figure(lesson-image("Lesson 13/Pics/lecture13-p10-dissimilarity-graph.png", alt: "Weighted dissimilarity graph for related image variants"),
  caption: [
    Weighted dissimilarity graph for related image variants
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p10-image-phylogeny-tree.png", alt: "Directed tree showing the inferred order of image variants"),
  caption: [
    Directed tree showing the inferred order of image variants
  ]
)

=== Improving image phylogeny reconstruction
<improving-image-phylogeny-reconstruction>
Improve the tree by combining dissimilarity measures, modeling uncertainty, checking dependencies and incorporating side information. Deep learning can estimate more robust dissimilarities and can also be used to denoise the measurements and reconstruct the tree jointly.

== IoT forensics
<iot-forensics>
=== From the Internet of Things to the Internet of Everything
<from-the-internet-of-things-to-the-internet-of-everything>
The #strong[Internet of Things (IoT)] connects heterogeneous devices with sensors, software and processing capability. Communication can occur automatically. The broader view includes thing-to-thing, person-to-thing and person-to-person interactions. Examples include smart homes and cities, power grids, manufacturing, healthcare, agriculture and environmental monitoring.

#figure(lesson-image("Lesson 13/Pics/lecture13-p13-iot-interactions.png", alt: "Thing-to-thing, person-to-thing and person-to-person IoT interactions"),
  caption: [
    Thing-to-thing, person-to-thing and person-to-person IoT interactions
  ]
)

=== Devices
<devices>
Wearables capture activity or physiological measurements. Smart locks and home sensors record access or environmental events. Industrial controllers, cameras and safety systems monitor equipment and processes. Connected cars and unmanned vehicles can also produce location and operation records.

=== Need for IoT forensics
<need-for-iot-forensics>
Many interfaces and varied hardware expand the attack surface. Low-cost or resource-constrained devices may have limited protections. Device compromise can expose private information, disrupt services or affect physical safety. #strong[Denial of service] and #strong[information leakage] are two major risks. The same devices can generate traces that support or challenge an investigative hypothesis.

=== Three levels of analysis
<three-levels-of-analysis>
- #strong[Device forensics] examines local storage, sensor data and device state.
- #strong[Network forensics] examines communications and associated network records.
- #strong[Cloud forensics] examines application, account and service records held remotely.

Correlate observations across levels. A single device may hold only part of the event history.

#figure(lesson-image("Lesson 13/Pics/lecture13-p16-device-network-cloud-layers.png", alt: "IoT evidence layers showing devices, network and cloud applications"),
  caption: [
    IoT evidence layers showing devices, network and cloud applications
  ]
)

=== Traditional, cloud and IoT forensics
<traditional-cloud-and-iot-forensics>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Setting], [Evidence and acquisition],),
    table.hline(),
    [Traditional], [Local computers, mobile devices and files. The examiner can often secure the relevant device.],
    [Cloud], [Virtual machines, logs and remote storage. Access depends on permissions and provider cooperation.],
    [IoT], [Embedded devices, tags, sensor networks, companion apps and cloud services. Identify which components retain relevant traces across ownership and network boundaries.],
  )]
  , kind: table
  )

=== Challenges
<challenges>
IoT investigations span collection, analysis and presentation. Device diversity and uneven tool support affect every stage.

==== General problems
<general-problems>
Few tested methods and tools cover the full range of devices. Poorly tested procedures can change or destroy evidence. Investigations across jurisdictions also depend on consistent documentation and cooperation.

==== Evidence identification, collection and preservation
<evidence-identification-collection-and-preservation>
Find the relevant IoT system and determine where it stores each trace. Devices vary in hardware, software and data retention. Short retention can overwrite useful records. A shutdown or disconnection before preservation can erase volatile state.

==== Evidence analysis and correlation
<evidence-analysis-and-correlation>
High data volumes, missing metadata and few overlapping records make timeline reconstruction difficult. Look for common events or other anchors across device, network and cloud records. Record where the available timestamps or correlations remain uncertain.

==== Evidence presentation
<evidence-presentation>
Explain the evidence path, methods and limitations in terms a non-specialist can follow. For an unusual method, document validation and any changes made to the evidence so the result can be evaluated.

=== Example: attack on refrigeration 2026
<example-attack-on-refrigeration-2026>
Manipulated refrigeration settings led to food losses at European supermarkets and threatened blood products at storage sites in France. In a cold-chain incident, prioritize safety and continuity. Coordinate incident response and log actions. Preserve controller and monitoring records when safe, isolate affected equipment carefully, and avoid unnecessary reboots or updates before preservation. Correlate events, assess scope and impact, restore from trusted sources and document the recovery.

=== Incident 1: TRENDnet
<incident-1-trendnet>
Links exposed live feeds from nearly 700 internet-connected home cameras. The US Federal Trade Commission filed a complaint in 2013. The final order required a security program, assessments and customer notification. Remote access to a home device can expose sensitive activity far beyond the device owner. #link("https://www.ftc.gov/legal-library/browse/cases-proceedings/122-3090/trendnet-inc-matter")[FTC case record]

=== Incident 2: Volkswagen scandal, 2015
<incident-2-volkswagen-scandal-2015>
Independent road tests found higher nitrogen oxide emissions than laboratory tests. The vehicle software recognized test conditions and applied full emissions controls during testing. Comparing behavior in controlled and normal operating conditions exposed the discrepancy. #link("https://www.epa.gov/enforcement/learn-about-volkswagen-violations")[EPA investigation]

=== Incident 3: Strava case
<incident-3-strava-case>
Aggregated fitness tracks revealed the layout of some military facilities through repeated routes. A heat map can expose an operational pattern even when it summarizes activity across many users.

#figure(lesson-image("Lesson 13/Pics/lecture13-p26-strava-heatmap.png", alt: "Fitness heat map showing repeated routes within a military facility"),
  caption: [
    Fitness heat map showing repeated routes within a military facility
  ]
)

=== Incident 4: Arkansas case
<incident-4-arkansas-case>
After a death in a home with an Echo speaker, investigators sought device-related records from Amazon under a search warrant. A voice assistant may record audio after activation. Timing and speaker attribution depend on what the device actually captured and what the provider retained.

=== Challenges
<challenges-1>
A distributed architecture complicates chain of custody and integrity checks. Identify which owner or service controls each record, limit collection to relevant private data and document cross-jurisdiction transfers.

=== Existing solutions
<existing-solutions>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Approach], [Main idea],),
    table.hline(),
    [Cyber-Trust], [Combines intrusion detection with a distributed ledger for collecting and preserving smart-home evidence.],
    [Forensics Edge Management System (FEMS)], [Combines security functions at the smart-home edge. Integration and validation are difficult.],
    [PRoFIT], [Incorporates ISO/IEC 29100 privacy principles to protect witnesses' data and support voluntary participation.],
    [Probe-IoT], [Uses a distributed ledger to record transactions between devices, users and cloud services.],
  )]
  , kind: table
  )

== Anomaly detection
<anomaly-detection>
=== What are anomalies?
<what-are-anomalies>
An #strong[anomaly] or #strong[outlier] differs substantially from nominal observations. It can represent a fault, a rare event or unfamiliar behavior. Uses include security monitoring, fraud detection, machine vision, medical analysis and predictive maintenance.

=== Noise ≠ anomaly
<noise-anomaly>
Noise comes from measurement error or contamination. It can create unusual values or hide meaningful changes. Check whether an outlying reading reflects a recording problem or a real departure from nominal behavior.

=== Historical example: ozone depletion
<historical-example-ozone-depletion>
In 1985, ground-based measurements revealed Antarctic ozone depletion. Nimbus-7 had also measured unusually low values, but its processing flagged and set aside readings outside the expected range. A quality filter can therefore suppress the phenomenon an investigation needs to detect. #link("https://science.nasa.gov/earth/earth-observatory/research-satellites-for-atmospheric-sciences-1978-present/")[NASA account of Nimbus-7 processing]

#figure(lesson-image("Lesson 13/Pics/lecture13-p33-ozone-measurements.png", alt: "Halley ground measurements and TOMS satellite estimates in Dobson units"),
  caption: [
    Halley ground measurements and TOMS satellite estimates in Dobson units
  ]
)

=== Why anomaly detection is needed
<why-anomaly-detection-is-needed>
Networks and devices produce large, fast-changing datasets. Some failures are rare and have severe consequences. Machine learning and greater processing capacity support detection in large, high-dimensional datasets. Evaluation has to reflect the costs of missed events and false alarms.

=== Example of anomalies
<example-of-anomalies>
A network attack may produce unusual traffic. Tampered images may contain regions with inconsistent pixel characteristics. Other applications include suspicious transactions, abnormal access patterns, malware detection, production monitoring and fault prediction.

#figure(lesson-image("Lesson 13/Pics/lecture13-p35-face-anomaly-map.png", alt: "Face image and corresponding local anomaly map"),
  caption: [
    Face image and corresponding local anomaly map
  ]
)

=== Why anomaly detection?
<why-anomaly-detection>
Anomalies are hard to label in advance. They are rare, their features can vary across cases, and new failures or adversarial behavior can change what they look like. Class imbalance leaves few abnormal examples for training. Automation helps screen large volumes of data.

=== Theory: what is an anomaly?
<theory-what-is-an-anomaly>
Let $upright(bold(x))_1\,dots.h\,upright(bold(x))_n in bb(R)^d$ be observations with $d$ features. A dataset can mix nominal samples and anomalies generated by a different process.

The #strong[Well-Defined Anomaly Distribution (WDAD)] assumption gives anomalies a known distribution, as in recurring instances of a characterized machine failure. It can break down with new fault modes, adversarial behavior or a changing definition of what counts as anomalous.

=== Taxonomy of anomaly detection
<taxonomy-of-anomaly-detection>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Type], [What makes it unusual],),
    table.hline(),
    [Point], [One observation deviates from the general pattern.],
    [Contextual], [A value is unusual for its context, such as location or season.],
    [Collective], [A sequence or group is unusual as a whole, even when its individual values look ordinary.],
  )]
  , kind: table
  )

#figure(lesson-image("Lesson 13/Pics/lecture13-p38-anomaly-taxonomy.png", alt: "Point, contextual and collective anomalies illustrated on time series"),
  caption: [
    Point, contextual and collective anomalies illustrated on time series
  ]
)

==== Point anomalies
<point-anomalies>
A traffic-volume observation or residual can stand out on one router link even when the other links look ordinary.

#figure(lesson-image("Lesson 13/Pics/lecture13-p39-traffic-volume-anomalies.png", alt: "Traffic volumes on router links and detected anomalous points"),
  caption: [
    Traffic volumes on router links and detected anomalous points
  ]
)

==== Contextual anomalies
<contextual-anomalies>
The same low temperature can be normal in winter and anomalous in summer. Compare each observation with the seasonal baseline for its date.

#figure(lesson-image("Lesson 13/Pics/lecture13-p40-seasonal-temperature.png", alt: "Two similar temperatures classified differently by their position in the seasonal cycle"),
  caption: [
    Two similar temperatures classified differently by their position in the seasonal cycle
  ]
)

==== Collective anomalies
<collective-anomalies>
A skipped heartbeat appears in the sequence as an unusual interval or waveform. The individual amplitudes in that interval can remain within the usual range.

#figure(lesson-image("Lesson 13/Pics/lecture13-p41-heartbeat-pattern.png", alt: "Heartbeat trace with an anomalous interval circled"),
  caption: [
    Heartbeat trace with an anomalous interval circled
  ]
)

=== Signal decomposition
<signal-decomposition>
An additive time-series model is $x_t = T_t + S_t + r_t$, where $T_t$ is the trend, $S_t$ the seasonal component and $r_t$ the remainder. Inspect the remainder for departures after accounting for trend and seasonality. Depending on the signal, components can combine multiplicatively or include additional cycles.

#figure(lesson-image("Lesson 13/Pics/lecture13-p42-time-series-decomposition.png", alt: "Observed time series separated into trend, seasonal and remainder components"),
  caption: [
    Observed time series separated into trend, seasonal and remainder components
  ]
)

=== AD evaluation
<ad-evaluation>
#strong[Outlier detection] labels observations. #strong[Change point detection] marks boundaries where behavior changes and can locate the start or end of an anomalous interval. A change point can also separate two nominal regimes.

- Binary scores compare predicted and reference labels.
- Timing scores measure how early or late a change is detected.
- Window scores use a tolerance around the true event, or compare predicted and reference intervals. Specify how multiple alarms in one window are counted.

#figure(lesson-image("Lesson 13/Pics/lecture13-p43-point-vs-change-detection.png", alt: "Point labels compared with change points at the boundaries of anomalous intervals"),
  caption: [
    Point labels compared with change points at the boundaries of anomalous intervals
  ]
)

=== AD binary metrics
<ad-binary-metrics>
Treat anomalies ($A$) as positive and nominal observations ($N$) as negative.

#figure(
  align(center)[#table(
    columns: 3,
    align: (auto,auto,auto,),
    table.header([Actual / Predicted], [$A$], [$N$],),
    table.hline(),
    [$A$], [True positive ($T P$)], [False negative ($F N$)],
    [$N$], [False positive ($F P$)], [True negative ($T N$)],
  )]
  , kind: table
  )

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,auto,),
    table.header([Metric], [Formula],),
    table.hline(),
    [Precision (PPV)], [$T P\/\(T P + F P\)$],
    [Recall (TPR or sensitivity)], [$T P\/\(T P + F N\)$],
    [Miss rate], [$F N\/\(T P + F N\)= 1 - upright(T P R)$],
    [False-positive rate (FPR)], [$F P\/\(T N + F P\)$],
    [Specificity (TNR)], [$T N\/\(T N + F P\)= 1 - upright(F P R)$],
    [Accuracy], [$\(T P + T N\)\/\(T P + T N + F P + F N\)$],
    [$F_1$], [$2 T P\/\(2 T P + F P + F N\)$],
    [G-mean], [$sqrt(upright(T P R) dot.op upright(T N R))$],
  )]
  , kind: table
  )

Specificity is recall for the nominal class. The false-positive rate measures the share of nominal observations flagged as anomalies. $F_1$ is the harmonic mean of precision and recall. #link("https://scikit-learn.org/stable/modules/generated/sklearn.metrics.recall_score.html")[Recall and class labels]

The #strong[Matthews correlation coefficient (MCC)] uses all four outcomes.

$ "MCC" = frac(T P thin T N - F P thin F N, sqrt(\(T P + F P\)\(T P + F N\)\(T N + F P\)\(T N + F N\))) . $

A #strong[ROC curve] plots TPR against FPR as the decision threshold varies. #strong[ROC AUC] is its area. A precision--recall curve shows how precision changes with recall. Accuracy alone can mask poor recall when anomalies are rare.

#figure(lesson-image("Lesson 13/Pics/lecture13-p45-roc-curves.png", alt: "ROC curves for different levels of discrimination"),
  caption: [
    ROC curves for different levels of discrimination
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p46-binary-metric-comparison.png", alt: "Detector scores with similar accuracy and different recall and MCC values"),
  caption: [
    Detector scores with similar accuracy and different recall and MCC values
  ]
)

=== Change point metrics
<change-point-metrics>
Match estimated and reference change points before measuring error. For $m$ matched pairs, let $e_i = hat(t)_i - t_i$, where $t_i$ is the reference time and $hat(t)_i$ is the detected time. Positive $e_i$ means a late detection.

$ upright(M A E) = 1 / m sum_(i = 1)^m\|e_i\|\,quad upright(M S D) = 1 / m sum_(i = 1)^m e_i\,quad upright(M S E) = 1 / m sum_(i = 1)^m e_i^2 . $

$upright(R M S E) = sqrt(upright(M S E))$. Range-normalized RMSE divides RMSE by a specified nonzero reference range. The #strong[average detection delay (ADD)] averages detection lags under a defined alarm policy. It equals MAE for the same matched detections when all errors are delays. #strong[Hausdorff distance] takes the largest nearest-point distance across the two sets of change points, considering both directions.

=== Window-based metrics
<window-based-metrics>
The #strong[Numenta Anomaly Benchmark (NAB)] scores detections in time windows. Earlier detections inside a window earn more credit. False alarms and missed windows incur penalties. The #strong[Rand index] measures the fraction of pairs of time points for which two segmentations agree on whether the points belong to the same segment. #link("https://arxiv.org/abs/1510.03336")[NAB paper]

#figure(lesson-image("Lesson 13/Pics/lecture13-p48-anomaly-windows.png", alt: "Time series with annotated anomaly windows"),
  caption: [
    Time series with annotated anomaly windows
  ]
)

#figure(lesson-image("Lesson 13/Pics/lecture13-p48-nab-scoring-window.png", alt: "NAB score as a function of detection time relative to the anomaly window"),
  caption: [
    NAB score as a function of detection time relative to the anomaly window
  ]
)

=== Choosing a detection threshold
<choosing-a-detection-threshold>
Automate threshold selection where possible and keep it configurable. Excessive false alarms overload reviewers. Tune the threshold against the costs of misses and false alarms for the application. In a high-volume alert stream, tolerating some misses may keep the workload manageable.

#figure(lesson-image("Lesson 13/Pics/lecture13-p49-binary-classification-example.png", alt: "Examples of true negatives, false positives, false negatives and true positives"),
  caption: [
    Examples of true negatives, false positives, false negatives and true positives
  ]
)

=== Classes for classical AD algorithms
<classes-for-classical-ad-algorithms>
#figure(
  align(center)[#table(
    columns: (50%, 50%),
    align: (auto,auto,),
    table.header([Method], [Detection idea],),
    table.hline(),
    [Statistical or model-based], [Learn the nominal distribution or boundary and flag unlikely points.],
    [Density-based], [Flag points in sparse neighborhoods.],
    [Deviation-based], [Test how much a statistic, such as variance, changes when a point is removed.],
    [Neighbor- or cluster-based], [Flag points far from neighbors or poorly represented by clusters.],
    [Projection-based], [Reduce dimensionality and inspect departures from the projected structure.],
    [Bayesian networks], [Use dependencies among variables to identify unlikely combinations.],
    [Neural networks], [Learn features or a representation of nominal behavior and measure deviations from it.],
  )]
  , kind: table
  )

#image-row(
  figure(lesson-image("Lesson 13/Pics/lecture13-p50-one-class-svm.png", alt: "One-class SVM separating normal observations from anomalies"),
    caption: [
      One-class SVM separating normal observations from anomalies
    ]
  ),
  figure(lesson-image("Lesson 13/Pics/lecture13-p50-data-depth.png", alt: "Nested data-depth contours showing central and peripheral observations"),
    caption: [
      Nested data-depth contours showing central and peripheral observations
    ]
  ),
  figure(lesson-image("Lesson 13/Pics/lecture13-p50-outlier-projection.png", alt: "Scatter plot with a direction of projection for examining outliers"),
    caption: [
      Scatter plot with a direction of projection for examining outliers
    ]
  ),
)

=== Learning conditions (1/2)
<learning-conditions-12>
- #strong[Supervised learning] uses labeled nominal and anomalous examples. With severe class imbalance, check recall and the cost of false alarms alongside accuracy.
- #strong[Unsupervised learning] uses unlabeled data that may contain both classes. Many methods assume nominal points form common patterns and anomalies are sparse or isolated. Anomalies can form their own clusters and nominal behavior can be dispersed.

=== Learning conditions (2/2)
<learning-conditions-22>
- #strong[Clean nominal training] models normality from nominal examples and tests on data that may contain anomalies.
- #strong[Positive--unlabeled learning] uses labels from one class and an unlabeled mixture. A small labeled sample may cover only part of that class's behavior.

=== Machine learning and deep learning
<machine-learning-and-deep-learning>
Traditional approaches include K-means, spectral clustering, random forests, one-class SVMs, self-organizing maps and growing neural gas. Deep approaches include fully connected networks, CNNs, recurrent models such as LSTMs, GANs, one-shot or few-shot architectures and transformers. Choose the model based on available labels, the data structure and the type of anomaly.
