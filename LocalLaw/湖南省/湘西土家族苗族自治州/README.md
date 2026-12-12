# 湘西土家族苗族自治州地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **408 条**，0 件条数待核。已开始 10 件，含 27 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第一条　为了保护和合理利用保靖黄金茶古茶树资源，根据相关法律法规，结合实际，制定本规定。
> 本规定所称保靖黄金茶古茶树资源（以下简称古茶树资源），是指位于湘西土家族苗族自治州（以下简称州）保靖县吕洞山镇黄金村库鲁、夯纳乌、德让拱、格者麦、龙颈坳、团田、冷寨河七片古茶园范围内的茶树以及相应物种、环境形成的茶树群落。

[第 1 条 · 古茶树资源定义 · 查看 Lean 形式化](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源定义。保护范围对应黄金村列明的七片古茶园，对象为其范围内的茶树及由茶树、相应物种和环境形成的茶树群落。 -/
inductive Garden
  | kulu | hangnawu | deranggong | gezhemai | longjingao | tuantian | lengzhaihe
  | outside

inductive ResourceKind
  | teaTree | teaTreeCommunity | other

def listedGarden : Garden → Bool
  | .outside => false
  | _ => true

def isAncientTeaResource (garden : Garden) (kind : ResourceKind) : Bool :=
  listedGarden garden && (match kind with
    | .teaTree | .teaTreeCommunity => true
    | .other => false)

theorem communityProtectedExactlyInListedGardens (garden : Garden) :
    isAncientTeaResource garden .teaTreeCommunity = listedGarden garden := by
  cases garden <;> rfl

example : isAncientTeaResource .tuantian .teaTree = true := rfl
example : isAncientTeaResource .outside .teaTreeCommunity = false := rfl
example : isAncientTeaResource .kulu .other = false := rfl
```

</details>

> 第六条　禁止下列损害古茶树资源及其生存环境的行为：
> （一）擅自砍伐、采挖、移植；
> （二）擅自剥皮、掘根、折枝；
> （三）擅自开垦、采石、采砂、采土、采矿；
> （四）葬坟、烧荒；
> （五）毁坏保护标志和设施；
> （六）侵占和破坏古茶树种质资源；
> （七）其他损害古茶树资源及其生存环境的行为。
> 违反前款规定的，由农业、林业、民政等主管部门按照森林、种子、殡葬管理等法律法规进行处罚。

[第 6 条 · 古茶树资源保护行为禁令 · 查看 Lean 形式化](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源保护行为禁令。第一至三项以擅自实施为条件，第四至六项列明的行为不附该条件，第七项涵盖其他损害行为。 -/
inductive ResourceAction
  | fell | digOut | transplant | stripBark | digRoots | breakBranches
  | reclaim | quarry | extractSand | extractSoil | mine
  | buryGrave | burnWasteGround | destroyProtectionSignsOrFacilities
  | occupyOrDamageGermplasm | other

def prohibitedResourceAction (action : ResourceAction)
    (unauthorized otherDamage : Bool) : Bool :=
  match action with
  | .fell | .digOut | .transplant | .stripBark | .digRoots | .breakBranches
  | .reclaim | .quarry | .extractSand | .extractSoil | .mine =>
    unauthorized || otherDamage
  | .buryGrave | .burnWasteGround | .destroyProtectionSignsOrFacilities
  | .occupyOrDamageGermplasm => true
  | .other => otherDamage

theorem burningAndTransplantingConditions (unauthorized : Bool) :
    prohibitedResourceAction .burnWasteGround unauthorized false = true ∧
    prohibitedResourceAction .transplant unauthorized false = unauthorized := by
  exact ⟨rfl, Bool.or_false unauthorized⟩

example : prohibitedResourceAction .extractSand true false = true := rfl
example : prohibitedResourceAction .extractSand false false = false := rfl
example : prohibitedResourceAction .other false true = true := rfl
```

</details>

### [湘西土家族苗族自治州农村村民住房建设若干规定](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb)

索引公布日 2020-09-30，施行日 2020-12-01。

> 第九条　农村村民每户只能拥有一处宅基地，宅基地面积不得超过省规定标准。
> 农村村民申请获批新宅基地的，应当退出原有宅基地，原有宅基地交由村集体经济组织管理。原有宅基地上的住房应当于新房建成竣工之日起六个月内自行拆除，逾期不拆除的，依法组织拆除。确因传统村落、少数民族特色村寨、历史文化遗产等保护需要，原住房经依法处置后可以不予拆除。
> 县（市）人民政府可以采取多种形式，鼓励宅基地使用权人自愿有偿退出合法取得的宅基地。

[第 9 条 · 新宅基地获批后原住房的拆除 · 查看 Lean 形式化](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新宅基地获批后原住房的拆除。原住房原则上应在新房建成竣工之日起六个月内自行拆除；保护确有需要且经依法处置的，可以不予拆除。逾期未拆的，依法组织拆除。 -/
def organizedOldHomeDemolition
    (newSiteApproved pastSixMonthDeadline alreadyDemolished
      genuineProtectionNeed lawfullyDisposed : Bool) : Bool :=
  newSiteApproved && pastSixMonthDeadline && !alreadyDemolished &&
    !(genuineProtectionNeed && lawfullyDisposed)

theorem lawfulDispositionNeededForProtectionException :
    organizedOldHomeDemolition true true false true false = true := by
  decide

example : organizedOldHomeDemolition true true false true true = false := by decide
example : organizedOldHomeDemolition true false false false false = false := by decide
example : organizedOldHomeDemolition true true true false false = false := by decide
```

</details>

> 第十条　符合下列条件之一的农村村民可以申请建设住房：
> (一)具备分户条件，确需另立新户建设住房的;
> (二)现有住房属于危旧房需要拆除重建的;
> (三)原有住房因灾毁需要重建的;
> (四)因国家、集体建设需要迁建或者按政策实行移民搬迁的;
> (五)因改善住房条件，确需拆旧建新的；
> (六)法律法规规定的其他情形。

[第 10 条 · 农村村民可提出住房建设申请的条件 · 查看 Lean 形式化](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村民可提出住房建设申请的条件。农村村民具备任意一项所列条件即可申请。分户情形同时要求具备分户条件和确需另立新户建设住房。 -/
def mayApplyToBuild
    (isRuralVillager eligibleForDivision needsNewHouseholdHome
      unsafeOldHomeNeedsRebuild disasterDestroyedHomeNeedsRebuild
      relocationRequired improvementNeedsReplacement otherLegalGround : Bool) : Bool :=
  isRuralVillager &&
    ((eligibleForDivision && needsNewHouseholdHome) ||
      unsafeOldHomeNeedsRebuild || disasterDestroyedHomeNeedsRebuild ||
      relocationRequired || improvementNeedsReplacement || otherLegalGround)

theorem householdDivisionRequiresBothConditions (eligible needsHome : Bool) :
    mayApplyToBuild true eligible needsHome false false false false false =
      (eligible && needsHome) := by
  cases eligible <;> cases needsHome <;> decide

example : mayApplyToBuild true true true false false false false false = true := by decide
example : mayApplyToBuild true true false false false false false false = false := by decide
example : mayApplyToBuild true false false false true false false false = true := by decide
```

</details>

### [湘西土家族苗族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08)

索引公布日 2022-12-07，施行日 2023-01-01。

> 第十六条　禁止下列旅游不文明行为：
> （一）毁损文物古迹、风景名胜等旅游资源；
> （二）违反景区、景点管理规定，扰乱旅游秩序；
> （三）向游客索取小费，诱导、欺骗、强迫或者变相强迫游客购物或者参加额外付费旅游项目；
> （四）法律、法规禁止的其他旅游不文明行为。

[第 16 条 · 第十六条第二项 · 查看 Lean 形式化](湘西土家族苗族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第二项。违反景区或景点管理规定且扰乱旅游秩序的行为属于本项禁止情形。 -/
def art16SecondItem (breachesSiteRules disruptsTourismOrder : Bool) : Bool :=
  breachesSiteRules && disruptsTourismOrder

theorem art16_site_rule_and_disruption {breachesSiteRules disruptsTourismOrder : Bool}
    (breach : breachesSiteRules = true) (disruption : disruptsTourismOrder = true) :
    art16SecondItem breachesSiteRules disruptsTourismOrder = true := by
  simp [art16SecondItem, breach, disruption]

example : art16SecondItem true true = true := by decide
example : art16SecondItem true false = false := by decide
example : art16SecondItem false true = false := by decide
```

</details>

> 第十七条　禁止下列网络不文明行为：
> （一）利用互联网发布和传播虚假、低俗、淫秽、暴力等不良信息；
> （二）通过发帖、评论、人肉搜索等方式攻击、诽谤、谩骂他人，实施网络暴力；
> （三）通过电话、短信、微信等方式向不特定人发送商业信息，干扰他人正常生活；
> （四）法律、法规禁止的其他网络不文明行为。

[第 17 条 · 第十七条第三项 · 查看 Lean 形式化](湘西土家族苗族自治州文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第三项。通过电话、短信、微信等方式向不特定人发送商业信息并干扰他人正常生活的，属于本项禁止情形。 -/
def art17ThirdItem (usesCoveredChannel sendsCommercialMessage recipientsUnspecified
    disruptsNormalLife : Bool) : Bool :=
  usesCoveredChannel && sendsCommercialMessage && recipientsUnspecified && disruptsNormalLife

theorem art17_commercial_message_disruption {channel commercial unspecified disruption : Bool}
    (hc : channel = true) (hm : commercial = true)
    (hu : unspecified = true) (hd : disruption = true) :
    art17ThirdItem channel commercial unspecified disruption = true := by
  simp [art17ThirdItem, hc, hm, hu, hd]

example : art17ThirdItem true true true true = true := by decide
example : art17ThirdItem true true false true = false := by decide
example : art17ThirdItem true true true false = false := by decide
```

</details>

### [湘西土家族苗族自治州浦市历史文化名镇保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8)

索引公布日 2017-12-12，施行日 2018-03-01。

> 第十七条　建设控制地带东起沅水，北至护城河，西到浦阳路，南抵陆军监狱，范围内除核心区以外总面积约一百一十二公顷。
> 在建设控制地带内新建、扩建活动，应当经规划、文物等主管部门批准后才能进行，并且符合以下建设控制要求：
> （一）建筑层数不得超过四层，最高建筑檐口高度不得超过十三米；
> （二）外观造型采用青瓦坡屋顶，色彩以黑色、白色、灰色为主调；
> （三）外墙装饰应当使用与浦市历史文化名镇风貌相协调的建筑装饰材料。

[第 17 条 · 第二款建设控制地带内新建、扩建 · 查看 Lean 形式化](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款建设控制地带内新建、扩建。以厘米表示檐口高度，同时核对主管部门批准、层数、高度、屋顶、主调与外墙材料。 -/
def meetsConstructionControls (approved : Bool) (storeys eaveHeightCm : Nat)
    (tileRoof requiredMainColors compatibleWallMaterials : Bool) : Prop :=
  approved = true ∧ storeys ≤ 4 ∧ eaveHeightCm ≤ 1300 ∧
    tileRoof = true ∧ requiredMainColors = true ∧ compatibleWallMaterials = true

theorem constructionRejectedAboveEaveLimit {approved tileRoof requiredMainColors
    compatibleWallMaterials : Bool} {storeys eaveHeightCm : Nat}
    (overLimit : 1300 < eaveHeightCm) :
    ¬ meetsConstructionControls approved storeys eaveHeightCm tileRoof
      requiredMainColors compatibleWallMaterials := by
  intro meets
  exact (Nat.not_le_of_gt overLimit) meets.2.2.1

example : meetsConstructionControls true 4 1300 true true true := by
  unfold meetsConstructionControls
  decide

example : ¬ meetsConstructionControls true 4 1301 true true true := by
  unfold meetsConstructionControls
  decide

example : ¬ meetsConstructionControls false 4 1300 true true true := by
  unfold meetsConstructionControls
  decide
```

</details>

> 第十九条　对文物保护单位和保护规划确定保护的历史建筑进行维修的，应当依法办理相关审批手续。
> 古民居、古商铺等历史建筑、构筑物由所有权人进行维护。所有权人确实无能力维护的，经浦市历史文化名镇管理机构确认后，泸溪县人政府可以从保护资金中对历史建筑的维护和修缮给予补助，进行维护。

[第 19 条 · 第二款历史建筑维护和修缮补助 · 查看 Lean 形式化](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款历史建筑维护和修缮补助。在第二款所涉历史建筑范围内，以所有权人确实无能力维护且经管理机构确认为使用保护资金给予补助的前提。 -/
def meetsMaintenanceSubsidyPrerequisites (ownerUnableToMaintain agencyConfirmed : Bool) : Prop :=
  ownerUnableToMaintain = true ∧ agencyConfirmed = true

theorem subsidyPrerequisitesFailWithoutConfirmation (ownerUnableToMaintain : Bool) :
    ¬ meetsMaintenanceSubsidyPrerequisites ownerUnableToMaintain false := by
  intro prerequisites
  cases prerequisites.2

example : meetsMaintenanceSubsidyPrerequisites true true := by
  unfold meetsMaintenanceSubsidyPrerequisites
  decide

example : ¬ meetsMaintenanceSubsidyPrerequisites true false := by
  unfold meetsMaintenanceSubsidyPrerequisites
  decide
```

</details>

### [湘西土家族苗族自治州爱国卫生工作若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812)

索引公布日 2024-10-14，施行日 2024-11-01。

> 第五条　州、县（市）卫生健康部门应当组织开展吸烟危害和控制吸烟宣传教育。
> 禁止向未成年人销售烟草制品。经营者应当在经营场所显著位置设置不向未成年人销售烟草制品的标志。

[第 5 条 · 烟草制品销售场所 · 查看 Lean 形式化](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟草制品销售场所。禁止向未成年人销售烟草制品，经营者应在经营场所显著位置设置不向未成年人销售烟草制品的标志。 -/
def tobaccoRulesSatisfied (soldTobaccoToMinor prominentNoMinorSalesSign : Bool) : Bool :=
  !soldTobaccoToMinor && prominentNoMinorSalesSign

theorem saleToMinorFailsTobaccoRules (prominentSign : Bool) :
    tobaccoRulesSatisfied true prominentSign = false := by
  rfl

example : tobaccoRulesSatisfied false true = true := by decide
example : tobaccoRulesSatisfied false false = false := by decide
```

</details>

> 第十一条　任何单位和个人有权通过政务服务热线、信箱、电子邮箱等途径对违反本规定的行为进行投诉、举报。有关部门对投诉、举报事项应当及时处理和反馈，并对投诉人、举报人的信息予以保密。

[第 11 条 · 有关部门收到违反本规定行为的投诉或举报 · 查看 Lean 形式化](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门收到违反本规定行为的投诉或举报。有关部门应当及时处理和反馈，并对投诉人、举报人的信息予以保密。 -/
def complaintHandlingSatisfied (timelyHandling timelyFeedback identityInfoKeptConfidential : Bool) :
    Bool :=
  timelyHandling && timelyFeedback && identityInfoKeptConfidential

theorem timelyResponseStillRequiresConfidentiality (infoKeptConfidential : Bool) :
    complaintHandlingSatisfied true true infoKeptConfidential = infoKeptConfidential := by
  rfl

example : complaintHandlingSatisfied true true true = true := by decide
example : complaintHandlingSatisfied true false true = false := by decide
example : complaintHandlingSatisfied true true false = false := by decide
```

</details>

### [湘西土家族苗族自治州生物多样性保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a)

索引公布日 2020-08-07，施行日 2020-10-01。

> 第七条　州、县（市）人民政府应当将生物多样性保护内容纳入国民经济社会发展规划和国土空间规划，组织相关部门编制生物多样性保护规划或者行动计划，并公布实施。

[第 7 条 · 州、县（市）人民政府的保护规划职责 · 查看 Lean 形式化](湘西土家族苗族自治州生物多样性保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府的保护规划职责。保护内容纳入两类规划，组织编制保护规划或行动计划，并公布实施。 -/
def planningDutyMet (inDevelopmentPlan inSpatialPlan protectionPlan actionPlan publishedImplemented : Bool) : Bool :=
  inDevelopmentPlan && inSpatialPlan && (protectionPlan || actionPlan) && publishedImplemented

theorem actionPlanSatisfiesPlanningDuty :
    planningDutyMet true true false true true = true := by decide

example : planningDutyMet true true true false true = true := by decide
example : planningDutyMet true false true true true = false := by decide
example : planningDutyMet true true true false false = false := by decide
```

</details>

> 第十九条　州人民政府应当按照权限和程序划定生物多样性保护优先区域、生态保护红线，并向社会公布。
> 生物多样性保护优先区域、生态保护红线的调整应当以加强保护为目的，并按规定报批。

[第 19 条 · 保护优先区域和生态保护红线的调整 · 查看 Lean 形式化](湘西土家族苗族自治州生物多样性保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护优先区域和生态保护红线的调整。调整以加强保护为目的，并按规定报批。 -/
def adjustmentRequirementsMet (strengthensProtection submittedForApproval : Bool) : Bool :=
  strengthensProtection && submittedForApproval

theorem adjustmentRequiresSubmissionForApproval (strengthensProtection : Bool) :
    adjustmentRequirementsMet strengthensProtection false = false := by
  cases strengthensProtection <;> rfl

example : adjustmentRequirementsMet true true = true := by decide
example : adjustmentRequirementsMet false true = false := by decide
```

</details>

### [湘西土家族苗族自治州白云山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235)

索引公布日 2016-12-12，施行日 2017-01-01。

> 第十四条　白云山保护区内单一物种种群数量增长过快，造成生态失衡的，白云山保护区管理机构可以依法采取相应预防调控措施。

[第 14 条 · 保护区内单一物种种群 · 查看 Lean 形式化](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内单一物种种群。种群数量增长过快且造成生态失衡时，管理机构可以依法采取预防调控措施。 -/
def populationControl (inReserve singleSpecies rapidGrowth causesImbalance : Bool) : Bool :=
  inReserve && singleSpecies && rapidGrowth && causesImbalance

theorem populationControl_iff (inReserve singleSpecies rapidGrowth causesImbalance : Bool) :
    populationControl inReserve singleSpecies rapidGrowth causesImbalance = true ↔
      inReserve = true ∧ singleSpecies = true ∧ rapidGrowth = true ∧ causesImbalance = true := by
  cases inReserve <;> cases singleSpecies <;> cases rapidGrowth <;> cases causesImbalance <;> decide

example : populationControl true true true true = true := by decide
example : populationControl true true true false = false := by decide
```

</details>

> 第十五条　自治州人民政府、保靖县人民政府对白云山保护区内原有居民，在生态移民、生态补偿、节能工程、社会保障等方面给予重点扶持和优先安排。对白云山保护区核心区原有居民根据保护管理需要应当迁出的，依法给予安置；鼓励缓冲区、实验区原有居民迁出，并予以扶持和奖励。
> 白云山保护区因保护管理需要，使自然资源使用者的合法权益受到损害的，自治州人民政府、保靖县人民政府应当依法给予补偿。

[第 15 条 · 白云山保护区原有居民迁出 · 查看 Lean 形式化](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 白云山保护区原有居民迁出。核心区原有居民因保护管理需要应迁出的，依法给予安置；缓冲区和实验区原有居民迁出获得扶持和奖励。 -/
inductive RelocationZone where
  | core | buffer | experimental
  deriving DecidableEq

def coreRelocationPlacement (zone : RelocationZone)
    (existingResident requiredForManagement : Bool) : Bool :=
  decide (zone = .core) && existingResident && requiredForManagement

def relocationSupportReward (zone : RelocationZone)
    (existingResident movesOut : Bool) : Bool :=
  (decide (zone = .buffer) || decide (zone = .experimental)) && existingResident && movesOut

theorem coreRelocationPlacement_iff (zone : RelocationZone)
    (existingResident requiredForManagement : Bool) :
    coreRelocationPlacement zone existingResident requiredForManagement = true ↔
      zone = .core ∧ existingResident = true ∧ requiredForManagement = true := by
  cases zone <;> cases existingResident <;> cases requiredForManagement <;> decide

theorem relocationSupportReward_iff (zone : RelocationZone)
    (existingResident movesOut : Bool) :
    relocationSupportReward zone existingResident movesOut = true ↔
      (zone = .buffer ∨ zone = .experimental) ∧ existingResident = true ∧ movesOut = true := by
  cases zone <;> cases existingResident <;> cases movesOut <;> decide

example : coreRelocationPlacement .core true true = true := by decide
example : coreRelocationPlacement .core true false = false := by decide
example : relocationSupportReward .experimental true true = true := by decide
example : relocationSupportReward .buffer false true = false := by decide
```

</details>

### [湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f)

索引公布日 2025-10-11，施行日 2025-11-01。

> 第四条　县人民政府负责组织编制芙蓉镇历史文化名镇保护规划（以下简称保护规划），报省人民政府审批。
> 县人民政府负责芙蓉镇历史文化名镇保护规划的实施。
> 任何单位和个人不得擅自修改、变更或者不执行已通过的保护规划，确需调整或者变更的，应当按照原批准程序报批。

[第 4 条 · 已通过的芙蓉镇历史文化名镇保护规划 · 查看 Lean 形式化](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已通过的芙蓉镇历史文化名镇保护规划。确需调整或者变更时，应按原批准程序报批。 -/
def meetsPlanRevisionProcedure (revisionNecessary submitted originalProcedure : Bool) : Bool :=
  !revisionNecessary || (submitted && originalProcedure)

theorem originalApprovalProcedureRequired :
    meetsPlanRevisionProcedure true true false = false := by decide

example : meetsPlanRevisionProcedure true true true = true := by decide
example : meetsPlanRevisionProcedure true false true = false := by decide
```

</details>

> 第七条　建设控制地带内实行以下保护措施：
> （一）新建建筑、改建建筑建筑形式应当严格按照保护规划要求进行新建、改建，与传统建筑的风貌相协调，并依法履行报批手续；
> （二）新建、改建建筑高度、层数应当符合保护规划的要求，与传统风貌不协调的建筑，应当改造外观与历史风貌相协调，与核心保护范围有对景关系的建筑，应当控制其体量、色彩、材质，保证景观连续性；
> （三）保护规划规定的其它保护措施。

[第 7 条 · 建设控制地带内新建、改建建筑的第一项及第二项风貌措施 · 查看 Lean 形式化](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带内新建、改建建筑的第一项及第二项风貌措施。建筑形式、高度、层数应符合保护规划，并依法报批。传统风貌协调要求与对景建筑的体量、色彩、材质及景观连续性要求共同适用。 -/
def meetsConstructionControlMeasures
    (formConforms approvalFiled heightConforms floorCountConforms
      initiallyCompatible exteriorMadeCompatible facesCoreArea
      volumeControlled colorControlled materialsControlled landscapeContinuous : Bool) : Bool :=
  formConforms && approvalFiled && heightConforms && floorCountConforms &&
    (initiallyCompatible || exteriorMadeCompatible) &&
    (!facesCoreArea ||
      (volumeControlled && colorControlled && materialsControlled && landscapeContinuous))

theorem viewControlsRequiredForFacingBuildings :
    meetsConstructionControlMeasures
      true true true true true false true true true false true = false := by decide

example : meetsConstructionControlMeasures
    true true true true false true true true true true true = true := by decide
example : meetsConstructionControlMeasures
    true true true true false false false false false false false = false := by decide
```

</details>

### [湘西土家族苗族自治州物业管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c)

索引公布日 2026-01-29。

> 第二十一条　本规定自2026年3月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定](原文/湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8) | 7 | [1](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L11) · [6](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L41) |
| [湘西土家族苗族自治州农村村民住房建设若干规定](原文/湘西土家族苗族自治州农村村民住房建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb) | 17 | [9](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L11) · [10](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L32) |
| [湘西土家族苗族自治州文明行为促进条例](原文/湘西土家族苗族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08) | 39 | [16](湘西土家族苗族自治州文明行为促进条例.lean#L11) · [17](湘西土家族苗族自治州文明行为促进条例.lean#L32) |
| [湘西土家族苗族自治州浦市历史文化名镇保护管理条例](原文/湘西土家族苗族自治州浦市历史文化名镇保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8) | 35 | [17](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L11) · [19](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L45) |
| [湘西土家族苗族自治州爱国卫生工作若干规定](原文/湘西土家族苗族自治州爱国卫生工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812) | 13 | [5](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L11) · [11](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L27) |
| [湘西土家族苗族自治州生物多样性保护条例](原文/湘西土家族苗族自治州生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a) | 27 | [7](湘西土家族苗族自治州生物多样性保护条例.lean#L11) · [19](湘西土家族苗族自治州生物多样性保护条例.lean#L26) |
| [湘西土家族苗族自治州白云山国家级自然保护区条例](原文/湘西土家族苗族自治州白云山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235) | 23 | [14](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L11) · [15](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L27) |
| [湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例](原文/湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f) | 17 | [4](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L11) · [7](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L27) |
| [湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例](原文/湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3) | 51 | [第 6 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 51 条 · 施行日](条文补录001.lean#L42) |
| [湘西土家族苗族自治州物业管理若干规定](原文/湘西土家族苗族自治州物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c) | 21 | [21](施行日期.lean#L1) |
| [湘西世界地质公园保护条例](原文/湘西世界地质公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c) | 20 | — |
| [湘西土家族苗族自治州农村集体经济促进和管理条例](原文/湘西土家族苗族自治州农村集体经济促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069) | 36 | — |
| [湘西土家族苗族自治州平安建设条例](原文/湘西土家族苗族自治州平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2d1cd4d3e52) | 13 | — |
| [湘西土家族苗族自治州气象灾害防御条例](原文/湘西土家族苗族自治州气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef) | 35 | — |
| [湘西土家族苗族自治州花垣县矿山生态修复条例](原文/湘西土家族苗族自治州花垣县矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d8cc9f65b42) | 12 | — |
| [湘西土家族苗族自治州边城历史文化名镇保护条例](原文/湘西土家族苗族自治州边城历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9) | 31 | — |
| [湘西土家族苗族自治州野外用火管理若干规定](原文/湘西土家族苗族自治州野外用火管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449d3ef041060) | 11 | — |
