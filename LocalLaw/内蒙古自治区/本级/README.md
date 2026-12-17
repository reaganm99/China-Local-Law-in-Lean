# 内蒙古自治区地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 196 件**　共归档 196 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 9,234 / 9,234 个可计条号，其中 9,040 条涉及具体规则，另有 194 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [内蒙古自治区专利促进与保护条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第三十五条　除当事人达成调解协议或者撤回行政裁决申请以外，管理专利工作的部门应当在规定期限内对专利侵权行为是否成立作出行政裁决。
> 专利侵权纠纷涉及实用新型或者外观设计专利的，管理专利工作的部门可以要求请求人出具由国家专利行政部门作出的专利权评价报告。
> 行政裁决的具体程序和要求，按照国家和自治区有关规定执行。

[第 35 条 · 第一款裁决义务 · 查看 Lean 形式化](内蒙古自治区专利促进与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款裁决义务。达成调解协议或者撤回行政裁决申请均排除本款规定的限期裁决义务。 -/
def timelyRuling (settled withdrawn : Bool) : Bool :=
  !settled && !withdrawn

theorem timelyRulingIff (settled withdrawn : Bool) :
    timelyRuling settled withdrawn = true ↔ settled = false ∧ withdrawn = false := by
  cases settled <;> cases withdrawn <;> decide

example : timelyRuling false false = true := by decide
example : timelyRuling true false = false ∧ timelyRuling false true = false := by decide
```

</details>

> 第四十六条　违反本条例规定的行为，《中华人民共和国专利法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 46 条 · 国家具体处罚规定的适用 · 查看 Lean 形式化](内蒙古自治区专利促进与保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家具体处罚规定的适用。违反本条例且国家有关法律、法规已作出具体处罚规定的，从其规定。 -/
def nationalRuleApplies (violatesLocalRegulation hasSpecificNationalPenalty : Bool) : Bool :=
  violatesLocalRegulation && hasSpecificNationalPenalty

theorem nationalRuleAppliesIff (violation specificPenalty : Bool) :
    nationalRuleApplies violation specificPenalty = true ↔
      violation = true ∧ specificPenalty = true := by
  cases violation <;> cases specificPenalty <;> decide

example : nationalRuleApplies true true = true := by decide
example : nationalRuleApplies true false = false ∧ nationalRuleApplies false true = false := by decide
```

</details>

### [内蒙古自治区中医药条例](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第十二条　旗县级以上人民政府应当为中医药事业的发展提供经费保障，实行事业费财政预算单列，并逐年增长；设立中医药专项经费，用于扶持中医药医疗、教育、科研和开发等重点建设项目。

[第 12 条 · 旗县级以上政府的财政保障 · 查看 Lean 形式化](内蒙古自治区中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上政府的财政保障。核对事业费预算单列、逐年增长，以及设立专项经费并用于扶持规定范围的重点建设项目。 -/
def fundingMeasures (separate : Bool) (previous current : Nat)
    (fundEstablished supportsKeyProjects : Bool) : Prop :=
  separate = true ∧ previous < current ∧ fundEstablished = true ∧ supportsKeyProjects = true

theorem fundingRequiresAnnualGrowth (separate : Bool) (previous current : Nat)
    (fundEstablished supportsKeyProjects : Bool) (noGrowth : current ≤ previous) :
    ¬ fundingMeasures separate previous current fundEstablished supportsKeyProjects := by
  intro funding
  exact (Nat.not_lt_of_ge noGrowth) funding.2.1

example : fundingMeasures true 100 101 true true := by unfold fundingMeasures; decide
example : ¬ fundingMeasures true 100 100 true true := by unfold fundingMeasures; decide
example : ¬ fundingMeasures true 100 101 true false := by unfold fundingMeasures; decide
```

</details>

> 第二十一条　中医药专项经费应当专款专用，不得挪用、截留，并接受财政、审计部门的监督。

[第 21 条 · 专项经费用途和监督 · 查看 Lean 形式化](内蒙古自治区中医药条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项经费用途和监督。专项经费应当专款专用，不得挪用或截留，并接受财政部门和审计部门的监督。 -/
def specialFundCompliance (dedicated diverted withheld fiscalOversight auditOversight : Bool) : Bool :=
  dedicated && !diverted && !withheld && fiscalOversight && auditOversight

theorem noComplianceWithoutAudit (dedicated diverted withheld fiscalOversight : Bool) :
    specialFundCompliance dedicated diverted withheld fiscalOversight false = false := by
  simp [specialFundCompliance]

example : specialFundCompliance true false false true true = true := by decide
example : specialFundCompliance true false false true false = false := by decide
example : specialFundCompliance true false true true true = false := by decide
```

</details>

### [内蒙古自治区中小企业促进条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2)

索引公布日 2019-09-26，施行日 2019-12-01。

> 第五条　中小企业应当依法经营，遵守法律、法规，遵循诚信原则，规范内部管理，提高经营管理水平；不得损害劳动者合法权益，不得损害社会公共利益。

[第 5 条 · 中小企业经营 · 查看 Lean 形式化](内蒙古自治区中小企业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小企业经营。分别检查守法、诚信、内部管理、管理水平提升以及两类不得损害的利益。 -/
def operationCompliant (lawful honest internalManagement improvement workerHarm publicHarm : Bool) : Bool :=
  lawful && honest && internalManagement && improvement && !workerHarm && !publicHarm

theorem workerRightsRequired (lawful honest managed improvement publicHarm : Bool) :
    operationCompliant lawful honest managed improvement true publicHarm = false := by
  simp [operationCompliant]

example : operationCompliant true true true true false false = true := by decide
example : operationCompliant true true true true false true = false := by decide
```

</details>

> 第五十四条　旗县级以上人民政府应当定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
> 旗县级以上人民政府应当向同级人民代表大会常务委员会报告中小企业促进工作情况。

[第 54 条 · 旗县级以上人民政府对中小企业促进工作的监督 · 查看 Lean 形式化](内蒙古自治区中小企业促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上人民政府对中小企业促进工作的监督。定期组织监督检查并向同级人大常委会报告。发现违法行为时还需及时纠正，并依法处分直接负责的主管人员及其他直接责任人员。 -/
def oversightCompliant (regularInspection report violation corrected supervisorsDisciplined othersDisciplined : Bool) : Bool :=
  regularInspection && report && (!violation || (corrected && supervisorsDisciplined && othersDisciplined))

theorem violationRequiresCorrection (regular report supervisors others : Bool) :
    oversightCompliant regular report true false supervisors others = false := by
  simp [oversightCompliant]

example : oversightCompliant true true false false false false = true := by decide
example : oversightCompliant true true true true true false = false := by decide
```

</details>

### [内蒙古自治区义务植树条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1)

索引公布日 2009-11-27。

> 第十一条　适龄公民每人每年应当义务植树三至五棵，或者义务完成相当于一至二个劳动日的与义务植树相关的活动。
> 铁路、公路、水利等部门除完成国家法律、法规规定的植树造林生产任务外，还应当承担旗县级以上人民政府绿化委员会办公室下达的义务植树任务。

[第 11 条 · 适龄公民年度义务的数量标准 · 查看 Lean 形式化](内蒙古自治区义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适龄公民年度义务的数量标准。植树三至五棵或者参加相当于一至二个劳动日的相关活动 -/
def AnnualQuota (trees days : Nat) : Prop :=
  (3 ≤ trees ∧ trees ≤ 5) ∨ (1 ≤ days ∧ days ≤ 2)

theorem plantingRangeSuffices {trees days : Nat} (lower : 3 ≤ trees)
    (upper : trees ≤ 5) : AnnualQuota trees days := Or.inl ⟨lower, upper⟩

example : AnnualQuota 2 1 := by unfold AnnualQuota; decide
example : ¬ AnnualQuota 6 3 := by unfold AnnualQuota; decide
```

</details>

> 第十五条　义务植树的组织实施单位应当因地制宜，科学组织植树。旗县级人民政府绿化委员会办公室对参加义务植树的单位和个人进行技术指导。
> 参加义务植树的单位和个人，应当严格按照造林技术规程栽植树木，确保造林成活率。成活率未达到造林技术规程要求的，由承担义务植树任务的单位和个人进行补植。

[第 15 条 · 参加义务植树的单位和个人 · 查看 Lean 形式化](内蒙古自治区义务植树条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参加义务植树的单位和个人。成活率未达到造林技术规程要求时负责补植 -/
def ReplantingRequired (assigned : Bool) (survival standard : Nat) : Prop :=
  assigned = true ∧ survival < standard

theorem shortfallRequiresReplanting {survival standard : Nat}
    (shortfall : survival < standard) : ReplantingRequired true survival standard :=
  ⟨rfl, shortfall⟩

example : ReplantingRequired true 79 80 := by unfold ReplantingRequired; decide
example : ¬ ReplantingRequired true 80 80 := by unfold ReplantingRequired; decide
```

</details>

### [内蒙古自治区乌兰牧骑条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8)

索引公布日 2025-05-29，施行日 2025-07-01。

> 第五条　乌兰牧骑应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持为人民服务、为社会主义服务的方针，坚定文化自信，以社会主义核心价值观为引领，以铸牢中华民族共同体意识为工作主线，发扬深入基层、艰苦奋斗、守望相助、甘于奉献的优良传统，推进中华文化传承和创新。

[第 5 条 · 乌兰牧骑工作要求 · 查看 Lean 形式化](内蒙古自治区乌兰牧骑条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乌兰牧骑工作要求。同时坚持为人民服务、为社会主义服务的方针 -/
def ServicePolicy (servesPeople servesSocialism : Prop) : Prop :=
  servesPeople ∧ servesSocialism

theorem servicePolicyRequiresBoth {servesPeople servesSocialism : Prop}
    (h : ServicePolicy servesPeople servesSocialism) :
    servesPeople ∧ servesSocialism :=
  h

example : ServicePolicy True True := ⟨trivial, trivial⟩
example : ¬ ServicePolicy True False := fun h => h.2
```

</details>

> 第十一条　乌兰牧骑应当以深入农村牧区、边远地区、基层单位、驻区部队演出为主，每年最低演出场次由旗县级以上人民政府文化行政主管部门结合乌兰牧骑服务能力和范围确定。

[第 11 条 · 乌兰牧骑年度演出场次 · 查看 Lean 形式化](内蒙古自治区乌兰牧骑条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乌兰牧骑年度演出场次。旗县级以上人民政府文化行政主管部门结合服务能力和范围确定年度最低场次 -/
def AnnualPerformanceMinimumMet (performances minimum : Nat) : Prop :=
  minimum ≤ performances

theorem belowMinimumFails {performances minimum : Nat}
    (h : performances < minimum) : ¬ AnnualPerformanceMinimumMet performances minimum :=
  Nat.not_le_of_gt h

example : AnnualPerformanceMinimumMet 40 40 := by unfold AnnualPerformanceMinimumMet; decide
example : ¬ AnnualPerformanceMinimumMet 39 40 := by unfold AnnualPerformanceMinimumMet; decide
```

</details>

### [内蒙古自治区乌海市及周边地区大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第十七条　矿山企业进行爆破、土石方剥离、装卸车等作业时，应当采取洒水、喷淋等抑尘措施。

[第 17 条 · 矿山土石方剥离和装卸车作业 · 查看 Lean 形式化](内蒙古自治区乌海市及周边地区大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山土石方剥离和装卸车作业。矿山企业进行所列作业时应采取抑尘措施，洒水、喷淋是例示。 -/
def dustControlRequired (mineEnterprise stripping loading : Bool) : Bool :=
  mineEnterprise && (stripping || loading)

def dustControlMet (watering spraying otherDustControl : Bool) : Bool :=
  watering || spraying || otherDustControl

theorem mineDustControlAlternatives (watering spraying otherDustControl : Bool) :
    dustControlMet watering spraying otherDustControl = true ↔
      watering = true ∨ spraying = true ∨ otherDustControl = true := by
  simp [dustControlMet, Bool.or_eq_true, or_assoc]

example : dustControlRequired true false true && dustControlMet false true false = true := by decide
example : dustControlRequired true true false && dustControlMet false false false = false := by decide
```

</details>

> 第二十八条　自治区人民政府生态环境主管部门应当根据乌海市及周边地区空气质量状况和污染特征，牵头组织编制区域性生态保护红线、环境质量底线、资源利用上线、生态环境准入清单和大气污染联防联控联治规划，统筹考虑区域环境承载力、排污总量、社会经济发展现状、城市间或者开发区对城市相互影响等因素，科学确定区域环境质量改善目标、明确协同控制目标，优化区域经济布局，促进区域大气环境质量改善。

[第 28 条 · 区域性规划编制时列举的统筹因素 · 查看 Lean 形式化](内蒙古自治区乌海市及周边地区大气污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域性规划编制时列举的统筹因素。条文列举区域环境承载力、排污总量、社会经济发展现状及城市间或者开发区对城市相互影响。 -/
def listedRegionalFactors
    (capacity emissions development cityEffects developmentZoneEffects : Bool) : Bool :=
  capacity && emissions && development && (cityEffects || developmentZoneEffects)

theorem regionalFactorsIncludeCrossBoundaryEffects
    (capacity emissions development cityEffects developmentZoneEffects : Bool)
    (checked : listedRegionalFactors capacity emissions development cityEffects developmentZoneEffects = true) :
    cityEffects = true ∨ developmentZoneEffects = true := by
  simp [listedRegionalFactors, Bool.and_eq_true, Bool.or_eq_true] at checked
  exact checked.2

example : listedRegionalFactors true true true false true = true := by decide
example : listedRegionalFactors true false true true false = false := by decide
```

</details>

### [内蒙古自治区人口与计划生育条例](https://wjw.nmg.gov.cn/ztlm/dqzt/fzjs/flfg/dfflfg/202606/t20260602_2911192.html)

2022年1月7日第六次修正。

> 第三十条　依法办理结婚登记的夫妻增加婚假十五日；符合本条例规定生育子女的夫妻，女方除享受国家规定的产假外，生育第一、二个子女的增加产假六十日，生育第三个子女的增加产假九十日，并给予男方护理假二十五日；符合本条例规定生育子女的夫妻，在子女三周岁以前，每年给予双方各十日育儿假。
> 休假期间的工资、奖金、福利等待遇不变。

[第 30 条 · 第一款（增加产假） · 查看 Lean 形式化](内蒙古自治区人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def extraDays (ordinal : Nat) : Option Nat :=
  if ordinal = 1 ∨ ordinal = 2 then some 60
  else if ordinal = 3 then some 90
  else none

theorem ninety_iff (ordinal : Nat) :
    extraDays ordinal = some 90 ↔ ordinal = 3 := by
  unfold extraDays
  split
  · simp <;> omega
  · split <;> simp <;> omega

example : extraDays 2 = some 60 ∧ extraDays 3 = some 90 := by decide
example : extraDays 4 = none := by decide
```

</details>

### [内蒙古自治区人工影响天气管理条例](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第三十一条　实施人工影响天气作业的指挥车辆和作业车辆应当在公安机关交通管理部门办理备案，统一张贴标志。公安机关交通管理部门应当按照防灾减灾应急车辆管理的有关规定保障其通行。

[第 31 条 · 指挥与作业车辆的备案及标志 · 查看 Lean 形式化](内蒙古自治区人工影响天气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指挥与作业车辆的备案及标志。指挥车辆和作业车辆都应向公安机关交通管理部门备案并统一张贴标志。 -/
inductive VehicleRole where
  | command
  | operation
  | other

def vehicleAdministrativeRequirementsMet
    (role : VehicleRole) (filed marked : Bool) : Bool :=
  match role with
  | .command | .operation => filed && marked
  | .other => true

theorem commandVehicleFilingAloneInsufficient :
    vehicleAdministrativeRequirementsMet .command true false = false := rfl

example : vehicleAdministrativeRequirementsMet .operation true true = true := rfl
example : vehicleAdministrativeRequirementsMet .operation false true = false := rfl
```

</details>

### [内蒙古自治区人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第三十四条　按照“统一领导、分级管理”的原则，各地可在统筹盘活本地区事业编制的基础上，设立人才编制，专门用于引进高层次急需紧缺人才。

[第 34 条 · 设立人才编制及专门用途 · 查看 Lean 形式化](内蒙古自治区人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立人才编制及专门用途。各地按照统一领导、分级管理原则，在统筹盘活本地区事业编制的基础上，可以设立专门用于引进高层次急需紧缺人才的人才编制 -/
def dedicatedTalentPostsAuthorized
    (unifiedLeadership tieredManagement existingPostsCoordinated
      recruitment highLevel urgentlyNeededAndScarce : Bool) : Prop :=
  unifiedLeadership = true ∧ tieredManagement = true ∧ existingPostsCoordinated = true ∧
    recruitment = true ∧ highLevel = true ∧ urgentlyNeededAndScarce = true

theorem dedicatedTalentPosts_onlyForQualifyingRecruitment
    {unifiedLeadership tieredManagement existingPostsCoordinated
      recruitment highLevel urgentlyNeededAndScarce : Bool}
    (authorized : dedicatedTalentPostsAuthorized unifiedLeadership tieredManagement
      existingPostsCoordinated recruitment highLevel urgentlyNeededAndScarce) :
    recruitment = true ∧ highLevel = true ∧ urgentlyNeededAndScarce = true :=
  authorized.2.2.2

example : dedicatedTalentPostsAuthorized true true true true true true := by
  unfold dedicatedTalentPostsAuthorized
  decide
example : ¬ dedicatedTalentPostsAuthorized true true false true true true := by
  unfold dedicatedTalentPostsAuthorized
  decide
example : ¬ dedicatedTalentPostsAuthorized true true true true true false := by
  unfold dedicatedTalentPostsAuthorized
  decide
```

</details>

> 第五十六条　旗县级以上人民政府应当配齐配强人才工作力量，人力资源社会保障、教育、科学技术、卫生健康、农牧、工业和信息化等重点领域主管部门应当配备专职人才工作人员，提高服务保障能力，做好重大政策落实、重要工作推进、重点人才服务等工作。

[第 56 条 · 政府和重点领域主管部门的人才工作人员配置职责 · 查看 Lean 形式化](内蒙古自治区人才发展促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府和重点领域主管部门的人才工作人员配置职责。旗县级以上人民政府应当配齐配强人才工作力量，重点领域主管部门应当配备专职人才工作人员 -/
def talentStaffingCompliant
    (governmentAtOrAboveBannerCounty priorityFieldAuthority
      adequateTalentWorkforce fullTimeTalentStaff : Bool) : Prop :=
  (governmentAtOrAboveBannerCounty = true → adequateTalentWorkforce = true) ∧
    (priorityFieldAuthority = true → fullTimeTalentStaff = true)

theorem talentStaffingRequiresBothDuties
    {governmentAtOrAboveBannerCounty priorityFieldAuthority
      adequateTalentWorkforce fullTimeTalentStaff : Bool}
    (compliant : talentStaffingCompliant governmentAtOrAboveBannerCounty
      priorityFieldAuthority adequateTalentWorkforce fullTimeTalentStaff)
    (governmentCovered : governmentAtOrAboveBannerCounty = true)
    (departmentCovered : priorityFieldAuthority = true) :
    adequateTalentWorkforce = true ∧ fullTimeTalentStaff = true :=
  ⟨compliant.1 governmentCovered, compliant.2 departmentCovered⟩

example : talentStaffingCompliant true true true true := by
  unfold talentStaffingCompliant
  decide
example : ¬ talentStaffingCompliant true true true false := by
  unfold talentStaffingCompliant
  decide
example : ¬ talentStaffingCompliant true false false false := by
  unfold talentStaffingCompliant
  decide
```

</details>

### [内蒙古自治区人民代表大会代表建议、批评和意见处理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f)

索引公布日 2026-09-19，施行日 2026-09-19。

> 第十一条　代表应当坚持实事求是，坚持问题导向，发挥专业特长，认真梳理人民群众反映的共性、普遍性问题，注重从法律法规、制度、政策层面研究提出建议、批评和意见；可以通过视察、调研、联系选举单位和人民群众等多种形式发现问题，提出建议、批评和意见。
> 代表建议、批评和意见应当一事一议，明确具体，注重反映实际情况和问题。

[第 11 条 · 代表建议、批评和意见的内容要求 · 查看 Lean 形式化](内蒙古自治区人民代表大会代表建议、批评和意见处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的内容要求。应当一事一议、明确具体并注重反映实际情况和问题。 -/
def contentCompliant (issues : Nat) (specific reflectsReality : Bool) : Bool :=
  (issues == 1) && specific && reflectsReality

theorem oneIssueWhenContentCompliant (issues : Nat) (specific reflectsReality : Bool)
    (h : contentCompliant issues specific reflectsReality = true) :
    issues = 1 ∧ specific = true := by
  unfold contentCompliant at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

example : contentCompliant 1 true true = true := by decide
example : contentCompliant 2 true true = false := by decide
example : contentCompliant 1 true false = false := by decide
```

</details>

> 第三十八条　自治区人民代表大会常务委员会举行会议，专门委员会和常务委员会办事机构、工作机构组织有关会议，应当根据会议议程，邀请部分提出相关建议、批评和意见的代表列席或者参加。

[第 38 条 · 有关会议根据议程邀请代表 · 查看 Lean 形式化](内蒙古自治区人民代表大会代表建议、批评和意见处理办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关会议根据议程邀请代表。常务委员会会议及所列机构组织的有关会议，根据议程从提出相关意见的代表中邀请部分代表。 -/
inductive MeetingOrganizer where
  | standingCommittee
  | specialCommittee
  | standingCommitteeOffice
  | standingCommitteeWorkingBody
  | other

def withinMeetingScope : MeetingOrganizer → Bool
  | .other => false
  | _ => true

def eligibleForInvitation (organizer : MeetingOrganizer) (agendaRelated raisedRelevant : Bool) : Bool :=
  withinMeetingScope organizer && agendaRelated && raisedRelevant

theorem invitableRaisedRelevantProposal (organizer : MeetingOrganizer) (agendaRelated raisedRelevant : Bool)
    (h : eligibleForInvitation organizer agendaRelated raisedRelevant = true) :
    agendaRelated = true ∧ raisedRelevant = true := by
  unfold eligibleForInvitation at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : eligibleForInvitation .specialCommittee true true = true := by decide
example : eligibleForInvitation .other true true = false := by decide
example : eligibleForInvitation .standingCommittee true false = false := by decide
```

</details>

### [内蒙古自治区人民代表大会代表视察办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb)

索引公布日 2010-09-21。

> 第五条　代表视察的主要内容：
> (一)宪法、法律、法规的实施和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会的决议、决定的执行情况；
> (二)自治区国民经济和社会发展计划、财政预算的执行情况；
> (三)自治区人民代表大会及其常务委员会会议议题涉及的事项；
> (四)代表议案，代表建议、批评和意见的办理情况；
> (五)各族人民群众普遍关心的重大问题；
> (六)自治区人民代表大会及其常务委员会职权范围内的其他事项。

[第 5 条 · 代表视察的主要内容 · 查看 Lean 形式化](内蒙古自治区人民代表大会代表视察办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表视察的主要内容。按条文列举的事项识别视察主要内容，其他事项须属于自治区人大及其常委会职权范围 -/
inductive InspectionTopic where
  | legalImplementation | resolutionExecution | planOrBudgetExecution
  | assemblyAgenda | proposalOrSuggestionHandling | broadPublicConcern | other

def principalInspectionTopic (topic : InspectionTopic) (withinRemit : Bool) : Bool :=
  match topic with
  | .other => withinRemit
  | _ => true

theorem otherTopicsRequireRemit (withinRemit : Bool) :
    principalInspectionTopic .broadPublicConcern withinRemit = true ∧
    (principalInspectionTopic .other withinRemit = true → withinRemit = true) := by
  exact ⟨rfl, fun h => h⟩

example : principalInspectionTopic .other true = true := rfl
example : principalInspectionTopic .other false = false := rfl
```

</details>

> 第七条　代表持证视察，一般应当在其工作或者居住地就近就地进行。视察的对象、时间和地点，由代表自行确定。
> 根据代表的要求，自治区各级人民代表大会常务委员会或者盟工作委员会可以联系安排代表持证视察。

[第 7 条 · 代表持证视察的地点及联系安排 · 查看 Lean 形式化](内蒙古自治区人民代表大会代表视察办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表持证视察的地点及联系安排。一般应就工作地或居住地就近就地视察，目标、时间和地点由代表自行确定，法定机关可依代表要求联系安排 -/
inductive ArrangingOffice where
  | localStandingCommittee | leagueWorkingCommittee | other

def mayArrangeInspection (requested : Bool) (office : ArrangingOffice) : Bool :=
  match office with
  | .localStandingCommittee | .leagueWorkingCommittee => requested
  | .other => false

def followsOrdinaryLocationRule (nearWork nearHome : Bool) : Bool :=
  nearWork || nearHome

def representativeMakesDecisions (object time place : Bool) : Bool :=
  object && time && place

def arrangedInspectionObservesChoice (requested : Bool) (office : ArrangingOffice)
    (object time place : Bool) : Bool :=
  mayArrangeInspection requested office && representativeMakesDecisions object time place

theorem arrangementPreservesChoice (requested : Bool) (office : ArrangingOffice)
    (object time : Bool) :
    arrangedInspectionObservesChoice requested office object time false = false := by
  simp [arrangedInspectionObservesChoice, representativeMakesDecisions]

example : arrangedInspectionObservesChoice true .leagueWorkingCommittee true true true = true ∧
    followsOrdinaryLocationRule false true = true := ⟨rfl, rfl⟩
example : mayArrangeInspection false .localStandingCommittee = false ∧
    representativeMakesDecisions true true false = false := ⟨rfl, rfl⟩
```

</details>

### [内蒙古自治区人民代表大会代表议案处理办法](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef)

索引公布日 2026-09-19，施行日 2026-09-19。

> 第八条　代表议案应当有案由、案据和方案。案由应当明确清楚，案据应当充分合理，方案应当具体可行。
> 制定、修改地方性法规和自治条例、单行条例的议案，应当附法规草案文本或者说明立法的主要内容和法律依据。

[第 8 条 · 第八条议案材料 · 查看 Lean 形式化](内蒙古自治区人民代表大会代表议案处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条议案材料。议案一般材料须合格，制定或修改法规另附草案文本或说明主要内容与法律依据 -/
def proposalMaterialsMeetArticle8
    (clearCause sufficientGrounds feasiblePlan draftsOrAmends hasDraft
      explainsMainContent explainsLegalBasis : Bool) : Bool :=
  clearCause && sufficientGrounds && feasiblePlan &&
    (!draftsOrAmends || hasDraft || (explainsMainContent && explainsLegalBasis))

theorem draftingProposalWithoutDraftNeedsBothExplanations
    (clearCause sufficientGrounds feasiblePlan explainsMainContent explainsLegalBasis : Bool)
    (h : proposalMaterialsMeetArticle8 clearCause sufficientGrounds feasiblePlan
      true false explainsMainContent explainsLegalBasis = true) :
    explainsMainContent = true ∧ explainsLegalBasis = true := by
  cases explainsMainContent <;> cases explainsLegalBasis <;>
    simp_all [proposalMaterialsMeetArticle8, Bool.and_assoc]

example : proposalMaterialsMeetArticle8 true true true true false true true = true := by decide
example : proposalMaterialsMeetArticle8 true true true true false true false = false := by decide
```

</details>

> 第二十三条　列入会议议程的代表议案，在审议中有重大问题需要进一步研究的，由大会主席团提出，经大会全体会议决定，可以授权自治区人民代表大会常务委员会在大会闭会期间审议决定，并报自治区人民代表大会下一次会议备案或者提请自治区人民代表大会下一次会议审议。

[第 23 条 · 第二十三条闭会期间授权 · 查看 Lean 形式化](内蒙古自治区人民代表大会代表议案处理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条闭会期间授权。已列入议程并需进一步研究重大问题的议案，由主席团提出并经全体会议决定后可以授权闭会期间审议决定 -/
def article23DelegationAvailable
    (onAgenda majorIssueNeedsStudy presidiumProposes plenaryDecides : Bool) : Bool :=
  onAgenda && majorIssueNeedsStudy && presidiumProposes && plenaryDecides

theorem delegationRequiresBothAssemblySteps
    (a m p d : Bool) (h : article23DelegationAvailable a m p d = true) :
    p = true ∧ d = true := by
  cases p <;> cases d <;> simp_all [article23DelegationAvailable]

example : article23DelegationAvailable true true true true = true := by decide
example : article23DelegationAvailable true true true false = false := by decide
```

</details>

### [内蒙古自治区人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7)

索引公布日 2024-02-02，施行日 2024-02-04。

> 第四十四条　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。

[第 44 条 · 地方性法规案暂不付表决 · 查看 Lean 形式化](内蒙古自治区人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案暂不付表决。经第二次或者第三次审议后仍有重大问题需进一步研究的，主任会议决定后可暂不付表决，交法定机构进一步研究 -/
def article44MayDefer (readings : Nat) (majorIssueNeedsStudy directorsDecided : Bool) : Bool :=
  (readings == 2 || readings == 3) && majorIssueNeedsStudy && directorsDecided

theorem article44_requires_directors_decision (readings : Nat) (majorIssueNeedsStudy : Bool) :
    article44MayDefer readings majorIssueNeedsStudy false = false := by
  simp [article44MayDefer]

example : article44MayDefer 3 true true = true := by decide
example : article44MayDefer 1 true true = false := by decide
example : article44MayDefer 2 false true = false := by decide
```

</details>

> 第五十七条　常务委员会对报请批准的地方性法规、自治条例和单行条例，一般经一次会议审查后交付表决；必要时，也可以经两次会议审查后交付表决。

[第 57 条 · 报请批准法规的表决前审查 · 查看 Lean 形式化](内蒙古自治区人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报请批准法规的表决前审查。一般经一次会议审查后交付表决，必要时可经两次会议审查后交付表决 -/
def article57ReviewBeforeVote (reviews : Nat) (additionalReviewNecessary : Bool) : Bool :=
  (reviews == 1) || ((reviews == 2) && additionalReviewNecessary)

theorem article57_second_review_requires_necessity (necessary : Bool) :
    article57ReviewBeforeVote 2 necessary = necessary := by
  simp [article57ReviewBeforeVote]

example : article57ReviewBeforeVote 1 false = true := by decide
example : article57ReviewBeforeVote 2 true = true := by decide
example : article57ReviewBeforeVote 2 false = false := by decide
example : article57ReviewBeforeVote 3 true = false := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会任免工作办法](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2)

索引公布日 2025-09-30，施行日 2025-11-01。

> 第二十五条　撤职案应当写明撤职的对象和理由，并提供有关的材料。
> 撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
> 撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。

[第 25 条 · 撤职案的表决方式及通过票数 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤职案的表决方式及通过票数。表决采用无记名投票，赞成票应超过全体组成人员人数的一半。 -/
def removalVotePasses (secretBallot : Bool) (votesFor totalMembers : Nat) : Bool :=
  secretBallot && decide (totalMembers < 2 * votesFor)

theorem halfOfAllMembersDoesNotPassRemoval (votesFor : Nat) :
    removalVotePasses true votesFor (2 * votesFor) = false := by
  simp [removalVotePasses]

example : removalVotePasses true 6 10 = true := by decide
example : removalVotePasses false 6 10 = false := by decide
```

</details>

> 第三十一条　提请常务委员会任命的国家机关工作人员，在两次常务委员会会议上均未获通过的，不得再提请任命同一职务。

[第 31 条 · 同一职务的再次提请 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一职务的再次提请。国家机关工作人员的任命案在两次常委会会议上均未获通过后，禁止再提请任命同一职务。失败次数仅统计有关任命案在常委会会议上未获通过的次数。 -/
def renominationBarred (failures : Nat) (samePosition : Bool) : Bool :=
  decide (2 ≤ failures) && samePosition

theorem twoFailuresBarSamePosition (samePosition : Bool) :
    renominationBarred 2 samePosition = samePosition := by rfl

example : renominationBarred 2 true = true := by decide
example : renominationBarred 1 true = false := by decide
```

</details>

> 第三十七条　新的一届自治区人民政府领导人员依法选举产生后，自治区主席应当在两个月内提请常务委员会决定任命自治区人民政府秘书长、厅长、委员会主任等政府组成人员。凡未提请重新任命的人员，其职务自行终止，不再办理免职手续。

[第 37 条 · 新一届自治区政府领导人员依法选举产生后的提请 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新一届自治区政府领导人员依法选举产生后的提请。在该条适用的换届情形下，用自依法选举产生起的月数检查政府组成人员的提请日期，并对未提请重新任命者标记职务自行终止及无须办理免职手续。 -/
def newGovernmentNominationTimely (monthsElapsed : Nat) : Bool :=
  decide (monthsElapsed ≤ 2)

def originalOfficeEndsWithoutRemoval (renominated : Bool) : Bool :=
  !renominated

theorem noRenominationEndsOfficeWithoutRemoval :
    originalOfficeEndsWithoutRemoval false = true := by rfl

example : newGovernmentNominationTimely 2 = true := by decide
example : newGovernmentNominationTimely 3 = false := by decide
example : originalOfficeEndsWithoutRemoval true = false := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十六条　常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止。

[第 16 条 · 主任职务代理 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任职务代理。主任因健康不能工作或者缺位时，由常务委员会从副主任中推选一人；主任恢复健康或者选出新主任时，代理结束。 -/
def actingChairContinues (unableForHealth vacant electedByCommittee isDeputy
    recovered newChairElected : Bool) : Bool :=
  (unableForHealth || vacant) && electedByCommittee && isDeputy &&
    !recovered && !newChairElected

theorem actingChairEndsOnRecovery (vacant electedByCommittee isDeputy newChairElected : Bool) :
    actingChairContinues true vacant electedByCommittee isDeputy true newChairElected = false := by
  simp [actingChairContinues]

example : actingChairContinues false true true true false false = true := by decide
example : actingChairContinues true false true false false false = false := by decide
example : actingChairContinues false true true true false true = false := by decide
```

</details>

> 第二十一条　常务委员会设立代表资格审查委员会。
> 代表资格审查委员会的主任委员、副主任委员和委员的人选，由常务委员会主任会议在常务委员会组成人员中提名，常务委员会会议通过。
> 代表资格审查委员会审查代表的选举是否符合法律规定。

[第 21 条 · 代表资格审查委员会人选产生 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会工作条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表资格审查委员会人选产生。由常务委员会主任会议在常务委员会组成人员中提名，并由常务委员会会议通过。 -/
def credentialsCandidateSelected (standingCommitteeMember nominatedByChairs
    approvedByCommittee : Bool) : Bool :=
  standingCommitteeMember && nominatedByChairs && approvedByCommittee

theorem outsideNomineeIneligible :
    credentialsCandidateSelected false true true = false := by decide

example : credentialsCandidateSelected true true true = true := by decide
example : credentialsCandidateSelected true true false = false := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第四条　盟工作委员会由主任、副主任和委员组成。
> 盟工作委员会的主任、副主任和委员由自治区人民代表大会常务委员会任免。
> 盟工作委员会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务。

[第 4 条 · 盟工作委员会组成人员任职限制 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盟工作委员会组成人员任职限制。组成人员不得兼任行政、监察、审判或检察机关职务 -/
def memberOfficeCompatibility (administrative supervisory judicial procuratorial : Bool) :
    Bool :=
  !(administrative || supervisory || judicial || procuratorial)

theorem supervision_office_is_incompatible (administrative judicial procuratorial : Bool) :
    memberOfficeCompatibility administrative true judicial procuratorial = false := by
  simp [memberOfficeCompatibility]

example : memberOfficeCompatibility false false false false = true := by decide
example : memberOfficeCompatibility false false true false = false := by decide
```

</details>

> 第七条　盟工作委员会按照自治区人民代表大会常务委员会的工作计划和部署，结合本盟的具体情况，开展工作。
> 盟工作委员会每年至少向自治区人民代表大会常务委员会或者常务委员会主任会议汇报一次工作。

[第 7 条 · 盟工作委员会年度汇报 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盟工作委员会年度汇报。每年至少向自治区人大常委会或其主任会议汇报一次 -/
def annualReportsSufficient (standingCommittee directorsMeeting : Nat) : Bool :=
  1 ≤ standingCommittee + directorsMeeting

theorem directors_meeting_report_when_no_standing_committee_report (directorsMeeting : Nat)
    (h : annualReportsSufficient 0 directorsMeeting = true) : 1 ≤ directorsMeeting := by
  simpa [annualReportsSufficient] using h

example : annualReportsSufficient 0 1 = true := by decide
example : annualReportsSufficient 0 0 = false := by decide
```

</details>

> 第十一条　盟工作委员会会议由主任召集，主任也可以委托副主任召集。盟工作委员会会议一般每季度至少召开一次。
> 属于盟工作委员会职责范围内的重大问题，由盟工作委员会会议讨论决定。

[第 11 条 · 盟工作委员会会议召集及通常频次 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盟工作委员会会议召集及通常频次。主任可直接召集或委托副主任召集，通常每季至少召开一次 -/
def quarterlyMeetingOrdinaryRequirements (directorConvenes deputyConvenes
    delegated : Bool) (meetings : Nat) : Bool :=
  (directorConvenes || (deputyConvenes && delegated)) && (1 ≤ meetings)

theorem meeting_count_does_not_replace_authorized_convocation (meetings : Nat) :
    quarterlyMeetingOrdinaryRequirements false true false meetings = false := by
  simp [quarterlyMeetingOrdinaryRequirements]

example : quarterlyMeetingOrdinaryRequirements false true true 1 = true := by decide
example : quarterlyMeetingOrdinaryRequirements true false false 0 = false := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第十一条　自治区人民政府提出的有关重大事项的议案或者报告，自治区监察委员会、高级人民法院、人民检察院提出的有关重大事项的报告，应当在自治区人民代表大会常务委员会会议举行的三十日前报送，因特殊情况需要临时报告的除外。

[第 11 条 · 重大事项议案或报告报送 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案或报告报送。区政府议案或报告及其他列举机关报告适用会前三十日要求，特殊情况临时报告例外。 -/
inductive Submitter where
  | government | supervision | court | procuratorate | other

def coveredSubmission (submitter : Submitter) (isReport : Bool) : Bool :=
  match submitter with
  | .government => true
  | .supervision | .court | .procuratorate => isReport
  | .other => false

def lateMajorSubmission (submitter : Submitter) (isReport specialTemporary : Bool)
    (daysBefore : Nat) : Bool :=
  coveredSubmission submitter isReport && !(isReport && specialTemporary) && decide (daysBefore < 30)

theorem temporaryReportException (submitter : Submitter) (daysBefore : Nat) :
    lateMajorSubmission submitter true true daysBefore = false := by
  simp [lateMajorSubmission]

example : lateMajorSubmission .court true false 29 = true := by decide
example : lateMajorSubmission .government false false 30 = false := by decide
example : lateMajorSubmission .supervision false false 29 = false := by decide
```

</details>

> 第二十条　依照法律和本规定应当由自治区人民代表大会常务委员会作出决定的重大事项，有关国家机关越权作出决定的，自治区人民代表大会常务委员会应当依法予以纠正或者撤销。
> 依照本规定应当向自治区人民代表大会常务委员会报告的重大事项，有关国家机关未按要求报告的，应当作出说明，并限期报告。

[第 20 条 · 重大事项越权决定及未按要求报告 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项越权决定及未按要求报告。越权决定触发纠正或撤销，未按要求报告触发说明及限期报告。 -/
def majorDecisionResponseSatisfied (reserved exceeded corrected revoked : Bool) : Bool :=
  !(reserved && exceeded) || corrected || revoked

def majorReportResponseSatisfied (required missed explained reportedWithinDeadline : Bool) : Bool :=
  !(required && missed) || (explained && reportedWithinDeadline)

theorem unauthorizedDecisionResponse (corrected revoked : Bool) :
    majorDecisionResponseSatisfied true true corrected revoked = (corrected || revoked) := rfl

example : majorDecisionResponseSatisfied true true false true = true := by decide
example : majorDecisionResponseSatisfied true true false false = false := by decide
example : majorReportResponseSatisfied true true true false = false := by decide
example : majorReportResponseSatisfied true true true true = true := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
> 常务委员会举行会议的时候，常务委员会组成人员应当出席会议；因病或者其他特殊原因不能出席的，通过常委会办公厅向常务委员会主任书面请假。
> 常务委员会办公厅应当向常务委员会主任报告常务委员会组成人员出席会议的情况和缺席的原因。
> 遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。

[第 6 条 · 常委会会议出席人数门槛 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议出席人数门槛。出席人数须超过全体组成人员的一半。 -/
def hasQuorum (members present : Nat) : Bool :=
  decide (members < 2 * present)

theorem exact_half_fails_quorum (present : Nat) :
    hasQuorum (2 * present) present = false := by
  simp [hasQuorum]

example : hasQuorum 10 6 = true := by decide
example : hasQuorum 10 5 = false := by decide
```

</details>

> 第十六条　向自治区人民代表大会常务委员会提出的议案，应当在常务委员会会议举行三十日前，送交常务委员会办公厅。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 16 条 · 提交议案的期限与附送材料 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提交议案的期限与附送材料。常规会议议案须至少提前三十日送交办公厅，临时召集会议免适用该期限，两种会议均须同时提出议案文本和说明。 -/
def meetsSubmissionRequirements (temporary : Bool) (daysAhead : Nat)
    (textProvided explanationProvided : Bool) : Bool :=
  (temporary || decide (30 ≤ daysAhead)) && textProvided && explanationProvided

theorem temporary_meeting_still_requires_documents (daysAhead : Nat)
    (textProvided explanationProvided : Bool) :
    meetsSubmissionRequirements true daysAhead textProvided explanationProvided =
      (textProvided && explanationProvided) := by
  rfl

example : meetsSubmissionRequirements false 30 true true = true := by decide
example : meetsSubmissionRequirements false 29 true true = false := by decide
example : meetsSubmissionRequirements true 0 true false = false := by decide
```

</details>

> 第二十三条　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
> 调查委员会的主任委员、副主任委员和委员由主任会议在常务委员会组成人员和其他代表中提名，提请全体会议通过。调查委员会可以聘请有关专家参加调查工作。
> 调查委员会应当向常务委员会提出调查报告，常务委员会根据调查委员会的报告，可以作出相应的决议、决定，由有关机关执行。

[第 23 条 · 提议组织关于特定问题的调查委员会 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会议事规则.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提议组织关于特定问题的调查委员会。主任会议可以提出，常委会组成人员书面联名须达到全体五分之一以上，组织调查委员会由全体会议决定。 -/
def canProposeInquiry (fromChairsMeeting inWriting : Bool)
    (members signers : Nat) : Bool :=
  fromChairsMeeting || (inWriting && decide (members ≤ 5 * signers))

theorem member_proposal_requires_writing (members signers : Nat) :
    canProposeInquiry false false members signers = false := by
  rfl

example : canProposeInquiry false true 25 5 = true := by decide
example : canProposeInquiry false true 26 5 = false := by decide
example : canProposeInquiry true false 25 0 = true := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会询问和质询的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267)

索引公布日 2014-07-31。

> 第十三条　质询案应当以书面形式提出，一事一案，并写明质询对象、质询的问题和内容。如果一件质询案质询的事项涉及两个或者两个以上的国家机关，可以对不同的国家机关分别提出，或者对承担主要职责的国家机关提出。

[第 13 条 · 书面质询案的形式与记载事项 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会询问和质询的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面质询案的形式与记载事项。须书面提出，一事一案并写明对象、问题及内容 -/
def writtenInquiry (written : Bool) (matters : Nat) (target question content : Bool) : Prop :=
  written = true ∧ matters = 1 ∧ target = true ∧ question = true ∧ content = true

theorem writtenInquiryRequirements {written matters target question content}
    (h : writtenInquiry written matters target question content) :
    matters = 1 ∧ target = true ∧ question = true ∧ content = true :=
  h.2

example : writtenInquiry true 1 true true true := by unfold writtenInquiry; decide
example : ¬ writtenInquiry true 2 true true true := by unfold writtenInquiry; decide
```

</details>

> 第十九条　未在确定时间内答复质询案，或者对再答复仍不满意的，经常务委员会主任会议决定，可以依法启动其他监督方式。

[第 19 条 · 依法启动其他监督方式的情形 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会询问和质询的规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法启动其他监督方式的情形。未及时答复或对再答复仍不满意且经主任会议决定时可以依法启动 -/
def furtherOversight (lateReply dissatisfiedWithSecondReply directorMeetingDecides : Bool) : Prop :=
  (lateReply = true ∨ dissatisfiedWithSecondReply = true) ∧ directorMeetingDecides = true

theorem furtherOversightRequiresDecision {lateReply dissatisfiedWithSecondReply}
    (h : furtherOversight lateReply dissatisfiedWithSecondReply false) : False := by
  have decision : false = true := h.2
  contradiction

example : furtherOversight false true true := by unfold furtherOversight; decide
example : ¬ furtherOversight true true false := by unfold furtherOversight; decide
```

</details>

### [内蒙古自治区人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1)

索引公布日 2022-01-24，施行日 2022-03-01。

> 第三十三条　向自治区人民代表大会提出的地方性法规案，在自治区人民代表大会闭会期间，可以先向自治区人民代表大会常务委员会提出，经自治区人民代表大会常务委员会会议依照有关程序审议后，决定提请自治区人民代表大会审议。
> 自治区人民代表大会常务委员会对准备提请自治区人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。

[第 33 条 · 第二款对准备提请大会审议的地方性法规草案的公布和征求意见义务 · 查看 Lean 形式化](内蒙古自治区人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款对准备提请大会审议的地方性法规草案的公布和征求意见义务。常委会准备提请大会审议，且主任会议未决定不公布时，应将草案向社会公布并广泛征求意见。 -/
def publicationRequired (preparedForCongress nonpublicationDecided : Bool) : Bool :=
  preparedForCongress && !nonpublicationDecided

theorem publication_required_iff (prepared exempted : Bool) :
    publicationRequired prepared exempted = true ↔
      prepared = true ∧ exempted = false := by
  cases prepared <;> cases exempted <;> decide

example : publicationRequired true false = true := rfl
example : publicationRequired true true = false := rfl
example : publicationRequired false false = false := rfl
```

</details>

> 第三十六条　一个代表团或者十人以上的代表联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会或者自治区人民代表大会常务委员会的工作机构在自治区人民代表大会闭会后进行审议、办理。有关的专门委员会或者自治区人民代表大会常务委员会的工作机构审议、研究后，向自治区人民代表大会常务委员会提出审议、办理情况的报告，经自治区人民代表大会常务委员会会议审议通过后，印发自治区人民代表大会下次会议。

[第 36 条 · 议案交有关专门委员会或常委会工作机构在闭会后审议办理的条件 · 查看 Lean 形式化](内蒙古自治区人民代表大会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案交有关专门委员会或常委会工作机构在闭会后审议办理的条件。一个代表团提出或者至少十名代表联名提出的议案，经主席团决定不列入本次会议议程的，交闭会后审议办理。 -/
def postSessionReferral (delegationProposal : Bool) (jointRepresentatives : Nat)
    (excludedByPresidium : Bool) : Bool :=
  excludedByPresidium && (delegationProposal || decide (10 ≤ jointRepresentatives))

theorem post_session_referral_iff (delegation excluded : Bool) (representatives : Nat) :
    postSessionReferral delegation representatives excluded = true ↔
      excluded = true ∧ (delegation = true ∨ 10 ≤ representatives) := by
  simp [postSessionReferral]

example : postSessionReferral false 10 true = true := by decide
example : postSessionReferral false 9 true = false := by decide
example : postSessionReferral true 0 true = true := by decide
example : postSessionReferral true 10 false = false := by decide
```

</details>

### [内蒙古自治区价格监督检查条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115)

索引公布日 2015-05-22。

> 第九条　价格主管部门实施价格监督检查警示告诫措施，可以采取公告、会议、书面、约谈等方式。
> 价格主管部门实施价格监督检查警示告诫措施包含以下内容：
> (一)警示告诫的对象；
> (二)价格法律、法规和政策的规定；
> (三)警示告诫对象应当履行的价格义务；
> (四)不规范的价格行为表现形式；
> (五)对警示告诫对象规范价格行为的意见、要求、期限等；
> (六)警示告诫对象违反法律、法规应当承担的责任。

[第 9 条 · 警示告诫的内容与方式 · 查看 Lean 形式化](内蒙古自治区价格监督检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示告诫的内容与方式。六项法定内容均须具备，公告和约谈并不改变内容要求 -/
inductive WarningMethod where
  | announcement | meeting | writing | interview | other

structure WarningContents where
  target : Bool
  legalBasis : Bool
  pricingObligations : Bool
  irregularConduct : Bool
  correctiveRequirements : Bool
  liability : Bool

def completeWarning (contents : WarningContents) : Bool :=
  contents.target && contents.legalBasis && contents.pricingObligations &&
  contents.irregularConduct && contents.correctiveRequirements && contents.liability

def warningContentCheck (_method : WarningMethod) (contents : WarningContents) : Bool :=
  completeWarning contents

theorem warning_missing_liability (contents : WarningContents)
    (missing : contents.liability = false) :
    warningContentCheck .announcement contents = false ∧
      warningContentCheck .interview contents = false := by
  simp [warningContentCheck, completeWarning, missing]

example : warningContentCheck .writing ⟨true, true, true, true, true, true⟩ = true := by decide
example : warningContentCheck .meeting ⟨true, false, true, true, true, true⟩ = false := by decide
```

</details>

> 第十一条　价格监督检查机构进行调查或者检查时，当事人及有关人员应当在规定时间内，如实提供价格监督检查所需资料，不得拒绝提供或者提供虚假资料，不得作虚假陈述。

[第 11 条 · 价格监督检查中的资料与陈述义务 · 查看 Lean 形式化](内蒙古自治区价格监督检查条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 价格监督检查中的资料与陈述义务。调查或检查中须在规定时限内如实提供所需资料且不得作虚假陈述 -/
inductive ReviewEvent where
  | investigation | inspection | other

inductive MaterialsResponse where
  | truthfulInTime | truthfulLate | refused | falseMaterials

def reviewDutySatisfied (event : ReviewEvent) (materials : MaterialsResponse)
    (falseStatement : Bool) : Bool :=
  match event, materials with
  | .other, _ => true
  | _, .truthfulInTime => !falseStatement
  | _, _ => false

theorem false_statement_fails_duty (materials : MaterialsResponse) :
    reviewDutySatisfied .investigation materials true = false ∧
      reviewDutySatisfied .inspection materials true = false := by
  cases materials <;> decide

example : reviewDutySatisfied .inspection .truthfulInTime false = true := by decide
example : reviewDutySatisfied .investigation .truthfulLate false = false := by decide
```

</details>

### [内蒙古自治区企业国有资产监督管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357)

索引公布日 2018-03-31，施行日 2018-06-01。

> 第二十四条　国有独资企业、国有独资公司由履行出资人职责的机构委派监事和职工代表共同组成监事会，职工代表所占比例不得低于三分之一。
> 监事会中的职工代表，由职工通过职工代表大会、职工大会或者其他形式民主选举产生。

[第 24 条 · 第一款职工代表比例 · 查看 Lean 形式化](内蒙古自治区企业国有资产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款职工代表比例。以总人数为分母，职工代表人数乘三不得小于总人数。 -/
def workerShareSufficient (employees total : Nat) : Prop :=
  0 < total ∧ employees ≤ total ∧ total ≤ 3 * employees

theorem sixMemberBoardMinimum {employees : Nat}
    (h : workerShareSufficient employees 6) : 2 ≤ employees := by
  unfold workerShareSufficient at h
  omega

example : workerShareSufficient 2 6 := by unfold workerShareSufficient; decide
example : ¬ workerShareSufficient 1 6 := by unfold workerShareSufficient; decide
```

</details>

> 第四十五条　履行出资人职责的机构应当依法规范企业国有资产交易行为，开展监督检查，发现转让方、增资企业未执行或者违反相关规定，造成国有资产损失的，应当责令其停止交易活动。

[第 45 条 · 监督检查发现国有资产损失后的责令停止 · 查看 Lean 形式化](内蒙古自治区企业国有资产监督管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查发现国有资产损失后的责令停止。监督检查发现转让方或者增资企业未执行或违反相关规定，并造成国有资产损失时，应责令停止。 -/
def mustStopTransaction (inspectionFound transferor capitalIncreaseEnterprise
    nonimplementation violation causedLoss : Bool) : Bool :=
  inspectionFound && (transferor || capitalIncreaseEnterprise) &&
    (nonimplementation || violation) && causedLoss

theorem capitalIncreaseViolationRequiresStop (transferor nonimplementation : Bool) :
    mustStopTransaction true transferor true nonimplementation true true = true := by
  simp [mustStopTransaction]

example : mustStopTransaction true true false true false true = true := by decide
example : mustStopTransaction true true false true false false = false := by decide
```

</details>

### [内蒙古自治区企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第二十二条　实行计件工资的企业，应当协商确定劳动定额和计件单价。劳动定额标准应当是本企业80%以上的职工，在法定工作时间或者劳动合同约定的时间内能够完成的工作量。

[第 22 条 · 计件工资的劳动定额标准 · 查看 Lean 形式化](内蒙古自治区企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计件工资的劳动定额标准。以能在法定工作时间或合同约定时间内完成定额的本企业职工占比核对百分之八十门槛 -/
def quotaThreshold (canFinish : List Bool) : Bool :=
  decide (0 < canFinish.length ∧
    4 * canFinish.length ≤ 5 * (canFinish.filter id).length)

theorem quotaThreshold_atFourOfFive :
    quotaThreshold [true, false, true, true, true] = true := by decide

example : quotaThreshold [true, false, true, true, false] = false := by decide
example : quotaThreshold [true, true] = true := by decide
```

</details>

> 第二十六条　工资集体协商会议召开的五个工作日前，协商双方应当各自向对方提供协商方案以及相关的信息和资料。

[第 26 条 · 会前相互提供材料 · 查看 Lean 形式化](内蒙古自治区企业工资集体协商条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会前相互提供材料。双方应各自提前五个工作日提供方案、信息及资料 -/
structure Delivery where
  workdaysBefore : Nat
  hasPlan : Bool
  hasInformation : Bool
  hasMaterials : Bool

def deliveredInTime (delivery : Delivery) : Prop :=
  5 ≤ delivery.workdaysBefore ∧ delivery.hasPlan = true ∧
    delivery.hasInformation = true ∧ delivery.hasMaterials = true

def exchangedInTime (worker employer : Delivery) : Prop :=
  deliveredInTime worker ∧ deliveredInTime employer

theorem exchangeIncomplete_ofLate (worker employer : Delivery)
    (late : worker.workdaysBefore < 5 ∨ employer.workdaysBefore < 5) :
    ¬ exchangedInTime worker employer := by
  intro exchange
  rcases late with late | late
  · exact (Nat.not_le_of_lt late) exchange.1.1
  · exact (Nat.not_le_of_lt late) exchange.2.1

example : exchangedInTime ⟨5, true, true, true⟩ ⟨6, true, true, true⟩ := by
  unfold exchangedInTime deliveredInTime
  decide

example : ¬ exchangedInTime ⟨5, true, false, true⟩ ⟨6, true, true, true⟩ := by
  unfold exchangedInTime deliveredInTime
  decide
```

</details>

### [内蒙古自治区企业民主管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80)

索引公布日 2026-03-26，施行日 2026-05-01。

> 第八条　职工有选举和被选举为职工代表大会代表的权利。
> 职工代表实行常任制，任期与职工代表大会届期相同，可以连选连任。职工代表与企业解除或者终止劳动关系的，其代表资格自行终止。职工代表出现缺额时，原选举单位应按规定的条件和程序及时补选。

[第 8 条 · 代表资格与补选 · 查看 Lean 形式化](内蒙古自治区企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表资格与补选。劳动关系解除或终止时代表资格自行终止，有缺额时原选举单位应及时按规定补选 -/
def representativeEnds (rescinded expired : Bool) : Bool := rescinded || expired

def replacementRequired (vacancy originalUnit : Bool) : Bool := vacancy && originalUnit

def replacementMet (vacancy originalUnit held conditions procedure timely : Bool) : Bool :=
  replacementRequired vacancy originalUnit && held && conditions && procedure && timely

theorem termination_and_replacement (expired held conditions procedure timely : Bool) :
    representativeEnds true expired = true ∧
    (replacementMet true true held conditions procedure timely = true ↔
     held = true ∧ conditions = true ∧ procedure = true ∧ timely = true) := by
  simp [representativeEnds, replacementMet, replacementRequired, and_assoc]

example : representativeEnds false true = true ∧ replacementMet true true true true true true = true := by decide
example : representativeEnds false false = false ∧ replacementRequired false true = false := by decide
example : replacementRequired true false = false := by decide
example : replacementMet true true true true false true = false := by decide
example : replacementMet true true true true true false = false := by decide
```

</details>

> 第二十六条　企业工会与企业法定代表人或者主要负责人因民主管理事项发生争议，双方应当协商解决；协商不成的，提请地方工会或者人力资源社会保障部门协调解决。

[第 26 条 · 民主管理争议的协调程序 · 查看 Lean 形式化](内蒙古自治区企业民主管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民主管理争议的协调程序。企业工会与法定代表人或主要负责人的民主管理争议先协商，协商不成提请地方工会或人社部门协调 -/
inductive CoordinationBody where
  | localUnion | humanResourcesDepartment | other

def referForCoordination (unionParty coveredCounterparty democraticManagement negotiationFailed : Bool)
    (body : CoordinationBody) : Bool :=
  unionParty && coveredCounterparty && democraticManagement && negotiationFailed &&
    (match body with
    | .localUnion | .humanResourcesDepartment => true
    | .other => false)

theorem either_coordination_channel :
    referForCoordination true true true true .localUnion = true ∧
    referForCoordination true true true true .humanResourcesDepartment = true := by decide

example : referForCoordination true true true false .localUnion = false := by decide
example : referForCoordination true true true true .other = false := by decide
```

</details>

### [内蒙古自治区企业集体合同条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第九条　集体合同规定的劳动条件、劳动报酬等标准不得低于国家或者自治区人民政府规定的最低标准。
> 双方可以根据企业实际签订综合性集体合同或者单项集体合同。
> 集体合同的期限为一至三年。

[第 9 条 · 最低标准与合同期限 · 查看 Lean 形式化](内蒙古自治区企业集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 最低标准与合同期限。劳动条件和劳动报酬分别达到适用的最低标准，合同期限为一至三年。 -/
def standardsAndTerm (conditionsMet payMet : Bool) (years : Nat) : Bool :=
  conditionsMet && payMet && decide (1 ≤ years ∧ years ≤ 3)

theorem standardsAndTerm_iff (conditionsMet payMet : Bool) (years : Nat) :
    standardsAndTerm conditionsMet payMet years = true ↔
      conditionsMet = true ∧ payMet = true ∧ 1 ≤ years ∧ years ≤ 3 := by
  simp [standardsAndTerm, and_assoc]

example : standardsAndTerm true true 3 = true := by decide
example : standardsAndTerm true true 4 = false := by decide
example : standardsAndTerm true false 2 = false := by decide
```

</details>

> 第三十三条　因当事人一方的过错造成集体合同不能履行或者部分不能履行的，有过错的一方除应当继续履行集体合同外，还应当承担相应的违约责任，造成损失的，承担赔偿责任。

[第 33 条 · 过错致不能履行的责任 · 查看 Lean 形式化](内蒙古自治区企业集体合同条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过错致不能履行的责任。一方有过错并造成全部或部分不能履行时，该方继续履行并承担相应违约责任，造成损失的还承担赔偿责任。 -/
def breachCausedByFault (atFault totalFailure partialFailure : Bool) : Bool :=
  atFault && (totalFailure || partialFailure)

def compensation (atFault totalFailure partialFailure causedLoss : Bool) : Bool :=
  breachCausedByFault atFault totalFailure partialFailure && causedLoss

theorem compensation_iff (atFault totalFailure partialFailure causedLoss : Bool) :
    compensation atFault totalFailure partialFailure causedLoss = true ↔
      atFault = true ∧ (totalFailure = true ∨ partialFailure = true) ∧ causedLoss = true := by
  simp [compensation, breachCausedByFault, and_assoc]

example : compensation true false true true = true := by decide
example : breachCausedByFault true true false = true ∧
    compensation true true false false = false := by decide
example : compensation false true false true = false := by decide
```

</details>

### [内蒙古自治区体育市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第三条　下列经营性体育场所和活动适用本条例：
> （一）以体育项目作为经营活动的场所；
> （二）与体育有关的健身、竞赛、表演、康复、旅游活动；
> （三）体育培训、体育信息咨询、体育中介和体育经纪活动；
> （四）体育商业赞助、体育无形资产开发和利用体育比赛进行的经营活动；
> （五）其他体育经营活动。

[第 3 条 · 第三条第三项与第四项 · 查看 Lean 形式化](内蒙古自治区体育市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条第三项与第四项。将列举的业务类型与经营性要件一并核对 -/
inductive SportsService where
  | sportsConsulting | sportsSponsorship | other
  deriving DecidableEq

def listedCommercialService (service : SportsService) (commercial : Bool) : Bool :=
  commercial && (decide (service = .sportsConsulting) || decide (service = .sportsSponsorship))

theorem commercialConsultingOrSponsorshipInScope (service : SportsService) (commercial : Bool) :
    listedCommercialService service commercial = true ↔
      commercial = true ∧ (service = .sportsConsulting ∨ service = .sportsSponsorship) := by
  cases service <;> cases commercial <;> decide

example : listedCommercialService .sportsSponsorship true = true := rfl
example : listedCommercialService .sportsConsulting false = false := rfl
```

</details>

> 第十三条　对于依法应当由体育行政部门许可而未经许可的体育经营活动，体育场馆和其他场所不得为其提供场地。

[第 13 条 · 场地提供禁令 · 查看 Lean 形式化](内蒙古自治区体育市场管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地提供禁令。核对体育经营活动是否依法应获体育行政部门许可且未获许可 -/
def venueProvisionBan (requiresSportsPermit hasSportsPermit : Bool) : Bool :=
  requiresSportsPermit && !hasSportsPermit

theorem venueBanRequiresUnlicensedActivity (requiresSportsPermit hasSportsPermit : Bool) :
    venueProvisionBan requiresSportsPermit hasSportsPermit = true ↔
      requiresSportsPermit = true ∧ hasSportsPermit = false := by
  cases requiresSportsPermit <;> cases hasSportsPermit <;> decide

example : venueProvisionBan true false = true := rfl
example : venueProvisionBan false false = false := rfl
example : venueProvisionBan true true = false := rfl
```

</details>

### [内蒙古自治区供销合作社条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e)

索引公布日 2025-07-24，施行日 2025-10-01。

> 第六条　供销合作社是为农牧业、农村牧区、农牧民提供服务的综合性合作经济组织，包括基层供销合作社和供销合作社联合社。
> 基层供销合作社是旗县级供销合作社联合社的成员社，旗县级供销合作社联合社是盟和设区的市级供销合作社联合社的成员社，盟和设区的市级供销合作社联合社是自治区级供销合作社联合社的成员社。
> 供销合作社联合社应当加强与成员社的联合合作，为成员社服务、为基层供销合作社服务，建立成员社对联合社的工作评价机制。

[第 6 条 · 第二款成员关系 · 查看 Lean 形式化](内蒙古自治区供销合作社条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款成员关系。按相邻组织层级确定直接成员 -/
inductive CooperativeLevel where
  | grassroots | county | prefecture | region
  deriving DecidableEq

def directMember : CooperativeLevel → CooperativeLevel → Bool
  | .grassroots, .county | .county, .prefecture | .prefecture, .region => true
  | _, _ => false

theorem countyMemberOfPrefecture : directMember .county .prefecture = true := rfl

example : directMember .grassroots .county = true := rfl
example : directMember .grassroots .region = false := rfl
```

</details>

> 第十三条　供销合作社依法开展经营服务活动，承担本级人民政府及有关部门依法授权或者委托的事务，发挥经营性服务功能和公益性服务作用。

[第 13 条 · 承担授权或委托事务 · 查看 Lean 形式化](内蒙古自治区供销合作社条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承担授权或委托事务。本级人民政府或有关部门依法授权、委托的事务由供销合作社承担 -/
inductive EntrustingAuthority where
  | governmentAtSameLevel | relevantDepartment | other

inductive AssignmentKind where
  | authorization | entrustment
  deriving DecidableEq

def assignedAffair (authority : EntrustingAuthority) (_kind : AssignmentKind)
    (lawful : Bool) : Bool :=
  match authority with
  | .governmentAtSameLevel | .relevantDepartment => lawful
  | .other => false

theorem localGovernmentEntrustment :
    assignedAffair .governmentAtSameLevel .entrustment true = true := rfl

example : assignedAffair .relevantDepartment .authorization true = true := rfl
example : assignedAffair .relevantDepartment .authorization false = false := rfl
```

</details>

### [内蒙古自治区促进民族团结进步条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8)

索引公布日 2021-01-30，施行日 2021-05-01。

> 第二十五条　发展民族传统体育项目，办好那达慕等传统体育盛会。自治区人民政府每四年举办一届少数民族传统体育运动会，盟行政公署、设区的市人民政府应当根据实际定期举办少数民族体育活动和赛事。

[第 25 条 · 自治区人民政府举办少数民族传统体育运动会的频次 · 查看 Lean 形式化](内蒙古自治区促进民族团结进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人民政府举办少数民族传统体育运动会的频次。自治区人民政府每四年举办一届少数民族传统体育运动会。 -/
def regionalGamesPeriod (years : Nat) : Bool :=
  years == 4

theorem regionalGamesPeriodIsFour (years : Nat) :
    regionalGamesPeriod years = true → years = 4 := by
  intro matchesPeriod
  exact beq_iff_eq.mp matchesPeriod

example : regionalGamesPeriod 4 = true := rfl
example : regionalGamesPeriod 3 = false := rfl
```

</details>

> 第三十九条　支持各类企业将促进民族团结进步融入企业管理和企业文化建设，开展民族团结进步模范企业创建，履行下列社会责任：
> （一）积极接纳各族群众就业，维护各族职工合法权益；
> （二）配置产业、开展社会服务时应当充分考虑当地各族群众利益；
> （三）开展扶贫助困、捐资助学、建桥修路等社会公益活动，帮助解决民生问题，促进民族团结、维护社会稳定。

[第 39 条 · 企业在配置产业或开展社会服务时对当地各族群众利益的考虑 · 查看 Lean 形式化](内蒙古自治区促进民族团结进步条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业在配置产业或开展社会服务时对当地各族群众利益的考虑。配置产业、开展社会服务时应充分考虑当地各族群众利益。 -/
def enterpriseLocalInterestsCondition (allocatesIndustry providesSocialServices considersLocalInterests : Bool) : Bool :=
  !(allocatesIndustry || providesSocialServices) || considersLocalInterests

theorem socialServicesRequireLocalInterestsConsideration (allocatesIndustry considersLocalInterests : Bool) :
    enterpriseLocalInterestsCondition allocatesIndustry true considersLocalInterests = considersLocalInterests := by
  cases allocatesIndustry <;> rfl

example : enterpriseLocalInterestsCondition true false true = true := rfl
example : enterpriseLocalInterestsCondition true false false = false := rfl
example : enterpriseLocalInterestsCondition false false false = true := rfl
```

</details>

### [内蒙古自治区促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284)

索引公布日 2018-12-06，施行日 2019-03-01。

> 第二十三条　鼓励研究开发机构、高等院校、企业与社会共享大型科学仪器设施、实验室、科技文献等科技资源，为科技成果转化活动提供服务。
> 以财政资金全额或者部分出资购买、建设的大型设备以及科研重大基础设施，设备、设施管理单位应当依法向社会提供共享服务。

[第 23 条 · 财政出资设施的共享义务 · 查看 Lean 形式化](内蒙古自治区促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政出资设施的共享义务。大型设备、科研重大基础设施以财政资金全额或部分出资购买、建设时，管理单位应依法提供共享服务。 -/
def mandatoryPublicSharing
    (largeEquipment majorResearchFacility purchasedOrBuilt fullPublic partialPublic : Bool) :
    Bool :=
  (largeEquipment || majorResearchFacility) && purchasedOrBuilt && (fullPublic || partialPublic)

theorem partial_public_funding_triggers_sharing
    (largeEquipment majorResearchFacility : Bool) :
    mandatoryPublicSharing largeEquipment majorResearchFacility true false true =
      (largeEquipment || majorResearchFacility) := by
  cases largeEquipment <;> cases majorResearchFacility <;> rfl

example : mandatoryPublicSharing false true true false true = true := by decide
example : mandatoryPublicSharing true false true false false = false := by decide
```

</details>

> 第三十三条　研究开发机构、高等院校等事业单位在科技成果转化过程中，可以奖励科技成果完成人一定比例的科技成果权属份额，取得科技成果权属份额的科技成果完成人不再参与该项科技成果转化后单位所获收益的分配。科技成果完成人要求按照第三十二条第一款第一、二、三项规定获取奖励的除外。

[第 33 条 · 以权属份额奖励后的收益分配 · 查看 Lean 形式化](内蒙古自治区促进科技成果转化条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以权属份额奖励后的收益分配。已获得科技成果权属份额的完成人原则上不参与单位收益分配，要求按第三十二条第一款前三项奖励的情形除外。 -/
def distributionExcluded
    (hasOwnershipShare requestsFirst requestsSecond requestsThird : Bool) : Bool :=
  hasOwnershipShare && !(requestsFirst || requestsSecond || requestsThird)

theorem reward_request_exception (hasOwnershipShare requestsFirst requestsSecond : Bool) :
    distributionExcluded hasOwnershipShare requestsFirst requestsSecond true = false := by
  cases hasOwnershipShare <;> cases requestsFirst <;> cases requestsSecond <;> rfl

example : distributionExcluded true false false false = true := by decide
example : distributionExcluded true false true false = false := by decide
example : distributionExcluded false false false false = false := by decide
```

</details>

### [内蒙古自治区促进边境地区高质量发展条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第五条　促进边境地区高质量发展，应当坚持政府主导、社会参与、自我发展，实行统筹兼顾与突出重点相结合、生态文明建设与经济发展相结合、基础设施建设与产业发展相结合、民族团结与边疆稳定相结合、政策扶持与社会多元投入相结合、多方帮扶与自力更生相结合。

[第 5 条 · 发展政策的三项统筹原则 · 查看 Lean 形式化](内蒙古自治区促进边境地区高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展政策的三项统筹原则。仅建模生态文明建设与经济发展、政策扶持与社会多元投入、多方帮扶与自力更生的三项结合 -/
def selectedPolicyPairings (ecologyAndEconomy supportAndInvestment aidAndSelfDevelopment : Bool) : Bool :=
  ecologyAndEconomy && supportAndInvestment && aidAndSelfDevelopment

theorem missingSelfDevelopmentPairFails (ecologyAndEconomy supportAndInvestment : Bool) :
    selectedPolicyPairings ecologyAndEconomy supportAndInvestment false = false := by
  simp [selectedPolicyPairings]

example : selectedPolicyPairings true true true = true := by decide
example : selectedPolicyPairings true false true = false := by decide
```

</details>

> 第二十一条　自治区人民政府及其有关部门应当统筹边境地区基础设施建设，将边境地区符合条件的基础设施建设项目优先纳入相关规划和计划；实施边境节点村镇基础设施提档升级工程，支持边境地区水电路讯一体化建设，实现抵边嘎查村、边防哨所、边境派出所和抵边警务室饮用水、电力、通信、广电普遍覆盖。

[第 21 条 · 相关规划和计划的项目优先纳入 · 查看 Lean 形式化](内蒙古自治区促进边境地区高质量发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关规划和计划的项目优先纳入。仅建模边境地区符合条件的基础设施建设项目的优先纳入条件 -/
def qualifiesForPlanningPriority (inRegion infrastructureProject eligible : Bool) : Bool :=
  inRegion && infrastructureProject && eligible

theorem eligibleRegionalInfrastructureQualifies (inRegion : Bool) :
    qualifiesForPlanningPriority inRegion true true = inRegion := by
  simp [qualifiesForPlanningPriority]

example : qualifiesForPlanningPriority true true true = true := by decide
example : qualifiesForPlanningPriority true true false = false := by decide
```

</details>

### [内蒙古自治区保障农民工工资支付条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e)

索引公布日 2025-05-29，施行日 2025-07-01。

> 第二十条　建设单位与施工总承包单位或者承包单位与分包单位因工程数量、质量、造价等产生争议的，建设单位不得因争议拒绝、减缓拨付工程款中的人工费用，施工总承包单位也不得因争议拒绝、减缓代发农民工工资。

[第 20 条 · 工程争议下的拨付和代发 · 查看 Lean 形式化](内蒙古自治区保障农民工工资支付条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程争议下的拨付和代发。建设单位不得以规定的工程争议为由拒绝或减缓拨付人工费用，施工总承包单位不得以此拒绝或减缓代发农民工工资 -/
inductive PaymentStep
  | ownerLaborCostTransfer | generalContractorWageDisbursement | other

inductive PaymentAction
  | refuse | delay | proceed

def prohibitedForProjectDispute (coveredDispute basedOnDispute : Bool)
    (step : PaymentStep) (action : PaymentAction) : Bool :=
  coveredDispute && basedOnDispute && (match step, action with
    | .ownerLaborCostTransfer, .refuse | .ownerLaborCostTransfer, .delay
    | .generalContractorWageDisbursement, .refuse
    | .generalContractorWageDisbursement, .delay => true
    | _, _ => false)

theorem delayCannotBeBasedOnDispute :
    prohibitedForProjectDispute true true .ownerLaborCostTransfer .delay = true ∧
    prohibitedForProjectDispute true true .generalContractorWageDisbursement .delay = true := by
  decide

example : prohibitedForProjectDispute true true .generalContractorWageDisbursement .refuse = true := by decide
example : prohibitedForProjectDispute true false .ownerLaborCostTransfer .delay = false := by decide
```

</details>

> 第四十条　旗县级以上人民政府人力资源社会保障行政部门，通过书面、电话、短信等能够确认拖欠农民工工资的用人单位或者个人收悉的方式，通知其在指定的时间内到指定的地点配合解决支付农民工工资，其拒不按时到指定的地点配合解决或者明确表示拒不支付工资的，欠薪线索由人力资源社会保障行政部门移送公安机关。

[第 40 条 · 通知后移送欠薪线索 · 查看 Lean 形式化](内蒙古自治区保障农民工工资支付条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通知后移送欠薪线索。以可确认收悉的方式通知欠薪单位或者个人按指定时间地点配合后，拒不按时到场配合或明确拒付的，由人社部门移送欠薪线索 -/
def mustReferWageArrears (coveredNotice refusesTimelyCooperation explicitlyRefusesPayment : Bool) : Bool :=
  coveredNotice && (refusesTimelyCooperation || explicitlyRefusesPayment)

theorem explicitRefusalTriggersReferral (refusesTimelyCooperation : Bool) :
    mustReferWageArrears true refusesTimelyCooperation true = true := by
  cases refusesTimelyCooperation <;> decide

example : mustReferWageArrears true true false = true := by decide
example : mustReferWageArrears true false false = false := by decide
example : mustReferWageArrears false true false = false := by decide
```

</details>

### [内蒙古自治区元上都遗址保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce)

索引公布日 2016-05-30。

> 第十七条　元上都遗址的文物保护工程应当遵循不改变文物原状的原则。
> 元上都遗址的抢险加固工程、修缮工程、保护性设施工程、安全技术防范工程和监测工程等重大保护工程，应当编制专项技术方案并经过专家论证后，由元上都文化遗产管理机构向上级文物行政部门申请，依照国家有关规定审核批准。

[第 17 条 · 重大修缮工程的申请与批准 · 查看 Lean 形式化](内蒙古自治区元上都遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大修缮工程的申请与批准。重大修缮工程遵循不改变文物原状原则，专项方案和专家论证须在管理机构向上级文物行政部门申请之前完成，随后依规定审核批准 -/
def majorRepairRequirements (preservesOriginal designatedApplicant approved : Bool)
    (planTime reviewTime applicationTime approvalTime : Nat) : Prop :=
  preservesOriginal = true ∧ designatedApplicant = true ∧ approved = true ∧
    planTime < applicationTime ∧ reviewTime < applicationTime ∧ applicationTime < approvalTime

theorem review_must_precede_application
    (planTime reviewTime applicationTime approvalTime : Nat)
    (late : applicationTime ≤ reviewTime) :
    ¬ majorRepairRequirements true true true planTime reviewTime applicationTime approvalTime := by
  intro h
  exact (Nat.not_lt_of_ge late) h.2.2.2.2.1

example : majorRepairRequirements true true true 0 1 2 3 := by
  unfold majorRepairRequirements
  decide
example : ¬ majorRepairRequirements true true true 0 2 2 3 := by
  unfold majorRepairRequirements
  decide
```

</details>

> 第二十九条　元上都遗址出土的文物，应当登记造册，妥善保管，经文物行政部门批准后，由元上都遗址博物馆收藏，除需要特殊保护的文物外，应当免费向公众展示。

[第 29 条 · 出土文物的收藏和免费展示 · 查看 Lean 形式化](内蒙古自治区元上都遗址保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出土文物的收藏和免费展示。出土文物须登记造册、妥善保管，经文物行政部门批准后由遗址博物馆收藏；需要特殊保护的文物例外仅适用于免费展示要求 -/
def artifactRequirements (registered properlyKept priorApproval museumCollects
    needsSpecialProtection freePublicDisplay : Bool) : Bool :=
  registered && properlyKept && priorApproval && museumCollects &&
    (needsSpecialProtection || freePublicDisplay)

theorem special_protection_keeps_approval_requirement (freePublicDisplay : Bool) :
    artifactRequirements true true false true true freePublicDisplay = false := by
  cases freePublicDisplay <;> decide

example : artifactRequirements true true true true true false = true := by decide
example : artifactRequirements true true true true false false = false := by decide
example : artifactRequirements true true true true false true = true := by decide
```

</details>

### [内蒙古自治区全方位建设模范自治区促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640)

索引公布日 2023-07-31，施行日 2023-09-01。

> 第十四条　旗县级以上人民政府应当优化农牧业区域布局和生产结构，实施种业振兴，大力发展节水农业、生态农牧业，加强耕地保护和高标准农田建设，做好农畜产品精深加工和绿色有机品牌打造，促进一二三产业融合发展，加快建成供给保障能力强、产业链韧性强、科技装备支撑强、新型经营体系强、绿色发展水平强的农牧业强区。

[第 14 条 · 耕地保护和高标准农田建设 · 查看 Lean 形式化](内蒙古自治区全方位建设模范自治区促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 耕地保护和高标准农田建设。对旗县级以上人民政府提取并列的耕地保护和高标准农田建设两项要求 -/
def farmlandDutiesMet (atLeastBannerCounty protecting building : Bool) : Prop :=
  atLeastBannerCounty = true → protecting = true ∧ building = true

theorem farmlandDutiesRequireBothMeasures (protecting building : Bool)
    (h : farmlandDutiesMet true protecting building) :
    protecting = true ∧ building = true :=
  h rfl

example : farmlandDutiesMet true true true := by
  intro _
  exact ⟨rfl, rfl⟩
example : ¬ farmlandDutiesMet true true false := by
  intro h
  cases (h rfl).2
```

</details>

> 第四十七条　自治区推行河流湖泊湿地休养生息，严格控制河湖取水量，建立河湖生态补水长效机制，实行湿地面积总量管控制度和河流跨行政区域断面交接制度，统筹水资源、水环境、水生态治理，持续推进呼伦湖、乌梁素海、岱海等河湖湿地综合治理，改善流域生态环境。

[第 47 条 · 河湖取水与生态补水 · 查看 Lean 形式化](内蒙古自治区全方位建设模范自治区促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖取水与生态补水。从自治区水治理工作中提取严格控制河湖取水量和建立河湖生态补水长效机制两项措施 -/
def riverLakeMeasuresMet (withdrawalControlled replenishmentMechanism : Bool) : Bool :=
  withdrawalControlled && replenishmentMechanism

theorem replenishmentMechanismNeeded (withdrawalControlled : Bool) :
    riverLakeMeasuresMet withdrawalControlled false = false := by
  simp [riverLakeMeasuresMet]

example : riverLakeMeasuresMet true true = true := by decide
example : riverLakeMeasuresMet false true = false := by decide
example : riverLakeMeasuresMet true false = false := by decide
```

</details>

### [内蒙古自治区全民健身条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000)

索引公布日 2015-05-22。

> 第十七条　行业体育协会、单项体育协会、俱乐部、健身指导站点应当依照法律、法规和章程，在体育行政部门的指导下组织开展全民健身活动。

[第 17 条 · 列明组织开展活动 · 查看 Lean 形式化](内蒙古自治区全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明组织开展活动。列明的体育组织应遵守法律、法规和章程，并在体育行政部门指导下组织活动 -/
def fitnessActivityCompliant
    (lawful followsCharter underSportsGuidance : Bool) : Prop :=
  lawful = true ∧ followsCharter = true ∧ underSportsGuidance = true

theorem fitnessActivity_requiresGuidance (lawful followsCharter underSportsGuidance : Bool)
    (compliant : fitnessActivityCompliant lawful followsCharter underSportsGuidance) :
    underSportsGuidance = true :=
  compliant.2.2

example : fitnessActivityCompliant true true true := by unfold fitnessActivityCompliant; decide
example : ¬ fitnessActivityCompliant true true false := by unfold fitnessActivityCompliant; decide
```

</details>

> 第五十六条　违反本条例第四十七条规定，不具备条件从事国民体质测定的，由旗县级以上人民政府体育行政部门给予警告，责令限期改正。

[第 56 条 · 行政机关和处理措施 · 查看 Lean 形式化](内蒙古自治区全民健身条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关和处理措施。不具备第四十七条所需条件而从事测定时，由旗县级以上人民政府体育行政部门给予警告并责令限期改正 -/
abbrev assessmentEnforcementApplies
    (engagesInAssessment qualified eligibleSportsAuthority : Bool) : Prop :=
  engagesInAssessment = true ∧ qualified = false ∧ eligibleSportsAuthority = true

def assessmentMeasures
    (engagesInAssessment qualified eligibleSportsAuthority : Bool) : List String :=
  if assessmentEnforcementApplies engagesInAssessment qualified eligibleSportsAuthority
  then ["警告", "责令限期改正"] else []

theorem unauthorizedAssessment_requiresBothMeasures
    (engagesInAssessment qualified eligibleSportsAuthority : Bool)
    (applies : assessmentEnforcementApplies engagesInAssessment qualified eligibleSportsAuthority) :
    assessmentMeasures engagesInAssessment qualified eligibleSportsAuthority =
      ["警告", "责令限期改正"] := by
  simp [assessmentMeasures, applies]

example : assessmentMeasures true false true = ["警告", "责令限期改正"] := by decide
example : assessmentMeasures true true true = [] := by decide
```

</details>

### [内蒙古自治区公共信用信息管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28)

索引公布日 2021-03-30，施行日 2021-06-01。

> 第十三条　增信信息是指可以提升信息主体信誉和社会认可度的信息，包括下列内容：
> （一）参与志愿服务、慈善捐赠等公益活动的信息；
> （二）依法获得表彰奖励的信息；
> （三）国家和自治区级诚信单位或者诚信个人的信息；
> （四）监督管理部门按照行业监督管理制度和程序认定的增信信息；
> （五）法律、法规规定的其他增信信息。

[第 13 条 · 增信信息的类别 · 查看 Lean 形式化](内蒙古自治区公共信用信息管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增信信息的类别。列举公益活动、依法表彰奖励、国家或自治区级诚信认定、依行业制度程序认定，以及法律法规规定的其他信息。 -/
structure CreditEnhancement where
  publicInterestActivity : Bool
  lawfulAward : Bool
  nationalOrRegionalIntegrity : Bool
  recognizedByRegulator : Bool
  followsIndustryRules : Bool
  followsIndustryProcedure : Bool
  otherStatutoryGround : Bool

def isCreditEnhancing (info : CreditEnhancement) : Bool :=
  info.publicInterestActivity || info.lawfulAward || info.nationalOrRegionalIntegrity ||
    (info.recognizedByRegulator && info.followsIndustryRules && info.followsIndustryProcedure) ||
    info.otherStatutoryGround

theorem industryRecognitionQualifies (info : CreditEnhancement)
    (hRegulator : info.recognizedByRegulator = true)
    (hRules : info.followsIndustryRules = true)
    (hProcedure : info.followsIndustryProcedure = true) :
    isCreditEnhancing info = true := by
  simp [isCreditEnhancing, hRegulator, hRules, hProcedure]

example : isCreditEnhancing ⟨false, false, false, true, true, true, false⟩ = true := by decide
example : isCreditEnhancing ⟨false, false, false, true, true, false, false⟩ = false := by decide
```

</details>

> 第三十四条　信息主体有权知晓与其相关的公共信用信息的归集、应用等情况，以及公共信用信息报告载明的信息来源和变动理由。
> 向信息主体提供相关服务，不得捆绑信息归集、采集事项，强迫信息主体接受。

[第 34 条 · 信息主体服务中的捆绑强迫 · 查看 Lean 形式化](内蒙古自治区公共信用信息管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息主体服务中的捆绑强迫。提供相关服务时，禁止捆绑信息归集、采集事项并强迫信息主体接受。 -/
def prohibitedServiceBundling (providesService bundlesAggregation bundlesCollection
    forcesAcceptance : Bool) : Bool :=
  providesService && (bundlesAggregation || bundlesCollection) && forcesAcceptance

theorem forcedCollectionBundleProhibited (bundlesAggregation : Bool) :
    prohibitedServiceBundling true bundlesAggregation true true = true := by
  simp [prohibitedServiceBundling]

example : prohibitedServiceBundling true false true true = true := by decide
example : prohibitedServiceBundling true true false false = false := by decide
example : prohibitedServiceBundling false true true true = false := by decide
```

</details>

### [内蒙古自治区公共图书馆条例](https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5)

索引公布日 2022-07-28，施行日 2022-09-01。

> 第十条　公共图书馆应当重视现代化设备的应用，建立和引进数据库，通过计算机检索，实现文献信息服务的网络自动化。

[第 10 条 · 公共图书馆文献信息服务 · 查看 Lean 形式化](内蒙古自治区公共图书馆条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共图书馆文献信息服务。分别记录现代化设备应用受到重视、建立数据库、引进数据库和通过计算机检索实现网络自动化的要求 -/
def meetsNetworkServiceRequirements
    (equipmentApplicationEmphasized databaseBuilt databaseIntroduced
      automatedThroughComputerRetrieval : Bool) : Bool :=
  equipmentApplicationEmphasized && databaseBuilt && databaseIntroduced &&
    automatedThroughComputerRetrieval

theorem buildingDatabaseDoesNotReplaceIntroduction
    (equipmentApplicationEmphasized automatedThroughComputerRetrieval : Bool) :
    meetsNetworkServiceRequirements equipmentApplicationEmphasized true false
      automatedThroughComputerRetrieval = false := by
  simp [meetsNetworkServiceRequirements]

example : meetsNetworkServiceRequirements true true true true = true := by decide
example : meetsNetworkServiceRequirements true true true false = false := by decide
```

</details>

> 第二十条　违反本条例规定的行为，《中华人民共和国公共图书馆法》《中华人民共和国公共文化服务保障法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 20 条 · 国家法律法规的处罚衔接 · 查看 Lean 形式化](内蒙古自治区公共图书馆条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家法律法规的处罚衔接。行为违反本条例且国家有关法律法规已经对该行为作出具体处罚规定时，从其规定 -/
inductive NationalPenaltyProvision
  | none
  | general
  | specific

def followsNationalPenaltyProvision
    (violatesRegulation : Bool) (provision : NationalPenaltyProvision) : Bool :=
  violatesRegulation && match provision with
    | .specific => true
    | .none | .general => false

theorem generalProvisionDoesNotTriggerReferral (violatesRegulation : Bool) :
    followsNationalPenaltyProvision violatesRegulation .general = false := by
  simp [followsNationalPenaltyProvision]

example : followsNationalPenaltyProvision true .specific = true := by decide
example : followsNationalPenaltyProvision false .specific = false := by decide
```

</details>

### [内蒙古自治区公司职工董事职工监事条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第六条　有限责任公司和股份有限公司董事会成员为三人以上，其成员中可以有职工董事。职工人数三百人以上的有限责任公司和股份有限公司，除依法设监事会并有职工代表的外，其董事会成员中应当有职工董事。国有独资公司董事会成员中应当有职工董事。
> 职工董事可以进入董事会的审计委员会。国有独资公司进入审计委员会的职工董事，应当熟悉财务会计、审计、风险管控等业务。
> 设立监事会的有限责任公司和股份有限公司，应当有适当比例的职工监事，监事会成员中职工监事的比例不得低于三分之一，具体比例由公司章程规定。

[第 6 条 · 第一款关于董事会必须有职工董事的情形 · 查看 Lean 形式化](内蒙古自治区公司职工董事职工监事条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于董事会必须有职工董事的情形。有限责任公司和股份有限公司职工达到三百人时，依法设有含职工代表的监事会构成例外，国有独资公司的独立要求仍适用 -/
def employeeDirectorRequired (employees : Nat)
    (legallyEstablishedSupervisoryBoardWithEmployeeRepresentative whollyStateOwned : Bool) : Bool :=
  whollyStateOwned ||
    (decide (300 ≤ employees) && !legallyEstablishedSupervisoryBoardWithEmployeeRepresentative)

theorem whollyStateOwnedCompanyRequiresEmployeeDirector (employees : Nat) :
    employeeDirectorRequired employees true true = true := by
  simp [employeeDirectorRequired]

example : employeeDirectorRequired 300 false false = true := by decide
example : employeeDirectorRequired 299 false false = false := by decide
example : employeeDirectorRequired 300 true false = false := by decide
```

</details>

> 第十三条　职工董事、职工监事因患病、岗位变动、解除劳动合同等原因不能履行职责，或者主动请辞的，由职工代表大会或者职工大会审议，终止其任职资格。
> 职工董事、职工监事劳动合同依法终止，或者被依法留置、追究刑事责任的，其任职资格自动终止。

[第 13 条 · 任职资格的审议终止与自动终止事由 · 查看 Lean 形式化](内蒙古自治区公司职工董事职工监事条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任职资格的审议终止与自动终止事由。不能履职或者主动请辞属于职工代表大会或职工大会审议终止的事由，劳动合同依法终止、依法留置、依法追究刑事责任分别触发自动终止 -/
structure QualificationEvents where
  unableToPerform : Bool
  voluntarilyResigned : Bool
  employmentContractLegallyEnded : Bool
  lawfullyPlacedInLiuzhi : Bool
  heldCriminallyResponsible : Bool

def qualificationTerminationRequiresAssemblyReview (e : QualificationEvents) : Bool :=
  e.unableToPerform || e.voluntarilyResigned

def qualificationTerminatesAutomatically (e : QualificationEvents) : Bool :=
  e.employmentContractLegallyEnded || e.lawfullyPlacedInLiuzhi || e.heldCriminallyResponsible

theorem resignationAloneCallsForDeliberation (unableToPerform : Bool) :
    qualificationTerminationRequiresAssemblyReview ⟨unableToPerform, true, false, false, false⟩ = true ∧
    qualificationTerminatesAutomatically ⟨unableToPerform, true, false, false, false⟩ = false := by
  simp [qualificationTerminationRequiresAssemblyReview, qualificationTerminatesAutomatically]

example : qualificationTerminatesAutomatically ⟨false, false, true, false, false⟩ = true := by decide
example : qualificationTerminatesAutomatically ⟨true, true, false, false, false⟩ = false := by decide
example : qualificationTerminationRequiresAssemblyReview ⟨false, false, true, false, false⟩ = false := by decide
```

</details>

### [内蒙古自治区公安机关警务辅助人员条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43)

索引公布日 2024-07-25，施行日 2024-09-01。

> 第十八条　盟行政公署、设区的市以上人民政府公安机关应当会同有关部门，在核定的辅警用人额度内，制定辅警招聘计划，报同级人民政府批准。
> 盟行政公署、设区的市人民政府公安机关应当将辅警招聘使用情况向自治区人民政府公安机关备案。

[第 18 条 · 第一款的招聘计划核定和报批 · 查看 Lean 形式化](内蒙古自治区公安机关警务辅助人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的招聘计划核定和报批。核对核定额度、会同有关部门制定计划和同级政府批准三个条件。 -/
def recruitmentPlanChecks (planned quota : Nat)
    (jointlyPrepared sameLevelGovernmentApproved : Bool) : Bool :=
  decide (planned ≤ quota) && jointlyPrepared && sameLevelGovernmentApproved

theorem overQuotaFailsRecruitmentPlan (planned quota : Nat) (h : quota < planned) :
    recruitmentPlanChecks planned quota true true = false := by
  simp [recruitmentPlanChecks, Nat.not_le_of_lt h]

example : recruitmentPlanChecks 3 3 true true = true := by decide
example : recruitmentPlanChecks 2 3 true false = false := by decide
```

</details>

> 第二十二条　招聘辅警，同等条件下优先聘用下列人员：
> （一）烈士的遗属，因公牺牲军人、人民警察和辅警的遗属；
> （二）退役军人、退出国家综合性消防救援队伍的救援人员；
> （三）见义勇为人员；
> （四）警察类院校或者政法类专业的毕业生；
> （五）具有岗位所需专业资质或者专门技能的人员；
> （六）国家和自治区规定优先聘用的其他情形。
> 对前款第一项、第二项可以单列计划，定向招聘。

[第 22 条 · 第一款的同等条件优先聘用 · 查看 Lean 形式化](内蒙古自治区公安机关警务辅助人员条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的同等条件优先聘用。同等条件与任一条列优先情形同时满足才触发优先聘用。 -/
def recruitmentPreference (equalConditions survivor formerService exemplaryAct
    relevantGraduate relevantQualification otherPriority : Bool) : Bool :=
  equalConditions &&
    (survivor || formerService || exemplaryAct ||
      relevantGraduate || relevantQualification || otherPriority)

theorem unequalConditionsDisablePreference
    (survivor formerService exemplaryAct relevantGraduate relevantQualification otherPriority : Bool) :
    recruitmentPreference false survivor formerService exemplaryAct
      relevantGraduate relevantQualification otherPriority = false := by
  rfl

example : recruitmentPreference true false false false false true false = true := by decide
example : recruitmentPreference true false false false false false false = false := by decide
```

</details>

### [内蒙古自治区公证条例](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第三条　旗县级以上人民政府司法行政部门依法对公证机构、公证员和公证协会进行监督指导。
> 自治区公证协会，盟、设区的市的公证协会依照《中华人民共和国公证法》和协会章程开展活动，对公证机构和公证员的执业活动进行监督。

[第 3 条 · 公证协会的执业监督范围 · 查看 Lean 形式化](内蒙古自治区公证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公证协会的执业监督范围。根据本条第二款，自治区、盟、设区的市的公证协会监督公证机构和公证员的执业活动 -/
inductive AssociationLevel where
  | autonomousRegion
  | league
  | districtedCity
  | other

inductive AssociationSupervisionTarget where
  | notarialInstitution
  | notary
  | other

def associationPracticeCovered (level : AssociationLevel)
    (target : AssociationSupervisionTarget) (professionalActivity : Bool) : Bool :=
  (match level with
   | .autonomousRegion | .league | .districtedCity => true
   | .other => false) &&
  (match target with
   | .notarialInstitution | .notary => true
   | .other => false) && professionalActivity

theorem associationPracticeOversight (level : AssociationLevel)
    (target : AssociationSupervisionTarget) :
    associationPracticeCovered level target false = false := by
  simp [associationPracticeCovered]

example : associationPracticeCovered .league .notary true = true := by decide
example : associationPracticeCovered .districtedCity .notarialInstitution false = false := by
  decide
```

</details>

> 第四条　自治区人民政府司法行政部门对公证机构的下列事项实施监督：
> （一）公证机构保持法定设立条件的情况；
> （二）公证机构执行应当报批或者备案事项的情况；
> （三）公证机构和公证员的执业情况；
> （四）公证质量的监控情况；
> （五）法律、法规规定的其他监督检查事项。

[第 4 条 · 自治区司法行政部门监督公证机构的事项 · 查看 Lean 形式化](内蒙古自治区公证条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区司法行政部门监督公证机构的事项。法定设立条件、报批或备案、执业及质量监控属于列举事项，其余事项须由法律或法规规定 -/
inductive NotarialOversightMatter where
  | establishmentConditions
  | approvalOrFiling
  | professionalPractice
  | qualityMonitoring
  | other

def notarialOversightCovered (matter : NotarialOversightMatter)
    (providedByLaw providedByRegulation : Bool) : Bool :=
  match matter with
  | .establishmentConditions | .approvalOrFiling | .professionalPractice
  | .qualityMonitoring => true
  | .other => providedByLaw || providedByRegulation

theorem additionalOversightGround (law regulation : Bool) :
    notarialOversightCovered .other law regulation = true ↔
      law = true ∨ regulation = true := by
  simp [notarialOversightCovered]

example : notarialOversightCovered .qualityMonitoring false false = true := by decide
example : notarialOversightCovered .other false false = false := by decide
example : notarialOversightCovered .other false true = true := by decide
```

</details>

### [内蒙古自治区公路工程质量监督条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89)

索引公布日 2025-07-24，施行日 2025-09-15。

> 第二十三条　经审批或者核准的勘察、设计文件不得擅自修改，确需修改的，应当按照国家、自治区有关规定执行。

[第 23 条 · 经审批或者核准的勘察设计文件 · 查看 Lean 形式化](内蒙古自治区公路工程质量监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经审批或者核准的勘察设计文件。禁止擅自修改，确需修改时应按国家及自治区有关规定执行 -/
def designChangeBlocked (approved ratified necessary nationalCompliant regionalCompliant : Bool) : Prop :=
  (approved = true ∨ ratified = true) ∧
    ¬ (necessary = true ∧ nationalCompliant = true ∧ regionalCompliant = true)

theorem regionalComplianceRequired (approved : Bool) :
    designChangeBlocked approved true true true false := by
  simp [designChangeBlocked]

example : designChangeBlocked true false false true true := by unfold designChangeBlocked; decide
example : ¬ designChangeBlocked false true true true true := by unfold designChangeBlocked; decide
```

</details>

> 第三十九条　旗县级以上人民政府交通运输主管部门所属的质量监督机构从事质量监督的专业技术人员数量不少于本单位职工总数的百分之七十，且专业结构配置合理，满足质量监督工作需要。

[第 39 条 · 质量监督机构人员配置 · 查看 Lean 形式化](内蒙古自治区公路工程质量监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量监督机构人员配置。从事质量监督的专业技术人员至少占全部职工百分之七十，且专业结构合理并满足工作需要 -/
def qualityStaffingCompliant (technical total : Nat) (balanced meetsNeeds : Bool) : Prop :=
  70 * total ≤ 100 * technical ∧ balanced = true ∧ meetsNeeds = true

theorem headcountAloneInsufficient (technical total : Nat) (meetsNeeds : Bool) :
    ¬ qualityStaffingCompliant technical total false meetsNeeds := by
  simp [qualityStaffingCompliant]

example : qualityStaffingCompliant 7 10 true true := by unfold qualityStaffingCompliant; decide
example : ¬ qualityStaffingCompliant 6 10 true true := by unfold qualityStaffingCompliant; decide
example : ¬ qualityStaffingCompliant 7 10 true false := by unfold qualityStaffingCompliant; decide
```

</details>

### [内蒙古自治区公路条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f)

索引公布日 2026-09-19，施行日 2026-10-01。

> 第二十四条　公路用地范围按照以下标准确定：
> （一）公路路堤两侧排水沟外边缘（无排水沟时为路堤或护坡道坡脚）以外，或路堑坡顶截水沟外边缘（无截水沟为坡顶）以外不少于1米范围内的土地；
> （二）实际征收土地超过上述规定的，其用地范围以实际征收土地范围为准。
> 本条例实施前公路的用地范围与上述规定不一致的，按照现状范围确定。

[第 24 条 · 公路用地范围的确定顺序 · 查看 Lean 形式化](内蒙古自治区公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路用地范围的确定顺序。通常从条文所列适用边缘向外划定不少于一米。实际征地范围超过通常范围时采用实际征地范围。条例实施前公路的用地范围与前述规定不一致时采用现状范围。 -/
inductive RoadLandExtent where
  | current
  | actualExpropriation
  | standard (minimumOutwardCm : Nat)
  deriving DecidableEq

def roadLandExtent (priorRoad inconsistent exceedsStandard : Bool) : RoadLandExtent :=
  if priorRoad && inconsistent then .current
  else if exceedsStandard then .actualExpropriation
  else .standard 100

theorem priorInconsistentRoadUsesCurrentExtent (exceedsStandard : Bool) :
    roadLandExtent true true exceedsStandard = .current := by
  rfl

example : roadLandExtent true true true = .current := by decide
example : roadLandExtent true false true = .actualExpropriation := by decide
example : roadLandExtent false false false = .standard 100 := by decide
```

</details>

> 第四十一条　自治区人民政府交通运输主管部门应当在收费公路终止收费前6个月，对公路组织鉴定和验收，达不到良好技术状态要求的，公路经营管理者应当采取养护措施，使其达到规定要求，养护费用由公路经营管理者承担。

[第 41 条 · 收费公路终止收费前验收和不达标养护 · 查看 Lean 形式化](内蒙古自治区公路条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费公路终止收费前验收和不达标养护。交通运输主管部门应在收费公路终止收费前六个月组织鉴定和验收。技术状态不达良好要求时，公路经营管理者应采取养护措施使其达标并承担养护费用。 -/
def tollRoadAssessmentDue (tollRoadEnding : Bool) (monthsBeforeEnd : Nat) : Bool :=
  tollRoadEnding && (monthsBeforeEnd == 6)

def tollRoadOperatorMustMaintainAndPay (tollRoadEnding goodTechnicalState : Bool) : Bool :=
  tollRoadEnding && !goodTechnicalState

theorem sixMonthAssessmentAndFailedStateDuties :
    tollRoadAssessmentDue true 6 = true ∧ tollRoadOperatorMustMaintainAndPay true false = true := by
  decide

example : tollRoadAssessmentDue true 6 = true := by decide
example : tollRoadAssessmentDue true 5 = false := by decide
example : tollRoadOperatorMustMaintainAndPay true false = true := by decide
example : tollRoadOperatorMustMaintainAndPay true true = false := by decide
```

</details>

### [内蒙古自治区养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223)

索引公布日 2021-11-16，施行日 2022-01-01。

> 第十条　盟行政公署、设区的市人民政府和旗县级人民政府民政部门应当会同同级自然资源、住房和城乡建设等部门，根据国土空间规划，统筹考虑人口、公共服务资源、养老服务需求等因素，编制养老服务设施规划，报本级人民政府批准实施。

[第 10 条 · 养老服务设施规划 · 查看 Lean 形式化](内蒙古自治区养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施规划。民政部门应会同同级有关部门，根据国土空间规划统筹人口、公共服务资源及养老服务需求等因素编制设施规划，报本级政府批准实施。模型检验原文明列的因素和程序。 -/
def listedFacilityPlanRequirements (jointPreparation basedOnSpatialPlan populationConsidered
    resourcesConsidered needsConsidered approvedBySameLevelGovernment : Bool) : Bool :=
  jointPreparation && basedOnSpatialPlan && populationConsidered && resourcesConsidered &&
    needsConsidered && approvedBySameLevelGovernment

theorem planWithoutApprovalFails :
    listedFacilityPlanRequirements true true true true true false = false := by decide

example : listedFacilityPlanRequirements true true true true true true = true := by decide
example : listedFacilityPlanRequirements true true true false true true = false := by decide
```

</details>

> 第七十九条　违反本条例第六十六条规定，未依法办理登记等相关手续开展养老服务活动的，由旗县级以上人民政府民政、市场监督管理等部门依法处理。

[第 79 条 · 养老服务活动登记等手续 · 查看 Lean 形式化](内蒙古自治区养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务活动登记等手续。违反第六十六条，未依法办理登记等相关手续并开展养老服务活动的，由旗县级以上民政、市场监督管理等部门依法处理。 -/
def article79HandlingTriggered (conductsElderCareActivity requiredFormalitiesCompleted : Bool) : Bool :=
  conductsElderCareActivity && !requiredFormalitiesCompleted

theorem noActivityDoesNotTriggerArticle79 (completed : Bool) :
    article79HandlingTriggered false completed = false := by cases completed <;> decide

example : article79HandlingTriggered true false = true := by decide
example : article79HandlingTriggered true true = false := by decide
```

</details>

### [内蒙古自治区农业节水灌溉条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4)

索引公布日 2020-11-26，施行日 2020-11-26。

> 第十二条　新建、改建、扩建的农业灌溉建设项目，在向水行政主管部门报送取水许可申请时，应当提交建设项目水资源论证报告书，不需要编制建设项目水资源论证报告书的，应当提交建设项目水资源论证表。

[第 12 条 · 农业灌溉建设项目取水许可申请 · 查看 Lean 形式化](内蒙古自治区农业节水灌溉条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业灌溉建设项目取水许可申请。对新建、改建、扩建项目按是否需要编制论证报告书确定提交材料。 -/
inductive IrrigationProjectKind where
  | newBuild | reconstruction | expansion | other

inductive AssessmentDocument where
  | report | form
  deriving DecidableEq

def requiredAssessment (kind : IrrigationProjectKind) (reportRequired : Bool) :
    Option AssessmentDocument :=
  match kind with
  | .other => none
  | .newBuild | .reconstruction | .expansion =>
    some (if reportRequired then .report else .form)

theorem expandedProjectNeedsForm :
    requiredAssessment .expansion false = some .form := rfl

example : requiredAssessment .newBuild true = some .report := by decide
example : requiredAssessment .reconstruction false ≠ some .report := by decide
```

</details>

> 第三十三条　违反本条例第十八条规定，拒不缴纳或者拖欠水费的，由旗县级以上人民政府水行政主管部门责令其限期缴纳；逾期不缴纳的，自滞纳之日起按日加收滞纳部分千分之二的滞纳金。

[第 33 条 · 水费逾期缴纳 · 查看 Lean 形式化](内蒙古自治区农业节水灌溉条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水费逾期缴纳。经责令限期缴纳仍逾期不缴的，以千分之一货币单位计量滞纳金。 -/
def surchargeInThousandths (unpaid days : Nat) (missedPaymentDeadline : Bool) : Nat :=
  if missedPaymentDeadline then unpaid * (2 * days) else 0

theorem threeDaySurcharge (unpaid : Nat) :
    surchargeInThousandths unpaid 3 true = unpaid * 6 := rfl

example : surchargeInThousandths 1000 3 true = 6000 := by decide
example : surchargeInThousandths 1000 3 false = 0 := by decide
```

</details>

### [内蒙古自治区农作物种子条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b)

索引公布日 2025-05-29，施行日 2025-07-01。

> 第二十六条　专业合作组织或者个人从事以营利为目的的代购、团购、统一供种等活动，应当依法办理农作物种子生产经营许可证或者经营备案。

[第 26 条 · 经营许可或备案的适用 · 查看 Lean 形式化](内蒙古自治区农作物种子条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可或备案的适用。专业合作组织或个人以营利为目的从事代购、团购、统一供种等活动，应当依法办理许可或备案。 -/
def commercialServiceMeetsRule
    (coveredActor forProfit coveredActivity licensed filed : Bool) : Bool :=
  !(coveredActor && forProfit && coveredActivity) || licensed || filed

theorem commercialServiceAllowsEitherRoute (licensed filed : Bool) :
    commercialServiceMeetsRule true true true licensed filed = (licensed || filed) := by
  rfl

example : commercialServiceMeetsRule true true true true false = true := by decide
example : commercialServiceMeetsRule true true true false true = true := by decide
example : commercialServiceMeetsRule true true true false false = false := by decide
example : commercialServiceMeetsRule true false true false false = true := by decide
```

</details>

> 第三十一条　种子生产经营者不得故意关闭经营场所躲避执法检查，不得拒绝、阻挠执法人员检查生产经营场所，不得故意隐瞒或者拒绝提供种子生产经营信息。

[第 31 条 · 生产经营者配合行政检查 · 查看 Lean 形式化](内蒙古自治区农作物种子条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营者配合行政检查。禁止故意闭店躲避执法检查、拒绝阻挠检查，以及故意隐瞒或拒绝提供生产经营信息。 -/
def inspectionActProhibited
    (operator deliberateClosure refusalOrObstruction concealmentOrRefusal : Bool) : Bool :=
  operator && (deliberateClosure || refusalOrObstruction || concealmentOrRefusal)

theorem inspectionProhibitionTriggeredByAnyAct
    (closure obstruction information : Bool) :
    inspectionActProhibited true closure obstruction information = true ↔
      closure = true ∨ obstruction = true ∨ information = true := by
  cases closure <;> cases obstruction <;> cases information <;>
    simp [inspectionActProhibited]

example : inspectionActProhibited true false true false = true := by decide
example : inspectionActProhibited true false false true = true := by decide
example : inspectionActProhibited true false false false = false := by decide
```

</details>

### [内蒙古自治区农村牧区公路条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73)

索引公布日 2025-07-24，施行日 2025-09-15。

> 第十六条　农村牧区公路建设项目按照规模、功能、技术复杂程度等因素，分为重要农村牧区公路建设项目和一般农村牧区公路建设项目。技术等级二级以上农村牧区公路建设项目和隧道、大型桥梁建设项目为重要农村牧区公路建设项目，其他项目为一般农村牧区公路建设项目。
> 重要农村牧区公路建设项目应当按照国家规定的基本建设程序和有关规定进行。一般农村牧区公路建设项目可以简化建设程序实施。

[第 16 条 · 重要项目 · 查看 Lean 形式化](内蒙古自治区农村牧区公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要项目。二级及以上公路项目、隧道项目或大型桥梁项目属于重要项目，适用国家规定的基本建设程序 -/
def majorRoadProject (gradeAtLeastSecond tunnel largeBridge : Bool) : Bool :=
  gradeAtLeastSecond || tunnel || largeBridge

theorem tunnelIsMajor (gradeAtLeastSecond largeBridge : Bool) :
    majorRoadProject gradeAtLeastSecond true largeBridge = true := by
  simp [majorRoadProject]

example : majorRoadProject false false true = true := by decide
example : majorRoadProject false false false = false := by decide
```

</details>

> 第五十九条　违反本条例规定，造成农村牧区公路及其附属设施损坏的，应当按照不低于原技术标准予以修复，或者按照损毁程度予以赔偿。

[第 59 条 · 违反条例造成公路及附属设施损坏 · 查看 Lean 形式化](内蒙古自治区农村牧区公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例造成公路及附属设施损坏。适用本条时，可按不低于原技术标准修复，或按损毁程度赔偿 -/
def completesDamageRemedy (originalStandard repairedStandard : Nat)
    (compensatesByDamage : Bool) : Prop :=
  originalStandard ≤ repairedStandard ∨ compensatesByDamage = true

theorem belowStandardRequiresCompensation (original repaired : Nat) (compensated : Bool)
    (below : repaired < original) (remedy : completesDamageRemedy original repaired compensated) :
    compensated = true :=
  remedy.resolve_left (Nat.not_le_of_gt below)

example : completesDamageRemedy 4 3 true := by unfold completesDamageRemedy; decide
example : completesDamageRemedy 4 4 false := by unfold completesDamageRemedy; decide
example : ¬ completesDamageRemedy 4 3 false := by unfold completesDamageRemedy; decide
```

</details>

### [内蒙古自治区农村牧区扶贫开发条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c)

索引公布日 2012-11-29。

> 第十六条　贫困嘎查村、贫困户确定过程中的公示时间不得少于十个工作日。对公示内容有异议的，苏木乡镇人民政府或者街道办事处、嘎查村民委员会应当在十个工作日内调查核实；调查属实的，应当予以纠正。
> 任何组织和个人不得弄虚作假、瞒报收入、骗取相关扶贫政策待遇。

[第 16 条 · 贫困嘎查村和贫困户确定过程的公示 · 查看 Lean 形式化](内蒙古自治区农村牧区扶贫开发条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贫困嘎查村和贫困户确定过程的公示。公示不得少于十个工作日。公示内容有异议的，须在十个工作日内调查核实，调查属实的须纠正。 -/
def publicationCompliant
    (publicationDays inquiryDays : Nat) (objected verified corrected : Bool) : Prop :=
  10 ≤ publicationDays ∧
    (objected = true → inquiryDays ≤ 10 ∧ (verified = true → corrected = true))

theorem objectionInquiryMustFinishWithinTenDays
    (publicationDays inquiryDays : Nat) (verified corrected : Bool)
    (h : publicationCompliant publicationDays inquiryDays true verified corrected) :
    inquiryDays ≤ 10 := (h.2 rfl).1

example : publicationCompliant 10 10 true true true := by
  unfold publicationCompliant
  decide

example : ¬ publicationCompliant 12 11 true false false := by
  unfold publicationCompliant
  decide
```

</details>

> 第三十三条　国家或者自治区确定的集中连片特困地区的旗县级人民政府在不改变资金投向的前提下，可以将用于农村牧区的各类项目和资金统筹安排、集中实施。

[第 33 条 · 集中连片特困地区项目和资金统筹 · 查看 Lean 形式化](内蒙古自治区农村牧区扶贫开发条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中连片特困地区项目和资金统筹。国家或者自治区确定的集中连片特困地区旗县级人民政府，可以统筹用于农村牧区的项目和资金，前提是资金投向不变。 -/
def mayPoolRuralProjects
    (national regional countyGovernment ruralUse preservesDestination : Bool) : Bool :=
  (national || regional) && countyGovernment && ruralUse && preservesDestination

theorem changedDestinationBarsPooling (national regional countyGovernment ruralUse : Bool) :
    mayPoolRuralProjects national regional countyGovernment ruralUse false = false := by
  simp [mayPoolRuralProjects]

example : mayPoolRuralProjects false true true true true = true := rfl
example : mayPoolRuralProjects true true true true false = false := rfl
```

</details>

### [内蒙古自治区农村牧区饮用水供水条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119)

索引公布日 2026-09-19，施行日 2026-10-01。

> 第二十三条　农村牧区饮用水供水工程应当依法明晰产权，按产权归属落实管护责任。推动建立政府主导、县域统管、公司运营管护机制。

[第 23 条 · 农村牧区饮用水供水工程的产权和管护责任 · 查看 Lean 形式化](内蒙古自治区农村牧区饮用水供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村牧区饮用水供水工程的产权和管护责任。依法明晰产权，按产权归属落实管护责任。 -/
def ownershipMaintenanceCompliant (lawfullyClarified responsibilityFollowsOwnership : Bool) : Bool :=
  lawfullyClarified && responsibilityFollowsOwnership

theorem ownership_clarity_alone_insufficient :
    ownershipMaintenanceCompliant true false = false := by decide

example : ownershipMaintenanceCompliant true true = true := by decide
example : ownershipMaintenanceCompliant false true = false := by decide
```

</details>

> 第二十六条　农村牧区饮用水供水工程运行发生的税收、用电等费用，有关部门应当给予优惠。

[第 26 条 · 农村牧区饮用水供水工程运行费用 · 查看 Lean 形式化](内蒙古自治区农村牧区饮用水供水条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村牧区饮用水供水工程运行费用。有关部门应当对工程运行发生的税收、用电等费用给予优惠。 -/
inductive OperationCharge where
  | tax
  | electricity
  | other (covered : Bool)

def operationPreferenceApplies (ruralPastoralDrinkingWaterProject incurredInOperation : Bool)
    (charge : OperationCharge) : Bool :=
  ruralPastoralDrinkingWaterProject && incurredInOperation &&
    match charge with
    | .tax | .electricity => true
    | .other covered => covered

theorem listed_charge_requires_operation (charge : OperationCharge) :
    operationPreferenceApplies true false charge = false := by
  cases charge <;> rfl

example : operationPreferenceApplies true true .electricity = true := by decide
example : operationPreferenceApplies false true .tax = false := by decide
example : operationPreferenceApplies true true (.other false) = false := by decide
```

</details>

### [内蒙古自治区农牧业机械化促进条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7)

索引公布日 2018-07-26，施行日 2018-07-26。

> 第十条　自治区人民政府农牧业机械化主管部门会同本级财政、发展改革部门，根据促进农牧业结构调整、保护自然资源与生态环境、推广农牧业新技术与加快农机具更新的原则，确定、公布自治区人民政府支持推广的农牧业机械产品目录，并定期调整。
> 列入前款目录的产品，应当由农牧业机械生产者自愿提出申请，并通过农牧业机械鉴定机构的推广鉴定。

[第 10 条 · 自治区支持推广目录的产品条件 · 查看 Lean 形式化](内蒙古自治区农牧业机械化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区支持推广目录的产品条件。列入目录的产品须由生产者自愿申请并通过推广鉴定 -/
def MeetsCatalogueProductConditions (voluntaryProducerApplication passedPromotionAppraisal : Bool) : Bool :=
  voluntaryProducerApplication && passedPromotionAppraisal

theorem catalogueConditionsRequireApplicationAndAppraisal
    (voluntaryProducerApplication passedPromotionAppraisal : Bool) :
    MeetsCatalogueProductConditions voluntaryProducerApplication passedPromotionAppraisal = true ↔
      voluntaryProducerApplication = true ∧ passedPromotionAppraisal = true := by
  cases voluntaryProducerApplication <;> cases passedPromotionAppraisal <;> decide

example : MeetsCatalogueProductConditions true true = true := by decide
example : MeetsCatalogueProductConditions false true = false := by decide
example : MeetsCatalogueProductConditions true false = false := by decide
```

</details>

> 第十八条　销售农牧业机械及其零配件，应当具备与其所销售产品相应的设施、设备等条件，配备专业技术人员。

[第 18 条 · 农牧业机械及零配件的销售条件 · 查看 Lean 形式化](内蒙古自治区农牧业机械化促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农牧业机械及零配件的销售条件。销售者须具有与产品相应的设施、设备等条件并配备专业技术人员 -/
def MeetsMachinerySalesConditions (suitableFacilitiesAndEquipment professionalStaff : Bool) : Bool :=
  suitableFacilitiesAndEquipment && professionalStaff

theorem salesConditionsRequireProductResourcesAndStaff
    (suitableFacilitiesAndEquipment professionalStaff : Bool) :
    MeetsMachinerySalesConditions suitableFacilitiesAndEquipment professionalStaff = true ↔
      suitableFacilitiesAndEquipment = true ∧ professionalStaff = true := by
  cases suitableFacilitiesAndEquipment <;> cases professionalStaff <;> decide

example : MeetsMachinerySalesConditions true true = true := by decide
example : MeetsMachinerySalesConditions false true = false := by decide
example : MeetsMachinerySalesConditions true false = false := by decide
```

</details>

### [内蒙古自治区农用薄膜污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e)

索引公布日 2026-09-19，施行日 2026-10-01。

> 第六条　禁止生产、销售、使用国家明令禁止或者不符合强制性国家标准的农用薄膜。

[第 6 条 · 农用薄膜禁止行为 · 查看 Lean 形式化](内蒙古自治区农用薄膜污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农用薄膜禁止行为。农用薄膜受到国家明令禁止或不符合强制性国家标准时，禁止生产、销售及使用 -/
inductive FilmActivity where
  | production | sale | use | other

def article6Prohibits (activity : FilmActivity) (explicitlyBanned meetsStandard : Bool) : Bool :=
  match activity with
  | .production | .sale | .use => explicitlyBanned || !meetsStandard
  | .other => false

theorem noncomplianceSuffices :
    article6Prohibits .production false false = true ∧
    article6Prohibits .sale false false = true ∧
    article6Prohibits .use false false = true := by decide

example : article6Prohibits .sale true true = true := rfl
example : article6Prohibits .use false true = false := rfl
```

</details>

> 第二十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国产品质量法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 25 条 · 既有国家处罚规定的适用 · 查看 Lean 形式化](内蒙古自治区农用薄膜污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有国家处罚规定的适用。违反本条例的行为已有国家有关法律或法规具体规定处罚时，从其规定 -/
def followNationalPenalty (violates localActInNationalLaw localActInNationalRegulation : Bool) : Bool :=
  violates && (localActInNationalLaw || localActInNationalRegulation)

theorem eitherNationalSourceSuffices (law regulation : Bool)
    (specificPenalty : law = true ∨ regulation = true) :
    followNationalPenalty true law regulation = true := by
  rcases specificPenalty with h | h
  · simp [followNationalPenalty, h]
  · simp [followNationalPenalty, h]

example : followNationalPenalty true false true = true := rfl
example : followNationalPenalty true false false = false := rfl
```

</details>

### [内蒙古自治区出生缺陷防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec)

索引公布日 2024-09-27，施行日 2025-01-01。

> 第十三条　旗县级人民政府民政、卫生健康部门应当建立工作协调机制，整合服务资源，优化服务流程，推动婚姻登记机关与婚前医学检查场所就近或者毗邻设置，加强婚姻登记、婚前医学检查、生育指导等便民服务。
> 婚姻登记机关应当对办理结婚登记的育龄人员进行出生缺陷防治宣传，引导其参加婚前医学检查。

[第 13 条 · 第一款的部门协作 · 查看 Lean 形式化](内蒙古自治区出生缺陷防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的部门协作。旗县级人民政府民政、卫生健康部门须建立工作协调机制、整合服务资源、优化服务流程。 -/
def meetsDepartmentCoordinationSteps
    (mechanismEstablished resourcesIntegrated proceduresImproved : Bool) : Bool :=
  mechanismEstablished && resourcesIntegrated && proceduresImproved

theorem departmentCoordinationSteps (proceduresImproved : Bool) :
    meetsDepartmentCoordinationSteps true true proceduresImproved = proceduresImproved := rfl

example : meetsDepartmentCoordinationSteps true true true = true := rfl
example : meetsDepartmentCoordinationSteps true true false = false := rfl
example : meetsDepartmentCoordinationSteps true false true = false := rfl
```

</details>

> 第十九条　旗县级以上人民政府建立健全新生儿出生缺陷筛查、诊断、治疗、康复一体化工作机制，组织协调有关部门和医疗机构、康复机构，为出生缺陷患儿治疗和早期康复训练提供便利条件。
> 提供出生缺陷防治服务的医疗机构和康复机构为出生缺陷患儿提供早期康复服务，帮助其恢复或者补偿功能，减轻残疾程度，增强其参与社会生活的能力。

[第 19 条 · 第一款的政府组织职责 · 查看 Lean 形式化](内蒙古自治区出生缺陷防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的政府组织职责。旗县级以上人民政府建立健全一体化工作机制，并组织协调有关部门和相关机构。 -/
def meetsGovernmentCoordinationDuties
    (mechanismInPlace coordinationOrganized : Bool) : Bool :=
  mechanismInPlace && coordinationOrganized

theorem governmentCoordinationRequired (coordinationOrganized : Bool) :
    meetsGovernmentCoordinationDuties true coordinationOrganized = coordinationOrganized := rfl

example : meetsGovernmentCoordinationDuties true true = true := rfl
example : meetsGovernmentCoordinationDuties true false = false := rfl
example : meetsGovernmentCoordinationDuties false true = false := rfl
```

</details>

### [内蒙古自治区动物防疫条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第三条　旗县级以上人民政府对动物防疫工作实行统一领导，将动物防疫工作纳入国民经济和社会发展规划及年度计划，加强基层动物防疫队伍和动物防疫基础设施建设，建立健全动物防疫体系，制定并组织实施动物疫病防治规划。
> 苏木乡镇人民政府、街道办事处应当充分发挥综合保障和技术推广机构的作用，配备与本辖区养殖规模相适应的动物防疫人员，组织群众做好动物疫病预防与控制工作，嘎查村民委员会、居民委员会予以协助。

[第 3 条 · 第一款纳入规划和年度计划的职责 · 查看 Lean 形式化](内蒙古自治区动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款纳入规划和年度计划的职责。对旗县级以上人民政府，国民经济和社会发展规划与年度计划均应纳入动物防疫工作。 -/
def animalHealthPlanningDutyMet (countyLevelOrHigher inDevelopmentPlan inAnnualPlan :
    Bool) : Bool :=
  !countyLevelOrHigher || (inDevelopmentPlan && inAnnualPlan)

theorem developmentPlanAloneLeavesDutyUnmet :
    animalHealthPlanningDutyMet true true false = false := by decide

example : animalHealthPlanningDutyMet true true true = true := by decide
example : animalHealthPlanningDutyMet true false true = false := by decide
example : animalHealthPlanningDutyMet false false false = true := by decide
```

</details>

> 第四条　旗县级以上人民政府农牧主管部门负责本行政区域的动物防疫及其监督管理工作。
> 旗县级以上人民政府发展和改革、公安机关、财政、生态环境、交通运输、卫生健康、市场监督管理、林业和草原等部门，按照各自职责做好动物防疫相关工作。

[第 4 条 · 第一款农牧主管部门的辖区监督管理职责 · 查看 Lean 形式化](内蒙古自治区动物防疫条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款农牧主管部门的辖区监督管理职责。旗县级以上人民政府农牧主管部门负责本行政区域内的监督管理。 -/
def hasAnimalHealthSupervisionDuty (countyLevelOrHigher agricultureDepartment
    withinJurisdiction : Bool) : Bool :=
  countyLevelOrHigher && agricultureDepartment && withinJurisdiction

theorem supervisionDutyLimitedToOwnArea (atRequiredLevel agricultural : Bool) :
    hasAnimalHealthSupervisionDuty atRequiredLevel agricultural false = false := by
  simp [hasAnimalHealthSupervisionDuty]

example : hasAnimalHealthSupervisionDuty true true true = true := by decide
example : hasAnimalHealthSupervisionDuty true false true = false := by decide
example : hasAnimalHealthSupervisionDuty false true true = false := by decide
```

</details>

### [内蒙古自治区劳动保障监察条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa)

索引公布日 2010-03-25。

> 第七条　任何组织或者个人对违反劳动保障法律、法规或者国家其他有关规定的行为，有权向劳动保障行政部门举报。
> 劳动保障行政部门应当为举报人保密；对举报属实，为查处重大违反劳动保障法律、法规或者国家其他有关规定的行为提供主要线索和证据的举报人，给予奖励。

[第 7 条 · 举报奖励 · 查看 Lean 形式化](内蒙古自治区劳动保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励。举报属实，且为查处重大违法行为提供主要线索和证据的，给予奖励。 -/
def reportQualifiesForReward (substantiated majorViolation mainClues evidence : Bool) : Bool :=
  substantiated && majorViolation && mainClues && evidence

theorem substantiatedReportWithMainEvidenceQualifies :
    reportQualifiesForReward true true true true = true := by decide

example : reportQualifiesForReward true true true true = true := by decide
example : reportQualifiesForReward true false true true = false := by decide
example : reportQualifiesForReward true true true false = false := by decide
```

</details>

> 第二十二条　劳动者与用人单位就克扣或者无故拖欠工资报酬的具体数额、实际支付工资低于当地最低工资标准的差额或者经济补偿的具体标准存在争议的，用人单位负有提供有关支付凭证等证据的义务。
> 用人单位拒绝提供或者逾期不能提供证据的，劳动保障行政部门可以根据劳动者投诉时提供的材料及其他有关证据认定事实，责令用人单位限期支付；用人单位逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准计算，向劳动者加付赔偿金。

[第 22 条 · 责令限期支付后逾期未支付的加付赔偿金 · 查看 Lean 形式化](内蒙古自治区劳动保障监察条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令限期支付后逾期未支付的加付赔偿金。加付赔偿金按应付金额的百分之五十以上、一倍以下计算。用相同货币单位比较。 -/
def compensationMeetsRule (orderedAndOverdue : Bool) (amountDue additionalAmount : Nat) : Bool :=
  orderedAndOverdue && decide (amountDue ≤ 2 * additionalAmount ∧ additionalAmount ≤ amountDue)

theorem compensationEndpointsIncluded :
    compensationMeetsRule true 200 100 = true ∧
    compensationMeetsRule true 200 200 = true := by decide

example : compensationMeetsRule true 200 150 = true := by decide
example : compensationMeetsRule true 200 99 = false := by decide
example : compensationMeetsRule true 200 201 = false := by decide
example : compensationMeetsRule false 200 150 = false := by decide
```

</details>

### [内蒙古自治区反家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e)

索引公布日 2020-04-01，施行日 2020-05-01。

> 第十条　旗县级以上人民政府公安、民政、司法行政、教育、农牧、人力资源和社会保障、卫生健康等有关部门和人民法院、人民检察院、妇女联合会应当开展预防和制止家庭暴力业务培训和统计工作，将有关情况和统计数据定期报送同级人民政府负责妇女儿童工作的机构，并将此项工作纳入考核范围。

[第 10 条 · 旗县级以上人民政府有关部门的反家暴工作 · 查看 Lean 形式化](内蒙古自治区反家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上人民政府有关部门的反家暴工作。有关部门应开展业务培训和统计，向同级政府负责妇女儿童工作的机构定期报送有关情况和数据，并纳入考核。 -/
def departmentWorkComplete (training statistics regularReportToPeerGovernmentCommission assessment : Bool) : Bool :=
  training && statistics && regularReportToPeerGovernmentCommission && assessment

theorem regular_reporting_required (training statistics assessment : Bool) :
    departmentWorkComplete training statistics false assessment = false := by
  cases training <;> cases statistics <;> cases assessment <;> decide

example : departmentWorkComplete true true true true = true := by decide
example : departmentWorkComplete true true false true = false := by decide
```

</details>

> 第十四条　公安机关、司法行政部门、人民法院、人民检察院应当结合本部门工作职责，加强家庭暴力典型案例的收集、整理和发布工作，通过以案说法、社区普法、针对重点对象进行法治教育等多种形式，开展反家庭暴力宣传教育活动。
> 人民法院、人民检察院可以根据反家庭暴力工作实际情况向当事人所在单位或者住所地居民委员会、嘎查村民委员会提出预防家庭暴力的司法建议、检察建议，并采取适当方式有效督促建议事项得以落实。

[第 14 条 · 公安机关和司法行政部门的案例及普法职责 · 查看 Lean 形式化](内蒙古自治区反家庭暴力条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关和司法行政部门的案例及普法职责。结合部门职责，加强典型案例收集、整理和发布，并开展反家庭暴力宣传教育。 -/
def preventionWorkComplete (collectedCases organizedCases publishedCases publicEducation : Bool) : Bool :=
  collectedCases && organizedCases && publishedCases && publicEducation

theorem public_education_required (collectedCases organizedCases publishedCases : Bool) :
    preventionWorkComplete collectedCases organizedCases publishedCases false = false := by
  cases collectedCases <;> cases organizedCases <;> cases publishedCases <;> decide

example : preventionWorkComplete true true true true = true := by decide
example : preventionWorkComplete true true true false = false := by decide
```

</details>

### [内蒙古自治区司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf)

索引公布日 2025-02-13，施行日 2025-05-01。

> 第二十条　担任司法鉴定机构的负责人除符合法律、法规规定的条件外，同时应当是本机构的司法鉴定人。

[第 20 条 · 负责人任职条件 · 查看 Lean 形式化](内蒙古自治区司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责人任职条件。司法鉴定机构负责人须具备法律、法规规定的条件，同时须是本机构的司法鉴定人。 -/
def headEligible (legalConditions ownInstitutionAppraiser : Bool) : Prop :=
  legalConditions = true ∧ ownInstitutionAppraiser = true

theorem headEligible_of_legalConditions (legalConditions ownAppraiser : Bool)
    (h : legalConditions = true) :
    headEligible legalConditions ownAppraiser ↔ ownAppraiser = true :=
  ⟨And.right, fun own => ⟨h, own⟩⟩

example : headEligible true true := by
  unfold headEligible
  decide

example : ¬ headEligible true false := by
  unfold headEligible
  decide

example : ¬ headEligible false true := by
  unfold headEligible
  decide
```

</details>

> 第二十三条　司法鉴定机构、司法鉴定人有本条例第二十一条、第二十二条所列情形之一且超过十个工作日未申请注销的，自治区人民政府司法行政部门发出注销预先告知书，拟被注销司法鉴定机构或者司法鉴定人有权在五个工作日内作出陈述申辩，逾期未提出或者理由不成立的，依法办理注销登记。

[第 23 条 · 注销预先告知和陈述申辩 · 查看 Lean 形式化](内蒙古自治区司法鉴定管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注销预先告知和陈述申辩。具备列举注销情形且超过十个工作日未申请时发出预先告知书。拟被注销者有五个工作日作出陈述申辩，逾期未提出或理由不成立时依法办理注销登记。 -/
def advanceNotice (listedGround applied : Bool) (workingDays : Nat) : Prop :=
  listedGround = true ∧ applied = false ∧ 10 < workingDays

inductive DefenseStatus where
  | withinPeriod | noTimelySubmission | reasonsRejected | reasonsAccepted
  deriving DecidableEq

def cancellation (listedGround applied : Bool) (workingDays : Nat)
    (defense : DefenseStatus) : Prop :=
  advanceNotice listedGround applied workingDays ∧
    (defense = .noTimelySubmission ∨ defense = .reasonsRejected)

def defenseInTime (workingDays : Nat) : Prop := workingDays ≤ 5

theorem cancellation_timeAndMerits (listedGround applied : Bool) (days : Nat) :
    ¬ cancellation listedGround applied days .reasonsAccepted := by
  intro h
  rcases h.2 with impossible | impossible <;> cases impossible

example : cancellation true false 11 .noTimelySubmission := by
  unfold cancellation advanceNotice
  decide

example : ¬ cancellation true false 10 .reasonsRejected := by
  unfold cancellation advanceNotice
  decide

example : defenseInTime 5 := by unfold defenseInTime; decide

example : ¬ defenseInTime 6 := by unfold defenseInTime; decide
```

</details>

### [内蒙古自治区各级人民代表大会常务委员会执法检查的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e)

索引公布日 2009-07-30。

> 第九条　执法检查应当按照精干、效能的原则，组织执法检查组。常务委员会执法检查组的组成，由常务委员会主任会议确定。
> 执法检查组组成人员,从本级人民代表大会常务委员会组成人员以及本级人民代表大会有关专门委员会组成人员中确定，并可以邀请本级人民代表大会代表参加。但接受检查的法律、法规实施主管机关的本级人民代表大会代表除外。
> 执法检查组工作人员，从本级人民代表大会有关专门委员会或者常务委员会工作机构的工作人员中确定。根据需要，可以邀请下级人民代表大会常务委员会、苏木乡镇人民代表大会主席团相关人员，有关专家和法律、法规实施主管机关的人员参与具体工作。

[第 9 条 · 第二款本级人大代表受邀条件 · 查看 Lean 形式化](内蒙古自治区各级人民代表大会常务委员会执法检查的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款本级人大代表受邀条件。可以邀请本级人大代表参加执法检查组，但接受检查的法律、法规实施主管机关的本级人大代表除外。 -/
def representativeInvitation (sameLevel belongsToInspectedAgency : Bool) : Bool :=
  sameLevel && !belongsToInspectedAgency

theorem representativeInvitationIff (sameLevel memberOfAgency : Bool) :
    representativeInvitation sameLevel memberOfAgency = true ↔
      sameLevel = true ∧ memberOfAgency = false := by
  cases sameLevel <;> cases memberOfAgency <;> decide

example : representativeInvitation true false = true := by decide
example : representativeInvitation true true = false ∧
    representativeInvitation false false = false := by decide
```

</details>

> 第二十三条　执法检查中发现设立在本行政区域内负有执法责任的其他组织和单位在执法工作中存在问题的，常务委员会应当指出其执法工作中存在的问题，必要时向其上一级主管部门通报情况，同时可以向上一级人民代表大会常务委员会报告。

[第 23 条 · 指出问题及必要时通报 · 查看 Lean 形式化](内蒙古自治区各级人民代表大会常务委员会执法检查的规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指出问题及必要时通报。执法检查发现本行政区域内设立的其他负有执法责任的组织和单位存在执法问题时，常委会应指出问题，必要时向其上一级主管部门通报。 -/
def mustIdentifyProblem (inJurisdiction otherEnforcementBody problemFound : Bool) : Bool :=
  inJurisdiction && otherEnforcementBody && problemFound

def mustNotifySuperior (inJurisdiction otherEnforcementBody problemFound necessary : Bool) : Bool :=
  mustIdentifyProblem inJurisdiction otherEnforcementBody problemFound && necessary

theorem notifySuperiorIff (inJurisdiction otherEnforcementBody problemFound necessary : Bool) :
    mustNotifySuperior inJurisdiction otherEnforcementBody problemFound necessary = true ↔
      inJurisdiction = true ∧ otherEnforcementBody = true ∧ problemFound = true ∧ necessary = true := by
  cases inJurisdiction <;> cases otherEnforcementBody <;> cases problemFound <;> cases necessary <;> decide

example : mustIdentifyProblem true true true = true ∧
    mustNotifySuperior true true true true = true := by decide
example : mustIdentifyProblem true true true = true ∧
    mustNotifySuperior true true true false = false := by decide
```

</details>

### [内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae)

索引公布日 2024-05-30，施行日 2024-07-01。

> 第十条　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：
> （一）旗县级以上人民代表大会及其常务委员会制定的规范性文件；
> （二）苏木乡级人民代表大会制定的规范性文件；
> （三）设区的市人民政府制定的规章；
> （四）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
> 盟辖旗县级人民代表大会及其常务委员会制定的规范性文件应当同时报送自治区人民代表大会常务委员会、自治区人民代表大会常务委员会盟工作委员会备案。

[第 10 条 · 常委会备案报送 · 查看 Lean 形式化](内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会备案报送。第一款列举应向上一级人大常委会备案的四类文件。盟辖旗县级人大及其常委会制定的规范性文件还应同时报送自治区人大常委会及其盟工作委员会。 -/
inductive FilingCategory where
  | bannerOrCountyCongressUnderLeague
  | otherCongressAtOrAboveBannerCounty
  | sumuTownshipCongress
  | districtDividedCityGovernmentRule
  | otherwiseRequiredByLaw
  | outsideListedCategories
  deriving DecidableEq

def upperStandingCommitteeFiling : FilingCategory → Bool
  | .outsideListedCategories => false
  | _ => true

def filingRecipients (category : FilingCategory) : Bool × Bool × Bool :=
  (upperStandingCommitteeFiling category,
   decide (category = .bannerOrCountyCongressUnderLeague),
   decide (category = .bannerOrCountyCongressUnderLeague))

theorem bannerUnderLeagueRequiresBothRecipients :
    filingRecipients .bannerOrCountyCongressUnderLeague = (true, true, true) := by decide

example : filingRecipients .districtDividedCityGovernmentRule = (true, false, false) := by decide
example : filingRecipients .outsideListedCategories = (false, false, false) := by decide
```

</details>

> 第三十二条　备案审查工作机构、相关机构认为规范性文件有本条例第二十四条所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。

[第 32 条 · 备案审查中的沟通权限 · 查看 Lean 形式化](内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案审查中的沟通权限。备案审查工作机构或相关机构认为存在第二十四条所列情形之一时，可以通过会议等方式与制定机关交换意见，也可以书面询问。 -/
inductive ReviewCommunication where
  | discussion
  | briefing
  | otherOpinionExchange
  | writtenInquiry
  | outsideSpecifiedCommunications

def mayCommunicate (eligibleOffice believesListedSituationExists : Bool) :
    ReviewCommunication → Bool
  | .outsideSpecifiedCommunications => false
  | _ => eligibleOffice && believesListedSituationExists

theorem writtenInquiryRequiresAssessment (office assessment : Bool)
    (h : mayCommunicate office assessment .writtenInquiry = true) :
    assessment = true := by
  simp [mayCommunicate] at h
  exact h.2

example : mayCommunicate true true .briefing = true := by decide
example : mayCommunicate true false .writtenInquiry = false := by decide
example : mayCommunicate false true .discussion = false := by decide
```

</details>

### [内蒙古自治区各级人民代表大会选举实施细则](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef)

索引公布日 2025-09-30，施行日 2025-11-01。

> 第三十二条　自治区各级人民代表大会代表实行差额选举，代表候选人的人数应多于应选代表的名额。
> 由选民直接选举人民代表大会代表的，代表候选人的人数应多于应选代表名额三分之一至一倍；由旗县级以上的地方各级人民代表大会选举上一级人民代表大会代表的，代表候选人的人数应多于应选代表名额五分之一至二分之一。

[第 32 条 · 各级人大代表差额选举 · 查看 Lean 形式化](内蒙古自治区各级人民代表大会选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人大代表差额选举。以超额候选人数乘以分母检查比例。直接选举的超额范围为应选名额的三分之一至一倍，间接选举为五分之一至二分之一。 -/
def candidateCountValid (direct : Bool) (seats candidates : Nat) : Bool :=
  let excess := candidates - seats
  decide (seats < candidates) &&
    if direct then decide (seats ≤ 3 * excess ∧ excess ≤ seats)
    else decide (seats ≤ 5 * excess ∧ 2 * excess ≤ seats)

theorem equalCountsFail (direct : Bool) (seats : Nat) :
    candidateCountValid direct seats seats = false := by
  simp [candidateCountValid]

example : candidateCountValid true 12 16 = true := by decide
example : candidateCountValid true 12 15 = false := by decide
example : candidateCountValid false 10 12 = true := by decide
example : candidateCountValid false 10 16 = false := by decide
```

</details>

> 第三十九条　流动票箱应当由两名以上监票人负责。流动票箱的选票应当与投票站或者选举大会的选票同时开箱。

[第 39 条 · 流动票箱监票及开箱 · 查看 Lean 形式化](内蒙古自治区各级人民代表大会选举实施细则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流动票箱监票及开箱。至少两名监票人负责流动票箱，并与投票站或选举大会的选票同时开箱。 -/
def mobileBoxCompliant (observers : Nat) (openedTogether : Bool) : Bool :=
  decide (2 ≤ observers) && openedTogether

theorem oneObserverInsufficient (openedTogether : Bool) :
    mobileBoxCompliant 1 openedTogether = false := by
  simp [mobileBoxCompliant]

example : mobileBoxCompliant 2 true = true := by decide
example : mobileBoxCompliant 3 false = false := by decide
```

</details>

### [内蒙古自治区呼伦湖国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae)

索引公布日 2021-05-27，施行日 2021-05-27。

> 第二十九条　因教学科研观测需要，进入缓冲区从事非破坏性的科学研究、教学实习和标本采集活动的，应当于三十日前向保护区管理机构提交书面申请和活动计划，经保护区管理机构批准后方可进入。
> 从事前款活动的单位和个人，应当向保护区管理机构提交活动成果副本。

[第 29 条 · 因教学科研观测需要申请进入缓冲区开展所列非破坏性活动 · 查看 Lean 形式化](内蒙古自治区呼伦湖国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因教学科研观测需要申请进入缓冲区开展所列非破坏性活动。书面申请和活动计划须提前至少三十日提交并获批准 -/
def BufferEntryConditions (leadDays : Nat) (written plan approved : Bool) : Prop :=
  30 ≤ leadDays ∧ written = true ∧ plan = true ∧ approved = true

theorem earlySubmissionRequired {leadDays : Nat} {written plan approved : Bool}
    (entry : BufferEntryConditions leadDays written plan approved) : 30 ≤ leadDays :=
  entry.1

example : BufferEntryConditions 30 true true true := by unfold BufferEntryConditions; decide
example : ¬ BufferEntryConditions 29 true true true := by unfold BufferEntryConditions; decide
```

</details>

> 第三十条　在实验区从事旅游、食宿、餐饮、娱乐业等经营活动的单位和个人，应当依法办理有关手续，在保护区管理机构指定地点或者范围从事经营活动，并设置垃圾、废水处理等设施，服从保护区管理机构的监督管理。

[第 30 条 · 实验区内所列经营活动 · 查看 Lean 形式化](内蒙古自治区呼伦湖国家级自然保护区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实验区内所列经营活动。经营活动须办理手续，在指定范围内开展，设置处理设施并接受监督 -/
def OperatingConditions (formalities designated waste wastewater oversight : Bool) : Prop :=
  formalities = true ∧ designated = true ∧ waste = true ∧
  wastewater = true ∧ oversight = true

theorem wastewaterFacilityRequired {formalities designated waste wastewater oversight : Bool}
    (compliant : OperatingConditions formalities designated waste wastewater oversight) :
    wastewater = true := compliant.2.2.2.1

example : OperatingConditions true true true true true := by unfold OperatingConditions; decide
example : ¬ OperatingConditions true true true false true := by unfold OperatingConditions; decide
```

</details>

### [内蒙古自治区噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第二十条　在已建成或者在建的高速公路、城市高架、城市快速路、铁路和城市轨道交通线路等城市交通干线两侧新建噪声敏感建筑物的，应当根据国家声环境质量标准和民用建筑隔声设计相关标准保留一定的退让距离，退让距离以内区域应当进行绿化或者作为交通服务设施、仓储物流设施等非噪声敏感性应用。

[第 20 条 · 城市交通干线两侧新建噪声敏感建筑物 · 查看 Lean 形式化](内蒙古自治区噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市交通干线两侧新建噪声敏感建筑物。符合适用条件时保留退让距离，距离以内区域进行绿化或者用于非噪声敏感用途 -/
def SetbackCompliance (arterialBuiltOrUnderConstruction newSensitiveBuildingAtSide
    requiredDistanceRetained landscaped nonsensitiveUse : Prop) : Prop :=
  arterialBuiltOrUnderConstruction → newSensitiveBuildingAtSide →
    requiredDistanceRetained ∧ (landscaped ∨ nonsensitiveUse)

theorem setbackRequiresDistanceAndUse {built sensitive distance green nonsensitive : Prop}
    (h : SetbackCompliance built sensitive distance green nonsensitive)
    (hb : built) (hs : sensitive) : distance ∧ (green ∨ nonsensitive) :=
  h hb hs

example : SetbackCompliance True True True False True :=
  fun _ _ => ⟨trivial, Or.inr trivial⟩
example : ¬ SetbackCompliance True True True False False := by
  intro h
  exact (h trivial trivial).2.elim id id
```

</details>

> 第二十八条　使用家用电器、乐器或者进行文化娱乐、体育锻炼等其他家庭场所活动，应当控制音量或者采取其他有效措施，防止噪声污染。

[第 28 条 · 家庭场所活动 · 查看 Lean 形式化](内蒙古自治区噪声污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭场所活动。开展适用的家庭场所活动时，控制音量或者采取其他有效措施防止噪声污染 -/
def HomeNoiseMeasures (coveredActivity controlsVolume otherEffectiveMeasure : Prop) : Prop :=
  coveredActivity → controlsVolume ∨ otherEffectiveMeasure

theorem bothMeasuresAbsentFails {covered controls other : Prop}
    (hc : covered) (hn : ¬ controls) (ho : ¬ other) : ¬ HomeNoiseMeasures covered controls other :=
  fun h => (h hc).elim hn ho

example : HomeNoiseMeasures True False True := fun _ => Or.inr trivial
example : ¬ HomeNoiseMeasures True False False :=
  bothMeasuresAbsentFails trivial id id
```

</details>

### [内蒙古自治区固体废物污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第十七条　产生工业固体废物的开发区、工业园区应当配套建设工业固体废物集中处置场所。

[第 17 条 · 开发区和工业园区的工业固体废物集中处置场所 · 查看 Lean 形式化](内蒙古自治区固体废物污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区和工业园区的工业固体废物集中处置场所。产生工业固体废物的开发区和工业园区应当配套建设集中处置场所。 -/
def disposalSiteRequired
    (developmentZone industrialPark generatesIndustrialWaste : Bool) : Bool :=
  (developmentZone || industrialPark) && generatesIndustrialWaste

theorem industrialDisposalRequiresWasteGeneration (developmentZone industrialPark : Bool) :
    disposalSiteRequired developmentZone industrialPark false = false := by
  simp [disposalSiteRequired]

example : disposalSiteRequired false true true = true := by decide
example : disposalSiteRequired false false true = false := by decide
```

</details>

> 第二十九条　自治区人民政府根据国家有关规定，可以与周边相邻省、自治区人民政府协商建立跨区域危险废物污染的联防联控机制，统筹协调危险废物污染防治跨区域合作事项，推动危险废物污染防治工作。
> 相邻的盟行政公署、设区的市人民政府之间可以合作建设区域性危险废物集中处置设施、场所，鼓励就近转移、利用、集中处置危险废物。

[第 29 条 · 相邻盟市间合作建设区域性危险废物集中处置设施、场所 · 查看 Lean 形式化](内蒙古自治区固体废物污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相邻盟市间合作建设区域性危险废物集中处置设施、场所。相邻的盟行政公署、设区的市人民政府之间可以合作建设。 -/
inductive LocalAuthority where
  | leagueOffice
  | districtCityGovernment
  | other
  deriving DecidableEq

def listedLocalAuthority : LocalAuthority → Bool
  | .leagueOffice | .districtCityGovernment => true
  | .other => false

def regionalDisposalCooperation (adjacent : Bool) (left right : LocalAuthority) : Bool :=
  adjacent && listedLocalAuthority left && listedLocalAuthority right

theorem regionalCooperationRequiresEligibleNeighbors (adjacent : Bool) (left right : LocalAuthority)
    (eligible : regionalDisposalCooperation adjacent left right = true) :
    adjacent = true ∧ listedLocalAuthority left = true ∧ listedLocalAuthority right = true := by
  simpa [regionalDisposalCooperation, Bool.and_eq_true, and_assoc] using eligible

example : regionalDisposalCooperation true .leagueOffice .districtCityGovernment = true := by decide
example : regionalDisposalCooperation false .leagueOffice .districtCityGovernment = false := by decide
example : regionalDisposalCooperation true .leagueOffice .other = false := by decide
```

</details>

### [内蒙古自治区国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d)

索引公布日 2015-11-25。

> 第十六条　设区的市人民政府确定由市辖区人民政府作出房屋征收决定的，市辖区人民政府在作出房屋征收决定前，应当将社会稳定风险评估报告、征收补偿方案、补偿资金和产权调换房源落实情况等相关资料报设区的市人民政府后，方可作出征收决定。

[第 16 条 · 由市辖区作出征收决定时的事前报送 · 查看 Lean 形式化](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 由市辖区作出征收决定时的事前报送。在设区的市确定由市辖区作出征收决定的情形下，所列相关资料应在决定作出前报送。 -/
def listedReportsFiledBeforeDecision
    (riskAssessment compensationPlan funds exchangeHousing : Bool) : Bool :=
  riskAssessment && compensationPlan && funds && exchangeHousing

theorem missingResourceReportPrecludesDecision
    (riskAssessment compensationPlan funds : Bool) :
    listedReportsFiledBeforeDecision riskAssessment compensationPlan funds false = false := by
  cases riskAssessment <;> cases compensationPlan <;> cases funds <;> decide

example : listedReportsFiledBeforeDecision true true true true = true := rfl
example : listedReportsFiledBeforeDecision true true false true = false := rfl
```

</details>

> 第二十五条　被征收房屋的性质和面积以房屋权属证书标明的为准；被征收房屋没有房屋权属证书的，以房屋登记簿的记载为准。房屋权属证书与房屋登记簿的记载不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。
> 房屋征收范围内未经产权登记的房屋，应当由设区的市人民政府、旗县级人民政府组织住房和城乡建设、规划、国土资源等有关部门依法进行调查、认定和处理。对违法建筑和超过批准期限的临时建筑，不予补偿。

[第 25 条 · 房屋性质和面积依据 · 查看 Lean 形式化](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋性质和面积依据。无权属证书时采用登记簿记载。权属证书与登记簿冲突时，如无证据证明登记簿确有错误，采用登记簿。 -/
inductive PropertyRecordBasis where
  | ownershipCertificate
  | register
  | investigate
  | resolveRegisterError
  deriving DecidableEq

def propertyRecordBasis
    (certificate register disagree registerErrorProved : Bool) : PropertyRecordBasis :=
  match certificate, register with
  | false, false => .investigate
  | false, true => .register
  | true, false => .ownershipCertificate
  | true, true =>
      if disagree then
        if registerErrorProved then .resolveRegisterError else .register
      else .ownershipCertificate

theorem unrebuttedRegisterControlsConflict :
    propertyRecordBasis true true true false = .register := rfl

example : propertyRecordBasis false true false false = .register := rfl
example : propertyRecordBasis true true true true ≠ .register := by decide
```

</details>

> 第二十八条　被征收房屋属于公有住房，公有住房承租人符合房改政策的，可以按照房改政策购买被征收房屋，设区的市人民政府、旗县级人民政府应当对其按照被征收人予以补偿。

[第 28 条 · 符合房改政策的公有住房承租人 · 查看 Lean 形式化](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合房改政策的公有住房承租人。被征收房屋为公有住房且承租人符合房改政策时，承租人可以按该政策购买，并应按被征收人获得补偿。 -/
def qualifiesForPublicTenantTreatment
    (publicHousing eligibleTenant : Bool) : Bool :=
  publicHousing && eligibleTenant

theorem housingReformEligibilityNeedsPublicHousing (eligibleTenant : Bool) :
    qualifiesForPublicTenantTreatment false eligibleTenant = false := rfl

example : qualifiesForPublicTenantTreatment true true = true := rfl
example : qualifiesForPublicTenantTreatment true false = false := rfl
```

</details>

> 第三十条　被征收人住宅房屋建筑面积低于五十平方米，且在本市(镇)只有该套住房的，产权调换面积不得低于五十平方米，五十平方米以内不找差价；选择货币补偿的，最低补偿金额不得低于房地产价格评估机构确定的类似新建商品住宅市场价格平均售价购买五十平方米住宅的金额。

[第 30 条 · 唯一小面积住宅的最低补偿 · 查看 Lean 形式化](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 唯一小面积住宅的最低补偿。适用对象的建筑面积须严格小于五十平方米，且为其在本市镇唯一住房。选择货币补偿时，最低金额为评估单价乘五十平方米。面积输入单位为百分之一平方米，价格和补偿金额使用同一货币单位。 -/
def minimumCashForSmallSoleHome
    (areaInHundredths unitPricePerSquareMetre : Nat) (soleHome : Bool) : Option Nat :=
  if areaInHundredths < 5000 && soleHome then some (50 * unitPricePerSquareMetre)
  else none

theorem exactlyFiftyOutsideMinimum (price : Nat) :
    minimumCashForSmallSoleHome 5000 price true = none := rfl

example : minimumCashForSmallSoleHome 4999 3000 true = some 150000 := rfl
example : minimumCashForSmallSoleHome 4999 3000 false = none := rfl
```

</details>

### [内蒙古自治区国防教育条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第十一条　烈士纪念设施、革命旧址和其他具有国防教育功能的博物馆、纪念馆、科技馆、文化馆、青少年宫等场所，应当为公民接受国防教育提供便利，对有组织的国防教育活动实行优惠或者免费；被命名的全民国防教育基地，应当对军队人员、退役军人和学生免费开放，在全民国防教育日向社会免费开放。

[第 11 条 · 命名教育基地向社会及学生免费开放 · 查看 Lean 形式化](内蒙古自治区国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 命名教育基地向社会及学生免费开放。命名基地对学生免费开放，并在全民国防教育日向社会免费开放，本模型限于学生及普通公众两类 -/
def freeAdmissionForStudentOrPublic (designatedBase student educationDay : Bool) : Bool :=
  designatedBase && (student || educationDay)

theorem studentsHaveFreeAdmissionOnAnyDay (educationDay : Bool) :
    freeAdmissionForStudentOrPublic true true educationDay = true := by
  cases educationDay <;> decide

example : freeAdmissionForStudentOrPublic true false true = true := by decide
example : freeAdmissionForStudentOrPublic true false false = false := by decide
```

</details>

> 第十三条　鼓励社会组织和个人提供或者捐赠财产，资助全民国防教育的开展。使用单位对提供使用的实物应当妥善保管，使用完毕，及时归还。

[第 13 条 · 教育资助中交付使用实物的保管和归还 · 查看 Lean 形式化](内蒙古自治区国防教育条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育资助中交付使用实物的保管和归还。使用单位妥善保管交付使用的实物，使用完毕后及时归还 -/
def providedPropertyDuty (safelyKept useCompleted timelyReturn : Bool) : Bool :=
  safelyKept && (!useCompleted || timelyReturn)

theorem completedUseRequiresTimelyReturn :
    providedPropertyDuty true true false = false := by decide

example : providedPropertyDuty true false false = true := by decide
example : providedPropertyDuty true true true = true := by decide
example : providedPropertyDuty false true true = false := by decide
```

</details>

### [内蒙古自治区土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第十三条　生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当采取有效措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染。

[第 13 条 · 有毒有害物质相关活动的防污染措施 · 查看 Lean 形式化](内蒙古自治区土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有毒有害物质相关活动的防污染措施。从事规定的有毒有害物质相关活动的单位或个人，应采取有效措施防止渗漏、流失和扬散。 -/
inductive Handling where
  | production | use | storage | transport | recovery | disposal | emission | other

def listedHandling : Handling → Bool
  | .other => false
  | _ => true

def satisfiesHandlingRule (activity : Handling) (hazardous leakControl lossControl dispersionControl : Bool) : Bool :=
  !(listedHandling activity && hazardous) || (leakControl && lossControl && dispersionControl)

theorem regulatedHandlingRequiresAllProtections (activity : Handling)
    (leakControl lossControl dispersionControl : Bool) (listed : listedHandling activity = true)
    (h : satisfiesHandlingRule activity true leakControl lossControl dispersionControl = true) :
    leakControl = true ∧ lossControl = true ∧ dispersionControl = true := by
  simp [satisfiesHandlingRule, listed, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : satisfiesHandlingRule .storage true true true true = true := by decide
example : satisfiesHandlingRule .transport true true false true = false := by decide
example : satisfiesHandlingRule .other true false false false = true := by decide
```

</details>

> 第三十三条　对安全利用类和严格管控类农用地地块进行源头管控，阻断或者减少相关污染物和其他有毒有害物质进入地块。
> 对安全利用类农用地地块以及周边地区采取环境准入限制，严格控制新建、改建、扩建可能造成农用地土壤污染的项目，国家规定的重点区域重点行业排放重金属污染物的建设项目全面执行重金属重点污染物特别排放限值；已经建成的，应当督促责任人采用新技术、新工艺，减少对农用地土壤的污染。

[第 33 条 · 不同管控类别的农用地地块 · 查看 Lean 形式化](内蒙古自治区土壤污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不同管控类别的农用地地块。安全利用类和严格管控类均实施源头管控，条文另对安全利用类地块及周边地区规定环境准入限制。 -/
inductive ParcelClass where
  | safeUse | strictControl | other

def requiresSourceControl : ParcelClass → Bool
  | .safeUse | .strictControl => true
  | .other => false

def requiresAdmissionRestriction : ParcelClass → Bool
  | .safeUse => true
  | _ => false

theorem admissionRestrictionImpliesSourceControl (category : ParcelClass)
    (h : requiresAdmissionRestriction category = true) :
    requiresSourceControl category = true := by
  cases category <;> simp_all [requiresAdmissionRestriction, requiresSourceControl]

example : requiresAdmissionRestriction .safeUse = true := by decide
example : requiresSourceControl .strictControl = true := by decide
example : requiresAdmissionRestriction .strictControl = false := by decide
example : requiresSourceControl .other = false := by decide
```

</details>

### [内蒙古自治区地下水保护和管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa)

索引公布日 2026-09-19，施行日 2026-10-01。

> 第十一条　对于地下水取用水总量超过控制指标或者水位不符合控制指标的管理单元，由自治区人民政府水行政主管部门将其所在旗县（市、区）确定为取水许可限批区域，并明确限批期限和整改要求。
> 在限批期内，除城乡居民生活或者供热管网补水等特殊情形外，应当暂停审批新增取用地下水。
> 在限批期内，被限批地区旗县级人民政府应当采取整改措施。整改完成后，经自治区人民政府水行政主管部门审核，解除限批。

[第 11 条 · 取水许可限批及审批暂停 · 查看 Lean 形式化](内蒙古自治区地下水保护和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水许可限批及审批暂停。超总量指标或水位不达标触发限批划定，限批期内一般暂停新增地下水取用审批，整改完成并经主管部门审核后解除 -/
def mustDesignateRestrictedArea (used quota : Nat) (waterLevelComplies : Bool) : Prop :=
  used > quota ∨ waterLevelComplies = false

def mustSuspendGroundwaterApproval (duringRestriction newWithdrawal specialCase : Bool) : Bool :=
  duringRestriction && newWithdrawal && !specialCase

def mayLiftApprovalRestriction (rectified authorityReviewed : Bool) : Bool :=
  rectified && authorityReviewed

theorem noncomplianceTriggersRestriction (used quota : Nat) :
    mustDesignateRestrictedArea used quota false ∧
    mustSuspendGroundwaterApproval true true true = false := by
  exact ⟨Or.inr rfl, rfl⟩

example : mustDesignateRestrictedArea 101 100 true := Or.inl (by decide)
example : ¬ mustDesignateRestrictedArea 100 100 true := by
  unfold mustDesignateRestrictedArea
  decide
example : mustSuspendGroundwaterApproval true true false = true := rfl
example : mayLiftApprovalRestriction true false = false := rfl
```

</details>

> 第二十三条　下列区域应当划为限采区：
> （一）地下水开采量接近可开采量的区域；
> （二）开采地下水可能引发地质灾害或者生态损害的区域；
> （三）法律、法规规定其他需要划为限采区的区域。

[第 23 条 · 地下水限采区划定 · 查看 Lean 形式化](内蒙古自治区地下水保护和管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水限采区划定。开采量接近可开采量、开采可能引发地质灾害或生态损害、法律法规另有规定均可独立触发划定 -/
def mustDesignateRestrictedZone (nearAvailable geologicalRisk ecologicalRisk otherLegalRule : Bool) : Bool :=
  nearAvailable || geologicalRisk || ecologicalRisk || otherLegalRule

theorem hazardTriggersRestrictedZone (geologicalRisk ecologicalRisk : Bool)
    (risk : geologicalRisk = true ∨ ecologicalRisk = true) :
    mustDesignateRestrictedZone false geologicalRisk ecologicalRisk false = true := by
  rcases risk with h | h <;> simp [mustDesignateRestrictedZone, h]

example : mustDesignateRestrictedZone false false false true = true := rfl
example : mustDesignateRestrictedZone false false false false = false := rfl
```

</details>

### [内蒙古自治区地方病防治条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b)

索引公布日 2025-11-27，施行日 2025-12-01。

> 第十八条　经自治区人民政府卫生健康主管部门认定，自治区人民政府批准，应当对不适宜人群生存的地方病病区居民，采取移民等特殊措施。

[第 18 条 · 第十八条行政认定及批准 · 查看 Lean 形式化](内蒙古自治区地方病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条行政认定及批准。对不适宜人群生存的病区居民采取特殊措施的义务以卫生健康主管部门认定及自治区人民政府批准为条件 -/
def article18RequiresSpecialMeasures
    (unsuitableArea resident recognizedByHealthAuthority approvedByGovernment : Bool) : Bool :=
  unsuitableArea && resident && recognizedByHealthAuthority && approvedByGovernment

theorem specialMeasuresRequireRecognitionAndApproval
    (u r h g : Bool) (required : article18RequiresSpecialMeasures u r h g = true) :
    h = true ∧ g = true := by
  cases h <;> cases g <;> simp_all [article18RequiresSpecialMeasures]

example : article18RequiresSpecialMeasures true true true true = true := by decide
example : article18RequiresSpecialMeasures true true true false = false := by decide
```

</details>

> 第二十三条　违反本条例规定的行为，《中华人民共和国传染病防治法》《食盐加碘消除碘缺乏危害管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 23 条 · 第二十三条处罚依据 · 查看 Lean 形式化](内蒙古自治区地方病防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条处罚依据。有违反条例的行为且国家有关法律法规已有具体处罚规定时从其规定 -/
def article23RefersToNationalPenalty
    (violatesRegulation specificNationalPenalty : Bool) : Bool :=
  violatesRegulation && specificNationalPenalty

theorem nationalPenaltyRuleReferralRequiresViolation (violatesRegulation : Bool)
    (h : article23RefersToNationalPenalty violatesRegulation true = true) :
    violatesRegulation = true := by
  simpa [article23RefersToNationalPenalty] using h

example : article23RefersToNationalPenalty true true = true := by decide
example : article23RefersToNationalPenalty false true = false := by decide
```

</details>

### [内蒙古自治区地方金融监督管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f)

索引公布日 2020-09-23，施行日 2020-12-01。

> 第三十一条　地方金融组织风险隐患或者重大金融风险已经消除并具备正常经营能力、可以继续从事地方金融活动的，应当经自治区人民政府地方金融监督管理部门同意，自治区人民政府地方金融监督管理部门或者地方金融工作机构采取的相关处置措施应当及时解除。
> 地方金融组织风险隐患或者重大金融风险无法消除或者不具备正常经营能力的，应当依法终止，有关监督管理部门应当及时予以注销，并进行公示。

[第 31 条 · 风险处置后的继续经营与依法终止 · 查看 Lean 形式化](内蒙古自治区地方金融监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风险处置后的继续经营与依法终止。风险已消除、具备正常经营能力且可以继续从事地方金融活动时，继续经营须经自治区地方金融监督管理部门同意。风险无法消除或者不具备正常经营能力时应依法终止 -/
def article31MayContinue
    (riskEliminated normalCapacity canContinue regulatorAgrees : Bool) : Bool :=
  riskEliminated && normalCapacity && canContinue && regulatorAgrees

def article31MustTerminate (riskCannotBeEliminated normalCapacity : Bool) : Bool :=
  riskCannotBeEliminated || !normalCapacity

theorem article31_incapacity_requires_termination
    (riskEliminated canContinue regulatorAgrees riskCannotBeEliminated : Bool) :
    article31MayContinue riskEliminated false canContinue regulatorAgrees = false ∧
    article31MustTerminate riskCannotBeEliminated false = true := by
  simp [article31MayContinue, article31MustTerminate]

example : article31MayContinue true true true true = true := by decide
example : article31MayContinue true true true false = false := by decide
example : article31MustTerminate true true = true := by decide
example : article31MustTerminate false true = false := by decide
```

</details>

> 第五十条　依照本条例规定对地方金融组织处以罚款的，根据具体情形，可以同时对负有直接责任的董事、监事、高级管理人员处地方金融组织罚款数额百分之五以上百分之十以下罚款。

[第 50 条 · 直接责任人员并处罚款的金额范围 · 查看 Lean 形式化](内蒙古自治区地方金融监督管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员并处罚款的金额范围。按条例对地方金融组织处以罚款时，视具体情形可对负有直接责任的董事、监事、高级管理人员并处组织罚款额百分之五至百分之十的罚款，两端均包含 -/
def article50WithinPersonalFineRange
    (organizationFined directlyResponsibleOfficer : Bool) (organizationFine personalFine : Nat) : Prop :=
  organizationFined = true ∧ directlyResponsibleOfficer = true ∧
    5 * organizationFine ≤ 100 * personalFine ∧ 100 * personalFine ≤ 10 * organizationFine

theorem article50_personal_fine_bounds (organizationFine personalFine : Nat)
    (within : article50WithinPersonalFineRange true true organizationFine personalFine) :
    5 * organizationFine ≤ 100 * personalFine ∧
      100 * personalFine ≤ 10 * organizationFine :=
  within.2.2

example : article50WithinPersonalFineRange true true 10000 500 := by
  unfold article50WithinPersonalFineRange
  decide
example : article50WithinPersonalFineRange true true 10000 1000 := by
  unfold article50WithinPersonalFineRange
  decide
example : ¬ article50WithinPersonalFineRange true true 10000 1001 := by
  unfold article50WithinPersonalFineRange
  decide
example : ¬ article50WithinPersonalFineRange true false 10000 500 := by
  unfold article50WithinPersonalFineRange
  decide
```

</details>

### [内蒙古自治区城乡生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e)

索引公布日 2021-11-16，施行日 2022-01-01。

> 第二十三条　生活垃圾分为四类：
> （一）可回收物，是指适宜回收利用的生活垃圾，主要包括废纸、废塑料、废金属、废包装物、废旧纺织物、废玻璃、废弃电器电子产品、废弃家具、废纸塑铝复合包装等；
> （二）厨余垃圾，是指容易腐烂的、含有机质的生活垃圾，主要包括居民家庭产生的废弃食材、剩菜剩饭、过期食品、瓜皮果核、茶渣等厨余垃圾；饮食服务企业、单位食堂产生的餐厨垃圾；超市、农贸市场、农畜产品批发市场等废弃的蔬菜瓜果、腐肉、肉碎骨、水产品、动物内脏及其他易腐垃圾等；
> （三）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活废弃物，主要包括废电池、灯管，废药品、温度计、血压计，废油漆、杀虫剂、消毒剂及其包装物等；
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的生活垃圾。
> 盟行政公署、设区的市人民政府、旗县级人民政府生活垃圾管理部门应当根据经济社会发展水平和生活垃圾处理需要等，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，指导单位和个人准确分类投放生活垃圾。遇突发公共卫生事件等情况，生活垃圾需要进行特殊分类、消毒处理的，由生活垃圾管理部门会同卫生健康等有关部门根据需要制定相关规定并指导实施。

[第 23 条 · 其他生活垃圾的分类 · 查看 Lean 形式化](内蒙古自治区城乡生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他生活垃圾的分类。其他垃圾为生活垃圾扣除可回收物、有害垃圾和厨余垃圾后的类别。 -/
def otherHouseholdWaste (household recyclable hazardous kitchen : Bool) : Bool :=
  household && !recyclable && !hazardous && !kitchen

theorem otherWasteExcludesNamedCategories (household recyclable hazardous kitchen : Bool)
    (h : otherHouseholdWaste household recyclable hazardous kitchen = true) :
    recyclable = false ∧ hazardous = false ∧ kitchen = false := by
  cases household <;> cases recyclable <;> cases hazardous <;> cases kitchen <;>
    simp_all [otherHouseholdWaste]

example : otherHouseholdWaste true false false false = true := by decide
example : otherHouseholdWaste true false true false = false := by decide
example : otherHouseholdWaste false false false false = false := by decide
```

</details>

> 第四十五条　违反本条例规定的行为，《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 45 条 · 国家处罚规定优先适用 · 查看 Lean 形式化](内蒙古自治区城乡生活垃圾管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家处罚规定优先适用。违反本条例的行为已有国家有关法律、法规的具体处罚规定时，适用国家规定。 -/
def nationalPenaltyPriority (violatesLocalRegulation specificNationalPenalty : Bool) : Bool :=
  violatesLocalRegulation && specificNationalPenalty

theorem nationalPriorityRequiresSpecificPenalty (violatesLocalRegulation specificNationalPenalty : Bool)
    (h : nationalPenaltyPriority violatesLocalRegulation specificNationalPenalty = true) :
    specificNationalPenalty = true := by
  cases violatesLocalRegulation <;> simp_all [nationalPenaltyPriority]

example : nationalPenaltyPriority true true = true := by decide
example : nationalPenaltyPriority true false = false := by decide
example : nationalPenaltyPriority false true = false := by decide
```

</details>

### [内蒙古自治区城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6)

索引公布日 2019-05-31，施行日 2019-05-31。

> 第四十八条　建设单位或者个人应当在临时建设、临时用地批准期满前，自行拆除建筑物、构筑物，清理场地。

[第 48 条 · 临时建设或用地审批期满前恢复场地 · 查看 Lean 形式化](内蒙古自治区城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时建设或用地审批期满前恢复场地。批准期满前应自行拆除建筑物、构筑物并清场。 -/
def temporarySiteRestored (beforeExpiry buildingsRemoved structuresRemoved cleared : Bool) : Bool :=
  beforeExpiry && buildingsRemoved && structuresRemoved && cleared

theorem remainingStructurePrecludesCompletion (beforeExpiry buildingsRemoved cleared : Bool) :
    temporarySiteRestored beforeExpiry buildingsRemoved false cleared = false := by
  simp [temporarySiteRestored]

example : temporarySiteRestored true true true true = true := by decide
example : temporarySiteRestored false true true true = false := by decide
example : temporarySiteRestored true true true false = false := by decide
```

</details>

> 第六十条　镇人民政府、旗县级以上人民政府应当编制城乡规划而未组织编制，或者未按照法定程序编制、审批、修改城乡规划的，由上级人民政府责令改正，通报批评；对有关人民政府负责人和其他直接责任人员依法给予处分。

[第 60 条 · 政府编制、审批、修改城乡规划的责任 · 查看 Lean 形式化](内蒙古自治区城乡规划条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府编制、审批、修改城乡规划的责任。指定政府应编未编，或编制、审批、修改城乡规划未履行法定程序时，触发责令改正、通报批评和责任处分。 -/
def planningResponseRequired (coveredGovernment requiredToPrepare prepared badPreparation
    badApproval badAmendment : Bool) : Bool :=
  coveredGovernment &&
    ((requiredToPrepare && !prepared) || badPreparation || badApproval || badAmendment)

theorem omissionTriggersPlanningResponse (badPreparation badApproval badAmendment : Bool) :
    planningResponseRequired true true false badPreparation badApproval badAmendment = true := rfl

example : planningResponseRequired true false false false true false = true := by decide
example : planningResponseRequired true true true false false false = false := by decide
example : planningResponseRequired false true false true true true = false := by decide
```

</details>

### [内蒙古自治区城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第五条　房地产开发企业按照企业条件分为两个资质等级，实行分级审批。一级资质由自治区人民政府住房和城乡建设主管部门初审，报国务院住房和城乡建设主管部门审批。二级资质由自治区住房和城乡建设主管部门或者其确定的盟行政公署、设区的市人民政府住房和城乡建设主管部门或者房地产开发资质审批部门审批。

[第 5 条 · 房地产开发企业资质分级审批 · 查看 Lean 形式化](内蒙古自治区城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产开发企业资质分级审批。一级由自治区住建主管部门初审并报国务院住建主管部门审批，二级由自治区住建主管部门或其确定的列举部门审批 -/
inductive DevelopmentQualificationGrade where
  | first | second

inductive QualificationAuthority where
  | stateCouncilHousing | regionalHousing | leagueAdministration | cityHousing | qualificationOffice
  deriving DecidableEq

def qualificationRoute (grade : DevelopmentQualificationGrade) (regionalReview : Bool)
    (authority : QualificationAuthority) (regionDesignated : Bool) : Prop :=
  match grade with
  | .first => regionalReview = true ∧ authority = .stateCouncilHousing
  | .second => authority = .regionalHousing ∨
      (regionDesignated = true ∧
        (authority = .leagueAdministration ∨ authority = .cityHousing ∨ authority = .qualificationOffice))

theorem firstGradeRequiresRegionalReview {regionalReview authority regionDesignated}
    (h : qualificationRoute .first regionalReview authority regionDesignated) :
    regionalReview = true ∧ authority = .stateCouncilHousing := h

example : qualificationRoute .second false .cityHousing true := by unfold qualificationRoute; decide
example : ¬ qualificationRoute .first false .stateCouncilHousing true := by unfold qualificationRoute; decide
```

</details>

> 第十二条　房地产开发用地应当以出让方式取得。但是，法律和国务院规定可以采用划拨方式的除外。
> 土地使用权出让或者划拨前，旗县级以上人民政府自然资源主管部门和住房和城乡建设主管部门应当对下列事项提出书面意见，作为土地使用权出让或者划拨的依据之一：
> （一）房地产开发项目的性质、规模和开发期限；
> （二）规划条件；
> （三）基础设施和公共设施的建设要求；
> （四）基础设施建成后的产权界定和移交；
> （五）项目征收补偿、安置要求。

[第 12 条 · 开发用地的取得方式 · 查看 Lean 形式化](内蒙古自治区城市房地产开发经营管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发用地的取得方式。原则上以出让取得，法律和国务院规定可以划拨时适用例外 -/
inductive DevelopmentLandAcquisition where
  | grant | allocation
  deriving DecidableEq

def acquisitionModeAllowed (mode : DevelopmentLandAcquisition) (allocationAuthorized : Bool) : Prop :=
  mode = .grant ∨ (mode = .allocation ∧ allocationAuthorized = true)

theorem grantRequiredWithoutAllocationBasis {mode}
    (h : acquisitionModeAllowed mode false) : mode = .grant := by
  rcases h with grant | ⟨_, authorized⟩
  · exact grant
  · contradiction

example : acquisitionModeAllowed .allocation true := by unfold acquisitionModeAllowed; decide
example : ¬ acquisitionModeAllowed .allocation false := by unfold acquisitionModeAllowed; decide
```

</details>

### [内蒙古自治区城镇供热条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d)

索引公布日 2022-09-28，施行日 2022-10-15。

> 第十五条　新建或者更新改造供热系统的，施工单位应当依法承担供热系统的保修责任。
> 供热系统的保修期为五个供热期。保修责任未履行或者拖延履行的，供热系统的保修期不受五个供热期的限制。
> 供热保障

[第 15 条 · 新建或更新改造供热系统的五个供热期保修上限及其例外 · 查看 Lean 形式化](内蒙古自治区城镇供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建或更新改造供热系统的五个供热期保修上限及其例外。施工单位的保修责任未履行或者拖延履行时，保修期不受五个供热期限制。 -/
def warrantyWithinPeriod (period : Nat) (unperformed delayed : Bool) : Bool :=
  decide (period ≤ 5) || unperformed || delayed

theorem fifth_heating_period_limit_exception (period : Nat)
    (unperformed delayed : Bool) (afterLimit : 5 < period) :
    warrantyWithinPeriod period unperformed delayed = true ↔
      unperformed = true ∨ delayed = true := by
  have aboveLimit : ¬ period ≤ 5 := Nat.not_le_of_lt afterLimit
  simp [warrantyWithinPeriod, aboveLimit]

example : warrantyWithinPeriod 5 false false = true := by decide
example : warrantyWithinPeriod 6 false false = false := by decide
example : warrantyWithinPeriod 6 true false = true := by decide
example : warrantyWithinPeriod 6 false true = true := by decide
```

</details>

> 第二十三条　供热期内，对符合国家建筑节能标准的居住建筑，供热单位应当保证热用户室内温度全天达到18℃以上。其他民用建筑的室内温度应当达到设计规范标准。
> 盟行政公署、设区的市人民政府可以在前款规定基础上，结合当地实际，决定本行政区域供热期室内温度标准。

[第 23 条 · 供热期内符合国家建筑节能标准的居住建筑的法定基础温度标准 · 查看 Lean 形式化](内蒙古自治区城镇供热条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热期内符合国家建筑节能标准的居住建筑的法定基础温度标准。以摄氏温度全天最低值与18℃比较，18℃计入达标。 -/
def residentialHeatMeetsFloor (dailyMinimum : Int) : Prop :=
  18 ≤ dailyMinimum

theorem residential_below_floor_fails (dailyMinimum : Int)
    (belowFloor : dailyMinimum < 18) :
    ¬ residentialHeatMeetsFloor dailyMinimum := by
  exact Int.not_le.mpr belowFloor

example : residentialHeatMeetsFloor 18 := by
  unfold residentialHeatMeetsFloor
  decide

example : ¬ residentialHeatMeetsFloor 17 := by
  unfold residentialHeatMeetsFloor
  decide
```

</details>

### [内蒙古自治区城镇基本医疗保险条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8)

索引公布日 2015-11-25。

> 第八条　旗县级以上人民政府医疗保险行政部门负责本行政区域内的城镇基本医疗保险管理工作，医疗保险经办机构具体承办城镇基本医疗保险事务。
> 基层劳动保障站所协助开展城镇基本医疗保险政策宣传，办理参保登记、咨询查询等服务。
> 医疗保险经办机构的人员经费和经办医疗保险发生的基本运行费用、管理费用，由同级财政按照国家规定予以保障。

[第 8 条 · 基本医疗保险的行政管理与经办分工 · 查看 Lean 形式化](内蒙古自治区城镇基本医疗保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本医疗保险的行政管理与经办分工。旗县级以上的医保行政部门负责辖区管理，经办机构具体承办，基层劳动保障站所提供协助服务 -/
inductive InsuranceOffice where
  | administration | handlingAgency | grassrootsStation
  deriving DecidableEq

inductive InsuranceDuty where
  | territorialManagement | handling | grassrootsAssistance

def localInsuranceAssignment (atLeastBannerCounty : Bool) (duty : InsuranceDuty) :
    Option InsuranceOffice :=
  match duty with
  | .territorialManagement =>
    if atLeastBannerCounty then some .administration else none
  | .handling => some .handlingAgency
  | .grassrootsAssistance => some .grassrootsStation

theorem management_distinct_from_frontline_services
    (atLeastBannerCounty : Bool) (eligible : atLeastBannerCounty = true) :
    localInsuranceAssignment atLeastBannerCounty .territorialManagement ≠
      localInsuranceAssignment atLeastBannerCounty .handling ∧
    localInsuranceAssignment atLeastBannerCounty .territorialManagement ≠
      localInsuranceAssignment atLeastBannerCounty .grassrootsAssistance := by
  subst atLeastBannerCounty
  decide

example : localInsuranceAssignment true .handling = some .handlingAgency := by decide
example : localInsuranceAssignment false .territorialManagement = none := by decide
```

</details>

> 第二十五条　应当由旗县级以上人民政府负担的基本医疗保险费列入财政预算，按时足额拨付到位，不得拖欠。

[第 25 条 · 政府负担的基本医疗保险费拨付 · 查看 Lean 形式化](内蒙古自治区城镇基本医疗保险条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府负担的基本医疗保险费拨付。旗县级以上政府应负担的基本医疗保险费须纳入预算，并在规定时间内足额拨付 -/
def publicContributionCheck (governmentOwes : Bool) (budgeted : Bool)
    (paid required paymentDay deadline : Nat) : Bool :=
  !governmentOwes ||
    (budgeted && decide (required ≤ paid) && decide (paymentDay ≤ deadline))

theorem full_budgeted_payment_can_be_late (required paymentDay deadline : Nat)
    (late : deadline < paymentDay) :
    publicContributionCheck true true required required paymentDay deadline = false := by
  simp [publicContributionCheck, Nat.not_le_of_gt late]

example : publicContributionCheck true true 100 100 10 10 = true := by decide
example : publicContributionCheck true true 99 100 9 10 = false := by decide
```

</details>

### [内蒙古自治区城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第二十七条　新建、改建、扩建道路时，应当合理设置绿化分车带，种植行道树，保护原有树木和绿化景观。推广林荫路和林荫停车场的建设。
> 行道树应当选用遮荫效果良好，抗风性、抗病性、抗旱性强且适宜本地区的树种。
> 行道树应当按照技术规范种植，并符合行车视线、行车净空、道路照明和行人通行的要求。

[第 27 条 · 第三款行道树种植要求 · 查看 Lean 形式化](内蒙古自治区城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款行道树种植要求。种植须按技术规范，并同时满足行车视线、行车净空、道路照明、行人通行要求。 -/
def streetTreePlantingCompliant (technicalStandard visibility clearance lighting
    pedestrianPassage : Bool) : Bool :=
  technicalStandard && visibility && clearance && lighting && pedestrianPassage

theorem blockedPedestrianPassageFails (technicalStandard visibility clearance lighting : Bool) :
    streetTreePlantingCompliant technicalStandard visibility clearance lighting false = false := by
  simp [streetTreePlantingCompliant]

example : streetTreePlantingCompliant true true true true true = true := by decide
example : streetTreePlantingCompliant true true false true true = false := by decide
```

</details>

> 第二十九条　鼓励城镇道路两侧的单位庭院实施开放式绿化，特殊安全需要的除外。
> 老旧小区改造过程中应当保护原有树木，提升绿化景观，改善居住环境。
> 城镇更新改造腾出的小于一公顷的土地，倡导建成街头游园或者小微绿地。

[第 29 条 · 第三款街头游园或小微绿地倡导 · 查看 Lean 形式化](内蒙古自治区城镇绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款街头游园或小微绿地倡导。土地须由城镇更新改造腾出，且面积小于一公顷。用自然数表示整平方米。 -/
def parkConversionEncouraged (releasedByUrbanRenewal : Bool) (squareMeters : Nat) : Prop :=
  releasedByUrbanRenewal = true ∧ squareMeters < 10000

theorem oneHectareOutsideEncouragement {squareMeters : Nat} (h : 10000 ≤ squareMeters) :
    ¬ parkConversionEncouraged true squareMeters := by
  intro eligible
  exact (Nat.not_lt_of_ge h) eligible.2

example : parkConversionEncouraged true 9999 := by unfold parkConversionEncouraged; decide
example : ¬ parkConversionEncouraged true 10000 := by unfold parkConversionEncouraged; decide
example : ¬ parkConversionEncouraged false 9999 := by unfold parkConversionEncouraged; decide
```

</details>

### [内蒙古自治区基层综合行政执法条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3)

索引公布日 2020-07-23，施行日 2020-10-01。

> 第五条　基层综合行政执法工作所需经费和装备由旗县级人民政府财政予以保障。严格执行罚缴分离和收支两条线管理制度，不得以罚没款作为经费来源，不得将罚没款作为考核指标。

[第 5 条 · 罚没款的用途和考核约束 · 查看 Lean 形式化](内蒙古自治区基层综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚没款的用途和考核约束。罚没款既不得作为经费来源，也不得作为考核指标 -/
def confiscationRestriction (fundingSource performanceMetric : Bool) : Prop :=
  fundingSource = false ∧ performanceMetric = false

theorem confiscationRestriction_iff (fundingSource performanceMetric : Bool) :
    confiscationRestriction fundingSource performanceMetric ↔
      (fundingSource || performanceMetric) = false := by
  unfold confiscationRestriction
  cases fundingSource <;> cases performanceMetric <;> decide

example : confiscationRestriction false false := by
  unfold confiscationRestriction
  decide

example : ¬ confiscationRestriction false true := by
  unfold confiscationRestriction
  decide
```

</details>

> 第十六条　管辖区域相邻的基层综合行政执法机构查处行政区域接壤地区流动性的违法行为，可以约定共同管辖。约定共同管辖的，报共同的上一级人民政府备案。共同管辖区域内的违法行为，由最先发现的基层综合行政执法机构查处。
> 管辖权发生争议的，报请共同的上一级人民政府指定管辖。

[第 16 条 · 约定共同管辖的适用范围 · 查看 Lean 形式化](内蒙古自治区基层综合行政执法条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 约定共同管辖的适用范围。相邻机构可就接壤地区的流动性违法行为约定共同管辖 -/
def mayAgreeJointJurisdiction (neighboring sharedBorder mobileConduct : Bool) : Prop :=
  neighboring = true ∧ sharedBorder = true ∧ mobileConduct = true

theorem jointJurisdiction_excludesNonMobileConduct (neighboring sharedBorder : Bool) :
    ¬ mayAgreeJointJurisdiction neighboring sharedBorder false := by
  intro conditions
  cases conditions.2.2

example : mayAgreeJointJurisdiction true true true := by
  unfold mayAgreeJointJurisdiction
  decide

example : ¬ mayAgreeJointJurisdiction true false true := by
  unfold mayAgreeJointJurisdiction
  decide
```

</details>

### [内蒙古自治区大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第十四条　加大区域产业布局调整，加快企业技术升级改造，推进工业污染源达标排放，大力发展循环经济。
> 推进城市建成区企业退出城区、进入工业园区。盟行政公署、设区的市人民政府应当制定计划，对位于城市建成区范围内的钢铁、石油、化工、有色金属、冶金、水泥、制药等高耗能、高排放企业限期完成搬迁或者改造。

[第 14 条 · 城市建成区高耗能高排放企业的限期计划 · 查看 Lean 形式化](内蒙古自治区大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区高耗能高排放企业的限期计划。盟行政公署或设区的市人民政府制定计划，覆盖建成区范围内高耗能、高排放企业，要求限期完成搬迁或改造 -/
def subjectToDeadline (inBuiltUpArea highEnergyUse highEmissions : Bool) : Bool :=
  inBuiltUpArea && highEnergyUse && highEmissions

def meetsApplicableDeadline (inBuiltUpArea highEnergyUse highEmissions inTime relocated converted : Bool) : Bool :=
  !subjectToDeadline inBuiltUpArea highEnergyUse highEmissions || (inTime && (relocated || converted))

theorem conversion_meets_plan (relocated : Bool) :
    meetsApplicableDeadline true true true true relocated true = true := by
  cases relocated <;> decide

example : meetsApplicableDeadline true true true false true false = false := by decide
example : meetsApplicableDeadline true true true true true false = true := by decide
```

</details>

> 第二十三条　露天煤矿应当硬化运输道路，采掘作业应当采取雾炮洒水等防尘措施，对坑上、坑下传送皮带应当加设防尘罩，采取封闭措施破碎煤炭。

[第 23 条 · 露天煤矿防尘要求 · 查看 Lean 形式化](内蒙古自治区大气污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 露天煤矿防尘要求。运输道路硬化、采掘防尘、坑上及坑下传送皮带加防尘罩、封闭破碎分别适用 -/
def openPitDustMeasures (roadsHardened extractionSuppression upperCover lowerCover enclosedCrushing : Bool) : Bool :=
  roadsHardened && extractionSuppression && upperCover && lowerCover && enclosedCrushing

theorem both_belt_covers_required (crushing : Bool) :
    openPitDustMeasures true true true false crushing = false := by
  cases crushing <;> decide

example : openPitDustMeasures true true true true true = true := by decide
example : openPitDustMeasures true true false true true = false := by decide
```

</details>

### [内蒙古自治区大青山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207)

索引公布日 2026-05-21，施行日 2026-05-21。

> 第十四条　保护区划分为核心保护区和一般控制区，实行分区管控。
> 保护区的下列区域应当划为核心保护区：
> （一）自然生态系统保存完整或者生态脆弱需要休养生息的区域；
> （二）珍稀濒危野生动植物物种的关键分布区域以及生态廊道重要节点；
> （三）重要自然遗迹的集中分布区域；
> （四）其他需要重点保护的区域。
> 核心保护区以外的区域划为一般控制区。

[第 14 条 · 保护区分区条件 · 查看 Lean 形式化](内蒙古自治区大青山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区分区条件。任一条文所列情形成立即划为核心保护区，其余划为一般控制区。 -/
def coreZone (intact fragileNeedsRecovery keyDistribution importantCorridorNode
    concentratedRelics otherwiseNeedsProtection : Bool) : Bool :=
  intact || fragileNeedsRecovery || keyDistribution || importantCorridorNode ||
    concentratedRelics || otherwiseNeedsProtection

def generalZone (intact fragileNeedsRecovery keyDistribution importantCorridorNode
    concentratedRelics otherwiseNeedsProtection : Bool) : Bool :=
  !(coreZone intact fragileNeedsRecovery keyDistribution importantCorridorNode
    concentratedRelics otherwiseNeedsProtection)

theorem generalZone_iff (a b c d e f : Bool) :
    generalZone a b c d e f = true ↔
      a = false ∧ b = false ∧ c = false ∧ d = false ∧ e = false ∧ f = false := by
  simp [generalZone, coreZone, and_assoc]

example : generalZone false false false false false false = true := by decide
example : generalZone false false false true false false = false := by decide
```

</details>

> 第十五条　保护区区域内原有居民的生产生活活动，应当以不超出现有规模和利用强度、合理改善生产生活条件为前提。
> 根据保护和管理需要，保护区区域内原有居民确有必要迁出的，由有关人民政府妥善安置。

[第 15 条 · 原有居民生产生活活动前提 · 查看 Lean 形式化](内蒙古自治区大青山国家级自然保护区条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原有居民生产生活活动前提。原有居民的活动不超出现有规模和利用强度，并合理改善生产生活条件。 -/
def residentActivity (scaleWithin intensityWithin reasonableImprovement : Bool) : Bool :=
  scaleWithin && intensityWithin && reasonableImprovement

theorem residentActivity_iff (scaleWithin intensityWithin reasonableImprovement : Bool) :
    residentActivity scaleWithin intensityWithin reasonableImprovement = true ↔
      scaleWithin = true ∧ intensityWithin = true ∧ reasonableImprovement = true := by
  simp [residentActivity, and_assoc]

example : residentActivity true true true = true := by decide
example : residentActivity true false true = false := by decide
example : residentActivity true true false = false := by decide
```

</details>

### [内蒙古自治区奶业高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第六条　旗县级以上人民政府对本行政区域内的乳品质量安全监督管理负总责。
> 奶畜养殖者、生鲜乳收购者、乳制品生产者和销售者对其生产、收购、运输、销售的乳品质量安全负责，是乳品质量安全的第一责任者。

[第 6 条 · 第六条第一款政府总责 · 查看 Lean 形式化](内蒙古自治区奶业高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第一款政府总责。同时检查政府层级和事项是否位于本行政区域 -/
def hasOverallSupervisionDuty (countyLevelOrHigher withinJurisdiction : Bool) : Bool :=
  countyLevelOrHigher && withinJurisdiction

theorem localSupervisionRequiresCountyLevel (countyLevelOrHigher withinJurisdiction : Bool) :
    hasOverallSupervisionDuty countyLevelOrHigher withinJurisdiction = true ↔
      countyLevelOrHigher = true ∧ withinJurisdiction = true := by
  cases countyLevelOrHigher <;> cases withinJurisdiction <;> decide

example : hasOverallSupervisionDuty true true = true := rfl
example : hasOverallSupervisionDuty true false = false := rfl
example : hasOverallSupervisionDuty false true = false := rfl
```

</details>

> 第四十七条　违反本条例规定的行为，《中华人民共和国畜牧法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 47 条 · 处罚规则的衔接 · 查看 Lean 形式化](内蒙古自治区奶业高质量发展促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规则的衔接。行为违反本条例且国家法律或法规已对其作出具体处罚规定时从其规定 -/
def followsNationalPenaltyRule (violatesOrdinance hasSpecificNationalPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificNationalPenalty

theorem nationalPenaltyRequiresViolationAndSpecificRule
    (violatesOrdinance hasSpecificNationalPenalty : Bool) :
    followsNationalPenaltyRule violatesOrdinance hasSpecificNationalPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificNationalPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificNationalPenalty <;> decide

example : followsNationalPenaltyRule true true = true := rfl
example : followsNationalPenaltyRule true false = false := rfl
example : followsNationalPenaltyRule false true = false := rfl
```

</details>

### [内蒙古自治区安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第七条　各级人民政府主要负责人对本行政区域内安全生产工作负全面领导责任；其他负责人对分管范围内的安全生产工作负相关领导责任。
> 各级人民政府有关部门的主要负责人对本部门安全生产工作负全面领导责任；其他负责人对分管范围内的安全生产工作负相关领导责任。

[第 7 条 · 政府及有关部门负责人的领导责任 · 查看 Lean 形式化](内蒙古自治区安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及有关部门负责人的领导责任。主要负责人负本级行政区域或本部门全面领导责任，其他负责人负分管范围内相关领导责任 -/
inductive PublicBody where
  | government | relevantDepartment

inductive LeadershipResponsibility where
  | overallInJurisdiction | overallInDepartment | withinPortfolio
  deriving DecidableEq

def leadershipResponsibility
    (body : PublicBody) (principal : Bool) : LeadershipResponsibility :=
  match body, principal with
  | .government, true => .overallInJurisdiction
  | .relevantDepartment, true => .overallInDepartment
  | _, false => .withinPortfolio

theorem departmentHeadHasOverallResponsibility :
    leadershipResponsibility .relevantDepartment true = .overallInDepartment := rfl

example : leadershipResponsibility .government true = .overallInJurisdiction := rfl
example : leadershipResponsibility .government false ≠ .overallInJurisdiction := by decide
```

</details>

> 第六十七条　本条例规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。

[第 67 条 · 行政处罚决定机关 · 查看 Lean 形式化](内蒙古自治区安全生产条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定机关。应急管理部门及其他具有相应监督管理职责的部门按照职责分工决定 -/
inductive PenaltyAuthority where
  | emergencyManagement | otherSafetyRegulator | otherDepartment

def mayDecidePenalty (department : PenaltyAuthority) (withinAssignedRemit : Bool) : Bool :=
  match department with
  | .emergencyManagement | .otherSafetyRegulator => withinAssignedRemit
  | .otherDepartment => false

theorem noDecisionOutsideAssignedRemit (department : PenaltyAuthority) :
    mayDecidePenalty department false = false := by
  cases department <;> rfl

example : mayDecidePenalty .otherSafetyRegulator true = true := rfl
example : mayDecidePenalty .otherDepartment true = false := rfl
```

</details>

### [内蒙古自治区宗教事务条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b)

索引公布日 2019-11-28，施行日 2020-01-01。

> 第十一条　自治区宗教团体可以根据本宗教的需要或者全国性宗教团体的安排，按照规定选派和接收宗教留学人员，其他任何组织或者个人不得选派和接收宗教留学人员。

[第 11 条 · 宗教留学人员的选派和接收 · 查看 Lean 形式化](内蒙古自治区宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教留学人员的选派和接收。以自治区宗教团体、符合规定及宗教需要或全国性团体安排为条件。 -/
def eligibleForReligiousStudyExchange
    (regionalGroup complies religiousNeed nationalArrangement : Bool) : Bool :=
  regionalGroup && complies && (religiousNeed || nationalArrangement)

theorem nationalArrangementQualifies (religiousNeed : Bool) :
    eligibleForReligiousStudyExchange true true religiousNeed true = true := by
  cases religiousNeed <;> decide

example : eligibleForReligiousStudyExchange true true true false = true := by decide
example : eligibleForReligiousStudyExchange false true true true = false := by decide
```

</details>

> 第四十七条　宗教活动场所可以为信教公民举行法会、道场、洗礼、婚礼、追思等宗教仪式。
> 宗教活动场所为信教公民举行宗教婚礼仪式的，结婚双方必须已在婚姻登记机关办理结婚登记。

[第 47 条 · 为信教公民举行宗教婚礼仪式 · 查看 Lean 形式化](内蒙古自治区宗教事务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 为信教公民举行宗教婚礼仪式。宗教活动场所举行该仪式须核验结婚双方均已在婚姻登记机关登记。 -/
def weddingRegistrationCondition (firstRegistered secondRegistered : Bool) : Bool :=
  firstRegistered && secondRegistered

theorem unregisteredSpouseFailsWeddingCondition (firstRegistered : Bool) :
    weddingRegistrationCondition firstRegistered false = false := by
  cases firstRegistered <;> decide

example : weddingRegistrationCondition true true = true := by decide
example : weddingRegistrationCondition false true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5)

索引公布日 2026-03-26，施行日 2026-05-01。

> 第八条　各级人民政府应当深化落实建设国家重要农畜产品生产基地战略定位和使命任务，立足当地资源禀赋和环境承载能力，大力发展县域经济，优化农牧业生产力布局，因地制宜建设优势特色产业链、产业集群、现代农牧业产业园和农牧业产业强镇等项目，培育龙头企业和农畜产品加工园区，促进农村牧区一二三产业融合发展，统筹发展科技农牧业、绿色农牧业、质量农牧业、品牌农牧业，推进农牧业产业化进程。

[第 8 条 · 各级人民政府推进县域经济与农牧业产业化 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府推进县域经济与农牧业产业化。规划同时考虑当地资源禀赋和环境承载能力 -/
def planningBasisComplete (localResources environmentalCapacity : Bool) : Bool :=
  localResources && environmentalCapacity

theorem capacityRequired (localResources : Bool) :
    planningBasisComplete localResources false = false := by
  cases localResources <;> rfl

example : planningBasisComplete true true = true := rfl
example : planningBasisComplete true false = false := rfl
```

</details>

> 第五十六条　自治区实行乡村振兴战略实施目标责任制和考核评价制度，建立完善考核评价指标体系，上级人民政府应当对下级人民政府实施乡村振兴战略的目标完成情况等进行考核，考核结果作为各级人民政府及其负责人综合考核评价的重要内容。

[第 56 条 · 对下级人民政府实施乡村振兴战略的考核 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对下级人民政府实施乡村振兴战略的考核。上级人民政府开展考核，结果纳入政府及负责人综合考核评价 -/
def assessmentComplete (isSuperior assesses includesGovernment includesLeader : Bool) : Bool :=
  !isSuperior || (assesses && includesGovernment && includesLeader)

theorem bothEvaluationsRequired (assesses includesGovernment includesLeader : Bool)
    (h : assessmentComplete true assesses includesGovernment includesLeader = true) :
    includesGovernment = true ∧ includesLeader = true := by
  cases assesses <;> cases includesGovernment <;> cases includesLeader <;> simp_all [assessmentComplete]

example : assessmentComplete true true true true = true := rfl
example : assessmentComplete true true true false = false := rfl
```

</details>

### [内蒙古自治区实施《中华人民共和国体育法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8)

索引公布日 2025-09-30，施行日 2025-11-01。

> 第三十二条　鼓励有条件的企业事业单位、高等院校、社会团体等组建高水平运动队，旗县级以上人民政府体育行政部门在其训练、竞赛、保障等方面给予支持。

[第 32 条 · 高水平运动队的训练和竞赛支持 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国体育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高水平运动队的训练和竞赛支持。将符合条件并组建高水平运动队的列举组织纳入训练和竞赛支持，支持主体限于旗县级以上人民政府体育行政部门。 -/
def trainingOrCompetitionSupport (countyOrAbove sportsAuthority eligible listedOrganizer highLevelTeam training competition : Bool) : Bool :=
  countyOrAbove && sportsAuthority && eligible && listedOrganizer && highLevelTeam &&
    (training || competition)

theorem teamSupportRequiresSportsAuthority (level eligible organizer team training competition : Bool) :
    trainingOrCompetitionSupport level false eligible organizer team training competition = false := by
  simp [trainingOrCompetitionSupport]

example : trainingOrCompetitionSupport true true true true true false true = true := by decide
example : trainingOrCompetitionSupport true true false true true true false = false := by decide
```

</details>

> 第五十一条　旗县级以上人民政府体育行政部门推动建立体育纠纷多元化解机制，通过体育组织内部纠纷解决机制以及调解、仲裁等方式化解体育纠纷。

[第 51 条 · 体育纠纷列举的化解方式 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国体育法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育纠纷列举的化解方式。仅识别体育组织内部机制、调解、仲裁三种列举方式，且仅对体育纠纷适用。 -/
def usesListedDisputeRoute (sportsDispute internalMechanism mediation arbitration : Bool) : Bool :=
  sportsDispute && (internalMechanism || mediation || arbitration)

theorem arbitrationIsListedForSportsDisputes (internalMechanism mediation : Bool) :
    usesListedDisputeRoute true internalMechanism mediation true = true := by
  simp [usesListedDisputeRoute]

example : usesListedDisputeRoute true true false false = true := by decide
example : usesListedDisputeRoute false true true true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082)

索引公布日 2025-11-27，施行日 2025-12-01。

> 第三十二条　代表根据本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会的重点工作，开展专题调研。根据安排，自治区、设区的市的人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。

[第 32 条 · 跨原选举单位专题调研 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨原选举单位专题调研。跨原选举单位调研以安排为前提，限自治区、设区的市代表在本行政区域内开展。 -/
def crossUnitResearchEligible (arranged autonomousRegionDeputy districtCityDeputy insideRegion : Bool) : Bool :=
  arranged && (autonomousRegionDeputy || districtCityDeputy) && insideRegion

theorem crossUnitOutsideRegionDenied (arranged autonomousRegionDeputy districtCityDeputy : Bool) :
    crossUnitResearchEligible arranged autonomousRegionDeputy districtCityDeputy false = false := by
  simp [crossUnitResearchEligible]

example : crossUnitResearchEligible true false true true = true := by decide
example : crossUnitResearchEligible false true false true = false := by decide
```

</details>

> 第五十三条　旗县级以上的各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。

[第 53 条 · 代表议案审议 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案审议。旗县级以上专门委员会审议本级主席团交付的代表议案时须联系沟通、充分听取意见并及时通报。 -/
def representativeMotionReviewCompliant (atLeastBannerCounty assignedBySameLevelPresidium contacted heard reportedPromptly : Bool) : Bool :=
  !(atLeastBannerCounty && assignedBySameLevelPresidium) || (contacted && heard && reportedPromptly)

theorem hearingRequiredForAssignedMotion (contacted reportedPromptly : Bool) :
    representativeMotionReviewCompliant true true contacted false reportedPromptly = false := by
  simp [representativeMotionReviewCompliant]

example : representativeMotionReviewCompliant true true true true true = true := by decide
example : representativeMotionReviewCompliant true true true true false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国农村土地承包法》办法](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第九条　承包期内，农村牧区集体经济组织应当为本集体经济组织的下列人员保留土地承包经营权：
> （一）解放军、武警部队的现役义务兵和符合国家有关规定的士官；
> （二）高等院校、中等专业学校的在校学生；
> （三）服刑人员。

[第 9 条 · 承包期内本集体经济组织成员的权利保留 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国农村土地承包法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包期内本集体经济组织成员的权利保留。组合承包期间、组织成员身份和法定列举身份。 -/
inductive MemberStatus where
  | activeConscript
  | nco (qualifiesUnderNationalRules : Bool)
  | enrolledHigherEducation
  | enrolledSecondarySpecializedSchool
  | servingSentence
  | other

def retainsContractRight (duringTerm isMember : Bool) (status : MemberStatus) : Bool :=
  duringTerm && isMember && (match status with
    | .activeConscript | .enrolledHigherEducation | .enrolledSecondarySpecializedSchool
    | .servingSentence => true
    | .nco qualifiesUnderNationalRules => qualifiesUnderNationalRules
    | .other => false)

theorem qualifyingNcoRetainsRight :
    retainsContractRight true true (.nco true) = true := by decide

example : retainsContractRight true true .enrolledSecondarySpecializedSchool = true := by decide
example : retainsContractRight true true (.nco false) = false := by decide
example : retainsContractRight true false .servingSentence = false := by decide
```

</details>

> 第十七条　承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地未取得承包地的，发包方不得收回其原承包地。
> 因结婚男方到女方家落户的，适用前款规定。

[第 17 条 · 婚姻变动后原承包地在承包期内的保留 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国农村土地承包法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚姻变动后原承包地在承包期内的保留。按结婚与离婚或丧偶区分条件，并纳入因结婚到女方家落户的男方。 -/
inductive MaritalChange where
  | marriage
  | divorceOrWidowhood

def barsTakingBackLand
    (duringTerm woman husbandSettledWithWife : Bool)
    (change : MaritalChange) (livesAtOriginalResidence obtainedLandAtNewResidence : Bool) : Bool :=
  duringTerm && (woman || husbandSettledWithWife) && (match change with
    | .marriage => !obtainedLandAtNewResidence
    | .divorceOrWidowhood => livesAtOriginalResidence || !obtainedLandAtNewResidence)

theorem remainingAfterDivorceOrWidowhoodProtectsLand (obtainedLand : Bool) :
    barsTakingBackLand true true false .divorceOrWidowhood true obtainedLand = true := by
  cases obtainedLand <;> decide

example : barsTakingBackLand true false true .marriage false false = true := by decide
example : barsTakingBackLand true true false .marriage false true = false := by decide
example : barsTakingBackLand true true false .divorceOrWidowhood false true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4)

索引公布日 2021-09-29，施行日 2022-01-01。

> 第十五条　下列情形，应当以规范汉字为基本用字，根据需要，可以同时使用当地通用的少数民族文字：
> （一）报纸、期刊、图书、音像制品等出版物用字；
> （二）影视屏幕、电子屏幕、舞台字幕用字；
> （三）公共场所的设施用字；
> （四）信息处理和信息技术产品用字；
> （五）招牌、广告用字；
> （六）企业事业组织名称；
> （七）产品的包装和说明用字；
> （八）其他面向社会公众的标识性用字。

[第 15 条 · 列举场景中的规范汉字与少数民族文字 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举场景中的规范汉字与少数民族文字。列举场景应当以规范汉字为基本用字，有需要时可同时使用当地通用的少数民族文字。 -/
def additionalScriptAllowed
    (listedContext standardBase needed locallyUsed : Bool) : Bool :=
  listedContext && standardBase && needed && locallyUsed

theorem additionalScriptRequiresNeedLocalUseAndStandardBase
    (listedContext standardBase needed locallyUsed : Bool)
    (h : additionalScriptAllowed listedContext standardBase needed locallyUsed = true) :
    standardBase = true ∧ needed = true ∧ locallyUsed = true := by
  cases listedContext <;> cases standardBase <;> cases needed <;> cases locallyUsed <;>
    simp_all [additionalScriptAllowed]

example : additionalScriptAllowed true true true true = true := by decide
example : additionalScriptAllowed true true false true = false := by decide
example : additionalScriptAllowed true false true true = false := by decide
```

</details>

> 第十八条　依照本办法规定以普通话为基本用语的，遇有下列情形，可以使用方言也可以使用当地通用的少数民族语言：
> （一）国家机关的工作人员执行公务时需要使用的；
> （二）经国家或者自治区广播电视主管部门批准的播音用语；
> （三）戏曲、影视等艺术形式中需要使用的；
> （四）出版、教学、研究中需要使用的。

[第 18 条 · 普通话基本用语情形下的例外 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通话基本用语情形下的例外。基本用语为普通话时，公务需要、获国家或自治区广播电视主管部门批准的播音、艺术需要、出版教学研究需要均可触发例外。 -/
def spokenLanguageException
    (mandarinBase officialNeed nationalBroadcastApproval regionalBroadcastApproval
      artisticNeed publicationTeachingResearchNeed : Bool) : Bool :=
  mandarinBase && (officialNeed || nationalBroadcastApproval || regionalBroadcastApproval ||
    artisticNeed || publicationTeachingResearchNeed)

theorem regionalBroadcastApprovalSuffices
    (officialNeed nationalBroadcastApproval artisticNeed publicationTeachingResearchNeed : Bool) :
    spokenLanguageException true officialNeed nationalBroadcastApproval true artisticNeed
      publicationTeachingResearchNeed = true := by
  cases officialNeed <;> cases nationalBroadcastApproval <;> rfl

example : spokenLanguageException true false false true false false = true := by decide
example : spokenLanguageException true false false false false false = false := by decide
example : spokenLanguageException false false true false false false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国土地管理法》办法](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09)

索引公布日 2022-12-27，施行日 2023-03-01。

> 第五十八条　农村牧区农牧民因易地搬迁、地质灾害避让搬迁、土地整治、危房改造等原因，确需使用本集体经济组织以外的农牧民集体所有土地建设住宅的，经安置所在地的嘎查村集体经济组织同意，可以依法申请使用安置所在地的集体土地，但应当退出本集体经济组织的原有宅基地。

[第 58 条 · 跨集体建房 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国土地管理法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨集体建房。符合搬迁等原因且确需跨集体用地的，经安置地集体同意可依法申请，并须退出原宅基地。 -/
def mayApplyRelocationLand (qualifyingReason necessary destinationConsent : Bool) : Bool :=
  qualifyingReason && necessary && destinationConsent

def relocationLandRequirementsMet
    (qualifyingReason necessary destinationConsent originalHomesteadExited : Bool) : Bool :=
  mayApplyRelocationLand qualifyingReason necessary destinationConsent && originalHomesteadExited

theorem relocationWithoutExitFails (reason necessary consent : Bool) :
    relocationLandRequirementsMet reason necessary consent false = false := by
  simp [relocationLandRequirementsMet]

example : relocationLandRequirementsMet true true true true = true := by decide
example : relocationLandRequirementsMet true true false true = false := by decide
example : relocationLandRequirementsMet true true true false = false := by decide
```

</details>

> 第六十九条　违法占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件，依法给予罚款处罚的，按照下列标准执行；构成犯罪的，依法追究刑事责任：
> （一）违法占用永久基本农田或者黑土地等优质耕地以外的耕地的，罚款额为耕地开垦费的五倍以上八倍以下；
> （二）违法占用永久基本农田或者黑土地等优质耕地的，罚款额为耕地开垦费的八倍以上十倍以下。

[第 69 条 · 已依法给予罚款时的金额区间 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国土地管理法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已依法给予罚款时的金额区间。永久基本农田或者黑土地等优质耕地按开垦费八倍至十倍，其他耕地按五倍至八倍，两端均含。 -/
def fineAmountInRange (protectedFarmland : Bool) (reclamationFee amount : Nat) : Prop :=
  if protectedFarmland then
    8 * reclamationFee ≤ amount ∧ amount ≤ 10 * reclamationFee
  else
    5 * reclamationFee ≤ amount ∧ amount ≤ 8 * reclamationFee

theorem eightfoldInEitherRange (protectedFarmland : Bool) (fee : Nat) :
    fineAmountInRange protectedFarmland fee (8 * fee) := by
  cases protectedFarmland <;> simp [fineAmountInRange] <;> omega

example : fineAmountInRange true 100 1000 := by unfold fineAmountInRange; decide
example : ¬ fineAmountInRange true 100 799 := by unfold fineAmountInRange; decide
example : fineAmountInRange false 100 500 := by unfold fineAmountInRange; decide
example : ¬ fineAmountInRange false 100 801 := by unfold fineAmountInRange; decide
```

</details>

### [内蒙古自治区实施《中华人民共和国妇女权益保障法》办法](https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98)

索引公布日 2024-07-25，施行日 2024-10-01。

> 第三十四条　学校在录取学生时，除国家规定的特殊专业外，不得限制女性的录取比例，不得以性别为由拒绝录取女性或者提高对女性的录取标准。

[第 34 条 · 学校招生中的女性录取保护 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国妇女权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校招生中的女性录取保护。国家规定的特殊专业之外，招生不得限制女性录取比例，也不得基于性别拒录或提高标准。 -/
def admissionRestriction (specialMajor quota refusal higherStandard : Bool) : Bool :=
  !specialMajor && (quota || refusal || higherStandard)

theorem admissionRestrictionIff (specialMajor quota refusal higherStandard : Bool) :
    admissionRestriction specialMajor quota refusal higherStandard = true ↔
      specialMajor = false ∧ (quota = true ∨ refusal = true ∨ higherStandard = true) := by
  cases specialMajor <;> cases quota <;> cases refusal <;> cases higherStandard <;> decide

example : admissionRestriction false false false true = true := by decide
example : admissionRestriction true true false false = false := by decide
```

</details>

> 第三十八条　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议，劳动（聘用）合同或者服务协议中应当具备女职工特殊保护条款，并不得规定限制女职工结婚、生育等内容。
> 职工一方与用人单位订立的集体合同中应当包含男女平等和女职工权益保护相关内容，也可以就相关内容制定专章、附件或者单独订立女职工权益保护专项集体合同。

[第 38 条 · 录聘女职工时的合同或协议 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国妇女权益保障法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 录聘女职工时的合同或协议。须依法订立合同或服务协议，其中应有特殊保护条款，且不得限制结婚、生育。 -/
def agreementComplies (lawfullySigned specialProtection limitsMarriage limitsChildbearing : Bool) : Bool :=
  lawfullySigned && specialProtection && !limitsMarriage && !limitsChildbearing

theorem agreementWithProtectionIff (limitsMarriage limitsChildbearing : Bool) :
    agreementComplies true true limitsMarriage limitsChildbearing = true ↔
      limitsMarriage = false ∧ limitsChildbearing = false := by
  cases limitsMarriage <;> cases limitsChildbearing <;> decide

example : agreementComplies true true false false = true := by decide
example : agreementComplies true true true false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733)

索引公布日 2024-07-25，施行日 2024-09-01。

> 第十条　基层工会、地方各级总工会、地方产业工会组织的建立，必须报上一级工会批准。
> 对未建立工会的单位，上级工会可以指导和帮助建立工会，任何组织和个人不得阻挠。未依照《中华人民共和国工会法》组建的任何组织或者未取得工会授权的个人，不得以工会名义开展活动，不得代替工会行使职权。

[第 10 条 · 基层工会、地方各级总工会与地方产业工会组织的建立 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会、地方各级总工会与地方产业工会组织的建立。三类组织建立均须报上一级工会批准。 -/
inductive UnionKind where
  | grassroots | localFederation | localIndustry | other

def hasRequiredHigherApproval (kind : UnionKind) (approved : Bool) : Bool :=
  match kind with
  | .grassroots | .localFederation | .localIndustry => approved
  | .other => true

theorem formation_requires_higher_union_approval (approved : Bool) :
    hasRequiredHigherApproval .grassroots approved = approved ∧
    hasRequiredHigherApproval .localFederation approved = approved ∧
    hasRequiredHigherApproval .localIndustry approved = approved :=
  ⟨rfl, rfl, rfl⟩

example : hasRequiredHigherApproval .grassroots true = true := rfl
example : hasRequiredHigherApproval .localIndustry false = false := rfl
```

</details>

> 第十七条　基层工会专职主席、副主席或者委员，自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期间；任职期满后，原劳动合同剩余期限继续履行，用人单位应当为其安排相应的工作。
> 非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任职期满。但是，任职期间个人严重过失或者达到法定退休年龄的除外。

[第 17 条 · 基层工会非专职主席、副主席或者委员的合同延长 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国工会法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会非专职主席、副主席或者委员的合同延长。未履行合同期限短于任期且任职期间没有个人严重过失、未达到法定退休年龄时，合同自动延长至任职期满。 -/
def extendsThroughTerm (remaining term : Nat) (seriousFault retirementAge : Bool) : Bool :=
  decide (remaining < term) && !seriousFault && !retirementAge

theorem serious_fault_excludes_extension (remaining term : Nat) (retirementAge : Bool) :
    extendsThroughTerm remaining term true retirementAge = false := by
  simp [extendsThroughTerm]

example : extendsThroughTerm 2 3 false false = true := by decide
example : extendsThroughTerm 2 3 false true = false := by decide
example : extendsThroughTerm 3 3 false false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254)

索引公布日 2025-07-24，施行日 2025-09-01。

> 第五条　归侨、侨眷的身份，由其户籍所在地的旗县级以上人民政府负责侨务工作的机构根据本人申请审核认定。

[第 5 条 · 归侨、侨眷的身份审核认定 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归侨、侨眷的身份审核认定。本人提出申请，由其户籍所在地旗县级以上人民政府负责侨务工作的机构审核认定。 -/
def recognitionReview (personalApplication registeredLocality countyOrAbove overseasChineseOffice : Bool) : Bool :=
  personalApplication && registeredLocality && countyOrAbove && overseasChineseOffice

theorem recognition_requires_registered_locality (level office : Bool) :
    recognitionReview true false level office = false := by
  rfl

example : recognitionReview true true true true = true := by decide
example : recognitionReview false true true true = false := by decide
```

</details>

> 第九条　旗县级以上人民政府负责侨务工作的机构，按照国家有关规定受理、审批华侨回国定居申请，签发《华侨回国定居证》。公安机关依据《华侨回国定居证》负责办理常住户口登记手续。

[第 9 条 · 华侨回国定居审批和常住户口登记 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 华侨回国定居审批和常住户口登记。旗县级以上政府负责侨务工作的机构依国家规定受理、审批和签发定居证，公安机关依据该证办理常住户口登记。 -/
def settlementIssuanceOffice (countyOrAbove overseasChineseOffice : Bool) : Bool :=
  countyOrAbove && overseasChineseOffice

def settlementRegistration (publicSecurity hasSettlementCertificate : Bool) : Bool :=
  publicSecurity && hasSettlementCertificate

theorem registration_requires_settlement_certificate (publicSecurity : Bool) :
    settlementRegistration publicSecurity false = false := by
  cases publicSecurity <;> rfl

example : settlementIssuanceOffice true true = true ∧ settlementRegistration true true = true := by decide
example : settlementIssuanceOffice true true = true ∧ settlementRegistration true false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d)

索引公布日 2026-05-21，施行日 2026-07-01。

> 第五条　教师队伍建设坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，落实立德树人根本任务，健全师德师风建设长效机制。
> 教师应当忠诚于人民的教育事业，享有教师法规定的权利，履行教师法规定的义务，弘扬教育家精神，有理想信念、有道德情操、有扎实学识、有仁爱之心，做学生锤炼品格、学习知识、创新思维、奉献祖国的引路人。

[第 5 条 · 教师队伍建设及师德师风机制 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师队伍建设及师德师风机制。本模型检验队伍建设所列四项要求是否同时纳入。 -/
def teacherDevelopment (partyLeadership communityFocus moralEducation longTermEthics : Bool) : Bool :=
  partyLeadership && communityFocus && moralEducation && longTermEthics

theorem teacherDevelopmentNeedsEveryElement (a b c d : Bool) :
    teacherDevelopment a b c d = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : teacherDevelopment true true true true = true := by decide
example : teacherDevelopment true true true false = false := by decide
```

</details>

> 第六条　全社会应当尊重教师、重视教育，减轻教师非教育教学负担，保障教师潜心教书、静心育人。
> 教师应当遵循教育规律，遵守职业道德，平等对待学生，不得体罚或者变相体罚学生，不得侮辱学生人格。

[第 6 条 · 教师对待学生的行为要求 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国教师法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师对待学生的行为要求。同时检验遵循教育规律、职业道德、平等对待以及三项禁止行为。 -/
def studentTreatment (educationRules professionalEthics equalTreatment
    corporalPunishment disguisedPunishment insults : Bool) : Bool :=
  educationRules && professionalEthics && equalTreatment &&
    !corporalPunishment && !disguisedPunishment && !insults

theorem disguisedPunishmentViolates (insults : Bool) :
    studentTreatment true true true false true insults = false := by
  cases insults <;> decide

example : studentTreatment true true true false false false = true := by decide
example : studentTreatment true true true false false true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7)

索引公布日 2020-07-23，施行日 2020-07-23。

> 第六条　嘎查村民委员会由主任、副主任和委员共三至七人组成。具体职数由苏木、乡、民族乡、镇人民政府根据嘎查村实际情况提出，经嘎查村民会议或者嘎查村民代表会议讨论决定。
> 嘎查村民委员会成员中，应当有妇女成员，多民族居住的嘎查村应当有人数较少的民族的成员。
> 嘎查村民委员会成员之间不得有近亲属关系，嘎查村民委员会主任及其近亲属不得兼任本嘎查村的财务工作。
> 对嘎查村民委员会成员，根据工作情况，给予适当补贴。

[第 6 条 · 嘎查村民委员会成员组成 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 嘎查村民委员会成员组成。核对成员人数、妇女成员及多民族村的较少人数民族代表条件。 -/
def compositionChecks (members : Nat) (hasWoman multiEthnic hasMinorityMember : Bool) : Prop :=
  3 ≤ members ∧ members ≤ 7 ∧ hasWoman = true ∧
    (multiEthnic = true → hasMinorityMember = true)

theorem minorityMemberRequired {members : Nat}
    {hasWoman hasMinorityMember : Bool}
    (h : compositionChecks members hasWoman true hasMinorityMember) :
    hasMinorityMember = true :=
  h.2.2.2 rfl

example : compositionChecks 7 true true true := by unfold compositionChecks; decide
example : ¬ compositionChecks 8 true false false := by unfold compositionChecks; decide
example : ¬ compositionChecks 3 true true false := by unfold compositionChecks; decide
```

</details>

> 第三十二条　每次选举收回的选票，等于或者少于发出的选票，选举有效。
> 每一选票所选的名额，等于或者少于应选人数的有效；多于应选人数的为废票。填写的选票部分无法辨认的，无法辨认的部分无效；全部无法辨认的，全部无效。废票和无效票应当经嘎查村民选举委员会过半数成员确认。

[第 32 条 · 收回选票、选票名额及确认票数 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收回选票、选票名额及确认票数。分别核对收回选票数、单张选票所选名额，以及废票和无效票的确认票数。 -/
def withinIssuedBallots (returned issued : Nat) : Prop := returned ≤ issued

def withinSeatLimit (choices seats : Nat) : Prop := choices ≤ seats

def confirmedByMajority (confirmed members : Nat) : Prop :=
  confirmed ≤ members ∧ members < 2 * confirmed

theorem halfDoesNotConfirm (confirmed members : Nat)
    (h : 2 * confirmed = members) : ¬ confirmedByMajority confirmed members := by
  intro valid
  exact (Nat.lt_irrefl members) (h ▸ valid.2)

example : withinIssuedBallots 40 40 ∧ withinSeatLimit 5 5 ∧ confirmedByMajority 3 5 := by
  unfold withinIssuedBallots withinSeatLimit confirmedByMajority
  decide
example : ¬ withinIssuedBallots 41 40 ∧ ¬ withinSeatLimit 6 5 ∧ ¬ confirmedByMajority 3 6 := by
  unfold withinIssuedBallots withinSeatLimit confirmedByMajority
  decide
```

</details>

### [内蒙古自治区实施《中华人民共和国森林法》办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2)

索引公布日 2026-03-26，施行日 2026-05-01。

> 第十四条　自治区严格保护公益林。依法划定的公益林，由旗县级以上人民政府林业和草原主管部门设立界桩和标牌，严格用途管制。

[第 14 条 · 公益林界桩及标牌 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国森林法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益林界桩及标牌。依法划定后由旗县级以上政府林业和草原主管部门设立界桩及标牌 -/
def publicForestMarkerObligationMet (lawfullyDesignated boundaryPosts signs : Bool) : Bool :=
  !lawfullyDesignated || (boundaryPosts && signs)

theorem designatedForestNeedsBothMarkers (boundaryPosts signs : Bool) :
    publicForestMarkerObligationMet true boundaryPosts signs = true ↔
      boundaryPosts = true ∧ signs = true := by
  cases boundaryPosts <;> cases signs <;> decide

example : publicForestMarkerObligationMet true true true = true := by decide
example : publicForestMarkerObligationMet true true false = false := by decide
```

</details>

> 第四十一条　采伐林地上的林木应当申请采伐许可证；农村牧区居民采伐自留地和房前屋后个人所有的零星林木，不需要申请采伐许可证。
> 采伐林地上的森林、林木，以采伐小班为单位核发采伐许可证。

[第 41 条 · 采伐许可证申请及例外 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国森林法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采伐许可证申请及例外。采伐林地林木须申请许可证，农村牧区居民采伐自留地或房前屋后个人所有的零星林木除外 -/
def forestCuttingApplicationRequired
    (cutsForestLandTrees ruralPastoralResident privateScatteredTrees
      householdPlot aroundResidence : Bool) : Bool :=
  cutsForestLandTrees &&
    !(ruralPastoralResident && privateScatteredTrees && (householdPlot || aroundResidence))

theorem landOutsideListedSitesStillNeedsApplication :
    forestCuttingApplicationRequired true true true false false = true := by decide

example : forestCuttingApplicationRequired true true true true false = false := by decide
example : forestCuttingApplicationRequired true true false true false = true := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c)

索引公布日 2026-07-29，施行日 2026-09-01。

> 第九条　旗县级以上人民政府和有关部门开展与残疾人权益相关的康复医疗、教育培训、劳动就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查，应当吸收同级残疾人联合会参加。

[第 9 条 · 残疾人权益工作监督检查 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人权益工作监督检查。旗县级以上政府或者有关部门监督检查相关工作时，应吸收同级残疾人联合会参加。 -/
def participationRequired (countyOrAbove government relevantDepartment rightsWork supervision inspection : Bool) : Bool :=
  countyOrAbove && (government || relevantDepartment) && rightsWork && (supervision || inspection)

theorem federationParticipationForInspection :
    participationRequired true false true true false true = true := by decide

example : participationRequired true true false true true false = true := by decide
example : participationRequired true true false false true false = false := by decide
example : participationRequired false true false true true true = false := by decide
```

</details>

> 第三十七条　残疾人参加旗县级以上人民政府和有关部门组织的文化、体育活动，所在单位应当给予支持和帮助。在集训、演出、比赛、交流期间，残疾学生所在的学校应当为其提供便利，残疾职工所在单位不得扣减其工资和福利待遇。对无固定收入的残疾人，活动组织者应当给予补贴。

[第 37 条 · 政府组织文化体育活动的补贴 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国残疾人保障法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织文化体育活动的补贴。残疾人参加旗县级以上政府或者有关部门组织的文化体育活动且无固定收入的，由活动组织者给予补贴。 -/
def subsidyRequired (countyOrAbove eligibleOrganizer culturalOrSports participantWithDisability fixedIncome : Bool) : Bool :=
  countyOrAbove && eligibleOrganizer && culturalOrSports && participantWithDisability && !fixedIncome

theorem organizerSubsidyForParticipant (fixedIncome : Bool) :
    subsidyRequired true true true true fixedIncome = !fixedIncome := by
  cases fixedIncome <;> decide

example : subsidyRequired true true true true false = true := by decide
example : subsidyRequired true true true true true = false := by decide
example : subsidyRequired true false true true false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国母婴保健法》办法](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第二十三条　旗县级以上人民政府设立母婴保健医学技术鉴定委员会，其成员由卫生健康主管部门提名，同级人民政府聘任。母婴保健医学技术鉴定委员会的办事机构设在同级卫生健康主管部门。
> 从事母婴保健医学技术鉴定的人员，必须符合《中华人民共和国母婴保健法》规定的条件。

[第 23 条 · 鉴定委员会的成员聘任 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国母婴保健法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定委员会的成员聘任。成员由卫生健康主管部门提名，由同级人民政府聘任。 -/
def appointmentProcedure (healthDepartmentNomination sameLevelGovernmentAppointment : Bool) : Bool :=
  healthDepartmentNomination && sameLevelGovernmentAppointment

theorem appointment_requires_nomination (appointed : Bool) :
    appointmentProcedure false appointed = false := by
  rfl

example : appointmentProcedure true true = true := by decide
example : appointmentProcedure true false = false := by decide
```

</details>

> 第二十七条　自治区应当健全以各级妇幼保健机构为核心，以基层医疗卫生机构为基础，以综合医院、专科医院为支撑的妇幼健康服务体系。
> 旗县级以上人民政府应当建设标准化的妇幼保健机构。

[第 27 条 · 标准化妇幼保健机构建设的政府层级 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国母婴保健法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准化妇幼保健机构建设的政府层级。旗县级以上人民政府承担建设标准化妇幼保健机构的责任。 -/
inductive GovernmentLevel where
  | township
  | bannerOrCounty
  | prefecture
  | autonomousRegion

def constructionDuty : GovernmentLevel → Bool
  | .township => false
  | .bannerOrCounty | .prefecture | .autonomousRegion => true

theorem higher_level_has_construction_duty :
    constructionDuty .bannerOrCounty = true →
      constructionDuty .prefecture = true := by
  intro _
  rfl

example : constructionDuty .autonomousRegion = true := by decide
example : constructionDuty .township = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国水法》办法](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第十六条　开发利用地表水，应当维持江河的合理流量和湖泊、水库的合理水位，维护水体的自然净化能力，防止对生态环境造成破坏。

[第 16 条 · 地表水开发利用的生态义务 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国水法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地表水开发利用的生态义务。开发利用地表水时，同时适用合理流量、合理水位、自然净化能力和防止生态破坏要求 -/
def surfaceWaterDutiesMet (reasonableFlow reasonableLevels naturalPurification preventsDamage : Bool) :
    Bool :=
  reasonableFlow && reasonableLevels && naturalPurification && preventsDamage

theorem missingFlowPreventsCompliance (levels purification protection : Bool) :
    surfaceWaterDutiesMet false levels purification protection = false := rfl

example : surfaceWaterDutiesMet true true true true = true := rfl
example : surfaceWaterDutiesMet true true false true = false := rfl
```

</details>

> 第十八条　开采矿藏或者建设地下工程必须疏干排水的，建设或者生产单位应当采取回灌补源及回收利用措施。因疏干排水导致地下水位下降、水源枯竭或者地面塌陷，给他人生活和生产造成损失的，由建设或者生产单位依法给予补偿。

[第 18 条 · 疏干排水造成损失的补偿 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国水法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疏干排水造成损失的补偿。因疏干排水发生地下水位下降、水源枯竭或地面塌陷，并给他人生活和生产造成损失时，由建设或生产单位依法补偿 -/
def drainageCompensationTriggered
    (drainageCausedLevelDrop drainageCausedDepletion drainageCausedSubsidence
      resultingLossToOthers : Bool) : Bool :=
  resultingLossToOthers &&
    (drainageCausedLevelDrop || drainageCausedDepletion || drainageCausedSubsidence)

theorem noLossNoCompensationTrigger (levelDrop depletion subsidence : Bool) :
    drainageCompensationTriggered levelDrop depletion subsidence false = false := rfl

example : drainageCompensationTriggered false false true true = true := rfl
example : drainageCompensationTriggered false false false true = false := rfl
```

</details>

### [内蒙古自治区实施《中华人民共和国消费者权益保护法》办法](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第四十三条　应当由经营者负责免费修理、免费更换和退货的商品，经营者应当上门服务或者负责运送；经营者要求消费者运送的，经营者应当承担相应的费用。

[第 43 条 · 免费修理、更换或退货商品的运送 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国消费者权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费修理、更换或退货商品的运送。经营者要求消费者运送属于免费处理责任范围的商品时承担相应费用。 -/
def transportFee (freeRemedy consumerTransportRequested : Bool) : Bool :=
  freeRemedy && consumerTransportRequested

theorem transport_fee_when_requested : transportFee true true = true := by decide
example : transportFee true false = false := by decide
example : transportFee false true = false := by decide
```

</details>

> 第六十三条　经营者违反本办法规定应当承担民事赔偿责任和缴纳罚款、罚金的，其财产不足以同时支付时，应当先行承担民事赔偿责任。

[第 63 条 · 民事赔偿与罚款、罚金之间的支付顺位 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国消费者权益保护法》办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事赔偿与罚款、罚金之间的支付顺位。同时承担民事赔偿和罚款或罚金且财产不足时，先行承担民事赔偿责任。 -/
def compensateFirst (civilCompensation administrativeFine criminalFine insufficientAssets : Bool) : Bool :=
  civilCompensation && (administrativeFine || criminalFine) && insufficientAssets

theorem compensation_first_with_criminal_fine (administrativeFine : Bool) :
    compensateFirst true administrativeFine true true = true := by
  cases administrativeFine <;> decide

example : compensateFirst true true false true = true := by decide
example : compensateFirst true false true false = false := by decide
example : compensateFirst true false false true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国献血法》办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a)

索引公布日 2025-11-27，施行日 2025-12-01。

> 第五条　旗县级以上人民政府领导本行政区域内的公民献血工作，统一规划并负责组织、协调有关部门共同做好献血工作，其职责是：
> （一）下达本行政区域内的献血工作计划并监督实施；
> （二）保障本地区实行无偿献血工作所需经费；
> （三）将血液应急保障纳入应急体系，建设符合本地区情况的应急献血队伍；
> （四）采取措施，广泛宣传献血的意义，普及献血科学知识，开展预防和控制经血液途径传播疾病的教育。

[第 5 条 · 第一项和第二项 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国献血法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项和第二项。旗县级以上人民政府下达本行政区域的工作计划，监督实施并保障所需经费 -/
def governmentPlanDuties (atOrAboveBannerCounty inLocalJurisdiction issued supervised funded : Bool) : Bool :=
  !(atOrAboveBannerCounty && inLocalJurisdiction) || (issued && supervised && funded)

theorem planOversightRequired (issued funded : Bool) :
    governmentPlanDuties true true issued false funded = false := by
  cases issued <;> cases funded <;> decide

example : governmentPlanDuties true true true true true = true := by decide
example : governmentPlanDuties true true true false true = false := by decide
```

</details>

> 第六条　旗县级以上人民政府卫生健康主管部门监督管理本行政区域内的献血和输血工作，其职责是：
> （一）统一规划、设置采供血机构；
> （二）拟订本辖区年度献血计划；
> （三）对各单位完成献血工作计划的情况进行监督检查；
> （四）负责采血、供血、用血的监督管理工作，保证血液质量；
> （五）预防和控制经血液途径传播的疾病；
> （六）鼓励和支持医疗临床用血新技术的推广应用。

[第 6 条 · 第二项和第三项 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国献血法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项和第三项。旗县级以上卫生健康主管部门拟订本辖区年度计划并监督检查单位完成计划情况 -/
def healthDepartmentPlanDuties (atOrAboveBannerCounty inLocalJurisdiction drafted reviewed : Bool) : Bool :=
  !(atOrAboveBannerCounty && inLocalJurisdiction) || (drafted && reviewed)

theorem annualPlanReviewRequired (drafted : Bool) :
    healthDepartmentPlanDuties true true drafted false = false := by
  cases drafted <;> decide

example : healthDepartmentPlanDuties true true true true = true := by decide
example : healthDepartmentPlanDuties true true true false = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国节约能源法》办法](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869)

索引公布日 2018-07-26，施行日 2018-07-26。

> 第十五条　年综合能源消费量1000吨标准煤及以上或者年电力消费量500万千瓦时以上的固定资产投资项目应当取得节能审查机关出具的节能审查意见。
> 年综合能源消费量不满1000吨标准煤，且年电力消费量不满500万千瓦时的固定资产投资项目，以及用能工艺简单、节能潜力小的行业（参照国家公布的具体行业目录）的固定资产投资项目不单独进行节能审查。

[第 15 条 · 固定资产投资节能审查 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国节约能源法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定资产投资节能审查。分别表示审查意见门槛与低用能项目的单独审查豁免。目录所列行业也是独立的豁免条件。 -/
def opinionThreshold (coal power : Nat) : Prop :=
  1000 ≤ coal ∨ 5000000 ≤ power

def exemptSeparateReview (coal power : Nat) (listedSimpleIndustry : Prop) : Prop :=
  (coal < 1000 ∧ power < 5000000) ∨ listedSimpleIndustry

theorem lowEnergyExempts (coal power : Nat) (listed : Prop)
    (hc : coal < 1000) (hp : power < 5000000) :
    exemptSeparateReview coal power listed :=
  Or.inl ⟨hc, hp⟩

example : opinionThreshold 1000 0 := by unfold opinionThreshold; decide
example : ¬ opinionThreshold 999 4999999 := by unfold opinionThreshold; decide
example : exemptSeparateReview 999 4999999 False := by unfold exemptSeparateReview; decide
example : ¬ exemptSeparateReview 999 5000000 False := by unfold exemptSeparateReview; decide
```

</details>

> 第二十一条　旗县级以上人民政府质量技术监督部门和出入境检验检疫机构，应当对本行政区域内纳入能源效率标识管理的产品实施监督检查。

[第 21 条 · 能效标识监督检查 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国节约能源法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 能效标识监督检查。旗县级以上政府质量技术监督部门及出入境检验检疫机构依法检查本辖区纳入能源效率标识管理的产品。 -/
def efficiencyInspectionDuty (qualifiedAuthority inArea managedProduct : Prop) : Prop :=
  qualifiedAuthority ∧ inArea ∧ managedProduct

theorem outsideNoInspectionDuty (qualifiedAuthority inArea managedProduct : Prop)
    (outside : ¬ inArea) : ¬ efficiencyInspectionDuty qualifiedAuthority inArea managedProduct :=
  fun duty => outside duty.2.1

example : efficiencyInspectionDuty True True True := by unfold efficiencyInspectionDuty; decide
example : ¬ efficiencyInspectionDuty True False True := by unfold efficiencyInspectionDuty; decide
example : ¬ efficiencyInspectionDuty True True False := by unfold efficiencyInspectionDuty; decide
```

</details>

### [内蒙古自治区实施《中华人民共和国药品管理法》办法](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0)

索引公布日 2020-09-23，施行日 2020-09-23。

> 第七条　自治区鼓励举报药品研制、生产、经营和使用中的违法行为，受理举报部门应当公布举报电话，对举报属实者根据有关规定给予奖励。

[第 7 条 · 举报受理与奖励 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国药品管理法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报受理与奖励。受理举报的部门应公布举报电话。举报属实的，依有关规定给予奖励。 -/
def reportingDutiesMet (receivesReports hotlinePublished verifiedReport rewardGiven : Bool) : Bool :=
  (!receivesReports || hotlinePublished) && (!verifiedReport || rewardGiven)

theorem unpublished_hotline_fails_duty (verifiedReport rewardGiven : Bool) :
    reportingDutiesMet true false verifiedReport rewardGiven = false := by
  rfl

example : reportingDutiesMet true true true true = true := by decide
example : reportingDutiesMet true true true false = false := by decide
```

</details>

> 第二十七条　举办药品交易会，举办者应当向所在地盟行政公署、设区的市人民政府药品监督管理部门登记备案。

[第 27 条 · 交易会备案管辖 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国药品管理法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交易会备案管辖。举办者应向所在地盟行政公署或设区的市人民政府药品监督管理部门登记备案。 -/
inductive FilingOffice where
  | leagueAdministrativeOffice
  | districtCityRegulator
  | other

def venueFilingMet (localOffice filed : Bool) (office : FilingOffice) : Bool :=
  localOffice && filed && (match office with
    | .leagueAdministrativeOffice | .districtCityRegulator => true
    | .other => false)

theorem nonlocal_filing_fails (filed : Bool) (office : FilingOffice) :
    venueFilingMet false filed office = false := by
  rfl

example : venueFilingMet true true .districtCityRegulator = true := by decide
example : venueFilingMet true true .other = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国行政复议法》办法](https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4)

索引公布日 2024-05-30，施行日 2024-07-01。

> 第十八条　当事人认为行政复议人员与本案有利害关系或者有其他关系可能影响公正审理，有权申请行政复议人员回避。
> 行政复议人员认为自己与本案有利害关系或者有其他关系，应当申请回避。
> 前两款规定适用于记录员、翻译人员、鉴定人、勘验人。

[第 18 条 · 仅建模回避申请的主体和关系条件 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国行政复议法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅建模回避申请的主体和关系条件。当事人的申请权与工作人员的自行申请义务分别依照其各自认知判断，人员范围包含第三款列举的主体 -/
inductive ReviewRole where
  | reviewer | clerk | interpreter | appraiser | inspector | other
  deriving DecidableEq

def coveredReviewRole : ReviewRole → Bool
  | .other => false
  | _ => true

def partyMayRequestRecusal (role : ReviewRole)
    (believesInterest believesOtherRelationship believesFairnessAtRisk : Bool) : Bool :=
  coveredReviewRole role &&
    (believesInterest || (believesOtherRelationship && believesFairnessAtRisk))

def staffMustRequestRecusal (role : ReviewRole)
    (believesInterest believesOtherRelationship : Bool) : Bool :=
  coveredReviewRole role && (believesInterest || believesOtherRelationship)

theorem otherRelationshipDistinguishesRecusalTests (role : ReviewRole)
    (covered : coveredReviewRole role = true) (fairnessAtRisk : Bool) :
    partyMayRequestRecusal role false true fairnessAtRisk = fairnessAtRisk ∧
      staffMustRequestRecusal role false true = true := by
  simp [partyMayRequestRecusal, staffMustRequestRecusal, covered]

example : partyMayRequestRecusal .clerk false true true = true := by decide
example : partyMayRequestRecusal .appraiser false true false = false := by decide
example : staffMustRequestRecusal .inspector false true = true := by decide
example : staffMustRequestRecusal .other true true = false := by decide
```

</details>

> 第三十条　违反本办法规定的行为，《中华人民共和国行政复议法》和国家有关法律、法规已经作出规定的，从其规定。

[第 30 条 · 仅建模转致适用条件 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国行政复议法》办法.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅建模转致适用条件。行为须违反本办法，且行政复议法或其他有关国家法律法规已有规定 -/
def referToNationalReviewRule
    (violatesMeasures reviewLawAlreadyRegulates otherNationalRuleAlreadyRegulates : Bool) : Bool :=
  violatesMeasures && (reviewLawAlreadyRegulates || otherNationalRuleAlreadyRegulates)

theorem eitherNationalRuleTriggersReferral
    (reviewLawAlreadyRegulates otherNationalRuleAlreadyRegulates : Bool) :
    referToNationalReviewRule true reviewLawAlreadyRegulates otherNationalRuleAlreadyRegulates = true ↔
      reviewLawAlreadyRegulates = true ∨ otherNationalRuleAlreadyRegulates = true := by
  cases reviewLawAlreadyRegulates <;> cases otherNationalRuleAlreadyRegulates <;> decide

example : referToNationalReviewRule true false true = true := by decide
example : referToNationalReviewRule true false false = false := by decide
example : referToNationalReviewRule false true true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e)

索引公布日 2019-05-31，施行日 2019-05-31。

> 第四十一条　在道路上使用普通车辆牵引故障机动车，只能牵引一辆车，被牵引车辆不得拖带挂车，并且应当有驾驶人操作。

[第 41 条 · 普通车辆在道路上牵引故障机动车 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国道路交通安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通车辆在道路上牵引故障机动车。仅牵引一辆，被牵引车辆未拖带挂车，且有驾驶人操作。 -/
def meetsTowConditions (towedCount : Nat) (hasTrailer hasDriver : Bool) : Bool :=
  (towedCount == 1) && !hasTrailer && hasDriver

theorem twoVehiclesFailTowConditions (hasTrailer hasDriver : Bool) :
    meetsTowConditions 2 hasTrailer hasDriver = false := by
  rfl

example : meetsTowConditions 1 false true = true := by decide
example : meetsTowConditions 1 true true = false := by decide
example : meetsTowConditions 1 false false = false := by decide
```

</details>

> 第四十六条　对仅造成人员轻微伤或者双方车辆损失，事实清楚双方无争议、无交通肇事犯罪嫌疑的，公安机关交通管理部门可以适用简易程序处理。

[第 46 条 · 公安机关交通管理部门适用交通事故简易程序 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国道路交通安全法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关交通管理部门适用交通事故简易程序。仅造成人员轻微伤或者双方车辆损失，且事实清楚、双方无争议、无交通肇事犯罪嫌疑时，可以适用简易程序。 -/
def mayUseSummaryProcedure
    (minorInjuryOnly bothVehiclesLossOnly factsClear noDispute noSuspectedCrime : Bool) : Bool :=
  (minorInjuryOnly || bothVehiclesLossOnly) && factsClear && noDispute && noSuspectedCrime

theorem suspectedCrimeBarsSummaryProcedure (injury vehicles clear undisputed : Bool) :
    mayUseSummaryProcedure injury vehicles clear undisputed false = false := by
  simp [mayUseSummaryProcedure]

example : mayUseSummaryProcedure false true true true true = true := by decide
example : mayUseSummaryProcedure true false true false true = false := by decide
example : mayUseSummaryProcedure false false true true true = false := by decide
```

</details>

### [内蒙古自治区实施《中华人民共和国防洪法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b)

索引公布日 2012-03-31。

> 第十四条　整治河道和修建堤防工程，应当按照规划治导线实施。江河、河段规划治导线的拟定与批准，按照本办法第七条规定的防洪规划编制与批准权限执行。

[第 14 条 · 河道整治、堤防修建及江河、河段规划治导线的拟定与批准 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国防洪法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道整治、堤防修建及江河、河段规划治导线的拟定与批准。两类工程须遵循规划治导线，江河和河段治导线的拟定批准均转引第七条权限。 -/
inductive FloodWork where
  | riverRegulation | embankment | other

inductive GuidanceLocation where
  | river | riverSection | other

def mustFollowGuidanceLine : FloodWork → Bool
  | .riverRegulation | .embankment => true
  | .other => false

def usesArticleSevenAuthority : GuidanceLocation → Bool
  | .river | .riverSection => true
  | .other => false

theorem riverEmbankmentRequiresGuidance :
    mustFollowGuidanceLine .embankment = true ∧
      usesArticleSevenAuthority .riverSection = true :=
  ⟨rfl, rfl⟩

example : mustFollowGuidanceLine .riverRegulation = true := rfl
example : usesArticleSevenAuthority .other = false := rfl
```

</details>

> 第二十四条　旗县级以上人民政府设立防汛指挥机构，负责领导、组织、指挥本行政区域的防汛抗洪工作，在本级水行政主管部门设立常设防汛办事机构，具体负责防汛指挥的日常工作。
> 同一流域内的有关地区要建立防洪协调制度，根据洪涝规律和上下游、左右岸的关系，共同采取措施，互相配合，形成流域联合防洪体系。

[第 24 条 · 旗县级以上政府防汛机构和同一流域有关地区协调 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国防洪法》办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上政府防汛机构和同一流域有关地区协调。常设办事机构设在本级水行政主管部门，同一流域有关地区建立协调制度。 -/
def permanentOfficeAtWaterDepartment (countyOrAbove sameLevel waterDepartment permanent : Bool) : Bool :=
  countyOrAbove && sameLevel && waterDepartment && permanent

def mustCoordinateFloodControl (sameBasin relevantRegions : Bool) : Bool :=
  sameBasin && relevantRegions

theorem countyOfficeAndBasinCoordination (sameLevel waterDepartment permanent : Bool) :
    (permanentOfficeAtWaterDepartment true sameLevel waterDepartment permanent = true ↔
     sameLevel = true ∧ waterDepartment = true ∧ permanent = true) ∧
      mustCoordinateFloodControl true true = true := by
  simp [permanentOfficeAtWaterDepartment, mustCoordinateFloodControl, and_assoc]

example : permanentOfficeAtWaterDepartment true true true true = true := rfl
example : permanentOfficeAtWaterDepartment true false true true = false := rfl
example : permanentOfficeAtWaterDepartment true true false true = false := rfl
example : mustCoordinateFloodControl false true = false := rfl
example : mustCoordinateFloodControl true false = false := rfl
```

</details>

### [内蒙古自治区实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee)

国家库快照版本 4028abcc61277793016127d90a6017ee。

> 第五条　集会、游行、示威的主管机关，是集会、游行、示威举行地的城市公安分局、旗、县(市)公安局；游行、示威路线经过两个以上旗、县(市)、区的，由所经过的旗、县、市、区的共同上一级公安机关主管。

[第 5 条 · 跨行政区路线的主管机关 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区路线的主管机关。集会由举行地主管；游行、示威路线经过两个以上列举行政区时，由共同上一级公安机关主管。 -/
inductive EventKind where
  | assembly | procession | demonstration

inductive Competence where
  | localOffice | commonSuperior
  deriving DecidableEq

def eventCompetence (kind : EventKind) (districts : Nat) : Competence :=
  match kind with
  | .assembly => .localOffice
  | .procession | .demonstration =>
    if 2 ≤ districts then .commonSuperior else .localOffice

theorem routeAuthorityAtTwo (districts : Nat) (h : 2 ≤ districts) :
    eventCompetence .procession districts = .commonSuperior ∧
    eventCompetence .demonstration districts = .commonSuperior := by
  simp [eventCompetence, h]

example : eventCompetence .procession 1 = .localOffice := by decide
example : eventCompetence .demonstration 2 = .commonSuperior := by decide
example : eventCompetence .assembly 2 = .localOffice := by decide
```

</details>

> 第七条　举行集会、游行、示威必须有负责人。负责人有两人以上的，应确定一人为主要负责人。负责人代表集会、游行、示威群体提出申请或者复议申请，组织集会、游行、示威，负责维持秩序，并依法对群体行为承担责任。

[第 7 条 · 负责人配置 · 查看 Lean 形式化](内蒙古自治区实施《中华人民共和国集会游行示威法》办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责人配置。至少有一名负责人；有两人以上时须从中确定一名主要负责人。 -/
def organizerArrangement (organizers designatedLeads : Nat) : Prop :=
  1 ≤ organizers ∧ (2 ≤ organizers → designatedLeads = 1)

theorem multipleOrganizersRequireOneLead (organizers designatedLeads : Nat)
    (h : 2 ≤ organizers) :
    organizerArrangement organizers designatedLeads ↔ designatedLeads = 1 := by
  have nonempty : 1 ≤ organizers := Nat.le_trans (by decide : 1 ≤ 2) h
  simp [organizerArrangement, nonempty, h]

example : organizerArrangement 2 1 := by unfold organizerArrangement; decide
example : ¬ organizerArrangement 2 2 := by unfold organizerArrangement; decide
example : ¬ organizerArrangement 0 0 := by unfold organizerArrangement; decide
```

</details>

### [内蒙古自治区家庭教育促进条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86)

索引公布日 2022-12-27，施行日 2023-03-01。

> 第八条　未成年人的父母或者其他监护人承担对未成年人实施家庭教育的主体责任,应当针对不同年龄段未成年人的身心发展特点，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。

[第 8 条 · 未成年人家庭教育 · 查看 Lean 形式化](内蒙古自治区家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人家庭教育。父母或其他监护人承担主体责任。所实施的教育应针对不同年龄段的身心发展特点，并使用正确思想、方法和行为。 -/
def familyEducationRequirements (ageAdjusted correctThinking correctMethods correctConduct : Bool) : Bool :=
  ageAdjusted && correctThinking && correctMethods && correctConduct

theorem ageAppropriateEducation (a t m c : Bool) :
    familyEducationRequirements a t m c = true ↔
      a = true ∧ t = true ∧ m = true ∧ c = true := by
  cases a <;> cases t <;> cases m <;> cases c <;> decide

example : familyEducationRequirements true true true true = true := by decide
example : familyEducationRequirements false true true true = false := by decide
example : familyEducationRequirements true true false true = false := by decide
```

</details>

> 第二十条　未成年人的父母或者其他监护人应当参加有关国家机关、医疗保健机构、群团组织、嘎查村民委员会、居民委员会、学校和幼儿园开展的家庭教育指导活动，接受家庭教育指导。
> 未成年人的父母或者其他监护人参加家庭教育指导活动，其所在单位应当予以支持。

[第 20 条 · 家庭教育指导活动的单位支持 · 查看 Lean 形式化](内蒙古自治区家庭教育促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭教育指导活动的单位支持。未成年人的父母或其他监护人参加家庭教育指导活动时，所在单位应当予以支持。 -/
def employerSupportTriggered
    (parent otherGuardian attendsGuidance : Bool) : Bool :=
  (parent || otherGuardian) && attendsGuidance

theorem otherGuardianTriggersEmployerSupport (parent attendsGuidance : Bool) :
    employerSupportTriggered parent true attendsGuidance = attendsGuidance := by
  simp [employerSupportTriggered]

example : employerSupportTriggered false true true = true := by decide
example : employerSupportTriggered true false false = false := by decide
example : employerSupportTriggered false false true = false := by decide
```

</details>

### [内蒙古自治区就业促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第十一条　旗县级以上人民政府根据就业状况和就业目标，加大资金投入，在同级财政预算中应当足额安排就业补助资金。

[第 11 条 · 就业补助资金安排 · 查看 Lean 形式化](内蒙古自治区就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业补助资金安排。对旗县级以上人民政府核验同级预算是否足额 -/
def employmentBudgetCompliant (countyOrHigher sameLevel : Bool) (required allocated : Nat) : Prop :=
  countyOrHigher = true → sameLevel = true ∧ required ≤ allocated

theorem shortfall_fails_employment_budget (required allocated : Nat)
    (shortfall : allocated < required) : ¬ employmentBudgetCompliant true true required allocated := by
  intro compliant
  exact (Nat.not_le_of_gt shortfall) (compliant rfl).2

example : employmentBudgetCompliant true true 100 100 := by unfold employmentBudgetCompliant; decide
example : ¬ employmentBudgetCompliant true false 100 120 := by unfold employmentBudgetCompliant; decide
```

</details>

> 第四十条　人力资源和社会保障行政部门应当对本条例的实施情况进行监督检查，建立举报制度，受理对违反本条例行为的举报，并及时处理。

[第 40 条 · 实施监督及举报处理 · 查看 Lean 形式化](内蒙古自治区就业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施监督及举报处理。核验主管部门的一般职责及收到违规举报后的处理职责 -/
def reportProcedure (oversight reportingSystem violationReport accepted timely : Bool) : Prop :=
  oversight = true ∧ reportingSystem = true ∧
    (violationReport = true → accepted = true ∧ timely = true)

theorem accepted_report_still_requires_timely_handling (oversight reportingSystem : Bool) :
    ¬ reportProcedure oversight reportingSystem true true false := by
  intro compliant
  cases (compliant.2.2 rfl).2

example : reportProcedure true true true true true := by unfold reportProcedure; decide
example : ¬ reportProcedure true false false false false := by unfold reportProcedure; decide
```

</details>

### [内蒙古自治区工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第四条　旗县级以上地方工会负责组织、指导、协调和实施本行政区域的工会劳动法律监督。
> 产业工会负责组织、指导、协调和实施本产业的工会劳动法律监督。
> 基层工会负责组织、指导、协调和实施本单位、本区域内的工会劳动法律监督。

[第 4 条 · 三级工会的劳动法律监督范围 · 查看 Lean 形式化](内蒙古自治区工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三级工会的劳动法律监督范围。按工会类型对应其法定监督范围，基层工会涵盖本单位和本区域。 -/
inductive UnionTier where
  | localCountyOrAbove | industry | grassroots

inductive OversightScope where
  | administrativeRegion | industry | workUnit | localArea

def assignedScope : UnionTier → OversightScope → Bool
  | .localCountyOrAbove, .administrativeRegion => true
  | .industry, .industry => true
  | .grassroots, .workUnit | .grassroots, .localArea => true
  | _, _ => false

theorem grassrootsScopes (scope : OversightScope) :
    assignedScope .grassroots scope = true ↔ scope = .workUnit ∨ scope = .localArea := by
  cases scope <;> simp [assignedScope]

example : assignedScope .industry .industry = true := rfl
example : assignedScope .localCountyOrAbove .workUnit = false := rfl
```

</details>

> 第二十五条　上级工会劳动法律监督委员会发现用人单位违反劳动法律法规，情节严重的，经所在工会同意，可以直接进行监督，并按照本条例规定，由所在工会发出劳动法律监督意见书、建议书。

[第 25 条 · 上级工会劳动法律监督委员会直接监督 · 查看 Lean 形式化](内蒙古自治区工会劳动法律监督条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上级工会劳动法律监督委员会直接监督。检验发现用人单位违反劳动法律法规、情节严重并取得所在工会同意的条件。 -/
def directOversightPermitted (violationFound serious unionConsents : Bool) : Bool :=
  violationFound && serious && unionConsents

theorem directOversightConditions (violationFound serious unionConsents : Bool) :
    directOversightPermitted violationFound serious unionConsents = true ↔
      violationFound = true ∧ serious = true ∧ unionConsents = true := by
  simp [directOversightPermitted, and_assoc]

example : directOversightPermitted true true true = true := rfl
example : directOversightPermitted true true false = false := rfl
```

</details>

> 第三十一条　用人单位应当保障工会劳动法律监督员履行职责所需要的条件和时间。
> 用人单位不得以调整工作岗位、降低职级、免除职务、扣减工资福利、解除劳动关系等方式，对依法履行职责的工会劳动法律监督员进行打击报复。工会劳动法律监督员劳动合同期限短于任期的，劳动合同期限自动延长至任期期满，但是个人有严重违反劳动纪律或者规章制度等行为、退休或者本人不愿延长的除外。

[第 31 条 · 第二款末句劳动合同期限自动延长 · 查看 Lean 形式化](内蒙古自治区工会劳动法律监督条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款末句劳动合同期限自动延长。当合同期限短于任期时，检验严重违反劳动纪律或规章制度等行为、退休及本人不愿延长的例外。 -/
def extendedContractEnd (contractEnd termEnd : Nat)
    (seriousMisconduct retired declinesExtension : Bool) : Nat :=
  if contractEnd < termEnd && !seriousMisconduct && !retired && !declinesExtension
  then termEnd
  else contractEnd

theorem contractExtendedToTermEnd (contractEnd termEnd : Nat) (short : contractEnd < termEnd) :
    extendedContractEnd contractEnd termEnd false false false = termEnd := by
  simp [extendedContractEnd, short]

example : extendedContractEnd 3 5 false false false = 5 := by decide
example : extendedContractEnd 3 5 false false true = 3 := by decide
example : extendedContractEnd 5 3 false false false = 5 := by decide
```

</details>

> 第三十三条　违反本条例规定的行为，《中华人民共和国工会法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 33 条 · 国家有关法律法规中的具体处罚规定 · 查看 Lean 形式化](内蒙古自治区工会劳动法律监督条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家有关法律法规中的具体处罚规定。检验违反本条例的行为已有国家法律法规具体处罚规定时的指引。 -/
def refersToNationalPenalty (localViolation nationalSpecificPenalty : Bool) : Bool :=
  localViolation && nationalSpecificPenalty

theorem nationalPenaltyReferenceConditions (localViolation nationalSpecificPenalty : Bool) :
    refersToNationalPenalty localViolation nationalSpecificPenalty = true ↔
      localViolation = true ∧ nationalSpecificPenalty = true := by
  simp [refersToNationalPenalty]

example : refersToNationalPenalty true true = true := rfl
example : refersToNationalPenalty true false = false := rfl
```

</details>

> 第三十六条　投诉举报人故意歪曲事实，提供虚假信息，恶意举报，给用人单位造成损失的，依法承担民事责任。

[第 36 条 · 恶意举报造成用人单位损失的民事责任条款 · 查看 Lean 形式化](内蒙古自治区工会劳动法律监督条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恶意举报造成用人单位损失的民事责任条款。检验投诉举报人故意歪曲事实、提供虚假信息、恶意举报并给用人单位造成损失的情形。 -/
def maliciousReportClause (deliberateDistortion falseInformation maliciousReport employerLoss : Bool) :
    Bool :=
  deliberateDistortion && falseInformation && maliciousReport && employerLoss

theorem maliciousReportConditions
    (deliberateDistortion falseInformation maliciousReport employerLoss : Bool) :
    maliciousReportClause deliberateDistortion falseInformation maliciousReport employerLoss = true ↔
      deliberateDistortion = true ∧ falseInformation = true ∧ maliciousReport = true ∧
      employerLoss = true := by
  simp [maliciousReportClause, and_assoc]

example : maliciousReportClause true true true true = true := rfl
example : maliciousReportClause true true true false = false := rfl
```

</details>

> 第三十七条　违反本条例规定，工会劳动法律监督员损害职工或者用人单位合法权益的，由所在工会责令改正；情节严重的，取消其工会劳动法律监督员资格，收回《工会劳动法律监督员证》；造成损失的，依法承担民事责任。

[第 37 条 · 监督员损害合法权益且情节严重时的资格和证件处理 · 查看 Lean 形式化](内蒙古自治区工会劳动法律监督条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督员损害合法权益且情节严重时的资格和证件处理。以工会劳动法律监督员违反本条例并损害职工或用人单位合法权益为基础，严重情节触发取消资格及收回证件。 -/
inductive SeriousCaseAction where
  | revokeQualification | recoverCertificate

def seriousCaseRequires (violation rightsHarm serious : Bool) : SeriousCaseAction → Bool
  | .revokeQualification | .recoverCertificate => violation && rightsHarm && serious

theorem seriousCaseActions (violation rightsHarm serious : Bool) :
    (seriousCaseRequires violation rightsHarm serious .revokeQualification = true ∧
      seriousCaseRequires violation rightsHarm serious .recoverCertificate = true) ↔
      violation = true ∧ rightsHarm = true ∧ serious = true := by
  simp [seriousCaseRequires, and_assoc]

example : seriousCaseRequires true true true .revokeQualification = true := rfl
example : seriousCaseRequires true true false .recoverCertificate = false := rfl
```

</details>

### [内蒙古自治区建设国家向北开放重要桥头堡促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860)

索引公布日 2023-07-31，施行日 2023-09-01。

> 第十七条　自治区人民政府、口岸所在地盟行政公署和设区的市人民政府及交通运输、发展改革、铁路、通信等部门和单位应当以跨境通道和口岸建设为重点，对接口岸集疏运设施网络，提升口岸集疏运能力。

[第 17 条 · 口岸集疏运建设 · 查看 Lean 形式化](内蒙古自治区建设国家向北开放重要桥头堡促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 口岸集疏运建设。分别核对建设重点是否落在跨境通道与口岸，以及是否实际对接集疏运网络。 -/
def portTransportCheck (crossBorderPriority portPriority networkConnected : Bool) : Bool :=
  crossBorderPriority && portPriority && networkConnected

theorem portPriorityWithoutNetworkFails (crossBorderPriority portPriority : Bool) :
    portTransportCheck crossBorderPriority portPriority false = false := by
  cases crossBorderPriority <;> cases portPriority <;> rfl

example : portTransportCheck true true true = true := rfl
example : portTransportCheck true false true = false := rfl
```

</details>

> 第二十九条　自治区人民政府、口岸所在地盟行政公署和设区的市人民政府及相关部门应当创新发展口岸边民互市贸易区，扩大边民互市贸易进口商品范围和规模，推进边民互市进口商品落地加工，引导互市贸易向加工、投资、贸易一体化方向发展。

[第 29 条 · 边民互市贸易的扩大与加工 · 查看 Lean 形式化](内蒙古自治区建设国家向北开放重要桥头堡促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 边民互市贸易的扩大与加工。分别核对进口商品范围和规模的扩大，以及落地加工与加工、投资、贸易一体化引导。 -/
def borderTradeDevelopmentCheck (rangeExpanded scaleExpanded localProcessing integrationGuided : Bool) :
    Bool :=
  rangeExpanded && scaleExpanded && localProcessing && integrationGuided

theorem expandedTradeWithoutProcessingFails (integrationGuided : Bool) :
    borderTradeDevelopmentCheck true true false integrationGuided = false := by
  cases integrationGuided <;> rfl

example : borderTradeDevelopmentCheck true true true true = true := rfl
example : borderTradeDevelopmentCheck false true true true = false := rfl
```

</details>

### [内蒙古自治区建设国家重要农畜产品生产基地促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478)

索引公布日 2023-07-31，施行日 2023-09-01。

> 第三十八条　旗县级以上人民政府应当发挥政府引导、市场主导、企业主体作用，建立健全品牌创建、运营管理和保护机制，推动品种培优、品质提升、品牌打造和标准化生产，打造地域特色明显、带动能力突出、产品特征鲜明的区域公用品牌、企业品牌、产品品牌，构建标准化生产、产业化运营、品牌化营销、融合化发展的品牌农牧业发展新格局。

[第 38 条 · 旗县级以上人民政府品牌机制 · 查看 Lean 形式化](内蒙古自治区建设国家重要农畜产品生产基地促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上人民政府品牌机制。品牌创建、运营管理及保护为三项机制要素。 -/
def brandMechanisms (creation operation protection : Bool) : Bool :=
  creation && operation && protection

theorem missingProtection (creation operation : Bool) :
    brandMechanisms creation operation false = false := by
  cases creation <;> cases operation <;> decide

example : brandMechanisms true true true = true := by decide
example : brandMechanisms true true false = false := by decide
```

</details>

> 第五十七条　旗县级以上人民政府应当创新产销对接机制，充分发挥政府的服务作用和龙头企业的引领作用，实施“数商兴农”和“互联网+”农畜产品出村进城工程，鼓励发展农畜产品电商直采、定制生产等模式，推动农畜产品直播电商基地建设，建立健全自主终端销售网络平台，以销促产、产销联动，形成稳定的农畜产品输出渠道。

[第 57 条 · 旗县级以上人民政府产销对接 · 查看 Lean 形式化](内蒙古自治区建设国家重要农畜产品生产基地促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上人民政府产销对接。分别记录两项工程的实施。 -/
def salesProjects (digitalCommerce internetAccess : Bool) : Bool :=
  digitalCommerce && internetAccess

theorem missingProject (digitalCommerce : Bool) :
    salesProjects digitalCommerce false = false := by
  cases digitalCommerce <;> decide

example : salesProjects true true = true := by decide
example : salesProjects false true = false := by decide
```

</details>

### [内蒙古自治区建设国家重要能源和战略资源基地促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825)

索引公布日 2023-07-31，施行日 2023-09-01。

> 第四十五条　在开采战略资源的同时，对具有工业价值的共生和伴生矿产应当统一规划，综合开采，综合利用，防止浪费；对暂时不能综合开采或者必须同时采出而暂时还不能综合利用的矿产以及含有有用组分的尾矿，应当采取有效的保护措施，防止损失破坏。

[第 45 条 · 战略资源开采中的矿产及尾矿 · 查看 Lean 形式化](内蒙古自治区建设国家重要能源和战略资源基地促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战略资源开采中的矿产及尾矿。对暂不能综合开采的矿产、必须同时采出但暂不能综合利用的矿产、有用组分尾矿采取保护措施。 -/
def mineralProtectionRequired (temporarilyCannotMine mustExtractTogether
    temporarilyCannotUse tailingsWithUsefulComponents : Bool) : Bool :=
  temporarilyCannotMine || (mustExtractTogether && temporarilyCannotUse) ||
    tailingsWithUsefulComponents

theorem needsProtectionOfMinerals (mustExtractTogether temporarilyCannotUse : Bool) :
    mineralProtectionRequired false mustExtractTogether temporarilyCannotUse false =
      (mustExtractTogether && temporarilyCannotUse) := by
  simp [mineralProtectionRequired]

example : mineralProtectionRequired false true true false = true := by decide
example : mineralProtectionRequired false false true false = false := by decide
example : mineralProtectionRequired false false false true = true := by decide
```

</details>

> 第五十七条　自治区加强新能源电源规划和电网统筹协调，风电光伏发电等新能源电源项目与配套送出工程应当同步规划、同步实施。

[第 57 条 · 新能源电源项目及配套送出工程 · 查看 Lean 形式化](内蒙古自治区建设国家重要能源和战略资源基地促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新能源电源项目及配套送出工程。项目与配套送出工程须同时满足同步规划与同步实施。 -/
def coordinationSatisfied (planningSynchronized implementationSynchronized : Bool) : Bool :=
  planningSynchronized && implementationSynchronized

theorem synchronizationAlsoRequiresImplementation (implementationSynchronized : Bool) :
    coordinationSatisfied true implementationSynchronized =
      implementationSynchronized := rfl

example : coordinationSatisfied true true = true := by decide
example : coordinationSatisfied true false = false := by decide
example : coordinationSatisfied false true = false := by decide
```

</details>

### [内蒙古自治区建设我国北方重要生态安全屏障促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a)

索引公布日 2023-07-31，施行日 2023-09-01。

> 第十三条　旗县级以上人民政府应当严格落实草原征占用审核审批制度，重点保障基础设施、公共事业和民生工程建设项目使用草原需求，严禁不符合主体功能定位的各类建设项目和高耗能、高排放项目占用草原。
> 严格控制矿产资源开发项目外排土场占用草原，严格控制矿区范围外布局的进场道路、工业广场、尾矿库等生产辅助设施占用草原。

[第 13 条 · 第一款所列草原占用禁项 · 查看 Lean 形式化](内蒙古自治区建设我国北方重要生态安全屏障促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列草原占用禁项。不符合主体功能定位或者属于高耗能、高排放组别的建设项目，落入第一款所列草原占用禁项。 -/
def grasslandOccupationBannedByListedGrounds
    (fitsFunctionalDesignation highEnergyAndEmissions : Bool) : Bool :=
  !fitsFunctionalDesignation || highEnergyAndEmissions

theorem listedGroundsForGrasslandBan (fitsFunctionalDesignation highEnergyAndEmissions : Bool) :
    grasslandOccupationBannedByListedGrounds fitsFunctionalDesignation highEnergyAndEmissions = true ↔
      fitsFunctionalDesignation = false ∨ highEnergyAndEmissions = true := by
  cases fitsFunctionalDesignation <;> cases highEnergyAndEmissions <;> decide

example : grasslandOccupationBannedByListedGrounds true true = true := rfl
example : grasslandOccupationBannedByListedGrounds true false = false := rfl
example : grasslandOccupationBannedByListedGrounds false false = true := rfl
```

</details>

> 第十八条　自治区对公益林实施严格保护。
> 旗县级以上人民政府林业主管部门应当有计划地组织公益林经营者对公益林中生态功能低下的疏林、残次林、低质低效林等实施改造，对中幼林实施森林抚育，提高公益林的质量和生态保护功能。

[第 18 条 · 第二款组织经营者改造、抚育的列明对象 · 查看 Lean 形式化](内蒙古自治区建设我国北方重要生态安全屏障促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款组织经营者改造、抚育的列明对象。旗县级以上林业主管部门有计划地组织经营者改造公益林中列举的生态功能低下林分，对中幼林组织森林抚育。 -/
inductive ListedForestCategory where
  | lowFunctionSparse | lowFunctionDegraded | lowFunctionLowQualityEfficiency | youngOrMiddleAged

inductive ForestWork where
  | improve | tend
  deriving DecidableEq

def organizedForestWork : ListedForestCategory → ForestWork
  | .lowFunctionSparse | .lowFunctionDegraded | .lowFunctionLowQualityEfficiency => .improve
  | .youngOrMiddleAged => .tend

theorem listedPublicBenefitForestWork (forest : ListedForestCategory) :
    organizedForestWork forest = .tend ↔ forest = .youngOrMiddleAged := by
  cases forest <;> simp [organizedForestWork]

example : organizedForestWork .lowFunctionDegraded = .improve := rfl
example : organizedForestWork .youngOrMiddleAged ≠ .improve := by decide
```

</details>

### [内蒙古自治区引绰济辽工程管理和保护条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb)

索引公布日 2025-07-24，施行日 2025-09-01。

> 第十二条　引绰济辽工程管理单位应当在引绰济辽工程管理范围和保护范围设立界桩、界碑等保护标志或者公告牌、警示标志等标识标牌，任何单位和个人不得擅自移动、涂改、损毁。

[第 12 条 · 工程管理单位设立标志的范围 · 查看 Lean 形式化](内蒙古自治区引绰济辽工程管理和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程管理单位设立标志的范围。工程管理单位应在工程管理范围和保护范围设立保护标志或者标识标牌。 -/
inductive ProjectArea where
  | management | protection | outside

def signPlacementRequirementMet (area : ProjectArea)
    (protectiveMarker identificationSign : Bool) : Bool :=
  match area with
  | .management | .protection => protectiveMarker || identificationSign
  | .outside => true

theorem signsWhenNoProtectiveMarker (sign : Bool) :
    (signPlacementRequirementMet .management false sign = true ∧
      signPlacementRequirementMet .protection false sign = true) ↔ sign = true := by
  simp [signPlacementRequirementMet]

example : signPlacementRequirementMet .management true false = true := rfl
example : signPlacementRequirementMet .protection false false = false := rfl
```

</details>

> 第十四条　在引绰济辽工程保护范围内，不得从事影响引绰济辽工程运行和危害引绰济辽工程安全的爆破、打井、采石、取土等活动，不得在地下输水管道上方种植根系可能深达管涵埋设部位的乔木、大型灌木等植物。

[第 14 条 · 工程保护范围内地下输水管道上方的植物种植 · 查看 Lean 形式化](内蒙古自治区引绰济辽工程管理和保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程保护范围内地下输水管道上方的植物种植。检验种植地点位于工程保护范围且在地下输水管道上方，以及植物根系可能深达管涵埋设部位的条件。 -/
def plantingProhibited (inProtectionArea abovePipe rootsMayReachBurial : Bool) : Bool :=
  inProtectionArea && abovePipe && rootsMayReachBurial

theorem plantingRestrictionInProtectionArea (abovePipe rootsMayReachBurial : Bool) :
    plantingProhibited true abovePipe rootsMayReachBurial = true ↔
      abovePipe = true ∧ rootsMayReachBurial = true := by
  simp [plantingProhibited]

example : plantingProhibited true true true = true := rfl
example : plantingProhibited true true false = false := rfl
```

</details>

### [内蒙古自治区志愿服务条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第五十二条　自治区建立志愿服务领域信用信息归集机制，有关部门和单位应当将有良好志愿服务记录或者受到表彰、奖励的志愿者和志愿服务组织信息向自治区公共信用信息服务平台归集，依法给予信用激励。
> 法律责任

[第 52 条 · 向自治区公共信用信息服务平台归集的信息范围 · 查看 Lean 形式化](内蒙古自治区志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向自治区公共信用信息服务平台归集的信息范围。对志愿者或者志愿服务组织，有良好志愿服务记录或者受到表彰、奖励时，其信息纳入列明归集范围。 -/
def volunteerCreditCollection (listedSubject goodRecord commended rewarded : Bool) : Bool :=
  listedSubject && (goodRecord || commended || rewarded)

theorem creditCollectionCriteria (listedSubject goodRecord commended rewarded : Bool) :
    volunteerCreditCollection listedSubject goodRecord commended rewarded = true ↔
      listedSubject = true ∧
        (goodRecord = true ∨ commended = true ∨ rewarded = true) := by
  simp [volunteerCreditCollection, or_assoc]

example : volunteerCreditCollection true false false true = true := rfl
example : volunteerCreditCollection true false false false = false := rfl
example : volunteerCreditCollection false true true true = false := rfl
```

</details>

> 第五十六条　旗县级以上人民政府民政部门和其他有关部门及其工作人员违反本条例规定，未依法履行监督管理职责，或者滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
> 附  则

[第 56 条 · 监管失职等情形中的处分对象及行为条件 · 查看 Lean 形式化](内蒙古自治区志愿服务条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管失职等情形中的处分对象及行为条件。对条文所涉部门及其工作人员的列明行为，分别核对未依法履行监管职责、滥用职权、玩忽职守、徇私舞弊和人员责任。 -/
def listedVolunteerDiscipline (responsibleSupervisor otherDirectlyResponsible
    supervisionFailure abuseOfAuthority dereliction favoritism : Bool) : Bool :=
  (responsibleSupervisor || otherDirectlyResponsible) &&
    (supervisionFailure || abuseOfAuthority || dereliction || favoritism)

theorem disciplineRequiresCoveredResponsibilityAndConduct (responsibleSupervisor
    otherDirectlyResponsible supervisionFailure abuseOfAuthority dereliction favoritism : Bool) :
    listedVolunteerDiscipline responsibleSupervisor otherDirectlyResponsible
      supervisionFailure abuseOfAuthority dereliction favoritism = true ↔
      (responsibleSupervisor = true ∨ otherDirectlyResponsible = true) ∧
        (supervisionFailure = true ∨ abuseOfAuthority = true ∨
          dereliction = true ∨ favoritism = true) := by
  simp [listedVolunteerDiscipline, or_assoc]

example : listedVolunteerDiscipline false true false true false false = true := rfl
example : listedVolunteerDiscipline false false true true true true = false := rfl
example : listedVolunteerDiscipline true false false false false false = false := rfl
```

</details>

### [内蒙古自治区教育条例](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9)

索引公布日 2021-09-29，施行日 2022-01-01。

> 第七十七条　民办学校的举办者可以自主选择设立非营利性或者营利性民办学校。但是，不得设立实施义务教育的营利性民办学校。
> 非营利性民办学校的举办者不得取得办学收益，学校的办学结余全部用于办学；营利性民办学校的举办者可以取得办学收益，学校的办学结余依照公司法等有关法律、行政法规的规定处理。

[第 77 条 · 营利性民办学校不得实施义务教育 · 查看 Lean 形式化](内蒙古自治区教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营利性民办学校不得实施义务教育。设立营利性民办学校并实施义务教育，触发第一款的禁止条件。 -/
def privateSchoolEstablishmentBanned
    (forProfit providesCompulsoryEducation : Bool) : Bool :=
  forProfit && providesCompulsoryEducation

theorem listedPrivateSchoolEstablishmentBan (forProfit providesCompulsoryEducation : Bool) :
    privateSchoolEstablishmentBanned forProfit providesCompulsoryEducation = true ↔
      forProfit = true ∧ providesCompulsoryEducation = true := by
  simp [privateSchoolEstablishmentBanned]

example : privateSchoolEstablishmentBanned true true = true := rfl
example : privateSchoolEstablishmentBanned false true = false := rfl
example : privateSchoolEstablishmentBanned true false = false := rfl
```

</details>

> 第八十条　实施普通高中教育、义务教育的民办学校可以基于国家课程标准自主开设有特色的课程，实施教育教学创新，自主设置的课程应当报教育行政部门备案。

[第 80 条 · 自主设置课程的备案条件 · 查看 Lean 形式化](内蒙古自治区教育条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自主设置课程的备案条件。实施普通高中教育或义务教育的民办学校，自主设置的课程应报教育行政部门备案。 -/
def privateCourseFilingRequired
    (upperSecondary compulsory selfDesigned : Bool) : Bool :=
  (upperSecondary || compulsory) && selfDesigned

theorem listedCourseFilingConditions (upperSecondary compulsory selfDesigned : Bool) :
    privateCourseFilingRequired upperSecondary compulsory selfDesigned = true ↔
      (upperSecondary = true ∨ compulsory = true) ∧ selfDesigned = true := by
  simp [privateCourseFilingRequired]

example : privateCourseFilingRequired false true true = true := rfl
example : privateCourseFilingRequired true false false = false := rfl
example : privateCourseFilingRequired false false true = false := rfl
```

</details>

### [内蒙古自治区数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d)

索引公布日 2024-05-30，施行日 2024-07-01。

> 第十八条　自治区人民政府及数据管理、发展改革、科技、工业和信息化、能源、通信管理等有关部门应当系统优化算力基础设施布局，统筹推进通用数据中心、超级计算中心、智能计算中心、边缘数据中心等算力基础设施建设，加强传统数据中心优化升级改造，推动云计算、边缘计算等多元计算协同发展，构建高效协同的数据处理体系，推进绿色算力发展，促进算力一体化、规模化、集约化、绿色化，提升高实时性、非实时性算力保障能力。

[第 18 条 · 算力基础设施布局与建设职责 · 查看 Lean 形式化](内蒙古自治区数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 算力基础设施布局与建设职责。自治区人民政府及有关部门负有优化算力基础设施布局、统筹推进算力基础设施建设的职责。 -/
def meetsLayoutAndConstruction (optimizedLayout coordinatedConstruction : Bool) : Bool :=
  optimizedLayout && coordinatedConstruction

theorem layoutAndConstructionDuties (optimizedLayout coordinatedConstruction : Bool) :
    meetsLayoutAndConstruction optimizedLayout coordinatedConstruction = true ↔
      optimizedLayout = true ∧ coordinatedConstruction = true := by
  cases optimizedLayout <;> cases coordinatedConstruction <;> decide

example : meetsLayoutAndConstruction true true = true := rfl
example : meetsLayoutAndConstruction true false = false := rfl
example : meetsLayoutAndConstruction false true = false := rfl
```

</details>

> 第六十七条　旗县级以上人民政府应当将数字经济领域引进的高层次、高技能以及紧缺人才纳入政府人才支持政策体系，为其在职称评定、住房、落户、医疗保障以及配偶就业、子女入学等方面提供支持。
> 鼓励企业事业组织等培养符合数字经济发展需求的创新型、应用型、复合型人才。推进数字经济相关学科建设，支持高等学校、中等职业学校开设数字经济相关专业、课程，与企业合作办学，共建现代产业学院、联合实验室、实习基地等，培养数字经济相关人才。

[第 67 条 · 引进人才纳入政府人才支持政策体系 · 查看 Lean 形式化](内蒙古自治区数字经济促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进人才纳入政府人才支持政策体系。旗县级以上人民政府应当将数字经济领域引进的高层次、高技能以及紧缺人才纳入政府人才支持政策体系。 -/
def coveredTalent (introducedInDigitalEconomy highLevel highSkill inShortSupply : Bool) : Bool :=
  introducedInDigitalEconomy && (highLevel || highSkill || inShortSupply)

theorem talentInclusionConditions (introducedInDigitalEconomy highLevel highSkill inShortSupply : Bool) :
    coveredTalent introducedInDigitalEconomy highLevel highSkill inShortSupply = true ↔
      introducedInDigitalEconomy = true ∧
        (highLevel = true ∨ highSkill = true ∨ inShortSupply = true) := by
  cases introducedInDigitalEconomy <;> cases highLevel <;> cases highSkill <;>
    cases inShortSupply <;> decide

example : coveredTalent true false true false = true := rfl
example : coveredTalent true false false true = true := rfl
example : coveredTalent true false false false = false := rfl
example : coveredTalent false true true true = false := rfl
```

</details>

### [内蒙古自治区文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5)

索引公布日 2020-09-23，施行日 2020-12-01。

> 第四十六条　违反本条例规定，《中华人民共和国治安管理处罚法》等法律、法规已经作出具体处罚规定的，从其规定。

[第 46 条 · 行政处罚依据的衔接 · 查看 Lean 形式化](内蒙古自治区文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚依据的衔接。违反本条例且其他法律、法规已有具体处罚规定时适用该规定 -/
def existingPenaltyApplies (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem existingPenaltyApplies_iff (violatesOrdinance hasSpecificPenalty : Bool) :
    existingPenaltyApplies violatesOrdinance hasSpecificPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificPenalty <;> decide

example : existingPenaltyApplies true true = true := by decide
example : existingPenaltyApplies true false = false := by decide
example : existingPenaltyApplies false true = false := by decide
```

</details>

> 第五十七条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻、减轻处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
> 违反本条例规定实施不文明行为，当事人自愿参加社会服务的，可以依法从轻、减轻处罚。社会服务的具体实施办法，由自治区人民政府制定。
> 违反本条例规定实施不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度范围内从重处罚。

[第 57 条 · 第一款后句的不予行政处罚 · 查看 Lean 形式化](内蒙古自治区文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款后句的不予行政处罚。违反本条例实施不文明行为且行为轻微、及时纠正、没有危害后果时不予行政处罚 -/
def noAdministrativePenalty (violatesOrdinance minor correctedInTime hasHarm : Bool) : Bool :=
  violatesOrdinance && minor && correctedInTime && !hasHarm

theorem noAdministrativePenalty_requiresCorrectionAndNoHarm
    (violatesOrdinance minor correctedInTime hasHarm : Bool)
    (qualifies : noAdministrativePenalty violatesOrdinance minor correctedInTime hasHarm = true) :
    correctedInTime = true ∧ hasHarm = false := by
  cases violatesOrdinance <;> cases minor <;> cases correctedInTime <;> cases hasHarm <;>
    simp_all [noAdministrativePenalty]

example : noAdministrativePenalty true true true false = true := by decide
example : noAdministrativePenalty true true false false = false := by decide
example : noAdministrativePenalty true true true true = false := by decide
```

</details>

### [内蒙古自治区文物保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6)

索引公布日 2026-09-19，施行日 2026-11-01。

> 第六条　旗县级以上人民政府文物行政部门对本行政区域内的文物保护实施监督管理。
> 旗县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、文化和旅游、退役军人事务、应急管理、市场监督管理、林业草原、宗教事务以及消防救援、气象等部门和机构，在各自职责范围内做好文物保护相关工作。

[第 6 条 · 文物保护监督管理 · 查看 Lean 形式化](内蒙古自治区文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物保护监督管理。建模旗县级以上人民政府文物行政部门在本行政区域内的监督管理 -/
def supervisesProtection (countyOrAbove culturalRelicsDepartment withinTerritory : Bool) : Bool :=
  countyOrAbove && culturalRelicsDepartment && withinTerritory

theorem outsideTerritoryExcludesSupervision (countyOrAbove culturalRelicsDepartment : Bool) :
    supervisesProtection countyOrAbove culturalRelicsDepartment false = false := by
  simp [supervisesProtection]

example : supervisesProtection true true true = true := by decide
example : supervisesProtection true false true = false := by decide
```

</details>

> 第十四条　不可移动文物分为文物保护单位和未核定公布为文物保护单位的不可移动文物（以下称未定级不可移动文物）。
> 文物保护单位分为全国重点文物保护单位、自治区级文物保护单位、盟市级文物保护单位和旗县级文物保护单位。

[第 14 条 · 不可移动文物分级 · 查看 Lean 形式化](内蒙古自治区文物保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动文物分级。以四种保护单位级别和未定级作为档案分类，有限类型值表示已核定公布的级别 -/
inductive ProtectionUnitLevel where
  | nationalKey | autonomousRegion | prefecture | bannerCounty
  deriving DecidableEq

def isProtectionUnit : Option ProtectionUnitLevel → Bool
  | some _ => true
  | none => false

theorem countyUnitIsNotUnrated :
    isProtectionUnit (some .bannerCounty) ≠ isProtectionUnit none := by decide

example : isProtectionUnit (some .autonomousRegion) = true := by decide
example : isProtectionUnit none = false := by decide
```

</details>

### [内蒙古自治区旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6)

索引公布日 2017-09-29，施行日 2017-12-01。

> 第三十八条　导游从事业务活动，应当佩戴导游证，严格执行旅游行程安排，不得擅自变更旅游行程或者中止服务活动。

[第 38 条 · 导游业务活动 · 查看 Lean 形式化](内蒙古自治区旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 导游业务活动。佩戴导游证并遵守行程，禁止擅自更改或中止 -/
def guideDuties (wearsCard followsSchedule unauthorizedChange unauthorizedStop : Bool) : Bool :=
  wearsCard && followsSchedule && !unauthorizedChange && !unauthorizedStop

theorem unauthorizedStopFails (wearsCard followsSchedule unauthorizedChange : Bool) :
    guideDuties wearsCard followsSchedule unauthorizedChange true = false := by
  simp [guideDuties]

example : guideDuties true true false false = true := rfl
example : guideDuties true true true false = false := rfl
```

</details>

> 第四十三条　旅行社安排旅游者参加骑马、乘驼、漂流、沙漠冲浪、高山滑雪等具有危险性的旅游活动，应当选择已办理工商登记和投保相应责任保险的景区，并事先告知旅游者旅游项目的危险性和安全注意事项。

[第 43 条 · 旅行社安排危险性旅游活动 · 查看 Lean 形式化](内蒙古自治区旅游条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅行社安排危险性旅游活动。选用已登记且有相应责任保险的景区，提前告知危险性和注意事项 -/
def travelAgencyDuties (registered insured risksDisclosedInAdvance precautionsDisclosedInAdvance : Bool) :
    Bool :=
  registered && insured && risksDisclosedInAdvance && precautionsDisclosedInAdvance

theorem hazardNoticeRequired (registered insured precautions : Bool) :
    travelAgencyDuties registered insured false precautions = false := by
  simp [travelAgencyDuties]

example : travelAgencyDuties true true true true = true := rfl
example : travelAgencyDuties true true true false = false := rfl
```

</details>

### [内蒙古自治区旗县级人民代表大会常务委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第二十八条　常务委员会会议必须有全体组成人员过半数出席，始得举行。

[第 28 条 · 常务委员会会议出席门槛 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会会议出席门槛。举行会议要求出席人数超过全体组成人员的一半。 -/
def hasMeetingQuorum (total attending : Nat) : Bool :=
  decide (total < 2 * attending)

theorem exactlyHalfInsufficient (attending : Nat) :
    hasMeetingQuorum (2 * attending) attending = false := by simp [hasMeetingQuorum]

example : hasMeetingQuorum 11 6 = true := by decide
example : hasMeetingQuorum 10 5 = false := by decide
```

</details>

> 第二十九条　常务委员会会议议程草案，由主任会议拟定，提交常务委员会全体会议通过。
> 常务委员会举行会议，应当在会议举行十五日前，将开会日期、建议会议议程草案通知常务委员会组成人员和有关机关，对重大问题要组织常务委员会组成人员或者办事机构进行调查研究，做好会议准备工作。

[第 29 条 · 会议议程和会前准备 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程和会前准备。要求主任会议拟定议程草案，由全体会议通过，至少提前十五天向规定对象通知日期及议程草案。重大问题还需组织调查研究。 -/
def meetingPreparationReady (daysBefore : Nat)
    (draftByChairMeeting approvedByPlenary notifiedMembersAndOrgans
      dateIncluded draftIncluded majorIssue researchOrganized : Bool) : Bool :=
  decide (15 ≤ daysBefore) && draftByChairMeeting && approvedByPlenary &&
    notifiedMembersAndOrgans && dateIncluded && draftIncluded &&
    (!majorIssue || researchOrganized)

theorem majorIssueRequiresResearch (days : Nat) (a b c d e : Bool) :
    meetingPreparationReady days a b c d e true false = false := by
  simp [meetingPreparationReady]

example : meetingPreparationReady 15 true true true true true true true = true := by decide
example : meetingPreparationReady 14 true true true true true false false = false := by decide
example : meetingPreparationReady 15 true true true true false false false = false := by decide
```

</details>

> 第三十四条　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
> 调查委员会由主任委员、副主任委员和委员组成，由主任会议在常务委员会组成人员和其他代表中提名，提请全体会议通过。
> 调查委员会应当向本级人民代表大会常务委员会提出调查报告。常务委员会根据调查委员会的报告，可以作出相应的决议。

[第 34 条 · 特定问题调查委员会提议和决定 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定问题调查委员会提议和决定。主任会议或五分之一以上常务委员会组成人员书面联名可以提议组织调查委员会，再由全体会议决定。 -/
def investigationCommitteeMayOrganize (total signers : Nat)
    (chairMeetingProposal writtenJointSignature plenaryDecision : Bool) : Bool :=
  (chairMeetingProposal || (writtenJointSignature && decide (total ≤ 5 * signers))) &&
    plenaryDecision

theorem memberProposalRequiresWrittenJointSignature (total signers : Nat) (decision : Bool) :
    investigationCommitteeMayOrganize total signers false false decision = false := by
  simp [investigationCommitteeMayOrganize]

example : investigationCommitteeMayOrganize 20 4 false true true = true := by decide
example : investigationCommitteeMayOrganize 21 4 false true true = false := by decide
example : investigationCommitteeMayOrganize 20 0 true false false = false := by decide
```

</details>

### [内蒙古自治区旗县级人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第十三条　向常务委员会提出的议案，必须以书面方式，写明提议案的理由，并在常务委员会会议举行七日前，送交常务委员会办公室。

[第 13 条 · 议案提交 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案提交。书面载明理由并在会议七日前送办公室。 -/
def proposalFiled (written statesReasons sentToOffice : Bool) (daysBefore : Nat) : Bool :=
  written && statesReasons && sentToOffice && decide (7 ≤ daysBefore)

theorem proposalFiledAtSeven : proposalFiled true true true 7 = true := by decide

example : proposalFiled true true true 9 = true := by decide
example : proposalFiled true false true 9 = false := by decide
example : proposalFiled true true true 6 = false := by decide
```

</details>

> 第十六条　常务委员会审议任免案时，提请任免案的机关负责人应当到会介绍被任免人员的基本情况，说明任免理由；必要的时候，有关负责人应当到会回答询问。

[第 16 条 · 任免案到会义务 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任免案到会义务。审议时到会介绍基本情况并说明理由，必要时有关负责人到会答询。 -/
def appointmentHearingComplete
    (introducesInPerson statesReasonsInPerson answersNecessary answersInPerson : Bool) : Bool :=
  introducesInPerson && statesReasonsInPerson && (!answersNecessary || answersInPerson)

theorem necessaryAnswersCannotBeOmitted (introduces reasons : Bool) :
    appointmentHearingComplete introduces reasons true false = false := by
  cases introduces <;> cases reasons <;> decide

example : appointmentHearingComplete true true false false = true := by decide
example : appointmentHearingComplete true true true true = true := by decide
example : appointmentHearingComplete true false true true = false := by decide
```

</details>

> 第二十四条　常务委员会审议专项工作报告时，如果常务委员会二分之一以上组成人员不满意，须由作报告机关在下一次或者以后的常务委员会会议上重新报告。

[第 24 条 · 专项工作报告重新报告 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会议事规则.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项工作报告重新报告。至少半数组成人员不满意时，作报告机关须在下一次或以后会议重新报告。 -/
def reportAgainRequired (dissatisfied members : Nat) : Bool :=
  decide (members ≤ 2 * dissatisfied)

theorem exactlyHalfRequiresReportAgain (half : Nat) :
    reportAgainRequired half (2 * half) = true := by
  simp [reportAgainRequired]

example : reportAgainRequired 5 9 = true := by decide
example : reportAgainRequired 4 9 = false := by decide
```

</details>

### [内蒙古自治区旗县级人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第三十四条　人民代表大会常务委员会组成人员，旗长、副旗长，县长、副县长，市长、副市长，区长、副区长，监察委员会主任，人民法院院长，人民检察院检察长的人选，由主席团或者十人以上代表联合提名。
> 旗县级出席设区的市的人民代表大会代表候选人，出席自治区人民代表大会代表候选人，由各政党、各人民团体联合或者单独推荐，十人以上代表联合提名也可以推荐。
> 主席团提名的候选人人数，每一代表与其他代表联合提名的候选人人数，均不得超过应选名额。

[第 34 条 · 列举职务的人选提名 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举职务的人选提名。主席团或者十人以上代表联合提名，主席团提名和每一代表与其他代表联合提名的人数均不得超过应选名额。 -/
inductive Nominator where
  | presidium
  | jointDelegates (count : Nat)

def nominationMeetsLimits (nominator : Nominator) (nominees seats : Nat) : Prop :=
  nominees ≤ seats ∧
    match nominator with
    | .presidium => True
    | .jointDelegates count => 10 ≤ count

theorem nominationLimits (nominator : Nominator) (nominees seats : Nat)
    (h : nominationMeetsLimits nominator nominees seats) :
    nominees ≤ seats ∧ (∀ count, nominator = .jointDelegates count → 10 ≤ count) := by
  refine ⟨h.1, ?_⟩
  intro count heq
  subst nominator
  exact h.2

example : nominationMeetsLimits (.jointDelegates 10) 2 2 := by
  unfold nominationMeetsLimits
  decide

example : ¬ nominationMeetsLimits (.jointDelegates 9) 2 2 := by
  unfold nominationMeetsLimits
  decide

example : ¬ nominationMeetsLimits .presidium 3 2 := by
  unfold nominationMeetsLimits
  decide
```

</details>

> 第三十六条　人民代表大会补选本级人民代表大会常务委员会组成人员，旗长、副旗长，县长、副县长，市长、副市长，区长、副区长，监察委员会主任，人民法院院长，人民检察院检察长，出席设区的市人民代表大会代表，出席自治区人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由本级人民代表大会决定。

[第 36 条 · 列举补选的候选人数 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会议事规则.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举补选的候选人数。候选人数可以多于应选人数，也可以与应选人数相等。 -/
def byElectionCandidateCountAllowed (candidates seats : Nat) : Prop :=
  seats < candidates ∨ candidates = seats

theorem byElectionCandidateMinimum (candidates seats : Nat) :
    byElectionCandidateCountAllowed candidates seats ↔ seats ≤ candidates := by
  constructor
  · intro h
    cases h with
    | inl h => exact Nat.le_of_lt h
    | inr h => exact Nat.le_of_eq h.symm
  · intro h
    rcases Nat.lt_or_eq_of_le h with strict | equal
    · exact Or.inl strict
    · exact Or.inr equal.symm

example : byElectionCandidateCountAllowed 2 2 := Or.inr rfl
example : byElectionCandidateCountAllowed 3 2 := Or.inl (by decide)
example : ¬ byElectionCandidateCountAllowed 1 2 := by
  unfold byElectionCandidateCountAllowed
  decide
```

</details>

### [内蒙古自治区无线电管理条例](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5)

索引公布日 2022-07-28，施行日 2022-09-01。

> 第十五条　自治区外设置无线电台(站)的单位或者个人携带无线电发射设备在自治区内使用的，应当持无线电台(站)所在地无线电管理机构核发的电台执照，向自治区无线电管理机构备案。国家无线电管理机构批准使用有跨省联网功能的除外。

[第 15 条 · 外地电台发射设备在自治区内使用的备案 · 查看 Lean 形式化](内蒙古自治区无线电管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外地电台发射设备在自治区内使用的备案。自治区外设置电台的单位或者个人携带发射设备在自治区内使用，应持所在地无线电管理机构核发的电台执照办理备案。经国家无线电管理机构批准使用且有跨省联网功能的，适用例外。 -/
def mustFileWithStationLicense (carriedForUse : Bool) (nationalApproval : Bool)
    (crossProvinceNetworking : Bool) : Bool :=
  carriedForUse && !(nationalApproval && crossProvinceNetworking)

theorem filingExceptionRequiresApprovalAndNetworking
    (nationalApproval crossProvinceNetworking : Bool) :
    mustFileWithStationLicense true nationalApproval crossProvinceNetworking = false ↔
      nationalApproval = true ∧ crossProvinceNetworking = true := by
  cases nationalApproval <;> cases crossProvinceNetworking <;> decide

example : mustFileWithStationLicense true true false = true := rfl
example : mustFileWithStationLicense true false true = true := rfl
example : mustFileWithStationLicense true true true = false := rfl
example : mustFileWithStationLicense false false false = false := rfl
```

</details>

### [内蒙古自治区无障碍环境建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f)

索引公布日 2025-03-25，施行日 2025-05-01。

> 第三十八条　旗县级人民政府城市管理部门设置及优化路缘石以上公共停车场，机动车、非机动车公共停车泊位，应当避让盲道、无障碍通道等无障碍设施。
> 公安机关交通管理部门设置及优化路缘石以下临时停车泊位，应当避让无障碍通道等无障碍设施。

[第 38 条 · 路缘石上下停车设施避让 · 查看 Lean 形式化](内蒙古自治区无障碍环境建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 路缘石上下停车设施避让。区分城管设置、优化路缘石以上公共停车设施与交管设置、优化路缘石以下临时泊位，两类均须避让无障碍设施。 -/
inductive ParkingKind where
  | publicLot | motorPublicBay | nonmotorPublicBay | temporaryBay | other
  deriving DecidableEq

def parkingAvoidanceDuty (cityManagement trafficManagement aboveCurb belowCurb : Bool)
    (kind : ParkingKind) : Bool :=
  (cityManagement && aboveCurb &&
    (decide (kind = .publicLot) || decide (kind = .motorPublicBay) ||
      decide (kind = .nonmotorPublicBay))) ||
  (trafficManagement && belowCurb && decide (kind = .temporaryBay))

theorem trafficBelowRequiresTemporary (kind : ParkingKind) :
    parkingAvoidanceDuty false true false true kind = decide (kind = .temporaryBay) := by
  rfl

example : parkingAvoidanceDuty true false true false .nonmotorPublicBay = true := by decide
example : parkingAvoidanceDuty false true false true .publicLot = false := by decide
```

</details>

> 第四十条　人民检察院对违反无障碍环境建设相关法律、法规规定，损害社会公共利益的行为，可以依法提出检察建议或者提起公益诉讼。

[第 40 条 · 检察建议与公益诉讼的条文条件 · 查看 Lean 形式化](内蒙古自治区无障碍环境建设条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察建议与公益诉讼的条文条件。结合违反无障碍环境建设相关法律法规和损害社会公共利益两项条件，判定是否进入本条规定的依法处理范围。 -/
def procuratorialRouteAvailable (violatesAccessibilityLaw harmsPublicInterest : Bool) : Bool :=
  violatesAccessibilityLaw && harmsPublicInterest

theorem violationWithoutPublicHarmInsufficient :
    procuratorialRouteAvailable true false = false := by rfl

example : procuratorialRouteAvailable true true = true := by decide
example : procuratorialRouteAvailable false true = false := by decide
```

</details>

### [内蒙古自治区未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第五十二条　自治区人民政府指导、管理专门教育和专门矫治教育工作，将专门学校建设纳入教育发展规划，统筹盟市开展专门学校建设，做到布局合理、资源集中、有效辐射。
> 旗县级以上人民政府应当根据需要合理设置专门学校，采取措施保障有严重不良行为的未成年人、未达到刑事责任年龄不予刑事处罚的涉罪未成年人接受义务教育。对正在接受专门教育、专门矫治教育的未成年人提供职业技术培训服务。

[第 52 条 · 专门学校建设规划及统筹 · 查看 Lean 形式化](内蒙古自治区未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门学校建设规划及统筹。自治区人民政府将专门学校建设纳入教育发展规划并统筹盟市建设。 -/
def SpecialSchoolPlanning (inDevelopmentPlan coordinatesConstruction : Bool) : Bool :=
  inDevelopmentPlan && coordinatesConstruction

theorem planningRequiresCoordination (planned coordinated : Bool)
    (h : SpecialSchoolPlanning planned coordinated = true) : coordinated = true := by
  cases planned <;> cases coordinated <;> simp_all [SpecialSchoolPlanning]

example : SpecialSchoolPlanning true true = true := by decide
example : SpecialSchoolPlanning true false = false := by decide
```

</details>

> 第五十六条　旗县级以上人民政府应当依托12345政务服务便民热线建立未成年人保护热线，及时受理、转介涉及未成年人权益保护的诉求，收集意见建议，提供咨询帮助；发挥12355青少年服务热线、12338妇女维权公益服务热线作用，为未成年人提供心理健康、法律维权、家庭教育指导、安全保护等咨询服务。

[第 56 条 · 未成年人保护热线的诉求处理 · 查看 Lean 形式化](内蒙古自治区未成年人保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人保护热线的诉求处理。就涉及未成年人权益保护的诉求，抽取及时受理和及时转介两项职责。 -/
def HotlineHandling (timelyReceipt timelyReferral : Bool) : Bool :=
  timelyReceipt && timelyReferral

theorem handlingRequiresTimelyReferral (receipt referral : Bool)
    (h : HotlineHandling receipt referral = true) : referral = true := by
  cases receipt <;> cases referral <;> simp_all [HotlineHandling]

example : HotlineHandling true true = true := by decide
example : HotlineHandling true false = false := by decide
```

</details>

### [内蒙古自治区机关运行保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第二十四条　旗县级以上负责机关事务管理的机构在同级节能管理部门的指导下，制定并组织实施公共机构节能规划、制度，负责本级机关节能的监督管理，推进、指导、协调和监督下级机关节能工作。

[第 24 条 · 公共机构节能管理职责 · 查看 Lean 形式化](内蒙古自治区机关运行保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共机构节能管理职责。旗县级以上机关事务管理机构在同级节能管理部门指导下，制定并组织实施公共机构节能规划和制度，并履行本级和下级机关节能管理职责。 -/
def fulfillsArticle24 (countyLevelOrAbove managesAgencyAffairs sameLevelGuidance : Bool)
    (formulatesPlanAndRules implementsPlanAndRules supervisesOwnLevel
      advancesGuidesCoordinatesAndSupervisesLowerLevels : Bool) : Bool :=
  !(countyLevelOrAbove && managesAgencyAffairs) ||
    (sameLevelGuidance && formulatesPlanAndRules && implementsPlanAndRules &&
      supervisesOwnLevel && advancesGuidesCoordinatesAndSupervisesLowerLevels)

theorem article24_formulation_without_implementation_insufficient
    (guidance ownLevel lowerLevels : Bool) :
    fulfillsArticle24 true true guidance true false ownLevel lowerLevels = false := by
  cases guidance <;> rfl

example : fulfillsArticle24 true true true true true true true = true := by decide
example : fulfillsArticle24 true true true true true true false = false := by decide
```

</details>

> 第四十条　机关运行保障工作有关事项依法向社会公开，自觉接受公众监督。

[第 40 条 · 机关运行保障工作公开与监督 · 查看 Lean 形式化](内蒙古自治区机关运行保障条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关运行保障工作公开与监督。机关运行保障工作有关事项应依法向社会公开，并自觉接受公众监督。 -/
def fulfillsArticle40 (concernsAgencyOperationsSupport disclosedAsRequiredByLaw
    acceptsPublicOversight : Bool) : Bool :=
  !concernsAgencyOperationsSupport || (disclosedAsRequiredByLaw && acceptsPublicOversight)

theorem article40_disclosure_without_public_oversight_insufficient :
    fulfillsArticle40 true true false = false := by decide

example : fulfillsArticle40 true true true = true := by decide
example : fulfillsArticle40 true false true = false := by decide
```

</details>

### [内蒙古自治区林木种子条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258)

索引公布日 2021-11-16，施行日 2021-11-16。

> 第五条　旗县级以上人民政府要按照国家和自治区规定设立林木种子专项资金，用于林木种质资源保护，林木良种选育、审定、使用和推广，林木新品种引进与试验示范、种子检验、种子信息网络建设等。

[第 5 条 · 专项资金设立的行政职责 · 查看 Lean 形式化](内蒙古自治区林木种子条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金设立的行政职责。以旗县级为门槛，资金设立同时适用国家和自治区规定 -/
def mustEstablishSeedFund (isGovernment : Bool) (administrativeLevel : Nat) : Prop :=
  isGovernment = true ∧ administrativeLevel ≥ 1

def seedFundEstablishedAsRequired (isGovernment : Bool) (administrativeLevel : Nat)
    (followsNationalRules followsRegionalRules : Bool) : Prop :=
  mustEstablishSeedFund isGovernment administrativeLevel ∧
    followsNationalRules = true ∧ followsRegionalRules = true

theorem fundEstablishmentRequiresBothRules
    (isGovernment : Bool) (administrativeLevel : Nat)
    (followsNationalRules followsRegionalRules : Bool)
    (h : seedFundEstablishedAsRequired isGovernment administrativeLevel
      followsNationalRules followsRegionalRules) :
    followsNationalRules = true ∧ followsRegionalRules = true :=
  h.2

example : seedFundEstablishedAsRequired true 1 true true := by
  unfold seedFundEstablishedAsRequired mustEstablishSeedFund
  decide

example : ¬ seedFundEstablishedAsRequired true 1 true false := by
  unfold seedFundEstablishedAsRequired mustEstablishSeedFund
  decide

example : ¬ mustEstablishSeedFund true 0 := by
  unfold mustEstablishSeedFund
  decide
```

</details>

### [内蒙古自治区查处生产和销售假冒伪劣商品行为的规定](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第十三条　市场监督管理部门依法查处生产、销售假冒伪劣商品行为时，应当有两名以上行政执法人员在场，并出示行政执法证件（含电子行政执法证），对不出示行政执法证件的，被检查者有权拒绝接受调查或者检查。

[第 13 条 · 市场监督管理部门依法查处生产、销售假冒伪劣商品时的执法程序和拒绝权 · 查看 Lean 形式化](内蒙古自治区查处生产和销售假冒伪劣商品行为的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监督管理部门依法查处生产、销售假冒伪劣商品时的执法程序和拒绝权。在场执法人员至少两名，并出示纸质或电子行政执法证件。不出示证件时，被检查者可以拒绝调查或检查。 -/
def enforcementProcedureMet (officers : Nat) (paperCredential electronicCredential : Bool) : Bool :=
  decide (2 ≤ officers) && (paperCredential || electronicCredential)

def mayRefuseInspection (paperCredential electronicCredential : Bool) : Bool :=
  !(paperCredential || electronicCredential)

theorem missingCredentialAllowsRefusal (officers : Nat) :
    enforcementProcedureMet officers false false = false ∧
      mayRefuseInspection false false = true := by
  simp [enforcementProcedureMet, mayRefuseInspection]

example : enforcementProcedureMet 2 false true = true := by decide
example : enforcementProcedureMet 1 true false = false := by decide
example : mayRefuseInspection false true = false := by decide
example : mayRefuseInspection false false = true := by decide
```

</details>

> 第十四条　旗县级以上市场监督管理部门查处生产、销售假冒伪劣商品行为的罚没收入，应当全部上缴财政。

[第 14 条 · 旗县级以上市场监督管理部门查处相关行为所得罚没收入 · 查看 Lean 形式化](内蒙古自治区查处生产和销售假冒伪劣商品行为的规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上市场监督管理部门查处相关行为所得罚没收入。罚没收入须全部上缴财政。金额采用同一最小货币单位记录。 -/
def remittanceMeetsRule (atOrAboveBannerCounty : Bool) (proceeds remitted : Nat) : Bool :=
  atOrAboveBannerCounty && decide (remitted = proceeds)

theorem partialRemittanceFails {proceeds remitted : Nat} (shortfall : remitted < proceeds) :
    remittanceMeetsRule true proceeds remitted = false := by
  simp [remittanceMeetsRule, Nat.ne_of_lt shortfall]

example : remittanceMeetsRule true 100 100 = true := by decide
example : remittanceMeetsRule true 100 99 = false := by decide
example : remittanceMeetsRule false 100 100 = false := by decide
```

</details>

### [内蒙古自治区标准化条例](https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28)

索引公布日 2022-03-29，施行日 2022-05-01。

> 第十一条　自治区人民政府标准化行政主管部门和经其批准的盟行政公署、设区的市人民政府标准化行政主管部门，可以在农牧业、工业、服务业以及社会事业等领域制定地方标准。
> 地方标准的技术要求不得低于强制性国家标准的相关技术要求。

[第 11 条 · 地方标准制定机关及技术底线 · 查看 Lean 形式化](内蒙古自治区标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方标准制定机关及技术底线。自治区标准化行政主管部门以及经其批准的盟、设区的市标准化行政主管部门可以制定地方标准，技术要求不得低于强制性国家标准的相关技术要求。 -/
inductive Article11Authority where
  | autonomousRegion
  | league
  | cityWithDistricts
  | other

def article11MayFormLocalStandard (authority : Article11Authority)
    (approvedByRegion meetsNationalFloor : Bool) : Bool :=
  (match authority with
    | .autonomousRegion => true
    | .league | .cityWithDistricts => approvedByRegion
    | .other => false) && meetsNationalFloor

theorem article11_requires_national_floor (authority : Article11Authority)
    (approvedByRegion meetsNationalFloor : Bool)
    (eligible : article11MayFormLocalStandard authority approvedByRegion meetsNationalFloor = true) :
    meetsNationalFloor = true := by
  cases meetsNationalFloor
  · simp [article11MayFormLocalStandard] at eligible
  · rfl

example : article11MayFormLocalStandard .cityWithDistricts true true = true := rfl
example : article11MayFormLocalStandard .league false true = false := rfl
example : article11MayFormLocalStandard .autonomousRegion false false = false := rfl
```

</details>

> 第三十四条　旗县级以上人民政府标准化行政主管部门和有关行政主管部门，可以通过委托具有资质的第三方机构或者聘请专家的方式开展团体标准、企业标准监督抽查和评价工作，发现有关社会团体、企业未按照规定开展标准制定、自我声明公开等工作的，应当督促其整改。

[第 34 条 · 监督抽查及发现问题后的督促整改 · 查看 Lean 形式化](内蒙古自治区标准化条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督抽查及发现问题后的督促整改。旗县级以上标准化及有关行政主管部门可通过委托具有资质的第三方机构或者聘请专家，对团体标准、企业标准开展监督抽查和评价。发现未按规定开展标准制定、自我声明公开等工作的，应当督促整改。 -/
inductive Article34ReviewMethod where
  | thirdParty (qualified : Bool)
  | hiredExpert

def article34MayReview (competentAuthority groupOrEnterpriseStandard : Bool)
    (method : Article34ReviewMethod) : Bool :=
  competentAuthority && groupOrEnterpriseStandard &&
    (match method with
     | .thirdParty qualified => qualified
     | .hiredExpert => true)

def article34MustUrgeRectification (competentAuthority groupOrEnterpriseStandard : Bool)
    (formulationViolation disclosureViolation otherCoveredViolation : Bool) : Bool :=
  competentAuthority && groupOrEnterpriseStandard &&
    (formulationViolation || disclosureViolation || otherCoveredViolation)

theorem article34_disclosure_noncompliance_requires_rectification
    (formulationViolation otherCoveredViolation : Bool) :
    article34MustUrgeRectification true true formulationViolation true
      otherCoveredViolation = true := by
  simp [article34MustUrgeRectification]

example : article34MayReview true true (.thirdParty false) = false := rfl
example : article34MayReview true true .hiredExpert = true := rfl
example : article34MustUrgeRectification true true false true false = true := rfl
example : article34MustUrgeRectification true true false false false = false := rfl
```

</details>

### [内蒙古自治区档案条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第二十五条　档案馆除按照国家和自治区有关规定接收移交的档案外，还可以通过征集、接受捐献、购买、代存等方式收集档案。
> 档案馆不得收集来源不明或者不合法的档案。

[第 25 条 · 档案馆收集档案的来源 · 查看 Lean 形式化](内蒙古自治区档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案馆收集档案的来源。档案来源须明确且合法，收集方式不改变来源要求。 -/
def archiveSourceCondition (sourceKnown sourceLawful : Bool) : Bool :=
  sourceKnown && sourceLawful

theorem unlawfulSourceFailsCollectionCondition :
    archiveSourceCondition true false = false := by decide

example : archiveSourceCondition true true = true := by decide
example : archiveSourceCondition false true = false := by decide
```

</details>

> 第三十五条　机关、团体、企业事业单位和其他组织以及公民利用档案馆保管的未开放的档案,应当经保管该档案的档案馆同意,必要时档案馆应当征得档案形成单位或者移交单位的同意；利用机关、团体、企业事业单位和其他组织保管的尚未移交的档案,应当经档案形成单位或者保管单位同意。

[第 35 条 · 利用档案馆保管的未开放档案 · 查看 Lean 形式化](内蒙古自治区档案条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用档案馆保管的未开放档案。须取得保管档案馆同意，必要时还须征得形成单位或者移交单位同意。 -/
def unopenedArchiveConsent
    (archiveConsents additionalConsentNeeded creatorConsents transferorConsents : Bool) :
    Bool :=
  archiveConsents && (!additionalConsentNeeded || creatorConsents || transferorConsents)

theorem requiredAdditionalConsentCannotBeOmitted (archiveConsents : Bool) :
    unopenedArchiveConsent archiveConsents true false false = false := by
  cases archiveConsents <;> decide

example : unopenedArchiveConsent true true false true = true := by decide
example : unopenedArchiveConsent true false false false = true := by decide
example : unopenedArchiveConsent false true true true = false := by decide
```

</details>

### [内蒙古自治区森林草原防火条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7)

索引公布日 2016-09-29。

> 第十一条　森林草原防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林草原防火联防机制，确定联防区域，建立联防组织和联防制度，实现信息共享。

[第 11 条 · 跨行政区域森林草原防火行政联防 · 查看 Lean 形式化](内蒙古自治区森林草原防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域森林草原防火行政联防。涉及两个以上行政区域时，有关地方人民政府应建立联防机制 -/
def jointPreventionComplete (areas : Nat)
    (mechanism region organization rules informationSharing : Bool) : Bool :=
  if 2 ≤ areas then
    mechanism && region && organization && rules && informationSharing
  else true

theorem twoAreasRequireSharing (mechanism region organization rules : Bool) :
    jointPreventionComplete 2 mechanism region organization rules false = false := by
  simp [jointPreventionComplete]

example : jointPreventionComplete 2 true true true true true = true := by decide
example : jointPreventionComplete 2 true true true false true = false := by decide
example : jointPreventionComplete 1 false false false false false = true := by decide
```

</details>

> 第三十条　防火期内，各级人民政府森林草原防火指挥机构应当实行二十四小时值班制度，保证信息畅通。

[第 30 条 · 防火期各级人民政府森林草原防火指挥机构值班 · 查看 Lean 形式化](内蒙古自治区森林草原防火条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火期各级人民政府森林草原防火指挥机构值班。防火期内实行二十四小时值班并保证信息畅通 -/
def dutyCoverageComplete (inSeason fullDayCoverage informationFlow : Bool) : Bool :=
  !inSeason || (fullDayCoverage && informationFlow)

theorem coverageAloneInsufficient :
    dutyCoverageComplete true true false = false := rfl

example : dutyCoverageComplete true true true = true := rfl
example : dutyCoverageComplete true false true = false := rfl
```

</details>

### [内蒙古自治区民用建筑节能和绿色建筑发展条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c)

索引公布日 2019-05-31，施行日 2019-09-01。

> 第十九条　新建国家机关办公建筑和大型公共建筑，建设单位应当同步安装与自治区人民政府、盟行政公署、设区的市人民政府建筑能耗监测系统联网的用能分项计量装置，对用能数据进行采集、监测。
> 前款规定建筑的所有权人或者使用权人应当确保建筑用能分项计量装置完好，并按照要求传送相关能耗数据。
> 鼓励其他建筑所有权人或者使用权人自行建立建筑能耗监测系统。

[第 19 条 · 新建国家机关办公建筑和大型公共建筑的建设单位 · 查看 Lean 形式化](内蒙古自治区民用建筑节能和绿色建筑发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建国家机关办公建筑和大型公共建筑的建设单位。将同步安装、联网和采集监测作为该类新建建筑须满足的条件。 -/
def coveredMeteringCompliant (newBuilding governmentOffice largePublic
    simultaneousInstall connected collectsData monitorsData : Bool) : Bool :=
  !(newBuilding && (governmentOffice || largePublic)) ||
    (simultaneousInstall && connected && collectsData && monitorsData)

theorem coveredNewBuildingRequiresConnection (newBuilding governmentOffice largePublic
    simultaneousInstall connected collectsData monitorsData : Bool)
    (h : (newBuilding && (governmentOffice || largePublic)) = true)
    (hc : coveredMeteringCompliant newBuilding governmentOffice largePublic
      simultaneousInstall connected collectsData monitorsData = true) :
    connected = true := by
  unfold coveredMeteringCompliant at hc
  rw [h] at hc
  simp at hc
  exact hc.1.1.2

example : coveredMeteringCompliant true true false true true true true = true := by decide
example : coveredMeteringCompliant true false true true false true true = false := by decide
example : coveredMeteringCompliant false true false false false false false = true := by decide
```

</details>

> 第四十七条　旗县级以上人民政府住房和城乡建设行政主管部门或者受其委托的建设工程质量监督机构应当加强现场绿色建筑材料、设备以及重要部位的监督检查，对建筑物的围护结构和空调暖通系统等用能设备应当在主体结构验收、竣工验收两个阶段进行监督检查，并在建设工程质量监督报告中提出专项监督意见。

[第 47 条 · 绿色建筑围护结构和空调暖通系统等的监督检查 · 查看 Lean 形式化](内蒙古自治区民用建筑节能和绿色建筑发展条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色建筑围护结构和空调暖通系统等的监督检查。将主体结构验收和竣工验收两个阶段的检查与质量监督报告的专项意见共同纳入。 -/
def greenSupervisionComplete (structuralInspection completionInspection
    specialOpinionInReport : Bool) : Bool :=
  structuralInspection && completionInspection && specialOpinionInReport

theorem greenSupervisionRequiresCompletionInspection (structuralInspection completionInspection
    specialOpinionInReport : Bool)
    (h : greenSupervisionComplete structuralInspection completionInspection specialOpinionInReport = true) :
    completionInspection = true := by
  unfold greenSupervisionComplete at h
  simp at h
  exact h.1.2

example : greenSupervisionComplete true true true = true := by decide
example : greenSupervisionComplete true false true = false := by decide
example : greenSupervisionComplete true true false = false := by decide
```

</details>

### [内蒙古自治区民营经济发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第十七条　旗县级以上人民政府支持民营经济组织在战略性新兴产业、未来产业等领域投资和创业，重点支持初创期、高成长性、支柱性的新技术、新产业、新业态、新模式民营经济组织的发展，并为其提供产业政策、创业服务、管理咨询、风险防范等方面的公共服务。

[第 17 条 · 列举领域的投资与创业支持 · 查看 Lean 形式化](内蒙古自治区民营经济发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举领域的投资与创业支持。仅模型化旗县级以上人民政府支持民营经济组织在战略性新兴产业、未来产业进行投资或创业的情形。 -/
def receivesListedIndustrySupport (countyOrAbove privateOrganization strategicIndustry futureIndustry investment startup : Bool) : Bool :=
  countyOrAbove && privateOrganization && (strategicIndustry || futureIndustry) &&
    (investment || startup)

theorem futureIndustryStartupQualifiesForSupport (strategicIndustry investment : Bool) :
    receivesListedIndustrySupport true true strategicIndustry true investment true = true := by
  simp [receivesListedIndustrySupport]

example : receivesListedIndustrySupport true true true false true false = true := by decide
example : receivesListedIndustrySupport true true true true false false = false := by decide
```

</details>

> 第五十条　国家机关及其工作人员依法开展调查或者要求协助调查，应当避免或者尽量减少对正常生产经营活动产生影响。实施限制人身自由的强制措施，应当严格依照法定权限、条件和程序进行。

[第 50 条 · 调查和要求协助调查对正常生产经营活动的影响 · 查看 Lean 形式化](内蒙古自治区民营经济发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查和要求协助调查对正常生产经营活动的影响。适用首句的影响控制义务时，避免影响与尽量减少影响均为条文列举的履行方式。 -/
def satisfiesInvestigationImpactRule (stateActor lawful investigation requestsAssistance avoidsImpact minimizesImpact : Bool) : Bool :=
  !(stateActor && lawful && (investigation || requestsAssistance)) ||
    avoidsImpact || minimizesImpact

theorem minimizationSatisfiesImpactRule (requestsAssistance : Bool) :
    satisfiesInvestigationImpactRule true true true requestsAssistance false true = true := by
  decide +revert

example : satisfiesInvestigationImpactRule true true false true true false = true := by decide
example : satisfiesInvestigationImpactRule true true false true false false = false := by decide
```

</details>

### [内蒙古自治区气象条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第二十六条　外国的组织或者个人经批准在自治区行政区域内单独或者与国内有关单位、个人合作进行气象探测，获得的气象资料必须报自治区气象主管机构，提供者享有使用权。

[第 26 条 · 境外主体气象资料报送 · 查看 Lean 形式化](内蒙古自治区气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 境外主体气象资料报送。外国组织或个人获批在自治区内开展气象探测，所获资料须报自治区气象主管机构。 -/
def foreignSurveyReportingDue (foreignActor approved insideRegion obtainedData : Bool) : Bool :=
  foreignActor && approved && insideRegion && obtainedData

theorem foreignSurveyWithoutDataDoesNotTriggerReporting (foreignActor approved insideRegion : Bool) :
    foreignSurveyReportingDue foreignActor approved insideRegion false = false := by
  simp [foreignSurveyReportingDue]

example : foreignSurveyReportingDue true true true true = true := by decide
example : foreignSurveyReportingDue true true false true = false := by decide
```

</details>

> 第三十条　经自治区技术监督部门授权的气象计量检定单位承担指定区域内气象计量器具的定期检定工作。
> 禁止使用未经检定、检定不合格或者超过检定有效期的气象计量器具。

[第 30 条 · 气象计量器具使用 · 查看 Lean 形式化](内蒙古自治区气象条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象计量器具使用。未经检定、检定不合格或超出有效期的气象计量器具禁止使用。 -/
def meteorologicalInstrumentUseProhibited (verified passed withinValidity : Bool) : Bool :=
  !verified || !passed || !withinValidity

theorem expiredMeteorologicalInstrumentProhibited (verified passed : Bool) :
    meteorologicalInstrumentUseProhibited verified passed false = true := by
  simp [meteorologicalInstrumentUseProhibited]

example : meteorologicalInstrumentUseProhibited true true true = false := by decide
example : meteorologicalInstrumentUseProhibited true false true = true := by decide
```

</details>

### [内蒙古自治区气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第十八条　各级气象主管机构及其所属气象台站和与气象灾害监测、预报有关的部门应当提高气象灾害预报、警报的准确性、及时性和服务水平。
> 在少数民族聚居地区，向社会发布气象灾害预报、警报，应当使用国家通用语言文字，根据需要，可以同时使用当地通用的少数民族语言文字。

[第 18 条 · 少数民族聚居地区面向社会发布气象灾害预报和警报的语言文字 · 查看 Lean 形式化](内蒙古自治区气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 少数民族聚居地区面向社会发布气象灾害预报和警报的语言文字。发布应使用国家通用语言文字，同时使用当地通用的少数民族语言文字时需有相应需要。 -/
def meetsPublicationLanguageClause
    (inMinorityConcentratedArea publiclyIssued usesNational usesLocal needed : Bool) : Bool :=
  !(inMinorityConcentratedArea && publiclyIssued) || (usesNational && (!usesLocal || needed))

theorem localLanguageDoesNotReplaceNationalLanguage (needed : Bool) :
    meetsPublicationLanguageClause true true false true needed = false := by
  cases needed <;> decide

example : meetsPublicationLanguageClause true true true true true = true := by decide
example : meetsPublicationLanguageClause true true true true false = false := by decide
example : meetsPublicationLanguageClause true true true false false = true := by decide
```

</details>

> 第十九条　广播、电视、报纸、网络等媒体和电信运营企业，应当及时、准确、无偿地向公众播发或者刊登当地气象主管机构所属气象台站提供的适时灾害性天气预报和气象灾害预警信号。

[第 19 条 · 媒体和电信运营企业公开传播当地气象台站提供的指定预报和信号 · 查看 Lean 形式化](内蒙古自治区气象灾害防御条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体和电信运营企业公开传播当地气象台站提供的指定预报和信号。由当地气象主管机构所属气象台站提供适时灾害性天气预报或气象灾害预警信号时，适用主体应当向公众及时、准确、无偿播发或者刊登。 -/
inductive ForecastMaterial where
  | timelyDisastrousWeatherForecast
  | meteorologicalDisasterWarningSignal
  | other

def meetsPublicationDuty (mediaOrTelecom localAffiliatedStation : Bool)
    (material : ForecastMaterial) (publiclyBroadcastOrPublished timely accurate freeOfCharge : Bool)
    : Bool :=
  let covered := match material with
    | .timelyDisastrousWeatherForecast | .meteorologicalDisasterWarningSignal => true
    | .other => false
  !(mediaOrTelecom && localAffiliatedStation && covered) ||
    (publiclyBroadcastOrPublished && timely && accurate && freeOfCharge)

theorem chargingViolatesApplicablePublicationDuty :
    meetsPublicationDuty true true .meteorologicalDisasterWarningSignal true true true false =
      false := by decide

example : meetsPublicationDuty true true .timelyDisastrousWeatherForecast true true true true =
    true := by decide
example : meetsPublicationDuty true true .timelyDisastrousWeatherForecast true false true true =
    false := by decide
```

</details>

### [内蒙古自治区水土保持条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5)

索引公布日 2024-07-25，施行日 2024-09-01。

> 第二十一条　水土保持方案实行分级审批。
> 旗县级以上人民政府及其有关部门审批、核准、备案的生产建设项目，其水土保持方案由同级人民政府水行政主管部门或者政府确定的具有审批职能的部门审批。
> 跨行政区域的生产建设项目，其水土保持方案由共同的上一级人民政府水行政主管部门或者政府确定的具有审批职能的部门审批。

[第 21 条 · 水土保持方案分级审批 · 查看 Lean 形式化](内蒙古自治区水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持方案分级审批。旗县级以上政府及有关部门审批、核准或备案的项目，方案原则上由同级审批；跨行政区域的项目适用共同上一级审批。 -/
inductive Decision
  | approved | authorized | filed | none
  deriving DecidableEq

inductive ApprovalLevel
  | sameLevel | commonSuperior | unspecified
  deriving DecidableEq

def approvalLevel (crossArea countyOrAbove : Bool) (decision : Decision) : ApprovalLevel :=
  if crossArea then .commonSuperior
  else if countyOrAbove && decide (decision ≠ .none) then .sameLevel
  else .unspecified

theorem crossAreaUsesCommonSuperior (countyOrAbove : Bool) (decision : Decision) :
    approvalLevel true countyOrAbove decision = .commonSuperior := rfl

example : approvalLevel false true .filed = .sameLevel := by decide
example : approvalLevel false false .authorized ≠ .sameLevel := by decide
example : approvalLevel true true .approved = .commonSuperior := by decide
```

</details>

> 第三十五条　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托具有相应技术条件的机构对生产建设活动造成的水土流失进行监测，并将监测情况按季度上报当地水行政主管部门。
> 实施水土保持区域评估的开发区，已由开发区管理机构统一开展水土保持监测的，区域内项目可不再单独开展监测。

[第 35 条 · 生产建设项目单独监测的触发条件和例外 · 查看 Lean 形式化](内蒙古自治区水土保持条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产建设项目单独监测的触发条件和例外。可能造成严重水土流失的大中型项目触发监测要求；已实施水土保持区域评估且由开发区管理机构统一监测的区域内项目可免于单独监测。 -/
def requiresSeparateMonitoring
    (mediumOrLarge seriousLoss inAssessedZone zoneAuthorityMonitors : Bool) : Bool :=
  mediumOrLarge && seriousLoss && !(inAssessedZone && zoneAuthorityMonitors)

theorem regionalMonitoringExemptsSeparateMonitoring :
    requiresSeparateMonitoring true true true true = false := rfl

example : requiresSeparateMonitoring true true true false = true := rfl
example : requiresSeparateMonitoring true true false true = true := rfl
example : requiresSeparateMonitoring false true false false = false := rfl
```

</details>

### [内蒙古自治区水工程管理保护办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58)

索引公布日 2012-03-31。

> 第九条　水工程管理范围内的土地权属确定后，由旗县级以上人民政府发给水工程管理单位土地使用证书，水工程管理单位应当制图划界，树立标志。
> 各级水行政主管部门应当将本行政区域内的水工程的分布及其管理范围、保护范围和有关情况通报同级土地、环保、公安、农业、畜牧、林业、交通、地矿、电力、城建及其他有关部门，并在水工程所在地公告。

[第 9 条 · 首款所列管理范围内土地权属确定后的手续 · 查看 Lean 形式化](内蒙古自治区水工程管理保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款所列管理范围内土地权属确定后的手续。土地权属确定后，旗县级以上人民政府向管理单位发证，管理单位应制图划界并树立标志。 -/
def landFormalitiesComplete
    (certificateFromQualifiedGovernment mapAndBoundary markers : Bool) : Bool :=
  certificateFromQualifiedGovernment && mapAndBoundary && markers

theorem certificateDoesNotCompleteManagementWork (mapAndBoundary markers : Bool) :
    landFormalitiesComplete true mapAndBoundary markers = true ↔
      mapAndBoundary = true ∧ markers = true := by
  cases mapAndBoundary <;> cases markers <;> decide

example : landFormalitiesComplete true true true = true := by decide
example : landFormalitiesComplete true false true = false := by decide
example : landFormalitiesComplete true true false = false := by decide
```

</details>

> 第十三条　在水工程保护范围内爆破、采石、采砂、挖筑鱼塘、打井、考古挖掘、采矿、排污、兴建地下工程，须经旗县级以上水行政主管部门批准，并应当采取相应的净化和安全保护措施方可以进行。

[第 13 条 · 水工程保护范围内的考古挖掘 · 查看 Lean 形式化](内蒙古自治区水工程管理保护办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水工程保护范围内的考古挖掘。考古挖掘须经旗县级以上水行政主管部门批准，并采取相应的净化和安全保护措施。 -/
def protectedAreaArchaeologyAllowed
    (authorityApproval purificationMeasures protectiveMeasures : Bool) : Bool :=
  authorityApproval && purificationMeasures && protectiveMeasures

theorem archaeologicalExcavationRequiresAllConditions
    (authorityApproval purificationMeasures protectiveMeasures : Bool) :
    protectedAreaArchaeologyAllowed authorityApproval purificationMeasures protectiveMeasures = true ↔
      authorityApproval = true ∧ purificationMeasures = true ∧ protectiveMeasures = true := by
  cases authorityApproval <;> cases purificationMeasures <;> cases protectiveMeasures <;> decide

example : protectedAreaArchaeologyAllowed true true true = true := by decide
example : protectedAreaArchaeologyAllowed true true false = false := by decide
example : protectedAreaArchaeologyAllowed false true true = false := by decide
```

</details>

### [内蒙古自治区水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第二十五条　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏等措施，并建设地下水水质监测井进行监测，防止地下水污染。
> 加油站、采油厂等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
> 禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒有害污染物的废水、含病原体的污水和其他废弃物。

[第 25 条 · 地下油罐防渗漏和监测 · 查看 Lean 形式化](内蒙古自治区水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下油罐防渗漏和监测。加油站、采油厂等地下油罐可使用双层罐或者其他有效措施，两种路径均须进行防渗漏监测。 -/
def tankMeasuresMet (doubleWall otherEffectiveMeasure monitoring : Bool) : Bool :=
  (doubleWall || otherEffectiveMeasure) && monitoring

theorem monitoringRequiredForEitherTankMeasure (doubleWall otherEffectiveMeasure : Bool) :
    tankMeasuresMet doubleWall otherEffectiveMeasure false = false := by
  simp [tankMeasuresMet]

example : tankMeasuresMet true false true = true := by decide
example : tankMeasuresMet false true true = true := by decide
example : tankMeasuresMet false false true = false := by decide
example : tankMeasuresMet true false false = false := by decide
```

</details>

> 第五十一条　从事危险化学品生产、运输、贮存、处置的企业事业单位和其他生产经营者，应当按照规定配备水污染事故应急设施。

[第 51 条 · 水污染事故应急设施 · 查看 Lean 形式化](内蒙古自治区水污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水污染事故应急设施。企业事业单位和其他生产经营者从事危险化学品生产、运输、贮存或处置的，应当按照规定配备水污染事故应急设施。 -/
def emergencyFacilityDuty
    (coveredOperator production transport storage disposal : Bool) : Bool :=
  coveredOperator && (production || transport || storage || disposal)

theorem hazardousChemicalTransportTriggersDuty (production storage disposal : Bool) :
    emergencyFacilityDuty true production true storage disposal = true := by
  simp [emergencyFacilityDuty]

example : emergencyFacilityDuty true false false true false = true := by decide
example : emergencyFacilityDuty true false false false false = false := by decide
example : emergencyFacilityDuty false false true false false = false := by decide
```

</details>

### [内蒙古自治区河湖保护和管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第二十九条　总河湖长可以对未履行职责或者履行职责不力的本级河湖长及河湖长制成员单位责任人、下一级总河湖长进行约谈，提出限期整改要求。
> 河湖长可以对未履行职责或者履行职责不力的本级河湖长制成员单位责任人、下一级河湖长进行约谈，提出限期整改要求。

[第 29 条 · 总河湖长及河湖长的约谈权限 · 查看 Lean 形式化](内蒙古自治区河湖保护和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总河湖长及河湖长的约谈权限。对象须未履行职责或履职不力，并须符合约谈者对应的本级或下一级职务范围。 -/
inductive InterviewTarget where
  | sameLevelChief | sameLevelMemberOfficer | nextLevelGeneral | nextLevelChief

def mayInterview (generalChief failedDuty poorPerformance : Bool) (target : InterviewTarget) : Bool :=
  (failedDuty || poorPerformance) &&
    (match target with
     | .sameLevelChief | .nextLevelGeneral => generalChief
     | .sameLevelMemberOfficer => true
     | .nextLevelChief => !generalChief)

theorem ordinaryChiefMayInterviewNextChief (failedDuty poorPerformance : Bool) :
    mayInterview false failedDuty poorPerformance .nextLevelChief = true ↔
      failedDuty = true ∨ poorPerformance = true := by
  cases failedDuty <;> cases poorPerformance <;> decide

example : mayInterview true true false .nextLevelGeneral = true := by decide
example : mayInterview false true false .nextLevelGeneral = false := by decide
```

</details>

> 第三十条　旗县级以上河湖长按照日常考核与年度考核相结合的方式，负责组织对下一级河湖长制落实情况和下一级河湖长履职情况进行考核，考核结果作为党政领导干部综合考核评价的重要依据。

[第 30 条 · 旗县级以上河湖长组织考核 · 查看 Lean 形式化](内蒙古自治区河湖保护和管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上河湖长组织考核。应当结合日常考核和年度考核，对下一级河湖长制落实情况和下一级河湖长履职情况进行考核。 -/
def assessmentRequirements (countyOrAbove routine annual implementation duties : Bool) : Bool :=
  !countyOrAbove || (routine && annual && implementation && duties)

theorem assessmentRequirementsIff (routine annual implementation duties : Bool) :
    assessmentRequirements true routine annual implementation duties = true ↔
      routine = true ∧ annual = true ∧ implementation = true ∧ duties = true := by
  cases routine <;> cases annual <;> cases implementation <;> cases duties <;> decide

example : assessmentRequirements true true true true true = true := by decide
example : assessmentRequirements true true false true true = false := by decide
```

</details>

### [内蒙古自治区法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb)

索引公布日 2022-07-28，施行日 2022-09-01。

> 第五条　法治宣传教育的对象是一切有接受教育能力的公民，重点是公职人员和青少年。
> 法治宣传教育应当根据不同时期经济社会发展状况和现实需要，确定主要内容和基本要求，增强针对性和实效性。
> 在少数民族聚居的地方开展法治宣传教育，应当使用国家通用语言文字，根据需要可以同时使用国家通用语言文字和当地通用的少数民族语言文字。

[第 5 条 · 少数民族聚居地宣传语言 · 查看 Lean 形式化](内蒙古自治区法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 少数民族聚居地宣传语言。在少数民族聚居地开展法治宣传教育必须使用国家通用语言文字，根据需要可同时使用当地通用的少数民族语言文字。 -/
def Article5Language (minorityLocality common localLanguage needed : Bool) : Bool :=
  !minorityLocality || (common && (!localLanguage || needed))

theorem article5_commonLanguageRequired (needed : Bool) :
    Article5Language true false true needed = false := by
  rfl

example : Article5Language true true true true = true := by decide
example : Article5Language true false true true = false := by decide
```

</details>

> 第二十六条　国家机关、企业事业单位、社会团体和其他组织未按照本条例规定履行法治宣传教育工作职责的，由旗县级以上人民政府司法行政部门提出限期整改建议；逾期不改正的，由具有管理权限的机关给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 26 条 · 逾期未整改的通报批评 · 查看 Lean 形式化](内蒙古自治区法治宣传教育条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未整改的通报批评。相关单位未按规定履行法治宣传教育职责，经提出限期整改建议后逾期不改正的，由具备管理权限的机关给予通报批评。 -/
def Article26Criticism
    (breach advice issuedByCompetentAuthority overdue uncorrected : Bool) : Bool :=
  breach && advice && issuedByCompetentAuthority && overdue && uncorrected

theorem article26_deadlineRequired (breach advice competent uncorrected : Bool) :
    Article26Criticism breach advice competent false uncorrected = false := by
  simp [Article26Criticism]

example : Article26Criticism true true true true true = true := by decide
example : Article26Criticism true true false true true = false := by decide
```

</details>

### [内蒙古自治区测绘管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65)

索引公布日 2020-07-23，施行日 2020-07-23。

> 第十二条　旗县级以上人民政府测绘行政主管部门会同本级人民政府其他有关部门根据国家和上一级人民政府的基础测绘规划和本行政区域内的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准，并报上一级测绘行政主管部门备案后组织实施。

[第 12 条 · 本行政区域基础测绘规划的实施前置手续 · 查看 Lean 形式化](内蒙古自治区测绘管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本行政区域基础测绘规划的实施前置手续。规划须报本级人民政府批准，并报上一级测绘行政主管部门备案后组织实施。 -/
def prerequisitesForPlanImplementation (approved filed : Bool) : Bool :=
  approved && filed

theorem filing_is_required_after_approval (filed : Bool) :
    prerequisitesForPlanImplementation true filed = filed := rfl

example : prerequisitesForPlanImplementation true true = true := rfl
example : prerequisitesForPlanImplementation true false = false := rfl
example : prerequisitesForPlanImplementation false true = false := rfl
```

</details>

> 第二十六条　测绘仪器设备必须经法定或者依法授权的测绘仪器计量检定机构检验合格后，方可投入使用。

[第 26 条 · 测绘仪器设备投入使用前的检验 · 查看 Lean 形式化](内蒙古自治区测绘管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 测绘仪器设备投入使用前的检验。检验合格且检定机构为法定或依法授权的机构时，方满足投入使用的检验条件。 -/
def meetsInspectionRequirement (statutory authorized passed : Bool) : Bool :=
  (statutory || authorized) && passed

theorem passing_inspection_is_required (statutory authorized : Bool) :
    meetsInspectionRequirement statutory authorized false = false := by
  simp [meetsInspectionRequirement]

example : meetsInspectionRequirement false true true = true := rfl
example : meetsInspectionRequirement false false true = false := rfl
example : meetsInspectionRequirement true false false = false := rfl
```

</details>

### [内蒙古自治区消防条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第六条　盟行政公署、设区的市以上人民政府及其有关部门应当落实对国家综合性消防救援队伍人员在教育、医疗、住房、就业安置、抚恤以及子女就学、配偶就业安置等方面的优待保障政策。

[第 6 条 · 消防救援队伍优待保障政策的落实 · 查看 Lean 形式化](内蒙古自治区消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防救援队伍优待保障政策的落实。盟行政公署、设区的市以上人民政府及其有关部门对国家综合性消防救援队伍人员落实条文所列优待保障政策。 -/
inductive PreferentialPolicyAuthority where
  | leagueAdministrativeOffice
  | cityWithDistrictsOrHigherGovernment
  | relevantDepartment
  | other

def implementsPreferentialPolicy (authority : PreferentialPolicyAuthority)
    (nationalIntegratedRescuePersonnel : Bool) : Bool :=
  match authority with
  | .leagueAdministrativeOffice | .cityWithDistrictsOrHigherGovernment | .relevantDepartment =>
    nationalIntegratedRescuePersonnel
  | .other => false

theorem league_and_city_authorities_share_responsibility :
    implementsPreferentialPolicy .leagueAdministrativeOffice true = true ∧
    implementsPreferentialPolicy .cityWithDistrictsOrHigherGovernment true = true := by decide

example : implementsPreferentialPolicy .relevantDepartment true = true := by decide
example : implementsPreferentialPolicy .relevantDepartment false = false := by decide
example : implementsPreferentialPolicy .other true = false := by decide
```

</details>

> 第十八条　消防救援机构依照《中华人民共和国行政处罚法》的规定，可以在其法定权限内书面委托符合法定条件的组织，对违反消防安全管理的行为实施行政处罚。

[第 18 条 · 书面委托实施行政处罚 · 查看 Lean 形式化](内蒙古自治区消防条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面委托实施行政处罚。消防救援机构依行政处罚法，在法定权限内书面委托符合法定条件的组织，本条所涉处罚对象为违反消防安全管理的行为。 -/
def fireAdministrativePenaltyDelegation (fireRescueAgency withinStatutoryPower inWriting
    qualifiedOrganization compliesWithPenaltyLaw fireSafetyManagementViolation : Bool) : Bool :=
  fireRescueAgency && withinStatutoryPower && inWriting &&
    qualifiedOrganization && compliesWithPenaltyLaw && fireSafetyManagementViolation

theorem delegation_requires_written_form (agency power org law violation : Bool) :
    fireAdministrativePenaltyDelegation agency power false org law violation = false := by
  cases agency <;> cases power <;> rfl

example : fireAdministrativePenaltyDelegation true true true true true true = true := by decide
example : fireAdministrativePenaltyDelegation true true true false true true = false := by decide
```

</details>

### [内蒙古自治区湿地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110)

索引公布日 2026-09-19，施行日 2026-10-01。

> 第二条　自治区行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》、《中华人民共和国渔业法》等有关法律、法规的规定。

[第 2 条 · 湿地定义及两类除外情形 · 查看 Lean 形式化](内蒙古自治区湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地定义及两类除外情形。自然或人工地带、水域须具备显著生态功能及常年或季节性积水，水田和用于养殖的人工水域或滩涂除外。 -/
inductive WetlandOrigin where
  | natural
  | artificial

def wetlandDefinition (origin : WetlandOrigin) (waterAreaOrFlat significant
    perennial seasonal paddy aquaculture : Bool) : Bool :=
  let aquacultureException := match origin with
    | .natural => false
    | .artificial => waterAreaOrFlat && aquaculture
  significant && (perennial || seasonal) && !paddy && !aquacultureException

theorem artificialAquacultureExcluded (significant perennial seasonal paddy : Bool) :
    wetlandDefinition .artificial true significant perennial seasonal paddy true = false := by
  cases significant <;> cases perennial <;> cases seasonal <;> cases paddy <;> decide

example : wetlandDefinition .natural true true false true false true = true := by decide
example : wetlandDefinition .natural false true true false true false = false := by decide
```

</details>

> 第二十四条　自治区人民政府及有关部门根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园，建立健全湿地保护管理体系，加强湿地资源保护。
> 对未纳入国家公园、自然保护区或者自然公园，生态区位重要、生态功能明显的湿地，盟行政公署、设区的市人民政府、旗县级人民政府可以根据湿地资源状况，因地制宜建立湿地保护小区并向社会公布。

[第 24 条 · 湿地保护小区设立的地块条件 · 查看 Lean 形式化](内蒙古自治区湿地保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护小区设立的地块条件。检验湿地是否具有重要生态区位和明显生态功能，且未纳入三个列举的保护地类别。 -/
def districtSite (nationalPark reserve naturePark importantLocation apparentFunction : Bool) : Bool :=
  !(nationalPark || reserve || naturePark) && importantLocation && apparentFunction

theorem existingProtectedAreaPrecludesDistrict (a b c d e : Bool)
    (protectedArea : (a || b || c) = true) : districtSite a b c d e = false := by
  unfold districtSite
  rw [protectedArea]
  rfl

example : districtSite false false false true true = true := by decide
example : districtSite false false true true true = false := by decide
```

</details>

### [内蒙古自治区煤炭管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第十四条　煤矿投入生产前应当通过竣工验收。开采煤炭资源应当符合国家相关规程规范，遵守合理的开采顺序，达到规定的煤炭资源回采率。
> 鼓励采用保水开采、充填开采等绿色开采技术，支持开采边角残煤、极薄煤。
> 煤炭生产应当依法在批准的开采范围内进行，不得超越批准的开采范围越界、越层开采；不得以灭火工程为名，盗采煤炭资源。

[第 14 条 · 煤矿投入生产及开采要求 · 查看 Lean 形式化](内蒙古自治区煤炭管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 煤矿投入生产及开采要求。核对竣工验收、规程规范、开采顺序、规定回采率以及是否处于批准范围。 -/
def productionChecks
    (accepted followsStandards properOrder meetsRecoveryRate withinApprovedScope : Bool) :
    Prop :=
  accepted = true ∧ followsStandards = true ∧ properOrder = true ∧
    meetsRecoveryRate = true ∧ withinApprovedScope = true

theorem noProductionWithoutAcceptance
    (followsStandards properOrder meetsRecoveryRate withinApprovedScope : Bool) :
    ¬ productionChecks false followsStandards properOrder meetsRecoveryRate withinApprovedScope := by
  intro h
  cases h.1

example : productionChecks true true true true true := by unfold productionChecks; decide
example : ¬ productionChecks true true true true false := by unfold productionChecks; decide
```

</details>

> 第二十九条　电力、化工、建材等重点用煤企业应当在有利于节约资源、保护生态环境的前提下，按照减量化优先的原则实施清洁低碳改造。

[第 29 条 · 重点用煤企业清洁低碳改造 · 查看 Lean 形式化](内蒙古自治区煤炭管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点用煤企业清洁低碳改造。核对改造有利于节约资源和保护生态环境，并遵循减量化优先原则。 -/
def retrofitChecks (savesResources protectsEnvironment reductionFirst : Bool) : Prop :=
  savesResources = true ∧ protectsEnvironment = true ∧ reductionFirst = true

theorem resourceSavingsAloneInsufficient :
    ¬ retrofitChecks true false true := by
  intro h
  cases h.2.1

example : retrofitChecks true true true := by unfold retrofitChecks; decide
example : ¬ retrofitChecks true true false := by unfold retrofitChecks; decide
```

</details>

### [内蒙古自治区燃气管理条例](https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6)

索引公布日 2022-03-29，施行日 2022-07-01。

> 第二十一条　燃气经营者应当建立健全用户服务制度，规范服务行为，并遵守下列规定：
> （一）与用户签订供用气合同，明确双方的权利与义务;
> （二）建立健全用户服务信息系统，完善用户服务档案，依法处理、保护个人信息;
> （三）对供应范围内的燃气用户进行技术指导和服务;
> （四）经营燃气符合法律、法规和国家、自治区价格管理的有关规定;
> （五）在业务受理场所公示业务流程、服务项目、服务承诺、作业标准、收费标准等内容，向社会公布服务受理及投诉电话;
> （六）按照规定标准收取费用，并向燃气用户出具票据，不得有未受用户委托自行提供服务的收费行为;
> （七）建立健全燃气用户安全用气检查制度，定期免费对用户的用气场所、燃气设施、燃气燃烧器具和安全用气进行安全检查，作好记录并建立完整的检查档案，管道燃气经营者对非居民用户的安全检查每六个月不得少于一次，对居民用户的安全检查每年不得少于一次;
> （八）不得对用户投资建设的燃气工程指定设计单位或者施工单位，不得限定或者变相限定燃气用户购买本单位或者指定的燃气设备和相关产品，不得限定或者变相限定燃气用户委托本单位或者指定的安装单位安装燃气设备。

[第 21 条 · 第六项服务收费 · 查看 Lean 形式化](内蒙古自治区燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项服务收费。按规定标准收费并出具票据，自行提供的服务未经用户委托不得收费 -/
def serviceChargeMeetsListedRules
    (compliesWithStandard issuesReceipt selfProvided commissioned : Bool) : Bool :=
  compliesWithStandard && issuesReceipt && (!selfProvided || commissioned)

theorem uncommissionedServiceChargeFails (rate receipt : Bool) :
    serviceChargeMeetsListedRules rate receipt true false = false := by
  cases rate <;> cases receipt <;> decide

example : serviceChargeMeetsListedRules true true true true = true := by decide
example : serviceChargeMeetsListedRules true true true false = false := by decide
```

</details>

> 第二十八条　瓶装燃气经营者在气瓶充装、瓶装燃气经营过程中，应当遵守下列安全规定：
> （一）按照国家标准和规定检验燃气气瓶，不得为过期未检验的气瓶、不合格气瓶和报废气瓶充装燃气;
> （二）按照国家标准和规定充装燃气、抽取残液;
> （三）对出站的燃气气瓶进行复检，复检合格的粘贴符合安全技术规范及国家标准规定的警示标签、充装标签，并发放安全使用说明。没有警示标签和充装标签或者标签不清晰、不规范的气瓶不得出站;
> （四）置备满足供气需求的自有燃气气瓶，保证所充装的气瓶经营、运输、使用全过程可追溯，对超过使用期的气瓶进行回收并按照相关规定处理，不得擅自为非自有气瓶充装燃气;
> （五）充装符合国家安全标准的燃气，不得在民用液化石油气中掺入二甲醚或者擅自加入其他危险化学品;
> （六）不得从燃气槽车直接向燃气气瓶充装燃气、向其他燃气槽车倒气或者使用气瓶相互倒灌燃气;
> （七）不得销售未经许可的充装单位充装的瓶装燃气或者充装单位擅自为非自有燃气气瓶充装的瓶装燃气;
> （八）不得冒用其他企业名称或者标识从事瓶装燃气经营、服务活动;
> （九）不得向未取得燃气经营许可证的单位或者个人提供用于经营的瓶装燃气;
> （十）不得向地下室、半地下室或者高层民用建筑供应瓶装燃气，不得使用电梯运输瓶装燃气;
> （十一）法律、法规的其他规定。

[第 28 条 · 第八项经营及服务标识 · 查看 Lean 形式化](内蒙古自治区燃气管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项经营及服务标识。瓶装燃气经营者从事经营或服务时，不得冒用其他企业的名称或标识 -/
def bottledGasIdentityMisuseProhibited
    (bottledGasOperator conductingBusiness providingService misusesName misusesMark : Bool) :
    Bool :=
  bottledGasOperator && (conductingBusiness || providingService) && (misusesName || misusesMark)

theorem misusedMarkInServiceIsProhibited (conductingBusiness : Bool) :
    bottledGasIdentityMisuseProhibited true conductingBusiness true false true = true := by
  cases conductingBusiness <;> decide

example : bottledGasIdentityMisuseProhibited true true false true false = true := by decide
example : bottledGasIdentityMisuseProhibited true false true false false = false := by decide
```

</details>

### [内蒙古自治区爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33)

索引公布日 2025-07-24，施行日 2026-01-01。

> 第三条　爱国卫生工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民健康为中心，遵循政府主导、部门协作、全民参与、预防为主、科学治理、社会监督的原则。

[第 3 条 · 爱国卫生工作的治理原则 · 查看 Lean 形式化](内蒙古自治区爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生工作的治理原则。对政府主导、部门协作、全民参与、预防为主、科学治理、社会监督六项原则作并列检查。 -/
def governancePrinciples (governmentLead coordination publicParticipation prevention science oversight : Bool) : Bool :=
  governmentLead && coordination && publicParticipation && prevention && science && oversight

theorem coordinationAndOversightOfPrinciples
    (governmentLead coordination publicParticipation prevention science oversight : Bool)
    (h : governancePrinciples governmentLead coordination publicParticipation prevention science oversight = true) :
    coordination = true ∧ oversight = true := by
  cases governmentLead <;> cases coordination <;> cases publicParticipation <;>
    cases prevention <;> cases science <;> cases oversight <;> simp [governancePrinciples] at h ⊢

example : governancePrinciples true true true true true true = true := by decide
example : governancePrinciples true false true true true true = false := by decide
```

</details>

> 第三十条　公民是自己健康的第一责任人，树立和践行对自己健康负责的健康管理理念，主动学习健康知识，提高健康素养，加强健康管理。
> 各级人民政府以及有关部门应当积极开展全民营养周、“5·20”中国学生营养日、全国食品安全宣传周等宣传教育活动，倡导公民树立全面、均衡、适量、科学的饮食习惯，科学管理体重，控烟限酒，推行分餐，使用公勺公筷，践行光盘行动。

[第 30 条 · 宣传教育活动的举办职责 · 查看 Lean 形式化](内蒙古自治区爱国卫生条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育活动的举办职责。各级政府及有关部门应积极开展条款列举的全民营养周、中国学生营养日、全国食品安全宣传周等宣传教育活动。 -/
def listedCampaignDuty (government relevantDepartment nutritionWeek studentNutritionDay foodSafetyWeek : Bool) : Bool :=
  (government || relevantDepartment) && (nutritionWeek || studentNutritionDay || foodSafetyWeek)

theorem departmentDutyForListedCampaigns :
    listedCampaignDuty false true true false false = true ∧
    listedCampaignDuty false true false true false = true ∧
    listedCampaignDuty false true false false true = true := by decide

example : listedCampaignDuty true false false true false = true := by decide
example : listedCampaignDuty false false true true true = false := by decide
```

</details>

### [内蒙古自治区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第三十条　业主委员会会议应当有过半数委员出席，作出决定应当经出席的委员过半数同意。
> 业主委员会的决定应当以书面形式在物业管理区域内及时公告。
> 业主委员会未按照法定程序作出决定造成损失的，由同意作出决定的委员共同承担责任。

[第 30 条 · 业主委员会会议的出席与表决门槛 · 查看 Lean 形式化](内蒙古自治区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会会议的出席与表决门槛。出席人数应超过委员总数的一半，同意人数应超过出席人数的一半。输入为实际计数。 -/
def meetsVotingThresholds (members present inFavor : Nat) : Prop :=
  members < 2 * present ∧ present < 2 * inFavor

theorem exactly_half_approval_insufficient (members present inFavor : Nat)
    (half : present = 2 * inFavor) :
    ¬ meetsVotingThresholds members present inFavor := by
  intro accepted
  exact (Nat.ne_of_lt accepted.2) half

example : meetsVotingThresholds 7 4 3 := by unfold meetsVotingThresholds; decide
example : ¬ meetsVotingThresholds 7 4 2 := by unfold meetsVotingThresholds; decide
example : ¬ meetsVotingThresholds 7 3 3 := by unfold meetsVotingThresholds; decide
```

</details>

> 第六十一条　物业管理区域内的供水、供电、供气、供热、通信、有线电视等单位应当向最终用户收取有关费用，但不得因部分最终用户未履行交费义务而停止已交费用户和共用部位的服务。
> 任何单位不得强制物业服务人代收前款费用，也不得因物业服务人拒绝代收前款费用而停止提供服务。
> 物业服务人接受委托代收本条第一款费用的，不得向业主收取手续费等额外费用。

[第 61 条 · 部分最终用户欠费时的服务保护 · 查看 Lean 形式化](内蒙古自治区物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分最终用户欠费时的服务保护。不得因部分最终用户未交费而停止已交费用户和共用部位的服务。 -/
def protectedFromArrearsCutoff (cutoffDueToPartialArrears paidUser commonArea : Bool) : Bool :=
  cutoffDueToPartialArrears && (paidUser || commonArea)

theorem common_area_protected_during_arrears (paidUser : Bool) :
    protectedFromArrearsCutoff true paidUser true = true := by
  cases paidUser <;> rfl

example : protectedFromArrearsCutoff true true false = true := by decide
example : protectedFromArrearsCutoff true false false = false := by decide
example : protectedFromArrearsCutoff false true true = false := by decide
```

</details>

### [内蒙古自治区特种设备安全监察条例](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第二十一条　特种设备(不含气瓶)暂停使用一年以上，使用单位应当向原登记机构办理停用备案手续。启用已停用的特种设备，应当到原登记机构重新办理使用手续。启用已停用一年以上的特种设备，还应当向特种设备检验检测机构申请检验，检验合格后，办理启用手续，方可继续使用。

[第 21 条 · 停用备案与重新办理使用手续 · 查看 Lean 形式化](内蒙古自治区特种设备安全监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停用备案与重新办理使用手续。气瓶除外，暂停使用满一年应向原登记机构备案，启用已停用的适用设备应到原登记机构重新办理使用手续 -/
def suspensionFilingRequired (isCylinder suspendedAtLeastOneYear : Bool) : Bool :=
  !isCylinder && suspendedAtLeastOneYear

def renewedRegistrationRequired (isCylinder restartingSuspendedEquipment : Bool) : Bool :=
  !isCylinder && restartingSuspendedEquipment

theorem cylinderExemptFromSuspensionFiling (atLeastOneYear : Bool) :
    suspensionFilingRequired true atLeastOneYear = false := rfl

example : suspensionFilingRequired false true = true := rfl
example : suspensionFilingRequired false false = false := rfl
example : renewedRegistrationRequired false true = true := rfl
example : renewedRegistrationRequired false false = false := rfl
```

</details>

> 第三十条　特种设备(移动式压力容器、气瓶除外)跨登记地区使用的，使用单位应当在使用前书面告知使用地盟行政公署、设区的市人民政府特种设备安全监督管理部门。对检验周期到期的特种设备，使用单位应当向原使用登记所在地或者使用地特种设备检验检测机构申请检验。
> 在用特种设备易地移装使用前，应当向移装地特种设备安全监督管理部门履行相关手续，并经检验合格后方可使用。

[第 30 条 · 跨登记地区使用的书面告知 · 查看 Lean 形式化](内蒙古自治区特种设备安全监察条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨登记地区使用的书面告知。使用单位跨登记地区使用特种设备，应在使用前书面告知使用地特种设备主管部门，移动式压力容器和气瓶除外 -/
def priorWrittenNoticeRequired (mobilePressureVessel cylinder acrossRegistrationAreas : Bool) :
    Bool :=
  !mobilePressureVessel && !cylinder && acrossRegistrationAreas

theorem mobilePressureVesselExemptFromNotice (cylinder acrossRegistrationAreas : Bool) :
    priorWrittenNoticeRequired true cylinder acrossRegistrationAreas = false := rfl

example : priorWrittenNoticeRequired false false true = true := rfl
example : priorWrittenNoticeRequired false true true = false := rfl
example : priorWrittenNoticeRequired false false false = false := rfl
```

</details>

### [内蒙古自治区生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第三十六条　在河道、湖泊新设、改设或者扩大排污口，应当报经有管辖权的主管部门或者管理机构同意或者批准。
> 水环境质量不达标的水功能区，除城乡污水集中处理设施等重要民生工程的排污口外，应当严格控制新设、改设或者扩大排污口。

[第 36 条 · 不达标水功能区的排污口变更 · 查看 Lean 形式化](内蒙古自治区生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不达标水功能区的排污口变更。不达标水功能区严格控制新设、改设或扩大排污口，重要民生工程排污口适用该款的例外。 -/
inductive OutletChange where
  | establish | redesign | expand | none

def outletStrictControl (change : OutletChange) (substandard essentialProject : Bool) : Bool :=
  match change with
  | .establish | .redesign | .expand => substandard && !essentialProject
  | .none => false

theorem essential_project_exception (change : OutletChange) :
    outletStrictControl change true true = false := by
  cases change <;> decide

example : outletStrictControl .expand true false = true := by decide
example : outletStrictControl .redesign false false = false := by decide
```

</details>

> 第四十五条　建筑物、构筑物外表面采用玻璃幕墙等建筑材料，应当符合国家规定，合理设计和选材，防止、减轻光污染。

[第 45 条 · 建筑物、构筑物外表面的玻璃幕墙等建筑材料 · 查看 Lean 形式化](内蒙古自治区生态环境保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑物、构筑物外表面的玻璃幕墙等建筑材料。采用条款所述材料时，须符合国家规定，并合理设计和选材以防止、减轻光污染。 -/
def exteriorMaterialCompliance
    (coveredMaterial nationalCompliance reasonableDesign reasonableSelection pollutionPrevention : Bool) : Bool :=
  !coveredMaterial || (nationalCompliance && reasonableDesign && reasonableSelection && pollutionPrevention)

theorem reasonable_material_selection_required (reasonableDesign pollutionPrevention : Bool) :
    exteriorMaterialCompliance true true reasonableDesign false pollutionPrevention = false := by
  cases reasonableDesign <;> cases pollutionPrevention <;> decide

example : exteriorMaterialCompliance true true true true true = true := by decide
example : exteriorMaterialCompliance true true true true false = false := by decide
```

</details>

### [内蒙古自治区电信设施建设和保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c)

索引公布日 2017-07-22，施行日 2017-10-01。

> 第十二条　从事电信设施建设的单位，应当依法在相应资质等级范围内从事勘察、设计、施工、监理等电信设施建设活动。

[第 12 条 · 建设单位的活动范围 · 查看 Lean 形式化](内蒙古自治区电信设施建设和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位的活动范围。从事勘察、设计、施工、监理等电信设施建设活动的单位须在相应资质等级范围内依法从事活动 -/
inductive ConstructionActivity where
  | survey
  | design
  | construction
  | supervision

def qualificationScopeSatisfied (isConstructionEntity : Bool)
    (withinQualification : ConstructionActivity → Bool) (activity : ConstructionActivity) : Bool :=
  !isConstructionEntity || withinQualification activity

theorem qualificationScopeRequired (withinQualification : ConstructionActivity → Bool)
    (activity : ConstructionActivity) (outside : withinQualification activity = false) :
    qualificationScopeSatisfied true withinQualification activity = false := by
  simp [qualificationScopeSatisfied, outside]

example : qualificationScopeSatisfied true (fun _ => true) .survey = true := by decide
example : qualificationScopeSatisfied true (fun _ => false) .supervision = false := by decide
```

</details>

> 第十六条　公共机构办公场所、政府投资建设项目的公共区域，其管理人应当无偿为电信设施建设提供必要的场地和接入的便利条件。

[第 16 条 · 场地和接入义务 · 查看 Lean 形式化](内蒙古自治区电信设施建设和保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地和接入义务。公共机构办公场所或者政府投资建设项目公共区域的管理人须无偿提供必要场地和接入便利 -/
def siteManagerDuties (publicOffice publicAreaOfGovernmentProject free site accessConvenience : Bool) : Bool :=
  !(publicOffice || publicAreaOfGovernmentProject) || (free && site && accessConvenience)

theorem accessConvenienceRequired (publicOffice publicAreaOfGovernmentProject : Bool)
    (covered : (publicOffice || publicAreaOfGovernmentProject) = true) :
    siteManagerDuties publicOffice publicAreaOfGovernmentProject true true false = false := by
  simp [siteManagerDuties, covered]

example : siteManagerDuties true false true true true = true := by decide
example : siteManagerDuties false true true true false = false := by decide
```

</details>

### [内蒙古自治区电力设施保护条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第三十一条　违反本条例第十五条、第十六条、第十七条、第十八条、第十九条规定的，电力主管部门有权制止，责令限期改正；并可处以50元至5000元或者造成直接经济损失一至三倍的罚款。造成损失的，由责任人负责赔偿。电力主管部门还可以建议责任人所在单位或者上级主管部门给予其行政处分。
> 违反本条例第十五条第五项、第十八条第四项、第十九条第一项规定的，除按照前款规定执行外，电力主管部门可以强行伐、剪树木，所需费用由树木所有者负担。

[第 31 条 · 电力主管部门一般行政权责 · 查看 Lean 形式化](内蒙古自治区电力设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力主管部门一般行政权责。违反本条第一款所列条文时，电力主管部门有权制止并责令限期改正，罚款可按法定定额区间或者直接经济损失的法定倍数计算。 -/
def correctionPower (article : Nat) (violated powerAuthority : Prop) : Prop :=
  violated ∧ powerAuthority ∧ 15 ≤ article ∧ article ≤ 19

def authorizedFine (article : Nat) (violated powerAuthority : Prop) (fineFen lossFen : Nat) : Prop :=
  correctionPower article violated powerAuthority ∧
    ((5000 ≤ fineFen ∧ fineFen ≤ 500000) ∨
      (0 < lossFen ∧ lossFen ≤ fineFen ∧ fineFen ≤ 3 * lossFen))

theorem fixedFineWithinBounds (article fine loss : Nat) (v a : Prop)
    (h : correctionPower article v a) (lo : 5000 ≤ fine) (hi : fine ≤ 500000) :
    authorizedFine article v a fine loss :=
  ⟨h, Or.inl ⟨lo, hi⟩⟩

example : authorizedFine 15 True True 5000 0 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 15 True True 4999 0 := by unfold authorizedFine correctionPower; decide
example : authorizedFine 19 True True 600000 400000 := by unfold authorizedFine correctionPower; decide
example : authorizedFine 16 True True 1200000 400000 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 18 True True 1200001 400000 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 20 True True 500000 0 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 15 True False 500000 0 := by unfold authorizedFine correctionPower; decide
```

</details>

### [内蒙古自治区电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2)

索引公布日 2025-05-29，施行日 2025-09-01。

> 第二十二条　驾驶电动自行车上道路行驶，应当在车辆指定位置悬挂号牌，保持号牌清晰、完整，不得故意遮挡、污损。

[第 22 条 · 道路行驶号牌查验 · 查看 Lean 形式化](内蒙古自治区电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路行驶号牌查验。道路行驶时，号牌须挂在指定位置，保持清晰完整，不得故意遮挡或污损。 -/
def roadPlateCompliant (onRoad designated clear intact intentionallyObscured : Bool) : Bool :=
  !onRoad || (designated && clear && intact && !intentionallyObscured)

theorem intentional_plate_obstruction_fails (designated clear intact : Bool) :
    roadPlateCompliant true designated clear intact true = false := by
  cases designated <;> cases clear <;> cases intact <;> decide

example : roadPlateCompliant true true true true false = true := by decide
example : roadPlateCompliant true true false true false = false := by decide
```

</details>

> 第三十四条　禁止在以下区域停放电动自行车、放置电池，或者为电动自行车以及电池充电：
> （一）建筑物门厅、共用走道、楼梯间、楼道等共用部位；
> （二）疏散通道、安全出口、消防车通道及其两侧影响通行的区域；
> （三）人员密集场所的室内区域；
> （四）未落实防火分隔、监护等防范措施的地下车库和地下室、半地下室；
> （五）居住建筑的室内区域，但按照有关标准设置的电动自行车集中停放、充换电场所除外。

[第 34 条 · 居住建筑室内区域管理 · 查看 Lean 形式化](内蒙古自治区电动自行车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住建筑室内区域管理。居住建筑室内一般禁止条文所列三类行为，依标准设置的集中停放、充换电场所依第五项除外。 -/
def listedZoneProhibits
    (commonArea accessObstruction crowdedIndoor unprotectedBasement residentialIndoor
      standardFacility : Bool) : Bool :=
  commonArea || accessObstruction || crowdedIndoor || unprotectedBasement ||
    (residentialIndoor && !standardFacility)

theorem other_listed_zones_still_prohibit
    (obstruction crowded basement residential : Bool) :
    listedZoneProhibits true obstruction crowded basement residential true = true := by
  rfl

example : listedZoneProhibits false false false false true false = true := by decide
example : listedZoneProhibits false false false false true true = false := by decide
```

</details>

### [内蒙古自治区畜禽屠宰管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第九条　自治区人民政府农牧主管部门会同自然资源、生态环境、卫生健康、市场监督管理等有关部门，按照科学布局、集中屠宰、有利流通、方便群众的原则，结合畜禽养殖、动物疫病防控和畜禽产品消费实际情况制定畜禽屠宰行业发展规划，报自治区人民政府批准后实施。
> 畜禽定点屠宰厂（场）的选址应当符合国土空间规划，遵守生态环境保护和动物防疫法律、法规的有关规定。

[第 9 条 · 仅建模第一款列名机关的会同制定与批准顺序 · 查看 Lean 形式化](内蒙古自治区畜禽屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅建模第一款列名机关的会同制定与批准顺序。自治区农牧主管部门会同列名部门制定规划，报自治区人民政府批准后实施 -/
structure PlanProcedure where
  regionalAgricultureAuthorityLed : Bool
  naturalResourcesParticipated : Bool
  ecologyAndEnvironmentParticipated : Bool
  healthParticipated : Bool
  marketRegulationParticipated : Bool
  submittedToRegionalGovernment : Bool
  regionalGovernmentApprovedBeforeImplementation : Bool

def namedPlanProcedureMet (procedure : PlanProcedure) : Bool :=
  procedure.regionalAgricultureAuthorityLed &&
    procedure.naturalResourcesParticipated &&
    procedure.ecologyAndEnvironmentParticipated &&
    procedure.healthParticipated &&
    procedure.marketRegulationParticipated &&
    procedure.submittedToRegionalGovernment &&
    procedure.regionalGovernmentApprovedBeforeImplementation

theorem unapprovedPlanFailsProcedureCheck (procedure : PlanProcedure)
    (unapproved : procedure.regionalGovernmentApprovedBeforeImplementation = false) :
    namedPlanProcedureMet procedure = false := by
  simp [namedPlanProcedureMet, unapproved]

example : namedPlanProcedureMet ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : namedPlanProcedureMet ⟨true, true, true, true, true, true, false⟩ = false := by decide
example : namedPlanProcedureMet ⟨true, false, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第三十七条　违反本条例规定的行为，《中华人民共和国畜牧法》、《中华人民共和国动物防疫法》和国务院《生猪屠宰管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 37 条 · 仅建模行政处罚的转致适用条件 · 查看 Lean 形式化](内蒙古自治区畜禽屠宰管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅建模行政处罚的转致适用条件。违反本条例且有关国家法律法规已经作出具体处罚规定时，从其规定 -/
def referToNationalPenaltyRule
    (violatesRegulation nationalRuleExists nationalRuleProvidesSpecificPenalty : Bool) : Bool :=
  violatesRegulation && nationalRuleExists && nationalRuleProvidesSpecificPenalty

theorem specificPenaltyAndViolationAreBothRequired
    (violatesRegulation nationalRuleProvidesSpecificPenalty : Bool) :
    referToNationalPenaltyRule violatesRegulation true nationalRuleProvidesSpecificPenalty = true ↔
      violatesRegulation = true ∧ nationalRuleProvidesSpecificPenalty = true := by
  cases violatesRegulation <;> cases nationalRuleProvidesSpecificPenalty <;> decide

example : referToNationalPenaltyRule true true true = true := by decide
example : referToNationalPenaltyRule true true false = false := by decide
example : referToNationalPenaltyRule false true true = false := by decide
```

</details>

### [内蒙古自治区矛盾纠纷多元化解条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第三十条　调解组织可以依申请调解，可以主动调解，也可以接受委托、委派或者邀请进行调解，但是一方当事人明确拒绝调解的，不得强制调解。

[第 30 条 · 调解组织开展调解的方式及拒绝调解的限制 · 查看 Lean 形式化](内蒙古自治区矛盾纠纷多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解组织开展调解的方式及拒绝调解的限制。可以依申请、主动或者接受委托、委派、邀请进行调解。一方明确拒绝调解的，不得强制调解。 -/
inductive MediationInitiation where
  | application | initiative | entrustment | assignment | invitation

def mayProceedByArticle30 (_ : MediationInitiation)
    (explicitRefusal forced : Bool) : Bool :=
  !(explicitRefusal && forced)

theorem explicitRefusalBarsForcedMediation (initiation : MediationInitiation) :
    mayProceedByArticle30 initiation true true = false := by
  rfl

example : mayProceedByArticle30 .application false false = true := by decide
example : mayProceedByArticle30 .invitation true true = false := by decide
```

</details>

> 第三十二条　行政机关对与行政管理有关的民事纠纷，依照法律法规的授权进行裁决。行政机关裁决民事纠纷可以先行调解，当事人拒绝调解或者调解不成的，应当依法作出行政裁决，并告知当事人救济途径。

[第 32 条 · 行政机关依法获授权裁决与行政管理有关的民事纠纷 · 查看 Lean 形式化](内蒙古自治区矛盾纠纷多元化解条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关依法获授权裁决与行政管理有关的民事纠纷。裁决可以先行调解。出现拒绝调解或者调解不成时，依法作出行政裁决并告知救济途径。 -/
def requiredDecisionAndNotice (authorized relatedCivilDispute refused failed : Bool) :
    Bool × Bool :=
  let required := authorized && relatedCivilDispute && (refused || failed)
  (required, required)

theorem failedMediationRequiresDecisionAndNotice (refused : Bool) :
    requiredDecisionAndNotice true true refused true = (true, true) := by
  simp [requiredDecisionAndNotice]

example : requiredDecisionAndNotice true true true false = (true, true) := by decide
example : requiredDecisionAndNotice true true false false = (false, false) := by decide
example : requiredDecisionAndNotice false true true false = (false, false) := by decide
```

</details>

### [内蒙古自治区矿产资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338)

索引公布日 2026-07-29，施行日 2026-09-01。

> 第十八条　建设项目施工单位在批准的作业区域和建设工期内，因施工需要采挖只能用作普通建筑材料的砂、石、黏土，无需取得采矿权。采挖的砂、石、黏土可以直接用于该建设项目施工，自用后仍有剩余的，应当纳入公共资源交易平台，不得自行处置。
> 前款所称批准的作业区域，不包括建设项目施工临时用地区域。

[第 18 条 · 工程施工所需且只能作普通建筑材料的砂石黏土 · 查看 Lean 形式化](内蒙古自治区矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程施工所需且只能作普通建筑材料的砂石黏土。在批准且非临时用地区域、建设工期内因施工所需采挖适用免采矿权规则，自用后的余量进入公共资源交易平台。 -/
def constructionMiningExemption
    (approvedArea temporaryLand withinTerm neededForWork ordinaryMaterialsOnly : Bool) : Bool :=
  approvedArea && !temporaryLand && withinTerm && neededForWork && ordinaryMaterialsOnly

def constructionSurplusToPlatform (exemptionApplies surplusAfterOwnUse : Bool) : Bool :=
  exemptionApplies && surplusAfterOwnUse

theorem temporaryLandExcludesExemption (approved term needed materials : Bool) :
    constructionMiningExemption approved true term needed materials = false := by
  cases approved <;> rfl

example : constructionMiningExemption true false true true true = true := rfl
example : constructionMiningExemption true false false true true = false := rfl
example : constructionSurplusToPlatform true true = true := rfl
example : constructionSurplusToPlatform true false = false := rfl
```

</details>

> 第三十九条　采矿权人是矿区生态修复的责任人，应当依法履行矿区生态修复义务，并协同实施矿区生态修复与污染防治。采矿权人的生态修复义务不因采矿权消灭而免除。
> 采矿权转让的，除国家另有规定或者矿业权出让、转让合同另有约定外，由受让人履行矿区生态修复义务。转让人在采矿权转让过程中对矿区生态修复事项弄虚作假的，其生态修复义务不因采矿权转让而免除。

[第 39 条 · 采矿权转让后的矿区生态修复义务 · 查看 Lean 形式化](内蒙古自治区矿产资源管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采矿权转让后的矿区生态修复义务。无国家特别规定和相关合同特别约定时由受让人履行，转让人在转让过程中对生态修复事项弄虚作假的义务继续存在。 -/
def transfereeRestoresByDefault (transferred stateException contractException : Bool) : Bool :=
  transferred && !stateException && !contractException

def transferorFraudPreservesDuty (transferred restorationFraud : Bool) : Bool :=
  transferred && restorationFraud

theorem defaultTransferWithFraud :
    transfereeRestoresByDefault true false false = true ∧
      transferorFraudPreservesDuty true true = true :=
  ⟨rfl, rfl⟩

example : transfereeRestoresByDefault true false true = false := rfl
example : transfereeRestoresByDefault true true false = false := rfl
example : transferorFraudPreservesDuty true false = false := rfl
example : transferorFraudPreservesDuty true true = true := rfl
```

</details>

### [内蒙古自治区社会保障卡居民服务一卡通条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e)

索引公布日 2025-07-24，施行日 2025-09-01。

> 第十一条　持卡人可以凭社会保障卡办理就业创业、劳动关系、人才人事、社会保险等人力资源和社会保障业务。

[第 11 条 · 列举的人社业务 · 查看 Lean 形式化](内蒙古自治区社会保障卡居民服务一卡通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的人社业务。持卡人凭社会保障卡办理就业创业、劳动关系、人才人事、社会保险业务。 -/
inductive SocialSecurityBusiness where
  | employment | laborRelations | personnel | socialInsurance | other

def listedBusiness : SocialSecurityBusiness → Bool
  | .employment | .laborRelations | .personnel | .socialInsurance => true
  | .other => false

def mayUseCardForBusiness (isHolder presentsCard : Bool) (service : SocialSecurityBusiness) : Bool :=
  isHolder && presentsCard && listedBusiness service

theorem listedBusinessWithCard (service : SocialSecurityBusiness)
    (h : listedBusiness service = true) :
    mayUseCardForBusiness true true service = true := by
  simp [mayUseCardForBusiness, h]

example : mayUseCardForBusiness true true .laborRelations = true := by decide
example : mayUseCardForBusiness true false .socialInsurance = false := by decide
```

</details>

> 第二十三条　违反本条例规定，有下列情形之一的，由旗县级以上人民政府人力资源社会保障行政部门责令改正；构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：
> （一）出租、出借、买卖社会保障卡；
> （二）冒领、冒用、盗用、骗取、截留、非法扣押他人社会保障卡；
> （三）伪造、变造社会保障卡，或者买卖、使用伪造、变造的社会保障卡。
> 旗县级以上人民政府人力资源社会保障行政部门按照规定将前款有关处罚信息归集至自治区社会信用信息平台，依法实施失信惩戒。

[第 23 条 · 责令改正的机关与适用条件 · 查看 Lean 形式化](内蒙古自治区社会保障卡居民服务一卡通条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正的机关与适用条件。有本条列举情形之一，由旗县级以上人社行政部门责令改正。 -/
def correctionApplies (misusesCard transfersCard falsifiesCard isHRSS countyOrAbove : Bool) : Bool :=
  (misusesCard || transfersCard || falsifiesCard) && isHRSS && countyOrAbove

theorem correctionRequiresCompetentDepartment
    (misusesCard transfersCard falsifiesCard isHRSS countyOrAbove : Bool)
    (h : correctionApplies misusesCard transfersCard falsifiesCard isHRSS countyOrAbove = true) :
    isHRSS = true ∧ countyOrAbove = true := by
  simp [correctionApplies, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : correctionApplies false true false true true = true := by decide
example : correctionApplies false true false true false = false := by decide
example : correctionApplies false false false true true = false := by decide
```

</details>

### [内蒙古自治区社会信用条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4)

索引公布日 2024-07-25，施行日 2024-09-01。

> 第二十三条　自治区社会信用信息平台统一归集和管理全区社会信用信息。自治区各有关部门建立的行业信用信息系统应当与自治区社会信用信息平台互联互通。

[第 23 条 · 行业信用信息系统互联互通 · 查看 Lean 形式化](内蒙古自治区社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业信用信息系统互联互通。自治区有关部门建立的行业信用信息系统应当与自治区社会信用信息平台互联互通。 -/
def industryInterconnectionRequired
    (builtByRelevantAutonomousRegionalDepartment isIndustryCreditSystem : Bool) : Bool :=
  builtByRelevantAutonomousRegionalDepartment && isIndustryCreditSystem

theorem departmentIndustrySystemMustInterconnect (industrySystem : Bool) :
    industryInterconnectionRequired true industrySystem = industrySystem := by
  simp [industryInterconnectionRequired]

example : industryInterconnectionRequired true true = true := by decide
example : industryInterconnectionRequired true false = false := by decide
example : industryInterconnectionRequired false true = false := by decide
```

</details>

> 第二十七条　信用主体可以以声明、自主申报、社会承诺等形式，向社会信用信息平台、信用服务机构、行业协会商会等提供自身社会信用信息，并对提供信息的合法性、真实性、准确性、完整性负责。

[第 27 条 · 信用主体自愿提供自身信用信息的质量责任 · 查看 Lean 形式化](内蒙古自治区社会信用条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用主体自愿提供自身信用信息的质量责任。信用主体对所提供自身信用信息的合法性、真实性、准确性和完整性负责。 -/
def disclosureRequirementsMet (lawful authentic accurate complete : Bool) : Bool :=
  lawful && authentic && accurate && complete

theorem incompleteDisclosureFails (lawful authentic accurate : Bool) :
    disclosureRequirementsMet lawful authentic accurate false = false := by
  simp [disclosureRequirementsMet]

example : disclosureRequirementsMet true true true true = true := by decide
example : disclosureRequirementsMet true true true false = false := by decide
example : disclosureRequirementsMet true true false true = false := by decide
```

</details>

### [内蒙古自治区社会科学普及条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781)

索引公布日 2020-07-23，施行日 2020-09-01。

> 第十一条　社会科学普及的主要形式和载体：
> （一）利用图书报刊、音视频、广播影视、互联网、新媒体和传统口头传承，以及公共场所宣传栏、橱窗、电子屏幕等宣传、传播媒介；
> （二）使用国家通用语言文字或者少数民族语言文字编写、制作、出版社会科学普及图书、音像制品、电子出版物、应用软件；
> （三）利用公共场所和历史人文资源等条件，建立社会科学普及基地；
> （四）举办社会科学讲座、座谈会、展览、知识竞赛、社会服务咨询等活动；
> （五）通过乌兰牧骑演出、那达慕大会等群众性文体形式，开展宣传普及活动；
> （六）深入机关、社区、学校、农村牧区、企业、军营开展宣传普及活动；
> （七）与社会科学普及活动相关的其他形式。

[第 11 条 · 普及出版物的语言形式 · 查看 Lean 形式化](内蒙古自治区社会科学普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普及出版物的语言形式。聚焦第（二）项，核验所用语言是否具有条文列明的属性 -/
def listedPublicationForm (socialSciencePublication nationalLanguage minorityLanguage : Bool) : Prop :=
  socialSciencePublication = true ∧ (nationalLanguage = true ∨ minorityLanguage = true)

theorem minority_language_publication_is_listed (nationalLanguage : Bool) :
    listedPublicationForm true nationalLanguage true :=
  ⟨rfl, Or.inr rfl⟩

example : listedPublicationForm true true false := by unfold listedPublicationForm; decide
example : ¬ listedPublicationForm true false false := by unfold listedPublicationForm; decide
```

</details>

> 第十九条　商场、医院、广场、公园、机场、车站、旅游景区等公共场所经营或管理单位，应当利用相关设施宣传社会科学知识。

[第 19 条 · 公共场所经营或管理单位 · 查看 Lean 形式化](内蒙古自治区社会科学普及条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所经营或管理单位。是公共场所且单位为经营方或管理方时，核验其是否利用相关设施宣传社会科学知识 -/
def venueOutreachCompliant (publicVenue operator manager usesFacilities : Bool) : Prop :=
  publicVenue = true → (operator = true ∨ manager = true) → usesFacilities = true

theorem public_venue_manager_must_use_facilities :
    ¬ venueOutreachCompliant true false true false := by unfold venueOutreachCompliant; decide

example : venueOutreachCompliant true true false true := by unfold venueOutreachCompliant; decide
example : ¬ venueOutreachCompliant true true false false := by unfold venueOutreachCompliant; decide
```

</details>

### [内蒙古自治区科学技术协会条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第九条　专职从事学会、科协基层组织工作的人员享受其所在单位同级工作人员的待遇。
> 兼职从事学会、科协基层组织工作的人员，在其所在单位享有本单位人员同等的职务晋升、职称评定、工资福利、社会保险等待遇。其从事学会、科协基层组织工作的实绩应当视为本职工作业绩。

[第 9 条 · 学会和科协基层组织兼职人员待遇 · 查看 Lean 形式化](内蒙古自治区科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学会和科协基层组织兼职人员待遇。兼职人员的职务晋升、职称评定、工资福利、社会保险按所在单位同等待遇核对，并核对实绩是否计入本职工作业绩。 -/
def partTimeTreatmentCheck (promotion titleReview payBenefits insurance workCredit : Bool) :
    Bool :=
  promotion && titleReview && payBenefits && insurance && workCredit

theorem equalBenefitsWithoutWorkCreditFails :
    partTimeTreatmentCheck true true true true false = false := rfl

example : partTimeTreatmentCheck true true true true true = true := rfl
example : partTimeTreatmentCheck true true true false true = false := rfl
```

</details>

> 第二十条　科协的行政、事业和科学技术普及经费单独列入同级人民政府财政预算。各级人民政府对科普的投入应当逐年增加。

[第 20 条 · 同级预算单列和科普投入 · 查看 Lean 形式化](内蒙古自治区科学技术协会条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级预算单列和科普投入。行政、事业和科普经费分别核对是否在同级财政预算中单列，科普投入按相邻年度核对是否严格增加。 -/
def scienceOutreachBudgetCheck (administration undertaking outreach : Bool)
    (previous current : Nat) : Bool :=
  administration && undertaking && outreach && decide (previous < current)

theorem flatScienceOutreachFundingFails (amount : Nat) :
    scienceOutreachBudgetCheck true true true amount amount = false := by
  simp [scienceOutreachBudgetCheck]

example : scienceOutreachBudgetCheck true true true 10 11 = true := by decide
example : scienceOutreachBudgetCheck true false true 10 11 = false := by decide
```

</details>

### [内蒙古自治区科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第十六条　公园、商场、机场、车站、广场等各类公共场所的经营管理单位，应当在所辖范围内加强科普宣传，城镇公共广告栏、街区灯箱广告中应当有一定比例的科普宣传内容。

[第 16 条 · 城镇公共广告栏与街区灯箱广告 · 查看 Lean 形式化](内蒙古自治区科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇公共广告栏与街区灯箱广告。以外部给定的最低比例检验两类广告的科普宣传内容。 -/
def publicityShares (requiredRate publicBoard streetLightbox : Nat) : Prop :=
  requiredRate ≤ publicBoard ∧ requiredRate ≤ streetLightbox

theorem belowShare {requiredRate publicBoard streetLightbox : Nat}
    (below : streetLightbox < requiredRate) :
    ¬ publicityShares requiredRate publicBoard streetLightbox := by
  intro meets
  exact (Nat.not_le_of_lt below) meets.2

example : publicityShares 20 25 20 := by unfold publicityShares; decide
example : ¬ publicityShares 20 25 19 := by unfold publicityShares; decide
```

</details>

> 第二十二条　科普经费和社会组织、个人捐赠的款物，必须用于科普事业，任何单位或者个人不得克扣、截留、挪用。

[第 22 条 · 科普经费及捐赠款物管理 · 查看 Lean 形式化](内蒙古自治区科学技术普及条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普经费及捐赠款物管理。核验科普用途及有无克扣、截留、挪用。 -/
def resourceUse (forPublicScience deducted intercepted diverted : Bool) : Bool :=
  forPublicScience && !deducted && !intercepted && !diverted

theorem interceptionFails (deducted diverted : Bool) :
    resourceUse true deducted true diverted = false := by
  cases deducted <;> cases diverted <;> decide

example : resourceUse true false false false = true := by decide
example : resourceUse true false true false = false := by decide
```

</details>

### [内蒙古自治区科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e)

索引公布日 2026-09-19，施行日 2026-11-01。

> 第六十二条　自治区鼓励科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围。原始记录等能够证明承担探索性强、风险高的科学技术研究开发项目的科学技术人员已经履行了勤勉尽责义务仍不能完成该项目的，予以免责，并可以按照有关规定允许结题。承担该项目的组织和科学技术人员后续申请其他科学技术研究、成果转化项目以及职称评聘等方面不受影响。

[第 62 条 · 探索性强、风险高的研究开发项目 · 查看 Lean 形式化](内蒙古自治区科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探索性强、风险高的研究开发项目。原始记录等证明科技人员已勤勉尽责仍无法完成项目时，予以免责。 -/
def researchExemptionApplies (highlyExploratory highRisk evidenceShowsDiligenceAndNoncompletion :
    Bool) : Bool :=
  highlyExploratory && highRisk && evidenceShowsDiligenceAndNoncompletion

theorem researchExemptionRequiresEvidence (evidenceShowsDiligenceAndNoncompletion : Bool) :
    researchExemptionApplies true true evidenceShowsDiligenceAndNoncompletion =
      evidenceShowsDiligenceAndNoncompletion := rfl

example : researchExemptionApplies true true true = true := by decide
example : researchExemptionApplies true true false = false := by decide
example : researchExemptionApplies true false true = false := by decide
```

</details>

> 第六十三条　利用财政性资金设立的科学技术研究开发机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但已经尽到合理注意义务和监督管理职责，未牟取非法利益的，相关单位应当不作负面评价，免除其决策责任。

[第 63 条 · 利用财政性资金设立的相关机构、高校和企业的负责人 · 查看 Lean 形式化](内蒙古自治区科学技术进步条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用财政性资金设立的相关机构、高校和企业的负责人。在规定创新探索活动出现决策失误或偏差时，已尽合理注意、履行监督管理职责且未牟取非法利益的，适用免除决策责任及不作负面评价的规定。 -/
def decisionProtectionApplies (publiclyEstablished innovationDecisionError
    reasonableCare supervisionFulfilled soughtIllegalGain : Bool) : Bool :=
  publiclyEstablished && innovationDecisionError && reasonableCare &&
    supervisionFulfilled && !soughtIllegalGain

theorem illegalGainPrecludesDecisionProtection
    (publiclyEstablished innovationDecisionError reasonableCare supervisionFulfilled : Bool) :
    decisionProtectionApplies publiclyEstablished innovationDecisionError reasonableCare
      supervisionFulfilled true = false := by
  simp [decisionProtectionApplies]

example : decisionProtectionApplies true true true true false = true := by decide
example : decisionProtectionApplies true true true false false = false := by decide
example : decisionProtectionApplies true true true true true = false := by decide
```

</details>

### [内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f)

索引公布日 2023-07-31，施行日 2023-09-01。

> 第三十八条　加强社会治理应当坚持和发展新时代“枫桥经验”，按照预防为主、调解优先的原则，促进人民调解、行政调解、司法调解有机衔接，形成矛盾纠纷多元化解的大调解工作格局。
> 加强矛盾纠纷易发多发领域行业性、专业性人民调解委员会建设，优化完善医患纠纷、劳动人事争议纠纷、交通事故损害赔偿纠纷、消费纠纷、物业服务纠纷、婚恋家事纠纷等人民调解工作机制。

[第 38 条 · 第一款三类调解的衔接 · 查看 Lean 形式化](内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款三类调解的衔接。以人民调解、行政调解、司法调解为三类，检验衔接机制的列明覆盖范围。 -/
inductive MediationTrack where
  | peoples | administrative | judicial

def allListedMediationTracksIncluded (included : MediationTrack → Bool) : Bool :=
  included .peoples && included .administrative && included .judicial

theorem coordinationCoversEachMediationTrack (included : MediationTrack → Bool) :
    allListedMediationTracksIncluded included = true ↔ ∀ track, included track = true := by
  simp only [allListedMediationTracksIncluded, Bool.and_eq_true]
  constructor
  · rintro ⟨⟨peoples, administrative⟩, judicial⟩ track
    cases track
    · exact peoples
    · exact administrative
    · exact judicial
  · intro all
    exact ⟨⟨all .peoples, all .administrative⟩, all .judicial⟩

example : allListedMediationTracksIncluded (fun _ => true) = true := rfl
example : allListedMediationTracksIncluded (fun track =>
    match track with | .administrative => false | _ => true) = false := rfl
```

</details>

> 第五十二条　巩固发展民族团结应当继承和弘扬中华优秀传统文化，加强对非物质文化遗产的调查、保存、传承、传播，推动非物质文化遗产在继承中发展，在发展中继承，促进各民族文化传承保护和创新交融。

[第 52 条 · 非物质文化遗产工作所列四项范围 · 查看 Lean 形式化](内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产工作所列四项范围。检验非物质文化遗产工作是否涵盖调查、保存、传承和传播。 -/
def coversHeritageWork (survey preserve transmit disseminate : Bool) : Bool :=
  survey && preserve && transmit && disseminate

theorem heritageProgrammeCoversListedWork (survey preserve transmit disseminate : Bool) :
    coversHeritageWork survey preserve transmit disseminate = true ↔
      survey = true ∧ preserve = true ∧ transmit = true ∧ disseminate = true := by
  simp [coversHeritageWork, and_assoc]

example : coversHeritageWork true true true true = true := rfl
example : coversHeritageWork true false true true = false := rfl
```

</details>

### [内蒙古自治区粮食安全保障条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第八条　自治区实施国土空间规划下的国土空间用途管制，统筹布局农业、生态、城镇等功能空间，划定落实耕地和永久基本农田保护红线、生态保护红线和城镇开发边界，严格保护耕地。
> 旗县级以上人民政府应当确保本行政区域内耕地和永久基本农田总量不减少、质量有提高。
> 旗县级以上人民政府应当落实耕地保护补偿制度，调动耕地保护责任主体保护耕地的积极性。

[第 8 条 · 耕地和永久基本农田的总量和质量保障 · 查看 Lean 形式化](内蒙古自治区粮食安全保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 耕地和永久基本农田的总量和质量保障。以同口径前后总量和质量指标比较，分别检验耕地及永久基本农田的总量不减少、质量有提高。 -/
def landTargetsMet (cultivatedBefore cultivatedAfter basicBefore basicAfter : Nat)
    (cultivatedQualityBefore cultivatedQualityAfter basicQualityBefore basicQualityAfter : Nat) : Prop :=
  cultivatedBefore ≤ cultivatedAfter ∧ basicBefore ≤ basicAfter ∧
    cultivatedQualityBefore < cultivatedQualityAfter ∧ basicQualityBefore < basicQualityAfter

theorem unchangedCultivatedAreaConditions
    (cultivated basicBefore basicAfter cqBefore cqAfter bqBefore bqAfter : Nat) :
    landTargetsMet cultivated cultivated basicBefore basicAfter cqBefore cqAfter bqBefore bqAfter ↔
      basicBefore ≤ basicAfter ∧ cqBefore < cqAfter ∧ bqBefore < bqAfter := by
  simp [landTargetsMet]

example : landTargetsMet 10 10 5 5 1 2 2 3 := by
  unfold landTargetsMet
  decide
example : ¬ landTargetsMet 10 10 5 5 1 2 2 2 := by
  unfold landTargetsMet
  decide
```

</details>

> 第三十三条　运输粮食应当严格执行国家粮食运输的技术规范，减少粮食运输损耗。不得使用被污染的运输工具或者包装材料运输粮食，不得与有毒有害物质混装运输。

[第 33 条 · 运输粮食的两类明列禁止条件 · 查看 Lean 形式化](内蒙古自治区粮食安全保障条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输粮食的两类明列禁止条件。被污染的运输工具、被污染的包装材料以及与有毒有害物质混装，分别触发条文中的运输禁止。 -/
def transportProhibited (vehicleContaminated packagingContaminated mixedWithHazards : Bool) :
    Bool :=
  vehicleContaminated || packagingContaminated || mixedWithHazards

theorem cleanVehicleStillRestricted (packagingContaminated mixedWithHazards : Bool) :
    transportProhibited false packagingContaminated mixedWithHazards = true ↔
      packagingContaminated = true ∨ mixedWithHazards = true := by
  simp [transportProhibited]

example : transportProhibited false false true = true := rfl
example : transportProhibited false false false = false := rfl
```

</details>

### [内蒙古自治区精神卫生条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a)

索引公布日 2020-11-26，施行日 2021-05-01。

> 第四十一条　精神卫生医疗机构收治的身份不明的严重精神障碍患者，其应急医疗产生的急救费用可以从盟行政公署、设区的市人民政府设立的疾病应急救助基金中支付。

[第 41 条 · 疾病应急救助基金的支付权限 · 查看 Lean 形式化](内蒙古自治区精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疾病应急救助基金的支付权限。对本条所述急救费用，盟行政公署或者设区的市人民政府设立的疾病应急救助基金可以支付。 -/
inductive FundFounder where
  | leagueAdministrativeOffice | districtedCityGovernment | other

def listedFundFounder : FundFounder → Bool
  | .leagueAdministrativeOffice | .districtedCityGovernment => true
  | .other => false

def mayPayUnderArticle41 (expenseWithinArticle : Bool) (founder : FundFounder) : Bool :=
  expenseWithinArticle && listedFundFounder founder

theorem listedFundFounderForEmergencyExpense (expenseWithinArticle : Bool) (founder : FundFounder) :
    mayPayUnderArticle41 expenseWithinArticle founder = true ↔
      expenseWithinArticle = true ∧
        (founder = .leagueAdministrativeOffice ∨ founder = .districtedCityGovernment) := by
  cases expenseWithinArticle <;> cases founder <;> simp [mayPayUnderArticle41, listedFundFounder]

example : mayPayUnderArticle41 true .leagueAdministrativeOffice = true := rfl
example : mayPayUnderArticle41 true .districtedCityGovernment = true := rfl
example : mayPayUnderArticle41 true .other = false := rfl
example : mayPayUnderArticle41 false .districtedCityGovernment = false := rfl
```

</details>

### [内蒙古自治区红十字会条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c)

索引公布日 2020-01-07，施行日 2020-03-01。

> 第十条　旗县级以上红十字会理事会，由会员代表大会选举产生，向会员代表大会负责并报告工作，接受其监督。会长、副会长由理事会民主选举产生。
> 执行委员会是理事会的常设机构，人员组成由理事会决定，主持红十字会的日常工作，向理事会负责并报告工作。
> 旗县级以上红十字会可以设名誉会长和名誉副会长，名誉会长和名誉副会长由同级红十字会理事会聘请。

[第 10 条 · 旗县级以上红十字会四类产生方式 · 查看 Lean 形式化](内蒙古自治区红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县级以上红十字会四类产生方式。理事会由会员代表大会选举产生，会长和副会长由理事会民主选举，执行委员会组成人员由理事会决定，已设置的名誉会长和名誉副会长由同级理事会聘请。 -/
inductive RedCrossPositionGroup where
  | council | presidentAndDeputies | executiveMembership | honoraryOfficers
  deriving DecidableEq

inductive RedCrossSelectingBody where
  | delegates | sameLevelCouncil
  deriving DecidableEq

inductive RedCrossFormationProcedure where
  | election | democraticElection | decision | appointment
  deriving DecidableEq

def redCrossFormation : RedCrossPositionGroup → RedCrossSelectingBody × RedCrossFormationProcedure
  | .council => (.delegates, .election)
  | .presidentAndDeputies => (.sameLevelCouncil, .democraticElection)
  | .executiveMembership => (.sameLevelCouncil, .decision)
  | .honoraryOfficers => (.sameLevelCouncil, .appointment)

theorem formationRequiresBodyAndProcedure (group : RedCrossPositionGroup)
    (body : RedCrossSelectingBody) (procedure : RedCrossFormationProcedure) :
    (body, procedure) = redCrossFormation group ↔
      body = (redCrossFormation group).1 ∧ procedure = (redCrossFormation group).2 := by
  cases group <;> simp [redCrossFormation]

example : (.sameLevelCouncil, .decision) = redCrossFormation .executiveMembership := rfl
example : (.delegates, .appointment) ≠ redCrossFormation .honoraryOfficers := by decide
```

</details>

> 第十一条　旗县级以上红十字会监事会，由会员代表大会选举产生，向会员代表大会负责并报告工作，接受其监督。监事长和副监事长由监事会民主推选产生，副监事长至少有一人为专职。
> 监事会依法对理事会、执行委员会执行相关法律、法规、规章和开展工作情况进行监督。

[第 11 条 · 监事会民主推选及副监事长专职人数 · 查看 Lean 形式化](内蒙古自治区红十字会条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监事会民主推选及副监事长专职人数。监事长和副监事长由监事会民主推选，副监事长中至少一人专职。 -/
def supervisoryOfficerCriteria (chairSelected deputiesSelected : Bool)
    (fullTimeDeputies : Nat) : Bool :=
  chairSelected && deputiesSelected && decide (1 ≤ fullTimeDeputies)

theorem supervisoryOfficersRequireSelectionAndFullTimeDeputy
    (chairSelected deputiesSelected : Bool) (fullTimeDeputies : Nat) :
    supervisoryOfficerCriteria chairSelected deputiesSelected fullTimeDeputies = true ↔
      chairSelected = true ∧ deputiesSelected = true ∧ 1 ≤ fullTimeDeputies := by
  simp [supervisoryOfficerCriteria, and_assoc]

example : supervisoryOfficerCriteria true true 1 = true := rfl
example : supervisoryOfficerCriteria true true 0 = false := rfl
example : supervisoryOfficerCriteria true false 1 = false := rfl
```

</details>

### [内蒙古自治区统计管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6)

国家库快照版本 4028abcc612777930161285479ae13f6。

> 第七条　旗县级以上人民政府各部门、社会团体、企业事业组织，根据需要设置综合统计机构，不具备设置统计机构条件的单位，应当设综合统计人员，并指定统计负责人，负责组织领导和协调本单位、本部门以及管辖系统内所属单位的统计工作。在业务上接受所在地人民政府统计机构的指导。

[第 7 条 · 不具备设置机构条件时的人员安排 · 查看 Lean 形式化](内蒙古自治区统计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不具备设置机构条件时的人员安排。条文所列单位不具备设置统计机构条件时，应设置综合统计人员并指定统计负责人。 -/
def satisfiesStatisticalStaffingFallback
    (canEstablishOffice hasGeneralStatisticalStaff designatedLead : Bool) : Bool :=
  canEstablishOffice || (hasGeneralStatisticalStaff && designatedLead)

theorem staffingFallbackRequiresBoth (hasGeneralStatisticalStaff designatedLead : Bool) :
    satisfiesStatisticalStaffingFallback false hasGeneralStatisticalStaff designatedLead = true ↔
      hasGeneralStatisticalStaff = true ∧ designatedLead = true := by
  simp [satisfiesStatisticalStaffingFallback]

example : satisfiesStatisticalStaffingFallback false true true = true := rfl
example : satisfiesStatisticalStaffingFallback false true false = false := rfl
example : satisfiesStatisticalStaffingFallback true false false = true := rfl
```

</details>

> 第十七条　各行政区域的国民经济、社会和科技发展基本情况的统计资料，由各级人民政府统计机关管理和提供；各主管部门和企业、事业组织的统计资料，由本部门、本单位统计机构或者统计人员管理和提供。
> 各主管部门上报属于国民经济、社会和科技发展的统计报表、资料，必须同时抄送同级人民政府统计机关。

[第 17 条 · 各主管部门上报统计材料时的抄送 · 查看 Lean 形式化](内蒙古自治区统计管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各主管部门上报统计材料时的抄送。各主管部门上报属于国民经济、社会或科技发展的统计报表、资料，必须同时抄送同级人民政府统计机关。 -/
def concurrentCopyRequiredForDepartment
    (submitting economic social scientificTechnological : Bool) : Bool :=
  submitting && (economic || social || scientificTechnological)

theorem listedConcurrentCopyConditions
    (submitting economic social scientificTechnological : Bool) :
    concurrentCopyRequiredForDepartment submitting economic social scientificTechnological = true ↔
      submitting = true ∧ (economic = true ∨ social = true ∨ scientificTechnological = true) := by
  simp [concurrentCopyRequiredForDepartment, or_assoc]

example : concurrentCopyRequiredForDepartment true false true false = true := rfl
example : concurrentCopyRequiredForDepartment false true true true = false := rfl
example : concurrentCopyRequiredForDepartment true false false false = false := rfl
```

</details>

### [内蒙古自治区老年人权益保障条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef)

索引公布日 2018-10-13，施行日 2019-01-01。

> 第二十六条　司法行政、公安、房产、金融机构等提供公共服务、公共产品的部门和机构，应当对有特殊困难、行动不便的老年人提供特殊服务或者上门服务。
> 金融机构对老年人购买金融产品或者办理金融服务应当进行必要的风险提示。

[第 26 条 · 公共服务和公共产品的特殊服务 · 查看 Lean 形式化](内蒙古自治区老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务和公共产品的特殊服务。提供公共服务、公共产品的部门和机构应当向有特殊困难或行动不便的老年人提供特殊服务或者上门服务。 -/
def specialServiceRequired (olderPerson specialDifficulty limitedMobility : Bool) : Bool :=
  olderPerson && (specialDifficulty || limitedMobility)

def meetsSpecialServiceDuty (required specialService homeVisit : Bool) : Bool :=
  !required || specialService || homeVisit

theorem specialServiceAlternatives (specialService homeVisit : Bool) :
    meetsSpecialServiceDuty true specialService homeVisit = true ↔
      specialService = true ∨ homeVisit = true := by
  cases specialService <;> cases homeVisit <;> decide

example : meetsSpecialServiceDuty (specialServiceRequired true false true) false true = true := rfl
example : meetsSpecialServiceDuty (specialServiceRequired true true false) false false = false := rfl
example : meetsSpecialServiceDuty (specialServiceRequired true false false) false false = true := rfl
```

</details>

> 第二十七条　旗县级以上人民政府有关部门、苏木乡镇人民政府、街道办事处应当经常开展针对老年人的预防诈骗知识宣传，有关部门应当及时制止、依法查处并严厉打击针对老年人的传销、非法集资、旅游诈骗、医疗保健诈骗、金融诈骗、信息诈骗和购物诈骗等非法活动。

[第 27 条 · 针对老年人的非法活动处置 · 查看 Lean 形式化](内蒙古自治区老年人权益保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 针对老年人的非法活动处置。有关部门对本条列举的针对老年人的非法活动应当及时制止、依法查处并严厉打击。 -/
def meetsResponseDuty (timelyStop lawfulInvestigation forcefulEnforcement : Bool) : Bool :=
  timelyStop && lawfulInvestigation && forcefulEnforcement

theorem responseRequiresAllActions (timelyStop lawfulInvestigation forcefulEnforcement : Bool) :
    meetsResponseDuty timelyStop lawfulInvestigation forcefulEnforcement = true ↔
      timelyStop = true ∧ lawfulInvestigation = true ∧ forcefulEnforcement = true := by
  cases timelyStop <;> cases lawfulInvestigation <;> cases forcefulEnforcement <;> decide

example : meetsResponseDuty true true true = true := rfl
example : meetsResponseDuty false true true = false := rfl
example : meetsResponseDuty true false true = false := rfl
```

</details>

### [内蒙古自治区肉业高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第四十条　自治区实行储备肉制度。
> 自治区级储备肉实行常年储备、定期轮换和动态管理。
> 自治区人民政府商务、发展改革、财政等部门应当做好自治区级储备肉的监督管理等工作，积极应对重大自然灾害、公共卫生事件、动物疫情或者其他突发事件引发的市场异常波动以及必要的市场调控，保障肉类产品供给安全。

[第 40 条 · 第二款的自治区级储备肉管理 · 查看 Lean 形式化](内蒙古自治区肉业高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的自治区级储备肉管理。自治区级储备肉须同时实行常年储备、定期轮换和动态管理 -/
def reserveManagementComplies (yearRound regularRotation dynamicManagement : Bool) : Bool :=
  yearRound && regularRotation && dynamicManagement

theorem reserveManagementRequiresRotation (yearRound regularRotation dynamicManagement : Bool)
    (complies : reserveManagementComplies yearRound regularRotation dynamicManagement = true) :
    regularRotation = true := by
  cases yearRound <;> cases regularRotation <;> cases dynamicManagement <;>
    simp_all [reserveManagementComplies]

example : reserveManagementComplies true true true = true := by decide
example : reserveManagementComplies true false true = false := by decide
```

</details>

> 第四十三条　违反本条例规定的行为，《中华人民共和国畜牧法》《中华人民共和国动物防疫法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。

[第 43 条 · 国家法律、法规具体处罚规定的适用 · 查看 Lean 形式化](内蒙古自治区肉业高质量发展促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家法律、法规具体处罚规定的适用。违反本条例且国家有关法律、法规已有具体处罚规定时适用该规定 -/
def nationalPenaltyApplies (violatesOrdinance hasSpecificNationalPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificNationalPenalty

theorem nationalPenaltyApplies_iff (violatesOrdinance hasSpecificNationalPenalty : Bool) :
    nationalPenaltyApplies violatesOrdinance hasSpecificNationalPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificNationalPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificNationalPenalty <;> decide

example : nationalPenaltyApplies true true = true := by decide
example : nationalPenaltyApplies true false = false := by decide
example : nationalPenaltyApplies false true = false := by decide
```

</details>

### [内蒙古自治区节约用水条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29)

索引公布日 2025-07-24，施行日 2025-09-01。

> 第十二条　自治区用水定额由自治区人民政府有关行业主管部门提出，经同级水行政、标准化主管部门审核同意后，由自治区人民政府公布，并报国务院水行政、标准化主管部门备案。
> 自治区用水定额应当根据经济社会发展水平、水资源状况、产业结构变化和技术进步等情况适时修订。

[第 12 条 · 自治区用水定额公布前审核 · 查看 Lean 形式化](内蒙古自治区节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区用水定额公布前审核。建模由自治区有关行业主管部门提出并经同级水行政和标准化主管部门审核同意的公布前条件 -/
def quotaReadyForPublication (sectorProposal waterAssent standardsAssent : Bool) : Bool :=
  sectorProposal && waterAssent && standardsAssent

theorem publicationRequiresStandardsAssent (sectorProposal waterAssent : Bool) :
    quotaReadyForPublication sectorProposal waterAssent false = false := by
  simp [quotaReadyForPublication]

example : quotaReadyForPublication true true true = true := by decide
example : quotaReadyForPublication true false true = false := by decide
```

</details>

> 第十七条　水资源严重短缺地区、地下水超采地区应当严格控制高耗水产业项目建设，禁止新建并限期淘汰不符合国家和自治区产业政策的高耗水产业项目。

[第 17 条 · 特定地区高耗水产业项目限制 · 查看 Lean 形式化](内蒙古自治区节约用水条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定地区高耗水产业项目限制。建模水资源严重短缺或地下水超采地区对不符合国家和自治区产业政策的高耗水产业项目适用的新建禁止条件 -/
def newProjectProhibited (seriousScarcity groundwaterOverdraft highWaterUse policyNoncompliance : Bool) :
    Bool :=
  (seriousScarcity || groundwaterOverdraft) && highWaterUse && policyNoncompliance

theorem eitherRegionSufficesForNewProjectBan (scarcity overdraft : Bool)
    (h : scarcity || overdraft = true) :
    newProjectProhibited scarcity overdraft true true = true := by
  cases scarcity <;> cases overdraft <;> simp_all [newProjectProhibited]

example : newProjectProhibited false true true true = true := by decide
example : newProjectProhibited true false true false = false := by decide
```

</details>

### [内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第六条　苏木、乡、民族乡、镇人民代表大会会议必须有三分之二以上的代表出席，始得举行。

[第 6 条 · 人民代表大会会议的出席门槛 · 查看 Lean 形式化](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民代表大会会议的出席门槛。全体代表的三分之二以上出席才达到开会门槛。 -/
def townshipMeetingQuorum (present total : Nat) : Prop :=
  2 * total ≤ 3 * present

theorem fullAttendanceMeetsQuorum (total : Nat) :
    townshipMeetingQuorum total total := by
  unfold townshipMeetingQuorum
  omega

example : townshipMeetingQuorum 20 30 := by unfold townshipMeetingQuorum; decide
example : ¬ townshipMeetingQuorum 19 30 := by unfold townshipMeetingQuorum; decide
```

</details>

> 第十九条　苏木、乡、民族乡、镇人民代表大会设主席，并可以设副主席一至二人。主席、副主席由本级人民代表大会从代表中选出，任期同本级人民代表大会每届任期相同。
> 苏木、乡、民族乡、镇人民代表大会主席、副主席不得担任国家行政机关的职务；如果担任国家行政机关的职务，必须向本级人民代表大会辞去主席、副主席的职务。

[第 19 条 · 可设置的副主席人数 · 查看 Lean 形式化](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可设置的副主席人数。可以设置副主席一至二人，也可以不设。 -/
def deputyChairCountAllowed (count : Nat) : Prop :=
  count ≤ 2

theorem threeDeputyChairsExceedLimit : ¬ deputyChairCountAllowed 3 := by unfold deputyChairCountAllowed; decide

example : deputyChairCountAllowed 0 := by unfold deputyChairCountAllowed; decide
example : deputyChairCountAllowed 2 := by unfold deputyChairCountAllowed; decide
example : ¬ deputyChairCountAllowed 4 := by unfold deputyChairCountAllowed; decide
```

</details>

> 第二十三条　苏木、乡、民族乡、镇人民代表大会举行会议的时候，主席团或者五分之一以上代表联名，可以提出对人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长的罢免案，由主席团提请大会审议。罢免案应当写明罢免理由。
> 被提出罢免的人员有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见。在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。

[第 23 条 · 罢免案提出者和理由要求 · 查看 Lean 形式化](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罢免案提出者和理由要求。举行会议期间，由主席团或五分之一以上代表联名提出罢免案，案文应写明罢免理由。 -/
def removalMotionMeetsRequirements (meetingInSession byPresidium reasonsStated : Bool)
    (signers total : Nat) : Bool :=
  reasonsStated && meetingInSession && (byPresidium || decide (total ≤ 5 * signers))

theorem removalMotionNeedsReasons
    (meetingInSession byPresidium : Bool) (signers total : Nat) :
    removalMotionMeetsRequirements meetingInSession byPresidium false signers total = false := by
  rfl

example : removalMotionMeetsRequirements true false true 8 40 = true := by decide
example : removalMotionMeetsRequirements true false true 7 40 = false := by decide
example : removalMotionMeetsRequirements false true true 0 40 = false := by decide
```

</details>

### [内蒙古自治区草原保护和管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86)

索引公布日 2026-07-29，施行日 2026-09-01。

> 第四十三条　除抢险救灾和牧民搬迁的机动车辆外，禁止机动车辆离开道路在草原上行驶，破坏草原植被；因从事地质勘探、科学考察等活动确需离开道路在草原上行驶的，应当事先向所在地旗县级人民政府草原行政主管部门报告行驶区域和行驶路线，并按照报告的行驶区域和行驶路线在草原上行驶。

[第 43 条 · 勘探考察等活动确需驾车离开道路在草原上行驶 · 查看 Lean 形式化](内蒙古自治区草原保护和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘探考察等活动确需驾车离开道路在草原上行驶。事先向所在地旗县级政府草原行政主管部门报告区域、路线并依照报告行驶 -/
def necessaryOffRoadTravelDuties
    (areaReportedInAdvance routeReportedInAdvance followsArea followsRoute : Bool) : Bool :=
  areaReportedInAdvance && routeReportedInAdvance && followsArea && followsRoute

theorem deviationFromReportedRouteFails (areaReported routeReported followsArea : Bool) :
    necessaryOffRoadTravelDuties areaReported routeReported followsArea false = false := by
  simp [necessaryOffRoadTravelDuties]

example : necessaryOffRoadTravelDuties true true true true = true := rfl
example : necessaryOffRoadTravelDuties true false true true = false := rfl
```

</details>

> 第五十五条　草原监督检查人员履行监督检查职责时，有权采取下列措施：
> （一）要求被检查单位或者个人提供有关草原权属的文件和资料，进行查阅或者复制；
> （二）要求被检查单位或者个人对草原权属等问题作出说明；
> （三）进入违法现场进行拍照、摄像和勘测；
> （四）责令被检查单位或者个人停止违反草原法律、法规的行为，履行法定义务。

[第 55 条 · 履行草原监督检查职责时的第一项措施 · 查看 Lean 形式化](内蒙古自治区草原保护和管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履行草原监督检查职责时的第一项措施。可以要求被检查单位或个人提供有关草原权属文件资料并查阅或复制 -/
def ownershipDocumentMeasure (onInspectionDuty relatesToGrasslandTitle : Bool) : Bool :=
  onInspectionDuty && relatesToGrasslandTitle

theorem unrelatedMaterialsOutsideFirstMeasure (onInspectionDuty : Bool) :
    ownershipDocumentMeasure onInspectionDuty false = false := by
  simp [ownershipDocumentMeasure]

example : ownershipDocumentMeasure true true = true := rfl
example : ownershipDocumentMeasure true false = false := rfl
```

</details>

### [内蒙古自治区草畜平衡和禁牧休牧条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4)

索引公布日 2025-05-29，施行日 2025-07-01。

> 第二十三条　具备种养结合和舍饲养殖条件的半农半牧区，在保证草畜平衡的前提下，可以根据人工饲草料供给情况，适当增加牲畜饲养量。

[第 23 条 · 半农半牧区增加饲养量 · 查看 Lean 形式化](内蒙古自治区草畜平衡和禁牧休牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 半农半牧区增加饲养量。半农半牧区具备种养结合与舍饲条件，并保证草畜平衡时，可根据人工饲草料供给适当增加饲养量。 -/
def mayIncreaseHerd
    (mixedArea cropLivestockIntegration stallFeeding balanced suitableForageSupply : Bool) : Bool :=
  mixedArea && cropLivestockIntegration && stallFeeding && balanced && suitableForageSupply

theorem balanceNeededForIncrease (area integrated stalls supply : Bool) :
    mayIncreaseHerd area integrated stalls false supply = false := by
  simp [mayIncreaseHerd]

example : mayIncreaseHerd true true true true true = true := by decide
example : mayIncreaseHerd true true false true true = false := by decide
example : mayIncreaseHerd true true true true false = false := by decide
```

</details>

> 第二十八条　草原生态保护补助奖励资金应当按照国家和自治区有关规定及时足额向落实草畜平衡、禁牧制度的草原使用者、草原承包经营者发放，任何组织和个人不得截留、挪用。
> 草原生态保护补助奖励资金发放情况应当以嘎查村为单位进行公示。

[第 28 条 · 草原生态保护补助奖励资金 · 查看 Lean 形式化](内蒙古自治区草畜平衡和禁牧休牧条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草原生态保护补助奖励资金。按有关规定向落实制度的草原使用者、草原承包经营者及时足额发放，资金不得截留或挪用，并以嘎查村为单位公示发放情况。 -/
def compliantDistribution
    (regulatedRecipient timely full withheld diverted villageDisclosure : Bool) : Bool :=
  regulatedRecipient && timely && full && !withheld && !diverted && villageDisclosure

theorem diversionFailsDistributionRules (recipient timely full withheld disclosure : Bool) :
    compliantDistribution recipient timely full withheld true disclosure = false := by
  simp [compliantDistribution]

example : compliantDistribution true true true false false true = true := by decide
example : compliantDistribution true true true false false false = false := by decide
example : compliantDistribution true true false false false true = false := by decide
```

</details>

### [内蒙古自治区行政执法监督条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93)

索引公布日 2020-11-26，施行日 2020-11-26。

> 第二十七条　行政执法监督机构可以将行政执法监督工作中的有关情况予以通报，发现行政执法问题突出、造成重大影响的，可以约谈有关行政执法部门的负责人。

[第 27 条 · 监督机构约谈负责人的情形 · 查看 Lean 形式化](内蒙古自治区行政执法监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督机构约谈负责人的情形。行政执法监督机构发现行政执法问题突出、造成重大影响的，可以约谈有关行政执法部门负责人。 -/
def interviewGrounds (prominentProblem majorImpact : Bool) : Bool :=
  prominentProblem && majorImpact

theorem interviewRequiresBothFindings (prominentProblem majorImpact : Bool) :
    interviewGrounds prominentProblem majorImpact = true ↔
      prominentProblem = true ∧ majorImpact = true := by
  cases prominentProblem <;> cases majorImpact <;> decide

example : interviewGrounds true true = true := rfl
example : interviewGrounds true false = false := rfl
example : interviewGrounds false true = false := rfl
```

</details>

> 第三十三条　行政执法行为的撤销，不适用以下情形：
> （一）撤销可能对公民、法人及其他组织或者社会公共利益造成重大损害的；
> （二）法律、法规规定的其他不予撤销的情形。
> 行政执法行为不予撤销的，行政执法部门应当自行采取补救措施或者由有关机关责令采取补救措施。

[第 33 条 · 撤销例外及补救方式 · 查看 Lean 形式化](内蒙古自治区行政执法监督条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤销例外及补救方式。撤销可能造成条文所列重大损害，或者法律法规另有不予撤销规定的，不适用撤销。不予撤销时，应由执法部门自行补救或者由有关机关责令补救。 -/
def revocationExcluded (riskOfListedMajorHarm otherStatutoryException : Prop) : Prop :=
  riskOfListedMajorHarm ∨ otherStatutoryException

def remedialRuleSatisfied (riskOfListedMajorHarm otherStatutoryException
    departmentRemedies authorityOrdersRemedy : Prop) : Prop :=
  revocationExcluded riskOfListedMajorHarm otherStatutoryException →
    departmentRemedies ∨ authorityOrdersRemedy

theorem exceptionRequiresRemedialRoute (majorHarm otherException selfRemedy orderedRemedy : Prop)
    (compliant : remedialRuleSatisfied majorHarm otherException selfRemedy orderedRemedy)
    (exception : majorHarm ∨ otherException) : selfRemedy ∨ orderedRemedy :=
  compliant exception

example : remedialRuleSatisfied True False False True := fun _ => Or.inr trivial
example : remedialRuleSatisfied False True True False := fun _ => Or.inl trivial
example : ¬ remedialRuleSatisfied False True False False := by
  intro compliant
  exact (compliant (Or.inr trivial)).elim id id
```

</details>

### [内蒙古自治区见义勇为人员奖励和保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7)

国家库快照版本 4028abcc61277793016127e0cbed1fa7。

> 第九条　旗县级以上人民政府按照各自权限，对见义勇为人员分别进行奖励：
> （一）嘉奖、记三等功的，由旗县级人民政府批准；
> （二）记二等功的，由盟行政公署、设区的市人民政府批准；
> （三）记一等功、授予见义勇为荣誉称号的，由自治区人民政府批准。

[第 9 条 · 奖励等次的批准权限 · 查看 Lean 形式化](内蒙古自治区见义勇为人员奖励和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励等次的批准权限。旗县级人民政府批准嘉奖和记三等功，盟行政公署或者设区的市人民政府批准记二等功，自治区人民政府批准记一等功和授予荣誉称号。 -/
inductive Award where
  | commendation | thirdClassMerit | secondClassMerit | firstClassMerit | honoraryTitle

inductive ApprovalAuthority where
  | bannerCountyGovernment | leagueOffice | districtedCityGovernment | autonomousRegionGovernment

def canApprove : ApprovalAuthority → Award → Bool
  | .bannerCountyGovernment, .commendation | .bannerCountyGovernment, .thirdClassMerit => true
  | .leagueOffice, .secondClassMerit | .districtedCityGovernment, .secondClassMerit => true
  | .autonomousRegionGovernment, .firstClassMerit
  | .autonomousRegionGovernment, .honoraryTitle => true
  | _, _ => false

theorem regionalApprovalIsForSecondClassMerit (award : Award) :
    (canApprove .leagueOffice award = true ∨
      canApprove .districtedCityGovernment award = true) ↔ award = .secondClassMerit := by
  cases award <;> simp [canApprove]

example : canApprove .leagueOffice .secondClassMerit = true := rfl
example : canApprove .districtedCityGovernment .honoraryTitle = false := rfl
```

</details>

> 第十三条　表彰、奖励见义勇为人员应当公开进行，受表彰、奖励人员要求保密或者有关部门认为应当保密的除外。

[第 13 条 · 公开表彰奖励的例外 · 查看 Lean 形式化](内蒙古自治区见义勇为人员奖励和保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开表彰奖励的例外。表彰和奖励应当公开。本人要求保密或者有关部门认为应当保密时，适用例外。 -/
def mustRecognizePublicly (recipientRequestsConfidentiality agencyFindsConfidentialityNeeded : Bool) :
    Bool :=
  !(recipientRequestsConfidentiality || agencyFindsConfidentialityNeeded)

theorem publicRecognitionRequiresAbsenceOfBothExceptions
    (recipientRequestsConfidentiality agencyFindsConfidentialityNeeded : Bool) :
    mustRecognizePublicly recipientRequestsConfidentiality agencyFindsConfidentialityNeeded = true ↔
      recipientRequestsConfidentiality = false ∧ agencyFindsConfidentialityNeeded = false := by
  cases recipientRequestsConfidentiality <;> cases agencyFindsConfidentialityNeeded <;> decide

example : mustRecognizePublicly false false = true := rfl
example : mustRecognizePublicly true false = false := rfl
example : mustRecognizePublicly false true = false := rfl
```

</details>

### [内蒙古自治区规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第二条　自治区人民政府、设区的市人民政府制定的规章，对违反行政管理秩序的行为设定罚款的，适用本规定。

[第 2 条 · 第二条规定的适用入口 · 查看 Lean 形式化](内蒙古自治区规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条规定的适用入口。自治区人民政府或者设区的市人民政府制定的规章对违反行政管理秩序的行为设定罚款时，满足本条适用入口。第四条另规定排除情形。 -/
inductive RuleMaker where
  | autonomousRegion | districtCity | other
  deriving DecidableEq

def entersScope (maker : RuleMaker) (setsFineForOrderViolation : Bool) : Bool :=
  decide (maker = .autonomousRegion ∨ maker = .districtCity) && setsFineForOrderViolation

theorem districtCityRuleEntersScope : entersScope .districtCity true = true := by decide

example : entersScope .autonomousRegion true = true := by decide
example : entersScope .districtCity false = false := by decide
example : entersScope .other true = false := by decide
```

</details>

> 第三条　尚未制定法律、法规，因行政管理迫切需要依法先以政府规章设定罚款的，设定的罚款数额最高不得超过10万元，且不得超过法律、法规对相似违法行为的罚款数额；涉及公民生命健康安全、金融安全、生态环境保护、历史文化保护、有限自然资源开发利用、矿山企业安全生产且有危害后果的，设定的罚款数额最高不得超过20万元。

[第 3 条 · 第三条设定罚款的数额上限 · 查看 Lean 形式化](内蒙古自治区规章设定罚款限额规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条设定罚款的数额上限。以尚未制定适用法律、法规且因行政管理迫切需要依法先以政府规章设定罚款为前提。一般情形受十万元和已确认相似行为罚款额双重约束。列举领域且有危害后果时，本模型只校验二十万元的绝对上限。金额按整元计。 -/
inductive ListedField where
  | lifeAndHealth | financialSafety | ecologicalProtection | historicalCulture
  | limitedNaturalResources | miningProductionSafety

def absoluteFineCap (listedField : Option ListedField) (harmOccurred : Bool) : Nat :=
  if listedField.isSome && harmOccurred then 200000 else 100000

def withinOrdinaryFineBounds (amount : Nat) (comparableLimit : Option Nat) : Bool :=
  decide (amount ≤ absoluteFineCap none false) &&
    (comparableLimit.map (fun limit => decide (amount ≤ limit))).getD true

theorem ordinaryFineFailsLowerComparableLimit (amount limit : Nat) (h : limit < amount) :
    withinOrdinaryFineBounds amount (some limit) = false := by
  simp [withinOrdinaryFineBounds, Nat.not_le.mpr h]

example : withinOrdinaryFineBounds 100000 (some 100000) = true := by decide
example : withinOrdinaryFineBounds 100000 (some 99999) = false := by decide
example : withinOrdinaryFineBounds 100001 none = false := by decide
example : absoluteFineCap (some .ecologicalProtection) true = 200000 := by decide
example : absoluteFineCap (some .ecologicalProtection) false = 100000 := by decide
example : absoluteFineCap none true = 100000 := by decide
```

</details>

> 第四条　法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。

[第 4 条 · 第四条既有上位罚款的适用排除 · 查看 Lean 形式化](内蒙古自治区规章设定罚款限额规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条既有上位罚款的适用排除。法律、法规已经设定罚款时，规章在其范围内作具体规定的情形排除适用本规定。 -/
def appliesAfterExistingFineException
    (maker : RuleMaker) (setsFineForOrderViolation existingFine detailsWithinExistingScope : Bool) :
    Bool :=
  entersScope maker setsFineForOrderViolation && !(existingFine && detailsWithinExistingScope)

theorem existingFineExcludesOtherwiseInScope (maker : RuleMaker) (setsFine : Bool) :
    appliesAfterExistingFineException maker setsFine true true = false := by
  simp [appliesAfterExistingFineException]

example : appliesAfterExistingFineException .autonomousRegion true true true = false := by decide
example : appliesAfterExistingFineException .districtCity true false false = true := by decide
example : appliesAfterExistingFineException .other true false false = false := by decide
```

</details>

### [内蒙古自治区计量管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a)

索引公布日 2021-11-16，施行日 2021-11-16。

> 第十四条　经营商品或者提供服务按量结算的，应当使用计量器具，保证量值准确，不得估量计费。不具备计量条件并经贸易当事人同意的除外。

[第 14 条 · 按量结算和例外 · 查看 Lean 形式化](内蒙古自治区计量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按量结算和例外。按量结算原则上应使用计量器具、保证量值准确并禁止估量计费，仅在不具备计量条件且贸易当事人同意时适用例外。 -/
def quantitySettlementRequirements (settlesByQuantity canMeasure partiesAgree : Bool) : Bool :=
  settlesByQuantity && !(!canMeasure && partiesAgree)

theorem availableMeasurementPreservesRequirements (partiesAgree : Bool) :
    quantitySettlementRequirements true true partiesAgree = true := by rfl

example : quantitySettlementRequirements true false true = false := by decide
example : quantitySettlementRequirements true false false = true := by decide
```

</details>

> 第二十六条　市场监督管理部门工作人员不得泄露被检查单位或者个人的商业秘密。
> 市场监督管理行政执法人员在检查、抽取样品时必须严格执行国家有关规定，并妥善保管样品。监督检查结束后，除正常损耗和国家另有规定外，抽取的样品应当退还被检查者。

[第 26 条 · 监督检查结束后样品退还 · 查看 Lean 形式化](内蒙古自治区计量管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查结束后样品退还。监督检查结束后应当退还抽取的样品，正常损耗和国家另有规定属于明示例外。 -/
def mustReturnSample (inspectionEnded sampleTaken normalLoss nationalException : Bool) : Bool :=
  (inspectionEnded && sampleTaken) && !(normalLoss || nationalException)

theorem returnWhenInspectionEndedAndSampleTaken (inspectionEnded sampleTaken : Bool) :
    mustReturnSample inspectionEnded sampleTaken false false = (inspectionEnded && sampleTaken) := by
  cases inspectionEnded <;> cases sampleTaken <;> rfl

example : mustReturnSample true true false false = true := by decide
example : mustReturnSample true true true false = false := by decide
example : mustReturnSample true true false true = false := by decide
```

</details>

### [内蒙古自治区边境管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9)

索引公布日 2025-09-30，施行日 2026-01-01。

> 第二十七条　自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府应当采取措施预防传染病、动植物疫情、外来物种入侵以及洪涝、火灾等从陆地国界传入或者在边境传播、蔓延。

[第 27 条 · 洪涝和火灾预防的地方政府职责 · 查看 Lean 形式化](内蒙古自治区边境管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 洪涝和火灾预防的地方政府职责。抽取列明层级政府针对从陆地国界传入或者在边境传播、蔓延的洪涝和火灾的预防职责。 -/
def DisasterPreventionDuty (listedGovernment relevantDisaster entersAtBorder spreadsAtBorder : Bool) : Bool :=
  listedGovernment && relevantDisaster && (entersAtBorder || spreadsAtBorder)

theorem eitherBorderConditionTriggersDuty (entering spreading : Bool)
    (h : entering = true ∨ spreading = true) :
    DisasterPreventionDuty true true entering spreading = true := by
  rcases h with h | h <;> simp [DisasterPreventionDuty, h]

example : DisasterPreventionDuty true true false true = true := by decide
example : DisasterPreventionDuty false true true true = false := by decide
```

</details>

> 第三十七条　本条例规定由公安机关、边境管理部门实施的行政处罚，警告、500元以下的罚款可以由公安（边境）派出所决定，国家有关法律、法规另有规定的除外。

[第 37 条 · 派出所决定行政处罚的权限 · 查看 Lean 形式化](内蒙古自治区边境管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派出所决定行政处罚的权限。条例规定由公安机关或边境管理部门实施的行政处罚中，警告与五百元以下罚款可由派出所决定，国家有关法律、法规另有规定时除外。 -/
inductive AdministrativePenalty where
  | warning
  | fine (yuan : Nat)
  | other

def StationMayDecide (covered nationalException : Bool) (penalty : AdministrativePenalty) : Bool :=
  covered && !nationalException && (match penalty with
    | .warning => true
    | .fine yuan => decide (yuan ≤ 500)
    | .other => false)

theorem nationalExceptionBlocksDelegation (covered : Bool) (penalty : AdministrativePenalty) :
    StationMayDecide covered true penalty = false := by
  simp [StationMayDecide]

example : StationMayDecide true false (.fine 500) = true := by decide
example : StationMayDecide true false (.fine 501) = false := by decide
example : StationMayDecide true true .warning = false := by decide
```

</details>

### [内蒙古自治区道路运输条例](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24)

索引公布日 2022-07-28，施行日 2022-09-01。

> 第十一条　客运经营者、危险货物运输经营者应当分别为旅客、危险货物投保承运人责任险。
> 投保承运人责任险的最低限额由自治区交通运输主管部门会同同级保险业监督管理部门确定；国家有规定的，按国家规定执行。

[第 11 条 · 承运人责任险最低限额 · 查看 Lean 形式化](内蒙古自治区道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承运人责任险最低限额。有国家限额时适用国家限额，其余情形使用自治区有关部门共同确定的限额。 -/
def meetsCarrierInsuranceMinimum (amount regionalMinimum : Nat)
    (nationalMinimum : Option Nat) : Bool :=
  decide (nationalMinimum.getD regionalMinimum ≤ amount)

theorem national_minimum_controls (amount regional national : Nat)
    (h : national ≤ amount) :
    meetsCarrierInsuranceMinimum amount regional (some national) = true := by
  simp [meetsCarrierInsuranceMinimum, h]

example : meetsCarrierInsuranceMinimum 80 100 (some 80) = true := by decide
example : meetsCarrierInsuranceMinimum 80 100 none = false := by decide
```

</details>

> 第十四条　客运经营者提供服务的车辆类型、等级，应当与所售客票相符。

[第 14 条 · 客运车辆与客票的一致性 · 查看 Lean 形式化](内蒙古自治区道路运输条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运车辆与客票的一致性。车辆的类型与等级都须符合客票。 -/
def matchesPassengerTicket (actualKind ticketKind actualGrade ticketGrade : Nat) : Bool :=
  (actualKind == ticketKind) && (actualGrade == ticketGrade)

theorem grade_mismatch_fails (actualKind ticketKind actualGrade ticketGrade : Nat)
    (h : actualGrade ≠ ticketGrade) :
    matchesPassengerTicket actualKind ticketKind actualGrade ticketGrade = false := by
  simp [matchesPassengerTicket, h]

example : matchesPassengerTicket 1 1 2 2 = true := by decide
example : matchesPassengerTicket 1 1 2 3 = false := by decide
```

</details>

### [内蒙古自治区邮政条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第三十三条　《快递业务经营许可证》记载事项发生变化的，经营快递业务的企业应当向作出行政许可决定的邮政管理部门提出申请；邮政管理部门依法办理变更手续。

[第 33 条 · 快递经营许可变更申请 · 查看 Lean 形式化](内蒙古自治区邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快递经营许可变更申请。许可证记载事项变化时，经营快递业务的企业向原许可决定部门提出申请。 -/
def meetsAmendmentFilingRule (itemsChanged filed originalOffice : Bool) : Bool :=
  !itemsChanged || (filed && originalOffice)

theorem otherOfficeDoesNotMeetFilingRule (filed : Bool) :
    meetsAmendmentFilingRule true filed false = false := by
  cases filed <;> decide

example : meetsAmendmentFilingRule true true true = true := by decide
example : meetsAmendmentFilingRule true false true = false := by decide
```

</details>

> 第四十三条　快递企业凭自治区邮政管理部门的有关文件，向公安交通管理部门申请核发快递揽收、投递车辆通行证。凭通行证，快递揽收、投递车辆可以在市区通行、停靠。

[第 43 条 · 快递揽收与投递车辆通行证 · 查看 Lean 形式化](内蒙古自治区邮政条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快递揽收与投递车辆通行证。快递企业凭自治区邮政管理部门文件向公安交通管理部门申请通行证，持证车辆可以在市区通行、停靠。 -/
def qualifiesToApply (courierEnterprise postalDocuments trafficPoliceOffice : Bool) : Bool :=
  courierEnterprise && postalDocuments && trafficPoliceOffice

def urbanTravelAndStoppingAllowed (collectionOrDeliveryVehicle hasPermit : Bool) : Bool :=
  collectionOrDeliveryVehicle && hasPermit

theorem applicationDocumentsDoNotReplacePermit :
    qualifiesToApply true true true = true ∧
      urbanTravelAndStoppingAllowed true false = false := by decide

example : urbanTravelAndStoppingAllowed true true = true := by decide
example : qualifiesToApply true true false = false := by decide
```

</details>

### [内蒙古自治区防沙治沙条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第十六条　各级气象主管机构应当组织对气象干旱和沙尘暴天气进行监测、预报，发现气象干旱或者沙尘暴天气征兆时，应当及时报告当地人民政府。收到报告的人民政府应当采取预防措施，必要时公布灾情预报，并组织林业草原、农牧等有关部门采取应急措施，避免或者减轻风沙危害。

[第 16 条 · 气象征兆报告及地方政府响应 · 查看 Lean 形式化](内蒙古自治区防沙治沙条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象征兆报告及地方政府响应。发现气象干旱或沙尘暴征兆须及时报告。地方政府收到报告须采取预防措施并组织应急措施，必要时公布灾情预报。 -/
def timelyReportRequired (droughtSign sandstormSign : Bool) : Bool :=
  droughtSign || sandstormSign

def governmentResponse (received necessary prevention emergency publication : Bool) : Bool :=
  !received || (prevention && emergency && (!necessary || publication))

theorem responseWithoutPublication (necessary prevention emergency : Bool) :
    governmentResponse true necessary prevention emergency false =
      (prevention && emergency && !necessary) := by
  cases necessary <;> cases prevention <;> cases emergency <;> rfl

example : timelyReportRequired false true = true ∧
    governmentResponse true false true true false = true := by decide

example : governmentResponse true true true true false = false := by decide
```

</details>

> 第四十七条　在沙化土地范围内从事种植、养殖、畜牧、旅游、风电、光伏等生产经营活动，应当采取措施最大程度减轻对荒漠生态系统的不利影响。

[第 47 条 · 沙化土地内生产经营的生态影响 · 查看 Lean 形式化](内蒙古自治区防沙治沙条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沙化土地内生产经营的生态影响。在沙化土地范围内开展种植、养殖、畜牧、旅游、风电、光伏等生产经营活动，应采取措施最大程度减轻对荒漠生态系统的不利影响。 -/
def mitigationSatisfied (sandyLand business measures maximalMitigation : Bool) : Bool :=
  !(sandyLand && business) || (measures && maximalMitigation)

theorem insufficientMitigationFails :
    mitigationSatisfied true true true false = false := rfl

example : mitigationSatisfied true true true true = true := by decide

example : mitigationSatisfied true true false true = false := by decide

example : mitigationSatisfied false true false false = true := by decide
```

</details>

### [内蒙古自治区防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6)

索引公布日 2012-09-22。

> 第二十二条　发生地震谣言，扰乱社会正常秩序时，旗县级以上人民政府地震工作主管部门或者机构应当采取措施，迅速予以澄清，新闻等有关部门应当给予配合、协助。

[第 22 条 · 地震谣言扰乱秩序 · 查看 Lean 形式化](内蒙古自治区防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地震谣言扰乱秩序。发生地震谣言且扰乱社会正常秩序时启动迅速澄清和协助义务 -/
def clarificationRequired (earthquakeRumor disruptsNormalOrder : Bool) : Bool :=
  earthquakeRumor && disruptsNormalOrder

theorem rumorDisruptingOrder (r d : Bool) (hr : r = true) (hd : d = true) :
    clarificationRequired r d = true := by
  simp [clarificationRequired, hr, hd]

example : clarificationRequired true true = true := by decide
example : clarificationRequired true false = false := by decide
```

</details>

> 第二十九条　建设工程抗震设防要求应当纳入基本建设管理程序，旗县级以上人民政府发展和改革、住房和城乡建设、交通、水利、城乡规划等有关部门，应当将地震工作主管部门或者机构按规定提供的抗震设防要求审核意见书作为建设工程可行性论证、项目选址或者项目申请的必备内容。
> 对没有抗震设防要求审核意见书或者抗震设防要求的建设工程项目，有关部门不予批准。

[第 29 条 · 建设工程审批 · 查看 Lean 形式化](内蒙古自治区防震减灾条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程审批。缺少抗震设防要求审核意见书或者抗震设防要求时不予批准 -/
def refusalRequired (hasReviewOpinion hasSeismicRequirements : Bool) : Bool :=
  !hasReviewOpinion || !hasSeismicRequirements

theorem missingSeismicPrerequisite (o s : Bool) (h : o = false ∨ s = false) :
    refusalRequired o s = true := by
  rcases h with ho | hs
  · simp [refusalRequired, ho]
  · simp [refusalRequired, hs]

example : refusalRequired true false = true := by decide
example : refusalRequired false true = true := by decide
example : refusalRequired true true = false := by decide
```

</details>

### [内蒙古自治区非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f)

索引公布日 2017-05-26，施行日 2017-07-01。

> 第三十二条　非物质文化遗产调查，应当真实、准确、全面记录非物质文化遗产信息，收集属于非物质文化遗产组成部分的代表性实物；对调查中所取得的资料和实物，进行科学规范的整理，妥善保存，防止损毁、流失。

[第 32 条 · 非物质文化遗产调查 · 查看 Lean 形式化](内蒙古自治区非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产调查。调查信息须真实、准确、全面，收集代表性实物，并规范整理和妥善保存取得的资料和实物。 -/
def surveyComplies
    (truthful accurate complete collected organized preserved : Bool) : Bool :=
  truthful && accurate && complete && collected && organized && preserved

theorem incomplete_record_precludes_survey_compliance
    (truthful accurate collected organized preserved : Bool) :
    surveyComplies truthful accurate false collected organized preserved = false := by
  simp [surveyComplies]

example : surveyComplies true true true true true true = true := by decide
example : surveyComplies true true true true true false = false := by decide
```

</details>

> 第四十六条　非物质文化遗产学术研究机构、保护工作机构，图书馆、文化馆、博物馆、科技馆、美术馆、档案馆、青少年活动中心、工人文化宫、社区文化活动中心、苏木乡镇文化站、嘎查村文化室等公共文化机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位，应当根据各自业务范围，有计划地开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示。

[第 46 条 · 非物质文化遗产有关机构的保护工作 · 查看 Lean 形式化](内蒙古自治区非物质文化遗产保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产有关机构的保护工作。研究、保护工作机构和公共文化机构，以及使用财政性资金举办的文艺表演团体或演出场所经营单位，应在业务范围内有计划地开展条文所列工作。 -/
def heritageWorkDuty
    (researchOrProtection publicCulture performanceOrVenue fiscallyFunded : Bool) : Bool :=
  researchOrProtection || publicCulture || (performanceOrVenue && fiscallyFunded)

theorem fiscal_funding_controls_performance_entity_coverage (fiscallyFunded : Bool) :
    heritageWorkDuty false false true fiscallyFunded = fiscallyFunded := by
  rfl

example : heritageWorkDuty false true false false = true := by decide
example : heritageWorkDuty false false true false = false := by decide
```

</details>

### [内蒙古自治区革命文物保护利用条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第二十三条　不可移动革命文物应当按照下列产权归属情况明确保护管理责任人:
> （一）国家所有的，其使用人为保护管理责任人;
> （二）集体或者个人所有的，其所有人为保护管理责任人;
> （三）权属不明确的，由所在地旗县级人民政府指定保护管理责任人。

[第 23 条 · 不可移动革命文物的保护管理责任 · 查看 Lean 形式化](内蒙古自治区革命文物保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动革命文物的保护管理责任。按产权归属确定责任人的来源 -/
inductive Ownership where
  | state | collective | individual | unclear

inductive Responsibility where
  | user | owner | localCountyDesignation
  deriving DecidableEq

def protectionResponsibility : Ownership → Responsibility
  | .state => .user
  | .collective | .individual => .owner
  | .unclear => .localCountyDesignation

theorem unclearOwnershipRequiresDesignation (ownership : Ownership)
    (h : protectionResponsibility ownership = .localCountyDesignation) :
    ownership = .unclear := by
  cases ownership <;> simp [protectionResponsibility] at h ⊢

example : protectionResponsibility .unclear = .localCountyDesignation := by decide
example : protectionResponsibility .state ≠ .owner := by decide
```

</details>

> 第三十二条　不可移动革命文物实施原址保护，任何组织或者个人不得擅自迁移、拆除。无法实施原址保护，必须迁移异地保护或者拆除的，应当经批准后方可实施。
> 建设工程选址应当避开不可移动革命文物；因特殊情况不能避开的，建设单位应当事先确定保护措施，对核定为文物保护单位的不可移动革命文物根据级别报请相应的文物行政部门批准，未经批准的，不得开工建设。
> 重要事件和重大战斗遗址、遗迹，不得迁移，具有重要影响的烈士事迹发生地等，不得变更。

[第 32 条 · 建设工程选址的不可移动革命文物保护 · 查看 Lean 形式化](内蒙古自治区革命文物保护利用条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程选址的不可移动革命文物保护。特殊情况下无法避开时须事先确定保护措施，属于文物保护单位的还须取得按级别确定的主管部门批准 -/
def meetsSiteProtection (avoids specialCase measures protectedUnit approved : Bool) : Bool :=
  avoids || (specialCase && measures && (!protectedUnit || approved))

theorem unapprovedProtectedSiteBlocksStart (specialCase measures : Bool) :
    meetsSiteProtection false specialCase measures true false = false := by
  cases specialCase <;> cases measures <;> decide

example : meetsSiteProtection false true true true true = true := by decide
example : meetsSiteProtection false true true false false = true := by decide
example : meetsSiteProtection false true false true true = false := by decide
```

</details>

### [内蒙古自治区预算审查监督条例](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8)

索引公布日 2019-01-02，施行日 2019-03-01。

> 第七条　旗县级以上人民代表大会财政经济委员会、未设立人民代表大会财政经济委员会的人民代表大会常务委员会对本级及部门预算草案初步方案、本级预算调整方案、本级及部门决算草案初步审查中依法提出的需要调整及处理事项，政府财政及相关预算部门应当予以调整及处理，并及时报告调整及处理结果。

[第 7 条 · 初步审查事项的调整处理和报告 · 查看 Lean 形式化](内蒙古自治区预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初步审查事项的调整处理和报告。旗县级以上依法初审提出需调整处理事项后，政府财政及相关预算部门须调整处理并及时报告结果。 -/
def reviewResponse (countyOrAbove lawfulRequest adjustedHandled timelyReport : Bool) : Bool :=
  !(countyOrAbove && lawfulRequest) || (adjustedHandled && timelyReport)

theorem reportRequiredAfterReview (adjustedHandled : Bool) :
    reviewResponse true true adjustedHandled false = false := by
  cases adjustedHandled <;> decide

example : reviewResponse true true true true = true := by decide
example : reviewResponse true true true false = false := by decide
example : reviewResponse true false false false = true := by decide
```

</details>

> 第三十六条　各级人民政府未经法定程序作出的预算调整决定，本级人民代表大会、本级人民代表大会常务委员会或者上级人民政府应当责令其改变或者撤销。

[第 36 条 · 违法程序预算调整决定的纠正 · 查看 Lean 形式化](内蒙古自治区预算审查监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法程序预算调整决定的纠正。未经法定程序的政府预算调整决定由本级人民代表大会、本级人大常委会或者上级人民政府责令改变或者撤销。 -/
def budgetCorrection (statutoryProcedure sameCongress sameStandingCommittee superiorGovernment : Bool) : Bool :=
  statutoryProcedure || sameCongress || sameStandingCommittee || superiorGovernment

theorem correctionOrderRequired : budgetCorrection false false false false = false := by decide

example : budgetCorrection false false true false = true := by decide
example : budgetCorrection false false false true = true := by decide
example : budgetCorrection false false false false = false := by decide
```

</details>

### [内蒙古自治区预算绩效管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764)

索引公布日 2024-09-27，施行日 2024-11-01。

> 第十三条　旗县级以上人民政府财政部门应当加强新增重大政策和项目预算审核，必要时可以组织第三方机构独立开展绩效评估，审核和评估结果作为预算安排的重要参考依据。

[第 13 条 · 新增重大政策和项目预算 · 查看 Lean 形式化](内蒙古自治区预算绩效管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增重大政策和项目预算。旗县级以上财政部门对新增重大事项强化审核，必要时可组织第三方独立评估。 -/
def requiresEnhancedReview (eligibleAuthority newItem major : Bool) : Bool :=
  eligibleAuthority && newItem && major

def mayCommissionIndependentAssessment
    (eligibleAuthority newItem major necessary : Bool) : Bool :=
  requiresEnhancedReview eligibleAuthority newItem major && necessary

theorem reviewStillRequiredWithoutThirdParty :
    requiresEnhancedReview true true true = true ∧
    mayCommissionIndependentAssessment true true true false = false := by decide

example : mayCommissionIndependentAssessment true true true true = true := by decide
example : mayCommissionIndependentAssessment true false true true = false := by decide
```

</details>

> 第二十三条　旗县级以上人民政府财政部门对于绩效运行重点监控中发现的问题和风险进行研判，存在严重问题的政策、项目应当暂缓或者停止预算拨款，督促及时整改落实。

[第 23 条 · 绩效运行重点监控 · 查看 Lean 形式化](内蒙古自治区预算绩效管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绩效运行重点监控。重点监控发现严重问题的政策或项目应暂缓或停止拨款。 -/
inductive FundingStep where
  | continuePayment | deferPayment | stopPayment
  deriving DecidableEq

def fundingStepMeetsRestriction
    (foundInPriorityMonitoring serious : Bool) (step : FundingStep) : Bool :=
  if foundInPriorityMonitoring && serious then
    decide (step = .deferPayment ∨ step = .stopPayment)
  else true

theorem seriousFindingBarsContinuedFunding :
    fundingStepMeetsRestriction true true .deferPayment = true ∧
    fundingStepMeetsRestriction true true .continuePayment = false := by decide

example : fundingStepMeetsRestriction true true .stopPayment = true := by decide
example : fundingStepMeetsRestriction true false .continuePayment = true := by decide
```

</details>

### [内蒙古自治区预防和查处窃电行为条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6)

国家库快照版本 4028abcc6127779301612846ab3005c6。

> 第六条　旗县级以上人民政府电力行政管理部门，负责本行政区域内的供用电监督管理工作。
> 公安、工商行政管理、质量技术监督等部门按照各自职责，依法维护供用电秩序，保护供电企业和电力用户的合法权益。

[第 6 条 · 本行政区域内的供用电监督管理 · 查看 Lean 形式化](内蒙古自治区预防和查处窃电行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本行政区域内的供用电监督管理。将旗县级以上政府电力行政管理部门的职责限定为本行政区域内。 -/
def electricitySupervisionApplies (countyLevelOrAbove withinTerritory : Bool) : Bool :=
  countyLevelOrAbove && withinTerritory

theorem electricitySupervisionRequiresRankAndTerritory
    (countyLevelOrAbove withinTerritory : Bool) :
    electricitySupervisionApplies countyLevelOrAbove withinTerritory = true ↔
      countyLevelOrAbove = true ∧ withinTerritory = true := by
  cases countyLevelOrAbove <;> cases withinTerritory <;> decide

example : electricitySupervisionApplies true true = true := by decide
example : electricitySupervisionApplies true false = false := by decide
```

</details>

> 第十二条　用电安全检查人员在检查中发现用户有窃电行为或者有窃电嫌疑的，由供电企业提请电力行政管理部门调查处理或者向公安机关报案。
> 用电安全检查人员对于现场发现的窃电行为，应当制止，保存证据，并制作用电安全检查笔录。

[第 12 条 · 检查发现窃电或者窃电嫌疑后的报请处理 · 查看 Lean 形式化](内蒙古自治区预防和查处窃电行为条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查发现窃电或者窃电嫌疑后的报请处理。发现行为或者嫌疑时，供电企业提请电力行政管理部门调查处理或者向公安机关报案。 -/
def referralRequired (theftFound suspicionFound : Bool) : Bool :=
  theftFound || suspicionFound

theorem findingOrSuspicionTriggersReferral (theftFound suspicionFound : Bool) :
    referralRequired theftFound suspicionFound = true ↔
      theftFound = true ∨ suspicionFound = true := by
  cases theftFound <;> cases suspicionFound <;> decide

example : referralRequired false true = true := by decide
example : referralRequired false false = false := by decide
```

</details>

### [内蒙古自治区额济纳胡杨林保护条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061)

索引公布日 2020-06-11，施行日 2020-09-01。

> 第三十八条　进入胡杨林游览区的车辆等交通工具，应当按照规定的线路行驶，在规定的地点停泊。

[第 38 条 · 进入胡杨林游览区的交通工具 · 查看 Lean 形式化](内蒙古自治区额济纳胡杨林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入胡杨林游览区的交通工具。车辆应沿规定路线行驶并在规定地点停泊 -/
def compliesWithTouringRules (usesDesignatedRoute parksAtDesignatedPlace : Bool) : Bool :=
  usesDesignatedRoute && parksAtDesignatedPlace

theorem incorrectParkingFails (route : Bool) :
    compliesWithTouringRules route false = false := by
  cases route <;> decide

example : compliesWithTouringRules true true = true := by decide
example : compliesWithTouringRules false true = false := by decide
```

</details>

> 第四十条　违反本条例规定，损毁胡杨树根、树桩，过度修枝的，依法赔偿损失，由额济纳旗人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍至三倍的树木，可以处毁坏林木价值一倍至五倍的罚款；拒不补种树木或者补种不符合国家有关规定的，依照《中华人民共和国森林法》有关规定执行。

[第 40 条 · 损毁树根、树桩或过度修枝后的补种数量 · 查看 Lean 形式化](内蒙古自治区额济纳胡杨林保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损毁树根、树桩或过度修枝后的补种数量。补种树木为毁坏株数的一至三倍 -/
def replacementCountAllowed (destroyed replanted : Nat) : Prop :=
  destroyed ≤ replanted ∧ replanted ≤ 3 * destroyed

theorem replacementAtLeastDamage (destroyed replanted : Nat)
    (h : replacementCountAllowed destroyed replanted) : destroyed ≤ replanted :=
  h.1

example : replacementCountAllowed 3 9 := by
  unfold replacementCountAllowed
  decide
example : ¬ replacementCountAllowed 3 10 := by
  unfold replacementCountAllowed
  decide
```

</details>

### [内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb)

索引公布日 2023-11-30，施行日 2024-03-01。

> 第十四条　食品小作坊、小餐饮店和小食杂店应当依法取得营业执照，经旗县级人民政府食品安全监督管理部门登记后，方可从事食品生产经营。但是，销售食用农产品和仅销售预包装食品的，不需要登记。仅销售预包装食品的，应当报旗县级人民政府食品安全监督管理部门备案。
> 食品摊贩实行备案管理。

[第 14 条 · 前三类主体的登记及备案 · 查看 Lean 形式化](内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前三类主体的登记及备案。区分销售食用农产品、仅销售预包装食品及须登记的其他经营 -/
inductive FoodActivity where
  | edibleFarmProduct | onlyPrepackaged | other
  deriving DecidableEq

def foodBusinessMayOperate (activity : FoodActivity)
    (license registration filing : Bool) : Bool :=
  license && (match activity with
  | .edibleFarmProduct => true
  | .onlyPrepackaged => filing
  | .other => registration)

theorem prepackagedFiling (license filing : Bool) :
    foodBusinessMayOperate .onlyPrepackaged license false filing = (license && filing) := rfl

example : foodBusinessMayOperate .onlyPrepackaged true false true = true := rfl
example : foodBusinessMayOperate .onlyPrepackaged true true false = false := rfl
```

</details>

> 第五十三条　小餐饮店、小食杂店和食品摊贩履行了本条例规定的进货查验等义务，有充分证据证明其不知道所采购的食品不符合食品安全标准，并能如实说明其进货来源的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品；造成人身、财产或者其他损害的，依法承担赔偿责任。

[第 53 条 · 小餐饮店、小食杂店和食品摊贩的免责及没收 · 查看 Lean 形式化](内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小餐饮店、小食杂店和食品摊贩的免责及没收。在采购食品不合格的前提下检查查验等义务、证据及来源说明 -/
def foodViolationOutcome (noncompliant duties evidence truthfulSource : Bool) : Bool × Bool :=
  (noncompliant && duties && evidence && truthfulSource, noncompliant)

theorem confiscationDespiteExemption (noncompliant duties evidence truthfulSource : Bool)
    (h : (foodViolationOutcome noncompliant duties evidence truthfulSource).1 = true) :
    (foodViolationOutcome noncompliant duties evidence truthfulSource).2 = true := by
  cases noncompliant <;> simp_all [foodViolationOutcome]

example : foodViolationOutcome true true true true = (true, true) := rfl
example : foodViolationOutcome true true false true = (false, true) := rfl
```

</details>

### [内蒙古自治区饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559)

索引公布日 2026-09-19，施行日 2026-10-01。

> 第十条　自治区落实饮用水水源保护区制度。饮用水水源保护区分为一级保护区和二级保护区；必要时，可以在饮用水水源保护区外围划定一定区域作为准保护区。
> 饮用水水源保护区，是指为了保护集中供水的地表水水源和地下水水源安全而划定的予以特殊保护、防止污染和破坏的水域以及相关陆域。

[第 10 条 · 准保护区划定 · 查看 Lean 形式化](内蒙古自治区饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准保护区划定。将是否必要及拟划区域是否在保护区外围作为划定条件。 -/
def mayDesignateQuasiZone (necessary outside : Bool) : Bool :=
  necessary && outside

theorem noQuasiZoneInside (necessary : Bool) :
    mayDesignateQuasiZone necessary false = false := by
  cases necessary <;> rfl

example : mayDesignateQuasiZone true true = true := by decide
example : mayDesignateQuasiZone false true = false := by decide
```

</details>

> 第二十三条　旗县级以上人民政府应当加强饮用水应急水源或者备用水源的建设与保护，发生水源污染等事件导致饮用水供应中断时，应当及时启用饮用水应急水源或者备用水源，保障城乡居民饮用水供应。
> 饮用水应急水源或者备用水源管理单位应当维护供水设施，发生突发事件时，保障饮用水应急水源或者备用水源正常启用。

[第 23 条 · 饮用水供应中断的应急启用 · 查看 Lean 形式化](内蒙古自治区饮用水水源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水供应中断的应急启用。旗县级以上人民政府在水源污染等事件造成饮用水供应中断时及时启用应急或备用水源。 -/
def activationRequired (countyOrAbove eventCausedInterruption supplyInterrupted : Bool) : Bool :=
  countyOrAbove && eventCausedInterruption && supplyInterrupted

theorem noActivationTriggerWithoutInterruption (countyOrAbove eventCausedInterruption : Bool) :
    activationRequired countyOrAbove eventCausedInterruption false = false := by
  cases countyOrAbove <;> cases eventCausedInterruption <;> rfl

example : activationRequired true true true = true := by decide
example : activationRequired true false true = false := by decide
```

</details>

### [内蒙古自治区高速公路条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275)

索引公布日 2025-07-24，施行日 2025-09-15。

> 第二十二条　因进行养护作业，需要对高速公路双向全幅封闭、单向全幅封闭借用对向车道分流车辆或者占用单向一个车道作业的路段在两公里以上且作业期限超过三十日的，养护作业单位应当将养护施工组织方案和高速公路保畅方案报自治区人民政府交通运输主管部门、公安机关交通管理部门，由公安机关交通管理部门、交通运输主管部门及养护作业单位共同制定疏导方案。

[第 22 条 · 养护报送的占用单向一个车道情形 · 查看 Lean 形式化](内蒙古自治区高速公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护报送的占用单向一个车道情形。路段至少两公里且作业超过三十日触发报送两项方案 -/
def oneLaneReporting (meters days : Nat) : Prop :=
  2000 ≤ meters ∧ 30 < days

theorem oneLaneReports (meters days : Nat)
    (distance : 2000 ≤ meters) (duration : 30 < days) : oneLaneReporting meters days :=
  ⟨distance, duration⟩

example : oneLaneReporting 2000 31 := by unfold oneLaneReporting; decide
example : ¬ oneLaneReporting 2000 30 := by unfold oneLaneReporting; decide
example : ¬ oneLaneReporting 1999 31 := by unfold oneLaneReporting; decide
```

</details>

> 第四十三条　高速公路经营者对依法应当交纳而拒交、逃交、少交车辆通行费的车辆，有权拒绝其通行，并要求其补交应交纳的车辆通行费；对里程难以确定的车辆，高速公路经营者可以要求其按照待交费收费站与经营网内最远站点间收费里程补交车辆通行费。对拒不补交车辆通行费而故意堵塞收费道口，影响交通秩序的车辆，由公安机关依法处理。
> 对两次以上拒交、逃交车辆通行费的车辆，盟行政公署、设区的市以上人民政府交通运输主管部门应当进行诚信记录，并可以向社会公布。

[第 43 条 · 拒交或逃交通行费的诚信记录 · 查看 Lean 形式化](内蒙古自治区高速公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒交或逃交通行费的诚信记录。拒交与逃交累计达到两次时应做诚信记录 -/
def requiresTollIntegrityRecord (refusals evasions : Nat) : Prop :=
  2 ≤ refusals + evasions

theorem twoIncidentsRequireRecord (refusals evasions : Nat)
    (total : refusals + evasions = 2) : requiresTollIntegrityRecord refusals evasions := by
  unfold requiresTollIntegrityRecord
  exact total ▸ Nat.le_refl 2

example : requiresTollIntegrityRecord 1 1 := by unfold requiresTollIntegrityRecord; decide
example : ¬ requiresTollIntegrityRecord 0 1 := by unfold requiresTollIntegrityRecord; decide
```

</details>

### [内蒙古自治区黑土地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a)

索引公布日 2024-09-27，施行日 2024-12-01。

> 第二十七条　农业投入品生产者、经营者和使用者应当依法对农药、肥料、农用薄膜等农业投入品的包装物、废弃物进行回收以及资源化利用或者无害化处理，不得随意丢弃，防止黑土地污染。
> 旗县级人民政府应当采取措施，支持农药、肥料、农用薄膜等农业投入品包装物、废弃物的回收以及资源化利用或者无害化处理。

[第 27 条 · 第一款回收及处理 · 查看 Lean 形式化](内蒙古自治区黑土地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款回收及处理。适格主体应依法回收，并资源化利用或无害化处理，且不得随意丢弃。 -/
def packagingCompliant (recovered reused harmlesslyTreated discarded : Bool) : Bool :=
  recovered && (reused || harmlesslyTreated) && !discarded

theorem discardingDefeatsCompliance (recovered reused harmlesslyTreated : Bool) :
    packagingCompliant recovered reused harmlesslyTreated true = false := by
  cases recovered <;> cases reused <;> cases harmlesslyTreated <;> decide

example : packagingCompliant true false true false = true := by decide
example : packagingCompliant true false true true = false := by decide
example : packagingCompliant false true false false = false := by decide
```

</details>

> 第四十一条　旗县级以上人民政府自然资源、农牧、水行政等有关部门按照职责，依法对黑土地保护和质量建设情况联合开展监督检查。
> 旗县级以上人民政府自然资源主管部门应当会同农牧、水行政、公安机关、交通运输、市场监督管理、民政等部门按照国家要求建立健全保护黑土地资源监督管理制度，提高对盗挖、滥挖、非法买卖黑土和其他破坏黑土地资源、生态环境行为的综合治理能力。

[第 41 条 · 第一款联合监督检查 · 查看 Lean 形式化](内蒙古自治区黑土地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款联合监督检查。对旗县级以上自然资源、农牧、水行政等有关部门，且任务依职责涵盖黑土地保护或质量建设，标记联合监督检查的适用范围。 -/
def jointInspectionApplies (countyOrAbove competentDepartment withinDuties
    blackSoilProtection qualityDevelopment : Bool) : Bool :=
  countyOrAbove && competentDepartment && withinDuties &&
    (blackSoilProtection || qualityDevelopment)

theorem noCoveredSubject (countyOrAbove competentDepartment withinDuties : Bool) :
    jointInspectionApplies countyOrAbove competentDepartment withinDuties false false =
      false := by
  cases countyOrAbove <;> cases competentDepartment <;> cases withinDuties <;> decide

example : jointInspectionApplies true true true false true = true := by decide
example : jointInspectionApplies true true false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [内蒙古自治区专利促进与保护条例](原文/内蒙古自治区专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范002.lean#L678) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范002.lean#L682) · [第 7 条 · 义务](行为规范002.lean#L686) · [第 8 条 · 义务](行为规范002.lean#L690) · [第 9 条 · 义务](行为规范002.lean#L694) · [第 10 条 · 义务](行为规范002.lean#L698) · [第 11 条 · 义务](行为规范002.lean#L702) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 13 条 · 义务](行为规范002.lean#L706) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 义务](行为规范002.lean#L710) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 义务](行为规范002.lean#L714) · [第 18 条 · 义务](行为规范002.lean#L718) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 并列四项任务](条文补录1101.lean#L13) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 并列两项任务](条文补录1101.lean#L26) · [第 24 条 · 义务](行为规范002.lean#L722) · [第 25 条 · 普遍禁止](条文补录701.lean#L14) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 并列义务](条文补录401.lean#L15) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 29 条 · 义务](行为规范002.lean#L726) · [第 30 条 · 义务](行为规范002.lean#L730) · [第 31 条 · 期限余量](数值规则.lean#L11) · [第 32 条 · 义务](行为规范002.lean#L734) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 34 条 · 指定主体实际经办的核对](条文补录14810.lean#L10) · [35](内蒙古自治区专利促进与保护条例.lean#L11) · [第 36 条 · 清单许可适用](条文补录2001.lean#L13) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 义务](行为规范002.lean#L738) · [第 39 条 · 义务](行为规范002.lean#L742) · [第 40 条 · 义务](行为规范002.lean#L746) · [第 41 条 · 列举情形之一](条文补录301.lean#L14) · [第 42 条 · 义务](行为规范002.lean#L750) · [第 43 条 · 义务](行为规范002.lean#L754) · [第 44 条 · 义务](行为规范002.lean#L758) · [第 45 条 · 鼓励事项](条文补录1501.lean#L12) · [46](内蒙古自治区专利促进与保护条例.lean#L28) · [第 47 条 · 罚款区间](条文补录001.lean#L14) · [第 48 条 · 罚款区间](条文补录001.lean#L27) · [第 49 条 · 罚款区间](条文补录001.lean#L40) · [第 50 条 · 罚款区间](条文补录001.lean#L53) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 52 条 · 何时开始施行](条文补录001.lean#L66) |
| [内蒙古自治区中医药条例](原文/内蒙古自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d) | 58 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 义务](行为规范001.lean#L24) · [12](内蒙古自治区中医药条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L28) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L36) · [第 18 条 · 义务](行为规范001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L44) · [第 20 条 · 鼓励事项](条文补录1501.lean#L26) · [21](内蒙古自治区中医药条例.lean#L30) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 23 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [第 24 条 · 义务](行为规范001.lean#L48) · [第 25 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L52) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 30 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L7) · [第 31 条 · 鼓励事项](条文补录1501.lean#L40) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L56) · [第 34 条 · 分项核对（中药饮片再加工的处方条件）](条文补录46401.lean#L7) · [第 35 条 · 义务](行为规范001.lean#L60) · [第 36 条 · 义务](行为规范001.lean#L64) · [第 37 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 38 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 39 条 · 内蒙古中药制剂管理的患者委托排除项](条文补录46101.lean#L7) · [第 40 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 43 条 · 义务](行为规范001.lean#L68) · [第 44 条 · 义务](行为规范001.lean#L72) · [第 45 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 46 条 · 义务](行为规范001.lean#L76) · [第 47 条 · 义务](行为规范001.lean#L80) · [第 48 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 50 条 · 可选办理方式](条文补录3101.lean#L12) · [第 51 条 · 规定要求核对](条文补录1401.lean#L26) · [第 52 条 · 义务](行为规范001.lean#L84) · [第 53 条 · 义务](行为规范001.lean#L88) · [第 54 条 · 义务](行为规范001.lean#L92) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 56 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 58 条 · 何时开始施行](条文补录14401.lean#L14) |
| [内蒙古自治区中小企业促进条例](原文/内蒙古自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L99) · [第 4 条 · 义务](行为规范001.lean#L103) · [5](内蒙古自治区中小企业促进条例.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L107) · [第 8 条 · 义务](行为规范001.lean#L111) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 12 条 · 主体许可行为](条文补录901.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L115) · [第 14 条 · 义务](行为规范001.lean#L119) · [第 15 条 · 义务](行为规范001.lean#L123) · [第 16 条 · 义务](行为规范001.lean#L127) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 义务](行为规范001.lean#L131) · [第 23 条 · 义务](行为规范001.lean#L135) · [第 24 条 · 义务](行为规范001.lean#L139) · [第 25 条 · 支持事项](条文补录1501.lean#L68) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 27 条 · 义务](行为规范001.lean#L143) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 义务](行为规范001.lean#L147) · [第 30 条 · 义务](行为规范001.lean#L151) · [第 31 条 · 义务](行为规范001.lean#L155) · [第 32 条 · 鼓励事项](条文补录1501.lean#L96) · [第 33 条 · 义务](行为规范001.lean#L159) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 35 条 · 义务](行为规范001.lean#L167) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 37 条 · 义务](行为规范001.lean#L171) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 39 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 40 条 · 义务](行为规范001.lean#L175) · [第 41 条 · 义务](行为规范001.lean#L179) · [第 42 条 · 义务](行为规范001.lean#L183) · [第 43 条 · 义务](行为规范001.lean#L187) · [第 44 条 · 义务](行为规范001.lean#L191) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 46 条 · 义务](行为规范001.lean#L195) · [第 47 条 · 义务](行为规范001.lean#L199) · [第 48 条 · 义务与禁止](条文补录601.lean#L14) · [第 49 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 50 条 · 主体权利行使](条文补录901.lean#L38) · [第 51 条 · 条件义务](条文补录401.lean#L28) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 53 条 · 义务](行为规范001.lean#L203) · [54](内蒙古自治区中小企业促进条例.lean#L26) · [第 55 条 · 义务](行为规范001.lean#L207) · [第 56 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 57 条 · 何时开始施行](条文补录14201.lean#L14) |
| [内蒙古自治区义务植树条例](原文/内蒙古自治区义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 年满周岁](条文补录101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L214) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 办理依据核对](条文补录3801.lean#L26) · [第 9 条 · 直接负责事项](条文补录801.lean#L71) · [第 10 条 · 登记备案要求](条文补录2401.lean#L11) · [11](内蒙古自治区义务植树条例.lean#L11) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 13 条 · 义务](行为规范001.lean#L218) · [第 14 条 · 各级职责](条文补录701.lean#L27) · [15](内蒙古自治区义务植树条例.lean#L26) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 何时开始施行](条文补录14201.lean#L28) |
| [内蒙古自治区乌兰牧骑条例](原文/内蒙古自治区乌兰牧骑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L24) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [5](内蒙古自治区乌兰牧骑条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L225) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 9 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [11](内蒙古自治区乌兰牧骑条例.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L229) · [第 13 条 · 义务](行为规范001.lean#L233) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L237) · [第 16 条 · 义务](行为规范001.lean#L241) · [第 17 条 · 并列三项任务](条文补录1101.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L245) · [第 19 条 · 直接负责事项](条文补录801.lean#L101) · [第 20 条 · 义务](行为规范001.lean#L249) · [第 21 条 · 义务](行为规范001.lean#L253) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 24 条 · 普遍禁止](条文补录701.lean#L40) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 何时开始施行](条文补录14201.lean#L42) |
| [内蒙古自治区乌海市及周边地区大气污染防治条例](原文/内蒙古自治区乌海市及周边地区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范002.lean#L765) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 义务](行为规范002.lean#L769) · [第 9 条 · 标准规范核对](条文补录1401.lean#L39) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 12 条 · 义务](行为规范002.lean#L773) · [第 13 条 · 鼓励事项](条文补录1501.lean#L110) · [第 14 条 · 及时办理](条文补录1201.lean#L26) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 16 条 · 义务](行为规范002.lean#L777) · [17](内蒙古自治区乌海市及周边地区大气污染防治条例.lean#L11) · [第 18 条 · 明示途径核对](条文补录2701.lean#L25) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 20 条 · 义务](行为规范002.lean#L781) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 25 条 · 鼓励事项](条文补录1501.lean#L138) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [28](内蒙古自治区乌海市及周边地区大气污染防治条例.lean#L30) · [第 29 条 · 义务](行为规范002.lean#L785) · [第 30 条 · 义务](行为规范002.lean#L789) · [第 31 条 · 义务](行为规范002.lean#L793) · [第 32 条 · 义务](行为规范002.lean#L797) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L25) · [第 35 条 · 罚款区间](条文补录001.lean#L79) · [第 36 条 · 罚款区间](条文补录001.lean#L92) · [第 37 条 · 罚款区间](条文补录001.lean#L107) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [内蒙古自治区人口与计划生育条例](原文/内蒙古自治区人口与计划生育条例.md) | [法源](https://wjw.nmg.gov.cn/ztlm/dqzt/fzjs/flfg/dfflfg/202606/t20260602_2911192.html) | 42 | [第 1 条 · 地方制定条款中的本地实际](条文补录48101.lean#L45) · [第 2 条 · 遵守执行核对](条文补录48101.lean#L73) · [第 3 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L98) · [第 4 条 · 结合关系核对](条文补录48101.lean#L128) · [第 5 条 · 直接负责事项](条文补录48101.lean#L151) · [第 6 条 · 地方分句所列主体与事项类别](条文补录48101.lean#L173) · [第 7 条 · 明示办理依据和办理记录](条文补录48101.lean#L205) · [第 8 条 · 明列依据与办理记录核对](条文补录48101.lean#L232) · [第 9 条 · 纳入或列入事项](条文补录48101.lean#L258) · [第 10 条 · 组织开展活动](条文补录48101.lean#L282) · [第 11 条 · 工作措施与目标分列核对](条文补录48101.lean#L306) · [第 12 条 · 两项义务分句核对](条文补录48101.lean#L336) · [第 13 条 · 明示承办与办理环节](条文补录48101.lean#L379) · [第 14 条 · 各级职责](条文补录48101.lean#L408) · [第 15 条 · 前件合读与履行义务](条文补录48101.lean#L431) · [第 16 条 · 行动合法性核对](条文补录48101.lean#L479) · [第 17 条 · 单项政策用词核对](条文补录48101.lean#L501) · [第 18 条 · 许可条件与完整事项](条文补录48101.lean#L531) · [第 19 条 · 单类引用要求核对](条文补录48101.lean#L555) · [第 20 条 · 条件许可行为](条文补录48101.lean#L581) · [第 21 条 · 两类引用要求核对](条文补录48101.lean#L605) · [第 22 条 · 制度建立和完善分项核对](条文补录48101.lean#L630) · [第 23 条 · 前件合读与履行义务](条文补录48101.lean#L449) · [第 24 条 · 并列三项任务](条文补录48101.lean#L657) · [第 25 条 · 主语或事项与履行记录](条文补录48101.lean#L681) · [第 26 条 · 单独分句中的禁止行为](条文补录48101.lean#L709) · [第 27 条 · 明示办理依据核对](条文补录48101.lean#L736) · [第 28 条 · 机关承办候选逐项核对](条文补录48101.lean#L761) · [第 29 条 · 单独分句中的履行义务](条文补录48101.lean#L787) · [30](内蒙古自治区人口与计划生育条例.lean#L16) · [第 31 条 · 依明示要求办理](条文补录48101.lean#L816) · [第 32 条 · 支持事项](条文补录48101.lean#L840) · [第 33 条 · 登记备案要求](条文补录48101.lean#L878) · [第 34 条 · 两项义务分句核对](条文补录48101.lean#L353) · [第 35 条 · 加强工作力度核对](条文补录48101.lean#L903) · [第 36 条 · 支持事项](条文补录48101.lean#L854) · [第 37 条 · 年满周岁](条文补录48101.lean#L928) · [第 38 条 · 条件履责分支核对](条文补录48101.lean#L959) · [第 39 条 · 分句明示条件·完整前件与排除分支](条文补录48101.lean#L983) · [第 40 条 · 有外部责任规定时转引](条文补录48101.lean#L1011) · [第 41 条 · 刑事责任分支](条文补录48101.lean#L1042) · [第 42 条 · 何时开始施行](条文补录48101.lean#L1067) |
| [内蒙古自治区人工影响天气管理条例](原文/内蒙古自治区人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 义务](行为规范002.lean#L804) · [第 5 条 · 义务](行为规范002.lean#L808) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 义务](行为规范002.lean#L812) · [第 9 条 · 义务](行为规范002.lean#L816) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 11 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 12 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 13 条 · 义务](行为规范002.lean#L820) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 15 条 · 义务](行为规范002.lean#L824) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 19 条 · 并列义务](条文补录401.lean#L41) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 决定审批主体](条文补录2201.lean#L25) · [第 22 条 · 条件许可行为](条文补录901.lean#L51) · [第 23 条 · 义务](行为规范002.lean#L828) · [第 24 条 · 义务](行为规范002.lean#L832) · [第 25 条 · 义务](行为规范002.lean#L836) · [第 26 条 · 立即办理](条文补录1201.lean#L39) · [第 27 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 28 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 30 条 · 期限余量](数值规则.lean#L38) · [31](内蒙古自治区人工影响天气管理条例.lean#L11) · [第 32 条 · 分项禁止](条文补录301.lean#L36) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 35 条 · 罚款上限](条文补录101.lean#L27) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 37 条 · 何时开始施行](条文补录14201.lean#L70) |
| [内蒙古自治区人才发展促进条例](原文/内蒙古自治区人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 6 条 · 义务](行为规范002.lean#L843) · [第 7 条 · 清单职责适用](条文补录2001.lean#L27) · [第 8 条 · 职责分工事项](条文补录801.lean#L131) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 10 条 · 政策表述与资格](条文补录1901.lean#L97) · [第 11 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 13 条 · 义务](行为规范002.lean#L847) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 16 条 · 义务](行为规范002.lean#L851) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 18 条 · 义务](行为规范002.lean#L855) · [第 19 条 · 义务](行为规范002.lean#L859) · [第 20 条 · 义务](行为规范002.lean#L863) · [第 21 条 · 义务](行为规范002.lean#L867) · [第 22 条 · 义务](行为规范002.lean#L871) · [第 23 条 · 义务](行为规范002.lean#L875) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 义务](行为规范002.lean#L879) · [第 26 条 · 义务](行为规范002.lean#L883) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 28 条 · 义务](行为规范002.lean#L887) · [第 29 条 · 义务](行为规范002.lean#L891) · [第 30 条 · 义务](行为规范002.lean#L895) · [第 31 条 · 义务](行为规范002.lean#L899) · [第 32 条 · 义务](行为规范002.lean#L903) · [第 33 条 · 义务](行为规范002.lean#L907) · [34](内蒙古自治区人才发展促进条例.lean#L11) · [第 35 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 37 条 · 办理程度核对](条文补录2501.lean#L52) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 40 条 · 义务](行为规范002.lean#L911) · [第 41 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 42 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 43 条 · 义务](行为规范002.lean#L915) · [第 44 条 · 义务](行为规范002.lean#L919) · [第 45 条 · 义务](行为规范002.lean#L923) · [第 46 条 · 义务](行为规范002.lean#L927) · [第 47 条 · 义务](行为规范002.lean#L931) · [第 48 条 · 义务](行为规范002.lean#L935) · [第 49 条 · 义务](行为规范002.lean#L939) · [第 50 条 · 可选行为记录](条文补录9901.lean#L12) · [第 51 条 · 主体许可行为](条文补录901.lean#L64) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 53 条 · 义务](行为规范002.lean#L943) · [第 54 条 · 义务](行为规范002.lean#L947) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [56](内蒙古自治区人才发展促进条例.lean#L40) · [第 57 条 · 义务](行为规范002.lean#L951) · [第 58 条 · 义务](行为规范002.lean#L955) · [第 59 条 · 义务](行为规范002.lean#L959) · [第 60 条 · 主体许可行为](条文补录901.lean#L77) · [第 61 条 · 义务](行为规范002.lean#L963) · [第 62 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 63 条 · 义务](行为规范002.lean#L967) · [第 64 条 · 义务](行为规范002.lean#L971) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 66 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 67 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 69 条 · 何时开始施行](条文补录001.lean#L122) |
| [内蒙古自治区人民代表大会代表建议、批评和意见处理办法](原文/内蒙古自治区人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 6 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 7 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L978) · [第 10 条 · 比例下限](条文补录101.lean#L38) · [11](内蒙古自治区人民代表大会代表建议、批评和意见处理办法.lean#L11) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 办理管理主体](条文补录2201.lean#L38) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 期限余量](数值规则.lean#L51) · [第 18 条 · 义务](行为规范002.lean#L982) · [第 19 条 · 条件义务](条文补录401.lean#L54) · [第 20 条 · 义务](行为规范002.lean#L986) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 22 条 · 义务](行为规范002.lean#L990) · [第 23 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L52) · [第 25 条 · 及时办理](条文补录1201.lean#L65) · [第 26 条 · 阶段义务](条文补录501.lean#L54) · [第 27 条 · 义务](行为规范002.lean#L994) · [第 28 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 31 条 · 推进职责核对](条文补录2801.lean#L39) · [第 32 条 · 分句条件义务](条文补录601.lean#L53) · [第 33 条 · 直接负责事项](条文补录801.lean#L146) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 35 条 · 义务](行为规范002.lean#L998) · [第 36 条 · 及时办理](条文补录1201.lean#L78) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [38](内蒙古自治区人民代表大会代表建议、批评和意见处理办法.lean#L31) · [第 39 条 · 逐年办理](条文补录1201.lean#L91) · [第 40 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L7) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 43 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 44 条 · 何时开始施行](条文补录14201.lean#L84) |
| [内蒙古自治区人民代表大会代表视察办法](原文/内蒙古自治区人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 3 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 4 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [5](内蒙古自治区人民代表大会代表视察办法.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [7](内蒙古自治区人民代表大会代表视察办法.lean#L39) · [第 8 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 办理程度核对](条文补录2501.lean#L78) · [第 11 条 · 条件许可行为](条文补录901.lean#L90) · [第 12 条 · 当时授权分支核对](条文补录3701.lean#L26) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 义务](行为规范001.lean#L260) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 义务](行为规范001.lean#L264) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 19 条 · 何时开始施行](条文补录14201.lean#L98) |
| [内蒙古自治区人民代表大会代表议案处理办法](原文/内蒙古自治区人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 全部条件](条文补录001.lean#L135) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [8](内蒙古自治区人民代表大会代表议案处理办法.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 义务](行为规范002.lean#L1005) · [第 11 条 · 决定审批主体](条文补录2201.lean#L51) · [第 12 条 · 过半数](条文补录101.lean#L53) · [第 13 条 · 条件许可行为](条文补录901.lean#L103) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 16 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 17 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L41) · [第 18 条 · 比例下限](条文补录101.lean#L67) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 20 条 · 义务](行为规范002.lean#L1009) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [23](内蒙古自治区人民代表大会代表议案处理办法.lean#L34) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 26 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 28 条 · 报告报送要求](条文补录2401.lean#L24) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 31 条 · 直接负责事项](条文补录801.lean#L176) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 34 条 · 条件许可行为](条文补录901.lean#L116) · [第 35 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L58) · [第 36 条 · 加强工作](条文补录1701.lean#L25) · [第 37 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L112) |
| [内蒙古自治区人民代表大会及其常务委员会立法条例](原文/内蒙古自治区人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 3 条 · 行使条件与依据](条文补录2101.lean#L64) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 5 条 · 清单义务适用](条文补录2001.lean#L41) · [第 6 条 · 义务](行为规范002.lean#L1016) · [第 7 条 · 义务](行为规范002.lean#L1020) · [第 8 条 · 制定编制主体](条文补录2201.lean#L64) · [第 9 条 · 办理程度核对](条文补录2501.lean#L91) · [第 10 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L52) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 26 条 · 过半数](条文补录101.lean#L81) · [第 27 条 · 公告发布主体](条文补录2201.lean#L77) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 31 条 · 阶段义务](条文补录501.lean#L119) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选行为记录](条文补录9901.lean#L31) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 35 条 · 派员职责核对](条文补录2801.lean#L65) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 40 条 · 报告报送要求](条文补录2401.lean#L37) · [第 41 条 · 数量下限](条文补录101.lean#L94) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L68) · [44](内蒙古自治区人民代表大会及其常务委员会立法条例.lean#L11) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 过半数](条文补录101.lean#L105) · [第 47 条 · 可选决策程序](条文补录3101.lean#L124) · [第 48 条 · 可选办理方式](条文补录3101.lean#L138) · [第 49 条 · 公告发布主体](条文补录2201.lean#L90) · [第 50 条 · 前件和对应事项之事前办理](条文补录19501.lean#L44) · [第 51 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 52 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 53 条 · 决定审批主体](条文补录2201.lean#L103) · [第 54 条 · 派员职责核对](条文补录2801.lean#L78) · [第 55 条 · 条件义务](条文补录401.lean#L80) · [第 56 条 · 条件义务](条文补录401.lean#L93) · [57](内蒙古自治区人民代表大会及其常务委员会立法条例.lean#L27) · [第 58 条 · 决定审批主体](条文补录2201.lean#L116) · [第 59 条 · 过半数](条文补录101.lean#L121) · [第 60 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 61 条 · 期限余量](数值规则.lean#L64) · [第 62 条 · 公示公开要求](条文补录2401.lean#L50) · [第 63 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 64 条 · 条件义务](条文补录401.lean#L106) · [第 65 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 66 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 68 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 69 条 · 过半数](条文补录101.lean#L134) · [第 70 条 · 解释与相应法规同等效力](条文补录37101.lean#L6) · [第 71 条 · 并列行为核对](条文补录2301.lean#L40) · [第 72 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 73 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 74 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 75 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 76 条 · 义务](行为规范002.lean#L1024) · [第 77 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 78 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 79 条 · 日数余量](条文补录001.lean#L151) · [第 80 条 · 条件义务](条文补录401.lean#L119) · [第 81 条 · 主体许可行为](条文补录901.lean#L129) · [第 82 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 83 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 84 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 85 条 · 前件合读与选择办理](条文补录15301.lean#L173) · [第 86 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 87 条 · 何时开始施行](条文补录14201.lean#L126) |
| [内蒙古自治区人民代表大会常务委员会任免工作办法](原文/内蒙古自治区人民代表大会常务委员会任免工作办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 4 条 · 前件和对应事项之期间办理](条文补录19501.lean#L62) · [第 5 条 · 办理管理主体](条文补录2201.lean#L129) · [第 6 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 12 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 15 条 · 活动期间的办理记录](条文补录13601.lean#L42) · [第 16 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 23 条 · 可选行为记录](条文补录9901.lean#L50) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [25](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L11) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 29 条 · 前件和对应事项之同时办理](条文补录19501.lean#L98) · [第 30 条 · 主体许可行为](条文补录901.lean#L142) · [31](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L28) · [第 32 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L24) · [第 33 条 · 书面方式](条文补录1201.lean#L104) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 35 条 · 公示公开要求](条文补录2401.lean#L63) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L82) · [37](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L42) · [第 38 条 · 何时开始施行](条文补录14201.lean#L143) |
| [内蒙古自治区人民代表大会常务委员会工作条例](原文/内蒙古自治区人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 8 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 13 条 · 可选决策程序](条文补录3101.lean#L152) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 15 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [16](内蒙古自治区人民代表大会常务委员会工作条例.lean#L11) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 19 条 · 活动期间的办理记录](条文补录13601.lean#L58) · [第 20 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [21](内蒙古自治区人民代表大会常务委员会工作条例.lean#L29) · [第 22 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 23 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 24 条 · 过半数](条文补录101.lean#L147) · [第 25 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L75) · [第 26 条 · 向字限定与同案行为核对](条文补录8101.lean#L71) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 28 条 · 分句条件义务](条文补录601.lean#L105) · [第 29 条 · 报告报送要求](条文补录2401.lean#L76) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 31 条 · 过半数](条文补录101.lean#L162) · [第 32 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 33 条 · 代表发言表决范围](条文补录18601.lean#L26) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 35 条 · 协同办理与事项范围](条文补录21501.lean#L9) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 37 条 · 职责清单中适用项目的记录](条文补录12801.lean#L80) · [第 38 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L180) · [第 40 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 41 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 42 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 44 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 45 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 46 条 · 协同办理与事项范围](条文补录21501.lean#L53) · [第 47 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 48 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 49 条 · 义务](行为规范001.lean#L271) · [第 50 条 · 听取职责核对](条文补录2801.lean#L91) · [第 51 条 · 义务](行为规范001.lean#L275) · [第 52 条 · 义务](行为规范001.lean#L279) · [第 53 条 · 何时开始施行](条文补录14201.lean#L160) |
| [内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例](原文/内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373) | 23 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L30) · [第 2 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [4](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L11) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [7](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L29) · [第 8 条 · 分项义务](条文补录301.lean#L55) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 10 条 · 组织实施主体](条文补录2201.lean#L142) · [11](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L45) · [第 12 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L123) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 15 条 · 阶段义务](条文补录501.lean#L132) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 18 条 · 并列行为核对](条文补录2301.lean#L54) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 20 条 · 并列行为核对](条文补录2301.lean#L68) · [第 21 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 23 条 · 何时开始施行](条文补录14201.lean#L177) |
| [内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定](原文/内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 4 条 · 按项核对办理要求](条文补录14203.lean#L12) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 8 条 · 可选申请及提议](条文补录3101.lean#L250) · [第 9 条 · 阶段义务](条文补录501.lean#L145) · [第 10 条 · 清单义务适用](条文补录2001.lean#L55) · [11](内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L286) · [第 13 条 · 义务](行为规范001.lean#L290) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 17 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 18 条 · 义务](行为规范001.lean#L294) · [第 19 条 · 分句条件义务](条文补录601.lean#L118) · [20](内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L37) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 22 条 · 何时开始施行](条文补录14201.lean#L194) |
| [内蒙古自治区人民代表大会常务委员会议事规则](原文/内蒙古自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 3 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 5 条 · 决定审批主体](条文补录2201.lean#L155) · [6](内蒙古自治区人民代表大会常务委员会议事规则.lean#L11) · [第 7 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [第 8 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 9 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L264) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 12 条 · 办理管理主体](条文补录2201.lean#L168) · [第 13 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [16](内蒙古自治区人民代表大会常务委员会议事规则.lean#L29) · [第 17 条 · 附件内容核对](条文补录3001.lean#L38) · [第 18 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [23](内蒙古自治区人民代表大会常务委员会议事规则.lean#L50) · [第 24 条 · 阶段义务](条文补录501.lean#L158) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 28 条 · 办理管理主体](条文补录2201.lean#L181) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 30 条 · 及时办理](条文补录1201.lean#L130) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 32 条 · 书面质询的形式和内容](条文补录37102.lean#L6) · [第 33 条 · 行使条件与完整事项](条文补录2101.lean#L129) · [第 34 条 · 送交审议或审核与办理记录](条文补录11601.lean#L47) · [第 35 条 · 条件许可行为](条文补录901.lean#L155) · [第 36 条 · 撤回后终止审议或质询](条文补录18601.lean#L43) · [第 37 条 · 条件许可行为](条文补录901.lean#L168) · [第 38 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 39 条 · 修正案优先表决](条文补录18601.lean#L61) · [第 40 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 41 条 · 可选行为记录](条文补录9901.lean#L69) · [第 42 条 · 代表发言表决范围](条文补录18601.lean#L78) · [第 43 条 · 何时开始施行](条文补录14201.lean#L208) |
| [内蒙古自治区人民代表大会常务委员会询问和质询的规定](原文/内蒙古自治区人民代表大会常务委员会询问和质询的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 4 条 · 义务](行为规范001.lean#L301) · [第 5 条 · 条件义务](条文补录401.lean#L132) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 7 条 · 阶段义务](条文补录501.lean#L171) · [第 8 条 · 条件许可行为](条文补录901.lean#L181) · [第 9 条 · 可选决策程序](条文补录3101.lean#L278) · [第 10 条 · 主体许可行为](条文补录901.lean#L194) · [第 11 条 · 并列义务](条文补录401.lean#L145) · [第 12 条 · 书面可选程序核对](条文补录5801.lean#L10) · [13](内蒙古自治区人民代表大会常务委员会询问和质询的规定.lean#L11) · [第 14 条 · 行使条件与完整事项](条文补录2101.lean#L142) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 18 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [19](内蒙古自治区人民代表大会常务委员会询问和质询的规定.lean#L27) · [第 20 条 · 何时开始施行](条文补录14201.lean#L225) |
| [内蒙古自治区人民代表大会议事规则](原文/内蒙古自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1) | 79 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 5 条 · 决定审批主体](条文补录2201.lean#L194) · [第 6 条 · 比例下限](条文补录101.lean#L175) · [第 7 条 · 指定事件之前的办理记录](条文补录13601.lean#L74) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 11 条 · 可选行为记录](条文补录9901.lean#L88) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 13 条 · 可选行为记录](条文补录9901.lean#L107) · [第 14 条 · 可选行为记录](条文补录9901.lean#L126) · [第 15 条 · 过半数](条文补录101.lean#L188) · [第 16 条 · 过半数](条文补录101.lean#L202) · [第 17 条 · 备选经办方的同案记录](条文补录12401.lean#L57) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 21 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 22 条 · 分句条件义务](条文补录601.lean#L144) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L306) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L320) · [第 27 条 · 办理程度核对](条文补录2501.lean#L104) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 31 条 · 组织实施主体](条文补录2201.lean#L207) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [33](内蒙古自治区人民代表大会议事规则.lean#L11) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 35 条 · 议程及表决前阶段核对](条文补录5101.lean#L96) · [36](内蒙古自治区人民代表大会议事规则.lean#L29) · [第 37 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 39 条 · 决定审批主体](条文补录2201.lean#L220) · [第 40 条 · 阶段义务](条文补录501.lean#L184) · [第 41 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 42 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 43 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 44 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 45 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 46 条 · 数量下限](条文补录101.lean#L216) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 48 条 · 决定审批主体](条文补录2201.lean#L233) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 50 条 · 前件和对应事项之事后办理](条文补录19501.lean#L116) · [第 51 条 · 备案报送与收件事实](条文补录11601.lean#L64) · [第 52 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 54 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 56 条 · 可选申请及提议](条文补录3101.lean#L334) · [第 57 条 · 书面质询的形式和内容](条文补录37102.lean#L22) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 59 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 60 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 61 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 63 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 64 条 · 数量上限](条文补录101.lean#L229) · [第 65 条 · 报告报送要求](条文补录2401.lean#L89) · [第 66 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 67 条 · 可选行为记录](条文补录9901.lean#L145) · [第 68 条 · 主体许可行为](条文补录901.lean#L207) · [第 69 条 · 条件义务](条文补录401.lean#L171) · [第 70 条 · 义务](行为规范001.lean#L308) · [第 71 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 72 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 73 条 · 过半数](条文补录101.lean#L240) · [第 74 条 · 投票表决方式与适用事项](条文补录23101.lean#L27) · [第 75 条 · 代表发言表决范围](条文补录18601.lean#L95) · [第 76 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 77 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 78 条 · 及时办理](条文补录1201.lean#L143) · [第 79 条 · 何时开始施行](条文补录14201.lean#L239) |
| [内蒙古自治区价格监督检查条例](原文/内蒙古自治区价格监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 机构身份与职责记录](条文补录14811.lean#L10) · [第 5 条 · 义务](行为规范002.lean#L1031) · [第 6 条 · 义务](行为规范002.lean#L1035) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 8 条 · 任一情形](条文补录001.lean#L164) · [9](内蒙古自治区价格监督检查条例.lean#L11) · [第 10 条 · 数量下限](条文补录101.lean#L255) · [11](内蒙古自治区价格监督检查条例.lean#L50) · [第 12 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L28) · [第 13 条 · 义务](行为规范002.lean#L1039) · [第 14 条 · 并列两项任务](条文补录1101.lean#L52) · [第 15 条 · 义务](行为规范002.lean#L1043) · [第 16 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 17 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 18 条 · 何时开始施行](条文补录14201.lean#L253) |
| [内蒙古自治区企业国有资产监督管理条例](原文/内蒙古自治区企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L315) · [第 6 条 · 义务](行为规范001.lean#L319) · [第 7 条 · 职责分工事项](条文补录801.lean#L191) · [第 8 条 · 主体权利行使](条文补录901.lean#L220) · [第 9 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L323) · [第 11 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 12 条 · 义务](行为规范001.lean#L327) · [第 13 条 · 义务](行为规范001.lean#L331) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 17 条 · 义务](行为规范001.lean#L335) · [第 18 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 20 条 · 逐项要求的履行记录](条文补录12801.lean#L165) · [第 21 条 · 并列两项任务](条文补录1101.lean#L65) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L339) · [24](内蒙古自治区企业国有资产监督管理条例.lean#L11) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 阶段义务](条文补录501.lean#L197) · [第 28 条 · 义务](行为规范001.lean#L343) · [第 29 条 · 义务](行为规范001.lean#L347) · [第 30 条 · 登记备案要求](条文补录2401.lean#L102) · [第 31 条 · 明示途径核对](条文补录2701.lean#L38) · [第 32 条 · 义务](行为规范001.lean#L351) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 35 条 · 按明文援引核对办理](条文补录14207.lean#L12) · [第 36 条 · 分句条件义务](条文补录601.lean#L170) · [第 37 条 · 阶段义务](条文补录501.lean#L210) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 39 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 40 条 · 义务](行为规范001.lean#L355) · [第 41 条 · 义务](行为规范001.lean#L359) · [第 42 条 · 义务](行为规范001.lean#L363) · [第 43 条 · 义务](行为规范001.lean#L367) · [第 44 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [45](内蒙古自治区企业国有资产监督管理条例.lean#L28) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 50 条 · 何时开始施行](条文补录14201.lean#L267) |
| [内蒙古自治区企业工资集体协商条例](原文/内蒙古自治区企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 义务](行为规范002.lean#L1050) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 前件合读与禁止行为](条文补录15301.lean#L209) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 7 条 · 义务](行为规范002.lean#L1054) · [第 8 条 · 办理管理主体](条文补录2201.lean#L246) · [第 9 条 · 比例下限](条文补录101.lean#L267) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 协商代表的任期起止或授权期限](条文补录36501.lean#L8) · [第 13 条 · 可选行为记录](条文补录9901.lean#L164) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 15 条 · 分项义务](条文补录301.lean#L82) · [第 16 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 17 条 · 义务](行为规范002.lean#L1058) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 19 条 · 并列行为核对](条文补录2301.lean#L82) · [第 20 条 · 首项核对可选方式](条文补录17501.lean#L12) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L172) · [22](内蒙古自治区企业工资集体协商条例.lean#L11) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 24 条 · 日数余量](条文补录001.lean#L184) · [第 25 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [26](内蒙古自治区企业工资集体协商条例.lean#L26) · [第 27 条 · 比例下限](条文补录101.lean#L281) · [第 28 条 · 日数余量](条文补录001.lean#L199) · [第 29 条 · 日数余量](条文补录001.lean#L212) · [第 30 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 31 条 · 任一情形](条文补录001.lean#L226) · [第 32 条 · 条件义务](条文补录401.lean#L184) · [第 33 条 · 工资协商与集体合同的适用分支](条文补录36502.lean#L8) · [第 34 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 35 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 36 条 · 期限余量](数值规则.lean#L77) · [第 37 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 38 条 · 任一情形](条文补录001.lean#L243) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 40 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 43 条 · 何时开始施行](条文补录14201.lean#L281) |
| [内蒙古自治区企业民主管理条例](原文/内蒙古自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 主体许可行为](条文补录901.lean#L233) · [第 5 条 · 并列依据核对](条文补录2301.lean#L96) · [第 6 条 · 义务](行为规范002.lean#L1065) · [第 7 条 · 清单职权适用](条文补录2001.lean#L69) · [8](内蒙古自治区企业民主管理条例.lean#L11) · [第 9 条 · 主体许可行为](条文补录901.lean#L246) · [第 10 条 · 数量下限](条文补录101.lean#L296) · [第 11 条 · 比例下限](条文补录101.lean#L313) · [第 12 条 · 过半数](条文补录101.lean#L327) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 义务](行为规范002.lean#L1069) · [第 15 条 · 按项核对办理要求](条文补录14203.lean#L29) · [第 16 条 · 清单许可适用](条文补录2001.lean#L83) · [第 17 条 · 期限余量](数值规则.lean#L90) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 20 条 · 阶段义务](条文补录501.lean#L223) · [第 21 条 · 义务](行为规范002.lean#L1073) · [第 22 条 · 义务](行为规范002.lean#L1077) · [第 23 条 · 分项义务](条文补录301.lean#L104) · [第 24 条 · 工作日数余量](条文补录001.lean#L260) · [第 25 条 · 义务](行为规范002.lean#L1081) · [26](内蒙古自治区企业民主管理条例.lean#L36) · [第 27 条 · 禁止](行为规范002.lean#L1085) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 31 条 · 何时开始施行](条文补录14201.lean#L295) |
| [内蒙古自治区企业集体合同条例](原文/内蒙古自治区企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范002.lean#L1092) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 7 条 · 按项核对可选方式](条文补录14203.lean#L46) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L227) · [9](内蒙古自治区企业集体合同条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L274) · [第 11 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 12 条 · 比例下限](条文补录101.lean#L342) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 14 条 · 义务](行为规范002.lean#L1096) · [第 15 条 · 协商双方的资料提供义务](条文补录38201.lean#L7) · [第 16 条 · 数量上限](条文补录101.lean#L358) · [第 17 条 · 日数余量](条文补录001.lean#L287) · [第 18 条 · 日数余量](条文补录001.lean#L307) · [第 19 条 · 日数余量](条文补录001.lean#L321) · [第 20 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 21 条 · 任一情形](条文补录001.lean#L334) · [第 22 条 · 期限余量](数值规则.lean#L103) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 25 条 · 组织实施主体](条文补录2201.lean#L259) · [第 26 条 · 并列行为核对](条文补录2301.lean#L110) · [第 27 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 28 条 · 日数余量](条文补录001.lean#L352) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 30 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 31 条 · 义务](行为规范002.lean#L1100) · [第 32 条 · 任一情形](条文补录001.lean#L366) · [33](内蒙古自治区企业集体合同条例.lean#L30) · [第 34 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 37 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 38 条 · 何时开始施行](条文补录14201.lean#L309) |
| [内蒙古自治区体育市场管理条例](原文/内蒙古自治区体育市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [3](内蒙古自治区体育市场管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 分项义务](条文补录301.lean#L124) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 9 条 · 全部条件](条文补录001.lean#L385) · [第 10 条 · 登记备案要求](条文补录2401.lean#L115) · [第 11 条 · 期限余量](数值规则.lean#L116) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [13](内蒙古自治区体育市场管理条例.lean#L36) · [第 14 条 · 直接负责事项](条文补录801.lean#L236) · [第 15 条 · 分项义务](条文补录301.lean#L144) · [第 16 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 17 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 19 条 · 何时开始施行](条文补录14201.lean#L326) |
| [内蒙古自治区供销合作社条例](原文/内蒙古自治区供销合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L54) · [第 4 条 · 义务](行为规范002.lean#L1107) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [6](内蒙古自治区供销合作社条例.lean#L11) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 9 条 · 并列两项任务](条文补录1101.lean#L78) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 12 条 · 普遍禁止](条文补录701.lean#L53) · [13](内蒙古自治区供销合作社条例.lean#L31) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 22 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 义务](行为规范002.lean#L1111) · [第 26 条 · 义务](行为规范002.lean#L1115) · [第 27 条 · 义务](行为规范002.lean#L1119) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 30 条 · 条件义务](条文补录401.lean#L210) · [第 31 条 · 义务](行为规范002.lean#L1123) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 35 条 · 何时开始施行](条文补录001.lean#L403) |
| [内蒙古自治区促进民族团结进步条例](原文/内蒙古自治区促进民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [25](内蒙古自治区促进民族团结进步条例.lean#L11) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 27 条 · 方针原则的适用记录](条文补录21101.lean#L126) · [第 28 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 37 条 · 义务](行为规范001.lean#L374) · [第 38 条 · 分项义务](条文补录301.lean#L162) · [39](内蒙古自治区促进民族团结进步条例.lean#L27) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L182) · [第 41 条 · 分项义务](条文补录301.lean#L181) · [第 42 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 45 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L378) · [第 47 条 · 周期办理](条文补录1201.lean#L156) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 50 条 · 义务](行为规范001.lean#L382) · [第 51 条 · 鼓励事项](条文补录1501.lean#L208) · [第 52 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 56 条 · 条文明列的对象与对应事项](条文补录46402.lean#L7) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 58 条 · 义务](行为规范001.lean#L386) · [第 59 条 · 直接负责事项](条文补录801.lean#L251) · [第 60 条 · 义务](行为规范001.lean#L390) · [第 61 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 62 条 · 义务](行为规范001.lean#L394) · [第 63 条 · 阶段义务](条文补录501.lean#L236) · [第 64 条 · 义务](行为规范001.lean#L398) · [第 65 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 66 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 67 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 68 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 70 条 · 何时开始施行](条文补录14201.lean#L340) |
| [内蒙古自治区促进科技成果转化条例](原文/内蒙古自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 5 条 · 义务](行为规范001.lean#L405) · [第 6 条 · 义务](行为规范001.lean#L409) · [第 7 条 · 义务](行为规范001.lean#L413) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 义务](行为规范001.lean#L417) · [第 10 条 · 义务](行为规范001.lean#L421) · [第 11 条 · 义务](行为规范001.lean#L425) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 15 条 · 数量下限](条文补录101.lean#L370) · [第 16 条 · 报告报送要求](条文补录2401.lean#L128) · [第 17 条 · 鼓励事项](条文补录1501.lean#L222) · [第 18 条 · 法律法规转致](条文补录1001.lean#L208) · [第 19 条 · 义务](行为规范001.lean#L429) · [第 20 条 · 鼓励事项](条文补录1501.lean#L236) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 义务](行为规范001.lean#L433) · [23](内蒙古自治区促进科技成果转化条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L437) · [第 25 条 · 义务](行为规范001.lean#L441) · [第 26 条 · 义务](行为规范001.lean#L445) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 28 条 · 条件或办理时点对应的完整前件与排除分支](条文补录17401.lean#L11) · [第 29 条 · 条件许可行为](条文补录901.lean#L259) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 31 条 · 提前量](条文补录101.lean#L383) · [第 32 条 · 比例下限](条文补录101.lean#L395) · [33](内蒙古自治区促进科技成果转化条例.lean#L31) · [第 34 条 · 可选行为记录](条文补录9901.lean#L183) · [第 35 条 · 分句条件义务](条文补录601.lean#L196) · [第 36 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 40 条 · 倍数罚款](条文补录101.lean#L413) · [第 41 条 · 倍数罚款](条文补录101.lean#L427) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 何时开始施行](条文补录14201.lean#L354) |
| [内蒙古自治区促进边境地区高质量发展条例](原文/内蒙古自治区促进边境地区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 4 条 · 办理程度核对](条文补录2501.lean#L117) · [5](内蒙古自治区促进边境地区高质量发展条例.lean#L11) · [第 6 条 · 义务](行为规范003.lean#L12) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 10 条 · 办理程度核对](条文补录2501.lean#L130) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 12 条 · 义务](行为规范003.lean#L16) · [第 13 条 · 义务](行为规范003.lean#L20) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 15 条 · 义务](行为规范003.lean#L24) · [第 16 条 · 义务](行为规范003.lean#L28) · [第 17 条 · 义务](行为规范003.lean#L32) · [第 18 条 · 义务](行为规范003.lean#L36) · [第 19 条 · 义务](行为规范003.lean#L40) · [第 20 条 · 义务](行为规范003.lean#L44) · [21](内蒙古自治区促进边境地区高质量发展条例.lean#L26) · [第 22 条 · 义务](行为规范003.lean#L48) · [第 23 条 · 义务](行为规范003.lean#L52) · [第 24 条 · 义务](行为规范003.lean#L56) · [第 25 条 · 义务](行为规范003.lean#L60) · [第 26 条 · 并列四项任务](条文补录1101.lean#L91) · [第 27 条 · 义务](行为规范003.lean#L64) · [第 28 条 · 支持职责核对](条文补录2801.lean#L130) · [第 29 条 · 义务](行为规范003.lean#L68) · [第 30 条 · 并列两项任务](条文补录1101.lean#L104) · [第 31 条 · 加强工作](条文补录1701.lean#L38) · [第 32 条 · 义务](行为规范003.lean#L72) · [第 33 条 · 义务](行为规范003.lean#L76) · [第 34 条 · 义务](行为规范003.lean#L80) · [第 35 条 · 义务](行为规范003.lean#L84) · [第 36 条 · 义务](行为规范003.lean#L88) · [第 37 条 · 支持事项](条文补录1501.lean#L250) · [第 38 条 · 义务](行为规范003.lean#L92) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 40 条 · 义务](行为规范003.lean#L96) · [第 41 条 · 义务](行为规范003.lean#L100) · [第 42 条 · 义务](行为规范003.lean#L104) · [第 43 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 44 条 · 并列四项任务](条文补录1101.lean#L117) · [第 45 条 · 义务](行为规范003.lean#L108) · [第 46 条 · 义务](行为规范003.lean#L112) · [第 47 条 · 义务](行为规范003.lean#L116) · [第 48 条 · 义务](行为规范003.lean#L120) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 50 条 · 推进职责核对](条文补录2801.lean#L156) · [第 51 条 · 义务](行为规范003.lean#L124) · [第 52 条 · 义务](行为规范003.lean#L128) · [第 53 条 · 义务](行为规范003.lean#L132) · [第 54 条 · 义务](行为规范003.lean#L136) · [第 55 条 · 义务](行为规范003.lean#L140) · [第 56 条 · 义务](行为规范003.lean#L144) · [第 57 条 · 义务](行为规范003.lean#L148) · [第 58 条 · 义务](行为规范003.lean#L152) · [第 59 条 · 义务](行为规范003.lean#L156) · [第 60 条 · 义务](行为规范003.lean#L160) · [第 61 条 · 义务](行为规范003.lean#L164) · [第 62 条 · 义务](行为规范003.lean#L168) · [第 63 条 · 义务](行为规范003.lean#L172) · [第 64 条 · 义务](行为规范003.lean#L176) · [第 65 条 · 义务](行为规范003.lean#L180) · [第 66 条 · 义务](行为规范003.lean#L184) · [第 67 条 · 并列三项任务](条文补录1101.lean#L130) · [第 68 条 · 义务](行为规范003.lean#L188) · [第 69 条 · 职责分工事项](条文补录801.lean#L266) · [第 70 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 71 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 73 条 · 何时开始施行](条文补录001.lean#L416) |
| [内蒙古自治区保障农民工工资支付条例](原文/内蒙古自治区保障农民工工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 8 条 · 并列义务](条文补录401.lean#L223) · [第 9 条 · 义务](行为规范003.lean#L195) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 条件义务](条文补录401.lean#L236) · [第 14 条 · 决定审批主体](条文补录2201.lean#L272) · [第 15 条 · 加强工作](条文补录1701.lean#L51) · [第 16 条 · 日数余量](条文补录001.lean#L429) · [第 17 条 · 分项义务](条文补录301.lean#L201) · [第 18 条 · 日数余量](条文补录001.lean#L443) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L131) · [20](内蒙古自治区保障农民工工资支付条例.lean#L11) · [第 21 条 · 条件义务](条文补录401.lean#L249) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 23 条 · 普遍禁止](条文补录701.lean#L66) · [第 24 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 25 条 · 日数余量](条文补录001.lean#L457) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 27 条 · 并列义务](条文补录401.lean#L262) · [第 28 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 31 条 · 义务](行为规范003.lean#L199) · [第 32 条 · 支持职责核对](条文补录2801.lean#L195) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L152) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [第 35 条 · 并列行为核对](条文补录2301.lean#L124) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 37 条 · 工作日数余量](条文补录001.lean#L471) · [第 38 条 · 工作日数余量](条文补录001.lean#L485) · [第 39 条 · 义务](行为规范003.lean#L203) · [40](内蒙古自治区保障农民工工资支付条例.lean#L38) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 42 条 · 条件许可行为](条文补录901.lean#L272) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 44 条 · 期限余量](数值规则.lean#L137) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 46 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 48 条 · 罚款区间](条文补录001.lean#L499) · [第 49 条 · 罚款区间](条文补录001.lean#L512) · [第 50 条 · 罚款区间](条文补录001.lean#L525) · [第 51 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L48) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 54 条 · 何时开始施行](条文补录001.lean#L538) |
| [内蒙古自治区元上都遗址保护条例](原文/内蒙古自治区元上都遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L41) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 8 条 · 分句条件义务](条文补录601.lean#L222) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 13 条 · 义务](行为规范003.lean#L210) · [第 14 条 · 分句条件义务](条文补录601.lean#L235) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [17](内蒙古自治区元上都遗址保护条例.lean#L11) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 19 条 · 规定要求核对](条文补录1401.lean#L65) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 21 条 · 办理程度核对](条文补录2501.lean#L169) · [第 22 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 23 条 · 禁止行为](条文补录001.lean#L551) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 25 条 · 义务](行为规范003.lean#L214) · [第 26 条 · 义务](行为规范003.lean#L218) · [第 27 条 · 明示主体的整句履行义务](条文补录15008.lean#L11) · [第 28 条 · 立即办理](条文补录1201.lean#L182) · [29](内蒙古自治区元上都遗址保护条例.lean#L36) · [第 30 条 · 义务](行为规范003.lean#L222) · [第 31 条 · 鼓励事项](条文补录1501.lean#L264) · [第 32 条 · 办理程度核对](条文补录2501.lean#L182) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 35 条 · 罚款区间](数值规则.lean#L150) · [第 36 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 37 条 · 何时开始施行](条文补录14201.lean#L368) |
| [内蒙古自治区全方位建设模范自治区促进条例](原文/内蒙古自治区全方位建设模范自治区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640) | 66 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L319) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L337) · [第 6 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 7 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 10 条 · 方针原则的适用记录](条文补录21101.lean#L183) · [第 11 条 · 义务](行为规范003.lean#L229) · [第 12 条 · 义务](行为规范003.lean#L233) · [第 13 条 · 义务](行为规范003.lean#L237) · [14](内蒙古自治区全方位建设模范自治区促进条例.lean#L11) · [第 15 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L7) · [第 16 条 · 义务](行为规范003.lean#L241) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 19 条 · 方针原则的适用记录](条文补录21101.lean#L202) · [第 20 条 · 义务](行为规范003.lean#L245) · [第 21 条 · 义务](行为规范003.lean#L249) · [第 22 条 · 各级职责](条文补录701.lean#L79) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 26 条 · 义务](行为规范003.lean#L253) · [第 27 条 · 义务](行为规范003.lean#L257) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 29 条 · 义务](行为规范003.lean#L261) · [第 30 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 31 条 · 义务](行为规范003.lean#L265) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 33 条 · 义务](行为规范003.lean#L269) · [第 34 条 · 义务](行为规范003.lean#L273) · [第 35 条 · 义务](行为规范003.lean#L277) · [第 36 条 · 义务](行为规范003.lean#L281) · [第 37 条 · 义务](行为规范003.lean#L285) · [第 38 条 · 义务](行为规范003.lean#L289) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 40 条 · 义务](行为规范003.lean#L293) · [第 41 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 42 条 · 义务](行为规范003.lean#L297) · [第 43 条 · 义务](行为规范003.lean#L301) · [第 44 条 · 义务](行为规范003.lean#L305) · [第 45 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 46 条 · 义务](行为规范003.lean#L309) · [47](内蒙古自治区全方位建设模范自治区促进条例.lean#L31) · [第 48 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L92) · [第 49 条 · 义务](行为规范003.lean#L313) · [第 50 条 · 义务](行为规范003.lean#L317) · [第 51 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 52 条 · 鼓励和支持措施的记录](条文补录21101.lean#L259) · [第 53 条 · 方针原则的适用记录](条文补录21101.lean#L278) · [第 54 条 · 各级职责](条文补录701.lean#L92) · [第 55 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 56 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 57 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L7) · [第 58 条 · 义务](行为规范003.lean#L321) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 60 条 · 义务](行为规范003.lean#L325) · [第 61 条 · 制度建立和完善分项核对](条文补录7201.lean#L86) · [第 62 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 63 条 · 同一记录可选事项核对](条文补录6701.lean#L235) · [第 64 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 66 条 · 何时开始施行](条文补录001.lean#L570) |
| [内蒙古自治区全民健身条例](原文/内蒙古自治区全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 4 条 · 义务](行为规范003.lean#L332) · [第 5 条 · 义务](行为规范003.lean#L336) · [第 6 条 · 分项义务](条文补录301.lean#L220) · [第 7 条 · 义务](行为规范003.lean#L340) · [第 8 条 · 义务](行为规范003.lean#L344) · [第 9 条 · 义务](行为规范003.lean#L348) · [第 10 条 · 义务](行为规范003.lean#L352) · [第 11 条 · 义务](行为规范003.lean#L356) · [第 12 条 · 义务](行为规范003.lean#L360) · [第 13 条 · 义务](行为规范003.lean#L364) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L70) · [17](内蒙古自治区全民健身条例.lean#L11) · [第 18 条 · 义务](行为规范003.lean#L368) · [第 19 条 · 义务](行为规范003.lean#L372) · [第 20 条 · 义务](行为规范003.lean#L376) · [第 21 条 · 义务](行为规范003.lean#L380) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 25 条 · 分项义务](条文补录301.lean#L244) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 27 条 · 义务](行为规范003.lean#L384) · [第 28 条 · 义务](行为规范003.lean#L388) · [第 29 条 · 条件义务](条文补录401.lean#L275) · [第 30 条 · 通知告知要求](条文补录2401.lean#L141) · [第 31 条 · 义务](行为规范003.lean#L392) · [第 32 条 · 并列原则核对](条文补录1401.lean#L78) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 34 条 · 办理管理主体](条文补录2201.lean#L285) · [第 35 条 · 办理管理主体](条文补录2201.lean#L298) · [第 36 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 38 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 41 条 · 义务](行为规范003.lean#L396) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 43 条 · 可选行为及其限定核对](条文补录7601.lean#L268) · [第 44 条 · 义务](行为规范003.lean#L400) · [第 45 条 · 数量下限](条文补录101.lean#L441) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 47 条 · 清单义务适用](条文补录2001.lean#L97) · [第 48 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 50 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 51 条 · 鼓励事项](条文补录1501.lean#L320) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 55 条 · 限期指令核对](条文补录2601.lean#L12) · [56](内蒙古自治区全民健身条例.lean#L28) · [第 57 条 · 任一情形](条文补录001.lean#L583) · [第 58 条 · 何时开始施行](条文补录27401.lean#L14) |
| [内蒙古自治区公共信用信息管理条例](原文/内蒙古自治区公共信用信息管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 4 条 · 义务](行为规范003.lean#L407) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 加强工作](条文补录1701.lean#L77) · [第 7 条 · 义务](行为规范003.lean#L411) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 9 条 · 日数余量](条文补录001.lean#L601) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 11 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [13](内蒙古自治区公共信用信息管理条例.lean#L11) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 17 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L39) · [第 18 条 · 条件许可行为](条文补录901.lean#L285) · [第 19 条 · 义务](行为规范003.lean#L415) · [第 20 条 · 数量上限](条文补录101.lean#L454) · [第 21 条 · 规定要求核对](条文补录1401.lean#L91) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 23 条 · 鼓励事项](条文补录1501.lean#L334) · [第 24 条 · 义务](行为规范003.lean#L419) · [第 25 条 · 清单许可适用](条文补录2001.lean#L111) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 27 条 · 清单许可适用](条文补录2001.lean#L125) · [第 28 条 · 条件义务](条文补录401.lean#L288) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 31 条 · 分项禁止](条文补录301.lean#L264) · [第 32 条 · 条件禁止](条文补录401.lean#L314) · [第 33 条 · 普遍禁止](条文补录701.lean#L105) · [34](内蒙古自治区公共信用信息管理条例.lean#L45) · [第 35 条 · 期限余量](数值规则.lean#L163) · [第 36 条 · 日数余量](条文补录001.lean#L615) · [第 37 条 · 日数余量](条文补录001.lean#L628) · [第 38 条 · 日数余量](条文补录001.lean#L647) · [第 39 条 · 公示公开要求](条文补录2401.lean#L154) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 42 条 · 罚款区间](条文补录001.lean#L660) · [第 43 条 · 何时开始施行](条文补录14201.lean#L382) |
| [内蒙古自治区公共图书馆条例](原文/内蒙古自治区公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5) | 21 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L311) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 将字限定与同案行为核对](条文补录8101.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L452) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 义务](行为规范001.lean#L456) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [10](内蒙古自治区公共图书馆条例.lean#L11) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 13 条 · 为字限定与同案行为核对](条文补录8101.lean#L161) · [第 14 条 · 办理程度核对](条文补录2501.lean#L208) · [第 15 条 · 数量下限](条文补录101.lean#L467) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L282) · [20](内蒙古自治区公共图书馆条例.lean#L31) · [第 21 条 · 何时开始施行](条文补录14201.lean#L396) |
| [内蒙古自治区公司职工董事职工监事条例](原文/内蒙古自治区公司职工董事职工监事条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 3 条 · 释义的正向归入](条文补录21201.lean#L56) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [6](内蒙古自治区公司职工董事职工监事条例.lean#L11) · [第 7 条 · 清单义务适用](条文补录2001.lean#L139) · [第 8 条 · 数量下限](条文补录101.lean#L499) · [第 9 条 · 数量上限](条文补录101.lean#L512) · [第 10 条 · 任一情形](条文补录001.lean#L731) · [第 11 条 · 过半数](条文补录101.lean#L524) · [第 12 条 · 数量上限](条文补录101.lean#L537) · [13](内蒙古自治区公司职工董事职工监事条例.lean#L31) · [第 14 条 · 清单权利适用](条文补录2001.lean#L153) · [第 15 条 · 清单权利适用](条文补录2001.lean#L167) · [第 16 条 · 分项义务](条文补录301.lean#L284) · [第 17 条 · 义务](行为规范003.lean#L441) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 22 条 · 何时开始施行](条文补录14201.lean#L413) |
| [内蒙古自治区公安机关警务辅助人员条例](原文/内蒙古自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 义务](行为规范003.lean#L448) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 9 条 · 义务](行为规范003.lean#L452) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L407) · [第 11 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L58) · [第 12 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L425) · [第 14 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 15 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 16 条 · 行政职权、教育责任和公益事项的范围](条文补录46201.lean#L7) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [18](内蒙古自治区公安机关警务辅助人员条例.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 20 条 · 连续编号分项核对·分项程序中的适用步骤记录](条文补录15401.lean#L148) · [第 21 条 · 年满周岁](条文补录101.lean#L548) · [22](内蒙古自治区公安机关警务辅助人员条例.lean#L28) · [第 23 条 · 任一情形](条文补录001.lean#L748) · [第 24 条 · 义务](行为规范003.lean#L456) · [第 25 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 26 条 · 分项义务](条文补录301.lean#L305) · [第 27 条 · 义务](行为规范003.lean#L460) · [第 28 条 · 义务](行为规范003.lean#L464) · [第 29 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 30 条 · 义务](行为规范003.lean#L468) · [第 31 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 32 条 · 条件许可行为](条文补录901.lean#L298) · [第 33 条 · 首项明确行为的禁止行为](条文补录18401.lean#L62) · [第 34 条 · 义务](行为规范003.lean#L472) · [第 35 条 · 义务](行为规范003.lean#L476) · [第 36 条 · 义务](行为规范003.lean#L480) · [第 37 条 · 义务](行为规范003.lean#L484) · [第 38 条 · 并列义务](条文补录401.lean#L353) · [第 39 条 · 条件义务](条文补录401.lean#L366) · [第 40 条 · 前件合读与选择办理](条文补录15301.lean#L443) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 44 条 · 罚款区间](数值规则.lean#L189) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 47 条 · 何时开始施行](条文补录001.lean#L769) |
| [内蒙古自治区公证条例](原文/内蒙古自治区公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [3](内蒙古自治区公证条例.lean#L11) · [4](内蒙古自治区公证条例.lean#L46) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 6 条 · 并列原则核对](条文补录1401.lean#L104) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 8 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L300) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 义务](行为规范003.lean#L491) · [第 11 条 · 义务](行为规范003.lean#L495) · [第 12 条 · 禁止行为](条文补录001.lean#L782) · [第 13 条 · 分项禁止](条文补录301.lean#L324) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 15 条 · 清单许可适用](条文补录2001.lean#L181) · [第 16 条 · 义务](行为规范003.lean#L499) · [第 17 条 · 首项明确行为的选择办理](条文补录18401.lean#L79) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 19 条 · 义务](行为规范003.lean#L503) · [第 20 条 · 符合要求核对](条文补录3801.lean#L54) · [第 21 条 · 义务](行为规范003.lean#L507) · [第 22 条 · 直接负责事项](条文补录801.lean#L356) · [第 23 条 · 义务](行为规范003.lean#L511) · [第 24 条 · 义务](行为规范003.lean#L515) · [第 25 条 · 义务](行为规范003.lean#L519) · [第 26 条 · 义务](行为规范003.lean#L523) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 28 条 · 罚款区间](数值规则.lean#L202) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 30 条 · 何时开始施行](条文补录14201.lean#L427) |
| [内蒙古自治区公路工程质量监督条例](原文/内蒙古自治区公路工程质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 义务](行为规范003.lean#L530) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 并列三项任务](条文补录1101.lean#L156) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 9 条 · 义务](行为规范003.lean#L534) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L312) · [第 12 条 · 义务](行为规范003.lean#L538) · [第 13 条 · 义务](行为规范003.lean#L542) · [第 14 条 · 义务](行为规范003.lean#L546) · [第 15 条 · 阶段义务](条文补录501.lean#L262) · [第 16 条 · 及时办理](条文补录1201.lean#L234) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 18 条 · 义务限定核对·时机与频次](条文补录10001.lean#L75) · [第 19 条 · 义务](行为规范003.lean#L550) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 21 条 · 义务](行为规范003.lean#L554) · [第 22 条 · 义务](行为规范003.lean#L558) · [23](内蒙古自治区公路工程质量监督条例.lean#L11) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 25 条 · 并列行为核对](条文补录2301.lean#L138) · [第 26 条 · 义务](行为规范003.lean#L562) · [第 27 条 · 条件义务](条文补录401.lean#L379) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 30 条 · 义务](行为规范003.lean#L566) · [第 31 条 · 义务](行为规范003.lean#L570) · [第 32 条 · 义务](行为规范003.lean#L574) · [第 33 条 · 义务](行为规范003.lean#L578) · [第 34 条 · 分句条件义务](条文补录601.lean#L261) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 36 条 · 并列行为核对](条文补录2301.lean#L152) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [39](内蒙古自治区公路工程质量监督条例.lean#L27) · [第 40 条 · 义务](行为规范003.lean#L582) · [第 41 条 · 义务](行为规范003.lean#L586) · [第 42 条 · 普遍禁止](条文补录701.lean#L131) · [第 43 条 · 条件义务](条文补录401.lean#L392) · [第 44 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 45 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 47 条 · 罚款区间](条文补录001.lean#L804) · [第 48 条 · 罚款区间](条文补录001.lean#L821) · [第 49 条 · 罚款区间](条文补录001.lean#L838) · [第 50 条 · 罚款区间](数值规则.lean#L219) · [第 51 条 · 罚款区间](条文补录001.lean#L851) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 54 条 · 何时开始施行](条文补录14201.lean#L444) |
| [内蒙古自治区公路条例](原文/内蒙古自治区公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L237) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范003.lean#L593) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L355) · [第 7 条 · 义务](行为规范003.lean#L597) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 9 条 · 办理程度核对](条文补录2501.lean#L221) · [第 10 条 · 数量下限](条文补录101.lean#L564) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 14 条 · 义务](行为规范003.lean#L601) · [第 15 条 · 直接负责事项](条文补录801.lean#L401) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 17 条 · 义务](行为规范003.lean#L605) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 19 条 · 义务](行为规范003.lean#L609) · [第 20 条 · 义务](行为规范003.lean#L613) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 23 条 · 条件义务](条文补录401.lean#L405) · [24](内蒙古自治区公路条例.lean#L11) · [第 25 条 · 数量下限](条文补录101.lean#L577) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 27 条 · 必经手续要求](条文补录3501.lean#L13) · [第 28 条 · 义务](行为规范003.lean#L617) · [第 29 条 · 义务](行为规范003.lean#L621) · [第 30 条 · 数量下限](条文补录101.lean#L588) · [第 31 条 · 会同分工核对](条文补录4401.lean#L12) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 33 条 · 义务](行为规范003.lean#L625) · [第 34 条 · 分项义务](条文补录301.lean#L352) · [第 35 条 · 条件义务](条文补录401.lean#L418) · [第 36 条 · 期限余量](数值规则.lean#L232) · [第 37 条 · 义务](行为规范003.lean#L629) · [第 38 条 · 分项义务](条文补录301.lean#L370) · [第 39 条 · 依规办理核对](条文补录3801.lean#L68) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [41](内蒙古自治区公路条例.lean#L38) · [第 42 条 · 普遍禁止](条文补录701.lean#L144) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 44 条 · 条件许可行为](条文补录901.lean#L311) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 46 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L10) · [第 47 条 · 何时开始施行](条文补录14201.lean#L458) |
| [内蒙古自治区养老服务条例](原文/内蒙古自治区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适应关系核对](条文补录2701.lean#L116) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 并列两项任务](条文补录1101.lean#L169) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L273) · [10](内蒙古自治区养老服务条例.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L636) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 14 条 · 义务](行为规范003.lean#L640) · [第 15 条 · 两项禁止](条文补录601.lean#L287) · [第 16 条 · 义务](行为规范003.lean#L644) · [第 17 条 · 义务](行为规范003.lean#L648) · [第 18 条 · 义务](行为规范003.lean#L652) · [第 19 条 · 义务](行为规范003.lean#L656) · [第 20 条 · 并列两项任务](条文补录1101.lean#L182) · [第 21 条 · 义务](行为规范003.lean#L660) · [第 22 条 · 义务](行为规范003.lean#L664) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 25 条 · 并列两项任务](条文补录1101.lean#L195) · [第 26 条 · 义务](行为规范003.lean#L668) · [第 27 条 · 义务](行为规范003.lean#L672) · [第 28 条 · 义务](行为规范003.lean#L676) · [第 29 条 · 义务](行为规范003.lean#L680) · [第 30 条 · 条件义务](条文补录401.lean#L431) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 32 条 · 义务](行为规范003.lean#L684) · [第 33 条 · 按项核对政策支持](条文补录14203.lean#L63) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 37 条 · 并列两项任务](条文补录1101.lean#L208) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 40 条 · 义务](行为规范003.lean#L688) · [第 41 条 · 鼓励事项](条文补录1501.lean#L348) · [第 42 条 · 义务](行为规范003.lean#L692) · [第 43 条 · 义务](行为规范003.lean#L696) · [第 44 条 · 义务](行为规范003.lean#L700) · [第 45 条 · 义务](行为规范003.lean#L704) · [第 46 条 · 义务](行为规范003.lean#L708) · [第 47 条 · 义务](行为规范003.lean#L712) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 49 条 · 义务](行为规范003.lean#L716) · [第 50 条 · 禁止行为](条文补录001.lean#L864) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 52 条 · 明示途径核对](条文补录2701.lean#L129) · [第 53 条 · 义务](行为规范003.lean#L720) · [第 54 条 · 义务](行为规范003.lean#L724) · [第 55 条 · 义务](行为规范003.lean#L728) · [第 56 条 · 义务](行为规范003.lean#L732) · [第 57 条 · 义务](行为规范003.lean#L736) · [第 58 条 · 条件许可行为](条文补录901.lean#L324) · [第 59 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 61 条 · 义务](行为规范003.lean#L740) · [第 62 条 · 义务](行为规范003.lean#L744) · [第 63 条 · 并列行为核对](条文补录2301.lean#L166) · [第 64 条 · 义务](行为规范003.lean#L748) · [第 65 条 · 义务](行为规范003.lean#L752) · [第 66 条 · 行动合法性核对](条文补录2501.lean#L247) · [第 67 条 · 义务](行为规范003.lean#L756) · [第 68 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 69 条 · 义务](行为规范003.lean#L760) · [第 70 条 · 义务](行为规范003.lean#L764) · [第 71 条 · 义务](行为规范003.lean#L768) · [第 72 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 73 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 74 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 75 条 · 倍数罚款](条文补录101.lean#L599) · [第 76 条 · 罚款区间](条文补录001.lean#L881) · [第 77 条 · 罚款区间](数值规则.lean#L245) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L364) · [79](内蒙古自治区养老服务条例.lean#L27) · [第 80 条 · 何时开始施行](条文补录14201.lean#L472) |
| [内蒙古自治区农业节水灌溉条例](原文/内蒙古自治区农业节水灌溉条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L463) · [第 4 条 · 办事时间与组织方式的限定](条文补录36401.lean#L10) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L97) · [第 6 条 · 义务](行为规范001.lean#L467) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L471) · [第 9 条 · 阶段义务](条文补录501.lean#L275) · [第 10 条 · 义务](行为规范001.lean#L475) · [第 11 条 · 并列行为核对](条文补录2301.lean#L180) · [12](内蒙古自治区农业节水灌溉条例.lean#L11) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 14 条 · 条件禁止](条文补录401.lean#L444) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L260) · [第 16 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 18 条 · 义务](行为规范001.lean#L479) · [第 19 条 · 义务](行为规范001.lean#L483) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 21 条 · 义务](行为规范001.lean#L487) · [第 22 条 · 义务](行为规范001.lean#L491) · [第 23 条 · 并列两项任务](条文补录1101.lean#L221) · [第 24 条 · 周期办理](条文补录1201.lean#L286) · [第 25 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 27 条 · 制定编制主体](条文补录2201.lean#L311) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 29 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L33) · [第 30 条 · 普遍禁止](条文补录701.lean#L157) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L161) · [第 32 条 · 罚款上限](条文补录101.lean#L613) · [33](内蒙古自治区农业节水灌溉条例.lean#L36) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 36 条 · 何时开始施行](条文补录14201.lean#L486) |
| [内蒙古自治区农作物种子条例](原文/内蒙古自治区农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15003.lean#L11) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 4 条 · 各级职责](条文补录701.lean#L170) · [第 5 条 · 义务](行为规范003.lean#L775) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 7 条 · 义务](行为规范003.lean#L779) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L146) · [第 9 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 10 条 · 制度运行与推行核对](条文补录14809.lean#L11) · [第 11 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 13 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 14 条 · 及时办理](条文补录1201.lean#L312) · [第 15 条 · 制定编制主体](条文补录2201.lean#L324) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 17 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L45) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 19 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 20 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L41) · [第 21 条 · 规定要求核对](条文补录1401.lean#L117) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 23 条 · 办理管理主体](条文补录2201.lean#L337) · [第 24 条 · 列举情形之一](条文补录301.lean#L391) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [26](内蒙古自治区农作物种子条例.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L457) · [第 28 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 29 条 · 条件许可行为](条文补录901.lean#L337) · [第 30 条 · 数量下限](条文补录101.lean#L624) · [31](内蒙古自治区农作物种子条例.lean#L29) · [第 32 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 33 条 · 义务](行为规范003.lean#L783) · [第 34 条 · 义务](行为规范003.lean#L787) · [第 35 条 · 并列三项任务](条文补录1101.lean#L234) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 37 条 · 两项措施逐项核对](条文补录10401.lean#L259) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 39 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 40 条 · 义务](行为规范003.lean#L791) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 42 条 · 罚款区间](条文补录001.lean#L894) · [第 43 条 · 罚款区间](数值规则.lean#L264) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 46 条 · 何时开始施行](条文补录14201.lean#L500) |
| [内蒙古自治区农村牧区公路条例](原文/内蒙古自治区农村牧区公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L403) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14807.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 5 条 · 义务](行为规范003.lean#L798) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 7 条 · 职责分工事项](条文补录801.lean#L431) · [第 8 条 · 义务](行为规范003.lean#L802) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 10 条 · 适应关系核对](条文补录2701.lean#L155) · [第 11 条 · 制定编制主体](条文补录2201.lean#L350) · [第 12 条 · 适应关系核对](条文补录2701.lean#L168) · [第 13 条 · 并列行为核对](条文补录2301.lean#L194) · [第 14 条 · 义务](行为规范003.lean#L806) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L90) · [16](内蒙古自治区农村牧区公路条例.lean#L11) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 20 条 · 条件义务](条文补录401.lean#L470) · [第 21 条 · 可选办理方式](条文补录3101.lean#L362) · [第 22 条 · 决定审批主体](条文补录2201.lean#L363) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 25 条 · 条件禁止](条文补录401.lean#L483) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 28 条 · 义务](行为规范003.lean#L810) · [第 29 条 · 义务](行为规范003.lean#L814) · [第 30 条 · 义务](行为规范003.lean#L818) · [第 31 条 · 授权范围和办理记录](条文补录10901.lean#L114) · [第 32 条 · 义务](行为规范003.lean#L822) · [第 33 条 · 数量下限](条文补录101.lean#L635) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L198) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 37 条 · 义务](行为规范003.lean#L826) · [第 38 条 · 鼓励事项](条文补录1501.lean#L376) · [第 39 条 · 义务](行为规范003.lean#L830) · [第 40 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L7) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 42 条 · 义务](行为规范003.lean#L834) · [第 43 条 · 组织实施主体](条文补录2201.lean#L376) · [第 44 条 · 条件义务](条文补录401.lean#L496) · [第 45 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 46 条 · 义务](行为规范003.lean#L838) · [第 47 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 48 条 · 义务](行为规范003.lean#L842) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 50 条 · 并列两项任务](条文补录1101.lean#L247) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 53 条 · 鼓励事项](条文补录1501.lean#L390) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 55 条 · 并列原则核对](条文补录1401.lean#L130) · [第 56 条 · 有外部责任规定时转引](条文补录10501.lean#L202) · [第 57 条 · 罚款上限](条文补录101.lean#L646) · [第 58 条 · 任一情形](条文补录001.lean#L909) · [59](内蒙古自治区农村牧区公路条例.lean#L27) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 61 条 · 何时开始施行](条文补录14201.lean#L514) |
| [内蒙古自治区农村牧区扶贫开发条例](原文/内蒙古自治区农村牧区扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c) | 50 | [第 1 条 · 制定目的与本地前提核对](条文补录14804.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14819.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 4 条 · 义务](行为规范001.lean#L498) · [第 5 条 · 义务](行为规范001.lean#L502) · [第 6 条 · 制度运行与推行核对](条文补录14809.lean#L26) · [第 7 条 · 适用语境与履行义务](条文补录14820.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L506) · [第 9 条 · 同句分段核对义务与义务](条文补录14812.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L510) · [第 11 条 · 选项中的两项关联记录](条文补录14806.lean#L12) · [第 12 条 · 农村牧区扶贫开发主要对象](条文补录38202.lean#L7) · [第 13 条 · 范围含有明示项目](条文补录21201.lean#L78) · [第 14 条 · 列举首项与共同条件之按项核对办理规定](条文补录18701.lean#L33) · [第 15 条 · 列举首项与共同条件之按项核对办理规定](条文补录18701.lean#L54) · [16](内蒙古自治区农村牧区扶贫开发条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L514) · [第 18 条 · 义务](行为规范001.lean#L518) · [第 19 条 · 义务履行逐份记录核对](条文补录14817.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L522) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L526) · [第 23 条 · 义务](行为规范001.lean#L530) · [第 24 条 · 义务](行为规范001.lean#L534) · [第 25 条 · 义务](行为规范001.lean#L538) · [第 26 条 · 义务](行为规范001.lean#L542) · [第 27 条 · 义务](行为规范001.lean#L546) · [第 28 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L544) · [第 29 条 · 工作措施与目标分列核对](条文补录14814.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L550) · [第 31 条 · 义务](行为规范001.lean#L554) · [第 32 条 · 农村牧区公益建设项目配套取消](条文补录40201.lean#L7) · [33](内蒙古自治区农村牧区扶贫开发条例.lean#L35) · [第 34 条 · 义务](行为规范001.lean#L558) · [第 35 条 · 机构身份与应办事项记录](条文补录14811.lean#L28) · [第 36 条 · 义务限定核对·依据或标准](条文补录14815.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L562) · [第 38 条 · 义务](行为规范001.lean#L566) · [第 39 条 · 适用语境与禁止行为](条文补录14820.lean#L28) · [第 40 条 · 转引依据与办理记录](条文补录14808.lean#L10) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 42 条 · 机构身份与应办事项记录](条文补录14811.lean#L46) · [第 43 条 · 义务](行为规范001.lean#L570) · [第 44 条 · 适用语境与行使权利](条文补录14820.lean#L45) · [第 45 条 · 责令事项及前提核对](条文补录14803.lean#L11) · [第 46 条 · 两处明示条件及对应事项核对](条文补录14802.lean#L12) · [第 47 条 · 责令事项及前提核对](条文补录14803.lean#L29) · [第 48 条 · 责令事项及前提核对](条文补录14803.lean#L47) · [第 49 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 50 条 · 何时开始施行](条文补录18101.lean#L14) |
| [内蒙古自治区农村牧区饮用水供水条例](原文/内蒙古自治区农村牧区饮用水供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 义务](行为规范001.lean#L577) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 6 条 · 直接负责事项](条文补录801.lean#L446) · [第 7 条 · 鼓励事项](条文补录1501.lean#L404) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 必经手续要求](条文补录3501.lean#L27) · [第 10 条 · 阶段义务](条文补录501.lean#L288) · [第 11 条 · 标准规范核对](条文补录1401.lean#L143) · [第 12 条 · 分句条件义务](条文补录601.lean#L313) · [第 13 条 · 阶段义务](条文补录501.lean#L301) · [第 14 条 · 并列行为核对](条文补录2301.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L581) · [第 16 条 · 及时办理](条文补录1201.lean#L338) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 18 条 · 规定要求核对](条文补录1401.lean#L156) · [第 19 条 · 义务](行为规范001.lean#L585) · [第 20 条 · 提前量](条文补录101.lean#L659) · [第 21 条 · 普遍禁止](条文补录701.lean#L183) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L234) · [23](内蒙古自治区农村牧区饮用水供水条例.lean#L11) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 25 条 · 义务](行为规范001.lean#L589) · [26](内蒙古自治区农村牧区饮用水供水条例.lean#L25) · [第 27 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L75) · [第 28 条 · 义务](行为规范001.lean#L593) · [第 29 条 · 并列时效核对](条文补录2301.lean#L236) · [第 30 条 · 分句条件义务](条文补录601.lean#L326) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L221) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 33 条 · 何时开始施行](条文补录14201.lean#L528) |
| [内蒙古自治区农牧业机械化促进条例](原文/内蒙古自治区农牧业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 5 条 · 义务](行为规范003.lean#L849) · [第 6 条 · 义务](行为规范003.lean#L853) · [第 7 条 · 直接负责事项](条文补录801.lean#L461) · [第 8 条 · 义务](行为规范003.lean#L857) · [第 9 条 · 义务](行为规范003.lean#L861) · [10](内蒙古自治区农牧业机械化促进条例.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L865) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 13 条 · 标准规范核对](条文补录1401.lean#L169) · [第 14 条 · 并列行为核对](条文补录2301.lean#L250) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L376) · [第 16 条 · 职责分工事项](条文补录801.lean#L476) · [第 17 条 · 义务](行为规范003.lean#L869) · [18](内蒙古自治区农牧业机械化促进条例.lean#L30) · [第 19 条 · 标准规范核对](条文补录1401.lean#L182) · [第 20 条 · 鼓励事项](条文补录1501.lean#L418) · [第 21 条 · 义务](行为规范003.lean#L873) · [第 22 条 · 义务](行为规范003.lean#L877) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 24 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 25 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L57) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L327) · [第 27 条 · 义务](行为规范003.lean#L881) · [第 28 条 · 义务](行为规范003.lean#L885) · [第 29 条 · 义务](行为规范003.lean#L889) · [第 30 条 · 义务](行为规范003.lean#L893) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 32 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 33 条 · 农牧业机械免征养路费](条文补录38203.lean#L7) · [第 34 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L194) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 37 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L373) · [第 40 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 42 条 · 逐项要求的履行记录](条文补录12801.lean#L199) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L342) · [第 44 条 · 义务](行为规范003.lean#L897) · [第 45 条 · 制定编制主体](条文补录2201.lean#L389) · [第 46 条 · 罚款区间](条文补录001.lean#L924) · [第 47 条 · 罚款区间](数值规则.lean#L277) · [第 48 条 · 罚款区间](条文补录001.lean#L937) · [第 49 条 · 罚款区间](条文补录001.lean#L950) · [第 50 条 · 罚款区间](条文补录001.lean#L963) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 52 条 · 何时开始施行](条文补录14201.lean#L542) |
| [内蒙古自治区农用薄膜污染防治条例](原文/内蒙古自治区农用薄膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L252) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [6](内蒙古自治区农用薄膜污染防治条例.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 8 条 · 规定要求核对](条文补录1401.lean#L195) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 11 条 · 义务](行为规范003.lean#L904) · [第 12 条 · 义务](行为规范003.lean#L908) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 18 条 · 义务](行为规范003.lean#L912) · [第 19 条 · 义务](行为规范003.lean#L916) · [第 20 条 · 义务](行为规范003.lean#L920) · [第 21 条 · 并列四项任务](条文补录1101.lean#L260) · [第 22 条 · 义务](行为规范003.lean#L924) · [第 23 条 · 义务](行为规范003.lean#L928) · [第 24 条 · 义务](行为规范003.lean#L932) · [25](内蒙古自治区农用薄膜污染防治条例.lean#L32) · [第 26 条 · 罚款区间](数值规则.lean#L290) · [第 27 条 · 罚款区间](条文补录001.lean#L976) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 30 条 · 何时开始施行](条文补录14201.lean#L556) |
| [内蒙古自治区出生缺陷防治条例](原文/内蒙古自治区出生缺陷防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L267) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 义务](行为规范003.lean#L939) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 8 条 · 义务](行为规范003.lean#L943) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [13](内蒙古自治区出生缺陷防治条例.lean#L11) · [第 14 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L61) · [第 15 条 · 义务](行为规范003.lean#L947) · [第 16 条 · 义务](行为规范003.lean#L951) · [第 17 条 · 条件义务](条文补录401.lean#L509) · [第 18 条 · 义务](行为规范003.lean#L955) · [19](内蒙古自治区出生缺陷防治条例.lean#L28) · [第 20 条 · 并列两项任务](条文补录1101.lean#L273) · [第 21 条 · 义务](行为规范003.lean#L959) · [第 22 条 · 义务](行为规范003.lean#L963) · [第 23 条 · 义务](行为规范003.lean#L967) · [第 24 条 · 义务](行为规范003.lean#L971) · [第 25 条 · 义务](行为规范003.lean#L975) · [第 26 条 · 并列三项任务](条文补录1101.lean#L286) · [第 27 条 · 并列三项任务](条文补录1101.lean#L299) · [第 28 条 · 义务](行为规范003.lean#L979) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L240) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 32 条 · 何时开始施行](条文补录001.lean#L989) |
| [内蒙古自治区动物防疫条例](原文/内蒙古自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99) | 57 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [3](内蒙古自治区动物防疫条例.lean#L11) · [4](内蒙古自治区动物防疫条例.lean#L28) · [第 5 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [第 6 条 · 义务](行为规范003.lean#L986) · [第 7 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 8 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 10 条 · 报请办理环节与受文机关](条文补录29201.lean#L26) · [第 11 条 · 并列义务](条文补录401.lean#L522) · [第 12 条 · 义务](行为规范003.lean#L990) · [第 13 条 · 义务](行为规范003.lean#L994) · [第 14 条 · 并列义务](条文补录401.lean#L535) · [第 15 条 · 明确要求的前件与履行记录](条文补录17201.lean#L66) · [第 16 条 · 义务](行为规范003.lean#L998) · [第 17 条 · 义务](行为规范003.lean#L1002) · [第 18 条 · 行为限制对象与共同例外](条文补录27201.lean#L51) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 20 条 · 义务](行为规范003.lean#L1006) · [第 21 条 · 义务](行为规范003.lean#L1010) · [第 22 条 · 义务](行为规范003.lean#L1014) · [第 23 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 24 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L71) · [第 25 条 · 条件义务](条文补录401.lean#L548) · [第 26 条 · 阶段义务](条文补录501.lean#L314) · [第 27 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L58) · [第 28 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 29 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L24) · [第 30 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 31 条 · 义务](行为规范003.lean#L1018) · [第 32 条 · 定点屠宰的行政适用范围](条文补录42001.lean#L6) · [第 33 条 · 并列行为核对](条文补录2301.lean#L264) · [第 34 条 · 条件义务](条文补录401.lean#L561) · [第 35 条 · 义务](行为规范003.lean#L1022) · [第 36 条 · 禁止行为](条文补录001.lean#L1002) · [第 37 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 39 条 · 义务](行为规范003.lean#L1026) · [第 40 条 · 条件禁止](条文补录401.lean#L574) · [第 41 条 · 事项发生阶段核对](条文补录7001.lean#L116) · [第 42 条 · 义务](行为规范003.lean#L1030) · [第 43 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 44 条 · 义务](行为规范003.lean#L1034) · [第 45 条 · 及时办理](条文补录1201.lean#L377) · [第 46 条 · 义务](行为规范003.lean#L1038) · [第 47 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [第 48 条 · 义务](行为规范003.lean#L1042) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 50 条 · 义务](行为规范003.lean#L1046) · [第 51 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 52 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L10) · [第 53 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 54 条 · 罚款区间](条文补录001.lean#L1022) · [第 55 条 · 罚款区间](数值规则.lean#L303) · [第 56 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 57 条 · 何时开始施行](条文补录18101.lean#L28) |
| [内蒙古自治区劳动保障监察条例](原文/内蒙古自治区劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 听取职责核对](条文补录2801.lean#L247) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 6 条 · 规定要求核对](条文补录1401.lean#L208) · [7](内蒙古自治区劳动保障监察条例.lean#L11) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L216) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 10 条 · 组织实施主体](条文补录2201.lean#L402) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 12 条 · 直接负责事项](条文补录801.lean#L536) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 14 条 · 工作日数余量](条文补录001.lean#L1035) · [第 15 条 · 分项义务](条文补录301.lean#L412) · [第 16 条 · 工作日数余量](条文补录001.lean#L1053) · [第 17 条 · 列举情形之一](条文补录301.lean#L431) · [第 18 条 · 工作日数余量](条文补录001.lean#L1066) · [第 19 条 · 择一事由的触发](条文补录12801.lean#L233) · [第 20 条 · 期限余量](数值规则.lean#L316) · [第 21 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L45) · [22](内蒙古自治区劳动保障监察条例.lean#L27) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 24 条 · 责令事项核对](条文补录2601.lean#L26) · [第 25 条 · 条件许可行为](条文补录901.lean#L350) · [第 26 条 · 限期指令核对](条文补录2601.lean#L40) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 30 条 · 何时开始施行](条文补录14201.lean#L570) |
| [内蒙古自治区反家庭暴力条例](原文/内蒙古自治区反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L282) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L391) · [第 5 条 · 条件义务](条文补录401.lean#L587) · [第 6 条 · 义务](行为规范003.lean#L1053) · [第 7 条 · 分项义务](条文补录301.lean#L451) · [第 8 条 · 义务](行为规范003.lean#L1057) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [10](内蒙古自治区反家庭暴力条例.lean#L11) · [第 11 条 · 各级职责](条文补录701.lean#L196) · [第 12 条 · 义务](行为规范003.lean#L1061) · [第 13 条 · 义务](行为规范003.lean#L1065) · [14](内蒙古自治区反家庭暴力条例.lean#L26) · [第 15 条 · 指导职责核对](条文补录2801.lean#L260) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 17 条 · 义务](行为规范003.lean#L1069) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 19 条 · 条件义务](条文补录401.lean#L600) · [第 20 条 · 并列两项任务](条文补录1101.lean#L312) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 22 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 24 条 · 义务](行为规范003.lean#L1073) · [第 25 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L78) · [第 26 条 · 及时办理](条文补录1201.lean#L390) · [第 27 条 · 义务](行为规范003.lean#L1077) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L297) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 30 条 · 条件许可行为](条文补录901.lean#L363) · [第 31 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [第 32 条 · 分句条件义务](条文补录601.lean#L339) · [第 33 条 · 条件义务](条文补录401.lean#L613) · [第 34 条 · 分句条件义务](条文补录601.lean#L352) · [第 35 条 · 罚款区间](数值规则.lean#L329) · [第 36 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 37 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L65) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 39 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 40 条 · 何时开始施行](条文补录14401.lean#L42) |
| [内蒙古自治区司法鉴定管理条例](原文/内蒙古自治区司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L297) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 5 条 · 并列三项任务](条文补录1101.lean#L325) · [第 6 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 指定主体共同办理的核对](条文补录13901.lean#L367) · [第 8 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 9 条 · 鼓励事项](条文补录1501.lean#L446) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 11 条 · 义务](行为规范003.lean#L1084) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L551) · [第 13 条 · 分项义务](条文补录301.lean#L472) · [第 14 条 · 任一情形](条文补录001.lean#L1079) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 16 条 · 工作日数余量](条文补录001.lean#L1098) · [第 17 条 · 期限余量](数值规则.lean#L342) · [第 18 条 · 办理程度核对](条文补录2501.lean#L286) · [第 19 条 · 义务](行为规范003.lean#L1088) · [20](内蒙古自治区司法鉴定管理条例.lean#L11) · [第 21 条 · 列举情形之一](条文补录301.lean#L493) · [第 22 条 · 列举情形之一](条文补录301.lean#L515) · [23](内蒙古自治区司法鉴定管理条例.lean#L36) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 25 条 · 条件义务](条文补录401.lean#L626) · [第 26 条 · 任一情形](条文补录001.lean#L1113) · [第 27 条 · 工作日数余量](条文补录001.lean#L1135) · [第 28 条 · 阶段义务](条文补录501.lean#L327) · [第 29 条 · 列举情形之一](条文补录301.lean#L541) · [第 30 条 · 条件义务](条文补录401.lean#L639) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L191) · [第 33 条 · 工作日数余量](条文补录001.lean#L1150) · [第 34 条 · 分句条件义务](条文补录601.lean#L378) · [第 35 条 · 列举情形之一](条文补录301.lean#L563) · [第 36 条 · 列举情形之一](条文补录301.lean#L583) · [第 37 条 · 条件义务](条文补录401.lean#L652) · [第 38 条 · 数量下限](条文补录101.lean#L673) · [第 39 条 · 并列行为核对](条文补录2301.lean#L278) · [第 40 条 · 列举情形之一](条文补录301.lean#L605) · [第 41 条 · 条件义务](条文补录401.lean#L665) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 43 条 · 义务与禁止](条文补录601.lean#L404) · [第 44 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 47 条 · 义务](行为规范003.lean#L1092) · [第 48 条 · 义务](行为规范003.lean#L1096) · [第 49 条 · 条件权利行使](条文补录901.lean#L376) · [第 50 条 · 并列义务](条文补录401.lean#L678) · [第 51 条 · 另有规定援引核对](条文补录8001.lean#L206) · [第 52 条 · 倍数罚款](条文补录101.lean#L690) · [第 53 条 · 罚款区间](条文补录001.lean#L1164) · [第 54 条 · 罚款区间](条文补录001.lean#L1186) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 56 条 · 条件许可行为](条文补录901.lean#L389) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 58 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 59 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 60 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 61 条 · 何时开始施行](条文补录001.lean#L1207) |
| [内蒙古自治区各级人民代表大会常务委员会执法检查的规定](原文/内蒙古自治区各级人民代表大会常务委员会执法检查的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L409) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 5 条 · 义务](行为规范003.lean#L1103) · [第 6 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L233) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [9](内蒙古自治区各级人民代表大会常务委员会执法检查的规定.lean#L11) · [第 10 条 · 义务](行为规范003.lean#L1107) · [第 11 条 · 制定文件](条文补录1601.lean#L194) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L390) · [第 13 条 · 阶段义务](条文补录501.lean#L340) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L250) · [第 16 条 · 期限余量](数值规则.lean#L357) · [第 17 条 · 阶段义务](条文补录501.lean#L353) · [第 18 条 · 义务](行为规范003.lean#L1111) · [第 19 条 · 数量上限](条文补录101.lean#L704) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 21 条 · 主体许可行为](条文补录901.lean#L402) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L194) · [23](内蒙古自治区各级人民代表大会常务委员会执法检查的规定.lean#L30) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L264) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 27 条 · 条件义务](条文补录401.lean#L691) · [第 28 条 · 何时开始施行](条文补录14201.lean#L584) |
| [内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L173) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L148) · [第 7 条 · 义务](行为规范004.lean#L12) · [第 8 条 · 义务](行为规范004.lean#L16) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L427) · [10](内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L415) · [第 12 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 13 条 · 义务](行为规范004.lean#L20) · [第 14 条 · 日数余量](条文补录001.lean#L1220) · [第 15 条 · 日数余量](条文补录001.lean#L1236) · [第 16 条 · 义务](行为规范004.lean#L24) · [第 17 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 18 条 · 义务](行为规范004.lean#L28) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 20 条 · 日数余量](条文补录001.lean#L1251) · [第 21 条 · 任一情形](条文补录001.lean#L1266) · [第 22 条 · 加强工作](条文补录1701.lean#L103) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 25 条 · 期限余量](数值规则.lean#L373) · [第 26 条 · 日数余量](条文补录001.lean#L1285) · [第 27 条 · 工作日数余量](条文补录001.lean#L1299) · [第 28 条 · 日数余量](条文补录001.lean#L1314) · [第 29 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 30 条 · 加强工作](条文补录1701.lean#L116) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L278) · [32](内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L45) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 34 条 · 条件义务](条文补录401.lean#L704) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L404) · [第 36 条 · 日数余量](条文补录001.lean#L1333) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 38 条 · 日数余量](条文补录001.lean#L1347) · [第 39 条 · 择一事由和适用性核对](条文补录7901.lean#L30) · [第 40 条 · 条件许可行为](条文补录901.lean#L415) · [第 41 条 · 阶段义务](条文补录501.lean#L366) · [第 42 条 · 义务](行为规范004.lean#L36) · [第 43 条 · 义务](行为规范004.lean#L40) · [第 44 条 · 并列义务](条文补录401.lean#L717) · [第 45 条 · 义务](行为规范004.lean#L44) · [第 46 条 · 义务](行为规范004.lean#L48) · [第 47 条 · 义务](行为规范004.lean#L52) · [第 48 条 · 日数余量](条文补录001.lean#L1361) · [第 49 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L75) · [第 50 条 · 义务](行为规范004.lean#L56) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 52 条 · 义务](行为规范004.lean#L60) · [第 53 条 · 义务](行为规范004.lean#L64) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 55 条 · 何时开始施行](条文补录001.lean#L1377) |
| [内蒙古自治区各级人民代表大会选举实施细则](原文/内蒙古自治区各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef) | 59 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 并列原则分项复核](条文补录5901.lean#L221) · [第 3 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 4 条 · 组织和机构的层级门槛](条文补录36301.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 6 条 · 条件许可行为](条文补录901.lean#L428) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 10 条 · 条件义务](条文补录401.lean#L730) · [第 11 条 · 分项义务](条文补录301.lean#L624) · [第 12 条 · 选区选举工作小组人数](条文补录37103.lean#L6) · [第 13 条 · 补选、选区与表决期间](条文补录36503.lean#L8) · [第 14 条 · 决定审批主体](条文补录2201.lean#L428) · [第 15 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L74) · [第 16 条 · 日数余量](条文补录001.lean#L1390) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 18 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 19 条 · 可选行为记录](条文补录9901.lean#L202) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L569) · [第 23 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L48) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 25 条 · 选民登记所需的独立确认](条文补录33001.lean#L9) · [第 26 条 · 单一选区登记限制](条文补录29401.lean#L8) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L587) · [第 28 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 29 条 · 剥夺政治权利与两项选举权能](条文补录33002.lean#L9) · [第 30 条 · 期限余量](数值规则.lean#L387) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L292) · [32](内蒙古自治区各级人民代表大会选举实施细则.lean#L11) · [第 33 条 · 数量下限](条文补录101.lean#L715) · [第 34 条 · 禁止事项正反记录核对](条文补录9701.lean#L352) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 37 条 · 普遍禁止](条文补录701.lean#L209) · [第 38 条 · 义务](行为规范004.lean#L71) · [39](内蒙古自治区各级人民代表大会选举实施细则.lean#L32) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 42 条 · 条件许可行为](条文补录901.lean#L441) · [第 43 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 44 条 · 数量上限](条文补录101.lean#L727) · [第 45 条 · 投出票数与投票人数的上界](条文补录21801.lean#L8) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 49 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 50 条 · 禁止](行为规范004.lean#L75) · [第 51 条 · 适用语境与行使权利](条文补录13801.lean#L62) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 53 条 · 条件义务](条文补录401.lean#L743) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 55 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 56 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 57 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L79) · [第 58 条 · 及时办理](条文补录1201.lean#L416) · [第 59 条 · 何时开始施行](条文补录14201.lean#L598) |
| [内蒙古自治区呼伦湖国家级自然保护区条例](原文/内蒙古自治区呼伦湖国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L92) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 4 条 · 并列原则核对](条文补录1401.lean#L221) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 6 条 · 义务](行为规范001.lean#L600) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 8 条 · 鼓励事项](条文补录1501.lean#L460) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 11 条 · 义务](行为规范001.lean#L604) · [第 12 条 · 义务](行为规范001.lean#L608) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L325) · [第 14 条 · 制定文件](条文补录1601.lean#L220) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 17 条 · 标准规范核对](条文补录1401.lean#L234) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L445) · [第 19 条 · 义务](行为规范001.lean#L612) · [第 20 条 · 义务](行为规范001.lean#L616) · [第 21 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L620) · [第 23 条 · 义务](行为规范001.lean#L624) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 25 条 · 规划方案核对](条文补录1401.lean#L247) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 27 条 · 条件义务](条文补录401.lean#L756) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L387) · [29](内蒙古自治区呼伦湖国家级自然保护区条例.lean#L11) · [30](内蒙古自治区呼伦湖国家级自然保护区条例.lean#L27) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 32 条 · 依规办理核对](条文补录3801.lean#L110) · [第 33 条 · 义务](行为规范001.lean#L628) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 35 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 36 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L54) · [第 37 条 · 列举行为行政处分核对](条文补录3401.lean#L68) · [第 38 条 · 何时开始施行](条文补录14201.lean#L615) |
| [内蒙古自治区噪声污染防治条例](原文/内蒙古自治区噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L312) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 5 条 · 义务](行为规范004.lean#L82) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 7 条 · 义务](行为规范004.lean#L86) · [第 8 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 9 条 · 义务](行为规范004.lean#L90) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 11 条 · 及时办理](条文补录1201.lean#L429) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 14 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 15 条 · 义务](行为规范004.lean#L94) · [第 16 条 · 条件义务](条文补录401.lean#L769) · [第 17 条 · 期限余量](数值规则.lean#L400) · [第 18 条 · 提前量](条文补录101.lean#L738) · [第 19 条 · 分句条件义务](条文补录601.lean#L417) · [20](内蒙古自治区噪声污染防治条例.lean#L11) · [第 21 条 · 组织职责核对](条文补录2801.lean#L273) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L412) · [第 23 条 · 办理管理主体](条文补录2201.lean#L441) · [第 24 条 · 明示途径核对](条文补录2701.lean#L207) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 27 条 · 并列行为核对](条文补录2301.lean#L292) · [28](内蒙古自治区噪声污染防治条例.lean#L32) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 31 条 · 并列两项任务](条文补录1101.lean#L338) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 33 条 · 及时办理](条文补录1201.lean#L442) · [第 34 条 · 义务](行为规范004.lean#L98) · [第 35 条 · 加强工作](条文补录1701.lean#L129) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 37 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 38 条 · 公示公开要求](条文补录2401.lean#L167) · [第 39 条 · 义务](行为规范004.lean#L102) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L259) · [第 41 条 · 罚款区间](条文补录001.lean#L1404) · [第 42 条 · 罚款区间](条文补录001.lean#L1419) · [第 43 条 · 罚款区间](条文补录001.lean#L1435) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 45 条 · 何时开始施行](条文补录14201.lean#L629) |
| [内蒙古自治区固体废物污染防治条例](原文/内蒙古自治区固体废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L327) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L251) · [第 4 条 · 义务](行为规范004.lean#L109) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 6 条 · 义务](行为规范004.lean#L113) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 10 条 · 义务](行为规范004.lean#L117) · [第 11 条 · 义务](行为规范004.lean#L121) · [第 12 条 · 义务](行为规范004.lean#L125) · [第 13 条 · 义务](行为规范004.lean#L129) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L474) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L455) · [17](内蒙古自治区固体废物污染防治条例.lean#L11) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 19 条 · 义务](行为规范004.lean#L133) · [第 20 条 · 制度建立和完善分项核对](条文补录7201.lean#L221) · [第 21 条 · 义务](行为规范004.lean#L137) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 23 条 · 义务](行为规范004.lean#L141) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L122) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 26 条 · 及时办理](条文补录1201.lean#L468) · [第 27 条 · 及时办理](条文补录1201.lean#L481) · [第 28 条 · 义务](行为规范004.lean#L145) · [29](内蒙古自治区固体废物污染防治条例.lean#L27) · [第 30 条 · 义务](行为规范004.lean#L149) · [第 31 条 · 普遍禁止](条文补录701.lean#L222) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 34 条 · 义务](行为规范004.lean#L153) · [第 35 条 · 期限余量](数值规则.lean#L415) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 39 条 · 义务](行为规范004.lean#L157) · [第 40 条 · 条件义务](条文补录401.lean#L782) · [第 41 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L78) · [第 42 条 · 加强工作](条文补录1701.lean#L142) · [第 43 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 44 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 45 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 47 条 · 鼓励事项](条文补录1501.lean#L488) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 50 条 · 有外部责任规定时转引](条文补录10501.lean#L278) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 52 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 53 条 · 何时开始施行](条文补录14201.lean#L643) |
| [内蒙古自治区国有土地上房屋征收与补偿条例](原文/内蒙古自治区国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L342) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 直接负责事项](条文补录801.lean#L566) · [第 5 条 · 主体许可行为](条文补录901.lean#L454) · [第 6 条 · 义务](行为规范004.lean#L164) · [第 7 条 · 及时办理](条文补录1201.lean#L507) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L250) · [第 9 条 · 规划方案核对](条文补录1401.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L795) · [第 11 条 · 数量上限](条文补录101.lean#L750) · [第 12 条 · 事后履责分支核对](条文补录3701.lean#L320) · [第 13 条 · 数量下限](条文补录101.lean#L762) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 15 条 · 组织职责核对](条文补录2801.lean#L286) · [16](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 18 条 · 日数余量](条文补录001.lean#L1450) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 20 条 · 可选办理方式](条文补录3101.lean#L418) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 22 条 · 期限余量](数值规则.lean#L432) · [第 23 条 · 所列节点之后的承办核对](条文补录10601.lean#L165) · [第 24 条 · 日数余量](条文补录001.lean#L1464) · [25](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L28) · [第 26 条 · 条件许可行为](条文补录901.lean#L467) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L190) · [28](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L58) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L325) · [30](内蒙古自治区国有土地上房屋征收与补偿条例.lean#L73) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 32 条 · 比例上限](条文补录101.lean#L779) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 34 条 · 条件义务](条文补录401.lean#L808) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 37 条 · 数量下限](条文补录101.lean#L793) · [第 38 条 · 普遍禁止](条文补录701.lean#L235) · [第 39 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L52) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 41 条 · 义务](行为规范004.lean#L168) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 43 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 44 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 46 条 · 罚款区间](条文补录001.lean#L1479) · [第 47 条 · 何时开始施行](条文补录14201.lean#L657) |
| [内蒙古自治区国防教育条例](原文/内蒙古自治区国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13) | 16 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L10) · [第 2 条 · 按并列称谓核对人员和机关范围](条文补录32009.lean#L8) · [第 3 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 4 条 · 教育方式结合与方针要素](条文补录32501.lean#L8) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录32009.lean#L29) · [第 6 条 · 地方工作方针中的主次和定位](条文补录34501.lean#L9) · [第 7 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 8 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 9 条 · 列举的两种以上主体身份](条文补录32002.lean#L23) · [第 10 条 · 义务](行为规范001.lean#L635) · [11](内蒙古自治区国防教育条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L639) · [13](内蒙古自治区国防教育条例.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L643) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 16 条 · 何时开始施行](条文补录32004.lean#L14) |
| [内蒙古自治区土壤污染防治条例](原文/内蒙古自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L357) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 4 条 · 明示途径核对](条文补录2701.lean#L220) · [第 5 条 · 义务](行为规范001.lean#L650) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 7 条 · 义务](行为规范001.lean#L654) · [第 8 条 · 义务](行为规范001.lean#L658) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 10 条 · 义务](行为规范001.lean#L662) · [第 11 条 · 分项义务](条文补录301.lean#L671) · [第 12 条 · 及时办理](条文补录1201.lean#L546) · [13](内蒙古自治区土壤污染防治条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L666) · [第 15 条 · 条件义务](条文补录401.lean#L847) · [第 16 条 · 加强工作](条文补录1701.lean#L168) · [第 17 条 · 加强工作](条文补录1701.lean#L181) · [第 18 条 · 办理管理主体](条文补录2201.lean#L454) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 20 条 · 会同办理](条文补录1201.lean#L572) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 23 条 · 及时办理](条文补录1201.lean#L585) · [第 24 条 · 义务](行为规范001.lean#L670) · [第 25 条 · 加强工作](条文补录1701.lean#L194) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 28 条 · 条件义务](条文补录401.lean#L860) · [第 29 条 · 会同办理](条文补录1201.lean#L598) · [第 30 条 · 义务](行为规范001.lean#L674) · [第 31 条 · 分项义务](条文补录301.lean#L691) · [第 32 条 · 并列义务](条文补录401.lean#L873) · [33](内蒙古自治区土壤污染防治条例.lean#L37) · [第 34 条 · 编制文件](条文补录1601.lean#L233) · [第 35 条 · 义务](行为规范001.lean#L678) · [第 36 条 · 列举情形之一](条文补录301.lean#L711) · [第 37 条 · 明确事项核对](条文补录3001.lean#L64) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 39 条 · 义务](行为规范001.lean#L682) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L297) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 42 条 · 何时开始施行](条文补录14201.lean#L671) |
| [内蒙古自治区地下水保护和管理条例](原文/内蒙古自治区地下水保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L372) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 5 条 · 义务](行为规范004.lean#L238) · [第 6 条 · 直接负责事项](条文补录801.lean#L611) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 10 条 · 工作日数余量](条文补录001.lean#L1511) · [11](内蒙古自治区地下水保护和管理条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L886) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 14 条 · 分项义务](条文补录301.lean#L732) · [第 15 条 · 条件义务](条文补录401.lean#L899) · [第 16 条 · 任一情形](条文补录001.lean#L1530) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 18 条 · 条件义务](条文补录401.lean#L912) · [第 19 条 · 条件义务](条文补录401.lean#L925) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 21 条 · 义务](行为规范004.lean#L242) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [23](内蒙古自治区地下水保护和管理条例.lean#L39) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 25 条 · 义务](行为规范004.lean#L246) · [第 26 条 · 义务](行为规范004.lean#L250) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 28 条 · 义务](行为规范004.lean#L254) · [第 29 条 · 禁止行为](条文补录001.lean#L1548) · [第 30 条 · 条件义务](条文补录401.lean#L938) · [第 31 条 · 符合要求核对](条文补录3801.lean#L124) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 33 条 · 禁止](行为规范004.lean#L258) · [第 34 条 · 事后履责分支核对](条文补录3701.lean#L348) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L316) · [第 36 条 · 罚款区间](数值规则.lean#L460) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 38 条 · 何时开始施行](条文补录14201.lean#L685) |
| [内蒙古自治区地方病防治条例](原文/内蒙古自治区地方病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 4 条 · 配合职责核对](条文补录2801.lean#L299) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 并列两项任务](条文补录1101.lean#L351) · [第 7 条 · 义务](行为规范001.lean#L689) · [第 8 条 · 直接负责事项](条文补录801.lean#L641) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 10 条 · 义务](行为规范001.lean#L693) · [第 11 条 · 义务](行为规范001.lean#L697) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 14 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L109) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 16 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 17 条 · 及时办理](条文补录1201.lean#L611) · [18](内蒙古自治区地方病防治条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L701) · [第 20 条 · 周期办理](条文补录1201.lean#L624) · [第 21 条 · 直接负责事项](条文补录801.lean#L656) · [第 22 条 · 明示办理主体与职责范围](条文补录27201.lean#L93) · [23](内蒙古自治区地方病防治条例.lean#L28) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 25 条 · 何时开始施行](条文补录14201.lean#L699) |
| [内蒙古自治区地方金融监督管理条例](原文/内蒙古自治区地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 义务](行为规范004.lean#L265) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 7 条 · 义务](行为规范004.lean#L269) · [第 8 条 · 阶段禁止](条文补录501.lean#L405) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 11 条 · 期限余量](数值规则.lean#L473) · [第 12 条 · 并列三项任务](条文补录1101.lean#L364) · [第 13 条 · 分项义务](条文补录301.lean#L753) · [第 14 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L48) · [第 15 条 · 义务](行为规范004.lean#L273) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 17 条 · 义务](行为规范004.lean#L277) · [第 18 条 · 义务](行为规范004.lean#L281) · [第 19 条 · 数量下限](条文补录101.lean#L805) · [第 20 条 · 主体许可行为](条文补录901.lean#L480) · [第 21 条 · 清单许可适用](条文补录2001.lean#L195) · [第 22 条 · 义务](行为规范004.lean#L285) · [第 23 条 · 鼓励事项](条文补录1501.lean#L502) · [第 24 条 · 义务](行为规范004.lean#L289) · [第 25 条 · 义务](行为规范004.lean#L293) · [第 26 条 · 向特定机关报告或申请](条文补录29201.lean#L44) · [第 27 条 · 义务](行为规范004.lean#L297) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 29 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 30 条 · 清单许可适用](条文补录2001.lean#L209) · [31](内蒙古自治区地方金融监督管理条例.lean#L11) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L223) · [第 33 条 · 义务](行为规范004.lean#L301) · [第 34 条 · 义务](行为规范004.lean#L305) · [第 35 条 · 义务](行为规范004.lean#L309) · [第 36 条 · 并列两项任务](条文补录1101.lean#L377) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 38 条 · 义务](行为规范004.lean#L313) · [第 39 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 40 条 · 义务](行为规范004.lean#L317) · [第 41 条 · 许可条件与方式](条文补录2101.lean#L298) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 43 条 · 罚款区间](条文补录001.lean#L1565) · [第 44 条 · 罚款区间](条文补录001.lean#L1580) · [第 45 条 · 罚款区间](条文补录001.lean#L1593) · [第 46 条 · 罚款区间](条文补录001.lean#L1606) · [第 47 条 · 罚款区间](条文补录001.lean#L1619) · [第 48 条 · 罚款区间](条文补录001.lean#L1632) · [第 49 条 · 罚款区间](条文补录001.lean#L1645) · [50](内蒙古自治区地方金融监督管理条例.lean#L35) · [第 51 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 52 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 53 条 · 何时开始施行](条文补录14201.lean#L713) |
| [内蒙古自治区城乡生活垃圾管理条例](原文/内蒙古自治区城乡生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L387) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 4 条 · 义务](行为规范004.lean#L324) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 7 条 · 明示途径核对](条文补录2701.lean#L259) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 9 条 · 并列五项任务](条文补录1101.lean#L390) · [第 10 条 · 普遍禁止](条文补录701.lean#L248) · [第 11 条 · 义务](行为规范004.lean#L328) · [第 12 条 · 义务](行为规范004.lean#L332) · [第 13 条 · 并列原则核对](条文补录1401.lean#L299) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 15 条 · 条件义务](条文补录401.lean#L951) · [第 16 条 · 义务](行为规范004.lean#L336) · [第 17 条 · 义务](行为规范004.lean#L340) · [第 18 条 · 职责分工事项](条文补录801.lean#L686) · [第 19 条 · 加强工作](条文补录1701.lean#L207) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L637) · [第 22 条 · 履行方式限定核对](条文补录6201.lean#L74) · [23](内蒙古自治区城乡生活垃圾管理条例.lean#L11) · [第 24 条 · 办理管理主体](条文补录2201.lean#L467) · [第 25 条 · 分项义务](条文补录301.lean#L774) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 27 条 · 规定要求核对](条文补录1401.lean#L312) · [第 28 条 · 分项义务](条文补录301.lean#L795) · [第 29 条 · 条件权利行使](条文补录901.lean#L493) · [第 30 条 · 分项义务](条文补录301.lean#L816) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 33 条 · 将字限定与同案行为核对](条文补录8101.lean#L176) · [第 34 条 · 义务](行为规范004.lean#L344) · [第 35 条 · 并列原则分项复核](条文补录5901.lean#L281) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 40 条 · 工作日数余量](条文补录001.lean#L1658) · [第 41 条 · 义务](行为规范004.lean#L348) · [第 42 条 · 义务](行为规范004.lean#L352) · [第 43 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 44 条 · 义务](行为规范004.lean#L356) · [45](内蒙古自治区城乡生活垃圾管理条例.lean#L34) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 47 条 · 罚款区间](条文补录001.lean#L1671) · [第 48 条 · 罚款区间](条文补录001.lean#L1684) · [第 49 条 · 罚款区间](条文补录001.lean#L1697) · [第 50 条 · 罚款区间](数值规则.lean#L492) · [第 51 条 · 罚款区间](条文补录001.lean#L1710) · [第 52 条 · 何时开始施行](条文补录14201.lean#L727) |
| [内蒙古自治区城乡规划条例](原文/内蒙古自治区城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 4 条 · 阶段义务](条文补录501.lean#L418) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 6 条 · 前件和对应事项之事后办理](条文补录19501.lean#L242) · [第 7 条 · 前件和对应事项之事后办理](条文补录19501.lean#L260) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 9 条 · 义务](行为规范004.lean#L363) · [第 10 条 · 直接负责事项](条文补录801.lean#L701) · [第 11 条 · 义务](行为规范004.lean#L367) · [第 12 条 · 义务](行为规范004.lean#L371) · [第 13 条 · 规定要求核对](条文补录1401.lean#L325) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 15 条 · 分项义务](条文补录301.lean#L837) · [第 16 条 · 决定审批主体](条文补录2201.lean#L480) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 19 条 · 主体许可行为](条文补录901.lean#L506) · [第 20 条 · 分项义务](条文补录301.lean#L861) · [第 21 条 · 阶段义务](条文补录501.lean#L431) · [第 22 条 · 义务](行为规范004.lean#L375) · [第 23 条 · 义务](行为规范004.lean#L379) · [第 24 条 · 数量下限](条文补录101.lean#L822) · [第 25 条 · 主体许可行为](条文补录901.lean#L519) · [第 26 条 · 符合要求核对](条文补录3801.lean#L152) · [第 27 条 · 组织职责核对](条文补录2801.lean#L312) · [第 28 条 · 义务](行为规范004.lean#L383) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 30 条 · 规划方案核对](条文补录1401.lean#L338) · [第 31 条 · 按项核对办理要求](条文补录14203.lean#L80) · [第 32 条 · 分项义务](条文补录301.lean#L881) · [第 33 条 · 数量上限](条文补录101.lean#L834) · [第 34 条 · 向字限定与同案行为核对](条文补录8101.lean#L191) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 37 条 · 阶段义务](条文补录501.lean#L444) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 39 条 · 数量上限](条文补录101.lean#L846) · [第 40 条 · 条件义务](条文补录401.lean#L964) · [第 41 条 · 制定编制主体](条文补录2201.lean#L493) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 43 条 · 数量上限](条文补录101.lean#L857) · [第 44 条 · 期限余量](数值规则.lean#L505) · [第 45 条 · 并列义务](条文补录401.lean#L977) · [第 46 条 · 条件禁止](条文补录401.lean#L990) · [第 47 条 · 数量上限](条文补录101.lean#L868) · [48](内蒙古自治区城乡规划条例.lean#L11) · [第 49 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 50 条 · 并列行为核对](条文补录2301.lean#L320) · [第 51 条 · 列举情形之一](条文补录301.lean#L901) · [第 52 条 · 任一情形](条文补录001.lean#L1723) · [第 53 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 54 条 · 义务](行为规范004.lean#L387) · [第 55 条 · 义务](行为规范004.lean#L391) · [第 56 条 · 义务](行为规范004.lean#L395) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 58 条 · 及时办理](条文补录1201.lean#L650) · [第 59 条 · 有外部责任规定时转引](条文补录10501.lean#L335) · [60](内蒙古自治区城乡规划条例.lean#L27) · [第 61 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 62 条 · 倍数罚款](条文补录101.lean#L879) · [第 63 条 · 倍数罚款](条文补录101.lean#L893) · [第 64 条 · 责令事项核对](条文补录2601.lean#L54) · [第 65 条 · 何时开始施行](条文补录14201.lean#L741) |
| [内蒙古自治区城市房地产开发经营管理条例](原文/内蒙古自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L191) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 直接负责事项](条文补录801.lean#L716) · [第 4 条 · 办理程度核对](条文补录2501.lean#L377) · [5](内蒙古自治区城市房地产开发经营管理条例.lean#L11) · [第 6 条 · 义务](行为规范004.lean#L402) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 8 条 · 普遍禁止](条文补录701.lean#L261) · [第 9 条 · 义务](行为规范004.lean#L406) · [第 10 条 · 规定要求核对](条文补录1401.lean#L351) · [第 11 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [12](内蒙古自治区城市房地产开发经营管理条例.lean#L38) · [第 13 条 · 日数余量](条文补录001.lean#L1740) · [第 14 条 · 比例下限](条文补录101.lean#L907) · [第 15 条 · 条件许可行为](条文补录901.lean#L532) · [第 16 条 · 日数余量](条文补录001.lean#L1753) · [第 17 条 · 日数余量](条文补录001.lean#L1767) · [第 18 条 · 义务](行为规范004.lean#L410) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 20 条 · 分句条件义务](条文补录601.lean#L469) · [第 21 条 · 期限余量](数值规则.lean#L519) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 23 条 · 并列行为核对](条文补录2301.lean#L334) · [第 24 条 · 日数余量](条文补录001.lean#L1783) · [第 25 条 · 阶段义务](条文补录501.lean#L457) · [第 26 条 · 日数余量](条文补录001.lean#L1796) · [第 27 条 · 并列义务](条文补录401.lean#L1003) · [第 28 条 · 标准规范核对](条文补录1401.lean#L364) · [第 29 条 · 阶段义务](条文补录501.lean#L470) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 31 条 · 义务与禁止](条文补录601.lean#L482) · [第 32 条 · 义务](行为规范004.lean#L414) · [第 33 条 · 分句条件义务](条文补录601.lean#L495) · [第 34 条 · 日数余量](条文补录001.lean#L1809) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 36 条 · 任一情形](条文补录001.lean#L1823) · [第 37 条 · 罚款区间](条文补录001.lean#L1838) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L221) · [第 40 条 · 何时开始施行](条文补录14201.lean#L755) |
| [内蒙古自治区城镇供热条例](原文/内蒙古自治区城镇供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L402) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L377) · [第 5 条 · 义务](行为规范004.lean#L421) · [第 6 条 · 直接负责事项](条文补录801.lean#L731) · [第 7 条 · 工作措施与目标分列核对](条文补录14814.lean#L31) · [第 8 条 · 义务](行为规范004.lean#L425) · [第 9 条 · 规划方案核对](条文补录1401.lean#L390) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 11 条 · 条件禁止](条文补录401.lean#L1016) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 14 条 · 标准规范核对](条文补录1401.lean#L403) · [15](内蒙古自治区城镇供热条例.lean#L11) · [第 16 条 · 全部条件](条文补录001.lean#L1851) · [第 17 条 · 期限余量](数值规则.lean#L532) · [第 18 条 · 日数余量](条文补录001.lean#L1872) · [第 19 条 · 义务](行为规范004.lean#L429) · [第 20 条 · 签署事项核对](条文补录3001.lean#L77) · [第 21 条 · 提前量](条文补录101.lean#L920) · [第 22 条 · 条件义务](条文补录401.lean#L1029) · [23](内蒙古自治区城镇供热条例.lean#L33) · [第 24 条 · 义务](行为规范004.lean#L433) · [第 25 条 · 条件义务](条文补录401.lean#L1042) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 28 条 · 义务](行为规范004.lean#L437) · [第 29 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 33 条 · 条件义务](条文补录401.lean#L1055) · [第 34 条 · 日数余量](条文补录001.lean#L1885) · [第 35 条 · 制定编制主体](条文补录2201.lean#L506) · [第 36 条 · 任一情形](条文补录001.lean#L1901) · [第 37 条 · 义务](行为规范004.lean#L441) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 39 条 · 分项禁止](条文补录301.lean#L924) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 41 条 · 完整引文语境下的行使权利](条文补录17801.lean#L83) · [第 42 条 · 义务](行为规范004.lean#L445) · [第 43 条 · 义务](行为规范004.lean#L449) · [第 44 条 · 义务](行为规范004.lean#L453) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L283) · [第 46 条 · 条件义务](条文补录401.lean#L1068) · [第 47 条 · 义务](行为规范004.lean#L457) · [第 48 条 · 义务](行为规范004.lean#L461) · [第 49 条 · 办理场合下的可选路径记录](条文补录14805.lean#L13) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L251) · [第 51 条 · 罚款区间](条文补录001.lean#L1917) · [第 52 条 · 罚款区间](条文补录001.lean#L1930) · [第 53 条 · 罚款区间](条文补录001.lean#L1946) · [第 54 条 · 罚款上限](条文补录101.lean#L932) · [第 55 条 · 罚款区间](条文补录001.lean#L1959) · [第 56 条 · 罚款区间](条文补录001.lean#L1972) · [第 57 条 · 罚款区间](条文补录001.lean#L1985) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 59 条 · 何时开始施行](条文补录14201.lean#L772) |
| [内蒙古自治区城镇基本医疗保险条例](原文/内蒙古自治区城镇基本医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8) | 58 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 范围含有明示项目](条文补录21201.lean#L122) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 5 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L126) · [第 6 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [8](内蒙古自治区城镇基本医疗保险条例.lean#L11) · [第 9 条 · 职责分工事项](条文补录801.lean#L746) · [第 10 条 · 参加职责核对](条文补录2801.lean#L325) · [第 11 条 · 主体许可行为](条文补录901.lean#L545) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 14 条 · 期限余量](数值规则.lean#L546) · [第 15 条 · 灵活就业参保登记申请](条文补录36901.lean#L7) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 17 条 · 适应关系核对](条文补录2701.lean#L298) · [第 18 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L677) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 22 条 · 义务](行为规范004.lean#L468) · [第 23 条 · 及时办理](条文补录1201.lean#L663) · [第 24 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [25](内蒙古自治区城镇基本医疗保险条例.lean#L45) · [第 26 条 · 条件义务](条文补录401.lean#L1081) · [第 27 条 · 明示办理依据和办理记录](条文补录10901.lean#L182) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 29 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L109) · [第 30 条 · 条件权利行使](条文补录901.lean#L558) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L695) · [第 32 条 · 会同办理](条文补录1201.lean#L676) · [第 33 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 39 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 41 条 · 分项义务](条文补录301.lean#L943) · [第 42 条 · 分项义务](条文补录301.lean#L964) · [第 43 条 · 分项义务](条文补录301.lean#L984) · [第 44 条 · 义务](行为规范004.lean#L472) · [第 45 条 · 义务](行为规范004.lean#L476) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 47 条 · 职责分工事项](条文补录801.lean#L761) · [第 48 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 49 条 · 完整引文语境下的选择办理](条文补录17801.lean#L101) · [第 50 条 · 任一情形](条文补录001.lean#L1998) · [第 51 条 · 义务](行为规范004.lean#L480) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 54 条 · 倍数罚款](条文补录101.lean#L947) · [第 55 条 · 罚款区间](条文补录001.lean#L2014) · [第 56 条 · 倍数罚款](条文补录101.lean#L961) · [第 57 条 · 倍数罚款](条文补录101.lean#L975) · [第 58 条 · 何时开始施行](条文补录14401.lean#L56) |
| [内蒙古自治区城镇绿化条例](原文/内蒙古自治区城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L417) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [第 4 条 · 义务](行为规范004.lean#L487) · [第 5 条 · 直接负责事项](条文补录801.lean#L776) · [第 6 条 · 义务](行为规范004.lean#L491) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 8 条 · 义务](行为规范004.lean#L495) · [第 9 条 · 并列义务](条文补录401.lean#L1094) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 11 条 · 会同办理](条文补录1201.lean#L715) · [第 12 条 · 社会公开](条文补录1201.lean#L728) · [第 13 条 · 会同办理](条文补录1201.lean#L741) · [第 14 条 · 禁止](行为规范004.lean#L499) · [第 15 条 · 条件义务](条文补录401.lean#L1107) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 17 条 · 条件义务](条文补录401.lean#L1120) · [第 18 条 · 并列行为核对](条文补录2301.lean#L348) · [第 19 条 · 规定要求核对](条文补录1401.lean#L416) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 23 条 · 工作措施与目标分列核对](条文补录15005.lean#L12) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 25 条 · 并列义务](条文补录401.lean#L1133) · [第 26 条 · 会同办理](条文补录1201.lean#L754) · [27](内蒙古自治区城镇绿化条例.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L545) · [29](内蒙古自治区城镇绿化条例.lean#L29) · [第 30 条 · 鼓励事项](条文补录1501.lean#L516) · [第 31 条 · 义务](行为规范004.lean#L503) · [第 32 条 · 并列义务](条文补录401.lean#L1146) · [第 33 条 · 会同分工核对](条文补录4401.lean#L28) · [第 34 条 · 禁止](行为规范004.lean#L507) · [第 35 条 · 禁止](行为规范004.lean#L511) · [第 36 条 · 条件义务](条文补录401.lean#L1159) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 38 条 · 按项核对办理规定](条文补录14203.lean#L97) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 40 条 · 工作日数余量](条文补录001.lean#L2027) · [第 41 条 · 标准规范核对](条文补录1401.lean#L429) · [第 42 条 · 条件许可行为](条文补录901.lean#L571) · [第 43 条 · 义务](行为规范004.lean#L515) · [第 44 条 · 禁止](行为规范004.lean#L519) · [第 45 条 · 禁止行为](条文补录001.lean#L2041) · [第 46 条 · 义务](行为规范004.lean#L523) · [第 47 条 · 义务](行为规范004.lean#L527) · [第 48 条 · 义务](行为规范004.lean#L531) · [第 49 条 · 有外部责任规定时转引](条文补录10501.lean#L354) · [第 50 条 · 罚款区间](数值规则.lean#L559) · [第 51 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 52 条 · 罚款区间](条文补录001.lean#L2063) · [第 53 条 · 倍数罚款](条文补录101.lean#L993) · [第 54 条 · 倍数罚款](条文补录101.lean#L1007) · [第 55 条 · 罚款区间](条文补录001.lean#L2076) · [第 56 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L119) · [第 57 条 · 条件义务](条文补录401.lean#L1172) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 59 条 · 何时开始施行](条文补录001.lean#L2097) |
| [内蒙古自治区基层综合行政执法条例](原文/内蒙古自治区基层综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L432) · [第 3 条 · 直接负责事项](条文补录801.lean#L791) · [第 4 条 · 义务](行为规范001.lean#L708) · [5](内蒙古自治区基层综合行政执法条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L806) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 8 条 · 数量下限](条文补录101.lean#L1021) · [第 9 条 · 义务](行为规范001.lean#L712) · [第 10 条 · 义务](行为规范001.lean#L716) · [第 11 条 · 义务](行为规范001.lean#L720) · [第 12 条 · 义务](行为规范001.lean#L724) · [第 13 条 · 义务](行为规范001.lean#L728) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L90) · [16](内蒙古自治区基层综合行政执法条例.lean#L33) · [第 17 条 · 义务](行为规范001.lean#L732) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 19 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 20 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L95) · [第 21 条 · 何时开始施行](条文补录14201.lean#L786) |
| [内蒙古自治区大气污染防治条例](原文/内蒙古自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L447) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 4 条 · 义务](行为规范001.lean#L739) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 6 条 · 义务](行为规范001.lean#L743) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 9 条 · 职责分工事项](条文补录801.lean#L821) · [第 10 条 · 义务](行为规范001.lean#L747) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [第 13 条 · 主体权利行使](条文补录901.lean#L584) · [14](内蒙古自治区大气污染防治条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 16 条 · 数量下限](条文补录101.lean#L1033) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 18 条 · 办理程度核对](条文补录2501.lean#L390) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 20 条 · 义务](行为规范001.lean#L751) · [第 21 条 · 公示公开要求](条文补录2401.lean#L180) · [第 22 条 · 义务](行为规范001.lean#L755) · [23](内蒙古自治区大气污染防治条例.lean#L30) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 27 条 · 义务](行为规范001.lean#L759) · [第 28 条 · 分句条件义务](条文补录601.lean#L534) · [第 29 条 · 义务](行为规范001.lean#L763) · [第 30 条 · 各级职责](条文补录701.lean#L274) · [第 31 条 · 义务](行为规范001.lean#L767) · [第 32 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 33 条 · 主体许可行为](条文补录901.lean#L597) · [第 34 条 · 分句条件义务](条文补录601.lean#L547) · [第 35 条 · 义务](行为规范001.lean#L771) · [第 36 条 · 分句条件义务](条文补录601.lean#L560) · [第 37 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 38 条 · 清单义务适用](条文补录2001.lean#L237) · [第 39 条 · 清单义务适用](条文补录2001.lean#L251) · [第 40 条 · 分句条件义务](条文补录601.lean#L573) · [第 41 条 · 义务](行为规范001.lean#L775) · [第 42 条 · 推进职责核对](条文补录2801.lean#L338) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 44 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L143) · [第 45 条 · 义务](行为规范001.lean#L779) · [第 46 条 · 义务](行为规范001.lean#L783) · [第 47 条 · 义务](行为规范001.lean#L787) · [第 48 条 · 义务](行为规范001.lean#L791) · [第 49 条 · 义务](行为规范001.lean#L795) · [第 50 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 51 条 · 义务](行为规范001.lean#L799) · [第 52 条 · 义务](行为规范001.lean#L803) · [第 53 条 · 义务](行为规范001.lean#L807) · [第 54 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 55 条 · 义务](行为规范001.lean#L811) · [第 56 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 57 条 · 义务](行为规范001.lean#L815) · [第 58 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 59 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 60 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 61 条 · 义务](行为规范001.lean#L819) · [第 62 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 63 条 · 行为限制对象与共同例外](条文补录27201.lean#L114) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 65 条 · 有外部责任规定时转引](条文补录10501.lean#L373) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 67 条 · 何时开始施行](条文补录14201.lean#L800) |
| [内蒙古自治区大青山国家级自然保护区条例](原文/内蒙古自治区大青山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207) | 33 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L126) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 5 条 · 义务](行为规范001.lean#L826) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L251) · [第 7 条 · 分工和明示地域核对](条文补录6801.lean#L130) · [第 8 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L30) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 10 条 · 组织开展活动](条文补录1701.lean#L220) · [第 11 条 · 方针原则的适用记录](条文补录21101.lean#L335) · [第 12 条 · 分句条件义务](条文补录601.lean#L586) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L447) · [14](内蒙古自治区大青山国家级自然保护区条例.lean#L11) · [15](内蒙古自治区大青山国家级自然保护区条例.lean#L40) · [第 16 条 · 义务](行为规范001.lean#L830) · [第 17 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L63) · [第 18 条 · 义务](行为规范001.lean#L834) · [第 19 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 20 条 · 及时办理](条文补录1201.lean#L767) · [第 21 条 · 条件许可行为](条文补录901.lean#L610) · [第 22 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 23 条 · 并列四项任务](条文补录1101.lean#L403) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 26 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 28 条 · 义务](行为规范001.lean#L838) · [第 29 条 · 条件义务](条文补录401.lean#L1185) · [第 30 条 · 义务](行为规范001.lean#L842) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L392) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 33 条 · 何时开始施行](条文补录14201.lean#L814) |
| [内蒙古自治区奶业高质量发展促进条例](原文/内蒙古自治区奶业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L462) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L463) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [6](内蒙古自治区奶业高质量发展促进条例.lean#L11) · [第 7 条 · 行动时效性核对](条文补录2501.lean#L403) · [第 8 条 · 义务](行为规范004.lean#L538) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 10 条 · 义务](行为规范004.lean#L542) · [第 11 条 · 义务](行为规范004.lean#L546) · [第 12 条 · 并列三项任务](条文补录1101.lean#L416) · [第 13 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 14 条 · 义务](行为规范004.lean#L550) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 16 条 · 义务](行为规范004.lean#L554) · [第 17 条 · 义务](行为规范004.lean#L558) · [第 18 条 · 义务](行为规范004.lean#L562) · [第 19 条 · 义务](行为规范004.lean#L566) · [第 20 条 · 义务](行为规范004.lean#L570) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 22 条 · 义务](行为规范004.lean#L574) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 24 条 · 义务](行为规范004.lean#L578) · [第 25 条 · 义务](行为规范004.lean#L582) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 28 条 · 义务](行为规范004.lean#L586) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 31 条 · 支持事项](条文补录1501.lean#L530) · [第 32 条 · 义务](行为规范004.lean#L590) · [第 33 条 · 鼓励和支持措施的记录](条文补录21101.lean#L354) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 36 条 · 义务](行为规范004.lean#L594) · [第 37 条 · 义务](行为规范004.lean#L598) · [第 38 条 · 义务](行为规范004.lean#L602) · [第 39 条 · 条件许可行为](条文补录901.lean#L623) · [第 40 条 · 义务](行为规范004.lean#L606) · [第 41 条 · 义务](行为规范004.lean#L610) · [第 42 条 · 义务](行为规范004.lean#L614) · [第 43 条 · 义务](行为规范004.lean#L618) · [第 44 条 · 加强工作](条文补录1701.lean#L233) · [第 45 条 · 并列两项任务](条文补录1101.lean#L429) · [第 46 条 · 义务](行为规范004.lean#L622) · [47](内蒙古自治区奶业高质量发展促进条例.lean#L29) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 49 条 · 何时开始施行](条文补录001.lean#L2110) |
| [内蒙古自治区安全生产条例](原文/内蒙古自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L79) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L144) · [第 5 条 · 义务](行为规范004.lean#L629) · [第 6 条 · 并列两项任务](条文补录1101.lean#L442) · [7](内蒙古自治区安全生产条例.lean#L11) · [第 8 条 · 义务](行为规范004.lean#L633) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 12 条 · 可选行为及其限定核对](条文补录14816.lean#L12) · [第 13 条 · 禁止行为](条文补录001.lean#L2123) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L821) · [第 15 条 · 义务](行为规范004.lean#L637) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 20 条 · 义务](行为规范004.lean#L641) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L481) · [第 22 条 · 义务](行为规范004.lean#L645) · [第 23 条 · 并列行为核对](条文补录2301.lean#L362) · [第 24 条 · 义务](行为规范004.lean#L649) · [第 25 条 · 义务](行为规范004.lean#L653) · [第 26 条 · 义务](行为规范004.lean#L657) · [第 27 条 · 并列义务](条文补录401.lean#L1198) · [第 28 条 · 义务](行为规范004.lean#L661) · [第 29 条 · 义务](行为规范004.lean#L665) · [第 30 条 · 任一情形](条文补录001.lean#L2140) · [第 31 条 · 分句条件义务](条文补录601.lean#L599) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 33 条 · 分项义务](条文补录301.lean#L1003) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 35 条 · 分句条件义务](条文补录601.lean#L612) · [第 36 条 · 义务](行为规范004.lean#L669) · [第 37 条 · 分项义务](条文补录301.lean#L1023) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 39 条 · 义务](行为规范004.lean#L673) · [第 40 条 · 义务](行为规范004.lean#L677) · [第 41 条 · 义务](行为规范004.lean#L681) · [第 42 条 · 逐项分工核对](条文补录4301.lean#L92) · [第 43 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L301) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 45 条 · 义务](行为规范004.lean#L685) · [第 46 条 · 义务](行为规范004.lean#L689) · [第 47 条 · 义务](行为规范004.lean#L693) · [第 48 条 · 义务](行为规范004.lean#L697) · [第 49 条 · 义务](行为规范004.lean#L701) · [第 50 条 · 义务](行为规范004.lean#L705) · [第 51 条 · 工作日数余量](条文补录001.lean#L2159) · [第 52 条 · 义务](行为规范004.lean#L709) · [第 53 条 · 义务](行为规范004.lean#L713) · [第 54 条 · 义务](行为规范004.lean#L717) · [第 55 条 · 义务](行为规范004.lean#L721) · [第 56 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 57 条 · 义务](行为规范004.lean#L725) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 59 条 · 并列义务](条文补录401.lean#L1211) · [第 60 条 · 义务](行为规范004.lean#L729) · [第 61 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 62 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 63 条 · 罚款区间](条文补录001.lean#L2174) · [第 64 条 · 罚款区间](条文补录001.lean#L2189) · [第 65 条 · 罚款区间](数值规则.lean#L572) · [第 66 条 · 罚款上限](条文补录101.lean#L1044) · [67](内蒙古自治区安全生产条例.lean#L37) · [第 68 条 · 何时开始施行](条文补录14201.lean#L828) |
| [内蒙古自治区宗教事务条例](原文/内蒙古自治区宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L477) · [第 3 条 · 两项禁止](条文补录601.lean#L638) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 5 条 · 规定要求核对](条文补录1401.lean#L442) · [第 6 条 · 前件合读与禁止行为](条文补录15301.lean#L857) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L540) · [第 8 条 · 义务](行为规范004.lean#L736) · [第 9 条 · 日数余量](条文补录001.lean#L2207) · [第 10 条 · 职责清单中适用项目的记录](条文补录12801.lean#L250) · [11](内蒙古自治区宗教事务条例.lean#L11) · [第 12 条 · 规定要求核对](条文补录1401.lean#L455) · [第 13 条 · 期限余量](数值规则.lean#L585) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 15 条 · 分项义务](条文补录301.lean#L1044) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 17 条 · 日数余量](条文补录001.lean#L2222) · [第 18 条 · 日数余量](条文补录001.lean#L2235) · [第 19 条 · 制定编制主体](条文补录2201.lean#L519) · [第 20 条 · 义务](行为规范004.lean#L740) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L65) · [第 22 条 · 日数余量](条文补录001.lean#L2250) · [第 23 条 · 数量上限](条文补录101.lean#L1055) · [第 24 条 · 阶段义务](条文补录501.lean#L483) · [第 25 条 · 日数余量](条文补录001.lean#L2266) · [第 26 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 28 条 · 日数余量](条文补录001.lean#L2286) · [第 29 条 · 数量上限](条文补录101.lean#L1068) · [第 30 条 · 条件义务](条文补录401.lean#L1224) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 32 条 · 首项核对明列职责](条文补录17501.lean#L54) · [第 33 条 · 制定文件](条文补录1601.lean#L337) · [第 34 条 · 分句前提与独立义务核查](条文补录19701.lean#L96) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 36 条 · 条件禁止](条文补录401.lean#L1237) · [第 37 条 · 任一情形](条文补录001.lean#L2303) · [第 38 条 · 义务](行为规范004.lean#L744) · [第 39 条 · 备案报送路径与载明机关](条文补录7801.lean#L55) · [第 40 条 · 登记备案要求](条文补录2401.lean#L193) · [第 41 条 · 规定要求核对](条文补录1401.lean#L468) · [第 42 条 · 日数余量](条文补录001.lean#L2319) · [第 43 条 · 义务](行为规范004.lean#L748) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 46 条 · 规定要求核对](条文补录1401.lean#L481) · [47](内蒙古自治区宗教事务条例.lean#L27) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 49 条 · 普遍禁止](条文补录701.lean#L287) · [第 50 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 51 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 52 条 · 条件义务](条文补录401.lean#L1250) · [第 53 条 · 清单义务适用](条文补录2001.lean#L265) · [第 54 条 · 及时办理](条文补录1201.lean#L793) · [第 55 条 · 周期办理](条文补录1201.lean#L806) · [第 56 条 · 阶段禁止](条文补录501.lean#L496) · [第 57 条 · 义务](行为规范004.lean#L752) · [第 58 条 · 分项义务](条文补录301.lean#L1063) · [第 59 条 · 分项义务](条文补录301.lean#L1084) · [第 60 条 · 倍数罚款](条文补录101.lean#L1081) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 62 条 · 同版引款前件](条文补录10201.lean#L12) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 65 条 · 同版引条前件](条文补录10201.lean#L30) · [第 66 条 · 限期指令核对](条文补录2601.lean#L68) · [第 67 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 68 条 · 何时开始施行](条文补录14201.lean#L842) |
| [内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法](原文/内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5) | 62 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 各级职责](条文补录701.lean#L300) · [第 5 条 · 直接负责事项](条文补录801.lean#L851) · [第 6 条 · 义务](行为规范004.lean#L759) · [第 7 条 · 义务](行为规范004.lean#L763) · [8](内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 10 条 · 义务](行为规范004.lean#L767) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 12 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L160) · [第 13 条 · 义务](行为规范004.lean#L771) · [第 14 条 · 义务](行为规范004.lean#L775) · [第 15 条 · 义务](行为规范004.lean#L779) · [第 16 条 · 主体许可行为](条文补录901.lean#L636) · [第 17 条 · 义务](行为规范004.lean#L783) · [第 18 条 · 义务](行为规范004.lean#L787) · [第 19 条 · 义务](行为规范004.lean#L791) · [第 20 条 · 义务](行为规范004.lean#L795) · [第 21 条 · 义务](行为规范004.lean#L799) · [第 22 条 · 义务](行为规范004.lean#L803) · [第 23 条 · 各级职责](条文补录701.lean#L313) · [第 24 条 · 义务](行为规范004.lean#L807) · [第 25 条 · 义务](行为规范004.lean#L811) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 27 条 · 义务](行为规范004.lean#L815) · [第 28 条 · 义务](行为规范004.lean#L819) · [第 29 条 · 义务](行为规范004.lean#L823) · [第 30 条 · 义务](行为规范004.lean#L827) · [第 31 条 · 义务](行为规范004.lean#L831) · [第 32 条 · 义务](行为规范004.lean#L835) · [第 33 条 · 义务](行为规范004.lean#L839) · [第 34 条 · 各级职责](条文补录701.lean#L326) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L499) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L517) · [第 37 条 · 义务](行为规范004.lean#L843) · [第 38 条 · 义务](行为规范004.lean#L847) · [第 39 条 · 义务](行为规范004.lean#L851) · [第 40 条 · 推进职责核对](条文补录2801.lean#L377) · [第 41 条 · 义务](行为规范004.lean#L855) · [第 42 条 · 义务](行为规范004.lean#L859) · [第 43 条 · 义务](行为规范004.lean#L863) · [第 44 条 · 义务](行为规范004.lean#L867) · [第 45 条 · 义务](行为规范004.lean#L871) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 47 条 · 义务](行为规范004.lean#L875) · [第 48 条 · 义务](行为规范004.lean#L879) · [第 49 条 · 义务](行为规范004.lean#L883) · [第 50 条 · 义务](行为规范004.lean#L887) · [第 51 条 · 义务](行为规范004.lean#L891) · [第 52 条 · 义务](行为规范004.lean#L895) · [第 53 条 · 义务](行为规范004.lean#L899) · [第 54 条 · 鼓励事项](条文补录1501.lean#L544) · [第 55 条 · 义务](行为规范004.lean#L903) · [56](内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法.lean#L26) · [第 57 条 · 义务](行为规范004.lean#L907) · [第 58 条 · 义务](行为规范004.lean#L911) · [第 59 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 60 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 62 条 · 何时开始施行](条文补录001.lean#L2337) |
| [内蒙古自治区实施《中华人民共和国体育法》办法](原文/内蒙古自治区实施《中华人民共和国体育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8) | 54 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 4 条 · 义务](行为规范004.lean#L918) · [第 5 条 · 职责分工事项](条文补录801.lean#L866) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 7 条 · 义务](行为规范004.lean#L922) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 10 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [第 11 条 · 义务](行为规范004.lean#L926) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 13 条 · 义务](行为规范004.lean#L930) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 15 条 · 义务](行为规范004.lean#L934) · [第 16 条 · 义务](行为规范004.lean#L938) · [第 17 条 · 政策表述与资格](条文补录1901.lean#L685) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 19 条 · 并列三项任务](条文补录1101.lean#L455) · [第 20 条 · 义务](行为规范004.lean#L942) · [第 21 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L48) · [第 22 条 · 并列三项任务](条文补录1101.lean#L468) · [第 23 条 · 义务](行为规范004.lean#L946) · [第 24 条 · 义务](行为规范004.lean#L950) · [第 25 条 · 义务](行为规范004.lean#L954) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 28 条 · 义务](行为规范004.lean#L958) · [第 29 条 · 所据情况和办理记录](条文补录10901.lean#L199) · [第 30 条 · 义务](行为规范004.lean#L962) · [第 31 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [32](内蒙古自治区实施《中华人民共和国体育法》办法.lean#L11) · [第 33 条 · 义务](行为规范004.lean#L966) · [第 34 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L492) · [第 36 条 · 加强工作](条文补录1701.lean#L246) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 38 条 · 并列四项任务](条文补录1101.lean#L481) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 40 条 · 义务](行为规范004.lean#L970) · [第 41 条 · 义务](行为规范004.lean#L974) · [第 42 条 · 义务](行为规范004.lean#L978) · [第 43 条 · 义务](行为规范004.lean#L982) · [第 44 条 · 义务](行为规范004.lean#L986) · [第 45 条 · 条件义务](条文补录401.lean#L1276) · [第 46 条 · 分句条件义务](条文补录601.lean#L651) · [第 47 条 · 并列两项任务](条文补录1101.lean#L494) · [第 48 条 · 义务](行为规范004.lean#L990) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 50 条 · 鼓励事项](条文补录1501.lean#L558) · [51](内蒙古自治区实施《中华人民共和国体育法》办法.lean#L27) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L411) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 54 条 · 何时开始施行](条文补录001.lean#L2350) |
| [内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082) | 68 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L373) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L535) · [第 5 条 · 义务](行为规范001.lean#L868) · [第 6 条 · 义务](行为规范001.lean#L872) · [第 7 条 · 义务](行为规范001.lean#L876) · [第 8 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 9 条 · 分项义务](条文补录301.lean#L1102) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 11 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 12 条 · 并列三项任务](条文补录1101.lean#L507) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 14 条 · 义务](行为规范001.lean#L880) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 16 条 · 报告报送要求](条文补录2401.lean#L206) · [第 17 条 · 条件许可行为](条文补录901.lean#L662) · [第 18 条 · 条件权利行使](条文补录901.lean#L675) · [第 19 条 · 条件许可行为](条文补录901.lean#L688) · [第 20 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 21 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 22 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 23 条 · 主体权利行使](条文补录901.lean#L701) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 25 条 · 可选办理方式](条文补录3101.lean#L446) · [第 26 条 · 数量下限](条文补录101.lean#L1118) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 28 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L216) · [第 31 条 · 主体许可行为](条文补录901.lean#L714) · [32](内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 33 条 · 及时办理](条文补录1201.lean#L832) · [第 34 条 · 主体权利行使](条文补录901.lean#L727) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 36 条 · 主体许可行为](条文补录901.lean#L740) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 38 条 · 条件权利行使](条文补录901.lean#L753) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 40 条 · 代表发言表决范围](条文补录18601.lean#L112) · [第 41 条 · 立即办理](条文补录1201.lean#L845) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 43 条 · 所据情况和办理记录](条文补录10901.lean#L250) · [第 44 条 · 数量下限](条文补录101.lean#L1130) · [第 45 条 · 直接负责事项](条文补录801.lean#L881) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 47 条 · 义务](行为规范001.lean#L884) · [第 48 条 · 义务](行为规范001.lean#L888) · [第 49 条 · 及时办理](条文补录1201.lean#L858) · [第 50 条 · 义务](行为规范001.lean#L892) · [第 51 条 · 机构定位的正向归入](条文补录21201.lean#L166) · [第 52 条 · 条件与行为同案核对](条文补录8201.lean#L56) · [53](内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L26) · [第 54 条 · 通知告知要求](条文补录2401.lean#L219) · [第 55 条 · 条件许可行为](条文补录901.lean#L766) · [第 56 条 · 阶段义务](条文补录501.lean#L509) · [第 57 条 · 阶段义务](条文补录501.lean#L522) · [第 58 条 · 义务](行为规范001.lean#L896) · [第 59 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L66) · [第 60 条 · 明示途径核对](条文补录2701.lean#L337) · [第 61 条 · 义务](行为规范001.lean#L900) · [第 62 条 · 义务](行为规范001.lean#L904) · [第 63 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 64 条 · 主体权利行使](条文补录901.lean#L779) · [第 65 条 · 列举情形之一](条文补录301.lean#L1125) · [第 66 条 · 列举情形之一](条文补录301.lean#L1143) · [第 67 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L90) · [第 68 条 · 何时开始施行](条文补录14201.lean#L873) |
| [内蒙古自治区实施《中华人民共和国农村土地承包法》办法](原文/内蒙古自治区实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d) | 46 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L492) · [第 3 条 · 直接负责事项](条文补录801.lean#L896) · [第 4 条 · 义务](行为规范004.lean#L997) · [第 5 条 · 可选行为及其限定核对](条文补录7601.lean#L572) · [第 6 条 · 触发事实下的禁令记录](条文补录12301.lean#L13) · [第 7 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [9](内蒙古自治区实施《中华人民共和国农村土地承包法》办法.lean#L11) · [第 10 条 · 明示规范层次和符合性](条文补录34601.lean#L10) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L206) · [第 12 条 · 并列行为核对](条文补录2301.lean#L376) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 15 条 · 数量下限](条文补录101.lean#L1141) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L81) · [17](内蒙古自治区实施《中华人民共和国农村土地承包法》办法.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L1289) · [第 19 条 · 列举情形之一](条文补录301.lean#L1166) · [第 20 条 · 数量上限](条文补录101.lean#L1154) · [第 21 条 · 普遍禁止](条文补录701.lean#L339) · [第 22 条 · 期限余量](数值规则.lean#L599) · [第 23 条 · 条件义务](条文补录401.lean#L1302) · [第 24 条 · 日数余量](条文补录001.lean#L2363) · [第 25 条 · 加强工作](条文补录1701.lean#L259) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 27 条 · 义务](行为规范004.lean#L1001) · [第 28 条 · 主体许可行为](条文补录901.lean#L792) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 31 条 · 条件许可行为](条文补录901.lean#L805) · [第 32 条 · 任一情形](条文补录001.lean#L2379) · [第 33 条 · 列举情形之一](条文补录301.lean#L1186) · [第 34 条 · 主体权利行使](条文补录901.lean#L818) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L430) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 38 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L96) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 40 条 · 日数余量](条文补录001.lean#L2396) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 42 条 · 前件合读与禁止行为](条文补录15301.lean#L893) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 45 条 · 主体许可行为](条文补录901.lean#L831) · [第 46 条 · 何时开始施行](条文补录14201.lean#L887) |
| [内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法](原文/内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L209) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 普遍禁止](条文补录701.lean#L352) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 6 条 · 义务](行为规范001.lean#L911) · [第 7 条 · 职责分工事项](条文补录801.lean#L911) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 10 条 · 标准规范核对](条文补录1401.lean#L494) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L281) · [第 12 条 · 鼓励事项](条文补录1501.lean#L572) · [第 13 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L211) · [第 14 条 · 可选办理方式](条文补录3101.lean#L460) · [15](内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 17 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [18](内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L39) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 21 条 · 办理管理主体](条文补录2201.lean#L532) · [第 22 条 · 义务](行为规范001.lean#L915) · [第 23 条 · 义务](行为规范001.lean#L919) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 25 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 28 条 · 何时开始施行](条文补录14201.lean#L901) |
| [内蒙古自治区实施《中华人民共和国土地管理法》办法](原文/内蒙古自治区实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L507) · [第 3 条 · 办理程度核对](条文补录2501.lean#L455) · [第 4 条 · 义务](行为规范004.lean#L1035) · [第 5 条 · 直接负责事项](条文补录801.lean#L926) · [第 6 条 · 义务](行为规范004.lean#L1039) · [第 7 条 · 义务](行为规范004.lean#L1043) · [第 8 条 · 规划方案核对](条文补录1401.lean#L507) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 10 条 · 组织实施主体](条文补录2201.lean#L545) · [第 11 条 · 主体许可行为](条文补录901.lean#L844) · [第 12 条 · 另有规定援引核对](条文补录8001.lean#L296) · [第 13 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 15 条 · 分句条件义务](条文补录601.lean#L664) · [第 16 条 · 分句条件义务](条文补录601.lean#L677) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 18 条 · 并列义务](条文补录401.lean#L1354) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 20 条 · 阶段禁止](条文补录501.lean#L535) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 23 条 · 条件义务](条文补录401.lean#L1367) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L552) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 26 条 · 决定审批主体](条文补录2201.lean#L558) · [第 27 条 · 并列行为核对](条文补录2301.lean#L390) · [第 28 条 · 数量下限](条文补录101.lean#L1186) · [第 29 条 · 义务](行为规范004.lean#L1047) · [第 30 条 · 义务](行为规范004.lean#L1051) · [第 31 条 · 数量下限](条文补录101.lean#L1198) · [第 32 条 · 日数余量](条文补录001.lean#L2435) · [第 33 条 · 所据情况和办理记录](条文补录10901.lean#L267) · [第 34 条 · 条件禁止](条文补录401.lean#L1380) · [第 35 条 · 义务](行为规范004.lean#L1055) · [第 36 条 · 期限余量](数值规则.lean#L625) · [第 37 条 · 义务](行为规范004.lean#L1059) · [第 38 条 · 完整前件与排除分支](条文补录13201.lean#L62) · [第 39 条 · 并列原则分项复核](条文补录5901.lean#L326) · [第 40 条 · 完整前件与应办分支](条文补录13201.lean#L79) · [第 41 条 · 条件与行为同案核对](条文补录8201.lean#L71) · [第 42 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 45 条 · 鼓励事项](条文补录1501.lean#L586) · [第 46 条 · 义务](行为规范004.lean#L1063) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 48 条 · 义务](行为规范004.lean#L1067) · [第 49 条 · 条件义务](条文补录401.lean#L1393) · [第 50 条 · 数量上限](条文补录101.lean#L1210) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L884) · [第 52 条 · 普遍禁止](条文补录701.lean#L365) · [第 53 条 · 同一义务下的连续要求记录](条文补录13301.lean#L79) · [第 54 条 · 列举条件择一核对](条文补录4201.lean#L179) · [第 55 条 · 数量下限](条文补录101.lean#L1223) · [第 56 条 · 任一情形](条文补录001.lean#L2449) · [第 57 条 · 鼓励事项](条文补录1501.lean#L600) · [58](内蒙古自治区实施《中华人民共和国土地管理法》办法.lean#L11) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L554) · [第 60 条 · 依指定依据办理](条文补录1201.lean#L897) · [第 61 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 62 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 63 条 · 对应履行行为与禁止行为](条文补录14204.lean#L12) · [第 64 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L84) · [第 65 条 · 义务](行为规范004.lean#L1071) · [第 66 条 · 义务](行为规范004.lean#L1075) · [第 67 条 · 有外部责任规定时转引](条文补录10501.lean#L449) · [第 68 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [69](内蒙古自治区实施《中华人民共和国土地管理法》办法.lean#L31) · [第 70 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 71 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 72 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 73 条 · 日数余量](条文补录001.lean#L2469) · [第 74 条 · 任一情形](条文补录001.lean#L2482) · [第 75 条 · 何时开始施行](条文补录14201.lean#L915) |
| [内蒙古自治区实施《中华人民共和国妇女权益保障法》办法](原文/内蒙古自治区实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98) | 70 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L481) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 6 条 · 直接负责事项](条文补录801.lean#L941) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 10 条 · 并列行为核对](条文补录2301.lean#L404) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L392) · [第 14 条 · 主体权利行使](条文补录901.lean#L857) · [第 15 条 · 并列依据核对](条文补录2301.lean#L418) · [第 16 条 · 分句条件义务](条文补录601.lean#L690) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 20 条 · 禁止行为](条文补录001.lean#L2503) · [第 21 条 · 禁止行为](条文补录001.lean#L2519) · [第 22 条 · 分项禁止](条文补录301.lean#L1273) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 24 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L96) · [第 25 条 · 义务](行为规范004.lean#L1082) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 30 条 · 义务](行为规范004.lean#L1086) · [第 31 条 · 并列行为核对](条文补录2301.lean#L432) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 33 条 · 明示途径核对](条文补录2701.lean#L376) · [34](内蒙古自治区实施《中华人民共和国妇女权益保障法》办法.lean#L11) · [第 35 条 · 义务](行为规范004.lean#L1090) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 37 条 · 另有规定例外核对](条文补录8001.lean#L311) · [38](内蒙古自治区实施《中华人民共和国妇女权益保障法》办法.lean#L27) · [第 39 条 · 义务](行为规范004.lean#L1094) · [第 40 条 · 条件许可行为](条文补录901.lean#L870) · [第 41 条 · 义务](行为规范004.lean#L1098) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 43 条 · 义务](行为规范004.lean#L1102) · [第 44 条 · 各级职责](条文补录701.lean#L378) · [第 45 条 · 义务](行为规范004.lean#L1106) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 47 条 · 义务](行为规范004.lean#L1110) · [第 48 条 · 地方治理明确措施的记录](条文补录21101.lean#L449) · [第 49 条 · 禁止行为与对象同案核对](条文补录7601.lean#L620) · [第 50 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 51 条 · 前件合读与禁止行为](条文补录15301.lean#L947) · [第 52 条 · 普遍禁止](条文补录701.lean#L391) · [第 53 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 55 条 · 义务](行为规范004.lean#L1114) · [第 56 条 · 条件权利行使](条文补录901.lean#L883) · [第 57 条 · 行动合法性核对](条文补录2501.lean#L494) · [第 58 条 · 条件义务](条文补录401.lean#L1406) · [第 59 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 60 条 · 条件义务](条文补录401.lean#L1419) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 62 条 · 期限余量](数值规则.lean#L640) · [第 63 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 64 条 · 分句条件义务](条文补录601.lean#L716) · [第 65 条 · 条件许可行为](条文补录901.lean#L896) · [第 66 条 · 并列两项任务](条文补录1101.lean#L520) · [第 67 条 · 并列义务](条文补录401.lean#L1432) · [第 68 条 · 有外部责任规定时转引](条文补录10501.lean#L468) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 70 条 · 何时开始施行](条文补录001.lean#L2536) |
| [内蒙古自治区实施《中华人民共和国工会法》办法](原文/内蒙古自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733) | 50 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 4 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 5 条 · 支持职责核对](条文补录2801.lean#L403) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L572) · [第 9 条 · 分句条件义务](条文补录601.lean#L729) · [10](内蒙古自治区实施《中华人民共和国工会法》办法.lean#L11) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L636) · [第 12 条 · 许可条件与方式](条文补录2101.lean#L376) · [第 13 条 · 禁止](行为规范005.lean#L12) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 16 条 · 数量上限](条文补录101.lean#L1235) · [17](内蒙古自治区实施《中华人民共和国工会法》办法.lean#L34) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 19 条 · 办理程度核对](条文补录2501.lean#L507) · [第 20 条 · 并列义务](条文补录401.lean#L1445) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 24 条 · 依规办理核对](条文补录3801.lean#L236) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 27 条 · 及时办理](条文补录1201.lean#L910) · [第 28 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 30 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L281) · [第 32 条 · 阶段义务](条文补录501.lean#L548) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 37 条 · 听取职责核对](条文补录2801.lean#L429) · [第 38 条 · 并列行动分别核对](条文补录6001.lean#L250) · [第 39 条 · 并列行为核对](条文补录2301.lean#L446) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 41 条 · 条件许可行为](条文补录901.lean#L909) · [第 42 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 43 条 · 组织职责核对](条文补录2801.lean#L442) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L487) · [第 48 条 · 明列经办方与办理记录](条文补录12401.lean#L147) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 50 条 · 何时开始施行](条文补录001.lean#L2549) |
| [内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254) | 23 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L522) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L590) · [第 4 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [5](内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L926) · [第 7 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 8 条 · 可选申请及提议](条文补录3101.lean#L474) · [9](内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L26) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L923) · [第 11 条 · 义务](行为规范001.lean#L930) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 14 条 · 各级职责](条文补录701.lean#L404) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L182) · [第 16 条 · 条件义务](条文补录401.lean#L1458) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 18 条 · 条件义务](条文补录401.lean#L1471) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 21 条 · 有外部责任规定时转引](条文补录10501.lean#L506) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 23 条 · 何时开始施行](条文补录14201.lean#L929) |
| [内蒙古自治区实施《中华人民共和国教师法》办法](原文/内蒙古自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L537) · [第 3 条 · 职责分工事项](条文补录801.lean#L956) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L520) · [5](内蒙古自治区实施《中华人民共和国教师法》办法.lean#L11) · [6](内蒙古自治区实施《中华人民共和国教师法》办法.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L937) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 10 条 · 义务](行为规范001.lean#L941) · [第 11 条 · 办理管理主体](条文补录2201.lean#L571) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 13 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L9) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 15 条 · 义务](行为规范001.lean#L945) · [第 16 条 · 明示途径核对](条文补录2701.lean#L415) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 18 条 · 义务](行为规范001.lean#L949) · [第 19 条 · 义务](行为规范001.lean#L953) · [第 20 条 · 前件和对应事项之事后办理](条文补录19501.lean#L296) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 23 条 · 有外部责任规定时转引](条文补录10501.lean#L525) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L263) · [第 26 条 · 何时开始施行](条文补录14201.lean#L943) |
| [内蒙古自治区实施《中华人民共和国村民委员会组织法》办法](原文/内蒙古自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7) | 65 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L199) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L46) · [第 3 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 4 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 5 条 · 协助职责核对](条文补录2801.lean#L455) · [6](内蒙古自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 7 条 · 适用语境与选择办理](条文补录13801.lean#L164) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L446) · [第 10 条 · 普遍禁止](条文补录701.lean#L417) · [第 11 条 · 报请批准或通过与结果记录](条文补录11601.lean#L81) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 14 条 · 分项义务](条文补录301.lean#L1295) · [第 15 条 · 同一记录可选事项核对](条文补录6701.lean#L603) · [第 16 条 · 条件义务](条文补录401.lean#L1484) · [第 17 条 · 年满周岁](条文补录101.lean#L1248) · [第 18 条 · 直接禁止行为](条文补录14818.lean#L13) · [第 19 条 · 完整前件与排除分支](条文补录13201.lean#L96) · [第 20 条 · 期限余量](数值规则.lean#L654) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L619) · [第 22 条 · 全部条件](条文补录001.lean#L2562) · [第 23 条 · 过半数](条文补录101.lean#L1260) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L544) · [第 25 条 · 阶段义务](条文补录501.lean#L561) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 28 条 · 决定审批主体](条文补录2201.lean#L584) · [第 29 条 · 数量上限](条文补录101.lean#L1274) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L155) · [第 31 条 · 指定事件之后的办理记录](条文补录13601.lean#L90) · [32](内蒙古自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33) · [第 33 条 · 可选行为记录](条文补录14205.lean#L12) · [第 34 条 · 办理管理主体](条文补录2201.lean#L597) · [第 35 条 · 过半数](条文补录101.lean#L1288) · [第 36 条 · 日数余量](条文补录002.lean#L14) · [第 37 条 · 日数余量](条文补录002.lean#L27) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 41 条 · 并列行为核对](条文补录2301.lean#L460) · [第 42 条 · 日数余量](条文补录002.lean#L40) · [第 43 条 · 同句分段核对义务与权利](条文补录13001.lean#L48) · [第 44 条 · 办理管理主体](条文补录2201.lean#L610) · [第 45 条 · 过半数](条文补录101.lean#L1301) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 47 条 · 组织构成及任职来源](条文补录23101.lean#L46) · [第 48 条 · 提前量](条文补录101.lean#L1316) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L326) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L488) · [第 51 条 · 普遍禁止](条文补录701.lean#L430) · [第 52 条 · 过半数](条文补录101.lean#L1331) · [第 53 条 · 过半数](条文补录101.lean#L1345) · [第 54 条 · 义务](行为规范005.lean#L19) · [第 55 条 · 制度运行与推行核对](条文补录7201.lean#L296) · [第 56 条 · 并列义务](条文补录401.lean#L1497) · [第 57 条 · 周期办理](条文补录1201.lean#L936) · [第 58 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 59 条 · 义务](行为规范005.lean#L23) · [第 60 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 61 条 · 分句条件义务](条文补录601.lean#L742) · [第 62 条 · 责令改正主体](条文补录2201.lean#L623) · [第 63 条 · 义务](行为规范005.lean#L27) · [第 64 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 65 条 · 何时开始施行](条文补录14201.lean#L960) |
| [内蒙古自治区实施《中华人民共和国森林法》办法](原文/内蒙古自治区实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2) | 56 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L216) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L552) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范005.lean#L34) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 7 条 · 各级职责](条文补录701.lean#L443) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 9 条 · 义务](行为规范005.lean#L38) · [第 10 条 · 义务](行为规范005.lean#L42) · [第 11 条 · 办理场合与履行记录](条文补录10701.lean#L608) · [第 12 条 · 义务](行为规范005.lean#L46) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L657) · [14](内蒙古自治区实施《中华人民共和国森林法》办法.lean#L11) · [第 15 条 · 主体许可行为](条文补录901.lean#L922) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 18 条 · 数量上限](条文补录101.lean#L1360) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L983) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 21 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L72) · [第 22 条 · 义务](行为规范005.lean#L50) · [第 23 条 · 义务](行为规范005.lean#L54) · [第 24 条 · 义务](行为规范005.lean#L58) · [第 25 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 26 条 · 各级职责](条文补录701.lean#L456) · [第 27 条 · 两项措施逐项核对](条文补录10401.lean#L563) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L626) · [第 29 条 · 义务](行为规范005.lean#L62) · [第 30 条 · 义务](行为规范005.lean#L66) · [第 31 条 · 鼓励事项](条文补录1501.lean#L628) · [第 32 条 · 义务](行为规范005.lean#L70) · [第 33 条 · 义务](行为规范005.lean#L74) · [第 34 条 · 义务](行为规范005.lean#L78) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L644) · [第 36 条 · 义务](行为规范005.lean#L82) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 38 条 · 义务](行为规范005.lean#L86) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L672) · [第 40 条 · 直接负责事项](条文补录801.lean#L986) · [41](内蒙古自治区实施《中华人民共和国森林法》办法.lean#L27) · [第 42 条 · 并列行为核对](条文补录2301.lean#L474) · [第 43 条 · 制定编制主体](条文补录2201.lean#L636) · [第 44 条 · 期限余量](数值规则.lean#L668) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 46 条 · 并列四项任务](条文补录1101.lean#L533) · [第 47 条 · 义务](行为规范005.lean#L90) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 49 条 · 条件授权分支核对](条文补录3701.lean#L474) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 51 条 · 义务](行为规范005.lean#L94) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L544) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 56 条 · 何时开始施行](条文补录002.lean#L54) |
| [内蒙古自治区实施《中华人民共和国残疾人保障法》办法](原文/内蒙古自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L227) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L567) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 4 条 · 义务](行为规范005.lean#L101) · [第 5 条 · 义务](行为规范005.lean#L105) · [第 6 条 · 职责分工事项](条文补录801.lean#L1001) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L301) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L468) · [9](内蒙古自治区实施《中华人民共和国残疾人保障法》办法.lean#L11) · [第 10 条 · 义务](行为规范005.lean#L109) · [第 11 条 · 并列三项任务](条文补录1101.lean#L546) · [第 12 条 · 义务](行为规范005.lean#L113) · [第 13 条 · 义务](行为规范005.lean#L117) · [第 14 条 · 义务](行为规范005.lean#L121) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 16 条 · 义务](行为规范005.lean#L125) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L582) · [第 18 条 · 义务](行为规范005.lean#L129) · [第 19 条 · 义务](行为规范005.lean#L133) · [第 20 条 · 义务](行为规范005.lean#L137) · [第 21 条 · 义务](行为规范005.lean#L141) · [第 22 条 · 义务](行为规范005.lean#L145) · [第 23 条 · 可选行为逐份记录核对](条文补录9101.lean#L138) · [第 24 条 · 义务](行为规范005.lean#L149) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 26 条 · 义务](行为规范005.lean#L153) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 28 条 · 鼓励事项](条文补录1501.lean#L642) · [第 29 条 · 加强工作](条文补录1701.lean#L272) · [第 30 条 · 义务](行为规范005.lean#L157) · [第 31 条 · 义务](行为规范005.lean#L161) · [第 32 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 34 条 · 义务](行为规范005.lean#L165) · [第 35 条 · 义务](行为规范005.lean#L169) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [37](内蒙古自治区实施《中华人民共和国残疾人保障法》办法.lean#L26) · [第 38 条 · 义务](行为规范005.lean#L173) · [第 39 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L369) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 41 条 · 义务](行为规范005.lean#L177) · [第 42 条 · 分句条件禁止](条文补录601.lean#L768) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 44 条 · 义务](行为规范005.lean#L181) · [第 45 条 · 标准规范核对](条文补录1401.lean#L520) · [第 46 条 · 义务](行为规范005.lean#L185) · [第 47 条 · 普遍禁止](条文补录701.lean#L469) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L601) · [第 50 条 · 鼓励事项](条文补录1501.lean#L656) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L563) · [第 53 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 56 条 · 何时开始施行](条文补录002.lean#L67) |
| [内蒙古自治区实施《中华人民共和国母婴保健法》办法](原文/内蒙古自治区实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地方工作方针中的主次和定位](条文补录34501.lean#L26) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 4 条 · 直接负责事项](条文补录801.lean#L1016) · [第 5 条 · 义务](行为规范005.lean#L192) · [第 6 条 · 义务](行为规范005.lean#L196) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 9 条 · 鼓励事项](条文补录1501.lean#L670) · [第 10 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 11 条 · 县级以上职责](条文补录701.lean#L482) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L159) · [第 13 条 · 任一情形](条文补录002.lean#L80) · [第 14 条 · 产前诊断后向夫妻双方说明的职责](条文补录45701.lean#L7) · [第 15 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L112) · [第 16 条 · 并列两项任务](条文补录1101.lean#L559) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 18 条 · 义务](行为规范005.lean#L200) · [第 19 条 · 明示办理机关与程序步骤](条文补录29201.lean#L62) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 21 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 22 条 · 条件禁止](条文补录401.lean#L1510) · [23](内蒙古自治区实施《中华人民共和国母婴保健法》办法.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L1523) · [第 25 条 · 日数余量](条文补录002.lean#L100) · [第 26 条 · 期限余量](数值规则.lean#L681) · [27](内蒙古自治区实施《中华人民共和国母婴保健法》办法.lean#L27) · [第 28 条 · 义务](行为规范005.lean#L204) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L582) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 32 条 · 何时开始施行](条文补录14201.lean#L974) |
| [内蒙古自治区实施《中华人民共和国水法》办法](原文/内蒙古自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90) | 40 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L233) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L468) · [第 4 条 · 并列四项任务](条文补录1101.lean#L572) · [第 5 条 · 直接负责事项](条文补录801.lean#L1031) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 7 条 · 直接负责事项](条文补录801.lean#L1046) · [第 8 条 · 义务](行为规范001.lean#L960) · [第 9 条 · 各级职责](条文补录701.lean#L495) · [第 10 条 · 义务](行为规范001.lean#L964) · [第 11 条 · 各级职责](条文补录701.lean#L508) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L717) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L839) · [16](内蒙古自治区实施《中华人民共和国水法》办法.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L1536) · [18](内蒙古自治区实施《中华人民共和国水法》办法.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L488) · [第 20 条 · 义务](行为规范001.lean#L968) · [第 21 条 · 必经手续要求](条文补录3501.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L972) · [第 23 条 · 义务](行为规范001.lean#L976) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L781) · [第 25 条 · 义务](行为规范001.lean#L980) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 27 条 · 义务](行为规范001.lean#L984) · [第 28 条 · 规定要求核对](条文补录1401.lean#L533) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 30 条 · 周期办理](条文补录1201.lean#L962) · [第 31 条 · 义务](行为规范001.lean#L988) · [第 32 条 · 制定文件](条文补录1601.lean#L467) · [第 33 条 · 阶段义务](条文补录501.lean#L574) · [第 34 条 · 义务](行为规范001.lean#L992) · [第 35 条 · 义务](行为规范001.lean#L996) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L488) · [第 37 条 · 条件义务](条文补录401.lean#L1549) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L601) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 40 条 · 何时开始施行](条文补录14201.lean#L991) |
| [内蒙古自治区实施《中华人民共和国消费者权益保护法》办法](原文/内蒙古自治区实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050) | 66 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L245) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 3 条 · 义务](行为规范005.lean#L211) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L684) · [第 6 条 · 分句条件义务](条文补录601.lean#L794) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L198) · [第 10 条 · 条件许可行为](条文补录901.lean#L935) · [第 11 条 · 分句前提与独立义务核查](条文补录19701.lean#L113) · [第 12 条 · 条件义务](条文补录401.lean#L1562) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L662) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 15 条 · 日数余量](条文补录002.lean#L114) · [第 16 条 · 前件和对应事项之同时办理](条文补录19501.lean#L314) · [第 17 条 · 条件许可行为](条文补录901.lean#L948) · [第 18 条 · 分句条件义务](条文补录601.lean#L807) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L341) · [第 20 条 · 条件义务](条文补录401.lean#L1575) · [第 21 条 · 及时办理](条文补录1201.lean#L975) · [第 22 条 · 条件义务](条文补录401.lean#L1588) · [第 23 条 · 分项禁止](条文补录301.lean#L1322) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 26 条 · 条件禁止](条文补录401.lean#L1601) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 28 条 · 日数余量](条文补录002.lean#L130) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 30 条 · 任一情形](条文补录002.lean#L147) · [第 31 条 · 数量下限](条文补录101.lean#L1372) · [第 32 条 · 分句条件义务](条文补录601.lean#L820) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 34 条 · 义务与禁止](条文补录601.lean#L833) · [第 35 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L92) · [第 36 条 · 分句前提与独立义务核查](条文补录19701.lean#L130) · [第 37 条 · 义务](行为规范005.lean#L215) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 39 条 · 条件义务](条文补录401.lean#L1614) · [第 40 条 · 日数余量](条文补录002.lean#L169) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L846) · [第 42 条 · 任一情形](条文补录002.lean#L185) · [43](内蒙古自治区实施《中华人民共和国消费者权益保护法》办法.lean#L11) · [第 44 条 · 前件和对应事项之同时办理](条文补录19501.lean#L332) · [第 45 条 · 期限余量](数值规则.lean#L695) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 47 条 · 机构定位的正向归入](条文补录21201.lean#L188) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L546) · [第 49 条 · 清单义务适用](条文补录2001.lean#L279) · [第 50 条 · 两项禁止](条文补录601.lean#L859) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 52 条 · 工作日数余量](条文补录002.lean#L205) · [第 53 条 · 工作日数余量](条文补录002.lean#L220) · [第 54 条 · 可选决策程序](条文补录3101.lean#L502) · [第 55 条 · 工作日数余量](条文补录002.lean#L233) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 57 条 · 分句条件义务](条文补录601.lean#L872) · [第 58 条 · 义务](行为规范005.lean#L219) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 60 条 · 任一情形](条文补录002.lean#L247) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L780) · [63](内蒙古自治区实施《中华人民共和国消费者权益保护法》办法.lean#L23) · [第 64 条 · 列举行为处分核对](条文补录3401.lean#L138) · [第 65 条 · 参照执行与事项核对](条文补录8501.lean#L291) · [第 66 条 · 何时开始施行](条文补录14201.lean#L1005) |
| [内蒙古自治区实施《中华人民共和国献血法》办法](原文/内蒙古自治区实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a) | 21 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L250) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L582) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 4 条 · 鼓励事项](条文补录1501.lean#L698) · [5](内蒙古自治区实施《中华人民共和国献血法》办法.lean#L11) · [6](内蒙古自治区实施《中华人民共和国献血法》办法.lean#L30) · [第 7 条 · 组织和机构的层级门槛](条文补录36301.lean#L27) · [第 8 条 · 义务](行为规范005.lean#L226) · [第 9 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 10 条 · 义务](行为规范005.lean#L230) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 12 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 15 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L92) · [第 16 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L109) · [第 17 条 · 主体许可行为](条文补录901.lean#L961) · [第 18 条 · 有外部责任规定时转引](条文补录10501.lean#L620) · [第 19 条 · 罚款区间](数值规则.lean#L712) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 21 条 · 何时开始施行](条文补录14201.lean#L1019) |
| [内蒙古自治区实施《中华人民共和国节约能源法》办法](原文/内蒙古自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869) | 57 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L267) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 支持事项](条文补录1501.lean#L712) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L311) · [第 6 条 · 协助职责核对](条文补录2801.lean#L494) · [第 7 条 · 义务](行为规范001.lean#L1003) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 9 条 · 义务](行为规范001.lean#L1007) · [第 10 条 · 职责分工事项](条文补录801.lean#L1061) · [第 11 条 · 义务](行为规范001.lean#L1011) · [第 12 条 · 义务](行为规范001.lean#L1015) · [第 13 条 · 义务](行为规范001.lean#L1019) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L326) · [15](内蒙古自治区实施《中华人民共和国节约能源法》办法.lean#L11) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 17 条 · 禁止](行为规范001.lean#L1023) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 19 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L1027) · [21](内蒙古自治区实施《中华人民共和国节约能源法》办法.lean#L33) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L620) · [第 24 条 · 义务](行为规范001.lean#L1031) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L295) · [第 26 条 · 义务](行为规范001.lean#L1035) · [第 27 条 · 义务](行为规范001.lean#L1039) · [第 28 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 29 条 · 义务](行为规范001.lean#L1043) · [第 30 条 · 义务](行为规范001.lean#L1047) · [第 31 条 · 义务](行为规范001.lean#L1051) · [第 32 条 · 分工和明示地域核对](条文补录6801.lean#L175) · [第 33 条 · 办理程度核对](条文补录2501.lean#L559) · [第 34 条 · 制定文件](条文补录1601.lean#L493) · [第 35 条 · 义务](行为规范001.lean#L1055) · [第 36 条 · 标准规范核对](条文补录1401.lean#L546) · [第 37 条 · 标准规范核对](条文补录1401.lean#L559) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L236) · [第 40 条 · 义务](行为规范001.lean#L1059) · [第 41 条 · 义务](行为规范001.lean#L1063) · [第 42 条 · 义务](行为规范001.lean#L1067) · [第 43 条 · 条件义务](条文补录401.lean#L1627) · [第 44 条 · 义务](行为规范001.lean#L1071) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L732) · [第 46 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 47 条 · 义务](行为规范001.lean#L1075) · [第 48 条 · 义务](行为规范001.lean#L1079) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L726) · [第 50 条 · 鼓励事项](条文补录1501.lean#L740) · [第 51 条 · 义务](行为规范001.lean#L1083) · [第 52 条 · 工作措施与目标分列核对](条文补录10401.lean#L639) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L639) · [第 55 条 · 限期指令核对](条文补录2601.lean#L82) · [第 56 条 · 列举行为行政处分核对](条文补录3401.lean#L152) · [第 57 条 · 何时开始施行](条文补录14201.lean#L1036) |
| [内蒙古自治区实施《中华人民共和国药品管理法》办法](原文/内蒙古自治区实施《中华人民共和国药品管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0) | 44 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L284) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 3 条 · 职责分工事项](条文补录801.lean#L1076) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 5 条 · 义务](行为规范005.lean#L237) · [第 6 条 · 规定要求核对](条文补录1401.lean#L572) · [7](内蒙古自治区实施《中华人民共和国药品管理法》办法.lean#L11) · [第 8 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L24) · [第 9 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L39) · [第 10 条 · 条件义务](条文补录401.lean#L1640) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L780) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 13 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L102) · [第 14 条 · 数量下限](条文补录101.lean#L1385) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 16 条 · 义务](行为规范005.lean#L241) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 20 条 · 禁止](行为规范005.lean#L245) · [第 21 条 · 义务与禁止](条文补录601.lean#L898) · [第 22 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L24) · [第 23 条 · 义务](行为规范005.lean#L249) · [第 24 条 · 期限余量](数值规则.lean#L725) · [第 25 条 · 禁止](行为规范005.lean#L253) · [第 26 条 · 禁止](行为规范005.lean#L257) · [27](内蒙古自治区实施《中华人民共和国药品管理法》办法.lean#L26) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 30 条 · 罚款上限](条文补录101.lean#L1396) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 32 条 · 罚款区间](条文补录002.lean#L264) · [第 33 条 · 罚款区间](条文补录002.lean#L277) · [第 34 条 · 责令事项核对](条文补录2601.lean#L96) · [第 35 条 · 限期指令核对](条文补录2601.lean#L110) · [第 36 条 · 限期指令核对](条文补录2601.lean#L124) · [第 37 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L191) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 40 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L79) · [第 41 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 42 条 · 条内完整释义与用语一致性](条文补录19401.lean#L56) · [第 43 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L129) · [第 44 条 · 何时开始施行](条文补录14401.lean#L70) |
| [内蒙古自治区实施《中华人民共和国行政复议法》办法](原文/内蒙古自治区实施《中华人民共和国行政复议法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4) | 31 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L301) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 4 条 · 义务](行为规范005.lean#L264) · [第 5 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 6 条 · 义务](行为规范005.lean#L268) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L530) · [第 8 条 · 并列原则核对](条文补录1401.lean#L585) · [第 9 条 · 义务](行为规范005.lean#L272) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 当场办理](条文补录1201.lean#L1001) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L516) · [第 13 条 · 分项义务](条文补录301.lean#L1344) · [第 14 条 · 分项义务](条文补录301.lean#L1364) · [第 15 条 · 日数余量](条文补录002.lean#L290) · [第 16 条 · 义务](行为规范005.lean#L276) · [第 17 条 · 分项义务](条文补录301.lean#L1384) · [18](内蒙古自治区实施《中华人民共和国行政复议法》办法.lean#L11) · [第 19 条 · 期限余量](数值规则.lean#L739) · [第 20 条 · 数量下限](条文补录101.lean#L1407) · [第 21 条 · 参照事件与行动次序核对](条文补录8201.lean#L86) · [第 22 条 · 条件义务](条文补录401.lean#L1653) · [第 23 条 · 两条可选路径核对](条文补录5301.lean#L109) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 26 条 · 分项义务](条文补录301.lean#L1404) · [第 27 条 · 义务](行为规范005.lean#L280) · [第 28 条 · 条件许可行为](条文补录901.lean#L974) · [第 29 条 · 任一情形](条文补录002.lean#L307) · [30](内蒙古自治区实施《中华人民共和国行政复议法》办法.lean#L46) · [第 31 条 · 何时开始施行](条文补录002.lean#L322) |
| [内蒙古自治区实施《中华人民共和国道路交通安全法》办法](原文/内蒙古自治区实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e) | 74 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L318) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L278) · [第 3 条 · 义务](行为规范005.lean#L287) · [第 4 条 · 直接负责事项](条文补录801.lean#L1091) · [第 5 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 6 条 · 义务](行为规范005.lean#L291) · [第 7 条 · 义务](行为规范005.lean#L295) · [第 8 条 · 分项义务](条文补录301.lean#L1425) · [第 9 条 · 更换机动车发动机的参数限制](条文补录40202.lean#L7) · [第 10 条 · 期限余量](数值规则.lean#L752) · [第 11 条 · 日数余量](条文补录002.lean#L335) · [第 12 条 · 义务](行为规范005.lean#L299) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 14 条 · 数量上限](条文补录101.lean#L1418) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L680) · [第 16 条 · 义务](行为规范005.lean#L303) · [第 17 条 · 规定要求核对](条文补录1401.lean#L598) · [第 18 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L60) · [第 19 条 · 主体许可行为](条文补录901.lean#L987) · [第 20 条 · 并列原则核对](条文补录1401.lean#L611) · [第 21 条 · 条件义务](条文补录401.lean#L1666) · [第 22 条 · 日数余量](条文补录002.lean#L348) · [第 23 条 · 主体权利行使](条文补录901.lean#L1000) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L174) · [第 25 条 · 条件许可行为](条文补录901.lean#L1013) · [第 26 条 · 日数余量](条文补录002.lean#L362) · [第 27 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L120) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 29 条 · 条件义务](条文补录401.lean#L1679) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 32 条 · 禁止](行为规范005.lean#L307) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 34 条 · 义务和禁令分句分别核对](条文补录10301.lean#L108) · [第 35 条 · 分项义务](条文补录301.lean#L1445) · [第 36 条 · 分项义务](条文补录301.lean#L1463) · [第 37 条 · 分项义务](条文补录301.lean#L1481) · [第 38 条 · 前件合读与禁止行为](条文补录15301.lean#L1181) · [第 39 条 · 分项义务](条文补录301.lean#L1498) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L832) · [41](内蒙古自治区实施《中华人民共和国道路交通安全法》办法.lean#L11) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L325) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 45 条 · 立即办理](条文补录1201.lean#L1014) · [46](内蒙古自治区实施《中华人民共和国道路交通安全法》办法.lean#L27) · [第 47 条 · 及时办理](条文补录1201.lean#L1027) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 49 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 50 条 · 义务与禁止](条文补录601.lean#L911) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 52 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L143) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 54 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 55 条 · 分句条件义务](条文补录601.lean#L924) · [第 56 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 57 条 · 任一情形](条文补录002.lean#L375) · [第 58 条 · 列举情形之一](条文补录301.lean#L1515) · [第 59 条 · 列举情形之一](条文补录301.lean#L1543) · [第 60 条 · 任一情形](条文补录002.lean#L392) · [第 61 条 · 列举情形之一](条文补录301.lean#L1572) · [第 62 条 · 任一情形](条文补录002.lean#L416) · [第 63 条 · 任一情形](条文补录002.lean#L437) · [第 64 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 66 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 67 条 · 阶段义务](条文补录501.lean#L587) · [第 68 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 69 条 · 列举情形之一](条文补录301.lean#L1604) · [第 70 条 · 列举情形之一](条文补录301.lean#L1626) · [第 71 条 · 限定方式与履行义务](条文补录13801.lean#L283) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 74 条 · 何时开始施行](条文补录14201.lean#L1050) |
| [内蒙古自治区实施《中华人民共和国防洪法》办法](原文/内蒙古自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b) | 45 | [第 1 条 · 地方制定条款中的本地实际](条文补录31001.lean#L12) · [第 2 条 · 本地术语明示范围的正向核对](条文补录31003.lean#L12) · [第 3 条 · 制度实行的事项与前提](条文补录31005.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L1090) · [第 5 条 · 县级以上地方机关的种类和层级](条文补录31004.lean#L10) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 7 条 · 决定审批主体](条文补录2201.lean#L649) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 9 条 · 分句条件义务](条文补录601.lean#L937) · [第 10 条 · 组织职责核对](条文补录2801.lean#L520) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 12 条 · 各级职责](条文补录701.lean#L521) · [第 13 条 · 义务](行为规范001.lean#L1094) · [14](内蒙古自治区实施《中华人民共和国防洪法》办法.lean#L11) · [第 15 条 · 组织实施主体](条文补录2201.lean#L662) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 17 条 · 并列依据核对](条文补录2301.lean#L502) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 19 条 · 及时办理](条文补录1201.lean#L1040) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L259) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 22 条 · 义务](行为规范001.lean#L1098) · [第 23 条 · 各级职责](条文补录701.lean#L534) · [24](内蒙古自治区实施《中华人民共和国防洪法》办法.lean#L38) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 26 条 · 上下级机关和本级机构的对应](条文补录36302.lean#L11) · [第 27 条 · 制定编制主体](条文补录2201.lean#L675) · [第 28 条 · 组织职责核对](条文补录2801.lean#L533) · [第 29 条 · 可选行为逐份记录核对](条文补录9101.lean#L156) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L191) · [第 32 条 · 指定承办关系与权限](条文补录31004.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L1102) · [第 34 条 · 组织实施主体](条文补录2201.lean#L688) · [第 35 条 · 条件义务](条文补录401.lean#L1692) · [第 36 条 · 整句前提与履行义务](条文补录31006.lean#L11) · [第 37 条 · 各级职责](条文补录701.lean#L547) · [第 38 条 · 原列首项的适用要件与按项核对列明范围](条文补录31002.lean#L12) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L355) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 43 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L50) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 45 条 · 何时开始施行](条文补录32004.lean#L31) |
| [内蒙古自治区实施《中华人民共和国集会游行示威法》办法](原文/内蒙古自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee) | 26 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L263) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [5](内蒙古自治区实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 6 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [7](内蒙古自治区实施《中华人民共和国集会游行示威法》办法.lean#L38) · [第 8 条 · 并列行为核对](条文补录2301.lean#L516) · [第 9 条 · 条件义务](条文补录401.lean#L1705) · [第 10 条 · 分句条件义务](条文补录601.lean#L950) · [第 11 条 · 日数提前量核对](条文补录3201.lean#L68) · [第 12 条 · 可选决策程序](条文补录3101.lean#L530) · [第 13 条 · 任一情形](条文补录002.lean#L458) · [第 14 条 · 期限余量](数值规则.lean#L767) · [第 15 条 · 条件许可行为](条文补录901.lean#L1026) · [第 16 条 · 禁止](行为规范005.lean#L314) · [第 17 条 · 条件义务](条文补录401.lean#L1718) · [第 18 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L96) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 20 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L75) · [第 21 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [第 22 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 23 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 25 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L160) · [第 26 条 · 何时开始施行](条文补录14201.lean#L1064) |
| [内蒙古自治区家庭教育促进条例](原文/内蒙古自治区家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L281) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L597) · [第 3 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L228) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L698) · [第 5 条 · 报告报送要求](条文补录2401.lean#L232) · [第 6 条 · 义务](行为规范005.lean#L321) · [第 7 条 · 义务](行为规范005.lean#L325) · [8](内蒙古自治区家庭教育促进条例.lean#L11) · [第 9 条 · 将字限定与同案行为核对](条文补录8101.lean#L266) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [20](内蒙古自治区家庭教育促进条例.lean#L28) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 23 条 · 条件许可行为](条文补录901.lean#L1039) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L963) · [第 26 条 · 义务](行为规范005.lean#L329) · [第 27 条 · 义务](行为规范005.lean#L333) · [第 28 条 · 义务](行为规范005.lean#L337) · [第 29 条 · 义务](行为规范005.lean#L341) · [第 30 条 · 义务](行为规范005.lean#L345) · [第 31 条 · 义务](行为规范005.lean#L349) · [第 32 条 · 并列两项任务](条文补录1101.lean#L585) · [第 33 条 · 推进职责核对](条文补录2801.lean#L546) · [第 34 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L245) · [第 35 条 · 义务](行为规范005.lean#L353) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 38 条 · 办理程度核对](条文补录2501.lean#L585) · [第 39 条 · 引导职责核对](条文补录2801.lean#L559) · [第 40 条 · 义务](行为规范005.lean#L357) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 43 条 · 主体许可行为](条文补录901.lean#L1052) · [第 44 条 · 办理程度核对](条文补录2501.lean#L598) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 46 条 · 鼓励事项](条文补录1501.lean#L754) · [第 47 条 · 政策表述与资格](条文补录1901.lean#L881) · [第 48 条 · 鼓励与支持事项](条文补录1501.lean#L768) · [第 49 条 · 本法规的违反与遵守](条文补录32602.lean#L8) · [第 50 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 51 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 53 条 · 何时开始施行](条文补录002.lean#L475) |
| [内蒙古自治区就业促进条例](原文/内蒙古自治区就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 如实提供](条文补录1201.lean#L1053) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L341) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L487) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L658) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L572) · [第 10 条 · 义务](行为规范002.lean#L16) · [11](内蒙古自治区就业促进条例.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L20) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 15 条 · 义务](行为规范002.lean#L24) · [第 16 条 · 年满周岁](条文补录101.lean#L1429) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 18 条 · 两项措施逐项核对](条文补录10401.lean#L677) · [第 19 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 20 条 · 义务](行为规范002.lean#L28) · [第 21 条 · 义务](行为规范002.lean#L32) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L777) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L696) · [第 25 条 · 鼓励和支持措施的记录](条文补录21101.lean#L506) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L1217) · [第 27 条 · 义务](行为规范002.lean#L36) · [第 28 条 · 义务](行为规范002.lean#L40) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L715) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 31 条 · 义务](行为规范002.lean#L44) · [第 32 条 · 各级职责](条文补录701.lean#L560) · [第 33 条 · 制度建立和完善分项核对](条文补录7201.lean#L356) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 36 条 · 所据情况和办理记录](条文补录10901.lean#L318) · [第 37 条 · 义务](行为规范002.lean#L48) · [第 38 条 · 并列时效核对](条文补录2301.lean#L530) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [40](内蒙古自治区就业促进条例.lean#L27) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L658) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 43 条 · 责令事项核对](条文补录2601.lean#L138) · [第 44 条 · 何时开始施行](条文补录14201.lean#L1081) |
| [内蒙古自治区工会劳动法律监督条例](原文/内蒙古自治区工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L612) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L386) · [4](内蒙古自治区工会劳动法律监督条例.lean#L11) · [第 5 条 · 义务](行为规范005.lean#L364) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L281) · [第 7 条 · 义务](行为规范005.lean#L368) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 10 条 · 可选手段及所属事项核对](条文补录9001.lean#L101) · [第 11 条 · 分项义务](条文补录301.lean#L1646) · [第 12 条 · 分项义务](条文补录301.lean#L1669) · [第 13 条 · 分项义务](条文补录301.lean#L1689) · [第 14 条 · 分项义务](条文补录301.lean#L1712) · [第 15 条 · 分句条件义务](条文补录601.lean#L976) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 17 条 · 逐项权利核对](条文补录4301.lean#L140) · [第 18 条 · 及时办理](条文补录1201.lean#L1066) · [第 19 条 · 工作日数余量](条文补录002.lean#L488) · [第 20 条 · 工作日数余量](条文补录002.lean#L501) · [第 21 条 · 工作日数余量](条文补录002.lean#L516) · [第 22 条 · 工作日数余量](条文补录002.lean#L530) · [第 23 条 · 任一情形](条文补录002.lean#L543) · [第 24 条 · 期限余量](数值规则.lean#L780) · [25](内蒙古自治区工会劳动法律监督条例.lean#L37) · [第 26 条 · 工作日数余量](条文补录002.lean#L559) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 28 条 · 主体许可行为](条文补录901.lean#L1065) · [第 29 条 · 阶段义务](条文补录501.lean#L600) · [第 30 条 · 义务](行为规范005.lean#L372) · [31](内蒙古自治区工会劳动法律监督条例.lean#L53) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [33](内蒙古自治区工会劳动法律监督条例.lean#L73) · [第 34 条 · 罚款区间](条文补录002.lean#L572) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L923) · [36](内蒙古自治区工会劳动法律监督条例.lean#L89) · [37](内蒙古自治区工会劳动法律监督条例.lean#L108) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 39 条 · 何时开始施行](条文补录14201.lean#L1095) |
| [内蒙古自治区建设国家向北开放重要桥头堡促进条例](原文/内蒙古自治区建设国家向北开放重要桥头堡促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860) | 86 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L627) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L371) · [第 6 条 · 直接负责事项](条文补录801.lean#L1106) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 9 条 · 义务](行为规范005.lean#L379) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L611) · [第 11 条 · 义务](行为规范005.lean#L383) · [第 12 条 · 推进职责核对](条文补录2801.lean#L572) · [第 13 条 · 推动职责核对](条文补录2801.lean#L585) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L734) · [第 15 条 · 义务](行为规范005.lean#L387) · [第 16 条 · 推动职责核对](条文补录2801.lean#L598) · [17](内蒙古自治区建设国家向北开放重要桥头堡促进条例.lean#L11) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L716) · [第 19 条 · 并列三项任务](条文补录1101.lean#L598) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L734) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L571) · [第 22 条 · 义务](行为规范005.lean#L391) · [第 23 条 · 义务](行为规范005.lean#L395) · [第 24 条 · 并列两项任务](条文补录1101.lean#L611) · [第 25 条 · 并列三项任务](条文补录1101.lean#L624) · [第 26 条 · 并列两项任务](条文补录1101.lean#L637) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L752) · [第 28 条 · 支持事项](条文补录1501.lean#L782) · [29](内蒙古自治区建设国家向北开放重要桥头堡促进条例.lean#L26) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L770) · [第 31 条 · 推动职责核对](条文补录2801.lean#L611) · [第 32 条 · 义务](行为规范005.lean#L399) · [第 33 条 · 地方治理明确措施的记录](条文补录21101.lean#L525) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 36 条 · 地方治理明确措施的记录](条文补录21101.lean#L544) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L563) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L753) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L582) · [第 40 条 · 义务](行为规范005.lean#L403) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L772) · [第 42 条 · 义务](行为规范005.lean#L407) · [第 43 条 · 并列两项任务](条文补录1101.lean#L650) · [第 44 条 · 义务](行为规范005.lean#L411) · [第 45 条 · 义务](行为规范005.lean#L415) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 47 条 · 支持事项](条文补录1501.lean#L796) · [第 48 条 · 义务](行为规范005.lean#L419) · [第 49 条 · 并列三项任务](条文补录1101.lean#L663) · [第 50 条 · 并列四项任务](条文补录1101.lean#L676) · [第 51 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L262) · [第 52 条 · 义务](行为规范005.lean#L423) · [第 53 条 · 义务](行为规范005.lean#L427) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 55 条 · 义务](行为规范005.lean#L431) · [第 56 条 · 义务](行为规范005.lean#L435) · [第 57 条 · 并列三项任务](条文补录1101.lean#L689) · [第 58 条 · 推动职责核对](条文补录2801.lean#L624) · [第 59 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L788) · [第 61 条 · 并列两项任务](条文补录1101.lean#L702) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 64 条 · 主语或事项与履行记录](条文补录10701.lean#L806) · [第 65 条 · 鼓励事项](条文补录1501.lean#L810) · [第 66 条 · 政策表述与资格](条文补录1901.lean#L937) · [第 67 条 · 政策表述与资格](条文补录1901.lean#L951) · [第 68 条 · 义务](行为规范005.lean#L439) · [第 69 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 70 条 · 实施事项](条文补录1701.lean#L285) · [第 71 条 · 工作措施与目标分列核对](条文补录10401.lean#L791) · [第 72 条 · 并列四项任务](条文补录1101.lean#L715) · [第 73 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L138) · [第 74 条 · 义务](行为规范005.lean#L443) · [第 75 条 · 义务](行为规范005.lean#L447) · [第 76 条 · 义务](行为规范005.lean#L451) · [第 77 条 · 并列三项任务](条文补录1101.lean#L728) · [第 78 条 · 加强工作力度核对](条文补录2801.lean#L637) · [第 79 条 · 并列五项任务](条文补录1101.lean#L741) · [第 80 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 81 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 82 条 · 两类引用要求核对](条文补录5201.lean#L792) · [第 83 条 · 义务](行为规范005.lean#L455) · [第 84 条 · 另有规定援引核对](条文补录8001.lean#L356) · [第 85 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 86 条 · 何时开始施行](条文补录002.lean#L588) |
| [内蒙古自治区建设国家重要农畜产品生产基地促进条例](原文/内蒙古自治区建设国家重要农畜产品生产基地促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L642) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L824) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L842) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L386) · [第 8 条 · 直接负责事项](条文补录801.lean#L1121) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 12 条 · 义务](行为规范005.lean#L462) · [第 13 条 · 义务](行为规范005.lean#L466) · [第 14 条 · 义务](行为规范005.lean#L470) · [第 15 条 · 义务](行为规范005.lean#L474) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 17 条 · 义务](行为规范005.lean#L478) · [第 18 条 · 义务](行为规范005.lean#L482) · [第 19 条 · 义务](行为规范005.lean#L486) · [第 20 条 · 义务](行为规范005.lean#L490) · [第 21 条 · 义务](行为规范005.lean#L494) · [第 22 条 · 义务](行为规范005.lean#L498) · [第 23 条 · 义务](行为规范005.lean#L502) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L101) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L584) · [第 26 条 · 义务](行为规范005.lean#L506) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L601) · [第 28 条 · 义务](行为规范005.lean#L510) · [第 29 条 · 义务](行为规范005.lean#L514) · [第 30 条 · 义务](行为规范005.lean#L518) · [第 31 条 · 义务](行为规范005.lean#L522) · [第 32 条 · 义务](行为规范005.lean#L526) · [第 33 条 · 义务](行为规范005.lean#L530) · [第 34 条 · 义务](行为规范005.lean#L534) · [第 35 条 · 义务](行为规范005.lean#L538) · [第 36 条 · 义务](行为规范005.lean#L542) · [第 37 条 · 义务](行为规范005.lean#L546) · [38](内蒙古自治区建设国家重要农畜产品生产基地促进条例.lean#L11) · [第 39 条 · 义务](行为规范005.lean#L550) · [第 40 条 · 义务](行为规范005.lean#L554) · [第 41 条 · 义务](行为规范005.lean#L558) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 43 条 · 义务](行为规范005.lean#L562) · [第 44 条 · 义务](行为规范005.lean#L566) · [第 45 条 · 义务](行为规范005.lean#L570) · [第 46 条 · 并列五项任务](条文补录1101.lean#L754) · [第 47 条 · 义务](行为规范005.lean#L574) · [第 48 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 49 条 · 义务](行为规范005.lean#L578) · [第 50 条 · 义务](行为规范005.lean#L582) · [第 51 条 · 并列四项任务](条文补录1101.lean#L767) · [第 52 条 · 义务](行为规范005.lean#L586) · [第 53 条 · 义务](行为规范005.lean#L590) · [第 54 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 55 条 · 义务](行为规范005.lean#L594) · [第 56 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [57](内蒙古自治区建设国家重要农畜产品生产基地促进条例.lean#L26) · [第 58 条 · 义务](行为规范005.lean#L598) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L860) · [第 60 条 · 明示途径核对](条文补录2701.lean#L441) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 62 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 63 条 · 义务](行为规范005.lean#L602) · [第 64 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 65 条 · 义务](行为规范005.lean#L606) · [第 66 条 · 义务](行为规范005.lean#L610) · [第 67 条 · 义务](行为规范005.lean#L614) · [第 68 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 69 条 · 义务](行为规范005.lean#L618) · [第 70 条 · 制度建立和完善分项核对](条文补录7201.lean#L401) · [第 71 条 · 义务](行为规范005.lean#L622) · [第 72 条 · 义务](行为规范005.lean#L626) · [第 73 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 74 条 · 义务](行为规范005.lean#L630) · [第 75 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 76 条 · 义务](行为规范005.lean#L634) · [第 77 条 · 另有规定援引核对](条文补录8001.lean#L371) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 79 条 · 何时开始施行](条文补录002.lean#L601) |
| [内蒙古自治区建设国家重要能源和战略资源基地促进条例](原文/内蒙古自治区建设国家重要能源和战略资源基地促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L657) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L620) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L416) · [第 6 条 · 义务](行为规范005.lean#L641) · [第 7 条 · 义务](行为规范005.lean#L645) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 10 条 · 规定要求核对](条文补录1401.lean#L624) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L810) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [第 19 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L829) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L848) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L867) · [第 24 条 · 制度建设动作核对](条文补录7201.lean#L431) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L981) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L886) · [第 27 条 · 鼓励事项](条文补录1501.lean#L838) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1000) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L639) · [第 30 条 · 地方治理明确措施的记录](条文补录21101.lean#L658) · [第 31 条 · 义务](行为规范005.lean#L649) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1019) · [第 33 条 · 政策表述与方式](条文补录1901.lean#L993) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L905) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L924) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1038) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1057) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L943) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L962) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L981) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 43 条 · 义务](行为规范005.lean#L653) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L871) · [45](内蒙古自治区建设国家重要能源和战略资源基地促进条例.lean#L11) · [第 46 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L10) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L1000) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L1019) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L1038) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L1057) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 53 条 · 普遍禁止](条文补录701.lean#L573) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L1076) · [第 55 条 · 制度建设动作核对](条文补录7201.lean#L446) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L1095) · [57](内蒙古自治区建设国家重要能源和战略资源基地促进条例.lean#L30) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L1114) · [第 59 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1076) · [第 60 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1095) · [第 61 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1114) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L1133) · [第 63 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1133) · [第 64 条 · 工作措施与目标分列核对](条文补录10401.lean#L1152) · [第 65 条 · 义务](行为规范005.lean#L657) · [第 66 条 · 义务](行为规范005.lean#L661) · [第 67 条 · 可选办理方式](条文补录3101.lean#L544) · [第 68 条 · 义务](行为规范005.lean#L665) · [第 69 条 · 工作措施与目标分列核对](条文补录10401.lean#L1171) · [第 70 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1152) · [第 71 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L41) · [第 72 条 · 主语或事项与履行记录](条文补录10701.lean#L878) · [第 73 条 · 加强工作](条文补录1701.lean#L298) · [第 74 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 75 条 · 义务](行为规范005.lean#L669) · [第 76 条 · 两类引用要求核对](条文补录5201.lean#L807) · [第 77 条 · 另有规定援引核对](条文补录8001.lean#L386) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 79 条 · 何时开始施行](条文补录002.lean#L614) |
| [内蒙古自治区建设我国北方重要生态安全屏障促进条例](原文/内蒙古自治区建设我国北方重要生态安全屏障促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a) | 99 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L672) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L896) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L461) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 8 条 · 直接负责事项](条文补录801.lean#L1136) · [第 9 条 · 义务](行为规范005.lean#L676) · [第 10 条 · 规定要求核对](条文补录1401.lean#L637) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 12 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L844) · [13](内蒙古自治区建设我国北方重要生态安全屏障促进条例.lean#L11) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L915) · [第 15 条 · 并列两项任务](条文补录1101.lean#L780) · [第 16 条 · 义务](行为规范005.lean#L680) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [18](内蒙古自治区建设我国北方重要生态安全屏障促进条例.lean#L30) · [第 19 条 · 明示途径核对](条文补录2701.lean#L454) · [第 20 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L279) · [第 21 条 · 义务](行为规范005.lean#L684) · [第 22 条 · 义务](行为规范005.lean#L688) · [第 23 条 · 义务](行为规范005.lean#L692) · [第 24 条 · 义务](行为规范005.lean#L696) · [第 25 条 · 义务](行为规范005.lean#L700) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L476) · [第 27 条 · 义务](行为规范005.lean#L704) · [第 28 条 · 义务](行为规范005.lean#L708) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L156) · [第 31 条 · 明示的遵守事项与依据](条文补录25501.lean#L41) · [第 32 条 · 义务](行为规范005.lean#L712) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 35 条 · 并列三项任务](条文补录1101.lean#L793) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L933) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 39 条 · 义务](行为规范005.lean#L716) · [第 40 条 · 义务](行为规范005.lean#L720) · [第 41 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 42 条 · 义务](行为规范005.lean#L724) · [第 43 条 · 义务](行为规范005.lean#L728) · [第 44 条 · 义务](行为规范005.lean#L732) · [第 45 条 · 义务](行为规范005.lean#L736) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 47 条 · 义务](行为规范005.lean#L740) · [第 48 条 · 义务](行为规范005.lean#L744) · [第 49 条 · 义务](行为规范005.lean#L748) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 51 条 · 义务](行为规范005.lean#L752) · [第 52 条 · 义务](行为规范005.lean#L756) · [第 53 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [第 54 条 · 义务](行为规范005.lean#L760) · [第 55 条 · 义务](行为规范005.lean#L764) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 57 条 · 各级职责](条文补录701.lean#L586) · [第 58 条 · 义务](行为规范005.lean#L768) · [第 59 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 60 条 · 义务](行为规范005.lean#L772) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L1190) · [第 62 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1171) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 64 条 · 义务](行为规范005.lean#L776) · [第 65 条 · 义务](行为规范005.lean#L780) · [第 66 条 · 制度运行与推行核对](条文补录7201.lean#L491) · [第 67 条 · 义务](行为规范005.lean#L784) · [第 68 条 · 义务](行为规范005.lean#L788) · [第 69 条 · 义务](行为规范005.lean#L792) · [第 70 条 · 义务](行为规范005.lean#L796) · [第 71 条 · 义务](行为规范005.lean#L800) · [第 72 条 · 义务](行为规范005.lean#L804) · [第 73 条 · 义务](行为规范005.lean#L808) · [第 74 条 · 义务](行为规范005.lean#L812) · [第 75 条 · 义务](行为规范005.lean#L816) · [第 76 条 · 工作措施与目标分列核对](条文补录10401.lean#L1209) · [第 77 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 78 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 79 条 · 义务](行为规范005.lean#L820) · [第 80 条 · 义务](行为规范005.lean#L824) · [第 81 条 · 义务](行为规范005.lean#L828) · [第 82 条 · 各级职责](条文补录701.lean#L599) · [第 83 条 · 义务](行为规范005.lean#L832) · [第 84 条 · 义务](行为规范005.lean#L836) · [第 85 条 · 义务](行为规范005.lean#L840) · [第 86 条 · 义务](行为规范005.lean#L844) · [第 87 条 · 义务](行为规范005.lean#L848) · [第 88 条 · 义务](行为规范005.lean#L852) · [第 89 条 · 并列三项任务](条文补录1101.lean#L806) · [第 90 条 · 办理程度核对](条文补录2501.lean#L624) · [第 91 条 · 义务](行为规范005.lean#L856) · [第 92 条 · 义务](行为规范005.lean#L860) · [第 93 条 · 义务](行为规范005.lean#L864) · [第 94 条 · 义务](行为规范005.lean#L868) · [第 95 条 · 可选申请及提议](条文补录3101.lean#L558) · [第 96 条 · 两类引用要求核对](条文补录5201.lean#L822) · [第 97 条 · 另有规定援引核对](条文补录8001.lean#L401) · [第 98 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 99 条 · 何时开始施行](条文补录002.lean#L627) |
| [内蒙古自治区引绰济辽工程管理和保护条例](原文/内蒙古自治区引绰济辽工程管理和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 并列两项任务](条文补录1101.lean#L819) · [第 5 条 · 义务](行为规范005.lean#L875) · [第 6 条 · 职责主体与前置条件](条文补录19601.lean#L29) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L677) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 9 条 · 义务](行为规范005.lean#L879) · [第 10 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L63) · [12](内蒙古自治区引绰济辽工程管理和保护条例.lean#L11) · [第 13 条 · 禁止行为](条文补录002.lean#L640) · [14](内蒙古自治区引绰济辽工程管理和保护条例.lean#L33) · [第 15 条 · 征求职责核对](条文补录2801.lean#L676) · [第 16 条 · 分句条件义务](条文补录601.lean#L989) · [第 17 条 · 义务](行为规范005.lean#L883) · [第 18 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L637) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L837) · [第 22 条 · 义务](行为规范005.lean#L887) · [第 23 条 · 义务](行为规范005.lean#L891) · [第 24 条 · 有外部责任规定时转引](条文补录10501.lean#L677) · [第 25 条 · 罚款区间](数值规则.lean#L794) · [第 26 条 · 罚款区间](条文补录002.lean#L657) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 28 条 · 何时开始施行](条文补录002.lean#L672) |
| [内蒙古自治区志愿服务条例](原文/内蒙古自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L687) · [第 3 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 4 条 · 义务](行为规范002.lean#L55) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1190) · [第 6 条 · 并列两项任务](条文补录1101.lean#L832) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 8 条 · 鼓励事项](条文补录1501.lean#L852) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L1228) · [第 10 条 · 转引依据与办理记录](条文补录14808.lean#L26) · [第 11 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 12 条 · 普遍禁止](条文补录701.lean#L612) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L156) · [第 14 条 · 分项义务](条文补录301.lean#L1730) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 16 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 17 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 18 条 · 并列义务](条文补录401.lean#L1744) · [第 19 条 · 分项义务](条文补录301.lean#L1750) · [第 20 条 · 主体许可行为](条文补录901.lean#L1078) · [第 21 条 · 政策表述与资格](条文补录1901.lean#L1049) · [第 22 条 · 义务](行为规范002.lean#L59) · [第 23 条 · 转引依据与办理记录](条文补录14808.lean#L42) · [第 24 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1209) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 26 条 · 并列义务](条文补录401.lean#L1757) · [第 27 条 · 普遍禁止](条文补录701.lean#L625) · [第 28 条 · 普遍禁止](条文补录701.lean#L638) · [第 29 条 · 义务](行为规范002.lean#L63) · [第 30 条 · 列举情形之一](条文补录301.lean#L1774) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 32 条 · 义务](行为规范002.lean#L67) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 34 条 · 分句条件义务](条文补录601.lean#L1054) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 36 条 · 分句条件义务](条文补录601.lean#L1067) · [第 37 条 · 条件许可行为](条文补录901.lean#L1091) · [第 38 条 · 两条可选路径核对](条文补录5301.lean#L123) · [第 39 条 · 两项措施逐项核对](条文补录14814.lean#L50) · [第 40 条 · 支持职责核对](条文补录2801.lean#L689) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L866) · [第 43 条 · 义务](行为规范002.lean#L71) · [第 44 条 · 义务](行为规范002.lean#L75) · [第 45 条 · 义务](行为规范002.lean#L79) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L1092) · [第 47 条 · 行动合法性核对](条文补录2501.lean#L676) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L880) · [第 50 条 · 鼓励与支持事项](条文补录1501.lean#L894) · [第 51 条 · 义务](行为规范002.lean#L83) · [52](内蒙古自治区志愿服务条例.lean#L11) · [第 53 条 · 另有规定援引核对](条文补录8001.lean#L416) · [第 54 条 · 限期指令核对](条文补录2601.lean#L152) · [第 55 条 · 限期指令核对](条文补录2601.lean#L166) · [56](内蒙古自治区志愿服务条例.lean#L30) · [第 57 条 · 何时开始施行](条文补录14201.lean#L1109) |
| [内蒙古自治区教育条例](原文/内蒙古自治区教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9) | 111 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L299) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L702) · [第 3 条 · 加强工作](条文补录1701.lean#L311) · [第 4 条 · 义务和义务分句分别核对](条文补录10301.lean#L124) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 6 条 · 各级职责](条文补录701.lean#L651) · [第 7 条 · 义务](行为规范006.lean#L12) · [第 8 条 · 义务](行为规范006.lean#L16) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 11 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L140) · [第 12 条 · 义务](行为规范006.lean#L20) · [第 13 条 · 直接负责事项](条文补录801.lean#L1151) · [第 14 条 · 义务](行为规范006.lean#L24) · [第 15 条 · 义务](行为规范006.lean#L28) · [第 16 条 · 义务](行为规范006.lean#L32) · [第 17 条 · 依规办理核对](条文补录3801.lean#L292) · [第 18 条 · 义务](行为规范006.lean#L36) · [第 19 条 · 义务](行为规范006.lean#L40) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 23 条 · 并列行为核对](条文补录2301.lean#L544) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L702) · [第 25 条 · 义务](行为规范006.lean#L44) · [第 26 条 · 各级职责](条文补录701.lean#L664) · [第 27 条 · 义务](行为规范006.lean#L48) · [第 28 条 · 义务](行为规范006.lean#L52) · [第 29 条 · 义务](行为规范006.lean#L56) · [第 30 条 · 义务](行为规范006.lean#L60) · [第 31 条 · 义务](行为规范006.lean#L64) · [第 32 条 · 义务](行为规范006.lean#L68) · [第 33 条 · 数量下限](条文补录101.lean#L1470) · [第 34 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 36 条 · 义务和禁令分句分别核对](条文补录10301.lean#L156) · [第 37 条 · 义务](行为规范006.lean#L72) · [第 38 条 · 分句条件义务](条文补录601.lean#L1080) · [第 39 条 · 义务](行为规范006.lean#L76) · [第 40 条 · 义务](行为规范006.lean#L80) · [第 41 条 · 义务](行为规范006.lean#L84) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 43 条 · 义务](行为规范006.lean#L88) · [第 44 条 · 义务](行为规范006.lean#L92) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1228) · [第 46 条 · 办理程度核对](条文补录2501.lean#L689) · [第 47 条 · 义务](行为规范006.lean#L96) · [第 48 条 · 义务](行为规范006.lean#L100) · [第 49 条 · 义务](行为规范006.lean#L104) · [第 50 条 · 义务](行为规范006.lean#L108) · [第 51 条 · 义务](行为规范006.lean#L112) · [第 52 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L1247) · [第 54 条 · 义务](行为规范006.lean#L116) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 56 条 · 义务](行为规范006.lean#L120) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 58 条 · 明列依据与办理记录核对](条文补录15001.lean#L11) · [第 59 条 · 义务](行为规范006.lean#L124) · [第 60 条 · 义务](行为规范006.lean#L128) · [第 61 条 · 义务](行为规范006.lean#L132) · [第 62 条 · 义务](行为规范006.lean#L136) · [第 63 条 · 主语或事项与履行记录](条文补录10701.lean#L951) · [第 64 条 · 义务](行为规范006.lean#L140) · [第 65 条 · 地方治理明确措施的记录](条文补录21101.lean#L696) · [第 66 条 · 义务](行为规范006.lean#L144) · [第 67 条 · 义务](行为规范006.lean#L148) · [第 68 条 · 义务](行为规范006.lean#L152) · [第 69 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 70 条 · 许可条件与方式](条文补录2101.lean#L506) · [第 71 条 · 单独分句中的选择办理](条文补录16401.lean#L371) · [第 72 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 73 条 · 单独分句中的选择办理](条文补录16401.lean#L389) · [第 74 条 · 两类学校的法律地位](条文补录37201.lean#L6) · [第 75 条 · 义务](行为规范006.lean#L156) · [第 76 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [77](内蒙古自治区教育条例.lean#L11) · [第 78 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L172) · [第 79 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [80](内蒙古自治区教育条例.lean#L30) · [第 81 条 · 两项禁止](条文补录601.lean#L1093) · [第 82 条 · 义务](行为规范006.lean#L160) · [第 83 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 84 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L94) · [第 85 条 · 健全或完善事项](条文补录1601.lean#L623) · [第 86 条 · 义务](行为规范006.lean#L164) · [第 87 条 · 义务](行为规范006.lean#L168) · [第 88 条 · 义务](行为规范006.lean#L172) · [第 89 条 · 义务](行为规范006.lean#L176) · [第 90 条 · 各级职责](条文补录701.lean#L677) · [第 91 条 · 规定要求核对](条文补录1401.lean#L650) · [第 92 条 · 义务](行为规范006.lean#L180) · [第 93 条 · 义务](行为规范006.lean#L184) · [第 94 条 · 义务](行为规范006.lean#L188) · [第 95 条 · 主语或事项与履行记录](条文补录10701.lean#L969) · [第 96 条 · 义务](行为规范006.lean#L192) · [第 97 条 · 义务](行为规范006.lean#L196) · [第 98 条 · 义务](行为规范006.lean#L200) · [第 99 条 · 义务](行为规范006.lean#L204) · [第 100 条 · 义务](行为规范006.lean#L208) · [第 101 条 · 禁止行为](条文补录002.lean#L726) · [第 102 条 · 义务](行为规范006.lean#L212) · [第 103 条 · 义务](行为规范006.lean#L216) · [第 104 条 · 义务](行为规范006.lean#L220) · [第 105 条 · 依指定依据办理](条文补录1201.lean#L1105) · [第 106 条 · 另有规定援引核对](条文补录8001.lean#L431) · [第 107 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 108 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 109 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 110 条 · 参照执行与事项核对](条文补录8501.lean#L319) · [第 111 条 · 何时开始施行](条文补录14201.lean#L1123) |
| [内蒙古自治区数字经济促进条例](原文/内蒙古自治区数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L717) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L715) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L1266) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1247) · [第 7 条 · 义务](行为规范006.lean#L227) · [第 8 条 · 义务](行为规范006.lean#L231) · [第 9 条 · 所据情况和办理记录](条文补录10901.lean#L335) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 11 条 · 并列原则核对](条文补录1401.lean#L663) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 13 条 · 义务](行为规范006.lean#L235) · [第 14 条 · 义务](行为规范006.lean#L239) · [第 15 条 · 义务](行为规范006.lean#L243) · [第 16 条 · 义务](行为规范006.lean#L247) · [第 17 条 · 并列两项任务](条文补录1101.lean#L845) · [18](内蒙古自治区数字经济促进条例.lean#L11) · [第 19 条 · 义务](行为规范006.lean#L251) · [第 20 条 · 义务](行为规范006.lean#L255) · [第 21 条 · 条件义务](条文补录401.lean#L1770) · [第 22 条 · 推动职责核对](条文补录2801.lean#L715) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 24 条 · 并列两项任务](条文补录1101.lean#L858) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1266) · [第 26 条 · 义务](行为规范006.lean#L259) · [第 27 条 · 义务](行为规范006.lean#L263) · [第 28 条 · 义务](行为规范006.lean#L267) · [第 29 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 30 条 · 义务](行为规范006.lean#L271) · [第 31 条 · 并列三项任务](条文补录1101.lean#L871) · [第 32 条 · 并列三项任务](条文补录1101.lean#L884) · [第 33 条 · 并列两项任务](条文补录1101.lean#L897) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 35 条 · 义务](行为规范006.lean#L275) · [第 36 条 · 义务](行为规范006.lean#L279) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L908) · [第 38 条 · 义务](行为规范006.lean#L283) · [第 39 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L96) · [第 40 条 · 并列五项任务](条文补录1101.lean#L910) · [第 41 条 · 并列三项任务](条文补录1101.lean#L923) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 43 条 · 推动职责核对](条文补录2801.lean#L728) · [第 44 条 · 义务](行为规范006.lean#L287) · [第 45 条 · 并列五项任务](条文补录1101.lean#L936) · [第 46 条 · 义务](行为规范006.lean#L291) · [第 47 条 · 义务](行为规范006.lean#L295) · [第 48 条 · 并列五项任务](条文补录1101.lean#L949) · [第 49 条 · 义务](行为规范006.lean#L299) · [第 50 条 · 义务](行为规范006.lean#L303) · [第 51 条 · 义务](行为规范006.lean#L307) · [第 52 条 · 推动职责核对](条文补录2801.lean#L741) · [第 53 条 · 义务](行为规范006.lean#L311) · [第 54 条 · 义务](行为规范006.lean#L315) · [第 55 条 · 义务](行为规范006.lean#L319) · [第 56 条 · 鼓励与支持事项](条文补录1501.lean#L922) · [第 57 条 · 义务](行为规范006.lean#L323) · [第 58 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 60 条 · 及时办理](条文补录1201.lean#L1118) · [第 61 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 62 条 · 义务](行为规范006.lean#L327) · [第 63 条 · 义务](行为规范006.lean#L331) · [第 64 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 65 条 · 义务](行为规范006.lean#L335) · [第 66 条 · 纳入或列入事项](条文补录1601.lean#L662) · [67](内蒙古自治区数字经济促进条例.lean#L28) · [第 68 条 · 义务](行为规范006.lean#L339) · [第 69 条 · 义务](行为规范006.lean#L343) · [第 70 条 · 义务](行为规范006.lean#L347) · [第 71 条 · 义务](行为规范006.lean#L351) · [第 72 条 · 两类引用要求核对](条文补录5201.lean#L852) · [第 73 条 · 义务](行为规范006.lean#L355) · [第 74 条 · 另有规定援引核对](条文补录8001.lean#L446) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 76 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 77 条 · 何时开始施行](条文补录002.lean#L743) |
| [内蒙古自治区文明行为促进条例](原文/内蒙古自治区文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L732) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 5 条 · 办理程度核对](条文补录2501.lean#L702) · [第 6 条 · 义务](行为规范006.lean#L362) · [第 7 条 · 清单义务适用](条文补录2001.lean#L293) · [第 8 条 · 并列两项任务](条文补录1101.lean#L962) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 11 条 · 义务](行为规范006.lean#L366) · [第 12 条 · 义务](行为规范006.lean#L370) · [第 13 条 · 义务](行为规范006.lean#L374) · [第 14 条 · 首项核对办理规定](条文补录17501.lean#L75) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 19 条 · 首项核对办理规定](条文补录17501.lean#L96) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L174) · [第 25 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 26 条 · 首项核对政策支持](条文补录17501.lean#L117) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 28 条 · 鼓励事项](条文补录1501.lean#L936) · [第 29 条 · 并列五项任务](条文补录1101.lean#L975) · [第 30 条 · 义务](行为规范006.lean#L378) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 32 条 · 义务](行为规范006.lean#L382) · [第 33 条 · 义务](行为规范006.lean#L386) · [第 34 条 · 周期办理](条文补录1201.lean#L1131) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 36 条 · 制度建设动作核对](条文补录7201.lean#L506) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 38 条 · 义务](行为规范006.lean#L390) · [第 39 条 · 制度建立和完善分项核对](条文补录7201.lean#L521) · [第 40 条 · 主体许可行为](条文补录901.lean#L1104) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 42 条 · 如实提供](条文补录1201.lean#L1144) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 44 条 · 办理程度核对](条文补录2501.lean#L715) · [第 45 条 · 健全或完善事项](条文补录1601.lean#L688) · [46](内蒙古自治区文明行为促进条例.lean#L11) · [第 47 条 · 罚款区间](条文补录002.lean#L756) · [第 48 条 · 罚款上限](条文补录101.lean#L1482) · [第 49 条 · 罚款区间](数值规则.lean#L820) · [第 50 条 · 罚款区间](条文补录002.lean#L769) · [第 51 条 · 罚款区间](条文补录002.lean#L785) · [第 52 条 · 罚款区间](条文补录002.lean#L798) · [第 53 条 · 罚款区间](条文补录002.lean#L814) · [第 54 条 · 任一情形](条文补录002.lean#L830) · [第 55 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L249) · [57](内蒙古自治区文明行为促进条例.lean#L28) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 59 条 · 何时开始施行](条文补录14201.lean#L1137) |
| [内蒙古自治区文物保护条例](原文/内蒙古自治区文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L317) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L747) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L29) · [第 4 条 · 完整引文语境下的行使权利](条文补录17801.lean#L209) · [第 5 条 · 直接负责事项](条文补录801.lean#L1166) · [6](内蒙古自治区文物保护条例.lean#L11) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1285) · [第 8 条 · 义务](行为规范006.lean#L397) · [第 9 条 · 义务](行为规范006.lean#L401) · [第 10 条 · 义务](行为规范006.lean#L405) · [第 11 条 · 加强工作](条文补录1701.lean#L324) · [第 12 条 · 加强工作](条文补录1701.lean#L337) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L867) · [14](内蒙古自治区文物保护条例.lean#L27) · [第 15 条 · 义务](行为规范006.lean#L409) · [第 16 条 · 组织实施主体](条文补录2201.lean#L714) · [第 17 条 · 办理管理主体](条文补录2201.lean#L727) · [第 18 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L138) · [第 19 条 · 符合要求核对](条文补录3801.lean#L306) · [第 20 条 · 会同办理许可核对](条文补录4401.lean#L44) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1036) · [第 22 条 · 义务](行为规范006.lean#L413) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L370) · [第 24 条 · 条件义务](条文补录401.lean#L1783) · [第 25 条 · 报告报送要求](条文补录2401.lean#L245) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 27 条 · 条件义务](条文补录401.lean#L1796) · [第 28 条 · 普遍禁止](条文补录701.lean#L690) · [第 29 条 · 主体许可行为](条文补录901.lean#L1117) · [第 30 条 · 主体许可行为](条文补录901.lean#L1130) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1119) · [第 32 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 34 条 · 并列行为核对](条文补录2301.lean#L558) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 36 条 · 义务](行为规范006.lean#L417) · [第 37 条 · 义务](行为规范006.lean#L421) · [第 38 条 · 义务](行为规范006.lean#L425) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L882) · [第 40 条 · 分句条件义务](条文补录601.lean#L1132) · [第 41 条 · 条件义务](条文补录401.lean#L1809) · [第 42 条 · 逐项禁令核对](条文补录4301.lean#L172) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 44 条 · 义务](行为规范006.lean#L429) · [第 45 条 · 义务](行为规范006.lean#L433) · [第 46 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 48 条 · 义务](行为规范006.lean#L437) · [第 49 条 · 义务](行为规范006.lean#L441) · [第 50 条 · 有外部责任规定时转引](条文补录10501.lean#L696) · [第 51 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 53 条 · 何时开始施行](条文补录002.lean#L846) |
| [内蒙古自治区旅游条例](原文/内蒙古自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L762) · [第 3 条 · 并列原则核对](条文补录1401.lean#L676) · [第 4 条 · 义务](行为规范006.lean#L448) · [第 5 条 · 直接负责事项](条文补录801.lean#L1181) · [第 6 条 · 义务](行为规范006.lean#L452) · [第 7 条 · 义务](行为规范006.lean#L456) · [第 8 条 · 义务](行为规范006.lean#L460) · [第 9 条 · 鼓励事项](条文补录1501.lean#L950) · [第 10 条 · 组织实施主体](条文补录2201.lean#L740) · [第 11 条 · 组织活动](条文补录1701.lean#L350) · [第 12 条 · 义务](行为规范006.lean#L464) · [第 13 条 · 办理程度核对](条文补录2501.lean#L728) · [第 14 条 · 义务](行为规范006.lean#L468) · [第 15 条 · 义务](行为规范006.lean#L472) · [第 16 条 · 义务](行为规范006.lean#L476) · [第 17 条 · 义务](行为规范006.lean#L480) · [第 18 条 · 义务](行为规范006.lean#L484) · [第 19 条 · 义务](行为规范006.lean#L488) · [第 20 条 · 义务](行为规范006.lean#L492) · [第 21 条 · 义务](行为规范006.lean#L496) · [第 22 条 · 义务](行为规范006.lean#L500) · [第 23 条 · 义务](行为规范006.lean#L504) · [第 24 条 · 义务](行为规范006.lean#L508) · [第 25 条 · 书面方式](条文补录1201.lean#L1157) · [第 26 条 · 并列行为核对](条文补录2301.lean#L572) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 28 条 · 义务](行为规范006.lean#L512) · [第 29 条 · 条件义务](条文补录401.lean#L1822) · [第 30 条 · 义务](行为规范006.lean#L516) · [第 31 条 · 条件义务](条文补录402.lean#L15) · [第 32 条 · 禁止行为](条文补录002.lean#L859) · [第 33 条 · 事前履责分支核对](条文补录3701.lean#L614) · [第 34 条 · 分句条件禁止](条文补录601.lean#L1145) · [第 35 条 · 并列义务](条文补录402.lean#L28) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L1158) · [第 37 条 · 与字限定与同案行为核对](条文补录8101.lean#L296) · [38](内蒙古自治区旅游条例.lean#L11) · [第 39 条 · 并列两项任务](条文补录1101.lean#L988) · [第 40 条 · 分项禁止](条文补录301.lean#L1796) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 42 条 · 完整引文语境下的履行义务](条文补录17801.lean#L227) · [43](内蒙古自治区旅游条例.lean#L26) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L1170) · [第 46 条 · 单类引用要求核对](条文补录5201.lean#L897) · [第 47 条 · 依法履行事项核对](条文补录5501.lean#L110) · [第 48 条 · 必经手续要求](条文补录3501.lean#L69) · [第 49 条 · 明确事项核对](条文补录3001.lean#L116) · [第 50 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 51 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 52 条 · 义务](行为规范006.lean#L520) · [第 53 条 · 全部条件](条文补录002.lean#L876) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 55 条 · 条件义务](条文补录402.lean#L41) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 57 条 · 阶段义务](条文补录501.lean#L613) · [第 58 条 · 并列义务](条文补录402.lean#L54) · [第 59 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 60 条 · 义务](行为规范006.lean#L524) · [第 61 条 · 义务](行为规范006.lean#L528) · [第 62 条 · 义务](行为规范006.lean#L532) · [第 63 条 · 期限余量](数值规则.lean#L833) · [第 64 条 · 义务](行为规范006.lean#L536) · [第 65 条 · 有外部责任规定时转引](条文补录10501.lean#L715) · [第 66 条 · 罚款区间](条文补录002.lean#L896) · [第 67 条 · 罚款区间](条文补录002.lean#L909) · [第 68 条 · 罚款区间](条文补录002.lean#L922) · [第 69 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 70 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 71 条 · 何时开始施行](条文补录14201.lean#L1151) |
| [内蒙古自治区旗县级人民代表大会常务委员会工作条例](原文/内蒙古自治区旗县级人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L210) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L96) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1304) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L734) · [第 6 条 · 主体许可行为](条文补录901.lean#L1143) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 8 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 9 条 · 决定审批主体](条文补录2201.lean#L753) · [第 10 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L296) · [第 11 条 · 按项核对列明工作](条文补录9301.lean#L148) · [第 12 条 · 行政区域与归属范围](条文补录31601.lean#L80) · [第 13 条 · 所据情况和办理记录](条文补录10901.lean#L352) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L369) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L267) · [第 16 条 · 可选决策程序](条文补录3101.lean#L572) · [第 17 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 18 条 · 明示公职主体的承办范围](条文补录23601.lean#L32) · [第 19 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L81) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 21 条 · 备案报送与收件事实](条文补录11601.lean#L98) · [第 22 条 · 前件和对应事项之期间办理](条文补录19501.lean#L386) · [第 23 条 · 前件和对应事项之期间办理](条文补录19501.lean#L404) · [第 24 条 · 指定主体作出决定的核对](条文补录13901.lean#L605) · [第 25 条 · 委员会的设立记录](条文补录12001.lean#L27) · [第 26 条 · 本地机关的归属和特定职务](条文补录31401.lean#L73) · [第 27 条 · 条件许可行为](条文补录901.lean#L1156) · [28](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L11) · [29](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L25) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 33 条 · 分句条件义务](条文补录601.lean#L1171) · [34](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L46) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 36 条 · 全体过半数核对](条文补录3601.lean#L28) · [第 37 条 · 常务委员会会议履职保障](条文补录37104.lean#L6) · [第 38 条 · 协同办理与事项范围](条文补录21501.lean#L75) · [第 39 条 · 可选委托、授权及邀请](条文补录3101.lean#L586) · [第 40 条 · 职责清单中适用项目的记录](条文补录12801.lean#L284) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L600) · [第 42 条 · 机构定位的正向归入](条文补录21201.lean#L232) · [第 43 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L488) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 45 条 · 协同办理与事项范围](条文补录21501.lean#L97) · [第 46 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 47 条 · 地方治理明确措施的记录](条文补录21101.lean#L753) · [第 48 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 49 条 · 所据情况和办理记录](条文补录10901.lean#L386) · [第 50 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L177) · [第 51 条 · 办事时间与组织方式的限定](条文补录36401.lean#L48) · [第 52 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 53 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 54 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L84) · [第 55 条 · 条件许可行为](条文补录901.lean#L1169) · [第 56 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L313) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 58 条 · 何时开始施行](条文补录14201.lean#L1165) |
| [内蒙古自治区旗县级人民代表大会常务委员会议事规则](原文/内蒙古自治区旗县级人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L335) · [第 2 条 · 义务](行为规范002.lean#L90) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L622) · [第 4 条 · 义务](行为规范002.lean#L94) · [第 5 条 · 条件许可行为](条文补录901.lean#L1182) · [第 6 条 · 过半数](条文补录101.lean#L1493) · [第 7 条 · 提请决定与决定记录](条文补录11601.lean#L115) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L614) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L628) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L628) · [第 11 条 · 办理管理主体](条文补录2201.lean#L766) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [13](内蒙古自治区旗县级人民代表大会常务委员会议事规则.lean#L11) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [16](内蒙古自治区旗县级人民代表大会常务委员会议事规则.lean#L25) · [第 17 条 · 可选行为记录](条文补录14205.lean#L31) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 19 条 · 撤回后终止审议或质询](条文补录18601.lean#L129) · [第 20 条 · 报告报送要求](条文补录2401.lean#L258) · [第 21 条 · 可选决策程序](条文补录3101.lean#L642) · [第 22 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [24](内蒙古自治区旗县级人民代表大会常务委员会议事规则.lean#L42) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L538) · [第 26 条 · 经指定机关办理的程序前提](条文补录29201.lean#L80) · [第 27 条 · 明示记载内容核对](条文补录3001.lean#L129) · [第 28 条 · 分句条件义务](条文补录601.lean#L1184) · [第 29 条 · 条件与行为同案核对](条文补录8201.lean#L101) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 32 条 · 过半数](条文补录101.lean#L1507) · [第 33 条 · 可选行为及其限定核对](条文补录7601.lean#L1068) · [第 34 条 · 代表发言表决范围](条文补录18601.lean#L147) · [第 35 条 · 办理管理主体](条文补录2201.lean#L779) · [第 36 条 · 何时开始施行](条文补录14201.lean#L1182) |
| [内蒙古自治区旗县级人民代表大会议事规则](原文/内蒙古自治区旗县级人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 数量下限](条文补录101.lean#L1521) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 4 条 · 机构身份与应办事项记录](条文补录13401.lean#L82) · [第 5 条 · 按项核对列明工作](条文补录9301.lean#L165) · [第 6 条 · 及时办理](条文补录1201.lean#L1183) · [第 7 条 · 条件许可行为](条文补录901.lean#L1195) · [第 8 条 · 提请决定与决定记录](条文补录11601.lean#L132) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 10 条 · 按项核对审议与决定事项](条文补录9301.lean#L182) · [第 11 条 · 比例下限](条文补录101.lean#L1535) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L656) · [第 13 条 · 过半数](条文补录101.lean#L1549) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L670) · [第 15 条 · 决定审批主体](条文补录2201.lean#L792) · [第 16 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [第 19 条 · 办理程度核对](条文补录2501.lean#L741) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 22 条 · 过半数](条文补录101.lean#L1563) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L84) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L110) · [第 25 条 · 交付表决与表决记录](条文补录11601.lean#L149) · [第 26 条 · 议程及表决前阶段核对](条文补录5101.lean#L124) · [第 27 条 · 数量上限](条文补录101.lean#L1578) · [第 28 条 · 决定审批主体](条文补录2201.lean#L805) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 30 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 31 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 32 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 33 条 · 前一环节结束后的事项时序](条文补录11201.lean#L102) · [34](内蒙古自治区旗县级人民代表大会议事规则.lean#L11) · [第 35 条 · 数量下限](条文补录101.lean#L1589) · [36](内蒙古自治区旗县级人民代表大会议事规则.lean#L48) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 38 条 · 两条可选路径核对](条文补录5301.lean#L137) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L162) · [第 40 条 · 明示记载内容核对](条文补录3001.lean#L142) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 42 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 43 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 45 条 · 可选申请及提议](条文补录3101.lean#L684) · [第 46 条 · 条件许可行为](条文补录901.lean#L1208) · [第 47 条 · 撤回后终止审议或质询](条文补录18601.lean#L164) · [第 48 条 · 主体许可行为](条文补录901.lean#L1221) · [第 49 条 · 条件义务](条文补录402.lean#L67) · [第 50 条 · 义务](行为规范002.lean#L101) · [第 51 条 · 分句条件义务](条文补录601.lean#L1197) · [第 52 条 · 过半数](条文补录101.lean#L1601) · [第 53 条 · 代表发言表决范围](条文补录18601.lean#L182) · [第 54 条 · 办理管理主体](条文补录2201.lean#L818) · [第 55 条 · 何时开始施行](条文补录14201.lean#L1199) |
| [内蒙古自治区无线电管理条例](原文/内蒙古自治区无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L772) · [第 4 条 · 义务](行为规范006.lean#L543) · [第 5 条 · 直接负责事项](条文补录801.lean#L1196) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 8 条 · 分句条件义务](条文补录601.lean#L1210) · [第 9 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 10 条 · 全部条件](条文补录002.lean#L935) · [第 11 条 · 报告报送要求](条文补录2401.lean#L271) · [第 12 条 · 分句条件义务](条文补录601.lean#L1223) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L199) · [15](内蒙古自治区无线电管理条例.lean#L11) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L385) · [第 17 条 · 条件义务](条文补录402.lean#L80) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 20 条 · 周期办理](条文补录1201.lean#L1196) · [第 21 条 · 规定要求核对](条文补录1401.lean#L689) · [第 22 条 · 阶段义务](条文补录501.lean#L626) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 24 条 · 周期办理](条文补录1201.lean#L1209) · [第 25 条 · 明示途径核对](条文补录2701.lean#L506) · [第 26 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L126) · [第 27 条 · 两项禁止](条文补录601.lean#L1236) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L311) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L639) · [第 30 条 · 两项禁止](条文补录601.lean#L1249) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 32 条 · 清单许可适用](条文补录2001.lean#L307) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L400) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 35 条 · 罚款区间](数值规则.lean#L847) · [第 36 条 · 罚款区间](条文补录002.lean#L955) · [第 37 条 · 罚款区间](条文补录002.lean#L970) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 39 条 · 何时开始施行](条文补录14201.lean#L1216) |
| [内蒙古自治区无障碍环境建设条例](原文/内蒙古自治区无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 条件许可行为](条文补录901.lean#L1234) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 4 条 · 结合关系核对](条文补录2701.lean#L519) · [第 5 条 · 适应关系核对](条文补录2701.lean#L532) · [第 6 条 · 义务](行为规范006.lean#L550) · [第 7 条 · 义务](行为规范006.lean#L554) · [第 8 条 · 推动职责核对](条文补录2801.lean#L754) · [第 9 条 · 标准规范核对](条文补录1401.lean#L702) · [第 10 条 · 鼓励事项](条文补录1501.lean#L964) · [第 11 条 · 义务](行为规范006.lean#L558) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 13 条 · 义务](行为规范006.lean#L562) · [第 14 条 · 义务](行为规范006.lean#L566) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L987) · [第 17 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 19 条 · 鼓励事项](条文补录1501.lean#L978) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L754) · [第 21 条 · 分句条件义务](条文补录601.lean#L1275) · [第 22 条 · 条件义务](条文补录402.lean#L93) · [第 23 条 · 义务](行为规范006.lean#L570) · [第 24 条 · 义务](行为规范006.lean#L574) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 26 条 · 办理程度核对](条文补录2501.lean#L767) · [第 27 条 · 鼓励事项](条文补录1501.lean#L992) · [第 28 条 · 义务](行为规范006.lean#L578) · [第 29 条 · 义务](行为规范006.lean#L582) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 31 条 · 义务](行为规范006.lean#L586) · [第 32 条 · 规定要求核对](条文补录1401.lean#L715) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L698) · [第 37 条 · 条件义务](条文补录402.lean#L106) · [38](内蒙古自治区无障碍环境建设条例.lean#L11) · [第 39 条 · 条件义务](条文补录402.lean#L119) · [40](内蒙古自治区无障碍环境建设条例.lean#L35) · [第 41 条 · 及时办理](条文补录1201.lean#L1222) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L734) · [第 43 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L227) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 45 条 · 何时开始施行](条文补录002.lean#L983) |
| [内蒙古自治区未成年人保护条例](原文/内蒙古自治区未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L353) · [第 2 条 · 未满周岁](条文补录101.lean#L1614) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L791) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L780) · [第 5 条 · 义务](行为规范006.lean#L593) · [第 6 条 · 义务](行为规范006.lean#L597) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 8 条 · 义务](行为规范006.lean#L601) · [第 9 条 · 许可条件与方式](条文补录2101.lean#L623) · [第 10 条 · 普遍禁止](条文补录701.lean#L703) · [第 11 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 12 条 · 并列行动分别核对](条文补录6001.lean#L415) · [第 13 条 · 及时办理](条文补录1201.lean#L1235) · [第 14 条 · 分句条件义务](条文补录601.lean#L1288) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 16 条 · 未满周岁](条文补录101.lean#L1626) · [第 17 条 · 义务](行为规范006.lean#L605) · [第 18 条 · 及时办理](条文补录1201.lean#L1248) · [第 19 条 · 周期办理](条文补录1201.lean#L1261) · [第 20 条 · 办理程度核对](条文补录2501.lean#L793) · [第 21 条 · 条件义务](条文补录402.lean#L132) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L589) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L1274) · [第 27 条 · 义务](行为规范006.lean#L609) · [第 28 条 · 义务](行为规范006.lean#L613) · [第 29 条 · 义务](行为规范006.lean#L617) · [第 30 条 · 立即办理](条文补录1201.lean#L1287) · [第 31 条 · 义务限定核对·依据或标准](条文补录14206.lean#L12) · [第 32 条 · 同一义务下的连续要求记录](条文补录13301.lean#L113) · [第 33 条 · 分句条件义务](条文补录601.lean#L1301) · [第 34 条 · 两项措施逐项核对](条文补录10401.lean#L1323) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 37 条 · 未满周岁](条文补录101.lean#L1638) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 43 条 · 义务](行为规范006.lean#L621) · [第 44 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L1020) · [第 46 条 · 未满周岁](条文补录101.lean#L1650) · [第 47 条 · 两项禁止](条文补录601.lean#L1314) · [第 48 条 · 义务](行为规范006.lean#L625) · [第 49 条 · 义务](行为规范006.lean#L629) · [第 50 条 · 义务](行为规范006.lean#L633) · [第 51 条 · 义务](行为规范006.lean#L637) · [52](内蒙古自治区未成年人保护条例.lean#L11) · [第 53 条 · 义务](行为规范006.lean#L641) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 55 条 · 义务](行为规范006.lean#L645) · [56](内蒙古自治区未成年人保护条例.lean#L27) · [第 57 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 58 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L156) · [第 59 条 · 条件义务](条文补录402.lean#L145) · [第 60 条 · 及时办理](条文补录1201.lean#L1300) · [第 61 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 62 条 · 适用语境与履行义务](条文补录13801.lean#L606) · [第 63 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 64 条 · 分句前提与独立义务核查](条文补录19701.lean#L147) · [第 65 条 · 义务](行为规范006.lean#L649) · [第 66 条 · 义务](行为规范006.lean#L653) · [第 67 条 · 义务](行为规范006.lean#L657) · [第 68 条 · 义务](行为规范006.lean#L661) · [第 69 条 · 义务](行为规范006.lean#L665) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L1342) · [第 71 条 · 分句条件义务](条文补录601.lean#L1340) · [第 72 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 73 条 · 处分对象与直接责任核对](条文补录8701.lean#L107) · [第 74 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 76 条 · 何时开始施行](条文补录002.lean#L996) |
| [内蒙古自治区机关运行保障条例](原文/内蒙古自治区机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 4 条 · 直接负责事项](条文补录801.lean#L1211) · [第 5 条 · 义务](行为规范006.lean#L672) · [第 6 条 · 义务](行为规范006.lean#L676) · [第 7 条 · 义务](行为规范006.lean#L680) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L780) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L912) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L927) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L942) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 15 条 · 义务](行为规范006.lean#L684) · [第 16 条 · 义务](行为规范006.lean#L688) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 18 条 · 制定文件](条文补录1601.lean#L740) · [第 19 条 · 义务](行为规范006.lean#L692) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L571) · [第 21 条 · 义务](行为规范006.lean#L696) · [第 22 条 · 义务](行为规范006.lean#L700) · [第 23 条 · 义务](行为规范006.lean#L704) · [24](内蒙古自治区机关运行保障条例.lean#L11) · [第 25 条 · 加强工作](条文补录1701.lean#L363) · [第 26 条 · 义务](行为规范006.lean#L708) · [第 27 条 · 义务](行为规范006.lean#L712) · [第 28 条 · 义务](行为规范006.lean#L716) · [第 29 条 · 义务](行为规范006.lean#L720) · [第 30 条 · 义务](行为规范006.lean#L724) · [第 31 条 · 义务](行为规范006.lean#L728) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 33 条 · 义务](行为规范006.lean#L732) · [第 34 条 · 义务](行为规范006.lean#L736) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 36 条 · 义务](行为规范006.lean#L740) · [第 37 条 · 义务](行为规范006.lean#L744) · [第 38 条 · 义务](行为规范006.lean#L748) · [第 39 条 · 义务](行为规范006.lean#L752) · [40](内蒙古自治区机关运行保障条例.lean#L31) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L461) · [第 42 条 · 任一情形](条文补录002.lean#L1009) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L333) · [第 45 条 · 何时开始施行](条文补录002.lean#L1026) |
| [内蒙古自治区林木种子条例](原文/内蒙古自治区林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L371) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 办理管理主体](条文补录2201.lean#L831) · [第 4 条 · 义务](行为规范006.lean#L759) · [5](内蒙古自治区林木种子条例.lean#L11) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L536) · [第 7 条 · 条件义务](条文补录402.lean#L158) · [第 8 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 9 条 · 义务](行为规范006.lean#L763) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L988) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L551) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L623) · [第 13 条 · 条件下的两项禁止](条文补录601.lean#L1353) · [第 14 条 · 登记备案要求](条文补录2401.lean#L284) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 16 条 · 义务](行为规范006.lean#L767) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L443) · [第 18 条 · 直接负责事项](条文补录801.lean#L1226) · [第 19 条 · 主体许可行为](条文补录901.lean#L1247) · [第 20 条 · 制定编制主体](条文补录2201.lean#L844) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 22 条 · 阶段义务](条文补录501.lean#L652) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 24 条 · 罚款区间](条文补录002.lean#L1039) · [第 25 条 · 罚款区间](数值规则.lean#L860) · [第 26 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L245) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L170) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 32 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L347) · [第 34 条 · 何时开始施行](条文补录14201.lean#L1230) |
| [内蒙古自治区查处生产和销售假冒伪劣商品行为的规定](原文/内蒙古自治区查处生产和销售假冒伪劣商品行为的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 4 条 · 义务](行为规范006.lean#L774) · [第 5 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 6 条 · 列举情形择一核对](条文补录4201.lean#L291) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 8 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L1366) · [第 11 条 · 期限余量](数值规则.lean#L873) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [13](内蒙古自治区查处生产和销售假冒伪劣商品行为的规定.lean#L11) · [14](内蒙古自治区查处生产和销售假冒伪劣商品行为的规定.lean#L32) · [第 15 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 16 条 · 责令事项核对](条文补录2601.lean#L180) · [第 17 条 · 罚款区间](条文补录002.lean#L1052) · [第 18 条 · 罚款区间](条文补录002.lean#L1065) · [第 19 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 20 条 · 日数余量](条文补录002.lean#L1078) · [第 21 条 · 条件义务](条文补录402.lean#L171) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 23 条 · 何时开始施行](条文补录14201.lean#L1244) |
| [内蒙古自治区标准化条例](原文/内蒙古自治区标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L777) · [第 3 条 · 义务](行为规范006.lean#L781) · [第 4 条 · 义务](行为规范006.lean#L785) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L636) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1066) · [第 7 条 · 义务](行为规范006.lean#L789) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 10 条 · 并列义务](条文补录402.lean#L184) · [11](内蒙古自治区标准化条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 13 条 · 分句条件义务](条文补录601.lean#L1379) · [第 14 条 · 并列公开核对](条文补录2301.lean#L586) · [第 15 条 · 分句条件义务](条文补录601.lean#L1392) · [第 16 条 · 义务](行为规范006.lean#L793) · [第 17 条 · 日数余量](条文补录002.lean#L1092) · [第 18 条 · 期限余量](数值规则.lean#L886) · [第 19 条 · 免费办理](条文补录1201.lean#L1313) · [第 20 条 · 主体许可行为](条文补录901.lean#L1260) · [第 21 条 · 条件许可行为](条文补录901.lean#L1273) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1285) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 25 条 · 义务](行为规范006.lean#L797) · [第 26 条 · 及时办理](条文补录1201.lean#L1326) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 28 条 · 分句条件义务](条文补录601.lean#L1405) · [第 29 条 · 义务](行为规范006.lean#L801) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L642) · [第 31 条 · 机构身份与职责记录](条文补录13401.lean#L100) · [第 32 条 · 并列时效核对](条文补录2301.lean#L600) · [第 33 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [34](内蒙古自治区标准化条例.lean#L42) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L753) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 37 条 · 何时开始施行](条文补录14201.lean#L1261) |
| [内蒙古自治区档案条例](原文/内蒙古自治区档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 3 条 · 各级职责](条文补录701.lean#L716) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L446) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L235) · [第 6 条 · 加强工作](条文补录1701.lean#L376) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L957) · [第 8 条 · 逐项分工核对](条文补录4301.lean#L204) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L972) · [第 10 条 · 义务](行为规范006.lean#L808) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L987) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L445) · [第 14 条 · 明列依据与可选行为核对](条文补录7401.lean#L251) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L1002) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L810) · [第 17 条 · 条件义务](条文补录402.lean#L197) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1339) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 21 条 · 日数余量](条文补录002.lean#L1107) · [第 22 条 · 义务](行为规范006.lean#L812) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L656) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L1017) · [25](内蒙古自治区档案条例.lean#L11) · [第 26 条 · 两项禁止](条文补录601.lean#L1418) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 29 条 · 分项义务](条文补录301.lean#L1821) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 31 条 · 义务](行为规范006.lean#L816) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L1352) · [第 33 条 · 义务](行为规范006.lean#L820) · [第 34 条 · 期限余量](数值规则.lean#L900) · [35](内蒙古自治区档案条例.lean#L26) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 37 条 · 办理程度核对](条文补录2501.lean#L806) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L350) · [第 39 条 · 可选办理方式](条文补录3101.lean#L712) · [第 40 条 · 义务](行为规范006.lean#L824) · [第 41 条 · 义务](行为规范006.lean#L828) · [第 42 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 43 条 · 并列行为核对](条文补录2301.lean#L614) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L1365) · [第 45 条 · 阶段义务](条文补录501.lean#L665) · [第 46 条 · 适用语境与选择办理](条文补录13801.lean#L640) · [第 47 条 · 鼓励与支持事项](条文补录1501.lean#L1062) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L1378) · [第 50 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 52 条 · 并列行为核对](条文补录2301.lean#L628) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 54 条 · 及时办理](条文补录1201.lean#L1391) · [第 55 条 · 有外部责任规定时转引](条文补录10501.lean#L772) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 58 条 · 何时开始施行](条文补录14201.lean#L1275) |
| [内蒙古自治区森林草原防火条例](原文/内蒙古自治区森林草原防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L98) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34501.lean#L43) · [第 4 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L330) · [第 5 条 · 义务](行为规范006.lean#L835) · [第 6 条 · 义务](行为规范006.lean#L839) · [第 7 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 9 条 · 义务](行为规范006.lean#L843) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1217) · [11](内蒙古自治区森林草原防火条例.lean#L11) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L1415) · [第 13 条 · 义务](行为规范006.lean#L847) · [第 14 条 · 分项义务](条文补录301.lean#L1841) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 16 条 · 义务](行为规范006.lean#L851) · [第 17 条 · 并列时效核对](条文补录2301.lean#L642) · [第 18 条 · 义务](行为规范006.lean#L855) · [第 19 条 · 义务](行为规范006.lean#L859) · [第 20 条 · 义务](行为规范006.lean#L863) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 22 条 · 义务](行为规范006.lean#L867) · [第 23 条 · 义务](行为规范006.lean#L871) · [第 24 条 · 按引导语核对前两项义务](条文补录16301.lean#L538) · [第 25 条 · 义务](行为规范006.lean#L875) · [第 26 条 · 分句条件义务](条文补录601.lean#L1431) · [第 27 条 · 地方行政责任与适用对象的列举](条文补录44101.lean#L7) · [第 28 条 · 义务与禁止](条文补录601.lean#L1444) · [第 29 条 · 可选行为逐份记录核对](条文补录9101.lean#L372) · [30](内蒙古自治区森林草原防火条例.lean#L30) · [第 31 条 · 可选办理方式](条文补录3101.lean#L726) · [第 32 条 · 条件义务](条文补录402.lean#L210) · [第 33 条 · 同一记录可选事项核对](条文补录14801.lean#L11) · [第 34 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L347) · [第 35 条 · 经指定机关办理的程序前提](条文补录29201.lean#L98) · [第 36 条 · 义务](行为规范006.lean#L879) · [第 37 条 · 禁止](行为规范006.lean#L883) · [第 38 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 39 条 · 立即办理](条文补录1201.lean#L1404) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 41 条 · 办理程度核对](条文补录2501.lean#L819) · [第 42 条 · 义务与禁止](条文补录601.lean#L1457) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 44 条 · 条件义务](条文补录402.lean#L223) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 46 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L105) · [第 47 条 · 并列义务](条文补录402.lean#L236) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 49 条 · 及时办理](条文补录1201.lean#L1417) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L1430) · [第 52 条 · 办理管理主体](条文补录2201.lean#L857) · [第 53 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 54 条 · 阶段义务](条文补录501.lean#L678) · [第 55 条 · 阶段义务](条文补录501.lean#L691) · [第 56 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 57 条 · 罚款区间](数值规则.lean#L915) · [第 58 条 · 罚款区间](条文补录002.lean#L1122) · [第 59 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 60 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L364) · [第 61 条 · 何时开始施行](条文补录14201.lean#L1289) |
| [内蒙古自治区民用建筑节能和绿色建筑发展条例](原文/内蒙古自治区民用建筑节能和绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L792) · [第 3 条 · 并列原则核对](条文补录1401.lean#L728) · [第 4 条 · 义务](行为规范006.lean#L890) · [第 5 条 · 并列五项任务](条文补录1101.lean#L1105) · [第 6 条 · 直接负责事项](条文补录801.lean#L1241) · [第 7 条 · 编制文件](条文补录1601.lean#L779) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L1032) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 15 条 · 义务](行为规范006.lean#L894) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 17 条 · 期限余量](数值规则.lean#L928) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1118) · [19](内蒙古自治区民用建筑节能和绿色建筑发展条例.lean#L11) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L657) · [第 21 条 · 阶段义务](条文补录501.lean#L704) · [第 22 条 · 并列行为核对](条文补录2301.lean#L656) · [第 23 条 · 义务](行为规范006.lean#L898) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 27 条 · 两项禁止](条文补录601.lean#L1483) · [第 28 条 · 阶段义务](条文补录501.lean#L717) · [第 29 条 · 并列行为核对](条文补录2301.lean#L670) · [第 30 条 · 阶段义务](条文补录501.lean#L730) · [第 31 条 · 义务](行为规范006.lean#L902) · [第 32 条 · 义务](行为规范006.lean#L906) · [第 33 条 · 义务](行为规范006.lean#L910) · [第 34 条 · 并列行为核对](条文补录2301.lean#L684) · [第 35 条 · 义务](行为规范006.lean#L914) · [第 36 条 · 制度运行与推行核对](条文补录7201.lean#L566) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L1361) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 40 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L1005) · [第 42 条 · 义务](行为规范006.lean#L918) · [第 43 条 · 阶段义务](条文补录501.lean#L743) · [第 44 条 · 义务](行为规范006.lean#L922) · [第 45 条 · 义务](行为规范006.lean#L926) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L1496) · [47](内蒙古自治区民用建筑节能和绿色建筑发展条例.lean#L38) · [第 48 条 · 明确事项核对](条文补录3001.lean#L155) · [第 49 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 50 条 · 两类引用要求核对](条文补录5201.lean#L1047) · [第 51 条 · 条件禁止](条文补录402.lean#L249) · [第 52 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 53 条 · 责令事项核对](条文补录2601.lean#L194) · [第 54 条 · 罚款区间](条文补录002.lean#L1135) · [第 55 条 · 罚款区间](条文补录002.lean#L1152) · [第 56 条 · 罚款区间](条文补录002.lean#L1165) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 58 条 · 罚款区间](条文补录002.lean#L1178) · [第 59 条 · 罚款区间](条文补录002.lean#L1191) · [第 60 条 · 罚款区间](条文补录002.lean#L1204) · [第 61 条 · 列举行为处分核对](条文补录3401.lean#L180) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 63 条 · 何时开始施行](条文补录14201.lean#L1303) |
| [内蒙古自治区民营经济发展促进条例](原文/内蒙古自治区民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L807) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 义务](行为规范006.lean#L933) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 7 条 · 义务](行为规范006.lean#L937) · [第 8 条 · 义务](行为规范006.lean#L941) · [第 9 条 · 办理程度核对](条文补录2501.lean#L832) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 11 条 · 分句条件义务](条文补录601.lean#L1509) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L581) · [第 13 条 · 义务](行为规范006.lean#L945) · [第 14 条 · 义务](行为规范006.lean#L949) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [17](内蒙古自治区民营经济发展促进条例.lean#L11) · [第 18 条 · 条件义务](条文补录402.lean#L262) · [第 19 条 · 主体许可行为](条文补录901.lean#L1286) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 21 条 · 义务](行为规范006.lean#L953) · [第 22 条 · 义务](行为规范006.lean#L957) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L1023) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 25 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 27 条 · 义务](行为规范006.lean#L961) · [第 28 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L1118) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 31 条 · 义务](行为规范006.lean#L965) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L1380) · [第 33 条 · 义务](行为规范006.lean#L969) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 36 条 · 义务](行为规范006.lean#L973) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1304) · [第 39 条 · 义务](行为规范006.lean#L977) · [第 40 条 · 适用语境与禁止行为](条文补录13801.lean#L691) · [第 41 条 · 普遍禁止](条文补录701.lean#L729) · [第 42 条 · 义务与禁止](条文补录601.lean#L1522) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L476) · [第 45 条 · 另有规定例外核对](条文补录8001.lean#L491) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 47 条 · 条件义务](条文补录402.lean#L275) · [第 48 条 · 义务](行为规范006.lean#L981) · [第 49 条 · 义务](行为规范006.lean#L985) · [50](内蒙古自治区民营经济发展促进条例.lean#L27) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 52 条 · 条件义务](条文补录402.lean#L288) · [第 53 条 · 办理程度核对](条文补录2501.lean#L845) · [第 54 条 · 条件许可行为](条文补录901.lean#L1299) · [第 55 条 · 有外部责任规定时转引](条文补录10501.lean#L791) · [第 56 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L64) · [第 57 条 · 损害赔偿的分支记录](条文补录19101.lean#L64) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 59 条 · 何时开始施行](条文补录002.lean#L1217) |
| [内蒙古自治区气象条例](原文/内蒙古自治区气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7) | 34 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 5 条 · 义务](行为规范006.lean#L992) · [第 6 条 · 义务](行为规范006.lean#L996) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 9 条 · 明示途径核对](条文补录2701.lean#L597) · [第 10 条 · 义务](行为规范006.lean#L1000) · [第 11 条 · 分句条件义务](条文补录601.lean#L1535) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L192) · [第 13 条 · 及时办理](条文补录1201.lean#L1443) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L829) · [第 16 条 · 及时办理](条文补录1201.lean#L1456) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 18 条 · 职责主体与前置条件](条文补录19601.lean#L51) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L180) · [第 20 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L250) · [第 22 条 · 义务](行为规范006.lean#L1004) · [第 23 条 · 义务](行为规范006.lean#L1008) · [第 24 条 · 会同办理](条文补录1201.lean#L1469) · [第 25 条 · 义务](行为规范006.lean#L1012) · [26](内蒙古自治区气象条例.lean#L11) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L1041) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 29 条 · 规划方案核对](条文补录1401.lean#L741) · [30](内蒙古自治区气象条例.lean#L26) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L810) · [第 32 条 · 罚款区间](数值规则.lean#L942) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 34 条 · 何时开始施行](条文补录14201.lean#L1317) |
| [内蒙古自治区气象灾害防御条例](原文/内蒙古自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L334) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 5 条 · 义务](行为规范002.lean#L108) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L708) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 8 条 · 义务](行为规范002.lean#L112) · [第 9 条 · 义务](行为规范002.lean#L116) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L725) · [第 11 条 · 义务](行为规范002.lean#L120) · [第 12 条 · 义务](行为规范002.lean#L124) · [第 13 条 · 义务](行为规范002.lean#L128) · [第 14 条 · 及时办理](条文补录1201.lean#L1482) · [第 15 条 · 义务](行为规范002.lean#L132) · [第 16 条 · 义务](行为规范002.lean#L136) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L506) · [18](内蒙古自治区气象灾害防御条例.lean#L11) · [19](内蒙古自治区气象灾害防御条例.lean#L29) · [第 20 条 · 阶段义务](条文补录501.lean#L756) · [第 21 条 · 义务](行为规范002.lean#L140) · [第 22 条 · 义务](行为规范002.lean#L144) · [第 23 条 · 阶段义务](条文补录501.lean#L769) · [第 24 条 · 阶段义务](条文补录501.lean#L782) · [第 25 条 · 义务](行为规范002.lean#L148) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 27 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 29 条 · 阶段义务](条文补录501.lean#L795) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L742) · [第 31 条 · 义务](行为规范002.lean#L152) · [第 32 条 · 事项发生阶段核对](条文补录7001.lean#L206) · [第 33 条 · 义务](行为规范002.lean#L156) · [第 34 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 35 条 · 并列行为核对](条文补录2301.lean#L698) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 37 条 · 条件义务](条文补录402.lean#L301) · [第 38 条 · 义务](行为规范002.lean#L160) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L829) · [第 40 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 41 条 · 何时开始施行](条文补录14201.lean#L1334) |
| [内蒙古自治区水土保持条例](原文/内蒙古自治区水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L822) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 4 条 · 义务](行为规范006.lean#L1019) · [第 5 条 · 直接负责事项](条文补录801.lean#L1256) · [第 6 条 · 义务](行为规范006.lean#L1023) · [第 7 条 · 义务](行为规范006.lean#L1027) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 9 条 · 义务](行为规范006.lean#L1031) · [第 10 条 · 义务](行为规范006.lean#L1035) · [第 11 条 · 义务](行为规范006.lean#L1039) · [第 12 条 · 数量下限](条文补录101.lean#L1670) · [第 13 条 · 并列行为核对](条文补录2301.lean#L712) · [第 14 条 · 义务](行为规范006.lean#L1043) · [第 15 条 · 及时办理](条文补录1201.lean#L1495) · [第 16 条 · 分句条件义务](条文补录601.lean#L1548) · [第 17 条 · 条件义务](条文补录402.lean#L314) · [第 18 条 · 条件义务](条文补录402.lean#L327) · [第 19 条 · 义务](行为规范006.lean#L1047) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L199) · [21](内蒙古自治区水土保持条例.lean#L11) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 25 条 · 义务](行为规范006.lean#L1051) · [第 26 条 · 义务](行为规范006.lean#L1055) · [第 27 条 · 条件义务](条文补录402.lean#L340) · [第 28 条 · 义务](行为规范006.lean#L1059) · [第 29 条 · 义务](行为规范006.lean#L1063) · [第 30 条 · 及时办理](条文补录1201.lean#L1508) · [第 31 条 · 阶段义务](条文补录501.lean#L808) · [第 32 条 · 并列行为核对](条文补录2301.lean#L726) · [第 33 条 · 义务](行为规范006.lean#L1067) · [第 34 条 · 限定方式与履行义务](条文补录13801.lean#L759) · [35](内蒙古自治区水土保持条例.lean#L38) · [第 36 条 · 普遍禁止](条文补录701.lean#L742) · [第 37 条 · 义务](行为规范006.lean#L1071) · [第 38 条 · 直接负责事项](条文补录801.lean#L1271) · [第 39 条 · 义务](行为规范006.lean#L1075) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L848) · [第 41 条 · 倍数罚款](条文补录101.lean#L1681) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 43 条 · 何时开始施行](条文补录002.lean#L1230) |
| [内蒙古自治区水工程管理保护办法](原文/内蒙古自治区水工程管理保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L837) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 义务](行为规范006.lean#L1082) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [9](内蒙古自治区水工程管理保护办法.lean#L11) · [第 10 条 · 义务](行为规范006.lean#L1086) · [第 11 条 · 禁止行为](条文补录002.lean#L1243) · [第 12 条 · 禁止行为](条文补录002.lean#L1262) · [13](内蒙古自治区水工程管理保护办法.lean#L30) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L221) · [第 15 条 · 司法机关追究分支](条文补录1001.lean#L1209) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 17 条 · 司法机关追究分支](条文补录1001.lean#L1222) · [第 18 条 · 参照执行与事项核对](条文补录8501.lean#L375) · [第 19 条 · 办理管理主体](条文补录2201.lean#L870) · [第 20 条 · 何时开始施行](条文补录14201.lean#L1348) |
| [内蒙古自治区水污染防治条例](原文/内蒙古自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L852) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 4 条 · 义务](行为规范007.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L793) · [第 7 条 · 义务](行为规范007.lean#L16) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L1399) · [第 9 条 · 义务](行为规范007.lean#L20) · [第 10 条 · 职责分工事项](条文补录801.lean#L1286) · [第 11 条 · 义务](行为规范007.lean#L24) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L701) · [第 13 条 · 并列行为核对](条文补录2301.lean#L740) · [第 14 条 · 并列义务](条文补录402.lean#L353) · [第 15 条 · 义务](行为规范007.lean#L28) · [第 16 条 · 义务](行为规范007.lean#L32) · [第 17 条 · 义务](行为规范007.lean#L36) · [第 18 条 · 义务](行为规范007.lean#L40) · [第 19 条 · 义务](行为规范007.lean#L44) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1521) · [第 21 条 · 分句条件义务](条文补录601.lean#L1561) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L326) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [25](内蒙古自治区水污染防治条例.lean#L11) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L265) · [第 27 条 · 条件义务](条文补录402.lean#L366) · [第 28 条 · 分项义务](条文补录301.lean#L1865) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L1418) · [第 30 条 · 义务](行为规范007.lean#L48) · [第 31 条 · 义务](行为规范007.lean#L52) · [第 32 条 · 普遍禁止](条文补录701.lean#L755) · [第 33 条 · 任一情形](条文补录002.lean#L1279) · [第 34 条 · 义务](行为规范007.lean#L56) · [第 35 条 · 义务](行为规范007.lean#L60) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 37 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1323) · [第 38 条 · 义务](行为规范007.lean#L64) · [第 39 条 · 义务](行为规范007.lean#L68) · [第 40 条 · 推动职责核对](条文补录2801.lean#L806) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 42 条 · 义务](行为规范007.lean#L72) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 44 条 · 义务](行为规范007.lean#L76) · [第 45 条 · 义务](行为规范007.lean#L80) · [第 46 条 · 义务](行为规范007.lean#L84) · [第 47 条 · 制定编制主体](条文补录2201.lean#L883) · [第 48 条 · 义务](行为规范007.lean#L88) · [第 49 条 · 义务](行为规范007.lean#L92) · [第 50 条 · 义务](行为规范007.lean#L96) · [51](内蒙古自治区水污染防治条例.lean#L30) · [第 52 条 · 义务](行为规范007.lean#L100) · [第 53 条 · 立即办理](条文补录1201.lean#L1534) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L867) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 56 条 · 何时开始施行](条文补录14201.lean#L1362) |
| [内蒙古自治区河湖保护和管理条例](原文/内蒙古自治区河湖保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L867) · [第 3 条 · 并列原则核对](条文补录1401.lean#L754) · [第 4 条 · 义务](行为规范007.lean#L107) · [第 5 条 · 条件义务](条文补录402.lean#L379) · [第 6 条 · 义务](行为规范007.lean#L111) · [第 7 条 · 并列义务](条文补录402.lean#L392) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1160) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 10 条 · 义务](行为规范007.lean#L115) · [第 11 条 · 禁止行为](条文补录002.lean#L1297) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 13 条 · 分句条件义务](条文补录601.lean#L1574) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 15 条 · 规定要求核对](条文补录1401.lean#L767) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L596) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1587) · [第 18 条 · 义务](行为规范007.lean#L119) · [第 19 条 · 义务](行为规范007.lean#L123) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L611) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 22 条 · 义务](行为规范007.lean#L127) · [第 23 条 · 义务](行为规范007.lean#L131) · [第 24 条 · 义务](行为规范007.lean#L135) · [第 25 条 · 条件义务](条文补录402.lean#L405) · [第 26 条 · 所据情况和办理记录](条文补录10901.lean#L403) · [第 27 条 · 义务](行为规范007.lean#L139) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L1059) · [29](内蒙古自治区河湖保护和管理条例.lean#L11) · [30](内蒙古自治区河湖保护和管理条例.lean#L35) · [第 31 条 · 义务](行为规范007.lean#L143) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L886) · [第 33 条 · 罚款区间](数值规则.lean#L955) · [第 34 条 · 罚款区间](条文补录002.lean#L1321) · [第 35 条 · 罚款区间](条文补录002.lean#L1334) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 37 条 · 何时开始施行](条文补录14201.lean#L1376) |
| [内蒙古自治区法治宣传教育条例](原文/内蒙古自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 3 条 · 将字限定与同案行为核对](条文补录8101.lean#L341) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L86) · [5](内蒙古自治区法治宣传教育条例.lean#L11) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 7 条 · 义务](行为规范002.lean#L167) · [第 8 条 · 义务](行为规范002.lean#L171) · [第 9 条 · 分工和明示地域核对](条文补录6801.lean#L280) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L858) · [第 11 条 · 义务](行为规范002.lean#L175) · [第 12 条 · 义务](行为规范002.lean#L179) · [第 13 条 · 义务](行为规范002.lean#L183) · [第 14 条 · 将字限定与同案行为核对](条文补录8101.lean#L356) · [第 15 条 · 义务](行为规范002.lean#L187) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 18 条 · 明示依据与义务适用事项](条文补录25501.lean#L57) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 21 条 · 会同分工核对](条文补录4401.lean#L60) · [第 22 条 · 将字限定与同案行为核对](条文补录8101.lean#L371) · [第 23 条 · 义务](行为规范002.lean#L191) · [第 24 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 25 条 · 义务](行为规范002.lean#L195) · [26](内蒙古自治区法治宣传教育条例.lean#L28) · [第 27 条 · 何时开始施行](条文补录14201.lean#L1390) |
| [内蒙古自治区测绘管理条例](原文/内蒙古自治区测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65) | 52 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 各级职责](条文补录701.lean#L768) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L420) · [第 5 条 · 阶段义务](条文补录501.lean#L821) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1164) · [第 8 条 · 决定审批主体](条文补录2201.lean#L896) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L776) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 11 条 · 数量上限](条文补录101.lean#L1696) · [12](内蒙古自治区测绘管理条例.lean#L11) · [第 13 条 · 义务](行为规范007.lean#L150) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 16 条 · 阶段义务](条文补录501.lean#L834) · [第 17 条 · 阶段义务](条文补录501.lean#L847) · [第 18 条 · 分句条件义务](条文补录601.lean#L1600) · [第 19 条 · 并列行为核对](条文补录2301.lean#L754) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L714) · [第 22 条 · 条件义务](条文补录402.lean#L418) · [第 23 条 · 义务](行为规范007.lean#L154) · [第 24 条 · 登记备案要求](条文补录2401.lean#L297) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1118) · [26](内蒙古自治区测绘管理条例.lean#L26) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L1062) · [第 28 条 · 分句条件义务](条文补录601.lean#L1613) · [第 29 条 · 转引依据与办理记录](条文补录14808.lean#L58) · [第 30 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L106) · [第 31 条 · 分句条件义务](条文补录601.lean#L1626) · [第 32 条 · 征求职责核对](条文补录2801.lean#L819) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 34 条 · 直接负责事项](条文补录801.lean#L1301) · [第 35 条 · 义务](行为规范007.lean#L158) · [第 36 条 · 义务](行为规范007.lean#L162) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 39 条 · 规定要求核对](条文补录1401.lean#L780) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 41 条 · 条件义务](条文补录402.lean#L431) · [第 42 条 · 各级职责](条文补录701.lean#L781) · [第 43 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L210) · [第 44 条 · 义务](行为规范007.lean#L166) · [第 45 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 46 条 · 倍数罚款](条文补录101.lean#L1707) · [第 47 条 · 罚款区间](条文补录002.lean#L1347) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 49 条 · 罚款区间](数值规则.lean#L968) · [第 50 条 · 倍数罚款](条文补录101.lean#L1724) · [第 51 条 · 列举行为行政处分核对](条文补录3401.lean#L208) · [第 52 条 · 何时开始施行](条文补录14201.lean#L1404) |
| [内蒙古自治区消防条例](原文/内蒙古自治区消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L882) · [第 3 条 · 各级职责](条文补录701.lean#L794) · [第 4 条 · 职责分工事项](条文补录801.lean#L1316) · [第 5 条 · 义务](行为规范007.lean#L173) · [6](内蒙古自治区消防条例.lean#L11) · [第 7 条 · 义务](行为规范007.lean#L177) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 9 条 · 地方活动月的月份和历法](条文补录31101.lean#L8) · [第 10 条 · 分项义务](条文补录301.lean#L1883) · [第 11 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 13 条 · 分项义务](条文补录301.lean#L1905) · [第 14 条 · 义务](行为规范007.lean#L181) · [第 15 条 · 标准规范核对](条文补录1401.lean#L793) · [第 16 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 17 条 · 分项义务](条文补录301.lean#L1926) · [18](内蒙古自治区消防条例.lean#L37) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L245) · [第 21 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 22 条 · 清单义务适用](条文补录2001.lean#L321) · [第 23 条 · 阶段义务](条文补录501.lean#L860) · [第 24 条 · 条件义务](条文补录402.lean#L444) · [第 25 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 26 条 · 分句条件义务](条文补录601.lean#L1639) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L1163) · [第 28 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L263) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L228) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L1523) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L246) · [第 32 条 · 制定文件](条文补录1601.lean#L831) · [第 33 条 · 两类标准或规定的适用分支](条文补录31301.lean#L77) · [第 34 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 37 条 · 及时办理](条文补录1201.lean#L1547) · [第 38 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L264) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 43 条 · 规定要求核对](条文补录1401.lean#L806) · [第 44 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 45 条 · 义务](行为规范007.lean#L185) · [第 46 条 · 条件义务](条文补录402.lean#L457) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 48 条 · 义务](行为规范007.lean#L189) · [第 49 条 · 义务](行为规范007.lean#L193) · [第 50 条 · 前件合读与选择办理](条文补录15301.lean#L1559) · [第 51 条 · 义务](行为规范007.lean#L197) · [第 52 条 · 行动与明示依据核对](条文补录2501.lean#L871) · [第 53 条 · 完整引文语境下的履行义务](条文补录17801.lean#L281) · [第 54 条 · 义务](行为规范007.lean#L201) · [第 55 条 · 可选办理方式](条文补录3101.lean#L740) · [第 56 条 · 办理管理主体](条文补录2201.lean#L909) · [第 57 条 · 阶段义务](条文补录501.lean#L873) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 60 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 61 条 · 条件下的两项义务](条文补录601.lean#L1652) · [第 62 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L281) · [第 63 条 · 罚款区间](数值规则.lean#L981) · [第 64 条 · 罚款区间](条文补录002.lean#L1360) · [第 65 条 · 罚款区间](条文补录002.lean#L1378) · [第 66 条 · 罚款区间](条文补录002.lean#L1391) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 69 条 · 何时开始施行](条文补录14401.lean#L84) |
| [内蒙古自治区湿地保护条例](原文/内蒙古自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110) | 49 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [2](内蒙古自治区湿地保护条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 5 条 · 直接负责事项](条文补录801.lean#L1331) · [第 6 条 · 加强工作](条文补录1701.lean#L389) · [第 7 条 · 义务](行为规范007.lean#L208) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 10 条 · 并列依据核对](条文补录2301.lean#L768) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L95) · [第 12 条 · 义务](行为规范007.lean#L212) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L428) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L626) · [第 15 条 · 登记备案要求](条文补录2401.lean#L310) · [第 16 条 · 义务](行为规范007.lean#L216) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L641) · [第 19 条 · 分句条件义务](条文补录601.lean#L1665) · [第 20 条 · 数量上限](条文补录101.lean#L1738) · [第 21 条 · 分句条件义务](条文补录601.lean#L1678) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L55) · [第 23 条 · 义务](行为规范007.lean#L220) · [24](内蒙古自治区湿地保护条例.lean#L34) · [第 25 条 · 各级职责](条文补录701.lean#L807) · [第 26 条 · 并列行为核对](条文补录2301.lean#L782) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L479) · [第 28 条 · 规划方案核对](条文补录1401.lean#L819) · [第 29 条 · 普遍禁止](条文补录701.lean#L820) · [第 30 条 · 义务](行为规范007.lean#L224) · [第 31 条 · 义务](行为规范007.lean#L228) · [第 32 条 · 义务](行为规范007.lean#L232) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L1437) · [第 34 条 · 立即办理](条文补录1201.lean#L1560) · [第 35 条 · 义务](行为规范007.lean#L236) · [第 36 条 · 义务](行为规范007.lean#L240) · [第 37 条 · 办理程度核对](条文补录2501.lean#L884) · [第 38 条 · 主语或事项与履行记录](条文补录15002.lean#L12) · [第 39 条 · 阶段义务](条文补录501.lean#L886) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 41 条 · 义务与禁止](条文补录601.lean#L1691) · [第 42 条 · 义务](行为规范007.lean#L244) · [第 43 条 · 义务](行为规范007.lean#L248) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L1228) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L905) · [第 46 条 · 限期指令核对](条文补录2601.lean#L208) · [第 47 条 · 罚款区间](数值规则.lean#L994) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 49 条 · 何时开始施行](条文补录14201.lean#L1418) |
| [内蒙古自治区煤炭管理条例](原文/内蒙古自治区煤炭管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L897) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L793) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 5 条 · 义务](行为规范007.lean#L255) · [第 6 条 · 直接负责事项](条文补录801.lean#L1346) · [第 7 条 · 直接负责事项](条文补录801.lean#L1361) · [第 8 条 · 周期办理](条文补录1201.lean#L1573) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 10 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L282) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L897) · [14](内蒙古自治区煤炭管理条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 16 条 · 义务](行为规范007.lean#L259) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L1179) · [第 18 条 · 义务](行为规范007.lean#L263) · [第 19 条 · 义务](行为规范007.lean#L267) · [第 20 条 · 义务](行为规范007.lean#L271) · [第 21 条 · 义务](行为规范007.lean#L275) · [第 22 条 · 义务](行为规范007.lean#L279) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1586) · [第 24 条 · 两项禁止](条文补录601.lean#L1704) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L832) · [第 27 条 · 转引依据与办理记录](条文补录15004.lean#L10) · [第 28 条 · 义务](行为规范007.lean#L283) · [29](内蒙古自治区煤炭管理条例.lean#L33) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 31 条 · 义务](行为规范007.lean#L287) · [第 32 条 · 分句条件义务](条文补录601.lean#L1717) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L1077) · [第 35 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L121) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L1730) · [第 37 条 · 义务](行为规范007.lean#L291) · [第 38 条 · 义务](行为规范007.lean#L295) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 41 条 · 可选行为中的两个分支](条文补录11801.lean#L30) · [第 42 条 · 义务](行为规范007.lean#L299) · [第 43 条 · 义务](行为规范007.lean#L303) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L924) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 47 条 · 倍数罚款](条文补录101.lean#L1752) · [第 48 条 · 罚款区间](数值规则.lean#L1007) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 50 条 · 何时开始施行](条文补录14201.lean#L1432) |
| [内蒙古自治区燃气管理条例](原文/内蒙古自治区燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L506) · [第 4 条 · 义务](行为规范007.lean#L310) · [第 5 条 · 直接负责事项](条文补录801.lean#L1376) · [第 6 条 · 义务](行为规范007.lean#L314) · [第 7 条 · 义务](行为规范007.lean#L318) · [第 8 条 · 加强工作](条文补录1701.lean#L402) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 10 条 · 义务](行为规范007.lean#L322) · [第 11 条 · 义务](行为规范007.lean#L326) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 14 条 · 并列行为核对](条文补录2301.lean#L796) · [第 15 条 · 日数余量](条文补录002.lean#L1404) · [第 16 条 · 标准规范核对](条文补录1401.lean#L832) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [第 18 条 · 义务](行为规范007.lean#L330) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 20 条 · 条件义务](条文补录402.lean#L470) · [21](内蒙古自治区燃气管理条例.lean#L11) · [第 22 条 · 义务](行为规范007.lean#L334) · [第 23 条 · 义务](行为规范007.lean#L338) · [第 24 条 · 标准规范核对](条文补录1401.lean#L845) · [第 25 条 · 提前量](条文补录101.lean#L1766) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L1195) · [第 27 条 · 条件义务](条文补录402.lean#L483) · [28](内蒙古自治区燃气管理条例.lean#L35) · [第 29 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L589) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L606) · [第 32 条 · 分句条件义务](条文补录601.lean#L1743) · [第 33 条 · 期限余量](数值规则.lean#L1020) · [第 34 条 · 日数余量](条文补录002.lean#L1418) · [第 35 条 · 标准规范核对](条文补录1401.lean#L858) · [第 36 条 · 义务](行为规范007.lean#L342) · [第 37 条 · 条件下的义务与禁止](条文补录601.lean#L1756) · [第 38 条 · 义务](行为规范007.lean#L346) · [第 39 条 · 义务](行为规范007.lean#L350) · [第 40 条 · 日数余量](条文补录002.lean#L1435) · [第 41 条 · 条件义务](条文补录402.lean#L496) · [第 42 条 · 阶段义务](条文补录501.lean#L899) · [第 43 条 · 条件义务](条文补录402.lean#L509) · [第 44 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 46 条 · 义务与禁止](条文补录601.lean#L1782) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L521) · [第 48 条 · 罚款区间](条文补录002.lean#L1455) · [第 49 条 · 罚款区间](条文补录002.lean#L1474) · [第 50 条 · 罚款上限](条文补录101.lean#L1779) · [第 51 条 · 罚款上限](条文补录101.lean#L1793) · [第 52 条 · 罚款区间](条文补录002.lean#L1493) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L222) · [第 54 条 · 何时开始施行](条文补录14201.lean#L1446) |
| [内蒙古自治区爱国卫生条例](原文/内蒙古自治区爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [3](内蒙古自治区爱国卫生条例.lean#L11) · [第 4 条 · 义务](行为规范007.lean#L357) · [第 5 条 · 委员会的设立记录](条文补录12001.lean#L42) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L1077) · [第 7 条 · 直接负责事项](条文补录801.lean#L1391) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L848) · [第 10 条 · 义务](行为规范007.lean#L361) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L1599) · [第 12 条 · 义务](行为规范007.lean#L365) · [第 13 条 · 义务](行为规范007.lean#L369) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 15 条 · 义务](行为规范007.lean#L373) · [第 16 条 · 各级职责](条文补录701.lean#L833) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 18 条 · 明示依据与义务适用事项](条文补录25501.lean#L73) · [第 19 条 · 义务](行为规范007.lean#L377) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L300) · [第 22 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L72) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1612) · [第 24 条 · 义务](行为规范007.lean#L381) · [第 25 条 · 义务](行为规范007.lean#L385) · [第 26 条 · 义务](行为规范007.lean#L389) · [第 27 条 · 义务](行为规范007.lean#L393) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L910) · [第 29 条 · 义务](行为规范007.lean#L397) · [30](内蒙古自治区爱国卫生条例.lean#L29) · [第 31 条 · 义务](行为规范007.lean#L401) · [第 32 条 · 义务](行为规范007.lean#L405) · [第 33 条 · 义务](行为规范007.lean#L409) · [第 34 条 · 对字限定与同案行为核对](条文补录8101.lean#L386) · [第 35 条 · 组织及个人监督权核对](条文补录4001.lean#L116) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L536) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 38 条 · 何时开始施行](条文补录002.lean#L1506) |
| [内蒙古自治区物业管理条例](原文/内蒙古自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L912) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L521) · [第 4 条 · 义务](行为规范007.lean#L416) · [第 5 条 · 义务](行为规范007.lean#L420) · [第 6 条 · 直接负责事项](条文补录801.lean#L1406) · [第 7 条 · 义务](行为规范007.lean#L424) · [第 8 条 · 办理管理主体](条文补录2201.lean#L922) · [第 9 条 · 义务](行为规范007.lean#L428) · [第 10 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L188) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L252) · [第 12 条 · 清单义务适用](条文补录2001.lean#L335) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 14 条 · 分句条件义务](条文补录601.lean#L1795) · [第 15 条 · 义务](行为规范007.lean#L432) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L296) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L1211) · [第 20 条 · 期限余量](数值规则.lean#L1033) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L727) · [第 22 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 23 条 · 列举情形之一](条文补录301.lean#L1946) · [第 24 条 · 分项义务](条文补录301.lean#L1968) · [第 25 条 · 条件许可行为](条文补录901.lean#L1312) · [第 26 条 · 禁止行为](条文补录002.lean#L1519) · [第 27 条 · 日数余量](条文补录002.lean#L1540) · [第 28 条 · 日数余量](条文补录002.lean#L1554) · [第 29 条 · 条件义务](条文补录402.lean#L522) · [30](内蒙古自治区物业管理条例.lean#L11) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 32 条 · 列举情形之一](条文补录301.lean#L1994) · [第 33 条 · 事前履责分支核对](条文补录3701.lean#L684) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L1095) · [第 35 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L232) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L221) · [第 37 条 · 日数余量](条文补录002.lean#L1568) · [第 38 条 · 日数余量](条文补录002.lean#L1582) · [第 39 条 · 日数余量](条文补录002.lean#L1596) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 41 条 · 并列义务](条文补录402.lean#L535) · [第 42 条 · 明示途径核对](条文补录2701.lean#L623) · [第 43 条 · 条件义务](条文补录402.lean#L548) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 46 条 · 数量上限](条文补录101.lean#L1812) · [第 47 条 · 分句条件义务](条文补录601.lean#L1808) · [第 48 条 · 义务](行为规范007.lean#L436) · [第 49 条 · 义务](行为规范007.lean#L440) · [第 50 条 · 日数余量](条文补录002.lean#L1611) · [第 51 条 · 日数余量](条文补录002.lean#L1625) · [第 52 条 · 逐项权利核对](条文补录4301.lean#L268) · [第 53 条 · 分项义务](条文补录301.lean#L2017) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 55 条 · 条件义务](条文补录402.lean#L561) · [第 56 条 · 提前量](条文补录101.lean#L1823) · [第 57 条 · 条件义务](条文补录402.lean#L574) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L1227) · [第 60 条 · 组织实施主体](条文补录2201.lean#L935) · [61](内蒙古自治区物业管理条例.lean#L31) · [第 62 条 · 及时办理](条文补录1201.lean#L1625) · [第 63 条 · 及时办理](条文补录1201.lean#L1638) · [第 64 条 · 条件义务](条文补录402.lean#L587) · [第 65 条 · 分句条件义务](条文补录601.lean#L1821) · [第 66 条 · 阶段义务](条文补录501.lean#L912) · [第 67 条 · 条件与规范方向核对](条文补录7001.lean#L311) · [第 68 条 · 及时办理](条文补录1201.lean#L1651) · [第 69 条 · 主语或事项与履行记录](条文补录10701.lean#L1113) · [第 70 条 · 可选办理方式](条文补录3101.lean#L754) · [第 71 条 · 两类引用要求核对](条文补录5201.lean#L1092) · [第 72 条 · 阶段义务](条文补录501.lean#L925) · [第 73 条 · 有外部责任规定时转引](条文补录10501.lean#L943) · [第 74 条 · 罚款区间](条文补录002.lean#L1641) · [第 75 条 · 罚款区间](条文补录002.lean#L1656) · [第 76 条 · 罚款区间](条文补录002.lean#L1673) · [第 77 条 · 分句条件义务](条文补录602.lean#L14) · [第 78 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 79 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 80 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 81 条 · 何时开始施行](条文补录14201.lean#L1460) |
| [内蒙古自治区特种设备安全监察条例](原文/内蒙古自治区特种设备安全监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 4 条 · 直接负责事项](条文补录801.lean#L1421) · [第 5 条 · 义务](行为规范007.lean#L447) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 7 条 · 制度实行的事项与前提](条文补录25201.lean#L12) · [第 8 条 · 逐年办理](条文补录1201.lean#L1664) · [第 9 条 · 义务](行为规范007.lean#L451) · [第 10 条 · 立即办理](条文补录1201.lean#L1677) · [第 11 条 · 义务](行为规范007.lean#L455) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 13 条 · 并列义务](条文补录402.lean#L600) · [第 14 条 · 阶段义务](条文补录501.lean#L938) · [第 15 条 · 阶段义务](条文补录501.lean#L951) · [第 16 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L381) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 18 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L674) · [21](内蒙古自治区特种设备安全监察条例.lean#L11) · [第 22 条 · 禁止](行为规范007.lean#L459) · [第 23 条 · 并列行为核对](条文补录2301.lean#L810) · [第 24 条 · 义务](行为规范007.lean#L463) · [第 25 条 · 义务](行为规范007.lean#L467) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 27 条 · 结合特定情况办理](条文补录1801.lean#L441) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L1131) · [30](内蒙古自治区特种设备安全监察条例.lean#L30) · [第 31 条 · 日数余量](条文补录002.lean#L1686) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L1107) · [第 33 条 · 义务](行为规范007.lean#L471) · [第 34 条 · 义务](行为规范007.lean#L475) · [第 35 条 · 同设备同周期重复检验的例外](条文补录38204.lean#L7) · [第 36 条 · 条件义务](条文补录402.lean#L613) · [第 37 条 · 日数余量](条文补录002.lean#L1701) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L27) · [第 39 条 · 期限余量](数值规则.lean#L1047) · [第 40 条 · 并列行为核对](条文补录2301.lean#L824) · [第 41 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L326) · [第 43 条 · 适用语境与禁止行为](条文补录13801.lean#L810) · [第 44 条 · 义务](行为规范007.lean#L479) · [第 45 条 · 立即办理](条文补录1201.lean#L1690) · [第 46 条 · 条件义务](条文补录402.lean#L626) · [第 47 条 · 两类引用要求核对](条文补录5201.lean#L1122) · [第 48 条 · 有外部责任规定时转引](条文补录10501.lean#L962) · [第 49 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 50 条 · 罚款区间](条文补录002.lean#L1715) · [第 51 条 · 何时开始施行](条文补录14202.lean#L14) |
| [内蒙古自治区生态环境保护条例](原文/内蒙古自治区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L389) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L927) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 6 条 · 义务](行为规范002.lean#L202) · [第 7 条 · 义务](行为规范002.lean#L206) · [第 8 条 · 义务](行为规范002.lean#L210) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1703) · [第 10 条 · 条件义务](条文补录402.lean#L639) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L636) · [第 12 条 · 义务](行为规范002.lean#L214) · [第 13 条 · 义务](行为规范002.lean#L218) · [第 14 条 · 义务](行为规范002.lean#L222) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 16 条 · 义务](行为规范002.lean#L226) · [第 17 条 · 义务](行为规范002.lean#L230) · [第 18 条 · 义务](行为规范002.lean#L234) · [第 19 条 · 义务](行为规范002.lean#L238) · [第 20 条 · 义务](行为规范002.lean#L242) · [第 21 条 · 义务](行为规范002.lean#L246) · [第 22 条 · 义务](行为规范002.lean#L250) · [第 23 条 · 义务](行为规范002.lean#L254) · [第 24 条 · 义务](行为规范002.lean#L258) · [第 25 条 · 义务](行为规范002.lean#L262) · [第 26 条 · 义务](行为规范002.lean#L266) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 28 条 · 先义务后禁止分句核对](条文补录4901.lean#L131) · [第 29 条 · 条件禁止](条文补录402.lean#L652) · [第 30 条 · 义务](行为规范002.lean#L270) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 32 条 · 规定要求核对](条文补录1401.lean#L871) · [第 33 条 · 条件义务](条文补录402.lean#L665) · [第 34 条 · 义务](行为规范002.lean#L274) · [第 35 条 · 义务](行为规范002.lean#L278) · [36](内蒙古自治区生态环境保护条例.lean#L11) · [第 37 条 · 条件义务](条文补录402.lean#L678) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L1456) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L1137) · [第 40 条 · 义务](行为规范002.lean#L282) · [第 41 条 · 义务](行为规范002.lean#L286) · [第 42 条 · 及时办理](条文补录1201.lean#L1716) · [第 43 条 · 义务](行为规范002.lean#L290) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [45](内蒙古自治区生态环境保护条例.lean#L32) · [第 46 条 · 义务](行为规范002.lean#L294) · [第 47 条 · 义务](行为规范002.lean#L298) · [第 48 条 · 会同办理](条文补录1201.lean#L1729) · [第 49 条 · 义务](行为规范002.lean#L302) · [第 50 条 · 义务](行为规范002.lean#L306) · [第 51 条 · 鼓励与支持事项](条文补录1501.lean#L1244) · [第 52 条 · 推进职责核对](条文补录2801.lean#L845) · [第 53 条 · 义务](行为规范002.lean#L310) · [第 54 条 · 如实提供](条文补录1201.lean#L1742) · [第 55 条 · 两项义务分句核对](条文补录4901.lean#L148) · [第 56 条 · 义务](行为规范002.lean#L314) · [第 57 条 · 义务](行为规范002.lean#L318) · [第 58 条 · 两类引用要求核对](条文补录5201.lean#L1152) · [第 59 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 60 条 · 建立与健全事项](条文补录1601.lean#L870) · [第 61 条 · 义务](行为规范002.lean#L322) · [第 62 条 · 两类引用要求核对](条文补录5201.lean#L1167) · [第 63 条 · 公示公开要求](条文补录2401.lean#L323) · [第 64 条 · 并列行动分别核对](条文补录6001.lean#L505) · [第 65 条 · 逐年办理](条文补录1201.lean#L1755) · [第 66 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 67 条 · 条件权利行使](条文补录901.lean#L1325) · [第 68 条 · 有外部责任规定时转引](条文补录10501.lean#L981) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 70 条 · 何时开始施行](条文补录14202.lean#L28) |
| [内蒙古自治区电信设施建设和保护条例](原文/内蒙古自治区电信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L942) · [第 3 条 · 并列原则核对](条文补录1401.lean#L884) · [第 4 条 · 义务](行为规范007.lean#L486) · [第 5 条 · 直接负责事项](条文补录801.lean#L1436) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [第 7 条 · 义务](行为规范007.lean#L490) · [第 8 条 · 前件合读与行使权利](条文补录15301.lean#L1631) · [第 9 条 · 义务](行为规范007.lean#L494) · [第 10 条 · 并列行为核对](条文补录2301.lean#L838) · [第 11 条 · 协调关系核对](条文补录2701.lean#L662) · [12](内蒙古自治区电信设施建设和保护条例.lean#L11) · [第 13 条 · 条件禁止](条文补录402.lean#L691) · [第 14 条 · 义务](行为规范007.lean#L498) · [第 15 条 · 条件义务](条文补录402.lean#L704) · [16](内蒙古自治区电信设施建设和保护条例.lean#L34) · [第 17 条 · 为字限定与同案行为核对](条文补录8101.lean#L401) · [第 18 条 · 分句条件义务](条文补录602.lean#L40) · [第 19 条 · 制定编制主体](条文补录2201.lean#L948) · [第 20 条 · 义务与禁止](条文补录602.lean#L53) · [第 21 条 · 分句条件义务](条文补录602.lean#L66) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L1243) · [第 23 条 · 义务](行为规范007.lean#L502) · [第 24 条 · 阶段义务](条文补录501.lean#L964) · [第 25 条 · 义务](行为规范007.lean#L506) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L250) · [第 27 条 · 禁止行为](条文补录002.lean#L1728) · [第 28 条 · 禁止行为](条文补录002.lean#L1746) · [第 29 条 · 分句条件义务](条文补录602.lean#L79) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L712) · [第 31 条 · 分句条件义务](条文补录602.lean#L92) · [第 32 条 · 条件义务](条文补录402.lean#L717) · [第 33 条 · 条件义务](条文补录402.lean#L730) · [第 34 条 · 义务](行为规范007.lean#L510) · [第 35 条 · 义务](行为规范007.lean#L514) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L827) · [第 37 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L299) · [第 38 条 · 罚款区间](数值规则.lean#L1061) · [第 39 条 · 罚款区间](条文补录002.lean#L1766) · [第 40 条 · 罚款区间](条文补录002.lean#L1779) · [第 41 条 · 罚款区间](条文补录002.lean#L1792) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L236) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L403) · [第 44 条 · 何时开始施行](条文补录14202.lean#L42) |
| [内蒙古自治区电力设施保护条例](原文/内蒙古自治区电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L957) · [第 3 条 · 直接负责事项](条文补录801.lean#L1451) · [第 4 条 · 可选组织及规划](条文补录3101.lean#L768) · [第 5 条 · 直接禁止行为](条文补录14818.lean#L26) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 7 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 9 条 · 同版术语与属类核对](条文补录14821.lean#L12) · [第 10 条 · 地下电缆保护区首项](条文补录44201.lean#L6) · [第 11 条 · 发电厂与变电站专用管道保护区](条文补录44202.lean#L6) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L105) · [第 13 条 · 行为限制对象与共同例外](条文补录27201.lean#L198) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 15 条 · 分项禁止](条文补录301.lean#L2042) · [第 16 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L176) · [第 17 条 · 分项义务](条文补录301.lean#L2065) · [第 18 条 · 分项义务](条文补录301.lean#L2084) · [第 19 条 · 分项义务](条文补录301.lean#L2103) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 21 条 · 分项禁止](条文补录301.lean#L2120) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L977) · [第 23 条 · 规划方案核对](条文补录1401.lean#L897) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 25 条 · 阶段义务](条文补录501.lean#L990) · [第 26 条 · 条件义务](条文补录402.lean#L743) · [第 27 条 · 符合要求核对](条文补录3801.lean#L362) · [第 28 条 · 期限余量](数值规则.lean#L1074) · [第 29 条 · 阶段义务](条文补录501.lean#L1003) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L1000) · [31](内蒙古自治区电力设施保护条例.lean#L11) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 33 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L189) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1352) · [第 35 条 · 何时开始施行](条文补录14202.lean#L56) |
| [内蒙古自治区电动自行车管理条例](原文/内蒙古自治区电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L972) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L536) · [第 4 条 · 义务](行为规范007.lean#L521) · [第 5 条 · 直接负责事项](条文补录801.lean#L1466) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L923) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L118) · [第 10 条 · 标准规范核对](条文补录1401.lean#L910) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L349) · [第 12 条 · 普遍禁止](条文补录701.lean#L846) · [第 13 条 · 普遍禁止](条文补录701.lean#L859) · [第 14 条 · 义务](行为规范007.lean#L525) · [第 15 条 · 期限余量](数值规则.lean#L1092) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L84) · [第 17 条 · 分句条件义务](条文补录602.lean#L131) · [第 18 条 · 条件义务](条文补录402.lean#L756) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 21 条 · 义务](行为规范007.lean#L529) · [22](内蒙古自治区电动自行车管理条例.lean#L11) · [第 23 条 · 年满周岁](条文补录101.lean#L1842) · [第 24 条 · 禁止行为](条文补录002.lean#L1805) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 27 条 · 义务](行为规范007.lean#L533) · [第 28 条 · 许可条件与依据](条文补录2101.lean#L740) · [第 29 条 · 条件义务](条文补录402.lean#L769) · [第 30 条 · 义务与禁止](条文补录602.lean#L144) · [第 31 条 · 义务](行为规范007.lean#L537) · [第 32 条 · 周期办理](条文补录1201.lean#L1768) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1326) · [34](内蒙古自治区电动自行车管理条例.lean#L26) · [第 35 条 · 工作措施与目标分列核对](条文补录14814.lean#L69) · [第 36 条 · 分项义务](条文补录302.lean#L14) · [第 37 条 · 分项义务](条文补录302.lean#L38) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L1019) · [第 39 条 · 阶段义务](条文补录501.lean#L1016) · [第 40 条 · 罚款区间](条文补录002.lean#L1826) · [第 41 条 · 罚款区间](条文补录002.lean#L1840) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 44 条 · 罚款区间](条文补录002.lean#L1853) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 46 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 47 条 · 何时开始施行](条文补录002.lean#L1869) |
| [内蒙古自治区畜禽屠宰管理条例](原文/内蒙古自治区畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4) | 49 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L551) · [第 4 条 · 完整引文语境下的选择办理](条文补录17801.lean#L299) · [第 5 条 · 义务](行为规范007.lean#L544) · [第 6 条 · 直接负责事项](条文补录801.lean#L1481) · [第 7 条 · 鼓励和支持措施的记录](条文补录21101.lean#L867) · [第 8 条 · 义务](行为规范007.lean#L548) · [9](内蒙古自治区畜禽屠宰管理条例.lean#L11) · [第 10 条 · 分项义务](条文补录302.lean#L58) · [第 11 条 · 分项义务](条文补录302.lean#L82) · [第 12 条 · 日数余量](条文补录002.lean#L1882) · [第 13 条 · 普遍禁止](条文补录701.lean#L872) · [第 14 条 · 条件义务](条文补录402.lean#L782) · [第 15 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L41) · [第 16 条 · 条件义务](条文补录402.lean#L795) · [第 17 条 · 明示的遵守事项与依据](条文补录25501.lean#L89) · [第 18 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 19 条 · 标准规范核对](条文补录1401.lean#L923) · [第 20 条 · 数量下限](条文补录101.lean#L1860) · [第 21 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L99) · [第 22 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 23 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 25 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L317) · [第 26 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L174) · [第 27 条 · 列举的两种以上主体身份](条文补录31801.lean#L68) · [第 28 条 · 办理程度核对](条文补录2501.lean#L936) · [第 29 条 · 备案报送路径与载明机关](条文补录7801.lean#L70) · [第 30 条 · 义务](行为规范007.lean#L552) · [第 31 条 · 义务](行为规范007.lean#L556) · [第 32 条 · 义务](行为规范007.lean#L560) · [第 33 条 · 并列四项任务](条文补录1101.lean#L1196) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 35 条 · 义务](行为规范007.lean#L564) · [第 36 条 · 义务](行为规范007.lean#L568) · [37](内蒙古自治区畜禽屠宰管理条例.lean#L44) · [第 38 条 · 倍数罚款](条文补录101.lean#L1871) · [第 39 条 · 罚款区间](条文补录002.lean#L1897) · [第 40 条 · 罚款区间](条文补录002.lean#L1910) · [第 41 条 · 罚款区间](条文补录002.lean#L1923) · [第 42 条 · 倍数罚款](条文补录101.lean#L1887) · [第 43 条 · 倍数罚款](条文补录101.lean#L1902) · [第 44 条 · 倍数罚款](条文补录101.lean#L1917) · [第 45 条 · 罚款区间](数值规则.lean#L1105) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 48 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L58) · [第 49 条 · 何时开始施行](条文补录002.lean#L1936) |
| [内蒙古自治区矛盾纠纷多元化解条例](原文/内蒙古自治区矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L407) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L987) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L318) · [第 4 条 · 分项义务](条文补录302.lean#L104) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 7 条 · 义务](行为规范007.lean#L575) · [第 8 条 · 义务](行为规范007.lean#L579) · [第 9 条 · 加强工作](条文补录1701.lean#L415) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L909) · [第 11 条 · 加强工作](条文补录1701.lean#L428) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1209) · [第 13 条 · 义务](行为规范007.lean#L583) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1222) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L922) · [第 18 条 · 义务](行为规范007.lean#L587) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L935) · [第 20 条 · 县级以上职责](条文补录701.lean#L885) · [第 21 条 · 义务](行为规范007.lean#L591) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L1259) · [第 23 条 · 义务](行为规范007.lean#L595) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L858) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L1308) · [第 26 条 · 办理程度核对](条文补录2501.lean#L949) · [第 27 条 · 主体许可行为](条文补录901.lean#L1338) · [第 28 条 · 条件义务](条文补录402.lean#L808) · [第 29 条 · 完整引文语境下的选择办理](条文补录17801.lean#L335) · [30](内蒙古自治区矛盾纠纷多元化解条例.lean#L11) · [第 31 条 · 可选办理方式](条文补录3101.lean#L782) · [32](内蒙古自治区矛盾纠纷多元化解条例.lean#L30) · [第 33 条 · 义务](行为规范007.lean#L599) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L948) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L753) · [第 37 条 · 义务](行为规范007.lean#L603) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L962) · [第 39 条 · 义务](行为规范007.lean#L607) · [第 40 条 · 前件合读与选择办理](条文补录15301.lean#L1667) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L1324) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 44 条 · 政策表述与方式](条文补录1901.lean#L1427) · [第 45 条 · 义务](行为规范007.lean#L611) · [第 46 条 · 可选行为逐份记录核对](条文补录9101.lean#L408) · [第 47 条 · 义务](行为规范007.lean#L615) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L871) · [第 49 条 · 义务](行为规范007.lean#L619) · [第 50 条 · 条件许可行为](条文补录901.lean#L1351) · [第 51 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1342) · [第 53 条 · 两类引用要求核对](条文补录5201.lean#L1182) · [第 54 条 · 义务](行为规范007.lean#L623) · [第 55 条 · 义务](行为规范007.lean#L627) · [第 56 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L389) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 59 条 · 另有规定援引核对](条文补录8001.lean#L551) · [第 60 条 · 何时开始施行](条文补录002.lean#L1949) |
| [内蒙古自治区矿产资源管理条例](原文/内蒙古自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L417) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L63) · [第 4 条 · 义务](行为规范007.lean#L634) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L1197) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 8 条 · 加强工作](条文补录1701.lean#L441) · [第 9 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 10 条 · 列举情形之一](条文补录302.lean#L124) · [第 11 条 · 授权范围和办理记录](条文补录10901.lean#L437) · [第 12 条 · 义务](行为规范007.lean#L638) · [第 13 条 · 数量下限](条文补录101.lean#L1931) · [第 14 条 · 条件义务](条文补录402.lean#L821) · [第 15 条 · 决定审批主体](条文补录2201.lean#L961) · [第 16 条 · 条件义务](条文补录402.lean#L834) · [第 17 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [18](内蒙古自治区矿产资源管理条例.lean#L11) · [第 19 条 · 普遍禁止](条文补录701.lean#L898) · [第 20 条 · 义务](行为规范007.lean#L642) · [第 21 条 · 分句条件禁止](条文补录602.lean#L157) · [第 22 条 · 义务](行为规范007.lean#L646) · [第 23 条 · 期限余量](数值规则.lean#L1118) · [第 24 条 · 条件义务](条文补录402.lean#L847) · [第 25 条 · 阶段义务](条文补录501.lean#L1029) · [第 26 条 · 义务](行为规范007.lean#L650) · [第 27 条 · 可选办理方式](条文补录3101.lean#L796) · [第 28 条 · 数量上限](条文补录101.lean#L1943) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L341) · [第 30 条 · 并列行为核对](条文补录2301.lean#L852) · [第 31 条 · 义务](行为规范007.lean#L654) · [第 32 条 · 条件义务](条文补录402.lean#L860) · [第 33 条 · 义务](行为规范007.lean#L658) · [第 34 条 · 组织职责核对](条文补录2801.lean#L884) · [第 35 条 · 规定要求核对](条文补录1401.lean#L936) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L170) · [第 37 条 · 义务](行为规范007.lean#L662) · [第 38 条 · 义务](行为规范007.lean#L666) · [39](内蒙古自治区矿产资源管理条例.lean#L33) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 41 条 · 分句条件义务](条文补录602.lean#L183) · [第 42 条 · 义务](行为规范007.lean#L670) · [第 43 条 · 分句条件义务](条文补录602.lean#L196) · [第 44 条 · 另有规定例外核对](条文补录8001.lean#L566) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 46 条 · 义务](行为规范007.lean#L674) · [第 47 条 · 义务](行为规范007.lean#L678) · [第 48 条 · 特定人义务与承担记录](条文补录21401.lean#L111) · [第 49 条 · 义务](行为规范007.lean#L682) · [第 50 条 · 义务](行为规范007.lean#L686) · [第 51 条 · 办理管理主体](条文补录2201.lean#L974) · [第 52 条 · 完整引文语境下的行使权利](条文补录17801.lean#L353) · [第 53 条 · 有外部责任规定时转引](条文补录10501.lean#L1038) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 55 条 · 何时开始施行](条文补录002.lean#L1962) |
| [内蒙古自治区社会保障卡居民服务一卡通条例](原文/内蒙古自治区社会保障卡居民服务一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1002) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 4 条 · 单类引用要求核对](条文补录5201.lean#L1212) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L566) · [第 6 条 · 义务](行为规范007.lean#L693) · [第 7 条 · 会同办理](条文补录1201.lean#L1781) · [第 8 条 · 义务](行为规范007.lean#L697) · [第 9 条 · 义务](行为规范007.lean#L701) · [第 10 条 · 义务](行为规范007.lean#L705) · [11](内蒙古自治区社会保障卡居民服务一卡通条例.lean#L11) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L1685) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 14 条 · 义务](行为规范007.lean#L709) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 16 条 · 义务](行为规范007.lean#L713) · [第 17 条 · 许可条件与方式](条文补录2101.lean#L779) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L581) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L975) · [第 20 条 · 义务](行为规范007.lean#L717) · [第 21 条 · 义务](行为规范007.lean#L721) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L596) · [23](内蒙古自治区社会保障卡居民服务一卡通条例.lean#L34) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1417) · [第 26 条 · 何时开始施行](条文补录002.lean#L1975) |
| [内蒙古自治区社会信用条例](原文/内蒙古自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1017) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L581) · [第 5 条 · 义务](行为规范007.lean#L728) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L197) · [第 7 条 · 义务](行为规范007.lean#L732) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1361) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1794) · [第 10 条 · 制度建立和完善分项核对](条文补录7201.lean#L656) · [第 11 条 · 义务](行为规范007.lean#L736) · [第 12 条 · 条件义务](条文补录402.lean#L873) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L295) · [第 14 条 · 周期办理](条文补录1201.lean#L1807) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 16 条 · 义务](行为规范007.lean#L740) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 18 条 · 义务](行为规范007.lean#L744) · [第 19 条 · 义务](行为规范007.lean#L748) · [第 20 条 · 义务](行为规范007.lean#L752) · [第 21 条 · 义务](行为规范007.lean#L756) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L897) · [23](内蒙古自治区社会信用条例.lean#L11) · [第 24 条 · 多项原则分项复核](条文补录5901.lean#L596) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [第 26 条 · 义务](行为规范007.lean#L760) · [27](内蒙古自治区社会信用条例.lean#L28) · [第 28 条 · 义务](行为规范007.lean#L764) · [第 29 条 · 制度建设动作核对](条文补录7201.lean#L671) · [第 30 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 31 条 · 可选行为记录](条文补录14205.lean#L50) · [第 32 条 · 禁止事项明示除外核对](条文补录8601.lean#L83) · [第 33 条 · 多项原则分项复核](条文补录5901.lean#L611) · [第 34 条 · 条件义务](条文补录402.lean#L886) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 36 条 · 条件义务](条文补录402.lean#L899) · [第 37 条 · 条件义务](条文补录402.lean#L912) · [第 38 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L417) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L1149) · [第 41 条 · 按引导语核对前两项义务](条文补录16301.lean#L708) · [第 42 条 · 清单禁止适用](条文补录2001.lean#L363) · [第 43 条 · 义务](行为规范007.lean#L768) · [第 44 条 · 义务](行为规范007.lean#L772) · [第 45 条 · 分项禁止](条文补录302.lean#L146) · [第 46 条 · 义务](行为规范007.lean#L776) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L611) · [第 48 条 · 罚款区间](数值规则.lean#L1134) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 50 条 · 两类引用要求核对](条文补录5201.lean#L1227) · [第 51 条 · 何时开始施行](条文补录002.lean#L1988) |
| [内蒙古自治区社会科学普及条例](原文/内蒙古自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1032) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L886) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1340) · [第 5 条 · 义务](行为规范002.lean#L329) · [第 6 条 · 义务](行为规范002.lean#L333) · [第 7 条 · 逐项分工核对](条文补录4301.lean#L284) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L1242) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L301) · [11](内蒙古自治区社会科学普及条例.lean#L11) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 13 条 · 义务](行为规范002.lean#L337) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L416) · [第 16 条 · 义务](行为规范002.lean#L341) · [第 17 条 · 结合情形核对](条文补录2701.lean#L688) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L974) · [19](内蒙古自治区社会科学普及条例.lean#L33) · [第 20 条 · 禁止](行为规范002.lean#L345) · [第 21 条 · 义务](行为规范002.lean#L349) · [第 22 条 · 义务](行为规范002.lean#L353) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 24 条 · 义务](行为规范002.lean#L357) · [第 25 条 · 义务](行为规范002.lean#L361) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 28 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 30 条 · 何时开始施行](条文补录14202.lean#L73) |
| [内蒙古自治区科学技术协会条例](原文/内蒙古自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L425) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 3 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 4 条 · 并列措施记录核对](条文补录11101.lean#L80) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 6 条 · 组织构成及任职来源](条文补录23101.lean#L65) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L1167) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L520) · [9](内蒙古自治区科学技术协会条例.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L844) · [第 11 条 · 及时办理](条文补录1201.lean#L1820) · [第 12 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L194) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L535) · [第 14 条 · 办理程度核对](条文补录2501.lean#L988) · [第 15 条 · 协同职责核对](条文补录2801.lean#L910) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L1185) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L1203) · [第 18 条 · 义务](行为规范002.lean#L368) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L1001) · [20](内蒙古自治区科学技术协会条例.lean#L27) · [第 21 条 · 义务](行为规范002.lean#L372) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L1314) · [第 23 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L204) · [第 24 条 · 何时开始施行](条文补录14202.lean#L87) |
| [内蒙古自治区科学技术普及条例](原文/内蒙古自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1047) · [第 3 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L211) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L1221) · [第 5 条 · 普遍禁止](条文补录701.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L379) · [第 7 条 · 职责分工事项](条文补录801.lean#L1496) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L905) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L461) · [第 10 条 · 义务](行为规范002.lean#L383) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L182) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 15 条 · 义务](行为规范002.lean#L387) · [16](内蒙古自治区科学技术普及条例.lean#L11) · [第 17 条 · 义务](行为规范002.lean#L391) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 19 条 · 义务](行为规范002.lean#L395) · [第 20 条 · 两项措施逐项核对](条文补录10401.lean#L1475) · [第 21 条 · 依法履行事项核对](条文补录5501.lean#L138) · [22](内蒙古自治区科学技术普及条例.lean#L28) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L1239) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1482) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 29 条 · 何时开始施行](条文补录14202.lean#L104) |
| [内蒙古自治区科学技术进步条例](原文/内蒙古自治区科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e) | 78 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L443) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1062) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L924) · [第 5 条 · 义务](行为规范007.lean#L842) · [第 6 条 · 直接负责事项](条文补录801.lean#L1511) · [第 7 条 · 义务](行为规范007.lean#L846) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 9 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L137) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L493) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L686) · [第 12 条 · 义务](行为规范007.lean#L850) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L1494) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L1257) · [第 15 条 · 依指定依据办理](条文补录1202.lean#L13) · [第 16 条 · 义务](行为规范007.lean#L854) · [第 17 条 · 义务](行为规范007.lean#L858) · [第 18 条 · 义务](行为规范007.lean#L862) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L1513) · [第 20 条 · 义务](行为规范007.lean#L866) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L792) · [第 22 条 · 义务](行为规范007.lean#L870) · [第 23 条 · 义务](行为规范007.lean#L874) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L861) · [第 25 条 · 义务](行为规范007.lean#L878) · [第 26 条 · 并列三项任务](条文补录1101.lean#L1274) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L943) · [第 28 条 · 多项原则分项复核](条文补录5901.lean#L626) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1356) · [第 30 条 · 义务](行为规范007.lean#L882) · [第 31 条 · 义务](行为规范007.lean#L886) · [第 32 条 · 义务](行为规范007.lean#L890) · [第 33 条 · 义务](行为规范007.lean#L894) · [第 34 条 · 义务](行为规范007.lean#L898) · [第 35 条 · 义务](行为规范007.lean#L902) · [第 36 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1380) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 40 条 · 义务](行为规范007.lean#L906) · [第 41 条 · 义务](行为规范007.lean#L910) · [第 42 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L153) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L1532) · [第 44 条 · 义务](行为规范007.lean#L914) · [第 45 条 · 义务](行为规范007.lean#L918) · [第 46 条 · 并列三项任务](条文补录1101.lean#L1300) · [第 47 条 · 义务](行为规范007.lean#L922) · [第 48 条 · 主体许可行为](条文补录901.lean#L1364) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L1026) · [第 50 条 · 义务](行为规范007.lean#L926) · [第 51 条 · 义务](行为规范007.lean#L930) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 53 条 · 组织和机构的层级门槛](条文补录36301.lean#L43) · [第 54 条 · 义务](行为规范007.lean#L934) · [第 55 条 · 义务](行为规范007.lean#L938) · [第 56 条 · 支持事项](条文补录1501.lean#L1328) · [第 57 条 · 义务](行为规范007.lean#L942) · [第 58 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 59 条 · 主体许可行为](条文补录901.lean#L1377) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 61 条 · 义务](行为规范007.lean#L946) · [62](内蒙古自治区科学技术进步条例.lean#L11) · [63](内蒙古自治区科学技术进步条例.lean#L28) · [第 64 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 65 条 · 制度建立和完善分项核对](条文补录7201.lean#L701) · [第 66 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1399) · [第 67 条 · 单类引用要求核对](条文补录5201.lean#L1257) · [第 68 条 · 义务](行为规范007.lean#L950) · [第 69 条 · 规定要求核对](条文补录1401.lean#L949) · [第 70 条 · 加强工作](条文补录1701.lean#L454) · [第 71 条 · 义务](行为规范007.lean#L954) · [第 72 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 73 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 74 条 · 有外部责任规定时转引](条文补录10501.lean#L1057) · [第 75 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 76 条 · 明列经办方与办理记录](条文补录12401.lean#L177) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 78 条 · 何时开始施行](条文补录002.lean#L2056) |
| [内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例](原文/内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f) | 89 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1077) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1372) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L716) · [第 6 条 · 直接负责事项](条文补录801.lean#L1526) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L1014) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L1275) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L497) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 12 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L29) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L29) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L355) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L515) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L641) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 22 条 · 义务](行为规范007.lean#L961) · [第 23 条 · 义务](行为规范007.lean#L965) · [第 24 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 26 条 · 义务](行为规范007.lean#L969) · [第 27 条 · 义务](行为规范007.lean#L973) · [第 28 条 · 义务](行为规范007.lean#L977) · [第 29 条 · 禁止](行为规范007.lean#L981) · [第 30 条 · 多项原则分项复核](条文补录5901.lean#L656) · [第 31 条 · 义务](行为规范007.lean#L985) · [第 32 条 · 义务](行为规范007.lean#L989) · [第 33 条 · 义务](行为规范007.lean#L993) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 35 条 · 义务](行为规范007.lean#L997) · [第 36 条 · 加强工作](条文补录1701.lean#L467) · [第 37 条 · 同一义务下的连续要求记录](条文补录13301.lean#L130) · [38](内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例.lean#L11) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L1039) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L1293) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L1311) · [第 43 条 · 统筹推进职责核对](条文补录2801.lean#L923) · [第 44 条 · 并列四项任务](条文补录1101.lean#L1326) · [第 45 条 · 引导职责核对](条文补录2801.lean#L936) · [第 46 条 · 推进职责核对](条文补录2801.lean#L949) · [第 47 条 · 适用语境与履行义务](条文补录13801.lean#L878) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L1329) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L1348) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L1366) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L962) · [52](内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例.lean#L39) · [第 53 条 · 办理程度核对](条文补录2501.lean#L1027) · [第 54 条 · 主语或事项与履行记录](条文补录10701.lean#L1384) · [第 55 条 · 统筹职责核对](条文补录2801.lean#L975) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L1402) · [第 57 条 · 并列原则核对](条文补录1401.lean#L962) · [第 58 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 59 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 60 条 · 义务](行为规范007.lean#L1001) · [第 61 条 · 义务](行为规范007.lean#L1005) · [第 62 条 · 义务](行为规范007.lean#L1009) · [第 63 条 · 义务](行为规范007.lean#L1013) · [第 64 条 · 义务](行为规范007.lean#L1017) · [第 65 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L146) · [第 66 条 · 义务](行为规范007.lean#L1021) · [第 67 条 · 义务](行为规范007.lean#L1025) · [第 68 条 · 明示主体的整句履行义务](条文补录15008.lean#L28) · [第 69 条 · 完整引文语境下的选择办理](条文补录17801.lean#L389) · [第 70 条 · 条文明列的对象与对应事项](条文补录46402.lean#L75) · [第 71 条 · 加强工作](条文补录1701.lean#L480) · [第 72 条 · 义务](行为规范007.lean#L1029) · [第 73 条 · 义务](行为规范007.lean#L1033) · [第 74 条 · 义务](行为规范007.lean#L1037) · [第 75 条 · 加强工作力度核对](条文补录2801.lean#L1001) · [第 76 条 · 加强工作力度核对](条文补录2801.lean#L1014) · [第 77 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 78 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 79 条 · 义务](行为规范007.lean#L1041) · [第 80 条 · 义务](行为规范007.lean#L1045) · [第 81 条 · 义务](行为规范007.lean#L1049) · [第 82 条 · 义务](行为规范007.lean#L1053) · [第 83 条 · 主体权利行使](条文补录901.lean#L1390) · [第 84 条 · 正向行为及其限定核对](条文补录7601.lean#L1388) · [第 85 条 · 两类引用要求核对](条文补录5201.lean#L1272) · [第 86 条 · 义务](行为规范007.lean#L1057) · [第 87 条 · 另有规定援引核对](条文补录8001.lean#L626) · [第 88 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 89 条 · 何时开始施行](条文补录002.lean#L2069) |
| [内蒙古自治区粮食安全保障条例](原文/内蒙古自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1092) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1551) · [第 5 条 · 义务](行为规范008.lean#L12) · [第 6 条 · 义务](行为规范008.lean#L16) · [第 7 条 · 义务](行为规范008.lean#L20) · [8](内蒙古自治区粮食安全保障条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录602.lean#L235) · [第 10 条 · 义务](行为规范008.lean#L24) · [第 11 条 · 义务](行为规范008.lean#L28) · [第 12 条 · 义务](行为规范008.lean#L32) · [第 13 条 · 义务](行为规范008.lean#L36) · [第 14 条 · 义务](行为规范008.lean#L40) · [第 15 条 · 义务](行为规范008.lean#L44) · [第 16 条 · 义务](行为规范008.lean#L48) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 18 条 · 义务](行为规范008.lean#L52) · [第 19 条 · 义务](行为规范008.lean#L56) · [第 20 条 · 义务](行为规范008.lean#L60) · [第 21 条 · 义务](行为规范008.lean#L64) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1339) · [第 23 条 · 义务](行为规范008.lean#L68) · [第 24 条 · 义务](行为规范008.lean#L72) · [第 25 条 · 义务](行为规范008.lean#L76) · [第 26 条 · 义务](行为规范008.lean#L80) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 28 条 · 义务](行为规范008.lean#L84) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L1420) · [第 30 条 · 协同职责核对](条文补录2801.lean#L1027) · [第 31 条 · 义务](行为规范008.lean#L88) · [第 32 条 · 义务](行为规范008.lean#L92) · [33](内蒙古自治区粮食安全保障条例.lean#L36) · [第 34 条 · 义务](行为规范008.lean#L96) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L1570) · [第 36 条 · 义务](行为规范008.lean#L100) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L701) · [第 38 条 · 及时办理](条文补录1202.lean#L26) · [第 39 条 · 义务](行为规范008.lean#L104) · [第 40 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L77) · [第 41 条 · 禁止行为](条文补录002.lean#L2082) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L1438) · [第 43 条 · 批准或同意等前提](条文补录501.lean#L1042) · [第 44 条 · 义务](行为规范008.lean#L108) · [第 45 条 · 义务](行为规范008.lean#L112) · [第 46 条 · 义务](行为规范008.lean#L116) · [第 47 条 · 义务](行为规范008.lean#L120) · [第 48 条 · 义务](行为规范008.lean#L124) · [第 49 条 · 及时办理](条文补录1202.lean#L39) · [第 50 条 · 条件义务](条文补录402.lean#L938) · [第 51 条 · 义务](行为规范008.lean#L128) · [第 52 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1418) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 54 条 · 引导职责核对](条文补录2801.lean#L1040) · [第 55 条 · 义务](行为规范008.lean#L132) · [第 56 条 · 义务](行为规范008.lean#L136) · [第 57 条 · 并列行为核对](条文补录2301.lean#L866) · [第 58 条 · 普遍禁止](条文补录701.lean#L924) · [第 59 条 · 及时办理](条文补录1202.lean#L52) · [第 60 条 · 义务](行为规范008.lean#L140) · [第 61 条 · 行使条件与完整事项](条文补录2101.lean#L805) · [第 62 条 · 有外部责任规定时转引](条文补录10501.lean#L1076) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1573) · [第 65 条 · 何时开始施行](条文补录002.lean#L2104) |
| [内蒙古自治区精神卫生条例](原文/内蒙古自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L193) · [第 3 条 · 义务](行为规范008.lean#L147) · [第 4 条 · 直接负责事项](条文补录801.lean#L1541) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 9 条 · 义务](行为规范008.lean#L151) · [第 10 条 · 义务](行为规范008.lean#L155) · [第 11 条 · 组织开展活动](条文补录1701.lean#L493) · [第 12 条 · 义务](行为规范008.lean#L159) · [第 13 条 · 组织活动](条文补录1701.lean#L506) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 15 条 · 分句条件义务](条文补录602.lean#L248) · [第 16 条 · 将字限定与同案行为核对](条文补录8101.lean#L476) · [第 17 条 · 义务和义务分句分别核对](条文补录10301.lean#L220) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 19 条 · 义务](行为规范008.lean#L163) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L1291) · [第 21 条 · 义务](行为规范008.lean#L167) · [第 22 条 · 义务](行为规范008.lean#L171) · [第 23 条 · 义务](行为规范008.lean#L175) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L641) · [第 25 条 · 义务](行为规范008.lean#L179) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 27 条 · 立即办理](条文补录1202.lean#L65) · [第 28 条 · 分句条件义务](条文补录602.lean#L261) · [第 29 条 · 义务](行为规范008.lean#L183) · [第 30 条 · 阶段义务](条文补录501.lean#L1055) · [第 31 条 · 义务](行为规范008.lean#L187) · [第 32 条 · 及时办理](条文补录1202.lean#L78) · [第 33 条 · 义务](行为规范008.lean#L191) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L1065) · [第 35 条 · 分项义务](条文补录302.lean#L165) · [第 36 条 · 义务](行为规范008.lean#L195) · [第 37 条 · 义务](行为规范008.lean#L199) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L1053) · [第 39 条 · 义务](行为规范008.lean#L203) · [第 40 条 · 义务](行为规范008.lean#L207) · [41](内蒙古自治区精神卫生条例.lean#L11) · [第 42 条 · 义务](行为规范008.lean#L211) · [第 43 条 · 义务](行为规范008.lean#L215) · [第 44 条 · 义务](行为规范008.lean#L219) · [第 45 条 · 明示途径核对](条文补录2701.lean#L714) · [第 46 条 · 并列义务](条文补录402.lean#L951) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L166) · [第 48 条 · 任一情形](条文补录002.lean#L2117) · [第 49 条 · 分句条件义务](条文补录602.lean#L274) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 51 条 · 列明范围的单向归入](条文补录19401.lean#L96) · [第 52 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 53 条 · 何时开始施行](条文补录14202.lean#L118) |
| [内蒙古自治区红十字会条例](原文/内蒙古自治区红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L254) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L1456) · [第 5 条 · 义务](行为规范008.lean#L226) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L962) · [第 7 条 · 条件授权分支核对](条文补录3701.lean#L740) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [10](内蒙古自治区红十字会条例.lean#L11) · [11](内蒙古自治区红十字会条例.lean#L45) · [第 12 条 · 分项义务](条文补录302.lean#L186) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L895) · [第 14 条 · 制定文件](条文补录1601.lean#L1078) · [第 15 条 · 推动职责核对](条文补录2801.lean#L1066) · [第 16 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 17 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L112) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 19 条 · 义务](行为规范008.lean#L230) · [第 20 条 · 组织职责核对](条文补录2801.lean#L1079) · [第 21 条 · 义务](行为规范008.lean#L234) · [第 22 条 · 义务](行为规范008.lean#L238) · [第 23 条 · 义务](行为规范008.lean#L242) · [第 24 条 · 义务](行为规范008.lean#L246) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L154) · [第 26 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L29) · [第 27 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L128) · [第 28 条 · 为字限定与同案行为核对](条文补录8101.lean#L491) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1404) · [第 30 条 · 整句前提与选择办理](条文补录27101.lean#L62) · [第 31 条 · 禁止行为](条文补录002.lean#L2132) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [第 33 条 · 清单许可适用](条文补录2001.lean#L377) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L356) · [第 36 条 · 分句条件义务](条文补录602.lean#L287) · [第 37 条 · 期限余量](数值规则.lean#L1165) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L1287) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L506) · [第 41 条 · 及时办理](条文补录1202.lean#L91) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L1117) · [第 43 条 · 普遍禁止](条文补录701.lean#L937) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L445) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 47 条 · 何时开始施行](条文补录14202.lean#L132) |
| [内蒙古自治区统计管理条例](原文/内蒙古自治区统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L1474) · [第 3 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 4 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L236) · [第 5 条 · 适用语境与禁止行为](条文补录13801.lean#L912) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1420) · [7](内蒙古自治区统计管理条例.lean#L11) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 9 条 · 阶段义务](条文补录501.lean#L1068) · [第 10 条 · 条件义务](条文补录402.lean#L964) · [第 11 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L754) · [第 13 条 · 日数余量](条文补录002.lean#L2149) · [第 14 条 · 适用语境与行使权利](条文补录13801.lean#L929) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 16 条 · 规定要求核对](条文补录1401.lean#L975) · [17](内蒙古自治区统计管理条例.lean#L29) · [第 18 条 · 必经手续要求](条文补录3501.lean#L83) · [第 19 条 · 主体权利行使](条文补录901.lean#L1403) · [第 20 条 · 并列行为核对](条文补录2301.lean#L880) · [第 21 条 · 依指定依据办理](条文补录1202.lean#L104) · [第 22 条 · 期限余量](数值规则.lean#L1179) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L1302) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L981) · [第 25 条 · 权利行使逐份记录核对](条文补录9101.lean#L480) · [第 26 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L607) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L473) · [第 30 条 · 主体许可行为](条文补录901.lean#L1416) · [第 31 条 · 机关承办候选逐项核对](条文补录6601.lean#L186) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L476) · [第 33 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 34 条 · 条件许可行为](条文补录901.lean#L1429) · [第 35 条 · 日数余量](条文补录002.lean#L2164) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 37 条 · 何时开始施行](条文补录18101.lean#L42) |
| [内蒙古自治区老年人权益保障条例](原文/内蒙古自治区老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1107) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1307) · [第 5 条 · 义务](行为规范002.lean#L402) · [第 6 条 · 义务](行为规范002.lean#L406) · [第 7 条 · 直接负责事项](条文补录801.lean#L1556) · [第 8 条 · 义务](行为规范002.lean#L410) · [第 9 条 · 阶段义务](条文补录501.lean#L1081) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L1317) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L1589) · [第 12 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 13 条 · 适用语境与行使权利](条文补录13801.lean#L946) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 15 条 · 义务](行为规范002.lean#L414) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L1608) · [第 17 条 · 义务](行为规范002.lean#L418) · [第 18 条 · 义务](行为规范002.lean#L422) · [第 19 条 · 义务](行为规范002.lean#L426) · [第 20 条 · 条件义务](条文补录402.lean#L977) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 22 条 · 义务](行为规范002.lean#L430) · [第 23 条 · 义务](行为规范002.lean#L434) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 25 条 · 并列行为核对](条文补录2301.lean#L894) · [26](内蒙古自治区老年人权益保障条例.lean#L11) · [27](内蒙古自治区老年人权益保障条例.lean#L32) · [第 28 条 · 义务](行为规范002.lean#L438) · [第 29 条 · 义务](行为规范002.lean#L442) · [第 30 条 · 义务](行为规范002.lean#L446) · [第 31 条 · 义务](行为规范002.lean#L450) · [第 32 条 · 义务](行为规范002.lean#L454) · [第 33 条 · 推进职责核对](条文补录2801.lean#L1092) · [第 34 条 · 义务](行为规范002.lean#L458) · [第 35 条 · 义务](行为规范002.lean#L462) · [第 36 条 · 义务](行为规范002.lean#L466) · [第 37 条 · 限期指令核对](条文补录2601.lean#L222) · [第 38 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 40 条 · 何时开始施行](条文补录14202.lean#L146) |
| [内蒙古自治区肉业高质量发展促进条例](原文/内蒙古自治区肉业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c) | 45 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1122) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L963) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L1040) · [第 5 条 · 直接负责事项](条文补录801.lean#L1571) · [第 6 条 · 义务](行为规范008.lean#L253) · [第 7 条 · 义务](行为规范008.lean#L257) · [第 8 条 · 义务](行为规范008.lean#L261) · [第 9 条 · 义务](行为规范008.lean#L265) · [第 10 条 · 义务](行为规范008.lean#L269) · [第 11 条 · 义务](行为规范008.lean#L273) · [第 12 条 · 义务](行为规范008.lean#L277) · [第 13 条 · 义务](行为规范008.lean#L281) · [第 14 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L398) · [第 15 条 · 义务](行为规范008.lean#L285) · [第 16 条 · 义务](行为规范008.lean#L289) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1391) · [第 18 条 · 义务](行为规范008.lean#L293) · [第 19 条 · 义务](行为规范008.lean#L297) · [第 20 条 · 义务](行为规范008.lean#L301) · [第 21 条 · 义务](行为规范008.lean#L305) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L1000) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L373) · [第 24 条 · 数量下限](条文补录101.lean#L1982) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 26 条 · 鼓励和支持措施的记录](条文补录21101.lean#L1019) · [第 27 条 · 所引规范类别与依据范围](条文补录31701.lean#L144) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 29 条 · 义务](行为规范008.lean#L309) · [第 30 条 · 义务](行为规范008.lean#L313) · [第 31 条 · 义务](行为规范008.lean#L317) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 33 条 · 加强工作](条文补录1701.lean#L519) · [第 34 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 35 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L415) · [第 36 条 · 并列三项任务](条文补录1101.lean#L1430) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 39 条 · 并列两项任务](条文补录1101.lean#L1443) · [40](内蒙古自治区肉业高质量发展促进条例.lean#L11) · [第 41 条 · 加强工作](条文补录1701.lean#L532) · [第 42 条 · 义务](行为规范008.lean#L321) · [43](内蒙古自治区肉业高质量发展促进条例.lean#L30) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 45 条 · 何时开始施行](条文补录002.lean#L2177) |
| [内蒙古自治区节约用水条例](原文/内蒙古自治区节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L1137) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L671) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L731) · [第 5 条 · 义务](行为规范008.lean#L328) · [第 6 条 · 直接负责事项](条文补录801.lean#L1586) · [第 7 条 · 义务](行为规范008.lean#L332) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L1105) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1436) · [第 10 条 · 依指定依据办理](条文补录1202.lean#L117) · [第 11 条 · 明确事项核对](条文补录3001.lean#L181) · [12](内蒙古自治区节约用水条例.lean#L11) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L262) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 15 条 · 两项禁止](条文补录602.lean#L300) · [第 16 条 · 会同办理](条文补录1202.lean#L130) · [17](内蒙古自治区节约用水条例.lean#L27) · [第 18 条 · 条件禁止](条文补录402.lean#L990) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 20 条 · 义务](行为规范008.lean#L336) · [第 21 条 · 义务](行为规范008.lean#L340) · [第 22 条 · 义务](行为规范008.lean#L344) · [第 23 条 · 义务](行为规范008.lean#L348) · [第 24 条 · 义务](行为规范008.lean#L352) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 26 条 · 义务](行为规范008.lean#L356) · [第 27 条 · 义务](行为规范008.lean#L360) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 29 条 · 义务](行为规范008.lean#L364) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L1143) · [第 31 条 · 义务](行为规范008.lean#L368) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 33 条 · 义务](行为规范008.lean#L372) · [第 34 条 · 义务](行为规范008.lean#L376) · [第 35 条 · 义务](行为规范008.lean#L380) · [第 36 条 · 义务](行为规范008.lean#L384) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L1452) · [第 38 条 · 义务](行为规范008.lean#L388) · [第 39 条 · 义务](行为规范008.lean#L392) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L1627) · [第 41 条 · 制度运行与推行核对](条文补录7201.lean#L746) · [第 42 条 · 义务](行为规范008.lean#L396) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L1095) · [第 44 条 · 任一情形](条文补录002.lean#L2190) · [第 45 条 · 罚款区间](数值规则.lean#L1194) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 47 条 · 何时开始施行](条文补录002.lean#L2206) |
| [内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例](原文/内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L1646) · [第 3 条 · 清单职权适用](条文补录2001.lean#L391) · [第 4 条 · 行使条件与完整事项](条文补录2101.lean#L831) · [第 5 条 · 决定审批主体](条文补录2201.lean#L987) · [6](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L11) · [第 7 条 · 条件义务](条文补录402.lean#L1003) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 9 条 · 指定事件之前的办理记录](条文补录13601.lean#L106) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L824) · [第 11 条 · 决定审批主体](条文补录2201.lean#L1000) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L844) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L194) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L202) · [第 15 条 · 分句条件义务](条文补录602.lean#L313) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L208) · [第 17 条 · 特定发言或表决不受追究](条文补录23201.lean#L50) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L1468) · [19](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L27) · [第 20 条 · 职责清单中适用项目的记录](条文补录12801.lean#L318) · [第 21 条 · 向字限定与同案行为核对](条文补录8101.lean#L521) · [第 22 条 · 明列经办方与办理记录](条文补录12401.lean#L192) · [23](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L42) · [第 24 条 · 何时开始施行](条文补录14202.lean#L160) |
| [内蒙古自治区草原保护和管理条例](原文/内蒙古自治区草原保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L1152) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L686) · [第 4 条 · 义务](行为规范002.lean#L473) · [第 5 条 · 直接负责事项](条文补录801.lean#L1601) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L1053) · [第 7 条 · 制度建立和完善分项核对](条文补录7201.lean#L761) · [第 8 条 · 义务](行为规范002.lean#L477) · [第 9 条 · 普遍禁止](条文补录701.lean#L950) · [第 10 条 · 条件义务](条文补录402.lean#L1016) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 12 条 · 并列义务](条文补录402.lean#L1029) · [第 13 条 · 分句条件义务](条文补录602.lean#L326) · [第 14 条 · 阶段禁止](条文补录501.lean#L1094) · [第 15 条 · 阶段义务](条文补录501.lean#L1107) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 17 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L519) · [第 19 条 · 义务](行为规范002.lean#L481) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 21 条 · 义务](行为规范002.lean#L485) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 23 条 · 义务](行为规范002.lean#L489) · [第 24 条 · 义务](行为规范002.lean#L493) · [第 25 条 · 及时办理](条文补录1202.lean#L143) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L1323) · [第 27 条 · 制定编制主体](条文补录2201.lean#L1013) · [第 28 条 · 分句条件义务](条文补录602.lean#L339) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 30 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L1484) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L1066) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 33 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 35 条 · 义务](行为规范002.lean#L497) · [第 36 条 · 条件义务](条文补录402.lean#L1042) · [第 37 条 · 可选办理方式](条文补录3101.lean#L838) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 40 条 · 规划方案核对](条文补录1401.lean#L988) · [第 41 条 · 义务](行为规范002.lean#L501) · [第 42 条 · 义务](行为规范002.lean#L505) · [43](内蒙古自治区草原保护和管理条例.lean#L11) · [第 44 条 · 加强工作](条文补录1701.lean#L545) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L776) · [第 46 条 · 办理程度核对](条文补录2501.lean#L1079) · [第 47 条 · 义务](行为规范002.lean#L509) · [第 48 条 · 条件义务](条文补录402.lean#L1055) · [第 49 条 · 条件义务](条文补录402.lean#L1068) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 51 条 · 决定审批主体](条文补录2201.lean#L1026) · [第 52 条 · 鼓励和支持措施的记录](条文补录21101.lean#L1038) · [第 53 条 · 义务](行为规范002.lean#L513) · [第 54 条 · 义务](行为规范002.lean#L517) · [55](内蒙古自治区草原保护和管理条例.lean#L27) · [第 56 条 · 行动合法性核对](条文补录2501.lean#L1092) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 59 条 · 义务](行为规范002.lean#L521) · [第 60 条 · 义务](行为规范002.lean#L525) · [第 61 条 · 有外部责任规定时转引](条文补录10501.lean#L1114) · [第 62 条 · 倍数罚款](条文补录101.lean#L1995) · [第 63 条 · 机关承办候选逐项核对](条文补录6601.lean#L218) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 65 条 · 文内指定范围与直接适用](条文补录21301.lean#L25) · [第 66 条 · 何时开始施行](条文补录14202.lean#L177) |
| [内蒙古自治区草畜平衡和禁牧休牧条例](原文/内蒙古自治区草畜平衡和禁牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L980) · [第 4 条 · 结合关系核对](条文补录2701.lean#L753) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L791) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L1105) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 9 条 · 数量下限](条文补录101.lean#L2009) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L1398) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1039) · [第 13 条 · 义务](行为规范008.lean#L403) · [第 14 条 · 义务](行为规范008.lean#L407) · [第 15 条 · 分工和明示地域核对](条文补录6801.lean#L310) · [第 16 条 · 分项义务](条文补录302.lean#L211) · [第 17 条 · 并列依据核对](条文补录2301.lean#L908) · [第 18 条 · 义务与禁止](条文补录602.lean#L352) · [第 19 条 · 义务](行为规范008.lean#L411) · [第 20 条 · 组织及个人监督权核对](条文补录4001.lean#L131) · [第 21 条 · 各级职责](条文补录701.lean#L963) · [第 22 条 · 义务](行为规范008.lean#L415) · [23](内蒙古自治区草畜平衡和禁牧休牧条例.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L1207) · [第 25 条 · 义务](行为规范008.lean#L419) · [第 26 条 · 正向行为及其限定核对](条文补录15006.lean#L12) · [第 27 条 · 义务](行为规范008.lean#L423) · [28](内蒙古自治区草畜平衡和禁牧休牧条例.lean#L28) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L1679) · [第 30 条 · 条件许可行为](条文补录901.lean#L1442) · [第 31 条 · 组织实施主体](条文补录2201.lean#L1052) · [第 32 条 · 分项义务](条文补录302.lean#L229) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L656) · [第 34 条 · 罚款区间](条文补录002.lean#L2219) · [第 35 条 · 倍数罚款](条文补录101.lean#L2021) · [第 36 条 · 机关承办候选逐项核对](条文补录6601.lean#L234) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 40 条 · 何时开始施行](条文补录14202.lean#L191) |
| [内蒙古自治区行政执法监督条例](原文/内蒙古自治区行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L671) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L280) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L276) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L701) · [第 7 条 · 报告报送要求](条文补录2401.lean#L336) · [第 8 条 · 义务](行为规范008.lean#L430) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L325) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 11 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1065) · [第 13 条 · 条件下的两项义务](条文补录602.lean#L365) · [第 14 条 · 制定编制主体](条文补录2201.lean#L1078) · [第 15 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 16 条 · 办事时间与组织方式的限定](条文补录36401.lean#L67) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L857) · [第 18 条 · 报告报送要求](条文补录2401.lean#L349) · [第 19 条 · 义务](行为规范008.lean#L434) · [第 20 条 · 周期办理](条文补录1202.lean#L156) · [第 21 条 · 义务](行为规范008.lean#L438) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L852) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 24 条 · 清单许可适用](条文补录2001.lean#L405) · [第 25 条 · 办理管理主体](条文补录2201.lean#L1091) · [第 26 条 · 日数余量](条文补录002.lean#L2232) · [27](内蒙古自治区行政执法监督条例.lean#L11) · [第 28 条 · 日数余量](条文补录002.lean#L2246) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 30 条 · 任一情形](条文补录002.lean#L2259) · [第 31 条 · 列举情形之一](条文补录302.lean#L249) · [第 32 条 · 列举情形之一](条文补录302.lean#L269) · [33](内蒙古自治区行政执法监督条例.lean#L28) · [第 34 条 · 任一情形](条文补录002.lean#L2274) · [第 35 条 · 期限余量](数值规则.lean#L1220) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L487) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 41 条 · 何时开始施行](条文补录14202.lean#L205) |
| [内蒙古自治区见义勇为人员奖励和保护条例](原文/内蒙古自治区见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 3 条 · 地域边界与适用事项比对](条文补录12901.lean#L41) · [第 4 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L96) · [第 5 条 · 职责分工事项](条文补录801.lean#L1616) · [第 6 条 · 任一情形](条文补录002.lean#L2291) · [第 7 条 · 主体许可行为](条文补录901.lean#L1455) · [第 8 条 · 条件许可行为](条文补录901.lean#L1468) · [9](内蒙古自治区见义勇为人员奖励和保护条例.lean#L11) · [第 10 条 · 条件许可行为](条文补录901.lean#L1481) · [第 11 条 · 可选办理方式](条文补录3101.lean#L866) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L536) · [13](内蒙古自治区见义勇为人员奖励和保护条例.lean#L40) · [第 14 条 · 义务](行为规范008.lean#L445) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 16 条 · 分句条件义务](条文补录602.lean#L378) · [第 17 条 · 分句条件义务](条文补录602.lean#L391) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 20 条 · 义务](行为规范008.lean#L449) · [第 21 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L117) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L1492) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L1716) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 27 条 · 何时开始施行](条文补录14202.lean#L219) |
| [内蒙古自治区规章设定罚款限额规定](原文/内蒙古自治区规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e) | 5 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L335) · [2](内蒙古自治区规章设定罚款限额规定.lean#L11) · [3](内蒙古自治区规章设定罚款限额规定.lean#L29) · [4](内蒙古自治区规章设定罚款限额规定.lean#L56) · [第 5 条 · 何时开始施行](条文补录14202.lean#L233) |
| [内蒙古自治区计量管理条例](原文/内蒙古自治区计量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L404) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L146) · [第 5 条 · 另有规定例外核对](条文补录8001.lean#L686) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L1332) · [第 8 条 · 明示并列义务同案核对](条文补录8801.lean#L43) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L1347) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L335) · [第 11 条 · 禁止行为](条文补录002.lean#L2308) · [第 12 条 · 条件义务](条文补录402.lean#L1081) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1500) · [14](内蒙古自治区计量管理条例.lean#L11) · [第 15 条 · 条件义务](条文补录402.lean#L1094) · [第 16 条 · 条件下的义务与禁止](条文补录602.lean#L404) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 18 条 · 分项义务](条文补录302.lean#L291) · [第 19 条 · 期限余量](数值规则.lean#L1234) · [第 20 条 · 普遍禁止](条文补录701.lean#L976) · [第 21 条 · 义务](行为规范008.lean#L456) · [第 22 条 · 协同原则与两端核对](条文补录14813.lean#L11) · [第 23 条 · 并列分句核对禁止与义务](条文补录16501.lean#L30) · [第 24 条 · 逐项职权核对](条文补录4301.lean#L300) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1508) · [26](内蒙古自治区计量管理条例.lean#L25) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L656) · [第 28 条 · 义务](行为规范008.lean#L460) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L1133) · [第 30 条 · 罚款上限](条文补录101.lean#L2035) · [第 31 条 · 条件许可行为](条文补录901.lean#L1494) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 33 条 · 何时开始施行](条文补录14202.lean#L247) |
| [内蒙古自治区边境管理条例](原文/内蒙古自治区边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L461) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L418) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L716) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L1362) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L298) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L316) · [第 7 条 · 整句前提与履行义务](条文补录27101.lean#L79) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L1169) · [第 9 条 · 加强工作](条文补录1701.lean#L558) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1665) · [第 11 条 · 义务](行为规范008.lean#L467) · [第 12 条 · 义务](行为规范008.lean#L471) · [第 13 条 · 条件下的义务与禁止](条文补录602.lean#L417) · [第 14 条 · 两项禁止](条文补录602.lean#L430) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L1377) · [第 16 条 · 条件义务](条文补录402.lean#L1107) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 18 条 · 条件义务](条文补录402.lean#L1120) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L1392) · [第 22 条 · 条件义务](条文补录402.lean#L1133) · [第 23 条 · 须事先取得批准](条文补录1301.lean#L1534) · [第 24 条 · 义务](行为规范008.lean#L475) · [第 25 条 · 须事先取得批准](条文补录1301.lean#L1547) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [27](内蒙古自治区边境管理条例.lean#L11) · [第 28 条 · 义务](行为规范008.lean#L479) · [第 29 条 · 条件下的义务与禁止](条文补录602.lean#L443) · [第 30 条 · 禁止](行为规范008.lean#L483) · [第 31 条 · 阶段义务](条文补录501.lean#L1120) · [第 32 条 · 条件义务](条文补录402.lean#L1146) · [第 33 条 · 禁止](行为规范008.lean#L487) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L1152) · [第 35 条 · 罚款区间](数值规则.lean#L1248) · [第 36 条 · 罚款区间](条文补录002.lean#L2326) · [37](内蒙古自治区边境管理条例.lean#L27) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1781) · [第 39 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 40 条 · 何时开始施行](条文补录002.lean#L2342) |
| [内蒙古自治区道路运输条例](原文/内蒙古自治区道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24) | 41 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L352) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 3 条 · 直接负责事项](条文补录801.lean#L1631) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 5 条 · 义务](行为规范008.lean#L494) · [第 6 条 · 义务](行为规范008.lean#L498) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 10 条 · 普遍禁止](条文补录701.lean#L989) · [11](内蒙古自治区道路运输条例.lean#L11) · [第 12 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L164) · [第 13 条 · 禁止](行为规范008.lean#L502) · [14](内蒙古自治区道路运输条例.lean#L29) · [第 15 条 · 义务与禁止](条文补录602.lean#L456) · [第 16 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L48) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L1407) · [第 18 条 · 规划方案核对](条文补录1401.lean#L1001) · [第 19 条 · 条件义务](条文补录402.lean#L1159) · [第 20 条 · 义务](行为规范008.lean#L506) · [第 21 条 · 义务](行为规范008.lean#L510) · [第 22 条 · 期限余量](数值规则.lean#L1264) · [第 23 条 · 义务](行为规范008.lean#L514) · [第 24 条 · 义务](行为规范008.lean#L518) · [第 25 条 · 义务](行为规范008.lean#L522) · [第 26 条 · 条件义务](条文补录402.lean#L1172) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L204) · [第 28 条 · 义务](行为规范008.lean#L526) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1182) · [第 30 条 · 义务](行为规范008.lean#L530) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L469) · [第 32 条 · 日数余量](条文补录002.lean#L2355) · [第 33 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 34 条 · 任一情形](条文补录002.lean#L2370) · [第 35 条 · 责令事项核对](条文补录2601.lean#L236) · [第 36 条 · 罚款区间](条文补录002.lean#L2385) · [第 37 条 · 罚款区间](条文补录002.lean#L2398) · [第 38 条 · 罚款区间](条文补录002.lean#L2411) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L250) · [第 40 条 · 本法规术语与完整定义的双向比对](条文补录14807.lean#L30) · [第 41 条 · 何时开始施行](条文补录14202.lean#L264) |
| [内蒙古自治区邮政条例](原文/内蒙古自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L432) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 4 条 · 直接负责事项](条文补录801.lean#L1646) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L1057) · [第 6 条 · 加强工作](条文补录1701.lean#L571) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 8 条 · 义务](行为规范008.lean#L537) · [第 9 条 · 义务](行为规范008.lean#L541) · [第 10 条 · 依规办理核对](条文补录3801.lean#L446) · [第 11 条 · 义务](行为规范008.lean#L545) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L565) · [第 14 条 · 条件许可行为](条文补录901.lean#L1507) · [第 15 条 · 列明单位的具体履职事项](条文补录23601.lean#L54) · [第 16 条 · 条件义务](条文补录402.lean#L1185) · [第 17 条 · 义务](行为规范008.lean#L549) · [第 18 条 · 提前量](条文补录101.lean#L2050) · [第 19 条 · 日数余量](条文补录002.lean#L2424) · [第 20 条 · 义务](行为规范008.lean#L553) · [第 21 条 · 义务](行为规范008.lean#L557) · [第 22 条 · 义务](行为规范008.lean#L561) · [第 23 条 · 期限余量](数值规则.lean#L1278) · [第 24 条 · 及时办理](条文补录1202.lean#L169) · [第 25 条 · 义务](行为规范008.lean#L565) · [第 26 条 · 禁止行为](条文补录002.lean#L2439) · [第 27 条 · 义务](行为规范008.lean#L569) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L482) · [第 29 条 · 分句条件义务](条文补录602.lean#L495) · [第 30 条 · 并列义务](条文补录402.lean#L1198) · [第 31 条 · 任一情形](条文补录002.lean#L2459) · [第 32 条 · 社会公开](条文补录1202.lean#L182) · [33](内蒙古自治区邮政条例.lean#L11) · [第 34 条 · 标准规范核对](条文补录1401.lean#L1014) · [第 35 条 · 提前量](条文补录101.lean#L2061) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 37 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 38 条 · 行为限制对象与共同例外](条文补录27201.lean#L240) · [第 39 条 · 义务](行为规范008.lean#L573) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 41 条 · 义务](行为规范008.lean#L577) · [第 42 条 · 两项禁止](条文补录602.lean#L508) · [43](内蒙古自治区邮政条例.lean#L26) · [第 44 条 · 禁止行为](条文补录002.lean#L2475) · [第 45 条 · 义务](行为规范008.lean#L581) · [第 46 条 · 义务](行为规范008.lean#L585) · [第 47 条 · 义务](行为规范008.lean#L589) · [第 48 条 · 数量下限](条文补录101.lean#L2072) · [第 49 条 · 义务](行为规范008.lean#L593) · [第 50 条 · 义务](行为规范008.lean#L597) · [第 51 条 · 罚款区间](条文补录002.lean#L2496) · [第 52 条 · 罚款区间](条文补录002.lean#L2509) · [第 53 条 · 任一情形](条文补录002.lean#L2522) · [第 54 条 · 责令事项核对](条文补录2601.lean#L250) · [第 55 条 · 罚款上限](条文补录101.lean#L2084) · [第 56 条 · 罚款区间](条文补录002.lean#L2538) · [第 57 条 · 列举行为行政处分核对](条文补录3401.lean#L264) · [第 58 条 · 何时开始施行](条文补录14202.lean#L278) |
| [内蒙古自治区防沙治沙条例](原文/内蒙古自治区防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579) | 59 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1167) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 4 条 · 清单义务适用](条文补录2001.lean#L419) · [第 5 条 · 义务](行为规范002.lean#L532) · [第 6 条 · 直接负责事项](条文补录801.lean#L1676) · [第 7 条 · 沙化土地治理义务](条文补录40203.lean#L7) · [第 8 条 · 义务](行为规范002.lean#L536) · [第 9 条 · 义务](行为规范002.lean#L540) · [第 10 条 · 规划方案核对](条文补录1401.lean#L1040) · [第 11 条 · 义务](行为规范002.lean#L544) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 13 条 · 征求职责核对](条文补录2801.lean#L1118) · [第 14 条 · 加强工作](条文补录1701.lean#L584) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L521) · [16](内蒙古自治区防沙治沙条例.lean#L11) · [第 17 条 · 义务](行为规范002.lean#L548) · [第 18 条 · 义务](行为规范002.lean#L552) · [第 19 条 · 义务](行为规范002.lean#L556) · [第 20 条 · 义务](行为规范002.lean#L560) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L1118) · [第 22 条 · 加强工作](条文补录1701.lean#L597) · [第 23 条 · 义务](行为规范002.lean#L564) · [第 24 条 · 义务](行为规范002.lean#L568) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 26 条 · 条件义务](条文补录402.lean#L1211) · [第 27 条 · 义务](行为规范002.lean#L572) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L595) · [第 29 条 · 并列行为核对](条文补录2301.lean#L922) · [第 30 条 · 义务](行为规范002.lean#L576) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L997) · [第 32 条 · 义务](行为规范002.lean#L580) · [第 33 条 · 义务](行为规范002.lean#L584) · [第 34 条 · 义务](行为规范002.lean#L588) · [第 35 条 · 义务](行为规范002.lean#L592) · [第 36 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 37 条 · 条件许可行为](条文补录901.lean#L1520) · [第 38 条 · 规定要求核对](条文补录1401.lean#L1053) · [第 39 条 · 阶段义务](条文补录501.lean#L1133) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L551) · [第 41 条 · 政策表述与资格](条文补录1901.lean#L1693) · [第 42 条 · 义务](行为规范002.lean#L596) · [第 43 条 · 义务](行为规范002.lean#L600) · [第 44 条 · 义务](行为规范002.lean#L604) · [第 45 条 · 义务](行为规范002.lean#L608) · [第 46 条 · 义务](行为规范002.lean#L612) · [47](内蒙古自治区防沙治沙条例.lean#L32) · [第 48 条 · 地方治理明确措施的记录](条文补录21101.lean#L1076) · [第 49 条 · 义务](行为规范002.lean#L616) · [第 50 条 · 义务](行为规范002.lean#L620) · [第 51 条 · 义务](行为规范002.lean#L624) · [第 52 条 · 依法履行事项核对](条文补录5501.lean#L166) · [第 53 条 · 加强工作](条文补录1701.lean#L610) · [第 54 条 · 义务](行为规范002.lean#L628) · [第 55 条 · 义务](行为规范002.lean#L632) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L1684) · [第 57 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L130) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 59 条 · 何时开始施行](条文补录14202.lean#L292) |
| [内蒙古自治区防震减灾条例](原文/内蒙古自治区防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6) | 61 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L369) · [第 2 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L391) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L101) · [第 4 条 · 义务](行为规范008.lean#L627) · [第 5 条 · 机关承办候选逐项核对](条文补录6601.lean#L250) · [第 6 条 · 义务](行为规范008.lean#L631) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L792) · [第 8 条 · 义务](行为规范008.lean#L635) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 10 条 · 标准规范核对](条文补录1401.lean#L1066) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L117) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 13 条 · 办理管理主体](条文补录2201.lean#L1104) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L610) · [第 15 条 · 义务](行为规范008.lean#L639) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L1131) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L796) · [第 19 条 · 义务](行为规范008.lean#L643) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L1516) · [第 21 条 · 可选办理方式](条文补录3101.lean#L880) · [22](内蒙古自治区防震减灾条例.lean#L11) · [第 23 条 · 义务](行为规范008.lean#L647) · [第 24 条 · 义务](行为规范008.lean#L651) · [第 25 条 · 协同原则与两端核对](条文补录7701.lean#L116) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L340) · [第 27 条 · 首项核对办理要求](条文补录17501.lean#L201) · [第 28 条 · 义务](行为规范008.lean#L655) · [29](内蒙古自治区防震减灾条例.lean#L26) · [第 30 条 · 依指定依据办理](条文补录1202.lean#L195) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 32 条 · 义务](行为规范008.lean#L659) · [第 33 条 · 义务](行为规范008.lean#L663) · [第 34 条 · 义务](行为规范008.lean#L667) · [第 35 条 · 周期办理](条文补录1202.lean#L208) · [第 36 条 · 义务](行为规范008.lean#L671) · [第 37 条 · 义务](行为规范008.lean#L675) · [第 38 条 · 事后履责分支核对](条文补录3701.lean#L810) · [第 39 条 · 条件下的两项义务](条文补录602.lean#L534) · [第 40 条 · 立即办理](条文补录1202.lean#L221) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 42 条 · 阶段义务](条文补录501.lean#L1146) · [第 43 条 · 阶段义务](条文补录501.lean#L1159) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 45 条 · 义务](行为规范008.lean#L679) · [第 46 条 · 分句条件义务](条文补录602.lean#L547) · [第 47 条 · 组织职责核对](条文补录2801.lean#L1131) · [第 48 条 · 义务](行为规范008.lean#L683) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 51 条 · 明示义务主体与共同条件](条文补录27201.lean#L261) · [第 52 条 · 义务](行为规范008.lean#L687) · [第 53 条 · 义务](行为规范008.lean#L691) · [第 54 条 · 适用语境与行使权利](条文补录13801.lean#L1014) · [第 55 条 · 履职行为处分核对](条文补录3401.lean#L278) · [第 56 条 · 罚款区间](条文补录003.lean#L14) · [第 57 条 · 罚款区间](条文补录003.lean#L30) · [第 58 条 · 罚款区间](数值规则.lean#L1304) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 60 条 · 处分对象与直接责任核对](条文补录8701.lean#L123) · [第 61 条 · 何时开始施行](条文补录14202.lean#L306) |
| [内蒙古自治区非物质文化遗产保护条例](原文/内蒙古自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L1182) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L731) · [第 5 条 · 义务](行为规范008.lean#L698) · [第 6 条 · 直接负责事项](条文补录801.lean#L1691) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1454) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L1422) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L161) · [第 11 条 · 全部条件](条文补录003.lean#L43) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L824) · [第 13 条 · 主体许可行为](条文补录901.lean#L1533) · [第 14 条 · 过半数](条文补录101.lean#L2095) · [第 15 条 · 义务](行为规范008.lean#L702) · [第 16 条 · 期限余量](数值规则.lean#L1317) · [第 17 条 · 义务](行为规范008.lean#L706) · [第 18 条 · 条件义务](条文补录402.lean#L1224) · [第 19 条 · 全部条件](条文补录003.lean#L61) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L316) · [第 21 条 · 分项义务](条文补录302.lean#L390) · [第 22 条 · 义务](行为规范008.lean#L710) · [第 23 条 · 按参照援引核对办理](条文补录9401.lean#L259) · [第 24 条 · 条件义务](条文补录402.lean#L1237) · [第 25 条 · 全部条件](条文补录003.lean#L80) · [第 26 条 · 逐项权利核对](条文补录4301.lean#L332) · [第 27 条 · 分项义务](条文补录302.lean#L410) · [第 28 条 · 条件许可行为](条文补录901.lean#L1546) · [第 29 条 · 按项核对政策支持](条文补录9301.lean#L352) · [第 30 条 · 义务](行为规范008.lean#L714) · [第 31 条 · 主体许可行为](条文补录901.lean#L1559) · [32](内蒙古自治区非物质文化遗产保护条例.lean#L11) · [第 33 条 · 义务](行为规范008.lean#L718) · [第 34 条 · 日数余量](条文补录003.lean#L96) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L1532) · [第 36 条 · 及时办理](条文补录1202.lean#L234) · [第 37 条 · 义务](行为规范008.lean#L722) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L894) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 40 条 · 义务](行为规范008.lean#L726) · [第 41 条 · 义务](行为规范008.lean#L730) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L1548) · [第 44 条 · 义务](行为规范008.lean#L734) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1735) · [46](内蒙古自治区非物质文化遗产保护条例.lean#L28) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 48 条 · 鼓励与支持事项](条文补录1501.lean#L1468) · [第 49 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L7) · [第 50 条 · 鼓励与支持事项](条文补录1501.lean#L1482) · [第 51 条 · 办理程度核对](条文补录2501.lean#L1144) · [第 52 条 · 义务](行为规范008.lean#L738) · [第 53 条 · 分句条件禁止](条文补录602.lean#L560) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L1157) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 56 条 · 义务](行为规范008.lean#L742) · [第 57 条 · 义务](行为规范008.lean#L746) · [第 58 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 59 条 · 责令事项核对](条文补录2601.lean#L264) · [第 60 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 61 条 · 列举行为处分核对](条文补录3401.lean#L292) · [第 62 条 · 何时开始施行](条文补录14202.lean#L320) |
| [内蒙古自治区革命文物保护利用条例](原文/内蒙古自治区革命文物保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1197) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 4 条 · 行政区域与归属范围](条文补录31601.lean#L134) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 9 条 · 义务](行为规范008.lean#L753) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L673) · [第 11 条 · 义务](行为规范008.lean#L757) · [第 12 条 · 义务](行为规范008.lean#L761) · [第 13 条 · 组织及个人监督权核对](条文补录4001.lean#L176) · [第 14 条 · 可选行为逐份记录核对](条文补录9101.lean#L552) · [第 15 条 · 义务](行为规范008.lean#L765) · [第 16 条 · 义务](行为规范008.lean#L769) · [第 17 条 · 义务](行为规范008.lean#L773) · [第 18 条 · 条件下的两项义务](条文补录602.lean#L573) · [第 19 条 · 义务](行为规范008.lean#L777) · [第 20 条 · 条件义务](条文补录402.lean#L1250) · [第 21 条 · 协同原则与两端核对](条文补录7701.lean#L131) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [23](内蒙古自治区革命文物保护利用条例.lean#L11) · [第 24 条 · 分项义务](条文补录302.lean#L429) · [第 25 条 · 条件义务](条文补录402.lean#L1263) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L838) · [第 27 条 · 并列原则分项复核](条文补录5901.lean#L746) · [第 28 条 · 明确事项核对](条文补录3001.lean#L194) · [第 29 条 · 禁止行为](条文补录003.lean#L110) · [第 30 条 · 会同分工核对](条文补录4401.lean#L76) · [第 31 条 · 标准规范核对](条文补录1401.lean#L1079) · [32](内蒙古自治区革命文物保护利用条例.lean#L39) · [第 33 条 · 依指定依据办理](条文补录1202.lean#L247) · [第 34 条 · 标准规范核对](条文补录1401.lean#L1092) · [第 35 条 · 义务](行为规范008.lean#L781) · [第 36 条 · 数量上限](条文补录101.lean#L2111) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L1510) · [第 38 条 · 义务](行为规范008.lean#L785) · [第 39 条 · 义务](行为规范008.lean#L789) · [第 40 条 · 义务](行为规范008.lean#L793) · [第 41 条 · 组织职责核对](条文补录2801.lean#L1144) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L1564) · [第 43 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L805) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L1171) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L529) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L543) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L13) · [第 50 条 · 何时开始施行](条文补录14202.lean#L334) |
| [内蒙古自治区预算审查监督条例](原文/内蒙古自治区预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L479) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L761) · [第 4 条 · 并列三项任务](条文补录1101.lean#L1469) · [第 5 条 · 义务](行为规范002.lean#L639) · [第 6 条 · 完整前件与指定办理分支](条文补录13201.lean#L147) · [7](内蒙古自治区预算审查监督条例.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L690) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L1339) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 11 条 · 分句条件义务](条文补录602.lean#L586) · [第 12 条 · 义务](行为规范002.lean#L643) · [第 13 条 · 义务](行为规范002.lean#L647) · [第 14 条 · 义务](行为规范002.lean#L651) · [第 15 条 · 期间履责分支核对](条文补录3701.lean#L852) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 17 条 · 义务](行为规范002.lean#L655) · [第 18 条 · 清单义务适用](条文补录2001.lean#L433) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 20 条 · 清单义务适用](条文补录2001.lean#L447) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L348) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L364) · [第 23 条 · 条件许可行为](条文补录901.lean#L1572) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L908) · [第 25 条 · 按项核对审议与决定事项](条文补录9301.lean#L369) · [第 26 条 · 组织职责核对](条文补录2801.lean#L1170) · [第 27 条 · 阶段义务](条文补录501.lean#L1172) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L922) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 30 条 · 事前履责分支核对](条文补录3701.lean#L880) · [第 31 条 · 周期办理](条文补录1202.lean#L260) · [第 32 条 · 义务](行为规范002.lean#L659) · [第 33 条 · 说明与告知内容核对](条文补录3001.lean#L207) · [第 34 条 · 义务](行为规范002.lean#L663) · [第 35 条 · 按项核对审议与决定事项](条文补录9301.lean#L386) · [36](内蒙古自治区预算审查监督条例.lean#L27) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 38 条 · 条件许可行为](条文补录901.lean#L1585) · [第 39 条 · 清单义务适用](条文补录2001.lean#L461) · [第 40 条 · 义务](行为规范002.lean#L667) · [第 41 条 · 对字限定与同案行为核对](条文补录8101.lean#L566) · [第 42 条 · 义务](行为规范002.lean#L671) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L716) · [第 44 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L692) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 46 条 · 何时开始施行](条文补录14202.lean#L348) |
| [内蒙古自治区预算绩效管理条例](原文/内蒙古自治区预算绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1212) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L1031) · [第 4 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1208) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L355) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L370) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L199) · [第 9 条 · 主体许可行为](条文补录901.lean#L1598) · [第 10 条 · 义务](行为规范008.lean#L800) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L818) · [第 12 条 · 依指定依据办理](条文补录1202.lean#L273) · [13](内蒙古自治区预算绩效管理条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L1185) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L625) · [第 16 条 · 义务](行为规范008.lean#L804) · [第 17 条 · 阶段义务](条文补录501.lean#L1198) · [第 18 条 · 阶段禁止](条文补录501.lean#L1211) · [第 19 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L163) · [第 20 条 · 明示义务主体与共同条件](条文补录27201.lean#L282) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L113) · [第 22 条 · 义务](行为规范008.lean#L808) · [23](内蒙古自治区预算绩效管理条例.lean#L30) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 25 条 · 义务](行为规范008.lean#L812) · [第 26 条 · 主体许可行为](条文补录901.lean#L1611) · [第 27 条 · 义务](行为规范008.lean#L816) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L1528) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 30 条 · 及时办理](条文补录1202.lean#L286) · [第 31 条 · 义务](行为规范008.lean#L820) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 33 条 · 各级职责](条文补录701.lean#L1002) · [第 34 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 35 条 · 义务](行为规范008.lean#L824) · [第 36 条 · 义务](行为规范008.lean#L828) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L581) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 40 条 · 直接负责事项](条文补录801.lean#L1706) · [第 41 条 · 义务](行为规范008.lean#L832) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L1190) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L39) · [第 44 条 · 何时开始施行](条文补录003.lean#L133) |
| [内蒙古自治区预防和查处窃电行为条例](原文/内蒙古自治区预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L497) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 3 条 · 义务](行为规范008.lean#L839) · [第 4 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L407) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L1546) · [6](内蒙古自治区预防和查处窃电行为条例.lean#L11) · [第 7 条 · 数量下限](条文补录101.lean#L2125) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L1170) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L936) · [第 10 条 · 数量下限](条文补录101.lean#L2138) · [第 11 条 · 加强工作](条文补录1701.lean#L623) · [12](内蒙古自治区预防和查处窃电行为条例.lean#L29) · [第 13 条 · 分项义务](条文补录302.lean#L452) · [第 14 条 · 任一情形](条文补录003.lean#L146) · [第 15 条 · 条件许可行为](条文补录901.lean#L1624) · [第 16 条 · 列举情形之一](条文补录302.lean#L472) · [第 17 条 · 日数余量](条文补录003.lean#L162) · [第 18 条 · 数量上限](条文补录102.lean#L13) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L234) · [第 20 条 · 罚款区间](数值规则.lean#L1330) · [第 21 条 · 刑事责任分支](条文补录1002.lean#L52) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L894) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 24 条 · 分句条件义务](条文补录602.lean#L599) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L139) · [第 26 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 27 条 · 何时开始施行](条文补录14202.lean#L362) |
| [内蒙古自治区额济纳胡杨林保护条例](原文/内蒙古自治区额济纳胡杨林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L154) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L776) · [第 4 条 · 直接负责事项](条文补录801.lean#L1721) · [第 5 条 · 并列义务](条文补录402.lean#L1276) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 7 条 · 义务](行为规范008.lean#L846) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L132) · [第 11 条 · 义务](行为规范008.lean#L850) · [第 12 条 · 义务](行为规范008.lean#L854) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L1183) · [第 15 条 · 规划方案核对](条文补录1401.lean#L1105) · [第 16 条 · 条件下的两项义务](条文补录602.lean#L612) · [第 17 条 · 义务](行为规范008.lean#L858) · [第 18 条 · 义务](行为规范008.lean#L862) · [第 19 条 · 义务](行为规范008.lean#L866) · [第 20 条 · 义务](行为规范008.lean#L870) · [第 21 条 · 义务](行为规范008.lean#L874) · [第 22 条 · 义务](行为规范008.lean#L878) · [第 23 条 · 义务](行为规范008.lean#L882) · [第 24 条 · 义务](行为规范008.lean#L886) · [第 25 条 · 义务](行为规范008.lean#L890) · [第 26 条 · 义务](行为规范008.lean#L894) · [第 27 条 · 义务](行为规范008.lean#L898) · [第 28 条 · 禁止行为](条文补录003.lean#L178) · [第 29 条 · 义务](行为规范008.lean#L902) · [第 30 条 · 条件义务](条文补录402.lean#L1289) · [第 31 条 · 分句条件义务](条文补录602.lean#L625) · [第 32 条 · 规划方案核对](条文补录1401.lean#L1118) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L1196) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L640) · [第 35 条 · 义务](行为规范008.lean#L906) · [第 36 条 · 义务](行为规范008.lean#L910) · [第 37 条 · 义务](行为规范008.lean#L914) · [38](内蒙古自治区额济纳胡杨林保护条例.lean#L11) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L222) · [40](内蒙古自治区额济纳胡杨林保护条例.lean#L26) · [第 41 条 · 罚款区间](条文补录003.lean#L201) · [第 42 条 · 罚款区间](数值规则.lean#L1348) · [第 43 条 · 列举行为行政处分核对](条文补录3401.lean#L306) · [第 44 条 · 何时开始施行](条文补录14202.lean#L376) |
| [内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例](原文/内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L515) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L1227) · [第 3 条 · 制定编制主体](条文补录2201.lean#L1117) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 6 条 · 协助职责核对](条文补录2801.lean#L1183) · [第 7 条 · 直接负责事项](条文补录801.lean#L1736) · [第 8 条 · 义务](行为规范008.lean#L921) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L1510) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L1355) · [第 12 条 · 主体权利行使](条文补录901.lean#L1637) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [14](内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例.lean#L11) · [第 15 条 · 工作日数余量](条文补录003.lean#L214) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L1371) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 18 条 · 期限余量](数值规则.lean#L1361) · [第 19 条 · 任一情形](条文补录003.lean#L229) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L1564) · [第 21 条 · 在字限定与同案行为核对](条文补录8101.lean#L596) · [第 22 条 · 阶段义务](条文补录501.lean#L1224) · [第 23 条 · 全部条件](条文补录003.lean#L248) · [第 24 条 · 分项义务](条文补录302.lean#L493) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L1580) · [第 26 条 · 全部条件](条文补录003.lean#L265) · [第 27 条 · 分项义务](条文补录302.lean#L521) · [第 28 条 · 全部条件](条文补录003.lean#L282) · [第 29 条 · 数量下限](条文补录102.lean#L33) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 31 条 · 分项义务](条文补录302.lean#L547) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 33 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L96) · [第 34 条 · 分项义务](条文补录302.lean#L570) · [第 35 条 · 义务](行为规范008.lean#L925) · [第 36 条 · 义务](行为规范008.lean#L929) · [第 37 条 · 义务](行为规范008.lean#L933) · [第 38 条 · 逐项可选行为核对](条文补录7901.lean#L100) · [第 39 条 · 单独分句中的履行义务](条文补录16401.lean#L533) · [第 40 条 · 义务](行为规范008.lean#L937) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L1221) · [第 42 条 · 两项禁止](条文补录602.lean#L638) · [第 43 条 · 义务](行为规范008.lean#L941) · [第 44 条 · 罚款区间](条文补录003.lean#L298) · [第 45 条 · 罚款区间](条文补录003.lean#L312) · [第 46 条 · 罚款区间](条文补录003.lean#L325) · [第 47 条 · 罚款区间](条文补录003.lean#L338) · [第 48 条 · 限期指令核对](条文补录2601.lean#L278) · [第 49 条 · 限期指令核对](条文补录2601.lean#L292) · [第 50 条 · 罚款区间](条文补录003.lean#L351) · [第 51 条 · 罚款区间](条文补录003.lean#L365) · [第 52 条 · 罚款区间](条文补录003.lean#L379) · [53](内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例.lean#L34) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 56 条 · 何时开始施行](条文补录003.lean#L392) |
| [内蒙古自治区饮用水水源保护条例](原文/内蒙古自治区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L385) · [第 5 条 · 义务](行为规范008.lean#L948) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L1209) · [第 8 条 · 各级职责](条文补录701.lean#L1015) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L191) · [10](内蒙古自治区饮用水水源保护条例.lean#L11) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L371) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L908) · [第 14 条 · 义务](行为规范008.lean#L952) · [第 15 条 · 禁止行为](条文补录003.lean#L405) · [第 16 条 · 禁止行为](条文补录003.lean#L423) · [第 17 条 · 禁止行为](条文补录003.lean#L443) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L806) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L1196) · [第 21 条 · 并列依据核对](条文补录2301.lean#L936) · [第 22 条 · 义务](行为规范008.lean#L956) · [23](内蒙古自治区饮用水水源保护条例.lean#L27) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 25 条 · 义务](行为规范008.lean#L960) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L1222) · [第 27 条 · 义务](行为规范008.lean#L964) · [第 28 条 · 义务](行为规范008.lean#L968) · [第 29 条 · 义务](行为规范008.lean#L972) · [第 30 条 · 制定文件](条文补录1601.lean#L1234) · [第 31 条 · 义务](行为规范008.lean#L976) · [第 32 条 · 立即办理](条文补录1202.lean#L299) · [第 33 条 · 义务](行为规范008.lean#L980) · [第 34 条 · 分句条件义务](条文补录602.lean#L651) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L1209) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 37 条 · 何时开始施行](条文补录14202.lean#L390) |
| [内蒙古自治区高速公路条例](原文/内蒙古自治区高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L1242) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L1048) · [第 5 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 6 条 · 受保护事项及适用前提](条文补录23201.lean#L71) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 8 条 · 义务](行为规范008.lean#L987) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L655) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 11 条 · 并列义务](条文补录402.lean#L1302) · [第 12 条 · 义务](行为规范008.lean#L991) · [第 13 条 · 分句条件义务](条文补录602.lean#L664) · [第 14 条 · 并列义务](条文补录402.lean#L1315) · [第 15 条 · 条件义务](条文补录402.lean#L1328) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L1596) · [第 17 条 · 阶段义务](条文补录501.lean#L1237) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 19 条 · 义务](行为规范008.lean#L995) · [第 20 条 · 义务](行为规范008.lean#L999) · [第 21 条 · 提前量](条文补录102.lean#L51) · [22](内蒙古自治区高速公路条例.lean#L11) · [第 23 条 · 及时办理](条文补录1202.lean#L312) · [第 24 条 · 条件下的两项义务](条文补录602.lean#L677) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L670) · [第 27 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 29 条 · 条件禁止](条文补录402.lean#L1341) · [第 30 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L192) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 32 条 · 条件义务](条文补录402.lean#L1354) · [第 33 条 · 条件义务](条文补录402.lean#L1367) · [第 34 条 · 立即办理](条文补录1202.lean#L325) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L690) · [第 36 条 · 并列义务](条文补录402.lean#L1380) · [第 37 条 · 并列义务](条文补录402.lean#L1393) · [第 38 条 · 义务](行为规范008.lean#L1003) · [第 39 条 · 义务](行为规范008.lean#L1007) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L267) · [第 41 条 · 可选决策程序](条文补录3101.lean#L950) · [第 42 条 · 条件义务](条文补录402.lean#L1406) · [43](内蒙古自治区高速公路条例.lean#L27) · [第 44 条 · 义务](行为规范008.lean#L1011) · [第 45 条 · 条件义务](条文补录402.lean#L1419) · [第 46 条 · 禁止行为](条文补录003.lean#L458) · [第 47 条 · 禁止行为](条文补录003.lean#L479) · [第 48 条 · 义务](行为规范008.lean#L1015) · [第 49 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 50 条 · 停车时附加灯光义务的情形](条文补录44301.lean#L7) · [第 51 条 · 阶段义务](条文补录501.lean#L1250) · [第 52 条 · 分句条件义务](条文补录602.lean#L703) · [第 53 条 · 及时办理](条文补录1202.lean#L338) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L1228) · [第 55 条 · 罚款上限](条文补录102.lean#L63) · [第 56 条 · 罚款区间](条文补录003.lean#L498) · [第 57 条 · 任一情形](条文补录003.lean#L511) · [第 58 条 · 罚款区间](数值规则.lean#L1376) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 60 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 61 条 · 何时开始施行](条文补录14202.lean#L404) |
| [内蒙古自治区黑土地保护条例](原文/内蒙古自治区黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L533) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L1257) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L791) · [第 4 条 · 义务](行为规范009.lean#L12) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1521) · [第 6 条 · 职责分工事项](条文补录801.lean#L1751) · [第 7 条 · 义务](行为规范009.lean#L16) · [第 8 条 · 并列依据核对](条文补录2301.lean#L950) · [第 9 条 · 义务](行为规范009.lean#L20) · [第 10 条 · 义务](行为规范009.lean#L24) · [第 11 条 · 义务](行为规范009.lean#L28) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1612) · [第 13 条 · 依指定依据办理](条文补录1202.lean#L351) · [第 14 条 · 义务](行为规范009.lean#L32) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1703) · [第 16 条 · 义务](行为规范009.lean#L36) · [第 17 条 · 义务](行为规范009.lean#L40) · [第 18 条 · 义务](行为规范009.lean#L44) · [第 19 条 · 义务](行为规范009.lean#L48) · [第 20 条 · 义务](行为规范009.lean#L52) · [第 21 条 · 义务](行为规范009.lean#L56) · [第 22 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 23 条 · 义务](行为规范009.lean#L60) · [第 24 条 · 义务](行为规范009.lean#L64) · [第 25 条 · 义务](行为规范009.lean#L68) · [第 26 条 · 义务](行为规范009.lean#L72) · [27](内蒙古自治区黑土地保护条例.lean#L11) · [第 28 条 · 办理程度核对](条文补录2501.lean#L1235) · [第 29 条 · 会同办理](条文补录1202.lean#L364) · [第 30 条 · 义务](行为规范009.lean#L76) · [第 31 条 · 义务](行为规范009.lean#L80) · [第 32 条 · 义务](行为规范009.lean#L84) · [第 33 条 · 义务](行为规范009.lean#L88) · [第 34 条 · 义务](行为规范009.lean#L92) · [第 35 条 · 义务](行为规范009.lean#L96) · [第 36 条 · 义务](行为规范009.lean#L100) · [第 37 条 · 义务](行为规范009.lean#L104) · [第 38 条 · 条件义务](条文补录402.lean#L1432) · [第 39 条 · 义务](行为规范009.lean#L108) · [第 40 条 · 禁止行为](条文补录003.lean#L526) · [41](内蒙古自治区黑土地保护条例.lean#L28) · [第 42 条 · 制度运行与推行核对](条文补录7201.lean#L821) · [第 43 条 · 义务](行为规范009.lean#L112) · [第 44 条 · 可选申请及提议](条文补录3101.lean#L964) · [第 45 条 · 义务](行为规范009.lean#L116) · [第 46 条 · 义务](行为规范009.lean#L120) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L1247) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L1387) · [第 49 条 · 倍数罚款](条文补录102.lean#L74) · [第 50 条 · 罚款区间](数值规则.lean#L1389) · [第 51 条 · 罚款区间](条文补录003.lean#L548) · [第 52 条 · 处分对象与直接责任核对](条文补录8701.lean#L155) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 54 条 · 所引规范类别与依据范围](条文补录31701.lean#L174) · [第 55 条 · 何时开始施行](条文补录003.lean#L561) |
| [内蒙古自治区公共安全技术防范管理条例](原文/内蒙古自治区公共安全技术防范管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 3 条 · 条文明列的对象与对应事项](条文补录46402.lean#L24) · [第 4 条 · 义务](行为规范003.lean#L426) · [第 5 条 · 义务](行为规范003.lean#L430) · [第 6 条 · 直接负责事项](条文补录801.lean#L311) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 10 条 · 直接负责事项](条文补录801.lean#L326) · [第 11 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L24) · [第 12 条 · 普遍禁止](条文补录701.lean#L118) · [第 13 条 · 条件禁止](条文补录401.lean#L327) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 16 条 · 义务](行为规范003.lean#L434) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 18 条 · 并列三项任务](条文补录1101.lean#L143) · [第 19 条 · 禁止行为](条文补录001.lean#L673) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 21 条 · 数量下限](条文补录101.lean#L484) · [第 22 条 · 条件义务](条文补录401.lean#L340) · [第 23 条 · 罚款区间](条文补录001.lean#L692) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 25 条 · 罚款区间](条文补录001.lean#L705) · [第 26 条 · 罚款区间](数值规则.lean#L176) · [第 27 条 · 罚款区间](条文补录001.lean#L718) · [第 28 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 29 条 · 何时开始施行](条文补录14401.lean#L28) |
| [内蒙古自治区国防动员条例](原文/内蒙古自治区国防动员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e) | 46 | [第 1 条 · 所引规范类别与依据范围](条文补录32005.lean#L9) · [第 2 条 · 本法规的直接适用与参照](条文补录32601.lean#L22) · [第 3 条 · 义务](行为规范004.lean#L175) · [第 4 条 · 义务](行为规范004.lean#L179) · [第 5 条 · 义务](行为规范004.lean#L183) · [第 6 条 · 义务](行为规范004.lean#L187) · [第 7 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L9) · [第 8 条 · 义务](行为规范004.lean#L191) · [第 9 条 · 直接负责事项](条文补录801.lean#L581) · [第 10 条 · 分项义务](条文补录301.lean#L648) · [第 11 条 · 义务](行为规范004.lean#L195) · [第 12 条 · 条件义务](条文补录401.lean#L821) · [第 13 条 · 义务](行为规范004.lean#L199) · [第 14 条 · 义务](行为规范004.lean#L203) · [第 15 条 · 义务](行为规范004.lean#L207) · [第 16 条 · 直接负责事项](条文补录801.lean#L596) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 18 条 · 如实提供](条文补录1201.lean#L520) · [第 19 条 · 义务](行为规范004.lean#L211) · [第 20 条 · 义务](行为规范004.lean#L215) · [第 21 条 · 义务](行为规范004.lean#L219) · [第 22 条 · 条件义务](条文补录401.lean#L834) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 24 条 · 义务](行为规范004.lean#L223) · [第 25 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L27) · [第 26 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L58) · [第 27 条 · 同级机关与参照层级的匹配](条文补录32007.lean#L9) · [第 28 条 · 阶段义务](条文补录501.lean#L379) · [第 29 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L8) · [第 30 条 · 并列依据核对](条文补录2301.lean#L306) · [第 31 条 · 义务](行为规范004.lean#L227) · [第 32 条 · 分项核对（法定状态转换）](条文补录47101.lean#L7) · [第 33 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L45) · [第 34 条 · 阶段义务](条文补录501.lean#L392) · [第 35 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L63) · [第 36 条 · 及时办理](条文补录1201.lean#L533) · [第 37 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L81) · [第 38 条 · 加强工作](条文补录1701.lean#L155) · [第 39 条 · 义务](行为规范004.lean#L231) · [第 40 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L99) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 42 条 · 列举的两种以上主体身份](条文补录32002.lean#L8) · [第 43 条 · 罚款区间](数值规则.lean#L447) · [第 44 条 · 罚款区间](条文补录001.lean#L1492) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 46 条 · 何时开始施行](条文补录32003.lean#L14) |
| [内蒙古自治区实施《中华人民共和国人民防空法》办法](原文/内蒙古自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92) | 42 | [第 1 条 · 所引规范类别与依据范围](条文补录32005.lean#L24) · [第 2 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L29) · [第 3 条 · 协作与治理中的角色分配](条文补录34502.lean#L9) · [第 4 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L849) · [第 6 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L135) · [第 7 条 · 行政区域与归属范围](条文补录32001.lean#L26) · [第 8 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 9 条 · 义务](行为规范001.lean#L853) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L429) · [第 11 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L177) · [第 12 条 · 办事时间与组织方式的限定](条文补录36401.lean#L29) · [第 13 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L153) · [第 14 条 · 机关与事项之间明示的程序关系](条文补录34802.lean#L10) · [第 15 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 17 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L95) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 19 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L50) · [第 20 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L9) · [第 21 条 · 条件义务](条文补录401.lean#L1263) · [第 22 条 · 禁止](行为规范001.lean#L857) · [第 23 条 · 同一事项的多项并列要求](条文补录32011.lean#L8) · [第 24 条 · 地方程序中的时间与方式要求](条文补录32012.lean#L9) · [第 25 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L71) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 27 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L92) · [第 28 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L113) · [第 29 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 30 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L171) · [第 31 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L75) · [第 32 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 33 条 · 义务](行为规范001.lean#L861) · [第 34 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L194) · [第 35 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 36 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [第 37 条 · 所引规范类别与依据范围](条文补录32005.lean#L39) · [第 38 条 · 罚款上限](条文补录101.lean#L1096) · [第 39 条 · 罚款上限](条文补录101.lean#L1107) · [第 40 条 · 条件许可行为](条文补录901.lean#L649) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 42 条 · 何时开始施行](条文补录14201.lean#L856) |
| [内蒙古自治区实施《中华人民共和国反恐怖主义法》办法](原文/内蒙古自治区实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275) | 34 | [第 1 条 · 所引规范类别与依据范围](条文补录32005.lean#L54) · [第 2 条 · 行政区域与归属范围](条文补录32001.lean#L44) · [第 3 条 · 协作与治理中的角色分配](条文补录34502.lean#L26) · [第 4 条 · 义务](行为规范004.lean#L1008) · [第 5 条 · 义务](行为规范004.lean#L1012) · [第 6 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L25) · [第 7 条 · 同一事项的多项并列要求](条文补录32011.lean#L23) · [第 8 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L41) · [第 9 条 · 分项义务](条文补录301.lean#L1207) · [第 10 条 · 分项义务](条文补录301.lean#L1229) · [第 11 条 · 分项义务](条文补录301.lean#L1252) · [第 12 条 · 制度或文件的指定形成与实施阶段](条文补录32014.lean#L9) · [第 13 条 · 列举的两种以上主体身份](条文补录32002.lean#L38) · [第 14 条 · 义务](行为规范004.lean#L1016) · [第 15 条 · 义务](行为规范004.lean#L1020) · [第 16 条 · 所引规范类别与依据范围](条文补录32005.lean#L69) · [第 17 条 · 数量下限](条文补录101.lean#L1170) · [第 18 条 · 所引规范类别与依据范围](条文补录32005.lean#L84) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L144) · [第 20 条 · 条件禁止](条文补录401.lean#L1315) · [第 21 条 · 条文明列的对象与对应事项](条文补录46402.lean#L41) · [第 22 条 · 条件禁止](条文补录401.lean#L1328) · [第 23 条 · 条件禁止](条文补录401.lean#L1341) · [第 24 条 · 义务](行为规范004.lean#L1024) · [第 25 条 · 限定方式与履行义务](条文补录13801.lean#L130) · [第 26 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L57) · [第 27 条 · 义务](行为规范004.lean#L1028) · [第 28 条 · 条文明列的对象与对应事项](条文补录46402.lean#L58) · [第 29 条 · 地方分句中的行为和依据核对](条文补录32013.lean#L9) · [第 30 条 · 所引规范类别与依据范围](条文补录32005.lean#L99) · [第 31 条 · 罚款区间](条文补录001.lean#L2409) · [第 32 条 · 罚款区间](数值规则.lean#L612) · [第 33 条 · 明示责任条件和处理类别](条文补录32302.lean#L8) · [第 34 条 · 何时开始施行](条文补录001.lean#L2422) |
| [内蒙古自治区征兵工作条例](原文/内蒙古自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 协作与治理中的角色分配](条文补录34502.lean#L43) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 5 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 8 条 · 义务与禁止](条文补录601.lean#L1002) · [第 9 条 · 义务](行为规范005.lean#L898) · [第 10 条 · 义务](行为规范005.lean#L902) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 12 条 · 义务](行为规范005.lean#L906) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 14 条 · 条件授权分支核对](条文补录3701.lean#L586) · [第 15 条 · 组织实施主体](条文补录2201.lean#L701) · [第 16 条 · 办理程度核对](条文补录2501.lean#L650) · [第 17 条 · 分句条件义务](条文补录601.lean#L1015) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 19 条 · 条件禁止](条文补录401.lean#L1731) · [第 20 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L147) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1079) · [第 22 条 · 数量下限](条文补录101.lean#L1447) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 24 条 · 分工和事项分别核对](条文补录6801.lean#L205) · [第 25 条 · 适用语境与禁止行为](条文补录13801.lean#L487) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 27 条 · 行动时效性核对](条文补录2501.lean#L663) · [第 28 条 · 义务](行为规范005.lean#L910) · [第 29 条 · 义务](行为规范005.lean#L914) · [第 30 条 · 可选行为逐份记录核对](条文补录15007.lean#L12) · [第 31 条 · 义务](行为规范005.lean#L918) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L1289) · [第 33 条 · 两项禁止](条文补录601.lean#L1028) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L209) · [第 35 条 · 罚款区间](数值规则.lean#L807) · [第 36 条 · 罚款区间](条文补录002.lean#L685) · [第 37 条 · 罚款区间](条文补录002.lean#L699) · [第 38 条 · 罚款上限](条文补录101.lean#L1459) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 40 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 41 条 · 何时开始施行](条文补录002.lean#L713) |
| [内蒙古自治区禁毒条例](原文/内蒙古自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898) | 62 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L116) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 4 条 · 义务](行为规范007.lean#L783) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 6 条 · 义务](行为规范007.lean#L787) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 8 条 · 明确事项核对](条文补录3001.lean#L168) · [第 9 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 10 条 · 义务](行为规范007.lean#L791) · [第 11 条 · 义务](行为规范007.lean#L795) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L987) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L1275) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L431) · [第 15 条 · 在字限定与同案行为核对](条文补录8101.lean#L446) · [第 16 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 17 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 18 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 19 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L117) · [第 20 条 · 义务](行为规范007.lean#L799) · [第 21 条 · 义务](行为规范007.lean#L803) · [第 22 条 · 数量下限](条文补录101.lean#L1955) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L105) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 28 条 · 条件义务](条文补录402.lean#L925) · [第 29 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L124) · [第 30 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 31 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L93) · [第 32 条 · 义务](行为规范007.lean#L807) · [第 33 条 · 义务](行为规范007.lean#L811) · [第 34 条 · 义务](行为规范007.lean#L815) · [第 35 条 · 义务](行为规范007.lean#L819) · [第 36 条 · 完整引文语境下的选择办理](条文补录17801.lean#L371) · [第 37 条 · 明示义务主体与共同条件](条文补录27201.lean#L219) · [第 38 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 39 条 · 义务](行为规范007.lean#L823) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L337) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L209) · [第 42 条 · 分句条件义务](条文补录602.lean#L222) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 44 条 · 期限余量](数值规则.lean#L1150) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 46 条 · 义务](行为规范007.lean#L827) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 48 条 · 义务](行为规范007.lean#L831) · [第 49 条 · 义务](行为规范007.lean#L835) · [第 50 条 · 同一办理主体的机构身份与可选事项记录](条文补录17601.lean#L46) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 53 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L113) · [第 54 条 · 罚款区间](条文补录002.lean#L2001) · [第 55 条 · 罚款区间](条文补录002.lean#L2017) · [第 56 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L82) · [第 57 条 · 倍数罚款](条文补录101.lean#L1968) · [第 58 条 · 罚款区间](条文补录002.lean#L2030) · [第 59 条 · 罚款区间](条文补录002.lean#L2043) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1469) · [第 61 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 62 条 · 何时开始施行](条文补录14401.lean#L98) |
| [内蒙古自治区重要经济目标防护管理条例](原文/内蒙古自治区重要经济目标防护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f) | 25 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L159) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L207) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1027) · [第 5 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L76) · [第 6 条 · 义务](行为规范008.lean#L604) · [第 7 条 · 直接负责事项](条文补录801.lean#L1661) · [第 8 条 · 分项义务](条文补录302.lean#L310) · [第 9 条 · 分项义务](条文补录302.lean#L331) · [第 10 条 · 分项义务](条文补录302.lean#L349) · [第 11 条 · 分项义务](条文补录302.lean#L367) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L219) · [第 13 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L93) · [第 14 条 · 经指定机关办理的程序前提](条文补录29201.lean#L116) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L779) · [第 16 条 · 分项核对（紧急报告缺项）](条文补录46403.lean#L7) · [第 17 条 · 义务](行为规范008.lean#L608) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L580) · [第 19 条 · 禁止](行为规范008.lean#L612) · [第 20 条 · 义务](行为规范008.lean#L616) · [第 21 条 · 义务](行为规范008.lean#L620) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L701) · [第 23 条 · 罚款区间](数值规则.lean#L1291) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1794) · [第 25 条 · 何时开始施行](条文补录14401.lean#L112) |
| [内蒙古自治区人民代表大会常务委员会关于加强检察公益诉讼工作的决定](原文/内蒙古自治区人民代表大会常务委员会关于加强检察公益诉讼工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee98ef1477a54) | 待核 | [原文第 79 行](原文/内蒙古自治区人民代表大会常务委员会关于加强检察公益诉讼工作的决定.md?plain=1#L79) · [节选 · 行为要求](条文节选.lean#L8) |
| [内蒙古自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定](原文/内蒙古自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168e4f434bc0da9) | 待核 | [原文第 28 行](原文/内蒙古自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定.md?plain=1#L28) · [节选 · 原机关继续承担职责](条文节选.lean#L33) |
