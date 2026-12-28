# Domain 1: AI Fundamentals and Literacy

## 1.1.1 Core concepts

- **Algorithm:** procedure for finding patterns
- **Training:** running the algorithm over historical examples
- **Model:** the result, a set of learned values
- **Inference:** applying the model to new input to produce a prediction
- Training happens in cycles. Inference happens continuously in use.

## 1.1.2 AI, ML and generative AI

| Term | Meaning | Output |
| --- | --- | --- |
| AI | Any system doing tasks associated with human intelligence | Varies |
| ML | AI that learns patterns from data instead of fixed rules | Score, label, forecast, ranking |
| Generative AI | ML built on foundation models | New text, images, code |

## 1.1.3 Structured and unstructured data

- **Structured:** defined fields (tables, time series). Suits scoring, forecasting, classification.
- **Unstructured:** no fixed shape (documents, images, audio). Holds most organizational knowledge. Generative AI makes it usable at scale.

## 1.1.4 Why data quality matters

Poor data does not cause visible failure. The model still returns confident, possibly wrong outputs.

| Dimension | Question |
| --- | --- |
| Completeness | Are gaps random or concentrated where the business cares? |
| Consistency | Is one real thing recorded differently across systems? |
| Currency | Do records reflect the current process? |
| Representativeness | Does the data match the population served? |

## 1.1.5 Training on historical data

- A model learns what happened in the past, including past errors and bias.
- It improves through new training cycles on newer, better data.

## 1.1.6 ISO standards

| Standard | Covers |
| --- | --- |
| ISO/IEC 23053 | Common framework and terminology for ML-based AI systems |
| ISO/IEC 42001 | Requirements for an AI management system (governance) |

## 1.2.1 Rules or AI

| Use rules when | Use AI when |
| --- | --- |
| Logic is known and can be written down | Too many variables to write down |
| Decisions must be identical and auditable | Inputs are unstructured |
| Conditions are stable | Relationships shift with behavior |

## 1.2.2 AI agents

An assistant answers. An agent completes an action.

- **Autonomy:** breaks a goal into steps and works through them
- **Tool use:** calls APIs to act in other systems
- **Orchestration:** coordinates model, data and applications
- **Agent-to-agent:** specialized agents split work, often with one directing

## 1.2.3 Monitoring and drift

Monitoring compares live behavior to a baseline and alerts on deviation.

| Drift type | What changes |
| --- | --- |
| Data | Live inputs differ from training data |
| Quality | Accuracy against known answers falls (most direct measure) |
| Bias | Behavior across groups changes |
| Feature attribution | Which inputs drive decisions changes |

## 1.2.4 Classifying tools and shadow AI

- Shadow AI is unreviewed tool use. It is rarely malicious. The main risk is losing confidential data.
- Publish a current list: **approved**, **blocked**, **under evaluation**.
- When blocking, give the reason and an approved alternative.

## 1.3.1 Prompt engineering

- Be specific about the task and output.
- Supply context the model lacks.
- Show examples when format matters.
- Iterate deliberately.

## 1.3.2 Tokens and context windows

- **Token:** unit of text a model processes. Not the same as a word.
- **Context window:** everything considered at once, including prompt, documents, history and response.
- Longer inputs and outputs cost more, and the cost recurs.

## 1.3.3 RAG and fine-tuning

|  | RAG | Fine-tuning |
| --- | --- | --- |
| What it does | Retrieves curated content and supplies it with the prompt | Adjusts the model with labeled examples |
| Use for | Knowledge: current or organization-specific facts | Behavior: tone, style, format |

# Domain 2: AI Strategy and Business Value Creation

## 2.1.1 Use cases by function \[Expand\]

Start from the business outcome, then name the mechanism: capability, how it changes the work, measured result.

| Function | Example use | Outcome measure |
| --- | --- | --- |
| Customer operations | Agent-assist answers, call summaries | Handle time, first-contact resolution |
| Sales and marketing | Lead scoring, content drafting | Conversion rate, campaign cycle time |
| Research and development | Literature summaries, design options | Time to prototype |
| Software development | Code suggestions, test generation | Lead time, defect rate |

High impact work is repetitive, high-volume or judgment-heavy, so small gains compound.

## 2.1.2 Build, buy or partner \[Expand\]

| Path | Fits when | Cost of choosing it |
| --- | --- | --- |
| Build (SageMaker AI) | The model or logic is the differentiator | Time, money, skills |
| Buy (Amazon Bedrock, Amazon Quick, AWS Marketplace) | Speed matters and it is not the differentiator | Less control and uniqueness |
| Partner | You lack expertise, such as regulatory depth | Dependence on the partner |

Weigh budget, timeline, internal capability, vendor proposals and compliance. For vendor proposals, check data use and ownership terms, compliance evidence, total cost, integration effort, exit path and proof on your own data.

## 2.1.3 Scale, pause or terminate

| Criterion | Question |
| --- | --- |
| Business value | What does it improve? |
| Feasibility | Can we deliver it? |
| Sustainability | Can we run and fund it long term? |
| Strategic alignment | Does it move us where we want to go? |

- **Scale:** proving value and fit
- **Pause:** stalled by a fixable gap, such as data quality
- **Terminate:** review shows it will not pay off

## 2.1.4 When AI is not the answer

- Rules are stable and can be written down
- Data is missing or unusable
- Exact, fully explainable results are required
- Volume is too low to repay the cost
- The real problem is a broken process

## 2.1.5 Transitioning processes or platforms

- **Continuity:** run old and new in parallel where interruption is unacceptable
- **Cost:** include one-time migration, which is easy to underestimate
- **Data readiness:** migration exposes data problems
- **Performance:** the new solution must at least match the old

## 2.2.1 KPIs \[Expand\]

| Benefit | Example KPIs |
| --- | --- |
| Tangible | Cost per transaction, revenue per rep, cycle time, error rate |
| Intangible | Customer satisfaction, employee productivity and satisfaction |

## 2.2.2 Baselines

Measure the current state before AI touches the process, using the same method you will use afterward.

## 2.2.3 ROI \[Expand\]

**ROI = (total benefit - total cost) / total cost**

**Worked example (illustrative numbers):** 10 minutes saved on 2,000 cases a month is about 4,000 hours a year. At $50 an hour that is $200,000. If year-one cost is $125,000, ROI is 60%.

| Commonly missed cost | Common benefit error |
| --- | --- |
| Monitoring, retraining, maintenance, human review, training, migration | Counting a whole revenue change as AI's doing |

## 2.2.4 Leading and lagging indicators

- **Lagging:** final outcome, months after launch
- **Leading:** early predictor, such as adoption, quality trend and delivery milestones

## 2.2.5 Cost controls and pricing \[Expand\]

| Pricing model | You pay for | Control lever |
| --- | --- | --- |
| Consumption-based | Usage, such as tokens processed | Shorter prompts, right-sized model, usage limits |
| Instance-based | Running compute capacity | Turn off idle capacity, right-size, commitments |
| Seat-based | Licensed users | Assign seats to real users, reclaim unused |

- **AWS Pricing Calculator:** estimate before committing
- **AWS Cost Explorer:** analyze actual spend
- **Savings Plans:** lower rates for a usage commitment

## 2.3.1 Competitive landscape \[New\]

- What are rivals doing, and is it changing customer expectations?
- Where could AI give you an edge in cost, speed or experience?
- What is the cost of waiting?

| Posture | Fits when |
| --- | --- |
| Lead | AI could reshape the basis of competition and you can absorb risk |
| Fast follow | Value is proven elsewhere and you can adopt quickly |
| Selective | AI matters in only a few areas of your business |

## 2.3.2 Business model transformation \[New\]

- **Improve:** do current work cheaper or faster
- **Extend:** add AI features or services to current offerings
- **Transform:** change how value is created or charged, such as selling outcomes or personalized subscriptions

## 2.3.3 Sustainable advantage \[New\]

A model anyone can buy is rarely an advantage by itself. Durable sources include:

- Proprietary, high-quality data
- AI built into workflows that are hard to copy
- Feedback loops: use creates data, which improves the product
- Workforce skill and speed of adoption

Operational improvements (speed, consistency, scale) matter but can be matched.

## 2.3.4 Investment levels \[Expand\]

|  | Rivals moving fast | Rivals moving slowly |
| --- | --- | --- |
| **Mature industry adoption** | Invest to close the gap on proven uses | Invest steadily in proven uses |
| **Early industry adoption** | Run focused pilots and scale winners quickly | Experiment at low cost and learn |

This grid is a study heuristic, not an AWS framework.

# Domain 3: AI Governance and Responsible AI Leadership

## 3.1.1 Responsible AI dimensions \[Expand\]

| Dimension | Question it asks |
| --- | --- |
| Fairness | How are different groups affected? |
| Explainability | Can we say why this output happened? |
| Privacy and security | Is data obtained, used and protected properly? |
| Safety | Are harmful output and misuse prevented? |
| Controllability | Can we monitor, steer and stop the system? |
| Veracity and robustness | Is it correct, including on unexpected input? |
| Governance | Are roles, policies and accountability in place? |
| Transparency | Can stakeholders make informed choices about using it? |

## 3.1.2 Tradeoffs

1. Name the principles in tension, specifically, with stakeholders.
2. Weigh the gains. Context decides what is non-negotiable, such as law or physical safety.
3. Seek an added safeguard before abandoning the model or the AI.

## 3.1.3 Governance by design

- Bring responsible AI in at planning, when changes are cheapest.
- Revisit at each stage: data, build, test, launch, operate.

## 3.1.4 Human oversight and safeguards

| Situation | Oversight |
| --- | --- |
| Low stakes, high confidence | AI acts alone |
| High impact on rights, health, safety or finances | Human in the loop |
| Low confidence score | Route to a human |

- **Hallucination detection:** check the answer is grounded in its sources
- **Guardrails:** filters on model input and output
- **Escalation criteria:** stated conditions for handoff, such as low confidence, high value or sensitive topic

## 3.2.1 Governance structures

- **Business leads:** know the intended outcome
- **Technical experts:** know what the system can and cannot do
- **Legal and compliance:** know obligations and risks
- Each decision has a named owner with matching authority.
- Review depth is proportionate to risk.

## 3.2.2 Regulatory compliance

- Existing obligations apply to automated decisions.
- Personal data stays personal in training, retrieval and prompts.
- Disclose automated decisions and offer human review where required.
- Build evidence capture into the system.

## 3.2.3 Access, security and shared responsibility \[Expand\]

- Least privilege. The AI respects the asking user's own permissions.
- Encrypt in storage and transit, mask sensitive fields, log access.

**AWS shared responsibility model**

| AWS: security **of** the cloud | Customer: security **in** the cloud |
| --- | --- |
| Facilities, hardware, network, managed service infrastructure | Data, access permissions, configuration, how the AI is used |

The split moves with the service. More managed services shift more work to AWS, but your data and access decisions remain yours.

## 3.2.4 Risk classification

Classify by likelihood and severity. Controls rise with risk.

| Factor that raises risk | Question |
| --- | --- |
| Consequence to people | Who is harmed if wrong? |
| Autonomy | Does it recommend or act? |
| Regulatory exposure | Is the domain regulated? |
| Reversibility and reach | How hard to undo, and how many affected? |

Reclassify across the lifecycle.

## 3.3.1 Controls and monitoring

A control needs three parts: **a measurement**, **a threshold** and **a named person** who receives the alert and can act.

- **Amazon Bedrock:** safeguards filter harmful content, deny topics, mask sensitive data and check grounding
- **Amazon SageMaker AI:** monitors a deployed model against its training baseline

## 3.3.2 Bias across the lifecycle \[Expand\]

| Stage | How bias enters |
| --- | --- |
| Problem framing | The target is a poor proxy for the goal |
| Data collection | Groups are missing or underrepresented |
| Labeling | Past or labeler judgments are biased |
| Training and evaluation | Averages hide poor results for a group |
| Deployment | System is used on a different population |
| Operation | Feedback loops reinforce earlier outputs |

How people act on outputs matters. Monitor for bias drift after launch.

## 3.3.3 Harmful content and IP

- Harmful content can arise from ordinary use or deliberate attempts.
- **Inputs:** confidential material and vendor terms
- **Outputs:** rights are not automatically yours or free to use
- Give input guidance, review terms and involve legal counsel before publishing or licensing output.

## 3.3.4 Reliability risks

| Risk | Sign | Response |
| --- | --- | --- |
| Hallucination | A single confident, unsupported answer | Grounding checks, human review |
| Data quality degradation | Inputs become bad or incomplete | Input validation |
| Model drift | Gradual performance decline | Monitoring, then update |

# Domain 4: Business Readiness, Leadership, and AI Transformation

## 4.1.1 Readiness dimensions

Readiness asks whether prerequisites are in place. Maturity asks how far along you are.

- **Leadership alignment:** executive buy-in
- **Data quality**
- **Cultural preparedness:** openness to AI-augmented work
- **Technical infrastructure**
- **Governance frameworks**

## 4.1.2 Maturity models

| Stage | What you see |
| --- | --- |
| Envision | Exploring possibilities, no production workloads |
| Experiment | Pilots running, success measured by learning |
| Launch | Pilots move to production with a repeatable process |
| Scale | AI across functions with governance and talent pipelines |

## 4.1.3 Capability gaps

| Category | Example gaps |
| --- | --- |
| People | Skills, headcount, champions |
| Process | Unclear ownership, no repeatable deployment |
| Technology | Weak pipelines, insufficient compute |
| Governance | No risk framework or policy |

The AWS Cloud Adoption Framework views adoption through six perspectives: business, people, governance, platform, security and operations.

## 4.1.4 Prioritizing investment

- Fix blockers first (prerequisite sequencing).
- Tie each investment to a business objective.
- Aim each at reaching the next stage.

## 4.2.1 Data readiness and silos

- **Quality:** accurate, complete, consistent, timely
- **Accessibility:** right people and systems can reach it
- **Integration:** sources combine meaningfully

Silos mean one entity looks different in each system, cross-function use cases cannot be built, and teams hold competing sources of truth.

## 4.2.2 Strategy, ownership and sharing

- Each data domain has an accountable owner.
- Teams agree how data moves, with terms of use and protection set up front.

## 4.2.3 Infrastructure

- Can it handle the workload?
- Can data get where it is needed?
- Can it be operated once live?
- Can it scale if it works?

## 4.3.1 Sponsors and champions

| Role | Provides |
| --- | --- |
| Executive sponsor | Budget that survives reprioritization, authority to settle disputes |
| Champion | Local credibility and momentum within a function |

## 4.3.2 Cross-functional teams

- Include business, technical, legal and compliance expertise.
- Assign accountability for outcomes, data, risk and operations.

## 4.3.3 Workforce communication \[New\]

| Topic | Say |
| --- | --- |
| Timeline | What changes, when, and what is undecided |
| Outcomes | What success looks like and the tool's limits |
| Roles | Which tasks change, what support is offered |

Start early, repeat often, use two-way channels, and have leaders and champions deliver it.

## 4.3.4 Cultural barriers \[New\]

| Barrier | What you see | Leadership response |
| --- | --- | --- |
| Risk aversion | Pilots never get approved | Small, bounded experiments with clear limits |
| Resistance to change | Tool deployed but unused | Involve users early, use champions |
| Fear of failure | Only safe, low-value ideas | Treat learning as a valid pilot result |

## 4.3.5 Workforce development \[New\]

| Approach | Best for |
| --- | --- |
| AI literacy training | A shared baseline for everyone |
| Role-based training | Skills specific to a job |
| Responsible AI training | Safe and appropriate use |
| Hackathons | Generating ideas and engagement |
| Proof of concept | Testing feasibility on a real problem |

AWS Training and Certification and AWS Skill Builder support these.

## 4.3.6 Role transition \[New\]

- **AI handles:** volume, pattern finding, first drafts, routine steps
- **People handle:** critical thinking, empathy, creativity, judgment, accountability
- Move roles toward oversight, exception handling and collaboration, with training and a clear path.

## 4.4.1 Phased transformation

Envision, experiment, launch, scale. Each phase has entry criteria and informs the next, and you iterate. The Cloud Adoption Framework uses different phase names (envision, align, launch, scale), so read the question's context.

## 4.4.2 Quick wins to enterprise scale \[New\]

- Pick a first win that is visible, feasible, low risk and measurable.
- Reuse its components, data work and lessons.
- Expand to related uses, then other functions.

## 4.4.3 Centers of excellence \[Expand\]

A COE is a cross-functional group that sets standards and helps teams deliver.

- Shares patterns, tools and lessons
- Supports governance and training
- Often starts centralized, then moves toward a hub with skilled teams in each function

## 4.4.4 Feedback and success metrics \[New\]

- Collect user feedback and report errors through an easy channel.
- Track adoption, quality, business KPIs and cost.
- Review on a schedule, with authority to scale, pause or stop.

## 4.4.5 Pilot to production \[New\]

| Area | Needed before production |
| --- | --- |
| Ownership | Named business and operational owners |
| Quality | Acceptance thresholds met on realistic data |
| Governance | Risk review, oversight, compliance evidence |
| Operations | Monitoring, support, incident response, rollback |
| Data and security | Automated pipelines, access controls |
| People and money | Trained users, funded run costs |

## 4.4.6 Continuity and performance at scale \[New\]

- Load, latency and cost at full volume
- Fallback to a manual or previous process
- Data that differs across regions or departments
- Support and training capacity
- Vendor dependency

Roll out in waves and check results before each wave.

# Final review

## In-scope AWS services

| Service or concept | Know it as |
| --- | --- |
| Amazon Bedrock | Managed generative AI on foundation models |
| Amazon SageMaker AI | Build, train, deploy and monitor custom ML |
| Amazon Quick | Business assistant for chat, dashboards, research and automation |
| AWS Cloud Adoption Framework | Structured adoption guidance, six perspectives |
| Shared responsibility model | Who secures what |
| AWS Marketplace | Third-party solutions |
| AWS Pricing Calculator | Estimate cost |
| AWS Cost Explorer | Analyze actual cost |
| Pricing structures | Consumption, instance and seat based |

Lake Formation, DataZone and Glue from your notes are not on the in-scope list. Know the data concepts rather than their features.

## Decision rules

- Start from the business outcome.
- Use rules when rules are enough.
- Try prompting before customizing.
- Knowledge problem: RAG. Behavior problem: fine-tuning.
- Measure a baseline before launch.
- Scale what proves value, pause what is fixably blocked, terminate what will not pay off.
- Match governance and oversight to risk.
- Add safeguards before abandoning a useful system.
- Every control has a measure, a threshold and an owner.
- People problems need leadership and communication, not only tools.

## Practice questions

These are original practice items, not real exam questions.

1. A company wants an assistant to answer from policies that change monthly. Which approach fits? A) Fine-tuning B) RAG C) A larger model D) Training from scratch
2. Which TWO should exist before an AI solution launches so its value can be shown? A) A baseline B) Defined KPIs C) A custom model D) A hackathon E) An agent
3. A pilot meets accuracy targets, but staff do not use it. What is the best next step? A) Retrain the model B) Terminate it C) Find the adoption barriers with users D) Buy more compute
4. Which TWO factors raise an AI use's risk classification? A) It acts without approval B) Errors are hard to reverse C) It uses a managed service D) It has a small context window E) It has an executive sponsor
5. A firm needs a common capability fast and it is not a differentiator. Which choice fits? A) Build B) Buy C) Wait for maturity D) Train a foundation model
6. A loan model's approval rates shift between groups months after launch. What should have been in place? A) Bias drift monitoring with an owner B) A bigger context window C) A prompt library D) Seat-based pricing

**Answers**

1. **B.** Changing facts call for retrieval.
2. **A and B.** Value needs a measure and a starting point.
3. **C.** Low adoption is a leading indicator to diagnose first.
4. **A and B.** Autonomy and irreversibility raise risk.
5. **B.** Speed matters and ownership adds little.
6. **A.** Fairness is monitored after launch.

## Glossary

| Term | Definition |
| --- | --- |
| Foundation model | Large model trained on broad data, adaptable to many tasks |
| Hallucination | Output not grounded in fact |
| Guardrail | Control on model input or output |
| Drift | Change in data or performance over time |
| Shadow AI | Unreviewed tool use |
| COE | Center of excellence |
| KPI | Key performance indicator |
| ROI | Return on investment |

# Sources

Domain weights, skill numbers, exam format and in-scope services come from the AWS exam guide. Explanations combine your notes with general knowledge; examples, traps and questions are study aids. Check the live guide before scheduling.

- [AIB-C01 exam guide (PDF)](https://docs.aws.amazon.com/pdfs/aws-certification/latest/ai-business-strategist-01/ai-business-strategist-01.pdf)
- [Domain 2 skills](https://docs.aws.amazon.com/aws-certification/latest/ai-business-strategist-01/ai-business-strategist-01-domain2.html)
- [Domain 4 skills](https://docs.aws.amazon.com/aws-certification/latest/ai-business-strategist-01/ai-business-strategist-01-domain4.html)
