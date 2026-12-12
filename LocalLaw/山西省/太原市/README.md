# 太原市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **87 件**。其中 83 件合计 **3,342 条**，4 件条数待核。已开始 83 件，含 1597 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [太原市人民防空工程管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5)

施行日 2011-09-01。

> 第十一条　对应当修建防空地下室的工程项目，建设单位未提供人民防空主管部门核发的人民防空工程建设审查批准书；对经批准不修建防空地下室的工程项目，建设单位未提供人民防空主管部门发给的批准文件和足额缴纳易地建设费凭证的，规划部门不得发给建设工程规划许可证，住建部门不得发给建设工程施工许可证，消防部门不得办理相关手续，建设单位不得擅自开工。

[第 11 条 · 建设项目审批材料 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目审批材料。须修建与获准不修建的项目适用不同材料要求。 -/
inductive ProjectApprovalStatus where
  | requiredConstruction
  | approvedExemption

def projectApprovalDocumentsComplete (status : ProjectApprovalStatus)
    (constructionApproval exemptionApproval fullPaymentReceipt : Bool) : Bool :=
  match status with
  | .requiredConstruction => constructionApproval
  | .approvedExemption => exemptionApproval && fullPaymentReceipt

theorem approvalDocumentsByProjectStatus (constructionApproval exemptionApproval fullPaymentReceipt : Bool) :
    projectApprovalDocumentsComplete .requiredConstruction constructionApproval exemptionApproval fullPaymentReceipt = constructionApproval ∧
    projectApprovalDocumentsComplete .approvedExemption constructionApproval exemptionApproval fullPaymentReceipt = (exemptionApproval && fullPaymentReceipt) := by
  exact ⟨rfl, rfl⟩

example : projectApprovalDocumentsComplete .requiredConstruction true false false = true := by decide
example : projectApprovalDocumentsComplete .requiredConstruction false true true = false := by decide
example : projectApprovalDocumentsComplete .approvedExemption false true true = true := by decide
example : projectApprovalDocumentsComplete .approvedExemption true true false = false := by decide
```

</details>

> 第十二条　建设项目竣工后，建设单位应当持建设工程竣工验收报告、建设工程档案认可文件等材料及时报请人民防空主管部门进行人民防空工程专项验收。经验收合格的，人民防空主管部门发给人民防空工程认可书。验收不合格且无法补救的，建设单位应当补建，不能补建的，应当足额缴纳易地建设费。
> 未取得人民防空工程认可书或者足额缴纳易地建设费凭证的，住建部门不得办理建设项目竣工备案手续，房产部门不得办理房屋所有权证书。

[第 12 条 · 竣工备案及房屋权证的凭证 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工备案及房屋权证的凭证。单独建模竣工备案及房屋所有权证书的凭证要求。 -/
def completionRecordEvidence (recognitionLetter fullPaymentReceipt : Bool) : Bool :=
  recognitionLetter || fullPaymentReceipt

theorem completionRecordRequiresEvidence (recognitionLetter fullPaymentReceipt : Bool) :
    completionRecordEvidence recognitionLetter fullPaymentReceipt = true ↔
      recognitionLetter = true ∨ fullPaymentReceipt = true := by
  cases recognitionLetter <;> cases fullPaymentReceipt <;> decide

example : completionRecordEvidence true false = true := by decide
example : completionRecordEvidence false true = true := by decide
example : completionRecordEvidence false false = false := by decide
```

</details>

### [太原市企务公开办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b)

国家库快照版本 4028abcc612777930161281d584a5e9b。

> 第七条　企务公开的时间：
> （一）向职工大会或职工代表大会报告的，一年不得少于一次；
> （二）属于常规性工作的应当定期公开，属于阶段性工作的应当及时公开。

[第 7 条 · 企务公开的报告频次与工作公开时点 · 查看 Lean 形式化](太原市企务公开办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企务公开的报告频次与工作公开时点。向职工大会或职工代表大会报告的每年不少于一次，常规性工作定期公开，阶段性工作及时公开。 -/
def enterpriseDisclosureTimingMet
    (reportsThisYear : Nat) (routineWorkDisclosedPeriodically stagedWorkDisclosedPromptly : Bool) :
    Bool :=
  decide (1 ≤ reportsThisYear) && routineWorkDisclosedPeriodically && stagedWorkDisclosedPromptly

theorem annualReportAndDisclosureTiming (extraReports : Nat) :
    enterpriseDisclosureTimingMet (extraReports + 1) true true = true := by
  simp [enterpriseDisclosureTimingMet]

example : enterpriseDisclosureTimingMet 1 true true = true := rfl
example : enterpriseDisclosureTimingMet 0 true true = false := rfl
example : enterpriseDisclosureTimingMet 2 false true = false := rfl
example : enterpriseDisclosureTimingMet 2 true false = false := rfl
```

</details>

> 第十条　职工依照本办法对企务公开实施监督应当保护。对参与监督的职工打击报复造成后果的，依法追究其责任。

[第 10 条 · 对参与企务公开监督的职工打击报复的责任 · 查看 Lean 形式化](太原市企务公开办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对参与企务公开监督的职工打击报复的责任。对参与监督的职工打击报复造成后果的，依法追究责任。 -/
def retaliationAccountabilityTriggered
    (employeeParticipatedInOversight retaliatedAgainstEmployee causedConsequences : Bool) : Bool :=
  employeeParticipatedInOversight && retaliatedAgainstEmployee && causedConsequences

theorem accountabilityForRetaliationAgainstSupervisingEmployee :
    retaliationAccountabilityTriggered true true true = true := rfl

example : retaliationAccountabilityTriggered true true false = false := rfl
example : retaliationAccountabilityTriggered true false true = false := rfl
```

</details>

### [太原市区（市）人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405)

国家库快照版本 4028abcc612777930161281375755405。

> 第七条　街道工作委员会举行会议时，根据工作需要，可以通知街道办事处、区（市）人民政府所属部门派驻街道的工作机构及有关单位负责人列席；也可以邀请辖区内的区（市）人民代表大会代表列席。

[第 7 条 · 街道工作委员会会议列席 · 查看 Lean 形式化](太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道工作委员会会议列席。街道工作委员会举行会议时，可以按工作需要通知有关负责人列席，也可以邀请辖区内区（市）人大代表列席 -/
inductive MeetingAttendee where
  | subdistrictOfficeHead
  | stationedGovernmentOfficeHead
  | relatedUnitHead
  | districtOrCityDeputy (withinArea : Bool)

def eligibleForAttendance (holdingMeeting workNeedsAttendance : Bool)
    (attendee : MeetingAttendee) : Bool :=
  holdingMeeting && (match attendee with
    | .districtOrCityDeputy withinArea => withinArea
    | .subdistrictOfficeHead | .stationedGovernmentOfficeHead | .relatedUnitHead =>
      workNeedsAttendance)

theorem outsideAreaDeputyIneligible (holdingMeeting workNeedsAttendance : Bool) :
    eligibleForAttendance holdingMeeting workNeedsAttendance (.districtOrCityDeputy false) =
      false := by
  cases holdingMeeting <;> rfl

example : eligibleForAttendance true true .subdistrictOfficeHead = true := rfl
example : eligibleForAttendance true false .relatedUnitHead = false := rfl
example : eligibleForAttendance true true (.districtOrCityDeputy true) = true := rfl
example : eligibleForAttendance false true (.districtOrCityDeputy true) = false := rfl
```

</details>

### [太原市拥军优属规定](https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04)

索引公布日 2024-08-09，施行日 2024-08-09。

> 第三条　本规定所称优抚对象，是指现役军人、残疾军人、复员退伍军人、革命烈士家属、因公牺牲军人家属、病故军人家属、现役军人家属。
> 本规定所称家属，是指军人的父母、配偶、子女和依靠军人生活的18周岁以下的弟妹，以及军人自幼曾依靠其抚养长大现在又必须依靠军人生活的其他亲属。

[第 3 条 · 军人家属定义 · 查看 Lean 形式化](太原市拥军优属规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军人家属定义。父母、配偶、子女直接纳入，弟妹须未满十八周岁且依靠军人生活，其他亲属须曾抚养军人且现在必须依靠军人生活。 -/
inductive ServiceRelative where
  | parent | spouse | child | youngerSibling | otherRelative | unrelated

def isServiceFamily (relation : ServiceRelative) (age : Nat)
    (dependent raisedFromChildhood necessarilyDependent : Bool) : Bool :=
  match relation with
  | .parent | .spouse | .child => true
  | .youngerSibling => decide (age < 18) && dependent
  | .otherRelative => raisedFromChildhood && necessarilyDependent
  | .unrelated => false

theorem eighteenFailsSiblingCondition :
    isServiceFamily .youngerSibling 18 true false false = false := by decide

example : isServiceFamily .youngerSibling 17 true false false = true := by decide
example : isServiceFamily .otherRelative 60 true true false = false := by decide
```

</details>

> 第十三条　现役军人、残疾军人持证乘坐市内公共汽车、电车和轨道交通工具免费；持证游览公园、动物园、旅游景点，参观纪念馆、博物馆免购门票。
> 公共汽车、电车内，游览、参观场所和公共停车场的收费处，应当设置军人或者军车免费标志。

[第 13 条 · 公共交通和场所门票减免 · 查看 Lean 形式化](太原市拥军优属规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通和场所门票减免。持证现役军人和残疾军人乘坐列举的市内公共交通免费，游览参观列举场所免购门票。 -/
inductive FeeWaiverPerson where
  | activeService | disabledService | other
  deriving DecidableEq

inductive FeeWaiverService where
  | cityBus | cityTrolley | cityRail | park | zoo | attraction | memorial | museum | other
  deriving DecidableEq

def feeWaived (person : FeeWaiverPerson) (holdsCertificate : Bool)
    (service : FeeWaiverService) : Bool :=
  (person != .other) && holdsCertificate && (service != .other)

theorem certifiedDisabledServiceMemberMuseumAdmission :
    feeWaived .disabledService true .museum = true := by decide

example : feeWaived .activeService true .cityRail = true := by decide
example : feeWaived .activeService false .cityBus = false := by decide
example : feeWaived .other true .park = false := by decide
```

</details>

> 第十六条　义务兵荣获三等功以上奖励的，由其家属户籍所在地优待金发放单位给其家属发放奖励金。

[第 16 条 · 向义务兵家属发放奖励金 · 查看 Lean 形式化](太原市拥军优属规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向义务兵家属发放奖励金。义务兵荣获三等功或更高奖励时，由家属户籍所在地优待金发放单位向其家属发放奖励金。 -/
inductive MeritClass where
  | first | second | third | other
  deriving DecidableEq

def familyAwardDue (conscript : Bool) (merit : MeritClass) : Bool :=
  conscript && (merit != .other)

theorem thirdClassMeritMeetsFamilyAwardThreshold :
    familyAwardDue true .third = true := by decide

example : familyAwardDue true .first = true := by decide
example : familyAwardDue true .other = false := by decide
example : familyAwardDue false .third = false := by decide
```

</details>

### [太原市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01)

按索引 2024-08-09 公布版本，2024-08-09 施行。

> 第四十四条　列入常务委员会会议议程的法规案，经常务委员会会议审议后，应当将法规草案及其起草、修改的说明向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见情况应当向社会通报。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](太原市立法条例.lean#L13)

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

### [太原市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b)

索引公布日 2025-12-02。

> 第五十三条　本条例自2026年5月1日起施行。

[第 53 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [太原市人民防空工程管理条例](原文/太原市人民防空工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5) | 26 | [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 8 条 · 分项义务](条文补录301.lean#L52) · [11](太原市人民防空工程管理条例.lean#L11) · [12](太原市人民防空工程管理条例.lean#L36) · [第 16 条 · 直接负责事项](条文补录801.lean#L71) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 23 条 · 分句条件义务](条文补录601.lean#L105) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [太原市企务公开办法](原文/太原市企务公开办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b) | 11 | [第 2 条 · 地域和事项](条文补录301.lean#L69) · [7](太原市企务公开办法.lean#L11) · [10](太原市企务公开办法.lean#L32) |
| [太原市区（市）人民代表大会常务委员会街道工作委员会工作条例](原文/太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405) | 9 | [7](太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L11) |
| [太原市拥军优属规定](原文/太原市拥军优属规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04) | 29 | [3](太原市拥军优属规定.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L671) · [第 8 条 · 分句条件义务](条文补录601.lean#L677) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 12 条 · 两项禁止](条文补录601.lean#L690) · [13](太原市拥军优属规定.lean#L34) · [16](太原市拥军优属规定.lean#L59) · [第 19 条 · 按时办理](条文补录1201.lean#L611) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L703) |
| [太原市立法条例](原文/太原市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01) | 78 | [第 10 条 · 义务](行为规范002.lean#L253) · [第 13 条 · 义务](行为规范002.lean#L257) · [第 14 条 · 义务](行为规范002.lean#L261) · [第 17 条 · 分句条件义务](条文补录601.lean#L937) · [第 31 条 · 过半数](条文补录101.lean#L663) · [第 32 条 · 条件许可行为](条文补录901.lean#L441) · [第 33 条 · 条件义务](条文补录401.lean#L1211) · [第 34 条 · 阶段义务](条文补录501.lean#L509) · [第 37 条 · 日数余量](条文补录002.lean#L14) · [第 38 条 · 条件义务](条文补录401.lean#L1224) · [第 42 条 · 阶段义务](条文补录501.lean#L522) · [44](太原市立法条例.lean#L13) · [第 49 条 · 过半数](条文补录101.lean#L676) · [第 50 条 · 过半数](条文补录101.lean#L691) · [第 53 条 · 主体许可行为](条文补录901.lean#L454) · [第 55 条 · 过半数](条文补录101.lean#L704) · [第 57 条 · 义务](行为规范002.lean#L265) · [第 58 条 · 阶段义务](条文补录501.lean#L535) · [第 60 条 · 日数余量](条文补录002.lean#L28) · [第 61 条 · 直接负责事项](条文补录801.lean#L1016) · [第 62 条 · 列举情形之一](条文补录301.lean#L1435) · [第 63 条 · 日数余量](条文补录002.lean#L42) · [第 70 条 · 条件义务](条文补录401.lean#L1237) · [第 71 条 · 日数余量](条文补录002.lean#L56) · [第 72 条 · 及时办理](条文补录1201.lean#L819) · [第 73 条 · 条件许可行为](条文补录901.lean#L467) · [第 74 条 · 义务](行为规范002.lean#L269) |
| [太原市东西山绿化条例](原文/太原市东西山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744) | 30 | [第 5 条 · 义务](行为规范001.lean#L206) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L210) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L214) · [第 23 条 · 分句条件义务](条文补录601.lean#L27) · [第 27 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [太原市中小学校幼儿园规划建设条例](原文/太原市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14) | 44 | [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 分项义务](条文补录301.lean#L14) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L221) · [第 18 条 · 直接负责事项](条文补录801.lean#L41) · [第 19 条 · 规定要求核对](条文补录1401.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L225) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 分句条件义务](条文补录601.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L229) · [第 30 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 32 条 · 及时办理](条文补录1201.lean#L13) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 35 条 · 并列义务](条文补录401.lean#L67) · [第 37 条 · 义务](行为规范001.lean#L233) · [第 39 条 · 罚款区间](数值规则.lean#L29) |
| [太原市中小学校教学用地保护办法](原文/太原市中小学校教学用地保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac) | 18 | [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 4 条 · 分句条件禁止](条文补录601.lean#L66) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 分句条件义务](条文补录601.lean#L79) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 14 条 · 罚款上限](条文补录101.lean#L13) · [第 16 条 · 罚款区间](数值规则.lean#L42) · [第 17 条 · 条件许可行为](条文补录901.lean#L25) |
| [太原市人民代表大会常务委员会讨论决定重大事项的规定](原文/太原市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5) | 13 | [第 11 条 · 期限余量](数值规则.lean#L55) |
| [太原市住房公积金管理条例](原文/太原市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 4 条 · 主体许可行为](条文补录901.lean#L38) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 8 条 · 主体权利行使](条文补录901.lean#L51) · [第 14 条 · 义务](行为规范001.lean#L240) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 16 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 义务](行为规范001.lean#L244) · [第 19 条 · 期限余量](数值规则.lean#L68) · [第 20 条 · 数量上限](条文补录101.lean#L24) · [第 23 条 · 日数余量](条文补录001.lean#L27) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 日数余量](条文补录001.lean#L42) · [第 27 条 · 日数余量](条文补录001.lean#L57) · [第 30 条 · 义务](行为规范001.lean#L248) · [第 31 条 · 逐年办理](条文补录1201.lean#L65) · [第 34 条 · 义务](行为规范001.lean#L252) · [第 35 条 · 日数余量](条文补录001.lean#L71) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [太原市体育发展条例](原文/太原市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137) | 58 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 并列三项任务](条文补录1101.lean#L13) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 制定文件](条文补录1601.lean#L64) · [第 12 条 · 并列三项任务](条文补录1101.lean#L26) · [第 13 条 · 并列三项任务](条文补录1101.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L259) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 16 条 · 并列三项任务](条文补录1101.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L263) · [第 22 条 · 数量下限](条文补录101.lean#L42) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 并列两项任务](条文补录1101.lean#L78) · [第 26 条 · 义务](行为规范001.lean#L267) · [第 27 条 · 周期办理](条文补录1201.lean#L78) · [第 28 条 · 主体许可行为](条文补录901.lean#L77) · [第 30 条 · 周期办理](条文补录1201.lean#L91) · [第 31 条 · 并列两项任务](条文补录1101.lean#L91) · [第 33 条 · 逐年办理](条文补录1201.lean#L104) · [第 34 条 · 鼓励事项](条文补录1501.lean#L40) · [第 35 条 · 义务](行为规范001.lean#L271) · [第 36 条 · 义务](行为规范001.lean#L275) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 40 条 · 并列两项任务](条文补录1101.lean#L104) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 44 条 · 并列三项任务](条文补录1101.lean#L117) · [第 46 条 · 支持事项](条文补录1501.lean#L54) · [第 47 条 · 并列三项任务](条文补录1101.lean#L130) · [第 49 条 · 义务](行为规范001.lean#L279) · [第 50 条 · 职责分工事项](条文补录801.lean#L86) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [第 53 条 · 期限余量](数值规则.lean#L81) · [第 56 条 · 数量下限](条文补录101.lean#L54) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 58 条 · 施行日](条文补录001.lean#L85) |
| [太原市体育设施建设和管理办法](原文/太原市体育设施建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L101) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 组织活动](条文补录1701.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 17 条 · 数量上限](条文补录101.lean#L68) · [第 20 条 · 加强工作](条文补录1701.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L286) · [第 22 条 · 期限余量](数值规则.lean#L95) · [第 24 条 · 倍数罚款](条文补录101.lean#L79) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [太原市促进专利转化办法](原文/太原市促进专利转化办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L143) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L20) · [第 20 条 · 条件义务](条文补录401.lean#L106) |
| [太原市促进文化产业发展条例](原文/太原市促进文化产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0) | 47 | [第 5 条 · 并列两项任务](条文补录1101.lean#L156) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 12 条 · 制定文件](条文补录1601.lean#L116) · [第 14 条 · 并列三项任务](条文补录1101.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 18 条 · 并列义务](条文补录401.lean#L119) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 鼓励事项](条文补录1501.lean#L138) · [第 24 条 · 并列义务](条文补录401.lean#L132) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 26 条 · 并列两项任务](条文补录1101.lean#L182) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 31 条 · 并列三项任务](条文补录1101.lean#L195) · [第 33 条 · 义务](行为规范001.lean#L35) · [第 34 条 · 并列两项任务](条文补录1101.lean#L208) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 39 条 · 并列三项任务](条文补录1101.lean#L221) · [第 40 条 · 并列三项任务](条文补录1101.lean#L234) · [第 41 条 · 义务](行为规范001.lean#L39) · [第 43 条 · 并列三项任务](条文补录1101.lean#L247) · [第 45 条 · 并列义务](条文补录401.lean#L145) |
| [太原市促进科技服务业发展办法](原文/太原市促进科技服务业发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52) | 22 | [第 4 条 · 制定文件](条文补录1601.lean#L142) · [第 5 条 · 并列义务](条文补录401.lean#L158) · [第 6 条 · 分项义务](条文补录301.lean#L133) · [第 8 条 · 义务](行为规范001.lean#L46) · [第 9 条 · 并列三项任务](条文补录1101.lean#L260) · [第 11 条 · 并列四项任务](条文补录1101.lean#L273) · [第 14 条 · 支持事项](条文补录1501.lean#L194) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 19 条 · 加强工作](条文补录1701.lean#L51) |
| [太原市保护中小学教育环境办法](原文/太原市保护中小学教育环境办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4) | 36 | [第 4 条 · 义务](行为规范001.lean#L293) · [第 8 条 · 义务](行为规范001.lean#L297) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 普遍禁止](条文补录701.lean#L66) · [第 25 条 · 普遍禁止](条文补录701.lean#L79) · [第 31 条 · 罚款区间](条文补录001.lean#L98) · [第 32 条 · 任一情形](条文补录001.lean#L114) · [第 33 条 · 罚款区间](数值规则.lean#L109) |
| [太原市公园条例](原文/太原市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592) | 51 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 4 条 · 义务](行为规范001.lean#L304) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 8 条 · 义务](行为规范001.lean#L308) · [第 10 条 · 数量上限](条文补录101.lean#L95) · [第 12 条 · 条件禁止](条文补录401.lean#L171) · [第 13 条 · 规划方案核对](条文补录1401.lean#L52) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 23 条 · 规定要求核对](条文补录1401.lean#L65) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 数量下限](条文补录101.lean#L110) · [第 26 条 · 条件禁止](条文补录401.lean#L197) · [第 27 条 · 义务](行为规范001.lean#L312) · [第 29 条 · 分项义务](条文补录301.lean#L153) · [第 30 条 · 分项义务](条文补录301.lean#L175) · [第 32 条 · 条件义务](条文补录401.lean#L210) · [第 33 条 · 条件义务](条文补录401.lean#L223) · [第 34 条 · 规定要求核对](条文补录1401.lean#L78) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 37 条 · 义务](行为规范001.lean#L316) · [第 38 条 · 条件义务](条文补录401.lean#L236) · [第 40 条 · 分项禁止](条文补录301.lean#L197) · [第 41 条 · 主体许可行为](条文补录901.lean#L90) · [第 43 条 · 任一情形](条文补录001.lean#L129) · [第 44 条 · 任一情形](条文补录001.lean#L146) · [第 45 条 · 罚款区间](数值规则.lean#L122) · [第 46 条 · 罚款区间](条文补录001.lean#L162) |
| [太原市兰村泉域水资源保护条例](原文/太原市兰村泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555) | 27 | [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 8 条 · 分项禁止](条文补录301.lean#L228) · [第 9 条 · 分句条件义务](条文补录601.lean#L170) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L323) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 任一情形](条文补录001.lean#L179) · [第 23 条 · 罚款区间](数值规则.lean#L138) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) |
| [太原市关于集会游行示威的若干规定](原文/太原市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608) | 27 | [第 3 条 · 分项义务](条文补录301.lean#L255) · [第 4 条 · 任一情形](条文补录001.lean#L195) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 10 条 · 任一情形](条文补录001.lean#L211) · [第 12 条 · 期限余量](数值规则.lean#L151) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 任一情形](条文补录001.lean#L228) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 22 条 · 列举情形之一](条文补录301.lean#L276) |
| [太原市养犬管理条例](原文/太原市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31) | 63 | [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 并列三项任务](条文补录1101.lean#L286) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 15 条 · 工作日数余量](条文补录001.lean#L246) · [第 17 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 日数余量](条文补录001.lean#L259) · [第 21 条 · 分项义务](条文补录301.lean#L296) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 24 条 · 主体许可行为](条文补录901.lean#L103) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 28 条 · 条件义务](条文补录401.lean#L288) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 义务](行为规范001.lean#L330) · [第 32 条 · 义务](行为规范001.lean#L334) · [第 33 条 · 条件下的两项禁止](条文补录601.lean#L235) · [第 34 条 · 日数余量](条文补录001.lean#L273) · [第 38 条 · 期限余量](数值规则.lean#L164) · [第 40 条 · 并列两项任务](条文补录1101.lean#L299) · [第 45 条 · 直接负责事项](条文补录801.lean#L191) · [第 47 条 · 义务](行为规范001.lean#L338) · [第 48 条 · 条件义务](条文补录401.lean#L314) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [太原市养老机构条例](原文/太原市养老机构条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07) | 67 | [第 2 条 · 地域和事项](条文补录301.lean#L316) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L345) · [第 10 条 · 鼓励事项](条文补录1501.lean#L250) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 规定要求核对](条文补录1401.lean#L91) · [第 14 条 · 分句条件义务](条文补录601.lean#L248) · [第 15 条 · 条件义务](条文补录401.lean#L327) · [第 16 条 · 鼓励事项](条文补录1501.lean#L264) · [第 17 条 · 两项禁止](条文补录601.lean#L261) · [第 20 条 · 义务](行为规范001.lean#L349) · [第 21 条 · 期限余量](数值规则.lean#L178) · [第 22 条 · 日数余量](条文补录001.lean#L286) · [第 25 条 · 义务](行为规范001.lean#L353) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 32 条 · 义务](行为规范001.lean#L357) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 34 条 · 义务](行为规范001.lean#L361) · [第 35 条 · 义务](行为规范001.lean#L365) · [第 37 条 · 义务](行为规范001.lean#L369) · [第 38 条 · 义务](行为规范001.lean#L373) · [第 39 条 · 义务](行为规范001.lean#L377) · [第 41 条 · 义务](行为规范001.lean#L381) · [第 42 条 · 义务](行为规范001.lean#L385) · [第 43 条 · 义务](行为规范001.lean#L389) · [第 44 条 · 义务](行为规范001.lean#L393) · [第 46 条 · 义务](行为规范001.lean#L397) · [第 47 条 · 义务](行为规范001.lean#L401) · [第 48 条 · 义务](行为规范001.lean#L405) · [第 49 条 · 分句条件义务](条文补录601.lean#L274) · [第 50 条 · 规定要求核对](条文补录1401.lean#L104) · [第 52 条 · 义务](行为规范001.lean#L409) · [第 53 条 · 义务](行为规范001.lean#L413) · [第 55 条 · 义务](行为规范001.lean#L417) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 57 条 · 周期办理](条文补录1201.lean#L130) · [第 58 条 · 并列义务](条文补录401.lean#L340) · [第 59 条 · 义务](行为规范001.lean#L421) · [第 60 条 · 罚款上限](条文补录101.lean#L122) · [第 62 条 · 罚款上限](条文补录101.lean#L133) · [第 63 条 · 罚款区间](条文补录001.lean#L300) · [第 64 条 · 罚款区间](条文补录001.lean#L313) · [第 65 条 · 任一情形](条文补录001.lean#L331) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L117) |
| [太原市农业资源综合管理条例](原文/太原市农业资源综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369) | 23 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 分项义务](条文补录301.lean#L332) · [第 9 条 · 如实提供](条文补录1201.lean#L143) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 13 条 · 并列三项任务](条文补录1101.lean#L312) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 17 条 · 逐年办理](条文补录1201.lean#L156) · [第 18 条 · 逐年办理](条文补录1201.lean#L169) · [第 20 条 · 义务](行为规范001.lean#L53) · [第 21 条 · 周期办理](条文补录1201.lean#L182) |
| [太原市农村自建房管理服务条例](原文/太原市农村自建房管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61) | 63 | [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 职责分工事项](条文补录801.lean#L236) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 并列两项任务](条文补录1101.lean#L325) · [第 7 条 · 义务](行为规范001.lean#L428) · [第 8 条 · 主体权利行使](条文补录901.lean#L116) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 11 条 · 条件义务](条文补录401.lean#L353) · [第 12 条 · 义务](行为规范001.lean#L432) · [第 13 条 · 条件义务](条文补录401.lean#L366) · [第 16 条 · 任一情形](条文补录001.lean#L348) · [第 18 条 · 日数余量](条文补录001.lean#L367) · [第 19 条 · 期限余量](数值规则.lean#L191) · [第 21 条 · 义务](行为规范001.lean#L436) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 35 条 · 日数余量](条文补录001.lean#L382) · [第 36 条 · 直接负责事项](条文补录801.lean#L266) · [第 40 条 · 条件禁止](条文补录401.lean#L379) · [第 42 条 · 工作日数余量](条文补录001.lean#L398) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 51 条 · 义务](行为规范001.lean#L440) · [第 53 条 · 鼓励事项](条文补录1501.lean#L278) · [第 54 条 · 加强工作](条文补录1701.lean#L77) · [第 55 条 · 义务](行为规范001.lean#L444) · [第 63 条 · 施行日](条文补录001.lean#L412) |
| [太原市农民专业合作社条例](原文/太原市农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L350) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 并列义务](条文补录401.lean#L392) · [第 7 条 · 开展活动](条文补录1701.lean#L90) · [第 9 条 · 须事先办理手续](条文补录1301.lean#L182) · [第 14 条 · 数量下限](条文补录101.lean#L144) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 17 条 · 比例下限](条文补录101.lean#L156) · [第 26 条 · 周期办理](条文补录1201.lean#L195) · [第 28 条 · 义务](行为规范001.lean#L60) · [第 30 条 · 义务](行为规范001.lean#L64) · [第 31 条 · 分句条件义务](条文补录601.lean#L313) · [第 32 条 · 义务](行为规范001.lean#L68) · [第 33 条 · 鼓励事项](条文补录1501.lean#L292) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L195) |
| [太原市动物和动物产品检疫条例](原文/太原市动物和动物产品检疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L366) · [第 11 条 · 提前量](条文补录101.lean#L172) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 24 条 · 数量下限](条文补录101.lean#L184) · [第 31 条 · 数量下限](条文补录101.lean#L195) · [第 32 条 · 条件义务](条文补录401.lean#L405) · [第 41 条 · 施行日](条文补录001.lean#L425) |
| [太原市医疗急救服务条例](原文/太原市医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6) | 55 | [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 并列两项任务](条文补录1101.lean#L338) · [第 7 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 11 条 · 义务](行为规范001.lean#L451) · [第 12 条 · 标准规范核对](条文补录1401.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L455) · [第 17 条 · 逐年办理](条文补录1201.lean#L221) · [第 18 条 · 主体许可行为](条文补录901.lean#L129) · [第 22 条 · 义务](行为规范001.lean#L459) · [第 23 条 · 及时办理](条文补录1201.lean#L234) · [第 25 条 · 阶段义务](条文补录501.lean#L106) · [第 26 条 · 义务](行为规范001.lean#L463) · [第 27 条 · 义务](行为规范001.lean#L467) · [第 28 条 · 标准规范核对](条文补录1401.lean#L156) · [第 31 条 · 义务](行为规范001.lean#L471) · [第 33 条 · 条件义务](条文补录401.lean#L418) · [第 35 条 · 义务](行为规范001.lean#L475) · [第 36 条 · 加强工作](条文补录1701.lean#L116) · [第 43 条 · 加强工作](条文补录1701.lean#L129) · [第 47 条 · 禁止行为](条文补录001.lean#L438) · [第 49 条 · 罚款区间](数值规则.lean#L206) · [第 51 条 · 罚款区间](条文补录001.lean#L458) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 55 条 · 施行日](条文补录001.lean#L471) |
| [太原市博物馆促进条例](原文/太原市博物馆促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L382) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 8 条 · 义务](行为规范001.lean#L482) · [第 10 条 · 并列两项任务](条文补录1101.lean#L364) · [第 14 条 · 主体许可行为](条文补录901.lean#L142) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 18 条 · 鼓励事项](条文补录1501.lean#L306) · [第 21 条 · 义务](行为规范001.lean#L486) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 26 条 · 制定文件](条文补录1601.lean#L298) · [第 31 条 · 会同办理](条文补录1201.lean#L247) · [第 37 条 · 施行日](条文补录001.lean#L484) |
| [太原市历史文化名城保护条例](原文/太原市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L400) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 并列义务](条文补录401.lean#L431) · [第 8 条 · 义务](行为规范001.lean#L493) · [第 10 条 · 支持事项](条文补录1501.lean#L320) · [第 15 条 · 义务](行为规范001.lean#L497) · [第 16 条 · 数量下限](条文补录101.lean#L208) · [第 17 条 · 会同办理](条文补录1201.lean#L260) · [第 18 条 · 期限余量](数值规则.lean#L221) · [第 19 条 · 义务](行为规范001.lean#L501) · [第 20 条 · 阶段义务](条文补录501.lean#L119) · [第 23 条 · 数量下限](条文补录101.lean#L222) · [第 33 条 · 禁止](行为规范001.lean#L505) · [第 34 条 · 立即办理](条文补录1201.lean#L273) · [第 35 条 · 普遍禁止](条文补录701.lean#L92) · [第 37 条 · 并列两项任务](条文补录1101.lean#L377) · [第 39 条 · 会同办理](条文补录1201.lean#L286) · [第 42 条 · 义务](行为规范001.lean#L509) · [第 43 条 · 义务](行为规范001.lean#L513) · [第 44 条 · 义务](行为规范001.lean#L517) · [第 45 条 · 主体权利行使](条文补录901.lean#L155) · [第 48 条 · 罚款区间](条文补录001.lean#L497) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 51 条 · 施行日](条文补录001.lean#L510) |
| [太原市发展新型墙体材料条例](原文/太原市发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L416) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 4 条 · 标准规范核对](条文补录1401.lean#L169) · [第 5 条 · 并列原则核对](条文补录1401.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L524) · [第 7 条 · 职责分工事项](条文补录801.lean#L356) · [第 8 条 · 主体权利行使](条文补录901.lean#L168) · [第 9 条 · 主体许可行为](条文补录901.lean#L181) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 12 条 · 义务](行为规范001.lean#L528) · [第 13 条 · 义务与禁止](条文补录601.lean#L326) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 16 条 · 鼓励事项](条文补录1501.lean#L348) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 22 条 · 期限余量](数值规则.lean#L237) · [第 25 条 · 义务](行为规范001.lean#L532) · [第 27 条 · 义务](行为规范001.lean#L536) · [第 28 条 · 加强工作](条文补录1701.lean#L142) · [第 29 条 · 义务](行为规范001.lean#L540) · [第 32 条 · 义务](行为规范001.lean#L544) · [第 33 条 · 义务](行为规范001.lean#L548) · [第 34 条 · 义务](行为规范001.lean#L552) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 38 条 · 罚款上限](条文补录101.lean#L236) · [第 39 条 · 罚款区间](条文补录001.lean#L523) · [第 40 条 · 罚款区间](条文补录001.lean#L536) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [太原市古树名木保护条例](原文/太原市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L433) · [第 5 条 · 并列义务](条文补录401.lean#L444) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L559) · [第 11 条 · 义务](行为规范001.lean#L563) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 16 条 · 条件义务](条文补录401.lean#L457) · [第 17 条 · 义务](行为规范001.lean#L567) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 22 条 · 义务](行为规范001.lean#L571) · [第 23 条 · 普遍禁止](条文补录701.lean#L118) · [第 27 条 · 罚款区间](数值规则.lean#L250) · [第 28 条 · 倍数罚款](条文补录101.lean#L247) · [第 29 条 · 罚款区间](条文补录001.lean#L549) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) |
| [太原市商业网点管理办法](原文/太原市商业网点管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611) | 25 | [第 4 条 · 规划方案核对](条文补录1401.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L273) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 18 条 · 罚款区间](数值规则.lean#L263) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L208) |
| [太原市城乡建设档案管理条例](原文/太原市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14) | 32 | [第 6 条 · 职责分工事项](条文补录801.lean#L386) · [第 9 条 · 标准规范核对](条文补录1401.lean#L208) · [第 10 条 · 日数余量](条文补录001.lean#L566) · [第 12 条 · 义务](行为规范001.lean#L578) · [第 13 条 · 日数余量](条文补录001.lean#L580) · [第 14 条 · 日数余量](条文补录001.lean#L593) · [第 15 条 · 数量上限](条文补录101.lean#L263) · [第 16 条 · 期限余量](数值规则.lean#L276) · [第 17 条 · 并列两项任务](条文补录1101.lean#L390) · [第 18 条 · 义务](行为规范001.lean#L582) · [第 19 条 · 分项义务](条文补录301.lean#L449) · [第 22 条 · 义务](行为规范001.lean#L586) · [第 24 条 · 义务](行为规范001.lean#L590) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 26 条 · 义务](行为规范001.lean#L594) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L234) |
| [太原市城乡环境卫生设施管理条例](原文/太原市城乡环境卫生设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L469) · [第 4 条 · 并列三项任务](条文补录1101.lean#L403) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 鼓励事项](条文补录1501.lean#L362) · [第 7 条 · 组织开展活动](条文补录1701.lean#L168) · [第 8 条 · 主体权利行使](条文补录901.lean#L194) · [第 9 条 · 加强工作](条文补录1701.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L601) · [第 11 条 · 义务](行为规范001.lean#L605) · [第 15 条 · 并列三项任务](条文补录1101.lean#L416) · [第 17 条 · 主体许可行为](条文补录901.lean#L207) · [第 19 条 · 鼓励事项](条文补录1501.lean#L376) · [第 20 条 · 主体许可行为](条文补录901.lean#L220) · [第 23 条 · 禁止](行为规范001.lean#L609) · [第 25 条 · 鼓励事项](条文补录1501.lean#L390) · [第 28 条 · 罚款区间](数值规则.lean#L289) · [第 29 条 · 罚款区间](条文补录001.lean#L606) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L247) |
| [太原市城乡社区治理促进条例](原文/太原市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L485) · [第 3 条 · 分项义务](条文补录301.lean#L502) · [第 7 条 · 义务](行为规范001.lean#L616) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 11 条 · 义务](行为规范001.lean#L620) · [第 15 条 · 并列两项任务](条文补录1101.lean#L429) · [第 16 条 · 并列两项任务](条文补录1101.lean#L442) · [第 18 条 · 鼓励事项](条文补录1501.lean#L418) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 23 条 · 两项禁止](条文补录601.lean#L339) · [第 26 条 · 义务](行为规范001.lean#L624) · [第 27 条 · 并列三项任务](条文补录1101.lean#L455) · [第 30 条 · 义务](行为规范001.lean#L628) · [第 31 条 · 加强工作](条文补录1701.lean#L194) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L446) · [第 37 条 · 鼓励事项](条文补录1501.lean#L460) · [第 43 条 · 并列两项任务](条文补录1101.lean#L468) · [第 45 条 · 加强工作](条文补录1701.lean#L207) · [第 51 条 · 任一情形](条文补录001.lean#L619) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 53 条 · 施行日](条文补录001.lean#L634) |
| [太原市城市供水管理办法](原文/太原市城市供水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc) | 49 | [第 5 条 · 直接负责事项](条文补录801.lean#L401) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 10 条 · 周期办理](条文补录1201.lean#L299) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 15 条 · 分句条件义务](条文补录601.lean#L352) · [第 17 条 · 条件义务](条文补录401.lean#L470) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 22 条 · 周期办理](条文补录1201.lean#L312) · [第 23 条 · 提前量](条文补录101.lean#L275) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 26 条 · 义务](行为规范001.lean#L635) · [第 29 条 · 条件许可行为](条文补录901.lean#L233) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 31 条 · 义务](行为规范001.lean#L639) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 36 条 · 义务](行为规范001.lean#L643) · [第 37 条 · 义务](行为规范001.lean#L647) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L474) · [第 45 条 · 罚款区间](条文补录001.lean#L647) · [第 46 条 · 罚款区间](数值规则.lean#L302) · [第 47 条 · 罚款区间](条文补录001.lean#L663) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L273) |
| [太原市城市供热管理条例](原文/太原市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef) | 47 | [第 3 条 · 地域和事项](条文补录301.lean#L523) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 5 条 · 义务](行为规范001.lean#L654) · [第 6 条 · 义务](行为规范001.lean#L658) · [第 7 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 8 条 · 义务](行为规范001.lean#L662) · [第 9 条 · 标准规范核对](条文补录1401.lean#L221) · [第 12 条 · 日数余量](条文补录001.lean#L680) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 条件义务](条文补录401.lean#L483) · [第 17 条 · 义务](行为规范001.lean#L666) · [第 18 条 · 须事先取得批准](条文补录1301.lean#L351) · [第 19 条 · 义务](行为规范001.lean#L670) · [第 20 条 · 义务](行为规范001.lean#L674) · [第 23 条 · 及时办理](条文补录1201.lean#L325) · [第 24 条 · 义务](行为规范001.lean#L678) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 28 条 · 条件义务](条文补录401.lean#L496) · [第 29 条 · 义务](行为规范001.lean#L682) · [第 32 条 · 分句条件义务](条文补录601.lean#L404) · [第 33 条 · 义务](行为规范001.lean#L686) · [第 34 条 · 并列两项任务](条文补录1101.lean#L481) · [第 35 条 · 日数余量](条文补录001.lean#L694) · [第 38 条 · 分句条件义务](条文补录601.lean#L417) · [第 40 条 · 任一情形](条文补录001.lean#L708) · [第 41 条 · 倍数罚款](条文补录101.lean#L286) · [第 44 条 · 罚款区间](数值规则.lean#L317) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L286) |
| [太原市城市地下管网条例](原文/太原市城市地下管网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03) | 73 | [第 4 条 · 并列原则核对](条文补录1401.lean#L234) · [第 5 条 · 义务](行为规范001.lean#L693) · [第 6 条 · 直接负责事项](条文补录801.lean#L416) · [第 7 条 · 直接负责事项](条文补录801.lean#L431) · [第 9 条 · 义务](行为规范001.lean#L697) · [第 12 条 · 书面方式](条文补录1201.lean#L338) · [第 13 条 · 分句条件义务](条文补录601.lean#L430) · [第 14 条 · 阶段义务](条文补录501.lean#L145) · [第 15 条 · 义务](行为规范001.lean#L701) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 条件义务](条文补录401.lean#L522) · [第 19 条 · 分项义务](条文补录301.lean#L539) · [第 21 条 · 义务](行为规范001.lean#L705) · [第 22 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 分句条件义务](条文补录601.lean#L443) · [第 25 条 · 阶段义务](条文补录501.lean#L171) · [第 27 条 · 分项义务](条文补录301.lean#L559) · [第 31 条 · 义务](行为规范001.lean#L709) · [第 34 条 · 条件义务](条文补录401.lean#L535) · [第 35 条 · 禁止](行为规范001.lean#L713) · [第 36 条 · 禁止行为](条文补录001.lean#L725) · [第 39 条 · 鼓励事项](条文补录1501.lean#L502) · [第 41 条 · 并列三项任务](条文补录1101.lean#L494) · [第 44 条 · 分项义务](条文补录301.lean#L577) · [第 45 条 · 分项义务](条文补录301.lean#L598) · [第 48 条 · 义务](行为规范001.lean#L717) · [第 49 条 · 义务](行为规范001.lean#L721) · [第 51 条 · 阶段义务](条文补录501.lean#L184) · [第 52 条 · 阶段义务](条文补录501.lean#L197) · [第 53 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 54 条 · 及时办理](条文补录1201.lean#L364) · [第 56 条 · 条件义务](条文补录401.lean#L548) · [第 58 条 · 义务](行为规范001.lean#L725) · [第 61 条 · 义务](行为规范001.lean#L729) · [第 63 条 · 法律法规转致](条文补录1001.lean#L299) · [第 68 条 · 罚款区间](数值规则.lean#L334) |
| [太原市城市房地产交易管理条例](原文/太原市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b) | 56 | [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 义务](行为规范001.lean#L736) · [第 6 条 · 分项义务](条文补录301.lean#L618) · [第 9 条 · 如实提供](条文补录1201.lean#L377) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 14 条 · 分项义务](条文补录301.lean#L637) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 义务](行为规范001.lean#L740) · [第 19 条 · 禁止行为](条文补录001.lean#L744) · [第 20 条 · 日数余量](条文补录001.lean#L762) · [第 21 条 · 期限余量](数值规则.lean#L347) · [第 22 条 · 工作日数余量](条文补录001.lean#L778) · [第 23 条 · 分项义务](条文补录301.lean#L659) · [第 26 条 · 分项义务](条文补录301.lean#L680) · [第 27 条 · 任一情形](条文补录001.lean#L792) · [第 28 条 · 工作日数余量](条文补录001.lean#L808) · [第 30 条 · 如实提供](条文补录1201.lean#L403) · [第 32 条 · 日数余量](条文补录001.lean#L822) · [第 33 条 · 分项义务](条文补录301.lean#L701) · [第 36 条 · 日数余量](条文补录001.lean#L836) · [第 39 条 · 日数余量](条文补录001.lean#L849) · [第 41 条 · 任一情形](条文补录001.lean#L863) · [第 42 条 · 义务](行为规范001.lean#L744) · [第 44 条 · 全部条件](条文补录001.lean#L881) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 48 条 · 禁止行为](条文补录001.lean#L899) · [第 50 条 · 条件许可行为](条文补录901.lean#L246) · [第 52 条 · 罚款区间](条文补录001.lean#L919) · [第 53 条 · 罚款区间](条文补录001.lean#L932) · [第 54 条 · 罚款区间](条文补录001.lean#L947) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L312) |
| [太原市城市排水管理条例](原文/太原市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56) | 53 | [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 义务](行为规范001.lean#L751) · [第 7 条 · 义务](行为规范001.lean#L755) · [第 8 条 · 条件义务](条文补录401.lean#L561) · [第 9 条 · 义务](行为规范001.lean#L759) · [第 12 条 · 日数余量](条文补录001.lean#L960) · [第 14 条 · 日数余量](条文补录001.lean#L975) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 18 条 · 义务](行为规范001.lean#L763) · [第 20 条 · 义务](行为规范001.lean#L767) · [第 21 条 · 义务](行为规范001.lean#L771) · [第 22 条 · 义务](行为规范001.lean#L775) · [第 23 条 · 义务](行为规范001.lean#L779) · [第 24 条 · 阶段义务](条文补录501.lean#L223) · [第 25 条 · 义务](行为规范001.lean#L783) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L377) · [第 29 条 · 义务](行为规范001.lean#L787) · [第 30 条 · 义务](行为规范001.lean#L791) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L236) · [第 34 条 · 期限余量](数值规则.lean#L361) · [第 38 条 · 禁止行为](条文补录001.lean#L990) · [第 40 条 · 义务](行为规范001.lean#L795) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 43 条 · 任一情形](条文补录001.lean#L1013) · [第 45 条 · 倍数罚款](条文补录101.lean#L300) · [第 47 条 · 罚款区间](条文补录001.lean#L1030) · [第 48 条 · 罚款区间](条文补录001.lean#L1043) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L338) |
| [太原市城市桥梁管理条例](原文/太原市城市桥梁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae) | 44 | [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 9 条 · 条件禁止](条文补录401.lean#L574) · [第 10 条 · 分项义务](条文补录301.lean#L725) · [第 14 条 · 义务](行为规范001.lean#L802) · [第 16 条 · 义务](行为规范001.lean#L806) · [第 17 条 · 义务](行为规范001.lean#L810) · [第 22 条 · 立即办理](条文补录1201.lean#L416) · [第 24 条 · 条件义务](条文补录401.lean#L587) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 30 条 · 分项义务](条文补录301.lean#L746) · [第 32 条 · 禁止行为](条文补录001.lean#L1056) · [第 33 条 · 禁止行为](条文补录001.lean#L1075) · [第 34 条 · 义务](行为规范001.lean#L814) · [第 36 条 · 罚款上限](条文补录101.lean#L314) · [第 38 条 · 罚款区间](数值规则.lean#L375) · [第 39 条 · 罚款区间](条文补录001.lean#L1094) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L351) |
| [太原市城市绿化条例](原文/太原市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217) | 55 | [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [第 8 条 · 并列两项任务](条文补录1101.lean#L507) · [第 11 条 · 条件义务](条文补录401.lean#L600) · [第 13 条 · 义务](行为规范001.lean#L821) · [第 15 条 · 数量下限](条文补录101.lean#L325) · [第 16 条 · 条件禁止](条文补录401.lean#L613) · [第 20 条 · 期限余量](数值规则.lean#L388) · [第 21 条 · 义务与禁止](条文补录601.lean#L508) · [第 23 条 · 并列义务](条文补录401.lean#L626) · [第 24 条 · 数量下限](条文补录101.lean#L342) · [第 28 条 · 会同办理](条文补录1201.lean#L429) · [第 30 条 · 会同办理](条文补录1201.lean#L442) · [第 31 条 · 鼓励事项](条文补录1501.lean#L516) · [第 35 条 · 数量上限](条文补录101.lean#L358) · [第 36 条 · 工作日数余量](条文补录001.lean#L1107) · [第 38 条 · 阶段义务](条文补录501.lean#L249) · [第 39 条 · 日数余量](条文补录001.lean#L1133) · [第 40 条 · 阶段义务](条文补录501.lean#L262) · [第 41 条 · 加强工作](条文补录1701.lean#L220) · [第 42 条 · 禁止行为](条文补录001.lean#L1146) · [第 43 条 · 条件义务](条文补录401.lean#L639) · [第 44 条 · 条件许可行为](条文补录901.lean#L259) · [第 46 条 · 罚款区间](条文补录001.lean#L1170) · [第 48 条 · 罚款区间](条文补录001.lean#L1183) · [第 49 条 · 罚款区间](条文补录001.lean#L1196) · [第 50 条 · 罚款区间](条文补录001.lean#L1213) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L364) |
| [太原市城市节约用水条例](原文/太原市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37) | 31 | [第 3 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 并列三项任务](条文补录1101.lean#L520) · [第 8 条 · 阶段义务](条文补录501.lean#L275) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 11 条 · 会同办理](条文补录1201.lean#L455) · [第 13 条 · 义务](行为规范001.lean#L828) · [第 16 条 · 条件义务](条文补录401.lean#L652) · [第 17 条 · 条件义务](条文补录401.lean#L665) · [第 18 条 · 义务](行为规范001.lean#L832) · [第 20 条 · 条件许可行为](条文补录901.lean#L272) · [第 21 条 · 并列两项任务](条文补录1101.lean#L533) · [第 22 条 · 义务](行为规范001.lean#L836) · [第 24 条 · 加强工作](条文补录1701.lean#L233) · [第 26 条 · 罚款区间](条文补录001.lean#L1226) · [第 27 条 · 罚款区间](条文补录001.lean#L1239) · [第 28 条 · 罚款区间](条文补录001.lean#L1252) · [第 29 条 · 罚款区间](数值规则.lean#L402) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L377) |
| [太原市城市规划条例](原文/太原市城市规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb) | 51 | [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 规划方案核对](条文补录1401.lean#L260) · [第 7 条 · 阶段义务](条文补录501.lean#L288) · [第 13 条 · 并列原则核对](条文补录1401.lean#L273) · [第 14 条 · 阶段义务](条文补录501.lean#L301) · [第 16 条 · 标准规范核对](条文补录1401.lean#L286) · [第 19 条 · 规划方案核对](条文补录1401.lean#L299) · [第 22 条 · 数量上限](条文补录101.lean#L372) · [第 23 条 · 义务](行为规范001.lean#L75) · [第 24 条 · 义务](行为规范001.lean#L79) · [第 25 条 · 阶段义务](条文补录501.lean#L314) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 31 条 · 数量上限](条文补录101.lean#L383) · [第 33 条 · 编制文件](条文补录1601.lean#L376) · [第 36 条 · 条件义务](条文补录401.lean#L678) · [第 39 条 · 数量上限](条文补录101.lean#L396) · [第 41 条 · 规划方案核对](条文补录1401.lean#L312) · [第 42 条 · 义务](行为规范001.lean#L83) · [第 44 条 · 条件许可行为](条文补录901.lean#L285) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L390) |
| [太原市城市道路管理条例](原文/太原市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54) | 32 | [第 3 条 · 直接负责事项](条文补录801.lean#L536) · [第 4 条 · 义务](行为规范001.lean#L843) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 10 条 · 条件义务](条文补录401.lean#L691) · [第 11 条 · 日数余量](条文补录001.lean#L1265) · [第 12 条 · 及时办理](条文补录1201.lean#L468) · [第 15 条 · 禁止行为](条文补录001.lean#L1280) · [第 16 条 · 阶段禁止](条文补录501.lean#L327) · [第 17 条 · 义务](行为规范001.lean#L847) · [第 18 条 · 条件义务](条文补录401.lean#L704) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 20 条 · 条件义务](条文补录401.lean#L730) · [第 22 条 · 条件义务](条文补录401.lean#L743) · [第 23 条 · 及时办理](条文补录1201.lean#L481) · [第 25 条 · 标准规范核对](条文补录1401.lean#L338) · [第 26 条 · 标准规范核对](条文补录1401.lean#L351) · [第 28 条 · 罚款区间](数值规则.lean#L415) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L416) |
| [太原市大数据发展促进条例](原文/太原市大数据发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L766) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 义务](行为规范001.lean#L854) · [第 8 条 · 阶段义务](条文补录501.lean#L340) · [第 11 条 · 加强工作](条文补录1701.lean#L246) · [第 13 条 · 并列三项任务](条文补录1101.lean#L546) · [第 17 条 · 并列两项任务](条文补录1101.lean#L559) · [第 18 条 · 加强工作](条文补录1701.lean#L259) · [第 19 条 · 义务](行为规范001.lean#L858) · [第 20 条 · 鼓励事项](条文补录1501.lean#L530) · [第 21 条 · 加强工作](条文补录1701.lean#L272) · [第 22 条 · 加强工作](条文补录1701.lean#L285) · [第 24 条 · 并列两项任务](条文补录1101.lean#L572) · [第 25 条 · 义务](行为规范001.lean#L862) · [第 26 条 · 支持事项](条文补录1501.lean#L544) · [第 27 条 · 支持事项](条文补录1501.lean#L558) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 32 条 · 施行日](条文补录001.lean#L1304) |
| [太原市大气污染防治条例](原文/太原市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L783) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 7 条 · 并列两项任务](条文补录1101.lean#L585) · [第 9 条 · 义务](行为规范001.lean#L869) · [第 10 条 · 并列两项任务](条文补录1101.lean#L598) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 15 条 · 两项禁止](条文补录601.lean#L547) · [第 16 条 · 及时办理](条文补录1201.lean#L507) · [第 19 条 · 条件禁止](条文补录401.lean#L756) · [第 23 条 · 分句条件义务](条文补录601.lean#L560) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 26 条 · 义务](行为规范001.lean#L873) · [第 27 条 · 义务](行为规范001.lean#L877) · [第 28 条 · 并列三项任务](条文补录1101.lean#L611) · [第 29 条 · 加强工作](条文补录1701.lean#L298) · [第 30 条 · 加强工作](条文补录1701.lean#L311) · [第 32 条 · 并列三项任务](条文补录1101.lean#L624) · [第 34 条 · 阶段义务](条文补录501.lean#L353) · [第 37 条 · 罚款区间](条文补录001.lean#L1317) · [第 38 条 · 罚款区间](数值规则.lean#L433) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L442) |
| [太原市天然林保护条例](原文/太原市天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7) | 29 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 7 条 · 义务](行为规范001.lean#L90) · [第 8 条 · 制定文件](条文补录1601.lean#L428) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 11 条 · 义务](行为规范001.lean#L94) · [第 13 条 · 分句条件义务](条文补录601.lean#L573) · [第 16 条 · 义务](行为规范001.lean#L98) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 18 条 · 规定要求核对](条文补录1401.lean#L364) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 23 条 · 倍数罚款](条文补录101.lean#L410) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [太原市奖励和保护见义勇为人员条例](原文/太原市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8) | 24 | [第 5 条 · 义务](行为规范001.lean#L105) · [第 11 条 · 及时办理](条文补录1201.lean#L520) |
| [太原市学前教育管理条例](原文/太原市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f) | 41 | [第 6 条 · 义务](行为规范001.lean#L884) · [第 7 条 · 职责分工事项](条文补录801.lean#L596) · [第 9 条 · 全部条件](条文补录001.lean#L1330) · [第 11 条 · 义务](行为规范001.lean#L888) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 15 条 · 义务](行为规范001.lean#L892) · [第 16 条 · 规定要求核对](条文补录1401.lean#L377) · [第 19 条 · 义务](行为规范001.lean#L896) · [第 21 条 · 义务](行为规范001.lean#L900) · [第 22 条 · 义务](行为规范001.lean#L904) · [第 23 条 · 义务](行为规范001.lean#L908) · [第 26 条 · 制定文件](条文补录1601.lean#L441) · [第 31 条 · 禁止](行为规范001.lean#L912) · [第 33 条 · 分句条件禁止](条文补录601.lean#L586) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 35 条 · 禁止](行为规范001.lean#L916) · [第 38 条 · 任一情形](条文补录001.lean#L1347) |
| [太原市学校安全条例](原文/太原市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4) | 57 | [第 2 条 · 地域和事项](条文补录301.lean#L799) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 9 条 · 义务](行为规范001.lean#L923) · [第 10 条 · 并列义务](条文补录401.lean#L769) · [第 15 条 · 条件义务](条文补录401.lean#L782) · [第 17 条 · 条件义务](条文补录401.lean#L795) · [第 18 条 · 义务](行为规范001.lean#L927) · [第 19 条 · 义务](行为规范001.lean#L931) · [第 20 条 · 义务](行为规范001.lean#L935) · [第 21 条 · 义务](行为规范001.lean#L939) · [第 22 条 · 义务](行为规范001.lean#L943) · [第 24 条 · 标准规范核对](条文补录1401.lean#L390) · [第 25 条 · 周期办理](条文补录1201.lean#L533) · [第 27 条 · 义务](行为规范001.lean#L947) · [第 28 条 · 义务](行为规范001.lean#L951) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 31 条 · 并列两项任务](条文补录1101.lean#L637) · [第 32 条 · 义务](行为规范001.lean#L955) · [第 33 条 · 义务](行为规范001.lean#L959) · [第 36 条 · 义务与禁止](条文补录601.lean#L599) · [第 37 条 · 制定文件](条文补录1601.lean#L467) · [第 39 条 · 义务](行为规范001.lean#L963) · [第 40 条 · 义务](行为规范001.lean#L967) · [第 41 条 · 义务](行为规范001.lean#L971) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L546) · [第 43 条 · 分项义务](条文补录301.lean#L818) · [第 44 条 · 义务](行为规范001.lean#L975) · [第 45 条 · 条件义务](条文补录401.lean#L808) · [第 46 条 · 阶段义务](条文补录501.lean#L366) · [第 47 条 · 立即办理](条文补录1201.lean#L559) · [第 49 条 · 任一情形](条文补录001.lean#L1366) · [第 50 条 · 及时办理](条文补录1201.lean#L572) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 57 条 · 施行日](条文补录001.lean#L1388) |
| [太原市客运出租汽车服务管理条例](原文/太原市客运出租汽车服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L838) · [第 4 条 · 并列原则核对](条文补录1401.lean#L403) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 8 条 · 鼓励事项](条文补录1501.lean#L572) · [第 9 条 · 义务](行为规范001.lean#L982) · [第 10 条 · 条件义务](条文补录401.lean#L821) · [第 11 条 · 数量上限](条文补录101.lean#L426) · [第 12 条 · 全部条件](条文补录001.lean#L1401) · [第 13 条 · 日数余量](条文补录001.lean#L1421) · [第 14 条 · 全部条件](条文补录001.lean#L1442) · [第 15 条 · 义务](行为规范001.lean#L986) · [第 16 条 · 分项义务](条文补录301.lean#L854) · [第 18 条 · 条件禁止](条文补录401.lean#L834) · [第 19 条 · 提前量](条文补录101.lean#L438) · [第 20 条 · 期限余量](数值规则.lean#L446) · [第 22 条 · 分项义务](条文补录301.lean#L875) · [第 23 条 · 禁止行为](条文补录001.lean#L1465) · [第 24 条 · 分项义务](条文补录301.lean#L899) · [第 25 条 · 任一情形](条文补录001.lean#L1485) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L520) · [第 31 条 · 分项义务](条文补录301.lean#L926) · [第 32 条 · 义务](行为规范001.lean#L990) · [第 35 条 · 义务](行为规范001.lean#L994) · [第 36 条 · 工作日数余量](条文补录001.lean#L1502) · [第 37 条 · 任一情形](条文补录001.lean#L1516) · [第 38 条 · 任一情形](条文补录001.lean#L1534) · [第 40 条 · 罚款区间](条文补录001.lean#L1553) · [第 41 条 · 罚款区间](条文补录001.lean#L1566) · [第 42 条 · 罚款区间](条文补录001.lean#L1582) · [第 43 条 · 任一情形](条文补录001.lean#L1596) · [第 45 条 · 任一情形](条文补录001.lean#L1611) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L533) |
| [太原市崛山围山景区建设和管理办法](原文/太原市崛山围山景区建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9) | 31 | [第 4 条 · 并列原则核对](条文补录1401.lean#L416) · [第 5 条 · 义务](行为规范001.lean#L1001) · [第 9 条 · 义务](行为规范001.lean#L1005) · [第 11 条 · 义务](行为规范001.lean#L1009) · [第 12 条 · 禁止](行为规范001.lean#L1013) · [第 13 条 · 义务](行为规范001.lean#L1017) · [第 14 条 · 义务](行为规范001.lean#L1021) · [第 15 条 · 义务](行为规范001.lean#L1025) · [第 16 条 · 义务](行为规范001.lean#L1029) · [第 17 条 · 义务](行为规范001.lean#L1033) · [第 18 条 · 条件义务](条文补录401.lean#L847) · [第 19 条 · 及时办理](条文补录1201.lean#L585) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 21 条 · 义务](行为规范001.lean#L1037) · [第 22 条 · 义务](行为规范001.lean#L1041) · [第 27 条 · 任一情形](条文补录001.lean#L1631) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L546) |
| [太原市市容和环境卫生管理办法](原文/太原市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686) | 62 | [第 3 条 · 直接负责事项](条文补录801.lean#L641) · [第 4 条 · 义务](行为规范001.lean#L1048) · [第 6 条 · 义务](行为规范001.lean#L1052) · [第 7 条 · 并列两项任务](条文补录1101.lean#L650) · [第 9 条 · 标准规范核对](条文补录1401.lean#L429) · [第 10 条 · 义务](行为规范001.lean#L1056) · [第 13 条 · 条件许可行为](条文补录901.lean#L298) · [第 15 条 · 标准规范核对](条文补录1401.lean#L442) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 19 条 · 分句条件义务](条文补录601.lean#L612) · [第 21 条 · 禁止](行为规范001.lean#L1060) · [第 24 条 · 禁止](行为规范001.lean#L1064) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 26 条 · 禁止](行为规范001.lean#L1068) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 30 条 · 分句条件义务](条文补录601.lean#L625) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 35 条 · 条件义务](条文补录401.lean#L860) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 45 条 · 义务](行为规范001.lean#L1072) · [第 51 条 · 任一情形](条文补录001.lean#L1646) · [第 52 条 · 罚款区间](条文补录001.lean#L1668) · [第 53 条 · 罚款区间](数值规则.lean#L459) · [第 54 条 · 任一情形](条文补录001.lean#L1681) · [第 55 条 · 罚款区间](条文补录001.lean#L1698) · [第 56 条 · 罚款上限](条文补录101.lean#L449) · [第 57 条 · 任一情形](条文补录001.lean#L1711) · [第 58 条 · 罚款区间](条文补录001.lean#L1727) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L572) |
| [太原市户外广告设施设置管理办法](原文/太原市户外广告设施设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L947) · [第 7 条 · 规定要求核对](条文补录1401.lean#L455) · [第 8 条 · 直接负责事项](条文补录801.lean#L656) · [第 9 条 · 主体权利行使](条文补录901.lean#L311) · [第 11 条 · 任一情形](条文补录001.lean#L1749) · [第 14 条 · 义务](行为规范001.lean#L1079) · [第 18 条 · 义务](行为规范001.lean#L1083) · [第 23 条 · 日数余量](条文补录001.lean#L1769) · [第 24 条 · 分句条件义务](条文补录601.lean#L638) · [第 25 条 · 分句条件义务](条文补录601.lean#L651) · [第 26 条 · 分句条件义务](条文补录601.lean#L664) · [第 28 条 · 义务](行为规范001.lean#L1087) · [第 32 条 · 罚款区间](数值规则.lean#L472) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 36 条 · 条件许可行为](条文补录901.lean#L324) |
| [太原市文明行为促进条例](原文/太原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L963) · [第 6 条 · 直接负责事项](条文补录801.lean#L686) · [第 7 条 · 义务](行为规范001.lean#L1094) · [第 9 条 · 义务](行为规范001.lean#L1098) · [第 15 条 · 条件义务](条文补录401.lean#L873) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 20 条 · 并列两项任务](条文补录1101.lean#L663) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L493) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 24 条 · 义务](行为规范001.lean#L1102) · [第 25 条 · 义务](行为规范001.lean#L1106) · [第 26 条 · 义务](行为规范001.lean#L1110) · [第 27 条 · 主体许可行为](条文补录901.lean#L337) · [第 30 条 · 制定文件](条文补录1601.lean#L519) · [第 34 条 · 任一情形](条文补录001.lean#L1782) · [第 35 条 · 任一情形](条文补录001.lean#L1800) · [第 36 条 · 罚款区间](条文补录001.lean#L1817) · [第 37 条 · 罚款区间](数值规则.lean#L488) · [第 39 条 · 罚款区间](条文补录001.lean#L1830) · [第 40 条 · 任一情形](条文补录001.lean#L1843) · [第 41 条 · 罚款区间](条文补录001.lean#L1859) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 43 条 · 法律法规转致](条文补录1001.lean#L624) · [第 45 条 · 施行日](条文补录001.lean#L1872) |
| [太原市文物保护和管理办法](原文/太原市文物保护和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc) | 30 | [第 3 条 · 直接负责事项](条文补录801.lean#L701) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 7 条 · 义务](行为规范001.lean#L1117) · [第 8 条 · 周期办理](条文补录1201.lean#L624) · [第 9 条 · 义务](行为规范001.lean#L1121) · [第 11 条 · 条件许可行为](条文补录901.lean#L350) · [第 12 条 · 禁止行为](条文补录001.lean#L1885) · [第 13 条 · 义务](行为规范001.lean#L1125) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 17 条 · 义务](行为规范001.lean#L1129) · [第 19 条 · 义务](行为规范001.lean#L1133) · [第 20 条 · 鼓励事项](条文补录1501.lean#L586) · [第 22 条 · 日数余量](条文补录001.lean#L1903) · [第 23 条 · 期限余量](数值规则.lean#L501) · [第 25 条 · 条件许可行为](条文补录901.lean#L363) · [第 26 条 · 分句条件禁止](条文补录601.lean#L729) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L637) |
| [太原市晋祠保护条例](原文/太原市晋祠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae) | 23 | [第 7 条 · 义务](行为规范001.lean#L1140) · [第 8 条 · 义务](行为规范001.lean#L1144) · [第 9 条 · 义务](行为规范001.lean#L1148) · [第 10 条 · 义务](行为规范001.lean#L1152) · [第 11 条 · 禁止行为](条文补录001.lean#L1918) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 17 条 · 禁止行为](条文补录001.lean#L1937) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 19 条 · 罚款上限](条文补录101.lean#L460) · [第 20 条 · 罚款区间](数值规则.lean#L514) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L650) |
| [太原市晋祠泉域水资源保护条例](原文/太原市晋祠泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610) | 28 | [第 4 条 · 加强工作](条文补录1701.lean#L324) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 8 条 · 分项禁止](条文补录301.lean#L979) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L379) · [第 19 条 · 义务](行为规范001.lean#L1159) · [第 20 条 · 条件义务](条文补录401.lean#L886) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 23 条 · 任一情形](条文补录001.lean#L1955) · [第 24 条 · 罚款区间](数值规则.lean#L527) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L663) |
| [太原市晋阳古城遗址保护管理条例](原文/太原市晋阳古城遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31) | 29 | [第 4 条 · 义务](行为规范001.lean#L112) · [第 5 条 · 职责分工事项](条文补录801.lean#L731) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 9 条 · 义务](行为规范001.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L728) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 20 条 · 义务](行为规范001.lean#L124) · [第 21 条 · 及时办理](条文补录1201.lean#L637) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 23 条 · 支持事项](条文补录1501.lean#L628) · [第 24 条 · 并列义务](条文补录401.lean#L899) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L676) |
| [太原市晋阳湖生态保护与修复条例](原文/太原市晋阳湖生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405) | 37 | [第 4 条 · 义务](行为规范001.lean#L1166) · [第 5 条 · 职责分工事项](条文补录801.lean#L746) · [第 7 条 · 组织活动](条文补录1701.lean#L337) · [第 8 条 · 主体权利行使](条文补录901.lean#L376) · [第 9 条 · 义务](行为规范001.lean#L1170) · [第 11 条 · 分项义务](条文补录301.lean#L1009) · [第 18 条 · 禁止行为](条文补录001.lean#L1972) · [第 19 条 · 禁止行为](条文补录001.lean#L1990) · [第 21 条 · 分句条件禁止](条文补录601.lean#L755) · [第 22 条 · 义务](行为规范001.lean#L1174) · [第 24 条 · 并列两项任务](条文补录1101.lean#L676) · [第 25 条 · 并列四项任务](条文补录1101.lean#L689) · [第 27 条 · 义务](行为规范001.lean#L1178) · [第 31 条 · 义务](行为规范001.lean#L1182) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 33 条 · 义务](行为规范001.lean#L1186) · [第 35 条 · 罚款区间](数值规则.lean#L540) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 37 条 · 施行日](条文补录001.lean#L2014) |
| [太原市机动车和非道路移动机械排气污染防治办法](原文/太原市机动车和非道路移动机械排气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61) | 42 | [第 4 条 · 义务](行为规范001.lean#L1193) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 并列四项任务](条文补录1101.lean#L702) · [第 7 条 · 加强工作](条文补录1701.lean#L350) · [第 9 条 · 义务](行为规范001.lean#L1197) · [第 10 条 · 鼓励事项](条文补录1501.lean#L642) · [第 11 条 · 阶段义务](条文补录501.lean#L392) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 17 条 · 条件禁止](条文补录401.lean#L912) · [第 20 条 · 主体许可行为](条文补录901.lean#L389) · [第 21 条 · 分句条件义务](条文补录601.lean#L768) · [第 22 条 · 分项义务](条文补录301.lean#L1029) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 28 条 · 分项义务](条文补录301.lean#L1050) · [第 29 条 · 义务](行为规范001.lean#L1201) · [第 31 条 · 并列两项任务](条文补录1101.lean#L715) · [第 32 条 · 社会公开](条文补录1201.lean#L650) · [第 33 条 · 阶段义务](条文补录501.lean#L405) · [第 35 条 · 罚款区间](数值规则.lean#L553) · [第 36 条 · 任一情形](条文补录001.lean#L2027) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [太原市森林防火条例](原文/太原市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L1069) · [第 5 条 · 职责分工事项](条文补录801.lean#L776) · [第 8 条 · 并列五项任务](条文补录1101.lean#L728) · [第 13 条 · 禁止行为](条文补录001.lean#L2045) · [第 17 条 · 义务与禁止](条文补录601.lean#L781) · [第 18 条 · 并列义务](条文补录401.lean#L925) · [第 19 条 · 条件义务](条文补录401.lean#L938) · [第 21 条 · 编制文件](条文补录1601.lean#L558) · [第 22 条 · 立即办理](条文补录1201.lean#L663) · [第 23 条 · 阶段义务](条文补录501.lean#L418) · [第 29 条 · 并列义务](条文补录401.lean#L951) · [第 32 条 · 周期办理](条文补录1201.lean#L676) · [第 33 条 · 并列义务](条文补录401.lean#L964) · [第 34 条 · 阶段义务](条文补录501.lean#L431) · [第 37 条 · 及时办理](条文补录1201.lean#L689) · [第 40 条 · 罚款区间](条文补录001.lean#L2062) · [第 41 条 · 罚款区间](数值规则.lean#L566) · [第 42 条 · 罚款区间](条文补录001.lean#L2075) · [第 43 条 · 罚款区间](条文补录001.lean#L2088) |
| [太原市残疾人保障条例](原文/太原市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32) | 55 | [第 3 条 · 加强工作](条文补录1701.lean#L363) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 并列义务](条文补录401.lean#L977) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 10 条 · 并列两项任务](条文补录1101.lean#L741) · [第 13 条 · 并列两项任务](条文补录1101.lean#L754) · [第 14 条 · 分句条件义务](条文补录601.lean#L794) · [第 15 条 · 并列义务](条文补录401.lean#L990) · [第 18 条 · 并列义务](条文补录401.lean#L1003) · [第 20 条 · 加强工作](条文补录1701.lean#L376) · [第 21 条 · 鼓励事项](条文补录1501.lean#L656) · [第 25 条 · 并列义务](条文补录401.lean#L1016) · [第 29 条 · 并列义务](条文补录401.lean#L1029) · [第 35 条 · 条件义务](条文补录401.lean#L1042) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 44 条 · 比例下限](条文补录101.lean#L471) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 46 条 · 标准规范核对](条文补录1401.lean#L468) · [第 47 条 · 禁止](行为规范001.lean#L1208) · [第 50 条 · 条件义务](条文补录401.lean#L1055) · [第 52 条 · 任一情形](条文补录001.lean#L2101) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L715) |
| [太原市殡葬管理办法](原文/太原市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d) | 34 | [第 4 条 · 直接负责事项](条文补录801.lean#L791) · [第 7 条 · 普遍禁止](条文补录701.lean#L170) · [第 8 条 · 数量上限](条文补录101.lean#L494) · [第 9 条 · 日数余量](条文补录001.lean#L2121) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 16 条 · 阶段义务](条文补录501.lean#L444) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 19 条 · 加强工作](条文补录1701.lean#L389) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 23 条 · 义务](行为规范001.lean#L1215) · [第 25 条 · 罚款区间](数值规则.lean#L579) · [第 26 条 · 倍数罚款](条文补录101.lean#L506) · [第 27 条 · 任一情形](条文补录001.lean#L2138) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L741) |
| [太原市法律援助条例](原文/太原市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L1085) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 7 条 · 并列两项任务](条文补录1101.lean#L767) · [第 20 条 · 阶段义务](条文补录501.lean#L457) · [第 21 条 · 工作日数余量](条文补录001.lean#L2154) · [第 22 条 · 期限余量](数值规则.lean#L597) · [第 23 条 · 任一情形](条文补录001.lean#L2169) · [第 26 条 · 日数余量](条文补录001.lean#L2186) · [第 28 条 · 并列义务](条文补录401.lean#L1068) · [第 30 条 · 日数余量](条文补录001.lean#L2199) · [第 31 条 · 义务](行为规范001.lean#L1222) · [第 33 条 · 分项义务](条文补录301.lean#L1101) · [第 35 条 · 分项义务](条文补录301.lean#L1121) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L754) |
| [太原市流动人口服务管理条例](原文/太原市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L1140) · [第 4 条 · 并列原则核对](条文补录1401.lean#L481) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 直接负责事项](条文补录801.lean#L821) · [第 7 条 · 村居委员会职责](条文补录701.lean#L183) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 10 条 · 日数余量](条文补录001.lean#L2213) · [第 11 条 · 工作日数余量](条文补录001.lean#L2227) · [第 14 条 · 工作日数余量](条文补录001.lean#L2241) · [第 15 条 · 义务](行为规范002.lean#L12) · [第 16 条 · 期限余量](数值规则.lean#L611) · [第 17 条 · 未满周岁](条文补录101.lean#L521) · [第 18 条 · 两项禁止](条文补录601.lean#L807) · [第 19 条 · 工作日数余量](条文补录001.lean#L2255) · [第 20 条 · 条件义务](条文补录401.lean#L1081) · [第 21 条 · 工作日数余量](条文补录001.lean#L2270) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 29 条 · 规定要求核对](条文补录1401.lean#L494) · [第 30 条 · 义务](行为规范002.lean#L16) · [第 31 条 · 义务](行为规范002.lean#L20) · [第 32 条 · 义务](行为规范002.lean#L24) · [第 33 条 · 义务](行为规范002.lean#L28) · [第 34 条 · 义务](行为规范002.lean#L32) · [第 37 条 · 任一情形](条文补录001.lean#L2284) · [第 38 条 · 罚款上限](条文补录101.lean#L533) · [第 39 条 · 罚款区间](条文补录001.lean#L2302) |
| [太原市海绵城市建设管理条例](原文/太原市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L1156) · [第 4 条 · 义务](行为规范002.lean#L39) · [第 5 条 · 职责分工事项](条文补录801.lean#L836) · [第 7 条 · 规定要求核对](条文补录1401.lean#L507) · [第 9 条 · 义务](行为规范002.lean#L43) · [第 10 条 · 义务](行为规范002.lean#L47) · [第 11 条 · 条件义务](条文补录401.lean#L1094) · [第 14 条 · 义务](行为规范002.lean#L51) · [第 15 条 · 标准规范核对](条文补录1401.lean#L520) · [第 16 条 · 并列义务](条文补录401.lean#L1107) · [第 19 条 · 义务](行为规范002.lean#L55) · [第 21 条 · 义务](行为规范002.lean#L59) · [第 23 条 · 禁止](行为规范002.lean#L63) · [第 24 条 · 并列两项任务](条文补录1101.lean#L780) · [第 25 条 · 并列两项任务](条文补录1101.lean#L793) · [第 26 条 · 义务](行为规范002.lean#L67) · [第 27 条 · 义务](行为规范002.lean#L71) · [第 29 条 · 义务](行为规范002.lean#L75) · [第 30 条 · 义务](行为规范002.lean#L79) · [第 31 条 · 义务](行为规范002.lean#L83) · [第 32 条 · 义务](行为规范002.lean#L87) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 39 条 · 施行日](条文补录001.lean#L2319) |
| [太原市物业管理条例](原文/太原市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57) | 66 | [第 2 条 · 地域和事项](条文补录301.lean#L1173) · [第 3 条 · 并列原则核对](条文补录1401.lean#L533) · [第 4 条 · 直接负责事项](条文补录801.lean#L851) · [第 5 条 · 直接负责事项](条文补录801.lean#L866) · [第 7 条 · 义务](行为规范002.lean#L94) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 11 条 · 义务](行为规范002.lean#L98) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 13 条 · 日数余量](条文补录001.lean#L2332) · [第 16 条 · 条件许可行为](条文补录901.lean#L402) · [第 17 条 · 日数余量](条文补录001.lean#L2351) · [第 18 条 · 日数余量](条文补录001.lean#L2366) · [第 19 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 20 条 · 书面方式](条文补录1201.lean#L702) · [第 21 条 · 分项禁止](条文补录301.lean#L1190) · [第 22 条 · 期限余量](数值规则.lean#L624) · [第 23 条 · 分项义务](条文补录301.lean#L1212) · [第 24 条 · 日数余量](条文补录001.lean#L2387) · [第 25 条 · 逐年办理](条文补录1201.lean#L715) · [第 30 条 · 条件义务](条文补录401.lean#L1120) · [第 32 条 · 主体许可行为](条文补录901.lean#L415) · [第 34 条 · 禁止行为](条文补录001.lean#L2402) · [第 35 条 · 阶段义务](条文补录501.lean#L470) · [第 37 条 · 义务](行为规范002.lean#L102) · [第 39 条 · 规定要求核对](条文补录1401.lean#L546) · [第 40 条 · 分项禁止](条文补录301.lean#L1234) · [第 41 条 · 义务与禁止](条文补录601.lean#L833) · [第 42 条 · 分句条件义务](条文补录601.lean#L846) · [第 44 条 · 义务](行为规范002.lean#L106) · [第 45 条 · 义务](行为规范002.lean#L110) · [第 48 条 · 工作日数余量](条文补录001.lean#L2422) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 56 条 · 日数余量](条文补录001.lean#L2445) · [第 57 条 · 罚款区间](条文补录001.lean#L2459) · [第 58 条 · 罚款区间](条文补录001.lean#L2472) · [第 61 条 · 任一情形](条文补录001.lean#L2485) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L780) |
| [太原市献血条例](原文/太原市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52) | 50 | [第 6 条 · 职责分工事项](条文补录801.lean#L881) · [第 8 条 · 及时办理](条文补录1201.lean#L728) · [第 9 条 · 鼓励事项](条文补录1501.lean#L670) · [第 10 条 · 并列两项任务](条文补录1101.lean#L806) · [第 11 条 · 免费办理](条文补录1201.lean#L741) · [第 14 条 · 义务](行为规范002.lean#L117) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 24 条 · 制定文件](条文补录1601.lean#L701) · [第 25 条 · 义务](行为规范002.lean#L121) · [第 26 条 · 规定要求核对](条文补录1401.lean#L559) · [第 28 条 · 阶段义务](条文补录501.lean#L483) · [第 29 条 · 规定要求核对](条文补录1401.lean#L572) · [第 30 条 · 义务](行为规范002.lean#L125) · [第 34 条 · 并列三项任务](条文补录1101.lean#L819) · [第 39 条 · 义务](行为规范002.lean#L129) · [第 40 条 · 义务](行为规范002.lean#L133) · [第 42 条 · 阶段义务](条文补录501.lean#L496) · [第 44 条 · 罚款区间](条文补录001.lean#L2501) · [第 45 条 · 罚款区间](数值规则.lean#L644) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L806) |
| [太原市生活垃圾分类管理条例](原文/太原市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560) | 45 | [第 4 条 · 并列原则核对](条文补录1401.lean#L585) · [第 5 条 · 义务](行为规范002.lean#L140) · [第 6 条 · 直接负责事项](条文补录801.lean#L896) · [第 9 条 · 并列两项任务](条文补录1101.lean#L832) · [第 10 条 · 鼓励事项](条文补录1501.lean#L684) · [第 11 条 · 义务](行为规范002.lean#L144) · [第 14 条 · 义务](行为规范002.lean#L148) · [第 15 条 · 义务](行为规范002.lean#L152) · [第 16 条 · 并列三项任务](条文补录1101.lean#L845) · [第 24 条 · 义务](行为规范002.lean#L156) · [第 25 条 · 义务](行为规范002.lean#L160) · [第 29 条 · 分项义务](条文补录301.lean#L1261) · [第 30 条 · 数量上限](条文补录101.lean#L547) · [第 31 条 · 分项义务](条文补录301.lean#L1282) · [第 33 条 · 分句条件义务](条文补录601.lean#L859) · [第 34 条 · 并列义务](条文补录401.lean#L1133) · [第 36 条 · 义务](行为规范002.lean#L164) · [第 39 条 · 义务](行为规范002.lean#L168) · [第 43 条 · 罚款区间](数值规则.lean#L657) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L819) |
| [太原市电动自行车管理条例](原文/太原市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1303) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L175) · [第 7 条 · 鼓励事项](条文补录1501.lean#L698) · [第 9 条 · 标准规范核对](条文补录1401.lean#L598) · [第 10 条 · 义务](行为规范002.lean#L179) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 12 条 · 分项禁止](条文补录301.lean#L1319) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 14 条 · 直接负责事项](条文补录801.lean#L926) · [第 15 条 · 期限余量](数值规则.lean#L672) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 17 条 · 条件义务](条文补录401.lean#L1146) · [第 19 条 · 列举情形之一](条文补录301.lean#L1339) · [第 22 条 · 义务](行为规范002.lean#L183) · [第 24 条 · 年满周岁](条文补录101.lean#L565) · [第 25 条 · 禁止行为](条文补录001.lean#L2517) · [第 26 条 · 条件义务](条文补录401.lean#L1159) · [第 28 条 · 加强工作](条文补录1701.lean#L402) · [第 30 条 · 并列两项任务](条文补录1101.lean#L858) · [第 31 条 · 并列两项任务](条文补录1101.lean#L871) · [第 32 条 · 义务](行为规范002.lean#L187) · [第 33 条 · 义务](行为规范002.lean#L191) · [第 34 条 · 义务](行为规范002.lean#L195) · [第 35 条 · 义务](行为规范002.lean#L199) · [第 36 条 · 义务](行为规范002.lean#L203) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 39 条 · 任一情形](条文补录001.lean#L2543) · [第 40 条 · 任一情形](条文补录001.lean#L2562) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 45 条 · 义务](行为规范002.lean#L207) |
| [太原市电梯安全管理条例](原文/太原市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L1358) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 4 条 · 直接负责事项](条文补录801.lean#L941) · [第 5 条 · 义务](行为规范002.lean#L214) · [第 6 条 · 义务](行为规范002.lean#L218) · [第 7 条 · 义务](行为规范002.lean#L222) · [第 8 条 · 鼓励事项](条文补录1501.lean#L712) · [第 9 条 · 义务](行为规范002.lean#L226) · [第 10 条 · 标准规范核对](条文补录1401.lean#L611) · [第 11 条 · 并列两项任务](条文补录1101.lean#L884) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 15 条 · 数量下限](条文补录101.lean#L584) · [第 16 条 · 日数余量](条文补录001.lean#L2580) · [第 17 条 · 并列原则核对](条文补录1401.lean#L624) · [第 20 条 · 分项义务](条文补录301.lean#L1375) · [第 21 条 · 数量下限](条文补录101.lean#L597) · [第 22 条 · 加强工作](条文补录1701.lean#L415) · [第 23 条 · 日数余量](条文补录001.lean#L2597) · [第 24 条 · 分项禁止](条文补录301.lean#L1394) · [第 26 条 · 日数余量](条文补录001.lean#L2611) · [第 27 条 · 两项禁止](条文补录601.lean#L898) · [第 28 条 · 数量下限](条文补录101.lean#L611) · [第 29 条 · 义务](行为规范002.lean#L230) · [第 32 条 · 义务](行为规范002.lean#L234) · [第 34 条 · 任一情形](条文补录001.lean#L2626) · [第 35 条 · 任一情形](条文补录001.lean#L2644) · [第 36 条 · 日数余量](条文补录001.lean#L2661) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 39 条 · 义务](行为规范002.lean#L238) · [第 40 条 · 义务](行为规范002.lean#L242) · [第 41 条 · 及时办理](条文补录1201.lean#L754) · [第 42 条 · 数量上限](条文补录101.lean#L633) · [第 43 条 · 逐年办理](条文补录1201.lean#L767) · [第 44 条 · 条件义务](条文补录401.lean#L1172) · [第 45 条 · 义务](行为规范002.lean#L246) · [第 48 条 · 罚款区间](条文补录001.lean#L2674) · [第 49 条 · 罚款区间](条文补录001.lean#L2687) · [第 50 条 · 罚款区间](条文补录001.lean#L2700) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L845) · [53](施行日期.lean#L1) |
| [太原市禁止燃放烟花爆竹的规定](原文/太原市禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e) | 12 | [第 2 条 · 直接负责事项](条文补录801.lean#L956) · [第 6 条 · 罚款区间](数值规则.lean#L689) · [第 7 条 · 刑事责任分支](条文补录1001.lean#L858) |
| [太原市科学技术经费投入和管理条例](原文/太原市科学技术经费投入和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000) | 44 | [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 15 条 · 及时办理](条文补录1201.lean#L780) · [第 17 条 · 义务](行为规范001.lean#L131) · [第 23 条 · 并列两项任务](条文补录1101.lean#L897) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 33 条 · 书面方式](条文补录1201.lean#L793) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 36 条 · 周期办理](条文补录1201.lean#L806) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L897) |
| [太原市科技资源开放共享条例](原文/太原市科技资源开放共享条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b) | 19 | [第 4 条 · 并列义务](条文补录401.lean#L1185) · [第 5 条 · 直接负责事项](条文补录801.lean#L986) · [第 6 条 · 义务](行为规范001.lean#L138) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 8 条 · 义务](行为规范001.lean#L142) · [第 13 条 · 条件义务](条文补录401.lean#L1198) · [第 14 条 · 分句条件义务](条文补录601.lean#L924) · [第 16 条 · 义务](行为规范001.lean#L146) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L910) |
| [太原市科技风险投资促进条例](原文/太原市科技风险投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L1419) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 6 条 · 直接负责事项](条文补录801.lean#L1001) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L726) · [第 9 条 · 主体许可行为](条文补录901.lean#L428) · [第 12 条 · 义务](行为规范001.lean#L153) · [第 13 条 · 义务](行为规范001.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L161) · [第 18 条 · 数量下限](条文补录101.lean#L644) · [第 19 条 · 义务](行为规范001.lean#L165) · [第 20 条 · 并列原则核对](条文补录1401.lean#L637) · [第 25 条 · 义务](行为规范001.lean#L169) · [第 26 条 · 义务](行为规范001.lean#L173) · [第 33 条 · 鼓励事项](条文补录1501.lean#L740) · [第 34 条 · 并列两项任务](条文补录1101.lean#L910) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 37 条 · 并列两项任务](条文补录1101.lean#L923) · [第 39 条 · 组织活动](条文补录1701.lean#L428) · [第 42 条 · 义务](行为规范001.lean#L177) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L923) |
| [太原市终身教育促进条例](原文/太原市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9) | 35 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 鼓励事项](条文补录1501.lean#L768) · [第 6 条 · 加强工作](条文补录1701.lean#L441) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 9 条 · 分项义务](条文补录301.lean#L1456) · [第 11 条 · 鼓励事项](条文补录1501.lean#L782) · [第 12 条 · 并列两项任务](条文补录1101.lean#L936) · [第 13 条 · 直接负责事项](条文补录801.lean#L1031) · [第 14 条 · 并列两项任务](条文补录1101.lean#L949) · [第 15 条 · 直接负责事项](条文补录801.lean#L1046) · [第 17 条 · 会同办理](条文补录1201.lean#L832) · [第 19 条 · 鼓励事项](条文补录1501.lean#L796) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 22 条 · 义务](行为规范001.lean#L184) · [第 23 条 · 鼓励事项](条文补录1501.lean#L810) · [第 24 条 · 加强工作](条文补录1701.lean#L454) · [第 25 条 · 加强工作](条文补录1701.lean#L467) · [第 28 条 · 并列义务](条文补录401.lean#L1250) · [第 29 条 · 并列义务](条文补录401.lean#L1263) · [第 30 条 · 并列义务](条文补录401.lean#L1276) · [第 31 条 · 禁止](行为规范001.lean#L188) |
| [太原市绿色转型促进条例](原文/太原市绿色转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3) | 56 | [第 2 条 · 义务](行为规范002.lean#L276) · [第 5 条 · 职责分工事项](条文补录801.lean#L1061) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 12 条 · 义务](行为规范002.lean#L280) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 15 条 · 条件许可行为](条文补录901.lean#L480) · [第 16 条 · 直接负责事项](条文补录801.lean#L1076) · [第 18 条 · 数量上限](条文补录101.lean#L718) · [第 19 条 · 鼓励事项](条文补录1501.lean#L824) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 28 条 · 分句条件义务](条文补录601.lean#L950) · [第 30 条 · 义务](行为规范002.lean#L284) · [第 35 条 · 并列三项任务](条文补录1101.lean#L962) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L857) · [第 38 条 · 并列两项任务](条文补录1101.lean#L975) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 43 条 · 期限余量](数值规则.lean#L705) · [第 47 条 · 义务](行为规范002.lean#L288) · [第 52 条 · 主体许可行为](条文补录901.lean#L493) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L936) |
| [太原市老年人权益保障办法](原文/太原市老年人权益保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L1477) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 11 条 · 义务](行为规范001.lean#L195) · [第 12 条 · 阶段义务](条文补录501.lean#L548) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 17 条 · 义务](行为规范001.lean#L199) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 27 条 · 并列两项任务](条文补录1101.lean#L988) · [第 28 条 · 条件禁止](条文补录401.lean#L1289) · [第 34 条 · 条件义务](条文补录401.lean#L1302) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L949) |
| [太原市艾滋病性病防治条例](原文/太原市艾滋病性病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L1494) · [第 6 条 · 职责分工事项](条文补录801.lean#L1091) · [第 9 条 · 无偿办理](条文补录1201.lean#L845) · [第 10 条 · 义务](行为规范002.lean#L295) · [第 11 条 · 会同办理](条文补录1201.lean#L858) · [第 13 条 · 义务](行为规范002.lean#L299) · [第 22 条 · 日数余量](条文补录002.lean#L70) · [第 25 条 · 全部条件](条文补录002.lean#L83) · [第 26 条 · 条件义务](条文补录401.lean#L1315) · [第 27 条 · 义务](行为规范002.lean#L303) · [第 28 条 · 义务](行为规范002.lean#L307) · [第 29 条 · 禁止](行为规范002.lean#L311) · [第 32 条 · 日数余量](条文补录002.lean#L100) · [第 33 条 · 禁止](行为规范002.lean#L315) · [第 34 条 · 批准或同意等前提](条文补录501.lean#L561) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 43 条 · 罚款区间](条文补录002.lean#L113) · [第 44 条 · 罚款区间](条文补录002.lean#L126) · [第 45 条 · 罚款区间](数值规则.lean#L718) |
| [太原市财政投资评审管理条例](原文/太原市财政投资评审管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab) | 17 | [第 4 条 · 分项义务](条文补录301.lean#L1510) · [第 6 条 · 并列原则核对](条文补录1401.lean#L650) · [第 10 条 · 期限余量](数值规则.lean#L731) · [第 11 条 · 工作日数余量](条文补录002.lean#L139) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L975) |
| [太原市道路交通安全管理条例](原文/太原市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817) | 77 | [第 4 条 · 直接负责事项](条文补录801.lean#L1106) · [第 5 条 · 周期办理](条文补录1201.lean#L871) · [第 7 条 · 会同办理](条文补录1201.lean#L884) · [第 8 条 · 并列原则核对](条文补录1401.lean#L663) · [第 11 条 · 职责分工事项](条文补录801.lean#L1121) · [第 14 条 · 年满周岁](条文补录101.lean#L730) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L1053) · [第 19 条 · 日数余量](条文补录002.lean#L159) · [第 21 条 · 阶段义务](条文补录501.lean#L574) · [第 22 条 · 条件义务](条文补录401.lean#L1328) · [第 23 条 · 直接负责事项](条文补录801.lean#L1136) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 36 条 · 分句条件禁止](条文补录601.lean#L963) · [第 37 条 · 义务](行为规范002.lean#L322) · [第 38 条 · 义务](行为规范002.lean#L326) · [第 39 条 · 鼓励事项](条文补录1501.lean#L838) · [第 40 条 · 周期办理](条文补录1201.lean#L897) · [第 42 条 · 数量上限](条文补录101.lean#L747) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 47 条 · 及时办理](条文补录1201.lean#L910) · [第 49 条 · 阶段义务](条文补录501.lean#L587) · [第 50 条 · 条件义务](条文补录401.lean#L1341) · [第 52 条 · 直接负责事项](条文补录801.lean#L1151) · [第 54 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 55 条 · 义务](行为规范002.lean#L330) · [第 56 条 · 义务](行为规范002.lean#L334) · [第 58 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 60 条 · 义务](行为规范002.lean#L338) · [第 62 条 · 任一情形](条文补录002.lean#L172) · [第 63 条 · 义务](行为规范002.lean#L342) · [第 64 条 · 数量下限](条文补录101.lean#L759) · [第 67 条 · 罚款区间](条文补录002.lean#L190) · [第 68 条 · 罚款区间](数值规则.lean#L750) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 71 条 · 罚款区间](条文补录002.lean#L214) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 77 条 · 施行日](条文补录002.lean#L228) |
| [太原市雷电灾害防御条例](原文/太原市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L1530) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L1166) · [第 7 条 · 并列义务](条文补录401.lean#L1354) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 10 条 · 义务](行为规范002.lean#L349) · [第 11 条 · 义务](行为规范002.lean#L353) · [第 14 条 · 义务](行为规范002.lean#L357) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 20 条 · 逐年办理](条文补录1201.lean#L923) · [第 22 条 · 义务](行为规范002.lean#L361) · [第 23 条 · 立即办理](条文补录1201.lean#L936) · [第 24 条 · 及时办理](条文补录1201.lean#L949) · [第 25 条 · 罚款区间](条文补录002.lean#L241) · [第 26 条 · 罚款区间](数值规则.lean#L773) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1014) |
| [太原市城市更新条例](原文/太原市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c38ea9973fe9) | 待核 | — |
| [太原市旅游条例](原文/太原市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc14d0f266643) | 待核 | — |
| [太原市生态环境保护条例](原文/太原市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a258ef1565) | 待核 | — |
| [太原市餐厨废弃物管理条例](原文/太原市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809a976615dd) | 待核 | — |
