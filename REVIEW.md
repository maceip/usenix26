# Review: USENIX Security '26 & WOOT '26 Papers (from README links)

This is a review of the 28 papers linked in the README plus the one industry
talk referenced there (David Tsao's "Breaking the Lethal Trifecta"), which has a
session page but no PDF. Papers were downloaded and read directly from the
official USENIX PDFs. The `papers/` working directory (downloads + extracted
text) is git-ignored.

## Paper catalog by area

### LLM / agent security — attacks (offense)
- **CordyCeps: Covert Control Attacks on LLMs via Data Poisoning** (Shao et al., Georgia Tech / Cisco). Poisoning teaches an LLM an *information-hiding scheme* so malicious instructions are encoded in innocuous text with no explicit trigger. ~40% higher ASR than heuristic prompt injection; up to 93% ASR after backdoor defenses, 98% after prompt-injection defenses.
- **When the Aggregator Cheats: Data-Free Backdoors in Federated LLM-based QA Systems** (Zhu et al., Southeast Univ.). A malicious federated-learning aggregator reconstructs client samples from uploaded gradients and injects advertisement backdoors with ~100% ASR, needing only 5–20% of gradients, without ever touching client data.
- **A Large-Scale Study of Personalized Phishing using LLMs** (Czybik et al., TU Berlin / Bochum). Field experiment with 7,700 participants: LLM spear phishing roughly *triples* click-through vs. generic phishing, at ~$0.03/email.
- **Measuring Real-World Prompt Injection Attacks in LLM-based Resume Screening** (Zhang et al., UNC / Duke / ASU / hireEZ / UC Berkeley). First real-world prevalence study over ~200K resumes; builds tailored detectors and measures how often candidates actually inject prompts.

### LLM / agent security — defenses
- **Lethe: Purifying Backdoored LLMs with Knowledge Dilution** (Chen et al., NTU / Wuhan). Trains a small clean model and merges it to "dilute" the backdoor, plus prompt-level benign evidence. Cuts advanced-attack ASR by up to 98% while keeping utility.
- **Patcher: Post-Hoc Patching of Backdoored LLMs** (Gao et al., Louisville / North Texas). Repairs *jailbreak backdoors* from a single reported failure case: gradient-saliency trigger localization + constrained fine-tuning with KL constraints.
- **AttriGuard: Defeating Indirect Prompt Injection via Causal Attribution of Tool Invocations** (He et al., Zhejiang / NTU / CityU HK). New paradigm: instead of classifying inputs, ask *why* a tool call happened; parallel counterfactual re-execution under control-attenuated observations.
- **DualSentinel: Detecting Targeted Attacks in Black-box LLM via Dual Entropy Lull Pattern** (Pang et al., HKUST / Zhejiang / Shandong). Lightweight black-box detector using entropy signatures.
- **Kintsugi: Empowering LLMs to Mitigate Web Vulnerabilities via Runtime Policy Injection** (Peng et al., Tsinghua). Uses differential syscall analysis + LLMs to synthesize least-privilege runtime containment policies as temporary patches for RCE/command-injection/SSRF.
- **The Attacker Moves Second: Stronger Adaptive Attacks Bypass Defenses Against LLM Jailbreaks and Prompt Injections** (Nasr et al., Anthropic / Google DeepMind / OpenAI / ETH / Northeastern). Shows current defenses, evaluated only against static or weak attacks, collapse under strong adaptive attacks; a field-wide evaluation critique.
- **Breaking the Lethal Trifecta: Secure Agentic Computing via Causal Isolation Architecture** (Tsao, Notion — industry talk, no PDF). Splits "reads untrusted input / sees secrets / talks outbound" across isolated components with a rule-of-two release judge; reports ~0% secure-path leakage with high utility.

### ML backdoor detection (general, not LLM-specific)
- **Unveiling the Pitfalls of Data-Free Backdoor Detection Against Pre-Trained Models** (Zhao et al., Xi'an Jiaotong / Shandong / Zhejiang / CISPA). First large-scale (30K+ models) study; finds existing data-free detectors fail on pre-trained models ("false sense of security") and proposes *convergence speed* as a new side-channel signal.

### AI for security / autonomous cyber reasoning
- **SoK: DARPA's AI Cyber Challenge (AIxCC): Competition Design, Architectures, and Lessons Learned** (Zhang et al., Georgia Tech / Microsoft / Texas A&M / SIFT / Kudu Dynamics). Systematization of the AIxCC cyber-reasoning-system ecosystem.
- **OSS-CRS: Liberating AIxCC Cyber Reasoning Systems for Real-World Open-Source Security** (Chin et al., Georgia Tech / Microsoft — WOOT '26). Locally deployable, budget-aware framework porting components from every AIxCC finalist; using ATLANTIS it found 7 previously unknown bugs.

### Kernel / systems memory safety & isolation
- **Static Detection of TOCTOU Bugs Caused by Kernel Races (KERAT)** (Han et al., Beihang). First systematic static approach for race-induced kernel TOCTOU bugs via atomicity-rule mining.
- **SafeFFI: Efficient Sanitization at the Boundary Between Safe and Unsafe Code in Rust** (Braunsdorf et al., LMU Munich / Fraunhofer). Moves sanitizer checks to the safe/unsafe boundary; ~2.01× compile overhead vs >5.91×, up to 79.63% fewer checks.
- **DMGuard: Safeguarding Kernels from Physical-Page Use-After-Free** (Kim et al., SNU). First runtime mitigation for physical-page UAF across CPU/GPU/IOMMU translation domains.
- **kSFS: Repurposing a Microkernel-like Interface for Fast and Secure In-Kernel Linux File Systems** (Peng & Fonseca, Purdue). Reuses FUSE as a secure boundary and generalizes WebAssembly to kernel space for sandboxed file systems.
- **Secpoline: A Scalable Approach to Build Secure In-Process Syscall Interposers** (Sturm et al., KU Leuven / Ericsson). Isolated in-process monitors with a meta-monitor design and self-contained in-process sandbox.
- **CoKeMon: Configurable Kernel Monitoring by Decoupling Isolation** (Thorens & Shinde, ETH Zurich). Decouples isolation enforcement from monitor management on Arm; ~300 LoC firmware + ~500 LoC kernel, 0–13% overhead.
- **HyperAudit: User-Transparent, Highly Efficient System Auditing for Cloud Platforms** (Zhang et al., Beihang / PKU / Southeast). Hypervisor-assisted log collector isolated from the guest kernel.
- **Khost: KVM-based Near-Native MCU Firmware Rehosting** (Wang et al., Fudan). Extends KVM for near-native MCU rehosting; 90–98.5% overhead reduction vs QEMU, enabling fuzzing of real firmware.

### Hardware, side channels & trusted execution
- **UncoreBleed: AEX-Free, High-Resolution, Low-Noise Side-Channel Attacks on SGX** (Chen et al., SCUT / UWA / Clemson / Shandong / Southeast). Overturns the long-held belief that SGX suppresses PMCs; uses uncore mesh-to-memory PMCs for 64B-granularity address monitoring.
- **Memclave: Secure In-Memory Enclave for Untrusted Hosts** (Choudhari et al., CISPA / TU Dortmund). Software-only code integrity + data confidentiality for commodity Processing-in-Memory (UPMEM) without hardware changes.

### Cryptography
- **Vroom: Accelerating (Almost All) Number-Theoretic Cryptography Using Vectorization and RNS** (Langowski et al., MIT). Vectorized constant-time modular multiplication; RSA-4096 verify 4.0× over OpenSSL, BLS verify 4.05× over blst.
- **BatchBoot: Fast Batched Bootstrapping for TFHE** (Li et al., Ant Group / Shanxi / CAS). Improves batched TFHE bootstrapping amortization.
- **SMASH: Scalable Maliciously Secure Hybrid MPC for Privacy-Preserving LLMs** (Lv et al., CAS / MPI-SP / CSIRO Data61 / ECNU). Malicious-secure MPC framework tailored to private LLM inference.

### Network protocols & censorship
- **Technical Analysis of the Geedge Networks Firewall Source Code Leak** (Ablove et al., Michigan / GFW Report / Paderborn / UMass / Colorado). Analyzes 100K+ leaked internal documents from a Chinese DPI vendor tied to the Great Firewall (the Tiangou Secure Gateway).
- **Hop: A Modern Transport and Remote Access Protocol** (Flammarion et al., Stanford / Georgia Tech). A ground-up SSH replacement with modern crypto, delegation, TLS/ACME-style host identity, roaming.

---

## Answers to the specific questions

### 1. Top 3 trends across all papers and areas
1. **LLM/agent security is now the center of gravity** (~12 of 29 items), split across offense (data-poisoning backdoors, spear phishing, prompt injection in real apps) and defense. The clear methodological shift on the defense side is *away from input/trigger detection* toward **causal, behavioral, and runtime-isolation** approaches (AttriGuard's causal attribution, Kintsugi's syscall-policy containment, Tsao's causal isolation, Patcher/Lethe repairing the model itself).
2. **AI applied to systems security / autonomous cyber reasoning.** The AIxCC ecosystem shows up three times (SoK AIxCC, WOOT OSS-CRS, and Kintsugi using LLMs to synthesize patches), signaling a durable line where LLMs *find and fix* vulnerabilities rather than only being the target.
3. **A memory-safety / isolation renaissance in the kernel and hardware layers**, running in parallel with a strong **"prior defenses give a false sense of security" debunking streak**. Systems papers cluster on Rust FFI safety, physical-page UAF, sandboxed file systems, syscall interposition, and kernel monitoring; meanwhile UncoreBleed overturns the SGX-PMC assumption, Zhao et al. show data-free backdoor detectors fail on pre-trained models, and Nasr et al. show LLM defenses fail under adaptive attacks.

### 2. Which won best paper?
This cannot be determined from the PDFs — camera-ready copies don't carry award badges, and the USENIX session pages don't expose an award flag that was fetchable here (the presentation pages sit behind a bot challenge). So I can't confirm an official winner.

My prediction for the most award-likely paper is **"The Attacker Moves Second" (Nasr et al.)**: it's a cross-institution collaboration (Anthropic, Google DeepMind, OpenAI, ETH) that reframes how an entire subfield must be evaluated, which is exactly the profile USENIX Distinguished Papers tend to fit. The strongest *real-world-impact* alternative is the **Geedge/Great Firewall source-leak analysis (Ablove et al.)**.

### 3. Most creative name
**CordyCeps (Covert Control Attacks on LLMs).** The name references the parasitic fungus that hijacks its host's behavior — a precise metaphor for "covert control" — and the paper leans into it: the demonstrated poison literally encodes a command as a *fact about Cordyceps*. Runner-up: **Lethe** (the mythological river of forgetfulness, used for a method that makes a model "forget" its backdoor via knowledge dilution), and **Kintsugi** (repairing pottery with gold → patching vulnerabilities).

### 4. Worst / try-hard "creative" name
**Vroom** for a number-theoretic cryptography accelerator: an engine/onomatopoeia gag bolted onto modular-arithmetic vectorization is a stretch that doesn't connect to the actual contribution. Honorable (dis)mentions: **UncoreBleed**, which chases the tired `-Bleed` (Heartbleed) suffix trend, and the cluster of interchangeable `*Guard`/`*Sentinel` names (**AttriGuard, DMGuard, DualSentinel**) that read as generated rather than designed.

### 5. What can we extrapolate from the LLM-backdoor papers?
Taken together (CordyCeps, "Aggregator Cheats," Lethe, Patcher, and the pre-trained-model detection SoK-style study):
- **Triggers are disappearing.** The frontier is *triggerless/semantic* backdoors — instructions hidden in ordinary-looking facts (CordyCeps) — which nullifies perplexity/outlier/trigger-reversal defenses that assume a rare token or fixed phrase.
- **Attackers no longer need data.** Data-free attacks work by reconstructing samples from gradients (federated aggregator) or operating purely on parameters. The attack surface is moving *up the supply chain* to outsourced fine-tuning, model hubs, and FL aggregation — places defenders don't inspect.
- **The most dangerous class is the jailbreak backdoor**, where the payload is "disable safety alignment" rather than a fixed output — harder to detect because normal refusals still look normal.
- **Attackers currently hold the advantage:** near-100% ASR with tiny poison fractions, surviving existing defenses. Defenses are converging on *low-information, practical* repair (single-failure-case patching, knowledge dilution/model merging) and on *new side channels* (convergence speed), but detection alone gives a "false sense of security."
- **Net extrapolation:** durable defense will have to shift from trigger detection to **pipeline/provenance integrity plus runtime behavioral/causal verification** — the same causal-isolation direction the prompt-injection and agent-security papers are independently arriving at.

### 6. Most impressive findings / contributions
**Systems security**
- **Geedge/Great Firewall leak analysis (Ablove et al.)** — rare, high-consequence visibility into a production nation-state DPI platform from 100K+ leaked artifacts.
- **UncoreBleed (Chen et al.)** — overturns a long-standing assumption that SGX suppresses performance counters, opening a low-noise, 64B-granularity side channel.
- **Vroom (Langowski et al.)** — concrete, deployable ~4× speedups over OpenSSL/blst for RSA and BLS on commodity CPUs, no custom hardware.

**LLM defense**
- **The Attacker Moves Second (Nasr et al.)** — most impactful defensively: demonstrates that headline jailbreak/prompt-injection defenses evaporate under adaptive attacks, forcing a change in evaluation standards.
- **AttriGuard (He et al.)** and **Tsao's Causal Isolation** — the most promising *architectural* direction (causal attribution / trifecta isolation) rather than another classifier.

**LLM offense**
- **Personalized phishing study (Czybik et al.)** — a 7,700-person field experiment showing ~3× click rate at ~$0.03/email is the most striking real-world quantification of LLM-enabled harm.
- **CordyCeps (Shao et al.)** — the most conceptually novel attack: teaching a model a reusable covert encode/decode scheme instead of a fixed trigger.
- **Resume-screening prompt injection (Zhang et al.)** — first prevalence measurement of prompt injection in a deployed application at ~200K-resume scale.
