# 桂林市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 644 / 644 个可计条号，其中 623 条涉及具体规则，另有 21 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [桂林市会仙喀斯特国家湿地公园保护管理规定](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a)

索引公布日 2022-12-20，施行日 2023-01-01。

> 第一条　为了加强会仙喀斯特国家湿地公园（以下简称会仙湿地公园）的保护和管理，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》《广西壮族自治区湿地保护条例》等有关法律法规的规定，结合本市实际，制定本规定。

[第 1 条 · 湿地公园保护管理的立法目的 · 查看 Lean 形式化](桂林市会仙喀斯特国家湿地公园保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地公园保护管理的立法目的。保护管理兼顾维护湿地生态功能与生物多样性 -/
def supportsWetlandConservation (ecologicalFunction biodiversity : Bool) : Bool :=
  ecologicalFunction && biodiversity

theorem missingBiodiversityFails (ecologicalFunction : Bool) :
    supportsWetlandConservation ecologicalFunction false = false := by
  cases ecologicalFunction <;> rfl

example : supportsWetlandConservation true true = true := rfl
example : supportsWetlandConservation true false = false := rfl
```

</details>

### [桂林市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e)

索引公布日 2022-04-01，施行日 2022-07-01。

> 第一条　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会秩序和环境卫生，根据《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 条例目的 · 查看 Lean 形式化](桂林市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例目的。同时列出人身安全健康与社会秩序环境卫生两组目的，可用于核验目的覆盖。 -/
def purposeCoverageRule (safetyHealth orderSanitation : Bool) : Bool :=
  safetyHealth && orderSanitation
theorem purposeCoverage (safetyHealth : Bool) : purposeCoverageRule safetyHealth false = false := by
  cases safetyHealth <;> rfl
example : purposeCoverageRule true true = true := by decide
example : purposeCoverageRule true false = false := by decide
```

</details>

> 第三条　本市养犬管理遵循禁限结合、养犬人自律、政府监管、社会参与、公众监督的原则。

[第 3 条 · 养犬管理原则 · 查看 Lean 形式化](桂林市养犬管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理原则。禁限结合、养犬人自律、政府监管、社会参与和公众监督为并列原则。 -/
def principlesCoverageRule (combined keeper government participation oversight : Bool) : Bool :=
  combined && keeper && government && participation && oversight
theorem principlesCoverage (participation : Bool) : principlesCoverageRule true true true participation false = false := by
  cases participation <;> rfl
example : principlesCoverageRule true true true true true = true := by decide
example : principlesCoverageRule true true false true true = false := by decide
```

</details>

> 第五条　公安机关是养犬管理工作的主管部门，负责限制养犬区内养犬登记，发放犬牌，建立养犬信息管理系统，管理犬只收容救助场所；做好禁止养犬区和限制养犬区狂犬、流浪犬控制和处置，受理违法养犬行为的举报，依法查处违法违规养犬行为。
> 城市管理部门负责查处因养犬破坏市容环境卫生的行为，配合查处无证养犬、违法携犬出户等行为。
> 农业农村部门负责犬只狂犬病认定、防疫、疫情监测，对动物诊疗机构犬类免疫接种狂犬病疫苗和出具免疫证明进行监督，并对饲养犬只的单位和个人履行免疫义务的情况进行监督检查，指导犬只无害化处理，会同公安机关确定烈性犬和大型犬犬只品种。
> 卫生健康部门负责人类狂犬病疫情监测、人用狂犬病疫苗注射和狂犬病人救治工作。
> 市场监督管理部门负责对涉犬经营单位依法进行登记和监督管理，将相关登记信息通报公安机关，对违法违规经营行为进行查处。
> 发展和改革、教育、财政、自然资源、住房和城乡建设、文化广电和旅游、林业和园林等有关行政主管部门在职责范围内协助做好养犬管理工作。

[第 5 条 · 市场监管部门行政职责 · 查看 Lean 形式化](桂林市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管部门行政职责。涉犬经营单位登记监督及违法违规经营查处，均属于市场监管部门职责。 -/
def marketOversightRule (businessRegistrationOversight unlawfulBusinessEnforcement : Bool) : Bool :=
  businessRegistrationOversight || unlawfulBusinessEnforcement
theorem marketOversight (unlawfulBusinessEnforcement : Bool) : marketOversightRule true unlawfulBusinessEnforcement = true := by
  rfl
example : marketOversightRule false true = true := by decide
example : marketOversightRule false false = false := by decide
```

</details>

> 第二十一条　携带犬只出户应当采取措施防止犬只伤人、疫病传播，并遵守下列规定：
> （一）在限制养犬区内，犬只应当佩戴犬牌，并由具有完全民事行为能力的人牵引，主动避让老年人、残疾人、孕妇和儿童；
> （二）在限制养犬区内，用长度为1.5米以下的犬绳（链）牵引，使犬只保持在可控范围；
> （三）携犬乘坐电梯或者通过狭窄通道，应当避让他人，并为犬只佩戴嘴套或者将犬只装入犬袋（笼）；
> （四）不得组织斗犬活动或者放任犬只互斗；
> （五）即时清除犬只粪便；
> （六）不得放任犬只恐吓他人、驱使犬只伤害他人；
> （七）携犬乘坐小型出租汽车，应当征得驾驶人同意，并为犬只佩戴嘴套或者将犬只装入犬袋（笼）。

[第 21 条 · 携犬乘小型出租汽车 · 查看 Lean 形式化](桂林市养犬管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬乘小型出租汽车。携犬乘小型出租车应征得司机同意，并使用嘴套或者犬袋、犬笼。 -/
def dogTaxiCompliantRule (consent muzzle carrier : Bool) : Bool :=
  consent && (muzzle || carrier)
theorem dogTaxiCompliant (muzzle carrier : Bool) : dogTaxiCompliantRule false muzzle carrier = false := by
  rfl
example : dogTaxiCompliantRule true false true = true := by decide
example : dogTaxiCompliantRule false true true = false := by decide
```

</details>

> 第二十四条　从事犬只养殖、交易等生产经营活动的，应当符合法律法规规定的经营条件，并遵守下列规定：
> （一）对养殖的犬只按照规定定期免疫接种狂犬病疫苗并申请登记；
> （二）有效制止犬吠，不得影响他人正常工作和休息；
> （三）犬只养殖、交易场所符合国家规定的防疫条件，并做好免疫、消毒等防疫工作；
> （四）进行犬只交易时，向购买者提供合法有效的动物检疫合格证明或者养犬登记证、犬牌。
> 限制养犬区内禁止从事犬只经营性养殖活动。

[第 24 条 · 限制养犬区经营性养殖限制 · 查看 Lean 形式化](桂林市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制养犬区经营性养殖限制。在限制养犬区从事经营性养殖属于禁止行为。 -/
def commercialBreedingProhibitedRule (restrictedZone commercialBreeding : Bool) : Bool :=
  restrictedZone && commercialBreeding
theorem commercialBreedingProhibited (restrictedZone : Bool) : commercialBreedingProhibitedRule restrictedZone false = false := by
  cases restrictedZone <;> rfl
example : commercialBreedingProhibitedRule true true = true := by decide
example : commercialBreedingProhibitedRule true false = false := by decide
```

</details>

> 第三十三条　违反本条例第二十八条第一款规定，犬只收容救助场所收容救助犬只，不依法办理养犬登记的，由公安机关责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只。

[第 33 条 · 未登记救助犬只的罚款及没收 · 查看 Lean 形式化](桂林市养犬管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未登记救助犬只的罚款及没收。未登记时按犬只数每只五百元罚款，逾期不改正的没收。 -/
def shelterFine (unregistered : Bool) (dogs : Nat) : Nat :=
  if unregistered then dogs * 500 else 0
def shelterConfiscation (unregistered overdueUncorrected : Bool) : Bool :=
  unregistered && overdueUncorrected
theorem shelterFinePerDog (dogs : Nat) : shelterFine true (dogs + 1) = shelterFine true dogs + 500 := by
  simp [shelterFine, Nat.add_mul]
example : shelterFine true 3 = 1500 ∧ shelterConfiscation true true = true := by decide
example : shelterFine false 3 = 0 ∧ shelterConfiscation true false = false := by decide
```

</details>

### [桂林市地方性法规制定条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502)

索引公布日 2025-10-12，施行日 2025-10-12。

> 第二条　本市地方性法规的制定、修改、解释和废止，适用本条例。

[第 2 条 · 本市地方性法规适用的程序 · 查看 Lean 形式化](桂林市地方性法规制定条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市地方性法规适用的程序。本条例覆盖本市地方性法规的制定、修改、解释、废止 -/
inductive LegislativeAction where
  | enact | amend | interpret | repeal | other

def appliesTo (municipal : Bool) (action : LegislativeAction) : Bool :=
  match action with
  | .enact | .amend | .interpret | .repeal => municipal
  | .other => false

theorem municipalInterpretationCovered : appliesTo true .interpret = true := rfl

example : appliesTo true .repeal = true := rfl
example : appliesTo false .amend = false := rfl
```

</details>

> 第五条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和自治区地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。

[第 5 条 · 列举领域内且法律无另行规定的制定权限 · 查看 Lean 形式化](桂林市地方性法规制定条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举领域内且法律无另行规定的制定权限。市人大及其常委会制定法规时须满足实际需要并不抵触列举的上位规范 -/
def ordinaryAuthority (listedField localNeed noConflict : Bool) : Bool :=
  listedField && localNeed && noConflict

theorem conflictBlocksOrdinaryAuthority (listedField localNeed : Bool) :
    ordinaryAuthority listedField localNeed false = false := by
  cases listedField <;> cases localNeed <;> rfl

example : ordinaryAuthority true true true = true := rfl
example : ordinaryAuthority true false true = false := rfl
```

</details>

> 第五十六条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 56 条 · 地方性法规解释的效力 · 查看 Lean 形式化](桂林市地方性法规制定条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释的效力。市人大常委会作出的地方性法规解释与地方性法规同等效力 -/
inductive InterpretationForce where
  | equalToRegulation | outsideArticle
  deriving DecidableEq

def interpretationForce (fromStandingCommittee formalInterpretation : Bool) :
    InterpretationForce :=
  if fromStandingCommittee && formalInterpretation then .equalToRegulation
  else .outsideArticle

theorem standingCommitteeInterpretationHasEqualForce :
    interpretationForce true true = .equalToRegulation := rfl

example : interpretationForce true true = .equalToRegulation := rfl
example : interpretationForce false true = .outsideArticle := rfl
```

</details>

> 第六十一条　交付表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 61 条 · 未获通过的法规案重新提出 · 查看 Lean 形式化](桂林市地方性法规制定条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的法规案重新提出。提案人认为必须制定时可依程序重新提出，市人大未通过的须提请市人大审议决定 -/
inductive ResubmissionRoute where
  | unavailable | agendaDecision | assemblyDeliberation
  deriving DecidableEq

def resubmissionRoute (failedVote proposerDeemsNecessary assemblyRejected : Bool) :
    ResubmissionRoute :=
  if failedVote && proposerDeemsNecessary then
    if assemblyRejected then .assemblyDeliberation else .agendaDecision
  else .unavailable

theorem assemblyRejectionReturnsToAssembly :
    resubmissionRoute true true true = .assemblyDeliberation := rfl

example : resubmissionRoute true true false = .agendaDecision := rfl
example : resubmissionRoute true false true = .unavailable := rfl
```

</details>

### [桂林市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687)

索引公布日 2020-04-21，施行日 2020-06-01。

> 第十四条　城市供水、排水、供气、供热、通信、供电等基础设施，绿地、幼儿园、中小学校、停车场、农贸市场、公共交通站场、消防设施、环卫设施、物业管理用房、社区办公服务用房、社区养老等配套设施，应当与主体工程同步设计、同步建设、同步交付使用。

[第 14 条 · 基础设施和配套设施与主体工程同步要求 · 查看 Lean 形式化](桂林市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础设施和配套设施与主体工程同步要求。设计、建设、交付使用均须与主体工程同步。 -/
def synchronizedFacilities (design construction delivery : Bool) : Bool :=
  design && construction && delivery

theorem synchronizationRequiresDelivery (design construction : Bool) :
    synchronizedFacilities design construction false = false := by
  cases design <;> cases construction <;> decide

example : synchronizedFacilities true true true = true := by decide
example : synchronizedFacilities true false true = false := by decide
```

</details>

### [桂林市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c)

索引公布日 2021-04-12，施行日 2021-07-01。

> 第七条　鼓励和加强城市绿化的科研创新，推广先进技术，开展引种驯化、选种育苗、栽培管理、石山复绿、植物多样性、区域性物种保护与开发、植物病虫害防治等方面的研究，提高城市绿化的科学技术和艺术水平。

[第 7 条 · 城市绿化科研与技术推广 · 查看 Lean 形式化](桂林市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化科研与技术推广。将科研创新和先进技术推广建模为条文所列促进方向。 -/
inductive GreeningInitiative where
  | researchInnovation
  | advancedTechnologyPromotion
  | parkingFeeCollection

def encouragedGreeningInitiative : GreeningInitiative → Bool
  | .researchInnovation | .advancedTechnologyPromotion => true
  | .parkingFeeCollection => false

theorem researchAndTechnologyAreEncouraged :
    (encouragedGreeningInitiative .researchInnovation &&
     encouragedGreeningInitiative .advancedTechnologyPromotion) = true := by decide

example : encouragedGreeningInitiative .researchInnovation = true := by decide
example : encouragedGreeningInitiative .parkingFeeCollection = false := by decide
```

</details>

### [桂林市政务服务条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6)

2026年2月28日通过，2026年5月28日广西壮族自治区人大常委会批准，2026年6月10日公布。

> 第十三条　政务服务部门对不属于本部门主管的行业规划、技术标准规范、工作规程等相关政策规定或者审批监管信息存在疑问的，可以采取函告方式与有关部门进行沟通。有关部门应当自收到函告之日起三个工作日内作出明确书面回复。

[第 13 条 · 全文 · 查看 Lean 形式化](桂林市政务服务条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsResponseRequirement (elapsedWorkingDays : Nat) (clear written : Bool) : Prop :=
  elapsedWorkingDays ≤ 3 ∧ clear = true ∧ written = true

theorem fourth_working_day_exceeds_response_deadline (elapsedWorkingDays : Nat)
    (clear written : Bool) (h : 4 ≤ elapsedWorkingDays) :
    ¬ meetsResponseRequirement elapsedWorkingDays clear written := by
  intro response
  exact Nat.not_succ_le_self 3 (Nat.le_trans h response.1)

example : meetsResponseRequirement 3 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 4 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 false true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 true false := by unfold meetsResponseRequirement; decide
```

</details>

### [桂林市机动车船和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1)

索引公布日 2020-10-10，施行日 2020-12-01。

> 第十六条　机动船舶发动机及有关设备应当由船舶检验机构进行排放检验，经检验符合法定排放标准的，方可运营。

[第 16 条 · 机动船舶发动机及有关设备的排放检验 · 查看 Lean 形式化](桂林市机动车船和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动船舶发动机及有关设备的排放检验。运营须经船舶检验机构检验且符合法定排放标准。 -/
def meetsOperationEmissionCondition (shipBodyInspection meetsStatutoryStandard : Bool) : Bool :=
  shipBodyInspection && meetsStatutoryStandard

theorem operationRequiresInspectionByShipInspectionBody (standard : Bool) :
    meetsOperationEmissionCondition false standard = false := by
  cases standard <;> decide

example : meetsOperationEmissionCondition true true = true := by decide
example : meetsOperationEmissionCondition true false = false := by decide
```

</details>

### [桂林市漓江风景名胜区管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b)

索引公布日 2020-06-03，施行日 2020-08-01。

> 第五条　市人民政府、有关县级人民政府的发展和改革、民族宗教、公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化广电和旅游、市场监督管理、城市管理、林业和园林等有关部门以及海事、船检、航道部门，按照规定的职责分工，负责做好漓江风景名胜区的有关监督管理工作。

[第 5 条 · 区内监督管理分工 · 查看 Lean 形式化](桂林市漓江风景名胜区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内监督管理分工。有关部门按规定分工对漓江风景名胜区实施监督管理。 -/
def scenicOversightDuty (designatedDepartment assignedMatter : Bool) : Bool :=
  designatedDepartment && assignedMatter
theorem scenicOversight (department : Bool) : scenicOversightDuty department false = false := by
  cases department <;> rfl
example : scenicOversightDuty true true = true := by decide
example : scenicOversightDuty false true = false := by decide
```

</details>

> 第八条　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
> 漓江风景名胜区管理机构和有关县级人民政府应当建立投诉举报制度，向社会公布举报电话，对投诉举报人的信息应当保密，并将处理结果及时反馈给实名投诉举报人。

[第 8 条 · 投诉举报处理 · 查看 Lean 形式化](桂林市漓江风景名胜区管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理。对投诉举报人保密，并对实名投诉举报人及时反馈。 -/
def complaintPrivacyCompliant (filed keptPrivate : Bool) : Bool := !filed || keptPrivate
def complaintFeedback (filed realName : Bool) : Bool := filed && realName
theorem anonymousComplaintsConfidential :
    complaintPrivacyCompliant true false = false ∧ complaintFeedback true false = false := by decide
example : complaintPrivacyCompliant true true = true := by decide
example : complaintFeedback true true = true := by decide
example : complaintFeedback false true = false := by decide
```

</details>

> 第十四条　禁止在下列区域实施破坏生态环境的行为：
> （一）在漓江干流河堤、河滩、洲岛烧烤、野炊和经营餐饮；
> （二）在漓江干流两岸五百米范围内露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质，露天焚烧秸秆、树枝叶、枯草等产生烟尘污染的农林废弃物；
> （三）在漓江干流水域进行船舶拆解作业；
> （四）在漓江干流水域泊靠以居住为目的的生活船舶或者排筏。

[第 14 条 · 河堤河滩洲岛与干流两岸 · 查看 Lean 形式化](桂林市漓江风景名胜区管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河堤河滩洲岛与干流两岸。干流河堤、河滩、洲岛禁止烧烤野炊和经营餐饮。两岸五百米范围内禁止露天焚烧所列物质。 -/
def riversideDiningBan (mainRiverSite barbecuePicnicOrDining : Bool) : Bool :=
  mainRiverSite && barbecuePicnicOrDining
def listedBurningBan (distanceMetres : Nat) (openBurning listedMaterial : Bool) : Bool :=
  decide (distanceMetres ≤ 500) && openBurning && listedMaterial
theorem listedBurningWithinRange (distanceMetres : Nat) (h : distanceMetres ≤ 500) :
    listedBurningBan distanceMetres true true = true := by
  simp [listedBurningBan, h]
example : riversideDiningBan true true = true ∧ listedBurningBan 500 true true = true := by decide
example : riversideDiningBan false true = false ∧ listedBurningBan 501 true true = false := by decide
```

</details>

> 第十五条　在漓江风景名胜区内禁止下列活动：
> （一）开山、采石、开矿、挖沙、取土、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）乱扔垃圾；
> （四）在景物或者公共设施上刻划、涂污；
> （五）擅自移动或者破坏界桩、提示和安全警示等标识标牌；
> （六）法律、法规禁止的其他活动。

[第 15 条 · 环境、景物及标识保护 · 查看 Lean 形式化](桂林市漓江风景名胜区管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境、景物及标识保护。风景区内乱扔垃圾、刻划涂污景物或公共设施、擅自移动或破坏标识均列入禁令。 -/
def scenicProtectionBan (inside littering defacing signInterference : Bool) : Bool :=
  inside && (littering || defacing || signInterference)
theorem scenicLitteringProhibited (defacing signInterference : Bool) :
    scenicProtectionBan true true defacing signInterference = true := by rfl
example : scenicProtectionBan true false false true = true := by decide
example : scenicProtectionBan false true true true = false := by decide
```

</details>

> 第十六条　在漓江风景名胜区内开展法律、法规禁止范围以外的建设活动，应当经漓江风景名胜区管理机构审核后，依照有关法律、法规办理审批手续。

[第 16 条 · 区内建设的审核与审批 · 查看 Lean 形式化](桂林市漓江风景名胜区管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内建设的审核与审批。风景区内未被法律法规禁止的建设活动，须经管理机构审核后依法办理审批。 -/
def scenicConstructionCompliance (inside notProhibited reviewed thenApproved : Bool) : Bool :=
  !(inside && notProhibited) || (reviewed && thenApproved)
theorem scenicConstructionRequiresReview (thenApproved : Bool) :
    scenicConstructionCompliance true true false thenApproved = false := by rfl
example : scenicConstructionCompliance true true true true = true := by decide
example : scenicConstructionCompliance true true true false = false := by decide
```

</details>

> 第十九条　在漓江风景名胜区内从事游览经营活动的单位和个人，应当在指定的地点、区域和规定的营业范围内依法经营、文明经商，不得围追兜售、强买强卖或者拦截、围堵游船车辆强行揽客，不得欺诈和误导游客，不得向游客索要统一票价或者明码标价以外的费用。

[第 19 条 · 游览经营的范围与收费 · 查看 Lean 形式化](桂林市漓江风景名胜区管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游览经营的范围与收费。游览经营须在指定地点和区域、规定营业范围内，并不得索要统一票价或明码标价外费用。 -/
def tourBusinessCompliance (designatedLocation designatedArea prescribedScope noExtraCharge : Bool) : Bool :=
  designatedLocation && designatedArea && prescribedScope && noExtraCharge
theorem extraChargeViolatesScenicRules (designatedArea : Bool) :
    tourBusinessCompliance true designatedArea true false = false := by
  cases designatedArea <;> rfl
example : tourBusinessCompliance true true true true = true := by decide
example : tourBusinessCompliance true false true true = false := by decide
```

</details>

### [桂林市灵渠保护条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe)

索引公布日 2021-11-27，施行日 2022-01-01。

> 第五条　灵渠实施整体性保护，发挥灵渠水利工程文物本体及其伴生历史文化遗存的功能价值，保护灵渠沿线水域河道两岸的历史风貌和自然景观。

[第 5 条 · 灵渠整体性保护 · 查看 Lean 形式化](桂林市灵渠保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灵渠整体性保护。兼顾水利文物及伴生遗存价值与沿线风貌景观。 -/
def integratedProtection (heritageValue historicCharacter naturalLandscape : Bool) : Bool :=
  heritageValue && historicCharacter && naturalLandscape

theorem integratedProtectionRequiresHistoricCharacter (v landscape : Bool) :
    integratedProtection v false landscape = false := by
  cases v <;> cases landscape <;> decide

example : integratedProtection true true true = true := by decide
example : integratedProtection true true false = false := by decide
```

</details>

> 第二十四条　兴安县人民政府水行政、城市管理、交通运输等行政主管部门以及灵渠保护管理机构应当根据职责分工，对灵渠河道淤积情况进行监测，定期组织清淤疏浚，组织河道保洁，清除影响水质的浮泥及有害生物，减少污染物释放。

[第 24 条 · 职责范围内的灵渠河道维护 · 查看 Lean 形式化](桂林市灵渠保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责范围内的灵渠河道维护。对职责分工覆盖的河道维护工作核对淤积监测、定期清淤疏浚和保洁三项要求。 -/
def maintenanceDutiesMet (assigned monitored regularDredging cleaned : Bool) : Bool :=
  !assigned || (monitored && regularDredging && cleaned)

theorem assignedMaintenanceRequiresDredging :
    maintenanceDutiesMet true true false true = false := by decide

example : maintenanceDutiesMet true true true true = true := by decide
example : maintenanceDutiesMet true false true true = false := by decide
```

</details>

### [桂林市石刻保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c)

索引公布日 2017-01-01。

> 第十二条　在经公布为文物保护单位的石刻的保护范围内，不得进行与石刻保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法获得批准，并保证石刻安全。

[第 12 条 · 与保护无关的建设工程 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与保护无关的建设工程。文物保护单位石刻的保护范围内，其他建设工程须有特殊需要、法定批准及安全保障。 -/
def constructionCompliantRule (protectedScope specialNeed approved safe : Bool) : Bool :=
  !protectedScope || (specialNeed && approved && safe)
theorem constructionCompliant (safe : Bool) : constructionCompliantRule true true false safe = false := by
  cases safe <;> rfl
example : constructionCompliantRule true true true true = true := by decide
example : constructionCompliantRule true true false true = false := by decide
```

</details>

> 第十九条　因自然因素造成石刻所在山体开裂、剥落以及出现危及石刻安全的危岩体等情况，石刻所在地的文物行政主管部门应当采取紧急措施，进行抢救性保护。
> 自然风化严重、濒临损毁的石刻，市、县级文物保护管理机构应当进行抢救性保护。
> 无法实施原址保护的石刻，应当迁移至文物行政主管部门指定的国有收藏单位收藏。

[第 19 条 · 紧急抢救保护触发情形 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急抢救保护触发情形。自然因素造成所列山体险情，或石刻严重风化并濒临损毁，分别触发本条对应机构的抢救保护。 -/
def rescueTriggeredRule (naturalTerrainThreat severeWeatheringNearLoss : Bool) : Bool :=
  naturalTerrainThreat || severeWeatheringNearLoss
theorem rescueTriggered (severeWeatheringNearLoss : Bool) : rescueTriggeredRule true severeWeatheringNearLoss = true := by
  rfl
example : rescueTriggeredRule false true = true := by decide
example : rescueTriggeredRule false false = false := by decide
```

</details>

> 第二十三条　市、县级文物保护管理机构应当同有关科研单位和组织交流、合作，开展石刻风化防治、病害防治、裂隙治理、摩崖石刻展示效果等方面的科学研究。

[第 23 条 · 科研交流与合作主体 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研交流与合作主体。市级或县级文物保护管理机构承担与相关科研单位和组织开展交流合作的职责。 -/
def researchCooperationRule (cityInstitution countyInstitution : Bool) : Bool :=
  cityInstitution || countyInstitution
theorem researchCooperation (countyInstitution : Bool) : researchCooperationRule true countyInstitution = true := by
  rfl
example : researchCooperationRule false true = true := by decide
example : researchCooperationRule false false = false := by decide
```

</details>

> 第二十八条　对石刻保护和管理工作中有下列事迹的单位、组织和个人，依法给予奖励：
> （一）长期从事石刻保护管理工作成绩突出的；
> （二）在石刻及其科学保护技术的研究、应用中成绩突出的；
> （三）与损毁、破坏、盗窃石刻等违法犯罪行为作斗争表现突出的；
> （四）在自然灾害和突发事件中抢救、保护石刻有突出贡献的；
> （五）在石刻发掘发现工作中表现突出的；
> （六）将个人收藏的具有重要价值的石刻捐献给国家的；
> （七）对石刻保护和管理作出其他突出贡献的。

[第 28 条 · 奖励条件的两种情形 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励条件的两种情形。突出参与灾害或突发事件中的石刻抢救保护，或向国家捐献具有重要价值的个人收藏石刻，均属于法定奖励事迹。 -/
def rewardGroundRule (outstandingEmergencyRescue donatedImportantPersonalCollection : Bool) : Bool :=
  outstandingEmergencyRescue || donatedImportantPersonalCollection
theorem rewardGround (donatedImportantPersonalCollection : Bool) : rewardGroundRule true donatedImportantPersonalCollection = true := by
  rfl
example : rewardGroundRule false true = true := by decide
example : rewardGroundRule false false = false := by decide
```

</details>

> 第三十一条　在经公布为文物保护单位的石刻的保护范围内禁止实施下列行为：
> （一）毁坏林木；
> （二）葬坟、建窑、开矿、取土、取水、开山、采石、采砂；
> （三）修建破坏石刻历史文化风貌的建筑物、构筑物以及其他设施；
> （四）擅自新刻造像、符号及文字；
> （五）涂污、移动、损毁石刻保护设施；
> （六）倾倒、堆放垃圾或者存放易燃、易爆、有毒、有腐蚀性等危害石刻安全的物品；
> （七）燃放烟花爆竹;
> （八）焚烧香烛纸钱；
> （九）开展餐饮、烧烤、商品销售等经营活动；
> （十）设置广告、灯箱，乱拉乱搭电线电缆；
> （十一）其他危害石刻安全或者环境的行为。

[第 31 条 · 保护范围内的经营活动 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的经营活动。在文物保护单位石刻保护范围内开展餐饮、烧烤或商品销售等经营活动属于禁止行为。 -/
def commercialActivityProhibitedRule (protectedScope listedBusiness : Bool) : Bool :=
  protectedScope && listedBusiness
theorem commercialActivityProhibited (protectedScope : Bool) : commercialActivityProhibitedRule protectedScope false = false := by
  cases protectedScope <;> rfl
example : commercialActivityProhibitedRule true true = true := by decide
example : commercialActivityProhibitedRule true false = false := by decide
```

</details>

> 第三十四条　市、县级文物保护管理机构对石刻及其科学保护技术的研究成果，以及由其提供资料制作的有关出版物、音像制品等，依法享有知识产权。

[第 34 条 · 知识产权客体 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权客体。市、县级管理机构的石刻保护研究成果及用其资料制作的相关出版物、音像制品等依法属于本条所列知识产权客体。 -/
def heritageIPRule (eligibleInstitution researchResult workFromMaterials : Bool) : Bool :=
  eligibleInstitution && (researchResult || workFromMaterials)
theorem heritageIP (workFromMaterials : Bool) : heritageIPRule true true workFromMaterials = true := by
  rfl
example : heritageIPRule true false true = true := by decide
example : heritageIPRule false true true = false := by decide
```

</details>

> 第四十三条　国家机关及其工作人员有下列行为之一，对负有责任的主管人员和其他直接责任人员依法给予行政处分：
> (一)违反本条例第十二条规定，擅自批准在保护范围内进行建设工程或者进行爆破、钻探、挖掘等作业的;
> (二)违反本条例第十三条规定，同意、批准在建设控制地带内进行危及石刻安全、破坏石刻历史风貌的建设工程的；
> (三)违反本条例第十九条规定，未及时采取抢救措施的；
> (四)违反本条例第二十条规定，擅自批准对石刻进行复制、拓印的;
> (五)违反本条例第二十一条规定，不履行或者不正确履行巡查、监测职责，对石刻安全隐患未及时采取控制措施的；
> (六)违反本条例第二十二条第一款、第二十五条、第二十九条第二款规定，不履行或者不正确履行石刻登记公布职责的；
> (七)违反本条例第二十九条第一款规定，不移交依法查扣、追缴的石刻的；
> （八）发现本条例规定的违法行为不予查处的；
> （九）其他滥用职权、玩忽职守、徇私舞弊等，造成严重后果的。

[第 43 条 · 登记公布违法行为的行政处分 · 查看 Lean 形式化](桂林市石刻保护条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记公布违法行为的行政处分。未履行或不正确履行石刻登记公布职责时，对负有责任的主管人员和其他直接责任人员依法处分。 -/
def disciplineForRegistrationFailureRule (registrationFailure responsiblePerson : Bool) : Bool :=
  registrationFailure && responsiblePerson
theorem disciplineForRegistrationFailure (registrationFailure : Bool) : disciplineForRegistrationFailureRule registrationFailure false = false := by
  cases registrationFailure <;> rfl
example : disciplineForRegistrationFailureRule true true = true := by decide
example : disciplineForRegistrationFailureRule true false = false := by decide
```

</details>

### [桂林市红军长征湘江战役红色资源保护传承规定](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3)

索引公布日 2023-10-31，施行日 2023-12-01。

> 第三条　本规定所称红军长征湘江战役红色资源，是指与红军长征湘江战役有关的具有历史价值、纪念意义、教育意义的物质资源和非物质资源，包括：
> （一）机构、会议旧址；
> （二）重要人物故居、旧居、活动场所；
> （三）重要行军故道和事件、战斗旧址；
> （四）烈士事迹发生地、烈士墓地、烈士遗骸点、烈士牺牲地或者烈士殉难处；
> （五）纪念园、纪念馆、纪念碑、纪念亭、纪念雕塑、纪念标志和长征国家文化公园等纪念设施；
> （六）档案、文献、标语、石刻、手稿、视听资料、印刷书籍和其他文献资料、实物；
> （七）民谣、诗词、故事、文艺作品；
> （八）市、县级人民政府确定应当保护的红军长征湘江战役其他红色资源。

[第 3 条 · 兜底类别的湘江战役红色资源 · 查看 Lean 形式化](桂林市红军长征湘江战役红色资源保护传承规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兜底类别的湘江战役红色资源。市、县级人民政府可确定应当保护的其他资源，资源还须具备本条所述关联与价值 -/
def qualifiesAsOtherResource
    (battleRelated historicalValue commemorativeMeaning educationalMeaning designated : Bool) :
    Bool :=
  battleRelated && historicalValue && commemorativeMeaning && educationalMeaning && designated

theorem designationRequiredForOtherResources
    (related historical commemorative educational : Bool) :
    qualifiesAsOtherResource related historical commemorative educational false = false := by
  cases related <;> cases historical <;> cases commemorative <;> cases educational <;> rfl

example : qualifiesAsOtherResource true true true true true = true := rfl
example : qualifiesAsOtherResource true true true true false = false := rfl
```

</details>

### [桂林市违法建设防控和查处条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05)

索引公布日 2020-04-21，施行日 2020-06-01。

> 第三条　本条例所称违法建设，是指违反国土空间规划或者城乡规划管理有关法律法规规定的下列情形：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
> （三）未经批准进行临时建设或者未按照批准内容进行临时建设的；
> （四）临时建筑物、构筑物超过批准期限不拆除的。
> 违法建筑物、构筑物持续存在的，属于违法建设。
> 依照建设规划管理规定无需领取相关许可证的不属于违法建设。

[第 3 条 · 建设工程规划许可证情形 · 查看 Lean 形式化](桂林市违法建设防控和查处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程规划许可证情形。违反规划管理规定且依法应领证的建设工程，未领证或未按许可证规定建设时属于所选违法建设情形 -/
def violatesProjectPermitRule
    (violatesPlanningLaw permitRequired permitObtained compliesWithPermit : Bool) : Bool :=
  violatesPlanningLaw && permitRequired && (!permitObtained || !compliesWithPermit)

theorem exemptConstructionIsOutsidePermitCase
    (violatesPlanningLaw permitObtained compliesWithPermit : Bool) :
    violatesProjectPermitRule violatesPlanningLaw false permitObtained compliesWithPermit = false := by
  cases violatesPlanningLaw <;> rfl

example : violatesProjectPermitRule true true false false = true := rfl
example : violatesProjectPermitRule true false false false = false := rfl
```

</details>

> 第六条　下列部门和单位，应当依法履行以下违法建设防控和查处的联动职责：
> （一）城乡规划主管部门对建筑物、构筑物是否在城乡规划区范围内、是否取得建设工程规划许可证或者是否按照建设工程规划许可证实施建设进行核实；
> （二）建设行政主管部门对未取得建设工程规划许可证的建设项目不得核发施工许可证，对违法建设不得进行建设工程竣工验收备案；
> （三）水行政主管部门依据职权，查处在河道管理范围内建设妨碍行洪的建筑物、构筑物；
> （四）不动产登记行政主管部门对违法建设不予办理不动产所有权首次登记或者变更、转移、抵押登记；
> （五）市场监督管理、公安、消防、安全生产监督管理、生态环境保护、人防、气象、地震、文化、体育、卫生健康、教育等行政主管部门，发现申请人注册的住所和经营场所属于违法建设的，不得核发有关证照；
> （六）发展改革、教育、卫生健康、农业、林业、水产畜牧兽医等行政主管部门在审批农业建设项目专项扶持资金时，发现项目建设所在地地块未取得城乡规划许可的，不得批准核发扶持资金；
> （七）公安机关依照法定职责协助查处违法建设，及时制止以暴力、威胁或者其他方法阻碍执行公务的违法行为，必要时依法实行交通管制、现场管制，对严重破坏治安秩序的违法行为人，依照《中华人民共和国治安管理处罚法》的规定实施处罚。

[第 6 条 · 建设行政主管部门的施工许可联动职责 · 查看 Lean 形式化](桂林市违法建设防控和查处条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设行政主管部门的施工许可联动职责。建设项目未取得建设工程规划许可证时，不得核发施工许可证 -/
def constructionPermitBarred (isConstructionProject hasPlanningPermit : Bool) : Bool :=
  isConstructionProject && !hasPlanningPermit

theorem missingPlanningPermitBarsIssuance :
    constructionPermitBarred true false = true := rfl

example : constructionPermitBarred true false = true := rfl
example : constructionPermitBarred true true = false := rfl
```

</details>

> 第十一条　城乡规划主管部门对正在搭建、开挖的违法建设，应当责令违法建设当事人停止建设、限期拆除或者回填;当事人拒不停止建设、逾期不拆除或者回填的，违法建设所在地市、县级人民政府可以责成有关部门依法采取查封施工现场、强制拆除或者回填等措施，并可以扣押违法建设施工工具和材料。

[第 11 条 · 正在搭建或开挖的违法建设的初步处理 · 查看 Lean 形式化](桂林市违法建设防控和查处条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正在搭建或开挖的违法建设的初步处理。城乡规划主管部门应责令停止建设并限期拆除或者回填 -/
def initialOrderRequired (illegalConstruction ongoingBuilding ongoingExcavation : Bool) : Bool :=
  illegalConstruction && (ongoingBuilding || ongoingExcavation)

theorem ongoingIllegalExcavationRequiresOrder :
    initialOrderRequired true false true = true := rfl

example : initialOrderRequired true true false = true := rfl
example : initialOrderRequired true false false = false := rfl
```

</details>

### [桂林市销售燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1)

索引公布日 2019-04-15，施行日 2019-10-01。

> 第一条　为了减少燃放烟花爆竹对大气环境的危害，保护和改善环境，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 条例表述的环境目标 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例表述的环境目标。目的覆盖包括减少大气危害、保护环境和改善环境。 -/
def environmentalAimCoverage (airHarmReduction protection improvement : Bool) : Bool :=
  airHarmReduction && protection && improvement
theorem fireworksEnvironmentalAims (airHarmReduction protection : Bool) :
    environmentalAimCoverage airHarmReduction protection false = false := by
  cases airHarmReduction <;> cases protection <;> rfl
example : environmentalAimCoverage true true true = true := by decide
example : environmentalAimCoverage true true false = false := by decide
```

</details>

> 第五条　本市下列区域禁止燃放烟花爆竹：
> （一）泉南高速公路粟家互通至庙岭互通、包茂高速公路庙岭互通至池头互通、包茂高速公路池头互通至马面互通、桂林绕城高速公路粟家互通至马面互通路段组成的环道以内象山区、秀峰区、叠彩区、七星区、临桂区、雁山区、灵川县的城乡区域；
> （二）前项规定区域以外的县级人民政府所在地镇建成区。

[第 5 条 · 禁止燃放区域 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃放区域。环道内须属所列区县，环道外须为县级政府所在地镇建成区。 -/
def banByAreaRule (inside listed countySeatBuiltUp : Bool) : Bool :=
  (inside && listed) || (!inside && countySeatBuiltUp)
theorem banByArea (listed : Bool) : banByAreaRule false listed true = true := by
  cases listed <;> rfl
example : banByAreaRule true true false = true := by decide
example : banByAreaRule true false true = false := by decide
```

</details>

> 第六条　本条例第五条规定区域以外的下列地点，禁止燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位；
> （三）车站、码头、飞机场等交通枢纽，轨道交通设施，以及铁路线路安全保护区内、高速公路用地及建筑控制区内；
> （四）易燃易爆物品生产、经营、储存单位；
> （五）山林、草原等重点防火区；
> （六）医疗机构、幼儿园、学校、养老机构、旅馆、商场、市场、文化娱乐体育场馆等；
> （七）输变电设施以及环境自动监测设施安全保护区内；
> （八）市、县级人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 6 条 · 第五条以外的地点 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条以外的地点。位于第五条区域外且属于所列地点时，适用本条禁放。 -/
def banBySiteRule (outsideArea listedSite : Bool) : Bool :=
  outsideArea && listedSite
theorem banBySite (outsideArea : Bool) : banBySiteRule outsideArea false = false := by
  cases outsideArea <;> rfl
example : banBySiteRule true true = true := by decide
example : banBySiteRule true false = false := by decide
```

</details>

> 第七条　在本条例第五条、第六条规定禁止燃放烟花爆竹的区域或者地点以外，市、县级人民政府可以根据需要确定限制燃放烟花爆竹的时间、区域、地点和种类，并向社会公布。在限制或者禁止燃放烟花爆竹的时间、区域、地点以外，可以燃放烟花爆竹。
> 在限制或者禁止燃放烟花爆竹的时间、区域、地点，市、县（县级市）人民政府可以在法定节日和重大活动期间举办焰火晚会以及其他大型焰火燃放活动，并指定主办单位按照分级管理的规定向公安机关提出申请，取得《焰火燃放许可证》，按照焰火燃放安全规程和经许可的燃放作业方案燃放。市、县（县级市）人民政府应当将焰火燃放的时间、地点向社会公布。

[第 7 条 · 第一款限制公告 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款限制公告。市、县级政府可在禁放区域和地点之外按需要设限，并向社会公布。 -/
def restrictionAnnouncementRule (outsideBan restrictionSet : Bool) : Bool :=
  outsideBan && restrictionSet
theorem restrictionAnnouncement (outsideBan : Bool) : restrictionAnnouncementRule outsideBan false = false := by
  cases outsideBan <;> rfl
example : restrictionAnnouncementRule true true = true := by decide
example : restrictionAnnouncementRule true false = false := by decide
```

</details>

> 第八条　在禁止燃放烟花爆竹的区域或者地点，任何单位或者个人不得销售烟花爆竹。
> 在禁止燃放烟花爆竹的区域或者地点，应急管理部门不得新增烟花爆竹批发或者零售经营行政许可；本条例施行前已经作出、尚在有效期内的烟花爆竹批发或者零售经营行政许可，由原作出行政许可的应急管理部门依法撤回，给烟花爆竹批发企业或者零售经营者造成财产损失的，依法给予补偿。

[第 8 条 · 既有销售许可撤回 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有销售许可撤回。禁放区域或者地点中，条例施行前作出且仍有效的许可由原机关依法撤回。 -/
def withdrawExistingLicenseRule (prohibitedSite priorLicenseStillValid : Bool) : Bool :=
  prohibitedSite && priorLicenseStillValid
theorem withdrawExistingLicense (prohibitedSite : Bool) : withdrawExistingLicenseRule prohibitedSite false = false := by
  cases prohibitedSite <;> rfl
example : withdrawExistingLicenseRule true true = true := by decide
example : withdrawExistingLicenseRule true false = false := by decide
```

</details>

> 第九条　在禁止燃放烟花爆竹的区域或者地点，市、县级人民政府应当组织设置禁止燃放烟花爆竹的警示标识。

[第 9 条 · 警示标识设置 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识设置。禁放区域或禁放地点触发市、县级政府组织设置警示标识的义务。 -/
def warningSignsRule (prohibitedArea prohibitedSite : Bool) : Bool :=
  prohibitedArea || prohibitedSite
theorem warningSigns (prohibitedSite : Bool) : warningSignsRule true prohibitedSite = true := by
  rfl
example : warningSignsRule false true = true := by decide
example : warningSignsRule false false = false := by decide
```

</details>

> 第十条　市、县级人民政府及其有关部门应当组织开展禁止燃放烟花爆竹的宣传教育。
> 广播、电视、报刊、网络等媒体应当开展禁止燃放烟花爆竹的宣传教育。
> 学校应当对学生、未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的宣传教育。
> 居民委员会、村民委员会、业主委员会、物业服务企业应当配合有关部门开展禁止燃放烟花爆竹工作，加强对居民、村民、业主的宣传教育。

[第 10 条 · 学校和监护人宣传教育义务 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和监护人宣传教育义务。对学生的学校和对未成年人的监护人各承担宣传教育义务。 -/
def educationDutyRule (schoolForStudent guardianForMinor : Bool) : Bool :=
  schoolForStudent || guardianForMinor
theorem educationDuty (guardianForMinor : Bool) : educationDutyRule true guardianForMinor = true := by
  rfl
example : educationDutyRule false true = true := by decide
example : educationDutyRule false false = false := by decide
```

</details>

> 第十一条　任何单位或者个人发现违反本条例规定的行为，有权进行劝阻，或者向公安机关、应急管理部门举报。

[第 11 条 · 劝阻举报资格 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻举报资格。单位或者个人发现违反本条例的行为，有权劝阻或者举报。 -/
def mayReportViolationRule (unitOrPerson observedViolation : Bool) : Bool :=
  unitOrPerson && observedViolation
theorem mayReportViolation (unitOrPerson : Bool) : mayReportViolationRule unitOrPerson false = false := by
  cases unitOrPerson <;> rfl
example : mayReportViolationRule true true = true := by decide
example : mayReportViolationRule true false = false := by decide
```

</details>

> 第十三条　在禁止燃放烟花爆竹的区域或者地点，从事婚丧喜庆服务的单位或者个人应当告知服务对象禁止燃放烟花爆竹的相关规定，不得提供烟花爆竹燃放服务。

[第 13 条 · 婚丧喜庆服务义务 · 查看 Lean 形式化](桂林市销售燃放烟花爆竹管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚丧喜庆服务义务。禁放区域或者地点中的婚丧喜庆服务提供者应告知禁放规定。 -/
def notificationDutyRule (prohibitedSite ceremonyProvider : Bool) : Bool :=
  prohibitedSite && ceremonyProvider
theorem notificationDuty (prohibitedSite : Bool) : notificationDutyRule prohibitedSite false = false := by
  cases prohibitedSite <;> rfl
example : notificationDutyRule true true = true := by decide
example : notificationDutyRule true false = false := by decide
```

</details>

### [桂林市桂林米粉产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146)

索引公布日 2026-10-10。

> 第二十八条　本条例自2026年11月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [桂林市会仙喀斯特国家湿地公园保护管理规定](原文/桂林市会仙喀斯特国家湿地公园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a) | 14 | [1](桂林市会仙喀斯特国家湿地公园保护管理规定.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 7 条 · 禁止行为](条文补录001.lean#L14) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 10 条 · 罚款区间](条文补录001.lean#L35) · [第 11 条 · 罚款区间](数值规则.lean#L11) · [第 12 条 · 罚款区间](条文补录001.lean#L54) · [第 13 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 14 条 · 何时开始施行](条文补录001.lean#L68) |
| [桂林市养犬管理条例](原文/桂林市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e) | 35 | [1](桂林市养犬管理条例.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [3](桂林市养犬管理条例.lean#L23) · [第 4 条 · 结合情形核对](条文补录2701.lean#L25) · [5](桂林市养犬管理条例.lean#L35) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 7 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 8 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L81) · [第 13 条 · 全部条件](条文补录001.lean#L96) · [第 14 条 · 全部条件](条文补录001.lean#L113) · [第 15 条 · 日数余量](条文补录001.lean#L129) · [第 16 条 · 工作日数余量](条文补录001.lean#L148) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 18 条 · 登记备案要求](条文补录2401.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L162) · [第 20 条 · 分项义务](条文补录301.lean#L14) · [21](桂林市养犬管理条例.lean#L52) · [第 22 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 23 条 · 数量上限](条文补录101.lean#L13) · [24](桂林市养犬管理条例.lean#L71) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 28 条 · 日数余量](条文补录001.lean#L181) · [第 29 条 · 法律法规转致](条文补录1001.lean#L13) · [第 30 条 · 任一情形](条文补录001.lean#L196) · [第 31 条 · 任一情形](条文补录001.lean#L215) · [第 32 条 · 任一情形](条文补录001.lean#L231) · [33](桂林市养犬管理条例.lean#L88) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 35 条 · 何时开始施行](条文补录15001.lean#L14) |
| [桂林市地方性法规制定条例](原文/桂林市地方性法规制定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](桂林市地方性法规制定条例.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L30) · [5](桂林市地方性法规制定条例.lean#L29) · [第 6 条 · 及时办理](条文补录1201.lean#L26) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 9 条 · 编制文件](条文补录1601.lean#L38) · [第 10 条 · 编制文件](条文补录1601.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L34) · [第 12 条 · 义务](行为规范001.lean#L38) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L24) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 及时办理](条文补录1201.lean#L39) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 34 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 35 条 · 派员职责核对](条文补录2801.lean#L39) · [第 36 条 · 阶段义务](条文补录501.lean#L28) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 38 条 · 条件义务](条文补录401.lean#L54) · [第 39 条 · 过半数](条文补录101.lean#L37) · [第 40 条 · 可选办理方式](条文补录3101.lean#L82) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 42 条 · 报告报送要求](条文补录2401.lean#L24) · [第 43 条 · 数量下限](条文补录101.lean#L52) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 决定审批主体](条文补录2201.lean#L12) · [第 47 条 · 可选决策程序](条文补录3101.lean#L96) · [第 48 条 · 期限余量](数值规则.lean#L51) · [第 49 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 51 条 · 办理管理主体](条文补录2201.lean#L25) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 日数余量](条文补录001.lean#L295) · [56](桂林市地方性法规制定条例.lean#L44) · [第 57 条 · 主体许可行为](条文补录901.lean#L25) · [第 58 条 · 及时办理](条文补录1201.lean#L52) · [第 59 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [61](桂林市地方性法规制定条例.lean#L64) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 63 条 · 条件义务](条文补录401.lean#L67) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 登记备案要求](条文补录2401.lean#L37) · [第 66 条 · 义务](行为规范001.lean#L42) · [第 67 条 · 直接负责事项](条文补录801.lean#L26) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 69 条 · 何时开始施行](条文补录14201.lean#L28) |
| [桂林市城乡规划管理条例](原文/桂林市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 7 条 · 条件义务](条文补录401.lean#L80) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 9 条 · 日数余量](条文补录001.lean#L308) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 11 条 · 全部条件](条文补录001.lean#L322) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L77) · [14](桂林市城乡规划管理条例.lean#L11) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 16 条 · 分项义务](条文补录301.lean#L51) · [第 17 条 · 分项义务](条文补录301.lean#L72) · [第 18 条 · 分项义务](条文补录301.lean#L95) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 罚款区间](条文补录001.lean#L342) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 23 条 · 罚款区间](数值规则.lean#L65) · [第 24 条 · 责令事项核对](条文补录2601.lean#L12) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 26 条 · 罚款区间](条文补录001.lean#L355) · [第 27 条 · 责任转致核对](条文补录3301.lean#L54) · [第 28 条 · 何时开始施行](条文补录001.lean#L369) |
| [桂林市城市绿化条例](原文/桂林市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 6 条 · 及时办理](条文补录1201.lean#L91) · [7](桂林市城市绿化条例.lean#L11) · [第 8 条 · 组织活动](条文补录1701.lean#L25) · [第 9 条 · 规定要求核对](条文补录1401.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L72) · [第 11 条 · 比例下限](条文补录101.lean#L63) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 条件禁止](条文补录401.lean#L145) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 17 条 · 并列两项任务](条文补录1101.lean#L52) · [第 18 条 · 禁止](行为规范001.lean#L76) · [第 19 条 · 禁止](行为规范001.lean#L80) · [第 20 条 · 计量要求的包含式上限](条文补录11701.lean#L11) · [第 21 条 · 禁止](行为规范001.lean#L84) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 工作日数余量](条文补录001.lean#L646) · [第 25 条 · 分句条件义务](条文补录601.lean#L53) · [第 26 条 · 禁止行为](条文补录001.lean#L660) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 29 条 · 义务](行为规范001.lean#L88) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 分句条件义务](条文补录601.lean#L66) · [第 33 条 · 罚款区间](条文补录001.lean#L679) · [第 34 条 · 分句条件义务](条文补录601.lean#L79) · [第 35 条 · 罚款区间](条文补录001.lean#L693) · [第 36 条 · 罚款区间](条文补录001.lean#L706) · [第 37 条 · 罚款区间](数值规则.lean#L91) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 何时开始施行](条文补录001.lean#L719) |
| [桂林市政务服务条例](原文/桂林市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L95) · [第 6 条 · 义务](行为规范001.lean#L99) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 10 条 · 义务](行为规范001.lean#L103) · [第 11 条 · 义务与禁止](条文补录601.lean#L118) · [第 12 条 · 及时办理](条文补录1201.lean#L104) · [13](桂林市政务服务条例.lean#L15) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 16 条 · 义务](行为规范001.lean#L107) · [第 17 条 · 义务](行为规范001.lean#L111) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 23 条 · 主体权利行使](条文补录901.lean#L51) · [第 24 条 · 及时办理](条文补录1201.lean#L117) · [第 25 条 · 工作日数余量](条文补录001.lean#L732) · [第 26 条 · 并列两项任务](条文补录1101.lean#L65) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 28 条 · 何时开始施行](条文补录001.lean#L747) |
| [桂林市机动车船和非道路移动机械排气污染防治条例](原文/桂林市机动车船和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L187) · [第 3 条 · 层级履行核对](条文补录4701.lean#L43) · [第 4 条 · 义务](行为规范001.lean#L141) · [第 5 条 · 标准规范核对](条文补录1401.lean#L91) · [第 6 条 · 规定要求核对](条文补录1401.lean#L104) · [第 7 条 · 及时办理](条文补录1201.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L145) · [第 9 条 · 义务](行为规范001.lean#L149) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 期限余量](数值规则.lean#L117) · [第 12 条 · 条件禁止](条文补录401.lean#L197) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 14 条 · 社会公开](条文补录1201.lean#L195) · [第 15 条 · 主体许可行为](条文补录901.lean#L64) · [16](桂林市机动车船和非道路移动机械排气污染防治条例.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 18 条 · 义务](行为规范001.lean#L153) · [第 19 条 · 义务](行为规范001.lean#L157) · [第 20 条 · 条件禁止](条文补录401.lean#L210) · [第 21 条 · 普遍禁止](条文补录701.lean#L27) · [第 22 条 · 层级权限核对](条文补录4701.lean#L58) · [第 23 条 · 法律法规转致](条文补录1001.lean#L52) · [第 24 条 · 限期指令核对](条文补录2601.lean#L54) · [第 25 条 · 罚款区间](条文补录001.lean#L827) · [第 26 条 · 罚款区间](条文补录001.lean#L840) · [第 27 条 · 罚款区间](条文补录001.lean#L853) · [第 28 条 · 罚款区间](条文补录001.lean#L866) · [第 29 条 · 责令事项核对](条文补录2601.lean#L68) · [第 30 条 · 责令事项核对](条文补录2601.lean#L82) · [第 31 条 · 罚款区间](条文补录001.lean#L880) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录001.lean#L893) |
| [桂林市漓江风景名胜区管理条例](原文/桂林市漓江风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L205) · [5](桂林市漓江风景名胜区管理条例.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L209) · [8](桂林市漓江风景名胜区管理条例.lean#L23) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 10 条 · 规划方案核对](条文补录1401.lean#L130) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L157) · [14](桂林市漓江风景名胜区管理条例.lean#L37) · [15](桂林市漓江风景名胜区管理条例.lean#L56) · [16](桂林市漓江风景名胜区管理条例.lean#L74) · [第 17 条 · 义务](行为规范001.lean#L213) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L12) · [19](桂林市漓江风景名胜区管理条例.lean#L86) · [第 20 条 · 并列四项任务](条文补录1101.lean#L130) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L91) · [第 26 条 · 罚款区间](条文补录001.lean#L932) · [第 27 条 · 罚款区间](条文补录001.lean#L945) · [第 28 条 · 罚款区间](条文补录001.lean#L958) · [第 29 条 · 罚款区间](数值规则.lean#L144) · [第 30 条 · 罚款区间](条文补录001.lean#L973) · [第 31 条 · 罚款区间](条文补录001.lean#L986) · [第 32 条 · 罚款区间](条文补录001.lean#L999) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 34 条 · 何时开始施行](条文补录001.lean#L1012) |
| [桂林市灵渠保护条例](原文/桂林市灵渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [5](桂林市灵渠保护条例.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L220) · [第 8 条 · 条件义务](条文补录401.lean#L249) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 单位及个人监督权核对](条文补录14802.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L224) · [第 12 条 · 义务](行为规范001.lean#L228) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 15 条 · 普遍禁止](条文补录701.lean#L53) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 17 条 · 禁止行为](条文补录001.lean#L1025) · [第 18 条 · 禁止行为](条文补录001.lean#L1043) · [第 19 条 · 及时办理](条文补录1201.lean#L221) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L232) · [第 22 条 · 禁止行为](条文补录001.lean#L1060) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [24](桂林市灵渠保护条例.lean#L26) · [第 25 条 · 分句条件禁止](条文补录601.lean#L170) · [第 26 条 · 义务](行为规范001.lean#L236) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 28 条 · 禁止](行为规范001.lean#L240) · [第 29 条 · 义务](行为规范001.lean#L244) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 规划方案核对](条文补录1401.lean#L143) · [第 32 条 · 协调关系核对](条文补录2701.lean#L103) · [第 33 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L248) · [第 35 条 · 责任转致核对](条文补录3301.lean#L96) · [第 36 条 · 罚款区间](条文补录001.lean#L1079) · [第 37 条 · 罚款区间](数值规则.lean#L157) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
| [桂林市石刻保护条例](原文/桂林市石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 主体许可行为](条文补录901.lean#L90) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 8 条 · 并列两项任务](条文补录1101.lean#L169) · [第 9 条 · 通过字限定与同案行为核对](条文补录8101.lean#L56) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L130) · [12](桂林市石刻保护条例.lean#L11) · [第 13 条 · 规划方案核对](条文补录1401.lean#L156) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 15 条 · 会同办理](条文补录1201.lean#L234) · [第 16 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L140) · [第 17 条 · 分句条件义务](条文补录601.lean#L183) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [19](桂林市石刻保护条例.lean#L23) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 22 条 · 主体许可行为](条文补录901.lean#L103) · [23](桂林市石刻保护条例.lean#L37) · [第 24 条 · 条件许可行为](条文补录901.lean#L116) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [28](桂林市石刻保护条例.lean#L49) · [第 29 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 30 条 · 禁止行为](条文补录001.lean#L1095) · [31](桂林市石刻保护条例.lean#L68) · [第 32 条 · 并列两项任务](条文补录1101.lean#L182) · [第 33 条 · 鼓励事项](条文补录1501.lean#L82) · [34](桂林市石刻保护条例.lean#L91) · [第 35 条 · 制定文件](条文补录1601.lean#L246) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 38 条 · 罚款上限](条文补录101.lean#L79) · [第 39 条 · 罚款区间](数值规则.lean#L170) · [第 40 条 · 罚款区间](条文补录001.lean#L1112) · [第 41 条 · 罚款区间](条文补录001.lean#L1125) · [第 42 条 · 罚款区间](条文补录001.lean#L1140) · [43](桂林市石刻保护条例.lean#L103) · [第 44 条 · 地域和事项](条文补录301.lean#L242) · [第 45 条 · 何时开始施行](条文补录15001.lean#L28) |
| [桂林市红军长征湘江战役红色资源保护传承规定](原文/桂林市红军长征湘江战役红色资源保护传承规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3) | 20 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L138) · [3](桂林市红军长征湘江战役红色资源保护传承规定.lean#L11) · [第 4 条 · 免费办理](条文补录1201.lean#L247) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 并列三项任务](条文补录1101.lean#L195) · [第 9 条 · 阶段义务](条文补录501.lean#L119) · [第 10 条 · 并列两项任务](条文补录1101.lean#L208) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 12 条 · 主体许可行为](条文补录901.lean#L129) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [第 17 条 · 层级履行核对](条文补录4701.lean#L88) · [第 18 条 · 层级履行核对](条文补录4701.lean#L103) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 20 条 · 何时开始施行](条文补录001.lean#L1169) |
| [桂林市违法建设防控和查处条例](原文/桂林市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](桂林市违法建设防控和查处条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [6](桂林市违法建设防控和查处条例.lean#L34) · [第 7 条 · 义务](行为规范001.lean#L255) · [第 8 条 · 分项义务](条文补录301.lean#L258) · [第 9 条 · 条件义务](条文补录401.lean#L288) · [第 10 条 · 义务](行为规范001.lean#L259) · [11](桂林市违法建设防控和查处条例.lean#L55) · [第 12 条 · 任一情形](条文补录001.lean#L1182) · [第 13 条 · 任一情形](条文补录001.lean#L1198) · [第 14 条 · 数量下限](条文补录101.lean#L90) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 工作日数余量](条文补录001.lean#L1217) · [第 17 条 · 任一情形](条文补录001.lean#L1230) · [第 18 条 · 会同分工核对](条文补录4401.lean#L28) · [第 19 条 · 罚款区间](数值规则.lean#L185) · [第 20 条 · 罚款区间](条文补录001.lean#L1248) · [第 21 条 · 罚款区间](条文补录001.lean#L1261) · [第 22 条 · 责任转致核对](条文补录3301.lean#L152) · [第 23 条 · 何时开始施行](条文补录001.lean#L1274) |
| [桂林市销售燃放烟花爆竹管理条例](原文/桂林市销售燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1) | 21 | [1](桂林市销售燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 并列两项任务](条文补录1101.lean#L221) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [5](桂林市销售燃放烟花爆竹管理条例.lean#L24) · [6](桂林市销售燃放烟花爆竹管理条例.lean#L38) · [7](桂林市销售燃放烟花爆竹管理条例.lean#L58) · [8](桂林市销售燃放烟花爆竹管理条例.lean#L71) · [9](桂林市销售燃放烟花爆竹管理条例.lean#L84) · [10](桂林市销售燃放烟花爆竹管理条例.lean#L96) · [11](桂林市销售燃放烟花爆竹管理条例.lean#L111) · [第 12 条 · 分句条件义务](条文补录601.lean#L209) · [13](桂林市销售燃放烟花爆竹管理条例.lean#L123) · [第 14 条 · 分句条件义务](条文补录601.lean#L222) · [第 15 条 · 法律法规转致](条文补录1001.lean#L143) · [第 16 条 · 罚款区间](条文补录001.lean#L1287) · [第 17 条 · 罚款区间](条文补录001.lean#L1301) · [第 18 条 · 罚款区间](数值规则.lean#L198) · [第 19 条 · 罚款区间](条文补录001.lean#L1314) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 21 条 · 何时开始施行](条文补录15001.lean#L42) |
| [桂林市喀斯特景观资源可持续利用条例](原文/桂林市喀斯特景观资源可持续利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 会同办理](条文补录1201.lean#L13) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 规划方案核对](条文补录1401.lean#L13) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 明示途径核对](条文补录2701.lean#L38) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 19 条 · 并列五项任务](条文补录1101.lean#L13) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 21 条 · 明示途径核对](条文补录2701.lean#L51) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 并列三项任务](条文补录1101.lean#L26) · [第 25 条 · 并列三项任务](条文补录1101.lean#L39) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 29 条 · 罚款区间](数值规则.lean#L38) · [第 30 条 · 罚款区间](条文补录001.lean#L247) · [第 31 条 · 罚款区间](条文补录001.lean#L260) · [第 32 条 · 任一情形](条文补录001.lean#L275) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
| [桂林市城市市容和环境卫生管理条例](原文/桂林市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 及时办理](条文补录1201.lean#L65) · [第 7 条 · 阶段义务](条文补录501.lean#L54) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 义务](行为规范001.lean#L49) · [第 11 条 · 标准规范核对](条文补录1401.lean#L39) · [第 12 条 · 标准规范核对](条文补录1401.lean#L52) · [第 13 条 · 分项义务](条文补录301.lean#L118) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 符合要求核对](条文补录3801.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 19 条 · 禁止](行为规范001.lean#L53) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 义务限定核对·共同参与](条文补录10001.lean#L33) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 25 条 · 两项禁止](条文补录601.lean#L40) · [第 26 条 · 义务](行为规范001.lean#L57) · [第 27 条 · 禁止](行为规范001.lean#L61) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 30 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 31 条 · 并列行为核对](条文补录2301.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L65) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L382) · [第 38 条 · 罚款区间](条文补录001.lean#L395) · [第 39 条 · 罚款区间](条文补录001.lean#L410) · [第 40 条 · 罚款区间](条文补录001.lean#L424) · [第 41 条 · 罚款区间](条文补录001.lean#L437) · [第 42 条 · 罚款区间](条文补录001.lean#L450) · [第 43 条 · 罚款区间](条文补录001.lean#L463) · [第 44 条 · 罚款区间](条文补录001.lean#L476) · [第 45 条 · 罚款区间](条文补录001.lean#L490) · [第 46 条 · 罚款区间](条文补录001.lean#L504) · [第 47 条 · 罚款区间](条文补录001.lean#L519) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 50 条 · 罚款区间](条文补录001.lean#L532) · [第 51 条 · 罚款区间](条文补录001.lean#L545) · [第 52 条 · 罚款区间](数值规则.lean#L78) · [第 53 条 · 罚款区间](条文补录001.lean#L561) · [第 54 条 · 罚款区间](条文补录001.lean#L574) · [第 55 条 · 罚款区间](条文补录001.lean#L587) · [第 56 条 · 罚款区间](条文补录001.lean#L603) · [第 57 条 · 任一情形](条文补录001.lean#L616) · [第 58 条 · 何时开始施行](条文补录001.lean#L633) |
| [桂林市旅游市场秩序管理条例](原文/桂林市旅游市场秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 义务](行为规范001.lean#L118) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 11 条 · 及时办理](条文补录1201.lean#L130) · [第 12 条 · 及时办理](条文补录1201.lean#L143) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 规定要求核对](条文补录1401.lean#L78) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 17 条 · 分项义务](条文补录301.lean#L152) · [第 18 条 · 义务](行为规范001.lean#L122) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 条件义务](条文补录401.lean#L158) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 分项义务](条文补录301.lean#L169) · [第 23 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 24 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 25 条 · 义务](行为规范001.lean#L126) · [第 26 条 · 条件禁止](条文补录401.lean#L171) · [第 27 条 · 义务](行为规范001.lean#L130) · [第 28 条 · 普遍禁止](条文补录701.lean#L14) · [第 29 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L134) · [第 31 条 · 鼓励事项](条文补录1501.lean#L40) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 33 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L184) · [第 35 条 · 并列行为核对](条文补录2301.lean#L40) · [第 36 条 · 法律法规转致](条文补录1001.lean#L39) · [第 37 条 · 罚款区间](条文补录001.lean#L760) · [第 38 条 · 罚款区间](条文补录001.lean#L773) · [第 39 条 · 罚款区间](条文补录001.lean#L786) · [第 40 条 · 罚款区间](条文补录001.lean#L801) · [第 41 条 · 罚款区间](数值规则.lean#L104) · [第 42 条 · 何时开始施行](条文补录001.lean#L814) |
| [桂林市桂林米粉产业发展条例](原文/桂林市桂林米粉产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L164) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L168) · [第 7 条 · 义务](行为规范001.lean#L172) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 制定文件](条文补录1601.lean#L129) · [第 10 条 · 并列五项任务](条文补录1101.lean#L91) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 并列四项任务](条文补录1101.lean#L104) · [第 14 条 · 制定文件](条文补录1601.lean#L142) · [第 15 条 · 制定文件](条文补录1601.lean#L155) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 17 条 · 联合办理义务核对](条文补录4401.lean#L12) · [第 18 条 · 条件许可行为](条文补录901.lean#L77) · [第 19 条 · 并列四项任务](条文补录1101.lean#L117) · [第 20 条 · 社会公开](条文补录1201.lean#L208) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 制定文件](条文补录1601.lean#L168) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 26 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 27 条 · 加强工作](条文补录1701.lean#L64) · [28](施行日期.lean#L1) |
| [桂林市海绵城市建设管理条例](原文/桂林市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L179) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L183) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 义务](行为规范001.lean#L187) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 13 条 · 阶段义务](条文补录501.lean#L106) · [第 14 条 · 义务](行为规范001.lean#L191) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 条件与规范方向核对](条文补录14801.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L906) |
| [桂林市漓江洲岛滩涂保护规定](原文/桂林市漓江洲岛滩涂保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 规划方案核对](条文补录1401.lean#L117) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 6 条 · 义务](行为规范001.lean#L198) · [第 7 条 · 条件义务](条文补录401.lean#L236) · [第 8 条 · 分项禁止](条文补录301.lean#L224) · [第 9 条 · 法律法规转致](条文补录1001.lean#L78) · [第 10 条 · 罚款区间](数值规则.lean#L130) · [第 11 条 · 何时开始施行](条文补录001.lean#L919) |
| [桂林市禁止乱挖滥采砂石土矿产资源规定](原文/桂林市禁止乱挖滥采砂石土矿产资源规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3) | 8 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 3 条 · 并列义务](条文补录401.lean#L262) · [第 4 条 · 层级权限核对](条文补录4701.lean#L73) · [第 5 条 · 条件义务](条文补录401.lean#L275) · [第 6 条 · 组织活动](条文补录1701.lean#L77) · [第 7 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 8 条 · 何时开始施行](条文补录001.lean#L1156) |
| [桂林市青狮潭水库饮用水水源保护管理规定](原文/桂林市青狮潭水库饮用水水源保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L234) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 义务](行为规范001.lean#L266) · [第 9 条 · 制定文件](条文补录1601.lean#L259) · [第 10 条 · 禁止行为](条文补录001.lean#L1327) · [第 11 条 · 义务](行为规范001.lean#L270) · [第 12 条 · 义务](行为规范001.lean#L274) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 15 条 · 及时办理](条文补录1201.lean#L260) · [第 16 条 · 罚款区间](数值规则.lean#L211) · [第 17 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 18 条 · 何时开始施行](条文补录001.lean#L1346) |
