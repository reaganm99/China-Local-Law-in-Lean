# 日照市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 854 / 854 个可计条号，其中 836 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [日照市12345政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610)

索引公布日 2022-12-22，施行日 2023-01-01。

> 第二条　自然人、法人和非法人组织（以下称服务对象）通过12345政务服务便民热线对涉及本市行政区域内的社会治理和公共服务等提出咨询、求助、投诉、举报、意见建议等事项（以下称热线事项），依法由相关机关和单位处理的活动以及相关热线管理工作，适用本条例。

[第 2 条 · 热线事项处理活动的适用范围 · 查看 Lean 形式化](日照市12345政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线事项处理活动的适用范围。适用于规定服务对象通过热线就本市社会治理、公共服务等提出的事项依法由相关机关和单位处理的活动，另含相关热线管理工作 -/
def hotlineCaseWithinScope
    (eligibleObject throughHotline localConnection coveredSubject handledUnderLaw : Bool) : Bool :=
  eligibleObject && throughHotline && localConnection && coveredSubject && handledUnderLaw

theorem hotlineCaseNeedsLocalConnection
    (eligibleObject throughHotline coveredSubject handledUnderLaw : Bool) :
    hotlineCaseWithinScope eligibleObject throughHotline false coveredSubject handledUnderLaw =
      false := by simp [hotlineCaseWithinScope]

example : hotlineCaseWithinScope true true true true true = true := by decide
example : hotlineCaseWithinScope true false true true true = false := by decide
```

</details>

> 第四条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、问题导向、主动治理、高效便民的原则。

[第 4 条 · 热线工作的指导方针和原则 · 查看 Lean 形式化](日照市12345政务服务便民热线条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作的指导方针和原则。热线工作坚持以人民为中心，同时遵循党委领导、政府负责、部门协同、社会参与、问题导向、主动治理和高效便民七项原则。 -/
structure HotlineWorkPrinciples where
  peopleCentered : Bool
  partyCommitteeLeadership : Bool
  governmentResponsibility : Bool
  interdepartmentalCoordination : Bool
  publicParticipation : Bool
  problemOrientation : Bool
  proactiveGovernance : Bool
  efficientAndConvenientService : Bool

def satisfiesArticle4 (work : HotlineWorkPrinciples) : Prop :=
  work.peopleCentered = true ∧
  work.partyCommitteeLeadership = true ∧
  work.governmentResponsibility = true ∧
  work.interdepartmentalCoordination = true ∧
  work.publicParticipation = true ∧
  work.problemOrientation = true ∧
  work.proactiveGovernance = true ∧
  work.efficientAndConvenientService = true

theorem hotlineWorkRequiresPeopleCenterednessAndConvenience
    (work : HotlineWorkPrinciples) (h : satisfiesArticle4 work) :
    work.peopleCentered = true ∧ work.efficientAndConvenientService = true := by
  rcases h with ⟨peopleCentered, _, _, _, _, _, _, efficientAndConvenient⟩
  exact ⟨peopleCentered, efficientAndConvenient⟩

example : satisfiesArticle4 ⟨true, true, true, true, true, true, true, true⟩ := by
  unfold satisfiesArticle4
  decide

example : ¬ satisfiesArticle4 ⟨true, true, true, true, false, true, true, true⟩ := by
  unfold satisfiesArticle4
  decide
```

</details>

> 第十七条　服务对象提出热线事项应当具体明确，对真实性负责，不得歪曲捏造事实，不得诽谤、诬告和陷害他人，不得利用热线资源谋取不正当利益或者损害他人合法权益。

[第 17 条 · 提出热线事项的要求和行为限制 · 查看 Lean 形式化](日照市12345政务服务便民热线条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出热线事项的要求和行为限制。事项须具体明确，服务对象须对真实性负责，并遵守事实陈述、他人权益和热线资源使用限制 -/
def hotlineSubmissionMeetsDuties
    (specific clear truthfulAccount distortsOrFabricates defamesOrFalselyAccusesOrFrames
      usesResourcesForImproperGain usesResourcesToHarmLawfulRights : Bool) : Bool :=
  specific && clear && truthfulAccount && !distortsOrFabricates &&
    !defamesOrFalselyAccusesOrFrames && !usesResourcesForImproperGain &&
    !usesResourcesToHarmLawfulRights

theorem improperGainViolatesHotlineDuties (truthfulAccount distorts defames harmsRights : Bool) :
    hotlineSubmissionMeetsDuties true true truthfulAccount distorts defames true harmsRights =
      false := by simp [hotlineSubmissionMeetsDuties]

example : hotlineSubmissionMeetsDuties true true true false false false false = true := by decide
example : hotlineSubmissionMeetsDuties true true true false true false false = false := by decide
```

</details>

### [日照市全民健身促进条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775)

索引公布日 2022-01-21，施行日 2022-05-01。

> 第三条　全民健身坚持以人民健康为中心，遵循政府主导、部门协同、全民参与、共建共享、融合发展、科学文明的原则。

[第 3 条 · 政府主导和部门协同 · 查看 Lean 形式化](日照市全民健身促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导和部门协同。全民健身工作遵循政府主导、部门协同原则。 -/
def fitnessGovernanceApplies (governmentLed departmentsCooperate : Bool) : Bool :=
  governmentLed && departmentsCooperate

theorem fitnessGovernance (governmentLed departmentsCooperate : Bool) (h : fitnessGovernanceApplies governmentLed departmentsCooperate = true) : departmentsCooperate = true := by
  cases governmentLed <;> cases departmentsCooperate <;> simp_all [fitnessGovernanceApplies]

example : fitnessGovernanceApplies true true = true := by decide
example : fitnessGovernanceApplies true false = false := by decide
```

</details>

### [日照市公园条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718)

索引公布日 2021-01-28，施行日 2021-05-01。

> 第三十七条　除以下车辆外，其他车辆未经公园管理单位允许，不得进入公园：
> （一）老、幼、病、残者专用的非机动车；
> （二）公园专用观光车辆；
> （三）公园内施工、养护等作业车辆；
> （四）执行任务的公安、消防、救护、抢险、综合执法等公务车辆。
> 设有自行车道的公园，应当允许未安装动力驱动装置的自行车进入。
> 进入公园的车辆，应当按照公园管理单位规定的速度和路线行驶，并在指定的地点停放。

[第 37 条 · 第一、二款的车辆入园规则 · 查看 Lean 形式化](日照市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款的车辆入园规则。通常须取得管理单位允许，法定豁免车辆和设自行车道公园的无动力自行车分别适用例外 -/
inductive ParkVehicle
  | dedicatedNonMotorized | parkSightseeing | parkWork
  | publicDutyInProgress | unpoweredBicycle | other

def vehicleMayEnter (authorized cycleway : Bool) (vehicle : ParkVehicle) : Bool :=
  authorized || (match vehicle with
    | .dedicatedNonMotorized | .parkSightseeing | .parkWork | .publicDutyInProgress => true
    | .unpoweredBicycle => cycleway
    | .other => false)

theorem unpoweredBicycleOnParkCycleway :
    vehicleMayEnter false true .unpoweredBicycle = true := by decide

example : vehicleMayEnter false false .parkWork = true := by decide
example : vehicleMayEnter false false .unpoweredBicycle = false := by decide
example : vehicleMayEnter false true .other = false := by decide
```

</details>

> 第三十八条　公园管理单位可以将公园全部或者部分划为禁止遛犬区，禁止携带犬只进入，残疾人需要携带导盲犬、扶助犬的除外。
> 禁止携带犬只进入的公园，应当在公园入口处等显著位置设置禁止标志。未禁止的，犬只携带者应当遵守公园管理规定，由成年人使用束犬链（绳）牵领，备好处置袋并及时清除犬粪。

[第 38 条 · 第一款禁遛犬区及第二款未禁区牵领规则 · 查看 Lean 形式化](日照市公园条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款禁遛犬区及第二款未禁区牵领规则。禁区对残疾人因需要携带导盲犬或扶助犬设例外，未禁止时要求成年牵领、束犬链绳及犬粪处置 -/
def parkDogEntry (banZone disabled needsDog guideOrAssistanceDog : Bool) : Bool :=
  !banZone || (disabled && needsDog && guideOrAssistanceDog)

def openZoneDogHandling (adult leash disposalBag promptCleanup : Bool) : Bool :=
  adult && leash && disposalBag && promptCleanup

theorem dogBanRequiresAssistanceException
    (disabled needsDog guideOrAssistanceDog : Bool) :
    parkDogEntry true disabled needsDog guideOrAssistanceDog = true ↔
      disabled = true ∧ needsDog = true ∧ guideOrAssistanceDog = true := by
  cases disabled <;> cases needsDog <;> cases guideOrAssistanceDog <;> decide

example : parkDogEntry true true true true = true := by decide
example : parkDogEntry true true false true = false := by decide
example : openZoneDogHandling true true false true = false := by decide
```

</details>

### [日照市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b)

索引公布日 2022-01-21，施行日 2022-05-01。

> 第三条　养老服务坚持政府主导、家庭尽责、社会参与、市场运作、保障基本的原则，建立居家社区机构相协调、医养康养相结合，城乡相统筹，旅居相适宜，具有现代化海滨城市特色的养老服务体系。

[第 3 条 · 政府主导和家庭尽责 · 查看 Lean 形式化](日照市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导和家庭尽责。养老服务坚持政府主导、家庭尽责。 -/
def elderCareGovernanceApplies (governmentLed familyResponsible : Bool) : Bool :=
  governmentLed && familyResponsible

theorem elderCareGovernance (governmentLed familyResponsible : Bool) (h : elderCareGovernanceApplies governmentLed familyResponsible = true) : familyResponsible = true := by
  cases governmentLed <;> cases familyResponsible <;> simp_all [elderCareGovernanceApplies]

example : elderCareGovernanceApplies true true = true := by decide
example : elderCareGovernanceApplies true false = false := by decide
```

</details>

> 第五条　市、县（区）人民政府应当采取下列措施建立养老服务人员培养、使用、评价和激励机制，加大养老服务人员培养力度，逐步改善和提高养老服务人员的待遇：
> （一）高等学校、职业学校、技工学校等设置养老服务相关专业的，按照规定给予奖励补助；
> （二）对进入本市养老机构工作的普通高校、职业学校、技工学校毕业生，按照规定给予奖励或者入职补贴；
> （三）定期举办养老护理职业技能竞赛，支持推荐优秀养老护理员参加各级各类评选表彰；
> （四）从事养老服务工作的执业医师、护士、康复医师等专业技术人员，按照国家规定取得执业资格并在卫生健康部门进行了注册考核的，其职称评定、继续教育、职业培训、技能鉴定等方面与医疗卫生机构专业技术人员享受同等待遇；
> （五）养老服务组织应当与养老服务从业人员签订劳动合同、缴纳社会保险费，加强劳动保护和职业防护，定期进行健康检查。

[第 5 条 · 用工两项义务 · 查看 Lean 形式化](日照市养老服务条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用工两项义务。养老服务组织须与从业人员签订劳动合同并缴纳社会保险费。 -/
def employmentComplianceApplies (contractSigned insurancePaid : Bool) : Bool :=
  contractSigned && insurancePaid

theorem employmentCompliance (contractSigned insurancePaid : Bool) (h : employmentComplianceApplies contractSigned insurancePaid = true) : insurancePaid = true := by
  cases contractSigned <;> cases insurancePaid <;> simp_all [employmentComplianceApplies]

example : employmentComplianceApplies true true = true := by decide
example : employmentComplianceApplies true false = false := by decide
```

</details>

> 第十一条　推进胶东经济圈养老服务一体化发展，建立健全政府间合作机制，落实异地就医结算，推动本市老年人异地享受本市养老服务补贴等待遇，方便老年人异地养老。

[第 11 条 · 区域养老合作 · 查看 Lean 形式化](日照市养老服务条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域养老合作。推进政府间合作机制及本市老年人异地享受本市养老服务补贴待遇。 -/
def regionalCareMeasuresApplies (cooperationEstablished portableBenefitsPromoted : Bool) : Bool :=
  cooperationEstablished && portableBenefitsPromoted

theorem regionalCareMeasures (cooperationEstablished portableBenefitsPromoted : Bool) (h : regionalCareMeasuresApplies cooperationEstablished portableBenefitsPromoted = true) : portableBenefitsPromoted = true := by
  cases cooperationEstablished <;> cases portableBenefitsPromoted <;> simp_all [regionalCareMeasuresApplies]

example : regionalCareMeasuresApplies true true = true := by decide
example : regionalCareMeasuresApplies true false = false := by decide
```

</details>

> 第十二条　居家社区养老服务应当以家庭为基础，以社区为依托，以机构为补充，以社会保障制度为支撑，由政府提供基本公共服务，企业事业单位和社会组织提供专业化服务，基层群众自治性组织和志愿者公益服务共同组成，满足居家老年人养老服务需求。
> 居家社区养老服务主要包括生活照料、餐饮配送、医疗护理、健康管理、心理慰藉、关爱探访、家政服务、代缴代购、文化娱乐、紧急救援等。

[第 12 条 · 居家社区养老服务提供 · 查看 Lean 形式化](日照市养老服务条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家社区养老服务提供。政府提供基本公共服务，企业事业单位和社会组织提供专业化服务。 -/
def communityServiceProvidersApplies (publicServicesProvided professionalServicesProvided : Bool) : Bool :=
  publicServicesProvided && professionalServicesProvided

theorem communityServiceProviders (publicServicesProvided professionalServicesProvided : Bool) (h : communityServiceProvidersApplies publicServicesProvided professionalServicesProvided = true) : professionalServicesProvided = true := by
  cases publicServicesProvided <;> cases professionalServicesProvided <;> simp_all [communityServiceProvidersApplies]

example : communityServiceProvidersApplies true true = true := by decide
example : communityServiceProvidersApplies true false = false := by decide
```

</details>

> 第十七条　乡镇、街道养老综合服务中心通过上门或者集中等形式为居家老年人提供社会化服务，主要包括下列内容：
> （一）助餐、助医、助洁、助浴、助行、助急等生活服务；
> （二）护理、康复、用药指导等康复护理服务；
> （三）日间照料、临时托养、短期照护等服务；
> （四）关怀探访、生活陪伴、心理咨询、情绪疏导等精神慰藉服务；
> （五）家庭照护技能培训、康复辅助器具租赁等家庭支持服务；
> （六）老年教育、文化娱乐、体育健身等有益于老年人身心健康的服务；
> （七）法律咨询等其他服务。
> 社区养老服务中心、农村幸福院应当根据服务区域居家老年人的需求，针对性提供前款规定的居家养老服务，并根据实际情况为居家老年人提供上门服务或者个性化服务。

[第 17 条 · 养老中心服务形式 · 查看 Lean 形式化](日照市养老服务条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老中心服务形式。乡镇、街道养老综合服务中心通过上门或集中等形式提供服务。 -/
def listedDeliveryModeApplies (homeVisit centralized : Bool) : Bool :=
  homeVisit || centralized

theorem listedDeliveryMode (centralized : Bool) : listedDeliveryModeApplies true centralized = true := by rfl

example : listedDeliveryModeApplies true false = true := by decide
example : listedDeliveryModeApplies false false = false := by decide
```

</details>

> 第十九条　卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生机构为居家老年人提供下列服务：
> （一）建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导；
> （二）开展家庭医生签约服务，为签约老年人提供慢性病连续处方服务，实施慢性病跟踪防治管理，为行动不便确有需要的老年人提供上门巡诊、家庭病床等服务；
> （三）为老年人提供优先就诊和转诊服务；
> （四）与有需要的居家养老服务机构签约合作，为老年人提供医疗服务；
> （五）提高康复、护理床位占比。
> 卫生健康、医疗保障部门应当完善社区用药、医保报销政策，保障基层医疗卫生机构药物供应，为老年人在社区治疗常见病、慢性病用药、家庭病床配药、医疗费用结算提供便利。

[第 19 条 · 基层医疗服务安排 · 查看 Lean 形式化](日照市养老服务条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层医疗服务安排。卫生健康部门指导督促基层医疗卫生机构为老年人提供优先就诊及转诊服务。 -/
def priorityAndReferralApplies (priorityVisitsProvided referralsProvided : Bool) : Bool :=
  priorityVisitsProvided && referralsProvided

theorem priorityAndReferral (priorityVisitsProvided referralsProvided : Bool) (h : priorityAndReferralApplies priorityVisitsProvided referralsProvided = true) : referralsProvided = true := by
  cases priorityVisitsProvided <;> cases referralsProvided <;> simp_all [priorityAndReferralApplies]

example : priorityAndReferralApplies true true = true := by decide
example : priorityAndReferralApplies true false = false := by decide
```

</details>

> 第二十三条　市、县（区）人民政府民政部门应当建立智慧养老信息平台、养老服务网和老年人基本信息数据库，实现市、县（区）、乡镇、街道、社区四级联网，推进养老服务信息与户籍、医疗、社会保险、社会救助等信息资源对接，实现与城市大数据链接共享。
> 鼓励支持社会力量建设智慧养老服务平台，为老年人提供生活呼叫、健康管理、远程监（照）护、居家安防、应急救援、辅助出行、家政预约等智慧养老服务。
> 电力、燃气、通信、公共交通以及城市基础设施服务等公共企业事业单位和社会组织在老年人出行、就医、消费、文娱、办事等日常生活时，不得强制老年人使用智能手机、网络预约等智能技术，在各类老年人日常生活场景中保留老年人熟悉的传统服务方式。

[第 23 条 · 老年人传统公共服务方式 · 查看 Lean 形式化](日照市养老服务条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年人传统公共服务方式。公共企事业单位和社会组织不得强制老年人使用智能技术并应保留传统服务方式。 -/
def accessibleServiceApplies (smartTechnologyOptional traditionalServiceRetained : Bool) : Bool :=
  smartTechnologyOptional && traditionalServiceRetained

theorem accessibleService (smartTechnologyOptional traditionalServiceRetained : Bool) (h : accessibleServiceApplies smartTechnologyOptional traditionalServiceRetained = true) : traditionalServiceRetained = true := by
  cases smartTechnologyOptional <;> cases traditionalServiceRetained <;> simp_all [accessibleServiceApplies]

example : accessibleServiceApplies true true = true := by decide
example : accessibleServiceApplies true false = false := by decide
```

</details>

> 第三十八条　公安、金融管理、市场监管、民政等部门应当对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险提示，依法予以查处。

[第 38 条 · 养老服务领域部门职责 · 查看 Lean 形式化](日照市养老服务条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务领域部门职责。相关部门对养老服务领域非法集资、诈骗等违法行为开展监测和风险提示。 -/
def careMarketOversightApplies (monitoringPerformed riskNoticeIssued : Bool) : Bool :=
  monitoringPerformed && riskNoticeIssued

theorem careMarketOversight (monitoringPerformed riskNoticeIssued : Bool) (h : careMarketOversightApplies monitoringPerformed riskNoticeIssued = true) : riskNoticeIssued = true := by
  cases monitoringPerformed <;> cases riskNoticeIssued <;> simp_all [careMarketOversightApplies]

example : careMarketOversightApplies true true = true := by decide
example : careMarketOversightApplies true false = false := by decide
```

</details>

### [日照市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727)

按索引 2017-03-29 公布版本，2017-03-29 施行。

> 第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](日照市制定地方性法规条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [日照市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第九条　按照国务院生态环境主管部门制订并公布的排污许可分类管理名录，加强排污许可的监督管理。

[第 9 条 · 排污许可监督管理 · 查看 Lean 形式化](日照市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可监督管理。按照国务院生态环境主管部门制订并公布的分类管理名录加强监督。 -/
def a9CatalogBasis (preparedByCompetentDepartment published : Bool) : Bool :=
  preparedByCompetentDepartment && published

theorem a9_requires_publication (preparedByCompetentDepartment : Bool) :
    a9CatalogBasis preparedByCompetentDepartment false = false := by
  cases preparedByCompetentDepartment <;> decide

example : a9CatalogBasis true true = true := by decide
example : a9CatalogBasis false true = false := by decide
```

</details>

> 第二十五条　化工、制药、生物发酵、油脂、饲料加工等向大气排放恶臭污染物的排污单位以及垃圾处理厂、污水处理厂、城区垃圾中转站，应当按照规定设定合理的防护距离，安装净化装置或者采取其他措施，有效防止恶臭污染物排放。

[第 25 条 · 恶臭污染防治 · 查看 Lean 形式化](日照市大气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恶臭污染防治。所列排污单位和处理设施应按规定设定防护距离并采取有效防止恶臭排放的措施，措施可为净化装置或其他措施。 -/
def a25RequirementsMet (properDistance purifier otherMeasures effective : Bool) : Bool :=
  properDistance && (purifier || otherMeasures) && effective

theorem a25_other_measures_can_satisfy :
    a25RequirementsMet true false true true = true := by decide

example : a25RequirementsMet true true false true = true := by decide
example : a25RequirementsMet false false true true = false := by decide
```

</details>

> 第三十二条　调整港口水路、公路、铁路运输结构，提高公路转铁路、公路转水路运输比例。
> 港口企业应当按照规定禁止使用不符合排放标准的港内短倒车和港口作业机械。
> 机动船舶在港区水域内使用垃圾焚烧炉或者进行清舱、驱气、油漆等作业，应当遵守有关法律、法规、标准和操作规程，落实安全和防治污染措施，并依法向海事管理机构报告。

[第 32 条 · 港口运输及船舶作业 · 查看 Lean 形式化](日照市大气污染防治条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口运输及船舶作业。港口调整运输结构并提高两类公路转运比例。港口企业禁止使用不符合标准的指定设备，机动船舶在港区水域开展列举作业时须遵规、落实措施并报告。 -/
def a32EquipmentProhibited (coveredEquipment meetsEmissionStandard : Bool) : Bool :=
  coveredEquipment && !meetsEmissionStandard

def a32TransferTargets (roadToRailIncreases roadToWaterIncreases : Bool) : Bool :=
  roadToRailIncreases && roadToWaterIncreases

def a32VesselDutiesMet (coveredVesselOperation followsRules safety pollutionControl reported : Bool) : Bool :=
  !coveredVesselOperation || (followsRules && safety && pollutionControl && reported)

theorem a32_requires_maritime_report :
    a32VesselDutiesMet true true true true false = false := by decide

example : a32VesselDutiesMet true true true true true = true := by decide
example : a32EquipmentProhibited true false = true := by decide
example : a32TransferTargets true false = false := by decide
```

</details>

> 第四十条　从事畜禽养殖、屠宰生产经营活动的单位和个人，应当对畜禽养殖、屠宰产生的污水、废弃物进行及时收集、贮存、处理、处置和综合利用，防止对周边环境造成恶臭影响。
> 在居民住宅区、医院、学校、幼儿园、养老院等区域及其周边，禁止建设畜禽养殖场、屠宰场（厂），禁止从事烘干、晾晒畜禽粪便等活动。

[第 40 条 · 畜禽养殖与屠宰污染防治 · 查看 Lean 形式化](日照市大气污染防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽养殖与屠宰污染防治。经营者须及时管理生产污水和废弃物，防止恶臭影响。特定区域及周边禁止建设养殖场或屠宰场并禁止所列粪便处理活动。 -/
inductive A40Activity where
  | buildFarm | buildSlaughterhouse | dryManure | other

def a40Prohibited (protectedAreaOrSurroundings : Bool) (activity : A40Activity) : Bool :=
  protectedAreaOrSurroundings &&
    match activity with
    | .buildFarm | .buildSlaughterhouse | .dryManure => true
    | .other => false

def a40WasteDutiesMet (collection storage treatment disposal reuse odorPrevention : Bool) : Bool :=
  collection && storage && treatment && disposal && reuse && odorPrevention

theorem a40_school_surroundings_prohibit_slaughterhouse :
    a40Prohibited true .buildSlaughterhouse = true := by decide

example : a40Prohibited true .dryManure = true := by decide
example : a40Prohibited false .buildFarm = false := by decide
example : a40WasteDutiesMet true true true true true false = false := by decide
```

</details>

### [日照市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc)

索引公布日 2018-12-03，施行日 2019-01-01。

> 第八条　任何单位和个人都有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关部门单位及其工作人员履行职责情况进行监督。

[第 8 条 · 参与和监督权 · 查看 Lean 形式化](日照市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与和监督权。单位和个人可以对促进工作建言，对不文明行为批评、劝阻、投诉、举报，对履职情况监督。 -/
inductive A8Subject where
  | organization | individual

inductive A8Matter where
  | promotion | uncivilBehavior | performance

inductive A8Action where
  | opinion | suggestion | criticism | dissuasion | complaint | report | supervision

def a8Authorized (_ : A8Subject) (matter : A8Matter) (action : A8Action) : Bool :=
  match matter, action with
  | .promotion, .opinion | .promotion, .suggestion => true
  | .uncivilBehavior, .criticism | .uncivilBehavior, .dissuasion
  | .uncivilBehavior, .complaint | .uncivilBehavior, .report => true
  | .performance, .supervision => true
  | _, _ => false

theorem a8_individual_may_report : a8Authorized .individual .uncivilBehavior .report = true := by decide

example : a8Authorized .organization .performance .supervision = true := by decide
example : a8Authorized .individual .promotion .dissuasion = false := by decide
```

</details>

> 第二十八条　本条例规定的不文明行为，法律、法规已规定法律责任的，从其规定;法律、法规未规定法律责任的，依照本条例的规定执行。

[第 28 条 · 法律责任适用顺序 · 查看 Lean 形式化](日照市文明行为促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律责任适用顺序。对本条例规定的不文明行为，先适用已规定责任的法律、法规，否则依照本条例。 -/
inductive A28Basis where
  | lawsAndRegulations | thisOrdinance
  deriving DecidableEq

def a28Basis (lawProvides regulationProvides : Bool) : A28Basis :=
  if lawProvides || regulationProvides then .lawsAndRegulations else .thisOrdinance

theorem a28_statute_takes_precedence (regulationProvides : Bool) :
    a28Basis true regulationProvides = .lawsAndRegulations := by rfl

example : a28Basis false true = .lawsAndRegulations := by decide
example : a28Basis false false = .thisOrdinance := by decide
```

</details>

### [日照市文物保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c)

索引公布日 2020-09-25，施行日 2021-01-01。

> 第三条　在本市行政区域内，下列文物依法受保护：
> （一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑和石刻、壁画；
> （二）与重大历史事件、革命运动或者著名人物有关的，以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑；
> （三）历史上各时代珍贵的艺术品、工艺美术品；
> （四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿、图书资料和影音像资料等；
> （五）反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物；
> （六）法律、法规规定的其他文物。
> 具有科学价值的古脊椎动物化石和古人类化石同文物一样受保护。

[第 3 条 · 珍贵艺术品保护 · 查看 Lean 形式化](日照市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 珍贵艺术品保护。本市行政区域内各时代的珍贵艺术品依法受保护。 -/
def protectedArtworkApplies (withinCity preciousArtwork : Bool) : Bool :=
  withinCity && preciousArtwork

theorem protectedArtwork (withinCity preciousArtwork : Bool) (h : protectedArtworkApplies withinCity preciousArtwork = true) : preciousArtwork = true := by
  cases withinCity <;> cases preciousArtwork <;> simp_all [protectedArtworkApplies]

example : protectedArtworkApplies true true = true := by decide
example : protectedArtworkApplies true false = false := by decide
```

</details>

> 第十四条　在文物保护单位的保护范围内，禁止下列行为:
> （一）擅自设置户外广告设施、修建构筑物或者栽植移植大型乔木；
> （二）修建人造景点；
> （三）存放易燃、易爆、有毒、有腐蚀性、有放射性等危害文物安全的物品；
> （四）擅自进行爆破、钻探、挖掘等作业；
> （五）建窑、取土、采石、开矿、毁林、排污、深翻土地；
> （六）进行与文物保护无关的其他建设工程；
> （七）其他可能影响文物保护单位安全及其环境的行为。

[第 14 条 · 保护范围内修建人造景点 · 查看 Lean 形式化](日照市文物保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内修建人造景点。文物保护单位保护范围内禁止修建人造景点。 -/
def artificialAttractionProhibitedApplies (insideProtectionBoundary buildsArtificialAttraction : Bool) : Bool :=
  insideProtectionBoundary && buildsArtificialAttraction

theorem artificialAttractionProhibited (insideProtectionBoundary buildsArtificialAttraction : Bool) (h : artificialAttractionProhibitedApplies insideProtectionBoundary buildsArtificialAttraction = true) : buildsArtificialAttraction = true := by
  cases insideProtectionBoundary <;> cases buildsArtificialAttraction <;> simp_all [artificialAttractionProhibitedApplies]

example : artificialAttractionProhibitedApplies true true = true := by decide
example : artificialAttractionProhibitedApplies true false = false := by decide
```

</details>

### [日照市日照绿茶保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57)

索引公布日 2024-11-25，施行日 2025-04-01。

> 第十四条　市、县（区）人民政府农业农村主管部门应当制定茶园病虫害防控方案，监测茶园病虫害发生发展情况，开展茶园病虫害预测预报，实现茶园病虫害精准防控。

[第 14 条 · 茶园病虫害防控职责 · 查看 Lean 形式化](日照市日照绿茶保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 茶园病虫害防控职责。市、县区农业农村主管部门应制定方案，监测发生发展情况并开展预测预报。 -/
def a14DutiesMet (plan monitoring forecast : Bool) : Bool :=
  plan && monitoring && forecast

theorem a14_requires_forecasting (plan monitoring : Bool) :
    a14DutiesMet plan monitoring false = false := by
  simp [a14DutiesMet]

example : a14DutiesMet true true true = true := by decide
example : a14DutiesMet false true true = false := by decide
```

</details>

### [日照市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd)

索引公布日 2022-09-26，施行日 2023-01-01。

> 第十五条　下列公共建筑未配建停车位或者配建的停车位未达到配建标准和设计规范，客观条件允许的，应当补建或者改建：
> （一）火车站、道路客运站、客运码头、机场以及公共交通与自用车辆换乘的枢纽站；
> （二）体育场（馆）、影（剧）院、图书馆、医院、学校、会展场所、旅游景点、贸易市场、商务办公楼等公共建筑。

[第 15 条 · 所列公共建筑的车位补建或改建义务 · 查看 Lean 形式化](日照市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列公共建筑的车位补建或改建义务。所列公共建筑欠缺停车位或停车位未达配建标准和设计规范，且客观条件允许时，应当补建或者改建 -/
def parkingRetrofitRequired (coveredBuilding missingSpaces deficientSpaces feasible : Bool) :
    Bool :=
  coveredBuilding && (missingSpaces || deficientSpaces) && feasible

theorem retrofitNeedsFeasibleConditions (coveredBuilding missingSpaces deficientSpaces : Bool) :
    parkingRetrofitRequired coveredBuilding missingSpaces deficientSpaces false = false := by
  simp [parkingRetrofitRequired]

example : parkingRetrofitRequired true false true true = true := by decide
example : parkingRetrofitRequired false true true true = false := by decide
```

</details>

> 第三十三条　除机械式立体停车场外，实行政府定价或者政府指导价的公共停车场应当给予车辆不少于三十分钟的免费停放时间，机场、车站、码头、医院配建停车场的免费停放时间应当适当延长。
> 军车、警车、消防车、行政执法车、救护车、工程抢险车、市政服务车等在执行公务时实行免费停放。
> 残疾人持公安机关交通管理部门核发的残疾人专用驾驶证驾驶残疾人本人专用车辆，在公共停车场和住宅小区临时停车场停放时，免收停车费。

[第 33 条 · 第一款公共停车场三十分钟免费下限 · 查看 Lean 形式化](日照市机动车停车条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公共停车场三十分钟免费下限。政府定价或政府指导价的公共停车场适用，机械式立体停车场除外，特定配建停车场的适当延长另依原文 -/
def publicParkingFreeMinimumMet
    (publicLot governmentPrice guidancePrice mechanical : Bool) (freeMinutes : Nat) : Bool :=
  !(publicLot && (governmentPrice || guidancePrice) && !mechanical) ||
    decide (30 ≤ freeMinutes)

theorem governmentPricedPublicLotBelowMinimum (freeMinutes : Nat) (short : freeMinutes < 30) :
    publicParkingFreeMinimumMet true true false false freeMinutes = false := by
  simp [publicParkingFreeMinimumMet, Nat.not_le.mpr short]

example : publicParkingFreeMinimumMet true false true false 30 = true := by decide
example : publicParkingFreeMinimumMet true false true false 29 = false := by decide
example : publicParkingFreeMinimumMet true true false true 0 = true := by decide
```

</details>

### [日照市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd)

索引公布日 2026-01-27，施行日 2026-05-01。

> 第四十八条　海上军事管辖区和军用船舶、海上设施的内部海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。

[第 48 条 · 条例适用范围的排除 · 查看 Lean 形式化](日照市海上交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围的排除。本条排除军事管理范围内列明的三类管理事项。 -/
def excludedByArticle48 (listedInternalTrafficManagement militaryNavigationMarkManagement
    militaryPurposeActivityManagement : Bool) : Bool :=
  listedInternalTrafficManagement || militaryNavigationMarkManagement || militaryPurposeActivityManagement

theorem any_listed_category_excludes_application (internalTraffic navigationMarks purposeActivity : Bool)
    (listed : internalTraffic = true ∨ navigationMarks = true ∨ purposeActivity = true) :
    excludedByArticle48 internalTraffic navigationMarks purposeActivity = true := by
  cases internalTraffic <;> cases navigationMarks <;> cases purposeActivity <;>
    simp_all [excludedByArticle48]

example : excludedByArticle48 false true false = true := by decide
example : excludedByArticle48 true false false = true := by decide
example : excludedByArticle48 false false true = true := by decide
example : excludedByArticle48 false false false = false := by decide
```

</details>

> 第四十九条　本条例自2026年5月1日起施行。

[第 49 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [日照市海岸带保护与利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十六条　在海岸带范围内，除严格保护区域和限制开发区域以外的区域，划为优化利用区域。

[第 16 条 · 海岸带内优化利用区域的划分 · 查看 Lean 形式化](日照市海岸带保护与利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带内优化利用区域的划分。海岸带内且不属于严格保护区域或者限制开发区域的区域，划为优化利用区域。 -/
def classifiesAsOptimizedUse (inCoastalZone strictlyProtected restrictedDevelopment : Bool) : Bool :=
  inCoastalZone && !(strictlyProtected || restrictedDevelopment)

theorem protected_or_restricted_excludes_optimized_use (strictlyProtected restrictedDevelopment : Bool)
    (excluded : strictlyProtected || restrictedDevelopment = true) :
    classifiesAsOptimizedUse true strictlyProtected restrictedDevelopment = false := by
  cases strictlyProtected <;> cases restrictedDevelopment <;> simp_all [classifiesAsOptimizedUse]

example : classifiesAsOptimizedUse true false false = true := by decide
example : classifiesAsOptimizedUse true true false = false := by decide
example : classifiesAsOptimizedUse false false false = false := by decide
```

</details>

### [日照市海洋牧场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62)

索引公布日 2022-01-21，施行日 2022-05-01。

> 第二十七条　在海洋牧场海域实施增殖放流活动，应当对放流苗种进行检验检疫，严格执行水生生物增殖放流相关规定，严防外来有害物种入侵。

[第 27 条 · 海洋牧场海域的增殖放流活动所涉程序义务 · 查看 Lean 形式化](日照市海洋牧场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋牧场海域的增殖放流活动所涉程序义务。在海洋牧场海域开展增殖放流的活动适用检验检疫和执行相关规定的要求。 -/
def meetsReleaseProceduralDuties (inRanchWaters stockEnhancement inspectionAndQuarantine
    followsApplicableRules : Bool) : Bool :=
  !(inRanchWaters && stockEnhancement) || (inspectionAndQuarantine && followsApplicableRules)

theorem procedural_duties_are_cumulative (inspectionAndQuarantine followsApplicableRules : Bool) :
    meetsReleaseProceduralDuties true true inspectionAndQuarantine followsApplicableRules = true ↔
      inspectionAndQuarantine = true ∧ followsApplicableRules = true := by
  cases inspectionAndQuarantine <;> cases followsApplicableRules <;> decide

example : meetsReleaseProceduralDuties true true true true = true := by decide
example : meetsReleaseProceduralDuties true true true false = false := by decide
example : meetsReleaseProceduralDuties true true false true = false := by decide
```

</details>

### [日照市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c)

索引公布日 2024-11-25，施行日 2025-04-01。

> 第二十条　前期物业服务期间，建设单位已经注销或者无法履行相关义务，但是尚未成立业主大会的，物业服务人应当自退出物业服务区域六个月前书面告知业主以及物业所在地乡镇人民政府、街道办事处。
> 乡镇人民政府、街道办事处应当在物业服务人退出前，依法组织业主决定管理模式。

[第 20 条 · 第一款退出前书面告知的触发及期限 · 查看 Lean 形式化](日照市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款退出前书面告知的触发及期限。前期物业服务期间，建设单位注销或无法履责且业主大会尚未成立时，物业服务人须提前六个月向规定对象书面告知 -/
def exitNoticeRequired (preliminary deregistered unable assemblyEstablished : Bool) : Bool :=
  preliminary && (deregistered || unable) && !assemblyEstablished

def sixMonthWrittenNotice
    (ownersNotified townshipOrSubdistrictNotified inWriting : Bool) (monthsBeforeExit : Nat) :
    Bool :=
  ownersNotified && townshipOrSubdistrictNotified && inWriting && decide (6 ≤ monthsBeforeExit)

theorem noticeTriggerExcludesEstablishedAssembly (preliminary deregistered unable : Bool) :
    exitNoticeRequired preliminary deregistered unable true = false := by
  simp [exitNoticeRequired]

example : exitNoticeRequired true false true false = true := by decide
example : sixMonthWrittenNotice true true true 6 = true := by decide
example : sixMonthWrittenNotice true true true 5 = false := by decide
example : sixMonthWrittenNotice true false true 6 = false := by decide
```

</details>

> 第五十八条　业主、物业使用人不得违反法律、法规以及管理规约、临时管理规约，将住宅（含车库、储藏室）改变为经营性用房。业主将住宅改变为经营性用房的，除遵守法律、法规以及管理规约以外，应当经有利害关系的业主一致同意。

[第 58 条 · 第一款住宅改变为经营性用房的条件 · 查看 Lean 形式化](日照市物业管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款住宅改变为经营性用房的条件。业主和物业使用人不得违规改变住宅用途，业主改变住宅用途还须取得利害关系业主的一致同意 -/
def residentialBusinessConversionMeetsArticle
    (owner compliesWithLaws compliesWithCovenants unanimousInterestedOwners : Bool) : Bool :=
  compliesWithLaws && compliesWithCovenants && (!owner || unanimousInterestedOwners)

theorem ownerConversionRequiresUnanimousConsent (laws covenants : Bool) :
    residentialBusinessConversionMeetsArticle true laws covenants false = false := by
  simp [residentialBusinessConversionMeetsArticle]

example : residentialBusinessConversionMeetsArticle true true true true = true := by decide
example : residentialBusinessConversionMeetsArticle true true false true = false := by decide
```

</details>

### [日照市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，促进生活垃圾减量化、资源化和无害化。

[第 3 条 · 政府推动和全民参与 · 查看 Lean 形式化](日照市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府推动和全民参与。生活垃圾分类管理遵循政府推动、全民参与原则。 -/
def sortingGovernanceApplies (governmentPromoted publicParticipates : Bool) : Bool :=
  governmentPromoted && publicParticipates

theorem sortingGovernance (governmentPromoted publicParticipates : Bool) (h : sortingGovernanceApplies governmentPromoted publicParticipates = true) : publicParticipates = true := by
  cases governmentPromoted <;> cases publicParticipates <;> simp_all [sortingGovernanceApplies]

example : sortingGovernanceApplies true true = true := by decide
example : sortingGovernanceApplies true false = false := by decide
```

</details>

> 第八条　生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的纸类、塑料、金属、玻璃、织物等；
> （二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废弃的充电电池、纽扣电池、荧光灯管、含汞温度计、药品、杀虫剂、消毒剂和油漆等；
> （三）厨余垃圾，是指易腐的、含有机质的生活垃圾，包括家庭日常生活中产生的食材废料、废弃食物等家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，农贸市场、农产品批发市场产生的蔬菜瓜果垃圾、腐肉、水产品等其他厨余垃圾；
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的其他生活垃圾。
> 市人民政府城市管理主管部门应当根据分类标准编制生活垃圾分类具体目录，报市人民政府批准后公布。

[第 8 条 · 生活垃圾分类目录公布程序 · 查看 Lean 形式化](日照市生活垃圾分类管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类目录公布程序。市城管主管部门依分类标准编制具体目录并报市政府批准后公布。 -/
def directoryReadyForPublicationApplies (compiledToStandards cityGovernmentApproved : Bool) : Bool :=
  compiledToStandards && cityGovernmentApproved

theorem directoryReadyForPublication (compiledToStandards cityGovernmentApproved : Bool) (h : directoryReadyForPublicationApplies compiledToStandards cityGovernmentApproved = true) : cityGovernmentApproved = true := by
  cases compiledToStandards <;> cases cityGovernmentApproved <;> simp_all [directoryReadyForPublicationApplies]

example : directoryReadyForPublicationApplies true true = true := by decide
example : directoryReadyForPublicationApplies true false = false := by decide
```

</details>

> 第十八条　生活垃圾应当按照下列规定分类处理：
> （一）可回收物由再生资源回收经营者进行回收利用；
> （二）有害垃圾按照国家、省有关规定进行无害化处理；属于危险废物的，按照危险废物处置；
> （三）厨余垃圾应当按照规定交由厨余垃圾处置单位集中处理，或者就近就地资源化利用；
> （四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。

[第 18 条 · 厨余垃圾处理路径 · 查看 Lean 形式化](日照市生活垃圾分类管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厨余垃圾处理路径。厨余垃圾按照规定交由处置单位集中处理，或就近就地资源化利用。 -/
def foodWasteTreatmentApplies (compliantCentralTreatment localResourceRecovery : Bool) : Bool :=
  compliantCentralTreatment || localResourceRecovery

theorem foodWasteTreatment (localResourceRecovery : Bool) : foodWasteTreatmentApplies true localResourceRecovery = true := by rfl

example : foodWasteTreatmentApplies true false = true := by decide
example : foodWasteTreatmentApplies false false = false := by decide
```

</details>

### [日照市阳光海岸生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第四条　阳光海岸生态保护坚持中国共产党的领导，实行政府主导、部门分工负责、社会共同参与的保护体制。

[第 4 条 · 保护体制 · 查看 Lean 形式化](日照市阳光海岸生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护体制。生态保护坚持党的领导，实行政府主导、部门分工负责和社会共同参与。 -/
def a4System (party government departments society : Bool) : Bool :=
  party && government && departments && society

theorem a4_requires_government_lead (party departments society : Bool) :
    a4System party false departments society = false := by
  simp [a4System]

example : a4System true true true true = true := by decide
example : a4System true true false true = false := by decide
```

</details>

> 第七条　阳光海岸范围内拥有土地、海域使用权或者经合法授权管理并承担管理义务的事业单位、国有企业、村民委员会、居民委员会，是阳光海岸生态保护的管理单位，负责沿海防护林、沙滩、湿地、礁石、海域以及自然岸线、公共设施的日常管理维护。

[第 7 条 · 管理单位认定 · 查看 Lean 形式化](日照市阳光海岸生态保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理单位认定。在范围内，列举的组织具有土地使用权或海域使用权，或者经合法授权管理且承担管理义务，即纳入管理单位。 -/
def a7Manager (inArea listedOrganization landRight seaRight authorization duty : Bool) : Bool :=
  inArea && listedOrganization && (landRight || seaRight || (authorization && duty))

theorem a7_authorization_requires_duty :
    a7Manager true true false false true false = false := by decide

example : a7Manager true true false true false false = true := by decide
example : a7Manager true false true false true true = false := by decide
```

</details>

> 第二十四条　东港区人民政府、山海天管委会负责其管理海域的海洋垃圾污染防治，建立健全海洋垃圾监测、清理制度，统筹规划、建设陆域接收、转运、处理海洋垃圾的设施，明确有关部门、街道、企业事业单位等的海洋垃圾管控区域，建立海洋垃圾监测、拦截、收集、打捞、运输、处理体系并组织实施，采取有效措施鼓励、支持公众参与上述活动。

[第 24 条 · 管理海域污染防治 · 查看 Lean 形式化](日照市阳光海岸生态保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理海域污染防治。东港区人民政府和山海天管委会分别在所管海域承担污染防治责任，涵盖制度、设施、管控区域、实施体系和公众参与。 -/
def a24DutiesMet (monitoringCleanup landFacilities controlAreas implementedSystem publicSupport : Bool) : Bool :=
  monitoringCleanup && landFacilities && controlAreas && implementedSystem && publicSupport

theorem a24_requires_control_areas (monitoringCleanup landFacilities implementedSystem publicSupport : Bool) :
    a24DutiesMet monitoringCleanup landFacilities false implementedSystem publicSupport = false := by
  simp [a24DutiesMet]

example : a24DutiesMet true true true true true = true := by decide
example : a24DutiesMet true false true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [日照市12345政务服务便民热线条例](原文/日照市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](日照市12345政务服务便民热线条例.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [4](日照市12345政务服务便民热线条例.lean#L57) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 9 条 · 公示公开要求](条文补录2401.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 分项义务](条文补录301.lean#L37) · [第 12 条 · 分项义务](条文补录301.lean#L57) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 14 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 15 条 · 条件权利行使](条文补录901.lean#L12) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [17](日照市12345政务服务便民热线条例.lean#L28) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 22 条 · 当场办理](条文补录1201.lean#L13) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 24 条 · 并列两项任务](条文补录1101.lean#L13) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 分句条件禁止](条文补录601.lean#L27) · [第 28 条 · 义务](行为规范001.lean#L12) · [第 29 条 · 直接负责事项](条文补录801.lean#L26) · [第 30 条 · 任一情形](条文补录001.lean#L14) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 32 条 · 周期办理](条文补录1201.lean#L39) · [第 33 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L16) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 36 条 · 义务](行为规范001.lean#L20) · [第 37 条 · 义务](行为规范001.lean#L24) · [第 38 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L9) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 43 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L32) |
| [日照市全民健身促进条例](原文/日照市全民健身促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L95) · [3](日照市全民健身促进条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 并列三项任务](条文补录1101.lean#L156) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 分项禁止](条文补录301.lean#L112) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 11 条 · 逐年办理](条文补录1201.lean#L91) · [第 12 条 · 义务](行为规范001.lean#L46) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 14 条 · 办理程度核对](条文补录2501.lean#L26) · [第 15 条 · 义务与禁止](条文补录601.lean#L53) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 18 条 · 规划方案核对](条文补录1401.lean#L13) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 20 条 · 两项禁止](条文补录601.lean#L66) · [第 21 条 · 会同办理](条文补录1201.lean#L104) · [第 22 条 · 提前量](条文补录101.lean#L24) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 办理管理主体](条文补录2201.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L132) · [第 26 条 · 办理管理主体](条文补录2201.lean#L25) · [第 27 条 · 并列三项任务](条文补录1101.lean#L169) · [第 28 条 · 并列三项任务](条文补录1101.lean#L182) · [第 29 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 30 条 · 推动职责核对](条文补录2801.lean#L91) · [第 31 条 · 并列三项任务](条文补录1101.lean#L195) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 34 条 · 办理管理主体](条文补录2201.lean#L38) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 何时开始施行](条文补录001.lean#L75) |
| [日照市公园条例](原文/日照市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14204.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 并列义务](条文补录401.lean#L15) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 7 条 · 决定审批主体](条文补录2201.lean#L51) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 义务和权利分句分别核对](条文补录10301.lean#L12) · [第 10 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 11 条 · 分项义务](条文补录301.lean#L156) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 14 条 · 规划方案核对](条文补录1401.lean#L26) · [第 15 条 · 条件禁止](条文补录401.lean#L28) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 22 条 · 两项禁止](条文补录601.lean#L92) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 26 条 · 分项义务](条文补录301.lean#L178) · [第 27 条 · 分项义务](条文补录301.lean#L202) · [第 28 条 · 义务](行为规范001.lean#L53) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L57) · [第 31 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 32 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 33 条 · 条件义务](条文补录401.lean#L54) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 35 条 · 规定要求核对](条文补录1401.lean#L52) · [第 36 条 · 规定要求核对](条文补录1401.lean#L65) · [37](日照市公园条例.lean#L11) · [38](日照市公园条例.lean#L39) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 40 条 · 办理管理主体](条文补录2201.lean#L64) · [第 41 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 42 条 · 完整前件与应办分支](条文补录14801.lean#L11) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 罚款上限](条文补录101.lean#L38) · [第 45 条 · 罚款区间](数值规则.lean#L37) · [第 46 条 · 罚款上限](条文补录101.lean#L49) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 49 条 · 何时开始施行](条文补录001.lean#L88) |
| [日照市养老服务条例](原文/日照市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [3](日照市养老服务条例.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L238) · [5](日照市养老服务条例.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 分项义务](条文补录301.lean#L265) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L12) · [11](日照市养老服务条例.lean#L44) · [12](日照市养老服务条例.lean#L58) · [第 13 条 · 分句条件义务](条文补录601.lean#L105) · [第 14 条 · 并列两项任务](条文补录1101.lean#L208) · [第 15 条 · 可选办理方式](条文补录3101.lean#L12) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L63) · [17](日照市养老服务条例.lean#L73) · [第 18 条 · 会同办理](条文补录1201.lean#L117) · [19](日照市养老服务条例.lean#L94) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [23](日照市养老服务条例.lean#L114) · [第 24 条 · 支持事项](条文补录1501.lean#L82) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 28 条 · 义务](行为规范001.lean#L68) · [第 29 条 · 义务](行为规范001.lean#L72) · [第 30 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L76) · [第 33 条 · 支持事项](条文补录1501.lean#L96) · [第 34 条 · 鼓励事项](条文补录1501.lean#L110) · [第 35 条 · 并列三项任务](条文补录1101.lean#L221) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L51) · [38](日照市养老服务条例.lean#L130) · [第 39 条 · 责任转致核对](条文补录3301.lean#L12) · [第 40 条 · 罚款区间](数值规则.lean#L50) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 42 条 · 何时开始施行](条文补录001.lean#L101) |
| [日照市制定地方性法规条例](原文/日照市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 规定要求核对](条文补录1401.lean#L78) · [第 4 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 8 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 12 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 13 条 · 派员职责核对](条文补录2801.lean#L104) · [第 14 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 17 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 19 条 · 过半数](条文补录101.lean#L62) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L117) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 29 条 · 条件义务](条文补录401.lean#L80) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 报告报送要求](条文补录2401.lean#L24) · [33](日照市制定地方性法规条例.lean#L13) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L75) · [第 38 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 39 条 · 可选办理方式](条文补录3101.lean#L82) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 44 条 · 决定审批主体](条文补录2201.lean#L77) · [第 45 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 46 条 · 过半数](条文补录101.lean#L90) · [第 47 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 49 条 · 办理程度核对](条文补录2501.lean#L39) · [第 50 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 51 条 · 并列行为核对](条文补录2301.lean#L40) · [第 52 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 53 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 55 条 · 日数余量](条文补录001.lean#L114) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 58 条 · 主体许可行为](条文补录901.lean#L25) · [第 59 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 60 条 · 何时开始施行](条文补录14202.lean#L14) |
| [日照市大气污染防治条例](原文/日照市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L285) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L83) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L234) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 并列两项任务](条文补录1101.lean#L247) · [9](日照市大气污染防治条例.lean#L11) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L87) · [第 12 条 · 规定要求核对](条文补录1401.lean#L104) · [第 13 条 · 办理管理主体](条文补录2201.lean#L90) · [第 14 条 · 条件义务](条文补录401.lean#L93) · [第 15 条 · 层级履行核对](条文补录4701.lean#L88) · [第 16 条 · 会同办理](条文补录1201.lean#L130) · [第 17 条 · 义务](行为规范001.lean#L91) · [第 18 条 · 制定文件](条文补录1601.lean#L77) · [第 19 条 · 制定文件](条文补录1601.lean#L90) · [第 20 条 · 提前量](条文补录101.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 22 条 · 鼓励事项](条文补录1501.lean#L124) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [25](日照市大气污染防治条例.lean#L26) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 27 条 · 层级履行核对](条文补录4701.lean#L103) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 29 条 · 主体许可行为](条文补录901.lean#L38) · [第 30 条 · 周期办理](条文补录1201.lean#L156) · [第 31 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [32](日照市大气污染防治条例.lean#L40) · [第 33 条 · 办理程度核对](条文补录2501.lean#L65) · [第 34 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 37 条 · 并列行为核对](条文补录2301.lean#L68) · [第 38 条 · 层级履行核对](条文补录4701.lean#L118) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L26) · [40](日照市大气污染防治条例.lean#L63) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 42 条 · 制定文件](条文补录1601.lean#L103) · [第 43 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 44 条 · 罚款区间](数值规则.lean#L63) · [第 45 条 · 罚款区间](条文补录001.lean#L129) · [第 46 条 · 罚款区间](条文补录001.lean#L142) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 48 条 · 何时开始施行](条文补录14401.lean#L14) |
| [日照市文明行为促进条例](原文/日照市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [8](日照市文明行为促进条例.lean#L11) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 14 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L260) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 17 条 · 明示途径核对](条文补录2701.lean#L77) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 20 条 · 办理依据核对](条文补录3801.lean#L12) · [第 21 条 · 并列两项任务](条文补录1101.lean#L273) · [第 22 条 · 并列义务](条文补录401.lean#L106) · [第 23 条 · 义务](行为规范001.lean#L102) · [第 24 条 · 村居委员会职责](条文补录701.lean#L53) · [第 25 条 · 及时办理](条文补录1201.lean#L169) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L182) · [28](日照市文明行为促进条例.lean#L38) · [第 29 条 · 任一情形](条文补录001.lean#L159) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 31 条 · 罚款上限](条文补录101.lean#L116) · [第 32 条 · 罚款区间](数值规则.lean#L76) · [第 33 条 · 罚款上限](条文补录101.lean#L127) · [第 34 条 · 罚款区间](条文补录001.lean#L175) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 36 条 · 何时开始施行](条文补录001.lean#L189) |
| [日照市文物保护条例](原文/日照市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L317) · [3](日照市文物保护条例.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 主体许可行为](条文补录901.lean#L51) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 13 条 · 层级履行核对](条文补录4701.lean#L148) · [14](日照市文物保护条例.lean#L32) · [第 15 条 · 协调关系核对](条文补录2701.lean#L90) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 18 条 · 征求职责核对](条文补录2801.lean#L130) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 工作日数余量](条文补录001.lean#L202) · [第 26 条 · 日数余量](条文补录001.lean#L217) · [第 27 条 · 层级履行核对](条文补录4701.lean#L163) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 29 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 30 条 · 办理程度核对](条文补录2501.lean#L104) · [第 31 条 · 义务](行为规范001.lean#L109) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 36 条 · 并列三项任务](条文补录1101.lean#L286) · [第 37 条 · 期限余量](数值规则.lean#L89) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 39 条 · 罚款上限](条文补录101.lean#L138) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 42 条 · 何时开始施行](条文补录001.lean#L235) |
| [日照市日照绿茶保护管理条例](原文/日照市日照绿茶保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L120) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 11 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 12 条 · 加强工作](条文补录1701.lean#L38) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [14](日照市日照绿茶保护管理条例.lean#L11) · [第 15 条 · 数量下限](条文补录101.lean#L149) · [第 16 条 · 禁止行为](条文补录001.lean#L248) · [第 17 条 · 并列三项任务](条文补录1101.lean#L299) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 20 条 · 规定要求核对](条文补录1401.lean#L117) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 24 条 · 层级履行核对](条文补录4701.lean#L178) · [第 25 条 · 会同职责核对](条文补录2801.lean#L143) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 数量下限](条文补录101.lean#L162) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L124) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 34 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 并列三项任务](条文补录1101.lean#L312) · [第 36 条 · 并列两项任务](条文补录1101.lean#L325) · [第 37 条 · 责任转致核对](条文补录3301.lean#L26) · [第 38 条 · 罚款区间](数值规则.lean#L102) · [第 39 条 · 责令事项核对](条文补录2601.lean#L12) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 何时开始施行](条文补录001.lean#L266) |
| [日照市机动车停车条例](原文/日照市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 直接负责事项](条文补录801.lean#L131) · [第 8 条 · 层级履行核对](条文补录4701.lean#L193) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 可选办理方式](条文补录3101.lean#L96) · [15](日照市机动车停车条例.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 18 条 · 层级履行核对](条文补录4701.lean#L208) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 21 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 22 条 · 主语或事项与履行记录](条文补录14802.lean#L30) · [第 23 条 · 可选办理方式](条文补录3101.lean#L110) · [第 24 条 · 条件义务](条文补录401.lean#L158) · [第 25 条 · 限定方式与履行义务](条文补录14206.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L170) · [第 27 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 29 条 · 鼓励事项](条文补录1501.lean#L166) · [第 30 条 · 期限余量](数值规则.lean#L115) · [第 31 条 · 义务](行为规范001.lean#L131) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [33](日照市机动车停车条例.lean#L29) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 35 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L11) · [第 36 条 · 两项禁止](条文补录601.lean#L183) · [第 37 条 · 分项义务](条文补录301.lean#L333) · [第 38 条 · 分项义务](条文补录301.lean#L356) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 40 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 42 条 · 禁止](行为规范001.lean#L135) · [第 43 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 44 条 · 同版引款前件](条文补录10201.lean#L12) · [第 45 条 · 罚款区间](条文补录001.lean#L279) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 49 条 · 何时开始施行](条文补录001.lean#L292) |
| [日照市海上交通安全条例](原文/日照市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 10 条 · 并列两项任务](条文补录1101.lean#L338) · [第 11 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 12 条 · 并列行为核对](条文补录2301.lean#L82) · [第 13 条 · 义务](行为规范001.lean#L142) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 并列行为核对](条文补录2301.lean#L96) · [第 18 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 19 条 · 义务](行为规范001.lean#L146) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 21 条 · 列举情形之一](条文补录301.lean#L377) · [第 22 条 · 全部条件](条文补录001.lean#L305) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 阶段义务](条文补录501.lean#L41) · [第 25 条 · 条件义务](条文补录401.lean#L171) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 27 条 · 并列义务](条文补录401.lean#L184) · [第 28 条 · 并列依据核对](条文补录2301.lean#L110) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 30 条 · 义务与禁止](条文补录601.lean#L209) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 加强工作](条文补录1701.lean#L77) · [第 33 条 · 分项义务](条文补录301.lean#L399) · [第 34 条 · 分项义务](条文补录301.lean#L420) · [第 35 条 · 禁止行为](条文补录001.lean#L324) · [第 36 条 · 分项义务](条文补录301.lean#L441) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 40 条 · 鼓励事项](条文补录1501.lean#L180) · [第 41 条 · 义务](行为规范001.lean#L150) · [第 42 条 · 并列两项任务](条文补录1101.lean#L351) · [第 43 条 · 责任转致核对](条文补录3301.lean#L54) · [第 44 条 · 罚款上限](条文补录101.lean#L174) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [48](日照市海上交通安全条例.lean#L11) · [49](施行日期.lean#L1) |
| [日照市海岸带保护与利用管理条例](原文/日照市海岸带保护与利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L461) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 8 条 · 并列两项任务](条文补录1101.lean#L364) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 10 条 · 义务](行为规范001.lean#L157) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 12 条 · 规划方案核对](条文补录1401.lean#L130) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L97) · [16](日照市海岸带保护与利用管理条例.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 18 条 · 义务](行为规范001.lean#L161) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 22 条 · 会同办理](条文补录1201.lean#L195) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 24 条 · 禁止行为](条文补录001.lean#L345) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 26 条 · 协调关系核对](条文补录2701.lean#L129) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 33 条 · 并列三项任务](条文补录1101.lean#L377) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 37 条 · 并列两项任务](条文补录1101.lean#L390) · [第 38 条 · 并列两项任务](条文补录1101.lean#L403) · [第 39 条 · 并列四项任务](条文补录1101.lean#L416) · [第 40 条 · 统筹职责核对](条文补录2801.lean#L169) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 42 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 44 条 · 办理程度核对](条文补录2501.lean#L156) · [第 45 条 · 鼓励事项](条文补录1501.lean#L194) · [第 46 条 · 加强工作](条文补录1701.lean#L90) · [第 47 条 · 条件义务](条文补录401.lean#L197) · [第 48 条 · 及时办理](条文补录1201.lean#L208) · [第 49 条 · 义务](行为规范001.lean#L165) · [第 50 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 52 条 · 罚款区间](条文补录001.lean#L364) · [第 53 条 · 罚款区间](数值规则.lean#L140) · [第 54 条 · 限期指令核对](条文补录2601.lean#L26) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 56 条 · 何时开始施行](条文补录14401.lean#L28) |
| [日照市海洋牧场管理条例](原文/日照市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L172) · [第 9 条 · 义务](行为规范001.lean#L176) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 条件义务](条文补录401.lean#L223) · [第 14 条 · 条件义务](条文补录401.lean#L236) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 鼓励事项](条文补录1501.lean#L208) · [第 17 条 · 鼓励事项](条文补录1501.lean#L222) · [第 18 条 · 并列四项任务](条文补录1101.lean#L429) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 21 条 · 分项义务](条文补录301.lean#L477) · [第 22 条 · 分项义务](条文补录301.lean#L498) · [第 23 条 · 阶段义务](条文补录501.lean#L54) · [第 24 条 · 分项义务](条文补录301.lean#L518) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 26 条 · 条件义务](条文补录401.lean#L249) · [27](日照市海洋牧场管理条例.lean#L11) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 30 条 · 并列两项任务](条文补录1101.lean#L442) · [第 31 条 · 义务](行为规范001.lean#L180) · [第 32 条 · 义务](行为规范001.lean#L184) · [第 33 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 34 条 · 罚款区间](条文补录001.lean#L377) · [第 35 条 · 罚款区间](数值规则.lean#L153) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 39 条 · 何时开始施行](条文补录001.lean#L391) |
| [日照市物业管理条例](原文/日照市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L539) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 机构身份与职责记录](条文补录14205.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L191) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 10 条 · 日数余量](条文补录001.lean#L404) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 义务](行为规范001.lean#L195) · [第 13 条 · 分项义务](条文补录301.lean#L555) · [第 14 条 · 适用语境与禁止行为](条文补录14206.lean#L28) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 17 条 · 数量上限](条文补录101.lean#L185) · [第 18 条 · 义务](行为规范001.lean#L199) · [第 19 条 · 日数余量](条文补录001.lean#L425) · [20](日照市物业管理条例.lean#L11) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 22 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 24 条 · 日数余量](条文补录001.lean#L443) · [第 25 条 · 列举事项的分项归属](条文补录14203.lean#L12) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 27 条 · 条件义务](条文补录401.lean#L262) · [第 28 条 · 日数余量](条文补录001.lean#L460) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 30 条 · 规定要求核对](条文补录1401.lean#L169) · [第 31 条 · 数量上限](条文补录101.lean#L204) · [第 32 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 33 条 · 期限余量](数值规则.lean#L166) · [第 34 条 · 日数余量](条文补录001.lean#L475) · [第 35 条 · 分项义务](条文补录301.lean#L581) · [第 36 条 · 任一情形](条文补录001.lean#L489) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 38 条 · 日数余量](条文补录001.lean#L508) · [第 39 条 · 任一情形](条文补录001.lean#L523) · [第 40 条 · 比例下限](条文补录101.lean#L217) · [第 41 条 · 日数余量](条文补录001.lean#L540) · [第 42 条 · 日数余量](条文补录001.lean#L554) · [第 43 条 · 义务](行为规范001.lean#L203) · [第 44 条 · 日数余量](条文补录001.lean#L568) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 46 条 · 日数余量](条文补录001.lean#L592) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 48 条 · 条件义务](条文补录401.lean#L275) · [第 49 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 50 条 · 会同分工核对](条文补录4401.lean#L12) · [第 51 条 · 义务](行为规范001.lean#L207) · [第 52 条 · 日数余量](条文补录001.lean#L615) · [第 53 条 · 条件许可行为](条文补录901.lean#L64) · [第 54 条 · 列举事项的分项归属](条文补录14203.lean#L29) · [第 55 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 56 条 · 条件义务](条文补录401.lean#L288) · [第 57 条 · 限定方式与履行义务](条文补录14206.lean#L45) · [58](日照市物业管理条例.lean#L34) · [第 59 条 · 条件禁止](条文补录401.lean#L301) · [第 60 条 · 并列义务](条文补录401.lean#L314) · [第 61 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 62 条 · 分句条件义务](条文补录601.lean#L261) · [第 63 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 64 条 · 条件义务](条文补录401.lean#L327) · [第 65 条 · 并列时效核对](条文补录2301.lean#L124) · [第 66 条 · 列举情形之一](条文补录301.lean#L606) · [第 67 条 · 办理管理主体](条文补录2201.lean#L103) · [第 68 条 · 条件许可行为](条文补录901.lean#L77) · [第 69 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 70 条 · 分项义务](条文补录301.lean#L632) · [第 71 条 · 分项义务](条文补录301.lean#L653) · [第 72 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 73 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 74 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 75 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 76 条 · 责任转致核对](条文补录3301.lean#L68) · [第 77 条 · 罚款区间](条文补录001.lean#L630) · [第 78 条 · 任一情形](条文补录001.lean#L643) · [第 79 条 · 罚款区间](条文补录001.lean#L658) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 81 条 · 何时开始施行](条文补录001.lean#L671) |
| [日照市生活垃圾分类管理条例](原文/日照市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L675) · [3](日照市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 条件义务](条文补录401.lean#L340) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L182) · [8](日照市生活垃圾分类管理条例.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L214) · [第 10 条 · 两项禁止](条文补录601.lean#L287) · [第 11 条 · 办理管理主体](条文补录2201.lean#L116) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 13 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 条件许可行为](条文补录901.lean#L90) · [第 15 条 · 分句条件义务](条文补录601.lean#L300) · [第 16 条 · 分项义务](条文补录301.lean#L691) · [第 17 条 · 分句条件义务](条文补录601.lean#L313) · [18](日照市生活垃圾分类管理条例.lean#L44) · [第 19 条 · 分项义务](条文补录301.lean#L712) · [第 20 条 · 会同办理](条文补录1201.lean#L221) · [第 21 条 · 并列义务](条文补录401.lean#L353) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 23 条 · 规定要求核对](条文补录1401.lean#L182) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 26 条 · 鼓励事项](条文补录1501.lean#L236) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 29 条 · 并列两项任务](条文补录1101.lean#L455) · [第 30 条 · 义务](行为规范001.lean#L218) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 35 条 · 并列两项任务](条文补录1101.lean#L468) · [第 36 条 · 义务](行为规范001.lean#L222) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 38 条 · 主体权利行使](条文补录901.lean#L103) · [第 39 条 · 层级履行核对](条文补录4701.lean#L223) · [第 40 条 · 责任转致核对](条文补录3301.lean#L82) · [第 41 条 · 罚款区间](条文补录001.lean#L684) · [第 42 条 · 罚款区间](条文补录001.lean#L697) · [第 43 条 · 罚款区间](数值规则.lean#L180) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 45 条 · 何时开始施行](条文补录14202.lean#L31) |
| [日照市阳光海岸生态保护条例](原文/日照市阳光海岸生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [4](日照市阳光海岸生态保护条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L229) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [7](日照市阳光海岸生态保护条例.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L233) · [第 9 条 · 义务](行为规范001.lean#L237) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 11 条 · 办理程度核对](条文补录2501.lean#L169) · [第 12 条 · 普遍义务](条文补录701.lean#L118) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L241) · [第 15 条 · 并列两项任务](条文补录1101.lean#L481) · [第 16 条 · 义务](行为规范001.lean#L245) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 18 条 · 明示途径核对](条文补录2701.lean#L168) · [第 19 条 · 禁止事项明示除外核对](条文补录8601.lean#L65) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [24](日照市阳光海岸生态保护条例.lean#L40) · [第 25 条 · 加强工作](条文补录1701.lean#L129) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 28 条 · 鼓励事项](条文补录1501.lean#L250) · [第 29 条 · 及时办理](条文补录1201.lean#L234) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 31 条 · 加强工作](条文补录1701.lean#L142) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 33 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 34 条 · 并列三项任务](条文补录1101.lean#L494) · [第 35 条 · 责任转致核对](条文补录3301.lean#L96) · [第 36 条 · 罚款区间](条文补录001.lean#L712) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 38 条 · 罚款区间](条文补录001.lean#L725) · [第 39 条 · 罚款区间](数值规则.lean#L193) · [第 40 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 42 条 · 何时开始施行](条文补录14202.lean#L45) |
| [日照市全域旅游促进条例](原文/日照市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L78) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列行为核对](条文补录2301.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 10 条 · 组织活动](条文补录1701.lean#L12) · [第 11 条 · 会同办理](条文补录1201.lean#L52) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 并列三项任务](条文补录1101.lean#L26) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 周期办理](条文补录1201.lean#L65) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L39) · [第 19 条 · 办理程度核对](条文补录2501.lean#L13) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 并列四项任务](条文补录1101.lean#L52) · [第 22 条 · 并列三项任务](条文补录1101.lean#L65) · [第 23 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 24 条 · 推进职责核对](条文补录2801.lean#L26) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 26 条 · 并列两项任务](条文补录1101.lean#L78) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 层级履行核对](条文补录4701.lean#L43) · [第 30 条 · 鼓励支持职责核对](条文补录2801.lean#L39) · [第 31 条 · 层级履行核对](条文补录4701.lean#L58) · [第 32 条 · 并列三项任务](条文补录1101.lean#L104) · [第 33 条 · 层级履行核对](条文补录4701.lean#L73) · [第 34 条 · 鼓励支持职责核对](条文补录2801.lean#L52) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 39 条 · 义务](行为规范001.lean#L35) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 41 条 · 并列三项任务](条文补录1101.lean#L117) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 43 条 · 鼓励支持职责核对](条文补录2801.lean#L65) · [第 44 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 45 条 · 并列四项任务](条文补录1101.lean#L130) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 47 条 · 并列三项任务](条文补录1101.lean#L143) · [第 48 条 · 义务](行为规范001.lean#L39) · [第 49 条 · 禁止行为](条文补录001.lean#L45) · [第 50 条 · 法律法规转致](条文补录1001.lean#L26) · [第 51 条 · 罚款上限](条文补录101.lean#L13) · [第 52 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 53 条 · 罚款区间](数值规则.lean#L11) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 55 条 · 何时开始施行](条文补录001.lean#L62) |
| [日照市饮用水水源地保护条例](原文/日照市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 并列两项任务](条文补录1101.lean#L507) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 8 条 · 义务](行为规范001.lean#L252) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 11 条 · 并列两项任务](条文补录1101.lean#L520) · [第 12 条 · 并列义务](条文补录401.lean#L379) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 16 条 · 普遍禁止](条文补录701.lean#L131) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 18 条 · 分项禁止](条文补录301.lean#L733) · [第 19 条 · 分项禁止](条文补录301.lean#L760) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 22 条 · 分句条件义务](条文补录601.lean#L326) · [第 23 条 · 加强工作](条文补录1701.lean#L155) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 25 条 · 层级履行核对](条文补录4701.lean#L238) · [第 26 条 · 周期办理](条文补录1201.lean#L260) · [第 27 条 · 组织职责核对](条文补录2801.lean#L195) · [第 28 条 · 阶段义务](条文补录501.lean#L80) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 30 条 · 并列四项任务](条文补录1101.lean#L533) · [第 31 条 · 并列行为核对](条文补录2301.lean#L138) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 33 条 · 罚款区间](数值规则.lean#L206) · [第 34 条 · 罚款区间](条文补录001.lean#L738) · [第 35 条 · 罚款区间](条文补录001.lean#L751) · [第 36 条 · 罚款区间](条文补录001.lean#L764) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 38 条 · 何时开始施行](条文补录14202.lean#L59) |
