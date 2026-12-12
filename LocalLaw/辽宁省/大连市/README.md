# 大连市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **67 件**。其中 66 件合计 **2,710 条**，1 件条数待核。已开始 66 件，含 1839 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [大连保税区条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e)

索引公布日 2024-04-12，施行日 2024-07-01。

> 第三条　大连保税区管理委员会（以下简称管委会）依据授权或者委托履行保税区开发建设、产业发展、投资促进等相关经济管理和服务职责。管委会实行企业化管理、市场化运作，不以营利为目的。
> 除依法应当由市人民政府管理或者需要全市统筹的重大事项外，市人民政府及其有关部门应当依法依规将与保税区相关的市级管理权限授权或者委托管委会行使，具体事项由市人民政府规定，向社会公布并实行动态调整。
> 除法律、行政法规规定实行垂直领导的以外，市人民政府相关部门不在保税区设立派出机构。

[第 3 条 · 第二款 · 查看 Lean 形式化](大连保税区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。相关市级权限依法依规授权或委托，依法由市政府管理及需要全市统筹的重大事项除外 -/
def delegationRequired (zoneRelated cityLevel lawful cityGovernmentReserved
    majorCitywideCoordination : Bool) : Bool :=
  zoneRelated && cityLevel && lawful && !(cityGovernmentReserved || majorCitywideCoordination)

theorem reservedPowerExcluded (related level lawful reserved coordinated : Bool)
    (h : reserved = true ∨ coordinated = true) :
    delegationRequired related level lawful reserved coordinated = false := by
  rcases h with h | h <;> simp [delegationRequired, h]

example : delegationRequired true true true false false = true := by decide
example : delegationRequired true true true false true = false := by decide
```

</details>

> 第八条　保税区实施商事主体登记确认制。登记机关根据申请人的申请，依法通过登记确认商事主体资格和一般经营资格，签发营业执照，并予以公示。

[第 8 条 · 登记确认 · 查看 Lean 形式化](大连保税区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记确认。登记机关依申请依法登记，确认主体资格和一般经营资格，并发照和公示 -/
inductive RegistrationEffect where
  | confirmEntity | confirmGeneralOperations | issueLicense | publish
  deriving DecidableEq

def registrationEffects (applied lawful : Bool) : List RegistrationEffect :=
  if applied && lawful then [.confirmEntity, .confirmGeneralOperations, .issueLicense, .publish]
  else []

theorem eligibleApplicationHasAllEffects (effect : RegistrationEffect) :
    effect ∈ registrationEffects true true := by
  cases effect <;> decide

example : RegistrationEffect.publish ∈ registrationEffects true true := by decide
example : RegistrationEffect.issueLicense ∉ registrationEffects false true := by decide
example : RegistrationEffect.confirmGeneralOperations ∉ registrationEffects true false := by decide
```

</details>

> 第十二条　进出保税区的交通运输工具、货物及其外包装、集装箱、物品以及保税区内企业，应当依法接受海关监管。

[第 12 条 · 海关监管适用范围 · 查看 Lean 形式化](大连保税区条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海关监管适用范围。列举对象进出保税区，或企业位于区内时，应依法接受海关监管 -/
inductive CustomsSubject where
  | vehicle | goods | packaging | container | article | enterprise | other

def customsDuty (subject : CustomsSubject) (crossesBoundary inZone : Bool) : Bool :=
  match subject with
  | .vehicle | .goods | .packaging | .container | .article => crossesBoundary
  | .enterprise => inZone
  | .other => false

theorem vehicleCrossingTriggersSupervision (inside : Bool) :
    customsDuty .vehicle true inside = true := by rfl

example : customsDuty .enterprise false true = true := by decide
example : customsDuty .enterprise true false = false := by decide
example : customsDuty .container false true = false := by decide
```

</details>

> 第二十条　管委会应当推进中国（辽宁）自由贸易试验区大连片区建设发展任务在保税区有效落实。
> 经综合评估后，保税区可以率先复制推广中国（辽宁）自由贸易试验区其他片区以及国内其他自由贸易试验区的改革试点经验。

[第 20 条 · 第二款 · 查看 Lean 形式化](大连保税区条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。综合评估后，可以率先复制推广其他指定范围自贸试验区的改革试点经验 -/
inductive PilotSource where
  | otherLiaoningArea | otherDomesticPilotZone | outsideSpecifiedScope

def pilotReplicationPermitted (source : PilotSource)
    (reformPilotExperience assessmentCompleted : Bool) : Bool :=
  match source with
  | .otherLiaoningArea | .otherDomesticPilotZone => reformPilotExperience && assessmentCompleted
  | .outsideSpecifiedScope => false

theorem assessmentRequiredForPilotReplication (source : PilotSource) (experience : Bool) :
    pilotReplicationPermitted source experience false = false := by
  cases source <;> simp [pilotReplicationPermitted]

example : pilotReplicationPermitted .otherDomesticPilotZone true true = true := by decide
example : pilotReplicationPermitted .otherLiaoningArea true false = false := by decide
example : pilotReplicationPermitted .outsideSpecifiedScope true true = false := by decide
```

</details>

### [大连市供热用热条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8)

2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正。

> 第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
> 供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
> 对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。

[第 23 条 · 第二款（居民用户） · 查看 Lean 形式化](大连市供热用热条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]
```

</details>

### [大连金石滩国家旅游度假区条例](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133)

索引公布日 2024-04-12，施行日 2024-07-01。

> 第五条　鼓励、支持度假区创新管理体制和运营模式，按照精简、高效的原则，设置管委会内部机构和岗位。
> 管委会应当建立工作人员市场化选聘机制和薪酬分配机制。

[第 5 条 · 管委会工作人员机制 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会工作人员机制。管委会应同时建立市场化选聘机制和薪酬分配机制。 -/
def staffMechanismsComplete (marketSelection payAllocation : Bool) : Bool :=
  marketSelection && payAllocation

theorem staffSelectionAloneInsufficient :
    staffMechanismsComplete true false = false := by decide

example : staffMechanismsComplete true true = true := by decide
example : staffMechanismsComplete false true = false := by decide
```

</details>

> 第七条　管委会应当依据本市国民经济和社会发展规划、旅游业发展总体规划依法编制度假区发展规划，明确度假区功能定位、主导产业等内容。
> 度假区发展规划主要内容应当符合本市国土空间规划，并与生态环境保护规划、风景名胜区规划、自然保护地规划等相衔接。

[第 7 条 · 度假区发展规划主要内容 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 度假区发展规划主要内容。主要内容应符合本市国土空间规划，并衔接生态环境保护、风景名胜区、自然保护地等规划。 -/
def mainPlanContentAligned (spatial environmental scenic protectedArea
    otherRequiredPlans : Bool) : Bool :=
  spatial && environmental && scenic && protectedArea && otherRequiredPlans

theorem missingProtectedAreaAlignment (otherRequiredPlans : Bool) :
    mainPlanContentAligned true true true false otherRequiredPlans = false := by
  cases otherRequiredPlans <;> decide

example : mainPlanContentAligned true true true true true = true := by decide
example : mainPlanContentAligned true false true true true = false := by decide
```

</details>

> 第八条　鼓励在度假区投资、经营符合“旅游+度假、文化、体育、康养、研学、婚庆、会展”等产业发展方向的旅游项目和产品。
> 管委会可以在规定的权限范围内制定政策，对符合前款规定的项目和产品给予扶持或者奖励。

[第 8 条 · 制定旅游项目和产品扶持奖励政策 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定旅游项目和产品扶持奖励政策。管委会可在规定权限内制定政策，对度假区内符合所列产业发展方向的旅游项目和产品给予扶持或奖励。 -/
def supportPolicyWithinArticle (inResort directionAligned withinAuthority : Bool) : Bool :=
  inResort && directionAligned && withinAuthority

theorem supportRequiresAuthority :
    supportPolicyWithinArticle true true false = false := by decide

example : supportPolicyWithinArticle true true true = true := by decide
example : supportPolicyWithinArticle true false true = false := by decide
```

</details>

> 第九条　管委会应当按照国家5A级旅游景区评定标准，不断提升景区服务质量、环境质量、景观质量。
> 管委会应当加强旅游信息化建设，完善旅游公共服务网络平台，向旅游者提供线上度假区全域导览、交通、气象、投诉、点评等公共信息服务，推进智慧旅游发展。

[第 9 条 · 线上旅游公共信息服务 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 线上旅游公共信息服务。管委会应完善公共服务网络平台并提供全域导览、交通、气象、投诉、点评等线上公共信息服务。本定义仅核对明列五项。 -/
def listedOnlineServicesComplete (guide transport weather complaints reviews : Bool) : Bool :=
  guide && transport && weather && complaints && reviews

theorem complaintServiceRequired :
    listedOnlineServicesComplete true true true false true = false := by decide

example : listedOnlineServicesComplete true true true true true = true := by decide
example : listedOnlineServicesComplete true true false true true = false := by decide
```

</details>

### [大连高新技术产业园区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d)

索引公布日 2010-10-25，施行日 2010-12-01。

> 第七条　高新区管委会可以根据实际工作需要，按照科学、精简、高效的原则，在核定的编制数额内设立职能机构。
> 市人民政府有关主管部门可以将其有关经济管理权限和其他相关行政管理职能依法委托高新区管委会行使。

[第 7 条 · 高新区管委会职能机构设置 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区管委会职能机构设置。设立职能机构需符合实际工作需要及科学、精简、高效原则，且不得超出核定编制数额。 -/
def institutionSetup (needed scientific streamlined efficient : Bool)
    (proposed approved : Nat) : Bool :=
  needed && scientific && streamlined && efficient && decide (proposed ≤ approved)

theorem institution_denied_over_quota (needed scientific streamlined efficient : Bool)
    (proposed approved : Nat) (over : approved < proposed) :
    institutionSetup needed scientific streamlined efficient proposed approved = false := by
  simp [institutionSetup, Nat.not_le.mpr over]

example : institutionSetup true true true true 5 5 = true := by decide
example : institutionSetup true true true true 6 5 = false := by decide
example : institutionSetup true true false true 4 5 = false := by decide
```

</details>

> 第九条　高新区改革、建设和发展的重大决策事项，涉及区内市场主体和群众切身利益的，决策机关应当依法举行听证。

[第 9 条 · 高新区重大决策听证 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区重大决策听证。改革、建设和发展的重大决策事项涉及区内市场主体和群众切身利益时，决策机关应依法举行听证。 -/
def hearingRequired (coveredSubject major directlyAffectsLocalInterests : Bool) : Bool :=
  coveredSubject && major && directlyAffectsLocalInterests

theorem hearing_required_for_major_decision (coveredSubject major affected : Bool)
    (inScope : coveredSubject = true) (isMajor : major = true) (direct : affected = true) :
    hearingRequired coveredSubject major affected = true := by
  simp [hearingRequired, inScope, isMajor, direct]

example : hearingRequired true true true = true := by decide
example : hearingRequired true true false = false := by decide
example : hearingRequired true false true = false := by decide
```

</details>

> 第十三条　任何单位和个人可以依法在高新区投资、兴办企业或者设立机构。
> 单位和个人在高新区兴办属于国家重点支持高新技术领域的企业经依法认定，享受高新技术企业有关优惠政策。

[第 13 条 · 高新技术企业优惠政策适用 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新技术企业优惠政策适用。单位和个人在高新区兴办属于国家重点支持领域的高新技术企业，经依法认定后享受有关优惠。 -/
def taxOrOtherHighTechBenefit (inZone supportedField lawfullyRecognized : Bool) : Bool :=
  inZone && supportedField && lawfullyRecognized

theorem benefit_requires_recognition (inZone supportedField : Bool) :
    taxOrOtherHighTechBenefit inZone supportedField false = false := by
  simp [taxOrOtherHighTechBenefit]

example : taxOrOtherHighTechBenefit true true true = true := by decide
example : taxOrOtherHighTechBenefit true true false = false := by decide
example : taxOrOtherHighTechBenefit true false true = false := by decide
```

</details>

> 第十四条　鼓励科技人员以知识产权、科技成果等无形资产入股的方式创办企业。
> 以知识产权和其他可以用货币估价并可以依法转让的科技成果作价出资的，其占企业注册资本的比例，可以由出资各方依法协商约定，但是以国有资产出资的，应当符合有关国有资产的管理规定。
> 投资人可以用能够以货币估价并可依法转让的债权作价出资。

[第 14 条 · 科技成果和债权作价出资 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技成果和债权作价出资。符合货币估价和依法转让条件的科技成果出资，其注册资本比例可依法协商约定。涉及国有资产时另须符合国有资产管理规定。可货币估价且可依法转让的债权可作价出资。 -/
def technologyCapitalShareAgreement (valuable transferable lawfulAgreement
    stateOwned assetRulesComplied : Bool) : Bool :=
  valuable && transferable && lawfulAgreement && (!stateOwned || assetRulesComplied)

def claimCapitalContribution (valuable transferable : Bool) : Bool :=
  valuable && transferable

theorem state_asset_contribution_needs_compliance (valuable transferable lawfulAgreement : Bool) :
    technologyCapitalShareAgreement valuable transferable lawfulAgreement true false = false := by
  simp [technologyCapitalShareAgreement]

example : technologyCapitalShareAgreement true true true false false = true := by decide
example : technologyCapitalShareAgreement true true true true false = false := by decide
example : claimCapitalContribution true true = true := by decide
example : claimCapitalContribution true false = false := by decide
```

</details>

### [大连市安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237)

索引公布日 2026-04-10。

> 第六十条　本条例自2026年6月1日起施行。

[第 60 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [大连保税区条例](原文/大连保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e) | 21 | [3](大连保税区条例.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [8](大连保税区条例.lean#L30) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [12](大连保税区条例.lean#L51) · [第 14 条 · 推进职责核对](条文补录2801.lean#L13) · [第 16 条 · 明示途径核对](条文补录2701.lean#L38) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L26) · [20](大连保税区条例.lean#L72) |
| [大连市供热用热条例](原文/大连市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 并列行为核对](条文补录2301.lean#L124) · [第 6 条 · 义务](行为规范001.lean#L526) · [第 7 条 · 规划方案核对](条文补录1401.lean#L26) · [第 8 条 · 阶段义务](条文补录501.lean#L119) · [第 9 条 · 标准规范核对](条文补录1401.lean#L39) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 禁止行为](条文补录001.lean#L227) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 16 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 17 条 · 及时办理](条文补录1201.lean#L130) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 19 条 · 组织实施主体](条文补录2201.lean#L38) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 21 条 · 禁止行为](条文补录001.lean#L245) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [23](大连市供热用热条例.lean#L14) · [第 24 条 · 条件许可行为](条文补录901.lean#L116) · [第 25 条 · 禁止](行为规范001.lean#L530) · [第 26 条 · 及时办理](条文补录1201.lean#L143) · [第 28 条 · 办理管理主体](条文补录2201.lean#L51) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 31 条 · 条件义务](条文补录401.lean#L158) · [第 32 条 · 分句条件义务](条文补录601.lean#L118) · [第 35 条 · 日数余量](条文补录001.lean#L264) · [第 36 条 · 罚款区间](条文补录001.lean#L278) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L67) |
| [大连金石滩国家旅游度假区条例](原文/大连金石滩国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133) | 11 | [第 2 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [5](大连金石滩国家旅游度假区条例.lean#L11) · [7](大连金石滩国家旅游度假区条例.lean#L26) · [8](大连金石滩国家旅游度假区条例.lean#L43) · [9](大连金石滩国家旅游度假区条例.lean#L58) |
| [大连高新技术产业园区条例](原文/大连高新技术产业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d) | 30 | [7](大连高新技术产业园区条例.lean#L11) · [第 8 条 · 并列原则核对](条文补录1401.lean#L442) · [9](大连高新技术产业园区条例.lean#L30) · [第 11 条 · 支持事项](条文补录1501.lean#L726) · [13](大连高新技术产业园区条例.lean#L47) · [14](大连高新技术产业园区条例.lean#L64) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 16 条 · 鼓励事项](条文补录1501.lean#L740) · [第 17 条 · 鼓励事项](条文补录1501.lean#L754) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 19 条 · 鼓励事项](条文补录1501.lean#L768) · [第 21 条 · 并列行为核对](条文补录2301.lean#L600) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 28 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L390) |
| [大连东北亚国际物流中心建设促进条例](原文/大连东北亚国际物流中心建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869) | 33 | [第 4 条 · 义务](行为规范001.lean#L361) · [第 5 条 · 义务](行为规范001.lean#L365) · [第 6 条 · 义务](行为规范001.lean#L369) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L373) · [第 11 条 · 并列三项任务](条文补录1101.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L377) · [第 14 条 · 会同办理](条文补录1201.lean#L13) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L381) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 并列四项任务](条文补录1101.lean#L26) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L385) · [第 26 条 · 支持事项](条文补录1501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L389) · [第 28 条 · 义务](行为规范001.lean#L393) · [第 29 条 · 义务](行为规范001.lean#L397) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 31 条 · 义务](行为规范001.lean#L401) · [第 32 条 · 义务](行为规范001.lean#L405) · [第 33 条 · 施行日](条文补录001.lean#L14) |
| [大连区域性金融中心建设促进条例](原文/大连区域性金融中心建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11) | 41 | [第 4 条 · 规划方案核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 支持事项](条文补录1501.lean#L68) · [第 19 条 · 义务](行为规范001.lean#L28) · [第 20 条 · 支持事项](条文补录1501.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L32) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 支持事项](条文补录1501.lean#L96) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 鼓励事项](条文补录1501.lean#L110) · [第 28 条 · 义务](行为规范001.lean#L36) · [第 29 条 · 义务](行为规范001.lean#L40) · [第 31 条 · 支持事项](条文补录1501.lean#L124) · [第 32 条 · 义务](行为规范001.lean#L44) · [第 33 条 · 鼓励事项](条文补录1501.lean#L138) · [第 34 条 · 义务](行为规范001.lean#L48) · [第 35 条 · 义务](行为规范001.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L56) · [第 37 条 · 义务](行为规范001.lean#L60) · [第 38 条 · 义务](行为规范001.lean#L64) · [第 39 条 · 义务](行为规范001.lean#L68) · [第 40 条 · 义务](行为规范001.lean#L72) |
| [大连太平湾合作创新区条例](原文/大连太平湾合作创新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722) | 29 | [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 12 条 · 制定文件](条文补录1601.lean#L64) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 15 条 · 推进职责核对](条文补录2801.lean#L52) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L412) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 推进职责核对](条文补录2801.lean#L78) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L416) · [第 29 条 · 施行日](条文补录001.lean#L27) |
| [大连市不可移动文物保护条例](原文/大连市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951) | 24 | [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L423) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 11 条 · 工作日数余量](条文补录001.lean#L40) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L427) · [第 18 条 · 义务](行为规范001.lean#L431) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L435) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) |
| [大连市人民代表大会及其常务委员会立法条例](原文/大连市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012) | 92 | [第 5 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L442) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L446) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 主体许可行为](条文补录901.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L450) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 39 条 · 过半数](条文补录101.lean#L13) · [第 40 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L41) · [第 44 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 45 条 · 明确事项核对](条文补录3001.lean#L12) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 49 条 · 条件义务](条文补录401.lean#L54) · [第 51 条 · 派员职责核对](条文补录2801.lean#L117) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 53 条 · 阶段义务](条文补录501.lean#L28) · [第 54 条 · 报告报送要求](条文补录2401.lean#L24) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 57 条 · 数量下限](条文补录101.lean#L26) · [第 58 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 59 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 60 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 61 条 · 过半数](条文补录101.lean#L37) · [第 62 条 · 可选办理方式](条文补录3101.lean#L54) · [第 63 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 64 条 · 可选决策程序](条文补录3101.lean#L82) · [第 65 条 · 期限余量](数值规则.lean#L25) · [第 66 条 · 工作日数余量](条文补录001.lean#L55) · [第 68 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 70 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 71 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 73 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 75 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 78 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 79 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 80 条 · 阶段义务](条文补录501.lean#L41) · [第 81 条 · 条件许可行为](条文补录901.lean#L38) · [第 82 条 · 义务](行为规范001.lean#L454) · [第 85 条 · 报告报送要求](条文补录2401.lean#L37) · [第 87 条 · 主体许可行为](条文补录901.lean#L51) · [第 89 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 91 条 · 义务](行为规范001.lean#L458) |
| [大连市人民代表大会常务委员会讨论、决定重大事项的规定](原文/大连市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d) | 24 | [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 8 条 · 期限余量](数值规则.lean#L39) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 14 条 · 结合关系核对](条文补录2701.lean#L64) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 文件送达要求](条文补录2401.lean#L50) · [第 20 条 · 任一情形](条文补录001.lean#L70) · [第 22 条 · 并列依据核对](条文补录2301.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L465) |
| [大连市人民代表大会议事规则](原文/大连市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57) | 70 | [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 决定审批主体](条文补录2201.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 8 条 · 比例下限](条文补录101.lean#L52) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 16 条 · 过半数](条文补录101.lean#L65) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 22 条 · 义务](行为规范001.lean#L79) · [第 23 条 · 分句条件义务](条文补录601.lean#L27) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 25 条 · 办理程度核对](条文补录2501.lean#L26) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 33 条 · 主体许可行为](条文补录901.lean#L64) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 38 条 · 可选决策程序](条文补录3101.lean#L138) · [第 40 条 · 阶段义务](条文补录501.lean#L54) · [第 41 条 · 及时办理](条文补录1201.lean#L39) · [第 45 条 · 如实提供](条文补录1201.lean#L52) · [第 46 条 · 数量下限](条文补录101.lean#L89) · [第 47 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 48 条 · 阶段义务](条文补录501.lean#L67) · [第 52 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 54 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 56 条 · 条件义务](条文补录401.lean#L80) · [第 57 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 58 条 · 主体许可行为](条文补录901.lean#L77) · [第 59 条 · 条件义务](条文补录401.lean#L93) · [第 60 条 · 义务](行为规范001.lean#L83) · [第 63 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 64 条 · 过半数](条文补录101.lean#L101) · [第 69 条 · 及时办理](条文补录1201.lean#L65) |
| [大连市住房公积金管理若干规定](原文/大连市住房公积金管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa) | 29 | [第 3 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 日数余量](条文补录001.lean#L86) · [第 8 条 · 比例下限](条文补录101.lean#L116) · [第 9 条 · 期限余量](数值规则.lean#L54) · [第 10 条 · 条件许可行为](条文补录901.lean#L90) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 年满周岁](条文补录101.lean#L130) · [第 14 条 · 工作日数余量](条文补录001.lean#L101) · [第 15 条 · 条件许可行为](条文补录901.lean#L103) · [第 16 条 · 工作日数余量](条文补录001.lean#L115) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 23 条 · 如实提供](条文补录1201.lean#L78) · [第 24 条 · 罚款区间](条文补录001.lean#L129) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [大连市体育经营活动管理条例](原文/大连市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197) | 26 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 8 条 · 明确事项核对](条文补录3001.lean#L51) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L472) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 23 条 · 罚款区间](数值规则.lean#L67) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [大连市供水用水条例](原文/大连市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L479) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L483) · [第 9 条 · 鼓励事项](条文补录1501.lean#L166) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [第 17 条 · 义务](行为规范001.lean#L487) · [第 18 条 · 义务](行为规范001.lean#L491) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 20 条 · 义务](行为规范001.lean#L495) · [第 23 条 · 义务](行为规范001.lean#L499) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L503) · [第 27 条 · 并列行为核对](条文补录2301.lean#L110) · [第 28 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L507) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 34 条 · 工作日数余量](条文补录001.lean#L148) · [第 35 条 · 登记备案要求](条文补录2401.lean#L63) · [第 36 条 · 数量下限](条文补录101.lean#L154) · [第 37 条 · 工作日数余量](条文补录001.lean#L162) · [第 39 条 · 期限余量](数值规则.lean#L85) · [第 40 条 · 工作日数余量](条文补录001.lean#L175) · [第 41 条 · 义务](行为规范001.lean#L511) · [第 42 条 · 义务](行为规范001.lean#L515) · [第 43 条 · 义务](行为规范001.lean#L519) · [第 44 条 · 工作日数余量](条文补录001.lean#L188) · [第 45 条 · 罚款区间](条文补录001.lean#L202) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L90) |
| [大连市促进科技中介服务发展条例](原文/大连市促进科技中介服务发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3) | 25 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 6 条 · 鼓励职责核对](条文补录2801.lean#L130) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 14 条 · 并列行为核对](条文补录2301.lean#L138) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 25 条 · 施行日](条文补录001.lean#L303) |
| [大连市劳动和社会保险监察条例](原文/大连市劳动和社会保险监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0) | 27 | [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L46) · [第 10 条 · 条件权利行使](条文补录901.lean#L129) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 15 条 · 数量上限](条文补录101.lean#L167) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 18 条 · 罚款区间](数值规则.lean#L98) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 22 条 · 日数余量](条文补录001.lean#L316) · [第 23 条 · 条件许可行为](条文补录901.lean#L142) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [大连市医疗卫生设施规划建设条例](原文/大连市医疗卫生设施规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732) | 27 | [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 6 条 · 义务](行为规范001.lean#L537) · [第 7 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 分项义务](条文补录301.lean#L66) · [第 12 条 · 义务](行为规范001.lean#L541) · [第 13 条 · 义务](行为规范001.lean#L545) · [第 14 条 · 数量下限](条文补录101.lean#L178) · [第 15 条 · 义务](行为规范001.lean#L549) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L553) · [第 20 条 · 义务](行为规范001.lean#L557) · [第 21 条 · 标准规范核对](条文补录1401.lean#L65) · [第 22 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 23 条 · 义务](行为规范001.lean#L561) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 27 条 · 施行日](条文补录001.lean#L330) |
| [大连市医疗纠纷预防和处理条例](原文/大连市医疗纠纷预防和处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 4 条 · 义务](行为规范001.lean#L568) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L572) · [第 8 条 · 规定要求核对](条文补录1401.lean#L78) · [第 10 条 · 及时办理](条文补录1201.lean#L156) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 13 条 · 分项禁止](条文补录301.lean#L103) · [第 14 条 · 分项义务](条文补录301.lean#L123) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 20 条 · 分项禁止](条文补录301.lean#L144) · [第 23 条 · 主体许可行为](条文补录901.lean#L155) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 29 条 · 义务](行为规范001.lean#L576) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 31 条 · 施行日](条文补录001.lean#L343) |
| [大连市华侨权益保护条例](原文/大连市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L169) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 16 条 · 条件许可行为](条文补录901.lean#L168) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L222) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 鼓励事项](条文补录1501.lean#L194) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 31 条 · 期限余量](数值规则.lean#L116) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L81) |
| [大连市历史文化名城保护条例](原文/大连市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19) | 58 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L583) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L95) · [第 11 条 · 条件许可行为](条文补录901.lean#L181) · [第 13 条 · 报告报送要求](条文补录2401.lean#L76) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 15 条 · 公示公开要求](条文补录2401.lean#L89) · [第 16 条 · 主体许可行为](条文补录901.lean#L194) · [第 17 条 · 数量上限](条文补录101.lean#L190) · [第 18 条 · 编制文件](条文补录1601.lean#L129) · [第 19 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 20 条 · 报告报送要求](条文补录2401.lean#L102) · [第 21 条 · 报告报送要求](条文补录2401.lean#L115) · [第 22 条 · 决定审批主体](条文补录2201.lean#L64) · [第 23 条 · 报告报送要求](条文补录2401.lean#L128) · [第 26 条 · 期限余量](数值规则.lean#L130) · [第 29 条 · 清单义务适用](条文补录2001.lean#L55) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 31 条 · 禁止](行为规范001.lean#L587) · [第 33 条 · 义务](行为规范001.lean#L591) · [第 35 条 · 协调关系核对](条文补录2701.lean#L103) · [第 36 条 · 列举情形之一](条文补录301.lean#L186) · [第 38 条 · 数量下限](条文补录101.lean#L204) · [第 39 条 · 义务](行为规范001.lean#L595) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 41 条 · 分句条件义务](条文补录601.lean#L196) · [第 43 条 · 禁止](行为规范001.lean#L599) · [第 44 条 · 义务](行为规范001.lean#L603) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 47 条 · 义务](行为规范001.lean#L607) · [第 48 条 · 普遍禁止](条文补录701.lean#L40) · [第 49 条 · 义务](行为规范001.lean#L611) · [第 50 条 · 阶段义务](条文补录501.lean#L132) · [第 51 条 · 义务](行为规范001.lean#L615) · [第 52 条 · 及时办理](条文补录1201.lean#L169) · [第 53 条 · 任一情形](条文补录001.lean#L356) · [第 54 条 · 罚款区间](条文补录001.lean#L374) · [第 55 条 · 罚款区间](条文补录001.lean#L392) · [第 56 条 · 处罚转致核对](条文补录3301.lean#L40) |
| [大连市商品交易市场管理条例](原文/大连市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade) | 35 | [第 3 条 · 地域和事项](条文补录301.lean#L204) · [第 4 条 · 义务](行为规范001.lean#L622) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 并列原则核对](条文补录1401.lean#L91) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 8 条 · 规划方案核对](条文补录1401.lean#L104) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [第 10 条 · 登记备案要求](条文补录2401.lean#L141) · [第 11 条 · 提前量](条文补录101.lean#L215) · [第 12 条 · 可选办理方式](条文补录3101.lean#L250) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 及时办理](条文补录1201.lean#L182) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 20 条 · 禁止行为](条文补录001.lean#L405) · [第 22 条 · 义务](行为规范001.lean#L626) · [第 23 条 · 条件义务](条文补录401.lean#L197) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 25 条 · 条件义务](条文补录401.lean#L210) · [第 28 条 · 禁止行为](条文补录001.lean#L422) · [第 29 条 · 义务](行为规范001.lean#L630) · [第 33 条 · 罚款区间](数值规则.lean#L144) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [大连市国土空间规划条例](原文/大连市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da) | 74 | [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 8 条 · 层级职责核对](条文补录4701.lean#L13) · [第 9 条 · 直接负责事项](条文补录801.lean#L161) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 11 条 · 及时办理](条文补录1201.lean#L195) · [第 12 条 · 规定要求核对](条文补录1401.lean#L130) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 14 条 · 组织实施主体](条文补录2201.lean#L77) · [第 18 条 · 直接负责事项](条文补录801.lean#L176) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 20 条 · 禁止](行为规范001.lean#L637) · [第 21 条 · 任一情形](条文补录001.lean#L445) · [第 22 条 · 任一情形](条文补录001.lean#L464) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 24 条 · 义务](行为规范001.lean#L641) · [第 25 条 · 依规办理核对](条文补录3801.lean#L54) · [第 27 条 · 阶段禁止](条文补录501.lean#L145) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 30 条 · 义务](行为规范001.lean#L645) · [第 31 条 · 义务](行为规范001.lean#L649) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 33 条 · 义务](行为规范001.lean#L653) · [第 34 条 · 义务](行为规范001.lean#L657) · [第 35 条 · 义务](行为规范001.lean#L661) · [第 36 条 · 义务](行为规范001.lean#L665) · [第 37 条 · 标准规范核对](条文补录1401.lean#L143) · [第 38 条 · 义务](行为规范001.lean#L669) · [第 39 条 · 组织活动](条文补录1701.lean#L12) · [第 40 条 · 义务](行为规范001.lean#L673) · [第 41 条 · 义务](行为规范001.lean#L677) · [第 42 条 · 义务](行为规范001.lean#L681) · [第 43 条 · 分句条件义务](条文补录601.lean#L209) · [第 45 条 · 制定编制主体](条文补录2201.lean#L90) · [第 46 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 49 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 52 条 · 数量上限](条文补录101.lean#L228) · [第 55 条 · 条件义务](条文补录401.lean#L223) · [第 56 条 · 条件禁止](条文补录401.lean#L236) · [第 57 条 · 期限余量](数值规则.lean#L161) · [第 58 条 · 规划方案核对](条文补录1401.lean#L156) · [第 62 条 · 普遍禁止](条文补录701.lean#L53) · [第 63 条 · 条件义务](条文补录401.lean#L249) · [第 64 条 · 义务](行为规范001.lean#L685) · [第 66 条 · 义务](行为规范001.lean#L689) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 71 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 72 条 · 处罚转致核对](条文补录3301.lean#L54) |
| [大连市城市商业网点规划建设管理条例](原文/大连市城市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31) | 17 | [第 4 条 · 条件义务](条文补录401.lean#L262) · [第 7 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 9 条 · 须事先取得批准](条文补录1301.lean#L169) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 11 条 · 罚款区间](数值规则.lean#L176) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 14 条 · 条件许可行为](条文补录901.lean#L207) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 16 条 · 司法机关追究分支](条文补录1001.lean#L104) |
| [大连市城市市容管理条例](原文/大连市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8) | 49 | [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L696) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L700) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 13 条 · 条件义务](条文补录401.lean#L275) · [第 16 条 · 义务](行为规范001.lean#L704) · [第 17 条 · 禁止行为](条文补录001.lean#L482) · [第 18 条 · 义务](行为规范001.lean#L708) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 21 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 24 条 · 分句条件义务](条文补录601.lean#L248) · [第 25 条 · 数量下限](条文补录101.lean#L241) · [第 26 条 · 明示途径核对](条文补录2701.lean#L155) · [第 27 条 · 并列行为核对](条文补录2301.lean#L152) · [第 28 条 · 条件义务](条文补录401.lean#L301) · [第 29 条 · 及时办理](条文补录1201.lean#L221) · [第 30 条 · 阶段义务](条文补录501.lean#L158) · [第 31 条 · 义务](行为规范001.lean#L712) · [第 33 条 · 期限余量](数值规则.lean#L189) · [第 35 条 · 任一情形](条文补录001.lean#L500) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 38 条 · 及时办理](条文补录1201.lean#L234) · [第 39 条 · 义务](行为规范001.lean#L716) · [第 40 条 · 条件义务](条文补录401.lean#L314) · [第 41 条 · 义务](行为规范001.lean#L720) · [第 44 条 · 禁止行为](条文补录001.lean#L518) · [第 45 条 · 罚款区间](条文补录001.lean#L535) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 47 条 · 履职行为行政处分核对](条文补录3401.lean#L12) |
| [大连市城市市政设施管理条例](原文/大连市城市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad) | 59 | [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 阶段义务](条文补录501.lean#L171) · [第 9 条 · 并列行为核对](条文补录2301.lean#L166) · [第 10 条 · 分句条件禁止](条文补录601.lean#L261) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 12 条 · 标准规范核对](条文补录1401.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L727) · [第 14 条 · 义务](行为规范001.lean#L731) · [第 15 条 · 及时办理](条文补录1201.lean#L247) · [第 18 条 · 并列行为核对](条文补录2301.lean#L180) · [第 20 条 · 会同分工核对](条文补录4401.lean#L12) · [第 21 条 · 禁止行为](条文补录001.lean#L558) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [第 25 条 · 条件义务](条文补录401.lean#L340) · [第 26 条 · 条件义务](条文补录401.lean#L353) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 28 条 · 分句条件义务](条文补录601.lean#L274) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 35 条 · 义务](行为规范001.lean#L735) · [第 36 条 · 义务](行为规范001.lean#L739) · [第 37 条 · 禁止行为](条文补录001.lean#L583) · [第 38 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 39 条 · 条件义务](条文补录401.lean#L366) · [第 40 条 · 分句条件义务](条文补录601.lean#L313) · [第 41 条 · 禁止](行为规范001.lean#L743) · [第 43 条 · 条件义务](条文补录401.lean#L379) · [第 44 条 · 义务](行为规范001.lean#L747) · [第 47 条 · 禁止行为](条文补录001.lean#L602) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 49 条 · 并列行为核对](条文补录2301.lean#L194) · [第 50 条 · 罚款区间](数值规则.lean#L203) · [第 51 条 · 组织实施主体](条文补录2201.lean#L103) · [第 54 条 · 条件义务](条文补录401.lean#L392) · [第 56 条 · 司法机关追究分支](条文补录1001.lean#L117) · [第 57 条 · 司法机关追究分支](条文补录1001.lean#L130) |
| [大连市城市环境卫生管理条例](原文/大连市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6) | 56 | [第 3 条 · 职责分工事项](条文补录801.lean#L221) · [第 5 条 · 义务](行为规范001.lean#L754) · [第 6 条 · 义务](行为规范001.lean#L758) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L762) · [第 11 条 · 公示公开要求](条文补录2401.lean#L154) · [第 12 条 · 禁止行为](条文补录001.lean#L619) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 14 条 · 条件义务](条文补录401.lean#L405) · [第 15 条 · 条件义务](条文补录401.lean#L418) · [第 17 条 · 明示途径核对](条文补录2701.lean#L168) · [第 19 条 · 及时办理](条文补录1201.lean#L260) · [第 20 条 · 分句条件义务](条文补录601.lean#L326) · [第 22 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 25 条 · 及时办理](条文补录1201.lean#L273) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 27 条 · 符合要求核对](条文补录3801.lean#L68) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [第 33 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 34 条 · 义务](行为规范001.lean#L766) · [第 35 条 · 条件禁止](条文补录401.lean#L444) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 38 条 · 分句条件义务](条文补录601.lean#L352) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 42 条 · 分项义务](条文补录301.lean#L237) · [第 43 条 · 分项义务](条文补录301.lean#L255) · [第 44 条 · 义务](行为规范001.lean#L770) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 46 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 47 条 · 分句条件义务](条文补录601.lean#L365) · [第 48 条 · 期限余量](数值规则.lean#L227) · [第 50 条 · 罚款区间](条文补录001.lean#L642) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L109) |
| [大连市城市绿化管理条例](原文/大连市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc) | 30 | [第 3 条 · 主体权利行使](条文补录901.lean#L220) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 10 条 · 分句条件义务](条文补录601.lean#L378) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [第 12 条 · 登记备案要求](条文补录2401.lean#L167) · [第 18 条 · 义务](行为规范001.lean#L777) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 通知告知要求](条文补录2401.lean#L180) · [第 21 条 · 分句条件义务](条文补录601.lean#L391) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 24 条 · 罚款区间](数值规则.lean#L241) |
| [大连市城镇燃气管理条例](原文/大连市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73) | 47 | [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L784) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L788) · [第 7 条 · 周期办理](条文补录1201.lean#L299) · [第 8 条 · 义务](行为规范001.lean#L792) · [第 9 条 · 义务](行为规范001.lean#L796) · [第 10 条 · 义务](行为规范001.lean#L800) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 任一情形](条文补录001.lean#L655) · [第 13 条 · 条件义务](条文补录401.lean#L483) · [第 15 条 · 立即办理](条文补录1201.lean#L312) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 20 条 · 分句条件义务](条文补录601.lean#L417) · [第 22 条 · 条件禁止](条文补录401.lean#L496) · [第 23 条 · 义务](行为规范001.lean#L804) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 27 条 · 义务](行为规范001.lean#L808) · [第 28 条 · 义务](行为规范001.lean#L812) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 30 条 · 义务](行为规范001.lean#L816) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 32 条 · 鼓励事项](条文补录1501.lean#L222) · [第 33 条 · 文书及材料核对](条文补录3001.lean#L64) · [第 34 条 · 期限余量](数值规则.lean#L259) · [第 35 条 · 分项禁止](条文补录301.lean#L273) · [第 36 条 · 义务](行为规范001.lean#L820) · [第 37 条 · 义务](行为规范001.lean#L824) · [第 38 条 · 及时办理](条文补录1201.lean#L338) · [第 39 条 · 立即办理](条文补录1201.lean#L351) · [第 40 条 · 法律法规转致](条文补录1001.lean#L156) · [第 41 条 · 罚款区间](条文补录001.lean#L670) · [第 42 条 · 罚款区间](条文补录001.lean#L683) · [第 43 条 · 罚款区间](条文补录001.lean#L696) · [第 44 条 · 罚款区间](条文补录001.lean#L709) · [第 45 条 · 罚款区间](条文补录001.lean#L722) · [第 46 条 · 组织实施主体](条文补录2201.lean#L116) |
| [大连市基层社会治理促进条例](原文/大连市基层社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2) | 45 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 义务](行为规范001.lean#L831) · [第 5 条 · 义务](行为规范001.lean#L835) · [第 6 条 · 清单职责适用](条文补录2001.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L839) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 义务](行为规范001.lean#L843) · [第 13 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L847) · [第 15 条 · 条件义务](条文补录401.lean#L509) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 19 条 · 并列四项任务](条文补录1101.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L851) · [第 21 条 · 须事先取得批准](条文补录1301.lean#L234) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 23 条 · 义务](行为规范001.lean#L855) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 26 条 · 义务](行为规范001.lean#L859) · [第 27 条 · 加强工作](条文补录1701.lean#L25) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L863) · [第 30 条 · 义务](行为规范001.lean#L867) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 35 条 · 义务](行为规范001.lean#L871) · [第 36 条 · 义务](行为规范001.lean#L875) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 39 条 · 义务](行为规范001.lean#L879) · [第 40 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 41 条 · 义务](行为规范001.lean#L883) · [第 43 条 · 义务](行为规范001.lean#L887) · [第 45 条 · 施行日](条文补录001.lean#L735) |
| [大连市外商投资促进条例](原文/大连市外商投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 5 条 · 义务](行为规范001.lean#L894) · [第 6 条 · 义务](行为规范001.lean#L898) · [第 7 条 · 义务](行为规范001.lean#L902) · [第 8 条 · 会同职责核对](条文补录2801.lean#L169) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 10 条 · 鼓励事项](条文补录1501.lean#L236) · [第 11 条 · 义务](行为规范001.lean#L906) · [第 13 条 · 义务](行为规范001.lean#L910) · [第 14 条 · 义务](行为规范001.lean#L914) · [第 15 条 · 支持事项](条文补录1501.lean#L250) · [第 17 条 · 义务](行为规范001.lean#L918) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 21 条 · 并列行为核对](条文补录2301.lean#L222) · [第 22 条 · 义务](行为规范001.lean#L922) · [第 23 条 · 鼓励事项](条文补录1501.lean#L264) · [第 24 条 · 义务](行为规范001.lean#L926) · [第 25 条 · 义务](行为规范001.lean#L930) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 条件义务](条文补录401.lean#L522) · [第 29 条 · 并列义务](条文补录401.lean#L535) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 31 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 32 条 · 施行日](条文补录001.lean#L748) |
| [大连市安全生产条例](原文/大连市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237) | 60 | [第 4 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 6 条 · 义务](行为规范001.lean#L937) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 9 条 · 职责分工事项](条文补录801.lean#L251) · [第 10 条 · 义务](行为规范001.lean#L941) · [第 11 条 · 义务](行为规范001.lean#L945) · [第 12 条 · 义务](行为规范001.lean#L949) · [第 13 条 · 分句条件禁止](条文补录601.lean#L443) · [第 14 条 · 义务](行为规范001.lean#L953) · [第 15 条 · 义务](行为规范001.lean#L957) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 21 条 · 义务](行为规范001.lean#L961) · [第 23 条 · 义务](行为规范001.lean#L965) · [第 24 条 · 并列行为核对](条文补录2301.lean#L236) · [第 25 条 · 分句条件义务](条文补录601.lean#L456) · [第 26 条 · 分项义务](条文补录301.lean#L310) · [第 28 条 · 分项义务](条文补录301.lean#L334) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 32 条 · 及时办理](条文补录1201.lean#L364) · [第 33 条 · 义务](行为规范001.lean#L969) · [第 35 条 · 义务](行为规范001.lean#L973) · [第 37 条 · 义务](行为规范001.lean#L977) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 39 条 · 明示途径核对](条文补录2701.lean#L194) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 42 条 · 主体许可行为](条文补录901.lean#L233) · [第 43 条 · 并列两项任务](条文补录1101.lean#L104) · [第 44 条 · 义务](行为规范001.lean#L981) · [第 45 条 · 义务](行为规范001.lean#L985) · [第 46 条 · 义务](行为规范001.lean#L989) · [第 48 条 · 义务](行为规范001.lean#L993) · [第 49 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 51 条 · 并列行为核对](条文补录2301.lean#L250) · [第 52 条 · 义务](行为规范001.lean#L997) · [第 53 条 · 义务](行为规范001.lean#L1001) · [第 54 条 · 鼓励事项](条文补录1501.lean#L278) · [第 55 条 · 分句条件义务](条文补录601.lean#L469) · [第 56 条 · 条件义务](条文补录401.lean#L548) · [第 57 条 · 罚款区间](条文补录001.lean#L761) · [第 58 条 · 法律法规转致](条文补录1001.lean#L169) · [60](施行日期.lean#L1) |
| [大连市客运出租汽车管理条例](原文/大连市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L356) · [第 5 条 · 义务](行为规范001.lean#L1008) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 7 条 · 并列原则核对](条文补录1401.lean#L195) · [第 8 条 · 鼓励事项](条文补录1501.lean#L292) · [第 9 条 · 义务](行为规范001.lean#L1012) · [第 12 条 · 全部条件](条文补录001.lean#L774) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 14 条 · 条件义务](条文补录401.lean#L561) · [第 15 条 · 日数余量](条文补录001.lean#L792) · [第 16 条 · 条件义务](条文补录401.lean#L574) · [第 17 条 · 符合要求核对](条文补录3801.lean#L82) · [第 18 条 · 日数余量](条文补录001.lean#L807) · [第 19 条 · 日数余量](条文补录001.lean#L821) · [第 20 条 · 全部条件](条文补录001.lean#L836) · [第 21 条 · 分句条件义务](条文补录601.lean#L482) · [第 24 条 · 办理管理主体](条文补录2201.lean#L129) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 27 条 · 分项义务](条文补录301.lean#L372) · [第 28 条 · 分项义务](条文补录301.lean#L394) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 31 条 · 任一情形](条文补录001.lean#L854) · [第 32 条 · 任一情形](条文补录001.lean#L870) · [第 34 条 · 义务](行为规范001.lean#L1016) · [第 35 条 · 义务](行为规范001.lean#L1020) · [第 36 条 · 日数余量](条文补录001.lean#L887) · [第 37 条 · 期限余量](数值规则.lean#L273) · [第 38 条 · 罚款区间](条文补录001.lean#L901) · [第 39 条 · 罚款区间](条文补录001.lean#L914) · [第 40 条 · 罚款区间](条文补录001.lean#L927) · [第 41 条 · 任一情形](条文补录001.lean#L955) · [第 42 条 · 任一情形](条文补录001.lean#L971) · [第 43 条 · 罚款区间](条文补录001.lean#L989) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 46 条 · 日数余量](条文补录001.lean#L1002) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L123) |
| [大连市引水供水工程设施保护条例](原文/大连市引水供水工程设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b) | 20 | [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L184) · [第 11 条 · 禁止](行为规范001.lean#L1027) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 13 条 · 罚款区间](数值规则.lean#L287) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 18 条 · 司法机关追究分支](条文补录1001.lean#L195) |
| [大连市循环经济促进条例](原文/大连市循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7) | 37 | [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 义务](行为规范001.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 制定文件](条文补录1601.lean#L298) · [第 11 条 · 鼓励事项](条文补录1501.lean#L306) · [第 12 条 · 义务](行为规范001.lean#L102) · [第 13 条 · 条件义务](条文补录401.lean#L587) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 鼓励事项](条文补录1501.lean#L320) · [第 24 条 · 分句条件义务](条文补录601.lean#L508) · [第 25 条 · 义务](行为规范001.lean#L106) · [第 26 条 · 依规办理核对](条文补录3801.lean#L96) · [第 27 条 · 分句条件义务](条文补录601.lean#L521) · [第 28 条 · 条件义务](条文补录401.lean#L600) · [第 29 条 · 义务](行为规范001.lean#L110) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 31 条 · 鼓励事项](条文补录1501.lean#L334) · [第 32 条 · 义务](行为规范001.lean#L114) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 34 条 · 阶段义务](条文补录501.lean#L210) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L42) |
| [大连市志愿服务条例](原文/大连市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L419) · [第 4 条 · 义务](行为规范001.lean#L1034) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 6 条 · 鼓励事项](条文补录1501.lean#L348) · [第 9 条 · 清单权利适用](条文补录2001.lean#L111) · [第 10 条 · 分项义务](条文补录301.lean#L435) · [第 11 条 · 鼓励事项](条文补录1501.lean#L362) · [第 13 条 · 并列行为核对](条文补录2301.lean#L264) · [第 14 条 · 义务](行为规范001.lean#L1038) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 16 条 · 主体许可行为](条文补录901.lean#L246) · [第 17 条 · 分项义务](条文补录301.lean#L456) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 20 条 · 义务](行为规范001.lean#L1042) · [第 22 条 · 任一情形](条文补录001.lean#L1017) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 24 条 · 主体许可行为](条文补录901.lean#L259) · [第 25 条 · 义务](行为规范001.lean#L1046) · [第 26 条 · 阶段义务](条文补录501.lean#L223) · [第 27 条 · 阶段义务](条文补录501.lean#L236) · [第 29 条 · 鼓励事项](条文补录1501.lean#L376) · [第 30 条 · 社会公开](条文补录1201.lean#L377) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 32 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 33 条 · 并列两项任务](条文补录1101.lean#L117) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 35 条 · 并列两项任务](条文补录1101.lean#L130) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L12) |
| [大连市技术市场条例](原文/大连市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e) | 29 | [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 8 条 · 日数余量](条文补录001.lean#L1036) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 11 条 · 禁止行为](条文补录001.lean#L1050) · [第 12 条 · 并列原则核对](条文补录1401.lean#L208) · [第 13 条 · 全部条件](条文补录001.lean#L1070) · [第 14 条 · 日数余量](条文补录001.lean#L1087) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L377) · [第 22 条 · 罚款区间](数值规则.lean#L304) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L208) · [第 27 条 · 条件权利行使](条文补录901.lean#L272) |
| [大连市控制吸烟条例](原文/大连市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350) | 28 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范001.lean#L1053) · [第 7 条 · 义务](行为规范001.lean#L1057) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 12 条 · 分项义务](条文补录301.lean#L477) · [第 13 条 · 分句条件义务](条文补录601.lean#L547) · [第 15 条 · 义务](行为规范001.lean#L1061) · [第 17 条 · 义务](行为规范001.lean#L1065) · [第 22 条 · 罚款上限](条文补录101.lean#L253) · [第 23 条 · 罚款上限](条文补录101.lean#L265) · [第 24 条 · 罚款区间](数值规则.lean#L319) |
| [大连市推进东北亚国际航运中心建设条例](原文/大连市推进东北亚国际航运中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54) | 44 | [第 4 条 · 义务](行为规范001.lean#L121) · [第 5 条 · 鼓励事项](条文补录1501.lean#L390) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 7 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L133) · [第 10 条 · 义务](行为规范001.lean#L137) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L141) · [第 14 条 · 义务](行为规范001.lean#L145) · [第 16 条 · 义务](行为规范001.lean#L149) · [第 17 条 · 义务](行为规范001.lean#L153) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 20 条 · 鼓励事项](条文补录1501.lean#L404) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 22 条 · 鼓励事项](条文补录1501.lean#L418) · [第 23 条 · 义务](行为规范001.lean#L157) · [第 25 条 · 支持事项](条文补录1501.lean#L432) · [第 26 条 · 鼓励事项](条文补录1501.lean#L446) · [第 27 条 · 义务](行为规范001.lean#L161) · [第 28 条 · 会同办理](条文补录1201.lean#L390) · [第 29 条 · 义务](行为规范001.lean#L165) · [第 30 条 · 义务](行为规范001.lean#L169) · [第 31 条 · 义务](行为规范001.lean#L173) · [第 32 条 · 义务](行为规范001.lean#L177) · [第 33 条 · 义务](行为规范001.lean#L181) · [第 34 条 · 义务](行为规范001.lean#L185) · [第 35 条 · 义务](行为规范001.lean#L189) · [第 36 条 · 义务](行为规范001.lean#L193) · [第 37 条 · 义务](行为规范001.lean#L197) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 40 条 · 并列行为核对](条文补录2301.lean#L278) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 42 条 · 义务](行为规范001.lean#L201) · [第 43 条 · 义务](行为规范001.lean#L205) |
| [大连市教育督导条例](原文/大连市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4) | 23 | [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 11 条 · 提前量](条文补录101.lean#L278) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 14 条 · 逐项职权核对](条文补录4301.lean#L60) · [第 15 条 · 条件义务](条文补录401.lean#L613) · [第 16 条 · 义务](行为规范001.lean#L1072) · [第 17 条 · 期限余量](数值规则.lean#L333) · [第 18 条 · 义务](行为规范001.lean#L1076) · [第 20 条 · 任一情形](条文补录001.lean#L1100) |
| [大连市文明行为促进条例](原文/大连市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L497) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 5 条 · 清单职责适用](条文补录2001.lean#L139) · [第 6 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 8 条 · 义务](行为规范001.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L224) · [第 10 条 · 义务](行为规范001.lean#L228) · [第 15 条 · 义务](行为规范001.lean#L232) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 19 条 · 制定文件](条文补录1601.lean#L337) · [第 20 条 · 鼓励事项](条文补录1501.lean#L460) · [第 21 条 · 义务](行为规范001.lean#L236) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 25 条 · 义务](行为规范001.lean#L240) · [第 26 条 · 鼓励事项](条文补录1501.lean#L474) · [第 27 条 · 义务](行为规范001.lean#L244) · [第 28 条 · 义务](行为规范001.lean#L248) · [第 29 条 · 办理程度核对](条文补录2501.lean#L156) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 35 条 · 义务](行为规范001.lean#L252) · [第 36 条 · 义务](行为规范001.lean#L256) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 38 条 · 法律法规转致](条文补录1001.lean#L221) |
| [大连市旅游条例](原文/大连市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98) | 62 | [第 3 条 · 办理程度核对](条文补录2501.lean#L169) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 主体许可行为](条文补录901.lean#L285) · [第 7 条 · 义务](行为规范002.lean#L16) · [第 8 条 · 义务](行为规范002.lean#L20) · [第 9 条 · 义务](行为规范002.lean#L24) · [第 10 条 · 义务](行为规范002.lean#L28) · [第 11 条 · 办理程度核对](条文补录2501.lean#L182) · [第 12 条 · 义务](行为规范002.lean#L32) · [第 13 条 · 制定文件](条文补录1601.lean#L363) · [第 14 条 · 义务](行为规范002.lean#L36) · [第 16 条 · 义务](行为规范002.lean#L40) · [第 17 条 · 义务](行为规范002.lean#L44) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L272) · [第 20 条 · 义务](行为规范002.lean#L48) · [第 21 条 · 义务](行为规范002.lean#L52) · [第 22 条 · 义务](行为规范002.lean#L56) · [第 23 条 · 义务](行为规范002.lean#L60) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 26 条 · 并列行为核对](条文补录2301.lean#L292) · [第 27 条 · 条件义务](条文补录401.lean#L626) · [第 28 条 · 分句条件义务](条文补录601.lean#L560) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 34 条 · 并列行为核对](条文补录2301.lean#L306) · [第 35 条 · 鼓励事项](条文补录1501.lean#L488) · [第 36 条 · 并列行为核对](条文补录2301.lean#L320) · [第 38 条 · 条件下的义务与禁止](条文补录601.lean#L586) · [第 39 条 · 并列行为核对](条文补录2301.lean#L334) · [第 41 条 · 义务](行为规范002.lean#L64) · [第 43 条 · 义务](行为规范002.lean#L68) · [第 44 条 · 并列义务](条文补录401.lean#L639) · [第 45 条 · 义务](行为规范002.lean#L72) · [第 47 条 · 义务](行为规范002.lean#L76) · [第 48 条 · 义务](行为规范002.lean#L80) · [第 51 条 · 任一情形](条文补录001.lean#L1119) · [第 52 条 · 任一情形](条文补录001.lean#L1136) · [第 58 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) |
| [大连市残疾人保障若干规定](原文/大连市残疾人保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L513) · [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 义务](行为规范001.lean#L263) · [第 5 条 · 义务](行为规范001.lean#L267) · [第 6 条 · 义务](行为规范001.lean#L271) · [第 8 条 · 义务](行为规范001.lean#L275) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 11 条 · 义务](行为规范001.lean#L279) · [第 12 条 · 明示途径核对](条文补录2701.lean#L233) · [第 13 条 · 义务](行为规范001.lean#L283) · [第 14 条 · 条件义务](条文补录401.lean#L652) · [第 15 条 · 义务](行为规范001.lean#L287) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 20 条 · 办理程度核对](条文补录2501.lean#L208) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L299) · [第 26 条 · 义务](行为规范001.lean#L291) · [第 27 条 · 条件义务](条文补录401.lean#L665) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L221) · [第 29 条 · 义务](行为规范001.lean#L295) · [第 30 条 · 条件义务](条文补录401.lean#L678) |
| [大连市殡葬管理条例](原文/大连市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 4 条 · 义务](行为规范002.lean#L87) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范002.lean#L91) · [第 8 条 · 义务](行为规范002.lean#L95) · [第 9 条 · 并列依据核对](条文补录2301.lean#L348) · [第 10 条 · 标准规范核对](条文补录1401.lean#L234) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 13 条 · 义务](行为规范002.lean#L99) · [第 14 条 · 义务](行为规范002.lean#L103) · [第 17 条 · 义务](行为规范002.lean#L107) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 24 条 · 期限余量](数值规则.lean#L346) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 27 条 · 义务](行为规范002.lean#L111) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 29 条 · 禁止行为](条文补录001.lean#L1151) · [第 30 条 · 义务](行为规范002.lean#L115) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 35 条 · 倍数罚款](条文补录101.lean#L294) · [第 36 条 · 限期指令核对](条文补录2601.lean#L40) · [第 38 条 · 倍数罚款](条文补录101.lean#L308) · [第 39 条 · 责令事项核对](条文补录2601.lean#L54) · [第 42 条 · 倍数罚款](条文补录101.lean#L322) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 48 条 · 制定编制主体](条文补录2201.lean#L142) |
| [大连市气象灾害防御条例](原文/大连市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46) | 42 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 4 条 · 义务](行为规范002.lean#L122) · [第 5 条 · 职责分工事项](条文补录801.lean#L326) · [第 6 条 · 鼓励事项](条文补录1501.lean#L502) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 8 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 9 条 · 义务](行为规范002.lean#L126) · [第 10 条 · 义务](行为规范002.lean#L130) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L246) · [第 12 条 · 义务](行为规范002.lean#L134) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 周期办理](条文补录1201.lean#L416) · [第 19 条 · 义务](行为规范002.lean#L138) · [第 20 条 · 义务](行为规范002.lean#L142) · [第 21 条 · 义务](行为规范002.lean#L146) · [第 22 条 · 义务](行为规范002.lean#L150) · [第 23 条 · 义务](行为规范002.lean#L154) · [第 24 条 · 义务](行为规范002.lean#L158) · [第 25 条 · 义务](行为规范002.lean#L162) · [第 26 条 · 义务](行为规范002.lean#L166) · [第 28 条 · 及时办理](条文补录1201.lean#L429) · [第 29 条 · 阶段义务](条文补录501.lean#L262) · [第 30 条 · 及时办理](条文补录1201.lean#L442) · [第 31 条 · 并列行为核对](条文补录2301.lean#L362) · [第 34 条 · 组织职责核对](条文补录2801.lean#L221) · [第 35 条 · 义务](行为规范002.lean#L170) · [第 36 条 · 义务](行为规范002.lean#L174) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 39 条 · 罚款区间](条文补录001.lean#L1168) · [第 40 条 · 罚款区间](数值规则.lean#L361) |
| [大连市水土保持条例](原文/大连市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L545) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 5 条 · 义务](行为规范002.lean#L181) · [第 7 条 · 及时办理](条文补录1201.lean#L455) · [第 8 条 · 义务](行为规范002.lean#L185) · [第 9 条 · 义务](行为规范002.lean#L189) · [第 11 条 · 义务](行为规范002.lean#L193) · [第 12 条 · 义务](行为规范002.lean#L197) · [第 13 条 · 义务](行为规范002.lean#L201) · [第 14 条 · 规划方案核对](条文补录1401.lean#L247) · [第 15 条 · 条件义务](条文补录401.lean#L704) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 22 条 · 决定审批主体](条文补录2201.lean#L155) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 25 条 · 分句条件义务](条文补录601.lean#L612) · [第 26 条 · 普遍禁止](条文补录701.lean#L118) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 30 条 · 义务](行为规范002.lean#L205) · [第 32 条 · 明示途径核对](条文补录2701.lean#L272) · [第 33 条 · 及时办理](条文补录1201.lean#L468) · [第 34 条 · 办理管理主体](条文补录2201.lean#L168) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 36 条 · 义务](行为规范002.lean#L209) · [第 37 条 · 义务](行为规范002.lean#L213) · [第 38 条 · 开展活动](条文补录1701.lean#L64) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 41 条 · 义务](行为规范002.lean#L217) · [第 42 条 · 条件义务](条文补录401.lean#L730) · [第 44 条 · 罚款区间](条文补录001.lean#L1184) · [第 45 条 · 罚款区间](数值规则.lean#L377) · [第 47 条 · 列举前两项归类核对](条文补录6101.lean#L113) |
| [大连市水资源管理条例](原文/大连市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L561) · [第 5 条 · 义务](行为规范002.lean#L224) · [第 6 条 · 义务](行为规范002.lean#L228) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 8 条 · 义务](行为规范002.lean#L232) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 11 条 · 适应关系核对](条文补录2701.lean#L285) · [第 12 条 · 制定编制主体](条文补录2201.lean#L181) · [第 13 条 · 条件义务](条文补录401.lean#L743) · [第 15 条 · 义务](行为规范002.lean#L236) · [第 16 条 · 义务](行为规范002.lean#L240) · [第 17 条 · 义务](行为规范002.lean#L244) · [第 18 条 · 义务](行为规范002.lean#L248) · [第 19 条 · 义务](行为规范002.lean#L252) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 21 条 · 事前履责分支核对](条文补录3701.lean#L208) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 义务](行为规范002.lean#L256) · [第 25 条 · 条件禁止](条文补录401.lean#L756) · [第 26 条 · 义务](行为规范002.lean#L260) · [第 30 条 · 任一情形](条文补录001.lean#L1197) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 33 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 34 条 · 罚款区间](数值规则.lean#L390) · [第 35 条 · 法律法规转致](条文补录1001.lean#L247) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L282) |
| [大连市法律援助条例](原文/大连市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1) | 34 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 义务](行为规范002.lean#L267) · [第 7 条 · 义务](行为规范002.lean#L271) · [第 8 条 · 职责分工事项](条文补录801.lean#L356) · [第 11 条 · 任一情形](条文补录001.lean#L1218) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L347) · [第 15 条 · 义务](行为规范002.lean#L275) · [第 17 条 · 分项义务](条文补录301.lean#L577) · [第 19 条 · 工作日数余量](条文补录001.lean#L1235) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 21 条 · 工作日数余量](条文补录001.lean#L1249) · [第 22 条 · 期限余量](数值规则.lean#L405) · [第 24 条 · 阶段义务](条文补录501.lean#L275) · [第 25 条 · 列举情形之一](条文补录301.lean#L595) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 27 条 · 并列行为核对](条文补录2301.lean#L376) · [第 28 条 · 义务](行为规范002.lean#L279) · [第 29 条 · 列举情形之一](条文补录301.lean#L620) · [第 30 条 · 罚款上限](条文补录101.lean#L337) · [第 31 条 · 倍数罚款](条文补录101.lean#L351) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L26) |
| [大连市海域使用管理条例](原文/大连市海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede) | 43 | [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 阶段义务](条文补录501.lean#L288) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 登记备案要求](条文补录2401.lean#L193) · [第 11 条 · 期限余量](数值规则.lean#L418) · [第 12 条 · 工作日数余量](条文补录001.lean#L1264) · [第 13 条 · 数量上限](条文补录101.lean#L368) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 17 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L234) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 24 条 · 分项义务](条文补录301.lean#L640) · [第 25 条 · 并列行为核对](条文补录2301.lean#L390) · [第 27 条 · 分项义务](条文补录301.lean#L663) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 30 条 · 义务](行为规范002.lean#L286) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L278) · [第 32 条 · 倍数罚款](条文补录101.lean#L385) · [第 33 条 · 倍数罚款](条文补录101.lean#L399) · [第 34 条 · 罚款区间](条文补录001.lean#L1279) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 36 条 · 罚款区间](条文补录001.lean#L1292) · [第 37 条 · 条件许可行为](条文补录901.lean#L298) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 40 条 · 履职行为行政处分核对](条文补录3401.lean#L40) |
| [大连市海洋环境保护条例](原文/大连市海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b) | 59 | [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 5 条 · 义务](行为规范002.lean#L293) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 8 条 · 义务](行为规范002.lean#L297) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 12 条 · 并列行为核对](条文补录2301.lean#L404) · [第 13 条 · 阶段义务](条文补录501.lean#L301) · [第 14 条 · 分句条件义务](条文补录601.lean#L625) · [第 18 条 · 组织实施主体](条文补录2201.lean#L194) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 21 条 · 结合情形核对](条文补录2701.lean#L298) · [第 22 条 · 义务](行为规范002.lean#L301) · [第 23 条 · 义务](行为规范002.lean#L305) · [第 24 条 · 义务](行为规范002.lean#L309) · [第 25 条 · 义务](行为规范002.lean#L313) · [第 27 条 · 条件义务](条文补录401.lean#L769) · [第 28 条 · 义务](行为规范002.lean#L317) · [第 29 条 · 义务](行为规范002.lean#L321) · [第 31 条 · 义务](行为规范002.lean#L325) · [第 33 条 · 义务](行为规范002.lean#L329) · [第 34 条 · 禁止](行为规范002.lean#L333) · [第 35 条 · 工作日数余量](条文补录001.lean#L1305) · [第 36 条 · 义务](行为规范002.lean#L337) · [第 37 条 · 并列义务](条文补录401.lean#L782) · [第 38 条 · 义务](行为规范002.lean#L341) · [第 39 条 · 义务](行为规范002.lean#L345) · [第 41 条 · 义务](行为规范002.lean#L349) · [第 42 条 · 义务](行为规范002.lean#L353) · [第 43 条 · 规定要求核对](条文补录1401.lean#L260) · [第 44 条 · 并列三项任务](条文补录1101.lean#L169) · [第 45 条 · 条件义务](条文补录401.lean#L795) · [第 46 条 · 条件义务](条文补录401.lean#L808) · [第 47 条 · 并列行为核对](条文补录2301.lean#L418) · [第 49 条 · 罚款区间](条文补录001.lean#L1321) · [第 50 条 · 任一情形](条文补录001.lean#L1334) · [第 51 条 · 罚款区间](条文补录001.lean#L1349) · [第 52 条 · 罚款区间](数值规则.lean#L431) · [第 53 条 · 罚款区间](条文补录001.lean#L1365) · [第 54 条 · 罚款区间](条文补录001.lean#L1378) · [第 55 条 · 任一情形](条文补录001.lean#L1391) · [第 57 条 · 法律法规转致](条文补录1001.lean#L273) · [第 58 条 · 数量上限](条文补录101.lean#L416) |
| [大连市消防条例](原文/大连市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L686) · [第 3 条 · 直接负责事项](条文补录801.lean#L386) · [第 4 条 · 义务](行为规范002.lean#L360) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 7 条 · 义务](行为规范002.lean#L364) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 9 条 · 义务](行为规范002.lean#L368) · [第 10 条 · 条件义务](条文补录401.lean#L821) · [第 11 条 · 普遍禁止](条文补录701.lean#L157) · [第 12 条 · 阶段义务](条文补录501.lean#L314) · [第 13 条 · 及时办理](条文补录1201.lean#L507) · [第 15 条 · 分句条件禁止](条文补录601.lean#L651) · [第 16 条 · 分句条件义务](条文补录601.lean#L664) · [第 17 条 · 条件义务](条文补录401.lean#L834) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 19 条 · 义务](行为规范002.lean#L372) · [第 20 条 · 阶段义务](条文补录501.lean#L327) · [第 21 条 · 逐年办理](条文补录1201.lean#L520) · [第 22 条 · 阶段义务](条文补录501.lean#L340) · [第 24 条 · 禁止](行为规范002.lean#L376) · [第 25 条 · 数量下限](条文补录101.lean#L433) · [第 27 条 · 普遍禁止](条文补录701.lean#L170) · [第 29 条 · 并列时效核对](条文补录2301.lean#L432) · [第 30 条 · 义务](行为规范002.lean#L380) · [第 31 条 · 义务](行为规范002.lean#L384) · [第 32 条 · 义务](行为规范002.lean#L388) · [第 33 条 · 条件许可行为](条文补录901.lean#L311) · [第 34 条 · 阶段义务](条文补录501.lean#L353) · [第 35 条 · 主体许可行为](条文补录901.lean#L324) · [第 38 条 · 罚款区间](条文补录001.lean#L1406) · [第 40 条 · 罚款区间](条文补录001.lean#L1423) · [第 41 条 · 罚款区间](条文补录001.lean#L1439) · [第 42 条 · 罚款区间](数值规则.lean#L444) · [第 43 条 · 罚款区间](条文补录001.lean#L1452) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L54) |
| [大连市湿地保护条例](原文/大连市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e) | 31 | [第 2 条 · 数量上限](条文补录101.lean#L444) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 并列三项任务](条文补录1101.lean#L182) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 义务](行为规范002.lean#L395) · [第 7 条 · 义务](行为规范002.lean#L399) · [第 8 条 · 义务](行为规范002.lean#L403) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L311) · [第 10 条 · 义务](行为规范002.lean#L407) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 13 条 · 普遍禁止](条文补录701.lean#L183) · [第 14 条 · 义务](行为规范002.lean#L411) · [第 15 条 · 义务](行为规范002.lean#L415) · [第 16 条 · 数量上限](条文补录101.lean#L457) · [第 17 条 · 加强工作](条文补录1701.lean#L77) · [第 18 条 · 义务](行为规范002.lean#L419) · [第 19 条 · 并列义务](条文补录401.lean#L847) · [第 21 条 · 禁止行为](条文补录001.lean#L1465) · [第 22 条 · 阶段义务](条文补录501.lean#L366) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 24 条 · 义务](行为规范002.lean#L423) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 26 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 27 条 · 义务](行为规范002.lean#L427) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 29 条 · 罚款区间](数值规则.lean#L457) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 31 条 · 施行日](条文补录001.lean#L1485) |
| [大连市物业管理条例](原文/大连市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253) | 75 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 义务](行为规范002.lean#L434) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 村居委员会职责](条文补录701.lean#L196) · [第 7 条 · 义务](行为规范002.lean#L438) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 10 条 · 规定要求核对](条文补录1401.lean#L286) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 12 条 · 义务](行为规范002.lean#L442) · [第 13 条 · 日数余量](条文补录001.lean#L1498) · [第 14 条 · 全部条件](条文补录001.lean#L1523) · [第 15 条 · 日数余量](条文补录001.lean#L1544) · [第 19 条 · 条件义务](条文补录401.lean#L860) · [第 20 条 · 日数余量](条文补录001.lean#L1560) · [第 21 条 · 日数余量](条文补录001.lean#L1575) · [第 22 条 · 办理管理主体](条文补录2201.lean#L207) · [第 23 条 · 比例下限](条文补录101.lean#L470) · [第 24 条 · 及时办理](条文补录1201.lean#L533) · [第 26 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 27 条 · 数量下限](条文补录101.lean#L489) · [第 28 条 · 数量上限](条文补录101.lean#L501) · [第 30 条 · 日数余量](条文补录001.lean#L1589) · [第 31 条 · 清单职责适用](条文补录2001.lean#L153) · [第 32 条 · 禁止行为](条文补录001.lean#L1603) · [第 33 条 · 日数余量](条文补录001.lean#L1619) · [第 34 条 · 义务](行为规范002.lean#L446) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 36 条 · 条件义务](条文补录401.lean#L873) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 38 条 · 日数余量](条文补录001.lean#L1633) · [第 39 条 · 书面方式](条文补录1201.lean#L546) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 41 条 · 阶段义务](条文补录501.lean#L379) · [第 42 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 44 条 · 依规办理核对](条文补录3801.lean#L138) · [第 45 条 · 会同办理](条文补录1201.lean#L559) · [第 46 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 47 条 · 业主参与及过半同意](条文补录201.lean#L32) · [第 48 条 · 条件许可行为](条文补录901.lean#L337) · [第 50 条 · 日数余量](条文补录001.lean#L1647) · [第 51 条 · 条件义务](条文补录401.lean#L886) · [第 52 条 · 义务](行为规范002.lean#L450) · [第 54 条 · 业主参与及四分之三同意](条文补录201.lean#L49) · [第 55 条 · 数量上限](条文补录101.lean#L514) · [第 56 条 · 条件义务](条文补录401.lean#L899) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 58 条 · 并列原则核对](条文补录1401.lean#L299) · [第 59 条 · 义务](行为规范002.lean#L454) · [第 60 条 · 义务](行为规范002.lean#L458) · [第 62 条 · 期限余量](数值规则.lean#L471) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 69 条 · 罚款区间](条文补录001.lean#L1660) · [第 70 条 · 罚款区间](条文补录001.lean#L1673) · [第 71 条 · 罚款区间](条文补录001.lean#L1686) · [第 72 条 · 罚款区间](条文补录001.lean#L1699) · [第 73 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 74 条 · 法律法规转致](条文补录1001.lean#L286) |
| [大连市特种海产品资源保护管理条例](原文/大连市特种海产品资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df) | 28 | [第 6 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 12 条 · 决定审批主体](条文补录2201.lean#L220) · [第 13 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 18 条 · 普遍禁止](条文补录701.lean#L209) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 20 条 · 罚款区间](数值规则.lean#L484) · [第 21 条 · 倍数罚款](条文补录101.lean#L540) · [第 23 条 · 条件许可行为](条文补录901.lean#L350) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L312) |
| [大连市环境保护条例](原文/大连市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4) | 75 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 4 条 · 义务](行为规范002.lean#L465) · [第 6 条 · 职责分工事项](条文补录801.lean#L446) · [第 7 条 · 义务](行为规范002.lean#L469) · [第 8 条 · 义务](行为规范002.lean#L473) · [第 9 条 · 义务](行为规范002.lean#L477) · [第 10 条 · 并列义务](条文补录401.lean#L912) · [第 11 条 · 义务](行为规范002.lean#L481) · [第 12 条 · 义务](行为规范002.lean#L485) · [第 13 条 · 条件义务](条文补录401.lean#L925) · [第 14 条 · 分句条件禁止](条文补录601.lean#L690) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 16 条 · 义务](行为规范002.lean#L489) · [第 17 条 · 普遍禁止](条文补录701.lean#L222) · [第 18 条 · 义务](行为规范002.lean#L493) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 20 条 · 义务](行为规范002.lean#L497) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 22 条 · 数量下限](条文补录101.lean#L554) · [第 26 条 · 列举情形之一](条文补录301.lean#L702) · [第 27 条 · 义务](行为规范002.lean#L501) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 29 条 · 义务](行为规范002.lean#L505) · [第 30 条 · 义务](行为规范002.lean#L509) · [第 32 条 · 义务](行为规范002.lean#L513) · [第 33 条 · 义务](行为规范002.lean#L517) · [第 34 条 · 并列义务](条文补录401.lean#L938) · [第 35 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 36 条 · 并列两项任务](条文补录1101.lean#L195) · [第 37 条 · 日数余量](条文补录001.lean#L1714) · [第 38 条 · 分句条件禁止](条文补录601.lean#L703) · [第 39 条 · 主体许可行为](条文补录901.lean#L363) · [第 41 条 · 鼓励事项](条文补录1501.lean#L530) · [第 43 条 · 义务](行为规范002.lean#L521) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 45 条 · 阶段义务](条文补录501.lean#L405) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 51 条 · 义务](行为规范002.lean#L525) · [第 52 条 · 分句条件义务](条文补录601.lean#L716) · [第 53 条 · 义务与禁止](条文补录601.lean#L729) · [第 54 条 · 义务](行为规范002.lean#L529) · [第 55 条 · 义务](行为规范002.lean#L533) · [第 56 条 · 条件义务](条文补录401.lean#L951) · [第 58 条 · 阶段义务](条文补录501.lean#L418) · [第 59 条 · 公示公开要求](条文补录2401.lean#L206) · [第 61 条 · 工作日数余量](条文补录001.lean#L1731) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 63 条 · 并列行为核对](条文补录2301.lean#L446) · [第 64 条 · 义务](行为规范002.lean#L537) · [第 65 条 · 条件许可行为](条文补录901.lean#L376) · [第 66 条 · 罚款区间](条文补录001.lean#L1746) · [第 67 条 · 罚款区间](条文补录001.lean#L1759) · [第 68 条 · 罚款区间](数值规则.lean#L503) · [第 69 条 · 罚款区间](条文补录001.lean#L1772) · [第 70 条 · 罚款区间](条文补录001.lean#L1785) · [第 71 条 · 罚款区间](条文补录001.lean#L1798) · [第 72 条 · 罚款区间](条文补录001.lean#L1811) |
| [大连市生活垃圾分类管理条例](原文/大连市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784) | 67 | [第 2 条 · 地域和事项](条文补录301.lean#L721) · [第 5 条 · 义务](行为规范002.lean#L544) · [第 6 条 · 义务](行为规范002.lean#L548) · [第 8 条 · 村居委员会职责](条文补录701.lean#L235) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L234) · [第 13 条 · 义务](行为规范002.lean#L552) · [第 14 条 · 义务](行为规范002.lean#L556) · [第 15 条 · 义务](行为规范002.lean#L560) · [第 16 条 · 条件义务](条文补录401.lean#L964) · [第 17 条 · 条件义务](条文补录401.lean#L977) · [第 18 条 · 义务](行为规范002.lean#L564) · [第 19 条 · 义务](行为规范002.lean#L568) · [第 21 条 · 义务](行为规范002.lean#L572) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 23 条 · 并列两项任务](条文补录1101.lean#L208) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 28 条 · 鼓励事项](条文补录1501.lean#L558) · [第 31 条 · 义务](行为规范002.lean#L576) · [第 32 条 · 制定文件](条文补录1601.lean#L428) · [第 35 条 · 条件义务](条文补录401.lean#L990) · [第 37 条 · 并列依据核对](条文补录2301.lean#L460) · [第 38 条 · 条件义务](条文补录401.lean#L1003) · [第 42 条 · 并列依据核对](条文补录2301.lean#L474) · [第 43 条 · 两项禁止](条文补录601.lean#L742) · [第 46 条 · 分项义务](条文补录301.lean#L739) · [第 47 条 · 条件义务](条文补录401.lean#L1016) · [第 48 条 · 义务](行为规范002.lean#L580) · [第 51 条 · 义务](行为规范002.lean#L584) · [第 52 条 · 义务](行为规范002.lean#L588) · [第 53 条 · 义务](行为规范002.lean#L592) · [第 54 条 · 义务](行为规范002.lean#L596) · [第 55 条 · 义务](行为规范002.lean#L600) · [第 56 条 · 工作日数余量](条文补录001.lean#L1824) · [第 58 条 · 罚款区间](数值规则.lean#L516) · [第 59 条 · 罚款区间](条文补录001.lean#L1838) · [第 60 条 · 任一情形](条文补录001.lean#L1851) · [第 61 条 · 任一情形](条文补录001.lean#L1866) · [第 62 条 · 任一情形](条文补录001.lean#L1881) · [第 63 条 · 履职行为处分核对](条文补录3401.lean#L96) |
| [大连市畜禽养殖污染防治条例](原文/大连市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3) | 42 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 4 条 · 义务](行为规范002.lean#L607) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 及时办理](条文补录1201.lean#L611) · [第 7 条 · 义务](行为规范002.lean#L611) · [第 8 条 · 并列依据核对](条文补录2301.lean#L488) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范002.lean#L615) · [第 11 条 · 义务](行为规范002.lean#L619) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 17 条 · 并列行为核对](条文补录2301.lean#L502) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 21 条 · 义务](行为规范002.lean#L623) · [第 23 条 · 标准规范核对](条文补录1401.lean#L312) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 25 条 · 义务](行为规范002.lean#L627) · [第 26 条 · 鼓励事项](条文补录1501.lean#L586) · [第 27 条 · 及时办理](条文补录1201.lean#L624) · [第 29 条 · 及时办理](条文补录1201.lean#L637) · [第 30 条 · 义务](行为规范002.lean#L631) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 33 条 · 义务](行为规范002.lean#L635) · [第 34 条 · 条件权利行使](条文补录901.lean#L389) · [第 35 条 · 法律法规转致](条文补录1001.lean#L325) · [第 36 条 · 罚款区间](数值规则.lean#L529) · [第 37 条 · 罚款区间](条文补录001.lean#L1897) · [第 38 条 · 罚款区间](条文补录001.lean#L1910) · [第 41 条 · 组织实施主体](条文补录2201.lean#L233) |
| [大连市知识产权保护与促进条例](原文/大连市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L758) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 义务](行为规范002.lean#L642) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 义务](行为规范002.lean#L646) · [第 8 条 · 并列两项任务](条文补录1101.lean#L221) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 11 条 · 义务](行为规范002.lean#L650) · [第 12 条 · 并列行为核对](条文补录2301.lean#L516) · [第 13 条 · 义务](行为规范002.lean#L654) · [第 14 条 · 并列行为核对](条文补录2301.lean#L530) · [第 16 条 · 义务](行为规范002.lean#L658) · [第 17 条 · 义务](行为规范002.lean#L662) · [第 18 条 · 条件许可行为](条文补录901.lean#L402) · [第 20 条 · 义务](行为规范002.lean#L666) · [第 21 条 · 义务](行为规范002.lean#L670) · [第 22 条 · 义务](行为规范002.lean#L674) · [第 23 条 · 并列两项任务](条文补录1101.lean#L234) · [第 24 条 · 并列四项任务](条文补录1101.lean#L247) · [第 26 条 · 并列两项任务](条文补录1101.lean#L260) · [第 27 条 · 义务](行为规范002.lean#L678) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 29 条 · 义务](行为规范002.lean#L682) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 31 条 · 义务](行为规范002.lean#L686) · [第 32 条 · 施行日](条文补录001.lean#L1923) |
| [大连市社会信用条例](原文/大连市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L775) · [第 4 条 · 普遍禁止](条文补录701.lean#L248) · [第 5 条 · 义务](行为规范002.lean#L693) · [第 7 条 · 办理管理主体](条文补录2201.lean#L246) · [第 9 条 · 义务](行为规范002.lean#L697) · [第 10 条 · 义务](行为规范002.lean#L701) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 16 条 · 鼓励事项](条文补录1501.lean#L628) · [第 20 条 · 条件义务](条文补录401.lean#L1029) · [第 21 条 · 义务](行为规范002.lean#L705) · [第 22 条 · 鼓励事项](条文补录1501.lean#L642) · [第 23 条 · 义务](行为规范002.lean#L709) · [第 25 条 · 分项禁止](条文补录301.lean#L791) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 28 条 · 义务](行为规范002.lean#L713) · [第 29 条 · 清单许可适用](条文补录2001.lean#L167) · [第 30 条 · 适应关系核对](条文补录2701.lean#L324) · [第 32 条 · 任一情形](条文补录001.lean#L1936) · [第 33 条 · 条件义务](条文补录401.lean#L1042) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 37 条 · 鼓励事项](条文补录1501.lean#L656) · [第 38 条 · 义务](行为规范002.lean#L717) · [第 39 条 · 义务](行为规范002.lean#L721) · [第 41 条 · 任一情形](条文补录001.lean#L1954) · [第 42 条 · 期限余量](数值规则.lean#L542) · [第 43 条 · 工作日数余量](条文补录001.lean#L1970) · [第 44 条 · 分句条件义务](条文补录601.lean#L755) · [第 45 条 · 义务](行为规范002.lean#L725) · [第 46 条 · 义务](行为规范002.lean#L729) · [第 47 条 · 鼓励事项](条文补录1501.lean#L670) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 50 条 · 并列原则核对](条文补录1401.lean#L338) · [第 51 条 · 义务](行为规范002.lean#L733) · [第 52 条 · 义务](行为规范002.lean#L737) · [第 53 条 · 义务与禁止](条文补录601.lean#L768) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 56 条 · 义务](行为规范002.lean#L741) · [第 57 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 59 条 · 罚款区间](条文补录001.lean#L1983) · [第 60 条 · 处罚转致核对](条文补录3301.lean#L96) |
| [大连市种子管理条例](原文/大连市种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c) | 31 | [第 5 条 · 办理管理主体](条文补录2201.lean#L259) · [第 6 条 · 鼓励事项](条文补录1501.lean#L684) · [第 7 条 · 并列义务](条文补录401.lean#L1055) · [第 19 条 · 直接负责事项](条文补录801.lean#L476) · [第 23 条 · 罚款区间](数值规则.lean#L557) · [第 26 条 · 履职行为行政处分核对](条文补录3401.lean#L110) · [第 27 条 · 司法机关追究分支](条文补录1001.lean#L338) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L346) |
| [大连市经营主体服务条例](原文/大连市经营主体服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0) | 37 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 义务](行为规范002.lean#L748) · [第 5 条 · 义务](行为规范002.lean#L752) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 8 条 · 数量上限](条文补录101.lean#L565) · [第 9 条 · 义务](行为规范002.lean#L756) · [第 10 条 · 义务](行为规范002.lean#L760) · [第 11 条 · 义务](行为规范002.lean#L764) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 13 条 · 并列两项任务](条文补录1101.lean#L273) · [第 14 条 · 清单义务适用](条文补录2001.lean#L181) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 16 条 · 条件禁止](条文补录401.lean#L1068) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 19 条 · 义务](行为规范002.lean#L768) · [第 20 条 · 义务](行为规范002.lean#L772) · [第 21 条 · 并列两项任务](条文补录1101.lean#L286) · [第 22 条 · 义务](行为规范002.lean#L776) · [第 23 条 · 义务](行为规范002.lean#L780) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 29 条 · 义务](行为规范002.lean#L784) · [第 30 条 · 先义务后禁止分句核对](条文补录4901.lean#L46) · [第 31 条 · 办理程度核对](条文补录2501.lean#L312) · [第 32 条 · 义务](行为规范002.lean#L788) · [第 33 条 · 义务](行为规范002.lean#L792) · [第 34 条 · 层级履行核对](条文补录4701.lean#L43) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 37 条 · 施行日](条文补录001.lean#L2000) |
| [大连市轨道交通条例](原文/大连市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0) | 63 | [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 4 条 · 并列原则核对](条文补录1401.lean#L364) · [第 5 条 · 职责分工事项](条文补录801.lean#L491) · [第 6 条 · 决定审批主体](条文补录2201.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L799) · [第 8 条 · 规划方案核对](条文补录1401.lean#L377) · [第 9 条 · 听取职责核对](条文补录2801.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L1081) · [第 11 条 · 未办手续禁止分支](条文补录3501.lean#L41) · [第 13 条 · 组织实施主体](条文补录2201.lean#L285) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 18 条 · 提前量](条文补录101.lean#L577) · [第 19 条 · 数量下限](条文补录101.lean#L588) · [第 20 条 · 义务](行为规范002.lean#L803) · [第 21 条 · 义务](行为规范002.lean#L807) · [第 23 条 · 义务](行为规范002.lean#L811) · [第 24 条 · 义务](行为规范002.lean#L815) · [第 25 条 · 义务](行为规范002.lean#L819) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 27 条 · 义务](行为规范002.lean#L823) · [第 28 条 · 义务](行为规范002.lean#L827) · [第 29 条 · 义务与禁止](条文补录601.lean#L781) · [第 30 条 · 条件义务](条文补录401.lean#L1094) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 36 条 · 义务](行为规范002.lean#L831) · [第 38 条 · 义务](行为规范002.lean#L835) · [第 39 条 · 周期办理](条文补录1201.lean#L650) · [第 40 条 · 义务](行为规范002.lean#L839) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 45 条 · 禁止行为](条文补录001.lean#L2013) · [第 47 条 · 会同办理](条文补录1201.lean#L663) · [第 48 条 · 并列行为核对](条文补录2301.lean#L544) · [第 49 条 · 阶段义务](条文补录501.lean#L431) · [第 50 条 · 组织职责核对](条文补录2801.lean#L286) · [第 51 条 · 配合职责核对](条文补录2801.lean#L299) · [第 52 条 · 任一情形](条文补录001.lean#L2031) · [第 53 条 · 条件许可行为](条文补录901.lean#L415) · [第 54 条 · 罚款区间](条文补录001.lean#L2048) · [第 55 条 · 罚款区间](数值规则.lean#L580) · [第 56 条 · 任一情形](条文补录001.lean#L2062) · [第 57 条 · 罚款区间](条文补录001.lean#L2078) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 59 条 · 任一情形](条文补录001.lean#L2093) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 63 条 · 施行日](条文补录001.lean#L2108) |
| [大连市通信基础设施建设与保护条例](原文/大连市通信基础设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3) | 28 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 义务](行为规范002.lean#L846) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 义务](行为规范002.lean#L850) · [第 6 条 · 两项禁止](条文补录601.lean#L794) · [第 7 条 · 并列原则核对](条文补录1401.lean#L390) · [第 8 条 · 义务](行为规范002.lean#L854) · [第 9 条 · 义务](行为规范002.lean#L858) · [第 10 条 · 分句条件义务](条文补录601.lean#L807) · [第 11 条 · 条件义务](条文补录401.lean#L1107) · [第 14 条 · 数量下限](条文补录101.lean#L600) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 16 条 · 条件义务](条文补录401.lean#L1120) · [第 17 条 · 标准规范核对](条文补录1401.lean#L403) · [第 18 条 · 条件义务](条文补录401.lean#L1133) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 20 条 · 条件义务](条文补录401.lean#L1146) · [第 22 条 · 及时办理](条文补录1201.lean#L676) · [第 23 条 · 禁止行为](条文补录001.lean#L2121) · [第 25 条 · 数量下限](条文补录101.lean#L615) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 28 条 · 施行日](条文补录001.lean#L2143) |
| [大连市邮政条例](原文/大连市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L827) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 义务](行为规范002.lean#L865) · [第 5 条 · 原则适用核对](条文补录3801.lean#L152) · [第 6 条 · 加强工作](条文补录1701.lean#L90) · [第 7 条 · 义务](行为规范002.lean#L869) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 11 条 · 阶段义务](条文补录501.lean#L444) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 14 条 · 义务](行为规范002.lean#L873) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 16 条 · 鼓励事项](条文补录1501.lean#L698) · [第 17 条 · 日数余量](条文补录001.lean#L2156) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 19 条 · 义务](行为规范002.lean#L877) · [第 20 条 · 义务](行为规范002.lean#L881) · [第 21 条 · 禁止行为](条文补录001.lean#L2170) · [第 23 条 · 日数余量](条文补录001.lean#L2188) · [第 24 条 · 日数余量](条文补录001.lean#L2201) · [第 25 条 · 日数余量](条文补录001.lean#L2215) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 27 条 · 义务](行为规范002.lean#L885) · [第 28 条 · 鼓励事项](条文补录1501.lean#L712) · [第 29 条 · 义务](行为规范002.lean#L889) · [第 31 条 · 条件许可行为](条文补录901.lean#L428) · [第 32 条 · 义务](行为规范002.lean#L893) · [第 35 条 · 义务](行为规范002.lean#L897) · [第 36 条 · 并列义务](条文补录401.lean#L1159) · [第 38 条 · 期限余量](数值规则.lean#L593) · [第 39 条 · 义务](行为规范002.lean#L901) · [第 40 条 · 罚款区间](条文补录001.lean#L2228) · [第 41 条 · 罚款区间](条文补录001.lean#L2241) · [第 42 条 · 罚款区间](条文补录001.lean#L2254) · [第 43 条 · 罚款区间](条文补录001.lean#L2267) · [第 44 条 · 罚款区间](条文补录001.lean#L2280) |
| [大连市防震减灾条例](原文/大连市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L843) · [第 3 条 · 义务](行为规范001.lean#L302) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 5 条 · 义务](行为规范001.lean#L306) · [第 6 条 · 义务](行为规范001.lean#L310) · [第 7 条 · 义务](行为规范001.lean#L314) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L318) · [第 10 条 · 义务](行为规范001.lean#L322) · [第 11 条 · 两项禁止](条文补录601.lean#L820) · [第 12 条 · 义务](行为规范001.lean#L326) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L324) · [第 14 条 · 分项义务](条文补录301.lean#L859) · [第 15 条 · 义务](行为规范001.lean#L330) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 18 条 · 义务](行为规范001.lean#L334) · [第 19 条 · 义务](行为规范001.lean#L338) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 21 条 · 义务](行为规范001.lean#L342) · [第 22 条 · 并列两项任务](条文补录1101.lean#L299) · [第 23 条 · 义务](行为规范001.lean#L346) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 26 条 · 加强工作](条文补录1701.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L350) · [第 28 条 · 义务](行为规范001.lean#L354) |
| [大连市风景名胜区条例](原文/大连市风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd) | 30 | [第 3 条 · 义务](行为规范002.lean#L908) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 6 条 · 义务](行为规范002.lean#L912) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L457) · [第 10 条 · 阶段义务](条文补录501.lean#L470) · [第 11 条 · 条件义务](条文补录401.lean#L1172) · [第 12 条 · 批准或同意等前提](条文补录501.lean#L483) · [第 13 条 · 并列行为核对](条文补录2301.lean#L558) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 23 条 · 制定编制主体](条文补录2201.lean#L298) · [第 25 条 · 罚款区间](数值规则.lean#L607) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 28 条 · 司法机关追究分支](条文补录1001.lean#L377) · [第 30 条 · 施行日](条文补录001.lean#L2294) |
| [大连港口条例](原文/大连港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942) | 40 | [第 3 条 · 职责分工事项](条文补录801.lean#L536) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 义务](行为规范002.lean#L919) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 7 条 · 规划方案核对](条文补录1401.lean#L416) · [第 8 条 · 数量上限](条文补录101.lean#L627) · [第 9 条 · 数量上限](条文补录101.lean#L640) · [第 11 条 · 规划方案核对](条文补录1401.lean#L429) · [第 13 条 · 义务](行为规范002.lean#L923) · [第 14 条 · 期限余量](数值规则.lean#L629) · [第 15 条 · 及时办理](条文补录1201.lean#L715) · [第 16 条 · 并列义务](条文补录401.lean#L1185) · [第 18 条 · 义务](行为规范002.lean#L927) · [第 19 条 · 并列行为核对](条文补录2301.lean#L572) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 23 条 · 义务](行为规范002.lean#L931) · [第 24 条 · 义务](行为规范002.lean#L935) · [第 25 条 · 立即办理](条文补录1201.lean#L728) · [第 26 条 · 立即办理](条文补录1201.lean#L741) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 31 条 · 并列行为核对](条文补录2301.lean#L586) · [第 32 条 · 列举情形之一](条文补录301.lean#L877) · [第 33 条 · 义务](行为规范002.lean#L939) · [第 34 条 · 罚款区间](条文补录001.lean#L2307) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 36 条 · 列举行为行政处分核对](条文补录3401.lean#L124) |
| [大连市节约用水条例](原文/大连市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e5d371c7fdd) | 待核 | — |
