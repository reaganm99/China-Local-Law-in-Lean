# 资阳市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 505 / 505 个可计条号，其中 494 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [资阳市中心城区山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　本条例所称山体，是指符合下列条件之一的低山和丘陵：
> （一）对城市生态屏障、景观统领、视线通廊起重要作用；
> （二）承载城市居民共同历史记忆；
> （三）具有防洪排涝、饮用水水源保护、生态修复、生态防护等功能；
> （四）具有其他特殊生态、经济、社会或者文化价值确需保护的。
> 山体保护，是对前款所列山体的地质地貌、自然生态、人文景观等进行保护和修复。

[第 3 条 · 纳入条例定义的山体 · 查看 Lean 形式化](资阳市中心城区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入条例定义的山体。山体须是低山或丘陵，同时符合四类条件至少一类。第四类须具有其他特殊价值且确需保护。 -/
def coveredHill (lowMountainOrHill landscape memory function specialValue needsProtection : Bool) : Bool :=
  lowMountainOrHill && (landscape || memory || function || (specialValue && needsProtection))

theorem specialValueAloneInsufficient (landform : Bool) :
    coveredHill landform false false false true false = false := by
  cases landform <;> rfl

example : coveredHill true false true false false false = true := rfl
example : coveredHill false true true true true true = false := rfl
```

</details>

> 第二十八条　修复治理责任人未予修复治理或者修复治理未达到规定要求的，由自然资源和规划主管部门责令限期修复治理，期满仍未达到规定要求的，由自然资源和规划主管部门代为修复治理，或者委托第三方修复治理，所需费用经第三方按社会公允原则评估认定后由责任人承担。
> 前款规定的修复治理费用包括制定、实施修复治理方案的费用，修复治理期间的监测、监管费用，修复治理完成后的验收费用、修复治理效果评估费用及其它修复治理所产生的费用。

[第 28 条 · 限期修复、代为修复和费用承担 · 查看 Lean 形式化](资阳市中心城区山体保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期修复、代为修复和费用承担。未修复或未达要求时责令限期修复，期满仍未达要求时可由机关或受托方代为履行。代为修复费用依第三方公允评估后由责任人承担。 -/
def orderRepair (repaired meetsRequirements : Bool) : Bool :=
  !(repaired && meetsRequirements)

def substituteRepair (deadlineExpired meetsRequirements : Bool) : Bool :=
  deadlineExpired && !meetsRequirements

def assignRepairCost (substituted fairlyAssessedByThirdParty : Bool) : Bool :=
  substituted && fairlyAssessedByThirdParty

theorem unassessedCostNotAssigned (substituted : Bool) :
    assignRepairCost substituted false = false := by
  cases substituted <;> rfl

example : orderRepair true false = true := rfl
example : substituteRepair false false = false := rfl
example : assignRepairCost true true = true := rfl
```

</details>

### [资阳市中心城区市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第四条　市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 4 条 · 市容环境卫生管理原则 · 查看 Lean 形式化](资阳市中心城区市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生管理原则。在管理原则层面检验统一领导、分级负责、属地管理、公众参与、社会监督。 -/
def followsManagementPrinciples
    (unifiedLeadership tieredResponsibility territorialManagement publicParticipation socialSupervision : Bool) :
    Bool :=
  socialSupervision && unifiedLeadership && tieredResponsibility &&
    territorialManagement && publicParticipation

theorem social_supervision_required (leadership responsibility territory participation : Bool) :
    followsManagementPrinciples leadership responsibility territory participation false = false := by
  rfl

example : followsManagementPrinciples true true true true true = true := by decide
example : followsManagementPrinciples true true true false true = false := by decide
```

</details>

> 第十七条　城市主、次干道临街建（构）筑物及设施所有权人或者管理人，应当按照城市容貌标准定期清洗或者粉刷、修饰建（构）筑物及设施外立面，出现破损、污渍的，及时整修、清洁。
> 违反前款规定，未及时整修、清洁的，责令限期改正；逾期未改正的，依法代为整修、清洁，费用由所有权人承担。

[第 17 条 · 逾期未改正后的代为整修或清洁 · 查看 Lean 形式化](资阳市中心城区市容和环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改正后的代为整修或清洁。以主次干道临街适用场景为前提，未及时整修或清洁且责令限期改正后仍逾期未改正的，进入依法代为履行及所有权人承担费用的程序。 -/
def ownerPaysForSubstituteWork
    (coveredFrontage timelyMaintenance correctionOrdered overdueUncorrected : Bool) : Bool :=
  overdueUncorrected && coveredFrontage && !timelyMaintenance && correctionOrdered

theorem no_substitute_work_before_deadline_default (covered timely ordered : Bool) :
    ownerPaysForSubstituteWork covered timely ordered false = false := by
  rfl

example : ownerPaysForSubstituteWork true false true true = true := by decide
example : ownerPaysForSubstituteWork true false false true = false := by decide
```

</details>

> 第四十二条　本条例所称的主、次干道的范围，由市人民政府按照城市道路标准划定并公告。

[第 42 条 · 主次干道范围划定和公告 · 查看 Lean 形式化](资阳市中心城区市容和环境卫生管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主次干道范围划定和公告。由市人民政府按照城市道路标准划定范围并公告。 -/
def roadDesignationComplete (designatedByCityGovernment followsRoadStandards announced : Bool) : Bool :=
  announced && designatedByCityGovernment && followsRoadStandards

theorem road_designation_requires_announcement (city standard : Bool) :
    roadDesignationComplete city standard false = false := by
  rfl

example : roadDesignationComplete true true true = true := by decide
example : roadDesignationComplete true false true = false := by decide
```

</details>

### [资阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6)

按索引 2025-04-08 公布版本，2025-04-08 施行。

> 第十九条　市人民代表大会常务委员会通过年度立法计划的形式统筹安排立法工作。

[第 19 条 · 全文 · 查看 Lean 形式化](资阳市人民代表大会及其常务委员会立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市人大常委会通过年度立法计划统筹立法工作。 -/
def annualLegislativeCoordination19 (cityStandingCommittee coordinatesLegislativeWork annualLegislativePlan : Bool) : Bool := cityStandingCommittee && coordinatesLegislativeWork && annualLegislativePlan
theorem annualLegislativeCoordination19Positive : annualLegislativeCoordination19 true true true = true := rfl
example : annualLegislativeCoordination19 true true true = true := rfl
example : annualLegislativeCoordination19 true true false = false := rfl
```

</details>

> 第六十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及起草、修改说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 60 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](资阳市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [资阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174)

索引公布日 2023-08-03，施行日 2023-09-01。

> 第四十三条　市、县（区）人民政府依托“互联网＋监管”系统，推进各部门监管业务协同开展，推行远程监管、移动监管、预警防控等非现场监管，加强监管信息的归集、共享和应用，为开展“双随机一公开”监管、重点监管、信用监管、协同监管等提供支撑，实现事前、事中、事后监管相结合，防范化解苗头性和跨行业、跨区域风险。

[第 43 条 · 市、县（区）人民政府的监管信息职责 · 查看 Lean 形式化](资阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府的监管信息职责。市、县（区）人民政府依托互联网＋监管系统，推进部门监管业务协同，加强监管信息归集、共享和应用，为本条所列监管工作提供支撑。模型限于信息职责。 -/
structure RegulatoryInformationDuties where
  collection : Bool
  sharing : Bool
  application : Bool

def regulatoryInformationDutiesComplete (duties : RegulatoryInformationDuties) : Bool :=
  duties.collection && duties.sharing && duties.application

theorem informationDutiesRequireAllThree (duties : RegulatoryInformationDuties) :
    regulatoryInformationDutiesComplete duties = true ↔
      duties.collection = true ∧ duties.sharing = true ∧ duties.application = true := by
  simp [regulatoryInformationDutiesComplete, Bool.and_eq_true, and_assoc]

example : regulatoryInformationDutiesComplete ⟨true, true, true⟩ = true := by decide
example : regulatoryInformationDutiesComplete ⟨true, false, true⟩ = false := by decide
```

</details>

> 第五十一条　公民、法人、其他组织认为地方性法规、规章、规范性文件的内容、程序存在违背国家优化营商环境决策部署、违反法律、法规规定或者明显不适当情形的，有权依法提出书面审查建议，由有关机关依法处理并告知结果。

[第 51 条 · 提出书面审查建议的主体、对象、理由及处理告知职责 · 查看 Lean 形式化](资阳市优化营商环境条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出书面审查建议的主体、对象、理由及处理告知职责。公民、法人、其他组织认为所列文件内容或程序存在任一种明示情形，有权依法提出书面审查建议，由有关机关依法处理并告知结果。理由表示建议人的判断。 -/
inductive ReviewApplicant where
  | citizen
  | legalPerson
  | otherOrganization

inductive ReviewInstrument where
  | localRegulation
  | rule
  | normativeDocument

structure BusinessEnvironmentReviewSuggestion where
  applicant : ReviewApplicant
  instrument : ReviewInstrument
  written : Bool
  allegesConflictWithNationalPolicy : Bool
  allegesViolationOfLawOrRegulation : Bool
  allegesManifestInappropriateness : Bool

def fallsWithinReviewSuggestionRule (suggestion : BusinessEnvironmentReviewSuggestion) : Bool :=
  suggestion.written &&
    (suggestion.allegesConflictWithNationalPolicy ||
      suggestion.allegesViolationOfLawOrRegulation ||
      suggestion.allegesManifestInappropriateness)

def reviewAgencyDutyDischarged (suggestion : BusinessEnvironmentReviewSuggestion)
    (lawfullyHandled resultNotified : Bool) : Bool :=
  !fallsWithinReviewSuggestionRule suggestion || (lawfullyHandled && resultNotified)

theorem reviewSuggestionRequiresHandlingAndNotice
    (suggestion : BusinessEnvironmentReviewSuggestion)
    (applicable : fallsWithinReviewSuggestionRule suggestion = true)
    (lawfullyHandled resultNotified : Bool) :
    reviewAgencyDutyDischarged suggestion lawfullyHandled resultNotified = true ↔
      lawfullyHandled = true ∧ resultNotified = true := by
  simp [reviewAgencyDutyDischarged, applicable, Bool.and_eq_true]

example : reviewAgencyDutyDischarged
    ⟨.citizen, .rule, true, false, true, false⟩ true true = true := by decide
example : reviewAgencyDutyDischarged
    ⟨.legalPerson, .normativeDocument, true, false, false, true⟩ true false = false := by decide
example : fallsWithinReviewSuggestionRule
    ⟨.otherOrganization, .localRegulation, false, true, false, false⟩ = false := by decide
```

</details>

### [资阳市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f)

索引公布日 2024-07-31，施行日 2024-10-01。

> 第二十一条　市场开办者应当履行下列管理服务责任：
> （一）与场内经营者签订协议，明确双方权利义务，并建立场内经营者信息档案；
> （二）建立经营秩序、环境保护、市容卫生、食品安全、公共安全、信用分类等管理制度，配备相应的食品安全、治安保卫、环境卫生等工作人员；
> （三）在市场显著位置公示市场开办者及其管理人员基本信息、服务项目和收费标准、市场管理制度、食品安全信息、投诉举报电话等；
> （四）在市场显著位置设置公用计量器具，并定期检定合格；
> （五）按照产品种类合理设置交易区，设置分区标识，实行生熟、干湿分区销售；
> （六）查验并留存食用农产品的合格证明、购货凭证等，对无合格证明或者购货凭证的食用农产品进行抽样检验或者快速检测合格后方可入场销售，但自产食用农产品除外；
> （七）设置食品从业人员健康检查、食品安全培训、不合格产品处置台账；
> （八）设置鼠、蚊、蝇、蟑螂等病媒生物预防控制设施，确保市场病媒生物密度控制在国家规定的范围内；
> （九）设置符合标准的垃圾分类收集容器，及时清除污水、垃圾和废弃物，定期清掏污水管网，对农贸市场公共厕所进行保洁，保持农贸市场环境卫生整洁；
> （十）制止占用公共区域经营、违规停放车辆等行为，保持通道畅通；
> （十一）配置符合消防技术标准和规范的消防设施、器材，设置消防安全标志标识，安装符合技术标准的视频监控等安防设备并确保正常运行；
> （十二）制定公共安全应急救援预案，定期开展应急培训演练和安全隐患排查，及时处置消除安全隐患；
> （十三）加强市场内设施设备维护，保持设施设备完好；
> （十四）法律、法规规定的其他责任。

[第 21 条 · 场内经营者协议及信息档案 · 查看 Lean 形式化](资阳市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内经营者协议及信息档案。市场开办者应当签订明确双方权利义务的协议，并建立场内经营者信息档案。 -/
def vendorDocumentationComplete (signed specifiesRightsAndDuties hasVendorRecords : Bool) : Bool :=
  hasVendorRecords && signed && specifiesRightsAndDuties

theorem vendor_records_still_required :
    vendorDocumentationComplete true true false = false := by
  rfl

example : vendorDocumentationComplete true true true = true := by decide
example : vendorDocumentationComplete true false true = false := by decide
```

</details>

### [资阳市城区机动车停车条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2)

索引公布日 2020-10-14，施行日 2021-03-01。

> 第三条　机动车停车管理遵循统筹规划、同步建设、规范使用、基层协同、公众参与的原则。

[第 3 条 · 机动车停车管理原则 · 查看 Lean 形式化](资阳市城区机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车停车管理原则。用五项原则是否均获体现来检查停车管理方案。 -/
def parkingPrinciples (coordinated concurrent regulated grassroots publicParticipation : Bool) : Bool :=
  (coordinated && concurrent && regulated && grassroots) && publicParticipation

theorem publicParticipationRequired (a b c d : Bool) :
    parkingPrinciples a b c d false = false := by
  unfold parkingPrinciples
  simp

example : parkingPrinciples true true true true true = true := rfl
example : parkingPrinciples true true false true true = false := rfl
```

</details>

> 第二十五条　下列情形，免收机动车停车费：
> （一）消防车、救护车、应急抢险车、军警车辆、执行公务的制式行政执法车辆、城市管理作业车使用道路临时停车泊位的；
> （二）机动车在实施政府定价或者政府指导价的机动车停车设施停放时间不超过15分钟的；
> （三）法律法规规定的其他情形。

[第 25 条 · 停车费免收条件 · 查看 Lean 形式化](资阳市城区机动车停车条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车费免收条件。法定所列车辆使用道路临时泊位、实行政府定价或指导价设施内停放不超过十五分钟、其他法定情形，任一项满足即免收。 -/
def feeExempt (listedVehicle temporaryRoadSpace governmentRate otherLegalGround : Bool)
    (minutes : Nat) : Bool :=
  (listedVehicle && temporaryRoadSpace) || (governmentRate && decide (minutes ≤ 15)) || otherLegalGround

theorem fifteenMinutesExempt : feeExempt false false true false 15 = true := rfl

example : feeExempt false false true false 16 = false := rfl
example : feeExempt true true false false 16 = true := rfl
example : feeExempt true false false false 16 = false := rfl
```

</details>

### [资阳市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　大气污染防治坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治，强化多污染物控制协同、区域治理协同，加强全过程监督管理，实现减污降碳协同增效，改善生态环境质量，保障公众健康。

[第 3 条 · 防治方针和治理要求 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治方针和治理要求。将精准、科学、依法治污与所列治理、协同及全程监管要求作为方案核查输入。 -/
structure Policy where
  precise : Bool
  scientific : Bool
  lawful : Bool
  coordinatedPlanning : Bool
  preventionAtSource : Bool
  classifiedManagement : Bool
  socialParticipation : Bool
  acrossPollutants : Bool
  acrossRegions : Bool
  fullProcess : Bool

def followsPolicy (p : Policy) : Bool :=
  (p.precise && p.scientific && p.lawful && p.coordinatedPlanning &&
    p.preventionAtSource && p.classifiedManagement && p.socialParticipation &&
    p.acrossPollutants && p.acrossRegions) && p.fullProcess

theorem lackingFullProcessFails (p : Policy) (h : p.fullProcess = false) :
    followsPolicy p = false := by
  simp [followsPolicy, h]

example : followsPolicy ⟨true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : followsPolicy ⟨true,true,false,true,true,true,true,true,true,true⟩ = false := rfl
```

</details>

> 第十三条　经济和信息化、公安、自然资源和规划、生态环境、住房和城乡建设、交通运输、水务、城管行政执法等部门在各自职责范围内对扬尘污染防治实施监督管理，具体办法由市人民政府另行制定。

[第 13 条 · 扬尘污染防治监管分工 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治监管分工。所列部门须在职责范围内监督扬尘污染防治，市政府另行制定具体办法。 -/
def dustOversight (listedDepartment withinRemit : Bool) : Bool :=
  listedDepartment && withinRemit

theorem outsideRemitExcluded (d : Bool) : dustOversight d false = false := by
  cases d <;> rfl

example : dustOversight true true = true := rfl
example : dustOversight false true = false := rfl
```

</details>

> 第二十一条　机动车应当按照规定进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记注册。

[第 21 条 · 排放检验与机动车登记 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放检验与机动车登记。排放检验不合格触发公安交通管理部门不予办理登记注册的规则。 -/
inductive Inspection where
  | passed | failed | pending

def blocksRegistrationOnEmissionGround : Inspection → Bool
  | .failed => true
  | _ => false

theorem failedInspectionBlocks : blocksRegistrationOnEmissionGround .failed = true := rfl

example : blocksRegistrationOnEmissionGround .passed = false := rfl
example : blocksRegistrationOnEmissionGround .pending = false := rfl
```

</details>

> 第二十三条　在不影响正常通行、使用的情况下，生态环境部门和其他负有大气污染防治监督管理职责的部门根据各自职责范围，可以通过现场检查监测、遥感监测、摄像拍照等方式，对在用机动车船和非道路移动机械的大气污染物排放状况进行监督抽测。

[第 23 条 · 在用车辆船舶机械排放抽测 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用车辆船舶机械排放抽测。具有监管职责的部门在职责范围内对适用的在用设备进行监督抽测，且不得影响正常通行或使用。 -/
def emissionSampling (competent withinRemit coveredInUse normalPassage normalUse : Bool) : Bool :=
  competent && withinRemit && coveredInUse && normalPassage && normalUse

theorem disruptedPassageExcludesTesting (c r v u : Bool) :
    emissionSampling c r v false u = false := by
  simp [emissionSampling]

example : emissionSampling true true true true true = true := rfl
example : emissionSampling true true true true false = false := rfl
```

</details>

> 第三十三条　运输矿石、矿渣、煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆，应当采取下列措施防治扬尘污染：
> （一）出场前对车身及车轮进行清理，车辆经除泥、冲洗干净后方可上路行驶，并保持车容整洁；
> （二）上路行驶应当采取密闭、覆盖等措施，不得泄漏遗撒和违规倾倒；
> （三）法律法规规定的其他措施。
> 前款车辆在建成区内通行，应当按照公安机关规定的时间和路线行驶。

[第 33 条 · 散装、流体物料运输防扬尘 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装、流体物料运输防扬尘。车辆须在出场前清洁并保持整洁，行驶时密闭或覆盖及防止泄漏遗撒和违规倾倒，并遵守其他法定措施。在建成区另须遵守指定时段及路线。 -/
def transportCompliance (clean tidy enclosedOrCovered noSpill noImproperDump otherMeasures
    builtUpArea prescribedTime prescribedRoute : Bool) : Bool :=
  (clean && tidy && enclosedOrCovered && noSpill && noImproperDump && otherMeasures) &&
    (!builtUpArea || (prescribedTime && prescribedRoute))

theorem builtUpAreaRequiresRoute (a b c d e f t : Bool) :
    transportCompliance a b c d e f true t false = false := by
  simp [transportCompliance]

example : transportCompliance true true true true true true false false false = true := rfl
example : transportCompliance true true true true true true true false true = false := rfl
```

</details>

> 第四十条　建筑装饰装修行业推广使用符合中国环境标志认证的涂料，减少挥发性有机物排放。
> 民用建筑的内墙外墙涂料推广使用水性涂料，家庭装修倡导使用水性涂料。

[第 40 条 · 涂料推广与倡导 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涂料推广与倡导。建筑装饰装修行业推广中国环境标志认证涂料，民用建筑内外墙和家庭装修分别推广或倡导水性涂料。 -/
inductive CoatingUse where
  | civilWall | householdRenovation | other

inductive WaterCoatingPolicy where
  | promotion | advocacy | none
  deriving DecidableEq

def waterCoatingPolicy : CoatingUse → WaterCoatingPolicy
  | .civilWall => .promotion
  | .householdRenovation => .advocacy
  | .other => .none

def promotesCertifiedCoating (buildingDecoration certified : Bool) : Bool :=
  buildingDecoration && certified

theorem householdWaterCoatingAdvocated :
    waterCoatingPolicy .householdRenovation = .advocacy := rfl

example : waterCoatingPolicy .civilWall = .promotion := rfl
example : promotesCertifiedCoating true true = true := rfl
example : promotesCertifiedCoating true false = false := rfl
```

</details>

> 第四十四条　新建、改建、扩建洗染店的，应当使用具有净化回收干洗溶剂功能的全封闭式干洗机。
> 逐步淘汰开启式干洗机。现有洗染店使用开启式干洗机的，应当进行改装，增加压缩机制冷回收系统，强制回收干洗溶剂；使用开启式石油衍生溶剂干洗机和烘干机的，需配备防火、防爆的安全装置。

[第 44 条 · 洗染店设备纳入要求 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 洗染店设备纳入要求。新建、改建、扩建洗染店须使用兼具全封闭与干洗溶剂净化回收功能的设备。此处限于第一款的设备合规分类。 -/
inductive Project where
  | newStore | renovation | expansion | existingUnchanged

def newEquipmentCompliance (project : Project) (sealed recovery : Bool) : Bool :=
  match project with
  | .existingUnchanged => true
  | _ => sealed && recovery

theorem sealedWithoutRecoveryInsufficient :
    newEquipmentCompliance .newStore true false = false := rfl

example : newEquipmentCompliance .expansion true true = true := rfl
example : newEquipmentCompliance .renovation false true = false := rfl
```

</details>

> 第五十七条　本条例自2021年12月1日起施行。

[第 57 条 · 条文所载施行日期 · 查看 Lean 形式化](资阳市大气污染防治条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所载施行日期。使用有效公历日期的年月日整数编码，按本条原文判断是否达到2021年12月1日。 -/
def onOrAfterCommencement (calendarDate : Nat) : Bool :=
  decide (20211201 ≤ calendarDate)

theorem commencementBoundary :
    onOrAfterCommencement 20211201 = true ∧ onOrAfterCommencement 20211130 = false :=
  ⟨rfl, rfl⟩

example : onOrAfterCommencement 20211201 = true := rfl
example : onOrAfterCommencement 20211130 = false := rfl
```

</details>

### [资阳市安岳石刻保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d)

索引公布日 2018-12-18，施行日 2019-02-01。

> 第二条　本条例适用于安岳石刻的保护、管理、研究和合理利用。\
> 本条例所称安岳石刻，是指安岳县行政区域内县级以上文物保护单位中的石刻文物及其附属文物。

[第 2 条 · 安岳石刻的适用范围 · 查看 Lean 形式化](资阳市安岳石刻保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安岳石刻的适用范围。安岳县内且属县级以上文物保护单位的石刻及附属文物纳入定义，并且活动须属保护、管理、研究或合理利用。 -/
inductive Activity where
  | protection | management | research | reasonableUse | other

def covered (inCounty protectedUnit carvingOrAccessory : Bool) (activity : Activity) : Bool :=
  inCounty && protectedUnit && carvingOrAccessory &&
    (match activity with
     | .other => false
     | _ => true)

theorem outOfCountyExcluded (u k : Bool) (a : Activity) :
    covered false u k a = false := rfl

example : covered true true true .research = true := rfl
example : covered true false true .management = false := rfl
```

</details>

> 第二十六条　安岳县人民政府文物、旅游等主管部门应当科学核定安岳石刻景区的游客承载量，制定突发事件应急预案和旅游旺季游客疏导方案，保证文物安全和游客安全。

[第 26 条 · 景区游客承载量核定 · 查看 Lean 形式化](资阳市安岳石刻保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区游客承载量核定。县级文物、旅游等主管部门对安岳石刻景区负有科学核定游客承载量的职责。本模型限于该项行政职责。 -/
def capacityDuty (countyCompetentDepartment anyueScenicArea : Bool) : Bool :=
  countyCompetentDepartment && anyueScenicArea

theorem outsideScenicAreaNoCapacityDuty (d : Bool) : capacityDuty d false = false := by
  cases d <;> rfl

example : capacityDuty true true = true := rfl
example : capacityDuty false true = false := rfl
```

</details>

### [资阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十一条　市、县（区）精神文明建设委员会办事机构指导有关部门建立文明行为记录制度，对见义勇为、志愿服务、慈善公益等文明行为信息和受到行政处罚的不文明行为信息进行记录，按照有关法律法规的规定加强文明行为信息的使用。

[第 21 条 · 文明行为记录制度指导职责和明示记录范围 · 查看 Lean 形式化](资阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为记录制度指导职责和明示记录范围。市、县（区）精神文明建设委员会办事机构指导有关部门建立记录制度，记录明示的文明行为信息和受到行政处罚的不文明行为信息，并依法加强信息使用。文明行为例示非穷尽。 -/
inductive ConductInformation where
  | courageousAction
  | volunteerService
  | charitableActivity
  | otherCivilConduct
  | uncivilConduct (administrativePenalty : Bool)

def inConductRecordScope : ConductInformation → Bool
  | .uncivilConduct administrativePenalty => administrativePenalty
  | _ => true

theorem uncivilRecordRequiresAdministrativePenalty (penalty : Bool) :
    inConductRecordScope (.uncivilConduct penalty) = true ↔ penalty = true := by
  rfl

example : inConductRecordScope .volunteerService = true := by decide
example : inConductRecordScope (.uncivilConduct false) = false := by decide
```

</details>

### [资阳市村级河湖长制条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3)

索引公布日 2026-06-02，施行日 2026-09-01。

> 第三条　资阳市行政区域内全面设立村级河湖长，负责开展责任河湖的日常巡查、保护宣传、信息收集、问题处理、监督责任单位、参与联合巡河等工作。

[第 3 条 · 村级河湖长设立与巡查 · 查看 Lean 形式化](资阳市村级河湖长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级河湖长设立与巡查。资阳市行政区域内应设立村级河湖长并开展责任河湖日常巡查。 -/
def villagePatrolCompliant (inZiyang appointed patrols : Bool) : Bool :=
  !inZiyang || (appointed && patrols)

theorem unappointed_fails_patrol_requirement (patrols : Bool) :
    villagePatrolCompliant true false patrols = false := by
  rfl

example : villagePatrolCompliant true true true = true := by decide
example : villagePatrolCompliant true true false = false := by decide
```

</details>

> 第十四条　村级河湖长对发现或者收集的河湖管理保护问题，能够处理的及时处理；不能处理的，及时向上级河湖长、河长制办公室或者相关部门报告，并协助处理。

[第 14 条 · 无法自行处理问题的报告与协助 · 查看 Lean 形式化](资阳市村级河湖长制条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无法自行处理问题的报告与协助。发现或者收集的问题不能处理时，应及时向任一列明主体报告并协助处理。 -/
inductive RiverIssueRecipient where
  | superiorChief | riverChiefOffice | relevantDepartment

def riverIssueHandled (identified canHandle timelyHandled : Bool)
    (timelyReport : Option RiverIssueRecipient) (assisted : Bool) : Bool :=
  if !identified then true
  else if canHandle then timelyHandled
  else timelyReport.isSome && assisted

theorem assistance_required_for_referred_issue (recipient : RiverIssueRecipient) :
    riverIssueHandled true false false (some recipient) false = false := by
  rfl

example : riverIssueHandled true false false (some .riverChiefOffice) true = true := by decide
example : riverIssueHandled true false false none true = false := by decide
```

</details>

> 第二十三条　本条例自2026年9月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [资阳市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd)

索引公布日 2022-10-10，施行日 2023-01-01。

> 第十一条　首次业主大会筹备组一般由业主代表和街道办事处（乡镇人民政府）、社区（村）党组织、居（村）民委员会、辖区公安派出所、建设单位代表组成。筹备组人数应当为单数，其中业主代表人数不低于筹备组总人数的二分之一。
> 筹备组中的业主代表由街道办事处（乡镇人民政府）根据业主自荐或者推荐确定，并在物业服务区域显著位置公示。筹备组组长由街道办事处（乡镇人民政府）、居（村）民委员会代表担任。
> 建设单位注销、明确放弃参加或者在规定时间未派人参加筹备组的，不影响筹备组的成立。

[第 11 条 · 首次业主大会筹备组人数条件 · 查看 Lean 形式化](资阳市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次业主大会筹备组人数条件。筹备组总人数须为单数，且业主代表至少占一半。 -/
def validPreparatoryGroupCounts (members owners : Nat) : Bool :=
  decide (members % 2 = 1) && decide (2 * owners >= members) && decide (owners <= members)

theorem even_preparatory_group_fails (members owners : Nat) (even : members % 2 = 0) :
    validPreparatoryGroupCounts members owners = false := by
  simp [validPreparatoryGroupCounts, even]

example : validPreparatoryGroupCounts 7 4 = true := by decide
example : validPreparatoryGroupCounts 7 3 = false := by decide
example : validPreparatoryGroupCounts 6 3 = false := by decide
```

</details>

> 第三十七条　物业服务区域内禁止下列行为：
> （一）房屋装饰装修损害房屋承重结构、主体结构，违规安装影响城市容貌的防护窗、雨棚、空调外机、排烟管道等；
> （二）违法建设建（构）筑物，私自开挖、扩建地下室等；
> （三）侵占、损坏楼道、公共园林绿地、共用屋顶、燃气管道等物业共有部分、共用设施设备或者擅自移动共用设施设备；
> （四）擅自改变住宅、车库、绿地或者其他附属设施的规划用途、使用性质，破坏防水结构，将不具备防水条件的房间或者阳台改造为卫生间、厨房；
> （五）随意堆放、倾倒垃圾、杂物；
> （六）堆放易燃、易爆、剧毒、放射性、腐蚀性物品，排放有毒、有害、异味物质；
> （七）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距，占用、堵塞、封闭避难层、疏散通道、消防车通道和安全出口；
> （八）超过规定标准排放油烟、噪声或者产生振动等影响居民生活的行为；
> （九）违反规定在公共门厅、疏散走道、楼梯间、安全出口等处停放车辆，用电梯轿厢运载电动自行车；
> （十）违规私拉电线、电缆为机动车、非机动车充电或者入户充电；
> （十一）从建（构）筑物中抛掷物品；
> （十二）违反规定饲养动物，种植有毒有害植物；
> （十三）擅自在建（构）筑物外立面涂写、刻画或者悬挂、张贴广告等宣传品；
> （十四）擅自在住宅内开设餐饮、娱乐、生产、办公、仓储等经营性场馆；
> （十五）擅自建设、接驳给排水系统；
> （十六）侵占、毁坏电梯及其安全附件、安全保护装置、警示标志等相关设施设备；
> （十七）法律法规以及管理规约禁止的其他行为。
> 有前款行为的，物业服务人、业主委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关部门，有关部门应当依法处理。

[第 37 条 · 劝阻制止无效后的报告程序 · 查看 Lean 形式化](资阳市物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻制止无效后的报告程序。以已经发生本条禁止行为为前提，劝阻、制止无效时物业服务人和业主委员会应当及时报告有关部门。 -/
def propertyReportRequired (prohibitedConduct interventionFailed : Bool) : Bool :=
  prohibitedConduct && interventionFailed

theorem failed_intervention_requires_report :
    propertyReportRequired true true = true := by
  rfl

example : propertyReportRequired true true = true := by decide
example : propertyReportRequired true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [资阳市中心城区山体保护条例](原文/资阳市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](资阳市中心城区山体保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L54) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 任一情形](条文补录001.lean#L14) · [第 15 条 · 期间履责分支核对](条文补录3701.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 禁止行为](条文补录001.lean#L31) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 20 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 21 条 · 并列两项任务](条文补录1101.lean#L26) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 义务](行为规范001.lean#L58) · [第 24 条 · 阶段禁止](条文补录501.lean#L28) · [第 25 条 · 责任转致核对](条文补录3301.lean#L12) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 27 条 · 限期指令核对](条文补录2601.lean#L12) · [28](资阳市中心城区山体保护条例.lean#L31) · [第 29 条 · 何时开始施行](条文补录14201.lean#L14) |
| [资阳市中心城区市容和环境卫生管理条例](原文/资阳市中心城区市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](资阳市中心城区市容和环境卫生管理条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L65) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 罚款区间](条文补录001.lean#L52) · [第 14 条 · 罚款区间](数值规则.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [17](资阳市中心城区市容和环境卫生管理条例.lean#L29) · [第 18 条 · 组织实施主体](条文补录2201.lean#L25) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 分项义务](条文补录301.lean#L14) · [第 21 条 · 罚款区间](条文补录001.lean#L70) · [第 22 条 · 罚款区间](条文补录001.lean#L94) · [第 23 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L69) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 分项义务](条文补录301.lean#L34) · [第 27 条 · 罚款区间](条文补录001.lean#L108) · [第 28 条 · 罚款区间](条文补录001.lean#L124) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 30 条 · 义务](行为规范001.lean#L73) · [第 31 条 · 办理程度核对](条文补录2501.lean#L13) · [第 32 条 · 普遍禁止](条文补录701.lean#L27) · [第 33 条 · 禁止行为](条文补录001.lean#L139) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 35 条 · 并列行为核对](条文补录2301.lean#L12) · [第 36 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 37 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [42](资阳市中心城区市容和环境卫生管理条例.lean#L46) · [第 43 条 · 何时开始施行](条文补录14401.lean#L14) |
| [资阳市人民代表大会及其常务委员会立法条例](原文/资阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 12 条 · 并列两项任务](条文补录1101.lean#L39) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 直接负责事项](条文补录801.lean#L41) · [第 16 条 · 主体许可行为](条文补录901.lean#L25) · [第 17 条 · 明示途径核对](条文补录2701.lean#L12) · [第 18 条 · 阶段义务](条文补录501.lean#L41) · [19](资阳市人民代表大会及其常务委员会立法条例.lean#L44) · [第 20 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 21 条 · 办理程度核对](条文补录2501.lean#L26) · [第 22 条 · 听取职责核对](条文补录2801.lean#L26) · [第 23 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 25 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 26 条 · 义务](行为规范001.lean#L80) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 29 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 31 条 · 条件义务](条文补录401.lean#L28) · [第 32 条 · 数量下限](条文补录101.lean#L27) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 38 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 39 条 · 派员职责核对](条文补录2801.lean#L39) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 42 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 44 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 45 条 · 过半数](条文补录101.lean#L40) · [第 46 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 47 条 · 条件义务](条文补录401.lean#L54) · [第 48 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 49 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 50 条 · 阶段义务](条文补录501.lean#L54) · [第 51 条 · 明确事项核对](条文补录3001.lean#L12) · [第 52 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 53 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 54 条 · 派员职责核对](条文补录2801.lean#L52) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 56 条 · 条件义务](条文补录401.lean#L67) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 58 条 · 阶段义务](条文补录501.lean#L67) · [第 59 条 · 报告报送要求](条文补录2401.lean#L11) · [60](资阳市人民代表大会及其常务委员会立法条例.lean#L13) · [第 61 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 62 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 63 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 64 条 · 可选决策程序](条文补录3101.lean#L54) · [第 65 条 · 过半数](条文补录101.lean#L53) · [第 66 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 67 条 · 可选办理方式](条文补录3101.lean#L68) · [第 68 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 69 条 · 日数余量](条文补录001.lean#L163) · [第 70 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 71 条 · 条件义务](条文补录401.lean#L80) · [第 72 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 73 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 74 条 · 条件义务](条文补录401.lean#L93) · [第 75 条 · 主体许可行为](条文补录901.lean#L38) · [第 76 条 · 条件许可行为](条文补录901.lean#L51) · [第 77 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 78 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 79 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 80 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 81 条 · 何时开始施行](条文补录14201.lean#L28) |
| [资阳市优化营商环境条例](原文/资阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L87) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 办理程度核对](条文补录2501.lean#L39) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 12 条 · 分项禁止](条文补录301.lean#L54) · [第 13 条 · 清单许可适用](条文补录2001.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L91) · [第 15 条 · 条件权利行使](条文补录901.lean#L64) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L95) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L99) · [第 22 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 27 条 · 层级履行核对](条文补录4701.lean#L43) · [第 28 条 · 可选行为记录](条文补录9901.lean#L31) · [第 29 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 30 条 · 并列义务](条文补录401.lean#L106) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 32 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 33 条 · 义务](行为规范001.lean#L103) · [第 34 条 · 同句分段核对禁止与义务](条文补录13001.lean#L12) · [第 35 条 · 层级履行核对](条文补录4701.lean#L58) · [第 36 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 37 条 · 及时办理](条文补录1201.lean#L13) · [第 38 条 · 并列义务](条文补录401.lean#L119) · [第 39 条 · 并列五项任务](条文补录1101.lean#L52) · [第 40 条 · 周期办理](条文补录1201.lean#L26) · [第 41 条 · 层级履行核对](条文补录4701.lean#L73) · [第 42 条 · 义务](行为规范001.lean#L107) · [43](资阳市优化营商环境条例.lean#L11) · [第 44 条 · 并列四项任务](条文补录1101.lean#L65) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 47 条 · 职责分工事项](条文补录801.lean#L56) · [第 48 条 · 支持职责核对](条文补录2801.lean#L65) · [第 49 条 · 加强工作](条文补录1701.lean#L25) · [第 50 条 · 加强工作](条文补录1701.lean#L38) · [51](资阳市优化营商环境条例.lean#L32) · [第 52 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 53 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 54 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 56 条 · 法律法规转致](条文补录1001.lean#L26) · [第 57 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 58 条 · 何时开始施行](条文补录001.lean#L176) |
| [资阳市农贸市场管理条例](原文/资阳市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L74) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L114) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 条件禁止](条文补录401.lean#L132) · [第 13 条 · 层级履行核对](条文补录4701.lean#L103) · [第 14 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L140) · [第 15 条 · 提前量](条文补录101.lean#L66) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 鼓励事项](条文补录1501.lean#L40) · [第 19 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [21](资阳市农贸市场管理条例.lean#L11) · [第 22 条 · 数量下限](条文补录101.lean#L78) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 24 条 · 普遍禁止](条文补录701.lean#L40) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 法律法规转致](条文补录1001.lean#L39) · [第 27 条 · 罚款区间](条文补录001.lean#L189) · [第 28 条 · 罚款区间](数值规则.lean#L25) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 何时开始施行](条文补录001.lean#L202) |
| [资阳市城区机动车停车条例](原文/资阳市城区机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](资阳市城区机动车停车条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 社会公开](条文补录1201.lean#L52) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 7 条 · 层级履行核对](条文补录4701.lean#L118) · [第 8 条 · 并列两项任务](条文补录1101.lean#L91) · [第 9 条 · 会同办理](条文补录1201.lean#L65) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L144) · [第 12 条 · 制定编制主体](条文补录2201.lean#L38) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 条件许可行为](条文补录901.lean#L77) · [第 16 条 · 决定审批主体](条文补录2201.lean#L51) · [第 17 条 · 分项义务](条文补录301.lean#L154) · [第 18 条 · 普遍禁止](条文补录701.lean#L53) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 20 条 · 条件义务](条文补录401.lean#L145) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 22 条 · 分项义务](条文补录301.lean#L175) · [第 23 条 · 规定要求核对](条文补录1401.lean#L26) · [第 24 条 · 分项义务](条文补录301.lean#L194) · [25](资阳市城区机动车停车条例.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L148) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 29 条 · 罚款区间](数值规则.lean#L51) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 31 条 · 何时开始施行](条文补录001.lean#L300) |
| [资阳市大气污染防治条例](原文/资阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [3](资阳市大气污染防治条例.lean#L11) · [第 4 条 · 条件义务](条文补录401.lean#L158) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 制定编制主体](条文补录2201.lean#L64) · [第 9 条 · 普遍义务](条文补录701.lean#L66) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L12) · [13](资阳市大气污染防治条例.lean#L40) · [第 14 条 · 加强工作](条文补录1701.lean#L64) · [第 15 条 · 直接负责事项](条文补录801.lean#L116) · [第 16 条 · 登记备案要求](条文补录2401.lean#L24) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [21](资阳市大气污染防治条例.lean#L54) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [23](资阳市大气污染防治条例.lean#L71) · [第 24 条 · 条件义务](条文补录401.lean#L184) · [第 25 条 · 加强工作](条文补录1701.lean#L77) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 29 条 · 标准规范核对](条文补录1401.lean#L39) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 31 条 · 义务](行为规范001.lean#L20) · [第 32 条 · 清单义务适用](条文补录2001.lean#L41) · [33](资阳市大气污染防治条例.lean#L86) · [第 34 条 · 条件义务](条文补录401.lean#L197) · [第 35 条 · 义务](行为规范001.lean#L24) · [第 36 条 · 分句条件义务](条文补录601.lean#L40) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 38 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L66) · [40](资阳市大气污染防治条例.lean#L107) · [第 41 条 · 义务](行为规范001.lean#L28) · [第 42 条 · 义务](行为规范001.lean#L32) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L104) · [44](资阳市大气污染防治条例.lean#L135) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 46 条 · 义务](行为规范001.lean#L36) · [第 47 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 50 条 · 推动职责核对](条文补录2801.lean#L117) · [第 51 条 · 推动职责核对](条文补录2801.lean#L130) · [第 52 条 · 推动职责核对](条文补录2801.lean#L143) · [第 53 条 · 推动职责核对](条文补录2801.lean#L156) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 56 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [57](资阳市大气污染防治条例.lean#L155) |
| [资阳市安岳石刻保护条例](原文/资阳市安岳石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](资阳市安岳石刻保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 政策表述与方式](条文补录1901.lean#L83) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 义务](行为规范001.lean#L163) · [第 11 条 · 立即办理](条文补录1201.lean#L78) · [第 12 条 · 及时办理](条文补录1201.lean#L91) · [第 13 条 · 义务](行为规范001.lean#L167) · [第 14 条 · 鼓励事项](条文补录1501.lean#L82) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 16 条 · 禁止行为](条文补录001.lean#L313) · [第 17 条 · 禁止行为](条文补录001.lean#L330) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 19 条 · 并列四项任务](条文补录1101.lean#L104) · [第 20 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 21 条 · 社会公开](条文补录1201.lean#L104) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 25 条 · 义务](行为规范001.lean#L171) · [26](资阳市安岳石刻保护条例.lean#L32) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 28 条 · 罚款区间](数值规则.lean#L64) · [第 29 条 · 罚款区间](条文补录001.lean#L352) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 32 条 · 办理管理主体](条文补录2201.lean#L77) · [第 33 条 · 何时开始施行](条文补录001.lean#L370) |
| [资阳市文明行为促进条例](原文/资阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L215) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 办理程度核对](条文补录2501.lean#L52) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 17 条 · 加强工作](条文补录1701.lean#L90) · [第 18 条 · 适用语境与履行义务](条文补录14402.lean#L28) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 20 条 · 鼓励事项](条文补录1501.lean#L96) · [21](资阳市文明行为促进条例.lean#L11) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 24 条 · 并列两项任务](条文补录1101.lean#L130) · [第 25 条 · 并列两项任务](条文补录1101.lean#L143) · [第 26 条 · 义务](行为规范001.lean#L43) · [第 27 条 · 义务](行为规范001.lean#L47) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 29 条 · 适用语境与行使权利](条文补录14402.lean#L45) · [第 30 条 · 适用语境与选择办理](条文补录14402.lean#L62) · [第 31 条 · 责任转致核对](条文补录3301.lean#L68) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 34 条 · 何时开始施行](条文补录14401.lean#L28) |
| [资阳市村级河湖长制条例](原文/资阳市村级河湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [3](资阳市村级河湖长制条例.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L210) · [第 5 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 6 条 · 全部条件](条文补录001.lean#L383) · [第 7 条 · 任一情形](条文补录001.lean#L400) · [第 8 条 · 登记备案要求](条文补录2401.lean#L37) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 10 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 13 条 · 及时办理](条文补录1201.lean#L130) · [14](资阳市村级河湖长制条例.lean#L26) · [第 15 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 16 条 · 权利和选项分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 及时办理](条文补录1201.lean#L143) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 20 条 · 制定编制主体](条文补录2201.lean#L90) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [23](施行日期.lean#L1) |
| [资阳市物业管理条例](原文/资阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 清单职责适用](条文补录2001.lean#L55) · [第 7 条 · 并列三项任务](条文补录1101.lean#L156) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 9 条 · 条件许可行为](条文补录901.lean#L90) · [第 10 条 · 条件许可行为](条文补录901.lean#L103) · [11](资阳市物业管理条例.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L416) · [第 13 条 · 日数余量](条文补录001.lean#L431) · [第 14 条 · 日数余量](条文补录001.lean#L445) · [第 15 条 · 列举情形之一](条文补录301.lean#L231) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 日数余量](条文补录001.lean#L461) · [第 18 条 · 分项义务](条文补录301.lean#L250) · [第 19 条 · 分项禁止](条文补录301.lean#L277) · [第 20 条 · 日数余量](条文补录001.lean#L477) · [第 21 条 · 期限余量](数值规则.lean#L79) · [第 22 条 · 义务](行为规范001.lean#L178) · [第 23 条 · 义务](行为规范001.lean#L182) · [第 24 条 · 日数余量](条文补录001.lean#L491) · [第 25 条 · 阶段义务](条文补录501.lean#L106) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 28 条 · 日数余量](条文补录001.lean#L511) · [第 29 条 · 条件义务](条文补录401.lean#L223) · [第 30 条 · 分项义务](条文补录301.lean#L303) · [第 31 条 · 数量下限](条文补录101.lean#L98) · [第 32 条 · 数量上限](条文补录101.lean#L120) · [第 33 条 · 并列原则核对](条文补录1401.lean#L52) · [第 34 条 · 阶段义务](条文补录501.lean#L119) · [第 35 条 · 禁止行为](条文补录001.lean#L533) · [第 36 条 · 条件禁止](条文补录401.lean#L236) · [37](资阳市物业管理条例.lean#L29) · [第 38 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 39 条 · 阶段义务](条文补录501.lean#L132) · [第 40 条 · 层级权限核对](条文补录4701.lean#L133) · [第 41 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 42 条 · 直接负责事项](条文补录801.lean#L176) · [第 43 条 · 数量下限](条文补录101.lean#L132) · [第 44 条 · 义务](行为规范001.lean#L186) · [第 45 条 · 周期办理](条文补录1201.lean#L156) · [第 46 条 · 条件义务](条文补录401.lean#L249) · [第 47 条 · 责任转致核对](条文补录3301.lean#L82) · [第 48 条 · 任一情形](条文补录001.lean#L556) · [第 49 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 50 条 · 何时开始施行](条文补录001.lean#L571) |
| [资阳市城区建筑垃圾管理条例](原文/资阳市城区建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L121) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 并列行为核对](条文补录2301.lean#L40) · [第 7 条 · 日数余量](条文补录001.lean#L215) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L125) · [第 10 条 · 分项义务](条文补录301.lean#L90) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 鼓励事项](条文补录1501.lean#L54) · [第 14 条 · 分项义务](条文补录301.lean#L109) · [第 15 条 · 义务](行为规范001.lean#L129) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L132) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 21 条 · 及时办理](条文补录1201.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L133) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 日数余量](条文补录001.lean#L229) · [第 25 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 27 条 · 义务](行为规范001.lean#L137) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 罚款区间](条文补录001.lean#L244) · [第 31 条 · 罚款区间](条文补录001.lean#L257) · [第 32 条 · 罚款区间](数值规则.lean#L38) · [第 33 条 · 罚款区间](条文补录001.lean#L272) · [第 34 条 · 罚款区间](条文补录001.lean#L286) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 36 条 · 何时开始施行](条文补录14201.lean#L45) |
