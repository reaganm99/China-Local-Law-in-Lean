# 台州市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 842 / 842 个可计条号，其中 819 条涉及具体规则，另有 23 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [台州市企业信用促进条例](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827)

索引公布日 2020-04-02，施行日 2020-07-01。

> 第二十条　各级国家机关实施财政性资金和项目支持，应当在同等条件下优先选择信用较好的企业。限制被列入严重失信名单的企业享受财政资金补助等政策扶持。

[第 20 条 · 财政性资金和项目支持 · 查看 Lean 形式化](台州市企业信用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性资金和项目支持。各级国家机关在同等条件下优先选择信用较好的企业，对列入严重失信名单的企业适用政策扶持限制 -/
def fiscalSupportCreditEffects (stateOrgan fiscalSupport equalConditions betterCredit
    seriouslyDiscredited : Bool) : Bool × Bool :=
  (stateOrgan && fiscalSupport && equalConditions && betterCredit,
    stateOrgan && fiscalSupport && seriouslyDiscredited)

theorem listedEnterpriseFacesSupportRestriction (equalConditions betterCredit : Bool) :
    (fiscalSupportCreditEffects true true equalConditions betterCredit true).2 =
      true := rfl

example : fiscalSupportCreditEffects true true true true false = (true, false) := rfl
example : fiscalSupportCreditEffects true true false true true = (false, true) := rfl
```

</details>

> 第二十一条　各级国家机关、群团组织和事业单位进行政府采购活动，应当在同等条件下优先选择信用较好的企业提供的货物、工程和服务，依法限制被列入严重失信名单的企业参加政府采购活动。

[第 21 条 · 政府采购中的信用择优和限制 · 查看 Lean 形式化](台州市企业信用促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府采购中的信用择优和限制。各级国家机关、群团组织和事业单位在政府采购中，同等条件下优先选择信用较好的企业所供标的，并依法限制严重失信名单企业参与 -/
def procurementCreditEffects (coveredPurchaser governmentProcurement equalConditions
    betterCredit seriouslyDiscredited : Bool) : Bool × Bool :=
  (coveredPurchaser && governmentProcurement && equalConditions && betterCredit,
    coveredPurchaser && governmentProcurement && seriouslyDiscredited)

theorem procurementPreferenceRequiresBoth (equalConditions betterCredit listed : Bool) :
    (procurementCreditEffects true true equalConditions betterCredit listed).1 = true ↔
      equalConditions = true ∧ betterCredit = true := by
  simp [procurementCreditEffects]

example : procurementCreditEffects true true true true false = (true, false) := rfl
example : procurementCreditEffects true true true false true = (false, true) := rfl
example : procurementCreditEffects true false true true true = (false, false) := rfl
```

</details>

### [台州市传统村落保护和利用条例](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a)

索引公布日 2018-12-14，施行日 2019-03-01。

> 第十九条　传统建筑的维护修缮，由所有权人负责，所有权人与使用权人另有约定的除外；没有所有权人的，由村民委员会负责。县（市、区）人民政府可以制定具体办法对维护修缮给予财政补助、贷款贴息、奖励。
> 传统建筑有灭失危险，所有权人、使用权人或者村民委员会不具备维护修缮能力的，县（市、区）人民政府应当及时组织维护修缮。

[第 19 条 · 传统建筑灭失危险下的组织修缮 · 查看 Lean 形式化](台州市传统村落保护和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统建筑灭失危险下的组织修缮。同时出现灭失危险和相应责任主体缺乏维护修缮能力时，县级政府须及时组织修缮 -/
def countyMustOrganizeTimelyRepair (atRiskOfLoss responsiblePartyCanRepair : Bool) : Bool :=
  atRiskOfLoss && !responsiblePartyCanRepair

theorem noLossDangerNoEmergencyRepairDuty (responsiblePartyCanRepair : Bool) :
    countyMustOrganizeTimelyRepair false responsiblePartyCanRepair = false := rfl

example : countyMustOrganizeTimelyRepair true false = true := rfl
example : countyMustOrganizeTimelyRepair true true = false := rfl
```

</details>

> 第三十三条　建立传统村落保护监督员制度。传统村落所在县（市、区）人民政府应当聘请传统村落保护专家、村民担任监督员。
> 鼓励建立传统村落保护志愿者服务队伍，引导公众参与传统村落保护和宣传工作。

[第 33 条 · 传统村落保护监督员聘任 · 查看 Lean 形式化](台州市传统村落保护和利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落保护监督员聘任。传统村落所在县级政府应当聘请保护专家和村民担任监督员 -/
def supervisorAppointmentDutyMet (appointedProtectionExpert appointedVillager : Bool) : Bool :=
  appointedProtectionExpert && appointedVillager

theorem expertAloneDoesNotMeetAppointmentDuty :
    supervisorAppointmentDutyMet true false = false := rfl

example : supervisorAppointmentDutyMet true true = true := rfl
example : supervisorAppointmentDutyMet false true = false := rfl
```

</details>

### [台州市促进乡村片区组团发展规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf)

索引公布日 2025-04-09，施行日 2025-05-01。

> 第五条　村民委员会、农村集体经济组织在乡镇党委和村党组织的领导下，依法开展片区组团发展相关工作，保障村民各项合法权益，鼓励、引导村民参与片区组团发展，调动村民的积极性、主动性、创造性。
> 涉及村民利益的片区组团发展事项，经村民会议或者授权村民代表会议讨论决定。

[第 5 条 · 涉及村民利益的片区组团发展事项的议决程序 · 查看 Lean 形式化](台州市促进乡村片区组团发展规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及村民利益的片区组团发展事项的议决程序。村民会议讨论决定即可，村民代表会议讨论决定须有授权 -/
def meetsVillageDecisionRule
    (affectsVillagerInterests villageMeetingDecided representativesAuthorized
      representativeMeetingDecided : Bool) : Bool :=
  !affectsVillagerInterests ||
    villageMeetingDecided || (representativesAuthorized && representativeMeetingDecided)

theorem unauthorizedRepresentativesInsufficient (representativeMeetingDecided : Bool) :
    meetsVillageDecisionRule true false false representativeMeetingDecided = false := by
  cases representativeMeetingDecided <;> decide

example : meetsVillageDecisionRule true false true true = true := by decide
example : meetsVillageDecisionRule true false true false = false := by decide
```

</details>

> 第十五条　市、县（市、区）人民政府及其相关部门应当以片区为单元，有效整合、统筹配置片区公共资源，持续推进交通、通信、环卫、物流等基础设施建设，合理布局教育、医疗、文化、体育、养老、托育等领域公共服务设施，构建节约集约、共建共享的片区基础设施和公共服务设施网络。

[第 15 条 · 市县政府及相关部门的片区资源配置与设施工作 · 查看 Lean 形式化](台州市促进乡村片区组团发展规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府及相关部门的片区资源配置与设施工作。片区是统筹单位，资源整合配置、基础设施建设、公共服务设施布局及网络构建均属本条任务 -/
def meetsAreaPlanningRequirements
    (byArea resourcesCoordinated infrastructureAdvanced servicesLaidOut networkBuilt : Bool) :
    Bool :=
  byArea && resourcesCoordinated && infrastructureAdvanced && servicesLaidOut && networkBuilt

theorem areaUnitRequired
    (resourcesCoordinated infrastructureAdvanced servicesLaidOut networkBuilt : Bool) :
    meetsAreaPlanningRequirements false resourcesCoordinated infrastructureAdvanced
      servicesLaidOut networkBuilt = false := rfl

example : meetsAreaPlanningRequirements true true true true true = true := by decide
example : meetsAreaPlanningRequirements true true true false true = false := by decide
```

</details>

### [台州市共富工坊建设管理规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c)

索引公布日 2023-12-04，施行日 2024-03-01。

> 第五条　鼓励和支持以下类型共富工坊的建设和发展：
> （一）依法利用农村闲置土地或者房屋，引导当地富余劳动力、低收入群体集中从事手工作业的来料加工式共富工坊；
> （二）辖区内企业设置专门车间、岗位等，定向吸纳当地富余劳动力、低收入群体就业，建立较为稳定用工关系的定向招工式共富工坊；
> （三）各类电商企业、直播平台与村级组织、农业企业、农民专业合作社、农业种植大户等合作，推动农民通过网络主播带货、开设网店等方式拓宽产品销售渠道的电商直播式共富工坊；
> （四）在拥有特色资源的村庄发展文化创意、乡村旅游、民宿经营、农事体验、民俗传播、非遗传承、乡村研学等业态的农旅融合式共富工坊；
> （五）引导企业等经营主体与村集体经济组织等合作，组织农民从事特色农渔产业种养殖，进行统一加工、包装、销售，打造农渔品牌提升产品附加值的品牌带动式共富工坊；
> （六）依托农业科研院所、高职院校或者农业龙头企业，帮助提升农业现代化水平和农民生产技能，增强农民致富创富能力的产业赋能式共富工坊；
> （七）其他符合认定条件的共富工坊。

[第 5 条 · 第一项来料加工式工坊 · 查看 Lean 形式化](台州市共富工坊建设管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项来料加工式工坊。依法利用农村闲置土地或房屋，并引导当地富余劳动力、低收入群体集中手工作业的工坊属鼓励支持类型 -/
def processingWorkshopSupported (lawfulUse idleRuralLand idleRuralHouse organizedLocalHandwork : Bool) : Bool :=
  lawfulUse && (idleRuralLand || idleRuralHouse) && organizedLocalHandwork
theorem idleHouseSufficesForResourceCondition (idleRuralLand : Bool) :
    processingWorkshopSupported true idleRuralLand true true = true := by
  cases idleRuralLand <;> rfl
example : processingWorkshopSupported true true false true = true := by decide
example : processingWorkshopSupported true true false false = false := by decide
```

</details>

> 第二十条　市、县（市、区）共富工坊主管部门和乡镇人民政府、街道办事处应当根据需要，依托现有的党群服务中心、便民服务中心、共富工坊服务中心等平台资源优势，提供项目对接、产品展销、就业培训、纠纷调解等服务。

[第 20 条 · 四类列举服务及承担主体 · 查看 Lean 形式化](台州市共富工坊建设管理规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类列举服务及承担主体。列明的主管部门与乡镇、街道根据需要依托现有平台资源提供服务，模型按具体服务是否有需求判断 -/
inductive WorkshopService where
  | projectMatching | productSales | jobTraining | disputeMediation
def workshopServiceRequired (coveredAuthority : Bool) (needed : WorkshopService → Bool)
    (service : WorkshopService) : Bool :=
  coveredAuthority && needed service
def salesOnlyNeed : WorkshopService → Bool
  | .productSales => true
  | _ => false
theorem salesNeedAloneDoesNotRequireTraining :
    workshopServiceRequired true salesOnlyNeed .productSales = true ∧
    workshopServiceRequired true salesOnlyNeed .jobTraining = false := by decide
example : workshopServiceRequired true salesOnlyNeed .productSales = true := by decide
example : workshopServiceRequired false salesOnlyNeed .productSales = false := by decide
```

</details>

### [台州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64)

索引公布日 2021-12-06，施行日 2022-05-01。

> 第十一条　鼓励相关行业协会、动物保护组织等社会团体参与文明养犬宣传、监督管理等活动。
> 任何单位和个人有权对不文明养犬行为进行劝阻和投诉举报，接受投诉举报的部门应当及时予以处理。

[第 11 条 · 第二款接受投诉举报后的处理 · 查看 Lean 形式化](台州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款接受投诉举报后的处理。就不文明养犬行为，单位或个人可劝阻、投诉举报。部门收到本款所指投诉举报即须及时处理，投诉内容是否已查实另核。 -/
inductive Complainant where
  | organization | individual

inductive Contact where
  | dissuasion | report

def availableSteps : Complainant → List Contact
  | .organization | .individual => [.dissuasion, .report]

def departmentMustHandlePromptly (step : Contact) (inScope received : Bool) : Bool :=
  match step with
  | .dissuasion => false
  | .report => inScope && received

theorem receivedUncivilDogConductReportRequiresAction (reporter : Complainant) :
    .report ∈ availableSteps reporter ∧
    departmentMustHandlePromptly .report true true = true ∧
    departmentMustHandlePromptly .dissuasion true true = false := by
  cases reporter <;> simp [availableSteps, departmentMustHandlePromptly]

example : departmentMustHandlePromptly .report true true = true := rfl
example : departmentMustHandlePromptly .report true false = false := rfl
example : departmentMustHandlePromptly .report false true = false := rfl
example : departmentMustHandlePromptly .dissuasion true true = false := rfl
```

</details>

> 第十五条　禁止在重点管理区内饲养、繁殖、经营烈性犬和大型犬，因导盲、导听、扶助等助残需要饲养大型服务犬的除外。
> 禁养犬标准和名录由市公安机关会同农业农村部门确定，并向社会公布。

[第 15 条 · 第一款重点管理区禁养及例外 · 查看 Lean 形式化](台州市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款重点管理区禁养及例外。重点管理区禁止饲养、繁殖、经营烈性犬和大型犬，因助残需要饲养大型服务犬除外 -/
inductive RegulatedDog where
  | ordinary | fierce | large | largeService

inductive DogActivity where
  | keeping | breeding | business

def article15Prohibits (inKeyArea disabilityAssistanceNeeded : Bool)
    (dog : RegulatedDog) (activity : DogActivity) : Bool :=
  inKeyArea && (match dog, activity with
  | .ordinary, _ => false
  | .largeService, .keeping => !disabilityAssistanceNeeded
  | _, _ => true)

theorem largeAssistanceDogExceptionLimitedToKeeping :
    article15Prohibits true true .largeService .keeping = false ∧
    article15Prohibits true true .largeService .breeding = true ∧
    article15Prohibits true true .largeService .business = true :=
  ⟨rfl, rfl, rfl⟩

example : article15Prohibits true false .largeService .keeping = true := rfl
example : article15Prohibits false false .fierce .breeding = false := rfl
```

</details>

### [台州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6)

索引公布日 2016-04-13。

> 第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。

[第 28 条 · 常务委员会审议材料送发 · 查看 Lean 形式化](台州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会审议材料送发。已列入常务委员会会议议程且无特殊情况时，送发应至少在开会五日前 -/
def sendingDeadlineApplies (onAgenda exceptional : Bool) : Bool :=
  onAgenda && !exceptional

def meetsAdvanceSendingRule (onAgenda exceptional : Bool) (daysBefore : Nat) : Bool :=
  !sendingDeadlineApplies onAgenda exceptional || decide (5 ≤ daysBefore)

theorem fourDaysInsufficientButFiveSuffice :
    meetsAdvanceSendingRule true false 4 = false ∧
    meetsAdvanceSendingRule true false 5 = true := by
  decide

example : meetsAdvanceSendingRule true true 4 = true := by
  rfl

example : meetsAdvanceSendingRule false false 0 = true := by
  rfl
```

</details>

> 第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经常务委员会主任会议决定，可以经过一次常务委员会会议审议后即交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 30 条 · 地方性法规案一次审议后交付表决 · 查看 Lean 形式化](台州市制定地方性法规条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案一次审议后交付表决。调整事项较单一或仅作部分修改，且各方面意见较一致，经主任会议决定，可一次审议后交付表决 -/
def mayVoteAfterOneReading
    (singleSubject partialAmendment broadAgreement directorMeetingDecides : Bool) : Bool :=
  (singleSubject || partialAmendment) && broadAgreement && directorMeetingDecides

theorem partialAmendmentEnablesOneReading :
    mayVoteAfterOneReading false true true true = true ∧
    mayVoteAfterOneReading false true true false = false := by
  decide

example : mayVoteAfterOneReading true false true true = true := by
  rfl

example : mayVoteAfterOneReading true true false true = false := by
  rfl
```

</details>

### [台州市城乡规划条例](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=54976)

2016年10月28日市人大常委会通过，2016年12月1日省人大常委会批准。

> 第二十四条　严格控制临时建设。土地使用权人在城市、镇规划区内进行临时建设的，应当持使用土地的有关证明文件、建设项目相关批准文件、建设工程设计方案等材料向城乡规划主管部门申请核发临时建设工程规划许可证。临时建设影响近期建设规划或者控制性详细规划实施以及交通、市容、安全等的，不得办理临时建设工程规划许可证。
> 临时建筑不得超过三层，建筑高度不得超过十二米，不得开挖地下空间。临时建筑应当在临时建设工程规划许可证的有效期届满前自行拆除，并清理场地。

[第 24 条 · 第二款首句 · 查看 Lean 形式化](台州市城乡规划条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def fits (floors heightCm : Nat) (excavated : Prop) : Prop :=
  floors ≤ 3 ∧ heightCm ≤ 1200 ∧ ¬ excavated

theorem excavationMatters (floors heightCm : Nat) (excavated : Prop)
    (hf : floors ≤ 3) (hh : heightCm ≤ 1200) :
    fits floors heightCm excavated ↔ ¬ excavated := by
  simp [fits, hf, hh]

example : fits 3 1200 False := by simp [fits]
example : ¬ fits 3 1200 True := by simp [fits]
example : ¬ fits 3 1201 False := by simp [fits]
example : ¬ fits 4 1100 False := by simp [fits]
```

</details>

### [台州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea)

索引公布日 2016-08-09。

> 第十九条　主要街道两侧和重点区域内尚未开发的村留用地，县级以上人民政府为了公共利益需要，可以建设临时绿地或者停车场。建设前有关部门应当与村民委员会或者村集体经济组织进行协商。

[第 19 条 · 临时建设及建设前程序 · 查看 Lean 形式化](台州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时建设及建设前程序。县级以上政府基于公共利益，可在合资格的尚未开发村留用地建设临时绿地或停车场；建设前有关部门须与村委会或村集体经济组织协商 -/
def temporaryConstruction (countyOrAbove publicInterest eligibleLand eligibleProject
    villageCommitteeConsulted collectiveConsulted : Bool) : Bool :=
  countyOrAbove && publicInterest && eligibleLand && eligibleProject &&
    (villageCommitteeConsulted || collectiveConsulted)

theorem temporaryConstructionConditions (government interest land project committee collective : Bool) :
    temporaryConstruction government interest land project committee collective = true ↔
      government = true ∧ interest = true ∧ land = true ∧ project = true ∧
        (committee = true ∨ collective = true) := by
  simp [temporaryConstruction, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : temporaryConstruction true true true true false true = true := by decide
example : temporaryConstruction true true true true false false = false := by decide
```

</details>

> 第三十六条　禁止下列影响公共环境卫生的行为：
> （一）随地吐痰、便溺；
> （二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
> （三）不即时清除饲养的宠物排放的粪便；
> （四）乱倒垃圾、污水、粪便，乱扔动物尸体；
> （五）将经营场所内的垃圾等废弃物清扫至公共场所；
> （六）法律、法规规定的其他影响环境卫生的行为。
> 违反前款第一项至第三项规定的，可以处五十元罚款；违反第四项、第五项规定的，处二百元罚款。

[第 36 条 · 第二款列明的五项罚款 · 查看 Lean 形式化](台州市城市市容和环境卫生管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列明的五项罚款。第一至第三项可处五十元罚款，第四至第五项处二百元罚款；第六项不适用本款列明的两档罚款 -/
inductive Conduct36 where
  | spittingOrRelieving | littering | petWaste | dumping | sweeping | other
  deriving DecidableEq

def statedFine (conduct : Conduct36) : Option (Nat × Bool) :=
  match conduct with
  | .spittingOrRelieving | .littering | .petWaste => some (50, true)
  | .dumping | .sweeping => some (200, false)
  | .other => none

theorem fineSchedule (conduct : Conduct36) :
    (statedFine conduct = some (50, true) ↔
      conduct = .spittingOrRelieving ∨ conduct = .littering ∨ conduct = .petWaste) ∧
    (statedFine conduct = some (200, false) ↔ conduct = .dumping ∨ conduct = .sweeping) ∧
    (statedFine conduct = none ↔ conduct = .other) := by
  cases conduct <;> decide

example : statedFine .littering = some (50, true) := by decide
example : statedFine .sweeping ≠ some (50, true) := by decide
```

</details>

### [台州市城市更新条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679)

索引公布日 2024-10-10，施行日 2024-12-01。

> 第十七条　城市更新实施主体应当在完成区域现状基础调查、更新意愿征询、存量资源整合等工作后，根据国土空间详细规划、片区策划方案等，编制城市更新项目实施方案。
> 项目实施方案主要包括更新方式、设计方案、资金统筹和运营方案、历史文化保护传承等内容。
> 城市更新中涉及土地供应的具体建设项目，无需编制项目实施方案。

[第 17 条 · 项目实施方案的编制与例外 · 查看 Lean 形式化](台州市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目实施方案的编制与例外。以涉及土地供应的具体建设项目为免编例外。对其余项目核对列举的准备工作和编制依据。 -/
def readyForImplementationPlan (landSupplyConstructionProject surveyComplete
    consultationComplete resourceIntegrationComplete followsPlanningBasis : Bool) : Bool :=
  !landSupplyConstructionProject && surveyComplete && consultationComplete &&
    resourceIntegrationComplete && followsPlanningBasis

theorem landSupplyProjectExemptsPlan
    (surveyComplete consultationComplete resourceIntegrationComplete
      followsPlanningBasis : Bool) :
    readyForImplementationPlan true surveyComplete consultationComplete
      resourceIntegrationComplete followsPlanningBasis = false := by
  simp [readyForImplementationPlan]

example : readyForImplementationPlan false true true true true = true := by decide
example : readyForImplementationPlan false true false true true = false := by decide
```

</details>

> 第三十条　符合国家相关政策的城市更新项目，按照规定享受行政事业性收费、政府性基金收费减免，依法享受税收优惠政策。
> 对利用小区内空地、绿地及拆除违法建设腾空土地等加装电梯和建设各类环境及配套设施、公共服务设施，可以不增收土地价款。

[第 30 条 · 第二款土地价款 · 查看 Lean 形式化](台州市城市更新条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款土地价款。利用小区列举土地等加装电梯或建设列举设施时，可不增收土地价款。 -/
def mayWaiveAdditionalLandPrice (usesEligibleCommunityLand installsElevator
    buildsEnvironmentOrSupportingFacilities buildsPublicServiceFacilities : Bool) : Bool :=
  usesEligibleCommunityLand &&
    (installsElevator || buildsEnvironmentOrSupportingFacilities ||
      buildsPublicServiceFacilities)

theorem elevatorOnEligibleLandMayWaiveAdditionalPrice
    (buildsEnvironmentOrSupportingFacilities buildsPublicServiceFacilities : Bool) :
    mayWaiveAdditionalLandPrice true true buildsEnvironmentOrSupportingFacilities
      buildsPublicServiceFacilities = true := by
  simp [mayWaiveAdditionalLandPrice]

example : mayWaiveAdditionalLandPrice true false false true = true := by decide
example : mayWaiveAdditionalLandPrice false true true true = false := by decide
```

</details>

### [台州市城市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6)

索引公布日 2024-12-09，施行日 2025-03-01。

> 第十一条　市发展和改革部门会同市自然资源和规划、住房和城乡建设、交通运输等有关部门和城市轨道交通建设、运营单位组织编制城市轨道交通建设规划。
> 城市轨道交通建设规划应当根据城市轨道交通线网规划和其他相关规划、城市发展需要和财力等情况编制，合理选择城市轨道交通系统制式、敷设方式，科学确定建设规模、项目时序、资金筹措方案。

[第 11 条 · 建设规划编制依据 · 查看 Lean 形式化](台州市城市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设规划编制依据。城市轨道交通建设规划应根据线网规划、其他相关规划、城市发展需要和财力等情况编制。 -/
def constructionPlanningBasis (networkPlan relatedPlans developmentNeeds
    financialCapacity : Bool) : Bool :=
  networkPlan && relatedPlans && developmentNeeds && financialCapacity

theorem constructionBasis_requiresNetworkPlan
    (relatedPlans developmentNeeds financialCapacity : Bool)
    (h : constructionPlanningBasis false relatedPlans developmentNeeds financialCapacity = true) :
    False := by
  simp [constructionPlanningBasis] at h

example : constructionPlanningBasis true true true true = true := by decide
example : constructionPlanningBasis false true true true = false := by decide
example : constructionPlanningBasis true true true false = false := by decide
```

</details>

> 第三十六条　因公共利益需要依法使用高架线路桥下空间的，不得影响城市轨道交通运营安全，并且应当为高架线路设施日常检查、检测和养护维修预留空间。
> 使用高架线路桥下空间的单位和个人，应当在桥下空间设立公示牌，公示利用面积、范围、用途、责任单位及监管部门电话，承担日常秩序管理和维护保养工作。

[第 36 条 · 使用高架线路桥下空间的公示牌 · 查看 Lean 形式化](台州市城市轨道交通条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用高架线路桥下空间的公示牌。使用单位及个人应在桥下空间设公示牌，列明利用面积、范围、用途、责任单位和监管部门电话。 -/
def underViaductNoticeComplete (posted area extent purpose responsibleUnit
    regulatorPhone : Bool) : Bool :=
  posted && area && extent && purpose && responsibleUnit && regulatorPhone

theorem underViaductNotice_requiresRegulatorPhone (phone : Bool) :
    underViaductNoticeComplete true true true true true phone = phone := by
  simp [underViaductNoticeComplete]

example : underViaductNoticeComplete true true true true true true = true := by decide
example : underViaductNoticeComplete true true true true true false = false := by decide
example : underViaductNoticeComplete false true true true true true = false := by decide
```

</details>

### [台州市小微企业普惠金融服务促进条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46)

索引公布日 2023-05-31，施行日 2023-07-01。

> 第十九条　鼓励银行业金融机构、地方金融组织提升外汇金融服务能力，为小微企业提供便利化的跨境投融资和结算服务，创新汇率避险产品、降低汇率避险成本，引导小微企业提高抵御汇率波动风险能力。

[第 19 条 · 外汇金融服务的鼓励对象 · 查看 Lean 形式化](台州市小微企业普惠金融服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外汇金融服务的鼓励对象。编码银行业金融机构和地方金融组织提供的两类便利化服务，即面向小微企业的跨境投融资和结算。 -/
inductive ForeignExchangeProvider where
  | bankInstitution | localFinancialOrganization | other

inductive ForeignExchangeService where
  | crossBorderInvestmentFinancing | crossBorderSettlement | other

def encouragedCrossBorderService (provider : ForeignExchangeProvider)
    (smallOrMicroClient convenient : Bool) (service : ForeignExchangeService) : Bool :=
  let coveredProvider := match provider with
    | .bankInstitution | .localFinancialOrganization => true
    | .other => false
  let coveredService := match service with
    | .crossBorderInvestmentFinancing | .crossBorderSettlement => true
    | .other => false
  smallOrMicroClient && convenient && coveredProvider && coveredService

theorem otherCustomersOutsideCrossBorderEncouragement
    (provider : ForeignExchangeProvider) (convenient : Bool)
    (service : ForeignExchangeService) :
    encouragedCrossBorderService provider false convenient service = false := rfl

example : encouragedCrossBorderService .localFinancialOrganization true true
    .crossBorderSettlement = true := rfl

example : encouragedCrossBorderService .other true true
    .crossBorderInvestmentFinancing = false := rfl
```

</details>

> 第三十条　支持非政府性融资担保机构规范可持续发展，鼓励非政府性融资担保机构与政府性融资担保、再担保机构合作开展小微企业政策性融资担保业务。
> 非政府性融资担保机构与政府性融资担保机构、再担保机构依法平等享有风险补偿和担保费用补贴。

[第 30 条 · 风险补偿和担保费用补贴的平等享有 · 查看 Lean 形式化](台州市小微企业普惠金融服务促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风险补偿和担保费用补贴的平等享有。对非政府性融资担保机构、政府性融资担保机构与再担保机构，分别按依法具备的资格判断风险补偿与担保费补贴。 -/
inductive GuaranteeProvider where
  | nonGovernmentGuarantee | governmentGuarantee | reGuarantee | other

def guaranteeSupport (provider : GuaranteeProvider)
    (lawfulRiskCompensation lawfulFeeSubsidy : Bool) : Bool × Bool :=
  match provider with
  | .nonGovernmentGuarantee | .governmentGuarantee | .reGuarantee =>
    (lawfulRiskCompensation, lawfulFeeSubsidy)
  | .other => (false, false)

theorem equalTreatmentUnderSameEligibility (riskCompensation feeSubsidy : Bool) :
    guaranteeSupport .nonGovernmentGuarantee riskCompensation feeSubsidy =
      guaranteeSupport .governmentGuarantee riskCompensation feeSubsidy := rfl

example : guaranteeSupport .reGuarantee true true = (true, true) := rfl
example : guaranteeSupport .nonGovernmentGuarantee true false = (true, false) := rfl
```

</details>

### [台州市居住出租房屋安全管理规定](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2)

索引公布日 2019-04-09，施行日 2019-07-01。

> 第十四条　下列房屋不得用于居住出租：
> （一）经鉴定为危险房屋的；
> （二）原规划为非居住用途的地下室或者半地下室；
> （三）通天式自建房六层以上的房间；
> （四）同一建筑物内设置生产、储存、经营易燃易爆危险品场所的；
> （五）不符合建筑、消防安全要求和法律、法规规定不得出租的其他房屋。

[第 14 条 · 第十四条五项居住出租禁用情形 · 查看 Lean 形式化](台州市居住出租房屋安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条五项居住出租禁用情形。经鉴定的危险房屋、原规划非居住用途的地下室或半地下室、通天式自建房六层及以上房间、同建筑物设置易燃易爆危险品生产储存经营场所的房屋，以及依建筑消防安全和法律法规要求不得出租的其他房屋，任一情形命中即禁止用于居住出租。 -/
structure RentalProhibitionFacts where
  assessedDangerous : Bool
  nonResidentialBasementOrSemiBasement : Bool
  tongtianSelfBuilt : Bool
  floor : Nat
  hazardousPremisesInSameBuilding : Bool
  otherwiseProhibited : Bool

def residenceRentalProhibited (facts : RentalProhibitionFacts) : Bool :=
  facts.assessedDangerous || facts.nonResidentialBasementOrSemiBasement ||
    (facts.tongtianSelfBuilt && decide (6 ≤ facts.floor)) ||
    facts.hazardousPremisesInSameBuilding || facts.otherwiseProhibited

theorem sixthFloorAndAboveProhibited (facts : RentalProhibitionFacts)
    (house : facts.tongtianSelfBuilt = true) (floor : 6 ≤ facts.floor) :
    residenceRentalProhibited facts = true := by
  simp [residenceRentalProhibited, house, floor]

example : residenceRentalProhibited ⟨false, false, true, 6, false, false⟩ = true := by decide
example : residenceRentalProhibited ⟨false, false, true, 5, false, false⟩ = false := by decide
example : residenceRentalProhibited ⟨false, false, false, 8, true, false⟩ = true := by decide
```

</details>

> 第二十七条　本规定所称的通天式自建房是指农（居）民自建的，楼梯位于房屋内，楼梯间无自然采光通风或者无法直通室外的住宅。
> 本规定所称的群租房是指商品房同一套间内、其他居住出租房屋单幢建筑内同时设置十个以上出租床位或者实际居住人数超过十人的居住出租房屋。

[第 27 条 · 第二十七条两类房屋定义 · 查看 Lean 形式化](台州市居住出租房屋安全管理规定.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条两类房屋定义。通天式自建房须为农（居）民自建的住宅，楼梯位于屋内，且楼梯间无自然采光通风或不能直通室外。群租房在商品房同一套间内或其他居住出租房屋单幢建筑内计数，同时设置至少十个出租床位或实际居住人数超过十人即符合数量条件。 -/
def isTongtianSelfBuiltResidence
    (residentBuiltResidence stairsInside lacksNaturalLightAndVentilation
      noDirectOutdoorAccess : Bool) : Bool :=
  residentBuiltResidence && stairsInside &&
    (lacksNaturalLightAndVentilation || noDirectOutdoorAccess)

inductive RentalCountingUnit where
  | sameCommercialApartment
  | singleOtherResidentialRentalBuilding
  | outsideSpecifiedUnit

def groupRentalThreshold (unit : RentalCountingUnit) (beds occupants : Nat) : Bool :=
  match unit with
  | .sameCommercialApartment | .singleOtherResidentialRentalBuilding =>
    decide (10 ≤ beds) || decide (10 < occupants)
  | .outsideSpecifiedUnit => false

theorem tenOccupantsRequiresTenBeds (beds : Nat) :
    groupRentalThreshold .sameCommercialApartment beds 10 = true ↔ 10 ≤ beds := by
  simp [groupRentalThreshold]

example : groupRentalThreshold .singleOtherResidentialRentalBuilding 9 11 = true := by decide
example : groupRentalThreshold .sameCommercialApartment 9 10 = false := by decide
example : groupRentalThreshold .sameCommercialApartment 10 10 = true := by decide
example : isTongtianSelfBuiltResidence true true false true = true := by decide
example : isTongtianSelfBuiltResidence true false true true = false := by decide
```

</details>

### [台州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918)

索引公布日 2022-03-30，施行日 2022-05-01。

> 第六条　民政部门是本行政区域内居家养老服务工作的主管部门，负责居家养老服务统筹推进、业务指导、监督管理工作。
> 卫生健康、医疗保障部门负责本行政区域内居家老年人健康卫生与医疗保障工作，推动医养康养结合。
> 发展和改革、教育、公安、司法行政、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、农业农村、文化和广电旅游体育、应急管理、国有资产管理、市场监督管理、城市管理、公共数据、消防救援等部门和机构，按照各自职责共同做好居家养老服务相关工作。
> 工会、共青团、妇联、残联、工商联等人民团体按照各自职责协助做好居家养老服务相关工作。

[第 6 条 · 第一款民政部门职责 · 查看 Lean 形式化](台州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款民政部门职责。民政部门主管本行政区域居家养老服务，承担统筹推进、业务指导和监督管理三项职责 -/
inductive CivilAffairsDuty where
  | coordination | professionalGuidance | supervision

def assignedHomeCareDuty (isLocalCivilAffairsDepartment : Bool)
    (_duty : CivilAffairsDuty) : Bool :=
  isLocalCivilAffairsDepartment

theorem civil_affairs_has_all_three_duties {isLocalCivilAffairsDepartment : Bool}
    (isCompetent : isLocalCivilAffairsDepartment = true) (duty : CivilAffairsDuty) :
    assignedHomeCareDuty isLocalCivilAffairsDepartment duty = true :=
  isCompetent

example : assignedHomeCareDuty true .coordination = true := by decide
example : assignedHomeCareDuty false .supervision = false := by decide
```

</details>

> 第三十五条　乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心、居家养老服务机构使用水、电、燃气等按照居民生活类价格收取费用。

[第 35 条 · 三类居家养老服务设施的水、电、燃气收费 · 查看 Lean 形式化](台州市居家养老服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类居家养老服务设施的水、电、燃气收费。乡镇街道中心、村社区照料中心和居家养老服务机构使用所列公用事业服务时按居民生活类价格收费 -/
inductive HomeCareFacility where
  | townshipOrSubdistrictCenter | villageOrCommunityCenter | homeCareInstitution

inductive ListedUtility where
  | water | electricity | gas

def appliesResidentialRate (_facility : HomeCareFacility) (_utility : ListedUtility)
    (usesUtility : Bool) : Bool :=
  usesUtility

theorem listed_facilities_receive_residential_pricing
    (facility : HomeCareFacility) (utility : ListedUtility) {usesUtility : Bool}
    (actuallyUses : usesUtility = true) :
    appliesResidentialRate facility utility usesUtility = true :=
  actuallyUses

example : appliesResidentialRate .townshipOrSubdistrictCenter .water true = true := by decide
example : appliesResidentialRate .homeCareInstitution .gas false = false := by decide
```

</details>

### [台州市提高技术工人待遇扩大中等收入群体 若干规定](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213)

索引公布日 2024-04-03，施行日 2024-07-01。

> 第十二条　鼓励企业在福利待遇、学习进修、岗位聘任、职务职级晋升、评优评奖、科研项目申报等方面，保障技术工人和其他职类人员享受同等待遇。

[第 12 条 · 同等待遇 · 查看 Lean 形式化](台州市提高技术工人待遇扩大中等收入群体 若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等待遇。分别刻画福利待遇和进修等列明事项的企业同等待遇措施 -/
inductive TreatmentArea where
  | welfare | continuingStudy | postAppointment | promotion | commendation | researchApplications
  deriving DecidableEq

def encouragedMeasure (isEnterprise : Bool) (_area : TreatmentArea)
    (ensuresEqualTreatment : Bool) : Bool :=
  isEnterprise && ensuresEqualTreatment

theorem encouragedEqualTreatment :
    (∀ area, encouragedMeasure true area true = true) ∧
    (∀ area, encouragedMeasure true area false = false) := by
  exact ⟨fun _ => rfl, fun _ => rfl⟩

example : encouragedMeasure true .researchApplications true = true := by decide
example : encouragedMeasure false .welfare true = false := by decide
example : encouragedMeasure true .promotion false = false := by decide
```

</details>

> 第十三条　技工院校高级工班、技师学院技师班毕业生，取得相应职业技能等级证书的，按照规定分别享受大专、本科学历同等待遇，在公务员录用、企事业单位公开招聘、确定工资起点标准、职业资格考试、职称评定、职位晋升等方面与同等学历人员相同对待。
> 取得相应职业高级工、技师、高级技师、特级技师、首席技师职业资格的人员，可以按照有关规定分别申报助理级、中级、高级职称评审。

[第 13 条 · 第一款 · 查看 Lean 形式化](台州市提高技术工人待遇扩大中等收入群体 若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。高级工班和技师班毕业生取得相应证书后，分别按照规定享受大专和本科学历同等待遇 -/
inductive GraduateClass where
  | advancedWorker | technician

inductive EquivalentEducation where
  | juniorCollege | bachelors
  deriving DecidableEq

def equivalentTreatment (course : GraduateClass) (hasCorrespondingCertificate : Bool) :
    Option EquivalentEducation :=
  if hasCorrespondingCertificate then
    match course with
    | .advancedWorker => some .juniorCollege
    | .technician => some .bachelors
  else none

theorem certifiedGraduateEquivalence :
    equivalentTreatment .advancedWorker true = some .juniorCollege ∧
    equivalentTreatment .technician true = some .bachelors := by decide

example : equivalentTreatment .advancedWorker true = some .juniorCollege := by decide
example : equivalentTreatment .technician false = none := by decide
```

</details>

### [台州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005)

索引公布日 2020-08-20，施行日 2020-10-01。

> 第十六条　行政执法人员在执法过程中应当出示证件，语言文明，方式得当，做到依法、公正、规范、文明。

[第 16 条 · 执法过程中出示证件、用语及方式要求 · 查看 Lean 形式化](台州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法过程中出示证件、用语及方式要求。行政执法人员在执法过程中应出示证件、语言文明且方式得当 -/
def conductMeetsListedRequirements (inEnforcement showsCredentials civilLanguage appropriateMeans : Bool) : Prop :=
  inEnforcement = true →
    showsCredentials = true ∧ civilLanguage = true ∧ appropriateMeans = true

theorem missing_credentials_defeat_compliance (civilLanguage appropriateMeans : Bool) :
    ¬ conductMeetsListedRequirements true false civilLanguage appropriateMeans := by
  simp [conductMeetsListedRequirements]

example : conductMeetsListedRequirements true true true true := by simp [conductMeetsListedRequirements]
example : ¬ conductMeetsListedRequirements true true false true := by simp [conductMeetsListedRequirements]
example : ¬ conductMeetsListedRequirements true false true true := by simp [conductMeetsListedRequirements]
```

</details>

> 第三十四条　因违反本条例规定，应当受到罚款处罚的，违法行为人可以向行政主管部门申请参加社会服务，经相关部门同意并完成相应社会服务的，可以依法从轻、减轻或者不予罚款处罚。
> 社会服务的具体办法，由市人民政府制定。

[第 34 条 · 第一款社会服务后可以依法从轻、减轻或不予罚款的条件 · 查看 Lean 形式化](台州市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款社会服务后可以依法从轻、减轻或不予罚款的条件。对违反本条例应受罚款的行为，经申请、部门同意且完成相应社会服务，进入依法从轻、减轻或不予罚款的裁量范围 -/
def qualifiesForFineDiscretion (violatesAndFinable applied approved completed : Bool) : Prop :=
  violatesAndFinable = true ∧ applied = true ∧ approved = true ∧ completed = true

theorem approval_without_completion_is_insufficient :
    ¬ qualifiesForFineDiscretion true true true false := by
  simp [qualifiesForFineDiscretion]

example : qualifiesForFineDiscretion true true true true := by simp [qualifiesForFineDiscretion]
example : ¬ qualifiesForFineDiscretion true true false true := by simp [qualifiesForFineDiscretion]
example : ¬ qualifiesForFineDiscretion false true true true := by simp [qualifiesForFineDiscretion]
```

</details>

### [台州市母婴设施建设管理规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9)

索引公布日 2025-12-11，施行日 2026-01-01。

> 第六条　下列公共场所建筑面积或者人流量达到省有关规定标准的，公共场所管理单位应当建设母婴室：
> （一）机场、火车站、客运码头、汽车客运站、高速公路服务区、城市轨道交通枢纽站等交通运输场所；
> （二）图书馆、博物馆、文化馆、美术馆、展览馆、影剧院、体育场馆等文化体育场所；
> （三）政务服务中心、乡镇（街道）便民服务中心、社区服务（邻里）中心等提供公共服务的办事场所；
> （四）游乐场所、旅游景区、公园等旅游休闲场所；
> （五）商场、商业综合体等购物消费场所；
> （六）其他应当建设母婴室的公共场所。
> 助产医疗机构、设有儿科或者儿童保健门诊的医疗卫生机构应当建设母婴室。
> 既有的公共场所，按照规定应当建设母婴室而未建设的，公共场所管理单位应当进行补建，确实无法设置固定母婴室的，可以设置移动母婴室。
> 鼓励本条第一款、第二款规定之外的公共场所建设母婴室。
> 第三卫生间应当配置多功能台等婴幼儿护理设施，鼓励未设置第三卫生间的环卫公共厕所配置母婴设施。

[第 6 条 · 第六条第一款、第三款 · 查看 Lean 形式化](台州市母婴设施建设管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第一款、第三款。列举范围内的公共场所达到省定面积或人流量标准即须建设，既有场所应建未建而确实无法设置固定母婴室时可设置移动母婴室 -/
def mustBuildListedNursingRoom (listed areaMeetsStandard trafficMeetsStandard : Bool) : Bool :=
  listed && (areaMeetsStandard || trafficMeetsStandard)

def mayUseMobileNursingRoom (mustBuild existing alreadyBuilt cannotInstallFixed : Bool) : Bool :=
  mustBuild && existing && !alreadyBuilt && cannotInstallFixed

theorem trafficThresholdAllowsMobileFallback (areaMeetsStandard : Bool) :
    mayUseMobileNursingRoom (mustBuildListedNursingRoom true areaMeetsStandard true)
      true false true = true := by
  cases areaMeetsStandard <;> decide

example : mayUseMobileNursingRoom (mustBuildListedNursingRoom true true false)
    true false true = true := by decide
example : mayUseMobileNursingRoom (mustBuildListedNursingRoom true false true)
    true false false = false := by decide
```

</details>

> 第七条　新建本规定第六条第一款、第二款规定的公共场所，自然资源和规划部门应当在规划条件和相关文件中明确母婴室的建设要求，审查建设工程设计方案时，应当征求卫生健康等相关部门意见。

[第 7 条 · 新建项目的规划条件及方案审查 · 查看 Lean 形式化](台州市母婴设施建设管理规定.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建项目的规划条件及方案审查。新建第六条第一、二款规定场所的，规划条件及相关文件须写明母婴室建设要求，审查设计方案时还须征求卫生健康等相关部门意见 -/
def nursingRoomPlanningDuties (newConstruction coveredByArticleSix reviewingDesign : Bool) :
    Bool × Bool :=
  let mustSpecifyRequirements := newConstruction && coveredByArticleSix
  (mustSpecifyRequirements, mustSpecifyRequirements && reviewingDesign)

theorem coveredNewSiteReviewRequiresBothSteps (newConstruction coveredByArticleSix : Bool)
    (applies : (newConstruction && coveredByArticleSix) = true) :
    nursingRoomPlanningDuties newConstruction coveredByArticleSix true = (true, true) := by
  simp [nursingRoomPlanningDuties, applies]

example : nursingRoomPlanningDuties true true false = (true, false) := by decide
example : nursingRoomPlanningDuties false true true = (false, false) := by decide
```

</details>

> 第十八条　本规定自2026年1月1日起施行。

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [台州市浙东唐诗之路文化资源保护和利用条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751)

索引公布日 2023-04-17，施行日 2023-05-01。

> 第四条　市、相关县（市、区）人民政府对本行政区域内的浙东唐诗之路文化资源保护利用负责，统筹制定保护利用政策，协调解决保护利用重大问题，保障保护利用所需经费，将浙东唐诗之路文化资源保护利用工作纳入国民经济和社会发展规划纲要。
> 乡镇人民政府、街道办事处做好辖区内浙东唐诗之路文化资源保护利用相关工作，村（居）民委员会予以协助。

[第 4 条 · 第一款市和相关县级人民政府的责任事项 · 查看 Lean 形式化](台州市浙东唐诗之路文化资源保护和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市和相关县级人民政府的责任事项。将统筹政策、协调重大问题、保障经费及纳入规划纲要作为四项并列责任 -/
def fulfillsProtectionCoordinationDuties
    (policies majorIssues funding developmentOutline : Bool) : Bool :=
  policies && majorIssues && funding && developmentOutline

theorem development_outline_required (policies majorIssues funding : Bool) :
    fulfillsProtectionCoordinationDuties policies majorIssues funding false = false := by
  simp [fulfillsProtectionCoordinationDuties]

example : fulfillsProtectionCoordinationDuties true true true true = true := rfl
example : fulfillsProtectionCoordinationDuties true true true false = false := rfl
example : fulfillsProtectionCoordinationDuties true false true true = false := rfl
```

</details>

> 第十五条　浙东唐诗之路文化资源名录需要调整的，按照本条例第十四条规定程序执行。

[第 15 条 · 资源名录调整对第十四条程序的引用 · 查看 Lean 形式化](台州市浙东唐诗之路文化资源保护和利用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源名录调整对第十四条程序的引用。需要调整时必须依第十四条程序执行，以独立参数表示是否履行该程序 -/
def satisfiesAdjustmentProcedure
    (adjustmentNeeded articleFourteenProcedureFollowed : Bool) : Bool :=
  !adjustmentNeeded || articleFourteenProcedureFollowed

theorem no_procedure_only_without_adjustment (adjustmentNeeded : Bool) :
    satisfiesAdjustmentProcedure adjustmentNeeded false = !adjustmentNeeded := by
  simp [satisfiesAdjustmentProcedure]

example : satisfiesAdjustmentProcedure true true = true := rfl
example : satisfiesAdjustmentProcedure true false = false := rfl
example : satisfiesAdjustmentProcedure false false = true := rfl
```

</details>

### [台州市海洋塑料废弃物治理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928)

索引公布日 2025-08-18，施行日 2025-10-01。

> 第二条　本市行政区域以及管理海域内海洋塑料废弃物治理及其监督管理活动，适用本规定。
> 本规定所称海洋塑料废弃物，是指在海域和岸滩、入海河口、海塘内侧、水闸内侧、港口码头等沿海陆域被废弃的塑料制品及塑料材料。

[第 2 条 · 地域适用与废弃物定义 · 查看 Lean 形式化](台州市海洋塑料废弃物治理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用与废弃物定义。将本市行政区域及管理海域的地域联系与废弃地点、塑料属性和废弃事实相结合 -/
def coveredMarinePlastic (inCity managedWaters qualifyingDisposalSite discarded plasticProduct plasticMaterial : Bool) : Bool :=
  (inCity || managedWaters) && qualifyingDisposalSite && discarded && (plasticProduct || plasticMaterial)

theorem eitherTerritorialLinkCanQualify :
    coveredMarinePlastic true false true true false true = true ∧
    coveredMarinePlastic false true true true false true = true := by decide

example : coveredMarinePlastic false false true true true false = false := rfl
example : coveredMarinePlastic true false true false true false = false := rfl
```

</details>

> 第二十六条　金属、玻璃、橡胶等可以再生利用的海洋废弃物治理，参照本规定有关规定执行。

[第 26 条 · 海洋废弃物治理参照适用 · 查看 Lean 形式化](台州市海洋塑料废弃物治理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋废弃物治理参照适用。同时考察海洋废弃物属性和可再生利用性，材料类别仅为示例 -/
inductive WasteMaterial where
  | metal | glass | rubber | other

def governsByReference (_material : WasteMaterial) (marineWaste recyclable : Bool) : Bool :=
  marineWaste && recyclable

theorem listedMaterialStillNeedsRecyclability :
    governsByReference .metal true false = false ∧
    governsByReference .glass true false = false ∧
    governsByReference .rubber true false = false := by decide

example : governsByReference .other true true = true := rfl
example : governsByReference .metal false true = false := rfl
```

</details>

### [台州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c)

索引公布日 2026-04-10，施行日 2026-04-10。

> 第十八条　业主投票权数，可以按照下列方法认定：
> （一）业主人数，按照专有部分的数量计算，一个专有部分按一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一业主拥有一个以上专有部分的，按一人计算；业主总人数按照前述的统计总和计算。
> （二）专有部分面积按照不动产登记簿记载的面积计算；尚未进行登记的，暂按测绘机构的实测面积计算；尚未进行实测的，暂按房屋买卖合同记载的面积计算；建筑物总面积按照前述的统计总和计算。

[第 18 条 · 第二项专有部分面积的认定顺序 · 查看 Lean 形式化](台州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项专有部分面积的认定顺序。依次优先采用登记簿记载面积、实测面积及房屋买卖合同记载面积 -/
def areaForVote (registered surveyed contract : Option Nat) : Option Nat :=
  registered.orElse (fun _ => surveyed.orElse (fun _ => contract))

theorem surveyTakesPrecedenceOverContract (measured : Nat) (contract : Option Nat) :
    areaForVote none (some measured) contract = some measured := by rfl

example : areaForVote (some 90) (some 89) (some 88) = some 90 := by decide
example : areaForVote none none (some 88) = some 88 := by decide
example : areaForVote none none none = none := by decide
```

</details>

> 第四十五条　经业主大会决定，物业管理区域内依法划定的公共停车泊位可以向业主和非业主使用人之外的单位和个人开放，并收取临时停车费。临时停车费扣除合理成本后，主要用于补充专项维修资金，也可以按照业主大会的决定使用。

[第 45 条 · 向业主和非业主使用人之外开放公共停车泊位 · 查看 Lean 形式化](台州市物业管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向业主和非业主使用人之外开放公共停车泊位。对外有偿临时开放限于管理区域内依法划定的公共停车泊位，并须经业主大会决定 -/
def externalPaidParkingPermitted
    (lawfulPublicSpaceInArea ownersAssemblyDecision : Bool) : Bool :=
  lawfulPublicSpaceInArea && ownersAssemblyDecision

theorem noExternalParkingWithoutOwnersDecision (lawfulPublicSpaceInArea : Bool) :
    externalPaidParkingPermitted lawfulPublicSpaceInArea false = false := by
  cases lawfulPublicSpaceInArea <;> decide

example : externalPaidParkingPermitted true true = true := by decide
example : externalPaidParkingPermitted false true = false := by decide
```

</details>

### [台州市电梯安全管理规定](https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2)

索引公布日 2017-12-15，施行日 2018-03-01。

> 第二条　本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、故障应急处置、安全评估和电梯安全的监督管理，适用本规定。
> 电梯的范围按照国务院批准的特种设备目录确定。
> 仅供单一家庭自用的电梯可以参照本规定自行管理。改作公共使用的，适用本规定。

[第 2 条 · 全条，所列活动在本市行政区域内的适用方式 · 查看 Lean 形式化](台州市电梯安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，所列活动在本市行政区域内的适用方式。国务院批准的特种设备目录内的电梯通常适用本规定，仅供单一家庭自用的电梯可以参照自行管理，改作公共使用的适用本规定 -/
inductive ElevatorUse where
  | singleFamilyPrivate
  | convertedToPublic
  | otherRegulatedUse

inductive RuleApplication where
  | outsideScope
  | optionalReference
  | applies
  deriving DecidableEq

def elevatorRuleApplication (inCity inApprovedCatalogue : Bool)
    (use : ElevatorUse) : RuleApplication :=
  if inCity && inApprovedCatalogue then
    match use with
    | .singleFamilyPrivate => .optionalReference
    | .convertedToPublic | .otherRegulatedUse => .applies
  else .outsideScope

theorem conversionToPublicUseMakesRulesApplicable (inCity inApprovedCatalogue : Bool)
    (privateReference :
      elevatorRuleApplication inCity inApprovedCatalogue .singleFamilyPrivate =
        .optionalReference) :
    elevatorRuleApplication inCity inApprovedCatalogue .convertedToPublic = .applies := by
  cases inCity <;> cases inApprovedCatalogue <;>
    simp [elevatorRuleApplication] at *

example : elevatorRuleApplication true true .singleFamilyPrivate = .optionalReference := rfl
example : elevatorRuleApplication true true .convertedToPublic = .applies := rfl
example : elevatorRuleApplication true false .convertedToPublic ≠ .applies := by decide
```

</details>

> 第十七条　电梯日常管理、维护保养、一般修理、检验、检测、限速器校验、保险等费用的承担方式应当在物业服务合同中约定。
> 电梯重大修理、改造、更新费用，有物业专项维修资金的由物业专项维修资金支出，法律、法规以及国家和省有关规定中明确由有关单位和个人承担的除外。
> 电梯重大修理、改造项目内容按照国家、省有关标准确定。

[第 17 条 · 第二款，电梯重大修理、改造或更新的费用 · 查看 Lean 形式化](台州市电梯安全管理规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，电梯重大修理、改造或更新的费用。有物业专项维修资金时由该资金支出，但规范明确由有关单位或者个人承担的除外 -/
def majorExpenseChargedToSpecialFund (hasFund otherPayerRequired : Bool) : Bool :=
  hasFund && !otherPayerRequired

theorem majorExpenseUsesFundIffNoAssignedPayer (otherPayerRequired : Bool) :
    majorExpenseChargedToSpecialFund true otherPayerRequired = true ↔
      otherPayerRequired = false := by
  cases otherPayerRequired <;> decide

example : majorExpenseChargedToSpecialFund true false = true := rfl
example : majorExpenseChargedToSpecialFund true true = false := rfl
example : majorExpenseChargedToSpecialFund false false = false := rfl
```

</details>

> 第二十二条　轨道交通站点、人行天桥和人行地下通道等公共场所自动扶梯、自动人行道的维护保养，管理责任人优先选择制造单位或者其委托的依照特种设备安全法取得相应许可的单位进行。

[第 22 条 · 公共场所自动扶梯和自动人行道维护保养单位优先选任 · 查看 Lean 形式化](台州市电梯安全管理规定.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所自动扶梯和自动人行道维护保养单位优先选任。管理责任人应优先选择制造单位，或制造单位委托且依法取得相应许可的单位。 -/
def preferredMaintenanceProvider
    (qualifyingPublicEquipment manufacturer delegatedByManufacturer appropriatelyLicensed : Bool) : Bool :=
  qualifyingPublicEquipment && (manufacturer || (delegatedByManufacturer && appropriatelyLicensed))

theorem delegatedCandidateNeedsLicense (delegatedByManufacturer appropriatelyLicensed : Bool) :
    preferredMaintenanceProvider true false delegatedByManufacturer appropriatelyLicensed = true ↔
      delegatedByManufacturer = true ∧ appropriatelyLicensed = true := by
  simp [preferredMaintenanceProvider, Bool.and_eq_true]

example : preferredMaintenanceProvider true true false false = true := by decide
example : preferredMaintenanceProvider true false true true = true := by decide
example : preferredMaintenanceProvider true false true false = false := by decide
```

</details>

### [台州市职业教育校企合作促进条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef)

索引公布日 2023-10-13，施行日 2024-01-01。

> 第九条　职业院校和企业可以根据就业市场需求和产业发展方向，在人才培养、技术创新、就业创业、社会服务、文化传承等方面，开展以下合作：
> （一）合作举办混合所有制的职业教育机构，共同组建产教联盟、产业学院等产教融合平台；
> （二）联合开展教育教学改革，加强学科建设，合作设置专业，动态调整课程体系，共同研制教学标准；
> （三）共建技术攻关与创新平台，联合开展科技攻关、技术服务、产品研发、成果转化；
> （四）合作开展学徒制、订单式人才培养，联合招收学员，实行校企双主体育人；
> （五）共建学生实习实训基地，联合开展实习实训、岗位体验、就业实践；
> （六）联合实施技能人才继续教育和培训；
> （七）共建教师实践流动站、“双师型”教师培养培训基地等，联合开展职业教育教师培养培训和教学创新团队建设，建立完善产业教授制度、工匠之师制度；
> （八）组织开展职业技能竞赛、优秀企业文化传承和社会服务等活动；
> （九）设立或者捐赠职业教育奖励基金、职业教育奖学金和助学金等；
> （十）联合推进职业教育国际合作，培养国际化技术技能人才；
> （十一）依法开展的其他合作。

[第 9 条 · 职业院校和企业开展校企合作 · 查看 Lean 形式化](台州市职业教育校企合作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业院校和企业开展校企合作。模型区分条文列举的合作方式与依法开展的其他合作，并检验就业市场需求与产业发展方向 -/
inductive SchoolEnterpriseActivity where
  | listed
  | other

def permittedSchoolEnterpriseCooperation (activity : SchoolEnterpriseActivity)
    (marketDemand industryDirection lawful : Prop) : Prop :=
  marketDemand ∧ industryDirection ∧
    match activity with
    | .listed => True
    | .other => lawful

theorem unlistedCooperationRequiresLegalBasis (marketDemand industryDirection lawful : Prop)
    (h : permittedSchoolEnterpriseCooperation .other marketDemand industryDirection lawful) :
    lawful := h.2.2

example : permittedSchoolEnterpriseCooperation .other True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ permittedSchoolEnterpriseCooperation .other True True False :=
  fun h => h.2.2
```

</details>

> 第十七条　职业院校开展校企合作所得收入，可以用于改善办学条件和激励教师等参与校企合作。所得收入应当统一纳入学校财务核算和管理，符合有关规定的，可以将收入的一定比例核定为绩效工资增量，用于激励教职工。
> 职业院校的教职工在校企合作中合法取得的企业兼职报酬和科技成果转化奖励收入不纳入绩效工资总量。

[第 17 条 · 职业院校校企合作收入中的绩效工资核定与教职工收入排除 · 查看 Lean 形式化](台州市职业教育校企合作促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业院校校企合作收入中的绩效工资核定与教职工收入排除。模型分别识别纳入学校财务核算管理且符合规定的合作收入，以及教职工合法取得的两类排除收入 -/
def maySetSchoolPerformanceIncrement (accounted eligible : Prop) : Prop :=
  accounted ∧ eligible

inductive CooperationStaffIncome where
  | enterprisePartTime
  | commercializationAward
  | other

def excludedFromPerformanceTotal (income : CooperationStaffIncome) (lawful : Prop) : Prop :=
  lawful ∧
    match income with
    | .enterprisePartTime | .commercializationAward => True
    | .other => False

theorem schoolIncrementAndStaffExclusions (accounted eligible lawful : Prop)
    (increment : maySetSchoolPerformanceIncrement accounted eligible) (hLawful : lawful) :
    accounted ∧ excludedFromPerformanceTotal .enterprisePartTime lawful ∧
      excludedFromPerformanceTotal .commercializationAward lawful :=
  ⟨increment.1, ⟨hLawful, trivial⟩, ⟨hLawful, trivial⟩⟩

example : excludedFromPerformanceTotal .commercializationAward True :=
  ⟨trivial, trivial⟩

example : ¬ excludedFromPerformanceTotal .enterprisePartTime False :=
  fun h => h.1

example : ¬ maySetSchoolPerformanceIncrement True False :=
  fun h => h.2
```

</details>

### [台州市长潭水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3)

索引公布日 2024-06-24，施行日 2024-06-24。

> 第十一条　饮用水水源一级保护区的水质不低于国家规定的地表水环境质量标准的Ⅱ类水质标准；二级保护区的水质不低于国家规定的地表水环境质量标准的Ⅲ类水质标准。

[第 11 条 · 一级和二级保护区的最低水质类别 · 查看 Lean 形式化](台州市长潭水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级和二级保护区的最低水质类别。以较小类号表示较高水质，一级保护区最低为Ⅱ类，二级最低为Ⅲ类 -/
inductive WaterQuality where
  | classI | classII | classIII | classIV | classV

def waterQualityRank : WaterQuality → Nat
  | .classI => 1
  | .classII => 2
  | .classIII => 3
  | .classIV => 4
  | .classV => 5

def meetsMinimum (primary : Bool) (quality : WaterQuality) : Bool :=
  decide (waterQualityRank quality ≤ if primary then 2 else 3)

theorem primaryImpliesSecondary (quality : WaterQuality) :
    meetsMinimum true quality = true → meetsMinimum false quality = true := by
  cases quality <;> decide

example : meetsMinimum true .classIII = false := by decide
example : meetsMinimum false .classIII = true := by decide
```

</details>

> 第十六条　饮用水水源二级保护区内县道以上公路跨越或者与水体并行的路、桥两侧应当建设防撞栏、桥面径流收集系统等应急防护工程设施，乡道和景观步行道应当做好与饮用水水体的隔离防护。

[第 16 条 · 饮用水水源二级保护区道路防护职责 · 查看 Lean 形式化](台州市长潭水库饮用水水源保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源二级保护区道路防护职责。二级保护区内跨越水体或与水体并行的县道以上公路路桥两侧应建设应急防护工程设施，乡道和景观步行道应做好饮用水水体隔离防护。 -/
def roadFacilityDuty (inSecondaryZone countyRoadOrAbove crossesWater parallelsWater : Bool) : Bool :=
  inSecondaryZone && countyRoadOrAbove && (crossesWater || parallelsWater)

def waterIsolationDuty (inSecondaryZone townshipRoad scenicFootpath : Bool) : Bool :=
  inSecondaryZone && (townshipRoad || scenicFootpath)

theorem crossingOrParallelTriggersFacilityDuty (crossesWater parallelsWater : Bool) :
    roadFacilityDuty true true crossesWater parallelsWater = true ↔
      crossesWater = true ∨ parallelsWater = true := by
  simp [roadFacilityDuty, Bool.or_eq_true]

theorem scenicFootpathTriggersIsolationDuty (townshipRoad : Bool) :
    waterIsolationDuty true townshipRoad true = true := by
  simp [waterIsolationDuty]

example : roadFacilityDuty true true false true = true := by decide
example : roadFacilityDuty true true false false = false := by decide
example : waterIsolationDuty true true false = true := by decide
example : waterIsolationDuty false false true = false := by decide
```

</details>

> 第十八条　台州市人民政府和黄岩区人民政府应当加强政策扶持，鼓励和支持饮用水水源保护区内居民通过转移就业、外出务工、外迁安家等形式，减少人为活动对饮用水水源环境的影响。
> 台州市人民政府和黄岩区人民政府应当对饮用水水源一级保护区内的居民实行外迁，鼓励对二级保护区内的单位和居民实行外迁。严格限制饮用水水源保护区以外人口迁入，法律、法规另有规定的除外。
> 居民外迁专项资金由黄岩区人民政府和用水区的县级人民政府财政共同承担，具体办法由台州市人民政府制定。

[第 18 条 · 保护区外人口迁入的特别规定例外 · 查看 Lean 形式化](台州市长潭水库饮用水水源保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区外人口迁入的特别规定例外。严格限制保护区外人口迁入，法律或法规另有规定时适用例外 -/
def strictlyRestricted (fromOutside separateLaw separateRegulation : Bool) : Bool :=
  fromOutside && !(separateLaw || separateRegulation)

theorem incomingRestrictionWithoutException (separateLaw separateRegulation : Bool) :
    strictlyRestricted true separateLaw separateRegulation = true ↔
      separateLaw = false ∧ separateRegulation = false := by
  cases separateLaw <;> cases separateRegulation <;> decide

example : strictlyRestricted true false false = true := by decide
example : strictlyRestricted true false true = false := by decide
example : strictlyRestricted false false false = false := by decide
```

</details>

### [台州府城墙保护条例](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707)

索引公布日 2021-10-12，施行日 2021-10-12。

> 第二条　台州府城墙的保护、利用和管理，适用本条例。
> 本条例所称台州府城墙（以下简称城墙）位于临海市古城街道，包括城墙主墙体、敌台、马面、瓮城、城门、城楼等建筑以及城墙遗址。

[第 2 条 · 适用范围与城墙定义摘录 · 查看 Lean 形式化](台州府城墙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围与城墙定义摘录。在临海市古城街道的城墙主墙体、敌台、马面、瓮城、城门、城楼和城墙遗址的保护、利用和管理适用本条例，模型仅判定上述明列对象。 -/
inductive ListedWallComponent
  | mainWall | defensivePlatform | projectingBastion | barbican
  | gate | gateTower | wallRemains | unlisted

inductive WallActivity
  | protection | use | management | unrelated

def inListedScope (inGucheng : Bool) (component : ListedWallComponent)
    (activity : WallActivity) : Bool :=
  inGucheng && (match component, activity with
    | .unlisted, _ | _, .unrelated => false
    | _, _ => true)

theorem wallRemainsManagementRequiresLocation (inGucheng : Bool) :
    inListedScope inGucheng .wallRemains .management = inGucheng := by
  cases inGucheng <;> rfl

example : inListedScope true .barbican .protection = true := by decide
example : inListedScope false .wallRemains .management = false := by decide
```

</details>

> 第十条　城墙保护范围内禁止下列行为：
> （一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
> （二）存储、堆放易燃易爆物品；
> （三）从事可能造成城墙潮湿、高温、腐蚀等危害城墙安全的活动；
> （四）在城墙上架设、安装与城墙保护、合理利用无关的设备、装置；
> （五）在城墙上取砖、石以及其他构件；
> （六）擅自在城墙上打桩、挂线、凿孔；
> 在城墙或者城墙保护标志上刻划、涂污、张贴、悬挂；
> （八）乱倒垃圾，乱扔废弃物；
> （九）法律、法规规定的其他禁止行为。

[第 10 条 · 城墙保护范围内可独立形式化的行为禁令 · 查看 Lean 形式化](台州府城墙保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城墙保护范围内可独立形式化的行为禁令。城墙保护范围内禁止未经授权的普通建设工程。另禁止可能造成潮湿、高温或腐蚀等的活动、在城墙上安装无关设备或取走构件、在城墙或保护标志上刻划涂污张贴悬挂、乱倒垃圾或乱扔废弃物，以及其他法定禁止行为。 -/
def protectedWallConductProhibited
    (inProtectedArea harmfulToFabric unrelatedInstallation removal
      markingOrPosting littering otherwiseProhibited : Bool) : Bool :=
  inProtectedArea && (harmfulToFabric || unrelatedInstallation || removal ||
    markingOrPosting || littering || otherwiseProhibited)

theorem protectedWallConductProhibited_iff (inProtectedArea harmfulToFabric unrelatedInstallation
    removal markingOrPosting littering otherwiseProhibited : Bool) :
    protectedWallConductProhibited inProtectedArea harmfulToFabric unrelatedInstallation removal
      markingOrPosting littering otherwiseProhibited = true ↔
    inProtectedArea = true ∧ (harmfulToFabric = true ∨ unrelatedInstallation = true ∨
      removal = true ∨ markingOrPosting = true ∨ littering = true ∨ otherwiseProhibited = true) := by
  simp [protectedWallConductProhibited, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : protectedWallConductProhibited true false false true false false false = true := by decide
example : protectedWallConductProhibited false false false true false false false = false := by decide
example : protectedWallConductProhibited true false false false false false false = false := by decide

def ordinaryWallConstructionProhibited (inProtectedArea projectWithoutAuthorization : Bool) : Bool :=
  inProtectedArea && projectWithoutAuthorization

theorem ordinaryWallConstructionProhibited_iff (inProtectedArea projectWithoutAuthorization : Bool) :
    ordinaryWallConstructionProhibited inProtectedArea projectWithoutAuthorization = true ↔
      inProtectedArea = true ∧ projectWithoutAuthorization = true := by
  simp [ordinaryWallConstructionProhibited, Bool.and_eq_true]

example : ordinaryWallConstructionProhibited true true = true := by decide
example : ordinaryWallConstructionProhibited true false = false := by decide
```

</details>

> 第十一条　因城墙保护、防洪等特殊情况需要在城墙保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，必须保证城墙的安全，符合文物保护和防洪要求，并严格按照法律、法规和国家有关规定办理审批手续。

[第 11 条 · 保护范围内特殊需要项目的行政条件 · 查看 Lean 形式化](台州府城墙保护条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内特殊需要项目的行政条件。保护范围内因特殊情况需要的项目应同时保证城墙安全、符合文物保护及防洪要求并依法办理审批手续。 -/
def specialWorkConditions
    (eligibleNeed wallSafe heritageCompliant floodCompliant approvalComplete : Bool) : Bool :=
  eligibleNeed && wallSafe && heritageCompliant && floodCompliant && approvalComplete

theorem noApprovalFailsSpecialWorkConditions (eligibleNeed wallSafe heritageCompliant
    floodCompliant : Bool) :
    specialWorkConditions eligibleNeed wallSafe heritageCompliant floodCompliant false = false := by
  simp [specialWorkConditions]

example : specialWorkConditions true true true true true = true := by decide
example : specialWorkConditions true true true false true = false := by decide
```

</details>

> 第十七条　城墙的景观照明应当采用安全低温、环保节能的照明方式。安装的照明设施或者智能化应用设施应当与城墙景观相协调，不得破坏城墙的结构和风貌。

[第 17 条 · 照明方式与设施安装 · 查看 Lean 形式化](台州府城墙保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 照明方式与设施安装。景观照明应兼顾低温安全、环保节能；安装照明或智能化设施还须与城墙景观协调，且不得破坏城墙结构和风貌。 -/
def compliantLandscapeLighting (safeLowTemp ecoEfficient coordinated
    preservesStructure preservesAppearance : Bool) : Bool :=
  safeLowTemp && ecoEfficient && coordinated && preservesStructure && preservesAppearance

theorem coordinatedLightingCannotDamageStructure (preservesAppearance : Bool) :
    compliantLandscapeLighting true true true false preservesAppearance = false := by
  rfl

example : compliantLandscapeLighting true true true true true = true := by decide
example : compliantLandscapeLighting true true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [台州市企业信用促进条例](原文/台州市企业信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 期间履责分支核对](条文补录3701.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 办理程度核对](条文补录2501.lean#L13) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 并列义务](条文补录401.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [20](台州市企业信用促进条例.lean#L11) · [21](台州市企业信用促进条例.lean#L28) · [第 22 条 · 登记备案要求](条文补录2401.lean#L11) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 26 条 · 鼓励事项](条文补录1501.lean#L12) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L39) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L43) · [第 31 条 · 义务](行为规范001.lean#L47) · [第 32 条 · 周期办理](条文补录1201.lean#L13) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L14) |
| [台州市传统村落保护和利用条例](原文/台州市传统村落保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 制定编制主体](条文补录2201.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 分项义务](条文补录301.lean#L30) · [第 7 条 · 分项义务](条文补录301.lean#L49) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 期限余量](数值规则.lean#L27) · [第 12 条 · 任一情形](条文补录001.lean#L27) · [第 13 条 · 会同办理](条文补录1201.lean#L26) · [第 14 条 · 并列义务](条文补录401.lean#L41) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 禁止行为](条文补录001.lean#L45) · [第 17 条 · 分项义务](条文补录301.lean#L71) · [第 18 条 · 规划方案核对](条文补录1401.lean#L26) · [19](台州市传统村落保护和利用条例.lean#L11) · [第 20 条 · 义务与禁止](条文补录601.lean#L14) · [第 21 条 · 直接负责事项](条文补录801.lean#L41) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 并列两项任务](条文补录1101.lean#L13) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 26 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 支持事项](条文补录1501.lean#L40) · [第 29 条 · 政策表述与事项](条文补录14802.lean#L13) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 周期办理](条文补录1201.lean#L39) · [第 32 条 · 会同办理](条文补录1201.lean#L52) · [33](台州市传统村落保护和利用条例.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L26) · [第 35 条 · 罚款区间](条文补录001.lean#L62) · [第 36 条 · 罚款区间](条文补录001.lean#L75) · [第 37 条 · 任一情形](条文补录001.lean#L89) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 39 条 · 何时开始施行](条文补录14201.lean#L14) |
| [台州市促进乡村片区组团发展规定](原文/台州市促进乡村片区组团发展规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [5](台州市促进乡村片区组团发展规定.lean#L11) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 8 条 · 并列三项任务](条文补录1101.lean#L26) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [15](台州市促进乡村片区组团发展规定.lean#L30) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 并列三项任务](条文补录1101.lean#L52) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 20 条 · 责任转致核对](条文补录3301.lean#L12) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 22 条 · 何时开始施行](条文补录001.lean#L106) |
| [台州市共富工坊建设管理规定](原文/台州市共富工坊建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L106) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [5](台州市共富工坊建设管理规定.lean#L11) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 11 条 · 鼓励支持职责核对](条文补录2801.lean#L26) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 制定文件](条文补录1601.lean#L51) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 16 条 · 并列三项任务](条文补录1101.lean#L65) · [第 17 条 · 周期办理](条文补录1201.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L61) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L26) · [20](台州市共富工坊建设管理规定.lean#L31) · [第 21 条 · 并列两项任务](条文补录1101.lean#L78) · [第 22 条 · 责任转致核对](条文补录3301.lean#L26) · [第 23 条 · 何时开始施行](条文补录001.lean#L119) |
| [台州市养犬管理条例](原文/台州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 社会公开](条文补录1201.lean#L78) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 村居委员会职责](条文补录701.lean#L40) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L39) · [11](台州市养犬管理条例.lean#L11) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 13 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [15](台州市养犬管理条例.lean#L42) · [第 16 条 · 分项义务](条文补录301.lean#L123) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 分项义务](条文补录301.lean#L143) · [第 19 条 · 分项义务](条文补录301.lean#L163) · [第 20 条 · 数量上限](条文补录101.lean#L13) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 22 条 · 期限余量](数值规则.lean#L40) · [第 23 条 · 日数余量](条文补录001.lean#L132) · [第 24 条 · 列举情形之一](条文补录301.lean#L185) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 26 条 · 分项义务](条文补录301.lean#L205) · [第 27 条 · 分项义务](条文补录301.lean#L230) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 31 条 · 日数余量](条文补录001.lean#L148) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 33 条 · 责任转致核对](条文补录3301.lean#L40) · [第 34 条 · 罚款区间](条文补录001.lean#L165) · [第 35 条 · 罚款区间](条文补录001.lean#L178) · [第 36 条 · 罚款区间](条文补录001.lean#L191) · [第 37 条 · 罚款区间](条文补录001.lean#L204) · [第 38 条 · 罚款区间](条文补录001.lean#L217) · [第 39 条 · 罚款区间](条文补录001.lean#L230) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 41 条 · 罚款区间](条文补录001.lean#L243) · [第 42 条 · 罚款区间](条文补录001.lean#L260) · [第 43 条 · 罚款区间](条文补录001.lean#L273) · [第 44 条 · 罚款区间](条文补录001.lean#L287) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 46 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 47 条 · 何时开始施行](条文补录001.lean#L301) |
| [台州市制定地方性法规条例](原文/台州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L68) · [第 6 条 · 条件义务](条文补录401.lean#L67) · [第 7 条 · 条件义务](条文补录401.lean#L80) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L78) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L24) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L106) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [28](台州市制定地方性法规条例.lean#L11) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [30](台州市制定地方性法规条例.lean#L33) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 32 条 · 派员职责核对](条文补录2801.lean#L91) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 34 条 · 数量下限](条文补录101.lean#L37) · [第 35 条 · 报告报送要求](条文补录2401.lean#L24) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L119) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 39 条 · 过半数](条文补录101.lean#L50) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 42 条 · 可选办理方式](条文补录3101.lean#L54) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 44 条 · 报告报送要求](条文补录2401.lean#L37) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 48 条 · 期限余量](数值规则.lean#L54) · [第 49 条 · 清单义务适用](条文补录2001.lean#L27) · [第 50 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 51 条 · 条件义务](条文补录401.lean#L132) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 55 条 · 义务](行为规范001.lean#L72) · [第 56 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L65) · [第 58 条 · 何时开始施行](条文补录14201.lean#L28) |
| [台州市城乡规划条例](原文/台州市城乡规划条例.md) | [法源](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=54976) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L42) · [第 2 条 · 地域和事项](条文补录48101.lean#L70) · [第 3 条 · 各级职责](条文补录48101.lean#L99) · [第 4 条 · 建立或设立事项](条文补录48101.lean#L136) · [第 5 条 · 直接负责事项](条文补录48101.lean#L172) · [第 6 条 · 应为事项正反记录核对](条文补录48101.lean#L198) · [第 7 条 · 并列五项任务](条文补录48101.lean#L230) · [第 8 条 · 及时办理](条文补录48101.lean#L255) · [第 9 条 · 按项核对办理规定](条文补录48101.lean#L292) · [第 10 条 · 同一记录办理事项核对](条文补录48101.lean#L319) · [第 11 条 · 行动优先性核对](条文补录48101.lean#L347) · [第 12 条 · 结合情形核对](条文补录48101.lean#L371) · [第 13 条 · 列举情形之一](条文补录48101.lean#L397) · [第 14 条 · 组织活动](条文补录48101.lean#L428) · [第 15 条 · 机关承办候选逐项核对](条文补录48101.lean#L450) · [第 16 条 · 依明示要求办理](条文补录48101.lean#L477) · [第 17 条 · 数量下限](条文补录48101.lean#L502) · [第 18 条 · 决定审批主体](条文补录48101.lean#L530) · [第 19 条 · 标准规范核对](条文补录48101.lean#L555) · [第 20 条 · 条件义务](条文补录48101.lean#L582) · [第 21 条 · 条件义务](条文补录48101.lean#L595) · [第 22 条 · 列举前两项归类核对](条文补录48101.lean#L644) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录48101.lean#L688) · [24](台州市城乡规划条例.lean#L14) · [第 25 条 · 工作日数余量](条文补录48101.lean#L717) · [第 26 条 · 义务分支的明文例外](条文补录48101.lean#L743) · [第 27 条 · 主体许可行为](条文补录48101.lean#L772) · [第 28 条 · 指定事件之后的办理记录](条文补录48101.lean#L794) · [第 29 条 · 并列原则核对](条文补录48101.lean#L822) · [第 30 条 · 列举前两项归类核对](条文补录48101.lean#L661) · [第 31 条 · 行动与明示依据核对](条文补录48101.lean#L847) · [第 32 条 · 禁止行为](条文补录48101.lean#L872) · [第 33 条 · 条件义务](条文补录48101.lean#L608) · [第 34 条 · 直接禁止行为](条文补录48101.lean#L901) · [第 35 条 · 对应履行行为与禁止行为](条文补录48101.lean#L925) · [第 36 条 · 各级职责](条文补录48101.lean#L112) · [第 37 条 · 建立或设立事项](条文补录48101.lean#L149) · [第 38 条 · 主体权利行使](条文补录48101.lean#L957) · [第 39 条 · 许可条件与完整事项](条文补录48101.lean#L981) · [第 40 条 · 条件义务](条文补录48101.lean#L621) · [第 41 条 · 乡镇和街道职责](条文补录48101.lean#L1007) · [第 42 条 · 责任转致核对](条文补录48101.lean#L1031) · [第 43 条 · 罚款区间](条文补录48101.lean#L1057) · [第 44 条 · 罚款区间](条文补录48101.lean#L1070) · [第 45 条 · 及时办理](条文补录48101.lean#L268) · [第 46 条 · 罚款区间](条文补录48101.lean#L1083) · [第 47 条 · 条件下的两项义务](条文补录48101.lean#L1111) · [第 48 条 · 列举情形择一核对](条文补录48101.lean#L1134) · [第 49 条 · 定义的属类与限定语核对](条文补录48101.lean#L1158) · [第 50 条 · 何时开始施行](条文补录48101.lean#L1185) |
| [台州市城市市容和环境卫生管理条例](原文/台州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L79) · [第 7 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 决定审批主体](条文补录2201.lean#L25) · [第 12 条 · 标准规范核对](条文补录1401.lean#L65) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L83) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 罚款区间](条文补录001.lean#L314) · [19](台州市城市市容和环境卫生管理条例.lean#L11) · [第 20 条 · 并列行为核对](条文补录2301.lean#L12) · [第 21 条 · 罚款区间](条文补录001.lean#L328) · [第 22 条 · 罚款区间](条文补录001.lean#L343) · [第 23 条 · 罚款区间](条文补录001.lean#L357) · [第 24 条 · 罚款区间](条文补录001.lean#L371) · [第 25 条 · 禁止](行为规范001.lean#L87) · [第 26 条 · 罚款区间](条文补录001.lean#L385) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 28 条 · 罚款区间](条文补录001.lean#L400) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 30 条 · 罚款区间](条文补录001.lean#L415) · [第 31 条 · 罚款区间](条文补录001.lean#L430) · [第 32 条 · 罚款区间](条文补录001.lean#L445) · [第 33 条 · 罚款区间](条文补录001.lean#L459) · [第 34 条 · 标准规范核对](条文补录1401.lean#L78) · [第 35 条 · 罚款区间](条文补录001.lean#L474) · [36](台州市城市市容和环境卫生管理条例.lean#L30) · [第 37 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 38 条 · 罚款区间](数值规则.lean#L67) · [第 39 条 · 罚款区间](条文补录001.lean#L488) · [第 40 条 · 罚款区间](条文补录001.lean#L502) · [第 41 条 · 罚款区间](条文补录001.lean#L517) · [第 42 条 · 罚款区间](条文补录001.lean#L536) · [第 43 条 · 罚款区间](条文补录001.lean#L550) · [第 44 条 · 罚款区间](条文补录001.lean#L568) · [第 45 条 · 制定编制主体](条文补录2201.lean#L38) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 49 条 · 义务](行为规范001.lean#L91) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 51 条 · 法律法规转致](条文补录1001.lean#L78) · [第 52 条 · 何时开始施行](条文补录14201.lean#L45) |
| [台州市城市更新条例](原文/台州市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L254) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 11 条 · 结合情形核对](条文补录2701.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 加强工作](条文补录1701.lean#L51) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [17](台州市城市更新条例.lean#L11) · [第 18 条 · 加强工作](条文补录1701.lean#L64) · [第 19 条 · 并列义务](条文补录401.lean#L158) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 可选办理方式](条文补录3101.lean#L68) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 可选办理方式](条文补录3101.lean#L82) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L54) · [30](台州市城市更新条例.lean#L33) · [第 31 条 · 支持事项](条文补录1501.lean#L82) · [第 32 条 · 加强工作](条文补录1701.lean#L77) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 34 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [第 35 条 · 责任转致核对](条文补录3301.lean#L68) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 何时开始施行](条文补录001.lean#L588) |
| [台州市城市轨道交通条例](原文/台州市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L271) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 组织开展活动](条文补录1701.lean#L90) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 10 条 · 义务](行为规范001.lean#L109) · [11](台州市城市轨道交通条例.lean#L11) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 14 条 · 标准规范核对](条文补录1401.lean#L91) · [第 15 条 · 条件义务](条文补录401.lean#L171) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 18 条 · 制定编制主体](条文补录2201.lean#L51) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 会同办理](条文补录1201.lean#L91) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 22 条 · 条件义务](条文补录401.lean#L184) · [第 23 条 · 事前履责分支核对](条文补录3701.lean#L96) · [第 24 条 · 义务](行为规范001.lean#L113) · [第 25 条 · 义务](行为规范001.lean#L117) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 27 条 · 并列义务](条文补录401.lean#L197) · [第 28 条 · 加强工作](条文补录1701.lean#L103) · [第 29 条 · 并列原则核对](条文补录1401.lean#L104) · [第 30 条 · 条件义务](条文补录401.lean#L210) · [第 31 条 · 义务](行为规范001.lean#L121) · [第 32 条 · 分项禁止](条文补录301.lean#L289) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 34 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [36](台州市城市轨道交通条例.lean#L31) · [第 37 条 · 期限余量](数值规则.lean#L81) · [第 38 条 · 义务](行为规范001.lean#L125) · [第 39 条 · 并列行为核对](条文补录2301.lean#L26) · [第 40 条 · 数量下限](条文补录101.lean#L82) · [第 41 条 · 并列义务](条文补录401.lean#L223) · [第 42 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 43 条 · 义务](行为规范001.lean#L129) · [第 44 条 · 立即办理](条文补录1201.lean#L104) · [第 45 条 · 及时办理](条文补录1201.lean#L117) · [第 46 条 · 义务](行为规范001.lean#L133) · [第 47 条 · 配合办理义务核对](条文补录4401.lean#L28) · [第 48 条 · 责任转致核对](条文补录3301.lean#L82) · [第 49 条 · 任一情形](条文补录001.lean#L601) · [第 50 条 · 罚款区间](条文补录001.lean#L617) · [第 51 条 · 罚款上限](条文补录101.lean#L94) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 53 条 · 何时开始施行](条文补录14201.lean#L59) |
| [台州市小微企业普惠金融服务促进条例](原文/台州市小微企业普惠金融服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 支持事项](条文补录1501.lean#L110) · [第 7 条 · 支持职责核对](条文补录2801.lean#L130) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 10 条 · 支持事项](条文补录1501.lean#L124) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L265) · [19](台州市小微企业普惠金融服务促进条例.lean#L11) · [第 20 条 · 鼓励事项](条文补录1501.lean#L138) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 加强工作](条文补录1701.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L140) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 25 条 · 并列两项任务](条文补录1101.lean#L104) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 27 条 · 义务](行为规范001.lean#L144) · [第 28 条 · 并列两项任务](条文补录1101.lean#L117) · [第 29 条 · 义务](行为规范001.lean#L148) · [30](台州市小微企业普惠金融服务促进条例.lean#L43) · [第 31 条 · 义务](行为规范001.lean#L152) · [第 32 条 · 义务](行为规范001.lean#L156) · [第 33 条 · 义务](行为规范001.lean#L160) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 36 条 · 支持职责核对](条文补录2801.lean#L143) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 38 条 · 层级履行核对](条文补录4701.lean#L103) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 40 条 · 周期办理](条文补录1201.lean#L130) · [第 41 条 · 责任转致核对](条文补录3301.lean#L96) · [第 42 条 · 何时开始施行](条文补录001.lean#L630) |
| [台州市居住出租房屋安全管理规定](原文/台州市居住出租房屋安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 层级职责核对](条文补录4701.lean#L118) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 分项义务](条文补录301.lean#L317) · [第 6 条 · 分项义务](条文补录301.lean#L339) · [第 7 条 · 条件义务](条文补录401.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L167) · [第 9 条 · 主体权利行使](条文补录901.lean#L38) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 11 条 · 分项义务](条文补录301.lean#L359) · [第 12 条 · 分项义务](条文补录301.lean#L384) · [第 13 条 · 数量下限](条文补录101.lean#L105) · [14](台州市居住出租房屋安全管理规定.lean#L11) · [第 15 条 · 及时办理](条文补录1201.lean#L143) · [第 16 条 · 期限余量](数值规则.lean#L95) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 及时办理](条文补录1201.lean#L156) · [第 20 条 · 立即办理](条文补录1201.lean#L169) · [第 21 条 · 任一情形](条文补录001.lean#L643) · [第 22 条 · 法律法规转致](条文补录1001.lean#L91) · [第 23 条 · 罚款区间](条文补录001.lean#L659) · [第 24 条 · 罚款区间](条文补录001.lean#L672) · [第 25 条 · 罚款区间](条文补录001.lean#L688) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [27](台州市居住出租房屋安全管理规定.lean#L43) · [第 28 条 · 何时开始施行](条文补录14201.lean#L73) |
| [台州市居家养老服务条例](原文/台州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L411) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 5 条 · 分项义务](条文补录301.lean#L435) · [6](台州市居家养老服务条例.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L458) · [第 8 条 · 清单义务适用](条文补录2001.lean#L55) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L174) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 12 条 · 阶段义务](条文补录501.lean#L41) · [第 13 条 · 工作日数余量](条文补录001.lean#L704) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 15 条 · 鼓励事项](条文补录1501.lean#L152) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L321) · [第 17 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 18 条 · 禁止](行为规范001.lean#L178) · [第 19 条 · 分句条件义务](条文补录601.lean#L53) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [第 21 条 · 制定编制主体](条文补录2201.lean#L64) · [第 22 条 · 会同办理](条文补录1201.lean#L182) · [第 23 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 25 条 · 会同办理](条文补录1201.lean#L195) · [第 26 条 · 鼓励事项](条文补录1501.lean#L180) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 28 条 · 鼓励事项](条文补录1501.lean#L194) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 34 条 · 条件义务](条文补录401.lean#L249) · [35](台州市居家养老服务条例.lean#L34) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 37 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L182) · [第 39 条 · 义务](行为规范001.lean#L186) · [第 40 条 · 义务](行为规范001.lean#L190) · [第 41 条 · 义务](行为规范001.lean#L194) · [第 42 条 · 义务](行为规范001.lean#L198) · [第 43 条 · 责任转致核对](条文补录3301.lean#L110) · [第 44 条 · 罚款区间](条文补录001.lean#L717) · [第 45 条 · 罚款区间](数值规则.lean#L110) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 48 条 · 何时开始施行](条文补录001.lean#L730) |
| [台州市提高技术工人待遇扩大中等收入群体 若干规定](原文/台州市提高技术工人待遇扩大中等收入群体%20若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 6 条 · 义务](行为规范001.lean#L205) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 鼓励事项](条文补录1501.lean#L208) · [第 9 条 · 主体许可行为](条文补录901.lean#L51) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 11 条 · 鼓励事项](条文补录1501.lean#L222) · [12](台州市提高技术工人待遇扩大中等收入群体 若干规定.lean#L11) · [13](台州市提高技术工人待遇扩大中等收入群体 若干规定.lean#L33) · [第 14 条 · 并列两项任务](条文补录1101.lean#L130) · [第 15 条 · 并列义务](条文补录401.lean#L262) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 17 条 · 何时开始施行](条文补录001.lean#L743) |
| [台州市文明行为促进条例](原文/台州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L479) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 分项义务](条文补录301.lean#L495) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L212) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 11 条 · 清单义务适用](条文补录2001.lean#L69) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [16](台州市文明行为促进条例.lean#L11) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 20 条 · 鼓励事项](条文补录1501.lean#L236) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 并列义务](条文补录401.lean#L275) · [第 25 条 · 会同分工核对](条文补录4401.lean#L44) · [第 26 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 罚款区间](条文补录001.lean#L756) · [第 29 条 · 罚款区间](数值规则.lean#L123) · [第 30 条 · 罚款区间](条文补录001.lean#L769) · [第 31 条 · 罚款区间](条文补录001.lean#L782) · [第 32 条 · 罚款区间](条文补录001.lean#L795) · [第 33 条 · 责令事项核对](条文补录2601.lean#L12) · [34](台州市文明行为促进条例.lean#L28) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 36 条 · 何时开始施行](条文补录001.lean#L809) |
| [台州市母婴设施建设管理规定](原文/台州市母婴设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L515) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L405) · [6](台州市母婴设施建设管理规定.lean#L11) · [7](台州市母婴设施建设管理规定.lean#L42) · [第 8 条 · 鼓励事项](条文补录1501.lean#L250) · [第 9 条 · 分项义务](条文补录301.lean#L532) · [第 10 条 · 分项义务](条文补录301.lean#L560) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L219) · [第 14 条 · 义务](行为规范001.lean#L223) · [第 15 条 · 责任转致核对](条文补录3301.lean#L124) · [第 16 条 · 罚款区间](条文补录001.lean#L822) · [第 17 条 · 罚款区间](条文补录001.lean#L835) · [18](施行日期.lean#L1) |
| [台州市浙东唐诗之路文化资源保护和利用条例](原文/台州市浙东唐诗之路文化资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L584) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [4](台州市浙东唐诗之路文化资源保护和利用条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 办理程度核对](条文补录2501.lean#L104) · [第 7 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 10 条 · 登记备案要求](条文补录2401.lean#L50) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 12 条 · 登记备案要求](条文补录2401.lean#L63) · [第 13 条 · 义务](行为规范001.lean#L230) · [第 14 条 · 义务](行为规范001.lean#L234) · [15](台州市浙东唐诗之路文化资源保护和利用条例.lean#L29) · [第 16 条 · 加强工作](条文补录1701.lean#L142) · [第 17 条 · 加强工作](条文补录1701.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L238) · [第 19 条 · 立即办理](条文补录1201.lean#L208) · [第 20 条 · 并列三项任务](条文补录1101.lean#L156) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 统筹推进职责核对](条文补录2801.lean#L182) · [第 23 条 · 加强工作](条文补录1701.lean#L168) · [第 24 条 · 并列两项任务](条文补录1101.lean#L169) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 26 条 · 并列三项任务](条文补录1101.lean#L182) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 28 条 · 制定文件](条文补录1601.lean#L207) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 加强工作](条文补录1701.lean#L181) · [第 31 条 · 责任转致核对](条文补录3301.lean#L138) · [第 32 条 · 罚款区间](条文补录001.lean#L849) · [第 33 条 · 罚款区间](数值规则.lean#L136) · [第 34 条 · 何时开始施行](条文补录14201.lean#L87) |
| [台州市海洋塑料废弃物治理规定](原文/台州市海洋塑料废弃物治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [2](台州市海洋塑料废弃物治理规定.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 加强工作](条文补录1701.lean#L194) · [第 6 条 · 分项义务](条文补录301.lean#L602) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 8 条 · 义务](行为规范001.lean#L245) · [第 9 条 · 主体许可行为](条文补录901.lean#L77) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 11 条 · 鼓励事项](条文补录1501.lean#L264) · [第 12 条 · 并列三项任务](条文补录1101.lean#L208) · [第 13 条 · 并列两项任务](条文补录1101.lean#L221) · [第 14 条 · 条件义务](条文补录401.lean#L288) · [第 15 条 · 义务](行为规范001.lean#L249) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 18 条 · 加强工作](条文补录1701.lean#L207) · [第 19 条 · 鼓励事项](条文补录1501.lean#L278) · [第 20 条 · 鼓励事项](条文补录1501.lean#L292) · [第 21 条 · 并列四项任务](条文补录1101.lean#L234) · [第 22 条 · 并列两项任务](条文补录1101.lean#L247) · [第 23 条 · 加强工作](条文补录1701.lean#L220) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 25 条 · 责任转致核对](条文补录3301.lean#L152) · [26](台州市海洋塑料废弃物治理规定.lean#L27) · [第 27 条 · 何时开始施行](条文补录001.lean#L862) |
| [台州市物业管理条例](原文/台州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 加强工作](条文补录1701.lean#L233) · [第 4 条 · 分项义务](条文补录301.lean#L626) · [第 5 条 · 主体许可行为](条文补录901.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L256) · [第 7 条 · 并列两项任务](条文补录1101.lean#L260) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L260) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 11 条 · 日数余量](条文补录001.lean#L875) · [第 12 条 · 条件禁令分支核对](条文补录3701.lean#L110) · [第 13 条 · 条件义务](条文补录401.lean#L301) · [第 14 条 · 办理管理主体](条文补录2201.lean#L77) · [第 15 条 · 工作日数余量](条文补录001.lean#L891) · [第 16 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [18](台州市物业管理条例.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L651) · [第 20 条 · 禁止行为](条文补录001.lean#L910) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 23 条 · 义务](行为规范001.lean#L264) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 25 条 · 可选决策程序](条文补录3101.lean#L96) · [第 26 条 · 期限余量](数值规则.lean#L149) · [第 27 条 · 可选决策程序](条文补录3101.lean#L110) · [第 28 条 · 任一情形](条文补录001.lean#L932) · [第 29 条 · 比例下限](条文补录101.lean#L122) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 31 条 · 日数余量](条文补录001.lean#L949) · [第 32 条 · 工作日数余量](条文补录001.lean#L962) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 34 条 · 公示公开要求](条文补录2401.lean#L76) · [第 35 条 · 并列义务](条文补录401.lean#L314) · [第 36 条 · 条件义务](条文补录401.lean#L327) · [第 37 条 · 日数余量](条文补录001.lean#L978) · [第 38 条 · 条件义务](条文补录401.lean#L340) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 40 条 · 分项禁止](条文补录301.lean#L676) · [第 41 条 · 义务](行为规范001.lean#L268) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 43 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 44 条 · 义务与禁止](条文补录601.lean#L79) · [45](台州市物业管理条例.lean#L28) · [第 46 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 47 条 · 会同分工核对](条文补录4401.lean#L60) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 49 条 · 义务](行为规范001.lean#L272) · [第 50 条 · 周期办理](条文补录1201.lean#L234) · [第 51 条 · 义务](行为规范001.lean#L276) · [第 52 条 · 义务](行为规范001.lean#L280) · [第 53 条 · 责任转致核对](条文补录3301.lean#L166) · [第 54 条 · 罚款区间](条文补录001.lean#L993) · [第 55 条 · 罚款区间](条文补录001.lean#L1006) · [第 56 条 · 罚款区间](条文补录001.lean#L1019) · [第 57 条 · 罚款区间](条文补录001.lean#L1032) · [第 58 条 · 罚款区间](条文补录001.lean#L1048) · [第 59 条 · 何时开始施行](条文补录14201.lean#L101) |
| [台州市电梯安全管理规定](原文/台州市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [2](台州市电梯安全管理规定.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L246) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L287) · [第 6 条 · 义务](行为规范001.lean#L291) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 义务](行为规范001.lean#L295) · [第 9 条 · 条件义务](条文补录401.lean#L353) · [第 10 条 · 标准规范核对](条文补录1401.lean#L156) · [第 11 条 · 条件禁令分支核对](条文补录3701.lean#L124) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [17](台州市电梯安全管理规定.lean#L49) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 19 条 · 分项禁止](条文补录301.lean#L703) · [第 20 条 · 日数余量](条文补录001.lean#L1063) · [第 21 条 · 清单义务适用](条文补录2001.lean#L83) · [22](台州市电梯安全管理规定.lean#L78) · [第 23 条 · 期限余量](数值规则.lean#L163) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L299) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 30 条 · 数量上限](条文补录101.lean#L137) · [第 31 条 · 并列三项任务](条文补录1101.lean#L273) · [第 32 条 · 法律法规转致](条文补录1001.lean#L117) · [第 33 条 · 罚款区间](条文补录001.lean#L1079) · [第 34 条 · 罚款区间](条文补录001.lean#L1094) · [第 35 条 · 罚款区间](条文补录001.lean#L1111) · [第 36 条 · 何时开始施行](条文补录001.lean#L1127) |
| [台州市职业教育校企合作促进条例](原文/台州市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L724) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 分项义务](条文补录301.lean#L742) · [第 5 条 · 并列两项任务](条文补录1101.lean#L286) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L475) · [9](台州市职业教育校企合作促进条例.lean#L11) · [第 10 条 · 制定编制主体](条文补录2201.lean#L90) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 14 条 · 鼓励事项](条文补录1501.lean#L306) · [第 15 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L138) · [17](台州市职业教育校企合作促进条例.lean#L48) · [第 18 条 · 条件许可行为](条文补录901.lean#L103) · [第 19 条 · 推进职责核对](条文补录2801.lean#L221) · [第 20 条 · 鼓励事项](条文补录1501.lean#L320) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 23 条 · 责任转致核对](条文补录3301.lean#L180) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 25 条 · 何时开始施行](条文补录14201.lean#L115) |
| [台州市长潭水库饮用水水源保护条例](原文/台州市长潭水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L306) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L310) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 公示公开要求](条文补录2401.lean#L89) · [第 10 条 · 普遍禁止](条文补录701.lean#L92) · [11](台州市长潭水库饮用水水源保护条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L765) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L314) · [第 15 条 · 义务](行为规范001.lean#L318) · [16](台州市长潭水库饮用水水源保护条例.lean#L65) · [第 17 条 · 义务](行为规范001.lean#L322) · [18](台州市长潭水库饮用水水源保护条例.lean#L36) · [第 19 条 · 组织活动](条文补录1701.lean#L259) · [第 20 条 · 义务](行为规范001.lean#L326) · [第 21 条 · 义务](行为规范001.lean#L330) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 23 条 · 法律法规转致](条文补录1001.lean#L130) · [第 24 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L1140) · [第 26 条 · 罚款区间](数值规则.lean#L181) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 28 条 · 何时开始施行](条文补录14201.lean#L129) |
| [台州府城墙保护条例](原文/台州府城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](台州府城墙保护条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 分工和事项分别核对](条文补录14801.lean#L10) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L334) · [第 8 条 · 分句条件义务](条文补录601.lean#L144) · [第 9 条 · 公示公开要求](条文补录2401.lean#L102) · [10](台州府城墙保护条例.lean#L63) · [11](台州府城墙保护条例.lean#L106) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 13 条 · 条件义务](条文补录401.lean#L366) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 15 条 · 组织实施主体](条文补录2201.lean#L103) · [第 16 条 · 条件义务](条文补录401.lean#L379) · [17](台州府城墙保护条例.lean#L37) · [第 18 条 · 条件义务](条文补录401.lean#L392) · [第 19 条 · 加强工作](条文补录1701.lean#L272) · [第 20 条 · 义务](行为规范001.lean#L337) · [第 21 条 · 禁止](行为规范001.lean#L341) · [第 22 条 · 及时办理](条文补录1201.lean#L273) · [第 23 条 · 义务](行为规范001.lean#L345) · [第 24 条 · 罚款区间](数值规则.lean#L194) · [第 25 条 · 罚款区间](条文补录001.lean#L1154) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 27 条 · 责任转致核对](条文补录3301.lean#L194) · [第 28 条 · 何时开始施行](条文补录14201.lean#L143) |
