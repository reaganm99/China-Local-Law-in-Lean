# 雅安市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 373 / 373 个可计条号，其中 362 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [雅安市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b)

按索引 2024-12-10 公布版本，2024-12-10 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](雅安市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [雅安市农村生活垃圾分类处理若干规定](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第五条　农村生活垃圾分类投放实行责任人制度：
> （一）村（居）民住宅和房前屋后，房屋实际使用人为责任人；
> （二）村（社区）内的办公、生产经营场所，单位或者生产经营者为责任人；
> （三）村（社区）内的公共场所，村（居）民委员会、新村聚居点自主管理委员会或者其委托的管理人为责任人；
> （四）村（社区）内的施工现场，建设单位或者施工单位为责任人。
> 依照前款规定不能确定责任人的，由所在地村（居）民委员会确定。

[第 5 条 · 责任人无法依场所规则确定时 · 查看 Lean 形式化](雅安市农村生活垃圾分类处理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人无法依场所规则确定时。由所在地村（居）民委员会确定责任人。 -/
def needsCommitteeDetermination {α : Type} : Option α → Bool
  | none => true
  | some _ => false

theorem identified_responsibility_needs_no_fallback {α : Type} (responsible : α) :
    needsCommitteeDetermination (some responsible) = false := rfl

example : needsCommitteeDetermination (none : Option Nat) = true := rfl
example : needsCommitteeDetermination (some 1) = false := rfl
```

</details>

> 第十七条　负有农村生活垃圾分类管理职责的部门和乡（镇）人民政府、街道办事处及其工作人员未履职尽责的，依法依规处理。

[第 17 条 · 履职失责的处理条件 · 查看 Lean 形式化](雅安市农村生活垃圾分类处理若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职失责的处理条件。负有管理职责的主体未履职尽责时，依法依规处理。 -/
def failureTriggersHandling (hasManagementDuty fulfilledDuty : Bool) : Bool :=
  hasManagementDuty && !fulfilledDuty

theorem fulfilled_duties_do_not_trigger_handling (hasManagementDuty : Bool) :
    failureTriggersHandling hasManagementDuty true = false := by
  cases hasManagementDuty <;> rfl

example : failureTriggersHandling true false = true := rfl
example : failureTriggersHandling true true = false := rfl
```

</details>

### [雅安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba)

索引公布日 2021-10-08，施行日 2021-12-01。

> 第四条　文明行为促进工作应当传承中华民族优秀传统文化、革命文化和社会主义先进文化，弘扬长征精神和抗震救灾精神，发扬"大熊猫文化"和"茶文化"等本土特色优秀文化，树立雅安文明形象。

[第 4 条 · 文化传承与弘扬 · 查看 Lean 形式化](雅安市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化传承与弘扬。规定传统文化、革命文化、社会主义先进文化和列明的精神及地方文化方向 -/
inductive CivilCultureTopic where
  | traditional | revolutionary | advancedSocialist | longMarch | disasterRelief
  | pandaCulture | teaCulture | unrelatedFiscalPolicy

def listedCultureTopic : CivilCultureTopic → Bool
  | .traditional | .revolutionary | .advancedSocialist | .longMarch | .disasterRelief
  | .pandaCulture | .teaCulture => true
  | .unrelatedFiscalPolicy => false

theorem teaCultureNamed : listedCultureTopic .teaCulture = true := rfl
example : listedCultureTopic .longMarch = true := rfl
example : listedCultureTopic .unrelatedFiscalPolicy = false := rfl
```

</details>

> 第十五条　有关主管部门应当公布举报、投诉的方式和途径，及时依法调查处理不文明行为，对举报人、投诉人的信息应当保密。

[第 15 条 · 主管部门办理义务 · 查看 Lean 形式化](雅安市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门办理义务。应公开举报投诉方式和途径、及时依法调查处理并保密 -/
def complaintHandlingCompliant (channelsPublished handledPromptlyAndLawfully informationConfidential : Bool) : Bool :=
  channelsPublished && handledPromptlyAndLawfully && informationConfidential

theorem confidentialityRemainsRequired (published handled : Bool) :
    complaintHandlingCompliant published handled false = false := by
  cases published <;> cases handled <;> rfl
example : complaintHandlingCompliant true true true = true := rfl
example : complaintHandlingCompliant false true true = false := rfl
```

</details>

> 第二十三条　发挥国家工作人员、先进模范人物和社会公众人物等在文明行为促进工作中的表率作用。

[第 23 条 · 全文 · 查看 Lean 形式化](雅安市文明行为促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。文明行为促进工作发挥所列三类人物的表率作用。 -/
def civilConductRoleModel23 (stateWorker exemplaryPerson publicFigure civilConductPromotion : Bool) : Bool := (stateWorker || exemplaryPerson || publicFigure) && civilConductPromotion
theorem civilConductRoleModel23Positive : civilConductRoleModel23 false true false true = true := rfl
example : civilConductRoleModel23 false true false true = true := rfl
example : civilConductRoleModel23 true true true false = false := rfl
```

</details>

> 第三十条　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。

[第 30 条 · 既有处罚规定的援引 · 查看 Lean 形式化](雅安市文明行为促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有处罚规定的援引。行为属于本条例规定的不文明行为且法律法规已有处罚规定时，从其规定 -/
def applyExistingPenaltyRule (conductCovered priorPenaltyEstablished : Bool) : Bool :=
  conductCovered && priorPenaltyEstablished

theorem existingPenaltyNeededForReferral (covered : Bool) :
    applyExistingPenaltyRule covered false = false := by
  cases covered <;> rfl
example : applyExistingPenaltyRule true true = true := rfl
example : applyExistingPenaltyRule false true = false := rfl
```

</details>

### [雅安市新村聚居点管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8)

索引公布日 2017-04-01，施行日 2017-07-20。

> 第二条　本市行政区域内"4•20"芦山强烈地震灾后建设的新村聚居点管理，适用本条例。

[第 2 条 · 直接适用范围 · 查看 Lean 形式化](雅安市新村聚居点管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接适用范围。直接适用于雅安市内芦山地震灾后建设的新村聚居点管理 -/
def settlementManagementCovered (inYaan isNewVillageSettlement builtAfterEarthquake : Bool) : Bool :=
  inYaan && isNewVillageSettlement && builtAfterEarthquake

theorem postEarthquakeSettlementCovered :
    settlementManagementCovered true true true = true := rfl
example : settlementManagementCovered true true false = false := rfl
example : settlementManagementCovered false true true = false := rfl
```

</details>

> 第十六条　新村聚居点居民自有的房屋及其附属设施，依照法律法规和居民管理公约使用、管理和维护。
> 其他房屋及其附属设施，依据物权权限使用、管理和维护。

[第 16 条 · 房屋及附属设施 · 查看 Lean 形式化](雅安市新村聚居点管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋及附属设施。居民自有房屋及其附属设施适用法律法规和居民管理公约，其他房屋及其附属设施按物权权限 -/
inductive PropertyManagementBasis where
  | lawsAndResidentCovenant | propertyRightsAuthority

def propertyManagementBasis (residentOwned : Bool) : PropertyManagementBasis :=
  if residentOwned then .lawsAndResidentCovenant else .propertyRightsAuthority

theorem residentOwnershipDeterminesBasis :
    propertyManagementBasis true = .lawsAndResidentCovenant := rfl
example : propertyManagementBasis true = .lawsAndResidentCovenant := rfl
example : propertyManagementBasis false = .propertyRightsAuthority := rfl
```

</details>

> 第四十二条　雅安市行政区域内"4•20"芦山强烈地震前建设的新村聚居点可以参照本条例进行管理。

[第 42 条 · 参照管理 · 查看 Lean 形式化](雅安市新村聚居点管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照管理。本市芦山地震前建设的新村聚居点可以参照条例管理 -/
def settlementMayRefer (inYaan isNewVillageSettlement builtBeforeEarthquake : Bool) : Bool :=
  inYaan && isNewVillageSettlement && builtBeforeEarthquake

theorem preEarthquakeSettlementMayRefer :
    settlementMayRefer true true true = true := rfl
example : settlementMayRefer true false true = false := rfl
example : settlementMayRefer true true false = false := rfl
```

</details>

### [雅安市村级河（湖）长制条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393)

索引公布日 2019-09-29，施行日 2020-01-01。

> 第三条　雅安市行政区域内全面设立村级河（湖）长，协助乡（镇）人民政府或者街道办事处开展水环境保护和治理等工作。

[第 3 条 · 设立职责及协助对象 · 查看 Lean 形式化](雅安市村级河（湖）长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立职责及协助对象。市内设立村级河湖长，协助乡镇人民政府或街道办事处 -/
inductive RiverAssistanceRecipient where
  | townshipGovernment | subdistrictOffice | other

def villageChiefAssistanceRequired (inYaan : Bool) : RiverAssistanceRecipient → Bool
  | .townshipGovernment | .subdistrictOffice => inYaan
  | .other => false

theorem bothLocalRecipientsListed :
    villageChiefAssistanceRequired true .townshipGovernment = true ∧
    villageChiefAssistanceRequired true .subdistrictOffice = true := ⟨rfl, rfl⟩
example : villageChiefAssistanceRequired true .other = false := rfl
example : villageChiefAssistanceRequired false .subdistrictOffice = false := rfl
```

</details>

> 第八条　有下列情形之一的，不得选用为村级河（湖）长：
> 无民事行为能力或者限制民事行为能力的；
> （二）因为客观原因无法履行村级河（湖）长义务的。

[第 8 条 · 选用排除情形 · 查看 Lean 形式化](雅安市村级河（湖）长制条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选用排除情形。民事行为能力欠缺或有客观原因无法履职的，不得选用 -/
def chiefAppointmentBarred (lacksFullCivilCapacity objectivelyCannotPerform : Bool) : Bool :=
  lacksFullCivilCapacity || objectivelyCannotPerform

theorem objectiveInabilityBarsAppointment (lacksFullCivilCapacity : Bool) :
    chiefAppointmentBarred lacksFullCivilCapacity true = true := by
  cases lacksFullCivilCapacity <;> rfl
example : chiefAppointmentBarred true false = true := rfl
example : chiefAppointmentBarred false false = false := rfl
```

</details>

> 第十一条　村级河（湖）长在村（社区）居住的公民中开展水环境保护的宣传教育，对水域环境进行日常巡查，监督落实水环境保护措施，劝阻违法行为，及时报告相关情况。

[第 11 条 · 全文 · 查看 Lean 形式化](雅安市村级河（湖）长制条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。村级河湖长履行宣传、巡查、监督、劝阻以及及时报告。 -/
def villageWaterStewardDuties11 (villageRiverLakeChief educatesResidents patrols overseesProtection discouragesViolations reportsTimely : Bool) : Bool := villageRiverLakeChief && educatesResidents && patrols && overseesProtection && discouragesViolations && reportsTimely
theorem villageWaterStewardDuties11Positive : villageWaterStewardDuties11 true true true true true true = true := rfl
example : villageWaterStewardDuties11 true true true true true true = true := rfl
example : villageWaterStewardDuties11 true true true true true false = false := rfl
```

</details>

> 第二十八条　市、县（区）人民政府相关主管部门、乡（镇）人民政府、街道办事处和市、县、乡级河长制办公室对村级河（湖）长报告事项，未依法履行处理职责的，由有权机关对其直接负责的主管人员和其他责任人员给予通报批评，造成严重后果的，依法给予处理。

[第 28 条 · 报告事项处理失职 · 查看 Lean 形式化](雅安市村级河（湖）长制条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告事项处理失职。负有法定处理职责的列明机关失职时，有权机关对责任人员通报批评，造成严重后果的还应依法处理 -/
def reportHandlingResponses (listedBody failedLawfulDuty seriousConsequences : Bool) : Bool × Bool :=
  let neglect := listedBody && failedLawfulDuty
  (neglect, neglect && seriousConsequences)

theorem criticismDoesNotRequireSeriousConsequences (serious : Bool) :
    (reportHandlingResponses true true serious).1 = true := rfl
example : reportHandlingResponses true true true = (true, true) := rfl
example : reportHandlingResponses true true false = (true, false) := rfl
example : reportHandlingResponses true false true = (false, false) := rfl
```

</details>

### [雅安市电动车停放充电消防安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第七条　电动车停放、充电场所有物业服务人的，物业服务人按照相关法律、法规的规定和物业服务合同的约定，做好消防设备设施日常维护、火灾隐患巡查检查和应急处置等工作；没有物业服务人的，乡（镇）人民政府、街道办事处指导村（居）民委员会，确定消防安全管理人，明确电动车停放、充电消防安全管理责任。

[第 7 条 · 无物业服务人时的管理人确定程序 · 查看 Lean 形式化](雅安市电动车停放充电消防安全管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无物业服务人时的管理人确定程序。无物业服务人时，由乡（镇）人民政府、街道办事处指导村（居）民委员会确定消防安全管理人。 -/
inductive ManagementAssignment where
  | propertyProvider
  | committeeUnderLocalGuidance

def managementAssignment (hasPropertyProvider : Bool) : ManagementAssignment :=
  if hasPropertyProvider then .propertyProvider else .committeeUnderLocalGuidance

theorem property_provider_excludes_fallback :
    managementAssignment true ≠ .committeeUnderLocalGuidance := by
  intro equivalent
  cases equivalent

example : managementAssignment false = .committeeUnderLocalGuidance := rfl
example : managementAssignment true = .propertyProvider := rfl
```

</details>

> 第十三条　本规定自2026年1月1日起施行。

[第 13 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [雅安市绿色（有机）农产品基地保护若干规定](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f)

索引公布日 2022-10-09，施行日 2023-01-01。

> 第一条　为了加强绿色（有机）农产品基地保护，推进我市绿色产业发展，全面实施乡村振兴战略，根据《中华人民共和国乡村振兴促进法》《中华人民共和国农产品质量安全法》《农药管理条例》《四川省粮食安全保障条例》等法律法规，结合雅安市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](雅安市绿色（有机）农产品基地保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列出基地保护、绿色产业和乡村振兴三项明示目的 -/
inductive BasePolicyGoal where
  | baseProtection | greenIndustry | ruralRevitalization | urbanTransit

def isExpressBasePurpose : BasePolicyGoal → Bool
  | .baseProtection | .greenIndustry | .ruralRevitalization => true
  | .urbanTransit => false

theorem greenIndustryIsExpressPurpose : isExpressBasePurpose .greenIndustry = true := rfl
example : isExpressBasePurpose .ruralRevitalization = true := rfl
example : isExpressBasePurpose .urbanTransit = false := rfl
```

</details>

> 第二十条　支持农民专业合作社引导其成员，在基地范围内推广优良品种，规范生产操作规程，提供农业投入品供应和使用、田间管理和品牌营销等服务，带动成员规模化经营和生产、加工、销售一体化发展。
> 鼓励基地农业生产主体成立绿色（有机）农产品行业协会，制定并推广行业规范，为协会会员提供信息和技术指导服务，督促会员依法从事生产活动，发挥行业自律作用。

[第 20 条 · 第二款的协会成立 · 查看 Lean 形式化](雅安市绿色（有机）农产品基地保护若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的协会成立。鼓励基地农业生产主体成立绿色（有机）农产品行业协会 -/
def associationFormationEncouraged (isBaseProducer isSpecifiedIndustryAssociation : Bool) : Bool :=
  isBaseProducer && isSpecifiedIndustryAssociation

theorem baseOperatorAssociationEncouraged (specified : Bool) :
    associationFormationEncouraged true specified = specified := rfl
example : associationFormationEncouraged true true = true := rfl
example : associationFormationEncouraged false true = false := rfl
```

</details>

> 第二十四条　违反规定造成基地生态环境损害的，市人民政府及其指定的部门或者机构有权请求赔偿义务人在合理期限内承担生态环境损害赔偿责任，法律规定的机关和有关组织可以依法提起公益诉讼。

[第 24 条 · 生态环境损害赔偿请求 · 查看 Lean 形式化](雅安市绿色（有机）农产品基地保护若干规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害赔偿请求。违规造成基地生态环境损害时，市政府及其指定部门或机构可以提出赔偿请求 -/
inductive CompensationClaimant where
  | cityGovernment | designatedDepartmentOrInstitution | other

def mayRequestBaseCompensation (violationCausedDamage : Bool) :
    CompensationClaimant → Bool
  | .cityGovernment | .designatedDepartmentOrInstitution => violationCausedDamage
  | .other => false

theorem eligibleCompensationClaimantRequired (damage : Bool) :
    mayRequestBaseCompensation damage .other = false := rfl
example : mayRequestBaseCompensation true .designatedDepartmentOrInstitution = true := rfl
example : mayRequestBaseCompensation false .cityGovernment = false := rfl
```

</details>

### [雅安市自然灾害应急避险若干规定](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff)

索引公布日 2022-12-06，施行日 2022-12-20。

> 第十二条　矿山、建筑施工单位和学校、医院、养老机构、旅游景区等人员密集场所经营管理单位，应当加强自然灾害应急避险培训和演练，加大对生产、经营或者管理区域的自然灾害隐患排查力度，主动采取措施消除隐患，无法消除的，及时向主管部门报告。
> 县（区）人民政府有关主管部门、乡（镇）人民政府和街道办事处应当加强对前款所述单位应急避险工作的督促、检查和指导。

[第 12 条 · 相关单位不能消除隐患时的报告条件 · 查看 Lean 形式化](雅安市自然灾害应急避险若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关单位不能消除隐患时的报告条件。对无法消除的隐患，应及时向主管部门报告。 -/
def reportRequired (coveredOperator hazardFound canRemove : Bool) : Bool :=
  coveredOperator && hazardFound && !canRemove

theorem unremovable_hazard_requires_report :
    reportRequired true true false = true := rfl

example : reportRequired true true false = true := rfl
example : reportRequired true true true = false := rfl
```

</details>

> 第十五条　自然灾害应急避险经费由市、县（区）人民政府予以保障。

[第 15 条 · 自然灾害应急避险的经费保障 · 查看 Lean 形式化](雅安市自然灾害应急避险若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然灾害应急避险的经费保障。经费由市人民政府、县（区）人民政府予以保障。 -/
inductive GovernmentLevel where
  | city
  | countyOrDistrict
  | township

def guaranteesResponseFunding : GovernmentLevel → Bool
  | .city | .countyOrDistrict => true
  | .township => false

theorem city_and_county_guarantee_funding :
    guaranteesResponseFunding .city = true ∧
    guaranteesResponseFunding .countyOrDistrict = true := ⟨rfl, rfl⟩

example : guaranteesResponseFunding .countyOrDistrict = true := rfl
example : guaranteesResponseFunding .township = false := rfl
```

</details>

> 第十七条　市、县（区）人民政府有关主管部门、乡（镇）人民政府、街道办事处和村（居）民委员会及其工作人员违反本规定，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。

[第 17 条 · 违规后有权机关对相关人员的处理 · 查看 Lean 形式化](雅安市自然灾害应急避险若干规定.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规后有权机关对相关人员的处理。所列主体违反规定时，由有权机关处理负有责任的领导人员和直接责任人员。 -/
def handlingRequired (coveredEntity violated responsibleLeader directlyResponsible : Bool) : Bool :=
  coveredEntity && violated && (responsibleLeader || directlyResponsible)

theorem both_responsibility_roles_are_subject_to_handling :
    handlingRequired true true true false = true ∧
    handlingRequired true true false true = true := ⟨rfl, rfl⟩

example : handlingRequired true true false true = true := rfl
example : handlingRequired true true false false = false := rfl
```

</details>

### [雅安市蒙顶山茶文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad)

索引公布日 2024-12-10，施行日 2025-03-01。

> 第十四条　市、县（区）人民政府应当加强对国家级非物质文化遗产“蒙山茶传统制作技艺”的传承和发展，积极传播和创新蒙顶甘露、蒙顶黄芽、蒙顶石花、蒙山毛峰和边茶等蒙顶山茶特色品种的手工制作技艺，支持制茶大师、非物质文化遗产代表性传承人建立工作室、非遗传习（培训）中心等，开展授徒、教学、交流等人才培养和传承、传播活动。

[第 14 条 · 对制茶技艺传承设施的支持 · 查看 Lean 形式化](雅安市蒙顶山茶文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对制茶技艺传承设施的支持。市、县（区）人民政府应支持制茶大师与非遗代表性传承人建立工作室、非遗传习（培训）中心等。 -/
inductive Facility where
  | studio
  | heritageTrainingCenter

def facilitySupportCovered (teaMaster representativeInheritor : Bool) : Option Facility → Bool
  | some _ => teaMaster || representativeInheritor
  | none => false

theorem listed_practitioners_receive_facility_support (facility : Facility) :
    facilitySupportCovered true false (some facility) = true ∧
    facilitySupportCovered false true (some facility) = true := ⟨rfl, rfl⟩

example : facilitySupportCovered false true (some .heritageTrainingCenter) = true := rfl
example : facilitySupportCovered false false (some .studio) = false := rfl
```

</details>

### [雅安市青衣江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第五十条　水电站未按照第四十九条规定进行整改的，市、县（区）人民政府水行政主管部门可以会同生态环境、电力主管部门将整改意见书面通知电网调度单位，电网调度单位应当配合进行生态调度。

[第 50 条 · 第五十条的书面整改通知权限与生态调度配合义务 · 查看 Lean 形式化](雅安市青衣江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十条的书面整改通知权限与生态调度配合义务。水电站未按第四十九条整改时，市、县（区）人民政府水行政主管部门可以会同生态环境、电力主管部门书面通知电网调度单位。电网调度单位应当配合进行生态调度。 -/
structure Article50Facts where
  failedArticle49Rectification : Bool
  competentWaterAuthority : Bool
  joinedEnvironmentalAuthority : Bool
  joinedElectricityAuthority : Bool
  writtenNoticeDeliveredToDispatcher : Bool

def mayIssueWrittenRectificationNotice (f : Article50Facts) : Bool :=
  f.failedArticle49Rectification && f.competentWaterAuthority &&
    f.joinedEnvironmentalAuthority && f.joinedElectricityAuthority

def mustCooperateInEcologicalDispatch (f : Article50Facts) : Bool :=
  mayIssueWrittenRectificationNotice f && f.writtenNoticeDeliveredToDispatcher

theorem no_cooperation_duty_without_written_notice (f : Article50Facts)
    (h : f.writtenNoticeDeliveredToDispatcher = false) :
    mustCooperateInEcologicalDispatch f = false := by
  simp [mustCooperateInEcologicalDispatch, h]

example : mustCooperateInEcologicalDispatch ⟨true, true, true, true, true⟩ = true := by
  decide

example : mustCooperateInEcologicalDispatch ⟨true, true, true, true, false⟩ = false := by
  decide

example : mayIssueWrittenRectificationNotice ⟨false, true, true, true, false⟩ = false := by
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [雅安市人民代表大会及其常务委员会立法条例](原文/雅安市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 主体许可行为](条文补录901.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 主体许可行为](条文补录901.lean#L25) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 听取职责核对](条文补录2801.lean#L13) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 书面方式](条文补录1201.lean#L13) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 20 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 21 条 · 条件许可行为](条文补录901.lean#L38) · [第 22 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 标准规范核对](条文补录1401.lean#L13) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L15) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 29 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L26) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 34 条 · 并列行为核对](条文补录2301.lean#L54) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 36 条 · 过半数](条文补录101.lean#L13) · [第 37 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 38 条 · 条件义务](条文补录401.lean#L28) · [第 39 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 44 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 45 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 48 条 · 阶段义务](条文补录501.lean#L15) · [第 49 条 · 报告报送要求](条文补录2401.lean#L11) · [50](雅安市人民代表大会及其常务委员会立法条例.lean#L13) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 52 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 53 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 54 条 · 可选决策程序](条文补录3101.lean#L82) · [第 55 条 · 可选决策程序](条文补录3101.lean#L96) · [第 56 条 · 可选办理方式](条文补录3101.lean#L110) · [第 57 条 · 日数余量](条文补录001.lean#L14) · [第 58 条 · 登记备案要求](条文补录2401.lean#L24) · [第 59 条 · 条件义务](条文补录401.lean#L54) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 61 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 63 条 · 条件义务](条文补录401.lean#L67) · [第 64 条 · 主体许可行为](条文补录901.lean#L51) · [第 65 条 · 报告报送要求](条文补录2401.lean#L37) · [第 66 条 · 日数余量](条文补录001.lean#L28) · [第 67 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L12) · [第 68 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 69 条 · 日数余量](条文补录001.lean#L42) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 71 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 72 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 73 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 74 条 · 决定审批主体](条文补录2201.lean#L12) · [第 75 条 · 何时开始施行](条文补录14201.lean#L14) |
| [雅安市农村生活垃圾分类处理若干规定](原文/雅安市农村生活垃圾分类处理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a) | 19 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [5](雅安市农村生活垃圾分类处理若干规定.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 并列主体的行为义务](条文补录13101.lean#L11) · [第 16 条 · 罚款区间](数值规则.lean#L11) · [17](雅安市农村生活垃圾分类处理若干规定.lean#L31) · [第 18 条 · 责任转致核对](条文补录3301.lean#L12) · [第 19 条 · 何时开始施行](条文补录14201.lean#L31) |
| [雅安市文明行为促进条例](原文/雅安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [4](雅安市文明行为促进条例.lean#L11) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L30) · [第 12 条 · 义务](行为规范001.lean#L34) · [第 13 条 · 义务](行为规范001.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L42) · [15](雅安市文明行为促进条例.lean#L29) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L46) · [23](雅安市文明行为促进条例.lean#L67) · [第 24 条 · 义务](行为规范001.lean#L50) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 27 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [30](雅安市文明行为促进条例.lean#L43) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L102) |
| [雅安市新村聚居点管理条例](原文/雅安市新村聚居点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](雅安市新村聚居点管理条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L57) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L61) · [第 8 条 · 决定审批主体](条文补录2201.lean#L25) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 主体许可行为](条文补录901.lean#L64) · [第 11 条 · 期限余量](数值规则.lean#L37) · [第 12 条 · 分项义务](条文补录301.lean#L71) · [第 13 条 · 任一情形](条文补录001.lean#L115) · [第 14 条 · 义务](行为规范001.lean#L65) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [16](雅安市新村聚居点管理条例.lean#L24) · [第 17 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 18 条 · 办理管理主体](条文补录2201.lean#L38) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 适用语境与履行义务](条文补录15004.lean#L11) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 24 条 · 禁止行为](条文补录001.lean#L132) · [第 25 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 规定要求核对](条文补录1401.lean#L39) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L69) · [第 34 条 · 办理管理主体](条文补录2201.lean#L51) · [第 35 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L73) · [第 37 条 · 周期办理](条文补录1201.lean#L26) · [第 38 条 · 义务](行为规范001.lean#L77) · [第 39 条 · 处理依据转引核对](条文补录15001.lean#L11) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 限期指令核对](条文补录2601.lean#L26) · [42](雅安市新村聚居点管理条例.lean#L41) · [第 43 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 44 条 · 何时开始施行](条文补录001.lean#L149) |
| [雅安市村级河（湖）长制条例](原文/雅安市村级河（湖）长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [3](雅安市村级河（湖）长制条例.lean#L11) · [第 4 条 · 鼓励事项](条文补录1501.lean#L68) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L28) · [8](雅安市村级河（湖）长制条例.lean#L29) · [第 9 条 · 公示公开要求](条文补录2401.lean#L50) · [第 10 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [11](雅安市村级河（湖）长制条例.lean#L70) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 18 条 · 报告报送要求](条文补录2401.lean#L63) · [第 19 条 · 义务](行为规范001.lean#L84) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 21 条 · 制定编制主体](条文补录2201.lean#L64) · [第 22 条 · 期限余量](数值规则.lean#L52) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 明确事项核对](条文补录3001.lean#L12) · [第 25 条 · 数量下限](条文补录101.lean#L26) · [第 26 条 · 制定文件](条文补录1601.lean#L38) · [第 27 条 · 及时办理](条文补录1201.lean#L39) · [28](雅安市村级河（湖）长制条例.lean#L45) · [第 29 条 · 何时开始施行](条文补录001.lean#L162) |
| [雅安市电动车停放充电消防安全管理若干规定](原文/雅安市电动车停放充电消防安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 分项禁止](条文补录301.lean#L111) · [7](雅安市电动车停放充电消防安全管理若干规定.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L91) · [第 10 条 · 义务](行为规范001.lean#L95) · [第 11 条 · 责任转致核对](条文补录3301.lean#L40) · [第 12 条 · 罚款区间](条文补录001.lean#L175) · [13](施行日期.lean#L1) |
| [雅安市绿色（有机）农产品基地保护若干规定](原文/雅安市绿色（有机）农产品基地保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f) | 26 | [1](雅安市绿色（有机）农产品基地保护若干规定.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 7 条 · 义务](行为规范001.lean#L102) · [第 8 条 · 适用语境与行使权利](条文补录15004.lean#L28) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 禁止行为](条文补录001.lean#L189) · [第 11 条 · 适用语境与履行义务](条文补录15004.lean#L45) · [第 12 条 · 义务](行为规范001.lean#L106) · [第 13 条 · 指定主体实际经办的核对](条文补录15003.lean#L10) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 16 条 · 义务](行为规范001.lean#L110) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 18 条 · 并列三项任务](条文补录1101.lean#L52) · [第 19 条 · 并列三项任务](条文补录1101.lean#L65) · [20](雅安市绿色（有机）农产品基地保护若干规定.lean#L27) · [第 21 条 · 并列三项任务](条文补录1101.lean#L78) · [第 22 条 · 责令事项核对](条文补录2601.lean#L40) · [第 23 条 · 责令事项核对](条文补录2601.lean#L54) · [24](雅安市绿色（有机）农产品基地保护若干规定.lean#L41) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 26 条 · 何时开始施行](条文补录001.lean#L206) |
| [雅安市自然灾害应急避险若干规定](原文/雅安市自然灾害应急避险若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L131) · [第 3 条 · 职责分工事项](条文补录801.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 及时办理](条文补录1201.lean#L52) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L117) · [12](雅安市自然灾害应急避险若干规定.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [15](雅安市自然灾害应急避险若干规定.lean#L26) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [17](雅安市自然灾害应急避险若干规定.lean#L47) · [第 18 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 19 条 · 何时开始施行](条文补录001.lean#L219) |
| [雅安市蒙顶山茶文化保护条例](原文/雅安市蒙顶山茶文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 7 条 · 报告报送要求](条文补录2401.lean#L76) · [第 8 条 · 会同办理](条文补录1201.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L128) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 层级履行核对](条文补录4701.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L132) · [14](雅安市蒙顶山茶文化保护条例.lean#L11) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 列举情形之一](条文补录301.lean#L149) · [第 17 条 · 禁止行为](条文补录001.lean#L232) · [第 18 条 · 并列三项任务](条文补录1101.lean#L104) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 并列两项任务](条文补录1101.lean#L117) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 义务](行为规范001.lean#L136) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 26 条 · 法律法规转致](条文补录1001.lean#L13) · [第 27 条 · 罚款区间](条文补录001.lean#L248) · [第 28 条 · 罚款区间](数值规则.lean#L66) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录001.lean#L263) |
| [雅安市青衣江流域水环境保护条例](原文/雅安市青衣江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 及时办理](条文补录1201.lean#L78) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 6 条 · 义务](行为规范001.lean#L143) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 并列义务](条文补录401.lean#L80) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 12 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 13 条 · 分项禁止](条文补录301.lean#L168) · [第 14 条 · 普遍禁止](条文补录701.lean#L40) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 16 条 · 数量下限](条文补录101.lean#L38) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 义务事项明示除外核对](条文补录15002.lean#L11) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 22 条 · 层级履行核对](条文补录4701.lean#L58) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L147) · [第 25 条 · 及时办理](条文补录1201.lean#L91) · [第 26 条 · 义务](行为规范001.lean#L151) · [第 27 条 · 条件禁止](条文补录401.lean#L93) · [第 28 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 31 条 · 鼓励事项](条文补录1501.lean#L152) · [第 32 条 · 并列两项任务](条文补录1101.lean#L130) · [第 33 条 · 义务](行为规范001.lean#L155) · [第 34 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 35 条 · 义务](行为规范001.lean#L159) · [第 36 条 · 层级职责核对](条文补录4701.lean#L73) · [第 37 条 · 鼓励事项](条文补录1501.lean#L166) · [第 38 条 · 义务](行为规范001.lean#L163) · [第 39 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 40 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 41 条 · 支持事项](条文补录1501.lean#L180) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 43 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 46 条 · 明确事项核对](条文补录3001.lean#L25) · [第 47 条 · 条件义务](条文补录401.lean#L106) · [第 48 条 · 办理程度核对](条文补录2501.lean#L39) · [第 49 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [50](雅安市青衣江流域水环境保护条例.lean#L11) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 52 条 · 义务](行为规范001.lean#L167) · [第 53 条 · 及时办理](条文补录1201.lean#L104) · [第 54 条 · 层级履行核对](条文补录4701.lean#L88) · [第 55 条 · 义务](行为规范001.lean#L171) · [第 56 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 57 条 · 罚款区间](条文补录001.lean#L276) · [第 58 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 59 条 · 罚款区间](条文补录001.lean#L290) · [第 60 条 · 罚款区间](数值规则.lean#L79) · [第 61 条 · 罚款区间](条文补录001.lean#L303) · [第 62 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 63 条 · 何时开始施行](条文补录14402.lean#L14) |
| [雅安市城区公共停车场管理若干规定](原文/雅安市城区公共停车场管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 6 条 · 组织活动](条文补录1701.lean#L25) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 12 条 · 任一情形](条文补录001.lean#L55) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 15 条 · 鼓励事项](条文补录1501.lean#L40) · [第 16 条 · 分项义务](条文补录301.lean#L14) · [第 17 条 · 分项义务](条文补录301.lean#L34) · [第 18 条 · 并列三项任务](条文补录1101.lean#L13) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 禁止行为](条文补录001.lean#L73) · [第 21 条 · 罚款区间](数值规则.lean#L24) · [第 22 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 23 条 · 何时开始施行](条文补录001.lean#L89) |
