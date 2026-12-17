# 广西壮族自治区地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 214 件**　共归档 214 件，其中 8 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 8,947 / 8,947 个可计条号，其中 8,742 条涉及具体规则，另有 205 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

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

### [广西壮族自治区乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3)

索引公布日 2022-03-24，施行日 2022-05-01。

> 第七十七条　国土空间规划确定为工业、商业、旅游等经营性用途，且已依法办理土地所有权登记的集体经营性建设用地，土地所有权人可以通过出让、出租等方式交由单位或者个人在一定年限内有偿使用。

[第 77 条 · 第七十七条 · 查看 Lean 形式化](广西壮族自治区乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七十七条。建模集体经营性建设用地在规划确定为经营性用途且依法登记时，由所有权人交由单位或者个人定期有偿使用的许可 -/
def art77UseAllowed (collectiveCommercialLand plannedCommercialUse registeredOwnerTitle
    grantedByOwner unitOrIndividual fixedTerm paidUse : Bool) : Bool :=
  collectiveCommercialLand && plannedCommercialUse && registeredOwnerTitle &&
    grantedByOwner && unitOrIndividual && fixedTerm && paidUse

theorem art77_registration_required (land planned owner user term paid : Bool) :
    art77UseAllowed land planned false owner user term paid = false := by
  simp [art77UseAllowed]

example : art77UseAllowed true true true true true true true = true := by decide
example : art77UseAllowed true true true true true true false = false := by decide
```

</details>

> 第八十一条　各级人民政府应当按照国家和自治区有关规定，实行乡村振兴促进工作年度报告制度。
> 县级以上人民政府应当向上级人民政府和本级人民代表大会或者其常务委员会报告乡村振兴促进情况，并接受监督。
> 乡镇人民政府应当向上级人民政府和本级人民代表大会报告乡村振兴促进情况，并接受监督。

[第 81 条 · 第八十一条第二、三款 · 查看 Lean 形式化](广西壮族自治区乡村振兴促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八十一条第二、三款。县级以上政府向上级政府和本级人大或其常委会报告，乡镇政府向上级政府和本级人大报告 -/
def art81ReportRecipients (atLeastCounty upperGovernment ownCongress
    ownStandingCommittee : Bool) : Bool :=
  upperGovernment && (ownCongress || (atLeastCounty && ownStandingCommittee))

theorem art81_standing_committee_route (atLeastCounty upperGovernment : Bool) :
    art81ReportRecipients atLeastCounty upperGovernment false true =
      (upperGovernment && atLeastCounty) := by
  simp [art81ReportRecipients]

example : art81ReportRecipients true true false true = true := by decide
example : art81ReportRecipients false true false true = false := by decide
example : art81ReportRecipients false true true false = true := by decide
```

</details>

### [广西壮族自治区乡村规划建设管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb)

索引公布日 2018-11-28，施行日 2019-05-01。

> 第十八条　乡村规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
> 组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由。

[第 18 条 · 报送审批前公告期限 · 查看 Lean 形式化](广西壮族自治区乡村规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报送审批前公告期限。报送审批前规划草案公告不得少于三十日。 -/
def meetsNoticeDuration (days : Nat) : Prop := 30 ≤ days

theorem notice_twenty_nine_insufficient : ¬ meetsNoticeDuration 29 := by
  unfold meetsNoticeDuration
  decide

example : meetsNoticeDuration 30 := by unfold meetsNoticeDuration; decide
example : ¬ meetsNoticeDuration 28 := by unfold meetsNoticeDuration; decide
```

</details>

> 第二十八条　乡村建设规划许可证由自治区人民政府城乡规划主管部门统一印制。
> 乡村建设规划许可证不得擅自更改。在实施过程中确需变更的，应当经原发证机关核准。
> 乡村建设规划许可期限为二年，期满未进行建设的，可以申请办理延期手续，经批准可以延期一次，延长期限最长不超过二年。

[第 28 条 · 第三款延期限制 · 查看 Lean 形式化](广西壮族自治区乡村规划建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款延期限制。期满未建设的可申请，经批准可延期一次，最长二年。 -/
def meetsExtensionConditions (expired unbuilt approved : Bool)
    (priorExtensions years : Nat) : Prop :=
  expired = true ∧ unbuilt = true ∧ approved = true ∧
    priorExtensions = 0 ∧ years ≤ 2

theorem prior_extension_bars_renewal (expired unbuilt approved : Bool) (years : Nat) :
    ¬ meetsExtensionConditions expired unbuilt approved 1 years := by
  intro conditions
  exact (by decide : ¬ (1 : Nat) = 0) conditions.2.2.2.1

example : meetsExtensionConditions true true true 0 2 := by
  unfold meetsExtensionConditions
  decide

example : ¬ meetsExtensionConditions true true true 0 3 := by
  unfold meetsExtensionConditions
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

> 第一条　为了推动实现适度生育水平，维护公民的合法权益，促进人口长期均衡发展，实现人口与经济、社会、资源、环境协调可持续发展，根据《中华人民共和国人口与计划生育法》，结合本自治区实际，制定本条例。

[第 1 条 · 并列立法目的与制定依据 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列立法目的与制定依据。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_1 : Rule :=
  ⟨"推动实现适度生育水平", "维护公民的合法权益", ["促进人口长期均衡发展", "实现人口与经济、社会、资源、环境协调可持续发展"], (some "根据《中华人民共和国人口与计划生育法》"), (some "结合本自治区实际")⟩
theorem rule_544c1fc12115_1 (e : Evidence) :
    review check_544c1fc12115_1 e = .allSupported ↔ aligned check_544c1fc12115_1 e :=
  allSupported_iff check_544c1fc12115_1 e
example : tests check_544c1fc12115_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl
```

</details>

> 第二条　本条例适用于本自治区行政区域内的国家机关、社会团体、企业事业单位、其他组织以及户籍或者居住在本自治区行政区域内的公民。

[第 2 条 · 直接适用与事项核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的直接适用与事项核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_2 : Rule :=
  ⟨some "本自治区行政区域内", "的国家机关、社会团体、企业事业单位、其他组织以及户籍或者居住在本自治区行政区域内的公民", .direct, "本条例", false⟩
theorem rule_544c1fc12115_2 (e : Evidence) :
    review check_544c1fc12115_2 e = expected check_544c1fc12115_2 ↔ applies check_544c1fc12115_2 e :=
  conclusion_iff check_544c1fc12115_2 e
example : tests check_544c1fc12115_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl
```

</details>

> 第三条　开展人口和计划生育工作，应当采取综合措施，依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，……

[第 3 条 · 明示途径核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的明示途径核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_3 : Rule := ⟨"开展人口和计划生育工作，", .means, "采取", "综合措施", "依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度"⟩
theorem rule_544c1fc12115_3 (e : Evidence) :
    review check_544c1fc12115_3 e = .met ↔ fulfilled check_544c1fc12115_3 e :=
  met_iff check_544c1fc12115_3 e
example : tests check_544c1fc12115_3 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl
```

</details>

> 第四条　各级人民政府领导本行政区域内的人口和计划生育工作，负责组织本条例的实施。

[第 4 条 · 指定主体实际经办的核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的指定主体实际经办的核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的人口和计划生育工作，负责组织本条例的实施", .routine⟩
theorem rule_544c1fc12115_4 (e : Evidence) :
    completed check_544c1fc12115_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_544c1fc12115_4.scope = .yes ∧
    e.identity check_544c1fc12115_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_544c1fc12115_4.office check_544c1fc12115_4.task = .yes ∧
    e.recorded check_544c1fc12115_4.office check_544c1fc12115_4.task = .yes ∧ routeCheck check_544c1fc12115_4.route e = .yes :=
  completed_iff check_544c1fc12115_4 e
example : tests check_544c1fc12115_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl
```

</details>

> 第五条　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。……

[第 5 条 · 直接负责事项 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的直接负责事项。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_544c1fc12115_5 (x : Record) :
    assess check_544c1fc12115_5 x = .missing ↔
      x.inScope check_544c1fc12115_5.office check_544c1fc12115_5.matter = .yes ∧
      allocation check_544c1fc12115_5 x = .yes ∧ x.performed check_544c1fc12115_5.office check_544c1fc12115_5.matter = .no :=
  missing_iff _ _
example : tests check_544c1fc12115_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl
```

</details>

> 第六条　各级人民政府及其工作人员在开展人口和计划生育工作中应当严格依法行政，文明执法，不得侵犯公民的合法权益。……

[第 6 条 · 对应履行行为与禁止行为 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的对应履行行为与禁止行为。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_6 : Rule :=
  ⟨"各级人民政府及其工作人员在开展人口和计划生育工作中", "严格依法行政，文明执法", "侵犯公民的合法权益"⟩
theorem rule_544c1fc12115_6 (e : Evidence) :
    (review check_544c1fc12115_6 e = .bothMet ↔
      e.scope check_544c1fc12115_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_544c1fc12115_6.required = .yes ∧ e.occurred check_544c1fc12115_6.forbidden = .no) ∧
    (review check_544c1fc12115_6 e = .bothFailed ↔
      e.scope check_544c1fc12115_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_544c1fc12115_6.required = .no ∧ e.occurred check_544c1fc12115_6.forbidden = .yes) :=
  outcomes check_544c1fc12115_6 e
example : tests check_544c1fc12115_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl
```

</details>

> 第七条　县级以上人民政府卫生健康、教育、科技、民政、文化和旅游、广播电视等部门应当组织开展人口和计划生育宣传教育。……

[第 7 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_7 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、教育、科技、民政、文化和旅游、广播电视等部门", "组织开展人口和计划生育宣传教育", false⟩
theorem rule_544c1fc12115_7 (xs : List Entry) :
    review check_544c1fc12115_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_7 x :=
  witness _ _
example : tests check_544c1fc12115_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第八条　县级以上人民政府应当根据国家以及上一级人民政府人口发展规划，结合当地实际，编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划。

[第 8 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L199)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_8 : Rule := ⟨.countyUp, "县级以上人民政府", "根据国家以及上一级人民政府人口发展规划，结合当地实际，编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划", false⟩
theorem rule_544c1fc12115_8 (xs : List Entry) :
    review check_544c1fc12115_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_8 x :=
  witness _ _
example : tests check_544c1fc12115_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第九条　县级以上人民政府应当根据人口发展规划，制定人口与计划生育实施方案并组织实施。……

[第 9 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L215)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_9 : Rule := ⟨.countyUp, "县级以上人民政府", "根据人口发展规划，制定人口与计划生育实施方案并组织实施", false⟩
theorem rule_544c1fc12115_9 (xs : List Entry) :
    review check_544c1fc12115_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_9 x :=
  witness _ _
example : tests check_544c1fc12115_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第十条　县级以上人民政府应当根据本行政区域经济社会发展状况，将人口和计划生育经费纳入本级预算，保障人口和计划生育工作必要经费，并逐步提高总体投入水平。

[第 10 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L231)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_10 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本行政区域经济社会发展状况，将人口和计划生育经费纳入本级预算，保障人口和计划生育工作必要经费，并逐步提高总体投入水平", false⟩
theorem rule_544c1fc12115_10 (xs : List Entry) :
    review check_544c1fc12115_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_10 x :=
  witness _ _
example : tests check_544c1fc12115_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第十一条　乡镇人民政府、街道办事处应当明确承担人口和计划生育工作的机构和人员。……

[第 11 条 · 乡镇和街道职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的乡镇和街道职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确承担人口和计划生育工作的机构和人员", false⟩
theorem rule_544c1fc12115_11 (xs : List Entry) :
    review check_544c1fc12115_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_11 x :=
  witness _ _
example : tests check_544c1fc12115_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第十二条　各级人民政府实行目标管理责任制，……

[第 12 条 · 制度运行与推行核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的制度运行与推行核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_12 : Rule :=
  ⟨"各级人民政府", .stated, "", .operate, none, "目标管理责任制"⟩
theorem rule_544c1fc12115_12 (e : Evidence) :
    review check_544c1fc12115_12 e = .matched ↔ confirmed check_544c1fc12115_12 e :=
  matched_iff check_544c1fc12115_12 e
example : tests check_544c1fc12115_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl
```

</details>

> 第十三条　县级以上人民政府应当建立健全覆盖全人群、全生命周期的人口监测体系和人口预测预警制度，密切监测生育形势和人口变动趋势。……

[第 13 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L281)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_13 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全覆盖全人群、全生命周期的人口监测体系和人口预测预警制度，密切监测生育形势和人口变动趋势", false⟩
theorem rule_544c1fc12115_13 (xs : List Entry) :
    review check_544c1fc12115_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_13 x :=
  witness _ _
example : tests check_544c1fc12115_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第十四条　提倡适龄婚育、优生优育。……

[第 14 条 · 单项政策用词核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L297)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的单项政策用词核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_14 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_544c1fc12115_14 (e : Evidence) (t : Term) :
    review check_544c1fc12115_14 e t = .stated ↔
    e.applies check_544c1fc12115_14 = .yes ∧ e.matchesTopic check_544c1fc12115_14 = .yes ∧
    (t = check_544c1fc12115_14.main ∨ check_544c1fc12115_14.paired = some t) :=
  stated_iff check_544c1fc12115_14 e t
example : tests check_544c1fc12115_14 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl
```

</details>

> 第十五条　已生育三个子女的夫妻，有下列情形之一的，可以按照下列规定再生育：（一）有子女死亡或者经依法鉴定为三级以上残疾的，可以等额再生育；（二）夫妻双方户籍和居住地均在边境县（市、区）的，可以再生育一胎子女；（三）法律、法规规定可以再生育的其他情形。……

[第 15 条 · 择一事由和适用性核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L319)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的择一事由和适用性核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_15 : Rule :=
  ⟨"已生育三个子女的夫妻，有下列情形之一的，可以按照下列规定再生育：", .trigger, "有子女死亡或者经依法鉴定为三级以上残疾的，可以等额再生育", "夫妻双方户籍和居住地均在边境县（市、区）的，可以再生育一胎子女", ["法律、法规规定可以再生育的其他情形"]⟩
theorem rule_544c1fc12115_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_544c1fc12115_15 s xs = hit check_544c1fc12115_15.mode ↔
      s = .yes ∧ xs.length = count check_544c1fc12115_15 ∧ witness check_544c1fc12115_15.mode ∈ xs :=
  hit_iff check_544c1fc12115_15 s xs
example : tests check_544c1fc12115_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl
```

</details>

> 第十六条　……县级以上人民政府有关部门应当加强协作，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项联办。

[第 16 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L338)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_16 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强协作，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项联办", false⟩
theorem rule_544c1fc12115_16 (xs : List Entry) :
    review check_544c1fc12115_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_16 x :=
  witness _ _
example : tests check_544c1fc12115_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第十七条　禁止歧视、虐待生育女婴的妇女和不育的妇女。……

[第 17 条 · 直接禁止行为 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L354)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的直接禁止行为。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_17 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育的妇女"⟩
theorem rule_544c1fc12115_17 (e : Evidence) :
    review check_544c1fc12115_17 e = .conflict ↔ conflictFacts check_544c1fc12115_17 e :=
  conflict_iff check_544c1fc12115_17 e
example : tests check_544c1fc12115_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl
```

</details>

> 第十八条　县级以上人民政府应当加大对各级妇幼保健机构标准化建设和规范化管理的投入力度，增加妇幼保健优质资源供给，保障孕产妇和儿童健康。

[第 18 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L370)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_18 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对各级妇幼保健机构标准化建设和规范化管理的投入力度，增加妇幼保健优质资源供给，保障孕产妇和儿童健康", false⟩
theorem rule_544c1fc12115_18 (xs : List Entry) :
    review check_544c1fc12115_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_18 x :=
  witness _ _
example : tests check_544c1fc12115_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第十九条　……对已怀孕和产前诊断其胎儿患有严重遗传性疾病或者严重缺陷的，应当提出终止妊娠的医学建议。

[第 19 条 · 分句条件义务 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L386)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的分句条件义务。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_19 : Branch := ⟨.d, "对已怀孕和产前诊断其胎儿患有严重遗传性疾病或者严重缺陷的", "", "提出终止妊娠的医学建议", ""⟩
theorem rule_544c1fc12115_19 (e) :
    evaluate check_544c1fc12115_19 e = .opposed ↔ Violated check_544c1fc12115_19 e :=
  conflict_iff _ _
example : tests check_544c1fc12115_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl
```

</details>

> 第二十条　……计划生育技术服务人员应当指导实行计划生育的公民选择安全、有效、适宜的避孕措施。

[第 20 条 · 正向行为及其限定核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L402)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_20 : Rule :=
  ⟨"计划生育技术服务人员", .duty, none, "指导", "实行计划生育的公民选择安全、有效、适宜的避孕措施"⟩
theorem rule_544c1fc12115_20 (e : Evidence) :
    review check_544c1fc12115_20 e = .fulfilled ∨ review check_544c1fc12115_20 e = .exercised ∨
      review check_544c1fc12115_20 e = .prohibited ↔ occurred check_544c1fc12115_20 e :=
  event_iff check_544c1fc12115_20 e
example : tests check_544c1fc12115_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl
```

</details>

> 第二十一条　育龄夫妻免费享受国家规定的基本项目的计划生育技术服务。享受前款规定计划生育技术服务所产生的费用，参加基本医疗保险（生育保险）且符合基金支付范围的，由基本医疗保险（生育保……

[第 21 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L420)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 育龄夫妻享受国家基本项目时免费的待遇，不判断保险支付来源
def branch_544c1fc12115_21 (reproductiveAgeCouple nationalBasicItem noCharge : Bool) : Bool :=
  reproductiveAgeCouple && (nationalBasicItem && noCharge)

theorem rule_544c1fc12115_21 (reproductiveAgeCouple nationalBasicItem noCharge : Bool) :
    branch_544c1fc12115_21 reproductiveAgeCouple nationalBasicItem noCharge = true ↔
      reproductiveAgeCouple = true ∧ (nationalBasicItem = true ∧ noCharge = true) := by
  simp [branch_544c1fc12115_21]
example : branch_544c1fc12115_21 true true true = true := by decide
example : branch_544c1fc12115_21 false true true = false := by decide
example : branch_544c1fc12115_21 true false true = false := by decide
example : branch_544c1fc12115_21 true true false = false := by decide
```

</details>

> 第二十二条　在国家提倡一对夫妻生育一个子女期间，因计划生育接受绝育手术的育龄夫妻，需要施行复通手术的，所需费用按照本条例第二十一条第二款规定支付……

[第 22 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L440)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 独生子女政策期间规定的育龄夫妻有复通需要时转引第二十一条第二款处理费用
def branch_544c1fc12115_22 (oneChildPeriod reproductiveAgeCouple previousPolicyProcedure reversalNeeded : Bool) : Bool :=
  oneChildPeriod && (reproductiveAgeCouple && (previousPolicyProcedure && reversalNeeded))

theorem rule_544c1fc12115_22 (oneChildPeriod reproductiveAgeCouple previousPolicyProcedure reversalNeeded : Bool) :
    branch_544c1fc12115_22 oneChildPeriod reproductiveAgeCouple previousPolicyProcedure reversalNeeded = true ↔
      oneChildPeriod = true ∧ (reproductiveAgeCouple = true ∧ (previousPolicyProcedure = true ∧ reversalNeeded = true)) := by
  simp [branch_544c1fc12115_22]
example : branch_544c1fc12115_22 true true true true = true := by decide
example : branch_544c1fc12115_22 false true true true = false := by decide
example : branch_544c1fc12115_22 true false true true = false := by decide
example : branch_544c1fc12115_22 true true false true = false := by decide
example : branch_544c1fc12115_22 true true true false = false := by decide
```

</details>

> 第二十三条　因计划生育技术服务发生的医疗事故和计划生育手术并发症的诊断、鉴定和管理，按照国家有关规定处理……

[第 23 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L461)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本条所指医疗事故或并发症的诊断鉴定管理转引国家规定
def branch_544c1fc12115_23 (medicalAccident surgicalComplication diagnosis appraisal administration : Bool) : Bool :=
  (medicalAccident || surgicalComplication) && (diagnosis || (appraisal || administration))

theorem rule_544c1fc12115_23 (medicalAccident surgicalComplication diagnosis appraisal administration : Bool) :
    branch_544c1fc12115_23 medicalAccident surgicalComplication diagnosis appraisal administration = true ↔
      (medicalAccident = true ∨ surgicalComplication = true) ∧ (diagnosis = true ∨ (appraisal = true ∨ administration = true)) := by
  simp [branch_544c1fc12115_23]
example : branch_544c1fc12115_23 true false false false true = true := by decide
example : branch_544c1fc12115_23 false false false false true = false := by decide
example : branch_544c1fc12115_23 false true false false true = true := by decide
example : branch_544c1fc12115_23 false true true false false = true := by decide
example : branch_544c1fc12115_23 false true false false false = false := by decide
example : branch_544c1fc12115_23 false true false true false = true := by decide
```

</details>

> 第二十四条　……县级以上人民政府卫生健康主管部门应当做好计划生育药品、用具的组织供应、发放和管理工作，协同同级人民政府市场监督管理、药品监督管理等部门加强对计划生育药品、用具经营活动的监管。

[第 24 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L484)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_24 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "做好计划生育药品、用具的组织供应、发放和管理工作，协同同级人民政府市场监督管理、药品监督管理等部门加强对计划生育药品、用具经营活动的监管", false⟩
theorem rule_544c1fc12115_24 (xs : List Entry) :
    review check_544c1fc12115_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_24 x :=
  witness _ _
example : tests check_544c1fc12115_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第二十五条　县级以上人民政府应当支持和鼓励计划生育科研单位以及承担计划生育科研和技术服务工作的有关单位，开展计划生育新技术、新药具的基础研究、应用研究和推广工作。

[第 25 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L500)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_25 : Rule := ⟨.countyUp, "县级以上人民政府", "支持和鼓励计划生育科研单位以及承担计划生育科研和技术服务工作的有关单位，开展计划生育新技术、新药具的基础研究、应用研究和推广工作", false⟩
theorem rule_544c1fc12115_25 (xs : List Entry) :
    review check_544c1fc12115_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_25 x :=
  witness _ _
example : tests check_544c1fc12115_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第二十六条　县级以上人民政府应当采取财政、教育、住房、就业等支持措施，落实税收优惠政策，减轻家庭生育、养育、教育负担。……

[第 26 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L516)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_26 : Rule := ⟨.countyUp, "县级以上人民政府", "采取财政、教育、住房、就业等支持措施，落实税收优惠政策，减轻家庭生育、养育、教育负担", false⟩
theorem rule_544c1fc12115_26 (xs : List Entry) :
    review check_544c1fc12115_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_26 x :=
  witness _ _
example : tests check_544c1fc12115_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第二十七条　依法办理结婚登记的夫妻，除享受国家规定的婚假以外，增加婚假十五天。
> 符合法律、法规规定生育子女的夫妻，女方怀孕期间，男方享受产前检查陪护假五天；分娩后，女方除享受国家规定的生育假期以外，一孩增加产假六十天，二孩增加产假七十天，三孩增加产假八十天，同时给予男方护理假二十五天；夫妻双方在子女零至三周岁期间，每年分别累计享受育儿假十天。
> 职工享受前两款规定的假期期间的工资、津贴、补贴和奖金，其工作单位不得扣减。
> 参加生育保险的，产假期间的生育津贴按照生育保险有关规定发放；未参加生育保险的，按照女职工产假前工资的标准由用人单位支付。
> 建立健全假期用工成本分担机制。

[第 27 条 · 第二款 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L36)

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

> 第二十八条　……不超过十二个月……

[第 28 条 · 数量上限 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L532)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的数量上限。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_28 := ceilingMet 12
theorem rule_544c1fc12115_28 (actual : Nat) : check_544c1fc12115_28 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_544c1fc12115_28 11, check_544c1fc12115_28 12, check_544c1fc12115_28 13) = (true, true, false) := by decide
```

</details>

> 第二十九条　各级人民政府应当保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务。……

[第 29 条 · 各级职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L546)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的各级职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_29 : Rule := ⟨.localLevels, "各级人民政府", "保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务", false⟩
theorem rule_544c1fc12115_29 (xs : List Entry) :
    review check_544c1fc12115_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_29 x :=
  witness _ _
example : tests check_544c1fc12115_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十条　县级以上人民政府及其有关部门应当落实生育保险对参保女职工生育医疗费用、生育津贴待遇等的保障，做好城乡居民基本医疗保险参保人员生育医疗费用保障，减轻生育医疗费用负担。

[第 30 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L562)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "落实生育保险对参保女职工生育医疗费用、生育津贴待遇等的保障，做好城乡居民基本医疗保险参保人员生育医疗费用保障，减轻生育医疗费用负担", false⟩
theorem rule_544c1fc12115_30 (xs : List Entry) :
    review check_544c1fc12115_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_30 x :=
  witness _ _
example : tests check_544c1fc12115_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十一条　县级以上人民政府应当采取规划、土地、住房、财政、金融、人才等方面综合措施，推动建立健全普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。……

[第 31 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L578)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_31 : Rule := ⟨.countyUp, "县级以上人民政府", "采取规划、土地、住房、财政、金融、人才等方面综合措施，推动建立健全普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_544c1fc12115_31 (xs : List Entry) :
    review check_544c1fc12115_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_31 x :=
  witness _ _
example : tests check_544c1fc12115_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十二条　县级以上人民政府应当支持托育服务行业发展，按照规定对提供托育服务的机构给予资金和政策支持，推动承担指导功能的公办托育机构建设。……

[第 32 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L594)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_32 : Rule := ⟨.countyUp, "县级以上人民政府", "支持托育服务行业发展，按照规定对提供托育服务的机构给予资金和政策支持，推动承担指导功能的公办托育机构建设", false⟩
theorem rule_544c1fc12115_32 (xs : List Entry) :
    review check_544c1fc12115_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_32 x :=
  witness _ _
example : tests check_544c1fc12115_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十三条　……县级以上人民政府应当促进托育服务的规范发展，加强动态管理，建立健全机构关停等特殊情况应急处理机制，加强安全监管。

[第 33 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L610)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_33 : Rule := ⟨.countyUp, "县级以上人民政府", "促进托育服务的规范发展，加强动态管理，建立健全机构关停等特殊情况应急处理机制，加强安全监管", false⟩
theorem rule_544c1fc12115_33 (xs : List Entry) :
    review check_544c1fc12115_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_33 x :=
  witness _ _
example : tests check_544c1fc12115_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十四条　县级以上人民政府卫生健康主管部门应当依托各级妇幼保健机构或者其他相关机构，开展婴幼儿照护服务指导管理工作。……

[第 34 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L626)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_34 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "依托各级妇幼保健机构或者其他相关机构，开展婴幼儿照护服务指导管理工作", false⟩
theorem rule_544c1fc12115_34 (xs : List Entry) :
    review check_544c1fc12115_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_34 x :=
  witness _ _
example : tests check_544c1fc12115_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十五条　……县级以上人民政府应当落实各项计划生育奖励、优待、扶持、救助和扶助政策。

[第 35 条 · 县级以上职责 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L642)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_35 : Rule := ⟨.countyUp, "县级以上人民政府", "落实各项计划生育奖励、优待、扶持、救助和扶助政策", false⟩
theorem rule_544c1fc12115_35 (xs : List Entry) :
    review check_544c1fc12115_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_544c1fc12115_35 x :=
  witness _ _
example : tests check_544c1fc12115_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第三十六条　在国家提倡一对夫妻生育一个子女期间，已自愿终身只生育一个子女的夫妻，由本人申请，经乡镇人民政府、街道办事处核实后，发给《独生子女父母光荣证》。

[第 36 条 · 前一环节结束后的事项时序 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L659)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的前一环节结束后的事项时序。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_36 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，已自愿终身只生育一个子女的夫妻，由本人申请，经乡镇人民政府、街道办事处核实后", .done, "，发给《独生子女父母光荣证》"⟩
theorem rule_544c1fc12115_36 (e : Evidence) :
    review check_544c1fc12115_36 e = .inOrder ↔ e.scope check_544c1fc12115_36.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_544c1fc12115_36.before = .yes ∧ requiredOutcome check_544c1fc12115_36 e = .yes ∧
      e.secondRecorded check_544c1fc12115_36.next = .yes ∧ ∃ i j, e.position check_544c1fc12115_36.before = some i ∧
        e.position check_544c1fc12115_36.next = some j ∧ i < j :=
  order_iff check_544c1fc12115_36 e
example : tests check_544c1fc12115_36 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl
```

</details>

> 第三十七条　……年满十八周岁……

[第 37 条 · 年满周岁 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L680)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的年满周岁。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_37 := floorMet 18
theorem rule_544c1fc12115_37 (actual : Nat) : check_544c1fc12115_37 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_544c1fc12115_37 17, check_544c1fc12115_37 18, check_544c1fc12115_37 19) = (false, true, true) := by decide
```

</details>

> 第三十八条　……年满六十周岁……

[第 38 条 · 年满周岁 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L694)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的年满周岁。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_38 := floorMet 60
theorem rule_544c1fc12115_38 (actual : Nat) : check_544c1fc12115_38 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_544c1fc12115_38 59, check_544c1fc12115_38 60, check_544c1fc12115_38 61) = (false, true, true) := by decide
```

</details>

> 第三十九条　享受最低生活保障待遇并领取《独生子女父母光荣证》的家庭，最低生活保障金提高一个档次；已达到最高档次的，按照最高档次标准的百分之十予以提高……

[第 39 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L707)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 已享低保并领证且未达到最高档时提高一档，已达最高档的比例分支另核
def branch_544c1fc12115_39 (minimumIncome certificate maximumTier : Bool) : Bool :=
  minimumIncome && (certificate && !maximumTier)

theorem rule_544c1fc12115_39 (minimumIncome certificate maximumTier : Bool) :
    branch_544c1fc12115_39 minimumIncome certificate maximumTier = true ↔
      minimumIncome = true ∧ (certificate = true ∧ maximumTier = false) := by
  simp [branch_544c1fc12115_39]
example : branch_544c1fc12115_39 true true false = true := by decide
example : branch_544c1fc12115_39 false true false = false := by decide
example : branch_544c1fc12115_39 true false false = false := by decide
example : branch_544c1fc12115_39 true true true = false := by decide
```

</details>

> 第四十条　从事人口和计划生育工作的人员获得国家颁发《计划生育工作者荣誉证书》的，按照有关规定给予奖励。

[第 40 条 · 明列依据与办理记录核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L728)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的明列依据与办理记录核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_40 : Rule :=
  ⟨"从事人口和计划生育工作的人员获得国家颁发《计划生育工作者荣誉证书》的，", .record, .rule, "按照有关规定", "给予奖励"⟩
theorem rule_544c1fc12115_40 (e : Evidence) :
    review check_544c1fc12115_40 e = .matched ↔ confirmed check_544c1fc12115_40 e :=
  matched_iff check_544c1fc12115_40 e
example : tests check_544c1fc12115_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl
```

</details>

> 第四十一条　……独生子女享受独生子女父母护理假，具体办法按照法律、法规的有关规定执行。

[第 41 条 · 两类引用要求核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L746)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的两类引用要求核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_41 : Rule :=
  ⟨"独生子女享受独生子女父母护理假，具体办法", "按照法律、法规的有关规定", .laws, (some .regulations), "执行"⟩
theorem rule_544c1fc12115_41 (e : Evidence) :
    review check_544c1fc12115_41 e = .conforms ↔ aligned check_544c1fc12115_41 e :=
  aligned_iff check_544c1fc12115_41 e
example : tests check_544c1fc12115_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl
```

</details>

> 第四十二条　在国家提倡一对夫妻生育一个子女期间的农村独生子女家庭、依法生育的农村双女结扎家庭以及计划生育特殊家庭，每年缴纳城乡居民基本医疗保险的费用，由其户籍所在地县级人民政府负担……

[第 42 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L763)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 三类列明家庭年度居民医保费用由户籍地县级政府负担
def branch_544c1fc12115_42 (ruralOnlyChildInPeriod lawfulRuralDaughtersSterilized specialFamily annualInsurance : Bool) : Bool :=
  (ruralOnlyChildInPeriod || (lawfulRuralDaughtersSterilized || specialFamily)) && annualInsurance

theorem rule_544c1fc12115_42 (ruralOnlyChildInPeriod lawfulRuralDaughtersSterilized specialFamily annualInsurance : Bool) :
    branch_544c1fc12115_42 ruralOnlyChildInPeriod lawfulRuralDaughtersSterilized specialFamily annualInsurance = true ↔
      (ruralOnlyChildInPeriod = true ∨ (lawfulRuralDaughtersSterilized = true ∨ specialFamily = true)) ∧ annualInsurance = true := by
  simp [branch_544c1fc12115_42]
example : branch_544c1fc12115_42 true false false true = true := by decide
example : branch_544c1fc12115_42 false false false true = false := by decide
example : branch_544c1fc12115_42 false true false true = true := by decide
example : branch_544c1fc12115_42 false false true true = true := by decide
example : branch_544c1fc12115_42 false false true false = false := by decide
```

</details>

> 第四十三条　职工接受节育手术的，其工作单位应当凭节育手术证明按照有关规定给予休假；……

[第 43 条 · 分句条件义务 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L785)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的分句条件义务。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_43 : Branch := ⟨.d, "职工接受节育手术的", "其工作单位", "凭节育手术证明按照有关规定给予休假", ""⟩
theorem rule_544c1fc12115_43 (e) :
    evaluate check_544c1fc12115_43 e = .opposed ↔ Violated check_544c1fc12115_43 e :=
  conflict_iff _ _
example : tests check_544c1fc12115_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl
```

</details>

> 第四十四条　领取《独生子女父母光荣证》的夫妻，其独生子女发生意外伤残或者死亡的，由县级人民政府给予一次性补助金，具体标准由县级人民政府制定。

[第 44 条 · 完整前件与指定办理分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L801)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的完整前件与指定办理分支。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_44 : Rule :=
  ⟨"领取《独生子女父母光荣证》的夫妻，其独生子女发生意外伤残或者死亡的", "由县级人民政府给予一次性补助金，具体标准由县级人民政府制定", .assignment⟩
theorem rule_544c1fc12115_44 (e : Evidence) :
    applyRule check_544c1fc12115_44 e = result check_544c1fc12115_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_544c1fc12115_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_544c1fc12115_44.response = .yes :=
  triggered_iff check_544c1fc12115_44 e
example : tests check_544c1fc12115_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl
```

</details>

> 第四十五条　领取《独生子女父母光荣证》的夫妻又生育第二个或者收养子女的，已领取的证书自动失效，停止相关待遇，已发放的奖金、独生子女保健费、扶助金和增发的退休金等不予收回……

[第 45 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L820)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 领证夫妻再生第二个子女或收养时证书失效与待遇停止，既发款项另核
def branch_544c1fc12115_45 (certificate secondBirth adoption : Bool) : Bool :=
  certificate && (secondBirth || adoption)

theorem rule_544c1fc12115_45 (certificate secondBirth adoption : Bool) :
    branch_544c1fc12115_45 certificate secondBirth adoption = true ↔
      certificate = true ∧ (secondBirth = true ∨ adoption = true) := by
  simp [branch_544c1fc12115_45]
example : branch_544c1fc12115_45 true false true = true := by decide
example : branch_544c1fc12115_45 false false true = false := by decide
example : branch_544c1fc12115_45 true true false = true := by decide
example : branch_544c1fc12115_45 true false false = false := by decide
```

</details>

> 第四十六条　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。

[第 46 条 · 法律行政法规转致 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L841)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的法律行政法规转致。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_46 : Rule := ⟨"544c1fc12115_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_544c1fc12115_46 (x : Evidence) :
    review check_544c1fc12115_46 x = .follow ↔ supported check_544c1fc12115_46 x :=
  supported_iff check_544c1fc12115_46 x
example : tests check_544c1fc12115_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl
```

</details>

> 第四十七条　各级人民政府和县级以上人民政府有关部门违反本条例规定，未依法履行计划生育工作职责，落实计划生育奖励、优待、扶持、救助和扶助政策的，由上级机关或者有关机关责令限期改正；……

[第 47 条 · 责令限期改正事项核对 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L857)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的责令限期改正事项核对。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_47 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门违反本条例规定，未依法履行计划生育工作职责，落实计划生育奖励、优待、扶持、救助和扶助政策的", "上级机关或者有关机关", "改正", .deadline⟩
theorem rule_544c1fc12115_47 (e : Evidence) :
    review check_544c1fc12115_47 e = .matched ↔ confirmed check_544c1fc12115_47 e :=
  matched_iff check_544c1fc12115_47 e
example : tests check_544c1fc12115_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl
```

</details>

> 第四十八条　……构成犯罪的，依法追究刑事责任。

[第 48 条 · 刑事责任分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L875)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_544c1fc12115_48 : Rule := ⟨"544c1fc12115_48", .criminal, "构成犯罪的"⟩
theorem rule_544c1fc12115_48 (x : Evidence) :
    review check_544c1fc12115_48 x = .criminal ↔ supported check_544c1fc12115_48 x :=
  supported_iff check_544c1fc12115_48 x
example : tests check_544c1fc12115_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl
```

</details>

> 第四十九条　有下列行为之一的，由县级人民政府卫生健康主管部门予以制止并给予批评教育；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）拒绝、阻碍人口……

[第 49 条 · 适用条件与行为分支 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L890)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 列明行为由县级卫生健康部门制止并批评教育，治安和刑事责任另核
def branch_544c1fc12115_49 (listedAct countyHealth stopped criticalEducation : Bool) : Bool :=
  listedAct && (countyHealth && (stopped && criticalEducation))

theorem rule_544c1fc12115_49 (listedAct countyHealth stopped criticalEducation : Bool) :
    branch_544c1fc12115_49 listedAct countyHealth stopped criticalEducation = true ↔
      listedAct = true ∧ (countyHealth = true ∧ (stopped = true ∧ criticalEducation = true)) := by
  simp [branch_544c1fc12115_49]
example : branch_544c1fc12115_49 true true true true = true := by decide
example : branch_544c1fc12115_49 false true true true = false := by decide
example : branch_544c1fc12115_49 true false true true = false := by decide
example : branch_544c1fc12115_49 true true false true = false := by decide
example : branch_544c1fc12115_49 true true true false = false := by decide
```

</details>

> 第五十条　本条例自公布之日起施行。

[第 50 条 · 何时开始施行 · 查看 Lean 形式化](广西壮族自治区人口和计划生育条例.lean#L912)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_544c1fc12115_50 (published day : Nat) := reached published day
theorem rule_544c1fc12115_50 (published d later : Nat) (h : check_544c1fc12115_50 published d) (le : d ≤ later) :
    check_544c1fc12115_50 published later := reached_later h le
example : ¬ check_544c1fc12115_50 20240229 20240228 := by
  unfold check_544c1fc12115_50 reached
  decide
example : check_544c1fc12115_50 20240229 20240229 ∧ check_544c1fc12115_50 20240229 20240301 := by
  unfold check_544c1fc12115_50 reached
  decide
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

### [广西壮族自治区优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e)

索引公布日 2020-05-19，施行日 2020-07-01。

> 第三十四条　县级以上人民政府及其有关部门应当通过全国一体化在线政务服务平台和广西数字政务一体化平台查询、核验市场主体信息，对网络平台已经采集的信息，不得要求申请人重复提交。
> 能够通过信息共享和网络核验获取的信息以及前序流程已经收取的材料，有关部门不得要求申请人重复登记、提交。

[第 34 条 · 重复要求登记或提交的禁止 · 查看 Lean 形式化](广西壮族自治区优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重复要求登记或提交的禁止。已由网络平台采集、可经共享和网络核验获得的信息，以及前序流程已收取的材料，均触发相应的禁止。 -/
def redundantFilingBarred (platformCollected obtainableBySharingAndVerification
    priorStepReceived : Bool) : Bool :=
  platformCollected || obtainableBySharingAndVerification || priorStepReceived

theorem priorReceiptBarsResubmission (platformCollected obtainable : Bool) :
    redundantFilingBarred platformCollected obtainable true = true := by
  cases platformCollected <;> cases obtainable <;> decide

example : redundantFilingBarred false true false = true := by decide
example : redundantFilingBarred false false false = false := by decide
```

</details>

> 第四十条　县级以上人民政府及其有关部门对在一定时间内需由两个以上同级部门分别实施的具有关联性的行政审批等政务服务事项，可以实行由一个部门统一接收、转送申请材料，各相关部门同步审批、分别作出审批决定的并联审批方式。除法律、法规明确规定外，任何单位不得将一个行政审批事项的办理结果设置为另一个行政审批事项的前置条件。

[第 40 条 · 政务服务事项并联审批适用条件 · 查看 Lean 形式化](广西壮族自治区优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务事项并联审批适用条件。对一定时间内须由至少两个同级部门分别实施且具有关联性的事项，可以采用并联审批。 -/
def parallelReviewEligible (sameLevelDepartmentsImplementingSeparately : Nat)
    (related withinSpecifiedPeriod : Bool) : Prop :=
  2 ≤ sameLevelDepartmentsImplementingSeparately ∧
    related = true ∧ withinSpecifiedPeriod = true

theorem parallelReviewFromDepartmentThreshold (departments : Nat)
    (threshold : 2 ≤ departments) :
    parallelReviewEligible departments true true :=
  ⟨threshold, rfl, rfl⟩

example : parallelReviewEligible 2 true true := by
  unfold parallelReviewEligible
  decide

example : ¬ parallelReviewEligible 1 true true := by
  unfold parallelReviewEligible
  decide

example : ¬ parallelReviewEligible 3 false true := by
  unfold parallelReviewEligible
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

### [广西壮族自治区各级人民代表大会选举实施细则](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad)

索引公布日 2016-03-31，施行日 2016-03-31。

> 第二十九条　选民名单应当在选举日的二十日以前，由选举委员会在选区或者选民小组张榜公布。
> 对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日前作出判决。人民法院的判决为最后决定。

[第 29 条 · 选民名单公布与申诉处理期限 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选民名单公布与申诉处理期限。名单至少提前二十日公布，公布后五日内可申诉，选举委员会须在三日内作出处理决定。 -/
def rollDeadlines (publicationLead complaintDelay decisionDelay : Nat) : Prop :=
  20 ≤ publicationLead ∧ complaintDelay ≤ 5 ∧ decisionDelay ≤ 3

theorem publicationLead_of_rollDeadlines {publicationLead complaintDelay decisionDelay : Nat}
    (h : rollDeadlines publicationLead complaintDelay decisionDelay) :
    20 ≤ publicationLead := h.1

example : rollDeadlines 20 5 3 := by
  unfold rollDeadlines
  decide

example : ¬ rollDeadlines 20 6 3 := by
  unfold rollDeadlines
  decide

example : ¬ rollDeadlines 20 5 4 := by
  unfold rollDeadlines
  decide
```

</details>

> 第四十一条　每个选民在一次选举中只有一个投票权。
> 选民如果在选举期间外出，经选举委员会或者由选举委员会授权的选区选举工作组同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。

[第 41 条 · 外出选民委托投票 · 查看 Lean 形式化](广西壮族自治区各级人民代表大会选举实施细则.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外出选民委托投票。选举期间外出的选民经选举委员会或获授权的选区选举工作组同意，可书面委托其他选民投票。受托人接受委托合计不得超过三人，并须按委托人意愿投票。 -/
def proxyRule (away committeeConsent authorizedGroupConsent written otherVoter followsWishes : Bool)
    (mandates : Nat) : Prop :=
  away = true ∧ (committeeConsent = true ∨ authorizedGroupConsent = true) ∧
    written = true ∧ otherVoter = true ∧ followsWishes = true ∧ mandates ≤ 3

theorem proxyRule_excludes_excess
    {away committeeConsent authorizedGroupConsent written otherVoter followsWishes : Bool}
    {mandates : Nat} (h : 3 < mandates) :
    ¬ proxyRule away committeeConsent authorizedGroupConsent written otherVoter followsWishes mandates :=
  fun valid => (Nat.not_lt_of_ge valid.2.2.2.2.2) h

example : proxyRule true false true true true true 3 := by
  unfold proxyRule
  decide

example : ¬ proxyRule true true false true true true 4 := by
  unfold proxyRule
  decide

example : ¬ proxyRule true false false true true true 1 := by
  unfold proxyRule
  decide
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

### [广西壮族自治区土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792)

索引公布日 2021-07-28，施行日 2021-09-01。

> 第二十条　单位和个人拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
> 土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当制定包括应急措施在内的土壤污染防治工作方案，在拆除活动实施十五日前报所在地设区的市人民政府生态环境、工业和信息化主管部门备案，并按照备案的土壤污染防治工作方案实施拆除。

[第 20 条 · 第二款 · 查看 Lean 形式化](广西壮族自治区土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。以拆除日和备案日计算十五日提前期限，核对应急措施、两部门备案和按备案方案实施。 -/
def keyUnitDismantlingCompliant (filingDay demolitionDay : Nat)
    (includesEmergencyMeasures filedWithEcology filedWithIndustry followsFiledPlan : Bool) : Prop :=
  filingDay + 15 ≤ demolitionDay ∧ includesEmergencyMeasures = true ∧
    filedWithEcology = true ∧ filedWithIndustry = true ∧ followsFiledPlan = true

theorem keyUnitDismantlingAtFifteenDays (filingDay : Nat) :
    keyUnitDismantlingCompliant filingDay (filingDay + 15) true true true true := by
  simp [keyUnitDismantlingCompliant]

example : keyUnitDismantlingCompliant 2 18 true true true true := by
  unfold keyUnitDismantlingCompliant
  decide

example : ¬ keyUnitDismantlingCompliant 2 16 true true true true := by
  unfold keyUnitDismantlingCompliant
  decide

example : ¬ keyUnitDismantlingCompliant 2 18 true true false true := by
  unfold keyUnitDismantlingCompliant
  decide
```

</details>

> 第四十五条　下列建设用地地块，土地使用权人应当按照规定进行土壤污染状况调查并形成调查报告：
> （一）用途拟变更为住宅、公共管理与公共服务用地的；
> （二）土壤污染重点监管单位生产经营用地拟变更土地用途或者土地使用权拟收回、转让的；
> （三）土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的；
> （四）法律法规规定的其他建设用地地块。

[第 45 条 · 建设用地调查及报告的触发情形 · 查看 Lean 形式化](广西壮族自治区土壤污染防治条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地调查及报告的触发情形。拟改为列举用途、重点监管单位生产经营用地特定变动、有证据表明存在污染风险、法律法规另有规定，任一情形触发。 -/
def constructionLandSurveyRequired (listedNewUse keyUnitOperatingLand useChange
    rightsRecovered rightsTransferred riskIndicated otherStatutoryGround : Bool) : Prop :=
  listedNewUse = true ∨
    (keyUnitOperatingLand = true ∧
      (useChange = true ∨ rightsRecovered = true ∨ rightsTransferred = true)) ∨
    riskIndicated = true ∨ otherStatutoryGround = true

theorem keyUnitLandChangeTriggersSurvey (change recovery transfer : Bool)
    (h : change = true ∨ recovery = true ∨ transfer = true) :
    constructionLandSurveyRequired false true change recovery transfer false false := by
  exact Or.inr (Or.inl ⟨rfl, h⟩)

example : constructionLandSurveyRequired false false false false false true false := by
  unfold constructionLandSurveyRequired
  decide

example : ¬ constructionLandSurveyRequired false false true false true false false := by
  unfold constructionLandSurveyRequired
  decide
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

### [广西壮族自治区城市管理综合执法条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078)

索引公布日 2021-07-28，施行日 2021-09-01。

> 第十二条　除本条例第十一条规定外，其他需要集中行使行政处罚权的事项应当同时符合以下条件：
> （一）与群众生产生活密切相关；
> （二）执法频率高；
> （三）多部门执法扰民问题突出；
> （四）专业技术要求适宜；
> （五）与城市管理密切相关且需要集中行使行政处罚权。
> 符合上述条件需要集中行使行政处罚权的事项，由设区的市、县（市、区）人民政府提出，经设区的市人民政府报自治区人民政府批准后，由提出的人民政府向社会公布。

[第 12 条 · 第十一条以外拟集中行使行政处罚权事项 · 查看 Lean 形式化](广西壮族自治区城市管理综合执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条以外拟集中行使行政处罚权事项。五项条件须同时满足。 -/
def consolidationCriteria (livelihood frequent disturbance technicallySuitable urbanNeed : Bool) : Bool :=
  livelihood && frequent && disturbance && technicallySuitable && urbanNeed

theorem consolidation_requires_all (a b c d e : Bool)
    (h : consolidationCriteria a b c d e = true) :
    a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [consolidationCriteria]

example : consolidationCriteria true true true true true = true := by decide
example : consolidationCriteria true true false true true = false := by decide
```

</details>

> 第二十四条　在证据可能灭失或者以后难以取得的情况下，经城市管理综合执法部门负责人批准，可以先行登记保存，并向当事人出具证据登记保存通知书和物品清单。

[第 24 条 · 先行登记保存证据的许可条件 · 查看 Lean 形式化](广西壮族自治区城市管理综合执法条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先行登记保存证据的许可条件。证据可能灭失或以后难以取得，且经部门负责人批准，方可先行登记保存。 -/
def advanceEvidencePreservation (possibleLoss hardToObtainLater approved : Bool) : Bool :=
  (possibleLoss || hardToObtainLater) && approved

theorem preservation_needs_approval (loss hardLater : Bool) :
    advanceEvidencePreservation loss hardLater false = false := by
  simp [advanceEvidencePreservation]

example : advanceEvidencePreservation false true true = true := by decide
example : advanceEvidencePreservation true false false = false := by decide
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

### [广西壮族自治区开发区条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6)

索引公布日 2020-07-24，施行日 2020-09-01。

> 第十九条　支持具备发展优势和潜力，符合升级相关条件，对地方经济社会带动作用明显，所在县级行政区域内尚无自治区级以上开发区的设区的市级、县级产业园区升级为自治区级开发区。
> 设区的市、县级产业园区升级为自治区级开发区按照设立自治区级开发区的程序审批。

[第 19 条 · 产业园区升级 · 查看 Lean 形式化](广西壮族自治区开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业园区升级。以四项条件判断本条支持范围，并区分支持与程序要求。 -/
def upgradeSupported (developmentPotential meetsUpgradeConditions strongLocalImpact
    noExistingHigherZone : Bool) : Bool :=
  developmentPotential && meetsUpgradeConditions && strongLocalImpact && noExistingHigherZone

theorem existingZoneExcludesSupport (potential conditions impact : Bool) :
    upgradeSupported potential conditions impact false = false := by
  simp [upgradeSupported]

example : upgradeSupported true true true true = true := by decide
example : upgradeSupported true true false true = false := by decide
```

</details>

> 第三十四条　禁止在开发区建设下列项目：
> （一）采用国家和自治区明令淘汰的落后工艺技术、装备的；
> （二）生产国家和自治区明令淘汰产品的；
> （三）国家和自治区明令禁止的其他项目。

[第 34 条 · 开发区建设项目 · 查看 Lean 形式化](广西壮族自治区开发区条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区建设项目。三类法定禁止情形任一满足即触发建设禁止。 -/
def constructionBarred (eliminatedProcessOrEquipment eliminatedProduct
    otherwiseExpresslyProhibited : Bool) : Bool :=
  eliminatedProcessOrEquipment || eliminatedProduct || otherwiseExpresslyProhibited

theorem eliminatedProductBarsConstruction (process other : Bool) :
    constructionBarred process true other = true := by
  simp [constructionBarred]

example : constructionBarred false false true = true := by decide
example : constructionBarred false false false = false := by decide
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

### [广西壮族自治区志愿服务条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7)

索引公布日 2020-07-24，施行日 2020-09-01。

> 第十二条　志愿者可以通过国务院民政部门指定的志愿服务信息系统自行注册，也可以通过志愿服务组织进行注册。
> 通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。志愿服务组织发现志愿者的个人基本信息有明显错误、缺漏，或者与实际情况不一致的，应当要求志愿者修改、补充。

[第 12 条 · 组织办理志愿者注册 · 查看 Lean 形式化](广西壮族自治区志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织办理志愿者注册。经志愿服务组织办理时应及时录入；发现个人基本信息明显错误、缺漏或失实，应要求修改补充。 -/
def volunteerRegistrationDuties (throughOrganization obviousError omission inconsistent :
    Bool) : Bool × Bool :=
  (throughOrganization, obviousError || omission || inconsistent)

theorem discovered_error_requires_correction (throughOrganization omission inconsistent : Bool) :
    (volunteerRegistrationDuties throughOrganization true omission inconsistent).2 = true := by
  rfl

example : volunteerRegistrationDuties true false true false = (true, true) := by decide
example : volunteerRegistrationDuties false false false false = (false, false) := by decide
```

</details>

> 第十七条　尚不具备登记条件，依托国家机关、企业事业单位、人民团体、基层群众性自治组织、社会组织等成立的志愿服务团队，可以向志愿服务组织申请成为其团体会员或者分支机构。
> 其他不具备登记条件的志愿服务团队开展志愿服务活动，应当向县级人民政府民政部门备案。

[第 17 条 · 未具备登记条件的志愿服务团队 · 查看 Lean 形式化](广西壮族自治区志愿服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未具备登记条件的志愿服务团队。有规定依托单位的团队可以申请成为团体会员或分支机构；其余未达登记条件的团队开展服务须备案。 -/
def volunteerTeamRoutes (eligibleForRegistration affiliated conductingService : Bool) :
    Bool × Bool :=
  (!eligibleForRegistration && affiliated,
    !eligibleForRegistration && !affiliated && conductingService)

theorem affiliated_team_may_apply (conductingService : Bool) :
    volunteerTeamRoutes false true conductingService = (true, false) := by
  rfl

example : volunteerTeamRoutes false false true = (false, true) := by decide
example : volunteerTeamRoutes false false false = (false, false) := by decide
```

</details>

### [广西壮族自治区扶贫开发条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第四十九条　县级人民政府应当根据本行政区域发展情况、扶贫开发规划和年度脱贫任务，规划、设计、储备扶贫开发项目，建立完善扶贫开发项目库。
> 扶贫开发项目的提出应当听取项目所在地群众意见，由扶贫开发项目主管部门组织论证和公示后，列入扶贫开发项目库。

[第 49 条 · 扶贫开发项目入库的程序条件 · 查看 Lean 形式化](广西壮族自治区扶贫开发条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶贫开发项目入库的程序条件。列入项目库前，应当听取项目所在地群众意见，并由项目主管部门组织论证和公示。 -/
def projectEntryProcedure (localsConsulted departmentReview departmentNotice : Bool) : Bool :=
  localsConsulted && departmentReview && departmentNotice

theorem projectEntryNeedsPublicNotice (localsConsulted departmentReview : Bool) :
    projectEntryProcedure localsConsulted departmentReview false = false := by
  simp [projectEntryProcedure]

example : projectEntryProcedure true true true = true := by decide
example : projectEntryProcedure true true false = false := by decide
```

</details>

> 第五十条　严格落实项目管理制度，推进扶贫开发项目实施。鼓励符合规定的扶贫开发项目采取民办公助、村民自建等方式实施。
> 县级人民政府和乡镇人民政府、街道办事处应当严格落实扶贫开发项目公示、公告制度，按照有关规定将扶贫开发项目名称、资金来源、数量、项目实施单位等向社会公开。

[第 50 条 · 扶贫开发项目的信息公开 · 查看 Lean 形式化](广西壮族自治区扶贫开发条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶贫开发项目的信息公开。县、乡镇人民政府和街道办事处应按规定向社会公开项目名称、资金来源、数量和项目实施单位等信息。 -/
def projectDisclosesListedFields (name fundingSource quantity implementer : Bool) : Bool :=
  name && fundingSource && quantity && implementer

theorem projectDisclosureNeedsImplementer (name fundingSource quantity : Bool) :
    projectDisclosesListedFields name fundingSource quantity false = false := by
  simp [projectDisclosesListedFields]

example : projectDisclosesListedFields true true true true = true := by decide
example : projectDisclosesListedFields true true true false = false := by decide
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

### [广西壮族自治区投资促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751)

索引公布日 2021-07-28，施行日 2021-09-01。

> 第十七条　投资建设列入国家或者自治区批准的相关规划的审批类项目，不需要办理项目建议书批复手续，可以直接进入可行性研究阶段。对不增加用地的技改项目实行承诺备案制。

[第 17 条 · 项目审批 · 查看 Lean 形式化](广西壮族自治区投资促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目审批。列入国家或者自治区批准的相关规划的审批类项目，可以免办项目建议书批复并直接进入可行性研究 -/
def mayEnterFeasibilityDirectly (approvalClass nationalPlan regionalPlan : Bool) : Bool :=
  approvalClass && (nationalPlan || regionalPlan)

theorem plannedApprovalProjectQualifies (nationalPlan regionalPlan : Bool)
    (listed : nationalPlan = true ∨ regionalPlan = true) :
    mayEnterFeasibilityDirectly true nationalPlan regionalPlan = true := by
  rcases listed with h | h <;> simp [mayEnterFeasibilityDirectly, h]

example : mayEnterFeasibilityDirectly true false true = true := by decide
example : mayEnterFeasibilityDirectly false true true = false := by decide
example : mayEnterFeasibilityDirectly true false false = false := by decide
```

</details>

> 第二十条　县级以上人民政府及其有关部门应当简化投资用地预审手续，取消补充耕地、征地补偿费等用地预审前置条件。
> 重大投资项目用地可以单独申报；分期实施的，可以根据项目可行性研究报告或者备案表批复的分期实施方案进行分期申报。

[第 20 条 · 重大投资项目分期用地申报 · 查看 Lean 形式化](广西壮族自治区投资促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大投资项目分期用地申报。分期实施的重大投资项目可以依据项目可行性研究报告或者备案表批复的分期实施方案分期申报 -/
def mayApplyForLandInPhases (major phased reportApproved filingApproved : Bool) : Bool :=
  major && phased && (reportApproved || filingApproved)

theorem phasedApplicationRequiresApprovedPlan (major phased : Bool) :
    mayApplyForLandInPhases major phased false false = false := by
  simp [mayApplyForLandInPhases]

example : mayApplyForLandInPhases true true false true = true := by decide
example : mayApplyForLandInPhases true false true false = false := by decide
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

### [广西壮族自治区无线电管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769)

索引公布日 2023-07-27，施行日 2023-10-01。

> 第九条　使用无线电频率应当符合法律、行政法规规定的条件，依法取得无线电频率使用许可，但是国家规定不需要取得无线电频率使用许可的除外。使用无线电频率按照国家有关规定缴纳无线电频率占用费。

[第 9 条 · 频率使用许可 · 查看 Lean 形式化](广西壮族自治区无线电管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 频率使用许可。使用频率须符合法律、行政法规规定的条件，且取得许可或属于国家规定免领许可的情形；占用费另依国家规定。 -/
def frequencyUseMeetsLicensingRule (statutoryConditions licensed exempt : Bool) : Bool :=
  statutoryConditions && (licensed || exempt)

theorem frequencyExemptionKeepsStatutoryConditions (statutoryConditions : Bool) :
    frequencyUseMeetsLicensingRule statutoryConditions false true = statutoryConditions := by
  cases statutoryConditions <;> rfl

example : frequencyUseMeetsLicensingRule true false true = true := rfl
example : frequencyUseMeetsLicensingRule false false true = false := rfl
example : frequencyUseMeetsLicensingRule true false false = false := rfl
```

</details>

> 第十一条　设置、使用无线电台（站）应当符合法律、行政法规规定的条件，并取得无线电台执照，但是法律、行政法规规定不需要取得无线电台执照的除外。需要使用无线电台识别码的，应当同时取得无线电台识别码。

[第 11 条 · 无线电台设置、使用的行政凭证 · 查看 Lean 形式化](广西壮族自治区无线电管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无线电台设置、使用的行政凭证。设置或使用无线电台须符合法定条件，取得执照或依法免领；需要使用识别码时还须取得识别码。 -/
def stationMeetsAuthorizationRule
    (statutoryConditions licensed exempt needsIdentification hasIdentification : Bool) : Bool :=
  statutoryConditions && (licensed || exempt) && (!needsIdentification || hasIdentification)

theorem stationLicenceExemptionKeepsRequiredIdentification
    (statutoryConditions hasIdentification : Bool) :
    stationMeetsAuthorizationRule statutoryConditions false true true hasIdentification =
      (statutoryConditions && hasIdentification) := by
  cases statutoryConditions <;> cases hasIdentification <;> rfl

example : stationMeetsAuthorizationRule true false true true true = true := rfl
example : stationMeetsAuthorizationRule true false true true false = false := rfl
example : stationMeetsAuthorizationRule true true false false false = true := rfl
```

</details>

### [广西壮族自治区村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1)

索引公布日 2026-03-25，施行日 2026-03-25。

> 第十二条　村民选举委员会应当在选举前对下列人员进行登记，列入参加选举的村民名单：
> （一）户籍在本村并且在本村居住的村民；
> （二）户籍在本村，不在本村居住，本人表示参加选举的村民；
> （三）户籍不在本村，在本村居住或者从事村务工作一年以上，本人申请参加选举，并经村民会议或者村民代表会议同意参加选举的公民。
> 已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。

[第 12 条 · 第十二条第一款第三项 · 查看 Lean 形式化](广西壮族自治区村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第一款第三项。户籍不在本村者须在本村居住或从事村务工作一年以上，本人申请，并经两类会议之一同意。 -/
def nonresidentRegistration (registeredLocally livesLocally workedAtLeastYear applied villageMeeting representativeMeeting : Bool) : Bool :=
  !registeredLocally && (livesLocally || workedAtLeastYear) && applied &&
    (villageMeeting || representativeMeeting)

theorem nonresidentRegistration_requires_application
    (registeredLocally livesLocally workedAtLeastYear villageMeeting representativeMeeting : Bool) :
    nonresidentRegistration registeredLocally livesLocally workedAtLeastYear false villageMeeting representativeMeeting = false := by
  simp [nonresidentRegistration]

example : nonresidentRegistration false false true true false true = true := by decide
example : nonresidentRegistration false true false true false false = false := by decide
```

</details>

> 第三十三条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以书面形式向村民委员会提出罢免村民委员会成员的要求，并说明要求罢免的理由，村民委员会应当在接到罢免要求的30日内，召开村民会议，投票表决罢免要求。被提出罢免的村民委员会成员有权提出申辩意见。
> 罢免村民委员会成员应当有登记参加选举的村民过半数投票，并应当经投票的村民过半数通过。

[第 33 条 · 第三十三条第二款 · 查看 Lean 形式化](广西壮族自治区村民委员会选举办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条第二款。罢免需要登记参加选举的村民过半数投票，且投票村民过半数通过。 -/
def recallMajorities (registered turnout inFavor : Nat) : Prop :=
  registered < 2 * turnout ∧ turnout < 2 * inFavor

theorem recall_fails_at_exact_half_support (registered turnout inFavor : Nat)
    (half : turnout = 2 * inFavor) : ¬ recallMajorities registered turnout inFavor := by
  intro accepted
  exact (Nat.lt_irrefl turnout) (half ▸ accepted.2)

example : recallMajorities 100 60 31 := by unfold recallMajorities; decide
example : ¬ recallMajorities 100 50 40 := by unfold recallMajorities; decide
```

</details>

### [广西壮族自治区林木种苗条例](https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d)

索引公布日 2021-07-28，施行日 2021-09-01。

> 第十条　单位和个人因林业主管部门建立林木种质资源库、种质资源保护区、种质资源保护地等而减少经济收入的，批准建立的林业主管部门应当按照国家和自治区有关规定给予经济补偿。

[第 10 条 · 设立保护场所导致收入减少的经济补偿 · 查看 Lean 形式化](广西壮族自治区林木种苗条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立保护场所导致收入减少的经济补偿。单位或个人因林业主管部门建立条文所述场所而减少经济收入时，由批准建立的林业主管部门依法给予经济补偿。 -/
def compensationRequired (qualifyingSiteEstablished incomeReduced causedByEstablishment : Bool) : Bool :=
  qualifyingSiteEstablished && incomeReduced && causedByEstablishment

theorem noCompensationWithoutCausation (site reduction : Bool) :
    compensationRequired site reduction false = false := by
  simp [compensationRequired]

example : compensationRequired true true true = true := by decide
example : compensationRequired true true false = false := by decide
```

</details>

> 第二十四条　通过网络销售林木种苗的，经营者应当在其首页显著位置持续公示营业执照、生产经营许可证或者备案文件，向购买者提供林木种苗的标签、使用说明、检疫证书等信息。公示的信息发生变更的，应当及时更新。

[第 24 条 · 网络销售经营者的信息公示和提供义务 · 查看 Lean 形式化](广西壮族自治区林木种苗条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络销售经营者的信息公示和提供义务。首页显著位置应持续公示营业执照及生产经营许可证或备案文件，并向购买者提供种苗相关信息。公示信息变更应及时更新。 -/
def onlineDisclosureComplete
    (prominentContinuousHomepage businessLicense permit filing buyerInformation changed updated : Bool) : Bool :=
  prominentContinuousHomepage && businessLicense && (permit || filing) &&
    buyerInformation && (!changed || updated)

theorem filingSatisfiesPermitDisclosure (permit : Bool) :
    onlineDisclosureComplete true true permit true true false false = true := by
  simp [onlineDisclosureComplete]

example : onlineDisclosureComplete true true false true true true true = true := by decide
example : onlineDisclosureComplete true true true false true true false = false := by decide
```

</details>

### [广西壮族自治区柑橘黄龙病防控规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6)

索引公布日 2019-09-27，施行日 2019-11-01。

> 第十一条　自治区人民政府和柑橘产区设区的市、县级人民政府应当逐步建立柑橘黄龙病防控政策性保险制度，鼓励和支持保险机构开展柑橘黄龙病防控相关保险业务，鼓励和支持柑橘种植者和柑橘种苗繁育者参加保险。

[第 11 条 · 政策性保险制度的政府主体 · 查看 Lean 形式化](广西壮族自治区柑橘黄龙病防控规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策性保险制度的政府主体。自治区政府及柑橘产区设区的市、县政府应逐步建立政策性保险制度。 -/
def insuranceSystemDuty (autonomousRegionGovernment cityWithDistricts countyGovernment producingArea : Bool) : Bool :=
  autonomousRegionGovernment || ((cityWithDistricts || countyGovernment) && producingArea)

theorem localInsuranceDutyInProducingArea (cityWithDistricts countyGovernment : Bool) :
    insuranceSystemDuty false cityWithDistricts countyGovernment true =
      (cityWithDistricts || countyGovernment) := by
  simp [insuranceSystemDuty]

example : insuranceSystemDuty true false false false = true := by decide
example : insuranceSystemDuty false true false false = false := by decide
```

</details>

> 第二十条　柑橘产区县级以上人民政府对因柑橘黄龙病自然灾害遭受损失的柑橘种植者和柑橘种苗繁育者,应当采取必要的措施扶持其灾后恢复生产。

[第 20 条 · 灾后恢复生产扶持义务 · 查看 Lean 形式化](广西壮族自治区柑橘黄龙病防控规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灾后恢复生产扶持义务。柑橘产区县级以上政府应扶持因规定的自然灾害遭受损失的柑橘种植者或种苗繁育者恢复生产。 -/
def recoverySupportDuty (countyOrAbove producingArea coveredDisasterLoss grower seedlingProducer : Bool) : Bool :=
  countyOrAbove && producingArea && coveredDisasterLoss && (grower || seedlingProducer)

theorem eitherProducerRoleQualifies (grower seedlingProducer : Bool) :
    recoverySupportDuty true true true grower seedlingProducer = (grower || seedlingProducer) := by
  rfl

example : recoverySupportDuty true true true false true = true := by decide
example : recoverySupportDuty true true false true false = false := by decide
```

</details>

### [广西壮族自治区档案管理条例](https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5)

索引公布日 2025-07-23，施行日 2025-10-01。

> 第十三条　机关、团体、企业事业单位和其他组织应当按照国家有关规定定期向有关档案馆移交档案，档案馆不得拒绝接收。对不符合移交标准的档案，档案馆应当一次性提出补充完善要求，有关单位应当予以配合。
> 机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当向有关单位或者档案馆移交档案。国有企业资产与产权发生变动时，应当按照国家和自治区有关规定，编制档案处置方案，妥善做好档案的处置工作，确保档案的完整与安全。

[第 13 条 · 第一款不符合移交标准的档案 · 查看 Lean 形式化](广西壮族自治区档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款不符合移交标准的档案。档案馆不得拒绝接收，且应一次性提出补充完善要求，有关单位应予配合。 -/
def NonstandardTransferCompliant (refused requestedOnce unitCooperated : Bool) : Prop :=
  refused = false ∧ requestedOnce = true ∧ unitCooperated = true

theorem refusal_fails_nonstandard_transfer (requestedOnce unitCooperated : Bool) :
    ¬ NonstandardTransferCompliant true requestedOnce unitCooperated := by
  intro h
  cases h.1

example : NonstandardTransferCompliant false true true := by
  unfold NonstandardTransferCompliant
  decide

example : ¬ NonstandardTransferCompliant false true false := by
  unfold NonstandardTransferCompliant
  decide
```

</details>

> 第十七条　档案馆和机关、团体、企业事业单位以及其他组织委托档案整理、寄存、开发利用和数字化等服务的，应当与符合条件的档案服务企业签订委托协议，约定服务的范围、质量、技术标准和保密要求等内容，对受托方的服务进行全程监督和指导，确保档案安全和服务质量。

[第 17 条 · 档案服务委托协议及委托方监督指导 · 查看 Lean 形式化](广西壮族自治区档案管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案服务委托协议及委托方监督指导。委托服务时应与符合条件的档案服务企业签订协议，约定服务范围、质量、技术标准和保密要求，并全程监督和指导。 -/
def ArchiveServiceRequirements
    (eligible signed scope quality technicalStandards confidentiality supervised guided : Bool) :
    Prop :=
  eligible = true ∧ signed = true ∧ scope = true ∧ quality = true ∧
    technicalStandards = true ∧ confidentiality = true ∧ supervised = true ∧ guided = true

theorem missing_supervision_fails_entrustment (guided : Bool) :
    ¬ ArchiveServiceRequirements true true true true true true false guided := by
  intro h
  cases h.2.2.2.2.2.2.1

example : ArchiveServiceRequirements true true true true true true true true := by
  unfold ArchiveServiceRequirements
  decide

example : ¬ ArchiveServiceRequirements true true true true true false true true := by
  unfold ArchiveServiceRequirements
  decide
```

</details>

### [广西壮族自治区梧州骑楼文化街区保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834)

索引公布日 2014-03-27。

> 第九条　骑楼街区保护总体规划由梧州市人民政府组织编制，报自治区人民政府审批。详细规划由梧州市人民政府住房和城乡建设主管部门组织编制，报梧州市人民政府审批，并向社会公布。
> 经批准的骑楼街区的总体规划和详细规划，任何单位和个人不得擅自修改。确需修改的，应当依照原审批程序办理。

[第 9 条 · 第二款已批准规划的修改 · 查看 Lean 形式化](广西壮族自治区梧州骑楼文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款已批准规划的修改。已批准的保护总体规划和详细规划确需修改时，应依照原审批程序办理 -/
def approvedPlanAmendmentComplies (needsAmendment originalProcedure : Bool) : Bool :=
  needsAmendment && originalProcedure

theorem approvedPlanAmendmentRequiresOriginalProcedure (needsAmendment : Bool) :
    approvedPlanAmendmentComplies needsAmendment false = false := by
  cases needsAmendment <;> rfl

example : approvedPlanAmendmentComplies true true = true := by decide
example : approvedPlanAmendmentComplies true false = false := by decide
example : approvedPlanAmendmentComplies false true = false := by decide
```

</details>

> 第十四条　骑楼街区建筑物所有权人确不具备维护和修缮能力的，梧州市人民政府应当给予适当补助；愿意迁出骑楼街区外居住的，政府可以采取收购、置换产权等方式予以保护利用。
> 出售由政府给予维护和修缮补助的骑楼建筑，在同等条件下，政府可以优先收购。
> 鼓励和支持单位和个人以各种形式投资或者购买骑楼建筑物，对骑楼建筑物进行保护利用。

[第 14 条 · 第二款政府优先收购 · 查看 Lean 形式化](广西壮族自治区梧州骑楼文化街区保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款政府优先收购。出售获政府维护和修缮补助的骑楼建筑时，在同等条件下政府可以优先收购 -/
def governmentPriorityPurchase (forSale subsidized equalTerms : Bool) : Bool :=
  forSale && subsidized && equalTerms

theorem subsidizedSalePriorityUnderEqualTerms (equalTerms : Bool) :
    governmentPriorityPurchase true true equalTerms = equalTerms := by
  rfl

example : governmentPriorityPurchase true true true = true := by decide
example : governmentPriorityPurchase true false true = false := by decide
example : governmentPriorityPurchase true true false = false := by decide
```

</details>

### [广西壮族自治区森林和野生动物类型自然保护区管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第三条　建立自然保护区，应当按照下列规定报请批准：
> （一）国家自然保护区由自治区人民政府报国务院批准；
> （二）自治区自然保护区由自治区林业主管部门报自治区人民政府批准；
> （三）市、县、自治县自然保护区分别由市、县、自治县林业主管部门报本级人民政府审核后，再报自治区人民政府批准。

[第 3 条 · 自然保护区分级设立 · 查看 Lean 形式化](广西壮族自治区森林和野生动物类型自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然保护区分级设立。国家级、自治区级及市县级保护区分别适用不同报批路径。 -/
inductive ReserveLevel where
  | national | autonomousRegion | cityOrCounty

def establishmentApproved (level : ReserveLevel)
    (regionGovernmentSubmitted regionForestrySubmitted localForestrySubmitted
      localGovernmentReviewed stateCouncilApproved regionGovernmentApproved : Bool) : Bool :=
  match level with
  | .national => regionGovernmentSubmitted && stateCouncilApproved
  | .autonomousRegion => regionForestrySubmitted && regionGovernmentApproved
  | .cityOrCounty =>
      localForestrySubmitted && localGovernmentReviewed && regionGovernmentApproved

theorem localReserveRequiresReviewAndApproval
    (submitted reviewed approved : Bool)
    (h : establishmentApproved .cityOrCounty false false submitted reviewed false approved = true) :
    reviewed = true ∧ approved = true := by
  cases submitted <;> cases reviewed <;> cases approved <;> simp_all [establishmentApproved]

example : establishmentApproved .national true false false false true false = true := by decide
example : establishmentApproved .cityOrCounty false false true false false true = false := by decide
```

</details>

> 第九条　自然保护区的解除或者变动级别、调整范围、改变隶属关系的，必须报经原审批机关批准，并报上一级林业主管部门备案。

[第 9 条 · 自然保护区撤销与变动手续 · 查看 Lean 形式化](广西壮族自治区森林和野生动物类型自然保护区管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然保护区撤销与变动手续。解除、变动级别、调整范围或者改变隶属关系，均须经原审批机关批准并向上一级林业主管部门备案。 -/
inductive ReserveChange where
  | removal | changeLevel | alterExtent | changeAffiliation

def changeProcedureComplete (change : ReserveChange)
    (originalAuthorityApproved higherForestryFiled : Bool) : Bool :=
  match change with
  | .removal | .changeLevel | .alterExtent | .changeAffiliation =>
      originalAuthorityApproved && higherForestryFiled

theorem approvalAloneDoesNotCompleteChange (change : ReserveChange) :
    changeProcedureComplete change true false = false := by
  cases change <;> rfl

example : changeProcedureComplete .alterExtent true true = true := by decide
example : changeProcedureComplete .changeAffiliation false true = false := by decide
```

</details>

### [广西壮族自治区森林防火条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e)

索引公布日 2016-07-21。

> 第四条　森林防火工作实行各级人民政府行政首长负责制。
> 各级人民政府应当建立健全森林防火工作责任制和绩效考核制度。
> 县级以上人民政府应当将森林防火基础设施建设纳入国民经济和社会发展规划与年度计划，将森林防火经费列入本级预算。

[第 4 条 · 第四条第三款 · 查看 Lean 形式化](广西壮族自治区森林防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条第三款。县级以上人民政府须同时落实规划、年度计划和本级预算要求。 -/
def article4RequirementsMet (countyOrAbove inDevelopmentPlan inAnnualPlan inBudget : Bool) : Bool :=
  !countyOrAbove || (inDevelopmentPlan && inAnnualPlan && inBudget)

theorem article4_missing_budget (development annual : Bool) :
    article4RequirementsMet true development annual false = false := by
  cases development <;> cases annual <;> decide

example : article4RequirementsMet true true true true = true := by decide
example : article4RequirementsMet true true false true = false := by decide
```

</details>

> 第八条　森林防火工作涉及两个以上行政区域的，有关地方人民政府应当确定森林防火联防区域，建立联防机制和制度，开展联防工作。

[第 8 条 · 第八条 · 查看 Lean 形式化](广西壮族自治区森林防火条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条。森林防火工作涉及两个以上行政区域时，有关地方政府须确定联防区域，并建立联防机制和制度、开展联防工作。 -/
def article8RequirementsMet (regions : Nat)
    (areaSet mechanismEstablished systemEstablished workCarriedOut : Bool) : Bool :=
  decide (regions < 2) ||
    (areaSet && mechanismEstablished && systemEstablished && workCarriedOut)

theorem article8_two_regions_require_joint_work :
    article8RequirementsMet 2 true true true false = false := by decide

example : article8RequirementsMet 2 true true true true = true := by decide
example : article8RequirementsMet 3 true false true true = false := by decide
example : article8RequirementsMet 1 false false false false = true := by decide
```

</details>

### [广西壮族自治区殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72)

索引公布日 2021-05-26，施行日 2021-05-26。

> 第十条　死亡者的遗体在殡仪馆的存放期不得超过7日。遗体需要延期存放的，应当在存放之日起7日内向殡仪馆办理申请延期存放手续，延期存放期不得超过30日；因特殊情况延期存放期需超过30日的，须经殡仪馆所在地民政部门批准。遗体延期存放费用由延期存放申请人支付。
> 凡不按前款规定办理延期存放批准手续的，殡仪馆应当将遗体在准予存放期限期满后火化。

[第 10 条 · 遗体延期存放手续 · 查看 Lean 形式化](广西壮族自治区殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗体延期存放手续。需要延长存放时，申请须在存放之日起七日内提出；延期超过三十日还须有特殊情况并获所在地民政部门批准。 -/
def storageExtensionMeetsConditions (applicationDay extensionDays : Nat)
    (specialCircumstances localCivilAffairsApproved : Prop) : Prop :=
  applicationDay ≤ 7 ∧
    (extensionDays ≤ 30 ∨ (specialCircumstances ∧ localCivilAffairsApproved))

theorem longStorageRequiresApproval
    {applicationDay extensionDays : Nat} {specialCircumstances localCivilAffairsApproved : Prop}
    (long : 30 < extensionDays)
    (valid : storageExtensionMeetsConditions applicationDay extensionDays
      specialCircumstances localCivilAffairsApproved) : localCivilAffairsApproved := by
  rcases valid.2 with ordinary | exceptional
  · exact False.elim (Nat.not_lt_of_ge ordinary long)
  · exact exceptional.2

example : storageExtensionMeetsConditions 7 30 False False := by
  unfold storageExtensionMeetsConditions
  decide

example : ¬ storageExtensionMeetsConditions 7 31 True False := by
  unfold storageExtensionMeetsConditions
  decide

example : ¬ storageExtensionMeetsConditions 8 31 True True := by
  unfold storageExtensionMeetsConditions
  decide
```

</details>

> 第二十二条　严格限制公墓墓穴占地面积和使用年限。公墓内埋葬骨灰的墓穴用地面积不得超过1平方米，埋葬遗体的墓穴用地面积不得超过3平方米。公墓墓穴使用期限以20年为一个周期，逾期需保留的，应当重新办理使用手续。

[第 22 条 · 公墓墓穴面积和续用 · 查看 Lean 形式化](广西壮族自治区殡葬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓墓穴面积和续用。以平方厘米表示面积。骨灰墓穴上限为一平方米，遗体墓穴上限为三平方米；超过二十年周期仍需保留时应重新办理使用手续。 -/
def cemeteryPlotMeetsConditions (ashes : Bool) (squareCentimeters years : Nat)
    (renewed : Prop) : Prop :=
  squareCentimeters ≤ (if ashes then 10000 else 30000) ∧
    (years ≤ 20 ∨ renewed)

theorem retentionAfterCycleRequiresRenewal
    {ashes : Bool} {squareCentimeters years : Nat} {renewed : Prop}
    (expired : 20 < years)
    (valid : cemeteryPlotMeetsConditions ashes squareCentimeters years renewed) :
    renewed := by
  rcases valid.2 with withinCycle | renewal
  · exact False.elim (Nat.not_lt_of_ge withinCycle expired)
  · exact renewal

example : cemeteryPlotMeetsConditions true 10000 20 False := by
  unfold cemeteryPlotMeetsConditions
  decide

example : ¬ cemeteryPlotMeetsConditions true 10001 20 False := by
  unfold cemeteryPlotMeetsConditions
  decide

example : ¬ cemeteryPlotMeetsConditions false 30000 21 False := by
  unfold cemeteryPlotMeetsConditions
  decide
```

</details>

### [广西壮族自治区民兵预备役工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc)

索引公布日 2010-09-29。

> 第八条　各级人民政府和企业、事业单位应当把民兵、预备役人员的政治教育纳入全民国防教育计划，保证人员、时间、内容的落实。

[第 8 条 · 政治教育计划及落实要求 · 查看 Lean 形式化](广西壮族自治区民兵预备役工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政治教育计划及落实要求。各级人民政府和企业、事业单位将政治教育纳入全民国防教育计划，并保证人员、时间和内容落实。 -/
def educationPlanComplete (included staff time content : Bool) : Bool :=
  included && staff && time && content

theorem educationPlanRequiresAll (staff time content : Bool) :
    educationPlanComplete true staff time content = true ↔
      staff = true ∧ time = true ∧ content = true := by
  cases staff <;> cases time <;> cases content <;> decide

example : educationPlanComplete true true true true = true := by decide
example : educationPlanComplete true true false true = false := by decide
```

</details>

> 第九条　各级人民政府和企业、事业单位应当围绕经济建设开展民兵、预备役工作，组织发动民兵、预备役人员带头发展生产和扶贫帮困，主动承担急难险重任务。

[第 9 条 · 经济建设事项中的生产和扶贫帮困 · 查看 Lean 形式化](广西壮族自治区民兵预备役工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济建设事项中的生产和扶贫帮困。仅刻画经济建设相关的组织发动事项，生产发展和扶贫帮困均列为要求。 -/
def civilDevelopmentComplete (production povertyRelief : Bool) : Bool :=
  production && povertyRelief

theorem civilDevelopmentIncludesBoth (production povertyRelief : Bool) :
    civilDevelopmentComplete production povertyRelief = true ↔
      production = true ∧ povertyRelief = true := by
  cases production <;> cases povertyRelief <;> decide

example : civilDevelopmentComplete true true = true := by decide
example : civilDevelopmentComplete true false = false := by decide
```

</details>

### [广西壮族自治区民用建筑节能条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第七条　县级以上人民政府住房城乡建设主管部门应当参与固定资产投资项目中的民用建筑节能评估文件审查工作。经审查不符合民用建筑节能强制性标准的，建设单位不得开工建设；已经建成的，不得投入生产、使用。政府投资项目不符合节能强制性标准的，依法负责项目审批的机关不得批准建设。

[第 7 条 · 第七条第二、三句 · 查看 Lean 形式化](广西壮族自治区民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第二、三句。经审查不符合民用建筑节能强制性标准的项目，按建设阶段适用开工或投产使用禁令。政府投资项目不符合节能强制性标准的，审批机关不得批准建设。 -/
structure Art7Restrictions where
  barStart : Bool
  barOperationOrUse : Bool
  barApproval : Bool
  deriving DecidableEq

def art7Restrictions (reviewFoundNoncompliance completed governmentInvestment energyNoncompliance : Bool) :
    Art7Restrictions :=
  ⟨reviewFoundNoncompliance && !completed, reviewFoundNoncompliance && completed,
    governmentInvestment && energyNoncompliance⟩

theorem reviewedPublicProjectRestrictions (completed : Bool) :
    art7Restrictions true completed true true = ⟨!completed, completed, true⟩ := by
  cases completed <;> rfl

example : art7Restrictions true false true true = ⟨true, false, true⟩ := by decide
example : art7Restrictions false true true false = ⟨false, false, false⟩ := by decide
```

</details>

> 第二十七条　城市规划区内新建民用建筑应当按照绿色建筑标准进行建设。
> 使用财政性资金投资建设的国家机关办公建筑和大型公共建筑应当按照二星级以上绿色建筑标准进行建设。
> 鼓励其他民用建筑按照绿色建筑标准进行建设。

[第 27 条 · 第二十七条第二句 · 查看 Lean 形式化](广西壮族自治区民用建筑节能条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第二句。使用财政性资金投资建设的国家机关办公建筑和大型公共建筑，应当达到二星级以上绿色建筑标准。 -/
def art27StarRequirementMet
    (fiscalFunds governmentOffice largePublic : Bool) (stars : Nat) : Prop :=
  (fiscalFunds = true ∧ (governmentOffice = true ∨ largePublic = true)) → 2 ≤ stars

theorem fundedLargePublicBuildingStarThreshold (office : Bool) (stars : Nat) :
    art27StarRequirementMet true office true stars ↔ 2 ≤ stars := by
  constructor
  · intro meets
    exact meets ⟨rfl, Or.inr rfl⟩
  · intro starsMeet _
    exact starsMeet

example : art27StarRequirementMet true false true 2 := by
  unfold art27StarRequirementMet
  decide

example : ¬ art27StarRequirementMet true true false 1 := by
  unfold art27StarRequirementMet
  decide
```

</details>

### [广西壮族自治区气象条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第十五条　广播、电视、报纸、电信、信息网络等公众媒体和信息服务单位向社会传播气象预报和灾害性天气警报等气象信息，必须使用气象主管机构所属的气象台站提供的适时气象信息，不得更改其内容，并标明气象台站名称和发布时间。
> 公众媒体和信息服务单位通过传播、转播气象信息获得的收益，应当按照国家或者自治区的规定提取，用于发展气象事业。

[第 15 条 · 公众媒体和信息服务单位向社会传播气象信息 · 查看 Lean 形式化](广西壮族自治区气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众媒体和信息服务单位向社会传播气象信息。采用气象主管机构所属气象台站提供的适时信息、保持原文内容，并标明台站名称及发布时间。 -/
def publicWeatherDisseminationComplies
    (timelyFromAffiliatedStation unchanged stationNamed releaseTimeShown : Bool) : Bool :=
  timelyFromAffiliatedStation && unchanged && stationNamed && releaseTimeShown

theorem missingReleaseTimePreventsCompliantDissemination
    (source unchanged named : Bool) :
    publicWeatherDisseminationComplies source unchanged named false = false := by
  simp [publicWeatherDisseminationComplies]

example : publicWeatherDisseminationComplies true true true true = true := by decide
example : publicWeatherDisseminationComplies true false true true = false := by decide
```

</details>

> 第十六条　新闻报道、商业宣传等需要引用气象信息的，必须使用气象主管机构所属气象台站提供或者经气象主管机构审定的资料。不得虚拟气象信息制造商业效应或者新闻效应。

[第 16 条 · 新闻报道、商业宣传等对气象信息的引用 · 查看 Lean 形式化](广西壮族自治区气象条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻报道、商业宣传等对气象信息的引用。资料可以由气象主管机构所属气象台站提供，也可以由气象主管机构审定。不得虚拟气象信息制造商业效应或者新闻效应。 -/
def weatherCitationComplies
    (fromAffiliatedStation approvedByAuthority fabricatedForEffect : Bool) : Bool :=
  (fromAffiliatedStation || approvedByAuthority) && !fabricatedForEffect

theorem noAcceptedSourcePreventsCompliantCitation (fabricated : Bool) :
    weatherCitationComplies false false fabricated = false := by
  simp [weatherCitationComplies]

example : weatherCitationComplies false true false = true := by decide
example : weatherCitationComplies true false true = false := by decide
```

</details>

### [广西壮族自治区气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2)

索引公布日 2026-03-25，施行日 2026-06-01。

> 第十一条　新建、改建、扩建机场、铁路、高速公路、大型桥隧、配置大型港口机械的港口以及人工运河、航道等大型交通设施和项目，应当完善防范暴雨（雪）、雷电、大风等气象灾害的设计和论证，将气象灾害监测、预警设施纳入建设项目统一建设。

[第 11 条 · 大型交通设施新建、改建、扩建 · 查看 Lean 形式化](广西壮族自治区气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型交通设施新建、改建、扩建。同时要求防灾设计与论证，并将监测与预警设施纳入统一建设。 -/
def article11Compliant (largeTransport newOrAlteredOrExpanded design review monitoring warning : Bool) :
    Prop :=
  (largeTransport = true ∧ newOrAlteredOrExpanded = true) →
    design = true ∧ review = true ∧ monitoring = true ∧ warning = true

theorem coveredTransportRequiresAll {design review monitoring warning : Bool} :
    article11Compliant true true design review monitoring warning ↔
      design = true ∧ review = true ∧ monitoring = true ∧ warning = true := by
  simp [article11Compliant]

example : article11Compliant true true true true true true := by
  simp [article11Compliant]
example : ¬ article11Compliant true true true true true false := by
  simp [article11Compliant]
```

</details>

> 第二十一条　县级以上人民政府应当根据气象灾害防御的需要，加强气象监测设施建设与维护，完善气象灾害监测体系，加强跨部门、跨地区信息共享。
> 气象监测设施应当符合国家气象技术标准、规范和规程，按照规定进行计量检定，确保监测数据准确。
> 气象监测设施实行统一规划、建设和管理，具体办法由自治区气象主管机构会同有关部门提出，报自治区人民政府批准并公布实施。

[第 21 条 · 气象监测设施技术与计量管理 · 查看 Lean 形式化](广西壮族自治区气象灾害防御条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象监测设施技术与计量管理。监测设施既应符合国家气象技术标准、规范和规程，也应按照规定进行计量检定。 -/
def article21TechnicalCompliance (technicalStandards verifiedAsRequired : Bool) : Prop :=
  technicalStandards = true ∧ verifiedAsRequired = true

theorem missingVerificationFails (technicalStandards : Bool) :
    ¬ article21TechnicalCompliance technicalStandards false := by
  simp [article21TechnicalCompliance]

example : article21TechnicalCompliance true true := by
  simp [article21TechnicalCompliance]
example : ¬ article21TechnicalCompliance false true := by
  simp [article21TechnicalCompliance]
```

</details>

### [广西壮族自治区水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第九条　水利工程管理设施应当与主体工程同时建设；未按照批复建设的，不得组织工程竣工验收。

[第 9 条 · 水利工程管理设施的建设和竣工验收 · 查看 Lean 形式化](广西壮族自治区水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程管理设施的建设和竣工验收。管理设施须与主体工程同时建设。未按批复建设时，不得组织竣工验收。 -/
def facilityConstructionComplies (builtConcurrently : Bool) : Bool :=
  builtConcurrently

def completionInspectionBarred (builtAsApproved : Bool) : Bool :=
  !builtAsApproved

theorem concurrentConstructionDoesNotCureDeviation :
    facilityConstructionComplies true = true ∧ completionInspectionBarred false = true :=
  ⟨rfl, rfl⟩

example : completionInspectionBarred true = false := rfl
example : facilityConstructionComplies false = false := rfl
```

</details>

> 第十条　水利工程建设项目应当按照国家和自治区有关水利工程验收的规定进行验收。未经验收或者验收不合格的，不得交付使用。

[第 10 条 · 水利工程建设项目交付使用 · 查看 Lean 形式化](广西壮族自治区水利工程管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程建设项目交付使用。项目未经验收或者验收不合格时，不得交付使用。 -/
inductive AcceptanceStatus where
  | pending
  | failed
  | passed

def deliveryBarred : AcceptanceStatus → Bool
  | .pending | .failed => true
  | .passed => false

theorem pendingAndFailedAcceptanceBarDelivery :
    deliveryBarred .pending = true ∧ deliveryBarred .failed = true :=
  ⟨rfl, rfl⟩

example : deliveryBarred .pending = true := rfl
example : deliveryBarred .passed = false := rfl
```

</details>

### [广西壮族自治区水文条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第十二条　申请在国家基本水文测站覆盖区域设立专用水文测站的，应当提交下列材料：
> （一）申请文件；
> （二）设立专用水文测站基本情况的说明；
> （三）国家和自治区规定的其他材料。

[第 12 条 · 国家基本水文测站覆盖区域内的专用水文测站设立申请 · 查看 Lean 形式化](广西壮族自治区水文条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家基本水文测站覆盖区域内的专用水文测站设立申请。应提交申请文件、设站基本情况说明及国家和自治区规定的其他材料。 -/
def applicationMaterials (application stationDescription otherRequired : Bool) : Bool :=
  application && stationDescription && otherRequired

theorem applicationMaterialsComponents (application stationDescription otherRequired : Bool)
    (h : applicationMaterials application stationDescription otherRequired = true) :
    application = true ∧ stationDescription = true ∧ otherRequired = true := by
  cases application <;> cases stationDescription <;> cases otherRequired <;>
    simp_all [applicationMaterials]

example : applicationMaterials true true true = true := by decide
example : applicationMaterials true false true = false := by decide
```

</details>

> 第十五条　专用水文测站开展监测工作应当具备以下条件：
> （一）具有开展水文监测工作必要的场地和基础设施；
> （二）具有必需的水文监测专用技术装备和计量器具；
> （三）具有相应专业的技术人员。

[第 15 条 · 专用水文测站开展监测工作的条件 · 查看 Lean 形式化](广西壮族自治区水文条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专用水文测站开展监测工作的条件。应具备必要场地和基础设施、必需技术装备和计量器具以及相应专业技术人员。 -/
def monitoringConditions (site infrastructure equipment instruments personnel : Bool) : Bool :=
  site && infrastructure && equipment && instruments && personnel

theorem monitoringWithoutMeasuringInstruments (site infrastructure equipment personnel : Bool) :
    monitoringConditions site infrastructure equipment false personnel = false := by
  simp [monitoringConditions]

example : monitoringConditions true true true true true = true := by decide
example : monitoringConditions true true true true false = false := by decide
```

</details>

### [广西壮族自治区水能资源开发利用管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十五条　水能资源开发利用项目可以转让。未动工或者虽已动工但投入资金未达到建设项目总投资额的百分之二十五的，不得转让。
> 水能资源开发利用项目业主转让水能资源开发利用项目，应当自签订转让合同之日起三十日内到有管理权限的水行政主管部门办理变更手续。

[第 15 条 · 水能资源项目转让及变更 · 查看 Lean 形式化](广西壮族自治区水能资源开发利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水能资源项目转让及变更。项目须已动工且投入资金至少达到总投资额的百分之二十五，转让合同签订后三十日内办理变更。 -/
def transferAndChange (started : Bool) (invested total elapsedDays : Nat) : Prop :=
  started = true ∧ total ≤ 4 * invested ∧ elapsedDays ≤ 30

theorem transferAndChangeConditions (started : Bool) (invested total elapsedDays : Nat)
    (h : transferAndChange started invested total elapsedDays) :
    started = true ∧ total ≤ 4 * invested ∧ elapsedDays ≤ 30 := h

example : transferAndChange true 25 100 30 := by unfold transferAndChange; decide
example : ¬ transferAndChange false 25 100 30 := by unfold transferAndChange; decide
example : ¬ transferAndChange true 24 100 30 := by unfold transferAndChange; decide
example : ¬ transferAndChange true 25 100 31 := by unfold transferAndChange; decide
```

</details>

> 第十九条　水能资源开发利用项目建设工程应当按照国家有关规定进行验收。县级以上人民政府水行政主管部门应当按照管理权限组织蓄水验收和竣工验收。
> 未经验收或者验收不合格的，不得投入生产运行。

[第 19 条 · 水能资源项目投入生产运行前的工程验收 · 查看 Lean 形式化](广西壮族自治区水能资源开发利用管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水能资源项目投入生产运行前的工程验收。未经验收或者验收不合格的项目不得投入生产运行。 -/
def barredOperation (accepted passed : Bool) : Prop :=
  accepted = false ∨ passed = false

theorem barredOperationLacksQualifiedAcceptance (accepted passed : Bool)
    (h : barredOperation accepted passed) : ¬ (accepted = true ∧ passed = true) := by
  intro ⟨ha, hp⟩
  rcases h with h | h
  · simp [ha] at h
  · simp [hp] at h

example : barredOperation false false := by unfold barredOperation; decide
example : barredOperation true false := by unfold barredOperation; decide
example : ¬ barredOperation true true := by unfold barredOperation; decide
```

</details>

### [广西壮族自治区水路运输管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第十条　自治区对从事载客十二人以下的客运船舶运输、乡镇客运渡船运输实行备案管理。
> 从事载客十二人以下的客运船舶运输、乡镇客运渡船运输的经营者，应当自开航之日起十日内向业务经营所在地县级人民政府负责水路运输管理的部门备案。
> 本条第一款、第二款所称载客十二人以下的客运船舶是指载客定额不超过十二人的载客船舶，乡镇客运渡船是指航行于乡镇、村屯渡口间的载客船舶。

[第 10 条 · 小型客运船舶与乡镇客运渡船的开航备案 · 查看 Lean 形式化](广西壮族自治区水路运输管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型客运船舶与乡镇客运渡船的开航备案。以载客定额不超过十二人或航行于乡镇、村屯渡口间为触发条件，核对开航后十日内向经营地县级主管部门备案。 -/
def openingFilingCompliant (capacity : Nat)
    (townshipFerry filedWithLocalCounty : Bool) (daysAfterOpening : Nat) : Bool :=
  !(decide (capacity ≤ 12) || townshipFerry) ||
    (filedWithLocalCounty && decide (daysAfterOpening ≤ 10))

theorem townshipFerryFilingWithinTenDays (capacity days : Nat) (filed : Bool) :
    openingFilingCompliant capacity true filed days =
      (filed && decide (days ≤ 10)) := by
  simp [openingFilingCompliant]

example : openingFilingCompliant 12 false true 10 = true := by decide
example : openingFilingCompliant 12 false true 11 = false := by decide
example : openingFilingCompliant 16 true false 10 = false := by decide
```

</details>

> 第十四条　从事载客十二人以下的客运船舶运输的经营者有下列情形之一的，应当自变更之日起十日内向原备案部门变更备案：
> （一）变更法定代表人；
> （二）变更固定的办公场所；
> （三）变更专职安全管理人员；
> （四）变更运力；
> （五）变更经营航线。

[第 14 条 · 载客定额不超过十二人的客运船舶经营变更 · 查看 Lean 形式化](广西壮族自治区水路运输管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 载客定额不超过十二人的客运船舶经营变更。核对五项变更是否触发向原备案部门办理变更备案的义务及十日时限。 -/
def passengerVesselChangeFilingCompliant (capacity : Nat)
    (legalRepresentative office fullTimeSafetyStaff carryingCapacity serviceRoute : Bool)
    (filedWithOriginalDepartment : Bool) (daysAfterChange : Nat) : Bool :=
  !(decide (capacity ≤ 12) &&
    (legalRepresentative || office || fullTimeSafetyStaff || carryingCapacity || serviceRoute)) ||
  (filedWithOriginalDepartment && decide (daysAfterChange ≤ 10))

theorem routeChangeRequiresTimelyFiling (capacity days : Nat)
    (h : capacity ≤ 12) (filed : Bool) :
    passengerVesselChangeFilingCompliant capacity false false false false true filed days =
      (filed && decide (days ≤ 10)) := by
  simp [passengerVesselChangeFilingCompliant, h]

example : passengerVesselChangeFilingCompliant 12 false true false false false true 10 = true := by decide
example : passengerVesselChangeFilingCompliant 12 false false false true false true 11 = false := by decide
example : passengerVesselChangeFilingCompliant 12 true false false false false false 1 = false := by decide
```

</details>

### [广西壮族自治区河道管理规定](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第二十四条　城市、村庄集镇建设和发展不得占用河道滩地。沿河城市规划、村庄集镇建设规划的临河界限，由河道主管机关会同城乡规划、建设等有关部门，根据下列标准确定：
> （一）有堤防的河道，在护堤地以外15至30米；
> （二）无堤防的河道，在防洪规划治导线以外30至100米；
> （三）已规划展宽的河道，在规划堤防护堤地以外15至30米。
> 编制沿河城市规划、村庄集镇建设规划时，应当事先征求河道主管机关的意见。

[第 24 条 · 第二款 · 查看 Lean 形式化](广西壮族自治区河道管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。按已规划展宽、有堤防、无堤防确定临河界限的量距基准及区间。 -/
inductive RiverBoundaryDatum where
  | currentProtectionZone
  | floodControlAlignment
  | plannedProtectionZone

def riverBoundaryDistance (widening levee : Bool) (datum : RiverBoundaryDatum)
    (meters : Nat) : Prop :=
  if widening then datum = .plannedProtectionZone ∧ 15 ≤ meters ∧ meters ≤ 30
  else if levee then datum = .currentProtectionZone ∧ 15 ≤ meters ∧ meters ≤ 30
  else datum = .floodControlAlignment ∧ 30 ≤ meters ∧ meters ≤ 100

theorem plannedWideningUsesPlannedProtectionZone (levee : Bool)
    (datum : RiverBoundaryDatum) (meters : Nat) :
    riverBoundaryDistance true levee datum meters ↔
      datum = .plannedProtectionZone ∧ 15 ≤ meters ∧ meters ≤ 30 := Iff.rfl

example : riverBoundaryDistance false false .floodControlAlignment 100 := by
  unfold riverBoundaryDistance
  simp

example : ¬ riverBoundaryDistance false true .currentProtectionZone 31 := by
  unfold riverBoundaryDistance
  simp
```

</details>

> 第二十五条　市、县以河道为边界的，在河道两岸外侧5公里以内，以及跨市、县的河道，未经有关各方达成协议或者上一级河道主管机关批准，禁止单方面修建排水、阻水、引水、蓄水工程及河道整治工程。

[第 25 条 · 全条之禁止条件 · 查看 Lean 形式化](广西壮族自治区河道管理规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条之禁止条件。市县界河两岸外侧五公里以内或跨市县河道的列明工程，单方修建须具备协议或上一级主管机关批准。 -/
def unilateralRiverProjectBarred (boundaryRiver crossesJurisdictions listedWork
    unilateral agreement higherApproval : Bool) (outsideBankMeters : Nat) : Prop :=
  ((boundaryRiver = true ∧ outsideBankMeters ≤ 5000) ∨ crossesJurisdictions = true) ∧
    listedWork = true ∧ unilateral = true ∧ agreement = false ∧ higherApproval = false

theorem crossJurisdictionProjectNeedsApprovalWithoutAgreement
    (boundaryRiver higherApproval : Bool) (meters : Nat) :
    unilateralRiverProjectBarred boundaryRiver true true true false higherApproval meters ↔
      higherApproval = false := by
  simp [unilateralRiverProjectBarred]

example : unilateralRiverProjectBarred true false true true false false 5000 := by
  simp [unilateralRiverProjectBarred]

example : ¬ unilateralRiverProjectBarred true false true true false false 5001 := by
  simp [unilateralRiverProjectBarred]
```

</details>

### [广西壮族自治区河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第十二条　下列时段为禁采期:
> （一）水位达到或者超过警戒水位时;
> （二）非渠化通航河道达到或者低于航道设计最低通航水位时;
> （三）法律法规规定禁止采砂的其他时段。

[第 12 条 · 河道禁采期 · 查看 Lean 形式化](广西壮族自治区河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道禁采期。达到警戒水位、非渠化通航河道水位不高于设计最低通航水位，或者有其他法定禁采时段，任一情形成立即属于禁采期。 -/
def closedSeason (water warningLevel minimumNavigation : Nat)
    (nonCanalizedNavigable otherStatutoryClosure : Bool) : Prop :=
  warningLevel ≤ water ∨
    (nonCanalizedNavigable = true ∧ water ≤ minimumNavigation) ∨
    otherStatutoryClosure = true

theorem warningLevelIsClosed (warningLevel minimumNavigation : Nat)
    (nonCanalizedNavigable otherStatutoryClosure : Bool) :
    closedSeason warningLevel warningLevel minimumNavigation
      nonCanalizedNavigable otherStatutoryClosure :=
  Or.inl (Nat.le_refl warningLevel)

example : closedSeason 2 10 2 true false := by unfold closedSeason; decide
example : ¬ closedSeason 2 10 2 false false := by unfold closedSeason; decide
```

</details>

> 第十七条　申请从事河道采砂的投标人、竞买人应当符合下列条件:
> （一）有依法取得的营业执照;
> （二）有符合规定的采砂作业方式;
> （三）有符合要求的采砂设备和采砂技术人员;
> （四）用船舶采砂的，船舶、船员的证书齐全;
> （五）五年内没有违法采砂记录;
> （六）法律法规规定的其他条件。

[第 17 条 · 采砂投标与竞买资格 · 查看 Lean 形式化](广西壮族自治区河道采砂管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采砂投标与竞买资格。营业执照、作业方式、设备和人员、五年内无违法记录及其他法定条件均须满足，船舶采砂另需船舶和船员证书齐全。 -/
def applicantEligible (businessLicense compliantMethod equipmentAndStaff
    usesVessel vesselAndCrewCertificates noViolationWithinFiveYears
    otherConditions : Bool) : Prop :=
  (businessLicense && compliantMethod && equipmentAndStaff &&
    (!usesVessel || vesselAndCrewCertificates) &&
    noViolationWithinFiveYears && otherConditions) = true

theorem eligibleVesselHasCertificates (license method equipment certificates clean other : Bool)
    (eligible : applicantEligible license method equipment true certificates clean other) :
    certificates = true := by
  cases certificates <;> simp [applicantEligible, Bool.and_assoc] at eligible ⊢

example : applicantEligible true true true false false true true := by unfold applicantEligible; decide
example : ¬ applicantEligible true true true true false true true := by unfold applicantEligible; decide
```

</details>

### [广西壮族自治区法律援助条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952)

索引公布日 2025-05-29，施行日 2025-09-01。

> 第二十条　法律援助机构收到法律援助申请后，根据下列情形作出处理：
> （一）申请材料齐全的，应当予以受理并出具收到申请材料的书面凭证；
> （二）申请材料不齐全的，应当一次性告知申请人需要补充的材料或者要求申请人作出说明，申请人未按照要求补充材料或者作出说明的，视为撤回申请。

[第 20 条 · 收到申请后的材料处理 · 查看 Lean 形式化](广西壮族自治区法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到申请后的材料处理。材料齐全须受理并出具书面凭证；材料不齐全须一次性告知补充要求或要求说明，未按要求处理的视为撤回。 -/
def applicationHandlingComplies
    (complete accepted writtenReceipt notifiedOnce supplemented explained withdrawn : Bool) : Prop :=
  if complete then
    accepted = true ∧ writtenReceipt = true
  else
    notifiedOnce = true ∧
      ((supplemented = false ∧ explained = false) → withdrawn = true)

theorem missingMaterialsWithoutResponseDeemedWithdrawn (withdrawn : Bool)
    (h : applicationHandlingComplies false false false true false false withdrawn) :
    withdrawn = true := by
  exact h.2 ⟨rfl, rfl⟩

example : applicationHandlingComplies false false false true false false true := by
  unfold applicationHandlingComplies
  decide
example : ¬ applicationHandlingComplies true true false false false false false := by
  unfold applicationHandlingComplies
  decide
```

</details>

> 第二十三条　法律援助机构应当自收到法律援助申请之日起五日内进行审查，作出是否给予法律援助的决定。决定不给予法律援助的，应当书面告知申请人，并说明理由。

[第 23 条 · 法律援助机构审查与拒绝告知 · 查看 Lean 形式化](广西壮族自治区法律援助条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助机构审查与拒绝告知。收到申请后五日内作出决定，决定不给予援助的应书面告知并说明理由。 -/
def reviewMeetsRequirements (days : Nat) (denied writtenNotice reasons : Bool) : Prop :=
  days ≤ 5 ∧ (denied = false ∨ (writtenNotice = true ∧ reasons = true))

theorem denialOnFifthDayRequiresNoticeAndReasons (notice reasons : Bool)
    (h : reviewMeetsRequirements 5 true notice reasons) :
    notice = true ∧ reasons = true := by
  rcases h.2 with impossible | requirements
  · cases impossible
  · exact requirements

example : reviewMeetsRequirements 5 true true true := by
  unfold reviewMeetsRequirements
  decide
example : ¬ reviewMeetsRequirements 4 true true false := by
  unfold reviewMeetsRequirements
  decide
```

</details>

### [广西壮族自治区法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c)

索引公布日 2021-09-28，施行日 2021-11-01。

> 第二十六条　充分发挥领导干部带头尊法学法守法用法对全社会的示范带动作用。建立健全领导干部集体学法制度和年度述法制度，县级以上人民政府负责本地区领导干部法治专题培训，领导班子每年应当举办两期以上法治专题讲座。建立领导干部应知应会法律法规清单制度，把尊法学法守法用法情况作为领导班子和领导干部年度考核的重要内容，不断提高领导干部运用法治思维和法治方式深化改革、推动发展、化解矛盾、维护稳定、应对风险的能力。

[第 26 条 · 领导班子年度法治专题讲座 · 查看 Lean 形式化](广西壮族自治区法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领导班子年度法治专题讲座。领导班子每年举办至少两期法治专题讲座。 -/
def annualLectureRequirement (lectures : Nat) : Prop := 2 ≤ lectures

theorem one_lecture_falls_short : ¬ annualLectureRequirement 1 := by
  unfold annualLectureRequirement
  decide

example : annualLectureRequirement 2 := by
  unfold annualLectureRequirement
  decide

example : ¬ annualLectureRequirement 0 := by
  unfold annualLectureRequirement
  decide
```

</details>

> 第四十二条　县级以上人民政府应当于每年年初向本级人民代表大会常务委员会和上一级人民政府报告上一年度法治宣传教育工作情况，接受监督检查。
> 县级以上人民代表大会常务委员会应当运用执法检查、听取和审议专项工作报告以及代表视察、专题调研、询问和质询等形式，加强对法治宣传教育工作的监督检查。
> 上级人民政府应当加强对下级人民政府法治宣传教育工作的调研、指导、督促和检查。

[第 42 条 · 县级以上人民政府年度工作报告 · 查看 Lean 形式化](广西壮族自治区法治宣传教育条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府年度工作报告。每年年初向本级人大常委会及上一级政府报告上一年度法治宣传教育工作。 -/
def annualReportMeetsRequirements
    (atStartOfYear coversPreviousYear sentToStandingCommittee sentToHigherGovernment : Bool) : Prop :=
  atStartOfYear = true ∧ coversPreviousYear = true ∧
    sentToStandingCommittee = true ∧ sentToHigherGovernment = true

theorem annual_report_reaches_both_recipients
    (atStartOfYear coversPreviousYear sentToStandingCommittee sentToHigherGovernment : Bool)
    (compliant : annualReportMeetsRequirements atStartOfYear coversPreviousYear
      sentToStandingCommittee sentToHigherGovernment) :
    sentToStandingCommittee = true ∧ sentToHigherGovernment = true :=
  compliant.2.2

example : annualReportMeetsRequirements true true true true := by
  unfold annualReportMeetsRequirements
  decide

example : ¬ annualReportMeetsRequirements true true true false := by
  unfold annualReportMeetsRequirements
  decide
```

</details>

### [广西壮族自治区海上搜寻救助条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53)

索引公布日 2006-12-01，施行日 2007-01-01。

> 第二十八条　海上搜寻救助机构应当组织开展应对不同险情的海上搜寻救助演习或者演练。海上搜寻救助演习方案应当报本级人民政府批准和上一级海上搜寻救助机构备案。

[第 28 条 · 第二句，演习方案报送 · 查看 Lean 形式化](广西壮族自治区海上搜寻救助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句，演习方案报送。海上搜寻救助演习方案须报本级人民政府批准，并报上一级海上搜寻救助机构备案。 -/
def exercisePlanSubmitted (sameLevelApproved upperAgencyFiled : Bool) : Bool :=
  sameLevelApproved && upperAgencyFiled

theorem exercisePlanHasBothClearances {approved filed : Bool}
    (h : exercisePlanSubmitted approved filed = true) : approved = true ∧ filed = true := by
  simpa [exercisePlanSubmitted] using h

example : exercisePlanSubmitted true true = true := by decide
example : exercisePlanSubmitted true false = false := by decide
```

</details>

> 第二十九条　各级人民政府应当按照分级负担的原则将海上搜寻救助应急保障资金纳入本级财政预算。
> 各级人民政府应当对当地海上搜寻救助机构的海上搜寻救助经费给予保障，以保证海上搜寻救助工作的正常开展，并可以采取多种渠道筹集海上搜寻救助经费。

[第 29 条 · 各级人民政府的预算和经费保障义务 · 查看 Lean 形式化](广西壮族自治区海上搜寻救助条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府的预算和经费保障义务。应按分级负担原则将应急保障资金列入本级财政预算，并保障当地机构的搜寻救助经费。 -/
def rescueFundingDutiesMet (budgetedByLevel localAgencySupported : Bool) : Bool :=
  budgetedByLevel && localAgencySupported

theorem fundingIncludesBudgetAndAgencySupport {budgeted supported : Bool}
    (h : rescueFundingDutiesMet budgeted supported = true) :
    budgeted = true ∧ supported = true := by
  simpa [rescueFundingDutiesMet] using h

example : rescueFundingDutiesMet true true = true := by decide
example : rescueFundingDutiesMet false true = false := by decide
```

</details>

### [广西壮族自治区海域使用管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十二条　海域属于国家所有，单位和个人使用海域，应当依法取得海域使用权。海域使用权可以通过申请批准或者招标、拍卖、挂牌方式取得。
> 工业、商业、渔业、旅游、娱乐和其他经营性项目用海或者同一海域有两个以上相同海域使用方式的意向用海人的，应当通过招标、拍卖、挂牌方式取得海域使用权，但传统赶海区、海洋保护区、有争议的海域或者涉及公共利益的海域除外。
> 海域使用权招标、拍卖、挂牌出让的具体办法由自治区人民政府另行规定。

[第 12 条 · 第二款竞争性出让路径及其四类例外 · 查看 Lean 形式化](广西壮族自治区海域使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款竞争性出让路径及其四类例外。经营性项目用海或者同一海域同一使用方式有两个以上意向用海人的，原则上应当通过招标、拍卖、挂牌取得海域使用权，四类海域除外。 -/
def requiresCompetitiveGrant (commercial : Bool) (matchingApplicants : Nat)
    (traditionalGathering conservation disputed publicInterest : Bool) : Prop :=
  (commercial = true ∨ 2 ≤ matchingApplicants) ∧
    traditionalGathering = false ∧ conservation = false ∧ disputed = false ∧
    publicInterest = false

theorem competitiveGrantForMultipleApplicants (n : Nat) (h : 2 ≤ n) :
    requiresCompetitiveGrant false n false false false false :=
  ⟨Or.inr h, rfl, rfl, rfl, rfl⟩

example : requiresCompetitiveGrant false 2 false false false false := by
  unfold requiresCompetitiveGrant
  decide

example : ¬ requiresCompetitiveGrant true 2 true false false false := by
  unfold requiresCompetitiveGrant
  decide
```

</details>

> 第三十四条　填海形成土地的使用权期限为海域使用权期限的剩余期限。剩余期限超过法律、法规规定的土地使用权最高期限的，填海形成土地的使用权期限按照法律、法规规定的土地使用权最高期限确定。

[第 34 条 · 填海形成土地的使用权期限 · 查看 Lean 形式化](广西壮族自治区海域使用管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 填海形成土地的使用权期限。期限取海域使用权剩余期限与法定土地使用权最高期限中的较小值，两项期限使用同一单位。 -/
def reclaimedLandTerm (remaining statutoryMaximum : Nat) : Nat :=
  min remaining statutoryMaximum

theorem reclaimedLandTermWhenCapped (remaining statutoryMaximum : Nat)
    (h : statutoryMaximum ≤ remaining) :
    reclaimedLandTerm remaining statutoryMaximum = statutoryMaximum :=
  Nat.min_eq_right h

example : reclaimedLandTerm 35 30 = 30 := by decide

example : reclaimedLandTerm 29 30 ≠ 30 := by decide
```

</details>

### [广西壮族自治区海洋环境保护条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第三十一条　海岸工程、海洋工程建设项目的环境保护设施，应当与主体工程同时设计、同时施工、同时投产使用，并符合经批准的环境影响评价报告书（表）的要求。
> 海洋工程的建设单位应当依法在该工程投入运行之日起三十个工作日前向原审批该工程环境影响报告书（表）的行政主管部门申请环境保护设施验收，未经验收或者验收不合格的，建设项目不得投入生产或者使用。

[第 31 条 · 海洋工程环保设施验收 · 查看 Lean 形式化](广西壮族自治区海洋环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋工程环保设施验收。投入运行前三十个工作日前向原审批部门申请，投入生产或者使用须通过验收。 -/
def marineFacilityChecks (workdaysAhead : Nat) (appliedToOriginalAuthority passedInspection : Bool) : Bool :=
  decide (30 ≤ workdaysAhead) && appliedToOriginalAuthority && passedInspection

theorem late_application_fails (d : Nat) (original passed : Bool) (h : d < 30) :
    marineFacilityChecks d original passed = false := by
  simp [marineFacilityChecks, Nat.not_le_of_gt h]

example : marineFacilityChecks 30 true true = true := by decide
example : marineFacilityChecks 45 true false = false := by decide
example : marineFacilityChecks 45 false true = false := by decide
```

</details>

> 第三十八条　海岸工程、海洋工程的环境影响评价文件经批准后，工程的性质、规模、地点、生产工艺或者拟采取的环境保护措施等发生重大改变的，建设单位应当重新报请批准该工程的环境影响评价文件。
> 海岸工程、海洋工程的环境影响评价文件自批准之日起超过五年方开工建设的，其环境影响评价文件应当在该工程开工建设前报原审批部门重新审核。

[第 38 条 · 环评文件获批后的复核程序 · 查看 Lean 形式化](广西壮族自治区海洋环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环评文件获批后的复核程序。重大改变须重新报批；批准逾五年方开工的，须在开工前报原审批部门重新审核。 -/
def eiaFollowup (majorChange overFiveYearsAtStart : Bool) (reapplied reviewedBeforeStart : Bool) : Bool :=
  (!majorChange || reapplied) && (!overFiveYearsAtStart || reviewedBeforeStart)

theorem both_eia_procedures_trigger (reapplied reviewed : Bool) :
    eiaFollowup true true reapplied reviewed = (reapplied && reviewed) := by
  rfl

example : eiaFollowup true false true false = true := by decide
example : eiaFollowup true true true false = false := by decide
example : eiaFollowup false true false true = true := by decide
```

</details>

### [广西壮族自治区消费者权益保护条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第四十七条　本自治区制定有关消费者权益的地方性法规、政府规章和地方标准，应当听取消费者和消费者权益保护委员会等组织的意见。
> 各级人民政府及有关行政部门制定供水、供电、供气、电信、电视、交通、医疗、教育、物业管理等涉及消费者权益的重大政策时，应当通过召开座谈会、听证会等形式听取消费者权益保护委员会、其他消费者组织和消费者代表的意见。出席座谈会、听证会的消费者代表人数不得少于参加会议总人数的二分之一。

[第 47 条 · 第二款消费者代表人数 · 查看 Lean 形式化](广西壮族自治区消费者权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款消费者代表人数。制定涉及消费者权益的重大政策时，座谈会、听证会的消费者代表人数不得少于总人数的一半。 -/
def consumerRepresentationMinimum (representatives attendees : Nat) : Prop :=
  attendees ≤ 2 * representatives

theorem consumerRepresentationAtExactHalf (representatives : Nat) :
    consumerRepresentationMinimum representatives (2 * representatives) := by
  exact Nat.le_refl _

example : consumerRepresentationMinimum 5 9 := by
  unfold consumerRepresentationMinimum
  decide
example : ¬ consumerRepresentationMinimum 4 9 := by
  unfold consumerRepresentationMinimum
  decide
```

</details>

> 第五十六条　各级人民法院、行政部门、消费者权益保护委员会应当建立消费者权益纠纷联合调解机制。
> 行政部门、消费者权益保护委员会主持达成的调解协议，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
> 经人民法院确认调解协议有效的，一方当事人不履行或者不适当履行的，另一方当事人可以向人民法院申请执行。

[第 56 条 · 第二款司法确认申请 · 查看 Lean 形式化](广西壮族自治区消费者权益保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款司法确认申请。由行政部门或消费者权益保护委员会主持达成的调解协议，双方认为必要时可在协议生效后三十日内共同申请司法确认。 -/
inductive MediationHost where
  | administrativeDepartment
  | consumerProtectionCommittee
  | other

def coveredMediationHost : MediationHost → Bool
  | .administrativeDepartment | .consumerProtectionCommittee => true
  | .other => false

def jointConfirmationAvailable (host : MediationHost)
    (bothConsiderNecessary jointApplication : Bool) (daysSinceEffective : Nat) : Bool :=
  coveredMediationHost host && bothConsiderNecessary && jointApplication &&
    decide (daysSinceEffective ≤ 30)

theorem jointConfirmationOnDayThirty (host : MediationHost)
    (covered : coveredMediationHost host = true) :
    jointConfirmationAvailable host true true 30 = true := by
  simp [jointConfirmationAvailable, covered]

example : jointConfirmationAvailable .consumerProtectionCommittee true true 30 = true := by decide
example : jointConfirmationAvailable .administrativeDepartment true true 31 = false := by decide
example : jointConfirmationAvailable .administrativeDepartment true false 20 = false := by decide
```

</details>

### [广西壮族自治区渔港渔业船舶管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第五条　经批准认定的渔港，应当依法制定渔港港章。
> 渔港港章按渔港隶属关系由县级以上人民政府渔业行政主管部门制定，报同级人民政府批准后颁布施行。

[第 5 条 · 经批准认定的渔港港章 · 查看 Lean 形式化](广西壮族自治区渔港渔业船舶管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准认定的渔港港章。沿渔港隶属关系由县级以上渔业行政主管部门制定，并经同级政府批准后颁布施行。 -/
def mayIssuePortCharter (recognized competentDraft sameLevelApproval : Bool) : Bool :=
  recognized && competentDraft && sameLevelApproval

theorem portCharterNeedsApproval (recognized competentDraft : Bool) :
    mayIssuePortCharter recognized competentDraft false = false := by
  cases recognized <;> cases competentDraft <;> decide

example : mayIssuePortCharter true true true = true := by decide
example : mayIssuePortCharter true false true = false := by decide
```

</details>

> 第十一条　渔港所在地人民政府应当将渔港建设纳入国民经济和社会发展计划，增加对渔港及其基础设施建设的投入。
> 渔港建设应当遵守国家和自治区的统一规划，实行谁投资谁受益的原则。鼓励中外投资者参与渔港建设；投资者的合法权益受法律保护。

[第 11 条 · 渔港建设的地方政府规划和投入 · 查看 Lean 形式化](广西壮族自治区渔港渔业船舶管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔港建设的地方政府规划和投入。渔港所在地政府应同时将建设纳入发展计划并增加渔港及其基础设施建设投入。 -/
def localPortDutiesMet (inDevelopmentPlan morePortFunding moreInfrastructureFunding : Bool) : Bool :=
  inDevelopmentPlan && morePortFunding && moreInfrastructureFunding

theorem investmentAloneInsufficient :
    localPortDutiesMet false true true = false := by decide

example : localPortDutiesMet true true true = true := by decide
example : localPortDutiesMet true true false = false := by decide
```

</details>

### [广西壮族自治区港口条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十三条　港口岸线的使用实行深水深用和节约使用的原则，保护和合理利用岸线资源。申请使用港口岸线应当符合下列条件：
> （一）符合港口规划；
> （二）建设项目具有合理性并符合国家有关技术标准、规范；
> （三）岸线使用无争议；
> （四）岸线使用不影响周边港口岸线或者航道使用；
> （五）法律、法规规定的其他条件。

[第 13 条 · 港口岸线申请 · 查看 Lean 形式化](广西壮族自治区港口条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口岸线申请。申请使用港口岸线须符合规划、项目合理性、国家技术标准规范、无争议、不影响周边岸线或航道，以及其他法定条件。 -/
def shorelineCriteria (planning reasonable technical undisputed noShorelineImpact noChannelImpact other : Prop) : Prop :=
  planning ∧ reasonable ∧ technical ∧ undisputed ∧ noShorelineImpact ∧ noChannelImpact ∧ other

theorem approvedCriteriaProtectNeighbors
    (h : shorelineCriteria p r t u s c o) : s ∧ c :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1⟩

example : shorelineCriteria True True True True True True True := by
  unfold shorelineCriteria
  decide

example : ¬ shorelineCriteria True True True True True False True := by
  unfold shorelineCriteria
  decide
```

</details>

> 第十四条　申请使用港口岸线应当提交下列材料：
> （一）港口岸线使用申请书；
> （二）申请人的相关资信证明；
> （三）具有相应资质的单位编制的建设项目工程可行性研究报告；
> （四）港口所在地发展改革部门以及海事管理机构的意见，属于内河港口岸线的需附航道管理部门的意见；
> （五）港口设施在港口规划图上的相应位置示意图；
> （六）法律、法规规定需要提交的其他材料。

[第 14 条 · 港口岸线申请材料 · 查看 Lean 形式化](广西壮族自治区港口条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口岸线申请材料。申请材料包括申请书、资信证明、合格编制单位的可研报告、发改和海事部门意见、规划图位置示意图和其他法定材料；内河岸线还需航道管理部门意见。 -/
def shorelineMaterials (inland application credit qualifiedStudy development maritime channel location other : Prop) : Prop :=
  application ∧ credit ∧ qualifiedStudy ∧ development ∧ maritime ∧ location ∧ other ∧ (inland → channel)

theorem inlandApplicationIncludesChannelOpinion
    (h : shorelineMaterials i a c s d m ch l o) (hi : i) : ch :=
  h.2.2.2.2.2.2.2 hi

example : shorelineMaterials False True True True True True False True True := by
  unfold shorelineMaterials
  decide

example : ¬ shorelineMaterials True True True True True True False True True := by
  unfold shorelineMaterials
  decide
```

</details>

### [广西壮族自治区湿地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689)

索引公布日 2014-11-28。

> 第十七条　经批准的湿地保护规划不得擅自修改、调整。确需修改、调整的，应当按照规划编制程序进行，并报原审批机关批准。

[第 17 条 · 已批准湿地保护规划的修改和调整 · 查看 Lean 形式化](广西壮族自治区湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准湿地保护规划的修改和调整。确需调整的变更应遵循规划编制程序，并报原审批机关批准。 -/
def revisionConditions (necessary followsDrafting originalApproval : Bool) : Bool :=
  necessary && followsDrafting && originalApproval

theorem revision_requires_original_approval (necessary followsDrafting : Bool) :
    revisionConditions necessary followsDrafting false = false := by
  simp [revisionConditions]

example : revisionConditions true true true = true := by decide
example : revisionConditions true false true = false := by decide
```

</details>

> 第二十三条　对具有特殊保护价值、又不具备建立湿地自然保护区或者湿地公园条件，但具备下列条件之一的湿地，可以建立湿地保护小区：
> (一)湿地生态区位比较重要；
> (二)湿地生态系统具有典型性；
> (三)受保护的野生生物物种分布相对集中。

[第 23 条 · 湿地保护小区的设立条件 · 查看 Lean 形式化](广西壮族自治区湿地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护小区的设立条件。湿地须具有特殊保护价值，同时不具备建立保护区和湿地公园的条件，并至少符合所列三项生态条件之一。 -/
def smallProtectionArea (specialValue reserveEligible parkEligible
    importantLocation typicalEcosystem concentratedSpecies : Bool) : Bool :=
  specialValue && !reserveEligible && !parkEligible &&
    (importantLocation || typicalEcosystem || concentratedSpecies)

theorem park_eligibility_excludes_small_protection_area
    (specialValue reserveEligible importantLocation typicalEcosystem concentratedSpecies : Bool) :
    smallProtectionArea specialValue reserveEligible true
      importantLocation typicalEcosystem concentratedSpecies = false := by
  simp [smallProtectionArea]

example : smallProtectionArea true false false false true false = true := by decide
example : smallProtectionArea true false false false false false = false := by decide
```

</details>

### [广西壮族自治区漓江流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177)

索引公布日 2011-11-24。

> 第三十六条　合理规划漓江沿岸餐饮项目布局，在当地人民政府划定的重点保护河段河堤、河滩、洲岛禁止经营餐饮、自助烧烤和野炊。

[第 36 条 · 重点保护河段内的活动管理 · 查看 Lean 形式化](广西壮族自治区漓江流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护河段内的活动管理。同时满足政府已划定重点保护河段、地点属于河堤河滩或洲岛、活动属于经营餐饮自助烧烤或野炊时，触发本条禁止规定。 -/
inductive RiverSite where
  | embankment | beach | island | other
  deriving DecidableEq

inductive RiverActivity where
  | catering | barbecue | outdoorCooking | other
  deriving DecidableEq

def prohibitedRiverActivity (designated : Bool) (site : RiverSite)
    (activity : RiverActivity) : Bool :=
  designated && !(decide (site = .other)) && !(decide (activity = .other))

theorem barbecueOnDesignatedIslandProhibited :
    prohibitedRiverActivity true .island .barbecue = true := by decide

example : prohibitedRiverActivity true .beach .catering = true := by decide
example : prohibitedRiverActivity false .island .outdoorCooking = false := by decide
example : prohibitedRiverActivity true .other .barbecue = false := by decide
```

</details>

> 第五十条　漓江干流和桃花江、小东江、遇龙河等主要支流两岸的建设项目应当遵守下列规定：
> （一）提交有生态评价和对策内容的环境影响评价文件；
> （二）对生态环境有影响的，制定并实施生态环境保护措施；
> （三）依法做好生态环境恢复工作。

[第 50 条 · 干流及主要支流两岸建设项目的生态要求 · 查看 Lean 形式化](广西壮族自治区漓江流域生态环境保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 干流及主要支流两岸建设项目的生态要求。适用的建设项目须提交含生态评价和对策的环评文件并依法做好生态环境恢复。有生态影响时还须制定并实施保护措施。 -/
def riverProjectMeetsArticle50
    (coveredBank hasImpact submittedAssessment lawfulRestoration plannedProtection
      implementedProtection : Bool) : Bool :=
  !coveredBank || (submittedAssessment && lawfulRestoration &&
    (!hasImpact || (plannedProtection && implementedProtection)))

theorem affectedProjectMustImplementProtection
    (assessment restoration plan implemented : Bool)
    (h : riverProjectMeetsArticle50 true true assessment restoration plan implemented = true) :
    implemented = true := by
  cases implemented <;> simp_all [riverProjectMeetsArticle50]

example : riverProjectMeetsArticle50 true true true true true false = false := by decide
example : riverProjectMeetsArticle50 true false true true false false = true := by decide
example : riverProjectMeetsArticle50 true false false true false false = false := by decide
```

</details>

### [广西壮族自治区烟草专卖管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633)

索引公布日 2016-03-31，施行日 2016-03-31。

> 第二十六条　准运证或者供货发票有下列情况之一的无效：
> （一）复印、涂改、伪造或者重复使用的；
> （二）其核定的调入、调出单位、运达地点与实际不符的；
> （三）超过核定有效期的；
> （四）超过核定数量的；
> （五）未随货同行的。

[第 26 条 · 准运证或供货发票无效情形 · 查看 Lean 形式化](广西壮族自治区烟草专卖管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准运证或供货发票无效情形。证件经复印、涂改、伪造或重复使用，核定事项与实际不符，超期、超量或未随货同行，任一情形均足以使证件无效。 -/
def transportDocumentInvalid
    (copied altered forged reused particularsMismatch expired overQuantity accompaniesGoods : Bool) : Bool :=
  copied || altered || forged || reused || particularsMismatch || expired || overQuantity ||
    !accompaniesGoods

theorem missing_accompaniment_invalidates_document
    (copied altered forged reused particularsMismatch expired overQuantity : Bool) :
    transportDocumentInvalid copied altered forged reused particularsMismatch expired overQuantity false =
      true := by
  simp [transportDocumentInvalid]

example : transportDocumentInvalid false false false false false false true true = true := by decide
example : transportDocumentInvalid false false false false false false false true = false := by decide
```

</details>

> 第二十七条　由国务院烟草专卖行政主管部门发放的烟草专卖许可证，其发放和管理办法按照国务院烟草专卖行政主管部门的规定执行。
> 由本自治区烟草专卖行政主管部门发放的许可证，烟草专卖行政主管部门对符合许可证发放条件的，应当自收到申请之日起二十日内及时发放许可证；对不符合许可证发放条件的，书面通知申请人并说明理由。

[第 27 条 · 自治区发放许可证的申请处理 · 查看 Lean 形式化](广西壮族自治区烟草专卖管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区发放许可证的申请处理。自治区发放的许可证，申请符合条件时应在收到申请后二十日内发放；不符合条件时应书面通知并说明理由。 -/
def regionalLicenseResponseComplies
    (eligible issued writtenNotice reasonsGiven : Bool) (elapsedDays : Nat) : Bool :=
  if eligible then issued && decide (elapsedDays ≤ 20) else writtenNotice && reasonsGiven

theorem day_twenty_one_exceeds_issuance_deadline
    (writtenNotice reasonsGiven : Bool) :
    regionalLicenseResponseComplies true true writtenNotice reasonsGiven 21 = false := by
  simp [regionalLicenseResponseComplies]

example : regionalLicenseResponseComplies true true false false 20 = true := by decide
example : regionalLicenseResponseComplies false false true false 0 = false := by decide
example : regionalLicenseResponseComplies false false true true 0 = true := by decide
```

</details>

### [广西壮族自治区燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第九条　设区的市、县（市）人民政府燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，结合本地实际，组织编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。
> 经批准的燃气发展规划不得擅自变更或者调整；确实需要变更或者调整的，应当按照原程序报批、备案。

[第 9 条 · 已批准燃气发展规划的变更或者调整 · 查看 Lean 形式化](广西壮族自治区燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准燃气发展规划的变更或者调整。确需变更或者调整时，应当按照原程序报批并备案。 -/
def gasPlanChangeProcedure (necessary originalApproval originalFiling : Bool) : Bool :=
  necessary && originalApproval && originalFiling

theorem gasPlanChangeRequiresFiling (necessary originalApproval : Bool) :
    gasPlanChangeProcedure necessary originalApproval false = false := by
  simp [gasPlanChangeProcedure]

example : gasPlanChangeProcedure true true true = true := by decide
example : gasPlanChangeProcedure true true false = false := by decide
```

</details>

> 第二十二条　燃气管理部门应当根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估。评估周期一般不低于二年，特殊情况下可以实施年度评估。

[第 22 条 · 管道燃气经营者中期评估周期 · 查看 Lean 形式化](广西壮族自治区燃气管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管道燃气经营者中期评估周期。按整年建模，通常不少于二年，特殊情况下可以年度评估。 -/
def gasAssessmentCycle (years : Nat) (specialCircumstances : Bool) : Prop :=
  2 ≤ years ∨ (years = 1 ∧ specialCircumstances = true)

theorem annualGasAssessmentRequiresSpecialCircumstances (specialCircumstances : Bool) :
    gasAssessmentCycle 1 specialCircumstances ↔ specialCircumstances = true := by
  simp [gasAssessmentCycle]

example : gasAssessmentCycle 2 false := by unfold gasAssessmentCycle; decide
example : gasAssessmentCycle 1 true := by unfold gasAssessmentCycle; decide
example : ¬ gasAssessmentCycle 1 false := by unfold gasAssessmentCycle; decide
```

</details>

### [广西壮族自治区爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351)

索引公布日 2021-03-26，施行日 2021-05-01。

> 第十八条　县级以上人民政府及其有关部门在制定和实施国土空间规划、环境卫生专项规划时，应当兼顾爱国卫生工作需求，将公共卫生设施建设的内容纳入规划。
> 各级人民政府应当加强公共卫生设施建设。公共卫生设施应当与项目建设工程同时设计、同时建设和验收、同时投入使用。

[第 18 条 · 第二款 · 查看 Lean 形式化](广西壮族自治区爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。公共卫生设施与项目工程在设计、建设及验收、投入使用各阶段同步。 -/
def coordinatedFacility (design construction acceptance use : Bool) : Bool :=
  design && construction && acceptance && use

theorem missingConcurrentAcceptance (design construction use : Bool) :
    coordinatedFacility design construction false use = false := by
  cases design <;> cases construction <;> cases use <;> rfl

example : coordinatedFacility true true true true = true := rfl
example : coordinatedFacility true true false true = false := rfl
```

</details>

> 第五十九条　违反本条例第四十四条第一款规定，使用自动售卖设备销售烟草制品的，由市场监督管理部门责令停止销售，没收违法所得，并处二千元以上二万元以下罚款。

[第 59 条 · 自动售卖设备销售烟草制品的处罚 · 查看 Lean 形式化](广西壮族自治区爱国卫生条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自动售卖设备销售烟草制品的处罚。自动售卖设备销售烟草制品的罚款上下限均包含端点，同时责令停止销售并没收违法所得。 -/
def vendingPenalty (stopSale confiscate : Prop) (fine : Nat) : Prop :=
  stopSale ∧ confiscate ∧ 2000 ≤ fine ∧ fine ≤ 20000

theorem penaltyAboveMaximum {stopSale confiscate : Prop} {fine : Nat}
    (above : 20000 < fine) : ¬ vendingPenalty stopSale confiscate fine := by
  intro penalty
  exact (Nat.not_lt_of_ge penalty.2.2.2) above

example : vendingPenalty True True 2000 := by unfold vendingPenalty; decide
example : ¬ vendingPenalty True True 20001 := by unfold vendingPenalty; decide
```

</details>

### [广西壮族自治区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第十二条　物业管理区域的划分遵循规划在先、有利于实施物业管理的原则，综合考虑建设用地宗地范围、物业类型、建筑物规模、共用设施设备、自然界限、社区建设等因素确定。
> 新建物业项目内住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的，可以分别划分为独立的物业管理区域。
> 已经投入使用且形成二个以上独立院落或者封闭区域的，在明确附属设施设备管理、维护责任和不影响使用功能的情况下，可以分别划分为独立的物业管理区域。

[第 12 条 · 物业管理区域的分别划分 · 查看 Lean 形式化](广西壮族自治区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域的分别划分。新建项目与已投入使用物业分别适用条文所列条件 -/
def newProjectMayDivide (differentTypes independentFacilities independentManagement : Bool) : Bool :=
  differentTypes && independentFacilities && independentManagement

def inUseMayDivide (independentAreas : Nat) (responsibilityDefined functionUnaffected : Bool) : Bool :=
  decide (2 ≤ independentAreas) && responsibilityDefined && functionUnaffected

theorem inUseRequiresTwoAreas (responsibilityDefined functionUnaffected : Bool) :
    inUseMayDivide 1 responsibilityDefined functionUnaffected = false := rfl

example : inUseMayDivide 2 true true = true := rfl
example : inUseMayDivide 3 true false = false := rfl
example : newProjectMayDivide true true true = true := rfl
example : newProjectMayDivide true false true = false := rfl
```

</details>

> 第八十七条　物业专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照相关规定以及业主大会的决定续筹。
> 国家实施专项维修资金制度之前已交付使用的物业项目、物业专项维修资金余额不足首期筹集金额百分之三十的，公共收益应当优先补足物业专项维修资金。
> 物业所有权发生转移时，交存的物业专项维修资金随物业转移。

[第 87 条 · 物业专项维修资金的续筹与公共收益优先补足 · 查看 Lean 形式化](广西壮族自治区物业管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业专项维修资金的续筹与公共收益优先补足。不足首期筹集金额百分之三十触发续筹；制度实施前已交付项目在同一余额条件下适用公共收益优先补足 -/
def balanceTriggersReplenishment (balance initialAmount : Nat) : Bool :=
  decide (10 * balance < 3 * initialAmount)

def publicIncomePriority (balance initialAmount : Nat) (deliveredBeforeSystem : Bool) : Bool :=
  deliveredBeforeSystem && balanceTriggersReplenishment balance initialAmount

theorem priorityImpliesLowBalance (balance initialAmount : Nat) (deliveredBeforeSystem : Bool)
    (h : publicIncomePriority balance initialAmount deliveredBeforeSystem = true) :
    balanceTriggersReplenishment balance initialAmount = true := by
  cases deliveredBeforeSystem <;> simp_all [publicIncomePriority]

example : publicIncomePriority 29 100 true = true := rfl
example : publicIncomePriority 30 100 true = false := rfl
example : publicIncomePriority 29 100 false = false := rfl
```

</details>

### [广西壮族自治区特种行业治安管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第九条　旅馆业由县级人民政府公安机关审查许可。符合法定条件的，自受理之日起二十个工作日内作出准予行政许可的书面决定；不符合法定条件的，依法作出不予行政许可的书面决定，并说明理由。

[第 9 条 · 旅馆业行政许可书面决定 · 查看 Lean 形式化](广西壮族自治区特种行业治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅馆业行政许可书面决定。符合法定条件时应在受理后二十个工作日内书面准予。不符合法定条件时应书面不予并说明理由。 -/
inductive LicenseOutcome where
  | grant | deny
  deriving DecidableEq

def HotelLicenseDecision (qualifies written reasons : Bool) (workdays : Nat)
    (outcome : LicenseOutcome) : Prop :=
  if qualifies then written = true ∧ outcome = .grant ∧ workdays ≤ 20
  else written = true ∧ outcome = .deny ∧ reasons = true

theorem hotelLicenseDecisionBranches :
    HotelLicenseDecision true true false 20 .grant ∧
    HotelLicenseDecision false true true 20 .deny := by
  unfold HotelLicenseDecision
  decide

example : ¬ HotelLicenseDecision true true true 21 .grant := by
  unfold HotelLicenseDecision
  decide
example : ¬ HotelLicenseDecision false true false 10 .deny := by
  unfold HotelLicenseDecision
  decide
```

</details>

> 第十条　取得《特种行业许可证》的经营者变更名称、经营场所、法定代表人或者负责人等事项或者歇业的，应当在市场监督管理部门办理变更登记或者歇业备案后三日内，向作出行政许可决定的公安机关备案。

[第 10 条 · 旅馆业经营事项变更或歇业后的备案 · 查看 Lean 形式化](广西壮族自治区特种行业治安管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅馆业经营事项变更或歇业后的备案。持证经营者变更名称、经营场所、法定代表人或负责人，或者歇业，在办理相应市场登记或备案后三日内向原许可决定机关备案。 -/
inductive HotelFilingEvent where
  | nameChange | premisesChange | legalRepresentativeChange | responsiblePersonChange | closure
  deriving DecidableEq

def HotelFilingRequired (licensed : Bool) (event : HotelFilingEvent)
    (changeRegistered closureFiled : Bool) : Prop :=
  licensed = true ∧
    (if event = .closure then closureFiled = true else changeRegistered = true)

def HotelFilingCompliant (licensed : Bool) (event : HotelFilingEvent)
    (changeRegistered closureFiled originalDecisionAuthority : Bool) (daysAfter : Nat) : Prop :=
  HotelFilingRequired licensed event changeRegistered closureFiled ∧
    originalDecisionAuthority = true ∧ daysAfter ≤ 3

theorem hotelFilingMeetsThirdDayLimit :
    HotelFilingCompliant true .nameChange true false true 3 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide

example : HotelFilingCompliant true .closure false true true 0 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide
example : ¬ HotelFilingCompliant true .premisesChange true false true 4 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide
example : ¬ HotelFilingCompliant true .closure true true false 2 := by
  unfold HotelFilingCompliant HotelFilingRequired
  decide
```

</details>

### [广西壮族自治区献血条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十八条　无偿献血的公民临床用血时，免交血液的采集、储存、分离、检验等费用。
> 无偿献血者的配偶和直系亲属临床用血时，自最近一次献血时起五年内可以按献血总量的两倍免交前款规定的费用，终生按献血总量等量免交前款规定的费用。
> 前两款规定的用血者在用血后，凭《无偿献血证》、居民身份证、用血结算单及能证明用血人与献血人之间关系的证件由原采血血站报销用血费用。

[第 18 条 · 无偿献血者配偶和直系亲属的临床用血费用 · 查看 Lean 形式化](广西壮族自治区献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血者配偶和直系亲属的临床用血费用。五年内用血按献血总量两倍计算免交限额，终生按等量计算。五年内由布尔参数表示。 -/
def familyFeeCap (donated : Nat) (withinFiveYears : Bool) : Nat :=
  if withinFiveYears then donated * 2 else donated

theorem familyFeeCap_withinFiveYears (donated : Nat) :
    familyFeeCap donated true = familyFeeCap donated false * 2 := rfl

example : familyFeeCap 400 true = 800 := rfl
example : familyFeeCap 400 false < 800 := by decide
```

</details>

> 第二十三条　违反本条例规定，伪造、涂改、出租或者转让无偿献血证书的，由县级以上人民政府卫生行政部门处以五百元以上五千元以下罚款。

[第 23 条 · 无偿献血证书违法行为的罚款金额 · 查看 Lean 形式化](广西壮族自治区献血条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血证书违法行为的罚款金额。伪造、涂改、出租或者转让证书的罚款为五百元以上、五千元以下。 -/
def certificateFineInRange (yuan : Nat) : Prop :=
  500 ≤ yuan ∧ yuan ≤ 5000

theorem certificateFine_rejectsOutside (yuan : Nat)
    (outside : yuan < 500 ∨ 5000 < yuan) : ¬ certificateFineInRange yuan := by
  intro fine
  rcases outside with tooLow | tooHigh
  · exact (Nat.not_lt_of_ge fine.1) tooLow
  · exact (Nat.not_lt_of_ge fine.2) tooHigh

example : certificateFineInRange 500 := by unfold certificateFineInRange; decide
example : ¬ certificateFineInRange 5001 := by unfold certificateFineInRange; decide
```

</details>

### [广西壮族自治区环境保护条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第十条　环境保护规划是生态环境保护和污染控制的基本依据，各种开发和建设活动应当符合环境保护规划的要求。
> 环境保护规划应当严格执行，不得擅自修改。因保护和改善环境确需修改的，县级以上人民政府生态环境主管部门应当按照原编制和批准程序办理；修改后的保护标准不得低于上级人民政府批准的环境保护规划的要求。

[第 10 条 · 环境保护规划修改 · 查看 Lean 形式化](广西壮族自治区环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境保护规划修改。因保护和改善环境确需修改的，由县级以上生态环境主管部门按原编制和批准程序办理，并维持上级批准的保护标准底线。 -/
def planAmendmentConditions (environmentalNeed competentDepartment originalProcedure : Bool)
    (approvedBaseline amendedStandard : Nat) : Prop :=
  environmentalNeed = true ∧ competentDepartment = true ∧ originalProcedure = true ∧
    approvedBaseline ≤ amendedStandard

theorem amendmentPreservesProtection {need department procedure : Bool} {baseline revised : Nat}
    (h : planAmendmentConditions need department procedure baseline revised) : baseline ≤ revised :=
  h.2.2.2

example : planAmendmentConditions true true true 5 5 := by unfold planAmendmentConditions; decide
example : ¬ planAmendmentConditions true true true 5 4 := by unfold planAmendmentConditions; decide
```

</details>

> 第三十六条　禁止在城市市区住宅楼、商住综合楼的居住功能区内，新建、扩建、改建产生油烟污染的餐饮服务业和产生环境噪声、振动污染的歌舞厅等娱乐业经营场所。商住综合楼的商业功能区内，新建、扩建、改建产生油烟污染的餐饮服务项目应当设置专用烟道，产生环境噪声、振动污染的歌舞厅等娱乐业经营场所应当符合国家规定的环境噪声标准。
> 禁止在商业经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客。

[第 36 条 · 商住综合楼商业功能区的餐饮及娱乐项目 · 查看 Lean 形式化](广西壮族自治区环境保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商住综合楼商业功能区的餐饮及娱乐项目。新建、扩建或改建项目中，产生油烟污染的餐饮项目须设专用烟道，产生环境噪声或振动污染的娱乐经营场所须符合国家环境噪声标准。 -/
def commercialProjectConditions (coveredProject oilyCatering noisyEntertainment dedicatedFlue
    nationalNoiseStandardMet : Bool) : Prop :=
  (coveredProject = true ∧ oilyCatering = true → dedicatedFlue = true) ∧
  (coveredProject = true ∧ noisyEntertainment = true → nationalNoiseStandardMet = true)

theorem commercialProjectsMeetBothTriggeredRequirements {covered catering entertainment flue noise : Bool}
    (h : commercialProjectConditions covered catering entertainment flue noise)
    (hc : covered = true) (hf : catering = true) (hn : entertainment = true) :
    flue = true ∧ noise = true :=
  ⟨h.1 ⟨hc, hf⟩, h.2 ⟨hc, hn⟩⟩

example : commercialProjectConditions true true true true true := by unfold commercialProjectConditions; decide
example : ¬ commercialProjectConditions true true true true false := by unfold commercialProjectConditions; decide
```

</details>

### [广西壮族自治区电信设施建设与保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad)

索引公布日 2018-03-29，施行日 2018-06-01。

> 第十四条　自治区电信管理机构应当根据全区电信设施发展规划和专项规划，组织协调电信设施建设单位开展电信设施共建共享工作。
> 电信设施建设单位应当对新建、改建或者扩建的电信设施按照国家规定实行统一建设或者联合建设。已有的电信设施应当资源共享；不具备共享条件的，应当采取技术改造、扩建等方式实现共享。

[第 14 条 · 第二款既有设施共享 · 查看 Lean 形式化](广西壮族自治区电信设施建设与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款既有设施共享。既有设施不具备共享条件时，应当采取技术改造、扩建等方式实现共享 -/
def requiresSharingUpgrade (existing shareable : Bool) : Bool :=
  existing && !shareable

theorem sharingUpgradeRequired (existing shareable : Bool) :
    requiresSharingUpgrade existing shareable = true ↔
      existing = true ∧ shareable = false := by
  cases existing <;> cases shareable <;> decide

example : requiresSharingUpgrade true false = true := by decide
example : requiresSharingUpgrade true true = false := by decide
```

</details>

> 第二十二条　电信设施建设单位不得违反规划擅自建设电信设施。
> 电信设施建设单位应当按照经过施工图审查备案的设计图纸组织施工，不得擅自修改设计、偷工减料，不得降低工程质量标准。在施工结束后，应当将施工过程中损坏的建筑物、小区绿地、道路等恢复原状；不能恢复原状的，应当根据损失程度给予赔偿。
> 电信设施建设单位或者电信设施产权人或者管理者在电信设施建设和维护时，应当遵守相关法律、法规，规范、文明施工，不得对已建或者在建的工程、项目或者设施造成损害，避免或者减少影响公民、法人和其他组织的正常生产生活。

[第 22 条 · 第二款施工损坏赔偿 · 查看 Lean 形式化](广西壮族自治区电信设施建设与保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款施工损坏赔偿。施工损坏的建筑物、绿地、道路等应当恢复原状，不能恢复的按损失程度赔偿 -/
def requiresConstructionCompensation (damaged restorable : Bool) : Bool :=
  damaged && !restorable

theorem constructionCompensationRequired (damaged restorable : Bool) :
    requiresConstructionCompensation damaged restorable = true ↔
      damaged = true ∧ restorable = false := by
  cases damaged <;> cases restorable <;> decide

example : requiresConstructionCompensation true false = true := by decide
example : requiresConstructionCompensation true true = false := by decide
```

</details>

### [广西壮族自治区电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c)

索引公布日 2019-03-29，施行日 2019-06-01。

> 第十七条　鼓励具备条件并且符合建筑物结构和消防安全等标准规范要求的既有住宅加装电梯。
> 既有住宅业主可以通过提取住宅专项维修资金、住房公积金等多渠道筹措资金加装电梯。
> 县级以上人民政府应当制定政策，通过财政补贴、简化审批程序等措施，支持既有住宅加装电梯。
> 本条所称既有住宅，是指国有土地上依法建成并投入使用的四层以上（不含地下室）、九层以下的无电梯住宅。

[第 17 条 · 第四款既有住宅定义 · 查看 Lean 形式化](广西壮族自治区电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款既有住宅定义。国有土地、依法建成投入使用且无电梯，地上四至九层。 -/
def existingResidence (stateOwned lawful inUse noLift : Bool) (floors : Nat) : Prop :=
  stateOwned = true ∧ lawful = true ∧ inUse = true ∧ noLift = true ∧
    4 ≤ floors ∧ floors ≤ 9

theorem existingResidenceMaxFloors {stateOwned lawful inUse noLift : Bool}
    {floors : Nat} (h : existingResidence stateOwned lawful inUse noLift floors) :
    floors ≤ 9 :=
  h.2.2.2.2.2

example : existingResidence true true true true 9 := by unfold existingResidence; decide
example : ¬ existingResidence true true true true 10 := by unfold existingResidence; decide
```

</details>

> 第二十二条　电梯使用管理单位应当委托有相应资质的单位进行维护保养，签订维护保养合同。
> 使用管理单位变更在用维护保养单位的，应当自变更之日起十个工作日内，到检验机构变更电梯使用标志相关内容。检验机构应当及时出具新的使用标志，并自出具新的使用标志之日起五个工作日内，向负责登记的特种设备安全监督管理部门提交更新后的维护保养单位信息。

[第 22 条 · 第二款单位变更管理 · 查看 Lean 形式化](广西壮族自治区电梯安全条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款单位变更管理。使用管理单位变更标志和检验机构提交更新信息分别以变更、出具新标志为起点计算十、五个工作日。 -/
def changeDeadlinesMet (markChangeDays reportDays : Nat) : Prop :=
  markChangeDays ≤ 10 ∧ reportDays ≤ 5

theorem updatedInfoDeadline {markChangeDays reportDays : Nat}
    (h : changeDeadlinesMet markChangeDays reportDays) : reportDays ≤ 5 :=
  h.2

example : changeDeadlinesMet 10 5 := by unfold changeDeadlinesMet; decide
example : ¬ changeDeadlinesMet 9 6 := by unfold changeDeadlinesMet; decide
```

</details>

### [广西壮族自治区知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46)

索引公布日 2024-07-25，施行日 2024-10-01。

> 第二十四条　负有知识产权管理职责的部门应当采取措施，防止不以真实发明创造活动为基础的非正常专利申请、不以使用为目的的恶意商标注册申请、违反诚实信用原则的作品登记申请等行为。
> 知识产权服务机构知道或者应当知道委托人存在前款规定行为的，不得接受委托。
> 知识产权权利人和利害关系人维护自身合法权益，应当遵循诚实信用原则，不得滥用权利。

[第 24 条 · 第二款服务机构受托限制 · 查看 Lean 形式化](广西壮族自治区知识产权保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款服务机构受托限制。实际知道或应当知道委托人存在第一款所列行为的，服务机构不得接受委托。 -/
def acceptanceProhibited (listedConduct actualKnowledge constructiveKnowledge : Bool) : Bool :=
  listedConduct && (actualKnowledge || constructiveKnowledge)

theorem acceptanceProhibitedWithActualKnowledge (constructiveKnowledge : Bool) :
    acceptanceProhibited true true constructiveKnowledge = true := rfl

example : acceptanceProhibited true false true = true := by decide
example : acceptanceProhibited true false false = false := by decide
```

</details>

> 第三十四条　政府投资项目、政府采购和招标投标、政府资金扶持活动等涉及知识产权的，有关部门应当要求参与人提交未侵犯他人知识产权的书面承诺，并约定违背承诺的责任。

[第 34 条 · 列举的政府活动及其书面承诺义务 · 查看 Lean 形式化](广西壮族自治区知识产权保护和促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的政府活动及其书面承诺义务。列举的政府活动涉及知识产权时，有关部门应当要求参与人提交未侵权书面承诺并约定违诺责任。 -/
def writtenUndertakingAndLiabilityRequired
    (listedGovernmentActivity involvesIp : Bool) : Bool :=
  listedGovernmentActivity && involvesIp

theorem listedActivitiesTriggerUndertakingIffIpInvolved (involvesIp : Bool) :
    writtenUndertakingAndLiabilityRequired true involvesIp = involvesIp := by
  cases involvesIp <;> rfl

example : writtenUndertakingAndLiabilityRequired true true = true := by decide
example : writtenUndertakingAndLiabilityRequired true false = false := by decide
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

### [广西壮族自治区社会信用条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6)

索引公布日 2023-03-28，施行日 2023-05-01。

> 第二十一条　下列信息除法律、法规明确规定外，不得纳入公共信用信息补充目录：
> （一）涉及商业秘密、个人隐私的信息，以及涉及未成年人、不具备完全民事行为能力的自然人的信息；
> （二）涉及信访、献血、退役军人管理等的个人信息；
> （三）不存在情节严重或者主观恶意等情形的涉及拖欠物业服务费、不文明养犬等个人信息。
> 有关机关根据监察机关通报的情况，对行贿人作出行政处罚和资格资质限制等处理，拟纳入公共信用信息的，应当征求有关监察机关的意见。

[第 21 条 · 补充目录禁入 · 查看 Lean 形式化](广西壮族自治区社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充目录禁入。明确法律法规例外之外，秘密隐私等、特定个人信息、以及无严重情节或主观恶意等情形的物业欠费及不文明养犬等个人信息不得纳入。 -/
def supplementaryDirectoryBar (expressException sensitiveOrProtectedPerson designatedPersonalInfo
    coveredMinorMisconduct seriousOrMaliciousOrSimilar : Bool) : Bool :=
  !expressException && (sensitiveOrProtectedPerson || designatedPersonalInfo ||
    (coveredMinorMisconduct && !seriousOrMaliciousOrSimilar))

theorem expressExceptionOverridesSupplementaryBar (sensitive designated misconduct aggravation : Bool) :
    supplementaryDirectoryBar true sensitive designated misconduct aggravation = false := rfl

example : supplementaryDirectoryBar false false false true false = true := by decide
example : supplementaryDirectoryBar false false false true true = false := by decide
```

</details>

> 第七十二条　信用服务机构及其从业人员违反本条例规定，对信用主体信用状况作出虚假评价的，由县级以上人民政府发展改革部门或者有关主管部门按照管理权限责令改正，对单位处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款；对负有直接责任的工作人员处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；有违法所得的，没收违法所得；损害信用主体合法权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任。

[第 72 条 · 虚假评价罚款 · 查看 Lean 形式化](广西壮族自治区社会信用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 虚假评价罚款。区分单位与负有直接责任的工作人员，并按情节严重与否分别设置罚款区间，金额单位为元。 -/
inductive FalseEvaluationFineSubject where
  | institution
  | directlyResponsibleWorker

def falseEvaluationFineBounds (subject : FalseEvaluationFineSubject) (serious : Bool) : Nat × Nat :=
  match subject, serious with
  | .institution, false => (50000, 100000)
  | .institution, true => (100000, 200000)
  | .directlyResponsibleWorker, false => (10000, 30000)
  | .directlyResponsibleWorker, true => (30000, 100000)

def falseEvaluationFineWithinBounds (subject : FalseEvaluationFineSubject) (serious : Bool)
    (amount : Nat) : Bool :=
  let (minimum, maximum) := falseEvaluationFineBounds subject serious
  decide (minimum ≤ amount ∧ amount ≤ maximum)

theorem seriousInstitutionFineBounds (amount : Nat) :
    falseEvaluationFineWithinBounds .institution true amount =
      decide (100000 ≤ amount ∧ amount ≤ 200000) := rfl

example : falseEvaluationFineWithinBounds .directlyResponsibleWorker true 30000 = true := by decide
example : falseEvaluationFineWithinBounds .institution true 99999 = false := by decide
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

### [广西壮族自治区红树林资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893)

索引公布日 2025-03-27，施行日 2025-06-01。

> 第七条　任何单位和个人都有保护红树林资源的义务，有权制止、举报或者控告破坏、侵占红树林资源的行为。接到举报或者控告的机关应当及时处理，并依法保护举报人、控告人的合法权益。
> 红树林资源所在地县级人民政府应当建立健全破坏、侵占红树林资源行为的举报制度，并向社会公布举报电话、网络平台等；举报经查证属实的，按照有关规定对举报人给予奖励。

[第 7 条 · 经查证属实的举报奖励 · 查看 Lean 形式化](广西壮族自治区红树林资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经查证属实的举报奖励。对破坏、侵占红树林资源行为的举报，经查证属实的，按照有关规定对举报人给予奖励。 -/
def mangroveReportRewardRequired (qualifyingReport verified : Bool) : Bool :=
  qualifyingReport && verified

theorem verifiedMangroveReportTriggersReward (verified : Bool) :
    mangroveReportRewardRequired true verified = verified := by
  cases verified <;> rfl

example : mangroveReportRewardRequired true true = true := rfl
example : mangroveReportRewardRequired true false = false := rfl
example : mangroveReportRewardRequired false true = false := rfl
```

</details>

> 第十三条　红树林资源保护规划报送审批前，组织编制机关应当将规划草案予以公布，通过论证会、听证会等形式征求专家、当地村（居）民和社会公众意见，并在报送审批的材料中附具意见采纳情况以及理由。

[第 13 条 · 红树林资源保护规划报批程序 · 查看 Lean 形式化](广西壮族自治区红树林资源保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红树林资源保护规划报批程序。编制机关在报批前公布草案并征求专家、当地村居民和公众意见，报批材料附具意见采纳情况和理由。 -/
def mangrovePlanSubmissionMeetsProcedure
    (draftPublished expertsConsulted residentsConsulted publicConsulted
      dispositionsAttached reasonsAttached : Bool) : Bool :=
  draftPublished && expertsConsulted && residentsConsulted && publicConsulted &&
    dispositionsAttached && reasonsAttached

theorem mangrovePlanNeedsDispositionAndReasons (dispositionsAttached reasonsAttached : Bool) :
    mangrovePlanSubmissionMeetsProcedure true true true true dispositionsAttached reasonsAttached =
      (dispositionsAttached && reasonsAttached) := by
  cases dispositionsAttached <;> cases reasonsAttached <;> rfl

example : mangrovePlanSubmissionMeetsProcedure true true true true true true = true := rfl
example : mangrovePlanSubmissionMeetsProcedure true true true true true false = false := rfl
example : mangrovePlanSubmissionMeetsProcedure true true false true true true = false := rfl
```

</details>

### [广西壮族自治区红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c)

索引公布日 2022-07-28，施行日 2022-10-01。

> 第十三条　县级以上红色资源保护传承工作联席会议设立专家咨询委员会，对红色资源保护传承工作提供咨询、论证等意见。
> 县级以上红色资源保护传承工作联席会议办事机构拟订列入红色资源名录的建议名单，应当经专家咨询委员会的论证，向社会公示，征求公众意见，公示时间不得少于三十日。
> 红色资源保护传承工作联席会议根据专家咨询委员会意见和公示结果，研究确定列入红色资源名录的名单，由同级人民政府公布。

[第 13 条 · 第十三条第二款 · 查看 Lean 形式化](广西壮族自治区红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第二款。拟订建议名单须经专家咨询委员会论证，向社会公示并征求公众意见，公示不少于三十日。 -/
def proposalRequirements (expertReview publicNotice publicComments : Prop) (days : Nat) : Prop :=
  expertReview ∧ publicNotice ∧ publicComments ∧ 30 ≤ days

theorem proposal_public_notice_minimum (expertReview publicNotice publicComments : Prop)
    (days : Nat) (compliant : proposalRequirements expertReview publicNotice publicComments days) :
    30 ≤ days :=
  compliant.2.2.2

example : proposalRequirements True True True 30 := by unfold proposalRequirements; decide
example : ¬ proposalRequirements True True True 29 := by unfold proposalRequirements; decide
```

</details>

> 第十五条　对于现存的列入红色资源名录的重要旧址、遗址、纪念设施或者场所，应当由公布的人民政府设立保护标志；对于已经消失但列入红色资源名录的遗址，应当由公布的人民政府在其附近设置纪念标志。保护标志、纪念标志应当自名录公布之日起六个月内设置。
> 保护标志、纪念标志由自治区红色资源保护传承工作联席会议统一制定式样和编号。

[第 15 条 · 第十五条第一款 · 查看 Lean 形式化](广西壮族自治区红色资源保护传承条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条第一款。列入名录的现存重要旧址、遗址、纪念设施或场所设保护标志，列入名录且已经消失的遗址在附近设纪念标志。标志在公布后六个月内设置。 -/
inductive RequiredSign where
  | protection
  | nearbyMemorial
  deriving DecidableEq

def requiredSign (listed importantExistingSite lostSite : Bool) : Option (RequiredSign × Nat) :=
  if !listed then none
  else if lostSite then some (.nearbyMemorial, 6)
  else if importantExistingSite then some (.protection, 6)
  else none

theorem listed_lost_site_sign :
    requiredSign true false true = some (.nearbyMemorial, 6) := by rfl

example : requiredSign true true false = some (.protection, 6) := by decide
example : requiredSign false false true ≠ some (.nearbyMemorial, 6) := by decide
```

</details>

### [广西壮族自治区统计监督检查条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十二条　统计检查员持《统计检查证》在规定的职权范围内执行统计检查任务。需要查询问题时，有权发出《统计检查查询书》。被检查的单位和有关人员应当在接到《统计检查查询书》之日起十五日内据实答复。逾期不答复的，按拒报论处。

[第 12 条 · 统计检查查询书答复期限 · 查看 Lean 形式化](广西壮族自治区统计监督检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计检查查询书答复期限。收到统计检查查询书之日起十五日内应据实答复，逾期不答复按拒报论处。 -/
def inquiryReplyCompliant (daysSinceReceipt : Nat) (truthful : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 15) && truthful

def treatedAsRefusalForNonresponse (daysSinceReceipt : Nat) (unanswered : Bool) : Bool :=
  decide (15 < daysSinceReceipt) && unanswered

theorem noRefusalByNonresponseThroughDayFifteen (days : Nat) (unanswered : Bool)
    (withinDeadline : days ≤ 15) : treatedAsRefusalForNonresponse days unanswered = false := by
  simp [treatedAsRefusalForNonresponse, Nat.not_lt_of_ge withinDeadline]

example : inquiryReplyCompliant 15 true = true := by decide
example : inquiryReplyCompliant 16 true = false := by decide
example : treatedAsRefusalForNonresponse 16 true = true := by decide
```

</details>

> 第十四条　各级人民政府统计机构应当建立统计监督检查工作制度。对统计违法案件，应当自立案之日起三个月内结案并写出结案报告报上一级统计检查机构备案。
> 逾期未能结案，需要延长办案期限的，应当报上一级人民政府统计机构同意。

[第 14 条 · 统计违法案件结案和延长期限程序 · 查看 Lean 形式化](广西壮族自治区统计监督检查条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计违法案件结案和延长期限程序。立案之日起三个月内结案，制作结案报告并报上一级统计检查机构备案。逾期未能结案且需延长的，报上一级人民政府统计机构同意。 -/
def caseClosureRequirementsMet
    (closedWithinThreeMonths extensionConsent closureReport filedWithSuperiorInspectionBody : Bool) : Bool :=
  (closedWithinThreeMonths || extensionConsent) && closureReport && filedWithSuperiorInspectionBody

theorem lateClosureRequiresExtensionConsent (report filed : Bool) :
    caseClosureRequirementsMet false false report filed = false := by
  simp [caseClosureRequirementsMet]

example : caseClosureRequirementsMet true false true true = true := by decide
example : caseClosureRequirementsMet false true true true = true := by decide
example : caseClosureRequirementsMet false true true false = false := by decide
```

</details>

### [广西壮族自治区职业教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e)

索引公布日 2011-03-31。

> 第二十三条　取得职业学校学历证书的毕业生，参加与所学专业相关的中级及其以下职业技能鉴定时，免除理论考核，操作技能考核合格者可以获得相应的职业资格证书。
> 职业学校可以依照国家规定建立职业技能鉴定机构，并开展职业技能鉴定工作。

[第 23 条 · 职业技能鉴定的理论考核免除及获证条件 · 查看 Lean 形式化](广西壮族自治区职业教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业技能鉴定的理论考核免除及获证条件。取得职业学校学历证书的毕业生参加与所学专业相关的中级及以下鉴定时免理论考核，通过操作技能考核后可以获证。 -/
def theoryExempt (vocationalDiplomaHolder relatedMajor intermediateOrBelow : Bool) : Bool :=
  vocationalDiplomaHolder && relatedMajor && intermediateOrBelow

def mayReceiveQualification (vocationalDiplomaHolder relatedMajor intermediateOrBelow practicalPass : Bool) : Bool :=
  theoryExempt vocationalDiplomaHolder relatedMajor intermediateOrBelow && practicalPass

theorem certificateRequiresPracticalPass (practicalPass : Bool) :
    mayReceiveQualification true true true practicalPass = practicalPass := by
  rfl

example : mayReceiveQualification true true true true = true := by decide
example : mayReceiveQualification true false true true = false := by decide
example : mayReceiveQualification true true true false = false := by decide
```

</details>

> 第二十六条　县级以上人民政府用于举办职业学校和职业培训机构的财政性经费应当逐步增长。
> 教育费附加、地方教育附加安排用于职业教育的比例，不得低于国家和自治区规定的标准。
> 财政扶贫资金应当适当安排用于贫困村贫困农户实用技术培训、劳动力转移就业培训以及贫困家庭子女职业教育。

[第 26 条 · 教育附加资金用于职业教育的最低比例 · 查看 Lean 形式化](广西壮族自治区职业教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育附加资金用于职业教育的最低比例。教育费附加、地方教育附加用于职业教育的安排比例须达到国家和自治区规定的标准，三个比例用同一标度。 -/
def meetsEducationSurchargeStandards (allocation nationalStandard regionalStandard : Nat) : Prop :=
  nationalStandard ≤ allocation ∧ regionalStandard ≤ allocation

theorem higherRegionalStandardSuffices (allocation nationalStandard regionalStandard : Nat)
    (standardsOrdered : nationalStandard ≤ regionalStandard)
    (meetsRegional : regionalStandard ≤ allocation) :
    meetsEducationSurchargeStandards allocation nationalStandard regionalStandard :=
  ⟨Nat.le_trans standardsOrdered meetsRegional, meetsRegional⟩

example : meetsEducationSurchargeStandards 30 25 30 := by
  unfold meetsEducationSurchargeStandards
  decide

example : ¬ meetsEducationSurchargeStandards 29 25 30 := by
  unfold meetsEducationSurchargeStandards
  decide
```

</details>

### [广西壮族自治区航道管理条例](https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879)

索引公布日 2024-09-20，施行日 2024-12-01。

> 第十四条　船舶通过在原通航河流上增建、改建、扩建的通航建筑物，根据国家和自治区人民政府规定需要缴纳船舶过闸费的，应当按照规定缴纳。国家和自治区人民政府规定免收船舶过闸费的，从其规定。
> 船舶过闸费用于通航建筑物的运行、维护和管理，以及通航建筑物的改扩建。

[第 14 条 · 第一款船舶过闸费及免收情形 · 查看 Lean 形式化](广西壮族自治区航道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款船舶过闸费及免收情形。船舶通过在原通航河流上增建、改建、扩建的通航建筑物，按规定需要缴费且无适用免收规定时应缴费。 -/
def LockFeeRequired (qualifyingPassage feePrescribed exempt : Bool) : Prop :=
  qualifyingPassage = true ∧ feePrescribed = true ∧ exempt = false

theorem exemption_controls_lock_fee :
    ¬ LockFeeRequired true true true := by
  unfold LockFeeRequired
  decide

example : LockFeeRequired true true false := by
  unfold LockFeeRequired
  decide

example : ¬ LockFeeRequired false true false := by
  unfold LockFeeRequired
  decide
```

</details>

> 第十九条　航道受法律保护，任何单位或者个人不得破坏或者侵占。
> 航道保护范围由县级以上人民政府交通运输主管部门会同水行政主管部门或者流域管理机构、自然资源主管部门根据航道发展规划技术等级和航道保护实际需要划定，报本级人民政府批准公布。航道保护范围涉及海域、重要渔业水域的，还应当分别会同海洋、农业农村主管部门划定。

[第 19 条 · 第二款划定航道保护范围时附加的部门会同要求 · 查看 Lean 形式化](广西壮族自治区航道管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款划定航道保护范围时附加的部门会同要求。保护范围涉及海域时应会同海洋主管部门划定，涉及重要渔业水域时应会同农业农村主管部门划定。 -/
def AdditionalWaterDepartments
    (sea fishery oceanDepartment agricultureDepartment : Bool) : Prop :=
  (sea = true → oceanDepartment = true) ∧
    (fishery = true → agricultureDepartment = true)

theorem both_waters_require_both_departments (oceanDepartment agricultureDepartment : Bool)
    (h : AdditionalWaterDepartments true true oceanDepartment agricultureDepartment) :
    oceanDepartment = true ∧ agricultureDepartment = true :=
  ⟨h.1 rfl, h.2 rfl⟩

example : AdditionalWaterDepartments true false true false := by
  unfold AdditionalWaterDepartments
  decide

example : ¬ AdditionalWaterDepartments true true true false := by
  unfold AdditionalWaterDepartments
  decide
```

</details>

### [广西壮族自治区艾滋病防治条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第八条　文化和旅游、广播电视、新闻出版等部门应当组织协调艾滋病防治宣传教育工作，督促和检查有关媒体的具体执行情况。
> 广播、电视、报刊、互联网等新闻媒体应当开展艾滋病防治宣传教育，免费播放、刊登艾滋病防治知识和公益广告。
> 鼓励电影经营单位在放映影片前播放艾滋病防治知识和公益广告。

[第 8 条 · 第二款新闻媒体的宣传义务 · 查看 Lean 形式化](广西壮族自治区艾滋病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款新闻媒体的宣传义务。广播、电视、报刊、互联网等新闻媒体应开展宣传教育，并免费播放或刊登相应知识和公益广告 -/
def mediaPublicityComplies (education freeKnowledge freeAds : Bool) : Bool :=
  education && freeKnowledge && freeAds

theorem mediaEducationStillRequiresFreePublication (freeKnowledge freeAds : Bool) :
    mediaPublicityComplies true freeKnowledge freeAds = (freeKnowledge && freeAds) := by
  rfl

example : mediaPublicityComplies true true true = true := by decide
example : mediaPublicityComplies true true false = false := by decide
example : mediaPublicityComplies true false true = false := by decide
```

</details>

> 第十条　县级以上人民政府教育行政部门应当将艾滋病防治知识纳入学校健康教育内容，并规定教学课时。
> 初级中学、普通高级中学和中等职业学校、高等学校应当落实预防艾滋病健康教育的教学计划，保证教学课时；学校图书馆、阅览室应当有艾滋病防治知识的读物，校园宣传栏应当开设艾滋病防治知识园地。

[第 10 条 · 第二款学校宣传教育义务 · 查看 Lean 形式化](广西壮族自治区艾滋病防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款学校宣传教育义务。所列学校须落实教学计划、保证教学课时，在学校图书馆和阅览室配备相应读物，并在校园宣传栏开设知识园地 -/
def schoolEducationComplies (plan hours libraryReadings readingRoomReadings display : Bool) : Bool :=
  plan && hours && libraryReadings && readingRoomReadings && display

theorem schoolPlanAndReadingsStillRequireHoursAndDisplay (hours display : Bool) :
    schoolEducationComplies true hours true true display = (hours && display) := by
  cases hours <;> rfl

example : schoolEducationComplies true true true true true = true := by decide
example : schoolEducationComplies true false true true true = false := by decide
example : schoolEducationComplies true true true true false = false := by decide
```

</details>

### [广西壮族自治区著作权管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725)

索引公布日 2010-09-29。

> 第九条　使用他人的作品，除法律另有规定外，应当向著作权人支付报酬。合同约定付酬标准的，按合同执行；合同未约定标准的，按国家规定的付酬标准执行。
> 作品使用者应当自作品使用或者发表之日起六个月（报社三个月）内向著作权人支付报酬。双方另有约定的除外。
> 作品使用者向著作权人支付报酬时，著作权人姓名（名称）、地址不明的，应当在一个月内将报酬交中国著作权使用报酬收转中心指定的单位转递著作权人。

[第 9 条 · 作品使用报酬的标准与一般期限 · 查看 Lean 形式化](广西壮族自治区著作权管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作品使用报酬的标准与一般期限。在应付报酬的情形下，有合同标准时按合同执行；无约定标准时按国家标准执行。双方另有期限约定时按约定，其余情形报社三个月、其他使用者六个月。 -/
def remunerationRate (contractRate : Option Nat) (nationalRate : Nat) : Nat :=
  contractRate.getD nationalRate

def remunerationDeadline (newspaper : Bool) (agreedMonths : Option Nat) : Nat :=
  agreedMonths.getD (if newspaper then 3 else 6)

def remunerationOnTime (newspaper : Bool) (agreedMonths : Option Nat)
    (elapsedMonths : Nat) : Bool :=
  decide (elapsedMonths ≤ remunerationDeadline newspaper agreedMonths)

theorem fourMonthPaymentDependsOnNewspaperStatus (newspaper : Bool) :
    remunerationOnTime newspaper none 4 = !newspaper := by
  cases newspaper <;> rfl

example : remunerationOnTime true (some 5) 5 = true := by decide
example : remunerationOnTime false none 7 = false := by decide
```

</details>

> 第二十二条　著作权行政管理部门应当在收到申请书之日起十五日内决定是否受理，并书面通知申请人。对不予受理的，应当说明理由。

[第 22 条 · 查处申请受理决定与通知 · 查看 Lean 形式化](广西壮族自治区著作权管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查处申请受理决定与通知。自收到申请书之日起十五日内决定是否受理，并书面通知申请人。不予受理的须说明理由。 -/
def intakeProcedureComplete (decisionDays : Nat)
    (accepted writtenNotice reasonsGiven : Bool) : Bool :=
  decide (decisionDays ≤ 15) && writtenNotice && (accepted || reasonsGiven)

theorem refusalRequiresWrittenNoticeAndReasons (days : Nat) (notice reasons : Bool)
    (h : intakeProcedureComplete days false notice reasons = true) :
    notice = true ∧ reasons = true := by
  cases notice <;> cases reasons <;> simp_all [intakeProcedureComplete]

example : intakeProcedureComplete 15 false true true = true := by decide
example : intakeProcedureComplete 16 true true false = false := by decide
```

</details>

### [广西壮族自治区蚕种管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十四条　申请从事蚕种生产（经营）的，由自治区人民政府农业农村主管部门核发蚕种生产（经营）许可证；申请从事蚕种经营的，由所在地县级人民政府农业农村主管部门核发蚕种经营许可证。
> 受理申请的部门应当自收到申请之日起二十个工作日内决定是否核发蚕种生产、经营许可证；不予核发的，应当书面说明理由并及时告知申请人。
> 蚕种生产、经营许可证有效期为三年，许可证的延续、变更依照有关法律法规办理。

[第 14 条 · 第十四条第二款 · 查看 Lean 形式化](广西壮族自治区蚕种管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第二款。作出核发决定的期限为收到申请之日起二十个工作日。拒绝核发时还须书面说明理由并及时告知。 -/
def article14DecisionProcedure (workingDays : Nat)
    (issued writtenReasons timelyNotice : Bool) : Bool :=
  decide (workingDays ≤ 20) && (issued || (writtenReasons && timelyNotice))

theorem article14_timely_denial_needs_written_reasons :
    article14DecisionProcedure 20 false false true = false := by decide

example : article14DecisionProcedure 20 false true true = true := by decide
example : article14DecisionProcedure 21 true false false = false := by decide
```

</details>

> 第二十六条　县级以上人民政府农业农村主管部门应当会同市场监督管理、司法行政等有关部门建立蚕种和商品小蚕质量纠纷调解机制，协商解决质量纠纷。当事人不愿意协商调解的，可以申请仲裁机构仲裁，或者依法向人民法院起诉。

[第 26 条 · 第二十六条第二句 · 查看 Lean 形式化](广西壮族自治区蚕种管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条第二句。当事人不愿协商调解时，可以申请仲裁或者依法起诉。 -/
inductive Article26Route where
  | arbitration
  | litigation

def article26RouteAvailable (mediationDeclined lawfulFiling : Bool) :
    Article26Route → Bool
  | .arbitration => mediationDeclined
  | .litigation => mediationDeclined && lawfulFiling

theorem article26_litigation_if_mediation_declined :
    article26RouteAvailable true true .litigation = true := by decide

example : article26RouteAvailable true false .arbitration = true := by decide
example : article26RouteAvailable true false .litigation = false := by decide
```

</details>

### [广西壮族自治区行政事业性收费管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第十三条　行政事业性收费实行统一的收费票据管理制度。收费票据由自治区财政主管部门印制。票据管理办法由自治区财政主管部门另行规定。
> 收费单位必须使用财政主管部门统一制发的行政事业性收费票据。但属于应税项目的，统一使用税务机关监制的发票。对不使用财政或者税务主管部门统一制发票据的，财会部门不得作为报销凭证。

[第 13 条 · 收费单位开具收费凭证 · 查看 Lean 形式化](广西壮族自治区行政事业性收费管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费单位开具收费凭证。应税项目使用税务机关监制的发票，其余行政事业性收费使用财政主管部门统一制发的收费票据。 -/
inductive FeeReceipt where
  | uniformFiscalReceipt
  | taxSupervisedInvoice
  | other
  deriving DecidableEq

def feeReceiptMeetsRequirement (taxable : Bool) (receipt : FeeReceipt) : Prop :=
  receipt = if taxable then .taxSupervisedInvoice else .uniformFiscalReceipt

theorem taxableFeeRequiresTaxInvoice (receipt : FeeReceipt)
    (valid : feeReceiptMeetsRequirement true receipt) :
    receipt = .taxSupervisedInvoice := by
  exact valid

example : feeReceiptMeetsRequirement false .uniformFiscalReceipt := by
  unfold feeReceiptMeetsRequirement
  decide

example : ¬ feeReceiptMeetsRequirement true .uniformFiscalReceipt := by
  unfold feeReceiptMeetsRequirement
  decide
```

</details>

> 第二十条　下列各项属于越权收费，应当予以取消：
> （一）未经自治区财政、价格主管部门审核的收费；
> （二）行使行政管理职权的单位，将管理职责范围内的公务交所属企业、事业单位以有偿服务、有偿咨询等名义进行的收费，以及摊派性、赞助性的收费；
> （三）同一管理行为已经批准收取管理费，又对应发的证件、执照等的收费，国家法律、法规另有规定的除外；
> （四）其他不符合本条例规定的收费。

[第 20 条 · 第三项所列重复收取证照费用情形 · 查看 Lean 形式化](广西壮族自治区行政事业性收费管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项所列重复收取证照费用情形。对同一管理行为，在已批准收取管理费后又收取应发证照的费用，且国家法律、法规没有另行规定的，构成该项应取消的越权收费。 -/
def duplicateCertificateChargeGround
    (sameAdministrativeAct approvedManagementFee chargesRequiredCertificate
      nationalException : Prop) : Prop :=
  sameAdministrativeAct ∧ approvedManagementFee ∧ chargesRequiredCertificate ∧
    ¬ nationalException

theorem statutoryExceptionExcludesDuplicateChargeGround
    {sameAdministrativeAct approvedManagementFee chargesRequiredCertificate nationalException : Prop}
    (exception : nationalException) :
    ¬ duplicateCertificateChargeGround sameAdministrativeAct approvedManagementFee
      chargesRequiredCertificate nationalException := by
  intro ground
  exact ground.2.2.2 exception

example : duplicateCertificateChargeGround True True True False := by
  unfold duplicateCertificateChargeGround
  decide

example : ¬ duplicateCertificateChargeGround True True True True := by
  unfold duplicateCertificateChargeGround
  decide

example : ¬ duplicateCertificateChargeGround False True True False := by
  unfold duplicateCertificateChargeGround
  decide
```

</details>

### [广西壮族自治区规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662)

索引公布日 2021-09-28，施行日 2021-09-28。

> 第三条　规章可以在法律、法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定。尚未制定法律、法规的，规章对违反行政管理秩序的行为设定罚款，其数额不得超过五万元；但是，对涉及公共安全、生态环境保护、历史文化保护、有限自然资源开发利用以及食品药品安全等直接关系人身健康、生命财产安全的违反行政管理秩序的行为，可以设定不超过二十万元的罚款。

[第 3 条 · 规章设定罚款的金额上限 · 查看 Lean 形式化](广西壮族自治区规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规章设定罚款的金额上限。已有法律、法规的，须处于其行为、种类和幅度范围。尚未制定法律、法规的，对违反行政管理秩序的行为实行五万元上限，法定例外为二十万元。 -/
def fineSettingAllowed (existingLaw withinExisting administrativeViolation specialCase : Bool)
    (amount : Nat) : Prop :=
  if existingLaw then withinExisting = true
  else administrativeViolation = true ∧ amount ≤ (if specialCase then 200000 else 50000)

theorem ordinaryUnauthorizedAmountExceedsLimit (amount : Nat) (h : 50000 < amount) :
    ¬ fineSettingAllowed false false true false amount := by
  intro allowed
  exact (Nat.not_le_of_lt h) allowed.2

example : fineSettingAllowed false false true true 200000 := by
  exact ⟨rfl, Nat.le_refl _⟩
example : ¬ fineSettingAllowed false false true false 50001 := by
  exact ordinaryUnauthorizedAmountExceedsLimit _ (by decide)
```

</details>

> 第四条　对违反行政管理秩序的同一行为，设区的市人民政府制定的规章设定的罚款数额，不得超过自治区人民政府制定的规章设定的罚款数额。

[第 4 条 · 同一行为的市与自治区规章罚款 · 查看 Lean 形式化](广西壮族自治区规章设定罚款限额规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一行为的市与自治区规章罚款。对同一违反行政管理秩序的行为，设区的市人民政府规章罚款不得超过自治区人民政府规章罚款。 -/
def cityFineComplies (sameAdministrativeViolation : Bool) (city regional : Nat) : Prop :=
  sameAdministrativeViolation = true → city ≤ regional

theorem cityAmountExceedsRegionalLimit (city regional : Nat) (h : regional < city) :
    ¬ cityFineComplies true city regional := by
  intro complies
  exact (Nat.not_le_of_lt h) (complies rfl)

example : cityFineComplies true 50000 50000 := by
  intro _
  exact Nat.le_refl _
example : ¬ cityFineComplies true 50001 50000 := by
  exact cityAmountExceedsRegionalLimit _ _ (by decide)
```

</details>

### [广西壮族自治区计划免疫条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f)

索引公布日 2012-03-23。

> 第十一条　国家和自治区规定的计划免疫种类的疫（菌）苗的购置经费列入自治区财政预算予以保障，但国家和自治区规定由被接种者承担费用的疫（菌）苗除外。
> 计划免疫中的预防接种、冷链运转、冷链设备的维修和更新等经费由各级政府在年度预算安排的卫生事业费中列作专项经费拨付。
> 各级卫生行政部门应当加强对计划免疫经费的管理和监督，保证专款专用，禁止侵占和挪用。

[第 11 条 · 第十一条第一款经费保障 · 查看 Lean 形式化](广西壮族自治区计划免疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第一款经费保障。国家和自治区规定种类的购置经费由自治区财政预算保障，规定由被接种者承担费用的除外。 -/
def art11RegionalBudgetRequired (listedKind recipientPaysByRule : Bool) : Bool :=
  listedKind && !recipientPaysByRule

theorem recipientPaysBudgetException (listedKind : Bool) :
    art11RegionalBudgetRequired listedKind true = false := by
  cases listedKind <;> rfl

example : art11RegionalBudgetRequired true false = true := by decide
example : art11RegionalBudgetRequired true true = false := by decide
```

</details>

> 第二十一条　挪用计划免疫经费或者侵占计划免疫设备的，由县级以上卫生行政部门责令退回，对主管人员和直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。

[第 21 条 · 第二十一条经费、设备管理责任 · 查看 Lean 形式化](广西壮族自治区计划免疫条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条经费、设备管理责任。挪用计划免疫经费或者侵占计划免疫设备时，触发责令退回和行政处分。构成犯罪时依法追究刑事责任。 -/
structure Art21Consequences where
  orderReturn : Bool
  administrativeDiscipline : Bool
  criminalAccountability : Bool
  deriving DecidableEq

def art21Consequences (divertedFunds appropriatedEquipment constitutesCrime : Bool) :
    Art21Consequences :=
  let violation := divertedFunds || appropriatedEquipment
  ⟨violation, violation, violation && constitutesCrime⟩

theorem financialMisuseAdministrativeConsequences
    (divertedFunds appropriatedEquipment constitutesCrime : Bool)
    (violation : divertedFunds = true ∨ appropriatedEquipment = true) :
    art21Consequences divertedFunds appropriatedEquipment constitutesCrime =
      ⟨true, true, constitutesCrime⟩ := by
  rcases violation with funds | equipment
  · simp [art21Consequences, funds]
  · simp [art21Consequences, equipment]

example : art21Consequences false true false = ⟨true, true, false⟩ := by decide
example : art21Consequences false false false = ⟨false, false, false⟩ := by decide
```

</details>

### [广西壮族自治区计量条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f)

索引公布日 2012-03-23。

> 第十条　从事计量器具安装业务的单位和个人，应当报县级以上质量技术监督行政部门备案。
> 计量器具安装完毕后，必须经计量检定或者验收合格方可使用。

[第 10 条 · 完成安装的计量器具投入使用 · 查看 Lean 形式化](广西壮族自治区计量条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完成安装的计量器具投入使用。完成安装后，使用前应当经计量检定合格或者验收合格。 -/
def installedInstrumentUseCondition (passedVerification passedAcceptance : Bool) : Bool :=
  passedVerification || passedAcceptance

theorem passedAcceptanceSatisfiesInstalledInstrumentRequirement (verified : Bool) :
    installedInstrumentUseCondition verified true = true := by
  simp [installedInstrumentUseCondition]

example : installedInstrumentUseCondition true false = true := by decide
example : installedInstrumentUseCondition false false = false := by decide
```

</details>

> 第十四条　计量检定机构应当自接到受检计量器具之日起十五日内完成计量检定工作。特殊情况需要延长的，由计量检定机构与送检者协商确定。

[第 14 条 · 计量检定机构办理受检器具的检定期限 · 查看 Lean 形式化](广西壮族自治区计量条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计量检定机构办理受检器具的检定期限。普通期限为接到受检器具之日起十五日。特殊情况需要延期时，由计量检定机构与送检者协商确定。 -/
def verificationTimely
    (elapsedDays : Nat) (specialNeed : Prop) (agreedDeadline : Option Nat) : Prop :=
  elapsedDays ≤ 15 ∨
    (specialNeed ∧ ∃ deadline, agreedDeadline = some deadline ∧ elapsedDays ≤ deadline)

theorem lateVerificationRequiresAgreedExtension
    (elapsed : Nat) (specialNeed : Prop) (late : 15 < elapsed) :
    ¬ verificationTimely elapsed specialNeed none := by
  intro timely
  rcases timely with withinOrdinary | ⟨_, deadline, agreed, _⟩
  · exact (Nat.not_le_of_gt late) withinOrdinary
  · cases agreed

example : verificationTimely 19 True (some 20) := by
  exact Or.inr ⟨True.intro, 20, rfl, by decide⟩

example : ¬ verificationTimely 19 True none := by
  exact lateVerificationRequiresAgreedExtension 19 True (by decide)
```

</details>

### [广西壮族自治区财政监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2)

索引公布日 2007-07-27。

> 第十四条　实施财政检查，检查人员不得少于二人，并应当向监督对象出示行政执法证件。

[第 14 条 · 财政检查人员数量与证件 · 查看 Lean 形式化](广西壮族自治区财政监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政检查人员数量与证件。实施财政检查至少需要两名检查人员，并应向监督对象出示行政执法证件。 -/
def article14InspectionCompliant (inspectors : Nat) (credentialsShown : Bool) : Prop :=
  2 ≤ inspectors ∧ credentialsShown = true

theorem threeInspectorsStillNeedCredentials (credentialsShown : Bool) :
    article14InspectionCompliant 3 credentialsShown ↔ credentialsShown = true := by
  unfold article14InspectionCompliant
  exact ⟨And.right, fun shown => ⟨by decide, shown⟩⟩

example : article14InspectionCompliant 2 true := by
  unfold article14InspectionCompliant
  decide
example : ¬ article14InspectionCompliant 1 true := by
  unfold article14InspectionCompliant
  decide
```

</details>

> 第十八条　检查组应当在检查结束后二十日内向派出或者委托的财政部门提交检查报告。检查报告提交前应当征求监督对象的意见。监督对象收到检查报告后应当在五个工作日内提出书面意见或者说明，在规定期限内没有提出书面意见或者说明的，视为无异议。
> 财政部门收到检查组提交的检查报告后，应当依照法定权限作出书面检查结论或者处理决定并送达监督对象。

[第 18 条 · 财政检查报告提交程序 · 查看 Lean 形式化](广西壮族自治区财政监督条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政检查报告提交程序。检查组须在检查结束后二十日内向派出或者委托的财政部门提交报告，并于提交前征求监督对象意见。 -/
def article18ReportSubmissionCompliant (elapsedDays : Nat)
    (sentToAssigningDepartment consultedBeforeSubmission : Bool) : Prop :=
  elapsedDays ≤ 20 ∧ sentToAssigningDepartment = true ∧ consultedBeforeSubmission = true

theorem consultedReportMustMeetDeadline (elapsedDays : Nat)
    (compliant : article18ReportSubmissionCompliant elapsedDays true true) :
    elapsedDays ≤ 20 :=
  compliant.1

example : article18ReportSubmissionCompliant 20 true true := by
  unfold article18ReportSubmissionCompliant
  decide
example : ¬ article18ReportSubmissionCompliant 21 true true := by
  unfold article18ReportSubmissionCompliant
  decide
example : ¬ article18ReportSubmissionCompliant 20 true false := by
  unfold article18ReportSubmissionCompliant
  decide
```

</details>

### [广西壮族自治区赃物估价管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf)

索引公布日 1994-06-01。

> 第七条　物价主管部门接受估价委托后，对属于刑事案件的赃物估价，应当在七日内作出估价结论；对其他案件和需要变卖赃物的估价，应当在十五日内作出估价结论；对鲜活赃物应当及时作出估价结论。

[第 7 条 · 物价主管部门接受赃物估价委托后的结论时限 · 查看 Lean 形式化](广西壮族自治区赃物估价管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物价主管部门接受赃物估价委托后的结论时限。刑事案件赃物估价须在七日内作出结论，其他案件及需要变卖的赃物估价须在十五日内作出结论。鲜活赃物另有及时作出结论的要求，模型只判断固定日数。 -/
inductive ValuationGround where
  | criminalCase
  | otherCase
  | disposal

def fixedValuationDeadline : ValuationGround → Nat
  | .criminalCase => 7
  | .otherCase | .disposal => 15

def meetsFixedDeadline (ground : ValuationGround) (daysElapsed : Nat) : Bool :=
  decide (daysElapsed ≤ fixedValuationDeadline ground)

theorem dayEightDistinguishesFixedDeadlines :
    meetsFixedDeadline .criminalCase 8 = false ∧
      meetsFixedDeadline .otherCase 8 = true ∧
      meetsFixedDeadline .disposal 8 = true :=
  ⟨rfl, rfl, rfl⟩

example : meetsFixedDeadline .criminalCase 7 = true := rfl
example : meetsFixedDeadline .disposal 16 = false := rfl
```

</details>

> 第九条　物价主管部门出具的《估价结论书》和《复核估价结论书》必须由参加估价的两个以上估价工作人员签名，并加盖物价主管部门印章。
> 物价主管部门可以聘请有关专业人员参与估价，并在估价结论上签名。

[第 9 条 · 赃物估价结论书和复核估价结论书的签章 · 查看 Lean 形式化](广西壮族自治区赃物估价管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赃物估价结论书和复核估价结论书的签章。两种结论书都须由至少两名参加估价的估价工作人员签名并加盖主管部门印章。被聘请的专业人员可以参与估价和签名。 -/
def valuationDocumentMeetsSignatureAndSealRule
    (participatingStaffSignatures : Nat) (hasDepartmentSeal : Bool) : Bool :=
  decide (2 ≤ participatingStaffSignatures) && hasDepartmentSeal

theorem sealRequiredWithTwoStaffSignatures (hasDepartmentSeal : Bool) :
    valuationDocumentMeetsSignatureAndSealRule 2 hasDepartmentSeal =
      hasDepartmentSeal := by
  cases hasDepartmentSeal <;> rfl

example : valuationDocumentMeetsSignatureAndSealRule 2 true = true := rfl
example : valuationDocumentMeetsSignatureAndSealRule 1 true = false := rfl
example : valuationDocumentMeetsSignatureAndSealRule 3 false = false := rfl
```

</details>

### [广西壮族自治区边防治安管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8)

索引公布日 2023-11-24，施行日 2023-11-24。

> 第四条　自治区人民政府和边境地区、沿海地区设区的市、县级人民政府，应当将推动边境地区、沿海地区加快发展的目标、任务以及保障措施等内容纳入国民经济和社会发展规划，并组织实施。
> 自治区人民政府和边境地区、沿海地区设区的市、县级人民政府，应当制定扶持边境地区、沿海地区产业发展和有利于开展边境贸易的优惠政策，加大对边境地区、沿海地区财政支持的力度和交通、通信、电力等基础设施建设的投入。

[第 4 条 · 自治区人民政府及边境或沿海地区设区的市、县级人民政府的区域发展规划和实施职责 · 查看 Lean 形式化](广西壮族自治区边防治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人民政府及边境或沿海地区设区的市、县级人民政府的区域发展规划和实施职责。应将加快发展的目标、任务及保障措施纳入国民经济和社会发展规划并组织实施。 -/
def developmentPlanningSatisfied (covered goals tasks measures implementation : Bool) : Bool :=
  !covered || (goals && tasks && measures && implementation)

theorem regionalDevelopmentPlanningDuty (goals tasks measures implementation : Bool) :
    developmentPlanningSatisfied true goals tasks measures implementation = true ↔
    goals = true ∧ tasks = true ∧ measures = true ∧ implementation = true := by
  cases goals <;> cases tasks <;> cases measures <;> cases implementation <;>
    decide

example : developmentPlanningSatisfied true true true true true = true := by decide
example : developmentPlanningSatisfied true true true false true = false := by decide
```

</details>

> 第五条　自治区应当采取有效措施改善边境地区、沿海地区生产生活条件，加大对边境地区、沿海地区村屯、居民的扶持，支持边境地区、沿海地区居民发展生产，促进边防稳固。

[第 5 条 · 自治区改善边境和沿海地区生产生活条件的职责 · 查看 Lean 形式化](广西壮族自治区边防治安管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区改善边境和沿海地区生产生活条件的职责。应采取有效措施改善生产生活条件，加大对村屯和居民的扶持，并支持居民发展生产。 -/
def localDevelopmentSupport (conditions villageSupport residentSupport productionSupport : Bool) : Bool :=
  conditions && villageSupport && residentSupport && productionSupport

theorem residentSupportRequired (conditions villageSupport productionSupport : Bool) :
    localDevelopmentSupport conditions villageSupport false productionSupport = false := by
  simp [localDevelopmentSupport]

example : localDevelopmentSupport true true true true = true := by decide
example : localDevelopmentSupport true true false true = false := by decide
```

</details>

### [广西壮族自治区道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9)

索引公布日 2023-11-24，施行日 2023-11-24。

> 第十四条　机动车所有人在登记时提供的实际住所地址或者所有人姓名（单位名称）、联系方式发生变更的，应当自变更之日起十日内，向登记该机动车的公安机关交通管理部门或者农业机械安全监督管理机构备案。

[第 14 条 · 机动车登记事项变更备案 · 查看 Lean 形式化](广西壮族自治区道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车登记事项变更备案。登记时提供的实际住所地址、姓名或单位名称、联系方式发生任一变更，须在十日内向原登记机关备案。 -/
def filingDeficient (address name contact originalAgency : Bool) (elapsedDays : Nat) : Prop :=
  (address = true ∨ name = true ∨ contact = true) ∧
    (originalAgency = false ∨ 10 < elapsedDays)

theorem contactChangeLateFiling (address name contact : Bool) (elapsedDays : Nat)
    (hc : contact = true) (hl : 10 < elapsedDays) :
    filingDeficient address name contact true elapsedDays :=
  ⟨Or.inr (Or.inr hc), Or.inr hl⟩

example : filingDeficient false false true true 11 := by unfold filingDeficient; decide
example : filingDeficient true false false false 10 := by unfold filingDeficient; decide
example : ¬ filingDeficient true false false true 10 := by unfold filingDeficient; decide
example : ¬ filingDeficient false false false false 11 := by unfold filingDeficient; decide
```

</details>

> 第二十二条　规划、城市道路主管部门在审批城市道路沿线的大型建筑以及其他重大建设项目时，应当会同公安机关交通管理等部门组织进行交通影响评价。经评价不符合城市道路交通安全管理规划的，应当进行调整，无法调整或者调整后达不到要求的，不予批准。

[第 22 条 · 城市道路沿线大型建筑和其他重大建设项目的交通影响评价 · 查看 Lean 形式化](广西壮族自治区道路交通安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路沿线大型建筑和其他重大建设项目的交通影响评价。经评价不符合交通安全管理规划的项目应当调整，无法调整或者调整后仍不达标的，不予批准。 -/
inductive TrafficAdjustment where
  | impossible
  | pending
  | completed (meetsRequirements : Bool)

def trafficApprovalBar (initiallyConforms : Bool) (adjustment : TrafficAdjustment) : Prop :=
  initiallyConforms = false ∧
    match adjustment with
    | .impossible => True
    | .pending => False
    | .completed meetsRequirements => meetsRequirements = false

theorem impossibleAdjustmentBarsApproval (initiallyConforms : Bool)
    (h : initiallyConforms = false) :
    trafficApprovalBar initiallyConforms .impossible := ⟨h, True.intro⟩

example : trafficApprovalBar false .impossible := by unfold trafficApprovalBar; decide
example : trafficApprovalBar false (.completed false) := by unfold trafficApprovalBar; decide
example : ¬ trafficApprovalBar false (.completed true) := by unfold trafficApprovalBar; decide
```

</details>

### [广西壮族自治区道路运输管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第九条　道路运输经营者应当建立道路运输车辆的技术档案，县级以上道路运输管理机构应当建立道路运输车辆的管理档案、客运货运驾驶员档案。
> 道路运输车辆过户、转籍的，其经营者应当向原许可机关申请办理变更手续，并移交车辆技术档案。

[第 9 条 · 道路运输车辆过户、转籍与技术档案 · 查看 Lean 形式化](广西壮族自治区道路运输管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路运输车辆过户、转籍与技术档案。核对车辆过户或转籍时是否向原许可机关申请办理变更手续并移交车辆技术档案。 -/
def vehicleChangeCompliant (ownershipTransfer registrationTransfer
    appliedToOriginalAuthority transferredTechnicalRecords : Bool) : Bool :=
  !(ownershipTransfer || registrationTransfer) ||
    (appliedToOriginalAuthority && transferredTechnicalRecords)

theorem transferRegistrationRequiresApplicationAndRecords (applied transferred : Bool) :
    vehicleChangeCompliant false true applied transferred = (applied && transferred) := by
  rfl

example : vehicleChangeCompliant true false true true = true := by decide
example : vehicleChangeCompliant false true true false = false := by decide
example : vehicleChangeCompliant true true false true = false := by decide
```

</details>

> 第十二条　出租汽车应当按照乘客指定的目的地选择合理的线路行驶，并按照计价器显示的金额结算运费。
> 出租汽车载客后，未经乘客同意，不得招揽他人同乘。
> 出租汽车不得异地经营客运，空车待租不得无故拒载，不得途中甩客。

[第 12 条 · 出租汽车运营和乘客同乘同意 · 查看 Lean 形式化](广西壮族自治区道路运输管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租汽车运营和乘客同乘同意。综合核对合理线路、计价器结算、同乘同意以及对异地经营、无故拒载和途中甩客的禁止。 -/
def taxiOperationCompliant (reasonableRoute meterFare carryingPassenger
    solicitsRiders passengerConsents operatesOutsideArea unjustifiedRefusal
    abandonsPassenger : Bool) : Bool :=
  reasonableRoute && meterFare &&
    (!(carryingPassenger && solicitsRiders) || passengerConsents) &&
    !operatesOutsideArea && !unjustifiedRefusal && !abandonsPassenger

theorem noSolicitationWithoutPassengerConsent
    (route fare outside refusal abandonment : Bool) :
    taxiOperationCompliant route fare true true false outside refusal abandonment = false := by
  simp [taxiOperationCompliant]

example : taxiOperationCompliant true true true true true false false false = true := by decide
example : taxiOperationCompliant true true true true false false false false = false := by decide
example : taxiOperationCompliant true true false false false false true false = false := by decide
```

</details>

### [广西壮族自治区邮政条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十九条　邮政企业将邮政营业场所改变为委托代办场所的，应当在改变前三十日向邮政管理部门备案，不得减少或者限制信件、印刷品和包裹收寄以及邮政汇兑等邮政普遍服务、特殊服务的种类，不得降低邮政普遍服务标准。

[第 19 条 · 全条 · 查看 Lean 形式化](广西壮族自治区邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。营业场所改为委托代办场所须提前满三十日备案，保持规定的服务种类和普遍服务标准。 -/
def postalAgencyConversionCompliant (filedWithPostalRegulator servicesPreserved
    universalStandardsPreserved : Bool) (advanceDays : Nat) : Prop :=
  filedWithPostalRegulator = true ∧ 30 ≤ advanceDays ∧
    servicesPreserved = true ∧ universalStandardsPreserved = true

theorem conversionNoticeMustPrecedeByThirtyDays (advanceDays : Nat)
    (compliant : postalAgencyConversionCompliant true true true advanceDays) :
    30 ≤ advanceDays := compliant.2.1

example : postalAgencyConversionCompliant true true true 30 := by
  simp [postalAgencyConversionCompliant]

example : ¬ postalAgencyConversionCompliant true true true 29 := by
  simp [postalAgencyConversionCompliant]
```

</details>

> 第三十条　快递服务组织应当按照快递服务国家标准规定的时限提供快递服务，同城快递服务时限不超过二十四小时；国内异地快递服务时限不超过七十二小时。快递服务组织与用户有约定的除外。

[第 30 条 · 同城及国内异地快递时限与约定例外 · 查看 Lean 形式化](广西壮族自治区邮政条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同城及国内异地快递时限与约定例外。以同城二十四小时及国内异地七十二小时为默认上限，有约定时适用约定例外。 -/
def withinDefaultExpressLimit (sameCity hasAgreement : Bool) (hours : Nat) : Prop :=
  hasAgreement = true ∨ hours ≤ (if sameCity then 24 else 72)

theorem domesticIntercityDefaultLimit (hours : Nat) :
    withinDefaultExpressLimit false false hours ↔ hours ≤ 72 := by
  simp [withinDefaultExpressLimit]

example : withinDefaultExpressLimit true false 24 := by
  simp [withinDefaultExpressLimit]

example : ¬ withinDefaultExpressLimit true false 25 := by
  simp [withinDefaultExpressLimit]

example : withinDefaultExpressLimit true true 25 := by
  simp [withinDefaultExpressLimit]
```

</details>

### [广西壮族自治区野生动物保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154)

索引公布日 2023-05-26，施行日 2023-07-01。

> 第九条　自治区人民政府根据野生动物及其栖息地的分布状况，依法将野生动物重要栖息地划入国家公园、自然保护区等自然保护地，保护、恢复和改善野生动物生存环境。
> 对不具备划定自然保护地条件的，县级以上人民政府可以采取划定禁猎（渔）区、特定野生动物栖息地或者规定禁猎（渔）期等措施予以保护。
> 禁猎（渔）区、特定野生动物栖息地所在地的县级以上人民政府应当根据主要保护对象，明确保护范围，制定保护措施，设立保护标志。

[第 9 条 · 禁猎（渔）区及特定栖息地的地方行政管理 · 查看 Lean 形式化](广西壮族自治区野生动物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁猎（渔）区及特定栖息地的地方行政管理。所在地县级以上人民政府应明确保护范围、制定措施并设立标志。 -/
def localSiteDuty (closedArea designatedHabitat localJurisdiction : Bool) : Bool :=
  (closedArea || designatedHabitat) && localJurisdiction

def localSiteCompliance (closedArea designatedHabitat localJurisdiction
    scopeDefined measuresMade protectionSign : Bool) : Prop :=
  (!localSiteDuty closedArea designatedHabitat localJurisdiction ||
    (scopeDefined && measuresMade && protectionSign)) = true

theorem localClosedAreaRequiresSign (habitat scopeDefined measuresMade sign : Bool)
    (compliance : localSiteCompliance true habitat true scopeDefined measuresMade sign) :
    sign = true := by
  cases sign <;> simp [localSiteCompliance, localSiteDuty] at compliance ⊢

example : localSiteCompliance false true true true true true := by unfold localSiteCompliance; decide
example : ¬ localSiteCompliance false true true true false true := by unfold localSiteCompliance; decide
```

</details>

> 第三十一条　县级以上人民政府野生动物保护主管部门或者其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）不依法核发特许猎捕证、狩猎证、人工繁育许可证、批准文件、备案文件、专用标识等的；
> （二）发现违法行为或者接到对违法行为的举报、控告不依法处理的；
> （三）不依法移送野生动物违法案件的；
> （四）有其他玩忽职守、滥用职权、徇私舞弊行为的。

[第 31 条 · 主管部门及其他有关部门责任人员的处分 · 查看 Lean 形式化](广西壮族自治区野生动物保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门及其他有关部门责任人员的处分。在本条所列部门范围内，存在违法发证、未依法处理违法行为、未依法移送案件或其他列举的失职行为，依法处分直接责任人员。 -/
def disciplineApplies (coveredDepartment unlawfulIssuance failureToHandle
    failureToTransfer otherMisconduct : Bool) : Bool :=
  coveredDepartment &&
    (unlawfulIssuance || failureToHandle || failureToTransfer || otherMisconduct)

theorem failureToTransferTriggersDiscipline (issuance handling other : Bool) :
    disciplineApplies true issuance handling true other = true := by
  simp [disciplineApplies]

example : disciplineApplies true false true false false = true := by decide
example : disciplineApplies true false false false false = false := by decide
```

</details>

### [广西壮族自治区钟乳石资源保护条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5)

索引公布日 2020-03-27，施行日 2020-03-27。

> 第八条　因科学研究确需采集钟乳石样品的，应当持科学技术行政部门下达的科研项目相关文件材料，报采集地设区的市自然资源主管部门批准。
> 依照前款规定采集的钟乳石样品，不得出售。

[第 8 条 · 科研所需钟乳石样品采集 · 查看 Lean 形式化](广西壮族自治区钟乳石资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研所需钟乳石样品采集。科研确需采样时须持科技行政部门下达的项目材料并取得采集地设区的市自然资源主管部门批准；依规定采集的样品不得出售。 -/
def researchSamplingMeetsRequirements (necessary projectFiles cityApproval sold : Bool) : Bool :=
  necessary && projectFiles && cityApproval && !sold

theorem approvedResearchSamplesCannotBeSold :
    researchSamplingMeetsRequirements true true true true = false := by decide

example : researchSamplingMeetsRequirements true true true false = true := by decide
example : researchSamplingMeetsRequirements true true false false = false := by decide
```

</details>

> 第十二条　开发钟乳石洞穴进行旅游活动，应当具备下列条件:
> （一）符合保护区规划和旅游资源开发规划；
> （二）具备与钟乳石洞穴开发规模相适应的建设资金和相应的专业技术人员；
> （三）有保护钟乳石资源的具体措施；
> （四）法律、法规规定的其他条件。

[第 12 条 · 钟乳石洞穴旅游开发条件 · 查看 Lean 形式化](广西壮族自治区钟乳石资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 钟乳石洞穴旅游开发条件。开发须符合保护区和旅游资源开发两项规划，具备与开发规模相适应的资金和相应技术人员，有具体保护措施，并满足其他法定条件。 -/
def tourDevelopmentEligible
    (reservePlan tourismPlan funding staff measures otherConditions : Bool) : Bool :=
  reservePlan && tourismPlan && funding && staff && measures && otherConditions

theorem developmentRequiresSpecificProtectionMeasures (otherConditions : Bool) :
    tourDevelopmentEligible true true true true false otherConditions = false := by rfl

example : tourDevelopmentEligible true true true true true true = true := by decide
example : tourDevelopmentEligible true false true true true true = false := by decide
```

</details>

### [广西壮族自治区铁路安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0)

索引公布日 2019-07-25，施行日 2019-10-01。

> 第三十二条　县级以上人民政府和铁路运输企业应当对上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施进行调查，互通情况。对于产权不清、管理主体不明的上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施，由所在地县级以上人民政府组织有关部门与铁路运输企业协商，依照相关规定确定维护、管理单位，签订安全协议，落实安全管理责任。

[第 32 条 · 产权和管理主体未明确的穿越铁路设施 · 查看 Lean 形式化](广西壮族自治区铁路安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产权和管理主体未明确的穿越铁路设施。产权不清且管理主体不明时，由所在地县级以上人民政府组织有关部门与铁路运输企业协商，依规确定维护、管理单位，签订安全协议并落实管理责任。 -/
def crossingAssignmentCompliant
    (ownershipUnclear managerUnclear consulted designatedUnderRules agreementSigned
      responsibilitiesImplemented : Bool) : Prop :=
  ownershipUnclear = true ∧ managerUnclear = true →
    consulted = true ∧ designatedUnderRules = true ∧ agreementSigned = true ∧
      responsibilitiesImplemented = true

theorem crossing_assignment_requires_agreement :
    ¬ crossingAssignmentCompliant true true true true false true := by
  intro compliant
  have signature := (compliant ⟨rfl, rfl⟩).2.2.1
  contradiction

example : crossingAssignmentCompliant true true true true true true := by
  intro _
  exact ⟨rfl, rfl, rfl, rfl⟩

example : ¬ crossingAssignmentCompliant true true false true true true := by
  intro compliant
  have consultation := (compliant ⟨rfl, rfl⟩).1
  contradiction
```

</details>

> 第四十三条　铁路运输企业应当在列车、车站等场所公告有关铁路安全管理的规定，在列车晚点、停运时应当及时向旅客通报信息、说明情况并采取有效应对措施。
> 旅客及其他进站人员应当接受铁路车站的安全检查。拒不接受安全检查的，铁路车站安全检查人员有权拒绝其进站。
> 旅客应当持有效乘车凭证并按规定的时间进站乘车，接受查验。拒不接受查验或者超过规定时间的，铁路运输企业有权拒绝其进站乘车。

[第 43 条 · 列车晚点或停运时的旅客通报 · 查看 Lean 形式化](广西壮族自治区铁路安全管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列车晚点或停运时的旅客通报。列车晚点或停运时，铁路运输企业应及时向旅客通报信息、说明情况并采取有效应对措施。 -/
def passengerDisruptionResponse
    (delayed cancelled noticeTimely explained respondedEffectively : Bool) : Prop :=
  delayed = true ∨ cancelled = true →
    noticeTimely = true ∧ explained = true ∧ respondedEffectively = true

theorem cancellation_requires_passenger_response
    (noticeTimely explained respondedEffectively : Bool)
    (compliant : passengerDisruptionResponse false true noticeTimely explained respondedEffectively) :
    noticeTimely = true ∧ explained = true ∧ respondedEffectively = true :=
  compliant (Or.inr rfl)

example : passengerDisruptionResponse true false true true true := by
  intro _
  exact ⟨rfl, rfl, rfl⟩

example : ¬ passengerDisruptionResponse false true true false true := by
  intro compliant
  have explanation := (compliant (Or.inr rfl)).2.1
  contradiction
```

</details>

### [广西壮族自治区防震减灾条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第十二条　防震减灾规划报送本级人民政府审批前，地震工作主管部门应当征求有关部门、单位、专家和社会公众的意见。
> 防震减灾规划报送审批文件中应当附具意见采纳情况及理由。

[第 12 条 · 规划报批的征求意见和附件要求 · 查看 Lean 形式化](广西壮族自治区防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划报批的征求意见和附件要求。报批前征求有关部门、单位、专家和社会公众意见，报批文件应附意见采纳情况及理由。 -/
def planningSubmissionReady (departments entities experts publicConsulted adoption reasons : Bool) : Bool :=
  departments && entities && experts && publicConsulted && adoption && reasons

theorem consultationWithoutReasonsIsInsufficient (departments entities experts publicConsulted adoption : Bool) :
    planningSubmissionReady departments entities experts publicConsulted adoption false = false := by
  simp [planningSubmissionReady]

example : planningSubmissionReady true true true true true true = true := by decide
example : planningSubmissionReady true true true false true true = false := by decide
```

</details>

> 第三十五条　各级人民政府应当制定本行政区域的地震应急预案，报上一级人民政府地震工作主管部门备案。南宁市地震应急预案，应当同时报国务院地震工作主管部门备案。
> 各级人民政府以及法律、法规规定应当制定地震应急预案的部门和单位，应当根据实际情况适时修订地震应急预案。经修订的地震应急预案应当按照原程序报送备案。

[第 35 条 · 第一款，各级人民政府地震应急预案备案 · 查看 Lean 形式化](广西壮族自治区防震减灾条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，各级人民政府地震应急预案备案。向上一级人民政府地震工作主管部门备案，南宁市的预案同时向国务院地震工作主管部门备案。 -/
def earthquakePlanFiled (isNanning upperDepartmentFiled stateCouncilDepartmentFiled : Bool) : Bool :=
  upperDepartmentFiled && (!isNanning || stateCouncilDepartmentFiled)

theorem nanningNeedsBothFilings (upper national : Bool) :
    earthquakePlanFiled true upper national = true ↔ upper = true ∧ national = true := by
  simp [earthquakePlanFiled]

example : earthquakePlanFiled true true true = true := by decide
example : earthquakePlanFiled true true false = false := by decide
example : earthquakePlanFiled false true false = true := by decide
```

</details>

### [广西壮族自治区非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1)

索引公布日 2016-11-30。

> 第十九条　县级以上人民政府文化主管部门应当组织专家评审小组和专家评审委员会，对被推荐、建议、申请列入本级非物质文化遗产代表性项目名录的项目进行评审。
> 评审工作应当遵循公开、公平、公正的原则。
> 专家评审小组和专家评审委员会的成员不得少于五名，专家评审小组的成员不得同时担任专家评审委员会的成员。初评意见应当经专家评审小组成员过半数通过。专家评审委员会对初评意见进行审议，提出审议意见。

[第 19 条 · 第三款评审人数、回避及初评表决 · 查看 Lean 形式化](广西壮族自治区非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款评审人数、回避及初评表决。两个评审机构各至少五名成员，成员不得重叠，初评意见获得小组成员严格过半数赞成。本模型同时排除超出组员人数的票数。 -/
def meetsReviewCompositionAndVote (panel committee approvals : Nat)
    (membersOverlap : Bool) : Prop :=
  5 ≤ panel ∧ 5 ≤ committee ∧ membersOverlap = false ∧
    approvals ≤ panel ∧ panel < 2 * approvals

theorem threeVotesSufficeWithFiveMembers :
    meetsReviewCompositionAndVote 5 5 3 false := by
  unfold meetsReviewCompositionAndVote
  decide

example : meetsReviewCompositionAndVote 6 7 4 false := by
  unfold meetsReviewCompositionAndVote
  decide

example : ¬ meetsReviewCompositionAndVote 6 7 3 false := by
  unfold meetsReviewCompositionAndVote
  decide
```

</details>

> 第三十一条　县级以上人民政府及其有关部门应当根据非物质文化遗产的不同状况和特点，实行分级、分类保护，对濒临消失的或者本地区特有且历史文化价值较高的非物质文化遗产代表性项目，予以重点保护。

[第 31 条 · 代表性项目的重点保护条件 · 查看 Lean 形式化](广西壮族自治区非物质文化遗产保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性项目的重点保护条件。濒临消失的代表性项目应重点保护，本地区特有且历史文化价值较高的代表性项目也应重点保护。 -/
def requiresPriorityProtection (representative atRisk locallyUnique highValue : Bool) : Prop :=
  representative = true ∧ (atRisk = true ∨ (locallyUnique = true ∧ highValue = true))

theorem atRiskRepresentativeProjectGetsPriority (locallyUnique highValue : Bool) :
    requiresPriorityProtection true true locallyUnique highValue :=
  ⟨rfl, Or.inl rfl⟩

example : requiresPriorityProtection true false true true := by
  unfold requiresPriorityProtection
  decide

example : ¬ requiresPriorityProtection true false true false := by
  unfold requiresPriorityProtection
  decide
```

</details>

### [广西壮族自治区预算审查监督条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a)

索引公布日 2023-03-28，施行日 2023-05-01。

> 第三十三条　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会财政经济委员会进行初步审查。
> 县级以上人民代表大会财政经济委员会应当在本级人民代表大会常务委员会举行会议的十五日前，对预算调整初步方案提出初步审查意见，交由本级人民政府财政部门处理。本级人民政府财政部门应当在收到初步审查意见十日内向本级人民代表大会财政经济委员会书面报告处理情况。

[第 33 条 · 预算调整初审时限与反馈 · 查看 Lean 形式化](广西壮族自治区预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预算调整初审时限与反馈。送交初步方案距会议至少三十日，提出初审意见距会议至少十五日，收到意见后十日内向财经委员会书面反馈。 -/
def adjustmentReview (submissionLead opinionLead responseElapsed : Nat) (writtenToCommittee : Bool) : Bool :=
  decide (30 ≤ submissionLead) && decide (15 ≤ opinionLead) &&
    decide (responseElapsed ≤ 10) && writtenToCommittee

theorem late_adjustment_response_fails (submission opinion elapsed : Nat) (written : Bool)
    (h : 10 < elapsed) : adjustmentReview submission opinion elapsed written = false := by
  simp [adjustmentReview, Nat.not_le_of_gt h]

example : adjustmentReview 30 15 10 true = true := by decide
example : adjustmentReview 30 14 10 true = false := by decide
example : adjustmentReview 35 16 10 false = false := by decide
```

</details>

> 第五十三条　县级以上人民政府制定事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前，应当向本级人民代表大会常务委员会报告；政策制定后，应当在十五日内报送本级人民代表大会常务委员会备案。

[第 53 条 · 重大财税政策制定前报告与制定后备案 · 查看 Lean 形式化](广西壮族自治区预算审查监督条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大财税政策制定前报告与制定后备案。符合条文所述范围的重大财税政策须在制定前向本级人大常委会报告，制定后十五日内报本级人大常委会备案。 -/
def majorTaxPolicyProcedure (reportedBeforeToStandingCommittee filedWithStandingCommittee : Bool)
    (filingElapsed : Nat) : Bool :=
  reportedBeforeToStandingCommittee && filedWithStandingCommittee && decide (filingElapsed ≤ 15)

theorem major_policy_filing_deadline (days : Nat) :
    majorTaxPolicyProcedure true true days = true ↔ days ≤ 15 := by
  simp [majorTaxPolicyProcedure]

example : majorTaxPolicyProcedure true true 15 = true := by decide
example : majorTaxPolicyProcedure true true 16 = false := by decide
example : majorTaxPolicyProcedure false true 5 = false := by decide
```

</details>

### [广西壮族自治区预防中小学生溺水若干规定](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da)

索引公布日 2026-07-30，施行日 2026-07-30。

> 第十三条　具有管理权限的单位应当加强对预防中小学生溺水工作的督促检查，发现违反本规定未履行预防中小学生溺水工作职责的，应当及时约谈、责令改正；对工作不力造成严重后果的领导人员和直接责任人员依法给予处分或者处理。

[第 13 条 · 管理单位约谈和责令改正 · 查看 Lean 形式化](广西壮族自治区预防中小学生溺水若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理单位约谈和责令改正。具有管理权限的单位在发现违反规定、未履行预防溺水工作职责时，应当及时约谈并责令改正。 -/
def requiresInterviewAndRectification
    (hasManagementAuthority discoveredUnlawfulNonperformance : Bool) : Bool :=
  hasManagementAuthority && discoveredUnlawfulNonperformance

theorem rectificationRequiresDiscoveredNonperformance (hasManagementAuthority : Bool) :
    requiresInterviewAndRectification hasManagementAuthority false = false := by
  simp [requiresInterviewAndRectification]

example : requiresInterviewAndRectification true true = true := by decide
example : requiresInterviewAndRectification false true = false := by decide
```

</details>

> 第十四条　中小学生的父母或者其他监护人不依法履行监护职责，致使中小学生面临溺水危险的，中小学生居住地的村（居）民委员会和中小学校等与中小学生有密切接触的单位，应当依法予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。

[第 14 条 · 针对监护失职的家庭教育指导 · 查看 Lean 形式化](广西壮族自治区预防中小学生溺水若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 针对监护失职的家庭教育指导。对与中小学生有密切接触的单位，监护人未依法履责致学生面临溺水危险时应当批评教育、劝诫制止，必要时还应督促接受家庭教育指导。 -/
def requiresGuardianAdmonition
    (closeContactUnit guardianBreachCausesDanger : Bool) : Bool :=
  closeContactUnit && guardianBreachCausesDanger

def requiresFamilyGuidance (closeContactUnit guardianBreachCausesDanger necessary : Bool) : Bool :=
  requiresGuardianAdmonition closeContactUnit guardianBreachCausesDanger && necessary

theorem familyGuidanceImpliesAdmonition (closeContactUnit guardianBreachCausesDanger necessary : Bool)
    (guidance : requiresFamilyGuidance closeContactUnit guardianBreachCausesDanger necessary = true) :
    requiresGuardianAdmonition closeContactUnit guardianBreachCausesDanger = true := by
  cases closeContactUnit <;> cases guardianBreachCausesDanger <;>
    simp_all [requiresFamilyGuidance, requiresGuardianAdmonition]

example : requiresFamilyGuidance true true true = true := by decide
example : requiresFamilyGuidance true true false = false := by decide
example : requiresFamilyGuidance true false true = false := by decide
```

</details>

### [广西壮族自治区预防和查处窃电行为条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970)

索引公布日 2012-03-23。

> 第四条　电力管理部门和供电企业应当建立预防和查处窃电行为的激励机制，对在预防和查处窃电行为工作中有突出贡献或者成绩显著的单位和个人，应当予以奖励。

[第 4 条 · 有关工作的奖励条件 · 查看 Lean 形式化](广西壮族自治区预防和查处窃电行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关工作的奖励条件。单位或个人在相应工作中有突出贡献或者成绩显著的，应当予以奖励。 -/
def rewardRequired (outstandingContribution significantResults : Bool) : Bool :=
  outstandingContribution || significantResults

theorem contributionTriggersReward (significantResults : Bool) :
    rewardRequired true significantResults = true := by
  cases significantResults <;> decide

example : rewardRequired false true = true := by decide
example : rewardRequired false false = false := by decide
```

</details>

> 第十五条　有下列情形之一的，供电企业应当在二十四小时内恢复供电：
> （一）被中止供电的用户停止窃电行为并承担相应责任的；
> （二）被中止供电的用户依法提供相应担保的；
> （三）电力管理部门书面作出恢复供电决定的。

[第 15 条 · 中止供电用户的恢复供电保障 · 查看 Lean 形式化](广西壮族自治区预防和查处窃电行为条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中止供电用户的恢复供电保障。停止相关行为且承担相应责任、依法提供相应担保、或电力管理部门作出书面决定，任一情形触发二十四小时内恢复供电的义务。 -/
def restorationDeadline
    (interrupted stopped acceptedResponsibility lawfulGuarantee writtenDecision : Bool) : Option Nat :=
  if interrupted && ((stopped && acceptedResponsibility) || lawfulGuarantee || writtenDecision)
  then some 24 else none

theorem writtenDecisionSetsDeadline (stopped acceptedResponsibility lawfulGuarantee : Bool) :
    restorationDeadline true stopped acceptedResponsibility lawfulGuarantee true = some 24 := by
  cases stopped <;> cases acceptedResponsibility <;> cases lawfulGuarantee <;> decide

example : restorationDeadline true false false true false = some 24 := by decide
example : restorationDeadline true true false false false = none := by decide
```

</details>

### [广西壮族自治区预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60)

索引公布日 2021-05-26，施行日 2021-07-01。

> 第二十条　职业培训机构、用人单位在对已满十六周岁准备就业的未成年人进行职业培训时，应当将预防犯罪教育纳入培训内容，并由县级以上人民政府人力资源社会保障部门定期检查。

[第 20 条 · 职业培训的预防教育义务 · 查看 Lean 形式化](广西壮族自治区预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业培训的预防教育义务。职业培训机构或用人单位对准备就业且年满十六周岁的未成年人进行职业培训时，应将预防犯罪教育列入培训内容 -/
def trainingEducationRequired
    (age : Nat) (eligibleProvider preparingForWork vocationalTraining : Bool) : Bool :=
  decide (16 ≤ age ∧ age < 18) && eligibleProvider && preparingForWork && vocationalTraining

theorem adultOutsideTrainingDuty (age : Nat) (eligibleProvider preparing training : Bool)
    (adult : 18 ≤ age) :
    trainingEducationRequired age eligibleProvider preparing training = false := by
  have outside : ¬ (16 ≤ age ∧ age < 18) := fun h => (Nat.not_lt_of_ge adult) h.2
  simp [trainingEducationRequired, outside]

example : trainingEducationRequired 16 true true true = true := by decide
example : trainingEducationRequired 17 true false true = false := by decide
example : trainingEducationRequired 15 true true true = false := by decide
```

</details>

> 第三十二条　结束专门学校学习的未成年人，在升学、就业等方面与其他未成年人享有同等权利，任何单位和个人不得歧视。
> 对未成年人在专门学校学习的个人信息应当予以保密，任何单位和个人不得泄露，但法律、行政法规另有规定的除外。

[第 32 条 · 专门学校学习信息保密 · 查看 Lean 形式化](广西壮族自治区预防未成年人犯罪条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门学校学习信息保密。未成年人在专门学校学习的个人信息不得泄露，但法律或行政法规另有规定的除外 -/
def specialSchoolDisclosureProhibited
    (protectedLearningInfo lawException regulationException : Bool) : Bool :=
  protectedLearningInfo && !(lawException || regulationException)

theorem statutoryExceptionRemovesDisclosureBan (protectedInfo law regulation : Bool)
    (exception : law = true ∨ regulation = true) :
    specialSchoolDisclosureProhibited protectedInfo law regulation = false := by
  rcases exception with h | h <;> simp [specialSchoolDisclosureProhibited, h]

example : specialSchoolDisclosureProhibited true false false = true := by decide
example : specialSchoolDisclosureProhibited true false true = false := by decide
example : specialSchoolDisclosureProhibited false false false = false := by decide
```

</details>

### [广西壮族自治区风景名胜区管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b)

索引公布日 2016-11-30，施行日 2016-11-30。

> 第十九条　风景名胜区经审定公布后，应当在两年内编制规划。风景名胜区总体规划经批准生效后3个月内，风景名胜区管理机构应当将其主要内容公布。

[第 19 条 · 风景名胜区规划期限 · 查看 Lean 形式化](广西壮族自治区风景名胜区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区规划期限。审定公布后两年内编制规划；总体规划批准生效后三个月内由管理机构公布主要内容。两个间隔分别以年和月表示。 -/
def planningDeadlines (yearsFromDesignation monthsFromApproval : Nat) : Prop :=
  yearsFromDesignation ≤ 2 ∧ monthsFromApproval ≤ 3

theorem planningDeadlinesIncludeBoundary : planningDeadlines 2 3 := by
  unfold planningDeadlines
  decide

example : planningDeadlines 1 3 := by
  unfold planningDeadlines
  decide

example : ¬ planningDeadlines 2 4 := by
  unfold planningDeadlines
  decide
```

</details>

> 第二十四条　风景名胜区的建设项目，其选址应当按照建设项目管理权限，经县级以上建设行政主管部门批准后，方可依法办理其他手续。
> 在国家级风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案应当报自治区人民政府建设行政主管部门核准。

[第 24 条 · 风景名胜区建设项目选址 · 查看 Lean 形式化](广西壮族自治区风景名胜区管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区建设项目选址。办理其他手续前须依项目管理权限取得县级以上建设行政主管部门的选址批准。国家级景区内缆车、索道等重大工程的选址方案还须报自治区人民政府建设行政主管部门核准。 -/
def siteApprovals (nationalArea majorProject competentAuthorityApproved regionalAuthorityApproved : Prop) : Prop :=
  competentAuthorityApproved ∧ (nationalArea ∧ majorProject → regionalAuthorityApproved)

theorem majorNationalProjectNeedsRegionalApproval
    (h : siteApprovals n m c r) (hn : n) (hm : m) : r :=
  h.2 ⟨hn, hm⟩

example : siteApprovals True False True False := by
  unfold siteApprovals
  decide

example : ¬ siteApprovals True True True False := by
  unfold siteApprovals
  decide
```

</details>

### [广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例](https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037)

索引公布日 2020-03-27，施行日 2020-03-27。

> 第二十四条　乡镇人民政府、街道办事处应当按照方便群众生活、合理布局的原则，统筹考虑交通、噪声、市容等因素，并在听取周边居民委员会、居民代表意见后，划定食品摊贩经营区域（路段），确定经营时段。
> 食品摊贩经营点应当与垃圾场、公共厕所、畜禽养殖场等污染源保持二十五米以上直线距离。
> 中小学校、幼儿园校门外一百米范围内，不得划定食品摊贩经营区域。

[第 24 条 · 食品摊贩经营点和经营区域的距离限制 · 查看 Lean 形式化](广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品摊贩经营点和经营区域的距离限制。以整厘米表示距离，经营点与最近污染源相距至少二十五米，经营区域不得落在最近中小学校或幼儿园校门外一百米范围内。 -/
def meetsVendingDistanceLimits (pollutionDistanceCm schoolGateDistanceCm : Nat) : Prop :=
  2500 ≤ pollutionDistanceCm ∧ 10000 < schoolGateDistanceCm

theorem school_boundary_excludes_designation (pollutionDistanceCm : Nat) :
    ¬ meetsVendingDistanceLimits pollutionDistanceCm 10000 := by
  intro h
  exact (Nat.lt_irrefl 10000) h.2

example : meetsVendingDistanceLimits 2500 10001 := by
  unfold meetsVendingDistanceLimits
  decide
example : ¬ meetsVendingDistanceLimits 2499 10001 := by
  unfold meetsVendingDistanceLimits
  decide
```

</details>

> 第二十五条　乡镇人民政府、街道办事处应当将食品摊贩集中经营区域（路段）、时段的规划设置、摊位数量等信息向社会公布。
> 食品摊贩申请在划定区域（路段）进行经营的，根据划定区域（路段）的摊位实际可容纳数，申请摊位数量多于实际划定的摊位数量的，乡镇人民政府、街道办事处应当按照公开、公平、公正的原则，通过抽签、摇号等方式予以安排，并向社会公布。

[第 25 条 · 食品摊贩集中经营区域摊位申请超过实划数量的安排 · 查看 Lean 形式化](广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品摊贩集中经营区域摊位申请超过实划数量的安排。申请数量超过实划数量时，应按公开、公平、公正原则，以抽签、摇号等方式安排，并向社会公布。 -/
def oversubscriptionRequiresPublicAllocation (applications designatedStalls : Nat) : Prop :=
  designatedStalls < applications

theorem equal_count_does_not_trigger_oversubscription (designatedStalls : Nat) :
    ¬ oversubscriptionRequiresPublicAllocation designatedStalls designatedStalls :=
  Nat.lt_irrefl designatedStalls

example : oversubscriptionRequiresPublicAllocation 8 7 := by
  unfold oversubscriptionRequiresPublicAllocation
  decide
example : ¬ oversubscriptionRequiresPublicAllocation 7 8 := by
  unfold oversubscriptionRequiresPublicAllocation
  decide
```

</details>

### [广西壮族自治区高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第八条　申请设立自治区高新区应当具备以下条件：
> （一）高新区产业发展定位为高新技术产业和战略性新兴产业；
> （二）具有高新区发展所必需的土地资源；
> （三）具备支撑高新区发展的高等院校、科研院所、科技人才等创新资源；
> （四）具有一定数量的高新技术企业；
> （五）具有培养创新创业人才，培育创新型企业的科技企业孵化体系；
> （六）国家和自治区关于设立高新区的其他条件。

[第 8 条 · 自治区高新区设立申请条件 · 查看 Lean 形式化](广西壮族自治区高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区高新区设立申请条件。申请应同时满足产业定位、土地资源、创新资源、高新技术企业数量、科技企业孵化体系及国家和自治区其他条件。 -/
def meetsZoneEstablishmentConditions
    (industry land innovation enterpriseCount incubation otherConditions : Bool) : Bool :=
  industry && land && innovation && enterpriseCount && incubation && otherConditions

theorem missingIncubationFailsEstablishmentConditions :
    meetsZoneEstablishmentConditions true true true true false true = false := by decide

example : meetsZoneEstablishmentConditions true true true true true true = true := by decide
example : meetsZoneEstablishmentConditions true true true true true false = false := by decide
```

</details>

> 第二十五条　技术成果可以作为无形资产作资入股。以技术成果作价出资占企业注册资本的比例，可以由出资各方协商确定，但属于公司制企业的，依照《中华人民共和国公司法》的有关规定执行。

[第 25 条 · 技术成果作价出资比例的适用规则 · 查看 Lean 形式化](广西壮族自治区高新技术产业开发区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术成果作价出资比例的适用规则。技术成果可作为无形资产入股。以技术成果作价出资时，公司制企业的出资比例适用公司法有关规定，其余可由出资各方协商确定。 -/
inductive ContributionRatioRule where
  | partyAgreement | companyLaw
  deriving DecidableEq

def contributionRatioRule (technologyContribution company : Bool) :
    Option ContributionRatioRule :=
  if technologyContribution then
    some (if company then .companyLaw else .partyAgreement)
  else none

theorem companyContributionFollowsCompanyLaw :
    contributionRatioRule true true = some .companyLaw := by decide

example : contributionRatioRule true false = some .partyAgreement := by decide
example : contributionRatioRule false true = none := by decide
```

</details>

### [广西壮族自治区高速公路条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065)

索引公布日 2022-07-28，施行日 2022-10-01。

> 第十二条　高速公路建设项目竣工后，应当按照国家有关规定进行验收；未经验收或者验收不合格的，不得交付使用。
> 因修建高速公路需要对原有的道路、设施进行重建、改建或者扩建的，建设单位应当在交工验收合格后交原管理单位管理，并在竣工验收合格后向原管理单位办理移交手续。

[第 12 条 · 因高速公路修建而重建、改建或扩建的原有道路及设施 · 查看 Lean 形式化](广西壮族自治区高速公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因高速公路修建而重建、改建或扩建的原有道路及设施。交工验收合格后交原管理单位管理，竣工验收合格后向原管理单位办理移交手续。 -/
def originalFacilityDuties (completionInspection finalInspection : Bool) : Bool × Bool :=
  (completionInspection, finalInspection)

theorem handover_for_management_precedes_final_transfer
    (completionInspection finalInspection : Bool)
    (hCompletion : completionInspection = true) (hFinal : finalInspection = false) :
    originalFacilityDuties completionInspection finalInspection = (true, false) := by
  simp [originalFacilityDuties, hCompletion, hFinal]

example : originalFacilityDuties true true = (true, true) := by decide
example : originalFacilityDuties false false = (false, false) := by decide
```

</details>

> 第十九条　高速公路经营者应当加强服务区、停车区的日常管理，保持设施完好和环境整洁卫生，提供优质、安全、便捷、文明的服务。
> 高速公路经营者不得擅自关闭服务区、停车区。确需关闭的，应当报告高速公路管理机构和公安机关交通管理部门，并及时向社会公告。
> 进入服务区、停车区的车辆应当按照标志在规定的区域内停放。禁止在服务区、停车区内转驳货物或者转运旅客，法律法规另有规定的除外。

[第 19 条 · 高速公路服务区、停车区关闭 · 查看 Lean 形式化](广西壮族自治区高速公路条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高速公路服务区、停车区关闭。确需关闭的，应向高速公路管理机构与公安机关交通管理部门报告，并及时向社会公告。 -/
def serviceAreaClosureComplies
    (necessary highwayAuthorityReport trafficPoliceReport timelyPublicNotice : Bool) : Bool :=
  necessary && highwayAuthorityReport && trafficPoliceReport && timelyPublicNotice

theorem closure_requires_traffic_police_report
    (necessary highwayAuthorityReport timelyPublicNotice : Bool) :
    serviceAreaClosureComplies necessary highwayAuthorityReport false timelyPublicNotice = false := by
  simp [serviceAreaClosureComplies]

example : serviceAreaClosureComplies true true true true = true := by decide
example : serviceAreaClosureComplies true true true false = false := by decide
```

</details>

### [海峡两岸（广西玉林）农业合作试验区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e)

索引公布日 2010-09-29。

> 第十三条　鼓励台湾同胞到农业合作试验区投资建设台湾农民创业园。
> 鼓励台湾同胞到农业合作试验区开展农业知识产权合作与交流、创办科技型农业企业，建设各类农业科技园和科技示范园。台湾同胞在农业合作试验区内所取得的农业科技新成果，经有关部门认定后，县级以上人民政府应当给予奖励。

[第 13 条 · 试验区内台湾同胞的农业科技新成果奖励 · 查看 Lean 形式化](海峡两岸（广西玉林）农业合作试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 试验区内台湾同胞的农业科技新成果奖励。县级以上人民政府的奖励义务以台湾同胞在区内取得农业科技新成果、且有关部门认定为条件。 -/
def agriculturalResearchReward
    (taiwanParticipant newResultInZone recognized : Bool) : Bool :=
  taiwanParticipant && newResultInZone && recognized

theorem agriculturalResearchRewardRequiresRecognition
    (taiwanParticipant newResultInZone : Bool) :
    agriculturalResearchReward taiwanParticipant newResultInZone false = false := by
  simp [agriculturalResearchReward]

example : agriculturalResearchReward true true true = true := by decide
example : agriculturalResearchReward true true false = false := by decide
```

</details>

> 第二十七条　台湾同胞在农业合作试验区与其他企业、其他经济组织或者个人之间发生的争议，当事人可以通过协商或者调解解决。经协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，可以向人民法院提起诉讼。

[第 27 条 · 试验区内台湾同胞与其他企业、经济组织或者个人之间的争议 · 查看 Lean 形式化](海峡两岸（广西玉林）农业合作试验区条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 试验区内台湾同胞与其他企业、经济组织或者个人之间的争议。协商、调解不成后，可以依据合同仲裁条款或事后书面仲裁协议提交仲裁。 -/
def zoneDisputeArbitration (unresolved contractClause laterWrittenAgreement : Bool) : Prop :=
  unresolved = true ∧ (contractClause = true ∨ laterWrittenAgreement = true)

theorem zoneDisputeArbitrationBasis (contractClause laterWrittenAgreement : Bool) :
    zoneDisputeArbitration true contractClause laterWrittenAgreement ↔
      contractClause = true ∨ laterWrittenAgreement = true := by
  simp [zoneDisputeArbitration]

example : zoneDisputeArbitration true false true := by unfold zoneDisputeArbitration; decide
example : ¬ zoneDisputeArbitration true false false := by unfold zoneDisputeArbitration; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中国—马来西亚钦州产业园区条例](原文/中国—马来西亚钦州产业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L11) · [第 2 条 · 明示办理依据和办理记录](条文补录14014.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14130.lean#L11) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 6 条 · 同一义务下的连续要求记录](条文补录14004.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L10) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L28) · [第 9 条 · 实际情况和需要核对](条文补录14003.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录14079.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14130.lean#L28) · [第 12 条 · 指定主体实际经办的核对](条文补录14079.lean#L27) · [第 13 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L12) · [第 14 条 · 制度建设动作核对](条文补录14071.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14130.lean#L45) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L45) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L62) · [第 18 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L30) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 20 条 · 指定主体实际经办的核对](条文补录14079.lean#L44) · [第 21 条 · 报经批准等前提核验](条文补录29201.lean#L8) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 23 条 · 完整前件与应办分支](条文补录14027.lean#L11) · [第 24 条 · 同一义务下的连续要求记录](条文补录14004.lean#L79) · [第 25 条 · 同一义务下的连续要求记录](条文补录14004.lean#L96) · [第 26 条 · 适用语境与选择办理](条文补录14130.lean#L62) · [第 27 条 · 适用语境与选择办理](条文补录14130.lean#L79) · [第 28 条 · 适用语境与履行义务](条文补录14130.lean#L96) · [第 29 条 · 适用语境与履行义务](条文补录14130.lean#L113) · [第 30 条 · 指定主体实际经办的核对](条文补录14079.lean#L61) · [第 31 条 · 适用语境与履行义务](条文补录14130.lean#L130) · [第 32 条 · 工作措施与目标分列核对](条文补录14110.lean#L12) · [第 33 条 · 同一义务下的连续要求记录](条文补录14004.lean#L113) · [第 34 条 · 适用语境与履行义务](条文补录14130.lean#L147) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 36 条 · 同一义务下的连续要求记录](条文补录14004.lean#L130) · [第 37 条 · 同一义务下的连续要求记录](条文补录14004.lean#L147) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 39 条 · 转引依据与办理记录](条文补录14069.lean#L10) · [第 40 条 · 适用语境与履行义务](条文补录14130.lean#L164) · [第 41 条 · 机构身份与可选事项记录](条文补录14088.lean#L28) · [42](中国—马来西亚钦州产业园区条例.lean#L11) · [第 43 条 · 适用语境与履行义务](条文补录14130.lean#L181) · [第 44 条 · 同一义务下的连续要求记录](条文补录14004.lean#L164) · [第 45 条 · 政策表述与事项](条文补录14112.lean#L13) · [第 46 条 · 两项措施逐项核对](条文补录14110.lean#L31) · [第 47 条 · 适用语境与履行义务](条文补录14130.lean#L198) · [第 48 条 · 同一义务下的连续要求记录](条文补录14004.lean#L181) · [第 49 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L48) · [第 50 条 · 同一义务下的连续要求记录](条文补录14004.lean#L198) · [第 51 条 · 工作措施与目标分列核对](条文补录14110.lean#L50) · [第 52 条 · 并列主体的可选行为](条文补录14116.lean#L11) · [第 53 条 · 指定主体实际经办的核对](条文补录14079.lean#L78) · [第 54 条 · 处理依据转引核对](条文补录14031.lean#L11) · [55](中国—马来西亚钦州产业园区条例.lean#L30) · [第 56 条 · 转引依据与办理记录](条文补录14069.lean#L26) · [第 57 条 · 何时开始施行](条文补录14201.lean#L14) |
| [中国（广西）自由贸易试验区条例](原文/中国（广西）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab) | 68 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 4 条 · 适用语境与履行义务](条文补录14431.lean#L11) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 6 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 8 条 · 陈述事项逐项核实](条文补录25101.lean#L12) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 10 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 12 条 · 适用语境与履行义务](条文补录14431.lean#L28) · [第 13 条 · 同版术语与属类核对](条文补录14433.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14431.lean#L45) · [第 15 条 · 适用语境与选择办理](条文补录14431.lean#L62) · [第 16 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 18 条 · 机构身份与应办事项记录](条文补录14420.lean#L10) · [第 19 条 · 同一义务下的连续要求记录](条文补录14402.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14420.lean#L28) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L139) · [22](中国（广西）自由贸易试验区条例.lean#L11) · [23](中国（广西）自由贸易试验区条例.lean#L26) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L157) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L175) · [第 26 条 · 同一义务下的连续要求记录](条文补录14402.lean#L28) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 29 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 31 条 · 工作措施与目标分列核对](条文补录14424.lean#L12) · [第 32 条 · 工作措施与目标分列核对](条文补录14424.lean#L31) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L193) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L211) · [第 35 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L229) · [第 36 条 · 单项政策用词核对](条文补录14426.lean#L10) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L247) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L265) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L284) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 43 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 44 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L303) · [第 45 条 · 机构身份与应办事项记录](条文补录14420.lean#L46) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 47 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 48 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L7) · [第 49 条 · 机构身份与应办事项记录](条文补录14420.lean#L64) · [第 50 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 51 条 · 应为事项正反记录核对](条文补录14406.lean#L12) · [第 52 条 · 适用语境与选择办理](条文补录14431.lean#L79) · [第 53 条 · 政策表述与事项](条文补录14425.lean#L13) · [第 54 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 56 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L321) · [第 57 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 58 条 · 两项政策用词核对](条文补录14426.lean#L29) · [第 59 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L339) · [第 60 条 · 明确要求的前件与履行记录](条文补录17201.lean#L358) · [第 61 条 · 适用语境与履行义务](条文补录14431.lean#L96) · [第 62 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L376) · [第 63 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L394) · [第 64 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L412) · [第 65 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 66 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 67 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 68 条 · 何时开始施行](条文补录14409.lean#L14) |
| [广西北部湾经济区条例](原文/广西北部湾经济区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L29) · [2](广西北部湾经济区条例.lean#L11) · [第 3 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L24) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 6 条 · 正向行为及其限定核对](条文补录14119.lean#L12) · [第 7 条 · 办事时间与组织方式的限定](条文补录36401.lean#L10) · [第 8 条 · 机构身份与可选事项记录](条文补录14088.lean#L46) · [第 9 条 · 主语或事项与履行记录](条文补录14045.lean#L12) · [第 10 条 · 经准许或通过后的事项时序](条文补录14122.lean#L12) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14130.lean#L215) · [第 13 条 · 机构身份与应办事项记录](条文补录14088.lean#L64) · [第 14 条 · 主语或事项与履行记录](条文补录14045.lean#L30) · [第 15 条 · 适用语境与履行义务](条文补录14130.lean#L232) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L430) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 18 条 · 同一义务下的连续要求记录](条文补录14004.lean#L215) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 完整前件与可选分支](条文补录14027.lean#L28) · [第 21 条 · 适用语境与履行义务](条文补录14130.lean#L249) · [第 22 条 · 工作措施与目标分列核对](条文补录14110.lean#L69) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 24 条 · 明示办理依据和办理记录](条文补录14014.lean#L29) · [25](广西北部湾经济区条例.lean#L33) · [第 26 条 · 适用语境与履行义务](条文补录14130.lean#L266) · [第 27 条 · 适用语境与履行义务](条文补录14130.lean#L283) · [第 28 条 · 适用语境与履行义务](条文补录14130.lean#L300) · [第 29 条 · 适用语境与履行义务](条文补录14130.lean#L317) · [第 30 条 · 工作措施与目标分列核对](条文补录14110.lean#L88) · [第 31 条 · 工作措施与目标分列核对](条文补录14110.lean#L107) · [第 32 条 · 工作措施与目标分列核对](条文补录14110.lean#L126) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L42) · [第 34 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 35 条 · 工作措施与目标分列核对](条文补录14110.lean#L145) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 42 条 · 制度建设动作核对](条文补录14071.lean#L26) · [第 43 条 · 同句分段核对义务与义务](条文补录14104.lean#L66) · [第 44 条 · 适用语境与履行义务](条文补录14130.lean#L334) · [第 45 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 46 条 · 正向行为及其限定核对](条文补录14119.lean#L28) · [第 47 条 · 适用语境与履行义务](条文补录14130.lean#L351) · [第 48 条 · 适用语境与选择办理](条文补录14130.lean#L368) · [第 49 条 · 制度建立和完善分项核对](条文补录14825.lean#L11) · [第 50 条 · 何时开始施行](条文补录14201.lean#L28) |
| [广西壮族自治区专利条例](原文/广西壮族自治区专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L11) · [第 3 条 · 机构身份与应办事项记录](条文补录14088.lean#L82) · [第 4 条 · 机构身份与职责记录](条文补录14088.lean#L100) · [第 5 条 · 机构身份与应办事项记录](条文补录14088.lean#L118) · [第 6 条 · 工作措施与目标分列核对](条文补录14110.lean#L164) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L136) · [第 8 条 · 在字限定与同案行为核对](条文补录14018.lean#L11) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L232) · [第 10 条 · 指定主体实际经办的核对](条文补录14079.lean#L95) · [第 11 条 · 机构身份与应办事项记录](条文补录14088.lean#L154) · [第 12 条 · 适用语境与履行义务](条文补录14130.lean#L385) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 14 条 · 工作措施与目标分列核对](条文补录14110.lean#L183) · [第 15 条 · 机构身份与应办事项记录](条文补录14088.lean#L172) · [第 16 条 · 机构身份与可选事项记录](条文补录14088.lean#L190) · [第 17 条 · 工作措施与目标分列核对](条文补录14110.lean#L202) · [第 18 条 · 并列禁止记录核对](条文补录14013.lean#L12) · [第 19 条 · 加强工作力度核对](条文补录14108.lean#L13) · [第 20 条 · 指定事件之前的办理记录](条文补录14052.lean#L10) · [第 21 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L84) · [第 22 条 · 前件与履行记录](条文补录14045.lean#L48) · [第 23 条 · 列举事项的分项归属](条文补录14048.lean#L12) · [第 24 条 · 说明与告知内容核对](条文补录14043.lean#L12) · [第 25 条 · 择一事由的触发](条文补录14048.lean#L29) · [第 26 条 · 按项核对办理要求](条文补录14061.lean#L12) · [27](广西壮族自治区专利条例.lean#L11) · [28](广西壮族自治区专利条例.lean#L34) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 30 条 · 同句分段核对义务与义务](条文补录14104.lean#L102) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 32 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [第 33 条 · 责令改正事项核对](条文补录14035.lean#L11) · [第 34 条 · 处罚条件及认定核对](条文补录14031.lean#L29) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L12) · [第 36 条 · 何时开始施行](条文补录14201.lean#L42) |
| [广西壮族自治区个体工商户条例](原文/广西壮族自治区个体工商户条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L65) · [第 2 条 · 机构身份与应办事项记录](条文补录14088.lean#L208) · [第 3 条 · 机构身份与应办事项记录](条文补录14088.lean#L226) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 5 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 6 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 8 条 · 适用语境与行使权利](条文补录14130.lean#L402) · [第 9 条 · 两项措施逐项核对](条文补录14110.lean#L221) · [10](广西壮族自治区个体工商户条例.lean#L11) · [第 11 条 · 完整前件与应办分支](条文补录14027.lean#L45) · [第 12 条 · 机构身份与应办事项记录](条文补录14088.lean#L244) · [第 13 条 · 逐项要求的履行记录](条文补录14048.lean#L46) · [14](广西壮族自治区个体工商户条例.lean#L30) · [第 15 条 · 个体工商户生产事故免责约定](条文补录38301.lean#L7) · [第 16 条 · 禁令中的两个并列分支](条文补录14103.lean#L12) · [第 17 条 · 追责前提及认定核对](条文补录14031.lean#L47) · [第 18 条 · 同版引条前件](条文补录14022.lean#L12) · [第 19 条 · 追责前提及认定核对](条文补录14031.lean#L65) · [第 20 条 · 何时开始施行](条文补录14201.lean#L56) |
| [广西壮族自治区中医药条例](原文/广西壮族自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48) | 54 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 4 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 建立与健全事项](条文补录14417.lean#L12) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [11](广西壮族自治区中医药条例.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 17 条 · 政策表述与事项](条文补录14425.lean#L27) · [第 18 条 · 推动职责核对](条文补录14422.lean#L13) · [第 19 条 · 机构身份与应办事项记录](条文补录14420.lean#L82) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 21 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 24 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 31 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 35 条 · 工作措施与目标分列核对](条文补录14832.lean#L12) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [39](广西壮族自治区中医药条例.lean#L34) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 43 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L449) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 47 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 51 条 · 处理依据转引核对](条文补录14408.lean#L11) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 53 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 54 条 · 何时开始施行](条文补录14409.lean#L31) |
| [广西壮族自治区中小企业促进条例](原文/广西壮族自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L26) · [第 3 条 · 并列工作原则逐项记录](条文补录14114.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L262) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录14041.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录14130.lean#L419) · [第 7 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L120) · [第 8 条 · 适用语境与禁止行为](条文补录14130.lean#L436) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L280) · [第 10 条 · 机构身份与应办事项记录](条文补录14088.lean#L298) · [第 11 条 · 机构身份与可选事项记录](条文补录14088.lean#L316) · [第 12 条 · 同一记录办理事项核对](条文补录14007.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14088.lean#L334) · [第 14 条 · 机构身份与应办事项记录](条文补录14088.lean#L352) · [第 15 条 · 指定主体实际经办的核对](条文补录14079.lean#L112) · [第 16 条 · 机构身份与应办事项记录](条文补录14088.lean#L370) · [第 17 条 · 指定主体实际经办的核对](条文补录14079.lean#L129) · [第 18 条 · 机构身份与应办事项记录](条文补录14088.lean#L388) · [第 19 条 · 两项措施逐项核对](条文补录14110.lean#L240) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 21 条 · 机构身份与应办事项记录](条文补录14088.lean#L406) · [第 22 条 · 指定主体实际经办的核对](条文补录14079.lean#L146) · [第 23 条 · 机构身份与应办事项记录](条文补录14088.lean#L424) · [第 24 条 · 完整前件与可选分支](条文补录14027.lean#L62) · [第 25 条 · 义务履行逐份记录核对](条文补录14123.lean#L12) · [第 26 条 · 机构身份与应办事项记录](条文补录14088.lean#L442) · [第 27 条 · 机构身份与应办事项记录](条文补录14088.lean#L460) · [第 28 条 · 机构身份与应办事项记录](条文补录14088.lean#L478) · [第 29 条 · 机构身份与应办事项记录](条文补录14088.lean#L496) · [第 30 条 · 同一义务下的连续要求记录](条文补录14004.lean#L249) · [第 31 条 · 机构身份与应办事项记录](条文补录14088.lean#L514) · [第 32 条 · 机构身份与应办事项记录](条文补录14088.lean#L532) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L58) · [第 34 条 · 机构身份与应办事项记录](条文补录14088.lean#L550) · [第 35 条 · 实施事项](条文补录14008.lean#L12) · [第 36 条 · 触发事实下的义务记录](条文补录14051.lean#L13) · [第 37 条 · 机构身份与应办事项记录](条文补录14088.lean#L568) · [第 38 条 · 机构身份与应办事项记录](条文补录14088.lean#L586) · [第 39 条 · 机构身份与应办事项记录](条文补录14088.lean#L604) · [第 40 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L138) · [第 41 条 · 机构身份与应办事项记录](条文补录14088.lean#L622) · [第 42 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L12) · [第 43 条 · 机构身份与应办事项记录](条文补录14088.lean#L640) · [第 44 条 · 机构身份与应办事项记录](条文补录14088.lean#L658) · [45](广西壮族自治区中小企业促进条例.lean#L11) · [第 46 条 · 适用语境与禁止行为](条文补录14130.lean#L453) · [第 47 条 · 机构身份与应办事项记录](条文补录14088.lean#L676) · [第 48 条 · 协同原则与两端核对](条文补录14107.lean#L11) · [第 49 条 · 机构身份与应办事项记录](条文补录14088.lean#L694) · [第 50 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [51](广西壮族自治区中小企业促进条例.lean#L30) · [第 52 条 · 处分对象与直接责任核对](条文补录14039.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L70) |
| [广西壮族自治区乡、民族乡、镇人民代表大会工作条例](原文/广西壮族自治区乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L101) · [第 2 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L712) · [第 5 条 · 主语或事项与履行记录](条文补录14045.lean#L66) · [第 6 条 · 明示预算列入核对](条文补录14017.lean#L11) · [第 7 条 · 转引依据与办理记录](条文补录14069.lean#L74) · [第 8 条 · 地方会议名义任期](条文补录18601.lean#L9) · [第 9 条 · 列举事项的分项归属](条文补录14048.lean#L63) · [第 10 条 · 相邻行为分别核对权利与权利](条文补录17701.lean#L48) · [第 11 条 · 指定主体作出决定的核对](条文补录14079.lean#L163) · [第 12 条 · 乡镇首会两个月期限](条文补录29401.lean#L8) · [第 13 条 · 列举事项的分项归属](条文补录14048.lean#L80) · [第 14 条 · 适用语境与履行义务](条文补录14130.lean#L470) · [第 15 条 · 指定事件之前的办理记录](条文补录14052.lean#L26) · [第 16 条 · 指定主体实际经办的核对](条文补录14079.lean#L180) · [第 17 条 · 可选行为记录](条文补录14102.lean#L12) · [第 18 条 · 明列经办方与办理记录](条文补录14002.lean#L12) · [第 19 条 · 机构身份与应办事项记录](条文补录14088.lean#L730) · [第 20 条 · 全体过半数核对](条文补录14072.lean#L12) · [第 21 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L156) · [第 22 条 · 指定主体作出决定的核对](条文补录14079.lean#L197) · [第 23 条 · 适用语境与履行义务](条文补录14130.lean#L487) · [24](广西壮族自治区乡、民族乡、镇人民代表大会工作条例.lean#L11) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L12) · [第 26 条 · 明列经办方与办理记录](条文补录14002.lean#L27) · [第 27 条 · 转引依据与办理记录](条文补录14069.lean#L90) · [第 28 条 · 主语或事项与履行记录](条文补录14045.lean#L84) · [第 29 条 · 指定主体实际经办的核对](条文补录14079.lean#L214) · [第 30 条 · 机构身份与应办事项记录](条文补录14088.lean#L748) · [31](广西壮族自治区乡、民族乡、镇人民代表大会工作条例.lean#L31) · [第 32 条 · 适用语境与履行义务](条文补录14130.lean#L504) · [第 33 条 · 适用语境与履行义务](条文补录14130.lean#L521) · [第 34 条 · 机构身份与应办事项记录](条文补录14088.lean#L766) · [第 35 条 · 机构身份与应办事项记录](条文补录14088.lean#L784) · [第 36 条 · 同句分段核对禁止与义务](条文补录14104.lean#L174) · [第 37 条 · 职责清单中适用项目的记录](条文补录14048.lean#L97) · [第 38 条 · 所列场合的承办核对](条文补录14060.lean#L12) · [第 39 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 40 条 · 指定主体实际经办的核对](条文补录14079.lean#L231) · [第 41 条 · 适用语境与履行义务](条文补录14130.lean#L538) · [第 42 条 · 适用语境与履行义务](条文补录14130.lean#L555) · [第 43 条 · 特定发言或表决不受追究](条文补录23201.lean#L29) · [第 44 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 45 条 · 选项和选项分句分别核对](条文补录14144.lean#L12) · [第 46 条 · 所据情况和办理记录](条文补录14014.lean#L46) · [第 47 条 · 明列经办方与办理记录](条文补录14002.lean#L42) · [第 48 条 · 所据情况和办理记录](条文补录14014.lean#L63) · [第 49 条 · 限定方式与行使权利](条文补录14130.lean#L572) · [第 50 条 · 补选、选区与表决期间](条文补录36501.lean#L8) · [第 51 条 · 指定主体实际经办的核对](条文补录14079.lean#L248) · [第 52 条 · 何时开始施行](条文补录14201.lean#L84) |
| [广西壮族自治区乡村振兴促进条例](原文/广西壮族自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3) | 87 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L41) · [第 3 条 · 主语或事项与履行记录](条文补录14045.lean#L102) · [第 4 条 · 适用语境与履行义务](条文补录14130.lean#L589) · [第 5 条 · 机构身份与应办事项记录](条文补录14088.lean#L802) · [第 6 条 · 机构身份与职责记录](条文补录14088.lean#L820) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L838) · [第 8 条 · 机构身份与应办事项记录](条文补录14088.lean#L856) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L874) · [第 10 条 · 转引依据与办理记录](条文补录14069.lean#L106) · [第 11 条 · 机构身份与应办事项记录](条文补录14088.lean#L892) · [第 12 条 · 机构身份与应办事项记录](条文补录14088.lean#L910) · [第 13 条 · 正向行为及其限定核对](条文补录14119.lean#L44) · [第 14 条 · 机构身份与应办事项记录](条文补录14088.lean#L928) · [第 15 条 · 工作措施与目标分列核对](条文补录14110.lean#L259) · [第 16 条 · 工作措施与目标分列核对](条文补录14110.lean#L278) · [第 17 条 · 机构身份与应办事项记录](条文补录14088.lean#L946) · [第 18 条 · 机构身份与应办事项记录](条文补录14088.lean#L964) · [第 19 条 · 机构身份与应办事项记录](条文补录14088.lean#L982) · [第 20 条 · 适用语境与履行义务](条文补录14130.lean#L606) · [第 21 条 · 机构身份与应办事项记录](条文补录14088.lean#L1000) · [第 22 条 · 机构身份与应办事项记录](条文补录14088.lean#L1018) · [第 23 条 · 机构身份与应办事项记录](条文补录14088.lean#L1036) · [第 24 条 · 机构身份与应办事项记录](条文补录14088.lean#L1054) · [第 25 条 · 机构身份与应办事项记录](条文补录14088.lean#L1072) · [第 26 条 · 义务履行逐份记录核对](条文补录14123.lean#L30) · [第 27 条 · 机构身份与应办事项记录](条文补录14088.lean#L1090) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L467) · [第 29 条 · 机构身份与应办事项记录](条文补录14088.lean#L1108) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 31 条 · 明示途径核对](条文补录14015.lean#L12) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 35 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 36 条 · 工作措施与目标分列核对](条文补录14110.lean#L297) · [第 37 条 · 机构身份与应办事项记录](条文补录14088.lean#L1126) · [第 38 条 · 机构身份与应办事项记录](条文补录14088.lean#L1144) · [第 39 条 · 机构身份与应办事项记录](条文补录14088.lean#L1162) · [第 40 条 · 机构身份与应办事项记录](条文补录14088.lean#L1180) · [第 41 条 · 机构身份与应办事项记录](条文补录14088.lean#L1198) · [第 42 条 · 机构身份与应办事项记录](条文补录14088.lean#L1216) · [第 43 条 · 机构身份与应办事项记录](条文补录14088.lean#L1234) · [第 44 条 · 同一记录办理事项核对](条文补录14007.lean#L27) · [第 45 条 · 政策表述与事项](条文补录14112.lean#L27) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 47 条 · 机构身份与应办事项记录](条文补录14088.lean#L1252) · [第 48 条 · 机构身份与应办事项记录](条文补录14088.lean#L1270) · [第 49 条 · 机构身份与应办事项记录](条文补录14088.lean#L1288) · [第 50 条 · 机构身份与应办事项记录](条文补录14088.lean#L1306) · [第 51 条 · 机构身份与应办事项记录](条文补录14088.lean#L1324) · [第 52 条 · 同一记录办理事项核对](条文补录14007.lean#L43) · [第 53 条 · 机构身份与应办事项记录](条文补录14088.lean#L1342) · [第 54 条 · 机构身份与应办事项记录](条文补录14088.lean#L1360) · [第 55 条 · 机构身份与应办事项记录](条文补录14088.lean#L1378) · [第 56 条 · 列明手段与对应事项核对](条文补录14067.lean#L11) · [第 57 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 58 条 · 机构身份与应办事项记录](条文补录14088.lean#L1396) · [第 59 条 · 机构身份与应办事项记录](条文补录14829.lean#L10) · [第 60 条 · 机构身份与应办事项记录](条文补录14088.lean#L1414) · [第 61 条 · 机构身份与应办事项记录](条文补录14088.lean#L1432) · [第 62 条 · 依明示要求办理](条文补录14058.lean#L12) · [第 63 条 · 建立与健全事项](条文补录14076.lean#L12) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 65 条 · 机构身份与应办事项记录](条文补录14088.lean#L1450) · [第 66 条 · 机构身份与应办事项记录](条文补录14088.lean#L1468) · [第 67 条 · 机构身份与应办事项记录](条文补录14088.lean#L1486) · [第 68 条 · 机构身份与应办事项记录](条文补录14088.lean#L1504) · [第 69 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 70 条 · 机构身份与应办事项记录](条文补录14088.lean#L1522) · [第 71 条 · 明示途径核对](条文补录14015.lean#L25) · [第 72 条 · 机构身份与应办事项记录](条文补录14088.lean#L1540) · [第 73 条 · 机构身份与应办事项记录](条文补录14088.lean#L1558) · [第 74 条 · 机构身份与应办事项记录](条文补录14088.lean#L1576) · [第 75 条 · 按项核对办理要求](条文补录14061.lean#L29) · [第 76 条 · 机构身份与应办事项记录](条文补录14088.lean#L1594) · [77](广西壮族自治区乡村振兴促进条例.lean#L11) · [第 78 条 · 适用语境与选择办理](条文补录14130.lean#L623) · [第 79 条 · 机构身份与应办事项记录](条文补录14088.lean#L1612) · [第 80 条 · 机构身份与应办事项记录](条文补录14088.lean#L1630) · [81](广西壮族自治区乡村振兴促进条例.lean#L28) · [第 82 条 · 机构身份与应办事项记录](条文补录14088.lean#L1648) · [第 83 条 · 机构身份与应办事项记录](条文补录14088.lean#L1666) · [第 84 条 · 完整前件与应办分支](条文补录14027.lean#L79) · [第 85 条 · 处理依据转引核对](条文补录14031.lean#L83) · [第 86 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 87 条 · 何时开始施行](条文补录14201.lean#L98) |
| [广西壮族自治区乡村规划建设管理条例](原文/广西壮族自治区乡村规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb) | 66 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L56) · [第 3 条 · 机构身份与应办事项记录](条文补录14088.lean#L1684) · [第 4 条 · 主语或事项与履行记录](条文补录14045.lean#L121) · [第 5 条 · 机构身份与应办事项记录](条文补录14088.lean#L1702) · [第 6 条 · 机构身份与职责记录](条文补录14088.lean#L1720) · [第 7 条 · 职责清单中适用项目的记录](条文补录14048.lean#L114) · [第 8 条 · 机构身份与应办事项记录](条文补录14088.lean#L1738) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L1756) · [第 10 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 11 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 12 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L192) · [第 14 条 · 应为事项正反记录核对](条文补录14025.lean#L12) · [第 15 条 · 指定事件之后的办理记录](条文补录14052.lean#L42) · [第 16 条 · 指定事件之后的办理记录](条文补录14052.lean#L58) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L266) · [18](广西壮族自治区乡村规划建设管理条例.lean#L11) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 20 条 · 直接禁止行为](条文补录14128.lean#L13) · [第 21 条 · 同句分段核对义务与义务](条文补录14104.lean#L210) · [第 22 条 · 逐项要求的履行记录](条文补录14048.lean#L131) · [第 23 条 · 指定事件之前的办理记录](条文补录14052.lean#L74) · [第 24 条 · 逐项要求的履行记录](条文补录14048.lean#L148) · [第 25 条 · 机构身份与可选事项记录](条文补录14088.lean#L1774) · [第 26 条 · 按条内指引核对完整前件与排除分支](条文补录18501.lean#L11) · [第 27 条 · 机构身份与应办事项记录](条文补录14088.lean#L1792) · [28](广西壮族自治区乡村规划建设管理条例.lean#L26) · [第 29 条 · 机构身份与应办事项记录](条文补录14089.lean#L10) · [第 30 条 · 按项核对办理要求](条文补录14061.lean#L46) · [第 31 条 · 行为限制对象与共同例外](条文补录27201.lean#L30) · [第 32 条 · 机构身份与应办事项记录](条文补录14089.lean#L28) · [第 33 条 · 机构身份与应办事项记录](条文补录14089.lean#L46) · [第 34 条 · 机构身份与应办事项记录](条文补录14089.lean#L64) · [第 35 条 · 适用语境与履行义务](条文补录14130.lean#L640) · [第 36 条 · 义务和禁令分句分别核对](条文补录14144.lean#L28) · [第 37 条 · 适用语境与履行义务](条文补录14130.lean#L657) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 39 条 · 转引依据与办理记录](条文补录14069.lean#L122) · [第 40 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L30) · [第 41 条 · 列举事项的分项归属](条文补录14048.lean#L165) · [第 42 条 · 完整前件与应办分支](条文补录14027.lean#L96) · [第 43 条 · 适用语境与履行义务](条文补录14130.lean#L674) · [第 44 条 · 机构身份与禁止事项记录](条文补录14089.lean#L82) · [第 45 条 · 机构身份与应办事项记录](条文补录14089.lean#L100) · [第 46 条 · 机构身份与可选事项记录](条文补录14089.lean#L118) · [第 47 条 · 机构身份与应办事项记录](条文补录14089.lean#L136) · [第 48 条 · 遵照依据核对](条文补录14015.lean#L38) · [第 49 条 · 机构身份与应办事项记录](条文补录14089.lean#L154) · [第 50 条 · 机构身份与应办事项记录](条文补录14089.lean#L172) · [第 51 条 · 适用语境与禁止行为](条文补录14130.lean#L691) · [第 52 条 · 机构身份与应办事项记录](条文补录14089.lean#L190) · [第 53 条 · 适用语境与履行义务](条文补录14130.lean#L708) · [第 54 条 · 同句分段核对义务与义务](条文补录14104.lean#L228) · [第 55 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 56 条 · 处理依据转引核对](条文补录14031.lean#L101) · [第 57 条 · 处分对象与直接责任核对](条文补录14039.lean#L27) · [第 58 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L48) · [第 59 条 · 条件许可行为](条文补录14109.lean#L12) · [第 60 条 · 列举行为择一核对](条文补录14010.lean#L11) · [第 61 条 · 责令事项及前提核对](条文补录14031.lean#L119) · [第 62 条 · 责令事项及前提核对](条文补录14031.lean#L137) · [第 63 条 · 刑事责任分支](条文补录14127.lean#L13) · [第 64 条 · 参照依据与可比性记录](条文补录14069.lean#L138) · [第 65 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 66 条 · 何时开始施行](条文补录14201.lean#L126) |
| [广西壮族自治区产品质量监督管理条例](原文/广西壮族自治区产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L155) · [第 2 条 · 另有规定援引核对](条文补录14055.lean#L11) · [第 3 条 · 机构身份与应办事项记录](条文补录14089.lean#L208) · [第 4 条 · 指定主体实际经办的核对](条文补录14079.lean#L265) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L226) · [第 6 条 · 办事时间与组织方式的限定](条文补录36401.lean#L29) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 8 条 · 指定主体实际经办的核对](条文补录14079.lean#L282) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L659) · [10](广西壮族自治区产品质量监督管理条例.lean#L11) · [第 11 条 · 列明手段与对应事项核对](条文补录14067.lean#L26) · [12](广西壮族自治区产品质量监督管理条例.lean#L27) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L677) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 15 条 · 适用语境与履行义务](条文补录14130.lean#L725) · [第 16 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 17 条 · 适用语境与履行义务](条文补录14130.lean#L742) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 19 条 · 适用语境与履行义务](条文补录14130.lean#L759) · [第 20 条 · 主语或事项与履行记录](条文补录14045.lean#L139) · [第 21 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 24 条 · 对应履行行为与禁止行为](条文补录14078.lean#L12) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 27 条 · 责令事项及前提核对](条文补录14031.lean#L155) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 29 条 · 何时开始施行](条文补录14201.lean#L140) |
| [广西壮族自治区人力资源市场条例](原文/广西壮族自治区人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L173) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L71) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L30) · [第 4 条 · 适用语境与履行义务](条文补录14130.lean#L776) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L244) · [第 6 条 · 直接负责事项](条文补录14074.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L262) · [第 8 条 · 转引依据与办理记录](条文补录14069.lean#L154) · [第 9 条 · 机构身份与应办事项记录](条文补录14089.lean#L280) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L298) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L170) · [第 12 条 · 工作措施与目标分列核对](条文补录14110.lean#L316) · [第 13 条 · 列明手段与对应事项核对](条文补录14067.lean#L41) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L316) · [第 15 条 · 推进职责核对](条文补录14108.lean#L26) · [第 16 条 · 机构身份与可选事项记录](条文补录14089.lean#L334) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L283) · [第 18 条 · 同一义务下的连续要求记录](条文补录14004.lean#L300) · [第 19 条 · 机构身份与应办事项记录](条文补录14089.lean#L352) · [第 20 条 · 指定主体实际经办的核对](条文补录14079.lean#L299) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 22 条 · 机构身份与应办事项记录](条文补录14089.lean#L370) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L388) · [第 24 条 · 同句分段核对禁止与义务](条文补录14104.lean#L246) · [第 25 条 · 完整前件与应办分支](条文补录14027.lean#L113) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L66) · [第 27 条 · 按项核对办理要求](条文补录14061.lean#L63) · [28](广西壮族自治区人力资源市场条例.lean#L11) · [29](广西壮族自治区人力资源市场条例.lean#L28) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L406) · [第 31 条 · 机构身份与应办事项记录](条文补录14089.lean#L424) · [第 32 条 · 完整前件与应办分支](条文补录14027.lean#L130) · [第 33 条 · 同句分段核对义务与禁止](条文补录14104.lean#L264) · [第 34 条 · 列举禁令的行为命中](条文补录14048.lean#L182) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 36 条 · 办事时间与组织方式的限定](条文补录36401.lean#L48) · [第 37 条 · 完整前件与应办分支](条文补录14027.lean#L147) · [第 38 条 · 机构身份与应办事项记录](条文补录14089.lean#L442) · [第 39 条 · 明示的遵守事项与依据](条文补录25501.lean#L9) · [第 40 条 · 机构身份与应办事项记录](条文补录14089.lean#L460) · [第 41 条 · 适用语境与履行义务](条文补录14130.lean#L793) · [第 42 条 · 机构身份与应办事项记录](条文补录14089.lean#L478) · [第 43 条 · 适用语境与履行义务](条文补录14130.lean#L810) · [第 44 条 · 机构身份与应办事项记录](条文补录14089.lean#L496) · [第 45 条 · 机构身份与应办事项记录](条文补录14089.lean#L514) · [第 46 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L282) · [第 47 条 · 机构身份与应办事项记录](条文补录14089.lean#L532) · [第 48 条 · 机构身份与应办事项记录](条文补录14089.lean#L550) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 50 条 · 处理依据转引核对](条文补录14031.lean#L173) · [第 51 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 52 条 · 责令改正事项核对](条文补录14035.lean#L26) · [第 53 条 · 责令事项及前提核对](条文补录14031.lean#L191) · [第 54 条 · 处分对象与直接责任核对](条文补录14039.lean#L43) · [第 55 条 · 何时开始施行](条文补录14201.lean#L154) |
| [广西壮族自治区人口和计划生育条例](原文/广西壮族自治区人口和计划生育条例.md) | [法源](https://www.gxrd.gov.cn/html/art191908.html) | 50 | [1](广西壮族自治区人口和计划生育条例.lean#L69) · [2](广西壮族自治区人口和计划生育条例.lean#L87) · [3](广西壮族自治区人口和计划生育条例.lean#L104) · [4](广西壮族自治区人口和计划生育条例.lean#L120) · [5](广西壮族自治区人口和计划生育条例.lean#L140) · [6](广西壮族自治区人口和计划生育条例.lean#L159) · [7](广西壮族自治区人口和计划生育条例.lean#L183) · [8](广西壮族自治区人口和计划生育条例.lean#L199) · [9](广西壮族自治区人口和计划生育条例.lean#L215) · [10](广西壮族自治区人口和计划生育条例.lean#L231) · [11](广西壮族自治区人口和计划生育条例.lean#L247) · [12](广西壮族自治区人口和计划生育条例.lean#L263) · [13](广西壮族自治区人口和计划生育条例.lean#L281) · [14](广西壮族自治区人口和计划生育条例.lean#L297) · [15](广西壮族自治区人口和计划生育条例.lean#L319) · [16](广西壮族自治区人口和计划生育条例.lean#L338) · [17](广西壮族自治区人口和计划生育条例.lean#L354) · [18](广西壮族自治区人口和计划生育条例.lean#L370) · [19](广西壮族自治区人口和计划生育条例.lean#L386) · [20](广西壮族自治区人口和计划生育条例.lean#L402) · [21](广西壮族自治区人口和计划生育条例.lean#L420) · [22](广西壮族自治区人口和计划生育条例.lean#L440) · [23](广西壮族自治区人口和计划生育条例.lean#L461) · [24](广西壮族自治区人口和计划生育条例.lean#L484) · [25](广西壮族自治区人口和计划生育条例.lean#L500) · [26](广西壮族自治区人口和计划生育条例.lean#L516) · [27](广西壮族自治区人口和计划生育条例.lean#L36) · [28](广西壮族自治区人口和计划生育条例.lean#L532) · [29](广西壮族自治区人口和计划生育条例.lean#L546) · [30](广西壮族自治区人口和计划生育条例.lean#L562) · [31](广西壮族自治区人口和计划生育条例.lean#L578) · [32](广西壮族自治区人口和计划生育条例.lean#L594) · [33](广西壮族自治区人口和计划生育条例.lean#L610) · [34](广西壮族自治区人口和计划生育条例.lean#L626) · [35](广西壮族自治区人口和计划生育条例.lean#L642) · [36](广西壮族自治区人口和计划生育条例.lean#L659) · [37](广西壮族自治区人口和计划生育条例.lean#L680) · [38](广西壮族自治区人口和计划生育条例.lean#L694) · [39](广西壮族自治区人口和计划生育条例.lean#L707) · [40](广西壮族自治区人口和计划生育条例.lean#L728) · [41](广西壮族自治区人口和计划生育条例.lean#L746) · [42](广西壮族自治区人口和计划生育条例.lean#L763) · [43](广西壮族自治区人口和计划生育条例.lean#L785) · [44](广西壮族自治区人口和计划生育条例.lean#L801) · [45](广西壮族自治区人口和计划生育条例.lean#L820) · [46](广西壮族自治区人口和计划生育条例.lean#L841) · [47](广西壮族自治区人口和计划生育条例.lean#L857) · [48](广西壮族自治区人口和计划生育条例.lean#L875) · [49](广西壮族自治区人口和计划生育条例.lean#L890) · [50](广西壮族自治区人口和计划生育条例.lean#L912) |
| [广西壮族自治区人民代表大会代表建议、批评和意见工作条例](原文/广西壮族自治区人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L191) · [第 2 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 3 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 4 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 5 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L7) · [第 6 条 · 同句分段核对义务与义务](条文补录14104.lean#L300) · [第 7 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14130.lean#L827) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L317) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L844) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L318) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L861) · [第 14 条 · 明示承办与办理环节](条文补录14012.lean#L10) · [第 15 条 · 机构身份与可选事项记录](条文补录14089.lean#L568) · [第 16 条 · 机构身份与应办事项记录](条文补录14089.lean#L586) · [第 17 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 18 条 · 适用语境与履行义务](条文补录14130.lean#L878) · [第 19 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 20 条 · 指定主体共同办理的核对](条文补录14079.lean#L316) · [第 21 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L334) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L604) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L622) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L640) · [第 26 条 · 明列经办方与办理记录](条文补录14002.lean#L57) · [第 27 条 · 适用语境与履行义务](条文补录14130.lean#L895) · [第 28 条 · 同句分段核对义务与义务](条文补录14104.lean#L336) · [第 29 条 · 可选行为记录](条文补录14102.lean#L31) · [30](广西壮族自治区人民代表大会代表建议、批评和意见工作条例.lean#L11) · [第 31 条 · 机构身份与应办事项记录](条文补录14089.lean#L658) · [第 32 条 · 应为事项正反记录核对](条文补录14025.lean#L32) · [第 33 条 · 完整前件与应办分支](条文补录14027.lean#L164) · [第 34 条 · 机构身份与应办事项记录](条文补录14089.lean#L676) · [第 35 条 · 机构身份与应办事项记录](条文补录14089.lean#L694) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 37 条 · 明列经办方与办理记录](条文补录14002.lean#L72) · [第 38 条 · 指定主体实际经办的核对](条文补录14079.lean#L333) · [第 39 条 · 指定主体实际经办的核对](条文补录14079.lean#L350) · [第 40 条 · 指定主体实际经办的核对](条文补录14079.lean#L367) · [第 41 条 · 同一义务下的连续要求记录](条文补录14004.lean#L351) · [第 42 条 · 前置时点下的义务记录](条文补录14051.lean#L30) · [第 43 条 · 同一义务下的连续要求记录](条文补录14004.lean#L368) · [第 44 条 · 适用语境与选择办理](条文补录14130.lean#L912) · [第 45 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 46 条 · 机构身份与应办事项记录](条文补录14089.lean#L712) · [47](广西壮族自治区人民代表大会代表建议、批评和意见工作条例.lean#L31) · [第 48 条 · 指定主体实际经办的核对](条文补录14079.lean#L384) · [第 49 条 · 工作措施与目标分列核对](条文补录14110.lean#L335) · [第 50 条 · 责令事项及前提核对](条文补录14031.lean#L209) · [第 51 条 · 参照依据与可比性记录](条文补录14069.lean#L186) · [第 52 条 · 明示并列义务同案核对](条文补录14066.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L168) |
| [广西壮族自治区人民代表大会代表视察办法](原文/广西壮族自治区人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L209) · [第 2 条 · 活动期间的办理记录](条文补录14052.lean#L90) · [第 3 条 · 适用语境与履行义务](条文补录14130.lean#L929) · [第 4 条 · 列举事项的分项归属](条文补录14048.lean#L199) · [第 5 条 · 指定事件之前的办理记录](条文补录14052.lean#L106) · [第 6 条 · 适用语境与选择办理](条文补录14130.lean#L946) · [第 7 条 · 指定主体实际经办的核对](条文补录14079.lean#L401) · [8](广西壮族自治区人民代表大会代表视察办法.lean#L11) · [9](广西壮族自治区人民代表大会代表视察办法.lean#L27) · [第 10 条 · 适用语境与选择办理](条文补录14130.lean#L963) · [第 11 条 · 正向行为及其限定核对](条文补录14119.lean#L60) · [第 12 条 · 适用语境与选择办理](条文补录14130.lean#L980) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L997) · [第 14 条 · 可选行为记录](条文补录14102.lean#L50) · [第 15 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录14119.lean#L76) · [第 17 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 18 条 · 参照依据与可比性记录](条文补录14069.lean#L202) · [第 19 条 · 何时开始施行](条文补录14201.lean#L182) |
| [广西壮族自治区人民代表大会代表议案工作规则](原文/广西壮族自治区人民代表大会代表议案工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L227) · [2](广西壮族自治区人民代表大会代表议案工作规则.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14130.lean#L1014) · [第 4 条 · 同句分段核对义务与义务](条文补录14104.lean#L354) · [第 5 条 · 按项核对可选方式](条文补录14061.lean#L80) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 7 条 · 主语或事项与履行记录](条文补录14045.lean#L157) · [第 8 条 · 适用语境与履行义务](条文补录14130.lean#L1031) · [第 9 条 · 适用语境与履行义务](条文补录14130.lean#L1048) · [第 10 条 · 主语或事项与履行记录](条文补录14045.lean#L175) · [第 11 条 · 向字限定与同案行为核对](条文补录14018.lean#L26) · [第 12 条 · 指定事件之后的办理记录](条文补录14052.lean#L122) · [第 13 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L372) · [第 14 条 · 委员会的设立记录](条文补录14036.lean#L12) · [15](广西壮族自治区人民代表大会代表议案工作规则.lean#L34) · [第 16 条 · 适用语境与履行义务](条文补录14130.lean#L1065) · [第 17 条 · 适用语境与选择办理](条文补录14130.lean#L1082) · [第 18 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 19 条 · 撤回后终止审议或质询](条文补录18601.lean#L24) · [第 20 条 · 明列事项的承办核对](条文补录14060.lean#L29) · [第 21 条 · 完整前件与应办分支](条文补录14027.lean#L181) · [第 22 条 · 义务和选项分句分别核对](条文补录14144.lean#L44) · [第 23 条 · 义务中的两个备选分支](条文补录14103.lean#L30) · [第 24 条 · 指定主体实际经办的核对](条文补录14079.lean#L418) · [第 25 条 · 适用语境与履行义务](条文补录14130.lean#L1099) · [第 26 条 · 指定事件之后的办理记录](条文补录14052.lean#L138) · [第 27 条 · 计量要求的包含式上限](条文补录14075.lean#L11) · [第 28 条 · 可选行为记录](条文补录14102.lean#L69) · [第 29 条 · 参照依据与可比性记录](条文补录14069.lean#L218) · [第 30 条 · 何时开始施行](条文补录14201.lean#L196) |
| [广西壮族自治区人民代表大会常务委员会人事任免办法](原文/广西壮族自治区人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L245) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 4 条 · 指定主体实际经办的核对](条文补录14079.lean#L435) · [第 5 条 · 同句分段核对义务与义务](条文补录14104.lean#L390) · [第 6 条 · 指定主体实际经办的核对](条文补录14079.lean#L452) · [第 7 条 · 适用语境与选择办理](条文补录14130.lean#L1116) · [第 8 条 · 指定事件之前的办理记录](条文补录14052.lean#L154) · [第 9 条 · 适用语境与履行义务](条文补录14130.lean#L1133) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L1150) · [第 11 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 12 条 · 条件与行为同案核对](条文补录14085.lean#L11) · [第 13 条 · 义务事项明示除外核对](条文补录14054.lean#L11) · [14](广西壮族自治区人民代表大会常务委员会人事任免办法.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14130.lean#L1167) · [第 16 条 · 完整前件与应办分支](条文补录14027.lean#L198) · [第 17 条 · 适用语境与履行义务](条文补录14130.lean#L1184) · [第 18 条 · 适用语境与履行义务](条文补录14130.lean#L1201) · [第 19 条 · 完整前件与可选分支](条文补录14027.lean#L215) · [第 20 条 · 适用语境与选择办理](条文补录14130.lean#L1218) · [21](广西壮族自治区人民代表大会常务委员会人事任免办法.lean#L28) · [第 22 条 · 指定主体作出决定的核对](条文补录14079.lean#L469) · [第 23 条 · 转引依据与办理记录](条文补录14069.lean#L234) · [第 24 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 25 条 · 参照依据与可比性记录](条文补录14069.lean#L250) · [第 26 条 · 何时开始施行](条文补录14201.lean#L210) |
| [广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法](原文/广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb) | 14 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L263) · [第 2 条 · 机构身份与职责记录](条文补录14089.lean#L730) · [第 3 条 · 适用语境与履行义务](条文补录14130.lean#L1235) · [第 4 条 · 列举事项的分项归属](条文补录14048.lean#L216) · [第 5 条 · 指定事件之前的办理记录](条文补录14052.lean#L170) · [第 6 条 · 适用语境与履行义务](条文补录14130.lean#L1252) · [第 7 条 · 所据情况和办理记录](条文补录14014.lean#L80) · [第 8 条 · 适用语境与履行义务](条文补录14130.lean#L1269) · [第 9 条 · 适用语境与履行义务](条文补录14130.lean#L1286) · [10](广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.lean#L11) · [第 11 条 · 分工和事项分别核对](条文补录14042.lean#L10) · [第 12 条 · 同一义务下的连续要求记录](条文补录14004.lean#L385) · [13](广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法.lean#L28) · [第 14 条 · 何时开始施行](条文补录14201.lean#L227) |
| [广西壮族自治区人民代表大会常务委员会议事规则](原文/广西壮族自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L281) · [第 2 条 · 完整前件与适用依据分支](条文补录14027.lean#L232) · [第 3 条 · 转引依据与办理记录](条文补录14069.lean#L266) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 6 条 · 主语或事项与履行记录](条文补录14045.lean#L193) · [第 7 条 · 指定主体作出决定的核对](条文补录14079.lean#L486) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L748) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L402) · [第 10 条 · 指定主体实际经办的核对](条文补录14079.lean#L503) · [11](广西壮族自治区人民代表大会常务委员会议事规则.lean#L11) · [第 12 条 · 可选行为记录](条文补录14102.lean#L88) · [第 13 条 · 指定事件之前的办理记录](条文补录14052.lean#L186) · [第 14 条 · 指定主体实际经办的核对](条文补录14079.lean#L520) · [第 15 条 · 适用语境与履行义务](条文补录14130.lean#L1303) · [第 16 条 · 机构身份与应办事项记录](条文补录14089.lean#L766) · [第 17 条 · 完整前件与应办分支](条文补录14027.lean#L249) · [第 18 条 · 会议公开和议程暂缓条件](条文补录14101.lean#L11) · [第 19 条 · 适用语境与选择办理](条文补录14130.lean#L1320) · [第 20 条 · 机构身份与可选事项记录](条文补录14089.lean#L784) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L802) · [第 22 条 · 完整前件与应办分支](条文补录14027.lean#L266) · [第 23 条 · 可选委托记录](条文补录14102.lean#L107) · [第 24 条 · 义务和义务分句分别核对](条文补录14144.lean#L60) · [第 25 条 · 指定主体实际经办的核对](条文补录14079.lean#L537) · [第 26 条 · 机构身份与可选事项记录](条文补录14089.lean#L820) · [第 27 条 · 适用语境与选择办理](条文补录14130.lean#L1337) · [第 28 条 · 议程及表决前阶段核对](条文补录14009.lean#L12) · [第 29 条 · 可选决策程序](条文补录14040.lean#L12) · [30](广西壮族自治区人民代表大会常务委员会议事规则.lean#L37) · [第 31 条 · 适用语境与选择办理](条文补录14130.lean#L1354) · [第 32 条 · 适用语境与选择办理](条文补录14130.lean#L1371) · [第 33 条 · 按项核对审议与决定事项](条文补录14061.lean#L97) · [第 34 条 · 可选委托记录](条文补录14102.lean#L126) · [第 35 条 · 指定事件之后的办理记录](条文补录14052.lean#L202) · [第 36 条 · 同句分段核对义务与义务](条文补录14104.lean#L408) · [第 37 条 · 机构身份与可选事项记录](条文补录14089.lean#L838) · [第 38 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 39 条 · 完整前件与应办分支](条文补录14027.lean#L283) · [第 40 条 · 主语或事项与履行记录](条文补录14045.lean#L211) · [第 41 条 · 适用语境与履行义务](条文补录14130.lean#L1388) · [第 42 条 · 机构身份与应办事项记录](条文补录14089.lean#L856) · [第 43 条 · 指定事件之后的办理记录](条文补录14052.lean#L218) · [第 44 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L426) · [第 45 条 · 适用语境与选择办理](条文补录14130.lean#L1405) · [第 46 条 · 适用语境与选择办理](条文补录14130.lean#L1422) · [第 47 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L444) · [第 48 条 · 撤回后终止审议或质询](条文补录18601.lean#L42) · [第 49 条 · 代表发言表决范围](条文补录18601.lean#L60) · [第 50 条 · 完整前件与应办分支](条文补录14027.lean#L300) · [第 51 条 · 适用语境与履行义务](条文补录14130.lean#L1439) · [第 52 条 · 适用语境与履行义务](条文补录14130.lean#L1456) · [第 53 条 · 明列经办方与办理记录](条文补录14002.lean#L87) · [第 54 条 · 履行时间限定核对](条文补录14006.lean#L10) · [第 55 条 · 何时开始施行](条文补录14201.lean#L244) |
| [广西壮族自治区企业工资集体协商条例](原文/广西壮族自治区企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L299) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L86) · [第 3 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L24) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L419) · [第 5 条 · 适用语境与履行义务](条文补录14130.lean#L1473) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L874) · [第 7 条 · 指定主体实际经办的核对](条文补录14079.lean#L554) · [第 8 条 · 指定主体实际经办的核对](条文补录14079.lean#L571) · [第 9 条 · 完整前件与可选分支](条文补录14027.lean#L317) · [第 10 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L462) · [第 11 条 · 适用语境与选择办理](条文补录14130.lean#L1490) · [12](广西壮族自治区企业工资集体协商条例.lean#L11) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L1507) · [第 14 条 · 按项核对明列职责](条文补录14061.lean#L114) · [第 15 条 · 完整前件与应办分支](条文补录14027.lean#L334) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L84) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 18 条 · 同一事项中的两类活动记录](条文补录35001.lean#L10) · [19](广西壮族自治区企业工资集体协商条例.lean#L26) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L767) · [第 21 条 · 按项核对办理要求](条文补录14061.lean#L131) · [第 22 条 · 完整前件与可选分支](条文补录14027.lean#L351) · [第 23 条 · 完整前件与应办分支](条文补录14027.lean#L368) · [第 24 条 · 完整前件与可选分支](条文补录14027.lean#L385) · [第 25 条 · 可选行为记录](条文补录14102.lean#L145) · [第 26 条 · 适用语境与履行义务](条文补录14130.lean#L1524) · [第 27 条 · 按项核对办理规定](条文补录14061.lean#L148) · [第 28 条 · 机构身份与应办事项记录](条文补录14089.lean#L892) · [第 29 条 · 计量要求的包含式上限](条文补录14075.lean#L25) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L910) · [第 31 条 · 完整前件与指定办理分支](条文补录14027.lean#L402) · [第 32 条 · 按项核对办理要求](条文补录14061.lean#L165) · [第 33 条 · 对字限定与同案行为核对](条文补录14018.lean#L41) · [第 34 条 · 同句分段核对义务与义务](条文补录14104.lean#L480) · [第 35 条 · 义务限定核对·依据或标准](条文补录14118.lean#L33) · [第 36 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 37 条 · 义务和义务分句分别核对](条文补录14144.lean#L76) · [第 38 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L102) · [第 39 条 · 择一事由的触发](条文补录14048.lean#L233) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 41 条 · 可选行为记录](条文补录14102.lean#L164) · [第 42 条 · 适用语境与履行义务](条文补录14130.lean#L1541) · [第 43 条 · 明列事项的承办核对](条文补录14060.lean#L46) · [第 44 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L120) · [第 45 条 · 适用语境与履行义务](条文补录14130.lean#L1558) · [第 46 条 · 完整前件与适用依据分支](条文补录14027.lean#L419) · [第 47 条 · 处理依据转引核对](条文补录14031.lean#L227) · [第 48 条 · 明示承办与办理环节](条文补录14806.lean#L10) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 50 条 · 责令事项及前提核对](条文补录14031.lean#L245) · [第 51 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L138) · [第 52 条 · 刑事责任分支](条文补录14127.lean#L26) · [第 53 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 54 条 · 责令事项及前提核对](条文补录14031.lean#L263) · [第 55 条 · 处分对象及认定核对](条文补录14031.lean#L281) · [第 56 条 · 转引依据与办理记录](条文补录14069.lean#L282) · [第 57 条 · 参照依据与可比性记录](条文补录14069.lean#L298) · [第 58 条 · 何时开始施行](条文补录14201.lean#L278) |
| [广西壮族自治区企业投资项目承诺制规定](原文/广西壮族自治区企业投资项目承诺制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L317) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L101) · [第 3 条 · 并列工作原则逐项记录](条文补录14114.lean#L29) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L436) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L588) · [第 6 条 · 本级或同级预算列入核对](条文补录14017.lean#L27) · [第 7 条 · 指定主体实际经办的核对](条文补录14079.lean#L605) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L928) · [第 9 条 · 工作措施与目标分列核对](条文补录14110.lean#L354) · [第 10 条 · 逐项要求的履行记录](条文补录14048.lean#L250) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 12 条 · 健全或完善事项](条文补录14826.lean#L12) · [第 13 条 · 机构身份与应办事项记录](条文补录14089.lean#L946) · [14](广西壮族自治区企业投资项目承诺制规定.lean#L11) · [第 15 条 · 义务和禁令分句分别核对](条文补录14144.lean#L92) · [第 16 条 · 同句分段核对义务与义务](条文补录14104.lean#L498) · [17](广西壮族自治区企业投资项目承诺制规定.lean#L26) · [第 18 条 · 何时开始施行](条文补录14201.lean#L292) |
| [广西壮族自治区企业民主管理条例](原文/广西壮族自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L335) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L25) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L453) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L470) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L487) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L964) · [第 7 条 · 适用语境与禁止行为](条文补录14130.lean#L1575) · [第 8 条 · 授权范围和办理记录](条文补录14014.lean#L97) · [第 9 条 · 限定方式与履行义务](条文补录14130.lean#L1592) · [第 10 条 · 可选行为中的两个分支](条文补录14103.lean#L48) · [第 11 条 · 适用语境与履行义务](条文补录14130.lean#L1609) · [第 12 条 · 指定主体实际经办的核对](条文补录14079.lean#L622) · [第 13 条 · 列举事项的分项归属](条文补录14048.lean#L267) · [第 14 条 · 按项核对明列职责](条文补录14061.lean#L182) · [第 15 条 · 按项核对办理规定](条文补录14061.lean#L199) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [17](广西壮族自治区企业民主管理条例.lean#L11) · [第 18 条 · 指定主体实际经办的核对](条文补录14079.lean#L639) · [第 19 条 · 指定主体实际经办的核对](条文补录14079.lean#L656) · [第 20 条 · 列举事项的分项归属](条文补录14048.lean#L284) · [第 21 条 · 逐项要求的履行记录](条文补录14048.lean#L301) · [第 22 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 23 条 · 特殊情形下的职工代表资格保留](条文补录39301.lean#L7) · [第 24 条 · 权利行使正反记录核对](条文补录14025.lean#L52) · [第 25 条 · 指定主体实际经办的核对](条文补录14079.lean#L673) · [第 26 条 · 义务分支的明文例外](条文补录14141.lean#L12) · [27](广西壮族自治区企业民主管理条例.lean#L32) · [第 28 条 · 指定主体实际经办的核对](条文补录14079.lean#L690) · [第 29 条 · 可选组织及规划](条文补录14040.lean#L26) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L982) · [第 31 条 · 适用语境与履行义务](条文补录14130.lean#L1626) · [第 32 条 · 同句分段核对禁止与义务](条文补录14104.lean#L516) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 34 条 · 明列经办方与办理记录](条文补录14002.lean#L102) · [第 35 条 · 适用语境与履行义务](条文补录14130.lean#L1643) · [第 36 条 · 适用语境与履行义务](条文补录14130.lean#L1660) · [第 37 条 · 适用语境与履行义务](条文补录14130.lean#L1677) · [第 38 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 39 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 40 条 · 按项核对办理要求](条文补录14061.lean#L216) · [第 41 条 · 机构身份与应办事项记录](条文补录14089.lean#L1000) · [第 42 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L534) · [第 43 条 · 适用语境与履行义务](条文补录14130.lean#L1694) · [第 44 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 45 条 · 单项禁止记录核对](条文补录14013.lean#L32) · [第 46 条 · 主语或事项与履行记录](条文补录14045.lean#L229) · [第 47 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 48 条 · 列举前两项归类核对](条文补录14056.lean#L11) · [第 49 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 50 条 · 列举情形择一核对](条文补录14010.lean#L25) · [第 51 条 · 列举情形择一核对](条文补录14010.lean#L39) · [第 52 条 · 履职行为行政处分核对](条文补录14001.lean#L12) · [第 53 条 · 处分对象及认定核对](条文补录14815.lean#L11) · [第 54 条 · 参照依据与可比性记录](条文补录14069.lean#L314) · [第 55 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L48) · [第 56 条 · 转引依据与办理记录](条文补录14069.lean#L330) · [第 57 条 · 何时开始施行](条文补录14201.lean#L306) |
| [广西壮族自治区优化营商环境条例](原文/广西壮族自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L353) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L66) · [第 3 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L1018) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L1036) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L1054) · [第 7 条 · 工作措施与目标分列核对](条文补录14110.lean#L373) · [第 8 条 · 条件授权分支核对](条文补录14020.lean#L12) · [第 9 条 · 适用语境与履行义务](条文补录14131.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L1072) · [第 11 条 · 适用语境与行使权利](条文补录14131.lean#L28) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 13 条 · 机构身份与禁止事项记录](条文补录14089.lean#L1090) · [第 14 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 15 条 · 完整前件与可选分支](条文补录14027.lean#L436) · [第 16 条 · 另有规定例外核对](条文补录14055.lean#L26) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L1108) · [第 18 条 · 机构身份与应办事项记录](条文补录14089.lean#L1126) · [第 19 条 · 机构身份与应办事项记录](条文补录14089.lean#L1144) · [第 20 条 · 禁止行为逐份记录核对](条文补录14123.lean#L48) · [第 21 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L552) · [第 22 条 · 同句分段核对义务与禁止](条文补录14104.lean#L570) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L1162) · [第 24 条 · 同一义务下的连续要求记录](条文补录14004.lean#L504) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L1180) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L1198) · [第 27 条 · 同一义务下的连续要求记录](条文补录14004.lean#L521) · [第 28 条 · 机构身份与应办事项记录](条文补录14089.lean#L1216) · [第 29 条 · 机构身份与应办事项记录](条文补录14089.lean#L1234) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L1252) · [第 31 条 · 义务和禁令分句分别核对](条文补录14144.lean#L108) · [第 32 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L588) · [第 33 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [34](广西壮族自治区优化营商环境条例.lean#L11) · [第 35 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 36 条 · 机构身份与应办事项记录](条文补录14089.lean#L1270) · [第 37 条 · 按项核对办理要求](条文补录14061.lean#L233) · [第 38 条 · 制度运行与推行核对](条文补录14071.lean#L41) · [第 39 条 · 适用语境与禁止行为](条文补录14131.lean#L45) · [40](广西壮族自治区优化营商环境条例.lean#L28) · [第 41 条 · 条件与规范方向核对](条文补录14050.lean#L11) · [第 42 条 · 机构身份与应办事项记录](条文补录14089.lean#L1288) · [第 43 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L66) · [第 44 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 45 条 · 另有规定例外核对](条文补录14055.lean#L41) · [第 46 条 · 应为事项正反记录核对](条文补录14025.lean#L72) · [第 47 条 · 适用语境与履行义务](条文补录14131.lean#L62) · [第 48 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 49 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L606) · [第 50 条 · 机构身份与应办事项记录](条文补录14089.lean#L1306) · [第 51 条 · 同句分段核对义务与禁止](条文补录14104.lean#L624) · [第 52 条 · 机构身份与应办事项记录](条文补录14089.lean#L1324) · [第 53 条 · 机构身份与应办事项记录](条文补录14089.lean#L1342) · [第 54 条 · 适用语境与履行义务](条文补录14131.lean#L79) · [第 55 条 · 机构身份与应办事项记录](条文补录14089.lean#L1360) · [第 56 条 · 触发事实下的禁令记录](条文补录14051.lean#L47) · [第 57 条 · 并列原则分项复核](条文补录14820.lean#L11) · [第 58 条 · 工作措施与目标分列核对](条文补录14110.lean#L392) · [第 59 条 · 机构身份与应办事项记录](条文补录14089.lean#L1378) · [第 60 条 · 指定主体实际经办的核对](条文补录14079.lean#L707) · [第 61 条 · 义务分支的明文例外](条文补录14141.lean#L30) · [第 62 条 · 适用语境与履行义务](条文补录14131.lean#L96) · [第 63 条 · 适用语境与履行义务](条文补录14840.lean#L11) · [第 64 条 · 同句分段核对权利与义务](条文补录14104.lean#L642) · [第 65 条 · 义务分支的明文例外](条文补录14141.lean#L48) · [第 66 条 · 义务和义务分句分别核对](条文补录14144.lean#L124) · [第 67 条 · 机构身份与应办事项记录](条文补录14089.lean#L1396) · [第 68 条 · 机构身份与应办事项记录](条文补录14089.lean#L1414) · [第 69 条 · 机构身份与应办事项记录](条文补录14089.lean#L1432) · [第 70 条 · 工作措施与目标分列核对](条文补录14110.lean#L411) · [第 71 条 · 工作措施与目标分列核对](条文补录14832.lean#L31) · [第 72 条 · 机构身份与应办事项记录](条文补录14089.lean#L1450) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 74 条 · 追责前提及认定核对](条文补录14031.lean#L299) · [第 75 条 · 文内指定范围与直接适用](条文补录21301.lean#L25) · [第 76 条 · 何时开始施行](条文补录14201.lean#L320) |
| [广西壮族自治区体育场地管理条例](原文/广西壮族自治区体育场地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L116) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14143.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14079.lean#L724) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L1468) · [第 6 条 · 同句分段核对义务与义务](条文补录14104.lean#L660) · [第 7 条 · 义务和义务分句分别核对](条文补录14144.lean#L140) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L1486) · [第 9 条 · 工作措施与目标分列核对](条文补录14110.lean#L430) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L1504) · [第 11 条 · 机构身份与应办事项记录](条文补录14089.lean#L1522) · [第 12 条 · 适用语境与履行义务](条文补录14131.lean#L113) · [13](广西壮族自治区体育场地管理条例.lean#L11) · [第 14 条 · 直接禁止行为](条文补录14128.lean#L26) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L1540) · [第 16 条 · 完整前件与应办分支](条文补录14027.lean#L453) · [17](广西壮族自治区体育场地管理条例.lean#L30) · [第 18 条 · 表彰或者奖励适用对象核对](条文补录14023.lean#L12) · [第 19 条 · 刑事责任分支](条文补录14127.lean#L39) · [第 20 条 · 责令限期改正事项核对](条文补录14035.lean#L41) · [第 21 条 · 处分对象及认定核对](条文补录14031.lean#L317) · [第 22 条 · 指定主体实际经办的核对](条文补录14079.lean#L741) · [第 23 条 · 何时开始施行](条文补录14201.lean#L334) |
| [广西壮族自治区体育市场条例](原文/广西壮族自治区体育市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L389) · [第 2 条 · 适用语境与履行义务](条文补录14131.lean#L130) · [第 3 条 · 列举事项的分项归属](条文补录14048.lean#L318) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L1558) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [7](广西壮族自治区体育市场条例.lean#L11) · [第 8 条 · 逐项要求的履行记录](条文补录14048.lean#L335) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 10 条 · 限定方式与履行义务](条文补录14131.lean#L147) · [第 11 条 · 同句分段核对可选行为与义务](条文补录14104.lean#L678) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [13](广西壮族自治区体育市场条例.lean#L31) · [第 14 条 · 适用语境与履行义务](条文补录14131.lean#L164) · [第 15 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L24) · [第 16 条 · 适用语境与禁止行为](条文补录14131.lean#L181) · [第 17 条 · 经营者受侵害后的救济方式](条文补录37201.lean#L6) · [第 18 条 · 按明文援引核对办理](条文补录14125.lean#L12) · [第 19 条 · 适用语境与履行义务](条文补录14131.lean#L198) · [第 20 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L137) · [第 21 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L156) · [第 22 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L155) · [第 23 条 · 责令事项及前提核对](条文补录14031.lean#L335) · [第 24 条 · 处分对象及认定核对](条文补录14031.lean#L353) · [第 25 条 · 何时开始施行](条文补录14201.lean#L351) |
| [广西壮族自治区促进散装水泥发展和应用条例](原文/广西壮族自治区促进散装水泥发展和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L407) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L131) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L538) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L1576) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L758) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L1594) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L1612) · [第 8 条 · 转引依据与办理记录](条文补录14069.lean#L346) · [第 9 条 · 适用语境与履行义务](条文补录14131.lean#L215) · [第 10 条 · 同一义务下的连续要求记录](条文补录14004.lean#L555) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 12 条 · 规定要求核对](条文补录14139.lean#L13) · [第 13 条 · 禁令和禁令分句分别核对](条文补录14144.lean#L156) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 15 条 · 主语或事项与履行记录](条文补录14045.lean#L247) · [第 16 条 · 择一事由和适用性核对](条文补录14084.lean#L12) · [第 17 条 · 同句分段核对义务与义务](条文补录14104.lean#L696) · [第 18 条 · 机构身份与应办事项记录](条文补录14089.lean#L1630) · [第 19 条 · 机构身份与禁止事项记录](条文补录14089.lean#L1648) · [第 20 条 · 按项核对办理要求](条文补录14061.lean#L250) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L1666) · [第 22 条 · 同句分段核对义务与义务](条文补录14104.lean#L714) · [第 23 条 · 适用语境与禁止行为](条文补录14131.lean#L232) · [第 24 条 · 正向行为及其限定核对](条文补录14119.lean#L92) · [第 25 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 26 条 · 处理依据转引核对](条文补录14031.lean#L371) · [第 27 条 · 处罚条件及认定核对](条文补录14031.lean#L389) · [第 28 条 · 处罚条件及认定核对](条文补录14031.lean#L407) · [29](广西壮族自治区促进散装水泥发展和应用条例.lean#L11) · [30](广西壮族自治区促进散装水泥发展和应用条例.lean#L31) · [第 31 条 · 单独分句中的选择办理](条文补录16401.lean#L137) · [第 32 条 · 处分对象与直接责任核对](条文补录14039.lean#L59) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L84) · [第 34 条 · 何时开始施行](条文补录14201.lean#L365) |
| [广西壮族自治区保护公民举报条例](原文/广西壮族自治区保护公民举报条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L425) · [第 2 条 · 适用语境与禁止行为](条文补录14131.lean#L249) · [第 3 条 · 工作措施与目标分列核对](条文补录14110.lean#L449) · [4](广西壮族自治区保护公民举报条例.lean#L11) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [6](广西壮族自治区保护公民举报条例.lean#L36) · [第 7 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 8 条 · 适用语境与禁止行为](条文补录14131.lean#L266) · [第 9 条 · 追责前提及认定核对](条文补录14031.lean#L425) · [第 10 条 · 适用语境与禁止行为](条文补录14131.lean#L283) · [第 11 条 · 追责前提及认定核对](条文补录14031.lean#L443) · [第 12 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L7) · [第 13 条 · 直接适用与事项核对](条文补录14011.lean#L39) · [第 14 条 · 直接适用与事项核对](条文补录14011.lean#L53) · [第 15 条 · 何时开始施行](条文补录14201.lean#L379) |
| [广西壮族自治区公安机关警务辅助人员条例](原文/广西壮族自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 5 条 · 明示公共机构与工作事项核对](条文补录15005.lean#L10) · [第 6 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L10) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 9 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 10 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L41) · [第 11 条 · 公共服务及行政工作列举的职责](条文补录45601.lean#L7) · [第 12 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L148) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L911) · [第 16 条 · 适用语境与履行义务](条文补录14431.lean#L113) · [第 17 条 · 适用语境与履行义务](条文补录14431.lean#L130) · [18](广西壮族自治区公安机关警务辅助人员条例.lean#L11) · [第 19 条 · 明示规范层次和符合性](条文补录34601.lean#L10) · [20](广西壮族自治区公安机关警务辅助人员条例.lean#L26) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 23 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 26 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 27 条 · 适用语境与履行义务](条文补录14431.lean#L147) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L1001) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 31 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L78) · [第 32 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 33 条 · 适用语境与履行义务](条文补录14431.lean#L164) · [第 34 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L165) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 37 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L485) · [第 39 条 · 分句条件义务](条文补录14405.lean#L14) · [第 40 条 · 刑事责任分支](条文补录14430.lean#L13) · [第 41 条 · 刑事责任分支](条文补录14430.lean#L26) · [第 42 条 · 刑事责任分支](条文补录14430.lean#L39) · [第 43 条 · 刑事责任分支](条文补录14430.lean#L52) · [第 44 条 · 刑事责任分支](条文补录14430.lean#L65) · [第 45 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L39) · [第 46 条 · 何时开始施行](条文补录14409.lean#L45) |
| [广西壮族自治区六堡茶发展条例](原文/广西壮族自治区六堡茶发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L443) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L146) · [第 3 条 · 加强工作力度核对](条文补录14108.lean#L39) · [第 4 条 · 机构身份与职责记录](条文补录14089.lean#L1684) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L1702) · [6](广西壮族自治区六堡茶发展条例.lean#L11) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L572) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [10](广西壮族自治区六堡茶发展条例.lean#L28) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 12 条 · 适用语境与履行义务](条文补录14131.lean#L300) · [第 13 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L41) · [第 14 条 · 禁令中的两个并列分支](条文补录14103.lean#L66) · [第 15 条 · 适用语境与履行义务](条文补录14131.lean#L317) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L589) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L1720) · [第 18 条 · 同一义务下的连续要求记录](条文补录14004.lean#L606) · [第 19 条 · 适用语境与履行义务](条文补录14131.lean#L334) · [第 20 条 · 指定主体共同办理的核对](条文补录14079.lean#L775) · [第 21 条 · 适用语境与履行义务](条文补录14131.lean#L351) · [第 22 条 · 机构身份与应办事项记录](条文补录14089.lean#L1738) · [第 23 条 · 统筹职责核对](条文补录14108.lean#L52) · [第 24 条 · 同一义务下的连续要求记录](条文补录14004.lean#L623) · [第 25 条 · 同一义务下的连续要求记录](条文补录14004.lean#L640) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L1756) · [第 27 条 · 指定主体实际经办的核对](条文补录14079.lean#L792) · [第 28 条 · 机构身份与应办事项记录](条文补录14089.lean#L1774) · [第 29 条 · 何时开始施行](条文补录14201.lean#L396) |
| [广西壮族自治区养老服务条例](原文/广西壮族自治区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752) | 78 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L461) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L161) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L368) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L1792) · [第 5 条 · 机构身份与职责记录](条文补录14829.lean#L28) · [第 6 条 · 同一义务下的连续要求记录](条文补录14004.lean#L657) · [第 7 条 · 制度运行与推行核对](条文补录14071.lean#L56) · [第 8 条 · 指定主体实际经办的核对](条文补录14079.lean#L809) · [第 9 条 · 机构身份与应办事项记录](条文补录14090.lean#L10) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L28) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L362) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L46) · [第 13 条 · 适用语境与履行义务](条文补录14131.lean#L385) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L64) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 16 条 · 义务和选项分句分别核对](条文补录14144.lean#L172) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L82) · [第 18 条 · 适用语境与履行义务](条文补录14131.lean#L402) · [第 19 条 · 可选行为记录](条文补录14102.lean#L183) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L100) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L118) · [第 22 条 · 义务和义务分句分别核对](条文补录14144.lean#L188) · [第 23 条 · 适用语境与履行义务](条文补录14131.lean#L419) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 25 条 · 正向行为及其限定核对](条文补录14119.lean#L108) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 27 条 · 机构身份与应办事项记录](条文补录14090.lean#L136) · [第 28 条 · 机构身份与应办事项记录](条文补录14090.lean#L154) · [第 29 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L411) · [第 30 条 · 同句分段核对义务与义务](条文补录14104.lean#L732) · [第 31 条 · 机构身份与应办事项记录](条文补录14090.lean#L172) · [第 32 条 · 直接禁止行为](条文补录14128.lean#L39) · [第 33 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L503) · [第 34 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L52) · [35](广西壮族自治区养老服务条例.lean#L11) · [第 36 条 · 义务和选项分句分别核对](条文补录14144.lean#L204) · [第 37 条 · 机构身份与应办事项记录](条文补录14090.lean#L190) · [第 38 条 · 同一义务下的连续要求记录](条文补录14004.lean#L674) · [第 39 条 · 适用语境与选择办理](条文补录14131.lean#L436) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 41 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L430) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 43 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L84) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 45 条 · 两项措施逐项核对](条文补录14110.lean#L468) · [第 46 条 · 适用语境与选择办理](条文补录14131.lean#L453) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 48 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 49 条 · 机构身份与应办事项记录](条文补录14090.lean#L208) · [50](广西壮族自治区养老服务条例.lean#L39) · [第 51 条 · 转引依据与办理记录](条文补录14069.lean#L378) · [第 52 条 · 机构身份与应办事项记录](条文补录14090.lean#L226) · [第 53 条 · 同一义务下的连续要求记录](条文补录14004.lean#L691) · [第 54 条 · 义务履行逐份记录核对](条文补录14123.lean#L66) · [第 55 条 · 工作措施与目标分列核对](条文补录14110.lean#L487) · [第 56 条 · 工作措施与目标分列核对](条文补录14110.lean#L506) · [第 57 条 · 机构身份与应办事项记录](条文补录14090.lean#L244) · [第 58 条 · 机构身份与应办事项记录](条文补录14090.lean#L262) · [第 59 条 · 适用语境与履行义务](条文补录14131.lean#L470) · [第 60 条 · 同一义务下的连续要求记录](条文补录14004.lean#L708) · [第 61 条 · 机构身份与应办事项记录](条文补录14090.lean#L280) · [第 62 条 · 并列行动分别核对](条文补录14063.lean#L10) · [第 63 条 · 义务和义务分句分别核对](条文补录14144.lean#L220) · [第 64 条 · 机构身份与应办事项记录](条文补录14090.lean#L298) · [第 65 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 66 条 · 机构身份与应办事项记录](条文补录14090.lean#L316) · [第 67 条 · 机构身份与应办事项记录](条文补录14090.lean#L334) · [第 68 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 69 条 · 机构身份与应办事项记录](条文补录14090.lean#L352) · [第 70 条 · 处理依据转引核对](条文补录14031.lean#L461) · [第 71 条 · 责令事项及前提核对](条文补录14031.lean#L479) · [第 72 条 · 责令事项及前提核对](条文补录14031.lean#L497) · [第 73 条 · 刑事责任分支](条文补录14127.lean#L52) · [第 74 条 · 责令事项及前提核对](条文补录14031.lean#L515) · [第 75 条 · 刑事责任分支](条文补录14127.lean#L65) · [第 76 条 · 处分对象与直接责任核对](条文补录14039.lean#L75) · [第 77 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 78 条 · 何时开始施行](条文补录14201.lean#L410) |
| [广西壮族自治区农业机械化促进条例](原文/广西壮族自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L479) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L176) · [第 3 条 · 机构身份与应办事项记录](条文补录14090.lean#L370) · [第 4 条 · 直接负责事项](条文补录14074.lean#L26) · [第 5 条 · 适用语境与履行义务](条文补录14131.lean#L487) · [第 6 条 · 适用语境与履行义务](条文补录14131.lean#L504) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L388) · [第 8 条 · 适用语境与履行义务](条文补录14131.lean#L521) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 10 条 · 适用语境与履行义务](条文补录14131.lean#L538) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L406) · [第 12 条 · 适用语境与履行义务](条文补录14131.lean#L555) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L424) · [第 14 条 · 机构身份与职责记录](条文补录14090.lean#L442) · [15](广西壮族自治区农业机械化促进条例.lean#L11) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L572) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L460) · [18](广西壮族自治区农业机械化促进条例.lean#L32) · [第 19 条 · 转引依据与办理记录](条文补录14069.lean#L394) · [第 20 条 · 同一义务下的连续要求记录](条文补录14004.lean#L725) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L478) · [第 22 条 · 完整前件与应办分支](条文补录14027.lean#L470) · [第 23 条 · 加强工作力度核对](条文补录14108.lean#L65) · [第 24 条 · 完整前件与应办分支](条文补录14027.lean#L487) · [第 25 条 · 机构身份与应办事项记录](条文补录14090.lean#L496) · [第 26 条 · 机构身份与可选事项记录](条文补录14090.lean#L514) · [第 27 条 · 义务履行逐份记录核对](条文补录14123.lean#L84) · [第 28 条 · 适用语境与履行义务](条文补录14131.lean#L589) · [第 29 条 · 主语或事项与履行记录](条文补录14045.lean#L265) · [第 30 条 · 处理依据转引核对](条文补录14031.lean#L533) · [第 31 条 · 责令事项及前提核对](条文补录14031.lean#L551) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 33 条 · 何时开始施行](条文补录14201.lean#L424) |
| [广西壮族自治区农业机械安全监督管理条例](原文/广西壮族自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5) | 41 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 同一记录办理事项核对](条文补录14007.lean#L59) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L606) · [第 4 条 · 分工和明示地域核对](条文补录14042.lean#L25) · [第 5 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L532) · [第 7 条 · 指定事件之前的办理记录](条文补录14052.lean#L234) · [第 8 条 · 转引依据与办理记录](条文补录14069.lean#L410) · [第 9 条 · 前件和对应事项之事前办理](条文补录19501.lean#L116) · [10](广西壮族自治区农业机械安全监督管理条例.lean#L11) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [12](广西壮族自治区农业机械安全监督管理条例.lean#L38) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 14 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 15 条 · 完整前件与应办分支](条文补录14027.lean#L504) · [第 16 条 · 同句分段核对义务与禁止](条文补录14104.lean#L750) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L173) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 19 条 · 适用语境与履行义务](条文补录14131.lean#L623) · [第 20 条 · 择一事由的触发](条文补录14048.lean#L352) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L1145) · [第 22 条 · 完整前件与应办分支](条文补录14027.lean#L521) · [第 23 条 · 逐项要求的履行记录](条文补录14048.lean#L369) · [第 24 条 · 逐项要求的履行记录](条文补录14048.lean#L386) · [第 25 条 · 完整前件与应办分支](条文补录14027.lean#L538) · [第 26 条 · 完整前件与应办分支](条文补录14027.lean#L555) · [第 27 条 · 适用语境与禁止行为](条文补录14131.lean#L640) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 29 条 · 明列经办方与办理记录](条文补录14002.lean#L117) · [第 30 条 · 直接禁止行为](条文补录14128.lean#L52) · [第 31 条 · 条件许可行为](条文补录14109.lean#L25) · [第 32 条 · 完整前件与应办分支](条文补录14027.lean#L572) · [第 33 条 · 同版引款前件](条文补录14022.lean#L30) · [第 34 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L182) · [第 35 条 · 处罚条件及认定核对](条文补录14031.lean#L569) · [第 36 条 · 处罚条件及认定核对](条文补录14031.lean#L587) · [第 37 条 · 同句分段核对义务与禁止](条文补录14104.lean#L768) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 41 条 · 何时开始施行](条文补录14201.lean#L438) |
| [广西壮族自治区农业环境保护条例](原文/广西壮族自治区农业环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L497) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 机构身份与应办事项记录](条文补录14090.lean#L550) · [第 4 条 · 指定主体实际经办的核对](条文补录14079.lean#L826) · [第 5 条 · 并列主体义务核对](条文补录14117.lean#L11) · [第 6 条 · 备选经办方的同案记录](条文补录14002.lean#L132) · [第 7 条 · 授权范围和办理记录](条文补录14014.lean#L114) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L199) · [第 9 条 · 明列事项的承办核对](条文补录14060.lean#L63) · [第 10 条 · 明列依据与办理记录核对](条文补录14003.lean#L26) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 12 条 · 机构身份与可选事项记录](条文补录14090.lean#L568) · [第 13 条 · 上下级机关和本级机构的对应](条文补录36301.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L586) · [16](广西壮族自治区农业环境保护条例.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录14045.lean#L283) · [第 18 条 · 完整前件与应办分支](条文补录14027.lean#L589) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L521) · [第 20 条 · 责令事项及前提核对](条文补录14031.lean#L605) · [第 21 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L58) · [第 22 条 · 适用语境与履行义务](条文补录14131.lean#L657) · [第 23 条 · 报请批准或通过与结果记录](条文补录14126.lean#L13) · [第 24 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L216) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 26 条 · 明示承办与办理环节](条文补录14012.lean#L26) · [27](广西壮族自治区农业环境保护条例.lean#L29) · [第 28 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 29 条 · 处分对象及认定核对](条文补录14031.lean#L623) · [第 30 条 · 何时开始施行](条文补录14201.lean#L452) |
| [广西壮族自治区农作物种子管理条例](原文/广西壮族自治区农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7) | 40 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L674) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 6 条 · 并列主体的禁止行为](条文补录14116.lean#L26) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 9 条 · 明示主体的整句履行义务](条文补录15008.lean#L11) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 11 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L539) · [第 14 条 · 适用语境与选择办理](条文补录14131.lean#L691) · [第 15 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L1181) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 18 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 19 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [23](广西壮族自治区农作物种子管理条例.lean#L11) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L1217) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 30 条 · 适用语境与履行义务](条文补录14131.lean#L708) · [第 31 条 · 建立或设立事项](条文补录14076.lean#L25) · [第 32 条 · 机构身份与应办事项记录](条文补录14090.lean#L604) · [第 33 条 · 明示主体的整句选择办理](条文补录14901.lean#L317) · [第 34 条 · 两项措施逐项核对](条文补录14110.lean#L525) · [第 35 条 · 适用语境与履行义务](条文补录14131.lean#L725) · [第 36 条 · 处理依据转引核对](条文补录14031.lean#L641) · [37](广西壮族自治区农作物种子管理条例.lean#L26) · [第 38 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 39 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 40 条 · 何时开始施行](条文补录14201.lean#L466) |
| [广西壮族自治区农村供水用水条例](原文/广西壮族自治区农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L515) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L191) · [第 3 条 · 原则的逐项及关联记录](条文补录14114.lean#L46) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L622) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L640) · [第 6 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [第 7 条 · 工作措施与目标分列核对](条文补录14110.lean#L544) · [第 8 条 · 机构身份与应办事项记录](条文补录14090.lean#L658) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L742) · [第 10 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L101) · [第 11 条 · 适用语境与履行义务](条文补录14131.lean#L742) · [第 12 条 · 经准许或通过后的事项时序](条文补录14122.lean#L30) · [第 13 条 · 可选行为中的两个分支](条文补录14103.lean#L84) · [第 14 条 · 单项禁止记录核对](条文补录14013.lean#L52) · [第 15 条 · 适用语境与履行义务](条文补录14131.lean#L759) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L776) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L676) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L694) · [第 21 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 25 条 · 适用语境与履行义务](条文补录14131.lean#L793) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L1289) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 28 条 · 适用语境与履行义务](条文补录14131.lean#L810) · [29](广西壮族自治区农村供水用水条例.lean#L11) · [第 30 条 · 限定方式与履行义务](条文补录14131.lean#L827) · [第 31 条 · 义务和禁令分句分别核对](条文补录14144.lean#L236) · [32](广西壮族自治区农村供水用水条例.lean#L41) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L426) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 35 条 · 另有规定援引核对](条文补录14055.lean#L56) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 37 条 · 损害赔偿的分支记录](条文补录19101.lean#L28) · [第 38 条 · 列举情形择一核对](条文补录14010.lean#L53) · [第 39 条 · 履职行为处分核对](条文补录14001.lean#L26) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 41 条 · 指定主体实际经办的核对](条文补录14079.lean#L843) · [第 42 条 · 何时开始施行](条文补录14201.lean#L480) |
| [广西壮族自治区农村公路条例](原文/广西壮族自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L533) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L206) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L844) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L712) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L860) · [第 6 条 · 指定主体实际经办的核对](条文补录14079.lean#L877) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L730) · [第 8 条 · 工作措施与目标分列核对](条文补录14110.lean#L563) · [第 9 条 · 适用语境与履行义务](条文补录14131.lean#L861) · [第 10 条 · 指定主体实际经办的核对](条文补录14079.lean#L894) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L748) · [第 12 条 · 明示承办与办理环节](条文补录14012.lean#L42) · [第 13 条 · 适用语境与履行义务](条文补录14131.lean#L878) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L766) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L784) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L802) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L759) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L820) · [第 19 条 · 指定主体实际经办的核对](条文补录14079.lean#L911) · [第 20 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L786) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L442) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L838) · [第 23 条 · 机构身份与职责记录](条文补录14090.lean#L856) · [第 24 条 · 适用语境与选择办理](条文补录14131.lean#L895) · [第 25 条 · 适用对象与法定事项的地方条文列举](条文补录44401.lean#L7) · [第 26 条 · 同句分段核对义务与义务](条文补录14104.lean#L804) · [第 27 条 · 适用语境与履行义务](条文补录14131.lean#L912) · [第 28 条 · 将字限定与同案行为核对](条文补录14018.lean#L56) · [第 29 条 · 义务履行逐份记录核对](条文补录14123.lean#L102) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 31 条 · 适用语境与履行义务](条文补录14131.lean#L929) · [第 32 条 · 同一义务下的连续要求记录](条文补录14004.lean#L776) · [第 33 条 · 完整前件与应办分支](条文补录14027.lean#L606) · [第 34 条 · 指定主体作出批准的核对](条文补录14079.lean#L928) · [第 35 条 · 同句分段核对义务与禁止](条文补录14104.lean#L822) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [37](广西壮族自治区农村公路条例.lean#L11) · [第 38 条 · 指定主体共同办理的核对](条文补录14079.lean#L945) · [第 39 条 · 完整前件与应办分支](条文补录14027.lean#L623) · [40](广西壮族自治区农村公路条例.lean#L31) · [第 41 条 · 机构身份与职责记录](条文补录14090.lean#L874) · [第 42 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 43 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 44 条 · 适用语境与履行义务](条文补录14131.lean#L946) · [第 45 条 · 前件合读与禁止行为](条文补录15301.lean#L1361) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 47 条 · 机构身份与应办事项记录](条文补录14090.lean#L892) · [第 48 条 · 处理依据转引核对](条文补录14031.lean#L659) · [第 49 条 · 责令事项及前提核对](条文补录14031.lean#L677) · [第 50 条 · 责令改正事项核对](条文补录14035.lean#L56) · [第 51 条 · 同版引条前件](条文补录14022.lean#L48) · [第 52 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L45) · [第 53 条 · 责令事项及前提核对](条文补录14031.lean#L695) · [第 54 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L30) · [第 55 条 · 处分对象及认定核对](条文补录14031.lean#L713) · [第 56 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 58 条 · 何时开始施行](条文补录14201.lean#L494) |
| [广西壮族自治区农村能源建设与管理条例](原文/广西壮族自治区农村能源建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L551) · [第 2 条 · 适用语境与履行义务](条文补录14131.lean#L963) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L980) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L910) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L928) · [第 6 条 · 义务履行逐份记录核对](条文补录14123.lean#L120) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L946) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 9 条 · 适用语境与选择办理](条文补录14131.lean#L997) · [第 10 条 · 适用语境与履行义务](条文补录14131.lean#L1014) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L964) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [13](广西壮族自治区农村能源建设与管理条例.lean#L11) · [第 14 条 · 完整前件与应办分支](条文补录14027.lean#L640) · [第 15 条 · 正向行为及其限定核对](条文补录14119.lean#L124) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 17 条 · 应为事项正反记录核对](条文补录14025.lean#L92) · [18](广西壮族自治区农村能源建设与管理条例.lean#L27) · [第 19 条 · 转引依据与办理记录](条文补录14069.lean#L458) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L982) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L474) · [第 22 条 · 条件与行为同案核对](条文补录14085.lean#L26) · [第 23 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L10) · [第 24 条 · 刑事责任分支](条文补录14127.lean#L78) · [第 25 条 · 处分对象及认定核对](条文补录14031.lean#L731) · [第 26 条 · 何时开始施行](条文补录14201.lean#L508) |
| [广西壮族自治区农村集体经济承包合同管理条例](原文/广西壮族自治区农村集体经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L569) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L102) · [第 3 条 · 义务和禁令分句分别核对](条文补录14144.lean#L252) · [第 4 条 · 适用语境与禁止行为](条文补录14131.lean#L1031) · [第 5 条 · 并列主体的禁止行为](条文补录14116.lean#L41) · [第 6 条 · 前件和对应事项之事后办理](条文补录19501.lean#L134) · [第 7 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 8 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L10) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 10 条 · 义务和义务分句分别核对](条文补录14144.lean#L268) · [第 11 条 · 完整引文语境下的行使权利](条文补录17801.lean#L119) · [第 12 条 · 列举禁令的行为命中](条文补录14048.lean#L403) · [13](广西壮族自治区农村集体经济承包合同管理条例.lean#L11) · [第 14 条 · 指定主体实际经办的核对](条文补录14079.lean#L962) · [第 15 条 · 按项核对办理要求](条文补录14061.lean#L267) · [第 16 条 · 转引依据与办理记录](条文补录14069.lean#L490) · [第 17 条 · 事项发生阶段核对](条文补录14050.lean#L26) · [第 18 条 · 择一事由的触发](条文补录14048.lean#L420) · [19](广西壮族自治区农村集体经济承包合同管理条例.lean#L26) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 21 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L174) · [第 22 条 · 按项核对择一事由](条文补录14061.lean#L284) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 24 条 · 指定主体实际经办的核对](条文补录14079.lean#L979) · [第 25 条 · 义务和义务分句分别核对](条文补录14144.lean#L284) · [第 26 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L29) · [第 27 条 · 完整前件与应办分支](条文补录14027.lean#L657) · [第 28 条 · 义务和义务分句分别核对](条文补录14144.lean#L300) · [第 29 条 · 赔偿和致损归属核对](条文补录14031.lean#L749) · [第 30 条 · 完整前件与可选分支](条文补录14027.lean#L674) · [第 31 条 · 参照依据与可比性记录](条文补录14069.lean#L506) · [第 32 条 · 转引依据与办理记录](条文补录14069.lean#L522) · [第 33 条 · 何时开始施行](条文补录14201.lean#L522) |
| [广西壮族自治区农村集体资产管理条例](原文/广西壮族自治区农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L587) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L120) · [第 3 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L75) · [第 4 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L996) · [第 6 条 · 列举事项的分项归属](条文补录14048.lean#L437) · [第 7 条 · 转引依据与办理记录](条文补录14069.lean#L538) · [第 8 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 9 条 · 直接禁止行为](条文补录14128.lean#L65) · [第 10 条 · 完整前件与可选分支](条文补录14027.lean#L691) · [第 11 条 · 机构身份与权利行使记录](条文补录14090.lean#L1000) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L1018) · [第 13 条 · 完整前件与应办分支](条文补录14027.lean#L708) · [第 14 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 15 条 · 适用语境与选择办理](条文补录14131.lean#L1048) · [16](广西壮族自治区农村集体资产管理条例.lean#L11) · [第 17 条 · 职责清单中适用项目的记录](条文补录14048.lean#L454) · [第 18 条 · 职责清单中适用项目的记录](条文补录14048.lean#L471) · [第 19 条 · 指定主体实际经办的核对](条文补录14079.lean#L1013) · [第 20 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L92) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L1036) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 23 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 24 条 · 转引依据与办理记录](条文补录14069.lean#L554) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L1415) · [第 26 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 27 条 · 主语或事项与履行记录](条文补录14045.lean#L301) · [第 28 条 · 赔偿和致损归属核对](条文补录14031.lean#L767) · [第 29 条 · 完整前件与应办分支](条文补录14027.lean#L725) · [30](广西壮族自治区农村集体资产管理条例.lean#L28) · [第 31 条 · 责令事项及前提核对](条文补录14031.lean#L785) · [第 32 条 · 追责前提及认定核对](条文补录14031.lean#L803) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 34 条 · 指定主体实际经办的核对](条文补录14079.lean#L1030) · [第 35 条 · 何时开始施行](条文补录14201.lean#L539) |
| [广西壮族自治区动物防疫条例](原文/广西壮族自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f) | 42 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 3 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L165) · [第 5 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [6](广西壮族自治区动物防疫条例.lean#L11) · [第 7 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 8 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [9](广西壮族自治区动物防疫条例.lean#L29) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 11 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 13 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L258) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L289) · [第 15 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [第 16 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 18 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 19 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 20 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L29) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L320) · [第 24 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L351) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L382) · [第 26 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L62) · [第 27 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L413) · [第 28 条 · 分项核对（接收凭证不全）](条文补录46401.lean#L7) · [第 29 条 · 转运分销的凭证许可分支](条文补录44301.lean#L7) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 31 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 32 条 · 适用对象与法定事项的地方条文列举](条文补录44401.lean#L24) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 35 条 · 前件合读与选择办理](条文补录15301.lean#L1523) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 38 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L191) · [第 39 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L48) · [第 40 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 41 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L66) · [第 42 条 · 何时开始施行](条文补录18101.lean#L14) |
| [广西壮族自治区劳动人事争议调解仲裁条例](原文/广西壮族自治区劳动人事争议调解仲裁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829) | 67 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 转引依据与办理记录](条文补录14069.lean#L570) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L1065) · [第 4 条 · 正向行为及其限定核对](条文补录14119.lean#L140) · [第 5 条 · 机构身份与职责记录](条文补录14829.lean#L46) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L1054) · [第 7 条 · 单独分句中的选择办理](条文补录16401.lean#L263) · [8](广西壮族自治区劳动人事争议调解仲裁条例.lean#L11) · [第 9 条 · 适用语境与选择办理](条文补录14131.lean#L1082) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L1072) · [第 11 条 · 指定主体实际经办的核对](条文补录14079.lean#L1047) · [第 12 条 · 机构身份与可选事项记录](条文补录14090.lean#L1090) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L1108) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1126) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L1144) · [第 18 条 · 指定主体实际经办的核对](条文补录14079.lean#L1064) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L1162) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L1180) · [第 21 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L1198) · [第 23 条 · 机构身份与职责记录](条文补录14090.lean#L1216) · [第 24 条 · 适用语境与选择办理](条文补录14131.lean#L1099) · [第 25 条 · 机构身份与应办事项记录](条文补录14090.lean#L1234) · [第 26 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L250) · [第 27 条 · 指定主体实际经办的核对](条文补录14079.lean#L1081) · [第 28 条 · 机构身份与职责记录](条文补录14090.lean#L1252) · [第 29 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L840) · [第 30 条 · 择一事由的触发](条文补录14048.lean#L488) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L1559) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L1577) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L557) · [第 34 条 · 机构身份与应办事项记录](条文补录14090.lean#L1270) · [第 35 条 · 指定主体实际经办的核对](条文补录14079.lean#L1098) · [第 36 条 · 同一义务下的连续要求记录](条文补录14004.lean#L793) · [第 37 条 · 完整前件与应办分支](条文补录14027.lean#L742) · [第 38 条 · 同句分段核对义务与义务](条文补录14104.lean#L858) · [第 39 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L192) · [第 40 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 41 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 42 条 · 正向行为及其限定核对](条文补录14119.lean#L156) · [第 43 条 · 可选行为记录](条文补录14102.lean#L202) · [第 44 条 · 可选委托记录](条文补录14102.lean#L221) · [第 45 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L876) · [第 46 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L210) · [第 47 条 · 适用语境与选择办理](条文补录14131.lean#L1116) · [第 48 条 · 完整前件与可选分支](条文补录14027.lean#L759) · [第 49 条 · 适用语境与选择办理](条文补录14131.lean#L1133) · [第 50 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L894) · [第 51 条 · 转引依据与办理记录](条文补录14069.lean#L586) · [第 52 条 · 择一事由的触发](条文补录14048.lean#L505) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 54 条 · 适用语境与选择办理](条文补录14131.lean#L1150) · [第 55 条 · 同句分段核对可选行为与义务](条文补录14104.lean#L912) · [第 56 条 · 完整前件与应办分支](条文补录14027.lean#L776) · [57](广西壮族自治区劳动人事争议调解仲裁条例.lean#L35) · [第 58 条 · 完整前件与可选分支](条文补录14027.lean#L793) · [第 59 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L930) · [第 60 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [第 61 条 · 同一事项中的两类活动记录](条文补录35001.lean#L28) · [第 62 条 · 处理依据转引核对](条文补录14031.lean#L821) · [第 63 条 · 刑事责任分支](条文补录14127.lean#L91) · [第 64 条 · 刑事责任分支](条文补录14127.lean#L104) · [第 65 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 66 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L138) · [第 67 条 · 何时开始施行](条文补录14201.lean#L556) |
| [广西壮族自治区北海银滩保护条例](原文/广西壮族自治区北海银滩保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7) | 39 | [第 1 条 · 制定目的与明列依据核对](条文补录14046.lean#L605) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L67) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 4 条 · 并列工作原则逐项记录](条文补录14114.lean#L63) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L1115) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 7 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L7) · [第 8 条 · 单独分句中的选择办理](条文补录16401.lean#L299) · [第 9 条 · 适用语境与选择办理](条文补录14131.lean#L1167) · [第 10 条 · 同句分段核对义务与义务](条文补录14104.lean#L948) · [第 11 条 · 指定事件之后的办理记录](条文补录14052.lean#L250) · [第 12 条 · 适用语境与选择办理](条文补录14131.lean#L1184) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L602) · [第 14 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L109) · [第 15 条 · 报请办理环节与受文机关](条文补录29201.lean#L26) · [16](广西壮族自治区北海银滩保护条例.lean#L11) · [第 17 条 · 适用语境与履行义务](条文补录14131.lean#L1201) · [第 18 条 · 并列主体的禁止行为](条文补录14116.lean#L56) · [19](广西壮族自治区北海银滩保护条例.lean#L26) · [第 20 条 · 适用语境与履行义务](条文补录14131.lean#L1218) · [第 21 条 · 责令事项及前提核对](条文补录14031.lean#L839) · [第 22 条 · 指定主体实际经办的核对](条文补录14079.lean#L1132) · [第 23 条 · 适用语境与履行义务](条文补录14131.lean#L1235) · [第 24 条 · 指定主体共同办理的核对](条文补录14079.lean#L1149) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L117) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 27 条 · 禁令和禁令分句分别核对](条文补录14144.lean#L316) · [第 28 条 · 单项禁止记录核对](条文补录14013.lean#L72) · [第 29 条 · 适用语境与履行义务](条文补录14131.lean#L1252) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 31 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L72) · [第 32 条 · 处分对象及认定核对](条文补录14031.lean#L857) · [第 33 条 · 责令事项及前提核对](条文补录14031.lean#L875) · [第 34 条 · 责令事项及前提核对](条文补录14031.lean#L893) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 36 条 · 责令事项及前提核对](条文补录14031.lean#L911) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 38 条 · 处理依据转引核对](条文补录14031.lean#L929) · [第 39 条 · 何时开始施行](条文补录14201.lean#L570) |
| [广西壮族自治区反不正当竞争条例](原文/广西壮族自治区反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L623) · [第 2 条 · 适用语境与履行义务](条文补录14131.lean#L1269) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L1286) · [第 4 条 · 机构身份与职责记录](条文补录14090.lean#L1288) · [第 5 条 · 机构身份与应办事项记录](条文补录14090.lean#L1306) · [第 6 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L102) · [第 7 条 · 列举禁令的行为命中](条文补录14048.lean#L522) · [第 8 条 · 禁止行为明示修饰语核对](条文补录14119.lean#L172) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L284) · [第 10 条 · 机构身份与禁止事项记录](条文补录14090.lean#L1324) · [第 11 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L79) · [第 12 条 · 列举禁令的行为命中](条文补录14048.lean#L539) · [13](广西壮族自治区反不正当竞争条例.lean#L11) · [第 14 条 · 适用语境与禁止行为](条文补录14131.lean#L1303) · [第 15 条 · 列举禁令的行为命中](条文补录14048.lean#L556) · [16](广西壮族自治区反不正当竞争条例.lean#L35) · [第 17 条 · 适用语境与禁止行为](条文补录14131.lean#L1320) · [第 18 条 · 列举禁令的行为命中](条文补录14048.lean#L573) · [第 19 条 · 列举禁令的行为命中](条文补录14048.lean#L590) · [第 20 条 · 列举禁令的行为命中](条文补录14048.lean#L607) · [第 21 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L54) · [第 22 条 · 机构身份与可选事项记录](条文补录14090.lean#L1342) · [第 23 条 · 列举事项的分项归属](条文补录14048.lean#L624) · [第 24 条 · 义务和权利分句分别核对](条文补录14144.lean#L332) · [第 25 条 · 同句分段核对义务与禁止](条文补录14104.lean#L966) · [第 26 条 · 完整前件与可选分支](条文补录14027.lean#L810) · [第 27 条 · 处理依据转引核对](条文补录14031.lean#L947) · [第 28 条 · 处理依据转引核对](条文补录14031.lean#L965) · [第 29 条 · 处理依据转引核对](条文补录14031.lean#L983) · [第 30 条 · 处理依据转引核对](条文补录14031.lean#L1001) · [第 31 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L64) · [第 33 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L82) · [第 34 条 · 同一记录办理事项核对](条文补录14007.lean#L75) · [第 35 条 · 刑事责任分支](条文补录14127.lean#L117) · [第 36 条 · 条件许可行为](条文补录14109.lean#L38) · [第 37 条 · 赔偿和致损归属核对](条文补录14031.lean#L1019) · [第 38 条 · 指定主体实际经办的核对](条文补录14079.lean#L1166) · [第 39 条 · 何时开始施行](条文补录14201.lean#L584) |
| [广西壮族自治区反家庭暴力条例](原文/广西壮族自治区反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L74) · [第 4 条 · 同一义务下的连续要求记录](条文补录14402.lean#L45) · [第 5 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L444) · [第 6 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 7 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 8 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 9 条 · 整句前提与选择办理](条文补录27101.lean#L45) · [第 10 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 11 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L475) · [第 12 条 · 整句前提与履行义务](条文补录27101.lean#L62) · [13](广西壮族自治区反家庭暴力条例.lean#L11) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L506) · [第 15 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L537) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L568) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 18 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L124) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L155) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 21 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 22 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 24 条 · 整句前提与履行义务](条文补录27101.lean#L79) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 26 条 · 适用语境与选择办理](条文补录14431.lean#L181) · [第 27 条 · 适用语境与履行义务](条文补录14431.lean#L198) · [第 28 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L96) · [29](广西壮族自治区反家庭暴力条例.lean#L31) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L1649) · [第 32 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 36 条 · 处理依据转引核对](条文补录14408.lean#L29) · [第 37 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [第 38 条 · 刑事责任分支](条文补录14430.lean#L78) · [第 39 条 · 非家庭成员共同生活关系的参照条件](条文补录29301.lean#L8) · [第 40 条 · 何时开始施行](条文补录14409.lean#L59) |
| [广西壮族自治区古树名木保护条例](原文/广西壮族自治区古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L641) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L221) · [3](广西壮族自治区古树名木保护条例.lean#L11) · [第 4 条 · 并列工作原则逐项记录](条文补录14114.lean#L80) · [第 5 条 · 工作措施与目标分列核对](条文补录14110.lean#L582) · [第 6 条 · 授权范围和办理记录](条文补录14807.lean#L12) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L1360) · [第 8 条 · 并列主体义务核对](条文补录14117.lean#L25) · [第 9 条 · 适用语境与选择办理](条文补录14131.lean#L1337) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L1378) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1396) · [第 12 条 · 可选行为记录](条文补录14102.lean#L240) · [第 13 条 · 指定主体实际经办的核对](条文补录14079.lean#L1183) · [第 14 条 · 明列经办方与办理记录](条文补录14002.lean#L147) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1414) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L810) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L1432) · [第 18 条 · 按项核对办理要求](条文补录14061.lean#L301) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L1450) · [第 20 条 · 指定主体实际经办的核对](条文补录14079.lean#L1200) · [第 21 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L984) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L1685) · [23](广西壮族自治区古树名木保护条例.lean#L32) · [第 24 条 · 机构身份与应办事项记录](条文补录14090.lean#L1468) · [第 25 条 · 指定主体实际经办的核对](条文补录14079.lean#L1217) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L1721) · [第 28 条 · 逐项要求的履行记录](条文补录14048.lean#L641) · [第 29 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L228) · [第 30 条 · 机构身份与应办事项记录](条文补录14090.lean#L1486) · [第 31 条 · 首项核对明列禁止](条文补录17501.lean#L159) · [第 32 条 · 指定主体共同办理的核对](条文补录14079.lean#L1234) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [第 34 条 · 机构身份与应办事项记录](条文补录14090.lean#L1504) · [第 35 条 · 条件与行为同案核对](条文补录14085.lean#L41) · [第 36 条 · 处理依据转引核对](条文补录14031.lean#L1037) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 39 条 · 列举行为择一核对](条文补录14010.lean#L67) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 41 条 · 同版引款前件](条文补录14022.lean#L66) · [第 42 条 · 处分对象与直接责任核对](条文补录14039.lean#L91) · [第 43 条 · 刑事责任分支](条文补录14127.lean#L130) · [第 44 条 · 何时开始施行](条文补录14201.lean#L601) |
| [广西壮族自治区司法鉴定管理条例](原文/广西壮族自治区司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L659) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L156) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L827) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L1251) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 7 条 · 主语或事项与履行记录](条文补录14045.lean#L319) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L368) · [第 9 条 · 机构身份与应办事项记录](条文补录14090.lean#L1522) · [第 10 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L335) · [12](广西壮族自治区司法鉴定管理条例.lean#L11) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 14 条 · 完整前件与应办分支](条文补录14027.lean#L827) · [第 15 条 · 义务中的两项关联记录](条文补录14065.lean#L12) · [第 16 条 · 转引依据与办理记录](条文补录14069.lean#L618) · [第 17 条 · 条件与行为同案核对](条文补录14085.lean#L56) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 19 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L118) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 21 条 · 择一事由的触发](条文补录14048.lean#L658) · [第 22 条 · 按项核对择一事由](条文补录14061.lean#L318) · [第 23 条 · 择一事由的触发](条文补录14048.lean#L675) · [第 24 条 · 适用语境与履行义务](条文补录14131.lean#L1354) · [第 25 条 · 主语或事项与履行记录](条文补录14045.lean#L337) · [第 26 条 · 逐项要求的履行记录](条文补录14048.lean#L692) · [27](广西壮族自治区司法鉴定管理条例.lean#L37) · [第 28 条 · 适用语境与履行义务](条文补录14131.lean#L1371) · [第 29 条 · 择一事由的触发](条文补录14048.lean#L709) · [第 30 条 · 转引依据与办理记录](条文补录14069.lean#L634) · [第 31 条 · 应为事项正反记录核对](条文补录14025.lean#L112) · [第 32 条 · 择一事由的触发](条文补录14048.lean#L726) · [第 33 条 · 指定事件之后的办理记录](条文补录14052.lean#L266) · [第 34 条 · 择一事由的触发](条文补录14048.lean#L743) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 36 条 · 适用语境与选择办理](条文补录14131.lean#L1388) · [第 37 条 · 并列行为核对](条文补录14064.lean#L12) · [第 38 条 · 列举事项的分项归属](条文补录14048.lean#L760) · [第 39 条 · 机构身份与应办事项记录](条文补录14090.lean#L1540) · [第 40 条 · 处理依据转引核对](条文补录14031.lean#L1055) · [第 41 条 · 责令事项及前提核对](条文补录14031.lean#L1073) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 43 条 · 适用语境与禁止行为](条文补录14131.lean#L1405) · [第 44 条 · 处罚条件及认定核对](条文补录14031.lean#L1091) · [第 45 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L352) · [第 46 条 · 处罚条件及认定核对](条文补录14031.lean#L1109) · [第 47 条 · 赔偿和致损归属核对](条文补录14031.lean#L1127) · [第 48 条 · 处分对象及认定核对](条文补录14031.lean#L1145) · [第 49 条 · 参照依据与可比性记录](条文补录14069.lean#L650) · [第 50 条 · 何时开始施行](条文补录14201.lean#L615) |
| [广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例](原文/广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420) | 20 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L677) · [第 2 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L45) · [第 3 条 · 主语或事项与履行记录](条文补录14045.lean#L355) · [第 4 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L93) · [第 5 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 6 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 7 条 · 机构身份与可选事项记录](条文补录14090.lean#L1558) · [第 8 条 · 列举事项的分项归属](条文补录14048.lean#L777) · [9](广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.lean#L11) · [第 10 条 · 及时办理](条文补录14115.lean#L13) · [第 11 条 · 指定主体实际经办的核对](条文补录14079.lean#L1268) · [第 12 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L1576) · [14](广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例.lean#L29) · [第 15 条 · 适用语境与履行义务](条文补录14131.lean#L1422) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L1439) · [第 17 条 · 适用语境与选择办理](条文补录14131.lean#L1456) · [第 18 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L147) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 20 条 · 何时开始施行](条文补录14201.lean#L629) |
| [广西壮族自治区各级人民代表大会常务委员会执法检查条例](原文/广西壮族自治区各级人民代表大会常务委员会执法检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3) | 22 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L695) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 主语或事项与履行记录](条文补录14045.lean#L373) · [第 4 条 · 主语或事项与履行记录](条文补录14045.lean#L391) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L1285) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 7 条 · 对字限定与同案行为核对](条文补录14809.lean#L11) · [8](广西壮族自治区各级人民代表大会常务委员会执法检查条例.lean#L11) · [第 9 条 · 逐项要求的履行记录](条文补录14048.lean#L794) · [第 10 条 · 同一记录可选事项核对](条文补录14007.lean#L91) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1594) · [第 12 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1002) · [第 13 条 · 逐项要求的履行记录](条文补录14048.lean#L811) · [第 14 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1020) · [第 15 条 · 参照依据与可比性记录](条文补录14069.lean#L666) · [第 16 条 · 列举事项的分项归属](条文补录14048.lean#L828) · [17](广西壮族自治区各级人民代表大会常务委员会执法检查条例.lean#L40) · [第 18 条 · 适用语境与选择办理](条文补录14131.lean#L1473) · [第 19 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1038) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L1612) · [第 21 条 · 参照依据与可比性记录](条文补录14069.lean#L682) · [第 22 条 · 何时开始施行](条文补录14201.lean#L643) |
| [广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L713) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14823.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L844) · [第 5 条 · 授权范围和办理记录](条文补录14014.lean#L131) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L1630) · [第 7 条 · 适用语境与履行义务](条文补录14131.lean#L1490) · [第 8 条 · 机构身份与应办事项记录](条文补录14090.lean#L1648) · [第 9 条 · 列举事项的分项归属](条文补录14048.lean#L845) · [第 10 条 · 列举事项的分项归属](条文补录14048.lean#L862) · [第 11 条 · 同句分段核对义务与义务](条文补录14104.lean#L1056) · [第 12 条 · 指定主体实际经办的核对](条文补录14079.lean#L1302) · [13](广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L1666) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1684) · [第 16 条 · 转引依据与办理记录](条文补录14069.lean#L698) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L1702) · [第 18 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1074) · [第 19 条 · 完整前件与可选分支](条文补录14027.lean#L844) · [第 20 条 · 择一事由的触发](条文补录14048.lean#L879) · [第 21 条 · 适用语境与选择办理](条文补录14131.lean#L1507) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L1720) · [第 23 条 · 按项核对审议与决定事项](条文补录14061.lean#L335) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 25 条 · 指定主体实际经办的核对](条文补录14079.lean#L1319) · [第 26 条 · 指定事件之后的办理记录](条文补录14052.lean#L282) · [第 27 条 · 机构身份与职责记录](条文补录14090.lean#L1738) · [28](广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L31) · [第 29 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 30 条 · 适用语境与履行义务](条文补录14131.lean#L1524) · [第 31 条 · 指定主体实际经办的核对](条文补录14079.lean#L1336) · [第 32 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 34 条 · 完整前件与应办分支](条文补录14027.lean#L861) · [第 35 条 · 完整前件与可选分支](条文补录14027.lean#L878) · [第 36 条 · 机构身份与应办事项记录](条文补录14090.lean#L1756) · [第 37 条 · 按项核对择一事由](条文补录14061.lean#L352) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 39 条 · 完整前件与应办分支](条文补录14027.lean#L895) · [第 40 条 · 适用语境与选择办理](条文补录14131.lean#L1541) · [第 41 条 · 指定事件之后的办理记录](条文补录14052.lean#L298) · [第 42 条 · 完整前件与应办分支](条文补录14027.lean#L912) · [第 43 条 · 机构身份与应办事项记录](条文补录14090.lean#L1774) · [第 44 条 · 指定事件之后的办理记录](条文补录14052.lean#L314) · [第 45 条 · 机构身份与应办事项记录](条文补录14090.lean#L1792) · [第 46 条 · 机构身份与应办事项记录](条文补录14091.lean#L10) · [第 47 条 · 机构身份与可选事项记录](条文补录14091.lean#L28) · [第 48 条 · 机构身份与应办事项记录](条文补录14091.lean#L46) · [第 49 条 · 机构身份与应办事项记录](条文补录14091.lean#L64) · [第 50 条 · 机构身份与应办事项记录](条文补录14091.lean#L82) · [第 51 条 · 完整前件与可选分支](条文补录14027.lean#L929) · [第 52 条 · 机构身份与职责记录](条文补录14091.lean#L100) · [第 53 条 · 何时开始施行](条文补录14201.lean#L657) |
| [广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定](原文/广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L731) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L81) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L69) · [第 4 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L174) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 6 条 · 主语或事项与履行记录](条文补录14045.lean#L410) · [第 7 条 · 列举事项的分项归属](条文补录14048.lean#L896) · [第 8 条 · 按项核对办理要求](条文补录14061.lean#L369) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L118) · [10](广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [11](广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L29) · [第 12 条 · 完整前件与可选分支](条文补录14027.lean#L946) · [第 13 条 · 适用语境与履行义务](条文补录14131.lean#L1558) · [第 14 条 · 转引依据与办理记录](条文补录14069.lean#L714) · [第 15 条 · 所据情况和办理记录](条文补录14014.lean#L148) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L1575) · [第 17 条 · 完整前件与应办分支](条文补录14027.lean#L963) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L136) · [第 19 条 · 完整前件与应办分支](条文补录14027.lean#L980) · [第 20 条 · 公示公开要求](条文补录14024.lean#L11) · [第 21 条 · 何时开始施行](条文补录14201.lean#L671) |
| [广西壮族自治区各级人民代表大会选举实施细则](原文/广西壮族自治区各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad) | 57 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 指定主体实际经办的核对](条文补录14079.lean#L1353) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L1592) · [第 4 条 · 明示选择分句的行使与保留](条文补录30201.lean#L170) · [第 5 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L27) · [第 6 条 · 指定主体实际经办的核对](条文补录14079.lean#L1370) · [第 7 条 · 前件和对应事项之期间办理](条文补录19501.lean#L224) · [第 8 条 · 机构身份与可选事项记录](条文补录14091.lean#L154) · [第 9 条 · 列举事项的分项归属](条文补录14048.lean#L913) · [第 10 条 · 职责清单中适用项目的记录](条文补录14048.lean#L930) · [第 11 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 12 条 · 转引依据与办理记录](条文补录14069.lean#L730) · [第 13 条 · 指定主体实际经办的核对](条文补录14079.lean#L1387) · [第 14 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 15 条 · 明示并列义务同案核对](条文补录14822.lean#L11) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L1609) · [第 17 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 18 条 · 适用语境与选择办理](条文补录14131.lean#L1626) · [第 19 条 · 完整前件与可选分支](条文补录14027.lean#L997) · [第 20 条 · 适用语境与履行义务](条文补录14131.lean#L1643) · [第 21 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1092) · [第 22 条 · 计量要求的包含式上限](条文补录14075.lean#L39) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 24 条 · 完整前件与应办分支](条文补录14027.lean#L1014) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 26 条 · 完整前件与可选分支](条文补录14027.lean#L1031) · [第 27 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 28 条 · 首项核对列明范围](条文补录17501.lean#L201) · [29](广西壮族自治区各级人民代表大会选举实施细则.lean#L11) · [第 30 条 · 适用语境与禁止行为](条文补录14131.lean#L1660) · [第 31 条 · 完整前件与应办分支](条文补录14027.lean#L1048) · [第 32 条 · 适用语境与禁止行为](条文补录14131.lean#L1677) · [第 33 条 · 指定事件之后的办理记录](条文补录14052.lean#L330) · [第 34 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L54) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 36 条 · 禁令中的两个并列分支](条文补录14103.lean#L102) · [第 37 条 · 适用语境与履行义务](条文补录14131.lean#L1694) · [第 38 条 · 按项核对列明工作](条文补录14061.lean#L386) · [第 39 条 · 适用语境与履行义务](条文补录14132.lean#L11) · [第 40 条 · 适用语境与履行义务](条文补录14132.lean#L28) · [41](广西壮族自治区各级人民代表大会选举实施细则.lean#L36) · [第 42 条 · 指定主体实际经办的核对](条文补录14079.lean#L1404) · [第 43 条 · 完整前件与可选分支](条文补录14027.lean#L1065) · [第 44 条 · 指定事件之后的办理记录](条文补录14052.lean#L346) · [第 45 条 · 投出票数与投票人数的上界](条文补录21801.lean#L8) · [第 46 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L75) · [第 47 条 · 指定主体实际经办的核对](条文补录14079.lean#L1421) · [第 48 条 · 适用语境与禁止行为](条文补录14840.lean#L28) · [第 49 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 50 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L126) · [第 51 条 · 转引依据与办理记录](条文补录14069.lean#L746) · [第 52 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1110) · [第 53 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 54 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1128) · [第 55 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 56 条 · 履行时间限定核对](条文补录14803.lean#L10) · [第 57 条 · 何时开始施行](条文补录18101.lean#L28) |
| [广西壮族自治区合同格式条款监督管理条例](原文/广西壮族自治区合同格式条款监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L749) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14143.lean#L26) · [第 4 条 · 机构身份与职责记录](条文补录14091.lean#L172) · [第 5 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L120) · [第 6 条 · 义务和禁令分句分别核对](条文补录14144.lean#L348) · [第 7 条 · 适用语境与履行义务](条文补录14132.lean#L45) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 9 条 · 列举禁令的行为命中](条文补录14048.lean#L947) · [第 10 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L437) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 12 条 · 逐项要求的履行记录](条文补录14048.lean#L964) · [第 13 条 · 完整前件与应办分支](条文补录14027.lean#L1082) · [14](广西壮族自治区合同格式条款监督管理条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L190) · [第 16 条 · 完整前件与应办分支](条文补录14027.lean#L1099) · [第 17 条 · 完整前件与应办分支](条文补录14027.lean#L1116) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 19 条 · 适用语境与履行义务](条文补录14132.lean#L62) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L208) · [第 21 条 · 按项核对可选方式](条文补录14061.lean#L403) · [第 22 条 · 适用语境与履行义务](条文补录14132.lean#L79) · [第 23 条 · 完整前件与应办分支](条文补录14027.lean#L1133) · [第 24 条 · 可选手段及所属事项核对](条文补录14067.lean#L56) · [第 25 条 · 机构身份与应办事项记录](条文补录14091.lean#L226) · [第 26 条 · 选项和选项分句分别核对](条文补录14144.lean#L364) · [第 27 条 · 指定主体共同办理的核对](条文补录14079.lean#L1438) · [第 28 条 · 机构身份与应办事项记录](条文补录14091.lean#L244) · [第 29 条 · 处理依据转引核对](条文补录14031.lean#L1163) · [第 30 条 · 责令限期改正事项核对](条文补录14035.lean#L71) · [31](广西壮族自治区合同格式条款监督管理条例.lean#L36) · [第 32 条 · 责令事项及前提核对](条文补录14031.lean#L1181) · [第 33 条 · 处理依据转引核对](条文补录14031.lean#L1199) · [第 34 条 · 何时开始施行](条文补录14201.lean#L685) |
| [广西壮族自治区固体废物污染环境防治条例](原文/广西壮族自治区固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L767) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L861) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L96) · [第 5 条 · 指定主体实际经办的核对](条文补录14079.lean#L1455) · [第 6 条 · 指定主体实际经办的核对](条文补录14079.lean#L1472) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L262) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L280) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L878) · [第 10 条 · 同一义务下的连续要求记录](条文补录14004.lean#L895) · [第 11 条 · 同句分段核对义务与义务](条文补录14104.lean#L1146) · [第 12 条 · 适用语境与履行义务](条文补录14132.lean#L113) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L762) · [第 14 条 · 适用语境与履行义务](条文补录14132.lean#L130) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L298) · [第 16 条 · 适用语境与履行义务](条文补录14132.lean#L147) · [第 17 条 · 适用语境与履行义务](条文补录14132.lean#L164) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L316) · [第 19 条 · 同一义务下的连续要求记录](条文补录14004.lean#L912) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L334) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L778) · [第 22 条 · 机构身份与应办事项记录](条文补录14091.lean#L352) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L370) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L388) · [第 25 条 · 适用语境与履行义务](条文补录14132.lean#L181) · [26](广西壮族自治区固体废物污染环境防治条例.lean#L11) · [第 27 条 · 机构身份与应办事项记录](条文补录14091.lean#L406) · [第 28 条 · 履行时间限定核对](条文补录14006.lean#L26) · [第 29 条 · 机构身份与可选事项记录](条文补录14091.lean#L424) · [第 30 条 · 适用语境与履行义务](条文补录14132.lean#L198) · [第 31 条 · 明示办理依据核对](条文补录14841.lean#L10) · [第 32 条 · 机构身份与职责记录](条文补录14091.lean#L442) · [第 33 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1164) · [第 34 条 · 直接禁止行为](条文补录14839.lean#L13) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L385) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L402) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 39 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L525) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L29) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L419) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L436) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L453) · [第 45 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L470) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L487) · [第 48 条 · 指定主体实际经办的核对](条文补录14079.lean#L1489) · [第 49 条 · 机构身份与应办事项记录](条文补录14091.lean#L460) · [第 50 条 · 机构身份与应办事项记录](条文补录14091.lean#L478) · [第 51 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L544) · [第 52 条 · 处理依据转引核对](条文补录14031.lean#L1217) · [第 53 条 · 刑事责任分支](条文补录14127.lean#L143) · [第 54 条 · 责令事项及前提核对](条文补录14031.lean#L1235) · [第 55 条 · 同版引款前件](条文补录14022.lean#L84) · [56](广西壮族自治区固体废物污染环境防治条例.lean#L28) · [第 57 条 · 同版引款前件](条文补录14022.lean#L102) · [第 58 条 · 责令改正事项核对](条文补录14035.lean#L86) · [第 59 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 60 条 · 何时开始施行](条文补录14201.lean#L699) |
| [广西壮族自治区土地山林水利权属纠纷调解处理条例](原文/广西壮族自治区土地山林水利权属纠纷调解处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录14044.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L236) · [第 3 条 · 机构身份与职责记录](条文补录14091.lean#L496) · [第 4 条 · 多项原则分项复核](条文补录14059.lean#L11) · [第 5 条 · 同句分段核对义务与义务](条文补录14104.lean#L1182) · [第 6 条 · 完整前件与指定办理分支](条文补录14027.lean#L1150) · [第 7 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L1200) · [第 8 条 · 主语或事项与履行记录](条文补录14045.lean#L428) · [第 9 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1218) · [第 10 条 · 机构身份与应办事项记录](条文补录14091.lean#L514) · [第 11 条 · 指定主体实际经办的核对](条文补录14079.lean#L1506) · [第 12 条 · 主语或事项与履行记录](条文补录14045.lean#L446) · [第 13 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [14](广西壮族自治区土地山林水利权属纠纷调解处理条例.lean#L11) · [第 15 条 · 备选经办方的同案记录](条文补录14002.lean#L162) · [第 16 条 · 指定主体实际经办的核对](条文补录14079.lean#L1523) · [第 17 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1236) · [第 18 条 · 指定主体实际经办的核对](条文补录14079.lean#L1540) · [第 19 条 · 列举事项的分项归属](条文补录14048.lean#L981) · [第 20 条 · 逐项要求的履行记录](条文补录14048.lean#L998) · [21](广西壮族自治区土地山林水利权属纠纷调解处理条例.lean#L38) · [第 22 条 · 完整前件与应办分支](条文补录14027.lean#L1167) · [第 23 条 · 完整前件与可选分支](条文补录14027.lean#L1184) · [第 24 条 · 指定事件之后的办理记录](条文补录14052.lean#L362) · [第 25 条 · 分项程序中的适用步骤记录](条文补录14048.lean#L1015) · [第 26 条 · 主语或事项与履行记录](条文补录14045.lean#L464) · [第 27 条 · 可选行为记录](条文补录14102.lean#L259) · [第 28 条 · 适用语境与选择办理](条文补录14132.lean#L215) · [第 29 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L1254) · [第 30 条 · 完整前件与可选分支](条文补录14027.lean#L1201) · [第 31 条 · 完整前件与可选分支](条文补录14027.lean#L1218) · [第 32 条 · 择一事由的触发](条文补录14048.lean#L1032) · [第 33 条 · 列举事项的分项归属](条文补录14048.lean#L1049) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 35 条 · 列举事项的分项归属](条文补录14048.lean#L1066) · [第 36 条 · 按项核对办理规定](条文补录14061.lean#L420) · [第 37 条 · 指定主体实际经办的核对](条文补录14079.lean#L1557) · [第 38 条 · 完整前件与可选分支](条文补录14027.lean#L1235) · [第 39 条 · 处分对象与直接责任核对](条文补录14039.lean#L107) · [第 40 条 · 处分对象及认定核对](条文补录14031.lean#L1253) · [第 41 条 · 处理依据转引核对](条文补录14031.lean#L1271) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 43 条 · 排除适用与事项核对](条文补录14011.lean#L95) · [第 44 条 · 何时开始施行](条文补录14201.lean#L713) |
| [广西壮族自治区土地监察条例](原文/广西壮族自治区土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录14143.lean#L41) · [第 3 条 · 机构身份与职责记录](条文补录14091.lean#L532) · [第 4 条 · 指定主体实际经办的核对](条文补录14079.lean#L1574) · [第 5 条 · 协同原则与两端核对](条文补录14107.lean#L26) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L550) · [第 7 条 · 可选行为记录](条文补录14102.lean#L278) · [第 8 条 · 适用语境与履行义务](条文补录14132.lean#L232) · [第 9 条 · 逐项分工核对](条文补录14083.lean#L12) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 11 条 · 适用语境与禁止行为](条文补录14132.lean#L249) · [第 12 条 · 列举事项的分项归属](条文补录14048.lean#L1083) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 14 条 · 完整前件与可选分支](条文补录14027.lean#L1252) · [第 15 条 · 指定主体实际经办的核对](条文补录14079.lean#L1591) · [第 16 条 · 同句分段核对义务与义务](条文补录14104.lean#L1272) · [第 17 条 · 制度运行与推行核对](条文补录14071.lean#L71) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L568) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L586) · [第 20 条 · 适用语境与履行义务](条文补录14132.lean#L266) · [第 21 条 · 追责前提及认定核对](条文补录14031.lean#L1289) · [第 22 条 · 列举情形择一核对](条文补录14010.lean#L81) · [23](广西壮族自治区土地监察条例.lean#L11) · [第 24 条 · 适用语境与选择办理](条文补录14132.lean#L283) · [第 25 条 · 可选行为及其限定核对](条文补录14119.lean#L188) · [第 26 条 · 正向行为及其限定核对](条文补录14119.lean#L204) · [第 27 条 · 择一事由的触发](条文补录14048.lean#L1100) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [29](广西壮族自治区土地监察条例.lean#L32) · [第 30 条 · 适用语境与履行义务](条文补录14132.lean#L300) · [第 31 条 · 两条可选路径核对](条文补录14019.lean#L11) · [第 32 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L79) · [第 33 条 · 适用语境与履行义务](条文补录14132.lean#L317) · [第 34 条 · 同案两步履行核对](条文补录14063.lean#L25) · [第 35 条 · 处分对象及认定核对](条文补录14031.lean#L1307) · [第 36 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 37 条 · 指定主体实际经办的核对](条文补录14079.lean#L1608) · [第 38 条 · 何时开始施行](条文补录14201.lean#L727) |
| [广西壮族自治区土地管理条例](原文/广西壮族自治区土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35) | 66 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L785) · [第 2 条 · 转引依据与办理记录](条文补录14069.lean#L794) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L334) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L604) · [第 5 条 · 机构身份与职责记录](条文补录14091.lean#L622) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L640) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L658) · [第 8 条 · 明示办理依据和办理记录](条文补录14014.lean#L165) · [第 9 条 · 指定事件之后的办理记录](条文补录14052.lean#L378) · [第 10 条 · 机构身份与应办事项记录](条文补录14091.lean#L676) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 12 条 · 机构身份与应办事项记录](条文补录14091.lean#L694) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L810) · [第 14 条 · 机构身份与应办事项记录](条文补录14091.lean#L712) · [第 15 条 · 适用语境与履行义务](条文补录14132.lean#L351) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L730) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L748) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 20 条 · 指定主体实际经办的核对](条文补录14079.lean#L1625) · [第 21 条 · 机构身份与应办事项记录](条文补录14091.lean#L766) · [第 22 条 · 主语或事项与履行记录](条文补录14045.lean#L482) · [第 23 条 · 指定主体实际经办的核对](条文补录14079.lean#L1642) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L784) · [第 25 条 · 同句分段核对义务与义务](条文补录14104.lean#L1290) · [26](广西壮族自治区土地管理条例.lean#L11) · [第 27 条 · 指定主体共同办理的核对](条文补录14079.lean#L1659) · [第 28 条 · 机构身份与应办事项记录](条文补录14091.lean#L802) · [第 29 条 · 完整前件与指定办理分支](条文补录14027.lean#L1269) · [第 30 条 · 转引依据与办理记录](条文补录14069.lean#L826) · [第 31 条 · 转引依据与办理记录](条文补录14069.lean#L842) · [第 32 条 · 机构身份与应办事项记录](条文补录14091.lean#L820) · [第 33 条 · 机构身份与应办事项记录](条文补录14091.lean#L838) · [第 34 条 · 指定事件之后的办理记录](条文补录14052.lean#L394) · [第 35 条 · 指定主体实际经办的核对](条文补录14079.lean#L1676) · [第 36 条 · 机构身份与应办事项记录](条文补录14091.lean#L856) · [第 37 条 · 完整前件与可选分支](条文补录14027.lean#L1286) · [第 38 条 · 应为事项正反记录核对](条文补录14025.lean#L132) · [第 39 条 · 指定事件之后的办理记录](条文补录14052.lean#L410) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 41 条 · 明列经办方与办理记录](条文补录14002.lean#L177) · [第 42 条 · 明示主体的整句选择办理](条文补录14901.lean#L504) · [第 43 条 · 参照依据与可比性记录](条文补录14069.lean#L858) · [第 44 条 · 适用语境与履行义务](条文补录14132.lean#L368) · [第 45 条 · 逐项要求的履行记录](条文补录14048.lean#L1117) · [第 46 条 · 指定主体共同办理的核对](条文补录14079.lean#L1693) · [第 47 条 · 机构身份与应办事项记录](条文补录14091.lean#L874) · [第 48 条 · 机构身份与应办事项记录](条文补录14091.lean#L892) · [第 49 条 · 并列主体的禁止行为](条文补录14116.lean#L71) · [50](广西壮族自治区土地管理条例.lean#L34) · [第 51 条 · 指定主体实际经办的核对](条文补录14080.lean#L10) · [第 52 条 · 列举情形择一核对](条文补录14010.lean#L95) · [第 53 条 · 工作措施与目标分列核对](条文补录14110.lean#L601) · [第 54 条 · 机构身份与职责记录](条文补录14091.lean#L910) · [第 55 条 · 完整前件与指定办理分支](条文补录14027.lean#L1303) · [第 56 条 · 机构身份与应办事项记录](条文补录14091.lean#L928) · [第 57 条 · 机构身份与应办事项记录](条文补录14091.lean#L946) · [第 58 条 · 按项核对办理要求](条文补录14061.lean#L437) · [第 59 条 · 适用语境与选择办理](条文补录14132.lean#L385) · [第 60 条 · 适用语境与履行义务](条文补录14132.lean#L402) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 62 条 · 处理依据转引核对](条文补录14031.lean#L1325) · [第 63 条 · 处理依据转引核对](条文补录14031.lean#L1343) · [第 64 条 · 责令事项及前提核对](条文补录14031.lean#L1361) · [第 65 条 · 处分对象及认定核对](条文补录14031.lean#L1379) · [第 66 条 · 何时开始施行](条文补录18101.lean#L45) |
| [广西壮族自治区土壤污染防治条例](原文/广西壮族自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L803) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L251) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L419) · [第 4 条 · 并列主体的行为义务](条文补录14116.lean#L86) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L964) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L982) · [第 7 条 · 指定主体实际经办的核对](条文补录14080.lean#L27) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L521) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L929) · [第 10 条 · 机构身份与应办事项记录](条文补录14091.lean#L1000) · [第 11 条 · 机构身份与应办事项记录](条文补录14091.lean#L1018) · [第 12 条 · 适用语境与履行义务](条文补录14132.lean#L436) · [第 13 条 · 适用语境与选择办理](条文补录14132.lean#L453) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L538) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L1036) · [第 16 条 · 适用语境与履行义务](条文补录14132.lean#L470) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 18 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L33) · [第 19 条 · 适用语境与履行义务](条文补录14132.lean#L487) · [20](广西壮族自治区土壤污染防治条例.lean#L11) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 22 条 · 适用语境与选择办理](条文补录14132.lean#L504) · [第 23 条 · 指定事件之后的办理记录](条文补录14052.lean#L426) · [第 24 条 · 正向行为及其限定核对](条文补录14119.lean#L220) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L575) · [第 29 条 · 转引依据与办理记录](条文补录14069.lean#L874) · [第 30 条 · 活动期间的办理记录](条文补录14052.lean#L442) · [第 31 条 · 适用语境与选择办理](条文补录14132.lean#L521) · [第 32 条 · 适用语境与履行义务](条文补录14132.lean#L538) · [第 33 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L246) · [第 35 条 · 完整前件与应办分支](条文补录14027.lean#L1320) · [第 36 条 · 送交审议或审核与办理记录](条文补录14126.lean#L30) · [第 37 条 · 机构身份与应办事项记录](条文补录14091.lean#L1054) · [第 38 条 · 适用语境与履行义务](条文补录14132.lean#L555) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 40 条 · 适用语境与履行义务](条文补录14132.lean#L572) · [第 41 条 · 机构身份与应办事项记录](条文补录14091.lean#L1072) · [第 42 条 · 适用语境与履行义务](条文补录14132.lean#L589) · [第 43 条 · 机构身份与应办事项记录](条文补录14091.lean#L1090) · [第 44 条 · 同一义务下的连续要求记录](条文补录14004.lean#L946) · [45](广西壮族自治区土壤污染防治条例.lean#L38) · [第 46 条 · 同一义务下的连续要求记录](条文补录14004.lean#L963) · [第 47 条 · 转引依据与办理记录](条文补录14069.lean#L890) · [第 48 条 · 适用语境与履行义务](条文补录14132.lean#L606) · [第 49 条 · 指定事件之后的办理记录](条文补录14052.lean#L458) · [第 50 条 · 适用语境与选择办理](条文补录14132.lean#L623) · [第 51 条 · 应为事项正反记录核对](条文补录14025.lean#L152) · [第 52 条 · 机构身份与应办事项记录](条文补录14091.lean#L1108) · [第 53 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 54 条 · 适用语境与行使权利](条文补录14132.lean#L640) · [第 55 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 56 条 · 择一事由的触发](条文补录14048.lean#L1134) · [第 57 条 · 完整前件与可选分支](条文补录14027.lean#L1337) · [第 58 条 · 同句分段核对义务与义务](条文补录14104.lean#L1308) · [第 59 条 · 适用语境与履行义务](条文补录14132.lean#L657) · [第 60 条 · 处理依据转引核对](条文补录14031.lean#L1397) · [第 61 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L47) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 63 条 · 责令事项及前提核对](条文补录14031.lean#L1415) · [第 64 条 · 处分对象与直接责任核对](条文补录14039.lean#L123) · [第 65 条 · 何时开始施行](条文补录14201.lean#L744) |
| [广西壮族自治区地方金融监督管理条例](原文/广西壮族自治区地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L821) · [第 2 条 · 完整前件与适用依据分支](条文补录14027.lean#L1354) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L980) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L1126) · [第 5 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L1144) · [第 7 条 · 转引依据与办理记录](条文补录14069.lean#L906) · [第 8 条 · 义务和禁令分句分别核对](条文补录14144.lean#L380) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L1162) · [第 10 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1326) · [第 11 条 · 机构身份与应办事项记录](条文补录14091.lean#L1180) · [第 12 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1344) · [第 13 条 · 机构身份与可选事项记录](条文补录14091.lean#L1198) · [第 14 条 · 机构身份与可选事项记录](条文补录14091.lean#L1216) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L1234) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L1252) · [第 17 条 · 机构身份与应办事项记录](条文补录14091.lean#L1270) · [第 18 条 · 对字限定与同案行为核对](条文补录14018.lean#L71) · [第 19 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1362) · [第 20 条 · 可选行为记录](条文补录14102.lean#L297) · [第 21 条 · 统筹职责核对](条文补录14108.lean#L78) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L997) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L1288) · [第 24 条 · 义务和义务分句分别核对](条文补录14144.lean#L396) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L593) · [26](广西壮族自治区地方金融监督管理条例.lean#L11) · [第 27 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1014) · [第 28 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1031) · [第 29 条 · 适用语境与履行义务](条文补录14132.lean#L674) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L1306) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L1324) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L555) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 35 条 · 机构身份与应办事项记录](条文补录14091.lean#L1342) · [第 36 条 · 逐项可选行为核对](条文补录14084.lean#L30) · [第 37 条 · 适用语境与履行义务](条文补录14132.lean#L691) · [第 38 条 · 适用语境与禁止行为](条文补录14132.lean#L708) · [第 39 条 · 处理依据转引核对](条文补录14031.lean#L1433) · [第 40 条 · 责令事项及前提核对](条文补录14031.lean#L1451) · [41](广西壮族自治区地方金融监督管理条例.lean#L28) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L164) · [第 45 条 · 处分对象与直接责任核对](条文补录14039.lean#L139) · [第 46 条 · 何时开始施行](条文补录14201.lean#L758) |
| [广西壮族自治区地质环境保护条例](原文/广西壮族自治区地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录14044.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L109) · [第 3 条 · 并列主体的权利行使](条文补录14116.lean#L101) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L725) · [第 5 条 · 适用语境与履行义务](条文补录14132.lean#L742) · [第 6 条 · 分工和明示地域核对](条文补录14042.lean#L40) · [第 7 条 · 办理事项与权限核对](条文补录14073.lean#L12) · [第 8 条 · 适用语境与禁止行为](条文补录14132.lean#L759) · [第 9 条 · 适用语境与履行义务](条文补录14132.lean#L776) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 12 条 · 列举前两项分别核对](条文补录14056.lean#L28) · [13](广西壮族自治区地质环境保护条例.lean#L11) · [第 14 条 · 适用语境与履行义务](条文补录14132.lean#L793) · [第 15 条 · 指定主体实际经办的核对](条文补录14080.lean#L44) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 17 条 · 转引依据与办理记录](条文补录15004.lean#L10) · [第 18 条 · 适用语境与履行义务](条文补录14132.lean#L810) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 20 条 · 完整前件与应办分支](条文补录14027.lean#L1371) · [21](广西壮族自治区地质环境保护条例.lean#L31) · [第 22 条 · 责令事项及前提核对](条文补录14031.lean#L1469) · [第 23 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L263) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 25 条 · 何时开始施行](条文补录14201.lean#L772) |
| [广西壮族自治区城市房地产开发经营管理条例](原文/广西壮族自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L839) · [第 2 条 · 适用语境与履行义务](条文补录14132.lean#L827) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L192) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1048) · [第 5 条 · 正向行为及其限定核对](条文补录14119.lean#L236) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L844) · [第 7 条 · 授权范围和办理记录](条文补录14014.lean#L182) · [第 8 条 · 同一事项中的两类活动记录](条文补录35001.lean#L46) · [9](广西壮族自治区城市房地产开发经营管理条例.lean#L11) · [第 10 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1380) · [第 11 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L1398) · [第 12 条 · 机构身份与应办事项记录](条文补录14091.lean#L1360) · [第 13 条 · 机构身份与应办事项记录](条文补录14091.lean#L1378) · [第 14 条 · 适用语境与履行义务](条文补录14132.lean#L861) · [第 15 条 · 按项核对办理规定](条文补录14061.lean#L454) · [第 16 条 · 触发事实下的义务记录](条文补录14051.lean#L64) · [第 17 条 · 同句分段核对禁止与义务](条文补录14104.lean#L1416) · [第 18 条 · 条件与规范方向核对](条文补录14050.lean#L41) · [第 19 条 · 并列主体的行为义务](条文补录14116.lean#L116) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L1396) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L922) · [第 22 条 · 转引依据与办理记录](条文补录14069.lean#L938) · [第 23 条 · 适用语境与履行义务](条文补录14132.lean#L878) · [第 24 条 · 完整前件与禁止分支](条文补录14027.lean#L1388) · [25](广西壮族自治区城市房地产开发经营管理条例.lean#L26) · [第 26 条 · 机构身份与应办事项记录](条文补录14091.lean#L1414) · [第 27 条 · 适用语境与履行义务](条文补录14132.lean#L895) · [第 28 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L96) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L1432) · [第 30 条 · 适用语境与履行义务](条文补录14132.lean#L912) · [第 31 条 · 义务和禁令分句分别核对](条文补录14144.lean#L412) · [第 32 条 · 机构身份与应办事项记录](条文补录14091.lean#L1450) · [第 33 条 · 责令事项及前提核对](条文补录14031.lean#L1487) · [第 34 条 · 指定主体实际经办的核对](条文补录14080.lean#L61) · [第 35 条 · 完整前件与指定办理分支](条文补录14027.lean#L1405) · [第 36 条 · 责令事项及前提核对](条文补录14031.lean#L1505) · [第 37 条 · 转引依据与办理记录](条文补录14069.lean#L954) · [第 38 条 · 责令事项及前提核对](条文补录14031.lean#L1523) · [第 39 条 · 追责前提及认定核对](条文补录14031.lean#L1541) · [第 40 条 · 责令事项及前提核对](条文补录14031.lean#L1559) · [第 41 条 · 明示承办与办理环节](条文补录14012.lean#L58) · [第 42 条 · 参照依据与可比性记录](条文补录14069.lean#L970) · [第 43 条 · 何时开始施行](条文补录14201.lean#L786) |
| [广西壮族自治区城市管理综合执法条例](原文/广西壮族自治区城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L266) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14143.lean#L56) · [第 4 条 · 同一记录办理事项核对](条文补录14007.lean#L107) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L1468) · [第 6 条 · 机构身份与职责记录](条文补录14091.lean#L1486) · [第 7 条 · 工作措施与目标分列核对](条文补录14832.lean#L50) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L1504) · [第 9 条 · 适用语境与履行义务](条文补录14132.lean#L929) · [第 10 条 · 机构身份与应办事项记录](条文补录14091.lean#L1522) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L222) · [12](广西壮族自治区城市管理综合执法条例.lean#L11) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 14 条 · 制度建设动作核对](条文补录14071.lean#L86) · [第 15 条 · 禁止分支的明文例外](条文补录14141.lean#L66) · [第 16 条 · 机构身份与可选事项记录](条文补录14091.lean#L1540) · [第 17 条 · 并列公开核对](条文补录14064.lean#L26) · [第 18 条 · 完整前件与适用依据分支](条文补录14027.lean#L1422) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L1558) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L1576) · [第 21 条 · 列明手段与对应事项核对](条文补录14067.lean#L71) · [第 22 条 · 逐项要求的履行记录](条文补录14048.lean#L1151) · [第 23 条 · 单项禁止记录核对](条文补录14013.lean#L92) · [24](广西壮族自治区城市管理综合执法条例.lean#L34) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 26 条 · 适用语境与履行义务](条文补录14132.lean#L946) · [第 27 条 · 正向行为及其限定核对](条文补录14119.lean#L252) · [第 28 条 · 履行时间限定核对](条文补录14006.lean#L42) · [第 29 条 · 明示办理依据和办理记录](条文补录14014.lean#L199) · [第 30 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L573) · [第 31 条 · 同一记录办理事项核对](条文补录14007.lean#L123) · [第 32 条 · 义务和义务分句分别核对](条文补录14144.lean#L428) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 34 条 · 机构身份与可选事项记录](条文补录14091.lean#L1594) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L572) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 37 条 · 指定主体实际经办的核对](条文补录14080.lean#L78) · [第 38 条 · 机构身份与应办事项记录](条文补录14091.lean#L1612) · [第 39 条 · 适用语境与履行义务](条文补录14132.lean#L963) · [第 40 条 · 机构身份与应办事项记录](条文补录14091.lean#L1630) · [第 41 条 · 指定主体实际经办的核对](条文补录14080.lean#L95) · [第 42 条 · 加强工作力度核对](条文补录14108.lean#L91) · [第 43 条 · 处理依据转引核对](条文补录14031.lean#L1577) · [第 44 条 · 处分对象与直接责任核对](条文补录14039.lean#L155) · [第 45 条 · 程度条件与前段情形分开核对](条文补录14026.lean#L264) · [第 46 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 47 条 · 何时开始施行](条文补录14201.lean#L800) |
| [广西壮族自治区外商投资企业工会条例](原文/广西壮族自治区外商投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L857) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L210) · [第 3 条 · 转引依据与办理记录](条文补录14069.lean#L986) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 5 条 · 义务履行逐份记录核对](条文补录14123.lean#L138) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L1648) · [第 7 条 · 并列主体的禁止行为](条文补录14116.lean#L131) · [第 8 条 · 适用语境与禁止行为](条文补录14132.lean#L980) · [第 9 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L29) · [10](广西壮族自治区外商投资企业工会条例.lean#L11) · [第 11 条 · 指定主体实际经办的核对](条文补录14080.lean#L112) · [第 12 条 · 适用语境与选择办理](条文补录14132.lean#L997) · [第 13 条 · 明列事项的承办核对](条文补录14060.lean#L80) · [14](广西壮族自治区外商投资企业工会条例.lean#L34) · [第 15 条 · 指定主体实际经办的核对](条文补录14080.lean#L129) · [第 16 条 · 适用语境与履行义务](条文补录14132.lean#L1014) · [第 17 条 · 机构身份与权利行使记录](条文补录14091.lean#L1666) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 19 条 · 完整前件与行权分支](条文补录14027.lean#L1439) · [第 20 条 · 相邻行为分别核对权利与权利](条文补录17701.lean#L138) · [第 21 条 · 外商投资企业工会协商的触发](条文补录39302.lean#L7) · [第 22 条 · 机构身份与应办事项记录](条文补录14091.lean#L1684) · [第 23 条 · 指定主体实际经办的核对](条文补录14080.lean#L146) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L1702) · [第 25 条 · 机构身份与应办事项记录](条文补录14091.lean#L1720) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 27 条 · 机构身份与应办事项记录](条文补录14091.lean#L1738) · [第 28 条 · 机构身份与应办事项记录](条文补录14091.lean#L1756) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L1774) · [第 30 条 · 指定主体实际经办的核对](条文补录14080.lean#L163) · [第 31 条 · 主语或事项与履行记录](条文补录14045.lean#L500) · [第 32 条 · 前件合读与选择办理](条文补录15302.lean#L299) · [第 33 条 · 指定主体实际经办的核对](条文补录14080.lean#L180) · [第 34 条 · 参照依据与可比性记录](条文补录14069.lean#L1002) · [第 35 条 · 指定主体实际经办的核对](条文补录14080.lean#L197) · [第 36 条 · 何时开始施行](条文补录14201.lean#L814) |
| [广西壮族自治区多元化解矛盾纠纷条例](原文/广西壮族自治区多元化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L875) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L281) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L1031) · [第 4 条 · 逐项履行核对](条文补录14083.lean#L28) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L1048) · [第 7 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1065) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L1792) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1082) · [第 10 条 · 机构身份与职责记录](条文补录14092.lean#L10) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 12 条 · 机构身份与应办事项记录](条文补录14092.lean#L28) · [第 13 条 · 正向行为及其限定核对](条文补录14119.lean#L268) · [第 14 条 · 机构身份与应办事项记录](条文补录14092.lean#L46) · [第 15 条 · 适用语境与履行义务](条文补录14132.lean#L1065) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L64) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L82) · [第 18 条 · 机构身份与可选事项记录](条文补录14092.lean#L100) · [第 19 条 · 工作措施与目标分列核对](条文补录14110.lean#L620) · [第 20 条 · 两项措施逐项核对](条文补录14110.lean#L639) · [第 21 条 · 机构身份与应办事项记录](条文补录14092.lean#L118) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L136) · [第 23 条 · 机构身份与应办事项记录](条文补录14092.lean#L154) · [第 24 条 · 正向行为及其限定核对](条文补录14119.lean#L284) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L172) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L190) · [第 27 条 · 义务和义务分句分别核对](条文补录14144.lean#L444) · [第 28 条 · 适用语境与履行义务](条文补录14132.lean#L1082) · [29](广西壮族自治区多元化解矛盾纠纷条例.lean#L11) · [第 30 条 · 及时办理](条文补录14115.lean#L26) · [第 31 条 · 完整前件与可选分支](条文补录14027.lean#L1456) · [32](广西壮族自治区多元化解矛盾纠纷条例.lean#L28) · [第 33 条 · 完整前件与应办分支](条文补录14027.lean#L1473) · [第 34 条 · 适用语境与履行义务](条文补录14132.lean#L1099) · [第 35 条 · 适用语境与选择办理](条文补录14132.lean#L1116) · [第 36 条 · 适用语境与履行义务](条文补录14132.lean#L1133) · [第 37 条 · 主语或事项与履行记录](条文补录14045.lean#L518) · [第 38 条 · 限定方式与选择办理](条文补录14132.lean#L1150) · [第 39 条 · 机构身份与应办事项记录](条文补录14092.lean#L208) · [第 40 条 · 机构身份与禁止事项记录](条文补录14092.lean#L226) · [第 41 条 · 工作措施与目标分列核对](条文补录14110.lean#L658) · [第 42 条 · 机构身份与应办事项记录](条文补录14092.lean#L244) · [第 43 条 · 主语或事项与履行记录](条文补录14045.lean#L536) · [第 44 条 · 机构身份与应办事项记录](条文补录14092.lean#L262) · [第 45 条 · 同句分段核对义务与义务](条文补录14104.lean#L1434) · [第 46 条 · 机构身份与应办事项记录](条文补录14092.lean#L280) · [第 47 条 · 列举行为择一核对](条文补录14010.lean#L109) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 49 条 · 何时开始施行](条文补录14201.lean#L831) |
| [广西壮族自治区大数据发展条例](原文/广西壮族自治区大数据发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab) | 78 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L893) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L296) · [第 3 条 · 释义及其明列示例核对](条文补录14143.lean#L71) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L1167) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L298) · [第 6 条 · 指定主体实际经办的核对](条文补录14080.lean#L214) · [第 7 条 · 工作措施与目标分列核对](条文补录14110.lean#L677) · [第 8 条 · 明示办理依据和办理记录](条文补录14014.lean#L216) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 10 条 · 机构身份与应办事项记录](条文补录14092.lean#L316) · [第 11 条 · 会同办理](条文补录14115.lean#L39) · [第 12 条 · 机构身份与应办事项记录](条文补录14092.lean#L334) · [第 13 条 · 机构身份与应办事项记录](条文补录14092.lean#L352) · [第 14 条 · 机构身份与应办事项记录](条文补录14092.lean#L370) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L589) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L388) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L406) · [第 18 条 · 机构身份与应办事项记录](条文补录14092.lean#L424) · [第 19 条 · 机构身份与应办事项记录](条文补录14092.lean#L442) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L460) · [第 21 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1099) · [22](广西壮族自治区大数据发展条例.lean#L11) · [第 23 条 · 机构身份与应办事项记录](条文补录14092.lean#L478) · [第 24 条 · 工作措施与目标分列核对](条文补录14110.lean#L696) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L496) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L514) · [第 27 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L117) · [第 28 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L1452) · [第 29 条 · 机构身份与应办事项记录](条文补录14092.lean#L532) · [第 30 条 · 前件合读与选择办理](条文补录15302.lean#L335) · [第 31 条 · 同版术语与属类核对](条文补录14145.lean#L12) · [第 32 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 33 条 · 机构身份与应办事项记录](条文补录14092.lean#L550) · [第 34 条 · 可选行为记录](条文补录14102.lean#L316) · [第 35 条 · 同句分段核对义务与义务](条文补录14104.lean#L1470) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录14143.lean#L86) · [第 38 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1116) · [第 39 条 · 公共数据开放类型](条文补录37301.lean#L6) · [第 40 条 · 完整前件与可选分支](条文补录14027.lean#L1490) · [第 41 条 · 指定事件之后的办理记录](条文补录14052.lean#L474) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 43 条 · 机构身份与应办事项记录](条文补录14092.lean#L568) · [第 44 条 · 可选事项正反记录核对](条文补录14025.lean#L172) · [第 45 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 46 条 · 机构身份与可选事项记录](条文补录14092.lean#L586) · [第 47 条 · 机构身份与应办事项记录](条文补录14092.lean#L604) · [第 48 条 · 指定主体实际经办的核对](条文补录14080.lean#L231) · [第 49 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 50 条 · 转引依据与办理记录](条文补录14069.lean#L1018) · [第 51 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1133) · [第 52 条 · 指定主体共同办理的核对](条文补录14080.lean#L248) · [53](广西壮族自治区大数据发展条例.lean#L30) · [第 54 条 · 机构身份与应办事项记录](条文补录14092.lean#L622) · [第 55 条 · 工作措施与目标分列核对](条文补录14110.lean#L715) · [第 56 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1150) · [第 57 条 · 机构身份与应办事项记录](条文补录14092.lean#L640) · [第 58 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1167) · [第 59 条 · 单项政策用词核对](条文补录14113.lean#L10) · [第 60 条 · 机构身份与应办事项记录](条文补录14092.lean#L658) · [第 61 条 · 适用语境与履行义务](条文补录14132.lean#L1184) · [第 62 条 · 指定主体实际经办的核对](条文补录14080.lean#L265) · [第 63 条 · 机构身份与应办事项记录](条文补录14092.lean#L676) · [第 64 条 · 转引依据与办理记录](条文补录14069.lean#L1034) · [第 65 条 · 明列依据与办理记录核对](条文补录14003.lean#L41) · [第 66 条 · 完整前件与应办分支](条文补录14027.lean#L1507) · [第 67 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 68 条 · 机构身份与应办事项记录](条文补录14092.lean#L694) · [第 69 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1184) · [第 70 条 · 明示主体的整句履行义务](条文补录14901.lean#L606) · [第 71 条 · 及时办理](条文补录14115.lean#L52) · [第 72 条 · 工作措施与目标分列核对](条文补录14110.lean#L734) · [第 73 条 · 单项政策用词核对](条文补录14113.lean#L29) · [第 74 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1201) · [第 75 条 · 处理依据转引核对](条文补录14031.lean#L1595) · [第 76 条 · 处分对象与直接责任核对](条文补录14039.lean#L171) · [第 77 条 · 单独分句中的选择办理](条文补录16401.lean#L353) · [第 78 条 · 何时开始施行](条文补录14201.lean#L845) |
| [广西壮族自治区安全生产条例](原文/广西壮族自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c) | 62 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L1201) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L1218) · [第 5 条 · 适用语境与履行义务](条文补录14132.lean#L1235) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L1252) · [第 7 条 · 适用语境与选择办理](条文补录14132.lean#L1269) · [第 8 条 · 明示公共机构与工作事项核对](条文补录15005.lean#L28) · [第 9 条 · 分工和事项分别核对](条文补录14042.lean#L55) · [第 10 条 · 制度运行与推行核对](条文补录14071.lean#L101) · [第 11 条 · 适用语境与履行义务](条文补录14132.lean#L1286) · [第 12 条 · 适用语境与履行义务](条文补录14132.lean#L1303) · [第 13 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L72) · [第 14 条 · 条件与行为同案核对](条文补录14085.lean#L71) · [第 15 条 · 适用语境与选择办理](条文补录14132.lean#L1320) · [第 16 条 · 适用语境与履行义务](条文补录14132.lean#L1337) · [17](广西壮族自治区安全生产条例.lean#L11) · [第 18 条 · 规定要求核对](条文补录14139.lean#L26) · [第 19 条 · 行动合法性核对](条文补录14120.lean#L13) · [第 20 条 · 适用语境与履行义务](条文补录14132.lean#L1354) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L712) · [第 23 条 · 指定主体实际经办的核对](条文补录14080.lean#L282) · [第 24 条 · 适用语境与履行义务](条文补录14132.lean#L1371) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 26 条 · 正向行为及其限定核对](条文补录14119.lean#L300) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 31 条 · 适用语境与履行义务](条文补录14132.lean#L1388) · [第 32 条 · 机构身份与应办事项记录](条文补录14092.lean#L730) · [第 33 条 · 适用语境与履行义务](条文补录14132.lean#L1405) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L209) · [第 37 条 · 适用语境与履行义务](条文补录14132.lean#L1422) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L611) · [第 39 条 · 分期最低次数核对](条文补录14077.lean#L11) · [第 40 条 · 正向行为及其限定核对](条文补录14119.lean#L316) · [第 41 条 · 完整前件与指定办理分支](条文补录14027.lean#L1524) · [第 42 条 · 限定方式与履行义务](条文补录14132.lean#L1439) · [第 43 条 · 适用语境与履行义务](条文补录14132.lean#L1456) · [第 44 条 · 前件合读与禁止行为](条文补录15302.lean#L479) · [第 45 条 · 明示办理依据核对](条文补录14841.lean#L26) · [第 46 条 · 指定主体实际经办的核对](条文补录14080.lean#L299) · [第 47 条 · 规划方案核对](条文补录14139.lean#L39) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L623) · [第 49 条 · 适用语境与选择办理](条文补录14132.lean#L1473) · [第 50 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 51 条 · 鼓励与支持事项](条文补录14038.lean#L12) · [第 52 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L629) · [第 53 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 54 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [55](广西壮族自治区安全生产条例.lean#L33) · [第 56 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 57 条 · 明确要求的前件与履行记录](条文补录17201.lean#L647) · [第 58 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 59 条 · 处理依据转引核对](条文补录14031.lean#L1613) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 61 条 · 处分对象及认定核对](条文补录14031.lean#L1631) · [第 62 条 · 何时开始施行](条文补录14201.lean#L859) |
| [广西壮族自治区实施《中华人民共和国义务教育法》办法](原文/广西壮族自治区实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60) | 34 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 机构身份与应办事项记录](条文补录14092.lean#L748) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [4](广西壮族自治区实施《中华人民共和国义务教育法》办法.lean#L11) · [5](广西壮族自治区实施《中华人民共和国义务教育法》办法.lean#L31) · [第 6 条 · 机构身份与职责记录](条文补录14092.lean#L766) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L784) · [第 8 条 · 适用语境与履行义务](条文补录14132.lean#L1490) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L802) · [第 10 条 · 及时办理](条文补录14115.lean#L65) · [第 11 条 · 遵照依据核对](条文补录14015.lean#L51) · [第 12 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L1488) · [第 13 条 · 机构身份与应办事项记录](条文补录14092.lean#L820) · [第 14 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1506) · [第 15 条 · 完整前件与应办分支](条文补录14027.lean#L1541) · [第 16 条 · 禁止行为与对象同案核对](条文补录14119.lean#L332) · [第 17 条 · 明列经办方与办理记录](条文补录14002.lean#L192) · [第 18 条 · 机构身份与应办事项记录](条文补录14092.lean#L838) · [第 19 条 · 指定主体实际经办的核对](条文补录14080.lean#L316) · [第 20 条 · 指定主体实际经办的核对](条文补录14080.lean#L333) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L1050) · [第 22 条 · 指定主体实际经办的核对](条文补录14080.lean#L350) · [第 23 条 · 主语或事项与履行记录](条文补录14045.lean#L555) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L856) · [第 25 条 · 指定主体实际经办的核对](条文补录14080.lean#L367) · [第 26 条 · 办理要求中的列举方式核对](条文补录14067.lean#L86) · [第 27 条 · 机构身份与禁止事项记录](条文补录14092.lean#L874) · [第 28 条 · 机构身份与禁止事项记录](条文补录14092.lean#L892) · [第 29 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1218) · [第 30 条 · 适用语境与履行义务](条文补录14132.lean#L1507) · [第 31 条 · 工作措施与目标分列核对](条文补录14110.lean#L753) · [第 32 条 · 责令事项及前提核对](条文补录14031.lean#L1649) · [第 33 条 · 处分对象与直接责任核对](条文补录14039.lean#L187) · [第 34 条 · 何时开始施行](条文补录14201.lean#L873) |
| [广西壮族自治区实施《中华人民共和国人民防空法》办法](原文/广西壮族自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4) | 44 | [第 1 条 · 所引规范类别与依据范围](条文补录32003.lean#L9) · [第 2 条 · 协作与治理中的角色分配](条文补录34501.lean#L9) · [第 3 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L9) · [第 4 条 · 县级以上机关的属地与职能](条文补录32007.lean#L9) · [第 5 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L8) · [第 6 条 · 地方分句中的行为和依据核对](条文补录32009.lean#L9) · [第 7 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L25) · [第 8 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 9 条 · 条文明列的对象与对应事项](条文补录46402.lean#L7) · [第 10 条 · 县级以上地方机关的种类和层级](条文补录32010.lean#L9) · [第 11 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L41) · [第 12 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L143) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 14 条 · 纳入规划管理的范围](条文补录41501.lean#L7) · [第 15 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 16 条 · 特定区域内外与界线核定](条文补录32001.lean#L8) · [第 17 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L160) · [第 18 条 · 条文主体的权限与职责类型](条文补录32402.lean#L28) · [第 19 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L57) · [第 20 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L29) · [21](广西壮族自治区实施《中华人民共和国人民防空法》办法.lean#L11) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 23 条 · 所引规范类别与依据范围](条文补录32003.lean#L24) · [第 24 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L9) · [第 25 条 · 制度或文件的指定形成与实施阶段](条文补录32015.lean#L9) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 27 条 · 制度或文件的指定形成与实施阶段](条文补录32015.lean#L26) · [第 28 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 29 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [30](广西壮族自治区实施《中华人民共和国人民防空法》办法.lean#L30) · [第 31 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L50) · [第 32 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 33 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L65) · [第 34 条 · 县级以上地方机关的种类和层级](条文补录32010.lean#L27) · [第 35 条 · 指定主体实际经办的核对](条文补录14080.lean#L384) · [第 36 条 · 县级以上地方机关的种类和层级](条文补录32010.lean#L45) · [第 37 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L177) · [第 38 条 · 同级机关与参照层级的匹配](条文补录32011.lean#L9) · [第 39 条 · 县级以上地方机关的种类和层级](条文补录32010.lean#L63) · [第 40 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 41 条 · 明示不符合或违反情形的依据核验](条文补录32005.lean#L9) · [第 42 条 · 明示责任条件和处理类别](条文补录32301.lean#L8) · [第 43 条 · 所引规范类别与依据范围](条文补录32003.lean#L39) · [第 44 条 · 何时开始施行](条文补录14201.lean#L887) |
| [广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e) | 30 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L911) · [第 2 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [第 3 条 · 列举事项的分项归属](条文补录14048.lean#L1168) · [第 4 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L607) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1235) · [第 6 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L282) · [第 7 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1252) · [第 8 条 · 适用语境与履行义务](条文补录14132.lean#L1524) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L910) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L300) · [第 11 条 · 指定事件之后的办理记录](条文补录14052.lean#L490) · [12](广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 13 条 · 活动期间的办理记录](条文补录14052.lean#L506) · [14](广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L36) · [第 15 条 · 指定事件之后的办理记录](条文补录14052.lean#L522) · [第 16 条 · 完整前件与应办分支](条文补录14027.lean#L1558) · [第 17 条 · 同句分段核对义务与义务](条文补录14104.lean#L1524) · [第 18 条 · 明列事项的承办核对](条文补录14060.lean#L97) · [第 19 条 · 适用语境与选择办理](条文补录14132.lean#L1541) · [第 20 条 · 适用语境与禁止行为](条文补录14132.lean#L1558) · [第 21 条 · 主语或事项与履行记录](条文补录14045.lean#L573) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L928) · [第 23 条 · 本级或同级预算列入核对](条文补录14017.lean#L43) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L946) · [第 25 条 · 适用语境与履行义务](条文补录14132.lean#L1575) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L964) · [第 27 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1542) · [第 28 条 · 并列主体的行为义务](条文补录14116.lean#L146) · [第 29 条 · 转引依据与办理记录](条文补录14069.lean#L1066) · [第 30 条 · 何时开始施行](条文补录14201.lean#L901) |
| [广西壮族自治区实施《中华人民共和国公路法》办法](原文/广西壮族自治区实施《中华人民共和国公路法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 机构身份与职责记录](条文补录14092.lean#L982) · [第 3 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L318) · [第 4 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1560) · [第 5 条 · 适用语境与履行义务](条文补录14132.lean#L1592) · [第 6 条 · 机构身份与应办事项记录](条文补录14092.lean#L1000) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L1018) · [第 8 条 · 指定主体实际经办的核对](条文补录14080.lean#L401) · [第 9 条 · 完整前件与应办分支](条文补录14027.lean#L1575) · [第 10 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L624) · [第 11 条 · 计量要求的包含式下限](条文补录14075.lean#L53) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L641) · [第 13 条 · 适用语境与履行义务](条文补录14132.lean#L1609) · [第 14 条 · 转引依据与办理记录](条文补录14069.lean#L1082) · [第 15 条 · 办理场合下的义务记录](条文补录14051.lean#L81) · [第 16 条 · 直接禁止行为](条文补录14128.lean#L78) · [第 17 条 · 直接禁止行为](条文补录14128.lean#L91) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 19 条 · 按项核对办理要求](条文补录14061.lean#L471) · [第 20 条 · 按项核对办理规定](条文补录14061.lean#L488) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [24](广西壮族自治区实施《中华人民共和国公路法》办法.lean#L11) · [第 25 条 · 完整前件与应办分支](条文补录14027.lean#L1592) · [第 26 条 · 完整前件与应办分支](条文补录14027.lean#L1609) · [第 27 条 · 主语或事项与履行记录](条文补录14045.lean#L591) · [第 28 条 · 适用语境与履行义务](条文补录14132.lean#L1626) · [29](广西壮族自治区实施《中华人民共和国公路法》办法.lean#L28) · [第 30 条 · 适用语境与履行义务](条文补录14132.lean#L1643) · [第 31 条 · 处分对象与直接责任核对](条文补录14039.lean#L203) · [第 32 条 · 责令事项及前提核对](条文补录14031.lean#L1667) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 36 条 · 责令事项及前提核对](条文补录14031.lean#L1685) · [第 37 条 · 道路两侧用地一般宽度](条文补录39101.lean#L6) · [第 38 条 · 何时开始施行](条文补录14201.lean#L918) |
| [广西壮族自治区实施《中华人民共和国农业技术推广法》办法](原文/广西壮族自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L929) · [第 2 条 · 适用对象与法定事项的地方条文列举](条文补录44401.lean#L41) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 同版术语与属类核对](条文补录14145.lean#L29) · [第 5 条 · 指定主体实际经办的核对](条文补录14080.lean#L418) · [第 6 条 · 两项措施逐项核对](条文补录14110.lean#L772) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [8](广西壮族自治区实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L1036) · [第 10 条 · 机构身份与应办事项记录](条文补录14092.lean#L1054) · [第 11 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L227) · [第 12 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1578) · [第 13 条 · 两项措施逐项核对](条文补录14110.lean#L791) · [第 14 条 · 触发事实下的可选路径记录](条文补录14051.lean#L98) · [第 15 条 · 明示途径核对](条文补录14015.lean#L64) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L1072) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L1090) · [第 18 条 · 机构身份与应办事项记录](条文补录14092.lean#L1108) · [第 19 条 · 转引依据与办理记录](条文补录14069.lean#L1098) · [第 20 条 · 适用语境与履行义务](条文补录14132.lean#L1660) · [第 21 条 · 行为限制对象与共同例外](条文补录27201.lean#L114) · [22](广西壮族自治区实施《中华人民共和国农业技术推广法》办法.lean#L40) · [第 23 条 · 责令事项及前提核对](条文补录14031.lean#L1703) · [第 24 条 · 同版引款前件](条文补录14022.lean#L120) · [第 25 条 · 处分对象及认定核对](条文补录14031.lean#L1721) · [第 26 条 · 何时开始施行](条文补录14201.lean#L932) |
| [广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法](原文/广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L947) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L123) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L228) · [第 4 条 · 同句分段核对义务与禁止](条文补录14104.lean#L1596) · [第 5 条 · 同句分段核对义务与义务](条文补录14104.lean#L1614) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L1677) · [第 7 条 · 按项核对可选方式](条文补录14061.lean#L505) · [第 8 条 · 同一记录可选事项核对](条文补录14007.lean#L139) · [第 9 条 · 列举事项的分项归属](条文补录14048.lean#L1185) · [第 10 条 · 可选行为中的两个分支](条文补录14103.lean#L120) · [第 11 条 · 按项核对政策支持](条文补录14061.lean#L522) · [第 12 条 · 台胞投资企业经营自主权](条文补录38302.lean#L7) · [第 13 条 · 可选行为中的两个分支](条文补录14103.lean#L138) · [第 14 条 · 限定方式与选择办理](条文补录14132.lean#L1694) · [第 15 条 · 条件与规范方向核对](条文补录14050.lean#L56) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14104.lean#L1632) · [第 17 条 · 限定方式与选择办理](条文补录14133.lean#L11) · [第 18 条 · 适用语境与履行义务](条文补录14133.lean#L28) · [第 19 条 · 同句分段核对可选行为与可选行为](条文补录14104.lean#L1650) · [第 20 条 · 完整前件与可选分支](条文补录14027.lean#L1626) · [21](广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11) · [第 22 条 · 完整前件与应办分支](条文补录14027.lean#L1643) · [23](广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法.lean#L32) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 25 条 · 按项核对可选方式](条文补录14061.lean#L539) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L1126) · [第 27 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L299) · [第 28 条 · 指定主体实际经办的核对](条文补录14080.lean#L435) · [第 29 条 · 何时开始施行](条文补录14201.lean#L946) |
| [广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法](原文/广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65) | 22 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L965) · [第 2 条 · 转引依据与办理记录](条文补录14069.lean#L1114) · [第 3 条 · 机构身份与应办事项记录](条文补录14092.lean#L1144) · [第 4 条 · 机构身份与职责记录](条文补录14092.lean#L1162) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L1180) · [第 6 条 · 适用语境与选择办理](条文补录14133.lean#L45) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L1198) · [第 8 条 · 适用语境与履行义务](条文补录14133.lean#L62) · [第 9 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L194) · [10](广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 12 条 · 分工和事项分别核对](条文补录14042.lean#L70) · [第 13 条 · 按项核对办理要求](条文补录14061.lean#L556) · [第 14 条 · 完整前件与应办分支](条文补录14027.lean#L1660) · [15](广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法.lean#L36) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 17 条 · 适用语境与履行义务](条文补录14133.lean#L79) · [第 18 条 · 转引依据与办理记录](条文补录14069.lean#L1130) · [第 19 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L336) · [第 20 条 · 处分对象及认定核对](条文补录14031.lean#L1739) · [第 21 条 · 完整引文语境下的选择办理](条文补录17801.lean#L245) · [第 22 条 · 何时开始施行](条文补录14201.lean#L963) |
| [广西壮族自治区实施《中华人民共和国城乡规划法》办法](原文/广西壮族自治区实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166) | 67 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L983) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L246) · [第 3 条 · 同句分段核对义务与义务](条文补录14104.lean#L1668) · [第 4 条 · 机构身份与应办事项记录](条文补录14092.lean#L1216) · [第 5 条 · 适用语境与履行义务](条文补录14133.lean#L96) · [第 6 条 · 机构身份与应办事项记录](条文补录14092.lean#L1234) · [第 7 条 · 完整前件与应办分支](条文补录14027.lean#L1677) · [第 8 条 · 指定事件之后的办理记录](条文补录14052.lean#L538) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L113) · [第 10 条 · 指定事件之前的办理记录](条文补录14052.lean#L554) · [第 11 条 · 适用语境与履行义务](条文补录14133.lean#L130) · [第 12 条 · 送交审议或审核与办理记录](条文补录14126.lean#L47) · [第 13 条 · 指定主体实际经办的核对](条文补录14080.lean#L452) · [第 14 条 · 明列经办方与办理记录](条文补录14002.lean#L207) · [第 15 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L354) · [第 16 条 · 条件与行为同案核对](条文补录14085.lean#L86) · [第 17 条 · 列举禁令的行为命中](条文补录14048.lean#L1202) · [第 18 条 · 完整前件与应办分支](条文补录14027.lean#L1694) · [第 19 条 · 适用语境与履行义务](条文补录14133.lean#L147) · [第 20 条 · 适用语境与履行义务](条文补录14133.lean#L164) · [第 21 条 · 完整前件与禁止分支](条文补录14028.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1269) · [第 23 条 · 义务和义务分句分别核对](条文补录14144.lean#L460) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L372) · [25](广西壮族自治区实施《中华人民共和国城乡规划法》办法.lean#L11) · [第 26 条 · 指定主体实际经办的核对](条文补录14080.lean#L469) · [第 27 条 · 按项核对办理规定](条文补录14061.lean#L573) · [第 28 条 · 按项核对办理规定](条文补录14061.lean#L590) · [第 29 条 · 逐项要求的履行记录](条文补录14048.lean#L1219) · [第 30 条 · 计量要求的包含式上限](条文补录14075.lean#L67) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L390) · [第 32 条 · 逐项要求的履行记录](条文补录14048.lean#L1236) · [第 33 条 · 计量要求的包含式上限](条文补录14075.lean#L81) · [第 34 条 · 适用语境与履行义务](条文补录14133.lean#L181) · [第 35 条 · 指定事件之后的办理记录](条文补录14052.lean#L570) · [第 36 条 · 明示办理依据和办理记录](条文补录14014.lean#L233) · [第 37 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L408) · [第 38 条 · 完整前件与应办分支](条文补录14028.lean#L28) · [第 39 条 · 逐项要求的履行记录](条文补录14048.lean#L1253) · [第 40 条 · 转引依据与办理记录](条文补录14069.lean#L1146) · [第 41 条 · 按项核对可选方式](条文补录14061.lean#L607) · [第 42 条 · 完整前件与应办分支](条文补录14028.lean#L45) · [第 43 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L426) · [44](广西壮族自治区实施《中华人民共和国城乡规划法》办法.lean#L38) · [第 45 条 · 机构身份与禁止事项记录](条文补录14092.lean#L1252) · [第 46 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L444) · [第 47 条 · 同句分段核对义务与义务](条文补录14104.lean#L1686) · [第 48 条 · 同句分段核对义务与义务](条文补录14104.lean#L1704) · [第 49 条 · 机构身份与应办事项记录](条文补录14092.lean#L1270) · [第 50 条 · 同句分段核对义务与义务](条文补录14104.lean#L1722) · [第 51 条 · 同句分段核对义务与义务](条文补录14104.lean#L1740) · [第 52 条 · 机构身份与应办事项记录](条文补录14092.lean#L1288) · [第 53 条 · 责令事项及前提核对](条文补录14031.lean#L1757) · [第 54 条 · 责令事项及前提核对](条文补录14031.lean#L1775) · [第 55 条 · 适用语境与履行义务](条文补录14133.lean#L198) · [第 56 条 · 按项核对办理要求](条文补录14061.lean#L624) · [第 57 条 · 处分对象与直接责任核对](条文补录14039.lean#L219) · [第 58 条 · 责令事项及前提核对](条文补录14031.lean#L1793) · [第 59 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 60 条 · 指定主体实际经办的核对](条文补录14080.lean#L486) · [第 61 条 · 责令事项及前提核对](条文补录14032.lean#L11) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 63 条 · 同版引条前件](条文补录14022.lean#L138) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 65 条 · 限定方式与履行义务](条文补录14133.lean#L215) · [第 66 条 · 处罚条件及认定核对](条文补录14032.lean#L29) · [第 67 条 · 何时开始施行](条文补录14201.lean#L977) |
| [广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 指定主体实际经办的核对](条文补录14080.lean#L503) · [第 3 条 · 机构身份与职责记录](条文补录14092.lean#L1306) · [第 4 条 · 指定主体实际经办的核对](条文补录14080.lean#L520) · [第 5 条 · 适用语境与禁止行为](条文补录14133.lean#L232) · [第 6 条 · 完整引文语境下的选择办理](条文补录17801.lean#L263) · [第 7 条 · 明列经办方与办理记录](条文补录14002.lean#L222) · [第 8 条 · 指定主体实际经办的核对](条文补录14080.lean#L537) · [9](广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录14080.lean#L554) · [11](广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L26) · [第 12 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L1758) · [第 13 条 · 可选行为记录](条文补录14102.lean#L335) · [第 14 条 · 同句分段核对义务与可选行为](条文补录14104.lean#L1776) · [第 15 条 · 同句分段核对义务与义务](条文补录14104.lean#L1794) · [第 16 条 · 列举事项的分项归属](条文补录14048.lean#L1270) · [第 17 条 · 适用语境与履行义务](条文补录14133.lean#L249) · [第 18 条 · 适用语境与选择办理](条文补录14133.lean#L266) · [第 19 条 · 可选行为记录](条文补录14102.lean#L354) · [第 20 条 · 主语或事项与履行记录](条文补录14045.lean#L609) · [第 21 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L12) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1286) · [第 23 条 · 限定方式与履行义务](条文补录14133.lean#L283) · [第 24 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1303) · [第 25 条 · 指定主体实际经办的核对](条文补录14080.lean#L571) · [第 26 条 · 指定主体实际经办的核对](条文补录14080.lean#L588) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L1324) · [第 28 条 · 办理场合下的义务记录](条文补录14051.lean#L115) · [第 29 条 · 正向行为及其限定核对](条文补录14119.lean#L348) · [第 30 条 · 责令事项及前提核对](条文补录14032.lean#L47) · [第 31 条 · 完整前件与适用依据分支](条文补录14028.lean#L62) · [第 32 条 · 何时开始施行](条文补录14201.lean#L991) |
| [广西壮族自治区实施《中华人民共和国妇女权益保障法》办法](原文/广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061) | 46 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 3 条 · 机构身份与应办事项记录](条文补录14092.lean#L1342) · [第 4 条 · 适用语境与履行义务](条文补录14133.lean#L300) · [第 5 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1287) · [第 6 条 · 机构身份与应办事项记录](条文补录14092.lean#L1360) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L1378) · [第 8 条 · 并列分句核对权利与禁止](条文补录16501.lean#L48) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L317) · [第 10 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [11](广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14133.lean#L334) · [第 13 条 · 适用语境与履行义务](条文补录14133.lean#L351) · [第 14 条 · 机构身份与应办事项记录](条文补录14092.lean#L1396) · [第 15 条 · 机构身份与应办事项记录](条文补录14092.lean#L1414) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 17 条 · 适用语境与禁止行为](条文补录14133.lean#L368) · [第 18 条 · 适用语境与履行义务](条文补录14133.lean#L385) · [第 19 条 · 同句分段核对义务与禁止](条文补录14105.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L1432) · [第 21 条 · 机构身份与应办事项记录](条文补录14092.lean#L1450) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L1468) · [第 23 条 · 正向行为及其限定核对](条文补录14119.lean#L364) · [第 24 条 · 前件合读与禁止行为](条文补录15302.lean#L587) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L1486) · [第 26 条 · 限定方式与履行义务](条文补录14133.lean#L402) · [第 27 条 · 适用语境与禁止行为](条文补录14133.lean#L419) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L640) · [第 29 条 · 直接禁止行为](条文补录14839.lean#L26) · [第 30 条 · 机构身份与应办事项记录](条文补录14092.lean#L1504) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 32 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L193) · [第 33 条 · 适用语境与履行义务](条文补录14133.lean#L436) · [第 34 条 · 明示途径核对](条文补录14015.lean#L77) · [第 35 条 · 明示同意或批准门槛核对](条文补录14082.lean#L10) · [36](广西壮族自治区实施《中华人民共和国妇女权益保障法》办法.lean#L27) · [第 37 条 · 禁令和禁令分句分别核对](条文补录14144.lean#L476) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L65) · [第 39 条 · 明示承办与办理环节](条文补录14012.lean#L74) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 41 条 · 处分对象及认定核对](条文补录14032.lean#L83) · [第 42 条 · 责令改正事项核对](条文补录14035.lean#L101) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 44 条 · 刑事责任分支](条文补录14127.lean#L156) · [第 45 条 · 同句分段核对义务与义务](条文补录14105.lean#L48) · [第 46 条 · 何时开始施行](条文补录14201.lean#L1008) |
| [广西壮族自治区实施《中华人民共和国工会法》办法](原文/广西壮族自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff) | 38 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L1001) · [第 2 条 · 禁令和禁令分句分别核对](条文补录14144.lean#L492) · [第 3 条 · 机构身份与应办事项记录](条文补录14092.lean#L1522) · [第 4 条 · 可选行为记录](条文补录14102.lean#L373) · [第 5 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L462) · [第 6 条 · 适用语境与禁止行为](条文补录14133.lean#L453) · [第 7 条 · 前件和对应事项之期间办理](条文补录19501.lean#L260) · [8](广西壮族自治区实施《中华人民共和国工会法》办法.lean#L11) · [第 9 条 · 参照依据与可比性记录](条文补录14069.lean#L1162) · [第 10 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L480) · [第 11 条 · 机构身份与应办事项记录](条文补录14092.lean#L1540) · [第 12 条 · 机构身份与可选事项记录](条文补录14092.lean#L1558) · [13](广西壮族自治区实施《中华人民共和国工会法》办法.lean#L35) · [第 14 条 · 机构身份与可选事项记录](条文补录14092.lean#L1576) · [第 15 条 · 机构身份与应办事项记录](条文补录14092.lean#L1594) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 17 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L66) · [第 18 条 · 机构身份与应办事项记录](条文补录14092.lean#L1612) · [第 19 条 · 适用语境与履行义务](条文补录14133.lean#L470) · [第 20 条 · 同句分段核对可选行为与义务](条文补录14105.lean#L66) · [第 21 条 · 机构身份与应办事项记录](条文补录14092.lean#L1630) · [第 22 条 · 适用语境与履行义务](条文补录14133.lean#L487) · [第 23 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1320) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L1648) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L1666) · [第 26 条 · 前件和对应事项之事后办理](条文补录19501.lean#L278) · [第 27 条 · 同句分段核对权利与义务](条文补录14105.lean#L84) · [第 28 条 · 明示办理依据和办理记录](条文补录14014.lean#L250) · [第 29 条 · 机构身份与权利行使记录](条文补录14092.lean#L1684) · [第 30 条 · 适用语境与禁止行为](条文补录14133.lean#L504) · [第 31 条 · 完整前件与应办分支](条文补录14028.lean#L79) · [第 32 条 · 适用语境与履行义务](条文补录14133.lean#L521) · [第 33 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L102) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L1178) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 36 条 · 择一事由和适用性核对](条文补录14084.lean#L47) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [第 38 条 · 何时开始施行](条文补录14201.lean#L1022) |
| [广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a) | 18 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 机构身份与应办事项记录](条文补录14092.lean#L1702) · [3](广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录14045.lean#L627) · [第 5 条 · 义务履行逐份记录核对](条文补录14123.lean#L156) · [6](广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L31) · [第 7 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L498) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L516) · [第 9 条 · 同句分段核对义务与禁止](条文补录14105.lean#L120) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L538) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L1194) · [第 12 条 · 适用语境与履行义务](条文补录14133.lean#L555) · [第 13 条 · 适用语境与履行义务](条文补录14133.lean#L572) · [第 14 条 · 禁令和禁令分句分别核对](条文补录15009.lean#L12) · [第 15 条 · 权利和选项分句分别核对](条文补录14144.lean#L508) · [第 16 条 · 刑事责任分支](条文补录14127.lean#L169) · [第 17 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L534) · [第 18 条 · 何时开始施行](条文补录14201.lean#L1036) |
| [广西壮族自治区实施《中华人民共和国招标投标法》办法](原文/广西壮族自治区实施《中华人民共和国招标投标法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1019) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L311) · [第 3 条 · 可选行为记录](条文补录14102.lean#L392) · [第 4 条 · 机构身份与职责记录](条文补录14092.lean#L1720) · [第 5 条 · 转引依据与办理记录](条文补录14069.lean#L1210) · [第 6 条 · 按项核对办理要求](条文补录14061.lean#L641) · [第 7 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L1738) · [第 9 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L675) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [11](广西壮族自治区实施《中华人民共和国招标投标法》办法.lean#L11) · [第 12 条 · 完整前件与适用依据分支](条文补录14028.lean#L96) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 14 条 · 适用语境与履行义务](条文补录14133.lean#L589) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L606) · [第 16 条 · 禁令中的两个并列分支](条文补录14103.lean#L156) · [第 17 条 · 完整前件与适用依据分支](条文补录14028.lean#L113) · [18](广西壮族自治区实施《中华人民共和国招标投标法》办法.lean#L37) · [第 19 条 · 适用语境与履行义务](条文补录14133.lean#L623) · [第 20 条 · 直接禁止行为](条文补录14128.lean#L104) · [第 21 条 · 列举禁令的行为命中](条文补录14048.lean#L1304) · [第 22 条 · 分项程序中的适用步骤记录](条文补录14048.lean#L1321) · [第 23 条 · 适用语境与履行义务](条文补录14133.lean#L640) · [第 24 条 · 指定主体实际经办的核对](条文补录14080.lean#L605) · [第 25 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L692) · [第 26 条 · 分项程序中的适用步骤记录](条文补录14048.lean#L1338) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L1756) · [第 28 条 · 限定方式与履行义务](条文补录14133.lean#L657) · [第 29 条 · 适用语境与履行义务](条文补录14133.lean#L674) · [第 30 条 · 责令事项及前提核对](条文补录14032.lean#L101) · [第 31 条 · 适用语境与禁止行为](条文补录14133.lean#L691) · [第 32 条 · 义务和禁令分句分别核对](条文补录14144.lean#L524) · [第 33 条 · 列举禁令的行为命中](条文补录14048.lean#L1355) · [第 34 条 · 工作措施与目标分列核对](条文补录14110.lean#L810) · [第 35 条 · 指定主体实际经办的核对](条文补录14080.lean#L622) · [第 36 条 · 明示承办与办理环节](条文补录14012.lean#L90) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L119) · [第 39 条 · 另有规定援引核对](条文补录14055.lean#L71) · [第 40 条 · 何时开始施行](条文补录14201.lean#L1050) |
| [广西壮族自治区实施《中华人民共和国教师法》办法](原文/广西壮族自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1037) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L326) · [第 3 条 · 适用语境与履行义务](条文补录14133.lean#L708) · [第 4 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L1774) · [第 6 条 · 指定主体实际经办的核对](条文补录14080.lean#L639) · [第 7 条 · 适用语境与履行义务](条文补录14133.lean#L725) · [8](广西壮族自治区实施《中华人民共和国教师法》办法.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录14119.lean#L380) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L742) · [第 11 条 · 列举事项的分项归属](条文补录14048.lean#L1372) · [第 12 条 · 机构身份与职责记录](条文补录14092.lean#L1792) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L1226) · [第 14 条 · 办事时间与组织方式的限定](条文补录36401.lean#L67) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 18 条 · 适用语境与履行义务](条文补录14133.lean#L759) · [第 19 条 · 同一记录办理事项核对](条文补录14007.lean#L155) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L10) · [22](广西壮族自治区实施《中华人民共和国教师法》办法.lean#L29) · [第 23 条 · 机构身份与应办事项记录](条文补录14093.lean#L28) · [第 24 条 · 机构身份与应办事项记录](条文补录14093.lean#L46) · [第 25 条 · 转引依据与办理记录](条文补录14069.lean#L1242) · [第 26 条 · 适用语境与禁止行为](条文补录14133.lean#L776) · [第 27 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 28 条 · 直接禁止行为](条文补录14128.lean#L117) · [第 29 条 · 机构身份与应办事项记录](条文补录14093.lean#L64) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L665) · [第 31 条 · 机构身份与可选事项记录](条文补录14093.lean#L82) · [第 32 条 · 两类引用要求核对](条文补录14021.lean#L12) · [第 33 条 · 两项措施逐项核对](条文补录14110.lean#L829) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 35 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L709) · [第 36 条 · 何时开始施行](条文补录14201.lean#L1064) |
| [广西壮族自治区实施《中华人民共和国未成年人保护法》办法](原文/广西壮族自治区实施《中华人民共和国未成年人保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1055) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L264) · [第 3 条 · 指定主体实际经办的核对](条文补录14080.lean#L656) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1337) · [第 5 条 · 列举前两项归类核对](条文补录14056.lean#L45) · [第 6 条 · 层级履行核对](条文补录14057.lean#L13) · [第 7 条 · 并列主体的行为义务](条文补录14116.lean#L161) · [第 8 条 · 义务限定核对·所涉对象](条文补录14118.lean#L138) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L793) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L810) · [第 11 条 · 机构身份与应办事项记录](条文补录14093.lean#L100) · [12](广西壮族自治区实施《中华人民共和国未成年人保护法》办法.lean#L11) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 14 条 · 适用语境与履行义务](条文补录14133.lean#L827) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L371) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L138) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1354) · [第 18 条 · 适用语境与行使权利](条文补录14133.lean#L844) · [第 19 条 · 适用语境与履行义务](条文补录14133.lean#L861) · [第 20 条 · 列举禁令的行为命中](条文补录14048.lean#L1389) · [第 21 条 · 并列时效核对](条文补录14064.lean#L40) · [第 22 条 · 建立与健全事项](条文补录14076.lean#L38) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L657) · [第 24 条 · 适用语境与履行义务](条文补录14133.lean#L878) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 26 条 · 正向行为及其限定核对](条文补录14119.lean#L396) · [第 27 条 · 工作措施与目标分列核对](条文补录14110.lean#L848) · [第 28 条 · 适用语境与履行义务](条文补录14133.lean#L895) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 30 条 · 适用语境与履行义务](条文补录14133.lean#L912) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 33 条 · 指定主体实际经办的核对](条文补录14080.lean#L673) · [第 34 条 · 机构身份与应办事项记录](条文补录14093.lean#L118) · [第 35 条 · 机构身份与可选事项记录](条文补录14093.lean#L136) · [第 36 条 · 同句分段核对义务与禁止](条文补录14105.lean#L156) · [第 37 条 · 并列主体的禁止行为](条文补录14116.lean#L176) · [第 38 条 · 条件与规范方向核对](条文补录14050.lean#L71) · [第 39 条 · 同句分段核对义务与禁止](条文补录14105.lean#L174) · [第 40 条 · 并列主体的禁止行为](条文补录14116.lean#L191) · [第 41 条 · 机构身份与应办事项记录](条文补录14093.lean#L154) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 43 条 · 可选行为及其限定核对](条文补录14834.lean#L12) · [第 44 条 · 适用语境与履行义务](条文补录14133.lean#L929) · [第 45 条 · 适用语境与履行义务](条文补录14133.lean#L946) · [第 46 条 · 机构身份与应办事项记录](条文补录14093.lean#L172) · [第 47 条 · 机构身份与应办事项记录](条文补录14093.lean#L190) · [48](广西壮族自治区实施《中华人民共和国未成年人保护法》办法.lean#L36) · [第 49 条 · 明示主体的整句履行义务](条文补录14901.lean#L674) · [第 50 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 51 条 · 适用语境与履行义务](条文补录14133.lean#L963) · [第 52 条 · 处理依据转引核对](条文补录14032.lean#L137) · [第 53 条 · 刑事责任分支](条文补录14127.lean#L182) · [第 54 条 · 程度条件与前段情形分开核对](条文补录14026.lean#L552) · [第 55 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L335) · [第 56 条 · 责令事项及前提核对](条文补录14032.lean#L155) · [第 57 条 · 何时开始施行](条文补录14201.lean#L1078) |
| [广西壮族自治区实施《中华人民共和国村民委员会组织法》办法](原文/广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f) | 39 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 指定主体实际经办的核对](条文补录14080.lean#L690) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 5 条 · 指定主体实际经办的核对](条文补录14080.lean#L707) · [第 6 条 · 完整前件与应办分支](条文补录14028.lean#L130) · [第 7 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L45) · [第 8 条 · 适用语境与履行义务](条文补录14133.lean#L980) · [第 9 条 · 指定主体实际经办的核对](条文补录14080.lean#L724) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L997) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 12 条 · 并列主体的禁止行为](条文补录14116.lean#L206) · [第 13 条 · 限定方式与履行义务](条文补录14133.lean#L1014) · [第 14 条 · 指定主体实际经办的核对](条文补录14080.lean#L741) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 16 条 · 同句分段核对可选行为与义务](条文补录14105.lean#L192) · [第 17 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L210) · [第 18 条 · 完整前件与适用依据分支](条文补录14028.lean#L147) · [第 19 条 · 机构身份与可选事项记录](条文补录14093.lean#L208) · [第 20 条 · 主语或事项与履行记录](条文补录14045.lean#L645) · [第 21 条 · 适用语境与禁止行为](条文补录14133.lean#L1031) · [22](广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 23 条 · 适用语境与履行义务](条文补录14133.lean#L1048) · [第 24 条 · 适用语境与履行义务](条文补录14133.lean#L1065) · [25](广西壮族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 27 条 · 机构身份与应办事项记录](条文补录14093.lean#L226) · [第 28 条 · 机构身份与应办事项记录](条文补录14093.lean#L244) · [第 29 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L228) · [第 30 条 · 指定主体实际经办的核对](条文补录14080.lean#L758) · [第 31 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1406) · [第 32 条 · 指定主体实际经办的核对](条文补录14080.lean#L775) · [第 33 条 · 机构身份与应办事项记录](条文补录14093.lean#L262) · [第 34 条 · 完整前件与可选分支](条文补录14028.lean#L164) · [第 35 条 · 刑事责任分支](条文补录14127.lean#L195) · [第 36 条 · 列举行为择一核对](条文补录14010.lean#L123) · [第 37 条 · 适用语境与履行义务](条文补录14133.lean#L1082) · [第 38 条 · 参照依据与可比性记录](条文补录14069.lean#L1258) · [第 39 条 · 何时开始施行](条文补录14201.lean#L1092) |
| [广西壮族自治区实施《中华人民共和国森林法》办法](原文/广西壮族自治区实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d) | 43 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 明示的遵守事项与依据](条文补录25501.lean#L57) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 4 条 · 制度运行与推行核对](条文补录14071.lean#L116) · [第 5 条 · 机构身份与职责记录](条文补录14093.lean#L280) · [第 6 条 · 转引依据与办理记录](条文补录14069.lean#L1274) · [第 7 条 · 机构身份与应办事项记录](条文补录14093.lean#L298) · [第 8 条 · 机构身份与应办事项记录](条文补录14093.lean#L316) · [9](广西壮族自治区实施《中华人民共和国森林法》办法.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L1099) · [第 11 条 · 条件与行为同案核对](条文补录14085.lean#L101) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 13 条 · 触发事实下的义务记录](条文补录14051.lean#L132) · [第 14 条 · 明列经办方与办理记录](条文补录14002.lean#L237) · [第 15 条 · 机构身份与应办事项记录](条文补录14093.lean#L334) · [第 16 条 · 适用语境与履行义务](条文补录14133.lean#L1116) · [第 17 条 · 禁止行为与对象同案核对](条文补录14119.lean#L412) · [第 18 条 · 指定主体实际经办的核对](条文补录14080.lean#L792) · [第 19 条 · 完整前件与禁止分支](条文补录14028.lean#L181) · [第 20 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L352) · [第 22 条 · 机构身份与应办事项记录](条文补录14093.lean#L370) · [第 23 条 · 明列经办方与办理记录](条文补录14002.lean#L252) · [第 24 条 · 工作措施与目标分列核对](条文补录14110.lean#L867) · [第 25 条 · 同句分段核对义务与义务](条文补录14105.lean#L246) · [第 26 条 · 指定主体实际经办的核对](条文补录14080.lean#L809) · [27](广西壮族自治区实施《中华人民共和国森林法》办法.lean#L33) · [第 28 条 · 主语或事项与履行记录](条文补录14045.lean#L663) · [第 29 条 · 转引依据与办理记录](条文补录14069.lean#L1290) · [第 30 条 · 适用语境与选择办理](条文补录14133.lean#L1133) · [第 31 条 · 机构身份与应办事项记录](条文补录14093.lean#L388) · [第 32 条 · 机构身份与应办事项记录](条文补录14093.lean#L406) · [第 33 条 · 并列主体的禁止行为](条文补录14116.lean#L221) · [第 34 条 · 主语或事项与履行记录](条文补录14045.lean#L681) · [第 35 条 · 完整前件与禁止分支](条文补录14028.lean#L198) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 38 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L570) · [第 39 条 · 明列前提下的赔偿和致损归属核对](条文补录17101.lean#L65) · [第 40 条 · 处理依据转引核对](条文补录14032.lean#L173) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [第 42 条 · 明示承办与办理环节](条文补录14012.lean#L106) · [第 43 条 · 何时开始施行](条文补录14201.lean#L1106) |
| [广西壮族自治区实施《中华人民共和国残疾人保障法》办法](原文/广西壮族自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf) | 42 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [第 2 条 · 机构身份与应办事项记录](条文补录14093.lean#L424) · [第 3 条 · 机构身份与职责记录](条文补录14093.lean#L442) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 5 条 · 机构身份与应办事项记录](条文补录14093.lean#L460) · [第 6 条 · 适用语境与履行义务](条文补录14133.lean#L1150) · [第 7 条 · 机构身份与应办事项记录](条文补录14093.lean#L478) · [第 8 条 · 适用语境与履行义务](条文补录14133.lean#L1167) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L767) · [第 11 条 · 义务履行逐份记录核对](条文补录14123.lean#L174) · [第 12 条 · 机构身份与禁止事项记录](条文补录14093.lean#L496) · [第 13 条 · 正向行为及其限定核对](条文补录14119.lean#L428) · [第 14 条 · 机构身份与应办事项记录](条文补录14093.lean#L514) · [第 15 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L264) · [第 16 条 · 机构身份与应办事项记录](条文补录14093.lean#L532) · [第 17 条 · 转引依据与办理记录](条文补录14069.lean#L1306) · [第 18 条 · 机构身份与应办事项记录](条文补录14093.lean#L550) · [第 19 条 · 机构身份与应办事项记录](条文补录14093.lean#L568) · [20](广西壮族自治区实施《中华人民共和国残疾人保障法》办法.lean#L11) · [第 21 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L282) · [第 22 条 · 机构身份与应办事项记录](条文补录14093.lean#L586) · [第 23 条 · 同句分段核对义务与义务](条文补录14105.lean#L300) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L588) · [第 25 条 · 机构身份与应办事项记录](条文补录14093.lean#L604) · [第 26 条 · 适用语境与履行义务](条文补录14133.lean#L1184) · [27](广西壮族自治区实施《中华人民共和国残疾人保障法》办法.lean#L32) · [第 28 条 · 工作措施与目标分列核对](条文补录14110.lean#L886) · [第 29 条 · 指定主体实际经办的核对](条文补录14080.lean#L826) · [第 30 条 · 完整前件与应办分支](条文补录14028.lean#L215) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 32 条 · 机构身份与应办事项记录](条文补录14093.lean#L622) · [第 33 条 · 完整前件与应办分支](条文补录14028.lean#L232) · [第 34 条 · 机构身份与应办事项记录](条文补录14093.lean#L640) · [第 35 条 · 并列主体的禁止行为](条文补录14116.lean#L236) · [第 36 条 · 义务中的两项关联记录](条文补录14065.lean#L29) · [第 37 条 · 责令事项及前提核对](条文补录14032.lean#L191) · [第 38 条 · 处理依据转引核对](条文补录14032.lean#L209) · [第 39 条 · 处分对象与直接责任核对](条文补录14039.lean#L235) · [第 40 条 · 程度条件与前段情形分开核对](条文补录14026.lean#L606) · [第 41 条 · 处分对象与直接责任核对](条文补录14039.lean#L251) · [第 42 条 · 何时开始施行](条文补录14201.lean#L1120) |
| [广西壮族自治区实施《中华人民共和国水土保持法》办法](原文/广西壮族自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e) | 18 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 机构身份与应办事项记录](条文补录14093.lean#L658) · [第 3 条 · 机构身份与职责记录](条文补录14093.lean#L676) · [第 4 条 · 同句分段核对义务与义务](条文补录14105.lean#L318) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 7 条 · 完整前件与应办分支](条文补录14028.lean#L249) · [第 8 条 · 机构身份与应办事项记录](条文补录14093.lean#L694) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L1201) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L1218) · [11](广西壮族自治区实施《中华人民共和国水土保持法》办法.lean#L11) · [第 12 条 · 转引依据与办理记录](条文补录14069.lean#L1322) · [13](广西壮族自治区实施《中华人民共和国水土保持法》办法.lean#L43) · [第 14 条 · 适用语境与履行义务](条文补录14133.lean#L1235) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L1252) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 17 条 · 处理依据转引核对](条文补录14032.lean#L227) · [第 18 条 · 何时开始施行](条文补录14201.lean#L1134) |
| [广西壮族自治区实施《中华人民共和国水法》办法](原文/广西壮族自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90) | 34 | [第 1 条 · 制定目的与本地前提核对](条文补录14046.lean#L1073) · [第 2 条 · 适用语境与履行义务](条文补录14133.lean#L1269) · [第 3 条 · 并列主体的权利行使](条文补录14116.lean#L251) · [第 4 条 · 指定主体实际经办的核对](条文补录14080.lean#L843) · [第 5 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L282) · [第 6 条 · 会同机构与办理环节](条文补录14062.lean#L11) · [第 7 条 · 报请批准或通过与结果记录](条文补录14126.lean#L64) · [第 8 条 · 适用语境与履行义务](条文补录14133.lean#L1286) · [第 9 条 · 分工和事项分别核对](条文补录14042.lean#L85) · [第 10 条 · 明列事项的承办核对](条文补录14060.lean#L114) · [第 11 条 · 指定主体共同办理的核对](条文补录14080.lean#L860) · [第 12 条 · 适用语境与履行义务](条文补录14133.lean#L1303) · [第 13 条 · 适用语境与选择办理](条文补录14133.lean#L1320) · [第 14 条 · 主语或事项与履行记录](条文补录14045.lean#L699) · [第 15 条 · 机构身份与应办事项记录](条文补录14093.lean#L712) · [第 16 条 · 主语或事项与履行记录](条文补录14045.lean#L717) · [第 17 条 · 报批后单项程序核对](条文补录14804.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14133.lean#L1337) · [第 19 条 · 禁令和义务分句分别核对](条文补录14144.lean#L540) · [第 20 条 · 义务限定核对·依据或标准](条文补录14118.lean#L159) · [第 21 条 · 同句分段核对义务与禁止](条文补录14105.lean#L336) · [第 22 条 · 指定主体实际经办的核对](条文补录14080.lean#L877) · [第 23 条 · 指定事件之后的办理记录](条文补录14052.lean#L586) · [第 24 条 · 指定事件之后的办理记录](条文补录14052.lean#L602) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [26](广西壮族自治区实施《中华人民共和国水法》办法.lean#L11) · [第 27 条 · 转引依据与办理记录](条文补录14069.lean#L1338) · [28](广西壮族自治区实施《中华人民共和国水法》办法.lean#L28) · [第 29 条 · 机构身份与应办事项记录](条文补录14093.lean#L730) · [第 30 条 · 转引依据与办理记录](条文补录14069.lean#L1354) · [第 31 条 · 适用语境与履行义务](条文补录14133.lean#L1354) · [第 32 条 · 列举情形择一核对](条文补录14010.lean#L137) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 34 条 · 何时开始施行](条文补录14201.lean#L1148) |
| [广西壮族自治区实施《中华人民共和国消防法》办法](原文/广西壮族自治区实施《中华人民共和国消防法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e) | 68 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L29) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 6 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L93) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L691) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L810) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L827) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L844) · [第 12 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L861) · [第 14 条 · 明示主体的整句履行义务](条文补录15008.lean#L28) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L708) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 18 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L725) · [第 20 条 · 明示主体的整句选择办理](条文补录14901.lean#L742) · [第 21 条 · 适用语境与禁止行为](条文补录14431.lean#L215) · [第 22 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 23 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 24 条 · 首项核对办理要求](条文补录17501.lean#L243) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L389) · [第 27 条 · 适用语境与履行义务](条文补录14431.lean#L232) · [28](广西壮族自治区实施《中华人民共和国消防法》办法.lean#L11) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 30 条 · 前件合读与禁止行为](条文补录15302.lean#L875) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L759) · [第 33 条 · 首项核对办理要求](条文补录17501.lean#L264) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14813.lean#L12) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 37 条 · 适用语境与履行义务](条文补录14431.lean#L249) · [第 38 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L639) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L965) · [第 41 条 · 主语或事项与履行记录](条文补录14410.lean#L12) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L776) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L793) · [第 44 条 · 前件合读与选择办理](条文补录15302.lean#L983) · [第 45 条 · 明示主体的整句履行义务](条文补录14901.lean#L810) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L827) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L1001) · [第 48 条 · 前件合读与行使权利](条文补录15302.lean#L1019) · [第 49 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [第 50 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 51 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 52 条 · 前件合读与履行义务](条文补录15302.lean#L1073) · [第 53 条 · 公共服务及行政工作列举的职责](条文补录45601.lean#L24) · [第 54 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L683) · [第 55 条 · 明示主体的整句履行义务](条文补录14901.lean#L844) · [第 56 条 · 适用语境与履行义务](条文补录14431.lean#L266) · [第 57 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L113) · [第 58 条 · 明示主体的整句履行义务](条文补录14901.lean#L861) · [第 59 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 60 条 · 前件合读与履行义务](条文补录15302.lean#L1091) · [第 61 条 · 条件与行为同案核对](条文补录14419.lean#L11) · [第 62 条 · 明示主体的整句履行义务](条文补录14901.lean#L878) · [第 63 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 64 条 · 处理依据转引核对](条文补录14408.lean#L47) · [第 65 条 · 首项核对列明范围](条文补录17501.lean#L285) · [66](广西壮族自治区实施《中华人民共和国消防法》办法.lean#L27) · [第 67 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 68 条 · 何时开始施行](条文补录14409.lean#L73) |
| [广西壮族自治区实施《中华人民共和国渔业法》办法](原文/广西壮族自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7) | 48 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L199) · [第 2 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 3 条 · 机构身份与应办事项记录](条文补录14093.lean#L748) · [第 4 条 · 机构身份与职责记录](条文补录14093.lean#L766) · [第 5 条 · 上一级机关与直接上级的匹配](条文补录30401.lean#L63) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L1109) · [第 7 条 · 适用语境与履行义务](条文补录14133.lean#L1371) · [第 8 条 · 机构身份与应办事项记录](条文补录14093.lean#L784) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L1388) · [第 10 条 · 向字限定与同案行为核对](条文补录14018.lean#L86) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L306) · [第 12 条 · 同句分段核对义务与义务](条文补录14105.lean#L354) · [第 13 条 · 机构身份与应办事项记录](条文补录14093.lean#L802) · [第 14 条 · 明列经办方与办理记录](条文补录14002.lean#L267) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L878) · [第 16 条 · 同句分段核对义务与义务](条文补录14105.lean#L372) · [第 17 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [第 19 条 · 机构身份与应办事项记录](条文补录14093.lean#L820) · [第 20 条 · 机构身份与应办事项记录](条文补录14093.lean#L838) · [第 21 条 · 指定主体实际经办的核对](条文补录14080.lean#L894) · [第 22 条 · 并列主体的行为义务](条文补录14116.lean#L266) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L794) · [24](广西壮族自治区实施《中华人民共和国渔业法》办法.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录14133.lean#L1405) · [第 26 条 · 适用语境与履行义务](条文补录14133.lean#L1422) · [第 27 条 · 同句分段核对义务与义务](条文补录14105.lean#L390) · [第 28 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L10) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L266) · [第 30 条 · 完整前件与应办分支](条文补录14028.lean#L266) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1145) · [第 32 条 · 适用语境与履行义务](条文补录14133.lean#L1439) · [第 33 条 · 完整前件与应办分支](条文补录14028.lean#L283) · [第 34 条 · 适用语境与履行义务](条文补录14133.lean#L1456) · [第 35 条 · 同句分段核对禁止与义务](条文补录14105.lean#L408) · [第 36 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L371) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 38 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L389) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L912) · [40](广西壮族自治区实施《中华人民共和国渔业法》办法.lean#L29) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L929) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L283) · [第 43 条 · 责任承担和处理环节的核对](条文补录32302.lean#L8) · [第 44 条 · 责令事项及前提核对](条文补录14032.lean#L245) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L407) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L300) · [第 47 条 · 列举行为择一核对](条文补录14010.lean#L151) · [第 48 条 · 何时开始施行](条文补录14201.lean#L1162) |
| [广西壮族自治区实施《中华人民共和国突发事件应对法》办法](原文/广西壮族自治区实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161) | 54 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L216) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L39) · [第 3 条 · 前件合读与选择办理](条文补录15302.lean#L1163) · [第 4 条 · 明示工作方针与协调关系](条文补录25101.lean#L46) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L895) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L912) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L929) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L946) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 10 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [11](广西壮族自治区实施《中华人民共和国突发事件应对法》办法.lean#L11) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L963) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L980) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L1199) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L997) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1217) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1253) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L1271) · [第 21 条 · 建立与健全事项](条文补录14076.lean#L51) · [第 22 条 · 主语或事项与履行记录](条文补录14045.lean#L735) · [第 23 条 · 多项原则分项复核](条文补录14059.lean#L26) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L1014) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L1031) · [第 26 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L677) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L1048) · [28](广西壮族自治区实施《中华人民共和国突发事件应对法》办法.lean#L36) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 30 条 · 适用语境与履行义务](条文补录14133.lean#L1473) · [第 31 条 · 向字限定与同案行为核对](条文补录14018.lean#L101) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L811) · [第 33 条 · 对字限定与同案行为核对](条文补录14018.lean#L116) · [第 34 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L81) · [第 35 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L79) · [第 36 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L701) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 38 条 · 正向行为及其限定核对](条文补录14119.lean#L444) · [第 39 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L57) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L1307) · [第 41 条 · 明示主体的整句选择办理](条文补录14901.lean#L1065) · [第 42 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L181) · [第 43 条 · 履行时间限定核对](条文补录14006.lean#L58) · [第 44 条 · 转引依据与办理记录](条文补录14069.lean#L1370) · [第 45 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L198) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L1325) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L1082) · [第 48 条 · 前件合读与履行义务](条文补录15302.lean#L1343) · [第 49 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 50 条 · 同一记录办理事项核对](条文补录14007.lean#L171) · [第 51 条 · 适用语境与履行义务](条文补录14133.lean#L1490) · [第 52 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L425) · [第 53 条 · 首项核对列明范围](条文补录17501.lean#L348) · [第 54 条 · 何时开始施行](条文补录14201.lean#L1176) |
| [广西壮族自治区实施《中华人民共和国红十字会法》办法](原文/广西壮族自治区实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1091) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 3 条 · 明列依据与办理记录核对](条文补录14802.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录14076.lean#L64) · [第 5 条 · 适用语境与选择办理](条文补录14133.lean#L1507) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L719) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L1379) · [第 9 条 · 明示主体的整句选择办理](条文补录14901.lean#L1099) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 11 条 · 机构身份与应办事项记录](条文补录14093.lean#L856) · [第 12 条 · 加强工作力度核对](条文补录14108.lean#L104) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L737) · [第 15 条 · 转引依据与办理记录](条文补录14069.lean#L1386) · [第 16 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L232) · [第 17 条 · 首项明确行为的选择办理](条文补录18401.lean#L402) · [第 18 条 · 机构身份与应办事项记录](条文补录14093.lean#L874) · [第 19 条 · 监督主体与受监督对象](条文补录23201.lean#L50) · [20](广西壮族自治区实施《中华人民共和国红十字会法》办法.lean#L11) · [第 21 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1371) · [22](广西壮族自治区实施《中华人民共和国红十字会法》办法.lean#L41) · [第 23 条 · 机构身份与应办事项记录](条文补录14093.lean#L892) · [第 24 条 · 转引依据与办理记录](条文补录14069.lean#L1402) · [第 25 条 · 何时开始施行](条文补录14201.lean#L1190) |
| [广西壮族自治区实施《中华人民共和国老年人权益保障法》办法](原文/广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137) | 61 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1109) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L341) · [第 3 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1423) · [第 4 条 · 适用语境与履行义务](条文补录14133.lean#L1524) · [第 5 条 · 机构身份与应办事项记录](条文补录14093.lean#L910) · [第 6 条 · 制度建设动作核对](条文补录14071.lean#L131) · [第 7 条 · 机构身份与应办事项记录](条文补录14093.lean#L928) · [第 8 条 · 转引依据与办理记录](条文补录14069.lean#L1418) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L1541) · [第 10 条 · 适用语境与履行义务](条文补录14133.lean#L1558) · [第 11 条 · 完整前件与应办分支](条文补录14028.lean#L300) · [第 12 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L426) · [第 13 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L624) · [第 14 条 · 适用语境与禁止行为](条文补录14133.lean#L1575) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L1397) · [第 16 条 · 机构身份与应办事项记录](条文补录14093.lean#L946) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1415) · [第 19 条 · 机构身份与应办事项记录](条文补录14093.lean#L964) · [第 20 条 · 完整前件与指定办理分支](条文补录14028.lean#L317) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L982) · [22](广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.lean#L11) · [第 23 条 · 适用语境与选择办理](条文补录14133.lean#L1592) · [第 24 条 · 适用语境与履行义务](条文补录14133.lean#L1609) · [第 25 条 · 机构身份与应办事项记录](条文补录14093.lean#L1000) · [第 26 条 · 机构身份与应办事项记录](条文补录14093.lean#L1018) · [第 27 条 · 机构身份与应办事项记录](条文补录14093.lean#L1036) · [第 28 条 · 机构身份与应办事项记录](条文补录14093.lean#L1054) · [第 29 条 · 机构身份与应办事项记录](条文补录14093.lean#L1072) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L1116) · [第 31 条 · 两项措施逐项核对](条文补录14110.lean#L905) · [第 32 条 · 健全或完善事项](条文补录14076.lean#L77) · [第 33 条 · 适用语境与履行义务](条文补录14133.lean#L1626) · [第 34 条 · 机构身份与应办事项记录](条文补录14093.lean#L1090) · [第 35 条 · 机构身份与应办事项记录](条文补录14093.lean#L1108) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L1433) · [第 37 条 · 机构身份与应办事项记录](条文补录14093.lean#L1126) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L1451) · [第 39 条 · 机构身份与应办事项记录](条文补录14093.lean#L1144) · [40](广西壮族自治区实施《中华人民共和国老年人权益保障法》办法.lean#L36) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L1133) · [第 42 条 · 机构身份与应办事项记录](条文补录14093.lean#L1162) · [第 43 条 · 同句分段核对义务与义务](条文补录14105.lean#L444) · [第 44 条 · 主语或事项与履行记录](条文补录14045.lean#L753) · [第 45 条 · 机构身份与应办事项记录](条文补录14093.lean#L1180) · [第 46 条 · 层级履行核对](条文补录14057.lean#L28) · [第 47 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L24) · [第 48 条 · 机构身份与应办事项记录](条文补录14093.lean#L1198) · [第 49 条 · 同句分段核对义务与禁止](条文补录14105.lean#L462) · [第 50 条 · 适用语境与履行义务](条文补录14133.lean#L1643) · [第 51 条 · 主语或事项与履行记录](条文补录14045.lean#L771) · [第 52 条 · 机构身份与应办事项记录](条文补录14093.lean#L1216) · [第 53 条 · 机构身份与应办事项记录](条文补录14093.lean#L1234) · [第 54 条 · 适用语境与履行义务](条文补录14133.lean#L1660) · [第 55 条 · 机构身份与应办事项记录](条文补录14093.lean#L1252) · [第 56 条 · 处理依据转引核对](条文补录14032.lean#L263) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L946) · [第 58 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L642) · [第 59 条 · 责令事项及前提核对](条文补录14032.lean#L281) · [第 60 条 · 责令事项及前提核对](条文补录14032.lean#L299) · [第 61 条 · 何时开始施行](条文补录14201.lean#L1204) |
| [广西壮族自治区实施《中华人民共和国节约能源法》办法](原文/广西壮族自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a) | 37 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L233) · [第 2 条 · 适用语境与履行义务](条文补录14133.lean#L1677) · [第 3 条 · 适用语境与履行义务](条文补录14133.lean#L1694) · [第 4 条 · 机构身份与应办事项记录](条文补录14093.lean#L1270) · [第 5 条 · 机构身份与应办事项记录](条文补录14093.lean#L1288) · [第 6 条 · 机构身份与应办事项记录](条文补录14093.lean#L1306) · [第 7 条 · 适用语境与履行义务](条文补录14134.lean#L11) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L180) · [第 9 条 · 完整前件与禁止分支](条文补录14028.lean#L334) · [10](广西壮族自治区实施《中华人民共和国节约能源法》办法.lean#L11) · [第 11 条 · 并列原则分项复核](条文补录14059.lean#L41) · [第 12 条 · 禁止行为与对象同案核对](条文补录14119.lean#L460) · [第 13 条 · 机构身份与应办事项记录](条文补录14093.lean#L1324) · [第 14 条 · 机构身份与应办事项记录](条文补录14093.lean#L1342) · [第 15 条 · 正向行为及其限定核对](条文补录14119.lean#L476) · [第 16 条 · 机构身份与应办事项记录](条文补录14093.lean#L1360) · [第 17 条 · 机构身份与应办事项记录](条文补录14093.lean#L1378) · [第 18 条 · 机构身份与应办事项记录](条文补录14093.lean#L1396) · [第 19 条 · 机构身份与应办事项记录](条文补录14093.lean#L1414) · [第 20 条 · 机构身份与应办事项记录](条文补录14093.lean#L1432) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L1450) · [第 22 条 · 加强工作](条文补录14008.lean#L25) · [第 23 条 · 机构身份与应办事项记录](条文补录14093.lean#L1468) · [第 24 条 · 机构身份与应办事项记录](条文补录14093.lean#L1486) · [第 25 条 · 机构身份与应办事项记录](条文补录14093.lean#L1504) · [第 26 条 · 机构身份与应办事项记录](条文补录14093.lean#L1522) · [第 27 条 · 工作措施与目标分列核对](条文补录14110.lean#L924) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L828) · [第 29 条 · 按明文援引核对办理](条文补录14125.lean#L31) · [第 30 条 · 机构身份与应办事项记录](条文补录14093.lean#L1540) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 32 条 · 指定主体实际经办的核对](条文补录14080.lean#L911) · [第 33 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L443) · [34](广西壮族自治区实施《中华人民共和国节约能源法》办法.lean#L32) · [第 35 条 · 处分对象及实施权限核对](条文补录14039.lean#L267) · [第 36 条 · 处理依据转引核对](条文补录14032.lean#L317) · [第 37 条 · 何时开始施行](条文补录14201.lean#L1218) |
| [广西壮族自治区实施《中华人民共和国防洪法》办法](原文/广西壮族自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab) | 31 | [第 1 条 · 地方制定条款中的本地实际](条文补录31002.lean#L12) · [第 2 条 · 整句前提与履行义务](条文补录31005.lean#L11) · [第 3 条 · 明文义务的履行记录](条文补录31005.lean#L28) · [第 4 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L10) · [第 5 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L33) · [第 6 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L50) · [第 7 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L67) · [第 8 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L90) · [第 9 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L107) · [第 10 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L130) · [第 11 条 · 县级以上地方机关的种类和层级](条文补录31004.lean#L153) · [第 12 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L171) · [13](广西壮族自治区实施《中华人民共和国防洪法》办法.lean#L11) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录31005.lean#L45) · [第 15 条 · 整句前提与履行义务](条文补录31005.lean#L62) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录31005.lean#L79) · [第 17 条 · 本级机关与本地层级的匹配](条文补录31004.lean#L188) · [第 18 条 · 原句承办机关与指定办理环节](条文补录31001.lean#L10) · [第 19 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 20 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L206) · [第 21 条 · 地方分句所列主体与事项类别](条文补录31004.lean#L223) · [第 22 条 · 整句前提与选择办理](条文补录31005.lean#L96) · [第 23 条 · 明示禁止分句的触发与排除](条文补录31004.lean#L244) · [第 24 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L267) · [第 25 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L290) · [第 26 条 · 县级以上地方机关的种类和层级](条文补录31004.lean#L313) · [第 27 条 · 明示应办分句的履行与缺失](条文补录31004.lean#L331) · [第 28 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录31003.lean#L10) · [29](广西壮族自治区实施《中华人民共和国防洪法》办法.lean#L28) · [第 30 条 · 明示程序对象和机关层级范围](条文补录31004.lean#L354) · [第 31 条 · 何时开始施行](条文补录32002.lean#L14) |
| [广西壮族自治区实施《中华人民共和国集会游行示威法》办法](原文/广西壮族自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202) | 29 | [第 1 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L48) · [第 2 条 · 适用地域与法定责任主体](条文补录36101.lean#L7) · [第 3 条 · 适用地域与法定责任主体](条文补录36101.lean#L22) · [第 4 条 · 适用地域与法定责任主体](条文补录36101.lean#L37) · [第 5 条 · 上下级机关和本级机构的对应](条文补录36301.lean#L27) · [第 6 条 · 行政申请、例外和通知](条文补录36102.lean#L7) · [第 7 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L29) · [8](广西壮族自治区实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 9 条 · 行政申请、例外和通知](条文补录36102.lean#L22) · [第 10 条 · 行政申请、例外和通知](条文补录36102.lean#L37) · [第 11 条 · 许可变更的书面程序](条文补录41502.lean#L7) · [第 12 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L211) · [13](广西壮族自治区实施《中华人民共和国集会游行示威法》办法.lean#L27) · [第 14 条 · 行政申请、例外和通知](条文补录36102.lean#L52) · [第 15 条 · 适用地域与法定责任主体](条文补录36101.lean#L51) · [第 16 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L67) · [第 17 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L86) · [第 18 条 · 现场变更的法定条件](条文补录41503.lean#L7) · [第 19 条 · 适用地域与法定责任主体](条文补录36101.lean#L65) · [第 20 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L48) · [第 21 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L9) · [第 22 条 · 场所周边集会游行示威的许可例外](条文补录42001.lean#L6) · [第 23 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L228) · [第 24 条 · 异地组织当地公民活动的分支](条文补录41504.lean#L7) · [第 25 条 · 适用地域与法定责任主体](条文补录36101.lean#L79) · [第 26 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L105) · [第 27 条 · 行政申请、例外和通知](条文补录36102.lean#L67) · [第 28 条 · 适用地域与法定责任主体](条文补录36101.lean#L93) · [第 29 条 · 何时开始施行](条文补录36201.lean#L14) |
| [广西壮族自治区实施宪法宣誓制度办法](原文/广西壮族自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1127) · [第 2 条 · 办理场合与履行记录](条文补录14045.lean#L789) · [第 3 条 · 地方宣誓条款的承诺次序](条文补录32501.lean#L8) · [4](广西壮族自治区实施宪法宣誓制度办法.lean#L11) · [第 5 条 · 前件和对应事项之事后办理](条文补录19501.lean#L314) · [第 6 条 · 前件和对应事项之事后办理](条文补录19501.lean#L332) · [第 7 条 · 前件和对应事项之事后办理](条文补录19501.lean#L350) · [第 8 条 · 参照依据与可比性记录](条文补录14069.lean#L1434) · [第 9 条 · 指定主体实际经办的核对](条文补录14080.lean#L928) · [10](广西壮族自治区实施宪法宣誓制度办法.lean#L47) · [第 11 条 · 何时开始施行](条文补录14201.lean#L1232) |
| [广西壮族自治区巴马盘阳河流域生态环境保护条例](原文/广西壮族自治区巴马盘阳河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3) | 71 | [第 1 条 · 制定目的与明列依据核对](条文补录14046.lean#L1145) · [第 2 条 · 适用语境与履行义务](条文补录14134.lean#L28) · [第 3 条 · 同版术语与属类核对](条文补录14145.lean#L46) · [第 4 条 · 机构身份与应办事项记录](条文补录14093.lean#L1558) · [第 5 条 · 适用语境与履行义务](条文补录14134.lean#L45) · [第 6 条 · 机构身份与应办事项记录](条文补录14093.lean#L1576) · [第 7 条 · 制度运行与推行核对](条文补录14071.lean#L146) · [第 8 条 · 指定主体实际经办的核对](条文补录14080.lean#L945) · [第 9 条 · 机构身份与应办事项记录](条文补录14093.lean#L1594) · [第 10 条 · 单独分句中的选择办理](条文补录16401.lean#L443) · [第 11 条 · 工作措施与目标分列核对](条文补录14110.lean#L943) · [第 12 条 · 同句分段核对义务与义务](条文补录14105.lean#L480) · [第 13 条 · 机构身份与应办事项记录](条文补录14093.lean#L1612) · [第 14 条 · 适用语境与履行义务](条文补录14134.lean#L62) · [第 15 条 · 同句分段核对禁止与义务](条文补录14105.lean#L498) · [第 16 条 · 适用语境与履行义务](条文补录14134.lean#L79) · [第 17 条 · 机构身份与应办事项记录](条文补录14093.lean#L1630) · [第 18 条 · 机构身份与应办事项记录](条文补录14093.lean#L1648) · [第 19 条 · 适用语境与履行义务](条文补录14134.lean#L96) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 21 条 · 义务和禁令分句分别核对](条文补录14144.lean#L556) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1388) · [23](广西壮族自治区巴马盘阳河流域生态环境保护条例.lean#L11) · [第 24 条 · 机构身份与应办事项记录](条文补录14093.lean#L1666) · [第 25 条 · 机构身份与应办事项记录](条文补录14093.lean#L1684) · [26](广西壮族自治区巴马盘阳河流域生态环境保护条例.lean#L28) · [第 27 条 · 适用语境与履行义务](条文补录14134.lean#L113) · [第 28 条 · 义务和禁令分句分别核对](条文补录14144.lean#L572) · [第 29 条 · 直接禁止行为](条文补录14128.lean#L130) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1469) · [第 32 条 · 直接禁止行为](条文补录14128.lean#L143) · [第 33 条 · 适用语境与履行义务](条文补录14134.lean#L130) · [第 34 条 · 单项禁止记录核对](条文补录14013.lean#L112) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L1487) · [第 36 条 · 机构身份与应办事项记录](条文补录14093.lean#L1702) · [第 37 条 · 按项核对办理要求](条文补录14061.lean#L658) · [第 38 条 · 同一记录办理事项核对](条文补录14007.lean#L187) · [第 39 条 · 转引依据与办理记录](条文补录14069.lean#L1450) · [第 40 条 · 盘阳河沿岸森林资源政策范围](条文补录41001.lean#L6) · [第 41 条 · 机构身份与应办事项记录](条文补录14093.lean#L1720) · [第 42 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 43 条 · 机构身份与应办事项记录](条文补录14093.lean#L1738) · [第 44 条 · 机构身份与应办事项记录](条文补录14093.lean#L1756) · [第 45 条 · 明示同意或批准门槛核对](条文补录14082.lean#L25) · [第 46 条 · 适用语境与履行义务](条文补录14134.lean#L147) · [第 47 条 · 赔偿和致损归属核对](条文补录14032.lean#L335) · [第 48 条 · 同句分段核对义务与义务](条文补录14105.lean#L516) · [第 49 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1405) · [第 50 条 · 机构身份与应办事项记录](条文补录14093.lean#L1774) · [第 51 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L845) · [第 52 条 · 适用语境与禁止行为](条文补录14134.lean#L164) · [第 53 条 · 办理程度核对](条文补录14120.lean#L26) · [第 54 条 · 完整前件与禁止分支](条文补录14028.lean#L351) · [第 55 条 · 明列经办方与办理记录](条文补录14002.lean#L282) · [第 56 条 · 单独分句中的禁止行为](条文补录16401.lean#L479) · [第 57 条 · 机构身份与应办事项记录](条文补录14093.lean#L1792) · [第 58 条 · 机构身份与应办事项记录](条文补录14094.lean#L10) · [第 59 条 · 机构身份与应办事项记录](条文补录14094.lean#L28) · [第 60 条 · 主语或事项与履行记录](条文补录14045.lean#L807) · [第 61 条 · 正向行为及其限定核对](条文补录14119.lean#L492) · [第 62 条 · 处理依据转引核对](条文补录14032.lean#L353) · [第 63 条 · 责令事项及前提核对](条文补录14032.lean#L371) · [第 64 条 · 责令事项及前提核对](条文补录14032.lean#L389) · [第 65 条 · 责令事项及前提核对](条文补录14032.lean#L407) · [第 66 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 67 条 · 责令事项及前提核对](条文补录14032.lean#L425) · [第 68 条 · 责令事项及前提核对](条文补录14032.lean#L443) · [第 69 条 · 责令事项及前提核对](条文补录14032.lean#L461) · [第 70 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L479) · [第 71 条 · 列举事项的分项归属](条文补录14203.lean#L12) |
| [广西壮族自治区广播电视管理条例](原文/广西壮族自治区广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1163) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L356) · [第 3 条 · 主语或事项与履行记录](条文补录14045.lean#L825) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L46) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L1523) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L64) · [第 7 条 · 机构身份与应办事项记录](条文补录14094.lean#L82) · [第 8 条 · 可选行为记录](条文补录14102.lean#L411) · [第 9 条 · 适用语境与履行义务](条文补录14134.lean#L181) · [第 10 条 · 适用语境与履行义务](条文补录14134.lean#L198) · [第 11 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L534) · [12](广西壮族自治区广播电视管理条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14094.lean#L100) · [第 14 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L660) · [15](广西壮族自治区广播电视管理条例.lean#L28) · [第 16 条 · 正向行为及其限定核对](条文补录14119.lean#L508) · [第 17 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L99) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1150) · [第 20 条 · 赔偿和致损归属核对](条文补录14032.lean#L479) · [第 21 条 · 并列主体的禁止行为](条文补录14116.lean#L281) · [第 22 条 · 适用语境与履行义务](条文补录14134.lean#L215) · [第 23 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L678) · [第 24 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L201) · [第 25 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1422) · [第 26 条 · 责令事项及前提核对](条文补录14032.lean#L497) · [第 27 条 · 责令事项及前提核对](条文补录14032.lean#L515) · [第 28 条 · 责令改正事项核对](条文补录14035.lean#L116) · [第 29 条 · 责令改正事项核对](条文补录14035.lean#L131) · [第 30 条 · 责令事项及前提核对](条文补录14032.lean#L533) · [第 31 条 · 刑事责任分支](条文补录14127.lean#L208) · [第 32 条 · 刑事责任分支](条文补录14127.lean#L221) · [第 33 条 · 处分对象及认定核对](条文补录14032.lean#L551) · [第 34 条 · 处理依据转引核对](条文补录14032.lean#L569) · [第 35 条 · 何时开始施行](条文补录14201.lean#L1246) |
| [广西壮族自治区建筑市场管理条例](原文/广西壮族自治区建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1181) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L300) · [第 3 条 · 主语或事项与履行记录](条文补录14045.lean#L843) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L118) · [第 5 条 · 指定主体实际经办的核对](条文补录14080.lean#L962) · [第 6 条 · 适用语境与履行义务](条文补录14134.lean#L232) · [第 7 条 · 指定事件之后的办理记录](条文补录14052.lean#L618) · [第 8 条 · 逐项履行和适用性核对](条文补录14084.lean#L66) · [第 9 条 · 逐项要求的履行记录](条文补录14048.lean#L1440) · [第 10 条 · 按项核对办理要求](条文补录14061.lean#L675) · [第 11 条 · 适用语境与禁止行为](条文补录14134.lean#L249) · [第 12 条 · 两条可选路径核对](条文补录14019.lean#L25) · [第 13 条 · 指定事件之后的办理记录](条文补录14052.lean#L634) · [第 14 条 · 禁止分支的明文例外](条文补录14141.lean#L84) · [15](广西壮族自治区建筑市场管理条例.lean#L11) · [第 16 条 · 适用语境与禁止行为](条文补录14134.lean#L266) · [第 17 条 · 适用语境与履行义务](条文补录14134.lean#L283) · [第 18 条 · 同句分段核对可选行为与义务](条文补录14105.lean#L552) · [第 19 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1439) · [第 20 条 · 适用语境与禁止行为](条文补录14134.lean#L300) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L1541) · [第 22 条 · 转引依据与办理记录](条文补录14069.lean#L1466) · [第 23 条 · 适用语境与禁止行为](条文补录14134.lean#L317) · [第 24 条 · 适用语境与履行义务](条文补录14134.lean#L334) · [第 25 条 · 适用语境与履行义务](条文补录14134.lean#L351) · [第 26 条 · 限定方式与履行义务](条文补录14134.lean#L368) · [第 27 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L696) · [第 28 条 · 主语或事项与履行记录](条文补录14045.lean#L861) · [第 29 条 · 适用语境与履行义务](条文补录14134.lean#L385) · [第 30 条 · 指定事件之后的办理记录](条文补录14052.lean#L650) · [第 31 条 · 首项明确行为的选择办理](条文补录18401.lean#L436) · [第 32 条 · 处理依据转引核对](条文补录14032.lean#L587) · [第 33 条 · 处理依据转引核对](条文补录14032.lean#L605) · [34](广西壮族自治区建筑市场管理条例.lean#L40) · [第 35 条 · 处罚条件及认定核对](条文补录14032.lean#L623) · [第 36 条 · 责令事项及前提核对](条文补录14032.lean#L641) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L317) · [第 38 条 · 处理依据转引核对](条文补录14032.lean#L659) · [第 39 条 · 处分对象及认定核对](条文补录14032.lean#L677) · [第 40 条 · 完整前件与适用依据分支](条文补录14028.lean#L368) · [第 41 条 · 同案两步履行核对](条文补录14063.lean#L40) · [第 42 条 · 何时开始施行](条文补录14201.lean#L1260) |
| [广西壮族自治区建设工程勘察设计管理条例](原文/广西壮族自治区建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1199) · [第 2 条 · 触发事实下的义务记录](条文补录14051.lean#L149) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L318) · [第 4 条 · 应为事项正反记录核对](条文补录14025.lean#L192) · [第 5 条 · 按明文援引核对办理](条文补录14125.lean#L50) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L1559) · [第 7 条 · 逐项要求的履行记录](条文补录14048.lean#L1457) · [8](广西壮族自治区建设工程勘察设计管理条例.lean#L11) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1456) · [第 10 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L570) · [第 11 条 · 正向行为及其限定核对](条文补录14119.lean#L524) · [第 12 条 · 同句分段核对义务与禁止](条文补录14105.lean#L588) · [第 13 条 · 机构身份与应办事项记录](条文补录14094.lean#L136) · [第 14 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L99) · [第 15 条 · 机构身份与应办事项记录](条文补录14094.lean#L154) · [16](广西壮族自治区建设工程勘察设计管理条例.lean#L26) · [第 17 条 · 机构身份与禁止事项记录](条文补录14094.lean#L172) · [第 18 条 · 完整前件与指定办理分支](条文补录14028.lean#L385) · [第 19 条 · 机构身份与禁止事项记录](条文补录14094.lean#L190) · [第 20 条 · 机构身份与应办事项记录](条文补录14094.lean#L208) · [第 21 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1473) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1490) · [第 23 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L606) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L453) · [25](广西壮族自治区建设工程勘察设计管理条例.lean#L47) · [第 26 条 · 机构身份与应办事项记录](条文补录14094.lean#L226) · [第 27 条 · 适用语境与禁止行为](条文补录14134.lean#L402) · [第 28 条 · 机构身份与应办事项记录](条文补录14094.lean#L244) · [第 29 条 · 处理依据转引核对](条文补录14032.lean#L695) · [第 30 条 · 责令事项及前提核对](条文补录14032.lean#L713) · [第 31 条 · 处分对象及认定核对](条文补录14032.lean#L731) · [第 32 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L879) · [第 33 条 · 列举行为择一核对](条文补录14010.lean#L165) · [第 34 条 · 赔偿和致损归属核对](条文补录14032.lean#L749) · [第 35 条 · 机关承办候选逐项核对](条文补录14087.lean#L10) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L963) · [第 37 条 · 何时开始施行](条文补录14201.lean#L1274) |
| [广西壮族自治区建设工程质量管理条例](原文/广西壮族自治区建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1217) · [第 2 条 · 完整前件与应办分支](条文补录14028.lean#L402) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [4](广西壮族自治区建设工程质量管理条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14080.lean#L979) · [第 6 条 · 机构身份与可选事项记录](条文补录14094.lean#L262) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L896) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L280) · [第 9 条 · 前件合读与选择办理](条文补录15302.lean#L1577) · [第 10 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 11 条 · 主语或事项与履行记录](条文补录14045.lean#L879) · [第 12 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 13 条 · 适用语境与禁止行为](条文补录14134.lean#L419) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1595) · [第 15 条 · 机构身份与应办事项记录](条文补录14094.lean#L298) · [第 16 条 · 同句分段核对义务与义务](条文补录14105.lean#L624) · [第 17 条 · 逐项要求的履行记录](条文补录14048.lean#L1474) · [第 18 条 · 机构身份与应办事项记录](条文补录14094.lean#L316) · [第 19 条 · 机构身份与禁止事项记录](条文补录14094.lean#L334) · [第 20 条 · 机构身份与应办事项记录](条文补录14094.lean#L352) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L370) · [22](广西壮族自治区建设工程质量管理条例.lean#L29) · [第 23 条 · 机构身份与应办事项记录](条文补录14094.lean#L388) · [第 24 条 · 机构身份与应办事项记录](条文补录14094.lean#L406) · [第 25 条 · 指定事件之后的办理记录](条文补录14052.lean#L666) · [第 26 条 · 在字限定与同案行为核对](条文补录14018.lean#L131) · [第 27 条 · 列举前两项分别核对](条文补录14056.lean#L62) · [第 28 条 · 完整前件与应办分支](条文补录14028.lean#L419) · [第 29 条 · 机构身份与职责记录](条文补录14094.lean#L424) · [第 30 条 · 转引依据与办理记录](条文补录14069.lean#L1482) · [第 31 条 · 适用语境与履行义务](条文补录14134.lean#L436) · [32](广西壮族自治区建设工程质量管理条例.lean#L48) · [第 33 条 · 完整前件与应办分支](条文补录14028.lean#L436) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L1613) · [第 35 条 · 完整前件与可选分支](条文补录14028.lean#L453) · [第 36 条 · 何时开始施行](条文补录14201.lean#L1288) |
| [广西壮族自治区开发区条例](原文/广西壮族自治区开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1235) · [第 2 条 · 完整前件与适用依据分支](条文补录14028.lean#L470) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L453) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L442) · [第 5 条 · 适用语境与履行义务](条文补录14134.lean#L470) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L460) · [第 7 条 · 机构身份与应办事项记录](条文补录14094.lean#L478) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L496) · [第 9 条 · 机构身份与应办事项记录](条文补录14094.lean#L514) · [第 10 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1507) · [第 11 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1524) · [第 12 条 · 指定主体实际经办的核对](条文补录14080.lean#L996) · [第 13 条 · 机构身份与应办事项记录](条文补录14094.lean#L532) · [第 14 条 · 主语或事项与履行记录](条文补录14045.lean#L897) · [第 15 条 · 指定主体实际经办的核对](条文补录14080.lean#L1013) · [第 16 条 · 机构身份与应办事项记录](条文补录14094.lean#L550) · [第 17 条 · 指定主体实际经办的核对](条文补录14080.lean#L1030) · [第 18 条 · 指定主体实际经办的核对](条文补录14080.lean#L1047) · [19](广西壮族自治区开发区条例.lean#L11) · [第 20 条 · 同句分段核对可选行为与义务](条文补录14105.lean#L642) · [第 21 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1541) · [第 22 条 · 工作措施与目标分列核对](条文补录14110.lean#L962) · [第 23 条 · 适用语境与选择办理](条文补录14134.lean#L487) · [第 24 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1558) · [第 25 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1491) · [第 26 条 · 转引依据与办理记录](条文补录14069.lean#L1498) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L568) · [第 28 条 · 机构身份与应办事项记录](条文补录14094.lean#L586) · [第 29 条 · 明示承办与办理环节](条文补录14012.lean#L122) · [第 30 条 · 机构身份与应办事项记录](条文补录14094.lean#L604) · [第 31 条 · 机构身份与可选事项记录](条文补录14094.lean#L622) · [第 32 条 · 机构身份与应办事项记录](条文补录14094.lean#L640) · [第 33 条 · 适用语境与履行义务](条文补录14134.lean#L504) · [34](广西壮族自治区开发区条例.lean#L28) · [第 35 条 · 机构身份与应办事项记录](条文补录14094.lean#L658) · [第 36 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1575) · [第 37 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1592) · [第 38 条 · 同句分段核对义务与义务](条文补录14105.lean#L660) · [第 39 条 · 机构身份与应办事项记录](条文补录14094.lean#L676) · [第 40 条 · 机构身份与可选事项记录](条文补录14094.lean#L694) · [第 41 条 · 机构身份与应办事项记录](条文补录14094.lean#L712) · [第 42 条 · 机构身份与应办事项记录](条文补录14094.lean#L730) · [第 43 条 · 机构身份与应办事项记录](条文补录14094.lean#L748) · [第 44 条 · 首项明确行为的履行义务](条文补录18401.lean#L470) · [第 45 条 · 适用语境与履行义务](条文补录14134.lean#L521) · [第 46 条 · 机构身份与可选事项记录](条文补录14094.lean#L766) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 48 条 · 明示办理依据和办理记录](条文补录14014.lean#L267) · [第 49 条 · 工作措施与目标分列核对](条文补录14110.lean#L981) · [第 50 条 · 指定主体实际经办的核对](条文补录14080.lean#L1064) · [第 51 条 · 工作措施与目标分列核对](条文补录14110.lean#L1000) · [第 52 条 · 适用语境与禁止行为](条文补录14134.lean#L538) · [第 53 条 · 适用语境与履行义务](条文补录14134.lean#L555) · [第 54 条 · 责令事项及前提核对](条文补录14032.lean#L767) · [第 55 条 · 处分对象及认定核对](条文补录14032.lean#L785) · [第 56 条 · 制度建立和完善分项核对](条文补录14825.lean#L26) · [第 57 条 · 参照依据与可比性记录](条文补录14069.lean#L1514) · [第 58 条 · 何时开始施行](条文补录14201.lean#L1302) |
| [广西壮族自治区征兵工作条例](原文/广西壮族自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00) | 29 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L26) · [第 4 条 · 明示主体的整句履行义务](条文补录15008.lean#L45) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L913) · [第 6 条 · 适用语境与履行义务](条文补录14134.lean#L572) · [第 7 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L117) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L487) · [第 9 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录14134.lean#L589) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L1530) · [第 12 条 · 明示主体的整句履行义务](条文补录15008.lean#L62) · [第 13 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L78) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 15 条 · 前件合读与选择办理](条文补录15302.lean#L1631) · [第 16 条 · 按明文援引核对办理](条文补录14837.lean#L12) · [第 17 条 · 机构身份与应办事项记录](条文补录14094.lean#L784) · [第 18 条 · 机构身份与应办事项记录](条文补录14094.lean#L802) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1649) · [第 20 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L678) · [第 21 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L714) · [第 22 条 · 指定主体实际经办的核对](条文补录14080.lean#L1081) · [23](广西壮族自治区征兵工作条例.lean#L11) · [第 24 条 · 机构身份与应办事项记录](条文补录14094.lean#L820) · [第 25 条 · 处理依据转引核对](条文补录14032.lean#L803) · [第 26 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L334) · [第 27 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L216) · [28](广西壮族自治区征兵工作条例.lean#L27) · [第 29 条 · 何时开始施行](条文补录14201.lean#L1316) |
| [广西壮族自治区志愿服务条例](原文/广西壮族自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1253) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L371) · [第 3 条 · 正向行为及其限定核对](条文补录14119.lean#L540) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L838) · [第 5 条 · 机构身份与应办事项记录](条文补录14094.lean#L856) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L874) · [第 7 条 · 适用语境与履行义务](条文补录14134.lean#L606) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1609) · [第 9 条 · 地方活动日的日期和历法](条文补录31101.lean#L8) · [第 10 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L336) · [第 11 条 · 适用语境与履行义务](条文补录14134.lean#L623) · [12](广西壮族自治区志愿服务条例.lean#L11) · [第 13 条 · 列举事项的分项归属](条文补录14048.lean#L1508) · [第 14 条 · 列举前两项分别核对](条文补录14056.lean#L79) · [第 15 条 · 机构身份与可选事项记录](条文补录14094.lean#L892) · [第 16 条 · 机构身份与应办事项记录](条文补录14094.lean#L910) · [17](广西壮族自治区志愿服务条例.lean#L28) · [第 18 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L930) · [第 19 条 · 机构身份与应办事项记录](条文补录14094.lean#L928) · [第 20 条 · 机构身份与可选事项记录](条文补录14094.lean#L946) · [第 21 条 · 适用语境与履行义务](条文补录14134.lean#L640) · [第 22 条 · 机构身份与禁止事项记录](条文补录14094.lean#L964) · [第 23 条 · 同一记录办理事项核对](条文补录14007.lean#L203) · [第 24 条 · 工作措施与目标分列核对](条文补录15006.lean#L12) · [第 25 条 · 条件与行为同案核对](条文补录14085.lean#L116) · [第 26 条 · 同句分段核对可选行为与可选行为](条文补录14105.lean#L696) · [第 27 条 · 逐项要求的履行记录](条文补录14048.lean#L1525) · [第 28 条 · 明确要求的前件与履行记录](条文补录17201.lean#L755) · [第 29 条 · 同句分段核对可选行为与可选行为](条文补录14105.lean#L714) · [第 30 条 · 两项措施逐项核对](条文补录14110.lean#L1019) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1667) · [第 32 条 · 适用语境与选择办理](条文补录14134.lean#L657) · [第 33 条 · 适用语境与选择办理](条文补录14134.lean#L674) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L1546) · [第 35 条 · 指定主体实际经办的核对](条文补录14080.lean#L1098) · [第 36 条 · 按项核对可选方式](条文补录14061.lean#L692) · [第 37 条 · 同句分段核对义务与禁止](条文补录14105.lean#L732) · [第 38 条 · 机构身份与可选事项记录](条文补录14094.lean#L982) · [第 39 条 · 机构身份与应办事项记录](条文补录14094.lean#L1000) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L1167) · [第 41 条 · 机构身份与可选事项记录](条文补录14094.lean#L1018) · [第 42 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L734) · [第 43 条 · 机构身份与应办事项记录](条文补录14094.lean#L1036) · [第 44 条 · 工作措施与目标分列核对](条文补录14110.lean#L1038) · [第 45 条 · 适用语境与选择办理](条文补录14134.lean#L691) · [第 46 条 · 处理依据转引核对](条文补录14032.lean#L821) · [第 47 条 · 刑事责任分支](条文补录14127.lean#L234) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L497) · [第 49 条 · 处分对象与直接责任核对](条文补录14039.lean#L283) · [第 50 条 · 何时开始施行](条文补录14201.lean#L1330) |
| [广西壮族自治区扶贫开发条例](原文/广西壮族自治区扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1271) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L354) · [第 4 条 · 适用语境与履行义务](条文补录14134.lean#L708) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1626) · [第 6 条 · 机构身份与职责记录](条文补录14094.lean#L1054) · [第 7 条 · 机构身份与职责记录](条文补录14094.lean#L1072) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L1090) · [第 9 条 · 机构身份与应办事项记录](条文补录14094.lean#L1108) · [第 10 条 · 机构身份与应办事项记录](条文补录14094.lean#L1126) · [第 11 条 · 机构身份与应办事项记录](条文补录14094.lean#L1144) · [第 12 条 · 两类引用要求核对](条文补录14021.lean#L27) · [第 13 条 · 主语或事项与履行记录](条文补录14045.lean#L915) · [第 14 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L95) · [第 15 条 · 适用语境与履行义务](条文补录14134.lean#L725) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L732) · [第 17 条 · 转引依据与办理记录](条文补录14069.lean#L1562) · [第 18 条 · 同句分段核对义务与禁止](条文补录14105.lean#L750) · [第 19 条 · 适用语境与履行义务](条文补录14134.lean#L742) · [第 20 条 · 机构身份与应办事项记录](条文补录14094.lean#L1162) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L1180) · [第 22 条 · 机构身份与应办事项记录](条文补录14094.lean#L1198) · [第 23 条 · 机构身份与应办事项记录](条文补录14094.lean#L1216) · [第 24 条 · 多项原则分项复核](条文补录14059.lean#L56) · [第 25 条 · 机构身份与应办事项记录](条文补录14094.lean#L1234) · [第 26 条 · 机构身份与应办事项记录](条文补录14094.lean#L1252) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L1270) · [第 28 条 · 机构身份与应办事项记录](条文补录14094.lean#L1288) · [第 29 条 · 机构身份与应办事项记录](条文补录14094.lean#L1306) · [第 30 条 · 机构身份与可选事项记录](条文补录14094.lean#L1324) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L1342) · [第 32 条 · 机构身份与应办事项记录](条文补录14094.lean#L1360) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L1184) · [第 34 条 · 机构身份与应办事项记录](条文补录14094.lean#L1378) · [第 35 条 · 机构身份与应办事项记录](条文补录14094.lean#L1396) · [第 36 条 · 工作措施与目标分列核对](条文补录14110.lean#L1057) · [第 37 条 · 机构身份与应办事项记录](条文补录14094.lean#L1414) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L1685) · [第 39 条 · 按明文援引核对办理](条文补录14125.lean#L69) · [第 40 条 · 适用语境与履行义务](条文补录14134.lean#L759) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L1201) · [第 42 条 · 列举事项的分项归属](条文补录14048.lean#L1542) · [第 43 条 · 鼓励和支持措施的记录](条文补录21101.lean#L164) · [第 44 条 · 机构身份与应办事项记录](条文补录14094.lean#L1432) · [第 45 条 · 适用语境与履行义务](条文补录14134.lean#L776) · [第 46 条 · 适用语境与履行义务](条文补录14134.lean#L793) · [第 47 条 · 机构身份与应办事项记录](条文补录14094.lean#L1450) · [第 48 条 · 范围含有明示项目](条文补录21201.lean#L56) · [49](广西壮族自治区扶贫开发条例.lean#L11) · [50](广西壮族自治区扶贫开发条例.lean#L27) · [第 51 条 · 指定事件之后的办理记录](条文补录14052.lean#L682) · [第 52 条 · 机构身份与应办事项记录](条文补录14094.lean#L1468) · [第 53 条 · 同句分段核对义务与禁止](条文补录14105.lean#L768) · [第 54 条 · 机构身份与应办事项记录](条文补录14094.lean#L1486) · [第 55 条 · 机构身份与应办事项记录](条文补录14094.lean#L1504) · [第 56 条 · 机构身份与应办事项记录](条文补录14094.lean#L1522) · [第 57 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1643) · [第 58 条 · 两项措施逐项核对](条文补录14110.lean#L1076) · [第 59 条 · 机构身份与应办事项记录](条文补录14094.lean#L1540) · [第 60 条 · 处理依据转引核对](条文补录14032.lean#L839) · [第 61 条 · 依法办理主体核对](条文补录14053.lean#L12) · [第 62 条 · 责令事项及前提核对](条文补录14032.lean#L857) · [第 63 条 · 刑事责任分支](条文补录14127.lean#L247) · [第 64 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L947) · [第 65 条 · 何时开始施行](条文补录14201.lean#L1344) |
| [广西壮族自治区技术市场管理条例](原文/广西壮族自治区技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1289) · [第 2 条 · 适用语境与履行义务](条文补录14134.lean#L810) · [第 3 条 · 机构身份与应办事项记录](条文补录14094.lean#L1558) · [第 4 条 · 适用语境与履行义务](条文补录14134.lean#L827) · [第 5 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1559) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L1576) · [第 7 条 · 机构身份与职责记录](条文补录14094.lean#L1594) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 9 条 · 机构身份与应办事项记录](条文补录14094.lean#L1612) · [第 10 条 · 可选行为记录](条文补录14102.lean#L430) · [第 11 条 · 列举禁令的行为命中](条文补录14048.lean#L1576) · [第 12 条 · 首项核对明列禁止](条文补录17501.lean#L369) · [13](广西壮族自治区技术市场管理条例.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1703) · [第 15 条 · 并列主体的行为义务](条文补录14116.lean#L296) · [第 16 条 · 适用语境与禁止行为](条文补录14134.lean#L844) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L964) · [18](广西壮族自治区技术市场管理条例.lean#L31) · [第 19 条 · 义务和禁令分句分别核对](条文补录14144.lean#L588) · [第 20 条 · 适用语境与履行义务](条文补录14134.lean#L861) · [21](广西壮族自治区技术市场管理条例.lean#L51) · [第 22 条 · 适用语境与履行义务](条文补录14134.lean#L878) · [第 23 条 · 适用语境与履行义务](条文补录14134.lean#L895) · [第 24 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 25 条 · 机构身份与应办事项记录](条文补录14094.lean#L1630) · [第 26 条 · 应为事项正反记录核对](条文补录14025.lean#L212) · [第 27 条 · 指定主体实际经办的核对](条文补录14080.lean#L1115) · [第 28 条 · 完整前件与应办分支](条文补录14028.lean#L487) · [第 29 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L245) · [第 30 条 · 适用语境与履行义务](条文补录14134.lean#L912) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L1648) · [第 32 条 · 指定事件之后的办理记录](条文补录14052.lean#L698) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L1578) · [第 34 条 · 指定主体实际经办的核对](条文补录14080.lean#L1132) · [第 35 条 · 适用语境与履行义务](条文补录14134.lean#L929) · [第 36 条 · 择一事由的触发](条文补录14048.lean#L1593) · [第 37 条 · 处罚条件及认定核对](条文补录14032.lean#L875) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L893) · [第 39 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L515) · [第 40 条 · 转引依据与办理记录](条文补录14069.lean#L1594) · [第 41 条 · 转引依据与办理记录](条文补录14070.lean#L10) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L533) · [第 43 条 · 转引依据与办理记录](条文补录14070.lean#L26) · [第 44 条 · 处分对象及认定核对](条文补录14032.lean#L911) · [第 45 条 · 何时开始施行](条文补录14201.lean#L1358) |
| [广西壮族自治区投资促进条例](原文/广西壮族自治区投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1307) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L386) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L946) · [第 4 条 · 适用语境与履行义务](条文补录14134.lean#L963) · [第 5 条 · 指定主体实际经办的核对](条文补录14080.lean#L1149) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L1666) · [第 7 条 · 机构身份与可选事项记录](条文补录14094.lean#L1684) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1660) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1677) · [第 10 条 · 适用语境与履行义务](条文补录14134.lean#L980) · [第 11 条 · 机构身份与应办事项记录](条文补录14094.lean#L1702) · [第 12 条 · 并列措施记录核对](条文补录14114.lean#L97) · [第 13 条 · 机构身份与应办事项记录](条文补录14094.lean#L1720) · [第 14 条 · 机构身份与应办事项记录](条文补录14094.lean#L1738) · [第 15 条 · 机构身份与应办事项记录](条文补录14094.lean#L1756) · [第 16 条 · 机构身份与应办事项记录](条文补录14094.lean#L1774) · [17](广西壮族自治区投资促进条例.lean#L11) · [第 18 条 · 可选办理方式](条文补录14040.lean#L40) · [第 19 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L750) · [20](广西壮族自治区投资促进条例.lean#L28) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L1792) · [第 22 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L351) · [第 23 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L10) · [第 25 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1694) · [第 26 条 · 机构身份与可选事项记录](条文补录14095.lean#L28) · [第 27 条 · 机构身份与应办事项记录](条文补录14095.lean#L46) · [第 28 条 · 转引依据与办理记录](条文补录14070.lean#L42) · [第 29 条 · 转引依据与办理记录](条文补录14070.lean#L58) · [第 30 条 · 两项措施逐项核对](条文补录14110.lean#L1095) · [第 31 条 · 制度建立和完善分项核对](条文补录14071.lean#L161) · [第 32 条 · 条件与行为同案核对](条文补录14085.lean#L131) · [第 33 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L768) · [第 34 条 · 完整前件与适用依据分支](条文补录14028.lean#L504) · [第 35 条 · 适用语境与履行义务](条文补录14134.lean#L997) · [第 36 条 · 同句分段核对可选行为与可选行为](条文补录14105.lean#L786) · [第 37 条 · 机构身份与应办事项记录](条文补录14095.lean#L64) · [第 38 条 · 适用语境与履行义务](条文补录14134.lean#L1014) · [第 39 条 · 正向行为及其限定核对](条文补录14119.lean#L556) · [第 40 条 · 机构身份与应办事项记录](条文补录14095.lean#L82) · [第 41 条 · 条件履责分支核对](条文补录14810.lean#L12) · [第 42 条 · 完整引文语境下的履行义务](条文补录17801.lean#L281) · [第 43 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L804) · [第 44 条 · 机构身份与应办事项记录](条文补录14095.lean#L100) · [第 45 条 · 同一义务下的连续要求记录](条文补录14005.lean#L11) · [第 46 条 · 处理依据转引核对](条文补录14032.lean#L929) · [第 47 条 · 处分对象及认定核对](条文补录14032.lean#L947) · [第 48 条 · 刑事责任分支](条文补录14127.lean#L260) · [第 49 条 · 责令改正事项核对](条文补录14035.lean#L146) · [第 50 条 · 处罚条件及认定核对](条文补录14032.lean#L965) · [第 51 条 · 何时开始施行](条文补录14201.lean#L1372) |
| [广西壮族自治区抗旱条例](原文/广西壮族自治区抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3) | 30 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 适用语境与履行义务](条文补录14134.lean#L1031) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L28) · [第 4 条 · 机构身份与应办事项记录](条文补录14095.lean#L118) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L136) · [6](广西壮族自治区抗旱条例.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14095.lean#L154) · [第 8 条 · 适用语境与履行义务](条文补录14134.lean#L1048) · [第 9 条 · 机构身份与应办事项记录](条文补录14095.lean#L172) · [第 10 条 · 转引依据与办理记录](条文补录14070.lean#L74) · [第 11 条 · 指定主体实际经办的核对](条文补录14080.lean#L1166) · [第 12 条 · 机构身份与应办事项记录](条文补录14095.lean#L190) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L1218) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1721) · [第 15 条 · 机构身份与应办事项记录](条文补录14095.lean#L208) · [第 16 条 · 遵照依据核对](条文补录14015.lean#L90) · [第 17 条 · 适用语境与履行义务](条文补录14134.lean#L1065) · [第 18 条 · 机构身份与应办事项记录](条文补录14095.lean#L226) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L981) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L998) · [第 21 条 · 适用语境与选择办理](条文补录14134.lean#L1082) · [第 22 条 · 转引依据与办理记录](条文补录14070.lean#L90) · [第 23 条 · 适用语境与履行义务](条文补录14134.lean#L1099) · [24](广西壮族自治区抗旱条例.lean#L34) · [第 25 条 · 指定主体实际经办的核对](条文补录14080.lean#L1183) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L1235) · [第 27 条 · 指定主体实际经办的核对](条文补录14080.lean#L1200) · [第 28 条 · 处理依据转引核对](条文补录14032.lean#L983) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L980) · [第 30 条 · 何时开始施行](条文补录14201.lean#L1386) |
| [广西壮族自治区收据管理办法](原文/广西壮族自治区收据管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1325) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L1116) · [第 4 条 · 机构身份与职责记录](条文补录14095.lean#L244) · [第 5 条 · 指定主体实际经办的核对](条文补录14080.lean#L1217) · [第 6 条 · 指定主体实际经办的核对](条文补录14080.lean#L1234) · [第 7 条 · 指定主体实际经办的核对](条文补录14080.lean#L1251) · [第 8 条 · 明列经办方与办理记录](条文补录14002.lean#L297) · [9](广西壮族自治区收据管理办法.lean#L11) · [第 10 条 · 前件和对应事项之同时办理](条文补录19501.lean#L368) · [第 11 条 · 核发收据的收费限制](条文补录41505.lean#L7) · [第 12 条 · 主语或事项与履行记录](条文补录14045.lean#L933) · [第 13 条 · 主语或事项与履行记录](条文补录14045.lean#L951) · [第 14 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 15 条 · 主语或事项与履行记录](条文补录14045.lean#L969) · [第 16 条 · 分句条件义务](条文补录14016.lean#L14) · [第 17 条 · 同句分段核对权利与禁止](条文补录14105.lean#L822) · [第 18 条 · 适用语境与履行义务](条文补录14134.lean#L1133) · [第 19 条 · 完整前件与应办分支](条文补录14028.lean#L521) · [20](广西壮族自治区收据管理办法.lean#L29) · [第 21 条 · 完整前件与应办分支](条文补录14028.lean#L538) · [第 22 条 · 同句分段核对义务与禁止](条文补录14105.lean#L840) · [第 23 条 · 完整前件与应办分支](条文补录14028.lean#L555) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L262) · [第 25 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1015) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L551) · [第 27 条 · 刑事责任分支](条文补录14127.lean#L273) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L569) · [第 29 条 · 刑事责任分支](条文补录14127.lean#L286) · [第 30 条 · 参照依据与可比性记录](条文补录14070.lean#L106) · [第 31 条 · 同句分段核对义务与禁止](条文补录14105.lean#L858) · [第 32 条 · 何时开始施行](条文补录14201.lean#L1400) |
| [广西壮族自治区政府非税收入管理条例](原文/广西壮族自治区政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1343) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L137) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L372) · [第 4 条 · 转引依据与办理记录](条文补录14070.lean#L122) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L280) · [第 6 条 · 机构身份与职责记录](条文补录14095.lean#L298) · [第 7 条 · 同句分段核对义务与禁止](条文补录14105.lean#L876) · [第 8 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1610) · [第 9 条 · 指定主体实际经办的核对](条文补录14080.lean#L1268) · [第 10 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 11 条 · 适用语境与履行义务](条文补录14134.lean#L1150) · [第 12 条 · 限定方式与履行义务](条文补录14134.lean#L1167) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 14 条 · 指定主体实际经办的核对](条文补录14080.lean#L1285) · [第 15 条 · 指定主体实际经办的核对](条文补录14080.lean#L1302) · [第 16 条 · 限定方式与禁止行为](条文补录14134.lean#L1184) · [第 17 条 · 义务和权利分句分别核对](条文补录14144.lean#L604) · [18](广西壮族自治区政府非税收入管理条例.lean#L11) · [第 19 条 · 列举禁令的行为命中](条文补录14048.lean#L1627) · [第 20 条 · 机构身份与应办事项记录](条文补录14095.lean#L316) · [第 21 条 · 机构职责及分工核对](条文补录14086.lean#L11) · [第 22 条 · 机构身份与应办事项记录](条文补录14095.lean#L334) · [第 23 条 · 对应履行行为与禁止行为](条文补录14078.lean#L33) · [第 24 条 · 完整前件与应办分支](条文补录14028.lean#L572) · [第 25 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L587) · [26](广西壮族自治区政府非税收入管理条例.lean#L30) · [第 27 条 · 处分对象及认定核对](条文补录14032.lean#L1001) · [第 28 条 · 处理依据转引核对](条文补录14032.lean#L1019) · [第 29 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L114) · [第 30 条 · 何时开始施行](条文补录14201.lean#L1417) |
| [广西壮族自治区文明行为促进条例](原文/广西壮族自治区文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2) | 74 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1361) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L401) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L390) · [第 4 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L48) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L352) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L1739) · [第 7 条 · 机构身份与应办事项记录](条文补录14095.lean#L370) · [第 8 条 · 并列主体的行为义务](条文补录14116.lean#L311) · [第 9 条 · 机构身份与应办事项记录](条文补录14095.lean#L388) · [第 10 条 · 适用语境与履行义务](条文补录14134.lean#L1201) · [第 11 条 · 并列主体的行为义务](条文补录14116.lean#L326) · [第 12 条 · 按项核对办理要求](条文补录14061.lean#L709) · [第 13 条 · 按项核对办理要求](条文补录14061.lean#L726) · [第 14 条 · 按项核对办理要求](条文补录14061.lean#L743) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L997) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L1014) · [第 17 条 · 按项核对办理要求](条文补录14061.lean#L760) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1032) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L198) · [第 20 条 · 逐项履行和适用性核对](条文补录14084.lean#L82) · [第 21 条 · 按项核对办理要求](条文补录14061.lean#L777) · [第 22 条 · 按项核对办理要求](条文补录14061.lean#L794) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1757) · [第 24 条 · 义务和禁令分句分别核对](条文补录14144.lean#L620) · [第 25 条 · 适用语境与履行义务](条文补录14134.lean#L1218) · [第 26 条 · 同一义务下的连续要求记录](条文补录14005.lean#L45) · [第 27 条 · 正向行为及其限定核对](条文补录14119.lean#L572) · [第 28 条 · 明示办理依据核对](条文补录14142.lean#L10) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1775) · [第 30 条 · 机构身份与应办事项记录](条文补录14095.lean#L406) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L497) · [第 32 条 · 义务履行逐份记录核对](条文补录14123.lean#L192) · [第 33 条 · 机构身份与应办事项记录](条文补录14095.lean#L424) · [第 34 条 · 明示义务主体与共同条件](条文补录27201.lean#L219) · [第 35 条 · 机构身份与应办事项记录](条文补录14095.lean#L442) · [第 36 条 · 机构身份与应办事项记录](条文补录14095.lean#L460) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1793) · [第 38 条 · 前件合读与履行义务](条文补录15303.lean#L11) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 40 条 · 两项措施逐项核对](条文补录14110.lean#L1114) · [第 41 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L67) · [第 42 条 · 所据情况和办理记录](条文补录14014.lean#L284) · [第 43 条 · 机构身份与应办事项记录](条文补录14095.lean#L478) · [第 44 条 · 按项核对办理要求](条文补录14061.lean#L811) · [第 45 条 · 按项核对办理要求](条文补录14061.lean#L828) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 47 条 · 正向行为及其限定核对](条文补录14119.lean#L588) · [第 48 条 · 列举事项的分项归属](条文补录14048.lean#L1644) · [第 49 条 · 机构身份与可选事项记录](条文补录14095.lean#L496) · [第 50 条 · 机构身份与可选事项记录](条文补录14095.lean#L514) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L1252) · [第 52 条 · 依法许可事项核对](条文补录14053.lean#L26) · [第 53 条 · 条文主体的权限与职责类型](条文补录32402.lean#L48) · [第 54 条 · 适用语境与行使权利](条文补录14134.lean#L1235) · [第 55 条 · 机构身份与应办事项记录](条文补录14095.lean#L532) · [第 56 条 · 机构身份与应办事项记录](条文补录14095.lean#L550) · [第 57 条 · 按项核对办理要求](条文补录14061.lean#L845) · [第 58 条 · 前件合读与履行义务](条文补录15303.lean#L29) · [第 59 条 · 前件合读与履行义务](条文补录15303.lean#L47) · [第 60 条 · 前件合读与履行义务](条文补录15303.lean#L65) · [第 61 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L894) · [第 62 条 · 完整前件与指定办理分支](条文补录14028.lean#L589) · [第 63 条 · 转引依据与办理记录](条文补录14070.lean#L138) · [第 64 条 · 机构身份与应办事项记录](条文补录14095.lean#L568) · [第 65 条 · 处理依据转引核对](条文补录14032.lean#L1037) · [第 66 条 · 刑事责任分支](条文补录14127.lean#L299) · [67](广西壮族自治区文明行为促进条例.lean#L11) · [第 68 条 · 责令改正事项核对](条文补录14816.lean#L11) · [第 69 条 · 刑事责任分支](条文补录14127.lean#L312) · [第 70 条 · 责令事项及前提核对](条文补录14032.lean#L1055) · [第 71 条 · 责令事项及前提核对](条文补录14032.lean#L1073) · [72](广西壮族自治区文明行为促进条例.lean#L30) · [第 73 条 · 处分对象与直接责任核对](条文补录14039.lean#L299) · [第 74 条 · 何时开始施行](条文补录14201.lean#L1431) |
| [广西壮族自治区文物保护条例](原文/广西壮族自治区文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1379) · [第 2 条 · 明列经办方与办理记录](条文补录14002.lean#L312) · [第 3 条 · 机构身份与职责记录](条文补录14095.lean#L586) · [第 4 条 · 工作措施与目标分列核对](条文补录14110.lean#L1133) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L604) · [第 6 条 · 转引依据与办理记录](条文补录14070.lean#L154) · [第 7 条 · 适用语境与履行义务](条文补录14134.lean#L1252) · [第 8 条 · 适用语境与选择办理](条文补录14134.lean#L1269) · [第 9 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L83) · [第 10 条 · 指定事件之前的办理记录](条文补录14052.lean#L714) · [第 11 条 · 特定区域内外与界线核定](条文补录31601.lean#L62) · [第 12 条 · 机构身份与禁止事项记录](条文补录14095.lean#L622) · [第 13 条 · 明列经办方与办理记录](条文补录14002.lean#L327) · [第 14 条 · 适用语境与履行义务](条文补录14134.lean#L1286) · [第 15 条 · 转引依据与办理记录](条文补录14070.lean#L170) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 17 条 · 并列主体的禁止行为](条文补录14116.lean#L341) · [第 18 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L912) · [第 19 条 · 立即办理](条文补录14115.lean#L78) · [第 20 条 · 机构身份与应办事项记录](条文补录14829.lean#L64) · [第 21 条 · 指定主体实际经办的核对](条文补录14080.lean#L1319) · [第 22 条 · 机构身份与可选事项记录](条文补录14095.lean#L640) · [23](广西壮族自治区文物保护条例.lean#L11) · [第 24 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L930) · [第 25 条 · 机构身份与应办事项记录](条文补录14095.lean#L658) · [26](广西壮族自治区文物保护条例.lean#L28) · [第 27 条 · 机构身份与应办事项记录](条文补录14095.lean#L676) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L1269) · [第 29 条 · 前件合读与履行义务](条文补录15303.lean#L83) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L249) · [第 31 条 · 明示办理机关与程序步骤](条文补录29201.lean#L44) · [第 32 条 · 直接禁止行为](条文补录14839.lean#L39) · [第 33 条 · 特定区域内外与界线核定](条文补录31601.lean#L80) · [第 34 条 · 并列工作原则逐项记录](条文补录14114.lean#L114) · [第 35 条 · 单项禁止记录核对](条文补录14013.lean#L132) · [第 36 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L786) · [第 37 条 · 同句分段核对可选行为与可选行为](条文补录14105.lean#L948) · [第 38 条 · 完整前件与应办分支](条文补录14028.lean#L606) · [第 39 条 · 处理依据转引核对](条文补录14032.lean#L1091) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1031) · [第 41 条 · 同版引款前件](条文补录14022.lean#L156) · [第 42 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L100) · [第 43 条 · 何时开始施行](条文补录14201.lean#L1445) |
| [广西壮族自治区新型墙体材料促进条例](原文/广西壮族自治区新型墙体材料促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1397) · [第 2 条 · 适用语境与履行义务](条文补录14134.lean#L1303) · [第 3 条 · 协同原则与两端核对](条文补录14107.lean#L41) · [第 4 条 · 机构身份与应办事项记录](条文补录14095.lean#L694) · [第 5 条 · 同句分段核对义务与义务](条文补录14105.lean#L966) · [第 6 条 · 工作措施与目标分列核对](条文补录14110.lean#L1152) · [第 7 条 · 可选程序对象核对](条文补录14121.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14134.lean#L1320) · [第 9 条 · 机构身份与应办事项记录](条文补录14095.lean#L712) · [第 10 条 · 机构身份与禁止事项记录](条文补录14095.lean#L730) · [第 11 条 · 禁止行为与对象同案核对](条文补录14119.lean#L604) · [12](广西壮族自治区新型墙体材料促进条例.lean#L11) · [第 13 条 · 同句分段核对义务与禁止](条文补录14105.lean#L984) · [第 14 条 · 机构身份与应办事项记录](条文补录14095.lean#L748) · [第 15 条 · 适用语境与履行义务](条文补录14134.lean#L1337) · [第 16 条 · 机构身份与应办事项记录](条文补录14095.lean#L766) · [第 17 条 · 完整前件与应办分支](条文补录14028.lean#L623) · [第 18 条 · 指定主体实际经办的核对](条文补录14080.lean#L1336) · [第 19 条 · 适用语境与履行义务](条文补录14134.lean#L1354) · [第 20 条 · 机构身份与应办事项记录](条文补录14095.lean#L784) · [21](广西壮族自治区新型墙体材料促进条例.lean#L27) · [第 22 条 · 完整前件与指定办理分支](条文补录14028.lean#L640) · [第 23 条 · 完整前件与指定办理分支](条文补录14028.lean#L657) · [第 24 条 · 同版引条前件](条文补录14022.lean#L174) · [第 25 条 · 同版引条前件](条文补录14022.lean#L192) · [第 26 条 · 同版引款前件](条文补录14022.lean#L210) · [第 27 条 · 同版引款前件](条文补录14022.lean#L228) · [第 28 条 · 处分对象及认定核对](条文补录14032.lean#L1109) · [第 29 条 · 何时开始施行](条文补录14202.lean#L14) |
| [广西壮族自治区旅游条例](原文/广西壮族自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1415) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L151) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L1371) · [第 4 条 · 机构身份与应办事项记录](条文补录14095.lean#L802) · [第 5 条 · 机构身份与职责记录](条文补录14095.lean#L820) · [第 6 条 · 同一义务下的连续要求记录](条文补录14005.lean#L62) · [第 7 条 · 适用语境与履行义务](条文补录14134.lean#L1388) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1049) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1048) · [10](广西壮族自治区旅游条例.lean#L11) · [第 11 条 · 工作措施与目标分列核对](条文补录14110.lean#L1171) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 13 条 · 机构身份与应办事项记录](条文补录14095.lean#L838) · [第 14 条 · 完整前件与可选分支](条文补录14028.lean#L674) · [第 15 条 · 机构身份与应办事项记录](条文补录14095.lean#L856) · [第 16 条 · 机构身份与应办事项记录](条文补录14095.lean#L874) · [第 17 条 · 指定主体共同办理的核对](条文补录14080.lean#L1353) · [第 18 条 · 机构身份与应办事项记录](条文补录14095.lean#L892) · [第 19 条 · 机构身份与应办事项记录](条文补录14095.lean#L910) · [第 20 条 · 并列主体的禁止行为](条文补录14116.lean#L356) · [第 21 条 · 同一义务下的连续要求记录](条文补录14005.lean#L79) · [第 22 条 · 机构身份与应办事项记录](条文补录14095.lean#L928) · [第 23 条 · 机构身份与职责记录](条文补录14095.lean#L946) · [第 24 条 · 机构身份与职责记录](条文补录14095.lean#L964) · [第 25 条 · 主语或事项与履行记录](条文补录14045.lean#L987) · [第 26 条 · 主语或事项与履行记录](条文补录14045.lean#L1005) · [第 27 条 · 完整前件与应办分支](条文补录14028.lean#L691) · [第 28 条 · 工作措施与目标分列核对](条文补录14110.lean#L1190) · [第 29 条 · 完整前件与应办分支](条文补录14028.lean#L708) · [第 30 条 · 机构身份与职责记录](条文补录14095.lean#L982) · [第 31 条 · 指定主体实际经办的核对](条文补录14080.lean#L1370) · [第 32 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L114) · [第 33 条 · 适用语境与履行义务](条文补录14134.lean#L1405) · [第 34 条 · 前件合读与选择办理](条文补录15303.lean#L101) · [第 35 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 36 条 · 适用语境与禁止行为](条文补录14134.lean#L1422) · [第 37 条 · 工作措施与目标分列核对](条文补录14110.lean#L1209) · [第 38 条 · 首项核对办理要求](条文补录17501.lean#L390) · [第 39 条 · 完整前件与禁止分支](条文补录14028.lean#L725) · [第 40 条 · 完整前件与禁止分支](条文补录14028.lean#L742) · [41](广西壮族自治区旅游条例.lean#L30) · [第 42 条 · 适用语境与履行义务](条文补录14134.lean#L1439) · [第 43 条 · 首项核对办理要求](条文补录17501.lean#L411) · [第 44 条 · 同一义务下的连续要求记录](条文补录14005.lean#L96) · [第 45 条 · 按引导语核对前两项义务](条文补录16301.lean#L1065) · [第 46 条 · 机构身份与应办事项记录](条文补录14095.lean#L1000) · [第 47 条 · 完整前件与应办分支](条文补录14028.lean#L759) · [第 48 条 · 完整前件与应办分支](条文补录14028.lean#L776) · [第 49 条 · 机构身份与应办事项记录](条文补录14095.lean#L1018) · [第 50 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1002) · [第 51 条 · 完整前件与应办分支](条文补录14028.lean#L793) · [第 52 条 · 机构身份与应办事项记录](条文补录14095.lean#L1036) · [第 53 条 · 分工和明示地域核对](条文补录14042.lean#L100) · [第 54 条 · 完整前件与适用依据分支](条文补录14028.lean#L810) · [第 55 条 · 机构身份与应办事项记录](条文补录14095.lean#L1054) · [第 56 条 · 机构身份与应办事项记录](条文补录14095.lean#L1072) · [第 57 条 · 处理依据转引核对](条文补录14032.lean#L1127) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1082) · [第 59 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L804) · [第 60 条 · 处罚条件及认定核对](条文补录14032.lean#L1145) · [第 61 条 · 处分对象与直接责任核对](条文补录14039.lean#L315) · [第 62 条 · 何时开始施行](条文补录14202.lean#L28) |
| [广西壮族自治区无居民海岛保护条例](原文/广西壮族自治区无居民海岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1433) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L165) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L1456) · [第 4 条 · 机构身份与应办事项记录](条文补录14095.lean#L1090) · [第 5 条 · 转引依据与办理记录](条文补录14070.lean#L186) · [第 6 条 · 工作措施与目标分列核对](条文补录14110.lean#L1228) · [第 7 条 · 机构身份与应办事项记录](条文补录14095.lean#L1108) · [8](广西壮族自治区无居民海岛保护条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14095.lean#L1126) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1099) · [第 11 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1116) · [第 13 条 · 适用语境与履行义务](条文补录14601.lean#L45) · [14](广西壮族自治区无居民海岛保护条例.lean#L30) · [第 15 条 · 完整前件与应办分支](条文补录14028.lean#L827) · [第 16 条 · 逐项要求的履行记录](条文补录14048.lean#L1661) · [第 17 条 · 完整前件与应办分支](条文补录14028.lean#L844) · [第 18 条 · 完整前件与应办分支](条文补录14028.lean#L861) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L119) · [第 20 条 · 完整前件与应办分支](条文补录14028.lean#L878) · [第 21 条 · 机构身份与应办事项记录](条文补录14095.lean#L1144) · [第 22 条 · 逐项要求的履行记录](条文补录14048.lean#L1678) · [第 23 条 · 机构身份与应办事项记录](条文补录14095.lean#L1162) · [第 24 条 · 触发事实下的义务记录](条文补录14051.lean#L166) · [第 25 条 · 转引依据与办理记录](条文补录14070.lean#L202) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L822) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L299) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L368) · [第 29 条 · 条件与规范方向核对](条文补录14050.lean#L86) · [第 30 条 · 转引依据与办理记录](条文补录14070.lean#L218) · [第 31 条 · 另有规定援引核对](条文补录14055.lean#L86) · [第 32 条 · 转引依据与办理记录](条文补录14070.lean#L234) · [第 33 条 · 机构身份与应办事项记录](条文补录14095.lean#L1180) · [第 34 条 · 处理依据转引核对](条文补录14032.lean#L1163) · [第 35 条 · 处罚条件及认定核对](条文补录14032.lean#L1181) · [第 36 条 · 列举情形择一核对](条文补录14010.lean#L179) · [第 37 条 · 责令限期改正事项核对](条文补录14035.lean#L161) · [第 38 条 · 完整前件与指定办理分支](条文补录14028.lean#L895) · [第 39 条 · 处分对象及认定核对](条文补录14032.lean#L1199) · [第 40 条 · 何时开始施行](条文补录14202.lean#L42) |
| [广西壮族自治区无线电管理条例](原文/广西壮族自治区无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769) | 30 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 前件合读与履行义务](条文补录15303.lean#L137) · [第 3 条 · 前件合读与履行义务](条文补录15303.lean#L155) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L1286) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L1303) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L173) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L1320) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1337) · [9](广西壮族自治区无线电管理条例.lean#L11) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L1354) · [11](广西壮族自治区无线电管理条例.lean#L27) · [第 12 条 · 前件合读与履行义务](条文补录15303.lean#L191) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L209) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L227) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L1371) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L515) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L504) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L245) · [第 19 条 · 列举前两项归类核对](条文补录14056.lean#L96) · [第 20 条 · 完整前件与应办分支](条文补录14028.lean#L912) · [第 21 条 · 前件合读与禁止行为](条文补录15303.lean#L263) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L1388) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L281) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L299) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L317) · [第 26 条 · 处理依据转引核对](条文补录14032.lean#L1217) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L605) · [第 28 条 · 条件与行为同案核对](条文补录14085.lean#L146) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1133) · [第 30 条 · 何时开始施行](条文补录14202.lean#L56) |
| [广西壮族自治区村民委员会选举办法](原文/广西壮族自治区村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1451) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L416) · [第 3 条 · 转引依据与办理记录](条文补录14070.lean#L250) · [第 4 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L840) · [第 5 条 · 机构身份与职责记录](条文补录14095.lean#L1198) · [第 6 条 · 指定主体实际经办的核对](条文补录14080.lean#L1387) · [第 7 条 · 职责清单中适用项目的记录](条文补录14048.lean#L1695) · [第 8 条 · 指定主体实际经办的核对](条文补录14080.lean#L1404) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 10 条 · 指定主体实际经办的核对](条文补录14080.lean#L1421) · [第 11 条 · 社区与村民的年龄及其他条件](条文补录34901.lean#L9) · [12](广西壮族自治区村民委员会选举办法.lean#L11) · [第 13 条 · 同句分段核对义务与义务](条文补录14105.lean#L1020) · [第 14 条 · 适用语境与履行义务](条文补录14134.lean#L1473) · [第 15 条 · 机构身份与应办事项记录](条文补录14095.lean#L1216) · [第 16 条 · 适用语境与履行义务](条文补录14134.lean#L1490) · [第 17 条 · 明示并列义务同案核对](条文补录14066.lean#L27) · [第 18 条 · 列举前两项分别核对](条文补录14056.lean#L113) · [第 19 条 · 指定主体实际经办的核对](条文补录14080.lean#L1438) · [第 20 条 · 完整前件与可选分支](条文补录14028.lean#L929) · [第 21 条 · 完整引文语境下的选择办理](条文补录17801.lean#L317) · [第 22 条 · 选项和选项分句分别核对](条文补录14144.lean#L636) · [第 23 条 · 指定事件之后的办理记录](条文补录14052.lean#L730) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L858) · [第 25 条 · 完整前件与应办分支](条文补录14028.lean#L946) · [第 26 条 · 完整前件与应办分支](条文补录14028.lean#L963) · [第 27 条 · 机构身份与应办事项记录](条文补录14095.lean#L1234) · [第 28 条 · 完整前件与应办分支](条文补录14028.lean#L980) · [第 29 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 30 条 · 指定主体实际经办的核对](条文补录14080.lean#L1455) · [第 31 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L156) · [第 32 条 · 指定主体实际经办的核对](条文补录14080.lean#L1472) · [33](广西壮族自治区村民委员会选举办法.lean#L32) · [第 34 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L1038) · [第 35 条 · 指定主体实际经办的核对](条文补录14080.lean#L1489) · [第 36 条 · 处理依据转引核对](条文补录14032.lean#L1235) · [第 37 条 · 处分对象与直接责任核对](条文补录14039.lean#L331) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L385) · [第 39 条 · 责令事项及前提核对](条文补录14032.lean#L1253) · [第 40 条 · 何时开始施行](条文补录14202.lean#L70) |
| [广西壮族自治区林木种苗条例](原文/广西壮族自治区林木种苗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 3 条 · 同句分段核对义务与义务](条文补录14105.lean#L1056) · [第 4 条 · 机构身份与职责记录](条文补录14829.lean#L82) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L1252) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L1405) · [第 7 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L599) · [第 8 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L135) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L1422) · [10](广西壮族自治区林木种苗条例.lean#L11) · [第 11 条 · 明示义务主体与共同条件](条文补录27201.lean#L240) · [第 12 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L266) · [第 13 条 · 报请办理环节与受文机关](条文补录29201.lean#L62) · [第 14 条 · 政策表述与事项](条文补录14112.lean#L41) · [第 15 条 · 指定主体实际经办的核对](条文补录14080.lean#L1506) · [第 16 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 17 条 · 适用语境与履行义务](条文补录14134.lean#L1507) · [第 18 条 · 限定方式与履行义务](条文补录14134.lean#L1524) · [第 19 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 20 条 · 按项核对择一事由](条文补录14061.lean#L862) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L533) · [第 22 条 · 前件合读与选择办理](条文补录15303.lean#L335) · [第 23 条 · 销售林木种苗的随附文件](条文补录44302.lean#L7) · [24](广西壮族自治区林木种苗条例.lean#L26) · [第 25 条 · 机构身份与应办事项记录](条文补录14095.lean#L1270) · [第 26 条 · 机构身份与应办事项记录](条文补录14095.lean#L1288) · [第 27 条 · 正向行为及其限定核对](条文补录14119.lean#L620) · [第 28 条 · 机构身份与可选事项记录](条文补录14095.lean#L1306) · [第 29 条 · 机构身份与应办事项记录](条文补录14095.lean#L1324) · [第 30 条 · 机构身份与应办事项记录](条文补录14095.lean#L1342) · [第 31 条 · 适用语境与履行义务](条文补录14134.lean#L1541) · [第 32 条 · 机构身份与应办事项记录](条文补录14095.lean#L1360) · [第 33 条 · 机构身份与应办事项记录](条文补录14095.lean#L1378) · [第 34 条 · 机构身份与应办事项记录](条文补录14095.lean#L1396) · [第 35 条 · 指定主体实际经办的核对](条文补录14080.lean#L1523) · [第 36 条 · 指定主体实际经办的核对](条文补录14080.lean#L1540) · [第 37 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L135) · [第 38 条 · 机构身份与可选事项记录](条文补录14095.lean#L1414) · [第 39 条 · 机构身份与应办事项记录](条文补录14095.lean#L1432) · [第 40 条 · 机构身份与应办事项记录](条文补录14095.lean#L1450) · [第 41 条 · 处理依据转引核对](条文补录14032.lean#L1271) · [第 42 条 · 损害赔偿的分支记录](条文补录19101.lean#L64) · [第 43 条 · 责令事项及前提核对](条文补录14032.lean#L1289) · [第 44 条 · 首项核对列明范围](条文补录17501.lean#L432) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L623) · [第 46 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L58) · [第 47 条 · 处分对象与直接责任核对](条文补录14039.lean#L347) · [第 48 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L179) · [第 49 条 · 何时开始施行](条文补录14202.lean#L84) |
| [广西壮族自治区柑橘黄龙病防控规定](原文/广西壮族自治区柑橘黄龙病防控规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6) | 28 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L98) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L9) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L630) · [第 5 条 · 明示义务主体与共同条件](条文补录27201.lean#L261) · [第 6 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L73) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L521) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L282) · [第 9 条 · 明示义务主体与共同条件](条文补录27201.lean#L303) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L538) · [11](广西壮族自治区柑橘黄龙病防控规定.lean#L11) · [第 12 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L174) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 14 条 · 前件合读与禁止行为](条文补录15303.lean#L353) · [第 15 条 · 前件合读与履行义务](条文补录15303.lean#L371) · [第 16 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L389) · [第 18 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L324) · [20](广西壮族自治区柑橘黄龙病防控规定.lean#L27) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 22 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L118) · [第 23 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L641) · [第 24 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L659) · [第 25 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L153) · [第 26 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L677) · [第 27 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L695) · [第 28 条 · 何时开始施行](条文补录18101.lean#L59) |
| [广西壮族自治区档案管理条例](原文/广西壮族自治区档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1469) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L431) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L1558) · [第 4 条 · 机构身份与职责记录](条文补录14095.lean#L1468) · [第 5 条 · 同一义务下的连续要求记录](条文补录14005.lean#L113) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L407) · [第 7 条 · 义务中的两个备选分支](条文补录14103.lean#L174) · [第 8 条 · 机构身份与应办事项记录](条文补录14095.lean#L1486) · [第 9 条 · 两项措施逐项核对](条文补录14110.lean#L1247) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 11 条 · 机构身份与应办事项记录](条文补录14095.lean#L1504) · [第 12 条 · 指定主体实际经办的核对](条文补录14080.lean#L1557) · [13](广西壮族自治区档案管理条例.lean#L11) · [第 14 条 · 参照依据与可比性记录](条文补录14070.lean#L266) · [第 15 条 · 同句分段核对义务与义务](条文补录14105.lean#L1074) · [第 16 条 · 指定主体实际经办的核对](条文补录14080.lean#L1574) · [17](广西壮族自治区档案管理条例.lean#L33) · [第 18 条 · 依指定依据办理](条文补录14115.lean#L91) · [第 19 条 · 两项措施逐项核对](条文补录14110.lean#L1266) · [第 20 条 · 何时开始施行](条文补录14202.lean#L98) |
| [广西壮族自治区梧州骑楼文化街区保护条例](原文/广西壮族自治区梧州骑楼文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834) | 25 | [第 1 条 · 制定目的与明列依据核对](条文补录14046.lean#L1487) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L179) · [第 3 条 · 并列工作原则逐项记录](条文补录14114.lean#L131) · [第 4 条 · 纳入或列入事项](条文补录14076.lean#L90) · [第 5 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L41) · [第 6 条 · 列举事项的分项归属](条文补录14049.lean#L12) · [第 7 条 · 单独分句中的选择办理](条文补录16401.lean#L551) · [第 8 条 · 工作措施与目标分列核对](条文补录14110.lean#L1285) · [9](广西壮族自治区梧州骑楼文化街区保护条例.lean#L11) · [第 10 条 · 正向行为及其限定核对](条文补录14119.lean#L636) · [第 11 条 · 转引依据与办理记录](条文补录14070.lean#L282) · [第 12 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1092) · [第 13 条 · 转引依据与办理记录](条文补录14070.lean#L298) · [14](广西壮族自治区梧州骑楼文化街区保护条例.lean#L28) · [第 15 条 · 指定主体共同办理的核对](条文补录14080.lean#L1591) · [第 16 条 · 机构身份与应办事项记录](条文补录14095.lean#L1522) · [第 17 条 · 机构身份与应办事项记录](条文补录14095.lean#L1540) · [第 18 条 · 两项措施逐项核对](条文补录14110.lean#L1304) · [第 19 条 · 首项核对明列禁止](条文补录17501.lean#L453) · [第 20 条 · 处分对象及认定核对](条文补录14032.lean#L1307) · [第 21 条 · 责令事项及前提核对](条文补录14032.lean#L1325) · [第 22 条 · 处罚条件及认定核对](条文补录14032.lean#L1343) · [第 23 条 · 责令事项及前提核对](条文补录14032.lean#L1361) · [第 24 条 · 责令事项及前提核对](条文补录14032.lean#L1379) · [第 25 条 · 何时开始施行](条文补录14202.lean#L112) |
| [广西壮族自治区森林和野生动物类型自然保护区管理条例](原文/广西壮族自治区森林和野生动物类型自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294) | 25 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 首项核对列明范围](条文补录17501.lean#L474) · [3](广西壮族自治区森林和野生动物类型自然保护区管理条例.lean#L11) · [第 4 条 · 机关承办候选逐项核对](条文补录14828.lean#L10) · [第 5 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L262) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L425) · [第 7 条 · 条件与行为同案核对](条文补录14419.lean#L26) · [第 8 条 · 转引依据与办理记录](条文补录14415.lean#L10) · [9](广西壮族自治区森林和野生动物类型自然保护区管理条例.lean#L40) · [第 10 条 · 指定主体实际经办的核对](条文补录14418.lean#L10) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L443) · [第 12 条 · 适用语境与履行义务](条文补录14431.lean#L283) · [第 13 条 · 前件合读与选择办理](条文补录15303.lean#L461) · [第 14 条 · 许可条件与依据](条文补录14404.lean#L12) · [第 15 条 · 指定主体实际经办的核对](条文补录14418.lean#L27) · [第 16 条 · 同句分段核对义务与义务](条文补录14421.lean#L12) · [第 17 条 · 另有规定援引核对](条文补录14412.lean#L11) · [第 18 条 · 正向行为及其限定核对](条文补录14427.lean#L12) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1150) · [第 20 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1066) · [第 21 条 · 刑事责任分支](条文补录14430.lean#L91) · [第 22 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L147) · [第 23 条 · 指定主体实际经办的核对](条文补录14418.lean#L44) · [第 24 条 · 指定主体实际经办的核对](条文补录14418.lean#L61) · [第 25 条 · 何时开始施行](条文补录18101.lean#L73) |
| [广西壮族自治区森林防火条例](原文/广西壮族自治区森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L209) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L193) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L26) · [4](广西壮族自治区森林防火条例.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15303.lean#L479) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 7 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L58) · [8](广西壮族自治区森林防火条例.lean#L28) · [第 9 条 · 明列经办方与办理记录](条文补录14002.lean#L342) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 11 条 · 机构身份与应办事项记录](条文补录14095.lean#L1558) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L1439) · [第 13 条 · 工作措施与目标分列核对](条文补录14110.lean#L1323) · [第 14 条 · 机构身份与应办事项记录](条文补录14095.lean#L1576) · [第 15 条 · 完整前件与应办分支](条文补录14028.lean#L997) · [第 16 条 · 适用语境与履行义务](条文补录14134.lean#L1575) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L1456) · [第 18 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L75) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L497) · [第 20 条 · 适用语境与履行义务](条文补录14134.lean#L1592) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L515) · [第 22 条 · 履行时间限定核对](条文补录14006.lean#L74) · [第 23 条 · 适用语境与履行义务](条文补录14134.lean#L1609) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L1594) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L533) · [第 26 条 · 适用语境与履行义务](条文补录14134.lean#L1626) · [第 27 条 · 适用语境与履行义务](条文补录14134.lean#L1643) · [第 28 条 · 完整前件与应办分支](条文补录14028.lean#L1014) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L1473) · [第 30 条 · 机构身份与应办事项记录](条文补录14095.lean#L1612) · [第 31 条 · 适用语境与履行义务](条文补录14134.lean#L1660) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L551) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L569) · [第 34 条 · 前件合读与选择办理](条文补录15303.lean#L587) · [第 35 条 · 前件合读与履行义务](条文补录15303.lean#L605) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L555) · [第 37 条 · 前件合读与履行义务](条文补录15303.lean#L623) · [第 38 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L67) · [第 39 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 42 条 · 处理依据转引核对](条文补录14032.lean#L1397) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1167) · [第 44 条 · 责令事项及前提核对](条文补录14032.lean#L1415) · [第 45 条 · 责令事项核对](条文补录14124.lean#L12) · [第 46 条 · 何时开始施行](条文补录14202.lean#L126) |
| [广西壮族自治区殡葬管理条例](原文/广西壮族自治区殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1505) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L446) · [第 3 条 · 适用语境与履行义务](条文补录14134.lean#L1677) · [第 4 条 · 机构身份与应办事项记录](条文补录14095.lean#L1630) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L1648) · [第 6 条 · 机构身份与应办事项记录](条文补录14095.lean#L1666) · [第 7 条 · 指定事件之后的办理记录](条文补录14052.lean#L746) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1083) · [第 9 条 · 前件合读与履行义务](条文补录15303.lean#L641) · [10](广西壮族自治区殡葬管理条例.lean#L11) · [第 11 条 · 适用语境与履行义务](条文补录14134.lean#L1694) · [第 12 条 · 适用语境与选择办理](条文补录14135.lean#L11) · [第 13 条 · 主语或事项与履行记录](条文补录14045.lean#L1023) · [第 14 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1110) · [第 15 条 · 列举禁令的行为命中](条文补录14049.lean#L29) · [第 16 条 · 列举禁令的行为命中](条文补录14049.lean#L46) · [第 17 条 · 转引依据与办理记录](条文补录14070.lean#L314) · [第 18 条 · 机构身份与应办事项记录](条文补录14095.lean#L1684) · [第 19 条 · 转引依据与办理记录](条文补录14070.lean#L330) · [第 20 条 · 适用语境与禁止行为](条文补录14135.lean#L28) · [第 21 条 · 同一义务下的连续要求记录](条文补录14005.lean#L130) · [22](广西壮族自治区殡葬管理条例.lean#L43) · [第 23 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L239) · [第 24 条 · 指定主体共同办理的核对](条文补录14080.lean#L1608) · [第 25 条 · 主语或事项与履行记录](条文补录14045.lean#L1041) · [第 26 条 · 处罚条件及认定核对](条文补录14032.lean#L1433) · [第 27 条 · 何时开始施行](条文补录14202.lean#L140) |
| [广西壮族自治区民兵预备役工作条例](原文/广西壮族自治区民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc) | 23 | [第 1 条 · 所引规范类别与依据范围](条文补录32003.lean#L54) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L193) · [第 3 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L26) · [第 4 条 · 本地机关的归属和特定职务](条文补录32012.lean#L9) · [第 5 条 · 上一级机关与直接上级的匹配](条文补录32013.lean#L9) · [第 6 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L101) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录32014.lean#L8) · [8](广西壮族自治区民兵预备役工作条例.lean#L11) · [9](广西壮族自治区民兵预备役工作条例.lean#L27) · [第 10 条 · 县级以上地方机关的种类和层级](条文补录32010.lean#L81) · [第 11 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L73) · [第 12 条 · 行政主体与所列义务或权限的对应范围](条文补录44501.lean#L7) · [第 13 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L112) · [第 14 条 · 按并列称谓核对人员和机关范围](条文补录32014.lean#L29) · [第 15 条 · 按并列称谓核对人员和机关范围](条文补录32014.lean#L50) · [第 16 条 · 本地与国家依据的并列检查](条文补录32602.lean#L8) · [第 17 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L43) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录32014.lean#L71) · [第 19 条 · 责任承担和处理环节的核对](条文补录32302.lean#L23) · [第 20 条 · 同级机关与参照层级的匹配](条文补录32011.lean#L27) · [第 21 条 · 明示责任条件和处理类别](条文补录32301.lean#L24) · [第 22 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L279) · [第 23 条 · 何时开始施行](条文补录14202.lean#L154) |
| [广西壮族自治区民用建筑节能条例](原文/广西壮族自治区民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1523) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L461) · [第 3 条 · 机构身份与应办事项记录](条文补录14095.lean#L1702) · [第 4 条 · 机构身份与职责记录](条文补录14095.lean#L1720) · [第 5 条 · 层级履行核对](条文补录14057.lean#L43) · [第 6 条 · 机构身份与应办事项记录](条文补录14095.lean#L1738) · [7](广西壮族自治区民用建筑节能条例.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14135.lean#L45) · [第 9 条 · 同句分段核对义务与义务](条文补录14105.lean#L1128) · [第 10 条 · 同一义务下的连续要求记录](条文补录14005.lean#L147) · [第 11 条 · 机构身份与应办事项记录](条文补录14095.lean#L1756) · [第 12 条 · 适用语境与履行义务](条文补录14135.lean#L62) · [第 13 条 · 义务履行逐份记录核对](条文补录14123.lean#L210) · [第 14 条 · 机构身份与应办事项记录](条文补录14095.lean#L1774) · [第 15 条 · 机构身份与禁止事项记录](条文补录14095.lean#L1792) · [第 16 条 · 指定主体实际经办的核对](条文补录14080.lean#L1625) · [第 17 条 · 机构身份与应办事项记录](条文补录14096.lean#L10) · [第 18 条 · 适用语境与履行义务](条文补录14135.lean#L79) · [第 19 条 · 机构身份与应办事项记录](条文补录14096.lean#L28) · [第 20 条 · 同一义务下的连续要求记录](条文补录14005.lean#L164) · [第 21 条 · 指定事件之后的办理记录](条文补录14052.lean#L762) · [第 22 条 · 机构身份与应办事项记录](条文补录14096.lean#L46) · [第 23 条 · 适用语境与履行义务](条文补录14135.lean#L96) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L64) · [第 25 条 · 但书及除外情形与一般规则](条文补录23301.lean#L40) · [第 26 条 · 机构身份与应办事项记录](条文补录14096.lean#L82) · [27](广西壮族自治区民用建筑节能条例.lean#L34) · [第 28 条 · 机构身份与应办事项记录](条文补录14096.lean#L100) · [第 29 条 · 指定主体实际经办的核对](条文补录14080.lean#L1642) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 31 条 · 转引依据与办理记录](条文补录14070.lean#L346) · [第 32 条 · 转引依据与办理记录](条文补录14070.lean#L362) · [第 33 条 · 机构身份与应办事项记录](条文补录14096.lean#L118) · [第 34 条 · 适用语境与履行义务](条文补录14135.lean#L113) · [第 35 条 · 适用语境与履行义务](条文补录14135.lean#L130) · [第 36 条 · 主语或事项与履行记录](条文补录14045.lean#L1059) · [第 37 条 · 处理依据转引核对](条文补录14032.lean#L1451) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L1469) · [第 39 条 · 责令事项及前提核对](条文补录14032.lean#L1487) · [第 40 条 · 列举行为择一核对](条文补录14010.lean#L193) · [第 41 条 · 责令事项及前提核对](条文补录14032.lean#L1505) · [第 42 条 · 何时开始施行](条文补录14202.lean#L171) |
| [广西壮族自治区气象条例](原文/广西壮族自治区气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145) | 36 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L227) · [第 2 条 · 适用语境与履行义务](条文补录14135.lean#L147) · [第 3 条 · 机构身份与职责记录](条文补录14829.lean#L100) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L136) · [第 5 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录14135.lean#L164) · [第 7 条 · 机构身份与应办事项记录](条文补录14096.lean#L154) · [第 8 条 · 机构身份与应办事项记录](条文补录14096.lean#L172) · [第 9 条 · 并列主体的行为义务](条文补录14116.lean#L371) · [第 10 条 · 指定主体共同办理的核对](条文补录14080.lean#L1659) · [第 11 条 · 正向行为及其限定核对](条文补录14119.lean#L652) · [第 12 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L335) · [第 13 条 · 适用语境与履行义务](条文补录14135.lean#L181) · [第 14 条 · 适用语境与履行义务](条文补录14135.lean#L198) · [15](广西壮族自治区气象条例.lean#L11) · [16](广西壮族自治区气象条例.lean#L29) · [第 17 条 · 制度建立和完善分项核对](条文补录14071.lean#L176) · [第 18 条 · 适用语境与履行义务](条文补录14135.lean#L215) · [第 19 条 · 义务和选项分句分别核对](条文补录14144.lean#L652) · [第 20 条 · 依明示要求办理](条文补录14058.lean#L25) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L569) · [第 22 条 · 加强工作力度核对](条文补录14108.lean#L117) · [第 23 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L74) · [第 24 条 · 正向行为及其限定核对](条文补录14119.lean#L668) · [第 25 条 · 明示办理主体与职责范围](条文补录27201.lean#L345) · [第 26 条 · 机构身份与应办事项记录](条文补录14096.lean#L190) · [第 27 条 · 适用语境与履行义务](条文补录14135.lean#L232) · [第 28 条 · 所据情况和办理记录](条文补录14014.lean#L301) · [第 29 条 · 责令事项及前提核对](条文补录14032.lean#L1523) · [第 30 条 · 责令事项及前提核对](条文补录14032.lean#L1541) · [第 31 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L136) · [第 32 条 · 责令事项及前提核对](条文补录14032.lean#L1559) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L713) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L731) · [第 35 条 · 首项核对列明范围](条文补录17501.lean#L495) · [第 36 条 · 何时开始施行](条文补录14202.lean#L185) |
| [广西壮族自治区气象灾害防御条例](原文/广西壮族自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L245) · [第 2 条 · 前件合读与履行义务](条文补录15303.lean#L659) · [第 3 条 · 加强工作力度核对](条文补录14108.lean#L130) · [第 4 条 · 前件合读与履行义务](条文补录15303.lean#L677) · [第 5 条 · 推进职责核对](条文补录14108.lean#L143) · [第 6 条 · 适用语境与履行义务](条文补录14135.lean#L249) · [第 7 条 · 明列依据与办理记录核对](条文补录14003.lean#L56) · [第 8 条 · 适用语境与履行义务](条文补录14135.lean#L266) · [第 9 条 · 适用语境与履行义务](条文补录14135.lean#L283) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L1490) · [11](广西壮族自治区气象灾害防御条例.lean#L11) · [第 12 条 · 正向行为及其限定核对](条文补录14119.lean#L684) · [第 13 条 · 会同职责核对](条文补录14108.lean#L156) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L695) · [第 15 条 · 适用语境与履行义务](条文补录14135.lean#L300) · [第 16 条 · 机构身份与应办事项记录](条文补录14096.lean#L208) · [第 17 条 · 正向行为及其限定核对](条文补录14119.lean#L700) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L713) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1100) · [第 20 条 · 机构身份与应办事项记录](条文补录14096.lean#L226) · [21](广西壮族自治区气象灾害防御条例.lean#L31) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L1507) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 24 条 · 制度建设动作核对](条文补录14071.lean#L191) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L773) · [第 26 条 · 何时开始施行](条文补录14202.lean#L199) |
| [广西壮族自治区水利工程管理条例](原文/广西壮族自治区水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1541) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L476) · [第 3 条 · 机构身份与应办事项记录](条文补录14096.lean#L244) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L262) · [第 5 条 · 机构身份与职责记录](条文补录14096.lean#L280) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L298) · [第 7 条 · 同一义务下的连续要求记录](条文补录14005.lean#L181) · [第 8 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L156) · [9](广西壮族自治区水利工程管理条例.lean#L11) · [10](广西壮族自治区水利工程管理条例.lean#L29) · [第 11 条 · 适用语境与履行义务](条文补录14135.lean#L317) · [第 12 条 · 适用语境与履行义务](条文补录14135.lean#L334) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L316) · [第 14 条 · 明列事项的承办核对](条文补录14060.lean#L131) · [第 15 条 · 明示承办与办理环节](条文补录14012.lean#L138) · [第 16 条 · 适用语境与履行义务](条文补录14135.lean#L351) · [第 17 条 · 机构身份与应办事项记录](条文补录14096.lean#L334) · [第 18 条 · 指定主体实际经办的核对](条文补录14080.lean#L1676) · [第 19 条 · 指定主体实际经办的核对](条文补录14080.lean#L1693) · [第 20 条 · 适用语境与履行义务](条文补录14135.lean#L368) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L731) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L749) · [第 23 条 · 备案报送与收件事实](条文补录14126.lean#L81) · [第 24 条 · 完整前件与应办分支](条文补录14028.lean#L1031) · [第 25 条 · 转引依据与办理记录](条文补录14070.lean#L378) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 27 条 · 适用语境与禁止行为](条文补录14135.lean#L385) · [第 28 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L33) · [第 29 条 · 并列主体的禁止行为](条文补录14116.lean#L386) · [第 30 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L876) · [第 31 条 · 触发事实下的义务记录](条文补录14051.lean#L183) · [第 32 条 · 处理依据转引核对](条文补录14032.lean#L1577) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1184) · [第 34 条 · 责令事项及前提核对](条文补录14032.lean#L1595) · [第 35 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L130) · [第 36 条 · 责令事项及前提核对](条文补录14032.lean#L1613) · [第 37 条 · 何时开始施行](条文补录14202.lean#L213) |
| [广西壮族自治区水文条例](原文/广西壮族自治区水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd) | 36 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 前件合读与履行义务](条文补录15303.lean#L767) · [第 3 条 · 机构身份与应办事项记录](条文补录14096.lean#L352) · [第 4 条 · 适用语境与履行义务](条文补录14135.lean#L402) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L370) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L388) · [第 7 条 · 两项措施逐项核对](条文补录14110.lean#L1342) · [第 8 条 · 机构身份与应办事项记录](条文补录14096.lean#L406) · [第 9 条 · 适用语境与履行义务](条文补录14135.lean#L419) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14135.lean#L436) · [12](广西壮族自治区水文条例.lean#L11) · [第 13 条 · 按项核对办理要求](条文补录14061.lean#L879) · [第 14 条 · 完整前件与应办分支](条文补录14028.lean#L1048) · [15](广西壮族自治区水文条例.lean#L31) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L785) · [第 17 条 · 适用语境与履行义务](条文补录14135.lean#L453) · [第 18 条 · 转引依据与办理记录](条文补录14070.lean#L394) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1524) · [第 20 条 · 适用语境与履行义务](条文补录14135.lean#L470) · [第 21 条 · 前件合读与禁止行为](条文补录15303.lean#L803) · [第 22 条 · 主语或事项与履行记录](条文补录14045.lean#L1077) · [第 23 条 · 转引依据与办理记录](条文补录14070.lean#L410) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L424) · [第 25 条 · 适用语境与履行义务](条文补录14135.lean#L487) · [第 26 条 · 指定主体实际经办的核对](条文补录14081.lean#L27) · [第 27 条 · 适用语境与履行义务](条文补录14135.lean#L504) · [第 28 条 · 指定主体实际经办的核对](条文补录14081.lean#L44) · [第 29 条 · 适用语境与履行义务](条文补录14135.lean#L521) · [第 30 条 · 适用语境与履行义务](条文补录14135.lean#L538) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1117) · [第 32 条 · 适用语境与履行义务](条文补录14135.lean#L555) · [第 33 条 · 直接禁止行为](条文补录14128.lean#L156) · [第 34 条 · 责令事项及前提核对](条文补录14032.lean#L1631) · [第 35 条 · 责令事项及前提核对](条文补录14032.lean#L1649) · [第 36 条 · 何时开始施行](条文补录14202.lean#L227) |
| [广西壮族自治区水能资源开发利用管理条例](原文/广西壮族自治区水能资源开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1559) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L491) · [第 3 条 · 适用语境与履行义务](条文补录14135.lean#L572) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L442) · [第 5 条 · 机构身份与职责记录](条文补录14096.lean#L460) · [第 6 条 · 适用语境与履行义务](条文补录14135.lean#L589) · [第 7 条 · 转引依据与办理记录](条文补录14070.lean#L426) · [第 8 条 · 适用语境与履行义务](条文补录14135.lean#L606) · [第 9 条 · 禁止性分句的行为核对](条文补录30201.lean#L285) · [第 10 条 · 限定方式与履行义务](条文补录14135.lean#L623) · [第 11 条 · 机构身份与应办事项记录](条文补录14096.lean#L478) · [第 12 条 · 指定主体共同办理的核对](条文补录14081.lean#L61) · [第 13 条 · 应为事项正反记录核对](条文补录14025.lean#L232) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L839) · [15](广西壮族自治区水能资源开发利用管理条例.lean#L11) · [第 16 条 · 同一义务下的连续要求记录](条文补录14005.lean#L198) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L857) · [第 18 条 · 指定事件之后的办理记录](条文补录14052.lean#L778) · [19](广西壮族自治区水能资源开发利用管理条例.lean#L29) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L875) · [第 21 条 · 建立与健全事项](条文补录14076.lean#L103) · [第 22 条 · 适用语境与履行义务](条文补录14135.lean#L640) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L496) · [第 24 条 · 同一义务下的连续要求记录](条文补录14005.lean#L215) · [第 25 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1146) · [第 26 条 · 主语或事项与履行记录](条文补录14045.lean#L1095) · [第 27 条 · 转引依据与办理记录](条文补录14070.lean#L442) · [第 28 条 · 机构身份与应办事项记录](条文补录14096.lean#L514) · [第 29 条 · 机构身份与应办事项记录](条文补录14096.lean#L532) · [第 30 条 · 处分对象与直接责任核对](条文补录14039.lean#L363) · [第 31 条 · 责令事项及前提核对](条文补录14032.lean#L1667) · [第 32 条 · 责令事项及前提核对](条文补录14032.lean#L1685) · [第 33 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L154) · [第 34 条 · 责令事项及前提核对](条文补录14032.lean#L1703) · [第 35 条 · 赔偿和致损归属核对](条文补录14032.lean#L1721) · [第 36 条 · 何时开始施行](条文补录14202.lean#L255) |
| [广西壮族自治区水路运输管理条例](原文/广西壮族自治区水路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1577) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L207) · [第 3 条 · 适用语境与履行义务](条文补录14135.lean#L657) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L550) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L568) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L586) · [第 7 条 · 同一义务下的连续要求记录](条文补录14005.lean#L232) · [第 8 条 · 转引依据与办理记录](条文补录14070.lean#L458) · [第 9 条 · 应为事项正反记录核对](条文补录14025.lean#L252) · [10](广西壮族自治区水路运输管理条例.lean#L11) · [第 11 条 · 完整前件与应办分支](条文补录14028.lean#L1065) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1201) · [第 13 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L54) · [14](广西壮族自治区水路运输管理条例.lean#L32) · [第 15 条 · 择一事由的触发](条文补录14049.lean#L63) · [第 16 条 · 完整前件与应办分支](条文补录14028.lean#L1082) · [第 17 条 · 机构身份与应办事项记录](条文补录14096.lean#L604) · [第 18 条 · 正向行为及其限定核对](条文补录14119.lean#L716) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1541) · [第 20 条 · 禁令中的两个并列分支](条文补录14103.lean#L192) · [第 21 条 · 工作措施与目标分列核对](条文补录14110.lean#L1361) · [第 22 条 · 转引依据与办理记录](条文补录14070.lean#L474) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L622) · [第 24 条 · 义务限定核对·共同参与](条文补录14118.lean#L222) · [第 25 条 · 择一事由的触发](条文补录14049.lean#L80) · [第 26 条 · 同一记录办理事项核对](条文补录14007.lean#L219) · [第 27 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L894) · [第 28 条 · 处理依据转引核对](条文补录14032.lean#L1739) · [第 29 条 · 列举情形择一核对](条文补录14010.lean#L207) · [第 30 条 · 责令事项及前提核对](条文补录14032.lean#L1757) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1218) · [第 32 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L58) · [第 33 条 · 何时开始施行](条文补录14202.lean#L269) |
| [广西壮族自治区河道管理规定](原文/广西壮族自治区河道管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e) | 42 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L506) · [第 3 条 · 并列工作原则逐项记录](条文补录14114.lean#L148) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L640) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L658) · [第 6 条 · 可选行为记录](条文补录14102.lean#L449) · [第 7 条 · 报请批准或通过与结果记录](条文补录14126.lean#L98) · [第 8 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L129) · [第 9 条 · 并列主体的禁止行为](条文补录14116.lean#L401) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L78) · [第 11 条 · 适用语境与履行义务](条文补录14135.lean#L674) · [第 12 条 · 适用语境与禁止行为](条文补录14135.lean#L691) · [第 13 条 · 责令事项及前提核对](条文补录14032.lean#L1775) · [第 14 条 · 主语或事项与履行记录](条文补录14045.lean#L1113) · [第 15 条 · 报请批准或通过与结果记录](条文补录14126.lean#L115) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L893) · [第 17 条 · 义务中的两项关联记录](条文补录14065.lean#L46) · [第 18 条 · 义务和禁令分句分别核对](条文补录14144.lean#L668) · [第 19 条 · 同句分段核对权利与义务](条文补录14105.lean#L1164) · [第 20 条 · 适用语境与履行义务](条文补录14135.lean#L708) · [第 21 条 · 适用语境与履行义务](条文补录14135.lean#L725) · [第 22 条 · 必经手续要求](条文补录14812.lean#L13) · [第 23 条 · 适用语境与履行义务](条文补录14135.lean#L742) · [24](广西壮族自治区河道管理规定.lean#L11) · [25](广西壮族自治区河道管理规定.lean#L44) · [第 26 条 · 正向行为及其限定核对](条文补录14119.lean#L732) · [第 27 条 · 适用语境与履行义务](条文补录14135.lean#L759) · [第 28 条 · 指定事件之后的办理记录](条文补录14052.lean#L794) · [第 29 条 · 指定主体实际经办的核对](条文补录14081.lean#L95) · [第 30 条 · 并列主体的禁止行为](条文补录14116.lean#L416) · [第 31 条 · 条件许可行为](条文补录14109.lean#L51) · [第 32 条 · 列举行为择一核对](条文补录14010.lean#L221) · [第 33 条 · 条件许可行为](条文补录14109.lean#L64) · [第 34 条 · 首项核对列明范围](条文补录17501.lean#L516) · [第 35 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L164) · [第 36 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L181) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1235) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L1793) · [第 39 条 · 责令停止事项核对](条文补录14035.lean#L176) · [第 40 条 · 处分对象及认定核对](条文补录14033.lean#L11) · [第 41 条 · 处理依据转引核对](条文补录14033.lean#L29) · [第 42 条 · 何时开始施行](条文补录14202.lean#L283) |
| [广西壮族自治区河道采砂管理条例](原文/广西壮族自治区河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1595) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L521) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L809) · [第 4 条 · 适用语境与履行义务](条文补录14135.lean#L776) · [第 5 条 · 机构身份与职责记录](条文补录14829.lean#L118) · [第 6 条 · 两项禁止](条文补录14016.lean#L27) · [第 7 条 · 规定要求核对](条文补录14139.lean#L52) · [第 8 条 · 经准许或通过后的事项时序](条文补录14122.lean#L48) · [第 9 条 · 机构身份与应办事项记录](条文补录14096.lean#L676) · [第 10 条 · 逐项要求的履行记录](条文补录14049.lean#L97) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1134) · [12](广西壮族自治区河道采砂管理条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L694) · [第 14 条 · 指定主体实际经办的核对](条文补录14081.lean#L112) · [第 15 条 · 明列经办方与办理记录](条文补录14002.lean#L357) · [第 16 条 · 机构身份与应办事项记录](条文补录14096.lean#L712) · [17](广西壮族自治区河道采砂管理条例.lean#L34) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L605) · [第 19 条 · 机构身份与应办事项记录](条文补录14096.lean#L730) · [第 20 条 · 机构身份与应办事项记录](条文补录14096.lean#L748) · [第 21 条 · 并列主体的禁止行为](条文补录14116.lean#L431) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L129) · [第 23 条 · 按项核对办理要求](条文补录14061.lean#L896) · [第 24 条 · 未办手续禁止分支](条文补录14812.lean#L27) · [第 25 条 · 并列主体的行为义务](条文补录14116.lean#L446) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L353) · [第 27 条 · 机构身份与应办事项记录](条文补录14096.lean#L766) · [第 28 条 · 列举事项的分项归属](条文补录14049.lean#L114) · [第 29 条 · 指定主体实际经办的核对](条文补录14081.lean#L146) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L623) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L198) · [第 32 条 · 处理依据转引核对](条文补录14033.lean#L47) · [第 33 条 · 责令事项及前提核对](条文补录14033.lean#L65) · [第 34 条 · 处罚条件及认定核对](条文补录14033.lean#L83) · [第 35 条 · 责令事项及前提核对](条文补录14033.lean#L101) · [第 36 条 · 责令停止事项核对](条文补录14035.lean#L191) · [第 37 条 · 责令限期改正事项核对](条文补录14035.lean#L206) · [第 38 条 · 责令事项及前提核对](条文补录14033.lean#L119) · [第 39 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L172) · [第 40 条 · 责令事项及前提核对](条文补录14033.lean#L137) · [第 41 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1151) · [第 42 条 · 完整引文语境下的履行义务](条文补录17801.lean#L371) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L408) · [第 44 条 · 何时开始施行](条文补录14202.lean#L297) |
| [广西壮族自治区法律援助条例](原文/广西壮族自治区法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1613) · [第 2 条 · 并列工作原则逐项记录](条文补录14114.lean#L165) · [第 3 条 · 机构身份与应办事项记录](条文补录14096.lean#L784) · [第 4 条 · 明示公共机构与工作事项核对](条文补录15005.lean#L46) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L802) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L1558) · [第 7 条 · 机构身份与应办事项记录](条文补录14096.lean#L820) · [第 8 条 · 指定主体共同办理的核对](条文补录14081.lean#L163) · [第 9 条 · 机构身份与应办事项记录](条文补录14096.lean#L838) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L180) · [第 11 条 · 适用语境与履行义务](条文补录14135.lean#L793) · [第 12 条 · 转引依据与办理记录](条文补录14070.lean#L490) · [第 13 条 · 逐项权限核对](条文补录14083.lean#L44) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1252) · [第 15 条 · 指定主体实际经办的核对](条文补录14081.lean#L197) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1269) · [第 17 条 · 完整前件与可选分支](条文补录14028.lean#L1099) · [第 18 条 · 完整引文语境下的选择办理](条文补录17801.lean#L389) · [第 19 条 · 完整前件与可选分支](条文补录14028.lean#L1116) · [20](广西壮族自治区法律援助条例.lean#L11) · [第 21 条 · 可选行为记录](条文补录14830.lean#L12) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1286) · [23](广西壮族自治区法律援助条例.lean#L38) · [第 24 条 · 适用语境与履行义务](条文补录14601.lean#L62) · [第 25 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L96) · [第 26 条 · 择一事由的触发](条文补录14049.lean#L131) · [第 27 条 · 同句分段核对义务与义务](条文补录14105.lean#L1182) · [第 28 条 · 工作措施与目标分列核对](条文补录14832.lean#L69) · [第 29 条 · 机构身份与应办事项记录](条文补录14096.lean#L856) · [第 30 条 · 机构身份与可选事项记录](条文补录14096.lean#L874) · [第 31 条 · 指定主体共同办理的核对](条文补录14081.lean#L214) · [第 32 条 · 完整前件与应办分支](条文补录14028.lean#L1133) · [第 33 条 · 列举事项的分项归属](条文补录14049.lean#L148) · [第 34 条 · 机构身份与应办事项记录](条文补录14096.lean#L892) · [第 35 条 · 机构身份与应办事项记录](条文补录14096.lean#L910) · [第 36 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L426) · [第 37 条 · 何时开始施行](条文补录14202.lean#L311) |
| [广西壮族自治区法治宣传教育条例](原文/广西壮族自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1631) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L536) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L249) · [第 4 条 · 适用语境与履行义务](条文补录14135.lean#L810) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1303) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L928) · [第 7 条 · 机构身份与应办事项记录](条文补录14096.lean#L946) · [第 8 条 · 机构身份与应办事项记录](条文补录14096.lean#L964) · [第 9 条 · 指定事件之后的办理记录](条文补录14052.lean#L810) · [第 10 条 · 机构身份与应办事项记录](条文补录14096.lean#L982) · [第 11 条 · 主语或事项与履行记录](条文补录14045.lean#L1131) · [第 12 条 · 机构身份与应办事项记录](条文补录14096.lean#L1000) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L1018) · [第 14 条 · 机构身份与应办事项记录](条文补录14096.lean#L1036) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L300) · [第 16 条 · 机构身份与应办事项记录](条文补录14096.lean#L1054) · [第 17 条 · 机构身份与应办事项记录](条文补录14096.lean#L1072) · [第 18 条 · 机构身份与应办事项记录](条文补录14096.lean#L1090) · [第 19 条 · 明列依据与办理记录核对](条文补录14003.lean#L71) · [第 20 条 · 机构身份与应办事项记录](条文补录14096.lean#L1108) · [第 21 条 · 机构身份与应办事项记录](条文补录14096.lean#L1126) · [第 22 条 · 同一义务下的连续要求记录](条文补录14005.lean#L266) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L1144) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L1162) · [第 25 条 · 机构身份与应办事项记录](条文补录14096.lean#L1180) · [26](广西壮族自治区法治宣传教育条例.lean#L11) · [第 27 条 · 机构身份与应办事项记录](条文补录14096.lean#L1198) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L366) · [第 29 条 · 机构身份与应办事项记录](条文补录14096.lean#L1216) · [第 30 条 · 加强工作力度核对](条文补录14108.lean#L169) · [第 31 条 · 机构身份与应办事项记录](条文补录14096.lean#L1234) · [第 32 条 · 机构身份与应办事项记录](条文补录14096.lean#L1252) · [第 33 条 · 机构身份与应办事项记录](条文补录14096.lean#L1270) · [第 34 条 · 机构身份与应办事项记录](条文补录14096.lean#L1288) · [第 35 条 · 同一义务下的连续要求记录](条文补录14005.lean#L283) · [第 36 条 · 机构身份与应办事项记录](条文补录14096.lean#L1306) · [第 37 条 · 适用语境与履行义务](条文补录14135.lean#L827) · [第 38 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L1200) · [第 39 条 · 同一义务下的连续要求记录](条文补录14005.lean#L300) · [第 40 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 41 条 · 机构身份与应办事项记录](条文补录14096.lean#L1324) · [42](广西壮族自治区法治宣传教育条例.lean#L30) · [第 43 条 · 机构身份与应办事项记录](条文补录14096.lean#L1342) · [第 44 条 · 机构身份与可选事项记录](条文补录14096.lean#L1360) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L402) · [第 46 条 · 责令事项及前提核对](条文补录14033.lean#L155) · [第 47 条 · 责令事项及前提核对](条文补录14033.lean#L173) · [第 48 条 · 完整前件与应办分支](条文补录14028.lean#L1150) · [第 49 条 · 何时开始施行](条文补录14202.lean#L325) |
| [广西壮族自治区海上搜寻救助条例](原文/广西壮族自治区海上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录14044.lean#L48) · [第 2 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 3 条 · 直接适用与事项核对](条文补录14011.lean#L221) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L231) · [第 6 条 · 正向行为及其限定核对](条文补录14119.lean#L748) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1575) · [第 9 条 · 指定主体实际经办的核对](条文补录14081.lean#L248) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L1592) · [第 11 条 · 择一事由和适用性核对](条文补录14084.lean#L100) · [第 12 条 · 前件合读与履行义务](条文补录15303.lean#L911) · [第 13 条 · 并列主体的禁止行为](条文补录14116.lean#L461) · [第 14 条 · 适用语境与履行义务](条文补录14135.lean#L844) · [第 15 条 · 指定主体实际经办的核对](条文补录14081.lean#L265) · [第 16 条 · 应为事项正反记录核对](条文补录14025.lean#L272) · [第 17 条 · 完整前件与应办分支](条文补录14028.lean#L1167) · [第 18 条 · 适用语境与履行义务](条文补录14135.lean#L861) · [第 19 条 · 完整前件与应办分支](条文补录14028.lean#L1184) · [第 20 条 · 同句分段核对可选行为与可选行为](条文补录14105.lean#L1218) · [第 21 条 · 机构身份与应办事项记录](条文补录14096.lean#L1378) · [第 22 条 · 适用语境与禁止行为](条文补录14135.lean#L878) · [第 23 条 · 完整前件与适用依据分支](条文补录14028.lean#L1201) · [第 24 条 · 适用语境与履行义务](条文补录14135.lean#L895) · [第 25 条 · 按项核对办理要求](条文补录14061.lean#L913) · [第 26 条 · 机构身份与应办事项记录](条文补录14096.lean#L1396) · [第 27 条 · 同一义务下的连续要求记录](条文补录14005.lean#L317) · [28](广西壮族自治区海上搜寻救助条例.lean#L11) · [29](广西壮族自治区海上搜寻救助条例.lean#L26) · [第 30 条 · 同版引条前件](条文补录14811.lean#L12) · [第 31 条 · 列举情形择一核对](条文补录14010.lean#L235) · [第 32 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L767) · [第 33 条 · 处分对象及认定核对](条文补录14033.lean#L191) · [第 34 条 · 何时开始施行](条文补录14202.lean#L339) |
| [广西壮族自治区海域使用管理条例](原文/广西壮族自治区海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1649) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L207) · [第 3 条 · 机构身份与应办事项记录](条文补录14096.lean#L1414) · [第 4 条 · 机构身份与职责记录](条文补录14096.lean#L1432) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L1450) · [第 6 条 · 指定事件之后的办理记录](条文补录14052.lean#L826) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1168) · [第 8 条 · 同一义务下的连续要求记录](条文补录14005.lean#L334) · [第 9 条 · 完整前件与应办分支](条文补录14028.lean#L1218) · [第 10 条 · 按明文援引核对办理](条文补录14125.lean#L88) · [第 11 条 · 同句分段核对义务与义务](条文补录14105.lean#L1236) · [12](广西壮族自治区海域使用管理条例.lean#L11) · [第 13 条 · 完整前件与应办分支](条文补录14028.lean#L1235) · [第 14 条 · 完整前件与应办分支](条文补录14028.lean#L1252) · [第 15 条 · 完整前件与应办分支](条文补录14028.lean#L1269) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L912) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1185) · [第 18 条 · 指定主体实际经办的核对](条文补录14081.lean#L282) · [第 19 条 · 完整前件与应办分支](条文补录14028.lean#L1286) · [第 20 条 · 完整前件与应办分支](条文补录14028.lean#L1303) · [第 21 条 · 指定事件之后的办理记录](条文补录14052.lean#L842) · [第 22 条 · 转引依据与办理记录](条文补录14070.lean#L506) · [第 23 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L930) · [第 24 条 · 适用语境与禁止行为](条文补录14135.lean#L912) · [第 25 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L192) · [第 26 条 · 可选行为及其限定核对](条文补录14119.lean#L764) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L929) · [第 28 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1254) · [第 29 条 · 完整前件与可选分支](条文补录14028.lean#L1320) · [第 30 条 · 触发事实下的义务记录](条文补录14051.lean#L200) · [第 31 条 · 指定事件之后的办理记录](条文补录14052.lean#L858) · [第 32 条 · 完整前件与应办分支](条文补录14028.lean#L1337) · [第 33 条 · 完整前件与应办分支](条文补录14028.lean#L1354) · [34](广西壮族自治区海域使用管理条例.lean#L36) · [第 35 条 · 条件与行为同案核对](条文补录14085.lean#L161) · [第 36 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L948) · [第 37 条 · 转引依据与办理记录](条文补录14070.lean#L522) · [第 38 条 · 机构身份与应办事项记录](条文补录14096.lean#L1468) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L209) · [第 40 条 · 同版引条前件](条文补录14022.lean#L246) · [第 41 条 · 责令限期改正事项核对](条文补录14035.lean#L221) · [第 42 条 · 按项核对择一事由](条文补录14061.lean#L930) · [第 43 条 · 自治区临时海域使用证](条文补录41002.lean#L6) · [第 44 条 · 何时开始施行](条文补录14202.lean#L353) |
| [广西壮族自治区海洋环境保护条例](原文/广西壮族自治区海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1667) · [第 2 条 · 转引依据与办理记录](条文补录14070.lean#L538) · [第 3 条 · 机构身份与应办事项记录](条文补录14096.lean#L1486) · [第 4 条 · 义务中的两项关联记录](条文补录14065.lean#L63) · [第 5 条 · 义务履行逐份记录核对](条文补录14123.lean#L228) · [第 6 条 · 适用语境与履行义务](条文补录14135.lean#L929) · [第 7 条 · 机构身份与应办事项记录](条文补录14096.lean#L1504) · [第 8 条 · 转引依据与办理记录](条文补录14070.lean#L554) · [第 9 条 · 会同机构与办理环节](条文补录14062.lean#L26) · [第 10 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L296) · [第 11 条 · 机构身份与应办事项记录](条文补录14096.lean#L1522) · [第 12 条 · 另有规定例外核对](条文补录14055.lean#L101) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L1609) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L317) · [第 15 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L215) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L947) · [第 17 条 · 条件与行为同案核对](条文补录14085.lean#L176) · [第 18 条 · 指定主体实际经办的核对](条文补录14081.lean#L299) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L572) · [第 20 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1272) · [第 21 条 · 适用语境与履行义务](条文补录14135.lean#L946) · [第 22 条 · 及时办理](条文补录14115.lean#L104) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L1540) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L1558) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L965) · [第 26 条 · 责令事项及前提核对](条文补录14033.lean#L227) · [第 27 条 · 适用语境与履行义务](条文补录14135.lean#L963) · [第 28 条 · 机构身份与应办事项记录](条文补录14096.lean#L1576) · [第 29 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1290) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L983) · [31](广西壮族自治区海洋环境保护条例.lean#L11) · [第 32 条 · 适用语境与履行义务](条文补录14135.lean#L980) · [第 33 条 · 并列主体的行为义务](条文补录14116.lean#L476) · [第 34 条 · 条件与行为同案核对](条文补录14085.lean#L191) · [第 35 条 · 主语或事项与履行记录](条文补录14045.lean#L1149) · [第 36 条 · 适用语境与履行义务](条文补录14135.lean#L997) · [第 37 条 · 同句分段核对义务与可选行为](条文补录14105.lean#L1308) · [38](广西壮族自治区海洋环境保护条例.lean#L28) · [第 39 条 · 责令事项及前提核对](条文补录14033.lean#L245) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L785) · [第 41 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L190) · [第 42 条 · 刑事责任分支](条文补录14127.lean#L325) · [第 43 条 · 处分对象与直接责任核对](条文补录14039.lean#L379) · [第 44 条 · 处理依据转引核对](条文补录14033.lean#L263) · [第 45 条 · 何时开始施行](条文补录14202.lean#L367) |
| [广西壮族自治区消费者权益保护条例](原文/广西壮族自治区消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482) | 66 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1685) · [第 2 条 · 适用语境与履行义务](条文补录14135.lean#L1014) · [第 3 条 · 适用语境与履行义务](条文补录14135.lean#L1031) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L1594) · [第 5 条 · 并列主体的权利行使](条文补录14116.lean#L491) · [第 6 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 7 条 · 完整前件与应办分支](条文补录14028.lean#L1371) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L419) · [第 9 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L966) · [第 10 条 · 正向行为及其限定核对](条文补录14119.lean#L780) · [第 11 条 · 适用语境与履行义务](条文补录14135.lean#L1048) · [第 12 条 · 完整前件与应办分支](条文补录14028.lean#L1388) · [第 13 条 · 完整前件与应办分支](条文补录14028.lean#L1405) · [第 14 条 · 适用语境与履行义务](条文补录14135.lean#L1065) · [第 15 条 · 同一义务下的连续要求记录](条文补录14005.lean#L351) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L407) · [第 17 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1326) · [第 18 条 · 触发事实下的义务记录](条文补录14051.lean#L217) · [第 19 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L984) · [第 20 条 · 触发事实下的可选路径记录](条文补录14051.lean#L234) · [第 21 条 · 单项禁止记录核对](条文补录14013.lean#L152) · [第 22 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1344) · [第 23 条 · 择一事由和适用性核对](条文补录14084.lean#L116) · [第 24 条 · 转引依据与办理记录](条文补录14070.lean#L570) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L1001) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L1019) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L1037) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L1055) · [第 29 条 · 机构身份与应办事项记录](条文补录14096.lean#L1612) · [第 30 条 · 择一事由和适用性核对](条文补录14084.lean#L134) · [第 31 条 · 同句分段核对义务与义务](条文补录14105.lean#L1362) · [第 32 条 · 机构身份与应办事项记录](条文补录14096.lean#L1630) · [第 33 条 · 另有规定例外核对](条文补录14055.lean#L116) · [第 34 条 · 赔偿和致损归属核对](条文补录14033.lean#L281) · [第 35 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1380) · [第 36 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1398) · [第 37 条 · 机构身份与应办事项记录](条文补录14096.lean#L1648) · [第 38 条 · 转引依据与办理记录](条文补录14070.lean#L586) · [第 39 条 · 完整前件与应办分支](条文补录14028.lean#L1422) · [第 40 条 · 逐项禁止与行为发生核对](条文补录14084.lean#L158) · [第 41 条 · 前件合读与履行义务](条文补录15303.lean#L1073) · [第 42 条 · 计量要求的包含式下限](条文补录14075.lean#L95) · [第 43 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1416) · [第 44 条 · 义务和义务分句分别核对](条文补录14144.lean#L684) · [第 45 条 · 择一事由的触发](条文补录14049.lean#L165) · [第 46 条 · 适用语境与履行义务](条文补录14135.lean#L1082) · [47](广西壮族自治区消费者权益保护条例.lean#L11) · [第 48 条 · 前件合读与履行义务](条文补录15303.lean#L1091) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1202) · [第 50 条 · 机构身份与应办事项记录](条文补录14096.lean#L1666) · [第 51 条 · 可选行为逐份记录核对](条文补录14123.lean#L246) · [第 52 条 · 加强工作力度核对](条文补录14108.lean#L182) · [第 53 条 · 条件下的两项禁止](条文补录14016.lean#L40) · [第 54 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1002) · [第 55 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1020) · [56](广西壮族自治区消费者权益保护条例.lean#L31) · [第 57 条 · 适用语境与选择办理](条文补录14135.lean#L1099) · [第 58 条 · 前件合读与选择办理](条文补录15303.lean#L1109) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1320) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1337) · [第 61 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L147) · [第 62 条 · 处罚条件及认定核对](条文补录14033.lean#L299) · [第 63 条 · 处罚条件及认定核对](条文补录14033.lean#L317) · [第 64 条 · 处分对象及认定核对](条文补录14033.lean#L335) · [第 65 条 · 转引依据与办理记录](条文补录14070.lean#L602) · [第 66 条 · 何时开始施行](条文补录14202.lean#L381) |
| [广西壮族自治区渔港渔业船舶管理条例](原文/广西壮族自治区渔港渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1703) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L444) · [第 3 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L171) · [第 4 条 · 办理场合与履行记录](条文补录14045.lean#L1167) · [5](广西壮族自治区渔港渔业船舶管理条例.lean#L11) · [第 6 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1434) · [第 7 条 · 完整前件与应办分支](条文补录14028.lean#L1439) · [第 8 条 · 适用语境与履行义务](条文补录14135.lean#L1116) · [第 9 条 · 并列主体的禁止行为](条文补录14116.lean#L506) · [第 10 条 · 同一义务下的连续要求记录](条文补录14005.lean#L368) · [11](广西壮族自治区渔港渔业船舶管理条例.lean#L27) · [第 12 条 · 适用语境与履行义务](条文补录14135.lean#L1133) · [第 13 条 · 赔偿和致损归属核对](条文补录14033.lean#L353) · [第 14 条 · 适用语境与履行义务](条文补录14135.lean#L1150) · [第 15 条 · 报请议决环节与受文机关](条文补录29201.lean#L80) · [第 16 条 · 向特定机关报告或申请](条文补录29201.lean#L98) · [第 17 条 · 禁止行为与对象同案核对](条文补录14119.lean#L796) · [第 18 条 · 直接禁止行为](条文补录14128.lean#L169) · [第 19 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L313) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1354) · [第 21 条 · 转引依据与办理记录](条文补录14070.lean#L618) · [第 22 条 · 完整前件与应办分支](条文补录14028.lean#L1456) · [第 23 条 · 明示必要前提与行为顺序](条文补录23301.lean#L72) · [第 24 条 · 主语或事项与履行记录](条文补录14045.lean#L1185) · [第 25 条 · 明列依据与办理记录核对](条文补录14003.lean#L86) · [第 26 条 · 直接禁止行为](条文补录14128.lean#L182) · [第 27 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L208) · [第 28 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L226) · [第 29 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L244) · [第 30 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L262) · [第 31 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L280) · [第 32 条 · 处罚条件及认定核对](条文补录14033.lean#L371) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L803) · [第 34 条 · 责任承担和处理环节的核对](条文补录32302.lean#L38) · [第 35 条 · 机关承办候选逐项核对](条文补录14087.lean#L26) · [第 36 条 · 刑事责任分支](条文补录14127.lean#L338) · [第 37 条 · 何时开始施行](条文补录14202.lean#L395) |
| [广西壮族自治区港口条例](原文/广西壮族自治区港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1721) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L551) · [第 3 条 · 行动合法性核对](条文补录14120.lean#L39) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L1684) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L1702) · [第 6 条 · 两项措施逐项核对](条文补录14110.lean#L1380) · [第 7 条 · 分工和事项分别核对](条文补录14818.lean#L10) · [第 8 条 · 适用语境与履行义务](条文补录14135.lean#L1167) · [第 9 条 · 指定主体实际经办的核对](条文补录14081.lean#L316) · [第 10 条 · 指定事件之后的办理记录](条文补录14052.lean#L874) · [第 11 条 · 指定事件之后的办理记录](条文补录14052.lean#L890) · [第 12 条 · 转引依据与办理记录](条文补录14070.lean#L634) · [13](广西壮族自治区港口条例.lean#L11) · [14](广西壮族自治区港口条例.lean#L36) · [第 15 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1452) · [第 16 条 · 指定事件之后的办理记录](条文补录14052.lean#L906) · [第 17 条 · 触发事实下的义务记录](条文补录14051.lean#L251) · [第 18 条 · 完整前件与应办分支](条文补录14028.lean#L1473) · [第 19 条 · 指定主体实际经办的核对](条文补录14081.lean#L333) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L1127) · [第 21 条 · 同一义务下的连续要求记录](条文补录14005.lean#L385) · [第 22 条 · 按项核对办理要求](条文补录14061.lean#L947) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L334) · [第 24 条 · 单项禁止记录核对](条文补录14013.lean#L172) · [第 25 条 · 适用语境与履行义务](条文补录14135.lean#L1184) · [第 26 条 · 义务中的两项关联记录](条文补录14065.lean#L80) · [第 27 条 · 列举事项的分项归属](条文补录14049.lean#L182) · [第 28 条 · 首项核对办理要求](条文补录17501.lean#L537) · [第 29 条 · 机构身份与应办事项记录](条文补录14096.lean#L1720) · [第 30 条 · 转引依据与办理记录](条文补录14070.lean#L650) · [第 31 条 · 明列依据与办理记录核对](条文补录14003.lean#L101) · [第 32 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L177) · [第 33 条 · 适用语境与履行义务](条文补录14135.lean#L1201) · [第 34 条 · 前件合读与履行义务](条文补录15303.lean#L1145) · [第 35 条 · 同句分段核对义务与义务](条文补录14105.lean#L1470) · [第 36 条 · 机构身份与应办事项记录](条文补录14096.lean#L1738) · [第 37 条 · 同句分段核对权利与可选行为](条文补录14105.lean#L1488) · [第 38 条 · 机构身份与应办事项记录](条文补录14096.lean#L1756) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L389) · [第 40 条 · 责令事项及前提核对](条文补录14033.lean#L407) · [第 41 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L1038) · [第 42 条 · 明列经办方与办理记录](条文补录14002.lean#L372) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L425) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L443) · [第 45 条 · 刑事责任分支](条文补录14127.lean#L351) · [第 46 条 · 何时开始施行](条文补录14202.lean#L409) |
| [广西壮族自治区湿地保护条例](原文/广西壮族自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L566) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 4 条 · 适用语境与履行义务](条文补录14135.lean#L1218) · [第 5 条 · 机构身份与应办事项记录](条文补录14096.lean#L1774) · [第 6 条 · 所据情况和办理记录](条文补录14014.lean#L318) · [第 7 条 · 机构身份与应办事项记录](条文补录14096.lean#L1792) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L10) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L28) · [第 10 条 · 完整引文语境下的行使权利](条文补录17801.lean#L425) · [第 11 条 · 制度运行与推行核对](条文补录14071.lean#L206) · [第 12 条 · 指定主体实际经办的核对](条文补录14081.lean#L350) · [第 13 条 · 指定事件之后的办理记录](条文补录14052.lean#L922) · [第 14 条 · 机构身份与应办事项记录](条文补录14097.lean#L46) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L589) · [第 16 条 · 适用语境与履行义务](条文补录14135.lean#L1235) · [17](广西壮族自治区湿地保护条例.lean#L11) · [第 18 条 · 机构身份与应办事项记录](条文补录14097.lean#L64) · [第 19 条 · 转引依据与办理记录](条文补录15004.lean#L26) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 21 条 · 指定事件之后的办理记录](条文补录14052.lean#L938) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L367) · [23](广西壮族自治区湿地保护条例.lean#L26) · [第 24 条 · 适用语境与履行义务](条文补录14135.lean#L1252) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L82) · [第 26 条 · 指定主体实际经办的核对](条文补录14081.lean#L384) · [第 27 条 · 机构身份与应办事项记录](条文补录14097.lean#L100) · [第 28 条 · 指定主体共同办理的核对](条文补录14081.lean#L401) · [第 29 条 · 层级履行核对](条文补录14057.lean#L58) · [第 30 条 · 机构身份与应办事项记录](条文补录14097.lean#L118) · [第 31 条 · 适用语境与禁止行为](条文补录14135.lean#L1269) · [第 32 条 · 同句分段核对义务与义务](条文补录14105.lean#L1506) · [第 33 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1524) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L641) · [第 35 条 · 前件合读与履行义务](条文补录15303.lean#L1163) · [第 36 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1371) · [第 37 条 · 处理依据转引核对](条文补录14033.lean#L461) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1388) · [第 39 条 · 列举行为择一核对](条文补录14010.lean#L249) · [第 40 条 · 何时开始施行](条文补录14202.lean#L423) |
| [广西壮族自治区漓江流域生态环境保护条例](原文/广西壮族自治区漓江流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177) | 81 | [第 1 条 · 制定目的与明列依据核对](条文补录14046.lean#L1739) · [第 2 条 · 适用语境与履行义务](条文补录14135.lean#L1286) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 4 条 · 机构身份与职责记录](条文补录14097.lean#L136) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L418) · [第 6 条 · 单独分句中的选择办理](条文补录16401.lean#L659) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L154) · [第 8 条 · 完整前件与应办分支](条文补录14028.lean#L1490) · [第 9 条 · 可选行为记录](条文补录14102.lean#L468) · [第 10 条 · 工作措施与目标分列核对](条文补录14110.lean#L1399) · [第 11 条 · 同一义务下的连续要求记录](条文补录14005.lean#L402) · [第 12 条 · 同句分段核对义务与义务](条文补录14105.lean#L1542) · [第 13 条 · 主语或事项与履行记录](条文补录14045.lean#L1203) · [第 14 条 · 适用语境与履行义务](条文补录14135.lean#L1303) · [第 15 条 · 工作措施与目标分列核对](条文补录14110.lean#L1418) · [第 16 条 · 明示义务主体与共同条件](条文补录27201.lean#L387) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L1181) · [第 18 条 · 同一记录办理事项核对](条文补录14007.lean#L235) · [第 19 条 · 可选行为记录](条文补录14102.lean#L487) · [第 20 条 · 漓江公益林管理范围](条文补录41003.lean#L6) · [第 21 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1219) · [第 22 条 · 与字限定与同案行为核对](条文补录14018.lean#L146) · [第 23 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1236) · [第 24 条 · 经准许或通过后的事项时序](条文补录14122.lean#L67) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L172) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1405) · [第 27 条 · 适用语境与履行义务](条文补录14135.lean#L1320) · [第 28 条 · 适用语境与履行义务](条文补录14135.lean#L1337) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L677) · [第 30 条 · 适用语境与履行义务](条文补录14135.lean#L1354) · [第 31 条 · 对字限定与同案行为核对](条文补录14018.lean#L161) · [第 32 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1560) · [第 33 条 · 机构身份与应办事项记录](条文补录14097.lean#L190) · [第 34 条 · 明示规范层次和符合性](条文补录34601.lean#L30) · [第 35 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L92) · [36](广西壮族自治区漓江流域生态环境保护条例.lean#L11) · [第 37 条 · 适用语境与履行义务](条文补录14135.lean#L1371) · [第 38 条 · 直接禁止行为](条文补录14128.lean#L195) · [第 39 条 · 直接禁止行为](条文补录14128.lean#L208) · [第 40 条 · 正向行为及其限定核对](条文补录14119.lean#L812) · [第 41 条 · 义务和禁令分句分别核对](条文补录14144.lean#L700) · [第 42 条 · 同一义务下的连续要求记录](条文补录14005.lean#L419) · [第 43 条 · 适用语境与履行义务](条文补录14135.lean#L1388) · [第 44 条 · 同句分段核对禁止与义务](条文补录14105.lean#L1578) · [第 45 条 · 适用语境与履行义务](条文补录14135.lean#L1405) · [第 46 条 · 适用语境与履行义务](条文补录14135.lean#L1422) · [第 47 条 · 机构身份与应办事项记录](条文补录14097.lean#L208) · [第 48 条 · 主语或事项与履行记录](条文补录14045.lean#L1221) · [第 49 条 · 触发事实下的禁令记录](条文补录14051.lean#L268) · [50](广西壮族自治区漓江流域生态环境保护条例.lean#L35) · [第 51 条 · 适用语境与履行义务](条文补录14135.lean#L1439) · [第 52 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1596) · [第 53 条 · 责令事项及前提核对](条文补录14033.lean#L479) · [第 54 条 · 机构身份与应办事项记录](条文补录14097.lean#L226) · [第 55 条 · 直接禁止行为](条文补录14128.lean#L221) · [第 56 条 · 适用语境与履行义务](条文补录14135.lean#L1456) · [第 57 条 · 机构身份与应办事项记录](条文补录14097.lean#L244) · [第 58 条 · 义务和禁令分句分别核对](条文补录14144.lean#L716) · [第 59 条 · 同句分段核对义务与义务](条文补录14105.lean#L1614) · [第 60 条 · 义务和禁令分句分别核对](条文补录14144.lean#L732) · [第 61 条 · 同一义务下的连续要求记录](条文补录14005.lean#L436) · [第 62 条 · 机构身份与应办事项记录](条文补录14097.lean#L262) · [第 63 条 · 机构身份与应办事项记录](条文补录14097.lean#L280) · [第 64 条 · 同一义务下的连续要求记录](条文补录14005.lean#L453) · [第 65 条 · 工作措施与目标分列核对](条文补录14110.lean#L1437) · [第 66 条 · 同句分段核对义务与义务](条文补录14105.lean#L1632) · [第 67 条 · 处理依据转引核对](条文补录14033.lean#L497) · [第 68 条 · 责令事项及前提核对](条文补录14033.lean#L515) · [第 69 条 · 责令事项及前提核对](条文补录14033.lean#L533) · [第 70 条 · 责令事项及前提核对](条文补录14033.lean#L551) · [第 71 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L232) · [第 72 条 · 完整前件与可选分支](条文补录14028.lean#L1507) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L821) · [第 74 条 · 处罚条件及认定核对](条文补录14033.lean#L569) · [第 75 条 · 责令事项及前提核对](条文补录14033.lean#L587) · [第 76 条 · 责令事项及前提核对](条文补录14033.lean#L605) · [第 77 条 · 责令事项及前提核对](条文补录14033.lean#L623) · [第 78 条 · 责令事项及前提核对](条文补录14033.lean#L641) · [第 79 条 · 责令事项核对](条文补录14124.lean#L26) · [第 80 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L839) · [第 81 条 · 何时开始施行](条文补录14202.lean#L437) |
| [广西壮族自治区烟草专卖管理条例](原文/广西壮族自治区烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1757) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L462) · [第 3 条 · 适用语境与履行义务](条文补录14135.lean#L1473) · [第 4 条 · 适用语境与履行义务](条文补录14135.lean#L1490) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L298) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L316) · [第 7 条 · 主语或事项与履行记录](条文补录14045.lean#L1239) · [第 8 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L330) · [第 9 条 · 正向行为及其限定核对](条文补录14119.lean#L828) · [第 10 条 · 指定事件之后的办理记录](条文补录14052.lean#L954) · [第 11 条 · 同句分段核对义务与禁止](条文补录14105.lean#L1650) · [第 12 条 · 机构身份与职责记录](条文补录14097.lean#L334) · [第 13 条 · 适用语境与履行义务](条文补录14135.lean#L1507) · [第 14 条 · 指定主体实际经办的核对](条文补录14081.lean#L435) · [第 15 条 · 并列主体的行为义务](条文补录14116.lean#L521) · [第 16 条 · 适用语境与履行义务](条文补录14135.lean#L1524) · [第 17 条 · 对应履行行为与禁止行为](条文补录14078.lean#L54) · [第 18 条 · 禁止行为与对象同案核对](条文补录14119.lean#L844) · [第 19 条 · 机构身份与禁止事项记录](条文补录14097.lean#L352) · [第 20 条 · 直接禁止行为](条文补录14128.lean#L234) · [第 21 条 · 完整前件与应办分支](条文补录14028.lean#L1524) · [第 22 条 · 完整前件与应办分支](条文补录14028.lean#L1541) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1253) · [第 24 条 · 义务中的两个备选分支](条文补录14103.lean#L210) · [第 25 条 · 明列依据与办理记录核对](条文补录14003.lean#L116) · [26](广西壮族自治区烟草专卖管理条例.lean#L11) · [27](广西壮族自治区烟草专卖管理条例.lean#L35) · [第 28 条 · 转引依据与办理记录](条文补录14070.lean#L666) · [第 29 条 · 适用语境与履行义务](条文补录14135.lean#L1541) · [第 30 条 · 直接禁止行为](条文补录14128.lean#L247) · [第 31 条 · 适用语境与履行义务](条文补录14135.lean#L1558) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1422) · [第 33 条 · 指定主体实际经办的核对](条文补录14081.lean#L452) · [第 34 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1668) · [第 35 条 · 履行时间限定核对](条文补录14006.lean#L90) · [第 36 条 · 刑事责任分支](条文补录14838.lean#L13) · [第 37 条 · 责令事项及前提核对](条文补录14033.lean#L659) · [第 38 条 · 完整前件与应办分支](条文补录14028.lean#L1558) · [第 39 条 · 责令事项及前提核对](条文补录14033.lean#L677) · [第 40 条 · 责令事项及前提核对](条文补录14033.lean#L695) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L713) · [第 42 条 · 责令事项及前提核对](条文补录14033.lean#L731) · [第 43 条 · 刑事责任分支](条文补录14127.lean#L364) · [第 44 条 · 同版引条前件](条文补录14022.lean#L264) · [第 45 条 · 刑事责任分支](条文补录14127.lean#L377) · [第 46 条 · 同版引条前件](条文补录14022.lean#L282) · [第 47 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L83) · [第 48 条 · 责令事项及前提核对](条文补录14033.lean#L749) · [第 49 条 · 刑事责任分支](条文补录14127.lean#L390) · [第 50 条 · 刑事责任分支](条文补录14127.lean#L403) · [第 51 条 · 刑事责任分支](条文补录14127.lean#L416) · [第 52 条 · 责令事项及前提核对](条文补录14033.lean#L767) · [第 53 条 · 首项核对列明范围](条文补录17501.lean#L558) · [第 54 条 · 处分对象及认定核对](条文补录14033.lean#L785) · [第 55 条 · 完整前件与适用依据分支](条文补录14028.lean#L1575) · [第 56 条 · 何时开始施行](条文补录14202.lean#L451) |
| [广西壮族自治区燃气管理条例](原文/广西壮族自治区燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8) | 58 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L263) · [第 2 条 · 直接适用与事项核对](条文补录14011.lean#L235) · [第 3 条 · 适用语境与履行义务](条文补录14135.lean#L1575) · [第 4 条 · 机构身份与应办事项记录](条文补录14097.lean#L370) · [第 5 条 · 机构职责及分工核对](条文补录14827.lean#L11) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L1626) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L388) · [第 8 条 · 适用语境与履行义务](条文补录14135.lean#L1592) · [9](广西壮族自治区燃气管理条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14097.lean#L406) · [第 11 条 · 适用语境与履行义务](条文补录14135.lean#L1609) · [第 12 条 · 机构身份与应办事项记录](条文补录14097.lean#L424) · [第 13 条 · 指定事件之后的办理记录](条文补录14052.lean#L970) · [第 14 条 · 完整前件与应办分支](条文补录14028.lean#L1592) · [第 15 条 · 逐项履行和适用性核对](条文补录14084.lean#L176) · [第 16 条 · 义务和义务分句分别核对](条文补录14144.lean#L748) · [第 17 条 · 逐项要求的履行记录](条文补录14049.lean#L199) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1056) · [第 19 条 · 指定事件之后的办理记录](条文补录14052.lean#L986) · [第 20 条 · 列举前两项分别核对](条文补录14056.lean#L130) · [第 21 条 · 逐项履行和适用性核对](条文补录14084.lean#L195) · [22](广西壮族自治区燃气管理条例.lean#L27) · [第 23 条 · 适用语境与履行义务](条文补录14135.lean#L1626) · [第 24 条 · 同句分段核对义务与义务](条文补录14105.lean#L1686) · [第 25 条 · 建立与健全事项](条文补录14076.lean#L116) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L1199) · [第 27 条 · 首项核对办理要求](条文补录17501.lean#L579) · [第 28 条 · 完整前件与应办分支](条文补录14028.lean#L1609) · [第 29 条 · 并列分句核对义务与禁止](条文补录16501.lean#L84) · [第 30 条 · 工作措施与目标分列核对](条文补录14110.lean#L1456) · [第 31 条 · 完整前件与应办分支](条文补录14028.lean#L1626) · [第 32 条 · 适用语境与履行义务](条文补录14135.lean#L1643) · [第 33 条 · 指定主体实际经办的核对](条文补录14081.lean#L469) · [第 34 条 · 指定主体实际经办的核对](条文补录14081.lean#L486) · [第 35 条 · 转引依据与办理记录](条文补录14070.lean#L682) · [第 36 条 · 主语或事项与履行记录](条文补录14045.lean#L1257) · [第 37 条 · 前件合读与履行义务](条文补录15303.lean#L1217) · [第 38 条 · 正向行为及其限定核对](条文补录14119.lean#L860) · [第 39 条 · 机构身份与应办事项记录](条文补录14097.lean#L442) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L1643) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L1660) · [第 42 条 · 机构身份与应办事项记录](条文补录14097.lean#L460) · [第 43 条 · 条件下的义务与禁止](条文补录14016.lean#L53) · [第 44 条 · 正向行为及其限定核对](条文补录14119.lean#L876) · [第 45 条 · 管道燃气设施保修期](条文补录38401.lean#L6) · [第 46 条 · 适用语境与履行义务](条文补录14135.lean#L1660) · [第 47 条 · 依明示要求办理](条文补录14058.lean#L38) · [第 48 条 · 前件和对应事项之同时办理](条文补录19501.lean#L422) · [第 49 条 · 机构身份与应办事项记录](条文补录14097.lean#L478) · [第 50 条 · 并列分句核对义务与义务](条文补录16501.lean#L102) · [第 51 条 · 机构身份与应办事项记录](条文补录14097.lean#L496) · [第 52 条 · 处理依据转引核对](条文补录14033.lean#L803) · [第 53 条 · 处分对象与直接责任核对](条文补录14039.lean#L395) · [第 54 条 · 列举行为择一核对](条文补录14010.lean#L263) · [第 55 条 · 刑事责任分支](条文补录14127.lean#L429) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1439) · [第 57 条 · 机构身份与应办事项记录](条文补录14097.lean#L514) · [第 58 条 · 何时开始施行](条文补录14202.lean#L465) |
| [广西壮族自治区爱国卫生条例](原文/广西壮族自治区爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351) | 62 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L250) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L581) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 4 条 · 机构身份与应办事项记录](条文补录14097.lean#L532) · [第 5 条 · 适用语境与履行义务](条文补录14135.lean#L1677) · [第 6 条 · 鼓励与支持事项](条文补录14038.lean#L26) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 8 条 · 转引依据与办理记录](条文补录14070.lean#L698) · [第 9 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 11 条 · 指定主体实际经办的核对](条文补录14081.lean#L503) · [第 12 条 · 机构身份与应办事项记录](条文补录14097.lean#L550) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L1235) · [第 14 条 · 机构身份与应办事项记录](条文补录14097.lean#L568) · [第 15 条 · 机构身份与应办事项记录](条文补录14097.lean#L586) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L1253) · [第 17 条 · 机构身份与应办事项记录](条文补录14097.lean#L604) · [18](广西壮族自治区爱国卫生条例.lean#L11) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 20 条 · 分工和事项分别核对](条文补录14042.lean#L115) · [第 21 条 · 指定主体实际经办的核对](条文补录14081.lean#L520) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L1456) · [第 23 条 · 机构身份与应办事项记录](条文补录14097.lean#L622) · [第 24 条 · 直接禁止行为](条文补录14128.lean#L260) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L640) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 27 条 · 义务和义务分句分别核对](条文补录14144.lean#L764) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L1271) · [第 29 条 · 机构身份与应办事项记录](条文补录14097.lean#L658) · [第 30 条 · 机构身份与应办事项记录](条文补录14097.lean#L676) · [第 31 条 · 机构身份与应办事项记录](条文补录14097.lean#L694) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 33 条 · 适用语境与履行义务](条文补录14135.lean#L1694) · [第 34 条 · 适用语境与履行义务](条文补录14136.lean#L11) · [第 35 条 · 义务履行逐份记录核对](条文补录14123.lean#L264) · [第 36 条 · 适用语境与履行义务](条文补录14136.lean#L28) · [第 37 条 · 适用语境与履行义务](条文补录14136.lean#L45) · [第 38 条 · 前件合读与履行义务](条文补录15303.lean#L1289) · [第 39 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L198) · [第 40 条 · 直接禁止行为](条文补录14839.lean#L52) · [第 41 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1270) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L1677) · [第 43 条 · 机构身份与应办事项记录](条文补录14097.lean#L712) · [第 44 条 · 机构身份与应办事项记录](条文补录14097.lean#L730) · [第 45 条 · 前件合读与履行义务](条文补录15303.lean#L1307) · [第 46 条 · 前件合读与履行义务](条文补录15303.lean#L1325) · [第 47 条 · 前件合读与履行义务](条文补录15303.lean#L1343) · [第 48 条 · 前件合读与履行义务](条文补录15303.lean#L1361) · [第 49 条 · 前件合读与履行义务](条文补录15303.lean#L1379) · [第 50 条 · 完整引文语境下的履行义务](条文补录17801.lean#L443) · [第 51 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L135) · [第 52 条 · 首项明确行为的履行义务](条文补录18401.lean#L606) · [第 53 条 · 适用语境与履行义务](条文补录14136.lean#L62) · [第 54 条 · 指定主体实际经办的核对](条文补录14081.lean#L537) · [第 55 条 · 适用语境与履行义务](条文补录14136.lean#L79) · [第 56 条 · 明示办理依据核对](条文补录14142.lean#L26) · [第 57 条 · 处理依据转引核对](条文补录14033.lean#L821) · [第 58 条 · 处理依据转引核对](条文补录14033.lean#L839) · [59](广西壮族自治区爱国卫生条例.lean#L27) · [第 60 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L164) · [第 61 条 · 程度条件与前段情形分开核对](条文补录14026.lean#L1074) · [第 62 条 · 何时开始施行](条文补录14202.lean#L479) |
| [广西壮族自治区物业管理条例](原文/广西壮族自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895) | 110 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1775) · [第 2 条 · 同句分段核对可选行为与可选行为](条文补录14105.lean#L1704) · [第 3 条 · 正向行为及其限定核对](条文补录14119.lean#L892) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L748) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L554) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L766) · [第 8 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L480) · [第 9 条 · 列举事项的分项归属](条文补录14049.lean#L216) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1287) · [第 11 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [12](广西壮族自治区物业管理条例.lean#L11) · [第 13 条 · 指定事件之前的办理记录](条文补录14052.lean#L1002) · [第 14 条 · 指定事件之后的办理记录](条文补录14052.lean#L1018) · [第 15 条 · 择一事由的触发](条文补录14049.lean#L233) · [第 16 条 · 机构身份与应办事项记录](条文补录14097.lean#L784) · [第 17 条 · 指定主体实际经办的核对](条文补录14081.lean#L571) · [第 18 条 · 指定事件之前的办理记录](条文补录14052.lean#L1034) · [第 19 条 · 完整前件与应办分支](条文补录14028.lean#L1643) · [第 20 条 · 指定主体实际经办的核对](条文补录14081.lean#L588) · [第 21 条 · 列举事项的分项归属](条文补录14049.lean#L250) · [第 22 条 · 同句分段核对义务与义务](条文补录14105.lean#L1722) · [第 23 条 · 职责清单中适用项目的记录](条文补录14049.lean#L267) · [第 24 条 · 同句分段核对义务与义务](条文补录14105.lean#L1740) · [第 25 条 · 可选行为中的两个分支](条文补录14103.lean#L228) · [第 26 条 · 完整前件与应办分支](条文补录14028.lean#L1660) · [第 27 条 · 完整前件与应办分支](条文补录14028.lean#L1677) · [第 28 条 · 机构身份与应办事项记录](条文补录14097.lean#L802) · [第 29 条 · 按项核对明列职责](条文补录14061.lean#L964) · [第 30 条 · 机构身份与应办事项记录](条文补录14097.lean#L820) · [第 31 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1304) · [第 32 条 · 机构身份与可选事项记录](条文补录14097.lean#L838) · [第 33 条 · 转引依据与办理记录](条文补录14070.lean#L714) · [第 34 条 · 机构身份与应办事项记录](条文补录14097.lean#L856) · [第 35 条 · 列举事项的分项归属](条文补录14049.lean#L284) · [第 36 条 · 机构身份与应办事项记录](条文补录14097.lean#L874) · [第 37 条 · 同句分段核对权利与义务](条文补录14105.lean#L1758) · [第 38 条 · 适用语境与履行义务](条文补录14136.lean#L96) · [第 39 条 · 列举情形择一核对](条文补录14010.lean#L277) · [第 40 条 · 应为事项正反记录核对](条文补录14025.lean#L292) · [第 41 条 · 指定主体实际经办的核对](条文补录14081.lean#L605) · [第 42 条 · 指定主体实际经办的核对](条文补录14081.lean#L622) · [第 43 条 · 择一事由的触发](条文补录14049.lean#L301) · [第 44 条 · 同句分段核对义务与义务](条文补录14105.lean#L1776) · [第 45 条 · 触发事实下的义务记录](条文补录14051.lean#L285) · [第 46 条 · 触发事实下的禁令记录](条文补录14051.lean#L302) · [第 47 条 · 按项核对办理要求](条文补录14061.lean#L981) · [第 48 条 · 赔偿和致损归属核对](条文补录14033.lean#L857) · [第 49 条 · 机构身份与应办事项记录](条文补录14097.lean#L892) · [第 50 条 · 同句分段核对禁止与禁止](条文补录14105.lean#L1794) · [第 51 条 · 完整前件与应办分支](条文补录14028.lean#L1694) · [第 52 条 · 指定主体共同办理的核对](条文补录14081.lean#L639) · [第 53 条 · 办理场合下的禁令记录](条文补录14051.lean#L319) · [第 54 条 · 转引依据与办理记录](条文补录14070.lean#L730) · [第 55 条 · 适用语境与履行义务](条文补录14136.lean#L113) · [第 56 条 · 明列经办方与办理记录](条文补录14002.lean#L387) · [第 57 条 · 机构身份与应办事项记录](条文补录14097.lean#L910) · [第 58 条 · 触发事实下的可选路径记录](条文补录14051.lean#L336) · [第 59 条 · 义务分支的明文例外](条文补录14141.lean#L102) · [第 60 条 · 列举事项的分项归属](条文补录14049.lean#L318) · [第 61 条 · 适用语境与履行义务](条文补录14136.lean#L130) · [第 62 条 · 首项核对办理要求](条文补录17501.lean#L600) · [第 63 条 · 完整前件与应办分支](条文补录14029.lean#L11) · [第 64 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1473) · [第 65 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1092) · [第 66 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L12) · [第 67 条 · 适用语境与履行义务](条文补录14136.lean#L147) · [第 68 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1490) · [第 69 条 · 机关承办候选逐项核对](条文补录14087.lean#L42) · [第 70 条 · 列举事项的分项归属](条文补录14049.lean#L335) · [第 71 条 · 同句分段核对可选行为与禁止](条文补录14106.lean#L30) · [第 72 条 · 机构身份与应办事项记录](条文补录14097.lean#L928) · [第 73 条 · 同句分段核对义务与义务](条文补录14106.lean#L48) · [第 74 条 · 前件合读与履行义务](条文补录15303.lean#L1397) · [第 75 条 · 完整前件与应办分支](条文补录14029.lean#L28) · [第 76 条 · 适用语境与选择办理](条文补录14136.lean#L164) · [第 77 条 · 及时办理](条文补录14115.lean#L117) · [第 78 条 · 对字限定与同案行为核对](条文补录14018.lean#L176) · [第 79 条 · 适用语境与履行义务](条文补录14136.lean#L181) · [第 80 条 · 指定事件之后的办理记录](条文补录14052.lean#L1050) · [第 81 条 · 适用语境与履行义务](条文补录14136.lean#L198) · [第 82 条 · 适用语境与履行义务](条文补录14136.lean#L215) · [第 83 条 · 指定主体实际经办的核对](条文补录14081.lean#L656) · [第 84 条 · 触发事实下的可选路径记录](条文补录14051.lean#L353) · [第 85 条 · 机构身份与应办事项记录](条文补录14097.lean#L946) · [第 86 条 · 指定事件之前的办理记录](条文补录14052.lean#L1066) · [87](广西壮族自治区物业管理条例.lean#L32) · [第 88 条 · 经准许或通过后的事项时序](条文补录14835.lean#L12) · [第 89 条 · 职责清单中适用项目的记录](条文补录14049.lean#L352) · [第 90 条 · 完整前件与适用依据分支](条文补录15002.lean#L11) · [第 91 条 · 同一记录办理事项核对](条文补录14007.lean#L251) · [第 92 条 · 列举事项的分项归属](条文补录14049.lean#L369) · [第 93 条 · 正向行为及其限定核对](条文补录14119.lean#L908) · [第 94 条 · 机构身份与应办事项记录](条文补录14097.lean#L964) · [第 95 条 · 同句分段核对义务与禁止](条文补录14106.lean#L66) · [第 96 条 · 适用语境与履行义务](条文补录14136.lean#L232) · [第 97 条 · 适用语境与履行义务](条文补录14136.lean#L249) · [第 98 条 · 处理依据转引核对](条文补录14033.lean#L875) · [第 99 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1321) · [第 100 条 · 责令改正事项核对](条文补录14035.lean#L236) · [第 101 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1507) · [第 102 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1524) · [第 103 条 · 赔偿和致损归属核对](条文补录14033.lean#L893) · [第 104 条 · 责令事项及前提核对](条文补录14033.lean#L911) · [第 105 条 · 责令事项及前提核对](条文补录14033.lean#L929) · [第 106 条 · 完整前件与指定办理分支](条文补录14029.lean#L45) · [第 107 条 · 列举情形择一核对](条文补录14010.lean#L291) · [第 108 条 · 刑事责任分支](条文补录14127.lean#L442) · [第 109 条 · 本法规术语与完整定义的双向比对](条文补录15003.lean#L12) · [第 110 条 · 何时开始施行](条文补录14202.lean#L493) |
| [广西壮族自治区特种行业治安管理条例](原文/广西壮族自治区特种行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L281) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1338) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L827) · [第 5 条 · 条件权利行使](条文补录14423.lean#L12) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L1415) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L1541) · [第 8 条 · 逐项要求的履行记录](条文补录14411.lean#L12) · [9](广西壮族自治区特种行业治安管理条例.lean#L11) · [10](广西壮族自治区特种行业治安管理条例.lean#L38) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L1433) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 13 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L347) · [第 14 条 · 工作措施与目标分列核对](条文补录14424.lean#L50) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L408) · [第 16 条 · 行为限制对象与共同例外](条文补录27201.lean#L429) · [第 17 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L75) · [第 18 条 · 制度运行与推行核对](条文补录14416.lean#L11) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L1558) · [第 20 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L461) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1355) · [第 22 条 · 逐项要求的履行记录](条文补录14411.lean#L29) · [第 23 条 · 所引规范类别与依据范围](条文补录31701.lean#L144) · [第 24 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L1451) · [第 26 条 · 明示主体的整句禁止行为](条文补录14901.lean#L1694) · [第 27 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L249) · [第 28 条 · 明示主体的整句履行义务](条文补录14902.lean#L11) · [第 29 条 · 处理依据转引核对](条文补录14408.lean#L65) · [第 30 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L857) · [第 31 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L298) · [第 32 条 · 同一地方版本的明示违项条件](条文补录29101.lean#L84) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L875) · [第 34 条 · 同一地方版本的明示违项条件](条文补录29101.lean#L102) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1575) · [第 36 条 · 本法规术语与完整定义的双向比对](条文补录14414.lean#L12) · [第 37 条 · 何时开始施行](条文补录14409.lean#L87) |
| [广西壮族自治区献血条例](原文/广西壮族自治区献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09) | 27 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L116) · [第 3 条 · 单项政策用词核对](条文补录15007.lean#L10) · [第 4 条 · 职责清单中适用项目的记录](条文补录14049.lean#L386) · [第 5 条 · 首项核对列明范围](条文补录17501.lean#L621) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 7 条 · 正向行为及其限定核对](条文补录14119.lean#L924) · [第 8 条 · 完整引文语境下的选择办理](条文补录17801.lean#L479) · [第 9 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L84) · [第 10 条 · 前件合读与履行义务](条文补录15303.lean#L1469) · [第 11 条 · 适用语境与履行义务](条文补录14136.lean#L266) · [第 12 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L92) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L1487) · [第 14 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 15 条 · 本地机关的归属和特定职务](条文补录31401.lean#L105) · [第 16 条 · 明示不符合或违反情形的依据核验](条文补录31301.lean#L43) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [18](广西壮族自治区献血条例.lean#L11) · [第 19 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L156) · [第 20 条 · 前件合读与禁止行为](条文补录15303.lean#L1505) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1592) · [第 22 条 · 处罚条件及认定核对](条文补录14033.lean#L947) · [23](广西壮族自治区献血条例.lean#L27) · [第 24 条 · 刑事责任分支](条文补录14127.lean#L455) · [第 25 条 · 本法规的直接适用与参照](条文补录32601.lean#L22) · [第 26 条 · 参照依据与可比性记录](条文补录14070.lean#L746) · [第 27 条 · 何时开始施行](条文补录14202.lean#L507) |
| [广西壮族自治区环境保护条例](原文/广西壮族自治区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93) | 69 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L1793) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L596) · [第 3 条 · 适用语境与履行义务](条文补录14136.lean#L283) · [第 4 条 · 主语或事项与履行记录](条文补录14045.lean#L1275) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L982) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L1000) · [第 7 条 · 同句分段核对义务与义务](条文补录14106.lean#L102) · [第 8 条 · 明文权利的行使记录](条文补录19201.lean#L45) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L1018) · [10](广西壮族自治区环境保护条例.lean#L11) · [第 11 条 · 适用语境与履行义务](条文补录14136.lean#L300) · [第 12 条 · 机构身份与应办事项记录](条文补录14097.lean#L1036) · [第 13 条 · 制度建设动作核对](条文补录14071.lean#L221) · [第 14 条 · 赔偿和致损归属核对](条文补录14033.lean#L965) · [第 15 条 · 逐项可选行为核对](条文补录14084.lean#L215) · [第 16 条 · 制度运行与推行核对](条文补录14071.lean#L236) · [第 17 条 · 适用语境与履行义务](条文补录14136.lean#L317) · [第 18 条 · 加强工作](条文补录14008.lean#L38) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L1054) · [第 20 条 · 机构身份与应办事项记录](条文补录14097.lean#L1072) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1523) · [第 22 条 · 义务履行逐份记录核对](条文补录14123.lean#L282) · [第 23 条 · 机构身份与应办事项记录](条文补录14097.lean#L1090) · [第 24 条 · 同一义务下的连续要求记录](条文补录14005.lean#L470) · [第 25 条 · 同一义务下的连续要求记录](条文补录14005.lean#L487) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L1541) · [第 27 条 · 适用语境与履行义务](条文补录14136.lean#L334) · [第 28 条 · 机构身份与应办事项记录](条文补录14097.lean#L1108) · [第 29 条 · 直接禁止行为](条文补录14128.lean#L273) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L661) · [第 31 条 · 适用语境与履行义务](条文补录14136.lean#L351) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L623) · [第 33 条 · 适用语境与履行义务](条文补录14136.lean#L368) · [第 34 条 · 机构身份与应办事项记录](条文补录14097.lean#L1126) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1609) · [36](广西壮族自治区环境保护条例.lean#L29) · [第 37 条 · 适用语境与履行义务](条文补录14136.lean#L385) · [第 38 条 · 禁令中的两个并列分支](条文补录14103.lean#L246) · [第 39 条 · 机构身份与应办事项记录](条文补录14097.lean#L1144) · [第 40 条 · 同一义务下的连续要求记录](条文补录14005.lean#L504) · [第 41 条 · 前件合读与履行义务](条文补录15303.lean#L1559) · [第 42 条 · 并列分句核对义务与禁止](条文补录16501.lean#L120) · [第 43 条 · 适用语境与履行义务](条文补录14136.lean#L402) · [第 44 条 · 完整前件与应办分支](条文补录14029.lean#L62) · [第 45 条 · 前件合读与履行义务](条文补录15303.lean#L1577) · [第 46 条 · 前件合读与履行义务](条文补录15303.lean#L1595) · [第 47 条 · 机构身份与可选事项记录](条文补录14097.lean#L1162) · [第 48 条 · 适用语境与履行义务](条文补录14136.lean#L419) · [第 49 条 · 义务和义务分句分别核对](条文补录14144.lean#L780) · [第 50 条 · 同句分段核对义务与义务](条文补录14106.lean#L120) · [第 51 条 · 机构身份与应办事项记录](条文补录14097.lean#L1180) · [第 52 条 · 机构身份与可选事项记录](条文补录14097.lean#L1198) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1372) · [第 54 条 · 机构身份与应办事项记录](条文补录14097.lean#L1216) · [第 55 条 · 机构身份与应办事项记录](条文补录14097.lean#L1234) · [第 56 条 · 处理依据转引核对](条文补录14033.lean#L983) · [第 57 条 · 责令事项及前提核对](条文补录14033.lean#L1001) · [第 58 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L181) · [第 59 条 · 责令事项及前提核对](条文补录14033.lean#L1019) · [第 60 条 · 责令事项及前提核对](条文补录14033.lean#L1037) · [第 61 条 · 责令事项及前提核对](条文补录14033.lean#L1055) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L893) · [第 63 条 · 责令事项核对](条文补录14124.lean#L40) · [第 64 条 · 责令事项及前提核对](条文补录14033.lean#L1073) · [第 65 条 · 责令改正事项核对](条文补录14035.lean#L251) · [第 66 条 · 处罚条件及认定核对](条文补录14033.lean#L1091) · [第 67 条 · 处分对象及认定核对](条文补录14033.lean#L1109) · [第 68 条 · 分项释义同一对象核对](条文补录14143.lean#L101) · [第 69 条 · 何时开始施行](条文补录14202.lean#L521) |
| [广西壮族自治区电信设施建设与保护条例](原文/广西壮族自治区电信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 排除适用与事项核对](条文补录14011.lean#L249) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L498) · [第 4 条 · 适用语境与履行义务](条文补录14136.lean#L436) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L1252) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L1270) · [第 7 条 · 指定主体实际经办的核对](条文补录14081.lean#L673) · [第 8 条 · 明示主体的整句行使权利](条文补录14902.lean#L28) · [第 9 条 · 明示主体的整句履行义务](条文补录14902.lean#L45) · [第 10 条 · 工作措施与目标分列核对](条文补录14110.lean#L1475) · [第 11 条 · 机构身份与应办事项记录](条文补录14097.lean#L1288) · [第 12 条 · 适用语境与履行义务](条文补录14136.lean#L453) · [第 13 条 · 机构身份与应办事项记录](条文补录14097.lean#L1306) · [14](广西壮族自治区电信设施建设与保护条例.lean#L11) · [第 15 条 · 完整前件与应办分支](条文补录14029.lean#L79) · [第 16 条 · 机构身份与应办事项记录](条文补录14097.lean#L1324) · [第 17 条 · 机构身份与应办事项记录](条文补录14097.lean#L1342) · [第 18 条 · 完整前件与应办分支](条文补录14029.lean#L96) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L1360) · [第 20 条 · 分句条件禁止](条文补录14016.lean#L66) · [第 21 条 · 机构身份与应办事项记录](条文补录14097.lean#L1378) · [22](广西壮族自治区电信设施建设与保护条例.lean#L28) · [第 23 条 · 同句分段核对义务与禁止](条文补录14106.lean#L138) · [第 24 条 · 主语或事项与履行记录](条文补录14045.lean#L1293) · [第 25 条 · 转引依据与办理记录](条文补录14070.lean#L762) · [第 26 条 · 机构身份与应办事项记录](条文补录14097.lean#L1396) · [第 27 条 · 机构身份与应办事项记录](条文补录14097.lean#L1414) · [第 28 条 · 机构身份与应办事项记录](条文补录14097.lean#L1432) · [第 29 条 · 工作措施与目标分列核对](条文补录14110.lean#L1494) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L1613) · [第 33 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1110) · [第 34 条 · 赔偿和致损归属核对](条文补录14033.lean#L1127) · [第 35 条 · 禁止行为逐份记录核对](条文补录14123.lean#L300) · [第 36 条 · 适用语境与履行义务](条文补录14136.lean#L470) · [第 37 条 · 分句条件义务](条文补录14016.lean#L79) · [第 38 条 · 直接禁止行为](条文补录14128.lean#L286) · [第 39 条 · 适用语境与选择办理](条文补录14136.lean#L487) · [第 40 条 · 处理依据转引核对](条文补录14033.lean#L1145) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L1163) · [第 42 条 · 责令事项及前提核对](条文补录14033.lean#L1181) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L1199) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L1217) · [第 45 条 · 责令事项及前提核对](条文补录14033.lean#L1235) · [第 46 条 · 处分对象及认定核对](条文补录14033.lean#L1253) · [第 47 条 · 何时开始施行](条文补录14202.lean#L535) |
| [广西壮族自治区电梯安全条例](原文/广西壮族自治区电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c) | 51 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L299) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L221) · [第 3 条 · 机构身份与应办事项记录](条文补录14097.lean#L1450) · [第 4 条 · 直接负责事项](条文补录14074.lean#L41) · [第 5 条 · 同一义务下的连续要求记录](条文补录14005.lean#L521) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L1468) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L1486) · [第 9 条 · 适用语境与履行义务](条文补录14136.lean#L504) · [第 10 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L113) · [第 11 条 · 机构身份与应办事项记录](条文补录14097.lean#L1504) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L695) · [第 13 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L364) · [第 14 条 · 机构身份与禁止事项记录](条文补录14097.lean#L1522) · [第 15 条 · 机构身份与禁止事项记录](条文补录14097.lean#L1540) · [第 16 条 · 义务履行逐份记录核对](条文补录14123.lean#L318) · [17](广西壮族自治区电梯安全条例.lean#L11) · [第 18 条 · 适用语境与履行义务](条文补录14136.lean#L521) · [第 19 条 · 完整前件与应办分支](条文补录14029.lean#L113) · [第 20 条 · 机构身份与应办事项记录](条文补录14097.lean#L1558) · [第 21 条 · 转引依据与办理记录](条文补录14070.lean#L778) · [22](广西壮族自治区电梯安全条例.lean#L31) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L1631) · [第 24 条 · 适用语境与履行义务](条文补录14136.lean#L538) · [第 25 条 · 触发事实下的义务记录](条文补录14051.lean#L370) · [第 26 条 · 适用语境与履行义务](条文补录14136.lean#L555) · [第 27 条 · 机构身份与禁止事项记录](条文补录14097.lean#L1576) · [第 28 条 · 机构身份与应办事项记录](条文补录14097.lean#L1594) · [第 29 条 · 机构身份与应办事项记录](条文补录14097.lean#L1612) · [第 30 条 · 机构身份与应办事项记录](条文补录14097.lean#L1630) · [第 31 条 · 前件合读与履行义务](条文补录15303.lean#L1649) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L1667) · [第 33 条 · 适用语境与履行义务](条文补录14136.lean#L572) · [第 34 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1406) · [第 35 条 · 按项核对办理要求](条文补录14061.lean#L998) · [第 36 条 · 机构身份与应办事项记录](条文补录14097.lean#L1648) · [第 37 条 · 适用语境与履行义务](条文补录14136.lean#L589) · [第 38 条 · 层级履行核对](条文补录14057.lean#L73) · [第 39 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L351) · [第 40 条 · 处理依据转引核对](条文补录14033.lean#L1271) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L198) · [第 42 条 · 责令事项及前提核对](条文补录14033.lean#L1289) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L1307) · [第 44 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 45 条 · 责令事项及前提核对](条文补录14033.lean#L1325) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L929) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 48 条 · 指定单位办理及其前提](条文补录23601.lean#L32) · [第 49 条 · 责令事项及前提核对](条文补录14033.lean#L1343) · [第 50 条 · 处分对象及认定核对](条文补录14033.lean#L1361) · [第 51 条 · 何时开始施行](条文补录14202.lean#L549) |
| [广西壮族自治区知识产权保护和促进条例](原文/广西壮族自治区知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L611) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L538) · [第 4 条 · 机构身份与应办事项记录](条文补录14097.lean#L1666) · [第 5 条 · 分工和事项分别核对](条文补录14818.lean#L25) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L690) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L1684) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L1702) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L1720) · [第 10 条 · 明示主体的整句履行义务](条文补录14902.lean#L62) · [第 11 条 · 工作措施与目标分列核对](条文补录14110.lean#L1513) · [第 12 条 · 工作措施与目标分列核对](条文补录14110.lean#L1532) · [第 13 条 · 机构身份与应办事项记录](条文补录14097.lean#L1738) · [第 14 条 · 工作措施与目标分列核对](条文补录14110.lean#L1551) · [第 15 条 · 明示主体的整句履行义务](条文补录15008.lean#L79) · [第 16 条 · 明示办理依据和办理记录](条文补录14014.lean#L335) · [第 17 条 · 指定主体实际经办的核对](条文补录14081.lean#L707) · [第 18 条 · 工作措施与目标分列核对](条文补录14110.lean#L1570) · [第 19 条 · 同一义务下的连续要求记录](条文补录14005.lean#L555) · [第 20 条 · 机构身份与应办事项记录](条文补录14097.lean#L1756) · [第 21 条 · 工作措施与目标分列核对](条文补录14110.lean#L1589) · [第 22 条 · 机构身份与可选事项记录](条文补录14097.lean#L1774) · [第 23 条 · 机构身份与应办事项记录](条文补录14097.lean#L1792) · [24](广西壮族自治区知识产权保护和促进条例.lean#L11) · [第 25 条 · 同句分段核对义务与禁止](条文补录14106.lean#L156) · [第 26 条 · 同句分段核对义务与义务](条文补录14106.lean#L174) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L1685) · [第 28 条 · 适用语境与履行义务](条文补录14136.lean#L606) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L713) · [第 30 条 · 机构身份与应办事项记录](条文补录14098.lean#L10) · [第 31 条 · 机构身份与应办事项记录](条文补录14098.lean#L28) · [第 32 条 · 明列依据与办理记录核对](条文补录14003.lean#L131) · [第 33 条 · 机构身份与应办事项记录](条文补录14098.lean#L46) · [34](广西壮族自治区知识产权保护和促进条例.lean#L27) · [第 35 条 · 机构身份与应办事项记录](条文补录14098.lean#L64) · [第 36 条 · 适用语境与履行义务](条文补录14136.lean#L623) · [第 37 条 · 同一义务下的连续要求记录](条文补录14005.lean#L572) · [第 38 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L381) · [第 39 条 · 指定主体实际经办的核对](条文补录14081.lean#L724) · [第 40 条 · 同一义务下的连续要求记录](条文补录14005.lean#L589) · [第 41 条 · 正向行为及其限定核对](条文补录14119.lean#L940) · [第 42 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 43 条 · 两项政策用词核对](条文补录14113.lean#L48) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 45 条 · 指定主体实际经办的核对](条文补录14081.lean#L741) · [第 46 条 · 同一义务下的连续要求记录](条文补录14005.lean#L606) · [第 47 条 · 何时开始施行](条文补录14202.lean#L563) |
| [广西壮族自治区矿产资源管理条例](原文/广西壮族自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L29) · [第 2 条 · 适用语境与履行义务](条文补录14136.lean#L640) · [第 3 条 · 并重原则与两端核对](条文补录14107.lean#L56) · [第 4 条 · 工作措施与目标分列核对](条文补录14110.lean#L1608) · [第 5 条 · 转引依据与办理记录](条文补录14070.lean#L794) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L1703) · [第 7 条 · 机构身份与应办事项记录](条文补录14098.lean#L82) · [第 8 条 · 机构身份与职责记录](条文补录14098.lean#L100) · [第 9 条 · 制度运行与推行核对](条文补录14071.lean#L251) · [第 10 条 · 探矿权申请人的特殊出资情形](条文补录39303.lean#L7) · [第 11 条 · 明列经办方与办理记录](条文补录14002.lean#L402) · [第 12 条 · 转引依据与办理记录](条文补录14070.lean#L810) · [第 13 条 · 完整前件与应办分支](条文补录14029.lean#L130) · [第 14 条 · 完整前件与应办分支](条文补录14029.lean#L147) · [第 15 条 · 明示并列义务同案核对](条文补录14066.lean#L43) · [16](广西壮族自治区矿产资源管理条例.lean#L11) · [第 17 条 · 转引依据与办理记录](条文补录14070.lean#L826) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L1721) · [第 19 条 · 主语或事项与履行记录](条文补录14045.lean#L1311) · [第 20 条 · 完整前件与指定办理分支](条文补录14029.lean#L164) · [第 21 条 · 指定事件之前的办理记录](条文补录14052.lean#L1082) · [第 22 条 · 完整前件与应办分支](条文补录14029.lean#L181) · [第 23 条 · 机构身份与应办事项记录](条文补录14098.lean#L118) · [第 24 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 25 条 · 机构身份与应办事项记录](条文补录14098.lean#L136) · [26](广西壮族自治区矿产资源管理条例.lean#L41) · [第 27 条 · 择一事由的触发](条文补录14049.lean#L403) · [28](广西壮族自治区矿产资源管理条例.lean#L72) · [第 29 条 · 择一事由的触发](条文补录14049.lean#L420) · [第 30 条 · 同句分段核对义务与禁止](条文补录14106.lean#L192) · [第 31 条 · 同句分段核对义务与禁止](条文补录14106.lean#L210) · [第 32 条 · 可选行为记录](条文补录14102.lean#L506) · [第 33 条 · 完整前件与应办分支](条文补录14029.lean#L198) · [第 34 条 · 转引依据与办理记录](条文补录14070.lean#L842) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L731) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1423) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L640) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L947) · [第 39 条 · 责令事项及前提核对](条文补录14033.lean#L1379) · [第 40 条 · 责令事项核对](条文补录14124.lean#L54) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L1397) · [第 42 条 · 处罚条件及认定核对](条文补录14033.lean#L1415) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L1433) · [第 44 条 · 责令限期改正事项核对](条文补录14035.lean#L266) · [第 45 条 · 处理依据转引核对](条文补录14033.lean#L1451) · [第 46 条 · 处分对象及认定核对](条文补录14033.lean#L1469) · [第 47 条 · 何时开始施行](条文补录14202.lean#L577) |
| [广西壮族自治区社会保障卡居民服务一卡通条例](原文/广西壮族自治区社会保障卡居民服务一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L47) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 3 条 · 适用语境与履行义务](条文补录14136.lean#L657) · [第 4 条 · 义务和义务分句分别核对](条文补录14144.lean#L796) · [第 5 条 · 分工和事项分别核对](条文补录14818.lean#L40) · [第 6 条 · 机构身份与应办事项记录](条文补录14098.lean#L154) · [第 7 条 · 机构身份与可选事项记录](条文补录14098.lean#L172) · [8](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L11) · [第 9 条 · 完整前件与适用依据分支](条文补录14029.lean#L215) · [第 10 条 · 前件合读与选择办理](条文补录15303.lean#L1739) · [第 11 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L61) · [第 12 条 · 工作措施与目标分列核对](条文补录14110.lean#L1627) · [第 13 条 · 机构身份与应办事项记录](条文补录14098.lean#L190) · [第 14 条 · 指定主体共同办理的核对](条文补录14081.lean#L758) · [第 15 条 · 适用语境与选择办理](条文补录14136.lean#L674) · [第 16 条 · 工作措施与目标分列核对](条文补录14110.lean#L1646) · [17](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L31) · [第 18 条 · 机构身份与应办事项记录](条文补录14098.lean#L208) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L368) · [第 20 条 · 机构身份与应办事项记录](条文补录14098.lean#L226) · [第 21 条 · 适用语境与禁止行为](条文补录14136.lean#L691) · [第 22 条 · 处理依据转引核对](条文补录14033.lean#L1487) · [23](广西壮族自治区社会保障卡居民服务一卡通条例.lean#L49) · [第 24 条 · 何时开始施行](条文补录14202.lean#L591) |
| [广西壮族自治区社会信用条例](原文/广西壮族自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6) | 74 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L65) · [第 2 条 · 完整前件与适用依据分支](条文补录14029.lean#L232) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L516) · [第 4 条 · 适用语境与履行义务](条文补录14136.lean#L708) · [第 5 条 · 机构身份与应办事项记录](条文补录14098.lean#L244) · [第 6 条 · 机构身份与职责记录](条文补录14098.lean#L262) · [第 7 条 · 适用语境与履行义务](条文补录14136.lean#L725) · [第 8 条 · 机构身份与应办事项记录](条文补录14098.lean#L280) · [第 9 条 · 并列主体的可选行为](条文补录14833.lean#L11) · [第 10 条 · 工作措施与目标分列核对](条文补录14110.lean#L1665) · [第 11 条 · 机构身份与应办事项记录](条文补录14098.lean#L298) · [第 12 条 · 机构身份与应办事项记录](条文补录14098.lean#L316) · [第 13 条 · 适用语境与履行义务](条文补录14136.lean#L742) · [第 14 条 · 机构身份与应办事项记录](条文补录14098.lean#L334) · [第 15 条 · 机构身份与应办事项记录](条文补录14098.lean#L352) · [第 16 条 · 指定主体实际经办的核对](条文补录14081.lean#L775) · [第 17 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L534) · [第 18 条 · 正向行为及其限定核对](条文补录14119.lean#L956) · [第 19 条 · 完整前件与可选分支](条文补录14029.lean#L249) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1440) · [21](广西壮族自治区社会信用条例.lean#L11) · [第 22 条 · 机构身份与应办事项记录](条文补录14098.lean#L370) · [第 23 条 · 指定主体实际经办的核对](条文补录14081.lean#L792) · [第 24 条 · 适用语境与履行义务](条文补录14136.lean#L759) · [第 25 条 · 机构身份与禁止事项记录](条文补录14098.lean#L388) · [第 26 条 · 适用语境与选择办理](条文补录14136.lean#L776) · [第 27 条 · 计量要求的包含式上限](条文补录14075.lean#L109) · [第 28 条 · 工作措施与目标分列核对](条文补录14110.lean#L1684) · [第 29 条 · 同一义务下的连续要求记录](条文补录14005.lean#L623) · [第 30 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1457) · [第 31 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L96) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L749) · [第 33 条 · 机构身份与应办事项记录](条文补录14098.lean#L406) · [第 34 条 · 同一义务下的连续要求记录](条文补录14005.lean#L640) · [第 35 条 · 机构身份与应办事项记录](条文补录14098.lean#L424) · [第 36 条 · 同一义务下的连续要求记录](条文补录14005.lean#L657) · [第 37 条 · 经准许或通过后的事项时序](条文补录14122.lean#L85) · [第 38 条 · 适用语境与履行义务](条文补录14136.lean#L793) · [第 39 条 · 首项核对可选方式](条文补录17501.lean#L642) · [第 40 条 · 转引依据与办理记录](条文补录14070.lean#L858) · [第 41 条 · 适用语境与选择办理](条文补录14136.lean#L810) · [第 42 条 · 按项核对办理要求](条文补录14061.lean#L1015) · [第 43 条 · 完整前件与应办分支](条文补录14029.lean#L266) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1626) · [第 45 条 · 机构身份与应办事项记录](条文补录14098.lean#L442) · [第 46 条 · 参照事件与行动次序核对](条文补录14085.lean#L206) · [第 47 条 · 同句分段核对义务与义务](条文补录14106.lean#L228) · [第 48 条 · 逐项要求的履行记录](条文补录14049.lean#L437) · [第 49 条 · 同句分段核对义务与义务](条文补录14106.lean#L246) · [第 50 条 · 适用语境与履行义务](条文补录14136.lean#L827) · [第 51 条 · 列举事项的分项归属](条文补录14049.lean#L454) · [第 52 条 · 政策表述与事项](条文补录14112.lean#L55) · [第 53 条 · 政策表述与事项](条文补录14112.lean#L69) · [第 54 条 · 会同机构与办理环节](条文补录14062.lean#L41) · [第 55 条 · 应为事项正反记录核对](条文补录14025.lean#L312) · [第 56 条 · 同一义务下的连续要求记录](条文补录14005.lean#L674) · [第 57 条 · 完整前件与适用依据分支](条文补录14029.lean#L283) · [第 58 条 · 适用语境与禁止行为](条文补录14136.lean#L844) · [第 59 条 · 适用语境与行使权利](条文补录14136.lean#L861) · [第 60 条 · 同句分段核对义务与义务](条文补录14106.lean#L264) · [第 61 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1128) · [第 62 条 · 义务中的两项关联记录](条文补录14065.lean#L97) · [第 63 条 · 机构身份与应办事项记录](条文补录14098.lean#L460) · [第 64 条 · 机构身份与应办事项记录](条文补录14098.lean#L478) · [第 65 条 · 规定要求核对](条文补录14139.lean#L65) · [第 66 条 · 政策表述与事项](条文补录14112.lean#L83) · [第 67 条 · 同一义务下的连续要求记录](条文补录14005.lean#L691) · [第 68 条 · 机构身份与可选事项记录](条文补录14098.lean#L496) · [第 69 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L159) · [第 70 条 · 处理依据转引核对](条文补录14033.lean#L1505) · [第 71 条 · 处分对象与直接责任核对](条文补录14039.lean#L411) · [72](广西壮族自治区社会信用条例.lean#L31) · [第 73 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1474) · [第 74 条 · 何时开始施行](条文补录14202.lean#L605) |
| [广西壮族自治区社会治安综合治理条例](原文/广西壮族自治区社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L317) · [第 2 条 · 主语或事项与履行记录](条文补录14410.lean#L30) · [第 3 条 · 前件合读与履行义务](条文补录15303.lean#L1757) · [第 4 条 · 前件合读与履行义务](条文补录15303.lean#L1775) · [第 5 条 · 明示主体的整句履行义务](条文补录14902.lean#L79) · [第 6 条 · 职责主体与前置条件](条文补录19601.lean#L51) · [第 7 条 · 首项核对列明范围](条文补录17501.lean#L663) · [第 8 条 · 明示主体的整句履行义务](条文补录14902.lean#L96) · [第 9 条 · 整句前提与履行义务](条文补录27101.lean#L96) · [第 10 条 · 适用语境与履行义务](条文补录14431.lean#L300) · [第 11 条 · 明示主体的整句履行义务](条文补录14902.lean#L113) · [第 12 条 · 明示主体的整句履行义务](条文补录14902.lean#L130) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L1793) · [第 14 条 · 正向行为及其限定核对](条文补录14427.lean#L28) · [第 15 条 · 正向行为及其限定核对](条文补录14427.lean#L44) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L11) · [第 17 条 · 明示主体的整句履行义务](条文补录14902.lean#L147) · [第 18 条 · 明示主体的整句履行义务](条文补录15008.lean#L96) · [第 19 条 · 同一办理主体的机构身份与应办事项记录](条文补录17601.lean#L46) · [第 20 条 · 前件合读与履行义务](条文补录15304.lean#L29) · [第 21 条 · 明示主体的整句履行义务](条文补录14902.lean#L164) · [第 22 条 · 明示主体的整句履行义务](条文补录14902.lean#L181) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L657) · [第 24 条 · 明示义务主体与共同条件](条文补录27201.lean#L450) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L497) · [第 26 条 · 机构身份与应办事项记录](条文补录14420.lean#L100) · [第 27 条 · 机构身份与应办事项记录](条文补录14420.lean#L118) · [28](广西壮族自治区社会治安综合治理条例.lean#L11) · [第 29 条 · 适用语境与履行义务](条文补录14431.lean#L317) · [第 30 条 · 限定方式与履行义务](条文补录14431.lean#L334) · [第 31 条 · 同一记录办理事项核对](条文补录14403.lean#L11) · [第 32 条 · 适用语境与履行义务](条文补录14601.lean#L79) · [第 33 条 · 正向行为及其限定核对](条文补录14427.lean#L60) · [第 34 条 · 分句条件义务](条文补录14405.lean#L27) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L767) · [37](广西壮族自治区社会治安综合治理条例.lean#L33) · [第 38 条 · 适用语境与履行义务](条文补录14431.lean#L351) · [第 39 条 · 前件合读与履行义务](条文补录15304.lean#L47) · [第 40 条 · 转引依据与办理记录](条文补录14824.lean#L10) · [第 41 条 · 本法规的违反与遵守](条文补录32603.lean#L8) · [第 42 条 · 刑事责任分支](条文补录14430.lean#L104) · [第 43 条 · 何时开始施行](条文补录14409.lean#L101) |
| [广西壮族自治区社会科学普及条例](原文/广西壮族自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L626) · [第 3 条 · 适用语境与履行义务](条文补录14136.lean#L878) · [第 4 条 · 主语或事项与履行记录](条文补录14045.lean#L1329) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L809) · [第 6 条 · 政策表述与事项](条文补录14112.lean#L97) · [第 7 条 · 列举事项的分项归属](条文补录14049.lean#L471) · [第 8 条 · 列举事项的分项归属](条文补录14049.lean#L488) · [第 9 条 · 机构身份与应办事项记录](条文补录14098.lean#L514) · [第 10 条 · 适用语境与履行义务](条文补录14136.lean#L895) · [第 11 条 · 机构身份与应办事项记录](条文补录14098.lean#L532) · [第 12 条 · 职责清单中适用项目的记录](条文补录14049.lean#L505) · [第 13 条 · 机构身份与应办事项记录](条文补录14098.lean#L550) · [第 14 条 · 职责清单中适用项目的记录](条文补录14049.lean#L522) · [第 15 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 16 条 · 机构身份与应办事项记录](条文补录14098.lean#L568) · [第 17 条 · 机构身份与应办事项记录](条文补录14098.lean#L586) · [第 18 条 · 适用语境与履行义务](条文补录14136.lean#L912) · [第 19 条 · 机构身份与应办事项记录](条文补录14098.lean#L604) · [第 20 条 · 机构身份与应办事项记录](条文补录14098.lean#L622) · [第 21 条 · 适用语境与履行义务](条文补录14136.lean#L929) · [第 22 条 · 机构身份与应办事项记录](条文补录14098.lean#L640) · [第 23 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L905) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 25 条 · 适用语境与履行义务](条文补录14136.lean#L946) · [26](广西壮族自治区社会科学普及条例.lean#L11) · [第 27 条 · 机构身份与应办事项记录](条文补录14098.lean#L658) · [第 28 条 · 机构身份与应办事项记录](条文补录14098.lean#L676) · [第 29 条 · 适用语境与选择办理](条文补录14136.lean#L963) · [30](广西壮族自治区社会科学普及条例.lean#L27) · [第 31 条 · 指定主体实际经办的核对](条文补录14081.lean#L826) · [第 32 条 · 同一义务下的连续要求记录](条文补录14005.lean#L708) · [第 33 条 · 明示主体的整句履行义务](条文补录14902.lean#L198) · [第 34 条 · 机构身份与应办事项记录](条文补录14098.lean#L694) · [35](广西壮族自治区社会科学普及条例.lean#L43) · [第 36 条 · 刑事责任分支](条文补录14127.lean#L468) · [第 37 条 · 程度条件与前段情形分开核对](条文补录14026.lean#L1146) · [第 38 条 · 责令事项及前提核对](条文补录14033.lean#L1523) · [第 39 条 · 处分对象及认定核对](条文补录14033.lean#L1541) · [第 40 条 · 何时开始施行](条文补录14202.lean#L619) |
| [广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定](原文/广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L101) · [第 2 条 · 明示主体的整句履行义务](条文补录14902.lean#L215) · [3](广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.lean#L11) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 5 条 · 同一义务下的连续要求记录](条文补录14005.lean#L725) · [第 6 条 · 明示主体的整句履行义务](条文补录14902.lean#L232) · [第 7 条 · 单独分句中的禁止行为](条文补录16401.lean#L785) · [第 8 条 · 本地机关的归属和特定职务](条文补录31401.lean#L121) · [第 9 条 · 本地机关的归属和特定职务](条文补录31401.lean#L137) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L684) · [第 11 条 · 前件合读与履行义务](条文补录15304.lean#L65) · [第 12 条 · 适用语境与禁止行为](条文补录14136.lean#L980) · [第 13 条 · 明示主体的整句履行义务](条文补录14902.lean#L249) · [第 14 条 · 适用语境与履行义务](条文补录14136.lean#L997) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L674) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L83) · [第 17 条 · 前件合读与履行义务](条文补录15304.lean#L101) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L803) · [19](广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定.lean#L27) · [第 20 条 · 适用语境与履行义务](条文补录14136.lean#L1014) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L965) · [第 22 条 · 处罚条件及认定核对](条文补录14033.lean#L1559) · [第 23 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L120) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L983) · [第 25 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L101) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L705) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1001) · [第 28 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L1019) · [第 29 条 · 追责前提及认定核对](条文补录14033.lean#L1577) · [第 30 条 · 何时开始施行](条文补录14202.lean#L633) |
| [广西壮族自治区禁毒条例](原文/广西壮族自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030) | 72 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 条文明列的对象与对应事项](条文补录46402.lean#L24) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L385) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L402) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L419) · [第 7 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L64) · [第 8 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L436) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L845) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L453) · [第 12 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L266) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 14 条 · 明示义务主体与共同条件](条文补录27201.lean#L471) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L470) · [第 16 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L153) · [第 17 条 · 完整引文语境下的选择办理](条文补录17801.lean#L515) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L487) · [19](广西壮族自治区禁毒条例.lean#L11) · [20](广西壮族自治区禁毒条例.lean#L28) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L504) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L521) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L538) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L555) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L691) · [第 26 条 · 明确要求的前件与履行记录](条文补录17201.lean#L863) · [第 27 条 · 经指定机关办理的程序前提](条文补录29201.lean#L116) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L492) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L708) · [第 30 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L24) · [第 31 条 · 行为限制对象与共同例外](条文补录27201.lean#L513) · [第 32 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L572) · [第 33 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 34 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L283) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L821) · [第 36 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 37 条 · 前件合读与履行义务](条文补录15304.lean#L119) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L725) · [第 39 条 · 明示依据与义务适用事项](条文补录25501.lean#L73) · [第 40 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L219) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L881) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L899) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L589) · [第 44 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 46 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L917) · [第 47 条 · 明示依据与义务适用事项](条文补录25501.lean#L89) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L742) · [第 49 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L606) · [第 50 条 · 适用语境与履行义务](条文补录14431.lean#L368) · [第 51 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 52 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L215) · [第 53 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L935) · [第 54 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L300) · [第 55 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L623) · [第 56 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L953) · [第 57 条 · 可选办理依据核对](条文补录14432.lean#L10) · [第 58 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L640) · [第 59 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L177) · [第 60 条 · 事项与原文指定办理方](条文补录18801.lean#L232) · [第 61 条 · 义务接收对象核对](条文补录14428.lean#L12) · [第 62 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L657) · [第 63 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L674) · [第 64 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L971) · [第 65 条 · 分句条件义务](条文补录14405.lean#L40) · [第 66 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L691) · [第 67 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L317) · [第 68 条 · 处理依据转引核对](条文补录14408.lean#L83) · [第 69 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L316) · [第 70 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 71 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L82) · [第 72 条 · 何时开始施行](条文补录14409.lean#L115) |
| [广西壮族自治区私营企业条例](原文/广西壮族自治区私营企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L641) · [第 3 条 · 机构身份与应办事项记录](条文补录14098.lean#L712) · [第 4 条 · 所引规范类别与依据范围](条文补录31701.lean#L174) · [第 5 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L210) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1491) · [第 7 条 · 指定主体实际经办的核对](条文补录14081.lean#L843) · [第 8 条 · 两项措施逐项核对](条文补录14110.lean#L1703) · [第 9 条 · 两项措施逐项核对](条文补录14110.lean#L1722) · [第 10 条 · 机构身份与应办事项记录](条文补录14098.lean#L730) · [第 11 条 · 两项措施逐项核对](条文补录14110.lean#L1741) · [12](广西壮族自治区私营企业条例.lean#L11) · [第 13 条 · 机构身份与可选事项记录](条文补录14098.lean#L748) · [第 14 条 · 适用语境与选择办理](条文补录14136.lean#L1031) · [第 15 条 · 机构身份与可选事项记录](条文补录14098.lean#L766) · [第 16 条 · 完整前件与应办分支](条文补录14029.lean#L300) · [第 17 条 · 适用语境与行使权利](条文补录14136.lean#L1048) · [18](广西壮族自治区私营企业条例.lean#L33) · [第 19 条 · 并列禁止记录核对](条文补录14013.lean#L192) · [第 20 条 · 私营企业生产事故免责协议](条文补录38303.lean#L7) · [第 21 条 · 机构身份与禁止事项记录](条文补录14098.lean#L784) · [第 22 条 · 机构身份与应办事项记录](条文补录14098.lean#L802) · [第 23 条 · 机构身份与应办事项记录](条文补录14098.lean#L820) · [第 24 条 · 前件合读与禁止行为](条文补录15304.lean#L137) · [第 25 条 · 同版引条前件](条文补录14022.lean#L300) · [第 26 条 · 追责前提及认定核对](条文补录14033.lean#L1595) · [第 27 条 · 追责前提及认定核对](条文补录14033.lean#L1613) · [第 28 条 · 何时开始施行](条文补录14202.lean#L647) |
| [广西壮族自治区科学技术协会条例](原文/广西壮族自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L137) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 3 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L398) · [第 4 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 5 条 · 适用语境与履行义务](条文补录14136.lean#L1065) · [第 6 条 · 同一义务下的连续要求记录](条文补录14005.lean#L742) · [第 7 条 · 适用语境与履行义务](条文补录14136.lean#L1082) · [第 8 条 · 适用语境与履行义务](条文补录14136.lean#L1099) · [第 9 条 · 同一义务下的连续要求记录](条文补录14005.lean#L759) · [第 10 条 · 同一义务下的连续要求记录](条文补录14005.lean#L776) · [11](广西壮族自治区科学技术协会条例.lean#L11) · [第 12 条 · 选项中的两项关联记录](条文补录14065.lean#L114) · [第 13 条 · 机构身份与应办事项记录](条文补录14098.lean#L838) · [第 14 条 · 同一义务下的连续要求记录](条文补录14005.lean#L793) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [16](广西壮族自治区科学技术协会条例.lean#L35) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1643) · [第 18 条 · 适用语境与履行义务](条文补录14136.lean#L1116) · [第 19 条 · 义务履行逐份记录核对](条文补录14123.lean#L336) · [第 20 条 · 适用语境与禁止行为](条文补录14136.lean#L1133) · [第 21 条 · 处分对象及认定核对](条文补录14033.lean#L1631) · [第 22 条 · 何时开始施行](条文补录14202.lean#L661) |
| [广西壮族自治区科学技术普及条例](原文/广西壮族自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L155) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L656) · [第 3 条 · 机构身份与应办事项记录](条文补录14098.lean#L856) · [第 4 条 · 机构身份与应办事项记录](条文补录14098.lean#L874) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L860) · [第 6 条 · 机构身份与应办事项记录](条文补录14098.lean#L892) · [第 7 条 · 机构身份与职责记录](条文补录14098.lean#L910) · [第 8 条 · 指定主体实际经办的核对](条文补录14081.lean#L877) · [第 9 条 · 按项核对可选方式](条文补录14061.lean#L1032) · [第 10 条 · 明示主体的整句履行义务](条文补录14902.lean#L266) · [第 11 条 · 适用语境与履行义务](条文补录14136.lean#L1150) · [第 12 条 · 机构身份与应办事项记录](条文补录14098.lean#L928) · [第 13 条 · 同一义务下的连续要求记录](条文补录14005.lean#L810) · [14](广西壮族自治区科学技术普及条例.lean#L11) · [第 15 条 · 同句分段核对义务与义务](条文补录14106.lean#L282) · [16](广西壮族自治区科学技术普及条例.lean#L30) · [第 17 条 · 两项措施逐项核对](条文补录14110.lean#L1760) · [第 18 条 · 机构身份与应办事项记录](条文补录14098.lean#L946) · [第 19 条 · 转引依据与办理记录](条文补录14070.lean#L874) · [第 20 条 · 机构身份与可选事项记录](条文补录14098.lean#L964) · [第 21 条 · 可选行为记录](条文补录14102.lean#L525) · [第 22 条 · 择一事由的触发](条文补录14049.lean#L539) · [第 23 条 · 责令限期改正事项核对](条文补录14035.lean#L281) · [第 24 条 · 处罚条件及认定核对](条文补录14033.lean#L1649) · [第 25 条 · 处分对象及认定核对](条文补录14033.lean#L1667) · [第 26 条 · 何时开始施行](条文补录14202.lean#L678) |
| [广西壮族自治区科技创新条例](原文/广西壮族自治区科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf) | 90 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L173) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L671) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 5 条 · 机构身份与职责记录](条文补录14098.lean#L982) · [第 6 条 · 直接负责事项](条文补录14074.lean#L56) · [第 7 条 · 同一义务下的连续要求记录](条文补录14005.lean#L827) · [第 8 条 · 机构身份与应办事项记录](条文补录14098.lean#L1000) · [第 9 条 · 同句分段核对义务与义务](条文补录14106.lean#L300) · [第 10 条 · 同一义务下的连续要求记录](条文补录14005.lean#L844) · [第 11 条 · 同一义务下的连续要求记录](条文补录14005.lean#L861) · [第 12 条 · 机构身份与应办事项记录](条文补录14098.lean#L1018) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1508) · [第 14 条 · 机构身份与应办事项记录](条文补录14098.lean#L1036) · [第 15 条 · 机构身份与应办事项记录](条文补录14098.lean#L1054) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L155) · [第 17 条 · 正向行为及其限定核对](条文补录14119.lean#L972) · [第 18 条 · 主语或事项与履行记录](条文补录14045.lean#L1347) · [第 19 条 · 机构身份与应办事项记录](条文补录14098.lean#L1072) · [第 20 条 · 机构身份与应办事项记录](条文补录14098.lean#L1090) · [第 21 条 · 建立或设立事项](条文补录14076.lean#L129) · [第 22 条 · 机构身份与应办事项记录](条文补录14098.lean#L1108) · [第 23 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L75) · [第 24 条 · 指定主体实际经办的核对](条文补录14081.lean#L894) · [第 25 条 · 适用语境与履行义务](条文补录14136.lean#L1167) · [第 26 条 · 工作措施与目标分列核对](条文补录14110.lean#L1779) · [第 27 条 · 同一义务下的连续要求记录](条文补录14005.lean#L878) · [第 28 条 · 机构身份与应办事项记录](条文补录14098.lean#L1126) · [第 29 条 · 适用语境与履行义务](条文补录14136.lean#L1184) · [第 30 条 · 适用语境与履行义务](条文补录14136.lean#L1201) · [第 31 条 · 统筹职责核对](条文补录14108.lean#L195) · [第 32 条 · 适用语境与履行义务](条文补录14136.lean#L1218) · [第 33 条 · 明示主体的整句履行义务](条文补录14902.lean#L283) · [第 34 条 · 明示主体的整句履行义务](条文补录14902.lean#L300) · [第 35 条 · 转引依据与办理记录](条文补录14070.lean#L890) · [第 36 条 · 同句分段核对可选行为与可选行为](条文补录14106.lean#L318) · [第 37 条 · 同句分段核对可选行为与可选行为](条文补录14106.lean#L336) · [第 38 条 · 机构身份与应办事项记录](条文补录14098.lean#L1144) · [第 39 条 · 机构身份与应办事项记录](条文补录14098.lean#L1162) · [第 40 条 · 机构身份与应办事项记录](条文补录14098.lean#L1180) · [第 41 条 · 机构身份与应办事项记录](条文补录14098.lean#L1198) · [第 42 条 · 机构身份与应办事项记录](条文补录14098.lean#L1216) · [第 43 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1164) · [第 44 条 · 机构身份与可选事项记录](条文补录14098.lean#L1234) · [第 45 条 · 工作措施与目标分列核对](条文补录14110.lean#L1798) · [第 46 条 · 政策表述与事项](条文补录14112.lean#L111) · [第 47 条 · 机构身份与应办事项记录](条文补录14098.lean#L1252) · [第 48 条 · 机构身份与应办事项记录](条文补录14098.lean#L1270) · [第 49 条 · 机构身份与应办事项记录](条文补录14098.lean#L1288) · [第 50 条 · 机构身份与应办事项记录](条文补录14098.lean#L1306) · [第 51 条 · 适用语境与履行义务](条文补录14136.lean#L1235) · [第 52 条 · 前件合读与履行义务](条文补录15304.lean#L173) · [第 53 条 · 加强工作力度核对](条文补录14108.lean#L208) · [54](广西壮族自治区科技创新条例.lean#L11) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 56 条 · 机构身份与应办事项记录](条文补录14098.lean#L1324) · [第 57 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L41) · [第 58 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 59 条 · 指定主体实际经办的核对](条文补录14081.lean#L911) · [第 60 条 · 政策表述与事项](条文补录14112.lean#L125) · [第 61 条 · 首项明确行为的履行义务](条文补录18401.lean#L759) · [第 62 条 · 首项明确行为的履行义务](条文补录18401.lean#L776) · [第 63 条 · 机构身份与应办事项记录](条文补录14098.lean#L1342) · [第 64 条 · 明示主体的整句履行义务](条文补录14902.lean#L317) · [第 65 条 · 机构身份与应办事项记录](条文补录14098.lean#L1360) · [第 66 条 · 机构身份与应办事项记录](条文补录14098.lean#L1378) · [第 67 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 68 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L169) · [第 69 条 · 机构身份与应办事项记录](条文补录14098.lean#L1396) · [第 70 条 · 工作措施与目标分列核对](条文补录14110.lean#L1817) · [第 71 条 · 机构身份与应办事项记录](条文补录14098.lean#L1414) · [第 72 条 · 指定主体实际经办的核对](条文补录14081.lean#L928) · [第 73 条 · 机构身份与应办事项记录](条文补录14098.lean#L1432) · [第 74 条 · 前件合读与履行义务](条文补录15304.lean#L191) · [第 75 条 · 同一义务下的连续要求记录](条文补录14005.lean#L895) · [第 76 条 · 机构身份与可选事项记录](条文补录14098.lean#L1450) · [第 77 条 · 工作措施与目标分列核对](条文补录14110.lean#L1836) · [第 78 条 · 指定主体实际经办的核对](条文补录14081.lean#L945) · [第 79 条 · 完整前件与应办分支](条文补录14029.lean#L317) · [第 80 条 · 政策表述与事项](条文补录14112.lean#L139) · [第 81 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L989) · [第 82 条 · 机构身份与应办事项记录](条文补录14098.lean#L1468) · [第 83 条 · 首项明确行为的履行义务](条文补录18401.lean#L793) · [84](广西壮族自治区科技创新条例.lean#L32) · [第 85 条 · 机构身份与应办事项记录](条文补录14098.lean#L1486) · [第 86 条 · 机构身份与应办事项记录](条文补录14098.lean#L1504) · [第 87 条 · 处理依据转引核对](条文补录14033.lean#L1685) · [第 88 条 · 处分对象与直接责任核对](条文补录14039.lean#L427) · [第 89 条 · 处分对象与直接责任核对](条文补录14039.lean#L443) · [第 90 条 · 何时开始施行](条文补录14202.lean#L692) |
| [广西壮族自治区税收保障条例](原文/广西壮族自治区税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L191) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L686) · [第 3 条 · 指定主体实际经办的核对](条文补录14081.lean#L962) · [第 4 条 · 机构身份与应办事项记录](条文补录14098.lean#L1522) · [第 5 条 · 机构身份与职责记录](条文补录14098.lean#L1540) · [第 6 条 · 机构身份与应办事项记录](条文补录14098.lean#L1558) · [第 7 条 · 机构身份与应办事项记录](条文补录14098.lean#L1576) · [第 8 条 · 正向行为及其限定核对](条文补录14119.lean#L988) · [第 9 条 · 正向行为及其限定核对](条文补录14119.lean#L1004) · [第 10 条 · 机构身份与应办事项记录](条文补录14098.lean#L1594) · [第 11 条 · 机构身份与应办事项记录](条文补录14098.lean#L1612) · [第 12 条 · 机构身份与应办事项记录](条文补录14098.lean#L1630) · [第 13 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L228) · [第 14 条 · 列举前两项分别核对](条文补录14056.lean#L147) · [第 15 条 · 正向行为及其限定核对](条文补录14119.lean#L1020) · [第 16 条 · 指定主体共同办理的核对](条文补录14081.lean#L979) · [第 17 条 · 机构身份与应办事项记录](条文补录14098.lean#L1648) · [第 18 条 · 同句分段核对义务与义务](条文补录14106.lean#L354) · [第 19 条 · 完整前件与应办分支](条文补录14029.lean#L334) · [第 20 条 · 同句分段核对义务与义务](条文补录14106.lean#L372) · [第 21 条 · 完整前件与可选分支](条文补录14814.lean#L11) · [22](广西壮族自治区税收保障条例.lean#L11) · [第 23 条 · 完整前件与应办分支](条文补录14029.lean#L351) · [24](广西壮族自治区税收保障条例.lean#L25) · [第 25 条 · 适用语境与履行义务](条文补录14136.lean#L1252) · [第 26 条 · 机构身份与应办事项记录](条文补录14098.lean#L1666) · [第 27 条 · 机构身份与应办事项记录](条文补录14098.lean#L1684) · [第 28 条 · 机构身份与应办事项记录](条文补录14098.lean#L1702) · [第 29 条 · 机构身份与应办事项记录](条文补录14098.lean#L1720) · [第 30 条 · 单项禁止记录核对](条文补录14013.lean#L212) · [第 31 条 · 并列禁止记录核对](条文补录14013.lean#L232) · [第 32 条 · 机构身份与应办事项记录](条文补录14098.lean#L1738) · [第 33 条 · 机构身份与应办事项记录](条文补录14098.lean#L1756) · [第 34 条 · 选择分支的明文例外](条文补录14141.lean#L120) · [第 35 条 · 适用语境与履行义务](条文补录14136.lean#L1269) · [第 36 条 · 处理依据转引核对](条文补录14033.lean#L1703) · [第 37 条 · 处分对象与直接责任核对](条文补录14039.lean#L459) · [第 38 条 · 刑事责任分支](条文补录14127.lean#L481) · [第 39 条 · 处分对象与直接责任核对](条文补录14039.lean#L475) · [第 40 条 · 参照依据与可比性记录](条文补录14070.lean#L906) · [第 41 条 · 何时开始施行](条文补录14202.lean#L706) |
| [广西壮族自治区精神卫生条例](原文/广西壮族自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L209) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L249) · [第 3 条 · 适用语境与履行义务](条文补录14840.lean#L45) · [第 4 条 · 指定主体实际经办的核对](条文补录14081.lean#L996) · [第 5 条 · 机构身份与职责记录](条文补录15005.lean#L64) · [第 6 条 · 明示办理依据和办理记录](条文补录14014.lean#L352) · [第 7 条 · 转引依据与办理记录](条文补录14070.lean#L922) · [第 8 条 · 政策表述与资格](条文补录14112.lean#L153) · [第 9 条 · 机构身份与应办事项记录](条文补录14098.lean#L1774) · [第 10 条 · 适用语境与履行义务](条文补录14136.lean#L1286) · [第 11 条 · 机构身份与应办事项记录](条文补录14098.lean#L1792) · [12](广西壮族自治区精神卫生条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14099.lean#L10) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1008) · [第 15 条 · 明示主体的整句履行义务](条文补录14902.lean#L334) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1026) · [第 17 条 · 前件合读与履行义务](条文补录15304.lean#L209) · [第 18 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1044) · [第 19 条 · 明示主体的整句履行义务](条文补录14902.lean#L351) · [第 20 条 · 两处明示条件及对应事项核对](条文补录14813.lean#L30) · [第 21 条 · 明示主体的整句履行义务](条文补录14902.lean#L368) · [第 22 条 · 适用语境与履行义务](条文补录14136.lean#L1303) · [第 23 条 · 机构身份与可选事项记录](条文补录14099.lean#L28) · [第 24 条 · 明示主体的整句履行义务](条文补录14902.lean#L385) · [第 25 条 · 机构身份与应办事项记录](条文补录14099.lean#L46) · [第 26 条 · 适用语境与选择办理](条文补录14136.lean#L1320) · [第 27 条 · 适用语境与履行义务](条文补录14136.lean#L1337) · [第 28 条 · 机构身份与应办事项记录](条文补录14099.lean#L64) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L692) · [第 30 条 · 分句条件义务](条文补录14016.lean#L92) · [第 31 条 · 适用语境与履行义务](条文补录14136.lean#L1354) · [第 32 条 · 同句分段核对义务与可选行为](条文补录14106.lean#L390) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1062) · [第 34 条 · 适用语境与履行义务](条文补录14136.lean#L1371) · [第 35 条 · 适用语境与履行义务](条文补录14136.lean#L1388) · [第 36 条 · 前件合读与履行义务](条文补录15304.lean#L227) · [37](广西壮族自治区精神卫生条例.lean#L33) · [第 38 条 · 同句分段核对义务与可选行为](条文补录14106.lean#L408) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L1721) · [第 40 条 · 刑事责任分支](条文补录14127.lean#L494) · [第 41 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L1037) · [第 42 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L1055) · [第 43 条 · 分句条件义务](条文补录14016.lean#L105) · [第 44 条 · 刑事责任分支](条文补录14127.lean#L507) · [第 45 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 46 条 · 何时开始施行](条文补录14202.lean#L734) |
| [广西壮族自治区红树林资源保护条例](原文/广西壮族自治区红树林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893) | 31 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L701) · [第 3 条 · 适用语境与履行义务](条文补录14136.lean#L1405) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L82) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L1013) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L1030) · [7](广西壮族自治区红树林资源保护条例.lean#L11) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1182) · [第 9 条 · 机构身份与应办事项记录](条文补录14099.lean#L100) · [第 10 条 · 工作措施与目标分列核对](条文补录14110.lean#L1855) · [第 11 条 · 机构身份与应办事项记录](条文补录14099.lean#L118) · [第 12 条 · 义务中的两项关联记录](条文补录14065.lean#L131) · [13](广西壮族自治区红树林资源保护条例.lean#L28) · [第 14 条 · 转引依据与办理记录](条文补录14070.lean#L938) · [第 15 条 · 同一义务下的连续要求记录](条文补录14005.lean#L912) · [第 16 条 · 明示主体的整句履行义务](条文补录14902.lean#L402) · [第 17 条 · 明示主体的整句履行义务](条文补录15008.lean#L113) · [第 18 条 · 并列主体的禁止行为](条文补录14116.lean#L536) · [第 19 条 · 适用语境与履行义务](条文补录15008.lean#L130) · [第 20 条 · 政策表述与事项](条文补录14112.lean#L167) · [第 21 条 · 适用语境与履行义务](条文补录14136.lean#L1422) · [第 22 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1200) · [第 23 条 · 触发事实下的义务记录](条文补录14051.lean#L387) · [第 24 条 · 主语或事项与履行记录](条文补录14045.lean#L1365) · [第 25 条 · 处理依据转引核对](条文补录14033.lean#L1739) · [第 26 条 · 处分对象与直接责任核对](条文补录14039.lean#L491) · [第 27 条 · 责令事项及前提核对](条文补录14033.lean#L1757) · [第 28 条 · 责令事项及前提核对](条文补录14033.lean#L1775) · [第 29 条 · 责令事项及前提核对](条文补录14033.lean#L1793) · [第 30 条 · 明示承办与办理环节](条文补录14012.lean#L154) · [第 31 条 · 何时开始施行](条文补录14202.lean#L748) |
| [广西壮族自治区红色资源保护传承条例](原文/广西壮族自治区红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录14044.lean#L66) · [第 2 条 · 完整前件与适用依据分支](条文补录14029.lean#L368) · [第 3 条 · 列举事项的分项归属](条文补录14049.lean#L556) · [第 4 条 · 并列工作原则逐项记录](条文补录14114.lean#L182) · [第 5 条 · 协作与治理中的角色分配](条文补录34501.lean#L43) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L1047) · [第 7 条 · 机构身份与应办事项记录](条文补录14099.lean#L136) · [第 8 条 · 列明手段与对应事项核对](条文补录14067.lean#L101) · [第 9 条 · 适用语境与履行义务](条文补录14136.lean#L1439) · [第 10 条 · 适用语境与履行义务](条文补录14136.lean#L1456) · [第 11 条 · 并列主体的可选行为](条文补录14116.lean#L551) · [第 12 条 · 指定事件之后的办理记录](条文补录14052.lean#L1098) · [13](广西壮族自治区红色资源保护传承条例.lean#L11) · [第 14 条 · 转引依据与办理记录](条文补录14070.lean#L954) · [15](广西壮族自治区红色资源保护传承条例.lean#L29) · [第 16 条 · 明示工作方针与协调关系](条文补录25101.lean#L63) · [第 17 条 · 适用语境与履行义务](条文补录14136.lean#L1473) · [第 18 条 · 并列主体的禁止行为](条文补录14116.lean#L566) · [第 19 条 · 前件合读与履行义务](条文补录15304.lean#L245) · [第 20 条 · 前件合读与履行义务](条文补录15304.lean#L263) · [第 21 条 · 明列依据与办理记录核对](条文补录14003.lean#L146) · [第 22 条 · 前件合读与履行义务](条文补录15304.lean#L281) · [第 23 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L723) · [第 24 条 · 机构身份与应办事项记录](条文补录14099.lean#L154) · [第 25 条 · 按项核对办理规定](条文补录14061.lean#L1049) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L147) · [第 27 条 · 机构身份与应办事项记录](条文补录14099.lean#L172) · [第 28 条 · 前件合读与履行义务](条文补录15304.lean#L299) · [第 29 条 · 同句分段核对权利与义务](条文补录14106.lean#L426) · [第 30 条 · 机构身份与应办事项记录](条文补录14099.lean#L190) · [第 31 条 · 机构身份与应办事项记录](条文补录14099.lean#L208) · [第 32 条 · 主语或事项与履行记录](条文补录14045.lean#L1383) · [第 33 条 · 适用语境与履行义务](条文补录14136.lean#L1490) · [第 34 条 · 主语或事项与履行记录](条文补录14045.lean#L1401) · [第 35 条 · 工作措施与目标分列核对](条文补录14110.lean#L1874) · [第 36 条 · 适用语境与履行义务](条文补录14136.lean#L1507) · [第 37 条 · 机构身份与应办事项记录](条文补录14099.lean#L226) · [第 38 条 · 机构身份与应办事项记录](条文补录14099.lean#L244) · [第 39 条 · 机构身份与应办事项记录](条文补录14099.lean#L262) · [第 40 条 · 机构身份与应办事项记录](条文补录14099.lean#L280) · [第 41 条 · 指定主体实际经办的核对](条文补录14081.lean#L1064) · [第 42 条 · 机构身份与应办事项记录](条文补录14099.lean#L298) · [第 43 条 · 机构身份与应办事项记录](条文补录14099.lean#L316) · [第 44 条 · 机构身份与应办事项记录](条文补录14099.lean#L334) · [第 45 条 · 指定主体实际经办的核对](条文补录14081.lean#L1081) · [第 46 条 · 两项政策用词核对](条文补录14113.lean#L67) · [第 47 条 · 工作措施与目标分列核对](条文补录14110.lean#L1893) · [第 48 条 · 机构身份与应办事项记录](条文补录14099.lean#L352) · [第 49 条 · 机构身份与应办事项记录](条文补录14099.lean#L370) · [第 50 条 · 工作措施与目标分列核对](条文补录14111.lean#L12) · [第 51 条 · 明示主体的整句履行义务](条文补录14902.lean#L419) · [第 52 条 · 机构身份与应办事项记录](条文补录14099.lean#L388) · [第 53 条 · 机构身份与应办事项记录](条文补录14099.lean#L406) · [第 54 条 · 转引依据与办理记录](条文补录14070.lean#L970) · [第 55 条 · 处理依据转引核对](条文补录14034.lean#L11) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1073) · [第 57 条 · 刑事责任分支](条文补录14127.lean#L520) · [第 58 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L1091) · [第 59 条 · 刑事责任分支](条文补录14127.lean#L533) · [第 60 条 · 处理依据转引核对](条文补录14034.lean#L29) · [第 61 条 · 何时开始施行](条文补录14202.lean#L762) |
| [广西壮族自治区统计监督检查条例](原文/广西壮族自治区统计监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L227) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L716) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 4 条 · 适用语境与禁止行为](条文补录14136.lean#L1524) · [第 5 条 · 适用语境与履行义务](条文补录14136.lean#L1541) · [第 6 条 · 同句分段核对义务与禁止](条文补录14106.lean#L444) · [第 7 条 · 可选行为逐份记录核对](条文补录14123.lean#L354) · [第 8 条 · 列举前两项归类核对](条文补录14056.lean#L164) · [第 9 条 · 列举事项的分项归属](条文补录14049.lean#L573) · [第 10 条 · 并列主体的禁止行为](条文补录14116.lean#L581) · [第 11 条 · 指定主体实际经办的核对](条文补录14081.lean#L1098) · [12](广西壮族自治区统计监督检查条例.lean#L11) · [第 13 条 · 按项核对办理规定](条文补录14061.lean#L1066) · [14](广西壮族自治区统计监督检查条例.lean#L30) · [第 15 条 · 机构身份与权利行使记录](条文补录14099.lean#L424) · [第 16 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L232) · [第 17 条 · 适用语境与履行义务](条文补录14136.lean#L1558) · [第 18 条 · 并列主体的行为义务](条文补录14116.lean#L596) · [第 19 条 · 列举行为择一核对](条文补录14010.lean#L305) · [第 20 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1525) · [第 21 条 · 明示承办与办理环节](条文补录14012.lean#L170) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1109) · [第 23 条 · 处分对象及认定核对](条文补录14034.lean#L47) · [第 24 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L100) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L1127) · [第 26 条 · 何时开始施行](条文补录14202.lean#L776) |
| [广西壮族自治区职业教育条例](原文/广西壮族自治区职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L245) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L731) · [第 3 条 · 正向行为及其限定核对](条文补录14119.lean#L1036) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L442) · [第 5 条 · 机构身份与应办事项记录](条文补录14099.lean#L460) · [第 6 条 · 同一义务下的连续要求记录](条文补录14005.lean#L929) · [第 7 条 · 机构身份与应办事项记录](条文补录14099.lean#L478) · [第 8 条 · 机构身份与应办事项记录](条文补录14099.lean#L496) · [第 9 条 · 指定主体实际经办的核对](条文补录14081.lean#L1115) · [第 10 条 · 机构身份与可选事项记录](条文补录14099.lean#L514) · [第 11 条 · 机构身份与应办事项记录](条文补录14099.lean#L532) · [第 12 条 · 同句分段核对可选行为与可选行为](条文补录14106.lean#L462) · [第 13 条 · 两项措施逐项核对](条文补录14111.lean#L31) · [第 14 条 · 机构身份与应办事项记录](条文补录14099.lean#L550) · [第 15 条 · 义务限定核对·接收方](条文补录14118.lean#L243) · [第 16 条 · 机构身份与应办事项记录](条文补录14099.lean#L568) · [第 17 条 · 前件合读与履行义务](条文补录15304.lean#L317) · [第 18 条 · 适用语境与履行义务](条文补录14136.lean#L1575) · [第 19 条 · 列举禁令的行为命中](条文补录14049.lean#L590) · [第 20 条 · 指定主体实际经办的核对](条文补录14081.lean#L1132) · [第 21 条 · 机构身份与应办事项记录](条文补录14099.lean#L586) · [第 22 条 · 前件合读与履行义务](条文补录15304.lean#L335) · [23](广西壮族自治区职业教育条例.lean#L11) · [第 24 条 · 机构身份与应办事项记录](条文补录14099.lean#L604) · [第 25 条 · 机构身份与应办事项记录](条文补录14099.lean#L622) · [26](广西壮族自治区职业教育条例.lean#L31) · [第 27 条 · 指定主体实际经办的核对](条文补录14081.lean#L1149) · [第 28 条 · 同句分段核对义务与禁止](条文补录14106.lean#L480) · [第 29 条 · 机构身份与应办事项记录](条文补录14099.lean#L640) · [第 30 条 · 同一记录办理事项核对](条文补录14007.lean#L267) · [第 31 条 · 同句分段核对义务与义务](条文补录14106.lean#L498) · [第 32 条 · 机构身份与可选事项记录](条文补录14099.lean#L658) · [第 33 条 · 同一义务下的连续要求记录](条文补录14005.lean#L946) · [第 34 条 · 机构身份与应办事项记录](条文补录14099.lean#L676) · [第 35 条 · 机构身份与应办事项记录](条文补录14099.lean#L694) · [第 36 条 · 机构身份与应办事项记录](条文补录14099.lean#L712) · [第 37 条 · 机构身份与应办事项记录](条文补录14099.lean#L730) · [第 38 条 · 适用语境与履行义务](条文补录14136.lean#L1592) · [第 39 条 · 适用语境与履行义务](条文补录14136.lean#L1609) · [第 40 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L1145) · [第 41 条 · 何时开始施行](条文补录14202.lean#L790) |
| [广西壮族自治区航道管理条例](原文/广西壮族自治区航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L263) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L263) · [第 3 条 · 机构身份与应办事项记录](条文补录14099.lean#L748) · [第 4 条 · 机构身份与职责记录](条文补录14099.lean#L766) · [第 5 条 · 适用语境与履行义务](条文补录14136.lean#L1626) · [第 6 条 · 机构身份与应办事项记录](条文补录14099.lean#L784) · [第 7 条 · 前件合读与履行义务](条文补录15304.lean#L353) · [第 8 条 · 适用语境与履行义务](条文补录14136.lean#L1643) · [第 9 条 · 前件合读与履行义务](条文补录15304.lean#L371) · [第 10 条 · 主语或事项与履行记录](条文补录14045.lean#L1419) · [第 11 条 · 适用语境与禁止行为](条文补录14136.lean#L1660) · [第 12 条 · 赔偿和致损归属核对](条文补录14034.lean#L65) · [第 13 条 · 适用语境与履行义务](条文补录14136.lean#L1677) · [14](广西壮族自治区航道管理条例.lean#L11) · [第 15 条 · 指定事件之后的办理记录](条文补录14052.lean#L1114) · [第 16 条 · 机构身份与应办事项记录](条文补录14099.lean#L802) · [第 17 条 · 转引依据与办理记录](条文补录14070.lean#L986) · [第 18 条 · 机构身份与应办事项记录](条文补录14099.lean#L820) · [19](广西壮族自治区航道管理条例.lean#L33) · [第 20 条 · 同句分段核对义务与义务](条文补录14106.lean#L516) · [第 21 条 · 义务中的两项关联记录](条文补录14065.lean#L148) · [第 22 条 · 前件合读与履行义务](条文补录15304.lean#L389) · [第 23 条 · 提请决定与决定记录](条文补录14126.lean#L132) · [第 24 条 · 触发事实下的义务记录](条文补录14051.lean#L404) · [第 25 条 · 前件合读与履行义务](条文补录15304.lean#L407) · [第 26 条 · 正向行为及其限定核对](条文补录14119.lean#L1052) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L839) · [第 28 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1542) · [第 29 条 · 适用语境与禁止行为](条文补录14136.lean#L1694) · [第 30 条 · 机构身份与应办事项记录](条文补录14099.lean#L838) · [第 31 条 · 机构身份与应办事项记录](条文补录14099.lean#L856) · [第 32 条 · 完整前件与应办分支](条文补录14029.lean#L385) · [第 33 条 · 处理依据转引核对](条文补录14034.lean#L83) · [第 34 条 · 责令事项及前提核对](条文补录14034.lean#L101) · [第 35 条 · 处分对象及实施权限核对](条文补录14039.lean#L507) · [第 36 条 · 何时开始施行](条文补录14202.lean#L804) |
| [广西壮族自治区艾滋病防治条例](原文/广西壮族自治区艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71) | 50 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L746) · [第 3 条 · 多项原则分项复核](条文补录14059.lean#L71) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L874) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 6 条 · 机构身份与应办事项记录](条文补录14099.lean#L892) · [第 7 条 · 机构身份与应办事项记录](条文补录14099.lean#L910) · [8](广西壮族自治区艾滋病防治条例.lean#L11) · [第 9 条 · 明示主体的整句履行义务](条文补录14902.lean#L436) · [10](广西壮族自治区艾滋病防治条例.lean#L29) · [第 11 条 · 适用语境与履行义务](条文补录14137.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14099.lean#L928) · [第 13 条 · 前件合读与履行义务](条文补录15304.lean#L425) · [第 14 条 · 正向行为及其限定核对](条文补录14119.lean#L1068) · [第 15 条 · 同一义务下的连续要求记录](条文补录14005.lean#L963) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L708) · [第 17 条 · 两项措施逐项核对](条文补录14111.lean#L50) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L533) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L810) · [第 20 条 · 前件合读与履行义务](条文补录15304.lean#L443) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L857) · [第 22 条 · 条文明列的对象与对应事项](条文补录46402.lean#L41) · [第 23 条 · 条文明列的对象与对应事项](条文补录46402.lean#L58) · [第 24 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L68) · [第 25 条 · 前件合读与履行义务](条文补录15304.lean#L461) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L827) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L875) · [第 28 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L308) · [第 29 条 · 分句明示机构与承办事项](条文补录16201.lean#L262) · [第 30 条 · 前件合读与履行义务](条文补录15304.lean#L479) · [第 31 条 · 前件合读与履行义务](条文补录15304.lean#L497) · [第 32 条 · 并列分句核对义务与义务](条文补录16501.lean#L138) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L893) · [第 34 条 · 前件合读与履行义务](条文补录15304.lean#L515) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L911) · [第 36 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L754) · [第 37 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L88) · [第 38 条 · 前件合读与履行义务](条文补录15304.lean#L533) · [第 39 条 · 前件合读与履行义务](条文补录15304.lean#L551) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 41 条 · 机构身份与应办事项记录](条文补录14099.lean#L946) · [第 42 条 · 明示主体的整句履行义务](条文补录14902.lean#L453) · [第 43 条 · 指定办理主体与事项](条文补录19601.lean#L73) · [第 44 条 · 机构身份与可选事项记录](条文补录14099.lean#L964) · [第 45 条 · 处理依据转引核对](条文补录14034.lean#L119) · [第 46 条 · 责令事项及前提核对](条文补录14034.lean#L137) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1163) · [第 48 条 · 单独分句中的选择办理](条文补录16401.lean#L929) · [第 49 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L118) · [第 50 条 · 何时开始施行](条文补录14202.lean#L818) |
| [广西壮族自治区著作权管理条例](原文/广西壮族自治区著作权管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L281) · [第 2 条 · 机构身份与职责记录](条文补录14099.lean#L982) · [第 3 条 · 前件合读与履行义务](条文补录15304.lean#L569) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L1000) · [第 5 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L246) · [第 6 条 · 并列主体的行为义务](条文补录14116.lean#L611) · [第 7 条 · 完整前件与应办分支](条文补录14029.lean#L402) · [第 8 条 · 并列主体的禁止行为](条文补录14116.lean#L626) · [9](广西壮族自治区著作权管理条例.lean#L11) · [第 10 条 · 适用语境与禁止行为](条文补录14137.lean#L28) · [第 11 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L534) · [第 12 条 · 完整前件与可选分支](条文补录14029.lean#L419) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 14 条 · 指定主体实际经办的核对](条文补录14081.lean#L1166) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L476) · [第 16 条 · 适用语境与履行义务](条文补录14137.lean#L45) · [第 17 条 · 机构身份与职责记录](条文补录14099.lean#L1018) · [第 18 条 · 机构身份与职责记录](条文补录14099.lean#L1036) · [第 19 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L552) · [第 20 条 · 机构身份与可选事项记录](条文补录14099.lean#L1054) · [第 21 条 · 列举前两项分别核对](条文补录14056.lean#L181) · [22](广西壮族自治区著作权管理条例.lean#L35) · [第 23 条 · 机构身份与可选事项记录](条文补录14099.lean#L1072) · [第 24 条 · 完整前件与适用依据分支](条文补录14029.lean#L436) · [第 25 条 · 前件合读与履行义务](条文补录15304.lean#L587) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1660) · [第 27 条 · 同版引条前件](条文补录14022.lean#L318) · [第 28 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L1181) · [第 29 条 · 单独分句中的选择办理](条文补录16401.lean#L947) · [第 30 条 · 刑事责任分支](条文补录14127.lean#L546) · [第 31 条 · 处分对象及认定核对](条文补录14034.lean#L155) · [第 32 条 · 何时开始施行](条文补录14202.lean#L832) |
| [广西壮族自治区蚕种管理条例](原文/广西壮族自治区蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 直接适用与事项核对](条文补录15001.lean#L11) · [第 3 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L785) · [第 4 条 · 机构身份与职责记录](条文补录14099.lean#L1090) · [第 5 条 · 机构身份与可选事项记录](条文补录14099.lean#L1108) · [第 6 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L816) · [第 7 条 · 指定主体实际经办的核对](条文补录14081.lean#L1183) · [第 8 条 · 正向行为及其限定核对](条文补录14119.lean#L1084) · [第 9 条 · 明列经办方与办理记录](条文补录14002.lean#L417) · [第 10 条 · 条文明列的对象与对应事项](条文补录46402.lean#L75) · [第 11 条 · 并列主体的行为义务](条文补录14116.lean#L641) · [第 12 条 · 逐项要求的履行记录](条文补录14049.lean#L607) · [第 13 条 · 逐项要求的履行记录](条文补录14049.lean#L624) · [14](广西壮族自治区蚕种管理条例.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录14012.lean#L186) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L605) · [第 17 条 · 所引规范类别与依据范围](条文补录31701.lean#L189) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1677) · [第 19 条 · 适用语境与履行义务](条文补录14137.lean#L62) · [第 20 条 · 前件合读与履行义务](条文补录15304.lean#L623) · [第 21 条 · 适用语境与履行义务](条文补录14137.lean#L79) · [第 22 条 · 并列分句核对义务与禁止](条文补录16501.lean#L156) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L725) · [第 24 条 · 明示办理机关与程序步骤](条文补录29201.lean#L134) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1694) · [26](广西壮族自治区蚕种管理条例.lean#L28) · [第 27 条 · 向特定机关报告或申请](条文补录29201.lean#L152) · [第 28 条 · 机构身份与应办事项记录](条文补录14099.lean#L1126) · [第 29 条 · 处理依据转引核对](条文补录14034.lean#L173) · [第 30 条 · 按引导语核对前两项的归属](条文补录16302.lean#L11) · [第 31 条 · 责令事项及前提核对](条文补录14034.lean#L191) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L334) · [第 33 条 · 责令停止事项核对](条文补录14035.lean#L296) · [第 34 条 · 同版引款前件](条文补录14022.lean#L336) · [第 35 条 · 责令限期改正事项核对](条文补录14035.lean#L311) · [第 36 条 · 刑事责任分支](条文补录14127.lean#L559) · [第 37 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L570) · [第 38 条 · 参照依据与可比性记录](条文补录14070.lean#L1002) · [第 39 条 · 何时开始施行](条文补录14202.lean#L846) |
| [广西壮族自治区行政事业性收费管理条例](原文/广西壮族自治区行政事业性收费管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L299) · [第 2 条 · 主语或事项与履行记录](条文补录14045.lean#L1437) · [第 3 条 · 转引依据与办理记录](条文补录14070.lean#L1018) · [第 4 条 · 指定主体实际经办的核对](条文补录14081.lean#L1200) · [第 5 条 · 转引依据与办理记录](条文补录14070.lean#L1034) · [第 6 条 · 指定主体共同办理的核对](条文补录14081.lean#L1217) · [第 7 条 · 条件与规范方向核对](条文补录14050.lean#L101) · [第 8 条 · 会同机构与办理环节](条文补录14062.lean#L56) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 10 条 · 主语或事项与履行记录](条文补录14045.lean#L1455) · [第 11 条 · 主语或事项与履行记录](条文补录14045.lean#L1473) · [第 12 条 · 主语或事项与履行记录](条文补录14045.lean#L1491) · [13](广西壮族自治区行政事业性收费管理条例.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14099.lean#L1144) · [第 15 条 · 完整前件与行权分支](条文补录14029.lean#L453) · [第 16 条 · 同句分段核对义务与禁止](条文补录14106.lean#L552) · [第 17 条 · 义务和义务分句分别核对](条文补录14144.lean#L812) · [第 18 条 · 并列主体的权利行使](条文补录14116.lean#L656) · [第 19 条 · 机构身份与应办事项记录](条文补录14099.lean#L1162) · [20](广西壮族自治区行政事业性收费管理条例.lean#L39) · [第 21 条 · 择一事由的触发](条文补录14049.lean#L641) · [第 22 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L264) · [第 23 条 · 机构身份与应办事项记录](条文补录14099.lean#L1180) · [第 24 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L264) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L436) · [第 26 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L453) · [第 27 条 · 指定主体实际经办的核对](条文补录14081.lean#L1234) · [第 28 条 · 何时开始施行](条文补录14202.lean#L860) |
| [广西壮族自治区规章设定罚款限额规定](原文/广西壮族自治区规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662) | 5 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L267) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L39) · [3](广西壮族自治区规章设定罚款限额规定.lean#L11) · [4](广西壮族自治区规章设定罚款限额规定.lean#L31) · [第 5 条 · 何时开始施行](条文补录14202.lean#L874) |
| [广西壮族自治区计划免疫条例](原文/广西壮族自治区计划免疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f) | 23 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L204) · [第 2 条 · 本地与国家依据的并列检查](条文补录32602.lean#L23) · [第 3 条 · 适用语境与履行义务](条文补录14431.lean#L385) · [第 4 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L201) · [第 5 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L189) · [第 6 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L847) · [第 7 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L77) · [第 8 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L108) · [第 9 条 · 前件合读与禁止行为](条文补录15304.lean#L641) · [第 10 条 · 前件合读与履行义务](条文补录15304.lean#L659) · [11](广西壮族自治区计划免疫条例.lean#L11) · [第 12 条 · 适用语境与禁止行为](条文补录14431.lean#L402) · [第 13 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L331) · [第 14 条 · 前件合读与选择办理](条文补录15304.lean#L677) · [第 15 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L470) · [第 16 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L352) · [第 17 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L207) · [第 18 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L415) · [第 19 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1199) · [第 20 条 · 指定主体实际经办的核对](条文补录14418.lean#L78) · [21](广西壮族自治区计划免疫条例.lean#L28) · [第 22 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L78) · [第 23 条 · 何时开始施行](条文补录14409.lean#L129) |
| [广西壮族自治区计量条例](原文/广西壮族自治区计量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L317) · [第 2 条 · 适用语境与履行义务](条文补录14137.lean#L96) · [第 3 条 · 机构身份与职责记录](条文补录14099.lean#L1198) · [第 4 条 · 公共事项、地方职责及规范适用范围](条文补录40401.lean#L7) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1559) · [第 6 条 · 并列主体的行为义务](条文补录14116.lean#L671) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1081) · [第 8 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1576) · [第 9 条 · 适用语境与履行义务](条文补录14137.lean#L113) · [10](广西壮族自治区计量条例.lean#L11) · [第 11 条 · 列举禁令的行为命中](条文补录14049.lean#L658) · [第 12 条 · 应为事项正反记录核对](条文补录14025.lean#L332) · [第 13 条 · 单类引用要求核对](条文补录14021.lean#L42) · [14](广西壮族自治区计量条例.lean#L27) · [第 15 条 · 并列主体的禁止行为](条文补录14116.lean#L686) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L695) · [第 17 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L282) · [第 18 条 · 同句分段核对义务与义务](条文补录14106.lean#L570) · [第 19 条 · 主语或事项与履行记录](条文补录14045.lean#L1509) · [第 20 条 · 同句分段核对义务与义务](条文补录14106.lean#L588) · [第 21 条 · 参照事件与行动次序核对](条文补录14085.lean#L221) · [第 22 条 · 并列主体的禁止行为](条文补录14116.lean#L701) · [第 23 条 · 鼓励事项](条文补录14038.lean#L40) · [第 24 条 · 办理场合与履行记录](条文补录14045.lean#L1527) · [第 25 条 · 逐项可选行为核对](条文补录14084.lean#L232) · [第 26 条 · 擅自行为限制](条文补录14128.lean#L299) · [第 27 条 · 责令事项及前提核对](条文补录14034.lean#L209) · [第 28 条 · 责令事项及前提核对](条文补录14034.lean#L227) · [第 29 条 · 责令事项及前提核对](条文补录14034.lean#L245) · [第 30 条 · 责令事项及前提核对](条文补录14034.lean#L263) · [第 31 条 · 责令事项及前提核对](条文补录14034.lean#L281) · [第 32 条 · 责令事项及前提核对](条文补录14034.lean#L299) · [第 33 条 · 刑事责任分支](条文补录14127.lean#L572) · [第 34 条 · 责令事项及前提核对](条文补录14034.lean#L317) · [第 35 条 · 刑事责任分支](条文补录14127.lean#L585) · [第 36 条 · 处理依据转引核对](条文补录14034.lean#L335) · [第 37 条 · 另有规定援引核对](条文补录14055.lean#L131) · [第 38 条 · 行政区域与归属范围](条文补录31601.lean#L134) · [第 39 条 · 何时开始施行](条文补录14202.lean#L891) |
| [广西壮族自治区财政监督条例](原文/广西壮族自治区财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录14140.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L761) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L588) · [第 4 条 · 机构身份与职责记录](条文补录14099.lean#L1216) · [第 5 条 · 同一义务下的连续要求记录](条文补录14005.lean#L980) · [第 6 条 · 机构身份与应办事项记录](条文补录14099.lean#L1234) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1593) · [第 8 条 · 同句分段核对可选行为与可选行为](条文补录14106.lean#L606) · [第 9 条 · 逐项权利行使核对](条文补录14084.lean#L250) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L1251) · [第 11 条 · 适用语境与履行义务](条文补录14137.lean#L130) · [第 12 条 · 指定主体作出决定的核对](条文补录14081.lean#L1268) · [第 13 条 · 指定主体实际经办的核对](条文补录14081.lean#L1285) · [14](广西壮族自治区财政监督条例.lean#L11) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L965) · [第 16 条 · 适用语境与履行义务](条文补录14137.lean#L147) · [第 17 条 · 对应履行行为与禁止行为](条文补录14078.lean#L75) · [18](广西壮族自治区财政监督条例.lean#L31) · [第 19 条 · 义务中的两项关联记录](条文补录14065.lean#L165) · [第 20 条 · 主体许可行为](条文补录14109.lean#L77) · [第 21 条 · 履行时间限定核对](条文补录14006.lean#L106) · [第 22 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L334) · [第 23 条 · 适用语境与行使权利](条文补录14137.lean#L164) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L512) · [第 25 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1099) · [第 26 条 · 责令事项及前提核对](条文补录14034.lean#L353) · [第 27 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L136) · [第 28 条 · 处理依据转引核对](条文补录14034.lean#L371) · [第 29 条 · 何时开始施行](条文补录14202.lean#L905) |
| [广西壮族自治区赃物估价管理条例](原文/广西壮族自治区赃物估价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录14044.lean#L84) · [第 2 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录14045.lean#L1545) · [第 4 条 · 明示办理机关与程序步骤](条文补录29201.lean#L170) · [第 5 条 · 同句分段核对可选行为与可选行为](条文补录14106.lean#L624) · [第 6 条 · 适用语境与履行义务](条文补录14137.lean#L181) · [7](广西壮族自治区赃物估价管理条例.lean#L11) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1218) · [9](广西壮族自治区赃物估价管理条例.lean#L37) · [第 10 条 · 择一事由的触发](条文补录14049.lean#L675) · [第 11 条 · 指定主体实际经办的核对](条文补录14081.lean#L1302) · [第 12 条 · 参照依据与可比性记录](条文补录14070.lean#L1050) · [第 13 条 · 完整前件与可选分支](条文补录14029.lean#L470) · [第 14 条 · 按超出部分分档计算估价费](条文补录36601.lean#L8) · [第 15 条 · 机构身份与应办事项记录](条文补录14099.lean#L1252) · [第 16 条 · 主语或事项与履行记录](条文补录14045.lean#L1563) · [第 17 条 · 处理依据转引核对](条文补录14034.lean#L389) · [第 18 条 · 正向行为及其限定核对](条文补录14119.lean#L1100) · [第 19 条 · 参照执行与事项核对](条文补录14011.lean#L263) · [第 20 条 · 指定主体实际经办的核对](条文补录14081.lean#L1319) · [第 21 条 · 何时开始施行](条文补录14202.lean#L919) |
| [广西壮族自治区边防治安管理条例](原文/广西壮族自治区边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L335) · [第 2 条 · 适用语境与履行义务](条文补录14431.lean#L419) · [第 3 条 · 前件合读与履行义务](条文补录15304.lean#L713) · [4](广西壮族自治区边防治安管理条例.lean#L11) · [5](广西壮族自治区边防治安管理条例.lean#L29) · [第 6 条 · 前件合读与履行义务](条文补录15304.lean#L731) · [第 7 条 · 前件合读与履行义务](条文补录15304.lean#L749) · [第 8 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L41) · [第 9 条 · 适用语境与履行义务](条文补录14431.lean#L436) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 11 条 · 前件合读与选择办理](条文补录15304.lean#L767) · [第 12 条 · 前件合读与履行义务](条文补录15304.lean#L785) · [第 13 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L249) · [第 14 条 · 前件合读与履行义务](条文补录15304.lean#L803) · [第 15 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L354) · [第 16 条 · 适用语境与履行义务](条文补录14431.lean#L453) · [第 17 条 · 完整前件与应办分支](条文补录14407.lean#L11) · [第 18 条 · 并列分句核对义务与义务](条文补录16501.lean#L174) · [第 19 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L1117) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16302.lean#L28) · [第 21 条 · 前件合读与履行义务](条文补录15304.lean#L821) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16302.lean#L45) · [第 23 条 · 完整前件与禁止分支](条文补录14407.lean#L28) · [第 24 条 · 前件合读与履行义务](条文补录15304.lean#L839) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L844) · [第 26 条 · 前件合读与履行义务](条文补录15304.lean#L857) · [第 27 条 · 明示主体的整句履行义务](条文补录14902.lean#L470) · [第 28 条 · 转引依据与办理记录](条文补录14415.lean#L26) · [第 29 条 · 刑事责任分支](条文补录14430.lean#L117) · [第 30 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L138) · [第 31 条 · 处罚条件及认定核对](条文补录14408.lean#L101) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L726) · [第 33 条 · 按引导语核对前两项的归属](条文补录16302.lean#L62) · [第 34 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1610) · [第 35 条 · 单独分句中的选择办理](条文补录16401.lean#L983) · [第 36 条 · 同版术语与属类核对](条文补录14433.lean#L29) · [第 37 条 · 何时开始施行](条文补录14409.lean#L146) |
| [广西壮族自治区道路交通安全条例](原文/广西壮族自治区道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9) | 79 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L353) · [第 2 条 · 主语或事项与履行记录](条文补录14045.lean#L1581) · [第 3 条 · 机构身份与应办事项记录](条文补录14099.lean#L1270) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L1288) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录14817.lean#L11) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L1001) · [第 7 条 · 明示主体的整句履行义务](条文补录14902.lean#L487) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L280) · [第 9 条 · 前件合读与履行义务](条文补录15304.lean#L875) · [第 10 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L377) · [第 11 条 · 前件合读与选择办理](条文补录15304.lean#L893) · [第 12 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L1135) · [第 13 条 · 指定主体实际经办的核对](条文补录14081.lean#L1336) · [14](广西壮族自治区道路交通安全条例.lean#L11) · [第 15 条 · 义务和禁令分句分别核对](条文补录14144.lean#L828) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L642) · [第 17 条 · 适用语境与禁止行为](条文补录14137.lean#L198) · [第 18 条 · 适用语境与履行义务](条文补录14137.lean#L215) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L742) · [第 20 条 · 明示主体的整句履行义务](条文补录14902.lean#L504) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L759) · [22](广西壮族自治区道路交通安全条例.lean#L30) · [第 23 条 · 前件合读与履行义务](条文补录15304.lean#L911) · [第 24 条 · 前件合读与履行义务](条文补录15304.lean#L929) · [第 25 条 · 适用语境与履行义务](条文补录14137.lean#L232) · [第 26 条 · 前件合读与选择办理](条文补录15304.lean#L947) · [第 27 条 · 主语或事项与履行记录](条文补录14819.lean#L12) · [第 28 条 · 前件合读与选择办理](条文补录15304.lean#L965) · [第 29 条 · 适用语境与履行义务](条文补录14137.lean#L249) · [第 30 条 · 同句分段核对义务与义务](条文补录14106.lean#L660) · [第 31 条 · 适用语境与履行义务](条文补录14137.lean#L266) · [第 32 条 · 机构身份与应办事项记录](条文补录14099.lean#L1306) · [第 33 条 · 分句条件义务](条文补录14016.lean#L118) · [第 34 条 · 完整前件与禁止分支](条文补录14029.lean#L487) · [第 35 条 · 同句分段核对义务与义务](条文补录14106.lean#L678) · [第 36 条 · 适用语境与禁止行为](条文补录14137.lean#L283) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L487) · [第 38 条 · 办理场合下的禁令记录](条文补录14051.lean#L421) · [第 39 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L696) · [第 40 条 · 适用语境与履行义务](条文补录14137.lean#L300) · [第 41 条 · 适用语境与履行义务](条文补录14137.lean#L317) · [第 42 条 · 同句分段核对可选行为与义务](条文补录14106.lean#L714) · [第 43 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1153) · [第 44 条 · 主语或事项与履行记录](条文补录14819.lean#L30) · [第 45 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1171) · [第 46 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L530) · [第 48 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L1217) · [第 49 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L1235) · [第 50 条 · 赔偿标准和项目配对](条文补录39102.lean#L6) · [第 51 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L504) · [第 52 条 · 处理依据转引核对](条文补录14034.lean#L407) · [第 53 条 · 前件合读与履行义务](条文补录15304.lean#L983) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1253) · [第 55 条 · 按引导语核对前两项的归属](条文补录16302.lean#L79) · [第 56 条 · 列举行为择一核对](条文补录14010.lean#L319) · [第 57 条 · 按引导语核对前两项的归属](条文补录16302.lean#L96) · [第 58 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1627) · [第 59 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1644) · [第 60 条 · 条件许可行为](条文补录14109.lean#L90) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1271) · [第 62 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1661) · [第 63 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1678) · [第 64 条 · 按引导语核对前两项的归属](条文补录16302.lean#L113) · [第 65 条 · 按引导语核对前两项的归属](条文补录16302.lean#L130) · [第 66 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1695) · [第 67 条 · 处罚条件及认定核对](条文补录14034.lean#L425) · [第 68 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L119) · [第 69 条 · 处罚条件及认定核对](条文补录14034.lean#L443) · [第 70 条 · 处理依据转引核对](条文补录14034.lean#L461) · [第 71 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1289) · [第 72 条 · 处罚条件及认定核对](条文补录14034.lean#L479) · [第 73 条 · 单独分句中的禁止行为](条文补录16401.lean#L1019) · [第 74 条 · 首项核对列明范围](条文补录17501.lean#L747) · [第 75 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L137) · [第 76 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L351) · [第 77 条 · 前件和对应事项之事实前提](条文补录19501.lean#L548) · [第 78 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L400) · [第 79 条 · 何时开始施行](条文补录14202.lean#L936) |
| [广西壮族自治区道路运输管理条例](原文/广西壮族自治区道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L335) · [第 2 条 · 触发事实下的义务记录](条文补录14051.lean#L438) · [第 3 条 · 机构身份与职责记录](条文补录14099.lean#L1324) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L1342) · [第 5 条 · 完整前件与应办分支](条文补录14029.lean#L504) · [第 6 条 · 转引依据与办理记录](条文补录14070.lean#L1066) · [第 7 条 · 同一义务下的连续要求记录](条文补录14005.lean#L997) · [第 8 条 · 前件合读与履行义务](条文补录15304.lean#L1001) · [9](广西壮族自治区道路运输管理条例.lean#L11) · [第 10 条 · 工作措施与目标分列核对](条文补录14111.lean#L69) · [第 11 条 · 前件合读与履行义务](条文补录15304.lean#L1019) · [12](广西壮族自治区道路运输管理条例.lean#L30) · [第 13 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1014) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 15 条 · 工作措施与目标分列核对](条文补录14111.lean#L88) · [第 16 条 · 条文明列的对象与对应事项](条文补录46402.lean#L92) · [第 17 条 · 完整前件与应办分支](条文补录14029.lean#L521) · [第 18 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L423) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [第 20 条 · 主语或事项与履行记录](条文补录14045.lean#L1599) · [第 21 条 · 机构身份与应办事项记录](条文补录14099.lean#L1360) · [第 22 条 · 机构身份与应办事项记录](条文补录14099.lean#L1378) · [第 23 条 · 明示主体的整句履行义务](条文补录14902.lean#L521) · [第 24 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1031) · [第 25 条 · 机构身份与应办事项记录](条文补录14099.lean#L1396) · [第 26 条 · 经准许或通过后的事项时序](条文补录14122.lean#L103) · [第 27 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15402.lean#L12) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L861) · [第 29 条 · 逐项履行和适用性核对](条文补录14084.lean#L270) · [第 30 条 · 机构身份与应办事项记录](条文补录14099.lean#L1414) · [第 31 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L521) · [第 32 条 · 连续编号分项核对·择一事由的触发](条文补录15402.lean#L29) · [第 33 条 · 义务限定核对·时间地点或场合](条文补录14118.lean#L285) · [第 34 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L368) · [第 35 条 · 按引导语核对前两项的归属](条文补录16302.lean#L147) · [第 36 条 · 按引导语核对前两项的归属](条文补录16302.lean#L164) · [第 37 条 · 列举情形择一核对](条文补录14010.lean#L333) · [第 38 条 · 参照依据与可比性记录](条文补录14070.lean#L1082) · [第 39 条 · 何时开始施行](条文补录14202.lean#L950) |
| [广西壮族自治区邮政条例](原文/广西壮族自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录14044.lean#L102) · [第 2 条 · 转引依据与办理记录](条文补录14070.lean#L1098) · [第 3 条 · 机构身份与应办事项记录](条文补录14099.lean#L1432) · [第 4 条 · 指定主体实际经办的核对](条文补录14081.lean#L1353) · [第 5 条 · 机构身份与应办事项记录](条文补录14099.lean#L1450) · [第 6 条 · 前件合读与履行义务](条文补录15304.lean#L1037) · [第 7 条 · 明列事项的承办核对](条文补录14060.lean#L148) · [第 8 条 · 机构身份与应办事项记录](条文补录14099.lean#L1468) · [第 9 条 · 指定事件之前的办理记录](条文补录14052.lean#L1130) · [第 10 条 · 前件合读与履行义务](条文补录15304.lean#L1055) · [第 11 条 · 转引依据与办理记录](条文补录14070.lean#L1114) · [第 12 条 · 同句分段核对义务与禁止](条文补录14106.lean#L732) · [第 13 条 · 义务和义务分句分别核对](条文补录14144.lean#L844) · [第 14 条 · 机构身份与应办事项记录](条文补录14099.lean#L1486) · [第 15 条 · 机构身份与应办事项记录](条文补录14099.lean#L1504) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L113) · [第 17 条 · 适用语境与履行义务](条文补录14137.lean#L334) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1236) · [19](广西壮族自治区邮政条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15304.lean#L1073) · [第 21 条 · 义务事项明示除外核对](条文补录14054.lean#L29) · [第 22 条 · 转引依据与办理记录](条文补录14070.lean#L1130) · [第 23 条 · 列举禁令的行为命中](条文补录14049.lean#L692) · [第 24 条 · 同句分段核对义务与义务](条文补录14106.lean#L750) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L105) · [第 26 条 · 适用语境与履行义务](条文补录14137.lean#L351) · [第 27 条 · 条件与行为同案核对](条文补录14085.lean#L236) · [第 28 条 · 适用语境与履行义务](条文补录14137.lean#L368) · [第 29 条 · 主语或事项与履行记录](条文补录14045.lean#L1617) · [30](广西壮族自治区邮政条例.lean#L31) · [第 31 条 · 前件合读与履行义务](条文补录15304.lean#L1091) · [第 32 条 · 机构身份与禁止事项记录](条文补录14099.lean#L1522) · [第 33 条 · 列举禁令的行为命中](条文补录14049.lean#L709) · [第 34 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L92) · [第 35 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L53) · [第 36 条 · 机构身份与应办事项记录](条文补录14099.lean#L1540) · [第 37 条 · 机构身份与应办事项记录](条文补录14099.lean#L1558) · [第 38 条 · 机构身份与应办事项记录](条文补录14099.lean#L1576) · [第 39 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L768) · [第 40 条 · 处分对象与直接责任核对](条文补录14039.lean#L523) · [第 41 条 · 责令事项及前提核对](条文补录14034.lean#L497) · [第 42 条 · 责令事项及前提核对](条文补录14034.lean#L515) · [第 43 条 · 责令事项及前提核对](条文补录14034.lean#L533) · [第 44 条 · 处罚条件及认定核对](条文补录14034.lean#L551) · [第 45 条 · 单独分句中的选择办理](条文补录16401.lean#L1037) · [第 46 条 · 责令事项及前提核对](条文补录14034.lean#L569) · [第 47 条 · 责令事项及前提核对](条文补录14034.lean#L587) · [第 48 条 · 处罚条件及认定核对](条文补录14034.lean#L605) · [第 49 条 · 责令事项及前提核对](条文补录14034.lean#L623) · [第 50 条 · 责令事项及前提核对](条文补录14034.lean#L641) · [第 51 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L606) · [第 52 条 · 何时开始施行](条文补录14202.lean#L964) |
| [广西壮族自治区野生动物保护条例](原文/广西壮族自治区野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154) | 34 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L173) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L277) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 4 条 · 前件合读与履行义务](条文补录15304.lean#L1109) · [第 5 条 · 前件合读与履行义务](条文补录15304.lean#L1127) · [第 6 条 · 地方活动月的月份和历法](条文补录31101.lean#L23) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [第 8 条 · 前件合读与履行义务](条文补录15304.lean#L1145) · [9](广西壮族自治区野生动物保护条例.lean#L11) · [第 10 条 · 前件合读与禁止行为](条文补录15304.lean#L1163) · [第 11 条 · 适用语境与选择办理](条文补录14431.lean#L470) · [第 12 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L981) · [第 13 条 · 前件合读与履行义务](条文补录15304.lean#L1181) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L878) · [第 15 条 · 指定主体实际经办的核对](条文补录14418.lean#L95) · [第 16 条 · 所引规范类别与依据范围](条文补录31701.lean#L219) · [第 17 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L198) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15402.lean#L46) · [第 19 条 · 前件合读与履行义务](条文补录15304.lean#L1199) · [第 20 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L140) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L130) · [第 22 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L147) · [第 23 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L119) · [第 24 条 · 正向行为及其限定核对](条文补录14427.lean#L76) · [第 25 条 · 单独分句中的选择办理](条文补录16401.lean#L1055) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L249) · [第 27 条 · 前件合读与履行义务](条文补录15304.lean#L1217) · [第 28 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [第 29 条 · 前件合读与履行义务](条文补录15304.lean#L1235) · [第 30 条 · 处理依据转引核对](条文补录14408.lean#L119) · [31](广西壮族自治区野生动物保护条例.lean#L34) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L370) · [第 33 条 · 刑事责任分支](条文补录14430.lean#L130) · [第 34 条 · 何时开始施行](条文补录14409.lean#L160) |
| [广西壮族自治区钟乳石资源保护条例](原文/广西壮族自治区钟乳石资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L353) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L624) · [第 3 条 · 适用语境与履行义务](条文补录14137.lean#L385) · [第 4 条 · 单独分句中的禁止行为](条文补录16401.lean#L1073) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L95) · [第 6 条 · 前件合读与履行义务](条文补录15304.lean#L1253) · [第 7 条 · 前件合读与履行义务](条文补录15304.lean#L1271) · [8](广西壮族自治区钟乳石资源保护条例.lean#L11) · [第 9 条 · 逐项要求的履行记录](条文补录14049.lean#L726) · [第 10 条 · 适用语境与履行义务](条文补录14137.lean#L402) · [第 11 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L41) · [12](广西壮族自治区钟乳石资源保护条例.lean#L26) · [第 13 条 · 明列事项的承办核对](条文补录14060.lean#L165) · [第 14 条 · 完整前件与应办分支](条文补录14029.lean#L538) · [第 15 条 · 机构身份与应办事项记录](条文补录14099.lean#L1594) · [第 16 条 · 完整前件与指定办理分支](条文补录14029.lean#L555) · [第 17 条 · 指定主体实际经办的核对](条文补录14081.lean#L1370) · [第 18 条 · 机构身份与应办事项记录](条文补录14099.lean#L1612) · [第 19 条 · 义务中的两个备选分支](条文补录14103.lean#L264) · [第 20 条 · 明示必要前提与行为顺序](条文补录23301.lean#L88) · [第 21 条 · 责令事项及前提核对](条文补录14034.lean#L659) · [第 22 条 · 责令事项及前提核对](条文补录14034.lean#L677) · [第 23 条 · 处罚条件及认定核对](条文补录14034.lean#L695) · [第 24 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L385) · [第 25 条 · 条件许可行为](条文补录14109.lean#L103) · [第 26 条 · 责令事项及前提核对](条文补录14034.lean#L713) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1307) · [第 28 条 · 处罚条件及认定核对](条文补录14034.lean#L731) · [第 29 条 · 条件许可行为](条文补录14109.lean#L116) · [第 30 条 · 明示承办与办理环节](条文补录14012.lean#L202) · [第 31 条 · 处分对象及认定核对](条文补录14034.lean#L749) · [第 32 条 · 何时开始施行](条文补录14202.lean#L978) |
| [广西壮族自治区铁路安全管理条例](原文/广西壮族自治区铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0) | 60 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L776) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1048) · [第 4 条 · 适用语境与履行义务](条文补录14137.lean#L419) · [第 5 条 · 适用语境与履行义务](条文补录14601.lean#L96) · [第 6 条 · 转引依据与办理记录](条文补录14070.lean#L1146) · [第 7 条 · 机构身份与应办事项记录](条文补录14829.lean#L136) · [第 8 条 · 指定主体实际经办的核对](条文补录14081.lean#L1387) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1189) · [第 10 条 · 明示办理主体与职责范围](条文补录27201.lean#L534) · [第 11 条 · 分工和事项分别核对](条文补录14042.lean#L130) · [第 12 条 · 机构身份与应办事项记录](条文补录14099.lean#L1630) · [第 13 条 · 前件合读与履行义务](条文补录15304.lean#L1289) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L555) · [第 16 条 · 明示义务主体与共同条件](条文补录27201.lean#L576) · [第 17 条 · 前件合读与履行义务](条文补录15304.lean#L1307) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L1091) · [第 19 条 · 条件与行为同案核对](条文补录14085.lean#L251) · [第 20 条 · 同句分段核对义务与义务](条文补录14106.lean#L786) · [第 21 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L538) · [第 22 条 · 指定事件之后的办理记录](条文补录14052.lean#L1146) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15402.lean#L63) · [第 24 条 · 前件合读与履行义务](条文补录15304.lean#L1325) · [第 25 条 · 前件合读与履行义务](条文补录15304.lean#L1343) · [第 26 条 · 适用语境与履行义务](条文补录14137.lean#L436) · [第 27 条 · 适用语境与履行义务](条文补录14137.lean#L453) · [第 28 条 · 机构身份与应办事项记录](条文补录14099.lean#L1648) · [第 29 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 30 条 · 适用语境与履行义务](条文补录14137.lean#L470) · [第 31 条 · 机构身份与应办事项记录](条文补录14099.lean#L1666) · [32](广西壮族自治区铁路安全管理条例.lean#L11) · [第 33 条 · 直接禁止行为](条文补录14128.lean#L312) · [第 34 条 · 依明示要求办理](条文补录14058.lean#L51) · [第 35 条 · 适用语境与履行义务](条文补录14137.lean#L487) · [第 36 条 · 明示承办与办理环节](条文补录14012.lean#L218) · [第 37 条 · 机构身份与应办事项记录](条文补录14099.lean#L1684) · [第 38 条 · 完整前件与可选分支](条文补录14029.lean#L572) · [第 39 条 · 主语或事项与履行记录](条文补录14045.lean#L1635) · [第 40 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1065) · [第 41 条 · 前件合读与履行义务](条文补录15304.lean#L1361) · [第 42 条 · 完整前件与应办分支](条文补录14029.lean#L589) · [43](广西壮族自治区铁路安全管理条例.lean#L38) · [第 44 条 · 适用语境与履行义务](条文补录14137.lean#L504) · [第 45 条 · 适用语境与履行义务](条文补录14137.lean#L521) · [第 46 条 · 明示义务主体与共同条件](条文补录27201.lean#L597) · [第 47 条 · 明示依据与义务适用事项](条文补录25501.lean#L121) · [第 48 条 · 前件合读与履行义务](条文补录15304.lean#L1379) · [第 49 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L162) · [第 50 条 · 机构身份与应办事项记录](条文补录14099.lean#L1702) · [第 51 条 · 处理依据转引核对](条文补录14034.lean#L767) · [第 52 条 · 处罚条件及认定核对](条文补录14815.lean#L29) · [第 53 条 · 责令事项及前提核对](条文补录14034.lean#L785) · [第 54 条 · 责令事项及前提核对](条文补录14034.lean#L803) · [第 55 条 · 刑事责任分支](条文补录14127.lean#L598) · [第 56 条 · 责令事项及前提核对](条文补录14034.lean#L821) · [第 57 条 · 首项核对列明范围](条文补录17501.lean#L768) · [第 58 条 · 参照依据与可比性记录](条文补录14070.lean#L1162) · [第 59 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L94) · [第 60 条 · 何时开始施行](条文补录14202.lean#L992) |
| [广西壮族自治区防震减灾条例](原文/广西壮族自治区防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b) | 57 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L284) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L291) · [第 3 条 · 协同原则与两端核对](条文补录14107.lean#L71) · [第 4 条 · 机构身份与应办事项记录](条文补录14099.lean#L1720) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L1404) · [第 6 条 · 机构身份与职责记录](条文补录14099.lean#L1738) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L776) · [第 8 条 · 机构身份与应办事项记录](条文补录14099.lean#L1756) · [第 9 条 · 同句分段核对义务与义务](条文补录14106.lean#L804) · [第 10 条 · 机构身份与应办事项记录](条文补录14099.lean#L1774) · [第 11 条 · 机构身份与应办事项记录](条文补录14099.lean#L1792) · [12](广西壮族自治区防震减灾条例.lean#L11) · [第 13 条 · 适用语境与禁止行为](条文补录14137.lean#L538) · [第 14 条 · 适用语境与履行义务](条文补录14137.lean#L555) · [第 15 条 · 指定主体实际经办的核对](条文补录14081.lean#L1421) · [第 16 条 · 适用语境与履行义务](条文补录14137.lean#L572) · [第 17 条 · 报请办理环节与受文机关](条文补录29201.lean#L188) · [第 18 条 · 机构身份与应办事项记录](条文补录14100.lean#L10) · [第 19 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1082) · [第 20 条 · 适用语境与履行义务](条文补录14137.lean#L589) · [第 21 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L822) · [第 22 条 · 机构身份与职责记录](条文补录14100.lean#L28) · [第 23 条 · 依指定依据办理](条文补录14115.lean#L130) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L1109) · [第 25 条 · 机构身份与应办事项记录](条文补录14100.lean#L46) · [第 26 条 · 并列主体的行为义务](条文补录14116.lean#L716) · [第 27 条 · 适用语境与履行义务](条文补录14137.lean#L606) · [第 28 条 · 按引导语核对前两项的归属](条文补录16302.lean#L181) · [第 29 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1099) · [第 30 条 · 适用语境与履行义务](条文补录14137.lean#L623) · [第 31 条 · 机构身份与应办事项记录](条文补录14100.lean#L64) · [第 32 条 · 鼓励支持职责核对](条文补录14108.lean#L221) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1207) · [第 34 条 · 前件合读与履行义务](条文补录15304.lean#L1397) · [35](广西壮族自治区防震减灾条例.lean#L27) · [第 36 条 · 并列主体的行为义务](条文补录14116.lean#L731) · [第 37 条 · 明示主体的整句履行义务](条文补录14902.lean#L538) · [第 38 条 · 明示主体的整句选择办理](条文补录14902.lean#L555) · [第 39 条 · 适用语境与履行义务](条文补录14137.lean#L640) · [第 40 条 · 明示主体的整句履行义务](条文补录14902.lean#L572) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L793) · [第 42 条 · 首项核对办理要求](条文补录17501.lean#L789) · [第 43 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L164) · [第 44 条 · 机构身份与应办事项记录](条文补录14100.lean#L82) · [第 45 条 · 机构身份与应办事项记录](条文补录14100.lean#L100) · [第 46 条 · 同句分段核对义务与义务](条文补录14106.lean#L840) · [第 47 条 · 适用语境与履行义务](条文补录14137.lean#L657) · [第 48 条 · 按引导语核对前两项的归属](条文补录16302.lean#L198) · [第 49 条 · 前件合读与履行义务](条文补录15304.lean#L1415) · [第 50 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L810) · [第 51 条 · 责令事项及前提核对](条文补录14034.lean#L839) · [第 52 条 · 责令事项核对](条文补录14836.lean#L12) · [第 53 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1325) · [第 54 条 · 责令事项及前提核对](条文补录14034.lean#L857) · [第 55 条 · 处分对象与直接责任核对](条文补录14039.lean#L539) · [第 56 条 · 刑事责任分支](条文补录14127.lean#L611) · [第 57 条 · 何时开始施行](条文补录14202.lean#L1006) |
| [广西壮族自治区非物质文化遗产保护条例](原文/广西壮族自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L791) · [第 3 条 · 完整前件与适用依据分支](条文补录14029.lean#L606) · [第 4 条 · 义务和禁令分句分别核对](条文补录14144.lean#L860) · [第 5 条 · 机构身份与应办事项记录](条文补录14100.lean#L118) · [第 6 条 · 明示主体的整句履行义务](条文补录14902.lean#L589) · [第 7 条 · 适用语境与履行义务](条文补录14137.lean#L674) · [第 8 条 · 机构身份与应办事项记录](条文补录14100.lean#L136) · [第 9 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1000) · [第 10 条 · 机构身份与职责记录](条文补录14100.lean#L154) · [第 11 条 · 并列行为核对](条文补录14821.lean#L12) · [第 12 条 · 两项措施逐项核对](条文补录14111.lean#L107) · [第 13 条 · 报请批准或通过与结果记录](条文补录14126.lean#L149) · [第 14 条 · 正向行为及其限定核对](条文补录14119.lean#L1116) · [第 15 条 · 机构身份与应办事项记录](条文补录14100.lean#L172) · [第 16 条 · 逐项要求的履行记录](条文补录14049.lean#L743) · [第 17 条 · 机构身份与可选事项记录](条文补录14100.lean#L190) · [第 18 条 · 逐项要求的履行记录](条文补录14049.lean#L760) · [19](广西壮族自治区非物质文化遗产保护条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14100.lean#L208) · [第 21 条 · 逐项要求的履行记录](条文补录14049.lean#L777) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15402.lean#L80) · [第 23 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15402.lean#L97) · [第 24 条 · 会同办理](条文补录14115.lean#L143) · [第 25 条 · 完整前件与可选分支](条文补录14029.lean#L623) · [第 26 条 · 机构身份与可选事项记录](条文补录14100.lean#L226) · [第 27 条 · 列举事项的分项归属](条文补录14049.lean#L794) · [第 28 条 · 逐项要求的履行记录](条文补录14049.lean#L811) · [第 29 条 · 工作措施与目标分列核对](条文补录14111.lean#L126) · [第 30 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1116) · [31](广西壮族自治区非物质文化遗产保护条例.lean#L36) · [第 32 条 · 前件合读与履行义务](条文补录15304.lean#L1433) · [第 33 条 · 明示主体的整句选择办理](条文补录14902.lean#L606) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L1127) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [第 36 条 · 机构身份与可选事项记录](条文补录14100.lean#L244) · [第 37 条 · 适用语境与履行义务](条文补录14137.lean#L691) · [第 38 条 · 适用语境与履行义务](条文补录14137.lean#L708) · [第 39 条 · 机构身份与应办事项记录](条文补录14100.lean#L262) · [第 40 条 · 完整前件与指定办理分支](条文补录14029.lean#L640) · [第 41 条 · 两项措施逐项核对](条文补录14111.lean#L145) · [第 42 条 · 地方服务对象、资金分配和明列政策事项](条文补录39001.lean#L109) · [第 43 条 · 前件合读与履行义务](条文补录15304.lean#L1451) · [第 44 条 · 加强工作力度核对](条文补录14108.lean#L234) · [第 45 条 · 首项明确行为的选择办理](条文补录18401.lean#L878) · [第 46 条 · 机构身份与应办事项记录](条文补录14100.lean#L280) · [第 47 条 · 机构身份与应办事项记录](条文补录14100.lean#L298) · [第 48 条 · 处理依据转引核对](条文补录14034.lean#L875) · [第 49 条 · 处分对象与直接责任核对](条文补录14039.lean#L555) · [第 50 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1254) · [第 51 条 · 追责前提及认定核对](条文补录14034.lean#L893) · [第 52 条 · 何时开始施行](条文补录14202.lean#L1020) |
| [广西壮族自治区预算审查监督条例](原文/广西壮族自治区预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L389) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L305) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1133) · [第 4 条 · 机构身份与应办事项记录](条文补录14100.lean#L316) · [第 5 条 · 工作措施与目标分列核对](条文补录14111.lean#L164) · [第 6 条 · 机构身份与可选事项记录](条文补录14100.lean#L334) · [第 7 条 · 适用语境与选择办理](条文补录14137.lean#L725) · [第 8 条 · 机构身份与应办事项记录](条文补录14100.lean#L352) · [第 9 条 · 机构身份与应办事项记录](条文补录14100.lean#L370) · [第 10 条 · 机构身份与应办事项记录](条文补录14100.lean#L388) · [第 11 条 · 机构身份与应办事项记录](条文补录14100.lean#L406) · [第 12 条 · 机构身份与应办事项记录](条文补录14100.lean#L424) · [第 13 条 · 同句分段核对义务与可选行为](条文补录14106.lean#L858) · [第 14 条 · 机构身份与应办事项记录](条文补录14100.lean#L442) · [第 15 条 · 义务中的两项关联记录](条文补录14065.lean#L182) · [第 16 条 · 机构身份与应办事项记录](条文补录14100.lean#L460) · [第 17 条 · 适用语境与履行义务](条文补录14137.lean#L742) · [第 18 条 · 机构身份与应办事项记录](条文补录14100.lean#L478) · [第 19 条 · 机构身份与应办事项记录](条文补录14100.lean#L496) · [第 20 条 · 列举事项的分项归属](条文补录14049.lean#L828) · [第 21 条 · 义务履行逐份记录核对](条文补录14123.lean#L372) · [第 22 条 · 机构身份与应办事项记录](条文补录14100.lean#L514) · [第 23 条 · 转引依据与办理记录](条文补录14070.lean#L1178) · [第 24 条 · 同句分段核对义务与义务](条文补录14106.lean#L876) · [第 25 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L217) · [第 26 条 · 机构身份与应办事项记录](条文补录14100.lean#L532) · [第 27 条 · 列举事项的分项归属](条文补录14049.lean#L845) · [第 28 条 · 机构身份与应办事项记录](条文补录14100.lean#L550) · [第 29 条 · 禁止分支的明文例外](条文补录14141.lean#L138) · [第 30 条 · 可选行为记录](条文补录14102.lean#L544) · [第 31 条 · 完整前件与应办分支](条文补录14029.lean#L657) · [第 32 条 · 列举事项的分项归属](条文补录14049.lean#L862) · [33](广西壮族自治区预算审查监督条例.lean#L11) · [第 34 条 · 机构身份与应办事项记录](条文补录14100.lean#L568) · [第 35 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1272) · [第 36 条 · 适用语境与履行义务](条文补录14137.lean#L759) · [第 37 条 · 适用语境与履行义务](条文补录14137.lean#L776) · [第 38 条 · 机构身份与应办事项记录](条文补录14100.lean#L586) · [第 39 条 · 机构身份与应办事项记录](条文补录14100.lean#L604) · [第 40 条 · 列举事项的分项归属](条文补录14049.lean#L879) · [第 41 条 · 两处明示条件及对应事项核对](条文补录14026.lean#L1290) · [第 42 条 · 机构身份与应办事项记录](条文补录14100.lean#L622) · [第 43 条 · 机构身份与应办事项记录](条文补录14100.lean#L640) · [第 44 条 · 逐项要求的履行记录](条文补录14049.lean#L896) · [第 45 条 · 适用语境与选择办理](条文补录14137.lean#L793) · [第 46 条 · 按项核对办理要求](条文补录14061.lean#L1083) · [第 47 条 · 机构身份与可选事项记录](条文补录14100.lean#L658) · [第 48 条 · 机构身份与可选事项记录](条文补录14100.lean#L676) · [第 49 条 · 义务中的两项关联记录](条文补录14065.lean#L199) · [第 50 条 · 机构身份与应办事项记录](条文补录14100.lean#L694) · [第 51 条 · 机构身份与应办事项记录](条文补录14100.lean#L712) · [第 52 条 · 机构身份与应办事项记录](条文补录14100.lean#L730) · [53](广西壮族自治区预算审查监督条例.lean#L29) · [第 54 条 · 完整前件与应办分支](条文补录14029.lean#L674) · [第 55 条 · 适用语境与履行义务](条文补录14137.lean#L810) · [第 56 条 · 前件和对应事项之事后办理](条文补录19501.lean#L566) · [第 57 条 · 处理依据转引核对](条文补录14034.lean#L911) · [第 58 条 · 列举行为择一核对](条文补录14010.lean#L347) · [第 59 条 · 机构身份与可选事项记录](条文补录14100.lean#L748) · [第 60 条 · 指定主体实际经办的核对](条文补录14081.lean#L1438) · [第 61 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [第 62 条 · 何时开始施行](条文补录14202.lean#L1034) |
| [广西壮族自治区预防中小学生溺水若干规定](原文/广西壮族自治区预防中小学生溺水若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da) | 16 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L389) · [第 2 条 · 明示主体的整句履行义务](条文补录15008.lean#L147) · [第 3 条 · 适用语境与履行义务](条文补录14137.lean#L827) · [第 4 条 · 分工和事项分别核对](条文补录14042.lean#L145) · [第 5 条 · 适用语境与履行义务](条文补录14137.lean#L844) · [第 6 条 · 按引导语核对前两项义务](条文补录16302.lean#L215) · [第 7 条 · 适用语境与履行义务](条文补录14137.lean#L861) · [第 8 条 · 明示主体的整句履行义务](条文补录14902.lean#L623) · [第 9 条 · 机构身份与应办事项记录](条文补录14100.lean#L766) · [第 10 条 · 适用语境与履行义务](条文补录14137.lean#L878) · [第 11 条 · 列举的两种以上主体身份](条文补录31801.lean#L68) · [第 12 条 · 前件合读与行使权利](条文补录15304.lean#L1469) · [13](广西壮族自治区预防中小学生溺水若干规定.lean#L11) · [14](广西壮族自治区预防中小学生溺水若干规定.lean#L27) · [第 15 条 · 参照依据与可比性记录](条文补录14070.lean#L1194) · [第 16 条 · 何时开始施行](条文补录14202.lean#L1048) |
| [广西壮族自治区预防和查处窃电行为条例](原文/广西壮族自治区预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L407) · [第 2 条 · 分工和明示地域核对](条文补录14818.lean#L55) · [第 3 条 · 机构身份与应办事项记录](条文补录14100.lean#L784) · [4](广西壮族自治区预防和查处窃电行为条例.lean#L11) · [第 5 条 · 加强工作](条文补录14008.lean#L51) · [第 6 条 · 列举禁令的行为命中](条文补录14049.lean#L913) · [第 7 条 · 列举前两项归类核对](条文补录14056.lean#L198) · [第 8 条 · 按项核对办理规定](条文补录14061.lean#L1100) · [第 9 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1225) · [第 10 条 · 明示办理依据和办理记录](条文补录14014.lean#L369) · [第 11 条 · 列举事项的分项归属](条文补录14049.lean#L930) · [第 12 条 · 同句分段核对禁止与义务](条文补录14106.lean#L894) · [第 13 条 · 首项明确行为的行使权利](条文补录18401.lean#L895) · [第 14 条 · 完整前件与可选分支](条文补录14029.lean#L691) · [15](广西壮族自治区预防和查处窃电行为条例.lean#L26) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L1487) · [第 17 条 · 两处明示条件及对应事项核对](条文补录14813.lean#L48) · [第 18 条 · 责令事项及前提核对](条文补录14034.lean#L929) · [第 19 条 · 刑事责任分支](条文补录14127.lean#L624) · [第 20 条 · 责令事项及前提核对](条文补录14034.lean#L947) · [第 21 条 · 刑事责任分支](条文补录14127.lean#L637) · [第 22 条 · 刑事责任分支](条文补录14127.lean#L650) · [第 23 条 · 责令事项及前提核对](条文补录14034.lean#L965) · [第 24 条 · 处分对象及认定核对](条文补录14034.lean#L983) · [第 25 条 · 何时开始施行](条文补录14202.lean#L1065) |
| [广西壮族自治区预防未成年人犯罪条例](原文/广西壮族自治区预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60) | 53 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L407) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L642) · [第 3 条 · 同一记录办理事项核对](条文补录14007.lean#L283) · [第 4 条 · 加强工作力度核对](条文补录14108.lean#L247) · [第 5 条 · 列举前两项分别核对](条文补录14056.lean#L215) · [第 6 条 · 制度建设动作核对](条文补录14071.lean#L266) · [第 7 条 · 按引导语核对前两项义务](条文补录16302.lean#L232) · [第 8 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L827) · [第 9 条 · 遵照依据核对](条文补录14015.lean#L103) · [第 10 条 · 适用语境与履行义务](条文补录14137.lean#L895) · [第 11 条 · 按引导语核对前两项的归属](条文补录16302.lean#L249) · [第 12 条 · 机构身份与应办事项记录](条文补录14100.lean#L802) · [第 13 条 · 两项义务分句核对](条文补录14138.lean#L12) · [第 14 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L300) · [第 15 条 · 完整前件与应办分支](条文补录14029.lean#L708) · [第 16 条 · 政策表述与事项](条文补录14112.lean#L181) · [第 17 条 · 两项义务分句核对](条文补录14138.lean#L29) · [第 18 条 · 机构身份与应办事项记录](条文补录14100.lean#L820) · [第 19 条 · 机构身份与应办事项记录](条文补录14100.lean#L838) · [20](广西壮族自治区预防未成年人犯罪条例.lean#L11) · [第 21 条 · 有关部门协作的角色与方向](条文补录32901.lean#L9) · [第 22 条 · 明示途径核对](条文补录14015.lean#L116) · [第 23 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L318) · [第 24 条 · 适用语境与履行义务](条文补录14137.lean#L912) · [第 25 条 · 整句前提与履行义务](条文补录27101.lean#L113) · [第 26 条 · 适用语境与履行义务](条文补录14137.lean#L929) · [第 27 条 · 条件下的义务与禁止](条文补录14016.lean#L131) · [第 28 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1150) · [第 29 条 · 前件合读与履行义务](条文补录15304.lean#L1505) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 31 条 · 前件合读与履行义务](条文补录15304.lean#L1523) · [32](广西壮族自治区预防未成年人犯罪条例.lean#L30) · [第 33 条 · 分句前提与独立义务核查](条文补录19701.lean#L130) · [第 34 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 35 条 · 遵照依据核对](条文补录14808.lean#L12) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L912) · [第 37 条 · 条件与规范方向核对](条文补录14050.lean#L116) · [第 38 条 · 前件合读与履行义务](条文补录15304.lean#L1541) · [第 39 条 · 适用语境与履行义务](条文补录14137.lean#L946) · [第 40 条 · 所据情况和办理记录](条文补录14807.lean#L29) · [第 41 条 · 对字限定与同案行为核对](条文补录14018.lean#L191) · [第 42 条 · 适用语境与履行义务](条文补录14137.lean#L963) · [第 43 条 · 单独分句中的履行义务](条文补录16401.lean#L1145) · [第 44 条 · 及时办理](条文补录14115.lean#L156) · [第 45 条 · 政策表述与事项](条文补录14112.lean#L195) · [第 46 条 · 处理依据转引核对](条文补录14034.lean#L1001) · [第 47 条 · 处分对象及认定核对](条文补录14034.lean#L1019) · [第 48 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L555) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L1343) · [第 50 条 · 后续条件和初始情形分开核对](条文补录14026.lean#L1308) · [第 51 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L388) · [第 52 条 · 定义的属类与限定语核对](条文补录14037.lean#L11) · [第 53 条 · 何时开始施行](条文补录14202.lean#L1079) |
| [广西壮族自治区风景名胜区管理条例](原文/广西壮族自治区风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L425) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L806) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L660) · [第 4 条 · 机构身份与应办事项记录](条文补录14100.lean#L856) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L1455) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L1472) · [第 7 条 · 适用语境与履行义务](条文补录14137.lean#L980) · [第 8 条 · 并列主体的禁止行为](条文补录14116.lean#L746) · [第 9 条 · 义务中的两个备选分支](条文补录14103.lean#L282) · [第 10 条 · 同句分段核对禁止与禁止](条文补录14106.lean#L912) · [第 11 条 · 按引导语核对前两项的归属](条文补录16302.lean#L266) · [第 12 条 · 按项核对办理规定](条文补录14061.lean#L1117) · [第 13 条 · 完整前件与指定办理分支](条文补录14029.lean#L725) · [第 14 条 · 适用语境与履行义务](条文补录14137.lean#L997) · [第 15 条 · 逐项要求的履行记录](条文补录14049.lean#L947) · [第 16 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L60) · [第 17 条 · 适用语境与履行义务](条文补录14137.lean#L1014) · [第 18 条 · 指定事件之后的办理记录](条文补录14052.lean#L1162) · [19](广西壮族自治区风景名胜区管理条例.lean#L11) · [第 20 条 · 并列主体的禁止行为](条文补录14116.lean#L761) · [第 21 条 · 适用语境与履行义务](条文补录14137.lean#L1031) · [第 22 条 · 完整前件与应办分支](条文补录14029.lean#L742) · [第 23 条 · 适用语境与禁止行为](条文补录14137.lean#L1048) · [24](广西壮族自治区风景名胜区管理条例.lean#L31) · [第 25 条 · 指定事件之后的办理记录](条文补录14052.lean#L1178) · [第 26 条 · 指定主体实际经办的核对](条文补录14081.lean#L1489) · [第 27 条 · 适用语境与履行义务](条文补录14137.lean#L1065) · [第 28 条 · 主语或事项与履行记录](条文补录14045.lean#L1653) · [第 29 条 · 机构身份与应办事项记录](条文补录14100.lean#L874) · [第 30 条 · 同句分段核对禁止与义务](条文补录14106.lean#L930) · [第 31 条 · 经指定机关办理的程序前提](条文补录29201.lean#L206) · [第 32 条 · 机构身份与应办事项记录](条文补录14100.lean#L892) · [第 33 条 · 直接禁止行为](条文补录14128.lean#L325) · [第 34 条 · 按引导语核对前两项禁止事项](条文补录16302.lean#L283) · [第 35 条 · 机构身份与应办事项记录](条文补录14100.lean#L910) · [第 36 条 · 指定主体实际经办的核对](条文补录14081.lean#L1506) · [第 37 条 · 处理依据转引核对](条文补录14034.lean#L1037) · [第 38 条 · 责令停止事项核对](条文补录14035.lean#L326) · [第 39 条 · 责令事项核对](条文补录14124.lean#L68) · [第 40 条 · 责令改正事项核对](条文补录14035.lean#L341) · [第 41 条 · 责令限期改正事项核对](条文补录14035.lean#L356) · [第 42 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L1361) · [第 43 条 · 责令事项及前提核对](条文补录14034.lean#L1055) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1379) · [第 45 条 · 刑事责任分支](条文补录14127.lean#L663) · [第 46 条 · 赔偿和致损归属核对](条文补录14034.lean#L1073) · [第 47 条 · 机关承办候选逐项核对](条文补录14087.lean#L58) · [第 48 条 · 何时开始施行](条文补录14202.lean#L1093) |
| [广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例](原文/广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L443) · [第 2 条 · 同版术语与属类核对](条文补录14145.lean#L63) · [第 3 条 · 义务履行逐份记录核对](条文补录14123.lean#L390) · [第 4 条 · 机构身份与职责记录](条文补录14100.lean#L928) · [第 5 条 · 机构身份与应办事项记录](条文补录14100.lean#L946) · [第 6 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1167) · [第 7 条 · 机构身份与应办事项记录](条文补录14100.lean#L964) · [第 8 条 · 适用语境与行使权利](条文补录14137.lean#L1082) · [第 9 条 · 适用语境与履行义务](条文补录14137.lean#L1099) · [第 10 条 · 逐项要求的履行记录](条文补录14049.lean#L964) · [第 11 条 · 适用语境与禁止行为](条文补录14137.lean#L1116) · [第 12 条 · 完整前件与应办分支](条文补录14029.lean#L759) · [第 13 条 · 正向行为及其限定核对](条文补录14834.lean#L44) · [第 14 条 · 明列经办方与办理记录](条文补录14002.lean#L432) · [第 15 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L117) · [第 16 条 · 主语或事项与履行记录](条文补录14045.lean#L1671) · [第 17 条 · 前件合读与履行义务](条文补录15304.lean#L1613) · [第 18 条 · 逐项要求的履行记录](条文补录14049.lean#L981) · [第 19 条 · 禁令中的两个并列分支](条文补录14103.lean#L300) · [第 20 条 · 完整前件与应办分支](条文补录14029.lean#L776) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L810) · [第 22 条 · 事项及完整规范内容核对·禁止行为](条文补录15201.lean#L11) · [第 23 条 · 完整前件与应办分支](条文补录14029.lean#L793) · [24](广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例.lean#L11) · [25](广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例.lean#L33) · [第 26 条 · 义务中的两项关联记录](条文补录14065.lean#L216) · [第 27 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L184) · [第 28 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15402.lean#L114) · [第 29 条 · 机构身份与应办事项记录](条文补录14100.lean#L982) · [第 30 条 · 机构身份与应办事项记录](条文补录14100.lean#L1000) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15402.lean#L131) · [第 32 条 · 前件合读与履行义务](条文补录15304.lean#L1631) · [第 33 条 · 机构身份与应办事项记录](条文补录14100.lean#L1018) · [第 34 条 · 机构身份与应办事项记录](条文补录14100.lean#L1036) · [第 35 条 · 机构身份与应办事项记录](条文补录14100.lean#L1054) · [第 36 条 · 处理依据转引核对](条文补录14034.lean#L1091) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1397) · [第 38 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L402) · [第 39 条 · 按引导语核对前两项的归属](条文补录16302.lean#L317) · [第 40 条 · 按引导语核对前两项的归属](条文补录16302.lean#L334) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L572) · [第 42 条 · 明示承办与办理环节](条文补录14806.lean#L26) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L589) · [第 44 条 · 处分对象与直接责任核对](条文补录14039.lean#L571) · [第 45 条 · 程度条件与前段情形分开核对](条文补录14026.lean#L1326) · [第 46 条 · 单独分句中的选择办理](条文补录16401.lean#L1181) · [第 47 条 · 明示承办与办理环节](条文补录14012.lean#L234) · [第 48 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L678) · [第 49 条 · 何时开始施行](条文补录14202.lean#L1121) |
| [广西壮族自治区高新技术产业开发区条例](原文/广西壮族自治区高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L461) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L174) · [第 3 条 · 直接适用与事项核对](条文补录14011.lean#L277) · [第 4 条 · 适用语境与履行义务](条文补录14137.lean#L1133) · [第 5 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1184) · [第 6 条 · 两项措施逐项核对](条文补录14111.lean#L183) · [第 7 条 · 指定事件之后的办理记录](条文补录14052.lean#L1194) · [8](广西壮族自治区高新技术产业开发区条例.lean#L11) · [第 9 条 · 办理依据核对](条文补录14030.lean#L12) · [第 10 条 · 职责清单中适用项目的记录](条文补录14049.lean#L998) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 12 条 · 职责清单中适用项目的记录](条文补录14049.lean#L1015) · [第 13 条 · 授权范围和办理记录](条文补录14014.lean#L386) · [第 14 条 · 职责清单中适用项目的记录](条文补录14049.lean#L1032) · [第 15 条 · 应为事项正反记录核对](条文补录14025.lean#L352) · [第 16 条 · 限定方式与履行义务](条文补录14137.lean#L1150) · [第 17 条 · 机构身份与应办事项记录](条文补录14100.lean#L1072) · [第 18 条 · 适用语境与履行义务](条文补录14137.lean#L1167) · [第 19 条 · 机构身份与应办事项记录](条文补录14100.lean#L1090) · [第 20 条 · 机构身份与应办事项记录](条文补录14100.lean#L1108) · [第 21 条 · 指定主体实际经办的核对](条文补录14081.lean#L1523) · [第 22 条 · 两项措施逐项核对](条文补录14111.lean#L202) · [第 23 条 · 工作措施与目标分列核对](条文补录14111.lean#L221) · [第 24 条 · 同一事项的多项并列要求](条文补录31901.lean#L53) · [25](广西壮族自治区高新技术产业开发区条例.lean#L32) · [第 26 条 · 单项政策用词核对](条文补录14113.lean#L86) · [第 27 条 · 转引依据与办理记录](条文补录14070.lean#L1210) · [第 28 条 · 机构身份与应办事项记录](条文补录14100.lean#L1126) · [第 29 条 · 适用语境与履行义务](条文补录14137.lean#L1184) · [第 30 条 · 机构身份与应办事项记录](条文补录14100.lean#L1144) · [第 31 条 · 机构身份与应办事项记录](条文补录14100.lean#L1162) · [第 32 条 · 机构身份与可选事项记录](条文补录14100.lean#L1180) · [第 33 条 · 指定主体实际经办的核对](条文补录14081.lean#L1540) · [第 34 条 · 机构身份与应办事项记录](条文补录14100.lean#L1198) · [第 35 条 · 适用语境与履行义务](条文补录14137.lean#L1201) · [第 36 条 · 机构身份与应办事项记录](条文补录14100.lean#L1216) · [第 37 条 · 处理依据转引核对](条文补录14034.lean#L1109) · [第 38 条 · 处分对象及认定核对](条文补录14034.lean#L1127) · [第 39 条 · 参照依据与可比性记录](条文补录14070.lean#L1226) · [第 40 条 · 何时开始施行](条文补录14202.lean#L1135) |
| [广西壮族自治区高速公路条例](原文/广西壮族自治区高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14047.lean#L479) · [第 2 条 · 地域边界与适用事项比对](条文补录14129.lean#L821) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1201) · [第 4 条 · 机构身份与应办事项记录](条文补录14100.lean#L1234) · [第 5 条 · 前件合读与履行义务](条文补录15304.lean#L1649) · [第 6 条 · 工作措施与目标分列核对](条文补录14111.lean#L240) · [第 7 条 · 同句分段核对禁止与义务](条文补录14106.lean#L948) · [第 8 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1218) · [第 9 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1235) · [第 10 条 · 适用语境与履行义务](条文补录14137.lean#L1218) · [第 11 条 · 同句分段核对义务与义务](条文补录14106.lean#L966) · [12](广西壮族自治区高速公路条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14100.lean#L1252) · [第 14 条 · 机构身份与应办事项记录](条文补录14100.lean#L1270) · [第 15 条 · 完整前件与应办分支](条文补录14029.lean#L810) · [第 16 条 · 同一义务下的连续要求记录](条文补录14005.lean#L1252) · [第 17 条 · 遵照依据核对](条文补录14015.lean#L129) · [第 18 条 · 适用语境与履行义务](条文补录14137.lean#L1235) · [19](广西壮族自治区高速公路条例.lean#L29) · [第 20 条 · 指定主体共同办理的核对](条文补录14081.lean#L1557) · [第 21 条 · 指定事件之后的办理记录](条文补录14052.lean#L1210) · [第 22 条 · 触发事实下的义务记录](条文补录14051.lean#L455) · [第 23 条 · 列举禁令的行为命中](条文补录14049.lean#L1049) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15402.lean#L148) · [第 25 条 · 前件合读与行使权利](条文补录15304.lean#L1667) · [第 26 条 · 机构身份与应办事项记录](条文补录14100.lean#L1288) · [第 27 条 · 机构身份与职责记录](条文补录14100.lean#L1306) · [第 28 条 · 前件合读与履行义务](条文补录15304.lean#L1685) · [第 29 条 · 依指定依据办理](条文补录14115.lean#L169) · [第 30 条 · 适用语境与履行义务](条文补录14137.lean#L1252) · [第 31 条 · 主语或事项与履行记录](条文补录14045.lean#L1689) · [第 32 条 · 前件合读与选择办理](条文补录15304.lean#L1703) · [第 33 条 · 前件合读与禁止行为](条文补录15304.lean#L1721) · [第 34 条 · 适用语境与履行义务](条文补录14137.lean#L1269) · [第 35 条 · 同句分段核对义务与义务](条文补录14831.lean#L12) · [第 36 条 · 单项禁止记录核对](条文补录14013.lean#L252) · [第 37 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L144) · [第 38 条 · 前件合读与选择办理](条文补录15304.lean#L1739) · [第 39 条 · 明示主体的整句履行义务](条文补录14902.lean#L640) · [第 40 条 · 适用语境与履行义务](条文补录14137.lean#L1286) · [第 41 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L1243) · [第 42 条 · 处理依据转引核对](条文补录14034.lean#L1145) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1415) · [第 44 条 · 列举情形择一核对](条文补录14010.lean#L361) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1433) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1451) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1469) · [第 48 条 · 刑事责任分支](条文补录14127.lean#L676) · [第 49 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L192) · [第 50 条 · 列举事项的分项归属](条文补录14049.lean#L1066) · [第 51 条 · 何时开始施行](条文补录14202.lean#L1149) |
| [海峡两岸（广西玉林）农业合作试验区条例](原文/海峡两岸（广西玉林）农业合作试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L301) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L67) · [第 3 条 · 法规适用、工作职责和服务内容](条文补录41101.lean#L432) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L924) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1261) · [第 6 条 · 首项核对明列职责](条文补录17501.lean#L831) · [第 7 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L137) · [第 8 条 · 指定主体实际经办的核对](条文补录14418.lean#L112) · [第 9 条 · 适用语境与选择办理](条文补录14431.lean#L487) · [第 10 条 · 完整前件与指定办理分支](条文补录14407.lean#L45) · [第 11 条 · 按引导语核对前两项的归属](条文补录16302.lean#L368) · [第 12 条 · 按项核对政策支持](条文补录14413.lean#L12) · [13](海峡两岸（广西玉林）农业合作试验区条例.lean#L11) · [第 14 条 · 同一记录可选事项核对](条文补录14403.lean#L27) · [第 15 条 · 完整引文语境下的选择办理](条文补录17801.lean#L569) · [第 16 条 · 转引依据与办理记录](条文补录14415.lean#L42) · [第 17 条 · 完整引文语境下的选择办理](条文补录17801.lean#L587) · [第 18 条 · 报请批准或通过与结果记录](条文补录14429.lean#L13) · [第 19 条 · 完整引文语境下的选择办理](条文补录17801.lean#L605) · [第 20 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L58) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1279) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1297) · [第 23 条 · 适用语境与履行义务](条文补录14431.lean#L504) · [第 24 条 · 实际情况和需要核对](条文补录14401.lean#L11) · [第 25 条 · 直接禁止行为](条文补录14839.lean#L65) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1315) · [27](海峡两岸（广西玉林）农业合作试验区条例.lean#L29) · [第 28 条 · 农业合作试验区经营优惠](条文补录38201.lean#L7) · [第 29 条 · 何时开始施行](条文补录14409.lean#L174) |
| [广西壮族自治区乡村清洁条例](原文/广西壮族自治区乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14805.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L31) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 禁止](行为规范001.lean#L39) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 15 条 · 清单职责适用](条文补录2001.lean#L13) · [第 16 条 · 周期办理](条文补录1201.lean#L13) · [第 17 条 · 禁止行为](条文补录001.lean#L14) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L55) · [第 24 条 · 规定要求核对](条文补录1401.lean#L39) · [第 25 条 · 并列两项任务](条文补录1101.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L63) · [第 28 条 · 直接负责事项](条文补录801.lean#L26) · [第 29 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L67) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 33 条 · 义务](行为规范001.lean#L71) · [第 34 条 · 义务](行为规范001.lean#L75) · [第 35 条 · 义务](行为规范001.lean#L79) · [第 36 条 · 义务](行为规范001.lean#L83) · [第 37 条 · 义务](行为规范001.lean#L87) · [第 38 条 · 主体许可行为](条文补录901.lean#L12) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L33) · [第 41 条 · 罚款区间](条文补录001.lean#L53) · [第 42 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 43 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 45 条 · 何时开始施行](条文补录14201.lean#L112) |
| [广西壮族自治区人民代表大会议事规则](原文/广西壮族自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791) | 72 | [第 1 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 决定审批主体](条文补录2201.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 比例下限](条文补录101.lean#L13) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 9 条 · 前件和对应事项之事前办理](条文补录19501.lean#L44) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 决定审批主体](条文补录2201.lean#L25) · [第 13 条 · 可选行为记录](条文补录9901.lean#L12) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L26) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 22 条 · 制定编制主体](条文补录2201.lean#L38) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 24 条 · 决定审批主体](条文补录2201.lean#L51) · [第 25 条 · 办理程度核对](条文补录2501.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 文件送达要求](条文补录2401.lean#L11) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 主体许可行为](条文补录901.lean#L25) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 36 条 · 决定审批主体](条文补录2201.lean#L64) · [第 37 条 · 及时办理](条文补录1201.lean#L26) · [第 38 条 · 及时办理](条文补录1201.lean#L39) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 40 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 42 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 44 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 45 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 46 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 47 条 · 公示公开要求](条文补录2401.lean#L24) · [第 48 条 · 条件义务](条文补录401.lean#L15) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 50 条 · 登记备案要求](条文补录2401.lean#L37) · [第 51 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 54 条 · 条件义务](条文补录401.lean#L28) · [第 55 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 56 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 57 条 · 必经手续要求](条文补录3501.lean#L13) · [第 58 条 · 可选行为记录](条文补录9901.lean#L31) · [第 59 条 · 主体许可行为](条文补录901.lean#L38) · [第 60 条 · 条件义务](条文补录401.lean#L41) · [第 61 条 · 义务](行为规范001.lean#L20) · [第 62 条 · 义务](行为规范001.lean#L24) · [第 63 条 · 条件许可行为](条文补录901.lean#L51) · [第 64 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 65 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 66 条 · 过半数](条文补录101.lean#L41) · [第 67 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 68 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 69 条 · 公告发布主体](条文补录2201.lean#L77) · [第 70 条 · 公告发布主体](条文补录2201.lean#L90) · [第 71 条 · 及时办理](条文补录1201.lean#L52) · [第 72 条 · 何时开始施行](条文补录14201.lean#L261) |
| [广西壮族自治区平陆运河保护与管理条例](原文/广西壮族自治区平陆运河保护与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 制定文件](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 义务](行为规范001.lean#L102) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 前件合读与选择办理](条文补录15302.lean#L1505) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L862) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 条件禁止](条文补录401.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L106) · [第 19 条 · 义务](行为规范001.lean#L110) · [第 20 条 · 义务](行为规范001.lean#L114) · [第 21 条 · 禁止行为与对象同案核对](条文补录14834.lean#L28) · [第 22 条 · 并列两项任务](条文补录1101.lean#L39) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L118) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 并列四项任务](条文补录1101.lean#L52) · [第 28 条 · 并列三项任务](条文补录1101.lean#L65) · [第 29 条 · 法律法规转致](条文补录1001.lean#L13) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L66) · [第 32 条 · 何时开始施行](条文补录001.lean#L81) |
| [广西壮族自治区水污染防治条例](原文/广西壮族自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 县级以上职责](条文补录701.lean#L27) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 县级以上职责](条文补录701.lean#L40) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L125) · [第 9 条 · 义务](行为规范001.lean#L129) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 11 条 · 明列依据与可选行为核对](条文补录7401.lean#L56) · [第 12 条 · 会同分工核对](条文补录4401.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 条件禁止](条文补录401.lean#L80) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 公示公开要求](条文补录2401.lean#L50) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 数量下限](条文补录101.lean#L55) · [第 19 条 · 义务](行为规范001.lean#L133) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L137) · [第 23 条 · 公示公开要求](条文补录2401.lean#L63) · [第 24 条 · 分句条件义务](条文补录601.lean#L40) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 26 条 · 义务](行为规范001.lean#L141) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L587) · [第 28 条 · 明示必要前提与行为顺序](条文补录23301.lean#L56) · [第 29 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L262) · [第 30 条 · 义务](行为规范001.lean#L145) · [第 31 条 · 义务](行为规范001.lean#L149) · [第 32 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L129) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 34 条 · 并列行为核对](条文补录2301.lean#L40) · [第 35 条 · 义务](行为规范001.lean#L153) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 37 条 · 义务](行为规范001.lean#L157) · [第 38 条 · 并列行为核对](条文补录2301.lean#L54) · [第 39 条 · 义务](行为规范001.lean#L161) · [第 40 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 41 条 · 义务](行为规范001.lean#L165) · [第 42 条 · 义务](行为规范001.lean#L169) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 44 条 · 主体许可行为](条文补录901.lean#L64) · [第 45 条 · 办理程度核对](条文补录2501.lean#L26) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 47 条 · 并列行为核对](条文补录2301.lean#L68) · [第 48 条 · 义务](行为规范001.lean#L173) · [第 49 条 · 义务](行为规范001.lean#L177) · [第 50 条 · 义务](行为规范001.lean#L181) · [第 51 条 · 及时办理](条文补录1201.lean#L65) · [第 52 条 · 义务](行为规范001.lean#L185) · [第 53 条 · 禁止](行为规范001.lean#L189) · [第 54 条 · 义务](行为规范001.lean#L193) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 56 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L791) · [第 57 条 · 分句条件义务](条文补录601.lean#L66) · [第 58 条 · 及时办理](条文补录1201.lean#L78) · [第 59 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L283) · [第 60 条 · 前件合读与履行义务](条文补录15303.lean#L821) · [第 61 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 63 条 · 义务](行为规范001.lean#L197) · [第 64 条 · 制定编制主体](条文补录2201.lean#L103) · [第 65 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 66 条 · 分句条件义务](条文补录601.lean#L79) · [第 67 条 · 及时办理](条文补录1201.lean#L91) · [第 68 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 69 条 · 义务](行为规范001.lean#L201) · [第 70 条 · 义务](行为规范001.lean#L205) · [第 71 条 · 条件义务](条文补录401.lean#L93) · [第 72 条 · 法律法规转致](条文补录1001.lean#L26) · [第 73 条 · 罚款区间](条文补录001.lean#L94) · [第 74 条 · 罚款区间](条文补录001.lean#L107) · [第 75 条 · 罚款区间](条文补录001.lean#L120) · [第 76 条 · 罚款区间](条文补录001.lean#L133) · [第 77 条 · 罚款区间](条文补录001.lean#L146) · [第 78 条 · 罚款区间](条文补录001.lean#L162) · [第 79 条 · 罚款区间](数值规则.lean#L37) · [第 80 条 · 罚款区间](条文补录001.lean#L178) · [第 81 条 · 罚款区间](条文补录001.lean#L191) · [第 82 条 · 罚款区间](条文补录001.lean#L204) · [第 83 条 · 罚款区间](条文补录001.lean#L217) · [第 84 条 · 罚款区间](条文补录001.lean#L230) · [第 85 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L749) · [第 86 条 · 任一情形](条文补录001.lean#L243) · [第 87 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 88 条 · 何时开始施行](条文补录14202.lean#L241) |
| [广西壮族自治区生态文明建设促进条例](原文/广西壮族自治区生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705) | 70 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L212) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 6 条 · 各级职责](条文补录701.lean#L53) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 编制文件](条文补录1601.lean#L64) · [第 10 条 · 明确事项核对](条文补录3001.lean#L38) · [第 11 条 · 并列行为核对](条文补录2301.lean#L82) · [第 12 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 14 条 · 义务](行为规范001.lean#L220) · [第 15 条 · 义务](行为规范001.lean#L224) · [第 16 条 · 义务](行为规范001.lean#L228) · [第 17 条 · 义务](行为规范001.lean#L232) · [第 18 条 · 义务](行为规范001.lean#L236) · [第 19 条 · 义务](行为规范001.lean#L240) · [第 20 条 · 义务](行为规范001.lean#L244) · [第 21 条 · 义务](行为规范001.lean#L248) · [第 22 条 · 义务](行为规范001.lean#L252) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 24 条 · 县级以上职责](条文补录701.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L256) · [第 26 条 · 义务](行为规范001.lean#L260) · [第 27 条 · 县级以上职责](条文补录701.lean#L79) · [第 28 条 · 义务](行为规范001.lean#L264) · [第 29 条 · 义务](行为规范001.lean#L268) · [第 30 条 · 义务](行为规范001.lean#L272) · [第 31 条 · 推动职责核对](条文补录2801.lean#L39) · [第 32 条 · 义务](行为规范001.lean#L276) · [第 33 条 · 县级以上职责](条文补录701.lean#L92) · [第 34 条 · 义务](行为规范001.lean#L280) · [第 35 条 · 义务](行为规范001.lean#L284) · [第 36 条 · 加强工作](条文补录1701.lean#L25) · [第 37 条 · 两项禁止](条文补录601.lean#L92) · [第 38 条 · 义务](行为规范001.lean#L288) · [第 39 条 · 义务](行为规范001.lean#L292) · [第 40 条 · 义务](行为规范001.lean#L296) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 42 条 · 义务](行为规范001.lean#L300) · [第 43 条 · 义务](行为规范001.lean#L304) · [第 44 条 · 义务](行为规范001.lean#L308) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1389) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 47 条 · 义务](行为规范001.lean#L312) · [第 48 条 · 义务](行为规范001.lean#L316) · [第 49 条 · 义务](行为规范001.lean#L320) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 51 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L911) · [第 52 条 · 义务](行为规范001.lean#L324) · [第 53 条 · 县级以上职责](条文补录701.lean#L105) · [第 54 条 · 义务](行为规范001.lean#L328) · [第 55 条 · 义务](行为规范001.lean#L332) · [第 56 条 · 义务](行为规范001.lean#L336) · [第 57 条 · 义务](行为规范001.lean#L340) · [第 58 条 · 义务](行为规范001.lean#L344) · [第 59 条 · 义务](行为规范001.lean#L348) · [第 60 条 · 义务](行为规范001.lean#L352) · [第 61 条 · 义务](行为规范001.lean#L356) · [第 62 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 63 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 64 条 · 及时办理](条文补录1201.lean#L104) · [第 65 条 · 法律法规转致](条文补录1001.lean#L52) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 67 条 · 罚款区间](数值规则.lean#L50) · [第 68 条 · 罚款区间](条文补录001.lean#L266) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 70 条 · 何时开始施行](条文补录001.lean#L281) |
| [广西壮族自治区立法条例](原文/广西壮族自治区立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8) | 93 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L235) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 13 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 14 条 · 行使条件与依据](条文补录2101.lean#L116) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L52) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 过半数](条文补录101.lean#L66) · [第 29 条 · 公告发布主体](条文补录2201.lean#L116) · [第 30 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 31 条 · 决定审批主体](条文补录2201.lean#L129) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 35 条 · 派员职责核对](条文补录2801.lean#L65) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 37 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 40 条 · 报告报送要求](条文补录2401.lean#L76) · [第 41 条 · 数量下限](条文补录101.lean#L79) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 43 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 44 条 · 并列行为核对](条文补录2301.lean#L96) · [第 45 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 46 条 · 可选决策程序](条文补录3101.lean#L82) · [第 47 条 · 报告报送要求](条文补录2401.lean#L89) · [第 48 条 · 过半数](条文补录101.lean#L90) · [第 49 条 · 可选办理方式](条文补录3101.lean#L96) · [第 50 条 · 公告发布主体](条文补录2201.lean#L142) · [第 51 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 52 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 53 条 · 条件许可行为](条文补录901.lean#L77) · [第 54 条 · 说明与告知内容核对](条文补录3001.lean#L64) · [第 55 条 · 过半数](条文补录101.lean#L105) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 57 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 58 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 59 条 · 阶段义务](条文补录501.lean#L15) · [第 60 条 · 决定审批主体](条文补录2201.lean#L155) · [第 61 条 · 条件许可行为](条文补录901.lean#L90) · [第 62 条 · 说明与告知内容核对](条文补录3001.lean#L77) · [第 63 条 · 本地机关的归属和特定职务](条文补录31401.lean#L185) · [第 64 条 · 过半数](条文补录101.lean#L119) · [第 65 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 66 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 67 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 68 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 70 条 · 过半数](条文补录101.lean#L134) · [第 71 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 72 条 · 日数余量](条文补录001.lean#L294) · [第 73 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 74 条 · 期限余量](数值规则.lean#L63) · [第 75 条 · 日数余量](条文补录001.lean#L307) · [第 76 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 77 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 78 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 79 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 80 条 · 分句前提与独立义务核查](条文补录19701.lean#L96) · [第 81 条 · 及时办理](条文补录1201.lean#L117) · [第 82 条 · 条件义务](条文补录401.lean#L119) · [第 83 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 84 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 85 条 · 条件义务](条文补录401.lean#L132) · [第 86 条 · 主体许可行为](条文补录901.lean#L103) · [第 87 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 88 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 89 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 90 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 91 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 92 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 93 条 · 何时开始施行](条文补录14202.lean#L720) |
| [广西壮族自治区粮食安全保障条例](原文/广西壮族自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 3 条 · 义务](行为规范001.lean#L363) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [第 7 条 · 义务](行为规范001.lean#L367) · [第 8 条 · 县级以上职责](条文补录701.lean#L118) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 10 条 · 义务](行为规范001.lean#L371) · [第 11 条 · 义务](行为规范001.lean#L375) · [第 12 条 · 义务](行为规范001.lean#L379) · [第 13 条 · 义务](行为规范001.lean#L383) · [第 14 条 · 义务](行为规范001.lean#L387) · [第 15 条 · 义务](行为规范001.lean#L391) · [第 16 条 · 义务](行为规范001.lean#L395) · [第 17 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L399) · [第 21 条 · 许可条件与方式](条文补录2101.lean#L181) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 25 条 · 县级以上职责](条文补录701.lean#L131) · [第 26 条 · 义务](行为规范001.lean#L403) · [第 27 条 · 期限余量](数值规则.lean#L76) · [第 28 条 · 义务](行为规范001.lean#L407) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 30 条 · 义务](行为规范001.lean#L411) · [第 31 条 · 办理管理主体](条文补录2201.lean#L168) · [第 32 条 · 义务](行为规范001.lean#L415) · [第 33 条 · 县级以上职责](条文补录701.lean#L144) · [第 34 条 · 县级以上职责](条文补录701.lean#L157) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L91) · [第 36 条 · 罚款区间](条文补录001.lean#L321) · [第 37 条 · 罚款区间](条文补录001.lean#L334) · [第 38 条 · 何时开始施行](条文补录001.lean#L347) |
| [广西壮族自治区食品安全条例](原文/广西壮族自治区食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 5 条 · 村居委员会职责](条文补录701.lean#L170) · [第 6 条 · 义务](行为规范001.lean#L422) · [第 7 条 · 清单职责适用](条文补录2001.lean#L41) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L426) · [第 10 条 · 义务](行为规范001.lean#L430) · [第 11 条 · 义务](行为规范001.lean#L434) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 16 条 · 义务](行为规范001.lean#L438) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L63) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 23 条 · 分项义务](条文补录301.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L442) · [第 25 条 · 分项义务](条文补录301.lean#L51) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 27 条 · 义务](行为规范001.lean#L446) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 义务](行为规范001.lean#L450) · [第 30 条 · 条件义务](条文补录401.lean#L158) · [第 31 条 · 分项义务](条文补录301.lean#L71) · [第 32 条 · 分项义务](条文补录301.lean#L90) · [第 33 条 · 分项义务](条文补录301.lean#L107) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 35 条 · 分项义务](条文补录301.lean#L127) · [第 36 条 · 分项义务](条文补录301.lean#L147) · [第 37 条 · 义务](行为规范001.lean#L454) · [第 38 条 · 会同办理](条文补录1201.lean#L143) · [第 39 条 · 义务](行为规范001.lean#L458) · [第 40 条 · 义务](行为规范001.lean#L462) · [第 41 条 · 条件义务](条文补录401.lean#L171) · [第 42 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 43 条 · 期限余量](数值规则.lean#L92) · [第 44 条 · 义务](行为规范001.lean#L466) · [第 45 条 · 分项义务](条文补录301.lean#L167) · [第 46 条 · 分项义务](条文补录301.lean#L186) · [第 47 条 · 禁止](行为规范001.lean#L470) · [第 48 条 · 规定要求核对](条文补录1401.lean#L65) · [第 49 条 · 前件合读与履行义务](条文补录15304.lean#L1559) · [第 50 条 · 分项义务](条文补录301.lean#L208) · [第 51 条 · 完整引文语境下的履行义务](条文补录17801.lean#L551) · [第 52 条 · 按引导语核对前两项的归属](条文补录16302.lean#L300) · [第 53 条 · 义务](行为规范001.lean#L474) · [第 54 条 · 前件合读与选择办理](条文补录15304.lean#L1577) · [第 55 条 · 前件合读与履行义务](条文补录15304.lean#L1595) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 57 条 · 义务](行为规范001.lean#L478) · [第 58 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 59 条 · 县级以上职责](条文补录701.lean#L183) · [第 60 条 · 列举情形之一](条文补录301.lean#L231) · [第 61 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 62 条 · 及时办理](条文补录1201.lean#L156) · [第 63 条 · 单独分句中的选择办理](条文补录16401.lean#L1163) · [第 64 条 · 县级以上职责](条文补录701.lean#L196) · [第 65 条 · 工作日数余量](条文补录001.lean#L360) · [第 66 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 67 条 · 罚款区间](条文补录001.lean#L375) · [第 68 条 · 罚款区间](条文补录001.lean#L393) · [第 69 条 · 罚款区间](条文补录001.lean#L415) · [第 70 条 · 罚款区间](条文补录001.lean#L430) · [第 71 条 · 罚款上限](条文补录101.lean#L147) · [第 72 条 · 罚款区间](条文补录001.lean#L444) · [第 73 条 · 罚款区间](条文补录001.lean#L457) · [第 74 条 · 罚款区间](条文补录001.lean#L471) · [第 75 条 · 罚款区间](条文补录001.lean#L489) · [第 76 条 · 罚款区间](条文补录001.lean#L503) · [第 77 条 · 罚款区间](条文补录001.lean#L518) · [第 78 条 · 罚款区间](条文补录001.lean#L531) · [第 79 条 · 罚款区间](条文补录001.lean#L548) · [第 80 条 · 罚款区间](条文补录001.lean#L563) · [第 81 条 · 罚款区间](条文补录001.lean#L576) · [第 82 条 · 罚款区间](条文补录001.lean#L590) · [第 83 条 · 罚款区间](条文补录001.lean#L603) · [第 84 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 85 条 · 按参照援引核对办理](条文补录9401.lean#L88) · [第 86 条 · 列明范围的单向归入](条文补录19401.lean#L100) · [第 87 条 · 何时开始施行](条文补录14202.lean#L1107) |
| [广西壮族自治区饮用水水源保护条例](原文/广西壮族自治区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L252) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 县级以上职责](条文补录701.lean#L209) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 8 条 · 义务](行为规范001.lean#L485) · [第 9 条 · 义务](行为规范001.lean#L489) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L493) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 14 条 · 制定编制主体](条文补录2201.lean#L181) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 16 条 · 决定审批主体](条文补录2201.lean#L194) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 19 条 · 并列行为核对](条文补录2301.lean#L110) · [第 20 条 · 义务](行为规范001.lean#L497) · [第 21 条 · 决定审批主体](条文补录2201.lean#L207) · [第 22 条 · 标准规范核对](条文补录1401.lean#L78) · [第 23 条 · 按引导语核对前两项禁止事项](条文补录16302.lean#L351) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L164) · [第 25 条 · 分项禁止](条文补录301.lean#L268) · [第 26 条 · 禁止行为](条文补录001.lean#L616) · [第 27 条 · 禁止行为](条文补录001.lean#L634) · [第 28 条 · 禁止行为](条文补录001.lean#L650) · [第 29 条 · 禁止行为](条文补录001.lean#L665) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L501) · [第 33 条 · 义务](行为规范001.lean#L505) · [第 34 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L509) · [第 36 条 · 义务](行为规范001.lean#L513) · [第 37 条 · 义务](行为规范001.lean#L517) · [第 38 条 · 义务](行为规范001.lean#L521) · [第 39 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L446) · [第 40 条 · 义务](行为规范001.lean#L525) · [第 41 条 · 义务](行为规范001.lean#L529) · [第 42 条 · 义务](行为规范001.lean#L533) · [第 43 条 · 并列义务](条文补录401.lean#L197) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 45 条 · 义务](行为规范001.lean#L537) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 47 条 · 义务与禁止](条文补录601.lean#L183) · [第 48 条 · 义务](行为规范001.lean#L541) · [第 49 条 · 条件义务](条文补录401.lean#L210) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 51 条 · 责任转致核对](条文补录3301.lean#L26) · [第 52 条 · 罚款区间](条文补录001.lean#L688) · [第 53 条 · 罚款区间](条文补录001.lean#L701) · [第 54 条 · 任一情形](条文补录001.lean#L714) · [第 55 条 · 任一情形](条文补录001.lean#L731) · [第 56 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 57 条 · 罚款区间](数值规则.lean#L107) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 59 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 60 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 61 条 · 何时开始施行](条文补录001.lean#L746) |
| [广西壮族自治区促进科技成果转化条例](原文/广西壮族自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165698f05780714) | 待核 | [原文第 50 行](原文/广西壮族自治区促进科技成果转化条例.md?plain=1#L50) · [节选 · 适用范围](条文节选.lean#L8) |
| [广西壮族自治区南宁青秀山保护条例](原文/广西壮族自治区南宁青秀山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14748b06084) | 待核 | [原文第 86 行](原文/广西壮族自治区南宁青秀山保护条例.md?plain=1#L86) · [节选 · 行为要求](条文节选.lean#L28) |
| [广西壮族自治区大气污染防治条例](原文/广西壮族自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c131aeb02d51) | 待核 | [原文第 176 行](原文/广西壮族自治区大气污染防治条例.md?plain=1#L176) · [节选 · 禁止](条文节选.lean#L53) |
| [广西壮族自治区少数民族语言文字工作条例](原文/广西壮族自治区少数民族语言文字工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e93030390818) | 待核 | [原文第 41 行](原文/广西壮族自治区少数民族语言文字工作条例.md?plain=1#L41) · [节选 · 适用范围](条文节选.lean#L78) |
| [广西壮族自治区民族教育促进条例](原文/广西壮族自治区民族教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167b16c0c3924f3) | 待核 | [原文第 41 行](原文/广西壮族自治区民族教育促进条例.md?plain=1#L41) · [节选 · 适用范围](条文节选.lean#L98) |
| [广西壮族自治区测绘管理条例](原文/广西壮族自治区测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ccbd283a74598) | 待核 | [原文第 207 行](原文/广西壮族自治区测绘管理条例.md?plain=1#L207) · [节选 · 禁止](条文节选.lean#L118) |
| [广西壮族自治区统计监督检查条例补充规定](原文/广西壮族自治区统计监督检查条例补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845878f04c8) | 待核 | [原文第 23 行](原文/广西壮族自治区统计监督检查条例补充规定.md?plain=1#L23) · [节选 · 可处罚款的幅度](条文节选.lean#L143) |
| [广西壮族自治区见义勇为人员奖励和保护条例](原文/广西壮族自治区见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fc268191f92) | 待核 | [原文第 44 行](原文/广西壮族自治区见义勇为人员奖励和保护条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L163) |
