# 广西壮族自治区地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **214 件**。其中 206 件合计 **8,947 条**，8 件条数待核。已开始 124 件，含 473 条规则和 4 条施行日。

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

### [广西北部湾经济区条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac)

索引公布日 2020-07-24，施行日 2020-09-01。

> 第二条　经国家批准设立的广西北部湾经济区（以下简称北部湾经济区），范围包括南宁、北海、钦州、防城港四市所辖行政区域，以及根据北部湾经济区发展需要纳入《广西北部湾经济区发展规划》的玉林、崇左等市所辖行政区域。

[第 2 条 · 经济区行政区域范围 · 查看 Lean 形式化](广西北部湾经济区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济区行政区域范围。南宁、北海、钦州、防城港所辖行政区域直接属于经济区，其他市所辖行政区域以按发展需要纳入发展规划为条件。 -/
inductive City where
  | nanning | beihai | qinzhou | fangchenggang | other
  deriving DecidableEq

def includedArea (city : City) (includedForDevelopmentNeeds : Bool) : Bool :=
  match city with
  | .other => includedForDevelopmentNeeds
  | _ => true

theorem includedArea_iff (city : City) (planned : Bool) :
    includedArea city planned = true ↔ city ≠ .other ∨ planned = true := by
  cases city <;> cases planned <;> decide

example : includedArea .qinzhou false = true := rfl
example : includedArea .other false = false := rfl
example : includedArea .other true = true := rfl
```

</details>

> 第二十五条　北部湾经济区简化企业名称登记程序，除涉及前置审批事项的以外，企业名称不再实行预先核准，实行企业名称自主申报。
> 企业登记机关应当开放企业名称数据库，建立企业名称申请查询比对系统。申请人可以自行登录查询比对系统，确认其拟使用的名称不违反企业名称登记规则，即可自主申报，并对申报的名称承担相应的法律责任。对违反企业名称登记规则的企业名称，登记机关不予登记；对已登记的不适宜名称，登记机关有权纠正，以统一社会信用代码代替。

[第 25 条 · 企业名称自主申报条件 · 查看 Lean 形式化](广西北部湾经济区条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业名称自主申报条件。涉及前置审批事项的排除在本条简化程序之外，拟使用的名称应符合企业名称登记规则。 -/
def selfDeclaration (priorApproval nameConforms : Bool) : Bool :=
  !priorApproval && nameConforms

theorem selfDeclaration_iff (priorApproval nameConforms : Bool) :
    selfDeclaration priorApproval nameConforms = true ↔
      priorApproval = false ∧ nameConforms = true := by
  cases priorApproval <;> cases nameConforms <;> decide

example : selfDeclaration false true = true := rfl
example : selfDeclaration true true = false := rfl
example : selfDeclaration false false = false := rfl
```

</details>

### [广西壮族自治区专利条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc)

索引公布日 2012-07-26。

> 第二十七条　具有下列情形之一且涉及专利技术的，申请人或者申报人应当向县级以上人民政府有关部门提交专利文献检索和评价报告，否则不予立项或者授奖：
> （一）申请政府资助重大科学技术研究开发、技术引进或者技术改造项目；
> （二）申报政府资助科学技术成果转化项目；
> （三）申报政府设立的科学技术奖。

[第 27 条 · 涉及专利技术的政府资助或科技奖申报 · 查看 Lean 形式化](广西壮族自治区专利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及专利技术的政府资助或科技奖申报。三类事项涉及专利技术时，缺少专利文献检索和评价报告阻却立项或授奖。 -/
inductive PatentTechnologyFiling where
  | majorFundedProject | fundedResultsConversion | governmentScienceAward | other
  deriving DecidableEq

def filingBlockedWithoutPatentReport (kind : PatentTechnologyFiling)
    (involvesPatent hasReport : Bool) : Bool :=
  involvesPatent && !hasReport && (kind != .other)

theorem awardBlockedWithoutReport :
    filingBlockedWithoutPatentReport .governmentScienceAward true false = true := by decide

example : filingBlockedWithoutPatentReport .fundedResultsConversion true false = true := by decide
example : filingBlockedWithoutPatentReport .majorFundedProject true true = false := by decide
example : filingBlockedWithoutPatentReport .governmentScienceAward false false = false := by decide
```

</details>

> 第二十八条　单位或者个人组织标注专利标记的商品进入商场、超市等市场流通领域销售，应当向相关单位提供专利登记簿副本，被许可实施人还应当提供专利实施许可合同，未提供的，相关单位不得为其提供相关服务。

[第 28 条 · 标注专利标记的商品进入市场销售 · 查看 Lean 形式化](广西壮族自治区专利条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标注专利标记的商品进入市场销售。未提供专利登记簿副本，或者被许可实施人未提供许可合同，相关单位不得提供相关服务。 -/
def patentMarketServiceBar (markedSale isLicensee hasRegisterCopy hasLicenseContract : Bool) : Bool :=
  markedSale && (!hasRegisterCopy || (isLicensee && !hasLicenseContract))

theorem marketServiceBarAppliesToLicenseeWithoutContract :
    patentMarketServiceBar true true true false = true := by decide

example : patentMarketServiceBar true false false true = true := by decide
example : patentMarketServiceBar true false true false = false := by decide
example : patentMarketServiceBar true true true true = false := by decide
```

</details>

### [广西壮族自治区个体工商户条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第十条　个体工商户的生产经营权益受法律保护，禁止任何组织和个人向个体工商户摊派。
> 个体工商户有权拒绝不出具财政部门统一印（监）制票据的收费和罚款，并向有关行政主管部门举报。

[第 10 条 · 不出具指定票据的收费和罚款 · 查看 Lean 形式化](广西壮族自治区个体工商户条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不出具指定票据的收费和罚款。个体工商户可拒绝没有财政部门统一印（监）制票据的收费或罚款，并向有关行政主管部门举报。 -/
def mayRefuseAndReport (fee fine uniformReceipt : Bool) : Bool :=
  (fee || fine) && !uniformReceipt

theorem mayRefuseAndReport_of_undocumentedCharge (fee fine uniformReceipt : Bool)
    (charge : fee = true ∨ fine = true) (receiptMissing : uniformReceipt = false) :
    mayRefuseAndReport fee fine uniformReceipt = true := by
  rcases charge with h | h
  · simp [mayRefuseAndReport, h, receiptMissing]
  · simp [mayRefuseAndReport, h, receiptMissing]

example : mayRefuseAndReport false true false = true := by decide
example : mayRefuseAndReport true false true = false := by decide
```

</details>

> 第十四条　个体工商户应当与其雇请的员工、招收的学徒依法签订书面劳动合同，缴纳社会保险费。不得向员工、学徒收取押金和扣押居民身份证等有效证件，不得以其他非法方式强制保持或者解除劳动关系。

[第 14 条 · 雇员和学徒的劳动合同及社会保险 · 查看 Lean 形式化](广西壮族自治区个体工商户条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 雇员和学徒的劳动合同及社会保险。个体工商户应依法与雇请的员工、招收的学徒签订书面劳动合同并缴纳社会保险费。 -/
def laborObligationsMet (employee apprentice writtenContract insurancePaid : Bool) : Bool :=
  !(employee || apprentice) || (writtenContract && insurancePaid)

theorem laborObligations_requireBoth (employee apprentice writtenContract insurancePaid : Bool)
    (covered : employee = true ∨ apprentice = true) :
    laborObligationsMet employee apprentice writtenContract insurancePaid = true ↔
      writtenContract = true ∧ insurancePaid = true := by
  rcases covered with h | h
  · simp [laborObligationsMet, h]
  · simp [laborObligationsMet, h]

example : laborObligationsMet false true true true = true := by decide
example : laborObligationsMet true false true false = false := by decide
```

</details>

### [广西壮族自治区中医药条例](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48)

索引公布日 2021-05-26，施行日 2021-07-01。

> 第十一条　县级以上人民政府应当统筹安排中医医疗机构的设置和布局，并将中医医疗机构建设纳入医疗机构设置规划。
> 以壮族、瑶族等少数民族为主的少数民族聚居区县级以上人民政府应当将有民族特色和优势的医疗机构的设置和布局纳入医疗机构设置规划。
> 设区的市人民政府应当至少举办一所三级中医医疗机构；县级人民政府应当至少举办一所中医医院。
> 合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药主管部门的意见。

[第 11 条 · 政府举办的中医医疗机构调整 · 查看 Lean 形式化](广西壮族自治区中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办的中医医疗机构调整。合并、撤销或者改变政府举办机构的中医医疗性质，应征求上一级政府中医药主管部门意见。 -/
inductive InstitutionChange where
  | merger | withdrawal | changeOfMedicalNature | other

def consultationRequired (governmentRun : Bool) (change : InstitutionChange) : Bool :=
  governmentRun && (match change with
    | .merger | .withdrawal | .changeOfMedicalNature => true
    | .other => false)

theorem withdrawal_requires_consultation :
    consultationRequired true .withdrawal = true := rfl

example : consultationRequired true .changeOfMedicalNature = true := rfl
example : consultationRequired false .merger = false := rfl
example : consultationRequired true .other = false := rfl
```

</details>

> 第三十九条　县级以上人民政府知识产权管理部门应当加强对中医药知识产权的管理和保护工作，指导和帮助相关组织或者个人申请中医药专利、地理标志产品、植物新品种、注册商标等知识产权。
> 中医药的知识产权可以依法转让，也可以作价出资，参与开发和分配。
> 未经权利人许可，任何单位和个人不得披露、使用或者许可他人使用权利人的中医药知识产权。

[第 39 条 · 中医药知识产权的权利人许可 · 查看 Lean 形式化](广西壮族自治区中医药条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医药知识产权的权利人许可。未经权利人许可，不得披露、使用或者许可他人使用其知识产权。 -/
def prohibitedRightsConduct (ownerConsent disclosure use sublicense : Bool) : Bool :=
  !ownerConsent && (disclosure || use || sublicense)

theorem unapproved_sublicensing_is_prohibited (disclosure use : Bool) :
    prohibitedRightsConduct false disclosure use true = true := by
  cases disclosure <;> cases use <;> rfl

example : prohibitedRightsConduct false true false false = true := rfl
example : prohibitedRightsConduct true false true false = false := rfl
example : prohibitedRightsConduct false false false false = false := rfl
```

</details>

### [广西壮族自治区中小企业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621)

索引公布日 2024-07-25，施行日 2024-10-01。

> 第四十五条　中小企业有关行业组织应当依法反映企业诉求，维护中小企业合法权益，加强行业指导和自律管理，为中小企业提供信息咨询、宣传培训、权益保护、纠纷处理等方面的服务。
> 除法律法规另有规定外，中小企业有关行业组织应当坚持入会自愿、退会自由的原则，不得强制或者变相强制中小企业入会、阻碍退会，不得以政府名义或者以政府委托事项等为由擅自设立收费项目、提高收费标准。

[第 45 条 · 第二款入会及退会限制 · 查看 Lean 形式化](广西壮族自治区中小企业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款入会及退会限制。除法律法规另有规定外，中小企业有关行业组织不得强制或变相强制中小企业入会，不得阻碍退会。 -/
def membershipInterferenceRestricted
    (legalException directCoercion indirectCoercion obstructsWithdrawal : Bool) : Bool :=
  !legalException && (directCoercion || indirectCoercion || obstructsWithdrawal)

theorem membershipInterferenceTriggersRestriction
    (directCoercion indirectCoercion obstructsWithdrawal : Bool) :
    membershipInterferenceRestricted false directCoercion indirectCoercion obstructsWithdrawal =
      (directCoercion || indirectCoercion || obstructsWithdrawal) := rfl

example : membershipInterferenceRestricted false false true false = true := rfl
example : membershipInterferenceRestricted true true false false = false := rfl
example : membershipInterferenceRestricted false false false false = false := rfl
```

</details>

> 第五十一条　县级以上人民政府有关部门在各自职责范围内，对中小企业发展专项资金、中小企业发展基金的管理和使用情况进行监督，对截留、挤占、挪用、侵占、贪污中小企业发展专项资金、中小企业发展基金等行为依法进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。

[第 51 条 · 专项资金和发展基金违法行为查处及刑事责任 · 查看 Lean 形式化](广西壮族自治区中小企业促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金和发展基金违法行为查处及刑事责任。对条文列举的专项资金或发展基金违法行为依法查处并对直接责任人员依法给予处分。构成犯罪的依法追究刑事责任。 -/
def fundMisuseMeasures
    (isSpecialFund isDevelopmentFund listedMisuse constitutesCrime : Bool) : Bool × Bool :=
  let coveredMisuse := (isSpecialFund || isDevelopmentFund) && listedMisuse
  (coveredMisuse, coveredMisuse && constitutesCrime)

theorem coveredCriminalMisuseTriggersBothMeasures
    (isSpecialFund isDevelopmentFund : Bool)
    (covered : (isSpecialFund || isDevelopmentFund) = true) :
    fundMisuseMeasures isSpecialFund isDevelopmentFund true true = (true, true) := by
  simp [fundMisuseMeasures, covered]

example : fundMisuseMeasures true false true true = (true, true) := rfl
example : fundMisuseMeasures false true true false = (true, false) := rfl
example : fundMisuseMeasures false false true true = (false, false) := rfl
```

</details>

### [广西壮族自治区乡、民族乡、镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c)

索引公布日 2022-05-13，施行日 2022-05-13。

> 第二十四条　乡、民族乡、镇人民代表大会举行会议时，主席团或者五分之一以上代表联名，可以提出对主席、副主席，乡长、副乡长，镇长、副镇长的罢免案，由主席团提请大会审议。

[第 24 条 · 开会期间的罢免案提案主体 · 查看 Lean 形式化](广西壮族自治区乡、民族乡、镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开会期间的罢免案提案主体。主席团可以提出，代表联名人数须不少于全体代表五分之一。 -/
def removalProposalAllowed (inSession byPresidium : Bool) (signers total : Nat) : Prop :=
  inSession = true ∧ (byPresidium = true ∨ 0 < total ∧ signers ≤ total ∧ total ≤ 5 * signers)
theorem fiveOfTwentyOneMayPropose : removalProposalAllowed true false 5 21 := by
  unfold removalProposalAllowed
  decide
example : removalProposalAllowed true true 0 21 := by
  unfold removalProposalAllowed
  decide
example : ¬ removalProposalAllowed true false 4 21 := by
  unfold removalProposalAllowed
  decide
example : ¬ removalProposalAllowed false true 0 21 := by
  unfold removalProposalAllowed
  decide
```

</details>

> 第三十一条　主席团会议每季度至少举行一次，有三分之二以上的主席团成员出席，始得举行。主席团的决定，以主席团全体成员的过半数通过。

[第 31 条 · 主席团季度会议频率、出席门槛和决定通过门槛 · 查看 Lean 形式化](广西壮族自治区乡、民族乡、镇人民代表大会工作条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团季度会议频率、出席门槛和决定通过门槛。每季度至少开会一次。举行会议至少需三分之二成员出席，通过决定须获全体成员过半数同意。 -/
def quarterlyMeetingFrequency (meetings : Nat) : Prop :=
  1 ≤ meetings
def presidiumQuorum (attendance members : Nat) : Prop :=
  0 < members ∧ attendance ≤ members ∧ 2 * members ≤ 3 * attendance
def presidiumDecisionPasses (attendance approvals members : Nat) : Prop :=
  presidiumQuorum attendance members ∧ approvals ≤ attendance ∧ members < 2 * approvals
theorem sixPresentFiveApproveOfNine :
    quarterlyMeetingFrequency 1 ∧ presidiumDecisionPasses 6 5 9 := by
  unfold quarterlyMeetingFrequency presidiumDecisionPasses presidiumQuorum
  decide
example : ¬ presidiumDecisionPasses 5 5 9 := by
  unfold presidiumDecisionPasses presidiumQuorum
  decide
example : ¬ presidiumDecisionPasses 6 4 8 := by
  unfold presidiumDecisionPasses presidiumQuorum
  decide
```

</details>

### [广西壮族自治区产品质量监督管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第十条　承担产品质量检验工作的产品质量检验机构，应当执行产品质量检验规范和标准，抽样检验的产品数量应当符合国家和自治区市场监督管理部门的有关规定，并出具抽样单。
> 承担产品质量检验工作的产品质量检验机构，在检验前应当妥善保管已抽取的样品，保持其原有状况。检验后的样品，除已正常耗损或者国家和自治区另有规定外，应当全部返还被检查人。
> 承担产品质量检验工作的机构和人员，应当依法按照有关标准，客观、公正地出具检验结果。

[第 10 条 · 第二款检验后样品返还 · 查看 Lean 形式化](广西壮族自治区产品质量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款检验后样品返还。样品正常耗损或国家、自治区另有规定时排除一般返还要求。 -/
def sampleReturnRequired (consumedNormally nationalException regionalException : Bool) : Bool :=
  !(consumedNormally || nationalException || regionalException)

theorem returnRequiredWithoutExceptions :
    sampleReturnRequired false false false = true := by decide

example : sampleReturnRequired true false false = false := by decide
example : sampleReturnRequired false false true = false := by decide
```

</details>

> 第十二条　承担产品质量检验工作的产品质量检验机构，应当按照市场监督管理部门规定的期限报告检验结果。市场监督管理部门应当在收到检验结果之日起七日内将结果通知被检查人。
> 生产者、销售者对检验结果有异议的，可以在收到检验结果之日起十五日内向实施监督检查的市场监督管理部门或者其上级市场监督管理部门申请复检。

[第 12 条 · 第二款复检申请 · 查看 Lean 形式化](广西壮族自治区产品质量监督管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款复检申请。生产者或销售者收到结果后有异议，在十五日内向原检查机关或其上级申请复检。 -/
def mayRequestReinspection (producer seller disputes inspectingAgency superiorAgency : Bool)
    (elapsedDays : Nat) : Bool :=
  (producer || seller) && disputes && (inspectingAgency || superiorAgency) &&
    decide (elapsedDays ≤ 15)

theorem reinspectionDeadlineBoundary :
    mayRequestReinspection true false true true false 15 = true ∧
    mayRequestReinspection true false true true false 16 = false := by decide

example : mayRequestReinspection false true true false true 10 = true := by decide
example : mayRequestReinspection false true true false false 10 = false := by decide
```

</details>

### [广西壮族自治区人力资源市场条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4)

索引公布日 2022-03-24，施行日 2022-05-01。

> 第二十八条　经营性人力资源服务机构设立分支机构的，应当自设立登记办理完毕之日起十五日内，书面报告分支机构所在地县级人民政府人力资源社会保障行政部门。
> 分支机构从事职业中介活动的，县级人民政府人力资源社会保障行政部门不得要求重复申请人力资源服务行政许可。

[第 28 条 · 第一款的分支机构设立书面报告 · 查看 Lean 形式化](广西壮族自治区人力资源市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的分支机构设立书面报告。登记完毕后十五日内书面报告分支机构所在地县级人社部门。 -/
def branchReportCompliant (daysAfterRegistration : Nat) (written localCountyDepartment : Bool) : Prop :=
  daysAfterRegistration ≤ 15 ∧ written = true ∧ localCountyDepartment = true

theorem branchReportRequirements (daysAfterRegistration : Nat) (written localCountyDepartment : Bool)
    (h : branchReportCompliant daysAfterRegistration written localCountyDepartment) :
    daysAfterRegistration ≤ 15 ∧ written = true ∧ localCountyDepartment = true := h

example : branchReportCompliant 15 true true := by unfold branchReportCompliant; decide
example : ¬ branchReportCompliant 16 true true := by unfold branchReportCompliant; decide
example : ¬ branchReportCompliant 5 true false := by unfold branchReportCompliant; decide
```

</details>

> 第二十九条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自变更登记或者注销登记办理完毕之日起十五日内，书面报告登记地的设区的市或者县级人民政府人力资源社会保障行政部门。

[第 29 条 · 变更或终止经营后的书面报告 · 查看 Lean 形式化](广西壮族自治区人力资源市场条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更或终止经营后的书面报告。名称、住所或法定代表人变更以及终止经营触发报告；期限从相应变更或注销登记办理完毕起算。 -/
inductive RegistrationEvent where
  | nameChange | addressChange | representativeChange | businessTermination | other

def registeredChangeTriggersReport : RegistrationEvent → Prop
  | .nameChange | .addressChange | .representativeChange | .businessTermination => True
  | .other => False

def changeReportCompliant (event : RegistrationEvent) (daysAfterRegistration : Nat)
    (written registrationLocalDepartment : Bool) : Prop :=
  registeredChangeTriggersReport event →
    daysAfterRegistration ≤ 15 ∧ written = true ∧ registrationLocalDepartment = true

theorem registeredChangeRequiresWrittenReport (event : RegistrationEvent) (daysAfterRegistration : Nat)
    (written registrationLocalDepartment : Bool)
    (trigger : registeredChangeTriggersReport event)
    (compliant : changeReportCompliant event daysAfterRegistration written registrationLocalDepartment) :
    daysAfterRegistration ≤ 15 ∧ written = true ∧ registrationLocalDepartment = true :=
  compliant trigger

example : changeReportCompliant .businessTermination 15 true true := by
  unfold changeReportCompliant registeredChangeTriggersReport
  decide
example : ¬ changeReportCompliant .addressChange 4 false true := by
  unfold changeReportCompliant registeredChangeTriggersReport
  decide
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

### [广西壮族自治区人民代表大会代表建议、批评和意见工作条例](https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582)

索引公布日 2020-11-26，施行日 2021-01-01。

> 第三十条　承办单位应当自代表建议、批评和意见交办之日起三个月内将办理情况书面答复代表；遇有特殊情况，或者代表建议、批评和意见涉及面广、处理难度大的，应当自代表建议、批评和意见交办之日起六个月内书面答复代表。
> 代表提出或者经代表同意，代表建议、批评和意见可以由承办单位研究参考，不再书面答复。

[第 30 条 · 书面答复期限及研究参考例外 · 查看 Lean 形式化](广西壮族自治区人民代表大会代表建议、批评和意见工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面答复期限及研究参考例外。通常自交办之日起三个月内书面答复。特殊情况或者涉及面广且处理难度大时为六个月。依代表提出或同意采用研究参考方式时，无需书面答复。 -/
def writtenReplyDeadline (requestedReference consentedReference handledAsReference specialCase wideScope difficult : Bool) : Option Nat :=
  if handledAsReference && (requestedReference || consentedReference) then none
  else if specialCase || (wideScope && difficult) then some 6
  else some 3

theorem specialCaseHasSixMonthDeadline (requested consented wide difficult : Bool) :
    writtenReplyDeadline requested consented false true wide difficult = some 6 := by
  rfl

example : writtenReplyDeadline false false false false true false = some 3 := by decide
example : writtenReplyDeadline false false false false true true = some 6 := by decide
example : writtenReplyDeadline false true true true false false = none := by decide
example : writtenReplyDeadline false false true true false false = some 6 := by decide
```

</details>

> 第四十七条　在自治区人民代表大会会议期间，代表可以就代表建议、批评和意见的办理工作向承办单位提出询问；代表十人以上联名可以就代表建议、批评和意见的办理工作书面提出对承办单位的质询案。
> 在自治区人民代表大会常务委员会会议期间，自治区人民代表大会常务委员会组成人员五人以上联名可以就代表建议、批评和意见办理工作书面提出对承办单位的质询案。

[第 47 条 · 办理工作书面质询案 · 查看 Lean 形式化](广西壮族自治区人民代表大会代表建议、批评和意见工作条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理工作书面质询案。自治区人民代表大会和其常务委员会会议期间，由相应身份人员达到规定人数并书面联名，方符合书面质询案的提出条件。 -/
def canSubmitWrittenInquiry
    (duringMeeting committeeMeeting signersHaveRequiredRole inWriting : Bool)
    (signers : Nat) : Prop :=
  duringMeeting = true ∧ signersHaveRequiredRole = true ∧ inWriting = true ∧
    (if committeeMeeting then 5 else 10) ≤ signers

theorem fiveCommitteeMembersCanSubmitInquiry :
    canSubmitWrittenInquiry true true true true 5 := by
  unfold canSubmitWrittenInquiry
  decide

example : canSubmitWrittenInquiry true false true true 10 := by
  unfold canSubmitWrittenInquiry
  decide
example : ¬ canSubmitWrittenInquiry true false true true 9 := by
  unfold canSubmitWrittenInquiry
  decide
example : ¬ canSubmitWrittenInquiry true true false true 5 := by
  unfold canSubmitWrittenInquiry
  decide
example : ¬ canSubmitWrittenInquiry true true true false 5 := by
  unfold canSubmitWrittenInquiry
  decide
```

</details>

### [广西壮族自治区人民代表大会代表视察办法](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第八条　集中视察和专题视察活动的具体组织单位应当在视察活动结束后十五日内，向自治区人民代表大会常务委员会提交视察报告。

[第 8 条 · 集中视察和专题视察的视察报告提交 · 查看 Lean 形式化](广西壮族自治区人民代表大会代表视察办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中视察和专题视察的视察报告提交。具体组织单位须在活动结束后十五日内向自治区人大常委会提交视察报告。 -/
def centralInspectionReport (daysAfterEnd : Nat) (sentToRegionalCommittee : Bool) : Prop :=
  daysAfterEnd ≤ 15 ∧ sentToRegionalCommittee = true

theorem centralInspectionReportRequirements (days : Nat) (sent : Bool)
    (h : centralInspectionReport days sent) : days ≤ 15 ∧ sent = true :=
  h

example : centralInspectionReport 15 true := by unfold centralInspectionReport; decide
example : ¬ centralInspectionReport 16 true := by unfold centralInspectionReport; decide
example : ¬ centralInspectionReport 12 false := by unfold centralInspectionReport; decide
```

</details>

> 第九条　代表小组进行视察，由代表小组组长同所在地的设区的市人民代表大会常务委员会研究安排视察的内容、时间以及单位。代表小组应当在视察活动结束后三十日内，向所在地的设区的市人民代表大会常务委员会提交视察报告，并抄送自治区人民代表大会常务委员会代表工作机构。

[第 9 条 · 代表小组视察报告的期限、提交及抄送 · 查看 Lean 形式化](广西壮族自治区人民代表大会代表视察办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表小组视察报告的期限、提交及抄送。代表小组应当在视察结束后三十日内向所在地的设区的市人大常委会提交报告，并抄送自治区人大常委会代表工作机构。 -/
def groupInspectionReport (daysAfterEnd : Nat) (filedWithLocalCity copiedToRegionalOffice : Bool) : Prop :=
  daysAfterEnd ≤ 30 ∧ filedWithLocalCity = true ∧ copiedToRegionalOffice = true

theorem groupInspectionRequiresCopy (days : Nat) (filed copied : Bool)
    (h : groupInspectionReport days filed copied) : copied = true :=
  h.2.2

example : groupInspectionReport 30 true true := by unfold groupInspectionReport; decide
example : ¬ groupInspectionReport 31 true true := by unfold groupInspectionReport; decide
example : ¬ groupInspectionReport 29 true false := by unfold groupInspectionReport; decide
```

</details>

### [广西壮族自治区人民代表大会代表议案工作规则](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2)

索引公布日 2008-11-28。

> 第二条　本规则所称代表议案，是指在自治区人民代表大会会议期间，大会主席团决定的议案截止时间前，由自治区人民代表大会代表十人以上联名或者一个代表团向自治区人民代表大会提出属于自治区人民代表大会及其常务委员会职权范围内的议事原案。

[第 2 条 · 自治区人民代表大会代表议案的提出资格 · 查看 Lean 形式化](广西壮族自治区人民代表大会代表议案工作规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人民代表大会代表议案的提出资格。须在会议期间、主席团所定截止时间前，向自治区人民代表大会提出其或常委会职权内的议事原案，并由至少十名代表联名或一个代表团提出。 -/
def representativeMotion (duringSession beforeDeadline submittedToCongress withinPowers delegation : Bool)
    (cosponsors : Nat) : Prop :=
  duringSession = true ∧ beforeDeadline = true ∧ submittedToCongress = true ∧
    withinPowers = true ∧ (10 ≤ cosponsors ∨ delegation = true)

theorem tenCosponsorsQualify :
    representativeMotion true true true true false 10 := by
  unfold representativeMotion
  decide

example : representativeMotion true true true true true 0 := by
  unfold representativeMotion
  decide

example : ¬ representativeMotion true true true true false 9 := by
  unfold representativeMotion
  decide
```

</details>

> 第十五条　议案审查委员会应当在议案截止时间后的二日内召开会议，对代表议案进行审查后，向自治区人民代表大会主席团提出关于议案处理意见的报告。
> 议案审查委员会会议有三分之二以上组成人员出席，始得举行。会议由主任委员主持，主任委员因故不能出席会议的，由其委托的副主任委员主持。
> 对代表议案的处理意见，以议案审查委员会全体组成人员的过半数通过。

[第 15 条 · 议案审查委员会会议出席与处理意见表决门槛 · 查看 Lean 形式化](广西壮族自治区人民代表大会代表议案工作规则.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案审查委员会会议出席与处理意见表决门槛。出席人数须达到全体组成人员三分之二，赞成人数须超过全体组成人员半数。 -/
def reviewThresholds (members present approving : Nat) : Prop :=
  3 * present ≥ 2 * members ∧ 2 * approving > members

theorem sixAttendFiveApprove : reviewThresholds 9 6 5 := by
  unfold reviewThresholds
  decide

example : reviewThresholds 6 4 4 := by
  unfold reviewThresholds
  decide

example : ¬ reviewThresholds 6 4 3 := by
  unfold reviewThresholds
  decide

example : ¬ reviewThresholds 9 5 5 := by
  unfold reviewThresholds
  decide
```

</details>

### [广西壮族自治区人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c)

索引公布日 2022-09-23，施行日 2022-09-23。

> 第十四条　自治区主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长提请的人事任免案，应当在常委会举行会议的十日以前向常委会提出，由主任会议决定提请常委会会议审议。个别特殊情况不能按时提出的，提请人应当向主任会议作出说明，经主任会议同意后，可以列入常委会当次会议议程。

[第 14 条 · 四类提请人的常委会人事任免案 · 查看 Lean 形式化](广西壮族自治区人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类提请人的常委会人事任免案。通常须在会议十日以前提出，由主任会议决定提请审议；特殊情况逾期的，说明并经同意后可以列入当次议程。 -/
def agendaRoute (daysBefore : Nat) (special explained approved : Bool) : Bool :=
  decide (10 ≤ daysBefore) && approved ||
    (decide (daysBefore < 10) && special && explained && approved)

theorem lateAgendaRequirements (d : Nat) (h : d < 10) (s e a : Bool) :
    agendaRoute d s e a = (s && e && a) := by
  simp [agendaRoute, h, Nat.not_le.mpr h]

example : agendaRoute 9 true true true = true := by decide
example : agendaRoute 9 true false true = false := by decide
example : agendaRoute 10 false false true = true := by decide
```

</details>

> 第二十一条　提请常委会任命的人选未获通过的，有关机关经过进一步研究后，提请人可以再次向常委会提请。连续两次未获通过的，在本届常委会任期内，不得再提请为同一职务的人选。

[第 21 条 · 常委会任命人选再次提请 · 查看 Lean 形式化](广西壮族自治区人民代表大会常务委员会人事任免办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会任命人选再次提请。未获通过后经研究可以再次提请；连续两次未获通过的，同届对同一职务禁止再次提请。 -/
def mayRenewNomination (consecutiveFailures : Nat) (studied sameTerm samePost : Bool) : Bool :=
  decide (0 < consecutiveFailures) && studied &&
    !(decide (2 ≤ consecutiveFailures) && sameTerm && samePost)

theorem twoFailuresBarRenewal (n : Nat) (h : 2 ≤ n) (studied : Bool) :
    mayRenewNomination n studied true true = false := by
  simp [mayRenewNomination, h]

example : mayRenewNomination 1 true true true = true := by decide
example : mayRenewNomination 2 true true true = false := by decide
```

</details>

### [广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法](https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb)

索引公布日 2022-09-23，施行日 2022-09-23。

> 第十条　常委会和其他国家机关应当认真听取、研究、吸纳代表的意见建议。对代表出席自治区人民代表大会会议发表的审议意见、列席常委会会议提出的意见建议，能在会议期间反馈的，应当及时向代表反馈；会议期间不能及时反馈的，应当向代表说明情况，会后认真研究并及时反馈。

[第 10 条 · 两类会议意见的反馈 · 查看 Lean 形式化](广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类会议意见的反馈。可在会期反馈时须及时反馈。不能及时反馈时须说明情况并在会后研究和及时反馈。 -/
def feedbackCompliant (coveredOpinion canReplyDuring timelyDuring explained studiedAfter timelyAfter : Bool) : Bool :=
  !coveredOpinion ||
    if canReplyDuring then timelyDuring else explained && studiedAfter && timelyAfter

theorem noExplanationFailsDeferredFeedback (studiedAfter timelyAfter : Bool) :
    feedbackCompliant true false false false studiedAfter timelyAfter = false := by
  rfl

example : feedbackCompliant true true true false false false = true := by decide
example : feedbackCompliant true false false true true true = true := by decide
example : feedbackCompliant true false false false true true = false := by decide
```

</details>

> 第十三条　代表来访、来信向常委会组成人员反映的情况和问题，由常委会代表工作机构统一按照有关规定转相关部门处理，并督促承办部门将处理结果书面答复代表；对代表反映的重大问题，常委会代表工作机构应当及时向常委会主任会议报告。

[第 13 条 · 代表来信来访反映问题 · 查看 Lean 形式化](广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表来信来访反映问题。符合条件的问题应转有关部门并督促书面答复。重大问题还须及时报告主任会议。 -/
def handlingCompliant (reportedByVisitOrLetter toCommitteeMember major forwarded urgedWrittenReply timelyReport : Bool) : Bool :=
  !(reportedByVisitOrLetter && toCommitteeMember) ||
    (forwarded && urgedWrittenReply && (!major || timelyReport))

theorem majorIssueRequiresTimelyReport :
    handlingCompliant true true true true true false = false := by decide

example : handlingCompliant true true false true true false = true := by decide
example : handlingCompliant true true true true true true = true := by decide
example : handlingCompliant true true false true false false = false := by decide
```

</details>

### [广西壮族自治区人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014)

索引公布日 2022-09-23，施行日 2022-09-23。

> 第十一条　常委会举行会议，常委会办事机构应当在会议举行的十日前，将开会日期、建议会议讨论的主要事项通知常委会组成人员和列席会议的人员。临时召集的常委会会议，可以临时通知。
> 常委会办事机构应当在常委会会议举行的七日前，将会议审议的议案以及说明、工作报告等有关文件和材料发送常委会组成人员。临时召开的常委会会议除外。

[第 11 条 · 常规会议的通知和材料发送期限 · 查看 Lean 形式化](广西壮族自治区人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常规会议的通知和材料发送期限。会议日期及主要事项提前十日通知，议案等材料提前七日发送；临时会议不受这两个提前期限限制。 -/
def meetingLeadTimesMet (temporary : Bool) (noticeDays materialDays : Nat) : Prop :=
  temporary = true ∨ (10 ≤ noticeDays ∧ 7 ≤ materialDays)

theorem regular_meeting_lead_times (noticeDays materialDays : Nat) :
    meetingLeadTimesMet false noticeDays materialDays ↔
      10 ≤ noticeDays ∧ 7 ≤ materialDays := by
  simp [meetingLeadTimesMet]

example : meetingLeadTimesMet false 10 7 := by
  unfold meetingLeadTimesMet
  decide

example : ¬ meetingLeadTimesMet false 10 6 := by
  unfold meetingLeadTimesMet
  decide

example : meetingLeadTimesMet true 0 0 := by
  unfold meetingLeadTimesMet
  decide
```

</details>

> 第三十条　提案人或者常委会组成人员五人以上联名，可以提出对议案的修正案。
> 修正案应当采用书面形式，并附有修正草案及说明。

[第 30 条 · 提出议案修正案的主体与材料 · 查看 Lean 形式化](广西壮族自治区人民代表大会常务委员会议事规则.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出议案修正案的主体与材料。提案人可提出修正案，常委会组成人员也可五人以上联名提出。修正案须采用书面形式并附修正草案与说明。 -/
def amendmentMeetsRequirements (fromProposer : Bool) (jointMembers : Nat)
    (written hasDraft hasExplanation : Bool) : Prop :=
  (fromProposer = true ∨ 5 ≤ jointMembers) ∧
    written = true ∧ hasDraft = true ∧ hasExplanation = true

theorem joint_amendment_minimum (jointMembers : Nat) :
    amendmentMeetsRequirements false jointMembers true true true ↔
      5 ≤ jointMembers := by
  simp [amendmentMeetsRequirements]

example : amendmentMeetsRequirements false 5 true true true := by
  unfold amendmentMeetsRequirements
  decide

example : ¬ amendmentMeetsRequirements false 4 true true true := by
  unfold amendmentMeetsRequirements
  decide

example : ¬ amendmentMeetsRequirements true 0 true false true := by
  unfold amendmentMeetsRequirements
  decide
```

</details>

### [广西壮族自治区企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十二条　协商双方可以书面聘请本企业以外的专业人员作为本方的协商代表，但聘请人数不得超过本方代表总数的三分之一。

[第 12 条 · 书面聘请企业外专业人员的数量上限 · 查看 Lean 形式化](广西壮族自治区企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面聘请企业外专业人员的数量上限。聘请人数的三倍不得超过本方代表总数。 -/
def externalRepCap (total hired : Nat) : Prop := 3 * hired ≤ total

theorem externalCapForSix (hired : Nat) :
    externalRepCap 6 hired ↔ hired ≤ 2 := by
  unfold externalRepCap
  omega

example : externalRepCap 6 2 := by unfold externalRepCap; decide
example : ¬ externalRepCap 6 3 := by unfold externalRepCap; decide
```

</details>

> 第十九条　协商双方协商确定的劳动定额标准，应当是本企业相同岗位百分之九十以上的职工在法定工作时间内、正常劳动条件下能够完成的工作量。

[第 19 条 · 同岗位职工完成劳动定额的比例 · 查看 Lean 形式化](广西壮族自治区企业工资集体协商条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同岗位职工完成劳动定额的比例。把可在法定工作时间和正常劳动条件下完成定额的人数作为分子。 -/
def quotaThreshold (total able : Nat) : Prop :=
  0 < total ∧ able ≤ total ∧ 9 * total ≤ 10 * able

theorem quotaForTen (able : Nat) :
    quotaThreshold 10 able ↔ 9 ≤ able ∧ able ≤ 10 := by
  unfold quotaThreshold
  omega

example : quotaThreshold 10 9 := by unfold quotaThreshold; decide
example : ¬ quotaThreshold 10 8 := by unfold quotaThreshold; decide
```

</details>

### [广西壮族自治区企业投资项目承诺制规定](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab)

索引公布日 2022-07-28，施行日 2022-09-01。

> 第十四条　县级以上人民政府应当按照方便企业投资的原则，梳理并公布统一的实行企业投资项目承诺制容缺受理申请材料的范围。对主要申报材料齐全且符合法定形式要件，缺项材料在容缺受理申请材料的范围内的企业投资项目报建审批申请，县级以上人民政府有关部门应当先行受理，并一次性告知企业需要补充、更正的材料及补交、更正期限。

[第 14 条 · 企业投资项目报建审批申请 · 查看 Lean 形式化](广西壮族自治区企业投资项目承诺制规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业投资项目报建审批申请。主要材料齐全且符合法定形式，缺项均在公布的容缺范围内时，应先行受理并一次性告知补充更正的材料和期限。 -/
def provisionalAcceptance (mainComplete lawfulForm allOmissionsListed : Bool) : Bool :=
  mainComplete && lawfulForm && allOmissionsListed

theorem defectiveFormBlocksAcceptance (complete listed : Bool) :
    provisionalAcceptance complete false listed = false := by
  cases complete <;> rfl

example : provisionalAcceptance true true true = true := rfl
example : provisionalAcceptance true true false = false := rfl
```

</details>

> 第十七条　项目竣工后，应当组织验收，根据项目技术方案、联合验收意见和全过程监管记录等组织综合评估，复核企业是否兑现承诺事项。
> 属于企业自主验收的事项，由企业组织完成验收并向县级以上人民政府有关部门备案。
> 属于政府有关部门验收的事项，由企业通过广西数字政务一体化平台在自治区工程建设项目审批管理系统提出竣工验收申请，有关部门在规定时限内完成联合验收。验收合格的，投入运行；验收不合格的，限期整改。

[第 17 条 · 企业投资项目政府联合竣工验收 · 查看 Lean 形式化](广西壮族自治区企业投资项目承诺制规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业投资项目政府联合竣工验收。政府有关部门完成联合验收后，合格则投入运行，不合格则限期整改。 -/
def jointInspectionOutcome (completed passed : Bool) : Bool × Bool :=
  (completed && passed, completed && !passed)

theorem completedInspectionHasExclusiveOutcome (passed : Bool) :
    (jointInspectionOutcome true passed).1 = !(jointInspectionOutcome true passed).2 := by
  cases passed <;> rfl

example : jointInspectionOutcome true true = (true, false) := rfl
example : jointInspectionOutcome true false = (false, true) := rfl
```

</details>

### [广西壮族自治区企业民主管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7)

索引公布日 2012-07-26。

> 第十七条　职工代表由职工民主选举产生。选举单位三分之二以上职工参加投票，选举有效，代表候选人获得应参加投票的职工过半数同意，方可当选。
> 规模较大、职工人数较多的企业，可以以分公司、分厂、车间为单位，设立选区选举代表。

[第 17 条 · 职工代表候选人的票数门槛 · 查看 Lean 形式化](广西壮族自治区企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工代表候选人的票数门槛。参加投票的职工达到应参加人数的三分之二，同意票超过应参加人数的一半。 -/
def meetsElectionThreshold (eligible voters approvals : Nat) : Prop :=
  2 * eligible ≤ 3 * voters ∧ eligible < 2 * approvals

theorem halfApprovalInsufficient {eligible voters approvals : Nat}
    (h : 2 * approvals = eligible) :
    ¬ meetsElectionThreshold eligible voters approvals := by
  intro result
  have majority := result.2
  rw [h] at majority
  exact (Nat.lt_irrefl _) majority

example : meetsElectionThreshold 60 40 31 := by unfold meetsElectionThreshold; decide
example : ¬ meetsElectionThreshold 60 39 31 := by unfold meetsElectionThreshold; decide
example : ¬ meetsElectionThreshold 60 40 30 := by unfold meetsElectionThreshold; decide
```

</details>

> 第二十七条　职工（代表）大会在闭会期间遇有重大事项，经企业法定代表人、工会或者三分之一以上职工（代表）提议，可以召开职工（代表）大会临时会议。

[第 27 条 · 闭会期间的临时职工（代表）大会 · 查看 Lean 形式化](广西壮族自治区企业民主管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间的临时职工（代表）大会。闭会期间遇重大事项，法定代表人、工会或者至少三分之一职工（代表）提出建议时可以召开。 -/
def mayCallExtraordinaryMeeting (inRecess majorIssue employerProposal unionProposal : Prop)
    (total proposers : Nat) : Prop :=
  inRecess ∧ majorIssue ∧ (employerProposal ∨ unionProposal ∨ total ≤ 3 * proposers)

theorem employeeProposalSuffices {inRecess majorIssue : Prop} {total proposers : Nat}
    (recess : inRecess) (major : majorIssue) (threshold : total ≤ 3 * proposers) :
    mayCallExtraordinaryMeeting inRecess majorIssue False False total proposers :=
  ⟨recess, major, Or.inr (Or.inr threshold)⟩

example : mayCallExtraordinaryMeeting True True False False 90 30 := by
  unfold mayCallExtraordinaryMeeting
  decide

example : ¬ mayCallExtraordinaryMeeting True True False False 90 29 := by
  unfold mayCallExtraordinaryMeeting
  decide
```

</details>

### [广西壮族自治区体育场地管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56)

索引公布日 2012-03-23。

> 第十三条　未经体育行政主管部门或者体育场地的所属部门同意和土地管理部门、城市规划部门批准，任何单位和个人不得擅自改变体育场地的使用性质。

[第 13 条 · 体育场地使用性质变更 · 查看 Lean 形式化](广西壮族自治区体育场地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育场地使用性质变更。须取得两类同意之一及两个部门批准 -/
def changeApprovals (sportsConsent ownerDepartmentConsent landApproval planningApproval : Bool) : Bool :=
  (sportsConsent || ownerDepartmentConsent) && landApproval && planningApproval

theorem change_requires_consent_and_approvals
    (sportsConsent ownerDepartmentConsent landApproval planningApproval : Bool) :
    changeApprovals sportsConsent ownerDepartmentConsent landApproval planningApproval = true ↔
      (sportsConsent = true ∨ ownerDepartmentConsent = true) ∧
      landApproval = true ∧ planningApproval = true := by
  cases sportsConsent <;> cases ownerDepartmentConsent <;> cases landApproval <;>
    cases planningApproval <;> decide

example : changeApprovals false true true true = true := by decide
example : changeApprovals true false true false = false := by decide
```

</details>

> 第十七条　有关单位需要将公共体育场地临时移作他用的，须经当地体育行政主管部门同意后方可使用。
> 经批准临时使用公共体育场地的应当按期归还。在使用期间损坏场地的，使用者应当及时修复或者赔偿。

[第 17 条 · 有关单位获准临时使用公共体育场地 · 查看 Lean 形式化](广西壮族自治区体育场地管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关单位获准临时使用公共体育场地。须按期归还，发生损坏时应及时修复或赔偿 -/
def temporaryUseDutiesMet
    (returnedOnTime damaged repairedPromptly compensatedPromptly : Bool) : Bool :=
  returnedOnTime && (!damaged || repairedPromptly || compensatedPromptly)

theorem damaged_venue_requires_return_and_remedy (returned repaired compensated : Bool) :
    temporaryUseDutiesMet returned true repaired compensated = true ↔
      returned = true ∧ (repaired = true ∨ compensated = true) := by
  cases returned <;> cases repaired <;> cases compensated <;> decide

example : temporaryUseDutiesMet true true false true = true := by decide
example : temporaryUseDutiesMet true true false false = false := by decide
```

</details>

### [广西壮族自治区体育市场条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第七条　从事体育经营活动，应当具备下列条件:
> （一）有具体的体育经营项目;
> （二）有与体育经营项目相适应的资金;
> （三）有与体育经营项目相适应的场所和符合国家体育行政部门规定标准的体育器材、设施;
> （四）有与体育经营项目相适应的专业人员;
> （五）法律、法规规定的其他条件。

[第 7 条 · 体育经营活动的条件 · 查看 Lean 形式化](广西壮族自治区体育市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育经营活动的条件。具体项目、相适应的资金和场所、符合标准的器材设施、相适应的专业人员及其他法定条件须同时具备。 -/
def sportsBusinessEligible (project funding venue equipment personnel otherConditions : Bool) : Bool :=
  project && funding && venue && equipment && personnel && otherConditions

theorem notEligibleWithoutStandardEquipment (project funding venue personnel otherConditions : Bool) :
    sportsBusinessEligible project funding venue false personnel otherConditions = false := by
  simp [sportsBusinessEligible]

example : sportsBusinessEligible true true true true true true = true := by decide
example : sportsBusinessEligible true true true false true true = false := by decide
```

</details>

> 第十三条　经营者聘用的教练员、裁判员、救护人员等体育专业人员，应当取得体育行政部门或者国家认可的机构发放的相应资格证书。

[第 13 条 · 受聘体育专业人员的资格证书 · 查看 Lean 形式化](广西壮族自治区体育市场条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受聘体育专业人员的资格证书。相应资格证书可由体育行政部门或国家认可的机构发放。 -/
def hasSportsProfessionalCredential (issuedBySportsDepartment issuedByRecognizedInstitution : Bool) : Bool :=
  issuedBySportsDepartment || issuedByRecognizedInstitution

theorem unqualifiedWithoutEitherIssuer :
    hasSportsProfessionalCredential false false = false := by decide

example : hasSportsProfessionalCredential true false = true := by decide
example : hasSportsProfessionalCredential false true = true := by decide
example : hasSportsProfessionalCredential false false = false := by decide
```

</details>

### [广西壮族自治区促进散装水泥发展和应用条例](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f)

索引公布日 2021-05-26，施行日 2021-05-26。

> 第二十九条　违反本条例第十五条规定，预拌混凝土生产企业、预拌砂浆生产企业、水泥制品（构件）生产企业生产不使用或者不全部使用散装水泥的，由县级以上人民政府散装水泥主管部门责令改正，并处每吨袋装水泥二百元以上三百元以下的罚款。

[第 29 条 · 三类生产企业未全部使用散装水泥时的按吨罚款区间 · 查看 Lean 形式化](广西壮族自治区促进散装水泥发展和应用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类生产企业未全部使用散装水泥时的按吨罚款区间。袋装水泥用量大于零时，罚款总额应在用量乘以每吨二百元至三百元的闭区间内。模型使用整数吨和整数元。 -/
def baggedCementFineInRange (baggedTons fineYuan : Nat) : Prop :=
  0 < baggedTons ∧ 200 * baggedTons ≤ fineYuan ∧ fineYuan ≤ 300 * baggedTons

theorem threeTonsFineUpperBound : baggedCementFineInRange 3 900 := by
  unfold baggedCementFineInRange
  decide

example : baggedCementFineInRange 3 600 := by
  unfold baggedCementFineInRange
  decide

example : ¬ baggedCementFineInRange 3 901 := by
  unfold baggedCementFineInRange
  decide
```

</details>

> 第三十条　违反本条例第二十五条规定，水泥生产企业、预拌混凝土和预拌砂浆生产企业、水泥制品（构件）生产企业，以及依照本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设单位，不按照规定报送生产、销售、采购散装水泥、预拌混凝土、预拌砂浆的票据和相关资料的，由县级以上人民政府散装水泥主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。

[第 30 条 · 对所列主体未按规定报送票据及相关资料的罚款 · 查看 Lean 形式化](广西壮族自治区促进散装水泥发展和应用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对所列主体未按规定报送票据及相关资料的罚款。未按规定报送且在责令改正期限届满时仍未改正的，罚款为一万元至五万元。 -/
def reportingFineApplies (failedToReport correctedByDeadline : Bool) (fineYuan : Nat) : Prop :=
  failedToReport = true ∧ correctedByDeadline = false ∧
    10000 ≤ fineYuan ∧ fineYuan ≤ 50000

theorem timelyCorrectionPrecludesFine (failedToReport : Bool) (fineYuan : Nat) :
    ¬ reportingFineApplies failedToReport true fineYuan := by
  intro applicable
  exact Bool.noConfusion applicable.2.1

example : reportingFineApplies true false 50000 := by
  unfold reportingFineApplies
  decide

example : ¬ reportingFineApplies true false 9999 := by
  unfold reportingFineApplies
  decide
```

</details>

### [广西壮族自治区保护公民举报条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720)

索引公布日 2010-09-29。

> 第四条　受理举报机关接到公民以真实单位、姓名的举报后，应在十五日内答复举报人。属于本机关受理范围的举报，应告知举报人予以处理；不属于本机关受理范围的举报，应转有关机关处理，并告知举报人。

[第 4 条 · 实名举报的答复与转办 · 查看 Lean 形式化](广西壮族自治区保护公民举报条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实名举报的答复与转办。受理举报机关接到以真实单位、姓名提出的举报后，应于十五日内答复。属本机关受理范围的，告知举报人予以处理；否则转有关机关处理并告知举报人。 -/
def namedReportResponse (realUnit realName withinScope : Bool) (days : Nat)
    (notifyHandling referred notifyReferral : Bool) : Prop :=
  realUnit = true ∧ realName = true →
    days ≤ 15 ∧
      (if withinScope then notifyHandling = true
       else referred = true ∧ notifyReferral = true)

theorem named_report_outside_scope (days : Nat) (notifyHandling referred notifyReferral : Bool) :
    namedReportResponse true true false days notifyHandling referred notifyReferral ↔
      days ≤ 15 ∧ referred = true ∧ notifyReferral = true := by
  simp [namedReportResponse]

example : namedReportResponse true true false 15 false true true := by
  unfold namedReportResponse
  decide

example : ¬ namedReportResponse true true false 15 false true false := by
  unfold namedReportResponse
  decide
```

</details>

> 第六条　受理举报机关的工作人员与被举报人有利害关系，可能影响案件正确处理的，应当回避。

[第 6 条 · 工作人员回避 · 查看 Lean 形式化](广西壮族自治区保护公民举报条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员回避。受理举报机关工作人员与被举报人有利害关系，且可能影响案件正确处理时应回避。 -/
def reportStaffMustRecuse (hasInterest mayAffectHandling : Bool) : Bool :=
  hasInterest && mayAffectHandling

theorem recusal_requires_possible_impact (hasInterest : Bool) :
    reportStaffMustRecuse hasInterest false = false := by
  cases hasInterest <;> rfl

example : reportStaffMustRecuse true true = true := by decide

example : reportStaffMustRecuse false true = false := by decide
```

</details>

### [广西壮族自治区公安机关警务辅助人员条例](https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa)

索引公布日 2022-05-13，施行日 2022-08-01。

> 第十八条　县级以上人民政府公安机关招聘警务辅助人员时，同等条件下优先招聘烈士、因公牺牲人民警察的配偶和子女、退役军人、见义勇为人员、警察类或者政法类院校毕业生。

[第 18 条 · 同等条件下的招聘优先 · 查看 Lean 形式化](广西壮族自治区公安机关警务辅助人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下的招聘优先。候选人属于所列五类身份之一，且与其他候选人条件相同，触发招聘优先。 -/
def recruitmentPriority (equalTerms martyrFamily fallenOfficerFamily veteran goodSamaritan relevantGraduate : Bool) : Bool :=
  equalTerms && (martyrFamily || fallenOfficerFamily || veteran || goodSamaritan || relevantGraduate)

theorem priority_for_veteran_on_equal_terms (a b c d : Bool) :
    recruitmentPriority true a b true c d = true := by
  cases a <;> cases b <;> rfl

example : recruitmentPriority true false false true false false = true := by decide
example : recruitmentPriority false true true true true true = false := by decide
```

</details>

> 第二十条　县级以上人民政府公安机关应当与拟聘用警务辅助人员依法订立书面劳动合同。
> 劳动合同除应当包括劳动合同期限、工作内容、工作时间、休息休假、劳动报酬、社会保险、劳动条件、劳动保护等法律法规规定应当纳入劳动合同的事项以外，还可以约定试用期、福利待遇、解除劳动合同、违约责任等事项。

[第 20 条 · 书面劳动合同及条款 · 查看 Lean 形式化](广西壮族自治区公安机关警务辅助人员条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面劳动合同及条款。拟聘用人员须订立书面劳动合同并具备应纳入的条款，试用期等约定属于可选条款。 -/
def employmentContractCompliant (written term work hours leave pay insurance conditions protection otherRequired _optionalTerms : Bool) : Bool :=
  written && term && work && hours && leave && pay && insurance && conditions && protection && otherRequired

theorem optional_terms_do_not_change_compliance (written term work hours leave pay insurance conditions protection otherRequired : Bool) :
    employmentContractCompliant written term work hours leave pay insurance conditions protection otherRequired true =
    employmentContractCompliant written term work hours leave pay insurance conditions protection otherRequired false := rfl

example : employmentContractCompliant true true true true true true true true true true false = true := by decide
example : employmentContractCompliant true true true true true true false true true true true = false := by decide
```

</details>

### [广西壮族自治区六堡茶发展条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第六条　自治区人民政府农业农村主管部门应当会同工业和信息化等有关部门编制六堡茶发展规划，明确发展目标、重点发展区域、具体措施、扶持政策等内容，报自治区人民政府批准后实施，并向社会公布。

[第 6 条 · 六堡茶发展规划编制、实施与公开 · 查看 Lean 形式化](广西壮族自治区六堡茶发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 六堡茶发展规划编制、实施与公开。农业农村主管部门会同有关部门编制规划，明确目标、重点区域、措施、扶持政策，报自治区人民政府批准后实施，并向社会公布。 -/
def developmentPlanComplete
    (jointlyPrepared goals areas measures supportPolicies approvedBeforeImplementation published : Bool) : Bool :=
  jointlyPrepared && goals && areas && measures && supportPolicies &&
    approvedBeforeImplementation && published

theorem unapprovedPlanFails (jointlyPrepared goals areas measures supportPolicies published : Bool) :
    developmentPlanComplete jointlyPrepared goals areas measures supportPolicies false published = false := by
  simp [developmentPlanComplete]

example : developmentPlanComplete true true true true true true true = true := by decide
example : developmentPlanComplete true true false true true true true = false := by decide
```

</details>

> 第十条　县级以上人民政府林业主管部门应当会同农业农村、城市绿化等有关主管部门做好适制六堡茶的古茶树保护管理工作，按照规定开展相关古茶树资源普查，建立健全档案，划定保护范围，并采取相应的保护措施。

[第 10 条 · 林业主管部门古茶树保护管理 · 查看 Lean 形式化](广西壮族自治区六堡茶发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业主管部门古茶树保护管理。县级以上人民政府林业主管部门会同相关主管部门开展资源普查、建立健全档案、划定保护范围并采取保护措施。 -/
def oldTeaTreeProtectionComplete
    (coordinated surveyed archived boundaryDesignated measuresTaken : Bool) : Bool :=
  coordinated && surveyed && archived && boundaryDesignated && measuresTaken

theorem missingProtectionBoundaryFails (coordinated surveyed archived measuresTaken : Bool) :
    oldTeaTreeProtectionComplete coordinated surveyed archived false measuresTaken = false := by
  simp [oldTeaTreeProtectionComplete]

example : oldTeaTreeProtectionComplete true true true true true = true := by decide
example : oldTeaTreeProtectionComplete true true true true false = false := by decide
```

</details>

### [广西壮族自治区养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752)

索引公布日 2022-11-25，施行日 2023-01-01。

> 第三十五条　养老机构暂停、终止养老服务的，除不可抗力或者其他突发情况外，应当提前六十日书面通知老年人或者其代理人，并书面告知民政部门。老年人需要安置的，养老机构应当与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助，并全程监督管理。养老机构终止服务后，应当依法清算并办理注销登记。

[第 35 条 · 养老机构暂停、终止服务的提前书面通知 · 查看 Lean 形式化](广西壮族自治区养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构暂停、终止服务的提前书面通知。服务暂停或者终止且无不可抗力或其他突发情况时，须至少提前六十日书面通知老年人或者其代理人，并书面告知民政部门。 -/
def noticeSatisfied (suspends terminates forceMajeure otherEmergency : Bool)
    (days : Nat) (residentWritten civilAffairsWritten : Bool) : Prop :=
  ((suspends = true ∨ terminates = true) ∧
    forceMajeure = false ∧ otherEmergency = false) →
    60 ≤ days ∧ residentWritten = true ∧ civilAffairsWritten = true

theorem short_notice_fails (days : Nat) (h : days < 60)
    (residentWritten civilAffairsWritten : Bool) :
    ¬ noticeSatisfied true false false false days residentWritten civilAffairsWritten := by
  intro compliant
  have enough := (compliant ⟨Or.inl rfl, rfl, rfl⟩).1
  omega

example : noticeSatisfied false true false false 60 true true := by
  unfold noticeSatisfied
  decide
example : ¬ noticeSatisfied true false false false 60 true false := by
  unfold noticeSatisfied
  decide
example : noticeSatisfied true false true false 0 false false := by
  unfold noticeSatisfied
  decide
```

</details>

> 第五十条　县级以上人民政府应当将社会福利彩票公益金本级留成的百分之六十以上用于支持发展养老服务事业。
> 鼓励有条件的农村集体经济组织、村民委员会、村民小组依法将集体经济收益按照一定比例用于解决本集体老年人的养老服务需求。

[第 50 条 · 福利彩票公益金本级留成用于养老服务事业的最低比例 · 查看 Lean 形式化](广西壮族自治区养老服务条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 福利彩票公益金本级留成用于养老服务事业的最低比例。县级以上人民政府用于发展养老服务事业的金额至少为社会福利彩票公益金本级留成的百分之六十。金额以统一的最小货币单位计。 -/
def eldercareFundCompliant (retained spent : Nat) : Prop :=
  60 * retained ≤ 100 * spent

theorem eldercare_fund_minimum (unit spent : Nat)
    (h : eldercareFundCompliant (5 * unit) spent) : 3 * unit ≤ spent := by
  unfold eldercareFundCompliant at h
  omega

example : eldercareFundCompliant 100 60 := by
  unfold eldercareFundCompliant
  decide
example : ¬ eldercareFundCompliant 100 59 := by
  unfold eldercareFundCompliant
  decide
```

</details>

### [广西壮族自治区农业机械化促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十五条　各级农业机械化技术院校应当根据农业机械化发展的需要，为拖拉机、联合收割机、插秧机等农业机械使用、维修、销售、管理等人员提供多种形式的技术培训。
> 从事拖拉机驾驶培训活动的单位，应当具备与其培训活动相适应的场地、设备、技术人员、规章制度，并向县级人民政府农业机械化主管部门备案。

[第 15 条 · 第二款 · 查看 Lean 形式化](广西壮族自治区农业机械化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。拖拉机驾驶培训单位应具备相适应的场地、设备、技术人员和规章制度，并报县级农业机械化主管部门备案。 -/
def trainingCompliance (site equipment staff rules filed : Bool) : Prop :=
  site = true ∧ equipment = true ∧ staff = true ∧ rules = true ∧ filed = true

theorem trainingComplianceRequiresFiling {site equipment staff rules filed : Bool}
    (h : trainingCompliance site equipment staff rules filed) : filed = true :=
  h.2.2.2.2

example : trainingCompliance true true true true true := by
  unfold trainingCompliance
  decide

example : ¬ trainingCompliance true true false true true := by
  unfold trainingCompliance
  decide
```

</details>

> 第十八条　县级以上人民政府应当采取措施，鼓励、支持研究开发或者引进先进适用、节能环保并适应广西地形地貌、气候条件和产业特点的农业机械新技术、新材料、新工艺，对获得自主知识产权并有重要推广价值的农业机械科技成果安排资金予以扶持。

[第 18 条 · 农业机械科技成果资金扶持 · 查看 Lean 形式化](广西壮族自治区农业机械化促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械科技成果资金扶持。安排资金予以扶持的科技成果具备自主知识产权和重要推广价值。 -/
def fundingConditions (independentIP importantPromotionValue : Bool) : Prop :=
  independentIP = true ∧ importantPromotionValue = true

theorem fundingConditionsExcludeNoIndependentIP (importantPromotionValue : Bool) :
    ¬ fundingConditions false importantPromotionValue :=
  fun h => Bool.noConfusion h.1

example : fundingConditions true true := by
  unfold fundingConditions
  decide

example : ¬ fundingConditions true false := by
  unfold fundingConditions
  decide
```

</details>

### [广西壮族自治区农业机械安全监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十条　初次申领实行登记管理的农业机械号牌、行驶证的，应当自购置之日起30日内，到农业机械所有人住所地的农机监理机构申请注册登记，并提交以下证明、凭证：
> （一）农业机械所有人的身份证明；
> （二）农业机械购置发票等来历证明；
> （三）农业机械出厂合格证明或者进口农业机械进口凭证；
> （四）法律、法规规定应当提交的其他证明、凭证。

[第 10 条 · 登记管理农业机械首次申领号牌、行驶证 · 查看 Lean 形式化](广西壮族自治区农业机械安全监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记管理农业机械首次申领号牌、行驶证。检验注册申请时限、地点与所附证明 -/
def initialRegistrationMeetsRequirements
    (daysSincePurchase : Nat)
    (atResidenceAgency ownerId provenance factoryProof importProof otherRequiredProofs : Bool) : Bool :=
  (daysSincePurchase ≤ 30) && atResidenceAgency && ownerId && provenance &&
    (factoryProof || importProof) && otherRequiredProofs

theorem initialRegistrationNeedsFactoryOrImportProof
    (days : Nat) (agency id origin factory imported other : Bool)
    (h : initialRegistrationMeetsRequirements days agency id origin factory imported other = true) :
    factory = true ∨ imported = true := by
  unfold initialRegistrationMeetsRequirements at h
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h
  exact h.1.2

example : initialRegistrationMeetsRequirements 30 true true true false true true = true := by decide
example : initialRegistrationMeetsRequirements 31 true true true true false true = false := by decide
example : initialRegistrationMeetsRequirements 30 true true true false false true = false := by decide
```

</details>

> 第十二条　申请人提交的申请材料不齐全或者不符合法定形式的，农机监理机构应当当场或者在5日内一次告知需要补正的全部内容；逾期不告知的，自收到申请材料之日起即为受理。
> 申请材料存在可以当场更正的错误的，应当允许申请人当场更正。申请人对已被告知需要补正申请材料的，应当自被告知之日起20日内提交全部补正的申请材料。

[第 12 条 · 登记申请材料不齐全或不符合法定形式 · 查看 Lean 形式化](广西壮族自治区农业机械安全监督管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记申请材料不齐全或不符合法定形式。五日内应一次告知全部补正内容，逾期不告知视为自收件日起受理 -/
def deemedAcceptedAtReceipt
    (complete inLegalForm : Bool) (elapsedDays : Nat)
    (fullCorrectionNoticeDay : Option Nat) : Bool :=
  !(complete && inLegalForm) && (5 < elapsedDays) &&
    !(fullCorrectionNoticeDay.any (fun day => decide (day ≤ 5)))

theorem missingNoticeAfterDeadlineDeemsAcceptance
    (inLegalForm : Bool) (days : Nat) (h : 5 < days) :
    deemedAcceptedAtReceipt false inLegalForm days none = true := by
  simp [deemedAcceptedAtReceipt, h]

example : deemedAcceptedAtReceipt false true 6 none = true := by decide
example : deemedAcceptedAtReceipt true false 6 (some 5) = false := by decide
example : deemedAcceptedAtReceipt true false 5 none = false := by decide
```

</details>

### [广西壮族自治区农业环境保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十六条　禁止在农田、基本农田保护区倾倒、弃置和堆存固体废弃物。在农田、基本农田保护区以外的农业用地倾倒、弃置、堆存固体废弃物的，应当依法办理用地手续。

[第 16 条 · 固体废弃物用地限制 · 查看 Lean 形式化](广西壮族自治区农业环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固体废弃物用地限制。分别检验受保护土地上的禁止规定和其他农业用地上的手续要求。 -/
inductive WasteSite where
  | farmland | protectedFarmland | otherAgriculturalLand
def meetsSolidWasteLandRule (site : WasteSite) (landFormalitiesCompleted : Bool) : Bool :=
  match site with
  | .farmland | .protectedFarmland => false
  | .otherAgriculturalLand => landFormalitiesCompleted
theorem solidWasteLandCases (formalities : Bool) :
    meetsSolidWasteLandRule .otherAgriculturalLand formalities = formalities ∧
    meetsSolidWasteLandRule .protectedFarmland formalities = false := ⟨rfl, rfl⟩
example : meetsSolidWasteLandRule .otherAgriculturalLand true = true := rfl
example : meetsSolidWasteLandRule .farmland true = false := rfl
example : meetsSolidWasteLandRule .otherAgriculturalLand false = false := rfl
```

</details>

> 第二十七条　造成农业环境污染危害的，有责任排除危害，对直接受到损害的单位或者个人应当给予赔偿损失。
> 赔偿责任和赔偿金额的纠纷，可以根据当事人的请求，由环境保护行政主管部门或者农业行政主管部门处理。当事人对处理决定不服的，可依法向人民法院起诉。当事人也可以直接向人民法院起诉。
> 由于不可抗拒的自然灾害，并经及时采取合理措施仍然不能避免造成农业环境污染损害的，免予承担责任。

[第 27 条 · 不可抗拒自然灾害免责 · 查看 Lean 形式化](广西壮族自治区农业环境保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可抗拒自然灾害免责。检验灾害不可抗拒、措施及时合理与损害仍不可避免的免责条件。 -/
def agriculturalDisasterExemption (irresistibleNaturalDisaster timelyReasonableMeasures
    damageStillUnavoidable : Bool) : Bool :=
  irresistibleNaturalDisaster && timelyReasonableMeasures && damageStillUnavoidable
theorem agriculturalDisasterExemptionNeedsNaturalDisaster (disaster : Bool) :
    agriculturalDisasterExemption disaster true true = disaster := by
  cases disaster <;> rfl
example : agriculturalDisasterExemption true true true = true := rfl
example : agriculturalDisasterExemption true false true = false := rfl
example : agriculturalDisasterExemption true true false = false := rfl
```

</details>

### [广西壮族自治区农作物种子管理条例](https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7)

索引公布日 2025-09-25，施行日 2025-12-01。

> 第二十三条　种子生产经营者应当建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，档案记载信息应当连续、完整、真实，保证可追溯。

[第 23 条 · 生产经营档案 · 查看 Lean 形式化](广西壮族自治区农作物种子管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营档案。生产经营档案应建立并保存，具备规定字段，记载连续、完整、真实并可追溯。 -/
def article23ArchiveCompliant (established retained requiredFields continuous complete truthful traceable : Bool) : Bool :=
  established && retained && requiredFields && continuous && complete && truthful && traceable

theorem archiveFailsWithoutRetention (established requiredFields continuous complete truthful traceable : Bool) :
    article23ArchiveCompliant established false requiredFields continuous complete truthful traceable = false := by
  simp [article23ArchiveCompliant]

example : article23ArchiveCompliant true true true true true true true = true := by decide
example : article23ArchiveCompliant true true true true true false true = false := by decide
```

</details>

> 第三十七条　违反本条例第二十二条第四款规定，接受无种子生产经营许可证的单位和个人委托，为其销售种子的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得和种子；违法销售的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款；可以吊销种子生产经营许可证。

[第 37 条 · 未经许可委托销售的罚款 · 查看 Lean 形式化](广西壮族自治区农作物种子管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经许可委托销售的罚款。对已构成第二十二条第四款所定违法行为的案件，按货值金额分两档计算罚款区间。 -/
def article37FineRange (goodsValue : Nat) : Nat × Nat :=
  if goodsValue < 10000 then (3000, 30000) else (3 * goodsValue, 5 * goodsValue)

theorem fineAtTenThousand : article37FineRange 10000 = (30000, 50000) := by decide

example : (3000, 30000) = article37FineRange 9999 := by decide
example : article37FineRange 10000 ≠ (3000, 30000) := by decide
```

</details>

### [广西壮族自治区农村供水用水条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3)

索引公布日 2021-03-26，施行日 2021-05-01。

> 第二十九条　集中供水工程供水实行有偿使用制度。
> 规模化供水工程的水价由政府定价,小型集中供水工程的水价由政府指导定价或者供水用水双方协商定价。
> 农村生活用水由政府定价或者政府指导定价且供水价格低于合理成本的，政府应当给予适当补贴。

[第 29 条 · 农村生活用水补贴 · 查看 Lean 形式化](广西壮族自治区农村供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活用水补贴。政府定价或政府指导定价且价格低于合理成本时，政府应给予适当补贴。 -/
inductive PricingMode | government | guided | negotiated
  deriving DecidableEq

def subsidyRequired (mode : PricingMode) (price reasonableCost : Nat) : Prop :=
  (mode = .government ∨ mode = .guided) ∧ price < reasonableCost

theorem guidedPriceTriggersSubsidy (price reasonableCost : Nat)
    (belowCost : price < reasonableCost) :
    subsidyRequired .guided price reasonableCost :=
  ⟨Or.inr rfl, belowCost⟩

example : subsidyRequired .government 2 3 := by
  unfold subsidyRequired
  decide

example : ¬ subsidyRequired .guided 3 3 := by
  unfold subsidyRequired
  decide

example : ¬ subsidyRequired .negotiated 2 3 := by
  unfold subsidyRequired
  decide
```

</details>

> 第三十二条　已投入运行的集中供水工程,运行管护主体、产权所有者不得擅自退出供水运营。
> 运行管护主体确需退出供水运营的,应当提前三个月向供水工程的产权所有者提出。供水工程的产权所有者应当在三个月内依法重新确定运行管护主体。
> 农村供水工程确需终止运营的，供水工程的产权所有者应当提前六个月向县级人民政府水行政主管部门和乡镇人民政府、街道办事处报告,有关人民政府应当采取相应措施保证供水。

[第 32 条 · 确需退出或终止运营的提前告知期限 · 查看 Lean 形式化](广西壮族自治区农村供水用水条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需退出或终止运营的提前告知期限。运行管护主体退出须提前三个月向产权所有者提出，产权所有者终止运营须提前六个月向规定机关报告。模型使用整月计量，仅检验提前期限。 -/
inductive OperationChange | operatorExit | operationTermination

def advanceNoticeOnTime (change : OperationChange) (monthsAhead : Nat) : Prop :=
  match change with
  | .operatorExit => 3 ≤ monthsAhead
  | .operationTermination => 6 ≤ monthsAhead

theorem threeMonthsMeetsOnlyExitDeadline :
    advanceNoticeOnTime .operatorExit 3 ∧
    ¬ advanceNoticeOnTime .operationTermination 3 := by
  unfold advanceNoticeOnTime
  decide

example : advanceNoticeOnTime .operationTermination 6 := by
  unfold advanceNoticeOnTime
  decide

example : ¬ advanceNoticeOnTime .operatorExit 2 := by
  unfold advanceNoticeOnTime
  decide
```

</details>

### [广西壮族自治区农村公路条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314)

索引公布日 2021-03-26，施行日 2021-05-01。

> 第三十七条　农村客运经营者应当按照要求公布客运服务信息，并按规定和承诺提供连续服务。
> 开通农村客运班线的，应当在确保安全的前提下，依照便民原则，在距离村（居）民委员会所在地二公里以内合理设置停靠站点。开通预约响应式农村客运的，应当公示预约方式和价格标准。
> 农村客运车辆原则上应当采用七座以上营运客车，确有困难的地区可以采用五座车。
> 鼓励农村客运经营者在确保安全的情况下使用新能源汽车开展农村客运服务。

[第 37 条 · 农村客运班线的停靠站点 · 查看 Lean 形式化](广西壮族自治区农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村客运班线的停靠站点。在确保安全的前提下，依照便民原则，将站点合理设置在距村（居）民委员会所在地二公里以内。以米记录距离。 -/
def routeStopConditions (distanceMeters : Nat) (safe convenient : Prop) : Prop :=
  safe ∧ convenient ∧ distanceMeters ≤ 2000

theorem routeStopDistanceBound (distance : Nat) (safe convenient : Prop)
    (h : routeStopConditions distance safe convenient) : distance ≤ 2000 :=
  h.2.2

example : routeStopConditions 2000 True True := ⟨True.intro, True.intro, by decide⟩
example : ¬ routeStopConditions 2001 True True := by
  intro h
  exact (by decide : ¬ (2001 ≤ 2000)) h.2.2
```

</details>

> 第四十条　乡镇人民政府、街道办事处应当根据具体情况，确定村道自公路用地外缘起一般不少于三米的范围为建筑控制区，并向社会公告、设置明显标志。
> 受地形、地质等自然条件限制的村道局部路段建筑控制区范围不能符合前款规定标准的，可以由乡镇人民政府、街道办事处提出划定方案，报县级人民政府同意后向社会公告。

[第 40 条 · 村道建筑控制区的一般标准与局部例外 · 查看 Lean 形式化](广西壮族自治区农村公路条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村道建筑控制区的一般标准与局部例外。普通划定距公路用地外缘一般不少于三米。以厘米记录；局部路段受自然条件限制、不能达标时，乡镇政府或街道办事处提出方案，经县政府同意后公告。仅表达不足三米时的例外手续。 -/
def zoneWidthCondition (widthCm : Nat)
    (localNaturalConstraint cannotMeetStandard proposed approved announced : Prop) : Prop :=
  300 ≤ widthCm ∨ (localNaturalConstraint ∧ cannotMeetStandard ∧ proposed ∧ approved ∧ announced)

theorem substandardZoneRequiresCountyConsent (widthCm : Nat)
    (natural cannotMeet proposed approved announced : Prop)
    (small : ¬ 300 ≤ widthCm)
    (h : zoneWidthCondition widthCm natural cannotMeet proposed approved announced) :
    approved :=
  h.elim (fun atLeast => False.elim (small atLeast)) (fun exception => exception.2.2.2.1)

example : zoneWidthCondition 299 True True True True True :=
  Or.inr ⟨True.intro, True.intro, True.intro, True.intro, True.intro⟩

example : ¬ zoneWidthCondition 299 True True True False True := by
  intro h
  exact substandardZoneRequiresCountyConsent 299 True True True False True (by decide) h
```

</details>

### [广西壮族自治区农村能源建设与管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452)

索引公布日 2010-09-29。

> 第十三条　对没有国家和行业标准而又需要在自治区范围内统一标准的农村能源设备、器材和工程技术，应当制定自治区地方标准。地方标准由自治区质量技术监督部门组织制定和发布。

[第 13 条 · 自治区农村能源设备、器材和工程技术地方标准 · 查看 Lean 形式化](广西壮族自治区农村能源建设与管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区农村能源设备、器材和工程技术地方标准。国家和行业标准均缺失，且有自治区内统一标准的需要时，应当制定自治区地方标准。 -/
def localStandardRequired (nationalStandard industryStandard uniformityNeeded : Bool) : Bool :=
  !nationalStandard && !industryStandard && uniformityNeeded

theorem industryStandardPreventsLocalStandardRequirement
    (nationalStandard uniformityNeeded : Bool) :
    localStandardRequired nationalStandard true uniformityNeeded = false := by
  cases nationalStandard <;> rfl

example : localStandardRequired false false true = true := rfl
example : localStandardRequired false false false = false := rfl
```

</details>

> 第十八条　兴建下列农村能源工程，其技术方案须经县级以上农村能源主管部门审核：
> （一）单池容积50立方米以上的沼气工程；
> （二）日供气量300立方米以上的秸秆气化工程；
> （三）5千瓦以上10千瓦以下的微型水电站。
> 各级农村能源主管部门对上述工程技术方案进行审核时，不得收取费用。

[第 18 条 · 兴建三类农村能源工程的技术方案审核 · 查看 Lean 形式化](广西壮族自治区农村能源建设与管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兴建三类农村能源工程的技术方案审核。沼气工程按单池容积计算，秸秆气化工程按日供气量计算，微型水电站按功率区间计算。模型使用整数升、整数升每日和整数瓦；审核由县级以上农村能源主管部门负责。 -/
inductive RuralEnergyProject where
  | biogas (singleTankVolumeLitres : Nat)
  | strawGasification (dailyGasSupplyLitres : Nat)
  | microHydropower (ratedPowerWatts : Nat)
  | other

def technicalReviewRequired : RuralEnergyProject → Prop
  | .biogas volumeLitres => 50000 ≤ volumeLitres
  | .strawGasification supplyLitres => 300000 ≤ supplyLitres
  | .microHydropower powerWatts => 5000 ≤ powerWatts ∧ powerWatts ≤ 10000
  | .other => False

theorem reviewIncludesAllThresholdEndpoints :
    technicalReviewRequired (.biogas 50000) ∧
    technicalReviewRequired (.strawGasification 300000) ∧
    technicalReviewRequired (.microHydropower 5000) ∧
    technicalReviewRequired (.microHydropower 10000) := by
  simp only [technicalReviewRequired]
  decide

example : technicalReviewRequired (.microHydropower 7500) := by
  unfold technicalReviewRequired
  decide

example : ¬ technicalReviewRequired (.microHydropower 10001) := by
  unfold technicalReviewRequired
  decide
```

</details>

### [广西壮族自治区农村集体经济承包合同管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28)

索引公布日 2010-09-29。

> 第十三条　耕地、山岭、草原、荒地、滩涂、水面等自然资源的承包人在承包期内死亡的，其继承人可以继续承包，但应当在承包人死亡之日起六个月内以书面形式向发包方提出。逾期不提出继续承包的，发包方有权收回发包的自然资源、资产。

[第 13 条 · 自然资源承包的继承 · 查看 Lean 形式化](广西壮族自治区农村集体经济承包合同管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然资源承包的继承。承包期内死亡时，继承人应在死亡之日起六个月内向发包方书面提出续包。 -/
def heirContinuation (deathDuringTerm heir written toIssuer withinSixMonths : Bool) : Bool :=
  deathDuringTerm && heir && written && toIssuer && withinSixMonths

theorem heirContinuation_deadline (withinSixMonths : Bool) :
    heirContinuation true true true true withinSixMonths = withinSixMonths := rfl

example : heirContinuation true true true true true = true := rfl
example : heirContinuation true true false true true = false := rfl
example : heirContinuation true true true true false = false := rfl
```

</details>

> 第十九条　当事人一方要求变更或者解除承包合同的，必须以书面形式通知对方。对方应当在接到通知之日起三十日内予以书面答复，逾期不答复的，视为同意。当事人另有约定的除外。
> 当事人双方协商，同意变更或者解除承包合同的，必须签订书面协议，经双方签字或者盖章后生效。
> 变更或者解除承包合同的书面协议，应当于合同变更或者解除之日起一个月内报乡（镇）农村经济经营管理机构备案。法律、法规规定应当办理批准、登记等手续的，从其规定。

[第 19 条 · 变更或解除承包合同的书面通知 · 查看 Lean 形式化](广西壮族自治区农村集体经济承包合同管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更或解除承包合同的书面通知。对方收到书面通知之日起三十日内未答复的，默认视为同意，但当事人另有约定的除外。 -/
def deemedConsent (writtenReceived deadlineExpired noReply otherAgreement : Bool) : Bool :=
  writtenReceived && deadlineExpired && noReply && !otherAgreement

theorem deemedConsent_excludedByAgreement (writtenReceived deadlineExpired noReply : Bool) :
    deemedConsent writtenReceived deadlineExpired noReply true = false := by
  simp [deemedConsent]

example : deemedConsent true true true false = true := rfl
example : deemedConsent true false true false = false := rfl
example : deemedConsent true true true true = false := rfl
```

</details>

### [广西壮族自治区农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b)

索引公布日 2010-09-29。

> 第十六条　通过有偿转让或者实行租赁、股份合作、联营及中外合资、中外合作等经营方式发生集体资产的所有权或者使用权变更时，必须由取得评估资格的机构进行资产评估，评估结果要按权属关系经集体经济组织成员大会或成员代表大会确认。
> 集体资产评估的结果，应当报县（市）农村经济经营管理机构备案。
> 4.  集体资产管理

[第 16 条 · 通过所列经营方式发生集体资产权属变更 · 查看 Lean 形式化](广西壮族自治区农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通过所列经营方式发生集体资产权属变更。由具备资格的机构评估，评估结果按权属关系经成员大会或成员代表大会确认，并向县（市）农村经济经营管理机构备案。 -/
def assetTransferCompliant (coveredChange qualifiedAppraisal memberConfirmed delegateConfirmed filed : Bool) : Bool :=
  !coveredChange || (qualifiedAppraisal && (memberConfirmed || delegateConfirmed) && filed)

theorem article16_no_confirmation_fails (qualifiedAppraisal filed : Bool) :
    assetTransferCompliant true qualifiedAppraisal false false filed = false := by
  cases qualifiedAppraisal <;> cases filed <;> decide

example : assetTransferCompliant true true false true true = true := by decide
example : assetTransferCompliant true true true false false = false := by decide
```

</details>

> 第三十条　违反本条例第十六条、二十七条规定，未进行资产评估或者资产审计的，由县（市）农村经济经营管理机构责令限期改正，可并处以责任人200元以上1000元以下的罚款。

[第 30 条 · 违反第十六条、第二十七条未评估或未审计的处理 · 查看 Lean 形式化](广西壮族自治区农村集体资产管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十六条、第二十七条未评估或未审计的处理。对适用的未评估或未审计情形责令限期改正，对责任人可以并处二百至一千元罚款。 -/
def omittedAssessmentDisposition (correctionOrdered : Bool) (fineYuan : Option Nat) : Bool :=
  correctionOrdered && (match fineYuan with
    | none => true
    | some amount => decide (200 ≤ amount ∧ amount ≤ 1000))

theorem article30_requires_correction_without_fine :
    omittedAssessmentDisposition false none = false := by decide

example : omittedAssessmentDisposition true (some 200) = true := by decide
example : omittedAssessmentDisposition true (some 1000) = true := by decide
example : omittedAssessmentDisposition true (some 1001) = false := by decide
```

</details>

### [广西壮族自治区动物防疫条例](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f)

索引公布日 2024-05-30，施行日 2024-08-01。

> 第六条　县级以上人民政府应当按照国家有关规定将动物疫病监测、检测、预防、控制、净化、消灭，动物和动物产品检疫，病死动物和病害动物产品的无害化处理，村级动物防疫等工作所需经费纳入本级预算。
> 县级以上人民政府应当建立健全动物防疫物资储备制度，储备动物疫情应急处置所需的防疫物资，保障动物防疫工作需要。

[第 6 条 · 第一款，经费预算 · 查看 Lean 形式化](广西壮族自治区动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，经费预算。县级以上政府按国家规定将列明工作所需经费纳入本级预算。 -/
def budgetComplies (countyOrAbove listedExpense included : Bool) : Prop :=
  countyOrAbove = true → listedExpense = true → included = true

theorem budgetInclusionRequired {countyOrAbove listedExpense included : Bool}
    (h : budgetComplies countyOrAbove listedExpense included)
    (level : countyOrAbove = true) (expense : listedExpense = true) :
    included = true := h level expense

example : budgetComplies true true true := by unfold budgetComplies; decide
example : ¬ budgetComplies true true false := by unfold budgetComplies; decide
example : budgetComplies false true false := by unfold budgetComplies; decide
```

</details>

> 第九条　各级人民政府可以按照有关规定，通过政府购买服务方式，开展动物防疫工作。
> 支持相关科研院校和其他企事业单位、社会组织以及具备条件的个人等通过承接政府购买服务等方式提供动物防疫社会化服务。
> 支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。

[第 9 条 · 第一款，政府购买服务 · 查看 Lean 形式化](广西壮族自治区动物防疫条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，政府购买服务。各级人民政府可以按照有关规定，通过购买服务开展所述工作。 -/
def purchaseAllowed (government followsRules : Bool) : Bool :=
  government && followsRules

theorem purchaseNeedsBothConditions (government followsRules : Bool) :
    purchaseAllowed government followsRules = true ↔
      government = true ∧ followsRules = true := by
  cases government <;> cases followsRules <;> decide

example : purchaseAllowed true true = true := by decide
example : purchaseAllowed true false = false := by decide
```

</details>

### [广西壮族自治区劳动人事争议调解仲裁条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829)

索引公布日 2023-11-24，施行日 2023-11-24。

> 第八条　发生劳动人事争议，劳动者可以与用人单位协商，也可以请工会或者第三方共同与用人单位协商。对劳动者一方在十人以上并有共同请求的集体劳动人事争议或者履行集体合同发生的劳动人事争议，经劳动者申请，工会应当及时指导和协助其与用人单位进行协商，并可以根据劳动者的委托派员参加调解活动，提供法律服务。

[第 8 条 · 工会指导协助协商 · 查看 Lean 形式化](广西壮族自治区劳动人事争议调解仲裁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会指导协助协商。劳动者申请后，十人以上且有共同请求的集体争议或履行集体合同产生的争议触发义务。 -/
def unionAssistanceRequired (requested : Bool) (workers : Nat)
    (collectiveDispute commonClaim contractPerformanceDispute : Bool) : Prop :=
  requested = true ∧
    ((collectiveDispute = true ∧ 10 ≤ workers ∧ commonClaim = true) ∨
      contractPerformanceDispute = true)

theorem contractDisputeTriggersUnionAssistance (workers : Nat)
    (collectiveDispute commonClaim : Bool) :
    unionAssistanceRequired true workers collectiveDispute commonClaim true :=
  ⟨rfl, Or.inr rfl⟩

example : unionAssistanceRequired true 10 true true false := by
  unfold unionAssistanceRequired
  decide

example : ¬ unionAssistanceRequired true 9 true true false := by
  unfold unionAssistanceRequired
  decide
```

</details>

> 第五十七条　因受送达人下落不明，或者以本条例第五十四条规定的方式无法送达的，可以通过设区的市级以上报刊或者仲裁委员会所在地政府及其人力资源社会保障行政部门网站、信息公众号等方式公告送达仲裁文书，自发出公告之日起经过三十日即视为送达。
> 仲裁调解书不得采用公告方式送达。

[第 57 条 · 公告送达和三十日届满 · 查看 Lean 形式化](广西壮族自治区劳动人事争议调解仲裁条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公告送达和三十日届满。下落不明或通常方式无法送达时，非仲裁调解书可公告送达；采用规定渠道且公告发出后经过三十日，视为送达。 -/
def servedByNotice (addressUnknown ordinaryServiceImpossible mediationStatement
    authorizedChannel : Bool) (daysSinceNotice : Nat) : Prop :=
  (addressUnknown = true ∨ ordinaryServiceImpossible = true) ∧
    mediationStatement = false ∧ authorizedChannel = true ∧ 30 ≤ daysSinceNotice

theorem mediationStatementExcludedFromNotice
    (addressUnknown ordinaryServiceImpossible authorizedChannel : Bool)
    (daysSinceNotice : Nat) :
    ¬ servedByNotice addressUnknown ordinaryServiceImpossible true
      authorizedChannel daysSinceNotice := by
  intro served
  cases served.2.1

example : servedByNotice false true false true 30 := by
  unfold servedByNotice
  decide

example : ¬ servedByNotice true false false true 29 := by
  unfold servedByNotice
  decide
```

</details>

### [广西壮族自治区北海银滩保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7)

索引公布日 2013-07-19。

> 第十六条　报批的北海银滩保护范围内的建设项目，应当附有景观修复、植被保护、污染防治和水土保持方案。建设、施工单位在建设施工过程中，应当采取有效措施，保护好景观景物、水体、林木、植被和地形地貌，不得造成污染和破坏。项目竣工后，应当及时清理施工现场。

[第 16 条 · 第一句，保护范围内报批的建设项目 · 查看 Lean 形式化](广西壮族自治区北海银滩保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句，保护范围内报批的建设项目。报批时应附具景观修复、植被保护、污染防治及水土保持四项方案。 -/
def projectPlansComplete (landscape vegetation pollution soil : Bool) : Bool :=
  landscape && vegetation && pollution && soil

theorem projectPlansFailWithoutSoilConservation (landscape vegetation pollution : Bool) :
    projectPlansComplete landscape vegetation pollution false = false := by
  simp [projectPlansComplete]

example : projectPlansComplete true true true true = true := by decide
example : projectPlansComplete true false true true = false := by decide
```

</details>

> 第十九条　经批准的北海银滩保护范围内的建设项目，其绿化指标应当符合自治区的绿化标准要求，绿化工程应当与主体工程同时规划、同时设计、同时建设、同时验收。

[第 19 条 · 经批准的保护范围内建设项目 · 查看 Lean 形式化](广西壮族自治区北海银滩保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的保护范围内建设项目。绿化指标须符合自治区绿化标准，绿化工程须与主体工程同时规划、设计、建设及验收。 -/
def greeningRequirementsMet (meetsStandard planning design construction acceptance : Bool) :
    Bool :=
  meetsStandard && planning && design && construction && acceptance

theorem greeningFailsWithoutConcurrentAcceptance
    (meetsStandard planning design construction : Bool) :
    greeningRequirementsMet meetsStandard planning design construction false = false := by
  simp [greeningRequirementsMet]

example : greeningRequirementsMet true true true true true = true := by decide
example : greeningRequirementsMet false true true true true = false := by decide
```

</details>

### [广西壮族自治区反不正当竞争条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第十三条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。但下列情形不属于不正当竞争行为：
> （一）销售鲜活商品；
> （二）处理有效期限即将到期的商品或者其他积压的商品；
> （三）季节性降价；
> （四）因清偿债务、转产、歇业降价销售商品；
> （五）展销会期间销售商品。

[第 13 条 · 排挤性低价销售及例外 · 查看 Lean 形式化](广西壮族自治区反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排挤性低价销售及例外。低于成本并以排挤竞争对手为目的时，按所列情形排除适用。 -/
def predatoryPricing (belowCost exclusionary fresh expiringOrBacklog seasonal
    debtOrConversionOrClosure tradeFair : Bool) : Bool :=
  belowCost && exclusionary &&
    !(fresh || expiringOrBacklog || seasonal || debtOrConversionOrClosure || tradeFair)

theorem seasonalDiscountExcluded (belowCost exclusionary fresh expiringOrBacklog
    debtOrConversionOrClosure tradeFair : Bool) :
    predatoryPricing belowCost exclusionary fresh expiringOrBacklog true
      debtOrConversionOrClosure tradeFair = false := by
  simp [predatoryPricing]

example : predatoryPricing true true false false false false false = true := by decide
example : predatoryPricing true true false false true false false = false := by decide
```

</details>

> 第十六条　抽奖式的有奖销售，最高奖的金额不得超过5000元。同一奖券或者购买一次商品具有两次以上获奖机会的，各次开奖中最高奖数额之和为其最高奖金额。
> 以实物或者其他方式作奖励的，按照同期市场同类商品的价格折算，其金额不得超过5000元。

[第 16 条 · 抽奖式有奖销售最高奖金额 · 查看 Lean 形式化](广西壮族自治区反不正当竞争条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抽奖式有奖销售最高奖金额。对同一奖券或单次购买的各次机会合计最高奖金额，非现金奖项按同期市场同类商品价格折算。 -/
def lotteryPrizeWithinLimit (drawingMaximums : List Nat) : Prop :=
  drawingMaximums.sum ≤ 5000

theorem singleDrawingPrizeLimit (maximum : Nat) :
    lotteryPrizeWithinLimit [maximum] ↔ maximum ≤ 5000 := by
  simp [lotteryPrizeWithinLimit]

example : lotteryPrizeWithinLimit [2400, 2600] := by unfold lotteryPrizeWithinLimit; decide
example : ¬ lotteryPrizeWithinLimit [2400, 2601] := by unfold lotteryPrizeWithinLimit; decide
```

</details>

### [广西壮族自治区反家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4)

索引公布日 2026-09-24，施行日 2026-12-01。

> 第十三条　县级以上人民政府民政部门应当对婚姻登记、离婚冷静期内的当事人开展家庭美德和反家庭暴力宣传教育，引导家庭成员树立正确家庭观念，预防和化解家庭矛盾。

[第 13 条 · 民政部门宣传教育的对象 · 查看 Lean 形式化](广西壮族自治区反家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政部门宣传教育的对象。对办理婚姻登记或处在离婚冷静期的当事人开展宣传教育。 -/
def educationTarget (registeringMarriage inDivorceCoolingOff : Bool) : Prop :=
  registeringMarriage = true ∨ inDivorceCoolingOff = true

theorem educationTarget_of_registration_or_coolingOff {registeringMarriage inDivorceCoolingOff : Bool}
    (h : registeringMarriage = true ∨ inDivorceCoolingOff = true) :
    educationTarget registeringMarriage inDivorceCoolingOff := h

example : educationTarget false true := by
  unfold educationTarget
  decide

example : ¬ educationTarget false false := by
  unfold educationTarget
  decide
```

</details>

> 第二十九条　家庭暴力受害人凭法律援助机构提供的有效文件申请办理公证、司法鉴定的，公证机构、司法鉴定机构受理后应当减收或者免收公证费用、司法鉴定费用。
> 鼓励和支持法律服务机构对家庭暴力受害人减收或者免收法律服务费用。

[第 29 条 · 公证和司法鉴定费用 · 查看 Lean 形式化](广西壮族自治区反家庭暴力条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公证和司法鉴定费用。家庭暴力受害人持有效法律援助文件办理公证或司法鉴定，机构受理后应当减收或者免收相关费用。 -/
inductive FeeService where
  | notarization
  | judicialAppraisal
  | other
  deriving DecidableEq

def feeReliefRequired (victim validAidDocument accepted : Bool) (service : FeeService) : Prop :=
  victim = true ∧ validAidDocument = true ∧ accepted = true ∧
    (service = .notarization ∨ service = .judicialAppraisal)

theorem feeRelief_of_accepted_application {service : FeeService}
    (h : service = .notarization ∨ service = .judicialAppraisal) :
    feeReliefRequired true true true service :=
  ⟨rfl, rfl, rfl, h⟩

example : feeReliefRequired true true true .notarization := by
  unfold feeReliefRequired
  decide

example : ¬ feeReliefRequired true true false .judicialAppraisal := by
  unfold feeReliefRequired
  decide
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

### [广西壮族自治区地质环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十三条　采矿权人应当向县级以上人民政府自然资源行政主管部门缴纳矿山生态环境恢复保证金。
> 矿山生态环境恢复保证金实行财政专户储存，不得挪作他用。
> 县级以上人民政府自然资源行政主管部门在采矿权人履行治理义务，并组织专家验收合格后，应当及时将保证金及其利息退还采矿权人。
> 矿山生态环境恢复保证金收缴、管理、使用的具体办法由自治区人民政府制定。

[第 13 条 · 退还矿山生态环境恢复保证金及其利息 · 查看 Lean 形式化](广西壮族自治区地质环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退还矿山生态环境恢复保证金及其利息。采矿权人履行治理义务且主管部门组织专家验收合格后，主管部门应及时退还保证金及利息。 -/
def refundDue (dutiesFulfilled expertAcceptancePassed : Bool) : Bool :=
  dutiesFulfilled && expertAcceptancePassed

theorem refundDue_iff (dutiesFulfilled expertAcceptancePassed : Bool) :
    refundDue dutiesFulfilled expertAcceptancePassed = true ↔
      dutiesFulfilled = true ∧ expertAcceptancePassed = true := by
  cases dutiesFulfilled <;> cases expertAcceptancePassed <;> decide

example : refundDue true true = true := rfl
example : refundDue true false = false := rfl
example : refundDue false true = false := rfl
```

</details>

> 第二十一条　违反本条例第十一条规定，探矿权人不及时对遗留的钻孔、探井、巷道和形成的危岩、危坡采取回填、封闭或者其他消除地质灾害隐患措施的，由县级以上人民政府自然资源行政主管部门责令限期治理；逾期不治理的，可以处1万元以上10万元以下的罚款。

[第 21 条 · 探矿治理逾期罚款 · 查看 Lean 形式化](广西壮族自治区地质环境保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探矿治理逾期罚款。对违反第十一条且经责令限期治理后逾期仍不治理的，可处人民币一万元以上十万元以下罚款。 -/
def finePermitted (article11Violation overdueAfterOrder : Bool) (yuan : Nat) : Prop :=
  article11Violation = true ∧ overdueAfterOrder = true ∧
    10000 ≤ yuan ∧ yuan ≤ 100000

theorem finePermitted_iff (violation overdue : Bool) (yuan : Nat) :
    finePermitted violation overdue yuan ↔
      violation = true ∧ overdue = true ∧ yuan ∈ (List.range 90001).map (10000 + ·) := by
  simp [finePermitted, List.mem_map, List.mem_range]
  intro _ _
  constructor
  · rintro ⟨hlo, hhi⟩
    exact ⟨yuan - 10000, by omega, by omega⟩
  · rintro ⟨offset, hlt, heq⟩
    exact ⟨by omega, by omega⟩

example : finePermitted true true 10000 := by unfold finePermitted; decide
example : finePermitted true true 100000 := by unfold finePermitted; decide
example : ¬ finePermitted true true 100001 := by unfold finePermitted; decide
example : ¬ finePermitted true false 50000 := by unfold finePermitted; decide
```

</details>

### [广西壮族自治区城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第九条　设立开发企业除符合有关法律、法规的规定以外，还应当具备4名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，2名以上持有资格证书的专职会计人员。

[第 9 条 · 设立房地产开发企业的人员条件 · 查看 Lean 形式化](广西壮族自治区城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立房地产开发企业的人员条件。持证的相关专业专职技术人员至少四名，持证专职会计人员至少两名。 -/
def meetsDeveloperQualifiedStaffCounts (technical accounting : Nat) : Bool :=
  decide (4 ≤ technical) && decide (2 ≤ accounting)

theorem minimumStaffCountsMeetArticleNine :
    meetsDeveloperQualifiedStaffCounts 4 2 = true := by decide

example : meetsDeveloperQualifiedStaffCounts 5 3 = true := by decide
example : meetsDeveloperQualifiedStaffCounts 3 2 = false := by decide
example : meetsDeveloperQualifiedStaffCounts 4 1 = false := by decide
```

</details>

> 第二十五条　申请办理《商品房预售许可证》，应当提交下列资料：
> （一）开发企业的营业执照、资质证书、土地使用权证书、建设工程规划许可证、施工许可证、工程施工合同和房地产开发项目合同；
> （二）投入资金达到工程建设总投资百分之二十五以上，并已确定施工进度和竣工交付日期的证明材料；
> （三）开发项目的总平面图和预售商品房分层平面图；
> （四）商品房预售方案。

[第 25 条 · 商品房预售许可证申请资料第二项 · 查看 Lean 形式化](广西壮族自治区城市房地产开发经营管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房预售许可证申请资料第二项。证明材料须体现投入资金达到总投资百分之二十五以上，并已确定施工进度和竣工交付日期。 -/
def presaleInvestmentProofContent (invested total : Nat)
    (scheduleSet deliveryDateSet : Bool) : Bool :=
  decide (4 * invested ≥ total) && scheduleSet && deliveryDateSet

theorem exactQuarterWithScheduleAndDeliveryMeetsProofContent (invested : Nat) :
    presaleInvestmentProofContent invested (4 * invested) true true = true := by
  simp [presaleInvestmentProofContent]

example : presaleInvestmentProofContent 30 100 true true = true := by decide
example : presaleInvestmentProofContent 24 100 true true = false := by decide
example : presaleInvestmentProofContent 25 100 true false = false := by decide
```

</details>

### [广西壮族自治区外商投资企业工会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479)

索引公布日 1994-07-29。

> 第十条　外商投资企业工会有会员25人以上的，可以建立工会基层委员会；会员不足25人的，可以选举工会主席或者组织员1人，组织会员开展活动。
> 女职工25人以上的，应设立工会女职工委员会。

[第 10 条 · 基层工会组织形式及女职工委员会 · 查看 Lean 形式化](广西壮族自治区外商投资企业工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会组织形式及女职工委员会。会员达到二十五人可以建立基层委员会，低于二十五人可选主席或组织员一人。女职工达到二十五人应设女职工委员会。 -/
def mayFormGrassrootsCommittee (members : Nat) : Prop := 25 ≤ members
def mayElectSingleRepresentative (members : Nat) : Prop := members < 25
def mustFormWomenWorkersCommittee (womenWorkers : Nat) : Prop := 25 ≤ womenWorkers

theorem unionOptions_atMemberThreshold (members : Nat) :
    mayFormGrassrootsCommittee members ↔ ¬ mayElectSingleRepresentative members := by
  unfold mayFormGrassrootsCommittee mayElectSingleRepresentative
  exact Nat.not_lt.symm

example : mayFormGrassrootsCommittee 25 ∧ mustFormWomenWorkersCommittee 25 := by
  unfold mayFormGrassrootsCommittee mustFormWomenWorkersCommittee
  decide
example : ¬ mayFormGrassrootsCommittee 24 ∧ mayElectSingleRepresentative 24 ∧
    ¬ mustFormWomenWorkersCommittee 24 := by
  unfold mayFormGrassrootsCommittee mayElectSingleRepresentative mustFormWomenWorkersCommittee
  decide
```

</details>

> 第十四条　外商投资企业工会主席任期未满时，不得随意调动其工作。确因工作需要调动时，应当征得本级工会委员会和上一级工会的同意。

[第 14 条 · 主席任期未满的工作调动 · 查看 Lean 形式化](广西壮族自治区外商投资企业工会条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席任期未满的工作调动。任期未满时确因工作需要调动工会主席，应取得本级工会委员会和上一级工会同意。 -/
def meetsEarlyTransferConditions (workNeed localConsent higherConsent : Bool) : Bool :=
  workNeed && localConsent && higherConsent

theorem earlyTransfer_requiresNeedAndBothConsents (workNeed localConsent higherConsent : Bool) :
    meetsEarlyTransferConditions workNeed localConsent higherConsent = true ↔
      workNeed = true ∧ localConsent = true ∧ higherConsent = true := by
  simp [meetsEarlyTransferConditions, and_assoc]

example : meetsEarlyTransferConditions true true true = true := by decide
example : meetsEarlyTransferConditions true true false = false := by decide
```

</details>

### [广西壮族自治区多元化解矛盾纠纷条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第二十九条　调解组织可以依当事人申请调解，也可以主动调解，但当事人拒绝调解的除外。
> 对不适合调解或者调解不成的纠纷，调解组织可以向当事人提供咨询意见，引导其选择适宜的途径解决矛盾纠纷。
> 调解组织应当将调解规范、流程等内容在办公场所醒目位置公布，为当事人提供清晰、便捷的途径引导。

[第 29 条 · 调解组织开始调解的情形 · 查看 Lean 形式化](广西壮族自治区多元化解矛盾纠纷条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解组织开始调解的情形。调解组织可以依申请或者主动调解，但当事人拒绝的除外。 -/
def mayStartMediation (requested initiated refused : Bool) : Bool :=
  (requested || initiated) && !refused

theorem refusal_blocks_mediation (requested initiated : Bool) :
    mayStartMediation requested initiated true = false := by
  cases requested <;> cases initiated <;> rfl

example : mayStartMediation false true false = true := rfl
example : mayStartMediation false false false = false := rfl
```

</details>

> 第三十二条　当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的，调解组织应当制作调解协议。依法不制作调解协议的，调解组织应当记录在案，并由当事人签字。
> 经当事人一致同意，调解组织可以仅对无争议事项作书面记载，并由当事人签字。

[第 32 条 · 达成全部或部分协议时的文书义务 · 查看 Lean 形式化](广西壮族自治区多元化解矛盾纠纷条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 达成全部或部分协议时的文书义务。对全部或部分争议事项达成协议时应制作调解协议，依法不制作时应记录并由当事人签字。 -/
inductive AgreementScope where
  | allMatters | someMatters | none

inductive RecordDuty where
  | agreementDocument | signedRecord | noDutyFromFirstParagraph

def agreementRecordDuty (scope : AgreementScope) (lawfulException : Bool) : RecordDuty :=
  match scope with
  | .none => .noDutyFromFirstParagraph
  | .allMatters | .someMatters =>
    if lawfulException then .signedRecord else .agreementDocument

theorem partial_agreement_exception_requires_signed_record :
    agreementRecordDuty .someMatters true = .signedRecord := rfl

example : agreementRecordDuty .someMatters false = .agreementDocument := rfl
example : agreementRecordDuty .none true = .noDutyFromFirstParagraph := rfl
```

</details>

### [广西壮族自治区大数据发展条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab)

索引公布日 2022-11-25，施行日 2023-01-01。

> 第二十二条　政务部门、公共服务组织应当按照国家和自治区有关规定对其收集、产生的公共数据进行评估，科学合理确定共享、开放类型，并定期更新。
> 大数据主管部门对同级政务部门、公共服务组织确定的公共数据共享、开放类型有异议，经协商不能达成一致意见的，报本级人民政府决定。

[第 22 条 · 第二款关于公共数据共享及开放类型异议的处理 · 查看 Lean 形式化](广西壮族自治区大数据发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于公共数据共享及开放类型异议的处理。大数据主管部门对同级政务部门或公共服务组织所定的公共数据共享、开放类型有异议且经协商仍未达成一致时，报本级人民政府决定。 -/
def referClassificationToGovernment
    (sameLevelObjection consulted agreementReached : Bool) : Bool :=
  sameLevelObjection && consulted && !agreementReached

theorem classificationDisagreementRequiresUnsuccessfulConsultation
    (consulted agreementReached : Bool) :
    referClassificationToGovernment true consulted agreementReached =
      (consulted && !agreementReached) := rfl

example : referClassificationToGovernment true true false = true := rfl
example : referClassificationToGovernment true false false = false := rfl
example : referClassificationToGovernment true true true = false := rfl
```

</details>

> 第五十三条　县级以上人民政府及其有关部门鼓励市场主体在依法设立的数据交易场所开展数据交易，市场主体也可以依照法律、法规规定自行交易。政务部门、财政资金保障运行的公共服务组织应当通过依法设立的数据交易场所开展数据交易。
> 从事数据交易活动的市场主体可以依法自主定价。但执行政府定价、政府指导价的除外。
> 自治区相关主管部门制定数据交易价格评估导则，构建交易价格评估指标体系。

[第 53 条 · 前两款指定交易场所和自行定价例外 · 查看 Lean 形式化](广西壮族自治区大数据发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款指定交易场所和自行定价例外。政务部门及财政资金保障运行的公共服务组织开展数据交易时须通过依法设立的数据交易场所。市场主体执行政府定价或政府指导价时，不适用依法自主定价规则。 -/
def mustUseEstablishedVenue
    (governmentDepartment publicServiceOrganization publiclyFundedOperation : Bool) : Bool :=
  governmentDepartment || (publicServiceOrganization && publiclyFundedOperation)

def permitsSelfPricing
    (marketEntity governmentSetPrice governmentGuidedPrice : Bool) : Bool :=
  marketEntity && !(governmentSetPrice || governmentGuidedPrice)

theorem fundedPublicServiceUsesVenueAndGuidedPriceBarsSelfPricing
    (governmentDepartment marketEntity governmentSetPrice : Bool) :
    mustUseEstablishedVenue governmentDepartment true true = true ∧
      permitsSelfPricing marketEntity governmentSetPrice true = false := by
  simp [mustUseEstablishedVenue, permitsSelfPricing]

example : mustUseEstablishedVenue false true true = true := rfl
example : mustUseEstablishedVenue false true false = false := rfl
example : permitsSelfPricing true false false = true := rfl
example : permitsSelfPricing true false true = false := rfl
```

</details>

### [广西壮族自治区安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c)

索引公布日 2024-03-28，施行日 2024-06-01。

> 第十七条　生产经营单位主要负责人应当依法履行职责，定期研究安全生产工作，组织全面检查，并向职工大会或者职工代表大会报告安全生产情况。
> 依法不需要建立职工大会或者职工代表大会的企业、个体工商户等生产经营单位，应当每年至少向从业人员通报一次安全生产工作情况。

[第 17 条 · 生产经营单位安全生产情况的报告或通报 · 查看 Lean 形式化](广西壮族自治区安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营单位安全生产情况的报告或通报。依法应建立职工大会或职工代表大会的单位向职工大会或者职工代表大会报告。依法无须建立的单位每年至少向从业人员通报一次。 -/
def safetyReportingSatisfied (meetingRequired reportToMeeting : Bool) (annualNotices : Nat) : Prop :=
  if meetingRequired then reportToMeeting = true else 1 ≤ annualNotices
theorem oneAnnualNoticeSufficesForExemptUnit :
    safetyReportingSatisfied false false 1 := by
  unfold safetyReportingSatisfied
  decide
example : safetyReportingSatisfied true true 0 := by
  unfold safetyReportingSatisfied
  decide
example : ¬ safetyReportingSatisfied true false 2 := by
  unfold safetyReportingSatisfied
  decide
example : ¬ safetyReportingSatisfied false true 0 := by
  unfold safetyReportingSatisfied
  decide
```

</details>

> 第五十五条　设区的市、县级人民政府和负有安全生产监督管理职责的部门接到生产安全事故报告后，应当立即按照国家和自治区有关规定上报事故情况。
> 设区的市、县级人民政府应当在接到生产安全事故报告后三十分钟内直报自治区人民政府应急管理部门；属于较大以上等级事故的，还应当在一小时内书面报告。

[第 55 条 · 设区的市、县级人民政府接报后的直报和书面报告时限 · 查看 Lean 形式化](广西壮族自治区安全生产条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市、县级人民政府接报后的直报和书面报告时限。接报后三十分钟内直报自治区人民政府应急管理部门；较大以上等级事故另须一小时内书面报告。分钟数从接报时起计。 -/
def accidentFollowupTimely (majorOrAbove : Bool) (directMinutes : Nat)
    (writtenMinutes : Option Nat) : Prop :=
  directMinutes ≤ 30 ∧
    (if majorOrAbove then
      match writtenMinutes with
      | some minutes => minutes ≤ 60
      | none => False
    else True)
theorem bothAccidentReportingDeadlinesAreInclusive :
    accidentFollowupTimely true 30 (some 60) := by
  unfold accidentFollowupTimely
  decide
example : accidentFollowupTimely false 30 none := by
  unfold accidentFollowupTimely
  decide
example : ¬ accidentFollowupTimely true 30 none := by
  unfold accidentFollowupTimely
  decide
example : ¬ accidentFollowupTimely false 31 none := by
  unfold accidentFollowupTimely
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60)

索引公布日 2010-07-30。

> 第四条　儿童从年满六周岁起，接受九年义务教育。视力残疾、听力语言残疾、智力残疾的适龄儿童、少年，接受九年义务教育的入学年龄可适当延缓。义务教育阶段普通学校随班就读、普通学校附设特殊教育班和特殊教育学校招生的起始年龄，由县级人民政府教育行政部门确定。

[第 4 条 · 第一款起始年龄与特殊情形 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款起始年龄与特殊情形。儿童满六周岁起接受九年义务教育，法定三类残疾的适龄儿童少年可适当延缓入学。 -/
def reachedOrdinaryEntryAge (age : Nat) : Bool :=
  decide (6 ≤ age)

def mayDelayEntry (schoolAge visual hearingLanguage intellectual : Bool) : Bool :=
  schoolAge && (visual || hearingLanguage || intellectual)

theorem eligibleChildMayQualifyForDelay :
    reachedOrdinaryEntryAge 6 = true ∧
    mayDelayEntry true true false false = true := by decide

example : reachedOrdinaryEntryAge 5 = false := by decide
example : reachedOrdinaryEntryAge 7 = true := by decide
example : mayDelayEntry true false true false = true := by decide
example : mayDelayEntry true false false false = false := by decide
```

</details>

> 第五条　各级人民政府应当保障适龄儿童、少年在户籍所在地免试就近入学。义务教育阶段学校不得以任何名义、采取任何形式的选拔性考试录取新生，不得拒收本招生区域范围内或者由教育行政部门统筹安排的符合入学条件的适龄儿童、少年入学。

[第 5 条 · 学校不得拒收的条件 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国义务教育法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校不得拒收的条件。义务教育阶段学校不得拒收符合入学条件且在招生区域内或由教育行政部门统筹安排的适龄儿童少年。 -/
def refusalProhibited (schoolAge entryEligible localArea departmentPlacement : Bool) : Bool :=
  schoolAge && entryEligible && (localArea || departmentPlacement)

theorem placementProtectsEligibleChildOutsideArea :
    refusalProhibited true true false true = true := by decide

example : refusalProhibited true true true false = true := by decide
example : refusalProhibited true false true true = false := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第二十一条　申请减免防空地下室易地建设费，符合本办法第二十条规定的减免情形之一的，建设单位可以向人民防空主管部门提出书面申请，经财政部门审核后，由人民防空主管部门按照法定批准权限办理，并报上一级主管部门备案。

[第 21 条 · 易地建设费减免的书面申请和行政办理 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费减免的书面申请和行政办理。满足法定减免情形之一的建设单位可书面申请。行政办理需经财政审核、遵循批准权限并报上级备案。 -/
def feeReliefProcessed (eligible written financeReviewed withinAuthority filedAbove : Bool) : Prop :=
  eligible = true ∧ written = true ∧ financeReviewed = true ∧
    withinAuthority = true ∧ filedAbove = true

theorem feeReliefProcessingRequiresReviewAndFiling
    (eligible written financeReviewed withinAuthority filedAbove : Bool)
    (h : feeReliefProcessed eligible written financeReviewed withinAuthority filedAbove) :
    financeReviewed = true ∧ withinAuthority = true ∧ filedAbove = true :=
  h.2.2

example : feeReliefProcessed true true true true true := by unfold feeReliefProcessed; decide
example : ¬ feeReliefProcessed true true false true true := by unfold feeReliefProcessed; decide
example : ¬ feeReliefProcessed true true true true false := by unfold feeReliefProcessed; decide
```

</details>

> 第三十条　人民防空工程的管理者和使用者或者人民防空工程所依附土地的隶属关系变更时，有关单位或者个人应当办理工程档案移交手续，明确维护责任，并将相关情况报人民防空工程所在地县级人民政府人民防空主管部门备案。

[第 30 条 · 关系变更时的档案移交及备案 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国人民防空法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 关系变更时的档案移交及备案。管理者、使用者发生变更或者所依附土地的隶属关系变更时，有关单位或个人办理档案移交，明确责任并向属地县级主管部门备案。 -/
def transferAdministrationCompliant
    (managementOrUseChanged landAffiliationChanged filesTransferred responsibilitySpecified localCountyFiled : Bool) :
    Prop :=
  (managementOrUseChanged = true ∨ landAffiliationChanged = true) →
    filesTransferred = true ∧ responsibilitySpecified = true ∧ localCountyFiled = true

theorem landAffiliationChangeRequiresTransferAndFiling
    (managementOrUseChanged landAffiliationChanged filesTransferred responsibilitySpecified localCountyFiled : Bool)
    (changed : landAffiliationChanged = true)
    (h : transferAdministrationCompliant managementOrUseChanged landAffiliationChanged
      filesTransferred responsibilitySpecified localCountyFiled) :
    filesTransferred = true ∧ responsibilitySpecified = true ∧ localCountyFiled = true :=
  h (Or.inr changed)

example : transferAdministrationCompliant false true true true true := by
  unfold transferAdministrationCompliant
  decide
example : ¬ transferAdministrationCompliant true false true true false := by
  unfold transferAdministrationCompliant
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e)

索引公布日 2016-03-31，施行日 2016-03-31。

> 第十二条　县级以上人民代表大会会议期间，十分之一以上代表书面联名，可以向本级人民代表大会提议组织特定问题的调查委员会，由主席团提请全体会议决定。

[第 12 条 · 提议组织特定问题调查委员会 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提议组织特定问题调查委员会。县级以上人民代表大会会议期间，至少十分之一的代表可以书面联名向本级人民代表大会提议组织特定问题调查委员会。 -/
def canProposeInvestigationCommittee
    (atLeastCounty duringMeeting inWriting : Bool) (total signers : Nat) : Prop :=
  atLeastCounty = true ∧ duringMeeting = true ∧ inWriting = true ∧
    0 < total ∧ signers ≤ total ∧ total ≤ 10 * signers

theorem oneOfTenMeetsInvestigationThreshold :
    canProposeInvestigationCommittee true true true 10 1 := by
  unfold canProposeInvestigationCommittee
  decide

example : canProposeInvestigationCommittee true true true 11 2 := by
  unfold canProposeInvestigationCommittee
  decide
example : ¬ canProposeInvestigationCommittee true true true 11 1 := by
  unfold canProposeInvestigationCommittee
  decide
example : ¬ canProposeInvestigationCommittee false true true 10 1 := by
  unfold canProposeInvestigationCommittee
  decide
```

</details>

> 第十四条　在人民代表大会闭会期间，代表可以按照便于组织和开展活动的原则组成代表小组，每个代表小组推选一至三名召集人，负责召集本小组的活动。其主要活动内容：
> （一）学习、宣传宪法、法律、法规，以及上级和本级人民代表大会及其常务委员会的决议、决定；
> （二）进行调查研究；
> （三）开展视察和其他形式的代表活动；
> （四）联系人民群众，听取他们的意见和要求，及时向有关部门反映；
> （五）交流代表活动经验。

[第 14 条 · 闭会期间代表小组的召集人数 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间代表小组的召集人数。闭会期间组成代表小组，每组推选一至三名召集人。本模型仅检验适用期间和召集人数。 -/
def validConvenerCount (duringRecess : Bool) (conveners : Nat) : Prop :=
  duringRecess = true ∧ 1 ≤ conveners ∧ conveners ≤ 3

theorem threeConvenersPermittedDuringRecess : validConvenerCount true 3 := by
  unfold validConvenerCount
  decide

example : validConvenerCount true 1 := by
  unfold validConvenerCount
  decide
example : ¬ validConvenerCount true 0 := by
  unfold validConvenerCount
  decide
example : ¬ validConvenerCount true 4 := by
  unfold validConvenerCount
  decide
example : ¬ validConvenerCount false 2 := by
  unfold validConvenerCount
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国公路法》办法](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第二十四条　货运车辆进入收费公路，应当按照核定吨位或者计重的方式收取车辆通行费。收取车辆通行费的车辆分类标准，按照国家和自治区规定执行。车辆行驶证上标注的吨位与国家公告的车辆吨位标准不一致的，按照国家公告的车辆吨位标准计量收费。
> 任何单位和个人不得拒缴、逃缴收费公路车辆通行费。

[第 24 条 · 收费公路货运车辆的吨位不一致规则 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国公路法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费公路货运车辆的吨位不一致规则。行驶证标注吨位与国家公告的车辆吨位标准不一致时，按照国家公告的吨位标准计量收费。 -/
def specialTollTonnage (licensed announced : Nat) : Option Nat :=
  if licensed = announced then none else some announced

theorem differentTonnageUsesAnnouncedStandard (licensed announced : Nat)
    (h : licensed ≠ announced) : specialTollTonnage licensed announced = some announced := by
  simp [specialTollTonnage, h]

example : specialTollTonnage 8 10 = some 10 := by decide
example : specialTollTonnage 10 8 = some 8 := by decide
example : specialTollTonnage 10 10 = none := by decide
```

</details>

> 第二十九条　进入高速公路以及其他封闭式收费公路的车辆，应当凭通行卡（券）入出。有下列情形之一的，由收费单位按照自治区人民政府交通运输主管部门和价格主管部门的有关规定计费：
> （一）无通行卡（券）的；
> （二）持无效通行卡（券）的；
> （三）逆向行驶或者U型行驶的；
> （四）出入口车牌号与车辆不一致的。

[第 29 条 · 高速公路和其他封闭式收费公路通行的特别计费情形 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国公路法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高速公路和其他封闭式收费公路通行的特别计费情形。无卡券、卡券无效、逆向或U型行驶、出入口车牌号与车辆不一致，任一情形均触发收费单位按有关规定计费。 -/
inductive PassageCard where
  | absent | invalid | valid

def specialPassageToll (card : PassageCard) (reverse uTurn plateMismatch : Bool) : Bool :=
  let cardProblem := match card with
    | .absent | .invalid => true
    | .valid => false
  cardProblem || reverse || uTurn || plateMismatch

theorem uTurnTriggersSpecialToll (reverse plateMismatch : Bool) :
    specialPassageToll .valid reverse true plateMismatch = true := by
  cases reverse <;> rfl

example : specialPassageToll .invalid false false false = true := rfl
example : specialPassageToll .valid false false true = true := rfl
example : specialPassageToll .valid false false false = false := rfl
```

</details>

### [广西壮族自治区实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c)

索引公布日 2004-06-03。

> 第八条　农业技术推广机构应当有计划地吸收大中专毕业生充实农业技术推广队伍。
> 农业技术推广机构的人员构成，应当以从事农业技术推广的专业科技人员为主，专业科技人员的比例不得低于总人数的80％。
> 农业技术推广机构的专业科技人员应当具有中等以上有关专业学历，或者经专业考核培训，达到相应的专业技术水平。
> 农业院校应当按照国家和自治区的有关规定，有计划地为农业技术推广机构的科技人员进行培训。

[第 8 条 · 农业技术推广机构的人员构成和资格 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广机构的人员构成和资格。专业科技人员须占总人数至少百分之八十，并各自具备中等以上有关专业学历，或经专业考核培训达到相应专业技术水平。 -/
def staffingRequirements (otherStaff : Nat) (professionals : List (Bool × Bool)) : Prop :=
  5 * professionals.length ≥ 4 * (professionals.length + otherStaff) ∧
    professionals.all (fun qualification => qualification.1 || qualification.2) = true

theorem fourQualifiedProfessionalsSuffice :
    staffingRequirements 1 [(true, false), (false, true), (true, false), (true, true)] := by
  unfold staffingRequirements
  decide

example : staffingRequirements 0 [(false, true)] := by
  unfold staffingRequirements
  decide

example : ¬ staffingRequirements 2 [(true, false), (true, false), (false, true)] := by
  unfold staffingRequirements
  decide

example : ¬ staffingRequirements 0 [(true, false), (false, false)] := by
  unfold staffingRequirements
  decide
```

</details>

> 第二十二条　对推广农业技术作出突出贡献的单位和个人，由市、县人民政府或者农业技术推广主管部门给予表彰或者奖励。
> 对推广农业技术社会效益、经济效益、生态效益特别显著的单位和个人，应当推荐参加自治区科技进步奖的评审。

[第 22 条 · 自治区科技进步奖评审的推荐条件 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国农业技术推广法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区科技进步奖评审的推荐条件。推广农业技术的社会效益、经济效益和生态效益特别显著的单位和个人，应当被推荐参加评审。 -/
def awardReferralRequired (social economic ecological : Bool) : Prop :=
  social = true ∧ economic = true ∧ ecological = true

theorem ecologicalBenefitRequired {social economic ecological : Bool}
    (criteria : awardReferralRequired social economic ecological) : ecological = true :=
  criteria.2.2

example : awardReferralRequired true true true := by
  unfold awardReferralRequired
  decide

example : ¬ awardReferralRequired true true false := by
  unfold awardReferralRequired
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第二十一条　台湾同胞投资者成片开发国有荒山、滩涂用作种植、养殖生产的，经营时间可以长至50年。其产品成熟获益期前，除取得土地使用权所支付的有关费用外，经审批机关批准，可以减免自治区规定征收的其他费用。

[第 21 条 · 台湾同胞投资者成片开发国有荒山、滩涂用于种植养殖 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台湾同胞投资者成片开发国有荒山、滩涂用于种植养殖。上述开发项目经营时间可长至五十年；成熟获益前，经审批可减免自治区规定征收的其他费用，土地使用权取得费用除外。 -/
def developmentTermWithinLimit (qualifyingProject : Bool) (years : Nat) : Bool :=
  qualifyingProject && decide (years ≤ 50)

def mayReduceDevelopmentFee (qualifyingProject beforeMature approved regionalFee landAcquisitionFee : Bool) :
    Bool :=
  qualifyingProject && beforeMature && approved && regionalFee && !landAcquisitionFee

theorem landUseAcquisitionExcluded (q m a r : Bool) :
    mayReduceDevelopmentFee q m a r true = false := by
  simp [mayReduceDevelopmentFee]

example : developmentTermWithinLimit true 50 = true := by decide
example : developmentTermWithinLimit true 51 = false := by decide
example : mayReduceDevelopmentFee true true true true false = true := by decide
example : mayReduceDevelopmentFee true true true true true = false := by decide
```

</details>

> 第二十三条　台湾同胞以资金或者生产设备赠予大陆亲友在本自治区举办的企业，其赠予金额或者实际价值占企业注册资金百分之二十五以上的，按投资企业规模经自治区人民政府、设区的市人民政府台湾事务办公室确认，可以享受自治区人民政府制定的有关优惠政策。

[第 23 条 · 台湾同胞赠予在自治区举办企业的大陆亲友资金或生产设备 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台湾同胞赠予在自治区举办企业的大陆亲友资金或生产设备。赠予金额或实际价值占注册资金至少百分之二十五且经按规模对应的政府台办确认，可以享受自治区有关优惠。 -/
def qualifiesForDonationPreference (eligibleGift confirmed : Bool) (gift capital : Nat) : Bool :=
  eligibleGift && confirmed && decide (0 < capital) && decide (capital ≤ 4 * gift)

theorem quarterDonationMeetsThreshold (gift capital : Nat)
    (positive : 0 < capital) (quarter : capital = 4 * gift) :
    qualifiesForDonationPreference true true gift capital = true := by
  have threshold : capital ≤ 4 * gift := Nat.le_of_eq quarter
  simp [qualifiesForDonationPreference, positive, threshold]

example : qualifiesForDonationPreference true true 25 100 = true := by decide
example : qualifiesForDonationPreference true true 24 100 = false := by decide
example : qualifiesForDonationPreference true false 25 100 = false := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65)

索引公布日 2006-05-26。

> 第十条　下列人员的普通话水平应当达到如下等级标准：
> （一）公务员为三级甲等以上，在乡镇机关工作的公务员可以为三级乙等。
> （二）自治区级广播电台、电视台的播音员、节目主持人为一级甲等；设区的市广播电台、电视台的播音员、节目主持人为一级乙等以上；县级广播电台、电视台的播音员、节目主持人为二级甲等以上。
> （三）影视话剧演员为一级乙等以上。
> （四）教师为二级乙等以上，其中从事语文教学的教师和对外汉语教学的教师不得低于二级甲等；县级人民政府驻地以外的乡镇、村学校的教师可以为三级甲等以上，其中从事语文教学的教师不得低于二级乙等。
> （五）普通高等院校、中等职业学校的学生为三级甲等以上，其中汉语言文学专业、师范类专业以及其他与口语表达密切相关专业的学生不得低于二级乙等。
> （六）公共服务行业的播音员、解说员、导游员、话务员等特定岗位人员为二级乙等以上。
> 前款所列人员的普通话水平尚未达到前款规定标准的，分别由人事行政部门、广播电视行政部门、文化行政部门、教育行政部门和公共服务行业主管部门根据情况进行培训。
> 1956年1月1日以前出生的在职公务员和1954年1月1日以前出生的在职教师的普通话水平，不适用本条第一款第一项和第四项的规定。

[第 10 条 · 公务员的普通话等级 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务员的普通话等级。等级用从高到低的序号表示，三级甲等为5，三级乙等为6。乡镇机关公务员可为三级乙等。在职且1956年1月1日前出生的公务员不适用该等级要求。 -/
def civilServantMandarinCompliant (inService bornBeforeCutoff township : Bool) (rank : Fin 6) : Bool :=
  (inService && bornBeforeCutoff) ||
    decide (rank.val < (if township then 6 else 5))

theorem gradeThreeBAllowedInTownship :
    civilServantMandarinCompliant true false true 5 = true ∧
    civilServantMandarinCompliant true false false 5 = false := by decide

example : civilServantMandarinCompliant true true false 5 = true := by decide
example : civilServantMandarinCompliant false true false 5 = false := by decide
example : civilServantMandarinCompliant true false false 4 = true := by decide
```

</details>

> 第十五条　国家机关公文、教科书不得使用不符合现代汉语词汇和语法规范的网络词语。新闻报道除需要外，不得使用不符合现代汉语词汇和语法规范的网络词语。

[第 15 条 · 三类文本中的非规范网络词语 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类文本中的非规范网络词语。国家机关公文和教科书不得使用不符合现代汉语词汇和语法规范的网络词语。新闻报道有需要时适用例外。 -/
inductive CoveredText where
  | officialDocument | textbook | newsReport

def webTermsPermitted (kind : CoveredText) (usesNonstandardTerms needed : Bool) : Bool :=
  !usesNonstandardTerms ||
    match kind with
    | .officialDocument | .textbook => false
    | .newsReport => needed

theorem necessityExceptionLimitedToNews :
    webTermsPermitted .newsReport true true = true ∧
    webTermsPermitted .officialDocument true true = false ∧
    webTermsPermitted .textbook true true = false := by decide

example : webTermsPermitted .newsReport true false = false := by decide
example : webTermsPermitted .textbook false false = true := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国城乡规划法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第二十五条　建设单位应当在取得选址意见书后2年内取得建设用地规划许可证；期满需要延续的，应当在期限届满30日前向城乡规划主管部门提出申请，经批准可以延续1次，期限不得超过2年。未获得延续批准或者在规定的期限内未取得建设用地规划许可证的，选址意见书失效。

[第 25 条 · 选址意见书延期 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国城乡规划法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选址意见书延期。期满需要延续的，应至少提前三十日向城乡规划主管部门申请，经批准可延续一次，期限不超过两年。 -/
def siteOpinionExtensionMeetsRequirements (needed correctAuthority approved : Bool)
    (daysBefore previousExtensions extensionYears : Nat) : Prop :=
  needed = true ∧ correctAuthority = true ∧ approved = true ∧
    30 ≤ daysBefore ∧ previousExtensions = 0 ∧ extensionYears ≤ 2

theorem no_second_site_opinion_extension
    {needed correctAuthority approved : Bool}
    {daysBefore previousExtensions extensionYears : Nat}
    (prior : 0 < previousExtensions) :
    ¬ siteOpinionExtensionMeetsRequirements needed correctAuthority approved
      daysBefore previousExtensions extensionYears := by
  intro meets
  exact (Nat.ne_of_gt prior) meets.2.2.2.2.1

example : siteOpinionExtensionMeetsRequirements true true true 30 0 2 := by
  unfold siteOpinionExtensionMeetsRequirements
  decide

example : ¬ siteOpinionExtensionMeetsRequirements true true true 29 0 2 := by
  unfold siteOpinionExtensionMeetsRequirements
  decide
```

</details>

> 第四十四条　城乡规划主管部门或者自治区人民政府确定的镇人民政府审查规划许可申请时，对申请事项直接关系他人重大利益，且在已经公布的控制性详细规划、修建性详细规划和建设工程设计方案的总平面图中未明确的，应当在建设工程所涉区域进行公告。公告的期限不少于20日。申请人、利害关系人享有陈述权和申辩权，城乡规划主管部门或者自治区人民政府确定的镇人民政府应当听取申请人、利害关系人的意见。申请人、利害关系人要求听证的，应当依法组织听证。

[第 44 条 · 规划许可审查中公告的触发与期限 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国城乡规划法》办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划许可审查中公告的触发与期限。申请事项直接关系他人重大利益且在公布的三类材料中均未明确时，须在建设工程所涉区域公告不少于二十日。 -/
def planningNoticeMeetsRequirements
    (directMajorInterest specifiedInPublishedMaterials postedInProjectArea : Bool)
    (noticeDays : Nat) : Prop :=
  (directMajorInterest = true ∧ specifiedInPublishedMaterials = false) →
    postedInProjectArea = true ∧ 20 ≤ noticeDays

theorem triggered_notice_minimum (noticeDays : Nat) :
    planningNoticeMeetsRequirements true false true noticeDays ↔
      20 ≤ noticeDays := by
  simp [planningNoticeMeetsRequirements]

example : planningNoticeMeetsRequirements true false true 20 := by
  unfold planningNoticeMeetsRequirements
  decide

example : ¬ planningNoticeMeetsRequirements true false true 19 := by
  unfold planningNoticeMeetsRequirements
  decide

example : planningNoticeMeetsRequirements true true false 0 := by
  unfold planningNoticeMeetsRequirements
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda)

索引公布日 2026-03-25，施行日 2026-03-25。

> 第九条　本社区内年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。

[第 9 条 · 本社区居民选举权和被选举权的年龄及例外 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本社区居民选举权和被选举权的年龄及例外。本社区居民须年满十八周岁且未依法被剥夺政治权利。 -/
def residentElectionEligible (localResident deprived : Bool) (age : Nat) : Prop :=
  localResident = true ∧ 18 ≤ age ∧ deprived = false

theorem deprivationBarsEligibility (localResident : Bool) (age : Nat) :
    ¬ residentElectionEligible localResident true age := by
  simp [residentElectionEligible]

example : residentElectionEligible true false 18 := by unfold residentElectionEligible; decide
example : ¬ residentElectionEligible true false 17 := by unfold residentElectionEligible; decide
```

</details>

> 第十一条　居民委员会主任、副主任和委员实行差额选举。选举会议由本社区全体有选举权的居民、户代表过半数，或者三分之二以上的居民代表参加选举，方为有效。候选人须获得参加会议人数过半数选票，始得当选。

[第 11 条 · 选举出席门槛和候选人票数 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举出席门槛和候选人票数。居民或户代表须过半出席，居民代表须至少三分之二出席，候选人须获到会人数过半数选票。 -/
def communityElectionPass (byRepresentatives : Bool) (total present votes : Nat) : Prop :=
  votes ≤ present ∧ present ≤ total ∧ present < 2 * votes ∧
    (if byRepresentatives then 2 * total ≤ 3 * present else total < 2 * present)

theorem electionWithSixOfNine (votes : Nat) :
    communityElectionPass true 9 6 votes ↔ 4 ≤ votes ∧ votes ≤ 6 := by
  simp only [communityElectionPass, if_true]
  omega

example : communityElectionPass true 9 6 4 := by unfold communityElectionPass; decide
example : ¬ communityElectionPass true 9 6 3 := by unfold communityElectionPass; decide
```

</details>

### [广西壮族自治区实施《中华人民共和国妇女权益保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061)

索引公布日 2010-07-30。

> 第十一条　女性占多数的单位，应当有女性管理人员。
> 居民委员会、村民委员会成员中，妇女应当有适当的名额。村民委员会选举中可以单独设立妇女委员岗位，专职专选。

[第 11 条 · 单位女性管理人员配置 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位女性管理人员配置。女性占多数的单位应当有女性管理人员。 -/
def womenManagersRequired (women others : Nat) : Bool :=
  decide (others < women)

theorem oneMoreWomanTriggersRequirement (others : Nat) :
    womenManagersRequired (others + 1) others = true := by
  simp [womenManagersRequired]

example : womenManagersRequired 6 5 = true := rfl
example : womenManagersRequired 5 5 = false := rfl
```

</details>

> 第三十六条　离婚时，房屋居住使用权或者承租权归男方享有，女方无房居住又无经济能力另行租房的，应当准予女方暂时居住或者由有经济能力的男方租房供其暂时居住，暂时居住时间不超过两年。男方提供住所确有困难但经济上有负担能力的，应当给予女方一次性经济帮助。

[第 36 条 · 离婚时女方暂时居住安排 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离婚时女方暂时居住安排。离婚时男方享有房屋居住使用权或承租权，且女方无房居住又无力另行租房的，应安排暂时居住，期限不超过两年。 -/
def temporaryHousingRequired
    (divorcing hisUseRight hisLease herHousing herCanRent : Bool) : Bool :=
  divorcing && (hisUseRight || hisLease) && !herHousing && !herCanRent

def temporaryHousingTermFits (months : Nat) : Bool :=
  decide (months ≤ 24)

theorem twentyFourMonthsWithinLimit : temporaryHousingTermFits 24 = true := rfl

example : temporaryHousingRequired true false true false false = true := rfl
example : temporaryHousingRequired true true false false true = false := rfl
example : temporaryHousingTermFits 25 = false := rfl
```

</details>

### [广西壮族自治区实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第八条　因工作需要调动工会主席、副主席工作的，应当事先书面征得本级工会委员会和上一级工会的同意，有关工会组织应当在接到书面意见之日起三十日内作出书面答复。
> 工会主席、副主席、经费审查委员会主任空缺时，应及时补选，空缺时间不得超过六个月。

[第 8 条 · 工会主席和副主席因工作需要调动的程序 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会主席和副主席因工作需要调动的程序。调动前需取得本级工会委员会和上一级工会的书面同意，两个组织各自在收到书面意见后三十日内书面答复。 -/
def meetsTransferProcedure (localConsent upperConsent localWritten upperWritten : Prop)
    (localDays upperDays : Nat) : Prop :=
  localConsent ∧ upperConsent ∧ localWritten ∧ upperWritten ∧
    localDays ≤ 30 ∧ upperDays ≤ 30

theorem transferRequiresUpperConsent {localConsent upperConsent localWritten upperWritten : Prop}
    {localDays upperDays : Nat} (missing : ¬ upperConsent) :
    ¬ meetsTransferProcedure localConsent upperConsent localWritten upperWritten localDays upperDays :=
  fun compliance => missing compliance.2.1

example : meetsTransferProcedure True True True True 30 30 := by
  unfold meetsTransferProcedure
  decide

example : ¬ meetsTransferProcedure True True True True 30 31 := by
  unfold meetsTransferProcedure
  decide
```

</details>

> 第十三条　用人单位单方面解除职工劳动合同时，应当在作出解除合同的决定前十日将理由通知工会，工会应当在七日内召开有关会议研究并提出意见。对工会提出的不同意见，用人单位应当及时研究并在七日内书面答复工会。

[第 13 条 · 用人单位单方解除劳动合同的通知与工会意见程序 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国工会法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位单方解除劳动合同的通知与工会意见程序。以作出决定前十日通知理由、工会七日内开会提出意见为约束。如工会提出不同意见，用人单位须及时研究并于七日内书面答复。 -/
def meetsTerminationConsultation (noticeLead unionDays replyDays : Nat)
    (reasonGiven unionMeetingAndOpinion disagreement timelyReview writtenReply : Prop) : Prop :=
  10 ≤ noticeLead ∧ reasonGiven ∧ unionDays ≤ 7 ∧ unionMeetingAndOpinion ∧
    (disagreement → timelyReview ∧ writtenReply ∧ replyDays ≤ 7)

theorem disagreementRequiresWrittenReply {lead unionDays replyDays : Nat}
    {reasonGiven unionMeetingAndOpinion disagreement timelyReview writtenReply : Prop}
    (h : meetsTerminationConsultation lead unionDays replyDays reasonGiven unionMeetingAndOpinion
      disagreement timelyReview writtenReply) (differed : disagreement) : writtenReply :=
  (h.2.2.2.2 differed).2.1

example : meetsTerminationConsultation 10 7 7 True True True True True := by
  unfold meetsTerminationConsultation
  decide

example : ¬ meetsTerminationConsultation 10 7 8 True True True True True := by
  unfold meetsTerminationConsultation
  decide

example : meetsTerminationConsultation 10 7 8 True True False False False := by
  unfold meetsTerminationConsultation
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a)

索引公布日 2005-12-03。

> 第三条　归侨、侨眷的身份，由其常住户口所在地的县级以上人民政府负责侨务工作的机构根据本人申请，并按照法律法规的有关规定进行审核认定。
> 与华侨、归侨有五年以上扶养关系，并在提出认定侨眷身份申请时仍保持扶养关系的亲属，有权依法申请认定侨眷身份；申请时应当提供由公证机构出具的扶养证明。
> 申请人对县级以上人民政府负责侨务工作的机构作出的不予认定其归侨、侨眷身份的决定不服的，有权依法申请行政复议或者提起行政诉讼。

[第 3 条 · 以扶养关系申请认定侨眷身份的亲属 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以扶养关系申请认定侨眷身份的亲属。扶养满五年，申请时关系仍存续，并提交公证机构出具的扶养证明 -/
def supportBasedApplicationConditions
    (years : Nat) (supportContinues notarizedProof : Bool) : Bool :=
  decide (5 ≤ years) && supportContinues && notarizedProof

theorem fewer_than_five_years_insufficient (years : Nat) (short : years < 5)
    (supportContinues notarizedProof : Bool) :
    supportBasedApplicationConditions years supportContinues notarizedProof = false := by
  have belowThreshold : ¬ 5 ≤ years := Nat.not_le.mpr short
  simp [supportBasedApplicationConditions, belowThreshold]

example : supportBasedApplicationConditions 5 true true = true := by decide
example : supportBasedApplicationConditions 8 false true = false := by decide
```

</details>

> 第六条　华侨回国在本自治区定居的，可以由下列地方的县级人民政府和有关部门按照国家有关规定予以安置：
> （一）原籍地；
> （二）直系亲属所在地；
> （三）与华侨订立扶养协议的非直系亲属所在地；
> （四）购买、自建住宅所在地。

[第 6 条 · 华侨回国在自治区定居的安置地点 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 华侨回国在自治区定居的安置地点。原籍地、直系亲属所在地、订立扶养协议的非直系亲属所在地、购买或自建住宅所在地 -/
def settlementLocation
    (origin directRelative nonDirectRelative supportAgreement purchasedOrBuiltHome : Bool) : Bool :=
  origin || directRelative || (nonDirectRelative && supportAgreement) || purchasedOrBuiltHome

theorem non_direct_relative_alone_requires_agreement (agreement : Bool) :
    settlementLocation false false true agreement false = agreement := by
  cases agreement <;> decide

example : settlementLocation false false true true false = true := by decide
example : settlementLocation false false true false false = false := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国招标投标法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5)

索引公布日 2015-12-10。

> 第十一条　依法必须进行招标的工程建设项目进行施工招标，应当具备下列条件：
> （一）招标人已经依法成立；
> （二）招标项目需要履行审批手续的，已经批准；
> （三）招标范围、招标方式和招标组织形式应当履行审批、核准手续的，已经审批、核准；
> （四）有相应资金或者资金来源已经落实；
> （五）有招标所需的设计图纸以及技术资料。

[第 11 条 · 依法必须招标的工程建设项目施工招标 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国招标投标法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法必须招标的工程建设项目施工招标。依法成立、所需项目审批、所需招标事项审批核准、相应资金或落实的资金来源以及所需图纸和技术资料须满足。 -/
def constructionTenderReady
    (established projectApprovalRequired projectApproved tenderApprovalRequired tenderApproved
      funds fundingSource drawings technicalMaterials : Bool) : Bool :=
  established && (!projectApprovalRequired || projectApproved) &&
    (!tenderApprovalRequired || tenderApproved) && (funds || fundingSource) &&
    drawings && technicalMaterials

theorem projectApprovalRequiredButMissing
    (established tenderApprovalRequired tenderApproved funds fundingSource drawings technicalMaterials : Bool) :
    constructionTenderReady established true false tenderApprovalRequired tenderApproved
      funds fundingSource drawings technicalMaterials = false := by
  simp [constructionTenderReady]

example : constructionTenderReady true false false true true false true true true = true := by decide
example : constructionTenderReady true true false true true true false true true = false := by decide
```

</details>

> 第十八条　投标文件有下列情形之一的,招标人应当拒收:
> (一)投标文件逾期送达或者未送达指定地点的;
> (二)投标文件未按照招标文件要求密封的;
> (三)提交投标文件的申请人未通过资格预审的。

[第 18 条 · 投标文件的拒收 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国招标投标法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投标文件的拒收。逾期送达、未送达指定地点、未按要求密封或提交人未通过资格预审时应拒收。 -/
def tenderMustBeRejected (late wrongPlace improperlySealed failedPrequalification : Bool) : Bool :=
  late || wrongPlace || improperlySealed || failedPrequalification

theorem wrongDeliveryPlaceRequiresRejection (late improperlySealed failedPrequalification : Bool) :
    tenderMustBeRejected late true improperlySealed failedPrequalification = true := by
  simp [tenderMustBeRejected]

example : tenderMustBeRejected false true false false = true := by decide
example : tenderMustBeRejected false false false true = true := by decide
example : tenderMustBeRejected false false false false = false := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6)

索引公布日 2010-07-30。

> 第八条　未经县级以上人民政府教育行政部门或者主管部门以及学校同意，教师有权拒绝任何组织或者个人强制其从事非教育教学活动。

[第 8 条 · 教师拒绝被强制从事非教育教学活动的权利 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师拒绝被强制从事非教育教学活动的权利。强制的非教育教学活动缺少学校同意或县级以上教育行政部门和主管部门均未同意时，教师有权拒绝。 -/
def mayRefuseForcedActivity
    (forced nonTeaching educationAuthorityConsent competentDepartmentConsent schoolConsent : Bool) :
    Bool :=
  forced && nonTeaching &&
    !((educationAuthorityConsent || competentDepartmentConsent) && schoolConsent)

theorem educationAuthorityConsentAloneInsufficient :
    mayRefuseForcedActivity true true true false false = true := by decide

example : mayRefuseForcedActivity true true false false true = true := by decide

example : mayRefuseForcedActivity true true false true true = false := by decide
```

</details>

> 第二十二条　学校或者其他教育机构每年度对教师的政治思想、业务水平、工作态度和工作成绩进行考核。
> 各级人民政府教育行政部门应当对教师考核工作进行指导、监督。

[第 22 条 · 学校或者其他教育机构对教师进行年度考核的四项内容 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国教师法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校或者其他教育机构对教师进行年度考核的四项内容。按年度开展考核，并覆盖政治思想、业务水平、工作态度和工作成绩。 -/
def annualAssessmentComplete
    (annual politicalConduct professionalCompetence workAttitude workPerformance : Bool) : Bool :=
  annual && politicalConduct && professionalCompetence && workAttitude && workPerformance

theorem missingPerformanceMakesAssessmentIncomplete :
    annualAssessmentComplete true true true true false = false := by decide

example : annualAssessmentComplete true true true true true = true := by decide

example : annualAssessmentComplete false true true true true = false := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国未成年人保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c)

索引公布日 2017-12-21，施行日 2017-12-01。

> 第十二条　父母或者其他监护人不得实施下列行为：
> （一）歧视、侮辱、虐待、遗弃未成年人；
> （二）教唆、诱骗、胁迫、纵容或者包庇未成年人违法犯罪；
> （三）强迫、纵容未成年人辍学，利用或者强迫未成年人卖艺、乞讨；
> （四）强迫未成年人订婚或者与异性同居；
> （五）未在确保安全的情况下让未满八周岁或者需要特别照顾的未成年人独处；
> （六）非法侵占、处分未成年人财产；
> （七）法律、法规规定的其他禁止行为。

[第 12 条 · 监护人让未成年人独处的限制 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国未成年人保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人让未成年人独处的限制。父母或者其他监护人未确保安全时，不得让未满八周岁或者需要特别照顾的未成年人独处。 -/
def guardianAloneProhibited (age : Nat) (needsSpecialCare safetyEnsured : Bool) : Bool :=
  (decide (age < 8) || needsSpecialCare) && !safetyEnsured

theorem special_care_alone_without_safety (age : Nat) :
    guardianAloneProhibited age true false = true := by
  simp [guardianAloneProhibited]

example : guardianAloneProhibited 7 false false = true := by decide

example : guardianAloneProhibited 8 false false = false := by decide

example : guardianAloneProhibited 7 true true = false := by decide
```

</details>

> 第四十八条　父母应当在外出务工前将务工地点、居住地址和联系电话等信息，告知留守未成年人就读学校、住所地的居民委员会、村民委员会，并经常保持联系。
> 父母外出务工后应当与留守未成年子女每个月至少联系一次，及时了解其生活、学习和身心健康状况，并提供必要的生活保障。

[第 48 条 · 外出务工后与留守子女联系 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国未成年人保护法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外出务工后与留守子女联系。父母外出务工后应当每月至少与留守未成年子女联系一次。本模型仅覆盖联系频次。 -/
def monthlyContactCompliant (parentWorkingAway childLeftBehindMinor : Bool)
    (contactsInMonth : Nat) : Prop :=
  parentWorkingAway = true ∧ childLeftBehindMinor = true → 1 ≤ contactsInMonth

theorem monthly_contact_iff_positive (contactsInMonth : Nat) :
    monthlyContactCompliant true true contactsInMonth ↔ 0 < contactsInMonth := by
  simp [monthlyContactCompliant, Nat.succ_le_iff]

example : monthlyContactCompliant true true 1 := by
  unfold monthlyContactCompliant
  decide

example : ¬ monthlyContactCompliant true true 0 := by
  unfold monthlyContactCompliant
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f)

索引公布日 2026-03-25，施行日 2026-03-25。

> 第二十二条　村民代表会议由村民委员会成员和村民代表组成。村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
> 村民代表由村民选举委员会组织村民按每五户至十五户推选一人，或者由各村民小组推选若干人。村民代表的任期与村民委员会的任期相同，可以连选连任。
> 村民代表任期内需要变更的，按照原推选方式进行。

[第 22 条 · 村民代表会议构成比例 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议构成比例。按会议全体组成人员计算，村民代表至少占五分之四，妇女村民代表至少占三分之一。 -/
def representativeComposition (total representatives womenRepresentatives : Nat) : Prop :=
  0 < total ∧ womenRepresentatives ≤ representatives ∧ representatives ≤ total ∧
  4 * total ≤ 5 * representatives ∧ total ≤ 3 * womenRepresentatives

theorem minimum_composition_for_fifteen : representativeComposition 15 12 5 := by
  unfold representativeComposition
  decide

example : ¬ representativeComposition 15 11 5 := by
  unfold representativeComposition
  decide
example : ¬ representativeComposition 15 12 4 := by
  unfold representativeComposition
  decide
```

</details>

> 第二十五条　村民代表会议由村民委员会召集，每季度召开一次。有五分之一以上的村民代表提议，应当在十日内召集村民代表会议。
> 召开村民代表会议，村民委员会应当提前三日将拟讨论决定的事项通知村民代表会议组成人员，重要事项应当提供相关材料。
> 村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
> 村民代表会议讨论决定事项应当形成会议记录。

[第 25 条 · 村民代表会议出席及表决比例 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议出席及表决比例。出席人员须达到组成人员三分之二，决定须有严格过半数出席人员同意。 -/
def representativeDecisionThreshold (total attendees approvals : Nat) : Prop :=
  0 < total ∧ attendees ≤ total ∧ approvals ≤ attendees ∧
  2 * total ≤ 3 * attendees ∧ attendees < 2 * approvals

theorem exactly_half_does_not_pass (total attendees approvals : Nat)
    (half : attendees = 2 * approvals) : ¬ representativeDecisionThreshold total attendees approvals := by
  intro decision
  exact (Nat.ne_of_lt decision.2.2.2.2) half

example : representativeDecisionThreshold 12 8 5 := by
  unfold representativeDecisionThreshold
  decide
example : ¬ representativeDecisionThreshold 12 7 5 := by
  unfold representativeDecisionThreshold
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国森林法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第九条　依法确定给单位或者个人使用的国有林地，有下列情形之一的，由县级以上人民政府林业主管部门报本级人民政府批准后，收回林地使用权：
> （一）连续两年闲置、荒芜的；
> （二）擅自用于非林业生产的；
> （三）造成林地严重破坏，不采取补救措施的。

[第 9 条 · 收回依法确定给单位或个人使用的国有林地使用权 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国森林法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收回依法确定给单位或个人使用的国有林地使用权。有连续两年闲置荒芜、擅自用于非林业生产，或者严重破坏且未补救之一，并经本级人民政府批准，由县级以上林业主管部门收回。 -/
def stateForestUseRecovery
    (lawfullyAssigned approved idleAndBarrenTwoYears unauthorizedNonForestry severeDamage remedied : Bool) :
    Bool :=
  lawfullyAssigned && approved &&
    (idleAndBarrenTwoYears || unauthorizedNonForestry || (severeDamage && !remedied))

theorem severeUnremediedDamageTriggersRecovery (idle unauthorized : Bool) :
    stateForestUseRecovery true true idle unauthorized true false = true := by
  simp [stateForestUseRecovery]

example : stateForestUseRecovery true true false true false true = true := by decide
example : stateForestUseRecovery true true false false true true = false := by decide
example : stateForestUseRecovery true false true false false false = false := by decide
```

</details>

> 第二十七条　实行造林检查验收制度。各级人民政府每年应当组织对造林情况进行检查验收，核实造林面积和成活率。植树造林成活率不足百分之八十五的，不得计入本年度造林面积。经补植成活率达到百分之八十五的，可以计入下年度造林面积。

[第 27 条 · 造林检查验收结果的年度面积计入 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国森林法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 造林检查验收结果的年度面积计入。各级人民政府每年组织检查验收。成活率不足百分之八十五的不得计入本年度，补植后成活率达到该门槛的可计入下年度。 -/
def excludesCurrentYear (survival basis : Nat) : Prop :=
  0 < basis ∧ survival * 100 < basis * 85

def meetsNextYearReplantingCondition (replanted : Bool) (survival basis : Nat) : Prop :=
  replanted = true ∧ 0 < basis ∧ basis * 85 ≤ survival * 100

theorem replantingCanQualifyAfterCurrentYearExclusion
    (before after basis : Nat) (positive : 0 < basis)
    (below : before * 100 < basis * 85) (reached : basis * 85 ≤ after * 100) :
    excludesCurrentYear before basis ∧ meetsNextYearReplantingCondition true after basis :=
  ⟨⟨positive, below⟩, ⟨rfl, positive, reached⟩⟩

example : excludesCurrentYear 169 200 ∧ meetsNextYearReplantingCondition true 170 200 := by
  unfold excludesCurrentYear meetsNextYearReplantingCondition
  decide
example : ¬ meetsNextYearReplantingCondition true 169 200 := by
  unfold meetsNextYearReplantingCondition
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf)

索引公布日 2012-11-30。

> 第二十条　国家机关、社会团体、企业事业单位、民办非企业单位（以下统称用人单位）应当安排残疾人就业，安排残疾人就业的比例不得低于本单位在职职工总数的1.5％。未安排残疾人就业或者安排残疾人就业达不到规定比例的，应当缴纳残疾人就业保障金。
> 残疾人就业保障金按照年度应当安排残疾人就业的差额人数与统计部门公布的当地职工上年度平均工资之积计算。

[第 20 条 · 残疾人就业比例及就业保障金缴纳触发条件 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人就业比例及就业保障金缴纳触发条件。用人单位未安排残疾人就业或安排比例低于在职职工总数的百分之一点五时，应当缴纳残疾人就业保障金。 -/
def disabilityFundDue (employees disabledEmployees : Nat) : Prop :=
  disabledEmployees = 0 ∨ 200 * disabledEmployees < 3 * employees

theorem three_of_two_hundred_meets_quota (disabledEmployees : Nat)
    (h : 3 ≤ disabledEmployees) : ¬ disabilityFundDue 200 disabledEmployees := by
  unfold disabilityFundDue
  omega

example : disabilityFundDue 200 2 := by
  unfold disabilityFundDue
  decide
example : ¬ disabilityFundDue 200 3 := by
  unfold disabilityFundDue
  decide
```

</details>

> 第二十七条　县级以上人民政府应当建立公益性残疾人托养服务机构，对生活不能自理、家庭没有陪护人的重度残疾人实行集中托养。

[第 27 条 · 重度残疾人集中托养适用条件 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国残疾人保障法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重度残疾人集中托养适用条件。生活不能自理、且家庭没有陪护人的重度残疾人，属于本条实行集中托养的对象。 -/
def centralizedCareApplies
    (severeDisability canLiveIndependently hasFamilyCaregiver : Bool) : Prop :=
  severeDisability = true ∧ canLiveIndependently = false ∧ hasFamilyCaregiver = false

theorem family_caregiver_excludes_this_rule (severeDisability canLiveIndependently : Bool) :
    ¬ centralizedCareApplies severeDisability canLiveIndependently true := by
  intro applies
  have caregiverAbsent := applies.2.2
  contradiction

example : centralizedCareApplies true false false := by
  unfold centralizedCareApplies
  decide
example : ¬ centralizedCareApplies true true false := by
  unfold centralizedCareApplies
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国水土保持法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e)

索引公布日 2014-07-24。

> 第十一条　在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域，开办可能造成水土流失的生产建设项目，生产建设单位应当在项目环境影响评价编制阶段编制水土保持方案，报县级以上人民政府水行政主管部门审批，并按照经批准的水土保持方案，采取水土流失预防和治理措施。
> 生产建设单位没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。

[第 11 条 · 第一款方案编制和第二款委托编制 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国水土保持法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款方案编制和第二款委托编制。存在水土流失可能且项目位于山区、丘陵区或规划确定的其他易发生水土流失区域的，建设单位应编制方案。应编制方案但无编制能力的，须委托有相应技术条件的机构编制。 -/
def requiresConservationPlan (mountain hill plannedProneArea mayCauseErosion : Bool) :
    Prop :=
  (mountain = true ∨ hill = true ∨ plannedProneArea = true) ∧ mayCauseErosion = true

def requiresQualifiedCommission (mountain hill plannedProneArea mayCauseErosion
    canPrepare : Bool) : Prop :=
  requiresConservationPlan mountain hill plannedProneArea mayCauseErosion ∧
    canPrepare = false

theorem noErosionRiskExcludesCommissioning (mountain hill plannedProneArea : Bool) :
    ¬ requiresQualifiedCommission mountain hill plannedProneArea false false := by
  intro h
  exact Bool.noConfusion h.1.2

example : requiresQualifiedCommission false true false true false := by
  unfold requiresQualifiedCommission requiresConservationPlan
  decide

example : ¬ requiresQualifiedCommission false true false true true := by
  unfold requiresQualifiedCommission requiresConservationPlan
  decide

example : ¬ requiresQualifiedCommission false false false true false := by
  unfold requiresQualifiedCommission requiresConservationPlan
  decide
```

</details>

> 第十三条　生产建设单位在生产建设过程中，应当采取截排水沟、沉沙池、拦挡、苫盖、洒水等临时防护措施；对废弃的砂、石、土、矸石、尾矿、废渣等存放地，应当采取拦挡、坡面防护、防洪排导等措施；对连续堆放期超过一年的，应当分期分块采用植被或者复耕措施，防止水土流失。

[第 13 条 · 废弃物连续堆放的附加措施 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国水土保持法》办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃物连续堆放的附加措施。连续堆放废弃物超过一年时，应分期分块采取植被或复耕措施。时长参数以整年附加日数是否为零区分周年当天与周年以后。 -/
def requiresStagedRevegetationOrRecultivation
    (isWasteStockpile : Bool) (completeYears extraDays : Nat) : Prop :=
  isWasteStockpile = true ∧
    (1 < completeYears ∨ (completeYears = 1 ∧ 0 < extraDays))

theorem oneYearWithoutExtraDaysDoesNotTrigger (isWasteStockpile : Bool) :
    ¬ requiresStagedRevegetationOrRecultivation isWasteStockpile 1 0 := by
  intro h
  have impossible : ¬ (1 < (1 : Nat) ∨ ((1 : Nat) = 1 ∧ 0 < (0 : Nat))) := by decide
  exact impossible h.2

example : requiresStagedRevegetationOrRecultivation true 1 1 := by
  unfold requiresStagedRevegetationOrRecultivation
  decide

example : ¬ requiresStagedRevegetationOrRecultivation false 2 0 := by
  unfold requiresStagedRevegetationOrRecultivation
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国水法》办法](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90)

索引公布日 2021-05-26，施行日 2021-05-26。

> 第二十六条　县级以上人民政府水行政主管部门或者其授权发放取水许可证的部门应当自收到取水许可证申请之日起二十日内决定批准或者不批准；对急需取水的，应当在十日内决定批准或者不批准。

[第 26 条 · 取水许可证申请审批时限 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国水法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水许可证申请审批时限。自收到申请日起，普通申请二十日内作出决定，急需取水适用十日 -/
def decisionWithinTime (urgent : Bool) (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ if urgent then 10 else 20)

theorem urgentDecisionAfterTenIsLate (days : Nat) (h : 10 < days) :
    decisionWithinTime true days = false := by
  simp [decisionWithinTime, Nat.not_le.mpr h]

example : decisionWithinTime true 10 = true := by decide
example : decisionWithinTime true 11 = false := by decide
example : decisionWithinTime false 20 = true := by decide
example : decisionWithinTime false 21 = false := by decide
```

</details>

> 第二十八条　直接从江河、湖泊或者地下取水并需申请取水许可证的新建、改建或者扩建的建设项目，建设项目业主应当进行建设项目水资源论证，编制建设项目水资源论证报告书。
> 未提交建设项目水资源论证报告书的，受理机关不得受理取水许可申请。

[第 28 条 · 新建、改建或扩建项目取水许可申请 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国水法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建或扩建项目取水许可申请。直接从江河、湖泊或地下取水且需申请许可时，未提交水资源论证报告书即不得受理 -/
inductive ProjectKind where
  | newBuild | modification | expansion | other
  deriving DecidableEq

inductive DirectWaterSource where
  | river | lake | groundwater | other
  deriving DecidableEq

def reportBarsAcceptance (kind : ProjectKind) (source : DirectWaterSource)
    (permitRequired reportSubmitted : Bool) : Bool :=
  (kind != .other) && (source != .other) && permitRequired && !reportSubmitted

theorem coveredProjectWithoutReportCannotBeAccepted
    (kind : ProjectKind) (source : DirectWaterSource)
    (hKind : kind ≠ .other) (hSource : source ≠ .other) :
    reportBarsAcceptance kind source true false = true := by
  simp [reportBarsAcceptance, hKind, hSource]

example : reportBarsAcceptance .expansion .lake true false = true := by decide
example : reportBarsAcceptance .newBuild .river true true = false := by decide
example : reportBarsAcceptance .modification .groundwater false false = false := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国消防法》办法](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e)

索引公布日 2023-05-26，施行日 2023-07-01。

> 第二十八条　公众聚集场所在投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查。申请人可以自主选择告知承诺或者非告知承诺方式办理。
> 取得消防安全许可的公众聚集场所需要变更名称、消防安全责任人或者遗失补办消防安全许可证件的，应当及时向原发证机构提出变更、遗失补办申请。发证机构收到申请后，应当当场予以办理。

[第 28 条 · 许可后的变更与补办申请 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国消防法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可后的变更与补办申请。将已取得消防安全许可作为前提，检验场所名称变更、责任人变更或证件遗失。 -/
def needsOriginalIssuerApplication (hasPermit nameChanged responsiblePersonChanged
    permitLost : Bool) : Bool :=
  hasPermit && (nameChanged || responsiblePersonChanged || permitLost)
theorem replacementApplicationAfterPermitLoss (hasPermit nameChanged responsiblePersonChanged : Bool) :
    needsOriginalIssuerApplication hasPermit nameChanged responsiblePersonChanged true = hasPermit := by
  cases hasPermit <;> cases nameChanged <;> cases responsiblePersonChanged <;> rfl
example : needsOriginalIssuerApplication true false true false = true := rfl
example : needsOriginalIssuerApplication true false false false = false := rfl
example : needsOriginalIssuerApplication false false false true = false := rfl
```

</details>

> 第六十六条　物业服务人违反本办法第三十三条第二款规定的，由县级以上人民政府消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。

[第 66 条 · 逾期不改正的物业服务人罚款幅度 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国消防法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改正的物业服务人罚款幅度。在违反第三十三条第二款的前提下，按逾期改正状态和情节严重程度选择罚款区间，金额以元计。 -/
def propertyFineRange (overdueUncorrected serious : Bool) : Option (Nat × Nat) :=
  if overdueUncorrected then
    if serious then some (5000, 20000) else some (1000, 5000)
  else none
theorem seriousOverduePropertyFineRange :
    propertyFineRange true true = some (5000, 20000) := rfl
example : propertyFineRange true false = some (1000, 5000) := rfl
example : propertyFineRange false false = none := rfl
```

</details>

### [广西壮族自治区实施《中华人民共和国渔业法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7)

索引公布日 2016-03-31，施行日 2016-03-31。

> 第二十四条　对符合捕捞条件的单位和个人，县级以上人民政府渔业行政主管部门应当自收到申请之日起15日内完成捕捞许可证的审核、发证工作；对不符合发证条件的，应当作出不予发证的书面决定并说明理由。

[第 24 条 · 捕捞许可证申请处理 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国渔业法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捕捞许可证申请处理。符合条件的申请在收到后十五日内完成审核和发证，不符合的作出书面不予核发决定并说明理由。 -/
def article24ProcessingCompliant
    (eligible reviewed issued writtenRefusal reasonsStated : Bool) (elapsedDays : Nat) : Bool :=
  if eligible then reviewed && issued && decide (elapsedDays ≤ 15)
  else writtenRefusal && reasonsStated

theorem refusalRequiresReasons (reviewed issued writtenRefusal : Bool) (elapsedDays : Nat) :
    article24ProcessingCompliant false reviewed issued writtenRefusal false elapsedDays = false := by
  simp [article24ProcessingCompliant]

example : article24ProcessingCompliant true true true false false 15 = true := by decide
example : article24ProcessingCompliant true true true false false 16 = false := by decide
example : article24ProcessingCompliant false false false true true 16 = true := by decide
```

</details>

> 第四十条　涂改、买卖、出租或者以其他形式转让捕捞许可证的，没收违法所得，吊销捕捞许可证，可以并处五百元以上三千元以下罚款；情节严重的，可以并处三千元以上五千元以下罚款；情节特别严重的，可以并处五千元以上一万元以下罚款。

[第 40 条 · 捕捞许可证违法转让罚款 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国渔业法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捕捞许可证违法转让罚款。对涂改、买卖、出租或以其他形式转让许可证的行为，按情节区分可以并处的罚款区间。 -/
inductive Article40Severity where
  | ordinary
  | serious
  | especiallySerious

def article40OptionalFineRange : Article40Severity → Nat × Nat
  | .ordinary => (500, 3000)
  | .serious => (3000, 5000)
  | .especiallySerious => (5000, 10000)

theorem especiallySeriousFineRange :
    article40OptionalFineRange .especiallySerious = (5000, 10000) := rfl

example : article40OptionalFineRange .serious = (3000, 5000) := by decide
example : article40OptionalFineRange .ordinary ≠ (5000, 10000) := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国突发事件应对法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161)

索引公布日 2013-03-28。

> 第十一条　县级以上人民政府应对突发事件的决定、命令，应当报本级人民代表大会常务委员会备案；突发事件应急处置工作结束后，应当向本级人民代表大会常务委员会作出专项工作报告。

[第 11 条 · 县级以上政府的备案和专项工作报告 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国突发事件应对法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府的备案和专项工作报告。应对决定和命令须报同级人大常委会备案，处置结束后须向同级人大常委会作专项工作报告。 -/
def oversightCompliant (issuedDecisionOrOrder responseEnded filed reported : Bool) : Prop :=
  (issuedDecisionOrOrder = true → filed = true) ∧
  (responseEnded = true → reported = true)

theorem completedResponseNeedsFilingAndReport (filed reported : Bool) :
    oversightCompliant true true filed reported ↔ filed = true ∧ reported = true := by
  constructor
  · intro compliant
    exact ⟨compliant.1 rfl, compliant.2 rfl⟩
  · intro obligations
    exact ⟨fun _ => obligations.1, fun _ => obligations.2⟩

example : oversightCompliant true false true false := by
  unfold oversightCompliant
  decide

example : ¬ oversightCompliant true true true false := by
  unfold oversightCompliant
  decide
```

</details>

> 第二十八条　应急预案制定单位应当建立应急演练制度，根据实际情况采取实战演练、桌面推演等方式，组织开展应急演练。
> 自然灾害或者事故灾难易发、多发地区的应急预案制定单位应当每年至少开展一次有针对性的应急演练。学校、幼儿园应当每年至少开展两次避险和自救互救演练。

[第 28 条 · 应急演练的年度最低次数 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国突发事件应对法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急演练的年度最低次数。易发、多发地区的预案制定单位每年至少开展一次针对性演练，学校和幼儿园每年至少开展两次避险和自救互救演练。两种身份重合时，分别检验相应次数。 -/
def annualDrillsCompliant
    (atRiskPlanMaker schoolOrKindergarten : Bool)
    (targetedDrills avoidanceAndSelfRescueDrills : Nat) : Prop :=
  (atRiskPlanMaker = true → 1 ≤ targetedDrills) ∧
  (schoolOrKindergarten = true → 2 ≤ avoidanceAndSelfRescueDrills)

theorem bothAnnualDrillMinimumsApply (targetedDrills avoidanceAndSelfRescueDrills : Nat) :
    annualDrillsCompliant true true targetedDrills avoidanceAndSelfRescueDrills ↔
    1 ≤ targetedDrills ∧ 2 ≤ avoidanceAndSelfRescueDrills := by
  constructor
  · intro compliant
    exact ⟨compliant.1 rfl, compliant.2 rfl⟩
  · intro minimums
    exact ⟨fun _ => minimums.1, fun _ => minimums.2⟩

example : annualDrillsCompliant true true 1 2 := by
  unfold annualDrillsCompliant
  decide

example : ¬ annualDrillsCompliant true true 1 1 := by
  unfold annualDrillsCompliant
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国红十字会法》办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3)

索引公布日 2026-05-28，施行日 2026-08-01。

> 第二十条　县级以上红十字会应当建立健全信息公开制度，规范信息发布，通过统一的信息公开平台，及时向社会公布捐赠款物的收入和使用等情况，接受捐赠人和社会监督。
> 涉及国家秘密、商业秘密、个人隐私的信息以及捐赠人、慈善信托的委托人不同意公开的姓名、名称、住所、通讯方式等信息，不得公开。

[第 20 条 · 县级以上红十字会信息公开的禁止情形 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国红十字会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上红十字会信息公开的禁止情形。国家秘密、商业秘密、个人隐私不得公开；捐赠人或慈善信托委托人不同意公开的姓名、名称、住所、通讯方式等信息也不得公开。 -/
def barredFromDisclosure
    (stateSecret tradeSecret privateInfo donorContact donorObjects trustSettlorContact settlorObjects : Prop) :
    Prop :=
  stateSecret ∨ tradeSecret ∨ privateInfo ∨
    (donorContact ∧ donorObjects) ∨ (trustSettlorContact ∧ settlorObjects)

theorem consentDoesNotRemoveTradeSecretBar
    (stateSecret tradeSecret privateInfo trustContact settlorObjects : Prop)
    (secret : tradeSecret) :
    barredFromDisclosure stateSecret tradeSecret privateInfo True False trustContact settlorObjects :=
  Or.inr (Or.inl secret)

example : barredFromDisclosure False False False False False True True :=
  Or.inr (Or.inr (Or.inr (Or.inr ⟨True.intro, True.intro⟩)))

example : ¬ barredFromDisclosure False False False True False False False := by
  intro h
  rcases h with h | h | h | h | h
  · exact h
  · exact h
  · exact h
  · exact h.2
  · exact h.1
```

</details>

> 第二十二条　县级以上人民政府及其市场监督管理等有关主管部门应当在各自职责范围内，对红十字标志和名称的使用实施监督管理。
> 任何组织或者个人未按规定经红十字会授权不得使用红十字标志、名称以及相近似的标志、名称。

[第 22 条 · 红十字标志和名称以及近似标志和名称的使用 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国红十字会法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红十字标志和名称以及近似标志和名称的使用。组织或者个人使用红十字标志、名称或近似标志、名称，须按规定经红十字会授权。 -/
def barredUse (emblem name similarEmblem similarName authorized : Prop) : Prop :=
  (emblem ∨ name ∨ similarEmblem ∨ similarName) ∧ ¬ authorized

theorem unauthorizedSimilarNameIsBarred (emblem name similarEmblem similarName authorized : Prop)
    (usesSimilarName : similarName) (noAuthorization : ¬ authorized) :
    barredUse emblem name similarEmblem similarName authorized :=
  ⟨Or.inr (Or.inr (Or.inr usesSimilarName)), noAuthorization⟩

example : barredUse False False False True False :=
  unauthorizedSimilarNameIsBarred False False False True False True.intro id

example : ¬ barredUse False False False True True := by
  intro h
  exact h.2 True.intro
```

</details>

### [广西壮族自治区实施《中华人民共和国老年人权益保障法》办法](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第二十二条　县级以上人民政府卫生健康、民政、财政、人力资源社会保障、住房城乡建设等有关部门应当按照国家和自治区有关规定，完善独生子女家庭老年人扶助制度，在生活保障、医疗服务、养老服务、住房保障、精神慰藉等方面，对符合条件的独生子女伤残、死亡家庭的老年人给予特别扶助。
> 独生子女父母年满六十周岁的，患病住院期间，用人单位应当给予其子女每年累计不超过十五天的护理假。护理期间的工资、津贴、补贴和奖金，其用人单位不得扣减。

[第 22 条 · 独生子女住院护理假的年度日数 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 独生子女住院护理假的年度日数。父母一方年满六十周岁且处于患病住院期间时，以累计不超过十五天核对护理假日数。 -/
def careLeaveWithinLimit (onlyChild parentHospitalized : Bool)
    (parentAge usedDays requestedDays : Nat) : Prop :=
  onlyChild = true ∧ parentHospitalized = true ∧ 60 ≤ parentAge ∧
    usedDays + requestedDays ≤ 15

theorem oneMoreDayAfterFifteenExceedsAnnualLimit (parentAge : Nat) :
    ¬ careLeaveWithinLimit true true parentAge 15 1 := by
  intro eligible
  have withinLimit : 15 + 1 ≤ 15 := eligible.2.2.2
  omega

example : careLeaveWithinLimit true true 60 12 3 := by
  unfold careLeaveWithinLimit
  decide

example : ¬ careLeaveWithinLimit true true 59 12 3 := by
  unfold careLeaveWithinLimit
  decide
```

</details>

> 第四十条　自治区建立八十周岁以上老年人高龄津贴制度。高龄津贴具体标准由设区的市、县级人民政府根据当地经济社会发展状况规定，并适时调整。
> 有条件的地方可以根据当地实际降低享受高龄津贴的年龄。

[第 40 条 · 高龄津贴的年龄条件 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高龄津贴的年龄条件。自治区一般年龄起点为八十周岁。有条件的地方可以降低年龄起点。以有效的地方降低年龄为输入。 -/
def meetsAllowanceAge (age : Nat) (lowerLocalAge : Option Nat) : Prop :=
  80 ≤ age ∨ ∃ threshold, lowerLocalAge = some threshold ∧ threshold < 80 ∧ threshold ≤ age

theorem ageEightyAlwaysMeetsAgeCondition (age : Nat) (lowerLocalAge : Option Nat)
    (oldEnough : 80 ≤ age) : meetsAllowanceAge age lowerLocalAge :=
  Or.inl oldEnough

example : meetsAllowanceAge 75 (some 75) :=
  Or.inr ⟨75, rfl, by decide, by decide⟩

example : ¬ meetsAllowanceAge 79 none := by
  intro eligible
  rcases eligible with standard | ⟨threshold, localAge, _, _⟩
  · omega
  · cases localAge
```

</details>

### [广西壮族自治区实施《中华人民共和国节约能源法》办法](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第十条　固定资产投资项目节能审查意见是项目开工建设、竣工验收和运营管理的重要依据。政府投资项目，建设单位应当在报送项目可行性研究报告前取得节能审查机关出具的节能审查意见；企业投资项目，建设单位应当在开工建设前取得节能审查机关出具的节能审查意见。

[第 10 条 · 固定资产投资项目节能审查 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国节约能源法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定资产投资项目节能审查。政府投资项目在报送可行性研究报告前取得节能审查意见，企业投资项目在开工前取得。 -/
inductive Investor where
  | government
  | enterprise

def energyReviewTimely (investor : Investor) (beforeReport beforeWork : Bool) : Bool :=
  match investor with
  | .government => beforeReport
  | .enterprise => beforeWork

theorem energyReview_deadlineByInvestor (beforeReport beforeWork : Bool) :
    energyReviewTimely .government beforeReport beforeWork = beforeReport ∧
    energyReviewTimely .enterprise beforeReport beforeWork = beforeWork := ⟨rfl, rfl⟩

example : energyReviewTimely .government false true = false := rfl
example : energyReviewTimely .enterprise false true = true := rfl
```

</details>

> 第三十四条　用能单位阻碍或者拒绝接受节能监督检查的，由县级以上人民政府有关节能监督管理部门按照职权予以警告，责令限期改正；逾期不改正的，可以处五千元以上五万元以下罚款。

[第 34 条 · 逾期不改正阻碍或拒绝接受节能监督检查 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国节约能源法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改正阻碍或拒绝接受节能监督检查。经责令限期改正后逾期不改正，可处五千元以上五万元以下罚款。 -/
def inspectionFineAllowed (obstructed refused correctionOrdered overdueUncorrected : Bool)
    (yuan : Nat) : Prop :=
  (obstructed = true ∨ refused = true) ∧ correctionOrdered = true ∧
    overdueUncorrected = true ∧ 5000 ≤ yuan ∧ yuan ≤ 50000

theorem inspectionFine_amountRange (yuan : Nat) :
    inspectionFineAllowed true false true true yuan ↔ 5000 ≤ yuan ∧ yuan ≤ 50000 := by
  simp [inspectionFineAllowed]

example : inspectionFineAllowed false true true true 5000 := by
  unfold inspectionFineAllowed
  decide

example : inspectionFineAllowed true false true true 50000 := by
  unfold inspectionFineAllowed
  decide

example : ¬ inspectionFineAllowed true false true true 50001 := by
  unfold inspectionFineAllowed
  decide

example : ¬ inspectionFineAllowed true false true false 5000 := by
  unfold inspectionFineAllowed
  decide
```

</details>

### [广西壮族自治区实施《中华人民共和国防洪法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十三条　在洪泛区、蓄滞洪区内建设非防洪工程项目的，应当编制洪水影响评价报告，提出防御措施。洪水影响评价报告由有关人民政府水行政主管部门审查批准;未经审查批准的，建设单位不得开工建设。

[第 13 条 · 洪泛区和蓄滞洪区内的非防洪工程项目 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国防洪法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 洪泛区和蓄滞洪区内的非防洪工程项目。非防洪工程项目在所列区域内应编制洪水影响评价报告并提出防御措施，开始建设前须经有关人民政府水行政主管部门审查批准。 -/
def floodZoneProjectCompliant
    (floodplain detentionZone floodControlProject report measures approved started : Bool) : Bool :=
  !((floodplain || detentionZone) && !floodControlProject) ||
    (report && measures && (!started || approved))

theorem article13_unapproved_floodplain_start_fails (detentionZone report measures : Bool) :
    floodZoneProjectCompliant true detentionZone false report measures false true = false := by
  cases detentionZone <;> cases report <;> cases measures <;> decide

example : floodZoneProjectCompliant false true false true true true true = true := by decide
example : floodZoneProjectCompliant false true false true false true true = false := by decide
```

</details>

> 第二十九条　违反本办法第十四条规定，未按照经批准的设计，建设相应的防洪治涝设施的，责令改正；拒不改正的，责令限期拆除，可以处一万元以上十万元以下的罚款。

[第 29 条 · 未依照批准的设计建设相应防洪治涝设施的处置 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国防洪法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未依照批准的设计建设相应防洪治涝设施的处置。对该行为责令改正。拒不改正时责令限期拆除，可以处一万元至十万元罚款。 -/
def floodFacilityDisposition
    (correctionOrdered refusedCorrection removalOrdered : Bool) (fineYuan : Option Nat) : Bool :=
  correctionOrdered && (!refusedCorrection || removalOrdered) &&
    (match fineYuan with
    | none => true
    | some amount => refusedCorrection && decide (10000 ≤ amount ∧ amount ≤ 100000))

theorem article29_refusal_requires_removal (fineYuan : Option Nat) :
    floodFacilityDisposition true true false fineYuan = false := rfl

example : floodFacilityDisposition true true true (some 100000) = true := by decide
example : floodFacilityDisposition true true true (some 9999) = false := by decide
example : floodFacilityDisposition true false false none = true := by decide
```

</details>

### [广西壮族自治区实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202)

索引公布日 1990-06-22，施行日 1990-06-22。

> 第八条　以国家机关、政党、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，必须经本单位负责人批准。向主管机关递交的集会、游行、示威申请书上必须有该单位负责人签名并加盖单位的公章，签名批准的单位负责人视为本单位组织或者参加集会、游行、示威的负责人。

[第 8 条 · 以所列组织名义组织或者参加时的批准和申请书 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以所列组织名义组织或者参加时的批准和申请书。须经单位负责人批准，递交的申请书须有负责人签名和单位公章。 -/
def unitApplicationComplies (approved signed sealed : Bool) : Bool :=
  approved && signed && sealed

theorem unitApplicationNeedsAll (approved signed sealed : Bool) :
    unitApplicationComplies approved signed sealed = true ↔
      approved = true ∧ signed = true ∧ sealed = true := by
  cases approved <;> cases signed <;> cases sealed <;> decide

example : unitApplicationComplies true true true = true := by decide
example : unitApplicationComplies true true false = false := by decide
```

</details>

> 第十三条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到通知之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。

[第 13 条 · 不服不许可决定时的复议期限 · 查看 Lean 形式化](广西壮族自治区实施《中华人民共和国集会游行示威法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不服不许可决定时的复议期限。负责人自接到通知之日起三日内向同级人民政府申请复议，政府自接到复议申请书之日起三日内决定。 -/
def reviewProcedureComplies (sameLevelGovernment : Bool)
    (applicationElapsed decisionElapsed : Nat) : Prop :=
  sameLevelGovernment = true ∧ applicationElapsed ≤ 3 ∧ decisionElapsed ≤ 3

theorem reviewNeedsBothDeadlines {sameLevelGovernment : Bool}
    {applicationElapsed decisionElapsed : Nat}
    (h : reviewProcedureComplies sameLevelGovernment applicationElapsed decisionElapsed) :
    applicationElapsed ≤ 3 ∧ decisionElapsed ≤ 3 := h.2

example : reviewProcedureComplies true 3 3 := by unfold reviewProcedureComplies; decide
example : ¬ reviewProcedureComplies true 3 4 := by unfold reviewProcedureComplies; decide
example : ¬ reviewProcedureComplies false 1 1 := by unfold reviewProcedureComplies; decide
```

</details>

### [广西壮族自治区实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f)

索引公布日 2023-07-27，施行日 2023-07-27。

> 第四条　自治区人民代表大会选举或者通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由自治区人民代表大会会议主席团组织：
> （一）自治区人民代表大会常务委员会主任、副主任、秘书长、委员；
> （二）自治区主席、副主席；
> （三）自治区监察委员会主任；
> （四）自治区高级人民法院院长；
> （五）自治区人民代表大会专门委员会主任委员、副主任委员、委员。
> 因故不能参加自治区人民代表大会会议主席团组织的宪法宣誓仪式的人员，另外进行宪法宣誓。宣誓仪式由自治区人民代表大会常务委员会主任会议组织。
> 自治区人民代表大会选出的自治区人民检察院检察长，报经最高人民检察院检察长提请全国人民代表大会常务委员会批准后，进行宪法宣誓。宣誓仪式由自治区人民代表大会常务委员会主任会议组织。

[第 4 条 · 自治区人民代表大会产生的主要人员宣誓仪式 · 查看 Lean 形式化](广西壮族自治区实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人民代表大会产生的主要人员宣誓仪式。依法产生的第一款人员由会议主席团组织，因故不能参加的由主任会议另行组织；按规定获批准的自治区检察长由主任会议组织。 -/
inductive OathOrganizer where
  | congressPresidium
  | standingCommitteeChairs
  deriving DecidableEq

def articleFourOrganizer (listedInFirstParagraph lawfullySelected cannotAttend
    congressElectedChiefProcurator approvedByNationalStandingCommittee : Bool) :
    Option OathOrganizer :=
  if listedInFirstParagraph && lawfullySelected then
    if cannotAttend then some .standingCommitteeChairs else some .congressPresidium
  else if congressElectedChiefProcurator && approvedByNationalStandingCommittee then
    some .standingCommitteeChairs
  else none

theorem fallbackUsesStandingCommitteeChairs (chiefProcurator approved : Bool) :
    articleFourOrganizer true true true chiefProcurator approved =
      some .standingCommitteeChairs := rfl

example : articleFourOrganizer true true false false false = some .congressPresidium := by
  decide

example : articleFourOrganizer false true false true false = none := by
  decide
```

</details>

> 第十条　宣誓仪式可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词，诵读结束后，宣誓人自报姓名。集体宣誓时，由组织宣誓仪式的机关从宣誓人中指定一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，在领誓人领诵下，跟诵誓词，诵读结束后，宣誓人自报姓名。
> 宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗和国徽。宣誓仪式应当奏唱中华人民共和国国歌。
> 宣誓人着装应当整洁得体，配发制式服装的宣誓人应当着制式服装。
> 组织宣誓仪式的机关，可以根据本办法的规定并结合实际情况，制定宣誓的具体实施方案。

[第 10 条 · 单独宣誓动作和诵读顺序 · 查看 Lean 形式化](广西壮族自治区实施宪法宣誓制度办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单独宣誓动作和诵读顺序。单独宣誓时左手按宪法、右手举拳、诵读誓词，并在诵读后自报姓名。 -/
def individualOathStepsMet
    (leftHandOnConstitution rightFistRaised recited nameAfterRecital : Bool) : Prop :=
  leftHandOnConstitution = true ∧ rightFistRaised = true ∧
    recited = true ∧ nameAfterRecital = true

theorem individualOathRequiresNameAfterRecital {leftHandOnConstitution rightFistRaised
    recited nameAfterRecital : Bool}
    (met : individualOathStepsMet leftHandOnConstitution rightFistRaised
      recited nameAfterRecital) : nameAfterRecital = true :=
  met.2.2.2

example : individualOathStepsMet true true true true := by
  unfold individualOathStepsMet
  decide

example : ¬ individualOathStepsMet true true true false := by
  unfold individualOathStepsMet
  decide
```

</details>

### [广西壮族自治区巴马盘阳河流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3)

索引公布日 2015-05-27。

> 第二十三条　水能资源开发利用项目应当严格按照自治区水能资源开发利用规划进行。不符合水能资源开发利用规划的项目，任何单位和个人不得开发利用，有关部门不得审批、核准或者备案。
> 巴马盘阳河流域已建成的蓄水工程，应当兼顾上、下游河流水质以及生态保护需要，避免蓄水工程所控制河道中的垃圾集中下泄。

[第 23 条 · 第一款，流域水能资源开发利用项目 · 查看 Lean 形式化](广西壮族自治区巴马盘阳河流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，流域水能资源开发利用项目。项目不符合自治区水能资源开发利用规划的，禁止开发利用，有关部门不得审批、核准或备案。 -/
def hydropowerPlanRestrictionMet
    (matchesPlan develops approves ratifies files : Bool) : Bool :=
  matchesPlan || !(develops || approves || ratifies || files)

theorem offPlanHydropowerFailsIfFiled (develops approves ratifies : Bool) :
    hydropowerPlanRestrictionMet false develops approves ratifies true = false := by
  simp [hydropowerPlanRestrictionMet]

example : hydropowerPlanRestrictionMet false false false false false = true := by decide
example : hydropowerPlanRestrictionMet false false false true false = false := by decide
```

</details>

> 第二十六条　巴马盘阳河流域水污染物排放单位应当按照国家和自治区的规定设置排污口，并安装标志牌。不符合排污口设置技术规范、标准和要求的，应当在规定的期限内完成整改。
> 列为重点污染源的排污单位应当在排污口安装自动监测设备，并确保监测设备正常运行。

[第 26 条 · 第二款，流域内排污单位的自动监测义务 · 查看 Lean 形式化](广西壮族自治区巴马盘阳河流域生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，流域内排污单位的自动监测义务。列为重点污染源的单位应在排污口安装自动监测设备，并确保设备正常运行。 -/
def automaticMonitoringDutyMet
    (keySource installedAtOutlet operatingNormally : Bool) : Bool :=
  !keySource || (installedAtOutlet && operatingNormally)

theorem keyPollutionSourceFailsWithInoperativeMonitor (installedAtOutlet : Bool) :
    automaticMonitoringDutyMet true installedAtOutlet false = false := by
  simp [automaticMonitoringDutyMet]

example : automaticMonitoringDutyMet true true true = true := by decide
example : automaticMonitoringDutyMet true false true = false := by decide
example : automaticMonitoringDutyMet false false false = true := by decide
```

</details>

### [广西壮族自治区广播电视管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64)

索引公布日 2016-09-29。

> 第十二条　从事互联网视听节目服务的单位应当依照法律、行政法规等规定，取得网上传播视听节目许可证或者履行备案手续。
> 已经取得网上传播视听节目许可证或者履行备案手续的互联网视听节目服务单位设立分支机构的，其分支机构不再需要取得网上传播视听节目许可证或者履行备案手续。

[第 12 条 · 互联网视听节目服务许可或备案及分支机构例外 · 查看 Lean 形式化](广西壮族自治区广播电视管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网视听节目服务许可或备案及分支机构例外。服务单位须有网上传播视听节目许可或完成备案；已办手续的服务单位所设分支机构免于另办。 -/
def onlineServiceAuthorization (ownLicense ownFiling isBranch parentLicense
    parentFiling : Bool) : Bool :=
  ownLicense || ownFiling || (isBranch && (parentLicense || parentFiling))

theorem branchOfFiledProviderQualifies (ownLicense ownFiling parentLicense : Bool) :
    onlineServiceAuthorization ownLicense ownFiling true parentLicense true = true := by
  simp [onlineServiceAuthorization]

example : onlineServiceAuthorization false false true true false = true := by decide
example : onlineServiceAuthorization false false false true true = false := by decide
```

</details>

> 第十五条　公共视听载体运营单位或者个人应当建立健全下列管理制度：
> （一）节目审查制度，对播放的节目进行播前审查;
> （二）安全播放制度，防止错误播放或者非法信息侵入;
> （三）播放备份保存制度，对已播放的内容予以备份并保存，保存期限不得少于三十日。

[第 15 条 · 公共视听载体运营管理制度及备份保存 · 查看 Lean 形式化](广西壮族自治区广播电视管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共视听载体运营管理制度及备份保存。节目须有播前审查制度和安全播放制度，已播内容须备份并保存至少三十日。 -/
def publicCarrierManagement (preBroadcastReview safePlayback backup : Bool)
    (retentionDays : Nat) : Prop :=
  preBroadcastReview = true ∧ safePlayback = true ∧ backup = true ∧ 30 ≤ retentionDays

theorem twentyNineDaysInsufficient :
    ¬ publicCarrierManagement true true true 29 := by
  unfold publicCarrierManagement
  decide

example : publicCarrierManagement true true true 30 := by unfold publicCarrierManagement; decide
example : ¬ publicCarrierManagement true false true 40 := by unfold publicCarrierManagement; decide
```

</details>

### [广西壮族自治区建筑市场管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十五条　在建工程因故中止或者终止建设，发包方必须自中止或者终止之日起三十日内，与承包方协商，订立书面协议，报原发放施工许可证的行政主管部门备案，并做好工程的维护管理工作。
> 中止后需要重新发包的建设工程，必须重新办理发包手续。

[第 15 条 · 中止或终止建设后的书面协议和备案 · 查看 Lean 形式化](广西壮族自治区建筑市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中止或终止建设后的书面协议和备案。在建工程中止或终止时，发包方应自中止或终止之日起三十日内与承包方协商、订立书面协议并报原施工许可机关备案。 -/
def suspensionFilingCompliant (suspendedOrTerminated negotiated writtenAgreement filedWithOriginalIssuer : Bool)
    (daysElapsed : Nat) : Prop :=
  suspendedOrTerminated = true →
    daysElapsed ≤ 30 ∧ negotiated = true ∧ writtenAgreement = true ∧
      filedWithOriginalIssuer = true

theorem dayThirty_satisfies_filing_requirement :
    suspensionFilingCompliant true true true true 30 := by
  unfold suspensionFilingCompliant
  decide

example : suspensionFilingCompliant true true true true 29 := by
  unfold suspensionFilingCompliant
  decide

example : ¬ suspensionFilingCompliant true true true true 31 := by
  unfold suspensionFilingCompliant
  decide

example : ¬ suspensionFilingCompliant true true true false 30 := by
  unfold suspensionFilingCompliant
  decide
```

</details>

> 第三十四条　对违反本条例第八条、第九条、第十条、第十一条第二款规定的，由县级以上建设行政主管部门责令停止施工，可并处10000元以上50000元以下的罚款。

[第 34 条 · 责令停止施工时的并处罚款幅度 · 查看 Lean 形式化](广西壮族自治区建筑市场管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止施工时的并处罚款幅度。对违反列举规定的，责令停止施工，可以并处一万元以上五万元以下罚款。 -/
def accompanyingFineAllowed (violationOfListedProvision : Bool) (yuan : Nat) : Prop :=
  violationOfListedProvision = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000

theorem both_fine_endpoints_within_range :
    accompanyingFineAllowed true 10000 ∧ accompanyingFineAllowed true 50000 := by
  unfold accompanyingFineAllowed
  decide

example : accompanyingFineAllowed true 30000 := by
  unfold accompanyingFineAllowed
  decide

example : ¬ accompanyingFineAllowed true 50001 := by
  unfold accompanyingFineAllowed
  decide

example : ¬ accompanyingFineAllowed false 10000 := by
  unfold accompanyingFineAllowed
  decide
```

</details>

### [广西壮族自治区建设工程勘察设计管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第八条　工程勘察设计单位变更名称、法定代表人或者停业、撤销、合并、分立的，应当在变更或者停业、撤销、合并、分立后30日内，到原资格证书审批部门办理有关手续。

[第 8 条 · 规定事项发生后办理资格证书有关手续 · 查看 Lean 形式化](广西壮族自治区建设工程勘察设计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定事项发生后办理资格证书有关手续。自事项发生之日起30日内向原资格证书审批部门办理。 -/
def certificateFormalities (daysAfter : Nat) (originalApprover : Bool) : Prop :=
  daysAfter ≤ 30 ∧ originalApprover = true

theorem certificateFormalities_dayThirty : certificateFormalities 30 true := by
  unfold certificateFormalities
  decide

example : ¬ certificateFormalities 31 true := by unfold certificateFormalities; decide
example : ¬ certificateFormalities 20 false := by unfold certificateFormalities; decide
```

</details>

> 第十六条　工程勘察设计业务可由两个以上工程勘察设计单位联合共同承包。参加联合共同承包的工程勘察设计单位都应当具有承包该工程勘察设计业务相应的等级的资格证书，并共同履行承包合同的义务，承担相应的合同责任。

[第 16 条 · 两个以上勘察设计单位联合共同承包 · 查看 Lean 形式化](广西壮族自治区建设工程勘察设计管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两个以上勘察设计单位联合共同承包。联合承包须有至少两个单位，且各方均具备相应等级资格；另应共同履约并承担合同责任。 -/
def jointContractingQualifications (qualified : List Bool) : Prop :=
  2 ≤ qualified.length ∧ qualified.all id = true

theorem jointContracting_rejectsUnqualifiedMember (first : Bool) (others : List Bool) :
    ¬ jointContractingQualifications (first :: false :: others) := by
  intro h
  have allQualified := h.2
  cases first <;> simp [List.all] at allQualified

example : jointContractingQualifications [true, true] := by
  unfold jointContractingQualifications
  decide
example : ¬ jointContractingQualifications [true] := by
  unfold jointContractingQualifications
  decide
```

</details>

> 第二十五条　工程建设中需要修改工程设计文件的，应当由原设计单位负责修改。经原设计单位同意，也可以委托给其他具有相应等级资格证书的设计单位进行修改。其他任何单位和个人不得擅自修改。
> 修改设计文件的工程设计单位对工程设计文件修改部分的质量负责。

[第 25 条 · 工程建设中委托其他设计单位修改设计文件 · 查看 Lean 形式化](广西壮族自治区建设工程勘察设计管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程建设中委托其他设计单位修改设计文件。委托其他设计单位修改，须经原设计单位同意且受托单位具有相应等级资格。 -/
def delegatedDesignRevision (originalConsent appropriateGrade : Bool) : Prop :=
  originalConsent = true ∧ appropriateGrade = true

theorem designRevision_requiresOriginalConsent (appropriateGrade : Bool) :
    ¬ delegatedDesignRevision false appropriateGrade := by
  simp [delegatedDesignRevision]

example : delegatedDesignRevision true true := by unfold delegatedDesignRevision; decide
example : ¬ delegatedDesignRevision true false := by unfold delegatedDesignRevision; decide
```

</details>

### [广西壮族自治区建设工程质量管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第四条　对建设工程质量的监督，按报建管理权限实行分级管理。
> 业主应当向审批该工程的建设行政主管部门或者有关主管部门办理工程质量监督手续。
> 抢险救灾及其他临时性房屋建筑和农民自建1层的住宅，可以不办理工程质量监督手续。

[第 4 条 · 工程质量监督手续例外 · 查看 Lean 形式化](广西壮族自治区建设工程质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程质量监督手续例外。抢险救灾及其他临时性房屋建筑、农民自建一层住宅可以免办。 -/
def supervisionExemption (emergencyTemporary otherTemporary farmerBuiltDwelling : Bool)
    (storeys : Nat) : Bool :=
  emergencyTemporary || otherTemporary || (farmerBuiltDwelling && storeys == 1)

theorem twoStoreyHomeNotExempt : supervisionExemption false false true 2 = false := by
  decide

example : supervisionExemption true false false 2 = true := by decide
example : supervisionExemption false false true 1 = true := by decide
example : supervisionExemption false false false 1 = false := by decide
```

</details>

> 第二十二条　对工程中使用的主要建筑材料、构配件、设备，施工单位必须送具有相应资格的质检单位检验、测试合格后方可使用。使用进口的建筑材料、构配件、设备的，必须符合国家有关标准，并持有商检部门签发的商检合格证书。
> 施工单位有权拒绝业主要求使用的不合格建筑材料、构配件、设备。

[第 22 条 · 施工单位使用主要建筑材料、构配件、设备 · 查看 Lean 形式化](广西壮族自治区建设工程质量管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工单位使用主要建筑材料、构配件、设备。须经有资格的质检单位检验、测试合格。进口品还须符合国家有关标准且持有商检合格证书。 -/
def principalItemEligible
    (qualifiedInspection passed imported meetsNationalStandards certificate : Bool) : Bool :=
  qualifiedInspection && passed && (!imported || (meetsNationalStandards && certificate))

theorem importWithoutCertificateIneligible
    (qualifiedInspection passed meetsNationalStandards : Bool) :
    principalItemEligible qualifiedInspection passed true meetsNationalStandards false = false := by
  cases qualifiedInspection <;> cases passed <;> cases meetsNationalStandards <;> decide

example : principalItemEligible true true true true true = true := by decide
example : principalItemEligible false true false false false = false := by decide
example : principalItemEligible true true false false false = true := by decide
```

</details>

> 第三十二条　工程在保修期内出现质量缺陷，业主或者房屋建筑所有人应当向施工单位发出返修通知。施工单位自接到返修通知书之日起，必须在10日内到达现场与业主或者房屋建筑所有人共同商议返修内容。未能按期到达现场的，业主或者房屋建筑所有人有权自行返修，所发生的费用按有关规定负担。施工单位无故延误维修导致损失扩大的，应当对扩大损失部分承担赔偿责任。

[第 32 条 · 保修期质量缺陷的自行返修 · 查看 Lean 形式化](广西壮族自治区建设工程质量管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保修期质量缺陷的自行返修。在保修期内发生质量缺陷，施工单位收到返修通知书后未在十日内到达现场，业主或房屋建筑所有人有权自行返修。 -/
def mayRepairIndependently
    (defectDuringWarranty noticeReceived : Bool) (daysElapsed : Nat)
    (arrivedWithinTenDays : Bool) : Bool :=
  defectDuringWarranty && noticeReceived && decide (10 ≤ daysElapsed) && !arrivedWithinTenDays

theorem arrivalWithinTenDaysPrecludesTrigger (daysElapsed : Nat) :
    mayRepairIndependently true true daysElapsed true = false := by
  simp [mayRepairIndependently]

example : mayRepairIndependently true true 11 false = true := by decide
example : mayRepairIndependently true true 9 false = false := by decide
example : mayRepairIndependently true false 11 false = false := by decide
```

</details>

### [广西壮族自治区征兵工作条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第二十三条　普通高等学校学生被征集服现役的，按照国家和自治区有关规定享有复学升学、考研、学费资助和减免、就业创业扶持等权益保障和优惠政策；普通高等学校可以结合实际，制定鼓励学生应征入伍的优待措施。

[第 23 条 · 普通高校学生的权益保障 · 查看 Lean 形式化](广西壮族自治区征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通高校学生的权益保障。普通高校学生被征集服现役后，依照国家和自治区有关规定享有权益保障和优惠政策。 -/
def studentBenefitApplies (ordinaryCollegeStudent calledToActiveService : Bool) : Bool :=
  ordinaryCollegeStudent && calledToActiveService

theorem studentBenefitRequiresBoth (student called : Bool) :
    studentBenefitApplies student called = true → student = true ∧ called = true := by
  cases student <;> cases called <;> decide

example : studentBenefitApplies true true = true := rfl
example : studentBenefitApplies true false = false := rfl
example : studentBenefitApplies false true = false := rfl
```

</details>

> 第二十八条　机关、团体、企业事业组织拒绝完成征兵工作任务、阻挠公民履行兵役义务或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处以一万元以上五万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法给予警告或者通报批评，并可以处以二千元以上一万元以下罚款。

[第 28 条 · 单位与直接责任人员的可处罚款幅度 · 查看 Lean 形式化](广西壮族自治区征兵工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位与直接责任人员的可处罚款幅度。在符合本条处罚条件并决定处以罚款时，单位与直接责任人员分别适用不同的法定金额区间。 -/
def organizationFineInRange (yuan : Nat) : Prop :=
  10000 ≤ yuan ∧ yuan ≤ 50000

def responsiblePersonFineInRange (yuan : Nat) : Prop :=
  2000 ≤ yuan ∧ yuan ≤ 10000

theorem fineRangesIntersectAtTenThousand (yuan : Nat) :
    (organizationFineInRange yuan ∧ responsiblePersonFineInRange yuan) ↔ yuan = 10000 := by
  unfold organizationFineInRange responsiblePersonFineInRange
  omega

example : organizationFineInRange 50000 := by unfold organizationFineInRange; decide
example : ¬ organizationFineInRange 50001 := by unfold organizationFineInRange; decide
example : responsiblePersonFineInRange 2000 := by unfold responsiblePersonFineInRange; decide
example : ¬ responsiblePersonFineInRange 1999 := by unfold responsiblePersonFineInRange; decide
```

</details>

### [广西壮族自治区技术市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十三条　具备下列条件的，可以申请自办或者联合举办技术交易会：
> （一）有明确的目的和实际需要；
> （二）有适应技术交易会所需的工作人员；
> （三）具有一定数量和水平的技术成果、技术产品；
> （四）有适应举办技术交易会所需的资金和物质条件；
> （五）有符合展销要求的场所和其他必要设施。

[第 13 条 · 技术交易会申请 · 查看 Lean 形式化](广西壮族自治区技术市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术交易会申请。自办或联办均需满足五项条件。 -/
def fairApplication (purposeAndNeed staff results fundingAndMaterials venueAndFacilities : Bool) : Bool :=
  purposeAndNeed && staff && results && fundingAndMaterials && venueAndFacilities

theorem fairApplication_requiresVenue (p s r f v : Bool)
    (h : fairApplication p s r f v = true) : v = true := by
  cases v <;> simp_all [fairApplication]

example : fairApplication true true true true true = true := by decide
example : fairApplication true true false true true = false := by decide
```

</details>

> 第十八条　国有科技无形资产占有单位有下列情形之一的，应当进行国有科技无形资产评估：
> （一）科技无形资产拍卖转让；
> （二）企业兼并、出售、联营、清算、股份经营；
> （三）与外国公司、企业和其他经济组织或者个人开办中外合资经营企业或者中外合作经营企业；
> （四）依照国家规定需要进行科技无形资产评估的其他情形。
> 非国有科技无形资产所有人，可以根据实际需要，进行科技无形资产评估。

[第 18 条 · 国有科技无形资产评估 · 查看 Lean 形式化](广西壮族自治区技术市场管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有科技无形资产评估。占有单位遇任一列举情形应当评估。 -/
def assessmentRequired (stateAssetHolder auction corporateEvent jointEnterprise otherStatutoryEvent : Bool) : Bool :=
  stateAssetHolder && (auction || corporateEvent || jointEnterprise || otherStatutoryEvent)

theorem auction_requiresAssessment (c j o : Bool) :
    assessmentRequired true true c j o = true := by
  rfl

example : assessmentRequired true false false true false = true := by decide
example : assessmentRequired true false false false false = false := by decide
```

</details>

> 第二十一条　技术合同订立后，技术合同的卖方（研究开发方、转让方、顾问方和服务方）根据自愿原则，可以向其所在地技术合同登记机构申请认定登记。
> 技术合同的卖方不在本自治区的，合同的买方（委托方或者受让方）根据自愿原则，可以向其所在地技术合同登记机构申请认定登记。
> 技术合同当事人就同一项技术合同在本自治区行政区域内只能申请认定登记一次。

[第 21 条 · 买方申请技术合同认定登记 · 查看 Lean 形式化](广西壮族自治区技术市场管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 买方申请技术合同认定登记。卖方在区外时，买方可自愿向所在地机构申请，同一合同区内只能申请一次。 -/
def buyerMayApply (contractConcluded sellerOutside voluntary localAgency : Bool)
    (priorApplications : Nat) : Bool :=
  contractConcluded && sellerOutside && voluntary && localAgency && (priorApplications == 0)

theorem priorApplication_blocksBuyer (c s v l : Bool) (n : Nat) :
    buyerMayApply c s v l (n + 1) = false := by
  simp [buyerMayApply]

example : buyerMayApply true true true true 0 = true := by decide
example : buyerMayApply true false true true 0 = false := by decide
```

</details>

### [广西壮族自治区抗旱条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3)

索引公布日 2017-05-25，施行日 2017-07-01。

> 第六条　县级以上人民政府应当建立、完善与经济社会发展水平和抗旱减灾要求相适应的资金投入机制，将抗旱工作所需经费纳入本级财政预算，保障抗旱工作的正常开展。
> 发生严重干旱和特大干旱时，有关人民政府应当及时增加抗旱减灾资金。

[第 6 条 · 财政经费 · 查看 Lean 形式化](广西壮族自治区抗旱条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政经费。县级以上政府须建立与发展水平及减灾要求相适应的投入机制，将所需经费纳入本级预算。 -/
def budgetCompliant (mechanismMatches localBudget : Bool) : Prop :=
  mechanismMatches = true ∧ localBudget = true

def mustIncreaseFunding (governmentConcerned severe extreme : Bool) : Prop :=
  governmentConcerned = true ∧ (severe || extreme) = true

theorem increaseFunding_iff (governmentConcerned severe extreme : Bool) :
    mustIncreaseFunding governmentConcerned severe extreme ↔
      governmentConcerned = true ∧ (severe = true ∨ extreme = true) := by
  cases governmentConcerned <;> cases severe <;> cases extreme <;>
    simp [mustIncreaseFunding]

example : mustIncreaseFunding true false true := by unfold mustIncreaseFunding; decide
example : ¬ mustIncreaseFunding true false false := by unfold mustIncreaseFunding; decide
example : ¬ mustIncreaseFunding false true false := by unfold mustIncreaseFunding; decide
example : ¬ budgetCompliant true false := by unfold budgetCompliant; decide
```

</details>

> 第二十四条　县级以上人民政府应当鼓励、扶持、引导农村集体经济组织、社会组织和个人兴办抗旱服务组织，参与抗旱减灾工作。
> 干旱灾害发生地县级人民政府防汛抗旱指挥机构可以采取政府公开招标、邀请招标、定向委托等方式，向社会抗旱服务组织购买抗旱服务。

[第 24 条 · 购买社会抗旱服务 · 查看 Lean 形式化](广西壮族自治区抗旱条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 购买社会抗旱服务。受灾地县级政府防汛抗旱指挥机构可通过公开招标、邀请招标、定向委托等方式向社会抗旱服务组织购买服务。 -/
inductive ListedPurchaseMethod where
  | publicTender | invitedTender | directEntrustment
  deriving DecidableEq

def listedPurchaseEligible (_method : ListedPurchaseMethod)
    (affectedCounty countyCommand socialProvider : Bool) : Prop :=
  (affectedCounty && countyCommand && socialProvider) = true

theorem publicTenderEligible_iff (affectedCounty countyCommand socialProvider : Bool) :
    listedPurchaseEligible .publicTender affectedCounty countyCommand socialProvider ↔
      affectedCounty = true ∧ countyCommand = true ∧ socialProvider = true := by
  cases affectedCounty <;> cases countyCommand <;> cases socialProvider <;>
    simp [listedPurchaseEligible]

example : listedPurchaseEligible .invitedTender true true true := by unfold listedPurchaseEligible; decide
example : ¬ listedPurchaseEligible .directEntrustment false true true := by unfold listedPurchaseEligible; decide
example : ¬ listedPurchaseEligible .publicTender true true false := by unfold listedPurchaseEligible; decide
```

</details>

### [广西壮族自治区收据管理办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第九条　收据领购实行分次限量领购和验旧领新制度。使用收据的单位再次领购收据时，应当出示《收据领购证》，并提交前一次使用收据的册数、号码、收取资金数额等有关情况，经原发放的财政部门审核，确定使用收据的单位收取的资金已按规定上缴国库或者同级财政专户后，方能领购新的收据。

[第 9 条 · 收据再次领购的审核条件 · 查看 Lean 形式化](广西壮族自治区收据管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收据再次领购的审核条件。再次领购须出示领购证、提交前次使用情况，并由原发放部门审核确认资金已按规定上缴国库或同级财政专户。 -/
def repeatPurchaseConditions (certificate priorUseDetails issuerReview treasury fiscalAccount : Bool) : Bool :=
  certificate && priorUseDetails && issuerReview && (treasury || fiscalAccount)

theorem repeatPurchaseRequiresFiscalAccountWithoutTreasury
    (certificate priorUseDetails issuerReview fiscalAccount : Bool)
    (h : repeatPurchaseConditions certificate priorUseDetails issuerReview false fiscalAccount = true) :
    fiscalAccount = true := by
  simp only [repeatPurchaseConditions, Bool.false_or, Bool.and_eq_true] at h
  exact h.2

example : repeatPurchaseConditions true true true false true = true := by decide
example : repeatPurchaseConditions true true false true false = false := by decide
```

</details>

> 第二十条　遗失收据的，应当及时登报声明作废，并自遗失之日起十五日内书面报告原发放的财政部门。

[第 20 条 · 遗失收据后的声明及书面报告 · 查看 Lean 形式化](广西壮族自治区收据管理办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗失收据后的声明及书面报告。及时登报声明作废，并在遗失之日起十五日内向原发放的财政部门提交书面报告。 -/
def lostReceiptDuties (promptNewspaperNotice writtenReportToIssuer : Bool) (daysSinceLoss : Nat) : Prop :=
  promptNewspaperNotice = true ∧ writtenReportToIssuer = true ∧ daysSinceLoss ≤ 15

theorem lostReceiptReportWithinFifteenDays (notice report : Bool) (days : Nat)
    (h : lostReceiptDuties notice report days) : days ≤ 15 :=
  h.2.2

example : lostReceiptDuties true true 15 := by simp [lostReceiptDuties]
example : ¬ lostReceiptDuties true true 16 := by simp [lostReceiptDuties]
```

</details>

### [广西壮族自治区政府非税收入管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838)

索引公布日 2012-03-23。

> 第十八条　财政部门应当建立政府非税收入票据申领、使用、保管、缴销、审核等制度，保证政府非税收入票据安全和合法使用。
> 遗失政府非税收入票据的，应当自遗失之日起15日内书面报告原发放政府非税收入票据的财政部门，并登报公告作废。

[第 18 条 · 遗失政府非税收入票据后的报告和公告 · 查看 Lean 形式化](广西壮族自治区政府非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗失政府非税收入票据后的报告和公告。自遗失之日起15日内书面报告原发放票据的财政部门，并登报公告作废。日数以遗失日为第0日，公告条件单独记录。 -/
def lossNoticeCompliant (daysToReport : Nat)
    (written originalIssuer newspaperNotice : Bool) : Bool :=
  decide (daysToReport ≤ 15) && written && originalIssuer && newspaperNotice

theorem lateLossReportFails (daysToReport : Nat) (late : 15 < daysToReport) :
    lossNoticeCompliant daysToReport true true true = false := by
  simp [lossNoticeCompliant, Nat.not_le.mpr late]

example : lossNoticeCompliant 15 true true true = true := by decide
example : lossNoticeCompliant 16 true true true = false := by decide
example : lossNoticeCompliant 10 true false true = false := by decide
example : lossNoticeCompliant 10 true true false = false := by decide
```

</details>

> 第二十六条　违反本条例第十六条、第十九条规定的，由县级以上人民政府财政部门没收违法所得、作案工具及非法票据，对单位处五千元以上十万元以下的罚款；对直接负责的主管人员和其他责任人员处三千元以上五万元以下的罚款；属于国家公务员的，还应当依法给予行政处分；构成犯罪的，依法追究刑事责任。

[第 26 条 · 违反第十六条或第十九条时的罚款幅度 · 查看 Lean 形式化](广西壮族自治区政府非税收入管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十六条或第十九条时的罚款幅度。按单位或责任人员分别检验罚款金额，区间包括上下限。金额单位取整元。 -/
def nonTaxFineInRange (violatesArt16 violatesArt19 isResponsiblePerson : Bool)
    (amountYuan : Nat) : Bool :=
  (violatesArt16 || violatesArt19) &&
    (if isResponsiblePerson then decide (3000 ≤ amountYuan ∧ amountYuan ≤ 50000)
     else decide (5000 ≤ amountYuan ∧ amountYuan ≤ 100000))

theorem unitFineWithinBounds (v16 v19 : Bool) (amount : Nat)
    (valid : nonTaxFineInRange v16 v19 false amount = true) :
    5000 ≤ amount ∧ amount ≤ 100000 := by
  simp [nonTaxFineInRange] at valid
  exact valid.2

example : nonTaxFineInRange true false false 100000 = true := by decide
example : nonTaxFineInRange false true true 50000 = true := by decide
example : nonTaxFineInRange false true true 50001 = false := by decide
example : nonTaxFineInRange false false false 5000 = false := by decide
```

</details>

### [广西壮族自治区文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2)

索引公布日 2019-07-25，施行日 2019-09-01。

> 第六十七条　违反本条例规定，乱涂、乱画、乱刻，随意张贴、喷涂广告，由城市管理部门责令清除，处五十元以上五百元以下罚款。其他法律法规另有处罚规定的,从其规定。

[第 67 条 · 乱涂画刻及广告行为的本条罚款区间 · 查看 Lean 形式化](广西壮族自治区文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乱涂画刻及广告行为的本条罚款区间。发生条文列举行为且其他法律法规无另行处罚规定时，本条适用五十元至五百元的闭区间。 -/
def articleFine (listedConduct otherPenalty : Bool) (amount : Nat) : Bool :=
  listedConduct && !otherPenalty && (decide (50 ≤ amount) && decide (amount ≤ 500))

theorem fineAmountWithinBounds (conduct other : Bool) (amount : Nat)
    (h : articleFine conduct other amount = true) : 50 ≤ amount ∧ amount ≤ 500 := by
  have conditions : (conduct = true ∧ other = false) ∧ (50 ≤ amount ∧ amount ≤ 500) := by
    simpa [articleFine, Bool.and_eq_true] using h
  exact conditions.2

example : articleFine true false 50 = true := by decide
example : articleFine true false 500 = true := by decide
example : articleFine true false 501 = false := by decide
example : articleFine true true 50 = false := by decide
```

</details>

> 第七十二条　因不文明行为受到罚款处罚的，行为人可以向行政执法部门申请参加社会服务，经相关行政执法部门同意并完成相应社会服务的，可以减免罚款。

[第 72 条 · 以社会服务申请减免罚款 · 查看 Lean 形式化](广西壮族自治区文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以社会服务申请减免罚款。因不文明行为被罚款，经相关行政执法部门同意并完成相应服务的，可以减免罚款。 -/
def mayReduceFine (finedForUncivilConduct approved completed : Bool) : Bool :=
  finedForUncivilConduct && approved && completed

theorem incompleteServicePrecludesRelief (fined approved : Bool) :
    mayReduceFine fined approved false = false := by
  simp [mayReduceFine]

example : mayReduceFine true true true = true := by decide
example : mayReduceFine true false true = false := by decide
example : mayReduceFine true true false = false := by decide
```

</details>

### [广西壮族自治区文物保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605)

索引公布日 2016-03-31，施行日 2016-03-31。

> 第二十三条　公民、法人和其他组织可以通过合法方式收藏文物，国家禁止流通的文物除外。
> 鼓励公民、法人和其他组织将其收藏的文物捐赠给文物收藏单位或者出借给文物收藏单位展览和研究。

[第 23 条 · 第一款关于民间收藏文物的条件 · 查看 Lean 形式化](广西壮族自治区文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于民间收藏文物的条件。公民、法人或其他组织通过合法方式收藏，且文物不在国家禁止流通之列。 -/
def privateCollectionPermitted (lawfulMethod prohibitedCirculation : Bool) : Bool :=
  lawfulMethod && !prohibitedCirculation

theorem prohibitedCirculationBarsPrivateCollection (lawfulMethod : Bool) :
    privateCollectionPermitted lawfulMethod true = false := by
  cases lawfulMethod <;> decide

example : privateCollectionPermitted true false = true := by decide
example : privateCollectionPermitted true true = false := by decide
example : privateCollectionPermitted false false = false := by decide
```

</details>

> 第二十六条　依法没收、追缴的文物，有关机关应当在结案后三十日内连同有关资料无偿移交同级人民政府文物行政部门指定的文物收藏单位收藏。

[第 26 条 · 依法没收、追缴文物的结案移交 · 查看 Lean 形式化](广西壮族自治区文物保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法没收、追缴文物的结案移交。以结案后经过的日数判断三十日期限，并核查资料随附、无偿移交以及同级政府文物行政部门指定的接收单位。 -/
def confiscatedRelicTransferCompliant
    (daysAfterClosure : Nat) (recordsIncluded noCharge designatedByPeerDepartment : Prop) : Prop :=
  daysAfterClosure ≤ 30 ∧ recordsIncluded ∧ noCharge ∧ designatedByPeerDepartment

theorem confiscatedRelicTransferWithinThirtyDays
    {days : Nat} {records noCharge designated : Prop}
    (h : confiscatedRelicTransferCompliant days records noCharge designated) :
    days ≤ 30 := h.1

example : confiscatedRelicTransferCompliant 30 True True True := by
  unfold confiscatedRelicTransferCompliant
  decide
example : ¬ confiscatedRelicTransferCompliant 31 True True True := by
  unfold confiscatedRelicTransferCompliant
  decide
example : ¬ confiscatedRelicTransferCompliant 20 False True True := by
  unfold confiscatedRelicTransferCompliant
  decide
```

</details>

### [广西壮族自治区新型墙体材料促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十二条　在国家和自治区禁止使用实心粘土砖的城镇规划区内，除列入文物保护的古建筑修缮工程外，建设单位和个人应当按照国家和自治区规定使用新型墙体材料，不得使用实心粘土砖。

[第 12 条 · 禁用实心粘土砖的城镇规划区建设工程 · 查看 Lean 形式化](广西壮族自治区新型墙体材料促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁用实心粘土砖的城镇规划区建设工程。在规定禁用区域内，列入文物保护的古建筑修缮工程属于例外。 -/
def solidClayBrickBanApplies (inRestrictedPlanningArea protectedHistoricRepair : Bool) : Bool :=
  inRestrictedPlanningArea && !protectedHistoricRepair

theorem protected_repair_exception (inRestrictedPlanningArea : Bool) :
    solidClayBrickBanApplies inRestrictedPlanningArea true = false := by
  cases inRestrictedPlanningArea <;> decide

example : solidClayBrickBanApplies true false = true := by decide
example : solidClayBrickBanApplies true true = false := by decide
example : solidClayBrickBanApplies false false = false := by decide
```

</details>

> 第二十一条　违反本条例第八条第一款、第二十条第一款规定，建设单位未采用新型墙体材料的，由县级以上住房城乡建设行政主管部门责令改正，无法改正的，按非新型墙体砖使用量，处以每立方米十元罚款。

[第 21 条 · 建设单位违反第八条第一款或第二十条第一款且未采用新型墙体材料 · 查看 Lean 形式化](广西壮族自治区新型墙体材料促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位违反第八条第一款或第二十条第一款且未采用新型墙体材料。无法改正时按非新型墙体砖使用量每立方米十元计罚。体积取整数立方米。 -/
def wallMaterialFine (coveredViolation uncorrectable : Bool) (volumeM3 : Nat) : Option Nat :=
  if coveredViolation && uncorrectable then some (volumeM3 * 10) else none

theorem wall_material_fine_add_ten (volumeM3 : Nat) :
    wallMaterialFine true true (volumeM3 + 10) = some (volumeM3 * 10 + 100) := by
  simp [wallMaterialFine, Nat.add_mul]

example : wallMaterialFine true true 12 = some 120 := by decide
example : wallMaterialFine true false 12 = none := by decide
```

</details>

### [广西壮族自治区旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4)

索引公布日 2016-07-21。

> 第十条　旅游者与旅游经营者发生纠纷时，可以通过下列途径解决：
> （一）与旅游经营者协商和解；
> （二）向相关主管部门、旅游投诉受理机构或者消费者权益保护组织投诉；
> （三）向有关调解组织申请调解；
> （四）旅游合同中约定有仲裁条款或者有书面仲裁协议的，提请仲裁机构仲裁；
> （五）向人民法院提起诉讼；
> （六）法律、法规规定的其他途径。

[第 10 条 · 旅游纠纷的仲裁途径 · 查看 Lean 形式化](广西壮族自治区旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游纠纷的仲裁途径。旅游者与旅游经营者发生纠纷，且旅游合同含仲裁条款或有书面仲裁协议时，可提请仲裁。 -/
def arbitrationAvailable (dispute contractClause writtenAgreement : Bool) : Bool :=
  dispute && (contractClause || writtenAgreement)

theorem arbitrationRequiresOneBasis : arbitrationAvailable true false false = false := rfl

example : arbitrationAvailable true false true = true := rfl
example : arbitrationAvailable false true true = false := rfl
```

</details>

> 第四十一条　旅行社与旅游者订立旅游合同，应当明确服务项目、标准、价格、违约责任等事项，增加合同约定之外的其他服务，应当征得旅游者的书面同意。
> 旅行社与旅游者订立旅游合同，可以使用旅游主管部门和工商行政管理部门共同推荐的格式合同示范文本。

[第 41 条 · 旅行社在旅游合同以外增加服务 · 查看 Lean 形式化](广西壮族自治区旅游条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅行社在旅游合同以外增加服务。旅行社增加合同约定之外的其他服务，应取得旅游者书面同意。 -/
def additionalServicesComply (outsideContract writtenConsent : Bool) : Bool :=
  !outsideContract || writtenConsent

theorem additionalServicesNeedWrittenConsent (consent : Bool) :
    additionalServicesComply true consent = consent := rfl

example : additionalServicesComply true true = true := rfl
example : additionalServicesComply true false = false := rfl
```

</details>

### [广西壮族自治区无居民海岛保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61)

索引公布日 2016-09-29。

> 第八条　自治区人民政府负责无居民海岛海岸线的保护与界定工作，对海岛海岸线进行统一管理。
> 对于改变原有海岛海岸线长度达到使用海岛海岸线长度30%以上或者减少沙滩面积的项目用岛，应当由自治区人民政府海洋主管部门组织进行专题论证。

[第 8 条 · 第二款专题论证 · 查看 Lean 形式化](广西壮族自治区无居民海岛保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专题论证。项目改变原有海岛海岸线长度达到使用海岛海岸线长度的 30% 或者减少沙滩面积时，由自治区人民政府海洋主管部门组织专题论证。 -/
def shorelineReview (changed used : Nat) (beachReduced : Prop) : Prop :=
  0 < used ∧ (30 * used ≤ 100 * changed ∨ beachReduced)

theorem shorelineReview_iff (changed used : Nat) (beachReduced : Prop)
    (positive : 0 < used) :
    shorelineReview changed used beachReduced ↔
      30 * used ≤ 100 * changed ∨ beachReduced := by
  simp [shorelineReview, positive]

example : shorelineReview 30 100 False := by unfold shorelineReview; decide
example : shorelineReview 29 100 True := by unfold shorelineReview; decide
example : ¬ shorelineReview 29 100 False := by unfold shorelineReview; decide
```

</details>

> 第十四条　单位和个人使用无居民海岛的，应当依法取得无居民海岛使用权。无居民海岛使用权可以通过申请批准或者招标、拍卖、挂牌方式取得。
> 工业、旅游娱乐和其他经营性项目使用无居民海岛或者同一无居民海岛有两个以上相同使用类型的意向用岛单位和个人的，应当通过招标、拍卖、挂牌等方式取得。国家另有规定的，从其规定。

[第 14 条 · 第二款竞争性方式 · 查看 Lean 形式化](广西壮族自治区无居民海岛保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款竞争性方式。经营性项目用岛或同一海岛同一使用类型有至少两个意向主体时，应通过招标、拍卖、挂牌等方式取得使用权，国家另有规定时从其规定。 -/
def competitiveAcquisition (commercial : Prop) (sameTypeApplicants : Nat)
    (nationalRule : Prop) : Prop :=
  ¬ nationalRule ∧ (commercial ∨ 2 ≤ sameTypeApplicants)

theorem competitiveAcquisition_iff (commercial : Prop) (applicants : Nat)
    (nationalRule : Prop) (ordinary : ¬ nationalRule) :
    competitiveAcquisition commercial applicants nationalRule ↔
      commercial ∨ 2 ≤ applicants := by
  simp [competitiveAcquisition, ordinary]

example : competitiveAcquisition False 2 False := by unfold competitiveAcquisition; decide
example : ¬ competitiveAcquisition False 1 False := by unfold competitiveAcquisition; decide
example : ¬ competitiveAcquisition True 2 True := by unfold competitiveAcquisition; decide
```

</details>

### [广西壮族自治区矿产资源管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十六条　探矿权人完成勘查项目后，必须编写勘查报告。供矿山建设使用的一般大型、中型、小型矿床勘查报告和供中型、小型水源地建设使用的地下水勘查报告，由自治区矿产储量审批机构审批。
> 矿产储量审批机构应当自收到大中型勘查报告之日起6个月内，小型勘查报告之日起3个月内作出批复。
> 未经审批的勘查报告不得作为矿山建设设计的依据。

[第 16 条 · 自治区矿产储量审批机构收到适用范围内的勘查报告后的批复期限 · 查看 Lean 形式化](广西壮族自治区矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区矿产储量审批机构收到适用范围内的勘查报告后的批复期限。大型和中型报告在收到后6个月内批复，小型报告在收到后3个月内批复；模型以离散月数核对上限。 -/
inductive SurveyReportScale where
  | large
  | medium
  | small

def surveyReportReplyDeadline : SurveyReportScale → Nat
  | .large | .medium => 6
  | .small => 3

def timelySurveyReportReply (scale : SurveyReportScale) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ surveyReportReplyDeadline scale

theorem smallSurveyReport_fourMonthsLate : ¬ timelySurveyReportReply .small 4 := by
  unfold timelySurveyReportReply surveyReportReplyDeadline
  decide

example : timelySurveyReportReply .medium 6 := by
  unfold timelySurveyReportReply surveyReportReplyDeadline
  decide
example : ¬ timelySurveyReportReply .large 7 := by
  unfold timelySurveyReportReply surveyReportReplyDeadline
  decide
```

</details>

> 第二十六条　采矿许可证有效期，按照矿山建设规模确定：大型以上的，采矿许可证有效期最长为30年；中型的，采矿许可证有效期最长为20年；小型的，采矿许可证有效期最长为10年。采矿许可证有效期满，需要继续采矿的，采矿权人应当在采矿许可证有效期届满的30日前，到原发证机关办理延续登记手续。发证机关应在接到报告之日起15日内审批完毕。
> 采矿权人逾期不办理延续登记手续的，采矿许可证自行废止。

[第 26 条 · 采矿许可证有效期上限 · 查看 Lean 形式化](广西壮族自治区矿产资源管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采矿许可证有效期上限。按矿山建设规模，大型以上最长30年，中型最长20年，小型最长10年；本模型仅核对首句的有效期上限。 -/
inductive MineScale where
  | largeOrAbove
  | medium
  | small

def miningLicenseYearLimit : MineScale → Nat
  | .largeOrAbove => 30
  | .medium => 20
  | .small => 10

def withinMiningLicenseTerm (scale : MineScale) (years : Nat) : Prop :=
  years ≤ miningLicenseYearLimit scale

theorem miningLicense_twentyYearBoundary :
    withinMiningLicenseTerm .medium 20 ∧ ¬ withinMiningLicenseTerm .small 20 := by
  unfold withinMiningLicenseTerm miningLicenseYearLimit
  decide

example : withinMiningLicenseTerm .largeOrAbove 30 := by
  unfold withinMiningLicenseTerm miningLicenseYearLimit
  decide
example : ¬ withinMiningLicenseTerm .medium 21 := by
  unfold withinMiningLicenseTerm miningLicenseYearLimit
  decide
```

</details>

> 第二十八条　采矿权人在采矿许可证有效期内或者有效期届满，停办、关闭矿山的，应当自决定停办或者关闭矿山之日起30日内，向原发证机关申请办理采矿许可证注销登记手续。发证机关应在接到报告之日起15日内审批完毕。

[第 28 条 · 停办或关闭矿山后的采矿许可证注销流程 · 查看 Lean 形式化](广西壮族自治区矿产资源管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停办或关闭矿山后的采矿许可证注销流程。采矿权人应在停止或关闭决定作出后30日内向原发证机关申请注销；发证机关应在接到报告后15日内完成审批。 -/
def timelyMineClosureRegistration (daysAfterDecision : Nat) (originalIssuer : Bool)
    (daysAfterReport : Nat) : Prop :=
  daysAfterDecision ≤ 30 ∧ originalIssuer = true ∧ daysAfterReport ≤ 15

theorem mineClosure_boundaryDeadlines : timelyMineClosureRegistration 30 true 15 := by
  unfold timelyMineClosureRegistration
  decide

example : ¬ timelyMineClosureRegistration 31 true 15 := by
  unfold timelyMineClosureRegistration
  decide
example : ¬ timelyMineClosureRegistration 30 true 16 := by
  unfold timelyMineClosureRegistration
  decide
example : ¬ timelyMineClosureRegistration 29 false 14 := by
  unfold timelyMineClosureRegistration
  decide
```

</details>

### [广西壮族自治区社会保障卡居民服务一卡通条例](https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf)

索引公布日 2025-09-25，施行日 2025-12-01。

> 第八条　县级以上人民政府及其有关部门应当按照一卡通应用目录开展相关应用和服务。国家和自治区规定应当使用社会保障卡的政务服务、公共服务事项，有关部门不再发放功能重复的卡、证或者二维码。
> 国家另有发放卡、证或者二维码要求的，有关部门应当推进与社会保障卡融合使用，支持社会保障卡加载相关服务功能。

[第 8 条 · 政务服务和公共服务的功能重复载体 · 查看 Lean 形式化](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务和公共服务的功能重复载体。规定应使用社保卡的事项禁止重复发放，国家另有发放要求时应推进融合使用。 -/
def duplicateIssuanceBar (socialSecurityCardRequired nationalIssuanceRequired : Bool) : Bool :=
  socialSecurityCardRequired && !nationalIssuanceRequired

def integrationRequired (nationalIssuanceRequired : Bool) : Bool :=
  nationalIssuanceRequired

theorem nationalIssuanceRequirementTriggersIntegration (cardRequired : Bool) :
    integrationRequired true = true ∧ duplicateIssuanceBar cardRequired true = false := by
  cases cardRequired <;> decide

example : duplicateIssuanceBar true false = true := by decide
example : duplicateIssuanceBar false false = false := by decide
example : integrationRequired false = false := by decide
```

</details>

> 第十七条　县级以上人民政府人力资源社会保障行政部门及有关部门、合作金融机构通过一卡通线下应用场所、线上服务平台、热线电话等方式，为持卡人提供业务办理、用卡咨询、服务引导和投诉受理等服务。
> 一卡通应用场所根据需要配置社会保障卡读写、扫码终端等服务设施，简化应用流程，为持卡人提供便利服务。
> 一卡通应用场所应当为老年人、残疾人、抚恤优待对象等特殊群体提供更多便利服务，必要时提供代办服务、上门服务等。

[第 17 条 · 一卡通应用场所对特殊群体提供必要的代办、上门等服务 · 查看 Lean 形式化](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一卡通应用场所对特殊群体提供必要的代办、上门等服务。特殊群体在一卡通应用场所办理有关事项，必要时应当获得代办、上门等服务。 -/
def additionalServiceRequired
    (cardApplicationVenue specialGroup necessary : Bool) : Bool :=
  cardApplicationVenue && specialGroup && necessary

theorem necessaryServiceAtCardVenue :
    additionalServiceRequired true true true = true := by decide

example : additionalServiceRequired true true false = false := by decide
example : additionalServiceRequired true false true = false := by decide
example : additionalServiceRequired false true true = false := by decide
```

</details>

> 第二十三条　国家机关、人民团体、事业单位有下列情形之一的，由上级机关或者主管部门依照职权责令改正，对直接负责的主管人员和其他直接责任人员依法予以处分；企业、社会组织有下列情形之一的，由县级以上人民政府人力资源社会保障行政部门责令改正：
> （一）未按照一卡通应用目录开展相关应用和服务；
> （二）违反本条例规定发放功能重复的卡、证或者二维码；
> （三）未按照规定提供信息系统对接和业务数据支持。

[第 23 条 · 违反一卡通目录、重复发放或对接支持规定的责令改正 · 查看 Lean 形式化](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反一卡通目录、重复发放或对接支持规定的责令改正。三类违规任一成立即触发责令改正。国家机关、人民团体和事业单位由上级或主管部门责令改正，企业和社会组织由县级以上人社部门责令改正。 -/
inductive CorrectionAuthority where
  | superiorOrCompetentDepartment
  | countyOrHigherHumanResourcesDepartment
  deriving DecidableEq

def correctionAuthority
    (enterpriseOrSocialOrganization directoryBreach duplicateIssuanceBreach dataSupportBreach : Bool) :
    Option CorrectionAuthority :=
  if directoryBreach || duplicateIssuanceBreach || dataSupportBreach then
    if enterpriseOrSocialOrganization then some .countyOrHigherHumanResourcesDepartment
    else some .superiorOrCompetentDepartment
  else none

theorem enterpriseDuplicateIssuanceCorrection (directoryBreach dataSupportBreach : Bool) :
    correctionAuthority true directoryBreach true dataSupportBreach =
      some .countyOrHigherHumanResourcesDepartment := by
  cases directoryBreach <;> cases dataSupportBreach <;> decide

example : correctionAuthority false false false true =
    some .superiorOrCompetentDepartment := by decide
example : correctionAuthority true false false false = none := by decide
```

</details>

### [广西壮族自治区社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443)

索引公布日 2010-11-27。

> 第二十八条　各级行政机关在处理土地、山林、水利纠纷以及其他行政争议过程中应当加强调解、和解工作，把矛盾纠纷化解在行政程序中。

[第 28 条 · 行政争议处理中的调解与和解 · 查看 Lean 形式化](广西壮族自治区社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政争议处理中的调解与和解。各级行政机关处理土地、山林、水利纠纷以及其他行政争议时，应当加强调解、和解工作。 -/
inductive DisputeKind where
  | land | forest | water | otherAdministrative | outsideScope

def administrativeConciliationDuty (administrativeAgency : Bool) (kind : DisputeKind) : Bool :=
  administrativeAgency && match kind with
  | .land | .forest | .water | .otherAdministrative => true
  | .outsideScope => false

theorem otherAdministrativeDisputesAreCovered (agency : Bool) :
    administrativeConciliationDuty agency .otherAdministrative =
      administrativeConciliationDuty agency .land := by
  cases agency <;> rfl

example : administrativeConciliationDuty true .water = true := rfl
example : administrativeConciliationDuty true .outsideScope = false := rfl
example : administrativeConciliationDuty false .forest = false := rfl
```

</details>

> 第三十七条　县级以上人民政府应当将社会治安综合治理工作经费列入本级财政预算，确保社会治安综合治理工作的必要经费开支。

[第 37 条 · 县级以上政府的本级财政预算与必要经费 · 查看 Lean 形式化](广西壮族自治区社会治安综合治理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府的本级财政预算与必要经费。县级以上政府应当将工作经费列入本级财政预算，并确保必要经费开支。 -/
def meetsFundingRequirements (countyOrAbove includedInOwnBudget necessarySpendingEnsured : Bool) : Bool :=
  !countyOrAbove || (includedInOwnBudget && necessarySpendingEnsured)

theorem budgetEntryAloneIsInsufficient :
    meetsFundingRequirements true true false = false := rfl

example : meetsFundingRequirements true true true = true := rfl
example : meetsFundingRequirements true false true = false := rfl
```

</details>

### [广西壮族自治区社会科学普及条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c)

索引公布日 2017-07-28，施行日 2017-10-01。

> 第二十六条　县级以上人民政府应当将社会科学普及所需经费列入本级预算，建立与经济社会发展相适应的社会科学普及经费保障机制。
> 县级以上人民政府应当重点扶持民族地区、边境地区、革命老区、贫困地区开展社会科学普及工作。

[第 26 条 · 县级以上政府重点扶持 · 查看 Lean 形式化](广西壮族自治区社会科学普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府重点扶持。民族地区、边境地区、革命老区或贫困地区的社会科学普及工作属于重点扶持范围。 -/
def prioritySupport (countyOrHigher ethnicArea borderArea formerRevolutionaryBase poorArea : Bool) : Bool :=
  countyOrHigher && (ethnicArea || borderArea || formerRevolutionaryBase || poorArea)

theorem borderArea_receivesPriority (e r p : Bool) :
    prioritySupport true e true r p = true := by
  cases e <;> rfl

example : prioritySupport true false false true false = true := by decide
example : prioritySupport true false false false false = false := by decide
```

</details>

> 第三十条　组织开展社会科学普及活动、兴办社会科学普及事业，可以依法获得资助和捐赠；鼓励和支持公民、法人和其他组织对社会科学普及事业进行捐赠；对捐赠款物用于社会科学普及事业或者投资建设社会科学普及场馆、设施的，依法享受有关优惠政策。
> 任何单位和个人不得侵占、截留、克扣、挪用社会科学普及经费以及公民、法人和其他组织资助、捐赠用于社会科学普及事业的款物。

[第 30 条 · 社会科学普及事业优惠 · 查看 Lean 形式化](广西壮族自治区社会科学普及条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会科学普及事业优惠。捐赠款物用于社会科学普及事业或投资建设社会科学普及场馆、设施的，依法享受有关优惠。 -/
def preferenceApplies (donationUsedForOutreach facilityConstructionInvestment otherLegalConditions : Bool) : Bool :=
  (donationUsedForOutreach || facilityConstructionInvestment) && otherLegalConditions

theorem facilityInvestment_meetsPurpose (d : Bool) :
    preferenceApplies d true true = true := by
  cases d <;> rfl

example : preferenceApplies true false true = true := by decide
example : preferenceApplies false false true = false := by decide
```

</details>

> 第三十五条　自治区人民政府应当将社会科学普及成果纳入社会科学优秀成果奖评奖范围。
> 社会科学普及工作者、志愿者等有关人员的社会科学普及著作、论文、调研报告、获得的社会科学普及工作奖励以及开展社会科学普及工作的其他业绩等社会科学普及成果，可以作为评定相应专业技术职称的重要依据。

[第 35 条 · 职称评定中的社会科学普及成果 · 查看 Lean 形式化](广西壮族自治区社会科学普及条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职称评定中的社会科学普及成果。相关人员的著作、论文、调研报告、工作奖励和其他普及业绩可以作为评定相应专业技术职称的重要依据。 -/
def maySupportProfessionalTitle
    (eligibleParticipant correspondingTitle book paper researchReport award otherAchievement : Bool) : Bool :=
  eligibleParticipant && correspondingTitle &&
    (book || paper || researchReport || award || otherAchievement)

theorem researchReport_maySupportTitle (b p a o : Bool) :
    maySupportProfessionalTitle true true b p true a o = true := by
  cases b <;> cases p <;> rfl

example : maySupportProfessionalTitle true true false false false true false = true := by decide
example : maySupportProfessionalTitle true false false false true false false = false := by decide
```

</details>

### [广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89)

索引公布日 2011-07-29。

> 第三条　各级人民政府应当将控制出生人口性别比失衡工作纳入人口发展规划，并对实施情况进行考核。

[第 3 条 · 政府规划与考核 · 查看 Lean 形式化](广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规划与考核。各级政府须将控制出生人口性别比失衡工作纳入人口发展规划，并考核实施情况。 -/
def planningCompliant (included assessed : Bool) : Prop :=
  (included && assessed) = true

theorem planningRequiresAssessment (included assessed : Bool)
    (compliant : planningCompliant included assessed) : assessed = true := by
  cases included <;> cases assessed <;> simp_all [planningCompliant]

example : planningCompliant true true := by unfold planningCompliant; decide
example : ¬ planningCompliant true false := by unfold planningCompliant; decide
example : ¬ planningCompliant false true := by unfold planningCompliant; decide
```

</details>

> 第十九条　人口和计划生育、卫生、食品药品监督管理、工商等行政部门发现违反本规定的行为，应当按照各自的职责依法查处，并及时互相通报有关信息。

[第 19 条 · 部门履职和信息通报 · 查看 Lean 形式化](广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门履职和信息通报。有关行政部门发现违法行为后，须按职责依法查处，并及时互相通报信息。 -/
def responseCompliant (coveredDepartment violationFound lawfullyHandled timelyNotice : Bool) : Prop :=
  (coveredDepartment && violationFound) = true →
    lawfullyHandled = true ∧ timelyNotice = true

theorem missingNoticeFailsAfterDetection (lawfullyHandled : Bool) :
    ¬ responseCompliant true true lawfullyHandled false := by
  intro compliant
  have missing := (compliant rfl).2
  cases missing

example : responseCompliant true true true true := by unfold responseCompliant; decide
example : ¬ responseCompliant true true false true := by unfold responseCompliant; decide
example : responseCompliant true false false false := by unfold responseCompliant; decide
```

</details>

### [广西壮族自治区禁毒条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030)

索引公布日 2024-05-30，施行日 2024-08-01。

> 第十九条　报社、杂志社、广播电台、电视台及电影院、互联网站、移动通信等单位，应当根据禁毒工作需要，免费刊登、播放禁毒公益广告和禁毒节目等，开展公益性禁毒宣传教育。
> 图书馆、博物馆、科技馆、剧院、文化宫、少年宫、会展中心、体育馆等公共文化服务场所应当设置禁毒宣传设施，提供禁毒宣传教育读物。

[第 19 条 · 公共文化服务场所的公益宣传义务 · 查看 Lean 形式化](广西壮族自治区禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化服务场所的公益宣传义务。公共文化服务场所须同时设置禁毒宣传设施并提供禁毒宣传教育读物。 -/
def publicCultureVenueDuties (hasFacilities hasReadingMaterials : Bool) : Bool :=
  hasFacilities && hasReadingMaterials

theorem publicCultureVenueNeedsReadingMaterials (hasReadingMaterials : Bool)
    (h : publicCultureVenueDuties true hasReadingMaterials = true) :
    hasReadingMaterials = true := by
  simpa [publicCultureVenueDuties] using h

example : publicCultureVenueDuties true true = true := by decide
example : publicCultureVenueDuties true false = false := by decide
```

</details>

> 第二十条　教育行政部门应当将禁毒知识纳入教育、教学内容，开展师资培训，指导和督促学校落实毒品预防教学任务。
> 学校应当开展毒品预防专题教育，落实禁毒知识教学计划、师资和课时，在日常教学等活动中加强禁毒主题教育；学校图书馆、阅览室应当配备禁毒知识读物；校园应当设立禁毒宣传教育基地（园地）或者禁毒宣传专栏。
> 未成年人的父母或者其他监护人应当对未成年人进行毒品危害的教育，防止其吸食、注射毒品或者进行其他毒品违法犯罪活动。

[第 20 条 · 校园禁毒宣传设施及图书馆、阅览室读物 · 查看 Lean 形式化](广西壮族自治区禁毒条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校园禁毒宣传设施及图书馆、阅览室读物。校园须设禁毒宣传教育基地（园地）或宣传专栏，学校图书馆、阅览室须配备读物。 -/
def schoolPublicityResources (libraryMaterials readingRoomMaterials educationSite publicityColumn : Bool) : Prop :=
  libraryMaterials = true ∧ readingRoomMaterials = true ∧
    (educationSite = true ∨ publicityColumn = true)

theorem schoolNeedsPublicityColumnWithoutEducationSite (libraryMaterials readingRoomMaterials publicityColumn : Bool)
    (h : schoolPublicityResources libraryMaterials readingRoomMaterials false publicityColumn) :
    publicityColumn = true := by
  simpa using h.2.2

example : schoolPublicityResources true true false true := by simp [schoolPublicityResources]
example : ¬ schoolPublicityResources true true false false := by simp [schoolPublicityResources]
```

</details>

### [广西壮族自治区私营企业条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第十二条　私营企业的生产经营权益受法律保护，禁止任何组织和个人向私营企业摊派。
> 对不出具财政部门统一印（监）制票据的收费和罚款，私营企业有权拒绝，并向有关行政主管部门举报。

[第 12 条 · 收费、罚款未出具财政部门统一印（监）制票据 · 查看 Lean 形式化](广西壮族自治区私营企业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费、罚款未出具财政部门统一印（监）制票据。收费或罚款未出具该类票据时，私营企业可以拒绝并向有关行政主管部门举报。 -/
inductive CollectionKind where
  | charge | fine | other

def refusalAndReportingAvailable (kind : CollectionKind)
    (uniformFiscalTicketIssued : Bool) : Bool :=
  match kind with
  | .charge | .fine => !uniformFiscalTicketIssued
  | .other => false

theorem chargeWithoutTicketAllowsRefusalAndReport :
    refusalAndReportingAvailable .charge false = true := by decide

example : refusalAndReportingAvailable .fine false = true := by decide
example : refusalAndReportingAvailable .fine true = false := by decide
example : refusalAndReportingAvailable .other false = false := by decide
```

</details>

> 第十八条　私营企业在生产经营活动中应当履行下列义务：
> （一）依法纳税；
> （二）依法履行合同；
> （三）诚实守信、守法经营，对用户和消费者负责；
> （四）建立健全和执行安全生产制度；
> （五）改善劳动条件，保护员工合法权益；
> （六）严格遵守国家规定的工时制度，按时足额支付员工劳动报酬；
> （七）接受有关行政主管部门依法实施的监督管理；
> （八）法律、法规规定的其他义务。

[第 18 条 · 私营企业遵守工时制度并按时足额支付劳动报酬 · 查看 Lean 形式化](广西壮族自治区私营企业条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私营企业遵守工时制度并按时足额支付劳动报酬。第六项要求遵守国家规定的工时制度、按时付款并足额付款。应付和实付金额按同一货币最小单位计。 -/
def hoursAndPayCompliant (workHoursCompliant paidOnTime : Bool)
    (due paid : Nat) : Bool :=
  workHoursCompliant && paidOnTime && decide (due ≤ paid)

theorem underpaymentFailsDespiteTimelyPayment (due paid : Nat)
    (shortfall : paid < due) : hoursAndPayCompliant true true due paid = false := by
  simp [hoursAndPayCompliant, Nat.not_le.mpr shortfall]

example : hoursAndPayCompliant true true 300000 300000 = true := by decide
example : hoursAndPayCompliant true true 300000 299999 = false := by decide
example : hoursAndPayCompliant true false 300000 300000 = false := by decide
```

</details>

### [广西壮族自治区科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a)

索引公布日 2010-09-29。

> 第十一条　科协可以接受国家机关或者有关部门的委托，推荐或者组织相关学科的专家、学者承担科学技术项目的论证、咨询，参与成果鉴定、自然灾害损失评估、技术标准制定与修改等事务。

[第 11 条 · 受托推荐或组织专家参与列举事务 · 查看 Lean 形式化](广西壮族自治区科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托推荐或组织专家参与列举事务。科协受国家机关或者有关部门委托，可以推荐或者组织相关学科专家、学者参加本条列举的科技事务。 -/
inductive ScienceAffair where
  | projectReview | consultation | appraisal | disasterLossAssessment
  | standardDrafting | standardRevision | other
  deriving DecidableEq

def mayRecommendOrOrganize (agencyCommission departmentCommission relevant : Bool)
    (affair : ScienceAffair) : Bool :=
  (agencyCommission || departmentCommission) && relevant && decide (affair ≠ .other)

theorem commissionedStandardsWorkPermitted (agency department : Bool)
    (commission : (agency || department) = true) :
    mayRecommendOrOrganize agency department true .standardDrafting = true ∧
    mayRecommendOrOrganize agency department true .standardRevision = true := by
  simp [mayRecommendOrOrganize, commission]

example : mayRecommendOrOrganize false true true .consultation = true := by decide
example : mayRecommendOrOrganize false false true .appraisal = false := by decide
example : mayRecommendOrOrganize true false false .projectReview = false := by decide
```

</details>

> 第十六条　县级以上科协的建立或者变更，须经同级科协代表大会讨论通过，并依法办理有关手续后，报上一级科协备案。

[第 16 条 · 县级以上科协建立或变更的备案程序 · 查看 Lean 形式化](广西壮族自治区科学技术协会条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上科协建立或变更的备案程序。县级以上科协建立或者变更，应经同级科协代表大会讨论通过并依法办理有关手续后，再报上一级科协备案。 -/
def readyToFileWithUpperAssociation (countyOrAbove establishmentOrChange
    congressApproved proceduresCompleted : Bool) : Bool :=
  countyOrAbove && establishmentOrChange && congressApproved && proceduresCompleted

theorem filingReadinessRequiresProcedures (level change approval completed : Bool)
    (h : readyToFileWithUpperAssociation level change approval completed = true) :
    completed = true := by
  have conditions : ((level = true ∧ change = true) ∧ approval = true) ∧ completed = true := by
    simpa [readyToFileWithUpperAssociation, Bool.and_eq_true] using h
  exact conditions.2

example : readyToFileWithUpperAssociation true true true true = true := by decide
example : readyToFileWithUpperAssociation true true true false = false := by decide
example : readyToFileWithUpperAssociation true true false true = false := by decide
```

</details>

### [广西壮族自治区科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2)

索引公布日 2005-07-29。

> 第十四条　科技馆、博物馆、群众艺术馆、文化馆（站）、图书馆（站）、青少年宫、动物园、植物园、自然保护区等各类公益场所和青少年科技教育基地，应当开展面向社会的科普活动。
> 政府财政投资建设的科普场馆应当常年向公众开放，对青少年实行优惠或者免费开放。
> 科研开发机构、高等院校和企业、科学类社会团体的实验室、科研设施或者陈列室，在不影响科研、教学和生产的前提下有组织地向社会开放，供公众参观学习。

[第 14 条 · 第二款关于政府财政投资建设的科普场馆开放 · 查看 Lean 形式化](广西壮族自治区科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于政府财政投资建设的科普场馆开放。场馆需要常年向公众开放，并对青少年提供优惠或免费开放。 -/
def publiclyFundedVenueOpeningCompliant
    (openYearRound youthDiscount youthFree : Bool) : Bool :=
  openYearRound && (youthDiscount || youthFree)

theorem freeYouthAdmissionAloneInsufficient (youthDiscount : Bool) :
    publiclyFundedVenueOpeningCompliant false youthDiscount true = false := by
  rfl

example : publiclyFundedVenueOpeningCompliant true true false = true := by decide
example : publiclyFundedVenueOpeningCompliant true false true = true := by decide
example : publiclyFundedVenueOpeningCompliant true false false = false := by decide
```

</details>

> 第十六条　任何单位和个人不得非法侵占、破坏科普场馆、设施。
> 由政府财政投资建设的科普场馆、设施不得擅自拆除或者改作商业经营以及其他非科普活动用途。确需拆除的，应当及时在原址重新建设。易址重建的，应当先建后拆或者拆建同时进行。重建的科普场馆、设施的规模和标准不得低于原有的规模和标准。

[第 16 条 · 第二款关于政府财政投资建设的科普场馆、设施确需拆除后易址重建 · 查看 Lean 形式化](广西壮族自治区科学技术普及条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于政府财政投资建设的科普场馆、设施确需拆除后易址重建。先建后拆或拆建同时进行，且重建的规模和标准分别不低于原有水平。以三个命题表示该款的顺序、规模和标准要求。 -/
inductive RelocationOrder where
  | buildFirst
  | concurrent
  | demolishFirst

def relocatedFacilityRebuildingCompliant
    (order : RelocationOrder) (scalePreserved standardPreserved : Prop) : Prop :=
  (order = .buildFirst ∨ order = .concurrent) ∧ scalePreserved ∧ standardPreserved

theorem relocationAfterDemolitionFails (scale standard : Prop) :
    ¬ relocatedFacilityRebuildingCompliant .demolishFirst scale standard := by
  intro h
  rcases h.1 with hOrder | hOrder <;> cases hOrder

example : relocatedFacilityRebuildingCompliant .buildFirst True True :=
  ⟨Or.inl rfl, trivial, trivial⟩
example : relocatedFacilityRebuildingCompliant .concurrent True True :=
  ⟨Or.inr rfl, trivial, trivial⟩
example : ¬ relocatedFacilityRebuildingCompliant .concurrent True False := by
  intro h
  exact h.2.2
```

</details>

### [广西壮族自治区科技创新条例](https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf)

索引公布日 2022-05-13，施行日 2022-07-01。

> 第五十四条　县级以上人民政府应当支持企业与科学技术研究开发机构、高等院校合作建设科技成果转化中试研究基地，建立完善中试研究服务体系，加强科技成果中试、工程化和产业化开发应用，加快科技成果转化为现实生产力。
> 对评估优秀的自治区级科技成果转化中试研究基地，自治区人民政府有关部门给予不低于五十万元的运行经费支持。

[第 54 条 · 自治区级科技成果转化中试研究基地的运行经费支持 · 查看 Lean 形式化](广西壮族自治区科技创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区级科技成果转化中试研究基地的运行经费支持。自治区级基地评估优秀时，自治区人民政府有关部门给予至少五十万元运行经费。金额单位为元。 -/
def pilotBaseFundingMeetsMinimum (regionalBase excellentEvaluation : Bool) (fundingYuan : Nat) : Prop :=
  regionalBase = true → excellentEvaluation = true → 500000 ≤ fundingYuan

theorem excellent_pilot_base_minimum (fundingYuan : Nat) (belowMinimum : fundingYuan < 500000) :
    ¬ pilotBaseFundingMeetsMinimum true true fundingYuan := by
  intro meetsMinimum
  exact Nat.not_le_of_gt belowMinimum (meetsMinimum rfl rfl)

example : pilotBaseFundingMeetsMinimum true true 500000 := by
  unfold pilotBaseFundingMeetsMinimum
  decide

example : ¬ pilotBaseFundingMeetsMinimum true true 499999 := by
  exact excellent_pilot_base_minimum 499999 (by decide)
```

</details>

> 第八十四条　县级以上人民政府科技、财政等部门应当简化科技创新项目申报和过程管理，精简项目申报要求，推行"里程碑式"考核，减少项目实施周期内各类评估、检查、抽查等活动。对同一项目同一年度的监督、检查、绩效评价等结果互通互认。

[第 84 条 · 科技创新项目的监督、检查、绩效评价等结果 · 查看 Lean 形式化](广西壮族自治区科技创新条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技创新项目的监督、检查、绩效评价等结果。同一项目同一年度的相关结果互通互认，项目及年度需同时相同。 -/
def projectResultsRequireMutualRecognition (firstProject secondProject firstYear secondYear : Nat) : Bool :=
  (firstProject == secondProject) && (firstYear == secondYear)

theorem same_project_different_year (project firstYear secondYear : Nat)
    (differentYears : firstYear ≠ secondYear) :
    projectResultsRequireMutualRecognition project project firstYear secondYear = false := by
  simp [projectResultsRequireMutualRecognition, differentYears]

example : projectResultsRequireMutualRecognition 31 31 2026 2026 = true := by decide
example : projectResultsRequireMutualRecognition 31 31 2025 2026 = false := by decide
example : projectResultsRequireMutualRecognition 31 32 2026 2026 = false := by decide
```

</details>

### [广西壮族自治区税收保障条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第二十二条　登记部门办理不动产和车船等权属登记，应当要求申请人提交合法的完税凭证或者减免税证明；未按规定提交的，依法不予办理。

[第 22 条 · 办理不动产及车船等权属登记的税务凭证 · 查看 Lean 形式化](广西壮族自治区税收保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理不动产及车船等权属登记的税务凭证。申请人应提交合法完税凭证或减免税证明，未按规定提交的依法不予办理。 -/
def ownershipTaxDocuments (validTaxReceipt validReliefCertificate : Bool) : Bool :=
  validTaxReceipt || validReliefCertificate

theorem taxDocumentAlternatives (certificate : Bool) :
    ownershipTaxDocuments false certificate = certificate := rfl

example : ownershipTaxDocuments false true = true := rfl
example : ownershipTaxDocuments false false = false := rfl
```

</details>

> 第二十四条　举办商业性演出、比赛、会展、商贸交流等活动的主办单位应当依法代征、代扣代缴税款，并自合同订立之日起十五日内将合同和收入分配方案等涉税信息报送活动举办地的主管税务机关。

[第 24 条 · 商业性活动主办单位报送涉税信息的期限与收件机关 · 查看 Lean 形式化](广西壮族自治区税收保障条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业性活动主办单位报送涉税信息的期限与收件机关。报送合同、收入分配方案等涉税信息应在合同订立之日起十五日内，收件机关为活动举办地的主管税务机关。 -/
def commercialEventReportComplies (elapsedDays : Nat) (correctAuthority : Bool) : Bool :=
  decide (elapsedDays ≤ 15) && correctAuthority

theorem reportingToWrongAuthorityFails (elapsedDays : Nat) :
    commercialEventReportComplies elapsedDays false = false := by
  simp [commercialEventReportComplies]

example : commercialEventReportComplies 15 true = true := by decide
example : commercialEventReportComplies 16 true = false := by decide
```

</details>

### [广西壮族自治区精神卫生条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7)

索引公布日 2024-03-28，施行日 2024-07-01。

> 第十二条　自治区人民政府应当推动全区心理健康服务平台建设，为社会公众提供心理咨询、心理援助等服务。设区的市应当设立二十四小时心理援助热线，心理援助热线号码应当向社会公布。
> 各级人民政府和县级以上人民政府有关部门制定的突发事件应急预案，应当包括心理援助的内容。县级以上人民政府卫生健康部门应当建立突发事件心理危机干预专业队伍，并适时演练，根据需要及时开展心理危机干预工作。

[第 12 条 · 第一款设区市热线 · 查看 Lean 形式化](广西壮族自治区精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款设区市热线。设区的市应设立二十四小时心理援助热线，并将号码向社会公布。 -/
def cityHotline (established : Prop) (dailyHours : Nat) (numberPublic : Prop) : Prop :=
  established ∧ dailyHours = 24 ∧ numberPublic

theorem cityHotline_iff (established numberPublic : Prop) (dailyHours : Nat) :
    cityHotline established dailyHours numberPublic ↔
      (established ∧ numberPublic) ∧ dailyHours = 24 := by
  constructor
  · rintro ⟨existsHotline, allDay, published⟩
    exact ⟨⟨existsHotline, published⟩, allDay⟩
  · rintro ⟨⟨existsHotline, published⟩, allDay⟩
    exact ⟨existsHotline, allDay, published⟩

example : cityHotline True 24 True := by unfold cityHotline; decide
example : ¬ cityHotline True 23 True := by unfold cityHotline; decide
example : ¬ cityHotline True 24 False := by unfold cityHotline; decide
```

</details>

> 第三十七条　县级以上人民政府民政、卫生健康、医疗保障、教育、住房城乡建设、人力资源社会保障等部门应当按照各自职责对符合条件的精神障碍患者提供相应的社会救助。
> 精神障碍患者合法权益受到侵害，符合司法救助条件的，公安机关、人民检察院、人民法院应当依法为其提供司法救助；符合法律援助条件的，法律援助机构应当依法为其提供法律援助。

[第 37 条 · 第二款司法救助和法律援助 · 查看 Lean 形式化](广西壮族自治区精神卫生条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款司法救助和法律援助。精神障碍患者合法权益受侵害时，司法救助和法律援助分别依其条件由对应机关或机构提供。 -/
def judicialReliefDue (rightsInfringed eligible : Prop) : Prop :=
  rightsInfringed ∧ eligible

def legalAidDue (rightsInfringed eligible : Prop) : Prop :=
  rightsInfringed ∧ eligible

theorem bothLegalSupports_iff (rightsInfringed reliefEligible aidEligible : Prop) :
    judicialReliefDue rightsInfringed reliefEligible ∧ legalAidDue rightsInfringed aidEligible ↔
      rightsInfringed ∧ reliefEligible ∧ aidEligible := by
  constructor
  · rintro ⟨⟨infringed, relief⟩, ⟨_, aid⟩⟩
    exact ⟨infringed, relief, aid⟩
  · rintro ⟨infringed, relief, aid⟩
    exact ⟨⟨infringed, relief⟩, ⟨infringed, aid⟩⟩

example : judicialReliefDue True True ∧ ¬ legalAidDue True False := by
  unfold judicialReliefDue legalAidDue
  decide
example : ¬ judicialReliefDue False True ∧ ¬ legalAidDue False True := by
  unfold judicialReliefDue legalAidDue
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国—马来西亚钦州产业园区条例](原文/中国—马来西亚钦州产业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090) | 57 | [42](中国—马来西亚钦州产业园区条例.lean#L11) · [55](中国—马来西亚钦州产业园区条例.lean#L30) |
| [中国（广西）自由贸易试验区条例](原文/中国（广西）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab) | 68 | [22](中国（广西）自由贸易试验区条例.lean#L11) · [23](中国（广西）自由贸易试验区条例.lean#L26) |
| [广西北部湾经济区条例](原文/广西北部湾经济区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac) | 50 | [2](广西北部湾经济区条例.lean#L11) · [25](广西北部湾经济区条例.lean#L33) |
| [广西壮族自治区专利条例](原文/广西壮族自治区专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc) | 36 | [27](广西壮族自治区专利条例.lean#L11) · [28](广西壮族自治区专利条例.lean#L34) |
| [广西壮族自治区个体工商户条例](原文/广西壮族自治区个体工商户条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b) | 20 | [10](广西壮族自治区个体工商户条例.lean#L11) · [14](广西壮族自治区个体工商户条例.lean#L30) |
| [广西壮族自治区中医药条例](原文/广西壮族自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48) | 54 | [11](广西壮族自治区中医药条例.lean#L11) · [39](广西壮族自治区中医药条例.lean#L34) |
| [广西壮族自治区中小企业促进条例](原文/广西壮族自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621) | 53 | [45](广西壮族自治区中小企业促进条例.lean#L11) · [51](广西壮族自治区中小企业促进条例.lean#L30) |
| [广西壮族自治区乡、民族乡、镇人民代表大会工作条例](原文/广西壮族自治区乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c) | 52 | [24](广西壮族自治区乡、民族乡、镇人民代表大会工作条例.lean#L11) · [31](广西壮族自治区乡、民族乡、镇人民代表大会工作条例.lean#L31) |
| [广西壮族自治区产品质量监督管理条例](原文/广西壮族自治区产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44) | 29 | [10](广西壮族自治区产品质量监督管理条例.lean#L11) · [12](广西壮族自治区产品质量监督管理条例.lean#L27) |
| [广西壮族自治区人力资源市场条例](原文/广西壮族自治区人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4) | 55 | [28](广西壮族自治区人力资源市场条例.lean#L11) · [29](广西壮族自治区人力资源市场条例.lean#L28) |
| [广西壮族自治区人口和计划生育条例](原文/广西壮族自治区人口和计划生育条例.md) | [法源](https://www.gxrd.gov.cn/html/art191908.html) | 50 | [27](广西壮族自治区人口和计划生育条例.lean#L14) |
| [广西壮族自治区人民代表大会代表建议、批评和意见工作条例](原文/广西壮族自治区人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582) | 53 | [30](广西壮族自治区人民代表大会代表建议、批评和意见工作条例.lean#L11) · [47](广西壮族自治区人民代表大会代表建议、批评和意见工作条例.lean#L31) |
| [广西壮族自治区人民代表大会代表视察办法](原文/广西壮族自治区人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d) | 19 | [8](广西壮族自治区人民代表大会代表视察办法.lean#L11) · [9](广西壮族自治区人民代表大会代表视察办法.lean#L27) |
| [广西壮族自治区人民代表大会代表议案工作规则](原文/广西壮族自治区人民代表大会代表议案工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2) | 30 | [2](广西壮族自治区人民代表大会代表议案工作规则.lean#L11) · [15](广西壮族自治区人民代表大会代表议案工作规则.lean#L34) |
| [广西壮族自治区人民代表大会常务委员会人事任免办法](原文/广西壮族自治区人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c) | 26 | [14](广西壮族自治区人民代表大会常务委员会人事任免办法.lean#L11) · [21](广西壮族自治区人民代表大会常务委员会人事任免办法.lean#L28) |
| [广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法](原文/广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb) | 14 | [10](广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.lean#L11) · [13](广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.lean#L28) |
| [广西壮族自治区人民代表大会常务委员会议事规则](原文/广西壮族自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014) | 55 | [11](广西壮族自治区人民代表大会常务委员会议事规则.lean#L11) · [30](广西壮族自治区人民代表大会常务委员会议事规则.lean#L37) |
| [广西壮族自治区企业工资集体协商条例](原文/广西壮族自治区企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8) | 58 | [12](广西壮族自治区企业工资集体协商条例.lean#L11) · [19](广西壮族自治区企业工资集体协商条例.lean#L26) |
| [广西壮族自治区企业投资项目承诺制规定](原文/广西壮族自治区企业投资项目承诺制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab) | 18 | [14](广西壮族自治区企业投资项目承诺制规定.lean#L11) · [17](广西壮族自治区企业投资项目承诺制规定.lean#L26) |
| [广西壮族自治区企业民主管理条例](原文/广西壮族自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7) | 57 | [17](广西壮族自治区企业民主管理条例.lean#L11) · [27](广西壮族自治区企业民主管理条例.lean#L32) |
| [广西壮族自治区体育场地管理条例](原文/广西壮族自治区体育场地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56) | 23 | [13](广西壮族自治区体育场地管理条例.lean#L11) · [17](广西壮族自治区体育场地管理条例.lean#L30) |
| [广西壮族自治区体育市场条例](原文/广西壮族自治区体育市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef) | 25 | [7](广西壮族自治区体育市场条例.lean#L11) · [13](广西壮族自治区体育市场条例.lean#L31) |
| [广西壮族自治区促进散装水泥发展和应用条例](原文/广西壮族自治区促进散装水泥发展和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f) | 34 | [29](广西壮族自治区促进散装水泥发展和应用条例.lean#L11) · [30](广西壮族自治区促进散装水泥发展和应用条例.lean#L31) |
| [广西壮族自治区保护公民举报条例](原文/广西壮族自治区保护公民举报条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720) | 15 | [4](广西壮族自治区保护公民举报条例.lean#L11) · [6](广西壮族自治区保护公民举报条例.lean#L36) |
| [广西壮族自治区公安机关警务辅助人员条例](原文/广西壮族自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa) | 46 | [18](广西壮族自治区公安机关警务辅助人员条例.lean#L11) · [20](广西壮族自治区公安机关警务辅助人员条例.lean#L26) |
| [广西壮族自治区六堡茶发展条例](原文/广西壮族自治区六堡茶发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3) | 29 | [6](广西壮族自治区六堡茶发展条例.lean#L11) · [10](广西壮族自治区六堡茶发展条例.lean#L28) |
| [广西壮族自治区养老服务条例](原文/广西壮族自治区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752) | 78 | [35](广西壮族自治区养老服务条例.lean#L11) · [50](广西壮族自治区养老服务条例.lean#L39) |
| [广西壮族自治区农业机械化促进条例](原文/广西壮族自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4) | 33 | [15](广西壮族自治区农业机械化促进条例.lean#L11) · [18](广西壮族自治区农业机械化促进条例.lean#L32) |
| [广西壮族自治区农业机械安全监督管理条例](原文/广西壮族自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5) | 41 | [10](广西壮族自治区农业机械安全监督管理条例.lean#L11) · [12](广西壮族自治区农业机械安全监督管理条例.lean#L38) |
| [广西壮族自治区农业环境保护条例](原文/广西壮族自治区农业环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51) | 30 | [16](广西壮族自治区农业环境保护条例.lean#L11) · [27](广西壮族自治区农业环境保护条例.lean#L29) |
| [广西壮族自治区农作物种子管理条例](原文/广西壮族自治区农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7) | 40 | [23](广西壮族自治区农作物种子管理条例.lean#L11) · [37](广西壮族自治区农作物种子管理条例.lean#L26) |
| [广西壮族自治区农村供水用水条例](原文/广西壮族自治区农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3) | 42 | [29](广西壮族自治区农村供水用水条例.lean#L11) · [32](广西壮族自治区农村供水用水条例.lean#L41) |
| [广西壮族自治区农村公路条例](原文/广西壮族自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314) | 58 | [37](广西壮族自治区农村公路条例.lean#L11) · [40](广西壮族自治区农村公路条例.lean#L31) |
| [广西壮族自治区农村能源建设与管理条例](原文/广西壮族自治区农村能源建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452) | 26 | [13](广西壮族自治区农村能源建设与管理条例.lean#L11) · [18](广西壮族自治区农村能源建设与管理条例.lean#L27) |
| [广西壮族自治区农村集体经济承包合同管理条例](原文/广西壮族自治区农村集体经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28) | 33 | [13](广西壮族自治区农村集体经济承包合同管理条例.lean#L11) · [19](广西壮族自治区农村集体经济承包合同管理条例.lean#L26) |
| [广西壮族自治区农村集体资产管理条例](原文/广西壮族自治区农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b) | 35 | [16](广西壮族自治区农村集体资产管理条例.lean#L11) · [30](广西壮族自治区农村集体资产管理条例.lean#L28) |
| [广西壮族自治区动物防疫条例](原文/广西壮族自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f) | 42 | [6](广西壮族自治区动物防疫条例.lean#L11) · [9](广西壮族自治区动物防疫条例.lean#L29) |
| [广西壮族自治区劳动人事争议调解仲裁条例](原文/广西壮族自治区劳动人事争议调解仲裁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829) | 67 | [8](广西壮族自治区劳动人事争议调解仲裁条例.lean#L11) · [57](广西壮族自治区劳动人事争议调解仲裁条例.lean#L35) |
| [广西壮族自治区北海银滩保护条例](原文/广西壮族自治区北海银滩保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7) | 39 | [16](广西壮族自治区北海银滩保护条例.lean#L11) · [19](广西壮族自治区北海银滩保护条例.lean#L26) |
| [广西壮族自治区反不正当竞争条例](原文/广西壮族自治区反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11) | 39 | [13](广西壮族自治区反不正当竞争条例.lean#L11) · [16](广西壮族自治区反不正当竞争条例.lean#L35) |
| [广西壮族自治区反家庭暴力条例](原文/广西壮族自治区反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4) | 40 | [13](广西壮族自治区反家庭暴力条例.lean#L11) · [29](广西壮族自治区反家庭暴力条例.lean#L31) |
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
| [广西壮族自治区地质环境保护条例](原文/广西壮族自治区地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5) | 25 | [13](广西壮族自治区地质环境保护条例.lean#L11) · [21](广西壮族自治区地质环境保护条例.lean#L31) |
| [广西壮族自治区城市房地产开发经营管理条例](原文/广西壮族自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f) | 43 | [9](广西壮族自治区城市房地产开发经营管理条例.lean#L11) · [25](广西壮族自治区城市房地产开发经营管理条例.lean#L26) |
| [广西壮族自治区外商投资企业工会条例](原文/广西壮族自治区外商投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479) | 36 | [10](广西壮族自治区外商投资企业工会条例.lean#L11) · [14](广西壮族自治区外商投资企业工会条例.lean#L34) |
| [广西壮族自治区多元化解矛盾纠纷条例](原文/广西壮族自治区多元化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9) | 49 | [29](广西壮族自治区多元化解矛盾纠纷条例.lean#L11) · [32](广西壮族自治区多元化解矛盾纠纷条例.lean#L28) |
| [广西壮族自治区大数据发展条例](原文/广西壮族自治区大数据发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab) | 78 | [22](广西壮族自治区大数据发展条例.lean#L11) · [53](广西壮族自治区大数据发展条例.lean#L30) |
| [广西壮族自治区安全生产条例](原文/广西壮族自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c) | 62 | [17](广西壮族自治区安全生产条例.lean#L11) · [55](广西壮族自治区安全生产条例.lean#L33) |
| [广西壮族自治区实施《中华人民共和国义务教育法》办法](原文/广西壮族自治区实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60) | 34 | [4](广西壮族自治区实施《中华人民共和国义务教育法》办法.lean#L11) · [5](广西壮族自治区实施《中华人民共和国义务教育法》办法.lean#L31) |
| [广西壮族自治区实施《中华人民共和国人民防空法》办法](原文/广西壮族自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4) | 44 | [21](广西壮族自治区实施《中华人民共和国人民防空法》办法.lean#L11) · [30](广西壮族自治区实施《中华人民共和国人民防空法》办法.lean#L30) |
| [广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e) | 30 | [12](广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [14](广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L36) |
| [广西壮族自治区实施《中华人民共和国公路法》办法](原文/广西壮族自治区实施《中华人民共和国公路法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372) | 38 | [24](广西壮族自治区实施《中华人民共和国公路法》办法.lean#L11) · [29](广西壮族自治区实施《中华人民共和国公路法》办法.lean#L28) |
| [广西壮族自治区实施《中华人民共和国农业技术推广法》办法](原文/广西壮族自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c) | 26 | [8](广西壮族自治区实施《中华人民共和国农业技术推广法》办法.lean#L11) · [22](广西壮族自治区实施《中华人民共和国农业技术推广法》办法.lean#L40) |
| [广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法](原文/广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7) | 29 | [21](广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11) · [23](广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.lean#L32) |
| [广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法](原文/广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65) | 22 | [10](广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [15](广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L36) |
| [广西壮族自治区实施《中华人民共和国城乡规划法》办法](原文/广西壮族自治区实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166) | 67 | [25](广西壮族自治区实施《中华人民共和国城乡规划法》办法.lean#L11) · [44](广西壮族自治区实施《中华人民共和国城乡规划法》办法.lean#L38) |
| [广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda) | 32 | [9](广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [11](广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L26) |
| [广西壮族自治区实施《中华人民共和国妇女权益保障法》办法](原文/广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061) | 46 | [11](广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.lean#L11) · [36](广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.lean#L27) |
| [广西壮族自治区实施《中华人民共和国工会法》办法](原文/广西壮族自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff) | 38 | [8](广西壮族自治区实施《中华人民共和国工会法》办法.lean#L11) · [13](广西壮族自治区实施《中华人民共和国工会法》办法.lean#L35) |
| [广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a) | 18 | [3](广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [6](广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L31) |
| [广西壮族自治区实施《中华人民共和国招标投标法》办法](原文/广西壮族自治区实施《中华人民共和国招标投标法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5) | 40 | [11](广西壮族自治区实施《中华人民共和国招标投标法》办法.lean#L11) · [18](广西壮族自治区实施《中华人民共和国招标投标法》办法.lean#L37) |
| [广西壮族自治区实施《中华人民共和国教师法》办法](原文/广西壮族自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6) | 36 | [8](广西壮族自治区实施《中华人民共和国教师法》办法.lean#L11) · [22](广西壮族自治区实施《中华人民共和国教师法》办法.lean#L29) |
| [广西壮族自治区实施《中华人民共和国未成年人保护法》办法](原文/广西壮族自治区实施《中华人民共和国未成年人保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c) | 57 | [12](广西壮族自治区实施《中华人民共和国未成年人保护法》办法.lean#L11) · [48](广西壮族自治区实施《中华人民共和国未成年人保护法》办法.lean#L36) |
| [广西壮族自治区实施《中华人民共和国村民委员会组织法》办法](原文/广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f) | 39 | [22](广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [25](广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33) |
| [广西壮族自治区实施《中华人民共和国森林法》办法](原文/广西壮族自治区实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d) | 43 | [9](广西壮族自治区实施《中华人民共和国森林法》办法.lean#L11) · [27](广西壮族自治区实施《中华人民共和国森林法》办法.lean#L33) |
| [广西壮族自治区实施《中华人民共和国残疾人保障法》办法](原文/广西壮族自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf) | 42 | [20](广西壮族自治区实施《中华人民共和国残疾人保障法》办法.lean#L11) · [27](广西壮族自治区实施《中华人民共和国残疾人保障法》办法.lean#L32) |
| [广西壮族自治区实施《中华人民共和国水土保持法》办法](原文/广西壮族自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e) | 18 | [11](广西壮族自治区实施《中华人民共和国水土保持法》办法.lean#L11) · [13](广西壮族自治区实施《中华人民共和国水土保持法》办法.lean#L43) |
| [广西壮族自治区实施《中华人民共和国水法》办法](原文/广西壮族自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90) | 34 | [26](广西壮族自治区实施《中华人民共和国水法》办法.lean#L11) · [28](广西壮族自治区实施《中华人民共和国水法》办法.lean#L28) |
| [广西壮族自治区实施《中华人民共和国消防法》办法](原文/广西壮族自治区实施《中华人民共和国消防法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e) | 68 | [28](广西壮族自治区实施《中华人民共和国消防法》办法.lean#L11) · [66](广西壮族自治区实施《中华人民共和国消防法》办法.lean#L27) |
| [广西壮族自治区实施《中华人民共和国渔业法》办法](原文/广西壮族自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7) | 48 | [24](广西壮族自治区实施《中华人民共和国渔业法》办法.lean#L11) · [40](广西壮族自治区实施《中华人民共和国渔业法》办法.lean#L29) |
| [广西壮族自治区实施《中华人民共和国突发事件应对法》办法](原文/广西壮族自治区实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161) | 54 | [11](广西壮族自治区实施《中华人民共和国突发事件应对法》办法.lean#L11) · [28](广西壮族自治区实施《中华人民共和国突发事件应对法》办法.lean#L36) |
| [广西壮族自治区实施《中华人民共和国红十字会法》办法](原文/广西壮族自治区实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3) | 25 | [20](广西壮族自治区实施《中华人民共和国红十字会法》办法.lean#L11) · [22](广西壮族自治区实施《中华人民共和国红十字会法》办法.lean#L41) |
| [广西壮族自治区实施《中华人民共和国老年人权益保障法》办法](原文/广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137) | 61 | [22](广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.lean#L11) · [40](广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.lean#L36) |
| [广西壮族自治区实施《中华人民共和国节约能源法》办法](原文/广西壮族自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a) | 37 | [10](广西壮族自治区实施《中华人民共和国节约能源法》办法.lean#L11) · [34](广西壮族自治区实施《中华人民共和国节约能源法》办法.lean#L32) |
| [广西壮族自治区实施《中华人民共和国防洪法》办法](原文/广西壮族自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab) | 31 | [13](广西壮族自治区实施《中华人民共和国防洪法》办法.lean#L11) · [29](广西壮族自治区实施《中华人民共和国防洪法》办法.lean#L28) |
| [广西壮族自治区实施《中华人民共和国集会游行示威法》办法](原文/广西壮族自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202) | 29 | [8](广西壮族自治区实施《中华人民共和国集会游行示威法》办法.lean#L11) · [13](广西壮族自治区实施《中华人民共和国集会游行示威法》办法.lean#L27) |
| [广西壮族自治区实施宪法宣誓制度办法](原文/广西壮族自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f) | 11 | [4](广西壮族自治区实施宪法宣誓制度办法.lean#L11) · [10](广西壮族自治区实施宪法宣誓制度办法.lean#L47) |
| [广西壮族自治区巴马盘阳河流域生态环境保护条例](原文/广西壮族自治区巴马盘阳河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3) | 71 | [23](广西壮族自治区巴马盘阳河流域生态环境保护条例.lean#L11) · [26](广西壮族自治区巴马盘阳河流域生态环境保护条例.lean#L28) |
| [广西壮族自治区广播电视管理条例](原文/广西壮族自治区广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64) | 35 | [12](广西壮族自治区广播电视管理条例.lean#L11) · [15](广西壮族自治区广播电视管理条例.lean#L28) |
| [广西壮族自治区建筑市场管理条例](原文/广西壮族自治区建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a) | 42 | [15](广西壮族自治区建筑市场管理条例.lean#L11) · [34](广西壮族自治区建筑市场管理条例.lean#L40) |
| [广西壮族自治区建设工程勘察设计管理条例](原文/广西壮族自治区建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd) | 37 | [8](广西壮族自治区建设工程勘察设计管理条例.lean#L11) · [16](广西壮族自治区建设工程勘察设计管理条例.lean#L26) · [25](广西壮族自治区建设工程勘察设计管理条例.lean#L47) |
| [广西壮族自治区建设工程质量管理条例](原文/广西壮族自治区建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce) | 36 | [4](广西壮族自治区建设工程质量管理条例.lean#L11) · [22](广西壮族自治区建设工程质量管理条例.lean#L29) · [32](广西壮族自治区建设工程质量管理条例.lean#L48) |
| [广西壮族自治区征兵工作条例](原文/广西壮族自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00) | 29 | [23](广西壮族自治区征兵工作条例.lean#L11) · [28](广西壮族自治区征兵工作条例.lean#L27) |
| [广西壮族自治区技术市场管理条例](原文/广西壮族自治区技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3) | 45 | [13](广西壮族自治区技术市场管理条例.lean#L11) · [18](广西壮族自治区技术市场管理条例.lean#L31) · [21](广西壮族自治区技术市场管理条例.lean#L51) |
| [广西壮族自治区抗旱条例](原文/广西壮族自治区抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3) | 30 | [6](广西壮族自治区抗旱条例.lean#L11) · [24](广西壮族自治区抗旱条例.lean#L34) |
| [广西壮族自治区收据管理办法](原文/广西壮族自治区收据管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db) | 32 | [9](广西壮族自治区收据管理办法.lean#L11) · [20](广西壮族自治区收据管理办法.lean#L29) |
| [广西壮族自治区政府非税收入管理条例](原文/广西壮族自治区政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838) | 30 | [18](广西壮族自治区政府非税收入管理条例.lean#L11) · [26](广西壮族自治区政府非税收入管理条例.lean#L30) |
| [广西壮族自治区文明行为促进条例](原文/广西壮族自治区文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2) | 74 | [67](广西壮族自治区文明行为促进条例.lean#L11) · [72](广西壮族自治区文明行为促进条例.lean#L30) |
| [广西壮族自治区文物保护条例](原文/广西壮族自治区文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605) | 43 | [23](广西壮族自治区文物保护条例.lean#L11) · [26](广西壮族自治区文物保护条例.lean#L28) |
| [广西壮族自治区新型墙体材料促进条例](原文/广西壮族自治区新型墙体材料促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718) | 29 | [12](广西壮族自治区新型墙体材料促进条例.lean#L11) · [21](广西壮族自治区新型墙体材料促进条例.lean#L27) |
| [广西壮族自治区旅游条例](原文/广西壮族自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4) | 62 | [10](广西壮族自治区旅游条例.lean#L11) · [41](广西壮族自治区旅游条例.lean#L30) |
| [广西壮族自治区无居民海岛保护条例](原文/广西壮族自治区无居民海岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61) | 40 | [8](广西壮族自治区无居民海岛保护条例.lean#L11) · [14](广西壮族自治区无居民海岛保护条例.lean#L30) |
| [广西壮族自治区矿产资源管理条例](原文/广西壮族自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab) | 47 | [16](广西壮族自治区矿产资源管理条例.lean#L11) · [26](广西壮族自治区矿产资源管理条例.lean#L41) · [28](广西壮族自治区矿产资源管理条例.lean#L72) |
| [广西壮族自治区社会保障卡居民服务一卡通条例](原文/广西壮族自治区社会保障卡居民服务一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf) | 24 | [8](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L11) · [17](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L31) · [23](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L49) |
| [广西壮族自治区社会治安综合治理条例](原文/广西壮族自治区社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443) | 43 | [28](广西壮族自治区社会治安综合治理条例.lean#L11) · [37](广西壮族自治区社会治安综合治理条例.lean#L33) |
| [广西壮族自治区社会科学普及条例](原文/广西壮族自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c) | 40 | [26](广西壮族自治区社会科学普及条例.lean#L11) · [30](广西壮族自治区社会科学普及条例.lean#L27) · [35](广西壮族自治区社会科学普及条例.lean#L43) |
| [广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定](原文/广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89) | 30 | [3](广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.lean#L11) · [19](广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.lean#L27) |
| [广西壮族自治区禁毒条例](原文/广西壮族自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030) | 72 | [19](广西壮族自治区禁毒条例.lean#L11) · [20](广西壮族自治区禁毒条例.lean#L28) |
| [广西壮族自治区私营企业条例](原文/广西壮族自治区私营企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288) | 28 | [12](广西壮族自治区私营企业条例.lean#L11) · [18](广西壮族自治区私营企业条例.lean#L33) |
| [广西壮族自治区科学技术协会条例](原文/广西壮族自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a) | 22 | [11](广西壮族自治区科学技术协会条例.lean#L11) · [16](广西壮族自治区科学技术协会条例.lean#L35) |
| [广西壮族自治区科学技术普及条例](原文/广西壮族自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2) | 26 | [14](广西壮族自治区科学技术普及条例.lean#L11) · [16](广西壮族自治区科学技术普及条例.lean#L30) |
| [广西壮族自治区科技创新条例](原文/广西壮族自治区科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf) | 90 | [54](广西壮族自治区科技创新条例.lean#L11) · [84](广西壮族自治区科技创新条例.lean#L32) |
| [广西壮族自治区税收保障条例](原文/广西壮族自治区税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660) | 41 | [22](广西壮族自治区税收保障条例.lean#L11) · [24](广西壮族自治区税收保障条例.lean#L25) |
| [广西壮族自治区精神卫生条例](原文/广西壮族自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7) | 46 | [12](广西壮族自治区精神卫生条例.lean#L11) · [37](广西壮族自治区精神卫生条例.lean#L33) |
| [广西壮族自治区乡村清洁条例](原文/广西壮族自治区乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3) | 45 | [第 4 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 禁止](行为规范001.lean#L39) · [第 17 条 · 禁止行为](条文补录001.lean#L14) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L55) · [第 26 条 · 义务](行为规范001.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L63) · [第 31 条 · 义务](行为规范001.lean#L67) · [第 33 条 · 义务](行为规范001.lean#L71) · [第 34 条 · 义务](行为规范001.lean#L75) · [第 35 条 · 义务](行为规范001.lean#L79) · [第 36 条 · 义务](行为规范001.lean#L83) · [第 37 条 · 义务](行为规范001.lean#L87) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L33) · [第 41 条 · 罚款区间](条文补录001.lean#L53) |
| [广西壮族自治区人民代表大会议事规则](原文/广西壮族自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791) | 72 | [第 7 条 · 比例下限](条文补录101.lean#L13) · [第 15 条 · 过半数](条文补录101.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 条件义务](条文补录401.lean#L15) · [第 54 条 · 条件义务](条文补录401.lean#L28) · [第 60 条 · 条件义务](条文补录401.lean#L41) · [第 61 条 · 义务](行为规范001.lean#L20) · [第 62 条 · 义务](行为规范001.lean#L24) · [第 66 条 · 过半数](条文补录101.lean#L41) |
| [广西壮族自治区平陆运河保护与管理条例](原文/广西壮族自治区平陆运河保护与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2) | 32 | [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 义务](行为规范001.lean#L102) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 条件禁止](条文补录401.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L106) · [第 19 条 · 义务](行为规范001.lean#L110) · [第 20 条 · 义务](行为规范001.lean#L114) · [第 24 条 · 义务](行为规范001.lean#L118) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L66) · [第 32 条 · 施行日](条文补录001.lean#L81) |
| [广西壮族自治区水污染防治条例](原文/广西壮族自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699) | 88 | [第 8 条 · 义务](行为规范001.lean#L125) · [第 9 条 · 义务](行为规范001.lean#L129) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 条件禁止](条文补录401.lean#L80) · [第 18 条 · 数量下限](条文补录101.lean#L55) · [第 19 条 · 义务](行为规范001.lean#L133) · [第 22 条 · 义务](行为规范001.lean#L137) · [第 24 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 义务](行为规范001.lean#L141) · [第 30 条 · 义务](行为规范001.lean#L145) · [第 31 条 · 义务](行为规范001.lean#L149) · [第 35 条 · 义务](行为规范001.lean#L153) · [第 37 条 · 义务](行为规范001.lean#L157) · [第 39 条 · 义务](行为规范001.lean#L161) · [第 41 条 · 义务](行为规范001.lean#L165) · [第 42 条 · 义务](行为规范001.lean#L169) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 48 条 · 义务](行为规范001.lean#L173) · [第 49 条 · 义务](行为规范001.lean#L177) · [第 50 条 · 义务](行为规范001.lean#L181) · [第 52 条 · 义务](行为规范001.lean#L185) · [第 53 条 · 禁止](行为规范001.lean#L189) · [第 54 条 · 义务](行为规范001.lean#L193) · [第 57 条 · 分句条件义务](条文补录601.lean#L66) · [第 63 条 · 义务](行为规范001.lean#L197) · [第 66 条 · 分句条件义务](条文补录601.lean#L79) · [第 69 条 · 义务](行为规范001.lean#L201) · [第 70 条 · 义务](行为规范001.lean#L205) · [第 71 条 · 条件义务](条文补录401.lean#L93) · [第 73 条 · 罚款区间](条文补录001.lean#L94) · [第 74 条 · 罚款区间](条文补录001.lean#L107) · [第 75 条 · 罚款区间](条文补录001.lean#L120) · [第 76 条 · 罚款区间](条文补录001.lean#L133) · [第 77 条 · 罚款区间](条文补录001.lean#L146) · [第 78 条 · 罚款区间](条文补录001.lean#L162) · [第 79 条 · 罚款区间](数值规则.lean#L37) · [第 80 条 · 罚款区间](条文补录001.lean#L178) · [第 81 条 · 罚款区间](条文补录001.lean#L191) · [第 82 条 · 罚款区间](条文补录001.lean#L204) · [第 83 条 · 罚款区间](条文补录001.lean#L217) · [第 84 条 · 罚款区间](条文补录001.lean#L230) · [第 86 条 · 任一情形](条文补录001.lean#L243) |
| [广西壮族自治区生态文明建设促进条例](原文/广西壮族自治区生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705) | 70 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 14 条 · 义务](行为规范001.lean#L220) · [第 15 条 · 义务](行为规范001.lean#L224) · [第 16 条 · 义务](行为规范001.lean#L228) · [第 17 条 · 义务](行为规范001.lean#L232) · [第 18 条 · 义务](行为规范001.lean#L236) · [第 19 条 · 义务](行为规范001.lean#L240) · [第 20 条 · 义务](行为规范001.lean#L244) · [第 21 条 · 义务](行为规范001.lean#L248) · [第 22 条 · 义务](行为规范001.lean#L252) · [第 25 条 · 义务](行为规范001.lean#L256) · [第 26 条 · 义务](行为规范001.lean#L260) · [第 28 条 · 义务](行为规范001.lean#L264) · [第 29 条 · 义务](行为规范001.lean#L268) · [第 30 条 · 义务](行为规范001.lean#L272) · [第 32 条 · 义务](行为规范001.lean#L276) · [第 34 条 · 义务](行为规范001.lean#L280) · [第 35 条 · 义务](行为规范001.lean#L284) · [第 37 条 · 两项禁止](条文补录601.lean#L92) · [第 38 条 · 义务](行为规范001.lean#L288) · [第 39 条 · 义务](行为规范001.lean#L292) · [第 40 条 · 义务](行为规范001.lean#L296) · [第 42 条 · 义务](行为规范001.lean#L300) · [第 43 条 · 义务](行为规范001.lean#L304) · [第 44 条 · 义务](行为规范001.lean#L308) · [第 47 条 · 义务](行为规范001.lean#L312) · [第 48 条 · 义务](行为规范001.lean#L316) · [第 49 条 · 义务](行为规范001.lean#L320) · [第 52 条 · 义务](行为规范001.lean#L324) · [第 54 条 · 义务](行为规范001.lean#L328) · [第 55 条 · 义务](行为规范001.lean#L332) · [第 56 条 · 义务](行为规范001.lean#L336) · [第 57 条 · 义务](行为规范001.lean#L340) · [第 58 条 · 义务](行为规范001.lean#L344) · [第 59 条 · 义务](行为规范001.lean#L348) · [第 60 条 · 义务](行为规范001.lean#L352) · [第 61 条 · 义务](行为规范001.lean#L356) · [第 67 条 · 罚款区间](数值规则.lean#L50) · [第 68 条 · 罚款区间](条文补录001.lean#L266) · [第 70 条 · 施行日](条文补录001.lean#L281) |
| [广西壮族自治区立法条例](原文/广西壮族自治区立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8) | 93 | [第 28 条 · 过半数](条文补录101.lean#L66) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 41 条 · 数量下限](条文补录101.lean#L79) · [第 48 条 · 过半数](条文补录101.lean#L90) · [第 55 条 · 过半数](条文补录101.lean#L105) · [第 59 条 · 阶段义务](条文补录501.lean#L15) · [第 64 条 · 过半数](条文补录101.lean#L119) · [第 70 条 · 过半数](条文补录101.lean#L134) · [第 72 条 · 日数余量](条文补录001.lean#L294) · [第 74 条 · 期限余量](数值规则.lean#L63) · [第 75 条 · 日数余量](条文补录001.lean#L307) · [第 82 条 · 条件义务](条文补录401.lean#L119) · [第 85 条 · 条件义务](条文补录401.lean#L132) |
| [广西壮族自治区粮食安全保障条例](原文/广西壮族自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6) | 38 | [第 3 条 · 义务](行为规范001.lean#L363) · [第 7 条 · 义务](行为规范001.lean#L367) · [第 10 条 · 义务](行为规范001.lean#L371) · [第 11 条 · 义务](行为规范001.lean#L375) · [第 12 条 · 义务](行为规范001.lean#L379) · [第 13 条 · 义务](行为规范001.lean#L383) · [第 14 条 · 义务](行为规范001.lean#L387) · [第 15 条 · 义务](行为规范001.lean#L391) · [第 16 条 · 义务](行为规范001.lean#L395) · [第 20 条 · 义务](行为规范001.lean#L399) · [第 26 条 · 义务](行为规范001.lean#L403) · [第 27 条 · 期限余量](数值规则.lean#L76) · [第 28 条 · 义务](行为规范001.lean#L407) · [第 30 条 · 义务](行为规范001.lean#L411) · [第 32 条 · 义务](行为规范001.lean#L415) · [第 36 条 · 罚款区间](条文补录001.lean#L321) · [第 37 条 · 罚款区间](条文补录001.lean#L334) · [第 38 条 · 施行日](条文补录001.lean#L347) |
| [广西壮族自治区食品安全条例](原文/广西壮族自治区食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff) | 87 | [第 6 条 · 义务](行为规范001.lean#L422) · [第 9 条 · 义务](行为规范001.lean#L426) · [第 10 条 · 义务](行为规范001.lean#L430) · [第 11 条 · 义务](行为规范001.lean#L434) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 义务](行为规范001.lean#L438) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 23 条 · 分项义务](条文补录301.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L442) · [第 25 条 · 分项义务](条文补录301.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L446) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 义务](行为规范001.lean#L450) · [第 30 条 · 条件义务](条文补录401.lean#L158) · [第 31 条 · 分项义务](条文补录301.lean#L71) · [第 32 条 · 分项义务](条文补录301.lean#L90) · [第 33 条 · 分项义务](条文补录301.lean#L107) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 35 条 · 分项义务](条文补录301.lean#L127) · [第 36 条 · 分项义务](条文补录301.lean#L147) · [第 37 条 · 义务](行为规范001.lean#L454) · [第 39 条 · 义务](行为规范001.lean#L458) · [第 40 条 · 义务](行为规范001.lean#L462) · [第 41 条 · 条件义务](条文补录401.lean#L171) · [第 43 条 · 期限余量](数值规则.lean#L92) · [第 44 条 · 义务](行为规范001.lean#L466) · [第 45 条 · 分项义务](条文补录301.lean#L167) · [第 46 条 · 分项义务](条文补录301.lean#L186) · [第 47 条 · 禁止](行为规范001.lean#L470) · [第 50 条 · 分项义务](条文补录301.lean#L208) · [第 53 条 · 义务](行为规范001.lean#L474) · [第 57 条 · 义务](行为规范001.lean#L478) · [第 60 条 · 列举情形之一](条文补录301.lean#L231) · [第 65 条 · 工作日数余量](条文补录001.lean#L360) · [第 67 条 · 罚款区间](条文补录001.lean#L375) · [第 68 条 · 罚款区间](条文补录001.lean#L393) · [第 69 条 · 罚款区间](条文补录001.lean#L415) · [第 70 条 · 罚款区间](条文补录001.lean#L430) · [第 71 条 · 罚款上限](条文补录101.lean#L147) · [第 72 条 · 罚款区间](条文补录001.lean#L444) · [第 73 条 · 罚款区间](条文补录001.lean#L457) · [第 74 条 · 罚款区间](条文补录001.lean#L471) · [第 75 条 · 罚款区间](条文补录001.lean#L489) · [第 76 条 · 罚款区间](条文补录001.lean#L503) · [第 77 条 · 罚款区间](条文补录001.lean#L518) · [第 78 条 · 罚款区间](条文补录001.lean#L531) · [第 79 条 · 罚款区间](条文补录001.lean#L548) · [第 80 条 · 罚款区间](条文补录001.lean#L563) · [第 81 条 · 罚款区间](条文补录001.lean#L576) · [第 82 条 · 罚款区间](条文补录001.lean#L590) · [第 83 条 · 罚款区间](条文补录001.lean#L603) |
| [广西壮族自治区饮用水水源保护条例](原文/广西壮族自治区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L252) · [第 8 条 · 义务](行为规范001.lean#L485) · [第 9 条 · 义务](行为规范001.lean#L489) · [第 11 条 · 义务](行为规范001.lean#L493) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 20 条 · 义务](行为规范001.lean#L497) · [第 25 条 · 分项禁止](条文补录301.lean#L268) · [第 26 条 · 禁止行为](条文补录001.lean#L616) · [第 27 条 · 禁止行为](条文补录001.lean#L634) · [第 28 条 · 禁止行为](条文补录001.lean#L650) · [第 29 条 · 禁止行为](条文补录001.lean#L665) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 32 条 · 义务](行为规范001.lean#L501) · [第 33 条 · 义务](行为规范001.lean#L505) · [第 35 条 · 义务](行为规范001.lean#L509) · [第 36 条 · 义务](行为规范001.lean#L513) · [第 37 条 · 义务](行为规范001.lean#L517) · [第 38 条 · 义务](行为规范001.lean#L521) · [第 40 条 · 义务](行为规范001.lean#L525) · [第 41 条 · 义务](行为规范001.lean#L529) · [第 42 条 · 义务](行为规范001.lean#L533) · [第 43 条 · 并列义务](条文补录401.lean#L197) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 45 条 · 义务](行为规范001.lean#L537) · [第 47 条 · 义务与禁止](条文补录601.lean#L183) · [第 48 条 · 义务](行为规范001.lean#L541) · [第 49 条 · 条件义务](条文补录401.lean#L210) · [第 52 条 · 罚款区间](条文补录001.lean#L688) · [第 53 条 · 罚款区间](条文补录001.lean#L701) · [第 54 条 · 任一情形](条文补录001.lean#L714) · [第 55 条 · 任一情形](条文补录001.lean#L731) · [第 57 条 · 罚款区间](数值规则.lean#L107) · [第 61 条 · 施行日](条文补录001.lean#L746) |
| [广西壮族自治区乡村振兴促进条例](原文/广西壮族自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3) | 87 | — |
| [广西壮族自治区乡村规划建设管理条例](原文/广西壮族自治区乡村规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb) | 66 | — |
| [广西壮族自治区优化营商环境条例](原文/广西壮族自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e) | 76 | — |
| [广西壮族自治区促进科技成果转化条例](原文/广西壮族自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165698f05780714) | 待核 | — |
| [广西壮族自治区南宁青秀山保护条例](原文/广西壮族自治区南宁青秀山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14748b06084) | 待核 | — |
| [广西壮族自治区各级人民代表大会选举实施细则](原文/广西壮族自治区各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad) | 57 | — |
| [广西壮族自治区土壤污染防治条例](原文/广西壮族自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792) | 65 | — |
| [广西壮族自治区城市管理综合执法条例](原文/广西壮族自治区城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078) | 47 | — |
| [广西壮族自治区大气污染防治条例](原文/广西壮族自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c131aeb02d51) | 待核 | — |
| [广西壮族自治区少数民族语言文字工作条例](原文/广西壮族自治区少数民族语言文字工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e93030390818) | 待核 | — |
| [广西壮族自治区开发区条例](原文/广西壮族自治区开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6) | 58 | — |
| [广西壮族自治区志愿服务条例](原文/广西壮族自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7) | 50 | — |
| [广西壮族自治区扶贫开发条例](原文/广西壮族自治区扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03) | 65 | — |
| [广西壮族自治区投资促进条例](原文/广西壮族自治区投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751) | 51 | — |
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
| [广西壮族自治区社会信用条例](原文/广西壮族自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6) | 74 | — |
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
