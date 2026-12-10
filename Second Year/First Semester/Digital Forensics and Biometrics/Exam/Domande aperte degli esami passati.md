# Domande aperte degli esami passati

Raccolta delle domande aperte disponibili nei materiali della cartella `Exam`, con tracce in inglese e fonte per ogni esame. Sono riportate **9 domande dalle tracce datate** e **2 domande aggiuntive dai resoconti Telegram**. La domanda sulle evidenze digitali, ripetuta nel resoconto, compare una sola volta.

La formulazione è stata ripulita da refusi e interruzioni di riga, mantenendo le richieste originali. Le domande ricostruite da resoconti sono indicate esplicitamente.

## Dicembre 2023 — Pre-term exam

Fonte: [DFB Pre-term exam, dicembre 2023, pagina 1](DFB_Pre_term_exam_Dec2023.pdf#page=1).

### 1. Camera ballistics and PRNU — Domanda 1.1

Describe the strategies for PRNU estimation and its use in camera identification. Specify what PRNU is, how it is generated, and how it can be computed from images. Describe a strategy to match a given image under analysis to a specific camera, commenting on the limits of its application.

### 2. Anomaly detection — Domanda 1.2

Describe the problem of anomaly detection, discussing different types of anomalies, learning conditions, performance metrics, and the different machine learning and deep learning strategies that can be adopted, with their pros and cons.

### 3. Face recognition — Domanda 1.3

Describe the processing steps of a face recognition system, describing the different phases in detail and the different algorithms that are employed, e.g. localization and face alignment. Provide an overview of face localization algorithms.

## Gennaio 2024

Fonte: [DFB Open Questions, gennaio 2024](DFB_OpenQuestions_Jan2024).

### 4. Intrusion detection systems — Domanda 1

Intrusion Detection Systems (IDS): explain what they are and their purpose. Describe different types of IDS and how they work, stating their pros and cons. Discuss the main triggers upon which IDS are based.

### 5. Generative adversarial networks — Domanda 2

Generative Adversarial Networks: describe their formation, including an explanation of how they are structured and function. Discuss the various components of GANs, including the loss functions used and the problems that can arise from the choice of these losses. Finally, identify the metrics used to evaluate the performance of a GAN and explain how they are employed to assess the effectiveness of the generative model.

### 6. Iris recognition — Domanda 3

Describe the processing steps of an iris recognition system, describing the different phases in detail and the different methodologies that are employed, e.g. segmentation and normalization. Provide a detailed overview of the rubber sheet model. State the pros and cons of iris recognition.

## Febbraio 2024

Fonte: [DFB Open Questions, febbraio 2024](DFB_OpenQuestions_Feb2024).

### 7. Acquisition and handling of digital evidence — Domanda 1

What are the different phases in the acquisition and handling of digital evidence? Which are the main operators that interplay within these phases, and what are their roles? Provide as exhaustive a description of the process as possible.

*Ricorrenza:* il [resoconto Telegram del primo parziale](Questions%20from%20Telegram.txt) riporta una domanda A.1 sostanzialmente equivalente, senza indicare la data dell'esame:

> What are the different phases in the acquisition and handling of digital evidence? Which are the main figures/actors that interplay within these phases? Provide as exhaustive a description of the process as possible.

### 8. Acquisition-based footprints for digital cameras — Domanda 2

Give an overview of the different acquisition-based footprints for digital cameras and how they can be used to authenticate an image, associating the image with a given device or model.

### 9. Fingerprint matching and level 2 features — Domanda 3

Concerning fingerprint matching, present and discuss the different types of level 2 features and how we can extract them, describing the whole extraction process. Can you mention or describe some speed-up or enhancement strategy for the matching process?

## Resoconti Telegram — Data non indicata

Fonte: [Questions from Telegram](Questions%20from%20Telegram.txt). Le due formulazioni seguenti sono ricostruite da un breve resoconto del **secondo parziale**, non da una traccia integrale.

### 10. Anomaly detection, WDAD and LOF — Domanda 1

Define anomaly detection. Explain WDAD in anomaly detection and describe the Local Outlier Factor (LOF).

### 11. Face recognition steps and difficulties — Domanda 2

Describe all the steps of a face recognition system in detail and discuss the difficulties it faces.

## Esercizio segnalato senza traccia

Il [resoconto Telegram del primo parziale](Questions%20from%20Telegram.txt) menziona anche un **«IF exercise»**, senza fornire testo, dati o figure. Non è quindi possibile riportarne la traccia. Per gli esercizi di Isolation Forest presenti nelle dispense, vedere [[First part - Domande aperte ed esercizi]].

## Copertura della raccolta

- I materiali disponibili di giugno e luglio 2021 contengono domande a scelta multipla; non aggiungono domande aperte a questa raccolta.
- Quiz, autovalutazioni, domande self-made e dispense di esercizi non sono inclusi tra le tracce aperte degli esami passati.
- `gt20s.pdf` e `gt20d.pdf` contengono esercizi di Game Theory e non appartengono a questa raccolta di Digital Forensics and Biometrics.

## Domande di allenamento — First part

Tracce originali in stile d’esame, ordinate secondo gli argomenti delle lezioni. [Appunti della First part](../First%20part/All%20lessons.md).

### 12. Digital evidence and attribution — Domanda 1

Explain how the objectives of digital forensics differ from those of computer security. Describe how an investigator can use digital traces and biometric evidence to link an event to a person. Give an example and discuss what a match, an exclusion, and an inconclusive result would establish.

### 13. Live and offline acquisition — Domanda 2

An investigator finds a running computer with an unlocked encrypted volume and a second computer that is switched off. Explain how you would decide whether to collect each device or acquire data on site. Discuss the order of volatility, the effects of changing the power state, and how you would verify the copies and document the chain of custody.

### 14. Disk space and SSD evidence — Domanda 3

Describe allocated space, unallocated space, and file slack, and explain what evidence can remain in each. Compare the recovery prospects for a deleted file on a magnetic disk and on an SSD. Discuss how TRIM and garbage collection affect what a forensic image can preserve.

### 15. File carving and validation — Domanda 4

Explain how file carving can recover a JPEG when its filesystem entry is unavailable. Discuss the use of file signatures and internal structure, and describe how you would use the reported byte offset and the disk image to validate the result. What difficulties arise with fragmented files and embedded thumbnails?

### 16. Mobile device acquisition — Domanda 5

Compare manual, logical, filesystem, and physical acquisition of a smartphone, describing what evidence each method can recover. Explain how the device state, encryption, and network connectivity affect the choice of method. Discuss how you would corroborate a location or timestamp recovered from the phone.

### 17. Network traffic collection — Domanda 6

Compare the catch-it-as-you-can and stop, look, and listen approaches to network evidence collection. Explain how switch topology and capture placement affect which frames can be recorded. What can packet lengths and timing reveal when the payload is encrypted, and what limits those inferences?

### 18. Packet captures and log correlation — Domanda 7

Describe the structure of a PCAP file and explain how you would recognize a truncated packet. Discuss how you would correlate a wireless capture with router and server records to reconstruct an event. Consider channel coverage, clock differences, and the evidential value of a recorded source address.

### 19. Interpreting intrusion detection alerts — Domanda 8

A network IDS reports suspicious traffic, but the host IDS has no corresponding alert. Explain how probe placement, encryption, and packet reconstruction can affect the network alert. Discuss how signature-based and anomaly-based triggers would influence your interpretation and what other records you would examine.

### 20. IP traceback and Tor — Domanda 9

Describe packet logging, packet marking, and hybrid approaches to IP traceback. Discuss how incomplete router participation and changing routes affect reconstruction. Explain what the entry, middle, and exit relays can observe in a Tor connection to an ordinary website, and how that limits attribution.

### 21. Combining evidence under uncertainty — Domanda 10

Compare Bayesian updating and Dempster–Shafer theory for combining evidence from two sensors. Explain the role of conditional independence in Bayesian updating. In Dempster–Shafer theory, explain how mass can represent unresolved hypotheses, how belief and plausibility are derived, and what happens when the reports strongly conflict.

### 22. Multimedia provenance and metadata — Domanda 11

An image has been downloaded from a social platform, and its capture time and origin are disputed. Describe the stages that may have left traces in the file, from acquisition to upload. Explain how you would compare EXIF data, filesystem timestamps, and traces in the image to test the claimed history.

### 23. Signal representation and filtering — Domanda 12

Explain how sampling and quantization affect the digital representation of an audio recording or image. Describe what a Fourier spectrum and a spectrogram show. Give an example of a frequency-domain filter for forensic analysis and discuss what relevant information the filter could alter or remove.

### 24. Lens, printer, and scanner traces — Domanda 13

An investigator has a printed label and digital copies made with a camera and a scanner. Explain how radial distortion and chromatic aberration can provide clues about the camera optics. Describe the traces that laser printers, inkjet printers, and scanners can leave, and discuss how you would compare the questioned label with reference material.

### 25. Reliability of PRNU comparisons — Domanda 14

A compressed image shared through a messaging app is compared with reference images from two candidate cameras. Explain how you would interpret a distinct correlation peak for one camera and a weak result for the other. Discuss how reference image quality, cropping, resizing, and recompression affect the comparison, and how you would assess the risk of a false match.

### 26. CFA interpolation and resampling — Domanda 15

Explain why a Bayer color filter array requires demosaicing and how interpolation leaves periodic correlations in the reconstructed image. Describe how expectation–maximization can be used to estimate which pixels were interpolated. Discuss how later resizing can complicate the interpretation of these traces.

### 27. JPEG coding and double compression — Domanda 16

Describe the main stages of JPEG coding and explain the role of DCT coefficient quantization. Compare the single- and double-compression histograms in the figure and explain why the order of the quantization steps matters. Discuss what a double-compression trace can tell you about an image’s processing history. [Histograms from Lesson 10](../First%20part/Lesson%2010/Pics/lecture10-p37-double-quantization-histograms.png).

### 28. Audio acquisition and authentication — Domanda 17

Describe how an acoustic signal becomes a digital recording. Explain how electrical network frequency can be estimated and compared with a reference to assess the timing or continuity of a questioned recording. Discuss how room reverberation and microphone response can help test the claimed origin, and what can limit those conclusions.

### 29. Forensic enhancement of video and audio — Domanda 18

A low-light surveillance video contains a small, blurred object and a noisy speech recording. Describe how you would choose and order the enhancement operations for the image and the audio. Discuss when contrast adjustment, sharpening, frame integration, and frequency selection are appropriate, and how you would check for artifacts introduced by processing.

### 30. Reproducible forensic reporting — Domanda 19

Describe the structure of a forensic report for an image enhancement examination. Explain what you would record about the source, extracted frames, processing parameters, and output files so that another examiner can reproduce the work. Discuss how you would express the conclusion when the enhanced detail remains ambiguous.

### 31. Splicing and copy-move detection — Domanda 20

Describe how you would examine a photograph suspected of containing a splice or a duplicated region. Explain how local acquisition and compression traces, matching image regions, and the geometry of shadows or reflections can support the examination. Discuss how ordinary processing and scene conditions can lead to misleading results.

### 32. Detection of synthetic and manipulated faces — Domanda 21

Explain how you would examine a video suspected of containing a face swap or a synthesized face. Discuss spatial artifacts, consistency across frames, and agreement between speech and lip movement. Describe how compression and differences between generators affect the reliability of these checks.

### 33. Watermarking and blind detection — Domanda 22

Explain the aims of watermarking, steganography, and steganalysis. Describe how a spread-spectrum image watermark is embedded and recovered by a blind detector, including the role of the key, the perceptual mask, and correlation. Discuss the trade-offs among visibility, robustness, and payload size. Give one application for a fragile watermark and one for a robust watermark.

### 34. Social media evidence and image phylogeny — Domanda 23

Several versions of the same image are circulating on social media. Explain how you would collect and preserve the posts and their context, then describe how pairwise dissimilarities can be used to build an image phylogeny tree. Discuss how missing versions, recompression, and the limits of account attribution affect the reconstruction.

### 35. Evidence in an IoT investigation — Domanda 24

Describe the evidence that a smart device, its network, and its companion app or cloud service can provide after an incident. Explain how you would prioritize collection, correlate records across the three levels, and assess the effects of short retention, clock drift, and proprietary formats.

### 36. Evaluating time-series anomaly detection — Domanda 25

Using the figure, explain the difference between labeling anomalous observations and detecting changes that delimit anomalous intervals. Discuss how trend and seasonality affect the baseline. Explain how you would choose a threshold and evaluate false alarms, missed anomalies, and early or late detections. [Time-series example from Lesson 13](../First%20part/Lesson%2013/Pics/lecture13-p43-point-vs-change-detection.png).

### 37. Local Outlier Factor and Isolation Forest — Domanda 26

Compare how Local Outlier Factor and Isolation Forest assign anomaly scores. Explain how neighborhood size and local reachability density affect LOF, and how path length and normalization affect the Isolation Forest score. Discuss how you would choose a method when few anomalies are labeled and normal behavior occurs at different densities.
