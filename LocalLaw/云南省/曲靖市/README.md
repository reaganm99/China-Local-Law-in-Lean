# 曲靖市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 516 / 516 个可计条号，其中 502 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [曲靖市万峰湖保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第二条　在本市行政辖区万峰湖保护范围内开展环境保护、资源利用、生产生活等活动，适用本条例。
> 从事前款规定活动，涉及自然保护区、风景名胜区、饮用水水源保护区等，有关法律、法规已有规定的，从其规定。

[第 2 条 · 地域适用与特别规定 · 查看 Lean 形式化](曲靖市万峰湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用与特别规定。在本市万峰湖保护范围内开展有关活动时适用本条例；涉及特殊保护区域且已有法律法规规定的，从其规定 -/
def lakeOrdinaryRule (inCity inZone coveredActivity specialArea specialRule : Bool) : Bool :=
  inCity && inZone && coveredActivity && !(specialArea && specialRule)

theorem lakeOrdinaryRuleRule (specialRule : Bool) : lakeOrdinaryRule true true true true specialRule = !specialRule := by
  simp [lakeOrdinaryRule, *]

example : lakeOrdinaryRule true true true true false = true := by decide
example : lakeOrdinaryRule true true true true true = false := by decide
```

</details>

> 第三条　万峰湖保护范围包括保护区和控制区。
> 保护区是指万峰湖正常蓄水位（珠江基面高程780米）以下的区域，包括湖泊水体和消落区。
> 控制区是指保护区以外至分水岭之间由市人民政府根据自然环境、污染物排放、环境风险等因素划定的区域，具体区域由市人民政府划定，并向社会公布。

[第 3 条 · 分区划定和公开 · 查看 Lean 形式化](曲靖市万峰湖保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区划定和公开。保护区以珠江基面高程780米的正常蓄水位为界，含湖泊水体和消落区，高程相等时的边界归属另核；控制区由市政府在保护区外至分水岭之间依法划定并公布 -/
def normalWaterLevelInMeters : Nat := 780

/- 高程相等时，另行核实边界归属。明确列举的水体和消落区单独判断。 -/
def inProtectionZone (elevationInMeters : Nat) (isDrawdownArea isLakeWater boundaryIncluded : Bool) : Bool :=
  decide (elevationInMeters < normalWaterLevelInMeters) || isDrawdownArea || isLakeWater ||
    (decide (elevationInMeters = normalWaterLevelInMeters) && boundaryIncluded)

def inControlZone (inProtection withinWatershed designatedByCity : Bool) : Bool :=
  !inProtection && withinWatershed && designatedByCity

theorem protectionZoneStrictlyBelow (elevationInMeters : Nat)
    (below : elevationInMeters < normalWaterLevelInMeters) (designated boundaryIncluded : Bool) :
    inProtectionZone elevationInMeters false false boundaryIncluded = true ∧
    inControlZone (inProtectionZone elevationInMeters false false boundaryIncluded) true designated = false := by
  simp [inProtectionZone, inControlZone, below]

example : inProtectionZone 779 false false false = true := by decide
example : inProtectionZone 780 false false true = true := by decide
example : inProtectionZone 780 false false false = false := by decide
example : inControlZone false true true = true := by decide
example : inControlZone false true false = false := by decide
```

</details>

> 第五条　市人民政府应当协同黔西南州人民政府、百色市人民政府共同组织有关部门和万峰湖保护范围内县级人民政府，按照万峰湖生态保护与发展要求编制水资源及其生态、大气、土壤、生物多样性、森林资源、碳排放、资源环境承载能力等生态环境指标体系，持续保持生态环境状况指数、总体水质、森林覆盖率稳定向好。
> 市人民政府应当协同黔西南州人民政府、百色市人民政府定期对生态环境各项指标执行情况进行评估，除法律、法规另有规定之外，评估结果应当向社会公布。

[第 5 条 · 跨地区协同评估和公布 · 查看 Lean 形式化](曲靖市万峰湖保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨地区协同评估和公布。市政府与黔西南州和百色市共同编制生态环境指标体系并定期评估；结果原则上向社会公布 -/
def lakeAssessment (jointIndicators jointPeriodic legalException published : Bool) : Bool :=
  jointIndicators && jointPeriodic && (legalException || published)

theorem lakeAssessmentRule (published : Bool) : lakeAssessment true true false published = published := by
  simp [lakeAssessment, *]

example : lakeAssessment true true false true = true := by decide
example : lakeAssessment true true false false = false := by decide
```

</details>

> 第十四条　万峰湖保护范围内按照珠江流域渔业管理相关规定实行禁渔区、禁渔期制度。
> 万峰湖保护范围内县级人民政府应当核定本行政区域万峰湖生态养殖承载量，依据承载能力制定生态水产养殖规划。
> 县级人民政府农业农村主管部门应当指导水产养殖企业和个人科学确定养殖规模、品种、密度和方式，推广生态健康养殖和标准化养殖技术，防止水产养殖对水环境造成污染。

[第 14 条 · 禁渔制度与规划职责 · 查看 Lean 形式化](曲靖市万峰湖保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁渔制度与规划职责。依珠江流域管理规则实行禁渔区、禁渔期；保护范围内县级政府核定本辖区生态养殖承载量并据此制定规划 -/
def lakeFisheryAdministration (closedAreas closedSeasons capacityDetermined planBasedOnCapacity : Bool) : Bool :=
  closedAreas && closedSeasons && capacityDetermined && planBasedOnCapacity

theorem lakeFisheryAdministrationRule (planBasedOnCapacity : Bool) : lakeFisheryAdministration true true true planBasedOnCapacity = planBasedOnCapacity := by
  simp [lakeFisheryAdministration, *]

example : lakeFisheryAdministration true true true true = true := by decide
example : lakeFisheryAdministration true true true false = false := by decide
```

</details>

> 第二十二条　国家机关及其工作人员在万峰湖保护与管理工作中有玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分，构成犯罪的依法追究刑事责任。

[第 22 条 · 机关工作人员违法履职的责任 · 查看 Lean 形式化](曲靖市万峰湖保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关工作人员违法履职的责任。万峰湖保护管理中，机关及工作人员玩忽职守、滥用职权或徇私舞弊的依法处分；构成犯罪的依法追究刑事责任 -/
def lakeDiscipline (negligence abuse favoritism crime discipline criminalAccountability : Bool) : Bool :=
  (!(negligence || abuse || favoritism) || discipline) && (!crime || criminalAccountability)

theorem lakeDisciplineRule (discipline criminalAccountability : Bool) : lakeDiscipline false true false true discipline criminalAccountability = (discipline && criminalAccountability) := by
  simp [lakeDiscipline, *]

example : lakeDiscipline false true false true true true = true := by decide
example : lakeDiscipline false true false true true false = false := by decide
```

</details>

### [曲靖市严重精神障碍患者救助保障条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2)

索引公布日 2023-09-27，施行日 2023-11-01。

> 第三条　严重精神障碍患者救助保障工作坚持防治结合、及时救助、精准保障、属地管理的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的工作机制。

[第 3 条 · 救助保障治理机制 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助保障治理机制。政府组织领导，部门各负其责，家庭和单位尽力尽责，社会共同参与 -/
def assistanceGovernance (government departments families employersOrUnits society : Bool) : Bool :=
  government && departments && families && employersOrUnits && society

theorem assistanceGovernanceRule (society : Bool) : assistanceGovernance true true true true society = society := by
  simp [assistanceGovernance, *]

example : assistanceGovernance true true true true true = true := by decide
example : assistanceGovernance true true true true false = false := by decide
```

</details>

> 第五条　卫生健康部门统筹协调严重精神障碍患者救助工作，具体负责组织实施诊断、救治、鉴定、随访服务等事项，并会同公安、民政、医保、残联等有关部门建立严重精神障碍患者工作信息共享机制。
> 其他有关部门、人民团体、社会组织应当在各自职责范围内，做好严重精神障碍患者救助保障相关工作。

[第 5 条 · 行政部门分工 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政部门分工。卫生健康部门统筹协调救助工作，其他部门、人民团体及社会组织各按职责履行救助保障工作 -/
def assistanceAdministration (healthCoordinates otherDepartments publicGroups socialOrganizations : Bool) : Bool :=
  healthCoordinates && otherDepartments && publicGroups && socialOrganizations

theorem assistanceAdministrationRule (otherDepartments publicGroups socialOrganizations : Bool) : assistanceAdministration true otherDepartments publicGroups socialOrganizations = (otherDepartments && publicGroups && socialOrganizations) := by
  simp [assistanceAdministration, *]

example : assistanceAdministration true true true true = true := by decide
example : assistanceAdministration true true false true = false := by decide
```

</details>

> 第六条　乡（镇）人民政府、街道办事处应当组织基层公安、医疗卫生机构等部门，定期在辖区内开展疑似严重精神障碍患者筛查工作，对发现的疑似患者上报县级精神卫生防治技术管理机构，对确诊的严重精神障碍患者应当建档立卡，并配合医疗机构落实随访服务。
> 村（居）民委员会协助乡（镇）人民政府、街道办事处开展筛查、管理及救助保障工作。

[第 6 条 · 村居行政协助 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居行政协助。村（居）民委员会协助乡镇政府或街道办事处开展救助保障工作 -/
def localAssistanceSupport (villageOrResidentCommittee townshipOrSubdistrictProgram : Bool) : Bool :=
  villageOrResidentCommittee && townshipOrSubdistrictProgram

theorem localAssistanceSupportRule (townshipOrSubdistrictProgram : Bool) : localAssistanceSupport true townshipOrSubdistrictProgram = townshipOrSubdistrictProgram := by
  simp [localAssistanceSupport, *]

example : localAssistanceSupport true true = true := by decide
example : localAssistanceSupport true false = false := by decide
```

</details>

> 第七条　医保部门应当将符合本条例第二条第二款规定的严重精神障碍患者全员纳入基本医疗保险，做到应保尽保；对符合相关规定的严重精神障碍患者，纳入门诊特殊病管理，按规定支付医疗费用；对家庭经济困难的严重精神障碍患者参加居民基本医疗保险的个人缴费部分，按规定通过医疗救助实施分类资助参保；通过基本医疗保险支付医疗费用后仍有困难，或者不能通过基本医疗保险支付医疗费用的，应当优先给予医疗救助。

[第 7 条 · 医疗保险与医疗救助待遇 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗保险与医疗救助待遇。符合参保条件的纳入基本医保；符合规定的给予特殊病门诊待遇和困难缴费者分类资助；医保支付后仍困难或医保无法支付者优先给予医疗救助 -/
def assistanceBenefits (eligible specialEligible qualifiedPremiumHardship unmetAfterPayment cannotPayThroughInsurance insured specialCoverage subsidized priorityAid : Bool) : Bool :=
  (!eligible || insured) && (!specialEligible || specialCoverage) && (!qualifiedPremiumHardship || subsidized) && (!(unmetAfterPayment || cannotPayThroughInsurance) || priorityAid)

theorem assistanceBenefitsRule (priorityAid : Bool) : assistanceBenefits false false false false true false false false priorityAid = priorityAid := by
  simp [assistanceBenefits, *]

example : assistanceBenefits true true true true false true true true true = true := by decide
example : assistanceBenefits false false false false true false false false false = false := by decide
```

</details>

> 第八条　民政部门应当将符合最低生活保障条件的严重精神障碍患者家庭纳入最低生活保障，对低收入家庭中的严重精神障碍患者按“单人户”纳入最低生活保障；对符合特困人员认定条件的严重精神障碍患者纳入特困供养救助；对其他社会救助制度暂时无法覆盖或者救助之后基本生活仍有严重困难的严重精神障碍患者家庭或者个人给予临时救助。

[第 8 条 · 民政社会救助责任 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政社会救助责任。符合条件家庭享有低保，低收入家庭患者适用单人户保障；符合特困条件的适用供养救助；其他制度暂不覆盖或救助后基本生活仍严重困难的适用临时救助 -/
def civilAssistance (householdEligible lowIncome extremeHardship temporarilyUncovered remainingHardship householdAid individualAid support temporaryAid : Bool) : Bool :=
  (!householdEligible || householdAid) && (!lowIncome || individualAid) && (!extremeHardship || support) && (!(temporarilyUncovered || remainingHardship) || temporaryAid)

theorem civilAssistanceRule (temporaryAid : Bool) : civilAssistance false false false false true false false false temporaryAid = temporaryAid := by
  simp [civilAssistance, *]

example : civilAssistance false false false false true false false false true = true := by decide
example : civilAssistance false false false false true false false false false = false := by decide
```

</details>

> 第九条　公安、城市综合管理等部门发现流浪乞讨人员中疑似严重精神障碍患者的，应当与民政部门联系，查找不到近亲属的，由民政部门帮助送往精神卫生医疗机构进行诊断。

[第 9 条 · 发现情形时的部门联系 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现情形时的部门联系。公安、城市综合管理等部门发现流浪乞讨人员中有疑似患者时，应联系民政部门 -/
def contactCivilAffairs (coveredDepartment coveredDiscovery contacted : Bool) : Bool :=
  (!(coveredDepartment && coveredDiscovery)) || contacted

theorem contactCivilAffairsRule (contacted : Bool) : contactCivilAffairs true true contacted = contacted := by
  simp [contactCivilAffairs, *]

example : contactCivilAffairs true true true = true := by decide
example : contactCivilAffairs true true false = false := by decide
```

</details>

> 第十四条　符合出院条件的严重精神障碍患者由其近亲属、负有监护职责的个人或者组织负责接收。严重精神障碍患者出院时，精神卫生医疗机构应当将患者信息和随访管理建议转介至其居住地的基层医疗卫生机构，基层医疗卫生机构应当及时接收并告知村（居）民委员会。

[第 14 条 · 出院接收职责 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出院接收职责。符合出院条件的患者由近亲属或负有监护职责的人或组织负责接收 -/
def dischargeReception
    (eligibleForDischarge closeRelative individualGuardian organizationGuardian : Bool) : Bool :=
  eligibleForDischarge && (closeRelative || individualGuardian || organizationGuardian)

theorem dischargeReceptionRule (closeRelative individualGuardian organizationGuardian : Bool) :
    dischargeReception true closeRelative individualGuardian organizationGuardian =
      (closeRelative || individualGuardian || organizationGuardian) := by
  simp [dischargeReception]

example : dischargeReception true false false true = true := by decide
example : dischargeReception true false false false = false := by decide
```

</details>

> 第十八条　各级人民政府、有关部门及其工作人员在严重精神障碍患者救助保障工作中不履行或者不正确履行职责的，依法追究责任。

[第 18 条 · 救助职责失当的责任 · 查看 Lean 形式化](曲靖市严重精神障碍患者救助保障条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助职责失当的责任。各级政府、有关部门和工作人员不履行或不正确履行救助保障职责的，依法追责 -/
def assistanceAccountability (omission improper accountability : Bool) : Bool :=
  (!(omission || improper) || accountability)

theorem assistanceAccountabilityRule (accountability : Bool) : assistanceAccountability false true accountability = accountability := by
  simp [assistanceAccountability, *]

example : assistanceAccountability false true true = true := by decide
example : assistanceAccountability false true false = false := by decide
```

</details>

### [曲靖市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第三条　乡村清洁遵循政府主导、部门协同、村（居）民自治、社会参与、多元投入、因地制宜、统筹推进的原则。

[第 3 条 · 乡村清洁基本原则 · 查看 Lean 形式化](曲靖市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁基本原则。适用政府主导、部门协同、村居民自治、社会参与、多元投入、因地制宜和统筹推进原则 -/
def villageCleaningPrinciples (leadership coordination selfGovernance participation diverseFunding localAdaptation overallPlanning : Bool) : Bool :=
  leadership && coordination && selfGovernance && participation && diverseFunding && localAdaptation && overallPlanning

theorem villageCleaningPrinciplesRule (localAdaptation : Bool) : villageCleaningPrinciples true true true true true localAdaptation true = localAdaptation := by
  simp [villageCleaningPrinciples, *]

example : villageCleaningPrinciples true true true true true true true = true := by decide
example : villageCleaningPrinciples true true true true true false true = false := by decide
```

</details>

> 第九条　村（居）民委员会、村（居）民小组负责本区域内乡村清洁工作，通过村规民约（居民公约），引导形成节约适度、绿色低碳、文明健康的生产生活方式。
> 村（居）民委员会、村（居）民小组可以通过"一事一议"等方式，确定保洁方式和保洁人员的聘用、清洁费用收取等事项，将集体经济部分收益用于补助乡村清洁管理工作经费。

[第 9 条 · 村居民组织的清洁管理 · 查看 Lean 形式化](曲靖市乡村清洁条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居民组织的清洁管理。委员会和小组负责本区域清洁，通过村规民约引导生产生活，并可经一事一议等方式确定保洁和收费事项 -/
def localCleaningManagement (localResponsibility guidanceThroughCompact decidesCleaningArrangements permittedDecisionProcess : Bool) : Bool :=
  localResponsibility && guidanceThroughCompact && (!decidesCleaningArrangements || permittedDecisionProcess)

theorem localCleaningManagementRule (permittedDecisionProcess : Bool) : localCleaningManagement true true true permittedDecisionProcess = permittedDecisionProcess := by
  simp [localCleaningManagement, *]

example : localCleaningManagement true true false false = true := by decide
example : localCleaningManagement true true true false = false := by decide
```

</details>

### [曲靖市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a)

按索引 2025-03-31 公布版本，2025-03-31 施行。

> 第四十六条　列入市人大常委会会议议程的地方性法规案，应当由法制工作委员会或者有关委员会通过多种形式征求市人民代表大会代表，各县（市、区）人民代表大会常务委员会，基层立法联系点，有关部门、组织和专家的意见。
> 法制工作委员会或者有关委员会应当通过曲靖人大网、市级主要媒体将地方性法规草案及起草、修改的说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于30日。征求意见的情况，由法制工作委员会或者有关委员会向主任会议报告后，向社会通报。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](曲靖市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [曲靖市会泽历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce)

索引公布日 2019-03-27，施行日 2019-06-01。

> 第十三条　名城保护范围由核心保护区、建设控制区、风貌协调区构成，具体区域由会泽县人民政府根据国务院批准的名城保护规划划定并公布。

[第 13 条 · 名城保护范围的划定公布 · 查看 Lean 形式化](曲靖市会泽历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名城保护范围的划定公布。会泽县人民政府根据国务院批准的名城保护规划划定并公布具体区域。 -/
def meetsDesignationProcedure
    (byHuizeGovernment basedOnApprovedPlan published : Bool) : Bool :=
  byHuizeGovernment && basedOnApprovedPlan && published

theorem approvedPlanRequired (published : Bool) :
    meetsDesignationProcedure true false published = false := by
  cases published <;> decide

example : meetsDesignationProcedure true true true = true := by decide
example : meetsDesignationProcedure true true false = false := by decide
```

</details>

> 第十五条　名城保护重点：历史城区东至翠屏直街，南至金钟山顶，西至大佛寺牛家祠堂，北至通宝路，总面积2.51平方千米；白雾名村东至沙坝口铁塔，南至白雾村田园机耕路，西至马家沙沟，北至后公共路上延20米，面积0.53平方千米。

[第 15 条 · 重点保护区域面积 · 查看 Lean 形式化](曲靖市会泽历史文化名城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区域面积。历史城区面积为二点五一平方千米，白雾名村面积为零点五三平方千米。 -/
inductive KeyProtectionArea where
  | historicCity | BaiwuVillage

def keyAreaSquareMeters : KeyProtectionArea → Nat
  | .historicCity => 2510000
  | .BaiwuVillage => 530000

theorem historicCityAreaGreater :
    keyAreaSquareMeters .BaiwuVillage < keyAreaSquareMeters .historicCity := by decide

example : keyAreaSquareMeters .BaiwuVillage = 530000 := by decide
example : keyAreaSquareMeters .historicCity ≠ 530000 := by decide
```

</details>

> 第二十三条　会泽县人民政府公安机关交通管理部门可以根据道路和交通流量的具体情况对进入核心保护区内的机动车、非机动车、行人采取疏导、限制通行、禁止通行等措施。

[第 23 条 · 核心保护区通行管理权限 · 查看 Lean 形式化](曲靖市会泽历史文化名城保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区通行管理权限。由会泽县公安机关交通管理部门对进入核心保护区的交通参与者依道路和交通流量具体情况采取措施。 -/
def withinTrafficManagementAuthority (countyTrafficDepartment enteringCoreZone basedOnRoadAndTraffic : Bool) : Bool := countyTrafficDepartment && enteringCoreZone && basedOnRoadAndTraffic

theorem coreZoneEntryRequired (basedOnRoadAndTraffic : Bool) : withinTrafficManagementAuthority true false basedOnRoadAndTraffic = false := by
  cases basedOnRoadAndTraffic <;> decide

example : withinTrafficManagementAuthority true true true = true := by decide
example : withinTrafficManagementAuthority false true true = false := by decide
```

</details>

> 第二十七条　鼓励、支持单位、个人和其他组织依法取得历史建筑的所有权或者使用权，依法开展以旅游业、铜商文化产业、传统手工业、特色商贸业等为主的经营活动。

[第 27 条 · 历史建筑合法权利 · 查看 Lean 形式化](曲靖市会泽历史文化名城保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑合法权利。鼓励支持依法取得历史建筑所有权或使用权的单位、个人、其他组织依法经营。 -/
def eligibleForBusinessEncouragement (lawfulOwnership lawfulUseRight lawfulBusiness : Bool) : Bool := (lawfulOwnership || lawfulUseRight) && lawfulBusiness

theorem lawfulUseRightSufficesForRights (lawfulOwnership : Bool) : eligibleForBusinessEncouragement lawfulOwnership true true = true := by
  cases lawfulOwnership <;> decide

example : eligibleForBusinessEncouragement true false true = true := by decide
example : eligibleForBusinessEncouragement true true false = false := by decide
```

</details>

> 第三十八条　本条例下列用语含义：
> 历史建筑，是指经会泽县人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
> 传统民居，是指会泽县历史城区、白雾村内各个历史时期建成，体现会泽传统风貌，反映会泽传统建造技艺、社会伦理和审美观念等文化要素的民用建筑物，已被列为文物保护单位、尚未核定公布为文物保护单位的不可移动文物、古建筑的除外。
> 历史街巷，是指会泽县历史城区、白雾村内存有较多文物古迹或者成片的传统民居，能够完整、真实的体现会泽传统街巷特色，并具有一定规模的地段。

[第 38 条 · 历史建筑定义 · 查看 Lean 形式化](曲靖市会泽历史文化名城保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑定义。历史建筑须为县政府确定公布的具有保护价值、反映历史风貌和地方特色的建筑物或构筑物，并符合两项文物排除条件。 -/
def qualifiesAsHistoricBuilding
    (builtStructure announcedByCounty hasConservationValue reflectsHistoricStyle
      reflectsLocalCharacter protectedRelicUnit registeredImmovableRelic : Bool) : Bool :=
  !protectedRelicUnit && !registeredImmovableRelic && builtStructure &&
    announcedByCounty && hasConservationValue && reflectsHistoricStyle && reflectsLocalCharacter

theorem protectedRelicUnitExcluded (built announced valuable historic localCharacter registered : Bool) :
    qualifiesAsHistoricBuilding built announced valuable historic localCharacter true registered = false := by
  rfl

example : qualifiesAsHistoricBuilding true true true true true false false = true := by decide
example : qualifiesAsHistoricBuilding true true true true true false true = false := by decide
```

</details>

### [曲靖市城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e)

索引公布日 2022-07-31，施行日 2022-09-01。

> 第四条　网格划分以乡镇（街道）为一级网格，村（社区）为二级网格，在村（社区）以下合理划分三级网格及网格单元。

[第 4 条 · 网格层级 · 查看 Lean 形式化](曲靖市城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格层级。按乡镇街道、村社区及其下辖网格区分网格层级。 -/
inductive GridKind where
  | townshipOrStreet | villageOrCommunity | lowerGrid | gridUnit

def gridLevel : GridKind → Option Nat
  | .townshipOrStreet => some 1
  | .villageOrCommunity => some 2
  | .lowerGrid => some 3
  | .gridUnit => none

theorem villageGridBelowTownship :
    gridLevel .villageOrCommunity = some 2 ∧ gridLevel .townshipOrStreet = some 1 := by decide

example : gridLevel .lowerGrid = some 3 := by decide
example : gridLevel .gridUnit ≠ some 3 := by decide
```

</details>

### [曲靖市城市管理综合行政执法条例](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505)

索引公布日 2021-04-01，施行日 2021-05-01。

> 第一条　为了规范城市管理综合行政执法行为，提高城市管理和服务水平，维护城市管理秩序，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](曲靖市城市管理综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范执法、提高管理和服务水平、维护秩序、促进依法行政并保护相关主体权益 -/
def enforcementPurposes (standardize improve order lawful rights : Bool) : Bool :=
  standardize && improve && order && lawful && rights

theorem enforcementPurposesRule (rights : Bool) : enforcementPurposes true true true true rights = rights := by
  simp [enforcementPurposes, *]

example : enforcementPurposes true true true true true = true := by decide
example : enforcementPurposes true true true true false = false := by decide
```

</details>

> 第七条　公民、法人和其他组织应当配合、支持城市管理综合行政执法工作，有权劝导、投诉和举报违反城市管理法律、法规的行为。

[第 7 条 · 公众支持与法定参与 · 查看 Lean 形式化](曲靖市城市管理综合行政执法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众支持与法定参与。公民、法人和其他组织应配合、支持综合执法；对违反城市管理法律法规的行为有权劝导、投诉和举报 -/
def publicParticipation (cooperate support violation dissuasion complaint report : Bool) : Bool :=
  cooperate && support && (!violation || (dissuasion && complaint && report))

theorem publicParticipationRule (dissuasion complaint report : Bool) : publicParticipation true true true dissuasion complaint report = (dissuasion && complaint && report) := by
  simp [publicParticipation, *]

example : publicParticipation true true true true true true = true := by decide
example : publicParticipation true true true true true false = false := by decide
```

</details>

> 第三十八条　市、县（市、区）人民政府应当建立健全城市管理综合行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度，定期对城市综合管理部门进行评议考核，并向社会公布评议考核的标准、过程和结果，完善[行政执法监督](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=8289217&ss_c=ssc.citiao.link)机制。

[第 38 条 · 政府对综合执法的监督 · 查看 Lean 形式化](曲靖市城市管理综合行政执法条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府对综合执法的监督。市县政府建立公示、全过程记录和重大决定法制审核制度，定期评议考核并公开标准、过程、结果，完善监督机制 -/
def enforcementOversight (disclosure record legalReview periodic criteria process results oversight : Bool) : Bool :=
  disclosure && record && legalReview && periodic && criteria && process && results && oversight

theorem enforcementOversightRule (results : Bool) : enforcementOversight true true true true true true results true = results := by
  simp [enforcementOversight, *]

example : enforcementOversight true true true true true true true true = true := by decide
example : enforcementOversight true true true true true true false true = false := by decide
```

</details>

> 第四十二条　公民、法人和其他组织对城市综合管理部门及其工作人员的执法行为有权提出批评和建议；对其违法或者不当行为，有权投诉、控告或者检举。

[第 42 条 · 公众对执法行为的监督权 · 查看 Lean 形式化](曲靖市城市管理综合行政执法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众对执法行为的监督权。公众可以批评和建议；有违法或不当行为时，可投诉、控告或检举 -/
def enforcementRemedies (unlawful improper criticism suggestion complaint accusation report : Bool) : Bool :=
  criticism && suggestion && (!(unlawful || improper) || (complaint && accusation && report))

theorem enforcementRemediesRule (complaint accusation report : Bool) : enforcementRemedies false true true true complaint accusation report = (complaint && accusation && report) := by
  simp [enforcementRemedies, *]

example : enforcementRemedies false true true true true true true = true := by decide
example : enforcementRemedies false true true true false true true = false := by decide
```

</details>

### [曲靖市多元化解纠纷促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第七条　建立健全社会稳定风险防范、纠纷排查化解制度及会商机制，加强联动配合，促进多元化解纠纷机制建设:
> （一）市、县（市、区）人民政府及其部门应当建立健全社会纠纷排查预警机制，加强分析研判和预警，依法妥善处置纠纷，防止纠纷扩大或者激化；
> （二）乡（镇）人民政府、街道办事处依托社会治理中心，建设综合调解室，组织协调辖区内中心（办、所）、村（居）民委员会和各类调解组织开展纠纷预防、排查和化解；
> （三）人民法院、人民检察院、人民团体、企业事业单位、基层群众性自治组织和其他社会组织，按照各自职责，及时发现纠纷线索，从源头上预防和化解纠纷。

[第 7 条 · 综合调解室建设主体 · 查看 Lean 形式化](曲靖市多元化解纠纷促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合调解室建设主体。乡镇人民政府、街道办事处依托社会治理中心建设综合调解室。 -/
inductive MediationActor where
  | cityOrCountyGovernment | townshipGovernment | streetOffice | court

def buildsMediationRoom : MediationActor → Bool
  | .townshipGovernment | .streetOffice => true
  | _ => false

theorem streetOfficeBuildsMediationRoom : buildsMediationRoom .streetOffice = true := by decide

example : buildsMediationRoom .townshipGovernment = true := by decide
example : buildsMediationRoom .court = false := by decide
```

</details>

> 第十一条　国家机关、企业事业单位、社会组织、村（居）民委员会和新闻媒体按照各自职责普及多元化解纠纷法律知识，宣传典型案例，弘扬和践行社会主义核心价值观，增进公众对多元化解纠纷的理解和认同，引导公民依法理性表达诉求、维护合法权益，营造知法守法、理性平和、互谅互让的社会氛围。

[第 11 条 · 纠纷化解知识普及的职责主体 · 查看 Lean 形式化](曲靖市多元化解纠纷促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纠纷化解知识普及的职责主体。国家机关、企事业单位、社会组织、村居委会及新闻媒体按照各自职责普法。 -/
inductive PublicityActor where
  | stateOrgan | enterpriseOrInstitution | socialOrganization
  | residentOrVillageCommittee | newsMedia | unrelatedIndividual

def inPublicityScope : PublicityActor → Bool
  | .stateOrgan | .enterpriseOrInstitution | .socialOrganization
  | .residentOrVillageCommittee | .newsMedia => true
  | .unrelatedIndividual => false

theorem mediaInPublicityScope : inPublicityScope .newsMedia = true := by decide

example : inPublicityScope .residentOrVillageCommittee = true := by decide
example : inPublicityScope .unrelatedIndividual = false := by decide
```

</details>

> 第五十二条　当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员或者对方当事人的，纠纷化解工作人员可以终止纠纷化解工作，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚。

[第 52 条 · 纠纷化解终止权限 · 查看 Lean 形式化](曲靖市多元化解纠纷促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纠纷化解终止权限。当事人在纠纷化解过程中扰乱工作秩序并侮辱工作人员或对方当事人时，工作人员可以终止工作。 -/
def mayEndMediation (ongoing disruption insultsStaff insultsOtherParty : Bool) : Bool := ongoing && disruption && (insultsStaff || insultsOtherParty)

theorem staffInsultPermitsEnding (insultsOtherParty : Bool) : mayEndMediation true true true insultsOtherParty = true := by
  cases insultsOtherParty <;> decide

example : mayEndMediation true true false true = true := by decide
example : mayEndMediation true false true true = false := by decide
```

</details>

### [曲靖市建设工程施工现场管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc)

索引公布日 2018-06-01，施行日 2018-08-01。

> 第二十条　施工现场主要出入口应当标有施工企业名称或者企业标志，设置规划许可、施工许可、工程概况、管理人员名单及监督电话、消防保卫、安全生产、文明施工和环境保护、扬尘污染防治、应急救援、施工现场总平面图等公示牌。

[第 20 条 · 施工现场主要出入口的企业标识及公示牌设置 · 查看 Lean 形式化](曲靖市建设工程施工现场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场主要出入口的企业标识及公示牌设置。主要出入口须标有施工企业名称或企业标志，并设置列明的公示牌。消防保卫、安全生产和应急救援仅作为公示牌类别。 -/
structure EntranceDisclosure where
  companyName : Bool
  companyLogo : Bool
  planningPermit : Bool
  constructionPermit : Bool
  projectOverview : Bool
  staffAndOversightPhone : Bool
  fireProtectionAndSecurity : Bool
  workSafety : Bool
  orderlyConstructionAndEnvironment : Bool
  dustControl : Bool
  emergencyRescue : Bool
  sitePlan : Bool

def entranceDisclosure (entry : EntranceDisclosure) : Bool :=
  (entry.companyName || entry.companyLogo) &&
    (entry.planningPermit && entry.constructionPermit && entry.projectOverview &&
      entry.staffAndOversightPhone && entry.fireProtectionAndSecurity &&
      entry.workSafety && entry.orderlyConstructionAndEnvironment &&
      entry.dustControl && entry.emergencyRescue && entry.sitePlan)

theorem entranceDisclosure_iff (entry : EntranceDisclosure) :
    entranceDisclosure entry = true ↔
      (entry.companyName = true ∨ entry.companyLogo = true) ∧
        entry.planningPermit = true ∧ entry.constructionPermit = true ∧
        entry.projectOverview = true ∧ entry.staffAndOversightPhone = true ∧
        entry.fireProtectionAndSecurity = true ∧ entry.workSafety = true ∧
        entry.orderlyConstructionAndEnvironment = true ∧ entry.dustControl = true ∧
        entry.emergencyRescue = true ∧ entry.sitePlan = true := by
  simp [entranceDisclosure, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example :
    entranceDisclosure ⟨false, true, true, true, true, true, true, true, true, true, true, true⟩ =
      true := by decide

example :
    entranceDisclosure ⟨true, false, true, true, true, true, true, true, true, false, true, true⟩ =
      false := by decide
```

</details>

### [曲靖市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448)

索引公布日 2019-10-01，施行日 2019-11-01。

> 第十四条　鼓励无偿献血，公职人员、医务工作者应当起好无偿献血模范带头作用，无偿献血者本人及其配偶和直系亲属在临床用血时可以依法享受优惠待遇。
> 鼓励自愿无偿捐献造血干细胞、人体器官（组织），尊重和保护捐献者的捐献意愿、捐献行为和人格尊严。

[第 14 条 · 无偿献血优惠的亲属范围 · 查看 Lean 形式化](曲靖市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血优惠的亲属范围。无偿献血者本人、配偶、直系亲属列入依法享受优惠待遇的人员范围。 -/
inductive RelationshipToDonor where
  | donor | spouse | linealRelative | other

def inDonorPreferenceScope : RelationshipToDonor → Bool
  | .donor | .spouse | .linealRelative => true
  | .other => false

theorem donorSpouseInPreferenceScope : inDonorPreferenceScope .spouse = true := by decide

example : inDonorPreferenceScope .linealRelative = true := by decide
example : inDonorPreferenceScope .other = false := by decide
```

</details>

> 第二十四条　禁止下列不文明经营行为：
> （一）擅自占用城市、县城建成区道路、广场、桥梁、人行天桥、地下通道或者其他公共场所设摊经营、兜售物品：
> （二）公共场所周围建（构）筑物内的经营者，占用街面摆放物品、设摊经营；
> （三）法律、法规禁止的其他不文明经营行为。

[第 24 条 · 擅自占用公共场所经营 · 查看 Lean 形式化](曲靖市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自占用公共场所经营。在城市、县城建成区擅自占用公共场所设摊经营或兜售物品，属于禁止行为。 -/
def prohibitedPublicSpaceVending (builtUpArea publicSpace unauthorized stallOrPeddling : Bool) : Bool := unauthorized && builtUpArea && publicSpace && stallOrPeddling

theorem unauthorizedOccupationRequired (builtUpArea publicSpace stallOrPeddling : Bool) : prohibitedPublicSpaceVending builtUpArea publicSpace false stallOrPeddling = false := by
  rfl

example : prohibitedPublicSpaceVending true true true true = true := by decide
example : prohibitedPublicSpaceVending true true false true = false := by decide
```

</details>

> 第二十六条　单位和个人有权对不文明行为进行劝阻、制止、投诉、举报，不文明行为实施人阻碍行政执法人员依法执行职务的，由公安机关依法处理。

[第 26 条 · 劝阻、制止、投诉和举报权 · 查看 Lean 形式化](曲靖市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻、制止、投诉和举报权。单位和个人有权针对不文明行为劝阻、制止、投诉、举报。 -/
inductive CivicActor where
  | organization | individual

inductive CivicAction where
  | dissuade | stop | complain | report

def hasCivicActionRight (_actor : CivicActor) (_action : CivicAction)
    (targetIsUncivilConduct : Bool) : Bool :=
  targetIsUncivilConduct

theorem individualMayReportUncivilConduct :
    hasCivicActionRight .individual .report true = true := by decide

example : hasCivicActionRight .organization .complain true = true := by decide
example : hasCivicActionRight .individual .report false = false := by decide
```

</details>

### [曲靖市红色资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f)

索引公布日 2026-09-20。

> 第三十四条　本条例自2026年11月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [曲靖市万峰湖保护条例](原文/曲靖市万峰湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [2](曲靖市万峰湖保护条例.lean#L11) · [3](曲靖市万峰湖保护条例.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [5](曲靖市万峰湖保护条例.lean#L55) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 清单义务适用](条文补录2001.lean#L13) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 职责分工事项](条文补录801.lean#L11) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 主体权利行使](条文补录901.lean#L12) · [第 13 条 · 规划方案核对](条文补录1401.lean#L13) · [14](曲靖市万峰湖保护条例.lean#L70) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 18 条 · 并列三项任务](条文补录1101.lean#L13) · [第 19 条 · 禁止行为](条文补录001.lean#L14) · [第 20 条 · 禁止行为](条文补录001.lean#L35) · [第 21 条 · 罚款区间](数值规则.lean#L11) · [22](曲靖市万峰湖保护条例.lean#L86) · [第 23 条 · 责任转致核对](条文补录3301.lean#L12) · [第 24 条 · 何时开始施行](条文补录001.lean#L56) |
| [曲靖市严重精神障碍患者救助保障条例](原文/曲靖市严重精神障碍患者救助保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [3](曲靖市严重精神障碍患者救助保障条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [5](曲靖市严重精神障碍患者救助保障条例.lean#L25) · [6](曲靖市严重精神障碍患者救助保障条例.lean#L40) · [7](曲靖市严重精神障碍患者救助保障条例.lean#L55) · [8](曲靖市严重精神障碍患者救助保障条例.lean#L69) · [9](曲靖市严重精神障碍患者救助保障条例.lean#L83) · [第 10 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 11 条 · 开展活动](条文补录1701.lean#L12) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 立即办理](条文补录1201.lean#L26) · [14](曲靖市严重精神障碍患者救助保障条例.lean#L97) · [第 15 条 · 分项义务](条文补录301.lean#L14) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [18](曲靖市严重精神障碍患者救助保障条例.lean#L114) · [第 19 条 · 何时开始施行](条文补录001.lean#L69) |
| [曲靖市乡村清洁条例](原文/曲靖市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](曲靖市乡村清洁条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 6 条 · 分项义务](条文补录301.lean#L33) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L52) · [9](曲靖市乡村清洁条例.lean#L25) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 禁止行为](条文补录001.lean#L82) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 15 条 · 罚款区间](数值规则.lean#L24) · [第 16 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 17 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 18 条 · 何时开始施行](条文补录001.lean#L104) |
| [曲靖市人民代表大会及其常务委员会立法条例](原文/曲靖市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L30) · [第 6 条 · 及时办理](条文补录1201.lean#L39) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 8 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 9 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 10 条 · 条件许可行为](条文补录901.lean#L25) · [第 11 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 明确事项核对](条文补录3001.lean#L12) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L13) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 31 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 报告报送要求](条文补录2401.lean#L11) · [第 34 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 37 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 38 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 40 条 · 派员职责核对](条文补录2801.lean#L26) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 43 条 · 分项义务](条文补录301.lean#L73) · [第 44 条 · 阶段义务](条文补录501.lean#L41) · [第 45 条 · 工作日数余量](条文补录001.lean#L117) · [46](曲靖市人民代表大会及其常务委员会立法条例.lean#L13) · [第 47 条 · 决定审批主体](条文补录2201.lean#L12) · [第 48 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 49 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 52 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 53 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 54 条 · 过半数](条文补录101.lean#L26) · [第 55 条 · 可选决策程序](条文补录3101.lean#L68) · [第 56 条 · 日数余量](条文补录001.lean#L131) · [第 57 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 58 条 · 日数余量](条文补录001.lean#L146) · [第 59 条 · 日数余量](条文补录001.lean#L162) · [第 60 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 61 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 62 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 63 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 64 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 66 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 67 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 68 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 69 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 70 条 · 义务](行为规范001.lean#L34) · [第 71 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 72 条 · 及时办理](条文补录1201.lean#L52) · [第 73 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 74 条 · 条件义务](条文补录401.lean#L41) · [第 75 条 · 条件义务](条文补录401.lean#L54) · [第 76 条 · 主体许可行为](条文补录901.lean#L38) · [第 77 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 78 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 79 条 · 条件许可行为](条文补录901.lean#L51) · [第 80 条 · 加强工作](条文补录1701.lean#L25) · [第 81 条 · 加强工作](条文补录1701.lean#L38) · [第 82 条 · 数量下限](条文补录101.lean#L42) · [第 83 条 · 何时开始施行](条文补录14201.lean#L14) |
| [曲靖市会泽历史文化名城保护条例](原文/曲靖市会泽历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 分项义务](条文补录301.lean#L95) · [第 6 条 · 并列义务](条文补录401.lean#L67) · [第 7 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L45) · [第 12 条 · 义务](行为规范001.lean#L49) · [13](曲靖市会泽历史文化名城保护条例.lean#L11) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [15](曲靖市会泽历史文化名城保护条例.lean#L27) · [第 16 条 · 协调关系核对](条文补录2701.lean#L12) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 18 条 · 禁止行为](条文补录001.lean#L175) · [第 19 条 · 条件许可行为](条文补录901.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L53) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 22 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [23](曲靖市会泽历史文化名城保护条例.lean#L45) · [第 24 条 · 义务](行为规范001.lean#L57) · [第 25 条 · 义务](行为规范001.lean#L61) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L10) · [27](曲靖市会泽历史文化名城保护条例.lean#L58) · [第 28 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L65) · [第 30 条 · 义务](行为规范001.lean#L69) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L194) · [第 33 条 · 罚款区间](条文补录001.lean#L207) · [第 34 条 · 罚款区间](条文补录001.lean#L220) · [第 35 条 · 罚款区间](条文补录001.lean#L233) · [第 36 条 · 罚款区间](数值规则.lean#L39) · [第 37 条 · 处理依据转引核对](条文补录14401.lean#L11) · [38](曲靖市会泽历史文化名城保护条例.lean#L71) · [第 39 条 · 何时开始施行](条文补录001.lean#L246) |
| [曲靖市城乡网格化服务管理条例](原文/曲靖市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [4](曲靖市城乡网格化服务管理条例.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 9 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 10 条 · 何时开始施行](条文补录001.lean#L318) |
| [曲靖市城市管理综合行政执法条例](原文/曲靖市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505) | 46 | [1](曲靖市城市管理综合行政执法条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [7](曲靖市城市管理综合行政执法条例.lean#L25) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 组织实施主体](条文补录2201.lean#L25) · [第 11 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L52) · [第 13 条 · 条件权利行使](条文补录901.lean#L77) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 数量下限](条文补录101.lean#L84) · [第 18 条 · 列举情形之一](条文补录301.lean#L135) · [第 19 条 · 期限余量](数值规则.lean#L66) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 22 条 · 日数余量](条文补录001.lean#L331) · [第 23 条 · 义务](行为规范001.lean#L87) · [第 24 条 · 分句条件义务](条文补录601.lean#L40) · [第 25 条 · 义务](行为规范001.lean#L91) · [第 26 条 · 并列两项任务](条文补录1101.lean#L52) · [第 27 条 · 工作日数余量](条文补录001.lean#L344) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 29 条 · 工作日数余量](条文补录001.lean#L362) · [第 30 条 · 并列行为核对](条文补录2301.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L95) · [第 32 条 · 义务](行为规范001.lean#L99) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 35 条 · 并列义务](条文补录401.lean#L119) · [第 36 条 · 义务](行为规范001.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L107) · [38](曲靖市城市管理综合行政执法条例.lean#L39) · [第 39 条 · 义务](行为规范001.lean#L111) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 41 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [42](曲靖市城市管理综合行政执法条例.lean#L53) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 44 条 · 限期指令核对](条文补录2601.lean#L12) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 46 条 · 何时开始施行](条文补录001.lean#L376) |
| [曲靖市多元化解纠纷促进条例](原文/曲靖市多元化解纠纷促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L153) · [第 3 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 4 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [7](曲靖市多元化解纠纷促进条例.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 并列三项任务](条文补录1101.lean#L65) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [11](曲靖市多元化解纠纷促进条例.lean#L31) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 村居委员会职责](条文补录701.lean#L40) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 支持事项](条文补录1501.lean#L166) · [第 17 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 分句条件义务](条文补录601.lean#L53) · [第 20 条 · 条件许可行为](条文补录901.lean#L90) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L118) · [第 25 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 26 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 30 条 · 并列公开核对](条文补录2301.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L171) · [第 32 条 · 条件许可行为](条文补录901.lean#L103) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 36 条 · 列举情形之一](条文补录301.lean#L170) · [第 37 条 · 条件义务](条文补录401.lean#L184) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 40 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 41 条 · 明示途径核对](条文补录2701.lean#L38) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 43 条 · 并列两项任务](条文补录1101.lean#L78) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 45 条 · 分句条件义务](条文补录601.lean#L79) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 47 条 · 可选办理方式](条文补录3101.lean#L82) · [第 48 条 · 义务](行为规范001.lean#L122) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L53) · [52](曲靖市多元化解纠纷促进条例.lean#L50) · [第 53 条 · 法律法规转致](条文补录1001.lean#L39) · [第 54 条 · 何时开始施行](条文补录001.lean#L389) |
| [曲靖市建设工程施工现场管理条例](原文/曲靖市建设工程施工现场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列两项任务](条文补录1101.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L129) · [第 7 条 · 阶段义务](条文补录501.lean#L54) · [第 8 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 条件许可行为](条文补录901.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L133) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L137) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 条件禁止](条文补录401.lean#L210) · [第 17 条 · 及时办理](条文补录1201.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L141) · [第 19 条 · 标准规范核对](条文补录1401.lean#L26) · [20](曲靖市建设工程施工现场管理条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L145) · [第 22 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 义务](行为规范001.lean#L149) · [第 30 条 · 日数余量](条文补录001.lean#L402) · [第 31 条 · 规定要求核对](条文补录1401.lean#L39) · [第 32 条 · 义务](行为规范001.lean#L153) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 34 条 · 罚款区间](条文补录001.lean#L420) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 36 条 · 罚款区间](条文补录001.lean#L438) · [第 37 条 · 罚款区间](数值规则.lean#L79) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 40 条 · 何时开始施行](条文补录001.lean#L456) |
| [曲靖市文明行为促进条例](原文/曲靖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 符合要求核对](条文补录3801.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 9 条 · 村居委员会职责](条文补录701.lean#L53) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L139) · [14](曲靖市文明行为促进条例.lean#L11) · [第 15 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 16 条 · 鼓励事项](条文补录1501.lean#L208) · [第 17 条 · 禁止行为](条文补录001.lean#L469) · [第 18 条 · 禁止行为](条文补录001.lean#L493) · [第 19 条 · 禁止行为](条文补录001.lean#L512) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L535) · [第 22 条 · 禁止行为](条文补录001.lean#L551) · [第 23 条 · 禁止行为](条文补录001.lean#L568) · [24](曲靖市文明行为促进条例.lean#L29) · [第 25 条 · 禁止行为](条文补录001.lean#L586) · [26](曲靖市文明行为促进条例.lean#L45) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 罚款区间](条文补录001.lean#L602) · [第 29 条 · 罚款区间](数值规则.lean#L95) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L615) · [第 32 条 · 罚款区间](条文补录001.lean#L628) · [第 33 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 34 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 35 条 · 何时开始施行](条文补录001.lean#L641) |
| [曲靖市养老服务促进条例](原文/曲靖市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L118) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 支持事项](条文补录1501.lean#L40) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 9 条 · 日数余量](条文补录001.lean#L259) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 支持事项](条文补录1501.lean#L54) · [第 12 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 13 条 · 两项禁止](条文补录601.lean#L27) · [第 14 条 · 支持事项](条文补录1501.lean#L68) · [第 15 条 · 层级履行核对](条文补录4701.lean#L13) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 工作日数余量](条文补录001.lean#L274) · [第 23 条 · 支持事项](条文补录1501.lean#L82) · [第 24 条 · 义务](行为规范001.lean#L76) · [第 25 条 · 义务](行为规范001.lean#L80) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 28 条 · 推进职责核对](条文补录2801.lean#L39) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 办理程度核对](条文补录2501.lean#L26) · [第 34 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 层级履行核对](条文补录4701.lean#L28) · [第 36 条 · 鼓励事项](条文补录1501.lean#L96) · [第 37 条 · 比例下限](条文补录101.lean#L55) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 40 条 · 鼓励事项](条文补录1501.lean#L110) · [第 41 条 · 支持事项](条文补录1501.lean#L124) · [第 42 条 · 并列三项任务](条文补录1101.lean#L26) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 44 条 · 禁止行为](条文补录001.lean#L288) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 46 条 · 并列三项任务](条文补录1101.lean#L39) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 49 条 · 倍数罚款](条文补录101.lean#L70) · [第 50 条 · 罚款区间](数值规则.lean#L52) · [第 51 条 · 法律法规转致](条文补录1001.lean#L26) · [第 52 条 · 何时开始施行](条文补录001.lean#L305) |
| [曲靖市河湖岸线保护管理条例](原文/曲靖市河湖岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 制定编制主体](条文补录2201.lean#L38) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L188) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [第 9 条 · 并列三项任务](条文补录1101.lean#L104) · [第 10 条 · 明示途径核对](条文补录2701.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 办理管理主体](条文补录2201.lean#L51) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 普遍禁止](条文补录701.lean#L66) · [第 17 条 · 分项禁止](条文补录301.lean#L211) · [第 18 条 · 禁止行为](条文补录001.lean#L654) · [第 19 条 · 禁止行为](条文补录001.lean#L671) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 并列四项任务](条文补录1101.lean#L117) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [第 24 条 · 会同办理](条文补录1201.lean#L78) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 27 条 · 规定要求核对](条文补录1401.lean#L65) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 29 条 · 罚款区间](数值规则.lean#L108) · [第 30 条 · 罚款区间](条文补录001.lean#L687) · [第 31 条 · 法律法规转致](条文补录1001.lean#L78) · [第 32 条 · 何时开始施行](条文补录001.lean#L701) |
| [曲靖市红色资源保护利用条例](原文/曲靖市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 阶段义务](条文补录501.lean#L67) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L101) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 11 条 · 主体许可行为](条文补录901.lean#L129) · [第 12 条 · 并列公开核对](条文补录2301.lean#L40) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 普遍禁止](条文补录701.lean#L79) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 17 条 · 分项义务](条文补录301.lean#L235) · [第 18 条 · 并列行为核对](条文补录2301.lean#L54) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 及时办理](条文补录1201.lean#L91) · [第 21 条 · 组织职责核对](条文补录2801.lean#L65) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 规定要求核对](条文补录1401.lean#L78) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 禁止行为](条文补录001.lean#L714) · [第 30 条 · 罚款上限](条文补录101.lean#L95) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 法律法规转致](条文补录1001.lean#L104) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [34](施行日期.lean#L1) |
| [曲靖市集中式饮用水水源地保护条例](原文/曲靖市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 配合职责核对](条文补录2801.lean#L78) · [第 7 条 · 并列义务](条文补录401.lean#L249) · [第 8 条 · 直接负责事项](条文补录801.lean#L116) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 层级履行核对](条文补录4701.lean#L88) · [第 12 条 · 层级履行核对](条文补录4701.lean#L103) · [第 13 条 · 组织活动](条文补录1701.lean#L90) · [第 14 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 16 条 · 普遍禁止](条文补录701.lean#L92) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 禁止行为](条文补录001.lean#L735) · [第 19 条 · 禁止行为](条文补录001.lean#L760) · [第 20 条 · 禁止行为](条文补录001.lean#L777) · [第 21 条 · 层级履行核对](条文补录4701.lean#L118) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 23 条 · 制定文件](条文补录1601.lean#L233) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 26 条 · 罚款区间](数值规则.lean#L121) · [第 27 条 · 罚款区间](条文补录001.lean#L795) · [第 28 条 · 罚款上限](条文补录101.lean#L106) · [第 29 条 · 责任转致核对](条文补录3301.lean#L40) · [第 30 条 · 何时开始施行](条文补录001.lean#L811) |
