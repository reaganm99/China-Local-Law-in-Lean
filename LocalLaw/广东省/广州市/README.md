# 广州市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 114 件**　共归档 114 件，其中 10 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,798 / 4,798 个可计条号，其中 4,695 条涉及具体规则，另有 103 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [广州市中小学生心理健康促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f)

索引公布日 2024-10-11，施行日 2024-11-01。

> 第一条　为了培育中小学生阳光乐观、意志坚强、积极进取的心理品质，预防中小学生的心理行为问题，培养德智体美劳全面发展的社会主义建设者和接班人，根据有关法律法规，结合本市实际制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。仅识别培育心理品质与预防心理行为问题的并列表述。 -/
def statesStudentWellbeingAims (cultivation prevention : Bool) : Bool :=
  cultivation && prevention

theorem statesStudentWellbeingAimsPositiveCase : statesStudentWellbeingAims true true = true := by decide

example : statesStudentWellbeingAims true true = true := by decide
example : statesStudentWellbeingAims true false = false := by decide
```

</details>

> 第五条　市人民政府将中小学生心理健康促进工作纳入区人民政府履行职责的评价范畴，相关部门、团体将中小学生心理健康促进工作作为履职评价的重要内容。

[第 5 条 · 政府评价 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府评价。区政府履职评价事项包含中小学生心理健康促进工作。 -/
def districtEvaluationRequired (cityEvaluation districtDuties : Bool) : Bool :=
  cityEvaluation && districtDuties

theorem districtEvaluationRequiredPositiveCase : districtEvaluationRequired true true = true := by decide

example : districtEvaluationRequired true true = true := by decide
example : districtEvaluationRequired true false = false := by decide
```

</details>

> 第六条　中小学校主管部门、卫生健康部门、科学技术协会等单位应当广泛开展中小学生心理健康知识和预防心理行为问题的科普活动，广播、电视、网络等媒体应当宣传心理健康知识，增进公众对中小学生的心理健康的正确认识，提升教职工、父母或者其他监护人开展青少年心理健康教育的能力，提高中小学生自我心理认知能力。

[第 6 条 · 科普宣传 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普宣传。主管部门开展科普与媒体宣传均属于本条规定的公共宣传工作。 -/
def publicEducationDutiesMet (departmentOutreach mediaOutreach : Bool) : Bool :=
  departmentOutreach && mediaOutreach

theorem publicEducationDutiesMetPositiveCase : publicEducationDutiesMet true true = true := by decide

example : publicEducationDutiesMet true true = true := by decide
example : publicEducationDutiesMet true false = false := by decide
```

</details>

> 第十条　学校教职工分别按照以下职责促进中小学生心理健康：
> （一）校长全面负责学校心理健康促进工作；
> （二）分管副校长统筹协调学校心理健康促进工作；
> （三）心理健康教育教师负责在职责范围内落实心理健康促进工作；
> （四）年级主任应当掌握所负责年级需要重点关注的学生的心理健康状况，协调班主任促进学生心理健康；
> （五）班主任应当了解所负责班学生的心理状况，促进学生心理健康；
> （六）学科教师在日常教育教学工作过程中应当关注学生心理健康状况，发现异常情况应当及时告知班主任；
> （七）学校医务人员在日常诊疗工作过程中发现学生心理异常状况应当及时告知班主任或者年级主任、分管副校长；
> （八）其他教职工在日常工作中注意发现学生心理异常状况并及时报告。

[第 10 条 · 校内分工 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校内分工。校长全面负责，分管副校长负责统筹协调。 -/
def schoolLeadershipRolesMet (principalResponsible deputyCoordinating : Bool) : Bool :=
  principalResponsible && deputyCoordinating

theorem schoolLeadershipRolesMetPositiveCase : schoolLeadershipRolesMet true true = true := by decide

example : schoolLeadershipRolesMet true true = true := by decide
example : schoolLeadershipRolesMet false true = false := by decide
```

</details>

> 第十九条　卫生健康部门会同中小学校主管部门组建中小学生心理健康专家团队，加强对学生常见心理问题和心理障碍的分析研究，为学校开展心理健康教育工作提供培训和技术指导，协助学校开展心理危机干预等工作。
> 卫生健康部门配合中小学校主管部门为学校配备兼职卫生健康副校长，帮助学校开展严重心理行为问题和疑似精神障碍学生的转介工作，定期组织学校从事心理健康工作的教职工与医院的精神（心理）科医护人员开展业务交流学习。

[第 19 条 · 部门协作 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门协作。卫生健康部门会同中小学校主管部门组建专家团队。 -/
def expertTeamJointlyOrganized (healthAuthority educationAuthority : Bool) : Bool :=
  healthAuthority && educationAuthority

theorem expertTeamJointlyOrganizedPositiveCase : expertTeamJointlyOrganized true true = true := by decide

example : expertTeamJointlyOrganized true true = true := by decide
example : expertTeamJointlyOrganized true false = false := by decide
```

</details>

> 第三十一条　各级人民政府及其有关部门、团体和工作人员有下列行为之一的，由有权机关责令改正，对单位给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）违反本条例第八条规定，未依照职责运用服务热线电话或者网络平台提供心理咨询服务的；
> （二）违反本条例第十五条规定，未建立防治学生欺凌协调机制或者未按规定处置学生欺凌或者涉嫌其他侵害未成年学生的犯罪的；
> （三）违反本条例第十九条规定，未组建中小学生心理健康专家团队或者未配备卫生健康副校长的；
> （四）违反本条例第二十条规定，未建立心理危机事件联防联控工作机制或者未按规定及时处置中小学生心理危机事件的；
> （五）违反本条例第二十三条规定，未建立医院与学校协作机制的；
> （六）违反本条例第二十九条规定，未开展网上有害信息巡查处理或者网络舆情监测应对的；
> （七）违反本条例第三十条规定，未履行保密责任的；
> （八）其他未尽本条例规定职责的行为。

[第 31 条 · 行政纠正 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政纠正。政府有关部门未履行保密责任时，由有权机关责令改正。 -/
def authorityCorrectionForConfidentialityBreach (coveredDepartment confidentialityKept : Bool) : Bool :=
  coveredDepartment && !confidentialityKept

theorem authorityCorrectionForConfidentialityBreachPositiveCase : authorityCorrectionForConfidentialityBreach true false = true := by decide

example : authorityCorrectionForConfidentialityBreach true false = true := by decide
example : authorityCorrectionForConfidentialityBreach true true = false := by decide
```

</details>

> 第三十二条　学校及其工作人员有下列情形之一的，由中小学校主管部门责令改正，对单位给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）违反本条例第十五条规定，未建立防治学生欺凌制度或者未按规定报告、处置学生欺凌或者涉嫌其他侵害未成年学生的犯罪的；
> （二）违反本条例第十六条规定，未建立学生心理健康档案或者未开展心理健康状况普查和测评的；
> （三）违反本条例第二十四条规定，未按规定办理学生休学复学的；
> （四）违反本条例第二十七条规定，未配备专职心理健康教育教师或者设置心理辅导室的；
> （五）违反本条例第三十条规定，未履行保密责任或者签订保密协议的。

[第 32 条 · 校方责任 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校方责任。学校未按规定办理休学复学时，由学校主管部门责令改正。 -/
def schoolCorrectionForEnrollmentBreach (coveredSchool handledAsRequired : Bool) : Bool :=
  coveredSchool && !handledAsRequired

theorem schoolCorrectionForEnrollmentBreachPositiveCase : schoolCorrectionForEnrollmentBreach true false = true := by decide

example : schoolCorrectionForEnrollmentBreach true false = true := by decide
example : schoolCorrectionForEnrollmentBreach true true = false := by decide
```

</details>

> 第三十三条　中小学生的父母或者其他监护人有下列情形之一，不履行监护职责的，由其居住地的居民委员会、村民委员会予以劝诫、制止；情节严重的由公安机关对其予以训诫，并可以责令其接受家庭教育指导：
> （一）违反本条例第二十一条第二款规定，未带被监护人到专业机构接受心理咨询或者就诊或者未做好看护的；
> （二）违反本条例第二十一条第三款规定，阻拦中小学生接受心理咨询或者就诊的；
> （三）违反本条例第二十二条第一款规定，未成年学生的父母或者其他监护人不履行看护、陪护、送诊责任的。

[第 33 条 · 属地劝诫程序 · 查看 Lean 形式化](广州市中小学生心理健康促进条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地劝诫程序。在本条所列监护职责不履行情形成立时，属地居民委员会或村民委员会予以劝诫、制止。 -/
def localCommitteeIntervenes (specifiedBreach localResidentCommittee localVillageCommittee : Bool) : Bool :=
  specifiedBreach && (localResidentCommittee || localVillageCommittee)

theorem localCommitteeIntervenesPositiveCase : localCommitteeIntervenes true false true = true := by decide

example : localCommitteeIntervenes true false true = true := by decide
example : localCommitteeIntervenes true false false = false := by decide
```

</details>

### [广州市人才市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c)

索引公布日 1999-06-28。

> 第一条　为了加强人才市场管理，维护人才和用人单位的合法权益，规范人才市场行为，实现人才合理、有序的流动和人才资源的合理开发、配置，促进经济建设和社会发展，根据本市的实际情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。识别加强市场管理与维护人才和用人单位合法权益的并列目的。 -/
def statesTalentMarketAims (management protectsRights : Bool) : Bool :=
  management && protectsRights

theorem statesTalentMarketAimsPositiveCase : statesTalentMarketAims true true = true := by decide

example : statesTalentMarketAims true true = true := by decide
example : statesTalentMarketAims true false = false := by decide
```

</details>

> 第四条　市人事行政管理部门是本市人才市场的主管部门，负责本条例的组织实施。
> 区人事行政管理部门，按照各自管理权限，负责本辖区内人才市场的管理。
> 工商、劳动、公安、价格、计划等行政管理部门，按各自职责协助实施本条例。
> 2.  中介机构

[第 4 条 · 区级管理 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区级管理。区人事行政管理部门在本辖区且在管理权限内负责管理。 -/
def districtManagesMarket (withinDistrict withinCompetence : Bool) : Bool :=
  withinDistrict && withinCompetence

theorem districtManagesMarketPositiveCase : districtManagesMarket true true = true := by decide

example : districtManagesMarket true true = true := by decide
example : districtManagesMarket true false = false := by decide
```

</details>

> 第十二条　中介服务收费项目及标准应当按照国家和省的有关规定执行。人才中介机构不得擅自增加收费项目，不得擅自提高收费标准。
> 人才中介机构提供中介服务应当公开服务项目和收费标准。
> 3.  人才招聘

[第 12 条 · 收费公开 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费公开。中介提供服务时须同时公开服务项目和收费标准。 -/
def intermediaryDisclosuresComplete (servicesPublished ratesPublished : Bool) : Bool :=
  servicesPublished && ratesPublished

theorem intermediaryDisclosuresCompletePositiveCase : intermediaryDisclosuresComplete true true = true := by decide

example : intermediaryDisclosuresComplete true true = true := by decide
example : intermediaryDisclosuresComplete true false = false := by decide
```

</details>

> 第十七条　用人单位招聘人才，不得向应聘者收取任何费用，不得以任何手段谋取不正当利益。
> 4.  人才求职

[第 17 条 · 招聘费用 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招聘费用。用人单位招聘时向应聘者收取任何费用均落入禁止范围。 -/
def applicantChargeProhibited (employerRecruitment : Bool) (charge : Nat) : Bool :=
  employerRecruitment && decide (charge > 0)

theorem applicantChargeProhibitedPositiveCase : applicantChargeProhibited true 1 = true := by decide

example : applicantChargeProhibited true 1 = true := by decide
example : applicantChargeProhibited true 0 = false := by decide
```

</details>

> 第十八条　人才求职可通过人才中介机构、新闻媒体、信息网络、人才交流会等方式进行。

[第 18 条 · 求职渠道 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 求职渠道。中介、新闻媒体、网络和交流会均是条文明列的方式。 -/
def expresslyListedJobChannel (channel : Nat) : Bool :=
  decide (channel < 4)

theorem expresslyListedJobChannelPositiveCase : expresslyListedJobChannel 3 = true := by decide

example : expresslyListedJobChannel 3 = true := by decide
example : expresslyListedJobChannel 4 = false := by decide
```

</details>

> 第二十条　专业技术人员、管理人员应在依法解除或终止与原单位的聘用关系后，方可与新的用人单位签订聘用合同。

[第 20 条 · 聘用合同 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 聘用合同。专业技术人员或管理人员在原聘用关系依法解除或终止后方可签约。 -/
def newEmploymentContractAllowed (lawfullyReleased lawfullyTerminated : Bool) : Bool :=
  lawfullyReleased || lawfullyTerminated

theorem newEmploymentContractAllowedPositiveCase : newEmploymentContractAllowed false true = true := by decide

example : newEmploymentContractAllowed false true = true := by decide
example : newEmploymentContractAllowed false false = false := by decide
```

</details>

> 第二十二条　下列人员不得求职或应聘：
> （一）从事国家机密工作，未经单位批准的；
> （二）国家和省、市重点工程、重点科研项目的主要技术人员在完成规定任务前，未经单位许可的；
> （三）由主管部门任命或委派的专业技术人员和管理人员在任期内，未经主管部门许可的；
> （四）法律、法规、规章规定的其他人员。
> 5.  法律责任

[第 22 条 · 任期内求职 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任期内求职。主管部门任命或委派的专业技术人员或管理人员，任期内未经该主管部门许可不得求职应聘。 -/
def appointedStaffApplicationBarred (appointed withinTerm permitted : Bool) : Bool :=
  appointed && withinTerm && !permitted

theorem appointedStaffApplicationBarredPositiveCase : appointedStaffApplicationBarred true true false = true := by decide

example : appointedStaffApplicationBarred true true false = true := by decide
example : appointedStaffApplicationBarred true true true = false := by decide
```

</details>

> 第二十七条　违反本条例的下列行为，当事人应当按规定承担民事责任；构成犯罪的，依法追究刑事责任：
> （一）用人单位在招聘活动中侵犯其他单位和求职人员的合法权益，造成经济损失的；
> （二）求职人员向招聘单位提供虚假情况和证件，给招聘单位造成损失的；
> （三）求职人员擅自离职或者泄露原单位商业、技术秘密，损害原单位的合法权益，给原单位造成损失的；
> （四）人才中介机构及其工作人员在服务活动中侵犯用人单位和求职人员的合法权益，造成经济损失的。

[第 27 条 · 虚假求职材料 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 虚假求职材料。求职人向招聘单位提供虚假资料且造成损失时触发本项民事责任。 -/
def falseApplicantInformationTriggersLiability (falseInformation employerLoss : Bool) : Bool :=
  falseInformation && employerLoss

theorem falseApplicantInformationTriggersLiabilityPositiveCase : falseApplicantInformationTriggersLiability true true = true := by decide

example : falseApplicantInformationTriggersLiability true true = true := by decide
example : falseApplicantInformationTriggersLiability true false = false := by decide
```

</details>

> 第二十八条　人事行政管理部门工作人员，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
> 6.  附则

[第 28 条 · 行政处分主体 · 查看 Lean 形式化](广州市人才市场管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分主体。人事行政管理部门工作人员出现所列失职行为时，其所在单位或上级主管部门可作出处分。 -/
def discipliningBodySpecified (misconduct ownUnit supervisingAuthority : Bool) : Bool :=
  misconduct && (ownUnit || supervisingAuthority)

theorem discipliningBodySpecifiedPositiveCase : discipliningBodySpecified true false true = true := by decide

example : discipliningBodySpecified true false true = true := by decide
example : discipliningBodySpecified true false false = false := by decide
```

</details>

### [广州市人民防空管理规定](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6)

索引公布日 2021-10-20，施行日 2021-10-20。

> 第一条　为了加强人民防空建设与管理，提高城市整体防护能力，保护人民的生命和财产安全，根据《中华人民共和国人民防空法》和有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。识别加强建设与管理以及保护生命财产安全的并列目的。 -/
def statesCivilDefenseAims (strengthensAdministration protectsLifeProperty : Bool) : Bool :=
  strengthensAdministration && protectsLifeProperty

theorem statesCivilDefenseAimsPositiveCase : statesCivilDefenseAims true true = true := by decide

example : statesCivilDefenseAims true true = true := by decide
example : statesCivilDefenseAims true false = false := by decide
```

</details>

> 第二条　本规定适用于本市人民防空的组织、指挥和人民防空工程、设施的规划、建设、使用、维护、管理等活动。

[第 2 条 · 属地适用 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用。本市工程设施管理活动属于条文列明的适用范围。 -/
def coversFacilityManagement (inCity managesFacilities : Bool) : Bool :=
  inCity && managesFacilities

theorem coversFacilityManagementPositiveCase : coversFacilityManagement true true = true := by decide

example : coversFacilityManagement true true = true := by decide
example : coversFacilityManagement false true = false := by decide
```

</details>

> 第三条　市、区人民政府和同级军事机关领导本行政区域内的人民防空工作。
> 市人民防空主管部门负责本市行政区域内的人民防空工作，组织实施本规定。区人民防空主管部门负责本行政区域内的人民防空工作。
> 镇人民政府、街道办事处在人民防空主管部门的指导下，配合有关部门做好本辖区的人民防空工作。
> 发展改革、经贸、科技和信息化、公安、财政、环保、国土房管、建设、交通、水务、文化广电新闻出版、卫生、国有资产、规划、城市管理、林业和园林等行政管理部门应当在各自职责范围内，负责有关的人民防空工作。

[第 3 条 · 属地行政分工 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地行政分工。镇政府及街道办在主管部门指导下配合有关部门开展辖区内工作。 -/
def localOfficeAssistance (underGuidance withinJurisdiction : Bool) : Bool :=
  underGuidance && withinJurisdiction

theorem localOfficeAssistancePositiveCase : localOfficeAssistance true true = true := by decide

example : localOfficeAssistance true true = true := by decide
example : localOfficeAssistance false true = false := by decide
```

</details>

> 第四条　市、区人民政府应当贯彻人民防空与经济社会协调发展、与城市建设相结合的原则，将人民防空建设纳入国民经济和社会发展计划。

[第 4 条 · 发展计划 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展计划。市和区两级政府均负有将人民防空建设纳入发展计划的义务。 -/
def developmentPlanDuty (governmentLevel : Nat) : Bool :=
  decide (governmentLevel = 1 ∨ governmentLevel = 2)

theorem developmentPlanDutyPositiveCase : developmentPlanDuty 2 = true := by decide

example : developmentPlanDuty 2 = true := by decide
example : developmentPlanDuty 3 = false := by decide
```

</details>

> 第五条　市、区人民政府应当将人民防空教育纳入国防教育计划和普法教育规划，加强教育训练基地建设，采取多种形式开展人民防空宣传教育，普及防空地下室的位置标识、防空警报的识别以及防空袭防护设施等方面的基本知识，提高全社会的防空意识，增强公民防空的基本知识和技能。
> 学生的人民防空教育由教育行政管理部门和人民防空主管部门共同组织实施，教育行政管理部门应当将人民防空教育纳入教育教学内容。
> 国家机关、社会团体、企业事业单位人员的人民防空教育，由所在单位组织实施；城乡居民的人民防空教育，由镇人民政府、街道办事处组织实施。
> 广播、电视、报纸、互联网等新闻媒体应当协助开展人民防空的宣传教育。

[第 5 条 · 学生教育主管 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生教育主管。学生教育由教育行政管理部门和人民防空主管部门共同组织。 -/
def studentEducationJointlyOrganized (educationAgency civilDefenseAgency : Bool) : Bool :=
  educationAgency && civilDefenseAgency

theorem studentEducationJointlyOrganizedPositiveCase : studentEducationJointlyOrganized true true = true := by decide

example : studentEducationJointlyOrganized true true = true := by decide
example : studentEducationJointlyOrganized false true = false := by decide
```

</details>

> 第六条　下列人民防空经费，由市、区人民政府负担，并列入同级财政预算：
> 人民防空主管部门或者相关行政管理部门组织建设的人民防空指挥工程及其配套工程，公用的人员掩蔽工程和疏散干道以及医疗救护、物资储备等专用人民防空工程所需建设、维护、管理经费；
> （二）人民防空通信、警报等信息化建设、维护、管理经费；
> （三）市、区人民政府组织防空袭演习所需除消防、医疗等专业装备器材以外的经费；
> （四）人民防空主管部门组织群众防空组织、人民防空自救互救群众组织、人民防空志愿者组织集中训练所需除消防、医疗等专业装备器材以外的经费；
> （五）人民防空宣传教育经费；
> （六）法律、法规规定应当由市、区人民政府负担的其他人民防空经费。

[第 6 条 · 财政预算 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。宣传教育经费由市或区政府承担并纳入相应同级财政预算。 -/
def publicEducationBudgetComplies (fundedByGovernment includedSameLevel : Bool) : Bool :=
  fundedByGovernment && includedSameLevel

theorem publicEducationBudgetCompliesPositiveCase : publicEducationBudgetComplies true true = true := by decide

example : publicEducationBudgetComplies true true = true := by decide
example : publicEducationBudgetComplies true false = false := by decide
```

</details>

> 第七条　下列人民防空经费由有关单位或者个人负担：
> （一）结合民用建筑修建防空地下室的经费或者易地建设费、地下空间开发项目按照人民防空要求进行设防的经费，由建设单位负担；
> （二）人民防空工程维护、管理经费，由其所有权人负担；
> （三）防空袭演习所需的消防、医疗等专业装备器材经费，由参与演习的单位负担；
> （四）群众防空组织平时训练经费，参与集中训练所需的消防、医疗等专业装备器材经费，由组建单位负担；
> （五）重要经济目标的防护经费，由其所属单位负担；
> （六）法律、法规规定应当由有关单位或者个人负担的其他经费。

[第 7 条 · 维护出资 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护出资。工程维护管理经费由所有权人负担。 -/
def ownerBearsManagementExpense (propertyOwner maintenanceManagement : Bool) : Bool :=
  propertyOwner && maintenanceManagement

theorem ownerBearsManagementExpensePositiveCase : ownerBearsManagementExpense true true = true := by decide

example : ownerBearsManagementExpense true true = true := by decide
example : ownerBearsManagementExpense false true = false := by decide
```

</details>

> 第九条　人民防空工程、设施的规划、建设、使用、管理应当与防灾救灾相结合。
> 市、区人民政府和同级军事机关应当完善人民防空系统的防灾救灾功能，建立健全防空和防灾救灾相结合的工作机制，充分利用人民防空资源为防灾救灾提供支持。

[第 9 条 · 防灾救灾 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防灾救灾。民用防灾救灾衔接义务适用于工程设施的规划、建设、使用和管理。 -/
def disasterCoordinationApplies (activity : Nat) : Bool :=
  decide (activity < 4)

theorem disasterCoordinationAppliesPositiveCase : disasterCoordinationApplies 3 = true := by decide

example : disasterCoordinationApplies 3 = true := by decide
example : disasterCoordinationApplies 4 = false := by decide
```

</details>

> 第十条　市、区防空袭方案由同级人民防空主管部门与有关部门、企业事业单位共同编制，经同级人民政府和军事机关审定后实施。
> 人民防空主管部门负责整体筹划和综合协调本行政区域防空袭方案编制工作，同时负责编制基本方案和平战转换、人口疏散、人员掩蔽、消除空袭后果等行动方案，以及空情预警、通信警报、人民防空工程等相关保障方案。
> 发展改革、经贸、科技和信息化、公安、国土房管、环保、建设、交通、水务、卫生、国有资产、城市管理、林业和园林等相关部门和企业事业单位应当按照要求编制相关的防空袭保障方案并报送同级人民防空主管部门，由人民防空主管部门按照规定程序纳入同级人民政府的防空袭方案。

[第 10 条 · 审定程序 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审定程序。方案须经同级人民政府和军事机关审定。 -/
def jointReviewCompleted (sameLevelGovernment sameLevelMilitary : Bool) : Bool :=
  sameLevelGovernment && sameLevelMilitary

theorem jointReviewCompletedPositiveCase : jointReviewCompleted true true = true := by decide

example : jointReviewCompleted true true = true := by decide
example : jointReviewCompleted true false = false := by decide
```

</details>

> 第十一条　发展改革、人民防空等行政管理部门和重要经济目标主管部门负责组织和指导重要经济目标单位组建专门的防护指挥机构和群众防空组织，制订防护方案，明确职责任务，开展防护演练。
> 人民防空主管部门应当对重要经济目标单位开展防护工作、落实防护措施进行指导，会同有关部门进行检查、监督，确保重要经济目标按照标准落实人民防空要求。
> 新建的重要经济目标应当同步建设符合国家有关标准的防护设施；已建成的重要经济目标不符合防护标准的，应当及时采取补救措施。
> 重要经济目标的目录由人民防空主管部门会同有关部门根据国家有关规定拟定后，报市人民政府和同级军事机关批准确定。

[第 11 条 · 目录批准 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录批准。目录报市政府和同级军事机关批准。 -/
def catalogApprovalComplete (cityGovernment sameLevelMilitary : Bool) : Bool :=
  cityGovernment && sameLevelMilitary

theorem catalogApprovalCompletePositiveCase : catalogApprovalComplete true true = true := by decide

example : catalogApprovalComplete true true = true := by decide
example : catalogApprovalComplete false true = false := by decide
```

</details>

> 第十三条　市、区人民政府应当定期组织防空袭演习，根据实际需要也可以临时组织防空袭演习。
> 防空袭演习方案由人民防空主管部门负责编制，报送同级人民政府和军事机关批准后组织实施。
> 人民防空主管部门应结合防空警报试鸣和城市防空袭演习，组织必要的人口疏散和平战转换演练，检验完善城市人口疏散和平战转换行动方案。

[第 13 条 · 程序性批准 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 程序性批准。演习方案组织实施前须取得同级政府和军事机关批准。 -/
def exercisePlanApproved (sameLevelGovernment sameLevelMilitary : Bool) : Bool :=
  sameLevelGovernment && sameLevelMilitary

theorem exercisePlanApprovedPositiveCase : exercisePlanApproved true true = true := by decide

example : exercisePlanApproved true true = true := by decide
example : exercisePlanApproved true false = false := by decide
```

</details>

> 第十四条　群众防空组织平时按照市区人口总数的千分之一至千分之三组建，战时根据防空袭的实际需要扩建。
> 群众防空组织由以下单位负责分别组建：
> （一）国有资产、建设、国土房管、城市管理、林业和园林、交通、水务、文化广电新闻出版等行政管理部门和供水、供电、燃气等企业按照各自职能组建抢险抢修队；
> （二）卫生、药品监督、民政、经贸等行政管理部门组建医疗救护队；
> （三）公安部门组建消防队和治安队；
> （四）环保、卫生、城市管理等行政管理部门和化工等企业组建防化防疫队；
> （五）气象部门组建气象服务保障队；
> （六）科技和信息化行政管理部门和基础电信运营企业组建通信队和信息防护队；
> （七）交通行政管理部门组建运输队；
> （八）交通、科技和信息化、水务等行政管理部门和能源、化工、电力等企业组建引偏诱爆队和伪装设障队；
> （九）教育、卫生等行政管理部门组建心理干预队；
> （十）人民防空主管部门组建人民防空工程平战转换队。
> 治安、消防专业队伍平时不另行组建，但应当制订战时组建、扩建和执行任务的方案。

[第 14 条 · 气象部门分工 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象部门分工。仅识别气象部门对气象服务保障队的组建职责。 -/
def weatherAgencyFormationDuty (weatherAgency weatherServiceTeam : Bool) : Bool :=
  weatherAgency && weatherServiceTeam

theorem weatherAgencyFormationDutyPositiveCase : weatherAgencyFormationDuty true true = true := by decide

example : weatherAgencyFormationDuty true true = true := by decide
example : weatherAgencyFormationDuty true false = false := by decide
```

</details>

> 第十五条　群众防空组织战时担负抢险抢修、医疗救护、防火灭火、防疫灭菌、消毒和消除沾染、保障通信联络、抢救人员和抢运物资、维护社会治安，积极配合城市防卫和要地防空作战，协助恢复战后生产、生活秩序和维护城市功能的运转等任务；平时积极协助防汛、防震等部门担负抢险救灾任务。

[第 15 条 · 平时救灾协助 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时救灾协助。平时协助防汛、防震等部门承担抢险救灾任务。 -/
def peacetimeDisasterAssistance (peacetime disasterRelief : Bool) : Bool :=
  peacetime && disasterRelief

theorem peacetimeDisasterAssistancePositiveCase : peacetimeDisasterAssistance true true = true := by decide

example : peacetimeDisasterAssistance true true = true := by decide
example : peacetimeDisasterAssistance false true = false := by decide
```

</details>

> 第十六条　群众防空组织的训练内容按照战时防空和平时防灾救灾的要求安排，平时由组建部门训练和管理。
> 群众防空组织平时应当纳入政府应急救援体系，参与防灾救灾工作；战时接受人民防空指挥机构的统一指挥。

[第 16 条 · 应急体系 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急体系。平时应当将群众组织纳入政府应急救援体系。 -/
def peacetimeEmergencySystemDuty (peacetime coveredOrganization : Bool) : Bool :=
  peacetime && coveredOrganization

theorem peacetimeEmergencySystemDutyPositiveCase : peacetimeEmergencySystemDuty true true = true := by decide

example : peacetimeEmergencySystemDuty true true = true := by decide
example : peacetimeEmergencySystemDuty false true = false := by decide
```

</details>

> 第十七条　群众防空组织成员在工作时间参与人民防空训练、演习的，其工资福利待遇应当照常发放，不得扣减。
> 群众防空组织成员在参与人民防空训练、演习时受到伤害的，享受国家、省和本市规定的工伤保险待遇，群众防空组织成员用人单位在其治疗期间应当照常发放工资福利待遇，不得扣减。

[第 17 条 · 工资福利 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L232)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资福利。成员在工作时间参加训练或演习时工资福利不得扣减。 -/
def ordinaryPayProtected (duringWork participated : Bool) : Bool :=
  duringWork && participated

theorem ordinaryPayProtectedPositiveCase : ordinaryPayProtected true true = true := by decide

example : ordinaryPayProtected true true = true := by decide
example : ordinaryPayProtected false true = false := by decide
```

</details>

> 第二十条　市人民防空主管部门依据国民经济和社会发展规划、城市总体规划以及土地利用总体规划编制本市人民防空工程建设规划，合理布局人民防空工程，经市发展改革、规划、国土房管行政管理部门审查后，由市人民防空主管部门报市人民政府审批，并由规划行政管理部门纳入城乡规划。
> 编制或者修改人民防空工程建设规划涉及空间布局和用地需求的，应当公示规划草案，征询公众意见，涉及国家秘密的事项除外。

[第 20 条 · 草案公示 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L246)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草案公示。编制或修改规划涉及空间布局或用地需求时，除保密事项外应公示并征求意见。 -/
def planningConsultationRequired (spatialLayout landDemand secret : Bool) : Bool :=
  (spatialLayout || landDemand) && !secret

theorem planningConsultationRequiredPositiveCase : planningConsultationRequired false true false = true := by decide

example : planningConsultationRequired false true false = true := by decide
example : planningConsultationRequired false true true = false := by decide
```

</details>

> 第二十二条　市、区人民防空主管部门应当根据人民防空工程建设规划，组织编制本级人民防空工程建设年度实施计划草案，经同级发展改革行政管理部门审核，并报同级人民政府审定后，按照国家规定报上级人民防空主管部门批准后实施。

[第 22 条 · 年度实施审批 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度实施审批。年度计划须经同级发展改革部门审核、同级政府审定及上级主管部门批准。 -/
def annualPlanApprovalsComplete (review sameLevelDetermination superiorApproval : Bool) : Bool :=
  review && sameLevelDetermination && superiorApproval

theorem annualPlanApprovalsCompletePositiveCase : annualPlanApprovalsComplete true true true = true := by decide

example : annualPlanApprovalsComplete true true true = true := by decide
example : annualPlanApprovalsComplete true true false = false := by decide
```

</details>

> 第二十三条　建设人民防空工程应当依法取得建设用地使用权。人民防空工程建设用地使用权可以与地表建设用地使用权一并设立，也可以在地下单独设立。
> 国土等行政管理部门应当按照人民防空工程建设规划的要求，保障人民防空工程及其出入口、相应的地面配套工程所需用地。人民防空指挥工程、公用的人员掩蔽工程和疏散干道以及医疗救护、物资储备等专用工程及其配套的必要出入通道、出入口、孔口、口部伪装房等所需用地，经市人民政府批准后，相关部门可以通过划拨方式取得建设用地使用权；其他人民防空工程的建设用地使用权应当通过出让方式取得。

[第 23 条 · 建设用地权利 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L273)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地权利。条文允许与地表使用权一并设立，也允许地下单独设立。 -/
def landRightModeListed (mode : Nat) : Bool :=
  decide (mode = 1 ∨ mode = 2)

theorem landRightModeListedPositiveCase : landRightModeListed 2 = true := by decide

example : landRightModeListed 2 = true := by decide
example : landRightModeListed 3 = false := by decide
```

</details>

> 第二十四条　依法由人民防空主管部门或者其他相关部门组织建设的人民防空工程，可以通过公开招标的方式由人民防空主管部门或者其他相关部门与企业事业单位、社会团体和个人以合作方式建设，涉及国家秘密的除外。
> 市人民政府应当加强对人民防空工程合作建设的监督管理，具体办法由市人民政府制定并向社会公布。

[第 24 条 · 合作建设管理 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L287)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作建设管理。市政府制定的合作建设具体办法应向社会公布。 -/
def cooperativeRulesPublished (cityFormulated publicDisclosure : Bool) : Bool :=
  cityFormulated && publicDisclosure

theorem cooperativeRulesPublishedPositiveCase : cooperativeRulesPublished true true = true := by decide

example : cooperativeRulesPublished true true = true := by decide
example : cooperativeRulesPublished true false = false := by decide
```

</details>

> 第二十五条　人民防空工程所有权归属的确定依据《中华人民共和国民法典》和有关法律、法规的规定，适用与建设用地使用权相一致的原则。人民防空工程可以依照有关规定办理产权登记。房地产登记部门应当根据建设工程规划报建和验收文件及其附图，在登记簿和附记栏注明人民防空工程。
> 权利人对人民防空工程行使权利应当遵守相关法律、法规的规定，不得损坏人民防空工程，不得妨碍平战转换。

[第 25 条 · 登记记载 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L301)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记记载。登记部门应同时在登记簿和附记栏注明相关工程。 -/
def registrationAnnotationComplete (register notes : Bool) : Bool :=
  register && notes

theorem registrationAnnotationCompletePositiveCase : registrationAnnotationComplete true true = true := by decide

example : registrationAnnotationComplete true true = true := by decide
example : registrationAnnotationComplete true false = false := by decide
```

</details>

> 第二十六条　规划要求新建人民防空工程与相邻在建或者已建地下工程相连通的，建设单位应当按照规划要求连通，相邻地下工程所有权人和其他相关权利人应当提供必要的便利。
> 新建人民防空工程与相邻地下工程连通，不得危及相邻地下工程建筑结构安全，不得对相邻地下工程所有权人和其他相关权利人权益造成损害。

[第 26 条 · 相邻工程权益 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L315)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相邻工程权益。依法实施连通时须保护相邻工程建筑结构及相关权利人权益。 -/
def connectionRespectsNeighborRights (structureSafe rightsPreserved : Bool) : Bool :=
  structureSafe && rightsPreserved

theorem connectionRespectsNeighborRightsPositiveCase : connectionRespectsNeighborRights true true = true := by decide

example : connectionRespectsNeighborRights true true = true := by decide
example : connectionRespectsNeighborRights true false = false := by decide
```

</details>

> 第二十七条　民用建筑的新建、扩建以及涉及人民防空工程的改建，应当按照以下规定同步配套修建防空地下室：
> （一）十层以上或者基础埋置深度三米以上的民用建筑，应当按照不低于地面首层建筑面积修建防空地下室；
> （二）除第（一）项规定以外的其他民用建筑，地面建筑总面积在两千平方米以上的，应当按照地面总建筑面积的百分之五修建防空地下室。
> 开发区、工业园区、保税区等各类经济功能区和重要经济目标区内除前款第（一）项规定以外的民用建筑，且属于相同建设单位的，可以按照一次性规划地面总建筑面积的百分之五集中修建防空地下室。
> 民用建筑防空地下室应当按照国家、省、市规定的标准同步修建。

[第 27 条 · 民用建设项目行政责任节选 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L555)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用建设项目行政责任节选。民用建筑新改扩建属规定适用项目时，须同步配套建设并符合国家省市标准。 -/
def civilBuildingCompanionFacilityCompliance (coveredCivilConstruction applicableConstructionDuty companionFacilityBuiltConcurrently followsNationalProvincialAndMunicipalStandards : Bool) : Bool :=
  !(coveredCivilConstruction && applicableConstructionDuty) || (companionFacilityBuiltConcurrently && followsNationalProvincialAndMunicipalStandards)
theorem civilBuildingCompanionFacilityComplianceRequired (companionFacilityBuiltConcurrently followsNationalProvincialAndMunicipalStandards : Bool) :
    civilBuildingCompanionFacilityCompliance true true companionFacilityBuiltConcurrently followsNationalProvincialAndMunicipalStandards = true ↔ companionFacilityBuiltConcurrently = true ∧ followsNationalProvincialAndMunicipalStandards = true := by
  simp [civilBuildingCompanionFacilityCompliance, Bool.and_eq_true]
example : civilBuildingCompanionFacilityCompliance true true true true = true := by decide
example : civilBuildingCompanionFacilityCompliance true true false true = false := by decide
```

</details>

> 第二十八条　地下交通干线、地下过街隧道和地下管线综合管沟等地下空间应当按照人民防空的有关规定和要求设防。其他单建式地下空间，按照人民防空工程规范标准修建的面积比例不得低于总建筑面积的百分之五十。

[第 28 条 · 地下空间项目行政责任节选 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L572)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间项目行政责任节选。地下交通干线、过街隧道、地下综合管沟及相关单建空间均需按对应的法定要求审查合规。 -/
def undergroundSpaceRegulatoryCompliance (coveredUndergroundSpace followsApplicableCivilDefenseRequirements : Bool) : Bool :=
  !(coveredUndergroundSpace) || (followsApplicableCivilDefenseRequirements)
theorem undergroundSpaceRegulatoryComplianceRequired (followsApplicableCivilDefenseRequirements : Bool) :
    undergroundSpaceRegulatoryCompliance true followsApplicableCivilDefenseRequirements = true ↔ followsApplicableCivilDefenseRequirements = true := by
  simp [undergroundSpaceRegulatoryCompliance]
example : undergroundSpaceRegulatoryCompliance true true = true := by decide
example : undergroundSpaceRegulatoryCompliance true false = false := by decide
```

</details>

> 第二十九条　对一次规划、分期建设的民用建筑项目，应当在各期同步建设相应面积的防空地下室，但是前期多建的防空地下室面积可以在同一项目的后期建设中抵扣。

[第 29 条 · 面积抵扣 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L329)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面积抵扣。同一项目后期可抵扣前期多建的面积。 -/
def earlierSurplusCanOffset (sameProject laterPhase priorSurplus : Bool) : Bool :=
  sameProject && laterPhase && priorSurplus

theorem earlierSurplusCanOffsetPositiveCase : earlierSurplusCanOffset true true true = true := by decide

example : earlierSurplusCanOffset true true true = true := by decide
example : earlierSurplusCanOffset false true true = false := by decide
```

</details>

> 第三十一条　市人民防空主管部门对符合本规定第三十条规定情形的民用建筑，按照以下规定减免防空地下室易地建设费：
> （一）幼儿园、学校教学楼、养老院以及为残疾人修建的生活服务设施等民用建筑，减半收取；
> （二）中、小学的校舍安全工程，予以免收；
> （三）廉租住房和经济适用住房建设、棚户区改造、旧住宅区整治，予以免收；
> （四）临时民用建筑和不增加面积的危房翻新改造商品住宅项目，予以免收；
> （五）因遭受水灾、火灾或者其他不可抗拒的灾害造成损坏后按原面积修复的民用建筑，予以免收；
> （六）国家、省关于防空地下室易地建设费减免的其他情形。
> 除前款规定外，市人民防空主管部门不得减免任何单位和个人应缴纳的防空地下室易地建设费。

[第 31 条 · 费用免收 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L342)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用免收。满足第三十条前提的中小学校舍安全工程免收易地建设费。 -/
def schoolSafetyProjectFeeWaived (articleThirtyApplies schoolSafetyProject : Bool) : Bool :=
  articleThirtyApplies && schoolSafetyProject

theorem schoolSafetyProjectFeeWaivedPositiveCase : schoolSafetyProjectFeeWaived true true = true := by decide

example : schoolSafetyProjectFeeWaived true true = true := by decide
example : schoolSafetyProjectFeeWaived false true = false := by decide
```

</details>

> 第三十九条　在战时或者紧急状态下，人民防空工程由人民防空主管部门统一调配使用，任何单位和个人应当服从，不得阻挠和干涉。

[第 39 条 · 紧急行政调配 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L362)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急行政调配。紧急状态下由人民防空主管部门统一调配使用。 -/
def emergencyAssignmentAuthority (emergency competentAgency : Bool) : Bool :=
  emergency && competentAgency

theorem emergencyAssignmentAuthorityPositiveCase : emergencyAssignmentAuthority true true = true := by decide

example : emergencyAssignmentAuthority true true = true := by decide
example : emergencyAssignmentAuthority true false = false := by decide
```

</details>

> 第四十条　人民防空工程的所有权人是人民防空工程平时维护管理责任人。人民防空工程的所有权人委托使用人、物业服务企业或者其他管理人进行维护管理的，其委托的使用人、物业服务企业或者其他管理人是人民防空工程平时维护管理责任人。
> 政府投资建设的人民防空工程，由组织建设的部门负责维护管理，组织建设的部门可以依法委托专门机构负责维护管理。

[第 40 条 · 政府投资工程养护 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L375)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资工程养护。政府投资工程由组织建设的部门负责，亦可依法委托专门机构。 -/
def publicMaintenanceAssignmentValid (constructionAgency lawfulSpecialistDelegation : Bool) : Bool :=
  constructionAgency || lawfulSpecialistDelegation

theorem publicMaintenanceAssignmentValidPositiveCase : publicMaintenanceAssignmentValid false true = true := by decide

example : publicMaintenanceAssignmentValid false true = true := by decide
example : publicMaintenanceAssignmentValid false false = false := by decide
```

</details>

> 第四十三条　人民防空主管部门应当对人民防空工程平时维护管理责任人的维护管理工作提供必要的指导和免费培训，并定期对人民防空工程、设施进行巡查，督促维护管理责任人做好平时的维护管理工作，发现问题的，应当责令相关的维护管理责任人及时整改。

[第 43 条 · 整改程序 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L389)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 整改程序。巡查发现问题时，主管部门应责令维护管理责任人整改。 -/
def maintenanceCorrectionRequired (inspection problemFound : Bool) : Bool :=
  inspection && problemFound

theorem maintenanceCorrectionRequiredPositiveCase : maintenanceCorrectionRequired true true = true := by decide

example : maintenanceCorrectionRequired true true = true := by decide
example : maintenanceCorrectionRequired true false = false := by decide
```

</details>

> 第四十四条　人民防空工程及口部围护工程结构外边线外侧三米区域，是人民防空工程和设施的安全保护范围。
> 人民防空工程位于软土、砂土、溶洞、高含水率等特殊地质地段的，或者在建成后发现存在上述地质状况影响安全使用的，由市人民防空主管部门组织论证并征求规划行政管理部门意见后，可以适当扩大人民防空工程的安全保护范围。
> 在人民防空工程用地地面投影范围、人民防空工程口部通道以及安全保护范围内修建各类建（构）筑物的，规划行政管理部门在审批时，应当征求人民防空主管部门的意见。

[第 44 条 · 规划审批征求意见 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L402)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划审批征求意见。条文所列地点的建构筑物在审批时，规划部门应征求主管部门意见。 -/
def planningOpinionRequired (inCoveredArea planningApproval : Bool) : Bool :=
  inCoveredArea && planningApproval

theorem planningOpinionRequiredPositiveCase : planningOpinionRequired true true = true := by decide

example : planningOpinionRequired true true = true := by decide
example : planningOpinionRequired true false = false := by decide
```

</details>

> 第四十五条　人民防空工程平时维护管理责任人应当按照下列要求做好防洪排涝工作：
> （一）气象部门发布暴雨预警后，应当加强值班和检查，发现险情应当及时处理；
> （二）定期组织防汛演练；
> （三）汛期应当按照防汛预案的要求运行，并服从防汛指挥机构的调度指令；
> （四）执行国家、省、市有关人民防空工程防汛管理的其他规定。

[第 45 条 · 防汛值班 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L417)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防汛值班。气象部门发布暴雨预警后，维护管理责任人应加强值班及检查。 -/
def rainWarningDutiesMet (enhancedStaffing enhancedInspections : Bool) : Bool :=
  enhancedStaffing && enhancedInspections

theorem rainWarningDutiesMetPositiveCase : rainWarningDutiesMet true true = true := by decide

example : rainWarningDutiesMet true true = true := by decide
example : rainWarningDutiesMet true false = false := by decide
```

</details>

> 第四十六条　任何单位或者个人不得从事下列行为：
> （一）在人民防空工程安全保护范围内进行爆破、采石、取土、伐木、钻探、打桩、穿锚、挖洞等；
> （二）向人民防空工程内排放废水、废气或者倾倒废弃物；
> （三）毁坏或者擅自占用、堵塞人民防空工程及其出入口、口部管理用房、连接通道；
> （四）在人民防空工程内生产或者储存易燃、易爆、剧毒、放射性和腐蚀性等有害物品；
> （五）破坏防护门、密闭门等专用设备和供电、通风、给排水系统等人民防空设施；
> 其他危害人民防空工程和设施安全或者降低防护能力和使用效能的行为。

[第 46 条 · 废弃物管理 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L434)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃物管理。向工程内排放废水废气或倾倒废弃物适用明文禁令。 -/
def disposalProhibited (wastewater exhaust dumpedWaste : Bool) : Bool :=
  wastewater || exhaust || dumpedWaste

theorem disposalProhibitedPositiveCase : disposalProhibited false false true = true := by decide

example : disposalProhibited false false true = true := by decide
example : disposalProhibited false false false = false := by decide
```

</details>

> 第四十九条　市、区人民防空主管部门应当根据城市总体规划，会同科技和信息化等行政管理部门和电信等相关单位编制本级人民防空信息保障体系建设规划，报本级人民政府批准后实施。
> 前款所称人民防空信息保障体系包括通信保障系统、防空警报系统、指挥信息系统、空情报知系统等。

[第 49 条 · 计划批准 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L453)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划批准。信息保障体系建设规划报本级政府批准后实施。 -/
def informationPlanMayProceed (approved sameLevelGovernment : Bool) : Bool :=
  approved && sameLevelGovernment

theorem informationPlanMayProceedPositiveCase : informationPlanMayProceed true true = true := by decide

example : informationPlanMayProceed true true = true := by decide
example : informationPlanMayProceed true false = false := by decide
```

</details>

> 第五十条　人民防空主管部门及其委托的专门机构负责同级人民防空信息保障体系的建设和管理工作，建立人民防空信息保障体系安全防护制度，提高人民防空信息保障体系的安全防护能力和水平。

[第 50 条 · 建设管理主体 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L467)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设管理主体。主管部门及其委托的专门机构属于本条确定的建设管理主体。 -/
def informationAdministrationAssigned (competentAgency delegatedSpecialist : Bool) : Bool :=
  competentAgency || delegatedSpecialist

theorem informationAdministrationAssignedPositiveCase : informationAdministrationAssigned false true = true := by decide

example : informationAdministrationAssigned false true = true := by decide
example : informationAdministrationAssigned false false = false := by decide
```

</details>

> 第五十六条　人民防空工程平时维护管理责任人违反本规定第四十一条、第四十二条规定，未履行维护管理义务或者维护管理未达到规定要求，由人民防空主管部门责令改正。

[第 56 条 · 维护管理整改 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L480)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理整改。未履行维护管理义务或者维护管理未达要求的，由主管部门责令改正。 -/
def maintenanceViolationTriggersCorrection (performed meetsRequirements : Bool) : Bool :=
  !performed || !meetsRequirements

theorem maintenanceViolationTriggersCorrectionPositiveCase : maintenanceViolationTriggersCorrection true false = true := by decide

example : maintenanceViolationTriggersCorrection true false = true := by decide
example : maintenanceViolationTriggersCorrection true true = false := by decide
```

</details>

> 第五十七条　人民防空主管部门或者相关行政管理部门及其工作人员有下列行为之一的，由上级行政机关或者有关部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）违反本规定第十九条规定，人民防空主管部门未对群众防空组织的组建和开展活动提供指导和支持，或者未组织开展各种训练和综合演练的；
> （二）违反本规定第三十条第三款规定，人民防空主管部门未按规定使用防空地下室易地建设费的；
> （三）违反本规定第三十一条第二款规定，人民防空主管部门减免防空地下室易地建设费的；
> （四）违反本规定第三十二条第二款规定，规划行政管理部门对未经人民防空主管部门审核的民用建筑的新建、扩建或者涉及人民防空工程的改建核发建设工程规划许可证的；
> （五）违反本规定第三十四条第二款规定，建设行政管理部门对人民防空工程施工图设计文件未经审查或者审查不合格的建设项目核发建筑工程施工许可证的；
> （六）违反本规定第三十六条第二款规定，人民防空主管部门未在规定期限内出具人民防空工程专项验收备案证明的；
> （七）违反本规定第四十三条规定，人民防空主管部门未对人民防空工程、设施的平时维护管理进行定期巡查的；
> 其他违反本规定的行为。

[第 57 条 · 行政责任 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L493)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任。未在规定期限出具专项验收备案证明的，由上级行政机关或有关部门责令改正并通报批评。 -/
def lateFilingTriggersCorrection (certificateRequired providedOnTime : Bool) : Bool :=
  certificateRequired && !providedOnTime

theorem lateFilingTriggersCorrectionPositiveCase : lateFilingTriggersCorrection true false = true := by decide

example : lateFilingTriggersCorrection true false = true := by decide
example : lateFilingTriggersCorrection true true = false := by decide
```

</details>

> 第五十八条　本规定中下列用语的含义：
> （一）人民防空工程：指为保障战时人员与物资掩蔽、医疗救护、人民防空指挥等单独修建的地下防护建筑及其附属设施和结合地面民用建筑修建的防空地下室。
> （二）专业装备器材：指有关部门或者单位为履行日常职能所需的专用装备器材，如消防装备器材、医疗救援装备器材、警用装备器材、抗洪装备器材、工程装备器材等。
> （三）防空疏散：指在发生空袭时，为了避免和减少损失采取的人员转移和物资搬迁行动，主要包括城市人口疏散和重要物资疏散。
> （四）民用建筑：指除工业生产厂房及生产性配套设施外的居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑。
> （五）基础埋置深度：指从室外设计地面至基础底面的垂直距离。

[第 58 条 · 民用建筑定义 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L514)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用建筑定义。条文明列居住、机关办公及商业等公共建筑，并排除工业生产厂房和生产性配套设施。 -/
def statutoryCivilBuilding (listedBuilding industrialProductionFacility : Bool) : Bool :=
  listedBuilding && !industrialProductionFacility

theorem statutoryCivilBuildingPositiveCase : statutoryCivilBuilding true false = true := by decide

example : statutoryCivilBuilding true false = true := by decide
example : statutoryCivilBuilding true true = false := by decide
```

</details>

> 第五十九条　本规定自2014年2月1日起施行。

[第 59 条 · 何时开始施行 · 查看 Lean 形式化](广州市人民防空管理规定.lean#L532)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。日期按年月日顺序编码，起点为2014年2月1日，前一日未到原文施行日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def originalCommencementReached (date : Nat) : Bool :=
  decide (20140201 ≤ date)

theorem originalCommencementReachedPositiveCase : originalCommencementReached 20140201 = true := by decide

example : originalCommencementReached 20140201 = true := by decide
example : originalCommencementReached 20140131 = false := by decide
```

</details>

### [广州市传统风貌建筑保护规定](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a)

索引公布日 2023-06-13，施行日 2023-07-01。

> 第一条　为了加强传统风貌建筑保护与利用，传承中华优秀历史文化，推动实现老城市新活力、"四个出新出彩"，根据有关法律法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广州市传统风貌建筑保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。识别加强传统风貌建筑保护与利用并传承历史文化的目的。 -/
def statesTraditionalBuildingAims (protectAndUse preserveCulture : Bool) : Bool :=
  protectAndUse && preserveCulture

theorem statesTraditionalBuildingAimsPositiveCase : statesTraditionalBuildingAims true true = true := by decide

example : statesTraditionalBuildingAims true true = true := by decide
example : statesTraditionalBuildingAims false true = false := by decide
```

</details>

### [广州市供水用水条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7)

索引公布日 2019-04-18，施行日 2019-10-01。

> 第十五条　供水设施竣工后，建设单位应当按照国家和地方规定的建设工程施工质量验收标准、技术规范，组织勘察单位、设计单位、施工单位、监理单位、供水单位等进行联合验收。
> 供水设施使用不符合国家、地方规定的质量验收标准以及技术规范的建设材料，或者住宅项目配建的供水设施不符合"一户一表、水表出户"要求的，验收时应当认定为不合格。
> 供水设施未经验收或者验收不合格的，不得投入使用。
> 供水、住房和城乡建设等行政管理部门发现建设单位在竣工验收过程中，有违反国家或者地方建设工程施工质量验收标准、技术规范行为的，应当重新组织验收。
> 供水设施竣工验收后，建设单位应当自验收合格之日起十个工作日内，将竣工验收资料报送所在地的区供水行政主管部门备案，并在六个月内向所在地的区建设档案管理部门报送建设工程竣工档案。
> 3.  供水设施保护与管理

[第 15 条 · 第三、第五款 · 查看 Lean 形式化](广州市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三、第五款。供水设施投入使用及竣工备案、档案报送的验收条件与期限 -/
inductive WaterAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def facilityMayEnterService (acceptance : WaterAcceptance) : Prop :=
  acceptance = .passed

def filingWithinWaterDeadline (elapsedWorkingDays : Nat) : Prop :=
  elapsedWorkingDays ≤ 10

def archiveWithinWaterDeadline (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 6

theorem unacceptedFacilityCannotEnterService :
    ¬ facilityMayEnterService .pending := by
  unfold facilityMayEnterService
  decide

example : facilityMayEnterService .passed ∧
    filingWithinWaterDeadline 10 ∧ archiveWithinWaterDeadline 6 := by
  unfold facilityMayEnterService filingWithinWaterDeadline archiveWithinWaterDeadline
  decide

example : ¬ facilityMayEnterService .failed ∧
    ¬ filingWithinWaterDeadline 11 ∧ ¬ archiveWithinWaterDeadline 7 := by
  unfold facilityMayEnterService filingWithinWaterDeadline archiveWithinWaterDeadline
  decide
```

</details>

> 第五十二条　在公共供水设施不能提供服务的偏远农村地区，各级人民政府应当组织勘探水源，采取打井、修渠、建蓄水井等多种措施，建设农村集中式供水设施，但条件不具备的除外。
> 供水行政主管部门应当会同发展改革、财政、公安、住房和城乡建设、卫生健康、生态环境等行政管理部门，按照供水专项规划的要求，制定农村集中式供水设施建设方案，报同级人民政府批准后组织实施。
> 鼓励社会各方投资、捐资建设农村集中式供水设施。

[第 52 条 · 第一款 · 查看 Lean 形式化](广州市供水用水条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。公共供水不能覆盖的偏远农村地区，具备条件时政府应组织建设集中式供水设施 -/
def ruralConstructionDuty (remote publicServiceAvailable conditionsMet : Bool) : Prop :=
  remote = true ∧ publicServiceAvailable = false ∧ conditionsMet = true

theorem noRuralConstructionDutyWithoutConditions (remote available : Bool) :
    ¬ ruralConstructionDuty remote available false := by
  intro duty
  exact Bool.noConfusion duty.2.2

example : ruralConstructionDuty true false true := by
  unfold ruralConstructionDuty
  decide
example : ¬ ruralConstructionDuty true true true := by
  unfold ruralConstructionDuty
  decide
```

</details>

> 第五十三条　政府投资的农村集中式供水设施由所在地的区人民政府委托专业机构进行日常维护、管理，其维护、管理费在水费收入中列支，不足部分，纳入区人民政府财政预算予以解决。
> 社会投资、捐资的农村集中式供水设施由投资建设主体确定运行和维护方式。

[第 53 条 · 全条 · 查看 Lean 形式化](广州市供水用水条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。政府投资由所在地的区政府委托专业机构运维，水费不足由区级预算补足。社会投资或捐资由投资建设主体决定运维方式 -/
inductive RuralInvestment where
  | government | socialContribution

inductive RuralMaintenanceArrangement where
  | districtCommissionsProfessionalBody | investorDeterminesMethod
  deriving DecidableEq

def ruralMaintenanceArrangement (investment : RuralInvestment) :
    RuralMaintenanceArrangement :=
  match investment with
  | .government => .districtCommissionsProfessionalBody
  | .socialContribution => .investorDeterminesMethod

def districtMaintenanceShortfall (expense feeIncome : Nat) : Nat :=
  expense - feeIncome

theorem noDistrictShortfallWhenFeesCoverCost (expense feeIncome : Nat)
    (covered : expense ≤ feeIncome) : districtMaintenanceShortfall expense feeIncome = 0 :=
  Nat.sub_eq_zero_of_le covered

example : ruralMaintenanceArrangement .government = .districtCommissionsProfessionalBody ∧
    districtMaintenanceShortfall 100 90 = 10 := by decide

example : ruralMaintenanceArrangement .socialContribution ≠ .districtCommissionsProfessionalBody := by decide
```

</details>

> 第七十五条　本条例规定的"日"是以自然日计算，包括法定节假日；"工作日"不包括法定节假日。

[第 75 条 · 全文 · 查看 Lean 形式化](广州市供水用水条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。“日”按自然日计算含法定节假日，“工作日”排除法定节假日。 -/
def waterDeadlineDay75 (calendarDayTerm workingDayTerm statutoryHoliday : Bool) : Bool := calendarDayTerm || (workingDayTerm && !statutoryHoliday)
theorem waterDeadlineDay75Positive : waterDeadlineDay75 true false false = true := rfl
example : waterDeadlineDay75 true false false = true := rfl
example : waterDeadlineDay75 false true true = false := rfl
```

</details>

### [广州市供用电条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622)

索引公布日 2023-04-12，施行日 2023-05-01。

> 第一条　为了加强本市供电设施规划、建设、管理与保护，维护供用电秩序，保障供电企业和用户的合法权益，优化电力营商环境，推动本市经济社会高质量发展，依据《[中华人民共和国电力法](https://law.wkinfo.com.cn/document/show?collection=legislation&aid=MTAxMDAxMTQ2MDc=&language=中文)》《电力设施保护条例》《电力供应与使用条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 供用电条例的立法目的 · 查看 Lean 形式化](广州市供用电条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供用电条例的立法目的。列举条文明确提出的供用电治理目的。 -/
inductive PolicyObjective where
  | facilityGovernance | supplyOrder | rightsProtection | businessEnvironment | highQualityDevelopment | parkingManagement

def isStatedPurpose : PolicyObjective → Bool
  | .facilityGovernance | .supplyOrder | .rightsProtection | .businessEnvironment | .highQualityDevelopment => true
  | .parkingManagement => false

theorem statedPurposeBoundary :
    isStatedPurpose .facilityGovernance = true ∧ isStatedPurpose .parkingManagement = false := by decide

example : isStatedPurpose .supplyOrder = true := by decide
example : isStatedPurpose .parkingManagement = false := by decide
```

</details>

### [广州市依法行政条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4)

索引公布日 2022-08-13，施行日 2022-10-01。

> 第六条　依法行政工作实行行政首长负责制，行政首长是本行政区域或者本部门依法行政工作的第一责任人。

[第 6 条 · 第一责任人 · 查看 Lean 形式化](广州市依法行政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一责任人。行政首长对本行政区域或本部门的依法行政工作负第一责任。 -/
def chiefFirstResponsibilityRule (administrativeChief ownTerritory ownDepartment : Bool) : Bool := administrativeChief && (ownTerritory || ownDepartment)

theorem chiefFirstResponsibility (administrativeChief ownTerritory ownDepartment : Bool) : chiefFirstResponsibilityRule administrativeChief ownTerritory ownDepartment = true ↔ administrativeChief = true ∧ (ownTerritory = true ∨ ownDepartment = true) := by
  simp [chiefFirstResponsibilityRule, Bool.and_eq_true, Bool.or_eq_true]

example : chiefFirstResponsibilityRule true false true = true := by decide
example : chiefFirstResponsibilityRule true false false = false := by decide
```

</details>

> 第三十三条　市、区人民政府行政管理部门、镇人民政府、街道办事处以及法律法规授权的组织的重大行政决策的作出和调整程序，参照本条例有关市、区人民政府重大行政决策的规定执行，法定程序包括公众参与、专家论证、风险评估、合法性审查和集体讨论决定等环节。

[第 33 条 · 重大行政决策程序 · 查看 Lean 形式化](广州市依法行政条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大行政决策程序。指定主体作出或调整重大行政决策时，参照市区政府的相关规定，程序包括所列五个环节。 -/
def majorDecisionProcedureRule (coveredBody majorDecisionMadeOrAdjusted referenceApplied publicParticipation expertDeliberation riskAssessment legalityReview collectiveDecision : Bool) : Bool := coveredBody && majorDecisionMadeOrAdjusted && referenceApplied && publicParticipation && expertDeliberation && riskAssessment && legalityReview && collectiveDecision

theorem majorDecisionProcedure (coveredBody majorDecisionMadeOrAdjusted referenceApplied publicParticipation expertDeliberation riskAssessment legalityReview collectiveDecision : Bool) : majorDecisionProcedureRule coveredBody majorDecisionMadeOrAdjusted referenceApplied publicParticipation expertDeliberation riskAssessment legalityReview collectiveDecision = true ↔ coveredBody = true ∧ majorDecisionMadeOrAdjusted = true ∧ referenceApplied = true ∧ publicParticipation = true ∧ expertDeliberation = true ∧ riskAssessment = true ∧ legalityReview = true ∧ collectiveDecision = true := by
  simp [majorDecisionProcedureRule, Bool.and_eq_true, and_assoc]

example : majorDecisionProcedureRule true true true true true true true true = true := by decide
example : majorDecisionProcedureRule true true true true true true true false = false := by decide
```

</details>

### [广州市公共休闲场地安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0)

索引公布日 2023-12-07，施行日 2024-01-01。

> 第一条　为了保障公共休闲场地公众人身安全，提供文明、舒适、安全的休闲环境，以“绣花”功夫提升城市精细化管理水平，根据有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 公共休闲场地规定的立法目的 · 查看 Lean 形式化](广州市公共休闲场地安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共休闲场地规定的立法目的。列举条文所载的公众人身安全、休闲环境和精细化管理目的。 -/
inductive PolicyObjective where
  | publicPersonalSafety | civilComfortableSafeLeisure | refinedUrbanManagement | parkingManagement

def isStatedPurpose : PolicyObjective → Bool
  | .publicPersonalSafety | .civilComfortableSafeLeisure | .refinedUrbanManagement => true
  | .parkingManagement => false

theorem statedPurposeBoundary :
    isStatedPurpose .publicPersonalSafety = true ∧ isStatedPurpose .parkingManagement = false := by decide

example : isStatedPurpose .civilComfortableSafeLeisure = true := by decide
example : isStatedPurpose .parkingManagement = false := by decide
```

</details>

### [广州市公园条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第十三条　在已经审定建设工程设计方案总平面图的公园内，建设用于休憩的亭、台、廊、榭、景观水池、无上盖游泳池、雕塑和园林小品、大门、门卫房、厕所等非经营性的建（构）筑物，可以免于申领建设工程规划许可证，但是应当根据市容环境卫生标准和相关主管部门的要求进行建设。

[第 13 条 · 许可豁免及建设义务 · 查看 Lean 形式化](广州市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可豁免及建设义务。总平面图经审定、属于规定类型且非经营性的公园建构筑物可免申领工程规划许可证，仍应遵守市容环境卫生标准与主管部门要求 -/
def parkPlanningPermitExempt (layoutApproved listedType commercial : Bool) : Prop :=
  layoutApproved = true ∧ listedType = true ∧ commercial = false

def exemptParkConstructionCompliant
    (layoutApproved listedType commercial sanitationMet agencyRequirementsMet : Bool) : Prop :=
  parkPlanningPermitExempt layoutApproved listedType commercial ∧
    sanitationMet = true ∧ agencyRequirementsMet = true

theorem commercialParkStructureNotExempt (layoutApproved listedType : Bool) :
    ¬ parkPlanningPermitExempt layoutApproved listedType true := by
  intro exemption
  exact Bool.noConfusion exemption.2.2

example : exemptParkConstructionCompliant true true false true true := by
  unfold exemptParkConstructionCompliant parkPlanningPermitExempt
  decide
example : ¬ exemptParkConstructionCompliant true true false false true := by
  unfold exemptParkConstructionCompliant parkPlanningPermitExempt
  decide
```

</details>

> 第三十六条　公园内禁止车辆进入停车场以外的区域，但下列车辆除外：
> （一）老、幼、病、残者专用的非机动车；
> （二）公园内专用蓄电池观光车辆；
> （三）公园内施工、养护等作业车辆；
> （四）执行公务的公安、消防、救护、抢险等车辆。
> 设有自行车道的公园，应当允许未安装动力装置的自行车进入。
> 准许进入公园的车辆，应当按照公园管理机构规定的速度和路线行驶，在指定的地点停放，停放时必须熄火，但执行紧急任务的公务车辆除外。

[第 36 条 · 全条 · 查看 Lean 形式化](广州市公园条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。分别规定停车场外准入例外、自行车准入及车辆获准入园后的行驶、停放条件 -/
inductive ParkVehicle where
  | dedicatedNonMotor | parkBatteryTour | parkWork | officialDuty
  | unpoweredBicycle | other

def parkVehicleAllowedOutsideParking (vehicle : ParkVehicle) (bikeLane : Bool) : Bool :=
  match vehicle with
  | .dedicatedNonMotor | .parkBatteryTour | .parkWork | .officialDuty => true
  | .unpoweredBicycle => bikeLane
  | .other => false

def admittedParkVehicleCompliant (speedMet routeMet designatedParking
    engineOff emergencyOfficialDuty : Bool) : Prop :=
  speedMet = true ∧ routeMet = true ∧ designatedParking = true ∧
    (engineOff = true ∨ emergencyOfficialDuty = true)

theorem unpoweredBicycleAllowedWithLane :
    parkVehicleAllowedOutsideParking .unpoweredBicycle true = true := rfl

example : admittedParkVehicleCompliant true true true false true := by
  unfold admittedParkVehicleCompliant
  decide
example : parkVehicleAllowedOutsideParking .unpoweredBicycle false = false ∧
    ¬ admittedParkVehicleCompliant true true true false false := by
  unfold admittedParkVehicleCompliant
  decide
```

</details>

> 第五十七条　违反本条例第三十七条规定，携带犬只进入犬只禁入的公园的，由公安机关责令改正，可以并处五十元以上二百元以下罚款；携带其他宠物进入宠物禁入的公园的，由园林行政主管部门给予警告，责令改正，可以并处五十元以上二百元以下罚款。

[第 57 条 · 全条 · 查看 Lean 形式化](广州市公园条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。对违反第三十七条的两类入园行为，按宠物类别确定责令改正的机关及警告措施，均可并处同一幅度罚款 -/
inductive ProhibitedParkPetEntry where
  | dog | otherPet

inductive ParkPetAuthority where
  | publicSecurity | gardenAdministration
  deriving DecidableEq

def parkPetCorrectionAndWarning (entry : ProhibitedParkPetEntry) : ParkPetAuthority × Bool :=
  match entry with
  | .dog => (.publicSecurity, false)
  | .otherPet => (.gardenAdministration, true)

def mayAddParkPetFine (_entry : ProhibitedParkPetEntry) (yuan : Nat) : Prop :=
  50 ≤ yuan ∧ yuan ≤ 200

theorem parkPetFineRangeSameForBothViolations (yuan : Nat) :
    mayAddParkPetFine .dog yuan ↔ mayAddParkPetFine .otherPet yuan := Iff.rfl

example : parkPetCorrectionAndWarning .otherPet = (.gardenAdministration, true) ∧
    mayAddParkPetFine .otherPet 200 := by
  unfold mayAddParkPetFine
  decide
example : parkPetCorrectionAndWarning .dog = (.publicSecurity, false) ∧
    ¬ mayAddParkPetFine .dog 201 := by
  unfold mayAddParkPetFine
  decide
```

</details>

### [广州市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843)

索引公布日 2015-12-23。

> 第十一条　严格管理区内个人养犬的，每户限养一只。
> 母犬繁殖幼犬的，养犬人应当在幼犬出生三个月内按照本条例第三十四条的规定处理超过前款规定数量的犬只。

[第 11 条 · 全条 · 查看 Lean 形式化](广州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。严格管理区内个人饲养每户一只，母犬繁殖造成超额时须在幼犬出生后三个月内按第三十四条处理 -/
def strictHouseholdDogLimitMet (dogCount : Nat) : Prop :=
  dogCount ≤ 1

def mustDisposeOfPuppyRelatedExcess (motherGaveBirth : Bool) (dogCount : Nat) : Prop :=
  motherGaveBirth = true ∧ 1 < dogCount

def puppyDisposalWithinDeadline (monthsSinceBirth : Nat) : Prop :=
  monthsSinceBirth ≤ 3

theorem oneDogCreatesNoPuppyDisposalDuty (motherGaveBirth : Bool) :
    ¬ mustDisposeOfPuppyRelatedExcess motherGaveBirth 1 := by
  intro duty
  exact (Nat.lt_irrefl 1) duty.2

example : strictHouseholdDogLimitMet 1 ∧
    mustDisposeOfPuppyRelatedExcess true 3 ∧ puppyDisposalWithinDeadline 3 := by
  unfold strictHouseholdDogLimitMet mustDisposeOfPuppyRelatedExcess puppyDisposalWithinDeadline
  decide

example : ¬ strictHouseholdDogLimitMet 2 ∧ ¬ puppyDisposalWithinDeadline 4 := by
  unfold strictHouseholdDogLimitMet puppyDisposalWithinDeadline
  decide
```

</details>

> 第十八条　在严格管理区内养犬应当缴纳养犬管理费。
> 养犬管理费的征收标准为每只犬第一年五百元，第二年起每年三百元。
> 盲人饲养导盲犬只、肢体重残人士饲养扶助犬只的，免缴养犬管理费；饲养绝育犬只的，从犬只绝育的下年起免缴两年养犬管理费。
> 养犬管理费由区公安机关在办理登记或者登记续期时征收，上缴市级财政，实行收支两条线管理；养犬行政管理工作以及相关服务所需经费，列入财政预算。

[第 18 条 · 前两款及第三款首项 · 查看 Lean 形式化](广州市养犬管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款及第三款首项。严格管理区内逐犬按第一年五百元、以后每年三百元征收，盲人饲养的导盲犬及肢体重残人士饲养的扶助犬免费 -/
inductive DogFeeYear where
  | first | later

def basicAnnualDogFee (strictZone eligibleAssistanceDog : Bool) (year : DogFeeYear) : Nat :=
  if strictZone && !eligibleAssistanceDog then
    match year with
    | .first => 500
    | .later => 300
  else 0

theorem assistanceDogExemptFromBasicFee (year : DogFeeYear) :
    basicAnnualDogFee true true year = 0 := rfl

example : basicAnnualDogFee true false .first = 500 := rfl
example : basicAnnualDogFee true false .later ≠ 500 := by decide
```

</details>

> 第二十六条　除本条例第二十四条、第二十五条规定的犬只禁入区域外，任何单位和个人可以决定其经营或者管理的场所禁止携带犬只进入。决定禁止携带犬只进入的，应当以设置犬只禁入标志等方式予以明示。

[第 26 条 · 全条 · 查看 Lean 形式化](广州市养犬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。已有法定禁入规则以外，经营或管理者可决定自己的场所禁入犬只，并应明示 -/
def maySetDogEntryBan (statutoryDogBan controlsVenue : Bool) : Prop :=
  statutoryDogBan = false ∧ controlsVenue = true

def mustNotifyLocalDogEntryBan (statutoryDogBan controlsVenue choseBan : Bool) : Prop :=
  maySetDogEntryBan statutoryDogBan controlsVenue ∧ choseBan = true

theorem dogSignDutyRequiresControlOfVenue (statutoryDogBan controlsVenue choseBan : Bool)
    (duty : mustNotifyLocalDogEntryBan statutoryDogBan controlsVenue choseBan) :
    controlsVenue = true := duty.1.2

example : mustNotifyLocalDogEntryBan false true true := by
  unfold mustNotifyLocalDogEntryBan maySetDogEntryBan
  decide
example : ¬ mustNotifyLocalDogEntryBan true true true := by
  unfold mustNotifyLocalDogEntryBan maySetDogEntryBan
  decide
```

</details>

> 第四十四条　违反本条例第十一条规定，超过规定数量养犬的，由公安机关没收超养犬只，每超养一只处二千元罚款。

[第 44 条 · 全条的罚款金额 · 查看 Lean 形式化](广州市养犬管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条的罚款金额。按超养犬只数量逐只处二千元罚款 -/
def excessDogFine (excessCount : Nat) : Nat :=
  excessCount * 2000

theorem eachAdditionalExcessDogAddsTwoThousand (excessCount : Nat) :
    excessDogFine (excessCount + 1) = excessDogFine excessCount + 2000 := by
  simp [excessDogFine, Nat.add_mul]

example : excessDogFine 3 = 6000 := rfl
example : excessDogFine 2 ≠ 2000 := by decide
```

</details>

### [广州市南沙新区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572)

索引公布日 2014-08-01。

> 第三条　南沙新区的战略定位是建设粤港澳优质生活圈、新型城市化典范、以生产性服务业为主导的现代产业新高地、具有世界先进水平的综合服务枢纽和社会管理服务创新试验区，打造粤港澳全面合作示范区。

[第 3 条 · 战略定位 · 查看 Lean 形式化](广州市南沙新区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战略定位。将优质生活圈、新型城市化、现代产业、综合枢纽、社会管理服务创新及全面合作示范分别纳入战略定位。 -/
def strategicPositioningRule (qualityLiving urbanization producerServices advancedHub socialInnovation cooperation : Bool) : Bool := qualityLiving && urbanization && producerServices && advancedHub && socialInnovation && cooperation

theorem strategicPositioning (qualityLiving urbanization producerServices advancedHub socialInnovation cooperation : Bool) : strategicPositioningRule qualityLiving urbanization producerServices advancedHub socialInnovation cooperation = true ↔ qualityLiving = true ∧ urbanization = true ∧ producerServices = true ∧ advancedHub = true ∧ socialInnovation = true ∧ cooperation = true := by
  simp [strategicPositioningRule, Bool.and_eq_true, and_assoc]

example : strategicPositioningRule true true true true true true = true := by decide
example : strategicPositioningRule true true true true true false = false := by decide
```

</details>

> 第四十九条　南沙新区在市级行政审批管理权限范围内对企业实行行政审批零收费制度，但资源补偿、环境保护和国际对等类行政事业性收费除外。

[第 49 条 · 企业行政审批收费 · 查看 Lean 形式化](广州市南沙新区条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业行政审批收费。在市级审批权限内对企业实行零收费，资源补偿、环境保护和国际对等类行政事业性收费除外。 -/
def enterpriseZeroFeeRule (enterprise municipalApproval notResourceCompensation notEnvironmentalProtection notInternationalReciprocity : Bool) : Bool := enterprise && municipalApproval && notResourceCompensation && notEnvironmentalProtection && notInternationalReciprocity

theorem enterpriseZeroFee (enterprise municipalApproval notResourceCompensation notEnvironmentalProtection notInternationalReciprocity : Bool) : enterpriseZeroFeeRule enterprise municipalApproval notResourceCompensation notEnvironmentalProtection notInternationalReciprocity = true ↔ enterprise = true ∧ municipalApproval = true ∧ notResourceCompensation = true ∧ notEnvironmentalProtection = true ∧ notInternationalReciprocity = true := by
  simp [enterpriseZeroFeeRule, Bool.and_eq_true, and_assoc]

example : enterpriseZeroFeeRule true true true true true = true := by decide
example : enterpriseZeroFeeRule true true true true false = false := by decide
```

</details>

> 第七十五条　市人民政府、南沙新区管理机构应当在本条例的实施细则或者其他规范性文件中，对本条例的"鼓励"、"支持"条款明确具体的鼓励、支持措施，并向社会公布。

[第 75 条 · 实施措施与公布 · 查看 Lean 形式化](广州市南沙新区条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施措施与公布。市人民政府、管理机构应在实施细则或其他规范性文件中明确鼓励、支持措施，并公布。 -/
def publishSpecificMeasuresRule (responsibleAuthority implementingRulesOrNormativeDocument specificMeasures publiclyPublished : Bool) : Bool := responsibleAuthority && implementingRulesOrNormativeDocument && specificMeasures && publiclyPublished

theorem publishSpecificMeasures (responsibleAuthority implementingRulesOrNormativeDocument specificMeasures publiclyPublished : Bool) : publishSpecificMeasuresRule responsibleAuthority implementingRulesOrNormativeDocument specificMeasures publiclyPublished = true ↔ responsibleAuthority = true ∧ implementingRulesOrNormativeDocument = true ∧ specificMeasures = true ∧ publiclyPublished = true := by
  simp [publishSpecificMeasuresRule, Bool.and_eq_true, and_assoc]

example : publishSpecificMeasuresRule true true true true = true := by decide
example : publishSpecificMeasuresRule true true true false = false := by decide
```

</details>

> 第七十六条　南沙新区获得的优惠政策适用于南沙新区范围内的经济技术开发区、保税港区和高新技术产业园区。

[第 76 条 · 优惠政策适用 · 查看 Lean 形式化](广州市南沙新区条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优惠政策适用。优惠政策覆盖新区内经开区、保税港区和高新技术产业园区。 -/
def preferentialPolicyCoverageRule (withinNansha economicTech bondedPort highTech : Bool) : Bool := withinNansha && (economicTech || bondedPort || highTech)

theorem preferentialPolicyCoverage (withinNansha economicTech bondedPort highTech : Bool) : preferentialPolicyCoverageRule withinNansha economicTech bondedPort highTech = true ↔ withinNansha = true ∧ (economicTech = true ∨ bondedPort = true ∨ highTech = true) := by
  simp [preferentialPolicyCoverageRule, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : preferentialPolicyCoverageRule true false true false = true := by decide
example : preferentialPolicyCoverageRule false false true false = false := by decide
```

</details>

### [广州市国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e)

索引公布日 2025-10-15，施行日 2025-12-01。

> 第二十五条　国土空间设计包含城市设计、乡村设计，纳入相应层级的国土空间规划管理。

[第 25 条 · 空间设计的规划管理 · 查看 Lean 形式化](广州市国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 空间设计的规划管理。城乡设计列入对应层级国土空间规划管理。 -/
def spatialDesignAdministration (urbanOrRuralSpatialDesign includedAtCorrespondingPlanningLevel : Bool) : Bool :=
  !(urbanOrRuralSpatialDesign) || (includedAtCorrespondingPlanningLevel)
theorem spatialDesignAdministrationRequired (includedAtCorrespondingPlanningLevel : Bool) :
    spatialDesignAdministration true includedAtCorrespondingPlanningLevel = true ↔ includedAtCorrespondingPlanningLevel = true := by
  simp [spatialDesignAdministration]
example : spatialDesignAdministration true true = true := by decide
example : spatialDesignAdministration true false = false := by decide
```

</details>

### [广州市地方性法规制定办法](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664)

索引公布日 2024-06-13，施行日 2024-06-13。

> 第六条　地方性法规的规定应当明确、具体，对不规定不能操作的内容予以规定，对不规定清楚不利于操作的内容规定清楚；对不规定但不影响操作的内容，一般不作规定；对法律、行政法规、本省地方性法规已经明确规定的内容，一般不作重复性规定。

[第 6 条 · 起草要求 · 查看 Lean 形式化](广州市地方性法规制定办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 起草要求。将明确具体、可操作性所需内容和通常不重复规定的要求分开。 -/
def draftingContentRule (essential needsClarity alreadyClear : Bool) : Bool × Bool × Bool :=
  (essential, needsClarity, alreadyClear || (!essential && !needsClarity))

theorem requiredContentMustBeSpecified (needsClarity : Bool) :
    (draftingContentRule true needsClarity false).1 = true := rfl

example : draftingContentRule true false false = (true, false, false) := rfl
example : draftingContentRule false false true = (false, false, true) := rfl
```

</details>

### [广州市城市管理综合执法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a)

索引公布日 2015-12-23。

> 第四十一条　相关行政机关发现同级城市管理综合执法机关有违法或者不履行法定职责等行为，应当向其提出书面建议，或者提请同级人民政府予以纠正。
> 城市管理综合执法机关发现同级相关行政机关有不配合执法或者不履行法定职责等行为，应当向其提出书面建议，或者提请同级人民政府予以纠正。

[第 41 条 · 全文 · 查看 Lean 形式化](广州市城市管理综合执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。同级相关机关或城管执法机关发现对方违法失责或不配合，须书面建议或提请同级政府纠正。 -/
def peerEnforcementCorrections41 (sameAdministrativeLevel relatedAgency urbanEnforcerViolation urbanEnforcer relatedAgencyNoncooperation writtenRecommendation referredToGovernment : Bool) : Bool := sameAdministrativeLevel && ((relatedAgency && urbanEnforcerViolation) || (urbanEnforcer && relatedAgencyNoncooperation)) && (writtenRecommendation || referredToGovernment)
theorem peerEnforcementCorrections41Positive : peerEnforcementCorrections41 true true true false false true false = true := rfl
example : peerEnforcementCorrections41 true true true false false true false = true := rfl
example : peerEnforcementCorrections41 false true false false false true false = false := rfl
```

</details>

### [广州市城市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8)

索引公布日 2023-12-08，施行日 2024-01-01。

> 第三十二条　跨市城市轨道交通线路建设模式实行属地建设，项目建设技术标准全线统一。

[第 32 条 · 全文 · 查看 Lean 形式化](广州市城市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。跨市轨道属地建设，全线统一技术标准。 -/
def crossCityRailBuilding32 (crossCityRail locallyConstructed standardUniformThroughout : Bool) : Bool := crossCityRail && locallyConstructed && standardUniformThroughout
theorem crossCityRailBuilding32Positive : crossCityRailBuilding32 true true true = true := rfl
example : crossCityRailBuilding32 true true true = true := rfl
example : crossCityRailBuilding32 true true false = false := rfl
```

</details>

### [广州市市容环境卫生管理规定](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1)

索引公布日 2020-05-18，施行日 2020-05-18。

> 第二十二条　新建、改建建筑物的阳台和窗户的护栏、防盗网、空调设备托架、遮阳（雨）篷、公用电视接收系统等设施应当按照城市容貌标准设置，已建成但不符合城市容貌标准的应逐步改造。

[第 22 条 · 全文 · 查看 Lean 形式化](广州市市容环境卫生管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。新改建筑外设施符合城市容貌标准，存量不达标逐步改造。 -/
def buildingAppearanceStandards22 (listedExteriorFacility newBuilding alteredBuilding meetsAppearanceStandards existingNoncompliant progressivelyRetrofits : Bool) : Bool := listedExteriorFacility && (((newBuilding || alteredBuilding) && meetsAppearanceStandards) || (existingNoncompliant && progressivelyRetrofits))
theorem buildingAppearanceStandards22Positive : buildingAppearanceStandards22 true true false true false false = true := rfl
example : buildingAppearanceStandards22 true true false true false false = true := rfl
example : buildingAppearanceStandards22 true true false false false false = false := rfl
```

</details>

### [广州市建筑废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1)

索引公布日 2025-08-20，施行日 2025-09-01。

> 第二十三条　非许可类装饰装修废弃物除适用本条例运输、消纳、综合利用等规定外，还应当遵守本章规定。

[第 23 条 · 全文 · 查看 Lean 形式化](广州市建筑废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。非许可装饰装修废弃物同时适用一般运输消纳综合利用规定及本章。 -/
def nonPermitRenovationWaste23 (renovationWaste nonPermitClass generalApplicableRules chapterSpecificRules : Bool) : Bool := renovationWaste && nonPermitClass && generalApplicableRules && chapterSpecificRules
theorem nonPermitRenovationWaste23Positive : nonPermitRenovationWaste23 true true true true = true := rfl
example : nonPermitRenovationWaste23 true true true true = true := rfl
example : nonPermitRenovationWaste23 true true true false = false := rfl
```

</details>

### [广州市控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第七条　室内工作场所限制吸烟。
> 国家机关、企事业单位、社会团体和其他组织的办公室、会议室、礼堂、公共走廊、电梯以及本单位的餐厅、咖啡厅禁止吸烟，其他区域可以设置吸烟室或者划定吸烟区。

[第 7 条 · 工作场所 · 查看 Lean 形式化](广州市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作场所。用枚举区分单位禁烟场所和其他室内工作区域，给出设置吸烟室或划区的许可。 -/
inductive WorkplaceArea where
  | office | meetingRoom | auditorium | publicCorridor | lift | diningRoom | cafe | other
  deriving DecidableEq

def mayDesignateSmokingArea (area : WorkplaceArea) : Bool :=
  area == .other

theorem meetingRoomCannotBeDesignated : mayDesignateSmokingArea .meetingRoom = false := by decide

example : mayDesignateSmokingArea .other = true := by decide
example : mayDesignateSmokingArea .publicCorridor = false := by decide
```

</details>

> 第十一条　任何人不得在禁止吸烟场所或者区域内吸烟或者携带燃着的卷烟、雪茄烟、烟斗。

[第 11 条 · 禁烟区域内行为 · 查看 Lean 形式化](广州市控制吸烟条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟区域内行为。记录在禁烟场所或区域内吸烟或携带燃着的三类烟具的禁止情形。 -/
inductive SmokingConduct where
  | smoking | carryingLitCigarette | carryingLitCigar | carryingLitPipe | other

def conductProhibited (smokeFreeArea : Bool) (act : SmokingConduct) : Bool :=
  match act with
  | .smoking | .carryingLitCigarette | .carryingLitCigar | .carryingLitPipe => smokeFreeArea
  | .other => false

theorem litCigarProhibitedInSmokeFreeArea :
    conductProhibited true .carryingLitCigar = true := rfl

example : conductProhibited true .carryingLitPipe = true := rfl
example : conductProhibited false .carryingLitPipe = false := rfl
```

</details>

> 第十七条　在各类公务和大型公共活动中不吸烟、不备烟、不敬烟。

[第 17 条 · 公务和大型公共活动 · 查看 Lean 形式化](广州市控制吸烟条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务和大型公共活动。活动属于公务或大型公共活动时，不吸烟、不备烟、不敬烟。 -/
def eventTobaccoViolation (officialEvent largePublicEvent smoking preparing offering : Bool) : Bool :=
  (officialEvent || largePublicEvent) && (smoking || preparing || offering)

theorem preparingTobaccoViolatesAtLargePublicEvent :
    eventTobaccoViolation false true false true false = true := rfl

example : eventTobaccoViolation true false false false true = true := rfl
example : eventTobaccoViolation false true false false false = false := rfl
```

</details>

### [广州市政务服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70)

索引公布日 2025-04-10，施行日 2025-05-01。

> 第二十三条　中央、省驻穗机构的政务服务事项进入市、区政务服务中心综合受理、办理的，参照本条例执行，国家、省另有规定的除外。

[第 23 条 · 全文 · 查看 Lean 形式化](广州市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。驻穗中央省机构事项进入市区中心综合受理时参照本条例，国家省另有规定除外。 -/
def guangzhouServiceReference23 (centralResidentAgency provincialResidentAgency integratedCityDistrictCenter nationalOrProvincialException : Bool) : Bool := (centralResidentAgency || provincialResidentAgency) && integratedCityDistrictCenter && !nationalOrProvincialException
theorem guangzhouServiceReference23Positive : guangzhouServiceReference23 false true true false = true := rfl
example : guangzhouServiceReference23 false true true false = true := rfl
example : guangzhouServiceReference23 false true true true = false := rfl
```

</details>

### [广州市森林公园管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第七条　森林公园按国家规定的森林风景资源质量、环境质量及旅游开发条件等标准，分为国家级、省级、市级和区级。

[第 7 条 · 森林公园级别 · 查看 Lean 形式化](广州市森林公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园级别。依据国家规定标准的分级结果，范围为国家级、省级、市级和区级。 -/
inductive CandidateParkLevel where
  | national | provincial | municipal | district | other

def recognizedForestParkLevel (level : CandidateParkLevel) : Bool :=
  match level with
  | .national | .provincial | .municipal | .district => true
  | .other => false

theorem districtIsRecognizedForestParkLevel : recognizedForestParkLevel .district = true := rfl

example : recognizedForestParkLevel .provincial = true := rfl
example : recognizedForestParkLevel .other = false := rfl
```

</details>

### [广州市残疾人权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第十四条　残疾人在政府举办的残疾人康复服务机构进行康复医疗和康复训练的，按照有关规定减免费用，其中贫困家庭的残疾儿童在政府举办的残疾人康复服务机构接受康复训练的，免交康复训练费。

[第 14 条 · 康复服务费用待遇 · 查看 Lean 形式化](广州市残疾人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 康复服务费用待遇。政府办康复机构的康复医疗及训练按规定减免；贫困家庭残疾儿童的康复训练费免交。 -/
inductive RehabilitationFee where
  | medical | training | other
inductive RehabilitationFeeTreatment where
  | waiver | reductionUnderRules | outsideScope
  deriving DecidableEq
def rehabilitationFeeTreatment (disabled governmentInstitution poorHousehold child : Bool)
    (fee : RehabilitationFee) : RehabilitationFeeTreatment :=
  if disabled && governmentInstitution then
    match fee with
    | .training => if poorHousehold && child then .waiver else .reductionUnderRules
    | .medical => .reductionUnderRules
    | .other => .outsideScope
  else .outsideScope
theorem qualifyingChildTrainingFeeWaiver :
    rehabilitationFeeTreatment true true true true .training = .waiver := by decide
example : rehabilitationFeeTreatment true true true true .medical = .reductionUnderRules := by decide
example : rehabilitationFeeTreatment true false true true .training ≠ .waiver := by decide
```

</details>

> 第十七条　未经残疾人本人或者其监护人同意，任何单位和个人不得披露、传播残疾人的医疗资料、康复资料或者其他个人隐私，但法律另有规定的除外。

[第 17 条 · 隐私披露和传播 · 查看 Lean 形式化](广州市残疾人权益保障条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隐私披露和传播。披露传播所列个人资料须有本人或监护人同意，法律另有规定的除外。 -/
def disabilityPrivacyDisclosureBanned (coveredDisclosure subjectConsented guardianConsented statutoryException : Bool) : Bool :=
  coveredDisclosure && !(subjectConsented || guardianConsented || statutoryException)
theorem disabilityPrivacyRuleIff (subjectConsented guardianConsented statutoryException : Bool) :
    disabilityPrivacyDisclosureBanned true subjectConsented guardianConsented statutoryException = true ↔
    subjectConsented = false ∧ guardianConsented = false ∧ statutoryException = false := by
  cases subjectConsented <;> cases guardianConsented <;> cases statutoryException <;> decide
example : disabilityPrivacyDisclosureBanned true false false false = true := by decide
example : disabilityPrivacyDisclosureBanned true false true false = false := by decide
```

</details>

### [广州市殡葬管理规定](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833)

索引公布日 2021-10-20，施行日 2021-10-20。

> 第五条　本市为实行火葬的地区（以下简称火葬地区）。

[第 5 条 · 全文 · 查看 Lean 形式化](广州市殡葬管理规定.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市实行火葬。 -/
def cremationArea5 (municipality : String) : Bool := municipality == "广州市"
theorem guangzhouCremationArea5 : cremationArea5 "广州市" = true := by decide
example : cremationArea5 "广州市" = true := by decide
example : cremationArea5 "佛山市" = false := by decide
```

</details>

> 第十一条　火化后的骨灰不得装棺埋葬，可采取平地深埋、播撒、寄存等方式安置。
> 在骨灰堂（楼）寄存的骨灰，寄存期满后六个月内不办续存手续的，管理寄存骨灰的单位有权处理。

[第 11 条 · 第二款，骨灰堂（楼）寄存期满后的处理权 · 查看 Lean 形式化](广州市殡葬管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，骨灰堂（楼）寄存期满后的处理权。寄存期满且六个月内未办理续存手续时，管理寄存骨灰的单位有权处理。 -/
def mayDisposeStoredAshes (termExpired renewedWithinSixMonths : Bool) : Bool :=
  termExpired && !renewedWithinSixMonths

theorem renewalBlocksDisposition (termExpired : Bool) :
    mayDisposeStoredAshes termExpired true = false := by
  cases termExpired <;> decide

example : mayDisposeStoredAshes true false = true := by decide
example : mayDisposeStoredAshes false false = false := by decide
```

</details>

> 第十二条　支付火葬费确有困难的烈属、军属、伤残军人以及社会救济户，可向所在街道办事处、镇人民政府或者村民委员会申请火葬补助金。

[第 12 条 · 全文 · 查看 Lean 形式化](广州市殡葬管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。确有缴费困难的列举对象可向所在街道镇或村委会申请补助。 -/
def cremationSubsidyApplication12 (feeHardship martyrFamily militaryFamily disabledServiceMember reliefHousehold streetOffice townGovernment villagersCommittee : Bool) : Bool := feeHardship && (martyrFamily || militaryFamily || disabledServiceMember || reliefHousehold) && (streetOffice || townGovernment || villagersCommittee)
theorem cremationSubsidyApplication12Positive : cremationSubsidyApplication12 true false false false true false false true = true := rfl
example : cremationSubsidyApplication12 true false false false true false false true = true := rfl
example : cremationSubsidyApplication12 false false false false true false false true = false := rfl
```

</details>

> 第二十条　公益性骨灰堂（楼）、农村的公益性墓地内不得寄存、收埋非本地村民的遗体、骨殖、骨灰以及出售骨灰位、墓穴和进行经营性收费；火葬地区的公墓内不得违反国家有关规定埋葬遗体。
> 经村民委员会同意，祖籍在本地的非本地村民的骨灰可以寄存于本地公益性骨灰堂（楼），但不得提供墓穴用地实行土葬。

[第 20 条 · 第二款，祖籍在本地的非本地村民骨灰寄存例外 · 查看 Lean 形式化](广州市殡葬管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，祖籍在本地的非本地村民骨灰寄存例外。对于非本地村民骨灰，祖籍在本地且经村民委员会同意时，可寄存于本地公益性骨灰堂（楼）。 -/
def mayStoreNonresidentAshes (localAncestralOrigin villageConsent : Bool) : Bool :=
  localAncestralOrigin && villageConsent

theorem ancestralOriginRequiresVillageConsent (villageConsent : Bool)
    (allowed : mayStoreNonresidentAshes true villageConsent = true) :
    villageConsent = true := by
  simpa [mayStoreNonresidentAshes] using allowed

example : mayStoreNonresidentAshes true true = true := by decide
example : mayStoreNonresidentAshes true false = false := by decide
example : mayStoreNonresidentAshes false true = false := by decide
```

</details>

### [广州市水务管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a)

索引公布日 2018-12-21，施行日 2018-12-21。

> 第二十条　珠江干流广州河段、流溪河干流、白坭河干流、增江、新街河堤防和捍卫重要城镇或者五万亩以上农田的堤防，其管理范围为内、外坡堤脚每侧外延三十米；捍卫一万亩至五万亩农田的堤防，其管理范围为内、外坡堤脚每侧外延二十至三十米；无明显背水坡脚的堤防，其管理范围为堤身结构外延三十米。

[第 20 条 · 全文 · 查看 Lean 形式化](广州市水务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。指定河段或保护重要城镇及五万亩以上农田的堤防每侧外延三十米；一万至五万亩农田档按核定二十至三十米；无明显背水坡脚的自堤身结构外延三十米。 -/
def dikeManagementExtent20 (namedMajorDike importantTown noVisibleHeel : Bool)
    (protectedMu selectedExtent distance : Nat) : Bool :=
  if namedMajorDike || importantTown || noVisibleHeel || decide (50000 ≤ protectedMu) then
    decide (distance ≤ 30)
  else
    decide (10000 ≤ protectedMu ∧ 20 ≤ selectedExtent ∧ selectedExtent ≤ 30 ∧ distance ≤ selectedExtent)
theorem guangzhouDikeBoundary20 : dikeManagementExtent20 true false false 0 0 30 = true := by decide
example : dikeManagementExtent20 false false false 20000 24 24 = true := by decide
example : dikeManagementExtent20 false false false 20000 19 18 = false := by decide
example : dikeManagementExtent20 false false true 0 0 31 = false := by decide
```

</details>

### [广州市湿地保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第十九条　一般湿地通过采取管理和技术措施，保持其自然特性和生态特征，保护湿地内的水体、地形地貌、野生动植物资源等，维护湿地的生态功能。

[第 19 条 · 一般湿地保护 · 查看 Lean 形式化](广州市湿地保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般湿地保护。以管理技术措施维护一般湿地的自然生态特征、水体地貌、野生动植物及生态功能。 -/
def generalWetlandProtection (managementAndTechnicalMeasures maintainsNaturalFeatures maintainsEcologicalCharacteristics protectsWater protectsLandforms protectsWildlifeAndPlants maintainsEcologicalFunctions : Bool) : Bool :=
  managementAndTechnicalMeasures && maintainsNaturalFeatures && maintainsEcologicalCharacteristics && protectsWater && protectsLandforms && protectsWildlifeAndPlants && maintainsEcologicalFunctions

theorem generalWetlandProtectionIff (managementAndTechnicalMeasures maintainsNaturalFeatures maintainsEcologicalCharacteristics protectsWater protectsLandforms protectsWildlifeAndPlants maintainsEcologicalFunctions : Bool) :
    generalWetlandProtection managementAndTechnicalMeasures maintainsNaturalFeatures maintainsEcologicalCharacteristics protectsWater protectsLandforms protectsWildlifeAndPlants maintainsEcologicalFunctions = true ↔ managementAndTechnicalMeasures = true ∧ maintainsNaturalFeatures = true ∧ maintainsEcologicalCharacteristics = true ∧ protectsWater = true ∧ protectsLandforms = true ∧ protectsWildlifeAndPlants = true ∧ maintainsEcologicalFunctions = true := by
  simp [generalWetlandProtection, Bool.and_eq_true, and_assoc]

example : generalWetlandProtection true true true true true true true = true := by decide
example : generalWetlandProtection false true true true true true true = false := by decide
example : generalWetlandProtection true false true true true true true = false := by decide
example : generalWetlandProtection true true false true true true true = false := by decide
example : generalWetlandProtection true true true false true true true = false := by decide
example : generalWetlandProtection true true true true false true true = false := by decide
example : generalWetlandProtection true true true true true false true = false := by decide
example : generalWetlandProtection true true true true true true false = false := by decide
```

</details>

> 第二十九条　在湿地保护范围内禁止从事下列活动：
> （一）破坏鱼类等水生生物洄游通道，采用电鱼、炸鱼、毒鱼等灭绝性方式捕捞鱼类以及其他水生生物；
> （二）破坏野生动植物的重要繁殖区、栖息地和原生地；
> （三）排放污水或者有毒有害物质，投放可能危害水体、水生以及野生生物的化学物品或者倾倒固体废弃物；
> （四）毁坏湿地保护、监测设施；
> （五）其他破坏湿地资源的行为。

[第 29 条 · 湿地禁限活动 · 查看 Lean 形式化](广州市湿地保护规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地禁限活动。湿地保护范围内禁止破坏迁徙通道、灭绝性捕捞等破坏生境、排放倾倒和毁坏设施等行为。 -/
inductive WetlandActivity where
  | migrationRouteDamage | destructiveFishing | breedingOrHabitatDamage
  | dischargeOrDumping | harmfulChemicalIntroduction | protectionOrMonitoringFacilityDamage
  | otherWetlandResourceDamage | unrelated
  deriving DecidableEq
def wetlandActivityBanned (withinWetlandProtection : Bool) (activity : WetlandActivity) : Bool :=
  withinWetlandProtection && (activity != .unrelated)
theorem wetlandProtectionFacilityDamageIff (withinWetlandProtection : Bool) :
    wetlandActivityBanned withinWetlandProtection .protectionOrMonitoringFacilityDamage = true ↔
    withinWetlandProtection = true := by
  cases withinWetlandProtection <;> decide
example : wetlandActivityBanned true .destructiveFishing = true := by decide
example : wetlandActivityBanned false .destructiveFishing = false := by decide
```

</details>

### [广州市烟花爆竹安全管理规定](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6)

索引公布日 2020-11-04，施行日 2021-04-01。

> 第四条　镇人民政府、街道办事处应当将烟花爆竹安全管理纳入社会治安综合治理工作，加强组织协调和指导监督。
> 各机关、团体、企事业单位应当根据社会治安综合治理的任务、要求，协助做好烟花爆竹的安全管理工作。

[第 4 条 · 综合治理行政职责 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合治理行政职责。镇政府、街道办将管理纳入综合治理，加强组织协调和指导监督，各相关单位按综合治理任务和要求协助。 -/
def localGovernanceDutiesRule (includedInGovernance organizationAndCoordination guidanceAndSupervision assistanceByRelevantUnits : Bool) : Bool := includedInGovernance && organizationAndCoordination && guidanceAndSupervision && assistanceByRelevantUnits

theorem localGovernanceDuties (includedInGovernance organizationAndCoordination guidanceAndSupervision assistanceByRelevantUnits : Bool) : localGovernanceDutiesRule includedInGovernance organizationAndCoordination guidanceAndSupervision assistanceByRelevantUnits = true ↔ includedInGovernance = true ∧ organizationAndCoordination = true ∧ guidanceAndSupervision = true ∧ assistanceByRelevantUnits = true := by
  simp [localGovernanceDutiesRule, Bool.and_eq_true, and_assoc]

example : localGovernanceDutiesRule true true true true = true := by decide
example : localGovernanceDutiesRule true true true false = false := by decide
```

</details>

> 第五条　各级人民政府及其派出机构，基层群众性自治组织、社会团体、企事业单位和其他组织，应当在本地区、本单位定期组织开展烟花爆竹安全管理的宣传，并在重大节日期间加大宣传力度。
> 广播、电视、报刊、互联网等媒体应当开展烟花爆竹安全管理的宣传教育工作。
> 学校、幼儿园和未成年人的监护人应当对未成年人进行安全燃放烟花爆竹的教育。

[第 5 条 · 宣传教育职责分工 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育职责分工。有关组织在本地区、本单位定期宣传并在重大节日加大力度，媒体开展宣传教育，学校、幼儿园及监护人教育未成年人。 -/
def publicEducationDutiesRule (routineOutreach increasedFestivalOutreach mediaEducation minorEducation : Bool) : Bool := routineOutreach && increasedFestivalOutreach && mediaEducation && minorEducation

theorem publicEducationDuties (routineOutreach increasedFestivalOutreach mediaEducation minorEducation : Bool) : publicEducationDutiesRule routineOutreach increasedFestivalOutreach mediaEducation minorEducation = true ↔ routineOutreach = true ∧ increasedFestivalOutreach = true ∧ mediaEducation = true ∧ minorEducation = true := by
  simp [publicEducationDutiesRule, Bool.and_eq_true, and_assoc]

example : publicEducationDutiesRule true true true true = true := by decide
example : publicEducationDutiesRule true true true false = false := by decide
```

</details>

> 第七条　本市下列区域内禁止燃放烟花爆竹：
> （一）越秀区、海珠区、荔湾区、天河区、白云区、黄埔区范围内；
> （二）白云国际机场周边下列村（社区）：新雅街广塘村、团结村，花山镇东湖村、小布村、平东村、平山圩、洛场村，花东镇天和村、九湖村、凤冈村、三凤村、九一村、推广社区、象山村、南溪村、山下村、永光村、大塘村、七庄村、石角村、李溪村等。
> 其他区域限制或者禁止燃放烟花爆竹时间、地点和种类的范围，由所在区人民政府确定并向社会公告。

[第 7 条 · 其他区域公告职责 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他区域公告职责。所在区人民政府确定其他区域限制或禁止范围并向社会公告。 -/
def districtPublicNoticeRule (districtGovernment scopeDetermined publiclyAnnounced : Bool) : Bool := districtGovernment && scopeDetermined && publiclyAnnounced

theorem districtPublicNotice (districtGovernment scopeDetermined publiclyAnnounced : Bool) : districtPublicNoticeRule districtGovernment scopeDetermined publiclyAnnounced = true ↔ districtGovernment = true ∧ scopeDetermined = true ∧ publiclyAnnounced = true := by
  simp [districtPublicNoticeRule, Bool.and_eq_true, and_assoc]

example : districtPublicNoticeRule true true true = true := by decide
example : districtPublicNoticeRule true true false = false := by decide
```

</details>

> 第八条　在本规定第七条规定的区域范围以外，禁止任何单位和个人在下列地点及其周边区域燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）博物馆、展览馆、档案馆、图书馆，文物保护单位、文物保护点、历史文化街区、历史建筑保护范围；
> （三）易燃易爆物品生产、经营、储存单位和其他重点消防单位；
> （四）输变电设施安全保护区内；
> （五）医疗机构、幼儿园、中小学校、青少年宫、养老机构、商场、市场等；
> （六）山林、苗圃等重点防火区，饮用水水源一级保护区；
> （七）车站、码头、机场等交通枢纽，轨道交通以及铁路线路安全保护区，以及过街天桥、立交桥、隧道、机动车停车场等场所；
> （八）其他具有火灾、爆炸危险的场所和消防安全重点单位。
> 前款规定禁止燃放烟花爆竹的地点及其周边具体范围，由有关单位按规定设置明显的禁止燃放烟花爆竹警示标志，并负责维护。

[第 8 条 · 警示标志管理职责 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标志管理职责。有关单位按规定设置明显警示标志并负责维护。 -/
def warningSignDutiesRule (responsibleUnit conspicuousSignsPosted signsMaintained : Bool) : Bool := responsibleUnit && conspicuousSignsPosted && signsMaintained

theorem warningSignDuties (responsibleUnit conspicuousSignsPosted signsMaintained : Bool) : warningSignDutiesRule responsibleUnit conspicuousSignsPosted signsMaintained = true ↔ responsibleUnit = true ∧ conspicuousSignsPosted = true ∧ signsMaintained = true := by
  simp [warningSignDutiesRule, Bool.and_eq_true, and_assoc]

example : warningSignDutiesRule true true true = true := by decide
example : warningSignDutiesRule true true false = false := by decide
```

</details>

> 第九条　在本规定第七条规定的区域范围内，因重大的节日、庆祝、庆典以及其他重要活动，确需燃放烟花爆竹的，由主办单位向市公安机关申请，经市公安机关审查批准和发出通告后，在指定的时间、地点燃放。

[第 9 条 · 重大活动审查与通告 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大活动审查与通告。在该条适用的重大活动情形下，由主办单位向市公安机关申请，市公安机关审查批准并发出通告。 -/
def eventAdministrativeProcedureRule (organizerApplication municipalPoliceReviewAndApproval municipalPoliceNotice : Bool) : Bool := organizerApplication && municipalPoliceReviewAndApproval && municipalPoliceNotice

theorem eventAdministrativeProcedure (organizerApplication municipalPoliceReviewAndApproval municipalPoliceNotice : Bool) : eventAdministrativeProcedureRule organizerApplication municipalPoliceReviewAndApproval municipalPoliceNotice = true ↔ organizerApplication = true ∧ municipalPoliceReviewAndApproval = true ∧ municipalPoliceNotice = true := by
  simp [eventAdministrativeProcedureRule, Bool.and_eq_true, and_assoc]

example : eventAdministrativeProcedureRule true true true = true := by decide
example : eventAdministrativeProcedureRule true true false = false := by decide
```

</details>

> 第十二条　本市行政区域内禁止生产烟花爆竹。
> 在本规定第七条、第八条规定的区域范围内，禁止销售烟花爆竹。
> 在本规定第七条、第八条规定的区域范围以外，从事烟花爆竹经营的，应当依法取得应急管理部门核发的烟花爆竹经营许可证。

[第 12 条 · 经营许可机关 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可机关。对于条文规定的须领证情形，经营许可证由应急管理部门依法核发。 -/
def businessLicenseAuthorityRule (licenseRequired issuedByEmergencyManagement lawfullyIssued : Bool) : Bool := licenseRequired && issuedByEmergencyManagement && lawfullyIssued

theorem businessLicenseAuthority (licenseRequired issuedByEmergencyManagement lawfullyIssued : Bool) : businessLicenseAuthorityRule licenseRequired issuedByEmergencyManagement lawfullyIssued = true ↔ licenseRequired = true ∧ issuedByEmergencyManagement = true ∧ lawfullyIssued = true := by
  simp [businessLicenseAuthorityRule, Bool.and_eq_true, and_assoc]

example : businessLicenseAuthorityRule true true true = true := by decide
example : businessLicenseAuthorityRule true true false = false := by decide
```

</details>

> 第十六条　禁止携带烟花爆竹乘坐车、船、飞机等公共交通工具。禁止携带烟花爆竹进入酒店、旅馆、商场等人员密集场所。
> 禁止快递、邮寄烟花爆竹，禁止在托运、快递、邮寄的行李、包裹、邮件中夹带烟花爆竹。

[第 16 条 · 行政禁令 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁令。禁止携带烟花爆竹上公交通或进入密集场所，禁止寄递或在托运寄递物中夹带。 -/
def fireworkDeliveryAndCarriageBan16 (fireworks publicTransit crowdedVenue courier mail concealedInConsignment : Bool) : Bool := fireworks && (publicTransit || crowdedVenue || courier || mail || concealedInConsignment)
theorem fireworkDeliveryAndCarriageBan16Positive : fireworkDeliveryAndCarriageBan16 true false false true false false = true := rfl
example : fireworkDeliveryAndCarriageBan16 true false false true false false = true := rfl
example : fireworkDeliveryAndCarriageBan16 false false false true false false = false := rfl
```

</details>

> 第十七条　违反本规定第六条、第七条、第八条、第九条、第十条、第十一条的规定，在禁止燃放烟花爆竹的时间、地点、区域燃放烟花爆竹的，或者不遵守安全燃放要求的，由公安机关依照《烟花爆竹安全管理条例》的有关规定处罚。

[第 17 条 · 处罚机关及依据 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关及依据。第十七条所列违规由公安机关依据该条指向的行政法规有关规定处罚。 -/
def dischargePenaltyAuthorityRule (coveredViolation policeAuthority referencedRegulation : Bool) : Bool := coveredViolation && policeAuthority && referencedRegulation

theorem dischargePenaltyAuthority (coveredViolation policeAuthority referencedRegulation : Bool) : dischargePenaltyAuthorityRule coveredViolation policeAuthority referencedRegulation = true ↔ coveredViolation = true ∧ policeAuthority = true ∧ referencedRegulation = true := by
  simp [dischargePenaltyAuthorityRule, Bool.and_eq_true, and_assoc]

example : dischargePenaltyAuthorityRule true true true = true := by decide
example : dischargePenaltyAuthorityRule true true false = false := by decide
```

</details>

> 第十八条　违反本规定第十二条的规定，未经许可生产、经营烟花爆竹的，由应急管理部门依照《烟花爆竹安全管理条例》的有关规定处罚。

[第 18 条 · 处罚机关及依据 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关及依据。第十八条所列违规由应急管理部门依据该条指向的行政法规有关规定处罚。 -/
def businessPenaltyAuthorityRule (coveredViolation emergencyManagementAuthority referencedRegulation : Bool) : Bool := coveredViolation && emergencyManagementAuthority && referencedRegulation

theorem businessPenaltyAuthority (coveredViolation emergencyManagementAuthority referencedRegulation : Bool) : businessPenaltyAuthorityRule coveredViolation emergencyManagementAuthority referencedRegulation = true ↔ coveredViolation = true ∧ emergencyManagementAuthority = true ∧ referencedRegulation = true := by
  simp [businessPenaltyAuthorityRule, Bool.and_eq_true, and_assoc]

example : businessPenaltyAuthorityRule true true true = true := by decide
example : businessPenaltyAuthorityRule true true false = false := by decide
```

</details>

> 第十九条　违反本规定十三条、第十六条的规定，非法运输、携带烟花爆竹搭乘公共交通工具，携带烟花爆竹进入酒店、旅馆、商场等人员密集场所，快递、邮寄烟花爆竹，或者在托运、快递、邮寄的行李、包裹、邮件中夹带烟花爆竹的，由公安机关依照《烟花爆竹安全管理条例》的有关规定处罚。

[第 19 条 · 处罚机关及依据 · 查看 Lean 形式化](广州市烟花爆竹安全管理规定.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关及依据。第十九条所列违规由公安机关依据该条指向的行政法规有关规定处罚。 -/
def transportPenaltyAuthorityRule (coveredViolation policeAuthority referencedRegulation : Bool) : Bool := coveredViolation && policeAuthority && referencedRegulation

theorem transportPenaltyAuthority (coveredViolation policeAuthority referencedRegulation : Bool) : transportPenaltyAuthorityRule coveredViolation policeAuthority referencedRegulation = true ↔ coveredViolation = true ∧ policeAuthority = true ∧ referencedRegulation = true := by
  simp [transportPenaltyAuthorityRule, Bool.and_eq_true, and_assoc]

example : transportPenaltyAuthorityRule true true true = true := by decide
example : transportPenaltyAuthorityRule true true false = false := by decide
```

</details>

### [广州市生猪屠宰和生猪产品流通管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5)

索引公布日 2015-12-23。

> 第二条　本条例所称生猪产品是指生猪屠宰后未经加工的胴体、肉、脂、骨、脏器、血液、头、尾、蹄、皮等。

[第 2 条 · 定义中共同的加工状态和来源 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中共同的加工状态和来源。本条列举的生猪产品应来源于生猪屠宰且未经加工。 -/
def meetsProductOriginAndProcessing (fromSlaughter unprocessed : Bool) : Bool :=
  unprocessed && fromSlaughter

theorem processedFailsProductConditions (origin : Bool) :
    meetsProductOriginAndProcessing origin false = false := by rfl

example : meetsProductOriginAndProcessing true true = true := by decide
example : meetsProductOriginAndProcessing false true = false := by decide
```

</details>

> 第十一条　屠宰厂（场）的选址、设立条件和建设标准应当符合国务院《生猪屠宰管理条例》的规定和国家关于生猪屠宰与分割车间设计规范、肉类加工厂卫生规范、动物防疫条件等方面的要求。

[第 11 条 · 屠宰厂（场）选址、设立与建设的合规要求 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屠宰厂（场）选址、设立与建设的合规要求。须同时符合国务院条例和国家有关要求，将其具体内容视为外部事实。 -/
def meetsEstablishmentStandards (nationalRequirements stateCouncilRules : Bool) : Bool :=
  nationalRequirements && stateCouncilRules

theorem meetsEstablishmentStandardsBoundary (rules : Bool) : meetsEstablishmentStandards false rules = false := by
  rfl

example : meetsEstablishmentStandards true true = true := by decide
example : meetsEstablishmentStandards false true = false := by decide
```

</details>

> 第十二条　屠宰厂（场）屠宰生猪，应当符合国家规定的操作规程和技术要求，保证生猪产品质量安全。

[第 12 条 · 屠宰厂（场）的合规及质量安全义务 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屠宰厂（场）的合规及质量安全义务。应符合国家规定的操作规程、技术要求，并保证产品质量安全。 -/
def meetsSlaughterDuties (qualityAssured proceduresMet technicalRequirementsMet : Bool) : Bool :=
  qualityAssured && (proceduresMet && technicalRequirementsMet)

theorem meetsSlaughterDutiesBoundary (procedures technical : Bool) : meetsSlaughterDuties false procedures technical = false := by
  rfl

example : meetsSlaughterDuties true true true = true := by decide
example : meetsSlaughterDuties false true true = false := by decide
```

</details>

> 第十六条　屠宰厂（场）屠宰的生猪，应当由动物防疫监督机构进行检疫，并由农业（畜牧兽医）行政管理部门对违禁药物含量等组织检测；未经检疫或者经检疫、检测不合格的生猪不得屠宰。
> 待宰的生猪应当在规定的时间内运抵屠宰厂（场）进行检疫和检测。具体时间由市农业（畜牧兽医）行政管理部门根据检测技术水平确定。

[第 16 条 · 第一款准宰前置条件 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款准宰前置条件。生猪须经检疫且检疫、检测合格。 -/
def meetsPreSlaughterChecks (testPassed quarantined quarantinePassed : Bool) : Bool :=
  testPassed && (quarantined && quarantinePassed)

theorem meetsPreSlaughterChecksBoundary (q p : Bool) : meetsPreSlaughterChecks false q p = false := by
  rfl

example : meetsPreSlaughterChecks true true true = true := by decide
example : meetsPreSlaughterChecks false true true = false := by decide
```

</details>

> 第十七条　屠宰厂（场）生产生猪产品应当按照国家有关法律、法规以及有关的国家标准、行业标准的规定进行检疫、违禁药物含量等的检测和品质检验。

[第 17 条 · 产品检疫、检测与品质检验义务 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产品检疫、检测与品质检验义务。应按相关法律法规及国家、行业标准执行检疫、有关检测和品质检验。 -/
def meetsProductionInspectionDuties (qualityInspection quarantine prohibitedDrugTesting : Bool) : Bool :=
  qualityInspection && (quarantine && prohibitedDrugTesting)

theorem meetsProductionInspectionDutiesBoundary (q t : Bool) : meetsProductionInspectionDuties false q t = false := by
  rfl

example : meetsProductionInspectionDuties true true true = true := by decide
example : meetsProductionInspectionDuties false true true = false := by decide
```

</details>

> 第十九条　屠宰环节生猪产品的检疫和品质检验，必须与屠宰同步进行。经检疫、检验合格的生猪产品，由动物防疫监督机构和屠宰厂（场）分别出具动物产品检疫合格证明和畜产品检验合格证明，同时加盖或者加封验讫标志。
> 未经检疫、检验或者经检疫、检验以及检测不合格的生猪产品不得出厂（场）。
> 经检疫、检验、检测不合格的生猪和生猪产品，应当在检疫、检验、检测人员的监督下，按照国家有关规定处理。

[第 19 条 · 第二款出厂（场）前置条件 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款出厂（场）前置条件。产品未经检疫、检验或检疫、检验、检测不合格的，不得出厂。 -/
def meetsFactoryReleaseChecks (testPassed quarantined inspected quarantinePassed inspectionPassed : Bool) : Bool :=
  testPassed && (quarantined && inspected && quarantinePassed && inspectionPassed)

theorem meetsFactoryReleaseChecksBoundary (q i qp ip : Bool) : meetsFactoryReleaseChecks false q i qp ip = false := by
  rfl

example : meetsFactoryReleaseChecks true true true true true = true := by decide
example : meetsFactoryReleaseChecks true true false true true = false := by decide
```

</details>

> 第二十一条　禁止伪造、转让、涂改、冒用生猪屠宰许可证、动物产品检疫合格证明和畜产品检验合格证明。
> 3.  生猪产品流通管理

[第 21 条 · 证件禁止行为 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件禁止行为。禁止伪造、转让、涂改、冒用所列证件。 -/
inductive DocumentAct where
  | forge | transfer | alter | impersonate | display

inductive CoveredDocument where
  | slaughterLicense | quarantineCertificate | inspectionCertificate | other

def prohibitedDocumentAct (doc : CoveredDocument) (act : DocumentAct) : Bool :=
  match doc, act with
  | .other, _ | _, .display => false
  | _, _ => true

theorem listedActsProhibitedForSlaughterLicense :
    prohibitedDocumentAct .slaughterLicense .forge = true ∧
    prohibitedDocumentAct .slaughterLicense .transfer = true ∧
    prohibitedDocumentAct .slaughterLicense .alter = true ∧
    prohibitedDocumentAct .slaughterLicense .impersonate = true := by decide

example : prohibitedDocumentAct .inspectionCertificate .alter = true := by decide
example : prohibitedDocumentAct .quarantineCertificate .display = false := by decide
```

</details>

> 第二十二条　在本市流通的生猪产品应当是依法设立的屠宰厂（场）生产的，经检疫、检验合格的生猪产品。
> 生猪产品经营者、食堂，以及从事餐饮服务、肉制品加工的经营者不得经营、采购、使用有下列情形的生猪产品：
> （一）没有检疫、检验合格证明的；
> （二）腐败变质、污秽不洁或者有其他感官性状异常可能对人体健康有害的；
> （三）非法屠宰厂（场）生产的或者没有明确的生猪产品生产厂家标示的；
> （四）注水或者注入、涂抹了有毒、有害物质的；
> （五）法律、法规规定的有其他不得流通情形的生猪产品。

[第 22 条 · 第一款市内流通前置条件 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市内流通前置条件。产品须由依法设立的屠宰厂（场）生产，且检疫、检验合格。 -/
def meetsCirculationConditions (lawfulPlant quarantinePassed inspectionPassed : Bool) : Bool :=
  lawfulPlant && (quarantinePassed && inspectionPassed)

theorem meetsCirculationConditionsBoundary (q i : Bool) : meetsCirculationConditions false q i = false := by
  rfl

example : meetsCirculationConditions true true true = true := by decide
example : meetsCirculationConditions false true true = false := by decide
```

</details>

> 第二十五条　生猪产品经营者应当在其经营店档的显著位置如实明示所销售生猪产品质量安全的有关信息，包括：生猪产品生产厂家和检疫、检验合格证明等。

[第 25 条 · 经营店档主要公示义务 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营店档主要公示义务。经营者应在显著位置如实明示生产厂家、检疫和检验合格证明等。 -/
def meetsListedDisplayDuties (prominent truthful producerShown quarantineProofShown inspectionProofShown : Bool) : Bool :=
  prominent && (truthful && producerShown && quarantineProofShown && inspectionProofShown)

theorem meetsListedDisplayDutiesBoundary (t p q i : Bool) : meetsListedDisplayDuties false t p q i = false := by
  rfl

example : meetsListedDisplayDuties true true true true true = true := by decide
example : meetsListedDisplayDuties true false true true true = false := by decide
```

</details>

> 第二十七条　肉菜市场开办者、超市经营者应当在每月5日前，统一将上月登记的本市场内所经营生猪产品的来源、数量、品种等与生猪产品质量安全有关的信息，如实告知所在地的区生猪屠宰和生猪产品流通行政主管部门或者其派出机构。
> 生猪产品经营者应当按照本条例第二十三条规定登记的内容依照前款规定进行告知，但市场内的生猪产品零售者除外。
> 4.  其他规定

[第 27 条 · 告知义务的主体与每月期限 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 告知义务的主体与每月期限。肉菜市场开办者、超市经营者及市场内零售者以外的生猪产品经营者应于每月五日前告知。 -/
inductive MonthlyReporter where
  | marketOperator | supermarketOperator | marketRetailer | otherPorkOperator

def requiredReporter : MonthlyReporter → Bool
  | .marketRetailer => false
  | _ => true

def monthlyReportTimely (dayOfMonth : Nat) : Bool :=
  decide (1 ≤ dayOfMonth ∧ dayOfMonth < 5)

theorem fifthDayDoesNotMeetDeadline : monthlyReportTimely 5 = false := by decide

example : (requiredReporter .marketOperator && monthlyReportTimely 4) = true := by decide
example : (requiredReporter .marketRetailer && monthlyReportTimely 4) = false := by decide
```

</details>

> 第三十九条　从事餐饮服务的经营者以及食堂违反本条例第二十二条第二款规定，采购非法屠宰的生猪产品以及未经检疫、检验或者经检疫、检验不合格的生猪产品的，由卫生行政管理部门没收不合格生猪产品，处以一万元以上十万元以下罚款。
> 从事肉制品加工的经营者违反本条例第二十二条第二款规定，采购非法屠宰的生猪产品以及未经检疫、检验或者经检疫、检验不合格的生猪产品的，由质量监督行政管理部门没收不合格生猪产品，处以一万元以上十万元以下罚款。

[第 39 条 · 符合本条违法采购情形后的行政处理 · 查看 Lean 形式化](广州市生猪屠宰和生猪产品流通管理条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合本条违法采购情形后的行政处理。餐饮经营者和食堂由卫生行政管理部门处理，肉制品加工经营者由质量监督行政管理部门处理，均没收不合格产品且罚款一万至十万元。 -/
inductive PurchasingOperator where
  | catering | canteen | meatProcessor
inductive ConfiscatingAuthority where
  | health | qualitySupervision
  deriving DecidableEq

def confiscatingAuthority : PurchasingOperator → ConfiscatingAuthority
  | .catering | .canteen => .health
  | .meatProcessor => .qualitySupervision

def procurementFineInRange (yuan : Nat) : Bool :=
  decide (10000 ≤ yuan ∧ yuan ≤ 100000)

theorem fineEndpointsIncluded :
    procurementFineInRange 10000 = true ∧ procurementFineInRange 100000 = true := by decide

example : confiscatingAuthority .meatProcessor = .qualitySupervision ∧
    procurementFineInRange 10001 = true := by decide
example : confiscatingAuthority .canteen ≠ .qualitySupervision ∧
    procurementFineInRange 100001 = false := by decide
```

</details>

### [广州市电动自行车管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e)

索引公布日 2024-12-05，施行日 2024-12-30。

> 第五十二条　本规定所称电动自行车根据强制性国家标准予以认定。

[第 52 条 · 全文 · 查看 Lean 形式化](广州市电动自行车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。电动自行车依强制国家标准认定。 -/
def electricBicycleRecognition52 (vehicle assessedAgainstMandatoryNationalStandard complies : Bool) : Bool := vehicle && assessedAgainstMandatoryNationalStandard && complies
theorem electricBicycleRecognition52Positive : electricBicycleRecognition52 true true true = true := rfl
example : electricBicycleRecognition52 true true true = true := rfl
example : electricBicycleRecognition52 true false true = false := rfl
```

</details>

### [广州市白云山风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第三十三条　白云山风景名胜区保护范围内军事禁区和军事管理区的确定及其范围的划定和保护，依照《中华人民共和国军事设施保护法》和国家有关规定执行。

[第 33 条 · 法律转引 · 查看 Lean 形式化](广州市白云山风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律转引。保护范围内法定特殊区域划定和保护依军事设施保护法及国家规定。 -/
def baiyunSpecialAreaReferral33 (insideBaiyunProtection militaryRestricted militaryManagement statutoryNationalRules : Bool) : Bool := insideBaiyunProtection && (militaryRestricted || militaryManagement) && statutoryNationalRules
theorem baiyunSpecialAreaReferral33Positive : baiyunSpecialAreaReferral33 true false true true = true := rfl
example : baiyunSpecialAreaReferral33 true false true true = true := rfl
example : baiyunSpecialAreaReferral33 false false true true = false := rfl
```

</details>

### [广州市社会医疗保险条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12)

索引公布日 2018-12-21，施行日 2018-12-21。

> 第三条　本市建立与经济社会发展水平及参保人员基本医疗需求相适应、资金来源多渠道、待遇水平多层次、城乡一体化、可持续的社会医疗保险制度。

[第 3 条 · 基本医疗保险制度建设 · 查看 Lean 形式化](广州市社会医疗保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本医疗保险制度建设。社会医疗保险制度应兼顾经济社会发展、参保人员的基本医疗需求及资金、待遇、城乡和可持续性要求。 -/
def socialInsuranceDesignRule (matchesDevelopment matchesBasicNeeds multipleFundingSources tieredBenefits urbanRuralIntegration sustainable : Bool) : Bool := matchesDevelopment && matchesBasicNeeds && multipleFundingSources && tieredBenefits && urbanRuralIntegration && sustainable

theorem socialInsuranceDesign (matchesDevelopment matchesBasicNeeds multipleFundingSources tieredBenefits urbanRuralIntegration sustainable : Bool) : socialInsuranceDesignRule matchesDevelopment matchesBasicNeeds multipleFundingSources tieredBenefits urbanRuralIntegration sustainable = true ↔ matchesDevelopment = true ∧ matchesBasicNeeds = true ∧ multipleFundingSources = true ∧ tieredBenefits = true ∧ urbanRuralIntegration = true ∧ sustainable = true := by
  simp [socialInsuranceDesignRule, Bool.and_eq_true, and_assoc]

example : socialInsuranceDesignRule true true true true true true = true := by decide
example : socialInsuranceDesignRule true true true true true false = false := by decide
```

</details>

> 第四条　本市建立、完善包括大病医疗保险在内的补充医疗保险制度，满足参保人员多层次的医疗保障需求。

[第 4 条 · 补充医疗保险制度 · 查看 Lean 形式化](广州市社会医疗保险条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充医疗保险制度。建立完善涵盖大病医疗保险的补充制度，以满足多层次保障需求。 -/
def supplementalInsuranceDesignRule (establishedAndImproved includesCatastrophicCoverage addressesTieredNeeds : Bool) : Bool := establishedAndImproved && includesCatastrophicCoverage && addressesTieredNeeds

theorem supplementalInsuranceDesign (establishedAndImproved includesCatastrophicCoverage addressesTieredNeeds : Bool) : supplementalInsuranceDesignRule establishedAndImproved includesCatastrophicCoverage addressesTieredNeeds = true ↔ establishedAndImproved = true ∧ includesCatastrophicCoverage = true ∧ addressesTieredNeeds = true := by
  simp [supplementalInsuranceDesignRule, Bool.and_eq_true, and_assoc]

example : supplementalInsuranceDesignRule true true true = true := by decide
example : supplementalInsuranceDesignRule true true false = false := by decide
```

</details>

### [广州市禁止滥食野生动物条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f)

索引公布日 2020-05-14，施行日 2020-06-01。

> 第一条　为了维护生物安全和生态安全，防范重大公共卫生风险，保障人民群众生命健康安全，养成健康文明生活方式和良好饮食习惯，根据《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》和《中华人民共和国野生动物保护法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 禁止滥食野生动物条例的立法目的 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止滥食野生动物条例的立法目的。列举条文明确提出的生物安全、生态安全、公共卫生风险防范、生命健康和生活饮食习惯目的。 -/
inductive PolicyObjective where
  | biosecurity | ecologicalSafety | publicHealthRiskPrevention | lifeAndHealth | healthyCivilizedLifestyle | goodDietaryHabits | parkingManagement

def isStatedPurpose : PolicyObjective → Bool
  | .biosecurity | .ecologicalSafety | .publicHealthRiskPrevention | .lifeAndHealth | .healthyCivilizedLifestyle | .goodDietaryHabits => true
  | .parkingManagement => false

theorem statedPurposeBoundary :
    isStatedPurpose .biosecurity = true ∧ isStatedPurpose .parkingManagement = false := by decide

example : isStatedPurpose .ecologicalSafety = true := by decide
example : isStatedPurpose .parkingManagement = false := by decide
```

</details>

> 第三条　任何单位和个人不得以食用为目的猎捕、人工繁育、人工饲养禁止食用的野生动物。
> 因科研、展示、药用、物种保护等非食用用途需要猎捕、人工繁育、人工饲养禁止食用的野生动物的，依照有关法律、法规规定执行。

[第 3 条 · 捕猎、人工繁育和人工饲养禁止食用的野生动物 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捕猎、人工繁育和人工饲养禁止食用的野生动物。仅判断本条第一款的禁止条件，非食用用途另依有关法律法规。 -/
inductive WildlifeActivity where
  | hunting | artificialBreeding | artificialRaising

def foodPurposeProhibited (activity : WildlifeActivity) (bannedSpecies foodPurpose : Bool) : Bool :=
  match activity with
  | .hunting | .artificialBreeding | .artificialRaising => bannedSpecies && foodPurpose

theorem foodPurposeRequiresBoth (activity : WildlifeActivity) (bannedSpecies foodPurpose : Bool) :
    foodPurposeProhibited activity bannedSpecies foodPurpose = (bannedSpecies && foodPurpose) := by
  cases activity <;> rfl

example : foodPurposeProhibited .hunting true true = true := by decide
example : foodPurposeProhibited .artificialRaising true false = false := by decide
```

</details>

> 第五条　酒楼、餐馆、食堂、农庄、会所等餐饮服务提供者不得购买、储存、加工、出售禁止食用的野生动物及其制品，不得提供使用禁止食用的野生动物及其制品制作的食品。
> 酒楼、餐馆、食堂、农庄、会所等餐饮服务提供者不得制作含有禁止食用的野生动物及其制品的名称、别称、图案的招牌、菜谱或者其他宣传资料，用以招徕、诱导顾客。

[第 5 条 · 餐饮服务提供者的经营及宣传行为 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮服务提供者的经营及宣传行为。禁止相关购买、储存、加工、出售、供餐，以及用于招徕或诱导顾客的相关宣传。 -/
inductive CateringConduct where
  | buying | storing | processing | selling | servingFood | makingPromotion

def cateringProhibited (conduct : CateringConduct)
    (cateringProvider coveredObject solicitingCustomers : Bool) : Bool :=
  cateringProvider && coveredObject &&
    match conduct with
    | .makingPromotion => solicitingCustomers
    | .buying | .storing | .processing | .selling | .servingFood => true

theorem cateringPromotionRequiresSolicitation (purpose : Bool) :
    cateringProhibited .servingFood true true purpose = true ∧
    cateringProhibited .makingPromotion true true purpose = purpose := by
  cases purpose <;> decide

example : cateringProhibited .makingPromotion true true true = true := by decide
example : cateringProhibited .makingPromotion true true false = false := by decide
```

</details>

> 第六条　任何单位和个人不得以药膳的名义食用或者经营禁止食用的野生动物及其制品。
> 禁止食用的野生动物及其制品作为药品使用的，应当遵守有关药品管理的法律、法规。

[第 6 条 · 药膳名义下的食用和经营 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 药膳名义下的食用和经营。判断以药膳名义食用或经营禁止食用的野生动物及其制品的禁止条件。 -/
inductive MedicinalMealConduct where
  | eating | trading

def medicinalMealProhibited (conduct : MedicinalMealConduct) (coveredObject medicinalMealClaim : Bool) : Bool :=
  match conduct with
  | .eating | .trading => coveredObject && medicinalMealClaim

theorem medicinalMealRequiresBoth (conduct : MedicinalMealConduct) :
    medicinalMealProhibited conduct true true = true ∧
    medicinalMealProhibited conduct false true = false ∧
    medicinalMealProhibited conduct true false = false := by
  cases conduct <;> decide

example : medicinalMealProhibited .trading true true = true := by decide
example : medicinalMealProhibited .eating false true = false := by decide
```

</details>

> 第十一条　市各级人民政府及其林业、农业农村等行政管理部门应当采取多种方式，组织开展禁止滥食野生动物的宣传教育和科学知识普及工作，提高市民生命健康安全意识和对野生动物的保护意识。
> 教育行政管理部门应当指导学校开展禁止滥食野生动物知识教育。
> 司法行政部门应当加强对国家、省和市出台的有关禁止滥食野生动物法律、法规的宣传教育工作。
> 工会、共青团、妇联、工商联等人民团体和居民委员会、村民委员会应当结合各自的职能和地方实际情况，灵活运用各种方式开展禁止滥食野生动物的宣传教育。
> 新闻媒体应当加强禁止滥食野生动物的宣传和舆论监督。

[第 11 条 · 宣传教育分工 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育分工。按原文核对教育行政管理部门、司法行政部门与新闻媒体的明确职责。 -/
inductive EducationBody where
  | educationAdministration | justiceAdministration | newsMedia

inductive EducationDuty where
  | guideSchools | publicizeLaws | publicizeBan | publicOpinionOversight

def hasEducationDuty : EducationBody → EducationDuty → Bool
  | .educationAdministration, .guideSchools => true
  | .justiceAdministration, .publicizeLaws => true
  | .newsMedia, .publicizeBan | .newsMedia, .publicOpinionOversight => true
  | _, _ => false

theorem schoolGuidanceAndMediaOversight :
    hasEducationDuty .educationAdministration .guideSchools = true ∧
    hasEducationDuty .newsMedia .publicOpinionOversight = true := by decide

example : hasEducationDuty .justiceAdministration .publicizeLaws = true := by decide
example : hasEducationDuty .newsMedia .guideSchools = false := by decide
```

</details>

> 第十三条　公职人员、先进模范人物、社会公众人物应当在禁止滥食野生动物工作中发挥表率作用。

[第 13 条 · 发挥表率作用的主体 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发挥表率作用的主体。判断公职人员、先进模范人物或社会公众人物是否具备本条列举的主体身份。 -/
def hasRoleModelDuty (publicOfficial exemplaryFigure publicFigure : Bool) : Bool :=
  publicOfficial || exemplaryFigure || publicFigure

theorem singleListedRoleQualifies :
    hasRoleModelDuty true false false = true ∧
    hasRoleModelDuty false true false = true ∧
    hasRoleModelDuty false false true = true := by decide

example : hasRoleModelDuty false false true = true := by decide
example : hasRoleModelDuty false false false = false := by decide
```

</details>

> 第十八条　市人民政府应当与海关建立禁止滥食野生动物的执法协作机制，支持海关依法查处禁止食用的野生动物及其制品进出口违法行为。

[第 18 条 · 市政府与海关的执法协作 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府与海关的执法协作。区分市政府与海关之间的协作义务和对照机关组合。 -/
inductive PublicAuthority where
  | cityGovernment | districtGovernment | customs

def requiresCustomsCooperation : PublicAuthority → PublicAuthority → Bool
  | .cityGovernment, .customs => true
  | _, _ => false

theorem cityGovernmentAndCustomsNamed :
    requiresCustomsCooperation .cityGovernment .customs = true ∧
    requiresCustomsCooperation .districtGovernment .customs = false := by decide

example : requiresCustomsCooperation .cityGovernment .customs = true := by decide
example : requiresCustomsCooperation .cityGovernment .districtGovernment = false := by decide
```

</details>

> 第十九条　市、区人民代表大会常务委员会可以通过执法检查、听取专项工作报告、询问和质询等方式加强对禁止滥食野生动物工作的监督。

[第 19 条 · 市、区人大常委会的监督 · 查看 Lean 形式化](广州市禁止滥食野生动物条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区人大常委会的监督。核对市、区人大常委会可以采用的明列监督方式。 -/
inductive OversightBody where
  | cityCongressStandingCommittee | districtCongressStandingCommittee | municipalGovernment

inductive OversightMethod where
  | enforcementInspection | specialReport | inquiry | interpellation | permitApproval

def hasListedOversightMethod (body : OversightBody) (method : OversightMethod) : Bool :=
  match body, method with
  | .municipalGovernment, _ | _, .permitApproval => false
  | _, _ => true

theorem reportsAndInterpellationsListed :
    hasListedOversightMethod .cityCongressStandingCommittee .specialReport = true ∧
    hasListedOversightMethod .districtCongressStandingCommittee .interpellation = true := by decide

example : hasListedOversightMethod .districtCongressStandingCommittee .inquiry = true := by decide
example : hasListedOversightMethod .cityCongressStandingCommittee .permitApproval = false := by decide
```

</details>

### [广州市科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第二十八条　每年五月第三个星期六为本市“科技开放日”。政府投资建设的科普基地，高等学校、科研机构、企业和其他组织具有科普功能、非涉密的实验室、陈列室等场所、设施，在开放日应当向公众免费开放。

[第 28 条 · 科技开放日和免费范围 · 查看 Lean 形式化](广州市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技开放日和免费范围。五月第三个星期六为开放日，政府投建科普基地及具科普功能非涉密场所设施免费开放。 -/
def scienceOpenDay (month saturdayOrdinal : Nat) : Bool := (month == 5) && (saturdayOrdinal == 3)
def scienceFreeAccessRequired (openDay governmentFundedScienceBase publicEducationFunction nonSecret : Bool) : Bool :=
  openDay && (governmentFundedScienceBase || (publicEducationFunction && nonSecret))
theorem scienceOpenDayFreeAccessIff (governmentFundedScienceBase publicEducationFunction nonSecret : Bool) :
    scienceFreeAccessRequired true governmentFundedScienceBase publicEducationFunction nonSecret = true ↔
    governmentFundedScienceBase = true ∨ (publicEducationFunction = true ∧ nonSecret = true) := by
  simp [scienceFreeAccessRequired, Bool.and_eq_true, Bool.or_eq_true]
example : scienceFreeAccessRequired (scienceOpenDay 5 3) false true true = true := by decide
example : scienceFreeAccessRequired (scienceOpenDay 5 2) true true true = false := by decide
```

</details>

### [广州市科技创新条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6)

索引公布日 2021-04-07，施行日 2021-07-01。

> 第十九条　坚持围绕产业链的核心环节和城市建设服务的重大问题，支持人工智能、集成电路、智能网联汽车、生物医药、脑科学与类脑研究、新能源、新材料等关键领域核心技术开发，积极参与国家战略性科学计划和科学工程，加强科学探索和技术攻关，突出关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新，形成持续创新的系统能力。

[第 19 条 · 创新扶持原则 · 查看 Lean 形式化](广州市科技创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新扶持原则。围绕产业链关键环节及城市建设重大问题，支持所列关键领域，参与国家战略计划工程，突出共性、前沿、工程和颠覆性创新并构建持续创新能力。 -/
def municipalInnovationSupport (focusesOnIndustryAndCityPriorities supportsKeyFields participatesInNationalPlansAndProjects strengthensResearch promotesKeySharedTechnology promotesFrontierTechnology promotesEngineering promotesDisruptiveInnovation buildsSustainedCapacity : Bool) : Bool :=
  focusesOnIndustryAndCityPriorities && supportsKeyFields && participatesInNationalPlansAndProjects && strengthensResearch && promotesKeySharedTechnology && promotesFrontierTechnology && promotesEngineering && promotesDisruptiveInnovation && buildsSustainedCapacity

theorem municipalInnovationSupportIff (focusesOnIndustryAndCityPriorities supportsKeyFields participatesInNationalPlansAndProjects strengthensResearch promotesKeySharedTechnology promotesFrontierTechnology promotesEngineering promotesDisruptiveInnovation buildsSustainedCapacity : Bool) :
    municipalInnovationSupport focusesOnIndustryAndCityPriorities supportsKeyFields participatesInNationalPlansAndProjects strengthensResearch promotesKeySharedTechnology promotesFrontierTechnology promotesEngineering promotesDisruptiveInnovation buildsSustainedCapacity = true ↔ focusesOnIndustryAndCityPriorities = true ∧ supportsKeyFields = true ∧ participatesInNationalPlansAndProjects = true ∧ strengthensResearch = true ∧ promotesKeySharedTechnology = true ∧ promotesFrontierTechnology = true ∧ promotesEngineering = true ∧ promotesDisruptiveInnovation = true ∧ buildsSustainedCapacity = true := by
  simp [municipalInnovationSupport, Bool.and_eq_true, and_assoc]

example : municipalInnovationSupport true true true true true true true true true = true := by decide
example : municipalInnovationSupport false true true true true true true true true = false := by decide
example : municipalInnovationSupport true false true true true true true true true = false := by decide
example : municipalInnovationSupport true true false true true true true true true = false := by decide
example : municipalInnovationSupport true true true false true true true true true = false := by decide
example : municipalInnovationSupport true true true true false true true true true = false := by decide
example : municipalInnovationSupport true true true true true false true true true = false := by decide
example : municipalInnovationSupport true true true true true true false true true = false := by decide
example : municipalInnovationSupport true true true true true true true false true = false := by decide
example : municipalInnovationSupport true true true true true true true true false = false := by decide
```

</details>

> 第五十二条　高等学校、科研机构等事业单位职务科技成果转化所得收益用于在编在职人员的奖励部分，纳入事业单位绩效工资管理并进行绩效工资总量申报核定，但不纳入单位绩效工资总量基数调控。
> 国有企业对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出，计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。

[第 52 条 · 转化奖励的工资核算 · 查看 Lean 形式化](广州市科技创新条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转化奖励的工资核算。事业单位编内在职人员相应奖励纳入绩效及申报核定而不进基数；国企重要贡献者相关支出计入当年度工资总额，但不受总额限制且不计入基数。 -/
inductive ResearchEmployer where
  | publicInstitution | stateEnterprise | other
structure RewardAccounting where
  performancePay : Bool
  performanceDeclaration : Bool
  currentPayroll : Bool
  limitedByCurrentPayroll : Bool
  contributesToPayrollBase : Bool
  deriving DecidableEq
def researchRewardAccounting (unit : ResearchEmployer) (qualifying : Bool) : Option RewardAccounting :=
  if qualifying then
    match unit with
    | .publicInstitution => some ⟨true, true, false, false, false⟩
    | .stateEnterprise => some ⟨false, false, true, false, false⟩
    | .other => none
  else none
theorem stateEnterpriseRewardAccounting :
    researchRewardAccounting .stateEnterprise true = some ⟨false, false, true, false, false⟩ := by rfl
example : researchRewardAccounting .publicInstitution true = some ⟨true, true, false, false, false⟩ := by decide
example : researchRewardAccounting .stateEnterprise false = none := by decide
```

</details>

> 第九十四条　本条例有关高等学校、科研机构的规定，适用于医疗卫生和文化机构。

[第 94 条 · 条款适用主体扩展 · 查看 Lean 形式化](广州市科技创新条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条款适用主体扩展。关于高校和科研机构的有关规定亦适用于医疗卫生和文化机构。 -/
inductive InstitutionKind where
  | educationOrResearch | healthCare | culture | other
  deriving DecidableEq
def researchInstitutionRulesApply (kind : InstitutionKind) : Bool := kind != .other
theorem researchRulesExpandedInstitutions :
    researchInstitutionRulesApply .healthCare = true ∧ researchInstitutionRulesApply .culture = true := by decide
example : researchInstitutionRulesApply .culture = true := by decide
example : researchInstitutionRulesApply .other = false := by decide
```

</details>

### [广州市绣花式城市治理规定](https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8)

索引公布日 2024-10-12，施行日 2024-11-01。

> 第一条　为了践行“人民城市人民建，人民城市为人民”理念，压实城市治理责任，提高城市治理水平，进一步提升人民群众的获得感、幸福感、安全感，根据有关法律法规，结合本市实际，制定本规定。

[第 1 条 · 绣花式城市治理规定的立法目的 · 查看 Lean 形式化](广州市绣花式城市治理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绣花式城市治理规定的立法目的。列举人民城市理念、治理责任、治理水平和群众感受方面的明确立法目的。 -/
inductive PolicyObjective where
  | peopleCenteredCity | accountability | governanceQuality | senseOfGain | happiness | senseOfSecurity | retailLicensing

def isStatedPurpose : PolicyObjective → Bool
  | .peopleCenteredCity | .accountability | .governanceQuality | .senseOfGain | .happiness | .senseOfSecurity => true
  | .retailLicensing => false

theorem statedPurposeBoundary :
    isStatedPurpose .peopleCenteredCity = true ∧ isStatedPurpose .retailLicensing = false := by decide

example : isStatedPurpose .accountability = true := by decide
example : isStatedPurpose .retailLicensing = false := by decide
```

</details>

### [广州市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1)

索引公布日 2022-08-13，施行日 2022-10-01。

> 第七十二条　军事禁区和军事管理区的绿化建设与管理，依照《中国人民解放军绿化条例》和国家有关规定执行。

[第 72 条 · 法定范围和转引 · 查看 Lean 形式化](广州市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定范围和转引。军事禁区和管理区的绿化依据相关法规及国家规定。 -/
def specialAreaGreeningReferral72 (militaryRestricted militaryManagement greeningConstruction greeningManagement nationalRules : Bool) : Bool := (militaryRestricted || militaryManagement) && (greeningConstruction || greeningManagement) && nationalRules
theorem specialAreaGreeningReferral72Positive : specialAreaGreeningReferral72 false true false true true = true := rfl
example : specialAreaGreeningReferral72 false true false true true = true := rfl
example : specialAreaGreeningReferral72 false false false true true = false := rfl
```

</details>

### [广州市邮政管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20)

索引公布日 2020-08-20，施行日 2020-08-20。

> 第二十四条　收件人领取给据邮件或汇款，凭本人居民身份证或户口簿等有效身份证件，并在相关单式上盖章或签名。

[第 24 条 · 收件凭证和签收 · 查看 Lean 形式化](广州市邮政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收件凭证和签收。领取给据邮件或汇款须出示本人有效身份证明，并在单式盖章或签名。 -/
def postalCollectionComplies (validOwnIdentity stamped signed : Bool) : Bool :=
  validOwnIdentity && (stamped || signed)
theorem postalCollectionReceiptIff (validOwnIdentity stamped signed : Bool) :
    postalCollectionComplies validOwnIdentity stamped signed = true ↔
    validOwnIdentity = true ∧ (stamped = true ∨ signed = true) := by
  simp [postalCollectionComplies, Bool.and_eq_true, Bool.or_eq_true]
example : postalCollectionComplies true false true = true := by decide
example : postalCollectionComplies false true true = false := by decide
```

</details>

### [广州市野生动物放生管理规定](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8)

索引公布日 2023-10-13，施行日 2023-11-01。

> 第一条　为了规范野生动物放生行为，防范外来物种侵害，保护生物安全和生态环境，根据《中华人民共和国生物安全法》《中华人民共和国野生动物保护法》等有关法律法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广州市野生动物放生管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范放生行为、防范外来物种侵害并保护生物安全及生态环境。 -/
inductive ReleasePurpose where
  | regulateRelease | preventInvasiveHarm | protectBiosafety | protectEnvironment
  deriving DecidableEq

def listedReleasePurposes : List ReleasePurpose :=
  [.regulateRelease, .preventInvasiveHarm, .protectBiosafety, .protectEnvironment]

theorem allReleasePurposesListed (purpose : ReleasePurpose) :
    purpose ∈ listedReleasePurposes := by
  cases purpose <;> decide

example : ReleasePurpose.protectEnvironment ∈ listedReleasePurposes := by decide
example : listedReleasePurposes.length ≠ 3 := by decide
```

</details>

### [广州市销售燃放烟花爆竹管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf)

索引公布日 2015-12-23。

> 第二条　本市越秀区、海珠区、荔湾区、天河区、白云区范围内，禁止任何单位和个人燃放烟花、爆竹。
> 本市花都区、番禺区、黄埔区、从化区、增城区以下区域内，禁止任何单位和个人燃放烟花、爆竹：
> （一）花都区雅瑶镇以及三东路以南，106国道以西，107国道以东，新街河以北的范围内；
> （二）番禺区市桥河以北、东环路至西环路（市桥二桥至市桥三桥）的范围内；
> （三）黄埔区除永和街和九龙镇镇龙社区、镇龙村、迳头村、九楼村、大坦村、麦村、金坑村、均和村、福洞村、福山村、大涵村、汤村、旺村、新田村、洋田村之外的范围内；
> （四）从化区街口城区的范围内；
> （五）增城区中心城区各居民委员会管理的范围内，城丰村、夏街村、西山村斋路自然村、罗岗石角新村，广汕公路雁塔大桥西至三联路口、荔城大道的范围内。
> 本市禁止燃放烟花、爆竹范围的设定或变更，由市人民政府提请市人大常委会批准。、

[第 2 条 · 第三款禁放范围的设定或变更程序 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款禁放范围的设定或变更程序。由市人民政府提请市人大常委会批准。 -/
def meetsZoneChangeProcedure (standingCommitteeApproval municipalGovernmentSubmission : Bool) : Bool :=
  standingCommitteeApproval && municipalGovernmentSubmission

theorem meetsZoneChangeProcedureBoundary (submission : Bool) : meetsZoneChangeProcedure false submission = false := by
  rfl

example : meetsZoneChangeProcedure true true = true := by decide
example : meetsZoneChangeProcedure false true = false := by decide
```

</details>

> 第三条　本规定所指的烟花是用火药制成的，燃放时能形成色彩、图案，产生音响等，以视觉效果为主的产品；爆竹是用火药制成的，以点燃、摩擦、撞击、投掷等方式引爆，产生爆音、闪光等，以听觉效果为主的产品。

[第 3 条 · 产品定义中的主要效果 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产品定义中的主要效果。烟花以视觉效果为主，爆竹以听觉效果为主。本模型仅表达主要效果。 -/
inductive ProductClass where
  | fireworks | firecrackers
inductive PrincipalEffect where
  | visual | auditory
  deriving DecidableEq

def principalEffect : ProductClass → PrincipalEffect
  | .fireworks => .visual
  | .firecrackers => .auditory

theorem principalEffectsDiffer :
    principalEffect .fireworks ≠ principalEffect .firecrackers := by decide

example : principalEffect .fireworks = .visual := by decide
example : principalEffect .firecrackers ≠ .visual := by decide
```

</details>

> 第七条　在本市禁放烟花、爆竹的范围内，不准销售烟花、爆竹。
> 本市向外地批发烟花、爆竹的主营单位，须向本市安全生产监督管理部门申请专营许可证，并向所在地的工商行政管理部门申请领取营业执照，方准经营。

[第 7 条 · 第二款外地批发主营单位的证照前置条件 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款外地批发主营单位的证照前置条件。向外地批发的主营单位应具备专营许可证和营业执照。 -/
def meetsWholesaleLicensing (businessLicense specialLicense : Bool) : Bool :=
  businessLicense && specialLicense

theorem meetsWholesaleLicensingBoundary (special : Bool) : meetsWholesaleLicensing false special = false := by
  rfl

example : meetsWholesaleLicensing true true = true := by decide
example : meetsWholesaleLicensing false true = false := by decide
```

</details>

> 第八条　运入本市的烟花、爆竹，必须持有当地区以上公安机关签发的爆炸物品运输许可证，并经本市公安局许可。

[第 8 条 · 运入本市的行政许可 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运入本市的行政许可。须有当地符合层级要求的公安机关签发的运输许可证并经本市公安局许可。 -/
def meetsInboundPermission (cityPoliceApproval qualifyingLocalPermit : Bool) : Bool :=
  cityPoliceApproval && qualifyingLocalPermit

theorem meetsInboundPermissionBoundary (permit : Bool) : meetsInboundPermission false permit = false := by
  rfl

example : meetsInboundPermission true true = true := by decide
example : meetsInboundPermission true false = false := by decide
```

</details>

> 第九条　禁止携带烟花、爆竹乘坐车、船、飞机等公共交通工具。不得在托运的行李和邮寄的包裹中夹带烟花、爆竹。

[第 9 条 · 公共交通、托运行李和邮寄包裹禁令 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通、托运行李和邮寄包裹禁令。禁止携带烟花爆竹乘坐公共交通，并禁止在托运行李或邮寄包裹中夹带。 -/
inductive TransportChannel where
  | publicTransit | checkedBaggage | mailedParcel | other

def prohibitedCarry (channel : TransportChannel) (containsCoveredGoods : Bool) : Bool :=
  match channel with
  | .publicTransit | .checkedBaggage | .mailedParcel => containsCoveredGoods
  | .other => false

theorem listedChannelsProhibited :
    prohibitedCarry .publicTransit true = true ∧
    prohibitedCarry .checkedBaggage true = true ∧
    prohibitedCarry .mailedParcel true = true := by decide

example : prohibitedCarry .mailedParcel true = true := by decide
example : prohibitedCarry .publicTransit false = false := by decide
```

</details>

> 第十七条　本市过去有关销售、燃放烟花、爆竹的规定，与本规定不一致的，按本规定执行。

[第 17 条 · 市内旧规冲突时的适用规则 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市内旧规冲突时的适用规则。本市过去有关销售、燃放的规定与本规定不一致时按本规定执行。 -/
def triggersConflictingRulePriority (inconsistent coveredPriorLocalRule : Bool) : Bool :=
  inconsistent && coveredPriorLocalRule

theorem triggersConflictingRulePriorityBoundary (oldRule : Bool) : triggersConflictingRulePriority false oldRule = false := by
  rfl

example : triggersConflictingRulePriority true true = true := by decide
example : triggersConflictingRulePriority true false = false := by decide
```

</details>

> 第十九条　本规定自1992年6月1日起施行

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](广州市销售燃放烟花爆竹管理规定.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自1992年6月1日起施行。以 YYYYMMDD 编码的有效公历日期为输入。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def atOrAfterFireworksCommencement (dateCode : Nat) : Bool :=
  decide (19920601 ≤ dateCode)

theorem fireworksCommencementBoundary :
    atOrAfterFireworksCommencement 19920601 = true ∧
    atOrAfterFireworksCommencement 19920531 = false := by decide

example : atOrAfterFireworksCommencement 19920601 = true := by decide
example : atOrAfterFireworksCommencement 19920531 = false := by decide
```

</details>

### [广州市预防职务犯罪条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36)

索引公布日 2014-08-12。

> 第八条　预防职务犯罪以国家机关和有关单位中担任领导职务的工作人员和重要领域、关键环节的工作人员以及职务犯罪易发、多发岗位的工作人员为重点对象。

[第 8 条 · 预防工作的重点对象 · 查看 Lean 形式化](广州市预防职务犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防工作的重点对象。将有关单位人员中的领导职务、重要领域、关键环节以及职务犯罪易发或多发岗位分别列入重点对象。 -/
def preventionPriority (coveredUnit leadership importantField criticalStage offenseProne frequentOffenses : Bool) : Bool :=
  coveredUnit && (leadership || importantField || criticalStage || offenseProne || frequentOffenses)

theorem coveredLeaderIsPreventionPriority (importantField criticalStage offenseProne frequentOffenses : Bool) :
    preventionPriority true true importantField criticalStage offenseProne frequentOffenses = true := rfl

example : preventionPriority true false false false true false = true := rfl
example : preventionPriority true false false false false false = false := rfl
```

</details>

### [广州市饮用水水源污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d)

索引公布日 2023-10-13，施行日 2023-11-01。

> 第十四条　饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，以及饮用水水源二级保护区内已建成的排放污染物的建设项目，依照《中华人民共和国水污染防治法》《广东省水污染防治条例》的相关规定责令拆除或者关闭。

[第 14 条 · 责令拆除或关闭 · 查看 Lean 形式化](广州市饮用水水源污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令拆除或关闭。已建成项目在一级保护区且与供水设施和保护水源无关，或在二级保护区且排污时，依有关法律法规责令拆除或关闭。 -/
inductive WaterSourceZone where
  | primary | secondary | outside
def waterProjectOrderRequired (zone : WaterSourceZone) (completed relatedWaterSupply
    relatedSourceProtection dischargesPollutants : Bool) : Bool :=
  completed && match zone with
  | .primary => !(relatedWaterSupply || relatedSourceProtection)
  | .secondary => dischargesPollutants
  | .outside => false
theorem secondaryWaterZoneOrderIff (completed relatedWaterSupply relatedSourceProtection dischargesPollutants : Bool) :
    waterProjectOrderRequired .secondary completed relatedWaterSupply relatedSourceProtection dischargesPollutants = true ↔
    completed = true ∧ dischargesPollutants = true := by
  simp [waterProjectOrderRequired, Bool.and_eq_true]
example : waterProjectOrderRequired .primary true false false false = true := by decide
example : waterProjectOrderRequired .secondary true false false false = false := by decide
```

</details>

### [广州早茶传承保护规定](https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html)

2026年1月21日市人大常委会通过，2026年3月26日省人大常委会批准。

> 第八条　广州早茶经营者应当保障消费者的知情权和选择权，在菜单上或者以其他显著方式，向消费者明示早茶食品以传统方式现场制作或者非传统方式制作。销售以传统方式现场制作和非传统方式制作的同一种早茶食品，可以实行不同价格。
> 以传统方式现场制作的早茶食品，从食品制成到提供食用时间不超过二十四小时；因传统技艺制作需要超过二十四小时的，由市餐饮相关行业协会等予以明确。
> 广州早茶经营者应当通过设立透明式、开放式、视频监控式厨房或者参观通道等形式，向消费者展示广式点心等食品加工制作过程。

[第 8 条 · 第二款 · 查看 Lean 形式化](广州早茶传承保护规定.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def withinOrdinaryLimit (made served : Nat) : Prop :=
  made ≤ served ∧ served - made ≤ 24 * 60 * 60

theorem firstSecondOver (made served : Nat) (ordered : made ≤ served) :
    ¬ withinOrdinaryLimit made served ↔ made + 86401 ≤ served := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : withinOrdinaryLimit t (t + 86400) := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : ¬ withinOrdinaryLimit t (t + 86401) := by
  unfold withinOrdinaryLimit
  omega

example : ¬ withinOrdinaryLimit 100 99 := by unfold withinOrdinaryLimit; omega
```

</details>

### [广州经济技术开发区条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94)

索引公布日 2024-10-12，施行日 2024-11-01。

> 第二条　本条例适用于经国务院批准设立的广州经济技术开发区（以下简称开发区）的规划、建设、发展、管理和服务等活动。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](广州经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。适用于经国务院批准设立的广州经济技术开发区的规划、建设、发展、管理和服务等活动。 -/
inductive ZoneActivity where
  | planning | construction | development | management | service | other

def coveredZoneActivity (inApprovedGuangzhouZone : Bool) (activity : ZoneActivity) : Bool :=
  inApprovedGuangzhouZone && (match activity with
    | .planning | .construction | .development | .management | .service => true
    | .other => false)

theorem listedActivityOutsideZoneFails (activity : ZoneActivity) :
    coveredZoneActivity false activity = false := by rfl

example : coveredZoneActivity true .planning = true := by decide
example : coveredZoneActivity false .service = false := by decide
```

</details>

### [广州市南沙人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752)

索引公布日 2026-10-14。

> 第二十条　本条例自2026年11月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [广州市中小学生心理健康促进条例](原文/广州市中小学生心理健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f) | 35 | [1](广州市中小学生心理健康促进条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 并列三项任务](条文补录1101.lean#L26) · [第 4 条 · 并列义务](条文补录401.lean#L145) · [5](广州市中小学生心理健康促进条例.lean#L24) · [6](广州市中小学生心理健康促进条例.lean#L37) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L240) · [第 9 条 · 义务](行为规范001.lean#L244) · [10](广州市中小学生心理健康促进条例.lean#L50) · [第 11 条 · 义务](行为规范001.lean#L248) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 数量下限](条文补录101.lean#L13) · [第 14 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L252) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 18 条 · 及时办理](条文补录1201.lean#L13) · [19](广州市中小学生心理健康促进条例.lean#L71) · [第 20 条 · 义务](行为规范001.lean#L256) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 22 条 · 立即办理](条文补录1201.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L260) · [第 24 条 · 会同办理](条文补录1201.lean#L39) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L264) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 29 条 · 义务](行为规范001.lean#L268) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [31](广州市中小学生心理健康促进条例.lean#L85) · [32](广州市中小学生心理健康促进条例.lean#L106) · [33](广州市中小学生心理健康促进条例.lean#L124) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 何时开始施行](条文补录001.lean#L130) |
| [广州市人才市场管理条例](原文/广州市人才市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c) | 29 | [1](广州市人才市场管理条例.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [4](广州市人才市场管理条例.lean#L24) · [第 5 条 · 全部条件](条文补录001.lean#L171) · [第 6 条 · 制定编制主体](条文补录2201.lean#L25) · [第 7 条 · 日数余量](条文补录001.lean#L189) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L317) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 义务与禁止](条文补录601.lean#L79) · [12](广州市人才市场管理条例.lean#L40) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 条件义务](条文补录401.lean#L171) · [第 16 条 · 遵守执行核对](条文补录3801.lean#L12) · [17](广州市人才市场管理条例.lean#L55) · [18](广州市人才市场管理条例.lean#L69) · [第 19 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [20](广州市人才市场管理条例.lean#L82) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [22](广州市人才市场管理条例.lean#L95) · [第 23 条 · 任一情形](条文补录001.lean#L202) · [第 24 条 · 罚款区间](数值规则.lean#L56) · [第 25 条 · 同版引条前件](条文补录10201.lean#L48) · [第 26 条 · 同版引条前件](条文补录10201.lean#L66) · [27](广州市人才市场管理条例.lean#L113) · [28](广州市人才市场管理条例.lean#L130) · [第 29 条 · 何时开始施行](条文补录14201.lean#L42) |
| [广州市人民防空管理规定](原文/广州市人民防空管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6) | 59 | [1](广州市人民防空管理规定.lean#L11) · [2](广州市人民防空管理规定.lean#L24) · [3](广州市人民防空管理规定.lean#L37) · [4](广州市人民防空管理规定.lean#L53) · [5](广州市人民防空管理规定.lean#L66) · [6](广州市人民防空管理规定.lean#L82) · [7](广州市人民防空管理规定.lean#L101) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L65) · [9](广州市人民防空管理规定.lean#L120) · [10](广州市人民防空管理规定.lean#L134) · [11](广州市人民防空管理规定.lean#L149) · [第 12 条 · 并列义务](条文补录401.lean#L184) · [13](广州市人民防空管理规定.lean#L165) · [14](广州市人民防空管理规定.lean#L180) · [15](广州市人民防空管理规定.lean#L205) · [16](广州市人民防空管理规定.lean#L218) · [17](广州市人民防空管理规定.lean#L232) · [第 18 条 · 主体许可行为](条文补录901.lean#L90) · [第 19 条 · 并列义务](条文补录401.lean#L197) · [20](广州市人民防空管理规定.lean#L246) · [第 21 条 · 分项义务](条文补录301.lean#L120) · [22](广州市人民防空管理规定.lean#L260) · [23](广州市人民防空管理规定.lean#L273) · [24](广州市人民防空管理规定.lean#L287) · [25](广州市人民防空管理规定.lean#L301) · [26](广州市人民防空管理规定.lean#L315) · [27](广州市人民防空管理规定.lean#L555) · [28](广州市人民防空管理规定.lean#L572) · [29](广州市人民防空管理规定.lean#L329) · [第 30 条 · 工作日数余量](条文补录001.lean#L217) · [31](广州市人民防空管理规定.lean#L342) · [第 32 条 · 期限余量](数值规则.lean#L72) · [第 33 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 34 条 · 义务](行为规范001.lean#L324) · [第 35 条 · 分句条件义务](条文补录601.lean#L105) · [第 36 条 · 工作日数余量](条文补录001.lean#L237) · [第 37 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L64) · [39](广州市人民防空管理规定.lean#L362) · [40](广州市人民防空管理规定.lean#L375) · [第 41 条 · 分项义务](条文补录301.lean#L142) · [第 42 条 · 分项义务](条文补录301.lean#L162) · [43](广州市人民防空管理规定.lean#L389) · [44](广州市人民防空管理规定.lean#L402) · [45](广州市人民防空管理规定.lean#L417) · [46](广州市人民防空管理规定.lean#L434) · [第 47 条 · 工作日数余量](条文补录001.lean#L259) · [第 48 条 · 列举情形之一](条文补录301.lean#L184) · [49](广州市人民防空管理规定.lean#L453) · [50](广州市人民防空管理规定.lean#L467) · [第 51 条 · 工作日数余量](条文补录001.lean#L275) · [第 52 条 · 义务](行为规范001.lean#L328) · [第 53 条 · 两项禁止](条文补录601.lean#L118) · [第 54 条 · 义务](行为规范001.lean#L332) · [第 55 条 · 任一情形](条文补录001.lean#L291) · [56](广州市人民防空管理规定.lean#L480) · [57](广州市人民防空管理规定.lean#L493) · [58](广州市人民防空管理规定.lean#L514) · [59](广州市人民防空管理规定.lean#L532) |
| [广州市传统风貌建筑保护规定](原文/广州市传统风貌建筑保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a) | 21 | [1](广州市传统风貌建筑保护规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 登记备案要求](条文补录2401.lean#L76) · [第 7 条 · 义务](行为规范001.lean#L394) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L398) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L402) · [第 12 条 · 禁止](行为规范001.lean#L406) · [第 13 条 · 数量上限](条文补录101.lean#L116) · [第 14 条 · 条件义务](条文补录401.lean#L314) · [第 15 条 · 义务](行为规范001.lean#L410) · [第 16 条 · 义务](行为规范001.lean#L414) · [第 17 条 · 义务](行为规范001.lean#L418) · [第 18 条 · 义务](行为规范001.lean#L422) · [第 19 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 20 条 · 罚款区间](数值规则.lean#L102) · [第 21 条 · 何时开始施行](条文补录001.lean#L358) |
| [广州市供水用水条例](原文/广州市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L492) · [第 7 条 · 义务](行为规范001.lean#L496) · [第 8 条 · 义务](行为规范001.lean#L500) · [第 9 条 · 义务](行为规范001.lean#L504) · [第 10 条 · 条件义务](条文补录401.lean#L327) · [第 11 条 · 鼓励事项](条文补录1501.lean#L124) · [第 12 条 · 办理管理主体](条文补录2201.lean#L51) · [第 13 条 · 工作日数余量](条文补录001.lean#L384) · [第 14 条 · 并列公开核对](条文补录2301.lean#L40) · [15](广州市供水用水条例.lean#L11) · [第 16 条 · 禁止](行为规范001.lean#L508) · [第 17 条 · 义务](行为规范001.lean#L512) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 19 条 · 工作日数余量](条文补录001.lean#L398) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 23 条 · 立即办理](条文补录1201.lean#L130) · [第 24 条 · 分项义务](条文补录301.lean#L262) · [第 25 条 · 工作日数余量](条文补录001.lean#L413) · [第 26 条 · 义务](行为规范001.lean#L516) · [第 27 条 · 义务](行为规范001.lean#L520) · [第 28 条 · 义务](行为规范001.lean#L524) · [第 29 条 · 期限余量](数值规则.lean#L118) · [第 30 条 · 义务](行为规范001.lean#L528) · [第 31 条 · 条件义务](条文补录401.lean#L340) · [第 32 条 · 并列行为核对](条文补录2301.lean#L54) · [第 33 条 · 工作日数余量](条文补录001.lean#L429) · [第 34 条 · 提前量](条文补录101.lean#L139) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 36 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 37 条 · 主体许可行为](条文补录901.lean#L129) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 40 条 · 工作日数余量](条文补录001.lean#L445) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 42 条 · 工作日数余量](条文补录001.lean#L460) · [第 43 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 44 条 · 条件许可行为](条文补录901.lean#L142) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 46 条 · 义务](行为规范001.lean#L532) · [第 47 条 · 并列五项任务](条文补录1101.lean#L208) · [第 48 条 · 工作日数余量](条文补录001.lean#L476) · [第 49 条 · 义务](行为规范001.lean#L536) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 51 条 · 选项和义务分句分别核对](条文补录10301.lean#L44) · [52](广州市供水用水条例.lean#L49) · [53](广州市供水用水条例.lean#L71) · [第 54 条 · 义务](行为规范001.lean#L540) · [第 55 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 56 条 · 组织活动](条文补录1701.lean#L77) · [第 57 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 58 条 · 阶段义务](条文补录501.lean#L80) · [第 59 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 60 条 · 义务](行为规范001.lean#L544) · [第 61 条 · 条件义务](条文补录401.lean#L353) · [第 62 条 · 义务](行为规范001.lean#L548) · [第 63 条 · 工作日数余量](条文补录001.lean#L490) · [第 64 条 · 义务](行为规范001.lean#L552) · [第 65 条 · 任一情形](条文补录001.lean#L504) · [第 66 条 · 任一情形](条文补录001.lean#L529) · [第 67 条 · 罚款区间](条文补录001.lean#L547) · [第 68 条 · 罚款区间](条文补录001.lean#L566) · [第 69 条 · 罚款区间](条文补录001.lean#L586) · [第 70 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 71 条 · 罚款区间](条文补录001.lean#L603) · [第 72 条 · 罚款区间](条文补录001.lean#L623) · [第 73 条 · 倍数罚款](条文补录101.lean#L152) · [第 74 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [75](广州市供水用水条例.lean#L112) · [第 76 条 · 何时开始施行](条文补录14402.lean#L14) |
| [广州市供用电条例](原文/广州市供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622) | 47 | [1](广州市供用电条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L289) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列六项任务](条文补录1101.lean#L221) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L559) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L563) · [第 9 条 · 义务](行为规范001.lean#L567) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 并列三项任务](条文补录1101.lean#L234) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 13 条 · 条件义务](条文补录401.lean#L366) · [第 14 条 · 条件义务](条文补录401.lean#L379) · [第 15 条 · 义务](行为规范001.lean#L571) · [第 16 条 · 条件义务](条文补录401.lean#L392) · [第 17 条 · 依规办理核对](条文补录3801.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L575) · [第 19 条 · 义务](行为规范001.lean#L579) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 21 条 · 义务](行为规范001.lean#L583) · [第 22 条 · 依规办理核对](条文补录3801.lean#L54) · [第 23 条 · 条件许可行为](条文补录901.lean#L155) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 25 条 · 两项禁止](条文补录601.lean#L170) · [第 26 条 · 分项义务](条文补录301.lean#L305) · [第 27 条 · 条件义务](条文补录401.lean#L405) · [第 28 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 31 条 · 义务](行为规范001.lean#L587) · [第 32 条 · 并列义务](条文补录401.lean#L418) · [第 33 条 · 条件义务](条文补录401.lean#L431) · [第 34 条 · 条件义务](条文补录401.lean#L444) · [第 35 条 · 义务事项明示除外核对](条文补录8601.lean#L83) · [第 36 条 · 条件义务](条文补录401.lean#L457) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 38 条 · 义务](行为规范001.lean#L591) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 40 条 · 派员职责核对](条文补录2801.lean#L117) · [第 41 条 · 期限余量](数值规则.lean#L131) · [第 42 条 · 罚款区间](条文补录001.lean#L636) · [第 43 条 · 同版引款前件](条文补录10201.lean#L102) · [第 44 条 · 罚款区间](条文补录001.lean#L650) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 46 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L663) |
| [广州市依法行政条例](原文/广州市依法行政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 4 条 · 层级职责核对](条文补录4701.lean#L73) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](广州市依法行政条例.lean#L11) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 9 条 · 条件禁止](条文补录401.lean#L470) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 11 条 · 加强工作](条文补录1701.lean#L90) · [第 12 条 · 并列三项任务](条文补录1101.lean#L247) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 14 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L598) · [第 16 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 17 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 18 条 · 编制文件](条文补录1601.lean#L246) · [第 19 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L602) · [第 21 条 · 条件义务](条文补录401.lean#L483) · [第 22 条 · 数量下限](条文补录101.lean#L166) · [第 23 条 · 义务](行为规范001.lean#L606) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L610) · [第 26 条 · 条件义务](条文补录401.lean#L496) · [第 27 条 · 数量下限](条文补录101.lean#L183) · [第 28 条 · 报告报送要求](条文补录2401.lean#L89) · [第 29 条 · 如实提供](条文补录1201.lean#L143) · [第 30 条 · 工作日数余量](条文补录001.lean#L676) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L77) · [33](广州市依法行政条例.lean#L24) · [第 34 条 · 数量上限](条文补录101.lean#L195) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 38 条 · 办理程度核对](条文补录2501.lean#L78) · [第 39 条 · 及时办理](条文补录1201.lean#L156) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 41 条 · 分句条件义务](条文补录601.lean#L196) · [第 42 条 · 期限余量](数值规则.lean#L144) · [第 43 条 · 层级履行核对](条文补录4701.lean#L88) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 45 条 · 并列两项任务](条文补录1101.lean#L260) · [第 46 条 · 条件义务](条文补录401.lean#L509) · [第 47 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 48 条 · 逐年办理](条文补录1201.lean#L169) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 50 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 51 条 · 按时办理](条文补录1201.lean#L182) · [第 52 条 · 并列两项任务](条文补录1101.lean#L273) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 54 条 · 义务](行为规范001.lean#L614) · [第 55 条 · 工作日数余量](条文补录001.lean#L689) · [第 56 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 57 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 58 条 · 并列两项任务](条文补录1101.lean#L286) · [第 59 条 · 数量下限](条文补录101.lean#L209) · [第 60 条 · 并列两项任务](条文补录1101.lean#L299) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 63 条 · 义务](行为规范001.lean#L618) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 66 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 67 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 69 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 70 条 · 何时开始施行](条文补录001.lean#L704) |
| [广州市公共休闲场地安全管理规定](原文/广州市公共休闲场地安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0) | 8 | [1](广州市公共休闲场地安全管理规定.lean#L11) · [第 2 条 · 明确事项核对](条文补录3001.lean#L25) · [第 3 条 · 前件合读与选择办理](条文补录15301.lean#L173) · [第 4 条 · 条件义务](条文补录401.lean#L639) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 罚款区间](数值规则.lean#L202) · [第 7 条 · 同版引款前件](条文补录10201.lean#L174) · [第 8 条 · 何时开始施行](条文补录001.lean#L835) |
| [广州市公园条例](原文/广州市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L666) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L795) · [第 8 条 · 义务](行为规范001.lean#L799) · [第 9 条 · 义务](行为规范001.lean#L803) · [第 10 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 11 条 · 数量下限](条文补录101.lean#L306) · [第 12 条 · 分句条件义务](条文补录601.lean#L261) · [13](广州市公园条例.lean#L11) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 15 条 · 义务事项明示除外核对](条文补录8601.lean#L101) · [第 16 条 · 鼓励事项](条文补录1501.lean#L166) · [第 17 条 · 条件义务](条文补录401.lean#L704) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 19 条 · 阶段义务](条文补录501.lean#L145) · [第 20 条 · 并列行为核对](条文补录2301.lean#L96) · [第 21 条 · 条件义务](条文补录401.lean#L717) · [第 22 条 · 提前量](条文补录101.lean#L317) · [第 23 条 · 义务](行为规范001.lean#L807) · [第 24 条 · 协调关系核对](条文补录2701.lean#L129) · [第 25 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 26 条 · 分项义务](条文补录301.lean#L682) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 28 条 · 义务](行为规范001.lean#L811) · [第 29 条 · 周期办理](条文补录1201.lean#L338) · [第 30 条 · 提前量](条文补录101.lean#L329) · [第 31 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 32 条 · 规定要求核对](条文补录1401.lean#L182) · [第 33 条 · 数量上限](条文补录101.lean#L340) · [第 34 条 · 义务](行为规范001.lean#L815) · [第 35 条 · 义务](行为规范001.lean#L819) · [36](广州市公园条例.lean#L36) · [第 37 条 · 可选行为记录](条文补录9901.lean#L12) · [第 38 条 · 数量下限](条文补录101.lean#L352) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 41 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 42 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 43 条 · 日数余量](条文补录001.lean#L1045) · [第 44 条 · 主体许可行为](条文补录901.lean#L220) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 46 条 · 同版引条前件](条文补录10201.lean#L192) · [第 47 条 · 罚款区间](数值规则.lean#L244) · [第 48 条 · 罚款区间](条文补录001.lean#L1058) · [第 49 条 · 罚款区间](条文补录001.lean#L1071) · [第 50 条 · 罚款区间](条文补录001.lean#L1084) · [第 51 条 · 限期指令核对](条文补录2601.lean#L82) · [第 52 条 · 同版引条前件](条文补录10201.lean#L210) · [第 53 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 54 条 · 罚款区间](条文补录001.lean#L1097) · [第 55 条 · 任一情形](条文补录001.lean#L1113) · [第 56 条 · 罚款区间](条文补录001.lean#L1130) · [57](广州市公园条例.lean#L73) · [第 58 条 · 罚款区间](条文补录001.lean#L1143) · [第 59 条 · 可选行为及其限定核对](条文补录7601.lean#L140) · [第 60 条 · 当时授权分支核对](条文补录3701.lean#L68) · [第 61 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 62 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 63 条 · 何时开始施行](条文补录18101.lean#L28) |
| [广州市养犬管理条例](原文/广州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 4 条 · 主体许可行为](条文补录901.lean#L233) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 6 条 · 工作日数余量](条文补录001.lean#L1158) · [第 7 条 · 义务](行为规范001.lean#L826) · [第 8 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 9 条 · 明确要求的前件与履行记录](条文补录17201.lean#L68) · [第 10 条 · 条件义务](条文补录401.lean#L730) · [11](广州市养犬管理条例.lean#L11) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 13 条 · 全部条件](条文补录001.lean#L1172) · [第 14 条 · 全部条件](条文补录001.lean#L1190) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 16 条 · 工作日数余量](条文补录001.lean#L1205) · [第 17 条 · 条件义务](条文补录401.lean#L743) · [18](广州市养犬管理条例.lean#L40) · [第 19 条 · 日数余量](条文补录001.lean#L1218) · [第 20 条 · 日数余量](条文补录001.lean#L1231) · [第 21 条 · 日数余量](条文补录001.lean#L1246) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L274) · [26](广州市养犬管理条例.lean#L64) · [第 27 条 · 禁止行为与对象同案核对](条文补录14813.lean#L12) · [第 28 条 · 主体许可行为](条文补录901.lean#L246) · [第 29 条 · 分项义务](条文补录301.lean#L705) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 31 条 · 禁止](行为规范001.lean#L830) · [第 32 条 · 日数余量](条文补录001.lean#L1261) · [第 33 条 · 主体许可行为](条文补录901.lean#L259) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 35 条 · 条件义务](条文补录401.lean#L756) · [第 36 条 · 期限余量](数值规则.lean#L257) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 38 条 · 两项禁止](条文补录601.lean#L287) · [第 39 条 · 条件义务](条文补录401.lean#L769) · [第 40 条 · 义务](行为规范001.lean#L834) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 42 条 · 罚款区间](条文补录001.lean#L1276) · [第 43 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [44](广州市养犬管理条例.lean#L86) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 47 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 48 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 49 条 · 罚款区间](条文补录001.lean#L1290) · [第 50 条 · 罚款区间](条文补录001.lean#L1303) · [第 51 条 · 罚款区间](条文补录001.lean#L1317) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 53 条 · 罚款区间](条文补录001.lean#L1330) · [第 54 条 · 任一情形](条文补录001.lean#L1343) · [第 55 条 · 罚款区间](条文补录001.lean#L1358) · [第 56 条 · 罚款区间](条文补录001.lean#L1371) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 58 条 · 罚款区间](条文补录001.lean#L1384) · [第 59 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 61 条 · 何时开始施行](条文补录14402.lean#L28) |
| [广州市南沙新区条例](原文/广州市南沙新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [3](广州市南沙新区条例.lean#L11) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 7 条 · 义务](行为规范001.lean#L23) · [第 8 条 · 分句条件义务](条文补录601.lean#L339) · [第 9 条 · 条件许可行为](条文补录901.lean#L337) · [第 10 条 · 分项义务](条文补录301.lean#L804) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 13 条 · 阶段义务](条文补录501.lean#L171) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 17 条 · 鼓励事项](条文补录1501.lean#L250) · [第 18 条 · 义务](行为规范001.lean#L39) · [第 19 条 · 并列公开核对](条文补录2301.lean#L110) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 21 条 · 义务](行为规范001.lean#L43) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 23 条 · 可选行为记录](条文补录9901.lean#L31) · [第 24 条 · 逐年办理](条文补录1201.lean#L390) · [第 25 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 26 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L96) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 28 条 · 听取职责核对](条文补录2801.lean#L156) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 31 条 · 推进职责核对](条文补录2801.lean#L169) · [第 32 条 · 可选办理方式](条文补录3101.lean#L194) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 35 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 36 条 · 适用语境与选择办理](条文补录14601.lean#L28) · [第 37 条 · 主体许可行为](条文补录901.lean#L350) · [第 38 条 · 义务](行为规范001.lean#L47) · [第 39 条 · 并列行为核对](条文补录2301.lean#L124) · [第 40 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 41 条 · 义务](行为规范001.lean#L51) · [第 42 条 · 义务](行为规范001.lean#L55) · [第 43 条 · 向字限定与同案行为核对](条文补录8101.lean#L86) · [第 44 条 · 制定文件](条文补录1601.lean#L454) · [第 45 条 · 可选办理方式](条文补录3101.lean#L208) · [第 46 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 47 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 48 条 · 义务](行为规范001.lean#L59) · [49](广州市南沙新区条例.lean#L24) · [第 50 条 · 并列行为核对](条文补录2301.lean#L138) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 52 条 · 明示途径核对](条文补录2701.lean#L142) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 54 条 · 义务](行为规范001.lean#L63) · [第 55 条 · 义务](行为规范001.lean#L67) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 57 条 · 可选办理方式](条文补录3101.lean#L222) · [第 58 条 · 鼓励事项](条文补录1501.lean#L278) · [第 59 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 61 条 · 推动职责核对](条文补录2801.lean#L195) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 63 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 64 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 65 条 · 推动职责核对](条文补录2801.lean#L208) · [第 66 条 · 可选行为记录](条文补录9901.lean#L50) · [第 67 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 68 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 69 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 71 条 · 同版引款前件](条文补录10201.lean#L228) · [第 72 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 73 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 74 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [75](广州市南沙新区条例.lean#L37) · [76](广州市南沙新区条例.lean#L50) · [第 77 条 · 何时开始施行](条文补录14201.lean#L140) |
| [广州市国土空间规划条例](原文/广州市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 3 条 · 普遍义务](条文补录701.lean#L92) · [第 4 条 · 义务](行为规范001.lean#L1032) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 6 条 · 比例下限](条文补录101.lean#L468) · [第 7 条 · 义务](行为规范001.lean#L1036) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 10 条 · 数量下限](条文补录101.lean#L484) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 13 条 · 任一情形](条文补录001.lean#L1649) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 15 条 · 制定编制主体](条文补录2201.lean#L103) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 18 条 · 数量下限](条文补录101.lean#L497) · [第 19 条 · 条件义务](条文补录401.lean#L899) · [第 20 条 · 会同职责核对](条文补录2801.lean#L273) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 22 条 · 规划方案核对](条文补录1401.lean#L234) · [第 23 条 · 阶段义务](条文补录501.lean#L210) · [第 24 条 · 任一情形](条文补录001.lean#L1669) · [25](广州市国土空间规划条例.lean#L11) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 27 条 · 各级职责](条文补录701.lean#L105) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 29 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 30 条 · 组织活动](条文补录1701.lean#L142) · [第 31 条 · 普遍禁止](条文补录701.lean#L118) · [第 32 条 · 义务](行为规范001.lean#L1040) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 35 条 · 办理程度核对](条文补录2501.lean#L169) · [第 36 条 · 义务](行为规范001.lean#L1044) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 38 条 · 义务](行为规范001.lean#L1048) · [第 39 条 · 条件义务](条文补录401.lean#L912) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L1052) · [第 42 条 · 列举情形之一](条文补录301.lean#L897) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 44 条 · 另有规定例外核对](条文补录8001.lean#L176) · [第 45 条 · 义务](行为规范001.lean#L1056) · [第 46 条 · 列举情形之一](条文补录301.lean#L919) · [第 47 条 · 义务](行为规范001.lean#L1060) · [第 48 条 · 数量下限](条文补录101.lean#L511) · [第 49 条 · 义务](行为规范001.lean#L1064) · [第 50 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 51 条 · 分句条件义务](条文补录601.lean#L378) · [第 52 条 · 可选行为记录](条文补录9901.lean#L88) · [第 53 条 · 义务](行为规范001.lean#L1068) · [第 54 条 · 规定要求核对](条文补录1401.lean#L247) · [第 55 条 · 条件义务](条文补录401.lean#L925) · [第 56 条 · 分句条件义务](条文补录601.lean#L391) · [第 57 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 58 条 · 机构身份与职责记录](条文补录13401.lean#L100) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 60 条 · 逐年办理](条文补录1201.lean#L468) · [第 61 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 62 条 · 逐年办理](条文补录1201.lean#L481) · [第 63 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 64 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 65 条 · 并列三项任务](条文补录1101.lean#L533) · [第 66 条 · 义务](行为规范001.lean#L1072) · [第 67 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 68 条 · 工作日数余量](条文补录001.lean#L1686) · [第 69 条 · 工作日数余量](条文补录001.lean#L1701) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 71 条 · 同版引款前件](条文补录10201.lean#L300) · [第 72 条 · 罚款区间](数值规则.lean#L343) · [第 73 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 75 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 76 条 · 何时开始施行](条文补录14201.lean#L168) |
| [广州市地方性法规制定办法](原文/广州市地方性法规制定办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 5 条 · 并列措施记录核对](条文补录11101.lean#L12) · [6](广州市地方性法规制定办法.lean#L11) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 9 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 11 条 · 可选决策程序](条文补录3101.lean#L250) · [第 12 条 · 并列主体许可核对](条文补录5401.lean#L11) · [第 13 条 · 条件许可行为](条文补录901.lean#L441) · [第 14 条 · 条件义务](条文补录401.lean#L938) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 16 条 · 条件许可行为](条文补录901.lean#L454) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 18 条 · 邀请职责核对](条文补录2801.lean#L286) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L299) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L264) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 27 条 · 过半数](条文补录101.lean#L525) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 30 条 · 邀请职责核对](条文补录2801.lean#L312) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L206) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 35 条 · 派员职责核对](条文补录2801.lean#L325) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L338) · [第 37 条 · 条件义务](条文补录401.lean#L951) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 39 条 · 阶段义务](条文补录501.lean#L249) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 数量下限](条文补录101.lean#L538) · [第 42 条 · 报告报送要求](条文补录2401.lean#L154) · [第 43 条 · 并列原则核对](条文补录1401.lean#L260) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L110) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 暂缓表决记录](条文补录9901.lean#L107) · [第 48 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 49 条 · 可选决策程序](条文补录3101.lean#L306) · [第 50 条 · 可选办理方式](条文补录3101.lean#L320) · [第 51 条 · 过半数](条文补录101.lean#L551) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 54 条 · 决定审批主体](条文补录2201.lean#L116) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 56 条 · 过半数](条文补录101.lean#L564) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 58 条 · 条件义务](条文补录401.lean#L964) · [第 59 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 60 条 · 并列行为核对](条文补录2301.lean#L180) · [第 61 条 · 分项义务](条文补录301.lean#L973) · [第 62 条 · 义务](行为规范001.lean#L1079) · [第 63 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 64 条 · 期限余量](数值规则.lean#L370) · [第 65 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 66 条 · 及时办理](条文补录1201.lean#L520) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 68 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 69 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 70 条 · 义务](行为规范001.lean#L1083) · [第 71 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 72 条 · 义务](行为规范001.lean#L1087) · [第 73 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 74 条 · 报告报送要求](条文补录2401.lean#L167) · [第 75 条 · 义务](行为规范001.lean#L1091) · [第 76 条 · 义务](行为规范001.lean#L1095) · [第 77 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 78 条 · 何时开始施行](条文补录14201.lean#L182) |
| [广州市城市管理综合执法条例](原文/广州市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 5 条 · 公告发布主体](条文补录2201.lean#L142) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 7 条 · 办理管理主体](条文补录2201.lean#L155) · [第 8 条 · 义务](行为规范001.lean#L1132) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 10 条 · 义务](行为规范001.lean#L1136) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 12 条 · 义务](行为规范001.lean#L1140) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L83) · [第 15 条 · 数量下限](条文补录101.lean#L589) · [第 16 条 · 义务](行为规范001.lean#L1144) · [第 17 条 · 日数余量](条文补录001.lean#L1746) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 19 条 · 可选办理方式](条文补录3101.lean#L334) · [第 20 条 · 分项义务](条文补录301.lean#L1010) · [第 21 条 · 日数余量](条文补录001.lean#L1761) · [第 22 条 · 分句条件义务](条文补录601.lean#L430) · [第 23 条 · 条件义务](条文补录401.lean#L1016) · [第 24 条 · 分项义务](条文补录301.lean#L1030) · [第 25 条 · 数量上限](条文补录101.lean#L600) · [第 26 条 · 日数余量](条文补录001.lean#L1774) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 28 条 · 日数余量](条文补录001.lean#L1788) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 30 条 · 明示途径核对](条文补录2701.lean#L207) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 32 条 · 期限余量](数值规则.lean#L401) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 35 条 · 及时办理](条文补录1201.lean#L559) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 38 条 · 义务](行为规范001.lean#L1148) · [第 39 条 · 日数余量](条文补录001.lean#L1801) · [第 40 条 · 分句条件义务](条文补录601.lean#L443) · [41](广州市城市管理综合执法条例.lean#L11) · [第 42 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 44 条 · 条件义务](条文补录401.lean#L1029) · [第 45 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 47 条 · 何时开始施行](条文补录14201.lean#L210) |
| [广州市城市轨道交通管理条例](原文/广州市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L1051) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 4 条 · 决定审批主体](条文补录2201.lean#L168) · [第 5 条 · 阶段义务](条文补录501.lean#L262) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 义务](行为规范002.lean#L12) · [第 8 条 · 工作日数余量](条文补录001.lean#L1815) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 10 条 · 并列依据核对](条文补录2301.lean#L194) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 13 条 · 日数余量](条文补录001.lean#L1829) · [第 14 条 · 分项义务](条文补录301.lean#L1069) · [第 15 条 · 义务](行为规范002.lean#L16) · [第 16 条 · 义务](行为规范002.lean#L20) · [第 17 条 · 分项义务](条文补录301.lean#L1089) · [第 18 条 · 义务与禁止](条文补录601.lean#L456) · [第 19 条 · 义务](行为规范002.lean#L24) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L215) · [第 23 条 · 期限余量](数值规则.lean#L415) · [第 24 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 26 条 · 禁止行为](条文补录001.lean#L1849) · [第 27 条 · 条件义务](条文补录401.lean#L1042) · [第 28 条 · 及时办理](条文补录1201.lean#L572) · [第 29 条 · 义务](行为规范002.lean#L28) · [第 30 条 · 及时办理](条文补录1201.lean#L585) · [第 31 条 · 办理程度核对](条文补录2501.lean#L182) · [32](广州市城市轨道交通管理条例.lean#L11) · [第 33 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 34 条 · 义务](行为规范002.lean#L32) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 36 条 · 罚款区间](条文补录001.lean#L1874) · [第 37 条 · 罚款区间](条文补录001.lean#L1894) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 39 条 · 罚款区间](条文补录001.lean#L1909) · [第 40 条 · 何时开始施行](条文补录001.lean#L1927) |
| [广州市市容环境卫生管理规定](原文/广州市市容环境卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 7 条 · 义务](行为规范002.lean#L272) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 9 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 10 条 · 义务](行为规范002.lean#L276) · [第 11 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 12 条 · 加强工作](条文补录1701.lean#L194) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 16 条 · 阶段义务](条文补录501.lean#L301) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 18 条 · 办理管理主体](条文补录2201.lean#L207) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L727) · [第 20 条 · 标准规范核对](条文补录1401.lean#L325) · [第 21 条 · 周期办理](条文补录1201.lean#L689) · [22](广州市市容环境卫生管理规定.lean#L11) · [第 23 条 · 禁止](行为规范002.lean#L280) · [第 24 条 · 禁止](行为规范002.lean#L284) · [第 25 条 · 及时办理](条文补录1201.lean#L702) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 28 条 · 日数余量](条文补录002.lean#L194) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 32 条 · 普遍禁止](条文补录701.lean#L196) · [第 33 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L249) · [第 34 条 · 条件义务](条文补录401.lean#L1289) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 36 条 · 禁止](行为规范002.lean#L288) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 39 条 · 义务](行为规范002.lean#L292) · [第 40 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 42 条 · 日数余量](条文补录002.lean#L209) · [第 43 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 44 条 · 义务与禁止](条文补录601.lean#L690) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 46 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 47 条 · 阶段义务](条文补录501.lean#L314) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 49 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 50 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L48) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 52 条 · 义务](行为规范002.lean#L296) · [第 53 条 · 义务](行为规范002.lean#L300) · [第 54 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 55 条 · 日数余量](条文补录002.lean#L223) · [第 56 条 · 两项政策用词核对](条文补录6401.lean#L67) · [第 57 条 · 罚款区间](数值规则.lean#L526) · [第 58 条 · 罚款区间](条文补录002.lean#L237) · [第 59 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 60 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 62 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 63 条 · 办理管理主体](条文补录2201.lean#L220) · [第 64 条 · 何时开始施行](条文补录18101.lean#L70) |
| [广州市建筑废弃物管理条例](原文/广州市建筑废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L857) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 并列原则核对](条文补录1401.lean#L351) · [第 6 条 · 并列两项任务](条文补录1101.lean#L624) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 8 条 · 条件义务](条文补录401.lean#L1380) · [第 9 条 · 期限余量](数值规则.lean#L569) · [第 10 条 · 工作日数余量](条文补录002.lean#L359) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 14 条 · 义务](行为规范002.lean#L385) · [第 15 条 · 日数余量](条文补录002.lean#L378) · [第 16 条 · 禁止](行为规范002.lean#L389) · [第 17 条 · 可选行为记录](条文补录9901.lean#L126) · [第 18 条 · 条件许可行为](条文补录901.lean#L584) · [第 19 条 · 义务](行为规范002.lean#L393) · [第 20 条 · 分项义务](条文补录301.lean#L1576) · [第 21 条 · 条件义务](条文补录401.lean#L1393) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [23](广州市建筑废弃物管理条例.lean#L11) · [第 24 条 · 规定要求核对](条文补录1401.lean#L364) · [第 25 条 · 清单义务适用](条文补录2001.lean#L125) · [第 26 条 · 清单义务适用](条文补录2001.lean#L139) · [第 27 条 · 制定编制主体](条文补录2201.lean#L233) · [第 28 条 · 会同办理](条文补录1201.lean#L780) · [第 29 条 · 层级履行核对](条文补录4701.lean#L253) · [第 30 条 · 标准规范核对](条文补录1401.lean#L377) · [第 31 条 · 分项义务](条文补录301.lean#L1600) · [第 32 条 · 义务](行为规范002.lean#L397) · [第 33 条 · 会同办理](条文补录1201.lean#L793) · [第 34 条 · 义务](行为规范002.lean#L401) · [第 35 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 36 条 · 义务](行为规范002.lean#L405) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 38 条 · 义务](行为规范002.lean#L409) · [第 39 条 · 条件义务](条文补录401.lean#L1406) · [第 40 条 · 主体许可行为](条文补录901.lean#L597) · [第 41 条 · 任一情形](条文补录002.lean#L393) · [第 42 条 · 任一情形](条文补录002.lean#L410) · [第 43 条 · 罚款区间](条文补录002.lean#L425) · [第 44 条 · 罚款区间](条文补录002.lean#L442) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 46 条 · 何时开始施行](条文补录002.lean#L458) |
| [广州市控制吸烟条例](原文/广州市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5) | 31 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1782) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 4 条 · 办理程度核对](条文补录2501.lean#L221) · [第 5 条 · 层级权限核对](条文补录14808.lean#L13) · [第 6 条 · 正向行为及其限定核对](条文补录14813.lean#L44) · [7](广州市控制吸烟条例.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L1798) · [第 9 条 · 分项义务](条文补录301.lean#L1819) · [第 10 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [11](广州市控制吸烟条例.lean#L29) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 14 条 · 明列依据与可选行为核对](条文补录7401.lean#L146) · [第 15 条 · 阶段义务](条文补录501.lean#L405) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L273) · [17](广州市控制吸烟条例.lean#L48) · [第 18 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 22 条 · 鼓励事项](条文补录1501.lean#L418) · [第 23 条 · 可选行为及其限定核对](条文补录7601.lean#L300) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 25 条 · 罚款区间](数值规则.lean#L668) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 27 条 · 同版引条前件](条文补录10201.lean#L444) · [第 28 条 · 责令停止事项核对](条文补录8901.lean#L71) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 31 条 · 何时开始施行](条文补录14201.lean#L308) |
| [广州市政务服务条例](原文/广州市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 并列三项任务](条文补录1101.lean#L728) · [第 3 条 · 职责分工事项](条文补录801.lean#L506) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 5 条 · 并列义务](条文补录401.lean#L1627) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 7 条 · 义务](行为规范002.lean#L649) · [第 8 条 · 数量下限](条文补录101.lean#L757) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 10 条 · 义务](行为规范002.lean#L653) · [第 11 条 · 义务](行为规范002.lean#L657) · [第 12 条 · 义务](行为规范002.lean#L661) · [第 13 条 · 义务](行为规范002.lean#L665) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 15 条 · 义务](行为规范002.lean#L669) · [第 16 条 · 义务](行为规范002.lean#L673) · [第 17 条 · 义务](行为规范002.lean#L677) · [第 18 条 · 义务](行为规范002.lean#L681) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 20 条 · 并列两项任务](条文补录1101.lean#L741) · [第 21 条 · 阶段义务](条文补录501.lean#L418) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L533) · [23](广州市政务服务条例.lean#L11) · [第 24 条 · 何时开始施行](条文补录002.lean#L972) |
| [广州市森林公园管理条例](原文/广州市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 4 条 · 直接负责事项](条文补录801.lean#L611) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1104) · [第 6 条 · 比例下限](条文补录101.lean#L827) · [7](广州市森林公园管理条例.lean#L11) · [第 8 条 · 制定编制主体](条文补录2201.lean#L311) · [第 9 条 · 文书及材料核对](条文补录3001.lean#L77) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L350) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L77) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 14 条 · 条件义务](条文补录402.lean#L28) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 16 条 · 义务](行为规范002.lean#L1009) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L90) · [第 18 条 · 制定编制主体](条文补录2201.lean#L324) · [第 19 条 · 并列行为核对](条文补录2301.lean#L362) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 21 条 · 禁止行为](条文补录002.lean#L1202) · [第 22 条 · 罚款区间](数值规则.lean#L742) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 25 条 · 何时开始施行](条文补录14201.lean#L378) |
| [广州市残疾人权益保障条例](原文/广州市残疾人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 根据实际情况办理](条文补录1801.lean#L467) · [第 3 条 · 并列义务](条文补录402.lean#L41) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 6 条 · 分项义务](条文补录301.lean#L2012) · [第 7 条 · 会同办理](条文补录1201.lean#L1131) · [第 8 条 · 义务](行为规范002.lean#L1016) · [第 9 条 · 规定要求核对](条文补录1401.lean#L481) · [第 10 条 · 可选行为记录](条文补录9901.lean#L164) · [第 11 条 · 禁止](行为规范002.lean#L1020) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 13 条 · 工作措施与目标分列核对](条文补录14812.lean#L12) · [14](广州市残疾人权益保障条例.lean#L11) · [第 15 条 · 明示途径核对](条文补录2701.lean#L363) · [第 16 条 · 义务](行为规范002.lean#L1024) · [17](广州市残疾人权益保障条例.lean#L34) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 19 条 · 向字限定与同案行为核对](条文补录8101.lean#L236) · [第 20 条 · 条件义务](条文补录402.lean#L54) · [第 21 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 22 条 · 并列义务](条文补录402.lean#L67) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 24 条 · 可选办理方式](条文补录3101.lean#L432) · [第 25 条 · 并列义务](条文补录402.lean#L80) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 27 条 · 规定要求核对](条文补录1401.lean#L494) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 29 条 · 义务](行为规范002.lean#L1028) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 32 条 · 逐年办理](条文补录1201.lean#L1144) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L216) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L446) · [第 37 条 · 义务](行为规范002.lean#L1032) · [第 38 条 · 可选行为记录](条文补录9901.lean#L183) · [第 39 条 · 鼓励事项](条文补录1501.lean#L460) · [第 40 条 · 义务](行为规范002.lean#L1036) · [第 41 条 · 机构身份与职责记录](条文补录13401.lean#L118) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 44 条 · 并列行为核对](条文补录2301.lean#L376) · [第 45 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 46 条 · 义务](行为规范002.lean#L1040) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 48 条 · 阶段义务](条文补录501.lean#L457) · [第 49 条 · 条件义务](条文补录402.lean#L93) · [第 50 条 · 期限余量](数值规则.lean#L757) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L317) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 55 条 · 限期指令核对](条文补录2601.lean#L278) · [第 56 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L174) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 58 条 · 罚款区间](条文补录002.lean#L1226) · [第 59 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 61 条 · 制定编制主体](条文补录2201.lean#L337) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 63 条 · 何时开始施行](条文补录14201.lean#L392) |
| [广州市殡葬管理规定](原文/广州市殡葬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [5](广州市殡葬管理规定.lean#L55) · [第 6 条 · 另有规定例外核对](条文补录8001.lean#L296) · [第 7 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 8 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 10 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L28) · [11](广州市殡葬管理规定.lean#L11) · [12](广州市殡葬管理规定.lean#L65) · [第 13 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L180) · [第 14 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 17 条 · 规划方案核对](条文补录1401.lean#L507) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 19 条 · 制定编制主体](条文补录2201.lean#L350) · [20](广州市殡葬管理规定.lean#L27) · [第 21 条 · 分句条件禁止](条文补录601.lean#L989) · [第 22 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 23 条 · 分句条件禁止](条文补录601.lean#L1002) · [第 24 条 · 规定要求核对](条文补录1401.lean#L520) · [第 25 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L79) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 27 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L335) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 30 条 · 何时开始施行](条文补录14201.lean#L406) |
| [广州市水务管理条例](原文/广州市水务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a) | 60 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 4 条 · 可选行为及其限定核对](条文补录7601.lean#L396) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L1117) · [第 6 条 · 义务](行为规范002.lean#L1047) · [第 7 条 · 日数余量](条文补录002.lean#L1239) · [第 8 条 · 义务](行为规范002.lean#L1051) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 10 条 · 义务](行为规范002.lean#L1055) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L311) · [第 12 条 · 义务](行为规范002.lean#L1059) · [第 13 条 · 普遍禁止](条文补录701.lean#L287) · [第 14 条 · 义务](行为规范002.lean#L1063) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 16 条 · 义务](行为规范002.lean#L1067) · [第 17 条 · 公告发布主体](条文补录2201.lean#L363) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 19 条 · 并列公开核对](条文补录2301.lean#L390) · [20](广州市水务管理条例.lean#L11) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 23 条 · 阶段义务](条文补录501.lean#L470) · [第 24 条 · 清单义务适用](条文补录2001.lean#L223) · [第 25 条 · 工作日数余量](条文补录002.lean#L1252) · [第 26 条 · 义务](行为规范002.lean#L1071) · [第 27 条 · 禁止](行为规范002.lean#L1075) · [第 28 条 · 清单义务适用](条文补录2001.lean#L237) · [第 29 条 · 工作日数余量](条文补录002.lean#L1275) · [第 30 条 · 各级职责](条文补录701.lean#L300) · [第 31 条 · 义务](行为规范002.lean#L1079) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 33 条 · 义务](行为规范002.lean#L1083) · [第 34 条 · 擅自行为限制](条文补录1301.lean#L455) · [第 35 条 · 分句条件义务](条文补录601.lean#L1015) · [第 36 条 · 阶段义务](条文补录501.lean#L483) · [第 37 条 · 清单义务适用](条文补录2001.lean#L251) · [第 38 条 · 工作日数余量](条文补录002.lean#L1297) · [第 39 条 · 日数余量](条文补录002.lean#L1318) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L419) · [第 41 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 42 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 43 条 · 义务](行为规范002.lean#L1087) · [第 44 条 · 义务](行为规范002.lean#L1091) · [第 45 条 · 及时办理](条文补录1201.lean#L1157) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 48 条 · 罚款区间](条文补录002.lean#L1338) · [第 49 条 · 罚款区间](条文补录002.lean#L1351) · [第 50 条 · 处罚条件及认定核对](条文补录13701.lean#L335) · [第 51 条 · 罚款区间](条文补录002.lean#L1365) · [第 52 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 53 条 · 罚款区间](数值规则.lean#L771) · [第 54 条 · 罚款区间](条文补录002.lean#L1378) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 56 条 · 同版引条前件](条文补录10201.lean#L588) · [第 57 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L96) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 59 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 60 条 · 何时开始施行](条文补录18101.lean#L112) |
| [广州市湿地保护规定](原文/广州市湿地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba) | 64 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域和事项](条文补录302.lean#L132) · [第 3 条 · 各级职责](条文补录701.lean#L339) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 5 条 · 义务](行为规范003.lean#L86) · [第 6 条 · 义务](行为规范003.lean#L90) · [第 7 条 · 义务](行为规范003.lean#L94) · [第 8 条 · 义务](行为规范003.lean#L98) · [第 9 条 · 转引依据与办理记录](条文补录15002.lean#L10) · [第 10 条 · 公告发布主体](条文补录2201.lean#L376) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 12 条 · 并列义务](条文补录402.lean#L236) · [第 13 条 · 义务](行为规范003.lean#L102) · [第 14 条 · 义务](行为规范003.lean#L106) · [第 15 条 · 清单义务适用](条文补录2001.lean#L293) · [第 16 条 · 许可条件与依据](条文补录2101.lean#L246) · [第 17 条 · 义务](行为规范003.lean#L110) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L117) · [19](广州市湿地保护规定.lean#L11) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 21 条 · 数量下限](条文补录101.lean#L863) · [第 22 条 · 规划方案核对](条文补录1401.lean#L546) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 24 条 · 并列行为核对](条文补录2301.lean#L404) · [第 25 条 · 正向行为及其限定核对](条文补录14813.lean#L60) · [第 26 条 · 义务](行为规范003.lean#L114) · [第 27 条 · 并列三项任务](条文补录1101.lean#L1534) · [第 28 条 · 会同办理](条文补录1201.lean#L1183) · [29](广州市湿地保护规定.lean#L32) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 31 条 · 会同办理](条文补录1201.lean#L1196) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1182) · [第 33 条 · 义务](行为规范003.lean#L118) · [第 34 条 · 办理程度核对](条文补录2501.lean#L338) · [第 35 条 · 及时办理](条文补录1201.lean#L1209) · [第 36 条 · 分项义务](条文补录302.lean#L148) · [第 37 条 · 分句条件义务](条文补录601.lean#L1093) · [第 38 条 · 规定要求核对](条文补录1401.lean#L559) · [第 39 条 · 条件义务](条文补录402.lean#L249) · [第 40 条 · 阶段义务](条文补录501.lean#L509) · [第 41 条 · 义务与禁止](条文补录601.lean#L1106) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L403) · [第 43 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 44 条 · 办理程度核对](条文补录2501.lean#L351) · [第 45 条 · 义务](行为规范003.lean#L122) · [第 46 条 · 条件义务](条文补录402.lean#L262) · [第 47 条 · 数量上限](条文补录101.lean#L881) · [第 48 条 · 工作日数余量](条文补录002.lean#L1652) · [第 49 条 · 禁止](行为规范003.lean#L126) · [第 50 条 · 义务](行为规范003.lean#L130) · [第 51 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L232) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 53 条 · 任一情形](条文补录002.lean#L1665) · [第 54 条 · 列举情形之一](条文补录302.lean#L169) · [第 55 条 · 罚款区间](条文补录002.lean#L1685) · [第 56 条 · 罚款区间](条文补录002.lean#L1698) · [第 57 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L353) · [第 58 条 · 任一情形](条文补录002.lean#L1711) · [第 59 条 · 罚款区间](条文补录002.lean#L1726) · [第 60 条 · 罚款区间](条文补录002.lean#L1739) · [第 61 条 · 罚款区间](条文补录002.lean#L1752) · [第 62 条 · 适用语境与选择办理](条文补录14601.lean#L62) · [第 63 条 · 期限余量](数值规则.lean#L823) · [第 64 条 · 何时开始施行](条文补录14201.lean#L448) |
| [广州市烟花爆竹安全管理规定](原文/广州市烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6) | 25 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L656) · [4](广州市烟花爆竹安全管理规定.lean#L11) · [5](广州市烟花爆竹安全管理规定.lean#L25) · [第 6 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [7](广州市烟花爆竹安全管理规定.lean#L40) · [8](广州市烟花爆竹安全管理规定.lean#L56) · [9](广州市烟花爆竹安全管理规定.lean#L78) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 11 条 · 条件义务](条文补录402.lean#L275) · [12](广州市烟花爆竹安全管理规定.lean#L91) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1119) · [第 14 条 · 禁止行为](条文补录002.lean#L1765) · [第 15 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [16](广州市烟花爆竹安全管理规定.lean#L155) · [17](广州市烟花爆竹安全管理规定.lean#L106) · [18](广州市烟花爆竹安全管理规定.lean#L119) · [19](广州市烟花爆竹安全管理规定.lean#L132) · [第 20 条 · 罚款区间](条文补录002.lean#L1781) · [第 21 条 · 罚款区间](数值规则.lean#L837) · [第 22 条 · 治安管理处罚转引记录](条文补录19101.lean#L10) · [第 23 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L30) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 25 条 · 何时开始施行](条文补录14402.lean#L42) |
| [广州市生猪屠宰和生猪产品流通管理条例](原文/广州市生猪屠宰和生猪产品流通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [2](广州市生猪屠宰和生猪产品流通管理条例.lean#L11) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L272) · [第 6 条 · 层级履行核对](条文补录4701.lean#L388) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 8 条 · 鼓励事项](条文补录1501.lean#L516) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L574) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L132) · [11](广州市生猪屠宰和生猪产品流通管理条例.lean#L25) · [12](广州市生猪屠宰和生猪产品流通管理条例.lean#L39) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 14 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 15 条 · 义务](行为规范003.lean#L347) · [16](广州市生猪屠宰和生猪产品流通管理条例.lean#L53) · [17](广州市生猪屠宰和生猪产品流通管理条例.lean#L68) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L122) · [19](广州市生猪屠宰和生猪产品流通管理条例.lean#L82) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [21](广州市生猪屠宰和生猪产品流通管理条例.lean#L98) · [22](广州市生猪屠宰和生猪产品流通管理条例.lean#L124) · [第 23 条 · 条件义务](条文补录402.lean#L483) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [25](广州市生猪屠宰和生猪产品流通管理条例.lean#L144) · [第 26 条 · 分项义务](条文补录302.lean#L653) · [27](广州市生猪屠宰和生猪产品流通管理条例.lean#L158) · [第 28 条 · 分项义务](条文补录302.lean#L674) · [第 29 条 · 禁止](行为规范003.lean#L351) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 32 条 · 日数余量](条文补录003.lean#L142) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 34 条 · 任一情形](条文补录003.lean#L159) · [第 35 条 · 任一情形](条文补录003.lean#L182) · [第 36 条 · 罚款上限](条文补录101.lean#L991) · [第 37 条 · 同版引条前件](条文补录10201.lean#L660) · [第 38 条 · 罚款区间](数值规则.lean#L937) · [39](广州市生猪屠宰和生猪产品流通管理条例.lean#L180) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L371) · [第 41 条 · 同版引款前件](条文补录10201.lean#L678) · [第 42 条 · 罚款上限](条文补录101.lean#L1002) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L389) · [第 44 条 · 罚款上限](条文补录101.lean#L1013) · [第 45 条 · 罚款区间](条文补录003.lean#L201) · [第 46 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L407) · [第 47 条 · 完整引文语境下的履行义务](条文补录17801.lean#L209) · [第 48 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 49 条 · 何时开始施行](条文补录14201.lean#L504) |
| [广州市电动自行车管理规定](原文/广州市电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 并列三项任务](条文补录1101.lean#L1729) · [第 3 条 · 直接负责事项](条文补录801.lean#L761) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1742) · [第 5 条 · 未满周岁](条文补录101.lean#L1024) · [第 6 条 · 并列行为核对](条文补录2301.lean#L460) · [第 7 条 · 分句条件义务](条文补录601.lean#L1249) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 9 条 · 条件义务](条文补录402.lean#L496) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 11 条 · 罚款区间](条文补录003.lean#L215) · [第 12 条 · 义务](行为规范003.lean#L358) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 14 条 · 期限余量](数值规则.lean#L950) · [第 15 条 · 工作日数余量](条文补录003.lean#L231) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 17 条 · 日数余量](条文补录003.lean#L248) · [第 18 条 · 罚款区间](条文补录003.lean#L261) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 20 条 · 层级权限核对](条文补录14808.lean#L28) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 22 条 · 罚款区间](条文补录003.lean#L277) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 24 条 · 罚款区间](条文补录003.lean#L291) · [第 25 条 · 年满周岁](条文补录101.lean#L1037) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L555) · [第 27 条 · 罚款区间](条文补录003.lean#L306) · [第 28 条 · 分句条件义务](条文补录601.lean#L1262) · [第 29 条 · 同一办理主体的机构身份与可选事项记录](条文补录17601.lean#L10) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L1217) · [第 31 条 · 义务](行为规范003.lean#L362) · [第 32 条 · 义务](行为规范003.lean#L366) · [第 33 条 · 可选组织及规划](条文补录3101.lean#L460) · [第 34 条 · 分句条件义务](条文补录601.lean#L1275) · [第 35 条 · 义务](行为规范003.lean#L370) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L425) · [第 37 条 · 义务](行为规范003.lean#L374) · [第 38 条 · 分句条件义务](条文补录601.lean#L1288) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 40 条 · 罚款区间](条文补录003.lean#L319) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 42 条 · 罚款区间](条文补录003.lean#L332) · [第 43 条 · 周期办理](条文补录1201.lean#L1300) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 45 条 · 义务](行为规范003.lean#L378) · [第 46 条 · 罚款区间](条文补录003.lean#L345) · [第 47 条 · 义务](行为规范003.lean#L382) · [第 48 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 49 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L311) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L793) · [52](广州市电动自行车管理规定.lean#L11) · [第 53 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [第 54 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 55 条 · 何时开始施行](条文补录003.lean#L358) |
| [广州市白云山风景名胜区保护条例](原文/广州市白云山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 4 条 · 义务](行为规范003.lean#L389) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 7 条 · 条件义务](条文补录402.lean#L509) · [第 8 条 · 义务](行为规范003.lean#L393) · [第 9 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 11 条 · 协调关系核对](条文补录2701.lean#L428) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 13 条 · 日数余量](条文补录003.lean#L371) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 15 条 · 日数余量](条文补录003.lean#L388) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 17 条 · 义务](行为规范003.lean#L397) · [第 18 条 · 日数余量](条文补录003.lean#L401) · [第 19 条 · 禁止](行为规范003.lean#L401) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1313) · [第 22 条 · 另有规定例外核对](条文补录8001.lean#L326) · [第 23 条 · 制定编制主体](条文补录2201.lean#L428) · [第 24 条 · 标准规范核对](条文补录1401.lean#L611) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 26 条 · 分项禁止](条文补录302.lean#L696) · [第 27 条 · 罚款区间](条文补录003.lean#L416) · [第 28 条 · 罚款区间](条文补录003.lean#L437) · [第 29 条 · 罚款区间](条文补录003.lean#L456) · [第 30 条 · 期限余量](数值规则.lean#L965) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L431) · [33](广州市白云山风景名胜区保护条例.lean#L11) · [第 34 条 · 指定事件之前的办理记录](条文补录14202.lean#L10) |
| [广州市社会医疗保险条例](原文/广州市社会医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12) | 65 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域和事项](条文补录302.lean#L721) · [3](广州市社会医疗保险条例.lean#L11) · [4](广州市社会医疗保险条例.lean#L24) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1768) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 7 条 · 直接负责事项](条文补录801.lean#L791) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 9 条 · 加强工作](条文补录1701.lean#L402) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 13 条 · 分项义务](条文补录302.lean#L737) · [第 14 条 · 两项禁止](条文补录601.lean#L1301) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 18 条 · 条件许可行为](条文补录901.lean#L883) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 20 条 · 并列义务](条文补录402.lean#L548) · [第 21 条 · 鼓励事项](条文补录1501.lean#L530) · [第 22 条 · 鼓励事项](条文补录1501.lean#L544) · [第 23 条 · 数量下限](条文补录101.lean#L1056) · [第 24 条 · 义务](行为规范003.lean#L459) · [第 25 条 · 阶段义务](条文补录501.lean#L600) · [第 26 条 · 义务](行为规范003.lean#L463) · [第 27 条 · 义务](行为规范003.lean#L467) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1314) · [第 31 条 · 数量下限](条文补录101.lean#L1068) · [第 32 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 33 条 · 义务](行为规范003.lean#L471) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1352) · [第 36 条 · 义务](行为规范003.lean#L475) · [第 37 条 · 禁止行为](条文补录003.lean#L486) · [第 38 条 · 禁止行为](条文补录003.lean#L509) · [第 39 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L573) · [第 40 条 · 并列义务](条文补录402.lean#L561) · [第 41 条 · 条件义务](条文补录402.lean#L574) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 43 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 44 条 · 义务与禁止](条文补录601.lean#L1327) · [第 45 条 · 义务](行为规范003.lean#L479) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 47 条 · 期限余量](数值规则.lean#L978) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 49 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 50 条 · 直接负责事项](条文补录801.lean#L806) · [第 51 条 · 条件下的义务与禁止](条文补录601.lean#L1340) · [第 52 条 · 义务](行为规范003.lean#L483) · [第 53 条 · 条件权利行使](条文补录901.lean#L896) · [第 54 条 · 义务](行为规范003.lean#L487) · [第 55 条 · 倍数罚款](条文补录101.lean#L1080) · [第 56 条 · 罚款区间](条文补录003.lean#L528) · [第 57 条 · 倍数罚款](条文补录101.lean#L1094) · [第 58 条 · 倍数罚款](条文补录101.lean#L1108) · [第 59 条 · 倍数罚款](条文补录101.lean#L1122) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 63 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 64 条 · 义务](行为规范003.lean#L491) · [第 65 条 · 何时开始施行](条文补录14402.lean#L56) |
| [广州市禁止滥食野生动物条例](原文/广州市禁止滥食野生动物条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f) | 29 | [1](广州市禁止滥食野生动物条例.lean#L11) · [第 2 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [3](广州市禁止滥食野生动物条例.lean#L29) · [第 4 条 · 并列主体禁令核对](条文补录5401.lean#L25) · [5](广州市禁止滥食野生动物条例.lean#L49) · [6](广州市禁止滥食野生动物条例.lean#L73) · [第 7 条 · 并列主体禁令核对](条文补录5401.lean#L39) · [第 8 条 · 层级履行核对](条文补录4701.lean#L418) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [11](广州市禁止滥食野生动物条例.lean#L95) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L1379) · [13](广州市禁止滥食野生动物条例.lean#L123) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 15 条 · 并列义务](条文补录402.lean#L639) · [第 16 条 · 制定编制主体](条文补录2201.lean#L454) · [第 17 条 · 条件许可行为](条文补录901.lean#L909) · [18](广州市禁止滥食野生动物条例.lean#L139) · [19](广州市禁止滥食野生动物条例.lean#L158) · [第 20 条 · 倍数罚款](条文补录101.lean#L1147) · [第 21 条 · 倍数罚款](条文补录101.lean#L1165) · [第 22 条 · 倍数罚款](条文补录101.lean#L1183) · [第 23 条 · 罚款区间](数值规则.lean#L1009) · [第 24 条 · 罚款区间](条文补录003.lean#L605) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L443) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 27 条 · 责令改正事项核对](条文补录8901.lean#L101) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 29 条 · 何时开始施行](条文补录003.lean#L619) |
| [广州市科学技术普及条例](原文/广州市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录302.lean#L772) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 义务](行为规范001.lean#L89) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 10 条 · 鼓励事项](条文补录1501.lean#L558) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L1273) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1794) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 15 条 · 并列四项任务](条文补录1101.lean#L1807) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 17 条 · 层级履行核对](条文补录4701.lean#L433) · [第 18 条 · 许可条件与方式](条文补录2101.lean#L311) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L1286) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 24 条 · 制定编制主体](条文补录2201.lean#L467) · [第 25 条 · 指定办理主体与事项](条文补录19601.lean#L51) · [第 26 条 · 并列行为核对](条文补录2301.lean#L474) · [第 27 条 · 数量下限](条文补录101.lean#L1201) · [28](广州市科学技术普及条例.lean#L11) · [第 29 条 · 层级履行核对](条文补录4701.lean#L448) · [第 30 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L140) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L445) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L116) · [第 37 条 · 处理依据转引核对](条文补录13701.lean#L389) · [第 38 条 · 何时开始施行](条文补录14201.lean#L518) |
| [广州市科技创新条例](原文/广州市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6) | 95 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域和事项](条文补录302.lean#L788) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1820) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L318) · [第 9 条 · 并列三项任务](条文补录1102.lean#L13) · [第 10 条 · 条件义务](条文补录402.lean#L652) · [第 11 条 · 义务](行为规范001.lean#L96) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 13 条 · 义务](行为规范001.lean#L100) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 15 条 · 统筹职责核对](条文补录2801.lean#L650) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 17 条 · 支持事项](条文补录1501.lean#L586) · [第 18 条 · 层级履行核对](条文补录4701.lean#L463) · [19](广州市科技创新条例.lean#L11) · [第 20 条 · 可选行为记录](条文补录9901.lean#L259) · [第 21 条 · 制定文件](条文补录1601.lean#L1299) · [第 22 条 · 分句条件义务](条文补录601.lean#L1392) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 24 条 · 义务](行为规范001.lean#L104) · [第 25 条 · 并列两项任务](条文补录1102.lean#L26) · [第 26 条 · 支持职责核对](条文补录2801.lean#L663) · [第 27 条 · 义务](行为规范001.lean#L108) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 30 条 · 义务](行为规范001.lean#L112) · [第 31 条 · 阶段义务](条文补录501.lean#L626) · [第 32 条 · 并列三项任务](条文补录1102.lean#L39) · [第 33 条 · 并列两项任务](条文补录1102.lean#L52) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [第 35 条 · 层级权限核对](条文补录4701.lean#L478) · [第 36 条 · 义务](行为规范001.lean#L116) · [第 37 条 · 社会公开](条文补录1201.lean#L1365) · [第 38 条 · 并列两项任务](条文补录1102.lean#L65) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L1325) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 43 条 · 主体许可行为](条文补录901.lean#L922) · [第 44 条 · 会同职责核对](条文补录2801.lean#L676) · [第 45 条 · 并列两项任务](条文补录1102.lean#L78) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L689) · [第 47 条 · 逐项权限核对](条文补录4301.lean#L172) · [第 48 条 · 义务](行为规范001.lean#L120) · [第 49 条 · 条件授权分支核对](条文补录3701.lean#L418) · [第 50 条 · 条件义务](条文补录402.lean#L665) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [52](广州市科技创新条例.lean#L34) · [第 53 条 · 数量下限](条文补录101.lean#L1213) · [第 54 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 55 条 · 并列三项任务](条文补录1102.lean#L91) · [第 56 条 · 义务](行为规范001.lean#L124) · [第 57 条 · 推进职责核对](条文补录2801.lean#L702) · [第 58 条 · 义务](行为规范001.lean#L128) · [第 59 条 · 并列行为核对](条文补录2301.lean#L488) · [第 60 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 61 条 · 会同办理](条文补录1201.lean#L1378) · [第 62 条 · 义务](行为规范001.lean#L132) · [第 63 条 · 义务](行为规范001.lean#L136) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 65 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 66 条 · 并列两项任务](条文补录1102.lean#L104) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 68 条 · 直接负责事项](条文补录801.lean#L851) · [第 69 条 · 建立或设立事项](条文补录1601.lean#L1338) · [第 70 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 71 条 · 义务](行为规范001.lean#L140) · [第 72 条 · 条件义务](条文补录402.lean#L678) · [第 73 条 · 层级履行核对](条文补录4701.lean#L493) · [第 74 条 · 并列四项任务](条文补录1102.lean#L117) · [第 75 条 · 并列四项任务](条文补录1102.lean#L130) · [第 76 条 · 义务](行为规范001.lean#L144) · [第 77 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 78 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 79 条 · 义务](行为规范001.lean#L148) · [第 80 条 · 可选行为记录](条文补录9901.lean#L278) · [第 81 条 · 义务](行为规范001.lean#L152) · [第 82 条 · 义务](行为规范001.lean#L156) · [第 83 条 · 分项禁止](条文补录302.lean#L804) · [第 84 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 85 条 · 会同办理](条文补录1201.lean#L1391) · [第 86 条 · 并列两项任务](条文补录1102.lean#L143) · [第 87 条 · 会同办理](条文补录1201.lean#L1404) · [第 88 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 89 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L249) · [第 90 条 · 完整前件与适用依据分支](条文补录13201.lean#L164) · [第 91 条 · 分句条件义务](条文补录601.lean#L1405) · [第 92 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 93 条 · 刑事责任分支](条文补录1001.lean#L897) · [94](广州市科技创新条例.lean#L61) · [第 95 条 · 何时开始施行](条文补录14201.lean#L532) |
| [广州市绣花式城市治理规定](原文/广州市绣花式城市治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8) | 13 | [1](广州市绣花式城市治理规定.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L826) · [第 3 条 · 层级职责核对](条文补录4701.lean#L508) · [第 4 条 · 公示公开要求](条文补录2401.lean#L232) · [第 5 条 · 明示途径核对](条文补录2701.lean#L480) · [第 6 条 · 义务](行为规范003.lean#L537) · [第 7 条 · 条件义务](条文补录402.lean#L691) · [第 8 条 · 并列义务](条文补录402.lean#L704) · [第 9 条 · 逐年办理](条文补录1201.lean#L1417) · [第 10 条 · 阶段义务](条文补录501.lean#L639) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L337) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 13 条 · 何时开始施行](条文补录003.lean#L632) |
| [广州市绿化条例](原文/广州市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1) | 73 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 地域和事项](条文补录302.lean#L844) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 4 条 · 并列四项任务](条文补录1102.lean#L156) · [第 5 条 · 直接负责事项](条文补录801.lean#L866) · [第 6 条 · 义务](行为规范003.lean#L544) · [第 7 条 · 义务](行为规范003.lean#L548) · [第 8 条 · 并列五项任务](条文补录1102.lean#L169) · [第 9 条 · 日数余量](条文补录003.lean#L645) · [第 10 条 · 义务](行为规范003.lean#L552) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 12 条 · 分句条件义务](条文补录601.lean#L1418) · [第 13 条 · 并列行为核对](条文补录2301.lean#L502) · [第 14 条 · 任一情形](条文补录003.lean#L660) · [第 15 条 · 日数余量](条文补录003.lean#L676) · [第 16 条 · 条件义务](条文补录402.lean#L717) · [第 17 条 · 加强工作](条文补录1701.lean#L428) · [第 18 条 · 标准规范核对](条文补录1401.lean#L637) · [第 19 条 · 条件义务](条文补录402.lean#L730) · [第 20 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 21 条 · 符合要求核对](条文补录3801.lean#L236) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 23 条 · 日数余量](条文补录003.lean#L691) · [第 24 条 · 阶段义务](条文补录501.lean#L652) · [第 25 条 · 日数余量](条文补录003.lean#L706) · [第 26 条 · 数量下限](条文补录101.lean#L1225) · [第 27 条 · 义务](行为规范003.lean#L556) · [第 28 条 · 明确事项核对](条文补录3001.lean#L103) · [第 29 条 · 规划方案核对](条文补录1401.lean#L650) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L148) · [第 32 条 · 义务](行为规范003.lean#L560) · [第 33 条 · 数量上限](条文补录101.lean#L1236) · [第 34 条 · 日数余量](条文补录003.lean#L721) · [第 35 条 · 日数余量](条文补录003.lean#L740) · [第 36 条 · 日数余量](条文补录003.lean#L755) · [第 37 条 · 日数余量](条文补录003.lean#L777) · [第 38 条 · 计量要求的包含式下限](条文补录11701.lean#L11) · [第 39 条 · 提前量](条文补录101.lean#L1248) · [第 40 条 · 期限余量](数值规则.lean#L1022) · [第 41 条 · 日数余量](条文补录003.lean#L795) · [第 42 条 · 条件义务](条文补录402.lean#L743) · [第 43 条 · 禁止行为](条文补录003.lean#L809) · [第 44 条 · 义务](行为规范003.lean#L564) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 46 条 · 义务](行为规范003.lean#L568) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 48 条 · 按项核对办理规定](条文补录9301.lean#L352) · [第 49 条 · 义务](行为规范003.lean#L572) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 52 条 · 日数余量](条文补录003.lean#L833) · [第 53 条 · 条件义务](条文补录402.lean#L756) · [第 54 条 · 禁止行为](条文补录003.lean#L848) · [第 55 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 56 条 · 责令事项及前提核对](条文补录13701.lean#L407) · [第 57 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L28) · [第 58 条 · 责令事项及前提核对](条文补录13701.lean#L425) · [第 59 条 · 任一情形](条文补录003.lean#L866) · [第 60 条 · 罚款区间](条文补录003.lean#L882) · [第 61 条 · 日数余量](条文补录003.lean#L895) · [第 62 条 · 罚款区间](条文补录003.lean#L909) · [第 63 条 · 罚款区间](条文补录003.lean#L928) · [第 64 条 · 罚款区间](条文补录003.lean#L941) · [第 65 条 · 罚款区间](条文补录003.lean#L954) · [第 66 条 · 罚款区间](条文补录003.lean#L970) · [第 67 条 · 罚款区间](条文补录003.lean#L983) · [第 68 条 · 罚款区间](条文补录003.lean#L996) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 71 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [72](广州市绿化条例.lean#L11) · [第 73 条 · 何时开始施行](条文补录003.lean#L1009) |
| [广州市邮政管理条例](原文/广州市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 4 条 · 义务](行为规范003.lean#L605) · [第 5 条 · 义务](行为规范003.lean#L609) · [第 6 条 · 条件义务](条文补录402.lean#L782) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 8 条 · 分句条件义务](条文补录601.lean#L1457) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 11 条 · 义务](行为规范003.lean#L613) · [第 12 条 · 条件义务](条文补录402.lean#L795) · [第 13 条 · 标准规范核对](条文补录1401.lean#L663) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 17 条 · 禁止行为](条文补录003.lean#L1124) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 20 条 · 期限余量](数值规则.lean#L1065) · [第 21 条 · 可选行为记录](条文补录9901.lean#L297) · [第 22 条 · 日数余量](条文补录003.lean#L1143) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L676) · [24](广州市邮政管理条例.lean#L11) · [第 25 条 · 禁止行为](条文补录003.lean#L1156) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 27 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 28 条 · 前件和对应事项之同时办理](条文补录19501.lean#L188) · [第 29 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 30 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L479) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 33 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L497) · [第 34 条 · 何时开始施行](条文补录14201.lean#L546) |
| [广州市野生动物放生管理规定](原文/广州市野生动物放生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8) | 11 | [1](广州市野生动物放生管理规定.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L896) · [第 4 条 · 禁止](行为规范003.lean#L620) · [第 5 条 · 制定文件](条文补录1601.lean#L1403) · [第 6 条 · 并列义务](条文补录402.lean#L808) · [第 7 条 · 工作日数余量](条文补录003.lean#L1176) · [第 8 条 · 职责分工事项](条文补录801.lean#L911) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 10 条 · 罚款区间](数值规则.lean#L1083) · [第 11 条 · 何时开始施行](条文补录003.lean#L1192) |
| [广州市销售燃放烟花爆竹管理规定](原文/广州市销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf) | 19 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L177) · [2](广州市销售燃放烟花爆竹管理规定.lean#L11) · [3](广州市销售燃放烟花爆竹管理规定.lean#L32) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 5 条 · 义务履行逐份记录核对](条文补录14814.lean#L12) · [第 6 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L283) · [7](广州市销售燃放烟花爆竹管理规定.lean#L53) · [8](广州市销售燃放烟花爆竹管理规定.lean#L68) · [9](广州市销售燃放烟花爆竹管理规定.lean#L82) · [第 10 条 · 罚款区间](条文补录003.lean#L1205) · [第 11 条 · 罚款区间](数值规则.lean#L1098) · [第 12 条 · 司法机关追究分支](条文补录1001.lean#L988) · [第 13 条 · 处理依据转引核对](条文补录13701.lean#L443) · [第 14 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L300) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 16 条 · 司法机关追究分支](条文补录1001.lean#L1001) · [17](广州市销售燃放烟花爆竹管理规定.lean#L103) · [第 18 条 · 制定编制主体](条文补录2201.lean#L480) · [19](广州市销售燃放烟花爆竹管理规定.lean#L117) |
| [广州市预防职务犯罪条例](原文/广州市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 3 条 · 地域和事项](条文补录302.lean#L916) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L250) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [8](广州市预防职务犯罪条例.lean#L11) · [第 9 条 · 义务](行为规范003.lean#L634) · [第 10 条 · 义务](行为规范003.lean#L638) · [第 11 条 · 阶段义务](条文补录501.lean#L678) · [第 12 条 · 清单义务适用](条文补录2001.lean#L307) · [第 13 条 · 清单义务适用](条文补录2001.lean#L321) · [第 14 条 · 清单义务适用](条文补录2001.lean#L335) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 16 条 · 清单义务适用](条文补录2001.lean#L349) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 18 条 · 义务](行为规范003.lean#L642) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 20 条 · 义务](行为规范003.lean#L646) · [第 21 条 · 适用语境与履行义务](条文补录14601.lean#L96) · [第 22 条 · 义务](行为规范003.lean#L650) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 25 条 · 数量下限](条文补录101.lean#L1310) · [第 26 条 · 义务](行为规范003.lean#L654) · [第 27 条 · 义务](行为规范003.lean#L658) · [第 28 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 29 条 · 义务](行为规范003.lean#L662) · [第 30 条 · 逐年办理](条文补录1201.lean#L1482) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L341) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L356) · [第 33 条 · 禁止分支的明文例外](条文补录11501.lean#L84) · [第 34 条 · 期限余量](数值规则.lean#L1125) · [第 35 条 · 义务](行为规范003.lean#L666) · [第 36 条 · 义务与禁止](条文补录601.lean#L1496) · [第 37 条 · 并列行为核对](条文补录2301.lean#L530) · [第 38 条 · 日数余量](条文补录003.lean#L1353) · [第 39 条 · 禁止](行为规范003.lean#L670) · [第 40 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L487) · [第 42 条 · 责令限期改正事项核对](条文补录8901.lean#L131) · [第 43 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L533) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L461) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 46 条 · 何时开始施行](条文补录14201.lean#L577) |
| [广州市饮用水水源污染防治规定](原文/广州市饮用水水源污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 4 条 · 职责分工事项](条文补录801.lean#L956) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 7 条 · 并列三项任务](条文补录1102.lean#L221) · [第 8 条 · 义务](行为规范003.lean#L704) · [第 9 条 · 标准规范核对](条文补录1401.lean#L676) · [第 10 条 · 义务](行为规范003.lean#L708) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1522) · [第 12 条 · 义务](行为规范003.lean#L712) · [第 13 条 · 标准规范核对](条文补录1401.lean#L689) · [14](广州市饮用水水源污染防治规定.lean#L11) · [第 15 条 · 义务](行为规范003.lean#L716) · [第 16 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 17 条 · 加强工作](条文补录1701.lean#L454) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 19 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 20 条 · 义务](行为规范003.lean#L720) · [第 21 条 · 及时办理](条文补录1201.lean#L1508) · [第 22 条 · 义务](行为规范003.lean#L724) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 24 条 · 明示途径核对](条文补录2701.lean#L493) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L158) · [第 26 条 · 及时办理](条文补录1201.lean#L1521) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 28 条 · 义务](行为规范003.lean#L728) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 30 条 · 罚款区间](条文补录003.lean#L1397) · [第 31 条 · 罚款区间](数值规则.lean#L1139) · [第 32 条 · 何时开始施行](条文补录003.lean#L1411) |
| [广州早茶传承保护规定](原文/广州早茶传承保护规定.md) | [法源](https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html) | 14 | [第 1 条 · 制定目的与混合依据核对](条文补录48101.lean#L24) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录48101.lean#L52) · [第 3 条 · 直接负责事项](条文补录48101.lean#L77) · [第 4 条 · 会同办理义务核对](条文补录48101.lean#L103) · [第 5 条 · 并列原则核对](条文补录48101.lean#L131) · [第 6 条 · 并列三项任务](条文补录48101.lean#L156) · [第 7 条 · 条件下的两项义务](条文补录48101.lean#L182) · [8](广州早茶传承保护规定.lean#L15) · [第 9 条 · 对字限定与同案行为核对](条文补录48101.lean#L205) · [第 10 条 · 支持职责核对](条文补录48101.lean#L232) · [第 11 条 · 按明文援引核对办理](条文补录48101.lean#L256) · [第 12 条 · 转引依据与办理记录](条文补录48101.lean#L284) · [第 13 条 · 罚款区间](条文补录48101.lean#L312) · [第 14 条 · 何时开始施行](条文补录48101.lean#L338) |
| [广州经济技术开发区条例](原文/广州经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L318) · [2](广州经济技术开发区条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L702) · [第 4 条 · 义务](行为规范003.lean#L735) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 6 条 · 分项义务](条文补录302.lean#L932) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 8 条 · 周期办理](条文补录1201.lean#L1534) · [第 9 条 · 主体许可行为](条文补录901.lean#L948) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L1429) · [第 11 条 · 义务](行为规范003.lean#L739) · [第 12 条 · 同一记录可选事项核对](条文补录6701.lean#L443) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L1442) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 16 条 · 义务](行为规范003.lean#L743) · [第 17 条 · 鼓励事项](条文补录1501.lean#L614) · [第 18 条 · 明列经办方与办理记录](条文补录15001.lean#L12) · [第 19 条 · 制定文件](条文补录1601.lean#L1455) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 22 条 · 制定文件](条文补录1601.lean#L1468) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L1481) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L1494) · [第 28 条 · 推动职责核对](条文补录2801.lean#L767) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L1507) · [第 31 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 32 条 · 并列原则分项复核](条文补录5901.lean#L161) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L291) · [第 34 条 · 何时开始施行](条文补录003.lean#L1424) |
| [广州国际商事仲裁中心建设条例](原文/广州国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 义务](行为规范001.lean#L163) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 5 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 组织实施主体](条文补录2201.lean#L12) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L167) · [第 10 条 · 并列三项任务](条文补录1101.lean#L13) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L171) · [第 15 条 · 义务](行为规范001.lean#L175) · [第 16 条 · 义务](行为规范001.lean#L179) · [第 17 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L183) · [第 19 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L187) · [第 21 条 · 义务](行为规范001.lean#L191) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 23 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 26 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 29 条 · 主体许可行为](条文补录901.lean#L25) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L195) · [第 32 条 · 义务](行为规范001.lean#L199) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 37 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 39 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 40 条 · 何时开始施行](条文补录001.lean#L14) |
| [广州市不动产登记办法](原文/广州市不动产登记办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 按分工核对职责与配合记录](条文补录12601.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L206) · [第 6 条 · 将字限定与同案行为核对](条文补录14801.lean#L11) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 9 条 · 列举情形之一](条文补录301.lean#L14) · [第 10 条 · 任一情形](条文补录001.lean#L27) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 工作日数余量](条文补录001.lean#L49) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 16 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 19 条 · 阶段义务](条文补录501.lean#L15) · [第 20 条 · 分句条件义务](条文补录601.lean#L27) · [第 21 条 · 并列义务](条文补录401.lean#L54) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 23 条 · 登记备案要求](条文补录2401.lean#L11) · [第 24 条 · 条件许可行为](条文补录901.lean#L51) · [第 25 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 26 条 · 分句条件义务](条文补录601.lean#L40) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 29 条 · 条件义务](条文补录401.lean#L93) · [第 30 条 · 登记备案要求](条文补录2401.lean#L24) · [第 31 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L210) · [第 37 条 · 可选事项明示除外核对](条文补录8601.lean#L29) · [第 38 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 39 条 · 并列义务](条文补录401.lean#L119) · [第 40 条 · 条件义务](条文补录401.lean#L132) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 赔偿和致损归属核对](条文补录13701.lean#L11) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 44 条 · 任一情形](条文补录001.lean#L64) · [第 45 条 · 何时开始施行](条文补录18101.lean#L14) |
| [广州市专利保护和促进规定](原文/广州市专利保护和促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964) | 20 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 2 条 · 推动职责核对](条文补录2801.lean#L13) · [第 3 条 · 义务](行为规范001.lean#L217) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 工作日数余量](条文补录001.lean#L81) · [第 6 条 · 条件许可行为](条文补录901.lean#L64) · [第 7 条 · 任一情形](条文补录001.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L221) · [第 9 条 · 义务](行为规范001.lean#L225) · [第 10 条 · 期限余量](数值规则.lean#L26) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 列举情形之一](条文补录301.lean#L37) · [第 14 条 · 工作日数余量](条文补录001.lean#L115) · [第 15 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 16 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L229) · [第 18 条 · 义务](行为规范001.lean#L233) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 20 条 · 何时开始施行](条文补录14201.lean#L14) |
| [广州市中新广州知识城条例](原文/广州市中新广州知识城条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L275) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 条件许可行为](条文补录901.lean#L77) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 分项义务](条文补录301.lean#L73) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L279) · [第 16 条 · 义务](行为规范001.lean#L283) · [第 17 条 · 期限余量](数值规则.lean#L42) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 统筹协调职责核对](条文补录2801.lean#L26) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 并列公开核对](条文补录2301.lean#L12) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 26 条 · 日数余量](条文补录001.lean#L143) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 29 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 30 条 · 数量上限](条文补录101.lean#L25) · [第 31 条 · 可选事项明示除外核对](条文补录8601.lean#L47) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 33 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 34 条 · 义务](行为规范001.lean#L287) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 36 条 · 并列行为核对](条文补录2301.lean#L26) · [第 37 条 · 制定文件](条文补录1601.lean#L64) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 39 条 · 制定文件](条文补录1601.lean#L77) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 43 条 · 支持事项](条文补录1501.lean#L26) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 46 条 · 组织职责核对](条文补录2801.lean#L39) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 49 条 · 阶段义务](条文补录501.lean#L54) · [第 50 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 55 条 · 指导帮助职责核对](条文补录2801.lean#L52) · [第 56 条 · 明示途径核对](条文补录2701.lean#L38) · [第 57 条 · 法律法规转致](条文补录1001.lean#L65) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 59 条 · 同版引款前件](条文补录10201.lean#L12) · [第 60 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 61 条 · 同版引项前件](条文补录10201.lean#L30) · [第 62 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 63 条 · 何时开始施行](条文补录14201.lean#L28) |
| [广州市临空经济区条例](原文/广州市临空经济区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 分项义务](条文补录301.lean#L96) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L294) · [第 13 条 · 义务](行为规范001.lean#L298) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 16 条 · 并列原则核对](条文补录1401.lean#L13) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 18 条 · 义务](行为规范001.lean#L302) · [第 19 条 · 会同办理](条文补录1201.lean#L52) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L306) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 24 条 · 会同职责核对](条文补录2801.lean#L78) · [第 25 条 · 支持事项](条文补录1501.lean#L54) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 义务](行为规范001.lean#L310) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 29 条 · 分句条件义务](条文补录601.lean#L66) · [第 30 条 · 何时开始施行](条文补录001.lean#L158) |
| [广州市人民代表大会代表议案条例](原文/广州市人民代表大会代表议案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 分句条件义务](条文补录601.lean#L92) · [第 7 条 · 说明与告知内容核对](条文补录3001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 10 条 · 过半数](条文补录101.lean#L42) · [第 11 条 · 文件送达要求](条文补录2401.lean#L37) · [第 12 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 过半数](条文补录101.lean#L57) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 数量上限](条文补录101.lean#L70) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 19 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 20 条 · 过半数](条文补录101.lean#L86) · [第 21 条 · 文件送达要求](条文补录2401.lean#L50) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 25 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 26 条 · 何时开始施行](条文补录14201.lean#L56) |
| [广州市优化营商环境条例](原文/广州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef) | 92 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L204) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L339) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 10 条 · 并列四项任务](条文补录1101.lean#L52) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L65) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 19 条 · 义务](行为规范001.lean#L343) · [第 20 条 · 条件许可行为](条文补录901.lean#L103) · [第 21 条 · 公示公开要求](条文补录2401.lean#L63) · [第 22 条 · 支持事项](条文补录1501.lean#L68) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L91) · [第 24 条 · 数量上限](条文补录101.lean#L102) · [第 25 条 · 条件义务](条文补录401.lean#L249) · [第 26 条 · 并列六项任务](条文补录1101.lean#L65) · [第 27 条 · 层级履行核对](条文补录4701.lean#L13) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 29 条 · 鼓励事项](条文补录1501.lean#L82) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 31 条 · 加强工作](条文补录1701.lean#L25) · [第 32 条 · 并列义务](条文补录401.lean#L262) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 35 条 · 制定编制主体](条文补录2201.lean#L38) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 37 条 · 条件义务](条文补录401.lean#L275) · [第 38 条 · 及时办理](条文补录1201.lean#L91) · [第 39 条 · 条件义务](条文补录401.lean#L288) · [第 40 条 · 义务](行为规范001.lean#L347) · [第 41 条 · 工作日数余量](条文补录001.lean#L308) · [第 42 条 · 主体许可行为](条文补录901.lean#L116) · [第 43 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 46 条 · 鼓励事项](条文补录1501.lean#L96) · [第 47 条 · 加强工作](条文补录1701.lean#L38) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 50 条 · 并列三项任务](条文补录1101.lean#L78) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 52 条 · 义务与禁止](条文补录601.lean#L131) · [第 53 条 · 义务](行为规范001.lean#L351) · [第 54 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 56 条 · 办理程度核对](条文补录2501.lean#L39) · [第 57 条 · 并列三项任务](条文补录1101.lean#L91) · [第 58 条 · 层级履行核对](条文补录4701.lean#L28) · [第 59 条 · 鼓励事项](条文补录1501.lean#L110) · [第 60 条 · 加强工作](条文补录1701.lean#L51) · [第 61 条 · 义务](行为规范001.lean#L355) · [第 62 条 · 义务](行为规范001.lean#L359) · [第 63 条 · 义务](行为规范001.lean#L363) · [第 64 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 65 条 · 义务](行为规范001.lean#L367) · [第 66 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 67 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 68 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 69 条 · 义务](行为规范001.lean#L371) · [第 70 条 · 义务](行为规范001.lean#L375) · [第 71 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 72 条 · 层级履行核对](条文补录4701.lean#L43) · [第 73 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 74 条 · 义务](行为规范001.lean#L379) · [第 75 条 · 加强工作](条文补录1701.lean#L64) · [第 76 条 · 条件义务](条文补录401.lean#L301) · [第 77 条 · 义务](行为规范001.lean#L383) · [第 78 条 · 层级履行核对](条文补录4701.lean#L58) · [第 79 条 · 阶段义务](条文补录501.lean#L67) · [第 80 条 · 期限余量](数值规则.lean#L87) · [第 81 条 · 义务](行为规范001.lean#L387) · [第 82 条 · 并列三项任务](条文补录1101.lean#L104) · [第 83 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 84 条 · 并列三项任务](条文补录1101.lean#L117) · [第 85 条 · 并列两项任务](条文补录1101.lean#L130) · [第 86 条 · 并列六项任务](条文补录1101.lean#L143) · [第 87 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 88 条 · 并列两项任务](条文补录1101.lean#L156) · [第 89 条 · 任一情形](条文补录001.lean#L322) · [第 90 条 · 责令事项核对](条文补录2601.lean#L12) · [第 91 条 · 责令事项核对](条文补录2601.lean#L26) · [第 92 条 · 何时开始施行](条文补录001.lean#L345) |
| [广州市低空经济发展条例](原文/广州市低空经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 并列原则核对](条文补录1401.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L429) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L433) · [第 6 条 · 义务](行为规范001.lean#L437) · [第 7 条 · 分项义务](条文补录301.lean#L238) · [第 8 条 · 义务](行为规范001.lean#L441) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 10 条 · 义务](行为规范001.lean#L445) · [第 11 条 · 义务](行为规范001.lean#L449) · [第 12 条 · 通过字限定与同案行为核对](条文补录8101.lean#L26) · [第 13 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 14 条 · 立即办理](条文补录1201.lean#L104) · [第 15 条 · 义务](行为规范001.lean#L453) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 17 条 · 并列两项任务](条文补录1101.lean#L169) · [第 18 条 · 推动职责核对](条文补录2801.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L457) · [第 20 条 · 并列两项任务](条文补录1101.lean#L182) · [第 21 条 · 义务](行为规范001.lean#L461) · [第 22 条 · 义务](行为规范001.lean#L465) · [第 23 条 · 并列两项任务](条文补录1101.lean#L195) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 25 条 · 义务](行为规范001.lean#L469) · [第 26 条 · 推动职责核对](条文补录2801.lean#L104) · [第 27 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L50) · [第 28 条 · 义务](行为规范001.lean#L473) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 30 条 · 义务](行为规范001.lean#L477) · [第 31 条 · 规定要求核对](条文补录1401.lean#L39) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 义务](行为规范001.lean#L481) · [第 34 条 · 立即办理](条文补录1201.lean#L117) · [第 35 条 · 义务](行为规范001.lean#L485) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 同版引条前件](条文补录10201.lean#L84) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 41 条 · 何时开始施行](条文补录001.lean#L371) |
| [广州市信息化促进条例](原文/广州市信息化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 依规办理核对](条文补录3801.lean#L68) · [第 6 条 · 制定编制主体](条文补录2201.lean#L64) · [第 7 条 · 会同办理](条文补录1201.lean#L195) · [第 8 条 · 义务](行为规范001.lean#L625) · [第 9 条 · 并列原则核对](条文补录1401.lean#L91) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L629) · [第 12 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 14 条 · 及时办理](条文补录1201.lean#L208) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 16 条 · 普遍禁止](条文补录701.lean#L27) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L142) · [第 18 条 · 并列义务](条文补录401.lean#L522) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 登记备案要求](条文补录2401.lean#L102) · [第 21 条 · 条件义务](条文补录401.lean#L535) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 23 条 · 义务](行为规范001.lean#L633) · [第 24 条 · 义务](行为规范001.lean#L637) · [第 25 条 · 并列两项任务](条文补录1101.lean#L312) · [第 26 条 · 义务](行为规范001.lean#L641) · [第 27 条 · 并列两项任务](条文补录1101.lean#L325) · [第 28 条 · 义务](行为规范001.lean#L645) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 30 条 · 会同办理](条文补录1201.lean#L221) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 32 条 · 并列三项任务](条文补录1101.lean#L338) · [第 33 条 · 并列四项任务](条文补录1101.lean#L351) · [第 34 条 · 并列四项任务](条文补录1101.lean#L364) · [第 35 条 · 并列两项任务](条文补录1101.lean#L377) · [第 36 条 · 并列三项任务](条文补录1101.lean#L390) · [第 37 条 · 义务](行为规范001.lean#L649) · [第 38 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 40 条 · 义务](行为规范001.lean#L653) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 42 条 · 周期办理](条文补录1201.lean#L234) · [第 43 条 · 义务](行为规范001.lean#L657) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L181) · [第 45 条 · 不同规范层级中的特别规定](条文补录31701.lean#L9) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 48 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 49 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 52 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 53 条 · 罚款区间](数值规则.lean#L160) · [第 54 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 57 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 58 条 · 何时开始施行](条文补录14201.lean#L70) |
| [广州市停车场条例](原文/广州市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68) | 39 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 2 条 · 并列三项任务](条文补录1101.lean#L403) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 并列行为核对](条文补录2301.lean#L68) · [第 5 条 · 义务](行为规范001.lean#L664) · [第 6 条 · 主体权利行使](条文补录901.lean#L168) · [第 7 条 · 义务](行为规范001.lean#L668) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 9 条 · 并列义务](条文补录401.lean#L548) · [第 10 条 · 义务](行为规范001.lean#L672) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 12 条 · 条件义务](条文补录401.lean#L561) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 14 条 · 期限余量](数值规则.lean#L173) · [第 15 条 · 工作日数余量](条文补录001.lean#L717) · [第 16 条 · 分项义务](条文补录301.lean#L326) · [第 17 条 · 分项义务](条文补录301.lean#L350) · [第 18 条 · 禁止](行为规范001.lean#L676) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 及时办理](条文补录1201.lean#L247) · [第 21 条 · 义务](行为规范001.lean#L680) · [第 22 条 · 工作日数余量](条文补录001.lean#L735) · [第 23 条 · 直接禁止行为](条文补录14815.lean#L13) · [第 24 条 · 分项义务](条文补录301.lean#L374) · [第 25 条 · 逐年办理](条文补录1201.lean#L260) · [第 26 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 27 条 · 分项义务](条文补录301.lean#L396) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 29 条 · 罚款区间](条文补录001.lean#L750) · [第 30 条 · 罚款区间](条文补录001.lean#L763) · [第 31 条 · 罚款区间](条文补录001.lean#L781) · [第 32 条 · 罚款区间](条文补录001.lean#L794) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 34 条 · 同版引条前件](条文补录10201.lean#L120) · [第 35 条 · 限期指令核对](条文补录2601.lean#L40) · [第 36 条 · 罚款区间](条文补录001.lean#L808) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 38 条 · 排除适用与事项核对](条文补录8501.lean#L109) · [第 39 条 · 何时开始施行](条文补录001.lean#L822) |
| [广州市全民健身条例](原文/广州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L419) · [第 3 条 · 并列义务](条文补录401.lean#L587) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 6 条 · 各级职责](条文补录701.lean#L40) · [第 7 条 · 阶段义务](条文补录501.lean#L106) · [第 8 条 · 各级职责](条文补录701.lean#L53) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L194) · [第 10 条 · 义务](行为规范001.lean#L687) · [第 11 条 · 义务](行为规范001.lean#L691) · [第 12 条 · 义务](行为规范001.lean#L695) · [第 13 条 · 义务](行为规范001.lean#L699) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 并列原则核对](条文补录1401.lean#L104) · [第 19 条 · 义务](行为规范001.lean#L703) · [第 20 条 · 义务](行为规范001.lean#L707) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 22 条 · 条件义务](条文补录401.lean#L600) · [第 23 条 · 标准规范核对](条文补录1401.lean#L117) · [第 24 条 · 两项禁止](条文补录601.lean#L222) · [第 25 条 · 数量下限](条文补录101.lean#L220) · [第 26 条 · 制定编制主体](条文补录2201.lean#L77) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 清单义务适用](条文补录2001.lean#L27) · [第 29 条 · 两项禁止](条文补录601.lean#L235) · [第 30 条 · 鼓励事项](条文补录1501.lean#L138) · [第 31 条 · 条件义务](条文补录401.lean#L613) · [第 32 条 · 比例下限](条文补录101.lean#L234) · [第 33 条 · 可选办理方式](条文补录3101.lean#L110) · [第 34 条 · 规定要求核对](条文补录1401.lean#L130) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 37 条 · 组织职责核对](条文补录2801.lean#L130) · [第 38 条 · 期限余量](数值规则.lean#L188) · [第 39 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 40 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 42 条 · 同版引条前件](条文补录10201.lean#L138) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 44 条 · 限期指令核对](条文补录2601.lean#L54) · [第 45 条 · 限期指令核对](条文补录2601.lean#L68) · [第 46 条 · 同版引条前件](条文补录10201.lean#L156) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 48 条 · 条件义务](条文补录401.lean#L626) · [第 49 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 50 条 · 何时开始施行](条文补录14201.lean#L84) |
| [广州市公共图书馆条例](原文/广州市公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L435) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 层级履行核对](条文补录4701.lean#L118) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 7 条 · 主体许可行为](条文补录901.lean#L181) · [第 8 条 · 并列两项任务](条文补录1101.lean#L416) · [第 9 条 · 明示途径核对](条文补录2701.lean#L103) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 14 条 · 义务](行为规范001.lean#L714) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 分项义务](条文补录301.lean#L451) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 18 条 · 清单义务适用](条文补录2001.lean#L55) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 21 条 · 禁止](行为规范001.lean#L718) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 23 条 · 主体许可行为](条文补录901.lean#L194) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 25 条 · 分项义务](条文补录301.lean#L470) · [第 26 条 · 分项义务](条文补录301.lean#L490) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 29 条 · 规定要求核对](条文补录1401.lean#L143) · [第 30 条 · 鼓励事项](条文补录1501.lean#L152) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 32 条 · 义务](行为规范001.lean#L722) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 34 条 · 原则适用核对](条文补录3801.lean#L82) · [第 35 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 37 条 · 为字限定与同案行为核对](条文补录8101.lean#L71) · [第 38 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 39 条 · 明示途径核对](条文补录2701.lean#L116) · [第 40 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 41 条 · 条件禁止](条文补录401.lean#L652) · [第 42 条 · 数量下限](条文补录101.lean#L247) · [第 43 条 · 提前量](条文补录101.lean#L260) · [第 44 条 · 清单权利适用](条文补录2001.lean#L69) · [第 45 条 · 分项义务](条文补录301.lean#L510) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 52 条 · 期限余量](数值规则.lean#L217) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 55 条 · 罚款区间](条文补录001.lean#L848) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 57 条 · 条件义务](条文补录401.lean#L665) · [第 58 条 · 何时开始施行](条文补录14201.lean#L98) |
| [广州市公共场所外语标识管理规定](原文/广州市公共场所外语标识管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84) | 11 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L530) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 6 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 7 条 · 分句条件义务](条文补录601.lean#L248) · [第 8 条 · 义务](行为规范001.lean#L729) · [第 9 条 · 加强工作](条文补录1701.lean#L116) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 11 条 · 何时开始施行](条文补录001.lean#L861) |
| [广州市公共汽车电车客运管理条例](原文/广州市公共汽车电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f) | 63 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L156) · [第 5 条 · 分工和事项分别核对](条文补录14805.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L736) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 8 条 · 数量下限](条文补录101.lean#L272) · [第 9 条 · 符合要求核对](条文补录3801.lean#L96) · [第 10 条 · 义务](行为规范001.lean#L740) · [第 11 条 · 机构身份与应办事项记录](条文补录14810.lean#L10) · [第 12 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 13 条 · 会同办理](条文补录1201.lean#L312) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 15 条 · 规定要求核对](条文补录1401.lean#L169) · [第 16 条 · 义务](行为规范001.lean#L744) · [第 17 条 · 数量下限](条文补录101.lean#L283) · [第 18 条 · 直接负责事项](条文补录801.lean#L161) · [第 19 条 · 日数余量](条文补录001.lean#L874) · [第 20 条 · 分项义务](条文补录301.lean#L549) · [第 21 条 · 条件许可行为](条文补录901.lean#L207) · [第 22 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 23 条 · 日数余量](条文补录001.lean#L895) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 25 条 · 分项义务](条文补录301.lean#L572) · [第 26 条 · 日数余量](条文补录001.lean#L908) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 28 条 · 义务](行为规范001.lean#L748) · [第 29 条 · 任一情形](条文补录001.lean#L924) · [第 30 条 · 阶段义务](条文补录501.lean#L132) · [第 31 条 · 分项义务](条文补录301.lean#L593) · [第 32 条 · 条件义务](条文补录401.lean#L678) · [第 33 条 · 义务](行为规范001.lean#L752) · [第 34 条 · 义务](行为规范001.lean#L756) · [第 35 条 · 义务](行为规范001.lean#L760) · [第 36 条 · 义务](行为规范001.lean#L764) · [第 37 条 · 义务](行为规范001.lean#L768) · [第 38 条 · 分项义务](条文补录301.lean#L619) · [第 39 条 · 及时办理](条文补录1201.lean#L325) · [第 40 条 · 分项义务](条文补录301.lean#L640) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 42 条 · 义务](行为规范001.lean#L772) · [第 43 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 44 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 45 条 · 禁止行为](条文补录001.lean#L940) · [第 46 条 · 条件禁止](条文补录401.lean#L691) · [第 47 条 · 义务](行为规范001.lean#L776) · [第 48 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 49 条 · 义务](行为规范001.lean#L780) · [第 50 条 · 义务](行为规范001.lean#L784) · [第 51 条 · 数量下限](条文补录101.lean#L294) · [第 52 条 · 义务](行为规范001.lean#L788) · [第 53 条 · 期限余量](数值规则.lean#L231) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 55 条 · 罚款区间](条文补录001.lean#L958) · [第 56 条 · 罚款区间](条文补录001.lean#L973) · [第 57 条 · 罚款区间](条文补录001.lean#L987) · [第 58 条 · 罚款区间](条文补录001.lean#L1000) · [第 59 条 · 罚款区间](条文补录001.lean#L1013) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 61 条 · 罚款区间](条文补录001.lean#L1032) · [第 62 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 63 条 · 何时开始施行](条文补录14201.lean#L112) |
| [广州市养老服务条例](原文/广州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L728) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 鼓励事项](条文补录1501.lean#L180) · [第 7 条 · 会同办理](条文补录1201.lean#L364) · [第 8 条 · 义务](行为规范001.lean#L841) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 10 条 · 条件义务](条文补录401.lean#L782) · [第 11 条 · 主体许可行为](条文补录901.lean#L272) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 14 条 · 义务](行为规范001.lean#L845) · [第 15 条 · 组织实施主体](条文补录2201.lean#L90) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 并列三项任务](条文补录1101.lean#L429) · [第 18 条 · 组织活动](条文补录1701.lean#L129) · [第 19 条 · 分句条件义务](条文补录601.lean#L300) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 22 条 · 制定文件](条文补录1601.lean#L376) · [第 23 条 · 义务](行为规范001.lean#L849) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 26 条 · 分句条件义务](条文补录601.lean#L313) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 28 条 · 义务](行为规范001.lean#L853) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 30 条 · 义务](行为规范001.lean#L857) · [第 31 条 · 义务](行为规范001.lean#L861) · [第 32 条 · 义务](行为规范001.lean#L865) · [第 33 条 · 义务](行为规范001.lean#L869) · [第 34 条 · 义务](行为规范001.lean#L873) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 36 条 · 义务](行为规范001.lean#L877) · [第 37 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 39 条 · 支持事项](条文补录1501.lean#L208) · [第 40 条 · 主体许可行为](条文补录901.lean#L285) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 44 条 · 义务](行为规范001.lean#L881) · [第 45 条 · 禁止](行为规范001.lean#L885) · [第 46 条 · 禁止行为](条文补录001.lean#L1397) · [第 47 条 · 可选办理方式](条文补录3101.lean#L124) · [第 48 条 · 并列两项任务](条文补录1101.lean#L442) · [第 49 条 · 义务](行为规范001.lean#L889) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 52 条 · 义务](行为规范001.lean#L893) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 55 条 · 鼓励事项](条文补录1501.lean#L222) · [第 56 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 57 条 · 比例下限](条文补录101.lean#L364) · [第 58 条 · 并列两项任务](条文补录1101.lean#L455) · [第 59 条 · 支持事项](条文补录1501.lean#L236) · [第 60 条 · 层级履行核对](条文补录4701.lean#L148) · [第 61 条 · 及时办理](条文补录1201.lean#L377) · [第 62 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 63 条 · 禁止行为与对象同案核对](条文补录7601.lean#L156) · [第 64 条 · 年满周岁](条文补录101.lean#L378) · [第 65 条 · 条件许可行为](条文补录901.lean#L298) · [第 66 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 67 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 68 条 · 公示公开要求](条文补录2401.lean#L115) · [第 69 条 · 并列义务](条文补录401.lean#L795) · [第 70 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 71 条 · 倍数罚款](条文补录101.lean#L389) · [第 72 条 · 倍数罚款](条文补录101.lean#L403) · [第 73 条 · 罚款区间](数值规则.lean#L270) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 75 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 76 条 · 选项和选项分句分别核对](条文补录10301.lean#L76) · [第 77 条 · 何时开始施行](条文补录001.lean#L1414) |
| [广州市劳动关系三方协商规定](原文/广州市劳动关系三方协商规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L744) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 4 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 5 条 · 条件义务](条文补录401.lean#L808) · [第 6 条 · 参加职责核对](条文补录2801.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L900) · [第 8 条 · 分项义务](条文补录301.lean#L760) · [第 9 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 10 条 · 提前量](条文补录101.lean#L417) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 12 条 · 主体许可行为](条文补录901.lean#L311) · [第 13 条 · 并列义务](条文补录401.lean#L821) · [第 14 条 · 义务](行为规范001.lean#L904) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 18 条 · 通知告知要求](条文补录2401.lean#L128) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 20 条 · 期限余量](数值规则.lean#L287) · [第 21 条 · 制定文件](条文补录1601.lean#L428) · [第 22 条 · 分项义务](条文补录301.lean#L785) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L908) · [第 25 条 · 日数余量](条文补录001.lean#L1427) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 28 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L66) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 30 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L84) · [第 31 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 32 条 · 何时开始施行](条文补录14201.lean#L126) |
| [广州市南沙人才发展促进条例](原文/广州市南沙人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752) | 20 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 2 条 · 义务](行为规范001.lean#L915) · [第 3 条 · 义务](行为规范001.lean#L919) · [第 4 条 · 主体许可行为](条文补录901.lean#L324) · [第 5 条 · 前件合读与禁止行为](条文补录15301.lean#L245) · [第 6 条 · 义务](行为规范001.lean#L923) · [第 7 条 · 义务](行为规范001.lean#L927) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 9 条 · 义务](行为规范001.lean#L931) · [第 10 条 · 义务](行为规范001.lean#L935) · [第 11 条 · 义务](行为规范001.lean#L939) · [第 12 条 · 义务](行为规范001.lean#L943) · [第 13 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L947) · [第 15 条 · 并列三项任务](条文补录1101.lean#L468) · [第 16 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L951) · [第 18 条 · 义务](行为规范001.lean#L955) · [第 19 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [20](施行日期.lean#L1) |
| [广州市博物馆规定](原文/广州市博物馆规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L827) · [第 3 条 · 直接负责事项](条文补录801.lean#L221) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 5 条 · 义务](行为规范001.lean#L962) · [第 6 条 · 义务](行为规范001.lean#L966) · [第 7 条 · 义务分支的明文例外](条文补录11501.lean#L48) · [第 8 条 · 标准规范核对](条文补录1401.lean#L195) · [第 9 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 10 条 · 主体许可行为](条文补录901.lean#L363) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 15 条 · 阶段义务](条文补录501.lean#L184) · [第 16 条 · 条件义务](条文补录401.lean#L834) · [第 17 条 · 周期办理](条文补录1201.lean#L403) · [第 18 条 · 义务](行为规范001.lean#L970) · [第 19 条 · 义务](行为规范001.lean#L974) · [第 20 条 · 明示途径核对](条文补录2701.lean#L155) · [第 21 条 · 义务](行为规范001.lean#L978) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 23 条 · 制定文件](条文补录1601.lean#L519) · [第 24 条 · 义务](行为规范001.lean#L982) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 26 条 · 并列公开核对](条文补录2301.lean#L152) · [第 27 条 · 制定文件](条文补录1601.lean#L532) · [第 28 条 · 期限余量](数值规则.lean#L302) · [第 29 条 · 周期办理](条文补录1201.lean#L416) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 31 条 · 可选办理方式](条文补录3101.lean#L236) · [第 32 条 · 可选行为记录](条文补录9901.lean#L69) · [第 33 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 34 条 · 分项义务](条文补录301.lean#L844) · [第 35 条 · 数量下限](条文补录101.lean#L430) · [第 36 条 · 鼓励事项](条文补录1501.lean#L292) · [第 37 条 · 周期办理](条文补录1201.lean#L429) · [第 38 条 · 数量下限](条文补录101.lean#L443) · [第 39 条 · 提前量](条文补录101.lean#L456) · [第 40 条 · 会同办理](条文补录1201.lean#L442) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 43 条 · 鼓励事项](条文补录1501.lean#L306) · [第 44 条 · 主体许可行为](条文补录901.lean#L376) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 48 条 · 义务](行为规范001.lean#L986) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 53 条 · 同版引条前件](条文补录10201.lean#L246) · [第 54 条 · 处罚条件及认定核对](条文补录14804.lean#L11) · [第 55 条 · 何时开始施行](条文补录14201.lean#L154) |
| [广州市历史文化名城保护条例](原文/广州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L865) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 层级职责核对](条文补录4701.lean#L163) · [第 5 条 · 并列行为核对](条文补录2301.lean#L166) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 层级履行核对](条文补录4701.lean#L178) · [第 8 条 · 义务](行为规范001.lean#L993) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 11 条 · 义务](行为规范001.lean#L997) · [第 12 条 · 日数余量](条文补录001.lean#L1442) · [第 13 条 · 义务](行为规范001.lean#L1001) · [第 14 条 · 办理程度核对](条文补录2501.lean#L143) · [第 15 条 · 日数余量](条文补录001.lean#L1458) · [第 16 条 · 清单义务适用](条文补录2001.lean#L83) · [第 17 条 · 义务](行为规范001.lean#L1005) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 19 条 · 义务](行为规范001.lean#L1009) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 22 条 · 条件义务](条文补录401.lean#L847) · [第 23 条 · 逐项分工核对](条文补录4301.lean#L76) · [第 24 条 · 报批后两项程序核对](条文补录4501.lean#L51) · [第 25 条 · 条件禁止](条文补录401.lean#L860) · [第 26 条 · 普遍禁止](条文补录701.lean#L66) · [第 27 条 · 任一情形](条文补录001.lean#L1478) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L164) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 32 条 · 分句条件义务](条文补录601.lean#L352) · [第 33 条 · 义务](行为规范001.lean#L1013) · [第 34 条 · 督促职责核对](条文补录2801.lean#L234) · [第 35 条 · 期限余量](数值规则.lean#L316) · [第 36 条 · 条件义务](条文补录401.lean#L873) · [第 37 条 · 并列义务](条文补录401.lean#L886) · [第 38 条 · 条件许可行为](条文补录901.lean#L389) · [第 39 条 · 阶段义务](条文补录501.lean#L197) · [第 40 条 · 条件许可行为](条文补录901.lean#L402) · [第 41 条 · 前件与履行记录](条文补录10701.lean#L192) · [第 42 条 · 义务](行为规范001.lean#L1017) · [第 43 条 · 分句条件义务](条文补录601.lean#L365) · [第 44 条 · 主体许可行为](条文补录901.lean#L415) · [第 45 条 · 义务](行为规范001.lean#L1021) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 47 条 · 支持职责核对](条文补录2801.lean#L247) · [第 48 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 49 条 · 并列两项任务](条文补录1101.lean#L481) · [第 50 条 · 义务](行为规范001.lean#L1025) · [第 51 条 · 层级履行核对](条文补录4701.lean#L193) · [第 52 条 · 逐年办理](条文补录1201.lean#L455) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 57 条 · 罚款区间](条文补录001.lean#L1493) · [第 58 条 · 责令事项核对](条文补录2601.lean#L96) · [第 59 条 · 同版引款前件](条文补录10201.lean#L264) · [第 60 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 61 条 · 罚款区间](条文补录001.lean#L1507) · [第 62 条 · 任一情形](条文补录001.lean#L1520) · [第 63 条 · 罚款区间](条文补录001.lean#L1543) · [第 64 条 · 同版引条前件](条文补录10201.lean#L282) · [第 65 条 · 罚款区间](条文补录001.lean#L1556) · [第 66 条 · 罚款区间](条文补录001.lean#L1571) · [第 67 条 · 何时开始施行](条文补录001.lean#L1584) |
| [广州市反餐饮浪费条例](原文/广州市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L881) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 并列四项任务](条文补录1101.lean#L494) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L79) · [第 8 条 · 并列三项任务](条文补录1101.lean#L507) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 10 条 · 办理程度核对](条文补录2501.lean#L156) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 12 条 · 通知告知要求](条文补录2401.lean#L141) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L293) · [第 15 条 · 并列三项任务](条文补录1101.lean#L520) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 20 条 · 规定要求核对](条文补录1401.lean#L221) · [第 21 条 · 权利和选项分句分别核对](条文补录10301.lean#L108) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L584) · [第 23 条 · 主体许可行为](条文补录901.lean#L428) · [第 24 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 25 条 · 罚款区间](条文补录001.lean#L1597) · [第 26 条 · 罚款区间](条文补录001.lean#L1610) · [第 27 条 · 罚款区间](条文补录001.lean#L1623) · [第 28 条 · 罚款区间](数值规则.lean#L330) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 31 条 · 何时开始施行](条文补录001.lean#L1636) |
| [广州市地名管理规定](原文/广州市地名管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L937) · [第 3 条 · 加强工作](条文补录1701.lean#L155) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 阶段义务](条文补录501.lean#L223) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 任一情形](条文补录001.lean#L1716) · [第 8 条 · 另有规定例外核对](条文补录8001.lean#L191) · [第 9 条 · 及时办理](条文补录1201.lean#L494) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 11 条 · 一致关系核对](条文补录2701.lean#L181) · [第 12 条 · 阶段义务](条文补录501.lean#L236) · [第 13 条 · 加强工作](条文补录1701.lean#L168) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 16 条 · 分项义务](条文补录301.lean#L953) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 21 条 · 及时办理](条文补录1201.lean#L507) · [第 22 条 · 同版引款前件](条文补录10201.lean#L318) · [第 23 条 · 罚款区间](数值规则.lean#L356) · [第 24 条 · 同版引条前件](条文补录10201.lean#L336) · [第 25 条 · 同版引条前件](条文补录14802.lean#L12) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 27 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 28 条 · 何时开始施行](条文补录18101.lean#L42) |
| [广州市城中村改造条例](原文/广州市城中村改造条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L992) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 8 条 · 并列两项任务](条文补录1101.lean#L546) · [第 9 条 · 会同办理](条文补录1201.lean#L533) · [第 10 条 · 会同办理](条文补录1201.lean#L546) · [第 11 条 · 义务](行为规范001.lean#L1102) · [第 12 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 14 条 · 义务](行为规范001.lean#L1106) · [第 15 条 · 条件义务](条文补录401.lean#L977) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 17 条 · 义务](行为规范001.lean#L1110) · [第 18 条 · 组织开展职责核对](条文补录2801.lean#L351) · [第 19 条 · 组织实施主体](条文补录2201.lean#L129) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 21 条 · 数量下限](条文补录101.lean#L577) · [第 22 条 · 条件义务](条文补录401.lean#L990) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 24 条 · 分句条件义务](条文补录601.lean#L404) · [第 25 条 · 条件义务](条文补录401.lean#L1003) · [第 26 条 · 条件许可行为](条文补录901.lean#L467) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 28 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 31 条 · 可选事项正反记录核对](条文补录9701.lean#L452) · [第 32 条 · 义务](行为规范001.lean#L1114) · [第 33 条 · 同句分段核对义务与可选行为](条文补录14811.lean#L12) · [第 34 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 39 条 · 何时开始施行](条文补录001.lean#L1733) |
| [广州市城市快速路路政管理条例](原文/广州市城市快速路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 职责分工事项](条文补录801.lean#L311) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 5 条 · 禁止](行为规范001.lean#L1121) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 8 条 · 清单义务适用](条文补录2001.lean#L97) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 10 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L198) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 12 条 · 义务](行为规范001.lean#L1125) · [第 13 条 · 罚款区间](数值规则.lean#L383) · [第 14 条 · 分句条件义务](条文补录601.lean#L417) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 18 条 · 何时开始施行](条文补录14201.lean#L196) |
| [广州市城镇房地产登记办法](原文/广州市城镇房地产登记办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 6 条 · 义务](行为规范002.lean#L39) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 9 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 10 条 · 义务与禁止](条文补录601.lean#L469) · [第 11 条 · 列举情形之一](条文补录301.lean#L1117) · [第 12 条 · 任一情形](条文补录001.lean#L1940) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L348) · [第 14 条 · 条件义务](条文补录401.lean#L1055) · [第 15 条 · 条件义务](条文补录401.lean#L1068) · [第 16 条 · 义务](行为规范002.lean#L43) · [第 17 条 · 日数余量](条文补录001.lean#L1961) · [第 18 条 · 可选决策程序](条文补录3101.lean#L362) · [第 19 条 · 列举情形之一](条文补录301.lean#L1138) · [第 20 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 21 条 · 任一情形](条文补录001.lean#L1975) · [第 22 条 · 任一情形](条文补录001.lean#L1990) · [第 23 条 · 不同规范层级中的特别规定](条文补录31701.lean#L39) · [第 24 条 · 日数余量](条文补录001.lean#L2007) · [第 25 条 · 日数余量](条文补录001.lean#L2025) · [第 26 条 · 分项义务](条文补录301.lean#L1166) · [第 27 条 · 日数余量](条文补录001.lean#L2044) · [第 28 条 · 工作日数余量](条文补录001.lean#L2064) · [第 29 条 · 日数余量](条文补录001.lean#L2078) · [第 30 条 · 日数余量](条文补录001.lean#L2097) · [第 31 条 · 任一情形](条文补录001.lean#L2117) · [第 32 条 · 日数余量](条文补录001.lean#L2137) · [第 33 条 · 日数余量](条文补录001.lean#L2157) · [第 34 条 · 办理场合下的义务记录](条文补录12301.lean#L30) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 36 条 · 分项义务](条文补录301.lean#L1186) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 38 条 · 日数余量](条文补录001.lean#L2175) · [第 39 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 40 条 · 日数余量](条文补录001.lean#L2188) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 42 条 · 期限余量](数值规则.lean#L431) · [第 43 条 · 分项义务](条文补录301.lean#L1206) · [第 44 条 · 日数余量](条文补录001.lean#L2207) · [第 45 条 · 日数余量](条文补录001.lean#L2220) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 47 条 · 日数余量](条文补录001.lean#L2241) · [第 48 条 · 条件许可行为](条文补录901.lean#L480) · [第 49 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 51 条 · 层级权限核对](条文补录4701.lean#L208) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 54 条 · 何时开始施行](条文补录14201.lean#L224) |
| [广州市奖励和保护见义勇为人员条例](原文/广州市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6) | 25 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 6 条 · 任一情形](条文补录001.lean#L2258) · [第 7 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 9 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 10 条 · 决定审批主体](条文补录2201.lean#L181) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 12 条 · 义务与禁止](条文补录601.lean#L482) · [第 13 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 14 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 15 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L425) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 22 条 · 同版引条前件](条文补录10201.lean#L354) · [第 23 条 · 同版引条前件](条文补录10201.lean#L372) · [第 24 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L137) · [第 25 条 · 何时开始施行](条文补录14201.lean#L238) |
| [广州市妇女权益保障规定](原文/广州市妇女权益保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 3 条 · 村居委员会职责](条文补录701.lean#L131) · [第 4 条 · 分项义务](条文补录301.lean#L1228) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 6 条 · 向字限定与同案行为核对](条文补录8101.lean#L161) · [第 7 条 · 日数余量](条文补录001.lean#L2275) · [第 8 条 · 日数余量](条文补录001.lean#L2292) · [第 9 条 · 分句条件义务](条文补录601.lean#L495) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 11 条 · 义务](行为规范002.lean#L50) · [第 12 条 · 分句条件义务](条文补录601.lean#L508) · [第 13 条 · 条件下的两项禁止](条文补录601.lean#L521) · [第 14 条 · 逐年办理](条文补录1201.lean#L598) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 16 条 · 义务](行为规范002.lean#L54) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 19 条 · 规定要求核对](条文补录1401.lean#L273) · [第 20 条 · 条件权利行使](条文补录901.lean#L493) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 条件义务](条文补录401.lean#L1081) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 24 条 · 条件义务](条文补录401.lean#L1094) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 义务](行为规范002.lean#L58) · [第 27 条 · 义务](行为规范002.lean#L62) · [第 28 条 · 限定方式与履行义务](条文补录13801.lean#L164) · [第 29 条 · 并列两项任务](条文补录1101.lean#L559) · [第 30 条 · 分句条件义务](条文补录601.lean#L534) · [第 31 条 · 义务](行为规范002.lean#L66) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 33 条 · 期限余量](数值规则.lean#L444) · [第 34 条 · 条件许可行为](条文补录901.lean#L506) · [第 35 条 · 条件义务](条文补录401.lean#L1107) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L376) · [第 37 条 · 责令事项核对](条文补录2601.lean#L110) · [第 38 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 41 条 · 何时开始施行](条文补录14201.lean#L252) |
| [广州市学校安全管理条例](原文/广州市学校安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L1250) · [第 3 条 · 村居委员会职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 7 条 · 义务](行为规范002.lean#L73) · [第 8 条 · 规定要求核对](条文补录1401.lean#L286) · [第 9 条 · 层级履行核对](条文补录4701.lean#L223) · [第 10 条 · 义务](行为规范002.lean#L77) · [第 11 条 · 分句条件义务](条文补录601.lean#L547) · [第 12 条 · 义务](行为规范002.lean#L81) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L181) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 16 条 · 数量下限](条文补录101.lean#L613) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 19 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 20 条 · 义务](行为规范002.lean#L85) · [第 21 条 · 并列义务](条文补录401.lean#L1120) · [第 22 条 · 规定要求核对](条文补录1401.lean#L299) · [第 23 条 · 义务](行为规范002.lean#L89) · [第 24 条 · 义务](行为规范002.lean#L93) · [第 25 条 · 义务](行为规范002.lean#L97) · [第 26 条 · 义务](行为规范002.lean#L101) · [第 27 条 · 并列五项任务](条文补录1101.lean#L572) · [第 28 条 · 条件义务](条文补录401.lean#L1133) · [第 29 条 · 义务](行为规范002.lean#L105) · [第 30 条 · 义务](行为规范002.lean#L109) · [第 31 条 · 义务](行为规范002.lean#L113) · [第 32 条 · 义务与禁止](条文补录601.lean#L573) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 34 条 · 条件义务](条文补录401.lean#L1146) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 36 条 · 条件义务](条文补录401.lean#L1159) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 38 条 · 职责分工事项](条文补录801.lean#L371) · [第 39 条 · 义务](行为规范002.lean#L117) · [第 40 条 · 义务](行为规范002.lean#L121) · [第 41 条 · 义务](行为规范002.lean#L125) · [第 42 条 · 条件义务](条文补录401.lean#L1172) · [第 43 条 · 分项义务](条文补录301.lean#L1267) · [第 44 条 · 分项义务](条文补录301.lean#L1287) · [第 45 条 · 义务](行为规范002.lean#L129) · [第 46 条 · 义务](行为规范002.lean#L133) · [第 47 条 · 义务](行为规范002.lean#L137) · [第 48 条 · 分项义务](条文补录301.lean#L1307) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L479) · [第 50 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 51 条 · 义务](行为规范002.lean#L141) · [第 52 条 · 义务](行为规范002.lean#L145) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 54 条 · 限期指令核对](条文补录2601.lean#L124) · [第 55 条 · 罚款区间](数值规则.lean#L458) · [第 56 条 · 内部条款的不符合或违反条件](条文补录32201.lean#L8) · [第 57 条 · 罚款区间](条文补录001.lean#L2306) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 59 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 60 条 · 何时开始施行](条文补录001.lean#L2320) |
| [广州市安全生产条例](原文/广州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 法律法规转致](条文补录1001.lean#L377) · [第 3 条 · 义务](行为规范002.lean#L152) · [第 4 条 · 义务](行为规范002.lean#L156) · [第 5 条 · 义务](行为规范002.lean#L160) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 义务](行为规范002.lean#L164) · [第 8 条 · 主体许可行为](条文补录901.lean#L519) · [第 9 条 · 组织开展活动](条文补录1701.lean#L181) · [第 10 条 · 首项明确行为的行使权利](条文补录18401.lean#L130) · [第 11 条 · 义务](行为规范002.lean#L168) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 13 条 · 数量下限](条文补录101.lean#L628) · [第 14 条 · 并列义务](条文补录401.lean#L1185) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 17 条 · 条件义务](条文补录401.lean#L1198) · [第 18 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 20 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L198) · [第 23 条 · 法律法规转致](条文补录1001.lean#L390) · [第 24 条 · 分项义务](条文补录301.lean#L1326) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 26 条 · 日数余量](条文补录001.lean#L2333) · [第 27 条 · 义务](行为规范002.lean#L172) · [第 28 条 · 分项义务](条文补录301.lean#L1346) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 30 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 31 条 · 义务](行为规范002.lean#L176) · [第 32 条 · 义务与禁止](条文补录601.lean#L599) · [第 33 条 · 分句条件义务](条文补录601.lean#L612) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 35 条 · 并列行为核对](条文补录2301.lean#L208) · [第 36 条 · 前件合读与行使权利](条文补录15301.lean#L587) · [第 37 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 38 条 · 办理管理主体](条文补录2201.lean#L194) · [第 39 条 · 义务](行为规范002.lean#L180) · [第 40 条 · 义务](行为规范002.lean#L184) · [第 41 条 · 条件义务](条文补录401.lean#L1211) · [第 42 条 · 阶段义务](条文补录501.lean#L275) · [第 43 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 44 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 47 条 · 日数余量](条文补录001.lean#L2351) · [第 48 条 · 期限余量](数值规则.lean#L471) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 50 条 · 及时办理](条文补录1201.lean#L637) · [第 51 条 · 义务](行为规范002.lean#L188) · [第 52 条 · 日数余量](条文补录001.lean#L2366) · [第 53 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 54 条 · 可选手段及所属事项核对](条文补录9001.lean#L41) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 57 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 58 条 · 罚款区间](条文补录001.lean#L2379) · [第 59 条 · 罚款区间](条文补录001.lean#L2393) · [第 60 条 · 限期指令核对](条文补录2601.lean#L138) · [第 61 条 · 罚款区间](条文补录001.lean#L2406) · [第 62 条 · 罚款区间](条文补录001.lean#L2419) · [第 63 条 · 罚款区间](条文补录001.lean#L2432) · [第 64 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L191) · [第 65 条 · 另有规定援引核对](条文补录8001.lean#L251) · [第 66 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 67 条 · 何时开始施行](条文补录14201.lean#L266) |
| [广州市宗教事务管理条例](原文/广州市宗教事务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L1367) · [第 3 条 · 普遍禁止](条文补录701.lean#L157) · [第 4 条 · 义务](行为规范002.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 村居委员会职责](条文补录701.lean#L170) · [第 7 条 · 义务](行为规范002.lean#L199) · [第 8 条 · 主体许可行为](条文补录901.lean#L532) · [第 9 条 · 义务](行为规范002.lean#L203) · [第 10 条 · 日数余量](条文补录001.lean#L2445) · [第 11 条 · 义务](行为规范002.lean#L207) · [第 12 条 · 义务](行为规范002.lean#L211) · [第 13 条 · 义务](行为规范002.lean#L215) · [第 14 条 · 期限余量](数值规则.lean#L485) · [第 15 条 · 条件禁止](条文补录401.lean#L1224) · [第 16 条 · 任一情形](条文补录001.lean#L2459) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L285) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 19 条 · 事后授权分支核对](条文补录3701.lean#L180) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 21 条 · 日数余量](条文补录001.lean#L2475) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 立即办理](条文补录1201.lean#L650) · [第 24 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L390) · [第 26 条 · 立即办理](条文补录1201.lean#L663) · [第 27 条 · 清单义务适用](条文补录2001.lean#L111) · [第 28 条 · 条件义务](条文补录401.lean#L1237) · [第 29 条 · 前件合读与禁止行为](条文补录15301.lean#L605) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 32 条 · 日数余量](条文补录001.lean#L2498) · [第 33 条 · 两项禁止](条文补录601.lean#L625) · [第 34 条 · 工作日数余量](条文补录001.lean#L2513) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 38 条 · 同版引款前件](条文补录10201.lean#L390) · [第 39 条 · 同版引条前件](条文补录10201.lean#L408) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 41 条 · 同版引款前件](条文补录10201.lean#L426) · [第 42 条 · 分句条件义务](条文补录601.lean#L638) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 44 条 · 何时开始施行](条文补录001.lean#L2528) |
| [广州市实施《中华人民共和国工会法》办法](原文/广州市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f) | 30 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 普遍禁止](条文补录701.lean#L183) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 4 条 · 分项义务](条文补录301.lean#L1383) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 6 条 · 主体许可行为](条文补录901.lean#L545) · [第 7 条 · 禁止](行为规范002.lean#L222) · [第 8 条 · 逐年办理](条文补录1201.lean#L676) · [第 9 条 · 主体许可行为](条文补录901.lean#L558) · [第 10 条 · 听取职责核对](条文补录2801.lean#L364) · [第 11 条 · 过半数](条文补录101.lean#L639) · [第 12 条 · 条件许可行为](条文补录901.lean#L571) · [第 13 条 · 数量上限](条文补录101.lean#L654) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L2541) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 17 条 · 条件义务](条文补录401.lean#L1250) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 19 条 · 期限余量](数值规则.lean#L498) · [第 20 条 · 完整引文语境下的行使权利](条文补录17801.lean#L119) · [第 21 条 · 分项义务](条文补录301.lean#L1406) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 23 条 · 制度建立和完善分项核对](条文补录7201.lean#L131) · [第 24 条 · 条件义务](条文补录401.lean#L1263) · [第 25 条 · 当时授权分支核对](条文补录3701.lean#L208) · [第 26 条 · 条件义务](条文补录401.lean#L1276) · [第 27 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 28 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 29 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 30 条 · 何时开始施行](条文补录001.lean#L2556) |
| [广州市巡游出租汽车客运管理条例](原文/广州市巡游出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L1425) · [第 4 条 · 并列原则核对](条文补录1401.lean#L312) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 6 条 · 义务](行为规范002.lean#L229) · [第 7 条 · 义务](行为规范002.lean#L233) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 10 条 · 阶段义务](条文补录501.lean#L288) · [第 11 条 · 数量上限](条文补录101.lean#L667) · [第 12 条 · 列举情形之一](条文补录301.lean#L1441) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 14 条 · 分句条件义务](条文补录601.lean#L651) · [第 15 条 · 日数余量](条文补录001.lean#L2569) · [第 16 条 · 期限余量](数值规则.lean#L512) · [第 17 条 · 全部条件](条文补录001.lean#L2588) · [第 18 条 · 禁止](行为规范002.lean#L237) · [第 19 条 · 日数余量](条文补录001.lean#L2610) · [第 20 条 · 未满周岁](条文补录101.lean#L680) · [第 21 条 · 工作日数余量](条文补录001.lean#L2628) · [第 22 条 · 义务](行为规范002.lean#L241) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 25 条 · 义务](行为规范002.lean#L245) · [第 26 条 · 分句条件义务](条文补录601.lean#L664) · [第 27 条 · 义务](行为规范002.lean#L249) · [第 28 条 · 禁止](行为规范002.lean#L253) · [第 29 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 30 条 · 禁止行为](条文补录001.lean#L2644) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L623) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L222) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 34 条 · 分项义务](条文补录301.lean#L1462) · [第 35 条 · 指导职责核对](条文补录2801.lean#L377) · [第 36 条 · 任一情形](条文补录002.lean#L14) · [第 37 条 · 分项义务](条文补录301.lean#L1480) · [第 38 条 · 分句条件义务](条文补录601.lean#L677) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 40 条 · 义务](行为规范002.lean#L257) · [第 41 条 · 义务](行为规范002.lean#L261) · [第 42 条 · 义务](行为规范002.lean#L265) · [第 43 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 44 条 · 日数余量](条文补录002.lean#L34) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 46 条 · 日数余量](条文补录002.lean#L49) · [第 47 条 · 任一情形](条文补录002.lean#L65) · [第 48 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 49 条 · 罚款区间](条文补录002.lean#L87) · [第 50 条 · 罚款区间](条文补录002.lean#L100) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 52 条 · 任一情形](条文补录002.lean#L113) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 54 条 · 任一情形](条文补录002.lean#L136) · [第 55 条 · 责令事项核对](条文补录2601.lean#L152) · [第 56 条 · 任一情形](条文补录002.lean#L161) · [第 57 条 · 任一情形](条文补录002.lean#L178) · [第 58 条 · 何时开始施行](条文补录18101.lean#L56) |
| [广州市平安建设条例](原文/广州市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1502) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L50) · [第 4 条 · 分项义务](条文补录301.lean#L1518) · [第 5 条 · 义务](行为规范002.lean#L307) · [第 6 条 · 并列行为核对](条文补录2301.lean#L222) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 8 条 · 义务](行为规范002.lean#L311) · [第 9 条 · 义务](行为规范002.lean#L315) · [第 10 条 · 义务](行为规范002.lean#L319) · [第 11 条 · 条件义务](条文补录401.lean#L1302) · [第 12 条 · 制度建立和完善分项核对](条文补录7201.lean#L146) · [第 13 条 · 义务](行为规范002.lean#L323) · [第 14 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 16 条 · 期限余量](数值规则.lean#L539) · [第 17 条 · 义务](行为规范002.lean#L327) · [第 18 条 · 义务](行为规范002.lean#L331) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 20 条 · 及时办理](条文补录1201.lean#L715) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 24 条 · 正向行为及其限定核对](条文补录15003.lean#L12) · [第 25 条 · 并列两项任务](条文补录1101.lean#L585) · [第 26 条 · 义务](行为规范002.lean#L335) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L766) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L137) · [第 30 条 · 义务](行为规范002.lean#L339) · [第 31 条 · 义务](行为规范002.lean#L343) · [第 32 条 · 义务](行为规范002.lean#L347) · [第 33 条 · 义务](行为规范002.lean#L351) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 37 条 · 并列三项任务](条文补录1101.lean#L598) · [第 38 条 · 义务](行为规范002.lean#L355) · [第 39 条 · 义务](行为规范002.lean#L359) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L805) · [第 41 条 · 义务](行为规范002.lean#L363) · [第 42 条 · 并列两项任务](条文补录1101.lean#L611) · [第 43 条 · 村居委员会职责](条文补录701.lean#L209) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 46 条 · 条件义务](条文补录401.lean#L1315) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 48 条 · 任一情形](条文补录002.lean#L260) · [第 49 条 · 各级职责](条文补录701.lean#L222) · [第 50 条 · 及时办理](条文补录1201.lean#L728) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 52 条 · 何时开始施行](条文补录18101.lean#L84) |
| [广州市幼儿园条例](原文/广州市幼儿园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1541) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 4 条 · 支持职责核对](条文补录2801.lean#L390) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L161) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 义务](行为规范002.lean#L370) · [第 9 条 · 普遍禁止](条文补录701.lean#L235) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 14 条 · 全部条件](条文补录002.lean#L279) · [第 15 条 · 分项义务](条文补录301.lean#L1557) · [第 16 条 · 期限余量](数值规则.lean#L554) · [第 17 条 · 条件义务](条文补录401.lean#L1328) · [第 18 条 · 层级履行核对](条文补录4701.lean#L238) · [第 19 条 · 义务与禁止](条文补录601.lean#L716) · [第 20 条 · 支持事项](条文补录1501.lean#L362) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 22 条 · 社会公开](条文补录1201.lean#L741) · [第 23 条 · 鼓励事项](条文补录1501.lean#L376) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 25 条 · 规定要求核对](条文补录1401.lean#L338) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 29 条 · 义务](行为规范002.lean#L374) · [第 30 条 · 逐年办理](条文补录1201.lean#L754) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 33 条 · 全部条件](条文补录002.lean#L296) · [第 34 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L266) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 38 条 · 鼓励事项](条文补录1501.lean#L390) · [第 39 条 · 加强工作](条文补录1701.lean#L207) · [第 40 条 · 条件义务](条文补录401.lean#L1341) · [第 41 条 · 条件义务](条文补录401.lean#L1354) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 44 条 · 分句条件义务](条文补录601.lean#L729) · [第 45 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 46 条 · 周期办理](条文补录1201.lean#L767) · [第 47 条 · 加强工作](条文补录1701.lean#L220) · [第 48 条 · 并列公开核对](条文补录2301.lean#L236) · [第 49 条 · 并列义务](条文补录401.lean#L1367) · [第 50 条 · 义务](行为规范002.lean#L378) · [第 51 条 · 分句条件义务](条文补录601.lean#L742) · [第 52 条 · 罚款区间](条文补录002.lean#L314) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 54 条 · 罚款区间](条文补录002.lean#L327) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 56 条 · 罚款区间](条文补录002.lean#L343) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 58 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 60 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 61 条 · 未满周岁](条文补录101.lean#L699) · [第 62 条 · 何时开始施行](条文补录14201.lean#L280) |
| [广州市快递条例](原文/广州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 层级履行核对](条文补录4701.lean#L268) · [第 4 条 · 职责分工事项](条文补录801.lean#L431) · [第 5 条 · 义务](行为规范002.lean#L416) · [第 6 条 · 义务](行为规范002.lean#L420) · [第 7 条 · 义务](行为规范002.lean#L424) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 9 条 · 支持职责核对](条文补录2801.lean#L403) · [第 10 条 · 并列义务](条文补录401.lean#L1419) · [第 11 条 · 分句条件义务](条文补录601.lean#L768) · [第 12 条 · 阶段义务](条文补录501.lean#L327) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 14 条 · 义务](行为规范002.lean#L428) · [第 15 条 · 并列四项任务](条文补录1101.lean#L637) · [第 16 条 · 并列四项任务](条文补录1101.lean#L650) · [第 17 条 · 分句条件禁止](条文补录601.lean#L781) · [第 18 条 · 在字限定与同案行为核对](条文补录8101.lean#L176) · [第 19 条 · 义务](行为规范002.lean#L432) · [第 20 条 · 并列义务](条文补录401.lean#L1432) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 22 条 · 义务](行为规范002.lean#L436) · [第 23 条 · 期限余量](数值规则.lean#L584) · [第 24 条 · 义务](行为规范002.lean#L440) · [第 25 条 · 义务](行为规范002.lean#L444) · [第 26 条 · 并列行为核对](条文补录2301.lean#L250) · [第 27 条 · 义务](行为规范002.lean#L448) · [第 28 条 · 义务](行为规范002.lean#L452) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 30 条 · 义务](行为规范002.lean#L456) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 32 条 · 支持职责核对](条文补录2801.lean#L416) · [第 33 条 · 义务](行为规范002.lean#L460) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 37 条 · 条件义务](条文补录401.lean#L1445) · [第 38 条 · 义务](行为规范002.lean#L464) · [第 39 条 · 义务](行为规范002.lean#L468) · [第 40 条 · 义务](行为规范002.lean#L472) · [第 41 条 · 义务](行为规范002.lean#L476) · [第 42 条 · 义务](行为规范002.lean#L480) · [第 43 条 · 罚款区间](条文补录002.lean#L471) · [第 44 条 · 罚款区间](条文补录002.lean#L484) · [第 45 条 · 罚款区间](条文补录002.lean#L497) · [第 46 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 47 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 51 条 · 何时开始施行](条文补录002.lean#L511) |
| [广州市慈善促进条例](原文/广州市慈善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L1622) · [第 3 条 · 并列行为核对](条文补录2301.lean#L264) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 义务](行为规范002.lean#L487) · [第 6 条 · 结合情形核对](条文补录2701.lean#L272) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 10 条 · 义务](行为规范002.lean#L491) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L86) · [第 12 条 · 义务](行为规范002.lean#L495) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L278) · [第 15 条 · 并列义务](条文补录401.lean#L1458) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 17 条 · 阶段禁止](条文补录501.lean#L340) · [第 18 条 · 主体许可行为](条文补录901.lean#L610) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 22 条 · 可选行为记录](条文补录9901.lean#L145) · [第 23 条 · 期限余量](数值规则.lean#L598) · [第 24 条 · 日数余量](条文补录002.lean#L524) · [第 25 条 · 会同办理](条文补录1201.lean#L819) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 27 条 · 日数余量](条文补录002.lean#L539) · [第 28 条 · 义务](行为规范002.lean#L499) · [第 29 条 · 组织开展活动](条文补录1701.lean#L233) · [第 30 条 · 义务](行为规范002.lean#L503) · [第 31 条 · 义务](行为规范002.lean#L507) · [第 32 条 · 义务](行为规范002.lean#L511) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L807) · [第 35 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 36 条 · 日数余量](条文补录002.lean#L553) · [第 37 条 · 列举情形之一](条文补录301.lean#L1638) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 39 条 · 何时开始施行](条文补录18101.lean#L98) |
| [广州市房地产中介服务管理条例](原文/广州市房地产中介服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 4 条 · 并列原则核对](条文补录1401.lean#L390) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 可选行为及其限定核对](条文补录14813.lean#L28) · [第 7 条 · 数量下限](条文补录101.lean#L712) · [第 8 条 · 期限余量](数值规则.lean#L612) · [第 9 条 · 义务](行为规范002.lean#L518) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L832) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 12 条 · 条件义务](条文补录401.lean#L1471) · [第 13 条 · 直接禁止行为](条文补录14815.lean#L26) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 18 条 · 须事先取得同意](条文补录1301.lean#L221) · [第 19 条 · 禁止](行为规范002.lean#L522) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 21 条 · 逐年办理](条文补录1201.lean#L845) · [第 22 条 · 分项义务](条文补录301.lean#L1658) · [第 23 条 · 禁止](行为规范002.lean#L526) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L250) · [第 25 条 · 罚款区间](条文补录002.lean#L569) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 28 条 · 罚款区间](条文补录002.lean#L582) · [第 29 条 · 限期指令核对](条文补录2601.lean#L166) · [第 30 条 · 限期指令核对](条文补录2601.lean#L180) · [第 31 条 · 罚款区间](条文补录002.lean#L595) · [第 32 条 · 罚款区间](条文补录002.lean#L608) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 34 条 · 条件许可行为](条文补录901.lean#L623) · [第 35 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L267) · [第 36 条 · 何时开始施行](条文补录14201.lean#L294) |
| [广州市房屋使用安全管理条例](原文/广州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14807.lean#L11) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 3 条 · 直接负责事项](条文补录801.lean#L461) · [第 4 条 · 主体许可行为](条文补录901.lean#L636) · [第 5 条 · 义务](行为规范002.lean#L533) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 8 条 · 清单义务适用](条文补录2001.lean#L153) · [第 9 条 · 及时办理](条文补录1201.lean#L858) · [第 10 条 · 分句条件义务](条文补录601.lean#L820) · [第 11 条 · 条件义务](条文补录401.lean#L1484) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L283) · [第 13 条 · 义务](行为规范002.lean#L537) · [第 14 条 · 逐年办理](条文补录1201.lean#L871) · [第 15 条 · 条件许可行为](条文补录901.lean#L649) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 17 条 · 阶段义务](条文补录501.lean#L353) · [第 18 条 · 数量下限](条文补录101.lean#L728) · [第 19 条 · 条件义务](条文补录401.lean#L1497) · [第 20 条 · 条件义务](条文补录401.lean#L1510) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 23 条 · 条件禁止](条文补录401.lean#L1523) · [第 24 条 · 阶段义务](条文补录501.lean#L366) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 26 条 · 义务](行为规范002.lean#L541) · [第 27 条 · 工作日数余量](条文补录002.lean#L621) · [第 28 条 · 义务](行为规范002.lean#L545) · [第 29 条 · 义务](行为规范002.lean#L549) · [第 30 条 · 期限余量](数值规则.lean#L626) · [第 31 条 · 责令改正主体](条文补录2201.lean#L246) · [第 32 条 · 条件禁止](条文补录401.lean#L1536) · [第 33 条 · 条件义务](条文补录401.lean#L1549) · [第 34 条 · 数量下限](条文补录101.lean#L741) · [第 35 条 · 分句条件义务](条文补录601.lean#L846) · [第 36 条 · 义务](行为规范002.lean#L553) · [第 37 条 · 立即办理](条文补录1201.lean#L884) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 39 条 · 义务](行为规范002.lean#L557) · [第 40 条 · 罚款区间](条文补录002.lean#L635) · [第 41 条 · 罚款区间](条文补录002.lean#L648) · [第 42 条 · 限期指令核对](条文补录2601.lean#L194) · [第 43 条 · 任一情形](条文补录002.lean#L664) · [第 44 条 · 罚款区间](条文补录002.lean#L679) · [第 45 条 · 罚款区间](条文补录002.lean#L692) · [第 46 条 · 罚款区间](条文补录002.lean#L705) · [第 47 条 · 罚款区间](条文补录002.lean#L725) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 49 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 50 条 · 何时开始施行](条文补录002.lean#L740) |
| [广州市房屋租赁管理规定](原文/广州市房屋租赁管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 3 条 · 直接负责事项](条文补录801.lean#L476) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 5 条 · 义务](行为规范002.lean#L564) · [第 6 条 · 义务](行为规范002.lean#L568) · [第 7 条 · 义务](行为规范002.lean#L572) · [第 8 条 · 并列四项任务](条文补录1101.lean#L663) · [第 9 条 · 义务](行为规范002.lean#L576) · [第 10 条 · 分项义务](条文补录301.lean#L1675) · [第 11 条 · 分项义务](条文补录301.lean#L1701) · [第 12 条 · 主体许可行为](条文补录901.lean#L662) · [第 13 条 · 日数余量](条文补录002.lean#L753) · [第 14 条 · 分项义务](条文补录301.lean#L1722) · [第 15 条 · 当场办理](条文补录1201.lean#L897) · [第 16 条 · 条件义务](条文补录401.lean#L1562) · [第 17 条 · 义务](行为规范002.lean#L580) · [第 18 条 · 分项义务](条文补录301.lean#L1741) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L155) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 21 条 · 罚款区间](条文补录002.lean#L766) · [第 22 条 · 罚款区间](数值规则.lean#L641) · [第 23 条 · 罚款区间](条文补录002.lean#L781) · [第 24 条 · 何时开始施行](条文补录002.lean#L795) |
| [广州市排水条例](原文/广州市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L403) · [第 4 条 · 加强工作](条文补录1701.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 村居委员会职责](条文补录701.lean#L248) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 8 条 · 义务](行为规范002.lean#L587) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 11 条 · 义务](行为规范002.lean#L591) · [第 12 条 · 义务](行为规范002.lean#L595) · [第 13 条 · 规划方案核对](条文补录1401.lean#L416) · [第 14 条 · 明确事项核对](条文补录3001.lean#L64) · [第 15 条 · 会同办理](条文补录1201.lean#L910) · [第 16 条 · 义务](行为规范002.lean#L599) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 19 条 · 并列义务](条文补录401.lean#L1575) · [第 20 条 · 条件义务](条文补录401.lean#L1588) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 22 条 · 义务](行为规范002.lean#L603) · [第 23 条 · 并列时效核对](条文补录2301.lean#L292) · [第 24 条 · 阶段义务](条文补录501.lean#L379) · [第 25 条 · 期限余量](数值规则.lean#L654) · [第 26 条 · 及时办理](条文补录1201.lean#L923) · [第 27 条 · 日数余量](条文补录002.lean#L808) · [第 28 条 · 分项义务](条文补录301.lean#L1761) · [第 29 条 · 日数余量](条文补录002.lean#L823) · [第 30 条 · 条件禁止](条文补录401.lean#L1601) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 33 条 · 条件义务](条文补录401.lean#L1614) · [第 34 条 · 任一情形](条文补录002.lean#L838) · [第 35 条 · 义务](行为规范002.lean#L607) · [第 36 条 · 分句条件义务](条文补录601.lean#L859) · [第 37 条 · 条件许可行为](条文补录901.lean#L675) · [第 38 条 · 办理管理主体](条文补录2201.lean#L259) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 40 条 · 按引导语核对前两项义务](条文补录16301.lean#L317) · [第 41 条 · 并列两项任务](条文补录1101.lean#L676) · [第 42 条 · 立即办理](条文补录1201.lean#L936) · [第 43 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L138) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L334) · [第 46 条 · 义务](行为规范002.lean#L611) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 48 条 · 义务](行为规范002.lean#L615) · [第 49 条 · 逐项权利核对](条文补录4301.lean#L140) · [第 50 条 · 阶段义务](条文补录501.lean#L392) · [第 51 条 · 适用语境与履行义务](条文补录14816.lean#L11) · [第 52 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 53 条 · 罚款区间](条文补录002.lean#L854) · [第 54 条 · 罚款区间](条文补录002.lean#L867) · [第 55 条 · 罚款区间](条文补录002.lean#L880) · [第 56 条 · 任一情形](条文补录002.lean#L893) · [第 57 条 · 罚款区间](条文补录002.lean#L909) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 59 条 · 责令事项及前提核对](条文补录14804.lean#L29) · [第 60 条 · 释义及其明列示例核对](条文补录9201.lean#L86) · [第 61 条 · 何时开始施行](条文补录002.lean#L924) |
| [广州市支持民营经济发展条例](原文/广州市支持民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 4 条 · 逐年办理](条文补录1201.lean#L949) · [第 5 条 · 协助职责核对](条文补录2801.lean#L429) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L922) · [第 7 条 · 条件许可行为](条文补录901.lean#L688) · [第 8 条 · 义务](行为规范002.lean#L622) · [第 9 条 · 明示途径核对](条文补录2701.lean#L311) · [第 10 条 · 明示途径核对](条文补录2701.lean#L324) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L935) · [第 12 条 · 会同职责核对](条文补录2801.lean#L442) · [第 13 条 · 加强工作](条文补录1701.lean#L259) · [第 14 条 · 并列四项任务](条文补录1101.lean#L689) · [第 15 条 · 会同办理](条文补录1201.lean#L962) · [第 16 条 · 义务](行为规范002.lean#L626) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 18 条 · 并列三项任务](条文补录1101.lean#L702) · [第 19 条 · 义务](行为规范002.lean#L630) · [第 20 条 · 义务](行为规范002.lean#L634) · [第 21 条 · 层级履行核对](条文补录4701.lean#L283) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 23 条 · 任一情形](条文补录002.lean#L937) · [第 24 条 · 义务](行为规范002.lean#L638) · [第 25 条 · 层级履行核对](条文补录4701.lean#L298) · [第 26 条 · 会同办理](条文补录1201.lean#L975) · [第 27 条 · 义务](行为规范002.lean#L642) · [第 28 条 · 组织活动](条文补录1701.lean#L272) · [第 29 条 · 加强工作](条文补录1701.lean#L285) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L948) · [第 31 条 · 并列两项任务](条文补录1101.lean#L715) · [第 32 条 · 义务与禁止](条文补录601.lean#L872) · [第 33 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 37 条 · 另有规定例外核对](条文补录8001.lean#L281) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L277) · [第 39 条 · 责令事项核对](条文补录2601.lean#L208) · [第 40 条 · 责令事项核对](条文补录2601.lean#L222) · [第 41 条 · 何时开始施行](条文补录002.lean#L959) |
| [广州市教育经费投入与管理条例](原文/广州市教育经费投入与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L41) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 4 条 · 义务限定核对·处置对象](条文补录10001.lean#L159) · [第 5 条 · 义务](行为规范001.lean#L74) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 9 条 · 义务](行为规范001.lean#L78) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 13 条 · 可选事项正反记录核对](条文补录9701.lean#L712) · [第 14 条 · 鼓励事项](条文补录1501.lean#L432) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 16 条 · 会同分工核对](条文补录4401.lean#L28) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 18 条 · 周期办理](条文补录1201.lean#L988) · [第 19 条 · 义务](行为规范001.lean#L82) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 21 条 · 条件义务](条文补录401.lean#L1640) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 23 条 · 普遍禁止](条文补录701.lean#L261) · [第 24 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L156) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 26 条 · 同版引款前件](条文补录10201.lean#L462) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 28 条 · 何时开始施行](条文补录14201.lean#L322) |
| [广州市数字经济促进条例](原文/广州市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1839) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 5 条 · 并列五项任务](条文补录1101.lean#L754) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 7 条 · 义务](行为规范002.lean#L688) · [第 8 条 · 推动职责核对](条文补录2801.lean#L455) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L446) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L839) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 13 条 · 并列两项任务](条文补录1101.lean#L767) · [第 14 条 · 并列三项任务](条文补录1101.lean#L780) · [第 15 条 · 并列四项任务](条文补录1101.lean#L793) · [第 16 条 · 并列四项任务](条文补录1101.lean#L806) · [第 17 条 · 并列四项任务](条文补录1101.lean#L819) · [第 18 条 · 并列五项任务](条文补录1101.lean#L832) · [第 19 条 · 并列四项任务](条文补录1101.lean#L845) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L468) · [第 21 条 · 机构身份与应办事项记录](条文补录14810.lean#L28) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 23 条 · 并列三项任务](条文补录1101.lean#L858) · [第 24 条 · 并列五项任务](条文补录1101.lean#L871) · [第 25 条 · 并列三项任务](条文补录1101.lean#L884) · [第 26 条 · 推动职责核对](条文补录2801.lean#L481) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 28 条 · 并列两项任务](条文补录1101.lean#L897) · [第 29 条 · 并列三项任务](条文补录1101.lean#L910) · [第 30 条 · 并列两项任务](条文补录1101.lean#L923) · [第 31 条 · 推动职责核对](条文补录2801.lean#L494) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 33 条 · 并列两项任务](条文补录1101.lean#L936) · [第 34 条 · 会同办理](条文补录1201.lean#L1001) · [第 35 条 · 义务](行为规范002.lean#L692) · [第 36 条 · 会同办理](条文补录1201.lean#L1014) · [第 37 条 · 义务](行为规范002.lean#L696) · [第 38 条 · 并列三项任务](条文补录1101.lean#L949) · [第 39 条 · 并列两项任务](条文补录1101.lean#L962) · [第 40 条 · 义务](行为规范002.lean#L700) · [第 41 条 · 并列两项任务](条文补录1101.lean#L975) · [第 42 条 · 义务](行为规范002.lean#L704) · [第 43 条 · 并列两项任务](条文补录1101.lean#L988) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 45 条 · 并列四项任务](条文补录1101.lean#L1014) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 47 条 · 明示主体的整句履行义务](条文补录15004.lean#L11) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 51 条 · 并列四项任务](条文补录1101.lean#L1066) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 53 条 · 两项禁止](条文补录601.lean#L885) · [第 54 条 · 并列五项任务](条文补录1101.lean#L1079) · [第 55 条 · 并列四项任务](条文补录1101.lean#L1092) · [第 56 条 · 义务](行为规范002.lean#L708) · [第 57 条 · 并列四项任务](条文补录1101.lean#L1105) · [第 58 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 59 条 · 义务](行为规范002.lean#L712) · [第 60 条 · 及时办理](条文补录1201.lean#L1027) · [第 61 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 62 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 63 条 · 并列三项任务](条文补录1101.lean#L1144) · [第 64 条 · 义务](行为规范002.lean#L716) · [第 65 条 · 义务](行为规范002.lean#L720) · [第 66 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 68 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 69 条 · 并列四项任务](条文补录1101.lean#L1170) · [第 70 条 · 义务](行为规范002.lean#L724) · [第 71 条 · 义务](行为规范002.lean#L728) · [第 72 条 · 义务](行为规范002.lean#L732) · [第 73 条 · 义务](行为规范002.lean#L736) · [第 74 条 · 明示主体的整句履行义务](条文补录15004.lean#L28) · [第 75 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 76 条 · 适用语境与履行义务](条文补录14601.lean#L45) · [第 77 条 · 并列四项任务](条文补录1101.lean#L1183) · [第 78 条 · 并列两项任务](条文补录1101.lean#L1196) · [第 79 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 80 条 · 并列两项任务](条文补录1101.lean#L1222) · [第 81 条 · 并列三项任务](条文补录1101.lean#L1235) · [第 82 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 83 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 84 条 · 并列三项任务](条文补录1101.lean#L1261) · [第 85 条 · 义务](行为规范002.lean#L740) · [第 86 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 87 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 88 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 89 条 · 何时开始施行](条文补录002.lean#L985) |
| [广州市数据条例](原文/广州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 义务](行为规范002.lean#L747) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 层级履行核对](条文补录4701.lean#L313) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 6 条 · 义务](行为规范002.lean#L751) · [第 7 条 · 期限余量](数值规则.lean#L682) · [第 8 条 · 分句条件义务](条文补录601.lean#L898) · [第 9 条 · 义务](行为规范002.lean#L755) · [第 10 条 · 义务](行为规范002.lean#L759) · [第 11 条 · 义务](行为规范002.lean#L763) · [第 12 条 · 义务](行为规范002.lean#L767) · [第 13 条 · 并列行为核对](条文补录2301.lean#L306) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 15 条 · 层级履行核对](条文补录4701.lean#L328) · [第 16 条 · 义务](行为规范002.lean#L771) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 18 条 · 任一情形](条文补录002.lean#L998) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 20 条 · 义务](行为规范002.lean#L775) · [第 21 条 · 义务](行为规范002.lean#L779) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 23 条 · 义务](行为规范002.lean#L783) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L404) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 27 条 · 义务](行为规范002.lean#L787) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 29 条 · 义务](行为规范002.lean#L791) · [第 30 条 · 义务](行为规范002.lean#L795) · [第 31 条 · 义务](行为规范002.lean#L799) · [第 32 条 · 义务](行为规范002.lean#L803) · [第 33 条 · 义务](行为规范002.lean#L807) · [第 34 条 · 义务](行为规范002.lean#L811) · [第 35 条 · 义务](行为规范002.lean#L815) · [第 36 条 · 并列行为核对](条文补录2301.lean#L320) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 40 条 · 主体许可行为](条文补录901.lean#L701) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 43 条 · 同版引条前件](条文补录10201.lean#L480) · [第 44 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 45 条 · 何时开始施行](条文补录002.lean#L1014) |
| [广州市文物保护规定](原文/广州市文物保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1855) · [第 3 条 · 直接负责事项](条文补录801.lean#L536) · [第 4 条 · 分项义务](条文补录301.lean#L1871) · [第 5 条 · 条件义务](条文补录401.lean#L1653) · [第 6 条 · 层级履行核对](条文补录4701.lean#L343) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 8 条 · 层级履行核对](条文补录4701.lean#L358) · [第 9 条 · 会同办理](条文补录1201.lean#L1040) · [第 10 条 · 主体许可行为](条文补录901.lean#L714) · [第 11 条 · 并列义务](条文补录401.lean#L1666) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1313) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 14 条 · 义务](行为规范002.lean#L822) · [第 15 条 · 义务](行为规范002.lean#L826) · [第 16 条 · 条件禁止](条文补录401.lean#L1679) · [第 17 条 · 工作日数余量](条文补录002.lean#L1027) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 20 条 · 分项义务](条文补录301.lean#L1893) · [第 21 条 · 主体许可行为](条文补录901.lean#L727) · [第 22 条 · 义务](行为规范002.lean#L830) · [第 23 条 · 义务](行为规范002.lean#L834) · [第 24 条 · 制定编制主体](条文补录2201.lean#L272) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 26 条 · 分句条件义务](条文补录601.lean#L911) · [第 27 条 · 禁止行为](条文补录002.lean#L1046) · [第 28 条 · 义务](行为规范002.lean#L838) · [第 29 条 · 工作日数余量](条文补录002.lean#L1063) · [第 30 条 · 义务](行为规范002.lean#L842) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 33 条 · 条件义务](条文补录401.lean#L1692) · [第 34 条 · 日数余量](条文补录002.lean#L1077) · [第 35 条 · 条件义务](条文补录401.lean#L1705) · [第 36 条 · 办理管理主体](条文补录2201.lean#L285) · [第 37 条 · 义务](行为规范002.lean#L846) · [第 38 条 · 义务](行为规范002.lean#L850) · [第 39 条 · 阶段义务](条文补录501.lean#L431) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 41 条 · 条件义务](条文补录401.lean#L1718) · [第 42 条 · 工作日数余量](条文补录002.lean#L1091) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L291) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 46 条 · 罚款区间](数值规则.lean#L697) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 48 条 · 何时开始施行](条文补录14201.lean#L336) |
| [广州市旅游条例](原文/广州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6) | 70 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L1914) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1052) · [第 6 条 · 加强工作](条文补录1701.lean#L298) · [第 7 条 · 规划方案核对](条文补录1401.lean#L429) · [第 8 条 · 义务](行为规范002.lean#L857) · [第 9 条 · 制定编制主体](条文补录2201.lean#L298) · [第 10 条 · 义务](行为规范002.lean#L861) · [第 11 条 · 义务](行为规范002.lean#L865) · [第 12 条 · 直接负责事项](条文补录801.lean#L566) · [第 13 条 · 义务](行为规范002.lean#L869) · [第 14 条 · 义务](行为规范002.lean#L873) · [第 15 条 · 周期办理](条文补录1201.lean#L1053) · [第 16 条 · 义务](行为规范002.lean#L877) · [第 17 条 · 义务](行为规范002.lean#L881) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 19 条 · 日数余量](条文补录002.lean#L1105) · [第 20 条 · 阶段义务](条文补录501.lean#L444) · [第 21 条 · 办理程度核对](条文补录2501.lean#L260) · [第 22 条 · 清单义务适用](条文补录2001.lean#L167) · [第 23 条 · 规划方案核对](条文补录1401.lean#L442) · [第 24 条 · 征求职责核对](条文补录2801.lean#L520) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 26 条 · 义务](行为规范002.lean#L885) · [第 27 条 · 规划方案核对](条文补录1401.lean#L455) · [第 28 条 · 并列行为核对](条文补录2301.lean#L334) · [第 29 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [第 30 条 · 清单权利适用](条文补录2001.lean#L181) · [第 31 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L61) · [第 32 条 · 分句条件义务](条文补录601.lean#L937) · [第 33 条 · 普遍禁止](条文补录701.lean#L274) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 36 条 · 条件义务](条文补录401.lean#L1731) · [第 37 条 · 义务](行为规范002.lean#L889) · [第 38 条 · 义务](行为规范002.lean#L893) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 41 条 · 禁止行为](条文补录002.lean#L1118) · [第 42 条 · 日数余量](条文补录002.lean#L1136) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L221) · [第 45 条 · 条件许可行为](条文补录901.lean#L740) · [第 46 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 47 条 · 条件许可行为](条文补录901.lean#L753) · [第 48 条 · 清单义务适用](条文补录2001.lean#L195) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 51 条 · 义务](行为规范002.lean#L897) · [第 52 条 · 义务](行为规范002.lean#L901) · [第 53 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 54 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 55 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 56 条 · 条件义务](条文补录401.lean#L1744) · [第 57 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 59 条 · 倍数罚款](条文补录101.lean#L771) · [第 60 条 · 罚款区间](条文补录002.lean#L1149) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 62 条 · 同版引款前件](条文补录10201.lean#L498) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 64 条 · 同版引款前件](条文补录10201.lean#L516) · [第 65 条 · 罚款区间](数值规则.lean#L714) · [第 66 条 · 同版引款前件](条文补录10201.lean#L534) · [第 67 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 68 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 69 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 70 条 · 何时开始施行](条文补录14201.lean#L350) |
| [广州市智能网联汽车创新发展条例](原文/广州市智能网联汽车创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 义务](行为规范002.lean#L908) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L533) · [第 7 条 · 条件授权分支核对](条文补录3701.lean#L250) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1339) · [第 10 条 · 义务](行为规范002.lean#L912) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L546) · [第 13 条 · 义务](行为规范002.lean#L916) · [第 14 条 · 分句条件义务](条文补录601.lean#L950) · [第 15 条 · 义务](行为规范002.lean#L920) · [第 16 条 · 义务](行为规范002.lean#L924) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 18 条 · 义务](行为规范002.lean#L928) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 20 条 · 条件许可行为](条文补录901.lean#L766) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1066) · [第 22 条 · 分项义务](条文补录301.lean#L1930) · [第 23 条 · 义务](行为规范002.lean#L932) · [第 24 条 · 事后授权分支核对](条文补录3701.lean#L264) · [第 25 条 · 数量下限](条文补录101.lean#L785) · [第 26 条 · 机构身份与应办事项记录](条文补录14810.lean#L46) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 28 条 · 义务](行为规范002.lean#L936) · [第 29 条 · 义务](行为规范002.lean#L940) · [第 30 条 · 立即办理](条文补录1201.lean#L1079) · [第 31 条 · 分句条件义务](条文补录601.lean#L963) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 36 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 38 条 · 何时开始施行](条文补录002.lean#L1162) |
| [广州市未成年人保护规定](原文/广州市未成年人保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1951) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 4 条 · 协助职责核对](条文补录2801.lean#L559) · [第 5 条 · 义务](行为规范002.lean#L947) · [第 6 条 · 义务](行为规范002.lean#L951) · [第 7 条 · 分项义务](条文补录301.lean#L1967) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 9 条 · 工作日数余量](条文补录002.lean#L1175) · [第 10 条 · 义务](行为规范002.lean#L955) · [第 11 条 · 义务](行为规范002.lean#L959) · [第 12 条 · 义务](行为规范002.lean#L963) · [第 13 条 · 义务](行为规范002.lean#L967) · [第 14 条 · 制定文件](条文补录1601.lean#L1065) · [第 15 条 · 并列行为核对](条文补录2301.lean#L348) · [第 16 条 · 制定文件](条文补录1601.lean#L1078) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 21 条 · 条件义务](条文补录401.lean#L1757) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L335) · [第 25 条 · 逐年办理](条文补录1201.lean#L1092) · [第 26 条 · 数量下限](条文补录101.lean#L797) · [第 27 条 · 义务](行为规范002.lean#L971) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 29 条 · 规定要求核对](条文补录1401.lean#L468) · [第 30 条 · 并列义务](条文补录401.lean#L1770) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L209) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 34 条 · 义务](行为规范002.lean#L975) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L418) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 37 条 · 未满周岁](条文补录101.lean#L809) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 39 条 · 期限余量](数值规则.lean#L727) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 42 条 · 义务与禁止](条文补录601.lean#L976) · [第 43 条 · 义务](行为规范002.lean#L979) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 46 条 · 及时办理](条文补录1201.lean#L1105) · [第 47 条 · 分项禁止](条文补录301.lean#L1994) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 49 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 50 条 · 条件义务](条文补录401.lean#L1783) · [第 51 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 52 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 53 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L299) · [第 54 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 55 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 57 条 · 责令事项核对](条文补录2601.lean#L236) · [第 58 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 59 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 60 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 61 条 · 何时开始施行](条文补录14201.lean#L364) |
| [广州市机动车排气污染防治规定](原文/广州市机动车排气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 义务](行为规范002.lean#L986) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 义务](行为规范002.lean#L990) · [第 6 条 · 并列义务](条文补录401.lean#L1796) · [第 7 条 · 条件许可行为](条文补录901.lean#L779) · [第 8 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L164) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L233) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 11 条 · 制度运行与推行核对](条文补录14809.lean#L11) · [第 12 条 · 前件和对应事项之同时办理](条文补录19501.lean#L134) · [第 13 条 · 条件义务](条文补录401.lean#L1809) · [第 14 条 · 加强工作](条文补录1701.lean#L311) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 16 条 · 义务](行为规范002.lean#L994) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 18 条 · 条件或办理时点对应的完整前件与排除分支](条文补录17401.lean#L28) · [第 19 条 · 义务](行为规范002.lean#L998) · [第 20 条 · 并列义务](条文补录401.lean#L1822) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 22 条 · 会同办理](条文补录1201.lean#L1118) · [第 23 条 · 义务](行为规范002.lean#L1002) · [第 24 条 · 条件禁止](条文补录402.lean#L15) · [第 25 条 · 责令事项核对](条文补录2601.lean#L250) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 27 条 · 同版引条前件](条文补录10201.lean#L552) · [第 28 条 · 同版引款前件](条文补录10201.lean#L570) · [第 29 条 · 责令事项核对](条文补录2601.lean#L264) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 32 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 33 条 · 何时开始施行](条文补录002.lean#L1189) |
| [广州市水域市容环境卫生管理条例](原文/广州市水域市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 5 条 · 义务](行为规范002.lean#L1098) · [第 6 条 · 义务](行为规范002.lean#L1102) · [第 7 条 · 义务](行为规范002.lean#L1106) · [第 8 条 · 义务](行为规范002.lean#L1110) · [第 9 条 · 工作日数余量](条文补录002.lean#L1392) · [第 10 条 · 义务](行为规范002.lean#L1114) · [第 11 条 · 依规办理核对](条文补录3801.lean#L166) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 13 条 · 分项义务](条文补录302.lean#L30) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 15 条 · 义务](行为规范002.lean#L1118) · [第 16 条 · 义务](行为规范002.lean#L1122) · [第 17 条 · 义务](行为规范002.lean#L1126) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L266) · [第 19 条 · 阶段禁止](条文补录501.lean#L496) · [第 20 条 · 并列义务](条文补录402.lean#L106) · [第 21 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 22 条 · 日数余量](条文补录002.lean#L1407) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 25 条 · 清单义务适用](条文补录2001.lean#L265) · [第 26 条 · 日数余量](条文补录002.lean#L1429) · [第 27 条 · 分项禁止](条文补录302.lean#L52) · [第 28 条 · 义务与禁止](条文补录601.lean#L1028) · [第 29 条 · 普遍禁止](条文补录701.lean#L313) · [第 30 条 · 清单禁止适用](条文补录2001.lean#L279) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 32 条 · 义务](行为规范002.lean#L1130) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L1143) · [第 34 条 · 义务](行为规范002.lean#L1134) · [第 35 条 · 条件义务](条文补录402.lean#L119) · [第 36 条 · 义务](行为规范002.lean#L1138) · [第 37 条 · 条件禁止](条文补录402.lean#L132) · [第 38 条 · 日数余量](条文补录002.lean#L1443) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 40 条 · 罚款区间](条文补录002.lean#L1457) · [第 41 条 · 罚款区间](数值规则.lean#L784) · [第 42 条 · 罚款区间](条文补录002.lean#L1470) · [第 43 条 · 同版引条前件](条文补录10201.lean#L606) · [第 44 条 · 罚款区间](条文补录002.lean#L1485) · [第 45 条 · 罚款区间](条文补录002.lean#L1499) · [第 46 条 · 罚款区间](条文补录002.lean#L1516) · [第 47 条 · 罚款区间](条文补录002.lean#L1529) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 50 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 51 条 · 何时开始施行](条文补录14201.lean#L420) |
| [广州市流溪河流域保护条例](原文/广州市流溪河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158) | 68 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 4 条 · 原则适用核对](条文补录3801.lean#L180) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 6 条 · 主体许可行为](条文补录901.lean#L792) · [第 7 条 · 分项义务](条文补录302.lean#L72) · [第 8 条 · 义务](行为规范003.lean#L12) · [第 9 条 · 义务](行为规范003.lean#L16) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 11 条 · 加强工作](条文补录1701.lean#L324) · [第 12 条 · 义务](行为规范003.lean#L20) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 14 条 · 配合职责核对](条文补录2801.lean#L572) · [第 15 条 · 日数余量](条文补录002.lean#L1549) · [第 16 条 · 义务](行为规范003.lean#L24) · [第 17 条 · 义务](行为规范003.lean#L28) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 19 条 · 任一情形](条文补录002.lean#L1563) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 21 条 · 符合要求核对](条文补录3801.lean#L194) · [第 22 条 · 符合要求核对](条文补录3801.lean#L208) · [第 23 条 · 并列义务](条文补录402.lean#L145) · [第 24 条 · 义务](行为规范003.lean#L32) · [第 25 条 · 义务](行为规范003.lean#L36) · [第 26 条 · 条件许可行为](条文补录901.lean#L805) · [第 27 条 · 并列义务](条文补录402.lean#L158) · [第 28 条 · 义务](行为规范003.lean#L40) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 30 条 · 并列义务](条文补录402.lean#L171) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 32 条 · 义务](行为规范003.lean#L44) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 35 条 · 条件义务](条文补录402.lean#L184) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 37 条 · 义务](行为规范003.lean#L48) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 39 条 · 并列义务](条文补录402.lean#L197) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 41 条 · 直接负责事项](条文补录801.lean#L626) · [第 42 条 · 义务](行为规范003.lean#L52) · [第 43 条 · 行动优先性核对](条文补录2501.lean#L325) · [第 44 条 · 义务](行为规范003.lean#L56) · [第 45 条 · 登记备案要求](条文补录2401.lean#L180) · [第 46 条 · 义务](行为规范003.lean#L60) · [第 47 条 · 禁止事项正反记录核对](条文补录9701.lean#L832) · [第 48 条 · 并列三项任务](条文补录1101.lean#L1469) · [第 49 条 · 禁止事项明示除外核对](条文补录8601.lean#L119) · [第 50 条 · 并列原则核对](条文补录1401.lean#L533) · [第 51 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 52 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 53 条 · 条件义务](条文补录402.lean#L210) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 55 条 · 分项禁止](条文补录302.lean#L95) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 58 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 59 条 · 罚款区间](数值规则.lean#L797) · [第 60 条 · 罚款区间](条文补录002.lean#L1579) · [第 61 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L30) · [第 62 条 · 罚款区间](条文补录002.lean#L1592) · [第 63 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 64 条 · 同版引款前件](条文补录10201.lean#L624) · [第 65 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 66 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 67 条 · 在字限定与同案行为核对](条文补录8101.lean#L281) · [第 68 条 · 何时开始施行](条文补录14201.lean#L434) |
| [广州市消防规定](原文/广州市消防规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录302.lean#L116) · [第 3 条 · 直接负责事项](条文补录801.lean#L641) · [第 4 条 · 村居委员会职责](条文补录701.lean#L326) · [第 5 条 · 义务](行为规范003.lean#L67) · [第 6 条 · 义务](行为规范003.lean#L71) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 8 条 · 周期办理](条文补录1201.lean#L1170) · [第 9 条 · 分句条件义务](条文补录601.lean#L1041) · [第 10 条 · 分句条件义务](条文补录601.lean#L1054) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 14 条 · 数量下限](条文补录101.lean#L847) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 16 条 · 分句条件义务](条文补录601.lean#L1067) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 18 条 · 分句条件义务](条文补录601.lean#L1080) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 22 条 · 层级履行核对](条文补录4701.lean#L373) · [第 23 条 · 并列义务](条文补录402.lean#L223) · [第 24 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1521) · [第 27 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L104) · [第 28 条 · 限期指令核对](条文补录2601.lean#L292) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L585) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L1156) · [第 31 条 · 义务](行为规范003.lean#L75) · [第 32 条 · 义务](行为规范003.lean#L79) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 34 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1169) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 37 条 · 罚款区间](数值规则.lean#L810) · [第 38 条 · 罚款区间](条文补录002.lean#L1605) · [第 39 条 · 罚款区间](条文补录002.lean#L1623) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 41 条 · 何时开始施行](条文补录002.lean#L1639) |
| [广州市燃气管理条例](原文/广州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录14806.lean#L12) · [第 2 条 · 加强工作](条文补录1701.lean#L337) · [第 3 条 · 直接负责事项](条文补录801.lean#L671) · [第 4 条 · 义务](行为规范003.lean#L137) · [第 5 条 · 义务](行为规范003.lean#L141) · [第 6 条 · 并列行为核对](条文补录2301.lean#L418) · [第 7 条 · 义务](行为规范003.lean#L145) · [第 8 条 · 通知告知要求](条文补录2401.lean#L193) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 10 条 · 工作日数余量](条文补录002.lean#L1795) · [第 11 条 · 期限余量](数值规则.lean#L850) · [第 12 条 · 直接负责事项](条文补录801.lean#L686) · [第 13 条 · 工作日数余量](条文补录002.lean#L1809) · [第 14 条 · 普遍禁止](条文补录701.lean#L352) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 16 条 · 并列义务](条文补录402.lean#L288) · [第 17 条 · 工作日数余量](条文补录002.lean#L1823) · [第 18 条 · 工作日数余量](条文补录002.lean#L1842) · [第 19 条 · 并列行为核对](条文补录2301.lean#L432) · [第 20 条 · 条件义务](条文补录402.lean#L301) · [第 21 条 · 义务](行为规范003.lean#L149) · [第 22 条 · 义务](行为规范003.lean#L153) · [第 23 条 · 可选行为记录](条文补录9901.lean#L202) · [第 24 条 · 条件义务](条文补录402.lean#L314) · [第 25 条 · 规定要求核对](条文补录1401.lean#L572) · [第 26 条 · 义务](行为规范003.lean#L157) · [第 27 条 · 条件义务](条文补录402.lean#L327) · [第 28 条 · 分项禁止](条文补录302.lean#L188) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 30 条 · 分项义务](条文补录302.lean#L209) · [第 31 条 · 任一情形](条文补录002.lean#L1856) · [第 32 条 · 义务](行为规范003.lean#L161) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 34 条 · 义务](行为规范003.lean#L165) · [第 35 条 · 工作日数余量](条文补录002.lean#L1873) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L1145) · [第 37 条 · 义务](行为规范003.lean#L169) · [第 38 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 39 条 · 义务](行为规范003.lean#L173) · [第 40 条 · 义务与禁止](条文补录601.lean#L1158) · [第 41 条 · 罚款区间](条文补录002.lean#L1887) · [第 42 条 · 罚款上限](条文补录101.lean#L894) · [第 43 条 · 罚款区间](条文补录002.lean#L1903) · [第 44 条 · 罚款区间](条文补录002.lean#L1918) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 46 条 · 何时开始施行](条文补录002.lean#L1931) |
| [广州市物业小区电动汽车充电设施建设管理规定](原文/广州市物业小区电动汽车充电设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录302.lean#L230) · [第 3 条 · 并列三项任务](条文补录1101.lean#L1560) · [第 4 条 · 直接负责事项](条文补录801.lean#L701) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L136) · [第 6 条 · 分句条件义务](条文补录601.lean#L1171) · [第 7 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L28) · [第 8 条 · 工作日数余量](条文补录002.lean#L1944) · [第 9 条 · 阶段义务](条文补录501.lean#L522) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 11 条 · 分句条件义务](条文补录601.lean#L1184) · [第 12 条 · 义务](行为规范003.lean#L180) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 14 条 · 义务](行为规范003.lean#L184) · [第 15 条 · 义务](行为规范003.lean#L188) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 17 条 · 罚款区间](条文补录002.lean#L1959) · [第 18 条 · 罚款区间](数值规则.lean#L865) · [第 19 条 · 何时开始施行](条文补录002.lean#L1972) |
| [广州市物业管理条例](原文/广州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a) | 110 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录302.lean#L247) · [第 3 条 · 加强工作](条文补录1701.lean#L350) · [第 4 条 · 分项义务](条文补录302.lean#L264) · [第 5 条 · 分项义务](条文补录302.lean#L288) · [第 6 条 · 职责分工事项](条文补录801.lean#L716) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1586) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 11 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 12 条 · 阶段义务](条文补录501.lean#L535) · [第 13 条 · 日数余量](条文补录002.lean#L1985) · [第 14 条 · 日数余量](条文补录002.lean#L2000) · [第 15 条 · 阶段义务](条文补录501.lean#L548) · [第 16 条 · 义务](行为规范003.lean#L195) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 21 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 22 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 24 条 · 日数余量](条文补录002.lean#L2014) · [第 25 条 · 任一情形](条文补录002.lean#L2032) · [第 26 条 · 日数余量](条文补录002.lean#L2050) · [第 27 条 · 日数余量](条文补录002.lean#L2066) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 29 条 · 主体许可行为](条文补录901.lean#L818) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 31 条 · 义务](行为规范003.lean#L199) · [第 32 条 · 日数余量](条文补录002.lean#L2082) · [第 33 条 · 日数余量](条文补录002.lean#L2099) · [第 34 条 · 日数余量](条文补录002.lean#L2115) · [第 35 条 · 分项义务](条文补录302.lean#L310) · [第 36 条 · 符合要求核对](条文补录3801.lean#L222) · [第 37 条 · 日数余量](条文补录002.lean#L2129) · [第 38 条 · 日数余量](条文补录002.lean#L2145) · [第 39 条 · 日数余量](条文补录002.lean#L2160) · [第 40 条 · 日数余量](条文补录002.lean#L2180) · [第 41 条 · 日数余量](条文补录002.lean#L2196) · [第 42 条 · 分项禁止](条文补录302.lean#L336) · [第 43 条 · 列举情形之一](条文补录302.lean#L361) · [第 44 条 · 列举情形之一](条文补录302.lean#L382) · [第 45 条 · 日数余量](条文补录002.lean#L2219) · [第 46 条 · 普遍禁止](条文补录701.lean#L365) · [第 47 条 · 日数余量](条文补录002.lean#L2234) · [第 48 条 · 分项义务](条文补录302.lean#L403) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 50 条 · 数量下限](条文补录101.lean#L908) · [第 51 条 · 任一情形](条文补录002.lean#L2252) · [第 52 条 · 期限余量](数值规则.lean#L878) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L353) · [第 54 条 · 日数余量](条文补录002.lean#L2268) · [第 55 条 · 并列行为核对](条文补录2301.lean#L446) · [第 56 条 · 日数余量](条文补录002.lean#L2283) · [第 57 条 · 分项义务](条文补录302.lean#L423) · [第 58 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 59 条 · 义务](行为规范003.lean#L203) · [第 60 条 · 日数余量](条文补录002.lean#L2298) · [第 61 条 · 义务](行为规范003.lean#L207) · [第 62 条 · 禁止](行为规范003.lean#L211) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 64 条 · 日数余量](条文补录002.lean#L2312) · [第 65 条 · 分项义务](条文补录302.lean#L446) · [第 66 条 · 主体许可行为](条文补录901.lean#L831) · [第 67 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L66) · [第 68 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 69 条 · 会同办理](条文补录1201.lean#L1222) · [第 70 条 · 日数余量](条文补录002.lean#L2326) · [第 71 条 · 分项义务](条文补录302.lean#L467) · [第 72 条 · 义务](行为规范003.lean#L215) · [第 73 条 · 日数余量](条文补录002.lean#L2341) · [第 74 条 · 并列义务](条文补录402.lean#L340) · [第 75 条 · 阶段义务](条文补录501.lean#L561) · [第 76 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 77 条 · 日数余量](条文补录002.lean#L2355) · [第 78 条 · 日数余量](条文补录002.lean#L2370) · [第 79 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 80 条 · 数量上限](条文补录101.lean#L921) · [第 81 条 · 义务](行为规范003.lean#L219) · [第 82 条 · 日数余量](条文补录002.lean#L2393) · [第 83 条 · 条件义务](条文补录402.lean#L353) · [第 84 条 · 条件义务](条文补录402.lean#L366) · [第 85 条 · 必经手续要求](条文补录3501.lean#L27) · [第 86 条 · 分项禁止](条文补录302.lean#L486) · [第 87 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 88 条 · 条件义务](条文补录402.lean#L379) · [第 89 条 · 禁止行为](条文补录002.lean#L2408) · [第 90 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 91 条 · 条件义务](条文补录402.lean#L392) · [第 92 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 93 条 · 条件许可行为](条文补录901.lean#L844) · [第 94 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 95 条 · 日数余量](条文补录002.lean#L2426) · [第 96 条 · 禁止事项正反记录核对](条文补录9701.lean#L852) · [第 97 条 · 日数余量](条文补录002.lean#L2442) · [第 98 条 · 任一情形](条文补录002.lean#L2457) · [第 99 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 100 条 · 罚款区间](条文补录002.lean#L2479) · [第 101 条 · 任一情形](条文补录002.lean#L2493) · [第 102 条 · 罚款区间](条文补录002.lean#L2508) · [第 103 条 · 罚款区间](条文补录002.lean#L2523) · [第 104 条 · 任一情形](条文补录002.lean#L2537) · [第 105 条 · 罚款区间](条文补录002.lean#L2553) · [第 106 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 107 条 · 罚款区间](条文补录002.lean#L2566) · [第 108 条 · 罚款区间](条文补录002.lean#L2581) · [第 109 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 110 条 · 何时开始施行](条文补录14201.lean#L462) |
| [广州市生态公益林条例](原文/广州市生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 地域和事项](条文补录302.lean#L508) · [第 4 条 · 并列原则核对](条文补录1401.lean#L585) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 鼓励事项](条文补录1501.lean#L474) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 8 条 · 义务](行为规范003.lean#L226) · [第 9 条 · 分项义务](条文补录302.lean#L524) · [第 10 条 · 数量下限](条文补录101.lean#L935) · [第 11 条 · 数量下限](条文补录101.lean#L946) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 13 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 15 条 · 分句条件义务](条文补录601.lean#L1197) · [第 16 条 · 登记备案要求](条文补录2401.lean#L206) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 18 条 · 社会公开](条文补录1201.lean#L1235) · [第 19 条 · 分项义务](条文补录302.lean#L548) · [第 20 条 · 配合职责核对](条文补录2801.lean#L611) · [第 21 条 · 普遍禁止](条文补录701.lean#L378) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 23 条 · 禁止行为](条文补录002.lean#L2596) · [第 24 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L1248) · [第 26 条 · 制定编制主体](条文补录2201.lean#L389) · [第 27 条 · 数量下限](条文补录101.lean#L960) · [第 28 条 · 周期办理](条文补录1201.lean#L1261) · [第 29 条 · 加强工作](条文补录1701.lean#L363) · [第 30 条 · 同版引条前件](条文补录10201.lean#L642) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L371) · [第 32 条 · 罚款区间](数值规则.lean#L893) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 34 条 · 按参照援引核对办理](条文补录9401.lean#L259) · [第 35 条 · 可选行为记录](条文补录9901.lean#L221) · [第 36 条 · 术语与末尾属类同一对象核对](条文补录14817.lean#L11) · [第 37 条 · 何时开始施行](条文补录14201.lean#L476) |
| [广州市生态环境保护条例](原文/广州市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录302.lean#L571) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L154) · [第 5 条 · 加强工作](条文补录1701.lean#L376) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 7 条 · 并列义务](条文补录402.lean#L405) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 9 条 · 分句前提与独立行权核查](条文补录19701.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 11 条 · 义务](行为规范003.lean#L233) · [第 12 条 · 义务](行为规范003.lean#L237) · [第 13 条 · 义务](行为规范003.lean#L241) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L362) · [第 15 条 · 鼓励事项](条文补录1501.lean#L488) · [第 16 条 · 并列四项任务](条文补录1101.lean#L1599) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L624) · [第 21 条 · 义务](行为规范003.lean#L245) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1625) · [第 23 条 · 义务](行为规范003.lean#L249) · [第 24 条 · 期限余量](数值规则.lean#L911) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 26 条 · 义务](行为规范003.lean#L253) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1638) · [第 28 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 30 条 · 义务](行为规范003.lean#L257) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 33 条 · 义务](行为规范003.lean#L261) · [第 34 条 · 可选行为及其限定核对](条文补录7601.lean#L476) · [第 35 条 · 法律法规转致](条文补录1001.lean#L741) · [第 36 条 · 分句条件义务](条文补录601.lean#L1210) · [第 37 条 · 政策表述与资格](条文补录1901.lean#L545) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 39 条 · 主体许可行为](条文补录901.lean#L857) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 41 条 · 条件义务](条文补录402.lean#L418) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 43 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 44 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 45 条 · 义务](行为规范003.lean#L265) · [第 46 条 · 条件义务](条文补录402.lean#L431) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L1223) · [第 48 条 · 并列义务](条文补录402.lean#L444) · [第 49 条 · 义务](行为规范003.lean#L269) · [第 50 条 · 义务](行为规范003.lean#L273) · [第 51 条 · 条件义务](条文补录402.lean#L457) · [第 52 条 · 制定编制主体](条文补录2201.lean#L402) · [第 53 条 · 列举情形之一](条文补录302.lean#L587) · [第 54 条 · 义务](行为规范003.lean#L277) · [第 55 条 · 义务](行为规范003.lean#L281) · [第 56 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 57 条 · 任一情形](条文补录002.lean#L2615) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 59 条 · 任一情形](条文补录002.lean#L2630) · [第 60 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 61 条 · 责令事项核对](条文补录2601.lean#L306) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 64 条 · 何时开始施行](条文补录003.lean#L14) |
| [广州市生活垃圾分类管理条例](原文/广州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1677) · [第 6 条 · 直接负责事项](条文补录801.lean#L746) · [第 7 条 · 村居委员会职责](条文补录701.lean#L391) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1690) · [第 9 条 · 义务](行为规范003.lean#L288) · [第 10 条 · 义务](行为规范003.lean#L292) · [第 11 条 · 义务](行为规范003.lean#L296) · [第 12 条 · 义务](行为规范003.lean#L300) · [第 13 条 · 义务](行为规范003.lean#L304) · [第 14 条 · 分句条件义务](条文补录601.lean#L1236) · [第 15 条 · 分项义务](条文补录302.lean#L606) · [第 16 条 · 义务](行为规范003.lean#L308) · [第 17 条 · 将字限定与同案行为核对](条文补录8101.lean#L296) · [第 18 条 · 义务](行为规范003.lean#L312) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 20 条 · 机构身份与可选事项记录](条文补录13401.lean#L172) · [第 21 条 · 条件义务](条文补录402.lean#L470) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 24 条 · 义务](行为规范003.lean#L316) · [第 25 条 · 数量上限](条文补录101.lean#L975) · [第 26 条 · 义务](行为规范003.lean#L320) · [第 27 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L471) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L493) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 30 条 · 会同办理](条文补录1201.lean#L1274) · [第 31 条 · 标准规范核对](条文补录1401.lean#L598) · [第 32 条 · 分项义务](条文补录302.lean#L628) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 35 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 39 条 · 鼓励事项](条文补录1501.lean#L502) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 41 条 · 义务](行为规范003.lean#L324) · [第 42 条 · 明示途径核对](条文补录2701.lean#L415) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 45 条 · 义务](行为规范003.lean#L328) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 47 条 · 制定编制主体](条文补录2201.lean#L415) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L1195) · [第 49 条 · 义务](行为规范003.lean#L332) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L1287) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 52 条 · 报告报送要求](条文补录2401.lean#L219) · [第 53 条 · 义务](行为规范003.lean#L336) · [第 54 条 · 义务](行为规范003.lean#L340) · [第 55 条 · 任一情形](条文补录003.lean#L27) · [第 56 条 · 罚款区间](条文补录003.lean#L52) · [第 57 条 · 罚款区间](条文补录003.lean#L67) · [第 58 条 · 罚款区间](条文补录003.lean#L80) · [第 59 条 · 罚款区间](条文补录003.lean#L98) · [第 60 条 · 罚款区间](条文补录003.lean#L116) · [第 61 条 · 罚款区间](条文补录003.lean#L129) · [第 62 条 · 罚款区间](数值规则.lean#L924) · [第 63 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 64 条 · 何时开始施行](条文补录14201.lean#L490) |
| [广州市矛盾纠纷多元化解条例](原文/广州市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 并列原则核对](条文补录1401.lean#L624) · [第 3 条 · 直接负责事项](条文补录801.lean#L776) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 6 条 · 并列四项任务](条文补录1101.lean#L1755) · [第 7 条 · 村居委员会职责](条文补录701.lean#L404) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L1234) · [第 9 条 · 加强工作](条文补录1701.lean#L389) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 11 条 · 可选行为记录](条文补录9901.lean#L240) · [第 12 条 · 结合特定情况办理](条文补录1801.lean#L545) · [第 13 条 · 义务](行为规范003.lean#L408) · [第 14 条 · 义务](行为规范003.lean#L412) · [第 15 条 · 义务](行为规范003.lean#L416) · [第 16 条 · 义务](行为规范003.lean#L420) · [第 17 条 · 主体许可行为](条文补录901.lean#L870) · [第 18 条 · 引导职责核对](条文补录2801.lean#L637) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 20 条 · 义务](行为规范003.lean#L424) · [第 21 条 · 阶段禁止](条文补录501.lean#L587) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1247) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 25 条 · 办理管理主体](条文补录2201.lean#L441) · [第 26 条 · 条件义务](条文补录402.lean#L522) · [第 27 条 · 及时办理](条文补录1201.lean#L1326) · [第 28 条 · 及时办理](条文补录1201.lean#L1339) · [第 29 条 · 义务](行为规范003.lean#L428) · [第 30 条 · 义务](行为规范003.lean#L432) · [第 31 条 · 条件义务](条文补录402.lean#L535) · [第 32 条 · 义务](行为规范003.lean#L436) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 34 条 · 义务](行为规范003.lean#L440) · [第 35 条 · 义务](行为规范003.lean#L444) · [第 36 条 · 适用语境与履行义务](条文补录14601.lean#L79) · [第 37 条 · 义务](行为规范003.lean#L448) · [第 38 条 · 义务](行为规范003.lean#L452) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 41 条 · 何时开始施行](条文补录003.lean#L473) |
| [广州市社会工作服务条例](原文/广州市社会工作服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247) | 47 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录302.lean#L756) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1260) · [第 6 条 · 直接负责事项](条文补录801.lean#L821) · [第 7 条 · 条件禁止](条文补录402.lean#L587) · [第 8 条 · 期限余量](数值规则.lean#L994) · [第 9 条 · 禁止行为](条文补录003.lean#L542) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L341) · [第 11 条 · 义务](行为规范003.lean#L498) · [第 12 条 · 数量下限](条文补录101.lean#L1136) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 14 条 · 义务](行为规范003.lean#L502) · [第 15 条 · 义务](行为规范003.lean#L506) · [第 16 条 · 禁止行为](条文补录003.lean#L560) · [第 17 条 · 义务](行为规范003.lean#L510) · [第 18 条 · 义务](行为规范003.lean#L514) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 20 条 · 义务](行为规范003.lean#L518) · [第 21 条 · 分句条件义务](条文补录601.lean#L1353) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 23 条 · 条件义务](条文补录402.lean#L600) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L390) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 26 条 · 义务](行为规范003.lean#L522) · [第 27 条 · 阶段义务](条文补录501.lean#L613) · [第 28 条 · 两项禁止](条文补录601.lean#L1366) · [第 29 条 · 加强工作](条文补录1701.lean#L415) · [第 30 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 31 条 · 条件义务](条文补录402.lean#L613) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 33 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L98) · [第 34 条 · 义务限定核对·用途限定](条文补录10001.lean#L201) · [第 35 条 · 义务](行为规范003.lean#L526) · [第 36 条 · 层级履行核对](条文补录4701.lean#L403) · [第 37 条 · 明示途径核对](条文补录2701.lean#L441) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 39 条 · 义务](行为规范003.lean#L530) · [第 40 条 · 并列义务](条文补录402.lean#L626) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 43 条 · 同版引条前件](条文补录10201.lean#L696) · [第 44 条 · 罚款区间](条文补录003.lean#L578) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 47 条 · 何时开始施行](条文补录003.lean#L592) |
| [广州市职业教育促进条例](原文/广州市职业教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336) | 21 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 3 条 · 直接负责事项](条文补录801.lean#L881) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 5 条 · 义务](行为规范003.lean#L579) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 7 条 · 会同办理](条文补录1201.lean#L1430) · [第 8 条 · 会同办理](条文补录1201.lean#L1443) · [第 9 条 · 并列两项任务](条文补录1102.lean#L182) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L1351) · [第 11 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L1364) · [第 13 条 · 层级履行核对](条文补录4701.lean#L523) · [第 14 条 · 义务](行为规范003.lean#L583) · [第 15 条 · 推动职责核对](条文补录2801.lean#L728) · [第 16 条 · 并列两项任务](条文补录1102.lean#L195) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 18 条 · 及时办理](条文补录1201.lean#L1456) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 20 条 · 罚款区间](数值规则.lean#L1037) · [第 21 条 · 何时开始施行](条文补录003.lean#L1022) |
| [广州市违法建设查处条例](原文/广州市违法建设查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L266) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 4 条 · 义务](行为规范003.lean#L590) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 6 条 · 工作日数余量](条文补录003.lean#L1035) · [第 7 条 · 条件义务](条文补录402.lean#L769) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1390) · [第 9 条 · 义务](行为规范003.lean#L594) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L326) · [第 11 条 · 立即办理](条文补录1201.lean#L1469) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1444) · [第 13 条 · 机构身份与禁止事项记录](条文补录13401.lean#L190) · [第 14 条 · 义务](行为规范003.lean#L598) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 16 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L192) · [第 17 条 · 罚款区间](条文补录003.lean#L1048) · [第 18 条 · 完整前件与应办分支](条文补录13201.lean#L181) · [第 19 条 · 并列依据核对](条文补录2301.lean#L516) · [第 20 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 21 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 22 条 · 主体许可行为](条文补录901.lean#L935) · [第 23 条 · 日数余量](条文补录003.lean#L1061) · [第 24 条 · 工作日数余量](条文补录003.lean#L1076) · [第 25 条 · 工作日数余量](条文补录003.lean#L1092) · [第 26 条 · 期限余量](数值规则.lean#L1050) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 28 条 · 按项核对择一事由](条文补录9301.lean#L369) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 33 条 · 何时开始施行](条文补录003.lean#L1111) |
| [广州市非机动车和摩托车管理规定](原文/广州市非机动车和摩托车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地域和事项](条文补录302.lean#L860) · [第 3 条 · 直接负责事项](条文补录801.lean#L926) · [第 4 条 · 并列义务](条文补录402.lean#L821) · [第 5 条 · 义务](行为规范003.lean#L627) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1416) · [第 8 条 · 分项义务](条文补录302.lean#L876) · [第 9 条 · 提前量](条文补录101.lean#L1261) · [第 10 条 · 禁止事项明示除外核对](条文补录8601.lean#L137) · [第 11 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 12 条 · 列举禁令的行为命中](条文补录12801.lean#L63) · [第 13 条 · 制定编制主体](条文补录2201.lean#L493) · [第 14 条 · 层级履行核对](条文补录14808.lean#L43) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 16 条 · 禁止分支的明文例外](条文补录11501.lean#L66) · [第 17 条 · 分项禁止](条文补录302.lean#L898) · [第 18 条 · 禁止事项明示除外核对](条文补录8601.lean#L155) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 20 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L1505) · [第 22 条 · 制定编制主体](条文补录2201.lean#L506) · [第 23 条 · 年满周岁](条文补录101.lean#L1279) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 25 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 26 条 · 工作日数余量](条文补录003.lean#L1221) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L317) · [第 28 条 · 期限余量](数值规则.lean#L1112) · [第 29 条 · 两项禁止](条文补录601.lean#L1470) · [第 30 条 · 日数余量](条文补录003.lean#L1239) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 32 条 · 鼓励事项](条文补录1501.lean#L600) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 34 条 · 层级权限核对](条文补录4701.lean#L538) · [第 35 条 · 分句条件义务](条文补录601.lean#L1483) · [第 36 条 · 阶段义务](条文补录501.lean#L665) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 38 条 · 罚款区间](条文补录003.lean#L1254) · [第 39 条 · 条件义务](条文补录402.lean#L834) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L515) · [第 41 条 · 罚款区间](条文补录003.lean#L1267) · [第 42 条 · 任一情形](条文补录003.lean#L1280) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 44 条 · 倍数罚款](条文补录101.lean#L1294) · [第 45 条 · 罚款区间](条文补录003.lean#L1299) · [第 46 条 · 罚款区间](条文补录003.lean#L1313) · [第 47 条 · 罚款区间](条文补录003.lean#L1326) · [第 48 条 · 条件义务](条文补录402.lean#L847) · [第 49 条 · 罚款区间](条文补录003.lean#L1340) · [第 50 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 51 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L473) · [第 53 条 · 本地文件明列的不适用事项](条文补录23901.lean#L11) · [第 54 条 · 何时开始施行](条文补录14201.lean#L563) |
| [广州市餐饮场所污染防治规定](原文/广州市餐饮场所污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 加强工作](条文补录1701.lean#L441) · [第 4 条 · 职责分工事项](条文补录801.lean#L941) · [第 5 条 · 并列四项任务](条文补录1102.lean#L208) · [第 6 条 · 义务](行为规范003.lean#L677) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L741) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 10 条 · 另有规定援引核对](条文补录8001.lean#L356) · [第 11 条 · 义务](行为规范003.lean#L681) · [第 12 条 · 条件义务](条文补录402.lean#L860) · [第 13 条 · 及时办理](条文补录1201.lean#L1495) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 16 条 · 义务](行为规范003.lean#L685) · [第 17 条 · 数量下限](条文补录101.lean#L1327) · [第 18 条 · 义务](行为规范003.lean#L689) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 20 条 · 数量下限](条文补录101.lean#L1339) · [第 21 条 · 义务](行为规范003.lean#L693) · [第 22 条 · 义务](行为规范003.lean#L697) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L1509) · [第 24 条 · 同版引条前件](条文补录10201.lean#L714) · [第 25 条 · 同版引款前件](条文补录10201.lean#L732) · [第 26 条 · 同版引款前件](条文补录10201.lean#L750) · [第 27 条 · 同版引条前件](条文补录10201.lean#L768) · [第 28 条 · 同版引款前件](条文补录10201.lean#L786) · [第 29 条 · 任一情形](条文补录003.lean#L1368) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 31 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 32 条 · 何时开始施行](条文补录003.lean#L1384) |
| [广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政审批和备案事项的决定](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政审批和备案事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017414f8bd346516) | 待核 | [原文第 26 行](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政审批和备案事项的决定.md?plain=1#L26) · [节选 · 工作要求](条文节选.lean#L8) |
| [广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项的决定](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287eab85391c) | 待核 | [原文第 26 行](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项的决定.md?plain=1#L26) · [节选 · 工作要求](条文节选.lean#L33) |
| [广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项（第二批）的决定](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项（第二批）的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287eb3983921) | 待核 | [原文第 26 行](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项（第二批）的决定.md?plain=1#L26) · [节选 · 本批取消许可数量](条文节选.lean#L58) |
| [广州市增城经济技术开发区条例](原文/广州市增城经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f94d809505ed) | 待核 | [原文第 71 行](原文/广州市增城经济技术开发区条例.md?plain=1#L71) · [节选 · 行为要求](条文节选.lean#L77) |
| [广州市志愿服务规定](原文/广州市志愿服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860715cc0320f2) | 待核 | [原文第 26 行](原文/广州市志愿服务规定.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L102) |
| [广州市文明行为促进条例](原文/广州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b20174a02b03240702) | 待核 | [原文第 24 行](原文/广州市文明行为促进条例.md?plain=1#L24) · [节选 · 适用范围](条文节选.lean#L122) |
| [广州市母乳喂养促进条例](原文/广州市母乳喂养促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741fcafc7770f8) | 待核 | [原文第 25 行](原文/广州市母乳喂养促进条例.md?plain=1#L25) · [节选 · 适用范围](条文节选.lean#L142) |
| [广州市水上治安管理条例](原文/广州市水上治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855c8a61527) | 待核 | [原文第 41 行](原文/广州市水上治安管理条例.md?plain=1#L41) · [节选 · 适用范围](条文节选.lean#L162) |
| [广州市社会急救医疗管理条例](原文/广州市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186733fe7a7020f) | 待核 | [原文第 49 行](原文/广州市社会急救医疗管理条例.md?plain=1#L49) · [节选 · 适用范围](条文节选.lean#L182) |
| [广州市青年创新创业促进条例](原文/广州市青年创新创业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf0186071b644f2812) | 待核 | [原文第 26 行](原文/广州市青年创新创业促进条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L202) |
