# 亳州市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 374 / 374 个可计条号，其中 361 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [亳州国家历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402)

索引公布日 2017-11-20，施行日 2018-01-01。

> 第二十四条　建立历史建筑保护责任人制度。历史建筑的保护责任人按照下列规定确定：
> （一）国有历史建筑，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人；代管人、使用权人均不明确的，由市城乡规划主管部门会同文物主管部门、房产主管部门指定保护责任人，并予以公示；
> （二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明或者权属不清的，代管人为保护责任人；无代管人的，使用人为保护责任人。所有权人、代管人、使用人均不明确的，由市城乡规划主管部门会同文物主管部门、房产主管部门指定保护责任人，并予以公示。

[第 24 条 · 历史建筑保护责任人的指定和公示 · 查看 Lean 形式化](亳州国家历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑保护责任人的指定和公示。国有建筑的代管人、使用权人均不明确，或者非国有建筑的所有权人、代管人、使用人均不明确时，三主管部门协同指定责任人并公示 -/
def designationAndPublicationRequired (stateOwned ownerIdentified custodianIdentified
    userIdentified : Bool) : Bool :=
  (stateOwned || !ownerIdentified) && !custodianIdentified && !userIdentified

theorem knownCustodianPrecludesDesignation (stateOwned ownerIdentified userIdentified : Bool) :
    designationAndPublicationRequired stateOwned ownerIdentified true userIdentified = false := by
  cases stateOwned <;> cases ownerIdentified <;> rfl

example : designationAndPublicationRequired true true false false = true := by decide
example : designationAndPublicationRequired false false false false = true := by decide
example : designationAndPublicationRequired false true false false = false := by decide
```

</details>

### [亳州市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c)

施行日 2016-10-01。

> 第二十九条　法规部分条文的修改和废止程序，适用本规定。
> 法规部分条文被修改的，应当公布修改的决定和新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，应当公布废止的决定。

[第 29 条 · 第二款中修改与废止的公布义务 · 查看 Lean 形式化](亳州市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款中修改与废止的公布义务。部分条文被修改时公布修改决定和新文本；废止时公布废止决定，但由其他法规规定废止的除外。 -/
def amendmentPublicationsRequired (partiallyAmended : Bool) : Bool × Bool :=
  (partiallyAmended, partiallyAmended)

def repealDecisionPublicationRequired (repealed repealedByOtherRegulation : Bool) : Bool :=
  repealed && !repealedByOtherRegulation

theorem partialAmendmentRequiresBothPublications (partiallyAmended : Bool)
    (hAmended : partiallyAmended = true) :
    amendmentPublicationsRequired partiallyAmended = (true, true) := by
  simp [amendmentPublicationsRequired, hAmended]

theorem repealByOtherRegulationExemptsPublication (repealed : Bool) :
    repealDecisionPublicationRequired repealed true = false := by
  simp [repealDecisionPublicationRequired]

example : repealDecisionPublicationRequired true false = true := by decide
example : repealDecisionPublicationRequired true true = false := by decide
```

</details>

### [亳州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0)

索引公布日 2026-06-05，施行日 2026-10-01。

> 第二十五条　物业服务企业被解聘、不再续聘或者退出物业管理区域时，业主大会未选聘到新物业服务企业，经业主委员会申请，街道办事处（乡镇人民政府）应当指导、监督居（村）民委员会实施环境卫生、秩序维护、电梯运行等应急物业服务，费用由业主承担。

[第 25 条 · 应急物业服务的启动及费用 · 查看 Lean 形式化](亳州市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急物业服务的启动及费用。原物业服务企业被解聘、不再续聘或者退出管理区域，业主大会未选聘到新企业且业委会提出申请时，街道办事处或乡镇人民政府应指导、监督居委会或村委会实施应急物业服务，业主承担费用。 -/
def emergencyServiceDuties
    (dismissed notRenewed withdrew newEnterpriseSelected committeeApplied : Bool) : Bool × Bool :=
  let triggered := (dismissed || notRenewed || withdrew) &&
    !newEnterpriseSelected && committeeApplied
  (triggered, triggered)

theorem anyDepartureTriggersEmergencyServiceDuties (dismissed notRenewed withdrew : Bool)
    (hDeparture : (dismissed || notRenewed || withdrew) = true) :
    emergencyServiceDuties dismissed notRenewed withdrew false true = (true, true) := by
  simp [emergencyServiceDuties, hDeparture]

example : emergencyServiceDuties false true false false true = (true, true) := by decide
example : emergencyServiceDuties true false false true true = (false, false) := by decide
example : emergencyServiceDuties false false true false false = (false, false) := by decide
```

</details>

> 第三十八条　本条例自2026年10月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [亳州市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75)

国家库镜像公布日 2025-07-22，施行日 2025-10-01。

> 第九条　住宅电梯维护保养单位应当对其维护保养电梯的安全性能负责，遵守下列规定：
> （一）按照法律法规和电梯安全技术规范规定的相关要求制定住宅电梯维护保养方案，实施住宅电梯维护保养，真实填写维护保养记录；
> （二）进行现场作业时，持证作业人员不得少于一人，并采取必要的安全防护措施；
> （三）发现住宅电梯存在安全隐患且不能当场排除的，应当及时告知电梯使用单位暂停使用电梯，并提出处理建议；发现严重事故隐患的，及时向市场监督管理部门报告；
> （四）制定应急救援预案，应急救援电话保持二十四小时实时有效应答，接到电梯困人报告或者调度指令后，应当立即派出维护保养人员赶赴现场实施救援，除不可抗力外，城市建成区抵达时间不得超过三十分钟，其他区域不得超过一小时；
> （五）法律、法规和安全技术规范规定的其他规定。

[第 9 条 · 维护保养人员到场时限 · 查看 Lean 形式化](亳州市住宅电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide
```

</details>

### [亳州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十六条　公共厕所应当设置统一、规范、明显的标志，免费对外开放，专人负责管理，定期消毒，保持内外清洁、设施完好。
> 在公共场地举办大型文体娱乐、庆典、商贸、集会等活动，举办者应当在活动场地设置垃圾收集设施，根据需求设置临时厕所。活动结束后，及时恢复原状，保持场地整洁。
> 提倡商业服务窗口单位、宾馆饭店以及机关团体、企事业单位内部厕所在工作（营业）时间免费对外开放。

[第 26 条 · 第二款活动场地设施 · 查看 Lean 形式化](亳州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款活动场地设施。公共场地的大型活动须设置垃圾收集设施，有需求时还须设置临时厕所 -/
def eventSiteFacilityRequirement
    (publicSite largeCoveredEvent needsTemporaryToilets : Bool) :
    Bool × Bool :=
  let covered := publicSite && largeCoveredEvent
  (covered, covered && needsTemporaryToilets)

theorem largePublicEventFacilityRequirements
    (publicSite largeCoveredEvent needsTemporaryToilets : Bool)
    (h : (publicSite && largeCoveredEvent) = true) :
    eventSiteFacilityRequirement publicSite largeCoveredEvent needsTemporaryToilets =
      (true, needsTemporaryToilets) := by
  simp [eventSiteFacilityRequirement, h]

example : eventSiteFacilityRequirement true true true = (true, true) := by decide
example : eventSiteFacilityRequirement true true false = (true, false) := by decide
example : eventSiteFacilityRequirement false true true = (false, false) := by decide
```

</details>

### [亳州市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十五条　城市规划区内树木，任何单位和个人不得擅自迁移或砍伐。
> 城市树木更新，进行迁移或者砍伐的，城市绿化行政主管部门在报经本级人民政府批准前，应当组织专家论证，并公开向社会征求意见。
> 对人身安全和交通、管线设施安全等构成威胁的，养护管理责任人应当经城市绿化行政主管部门批准后迁移或砍伐。
> 树木需要迁移但无迁移价值的或者无法迁移、树木发生病虫害无法挽救或者自然枯死，确需砍伐的，应当经城市绿化行政主管部门批准。
> 经批准砍伐树木的，申请人应当按照伐一补一的原则，按照城市绿化行政主管部门确定的期限、地点和规格补植同种树木，并保证树木成活；确实无法补植的，应当按照城市绿化行政主管部门的要求采取其他补救措施。

[第 25 条 · 城市树木更新报批前的行政程序 · 查看 Lean 形式化](亳州市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市树木更新报批前的行政程序。因城市树木更新进行迁移或者砍伐的，绿化行政主管部门报本级政府批准前应组织专家论证并公开征求意见 -/
def renewalSubmissionCompliesWithProcedure (expertReviewBeforeSubmission
    publicInputBeforeSubmission : Bool) : Bool :=
  expertReviewBeforeSubmission && publicInputBeforeSubmission

theorem renewalSubmissionRequiresPublicInput (expertReviewBeforeSubmission : Bool) :
    renewalSubmissionCompliesWithProcedure expertReviewBeforeSubmission false = false := by
  cases expertReviewBeforeSubmission <;> rfl

example : renewalSubmissionCompliesWithProcedure true true = true := by decide
example : renewalSubmissionCompliesWithProcedure true false = false := by decide
example : renewalSubmissionCompliesWithProcedure false true = false := by decide
```

</details>

### [亳州市城市道路交通秩序管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第十一条　公安机关交通管理部门根据城市道路状况和交通流量，可以在限定时段、区域，对机动车、非机动车、行人采取限制通行、禁止通行等交通管理措施。除紧急情况外，需要采取上述措施的，应当提前向社会公告。

[第 11 条 · 提前公告 · 查看 Lean 形式化](亳州市城市道路交通秩序管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提前公告。在限时限区域的交通管理措施确有需要且情况不紧急时，应当提前向社会公告 -/
def advanceNoticeRequired (measureNeeded emergency : Bool) : Bool :=
  measureNeeded && !emergency

theorem advanceNoticeDependsOnEmergency (emergency : Bool) :
    advanceNoticeRequired true emergency = !emergency := by
  rfl

example : advanceNoticeRequired true false = true := by decide
example : advanceNoticeRequired true true = false := by decide
example : advanceNoticeRequired false false = false := by decide
```

</details>

> 第二十九条　违反本条例第十四条规定，未按照规定停放、临时停车妨碍其他车辆、行人通行的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场拒不改正的，处一百元罚款，可以将机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。

[第 29 条 · 妨碍通行的违规停车罚款 · 查看 Lean 形式化](亳州市城市道路交通秩序管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍通行的违规停车罚款。违反第十四条的停放或临时停车妨碍通行，且驾驶人不在现场或在现场拒不改正时，处一百元罚款 -/
def parkingFineYuan (violatesArticle14 obstructsTraffic driverPresent refusesCorrection : Bool)
    : Nat :=
  if violatesArticle14 && obstructsTraffic &&
      (!driverPresent || (driverPresent && refusesCorrection))
  then 100
  else 0

theorem noFineForPresentNonrefusingDriver :
    parkingFineYuan true true true false = 0 := by decide

example : parkingFineYuan true true false false = 100 := by decide
example : parkingFineYuan true true true true = 100 := by decide
example : parkingFineYuan true false false false = 0 := by decide
```

</details>

### [亳州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c)

索引公布日 2024-10-15，施行日 2024-12-01。

> 第十九条　市、县（区）人民政府和有关部门应当采取下列措施，建立养老服务人员培养、使用、评价、激励机制，逐步改善和提高养老服务从业人员的待遇：
> （一）支持本市高等学校、职业（技工）院校和培训机构开设养老服务相关专业或者课程，对在本市从事养老服务工作的毕业生按照有关规定给予入职奖励和补贴，对长期在家照顾失能等特殊困难老年人的赡养人、扶养人或者专门服务人员提供免费护理知识和技能培训；
> （二）实施养老服务从业人员职称评聘、技能等级认定制度，完善酬薪和福利保障机制，将行业紧缺、高技能的养老服务从业人员纳入本市人才目录，按照有关规定享受相关优待政策；
> （三）居家养老服务机构、养老机构内设医疗机构有医疗资质的医护从业人员，在继续教育、专业技能培训、职称评定、技能鉴定等方面与医疗机构同类专业技术人员享受同等待遇；
> （四）对符合条件的居家养老服务从业人员，按照有关规定给予职业技能培训补贴、职业技能鉴定（或者等级认定）补贴、社保补贴、岗位津贴等；
> （五）定期举办养老服务从业人员技能竞赛，支持推荐优秀养老从业人员参加各级各类评选表彰；
> （六）国家和省、市规定的其他措施。

[第 19 条 · 第一项居家照护人员免费培训 · 查看 Lean 形式化](亳州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项居家照护人员免费培训。对长期在家照顾失能等特殊困难老年人的赡养人、扶养人或者专门服务人员提供免费培训 -/
inductive HomeCarer where
  | maintenanceObligor
  | supportObligor
  | dedicatedServiceWorker
  | other

def listedHomeCarer : HomeCarer → Bool
  | .other => false
  | _ => true

def freeHomeCarerTraining
    (carer : HomeCarer) (longTermCareAtHome elderWithSpecialDifficulties : Bool) : Bool :=
  listedHomeCarer carer && longTermCareAtHome && elderWithSpecialDifficulties

theorem listedCarerTrainingFollowsCareConditions
    (carer : HomeCarer) (longTermCareAtHome elderWithSpecialDifficulties : Bool)
    (h : listedHomeCarer carer = true) :
    freeHomeCarerTraining carer longTermCareAtHome elderWithSpecialDifficulties =
      (longTermCareAtHome && elderWithSpecialDifficulties) := by
  simp [freeHomeCarerTraining, h]

example : freeHomeCarerTraining .dedicatedServiceWorker true true = true := by decide
example : freeHomeCarerTraining .supportObligor false true = false := by decide
example : freeHomeCarerTraining .other true true = false := by decide
```

</details>

### [亳州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十五条　有关机关及其工作人员在文明行为促进工作中不履行或者不正确履行本条例所规定职责的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。

[第 25 条 · 相关人员的依法处理 · 查看 Lean 形式化](亳州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关人员的依法处理。有关机关及其工作人员不履行或者不正确履行规定职责时，由有权机关依法处理负有责任的领导人员和直接责任人员 -/
inductive DutyPerformance where
  | proper
  | omitted
  | improper

def dispositionRequired (performance : DutyPerformance)
    (responsibleLeader directlyResponsible : Bool) : Bool :=
  match performance with
  | .proper => false
  | .omitted | .improper => responsibleLeader || directlyResponsible

theorem properPerformancePrecludesDisposition (responsibleLeader directlyResponsible : Bool) :
    dispositionRequired .proper responsibleLeader directlyResponsible = false := by
  rfl

example : dispositionRequired .omitted true false = true := by decide
example : dispositionRequired .improper false true = true := by decide
example : dispositionRequired .improper false false = false := by decide
```

</details>

### [亳州市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad)

索引公布日 2021-10-21，施行日 2022-01-01。

> 第十五条　市、县（区）人民政府应当依托国防教育综合基地、皖北烈士陵园、新四军第四师纪念馆、辉山红色景区和板桥集战斗纪念馆等革命遗址和纪念设施，发展红色旅游。
> 支持机关团体、企事业单位、学校以及培训机构利用红色旅游景区开展爱国主义和革命传统教育活动，弘扬社会主义核心价值观。

[第 15 条 · 第二款红色旅游教育活动支持 · 查看 Lean 形式化](亳州市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款红色旅游教育活动支持。支持所列单位利用红色旅游景区开展爱国主义和革命传统教育活动 -/
inductive EducationOrganizer where
  | publicOrCivicBody
  | enterpriseOrInstitution
  | school
  | trainingInstitution
  | other

def listedEducationOrganizer : EducationOrganizer → Bool
  | .other => false
  | _ => true

def redTourismEducationSupported
    (organizer : EducationOrganizer) (usesRedTourismSite coveredEducation : Bool) : Bool :=
  listedEducationOrganizer organizer && usesRedTourismSite && coveredEducation

theorem listedOrganizerEducationReceivesSupport
    (organizer : EducationOrganizer) (usesRedTourismSite coveredEducation : Bool)
    (h : listedEducationOrganizer organizer = true) :
    redTourismEducationSupported organizer usesRedTourismSite coveredEducation =
      (usesRedTourismSite && coveredEducation) := by
  simp [redTourismEducationSupported, h]

example : redTourismEducationSupported .school true true = true := by decide
example : redTourismEducationSupported .school false true = false := by decide
example : redTourismEducationSupported .other true true = false := by decide
```

</details>

### [亳州市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二条　本条例适用于本市行政区域内湿地保护、利用、修复以及相关管理活动。
> 本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
> 河道、水库、饮用水水源保护区等湿地保护、利用及相关管理活动，还应当适用有关法律法规的规定。

[第 2 条 · 第一款的地域及活动适用范围，预设对象依法属于湿地 · 查看 Lean 形式化](亳州市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的地域及活动适用范围，预设对象依法属于湿地。本市行政区域内的湿地保护、利用、修复及相关管理活动适用本条例。 -/
def withinWetlandOrdinanceScope
    (withinCity protection use restoration relatedManagement : Bool) : Bool :=
  withinCity && (protection || use || restoration || relatedManagement)

theorem outsideCityNotCoveredByFirstParagraph (protection use restoration relatedManagement : Bool) :
    withinWetlandOrdinanceScope false protection use restoration relatedManagement = false := by
  rfl

example : withinWetlandOrdinanceScope true false false false true = true := by decide
example : withinWetlandOrdinanceScope true false false false false = false := by decide
```

</details>

### [亳州市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第七条　农（集）贸市场应当实施标准化建设，科学设置市场功能分区，实行生熟分离、干湿分离；活禽销售区域应当相对独立设置，逐步实现市场无活禽交易。落实定期清洗消毒制度，维护市场及周边环境卫生。
> 早市、夜市等临时便民市场应当落实清扫保洁制度，划定临时停车区域，保障周边市容环境卫生、交通秩序和群众正常生活秩序。

[第 7 条 · 第二款临时便民市场的属地秩序义务 · 查看 Lean 形式化](亳州市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款临时便民市场的属地秩序义务。早市、夜市等临时便民市场应落实清扫保洁制度、划定临时停车区域，并保障周边市容环境卫生、交通秩序和群众正常生活秩序。 -/
def temporaryMarketCompliant
    (temporaryMarket cleaning parking surroundings traffic normalLife : Bool) : Bool :=
  !temporaryMarket || (cleaning && parking && surroundings && traffic && normalLife)

theorem temporaryMarketRequiresParkingArea (cleaning parking surroundings traffic normalLife : Bool)
    (hCompliant : temporaryMarketCompliant true cleaning parking surroundings traffic normalLife = true) :
    parking = true := by
  cases parking
  · simp [temporaryMarketCompliant] at hCompliant
  · rfl

example : temporaryMarketCompliant true true true true true true = true := by decide
example : temporaryMarketCompliant true true false true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [亳州国家历史文化名城保护条例](原文/亳州国家历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 报告报送要求](条文补录2401.lean#L11) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 组织开展活动](条文补录1701.lean#L12) · [第 10 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L34) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 22 条 · 协调关系核对](条文补录2701.lean#L12) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [24](亳州国家历史文化名城保护条例.lean#L11) · [第 25 条 · 普遍禁止](条文补录701.lean#L14) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 28 条 · 并列依据核对](条文补录2301.lean#L12) · [第 29 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 30 条 · 普遍禁止](条文补录701.lean#L27) · [第 31 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 35 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L14) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L29) · [第 40 条 · 责任转致核对](条文补录3301.lean#L12) · [第 41 条 · 何时开始施行](条文补录27401.lean#L14) |
| [亳州市人民代表大会及其常务委员会立法程序规定](原文/亳州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c) | 31 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L24) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 22 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L24) · [第 24 条 · 日数余量](条文补录001.lean#L45) · [第 25 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 26 条 · 决定审批主体](条文补录2201.lean#L25) · [第 27 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L42) · [29](亳州市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L59) |
| [亳州市住宅小区物业管理条例](原文/亳州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 日数余量](条文补录001.lean#L72) · [第 9 条 · 日数余量](条文补录001.lean#L88) · [第 10 条 · 分项义务](条文补录301.lean#L56) · [第 11 条 · 数量上限](条文补录101.lean#L56) · [第 12 条 · 分项禁止](条文补录301.lean#L79) · [第 13 条 · 书面方式](条文补录1201.lean#L13) · [第 14 条 · 数量上限](条文补录101.lean#L69) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L102) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 可选办理方式](条文补录3101.lean#L40) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 会同办理](条文补录1201.lean#L26) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L12) · [25](亳州市住宅小区物业管理条例.lean#L11) · [第 26 条 · 分项禁止](条文补录301.lean#L103) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 28 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 30 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 鼓励事项](条文补录1501.lean#L26) · [第 33 条 · 条件许可行为](条文补录901.lean#L38) · [第 34 条 · 罚款区间](条文补录001.lean#L116) · [第 35 条 · 限期指令核对](条文补录2601.lean#L12) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L13) · [38](施行日期.lean#L1) |
| [亳州市住宅电梯安全管理条例](原文/亳州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L132) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [第 5 条 · 分项义务](条文补录301.lean#L149) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 7 条 · 分项义务](条文补录301.lean#L172) · [第 8 条 · 分项禁止](条文补录301.lean#L199) · [9](亳州市住宅电梯安全管理条例.lean#L13) · [第 10 条 · 任一情形](条文补录001.lean#L129) · [第 11 条 · 条件许可行为](条文补录901.lean#L51) · [第 12 条 · 并列原则核对](条文补录1401.lean#L13) · [第 13 条 · 立即办理](条文补录1201.lean#L39) · [第 14 条 · 罚款区间](条文补录001.lean#L147) · [第 15 条 · 罚款区间](条文补录001.lean#L164) · [第 16 条 · 法律法规转致](条文补录1001.lean#L26) · [第 17 条 · 何时开始施行](条文补录001.lean#L181) |
| [亳州市城市市容和环境卫生管理条例](原文/亳州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 12 条 · 并列两项任务](条文补录1101.lean#L13) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 17 条 · 条件义务](条文补录401.lean#L80) · [第 18 条 · 禁止](行为规范001.lean#L41) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 22 条 · 禁止](行为规范001.lean#L45) · [第 23 条 · 普遍禁止](条文补录701.lean#L53) · [第 24 条 · 会同办理](条文补录1201.lean#L65) · [第 25 条 · 分句条件义务](条文补录601.lean#L53) · [26](亳州市城市市容和环境卫生管理条例.lean#L11) · [第 27 条 · 两项禁止](条文补录601.lean#L66) · [第 28 条 · 禁止行为](条文补录001.lean#L194) · [第 29 条 · 及时办理](条文补录1201.lean#L78) · [第 30 条 · 义务](行为规范001.lean#L49) · [第 31 条 · 义务](行为规范001.lean#L53) · [第 32 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 任一情形](条文补录001.lean#L211) · [第 36 条 · 任一情形](条文补录001.lean#L227) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 38 条 · 罚款区间](条文补录001.lean#L244) · [第 39 条 · 罚款区间](数值规则.lean#L37) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 41 条 · 何时开始施行](条文补录14202.lean#L14) |
| [亳州市城市绿化条例](原文/亳州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 组织活动](条文补录1701.lean#L77) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 数量下限](条文补录101.lean#L83) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 13 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L79) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 18 条 · 工作日数余量](条文补录001.lean#L257) · [第 19 条 · 可选办理方式](条文补录3101.lean#L54) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 普遍禁止](条文补录701.lean#L66) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [25](亳州市城市绿化条例.lean#L11) · [第 26 条 · 列举情形之一](条文补录301.lean#L236) · [第 27 条 · 禁止行为](条文补录001.lean#L270) · [第 28 条 · 义务](行为规范001.lean#L60) · [第 29 条 · 会同办理](条文补录1201.lean#L91) · [第 30 条 · 罚款区间](数值规则.lean#L50) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 33 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 34 条 · 何时开始施行](条文补录14202.lean#L28) |
| [亳州市城市道路交通秩序管理条例](原文/亳州市城市道路交通秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L254) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 7 条 · 阶段义务](条文补录501.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L71) · [11](亳州市城市道路交通秩序管理条例.lean#L11) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L272) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 20 条 · 禁止行为](条文补录001.lean#L289) · [第 21 条 · 推进职责核对](条文补录2801.lean#L13) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 26 条 · 适用语境与行使权利](条文补录13801.lean#L45) · [第 27 条 · 法律法规转致](条文补录1001.lean#L52) · [第 28 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [29](亳州市城市道路交通秩序管理条例.lean#L27) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 32 条 · 任一情形](条文补录001.lean#L307) · [第 33 条 · 何时开始施行](条文补录001.lean#L323) |
| [亳州市居家养老服务条例](原文/亳州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 6 条 · 条件许可行为](条文补录901.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L82) · [第 9 条 · 并列三项任务](条文补录1101.lean#L39) · [第 10 条 · 并列义务](条文补录401.lean#L119) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 支持事项](条文补录1501.lean#L54) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 17 条 · 义务](行为规范001.lean#L86) · [第 18 条 · 义务](行为规范001.lean#L90) · [19](亳州市居家养老服务条例.lean#L11) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [第 21 条 · 义务](行为规范001.lean#L94) · [第 22 条 · 并列两项任务](条文补录1101.lean#L65) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 何时开始施行](条文补录001.lean#L336) |
| [亳州市文明行为促进条例](原文/亳州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 9 条 · 分项义务](条文补录301.lean#L336) · [第 10 条 · 分项义务](条文补录301.lean#L359) · [第 11 条 · 分项义务](条文补录301.lean#L382) · [第 12 条 · 分项义务](条文补录301.lean#L405) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L78) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 18 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 21 条 · 并列两项任务](条文补录1101.lean#L91) · [第 22 条 · 及时办理](条文补录1201.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L20) · [第 24 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [25](亳州市文明行为促进条例.lean#L11) · [第 26 条 · 责任转致核对](条文补录3301.lean#L54) · [第 27 条 · 何时开始施行](条文补录14202.lean#L42) |
| [亳州市旅游促进条例](原文/亳州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 层级履行核对](条文补录4701.lean#L73) · [第 11 条 · 支持事项](条文补录1501.lean#L96) · [第 12 条 · 并列两项任务](条文补录1101.lean#L117) · [第 13 条 · 并列三项任务](条文补录1101.lean#L130) · [第 14 条 · 鼓励事项](条文补录1501.lean#L110) · [15](亳州市旅游促进条例.lean#L11) · [第 16 条 · 并列两项任务](条文补录1101.lean#L143) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 20 条 · 并列两项任务](条文补录1101.lean#L156) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 22 条 · 并列四项任务](条文补录1101.lean#L169) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 24 条 · 并列两项任务](条文补录1101.lean#L182) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 26 条 · 制定文件](条文补录1601.lean#L116) · [第 27 条 · 并列三项任务](条文补录1101.lean#L195) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 周期办理](条文补录1201.lean#L130) · [第 30 条 · 并列三项任务](条文补录1101.lean#L208) · [第 31 条 · 并列行为核对](条文补录2301.lean#L54) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 33 条 · 何时开始施行](条文补录14202.lean#L56) |
| [亳州市湿地保护条例](原文/亳州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791) | 20 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](亳州市湿地保护条例.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L101) · [第 6 条 · 条件义务](条文补录401.lean#L145) · [第 7 条 · 条件义务](条文补录401.lean#L158) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 条件义务](条文补录401.lean#L171) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 11 条 · 禁止行为](条文补录001.lean#L349) · [第 12 条 · 并列两项任务](条文补录1101.lean#L221) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 普遍禁止](条文补录701.lean#L157) · [第 15 条 · 义务](行为规范001.lean#L105) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 18 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 19 条 · 法律法规转致](条文补录1001.lean#L91) · [第 20 条 · 何时开始施行](条文补录14202.lean#L70) |
| [亳州市爱国卫生条例](原文/亳州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee) | 19 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L425) · [第 3 条 · 义务](行为规范001.lean#L112) · [第 4 条 · 义务](行为规范001.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L120) · [第 6 条 · 义务](行为规范001.lean#L124) · [7](亳州市爱国卫生条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L128) · [第 9 条 · 并列四项任务](条文补录1101.lean#L234) · [第 10 条 · 义务](行为规范001.lean#L132) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 13 条 · 开展活动](条文补录1701.lean#L103) · [第 14 条 · 并列四项任务](条文补录1101.lean#L247) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 罚款区间](条文补录001.lean#L368) · [第 17 条 · 罚款区间](数值规则.lean#L69) · [第 18 条 · 法律法规转致](条文补录1001.lean#L104) · [第 19 条 · 何时开始施行](条文补录14202.lean#L84) |
| [亳州市餐饮业油烟污染防治规定](原文/亳州市餐饮业油烟污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4) | 14 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 2 条 · 地域和事项](条文补录301.lean#L441) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L139) · [第 6 条 · 义务](行为规范001.lean#L143) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 9 条 · 并列两项任务](条文补录1101.lean#L260) · [第 10 条 · 罚款区间](数值规则.lean#L82) · [第 11 条 · 义务](行为规范001.lean#L147) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 13 条 · 法律法规转致](条文补录1001.lean#L130) · [第 14 条 · 何时开始施行](条文补录001.lean#L381) |
