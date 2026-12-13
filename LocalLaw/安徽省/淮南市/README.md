# 淮南市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **45 件**。其中 40 件合计 **1,442 条**，5 件条数待核。已开始 40 件，含 1274 条规则和 37 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [淮南市中小学校学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8)

施行日 2011-06-01。

> 第二十三条　学生人身伤害事故经调解达成一致意见的，应当制作调解协议书，由双方当事人及调解人员签字或者盖章。

[第 23 条 · 学生人身伤害事故调解 · 查看 Lean 形式化](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生人身伤害事故调解。达成一致意见时制作调解协议书，双方当事人与调解人员各自签字或盖章。 -/
def settlementProcedureMet (agreement written firstSigned firstSealed secondSigned secondSealed
    mediatorSigned mediatorSealed : Bool) : Bool :=
  !agreement || (written && (firstSigned || firstSealed) && (secondSigned || secondSealed) &&
    (mediatorSigned || mediatorSealed))

theorem settlement_requires_mediator_authentication
    (written firstSigned firstSealed secondSigned secondSealed : Bool) :
    settlementProcedureMet true written firstSigned firstSealed secondSigned secondSealed false false =
      false := by
  simp [settlementProcedureMet]

example : settlementProcedureMet true true true false false true true false = true := by decide
example : settlementProcedureMet true true true false false true false false = false := by decide
```

</details>

> 第二十四条　任何单位和个人不得阻挠、干涉依法进行的学生人身伤害事故调查处理，不得侮辱、殴打、恐吓学校教职员工和学生，不得侵占、损毁学校的校舍、场地、其他教育教学和生活设施设备及财产，不得妨碍学校正常的教育教学秩序。

[第 24 条 · 依法进行的事故调查处理 · 查看 Lean 形式化](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法进行的事故调查处理。单位和个人不得阻挠或干涉依法进行的学生人身伤害事故调查处理。 -/
def investigationInterferenceRuleMet (lawful obstructs interferes : Bool) : Bool :=
  !lawful || (!obstructs && !interferes)

theorem interference_bars_compliance (obstructs : Bool) :
    investigationInterferenceRuleMet true obstructs true = false := by
  simp [investigationInterferenceRuleMet]

example : investigationInterferenceRuleMet true false false = true := by decide
example : investigationInterferenceRuleMet true true false = false := by decide
```

</details>

### [淮南市保护和奖励见义勇为人员条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4)

施行日 2009-01-01。

> 第十三条　见义勇为负伤人员的医疗费、误工费等费用，依法由加害人或者责任人承担；没有加害人、责任人或者加害人、责任人没有能力承担的，由有关单位和部门按照本条例第十四条、第十五条的规定承担。
> 受益人应当对见义勇为负伤人员的医疗费、误工费等费用，依法给予适当补偿。

[第 13 条 · 见义勇为负伤相关费用的承担顺序 · 查看 Lean 形式化](淮南市保护和奖励见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为负伤相关费用的承担顺序。没有可承担费用的加害人或责任人时，由有关单位和部门按第十四、十五条承担。 -/
def fallbackExpenseAllocation (hasWrongdoer wrongdoerCanPay hasResponsible responsibleCanPay : Bool) :
    Bool :=
  !((hasWrongdoer && wrongdoerCanPay) || (hasResponsible && responsibleCanPay))

theorem able_responsible_party_precludes_fallback (wrongdoerCanPay : Bool) :
    fallbackExpenseAllocation false wrongdoerCanPay true true = false := by
  simp [fallbackExpenseAllocation]

example : fallbackExpenseAllocation true false false false = true := by decide
example : fallbackExpenseAllocation false false true true = false := by decide
```

</details>

> 第二十四条　市见义勇为专项基金（资金）应当用于:
> （一）表彰、奖励和抚恤、慰问见义勇为人员;
> （二）办理见义勇为牺牲或伤残人员无记名人身保险;
> （三）补助因见义勇为而伤残、牺牲、家庭生活困难的人员或者按照本条例第十四条、第十五条规定承担的医疗费、误工费等；
> （四）保护和奖励见义勇为人员需要支付的其他费用。
> 县、区见义勇为专项经费主要用于慰问、补助见义勇为生活困难人员等发生的费用。

[第 24 条 · 市见义勇为专项基金用途 · 查看 Lean 形式化](淮南市保护和奖励见义勇为人员条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市见义勇为专项基金用途。市专项基金可用于条文列明的用途及保护和奖励见义勇为人员所需的其他费用。 -/
def municipalFundPurpose (commendationOrSupport qualifyingInsurance qualifyingSubsidy
    otherNecessaryCost : Bool) : Bool :=
  commendationOrSupport || qualifyingInsurance || qualifyingSubsidy || otherNecessaryCost

theorem unrelated_expense_outside_municipal_fund_purposes (otherNecessaryCost : Bool) :
    municipalFundPurpose false false false otherNecessaryCost = otherNecessaryCost := by
  simp [municipalFundPurpose]

example : municipalFundPurpose false true false false = true := by decide
example : municipalFundPurpose false false false false = false := by decide
```

</details>

### [淮南市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c)

索引公布日 2020-01-08，施行日 2020-03-01。

> 第七条　公安机关、城市管理行政执法部门应当向社会公布违法养犬、流浪犬收留的举报电话;接到举报后应当及时处理，并将处理结果告知举报人。

[第 7 条 · 养犬举报的行政处理 · 查看 Lean 形式化](淮南市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬举报的行政处理。公安机关和城市管理行政执法部门公布举报电话，接报后及时处理并告知举报人。 -/
def complaintProcedureMet (hotlinePublished received handledTimely notifiedReporter : Bool) :
    Bool :=
  hotlinePublished && (!received || (handledTimely && notifiedReporter))

theorem timely_handling_does_not_replace_notice (hotlinePublished : Bool) :
    complaintProcedureMet hotlinePublished true true false = false := by
  simp [complaintProcedureMet]

example : complaintProcedureMet true true true true = true := by decide
example : complaintProcedureMet true true true false = false := by decide
```

</details>

> 第九条　养犬人应当通过养犬管理服务窗口或者在线服务平台，向公安机关申请办理养犬登记。符合准养登记条件的，由公安机关办理养犬登记，核发犬牌，植入电子标识；不符合准养登记条件的，不予登记并书面说明理由。
> 犬牌的费用由财政承担，电子标识的费用由养犬人承担。

[第 9 条 · 不符合准养登记条件的申请 · 查看 Lean 形式化](淮南市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合准养登记条件的申请。对不符合准养登记条件的申请不予登记并书面说明理由。 -/
def ineligibleRegistrationRuleMet (eligible registered writtenReasons : Bool) : Bool :=
  eligible || (!registered && writtenReasons)

theorem ineligible_cannot_be_registered (writtenReasons : Bool) :
    ineligibleRegistrationRuleMet false true writtenReasons = false := by
  simp [ineligibleRegistrationRuleMet]

example : ineligibleRegistrationRuleMet false false true = true := by decide
example : ineligibleRegistrationRuleMet false false false = false := by decide
```

</details>

### [淮南市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第二十条　城市管线管理应当达到下列要求：
> （一）新建、改建、扩建城市道路、广场，实行管线入地，其附属设施采取入室等隐蔽方式设置。但是按照设计施工规范不能入地或者现场不具备入地条件的除外；
> （二）管线设置规范，标识清晰明显，不得妨碍城市道路交通，不得影响城市道路整体景观；
> （三）管线出现脱落、断裂等，及时修复；
> （四）各类管线工程资料按照有关规定移交城建档案管理机构统一管理。

[第 20 条 · 城市道路与广场建设中的管线入地义务 · 查看 Lean 形式化](淮南市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路与广场建设中的管线入地义务。新建、改建、扩建城市道路或广场时，管线原则上入地。按规范不能入地或现场不具备条件时例外。 -/
def undergroundRequired (coveredProject standardsPermit sitePermits : Bool) : Bool :=
  coveredProject && standardsPermit && sitePermits

theorem site_infeasibility_exempts_underground_requirement (standardsPermit : Bool) :
    undergroundRequired true standardsPermit false = false := by
  simp [undergroundRequired]

example : undergroundRequired true true true = true := by decide
example : undergroundRequired true false true = false := by decide
```

</details>

> 第四十二条　已由城市管理行政执法部门行使的相对集中行政处罚权以及与之有关的行政强制权，城市管理相关部门不得再行使，但是应当依法继续履行行政管理和监督职责。

[第 42 条 · 行政处罚权相对集中后的相关部门职责 · 查看 Lean 形式化](淮南市城市管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚权相对集中后的相关部门职责。相关部门不得再行使已由城管执法部门行使的相对集中行政处罚及有关强制权，仍应依法履行管理和监督职责。 -/
def concentratedPowerRuleMet (powerConcentrated repeatedExercise management supervision : Bool) :
    Bool :=
  !powerConcentrated || (!repeatedExercise && management && supervision)

theorem continued_supervision_does_not_authorize_repeated_exercise (management : Bool) :
    concentratedPowerRuleMet true true management true = false := by
  simp [concentratedPowerRuleMet]

example : concentratedPowerRuleMet true false true true = true := by decide
example : concentratedPowerRuleMet true false true false = false := by decide
```

</details>

> 第五十三条　城市管理行政执法部门可以根据违法行为的性质和危害后果，采取不同的行政执法方式。
> 城市管理行政执法部门查处违法行为时，对情节较轻或者危害后果能够及时消除的，应当先对当事人进行教育、告诫、引导，并责令其改正；对拒不改正的，依法给予行政处罚。违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。但是法律、法规规定应当给予行政处罚的除外。

[第 53 条 · 轻微违法不处罚及其例外 · 查看 Lean 形式化](淮南市城市管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法不处罚及其例外。违法行为轻微、及时纠正且无危害后果的，不予行政处罚，但法律、法规规定应予处罚的除外。 -/
def minorViolationNoPenalty (minor timelyCorrection noHarm penaltyRequired : Bool) : Bool :=
  minor && timelyCorrection && noHarm && !penaltyRequired

theorem mandatory_penalty_excludes_leniency (timelyCorrection : Bool) :
    minorViolationNoPenalty true timelyCorrection true true = false := by
  simp [minorViolationNoPenalty]

example : minorViolationNoPenalty true true true false = true := by decide
example : minorViolationNoPenalty true true true true = false := by decide
```

</details>

### [淮南市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0)

国家库镜像公布日 2022-08-09，施行日 2022-09-01。

> 第二十一条　除不可抗力外，维护保养单位接到电梯困人故障报告后，城区范围内不超过三十分钟，其他区域一般不超过一小时到达现场实施救援。

[第 21 条 · 维护保养人员到场时限 · 查看 Lean 形式化](淮南市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) (ordinary : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false true = some 1800 := by decide
example : deadline false false true = some 3600 := by decide
example : deadline true true true = none := by decide
example : deadline false false false = none := by decide
```

</details>

### [淮南市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d)

施行日 2011-02-01。

> 第十七条　机动车所有人应当依法及时将达到报废标准的机动车交售给报废汽车回收（拆解）企业。
> 对扣留的拼装或者已达到报废标准上道路行使的机动车，经市、县公安机关交通管理部门批准后，予以收缴，并及时交报废汽车回收（拆解）企业拆解；所得款项纳入道路交通事故社会救助基金。

[第 17 条 · 第一款交售义务 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款交售义务。机动车达到报废标准时，所有人应当依法及时交售给报废汽车回收（拆解）企业。 -/
def meetsScrapSaleDuty (meetsScrapStandard soldInTime soldToRecycler : Bool) : Bool :=
  !meetsScrapStandard || (soldInTime && soldToRecycler)

theorem lateSaleDoesNotMeetScrapDuty (soldToRecycler : Bool) :
    meetsScrapSaleDuty true false soldToRecycler = false := by
  rfl

example : meetsScrapSaleDuty true true true = true := by decide
example : meetsScrapSaleDuty true true false = false := by decide
example : meetsScrapSaleDuty false false false = true := by decide
```

</details>

> 第二十条　新建、改建、扩建城市道路应当同时组织交通设计，并征求公安机关交通管理部门的意见。
> 智能交通项目设备、监控设备、交通信号灯、交通标志、交通标线、隔离设施、无障碍设施等交通安全设施，应当与道路主体工程同步投入使用。未经验收或者验收不合格的，道路不得投入使用。竣工验收应当通知公安机关交通管理部门参加。

[第 20 条 · 第一款和第二款验收要求 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款验收要求。新建、改建、扩建城市道路应同时组织交通设计并征求公安机关交通管理部门意见，未经验收或验收不合格的道路不得投入使用。 -/
inductive UrbanRoadProject where
  | newRoad | reconstruction | expansion
  deriving DecidableEq

def meetsRoadDesignRequirements (_project : UrbanRoadProject)
    (concurrentTrafficDesign consultedTrafficAuthority : Bool) : Bool :=
  concurrentTrafficDesign && consultedTrafficAuthority

inductive RoadAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def meetsModeledRoadRequirements (project : UrbanRoadProject)
    (concurrentTrafficDesign consultedTrafficAuthority : Bool)
    (acceptance : RoadAcceptance) : Bool :=
  meetsRoadDesignRequirements project concurrentTrafficDesign consultedTrafficAuthority &&
    decide (acceptance = .passed)

theorem completedDesignCannotReplaceAcceptance (project : UrbanRoadProject) :
    meetsModeledRoadRequirements project true true .pending = false := by
  rfl

example : meetsModeledRoadRequirements .newRoad true true .passed = true := by decide
example : meetsModeledRoadRequirements .reconstruction true true .failed = false := by decide
example : meetsModeledRoadRequirements .expansion true false .passed = false := by decide
```

</details>

> 第五十条　道路交通事故损害赔偿争议，当事人可以自行协商解决，或者共同请求公安机关交通管理部门、人民调解机构调解，或者申请仲裁机构仲裁，也可以直接向人民法院提起民事诉讼。

[第 50 条 · 损害赔偿争议解决途径 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损害赔偿争议解决途径。当事人可自行协商，可共同请求公安机关交通管理部门或人民调解机构调解，可申请仲裁，也可直接提起民事诉讼。 -/
inductive CompensationDisputeRoute where
  | negotiation | trafficPoliceMediation | peoplesMediation | arbitration | civilAction

def meetsArticle50RequestRule (route : CompensationDisputeRoute)
    (jointRequest : Bool) : Bool :=
  match route with
  | .trafficPoliceMediation | .peoplesMediation => jointRequest
  | .negotiation | .arbitration | .civilAction => true

theorem directCivilActionDoesNotRequireJointMediationRequest (jointRequest : Bool) :
    meetsArticle50RequestRule .civilAction jointRequest = true := by
  rfl

example : meetsArticle50RequestRule .trafficPoliceMediation true = true := by decide
example : meetsArticle50RequestRule .peoplesMediation false = false := by decide
example : meetsArticle50RequestRule .civilAction false = true := by decide
```

</details>

### [淮南市淮南牛肉汤产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079)

索引公布日 2026-01-08。

> 第四十三条　本条例自2026年2月1日起施行。

[第 43 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [淮南市中小学校学生人身伤害事故预防与处理条例](原文/淮南市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L30) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 明示途径核对](条文补录2701.lean#L25) · [第 18 条 · 立即办理](条文补录1201.lean#L26) · [第 19 条 · 立即办理](条文补录1201.lean#L39) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 及时办理](条文补录1201.lean#L52) · [第 22 条 · 条件许可行为](条文补录901.lean#L12) · [23](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L11) · [24](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L30) · [第 25 条 · 法律转致](条文补录1001.lean#L26) · [第 28 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 30 条 · 事后授权分支核对](条文补录3701.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L69) · [第 33 条 · 任一情形](条文补录001.lean#L27) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 40 条 · 施行日](条文补录001.lean#L45) |
| [淮南市保护和奖励见义勇为人员条例](原文/淮南市保护和奖励见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 并列两项任务](条文补录1101.lean#L117) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 7 条 · 任一情形](条文补录001.lean#L235) · [第 8 条 · 可选决策程序](条文补录3101.lean#L54) · [第 9 条 · 分项义务](条文补录301.lean#L162) · [第 10 条 · 期限余量](数值规则.lean#L62) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 12 条 · 义务与禁止](条文补录601.lean#L92) · [13](淮南市保护和奖励见义勇为人员条例.lean#L11) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L30) · [第 20 条 · 免费办理](条文补录1201.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L114) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [第 23 条 · 主体权利行使](条文补录901.lean#L90) · [24](淮南市保护和奖励见义勇为人员条例.lean#L28) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 26 条 · 责令改正主体](条文补录2201.lean#L64) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 29 条 · 施行日](条文补录001.lean#L252) |
| [淮南市养犬管理条例](原文/淮南市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L169) · [第 5 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [7](淮南市养犬管理条例.lean#L11) · [9](淮南市养犬管理条例.lean#L27) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 全部条件](条文补录001.lean#L478) · [第 12 条 · 全部条件](条文补录001.lean#L494) · [第 13 条 · 分句条件义务](条文补录601.lean#L131) · [第 14 条 · 期限余量](数值规则.lean#L115) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 日数余量](条文补录001.lean#L511) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L170) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 立即办理](条文补录1201.lean#L104) · [第 21 条 · 分项义务](条文补录301.lean#L260) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 26 条 · 义务](行为规范001.lean#L174) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 工作日数余量](条文补录001.lean#L524) · [第 32 条 · 禁止](行为规范001.lean#L178) · [第 33 条 · 罚款区间](条文补录001.lean#L538) · [第 34 条 · 任一情形](条文补录001.lean#L559) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 37 条 · 法律法规转致](条文补录1001.lean#L195) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 40 条 · 施行日](条文补录14202.lean#L59) |
| [淮南市城市管理条例](原文/淮南市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0) | 63 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L326) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 8 条 · 分项义务](条文补录301.lean#L451) · [第 10 条 · 协助职责核对](条文补录2801.lean#L39) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L330) · [第 14 条 · 分句条件义务](条文补录601.lean#L235) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [20](淮南市城市管理条例.lean#L11) · [第 21 条 · 清单义务适用](条文补录2001.lean#L55) · [第 22 条 · 分句条件义务](条文补录601.lean#L248) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 清单义务适用](条文补录2001.lean#L97) · [第 26 条 · 清单义务适用](条文补录2001.lean#L111) · [第 27 条 · 清单义务适用](条文补录2001.lean#L125) · [第 28 条 · 清单义务适用](条文补录2001.lean#L139) · [第 29 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [第 30 条 · 清单义务适用](条文补录2001.lean#L153) · [第 31 条 · 清单义务适用](条文补录2001.lean#L167) · [第 32 条 · 清单义务适用](条文补录2001.lean#L181) · [第 33 条 · 并列主体的禁止行为](条文补录14806.lean#L11) · [第 34 条 · 分项义务](条文补录301.lean#L472) · [第 35 条 · 分项义务](条文补录301.lean#L490) · [第 36 条 · 并列行为核对](条文补录2301.lean#L82) · [第 37 条 · 义务](行为规范001.lean#L334) · [第 38 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [42](淮南市城市管理条例.lean#L30) · [第 43 条 · 分句条件义务](条文补录601.lean#L261) · [第 44 条 · 期限余量](数值规则.lean#L225) · [第 45 条 · 义务](行为规范001.lean#L338) · [第 46 条 · 义务](行为规范001.lean#L342) · [第 47 条 · 同句分段核对义务与禁止](条文补录14804.lean#L12) · [第 48 条 · 义务](行为规范001.lean#L346) · [第 49 条 · 义务](行为规范001.lean#L350) · [第 50 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L275) · [53](淮南市城市管理条例.lean#L46) · [第 55 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 56 条 · 义务](行为规范001.lean#L354) · [第 57 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 58 条 · 罚款区间](条文补录001.lean#L1435) · [第 59 条 · 任一情形](条文补录001.lean#L1448) · [第 60 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 62 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 63 条 · 施行日](条文补录14202.lean#L115) |
| [淮南市电梯安全管理条例](原文/淮南市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 义务](行为规范001.lean#L698) · [第 6 条 · 义务](行为规范001.lean#L702) · [第 7 条 · 义务](行为规范001.lean#L706) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 11 条 · 清单义务适用](条文补录2001.lean#L279) · [第 12 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 13 条 · 分项禁止](条文补录301.lean#L789) · [第 14 条 · 日数余量](条文补录001.lean#L2008) · [第 15 条 · 数量下限](条文补录101.lean#L314) · [第 16 条 · 可选事项正反记录核对](条文补录9701.lean#L272) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L2022) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 20 条 · 立即办理](条文补录1201.lean#L338) · [21](淮南市电梯安全管理条例.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L710) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 24 条 · 工作日数余量](条文补录001.lean#L2037) · [第 25 条 · 罚款区间](条文补录001.lean#L2051) · [第 26 条 · 罚款区间](条文补录001.lean#L2064) · [第 27 条 · 责令事项核对](条文补录2601.lean#L222) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 29 条 · 法律法规转致](条文补录1001.lean#L468) · [第 30 条 · 制定编制主体](条文补录2201.lean#L194) · [第 31 条 · 施行日](条文补录14202.lean#L213) |
| [淮南市道路交通安全管理条例](原文/淮南市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 义务](行为规范001.lean#L724) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 6 条 · 无偿办理](条文补录1201.lean#L351) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 11 条 · 条件义务](条文补录401.lean#L496) · [第 12 条 · 分项义务](条文补录301.lean#L873) · [第 13 条 · 期限余量](数值规则.lean#L387) · [第 14 条 · 条件义务](条文补录401.lean#L509) · [第 16 条 · 日数余量](条文补录001.lean#L2126) · [17](淮南市道路交通安全管理条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L728) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L599) · [20](淮南市道路交通安全管理条例.lean#L28) · [第 22 条 · 分句条件义务](条文补录601.lean#L612) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L732) · [第 25 条 · 分句条件义务](条文补录601.lean#L625) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 27 条 · 禁止](行为规范001.lean#L736) · [第 28 条 · 阶段义务](条文补录501.lean#L223) · [第 29 条 · 分项义务](条文补录301.lean#L897) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 31 条 · 阶段禁止](条文补录501.lean#L236) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L651) · [第 33 条 · 分项义务](条文补录301.lean#L924) · [第 34 条 · 分句条件义务](条文补录601.lean#L664) · [第 35 条 · 条件义务](条文补录401.lean#L522) · [第 36 条 · 分句条件义务](条文补录601.lean#L677) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 38 条 · 义务](行为规范001.lean#L740) · [第 39 条 · 分项义务](条文补录301.lean#L942) · [第 40 条 · 分项义务](条文补录301.lean#L961) · [第 41 条 · 义务](行为规范001.lean#L744) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 43 条 · 制定文件](条文补录1601.lean#L428) · [第 44 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 45 条 · 义务与禁止](条文补录601.lean#L690) · [第 48 条 · 阶段义务](条文补录501.lean#L249) · [第 49 条 · 立即办理](条文补录1201.lean#L364) · [50](淮南市道路交通安全管理条例.lean#L60) · [第 52 条 · 条件义务](条文补录401.lean#L535) · [第 53 条 · 罚款区间](条文补录001.lean#L2139) · [第 54 条 · 任一情形](条文补录001.lean#L2152) · [第 57 条 · 罚款区间](条文补录001.lean#L2176) · [第 58 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 60 条 · 数量下限](条文补录101.lean#L350) · [第 61 条 · 施行日](条文补录14202.lean#L227) |
| [淮南市中小学校不动产保护和管理条例](原文/淮南市中小学校不动产保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L54) · [第 5 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 适应关系核对](条文补录2701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 两项禁止](条文补录601.lean#L14) · [第 14 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 15 条 · 责令事项核对](条文补录2601.lean#L12) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 施行日](条文补录001.lean#L14) |
| [淮南市中小学校幼儿园规划建设条例](原文/淮南市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 条件义务](条文补录401.lean#L15) · [第 6 条 · 并列原则核对](条文补录1401.lean#L13) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 标准规范核对](条文补录1401.lean#L26) · [第 9 条 · 两项禁止](条文补录601.lean#L27) · [第 10 条 · 规定要求核对](条文补录1401.lean#L39) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L52) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 同版引条前件](条文补录10201.lean#L12) · [第 18 条 · 责令事项核对](条文补录2601.lean#L26) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 施行日](条文补录001.lean#L58) |
| [淮南市产品质量促进条例](原文/淮南市产品质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 8 条 · 并列义务](条文补录401.lean#L28) · [第 9 条 · 开展活动](条文补录1701.lean#L12) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 支持事项](条文补录1501.lean#L12) · [第 13 条 · 并列四项任务](条文补录1101.lean#L26) · [第 14 条 · 支持事项](条文补录1501.lean#L26) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 并列两项任务](条文补录1101.lean#L52) · [第 21 条 · 加强工作](条文补录1701.lean#L25) · [第 22 条 · 组织开展活动](条文补录1701.lean#L38) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 25 条 · 直接负责事项](条文补录801.lean#L41) · [第 26 条 · 并列三项任务](条文补录1101.lean#L65) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 施行日](条文补录001.lean#L71) |
| [淮南市人民代表大会及其常务委员会立法条例](原文/淮南市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 9 条 · 组织实施主体](条文补录2201.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 17 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 过半数](条文补录101.lean#L13) · [第 20 条 · 期限余量](数值规则.lean#L26) · [第 21 条 · 日数余量](条文补录001.lean#L84) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 依规办理核对](条文补录3801.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 32 条 · 公示公开要求](条文补录2401.lean#L11) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 35 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 38 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 39 条 · 决定审批主体](条文补录2201.lean#L25) · [第 40 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 41 条 · 过半数](条文补录101.lean#L41) · [第 42 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 43 条 · 登记备案要求](条文补录2401.lean#L24) · [第 44 条 · 明示预算列入核对](条文补录12101.lean#L11) · [第 45 条 · 施行日](条文补录14202.lean#L14) |
| [淮南市优化行政审批条例](原文/淮南市优化行政审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 4 条 · 任一情形](条文补录001.lean#L98) · [第 5 条 · 主体许可行为](条文补录901.lean#L51) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 义务与禁止](条文补录601.lean#L53) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 12 条 · 条件禁止](条文补录401.lean#L67) · [第 13 条 · 义务](行为规范001.lean#L84) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L66) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 20 条 · 并列三项任务](条文补录1101.lean#L78) · [第 21 条 · 任一情形](条文补录001.lean#L116) · [第 22 条 · 施行日](条文补录001.lean#L135) |
| [淮南市住宅小区物业管理条例](原文/淮南市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L66) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 并列三项任务](条文补录1101.lean#L91) · [第 5 条 · 分项义务](条文补录301.lean#L83) · [第 6 条 · 分项义务](条文补录301.lean#L110) · [第 7 条 · 职责分工事项](条文补录801.lean#L56) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 公示公开要求](条文补录2401.lean#L37) · [第 11 条 · 办理管理主体](条文补录2201.lean#L51) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 日数余量](条文补录001.lean#L148) · [第 14 条 · 分项义务](条文补录301.lean#L137) · [第 15 条 · 禁止行为](条文补录001.lean#L167) · [第 16 条 · 任一情形](条文补录001.lean#L190) · [第 17 条 · 数量下限](条文补录101.lean#L54) · [第 18 条 · 数量上限](条文补录101.lean#L76) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L91) · [第 22 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 义务](行为规范001.lean#L95) · [第 26 条 · 义务](行为规范001.lean#L99) · [第 27 条 · 期限余量](数值规则.lean#L39) · [第 29 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 31 条 · 义务](行为规范001.lean#L103) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 34 条 · 指定主体作出决定的核对](条文补录13901.lean#L27) · [第 36 条 · 并列两项任务](条文补录1101.lean#L104) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 会同办理](条文补录1201.lean#L65) · [第 39 条 · 主体许可行为](条文补录901.lean#L64) · [第 40 条 · 条件权利行使](条文补录901.lean#L77) · [第 41 条 · 配合职责核对](条文补录2801.lean#L13) · [第 42 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 43 条 · 罚款区间](条文补录001.lean#L209) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 法律法规转致](条文补录1001.lean#L78) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 47 条 · 义务](行为规范001.lean#L107) · [第 48 条 · 施行日](条文补录001.lean#L222) |
| [淮南市停车场建设管理条例](原文/淮南市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录14807.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L28) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 限定方式与履行义务](条文补录13801.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 18 条 · 义务](行为规范001.lean#L121) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 20 条 · 任一情形](条文补录001.lean#L265) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L143) · [第 25 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 26 条 · 分项义务](条文补录301.lean#L181) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 29 条 · 组织活动](条文补录1701.lean#L64) · [第 30 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 31 条 · 罚款区间](数值规则.lean#L75) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 33 条 · 法律法规转致](条文补录1001.lean#L130) · [第 34 条 · 施行日](条文补录14401.lean#L14) |
| [淮南市公共资源交易管理条例](原文/淮南市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 任一情形](条文补录001.lean#L282) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 15 条 · 法律法规转致](条文补录1001.lean#L143) · [第 16 条 · 任一情形](条文补录001.lean#L300) · [第 17 条 · 任一情形](条文补录001.lean#L317) · [第 18 条 · 条件许可行为](条文补录901.lean#L103) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 期限余量](数值规则.lean#L88) · [第 22 条 · 禁止行为](条文补录001.lean#L333) · [第 23 条 · 禁止行为](条文补录001.lean#L352) · [第 24 条 · 禁止行为](条文补录001.lean#L370) · [第 25 条 · 禁止行为](条文补录001.lean#L389) · [第 26 条 · 工作日数余量](条文补录001.lean#L409) · [第 27 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L132) · [第 30 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L424) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 35 条 · 施行日](条文补录14202.lean#L31) |
| [淮南市公园管理条例](原文/淮南市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 9 条 · 规划方案核对](条文补录1401.lean#L78) · [第 10 条 · 协调关系核对](条文补录2701.lean#L64) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 义务](行为规范001.lean#L139) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 15 条 · 禁止](行为规范001.lean#L143) · [第 16 条 · 及时办理](条文补录1201.lean#L91) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 18 条 · 标准规范核对](条文补录1401.lean#L91) · [第 19 条 · 分项义务](条文补录301.lean#L219) · [第 20 条 · 义务](行为规范001.lean#L147) · [第 21 条 · 分项义务](条文补录301.lean#L240) · [第 23 条 · 禁止行为](条文补录001.lean#L438) · [第 24 条 · 并列三项任务](条文补录1101.lean#L156) · [第 25 条 · 义务](行为规范001.lean#L151) · [第 26 条 · 义务](行为规范001.lean#L155) · [第 27 条 · 义务](行为规范001.lean#L159) · [第 28 条 · 义务](行为规范001.lean#L163) · [第 29 条 · 罚款区间](条文补录001.lean#L463) · [第 30 条 · 罚款区间](数值规则.lean#L102) · [第 31 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 33 条 · 施行日](条文补录14202.lean#L45) |
| [淮南市反餐饮浪费条例](原文/淮南市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L283) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 义务](行为规范001.lean#L185) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 义务](行为规范001.lean#L189) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 8 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 11 条 · 条件义务](条文补录401.lean#L158) · [第 12 条 · 义务](行为规范001.lean#L193) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 16 条 · 分句条件义务](条文补录601.lean#L144) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 18 条 · 责令事项核对](条文补录2601.lean#L40) · [第 19 条 · 罚款区间](条文补录001.lean#L576) · [第 20 条 · 责令事项核对](条文补录2601.lean#L54) · [第 21 条 · 罚款区间](数值规则.lean#L128) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 24 条 · 施行日](条文补录001.lean#L590) |
| [淮南市地名管理条例](原文/淮南市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L299) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L315) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L603) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 11 条 · 期限余量](数值规则.lean#L141) · [第 12 条 · 日数余量](条文补录001.lean#L622) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 列举情形之一](条文补录301.lean#L338) · [第 15 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 18 条 · 规定要求核对](条文补录1401.lean#L104) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 24 条 · 条件义务](条文补录401.lean#L184) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 28 条 · 任一情形](条文补录001.lean#L635) · [第 29 条 · 义务](行为规范001.lean#L200) · [第 30 条 · 义务](行为规范001.lean#L204) · [第 31 条 · 义务](行为规范001.lean#L208) · [第 32 条 · 义务](行为规范001.lean#L212) · [第 33 条 · 罚款区间](条文补录001.lean#L652) · [第 34 条 · 罚款区间](条文补录001.lean#L665) · [第 35 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 38 条 · 施行日](条文补录001.lean#L678) |
| [淮南市城乡规划条例](原文/淮南市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L359) · [第 3 条 · 职责分工事项](条文补录801.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 6 条 · 层级职责核对](条文补录4701.lean#L28) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 决定审批主体](条文补录2201.lean#L77) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L219) · [第 11 条 · 法律法规转致](条文补录1001.lean#L208) · [第 12 条 · 义务](行为规范001.lean#L223) · [第 13 条 · 义务](行为规范001.lean#L227) · [第 14 条 · 日数余量](条文补录001.lean#L691) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 16 条 · 制定文件](条文补录1601.lean#L77) · [第 17 条 · 规划方案核对](条文补录1401.lean#L130) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 20 条 · 期限余量](数值规则.lean#L155) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 23 条 · 义务](行为规范001.lean#L231) · [第 24 条 · 条件义务](条文补录401.lean#L210) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 日数余量](条文补录001.lean#L706) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 28 条 · 数量下限](条文补录101.lean#L89) · [第 29 条 · 条件义务](条文补录401.lean#L223) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 32 条 · 数量上限](条文补录101.lean#L102) · [第 33 条 · 日数余量](条文补录001.lean#L722) · [第 34 条 · 日数余量](条文补录001.lean#L737) · [第 35 条 · 义务](行为规范001.lean#L235) · [第 36 条 · 直接负责事项](条文补录801.lean#L146) · [第 37 条 · 义务](行为规范001.lean#L239) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 39 条 · 主体权利行使](条文补录901.lean#L116) · [第 40 条 · 义务](行为规范001.lean#L243) · [第 41 条 · 义务](行为规范001.lean#L247) · [第 42 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 43 条 · 倍数罚款](条文补录101.lean#L118) · [第 44 条 · 责令事项核对](条文补录2601.lean#L68) · [第 45 条 · 任一情形](条文补录001.lean#L752) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 47 条 · 责令改正主体](条文补录2201.lean#L90) |
| [淮南市城市供水用水管理条例](原文/淮南市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L376) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 6 条 · 日数余量](条文补录001.lean#L770) · [第 7 条 · 条件禁令分支核对](条文补录3701.lean#L68) · [第 8 条 · 标准规范核对](条文补录1401.lean#L143) · [第 9 条 · 期限余量](数值规则.lean#L170) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 12 条 · 并列义务](条文补录401.lean#L236) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 提前量](条文补录101.lean#L132) · [第 15 条 · 及时办理](条文补录1201.lean#L117) · [第 16 条 · 条件许可行为](条文补录901.lean#L129) · [第 17 条 · 日数余量](条文补录001.lean#L785) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 19 条 · 义务](行为规范001.lean#L254) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 条件许可行为](条文补录901.lean#L142) · [第 22 条 · 禁止行为](条文补录001.lean#L800) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 义务](行为规范001.lean#L258) · [第 25 条 · 禁止行为](条文补录001.lean#L819) · [第 26 条 · 阶段义务](条文补录501.lean#L67) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 29 条 · 罚款区间](条文补录001.lean#L836) · [第 30 条 · 罚款区间](条文补录001.lean#L849) · [第 31 条 · 罚款区间](条文补录001.lean#L862) · [第 32 条 · 罚款区间](条文补录001.lean#L875) · [第 33 条 · 罚款区间](条文补录001.lean#L888) · [第 34 条 · 罚款区间](条文补录001.lean#L901) · [第 35 条 · 限期指令核对](条文补录2601.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L918) · [第 37 条 · 责令事项核对](条文补录2601.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 39 条 · 施行日](条文补录14202.lean#L73) |
| [淮南市城市保障性住房条例](原文/淮南市城市保障性住房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L265) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 明确事项核对](条文补录3001.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L269) · [第 11 条 · 及时办理](条文补录1201.lean#L130) · [第 12 条 · 比例下限](条文补录101.lean#L145) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 15 条 · 并列原则核对](条文补录1401.lean#L169) · [第 16 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 17 条 · 会同办理](条文补录1201.lean#L143) · [第 19 条 · 全部条件](条文补录001.lean#L931) · [第 20 条 · 全部条件](条文补录001.lean#L948) · [第 21 条 · 提前量](条文补录101.lean#L168) · [第 23 条 · 数量下限](条文补录101.lean#L180) · [第 24 条 · 义务](行为规范001.lean#L273) · [第 25 条 · 任一情形](条文补录001.lean#L965) · [第 26 条 · 阶段义务](条文补录501.lean#L80) · [第 27 条 · 日数余量](条文补录001.lean#L981) · [第 28 条 · 分项义务](条文补录301.lean#L394) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 30 条 · 义务](行为规范001.lean#L277) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 33 条 · 期限余量](数值规则.lean#L184) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 37 条 · 罚款区间](条文补录001.lean#L994) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 39 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 41 条 · 施行日](条文补录14202.lean#L87) |
| [淮南市城市市容和环境卫生管理条例](原文/淮南市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L284) · [第 6 条 · 职责分工事项](条文补录801.lean#L176) · [第 7 条 · 工作日数余量](条文补录001.lean#L1007) · [第 9 条 · 条件许可行为](条文补录901.lean#L155) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 11 条 · 制定编制主体](条文补录2201.lean#L103) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 13 条 · 罚款区间](条文补录001.lean#L1021) · [第 14 条 · 义务](行为规范001.lean#L288) · [第 15 条 · 义务](行为规范001.lean#L292) · [第 16 条 · 罚款区间](条文补录001.lean#L1049) · [第 17 条 · 阶段义务](条文补录501.lean#L93) · [第 18 条 · 条件义务](条文补录401.lean#L249) · [第 19 条 · 罚款区间](条文补录001.lean#L1063) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 21 条 · 罚款区间](条文补录001.lean#L1079) · [第 22 条 · 罚款区间](条文补录001.lean#L1095) · [第 23 条 · 罚款区间](数值规则.lean#L198) · [第 24 条 · 罚款区间](条文补录001.lean#L1111) · [第 25 条 · 罚款区间](条文补录001.lean#L1126) · [第 26 条 · 罚款区间](条文补录001.lean#L1140) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 28 条 · 两项禁止](条文补录601.lean#L209) · [第 29 条 · 罚款区间](条文补录001.lean#L1156) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 32 条 · 罚款区间](条文补录001.lean#L1172) · [第 33 条 · 罚款区间](条文补录001.lean#L1187) · [第 34 条 · 并列行为核对](条文补录2301.lean#L54) · [第 35 条 · 罚款区间](条文补录001.lean#L1201) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 37 条 · 罚款区间](条文补录001.lean#L1216) · [第 38 条 · 罚款区间](条文补录001.lean#L1235) · [第 39 条 · 罚款区间](条文补录001.lean#L1250) · [第 40 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L1266) · [第 42 条 · 罚款区间](条文补录001.lean#L1281) · [第 43 条 · 罚款上限](条文补录101.lean#L196) · [第 44 条 · 并列行为核对](条文补录2301.lean#L68) · [第 45 条 · 周期办理](条文补录1201.lean#L156) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 47 条 · 分句条件禁止](条文补录601.lean#L222) · [第 48 条 · 罚款区间](条文补录001.lean#L1296) · [第 49 条 · 施行日](条文补录14202.lean#L101) |
| [淮南市城市建设档案管理条例](原文/淮南市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 义务](行为规范001.lean#L299) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L303) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 8 条 · 义务](行为规范001.lean#L307) · [第 9 条 · 工作日数余量](条文补录001.lean#L1311) · [第 10 条 · 日数余量](条文补录001.lean#L1327) · [第 11 条 · 日数余量](条文补录001.lean#L1340) · [第 12 条 · 日数余量](条文补录001.lean#L1353) · [第 13 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L1366) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L110) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 并列义务](条文补录401.lean#L262) · [第 18 条 · 主体许可行为](条文补录901.lean#L168) · [第 19 条 · 分项义务](条文补录301.lean#L416) · [第 20 条 · 分项义务](条文补录301.lean#L433) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L311) · [第 23 条 · 义务](行为规范001.lean#L315) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 26 条 · 义务](行为规范001.lean#L319) · [第 27 条 · 免费办理](条文补录1201.lean#L169) · [第 28 条 · 禁止行为](条文补录001.lean#L1379) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L1396) · [第 33 条 · 罚款区间](条文补录001.lean#L1409) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 35 条 · 期限余量](数值规则.lean#L212) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 37 条 · 施行日](条文补录001.lean#L1422) |
| [淮南市城市管理行政执法条例](原文/淮南市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L510) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 并列义务](条文补录401.lean#L288) · [第 6 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 7 条 · 分句条件义务](条文补录601.lean#L274) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 义务](行为规范001.lean#L361) · [第 10 条 · 及时办理](条文补录1201.lean#L182) · [第 11 条 · 工作日数余量](条文补录001.lean#L1466) · [第 12 条 · 义务](行为规范001.lean#L365) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 14 条 · 义务](行为规范001.lean#L369) · [第 15 条 · 数量下限](条文补录101.lean#L209) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 17 条 · 工作日数余量](条文补录001.lean#L1484) · [第 18 条 · 分句条件义务](条文补录601.lean#L287) · [第 19 条 · 义务](行为规范001.lean#L373) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 期限余量](数值规则.lean#L239) · [第 22 条 · 分项义务](条文补录301.lean#L527) · [第 23 条 · 分句条件义务](条文补录601.lean#L300) · [第 24 条 · 分句条件义务](条文补录601.lean#L313) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L377) · [第 32 条 · 义务](行为规范001.lean#L381) · [第 33 条 · 义务](行为规范001.lean#L385) · [第 34 条 · 义务](行为规范001.lean#L389) · [第 35 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 36 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 38 条 · 施行日](条文补录14202.lean#L129) |
| [淮南市城市绿化条例](原文/淮南市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L396) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 规划方案核对](条文补录1401.lean#L195) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L400) · [第 15 条 · 分句条件义务](条文补录601.lean#L339) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 17 条 · 分句条件义务](条文补录601.lean#L352) · [第 18 条 · 工作日数余量](条文补录001.lean#L1503) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 20 条 · 并列行为核对](条文补录2301.lean#L96) · [第 21 条 · 数量上限](条文补录101.lean#L222) · [第 22 条 · 前件合读与禁止行为](条文补录15301.lean#L191) · [第 23 条 · 分句条件义务](条文补录601.lean#L365) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L378) · [第 25 条 · 禁止行为](条文补录001.lean#L1517) · [第 26 条 · 限期指令核对](条文补录2601.lean#L110) · [第 27 条 · 限期指令核对](条文补录2601.lean#L124) · [第 28 条 · 罚款区间](条文补录001.lean#L1539) · [第 29 条 · 罚款区间](条文补录001.lean#L1552) · [第 30 条 · 罚款区间](数值规则.lean#L253) · [第 31 条 · 倍数罚款](条文补录101.lean#L235) · [第 32 条 · 罚款区间](条文补录001.lean#L1565) · [第 33 条 · 罚款区间](条文补录001.lean#L1578) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 36 条 · 施行日](条文补录001.lean#L1592) |
| [淮南市城市集中供热管理条例](原文/淮南市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 鼓励事项](条文补录1501.lean#L82) · [第 6 条 · 义务](行为规范001.lean#L407) · [第 7 条 · 义务](行为规范001.lean#L411) · [第 8 条 · 分句条件义务](条文补录601.lean#L391) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 11 条 · 条件义务](条文补录401.lean#L314) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 13 条 · 标准规范核对](条文补录1401.lean#L208) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 15 条 · 条件禁止](条文补录401.lean#L327) · [第 16 条 · 义务](行为规范001.lean#L415) · [第 17 条 · 义务](行为规范001.lean#L419) · [第 18 条 · 义务](行为规范001.lean#L423) · [第 19 条 · 工作日数余量](条文补录001.lean#L1605) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 24 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L427) · [第 26 条 · 立即办理](条文补录1201.lean#L195) · [第 27 条 · 及时办理](条文补录1201.lean#L208) · [第 28 条 · 禁止行为](条文补录001.lean#L1620) · [第 29 条 · 必经手续要求](条文补录3501.lean#L13) · [第 30 条 · 倍数罚款](条文补录101.lean#L249) · [第 31 条 · 罚款区间](条文补录001.lean#L1638) · [第 32 条 · 罚款区间](条文补录001.lean#L1651) · [第 33 条 · 罚款区间](数值规则.lean#L266) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 36 条 · 施行日](条文补录14202.lean#L143) |
| [淮南市学前教育管理条例](原文/淮南市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L547) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 8 条 · 全部条件](条文补录001.lean#L1664) · [第 9 条 · 分项义务](条文补录301.lean#L563) · [第 10 条 · 期限余量](数值规则.lean#L279) · [第 11 条 · 条件义务](条文补录401.lean#L340) · [第 12 条 · 义务](行为规范001.lean#L434) · [第 13 条 · 义务](行为规范001.lean#L438) · [第 15 条 · 义务](行为规范001.lean#L442) · [第 16 条 · 义务](行为规范001.lean#L446) · [第 17 条 · 义务](行为规范001.lean#L450) · [第 18 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 20 条 · 条件许可行为](条文补录901.lean#L181) · [第 21 条 · 办理程度核对](条文补录2501.lean#L104) · [第 22 条 · 禁止](行为规范001.lean#L454) · [第 23 条 · 义务](行为规范001.lean#L458) · [第 24 条 · 制定文件](条文补录1601.lean#L181) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 27 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 义务](行为规范001.lean#L462) · [第 31 条 · 并列义务](条文补录401.lean#L353) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 33 条 · 直接负责事项](条文补录801.lean#L251) · [第 34 条 · 组织职责核对](条文补录2801.lean#L52) · [第 35 条 · 责令停止事项核对](条文补录8901.lean#L56) · [第 37 条 · 任一情形](条文补录001.lean#L1681) · [第 38 条 · 责令事项核对](条文补录2601.lean#L138) · [第 39 条 · 履职行为行政处分核对](条文补录3401.lean#L96) · [第 40 条 · 未满周岁](条文补录101.lean#L263) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 42 条 · 施行日](条文补录001.lean#L1698) |
| [淮南市寿州古城保护条例](原文/淮南市寿州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范001.lean#L469) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 义务](行为规范001.lean#L473) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L477) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 13 条 · 禁止事项正反记录核对](条文补录9701.lean#L152) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 15 条 · 周期办理](条文补录1201.lean#L221) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 18 条 · 并列行为核对](条文补录2301.lean#L110) · [第 20 条 · 禁止行为](条文补录001.lean#L1711) · [第 21 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 22 条 · 义务](行为规范001.lean#L481) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 义务](行为规范001.lean#L485) · [第 25 条 · 罚款区间](条文补录001.lean#L1730) · [第 26 条 · 罚款区间](数值规则.lean#L293) · [第 27 条 · 罚款区间](条文补录001.lean#L1743) · [第 28 条 · 责令事项核对](条文补录2601.lean#L152) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 31 条 · 施行日](条文补录14202.lean#L157) |
| [淮南市市政设施管理条例](原文/淮南市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 5 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 6 条 · 可选办理方式](条文补录3101.lean#L82) · [第 7 条 · 义务和权利分句分别核对](条文补录10301.lean#L60) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 9 条 · 义务](行为规范001.lean#L492) · [第 10 条 · 日数余量](条文补录001.lean#L1760) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 13 条 · 条件义务](条文补录401.lean#L366) · [第 14 条 · 分句条件义务](条文补录601.lean#L404) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 17 条 · 日数余量](条文补录001.lean#L1774) · [第 18 条 · 办理管理主体](条文补录2201.lean#L116) · [第 19 条 · 办理管理主体](条文补录2201.lean#L129) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 21 条 · 及时办理](条文补录1201.lean#L234) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 23 条 · 及时办理](条文补录1201.lean#L247) · [第 24 条 · 禁止](行为规范001.lean#L496) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 26 条 · 日数余量](条文补录001.lean#L1790) · [第 27 条 · 阶段禁止](条文补录501.lean#L132) · [第 28 条 · 并列行为核对](条文补录2301.lean#L124) · [第 29 条 · 分项义务](条文补录301.lean#L584) · [第 30 条 · 阶段义务](条文补录501.lean#L145) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 32 条 · 分句条件义务](条文补录601.lean#L430) · [第 33 条 · 禁止行为](条文补录001.lean#L1803) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 35 条 · 规划方案核对](条文补录1401.lean#L234) · [第 36 条 · 直接负责事项](条文补录801.lean#L266) · [第 37 条 · 普遍禁止](条文补录701.lean#L66) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 42 条 · 禁止行为](条文补录001.lean#L1826) · [第 43 条 · 并列原则核对](条文补录1401.lean#L247) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 45 条 · 必经手续要求](条文补录3501.lean#L41) · [第 46 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 47 条 · 罚款区间](条文补录001.lean#L1845) · [第 48 条 · 罚款区间](数值规则.lean#L306) · [第 49 条 · 罚款区间](条文补录001.lean#L1861) · [第 50 条 · 罚款区间](条文补录001.lean#L1876) · [第 51 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 53 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 55 条 · 施行日](条文补录14202.lean#L171) |
| [淮南市扬尘污染防治条例](原文/淮南市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L606) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 并列两项任务](条文补录1101.lean#L182) · [第 7 条 · 义务](行为规范001.lean#L503) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L511) · [第 11 条 · 清单义务适用](条文补录2001.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L515) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 15 条 · 清单义务适用](条文补录2001.lean#L209) · [第 16 条 · 清单义务适用](条文补录2001.lean#L223) · [第 18 条 · 清单义务适用](条文补录2001.lean#L237) · [第 19 条 · 清单义务适用](条文补录2001.lean#L251) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 21 条 · 并列行为核对](条文补录2301.lean#L138) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 23 条 · 清单义务适用](条文补录2001.lean#L265) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 25 条 · 责令事项核对](条文补录2601.lean#L166) · [第 26 条 · 罚款区间](数值规则.lean#L319) · [第 27 条 · 罚款区间](条文补录001.lean#L1889) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 31 条 · 法律法规转致](条文补录1001.lean#L286) · [第 32 条 · 施行日](条文补录14202.lean#L185) |
| [淮南市拥军优属条例](原文/淮南市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362) | 41 | [第 2 条 · 依规办理核对](条文补录3801.lean#L54) · [第 3 条 · 直接负责事项](条文补录801.lean#L296) · [第 4 条 · 义务](行为规范001.lean#L522) · [第 6 条 · 阶段义务](条文补录501.lean#L158) · [第 7 条 · 义务](行为规范001.lean#L526) · [第 8 条 · 义务](行为规范001.lean#L530) · [第 10 条 · 分句条件义务](条文补录601.lean#L469) · [第 12 条 · 办理管理主体](条文补录2201.lean#L142) · [第 16 条 · 并列义务](条文补录401.lean#L379) · [第 18 条 · 分句条件义务](条文补录601.lean#L482) · [第 19 条 · 义务](行为规范001.lean#L534) · [第 20 条 · 条件义务](条文补录401.lean#L392) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 22 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 义务](行为规范001.lean#L538) · [第 30 条 · 并列三项任务](条文补录1101.lean#L195) · [第 32 条 · 择一事由和适用性核对](条文补录7901.lean#L61) · [第 33 条 · 按时办理](条文补录1201.lean#L260) · [第 35 条 · 年满周岁](条文补录101.lean#L276) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 37 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 41 条 · 施行日](条文补录001.lean#L1902) |
| [淮南市文明行为促进条例](原文/淮南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L624) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 分项义务](条文补录301.lean#L640) · [第 6 条 · 义务](行为规范001.lean#L545) · [第 7 条 · 义务](行为规范001.lean#L549) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L495) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 可选办理方式](条文补录3101.lean#L96) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 19 条 · 并列义务](条文补录401.lean#L405) · [第 20 条 · 义务](行为规范001.lean#L553) · [第 21 条 · 义务](行为规范001.lean#L557) · [第 22 条 · 义务](行为规范001.lean#L561) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 适用语境与行使权利](条文补录13801.lean#L79) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 28 条 · 条件权利行使](条文补录901.lean#L194) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 30 条 · 会同办理](条文补录1201.lean#L273) · [第 31 条 · 并列两项任务](条文补录1101.lean#L208) · [第 32 条 · 条件许可行为](条文补录901.lean#L207) · [第 33 条 · 任一情形](条文补录001.lean#L1915) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 36 条 · 法律法规转致](条文补录1001.lean#L312) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 38 条 · 施行日](条文补录14202.lean#L199) |
| [淮南市机动车和非道路移动机械排放污染防治条例](原文/淮南市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L660) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 并列两项任务](条文补录1101.lean#L221) · [第 8 条 · 及时办理](条文补录1201.lean#L286) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 14 条 · 条件禁止](条文补录401.lean#L418) · [第 15 条 · 普遍禁止](条文补录701.lean#L105) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L78) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 18 条 · 层级履行核对](条文补录14803.lean#L13) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 20 条 · 义务](行为规范001.lean#L568) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 22 条 · 责令事项核对](条文补录2601.lean#L180) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 25 条 · 罚款区间](数值规则.lean#L332) · [第 26 条 · 责令事项核对](条文补录2601.lean#L194) · [第 27 条 · 责令事项核对](条文补录2601.lean#L208) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 29 条 · 法律法规转致](条文补录1001.lean#L351) · [第 30 条 · 施行日](条文补录14401.lean#L28) |
| [淮南市水资源管理条例](原文/淮南市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L678) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 6 条 · 阶段义务](条文补录501.lean#L171) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 9 条 · 制定编制主体](条文补录2201.lean#L155) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [第 12 条 · 工作日数余量](条文补录001.lean#L1940) · [第 13 条 · 并列两项任务](条文补录1101.lean#L234) · [第 14 条 · 义务](行为规范001.lean#L575) · [第 15 条 · 义务](行为规范001.lean#L579) · [第 16 条 · 加强工作](条文补录1701.lean#L129) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 条件下的两项禁止](条文补录601.lean#L534) · [第 19 条 · 及时办理](条文补录1201.lean#L299) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 22 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 23 条 · 阶段禁止](条文补录501.lean#L184) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 26 条 · 罚款区间](数值规则.lean#L348) · [第 27 条 · 倍数罚款](条文补录101.lean#L288) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 29 条 · 施行日](条文补录001.lean#L1955) |
| [淮南市法治宣传教育条例](原文/淮南市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L586) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 9 条 · 并列行为核对](条文补录2301.lean#L152) · [第 10 条 · 义务](行为规范001.lean#L590) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L594) · [第 13 条 · 加强工作](条文补录1701.lean#L142) · [第 14 条 · 公示公开要求](条文补录2401.lean#L50) · [第 15 条 · 义务](行为规范001.lean#L598) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 18 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 19 条 · 组织职责核对](条文补录2801.lean#L78) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L602) · [第 23 条 · 义务](行为规范001.lean#L606) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 25 条 · 义务](行为规范001.lean#L610) · [第 26 条 · 义务](行为规范001.lean#L614) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 30 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 32 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 33 条 · 处分对象及实施权限核对](条文补录8701.lean#L27) · [第 34 条 · 施行日](条文补录001.lean#L1968) |
| [淮南市消防安全管理规定](原文/淮南市消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L695) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 条件禁止](条文补录401.lean#L431) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 17 条 · 规定要求核对](条文补录1401.lean#L273) · [第 18 条 · 工作措施与目标分列核对](条文补录14805.lean#L12) · [第 19 条 · 数量下限](条文补录101.lean#L302) · [第 20 条 · 周期办理](条文补录1201.lean#L312) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 办理管理主体](条文补录2201.lean#L168) · [第 23 条 · 制定编制主体](条文补录2201.lean#L181) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 25 条 · 法律法规转致](条文补录1001.lean#L390) · [第 27 条 · 施行日](条文补录14401.lean#L42) |
| [淮南市淮南牛肉汤产业发展条例](原文/淮南市淮南牛肉汤产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L711) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L621) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L625) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 分项义务](条文补录301.lean#L728) · [第 16 条 · 推动职责核对](条文补录2801.lean#L104) · [第 17 条 · 鼓励事项](条文补录1501.lean#L124) · [第 18 条 · 并列三项任务](条文补录1101.lean#L247) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 21 条 · 鼓励事项](条文补录1501.lean#L138) · [第 23 条 · 办理程度核对](条文补录2501.lean#L156) · [第 24 条 · 并列三项任务](条文补录1101.lean#L260) · [第 25 条 · 并列两项任务](条文补录1101.lean#L273) · [第 26 条 · 义务](行为规范001.lean#L629) · [第 27 条 · 两项禁止](条文补录601.lean#L560) · [第 28 条 · 义务](行为规范001.lean#L633) · [第 29 条 · 推动职责核对](条文补录2801.lean#L117) · [第 30 条 · 义务](行为规范001.lean#L637) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 34 条 · 直接负责事项](条文补录801.lean#L356) · [第 35 条 · 义务](行为规范001.lean#L641) · [第 36 条 · 鼓励事项](条文补录1501.lean#L152) · [第 37 条 · 推动职责核对](条文补录2801.lean#L130) · [第 38 条 · 支持职责核对](条文补录2801.lean#L143) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 40 条 · 并列义务](条文补录401.lean#L444) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 42 条 · 法律法规转致](条文补录1001.lean#L416) · [43](施行日期.lean#L1) |
| [淮南市燃放烟花爆竹管理规定](原文/淮南市燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc) | 19 | [第 3 条 · 义务](行为规范001.lean#L648) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 12 条 · 阶段义务](条文补录501.lean#L210) · [第 14 条 · 罚款区间](数值规则.lean#L361) · [第 15 条 · 罚款区间](条文补录001.lean#L1981) · [第 18 条 · 法律法规转致](条文补录1001.lean#L429) |
| [淮南市爱国卫生条例](原文/淮南市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L751) · [第 4 条 · 义务](行为规范001.lean#L655) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 6 条 · 分项义务](条文补录301.lean#L768) · [第 7 条 · 加强工作](条文补录1701.lean#L168) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 10 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L659) · [第 12 条 · 义务](行为规范001.lean#L663) · [第 13 条 · 义务](行为规范001.lean#L667) · [第 15 条 · 标准规范核对](条文补录1401.lean#L299) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L671) · [第 18 条 · 义务](行为规范001.lean#L675) · [第 19 条 · 义务](行为规范001.lean#L679) · [第 20 条 · 义务](行为规范001.lean#L683) · [第 21 条 · 义务](行为规范001.lean#L687) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 23 条 · 义务](行为规范001.lean#L691) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 28 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 29 条 · 法律法规转致](条文补录1001.lean#L442) · [第 30 条 · 施行日](条文补录001.lean#L1995) |
| [淮南市科技创新促进条例](原文/淮南市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 4 条 · 编制文件](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L401) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 7 条 · 义务](行为规范001.lean#L27) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 比例下限](条文补录101.lean#L333) · [第 14 条 · 办理程度核对](条文补录2501.lean#L182) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 义务](行为规范001.lean#L43) · [第 22 条 · 鼓励事项](条文补录1501.lean#L194) · [第 23 条 · 支持职责核对](条文补录2801.lean#L156) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 26 条 · 并列两项任务](条文补录1101.lean#L286) · [第 27 条 · 义务](行为规范001.lean#L47) |
| [淮南市舜耕山风景区管理条例](原文/淮南市舜耕山风景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L312) · [第 5 条 · 加强工作](条文补录1701.lean#L181) · [第 6 条 · 分项义务](条文补录301.lean#L828) · [第 7 条 · 义务](行为规范001.lean#L717) · [第 8 条 · 职责分工事项](条文补录801.lean#L416) · [第 9 条 · 分项义务](条文补录301.lean#L847) · [第 11 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 12 条 · 鼓励事项](条文补录1501.lean#L222) · [第 13 条 · 分句条件义务](条文补录601.lean#L573) · [第 14 条 · 条件义务](条文补录401.lean#L457) · [第 15 条 · 条件义务](条文补录401.lean#L470) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 17 条 · 条件义务](条文补录401.lean#L483) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 20 条 · 罚款区间](条文补录001.lean#L2078) · [第 21 条 · 罚款区间](数值规则.lean#L374) · [第 22 条 · 罚款区间](条文补录001.lean#L2092) · [第 23 条 · 分句条件义务](条文补录601.lean#L586) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 26 条 · 施行日](条文补录001.lean#L2113) |
| [淮南市保护和发展花鼓灯艺术条例](原文/淮南市保护和发展花鼓灯艺术条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d730791627) | 待核 | — |
| [淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定](原文/淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1aeed20a0) | 待核 | — |
| [淮南市财政监督条例](原文/淮南市财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e82fda2768) | 待核 | — |
| [淮南市采煤塌陷地治理条例](原文/淮南市采煤塌陷地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed01c6fb92cfa) | 待核 | — |
| [淮南市防御雷电灾害条例](原文/淮南市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed03251742feb) | 待核 | — |
