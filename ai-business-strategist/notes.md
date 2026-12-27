# AWS Certified AI Business Strategist
 
## Domain 1: AI Fundamentals & Literacy
 
### AWS AI Services
 
- **Amazon Bedrock:** managed service for building generative AI applications on foundation models, with capabilities to ground responses with your own content, customize a model, and apply safeguards
- **Amazon SageMaker AI:** managed service for the custom machine learning lifecycle: data preparation, training, deploying, and monitoring
- **Amazon Quick:** business assistant experience that allows users to work with organizational data through natural language chat, dashboards, analytics, research, and automated workflows
 
Notes:
 
- Bedrock and Quick allow a business to use capable AI without training a model.
- SageMaker is where a team builds and trains a model.
 
### Core Terms
 
- **Algorithm** is the procedure for finding patterns.
- **Training** is the process of running the procedure over historical examples.
- **The model** is the result, a set of learned values capturing patterns.
- **Inference** is using the model on new input to predict a result.
- Training happens in defined cycles and can be repeated as new data accumulates.
 
- Inference happens continuously as the system is used.
 
**Training**
 
```
Historic Data  -->  Training  -->  Model
```
 
**Inference**
 
```
New Input  -->  Model  -->  Prediction
```
 
### AI vs ML vs Generative AI
 
- **AI** is the whole space of systems that perform tasks associated with human intelligence.
- **Machine Learning** is a type of AI that covers systems that <u>learn patterns from data</u> rather than following pre-defined rules.
- **Generative AI** is a type of ML that builds on foundation models trained on large, diverse data and can produce results for many use cases. It is used to create new content.
 
```
+-----------------------------+
| AI                          |
|  +-----------------------+  |
|  | Machine Learning      |  |
|  |  +-----------------+  |  |
|  |  | Gen AI          |  |  |
|  |  +-----------------+  |  |
|  +-----------------------+  |
+-----------------------------+
```
 
#### Scores or Sorts
 
- Output is a number, label, or ranking
- Risk score, category, or recommended order for products you already sell
- This is machine learning.
 
#### Creates Something New
 
- Output is new content
- Image, passage of text
- This is generative AI
 
**Caution:** Some things "generate" a recommendation but are still ML because they rank or score items that already exist. Look at the output, not the word used to describe it.
 
### Data Types
 
**Structured Data** → Organized into a predictable shape with defined fields and consistent types
 
- Relational and other DBs / tabular data / time series
- Suits use cases that score, forecast, or classify
 
**Unstructured Data** → Has no predefined shape / no specific structure
 
- Documents, images, recordings
- Most organizational knowledge sits here
- Gen AI makes it usable at scale
 
When a proposal names a use case, first question the type of data it depends on and if the organization has it in a usable state.
 
### Data Quality
 
- The part that fails quietly
- A model trained on incomplete, inconsistent, or out-of-date records will still return confident outputs (that may be incorrect).
 
- **Completeness** → Missing data forces a model to learn from partial evidence. Consider if gaps are random or concentrated in one area. Does the business care about the area where data is missing?
- **Consistency** → Is the same real thing recorded differently across systems? For example, a customer captured under two identifiers.
- **Currency** → Records that describe a process an organization has changed will be confidently wrong in the direction of the old process.
- **Representativeness** → Does the data accurately represent the part of the population that the system will serve? Data quality can become a fairness problem.
 
### Standards
 
- **ISO/IEC 23053** provides a common framework and terminology for describing ML systems.
- **ISO/IEC 42001** specifies requirements for establishing, implementing, maintaining, and continually improving an AI management system in an organization. Recognized structure for how AI is governed.
 
### Rule-Based Automation vs AI
 
**A rule fits when:**
 
- The logic is known and can be written out
- Every decision must be identical and auditable based on the rule
 
**AI fits when:**
 
- Pattern involves too many variables to write down
- Inputs are unstructured
- Relationships shift as behavior changes
 
Using AI where a rule would do adds cost, monitoring obligation, and makes a decision harder to explain.
 
Using rules for genuinely complex patterns produces a long list of exceptions no one can maintain and accuracy that never improves.
 
### AI Agents
 
An agent is an application that uses a foundation model to interpret a request, and plan/execute steps to fulfill the request.
 
- **Autonomy:** agent breaks a goal down into steps, then works through them without waiting on a person to direct them.
- **Tool Use:** agents use API calls and services to take actions in other systems.
- **Orchestration:** agents coordinate between the model, enterprise data, and applications to complete a task.
 
- **Agent-to-Agent Communication:** complex tasks can be split between specialized agents, typically with one agent directing the others.
 
A conversational assistant answers. An agent completes an action itself.
 
### Monitoring AI Solutions
 
Over time data shifts from what the model was trained on. This can result in confident outputs that are progressively less correct.
 
Monitoring works by comparison. Live inputs and outputs are compared to a baseline. Deviations raise an alert.
 
- **Drift in incoming data** → Live input shifts from training data
- **Drift in output quality** → The model's accuracy against known correct answers declines. Most direct measure.
- **Drift in bias** → Behavior across groups changes. Fairness is a monitored property, not a one-time sign-off.
- **Drift in factors that carry the decision** → Relative influence of different inputs shifts.
 
★ **An AI initiative carries an ongoing operating commitment. A business case that only funds the build is incomplete.**
 
### Classifying AI Tools and Managing Shadow AI
 
- **Shadow AI** is the use of tools the organization has not reviewed or approved.
  - Rarely malicious; users are just trying to find ways to get work done
  - Risks: loss of confidential data
- A transparent classification answers the question before it is asked: Approved, Blocked, Under Evaluation.
- When rejecting an AI tool, stating the reason is important. Include information on acceptable alternatives.
- It must be easy to find the current list, as a stale list is functionally the same as no list.
 
### Prompt Engineering Basics
 
- **Prompt** → Input that guides the model
  - Includes the task, context, output examples, and material to work from
- **Prompt Engineering** → Practice of designing and refining the prompt input
 
Guidelines:
 
- Be specific about the tasks and output
- Supply context the model does not have
- Show examples of when the format matters
- Iterate deliberately
 
Try prompt design first. This is the fastest and cheapest way to change what you get. This should be done before customizing the model.
 
### Token Limits & Context Windows
 
- **Token** → A sequence of characters that a model treats as a single unit of meaning. Does not equate to a word; can be larger or smaller.
- **Context Window** → The total amount of information the model can consider at once. Includes prompt, documents, conversation history, and the response.
 
**Context window consequences:**
 
- **Performance** → When a use case requires more material than can fit into context: context is truncated, history dropped, and the answer degrades.
- **Cost** → Longer inputs and outputs cost more
  - Unnecessarily long prompt is recurring cost
 
**Symptoms:**
 
- Assistant loses track of information from earlier in a conversation
- Answer cut off without finishing
 
### Model Adaptation
 
**Retrieval Augmented Generation (RAG)**
 
- Adds knowledge by retrieving data from a curated source. Content is supplied to the model along with the prompt.
- RAG is suited to facts that change.
 
**Fine Tuning** → Adjusts the model by using labeled examples
 
- Used when the desired outcome is a change in behavior
 
| Use RAG when: | Use fine tuning when: |
|---|---|
| Answers are out of date | Complaint is about behavior |
| Model needs to know your organization specifics | Facts are right, but tone is wrong |
| Allow the model to look it up | Train the model to respond differently |
 
**Trap:** Fine tuning is more training and feels like the answer to anything wrong. Name the problem before the technique.
 
**One question:** Does the model need new knowledge or behavior changes?
 
- Knowledge → RAG
- Behavior → Fine Tuning
 
---
 
## Domain 2: AI Strategy & Business Value Creation
 
- **Bedrock** → Part of the "buy" path when speed matters more than owning the model
- **SageMaker AI** → Represents the "build" path, where the model itself is the differentiator
- **AWS Marketplace** → Catalog for third-party AI solutions
- **AWS Pricing Calculator** → Tool for cost estimation
 
### High Impact Use Case
 
- Sits where the org does repetitive, high-volume, or judgement-heavy work
- Improvement compounds
- Connects to a business outcome (cost, revenue, speed)
 
**Start from the outcome, not the technology**
 
- Determine business goal and work back to it; an AI tool can help
 
**Name the mechanism, not just the hope**
 
- There is always a mechanism between a capability and an outcome
- e.g. automating a routine task, drafting a document
 
**Look where work is repetitive or high volume**
 
- Functions that run the same process many times tend to be high-impact
- A small gain per transaction multiplies with volume
 
```
AI Capability        -->   Mechanism                    -->   Business Outcome
(What AI does)             (How it changes the outcome)       (What the business measures)
```
 
### Build, Buy, or Partner
 
Having a use case is separate from how to acquire the capability.
 
**Build**
 
- When the advantage lives in the model or logic no one else has
- Keeps intellectual property in-house
- Costs more and takes longer
 
**Buy**
 
- When speed is the advantage
- The capability is valuable but not the differentiator
- Start accumulating usage and learning while deciding
 
**Partner**
 
- Obtain expertise you may not have
- Deep regulatory expertise
 
### AI Portfolio
 
An AI portfolio is a set of bets, not a to-do list. The strategist ranks them and revisits the ranking.
 
**Criteria**
 
- **Business Value** → How this benefits the business
- **Feasibility** → Can the organization deliver it?
- **Sustainability** → Can it be operated and funded long term?
- **Strategic Alignment** → Does it help get the business where it wants to go?
 
**Decisions**
 
- **Scale** → Scale the ones proving value and fit
- **Pause** → Pause ones stalled by a fixable gap (e.g. data quality)
- **Terminate** → Terminate ones that the review shows won't pay off
 
**Recognize that AI isn't always the right choice**
 
- A rules-based approach can be cheaper if the rules are constant and can be written down
 
### Transitioning a Process
 
- **Business Continuity** → Process cannot be interrupted
  - May need to do old and new in parallel
- **Cost Implications** → One-time migration cost
  - Easy to underestimate cost of moving platforms
- **Data Readiness** → Transition often points out data problems
- **Performance Impact** → New solution must perform at least as well as the old one
 
### 2.2 Measure & Demonstrate AI Value
 
- **Amazon Quick** → AI-powered business assistant
- **Cost Explorer** → View and analyze cost of AWS usage
- **Pricing Calculator** → Cost estimation tool
- **Savings Plans** → Pricing option that lowers cost in exchange for a usage commitment
 
Define key performance indicators and capture a baseline before an AI solution is deployed.
 
**Capture KPIs for:**
 
- **Tangible benefits** → Cost, revenue growth
- **Intangible benefits** → Harder to quantify
  - Employee productivity / satisfaction
 
**Baseline** is the documented state of the measure before AI touches the process.
 
### Calculating ROI Honestly
 
- **Cost is often undercounted** → May miss less visible costs like monitoring, retraining, maintenance
- **Benefit is usually overstated** → Two errors recur:
  - Dropping intangible benefits because they are hard to measure
  - Counting an entire revenue or savings change without considering what else changed
 
A baseline tells you a metric changed. Attribution tells you AI caused the change.
 
### Leading and Lagging Indicators
 
- A **lagging indicator** is the final outcome and lands months after launch.
- A **leading indicator** is an early signal that predicts an outcome.
 
Watching leading signals early gives time to pause or terminate before the loss grows.
 
- **Adoption** → Low adoption of the solution predicts a weak outcome.
- **Quality Trend** → Does the model's accuracy/quality hold or improve as real usage accumulates? Declining is an early warning.
- **Delivery Milestones** → Slipping milestones predict a result that arrives late or not at all.
 
Plan cost before committing, using an estimate, not a guess. Goal is to keep spend proportionate to the value KPIs are showing.
 
### Skill Builder 2.3 (Continued)
 
Two forces impact investment level:
 
- **Industry Maturity** → Where AI adoption sits in industry
- **Competitive Advantage** → What rivals are doing
 
---
 
## Domain 3: AI Governance & Responsible AI Leadership
 
- Brings accountability into AI
- Responsible AI is more than a set of guidelines
 
### 3.1
 
- AWS Well-Architected Framework: Responsible AI Lens
 
**8 Dimensions of Responsible AI**
 
- Controllability
- Safety
- Veracity & Robustness
- Governance
- Fairness
- Transparency
- Privacy & Security
- Explainability
 
**Responsible AI** is the discipline of designing, developing, and using AI with a goal of maximizing benefits and minimizing risks.
 
- **Fairness** → Considers the impact on different groups of stakeholders
- **Explainability** → Can someone explain why a particular output happened?
- **Privacy & Security** → Concerning obtaining, using, and managing data appropriately
- **Safety** → Concerns blocking harmful output and misuse
- **Transparency** → Enabling stakeholders to make informed choices
- **Veracity & Robustness** → Concerns about correct outputs for both expected and unexpected inputs
 
### Navigating Trade-Offs
 
**Method:**
 
1. **Stakeholder Dialog:** principles in tension
   - Be specific
   - A scenario defined only as risks has not been diagnosed
2. **Evaluate Gains**
   - Let the context decide which is non-negotiable
   - Regulations, physical safety, etc. may be non-negotiable. Other things may not be.
3. **Seek Creative Solutions**
   - Add an intervention rather than abandon
   - The answer is rarely to discard an accurate model or remove the AI
 
### Governance by Design & Human Oversight
 
- Responsible AI practices enter at the planning stage of a project
- Decisions made early are cheaper to change
- Human oversight is the most important safeguard when the output carries a major consequence
 
**AI without human**
 
- Use for low stakes, high confidence
 
**Human in the loop**
 
- High stakes scenario
- Low impact rights or safety
- Low confidence scores
 
★ Oversight needed when it affects someone's rights, health, safety, finances, etc.
 
### Safeguards
 
- **Hallucination Detection** → Verify that an answer is actually grounded in the source material it should have used.
- **Guardrails** → Configurable controls that filter what goes into and comes out of a model. Enforce a boundary consistently.
- **Escalation Criteria** → Stated conditions under which the case is handed off to a human. E.g. low confidence, high value, flagged as sensitive.
 
### 3.2 AI Governance Structures
 
**Governance Body**
 
- **Cross-Functional Representation**
  - AI decisions cross domains
  - Business leads: know the outcome the initiative is for
  - Technical experts: know what the system can/can't do
  - Legal & compliance: know obligations and risks
- **Clear Accountability**
  - Representation without accountability produces discussion, not decisions
  - For each decision, an identified owner is accountable, with authority to match
 
**Proportionality**
 
- Governance needs to be proportionate
- Reviewing every AI use at the same depth becomes a bottleneck
- Teams work around bottlenecks. Leads to shadow AI
 
### Regulatory Compliance & Data Security
 
- Existing obligations now apply to an automated decision
- Personal data used for training, retrieval, or prompting remains personal
- Disclose a decision was automated
- Provide a route to human review
 
For each AI-enabled process, identify which obligations apply and build evidence generation into the system instead of reconstructing it under audit.
 
**Access Control**
 
- Access follows least privilege
- AI systems must respect the asking user's own permissions
 
**Data Security**
 
- Protected in storage and transit
- Sensitive fields are masked/removed
- Access is logged for auditing
 
### Classifying AI Risk
 
Graph: risk increases along a diagonal as both likelihood and severity increase.
 
| Axis | Low end | High end |
|---|---|---|
| Likelihood | Highly unlikely | Frequent |
| Severity | Very low | Extreme |
 
- Uniform governance is either too heavy for trivial uses or too light for consequential ones. Usually both.
 
**Factors that raise a classification**
 
- Consequence to people
- Autonomy of the action
  - Recommendation of a person carries less risk than an autonomous AI action
- Regulatory exposure → Is this a regulated domain?
- Reversibility and reach → How hard is an incorrect outcome to reverse?
 
Classification runs the lifecycle of the project. Risk level can change.
 
### 3.3 AI Risk Mitigation Strategies
 
- **Bedrock** → Safeguards filter harmful content, deny defined topics, mask sensitive information, and make sure the response is grounded
  - Risk mitigation layer
- **SageMaker AI** → Monitor a deployed model against a baseline captured at training so that quality changes can be detected
 
Notes:
 
- AI risk profile does not settle at launch.
- Defining feature of most AI risk is that in production nothing fails; the system returns confident outputs that keep getting less right.
 
**A control is only real when three parts exist:**
 
1. **Something is measured** → Compared against the training data and known correct answers
2. **A threshold** → Converts a trend into a decision
3. **A named person to get an alert** → Someone accountable and authorized to act
 
### Bias Across the Lifecycle
 
- Bias can occur at any stage in the lifecycle
- Bias drift must be monitored after launch
- A system can be assessed as fair and the fairness can drift over time as the population shifts
- Retraining is not the mitigation
- How people use the output matters
- Bias drift can be amplified by a feedback loop from users
 
### Harmful Content & Intellectual Property Risks
 
**Harmful Content** → Possibility the system generates something damaging. Could be from ordinary use or because someone explicitly tried to elicit it. More of an issue for generative AI.
 
**Intellectual Property**
 
- **What goes in:** your content that you put in may be confidential. May not know the terms of service.
 
- **What comes out:** generated output raises questions about what rights attach to it.
  - Treating output as free to use or automatically owned is a risk
 
**Actions:**
 
- Provide users with clear guidance on what may be entered into tools
- Ensure terms of service are reviewed
- Involve legal counsel where output will be licensed, published, or built into a project
 
### Reliability Risks
 
- **Hallucination** → Output has no grounding in fact
- **Data Quality Degradation** → Inputs to the system get worse. Model continues doing its job with bad or incomplete data.
- **Model Drift** → Gradual decline in performance
  - Relationship between live and training data has changed
 
A single confidently wrong answer points to hallucination.
 
---
 
## Domain 4: Business Readiness, Leadership, and AI Transformation
 
### AWS Services
 
- **AWS Cloud Adoption Framework (AWS CAF)**
  - Structured approach to cloud adoption
  - Six perspectives: business, people, governance, platform, security, operations
- **Well-Architected Framework: Gen AI Lens**
  - Best practices for building Gen AI workloads
- **AWS Prescriptive Guidance**
  - Library of strategies, guides, and patterns that help plan and execute AI transformation
- **AWS Training & Certification**
  - Workforce readiness resources
 
### Readiness
 
Readiness and maturity are separate questions.
 
**Readiness** → Are the prerequisites in place?
 
- **Leadership Alignment** → Executive buy-in on AI
- **Data Quality**
- **Cultural Preparedness** → Workforce is open to AI-augmented work and not threatened by it
- **Technical Infrastructure** → IT resources to support AI workloads
- **Governance Frameworks** → Policies for responsible AI use and risk management
 
### Maturity Stages
 
- **Envision** → Exploring what AI can do. No prod workloads.
- **Experiment** → Pilot workloads running. Success is measured by learning.
- **Launch** → Pilots move to production. Repeatable process for deploying AI.
- **Scale** → AI embedded across multiple business functions. Org has governance, talent pipelines, etc.
 
Maturity models describe a progression.
 
### Finding Capability Gaps
 
**Four categories:**
 
- **People** → Missing skills, insufficient headcount, no AI champions
- **Process** → Unclear ownership, no repeatable deployments
- **Technology** → Inadequate data pipelines, insufficient compute
- **Governance** → No risk framework, missing policies
 
**Decide what to fix first:**
 
- **Prerequisite Sequencing:** fix blockers first
- **Strategic Alignment:** investments should connect to business objectives
- **Progression Pathways:** each investment should move the organization toward the next stage
 
### Establish Data Infrastructure Foundations for AI
 
- **AWS Lake Formation** → Unified data governance, fine-grained access control, data cataloging, centralized permissions
- **Amazon DataZone** → Data sharing across organizational boundaries, built-in governance, data discovery
- **AWS Glue** → Serverless data integration, automated pipelines
- **AWS CAF Platform** → Infrastructure readiness assessment, technology for AI workloads
 
### Data Readiness & Ownership
 
**Three parts:**
 
- **Data Quality:** accurate, complete, consistent, timely
- **Data Accessibility:** can the right people and systems reach it?
- **Data Integration:** can data from different sources integrate meaningfully?
 
**Silos cost in three ways:**
 
- The same real entity looks different in each system
- Use cases spanning two functions can't be built
- Each team has their own source of truth
 
The remedy is a data strategy, not a one-off integration.
 
- **Ownership** → Each domain has an accountable owner
- **Sharing Frameworks** → Agreed way to move data between teams
  - Terms of use/protection defined up front
 
### Technology & Infrastructure Foundations
 
**Questions to ask:**
 
- Can it handle the workload the use case implies?
- Can the data get to where it is needed?
- Can it be operated once it's live?
- Can it scale if this works?
 
### Lead Enterprise-Wide Change & Build AI-Ready Workforce Capabilities
 
- **AWS CAF** → People Perspective: organizational change management, skills development, workforce readiness
- **AWS Training & Certification** → Structured learning, AI literacy at scale
- **AWS Skill Builder** → On-demand AI/ML training platform
- **AWS Prescriptive Guidance** → Build CoEs, establish governance
 
**Roles**
 
- A **Sponsor** provides a budget that survives reprioritization, and authority to resolve disputes.
- A **Champion** provides local credibility: respected within their own function and champions AI initiatives.
- Champions must be empowered, not just named.
- **Cross-functional teams** → Functions represented match the governance structure
 