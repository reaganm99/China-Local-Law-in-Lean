# 广西壮族自治区地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **214 件**。其中 206 件合计 **8,947 条**，8 件条数待核。已开始 24 件，含 252 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国—马来西亚钦州产业园区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090)

索引公布日 2017-07-28，施行日 2017-10-01。

> 第四十二条　产业园区承担国务院、自治区人民政府批准的先行先试任务。自治区及相关部门承担的创新试点工作，有利于产业园区发展的，优先在产业园区先行先试。
> 国务院、自治区人民政府未规定，但有利于促进产业结构优化升级，加快经济发展方式转变的创新业务与政策，可以在产业园区试行。
> 产业园区内企业可以自行确定创新业务的服务范围，但国家另有规定的除外。
> 激发市场主体活力，鼓励公民、法人和其他组织在产业园区积极开展创新业务。
> 公共服务与社会治理

[第 42 条 · 第二款的创新业务与政策试行 · 查看 Lean 形式化](中国—马来西亚钦州产业园区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的创新业务与政策试行。国务院及自治区人民政府均未规定，且创新业务与政策有利于促进产业结构优化升级和加快经济发展方式转变时，可以在园区试行。 -/
def parkPilotConditions (stateRule regionalRule upgradesIndustry speedsTransition : Bool) : Bool :=
  !stateRule && !regionalRule && upgradesIndustry && speedsTransition

theorem parkPilotBlockedByRegionalRules (stateRule upgradesIndustry speedsTransition : Bool) :
    parkPilotConditions stateRule true upgradesIndustry speedsTransition = false := by
  cases stateRule <;> rfl

example : parkPilotConditions false false true true = true := by decide
example : parkPilotConditions false false true false = false := by decide
```

</details>

> 第五十五条　在产业园区开放开发中改革创新、先行先试未达到预期效果甚至失败，但符合以下条件的，可以减轻或者免除有关人员的责任：
> （一）决策和实施程序符合规定的；
> （二）个人和所在单位未牟取非法利益的；
> （三）未与其他单位或者个人恶意串通，损害公共利益的。
> 法律、行政法规另有规定的，从其规定。

[第 55 条 · 改革创新及先行先试责任减免 · 查看 Lean 形式化](中国—马来西亚钦州产业园区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革创新及先行先试责任减免。未达预期效果时，可以在程序合规、个人及单位均未牟取非法利益、未恶意串通损害公共利益且无优先适用的法律或行政法规另行规定时考虑减免。 -/
def parkReliefConditions
    (outcomeFellShort procedureCompliant personalIllegalGain unitIllegalGain
      maliciousCollusionHarmingPublicInterest overridingRule : Bool) : Bool :=
  outcomeFellShort && procedureCompliant && !personalIllegalGain && !unitIllegalGain &&
    !maliciousCollusionHarmingPublicInterest && !overridingRule

theorem parkReliefBlockedByUnitGain
    (outcomeFellShort procedureCompliant personalIllegalGain collusion overridingRule : Bool) :
    parkReliefConditions outcomeFellShort procedureCompliant personalIllegalGain true
      collusion overridingRule = false := by
  cases outcomeFellShort <;> cases procedureCompliant <;> cases personalIllegalGain <;> rfl

example : parkReliefConditions true true false false false false = true := by decide
example : parkReliefConditions true true false false false true = false := by decide
```

</details>

### [中国（广西）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab)

索引公布日 2020-09-22，施行日 2020-09-22。

> 第二十二条　自贸试验区内登记设立的市场主体到自贸试验区协同发展区再投资或者开展业务的，可以享受自贸试验区优惠政策，其税收等收益可以由片区与投资地分享。国家另有规定的，从其规定。

[第 22 条 · 第一款 · 查看 Lean 形式化](中国（广西）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。区内登记主体赴协同发展区再投资或开展业务时可适用优惠政策，国家另有规定时依其规定。 -/
def zonePreference (registered reinvests operates nationalOverride : Bool) : Bool :=
  registered && (reinvests || operates) && !nationalOverride

theorem nationalRuleTakesPriority (registered reinvests operates : Bool) :
    zonePreference registered reinvests operates true = false := by
  simp [zonePreference]

example : zonePreference true false true false = true := by decide
example : zonePreference false true false false = false := by decide
```

</details>

> 第二十三条　自贸试验区内依法保障市场主体进入和退出的自由。市场主体调整在自贸试验区内的投资规模、生产结构或者撤资的，应当依法返还取得的超额财政支持和土地权益，各级各部门应当依法及时办理。对市场主体未能履行投资合同或者协议的，片区管理机构有权按照投资合同或者协议调整给予的优惠政策，收回已配置的资源要素。

[第 23 条 · 第一款第二句 · 查看 Lean 形式化](中国（广西）自由贸易试验区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二句。市场主体调整区内投资规模或生产结构，或撤资时，应依法返还所取得的超额财政支持和土地权益。 -/
def investmentReturnTrigger (changesScale changesStructure withdraws : Bool) : Bool :=
  changesScale || changesStructure || withdraws

theorem withdrawalTriggersReturn (changesScale changesStructure : Bool) :
    investmentReturnTrigger changesScale changesStructure true = true := by
  simp [investmentReturnTrigger]

example : investmentReturnTrigger false true false = true := by decide
example : investmentReturnTrigger false false false = false := by decide
```

</details>

### [广西壮族自治区人口和计划生育条例](https://www.gxrd.gov.cn/html/art191908.html)

2026年9月24日第五次修正。

> 第二十七条　依法办理结婚登记的夫妻，除享受国家规定的婚假以外，增加婚假十五天。
> 符合法律、法规规定生育子女的夫妻，女方怀孕期间，男方享受产前检查陪护假五天；分娩后，女方除享受国家规定的生育假期以外，一孩增加产假六十天，二孩增加产假七十天，三孩增加产假八十天，同时给予男方护理假二十五天；夫妻双方在子女零至三周岁期间，每年分别累计享受育儿假十天。
> 职工享受前两款规定的假期期间的工资、津贴、补贴和奖金，其工作单位不得扣减。
> 参加生育保险的，产假期间的生育津贴按照生育保险有关规定发放；未参加生育保险的，按照女职工产假前工资的标准由用人单位支付。
> 建立健全假期用工成本分担机制。

[第 27 条 · 第二款 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def additionalDays : Nat → Option Nat
  | 1 => some 60
  | 2 => some 70
  | 3 => some 80
  | _ => none

theorem atLeastSeventy (order : Nat) :
    (∃ days, additionalDays order = some days ∧ 70 ≤ days) ↔
      order = 2 ∨ order = 3 := by
  match order with
  | 0 | 1 | 2 | 3 | _ + 4 => simp [additionalDays]

example : additionalDays 2 = some 70 := by decide
example : additionalDays 4 = none := by decide
```

</details>

### [广西壮族自治区古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3)

索引公布日 2026-03-25，施行日 2026-03-25。

> 第三条　本条例所称古树，是指树龄在一百年以上的树木，不包括人工培育、以生产木材为主要目的的商品林中的树木。
> 本条例所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。

[第 3 条 · 古树与名木定义 · 查看 Lean 形式化](广西壮族自治区古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树与名木定义。古树须至少一百年，并排除人工培育且以生产木材为主要目的的商品林树木；名木按重要价值或纪念意义认定 -/
def isAncientTree (age : Nat) (artificiallyCultivated timberCommercialForest : Bool) : Bool :=
  decide (100 ≤ age) && !(artificiallyCultivated && timberCommercialForest)

def isNotableTree (historic cultural scientific scenic commemorative : Bool) : Bool :=
  historic || cultural || scientific || scenic || commemorative

theorem timberPlantationExcludedAtAnyAge (age : Nat) :
    isAncientTree age true true = false := by
  simp [isAncientTree]

example : isAncientTree 100 false true = true := by decide
example : isAncientTree 99 false false = false := by decide
example : isNotableTree false false false false true = true := by decide
example : isNotableTree false false false false false = false := by decide
```

</details>

> 第二十三条　县级以上人民政府古树名木主管部门应当按照下列规定对古树名木养护情况进行定期检查：
> （一）一级保护的古树和名木，至少每半年检查一次，其中，特级保护的古树，至少每三个月检查一次；
> （二）二级、三级保护的古树，至少每年检查一次。
> 在检查中发现古树名木生长有异常情况或者环境状况影响古树名木生长的，古树名木主管部门应当及时采取保护和救治措施，并将检查情况和采取措施处理过程记入古树名木图文档案。

[第 23 条 · 定期检查 · 查看 Lean 形式化](广西壮族自治区古树名木保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期检查。特级古树至少每三个月一次，一级古树和名木至少每半年一次，二级和三级古树至少每年一次 -/
inductive InspectionClass where
  | specialAncient | firstAncientOrNotable | secondOrThirdAncient

def inspectionIntervalLimit : InspectionClass → Nat
  | .specialAncient => 3
  | .firstAncientOrNotable => 6
  | .secondOrThirdAncient => 12

def intervalWithinLimit (category : InspectionClass) (months : Nat) : Bool :=
  decide (months ≤ inspectionIntervalLimit category)

theorem sixMonthsFailsSpecialGrade :
    intervalWithinLimit .firstAncientOrNotable 6 = true ∧
      intervalWithinLimit .specialAncient 6 = false := by decide

example : intervalWithinLimit .specialAncient 3 = true := by decide
example : intervalWithinLimit .firstAncientOrNotable 7 = false := by decide
example : intervalWithinLimit .secondOrThirdAncient 12 = true := by decide
example : intervalWithinLimit .secondOrThirdAncient 13 = false := by decide
```

</details>

### [广西壮族自治区司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2)

索引公布日 2016-09-29。

> 第十二条　公民具备下列条件之一的，可以申请《司法鉴定人执业证》：
> (一)具有与所申请从事的司法鉴定业务相关的高级专业技术职称；
> (二)具有与所申请从事的司法鉴定业务相关专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；
> (三)具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。
> 申请从事的司法鉴定业务，相关行业对执业资格有特别规定的，还应当符合行业规定。

[第 12 条 · 公民申请司法鉴定人执业证的条件 · 查看 Lean 形式化](广西壮族自治区司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民申请司法鉴定人执业证的条件。三种资格路径择一，存在行业特别规定时还须符合该规定；各资历输入均对应所申请业务。 -/
def article12Qualified (seniorTitle professionalQualification relevantDegree : Bool)
    (years : Nat) (strongSkills specialRequirement meetsSpecialRequirement : Bool) : Bool :=
  (seniorTitle ||
    ((professionalQualification || relevantDegree) && decide (5 ≤ years)) ||
    (decide (10 ≤ years) && strongSkills)) &&
  (!specialRequirement || meetsSpecialRequirement)

theorem special_requirement_is_mandatory (title qualification degree : Bool)
    (years : Nat) (skills : Bool) :
    article12Qualified title qualification degree years skills true false = false := by
  simp [article12Qualified]

example : article12Qualified false true false 5 false false false = true := by decide
example : article12Qualified false true false 4 true false false = false := by decide
example : article12Qualified false false false 10 true true true = true := by decide
example : article12Qualified true false false 0 false true false = false := by decide
```

</details>

> 第二十七条　司法鉴定的收费项目和标准，执行国家有关规定；国家没有规定标准的，执行本自治区规定。没有国家和自治区规定标准的，司法鉴定机构应当与委托人在签订司法鉴定委托书时协商一致。
> 本自治区司法鉴定业务的收费管理办法、收费项目和标准，由自治区人民政府价格主管部门会同同级司法行政部门制定。
> 司法鉴定机构应当在办公场所显著位置公示收费项目、收费标准、收费方式。

[第 27 条 · 司法鉴定收费标准的适用顺位 · 查看 Lean 形式化](广西壮族自治区司法鉴定管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法鉴定收费标准的适用顺位。先执行国家规定；没有国家规定标准时执行自治区标准；两者均无时，在签订委托书时协商一致。 -/
inductive Article27FeeBasis where
  | national | autonomousRegion | agreementAtSigning
  deriving DecidableEq

def article27FeeBasis (nationalStandard regionalStandard : Bool) : Article27FeeBasis :=
  if nationalStandard then .national
  else if regionalStandard then .autonomousRegion
  else .agreementAtSigning

theorem national_standard_takes_priority (regionalStandard : Bool) :
    article27FeeBasis true regionalStandard = .national := rfl

example : article27FeeBasis false true = .autonomousRegion := by decide
example : article27FeeBasis false false = .agreementAtSigning := by decide
example : article27FeeBasis true true ≠ .autonomousRegion := by decide
```

</details>

### [广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420)

索引公布日 2009-09-28，施行日 2009-11-01。

> 第九条　常委会听取和审议专项工作报告的年度计划在主任会议通过之日起五日内，由办事机构印发本级人大常委会组成人员和人大代表，以书面形式通知报告机关，并通过常委会公报、网站和其他新闻媒体向社会公布。

[第 9 条 · 年度计划通过后的印发、通知和公布 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划通过后的印发、通知和公布。主任会议通过后五日内，办事机构须印发给常委会组成人员和人大代表，以书面形式通知报告机关，并通过常委会公报、网站和其他新闻媒体公布。 -/
def annualPlanDissemination (daysSinceApproval : Nat)
    (officeActed membersReceived deputiesReceived writtenNotice gazette website otherMedia : Bool) : Bool :=
  decide (daysSinceApproval ≤ 5) && officeActed && membersReceived && deputiesReceived &&
    writtenNotice && gazette && website && otherMedia

theorem annualPlanRequiresWrittenNotice (days : Nat) :
    annualPlanDissemination days true true true false true true true = false := by
  simp [annualPlanDissemination]

example : annualPlanDissemination 5 true true true true true true true = true := by decide
example : annualPlanDissemination 6 true true true true true true true = false := by decide
example : annualPlanDissemination 4 true true true true true false true = false := by decide
```

</details>

> 第十四条　常委会召开全体会议听取"一府两院"的专项工作报告。
> 人民政府的专项工作报告由其负责人向本级人大常委会报告；专项工作报告内容仅涉及一个部门工作的，人民政府可以委托该部门主要负责人报告。
> 人民法院、人民检察院的专项工作报告，由院长、检察长向本级人大常委会报告；院长、检察长因故不能报告的，可以委托副院长、副检察长报告。

[第 14 条 · 常委会全体会议听取专项工作报告时的报告人员 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会全体会议听取专项工作报告时的报告人员。政府由其负责人报告，或在仅涉及一个部门时委托该部门主要负责人；法院和检察院由院长和检察长分别报告，因故不能报告时可分别委托对应副职。 -/
inductive ReportingBody where
  | government | court | procuratorate

inductive ReportingRole where
  | governmentLeader | departmentHead | courtPresident | courtVicePresident
  | chiefProcurator | deputyChiefProcurator

def eligibleReporter (body : ReportingBody) (role : ReportingRole)
    (delegated singleDepartment principalUnable : Bool) : Bool :=
  match body, role with
  | .government, .governmentLeader => true
  | .government, .departmentHead => delegated && singleDepartment
  | .court, .courtPresident => true
  | .court, .courtVicePresident => delegated && principalUnable
  | .procuratorate, .chiefProcurator => true
  | .procuratorate, .deputyChiefProcurator => delegated && principalUnable
  | _, _ => false

theorem courtDeputyRequiresDelegationAndAbsence (delegated principalUnable : Bool) :
    eligibleReporter .court .courtVicePresident delegated false principalUnable = true ↔
      delegated = true ∧ principalUnable = true := by simp [eligibleReporter]

example : eligibleReporter .government .departmentHead true true false = true := by decide
example : eligibleReporter .government .departmentHead true false false = false := by decide
example : eligibleReporter .procuratorate .deputyChiefProcurator true false true = true := by decide
example : eligibleReporter .court .courtVicePresident true false false = false := by decide
```

</details>

### [广西壮族自治区各级人民代表大会常务委员会执法检查条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第八条　年度执法检查计划在主任会议通过之日起五日内，由办事机构印发本级人大常委会组成人员和人民代表大会代表，以书面形式通知“一府一委两院”，并通过常委会公报、网站和其他新闻媒体向社会公布。
> 主任会议根据需要或者“一府一委两院”的建议，可以对年度执法检查计划作个别调整；作调整的，办事机构应当及时通知常委会组成人员、人大代表和有关机关。

[第 8 条 · 年度执法检查计划印发、通知与公布 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会执法检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度执法检查计划印发、通知与公布。主任会议通过后五日内，办事机构须印发给两类人员、书面通知一府一委两院，并通过条例列明渠道向社会公布。 -/
def annualPlanPublished (elapsedDays : Nat)
    (members delegates writtenNotice gazette website otherNewsMedia : Bool) : Prop :=
  elapsedDays ≤ 5 ∧ members = true ∧ delegates = true ∧ writtenNotice = true ∧
    gazette = true ∧ website = true ∧ otherNewsMedia = true

theorem annualPlanPublicationRequirements (elapsedDays : Nat)
    (members delegates writtenNotice gazette website otherNewsMedia : Bool)
    (published : annualPlanPublished elapsedDays members delegates writtenNotice gazette website otherNewsMedia) :
    elapsedDays ≤ 5 ∧ writtenNotice = true ∧ website = true :=
  ⟨published.1, published.2.2.2.1, published.2.2.2.2.2.1⟩

example : annualPlanPublished 5 true true true true true true := by
  unfold annualPlanPublished
  decide

example : ¬ annualPlanPublished 6 true true true true true true := by
  unfold annualPlanPublished
  decide

example : ¬ annualPlanPublished 5 true true false true true true := by
  unfold annualPlanPublished
  decide
```

</details>

> 第十七条　执法检查报告由执法检查组组长或者其委托的副组长向常委会会议报告。常委会会议审议执法检查报告时，“一府一委两院”应当派有关负责人员到会，听取意见，回答询问。
> 执法检查报告内容与本年度听取和审议专项工作报告内容关联的，应当将两个报告列入常委会同一次会议议题，先由有关机关报告专项工作情况，执法检查组再报告检查情况，常委会会议一并进行审议。

[第 17 条 · 相关报告的同次会议议程 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会执法检查条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关报告的同次会议议程。执法检查报告与本年度听取和审议的专项工作报告内容关联时，须同次会议审议，先报告专项工作，再报告检查情况。 -/
def linkedReportAgenda (related sameMeeting specialReportFirst reviewedTogether : Bool) : Prop :=
  related = true → sameMeeting = true ∧ specialReportFirst = true ∧ reviewedTogether = true

theorem linkedReportsRejectReversedOrder (sameMeeting reviewedTogether : Bool) :
    ¬ linkedReportAgenda true sameMeeting false reviewedTogether := by
  intro agenda
  cases (agenda rfl).2.1

example : linkedReportAgenda true true true true := by
  unfold linkedReportAgenda
  decide

example : ¬ linkedReportAgenda true false true true := by
  unfold linkedReportAgenda
  decide

example : linkedReportAgenda false false false false := by
  unfold linkedReportAgenda
  decide
```

</details>

### [广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十三条　规范性文件应当自公布之日起三十日内报送备案。
> 规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草或者修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
> 规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。

[第 13 条 · 报送期限、份数和公告 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报送期限、份数和公告。自公布之日起三十日内报送两份纸质材料，经平台报送电子文本，有公布公告的应同时报送公告。 -/
def filingSubmissionMeetsSelectedRequirements (elapsedDays paperCopies : Nat)
    (platformCopy hasAnnouncement sentAnnouncement : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && decide (paperCopies = 2) &&
    platformCopy && (!hasAnnouncement || sentAnnouncement)

theorem announcedDocumentRequiresNotice (days copies : Nat) (platformCopy : Bool) :
    filingSubmissionMeetsSelectedRequirements days copies platformCopy true false = false := by
  unfold filingSubmissionMeetsSelectedRequirements
  simp

example : filingSubmissionMeetsSelectedRequirements 30 2 true false false = true := by decide
example : filingSubmissionMeetsSelectedRequirements 31 2 true true true = false := by decide
```

</details>

> 第二十八条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
> （一）建议审查的理由不明确或者明显不成立；
> （二）此前对建议审查的同一事项进行过审查，已有审查结论；
> （三）建议审查的规范性文件相关规定已经修改、废止或者失效；
> （四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划；
> （五）其他不需启动审查程序的情形。
> 备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。

[第 28 条 · 可不启动审查的事由及决定通知期限 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可不启动审查的事由及决定通知期限。列举情形可不启动审查，其中制定机关同意修改或废止的，还须提出书面处理计划。作出不启动决定后应于十日内告知提起人并说明理由。 -/
def mayDeclineReview (unclearOrUnfounded previouslyConcluded noLongerInEffect
    agreesToChange writtenPlan otherGround : Bool) : Bool :=
  unclearOrUnfounded || previouslyConcluded || noLongerInEffect ||
    (agreesToChange && writtenPlan) || otherGround

def declineNoticeMeetsRequirements (elapsedDays : Nat) (notified explained : Bool) : Bool :=
  decide (elapsedDays ≤ 10) && notified && explained

theorem agreementAloneIsInsufficient : mayDeclineReview false false false true false false = false :=
  rfl

example : mayDeclineReview false false false true true false = true := rfl
example : mayDeclineReview false false false false true false = false := rfl
example : declineNoticeMeetsRequirements 10 true true = true := by decide
example : declineNoticeMeetsRequirements 11 true true = false := by decide
```

</details>

### [广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十条　人民代表大会常务委员应当发挥人大代表和常务委员会组成人员的作用，采取多种形式听取相关人大代表、常务委员会组成人员和社会公众的意见。对专业性技术性较强的重大事项，应当组织相关专家、智库、专业机构进行深入论证和评估。对存在重大意见分歧或者涉及利益关系重大调整的事项，应当召开听证会听取各方面意见。

[第 10 条 · 重大事项听证 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项听证。存在重大意见分歧或者涉及利益关系重大调整时，应召开听证会。 -/
def hearingRequired (majorDisagreement majorInterestAdjustment : Bool) : Bool :=
  majorDisagreement || majorInterestAdjustment

theorem eitherConditionRequiresHearing (majorDisagreement majorInterestAdjustment : Bool)
    (trigger : majorDisagreement = true ∨ majorInterestAdjustment = true) :
    hearingRequired majorDisagreement majorInterestAdjustment = true := by
  rcases trigger with h | h
  · simp [hearingRequired, h]
  · simp [hearingRequired, h]

example : hearingRequired false true = true := by decide
example : hearingRequired false false = false := by decide
```

</details>

> 第十一条　提请人民代表大会常务委员会讨论、决定的重大事项议案、报告，应当在常务委员会会议举行的三十日前报送常务委员会，因特殊情况需要临时报告的除外。

[第 11 条 · 重大事项议案或报告的报送期限 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案或报告的报送期限。一般至少提前三十日报送；特殊情况需要临时报告的除外。 -/
def submissionTimingMet (daysBefore : Nat) (specialTemporaryReport : Bool) : Bool :=
  decide (30 ≤ daysBefore) || specialTemporaryReport

theorem shortNoticeRequiresSpecialReport (daysBefore : Nat) (shortNotice : daysBefore < 30)
    (specialTemporaryReport : Bool) :
    submissionTimingMet daysBefore specialTemporaryReport = specialTemporaryReport := by
  simp [submissionTimingMet, Nat.not_le_of_gt shortNotice]

example : submissionTimingMet 30 false = true := by decide
example : submissionTimingMet 29 false = false := by decide
example : submissionTimingMet 0 true = true := by decide
```

</details>

### [广西壮族自治区合同格式条款监督管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第十四条　合同提供方对市场监督管理部门提出的修改意见函有异议的，应当自收到修改意见函之日起十个工作日内提出书面异议，并可以要求听证。
> 书面异议应当包括异议的理由和依据。要求听证的，应当说明理由。

[第 14 条 · 合同提供方收到修改意见函后提出异议 · 查看 Lean 形式化](广西壮族自治区合同格式条款监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合同提供方收到修改意见函后提出异议。有异议的，应在十个工作日内书面提出并列明理由和依据；要求听证的，还须说明请求听证的理由。 -/
def objectionMeetsRequirements
    (hasObjection written objectionReasons objectionBasis
      requestsHearing hearingReasons : Bool) (workingDays : Nat) : Prop :=
  hasObjection = true ∧ written = true ∧ workingDays ≤ 10 ∧
    objectionReasons = true ∧ objectionBasis = true ∧
    (requestsHearing = true → hearingReasons = true)

theorem objection_hearingRequiresReasons (d : Nat) :
    ¬ objectionMeetsRequirements true true true true true false d := by
  simp [objectionMeetsRequirements]

example : objectionMeetsRequirements true true true true false false 10 := by
  unfold objectionMeetsRequirements
  decide

example : ¬ objectionMeetsRequirements true true true true true true 11 := by
  unfold objectionMeetsRequirements
  decide
```

</details>

> 第三十一条　违反本条例第十三条、第十七条规定，合同提供方未在规定期间内按照修改意见函或者书面答复对合同格式条款进行修改并继续使用的，由市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。

[第 31 条 · 未按期修改并继续使用合同格式条款的责令改正及罚款 · 查看 Lean 形式化](广西壮族自治区合同格式条款监督管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未按期修改并继续使用合同格式条款的责令改正及罚款。违反第十三条或第十七条规定，未按期修改并继续使用的，责令限期改正；逾期不改正的，罚款一万元至五万元。 -/
def mustOrderCorrectionForContinuedUse
    (violatesArticle13Or17 missedRequiredRevision continuedUse : Bool) : Prop :=
  violatesArticle13Or17 = true ∧ missedRequiredRevision = true ∧ continuedUse = true

def continuedUseFinePermitted
    (violatesArticle13Or17 missedRequiredRevision continuedUse
      correctionDeadlineMissed : Bool) (yuan : Nat) : Prop :=
  mustOrderCorrectionForContinuedUse violatesArticle13Or17 missedRequiredRevision continuedUse ∧
    correctionDeadlineMissed = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000

theorem continuedUseFine_range (yuan : Nat) :
    continuedUseFinePermitted true true true true yuan ↔ 10000 ≤ yuan ∧ yuan ≤ 50000 := by
  simp [continuedUseFinePermitted, mustOrderCorrectionForContinuedUse]

example : continuedUseFinePermitted true true true true 50000 := by
  unfold continuedUseFinePermitted mustOrderCorrectionForContinuedUse
  decide

example : ¬ continuedUseFinePermitted true true true false 10000 := by
  unfold continuedUseFinePermitted mustOrderCorrectionForContinuedUse
  decide
```

</details>

### [广西壮族自治区固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417)

索引公布日 2022-05-13，施行日 2022-07-01。

> 第二十六条　县级人民政府环境卫生主管部门应当公布大件废弃家具收集、运输单位的名单和联系电话。
> 乡镇人民政府、街道办事处根据当地实际设立沙发、衣柜、床等大件废弃家具存放、中转或者分拣场所。
> 单位和个人丢弃沙发、衣柜、床等大件废弃家具应当投放在指定的地点或者交由收集、运输单位处理。

[第 26 条 · 第三款，单位和个人丢弃大件废弃家具 · 查看 Lean 形式化](广西壮族自治区固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款，单位和个人丢弃大件废弃家具。可投放至指定地点，也可交由收集、运输单位处理。 -/
def followsBulkyFurnitureDisposalRule (designatedSite handedToOperator : Bool) : Bool :=
  designatedSite || handedToOperator

theorem handoverSufficesForFurnitureDisposal (designatedSite : Bool) :
    followsBulkyFurnitureDisposalRule designatedSite true = true := by
  cases designatedSite <;> decide

example : followsBulkyFurnitureDisposalRule true false = true := by decide
example : followsBulkyFurnitureDisposalRule false false = false := by decide
```

</details>

> 第五十六条　违反本条例第二十六条第三款规定，未将大件废弃家具投放到指定的地点或者交由收集、运输单位处理的，由县级人民政府环境卫生主管部门责令改正；情节严重的，对单位处五万元以上二十万元以下罚款，对个人处一百元以上一千元以下罚款。

[第 56 条 · 大件废弃家具违规投放且情节严重的罚款 · 查看 Lean 形式化](广西壮族自治区固体废物污染环境防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大件废弃家具违规投放且情节严重的罚款。未按规定处置且情节严重时，单位的罚款区间为五万元至二十万元，个人为一百元至一千元。 -/
def furnitureFineWithinRange (isOrganization improperDisposal serious : Bool)
    (amountYuan : Nat) : Prop :=
  improperDisposal = true ∧ serious = true ∧
    (if isOrganization then 50000 ≤ amountYuan ∧ amountYuan ≤ 200000
     else 100 ≤ amountYuan ∧ amountYuan ≤ 1000)

theorem furnitureFineRangesDisjoint (amountYuan : Nat)
    (organizationFine : furnitureFineWithinRange true true true amountYuan)
    (individualFine : furnitureFineWithinRange false true true amountYuan) :
    False := by
  have lower : 50000 ≤ amountYuan := organizationFine.2.2.1
  have upper : amountYuan ≤ 1000 := individualFine.2.2.2
  omega

example : furnitureFineWithinRange true true true 50000 := by
  unfold furnitureFineWithinRange
  decide

example : ¬ furnitureFineWithinRange false true true 1001 := by
  unfold furnitureFineWithinRange
  decide

example : ¬ furnitureFineWithinRange false true false 100 := by
  unfold furnitureFineWithinRange
  decide
```

</details>

### [广西壮族自治区土地山林水利权属纠纷调解处理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第十四条　土地山林水利权属纠纷当事人达成和解协议的，应当制作和解协议书，和解协议书自各方当事人签名、盖章或者按指印后生效。
> 土地山林水利权属纠纷经人民调解、行政调解达成调解协议的，应当制作调解协议书。调解协议书自各方当事人签名、盖章或者按指印，调解员签名并加盖调解组织印章之日起生效。
> 经人民调解委员会调解达成调解协议后，权属纠纷当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。

[第 14 条 · 第十四条第二款关于人民调解、行政调解协议书的生效手续 · 查看 Lean 形式化](广西壮族自治区土地山林水利权属纠纷调解处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第二款关于人民调解、行政调解协议书的生效手续。各方当事人须完成签名、盖章或按指印之一，调解员还须签名并加盖调解组织印章。 -/
def partyConfirmed (signed sealed fingerprinted : Bool) : Bool :=
  signed || sealed || fingerprinted

def mediationAgreementFormalities (partiesConfirmed : List Bool)
    (mediatorSigned organizationSeal : Bool) : Bool :=
  partiesConfirmed.all id && mediatorSigned && organizationSeal

theorem mediationAgreementRequiresOrganizationSeal
    (partiesConfirmed : List Bool) (mediatorSigned : Bool) :
    mediationAgreementFormalities partiesConfirmed mediatorSigned false = false := by
  simp [mediationAgreementFormalities]

example : mediationAgreementFormalities
    [partyConfirmed true false false, partyConfirmed false false true] true true = true := by
  decide
example : mediationAgreementFormalities
    [partyConfirmed true false false, partyConfirmed false false false] true true = false := by
  decide
example : mediationAgreementFormalities [true, true] true false = false := by decide
```

</details>

> 第二十一条　土地、山林和水利工程权属纠纷申请提交后，处理机关发现不符合第十九条、第二十条规定的，应当在收到申请材料后的五日内告知申请人补正。
> 补正通知应当载明需要补正的事项和合理的补正期限，无正当理由逾期不补正的，视为申请人放弃申请。

[第 21 条 · 第二十一条关于补正通知及逾期不补正 · 查看 Lean 形式化](广西壮族自治区土地山林水利权属纠纷调解处理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条关于补正通知及逾期不补正。申请不符合第十九条或第二十条时，应在五日内告知补正；无正当理由且逾期不补正的视为放弃申请。 -/
def correctionNoticeTimely (article19Compliant article20Compliant notified : Bool)
    (daysSinceReceipt : Nat) : Bool :=
  !(article19Compliant && article20Compliant) && notified && decide (daysSinceReceipt ≤ 5)

def deemedApplicationAbandoned (deadlineElapsed corrected justified : Bool) : Bool :=
  deadlineElapsed && !corrected && !justified

theorem justifiedDelayIsNotDeemedAbandonment :
    deemedApplicationAbandoned true false true = false := by decide

example : correctionNoticeTimely true false true 5 = true := by decide
example : correctionNoticeTimely false true true 6 = false := by decide
example : deemedApplicationAbandoned true false false = true := by decide
example : deemedApplicationAbandoned true true false = false := by decide
```

</details>

### [广西壮族自治区土地监察条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第二十三条　自然资源行政主管部门立案查处土地违法案件应当符合下列条件：
> （一）有明确的行为人；
> （二）有违反土地法律、法规的事实；
> （三）依照土地法律、法规应当追究法律责任；
> （四）属于本级自然资源行政主管部门管辖。

[第 23 条 · 第二十三条 · 查看 Lean 形式化](广西壮族自治区土地监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条。立案查处须具备明确行为人、违法事实、依法应追究法律责任及本级管辖权 -/
def meetsFilingConditions
    (identifiedActor landLawViolation legallyAccountable withinJurisdiction : Bool) : Bool :=
  identifiedActor && landLawViolation && legallyAccountable && withinJurisdiction

theorem missingJurisdictionPrecludesFiling
    (identifiedActor landLawViolation legallyAccountable : Bool) :
    meetsFilingConditions identifiedActor landLawViolation legallyAccountable false = false := by
  simp [meetsFilingConditions]

example : meetsFilingConditions true true true true = true := by decide
example : meetsFilingConditions true true false true = false := by decide
```

</details>

> 第二十九条　自然资源行政主管部门查处土地违法案件，应当自立案之日起三个月内作出决定。因特殊情况不能按期作出决定的，经报上一级自然资源行政主管部门批准，可以延长期限，但延长的期限不超过三个月。

[第 29 条 · 第二十九条 · 查看 Lean 形式化](广西壮族自治区土地监察条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条。自立案之日起三个月内作出决定。因特殊情况不能按期决定且经上一级自然资源行政主管部门批准，可以延长至多三个月 -/
def meetsDecisionDeadline (elapsedMonths approvedExtensionMonths : Nat)
    (specialCircumstancesPreventTimelyDecision approvedBySuperiorDepartment : Bool) : Prop :=
  elapsedMonths ≤ 3 ∨
    (specialCircumstancesPreventTimelyDecision = true ∧
      approvedBySuperiorDepartment = true ∧ approvedExtensionMonths ≤ 3 ∧
      elapsedMonths ≤ 3 + approvedExtensionMonths)

theorem decisionDeadlineAtMostSixMonths
    (elapsedMonths approvedExtensionMonths : Nat) (special approved : Bool)
    (withinDeadline : meetsDecisionDeadline elapsedMonths approvedExtensionMonths special approved) :
    elapsedMonths ≤ 6 := by
  rcases withinDeadline with onTime | ⟨_, _, extensionWithinLimit, withinExtension⟩
  · omega
  · omega

example : meetsDecisionDeadline 6 3 true true := by
  simp [meetsDecisionDeadline]

example : ¬ meetsDecisionDeadline 4 3 true false := by
  simp [meetsDecisionDeadline]

example : ¬ meetsDecisionDeadline 7 4 true true := by
  simp [meetsDecisionDeadline]
```

</details>

### [广西壮族自治区土地管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35)

索引公布日 2023-09-22，施行日 2024-01-01。

> 第二十六条　单位和个人在国土空间规划确定的可开垦区域内，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当向土地所在地设区的市、县（市、区）人民政府自然资源主管部门提出申请，按照下列规定批准：
> （一）一次性开发不超过五十公顷的，由县级人民政府批准；
> （二）一次性开发超过五十公顷的，由设区的市人民政府批准。

[第 26 条 · 符合本条适用范围的国有荒山、荒地、荒滩一次性开发的审批层级 · 查看 Lean 形式化](广西壮族自治区土地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合本条适用范围的国有荒山、荒地、荒滩一次性开发的审批层级。一次性开发面积不超过五十公顷由县级人民政府批准，超过五十公顷由设区的市人民政府批准。以有理数表示公顷，保留五十公顷边界。 -/
inductive ReclamationApproval where
  | county
  | districtCity
  deriving DecidableEq

def reclamationApproval (hectares : Rat) : ReclamationApproval :=
  if hectares ≤ 50 then .county else .districtCity

theorem countyApprovalIffWithinFiftyHectares (hectares : Rat) :
    reclamationApproval hectares = .county ↔ hectares ≤ 50 := by
  unfold reclamationApproval
  split <;> simp_all

example : reclamationApproval 50 = .county := by decide +kernel
example : reclamationApproval (501 / 10) = .districtCity := by decide +kernel
```

</details>

> 第五十条　宅基地由乡（镇）人民政府或者有宅基地管理职责的街道办事处审核批准。涉及占用农用地的，依照国家和自治区的有关规定办理农用地转用审批手续。
> 宅基地面积按照如下标准执行：
> （一）平原地区和城市郊区每户宅基地面积不得超过一百平方米；
> （二）丘陵地区、山区每户宅基地面积不得超过一百五十平方米。

[第 50 条 · 每户宅基地面积上限 · 查看 Lean 形式化](广西壮族自治区土地管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每户宅基地面积上限。平原地区和城市郊区上限为一百平方米，丘陵地区和山区上限为一百五十平方米。面积采用有理数，以表示不足一平方米的面积差。 -/
inductive HomesteadAreaRegion where
  | plainOrSuburb
  | hillOrMountain

def homesteadAreaLimit : HomesteadAreaRegion → Rat
  | .plainOrSuburb => 100
  | .hillOrMountain => 150

def homesteadAreaWithinLimit (region : HomesteadAreaRegion) (squareMetres : Rat) : Prop :=
  squareMetres ≤ homesteadAreaLimit region

theorem homesteadPlainLimitImpliesHillLimit (squareMetres : Rat)
    (withinPlainLimit : homesteadAreaWithinLimit .plainOrSuburb squareMetres) :
    homesteadAreaWithinLimit .hillOrMountain squareMetres := by
  change squareMetres ≤ 100 at withinPlainLimit
  change squareMetres ≤ 150
  exact Rat.le_trans withinPlainLimit (by decide +kernel)

example : homesteadAreaWithinLimit .hillOrMountain 150 := by
  unfold homesteadAreaWithinLimit homesteadAreaLimit
  decide +kernel

example : ¬ homesteadAreaWithinLimit .plainOrSuburb (1001 / 10) := by
  unfold homesteadAreaWithinLimit homesteadAreaLimit
  decide +kernel
```

</details>

### [广西壮族自治区地方金融监督管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76)

索引公布日 2020-09-22，施行日 2020-12-01。

> 第二十六条　任何单位和个人对于地方金融组织的违法违规行为，有权向地方金融监督管理部门和有关部门投诉和举报。
> 地方金融监督管理部门和有关部门应当公开受理投诉举报的联系方式，依法及时处理接到的投诉举报，并对举报人信息和举报内容严格保密。
> 对实名举报并提供相关证据的，地方金融监督管理部门和有关部门应当将处理结果告知举报人。

[第 26 条 · 第三款 · 查看 Lean 形式化](广西壮族自治区地方金融监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。实名举报且提供相关证据时，有关部门应告知举报人处理结果。 -/
def complaintNoticeTrigger (named relevantEvidence : Bool) : Bool :=
  named && relevantEvidence

theorem withoutEvidenceNoNoticeTrigger (named : Bool) :
    complaintNoticeTrigger named false = false := by
  simp [complaintNoticeTrigger]

example : complaintNoticeTrigger true true = true := by decide
example : complaintNoticeTrigger false true = false := by decide
```

</details>

> 第四十一条　违反本条例第十条第二款规定，地方金融组织在提供金融产品和服务时，未以通俗易懂的语言、文字或者图表向金融消费者和投资者真实、准确、完整地披露可能影响其决策的信息并充分提示风险，或者有虚假记载、误导性陈述、重大遗漏的，由自治区人民政府地方金融监督管理部门责令限期改正；逾期不改正的，责令停业整顿，并处十万元以上四十万元以下的罚款。

[第 41 条 · 逾期不改正的罚款 · 查看 Lean 形式化](广西壮族自治区地方金融监督管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改正的罚款。条文所述披露违规经责令限期改正而逾期不改正时，并处罚款十万元以上四十万元以下。 -/
def lateDisclosureFine (disclosureViolation ignoredCorrectionDeadline : Bool)
    (yuan : Nat) : Prop :=
  disclosureViolation = true ∧ ignoredCorrectionDeadline = true ∧
    100000 ≤ yuan ∧ yuan ≤ 400000

theorem fineHasLowerBound {violation late : Bool} {yuan : Nat}
    (h : lateDisclosureFine violation late yuan) : 100000 ≤ yuan :=
  h.2.2.1

example : lateDisclosureFine true true 400000 := by
  unfold lateDisclosureFine
  decide

example : ¬ lateDisclosureFine true true 400001 := by
  unfold lateDisclosureFine
  decide

example : ¬ lateDisclosureFine true false 100000 := by
  unfold lateDisclosureFine
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国—马来西亚钦州产业园区条例](原文/中国—马来西亚钦州产业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090) | 57 | [42](中国—马来西亚钦州产业园区条例.lean#L11) · [55](中国—马来西亚钦州产业园区条例.lean#L30) |
| [中国（广西）自由贸易试验区条例](原文/中国（广西）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab) | 68 | [22](中国（广西）自由贸易试验区条例.lean#L11) · [23](中国（广西）自由贸易试验区条例.lean#L26) |
| [广西壮族自治区人口和计划生育条例](原文/广西壮族自治区人口和计划生育条例.md) | [法源](https://www.gxrd.gov.cn/html/art191908.html) | 50 | [27](广西壮族自治区人口和计划生育条例.lean#L14) |
| [广西壮族自治区古树名木保护条例](原文/广西壮族自治区古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3) | 44 | [3](广西壮族自治区古树名木保护条例.lean#L11) · [23](广西壮族自治区古树名木保护条例.lean#L32) |
| [广西壮族自治区司法鉴定管理条例](原文/广西壮族自治区司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2) | 50 | [12](广西壮族自治区司法鉴定管理条例.lean#L11) · [27](广西壮族自治区司法鉴定管理条例.lean#L37) |
| [广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例](原文/广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420) | 20 | [9](广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.lean#L11) · [14](广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.lean#L29) |
| [广西壮族自治区各级人民代表大会常务委员会执法检查条例](原文/广西壮族自治区各级人民代表大会常务委员会执法检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3) | 22 | [8](广西壮族自治区各级人民代表大会常务委员会执法检查条例.lean#L11) · [17](广西壮族自治区各级人民代表大会常务委员会执法检查条例.lean#L40) |
| [广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18) | 53 | [13](广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [28](广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L31) |
| [广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定](原文/广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b) | 21 | [10](广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [11](广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L29) |
| [广西壮族自治区合同格式条款监督管理条例](原文/广西壮族自治区合同格式条款监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a) | 34 | [14](广西壮族自治区合同格式条款监督管理条例.lean#L11) · [31](广西壮族自治区合同格式条款监督管理条例.lean#L36) |
| [广西壮族自治区固体废物污染环境防治条例](原文/广西壮族自治区固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417) | 60 | [26](广西壮族自治区固体废物污染环境防治条例.lean#L11) · [56](广西壮族自治区固体废物污染环境防治条例.lean#L28) |
| [广西壮族自治区土地山林水利权属纠纷调解处理条例](原文/广西壮族自治区土地山林水利权属纠纷调解处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629) | 44 | [14](广西壮族自治区土地山林水利权属纠纷调解处理条例.lean#L11) · [21](广西壮族自治区土地山林水利权属纠纷调解处理条例.lean#L38) |
| [广西壮族自治区土地监察条例](原文/广西壮族自治区土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632) | 38 | [23](广西壮族自治区土地监察条例.lean#L11) · [29](广西壮族自治区土地监察条例.lean#L32) |
| [广西壮族自治区土地管理条例](原文/广西壮族自治区土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35) | 66 | [26](广西壮族自治区土地管理条例.lean#L11) · [50](广西壮族自治区土地管理条例.lean#L34) |
| [广西壮族自治区地方金融监督管理条例](原文/广西壮族自治区地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76) | 46 | [26](广西壮族自治区地方金融监督管理条例.lean#L11) · [41](广西壮族自治区地方金融监督管理条例.lean#L28) |
| [广西壮族自治区乡村清洁条例](原文/广西壮族自治区乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3) | 45 | [第 4 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 禁止](行为规范001.lean#L39) · [第 17 条 · 禁止行为](条文补录001.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L55) · [第 26 条 · 义务](行为规范001.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L63) · [第 31 条 · 义务](行为规范001.lean#L67) · [第 33 条 · 义务](行为规范001.lean#L71) · [第 34 条 · 义务](行为规范001.lean#L75) · [第 35 条 · 义务](行为规范001.lean#L79) · [第 36 条 · 义务](行为规范001.lean#L83) · [第 37 条 · 义务](行为规范001.lean#L87) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L33) · [第 41 条 · 罚款区间](条文补录001.lean#L53) |
| [广西壮族自治区人民代表大会议事规则](原文/广西壮族自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791) | 72 | [第 7 条 · 比例下限](条文补录101.lean#L13) · [第 15 条 · 过半数](条文补录101.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 条件义务](条文补录401.lean#L15) · [第 54 条 · 条件义务](条文补录401.lean#L28) · [第 60 条 · 条件义务](条文补录401.lean#L41) · [第 61 条 · 义务](行为规范001.lean#L20) · [第 62 条 · 义务](行为规范001.lean#L24) · [第 66 条 · 过半数](条文补录101.lean#L41) |
| [广西壮族自治区平陆运河保护与管理条例](原文/广西壮族自治区平陆运河保护与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2) | 32 | [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 义务](行为规范001.lean#L102) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 条件禁止](条文补录401.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L106) · [第 19 条 · 义务](行为规范001.lean#L110) · [第 20 条 · 义务](行为规范001.lean#L114) · [第 24 条 · 义务](行为规范001.lean#L118) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L66) · [第 32 条 · 施行日](条文补录001.lean#L81) |
| [广西壮族自治区水污染防治条例](原文/广西壮族自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699) | 88 | [第 8 条 · 义务](行为规范001.lean#L125) · [第 9 条 · 义务](行为规范001.lean#L129) · [第 14 条 · 条件禁止](条文补录401.lean#L80) · [第 18 条 · 数量下限](条文补录101.lean#L55) · [第 19 条 · 义务](行为规范001.lean#L133) · [第 22 条 · 义务](行为规范001.lean#L137) · [第 26 条 · 义务](行为规范001.lean#L141) · [第 30 条 · 义务](行为规范001.lean#L145) · [第 31 条 · 义务](行为规范001.lean#L149) · [第 35 条 · 义务](行为规范001.lean#L153) · [第 37 条 · 义务](行为规范001.lean#L157) · [第 39 条 · 义务](行为规范001.lean#L161) · [第 41 条 · 义务](行为规范001.lean#L165) · [第 42 条 · 义务](行为规范001.lean#L169) · [第 48 条 · 义务](行为规范001.lean#L173) · [第 49 条 · 义务](行为规范001.lean#L177) · [第 50 条 · 义务](行为规范001.lean#L181) · [第 52 条 · 义务](行为规范001.lean#L185) · [第 53 条 · 禁止](行为规范001.lean#L189) · [第 54 条 · 义务](行为规范001.lean#L193) · [第 63 条 · 义务](行为规范001.lean#L197) · [第 69 条 · 义务](行为规范001.lean#L201) · [第 70 条 · 义务](行为规范001.lean#L205) · [第 71 条 · 条件义务](条文补录401.lean#L93) · [第 73 条 · 罚款区间](条文补录001.lean#L94) · [第 74 条 · 罚款区间](条文补录001.lean#L107) · [第 75 条 · 罚款区间](条文补录001.lean#L120) · [第 76 条 · 罚款区间](条文补录001.lean#L133) · [第 77 条 · 罚款区间](条文补录001.lean#L146) · [第 78 条 · 罚款区间](条文补录001.lean#L162) · [第 79 条 · 罚款区间](数值规则.lean#L37) · [第 80 条 · 罚款区间](条文补录001.lean#L178) · [第 81 条 · 罚款区间](条文补录001.lean#L191) · [第 82 条 · 罚款区间](条文补录001.lean#L204) · [第 83 条 · 罚款区间](条文补录001.lean#L217) · [第 84 条 · 罚款区间](条文补录001.lean#L230) · [第 86 条 · 任一情形](条文补录001.lean#L243) |
| [广西壮族自治区生态文明建设促进条例](原文/广西壮族自治区生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705) | 70 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 14 条 · 义务](行为规范001.lean#L220) · [第 15 条 · 义务](行为规范001.lean#L224) · [第 16 条 · 义务](行为规范001.lean#L228) · [第 17 条 · 义务](行为规范001.lean#L232) · [第 18 条 · 义务](行为规范001.lean#L236) · [第 19 条 · 义务](行为规范001.lean#L240) · [第 20 条 · 义务](行为规范001.lean#L244) · [第 21 条 · 义务](行为规范001.lean#L248) · [第 22 条 · 义务](行为规范001.lean#L252) · [第 25 条 · 义务](行为规范001.lean#L256) · [第 26 条 · 义务](行为规范001.lean#L260) · [第 28 条 · 义务](行为规范001.lean#L264) · [第 29 条 · 义务](行为规范001.lean#L268) · [第 30 条 · 义务](行为规范001.lean#L272) · [第 32 条 · 义务](行为规范001.lean#L276) · [第 34 条 · 义务](行为规范001.lean#L280) · [第 35 条 · 义务](行为规范001.lean#L284) · [第 38 条 · 义务](行为规范001.lean#L288) · [第 39 条 · 义务](行为规范001.lean#L292) · [第 40 条 · 义务](行为规范001.lean#L296) · [第 42 条 · 义务](行为规范001.lean#L300) · [第 43 条 · 义务](行为规范001.lean#L304) · [第 44 条 · 义务](行为规范001.lean#L308) · [第 47 条 · 义务](行为规范001.lean#L312) · [第 48 条 · 义务](行为规范001.lean#L316) · [第 49 条 · 义务](行为规范001.lean#L320) · [第 52 条 · 义务](行为规范001.lean#L324) · [第 54 条 · 义务](行为规范001.lean#L328) · [第 55 条 · 义务](行为规范001.lean#L332) · [第 56 条 · 义务](行为规范001.lean#L336) · [第 57 条 · 义务](行为规范001.lean#L340) · [第 58 条 · 义务](行为规范001.lean#L344) · [第 59 条 · 义务](行为规范001.lean#L348) · [第 60 条 · 义务](行为规范001.lean#L352) · [第 61 条 · 义务](行为规范001.lean#L356) · [第 67 条 · 罚款区间](数值规则.lean#L50) · [第 68 条 · 罚款区间](条文补录001.lean#L266) · [第 70 条 · 施行日](条文补录001.lean#L281) |
| [广西壮族自治区立法条例](原文/广西壮族自治区立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8) | 93 | [第 28 条 · 过半数](条文补录101.lean#L66) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 41 条 · 数量下限](条文补录101.lean#L79) · [第 48 条 · 过半数](条文补录101.lean#L90) · [第 55 条 · 过半数](条文补录101.lean#L105) · [第 64 条 · 过半数](条文补录101.lean#L119) · [第 70 条 · 过半数](条文补录101.lean#L134) · [第 72 条 · 日数余量](条文补录001.lean#L294) · [第 74 条 · 期限余量](数值规则.lean#L63) · [第 75 条 · 日数余量](条文补录001.lean#L307) · [第 82 条 · 条件义务](条文补录401.lean#L119) · [第 85 条 · 条件义务](条文补录401.lean#L132) |
| [广西壮族自治区粮食安全保障条例](原文/广西壮族自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6) | 38 | [第 3 条 · 义务](行为规范001.lean#L363) · [第 7 条 · 义务](行为规范001.lean#L367) · [第 10 条 · 义务](行为规范001.lean#L371) · [第 11 条 · 义务](行为规范001.lean#L375) · [第 12 条 · 义务](行为规范001.lean#L379) · [第 13 条 · 义务](行为规范001.lean#L383) · [第 14 条 · 义务](行为规范001.lean#L387) · [第 15 条 · 义务](行为规范001.lean#L391) · [第 16 条 · 义务](行为规范001.lean#L395) · [第 20 条 · 义务](行为规范001.lean#L399) · [第 26 条 · 义务](行为规范001.lean#L403) · [第 27 条 · 期限余量](数值规则.lean#L76) · [第 28 条 · 义务](行为规范001.lean#L407) · [第 30 条 · 义务](行为规范001.lean#L411) · [第 32 条 · 义务](行为规范001.lean#L415) · [第 36 条 · 罚款区间](条文补录001.lean#L321) · [第 37 条 · 罚款区间](条文补录001.lean#L334) · [第 38 条 · 施行日](条文补录001.lean#L347) |
| [广西壮族自治区食品安全条例](原文/广西壮族自治区食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff) | 87 | [第 6 条 · 义务](行为规范001.lean#L422) · [第 9 条 · 义务](行为规范001.lean#L426) · [第 10 条 · 义务](行为规范001.lean#L430) · [第 11 条 · 义务](行为规范001.lean#L434) · [第 16 条 · 义务](行为规范001.lean#L438) · [第 23 条 · 分项义务](条文补录301.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L442) · [第 25 条 · 分项义务](条文补录301.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L446) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 义务](行为规范001.lean#L450) · [第 30 条 · 条件义务](条文补录401.lean#L158) · [第 31 条 · 分项义务](条文补录301.lean#L71) · [第 32 条 · 分项义务](条文补录301.lean#L90) · [第 33 条 · 分项义务](条文补录301.lean#L107) · [第 35 条 · 分项义务](条文补录301.lean#L127) · [第 36 条 · 分项义务](条文补录301.lean#L147) · [第 37 条 · 义务](行为规范001.lean#L454) · [第 39 条 · 义务](行为规范001.lean#L458) · [第 40 条 · 义务](行为规范001.lean#L462) · [第 41 条 · 条件义务](条文补录401.lean#L171) · [第 43 条 · 期限余量](数值规则.lean#L92) · [第 44 条 · 义务](行为规范001.lean#L466) · [第 45 条 · 分项义务](条文补录301.lean#L167) · [第 46 条 · 分项义务](条文补录301.lean#L186) · [第 47 条 · 禁止](行为规范001.lean#L470) · [第 50 条 · 分项义务](条文补录301.lean#L208) · [第 53 条 · 义务](行为规范001.lean#L474) · [第 57 条 · 义务](行为规范001.lean#L478) · [第 60 条 · 列举情形之一](条文补录301.lean#L231) · [第 65 条 · 工作日数余量](条文补录001.lean#L360) · [第 67 条 · 罚款区间](条文补录001.lean#L375) · [第 68 条 · 罚款区间](条文补录001.lean#L393) · [第 69 条 · 罚款区间](条文补录001.lean#L415) · [第 70 条 · 罚款区间](条文补录001.lean#L430) · [第 71 条 · 罚款上限](条文补录101.lean#L147) · [第 72 条 · 罚款区间](条文补录001.lean#L444) · [第 73 条 · 罚款区间](条文补录001.lean#L457) · [第 74 条 · 罚款区间](条文补录001.lean#L471) · [第 75 条 · 罚款区间](条文补录001.lean#L489) · [第 76 条 · 罚款区间](条文补录001.lean#L503) · [第 77 条 · 罚款区间](条文补录001.lean#L518) · [第 78 条 · 罚款区间](条文补录001.lean#L531) · [第 79 条 · 罚款区间](条文补录001.lean#L548) · [第 80 条 · 罚款区间](条文补录001.lean#L563) · [第 81 条 · 罚款区间](条文补录001.lean#L576) · [第 82 条 · 罚款区间](条文补录001.lean#L590) · [第 83 条 · 罚款区间](条文补录001.lean#L603) |
| [广西壮族自治区饮用水水源保护条例](原文/广西壮族自治区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L252) · [第 8 条 · 义务](行为规范001.lean#L485) · [第 9 条 · 义务](行为规范001.lean#L489) · [第 11 条 · 义务](行为规范001.lean#L493) · [第 20 条 · 义务](行为规范001.lean#L497) · [第 25 条 · 分项禁止](条文补录301.lean#L268) · [第 26 条 · 禁止行为](条文补录001.lean#L616) · [第 27 条 · 禁止行为](条文补录001.lean#L634) · [第 28 条 · 禁止行为](条文补录001.lean#L650) · [第 29 条 · 禁止行为](条文补录001.lean#L665) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 32 条 · 义务](行为规范001.lean#L501) · [第 33 条 · 义务](行为规范001.lean#L505) · [第 35 条 · 义务](行为规范001.lean#L509) · [第 36 条 · 义务](行为规范001.lean#L513) · [第 37 条 · 义务](行为规范001.lean#L517) · [第 38 条 · 义务](行为规范001.lean#L521) · [第 40 条 · 义务](行为规范001.lean#L525) · [第 41 条 · 义务](行为规范001.lean#L529) · [第 42 条 · 义务](行为规范001.lean#L533) · [第 43 条 · 并列义务](条文补录401.lean#L197) · [第 45 条 · 义务](行为规范001.lean#L537) · [第 48 条 · 义务](行为规范001.lean#L541) · [第 49 条 · 条件义务](条文补录401.lean#L210) · [第 52 条 · 罚款区间](条文补录001.lean#L688) · [第 53 条 · 罚款区间](条文补录001.lean#L701) · [第 54 条 · 任一情形](条文补录001.lean#L714) · [第 55 条 · 任一情形](条文补录001.lean#L731) · [第 57 条 · 罚款区间](数值规则.lean#L107) · [第 61 条 · 施行日](条文补录001.lean#L746) |
| [广西北部湾经济区条例](原文/广西北部湾经济区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac) | 50 | — |
| [广西壮族自治区专利条例](原文/广西壮族自治区专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc) | 36 | — |
| [广西壮族自治区个体工商户条例](原文/广西壮族自治区个体工商户条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b) | 20 | — |
| [广西壮族自治区中医药条例](原文/广西壮族自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48) | 54 | — |
| [广西壮族自治区中小企业促进条例](原文/广西壮族自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621) | 53 | — |
| [广西壮族自治区乡、民族乡、镇人民代表大会工作条例](原文/广西壮族自治区乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c) | 52 | — |
| [广西壮族自治区乡村振兴促进条例](原文/广西壮族自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3) | 87 | — |
| [广西壮族自治区乡村规划建设管理条例](原文/广西壮族自治区乡村规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb) | 66 | — |
| [广西壮族自治区产品质量监督管理条例](原文/广西壮族自治区产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44) | 29 | — |
| [广西壮族自治区人力资源市场条例](原文/广西壮族自治区人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4) | 55 | — |
| [广西壮族自治区人民代表大会代表建议、批评和意见工作条例](原文/广西壮族自治区人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582) | 53 | — |
| [广西壮族自治区人民代表大会代表视察办法](原文/广西壮族自治区人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d) | 19 | — |
| [广西壮族自治区人民代表大会代表议案工作规则](原文/广西壮族自治区人民代表大会代表议案工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2) | 30 | — |
| [广西壮族自治区人民代表大会常务委员会人事任免办法](原文/广西壮族自治区人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c) | 26 | — |
| [广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法](原文/广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb) | 14 | — |
| [广西壮族自治区人民代表大会常务委员会议事规则](原文/广西壮族自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014) | 55 | — |
| [广西壮族自治区企业工资集体协商条例](原文/广西壮族自治区企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8) | 58 | — |
| [广西壮族自治区企业投资项目承诺制规定](原文/广西壮族自治区企业投资项目承诺制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab) | 18 | — |
| [广西壮族自治区企业民主管理条例](原文/广西壮族自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7) | 57 | — |
| [广西壮族自治区优化营商环境条例](原文/广西壮族自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e) | 76 | — |
| [广西壮族自治区体育场地管理条例](原文/广西壮族自治区体育场地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56) | 23 | — |
| [广西壮族自治区体育市场条例](原文/广西壮族自治区体育市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef) | 25 | — |
| [广西壮族自治区促进散装水泥发展和应用条例](原文/广西壮族自治区促进散装水泥发展和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f) | 34 | — |
| [广西壮族自治区促进科技成果转化条例](原文/广西壮族自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165698f05780714) | 待核 | — |
| [广西壮族自治区保护公民举报条例](原文/广西壮族自治区保护公民举报条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720) | 15 | — |
| [广西壮族自治区公安机关警务辅助人员条例](原文/广西壮族自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa) | 46 | — |
| [广西壮族自治区六堡茶发展条例](原文/广西壮族自治区六堡茶发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3) | 29 | — |
| [广西壮族自治区养老服务条例](原文/广西壮族自治区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752) | 78 | — |
| [广西壮族自治区农业机械化促进条例](原文/广西壮族自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4) | 33 | — |
| [广西壮族自治区农业机械安全监督管理条例](原文/广西壮族自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5) | 41 | — |
| [广西壮族自治区农业环境保护条例](原文/广西壮族自治区农业环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51) | 30 | — |
| [广西壮族自治区农作物种子管理条例](原文/广西壮族自治区农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7) | 40 | — |
| [广西壮族自治区农村供水用水条例](原文/广西壮族自治区农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3) | 42 | — |
| [广西壮族自治区农村公路条例](原文/广西壮族自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314) | 58 | — |
| [广西壮族自治区农村能源建设与管理条例](原文/广西壮族自治区农村能源建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452) | 26 | — |
| [广西壮族自治区农村集体经济承包合同管理条例](原文/广西壮族自治区农村集体经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28) | 33 | — |
| [广西壮族自治区农村集体资产管理条例](原文/广西壮族自治区农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b) | 35 | — |
| [广西壮族自治区动物防疫条例](原文/广西壮族自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f) | 42 | — |
| [广西壮族自治区劳动人事争议调解仲裁条例](原文/广西壮族自治区劳动人事争议调解仲裁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829) | 67 | — |
| [广西壮族自治区北海银滩保护条例](原文/广西壮族自治区北海银滩保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7) | 39 | — |
| [广西壮族自治区南宁青秀山保护条例](原文/广西壮族自治区南宁青秀山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14748b06084) | 待核 | — |
| [广西壮族自治区反不正当竞争条例](原文/广西壮族自治区反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11) | 39 | — |
| [广西壮族自治区反家庭暴力条例](原文/广西壮族自治区反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4) | 40 | — |
| [广西壮族自治区各级人民代表大会选举实施细则](原文/广西壮族自治区各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad) | 57 | — |
| [广西壮族自治区土壤污染防治条例](原文/广西壮族自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792) | 65 | — |
| [广西壮族自治区地质环境保护条例](原文/广西壮族自治区地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5) | 25 | — |
| [广西壮族自治区城市房地产开发经营管理条例](原文/广西壮族自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f) | 43 | — |
| [广西壮族自治区城市管理综合执法条例](原文/广西壮族自治区城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078) | 47 | — |
| [广西壮族自治区外商投资企业工会条例](原文/广西壮族自治区外商投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479) | 36 | — |
| [广西壮族自治区多元化解矛盾纠纷条例](原文/广西壮族自治区多元化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9) | 49 | — |
| [广西壮族自治区大数据发展条例](原文/广西壮族自治区大数据发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab) | 78 | — |
| [广西壮族自治区大气污染防治条例](原文/广西壮族自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c131aeb02d51) | 待核 | — |
| [广西壮族自治区安全生产条例](原文/广西壮族自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c) | 62 | — |
| [广西壮族自治区实施《中华人民共和国义务教育法》办法](原文/广西壮族自治区实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60) | 34 | — |
| [广西壮族自治区实施《中华人民共和国人民防空法》办法](原文/广西壮族自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4) | 44 | — |
| [广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e) | 30 | — |
| [广西壮族自治区实施《中华人民共和国公路法》办法](原文/广西壮族自治区实施《中华人民共和国公路法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372) | 38 | — |
| [广西壮族自治区实施《中华人民共和国农业技术推广法》办法](原文/广西壮族自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c) | 26 | — |
| [广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法](原文/广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7) | 29 | — |
| [广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法](原文/广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65) | 22 | — |
| [广西壮族自治区实施《中华人民共和国城乡规划法》办法](原文/广西壮族自治区实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166) | 67 | — |
| [广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda) | 32 | — |
| [广西壮族自治区实施《中华人民共和国妇女权益保障法》办法](原文/广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061) | 46 | — |
| [广西壮族自治区实施《中华人民共和国工会法》办法](原文/广西壮族自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff) | 38 | — |
| [广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a) | 18 | — |
| [广西壮族自治区实施《中华人民共和国招标投标法》办法](原文/广西壮族自治区实施《中华人民共和国招标投标法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5) | 40 | — |
| [广西壮族自治区实施《中华人民共和国教师法》办法](原文/广西壮族自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6) | 36 | — |
| [广西壮族自治区实施《中华人民共和国未成年人保护法》办法](原文/广西壮族自治区实施《中华人民共和国未成年人保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c) | 57 | — |
| [广西壮族自治区实施《中华人民共和国村民委员会组织法》办法](原文/广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f) | 39 | — |
| [广西壮族自治区实施《中华人民共和国森林法》办法](原文/广西壮族自治区实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d) | 43 | — |
| [广西壮族自治区实施《中华人民共和国残疾人保障法》办法](原文/广西壮族自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf) | 42 | — |
| [广西壮族自治区实施《中华人民共和国水土保持法》办法](原文/广西壮族自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e) | 18 | — |
| [广西壮族自治区实施《中华人民共和国水法》办法](原文/广西壮族自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90) | 34 | — |
| [广西壮族自治区实施《中华人民共和国消防法》办法](原文/广西壮族自治区实施《中华人民共和国消防法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e) | 68 | — |
| [广西壮族自治区实施《中华人民共和国渔业法》办法](原文/广西壮族自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7) | 48 | — |
| [广西壮族自治区实施《中华人民共和国突发事件应对法》办法](原文/广西壮族自治区实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161) | 54 | — |
| [广西壮族自治区实施《中华人民共和国红十字会法》办法](原文/广西壮族自治区实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3) | 25 | — |
| [广西壮族自治区实施《中华人民共和国老年人权益保障法》办法](原文/广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137) | 61 | — |
| [广西壮族自治区实施《中华人民共和国节约能源法》办法](原文/广西壮族自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a) | 37 | — |
| [广西壮族自治区实施《中华人民共和国防洪法》办法](原文/广西壮族自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab) | 31 | — |
| [广西壮族自治区实施《中华人民共和国集会游行示威法》办法](原文/广西壮族自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202) | 29 | — |
| [广西壮族自治区实施宪法宣誓制度办法](原文/广西壮族自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f) | 11 | — |
| [广西壮族自治区少数民族语言文字工作条例](原文/广西壮族自治区少数民族语言文字工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e93030390818) | 待核 | — |
| [广西壮族自治区巴马盘阳河流域生态环境保护条例](原文/广西壮族自治区巴马盘阳河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3) | 71 | — |
| [广西壮族自治区广播电视管理条例](原文/广西壮族自治区广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64) | 35 | — |
| [广西壮族自治区建筑市场管理条例](原文/广西壮族自治区建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a) | 42 | — |
| [广西壮族自治区建设工程勘察设计管理条例](原文/广西壮族自治区建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd) | 37 | — |
| [广西壮族自治区建设工程质量管理条例](原文/广西壮族自治区建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce) | 36 | — |
| [广西壮族自治区开发区条例](原文/广西壮族自治区开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6) | 58 | — |
| [广西壮族自治区征兵工作条例](原文/广西壮族自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00) | 29 | — |
| [广西壮族自治区志愿服务条例](原文/广西壮族自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7) | 50 | — |
| [广西壮族自治区扶贫开发条例](原文/广西壮族自治区扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03) | 65 | — |
| [广西壮族自治区技术市场管理条例](原文/广西壮族自治区技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3) | 45 | — |
| [广西壮族自治区投资促进条例](原文/广西壮族自治区投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751) | 51 | — |
| [广西壮族自治区抗旱条例](原文/广西壮族自治区抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3) | 30 | — |
| [广西壮族自治区收据管理办法](原文/广西壮族自治区收据管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db) | 32 | — |
| [广西壮族自治区政府非税收入管理条例](原文/广西壮族自治区政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838) | 30 | — |
| [广西壮族自治区文明行为促进条例](原文/广西壮族自治区文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2) | 74 | — |
| [广西壮族自治区文物保护条例](原文/广西壮族自治区文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605) | 43 | — |
| [广西壮族自治区新型墙体材料促进条例](原文/广西壮族自治区新型墙体材料促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718) | 29 | — |
| [广西壮族自治区旅游条例](原文/广西壮族自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4) | 62 | — |
| [广西壮族自治区无居民海岛保护条例](原文/广西壮族自治区无居民海岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61) | 40 | — |
| [广西壮族自治区无线电管理条例](原文/广西壮族自治区无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769) | 30 | — |
| [广西壮族自治区村民委员会选举办法](原文/广西壮族自治区村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1) | 40 | — |
| [广西壮族自治区林木种苗条例](原文/广西壮族自治区林木种苗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d) | 49 | — |
| [广西壮族自治区柑橘黄龙病防控规定](原文/广西壮族自治区柑橘黄龙病防控规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6) | 28 | — |
| [广西壮族自治区档案管理条例](原文/广西壮族自治区档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5) | 20 | — |
| [广西壮族自治区梧州骑楼文化街区保护条例](原文/广西壮族自治区梧州骑楼文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834) | 25 | — |
| [广西壮族自治区森林和野生动物类型自然保护区管理条例](原文/广西壮族自治区森林和野生动物类型自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294) | 25 | — |
| [广西壮族自治区森林防火条例](原文/广西壮族自治区森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e) | 46 | — |
| [广西壮族自治区殡葬管理条例](原文/广西壮族自治区殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72) | 27 | — |
| [广西壮族自治区民兵预备役工作条例](原文/广西壮族自治区民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc) | 23 | — |
| [广西壮族自治区民族教育促进条例](原文/广西壮族自治区民族教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167b16c0c3924f3) | 待核 | — |
| [广西壮族自治区民用建筑节能条例](原文/广西壮族自治区民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4) | 42 | — |
| [广西壮族自治区气象条例](原文/广西壮族自治区气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145) | 36 | — |
| [广西壮族自治区气象灾害防御条例](原文/广西壮族自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2) | 26 | — |
| [广西壮族自治区水利工程管理条例](原文/广西壮族自治区水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5) | 37 | — |
| [广西壮族自治区水文条例](原文/广西壮族自治区水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd) | 36 | — |
| [广西壮族自治区水能资源开发利用管理条例](原文/广西壮族自治区水能资源开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8) | 36 | — |
| [广西壮族自治区水路运输管理条例](原文/广西壮族自治区水路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab) | 33 | — |
| [广西壮族自治区河道管理规定](原文/广西壮族自治区河道管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e) | 42 | — |
| [广西壮族自治区河道采砂管理条例](原文/广西壮族自治区河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84) | 44 | — |
| [广西壮族自治区法律援助条例](原文/广西壮族自治区法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952) | 37 | — |
| [广西壮族自治区法治宣传教育条例](原文/广西壮族自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c) | 49 | — |
| [广西壮族自治区测绘管理条例](原文/广西壮族自治区测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ccbd283a74598) | 待核 | — |
| [广西壮族自治区海上搜寻救助条例](原文/广西壮族自治区海上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53) | 34 | — |
| [广西壮族自治区海域使用管理条例](原文/广西壮族自治区海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9) | 44 | — |
| [广西壮族自治区海洋环境保护条例](原文/广西壮族自治区海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6) | 45 | — |
| [广西壮族自治区消费者权益保护条例](原文/广西壮族自治区消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482) | 66 | — |
| [广西壮族自治区渔港渔业船舶管理条例](原文/广西壮族自治区渔港渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721) | 37 | — |
| [广西壮族自治区港口条例](原文/广西壮族自治区港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa) | 46 | — |
| [广西壮族自治区湿地保护条例](原文/广西壮族自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689) | 40 | — |
| [广西壮族自治区漓江流域生态环境保护条例](原文/广西壮族自治区漓江流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177) | 81 | — |
| [广西壮族自治区烟草专卖管理条例](原文/广西壮族自治区烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633) | 56 | — |
| [广西壮族自治区燃气管理条例](原文/广西壮族自治区燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8) | 58 | — |
| [广西壮族自治区爱国卫生条例](原文/广西壮族自治区爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351) | 62 | — |
| [广西壮族自治区物业管理条例](原文/广西壮族自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895) | 110 | — |
| [广西壮族自治区特种行业治安管理条例](原文/广西壮族自治区特种行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866) | 37 | — |
| [广西壮族自治区献血条例](原文/广西壮族自治区献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09) | 27 | — |
| [广西壮族自治区环境保护条例](原文/广西壮族自治区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93) | 69 | — |
| [广西壮族自治区电信设施建设与保护条例](原文/广西壮族自治区电信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad) | 47 | — |
| [广西壮族自治区电梯安全条例](原文/广西壮族自治区电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c) | 51 | — |
| [广西壮族自治区知识产权保护和促进条例](原文/广西壮族自治区知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46) | 47 | — |
| [广西壮族自治区矿产资源管理条例](原文/广西壮族自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab) | 47 | — |
| [广西壮族自治区社会保障卡居民服务一卡通条例](原文/广西壮族自治区社会保障卡居民服务一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf) | 24 | — |
| [广西壮族自治区社会信用条例](原文/广西壮族自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6) | 74 | — |
| [广西壮族自治区社会治安综合治理条例](原文/广西壮族自治区社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443) | 43 | — |
| [广西壮族自治区社会科学普及条例](原文/广西壮族自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c) | 40 | — |
| [广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定](原文/广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89) | 30 | — |
| [广西壮族自治区禁毒条例](原文/广西壮族自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030) | 72 | — |
| [广西壮族自治区私营企业条例](原文/广西壮族自治区私营企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288) | 28 | — |
| [广西壮族自治区科学技术协会条例](原文/广西壮族自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a) | 22 | — |
| [广西壮族自治区科学技术普及条例](原文/广西壮族自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2) | 26 | — |
| [广西壮族自治区科技创新条例](原文/广西壮族自治区科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf) | 90 | — |
| [广西壮族自治区税收保障条例](原文/广西壮族自治区税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660) | 41 | — |
| [广西壮族自治区精神卫生条例](原文/广西壮族自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7) | 46 | — |
| [广西壮族自治区红树林资源保护条例](原文/广西壮族自治区红树林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893) | 31 | — |
| [广西壮族自治区红色资源保护传承条例](原文/广西壮族自治区红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c) | 61 | — |
| [广西壮族自治区统计监督检查条例](原文/广西壮族自治区统计监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77) | 26 | — |
| [广西壮族自治区统计监督检查条例补充规定](原文/广西壮族自治区统计监督检查条例补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845878f04c8) | 待核 | — |
| [广西壮族自治区职业教育条例](原文/广西壮族自治区职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e) | 41 | — |
| [广西壮族自治区航道管理条例](原文/广西壮族自治区航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879) | 36 | — |
| [广西壮族自治区艾滋病防治条例](原文/广西壮族自治区艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71) | 50 | — |
| [广西壮族自治区著作权管理条例](原文/广西壮族自治区著作权管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725) | 32 | — |
| [广西壮族自治区蚕种管理条例](原文/广西壮族自治区蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e) | 39 | — |
| [广西壮族自治区行政事业性收费管理条例](原文/广西壮族自治区行政事业性收费管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969) | 28 | — |
| [广西壮族自治区见义勇为人员奖励和保护条例](原文/广西壮族自治区见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fc268191f92) | 待核 | — |
| [广西壮族自治区规章设定罚款限额规定](原文/广西壮族自治区规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662) | 5 | — |
| [广西壮族自治区计划免疫条例](原文/广西壮族自治区计划免疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f) | 23 | — |
| [广西壮族自治区计量条例](原文/广西壮族自治区计量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f) | 39 | — |
| [广西壮族自治区财政监督条例](原文/广西壮族自治区财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2) | 29 | — |
| [广西壮族自治区赃物估价管理条例](原文/广西壮族自治区赃物估价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf) | 21 | — |
| [广西壮族自治区边防治安管理条例](原文/广西壮族自治区边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8) | 37 | — |
| [广西壮族自治区道路交通安全条例](原文/广西壮族自治区道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9) | 79 | — |
| [广西壮族自治区道路运输管理条例](原文/广西壮族自治区道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1) | 39 | — |
| [广西壮族自治区邮政条例](原文/广西壮族自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba) | 52 | — |
| [广西壮族自治区野生动物保护条例](原文/广西壮族自治区野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154) | 34 | — |
| [广西壮族自治区钟乳石资源保护条例](原文/广西壮族自治区钟乳石资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5) | 32 | — |
| [广西壮族自治区铁路安全管理条例](原文/广西壮族自治区铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0) | 60 | — |
| [广西壮族自治区防震减灾条例](原文/广西壮族自治区防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b) | 57 | — |
| [广西壮族自治区非物质文化遗产保护条例](原文/广西壮族自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1) | 52 | — |
| [广西壮族自治区预算审查监督条例](原文/广西壮族自治区预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a) | 62 | — |
| [广西壮族自治区预防中小学生溺水若干规定](原文/广西壮族自治区预防中小学生溺水若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da) | 16 | — |
| [广西壮族自治区预防和查处窃电行为条例](原文/广西壮族自治区预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970) | 25 | — |
| [广西壮族自治区预防未成年人犯罪条例](原文/广西壮族自治区预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60) | 53 | — |
| [广西壮族自治区风景名胜区管理条例](原文/广西壮族自治区风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b) | 48 | — |
| [广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例](原文/广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037) | 49 | — |
| [广西壮族自治区高新技术产业开发区条例](原文/广西壮族自治区高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530) | 40 | — |
| [广西壮族自治区高速公路条例](原文/广西壮族自治区高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065) | 51 | — |
| [海峡两岸（广西玉林）农业合作试验区条例](原文/海峡两岸（广西玉林）农业合作试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e) | 29 | — |
