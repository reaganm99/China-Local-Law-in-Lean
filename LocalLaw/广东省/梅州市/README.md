# 梅州市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 574 / 574 个可计条号，其中 561 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [梅州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f)

索引公布日 2025-01-23，施行日 2025-03-01。

> 第一条　为了持续优化营商环境，保护经营主体合法权益，激发经营主体活力，推动经济高质量发展，根据《优化营商环境条例》等法律、法规，以经营主体需求为导向，结合实际制定本条例。

[第 1 条 · 制定目的 · 查看 Lean 形式化](梅州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的。立法目的包括保护经营主体合法权益及激发经营主体活力。 -/
def includesBusinessProtectionAndVitality (protectsRights encouragesVitality : Bool) : Bool :=
  protectsRights && encouragesVitality

theorem includesBusinessProtectionAndVitality_when_both_goals_present :
    includesBusinessProtectionAndVitality true true = true := by decide

example : includesBusinessProtectionAndVitality true true = true := by decide
example : includesBusinessProtectionAndVitality true false = false := by decide
```

</details>

> 第八条　市、县级人民政府及其有关部门应当压缩政务服务事项的办理时限，承诺的办理时限一般要比规定时限缩短百分之五十以上，能即时办理的事项应当第一时间办理，办理时限应当向社会公开。
> 无法按照第一款规定压缩办理时限的，应当由政务服务事项承办部门依法说明理由，由市、县级人民政府编制并公布不压缩办事时限事项清单。

[第 8 条 · 一般承诺时限 · 查看 Lean 形式化](梅州市优化营商环境条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般承诺时限。以同一时间单位的自然数表示时限，承诺办理时限一般至多为规定时限的一半。 -/
def meetsOrdinaryReduction (prescribed promised : Nat) : Bool :=
  decide (2 * promised ≤ prescribed)

theorem five_days_halves_ten : meetsOrdinaryReduction 10 5 = true := by decide

example : meetsOrdinaryReduction 9 4 = true := by decide
example : meetsOrdinaryReduction 9 5 = false := by decide
```

</details>

> 第十九条　市、县级人民政府及其有关部门应当完善创新创业激励政策，支持建设重点实验室等科技创新平台，鼓励创办科技企业孵化器、众创空间和科技金融服务等机构，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、投融资对接、技术对接、研究开发与管理咨询等服务。

[第 19 条 · 创新创业扶持 · 查看 Lean 形式化](梅州市优化营商环境条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新创业扶持。市、县级政府及其有关部门应完善创新创业激励政策并支持建设科技创新平台。 -/
def providesPolicyAndPlatformSupport (improvesIncentives supportsPlatforms : Bool) : Bool :=
  improvesIncentives && supportsPlatforms

theorem providesPolicyAndPlatformSupport_when_both_duties_met :
    providesPolicyAndPlatformSupport true true = true := by decide

example : providesPolicyAndPlatformSupport true true = true := by decide
example : providesPolicyAndPlatformSupport true false = false := by decide
```

</details>

### [梅州市优化要素配置促进创新创业条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509)

索引公布日 2026-02-06，施行日 2026-03-01。

> 第三十五条　镇人民政府、农村集体经济组织结合本地实际，主导设立强镇富村公司，吸纳农民专业合作社、家庭农场、乡村创客、青年创客等创新创业主体参股经营。

[第 35 条 · 强镇富村公司的设立和参股经营 · 查看 Lean 形式化](梅州市优化要素配置促进创新创业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强镇富村公司的设立和参股经营。镇人民政府、农村集体经济组织结合本地实际主导设立公司，并吸纳创新创业主体参股经营。条文列举农民专业合作社、家庭农场、乡村创客和青年创客，另保留其他创新创业主体。 -/
inductive Participant35 where
  | farmerCooperative
  | familyFarm
  | ruralMaker
  | youngMaker
  | other

def eligibleParticipant35 (participant : Participant35)
    (otherInnovationEntrepreneurshipSubject : Bool) : Bool :=
  match participant with
  | .farmerCooperative | .familyFarm | .ruralMaker | .youngMaker => true
  | .other => otherInnovationEntrepreneurshipSubject

def followsArticle35 (townGovernmentAndCollectiveLead : Bool)
    (reflectsLocalConditions admitsForShareholdingAndOperation : Bool)
    (participant : Participant35) (otherInnovationEntrepreneurshipSubject : Bool) : Bool :=
  townGovernmentAndCollectiveLead && reflectsLocalConditions &&
    admitsForShareholdingAndOperation &&
    eligibleParticipant35 participant otherInnovationEntrepreneurshipSubject

theorem listedParticipantMeetsArticle35 (participant : Participant35) (otherSubject : Bool)
    (h : participant ≠ .other) : followsArticle35 true true true participant otherSubject = true := by
  cases participant <;> simp_all [followsArticle35, eligibleParticipant35]

example : followsArticle35 true true true .familyFarm false = true := by decide
example : followsArticle35 true true true .other true = true := by decide
example : followsArticle35 true true true .other false = false := by decide
example : followsArticle35 true true false .youngMaker false = false := by decide
```

</details>

> 第四十七条　本条例自2026年3月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [梅州市农村生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第三条　农村生活垃圾的管理遵循政府推动、公众参与、分类管理、综合利用、属地管理、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](梅州市农村生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。农村生活垃圾管理遵循政府推动和公众参与等原则。 -/
def includesGovernmentAndPublicPrinciples (governmentPromotion publicParticipation : Bool) : Bool :=
  governmentPromotion && publicParticipation

theorem includesGovernmentAndPublicPrinciples_when_both_principles_present :
    includesGovernmentAndPublicPrinciples true true = true := by decide

example : includesGovernmentAndPublicPrinciples true true = true := by decide
example : includesGovernmentAndPublicPrinciples false true = false := by decide
```

</details>

> 第九条　镇人民政府、街道办事处以及村民委员会可以通过树立先进典型、积分兑换等方式，采取配送家用分类袋、上门指导，建立积分兑换超市和村民委员会有害垃圾、再生资源便民回收中心等做法，鼓励单位和个人积极开展农村生活垃圾管理工作。

[第 9 条 · 积分兑换措施 · 查看 Lean 形式化](梅州市农村生活垃圾管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 积分兑换措施。镇人民政府、街道办事处及村民委员会可以通过积分兑换鼓励农村生活垃圾管理。 -/
def mayUsePointsIncentive (listedAuthority encouragesRuralWasteManagement : Bool) : Bool :=
  listedAuthority && encouragesRuralWasteManagement

theorem mayUsePointsIncentive_when_listed_body_encourages_management :
    mayUsePointsIncentive true true = true := by decide

example : mayUsePointsIncentive true true = true := by decide
example : mayUsePointsIncentive false true = false := by decide
```

</details>

> 第十一条　农村生活垃圾应当进行分类，生活垃圾收集点、收集容器应当按照垃圾分类的要求，标明易识标记。
> 农村生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
> （三）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品及电池等；
> （四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
> 市人民政府应当根据本地区实际情况以及生活垃圾的特性、处理方式，按照有利于减量化、资源化和便于识别、便于分类投放的原则，组织制定农村生活垃圾分类指导目录，并向社会公布。

[第 11 条 · 投放设施分类标识 · 查看 Lean 形式化](梅州市农村生活垃圾管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投放设施分类标识。农村生活垃圾收集点和收集容器均应按分类要求标明易识标记。 -/
def hasRequiredClassificationLabels (collectionPointsLabeled collectionContainersLabeled : Bool) : Bool :=
  collectionPointsLabeled && collectionContainersLabeled

theorem hasRequiredClassificationLabels_when_both_facilities_labeled :
    hasRequiredClassificationLabels true true = true := by decide

example : hasRequiredClassificationLabels true true = true := by decide
example : hasRequiredClassificationLabels true false = false := by decide
```

</details>

> 第十九条　农村生活垃圾分类后按照以下方式处理：
> （一）可回收物由资源化利用企业或者回收经营者进行回收利用；
> （二）厨余垃圾采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理，鼓励纳入农业有机废弃物资源化利用体系或者村民自行堆肥；
> （三）有害垃圾应当集中收集、存放至有害垃圾贮存点，有害垃圾中属于危险废物的应当交由具有相应处理资质的单位按照国家危险废物管理等有关规定进行资源化利用或者无害化处理；
> （四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。

[第 19 条 · 家庭有害垃圾中危险废物的资质要求 · 查看 Lean 形式化](梅州市农村生活垃圾管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭有害垃圾中危险废物的资质要求。有害垃圾中属于危险废物的应交有相应处理资质的单位依法处理。 -/
def meetsHazardousWasteHandoff (givenToQualifiedEntity handledUnderApplicableRules : Bool) : Bool :=
  givenToQualifiedEntity && handledUnderApplicableRules

theorem meetsHazardousWasteHandoff_when_qualified_and_compliant :
    meetsHazardousWasteHandoff true true = true := by decide

example : meetsHazardousWasteHandoff true true = true := by decide
example : meetsHazardousWasteHandoff false true = false := by decide
```

</details>

> 第三十九条　本条例所称农村生活垃圾，是指农村日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为农村生活垃圾的固体废物。

[第 39 条 · 农村生活垃圾定义 · 查看 Lean 形式化](梅州市农村生活垃圾管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾定义。农村日常生活中、为该生活提供服务的活动中产生的固体废物，或依法视为农村生活垃圾的固体废物，属于定义范围。 -/
def isRuralDomesticWaste (solid fromDailyLife fromDailyLifeService deemedByLaw : Bool) : Bool :=
  solid && (fromDailyLife || fromDailyLifeService || deemedByLaw)

theorem rural_service_solid_waste_in_scope :
    isRuralDomesticWaste true false true false = true := by decide

example : isRuralDomesticWaste true false false true = true := by decide
example : isRuralDomesticWaste true false false false = false := by decide
```

</details>

### [梅州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336)

按索引 2024-08-06 公布版本，2024-08-06 施行。

> 第五十五条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 55 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](梅州市制定地方性法规条例.lean#L13)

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

> 第六十九条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释说明，由常
> 务委员会分组会议对法规解释草案进行审议。

[第 69 条 · 列入议程的地方性法规解释案 · 查看 Lean 形式化](梅州市制定地方性法规条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入议程的地方性法规解释案。由常务委员会法制工作机构在会议上作解释说明，由常务委员会分组会议审议解释草案。 -/
inductive InterpretationAssignment where
  | explanationAtMeetingByLegislativeAffairsBody
  | draftDeliberationByStandingCommitteeGroups
  deriving DecidableEq

def interpretationAssignments (onStandingCommitteeAgenda : Bool) : List InterpretationAssignment :=
  if onStandingCommitteeAgenda then
    [.explanationAtMeetingByLegislativeAffairsBody, .draftDeliberationByStandingCommitteeGroups]
  else []

theorem listedInterpretationAssignments : interpretationAssignments true =
    [.explanationAtMeetingByLegislativeAffairsBody, .draftDeliberationByStandingCommitteeGroups] := rfl

example : (interpretationAssignments true).length = 2 := rfl
example : interpretationAssignments false = [] := rfl
```

</details>

### [梅州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f)

索引公布日 2024-02-02，施行日 2024-02-02。

> 第三条　市容和环境卫生工作坚持统一领导、部门协作、属地管理、分区负责、公众参与、社会监督的原则。

[第 3 条 · 市容和环境卫生工作原则 · 查看 Lean 形式化](梅州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生工作原则。将条文列举的六项原则作为完整性检查的考察项。 -/
def coversGuidingPrinciples
    (unifiedLeadership coordination territorialManagement zonedResponsibility participation oversight : Bool) : Bool :=
  unifiedLeadership && coordination && territorialManagement && zonedResponsibility && participation && oversight

theorem guidingPrinciplesIncludePublicParticipation
    (leadership coordination territorial zones participation oversight : Bool)
    (covered : coversGuidingPrinciples leadership coordination territorial zones participation oversight = true) :
    participation = true ∧ oversight = true := by
  cases participation <;> cases oversight <;>
    simp [coversGuidingPrinciples, Bool.and_eq_true] at covered ⊢

example : coversGuidingPrinciples true true true true true true = true := by decide
example : coversGuidingPrinciples true true true true true false = false := by decide
```

</details>

> 第三十四条　建筑物外墙装修、装饰作业时，应当采取设置护栏或者围布遮挡等防护措施，保持周围环境卫生整洁，产生的污水、渣土或者废弃物应当日产日清，妥善处置，不得影响公共环境卫生。

[第 34 条 · 外墙装修装饰产生的废弃物处置 · 查看 Lean 形式化](梅州市城市市容和环境卫生管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外墙装修装饰产生的废弃物处置。有污水、渣土或废弃物产生时，当日清理和妥善处置均须完成。 -/
def facadeWasteHandling
    (wastewater spoil waste sameDay properlyHandled : Bool) : Bool :=
  !(wastewater || spoil || waste) || (sameDay && properlyHandled)

theorem wastewaterCannotWaitUntilNextDay (spoil waste properlyHandled : Bool) :
    facadeWasteHandling true spoil waste false properlyHandled = false := by
  simp [facadeWasteHandling]

example : facadeWasteHandling false true false true true = true := by decide
example : facadeWasteHandling false false true true false = false := by decide
```

</details>

### [梅州市客家围龙屋保护条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a)

索引公布日 2021-10-15，施行日 2021-10-15。

> 第十一条　市人民政府应当建立客家围龙屋保护名录，将客家围龙屋分为以下三个类别按程序确定后列入保护名录：
> （一）第一类客家围龙屋：已公布为不可移动文物的客家围龙屋，包括已核定公布为各级文物保护单位的客家围龙屋和尚未核定公布为文物保护单位的不可移动文物的客家围龙屋；
> （二）第二类客家围龙屋：已确定公布为历史建筑的客家围龙屋；
> （三）第三类客家围龙屋：除第一类客家围龙屋和第二类客家围龙屋外，历史、艺术、科学、文化和社会价值较高的客家围龙屋。

[第 11 条 · 第三项名录类别 · 查看 Lean 形式化](梅州市客家围龙屋保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项名录类别。第一类或第二类均排除第三类。 -/
def thirdClass (first second highValue : Bool) : Bool :=
  !first && !second && highValue

theorem thirdClassRule (second highValue : Bool) : thirdClass true second highValue = false := by
  simp [thirdClass]

example : thirdClass false false true = true := by decide
example : thirdClass true false true = false := by decide
```

</details>

> 第十三条　除第一类客家围龙屋和第二类客家围龙屋外，其他客家围龙屋符合以下情形之一，并经所在地县级人民政府住房城乡建设主管部门会同同级文物主管部门组织专家论证后，可以由客家围龙屋所在地县级人民政府确定为第三类客家围龙屋：
> （一）具有比较鲜明的地方特点，现状保存较好，整体建筑完好程度在百分之七十以上，具有可供研究欣赏的各种雕刻、装修、楹联、彩画；
> （二）与其他客家历史文化有关的价值较高的客家围龙屋。

[第 13 条 · 第一项认定路径 · 查看 Lean 形式化](梅州市客家围龙屋保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项认定路径。第一项认定路径要求建筑完好度至少百分之七十，并完成专家论证。 -/
def firstDesignationRoute (first second localCharacter wellPreserved appreciableDecor expertReview : Bool) (intactPercent : Nat) : Bool :=
  !first && !second && localCharacter && wellPreserved && appreciableDecor && expertReview && decide (70 ≤ intactPercent)

theorem firstDesignationRouteRule (first second localCharacter wellPreserved appreciableDecor : Bool) (percent : Nat) : firstDesignationRoute first second localCharacter wellPreserved appreciableDecor false percent = false := by
  simp [firstDesignationRoute]

example : firstDesignationRoute false false true true true true 70 = true := by decide
example : firstDesignationRoute false false true true true true 69 = false := by decide
```

</details>

> 第十五条　客家围龙屋所有权人认为有保护价值的，或者其他单位和个人发现有保护价值的客家围龙屋，可以向有关部门提出确定客家围龙屋类别和列入保护名录的建议，并提供相关依据。

[第 15 条 · 建议列入名录的条件 · 查看 Lean 形式化](梅州市客家围龙屋保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建议列入名录的条件。所有权人认为有保护价值或者其他主体发现有保护价值时，可提出有依据的类别及列名建议。 -/
def listingSuggestion (ownerAssessment otherDiscovery evidence : Bool) : Bool :=
  (ownerAssessment || otherDiscovery) && evidence

theorem listingSuggestionRule (assessment discovery : Bool) : listingSuggestion assessment discovery false = false := by
  simp [listingSuggestion]

example : listingSuggestion false true true = true := by decide
example : listingSuggestion true false false = false := by decide
```

</details>

> 第二十五条　列入保护名录的非国有客家围龙屋由所有权人负责维护和修缮，所有权人、使用权人、管理人另有约定的，从其约定；所有权不明的，由县级人民政府负责。
> 列入保护名录的客家围龙屋有损毁危险，所有权人不具备修缮能力的，当地人民政府应当给予帮助；具备修缮能力而拒不依法履行修缮义务的，市、县级人民政府可以进行抢救修缮，所需费用由所有权人承担。
> 镇人民政府、街道办事处应当根据保护规划，将客家围龙屋的保护使用要求及权利义务书面告知所有权人或者使用权人、管理人。
> 所有权人可以通过推选的方式成立客家围龙屋管理小组，也可以委托物业服务企业或者其他管理人进行管理。客家围龙屋管理小组或者委托的物业服务企业和其他管理人应当加强对客家围龙屋的用电、用气、用火管理，保持环境清洁，定期巡查了解情况，并做好防盗工作。

[第 25 条 · 第二款抢救修缮 · 查看 Lean 形式化](梅州市客家围龙屋保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款抢救修缮。列入名录且有损毁危险的房屋，所有权人有修缮能力但拒绝依法修缮时，市县政府可抢救修缮。 -/
def rescueRepair (listed endangered able refuses : Bool) : Bool :=
  listed && endangered && able && refuses

theorem rescueRepairRule (listed endangered refuses : Bool) : rescueRepair listed endangered false refuses = false := by
  simp [rescueRepair]

example : rescueRepair true true true true = true := by decide
example : rescueRepair true true false true = false := by decide
```

</details>

> 第三十三条　鼓励具备保护发展能力的企业、社会组织和个人与客家围龙屋所有权人签订合作协议，自愿出资对客家围龙屋依法进行保护管理、合理利用。

[第 33 条 · 客家围龙屋的自愿合作 · 查看 Lean 形式化](梅州市客家围龙屋保护条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客家围龙屋的自愿合作。鼓励具备保护发展能力的企业、社会组织和个人同所有权人签订合作协议，自愿出资并依法保护管理、合理利用。 -/
inductive HeritagePartner where
  | enterprise | socialOrganization | individual | other

def cooperationEncouraged (partner : HeritagePartner)
    (capable ownerAgreement voluntaryFunding lawfulProtectionManagement reasonableUse : Bool) : Bool :=
  match partner with
  | .enterprise | .socialOrganization | .individual =>
    capable && ownerAgreement && voluntaryFunding && lawfulProtectionManagement && reasonableUse
  | .other => false

theorem qualifiedIndividualCooperation :
    cooperationEncouraged .individual true true true true true = true := by decide

example : cooperationEncouraged .enterprise true true true true true = true := by decide
example : cooperationEncouraged .socialOrganization true false true true true = false := by decide
```

</details>

> 第四十三条　本市行政区域内除客家围龙屋外，对已公布为不可移动文物的其他古民居，适用本条例第一类客家围龙屋保护的规定，对已确定公布为历史建筑的其他古民居，适用本条例第二类客家围龙屋保护的规定。

[第 43 条 · 其他古民居的参照保护 · 查看 Lean 形式化](梅州市客家围龙屋保护条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他古民居的参照保护。本市区域内其他古民居分别依已公布为不可移动文物及已确定公布为历史建筑的状态适用相应保护规定。 -/
def otherDwellingProtections (withinCity otherOldDwelling
    publishedImmovableRelic publishedHistoricBuilding : Bool) : Bool × Bool :=
  (withinCity && otherOldDwelling && publishedImmovableRelic,
    withinCity && otherOldDwelling && publishedHistoricBuilding)

theorem separatePublishedStatuses :
    otherDwellingProtections true true true true = (true, true) := rfl

example : otherDwellingProtections true true true false = (true, false) := rfl
example : otherDwellingProtections true true false true = (false, true) := rfl
example : otherDwellingProtections false true true true = (false, false) := rfl
```

</details>

### [梅州市客家菜传承发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c)

索引公布日 2023-04-10，施行日 2023-05-01。

> 第一条　为了在本市传承和发展客家菜制作技艺，弘扬客家优秀传统饮食文化，拓宽就业创业渠道，促进客家菜产业高质量发展，推动乡村振兴，擦亮梅州"中国客家菜之乡"品牌，根据有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 制定目的 · 查看 Lean 形式化](梅州市客家菜传承发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的。立法目的包括传承发展客家菜制作技艺和弘扬客家优秀传统饮食文化。 -/
def includesCulinaryHeritageGoals (transmitsCulinarySkills promotesFoodCulture : Bool) : Bool :=
  transmitsCulinarySkills && promotesFoodCulture

theorem includesCulinaryHeritageGoals_when_both_goals_present :
    includesCulinaryHeritageGoals true true = true := by decide

example : includesCulinaryHeritageGoals true true = true := by decide
example : includesCulinaryHeritageGoals false true = false := by decide
```

</details>

> 第十七条　市、县级人民政府人力资源社会保障主管部门可以采取线上线下培训、名厨名师下乡等形式开展客家菜"粤菜师傅"培训，支持和引导城乡居民就业创业。
> 市、县级人民政府以及工会、餐饮行业协会等应当建立健全客家菜"粤菜师傅"成长激励机制，定期举办各级各类客家菜厨艺技能比赛，增强从业人员职业荣誉感和认同感，营造全社会尊重从业人员的氛围。
> 鼓励客家菜"粤菜师傅"培训与"南粤家政"、"广东技工"培训相结合，增强人才职业技能储备。

[第 17 条 · 客家菜师傅激励与比赛 · 查看 Lean 形式化](梅州市客家菜传承发展促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客家菜师傅激励与比赛。市、县级人民政府以及工会和餐饮行业协会等应建立健全成长激励机制并定期举办厨艺技能比赛。 -/
def providesIncentivesAndCompetitions (hasGrowthIncentives holdsRegularCompetitions : Bool) : Bool :=
  hasGrowthIncentives && holdsRegularCompetitions

theorem providesIncentivesAndCompetitions_when_both_duties_met :
    providesIncentivesAndCompetitions true true = true := by decide

example : providesIncentivesAndCompetitions true true = true := by decide
example : providesIncentivesAndCompetitions true false = false := by decide
```

</details>

### [梅州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3)

索引公布日 2022-10-13，施行日 2022-11-01。

> 第十条　任何单位和个人有权对不文明行为进行劝阻，并可以通过电话、信件、网络等方式向12345政务服务便民热线或者有关部门举报、投诉，对国家机关及其工作人员不履行文明行为促进工作职责的情况予以投诉、反映。
> 市、县级人民政府有关部门应当建立健全不文明行为的投诉、举报、监督机制，畅通反馈渠道，并对投诉人、举报人的个人信息予以保密。

[第 10 条 · 第二款个人信息保密 · 查看 Lean 形式化](梅州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款个人信息保密。市县有关部门应对投诉人或举报人的个人信息保密。 -/
def identityConfidentiality (responsibleDepartment complainant reporter : Bool) : Bool :=
  responsibleDepartment && (complainant || reporter)

theorem identityConfidentialityRule (reporter : Bool) : identityConfidentiality true true reporter = true := by
  simp [identityConfidentiality]

example : identityConfidentiality true false true = true := by decide
example : identityConfidentiality true false false = false := by decide
```

</details>

> 第十三条　在遵循公共场所文明礼仪方面，自觉遵守下列规定：
> （一）着装整洁得体，不大声喧哗，言行举止文明有礼；
> （二）等候服务时依次排队，有序礼让，遵守公共场所的文明引导要求；
> （三）在观看演出、比赛等活动时，服从现场管理，文明喝彩助威，禁止乱扔垃圾，遵守场馆关于拍照、录音、录像以及闪光灯使用的规定；
> （四）遇到突发事件时，服从指挥，配合应急处置；
> （五）开展建设施工、健身、娱乐、经营、宣传、销售、庆典、教学等生产生活活动时，应当遵守噪声污染、大气污染、水污染防治等法律法规有关规定，遵守公共场所管理者有关活动区域、时段、音量等规定，合理使用场地以及设施设备，避免噪声、大气污染、水污染等影响他人；
> （六）在公共场所控制电子设备外放音量；
> （七）其他公共场所文明行为规范。

[第 13 条 · 第二项等候服务 · 查看 Lean 形式化](梅州市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项等候服务。公共场所等候服务时应依次排队、有序礼让并遵守文明引导。 -/
def serviceQueueConduct (queued yielding guided : Bool) : Bool :=
  queued && yielding && guided

theorem serviceQueueConductRule (queued guided : Bool) : serviceQueueConduct queued false guided = false := by
  simp [serviceQueueConduct]

example : serviceQueueConduct true true true = true := by decide
example : serviceQueueConduct true false true = false := by decide
```

</details>

> 第十六条　在维护社区公共文明方面，自觉遵守下列规定:
> （一）邻里之间和睦相处，通过合法合理的途径解决纠纷；
> （二）爱护公共物业和其他公用设施设备，遵守物业管理规约；
> （三）不得违法搭建建筑物、构筑物；
> （四）禁止从建筑物、构筑物中向外抛掷物品；
> （五）按照规划的区域，有序停放车辆，电动车辆应当在指定位置充电，保持消防通道、无障碍通道和其他公共通道畅通；不在公共通道、楼梯间、屋顶、架空层等公共空间堆放物品；
> （六）文明饲养宠物，依法进行疫病检疫免疫，不得随意遗弃宠物；遛狗应当使用牵引绳，为犬只佩戴口嚼或者嘴套，主动避让行人，及时清理其排泄物；
> （七）应当在规定时间进行装修、装饰活动，遵守噪声管理有关规定，不得影响他人；开展健身、娱乐、经营等活动以及使用家用电器、乐器等设备时，应当控制音量或者采取其他有效措施，防止噪声污染；
> （八）家长履行监护职责，约束管教未成年人骑车追逐等不安全行为；
> （九）其他维护社区和谐的文明行为规范。

[第 16 条 · 第七项装修装饰 · 查看 Lean 形式化](梅州市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项装修装饰。社区装修装饰应符合规定时间及噪声管理规定，并且不得影响他人。 -/
def renovationConduct (designatedTime followsNoiseRules disturbsOthers : Bool) : Bool :=
  designatedTime && followsNoiseRules && !disturbsOthers

theorem renovationConductRule (time rules : Bool) : renovationConduct time rules true = false := by
  simp [renovationConduct]

example : renovationConduct true true false = true := by decide
example : renovationConduct true true true = false := by decide
```

</details>

> 第十七条　在维护乡村文明方面，自觉遵守下列规定：
> （一）遵守村规民约，培育文明乡风、淳朴民风；
> （二）保护乡村历史、传统风貌，保护古树、古民居等乡村人文和自然资源；
> （三）从事农事活动不得影响他人正常生产生活，不得违法违规占用公路堆放物品或者晾晒稻谷等农产品；
> （四）不得违法建造、改建建筑物、构筑物；
> （五）采取回收利用或者其他防止污染环境的措施处置废弃农用薄膜、农药包装废弃物等农业固体废物；
> （六）按规定圈养家禽家畜，应当及时收集、贮存、利用或者处置畜禽养殖过程中产生的畜禽粪污等废弃物，防止恶臭和养殖废弃物渗出、泄漏；
> （七）在农村道路驾驶车辆时按照规定控制车速，文明会车，谨慎超车，避让行人和畜禽；
> （八）其他维护乡村和谐的文明行为规范。

[第 17 条 · 第五项农业固体废物 · 查看 Lean 形式化](梅州市文明行为促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项农业固体废物。废弃农膜和农药包装等农业固废采用回收利用或其他防污染措施处置。 -/
def agriculturalWasteDisposal (agriculturalSolidWaste recycled otherwisePreventsPollution : Bool) : Bool :=
  agriculturalSolidWaste && (recycled || otherwisePreventsPollution)

theorem agriculturalWasteDisposalRule (otherPrevention : Bool) : agriculturalWasteDisposal true true otherPrevention = true := by
  simp [agriculturalWasteDisposal]

example : agriculturalWasteDisposal true false true = true := by decide
example : agriculturalWasteDisposal true false false = false := by decide
```

</details>

> 第二十五条　在传承红色基因方面，倡导下列行为：
> （一）宣传、弘扬英雄烈士的事迹和精神，讲好苏区故事；
> （二）参加红色教育、红色宣传和红色旅游；
> （三）主动向有关部门提供、捐献红色文史资料或者红色文物；
> （四）其他红色基因传承行为。

[第 25 条 · 红色基因传承行为倡导 · 查看 Lean 形式化](梅州市文明行为促进条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色基因传承行为倡导。将三项列举行为及符合红色基因传承性质的其他行为纳入倡导范围。 -/
inductive HeritageConduct where
  | promoteMartyrsAndTellSovietAreaStories
  | participateInRedEducationPublicityOrTourism
  | offerOrDonateRedHistoricalMaterialsOrRelics
  | other (transmitsRedHeritage : Bool)

def heritageEncouraged : HeritageConduct → Bool
  | .promoteMartyrsAndTellSovietAreaStories
  | .participateInRedEducationPublicityOrTourism
  | .offerOrDonateRedHistoricalMaterialsOrRelics => true
  | .other transmitsRedHeritage => transmitsRedHeritage

theorem redMaterialsEncouraged :
    heritageEncouraged .offerOrDonateRedHistoricalMaterialsOrRelics = true := rfl

example : heritageEncouraged (.other true) = true := rfl
example : heritageEncouraged (.other false) = false := rfl
```

</details>

### [梅州市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d)

索引公布日 2025-10-15，施行日 2025-12-01。

> 第三条　暴雨灾害预警与响应工作坚持人民至上、生命至上，遵循党委领导、政府负责，预防为主、科学防御，部门联动、社会参与的原则。

[第 3 条 · 暴雨灾害预警与响应工作的基本原则 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暴雨灾害预警与响应工作的基本原则。将人民至上、生命至上和三组工作原则分别作为要求。 -/
def followsRainPrinciples (peopleFirst lifeFirst partyLeadership governmentResponsibility
    prevention scientificDefense agencyCoordination socialParticipation : Bool) : Bool :=
  peopleFirst && lifeFirst && partyLeadership && governmentResponsibility &&
    prevention && scientificDefense && agencyCoordination && socialParticipation

theorem allPrinciplesSatisfied :
    followsRainPrinciples true true true true true true true true = true := by decide

example : followsRainPrinciples true true true true true true true true = true := by decide
example : followsRainPrinciples true true true true true true false true = false := by decide
```

</details>

> 第六条　镇人民政府、街道办事处组织实施本辖区内暴雨灾害的预警传播和响应工作，负责预警与响应知识宣传、应急演练组织、风险隐患排查、人员转移安置、抢险救灾、灾情险情报告等具体工作，以村（社区）为单元，划分责任网格区，明确并公布转移责任人，对独居老人、伤残人士、留守儿童、孕妇等特殊群体摸清底数、优先转移安置。

[第 6 条 · 责任网格转移责任人 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任网格转移责任人。镇政府、街道办以村或社区为单元划分责任网格并明确、公布转移责任人。 -/
def transferGrid (villageOrCommunityUnit gridDefined personIdentified personPublished : Bool) : Bool :=
  villageOrCommunityUnit && gridDefined && personIdentified && personPublished

theorem transferGridRule (unit grid person : Bool) : transferGrid unit grid person false = false := by
  simp [transferGrid]

example : transferGrid true true true true = true := by decide
example : transferGrid true true true false = false := by decide
```

</details>

> 第十五条　重点区域所在的镇人民政府、街道办事处、村（居）民委员会在接收到暴雨灾害预警信息前，对出现暴雨灾害前兆、可能发生威胁人身安全的洪水、山洪、地质灾害等灾害的区域，或者发生突发性暴雨灾害灾情、险情的区域，应当采取必要的应急处置措施，及时组织人员转移避险，妥善安排被转移人员的基本生活。
> 对经劝导或者警告后仍拒绝转移的人员，或者在紧急情况解除前，擅自返回原居住地点或者其他危险区域的人员，镇人民政府、街道办事处、村（居）民委员会可以采取必要的措施保障人员安全。

[第 15 条 · 第一款预警前转移 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款预警前转移。重点区域在收到预警前出现可能危及人身的灾害前兆或突发灾情险情，应及时组织转移。 -/
def earlyEvacuation (keyArea warningReceived threateningSigns suddenDisasterOrDanger : Bool) : Bool :=
  keyArea && !warningReceived && (threateningSigns || suddenDisasterOrDanger)

theorem earlyEvacuationRule (key signs sudden : Bool) : earlyEvacuation key true signs sudden = false := by
  simp [earlyEvacuation]

example : earlyEvacuation true false false true = true := by decide
example : earlyEvacuation true true true true = false := by decide
```

</details>

> 第二十条　出现暴雨预警、洪水预警、山洪灾害预警、地质灾害气象风险预警中的任一预警时，预警范围内的各级人民政府以及有关部门和单位、村（居）民委员会等主体应当按照预警级别、应急预案和工作职责，立即采取下列一项或者多项应急措施：
> （一）落实值班值守和领导带班工作制度，及时发布避险意见和风险提示；
> （二）启用应急避难场所，组织人员撤离、疏散，开展自救互救；
> （三）有关部门、单位和各类应急救援队伍进入应急待命状态；
> （四）调集应急救援所需物资、设备，保障生活必需品和药品的供应；
> （五）停工（业）、停产、停课、停运、休市或者调整工作时间；
> （六）法律、法规、应急预案规定的其他防护性、保护性措施。

[第 20 条 · 预警响应触发条件 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警响应触发条件。预警范围内的适格主体在四种预警任一出现时须立即按规定采取措施。 -/
def warningResponse (covered eligible rain riverFlood flashFlood geological : Bool) : Bool :=
  covered && eligible && (rain || riverFlood || flashFlood || geological)

theorem warningResponseRule (covered eligible : Bool) : warningResponse covered eligible false false false false = false := by
  simp [warningResponse]

example : warningResponse true true false false true false = true := by decide
example : warningResponse false true true false false false = false := by decide
```

</details>

> 第三十六条　与龙岩市相邻的镇人民政府、村民委员会主动与相邻乡镇、行政村加强暴雨灾害预警与响应合作，共享暴雨灾害前兆、雨情、水情等信息，推动开展联合应急演练以及应急物资、救援队伍、应急避难场所等资源共享。

[第 36 条 · 龙岩市边界镇政府及村委会的合作职责 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 龙岩市边界镇政府及村委会的合作职责。相邻的镇政府、村委会面向相邻乡镇、行政村加强合作，共享信息并推动演练和资源共享。 -/
inductive BorderBody where
  | townGovernment | villageCommittee | other

inductive BorderDuty where
  | strengthenCooperationWithAdjacentTownshipsAndVillages
  | sharePrecursorsRainAndWaterInformation
  | promoteJointDrillsAndSharingSuppliesTeamsAndShelters
  deriving DecidableEq

def borderDuties (body : BorderBody) (adjacentToLongyan : Bool) : List BorderDuty :=
  match body, adjacentToLongyan with
  | .townGovernment, true | .villageCommittee, true =>
    [.strengthenCooperationWithAdjacentTownshipsAndVillages,
      .sharePrecursorsRainAndWaterInformation,
      .promoteJointDrillsAndSharingSuppliesTeamsAndShelters]
  | _, _ => []

theorem borderVillageDuties : borderDuties .villageCommittee true =
    [.strengthenCooperationWithAdjacentTownshipsAndVillages,
      .sharePrecursorsRainAndWaterInformation,
      .promoteJointDrillsAndSharingSuppliesTeamsAndShelters] := rfl

example : (borderDuties .townGovernment true).length = 3 := rfl
example : borderDuties .villageCommittee false = [] := rfl
```

</details>

> 第三十七条　市、县（市、区）人民政府根据地形特征、水系分布特点，加强与龙岩市以外的周边市、县在暴雨灾害预警与响应工作上的区域协作，提高暴雨灾害防御能力，共同做好区域、流域联防联控。

[第 37 条 · 市、县级政府的区域协作职责 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级政府的区域协作职责。以地形特征、水系分布为依据，与龙岩市以外的周边市、县加强预警响应协作，提高防御能力，并共同开展区域、流域联防联控。 -/
inductive RainGovernment where
  | city | countyLevel | other

inductive RainNeighbor where
  | city | county | other

inductive RegionalRainDuty where
  | strengthenWarningAndResponseCoordinationBasedOnTerrainAndWaterSystems
  | improveDefenseCapacity
  | jointlyPreventAndControlAcrossRegionsAndWatersheds

def regionalRainDuties (government : RainGovernment) (neighbor : RainNeighbor)
    (isSurrounding inLongyan : Bool) : List RegionalRainDuty :=
  match government, neighbor, isSurrounding, inLongyan with
  | .city, .city, true, false | .city, .county, true, false
  | .countyLevel, .city, true, false | .countyLevel, .county, true, false =>
    [.strengthenWarningAndResponseCoordinationBasedOnTerrainAndWaterSystems,
      .improveDefenseCapacity, .jointlyPreventAndControlAcrossRegionsAndWatersheds]
  | _, _, _, _ => []

theorem countyCoordinationDuty : regionalRainDuties .countyLevel .county true false =
    [.strengthenWarningAndResponseCoordinationBasedOnTerrainAndWaterSystems,
      .improveDefenseCapacity, .jointlyPreventAndControlAcrossRegionsAndWatersheds] := rfl

example : (regionalRainDuties .city .city true false).length = 3 := rfl
example : regionalRainDuties .city .city true true = [] := rfl
```

</details>

> 第四十条　各级人民政府、有关部门及其工作人员在暴雨灾害预警与响应工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，依法从轻、减轻处分。

[第 40 条 · 第一款免予或不予追责问责分支 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款免予或不予追责问责分支。已依法履职并因不可抗力等原因造成损失时依法免予或者不予追责问责。 -/
def unavoidableLossExemption (performedDuties incurredLoss qualifyingCause : Bool) : Bool :=
  performedDuties && incurredLoss && qualifyingCause

theorem unavoidableLossExemptionRule (loss cause : Bool) : unavoidableLossExemption false loss cause = false := by
  simp [unavoidableLossExemption]

example : unavoidableLossExemption true true true = true := by decide
example : unavoidableLossExemption false true true = false := by decide
```

</details>

> 第四十二条　本条例自2025年12月1日起施行。

[第 42 条 · 何时开始施行 · 查看 Lean 形式化](梅州市暴雨灾害预警与响应条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年、月、日为顺序比较自二〇二五年十二月一日起的日期边界，输入为有效日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rainStarted (year month day : Nat) : Bool :=
  decide (year > 2025 || (year == 2025 && (month > 12 || (month == 12 && day >= 1))))

theorem rainStartDate : rainStarted 2025 12 1 = true := by decide

example : rainStarted 2025 12 2 = true := by decide
example : rainStarted 2025 11 30 = false := by decide
```

</details>

### [梅州市森林火源管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b)

索引公布日 2023-06-16，施行日 2023-06-16。

> 第二条　本条例适用于本市行政区域内森林、林木、林地的火源管理。但是，城市市区的除外。

[第 2 条 · 地域适用范围 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用范围。本市行政区域内森林、林木和林地的火源管理适用条例，但城市市区除外。 -/
def sourceManagementWithinScope (localForestSubject urbanDistrict : Bool) : Bool :=
  localForestSubject && !urbanDistrict

theorem sourceManagementWithinScope_when_local_nonurban :
    sourceManagementWithinScope true false = true := by decide

example : sourceManagementWithinScope true false = true := by decide
example : sourceManagementWithinScope true true = false := by decide
```

</details>

> 第九条　市、县级人民政府应当按照国家和省有关标准加强以下森林防火基础设施建设和物资装备配备：
> （一）配备森林防火交通运输工具、灭火器械和通信器材；
> （二）因地制宜营造生物防火林带；
> （三）建立森林防火物资储备仓库，储备必要的物资，并定期进行补充更新；
> （四）完善森林防火指挥信息系统和通信系统建设。

[第 9 条 · 防火物资储备 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火物资储备。市、县级人民政府应建立森林防火物资储备仓库并定期补充更新必要物资。 -/
def maintainsReserveSupplies (establishesWarehouse updatesSuppliesRegularly : Bool) : Bool :=
  establishesWarehouse && updatesSuppliesRegularly

theorem maintainsReserveSupplies_when_both_duties_met :
    maintainsReserveSupplies true true = true := by decide

example : maintainsReserveSupplies true true = true := by decide
example : maintainsReserveSupplies true false = false := by decide
```

</details>

> 第十四条　林地及距离林地边缘五十米范围内为森林防火区，建筑物内除外。
> 森林防火区范围因特殊原因需要调整的，相关产权人或者经营者可以向所在镇人民政府、街道办事处或者自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构提出申请，由市、县级人民政府决定并向社会公布。
> 在墓地较为集中的地域，确需焚烧祭祀、宗教用品的，镇人民政府、街道办事处或者自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构报市、县级人民政府决定调整防火区的范围后，结合当地风俗习惯和社情民意就近设立集中处理点，并做好用火安全防范措施。

[第 14 条 · 防火区范围调整程序 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火区范围调整程序。调整森林防火区范围由市、县级人民政府决定并向社会公布。 -/
def completesZoneAdjustment (decidedByCityOrCounty publishedToPublic : Bool) : Bool :=
  decidedByCityOrCounty && publishedToPublic

theorem completesZoneAdjustment_when_decision_published :
    completesZoneAdjustment true true = true := by decide

example : completesZoneAdjustment true true = true := by decide
example : completesZoneAdjustment true false = false := by decide
```

</details>

> 第十六条　在森林防火区确因防治病虫鼠害、冻害、勘察、工程建设等特殊情况确需要野外用火的，用火单位或者个人应当向用火所在地的县级人民政府或者其委托的林业主管部门、镇人民政府、街道办事处，或者自然保护区、风景名胜区、森林公园、国有林场、工业园区等的管理机构提出书面申请，由县级人民政府或者其委托的林业主管部门、镇人民政府、街道办事处审批。

[第 16 条 · 书面申请和审批 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面申请和审批。前提为本条所列须申请的情形，用火单位或者个人须提出书面申请，审批由县级人民政府或其委托的法定机关作出。 -/
def completesApplicationProcedure (writtenApplication approvedByCompetentAuthority : Bool) : Bool :=
  writtenApplication && approvedByCompetentAuthority

theorem completesApplicationProcedure_when_written_and_approved :
    completesApplicationProcedure true true = true := by decide

example : completesApplicationProcedure true true = true := by decide
example : completesApplicationProcedure false true = false := by decide
```

</details>

> 第十七条　经批准野外用火的，用火单位或者个人应当在批准的时间和地点用火，指定专人负责，并符合下列要求：
> （一）三级以下森林火险和二级风以下天气条件；
> （二）用火点周围开设十米以上宽的防火隔离带；
> （三）组织扑救人员；
> （四）用火后应当清理现场、熄灭余火；
> （五）有相应的扑救山火应急预案；
> （六）落实其他用火安全防范措施。
> 镇人民政府、街道办事处按照实际需要派出森林消防队员或者护林员等监管人员，并配带扑火工具。

[第 17 条 · 书面批准范围与责任人 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面批准范围与责任人。在已经批准的前提下，按批准的时间和地点并指定专人负责属于并列要求。 -/
def meetsApprovalAndStaffingDuties (withinApprovedTimeAndPlace designatedPerson : Bool) : Bool :=
  withinApprovedTimeAndPlace && designatedPerson

theorem meetsApprovalAndStaffingDuties_when_conditions_met :
    meetsApprovalAndStaffingDuties true true = true := by decide

example : meetsApprovalAndStaffingDuties true true = true := by decide
example : meetsApprovalAndStaffingDuties true false = false := by decide
```

</details>

> 第十八条　在森林防火区进行作业应当遵守下列规定：
> （一）需要进入森林防火区进行实弹演习、爆破等活动的，应当报市、县级人民政府批准，并采取必要的防火措施；
> （二）相关单位因处置突发事件或者执行其他紧急任务经批准需要进入森林防火区的，应严格用火管理，防范森林火灾发生；
> （三）进入森林防火区的各种机动车辆应当按照规定安装防火装置，配备灭火器材；
> （四）公路、铁路、电力、通信线路和石油、天然气管道等设施的森林防火责任单位应当沿路、线和管道开设防火隔离带，并组织人员巡护检修，消除森林火灾隐患。

[第 18 条 · 紧急任务进区管理 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急任务进区管理。获准因突发事件或其他紧急任务进入森林防火区的单位须严格用火管理。 -/
def requiresStrictEmergencyFireManagement (emergencyOrUrgentTask approvedEntry : Bool) : Bool :=
  emergencyOrUrgentTask && approvedEntry

theorem requiresStrictEmergencyFireManagement_when_emergency_entry_approved :
    requiresStrictEmergencyFireManagement true true = true := by decide

example : requiresStrictEmergencyFireManagement true true = true := by decide
example : requiresStrictEmergencyFireManagement true false = false := by decide
```

</details>

> 第二十一条　森林特别防护期内，经市、县级人民政府决定，林业主管部门可以设立临时性森林防火检查站，对进入森林防火区的人员和车辆进行防火宣传和火源检查，并有权对携带的火源、易燃易爆物品集中保管，有关单位和个人应当予以配合。

[第 21 条 · 检查站设立条件 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查站设立条件。森林特别防护期内，经市、县级人民政府决定，林业主管部门可以设立临时性森林防火检查站。 -/
def forestryDepartmentMayEstablishStation (specialProtectionPeriod cityOrCountyDecision : Bool) : Bool :=
  specialProtectionPeriod && cityOrCountyDecision

theorem forestryDepartmentMayEstablishStation_when_in_period_with_decision :
    forestryDepartmentMayEstablishStation true true = true := by decide

example : forestryDepartmentMayEstablishStation true true = true := by decide
example : forestryDepartmentMayEstablishStation true false = false := by decide
```

</details>

> 第二十八条　违反本条例规定，本市各级人民政府及其森林防灭火指挥部、林业主管部门和其他有关单位及其工作人员，有下列行为之一的，责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）未依法落实森林防火责任制，应当签订责任书而未签订责任书的；
> （二）未按照国家和省有关标准加强森林防火设施建设的；
> （三）未履行野外用火管理职责的；
> （四）对不符合森林防火要求的野外用火或者实弹演习、爆破等活动予以批准的；
> （五）发现森林火灾隐患未及时下达森林火灾隐患整改通知书的；
> （六）未按照规定落实森林防火值班制度的；
> （七）不依法履行职责的其他行为。

[第 28 条 · 责任书缺签的整改 · 查看 Lean 形式化](梅州市森林火源管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任书缺签的整改。对本条所列行政责任主体，应当签订森林防火责任书而未签订的，责令改正。 -/
def ordersCorrectionForUnsignedAgreement (signingRequired agreementSigned : Bool) : Bool :=
  signingRequired && !agreementSigned

theorem ordersCorrectionForUnsignedAgreement_when_required_signature_missing :
    ordersCorrectionForUnsignedAgreement true false = true := by decide

example : ordersCorrectionForUnsignedAgreement true false = true := by decide
example : ordersCorrectionForUnsignedAgreement true true = false := by decide
```

</details>

### [梅州市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e)

索引公布日 2025-12-17，施行日 2026-02-01。

> 第五条　镇级河长湖长、村级河长湖长在开展河湖巡查、问题排查整治及其他日常管理工作中，依法做好河道采砂监督工作，发现涉及河道采砂违法违规行为的，及时劝阻、制止，并向上一级河长湖长或者有关主管部门报告。

[第 5 条 · 镇级和村级河长湖长发现采砂违法违规行为后的程序 · 查看 Lean 形式化](梅州市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇级和村级河长湖长发现采砂违法违规行为后的程序。在日常管理中发现涉及河道采砂的违法违规行为后，应及时劝阻、制止，并向上一级河长湖长或有关主管部门报告。 -/
def sandMiningDiscoveryResponse
    (detected timelyDissuasion timelyIntervention reportToSuperior reportToDepartment : Bool) : Bool :=
  !detected || (timelyDissuasion && timelyIntervention && (reportToSuperior || reportToDepartment))

theorem discoveryRequiresReport
    (dissuaded stopped superior department : Bool)
    (compliant : sandMiningDiscoveryResponse true dissuaded stopped superior department = true) :
    superior = true ∨ department = true := by
  simp [sandMiningDiscoveryResponse, Bool.and_eq_true, Bool.or_eq_true] at compliant
  exact compliant.2

example : sandMiningDiscoveryResponse true true true false true = true := by decide
example : sandMiningDiscoveryResponse true true true false false = false := by decide
```

</details>

> 第二十五条　国家工作人员参与河道采砂经营活动，或者纵容、包庇河道采砂、运砂违法行为，或者对非法采砂、运砂、停泊等行为不按规定给予行政处罚，或者其他不履行监督管理职责，滥用职权、徇私舞弊、玩忽职守的，依法给予处分，构成犯罪的，依法追究刑事责任。

[第 25 条 · 国家工作人员参与河道采砂经营的责任分支 · 查看 Lean 形式化](梅州市河道采砂管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家工作人员参与河道采砂经营的责任分支。以国家工作人员参与河道采砂经营为触发情形，构成犯罪时另追究刑事责任。 -/
def participationAccountability (publicOfficer participated constitutesCrime : Bool) : Bool × Bool :=
  let disciplinaryTrack := publicOfficer && participated
  (disciplinaryTrack, disciplinaryTrack && constitutesCrime)

theorem criminalParticipationTriggersBothTracks :
    participationAccountability true true true = (true, true) := by decide

example : participationAccountability true true false = (true, false) := by decide
example : participationAccountability true false true = (false, false) := by decide
```

</details>

### [梅州市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75)

索引公布日 2023-10-17，施行日 2023-11-01。

> 第十一条　自然资源主管部门供应城市建设用地时，将纳入国土空间详细规划的海绵城市建设主要指标纳入规划条件。

[第 11 条 · 城市建设用地供应的规划条件 · 查看 Lean 形式化](梅州市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建设用地供应的规划条件。自然资源主管部门供应城市建设用地时，已经纳入国土空间详细规划的海绵城市建设主要指标必须进入规划条件。 -/
def spongeIndicatorCondition (supplyingUrbanLand inDetailedPlan inPlanningConditions : Bool) : Bool :=
  !(supplyingUrbanLand && inDetailedPlan) || inPlanningConditions

theorem plannedIndicatorCannotBeOmitted :
    spongeIndicatorCondition true true false = false := by decide

example : spongeIndicatorCondition true true true = true := by decide
example : spongeIndicatorCondition true false false = true := by decide
```

</details>

> 第二十条　海绵城市设施运营维护主体建立管理制度和操作规程，可以利用数字化信息技术、监测手段，对设施进行管理维护。

[第 20 条 · 运营维护主体的制度和规程 · 查看 Lean 形式化](梅州市海绵城市建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运营维护主体的制度和规程。运营维护主体应建立管理制度和操作规程。数字化管理手段属于可选项。 -/
def spongeMaintenanceArrangements
    (managementSystem operatingProcedures : Bool) : Bool :=
  managementSystem && operatingProcedures

theorem digitalToolsDoNotSupplyMissingProcedures (managementSystem : Bool) :
    spongeMaintenanceArrangements managementSystem false = false := by
  simp [spongeMaintenanceArrangements]

example : spongeMaintenanceArrangements true true = true := by decide
example : spongeMaintenanceArrangements false true = false := by decide
```

</details>

### [梅州市红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef)

索引公布日 2020-12-04，施行日 2021-01-01。

> 第十二条　任何单位或者个人认为有价值的红色资源应当列入保护名录的，可以向所在地的县级人民政府文化主管部门或者党史研究机构提出申报建议，并提供相关依据。

[第 12 条 · 保护名录申报建议 · 查看 Lean 形式化](梅州市红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录申报建议。认为应当列入保护名录并提供依据的单位或个人，可向所在地县级文化主管部门或党史研究机构提出建议。 -/
def nominationSuggestion (shouldList evidence localCultureDepartment localPartyHistoryOffice : Bool) : Bool :=
  shouldList && evidence && (localCultureDepartment || localPartyHistoryOffice)

theorem nominationSuggestionRule (listed culture history : Bool) : nominationSuggestion listed false culture history = false := by
  simp [nominationSuggestion]

example : nominationSuggestion true true false true = true := by decide
example : nominationSuggestion true false true false = false := by decide
```

</details>

> 第十八条　红色资源保护资金应当重点保障列入保护名录的红色资源的保护利用，并主要用于以下支出：
> （一）红色资源保护规划编制；
> （二）红色资源调查、认定、档案管理；
> （三）保护单位标志制作、设置；
> （四）不可移动红色资源的修缮、保养和抢救性保护；
> （五）可移动红色资源的征集、收购、修复等；
> （六）聘请红色资源保护管理人员；
> （七）促进红色资源传承利用的项目申报；
> （八）红色资源的理论和应用研究；
> （九）对红色资源保护作出突出贡献的单位和个人的奖励；
> （十）红色资源保护方面的其他支出。
> 保护资金实行专款专用，分账核算，接受财政、审计监督。

[第 18 条 · 第二款资金管理 · 查看 Lean 形式化](梅州市红色资源保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款资金管理。保护资金须专款专用、分账核算并接受财政和审计监督。 -/
def fundManagement (earmarked separateAccounts financeOversight auditOversight : Bool) : Bool :=
  earmarked && separateAccounts && financeOversight && auditOversight

theorem fundManagementRule (earmarked separateAccounts audit : Bool) : fundManagement earmarked separateAccounts false audit = false := by
  simp [fundManagement]

example : fundManagement true true true true = true := by decide
example : fundManagement true true false true = false := by decide
```

</details>

> 第二十二条　市、县级人民政府可以根据不可移动红色资源保护的实际需要，对保护范围内与不可移动红色资源历史风貌不相协调的建筑物、构筑物等依法进行改造，涉及非国有的不可移动红色资源应当征得所有权人的同意，并依照相关规定给予公平、合理的补偿。对不可移动红色资源保护范围内的违法建筑物、构筑物以及其他违法设施依法予以拆除。

[第 22 条 · 非国有资源保护范围内的改造 · 查看 Lean 形式化](梅州市红色资源保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有资源保护范围内的改造。依法改造风貌不协调的建筑物构筑物，涉及非国有不可移动红色资源的，还须取得所有权人同意并按规定给予公平合理补偿。 -/
def adaptationRequirements (protectionNeed inZone incompatible lawful nonStateResource consent fairCompensation : Bool) : Bool :=
  protectionNeed && inZone && incompatible && lawful && (!nonStateResource || (consent && fairCompensation))

theorem adaptationRequirementsRule (need zone incompatible lawful compensation : Bool) : adaptationRequirements need zone incompatible lawful true false compensation = false := by
  simp [adaptationRequirements]

example : adaptationRequirements true true true true true true true = true := by decide
example : adaptationRequirements true true true true true false true = false := by decide
```

</details>

> 第二十五条　红色资源按照下列规定确定保护责任人：
> （一）红色资源为国有的，其使用人或者实际管理人为保护责任人；
> （二）红色资源为非国有的，其所有权人为保护责任人，所有权人、使用人、实际管理人另有约定的，从其约定；
> （三）所有权人、使用人、实际管理人都不明确的，红色资源所在地的镇人民政府或者街道办事处为保护责任人。

[第 25 条 · 第三项属地兜底责任 · 查看 Lean 形式化](梅州市红色资源保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项属地兜底责任。所有权人、使用人和实际管理人均不明确时，由所在地镇政府或街道办担任保护责任人。 -/
def localProtectionFallback (ownerKnown userKnown managerKnown : Bool) : Bool :=
  !ownerKnown && !userKnown && !managerKnown

theorem localProtectionFallbackRule (owner manager : Bool) : localProtectionFallback owner true manager = false := by
  simp [localProtectionFallback]

example : localProtectionFallback false false false = true := by decide
example : localProtectionFallback false true false = false := by decide
```

</details>

### [梅州市青少年足球发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69)

索引公布日 2024-12-05，施行日 2025-01-01。

> 第二十条　职业足球俱乐部按照各级足球协会的要求，结合自身实际，组建适龄梯队，制定训练和发展计划，配备专业人员进行管理和运行。
> 市、县级人民政府及其体育、教育行政部门通过购买服务等方式支持职业足球俱乐部与足球协会、青少年足球训练中心、各类学校共建梯队。

[第 20 条 · 职业足球俱乐部适龄梯队建设 · 查看 Lean 形式化](梅州市青少年足球发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业足球俱乐部适龄梯队建设。职业俱乐部组建适龄梯队，制定训练和发展计划，并配备专业人员进行管理和运行。 -/
def youthAcademyArrangements
    (ageAppropriateTeams trainingPlan developmentPlan professionalStaff : Bool) : Bool :=
  ageAppropriateTeams && trainingPlan && developmentPlan && professionalStaff

theorem academyRequiresTrainingAndDevelopmentPlans
    (teams training development staff : Bool)
    (compliant : youthAcademyArrangements teams training development staff = true) :
    training = true ∧ development = true := by
  simp [youthAcademyArrangements, Bool.and_eq_true] at compliant
  exact ⟨compliant.1.1.2, compliant.1.2⟩

example : youthAcademyArrangements true true true true = true := by decide
example : youthAcademyArrangements true false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [梅州市优化营商环境条例](原文/梅州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f) | 33 | [1](梅州市优化营商环境条例.lean#L11) · [第 2 条 · 加强工作](条文补录1701.lean#L12) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 4 条 · 制定编制主体](条文补录2201.lean#L12) · [第 5 条 · 并列四项任务](条文补录1101.lean#L13) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](梅州市优化营商环境条例.lean#L25) · [第 9 条 · 并列义务](条文补录401.lean#L15) · [第 10 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 11 条 · 推动职责核对](条文补录2801.lean#L13) · [第 12 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 并列四项任务](条文补录1101.lean#L26) · [第 17 条 · 两项禁止](条文补录601.lean#L14) · [第 18 条 · 及时办理](条文补录1201.lean#L13) · [19](梅州市优化营商环境条例.lean#L39) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 22 条 · 鼓励事项](条文补录1501.lean#L12) · [第 23 条 · 并列三项任务](条文补录1101.lean#L39) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 及时办理](条文补录1201.lean#L39) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 30 条 · 义务](行为规范001.lean#L16) · [第 31 条 · 逐年办理](条文补录1201.lean#L52) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 33 条 · 义务中的两项关联记录](条文补录14202.lean#L12) |
| [梅州市优化要素配置促进创新创业条例](原文/梅州市优化要素配置促进创新创业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L52) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L38) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 14 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 义务](行为规范001.lean#L46) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L50) · [第 21 条 · 支持职责核对](条文补录2801.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L58) · [第 24 条 · 义务](行为规范001.lean#L62) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 义务](行为规范001.lean#L70) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 32 条 · 义务](行为规范001.lean#L74) · [第 33 条 · 各级职责](条文补录701.lean#L14) · [第 34 条 · 开展活动](条文补录1701.lean#L25) · [35](梅州市优化要素配置促进创新创业条例.lean#L11) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 37 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 38 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 39 条 · 开展活动](条文补录1701.lean#L38) · [第 40 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 42 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 43 条 · 分句条件义务](条文补录601.lean#L27) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 责令改正事项核对](条文补录8901.lean#L11) · [47](施行日期.lean#L1) |
| [梅州市农村生活垃圾管理条例](原文/梅州市农村生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [3](梅州市农村生活垃圾管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L81) · [第 8 条 · 义务](行为规范001.lean#L85) · [9](梅州市农村生活垃圾管理条例.lean#L25) · [第 10 条 · 并列两项任务](条文补录1101.lean#L78) · [11](梅州市农村生活垃圾管理条例.lean#L39) · [第 12 条 · 决定审批主体](条文补录2201.lean#L25) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 普遍义务](条文补录701.lean#L27) · [第 17 条 · 标准规范核对](条文补录1401.lean#L13) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [19](梅州市农村生活垃圾管理条例.lean#L59) · [第 20 条 · 直接负责事项](条文补录801.lean#L26) · [第 21 条 · 并列义务](条文补录401.lean#L28) · [第 22 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 25 条 · 办理管理主体](条文补录2201.lean#L38) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 并列四项任务](条文补录1101.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L89) · [第 29 条 · 结合情形核对](条文补录2701.lean#L25) · [第 30 条 · 层级履行核对](条文补录4701.lean#L58) · [第 31 条 · 义务](行为规范001.lean#L93) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 责令事项核对](条文补录2601.lean#L12) · [第 35 条 · 责令事项核对](条文补录2601.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L14) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L12) · [39](梅州市农村生活垃圾管理条例.lean#L77) · [第 40 条 · 何时开始施行](条文补录14201.lean#L14) |
| [梅州市制定地方性法规条例](原文/梅州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 明确事项核对](条文补录3001.lean#L12) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 制定编制主体](条文补录2201.lean#L51) · [第 17 条 · 报告报送要求](条文补录2401.lean#L24) · [第 18 条 · 职责分工事项](条文补录801.lean#L41) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L100) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 23 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 27 条 · 并列行为核对](条文补录2301.lean#L26) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L39) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 36 条 · 过半数](条文补录101.lean#L13) · [第 37 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 38 条 · 条件义务](条文补录401.lean#L41) · [第 39 条 · 并列行为核对](条文补录2301.lean#L40) · [第 40 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 41 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 45 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 46 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 48 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 49 条 · 派员职责核对](条文补录2801.lean#L52) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 51 条 · 阶段义务](条文补录501.lean#L41) · [第 52 条 · 听取职责核对](条文补录2801.lean#L65) · [第 53 条 · 报告报送要求](条文补录2401.lean#L37) · [第 54 条 · 报告报送要求](条文补录2401.lean#L50) · [55](梅州市制定地方性法规条例.lean#L13) · [第 56 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 57 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 58 条 · 过半数](条文补录101.lean#L26) · [第 59 条 · 可选决策程序](条文补录3101.lean#L68) · [第 60 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 62 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L12) · [第 63 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 64 条 · 条件义务](条文补录401.lean#L54) · [第 65 条 · 日数余量](条文补录001.lean#L27) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 68 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [69](梅州市制定地方性法规条例.lean#L45) · [第 70 条 · 过半数](条文补录101.lean#L41) · [第 71 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 72 条 · 日数余量](条文补录001.lean#L40) · [第 73 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 74 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 75 条 · 何时开始施行](条文补录14201.lean#L28) |
| [梅州市城市市容和环境卫生管理条例](原文/梅州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](梅州市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 12 条 · 义务与禁止](条文补录601.lean#L66) · [第 13 条 · 办理管理主体](条文补录2201.lean#L64) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L14) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 禁止](行为规范001.lean#L107) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 及时办理](条文补录1201.lean#L65) · [第 26 条 · 鼓励事项](条文补录1501.lean#L82) · [第 27 条 · 条件义务](条文补录401.lean#L93) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [第 30 条 · 禁止行为](条文补录001.lean#L53) · [第 31 条 · 标准规范核对](条文补录1401.lean#L26) · [第 32 条 · 禁止行为](条文补录001.lean#L72) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L52) · [34](梅州市城市市容和环境卫生管理条例.lean#L30) · [第 35 条 · 并列行为核对](条文补录2301.lean#L54) · [第 36 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 37 条 · 禁止行为](条文补录001.lean#L89) · [第 38 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 39 条 · 条件义务](条文补录401.lean#L119) · [第 40 条 · 及时办理](条文补录1201.lean#L78) · [第 41 条 · 并列义务](条文补录401.lean#L132) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 43 条 · 义务](行为规范001.lean#L111) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 45 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 47 条 · 并列行为核对](条文补录2301.lean#L68) · [第 48 条 · 配套单阶段核对](条文补录5601.lean#L11) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 50 条 · 普遍禁止](条文补录701.lean#L40) · [第 51 条 · 层级履行核对](条文补录4701.lean#L88) · [第 52 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 53 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 54 条 · 加强工作](条文补录1701.lean#L77) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 58 条 · 组织实施主体](条文补录2201.lean#L77) · [第 59 条 · 罚款区间](数值规则.lean#L24) · [第 60 条 · 责令事项及前提核对](条文补录14801.lean#L11) · [第 61 条 · 何时开始施行](条文补录14201.lean#L42) |
| [梅州市客家围龙屋保护条例](原文/梅州市客家围龙屋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 8 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 主体权利行使](条文补录901.lean#L25) · [11](梅州市客家围龙屋保护条例.lean#L11) · [第 12 条 · 前置时点下的义务记录](条文补录12301.lean#L13) · [13](梅州市客家围龙屋保护条例.lean#L28) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L54) · [15](梅州市客家围龙屋保护条例.lean#L44) · [第 16 条 · 义务](行为规范001.lean#L27) · [第 17 条 · 层级履行核对](条文补录4701.lean#L103) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 19 条 · 分项义务](条文补录301.lean#L54) · [第 20 条 · 并列义务](条文补录401.lean#L145) · [第 21 条 · 适应关系核对](条文补录2701.lean#L51) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 24 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [25](梅州市客家围龙屋保护条例.lean#L58) · [第 26 条 · 清单义务适用](条文补录2001.lean#L13) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 30 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 31 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 32 条 · 适用语境与选择办理](条文补录14403.lean#L28) · [33](梅州市客家围龙屋保护条例.lean#L85) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 35 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 37 条 · 禁止](行为规范001.lean#L31) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 40 条 · 罚款上限](条文补录101.lean#L55) · [第 41 条 · 同版引款前件](条文补录10201.lean#L12) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L65) · [43](梅州市客家围龙屋保护条例.lean#L106) · [第 44 条 · 何时开始施行](条文补录14401.lean#L14) |
| [梅州市客家菜传承发展促进条例](原文/梅州市客家菜传承发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c) | 21 | [1](梅州市客家菜传承发展促进条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 4 条 · 阶段义务](条文补录501.lean#L67) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 10 条 · 各级职责](条文补录701.lean#L53) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 义务](行为规范001.lean#L118) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [17](梅州市客家菜传承发展促进条例.lean#L25) · [第 18 条 · 按项核对可选方式](条文补录9301.lean#L80) · [第 19 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 20 条 · 鼓励事项](条文补录1501.lean#L110) · [第 21 条 · 何时开始施行](条文补录001.lean#L110) |
| [梅州市文明行为促进条例](原文/梅州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L110) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 村居委员会职责](条文补录701.lean#L66) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L164) · [10](梅州市文明行为促进条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L125) · [第 12 条 · 义务](行为规范001.lean#L129) · [13](梅州市文明行为促进条例.lean#L26) · [第 14 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L79) · [16](梅州市文明行为促进条例.lean#L47) · [17](梅州市文明行为促进条例.lean#L70) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 19 条 · 首项核对办理规定](条文补录17501.lean#L33) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 23 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [25](梅州市文明行为促进条例.lean#L102) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 27 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 28 条 · 义务](行为规范001.lean#L133) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L123) |
| [梅州市暴雨灾害预警与响应条例](原文/梅州市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L132) · [3](梅州市暴雨灾害预警与响应条例.lean#L84) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [6](梅州市暴雨灾害预警与响应条例.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 并列三项任务](条文补录1101.lean#L104) · [第 9 条 · 明示途径核对](条文补录2701.lean#L64) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 13 条 · 义务](行为规范001.lean#L140) · [第 14 条 · 村居委员会职责](条文补录701.lean#L79) · [15](梅州市暴雨灾害预警与响应条例.lean#L25) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 17 条 · 周期办理](条文补录1201.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L144) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [20](梅州市暴雨灾害预警与响应条例.lean#L40) · [第 21 条 · 义务](行为规范001.lean#L148) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L152) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 25 条 · 并列行为核对](条文补录2301.lean#L82) · [第 26 条 · 直接负责事项](条文补录801.lean#L71) · [第 27 条 · 义务](行为规范001.lean#L156) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 29 条 · 义务](行为规范001.lean#L160) · [第 30 条 · 并列两项任务](条文补录1101.lean#L117) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 32 条 · 分句条件义务](条文补录601.lean#L105) · [第 33 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 34 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 35 条 · 逐项履行核对](条文补录4301.lean#L12) · [36](梅州市暴雨灾害预警与响应条例.lean#L100) · [37](梅州市暴雨灾害预警与响应条例.lean#L130) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 39 条 · 任一情形](条文补录001.lean#L136) · [40](梅州市暴雨灾害预警与响应条例.lean#L60) · [第 41 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [42](梅州市暴雨灾害预警与响应条例.lean#L162) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L119) |
| [梅州市森林火源管理条例](原文/梅州市森林火源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](梅州市森林火源管理条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L167) · [第 7 条 · 并列义务](条文补录401.lean#L171) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L103) · [9](梅州市森林火源管理条例.lean#L25) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 11 条 · 各级职责](条文补录701.lean#L105) · [第 12 条 · 主体权利行使](条文补录901.lean#L38) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L118) · [14](梅州市森林火源管理条例.lean#L43) · [第 15 条 · 禁止行为](条文补录001.lean#L155) · [16](梅州市森林火源管理条例.lean#L59) · [17](梅州市森林火源管理条例.lean#L73) · [18](梅州市森林火源管理条例.lean#L94) · [第 19 条 · 并列公开核对](条文补录2301.lean#L96) · [第 20 条 · 义务与禁止](条文补录601.lean#L131) · [21](梅州市森林火源管理条例.lean#L112) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 23 条 · 层级履行核对](条文补录4701.lean#L148) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 25 条 · 罚款区间](条文补录001.lean#L175) · [第 26 条 · 罚款区间](数值规则.lean#L47) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L91) · [28](梅州市森林火源管理条例.lean#L126) · [第 29 条 · 何时开始施行](条文补录14201.lean#L56) |
| [梅州市河道采砂管理条例](原文/梅州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 分项义务](条文补录301.lean#L148) · [第 4 条 · 并列两项任务](条文补录1101.lean#L130) · [5](梅州市河道采砂管理条例.lean#L11) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 组织实施主体](条文补录2201.lean#L90) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 数量上限](条文补录101.lean#L66) · [第 15 条 · 日数余量](条文补录001.lean#L191) · [第 16 条 · 义务](行为规范001.lean#L174) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 19 条 · 期限余量](数值规则.lean#L60) · [第 20 条 · 并列义务](条文补录401.lean#L210) · [第 21 条 · 并列行为核对](条文补录2301.lean#L110) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 23 条 · 义务与禁止](条文补录601.lean#L183) · [第 24 条 · 列举情形之一](条文补录301.lean#L174) · [25](梅州市河道采砂管理条例.lean#L30) · [第 26 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L206) |
| [梅州市海绵城市建设管理条例](原文/梅州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 开展活动](条文补录1701.lean#L116) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [11](梅州市海绵城市建设管理条例.lean#L11) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 18 条 · 义务](行为规范001.lean#L181) · [第 19 条 · 制定编制主体](条文补录2201.lean#L103) · [20](梅州市海绵城市建设管理条例.lean#L25) · [第 21 条 · 依规办理核对](条文补录3801.lean#L12) · [第 22 条 · 禁止](行为规范001.lean#L185) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 加强工作](条文补录1701.lean#L129) · [第 25 条 · 并列三项任务](条文补录1101.lean#L143) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 28 条 · 及时办理](条文补录1201.lean#L117) · [第 29 条 · 义务](行为规范001.lean#L189) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L219) |
| [梅州市红色资源保护条例](原文/梅州市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L209) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 会同职责核对](条文补录2801.lean#L104) · [第 8 条 · 制定编制主体](条文补录2201.lean#L116) · [第 9 条 · 禁止](行为规范001.lean#L196) · [第 10 条 · 登记备案要求](条文补录2401.lean#L63) · [第 11 条 · 数量下限](条文补录101.lean#L78) · [12](梅州市红色资源保护条例.lean#L11) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L73) · [第 15 条 · 义务](行为规范001.lean#L200) · [第 16 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 17 条 · 并列两项任务](条文补录1101.lean#L156) · [18](梅州市红色资源保护条例.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L204) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [22](梅州市红色资源保护条例.lean#L50) · [第 23 条 · 分项禁止](条文补录301.lean#L225) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [25](梅州市红色资源保护条例.lean#L64) · [第 26 条 · 分项义务](条文补录301.lean#L248) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 29 条 · 条件义务](条文补录401.lean#L223) · [第 30 条 · 及时办理](条文补录1201.lean#L130) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 免费办理](条文补录1201.lean#L143) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 34 条 · 鼓励事项](条文补录1501.lean#L138) · [第 35 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 36 条 · 条件许可行为](条文补录901.lean#L51) · [第 37 条 · 分句条件义务](条文补录601.lean#L196) · [第 38 条 · 层级履行核对](条文补录4701.lean#L163) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 43 条 · 同版引款前件](条文补录10201.lean#L30) · [第 44 条 · 何时开始施行](条文补录001.lean#L232) |
| [梅州市青少年足球发展促进条例](原文/梅州市青少年足球发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L268) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 并列三项任务](条文补录1101.lean#L169) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 8 条 · 鼓励事项](条文补录1501.lean#L152) · [第 9 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 按项核对列明工作](条文补录9301.lean#L165) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L167) · [20](梅州市青少年足球发展促进条例.lean#L11) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 23 条 · 加强工作](条文补录1701.lean#L155) · [第 24 条 · 支持事项](条文补录1501.lean#L166) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 26 条 · 义务](行为规范001.lean#L211) · [第 27 条 · 并列三项任务](条文补录1101.lean#L182) · [第 28 条 · 支持事项](条文补录1501.lean#L180) · [第 29 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 30 条 · 支持事项](条文补录1501.lean#L194) · [第 31 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 32 条 · 鼓励事项](条文补录1501.lean#L208) · [第 33 条 · 并列三项任务](条文补录1101.lean#L195) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 35 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 38 条 · 义务](行为规范001.lean#L215) · [第 39 条 · 并列两项任务](条文补录1101.lean#L208) · [第 40 条 · 义务](行为规范001.lean#L219) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 42 条 · 支持事项](条文补录1501.lean#L222) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 44 条 · 义务](行为规范001.lean#L223) · [第 45 条 · 何时开始施行](条文补录001.lean#L245) |
