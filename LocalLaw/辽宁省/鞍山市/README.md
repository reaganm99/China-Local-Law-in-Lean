# 鞍山市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **36 件**。其中 36 件合计 **1,390 条**，0 件条数待核。已开始 36 件，含 1235 条规则和 32 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鞍山市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a)

索引公布日 2025-04-11，施行日 2025-05-01。

> 第九条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和辽宁省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。

[第 9 条 · 市级地方性法规制定的事项范围及上位规范约束 · 查看 Lean 形式化](鞍山市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级地方性法规制定的事项范围及上位规范约束。在符合本市具体情况和实际需要且不与上位规范抵触的前提下，法律另有事项范围规定时从其规定。 -/
def subjectWithinLegislativeScope (localNeed noConflict usualScope : Bool)
    (statutoryScope : Option Bool) : Bool :=
  localNeed && noConflict && statutoryScope.getD usualScope

theorem statutoryScopeOverridesDefault (localNeed noConflict : Bool) :
    subjectWithinLegislativeScope localNeed noConflict true (some false) = false := by
  simp [subjectWithinLegislativeScope]

example : subjectWithinLegislativeScope true true true none = true := by decide
example : subjectWithinLegislativeScope true false false (some true) = false := by decide
```

</details>

> 第十六条　市人民政府提出的立法建议项目，应当由市司法行政部门汇总市人民政府各职能部门的意见，经市人民政府常务会议讨论通过后，报送常务委员会。

[第 16 条 · 市人民政府立法建议项目报送程序 · 查看 Lean 形式化](鞍山市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府立法建议项目报送程序。市司法行政部门汇总各职能部门意见，经市政府常务会议讨论通过后报送常委会。 -/
def readyForSubmission (opinionsCompiled approvedByExecutiveMeeting : Bool) : Bool :=
  opinionsCompiled && approvedByExecutiveMeeting

theorem compilationAloneDoesNotQualify (opinionsCompiled approvedByExecutiveMeeting : Bool)
    (h : approvedByExecutiveMeeting = false) :
    readyForSubmission opinionsCompiled approvedByExecutiveMeeting = false := by
  simp [readyForSubmission, h]

example : readyForSubmission true true = true := by decide
example : readyForSubmission false true = false := by decide
```

</details>

> 第五十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 59 条 · 未获通过的地方性法规案的重新提出 · 查看 Lean 形式化](鞍山市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的地方性法规案的重新提出。提案人认为必须制定的未通过法规案，可以依法重新提出；未获市人民代表大会通过的法规案应提请该大会审议决定。 -/
inductive PreviousVote
  | rejectedByCongress
  | rejectedByStandingCommittee
  | adopted

def congressReviewRequiredOnRenewal
    (vote : PreviousVote) (sponsorConsidersNecessary lawfulRenewal : Bool) : Bool :=
  match vote with
  | .rejectedByCongress => sponsorConsidersNecessary && lawfulRenewal
  | _ => false

theorem renewedRejectedCongressBillGoesToCongress (vote : PreviousVote)
    (hv : vote = .rejectedByCongress) (necessary lawful : Bool)
    (hn : necessary = true) (hl : lawful = true) :
    congressReviewRequiredOnRenewal vote necessary lawful = true := by
  simp [congressReviewRequiredOnRenewal, hv, hn, hl]

example : congressReviewRequiredOnRenewal .rejectedByCongress true true = true := by decide
example : congressReviewRequiredOnRenewal .rejectedByStandingCommittee true true = false :=
  by decide
```

</details>

### [鞍山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3)

索引公布日 2021-10-25，施行日 2021-11-01。

> 第六十五条　各级机关和有关部门、单位违反本条例规定，有损害营商环境行为的，由有关机关根据有关规定给予相应处理；受到责任追究的，取消当年评先评优资格。
> 各级机关和有关部门、单位工作人员违反本条例规定，受到责令限期整改、责令书面检查、公开道歉、通报批评、诫勉谈话、停职检查、调离工作岗位责任追究的，取消当年评先评优资格；受到引咎辞职、责令辞职、免职责任追究的，年度考核评为不称职，一年内不得重新担任与其原任职务相当的领导职务。

[第 65 条 · 工作人员受到责任追究后的年度考核和任职限制 · 查看 Lean 形式化](鞍山市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员受到责任追究后的年度考核和任职限制。引咎辞职、责令辞职或者免职触发年度考核不称职，并在一年内限制担任相当领导职务。 -/
def resignationOrRemoval (voluntaryResignation orderedResignation removal : Bool) : Bool :=
  voluntaryResignation || orderedResignation || removal

-- 三种措施均限于本条规定的工作人员责任追究。
def unsatisfactoryAssessment (voluntaryResignation orderedResignation removal : Bool) : Bool :=
  voluntaryResignation || orderedResignation || removal

def equivalentOfficeBar (qualifyingMeasure withinOneYear equivalentOffice : Bool) : Bool :=
  qualifyingMeasure && withinOneYear && equivalentOffice

theorem assessment_and_reappointment_restriction
    (voluntaryResignation orderedResignation removal : Bool)
    (h : resignationOrRemoval voluntaryResignation orderedResignation removal = true) :
    unsatisfactoryAssessment voluntaryResignation orderedResignation removal = true ∧
    equivalentOfficeBar (resignationOrRemoval voluntaryResignation orderedResignation removal)
      true true = true := by
  exact ⟨h, by simp [equivalentOfficeBar, h]⟩

example : unsatisfactoryAssessment false false false = false := rfl

example : equivalentOfficeBar (resignationOrRemoval false true false) true true = true := by decide
example : equivalentOfficeBar (resignationOrRemoval false true false) false true = false := by decide
example : equivalentOfficeBar (resignationOrRemoval false false true) true false = false := by decide
```

</details>

> 第六十六条　各级机关和有关部门、单位及其工作人员在优化营商环境、推进深化改革中探索试验、敢于担当，工作中出现失误错误，但符合下列条件之一的，对有关单位和个人不作负面评价，免予追究责任：
> （一）符合国家和省确定的改革方向；
> （二）未违反法律、法规禁止性、义务性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未牟取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 66 条 · 改革探索失误的免责 · 查看 Lean 形式化](鞍山市优化营商环境条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革探索失误的免责。优化营商环境和深化改革中的担当探索发生失误，符合五项情形之一即不作负面评价、免予追责。 -/
def reformTrialExemption (trialError reformDirection noBreachOfBanOrDuty lawfulProcedure
    diligent noPrivateGain recoveredLoss removedIllEffect preventedHarm : Bool) : Bool :=
  trialError && (reformDirection || noBreachOfBanOrDuty || lawfulProcedure ||
    (diligent && noPrivateGain) || recoveredLoss || removedIllEffect || preventedHarm)

theorem diligent_and_disinterested_trial_qualifies
    (direction lawfulAct procedure recovered removed prevented : Bool) :
    reformTrialExemption true direction lawfulAct procedure true true
      recovered removed prevented = true := by
  simp [reformTrialExemption]

example : reformTrialExemption true false false false false false false false true = true := by decide
example : reformTrialExemption true false false false true false false false false = false := by decide
example : reformTrialExemption false true true true true true true true true = false := by decide
```

</details>

### [鞍山市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0)

索引公布日 2023-01-04，施行日 2023-01-04。

> 第四条　本市行政区域内的下列单位（以下统称单位）应当为其在职职工缴存住房公积金：
> （一）国家机关、事业单位；
> （二）国有企业、城镇集体企业；
> （三）城镇私营企业及其他城镇企业或者经济组织；
> （四）社会团体、民办非企业单位；
> （五）外国和港、澳、台以及外省、市的企业和其他组织常驻本市的分支机构或者代表机构。

[第 4 条 · 单位为在职职工缴存住房公积金 · 查看 Lean 形式化](鞍山市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位为在职职工缴存住房公积金。在本市行政区域内的列明单位应为在职职工缴存。第五项还要求外地或境外企业、组织的分支机构或者代表机构常驻本市。 -/
inductive UnitKind where
  | publicBody
  | stateOrUrbanCollectiveEnterprise
  | urbanEnterpriseOrEconomicOrganization
  | associationOrNonEnterpriseUnit
  | outsideBranchOrRepresentativeOffice
  | other

def coveredUnit (kind : UnitKind) (permanentlyBasedInCity : Bool) : Bool :=
  match kind with
  | .outsideBranchOrRepresentativeOffice => permanentlyBasedInCity
  | .other => false
  | _ => true

def mustContribute (kind : UnitKind) (inCity currentEmployee permanentlyBasedInCity : Bool) : Bool :=
  inCity && currentEmployee && coveredUnit kind permanentlyBasedInCity

theorem outsideOfficeCoverage (currentEmployee permanentlyBasedInCity : Bool) :
    mustContribute .outsideBranchOrRepresentativeOffice true currentEmployee permanentlyBasedInCity =
      (currentEmployee && permanentlyBasedInCity) := by
  rfl

example : mustContribute .outsideBranchOrRepresentativeOffice true true true = true := by decide
example : mustContribute .outsideBranchOrRepresentativeOffice true true false = false := by decide
example : mustContribute .publicBody true false false = false := by decide
```

</details>

### [鞍山市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd)

索引公布日 2014-05-12。

> 第四十二条　未经规划条件核实或者经核实不符合规划条件的建设工程，建设单位（个人）不得组织竣工验收和投入使用，建设主管部门和其他有关部门不得办理竣工验收备案，房产管理部门不得办理房屋产权登记手续。

[第 42 条 · 建设工程的规划核实 · 查看 Lean 形式化](鞍山市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程的规划核实。未经规划条件核实，或者经核实不符合规划条件，触发本条所列限制。 -/
inductive PlanningVerification where
  | unverified | nonconforming | conforming

def barsCompletionAndRegistration : PlanningVerification → Bool
  | .unverified | .nonconforming => true
  | .conforming => false

theorem conforming_verification_avoids_bar (status : PlanningVerification)
    (h : status = .conforming) : barsCompletionAndRegistration status = false := by
  subst status
  rfl

example : barsCompletionAndRegistration .unverified = true := by rfl
example : barsCompletionAndRegistration .nonconforming = true := by rfl
example : barsCompletionAndRegistration .conforming = false := by rfl
```

</details>

### [鞍山市城市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43)

2024年5月20日公布，2024年7月1日施行。

> 第十二条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）昼夜温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。
> 非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。

[第 12 条 · 第一款（住宅用户卧室、起居室的最低温度） · 查看 Lean 形式化](鞍山市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只考察住宅的卧室和起居室。室温以十分之一摄氏度为单位。
单次读数达到最低温度并不能证明昼夜达标。 -/
def belowMinimum (heatingSeason forceMajeure userCause : Bool) (temperature : Int) : Prop :=
  heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ ¬ (180 ≤ temperature)

theorem below_minimum_iff (heatingSeason forceMajeure userCause : Bool) (temperature : Int) :
    belowMinimum heatingSeason forceMajeure userCause temperature ↔
      heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ temperature < 180 := by
  simp [belowMinimum]

example : belowMinimum true false false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false false 180 := by simp [belowMinimum]
example : ¬ belowMinimum true true false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false true 179 := by simp [belowMinimum]
example : ¬ belowMinimum false false false 179 := by simp [belowMinimum]
```

</details>

### [鞍山市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285)

索引公布日 2023-01-04，施行日 2023-01-04。

> 第十三条　任何单位和个人因建设等需要在沿街设置临时建筑物或其它设施的，必须按规定的造型和指定的地点设置，由市容和环境卫生行政主管部门、公安交通管理部门核发临时占道许可证，交纳占道费后，方可施工。
> 经批准设置的临时建筑物，须按市容和环境卫生行政主管部门规定的标准和要求进行景点式美化，保持其整洁完好。不准超占面积或在外设置柜台、堆放物品。

[第 13 条 · 沿街临时设施施工前置条件 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿街临时设施施工前置条件。按规定造型、在指定地点设置，取得临时占道许可证并缴纳占道费后方可施工。 -/
def canStartTemporaryWork (requiredDesign designatedLocation permitIssued occupationFeePaid : Bool) :
    Bool :=
  requiredDesign && designatedLocation && permitIssued && occupationFeePaid

theorem unpaid_occupation_fee_blocks_work (design location permit : Bool) :
    canStartTemporaryWork design location permit false = false := by
  simp [canStartTemporaryWork]

example : canStartTemporaryWork true true true true = true := by decide
example : canStartTemporaryWork true true false true = false := by decide
```

</details>

> 第二十七条　清掏下水道、工程井、窨井的单位，应将污物立即运走；安装电柱、标志杆、广告牌等产生的残土，安装单位或个人应及时清除；栽植、整修树木花草遗留的渣土、枝叶等，栽植、整修单位应当天清除。

[第 27 条 · 三类作业的清除时限 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类作业的清除时限。清掏井道的污物应立即运走，安装作业残土应及时清除，栽植整修遗留物应当天清除。 -/
inductive MunicipalWork where
  | wellCleaning | fixtureInstallation | gardening

def removalOnTime (work : MunicipalWork) (immediate timely sameDay : Bool) : Bool :=
  match work with
  | .wellCleaning => immediate
  | .fixtureInstallation => timely
  | .gardening => sameDay

theorem well_waste_requires_immediate_removal (timely sameDay : Bool) :
    removalOnTime .wellCleaning false timely sameDay = false := rfl

example : removalOnTime .gardening false false true = true := by decide
example : removalOnTime .wellCleaning false true true = false := by decide
```

</details>

### [鞍山市城市房产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a)

国家库快照版本 4028abcc61277793016127fa61f03b2a。

> 第十六条　承租公有住宅房屋，承租人在租赁期限内外迁或死亡，其共同居住两年以上的家庭成员有本市常住户口，在不超过本人住房限额标准的情况下，根据相应的政策，可以申请办理更名手续。

[第 16 条 · 公有住宅承租人更名申请 · 查看 Lean 形式化](鞍山市城市房产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公有住宅承租人更名申请。承租期内原承租人外迁或死亡时，共同居住满两年、有本市常住户口、未超过本人住房限额且符合相应政策的家庭成员可申请更名。 -/
def canRequestPublicHousingRename (publicHome withinLease movedOut deceased familyMember : Bool)
    (yearsTogether : Nat) (localRegistration withinHousingLimit policyAllows : Bool) : Bool :=
  publicHome && withinLease && (movedOut || deceased) && familyMember &&
    decide (2 ≤ yearsTogether) && localRegistration && withinHousingLimit && policyAllows

theorem less_than_two_years_blocks_renaming
    (years : Nat) (h : years < 2) (registration limit policy : Bool) :
    canRequestPublicHousingRename true true false true true years registration limit policy =
      false := by
  simp [canRequestPublicHousingRename, Nat.not_le.mpr h]

example : canRequestPublicHousingRename true true false true true 2 true true true = true := by decide
example : canRequestPublicHousingRename true true true false true 1 true true true = false := by decide
```

</details>

> 第二十一条　凡商品住房和公有住房出售后都应当建立"住宅共用部位、共用设施设备维修基金"。
> "住宅共用部位、共用设施设备维修基金"专项用于住宅共用部位、共用设施设备保修期满后的大修、更新、改造。

[第 21 条 · 住宅维修基金专项用途 · 查看 Lean 形式化](鞍山市城市房产管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅维修基金专项用途。商品住房和公有住房出售后建立维修基金，专项用于共用部位或共用设施设备保修期满后的大修、更新、改造。 -/
inductive CommonRepairWork where
  | majorOverhaul | renewal | renovation | routineRepair

def eligibleFundUse (sharedPart sharedEquipment warrantyExpired : Bool)
    (work : CommonRepairWork) : Bool :=
  (sharedPart || sharedEquipment) && warrantyExpired &&
    (match work with
     | .majorOverhaul | .renewal | .renovation => true
     | .routineRepair => false)

theorem warranty_must_expire_before_fund_use (part equipment : Bool) (work : CommonRepairWork) :
    eligibleFundUse part equipment false work = false := by
  simp [eligibleFundUse]

example : eligibleFundUse false true true .renewal = true := by decide
example : eligibleFundUse true false true .routineRepair = false := by decide
```

</details>

### [鞍山市城镇燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0)

索引公布日 2021-04-19，施行日 2021-05-01。

> 第十五条　在市政燃气管网覆盖范围内，除具有应急调峰储备功能的供气设施外，不得新建瓶组站、供应站、气化站等区域性供气设施，已建成的区域性供气设施，燃气经营许可期满后，应当停止使用。

[第 15 条 · 市政燃气管网覆盖范围内的区域性供气设施 · 查看 Lean 形式化](鞍山市城镇燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政燃气管网覆盖范围内的区域性供气设施。覆盖范围内的新建区域性供气设施受禁止，应急调峰储备设施属于新建限制的例外。 -/
def barsNewRegionalSupplyFacility (withinCoverage reserveFunction : Bool) : Bool :=
  withinCoverage && !reserveFunction

theorem reserve_function_exempts_new_construction (withinCoverage : Bool) :
    barsNewRegionalSupplyFacility withinCoverage true = false := by
  cases withinCoverage <;> rfl

example : barsNewRegionalSupplyFacility true false = true := by rfl
example : barsNewRegionalSupplyFacility true true = false := by rfl
example : barsNewRegionalSupplyFacility false false = false := by rfl
```

</details>

### [鞍山市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8)

索引公布日 2022-04-29，施行日 2022-04-29。

> 第三十九条　违反本条例规定的行为，由生态环境主管部门及其他有关部门依照《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》及有关法律法规的规定予以处罚。
> 违法行为涉嫌构成犯罪，依法需要追究刑事责任的，应当移送司法机关。

[第 39 条 · 第二款 · 查看 Lean 形式化](鞍山市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。涉嫌构成犯罪且依法需要追究刑事责任的违法行为，应移送司法机关。 -/
def referralRequired (suspectedCrime criminalLiabilityRequired : Bool) : Bool :=
  suspectedCrime && criminalLiabilityRequired

theorem referralRequiredWhenBothConditionsHold (suspectedCrime criminalLiabilityRequired : Bool)
    (hs : suspectedCrime = true) (hl : criminalLiabilityRequired = true) :
    referralRequired suspectedCrime criminalLiabilityRequired = true := by
  simp [referralRequired, hs, hl]

example : referralRequired true true = true := by decide
example : referralRequired true false = false := by decide
```

</details>

### [鞍山市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十二条　建（构）筑物拆除施工，除遵守本条例第二十一条规定外，还应当遵守下列防尘规定：
> （一）拆除房屋或者进行房屋爆破，应当对被拆除或者被爆破的房屋采取洒水或者喷淋等防尘措施；人工拆除房屋时，实行洒水或者喷淋措施可能导致房屋结构疏松而危及施工人员安全的除外；
> （二）建筑垃圾应当集中堆放，不得在工地围挡外堆放；建筑垃圾清运、装卸作业时应当采取洒水、喷淋等抑尘措施。

[第 22 条 · 第二项的拆除施工建筑垃圾管理 · 查看 Lean 形式化](鞍山市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的拆除施工建筑垃圾管理。拆除施工建筑垃圾集中堆放且不得放到工地围挡外，清运或装卸时采取抑尘措施。 -/
def meetsDemolitionWasteRequirements
    (centralized outsideBarrier transporting loadingOrUnloading suppressed : Bool) : Bool :=
  centralized && !outsideBarrier &&
    (!(transporting || loadingOrUnloading) || suppressed)

theorem handling_without_suppression_fails
    (centralized outsideBarrier transporting loadingOrUnloading : Bool)
    (h : (transporting || loadingOrUnloading) = true) :
    meetsDemolitionWasteRequirements centralized outsideBarrier transporting
      loadingOrUnloading false = false := by
  unfold meetsDemolitionWasteRequirements
  rw [h]
  simp

example : meetsDemolitionWasteRequirements true false true false true = true := by rfl
example : meetsDemolitionWasteRequirements true false false true false = false := by rfl
example : meetsDemolitionWasteRequirements true true false false false = false := by rfl
```

</details>

### [鞍山市政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8)

索引公布日 2025-12-17，施行日 2026-01-01。

> 第十三条　热线诉求办理实行工单运行管理制度。热线工作人员应当认真听取诉求人陈述，使用规范用语耐心解答，引导诉求人明确诉求内容，全面、准确记录诉求提出时间、诉求事项、联系方式、保密事项等要素，形成诉求工单，并为诉求人查询办理进度和办理结果提供便利。
> 对热线工作人员态度生硬、作风粗暴、敷衍塞责等不规范的服务行为，诉求人有权投诉举报。

[第 13 条 · 热线诉求工单列明的记录要素 · 查看 Lean 形式化](鞍山市政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线诉求工单列明的记录要素。聚焦条文明列的四项，工单记录包括诉求提出时间、诉求事项、联系方式和保密事项。 -/
def listedWorkOrderFieldsComplete (time matter contact confidentiality : Bool) : Bool :=
  time && matter && contact && confidentiality

theorem missingContactPreventsCompleteRecord (time matter confidentiality : Bool) :
    listedWorkOrderFieldsComplete time matter false confidentiality = false := by
  simp [listedWorkOrderFieldsComplete]

example : listedWorkOrderFieldsComplete true true true true = true := by decide
example : listedWorkOrderFieldsComplete true true false true = false := by decide
```

</details>

### [鞍山市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212)

索引公布日 2022-12-29，施行日 2023-06-01。

> 第三十七条　业主对其建筑物专有部分享有占有、使用、收益和处分的权利；对专有部分以外的共有部分享有共有和共同管理的权利，并承担相应的义务，不得以放弃权利为由不履行义务。
> 物业服务企业根据物业服务合同约定和有关法律、法规规定，利用物业管理区域内业主共有部分、共用设施设备进行经营的收入，去除合理成本后，收益归全体业主共同所有。

[第 37 条 · 第二款 · 查看 Lean 形式化](鞍山市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。物业服务企业依合同和有关法规范利用共有资源经营，合理成本扣除后的收益归全体业主共同所有。 -/
def jointProceeds (governedSharedPropertyBusiness : Bool) (revenue reasonableCosts : Nat) :
    Option Nat :=
  if governedSharedPropertyBusiness then some (revenue - reasonableCosts) else none

theorem jointProceedsAfterReasonableCosts (revenue costs : Nat)
    (h : costs < revenue) :
    ∃ surplus, jointProceeds true revenue costs = some surplus ∧ surplus + costs = revenue := by
  exact ⟨revenue - costs, rfl, Nat.sub_add_cancel (Nat.le_of_lt h)⟩

example : jointProceeds true 100 30 = some 70 := by decide
example : jointProceeds false 100 30 = none := by decide
```

</details>

> 第四十八条
> 违反本条例的规定，挪用专项维修资金的，由县级以上住房和城乡建设行政主管部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。

[第 48 条 · 行政执法中的并处罚款数额上限 · 查看 Lean 形式化](鞍山市物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法中的并处罚款数额上限。对违反本条例规定挪用专项维修资金的行为，主管部门可以并处挪用数额二倍以下的罚款。 -/
def fineWithinMisappropriationCap (amount fine : Nat) : Prop :=
  fine ≤ 2 * amount

theorem fineAboveTwiceAmountExceedsCap (amount fine : Nat) (h : 2 * amount < fine) :
    ¬ fineWithinMisappropriationCap amount fine := by
  exact Nat.not_le_of_gt h

example : fineWithinMisappropriationCap 250 500 := by
  unfold fineWithinMisappropriationCap
  decide
example : ¬ fineWithinMisappropriationCap 250 501 := by
  unfold fineWithinMisappropriationCap
  decide
```

</details>

### [鞍山市矿山地质环境治理恢复条例](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750)

索引公布日 2020-04-16，施行日 2020-05-01。

> 第四条　矿山地质环境治理恢复应当坚持“谁开发谁保护、谁破坏谁治理、谁投资谁受益”的原则，建立“政府主导、政策扶持、社会参与、开发式治理、市场化运作”的工作机制。

[第 4 条 · 治理恢复的责任及受益原则 · 查看 Lean 形式化](鞍山市矿山地质环境治理恢复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理恢复的责任及受益原则。开发者负保护责任，破坏者负治理责任，投资者为受益者。 -/
def restorationRoles (developer damager investor : Bool) : Bool × Bool × Bool :=
  (developer, damager, investor)

theorem developer_and_damager_have_both_duties (investor : Bool) :
    (restorationRoles true true investor).1 = true ∧
    (restorationRoles true true investor).2.1 = true := by
  exact ⟨rfl, rfl⟩

example : restorationRoles true true true = (true, true, true) := by decide
example : restorationRoles false false true ≠ (true, false, true) := by decide
```

</details>

> 第十条　市、县（市）人民政府自然资源主管部门负责本行政区域内的矿山地质环境调查评价工作，并应当会同农业农村、生态环境、水利、财政、公安等部门，结合矿山地质环境调查评价结果，编制本行政区域内矿山地质环境治理恢复规划，由省自然资源厅、省林业和草原局联合组织专家评审通过后，报本级人民政府批准实施。

[第 10 条 · 矿山治理恢复规划的编制和批准程序 · 查看 Lean 形式化](鞍山市矿山地质环境治理恢复条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山治理恢复规划的编制和批准程序。自然资源主管部门会同相关部门结合调查评价结果编制规划，由省自然资源厅和省林草局联合组织专家评审通过，再报本级人民政府批准实施。 -/
def restorationPlanMayProceed (basedOnSurvey jointlyPrepared jointlyOrganizedReview
    expertReviewPassed localGovernmentApproved : Bool) : Bool :=
  basedOnSurvey && jointlyPrepared && jointlyOrganizedReview &&
    expertReviewPassed && localGovernmentApproved

theorem expert_review_required_for_plan_implementation (survey preparation joint : Bool) :
    restorationPlanMayProceed survey preparation joint false true = false := by
  simp [restorationPlanMayProceed]

example : restorationPlanMayProceed true true true true true = true := by decide
example : restorationPlanMayProceed true true false true true = false := by decide
```

</details>

### [鞍山玉佛山风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5)

索引公布日 2008-10-15。

> 第二十三条　在风景区内禁止下列活动:
> （一）开山、采石、挖沙、取土、开矿、修坟立碑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）放养畜禽、捕猎野生动物或者擅自捕捞水生动植物；
> （四）在规定的营业区域外擅自搭棚、设摊、设点、占道经营以及在景物周围圈占摄影位置、取景收费；
> （五）倒卖风景区各类门票（证）。

[第 23 条 · 第四项和第五项中的经营活动和门票（证）倒卖 · 查看 Lean 形式化](鞍山玉佛山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项和第五项中的经营活动和门票（证）倒卖。风景区内，在规定营业区域外擅自以条文列举的方式经营，以及倒卖风景区门票（证），均在禁止之列。 -/
def barsScenicAreaCommerce (insideScenicArea outsideTradingZone
    unauthorizedListedBusiness ticketScalping : Bool) : Bool :=
  insideScenicArea && ((outsideTradingZone && unauthorizedListedBusiness) || ticketScalping)

theorem ticket_scalping_triggers_scenic_area_prohibition
    (outsideTradingZone unauthorizedListedBusiness : Bool) :
    barsScenicAreaCommerce true outsideTradingZone unauthorizedListedBusiness true = true := by
  simp [barsScenicAreaCommerce]

example : barsScenicAreaCommerce true true true false = true := by rfl
example : barsScenicAreaCommerce true false true false = false := by rfl
example : barsScenicAreaCommerce false true true true = false := by rfl
```

</details>

### [鞍山高新技术产业开发区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b)

索引公布日 2002-11-29，施行日 2002-12-16。

> 第十三条　高新区管委会和市政府有关行政管理部门应当简化行政审批手续，有关行政审批条件、标准、时限和程序应当公开。

[第 13 条 · 行政审批事项公开 · 查看 Lean 形式化](鞍山高新技术产业开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政审批事项公开。管委会及市政府有关行政管理部门应当公开审批条件、标准、时限和程序。 -/
def approvalDisclosureComplete (conditions standards deadlines procedures : Bool) : Bool :=
  conditions && standards && deadlines && procedures

theorem missingProcedurePreventsFullDisclosure (conditions standards deadlines : Bool) :
    approvalDisclosureComplete conditions standards deadlines false = false := by
  simp [approvalDisclosureComplete]

example : approvalDisclosureComplete true true true true = true := by decide
example : approvalDisclosureComplete true true true false = false := by decide
```

</details>

### [鞍山市城市道路挖掘管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2)

索引公布日 2025-12-17。

> 第三十三条　本条例自2026年5月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [鞍山市人民代表大会及其常务委员会立法条例](原文/鞍山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L149) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [9](鞍山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 10 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [16](鞍山市人民代表大会及其常务委员会立法条例.lean#L27) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 义务](行为规范001.lean#L153) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 征求职责核对](条文补录2801.lean#L13) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 派员职责核对](条文补录2801.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 36 条 · 条件义务](条文补录401.lean#L28) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 派员职责核对](条文补录2801.lean#L39) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 47 条 · 阶段义务](条文补录501.lean#L41) · [第 48 条 · 数量下限](条文补录101.lean#L26) · [第 49 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 50 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 51 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 52 条 · 过半数](条文补录101.lean#L41) · [第 53 条 · 可选决策程序](条文补录3101.lean#L68) · [第 54 条 · 可选办理方式](条文补录3101.lean#L82) · [第 55 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 56 条 · 期限余量](数值规则.lean#L11) · [第 57 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [59](鞍山市人民代表大会及其常务委员会立法条例.lean#L43) · [第 60 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 61 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 62 条 · 过半数](条文补录101.lean#L56) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 64 条 · 决定审批主体](条文补录2201.lean#L12) · [第 65 条 · 列举情形之一](条文补录301.lean#L14) · [第 66 条 · 日数余量](条文补录001.lean#L14) · [第 67 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 68 条 · 主体权利行使](条文补录901.lean#L12) · [第 69 条 · 条件义务](条文补录401.lean#L41) · [第 70 条 · 主体许可行为](条文补录901.lean#L25) · [第 71 条 · 施行日](条文补录14202.lean#L14) |
| [鞍山市优化营商环境条例](原文/鞍山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 8 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 9 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 10 条 · 数量上限](条文补录101.lean#L72) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 并列三项任务](条文补录1101.lean#L13) · [第 15 条 · 并列两项任务](条文补录1101.lean#L26) · [第 16 条 · 分项禁止](条文补录301.lean#L71) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 18 条 · 并列两项任务](条文补录1101.lean#L39) · [第 19 条 · 主体许可行为](条文补录901.lean#L64) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L160) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 两项禁止](条文补录601.lean#L27) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 30 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 并列行为核对](条文补录2301.lean#L12) · [第 33 条 · 期限余量](数值规则.lean#L29) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 38 条 · 日数余量](条文补录001.lean#L27) · [第 39 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 40 条 · 分句条件义务](条文补录601.lean#L40) · [第 41 条 · 阶段义务](条文补录501.lean#L67) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 43 条 · 义务](行为规范001.lean#L164) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 45 条 · 分项禁止](条文补录301.lean#L89) · [第 46 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 47 条 · 加强工作](条文补录1701.lean#L12) · [第 48 条 · 义务](行为规范001.lean#L168) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 50 条 · 义务](行为规范001.lean#L172) · [第 51 条 · 并列两项任务](条文补录1101.lean#L65) · [第 52 条 · 阶段禁止](条文补录501.lean#L80) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 54 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 55 条 · 加强工作](条文补录1701.lean#L25) · [第 56 条 · 义务](行为规范001.lean#L176) · [第 57 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 58 条 · 并列三项任务](条文补录1101.lean#L78) · [第 59 条 · 义务](行为规范001.lean#L180) · [第 60 条 · 义务](行为规范001.lean#L184) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 62 条 · 加强工作](条文补录1701.lean#L38) · [第 64 条 · 触发事实下的可选路径记录](条文补录14204.lean#L13) · [65](鞍山市优化营商环境条例.lean#L11) · [66](鞍山市优化营商环境条例.lean#L41) · [第 67 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 68 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 69 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 70 条 · 施行日](条文补录001.lean#L43) |
| [鞍山市住房公积金管理条例](原文/鞍山市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](鞍山市住房公积金管理条例.lean#L11) · [第 6 条 · 比例下限](条文补录101.lean#L85) · [第 7 条 · 分项义务](条文补录301.lean#L136) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 主体权利行使](条文补录901.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L191) · [第 11 条 · 日数余量](条文补录001.lean#L56) · [第 12 条 · 日数余量](条文补录001.lean#L69) · [第 13 条 · 日数余量](条文补录001.lean#L82) · [第 14 条 · 日数余量](条文补录001.lean#L95) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 21 条 · 日数余量](条文补录001.lean#L109) · [第 22 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [第 24 条 · 期限余量](数值规则.lean#L43) · [第 25 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 26 条 · 日数余量](条文补录001.lean#L123) · [第 27 条 · 日数余量](条文补录001.lean#L136) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 30 条 · 可选办理方式](条文补录3101.lean#L110) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 会同分工核对](条文补录4401.lean#L12) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 34 条 · 逐年办理](条文补录1201.lean#L39) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L195) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 38 条 · 罚款区间](条文补录001.lean#L150) · [第 39 条 · 罚款区间](条文补录001.lean#L163) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 45 条 · 施行日](条文补录14202.lean#L42) |
| [鞍山市城乡规划条例](原文/鞍山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 制定编制主体](条文补录2201.lean#L38) · [第 6 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 各级职责](条文补录701.lean#L27) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 12 条 · 组织实施主体](条文补录2201.lean#L51) · [第 13 条 · 日数余量](条文补录001.lean#L332) · [第 14 条 · 条件义务](条文补录401.lean#L184) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L228) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 标准规范核对](条文补录1401.lean#L39) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 规定要求核对](条文补录1401.lean#L52) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 24 条 · 任一情形](条文补录001.lean#L347) · [第 25 条 · 日数余量](条文补录001.lean#L369) · [第 26 条 · 规划方案核对](条文补录1401.lean#L65) · [第 27 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 28 条 · 义务](行为规范001.lean#L232) · [第 29 条 · 遵照依据核对](条文补录14801.lean#L12) · [第 30 条 · 工作日数余量](条文补录001.lean#L383) · [第 31 条 · 数量下限](条文补录101.lean#L118) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 33 条 · 工作日数余量](条文补录001.lean#L400) · [第 34 条 · 日数余量](条文补录001.lean#L422) · [第 35 条 · 依规办理核对](条文补录3801.lean#L26) · [第 37 条 · 条件义务](条文补录401.lean#L197) · [第 38 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 39 条 · 日数余量](条文补录001.lean#L437) · [第 40 条 · 工作日数余量](条文补录001.lean#L450) · [第 41 条 · 日数余量](条文补录001.lean#L466) · [42](鞍山市城乡规划条例.lean#L11) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 44 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L236) · [第 46 条 · 层级履行核对](条文补录4701.lean#L88) · [第 47 条 · 义务与禁止](条文补录601.lean#L131) · [第 48 条 · 义务与禁止](条文补录601.lean#L144) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 53 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 55 条 · 期限余量](数值规则.lean#L96) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 57 条 · 责令事项及前提核对](条文补录14201.lean#L11) · [第 58 条 · 条件义务](条文补录401.lean#L210) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 60 条 · 施行日](条文补录14202.lean#L70) |
| [鞍山市城市供热条例](原文/鞍山市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L217) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 两项措施逐项核对](条文补录15001.lean#L12) · [第 6 条 · 分句条件义务](条文补录601.lean#L170) · [第 7 条 · 条件禁止](条文补录401.lean#L223) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 9 条 · 条件义务](条文补录401.lean#L236) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L119) · [12](鞍山市城市供热条例.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 禁止行为](条文补录001.lean#L486) · [第 15 条 · 日数余量](条文补录001.lean#L505) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 18 条 · 数量下限](条文补录101.lean#L132) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [第 20 条 · 禁止行为](条文补录001.lean#L520) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L152) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 23 条 · 分项禁止](条文补录301.lean#L233) · [第 24 条 · 义务](行为规范001.lean#L243) · [第 25 条 · 组织实施主体](条文补录2201.lean#L64) · [第 26 条 · 可选委托记录](条文补录9901.lean#L69) · [第 27 条 · 条件义务](条文补录401.lean#L262) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 29 条 · 普遍禁止](条文补录701.lean#L40) · [第 31 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 33 条 · 义务](行为规范001.lean#L247) · [第 34 条 · 列举情形之一](条文补录301.lean#L255) · [第 35 条 · 日数余量](条文补录001.lean#L539) · [第 36 条 · 法律法规转致](条文补录1001.lean#L65) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 42 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 43 条 · 施行日](条文补录001.lean#L552) |
| [鞍山市城市市容和环境卫生管理条例](原文/鞍山市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 必经手续要求](条文补录3501.lean#L13) · [第 9 条 · 禁止](行为规范001.lean#L254) · [第 10 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [13](鞍山市城市市容和环境卫生管理条例.lean#L11) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 17 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 19 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 21 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L51) · [第 24 条 · 并列行为核对](条文补录2301.lean#L82) · [27](鞍山市城市市容和环境卫生管理条例.lean#L28) · [第 28 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 29 条 · 数量下限](条文补录101.lean#L145) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 办理管理主体](条文补录2201.lean#L77) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 35 条 · 禁止](行为规范001.lean#L258) · [第 36 条 · 任一情形](条文补录001.lean#L565) · [第 37 条 · 任一情形](条文补录001.lean#L584) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 44 条 · 同版引款前件](条文补录10201.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 48 条 · 施行日](条文补录14202.lean#L84) |
| [鞍山市城市房产管理条例](原文/鞍山市城市房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 3 条 · 规定要求核对](条文补录1401.lean#L91) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 9 条 · 及时办理](条文补录1201.lean#L117) · [第 10 条 · 条件义务](条文补录401.lean#L275) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 14 条 · 普遍禁止](条文补录701.lean#L53) · [第 15 条 · 任一情形](条文补录001.lean#L602) · [16](鞍山市城市房产管理条例.lean#L11) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [21](鞍山市城市房产管理条例.lean#L30) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 24 条 · 赔偿和致损归属核对](条文补录13701.lean#L47) · [第 25 条 · 赔偿和致损归属核对](条文补录13701.lean#L65) · [第 26 条 · 登记备案要求](条文补录2401.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L265) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 29 条 · 主体许可行为](条文补录901.lean#L129) · [第 30 条 · 条件禁令分支核对](条文补录3701.lean#L96) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 32 条 · 罚款区间](数值规则.lean#L109) · [第 33 条 · 同版引条前件](条文补录10201.lean#L30) · [第 34 条 · 罚款区间](条文补录001.lean#L624) · [第 35 条 · 罚款区间](条文补录001.lean#L637) · [第 36 条 · 罚款上限](条文补录101.lean#L158) · [第 37 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 40 条 · 罚款区间](条文补录001.lean#L651) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 45 条 · 施行日](条文补录14202.lean#L101) |
| [鞍山市城镇燃气管理条例](原文/鞍山市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 并列义务](条文补录401.lean#L314) · [第 6 条 · 并列原则核对](条文补录1401.lean#L104) · [第 7 条 · 加强工作](条文补录1701.lean#L103) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 依规办理核对](条文补录3801.lean#L68) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 规定要求核对](条文补录1401.lean#L117) · [第 13 条 · 期限余量](数值规则.lean#L122) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [15](鞍山市城镇燃气管理条例.lean#L11) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 17 条 · 义务](行为规范001.lean#L291) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 21 条 · 条件义务](条文补录401.lean#L327) · [第 22 条 · 义务](行为规范001.lean#L295) · [第 23 条 · 义务](行为规范001.lean#L299) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 25 条 · 义务](行为规范001.lean#L303) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 27 条 · 提前量](条文补录101.lean#L209) · [第 28 条 · 义务](行为规范001.lean#L307) · [第 29 条 · 逐项履行和适用性核对](条文补录7901.lean#L84) · [第 30 条 · 义务](行为规范001.lean#L311) · [第 31 条 · 并列两项任务](条文补录1101.lean#L117) · [第 32 条 · 分项义务](条文补录301.lean#L298) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 34 条 · 条件义务](条文补录401.lean#L340) · [第 35 条 · 工作日数余量](条文补录001.lean#L693) · [第 36 条 · 义务](行为规范001.lean#L315) · [第 37 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 条件义务](条文补录401.lean#L353) · [第 40 条 · 阶段义务](条文补录501.lean#L171) · [第 41 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 42 条 · 分项义务](条文补录301.lean#L318) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 44 条 · 义务](行为规范001.lean#L319) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 46 条 · 义务](行为规范001.lean#L323) · [第 47 条 · 两项禁止](条文补录601.lean#L248) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 49 条 · 条件义务](条文补录401.lean#L366) · [第 50 条 · 制定文件](条文补录1601.lean#L155) · [第 51 条 · 义务](行为规范001.lean#L327) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 53 条 · 立即办理](条文补录1201.lean#L156) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 56 条 · 罚款区间](条文补录001.lean#L707) · [第 57 条 · 罚款上限](条文补录101.lean#L222) · [第 58 条 · 法律法规转致](条文补录1001.lean#L143) · [第 60 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 61 条 · 施行日](条文补录14202.lean#L115) |
| [鞍山市大气污染防治条例](原文/鞍山市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L38) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 条件禁止](条文补录401.lean#L431) · [第 9 条 · 标准规范核对](条文补录1401.lean#L130) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 义务](行为规范001.lean#L42) · [第 13 条 · 逐年办理](条文补录1201.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 社会公开](条文补录1201.lean#L208) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 18 条 · 义务](行为规范001.lean#L50) · [第 19 条 · 义务](行为规范001.lean#L54) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 25 条 · 提前量](条文补录101.lean#L250) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 27 条 · 主体许可行为](条文补录901.lean#L168) · [第 29 条 · 标准规范核对](条文补录1401.lean#L143) · [第 30 条 · 层级履行核对](条文补录4701.lean#L133) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 33 条 · 及时办理](条文补录1201.lean#L221) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 35 条 · 层级履行核对](条文补录4701.lean#L148) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 37 条 · 义务](行为规范001.lean#L58) · [第 38 条 · 并列义务](条文补录401.lean#L444) · [39](鞍山市大气污染防治条例.lean#L11) · [第 41 条 · 施行日](条文补录14202.lean#L129) |
| [鞍山市扬尘污染防治条例](原文/鞍山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 5 条 · 层级职责核对](条文补录4701.lean#L178) · [第 6 条 · 指定主体实际经办的核对](条文补录14206.lean#L10) · [第 7 条 · 公示公开要求](条文补录2401.lean#L24) · [第 8 条 · 义务](行为规范001.lean#L353) · [第 9 条 · 义务](行为规范001.lean#L357) · [第 10 条 · 义务](行为规范001.lean#L361) · [第 11 条 · 并列公开核对](条文补录2301.lean#L124) · [第 12 条 · 条件禁令分支核对](条文补录3701.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L365) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 15 条 · 义务](行为规范001.lean#L369) · [第 16 条 · 分项义务](条文补录301.lean#L369) · [第 17 条 · 分项义务](条文补录301.lean#L389) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 20 条 · 阶段义务](条文补录501.lean#L262) · [第 21 条 · 数量下限](条文补录101.lean#L262) · [22](鞍山市扬尘污染防治条例.lean#L11) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 分句条件义务](条文补录601.lean#L313) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 29 条 · 清单义务适用](条文补录2001.lean#L97) · [第 30 条 · 罚款区间](条文补录001.lean#L809) · [第 31 条 · 罚款区间](条文补录001.lean#L823) · [第 32 条 · 罚款区间](条文补录001.lean#L836) · [第 33 条 · 罚款区间](条文补录001.lean#L849) · [第 34 条 · 罚款区间](条文补录001.lean#L863) · [第 35 条 · 限期指令核对](条文补录2601.lean#L40) · [第 36 条 · 罚款区间](条文补录001.lean#L876) · [第 37 条 · 限期指令核对](条文补录2601.lean#L54) · [第 38 条 · 罚款区间](数值规则.lean#L151) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 41 条 · 法律法规转致](条文补录1001.lean#L169) · [第 43 条 · 施行日](条文补录14202.lean#L143) |
| [鞍山市政务服务便民热线条例](原文/鞍山市政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 4 条 · 层级职责核对](条文补录4701.lean#L193) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 明示途径核对](条文补录2701.lean#L51) · [第 9 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 10 条 · 如实提供](条文补录1201.lean#L286) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [13](鞍山市政务服务便民热线条例.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L339) · [第 16 条 · 清单义务适用](条文补录2001.lean#L111) · [第 17 条 · 数量上限](条文补录101.lean#L283) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 19 条 · 义务](行为规范001.lean#L387) · [第 20 条 · 任一情形](条文补录001.lean#L907) · [第 21 条 · 义务](行为规范001.lean#L391) · [第 22 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 23 条 · 义务](行为规范001.lean#L395) · [第 24 条 · 义务](行为规范001.lean#L399) · [第 25 条 · 义务](行为规范001.lean#L403) · [第 26 条 · 义务](行为规范001.lean#L407) · [第 27 条 · 义务](行为规范001.lean#L411) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 31 条 · 任一情形](条文补录001.lean#L925) · [第 32 条 · 施行日](条文补录14202.lean#L171) |
| [鞍山市物业管理条例](原文/鞍山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 并列依据核对](条文补录2301.lean#L152) · [第 5 条 · 并列三项任务](条文补录1101.lean#L156) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 8 条 · 清单义务适用](条文补录2001.lean#L125) · [第 9 条 · 鼓励事项](条文补录1501.lean#L236) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L444) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 14 条 · 清单义务适用](条文补录2001.lean#L139) · [第 15 条 · 日数余量](条文补录001.lean#L970) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L216) · [第 18 条 · 数量上限](条文补录101.lean#L321) · [第 19 条 · 分项禁止](条文补录301.lean#L663) · [第 20 条 · 期限余量](数值规则.lean#L193) · [第 21 条 · 数量下限](条文补录101.lean#L344) · [第 22 条 · 列举情形之一](条文补录301.lean#L684) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 24 条 · 日数余量](条文补录001.lean#L987) · [第 25 条 · 日数余量](条文补录001.lean#L1003) · [第 26 条 · 制定编制主体](条文补录2201.lean#L129) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 28 条 · 条件禁止](条文补录401.lean#L522) · [第 29 条 · 鼓励事项](条文补录1501.lean#L250) · [第 30 条 · 条件许可行为](条文补录901.lean#L181) · [第 32 条 · 数量下限](条文补录101.lean#L364) · [第 33 条 · 分项禁止](条文补录301.lean#L704) · [第 34 条 · 阶段禁止](条文补录501.lean#L275) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 36 条 · 数量上限](条文补录101.lean#L387) · [37](鞍山市物业管理条例.lean#L11) · [第 38 条 · 分项禁止](条文补录301.lean#L731) · [第 39 条 · 义务](行为规范001.lean#L448) · [第 40 条 · 义务](行为规范001.lean#L452) · [第 41 条 · 制定编制主体](条文补录2201.lean#L142) · [第 42 条 · 并列行为核对](条文补录2301.lean#L166) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 44 条 · 并列两项任务](条文补录1101.lean#L169) · [第 45 条 · 鼓励事项](条文补录1501.lean#L264) · [第 46 条 · 并列三项任务](条文补录1101.lean#L182) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L208) · [48](鞍山市物业管理条例.lean#L29) · [第 49 条 · 限期指令核对](条文补录2601.lean#L68) · [第 52 条 · 参照依据与可比性记录](条文补录14205.lean#L10) |
| [鞍山市矿山地质环境治理恢复条例](原文/鞍山市矿山地质环境治理恢复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 3 条 · 地域和事项](条文补录301.lean#L826) · [4](鞍山市矿山地质环境治理恢复条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L513) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 9 条 · 加强工作](条文补录1701.lean#L220) · [10](鞍山市矿山地质环境治理恢复条例.lean#L27) · [第 11 条 · 规划方案核对](条文补录1401.lean#L182) · [第 12 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 14 条 · 义务](行为规范001.lean#L517) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 18 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 20 条 · 条件许可行为](条文补录901.lean#L194) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 24 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 25 条 · 报告报送要求](条文补录2401.lean#L50) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 29 条 · 罚款上限](条文补录101.lean#L400) · [第 30 条 · 限期指令核对](条文补录2601.lean#L82) · [第 31 条 · 罚款上限](条文补录101.lean#L411) · [第 32 条 · 罚款区间](数值规则.lean#L235) · [第 33 条 · 施行日](条文补录14202.lean#L213) |
| [鞍山玉佛山风景名胜区条例](原文/鞍山玉佛山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 4 条 · 依规办理核对](条文补录3801.lean#L138) · [第 5 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 6 条 · 条件义务](条文补录401.lean#L613) · [第 7 条 · 义务](行为规范001.lean#L584) · [第 8 条 · 同句分段核对禁止与义务](条文补录13001.lean#L30) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 10 条 · 及时办理](条文补录1201.lean#L403) · [第 11 条 · 适用语境与履行义务](条文补录14207.lean#L11) · [第 12 条 · 制定文件](条文补录1601.lean#L441) · [第 13 条 · 义务限定核对·共同参与](条文补录10001.lean#L75) · [第 14 条 · 条件义务](条文补录401.lean#L626) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 17 条 · 依规办理核对](条文补录3801.lean#L152) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 20 条 · 规定要求核对](条文补录1401.lean#L195) · [第 21 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [23](鞍山玉佛山风景名胜区条例.lean#L11) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 25 条 · 罚款区间](条文补录001.lean#L1156) · [第 26 条 · 罚款区间](数值规则.lean#L278) · [第 27 条 · 罚款区间](条文补录001.lean#L1169) · [第 28 条 · 罚款区间](条文补录001.lean#L1186) · [第 30 条 · 罚款区间](条文补录001.lean#L1199) · [第 31 条 · 施行日](条文补录14202.lean#L269) |
| [鞍山高新技术产业开发区管理条例](原文/鞍山高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b) | 27 | [第 4 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [13](鞍山高新技术产业开发区管理条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L288) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 16 条 · 期限余量](数值规则.lean#L291) · [第 17 条 · 前件合读与行使权利](条文补录15301.lean#L155) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 20 条 · 鼓励事项](条文补录1501.lean#L320) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 25 条 · 条件许可行为](条文补录901.lean#L207) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 27 条 · 施行日](条文补录14202.lean#L283) |
| [鞍山市人民代表大会常务委员会讨论决定重大事项的规定](原文/鞍山市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 8 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 10 条 · 分项义务](条文补录301.lean#L35) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 13 条 · 可选行为记录](条文补录9901.lean#L12) · [第 14 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 15 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 主体许可行为](条文补录901.lean#L38) · [第 20 条 · 条件许可行为](条文补录901.lean#L51) · [第 21 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 22 条 · 施行日](条文补录14202.lean#L28) |
| [鞍山市促进中小企业发展条例](原文/鞍山市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 层级履行核对](条文补录4701.lean#L28) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 推进职责核对](条文补录2801.lean#L78) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L23) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [第 15 条 · 可选行为记录](条文补录9901.lean#L31) · [第 16 条 · 主体许可行为](条文补录901.lean#L90) · [第 17 条 · 及时办理](条文补录1201.lean#L52) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 并列两项任务](条文补录1101.lean#L91) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L31) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 29 条 · 加强工作](条文补录1701.lean#L51) · [第 30 条 · 办理程度核对](条文补录2501.lean#L52) · [第 31 条 · 鼓励事项](条文补录1501.lean#L54) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 36 条 · 施行日](条文补录14202.lean#L56) |
| [鞍山市劳动争议调解条例](原文/鞍山市劳动争议调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 4 条 · 分项义务](条文补录301.lean#L161) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 按项核对可选方式](条文补录9301.lean#L80) · [第 8 条 · 条件许可行为](条文补录901.lean#L103) · [第 10 条 · 分项义务](条文补录301.lean#L179) · [第 11 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 12 条 · 周期办理](条文补录1201.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 工作日数余量](条文补录001.lean#L176) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 17 条 · 可选承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 列举情形之一](条文补录301.lean#L198) · [第 20 条 · 办理程度核对](条文补录2501.lean#L65) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 22 条 · 及时办理](条文补录1201.lean#L78) · [第 23 条 · 期限余量](数值规则.lean#L56) · [第 24 条 · 如实提供](条文补录1201.lean#L91) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 29 条 · 施行日](条文补录14401.lean#L14) |
| [鞍山市古树名木保护条例](原文/鞍山市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L202) · [第 7 条 · 可选办理方式](条文补录3101.lean#L152) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 9 条 · 义务](行为规范001.lean#L206) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 11 条 · 条件义务](条文补录401.lean#L119) · [第 12 条 · 主体许可行为](条文补录901.lean#L116) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 条件禁止](条文补录401.lean#L132) · [第 15 条 · 义务](行为规范001.lean#L210) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L214) · [第 21 条 · 罚款区间](数值规则.lean#L69) · [第 22 条 · 罚款区间](条文补录001.lean#L192) · [第 23 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 罚款区间](条文补录001.lean#L205) · [第 25 条 · 罚款区间](条文补录001.lean#L221) · [第 26 条 · 罚款区间](条文补录001.lean#L237) · [第 27 条 · 分句条件义务](条文补录601.lean#L105) · [第 28 条 · 罚款区间](条文补录001.lean#L250) · [第 29 条 · 任一情形](条文补录001.lean#L263) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 施行日](条文补录001.lean#L280) |
| [鞍山市地方铁路管理条例](原文/鞍山市地方铁路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 6 条 · 阶段义务](条文补录501.lean#L106) · [第 7 条 · 并列义务](条文补录401.lean#L145) · [第 8 条 · 期限余量](数值规则.lean#L82) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 禁止](行为规范001.lean#L221) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 规定要求核对](条文补录1401.lean#L13) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 24 条 · 罚款上限](条文补录101.lean#L106) · [第 25 条 · 罚款区间](条文补录001.lean#L293) · [第 26 条 · 罚款区间](条文补录001.lean#L306) · [第 27 条 · 施行日](条文补录001.lean#L319) |
| [鞍山市城市道路挖掘管理条例](原文/鞍山市城市道路挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L272) · [第 6 条 · 阶段义务](条文补录501.lean#L145) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 9 条 · 工作日数余量](条文补录001.lean#L664) · [第 10 条 · 工作日数余量](条文补录001.lean#L679) · [第 11 条 · 义务](行为规范001.lean#L276) · [第 12 条 · 分句条件义务](条文补录601.lean#L222) · [第 13 条 · 列举情形之一](条文补录301.lean#L278) · [第 14 条 · 条件义务](条文补录401.lean#L288) · [第 15 条 · 阶段义务](条文补录501.lean#L158) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L68) · [第 19 条 · 立即办理](条文补录1201.lean#L130) · [第 20 条 · 及时办理](条文补录1201.lean#L143) · [第 21 条 · 数量下限](条文补录101.lean#L169) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L280) · [第 24 条 · 义务](行为规范001.lean#L284) · [第 25 条 · 主体权利行使](条文补录901.lean#L142) · [第 26 条 · 加强工作](条文补录1701.lean#L77) · [第 27 条 · 条件义务](条文补录401.lean#L301) · [第 28 条 · 罚款上限](条文补录101.lean#L182) · [第 29 条 · 罚款上限](条文补录101.lean#L198) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [33](施行日期.lean#L1) |
| [鞍山市城镇绿化条例](原文/鞍山市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 7 条 · 主体许可行为](条文补录901.lean#L155) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 并列义务](条文补录401.lean#L379) · [第 10 条 · 会同办理](条文补录1201.lean#L169) · [第 11 条 · 条件义务](条文补录401.lean#L392) · [第 12 条 · 阶段义务](条文补录501.lean#L184) · [第 13 条 · 征求职责核对](条文补录2801.lean#L104) · [第 14 条 · 阶段义务](条文补录501.lean#L197) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 期限余量](数值规则.lean#L136) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 23 条 · 办理管理主体](条文补录2201.lean#L90) · [第 24 条 · 并列义务](条文补录401.lean#L405) · [第 25 条 · 禁止](行为规范001.lean#L334) · [第 26 条 · 禁止](行为规范001.lean#L338) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 28 条 · 禁止](行为规范001.lean#L342) · [第 29 条 · 书面方式](条文补录1201.lean#L182) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 32 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 33 条 · 禁止行为](条文补录001.lean#L724) · [第 34 条 · 条件义务](条文补录401.lean#L418) · [第 35 条 · 加强工作](条文补录1701.lean#L116) · [第 36 条 · 义务](行为规范001.lean#L346) · [第 38 条 · 限期指令核对](条文补录2601.lean#L26) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 40 条 · 分句条件义务](条文补录601.lean#L274) · [第 41 条 · 罚款区间](条文补录001.lean#L744) · [第 42 条 · 倍数罚款](条文补录101.lean#L236) · [第 43 条 · 同版引条前件](条文补录10201.lean#L48) · [第 44 条 · 任一情形](条文补录001.lean#L757) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 47 条 · 施行日](条文补录14401.lean#L28) |
| [鞍山市工业遗产保护条例](原文/鞍山市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 会同办理](条文补录1201.lean#L234) · [第 9 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L287) · [第 12 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 13 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 15 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 16 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 22 条 · 禁止行为](条文补录001.lean#L777) · [第 23 条 · 并列行为核对](条文补录2301.lean#L96) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 25 条 · 及时办理](条文补录1201.lean#L247) · [第 26 条 · 阶段义务](条文补录501.lean#L210) · [第 27 条 · 阶段义务](条文补录501.lean#L223) · [第 28 条 · 层级履行核对](条文补录4701.lean#L163) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 鼓励事项](条文补录1501.lean#L110) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 鼓励事项](条文补录1501.lean#L124) · [第 33 条 · 机构身份与应办事项记录](条文补录14803.lean#L28) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 施行日](条文补录001.lean#L796) |
| [鞍山市志愿服务条例](原文/鞍山市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 并列行为核对](条文补录2301.lean#L110) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 11 条 · 及时办理](条文补录1201.lean#L260) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L69) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L138) · [第 19 条 · 适应关系核对](条文补录2701.lean#L38) · [第 20 条 · 普遍禁止](条文补录701.lean#L92) · [第 21 条 · 按项核对择一事由](条文补录9301.lean#L148) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 23 条 · 阶段义务](条文补录501.lean#L236) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 25 条 · 阶段义务](条文补录501.lean#L249) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 27 条 · 禁止](行为规范001.lean#L73) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 29 条 · 鼓励事项](条文补录1501.lean#L152) · [第 30 条 · 社会公开](条文补录1201.lean#L273) · [第 32 条 · 将字限定与同案行为核对](条文补录8101.lean#L86) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 38 条 · 施行日](条文补录14401.lean#L42) |
| [鞍山市技术市场促进条例](原文/鞍山市技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 并列三项任务](条文补录1101.lean#L130) · [第 5 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 6 条 · 禁止行为](条文补录001.lean#L889) · [第 7 条 · 签署事项核对](条文补录3001.lean#L12) · [第 8 条 · 直接负责事项](条文补录801.lean#L191) · [第 9 条 · 报告报送要求](条文补录2401.lean#L37) · [第 10 条 · 义务](行为规范001.lean#L376) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 13 条 · 可选办理依据核对](条文补录6301.lean#L42) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 15 条 · 期限余量](数值规则.lean#L164) · [第 16 条 · 可选办理依据核对](条文补录6301.lean#L58) · [第 17 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 18 条 · 可选办理方式](条文补录3101.lean#L194) · [第 19 条 · 制定编制主体](条文补录2201.lean#L103) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 22 条 · 鼓励事项](条文补录1501.lean#L166) · [第 23 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 可选行为记录](条文补录9901.lean#L88) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 26 条 · 义务](行为规范001.lean#L380) · [第 27 条 · 同版引条前件](条文补录10201.lean#L66) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 30 条 · 施行日](条文补录14202.lean#L157) |
| [鞍山市文明行为促进条例](原文/鞍山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L407) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 义务](行为规范001.lean#L418) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 10 条 · 分项义务](条文补录301.lean#L423) · [第 11 条 · 分项义务](条文补录301.lean#L444) · [第 12 条 · 分项义务](条文补录301.lean#L472) · [第 13 条 · 分项义务](条文补录301.lean#L495) · [第 14 条 · 分项义务](条文补录301.lean#L520) · [第 15 条 · 分项义务](条文补录301.lean#L544) · [第 16 条 · 分项义务](条文补录301.lean#L564) · [第 17 条 · 分项义务](条文补录301.lean#L585) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 19 条 · 鼓励事项](条文补录1501.lean#L194) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 鼓励事项](条文补录1501.lean#L208) · [第 23 条 · 机构身份与应办事项记录](条文补录14803.lean#L46) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 31 条 · 义务](行为规范001.lean#L422) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L426) · [第 35 条 · 义务](行为规范001.lean#L430) · [第 36 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 39 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 41 条 · 办理依据核对](条文补录3801.lean#L96) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 43 条 · 可选委托、授权及邀请](条文补录3101.lean#L208) · [第 45 条 · 并列义务](条文补录401.lean#L470) · [第 46 条 · 会同办理](条文补录1201.lean#L299) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 50 条 · 施行日](条文补录001.lean#L944) |
| [鞍山市气象灾害防御条例](原文/鞍山市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L604) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 并列三项任务](条文补录1101.lean#L143) · [第 8 条 · 加强工作](条文补录1701.lean#L142) · [第 9 条 · 层级履行核对](条文补录4701.lean#L208) · [第 10 条 · 组织活动](条文补录1701.lean#L155) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 12 条 · 分项义务](条文补录301.lean#L622) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 14 条 · 制定文件](条文补录1601.lean#L285) · [第 15 条 · 并列义务](条文补录401.lean#L483) · [第 16 条 · 期限余量](数值规则.lean#L179) · [第 17 条 · 加强工作](条文补录1701.lean#L168) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 20 条 · 及时办理](条文补录1201.lean#L312) · [第 22 条 · 并列义务](条文补录401.lean#L496) · [第 23 条 · 及时办理](条文补录1201.lean#L325) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 组织活动](条文补录1701.lean#L181) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 27 条 · 义务与禁止](条文补录601.lean#L378) · [第 28 条 · 鼓励事项](条文补录1501.lean#L222) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 30 条 · 义务](行为规范001.lean#L437) · [第 31 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 32 条 · 罚款上限](条文补录101.lean#L294) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 35 条 · 施行日](条文补录001.lean#L957) |
| [鞍山市水土保持条例](原文/鞍山市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd) | 29 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L80) · [第 5 条 · 义务](行为规范001.lean#L84) · [第 6 条 · 办理管理主体](条文补录2201.lean#L116) · [第 7 条 · 职责分工事项](条文补录801.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L88) · [第 10 条 · 条件义务](条文补录401.lean#L509) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 14 条 · 数量上限](条文补录101.lean#L308) · [第 15 条 · 分项义务](条文补录301.lean#L645) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L96) · [第 19 条 · 义务](行为规范001.lean#L100) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 22 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L104) · [第 24 条 · 开展活动](条文补录1701.lean#L194) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 28 条 · 列举行为行政处分核对](条文补录3401.lean#L40) |
| [鞍山市生活垃圾分类管理条例](原文/鞍山市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 6 条 · 义务](行为规范001.lean#L459) · [第 7 条 · 直接负责事项](条文补录801.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L463) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 10 条 · 鼓励事项](条文补录1501.lean#L278) · [第 11 条 · 制定编制主体](条文补录2201.lean#L155) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 14 条 · 义务](行为规范001.lean#L467) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 禁止](行为规范001.lean#L471) · [第 17 条 · 并列两项任务](条文补录1101.lean#L195) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L535) · [第 20 条 · 义务与禁止](条文补录601.lean#L391) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 22 条 · 加强工作](条文补录1701.lean#L207) · [第 23 条 · 义务](行为规范001.lean#L475) · [第 24 条 · 义务](行为规范001.lean#L479) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L763) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 29 条 · 分项义务](条文补录301.lean#L783) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 31 条 · 分项义务](条文补录301.lean#L806) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 35 条 · 义务](行为规范001.lean#L483) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L221) · [第 38 条 · 罚款区间](数值规则.lean#L206) · [第 39 条 · 罚款区间](条文补录001.lean#L1018) · [第 40 条 · 罚款区间](条文补录001.lean#L1032) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 42 条 · 施行日](条文补录14202.lean#L185) |
| [鞍山市矿产资源保护条例](原文/鞍山市矿产资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 规定要求核对](条文补录1401.lean#L169) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 办理管理主体](条文补录2201.lean#L168) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 8 条 · 并列行为核对](条文补录2301.lean#L180) · [第 9 条 · 义务](行为规范001.lean#L490) · [第 10 条 · 分句条件义务](条文补录601.lean#L404) · [第 11 条 · 条件义务](条文补录401.lean#L548) · [第 12 条 · 条件义务](条文补录401.lean#L561) · [第 13 条 · 条件义务](条文补录401.lean#L574) · [第 14 条 · 期限余量](数值规则.lean#L219) · [第 16 条 · 义务](行为规范001.lean#L494) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 19 条 · 组织实施主体](条文补录2201.lean#L181) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 22 条 · 层级履行核对](条文补录4701.lean#L223) · [第 23 条 · 义务](行为规范001.lean#L498) · [第 24 条 · 义务](行为规范001.lean#L502) · [第 25 条 · 义务](行为规范001.lean#L506) · [第 26 条 · 并列三项任务](条文补录1101.lean#L208) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 28 条 · 组织实施主体](条文补录2201.lean#L194) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L54) · [第 30 条 · 法律法规转致](条文补录1001.lean#L247) · [第 31 条 · 施行日](条文补录14202.lean#L199) |
| [鞍山市矿山扬尘污染防治规定](原文/鞍山市矿山扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L842) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L524) · [第 7 条 · 义务](行为规范001.lean#L528) · [第 8 条 · 分句条件义务](条文补录601.lean#L430) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L532) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 14 条 · 施行日](条文补录001.lean#L1045) |
| [鞍山市社会治安综合治理条例](原文/鞍山市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6) | 24 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 5 条 · 义务](行为规范001.lean#L111) · [第 9 条 · 分项义务](条文补录301.lean#L859) · [第 10 条 · 分项义务](条文补录301.lean#L881) · [第 11 条 · 分项义务](条文补录301.lean#L906) · [第 15 条 · 义务](行为规范001.lean#L115) · [第 16 条 · 义务](行为规范001.lean#L119) · [第 18 条 · 逐年办理](条文补录1201.lean#L377) · [第 19 条 · 义务](行为规范001.lean#L123) |
| [鞍山市科学技术进步条例](原文/鞍山市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L926) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 并列两项任务](条文补录1101.lean#L221) · [第 6 条 · 层级履行核对](条文补录4701.lean#L238) · [第 7 条 · 并列五项任务](条文补录1101.lean#L234) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 10 条 · 组织活动](条文补录1701.lean#L233) · [第 11 条 · 支持职责核对](条文补录2801.lean#L156) · [第 12 条 · 层级履行核对](条文补录4701.lean#L253) · [第 13 条 · 义务](行为规范001.lean#L539) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L169) · [第 15 条 · 并列两项任务](条文补录1101.lean#L247) · [第 16 条 · 鼓励事项](条文补录1501.lean#L292) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 并列两项任务](条文补录1101.lean#L260) · [第 20 条 · 并列三项任务](条文补录1101.lean#L273) · [第 22 条 · 办理管理主体](条文补录2201.lean#L207) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 24 条 · 义务](行为规范001.lean#L543) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 27 条 · 并列四项任务](条文补录1101.lean#L286) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 30 条 · 义务](行为规范001.lean#L547) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 35 条 · 鼓励支持职责核对](条文补录2801.lean#L182) · [第 36 条 · 明示途径核对](条文补录2701.lean#L64) · [第 37 条 · 为字限定与同案行为核对](条文补录8101.lean#L116) · [第 38 条 · 并列义务](条文补录401.lean#L587) · [第 39 条 · 层级履行核对](条文补录4701.lean#L268) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 42 条 · 层级履行核对](条文补录4701.lean#L283) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 45 条 · 分项义务](条文补录301.lean#L942) · [第 46 条 · 普遍禁止](条文补录701.lean#L144) · [第 47 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 48 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 52 条 · 任一情形](条文补录001.lean#L1058) · [第 53 条 · 施行日](条文补录14202.lean#L227) |
| [鞍山市节约用水条例](原文/鞍山市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923) | 36 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L964) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L554) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范001.lean#L558) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 9 条 · 期限余量](数值规则.lean#L248) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 11 条 · 并列两项任务](条文补录1101.lean#L299) · [第 12 条 · 清单义务适用](条文补录2001.lean#L153) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 并列行为核对](条文补录2301.lean#L194) · [第 16 条 · 周期办理](条文补录1201.lean#L390) · [第 17 条 · 明示途径核对](条文补录2701.lean#L103) · [第 19 条 · 办理程度核对](条文补录2501.lean#L130) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 23 条 · 并列两项任务](条文补录1101.lean#L312) · [第 24 条 · 层级履行核对](条文补录4701.lean#L298) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 30 条 · 任一情形](条文补录001.lean#L1075) · [第 31 条 · 罚款区间](条文补录001.lean#L1091) · [第 32 条 · 罚款区间](条文补录001.lean#L1104) · [第 33 条 · 罚款区间](条文补录001.lean#L1117) · [第 34 条 · 罚款区间](条文补录001.lean#L1130) · [第 35 条 · 罚款区间](条文补录001.lean#L1143) · [第 36 条 · 施行日](条文补录14202.lean#L241) |
| [鞍山市节约能源条例](原文/鞍山市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L980) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 分句条件禁止](条文补录601.lean#L456) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 8 条 · 义务](行为规范001.lean#L565) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 10 条 · 义务](行为规范001.lean#L569) · [第 11 条 · 办理程度核对](条文补录2501.lean#L156) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 13 条 · 义务限定核对·所涉对象](条文补录10001.lean#L54) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 16 条 · 报告报送要求](条文补录2401.lean#L63) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 18 条 · 义务](行为规范001.lean#L573) · [第 19 条 · 义务](行为规范001.lean#L577) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 21 条 · 同版引条前件](条文补录10201.lean#L84) · [第 22 条 · 责令事项核对](条文补录2601.lean#L96) · [第 23 条 · 同版引条前件](条文补录10201.lean#L102) · [第 24 条 · 责令事项核对](条文补录2601.lean#L110) · [第 25 条 · 罚款区间](数值规则.lean#L265) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 30 条 · 施行日](条文补录14202.lean#L255) |
| [鞍山市预防和制止家庭暴力办法](原文/鞍山市预防和制止家庭暴力办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47) | 15 | [第 2 条 · 直接负责事项](条文补录801.lean#L356) · [第 3 条 · 并列义务](条文补录401.lean#L600) · [第 4 条 · 义务](行为规范001.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L134) · [第 7 条 · 义务](行为规范001.lean#L138) · [第 9 条 · 分句条件义务](条文补录601.lean#L469) · [第 10 条 · 义务](行为规范001.lean#L142) |
