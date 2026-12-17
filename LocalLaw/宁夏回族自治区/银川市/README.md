# 银川市地方性法规

[返回宁夏回族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 59 件**　共归档 59 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,992 / 1,992 个可计条号，其中 1,936 条涉及具体规则，另有 56 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [银川市中小学生人身伤害事故防范与处理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6)

施行日 2004-09-01。

> 第一条　为了保障中小学生(以下简称学生)人身安全，防范和处理学生人身伤害事故，保护学生和学校的合法权益，根据国家有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。事故防范与处理并保护学生及学校合法权益。 -/
def servesStatutoryPurposes1 (safety prevention handling studentRights schoolRights : Bool) : Bool :=
  safety && prevention && handling && studentRights && schoolRights

theorem servesStatutoryPurposes1_applies : servesStatutoryPurposes1 true true true true true = true := by decide

example : servesStatutoryPurposes1 true true true true true = true := by decide
example : servesStatutoryPurposes1 true true true true false = false := by decide
```

</details>

> 第二条　本行政区域内的中小学校(以下简称学校)在进行教育教学活动期间，学生人身伤害事故(以下简称事故)的防范与处理，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本行政区域中小学校教育教学期间的学生人身伤害事故适用。 -/
def ordinanceApplies2 (localSchool educationalActivity studentInjury : Bool) : Bool :=
  localSchool && educationalActivity && studentInjury

theorem ordinanceApplies2_applies : ordinanceApplies2 true true true = true := by decide

example : ordinanceApplies2 true true true = true := by decide
example : ordinanceApplies2 true false true = false := by decide
```

</details>

> 第三条　创建安全的学校环境，保障学生人身安全，是政府及其有关部门、学校的举办者、学校、家庭和社会的共同责任。

[第 3 条 · 共同责任 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同责任。安全学校环境及学生人身安全由政府有关部门、举办者、学校、家庭和社会共同承担。 -/
def sharedResponsibilityCovered3 (publicBodies organizer school family society : Bool) : Bool :=
  publicBodies && organizer && school && family && society

theorem sharedResponsibilityCovered3_applies : sharedResponsibilityCovered3 true true true true true = true := by decide

example : sharedResponsibilityCovered3 true true true true true = true := by decide
example : sharedResponsibilityCovered3 true true true false true = false := by decide
```

</details>

> 第四条　事故的处理应当遵循及时、合法、公开、公正的原则。

[第 4 条 · 处理原则 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理原则。事故处理并须遵守及时、合法、公开、公正。 -/
def handlingMeetsPrinciples4 (timely lawful openProcess fair : Bool) : Bool :=
  timely && lawful && openProcess && fair

theorem handlingMeetsPrinciples4_applies : handlingMeetsPrinciples4 true true true true = true := by decide

example : handlingMeetsPrinciples4 true true true true = true := by decide
example : handlingMeetsPrinciples4 true true false true = false := by decide
```

</details>

> 第九条　教育、公安、卫生、工商、文化、城市管理等部门应当在各自职责范围内对学校周边环境加强管理，预防威胁校园安全的违法犯罪活动，维护学校的周边环境和治安秩序。

[第 9 条 · 部门职责范围 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责范围。所列部门在各自职责范围内承担学校周边环境管理职责。 -/
def departmentDutyApplies9 (listedDepartment withinRemit schoolSurroundings : Bool) : Bool :=
  listedDepartment && withinRemit && schoolSurroundings

theorem departmentDutyApplies9_applies : departmentDutyApplies9 true true true = true := by decide

example : departmentDutyApplies9 true true true = true := by decide
example : departmentDutyApplies9 true false true = false := by decide
```

</details>

> 第十三条　学校教职工应当遵守工作制度，不得擅离工作岗位，不得有侮辱、殴打或者体罚、变相体罚及其他伤害学生的行为，不得在工作中违反操作规程及其他有关规定。
> 学校教职工在组织学生参加教育教学活动时，应当根据学生的年龄和认知能力进行安全教育；发现学生行为具有危险性的，应当及时告诫或制止。

[第 13 条 · 教职工工作纪律 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教职工工作纪律。遵守工作制度且不得擅离岗位。 -/
def staffAttendanceCompliant13 (followsRules leftWithoutPermission : Bool) : Bool :=
  followsRules && !leftWithoutPermission

theorem staffAttendanceCompliant13_applies : staffAttendanceCompliant13 true false = true := by decide

example : staffAttendanceCompliant13 true false = true := by decide
example : staffAttendanceCompliant13 true true = false := by decide
```

</details>

> 第十五条　学生的父母或其他监护人应当依法履行监护职责，培养学生自我保护意识和自我防范能力，配合学校做好学生的教育、管理和保护工作。
> 对有特异体质或者疾病的学生，学生的父母或其他监护人应当向学校提供医疗机构书面证明。

[第 15 条 · 一般监护职责 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般监护职责。监护人履行监护职责，培养学生自护自防能力，并配合学校工作。 -/
def generalGuardianDutiesMet15 (performsGuardianship teachesSelfProtection cooperatesWithSchool : Bool) : Bool :=
  performsGuardianship && teachesSelfProtection && cooperatesWithSchool

theorem generalGuardianDutiesMet15_applies : generalGuardianDutiesMet15 true true true = true := by decide

example : generalGuardianDutiesMet15 true true true = true := by decide
example : generalGuardianDutiesMet15 true true false = false := by decide
```

</details>

> 第十八条　事故发生后，学校应当及时调查事故原因，必要时应当保护事故现场及相关证据，并请求教育、公安、卫生等部门进行调查和处理。
> 教育行政部门及有关部门、受伤害学生的父母或其他监护人调查取证、了解事故情况时，学校应当协助、配合，提供真实情况和证据，不得弄虚作假。

[第 18 条 · 调查取证配合 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查取证配合。有权主体调查事故时，学校应协助并据实提供情况及证据。 -/
def schoolCooperationComplete18 (authorizedInquiry assists truthful evidence : Bool) : Bool :=
  authorizedInquiry && assists && truthful && evidence

theorem schoolCooperationComplete18_applies : schoolCooperationComplete18 true true true true = true := by decide

example : schoolCooperationComplete18 true true true true = true := by decide
example : schoolCooperationComplete18 true true false true = false := by decide
```

</details>

> 第二十三条　因下列情形之一造成事故的，学校应当承担相应的责任：
> (一)学校未履行本条例第十二条规定职责或者履行职责有过失的；
> (二)学校教职工未履行本条例第十三条规定职责或者履行职责有过错的；
> (三)法律、法规规定学校应当承担责任的其他情形。

[第 23 条 · 学校责任触发 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校责任触发。所列学校或教职工履职过失导致事故，或有其他法定责任时，学校承担相应责任。 -/
def schoolResponsibilityApplies23 (schoolDutyCause staffDutyCause otherStatutoryGround : Bool) : Bool :=
  schoolDutyCause || staffDutyCause || otherStatutoryGround

theorem schoolResponsibilityApplies23_applies : schoolResponsibilityApplies23 false true false = true := by decide

example : schoolResponsibilityApplies23 false true false = true := by decide
example : schoolResponsibilityApplies23 false false false = false := by decide
```

</details>

> 第二十五条　学校教职工未履行本条例第十三条规定的职责或者履行职责有过错造成事故的，学校在承担损害赔偿责任后，有权向有责任的教职工追偿。

[第 25 条 · 追偿条件 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 追偿条件。教职工履职过错导致事故且学校已承担赔偿责任后，学校有权追偿。 -/
def schoolRecourseAvailable25 (staffDutyBreachCausedAccident compensated : Bool) : Bool :=
  staffDutyBreachCausedAccident && compensated

theorem schoolRecourseAvailable25_applies : schoolRecourseAvailable25 true true = true := by decide

example : schoolRecourseAvailable25 true true = true := by decide
example : schoolRecourseAvailable25 true false = false := by decide
```

</details>

> 第二十八条　学校的举办者应当设立学生伤害赔偿准备金，用于办理学校责任保险，或支付保险费不足以补偿的部分。
> 提倡学生自愿参加意外伤害保险。在尊重学生意愿的前提下，学校可以为学生参加意外伤害保险创造便利条件，但不得从中收取任何费用。

[第 28 条 · 学生意外保险便利 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生意外保险便利。学校提供投保便利时应尊重学生自愿并不得收费。 -/
def insuranceAssistanceCompliant28 (voluntary chargedFee : Bool) : Bool :=
  voluntary && !chargedFee

theorem insuranceAssistanceCompliant28_applies : insuranceAssistanceCompliant28 true false = true := by decide

example : insuranceAssistanceCompliant28 true false = true := by decide
example : insuranceAssistanceCompliant28 true true = false := by decide
```

</details>

> 第三十条　学校及其教职工有下列情形之一的，由教育行政主管部门依法对直接负责的主管人员和直接责任人员给予行政处分；构成犯罪的，由司法机关依法追究刑事责任：
> (一)未履行本条例规定的职责或履行职责有过错，造成重大事故的；
> (二)瞒报、缓报或者谎报事故，造成严重后果的；
> (三)妨碍事故调查或者提供虚假情况的。

[第 30 条 · 调查相关行政处分事由 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查相关行政处分事由。妨碍事故调查或提供虚假情况构成行政处分事由。 -/
def investigationDisciplineGround30 (obstructed falseInformation : Bool) : Bool :=
  obstructed || falseInformation

theorem investigationDisciplineGround30_applies : investigationDisciplineGround30 false true = true := by decide

example : investigationDisciplineGround30 false true = true := by decide
example : investigationDisciplineGround30 false false = false := by decide
```

</details>

> 第三十一条　学校违反本条例，安全管理制度和预防措施不落实、存在重大安全隐患的，负有管理职责的部门应当责令其限期整改，并依法给予行政处罚。

[第 31 条 · 限期整改 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期整改。校方违反条例，且安全管理和预防措施不落实并存在重大隐患时，主管部门责令限期整改。 -/
def correctionRequired31 (breach measuresNotImplemented majorHazard : Bool) : Bool :=
  breach && measuresNotImplemented && majorHazard

theorem correctionRequired31_applies : correctionRequired31 true true true = true := by decide

example : correctionRequired31 true true true = true := by decide
example : correctionRequired31 true true false = false := by decide
```

</details>

> 第三十二条　在事故处理过程中，扰乱学校正常教育教学秩序，违反治安管理规定的，由公安机关依法处理，给学校造成损失的，应当依法赔偿损失。

[第 32 条 · 扰乱教学秩序的行政处理 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扰乱教学秩序的行政处理。事故处理期间扰乱学校正常教学秩序且违反治安规定，由公安机关依法处理。 -/
def publicOrderProceeding32 (duringHandling disruptedTeaching breachedPublicOrderRule : Bool) : Bool :=
  duringHandling && disruptedTeaching && breachedPublicOrderRule

theorem publicOrderProceeding32_applies : publicOrderProceeding32 true true true = true := by decide

example : publicOrderProceeding32 true true true = true := by decide
example : publicOrderProceeding32 true true false = false := by decide
```

</details>

> 第三十四条　本条例下列用语的含义为：
> (一)学校是指本市行政区域内国家和社会力量举办的全日制中小学（含特殊教育学校）、高级中学、各类中等职业学校。
> (二)学生指本条第（一）项所列学校中全日制就读的受教育者。
> (三)教职工是指条条第(一)项所列学校的校长、教师以及其他职工。
> (四)教育教学活动期间是指学校安排的校内、校外活动期间和寄宿制学生住宿期间。
> (五)人身伤害是指死亡、肢体残疾、组织器官功能障碍及其他影响人身健康的损伤。

[第 34 条 · 教育教学活动期间 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育教学活动期间。包括学校安排的校内或校外活动、寄宿制学生住宿期间。 -/
def educationalPeriod34 (organizedOnCampus organizedOffCampus boardingPeriod : Bool) : Bool :=
  organizedOnCampus || organizedOffCampus || boardingPeriod

theorem educationalPeriod34_applies : educationalPeriod34 false true false = true := by decide

example : educationalPeriod34 false true false = true := by decide
example : educationalPeriod34 false false false = false := by decide
```

</details>

> 第三十五条　学前教育机构中的学龄前儿童及校外教育机构中的学生人身伤害事故的防范和处理，参照本条例执行。

[第 35 条 · 参照执行 · 查看 Lean 形式化](银川市中小学生人身伤害事故防范与处理条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行。学前教育机构学龄前儿童或校外教育机构学生的人身伤害事故参照条例。 -/
def appliesByReference35 (preschoolChild extracurricularInstitutionStudent injuryAccident : Bool) : Bool :=
  (preschoolChild || extracurricularInstitutionStudent) && injuryAccident

theorem appliesByReference35_applies : appliesByReference35 false true true = true := by decide

example : appliesByReference35 false true true = true := by decide
example : appliesByReference35 true false false = false := by decide
```

</details>

### [银川市人民防空警报通信管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae)

施行日 2005-09-01。

> 第一条　为了加强人民防空警报通信建设与管理，保障人民防空警报通信畅通、准确、迅速，保护公民生命和财产安全，根据《中华人民共和国人民防空法》、《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的公民权益 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的公民权益。条例以保护公民生命和财产安全为目的。 -/
def civilProtectionPurposes1 (life property : Bool) : Bool :=
  life && property

theorem civilProtectionPurposes1_applies : civilProtectionPurposes1 true true = true := by decide

example : civilProtectionPurposes1 true true = true := by decide
example : civilProtectionPurposes1 true false = false := by decide
```

</details>

> 第二条　凡在本市行政区域内进行人民防空警报通信设施建设、维护、管理、警报信号发放、通信保障活动的，应当遵守本条例。

[第 2 条 · 地域与活动范围 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与活动范围。本市行政区域内开展条文所列活动时适用。 -/
def territorialApplicability2 (withinCity listedActivity : Bool) : Bool :=
  withinCity && listedActivity

theorem territorialApplicability2_applies : territorialApplicability2 true true = true := by decide

example : territorialApplicability2 true true = true := by decide
example : territorialApplicability2 false true = false := by decide
```

</details>

> 第三条　本条例所称人民防空警报通信（以下简称防空警报通信），是指用于传递和发放防空、防灾警报信号的通信。
> 本条例所称人民防空警报通信设施（以下简称防空警报通信设施），是指发放警报报知信号的基础设施，包括警报器、通信和控制设备及相关的通信、供电线路和构筑物等附属设施。

[第 3 条 · 术语所指的用途 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 术语所指的用途。通信包括用于传递和发放防灾警报信号的通信。 -/
def disasterWarningCommunication (conveysIssuesDisasterWarnings otherPurposeOnly : Bool) : Bool :=
  conveysIssuesDisasterWarnings && !otherPurposeOnly

theorem disasterWarningCommunication_applies : disasterWarningCommunication true false = true := by decide

example : disasterWarningCommunication true false = true := by decide
example : disasterWarningCommunication false true = false := by decide
```

</details>

> 第四条　防空警报通信建设实行长期准备、重点建设、平战结合的方针。

[第 4 条 · 警报通信建设方针 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L246)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警报通信建设方针。实行长期准备、重点建设、平战结合 -/
def civilDefenseCommunicationPlanningPrinciples (longTermPreparation prioritizedConstruction combinedPeacetimeAndEmergencyPlanning : Bool) : Bool :=
  longTermPreparation && prioritizedConstruction && combinedPeacetimeAndEmergencyPlanning

theorem civilDefenseCommunicationPlanningPrinciplesBoundary :
    civilDefenseCommunicationPlanningPrinciples true true true = true ∧ civilDefenseCommunicationPlanningPrinciples true true false = false := by decide

example : civilDefenseCommunicationPlanningPrinciples true true true = true := by decide
example : civilDefenseCommunicationPlanningPrinciples true true false = false := by decide
```

</details>

> 第五条　防空警报通信设施管理实行统一规划、分级管理、社会化管护。

[第 5 条 · 设施管理制度 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施管理制度。管理实行统一规划、分级管理和社会化管护。 -/
def managementPrinciplesMet5 (unifiedPlan tieredManagement socialMaintenance : Bool) : Bool :=
  unifiedPlan && tieredManagement && socialMaintenance

theorem managementPrinciplesMet5_applies : managementPrinciplesMet5 true true true = true := by decide

example : managementPrinciplesMet5 true true true = true := by decide
example : managementPrinciplesMet5 true false true = false := by decide
```

</details>

> 第六条　防空警报通信战时为防空袭提供通信保障，平时为抢险救灾和应付突发事件提供应急服务。

[第 6 条 · 平时应急服务 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时应急服务。平时为抢险救灾和应对突发事件提供应急服务。 -/
def peacetimeEmergencyPurpose (peacetime disasterRelief emergencyResponse : Bool) : Bool :=
  peacetime && (disasterRelief || emergencyResponse)

theorem peacetimeEmergencyPurpose_applies : peacetimeEmergencyPurpose true true false = true := by decide

example : peacetimeEmergencyPurpose true true false = true := by decide
example : peacetimeEmergencyPurpose false true false = false := by decide
```

</details>

> 第十条　按照防空警报通信设施建设方案，需要安装防空警报通信设施的建设工程，建设单位应当将防空警报通信设施纳入工程建设施工方案。警报器的安装基础、电力线路、终端控制线路应当按照国家规定的技术要求与主体工程同步建设。

[第 10 条 · 纳入工程施工方案 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入工程施工方案。按建设方案需要安装设施时，建设单位应纳入工程施工方案。 -/
def constructionPlanInclusion (schemeRequiresInstallation includedInPlan : Bool) : Bool :=
  schemeRequiresInstallation && includedInPlan

theorem constructionPlanInclusion_applies : constructionPlanInclusion true true = true := by decide

example : constructionPlanInclusion true true = true := by decide
example : constructionPlanInclusion true false = false := by decide
```

</details>

> 第十二条　市、县（市）人民防空主管部门应当按照防空警报通信建设方案和国家规定的技术和质量要求，组织防空警报通信设施的安装，有关单位和个人应当予以配合，不得拒绝、阻挠。

[第 12 条 · 主管部门组织安装 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门组织安装。市或县（市）主管部门按照建设方案组织安装。 -/
def responsibleInstallationAuthority (municipal county followsScheme : Bool) : Bool :=
  (municipal || county) && followsScheme

theorem responsibleInstallationAuthority_applies : responsibleInstallationAuthority false true true = true := by decide

example : responsibleInstallationAuthority false true true = true := by decide
example : responsibleInstallationAuthority false false true = false := by decide
```

</details>

> 第十三条　防空警报通信设施安装竣工后，由市、县（市）人民防空主管部门组织验收。

[第 13 条 · 竣工验收 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收。安装竣工后由市、县（市）主管部门组织验收。 -/
def acceptanceProcedure13 (completed municipalAuthority countyAuthority : Bool) : Bool :=
  completed && (municipalAuthority || countyAuthority)

theorem acceptanceProcedure13_applies : acceptanceProcedure13 true false true = true := by decide

example : acceptanceProcedure13 true false true = true := by decide
example : acceptanceProcedure13 true false false = false := by decide
```

</details>

> 第十五条　设有防空警报通信设施的单位，应当建立防空警报通信设施维护管理档案，指定专人负责防空警报通信设施的日常维护管理，定期检测防空警报通信设施性能，发现可能影响防空警报通信设施正常使用的，应当采取必要的措施并及时报告市、县（市）人民防空主管部门。
> 市、县（市）人民防空主管部门应当加强对防空警报通信设施维护管理工作的监督检查。

[第 15 条 · 维护管理档案 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理档案。设有设施的单位应建立维护管理档案并指定负责日常维护管理人员。 -/
def recordsAndStaffInPlace15 (hostsFacilities keepsRecords designatesStaff : Bool) : Bool :=
  hostsFacilities && keepsRecords && designatesStaff

theorem recordsAndStaffInPlace15_applies : recordsAndStaffInPlace15 true true true = true := by decide

example : recordsAndStaffInPlace15 true true true = true := by decide
example : recordsAndStaffInPlace15 true false true = false := by decide
```

</details>

> 第十七条　从事其他活动，可能影响防空警报通信设施安全的，行为人应当提前向市、县（市）人民防空主管部门报告，并采取防护措施；损毁防空警报、通信设施的，行为人应当修复或者予以赔偿。

[第 17 条 · 损毁责任 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损毁责任。行为人损毁相关设施的，应修复或赔偿。 -/
def damageRemedySatisfied17 (causedDamage repaired compensated : Bool) : Bool :=
  causedDamage && (repaired || compensated)

theorem damageRemedySatisfied17_applies : damageRemedySatisfied17 true false true = true := by decide

example : damageRemedySatisfied17 true false true = true := by decide
example : damageRemedySatisfied17 true false false = false := by decide
```

</details>

> 第十八条　战时防空警报信号的发放由市人民防空指挥部决定。

[第 18 条 · 警报发布的法定决策机关 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警报发布的法定决策机关。战时防空警报信号由市人民防空指挥部决定 -/
def wartimeAlarmDecisionAuthority (wartimeAlarmIssue municipalCivilDefenseCommand : Bool) : Bool :=
  wartimeAlarmIssue && municipalCivilDefenseCommand

theorem wartimeAlarmDecisionAuthorityBoundary :
    wartimeAlarmDecisionAuthority true true = true ∧ wartimeAlarmDecisionAuthority true false = false := by decide

example : wartimeAlarmDecisionAuthority true true = true := by decide
example : wartimeAlarmDecisionAuthority true false = false := by decide
```

</details>

> 第十九条　平时发生重大自然灾害、大面积有毒气体泄露或者其它区域性重大突发事件时，警报信号的发放由市、县（市）人民政府决定。

[第 19 条 · 平时重大自然灾害时的决策主体 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时重大自然灾害时的决策主体。平时发生重大自然灾害时，由市或者县（市）人民政府决定警报信号发放。 -/
def civilDisasterDecisionAuthority (peacetime majorNaturalDisaster municipalGovernment countyGovernment : Bool) : Bool :=
  peacetime && majorNaturalDisaster && (municipalGovernment || countyGovernment)

theorem civilDisasterDecisionAuthority_applies : civilDisasterDecisionAuthority true true false true = true := by decide

example : civilDisasterDecisionAuthority true true false true = true := by decide
example : civilDisasterDecisionAuthority true true false false = false := by decide
```

</details>

> 第二十条　监狱、机场、大型厂矿等设有防空警报设施的重点防护单位，应当制定本单位鸣放警报信号预案，报市、县（市）人民防空主管部门备案。
> 发生火灾、爆炸、化学危害事故等重大突发性事件时，确需鸣放警报且符合警报信号发放预案要求的，重点防护单位可以先行鸣放，同时报市、县（市）人民防空主管部门备案。

[第 20 条 · 预案报备 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案报备。适用本条的重点防护单位应当制定本单位的预案并报主管部门备案。 -/
def contingencyPlanFiled (coveredUnit adoptedPlan filedWithAuthority : Bool) : Bool :=
  coveredUnit && adoptedPlan && filedWithAuthority

theorem contingencyPlanFiled_applies : contingencyPlanFiled true true true = true := by decide

example : contingencyPlanFiled true true true = true := by decide
example : contingencyPlanFiled true true false = false := by decide
```

</details>

> 第二十二条　市、县（市）人民防空主管部门负责组织实施警报信号发放工作：通信、广播、电视系统以及设有防空警报通信设施的单位接到发放警报信号的命令后，应当按规定实时发放，不得延误。

[第 22 条 · 组织实施权限 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织实施权限。由市或县（市）主管部门负责组织实施。 -/
def responsibleImplementingAuthority (municipal county : Bool) : Bool :=
  municipal || county

theorem responsibleImplementingAuthority_applies : responsibleImplementingAuthority false true = true := by decide

example : responsibleImplementingAuthority false true = true := by decide
example : responsibleImplementingAuthority false false = false := by decide
```

</details>

> 第二十三条　用于人民防空通信的专用频率和防空警报音响信号，任何组织或者个人不得占用、混同。
> 防空通信警报所需无线电专用频率由无线电管理部门予以保障。

[第 23 条 · 行政主管职责 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政主管职责。所需无线电专用频率由无线电管理部门予以保障。 -/
def frequencyAdministrationDuty (dedicatedFrequencyNeeded radioAdministration : Bool) : Bool :=
  dedicatedFrequencyNeeded && radioAdministration

theorem frequencyAdministrationDuty_applies : frequencyAdministrationDuty true true = true := by decide

example : frequencyAdministrationDuty true true = true := by decide
example : frequencyAdministrationDuty true false = false := by decide
```

</details>

> 第二十五条　擅自鸣放警报信号、扰乱社会秩序的，由公安机关依法予以处罚。

[第 25 条 · 行政处罚 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚。擅自鸣放且扰乱社会秩序，由公安机关依法处罚。 -/
def publicOrderPenaltyGround25 (unauthorized disturbedOrder : Bool) : Bool :=
  unauthorized && disturbedOrder

theorem publicOrderPenaltyGround25_applies : publicOrderPenaltyGround25 true true = true := by decide

example : publicOrderPenaltyGround25 true true = true := by decide
example : publicOrderPenaltyGround25 true false = false := by decide
```

</details>

> 第二十六条　人民防空主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任。

[第 26 条 · 工作人员处分 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员处分。工作人员玩忽职守、滥用职权或徇私舞弊之一构成行政处分事由。 -/
def officialDisciplineGround26 (neglect abuse favoritism : Bool) : Bool :=
  neglect || abuse || favoritism

theorem officialDisciplineGround26_applies : officialDisciplineGround26 false true false = true := by decide

example : officialDisciplineGround26 false true false = true := by decide
example : officialDisciplineGround26 false false false = false := by decide
```

</details>

> 第二十七条　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。

[第 27 条 · 行政救济 · 查看 Lean 形式化](银川市人民防空警报通信管理条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政救济。当事人对行政处罚决定不服时，可依法申请复议或提起行政诉讼。 -/
def choosesAvailableRemedy27 (contestsPenalty reconsideration litigation : Bool) : Bool :=
  contestsPenalty && (reconsideration || litigation)

theorem choosesAvailableRemedy27_applies : choosesAvailableRemedy27 true false true = true := by decide

example : choosesAvailableRemedy27 true false true = true := by decide
example : choosesAvailableRemedy27 true false false = false := by decide
```

</details>

### [银川市促进非公有制经济发展条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5)

施行日 2004-05-01。

> 第十九条　非公有制经济组织享有与其他市场主体平等的市场准入待遇。凡是国家法律、法规没有明令禁止的行业和商品，符合国家产业政策、行业标准条件的非公有制经济组织都可以生产、经营。

[第 19 条 · 市场准入与生产经营条件 · 查看 Lean 形式化](银川市促进非公有制经济发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场准入与生产经营条件。非公有制经济组织享受平等市场准入待遇。国家法律、法规未明令禁止的行业和商品，符合国家产业政策及行业标准条件的组织可以生产、经营。 -/
def privateBusinessMayOperate
    (nonPublic expresslyProhibited compliesWithPolicy meetsIndustryStandards : Bool) : Bool :=
  nonPublic && !expresslyProhibited && compliesWithPolicy && meetsIndustryStandards

theorem eligiblePrivateOrganizationMayOperate :
    privateBusinessMayOperate true false true true = true := by decide

example : privateBusinessMayOperate true true true true = false := by decide
example : privateBusinessMayOperate true false true false = false := by decide
```

</details>

### [银川市停车场规划建设和车辆停放管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18)

索引公布日 2025-08-14，施行日 2025-08-14。

> 第二条　本市行政区域内停车场的规划建设和车辆停放管理适用本条例。
> 公共交通、道路客货运输、危险化学品运输等机动车辆的专用停车场，不适用本条例。

[第 2 条 · 停车条例适用范围及专用场排除 · 查看 Lean 形式化](银川市停车场规划建设和车辆停放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车条例适用范围及专用场排除。位于本市行政区域、涉及停车场规划建设或车辆停放管理、不属于条文排除的专用停车场均应满足。 -/
def parkingRegulationScope (withinMunicipality parkingPlanningConstructionOrManagement outsideDedicatedParkingException : Bool) : Bool :=
  withinMunicipality && parkingPlanningConstructionOrManagement && outsideDedicatedParkingException

theorem parkingRegulationScope_iff (withinMunicipality parkingPlanningConstructionOrManagement outsideDedicatedParkingException : Bool) :
    parkingRegulationScope withinMunicipality parkingPlanningConstructionOrManagement outsideDedicatedParkingException = true ↔ withinMunicipality = true ∧ parkingPlanningConstructionOrManagement = true ∧ outsideDedicatedParkingException = true := by
  simp [parkingRegulationScope, Bool.and_eq_true, and_assoc]

example : parkingRegulationScope true true true = true := by decide
example : parkingRegulationScope false true true = false := by decide
```

</details>

> 第四十条　县（市）区城市管理主管部门施划非机动车道路临时停放区（点），并加强非机动车道路临时停放区（点）的日常管理。

[第 40 条 · 城市管理主管部门两项工作 · 查看 Lean 形式化](银川市停车场规划建设和车辆停放管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理主管部门两项工作。施划非机动车道路临时停放区、加强日常管理均应满足。 -/
def temporaryRoadParkingDuties (areasMarked dayToDayManagementStrengthened : Bool) : Bool :=
  areasMarked && dayToDayManagementStrengthened

theorem temporaryRoadParkingDuties_iff (areasMarked dayToDayManagementStrengthened : Bool) :
    temporaryRoadParkingDuties areasMarked dayToDayManagementStrengthened = true ↔ areasMarked = true ∧ dayToDayManagementStrengthened = true := by
  simp [temporaryRoadParkingDuties, Bool.and_eq_true]

example : temporaryRoadParkingDuties true true = true := by decide
example : temporaryRoadParkingDuties false true = false := by decide
```

</details>

> 第四十三条　沿街单位应当规范、有序停放非机动车，对在本单位的城市市容和环境卫生责任区内随意停放非机动车的，应当予以劝阻，引导行为人停放至非机动车停放区（点）。

[第 43 条 · 责任区内随意停放的处置 · 查看 Lean 形式化](银川市停车场规划建设和车辆停放管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区内随意停放的处置。予以劝阻、引导行为人停放至非机动车停放区均应满足。 -/
def irregularParkingResponse (improperParkingDiscouraged personDirectedToParkingArea : Bool) : Bool :=
  improperParkingDiscouraged && personDirectedToParkingArea

theorem irregularParkingResponse_iff (improperParkingDiscouraged personDirectedToParkingArea : Bool) :
    irregularParkingResponse improperParkingDiscouraged personDirectedToParkingArea = true ↔ improperParkingDiscouraged = true ∧ personDirectedToParkingArea = true := by
  simp [irregularParkingResponse, Bool.and_eq_true]

example : irregularParkingResponse true true = true := by decide
example : irregularParkingResponse false true = false := by decide
```

</details>

### [银川市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846)

索引公布日 2009-04-08，施行日 2009-06-01。

> 第二条　本市公共场所控制吸烟工作实行“限定场所、单位负责、加强引导、严格管理”的原则。

[第 2 条 · 公共场所控烟工作的四项原则 · 查看 Lean 形式化](银川市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所控烟工作的四项原则。以四项原则同时得到体现作为完整性判据。 -/
def smokingControlPrinciples (limitedPlaces unitResponsibility guidance strictManagement : Bool) : Bool :=
  limitedPlaces && unitResponsibility && guidance && strictManagement

theorem smokingControlPrinciplesComplete (places units guidance management : Bool) :
    smokingControlPrinciples places units guidance management = true ↔
      places = true ∧ units = true ∧ guidance = true ∧ management = true := by
  cases places <;> cases units <;> cases guidance <;> cases management <;> decide

example : smokingControlPrinciples true true true true = true := rfl
example : smokingControlPrinciples true false true true = false := rfl
```

</details>

### [银川市公共安全监控报警系统管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150)

索引公布日 2009-10-14，施行日 2009-11-01。

> 第一条　为规范公共安全监控报警系统的建设、使用和管理，维护公共安全和社会治安秩序，根据有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在维护公共安全和社会治安秩序。 -/
def protectsPublicInterests1 (publicSafety publicOrder : Bool) : Bool :=
  publicSafety && publicOrder

theorem protectsPublicInterests1_applies : protectsPublicInterests1 true true = true := by decide

example : protectsPublicInterests1 true true = true := by decide
example : protectsPublicInterests1 true false = false := by decide
```

</details>

> 第二条　本条例所称的公共安全监控报警系统（以下简称监控报警系统），是指采用视频监控、探测器等技术设备，对本条例规定的涉及公共安全的场所和区域进行信息采集、传输、显示、报警、存储和管理的系统。

[第 2 条 · 公共安全监控报警系统法定范围 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共安全监控报警系统法定范围。对条例规定的涉及公共安全场所和区域开展信息管理和报警的系统受本条例规制 -/
def publicSafetySystemScope (designatedPublicSafetyVenueOrArea managesSafetyInformation providesAlarmFunction : Bool) : Bool :=
  designatedPublicSafetyVenueOrArea && managesSafetyInformation && providesAlarmFunction

theorem publicSafetySystemScopeBoundary :
    publicSafetySystemScope true true true = true ∧ publicSafetySystemScope true true false = false := by decide

example : publicSafetySystemScope true true true = true := by decide
example : publicSafetySystemScope true true false = false := by decide
```

</details>

> 第五条　监控报警系统的建设和使用，不得泄露国家秘密和商业秘密，不得侵犯个人隐私及其他合法权益。

[第 5 条 · 保密和权益保护 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保密和权益保护。建设及使用时不得泄露国家或商业秘密、侵犯隐私或其他合法权益。 -/
def rightsSafeguardsMet5 (stateSecretLeak tradeSecretLeak privacyInvasion otherRightsInfringement : Bool) : Bool :=
  !(stateSecretLeak || tradeSecretLeak || privacyInvasion || otherRightsInfringement)

theorem rightsSafeguardsMet5_applies : rightsSafeguardsMet5 false false false false = true := by decide

example : rightsSafeguardsMet5 false false false false = true := by decide
example : rightsSafeguardsMet5 false true false false = false := by decide
```

</details>

> 第八条　下列涉及公共安全的场所和区域应当建设监控报警系统：
> （一）武器、弹药，易燃、易爆、剧毒、放射性物品，易制毒化学品的生产、存放或者经营场所，以及实验、保藏传染性菌种、毒种的单位的重要部位；
> （二）国家重点科研机构，集中存放重要档案资料的馆、库；
> （三）博物馆、展览馆等集中陈列、存放重要文物、资料、贵重物品的场所和文物保护单位的重要部位；
> （四）金库，货币、有价证券、票据的制造或者集中存放场所，票据、货币押运车辆，金融机构的营业和金融信息的运行、储存场所；
> （五）国家机关，广播电台、电视台、通讯社，电信、邮政及大型能源动力、供水、排水、供电、供气等单位的重要部位或者经营场所；
> （六）机场、车站、渡口、停车场的重要部位，高速公路、城市快速干线、城市道路，中心城镇的重要路段、路口、地下通道，大型桥梁的重要部位；
> （七）旅馆、公共娱乐场所、互联网上网服务场所的大厅、通道、出入口等重要部位；
> （八）大型物资储备单位、大中型商贸中心、商业街和大型农贸市场的重要部位；
> （九）体育比赛场馆、公园、旅游景点、大型广场、医院、学校、幼儿园等公众活动和聚集场所的重要部位，住宅小区的出入口和周界；
> （十）城市公共交通、客运车辆等公共交通工具及重要公交站点；
> （十一）重点防洪排涝区域及其他重要水利工程设施；
> （十二）法律、法规规定需要建设监控报警系统的其他场所和区域。
> 上款规定应当建设监控报警系统的场所和区域实行分级管理，具体范围和建设标准，由市公安机关制定。

[第 8 条 · 管理权限 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理权限。规定应当建设的场所实行分级管理，具体范围和标准由市公安机关制定。 -/
def administrativeDesignation8 (tieredManagement municipalPoliceSetsScope municipalPoliceSetsStandards : Bool) : Bool :=
  tieredManagement && municipalPoliceSetsScope && municipalPoliceSetsStandards

theorem administrativeDesignation8_applies : administrativeDesignation8 true true true = true := by decide

example : administrativeDesignation8 true true true = true := by decide
example : administrativeDesignation8 true false true = false := by decide
```

</details>

> 第十二条　城市拆迁改造需要移动、改建监控报警系统的设施、设备的，所需费用应当纳入城市拆迁改造预算。

[第 12 条 · 拆迁改造预算 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆迁改造预算。因城市拆迁改造需要移动或改建有关设施时，所需费用纳入拆迁改造预算。 -/
def budgetInclusionRequired12 (urbanRedevelopment relocation reconstruction : Bool) : Bool :=
  urbanRedevelopment && (relocation || reconstruction)

theorem budgetInclusionRequired12_applies : budgetInclusionRequired12 true false true = true := by decide

example : budgetInclusionRequired12 true false true = true := by decide
example : budgetInclusionRequired12 true false false = false := by decide
```

</details>

> 第二十二条　因维护公共安全和社会治安秩序的需要，公安机关可以对监控报警系统进行资源整合，有关单位和个人应当予以配合。

[第 22 条 · 相关主体配合 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关主体配合。为维护公共安全和社会治安秩序，公安机关实施资源整合时，有关单位和个人应配合。 -/
def cooperationRequired22 (publicOrderNeed policeIntegration relevantParty : Bool) : Bool :=
  publicOrderNeed && policeIntegration && relevantParty

theorem cooperationRequired22_applies : cooperationRequired22 true true true = true := by decide

example : cooperationRequired22 true true true = true := by decide
example : cooperationRequired22 true true false = false := by decide
```

</details>

> 第三十一条　公安机关和其他行政管理部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）在监控报警系统的建设和管理中，指定产品的品牌和销售单位，指定设计、施工和维修单位的；
> （二）不按规定审批或者使用监控报警系统及其信息资料的；
> （三）其他玩忽职守、滥用职权、徇私舞弊的行为。

[第 31 条 · 指定交易对象的行政责任 · 查看 Lean 形式化](银川市公共安全监控报警系统管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定交易对象的行政责任。行政管理部门及其工作人员指定产品品牌、销售单位或设计施工维修单位，是责令改正的事由。 -/
def designationCorrectionGround31 (designatedBrand designatedSeller designatedContractor : Bool) : Bool :=
  designatedBrand || designatedSeller || designatedContractor

theorem designationCorrectionGround31_applies : designationCorrectionGround31 false false true = true := by decide

example : designationCorrectionGround31 false false true = true := by decide
example : designationCorrectionGround31 false false false = false := by decide
```

</details>

### [银川市公共消火栓建设维护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4)

索引公布日 2009-08-04，施行日 2009-10-01。

> 第二条　本条例所称公共消火栓，是指与公共供水管网连接，由井室、壳体、阀门和出水口等组成的为灭火救援提供水源的消防设施。

[第 2 条 · 公共消火栓定义中的公共供水管网连接条件和用途 · 查看 Lean 形式化](银川市公共消火栓建设维护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共消火栓定义中的公共供水管网连接条件和用途。公共管网连接与提供灭火救援水源均为定义的必要条件。 -/
def meetsPublicHydrantNetworkAndPurpose (publicNetwork waterForRescue : Bool) : Bool :=
  publicNetwork && waterForRescue

theorem publicHydrantRequiresNetworkConnection (rescue : Bool) :
    meetsPublicHydrantNetworkAndPurpose false rescue = false := rfl

example : meetsPublicHydrantNetworkAndPurpose true true = true := rfl
example : meetsPublicHydrantNetworkAndPurpose true false = false := rfl
```

</details>

### [银川市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d)

索引公布日 2019-10-09，施行日 2019-11-01。

> 第十七条　养犬实行强制免疫。
> 养犬人应当按照动物防疫的有关规定，将其饲养的犬只送动物防疫机构注射狂犬病疫苗，取得犬只免疫证明。

[第 17 条 · 犬只免疫证明 · 查看 Lean 形式化](银川市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只免疫证明。养犬实行强制免疫，养犬人应当取得犬只免疫证明。 -/
def dogCertificateOutstanding (keepsDog hasCertificate : Bool) : Bool :=
  keepsDog && !hasCertificate

theorem keeperWithoutCertificateHasOutstandingDuty :
    dogCertificateOutstanding true false = true := by decide

example : dogCertificateOutstanding true true = false := by decide
example : dogCertificateOutstanding false false = false := by decide
```

</details>

> 第十九条　发生狂犬病疫情的，市、县（市）区人民政府农业农村部门应当根据疫情划定疫点、疫区，并依法采取紧急防治措施，养犬人应当予以配合。

[第 19 条 · 养犬人配合义务 · 查看 Lean 形式化](银川市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人配合义务。发生条文所指疫情并依法采取紧急防治措施时，养犬人应当配合。 -/
def dogKeeperCooperationRequired (outbreak lawfulMeasures keepsDog : Bool) : Bool :=
  outbreak && lawfulMeasures && keepsDog

theorem keeperMustCooperateWithLawfulMeasures :
    dogKeeperCooperationRequired true true true = true := by decide

example : dogKeeperCooperationRequired false true true = false := by decide
example : dogKeeperCooperationRequired true false true = false := by decide
```

</details>

> 第二十三条　养犬人不得擅自携带限养区外饲养的烈性犬或者其他禁养犬进入限养区，但因免疫、诊疗等正当事由除外。
> 因免疫、诊疗等正当事由携带烈性犬或者其他禁养犬出户的，携犬人应当将犬只装入犬笼或者为犬只戴嘴套、束牵引绳等。

[第 23 条 · 限制入区及正当事由例外 · 查看 Lean 形式化](银川市养犬管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制入区及正当事由例外。在限养区外饲养的烈性犬或者其他禁养犬，无正当事由不得擅自带入限养区。 -/
def prohibitedDogEntry
    (keptOutside coveredDog entersRestrictedZone unauthorized justified : Bool) : Bool :=
  keptOutside && coveredDog && entersRestrictedZone && unauthorized && !justified

theorem unauthorizedEntryWithoutJustificationIsProhibited :
    prohibitedDogEntry true true true true false = true := by decide

example : prohibitedDogEntry true true true true true = false := by decide
example : prohibitedDogEntry true false true true false = false := by decide
```

</details>

> 第三十八条　违反本条例第二十八条、第三十条、第三十一条第一款规定的，按照动物防疫、兽药管理、工商管理等有关法律、法规的规定予以处罚。

[第 38 条 · 处罚转致范围 · 查看 Lean 形式化](银川市养犬管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚转致范围。第二十八条、第三十条或第三十一条第一款的违反行为，按有关法律、法规处罚。 -/
def dogRegulationPenaltyReferral (violated28 violated30 violated31First : Bool) : Bool :=
  violated28 || violated30 || violated31First

theorem anyListedViolationTriggersReferral :
    dogRegulationPenaltyReferral false false true = true := by decide

example : dogRegulationPenaltyReferral false true false = true := by decide
example : dogRegulationPenaltyReferral false false false = false := by decide
```

</details>

### [银川市劳动保障监察条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89)

索引公布日 2011-12-12，施行日 2011-12-12。

> 第一条　为了加强和规范劳动保障监察工作，保障劳动者的合法权益，维护社会劳动秩序。根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、国务院《劳动保障监察条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](银川市劳动保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强和规范劳动保障监察，保护劳动者合法权益，维护社会劳动秩序。 -/
def laborPurposesMet1 (strengthensOversight standardizesOversight workerRights laborOrder : Bool) : Bool :=
  strengthensOversight && standardizesOversight && workerRights && laborOrder

theorem laborPurposesMet1_applies : laborPurposesMet1 true true true true = true := by decide

example : laborPurposesMet1 true true true true = true := by decide
example : laborPurposesMet1 true true false true = false := by decide
```

</details>

> 第四条　劳动保障监察应以事实为根据，以法律为准绳；坚持专门机关检查与群众监督相结合、教育与处罚相结合的原则。

[第 4 条 · 监察原则 · 查看 Lean 形式化](银川市劳动保障监察条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监察原则。监察以事实为根据和法律为准绳，并结合专门检查与群众监督、教育与处罚。 -/
def oversightPrinciplesMet4 (factBased lawBased combinesPublicOversight combinesEducationPenalties : Bool) : Bool :=
  factBased && lawBased && combinesPublicOversight && combinesEducationPenalties

theorem oversightPrinciplesMet4_applies : oversightPrinciplesMet4 true true true true = true := by decide

example : oversightPrinciplesMet4 true true true true = true := by decide
example : oversightPrinciplesMet4 true false true true = false := by decide
```

</details>

> 第十三条　劳动保障监察机构及其监察员在执行公务时，可以进入用人单位和劳动中介与服务机构调查了解遵守劳动保障法律、法规情况，查阅、复制或者录制有关资料，询问有关当事人，检查用人单位的劳动场所，制止、纠正违反劳动保障法律、法规的行为。

[第 13 条 · 执行公务时询问和资料调查 · 查看 Lean 形式化](银川市劳动保障监察条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执行公务时询问和资料调查。监察机构和监察员执行公务时可以查阅有关资料或询问有关当事人。 -/
def investigativeStepAvailable13 (authorizedInspector onDuty relevantRecord relevantInterview : Bool) : Bool :=
  authorizedInspector && onDuty && (relevantRecord || relevantInterview)

theorem investigativeStepAvailable13_applies : investigativeStepAvailable13 true true false true = true := by decide

example : investigativeStepAvailable13 true true false true = true := by decide
example : investigativeStepAvailable13 true false false true = false := by decide
```

</details>

> 第十六条　被检查的单位对超越监察职权的事项或者违反程序规定的检查，有权拒绝。

[第 16 条 · 拒绝检查权 · 查看 Lean 形式化](银川市劳动保障监察条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒绝检查权。对于超越监察职权或违反检查程序的检查，被检查单位有权拒绝。 -/
def refusalAvailable16 (exceedsAuthority violatesProcedure : Bool) : Bool :=
  exceedsAuthority || violatesProcedure

theorem refusalAvailable16_applies : refusalAvailable16 false true = true := by decide

example : refusalAvailable16 false true = true := by decide
example : refusalAvailable16 false false = false := by decide
```

</details>

> 第十八条　劳动保障监察采取巡视监察、专项监察、举报案件专项查处和年度检查等方式进行。

[第 18 条 · 监察方式 · 查看 Lean 形式化](银川市劳动保障监察条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监察方式。条文明列巡视、专项、举报案件专项查处和年度检查。 -/
def listedInspectionMode18 (patrol targeted complaint annual : Bool) : Bool :=
  patrol || targeted || complaint || annual

theorem listedInspectionMode18_applies : listedInspectionMode18 false false false true = true := by decide

example : listedInspectionMode18 false false false true = true := by decide
example : listedInspectionMode18 false false false false = false := by decide
```

</details>

> 第三十五条　当事人对人力资源和社会保障主管部门作出的行政处罚或者行政处理决定不服的，可依法申请行政复议或者提起行政诉讼；逾期不申请行政复议，也不提起诉讼，又不履行行政处理、处罚决定的，人力资源和社会保障主管部门可以申请人民法院强制执行。

[第 35 条 · 申请法院强制执行 · 查看 Lean 形式化](银川市劳动保障监察条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请法院强制执行。当事人逾期不申请复议、不提起诉讼且不履行决定时，主管部门可以申请法院强制执行。 -/
def enforcementApplicationAvailable35 (deadlineExpired reconsideration litigation fulfilled : Bool) : Bool :=
  deadlineExpired && !reconsideration && !litigation && !fulfilled

theorem enforcementApplicationAvailable35_applies : enforcementApplicationAvailable35 true false false false = true := by decide

example : enforcementApplicationAvailable35 true false false false = true := by decide
example : enforcementApplicationAvailable35 true false true false = false := by decide
```

</details>

### [银川市地下管线管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5)

索引公布日 2013-09-30，施行日 2013-11-01。

> 第十条　敷设地下管线应当符合以下避让原则：
> （1） 压力管线让重力管线；
> （2） 临时管线让永久管线；
> （3） 小管径管线让大管径管线；
> （4） 可弯曲管线让不易弯曲管线；
> （5） 支管线让主干管线；
> （六）安全介质管线让易燃易爆介质管线。

[第 10 条 · 地下管线敷设中的成对避让关系 · 查看 Lean 形式化](银川市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下管线敷设中的成对避让关系。按条文列举的六对管线确定避让方向。 -/
inductive PipelineClass where
  | pressure | gravity | temporary | permanent | smallDiameter | largeDiameter
  | flexible | rigid | branch | trunk | safeMedium | flammableExplosiveMedium

def mustYield : PipelineClass → PipelineClass → Bool
  | .pressure, .gravity
  | .temporary, .permanent
  | .smallDiameter, .largeDiameter
  | .flexible, .rigid
  | .branch, .trunk
  | .safeMedium, .flammableExplosiveMedium => true
  | _, _ => false

theorem pressure_yields_to_gravity : mustYield .pressure .gravity = true := rfl

example : mustYield .branch .trunk = true := rfl
example : mustYield .permanent .temporary = false := rfl
```

</details>

### [银川市城市供热条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3)

索引公布日 2010-10-18，施行日 2010-10-18。

> 第四十条　热用户违反供用热合同约定，逾期不交纳采暖费的，供热单位应当督促其限期交纳，逾期仍不交纳的，从逾期之日起，可按欠费总额收取每日万分之五的滞纳金，但不得超过本金。

[第 40 条 · 全文 · 查看 Lean 形式化](银川市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。违反合同逾期不交费应催交；限期仍不交，可自逾期日起按日万分之五计收，最多本金。 -/
def maximumLateFee40 (breachedContract unpaidAfterDemand : Bool) (principal overdueDays : Nat) : Nat :=
  if breachedContract && unpaidAfterDemand then min principal (principal * overdueDays * 5 / 10000)
  else 0
theorem heatLateFeeDaily40 : maximumLateFee40 true true 10000 1 = 5 := by decide
example : maximumLateFee40 true true 10000 2100 = 10000 := by decide
example : maximumLateFee40 true false 10000 1 = 0 := by decide
```

</details>

> 第四十四条　本条例自2005年9月1起施行。
> PAGE

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](银川市城市供热条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文为“2005年9月1起”，末位数字后缺“日”字，须先确认该数字确指日数。本分支仅在此前提下检查起算门槛，不推定修订文本的生效时间。 -/
def commencedFromArchivedDate44 (dayConfirmed : Bool) (date : Nat) : Option Bool :=
  if dayConfirmed then some (decide (20050901 ≤ date)) else none
theorem heatDateStart44 : commencedFromArchivedDate44 true 20050901 = some true := by decide
example : commencedFromArchivedDate44 true 20050902 = some true := by decide
example : commencedFromArchivedDate44 true 20050831 = some false := by decide
example : commencedFromArchivedDate44 false 20050901 = none := by decide
```

</details>

### [银川市学生校外就餐休息场所卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512)

索引公布日 2021-09-28，施行日 2021-09-28。

> 第一条　为加强我市学生校外就餐休息场所卫生管理，保障学生的饮食安全和身体健康，根据《中华人民共和国食品安全法》、《中华人民共和国传染病防治法》以及国务院《公共场所卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的中保障学生的两项利益 · 查看 Lean 形式化](银川市学生校外就餐休息场所卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中保障学生的两项利益。饮食安全、身体健康均应满足。 -/
def studentProtectionObjectives (dietarySafety physicalHealth : Bool) : Bool :=
  dietarySafety && physicalHealth

theorem studentProtectionObjectives_iff (dietarySafety physicalHealth : Bool) :
    studentProtectionObjectives dietarySafety physicalHealth = true ↔ dietarySafety = true ∧ physicalHealth = true := by
  simp [studentProtectionObjectives, Bool.and_eq_true]

example : studentProtectionObjectives true true = true := by decide
example : studentProtectionObjectives false true = false := by decide
```

</details>

> 第七条　学生校外就餐休息场所应当建立并执行从业人员健康管理制度。每年进行健康检查，取得健康证明后方可从事经营活动。患有痢疾、伤寒、甲型病毒性肝炎、戊型病毒性肝炎等消化道传染病的人员，以及患有活动性肺结核、化脓性或者渗出性皮肤病等疾病的人员，治愈前不得从事学生校外就餐休息经营活动和服务工作。经营者和从业人员出现发热、咳嗽、腹泻、呕吐等病症时，应立即离开工作岗位，待治愈后方可重新上岗。

[第 7 条 · 从业人员健康管理与凭证手续 · 查看 Lean 形式化](银川市学生校外就餐休息场所卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业人员健康管理与凭证手续。建立健康管理制度、执行健康管理制度、年度检查、经营活动前取得健康证明均应满足。 -/
def workerHealthAdministration (systemEstablished systemImplemented annualCheck certificateObtained : Bool) : Bool :=
  systemEstablished && systemImplemented && annualCheck && certificateObtained

theorem workerHealthAdministration_iff (systemEstablished systemImplemented annualCheck certificateObtained : Bool) :
    workerHealthAdministration systemEstablished systemImplemented annualCheck certificateObtained = true ↔ systemEstablished = true ∧ systemImplemented = true ∧ annualCheck = true ∧ certificateObtained = true := by
  simp [workerHealthAdministration, Bool.and_eq_true, and_assoc]

example : workerHealthAdministration true true true true = true := by decide
example : workerHealthAdministration false true true true = false := by decide
```

</details>

> 第十条　从业人员应当养成良好的个人卫生习惯，在加工食品时应当遵守下列规定：
> （一）穿戴清洁的工作衣、帽，佩戴口罩，头发置于帽内;
> （二）不得留长指甲、涂指甲油、戴戒指;
> （三）禁止在校外就餐场所吸烟；
> （四）接触直接入口食品前、处理食品原料后、便后应用流动水洗手及消毒；
> （五）不得有面对食品打喷嚏、咳嗽以及其他有碍食品卫生的行为。

[第 10 条 · 加工时工衣、帽、口罩和饰物要求 · 查看 Lean 形式化](银川市学生校外就餐休息场所卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加工时工衣、帽、口罩和饰物要求。清洁工衣、清洁工帽、佩戴口罩、头发置于帽内、不留长指甲、不涂指甲油、不戴戒指均应满足。 -/
def foodHandlerAttire (cleanClothes cleanCap mask hairInsideCap shortNails noPolish noRings : Bool) : Bool :=
  cleanClothes && cleanCap && mask && hairInsideCap && shortNails && noPolish && noRings

theorem foodHandlerAttire_iff (cleanClothes cleanCap mask hairInsideCap shortNails noPolish noRings : Bool) :
    foodHandlerAttire cleanClothes cleanCap mask hairInsideCap shortNails noPolish noRings = true ↔ cleanClothes = true ∧ cleanCap = true ∧ mask = true ∧ hairInsideCap = true ∧ shortNails = true ∧ noPolish = true ∧ noRings = true := by
  simp [foodHandlerAttire, Bool.and_eq_true, and_assoc]

example : foodHandlerAttire true true true true true true true = true := by decide
example : foodHandlerAttire false true true true true true true = false := by decide
```

</details>

> 第十一条　有专人负责采购符合食品安全标准的食品，并索要凭证，做好记录。

[第 11 条 · 食品采购责任和记录 · 查看 Lean 形式化](银川市学生校外就餐休息场所卫生管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品采购责任和记录。专人负责、符合食品安全标准、索要凭证、做好记录均应满足。 -/
def foodProcurement (assignedBuyer meetsFoodSafetyStandards documentsRequested recordsKept : Bool) : Bool :=
  assignedBuyer && meetsFoodSafetyStandards && documentsRequested && recordsKept

theorem foodProcurement_iff (assignedBuyer meetsFoodSafetyStandards documentsRequested recordsKept : Bool) :
    foodProcurement assignedBuyer meetsFoodSafetyStandards documentsRequested recordsKept = true ↔ assignedBuyer = true ∧ meetsFoodSafetyStandards = true ∧ documentsRequested = true ∧ recordsKept = true := by
  simp [foodProcurement, Bool.and_eq_true, and_assoc]

example : foodProcurement true true true true = true := by decide
example : foodProcurement false true true true = false := by decide
```

</details>

> 第十二条　禁止采购和加工以下食品：
> （一）腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品；
> （二）致病性微生物、农药残留、兽药残留、重金属、污染物质以及其他危害人体健康的物质含量超过食品安全标准限量的食品；
> （三）未经动物卫生监督机构检疫或者检疫不合格的肉类，肉类制品；
> （四）病死、毒死或者死因不明的禽、畜、水产动物及其制品食品；
> （五）超过保质期限的食品；
> （六）无食品生产经营许可证和食品出厂检验合格证或者其他合格证明的生产经营者供应的食品；
> （七）其他不符合食品安全标准和卫生要求的。

[第 12 条 · 第五项保质期限门槛 · 查看 Lean 形式化](银川市学生校外就餐休息场所卫生管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项保质期限门槛。食品超过保质期限时，须停止采购和加工该食品。 -/
def foodShelfLife (expired neitherProcuredNorProcessed : Bool) : Bool :=
  !expired || neitherProcuredNorProcessed

theorem foodShelfLife_required (neitherProcuredNorProcessed : Bool) :
    foodShelfLife true neitherProcuredNorProcessed = true ↔ neitherProcuredNorProcessed = true := by
  simp [foodShelfLife]

example : foodShelfLife true true = true := by decide
example : foodShelfLife true false = false := by decide
```

</details>

> 第十四条　学生校外就餐休息场所应当建立食物中毒及其他食源性疾患、公共场所危害事故、传染病暴发流行等报告制度。发现以上情况应及时向当地卫生健康主管部门、市场监督管理部门和疾病预防控制机构报告，协助医疗机构救治病人，保留造成食物中毒的食品及其原料、工具、设备和现场，配合卫生健康等相关部门的调查。

[第 14 条 · 发现所列情况时的及时报告对象 · 查看 Lean 形式化](银川市学生校外就餐休息场所卫生管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现所列情况时的及时报告对象。及时报告当地卫生健康主管部门、及时报告市场监督管理部门、及时报告疾病预防控制机构均应满足。 -/
def incidentReports (healthDepartmentNotified marketRegulatorNotified diseaseControlNotified : Bool) : Bool :=
  healthDepartmentNotified && marketRegulatorNotified && diseaseControlNotified

theorem incidentReports_iff (healthDepartmentNotified marketRegulatorNotified diseaseControlNotified : Bool) :
    incidentReports healthDepartmentNotified marketRegulatorNotified diseaseControlNotified = true ↔ healthDepartmentNotified = true ∧ marketRegulatorNotified = true ∧ diseaseControlNotified = true := by
  simp [incidentReports, Bool.and_eq_true, and_assoc]

example : incidentReports true true true = true := by decide
example : incidentReports false true true = false := by decide
```

</details>

### [银川市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6)

索引公布日 2021-09-26，施行日 2021-11-01。

> 第八条　新建、改建、扩建城市道路、桥涵等市政设施时，沿线的各类管线、道路照明、标志标牌、道路交通安全、消防、安防、人防、园林绿化、环境卫生等设施应当科学统一规划、同步设计、同步建设、同步验收。
> 街道箱杆设施原则上采用多杆合一、多箱合一、同类管线同槽同井或者共廊的方式建设。

[第 8 条 · 新建、改建、扩建设施中沿线照明及绿化的协同建设要求 · 查看 Lean 形式化](银川市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建设施中沿线照明及绿化的协同建设要求。在已确认属于该条工程和沿线设施的情形下，统一科学规划并同步设计、建设及验收。 -/
def coordinatedAncillaryWorks (unifiedPlanning design construction acceptance : Bool) : Bool :=
  unifiedPlanning && design && construction && acceptance

theorem coordinationRequiresConcurrentAcceptance (planning design construction : Bool) :
    coordinatedAncillaryWorks planning design construction false = false := by
  cases planning <;> cases design <;> cases construction <;> rfl

example : coordinatedAncillaryWorks true true true true = true := rfl
example : coordinatedAncillaryWorks true false true true = false := rfl
```

</details>

> 第十五条　超重、超高、超长车辆和装载易燃易爆等危险物品的车辆确需通过城市道路或桥涵的，应当事先征得市、县（市）市政设施主管部门同意，采取必要的保护措施，并按照公安交通管理部门指定的时间、路线，在管理人员监管下通过。

[第 15 条 · 超重、超高、超长车辆确需通行时的事先同意要求 · 查看 Lean 形式化](银川市市政设施管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超重、超高、超长车辆确需通行时的事先同意要求。车辆确需通过城市道路或者桥涵时，须事先征得市或县（市）市政设施主管部门同意。 -/
def priorConsentRequiredForPassage (oversize needsPassage urbanRoadOrBridgeCulvert : Bool) : Bool :=
  oversize && needsPassage && urbanRoadOrBridgeCulvert

theorem necessaryOversizePassageRequiresPriorConsent :
    priorConsentRequiredForPassage true true true = true := rfl

example : priorConsentRequiredForPassage true true true = true := rfl
example : priorConsentRequiredForPassage true false true = false := rfl
```

</details>

> 第二十五条　不得在城市防洪排涝设施与城市排水系统合用的排水沟、泄洪沟、堤岸范围内从事下列活动：
> 1.  在防洪堤、排水沟、泄洪沟、泵站进出水口两侧三十米范围内修建建（构）筑物；
> 2.  乱挖、乱倒垃圾，堆放物料，擅自植树、架设桥涵、立杆、架线、埋设管线或进行其他生产作业；
> （三）未经批准，破堤、堵塞泄洪沟截流蓄水；
> （四）其他危及城市防洪排涝设施安全的活动。

[第 25 条 · 合用排水设施范围内的乱倒垃圾和堆放物料 · 查看 Lean 形式化](银川市市政设施管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合用排水设施范围内的乱倒垃圾和堆放物料。在已核定为该条范围的地点，乱倒垃圾及堆放物料各自属于禁止活动。 -/
def dumpingOrStorageProhibited (inCombinedDrainageArea littering storingMaterials : Bool) : Bool :=
  inCombinedDrainageArea && (littering || storingMaterials)

theorem materialStorageInCombinedDrainageAreaProhibited (littering : Bool) :
    dumpingOrStorageProhibited true littering true = true := by
  cases littering <;> rfl

example : dumpingOrStorageProhibited true true false = true := rfl
example : dumpingOrStorageProhibited false true true = false := rfl
```

</details>

### [银川市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二十二条　建筑垃圾消纳场不得消纳工业垃圾、生活垃圾、易燃易爆和有毒有害垃圾或者其他危险废弃物。

[第 22 条 · 全文 · 查看 Lean 形式化](银川市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建筑垃圾消纳场不得接收所列工业、生活、易燃易爆、有毒有害及其他危险废弃物。 -/
def constructionSiteWasteBan22 (constructionDisposalSite industrial household inflammableExplosive toxicHarmful otherHazardous : Bool) : Bool := constructionDisposalSite && (industrial || household || inflammableExplosive || toxicHarmful || otherHazardous)
theorem constructionSiteWasteBan22Positive : constructionSiteWasteBan22 true false false true false false = true := rfl
example : constructionSiteWasteBan22 true false false true false false = true := rfl
example : constructionSiteWasteBan22 false true true true true true = false := rfl
```

</details>

### [银川市户外广告设施设置管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be)

索引公布日 2013-08-12，施行日 2013-10-01。

> 第二十九条　户外广告设施设置许可期满，且依照本条例规定不得延续设置许可的，户外广告设置者应当按照市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门规定的期限自行拆除户外广告设施，市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门依法办理设置许可注销，并书面告知工商行政管理等有关部门。

[第 29 条 · 拆除、注销及告知 · 查看 Lean 形式化](银川市户外广告设施设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除、注销及告知。广告设施期满不得延续时设置者在规定期限自行拆除，主管部门办理注销并书面通知有关部门。 -/
def outdoorAdRemoval29 (outdoorSign licenseExpired extensionNotAllowed deadlineSetByCompetentDepartment : Bool) : Bool := outdoorSign && licenseExpired && extensionNotAllowed && deadlineSetByCompetentDepartment
theorem outdoorAdRemoval29Positive : outdoorAdRemoval29 true true true true = true := rfl
example : outdoorAdRemoval29 true true true true = true := rfl
example : outdoorAdRemoval29 true true false true = false := rfl
def adDeregistrationDuties29 (expired nonrenewable competentAgency deregister writtenNotice : Bool) : Bool :=
  expired && nonrenewable && competentAgency && deregister && writtenNotice
example : adDeregistrationDuties29 true true true true true = true := rfl
example : adDeregistrationDuties29 true true true true false = false := rfl
```

</details>

### [银川市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f)

索引公布日 2021-08-02，施行日 2021-08-02。

> 第十八条　鼓励和支持公民无偿献血、捐献造血干细胞、遗体、人体器官（组织）。

[第 18 条 · 无偿捐献的倡导 · 查看 Lean 形式化](银川市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿捐献的倡导。鼓励和支持公民无偿献血以及捐献造血干细胞、遗体、人体器官或组织。 -/
inductive CivicDonation where
  | blood | hematopoieticStemCells | body | organ | tissue | other

def civicDonationEncouraged (citizen unpaid : Bool) (kind : CivicDonation) : Bool :=
  citizen && unpaid && (match kind with
    | .other => false
    | _ => true)

theorem unpaidOrganDonationIsEncouraged :
    civicDonationEncouraged true true .organ = true := by decide

example : civicDonationEncouraged true true .blood = true := by decide
example : civicDonationEncouraged true false .organ = false := by decide
example : civicDonationEncouraged true true .other = false := by decide
```

</details>

### [银川市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5)

索引公布日 2021-09-28，施行日 2021-09-28。

> 第二十三条　旅游经营者有权拒绝下列行为：
> 1.  强行推销商品、乱收费、乱罚款和各种摊派；
> （二）无合法证件人员的检查。

[第 23 条 · 全文 · 查看 Lean 形式化](银川市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。旅游经营者可拒绝强行推销、乱收费罚款、摊派及无合法证件检查。 -/
def tourOperatorRightToRefuse23 (tourOperator forcedSale arbitraryFee arbitraryFine forcedApportionment inspection lackingCredential : Bool) : Bool := tourOperator && (forcedSale || arbitraryFee || arbitraryFine || forcedApportionment || (inspection && lackingCredential))
theorem tourOperatorRightToRefuse23Positive : tourOperatorRightToRefuse23 true false false false false true true = true := rfl
example : tourOperatorRightToRefuse23 true false false false false true true = true := rfl
example : tourOperatorRightToRefuse23 true false false false false true false = false := rfl
```

</details>

### [银川市机动车排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第六条　本市机动车污染物排放标准执行国家机动车污染物排放标准。

[第 6 条 · 本市执行的机动车污染物排放标准来源 · 查看 Lean 形式化](银川市机动车排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市执行的机动车污染物排放标准来源。在国家标准和市自定标准的来源选项上，执行国家标准。 -/
inductive VehicleEmissionStandardSource where
  | national
  | separateMunicipal

def appliesInYinchuan : VehicleEmissionStandardSource → Bool
  | .national => true
  | .separateMunicipal => false

theorem municipalStandardRejectsSeparateLocalStandard :
    appliesInYinchuan .separateMunicipal = false := rfl

example : appliesInYinchuan .national = true := rfl
example : appliesInYinchuan .separateMunicipal = false := rfl
```

</details>

> 第十条　未达到本市机动车注册登记、转移登记执行的机动车污染物排放标准的机动车，公安机关交通管理部门不予办理注册登记、转移登记。

[第 10 条 · 注册登记和转移登记中的排放标准拒办条件 · 查看 Lean 形式化](银川市机动车排气污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注册登记和转移登记中的排放标准拒办条件。车辆未达到所办登记适用标准时，公安机关交通管理部门不予办理。 -/
inductive EmissionRegistrationKind where
  | initial
  | transfer
  | other

def refusalUnderEmissionArticle (kind : EmissionRegistrationKind) (meetsApplicableStandard : Bool) : Bool :=
  match kind with
  | .initial | .transfer => !meetsApplicableStandard
  | .other => false

theorem bothRegistrationKindsRefusedBelowStandard :
    refusalUnderEmissionArticle .initial false = true ∧
      refusalUnderEmissionArticle .transfer false = true := by decide

example : refusalUnderEmissionArticle .transfer false = true := rfl
example : refusalUnderEmissionArticle .initial true = false := rfl
```

</details>

### [银川市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a)

索引公布日 2024-10-14，施行日 2024-12-01。

> 第十一条　建设单位应当在销售物业之前，制定临时管理规约，对有关物业的使用、维护、管理，业主的共同利益、应当履行的义务以及违反管理规约应当承担的责任等事项依法作出约定。

[第 11 条 · 建设单位销售物业前的临时管理规约 · 查看 Lean 形式化](银川市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位销售物业前的临时管理规约。规约须在销售之前制定，且依法约定物业使用、维护、管理，业主共同利益、义务及违反规约的责任等事项。 -/
structure Covenant where
  madeBeforeSale : Bool
  coversUse : Bool
  coversMaintenance : Bool
  coversManagement : Bool
  coversCommonInterests : Bool
  coversOwnerDuties : Bool
  coversLiability : Bool

def meetsListedCovenantRequirements (c : Covenant) : Bool :=
  c.madeBeforeSale && c.coversUse && c.coversMaintenance &&
    c.coversManagement && c.coversCommonInterests && c.coversOwnerDuties &&
    c.coversLiability

theorem late_covenant_fails (c : Covenant) (late : c.madeBeforeSale = false) :
    meetsListedCovenantRequirements c = false := by
  simp [meetsListedCovenantRequirements, late]

example : meetsListedCovenantRequirements ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : meetsListedCovenantRequirements ⟨true, true, true, true, true, true, false⟩ = false := rfl
```

</details>

> 第十四条　业主依法享有的物业共用部位、共用设施设备、共有部分的所有权或者使用权，建设单位不得擅自处分。
> 建设单位应当在物业买卖合同中对配套设施设备的所有权或者使用权进行约定，未约定的配套设施设备的所有权或者使用权归全体业主所有。

[第 14 条 · 物业共有权益和配套设施设备权利 · 查看 Lean 形式化](银川市物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业共有权益和配套设施设备权利。建设单位不得擅自处分业主依法享有的共有物业权益；配套设施设备的所有权或使用权应在买卖合同中约定，未约定时归全体业主。 -/
def unauthorizedDisposalProhibited (legallySharedRight authorized : Bool) : Bool :=
  legallySharedRight && !authorized

inductive AccessoryRightRule where
  | agreement | allOwners

def accessoryRightRule (agreedInSaleContract : Bool) : AccessoryRightRule :=
  if agreedInSaleContract then .agreement else .allOwners

theorem unagreed_right_belongs_to_all_owners : accessoryRightRule false = .allOwners := rfl

example : accessoryRightRule true = .agreement := rfl
example : unauthorizedDisposalProhibited true false = true := rfl
example : unauthorizedDisposalProhibited true true = false := rfl
```

</details>

> 第五十条　除有关国家机关依法调取外，未经业主、物业使用人书面同意，建设单位、物业服务企业、业主委员会不得向他人出售或者非法提供业主、物业使用人的个人信息。

[第 50 条 · 业主及物业使用人个人信息的出售或非法提供 · 查看 Lean 形式化](银川市物业管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主及物业使用人个人信息的出售或非法提供。对建设单位、物业服务企业和业主委员会，非有关国家机关依法调取且缺少书面同意时，出售或非法提供信息触发本条禁止。 -/
inductive InformationHolder where
  | developer | serviceCompany | ownersCommittee | other

def isCoveredHolder : InformationHolder → Bool
  | .developer | .serviceCompany | .ownersCommittee => true
  | .other => false

def disclosureProhibited (holder : InformationHolder)
    (lawfulAgencyRequest writtenConsent sale unlawfulProvision : Bool) : Bool :=
  isCoveredHolder holder && !lawfulAgencyRequest && !writtenConsent &&
    (sale || unlawfulProvision)

theorem sale_without_consent_is_prohibited :
    disclosureProhibited .serviceCompany false false true false = true := rfl

example : disclosureProhibited .ownersCommittee false false false true = true := rfl
example : disclosureProhibited .developer true false false true = false := rfl
example : disclosureProhibited .developer false true true false = false := rfl
```

</details>

### [银川市电梯使用安全条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1)

2018年6月27日通过，2018年9月14日宁夏回族自治区人大常委会批准。

> 第二十四条  市场监督管理部门应当建立电梯使用安全投诉举报制度，公布投诉举报电话、信箱或者电子邮件地址，受理投诉举报，并在二十四小时内予以处理，在四十八小时内将处理结果告知投诉举报人。

[第 24 条 · 处理及告知时限 · 查看 Lean 形式化](银川市电梯使用安全条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsDeadlines (handlingHours noticeHours : Nat) : Prop :=
  handlingHours ≤ 24 ∧ noticeHours ≤ 48

theorem notice_at_deadline_iff (handlingHours : Nat) :
    meetsDeadlines handlingHours 48 ↔ handlingHours ≤ 24 := by
  simp [meetsDeadlines]

example : meetsDeadlines 24 48 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 24 49 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 25 48 := by unfold meetsDeadlines; decide
```

</details>

### [银川市西夏陵世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f)

索引公布日 2026-06-03，施行日 2026-07-11。

> 第十二条　西夏陵保护管理规划是西夏陵保护管理和阐释利用的依据，包含保护区域、保护对象、保护目标、保护要求、保护措施以及在展示、利用、监测、研究等方面的要求，并与国土空间规划、全国重点文物保护单位西夏陵保护规划等相衔接。
> 西夏陵保护管理规划划定的遗产区、缓冲区与全国重点文物保护单位西夏陵保护规划划定的保护范围、建设控制地带相衔接。

[第 12 条 · 西夏陵保护管理规划的用途、内容和衔接 · 查看 Lean 形式化](银川市西夏陵世界文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西夏陵保护管理规划的用途、内容和衔接。规划是保护管理和阐释利用的依据，应包含列明的保护内容以及展示、利用、监测、研究方面的要求，并与有关规划及相应区域划定衔接。 -/
inductive PlanningUse where
  | protectionManagement | interpretationUse | other

def isBasisFor : PlanningUse → Bool
  | .protectionManagement | .interpretationUse => true
  | .other => false

structure PlanContents where
  areas : Bool
  objects : Bool
  goals : Bool
  requirements : Bool
  measures : Bool
  display : Bool
  utilization : Bool
  monitoring : Bool
  research : Bool

def hasListedContents (c : PlanContents) : Bool :=
  c.areas && c.objects && c.goals && c.requirements && c.measures &&
    c.display && c.utilization && c.monitoring && c.research

def meetsListedAlignment (spatialPlan protectionPlan heritageArea bufferZone : Bool) : Bool :=
  spatialPlan && protectionPlan && heritageArea && bufferZone

theorem missing_buffer_alignment_fails (spatialPlan protectionPlan heritageArea : Bool) :
    meetsListedAlignment spatialPlan protectionPlan heritageArea false = false := by
  simp [meetsListedAlignment]

example : meetsListedAlignment true true true true = true := rfl
example : meetsListedAlignment true true false true = false := rfl
example : hasListedContents ⟨true, true, true, true, true, true, true, true, true⟩ = true := rfl
example : hasListedContents ⟨true, true, true, true, true, true, true, true, false⟩ = false := rfl
```

</details>

### [银川市贺兰山岩画保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02)

索引公布日 2012-07-06，施行日 2012-07-06。

> 第十一条　在贺兰山岩画保护范围内不得擅自进行与贺兰山岩画保护无关的建设工程或者爆破、钻探、挖掘等作业。

[第 11 条 · 贺兰山岩画保护范围内的建设工程 · 查看 Lean 形式化](银川市贺兰山岩画保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贺兰山岩画保护范围内的建设工程。保护范围内禁止擅自进行与岩画保护无关的建设工程。 -/
def constructionProhibited (inProtectedArea relatedToProtection authorized : Bool) : Bool :=
  inProtectedArea && !relatedToProtection && !authorized

theorem unrelated_unauthorized_construction_is_prohibited :
    constructionProhibited true false false = true := rfl

example : constructionProhibited true true false = false := rfl
example : constructionProhibited false false false = false := rfl
example : constructionProhibited true false true = false := rfl
```

</details>

### [银川市防空地下室建设和管理办法](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36)

索引公布日 2024-01-30，施行日 2024-01-30。

> 第一条　为了加强银川市防空地下室建设和管理，提高城市防空抗毁能力，保护国家和人民生命财产安全，根据《中华人民共和国人民防空法》和《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》等法律、法规的规定，结合本市实际，制定本办法。

[第 1 条 · 立法目的中建设和管理两项工作 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中建设和管理两项工作。加强建设、加强管理均应满足。 -/
def basementGovernanceObjectives (strengthenConstruction strengthenManagement : Bool) : Bool :=
  strengthenConstruction && strengthenManagement

theorem basementGovernanceObjectives_iff (strengthenConstruction strengthenManagement : Bool) :
    basementGovernanceObjectives strengthenConstruction strengthenManagement = true ↔ strengthenConstruction = true ∧ strengthenManagement = true := by
  simp [basementGovernanceObjectives, Bool.and_eq_true]

example : basementGovernanceObjectives true true = true := by decide
example : basementGovernanceObjectives false true = false := by decide
```

</details>

> 第二条　本办法所称防空地下室是指结合住宅、旅馆、招待所、商店、院校和办公、科研、医疗等民用建筑修建的战时可用于防空的地下室。

[第 2 条 · 结合民用建筑修建的地下室范围 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L256)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 结合民用建筑修建的地下室范围。结合条列民用建筑修建并在法定用途条件下可用于防空的地下室属本办法范围 -/
def civilDefenseBasementScope (basement attachedToListedCivilBuilding designatedCivilDefenseUse : Bool) : Bool :=
  basement && attachedToListedCivilBuilding && designatedCivilDefenseUse

theorem civilDefenseBasementScopeBoundary :
    civilDefenseBasementScope true true true = true ∧ civilDefenseBasementScope true true false = false := by decide

example : civilDefenseBasementScope true true true = true := by decide
example : civilDefenseBasementScope true true false = false := by decide
```

</details>

> 第三条　本市行政区域内防空地下室的建设和管理适用本办法。

[第 3 条 · 办法地域及事项范围 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办法地域及事项范围。本市行政区域内、防空地下室的建设或者管理均应满足。 -/
def basementAdministrativeScope (withinMunicipality constructionOrManagement : Bool) : Bool :=
  withinMunicipality && constructionOrManagement

theorem basementAdministrativeScope_iff (withinMunicipality constructionOrManagement : Bool) :
    basementAdministrativeScope withinMunicipality constructionOrManagement = true ↔ withinMunicipality = true ∧ constructionOrManagement = true := by
  simp [basementAdministrativeScope, Bool.and_eq_true]

example : basementAdministrativeScope true true = true := by decide
example : basementAdministrativeScope false true = false := by decide
```

</details>

> 第四条　银川市人民防空主管部门（以下简称市人防主管部门）按照有关法律、法规，负责本市行政区域内防空地下室建设和管理工作。

[第 4 条 · 市主管部门的建设管理职责 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市主管部门的建设管理职责。属于本市区域的防空地下室建设管理事项时，须由市人民防空主管部门负责。 -/
def municipalAdministration (withinMunicipalScope municipalDepartmentResponsible : Bool) : Bool :=
  !withinMunicipalScope || municipalDepartmentResponsible

theorem municipalAdministration_required (municipalDepartmentResponsible : Bool) :
    municipalAdministration true municipalDepartmentResponsible = true ↔ municipalDepartmentResponsible = true := by
  simp [municipalAdministration]

example : municipalAdministration true true = true := by decide
example : municipalAdministration true false = false := by decide
```

</details>

> 第五条　防空地下室建设和管理应当坚持长期准备、重点建设、平战结合的方针，贯彻与经济建设协调发展，与城市建设相结合的原则。

[第 5 条 · 与经济建设和城市建设的协调原则 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与经济建设和城市建设的协调原则。与经济建设协调发展、与城市建设相结合均应满足。 -/
def developmentCoordination (coordinatedWithEconomy integratedWithUrbanDevelopment : Bool) : Bool :=
  coordinatedWithEconomy && integratedWithUrbanDevelopment

theorem developmentCoordination_iff (coordinatedWithEconomy integratedWithUrbanDevelopment : Bool) :
    developmentCoordination coordinatedWithEconomy integratedWithUrbanDevelopment = true ↔ coordinatedWithEconomy = true ∧ integratedWithUrbanDevelopment = true := by
  simp [developmentCoordination, Bool.and_eq_true]

example : developmentCoordination true true = true := by decide
example : developmentCoordination false true = false := by decide
```

</details>

> 第七条　新建民用建筑，建设单位应当按照国家规定的标准修建防空地下室。

[第 7 条 · 新建民用建筑的建设义务 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建民用建筑的建设义务。新建民用建筑时，须由建设单位按照国家标准修建防空地下室。 -/
def newCivilBuildingDuty (newCivilBuilding compliantBasementBuilt : Bool) : Bool :=
  !newCivilBuilding || compliantBasementBuilt

theorem newCivilBuildingDuty_required (compliantBasementBuilt : Bool) :
    newCivilBuildingDuty true compliantBasementBuilt = true ↔ compliantBasementBuilt = true := by
  simp [newCivilBuildingDuty]

example : newCivilBuildingDuty true true = true := by decide
example : newCivilBuildingDuty true false = false := by decide
```

</details>

> 第八条　凡符合本办法第七条规定的防空地下室建设项目，自然资源主管部门应当纳入项目总体规划，建设单位应当将人防建设经费列入建设项目总投资。

[第 8 条 · 符合第七条项目的规划和经费手续 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合第七条项目的规划和经费手续。由自然资源主管部门纳入总体规划、由建设单位将人防建设经费列入项目总投资均应满足。 -/
def projectPlanAndBudget (includedInOverallPlan costIncludedInInvestment : Bool) : Bool :=
  includedInOverallPlan && costIncludedInInvestment

theorem projectPlanAndBudget_iff (includedInOverallPlan costIncludedInInvestment : Bool) :
    projectPlanAndBudget includedInOverallPlan costIncludedInInvestment = true ↔ includedInOverallPlan = true ∧ costIncludedInInvestment = true := by
  simp [projectPlanAndBudget, Bool.and_eq_true]

example : projectPlanAndBudget true true = true := by decide
example : projectPlanAndBudget false true = false := by decide
```

</details>

> 第九条　承担防空地下室设计任务的单位应当具有人防工程设计资质。

[第 9 条 · 承担设计任务单位的资质 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承担设计任务单位的资质。单位承担设计任务时，须具备人防工程设计资质。 -/
def designQualification (undertakesDesign holdsRequiredQualification : Bool) : Bool :=
  !undertakesDesign || holdsRequiredQualification

theorem designQualification_required (holdsRequiredQualification : Bool) :
    designQualification true holdsRequiredQualification = true ↔ holdsRequiredQualification = true := by
  simp [designQualification]

example : designQualification true true = true := by decide
example : designQualification true false = false := by decide
```

</details>

> 第十二条　建设单位需要变更防空地下室设计的，一般性技术变更，应当经原设计单位同意；任何单位和个人不得批准减少应当建设防空地下室面积或者降低防空地下室的防护标准。

[第 12 条 · 一般性设计变更的同意手续 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般性设计变更的同意手续。建设单位拟作一般性技术变更时，须取得原设计单位同意。 -/
def ordinaryDesignChange (ordinaryTechnicalChange originalDesignerAgreed : Bool) : Bool :=
  !ordinaryTechnicalChange || originalDesignerAgreed

theorem ordinaryDesignChange_required (originalDesignerAgreed : Bool) :
    ordinaryDesignChange true originalDesignerAgreed = true ↔ originalDesignerAgreed = true := by
  simp [ordinaryDesignChange]

example : ordinaryDesignChange true true = true := by decide
example : ordinaryDesignChange true false = false := by decide
```

</details>

> 第十四条　防空地下室工程竣工后，由市人防主管部门会同有关部门按照基本建设程序进行验收；未经市人防主管部门验收或者验收不合格的，防空地下室不得交付使用。

[第 14 条 · 交付使用的验收门槛 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付使用的验收门槛。交付使用时，须通过市人防主管部门验收。 -/
def deliveryAcceptance (deliveredForUse municipalAcceptancePassed : Bool) : Bool :=
  !deliveredForUse || municipalAcceptancePassed

theorem deliveryAcceptance_required (municipalAcceptancePassed : Bool) :
    deliveryAcceptance true municipalAcceptancePassed = true ↔ municipalAcceptancePassed = true := by
  simp [deliveryAcceptance]

example : deliveryAcceptance true true = true := by decide
example : deliveryAcceptance true false = false := by decide
```

</details>

> 第十六条　新建民用建筑因地质、施工等客观条件不适于修建防空地下室的，按照《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》第十二条的规定报批和缴纳防空地下室易地建设费。
> 防空地下室易地建设费应当全额纳入人防经费预算管理，统筹安排并专项用于易地建设人防工程。

[第 16 条 · 易地建设费的预算和用途 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费的预算和用途。全额纳入人防经费预算管理、统筹安排、专项用于易地建设人防工程均应满足。 -/
def relocationFeeBudget (fullyBudgeted centrallyArranged earmarkedForRelocation : Bool) : Bool :=
  fullyBudgeted && centrallyArranged && earmarkedForRelocation

theorem relocationFeeBudget_iff (fullyBudgeted centrallyArranged earmarkedForRelocation : Bool) :
    relocationFeeBudget fullyBudgeted centrallyArranged earmarkedForRelocation = true ↔ fullyBudgeted = true ∧ centrallyArranged = true ∧ earmarkedForRelocation = true := by
  simp [relocationFeeBudget, Bool.and_eq_true, and_assoc]

example : relocationFeeBudget true true true = true := by decide
example : relocationFeeBudget false true true = false := by decide
```

</details>

> 第十七条　依法应当缴纳防空地下室易地建设费的，由市人防主管部门对建筑面积和缴费金额进行审核。
> 建设单位应当在办理建设工程规划许可证之前全额缴纳防空地下室易地建设费。

[第 17 条 · 依法缴费时的审核和缴费顺序 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法缴费时的审核和缴费顺序。市人防主管部门审核建筑面积、市人防主管部门审核缴费金额、建设单位在办理规划许可前全额缴费均应满足。 -/
def relocationFeeProcedure (areaReviewed amountReviewed paidInFullBeforePlanningPermit : Bool) : Bool :=
  areaReviewed && amountReviewed && paidInFullBeforePlanningPermit

theorem relocationFeeProcedure_iff (areaReviewed amountReviewed paidInFullBeforePlanningPermit : Bool) :
    relocationFeeProcedure areaReviewed amountReviewed paidInFullBeforePlanningPermit = true ↔ areaReviewed = true ∧ amountReviewed = true ∧ paidInFullBeforePlanningPermit = true := by
  simp [relocationFeeProcedure, Bool.and_eq_true, and_assoc]

example : relocationFeeProcedure true true true = true := by decide
example : relocationFeeProcedure false true true = false := by decide
```

</details>

> 第十九条　防空地下室的维护管理应当达到下列标准：
> （一）工程结构完好；
> （二）工程内部环境整洁，无渗漏水，空气、饮水符合卫生要求；
> （三）防护密闭设备、设施性能良好，风、水、电系统工作正常；
> （四）金属、木质部件无锈蚀、损坏；
> （五）进出口道路畅通，消防设施、孔口伪装设备完好。

[第 19 条 · 维护管理的卫生标准 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L270)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理的卫生标准。地下室维护管理须保持内部环境整洁无渗漏且符合空气和饮水卫生要求 -/
def basementSanitationMaintenance (coveredBasement cleanInterior noWaterLeakage airAndDrinkingWaterHygiene : Bool) : Bool :=
  coveredBasement && cleanInterior && noWaterLeakage && airAndDrinkingWaterHygiene

theorem basementSanitationMaintenanceBoundary :
    basementSanitationMaintenance true true true true = true ∧ basementSanitationMaintenance true true true false = false := by decide

example : basementSanitationMaintenance true true true true = true := by decide
example : basementSanitationMaintenance true true true false = false := by decide
```

</details>

> 第二十条　严禁下列侵害防空地下室的行为：
> （一）在防空地下室内生产和储存易燃、易爆、剧毒、腐蚀性和放射性等危险物品；
> （二）向防空地下室排入废水、废气或者倾倒废弃物；
> （三）堵塞防空地下室的连接通道、进出口或者通风口；
> （四）改变防空地下室的主体结构；
> （五）在防空地下室安全范围内进行爆破、采石等危害防空地下室安全的行为；
> （六）其它危害防空地下室安全和降低防空效能的行为。

[第 20 条 · 第二项排放及倾倒禁令 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项排放及倾倒禁令。行为涉及该办法管理的防空地下室时，须避免向其排入废水、废气或倾倒废弃物。 -/
def noWasteDischarge (subjectToBasementRules noWasteDischarged : Bool) : Bool :=
  !subjectToBasementRules || noWasteDischarged

theorem noWasteDischarge_required (noWasteDischarged : Bool) :
    noWasteDischarge true noWasteDischarged = true ↔ noWasteDischarged = true := by
  simp [noWasteDischarge]

example : noWasteDischarge true true = true := by decide
example : noWasteDischarge true false = false := by decide
```

</details>

> 第二十一条　因城市建设或者特殊需要有下列行为的，经市人防主管部门批准，并采取相应的防范措施后方可进行：
> （一）在防空地下室安全范围内埋设管线和修建建筑物；
> （二）改造防空地下室内部非主体结构。

[第 21 条 · 实施所列行为时的程序门槛 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L199)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施所列行为时的程序门槛。获得市人防主管部门批准、采取相应防范措施均应满足。 -/
def specialWorkApproval (municipalApproval preventiveMeasuresTaken : Bool) : Bool :=
  municipalApproval && preventiveMeasuresTaken

theorem specialWorkApproval_iff (municipalApproval preventiveMeasuresTaken : Bool) :
    specialWorkApproval municipalApproval preventiveMeasuresTaken = true ↔ municipalApproval = true ∧ preventiveMeasuresTaken = true := by
  simp [specialWorkApproval, Bool.and_eq_true]

example : specialWorkApproval true true = true := by decide
example : specialWorkApproval false true = false := by decide
```

</details>

> 第二十二条　任何单位和个人不得破坏或者擅自拆除防空地下室及其附属设施，确需拆除的，应当经市人防主管部门批准，并由拆除者补建、维修或者补偿。

[第 22 条 · 确需拆除时的批准和后续责任 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需拆除时的批准和后续责任。取得市人防主管部门批准、由拆除者补建、维修或者补偿均应满足。 -/
def necessaryDemolition (municipalApproval rebuiltRepairedOrCompensated : Bool) : Bool :=
  municipalApproval && rebuiltRepairedOrCompensated

theorem necessaryDemolition_iff (municipalApproval rebuiltRepairedOrCompensated : Bool) :
    necessaryDemolition municipalApproval rebuiltRepairedOrCompensated = true ↔ municipalApproval = true ∧ rebuiltRepairedOrCompensated = true := by
  simp [necessaryDemolition, Bool.and_eq_true]

example : necessaryDemolition true true = true := by decide
example : necessaryDemolition false true = false := by decide
```

</details>

> 第二十四条　违反本办法规定的，依照《中华人民共和国人民防空法》和《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》的规定予以处罚。

[第 24 条 · 处罚所据规范 · 查看 Lean 形式化](银川市防空地下室建设和管理办法.lean#L231)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚所据规范。违反本办法规定时，须依条文援引的法律及自治区实施办法予以处罚。 -/
def penaltyReference (violationOfMeasures penaltyBasedOnCitedLaws : Bool) : Bool :=
  !violationOfMeasures || penaltyBasedOnCitedLaws

theorem penaltyReference_required (penaltyBasedOnCitedLaws : Bool) :
    penaltyReference true penaltyBasedOnCitedLaws = true ↔ penaltyBasedOnCitedLaws = true := by
  simp [penaltyReference]

example : penaltyReference true true = true := by decide
example : penaltyReference true false = false := by decide
```

</details>

### [银川市青年志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839)

施行日 2004-11-01。

> 第十九条　志愿服务的重点对象是残疾人、老年人、优抚对象和其他有特殊困难需要帮助的社会成员。

[第 19 条 · 志愿服务重点对象 · 查看 Lean 形式化](银川市青年志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务重点对象。残疾人、老年人、优抚对象以及其他有特殊困难且需要帮助的社会成员属于重点对象。 -/
def youthVolunteerServicePriority
    (disabled elderly preferentialCare specialDifficulty needsHelp : Bool) : Bool :=
  disabled || elderly || preferentialCare || (specialDifficulty && needsHelp)

theorem specialDifficultyAndNeedQualifyForPriority :
    youthVolunteerServicePriority false false false true true = true := by decide

example : youthVolunteerServicePriority false false true false false = true := by decide
example : youthVolunteerServicePriority false false false true false = false := by decide
```

</details>

> 第三十条　条例自2004年11月1日起实行。

[第 30 条 · 施行日期 · 查看 Lean 形式化](银川市青年志愿服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条例自2004年11月1日起实行。以年月日编码比较该条所载时间边界。 -/
def youthVolunteerStartReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20041101 ≤ dateYYYYMMDD)

theorem volunteerRegulationStartsOnNovemberFirst :
    youthVolunteerStartReached 20041101 = true := by decide

example : youthVolunteerStartReached 20041102 = true := by decide
example : youthVolunteerStartReached 20041031 = false := by decide
```

</details>

### [银川市预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed)

索引公布日 2009-11-26，施行日 2010-01-01。

> 第一条　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护家庭和睦和社会稳定，根据有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 条例所列保护和维护目的 · 查看 Lean 形式化](银川市预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所列保护和维护目的。预防和制止家庭暴力、保护家庭成员合法权益、维护家庭和睦、维护社会稳定均应满足。 -/
def familyProtectionObjectives (preventAndStopViolence protectLawfulRights preserveFamilyHarmony maintainSocialStability : Bool) : Bool :=
  preventAndStopViolence && protectLawfulRights && preserveFamilyHarmony && maintainSocialStability

theorem familyProtectionObjectives_iff (preventAndStopViolence protectLawfulRights preserveFamilyHarmony maintainSocialStability : Bool) :
    familyProtectionObjectives preventAndStopViolence protectLawfulRights preserveFamilyHarmony maintainSocialStability = true ↔ preventAndStopViolence = true ∧ protectLawfulRights = true ∧ preserveFamilyHarmony = true ∧ maintainSocialStability = true := by
  simp [familyProtectionObjectives, Bool.and_eq_true, and_assoc]

example : familyProtectionObjectives true true true true = true := by decide
example : familyProtectionObjectives false true true true = false := by decide
```

</details>

> 第二条　本条例所称家庭暴力，是指行为人以殴打、捆绑、残害、强行限制人身自由或者其他手段，给其家庭成员的身体、精神等方面造成一定伤害后果的行为。
> 本条例所称家庭成员，包括配偶、子女、父母、兄弟姐妹、祖父母、外祖父母、孙子女（外孙子女）、儿媳（女婿）、公婆（岳父母）等成员。

[第 2 条 · 定义中的家庭成员关系和伤害后果 · 查看 Lean 形式化](银川市预防和制止家庭暴力条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的家庭成员关系和伤害后果。属于条文所称行为、对象为家庭成员、造成身体或精神等方面的伤害后果均应满足。 -/
def domesticViolenceScope (coveredConduct familyMemberAffected bodilyOrMentalHarm : Bool) : Bool :=
  coveredConduct && familyMemberAffected && bodilyOrMentalHarm

theorem domesticViolenceScope_iff (coveredConduct familyMemberAffected bodilyOrMentalHarm : Bool) :
    domesticViolenceScope coveredConduct familyMemberAffected bodilyOrMentalHarm = true ↔ coveredConduct = true ∧ familyMemberAffected = true ∧ bodilyOrMentalHarm = true := by
  simp [domesticViolenceScope, Bool.and_eq_true, and_assoc]

example : domesticViolenceScope true true true = true := by decide
example : domesticViolenceScope false true true = false := by decide
```

</details>

> 第三条　预防和制止家庭暴力应当贯彻预防为主、综合治理的方针，实行教育和惩罚相结合的原则。

[第 3 条 · 预防治理方针及原则 · 查看 Lean 形式化](银川市预防和制止家庭暴力条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防治理方针及原则。预防为主、综合治理、教育与惩罚相结合均应满足。 -/
def preventionPrinciples (preventionPrioritized comprehensiveGovernance educationAndPunishmentCombined : Bool) : Bool :=
  preventionPrioritized && comprehensiveGovernance && educationAndPunishmentCombined

theorem preventionPrinciples_iff (preventionPrioritized comprehensiveGovernance educationAndPunishmentCombined : Bool) :
    preventionPrinciples preventionPrioritized comprehensiveGovernance educationAndPunishmentCombined = true ↔ preventionPrioritized = true ∧ comprehensiveGovernance = true ∧ educationAndPunishmentCombined = true := by
  simp [preventionPrinciples, Bool.and_eq_true, and_assoc]

example : preventionPrinciples true true true = true := by decide
example : preventionPrinciples false true true = false := by decide
```

</details>

> 第八条　市、县（区、市）民政部门应当在救助管理站附设家庭暴力庇护中心，为需要救助的家庭暴力受害人提供临时性救助。

[第 8 条 · 民政部门的站点设置和临时救助 · 查看 Lean 形式化](银川市预防和制止家庭暴力条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政部门的站点设置和临时救助。在救助管理站附设庇护中心、向有需要的受害人提供临时性救助均应满足。 -/
def temporaryShelterDuties (shelterAtAssistanceStation temporaryAssistanceProvided : Bool) : Bool :=
  shelterAtAssistanceStation && temporaryAssistanceProvided

theorem temporaryShelterDuties_iff (shelterAtAssistanceStation temporaryAssistanceProvided : Bool) :
    temporaryShelterDuties shelterAtAssistanceStation temporaryAssistanceProvided = true ↔ shelterAtAssistanceStation = true ∧ temporaryAssistanceProvided = true := by
  simp [temporaryShelterDuties, Bool.and_eq_true]

example : temporaryShelterDuties true true = true := by decide
example : temporaryShelterDuties false true = false := by decide
```

</details>

> 第十七条　处理因家庭暴力引起的纠纷和案件，应当尊重和保护当事人的隐私。

[第 17 条 · 纠纷与案件处理中的隐私 · 查看 Lean 形式化](银川市预防和制止家庭暴力条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纠纷与案件处理中的隐私。处理因家庭暴力引起的纠纷或案件时，须尊重和保护当事人隐私。 -/
def partyPrivacy (handlingRelatedDisputeOrCase privacyRespectedAndProtected : Bool) : Bool :=
  !handlingRelatedDisputeOrCase || privacyRespectedAndProtected

theorem partyPrivacy_required (privacyRespectedAndProtected : Bool) :
    partyPrivacy true privacyRespectedAndProtected = true ↔ privacyRespectedAndProtected = true := by
  simp [partyPrivacy]

example : partyPrivacy true true = true := by decide
example : partyPrivacy true false = false := by decide
```

</details>

> 第十八条　工会、共青团、妇联、老龄委、残联等社会团体组织、村（居）民委员会和当事人所在单位，对家庭暴力的投诉和保护请求不及时处理，对家庭暴力行为不及时劝阻，有关部门应当对责任人给予批评教育；造成后果的，依法追究责任。

[第 18 条 · 造成后果时的责任追究 · 查看 Lean 形式化](银川市预防和制止家庭暴力条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 造成后果时的责任追究。条文所列组织或单位出现所列未及时处理或劝阻情形并造成后果时，须依法追究责任。 -/
def responsibilityForConsequences (coveredOmissionCausedConsequences responsibilityPursuedByLaw : Bool) : Bool :=
  !coveredOmissionCausedConsequences || responsibilityPursuedByLaw

theorem responsibilityForConsequences_required (responsibilityPursuedByLaw : Bool) :
    responsibilityForConsequences true responsibilityPursuedByLaw = true ↔ responsibilityPursuedByLaw = true := by
  simp [responsibilityForConsequences]

example : responsibilityForConsequences true true = true := by decide
example : responsibilityForConsequences true false = false := by decide
```

</details>

### [银川市志愿服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc)

索引公布日 2026-09-28。

> 第二十二条　本条例自2026年12月5日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261205 day

theorem boundary : ¬ started 20261204 ∧ started 20261205 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [银川市中小学生人身伤害事故防范与处理条例](原文/银川市中小学生人身伤害事故防范与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6) | 36 | [1](银川市中小学生人身伤害事故防范与处理条例.lean#L11) · [2](银川市中小学生人身伤害事故防范与处理条例.lean#L24) · [3](银川市中小学生人身伤害事故防范与处理条例.lean#L37) · [4](银川市中小学生人身伤害事故防范与处理条例.lean#L50) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L70) · [第 7 条 · 义务](行为规范001.lean#L74) · [第 8 条 · 义务](行为规范001.lean#L78) · [9](银川市中小学生人身伤害事故防范与处理条例.lean#L63) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 周期办理](条文补录1201.lean#L26) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [13](银川市中小学生人身伤害事故防范与处理条例.lean#L76) · [第 14 条 · 规定要求核对](条文补录1401.lean#L13) · [15](银川市中小学生人身伤害事故防范与处理条例.lean#L90) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 17 条 · 立即办理](条文补录1201.lean#L39) · [18](银川市中小学生人身伤害事故防范与处理条例.lean#L104) · [第 19 条 · 签署事项核对](条文补录3001.lean#L12) · [第 20 条 · 阶段禁止](条文补录501.lean#L41) · [第 21 条 · 报告报送要求](条文补录2401.lean#L11) · [第 22 条 · 分句条件义务](条文补录601.lean#L40) · [23](银川市中小学生人身伤害事故防范与处理条例.lean#L118) · [第 24 条 · 任一情形](条文补录001.lean#L31) · [25](银川市中小学生人身伤害事故防范与处理条例.lean#L134) · [第 26 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L13) · [28](银川市中小学生人身伤害事故防范与处理条例.lean#L147) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L26) · [30](银川市中小学生人身伤害事故防范与处理条例.lean#L161) · [31](银川市中小学生人身伤害事故防范与处理条例.lean#L177) · [32](银川市中小学生人身伤害事故防范与处理条例.lean#L190) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L52) · [34](银川市中小学生人身伤害事故防范与处理条例.lean#L203) · [35](银川市中小学生人身伤害事故防范与处理条例.lean#L221) · [第 36 条 · 何时开始施行](条文补录14401.lean#L14) |
| [银川市人民防空警报通信管理条例](原文/银川市人民防空警报通信管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae) | 28 | [1](银川市人民防空警报通信管理条例.lean#L11) · [2](银川市人民防空警报通信管理条例.lean#L24) · [3](银川市人民防空警报通信管理条例.lean#L37) · [4](银川市人民防空警报通信管理条例.lean#L246) · [5](银川市人民防空警报通信管理条例.lean#L51) · [6](银川市人民防空警报通信管理条例.lean#L64) · [第 7 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L85) · [10](银川市人民防空警报通信管理条例.lean#L77) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L53) · [12](银川市人民防空警报通信管理条例.lean#L90) · [13](银川市人民防空警报通信管理条例.lean#L103) · [第 14 条 · 两项禁止](条文补录601.lean#L66) · [15](银川市人民防空警报通信管理条例.lean#L116) · [第 16 条 · 日数余量](条文补录001.lean#L67) · [17](银川市人民防空警报通信管理条例.lean#L130) · [18](银川市人民防空警报通信管理条例.lean#L260) · [19](银川市人民防空警报通信管理条例.lean#L143) · [20](银川市人民防空警报通信管理条例.lean#L156) · [第 21 条 · 配合职责核对](条文补录2801.lean#L65) · [22](银川市人民防空警报通信管理条例.lean#L170) · [23](银川市人民防空警报通信管理条例.lean#L183) · [第 24 条 · 罚款区间](数值规则.lean#L24) · [25](银川市人民防空警报通信管理条例.lean#L197) · [26](银川市人民防空警报通信管理条例.lean#L210) · [27](银川市人民防空警报通信管理条例.lean#L223) · [第 28 条 · 何时开始施行](条文补录001.lean#L80) |
| [银川市促进非公有制经济发展条例](原文/银川市促进非公有制经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L92) · [第 5 条 · 义务](行为规范001.lean#L96) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 12 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 条件许可行为](条文补录901.lean#L38) · [第 16 条 · 期限余量](数值规则.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L100) · [第 18 条 · 义务](行为规范001.lean#L104) · [19](银川市促进非公有制经济发展条例.lean#L11) · [第 20 条 · 阶段禁止](条文补录501.lean#L67) · [第 21 条 · 鼓励事项](条文补录1501.lean#L12) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L108) · [第 26 条 · 县级以上职责](条文补录701.lean#L27) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 33 条 · 阶段禁止](条文补录501.lean#L80) · [第 34 条 · 义务](行为规范001.lean#L112) · [第 35 条 · 条件权利行使](条文补录901.lean#L51) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 何时开始施行](条文补录001.lean#L93) |
| [银川市停车场规划建设和车辆停放管理条例](原文/银川市停车场规划建设和车辆停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](银川市停车场规划建设和车辆停放管理条例.lean#L11) · [第 3 条 · 并列三项任务](条文补录1101.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 并列公开核对](条文补录2301.lean#L26) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L119) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L105) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 可选办理方式](条文补录3101.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L123) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L127) · [第 22 条 · 期限余量](数值规则.lean#L55) · [第 23 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 24 条 · 禁止](行为规范001.lean#L131) · [第 25 条 · 禁止](行为规范001.lean#L135) · [第 26 条 · 义务](行为规范001.lean#L139) · [第 27 条 · 数量下限](条文补录101.lean#L53) · [第 28 条 · 分项义务](条文补录301.lean#L51) · [第 29 条 · 条件义务](条文补录401.lean#L119) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 31 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L143) · [第 34 条 · 义务](行为规范001.lean#L147) · [第 35 条 · 并列义务](条文补录401.lean#L132) · [第 36 条 · 条件义务](条文补录401.lean#L145) · [第 37 条 · 两项禁止](条文补录601.lean#L131) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 39 条 · 条件义务](条文补录401.lean#L158) · [40](银川市停车场规划建设和车辆停放管理条例.lean#L27) · [第 41 条 · 分项义务](条文补录301.lean#L74) · [第 42 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [43](银川市停车场规划建设和车辆停放管理条例.lean#L42) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L106) · [第 46 条 · 任一情形](条文补录001.lean#L122) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 48 条 · 罚款区间](条文补录001.lean#L139) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 50 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 52 条 · 何时开始施行](条文补录14201.lean#L59) |
| [银川市公共场所控制吸烟条例](原文/银川市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](银川市公共场所控制吸烟条例.lean#L11) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 4 条 · 单项禁止记录核对](条文补录14803.lean#L12) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 分项义务](条文补录301.lean#L146) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 分项义务](条文补录301.lean#L166) · [第 11 条 · 分句前提与独立行权核查](条文补录19701.lean#L28) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 13 条 · 罚款区间](数值规则.lean#L83) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 15 条 · 何时开始施行](条文补录14201.lean#L87) |
| [银川市公共安全监控报警系统管理条例](原文/银川市公共安全监控报警系统管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150) | 32 | [1](银川市公共安全监控报警系统管理条例.lean#L11) · [2](银川市公共安全监控报警系统管理条例.lean#L115) · [第 3 条 · 按分工核对各方职责与具体任务](条文补录14806.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [5](银川市公共安全监控报警系统管理条例.lean#L24) · [第 6 条 · 义务](行为规范001.lean#L161) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [8](银川市公共安全监控报警系统管理条例.lean#L37) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 10 条 · 条件义务](条文补录401.lean#L184) · [第 11 条 · 完整前件与指定办理分支](条文补录14804.lean#L11) · [12](银川市公共安全监控报警系统管理条例.lean#L63) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [第 14 条 · 两项禁止](条文补录601.lean#L157) · [第 15 条 · 会同办理](条文补录1201.lean#L104) · [第 16 条 · 期限余量](数值规则.lean#L98) · [第 17 条 · 日数余量](条文补录001.lean#L182) · [第 18 条 · 条件义务](条文补录401.lean#L197) · [第 19 条 · 数量下限](条文补录101.lean#L100) · [第 20 条 · 禁止行为](条文补录001.lean#L195) · [第 21 条 · 禁止行为](条文补录001.lean#L213) · [22](银川市公共安全监控报警系统管理条例.lean#L76) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 数量下限](条文补录101.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L165) · [第 26 条 · 罚款区间](条文补录001.lean#L229) · [第 27 条 · 罚款区间](条文补录001.lean#L247) · [第 28 条 · 罚款区间](条文补录001.lean#L260) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [31](银川市公共安全监控报警系统管理条例.lean#L89) · [第 32 条 · 何时开始施行](条文补录14401.lean#L28) |
| [银川市公共消火栓建设维护管理条例](原文/银川市公共消火栓建设维护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](银川市公共消火栓建设维护管理条例.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L172) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 标准规范核对](条文补录1401.lean#L52) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 数量下限](条文补录101.lean#L134) · [第 11 条 · 分项义务](条文补录301.lean#L186) · [第 12 条 · 分项义务](条文补录301.lean#L206) · [第 13 条 · 禁止](行为规范001.lean#L176) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 禁止行为](条文补录001.lean#L273) · [第 17 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 18 条 · 罚款区间](数值规则.lean#L112) · [第 19 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 21 条 · 何时开始施行](条文补录14201.lean#L101) |
| [银川市养犬管理条例](原文/银川市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L52) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 并列义务](条文补录401.lean#L288) · [第 7 条 · 可选行为记录](条文补录9901.lean#L12) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 9 条 · 制度运行与推行核对](条文补录14809.lean#L11) · [第 10 条 · 全部条件](条文补录001.lean#L306) · [第 11 条 · 及时办理](条文补录1201.lean#L143) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 期限余量](数值规则.lean#L142) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [17](银川市养犬管理条例.lean#L11) · [第 18 条 · 及时办理](条文补录1201.lean#L156) · [19](银川市养犬管理条例.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 21 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L209) · [23](银川市养犬管理条例.lean#L40) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 27 条 · 鼓励事项](条文补录1501.lean#L110) · [第 28 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 30 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 31 条 · 义务与禁止](条文补录601.lean#L222) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L321) · [第 35 条 · 罚款区间](条文补录001.lean#L334) · [第 36 条 · 罚款区间](条文补录001.lean#L348) · [第 37 条 · 罚款区间](条文补录001.lean#L366) · [38](银川市养犬管理条例.lean#L56) · [第 39 条 · 罚款区间](条文补录001.lean#L379) · [第 40 条 · 罚款区间](条文补录001.lean#L392) · [第 41 条 · 罚款上限](条文补录101.lean#L146) · [第 42 条 · 罚款上限](条文补录101.lean#L161) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 44 条 · 何时开始施行](条文补录001.lean#L406) |
| [银川市劳动保障监察条例](原文/银川市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89) | 37 | [1](银川市劳动保障监察条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](银川市劳动保障监察条例.lean#L24) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L198) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [13](银川市劳动保障监察条例.lean#L37) · [第 14 条 · 分项义务](条文补录301.lean#L271) · [第 15 条 · 分项义务](条文补录301.lean#L291) · [16](银川市劳动保障监察条例.lean#L50) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [18](银川市劳动保障监察条例.lean#L63) · [第 19 条 · 工作日数余量](条文补录001.lean#L419) · [第 20 条 · 日数余量](条文补录001.lean#L432) · [第 21 条 · 数量上限](条文补录101.lean#L172) · [第 22 条 · 日数余量](条文补录001.lean#L450) · [第 23 条 · 期限余量](数值规则.lean#L158) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 25 条 · 条件义务](条文补录401.lean#L301) · [第 26 条 · 罚款区间](条文补录001.lean#L463) · [第 27 条 · 任一情形](条文补录001.lean#L479) · [第 28 条 · 罚款区间](条文补录001.lean#L496) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 30 条 · 罚款区间](条文补录001.lean#L509) · [第 31 条 · 罚款区间](条文补录001.lean#L525) · [第 32 条 · 罚款区间](条文补录001.lean#L538) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [35](银川市劳动保障监察条例.lean#L76) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 37 条 · 何时开始施行](条文补录14201.lean#L129) |
| [银川市地下管线管理条例](原文/银川市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 义务](行为规范001.lean#L258) · [第 7 条 · 公示公开要求](条文补录2401.lean#L37) · [第 8 条 · 条件义务](条文补录401.lean#L366) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [10](银川市地下管线管理条例.lean#L11) · [第 11 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 13 条 · 期限余量](数值规则.lean#L212) · [第 14 条 · 日数余量](条文补录001.lean#L691) · [第 15 条 · 义务](行为规范001.lean#L262) · [第 16 条 · 前件和对应事项之事前办理](条文补录19501.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L379) · [第 18 条 · 清单义务适用](条文补录2001.lean#L41) · [第 19 条 · 立即办理](条文补录1201.lean#L208) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 21 条 · 条件义务](条文补录401.lean#L392) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 23 条 · 日数余量](条文补录001.lean#L704) · [第 24 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 25 条 · 义务](行为规范001.lean#L266) · [第 26 条 · 义务](行为规范001.lean#L270) · [第 27 条 · 义务](行为规范001.lean#L274) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 29 条 · 责令事项核对](条文补录2601.lean#L40) · [第 30 条 · 任一情形](条文补录001.lean#L720) · [第 31 条 · 罚款区间](条文补录001.lean#L736) · [第 32 条 · 罚款区间](条文补录001.lean#L749) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 34 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 35 条 · 何时开始施行](条文补录14201.lean#L171) |
| [银川市城市供热条例](原文/银川市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3) | 44 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L206) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 职责分工事项](条文补录801.lean#L191) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 义务](行为规范001.lean#L307) · [第 6 条 · 擅自行为限制](条文补录1301.lean#L286) · [第 7 条 · 标准规范核对](条文补录1401.lean#L221) · [第 8 条 · 条件义务](条文补录401.lean#L522) · [第 9 条 · 日数余量](条文补录001.lean#L974) · [第 10 条 · 条件义务](条文补录401.lean#L535) · [第 11 条 · 日数余量](条文补录001.lean#L988) · [第 12 条 · 分项义务](条文补录301.lean#L387) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 14 条 · 义务](行为规范001.lean#L311) · [第 15 条 · 义务](行为规范001.lean#L315) · [第 16 条 · 决定审批主体](条文补录2201.lean#L116) · [第 17 条 · 义务](行为规范001.lean#L319) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L323) · [第 21 条 · 分项义务](条文补录301.lean#L408) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 23 条 · 会同分工核对](条文补录4401.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L327) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 明示途径核对](条文补录2701.lean#L155) · [第 27 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 28 条 · 义务](行为规范001.lean#L331) · [第 29 条 · 义务](行为规范001.lean#L335) · [第 30 条 · 办理管理主体](条文补录2201.lean#L129) · [第 31 条 · 义务](行为规范001.lean#L339) · [第 32 条 · 条件义务](条文补录401.lean#L548) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 34 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L28) · [第 35 条 · 责令事项核对](条文补录2601.lean#L68) · [第 36 条 · 罚款区间](条文补录001.lean#L1001) · [第 37 条 · 罚款区间](条文补录001.lean#L1014) · [第 38 条 · 罚款区间](条文补录001.lean#L1027) · [第 39 条 · 罚款区间](数值规则.lean#L252) · [40](银川市城市供热条例.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L1040) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [44](银川市城市供热条例.lean#L23) |
| [银川市学生校外就餐休息场所卫生管理条例](原文/银川市学生校外就餐休息场所卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512) | 18 | [1](银川市学生校外就餐休息场所卫生管理条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 5 条 · 机构身份与职责记录](条文补录14810.lean#L10) · [第 6 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [7](银川市学生校外就餐休息场所卫生管理条例.lean#L26) · [第 8 条 · 登记备案要求](条文补录2401.lean#L76) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [10](银川市学生校外就餐休息场所卫生管理条例.lean#L41) · [11](银川市学生校外就餐休息场所卫生管理条例.lean#L61) · [12](银川市学生校外就餐休息场所卫生管理条例.lean#L76) · [第 13 条 · 制定文件](条文补录1601.lean#L142) · [14](银川市学生校外就餐休息场所卫生管理条例.lean#L98) · [第 15 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 16 条 · 条件许可行为](条文补录901.lean#L12) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 18 条 · 何时开始施行](条文补录14201.lean#L241) |
| [银川市市政设施管理条例](原文/银川市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 7 条 · 经准许或通过后的事项时序](条文补录15001.lean#L12) · [8](银川市市政设施管理条例.lean#L11) · [第 9 条 · 可选办理方式](条文补录3101.lean#L82) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 12 条 · 指定事件之后的办理记录](条文补录14808.lean#L10) · [第 13 条 · 义务](行为规范001.lean#L402) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [15](银川市市政设施管理条例.lean#L27) · [第 16 条 · 条件禁止](条文补录401.lean#L600) · [第 17 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L568) · [第 19 条 · 决定审批主体](条文补录2201.lean#L181) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L245) · [第 21 条 · 义务](行为规范001.lean#L406) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 24 条 · 完整前件与应办分支](条文补录13201.lean#L45) · [25](银川市市政设施管理条例.lean#L41) · [第 26 条 · 加强工作](条文补录1701.lean#L155) · [第 27 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 28 条 · 符合要求核对](条文补录3801.lean#L54) · [第 29 条 · 分项义务](条文补录301.lean#L591) · [第 30 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 31 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 34 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 37 条 · 义务](行为规范001.lean#L410) · [第 38 条 · 办理管理主体](条文补录2201.lean#L194) · [第 39 条 · 加强工作](条文补录1701.lean#L168) · [第 40 条 · 及时办理](条文补录1201.lean#L273) · [第 41 条 · 条件义务](条文补录401.lean#L613) · [第 42 条 · 数量下限](条文补录101.lean#L234) · [第 43 条 · 适用语境与履行义务](条文补录14812.lean#L11) · [第 44 条 · 并列行为核对](条文补录2301.lean#L82) · [第 45 条 · 法律法规转致](条文补录1001.lean#L299) · [第 46 条 · 罚款区间](条文补录001.lean#L1357) · [第 47 条 · 罚款区间](数值规则.lean#L304) · [第 48 条 · 罚款区间](条文补录001.lean#L1371) · [第 49 条 · 罚款区间](条文补录001.lean#L1384) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 51 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 52 条 · 何时开始施行](条文补录001.lean#L1399) |
| [银川市建筑垃圾管理条例](原文/银川市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L609) · [第 3 条 · 职责分工事项](条文补录801.lean#L266) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L169) · [第 5 条 · 并列原则核对](条文补录1401.lean#L260) · [第 6 条 · 义务](行为规范001.lean#L417) · [第 7 条 · 条件义务](条文补录401.lean#L626) · [第 8 条 · 禁止](行为规范001.lean#L421) · [第 9 条 · 义务](行为规范001.lean#L425) · [第 10 条 · 工作日数余量](条文补录001.lean#L1412) · [第 11 条 · 义务](行为规范001.lean#L429) · [第 12 条 · 条件义务](条文补录401.lean#L639) · [第 13 条 · 义务](行为规范001.lean#L433) · [第 14 条 · 分项义务](条文补录301.lean#L626) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 17 条 · 层级履行核对](条文补录4701.lean#L103) · [第 18 条 · 列举禁令的行为命中](条文补录12801.lean#L80) · [第 19 条 · 义务](行为规范001.lean#L437) · [第 20 条 · 分项义务](条文补录301.lean#L646) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [22](银川市建筑垃圾管理条例.lean#L11) · [第 23 条 · 条件义务](条文补录401.lean#L652) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 25 条 · 制定文件](条文补录1601.lean#L155) · [第 26 条 · 鼓励事项](条文补录1501.lean#L194) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 28 条 · 法律法规转致](条文补录1001.lean#L312) · [第 29 条 · 任一情形](条文补录001.lean#L1430) · [第 30 条 · 罚款区间](数值规则.lean#L318) · [第 31 条 · 罚款区间](条文补录001.lean#L1446) · [第 32 条 · 任一情形](条文补录001.lean#L1459) · [第 33 条 · 罚款区间](条文补录001.lean#L1477) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 35 条 · 何时开始施行](条文补录14201.lean#L255) |
| [银川市户外广告设施设置管理条例](原文/银川市户外广告设施设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 6 条 · 数量下限](条文补录101.lean#L245) · [第 7 条 · 规定要求核对](条文补录1401.lean#L273) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L223) · [第 9 条 · 制度运行与推行核对](条文补录14809.lean#L41) · [第 10 条 · 分项义务](条文补录301.lean#L702) · [第 11 条 · 期限余量](数值规则.lean#L344) · [第 12 条 · 日数余量](条文补录001.lean#L1554) · [第 13 条 · 分句条件义务](条文补录601.lean#L417) · [第 14 条 · 规定要求核对](条文补录1401.lean#L286) · [第 15 条 · 数量上限](条文补录101.lean#L257) · [第 16 条 · 条件义务](条文补录401.lean#L704) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 18 条 · 禁止](行为规范001.lean#L466) · [第 19 条 · 任一情形](条文补录001.lean#L1573) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 23 条 · 日数余量](条文补录001.lean#L1594) · [第 24 条 · 数量下限](条文补录101.lean#L269) · [第 25 条 · 及时办理](条文补录1201.lean#L299) · [第 26 条 · 及时办理](条文补录1201.lean#L312) · [第 27 条 · 数量上限](条文补录101.lean#L282) · [第 28 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [29](银川市户外广告设施设置管理条例.lean#L11) · [第 30 条 · 公示公开要求](条文补录2401.lean#L89) · [第 31 条 · 日数余量](条文补录001.lean#L1608) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 33 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L62) · [第 34 条 · 日数余量](条文补录001.lean#L1623) · [第 35 条 · 及时办理](条文补录1201.lean#L325) · [第 36 条 · 罚款区间](条文补录001.lean#L1637) · [第 37 条 · 罚款区间](条文补录001.lean#L1653) · [第 38 条 · 罚款区间](条文补录001.lean#L1669) · [第 39 条 · 罚款区间](条文补录001.lean#L1682) · [第 40 条 · 罚款区间](条文补录001.lean#L1695) · [第 41 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 43 条 · 何时开始施行](条文补录14201.lean#L283) |
| [银川市文明行为促进条例](原文/银川市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L766) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 11 条 · 并列三项任务](条文补录1101.lean#L182) · [第 12 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 16 条 · 条件义务](条文补录401.lean#L730) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L181) · [18](银川市文明行为促进条例.lean#L11) · [第 19 条 · 并列两项任务](条文补录1101.lean#L195) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 22 条 · 分项义务](条文补录301.lean#L783) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 26 条 · 登记备案要求](条文补录2401.lean#L102) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 28 条 · 制定文件](条文补录1601.lean#L233) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L299) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 35 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L79) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 37 条 · 何时开始施行](条文补录14201.lean#L325) |
| [银川市旅游促进条例](原文/银川市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L804) · [第 3 条 · 直接负责事项](条文补录801.lean#L326) · [第 4 条 · 规划方案核对](条文补录1401.lean#L299) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 6 条 · 会同办理](条文补录1201.lean#L351) · [第 7 条 · 规定要求核对](条文补录1401.lean#L312) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 并列两项任务](条文补录1101.lean#L208) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L511) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L112) · [第 13 条 · 两项措施逐项核对](条文补录10401.lean#L126) · [第 14 条 · 义务](行为规范001.lean#L515) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 16 条 · 义务](行为规范001.lean#L519) · [第 17 条 · 并列三项任务](条文补录1101.lean#L221) · [第 18 条 · 义务](行为规范001.lean#L523) · [第 19 条 · 并列三项任务](条文补录1101.lean#L234) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L207) · [23](银川市旅游促进条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L527) · [第 25 条 · 并列行为核对](条文补录2301.lean#L124) · [第 26 条 · 及时办理](条文补录1201.lean#L364) · [第 27 条 · 罚款区间](数值规则.lean#L383) · [第 28 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L47) · [第 29 条 · 何时开始施行](条文补录14201.lean#L339) |
| [银川市机动车排气污染防治条例](原文/银川市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 义务](行为规范001.lean#L549) · [6](银川市机动车排气污染防治条例.lean#L11) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L468) · [10](银川市机动车排气污染防治条例.lean#L30) · [第 11 条 · 条件禁止](条文补录401.lean#L756) · [第 12 条 · 社会公开](条文补录1201.lean#L390) · [第 13 条 · 阶段义务](条文补录501.lean#L249) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 15 条 · 主体许可行为](条文补录901.lean#L155) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 17 条 · 责令事项核对](条文补录2601.lean#L124) · [第 18 条 · 罚款区间](数值规则.lean#L410) · [第 19 条 · 罚款区间](条文补录001.lean#L1896) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 21 条 · 何时开始施行](条文补录14201.lean#L367) |
| [银川市物业管理条例](原文/银川市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 机构身份与可选事项记录](条文补录13401.lean#L46) · [第 6 条 · 并列两项任务](条文补录1101.lean#L351) · [第 7 条 · 并列行为核对](条文补录2301.lean#L180) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 9 条 · 义务](行为规范001.lean#L619) · [第 10 条 · 日数余量](条文补录001.lean#L2204) · [11](银川市物业管理条例.lean#L11) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 13 条 · 办理管理主体](条文补录2201.lean#L246) · [14](银川市物业管理条例.lean#L37) · [第 15 条 · 阶段义务](条文补录501.lean#L314) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 17 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 20 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 21 条 · 期限余量](数值规则.lean#L492) · [第 22 条 · 日数余量](条文补录001.lean#L2218) · [第 23 条 · 阶段义务](条文补录501.lean#L327) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 25 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 26 条 · 组织职责核对](条文补录2801.lean#L208) · [第 27 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 28 条 · 日数余量](条文补录001.lean#L2240) · [第 29 条 · 日数余量](条文补录001.lean#L2259) · [第 30 条 · 任一情形](条文补录001.lean#L2273) · [第 31 条 · 任一情形](条文补录001.lean#L2291) · [第 32 条 · 日数余量](条文补录001.lean#L2314) · [第 33 条 · 分句条件义务](条文补录601.lean#L573) · [第 34 条 · 按项核对明列职责](条文补录9301.lean#L199) · [第 35 条 · 义务与禁止](条文补录601.lean#L586) · [第 36 条 · 主语或事项与履行记录](条文补录14807.lean#L12) · [第 37 条 · 禁止](行为规范001.lean#L623) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 39 条 · 并列两项任务](条文补录1101.lean#L364) · [第 40 条 · 义务](行为规范001.lean#L627) · [第 41 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 42 条 · 日数余量](条文补录001.lean#L2329) · [第 43 条 · 主体许可行为](条文补录901.lean#L168) · [第 44 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L30) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 46 条 · 义务](行为规范001.lean#L631) · [第 47 条 · 义务](行为规范001.lean#L635) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 49 条 · 义务](行为规范001.lean#L639) · [50](银川市物业管理条例.lean#L58) · [第 51 条 · 义务](行为规范001.lean#L643) · [第 52 条 · 提前量](条文补录101.lean#L316) · [第 53 条 · 分句条件义务](条文补录601.lean#L599) · [第 54 条 · 义务](行为规范001.lean#L647) · [第 55 条 · 分句条件义务](条文补录601.lean#L612) · [第 56 条 · 分句条件义务](条文补录601.lean#L625) · [第 57 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 58 条 · 分项禁止](条文补录301.lean#L893) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 60 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 61 条 · 及时办理](条文补录1201.lean#L455) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 63 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 64 条 · 数量上限](条文补录101.lean#L330) · [第 65 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 66 条 · 逐年办理](条文补录1201.lean#L468) · [第 67 条 · 分句条件义务](条文补录601.lean#L651) · [第 68 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 69 条 · 任一情形](条文补录001.lean#L2343) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 71 条 · 罚款区间](条文补录001.lean#L2367) · [第 72 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 74 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 75 条 · 义务](行为规范001.lean#L651) · [第 76 条 · 何时开始施行](条文补录14201.lean#L423) |
| [银川市电梯使用安全条例](原文/银川市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 并列三项任务](条文补录1101.lean#L416) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 并列两项任务](条文补录1101.lean#L429) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 10 条 · 义务](行为规范001.lean#L705) · [第 11 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 12 条 · 义务](行为规范001.lean#L709) · [第 13 条 · 数量下限](条文补录101.lean#L362) · [第 14 条 · 分项义务](条文补录301.lean#L984) · [第 15 条 · 主体许可行为](条文补录901.lean#L181) · [第 16 条 · 禁止行为](条文补录001.lean#L2423) · [第 17 条 · 日数余量](条文补录001.lean#L2442) · [第 18 条 · 义务](行为规范001.lean#L713) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 20 条 · 义务](行为规范001.lean#L717) · [第 21 条 · 分句条件义务](条文补录601.lean#L690) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 23 条 · 加强工作](条文补录1701.lean#L194) · [24](银川市电梯使用安全条例.lean#L15) · [第 25 条 · 列举情形之一](条文补录301.lean#L1003) · [第 26 条 · 工作日数余量](条文补录001.lean#L2457) · [第 27 条 · 工作日数余量](条文补录001.lean#L2471) · [第 28 条 · 并列三项任务](条文补录1101.lean#L442) · [第 29 条 · 立即办理](条文补录1201.lean#L507) · [第 30 条 · 立即办理](条文补录1201.lean#L520) · [第 31 条 · 义务](行为规范001.lean#L721) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L317) · [第 33 条 · 罚款区间](条文补录001.lean#L2485) · [第 34 条 · 罚款区间](条文补录001.lean#L2506) · [第 35 条 · 罚款区间](条文补录001.lean#L2519) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 38 条 · 何时开始施行](条文补录001.lean#L2532) |
| [银川市西夏陵世界文化遗产保护条例](原文/银川市西夏陵世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范001.lean#L735) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 6 条 · 义务](行为规范001.lean#L739) · [第 7 条 · 义务](行为规范001.lean#L743) · [第 8 条 · 义务](行为规范001.lean#L747) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [12](银川市西夏陵世界文化遗产保护条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L751) · [第 14 条 · 禁止行为](条文补录001.lean#L2565) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 16 条 · 分句条件义务](条文补录601.lean#L703) · [第 17 条 · 通知告知要求](条文补录2401.lean#L115) · [第 18 条 · 日数余量](条文补录001.lean#L2588) · [第 19 条 · 义务](行为规范001.lean#L755) · [第 20 条 · 并列行为核对](条文补录2301.lean#L208) · [第 21 条 · 可选行为记录](条文补录9901.lean#L31) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 25 条 · 义务](行为规范001.lean#L759) · [第 26 条 · 义务](行为规范001.lean#L763) · [第 27 条 · 条件义务](条文补录401.lean#L951) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 29 条 · 并列两项任务](条文补录1101.lean#L455) · [第 30 条 · 法律法规转致](条文补录1001.lean#L572) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 32 条 · 罚款上限](条文补录101.lean#L391) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 34 条 · 罚款区间](条文补录001.lean#L2602) · [第 35 条 · 罚款上限](条文补录101.lean#L402) · [第 36 条 · 罚款区间](数值规则.lean#L519) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 38 条 · 何时开始施行](条文补录14201.lean#L465) |
| [银川市贺兰山岩画保护条例](原文/银川市贺兰山岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 3 条 · 职责分工事项](条文补录801.lean#L491) · [第 4 条 · 义务](行为规范001.lean#L770) · [第 5 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L774) · [第 8 条 · 义务](行为规范001.lean#L778) · [第 9 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L232) · [第 10 条 · 禁止行为](条文补录002.lean#L14) · [11](银川市贺兰山岩画保护条例.lean#L11) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L348) · [第 13 条 · 立即办理](条文补录1201.lean#L533) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 15 条 · 条件义务](条文补录401.lean#L964) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L83) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L335) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L353) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 21 条 · 责令事项核对](条文补录2601.lean#L166) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 24 条 · 赔偿和致损归属核对](条文补录13701.lean#L371) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L113) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 29 条 · 何时开始施行](条文补录14201.lean#L479) |
| [银川市防空地下室建设和管理办法](原文/银川市防空地下室建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36) | 27 | [1](银川市防空地下室建设和管理办法.lean#L11) · [2](银川市防空地下室建设和管理办法.lean#L256) · [3](银川市防空地下室建设和管理办法.lean#L26) · [4](银川市防空地下室建设和管理办法.lean#L41) · [5](银川市防空地下室建设和管理办法.lean#L56) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [7](银川市防空地下室建设和管理办法.lean#L71) · [8](银川市防空地下室建设和管理办法.lean#L86) · [9](银川市防空地下室建设和管理办法.lean#L101) · [第 10 条 · 并列行为核对](条文补录2301.lean#L222) · [第 11 条 · 分句条件禁止](条文补录601.lean#L729) · [12](银川市防空地下室建设和管理办法.lean#L116) · [第 13 条 · 标准规范核对](条文补录1401.lean#L403) · [14](银川市防空地下室建设和管理办法.lean#L131) · [第 15 条 · 期限余量](数值规则.lean#L532) · [16](银川市防空地下室建设和管理办法.lean#L146) · [17](银川市防空地下室建设和管理办法.lean#L162) · [第 18 条 · 义务](行为规范001.lean#L785) · [19](银川市防空地下室建设和管理办法.lean#L270) · [20](银川市防空地下室建设和管理办法.lean#L178) · [21](银川市防空地下室建设和管理办法.lean#L199) · [22](银川市防空地下室建设和管理办法.lean#L216) · [第 23 条 · 条件义务](条文补录401.lean#L977) · [24](银川市防空地下室建设和管理办法.lean#L231) · [第 25 条 · 条件许可行为](条文补录901.lean#L194) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 27 条 · 何时开始施行](条文补录14201.lean#L493) |
| [银川市青年志愿服务条例](原文/银川市青年志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L1022) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 5 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 6 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 7 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 9 条 · 义务](行为规范001.lean#L26) · [第 10 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 11 条 · 办理程度核对](条文补录2501.lean#L221) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 15 条 · 年满周岁](条文补录101.lean#L427) · [第 16 条 · 按项核对权利行使](条文补录9301.lean#L233) · [第 17 条 · 数量下限](条文补录101.lean#L441) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [19](银川市青年志愿服务条例.lean#L11) · [第 20 条 · 可选办理方式](条文补录3101.lean#L152) · [第 21 条 · 义务](行为规范001.lean#L30) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 23 条 · 普遍禁止](条文补录701.lean#L170) · [第 24 条 · 义务](行为规范001.lean#L34) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 26 条 · 义务](行为规范001.lean#L38) · [第 27 条 · 条件许可行为](条文补录901.lean#L207) · [第 28 条 · 司法机关追究分支](条文补录1001.lean#L663) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L389) · [30](银川市青年志愿服务条例.lean#L26) |
| [银川市预防和制止家庭暴力条例](原文/银川市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed) | 20 | [1](银川市预防和制止家庭暴力条例.lean#L11) · [2](银川市预防和制止家庭暴力条例.lean#L26) · [3](银川市预防和制止家庭暴力条例.lean#L42) · [第 4 条 · 义务](行为规范001.lean#L45) · [第 5 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L1038) · [第 7 条 · 分项义务](条文补录301.lean#L1056) · [8](银川市预防和制止家庭暴力条例.lean#L57) · [第 9 条 · 分项义务](条文补录301.lean#L1074) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 11 条 · 督促职责核对](条文补录2801.lean#L260) · [第 12 条 · 阶段义务](条文补录501.lean#L353) · [第 13 条 · 义务与禁止](条文补录601.lean#L755) · [第 14 条 · 及时办理](条文补录1201.lean#L559) · [第 15 条 · 义务](行为规范001.lean#L49) · [第 16 条 · 加强工作](条文补录1701.lean#L220) · [17](银川市预防和制止家庭暴力条例.lean#L72) · [18](银川市预防和制止家庭暴力条例.lean#L87) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 20 条 · 何时开始施行](条文补录14401.lean#L42) |
| [银川市中小学校幼儿园用地规划和保护条例](原文/银川市中小学校幼儿园用地规划和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 阶段义务](条文补录501.lean#L15) · [第 6 条 · 阶段义务](条文补录501.lean#L28) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L31) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 禁止](行为规范001.lean#L63) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 前置时点下的禁令记录](条文补录12301.lean#L13) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 22 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 任一情形](条文补录001.lean#L14) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 27 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 28 条 · 何时开始施行](条文补录14201.lean#L14) |
| [银川市人民代表大会及其常务委员会立法程序规定](原文/银川市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 4 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 8 条 · 派员职责核对](条文补录2801.lean#L13) · [第 9 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 10 条 · 过半数](条文补录101.lean#L13) · [第 11 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 16 条 · 过半数](条文补录101.lean#L26) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 听取职责核对](条文补录2801.lean#L26) · [第 19 条 · 派员职责核对](条文补录2801.lean#L39) · [第 20 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 21 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 22 条 · 公告发布主体](条文补录2201.lean#L25) · [第 23 条 · 择一事由的触发](条文补录12801.lean#L12) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 26 条 · 过半数](条文补录101.lean#L40) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 28 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 主体许可行为](条文补录901.lean#L25) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 32 条 · 并列行为核对](条文补录2301.lean#L12) · [第 33 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 34 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 35 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 36 条 · 办理程度核对](条文补录2501.lean#L26) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 38 条 · 明确事项核对](条文补录3001.lean#L25) · [第 39 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 40 条 · 何时开始施行](条文补录14201.lean#L28) |
| [银川市人民代表大会常务委员会讨论决定重大事项条例](原文/银川市人民代表大会常务委员会讨论决定重大事项条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录14802.lean#L11) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 6 条 · 可选办理方式](条文补录3101.lean#L26) · [第 7 条 · 清单义务适用](条文补录2001.lean#L13) · [第 8 条 · 决定审批主体](条文补录2201.lean#L38) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 期限余量](数值规则.lean#L11) · [第 11 条 · 组织职责核对](条文补录2801.lean#L52) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L65) · [第 14 条 · 日数余量](条文补录001.lean#L53) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 18 条 · 何时开始施行](条文补录14201.lean#L45) |
| [银川市全民义务植树条例](原文/银川市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 13 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 17 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L45) · [第 18 条 · 条件许可行为](条文补录901.lean#L64) · [第 19 条 · 条件许可行为](条文补录901.lean#L77) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 21 条 · 何时开始施行](条文补录14201.lean#L73) |
| [银川市全民健身条例](原文/银川市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 并列三项任务](条文补录1101.lean#L39) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 11 条 · 周期办理](条文补录1201.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L154) · [第 13 条 · 数量下限](条文补录101.lean#L73) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 鼓励事项](条文补录1501.lean#L68) · [第 16 条 · 禁止行为](条文补录001.lean#L152) · [第 17 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 18 条 · 普遍禁止](条文补录701.lean#L53) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 两项禁止](条文补录601.lean#L144) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 24 条 · 分项义务](条文补录301.lean#L124) · [第 25 条 · 期限余量](数值规则.lean#L70) · [第 26 条 · 提前量](条文补录101.lean#L87) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 主体许可行为](条文补录901.lean#L90) · [第 29 条 · 并列义务](条文补录401.lean#L171) · [第 30 条 · 加强工作](条文补录1701.lean#L25) · [第 31 条 · 层级履行核对](条文补录4701.lean#L28) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 周期办理](条文补录1201.lean#L91) · [第 36 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 37 条 · 条件许可行为](条文补录901.lean#L103) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 41 条 · 组织活动](条文补录1701.lean#L38) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L78) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 45 条 · 限期指令核对](条文补录2601.lean#L26) · [第 46 条 · 处分对象及认定核对](条文补录14805.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L169) |
| [银川市公园管理条例](原文/银川市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 义务](行为规范001.lean#L183) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 8 条 · 协调关系核对](条文补录2701.lean#L51) · [第 9 条 · 鼓励事项](条文补录1501.lean#L96) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 分句条件义务](条文补录601.lean#L170) · [第 12 条 · 全部条件](条文补录001.lean#L290) · [第 13 条 · 规划方案核对](条文补录1401.lean#L65) · [第 14 条 · 义务与禁止](条文补录601.lean#L183) · [第 15 条 · 条件禁止](条文补录401.lean#L249) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 20 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 21 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 22 条 · 清单义务适用](条文补录2001.lean#L27) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 24 条 · 分项义务](条文补录301.lean#L225) · [第 25 条 · 及时办理](条文补录1201.lean#L117) · [第 26 条 · 周期办理](条文补录1201.lean#L130) · [第 27 条 · 分句条件义务](条文补录601.lean#L196) · [第 28 条 · 未经批准等前提的核验](条文补录29201.lean#L8) · [第 29 条 · 规定要求核对](条文补录1401.lean#L78) · [第 30 条 · 分项禁止](条文补录301.lean#L244) · [第 31 条 · 义务](行为规范001.lean#L191) · [第 32 条 · 条件义务](条文补录401.lean#L275) · [第 33 条 · 责任转致核对](条文补录3301.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L129) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 36 条 · 何时开始施行](条文补录14201.lean#L115) |
| [银川市历史文化名城保护条例](原文/银川市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 层级职责核对](条文补录4701.lean#L58) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 按项核对列明范围](条文补录9301.lean#L63) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L205) · [第 12 条 · 分项义务](条文补录301.lean#L309) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 14 条 · 数量下限](条文补录101.lean#L184) · [第 15 条 · 期限余量](数值规则.lean#L171) · [第 16 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 19 条 · 办理管理主体](条文补录2201.lean#L51) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 21 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 普遍禁止](条文补录701.lean#L66) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 24 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 25 条 · 主体许可行为](条文补录901.lean#L116) · [第 26 条 · 普遍禁止](条文补录701.lean#L79) · [第 27 条 · 规定要求核对](条文补录1401.lean#L104) · [第 28 条 · 明示途径核对](条文补录2701.lean#L77) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 适应关系核对](条文补录2701.lean#L90) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 33 条 · 法律法规转致](条文补录1001.lean#L169) · [第 34 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L553) |
| [银川市古树名木保护管理条例](原文/银川市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L330) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 5 条 · 公告发布主体](条文补录2201.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 条件义务](条文补录401.lean#L327) · [第 9 条 · 逐年办理](条文补录1201.lean#L169) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 11 条 · 禁止](行为规范001.lean#L216) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 义务](行为规范001.lean#L220) · [第 16 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 17 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 20 条 · 罚款区间](数值规则.lean#L184) · [第 21 条 · 罚款区间](条文补录001.lean#L566) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 24 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 26 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 27 条 · 何时开始施行](条文补录14201.lean#L143) |
| [银川市噪声污染防治条例](原文/银川市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 6 条 · 义务](行为规范001.lean#L227) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 公示公开要求](条文补录2401.lean#L24) · [第 10 条 · 义务](行为规范001.lean#L231) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 15 条 · 如实提供](条文补录1201.lean#L182) · [第 16 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 17 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 20 条 · 明示途径核对](条文补录2701.lean#L103) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 22 条 · 义务](行为规范001.lean#L235) · [第 23 条 · 义务](行为规范001.lean#L239) · [第 24 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 25 条 · 义务](行为规范001.lean#L243) · [第 26 条 · 条件义务](条文补录401.lean#L353) · [第 27 条 · 期限余量](数值规则.lean#L197) · [第 28 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 29 条 · 分句条件义务](条文补录601.lean#L235) · [第 30 条 · 分句条件义务](条文补录601.lean#L248) · [第 31 条 · 规定要求核对](条文补录1401.lean#L117) · [第 32 条 · 加强工作](条文补录1701.lean#L64) · [第 33 条 · 义务](行为规范001.lean#L247) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 35 条 · 明示途径核对](条文补录2701.lean#L116) · [第 36 条 · 明示途径核对](条文补录2701.lean#L129) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 38 条 · 规定要求核对](条文补录1401.lean#L130) · [第 39 条 · 义务](行为规范001.lean#L251) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 41 条 · 办理管理主体](条文补录2201.lean#L77) · [第 42 条 · 及时办理](条文补录1201.lean#L195) · [第 43 条 · 明示途径核对](条文补录2701.lean#L142) · [第 44 条 · 任一情形](条文补录001.lean#L582) · [第 45 条 · 任一情形](条文补录001.lean#L601) · [第 46 条 · 罚款区间](条文补录001.lean#L621) · [第 47 条 · 罚款区间](条文补录001.lean#L634) · [第 48 条 · 罚款区间](条文补录001.lean#L649) · [第 49 条 · 罚款区间](条文补录001.lean#L665) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 51 条 · 罚款区间](条文补录001.lean#L678) · [第 52 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 53 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 55 条 · 何时开始施行](条文补录14201.lean#L157) |
| [银川市城乡规划条例](原文/银川市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 规定要求核对](条文补录1401.lean#L143) · [第 4 条 · 规划方案核对](条文补录1401.lean#L156) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L281) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 9 条 · 规划方案核对](条文补录1401.lean#L169) · [第 10 条 · 组织实施主体](条文补录2201.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L285) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L289) · [第 14 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 15 条 · 列举情形之一](条文补录301.lean#L346) · [第 16 条 · 数量下限](条文补录101.lean#L195) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 18 条 · 期限余量](数值规则.lean#L225) · [第 19 条 · 日数余量](条文补录001.lean#L762) · [第 20 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 21 条 · 日数余量](条文补录001.lean#L776) · [第 22 条 · 任一情形](条文补录001.lean#L790) · [第 23 条 · 条件义务](条文补录401.lean#L405) · [第 24 条 · 必经手续要求](条文补录3501.lean#L13) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 27 条 · 日数余量](条文补录001.lean#L806) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 30 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 31 条 · 阶段义务](条文补录501.lean#L93) · [第 32 条 · 条件义务](条文补录401.lean#L418) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 34 条 · 条件义务](条文补录401.lean#L431) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 36 条 · 阶段义务](条文补录501.lean#L106) · [第 37 条 · 日数余量](条文补录001.lean#L825) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 39 条 · 逐项可选行为核对](条文补录7901.lean#L12) · [第 40 条 · 阶段义务](条文补录501.lean#L119) · [第 41 条 · 任一情形](条文补录001.lean#L840) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 43 条 · 责令事项核对](条文补录2601.lean#L54) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 45 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 46 条 · 罚款区间](条文补录001.lean#L859) · [第 47 条 · 任一情形](条文补录001.lean#L872) · [第 48 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 49 条 · 何时开始施行](条文补录14201.lean#L185) |
| [银川市城市供水节水条例](原文/银川市城市供水节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 11 条 · 标准规范核对](条文补录1401.lean#L182) · [第 12 条 · 条件禁止](条文补录401.lean#L444) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 14 条 · 条件义务](条文补录401.lean#L457) · [第 15 条 · 制定编制主体](条文补录2201.lean#L103) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 17 条 · 提前量](条文补录101.lean#L207) · [第 18 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 19 条 · 阶段义务](条文补录501.lean#L132) · [第 20 条 · 条件义务](条文补录401.lean#L470) · [第 21 条 · 周期办理](条文补录1201.lean#L221) · [第 22 条 · 并列义务](条文补录401.lean#L483) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L91) · [第 27 条 · 分项义务](条文补录301.lean#L366) · [第 28 条 · 禁止行为](条文补录001.lean#L888) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 30 条 · 阶段义务](条文补录501.lean#L145) · [第 31 条 · 条件义务](条文补录401.lean#L496) · [第 32 条 · 加强工作](条文补录1701.lean#L77) · [第 33 条 · 擅自行为限制](条文补录1301.lean#L260) · [第 34 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 36 条 · 任一情形](条文补录001.lean#L904) · [第 37 条 · 期限余量](数值规则.lean#L239) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 39 条 · 分句条件义务](条文补录601.lean#L274) · [第 40 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 41 条 · 义务](行为规范001.lean#L296) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 44 条 · 义务](行为规范001.lean#L300) · [第 45 条 · 条件义务](条文补录401.lean#L509) · [第 46 条 · 标准规范核对](条文补录1401.lean#L195) · [第 47 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 51 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 52 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 53 条 · 罚款区间](条文补录001.lean#L922) · [第 54 条 · 罚款区间](条文补录001.lean#L935) · [第 55 条 · 罚款区间](条文补录001.lean#L948) · [第 56 条 · 罚款区间](条文补录001.lean#L961) · [第 57 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 58 条 · 何时开始施行](条文补录14201.lean#L199) |
| [银川市城市客运出租汽车管理条例](原文/银川市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 4 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 清单义务适用](条文补录2001.lean#L55) · [第 7 条 · 全部条件](条文补录001.lean#L1053) · [第 8 条 · 期限余量](数值规则.lean#L265) · [第 9 条 · 提前量](条文补录101.lean#L223) · [第 10 条 · 分项义务](条文补录301.lean#L428) · [第 11 条 · 分项义务](条文补录301.lean#L449) · [第 12 条 · 分项义务](条文补录301.lean#L470) · [第 13 条 · 及时办理](条文补录1201.lean#L234) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 18 条 · 义务与禁止](条文补录601.lean#L287) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 21 条 · 日数余量](条文补录001.lean#L1072) · [第 22 条 · 条件义务](条文补录401.lean#L561) · [第 23 条 · 罚款区间](条文补录001.lean#L1085) · [第 24 条 · 罚款区间](条文补录001.lean#L1098) · [第 25 条 · 罚款区间](条文补录001.lean#L1111) · [第 26 条 · 任一情形](条文补录001.lean#L1124) · [第 27 条 · 罚款区间](条文补录001.lean#L1139) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 30 条 · 何时开始施行](条文补录14201.lean#L213) |
| [银川市城市市容和环境卫生管理条例](原文/银川市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L491) · [第 3 条 · 层级职责核对](条文补录4701.lean#L73) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 层级履行核对](条文补录4701.lean#L88) · [第 7 条 · 标准规范核对](条文补录1401.lean#L234) · [第 8 条 · 制度运行与推行核对](条文补录14809.lean#L26) · [第 9 条 · 办理管理主体](条文补录2201.lean#L142) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 11 条 · 并列两项任务](条文补录1101.lean#L78) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 15 条 · 禁止](行为规范001.lean#L346) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 17 条 · 分句条件义务](条文补录601.lean#L300) · [第 18 条 · 禁止](行为规范001.lean#L350) · [第 19 条 · 协调关系核对](条文补录2701.lean#L168) · [第 20 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 21 条 · 分项义务](条文补录301.lean#L507) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 23 条 · 禁止行为](条文补录001.lean#L1152) · [第 24 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 26 条 · 组织实施主体](条文补录2201.lean#L155) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 28 条 · 并列两项任务](条文补录1101.lean#L91) · [第 29 条 · 义务](行为规范001.lean#L354) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 31 条 · 明确事项核对](条文补录3001.lean#L51) · [第 32 条 · 分句条件禁止](条文补录601.lean#L313) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 34 条 · 禁止](行为规范001.lean#L358) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L209) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 40 条 · 条件许可行为](条文补录901.lean#L129) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 43 条 · 何时开始施行](条文补录14201.lean#L227) |
| [银川市城市房地产开发经营管理条例](原文/银川市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L221) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 6 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 7 条 · 并列行为核对](条文补录2301.lean#L54) · [第 8 条 · 日数余量](条文补录001.lean#L1172) · [第 9 条 · 日数余量](条文补录001.lean#L1189) · [第 10 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 11 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 12 条 · 规定要求核对](条文补录1401.lean#L247) · [第 13 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 16 条 · 义务](行为规范001.lean#L365) · [第 17 条 · 分句条件义务](条文补录601.lean#L326) · [第 18 条 · 可选事项明示除外核对](条文补录8601.lean#L65) · [第 19 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 20 条 · 办理管理主体](条文补录2201.lean#L168) · [第 21 条 · 日数余量](条文补录001.lean#L1203) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 23 条 · 日数余量](条文补录001.lean#L1216) · [第 24 条 · 条件义务](条文补录401.lean#L574) · [第 25 条 · 签署事项核对](条文补录3001.lean#L64) · [第 26 条 · 条件下的两项禁止](条文补录601.lean#L352) · [第 27 条 · 分项义务](条文补录301.lean#L530) · [第 28 条 · 日数余量](条文补录001.lean#L1230) · [第 29 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 30 条 · 日数余量](条文补录001.lean#L1243) · [第 31 条 · 全部条件](条文补录001.lean#L1256) · [第 32 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L369) · [第 34 条 · 登记备案要求](条文补录2401.lean#L50) · [第 35 条 · 义务](行为规范001.lean#L373) · [第 36 条 · 期限余量](数值规则.lean#L278) · [第 37 条 · 登记备案要求](条文补录2401.lean#L63) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 40 条 · 罚款区间](条文补录001.lean#L1276) · [第 41 条 · 责令事项核对](条文补录2601.lean#L82) · [第 42 条 · 责令事项核对](条文补录2601.lean#L96) · [第 43 条 · 罚款区间](条文补录001.lean#L1289) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 46 条 · 何时开始施行](条文补录001.lean#L1302) |
| [银川市城市更新条例](原文/银川市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L551) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 加强工作](条文补录1701.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L380) · [第 8 条 · 加强工作](条文补录1701.lean#L129) · [第 9 条 · 鼓励事项](条文补录1501.lean#L152) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 会同办理](条文补录1201.lean#L247) · [第 12 条 · 义务](行为规范001.lean#L384) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [第 14 条 · 会同职责核对](条文补录2801.lean#L143) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L388) · [第 21 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 23 条 · 并列义务](条文补录401.lean#L587) · [第 24 条 · 支持事项](条文补录1501.lean#L166) · [第 25 条 · 周期办理](条文补录1201.lean#L260) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 28 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 30 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 31 条 · 加强工作](条文补录1701.lean#L142) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 33 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L12) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 35 条 · 法律法规转致](条文补录1001.lean#L247) · [第 36 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 37 条 · 何时开始施行](条文补录001.lean#L1315) |
| [银川市城市绿化管理条例](原文/银川市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 鼓励事项](条文补录1501.lean#L180) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 8 条 · 阶段义务](条文补录501.lean#L171) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 10 条 · 义务](行为规范001.lean#L395) · [第 11 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 14 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 17 条 · 并列三项任务](条文补录1101.lean#L117) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 19 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 20 条 · 罚款区间](数值规则.lean#L291) · [第 21 条 · 罚款区间](条文补录001.lean#L1328) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 23 条 · 法律法规转致](条文补录1001.lean#L273) · [第 24 条 · 何时开始施行](条文补录001.lean#L1344) |
| [银川市建筑节能管理条例](原文/银川市建筑节能管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 层级履行核对](条文补录4701.lean#L118) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 符合要求核对](条文补录3801.lean#L68) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 条件义务](条文补录401.lean#L665) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 14 条 · 条件义务](条文补录401.lean#L678) · [第 15 条 · 义务](行为规范001.lean#L444) · [第 16 条 · 依规办理核对](条文补录3801.lean#L82) · [第 17 条 · 分句条件义务](条文补录601.lean#L378) · [第 18 条 · 义务](行为规范001.lean#L448) · [第 19 条 · 分句条件禁止](条文补录601.lean#L391) · [第 20 条 · 阶段义务](条文补录501.lean#L184) · [第 21 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 22 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 23 条 · 分项义务](条文补录301.lean#L666) · [第 24 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 28 条 · 实际情况和需要核对](条文补录7401.lean#L71) · [第 29 条 · 并列行为核对](条文补录2301.lean#L110) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 31 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 33 条 · 义务](行为规范001.lean#L452) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L281) · [第 35 条 · 任一情形](条文补录001.lean#L1492) · [第 36 条 · 任一情形](条文补录001.lean#L1507) · [第 37 条 · 罚款区间](条文补录001.lean#L1523) · [第 38 条 · 罚款区间](数值规则.lean#L331) · [第 39 条 · 任一情形](条文补录001.lean#L1538) · [第 40 条 · 责令事项核对](条文补录2601.lean#L110) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 43 条 · 何时开始施行](条文补录14201.lean#L269) |
| [银川市志愿服务促进条例](原文/银川市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L686) · [第 3 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 并列两项任务](条文补录1101.lean#L130) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 8 条 · 阶段义务](条文补录501.lean#L197) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 12 条 · 如实提供](条文补录1201.lean#L286) · [第 13 条 · 条件义务](条文补录401.lean#L691) · [第 14 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 15 条 · 并列两项任务](条文补录1101.lean#L156) · [第 16 条 · 组织开展活动](条文补录1701.lean#L181) · [第 17 条 · 义务](行为规范001.lean#L459) · [第 18 条 · 阶段义务](条文补录501.lean#L210) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 20 条 · 鼓励事项](条文补录1501.lean#L208) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L72) · [22](施行日期.lean#L1) |
| [银川市房地产经纪管理条例](原文/银川市房地产经纪管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 职责分工事项](条文补录801.lean#L311) · [第 4 条 · 日数余量](条文补录001.lean#L1708) · [第 5 条 · 期限余量](数值规则.lean#L357) · [第 6 条 · 并列两项任务](条文补录1101.lean#L169) · [第 7 条 · 义务](行为规范001.lean#L473) · [第 8 条 · 制定编制主体](条文补录2201.lean#L207) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L477) · [第 11 条 · 条件义务](条文补录401.lean#L717) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 13 条 · 须事先取得同意](条文补录1301.lean#L403) · [第 14 条 · 两项禁止](条文补录601.lean#L430) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 16 条 · 禁止行为](条文补录001.lean#L1729) · [第 17 条 · 任一情形](条文补录001.lean#L1748) · [第 18 条 · 禁止](行为规范001.lean#L481) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 20 条 · 罚款区间](条文补录001.lean#L1769) · [第 21 条 · 罚款区间](条文补录001.lean#L1782) · [第 22 条 · 罚款区间](条文补录001.lean#L1795) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 24 条 · 何时开始施行](条文补录14201.lean#L297) |
| [银川市房屋租赁管理条例](原文/银川市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 任一情形](条文补录001.lean#L1808) · [第 5 条 · 村居委员会职责](条文补录701.lean#L92) · [第 6 条 · 分句条件义务](条文补录601.lean#L443) · [第 7 条 · 日数余量](条文补录001.lean#L1823) · [第 8 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 12 条 · 任一情形](条文补录001.lean#L1836) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 17 条 · 禁止事项正反记录核对](条文补录9701.lean#L212) · [第 18 条 · 配合职责核对](条文补录2801.lean#L182) · [第 19 条 · 义务](行为规范001.lean#L488) · [第 20 条 · 义务](行为规范001.lean#L492) · [第 21 条 · 义务](行为规范001.lean#L496) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 23 条 · 义务](行为规范001.lean#L500) · [第 24 条 · 分项义务](条文补录301.lean#L724) · [第 25 条 · 分项义务](条文补录301.lean#L745) · [第 26 条 · 罚款区间](条文补录001.lean#L1854) · [第 27 条 · 罚款上限](条文补录101.lean#L294) · [第 28 条 · 罚款区间](数值规则.lean#L370) · [第 29 条 · 罚款区间](条文补录001.lean#L1867) · [第 30 条 · 任一情形](条文补录001.lean#L1881) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 32 条 · 条件许可行为](条文补录901.lean#L142) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 35 条 · 何时开始施行](条文补录14201.lean#L311) |
| [银川市智慧城市建设促进条例](原文/银川市智慧城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 层级履行核对](条文补录4701.lean#L133) · [第 8 条 · 并列两项任务](条文补录1101.lean#L247) · [第 9 条 · 并列原则核对](条文补录1401.lean#L325) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 11 条 · 分句条件禁止](条文补录601.lean#L482) · [第 12 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L743) · [第 16 条 · 并列三项任务](条文补录1101.lean#L260) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 18 条 · 及时办理](条文补录1201.lean#L377) · [第 19 条 · 义务](行为规范001.lean#L534) · [第 20 条 · 义务](行为规范001.lean#L538) · [第 21 条 · 普遍禁止](条文补录701.lean#L118) · [第 22 条 · 阶段义务](条文补录501.lean#L236) · [第 23 条 · 两项禁止](条文补录601.lean#L495) · [第 24 条 · 义务](行为规范001.lean#L542) · [第 25 条 · 层级履行核对](条文补录4701.lean#L148) · [第 26 条 · 并列两项任务](条文补录1101.lean#L273) · [第 27 条 · 并列两项任务](条文补录1101.lean#L286) · [第 28 条 · 并列两项任务](条文补录1101.lean#L299) · [第 29 条 · 层级履行核对](条文补录4701.lean#L163) · [第 30 条 · 层级履行核对](条文补录4701.lean#L178) · [第 31 条 · 并列两项任务](条文补录1101.lean#L312) · [第 32 条 · 办理程度核对](条文补录2501.lean#L156) · [第 33 条 · 层级履行核对](条文补录4701.lean#L193) · [第 34 条 · 直接负责事项](条文补录801.lean#L356) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 37 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 38 条 · 义务与禁止](条文补录601.lean#L508) · [第 39 条 · 制定编制主体](条文补录2201.lean#L220) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 41 条 · 罚款区间](数值规则.lean#L396) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 44 条 · 何时开始施行](条文补录14201.lean#L353) |
| [银川市水资源管理条例](原文/银川市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L820) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列义务](条文补录401.lean#L769) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 制定编制主体](条文补录2201.lean#L233) · [第 9 条 · 阶段义务](条文补录501.lean#L262) · [第 10 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 11 条 · 规划方案核对](条文补录1401.lean#L338) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 13 条 · 明示途径核对](条文补录2701.lean#L233) · [第 14 条 · 义务](行为规范001.lean#L556) · [第 15 条 · 层级履行核对](条文补录4701.lean#L208) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 17 条 · 分句条件义务](条文补录601.lean#L521) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 23 条 · 符合要求核对](条文补录3801.lean#L110) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 26 条 · 层级履行核对](条文补录4701.lean#L223) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 28 条 · 层级履行核对](条文补录4701.lean#L238) · [第 29 条 · 义务](行为规范001.lean#L560) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 31 条 · 制定文件](条文补录1601.lean#L311) · [第 32 条 · 并列行为核对](条文补录2301.lean#L138) · [第 33 条 · 鼓励事项](条文补录1501.lean#L278) · [第 34 条 · 条件义务](条文补录401.lean#L782) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 36 条 · 层级职责核对](条文补录4701.lean#L253) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 38 条 · 任一情形](条文补录001.lean#L1910) · [第 39 条 · 并列行为核对](条文补录2301.lean#L152) · [第 40 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 41 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 42 条 · 并列主体的行为义务](条文补录13101.lean#L11) · [第 43 条 · 列举情形之一](条文补录301.lean#L837) · [第 44 条 · 阶段义务](条文补录501.lean#L275) · [第 45 条 · 罚款区间](数值规则.lean#L423) · [第 46 条 · 责令事项核对](条文补录2601.lean#L138) · [第 47 条 · 罚款区间](条文补录001.lean#L1929) · [第 48 条 · 罚款区间](条文补录001.lean#L1942) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 50 条 · 法律法规转致](条文补录1001.lean#L442) · [第 51 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 52 条 · 何时开始施行](条文补录14201.lean#L381) |
| [银川市治理乱涂写乱刻画乱张贴办法](原文/银川市治理乱涂写乱刻画乱张贴办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 直接负责事项](条文补录801.lean#L386) · [第 4 条 · 并列行为核对](条文补录2301.lean#L166) · [第 5 条 · 禁止](行为规范001.lean#L567) · [第 6 条 · 日数余量](条文补录001.lean#L1955) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 9 条 · 罚款区间](数值规则.lean#L436) · [第 10 条 · 罚款区间](条文补录001.lean#L1973) · [第 11 条 · 何时开始施行](条文补录14201.lean#L395) |
| [银川市海绵城市建设管理条例](原文/银川市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 8 条 · 阶段义务](条文补录501.lean#L288) · [第 9 条 · 会同办理](条文补录1201.lean#L403) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 11 条 · 报请批准或通过与结果记录](条文补录14811.lean#L13) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 13 条 · 义务与禁止](条文补录601.lean#L534) · [第 14 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 15 条 · 条件禁止](条文补录401.lean#L795) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 18 条 · 禁止](行为规范001.lean#L574) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 20 条 · 鼓励事项](条文补录1501.lean#L306) · [第 21 条 · 直接负责事项](条文补录801.lean#L416) · [第 22 条 · 义务](行为规范001.lean#L578) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 24 条 · 并列三项任务](条文补录1101.lean#L325) · [第 25 条 · 层级履行核对](条文补录4701.lean#L268) · [第 26 条 · 并列两项任务](条文补录1101.lean#L338) · [第 27 条 · 罚款区间](数值规则.lean#L449) · [第 28 条 · 罚款区间](条文补录001.lean#L1986) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 32 条 · 何时开始施行](条文补录001.lean#L1999) |
| [银川市燃气管理条例](原文/银川市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781) | 53 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 机构身份与职责记录](条文补录14810.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L585) · [第 7 条 · 义务](行为规范001.lean#L589) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 9 条 · 村居委员会职责](条文补录701.lean#L144) · [第 10 条 · 会同办理](条文补录1201.lean#L416) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 12 条 · 规定要求核对](条文补录1401.lean#L364) · [第 13 条 · 标准规范核对](条文补录1401.lean#L377) · [第 14 条 · 期限余量](数值规则.lean#L462) · [第 15 条 · 禁止](行为规范001.lean#L593) · [第 16 条 · 条件义务](条文补录401.lean#L808) · [第 17 条 · 工作日数余量](条文补录001.lean#L2012) · [第 18 条 · 义务](行为规范001.lean#L597) · [第 19 条 · 全部条件](条文补录001.lean#L2026) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L601) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 24 条 · 周期办理](条文补录1201.lean#L429) · [第 25 条 · 禁止行为](条文补录001.lean#L2044) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 28 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L96) · [第 29 条 · 阶段义务](条文补录501.lean#L301) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 31 条 · 提前量](条文补录101.lean#L305) · [第 32 条 · 禁止行为](条文补录001.lean#L2067) · [第 33 条 · 禁止行为](条文补录001.lean#L2092) · [第 34 条 · 条件义务](条文补录401.lean#L821) · [第 35 条 · 义务](行为规范001.lean#L605) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 37 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 38 条 · 立即办理](条文补录1201.lean#L442) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 40 条 · 两项禁止](条文补录601.lean#L560) · [第 41 条 · 日数余量](条文补录001.lean#L2114) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 43 条 · 层级履行核对](条文补录4701.lean#L283) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 46 条 · 罚款区间](条文补录001.lean#L2130) · [第 47 条 · 罚款区间](条文补录001.lean#L2144) · [第 48 条 · 罚款区间](条文补录001.lean#L2161) · [第 49 条 · 罚款区间](条文补录001.lean#L2178) · [第 50 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L12) · [第 51 条 · 法律法规转致](条文补录1001.lean#L494) · [第 52 条 · 释义及其明列示例核对](条文补录9201.lean#L116) · [第 53 条 · 何时开始施行](条文补录001.lean#L2191) |
| [银川市牌匾标识管理条例](原文/银川市牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4) | 15 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L137) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 3 条 · 直接负责事项](条文补录801.lean#L431) · [第 4 条 · 义务](行为规范001.lean#L612) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 6 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 7 条 · 分项义务](条文补录301.lean#L857) · [第 8 条 · 分项义务](条文补录301.lean#L876) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 10 条 · 擅自行为禁止核对](条文补录6901.lean#L55) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 12 条 · 条件义务](条文补录401.lean#L834) · [第 13 条 · 罚款区间](数值规则.lean#L476) · [第 14 条 · 责令事项核对](条文补录2601.lean#L152) · [第 15 条 · 何时开始施行](条文补录14201.lean#L409) |
| [银川市生活垃圾分类管理条例](原文/银川市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 首项核对办理规定](条文补录17501.lean#L96) · [第 4 条 · 地域和事项](条文补录301.lean#L922) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 8 条 · 并列两项任务](条文补录1101.lean#L377) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 10 条 · 并列四项任务](条文补录1101.lean#L390) · [第 11 条 · 鼓励事项](条文补录1501.lean#L320) · [第 12 条 · 义务](行为规范001.lean#L658) · [第 13 条 · 标准规范核对](条文补录1401.lean#L390) · [第 14 条 · 条件义务](条文补录401.lean#L847) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 16 条 · 义务](行为规范001.lean#L662) · [第 17 条 · 条件义务](条文补录401.lean#L860) · [第 18 条 · 义务](行为规范001.lean#L666) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 20 条 · 义务](行为规范001.lean#L670) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 22 条 · 义务](行为规范001.lean#L674) · [第 23 条 · 鼓励事项](条文补录1501.lean#L334) · [第 24 条 · 义务](行为规范001.lean#L678) · [第 25 条 · 所据情况和办理记录](条文补录10901.lean#L97) · [第 26 条 · 制度运行与推行核对](条文补录14809.lean#L56) · [第 27 条 · 分项义务](条文补录301.lean#L938) · [第 28 条 · 义务](行为规范001.lean#L682) · [第 29 条 · 社会公开](条文补录1201.lean#L494) · [第 30 条 · 义务](行为规范001.lean#L686) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 32 条 · 并列行为核对](条文补录2301.lean#L194) · [第 33 条 · 数量上限](条文补录101.lean#L342) · [第 34 条 · 分项义务](条文补录301.lean#L961) · [第 35 条 · 并列义务](条文补录401.lean#L873) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 37 条 · 条件义务](条文补录401.lean#L886) · [第 38 条 · 并列义务](条文补录401.lean#L899) · [第 39 条 · 并列义务](条文补录401.lean#L912) · [第 40 条 · 义务](行为规范001.lean#L690) · [第 41 条 · 义务](行为规范001.lean#L694) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 43 条 · 义务](行为规范001.lean#L698) · [第 44 条 · 并列两项任务](条文补录1101.lean#L403) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 46 条 · 工作日数余量](条文补录001.lean#L2383) · [第 47 条 · 罚款区间](条文补录001.lean#L2397) · [第 48 条 · 罚款区间](数值规则.lean#L506) · [第 49 条 · 罚款区间](条文补录001.lean#L2410) · [第 50 条 · 法律法规转致](条文补录1001.lean#L533) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 53 条 · 何时开始施行](条文补录14201.lean#L437) |
| [银川市荣誉市民称号授予办法](原文/银川市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d) | 9 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L84) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 3 条 · 择一事由和适用性核对](条文补录7901.lean#L62) · [第 4 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 7 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 何时开始施行](条文补录18101.lean#L14) |
| [银川市行政执法责任制条例](原文/银川市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 3 条 · 义务](行为规范001.lean#L728) · [第 4 条 · 制定文件](条文补录1601.lean#L376) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 7 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 8 条 · 条件义务](条文补录401.lean#L925) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 14 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 17 条 · 禁止行为](条文补录001.lean#L2545) · [第 18 条 · 办理程度核对](条文补录2501.lean#L195) · [第 19 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 20 条 · 直接负责事项](条文补录801.lean#L476) · [第 21 条 · 条件义务](条文补录401.lean#L938) · [第 22 条 · 公告发布主体](条文补录2201.lean#L259) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L77) · [第 24 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L11) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 26 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L216) · [第 28 条 · 后续时点下的义务记录](条文补录12301.lean#L47) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 31 条 · 何时开始施行](条文补录14201.lean#L451) |
| [银川市院前医疗急救服务条例](原文/银川市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6) | 34 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 义务](行为规范001.lean#L792) · [第 7 条 · 义务](行为规范001.lean#L796) · [第 8 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 10 条 · 阶段义务](条文补录501.lean#L340) · [第 11 条 · 义务](行为规范001.lean#L800) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 15 条 · 参加职责核对](条文补录2801.lean#L221) · [第 16 条 · 周期办理](条文补录1201.lean#L546) · [第 17 条 · 义务](行为规范001.lean#L804) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 19 条 · 任一情形](条文补录002.lean#L33) · [第 20 条 · 义务与禁止](条文补录601.lean#L742) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 22 条 · 禁止行为](条文补录002.lean#L52) · [第 23 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L138) · [第 24 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 25 条 · 推进职责核对](条文补录2801.lean#L234) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 27 条 · 义务](行为规范001.lean#L808) · [第 28 条 · 鼓励事项](条文补录1501.lean#L376) · [第 29 条 · 并列公开核对](条文补录2301.lean#L236) · [第 30 条 · 法律法规转致](条文补录1001.lean#L637) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 32 条 · 倍数罚款](条文补录101.lean#L413) · [第 33 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 34 条 · 何时开始施行](条文补录002.lean#L73) |
| [银川市餐厨垃圾管理条例](原文/银川市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L78) · [第 4 条 · 职责分工事项](条文补录801.lean#L521) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 8 条 · 并列两项任务](条文补录1101.lean#L468) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 数量下限](条文补录101.lean#L459) · [第 12 条 · 义务](行为规范001.lean#L815) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 14 条 · 分项义务](条文补录301.lean#L1092) · [第 15 条 · 禁止行为](条文补录002.lean#L86) · [第 16 条 · 分项义务](条文补录301.lean#L1111) · [第 17 条 · 禁止行为](条文补录002.lean#L103) · [第 18 条 · 分项义务](条文补录301.lean#L1129) · [第 19 条 · 禁止行为](条文补录002.lean#L119) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 21 条 · 义务](行为规范001.lean#L819) · [第 22 条 · 直接负责事项](条文补录801.lean#L536) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 24 条 · 制定编制主体](条文补录2201.lean#L272) · [第 25 条 · 提前量](条文补录101.lean#L476) · [第 26 条 · 法律法规转致](条文补录1001.lean#L689) · [第 27 条 · 责令事项核对](条文补录2601.lean#L180) · [第 28 条 · 罚款区间](数值规则.lean#L545) · [第 29 条 · 罚款区间](条文补录002.lean#L134) · [第 30 条 · 罚款区间](条文补录002.lean#L151) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 32 条 · 罚款区间](条文补录002.lean#L166) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L407) · [第 34 条 · 罚款上限](条文补录101.lean#L487) · [第 35 条 · 罚款区间](条文补录002.lean#L181) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 37 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 38 条 · 何时开始施行](条文补录14201.lean#L507) |
| [银川经济技术开发区条例](原文/银川经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 5 条 · 义务限定核对·所涉对象](条文补录10001.lean#L117) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 7 条 · 清单职权适用](条文补录2001.lean#L83) · [第 8 条 · 清单职权适用](条文补录2001.lean#L97) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 10 条 · 并列原则核对](条文补录1401.lean#L416) · [第 11 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 13 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 14 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 17 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 18 条 · 协助职责核对](条文补录2801.lean#L273) · [第 19 条 · 义务](行为规范001.lean#L56) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L702) · [第 21 条 · 何时开始施行](条文补录14201.lean#L521) |
| [银川市政公用事业特许经营管理条例](原文/银川市政公用事业特许经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825e1946852) | 待核 | [原文第 39 行](原文/银川市政公用事业特许经营管理条例.md?plain=1#L39) · [节选 · 适用范围](条文节选.lean#L8) |
| [银川市流动人口服务管理条例](原文/银川市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e279992166) | 待核 | [原文第 35 行](原文/银川市流动人口服务管理条例.md?plain=1#L35) · [节选 · 适用范围](条文节选.lean#L28) |
