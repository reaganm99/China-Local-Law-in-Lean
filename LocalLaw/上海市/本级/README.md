# 上海市地方性法规

[返回上海市](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 234 件**　共归档 234 件，其中 7 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 10,862 / 10,862 个可计条号，其中 10,636 条涉及具体规则，另有 226 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [上海市不动产登记若干规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10)

索引公布日 2020-11-27，施行日 2021-03-01。

> 第四条　不动产登记包括不动产首次登记、变更登记、转移登记、注销登记、更正登记、异议登记、预告登记、查封登记等。

[第 4 条 · 列举登记类型 · 查看 Lean 形式化](上海市不动产登记若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举登记类型。首次、变更、转移、注销、更正、异议、预告、查封登记均属于列举的不动产登记类型。 -/
def isEnumeratedRegistration4 (initial modification transfer cancellation correction objection advance seizure : Bool) : Bool :=
  initial || modification || transfer || cancellation || correction || objection || advance || seizure

theorem isEnumeratedRegistration4Positive : isEnumeratedRegistration4 false false false false false false false true = true := rfl
example : isEnumeratedRegistration4 false false false false false false false true = true := rfl
example : isEnumeratedRegistration4 false false false false false false false false = false := rfl
```

</details>

> 第二十条　因风貌保护、建筑保护等需要，在国有建设用地划拨决定书或者出让合同中明确应当予以保留的房屋，当事人可以在申请建设用地使用权首次登记时一并申请房屋所有权首次登记，也可以与该国有建设用地上其他新建房屋一并申请房屋所有权首次登记，并在不动产登记簿中注明相关事实。

[第 20 条 · 全文 · 查看 Lean 形式化](上海市不动产登记若干规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。因保护需要，划拨决定书或出让合同明确保留的房屋可随用地首次登记或其他新建房屋首次登记一并申请，登记簿须注明相关事实。 -/
def canFileTogether20 (protectedNeed reservedByAllocation reservedByContract initialLandRegistration initialNewHouseRegistration : Bool) : Bool :=
  protectedNeed && (reservedByAllocation || reservedByContract) && (initialLandRegistration || initialNewHouseRegistration)

theorem canFileTogether20Positive : canFileTogether20 true false true true false = true := rfl
example : canFileTogether20 true false true true false = true := rfl
example : canFileTogether20 true false true false false = false := rfl
def mustRecordPreservation20 (coveredRegistration : Bool) (factNoted : Bool) : Bool :=
  !coveredRegistration || factNoted
example : mustRecordPreservation20 true true = true := rfl
example : mustRecordPreservation20 true false = false := rfl
```

</details>

### [上海市中医药条例](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0)

索引公布日 2021-03-24，施行日 2021-05-01。

> 第十三条　市、区人民政府应当将中医医疗机构建设纳入医疗机构设置等卫生健康相关规划，根据区域功能、人口分布、健康服务需求等因素，举办数量相当、规模适宜的中医医疗机构。各区行政区域内政府举办的独立的中医类医院不少于一所。
> 合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药管理部门的意见。

[第 13 条 · 第十三条第一款的区内最低数量要求 · 查看 Lean 形式化](上海市中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第一款的区内最低数量要求。独立、政府举办的中医类医院按区计数，每区至少一所 -/
def meetsDistrictHospitalMinimum (eligibleHospitals : Nat) : Prop :=
  1 ≤ eligibleHospitals

theorem minimumDistrictHospitalsPreserved (count added : Nat)
    (h : meetsDistrictHospitalMinimum count) :
    meetsDistrictHospitalMinimum (count + added) := by
  exact Nat.le_trans h (Nat.le_add_right count added)

example : meetsDistrictHospitalMinimum 1 := by
  unfold meetsDistrictHospitalMinimum
  decide

example : ¬ meetsDistrictHospitalMinimum 0 := by
  unfold meetsDistrictHospitalMinimum
  decide
```

</details>

> 第十四条　政府举办的综合医院、妇幼保健机构、社区卫生服务中心以及传染病等专科医院，应当将中医药学科建设和人才发展纳入医疗机构整体规划，设置中医药科室，建立中西医协同机制，开展跨医院、跨专业的医疗服务和研究。

[第 14 条 · 行政组织 · 查看 Lean 形式化](上海市中医药条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政组织。法定公立机构须将中医药纳入规划，设科室并建立协同机制。 -/
def tcmInstitutionOrganization14 (governmentHospitalOrHealthCenter planningIncludesTcm establishedDepartment cooperativeMechanism : Bool) : Bool := governmentHospitalOrHealthCenter && planningIncludesTcm && establishedDepartment && cooperativeMechanism
theorem tcmInstitutionOrganization14Positive : tcmInstitutionOrganization14 true true true true = true := rfl
example : tcmInstitutionOrganization14 true true true true = true := rfl
example : tcmInstitutionOrganization14 true true false true = false := rfl
```

</details>

> 第三十三条　本市支持医疗机构根据临床用药需要配制和使用中药制剂。医疗机构配制的中药制剂品种，应当依法取得制剂批准文号；仅应用传统工艺配制的中药制剂品种，按照规定向市药品监管部门备案后即可配制，不需要取得制剂批准文号。
> 医疗机构委托配制中药制剂的，应当委托取得药品生产许可证的药品生产企业或者取得医疗机构制剂许可证的其他医疗机构。
> 经市药品监管部门批准，医疗机构配制的中药制剂可以在指定的医疗机构之间调剂使用。

[第 33 条 · 审批备案 · 查看 Lean 形式化](上海市中医药条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审批备案。传统工艺品种按规定备案，其他法定制剂依法取得批准文号。 -/
def tcmAdministrativeApproval33 (institutionalPreparation traditionalOnly filed approvedNumber : Bool) : Bool := institutionalPreparation && ((traditionalOnly && filed) || (!traditionalOnly && approvedNumber))
theorem tcmAdministrativeApproval33Positive : tcmAdministrativeApproval33 true true true false = true := rfl
example : tcmAdministrativeApproval33 true true true false = true := rfl
example : tcmAdministrativeApproval33 true true false true = false := rfl
```

</details>

> 第四十三条　本市支持企业自主研发创新中药以及基于古代经典名方、名老中医经验方、医疗机构制剂的中药新药，运用新技术、新工艺、新剂型改进已上市中药品种，开展中医医疗器械和中药制药设备研发。

[第 43 条 · 政策扶持对象 · 查看 Lean 形式化](上海市中医药条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策扶持对象。本市支持企业开展规定的产品和设备研发工作。 -/
def tcmInnovationPolicy43 (municipalSupport eligibleEnterprise coveredDevelopmentCategory : Bool) : Bool := municipalSupport && eligibleEnterprise && coveredDevelopmentCategory
theorem tcmInnovationPolicy43Positive : tcmInnovationPolicy43 true true true = true := rfl
example : tcmInnovationPolicy43 true true true = true := rfl
example : tcmInnovationPolicy43 true false true = false := rfl
```

</details>

### [上海市中华鲟保护管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847)

索引公布日 2020-05-14，施行日 2020-06-06。

> 第十九条　实施开发利用活动或者工程建设项目可能对中华鲟产生影响的，应当按照国家有关规定编制专题论证报告，并将其纳入环境影响报告书（表）。建设单位应当按照环境影响报告书（表）落实环保措施，控制环境影响。
> 建设项目的环境影响报告书（表）未依法经审批部门审查或者未予批准的，建设单位不得开工建设。

[第 19 条 · 第十九条第二款中的建设项目开工限制 · 查看 Lean 形式化](上海市中华鲟保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第二款中的建设项目开工限制。环境影响报告书（表）未经依法审查或者未获批准时，建设单位不得开工 -/
def constructionBarred (lawfullyReviewed approved : Bool) : Bool :=
  !lawfullyReviewed || !approved

theorem construction_bar_iff_review_or_approval_missing (lawfullyReviewed approved : Bool) :
    constructionBarred lawfullyReviewed approved = true ↔
      lawfullyReviewed = false ∨ approved = false := by
  cases lawfullyReviewed <;> cases approved <;> decide

example : constructionBarred true false = true := by decide
example : constructionBarred false true = true := by decide
example : constructionBarred true true = false := by decide
```

</details>

### [上海市中小学校外实践教育促进规定](https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a)

索引公布日 2024-08-22，施行日 2024-09-01。

> 第十一条　本市对校外实践教育场所实行分级管理，推动建立校外实践教育场所资源库。
> 市教育部门会同相关部门根据市校外实践教育场所评估办法开展评估，将符合标准的场所纳入市校外实践教育场所资源库。市校外实践教育场所评估办法，由市教育部门会同相关部门另行制定。
> 区教育部门可以结合本区实际，会同相关部门制定区评估办法并开展评估，将符合标准的场所纳入区校外实践教育场所资源库。
> 市、区校外实践教育场所资源库应当向社会公布，载明场所名称、地址、联系方式、开放时间、可容纳人数等内容，并实行动态调整。

[第 11 条 · 第四款，市、区资源库的公开要求 · 查看 Lean 形式化](上海市中小学校外实践教育促进规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款，市、区资源库的公开要求。资源库应公开，载明原文明列的五项信息，并实行动态调整。 -/
def directoryMeetsListedRequirements
    (publicized name address contact hours capacity dynamicallyUpdated : Bool) : Bool :=
  publicized && name && address && contact && (hours && capacity) && dynamicallyUpdated

theorem directoryIncludesVisitInformation
    (publicized name address contact hours capacity dynamicallyUpdated : Bool)
    (h : directoryMeetsListedRequirements publicized name address contact
      hours capacity dynamicallyUpdated = true) : hours = true ∧ capacity = true := by
  unfold directoryMeetsListedRequirements at h
  have fields := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).2
  exact Bool.and_eq_true_iff.mp fields

example : directoryMeetsListedRequirements true true true true true true true = true := by decide
example : directoryMeetsListedRequirements true true true true true false true = false := by decide
```

</details>

### [上海市中小学校学生伤害事故处理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第十一条　学生伤害事故的责任人依照《中华人民共和国民法典》等法律的相关规定，承担相应责任。

[第 11 条 · 全文 · 查看 Lean 形式化](上海市中小学校学生伤害事故处理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。学生伤害事故责任人依法承担责任。 -/
def studentInjuryLiability11 (studentInjury responsiblePerson lawEstablishesLiability : Bool) : Bool := studentInjury && responsiblePerson && lawEstablishesLiability
theorem studentInjuryLiability11Positive : studentInjuryLiability11 true true true = true := rfl
example : studentInjuryLiability11 true true true = true := rfl
example : studentInjuryLiability11 true true false = false := rfl
```

</details>

> 第十八条　因学生伤害事故造成残疾的，受伤害学生除可以按照本条例第十七条的规定要求赔偿外，还可以要求赔偿下列费用：
> 残疾生活辅助具费，指受伤害学生因残疾需要配置（含更换）补偿功能器具所需的费用。残疾生活辅助具费按照普通适用器具的合理费用计算，伤情有特殊需要的，可以参照辅助器具配制机构的意见确定相应的合理费用标准。
> 残疾赔偿金。根据受伤害学生的伤残等级，按照本市上一年度城镇居民人均可支配收入标准，自定残之日起按二十年计算。

[第 18 条 · 全文 · 查看 Lean 形式化](上海市中小学校学生伤害事故处理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。学生因事故致残另可要求合理辅助器具费和残疾赔偿金。赔偿金以本市上一年度城镇居民人均可支配收入为基数，自定残日起按二十年及伤残等级计算。 -/
def assistiveSupportClaim18 (studentInjury resultedInDisability ordinaryAidReasonable specializedCostReasonable : Bool) : Bool :=
  studentInjury && resultedInDisability && (ordinaryAidReasonable || specializedCostReasonable)

def disabilityIncomeBase18 (studentInjury resultedInDisability : Bool) (priorAnnualUrbanIncome : Nat) : Option Nat :=
  if studentInjury && resultedInDisability then some (20 * priorAnnualUrbanIncome) else none

theorem disabilityCompensationBase18 : disabilityIncomeBase18 true true 100 = some 2000 := by decide
example : disabilityIncomeBase18 true false 100 = none := rfl
example : assistiveSupportClaim18 true true false true = true := rfl
example : assistiveSupportClaim18 true false true false = false := rfl
```

</details>

> 第十九条　因学生伤害事故造成死亡的，死亡学生的父母或者其他监护人除可以按照本条例第十七条的规定要求赔偿外，还可以要求赔偿下列费用：
> 丧葬费，指处理死亡学生丧葬事宜所需的必要费用。丧葬费按照本市上一年度职工月平均工资标准，以六个月总额计算。
> 死亡赔偿金。按照本市上一年度城镇居民人均可支配收入标准，按二十年计算。

[第 19 条 · 学生伤害事故致死后的丧葬费与死亡赔偿金 · 查看 Lean 形式化](上海市中小学校学生伤害事故处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生伤害事故致死后的丧葬费与死亡赔偿金。以上一年度本市职工月平均工资计算六个月丧葬费，以上一年度本市城镇居民人均可支配收入计算二十年死亡赔偿金。金额单位保持一致。 -/
def deathExpenses (monthlyWage annualIncome : Nat) : Nat × Nat :=
  (monthlyWage * 6, annualIncome * 20)

theorem deathExpensesTotal (monthlyWage annualIncome : Nat) :
    (deathExpenses monthlyWage annualIncome).1 +
      (deathExpenses monthlyWage annualIncome).2 =
      monthlyWage * 6 + annualIncome * 20 := rfl

example : deathExpenses 10 100 = (60, 2000) := by decide
example : deathExpenses 10 100 ≠ (120, 1000) := by decide
```

</details>

### [上海市乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71)

索引公布日 2022-08-27，施行日 2022-09-01。

> 第五十六条　本市鼓励农村集体经济组织参与农村中小型项目。在同等条件下，可以优先安排具备条件的农村集体经济组织实施农村生产生活基础设施建设项目和乡村公益性服务项目，国家和本市另有规定的除外。

[第 56 条 · 第二句，具备条件的农村集体经济组织的项目优先安排 · 查看 Lean 形式化](上海市乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句，具备条件的农村集体经济组织的项目优先安排。在同等条件下，具备条件的农村集体经济组织实施所列两类项目之一，且国家和本市均无另行规定时，可以优先安排。 -/
def ruralProjectPriority (sameConditions qualified infrastructure publicService
    nationalOther localOther : Bool) : Bool :=
  sameConditions && qualified && (infrastructure || publicService) &&
    !(nationalOther || localOther)

theorem priorityBlockedByOtherRule (nationalOther localOther : Bool)
    (h : nationalOther || localOther = true) :
    ruralProjectPriority true true true false nationalOther localOther = false := by
  cases nationalOther <;> cases localOther <;> simp_all [ruralProjectPriority]

example : ruralProjectPriority true true false true false false = true := by decide
example : ruralProjectPriority false true true false false false = false := by decide
example : ruralProjectPriority true true false true false true = false := by decide
```

</details>

### [上海市产品质量条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487)

索引公布日 2012-04-19。

> 第二条　在本市行政区域内从事产品生产、销售及相关活动和对产品质量实施监督，应当遵守本条例。
> 本条例所称产品是指经过加工、制作，用于销售的产品。
> 建设工程不适用本条例规定；但是，建设工程使用的建筑材料、建筑构配件和设备，属于前款规定的产品范围的，适用本条例规定。

[第 2 条 · 第二条，适用范围 · 查看 Lean 形式化](上海市产品质量条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条，适用范围。以本市活动为前提，区分建设工程本身与用于销售的加工制作产品。 -/
def productRulesApply (inCity processedForSale isProject isProjectSupply : Bool) : Bool :=
  inCity && processedForSale && (!isProject || isProjectSupply)

theorem constructionMaterialCovered (inCity processedForSale : Bool) :
    productRulesApply inCity processedForSale true true = (inCity && processedForSale) := by
  cases inCity <;> cases processedForSale <;> rfl

example : productRulesApply true true true true = true := by decide
example : productRulesApply true true true false = false := by decide
example : productRulesApply true false true true = false := by decide
```

</details>

> 第十三条　易碎、易燃、易爆、有毒、有腐蚀性、有放射性等危险物品以及储运中不能倒置和其他有特殊要求的产品，其包装质量必须符合相应要求，依照国家有关规定作出警示标志或者中文警示说明，标明储运注意事项。

[第 13 条 · 包装行政义务 · 查看 Lean 形式化](上海市产品质量条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 包装行政义务。有特殊储运要求的产品须合规包装并标明相应警示及注意事项。 -/
def specialProductWarning13 (coveredProduct compliantPackaging warningMark chineseExplanation storageTransportPrecautions : Bool) : Bool := coveredProduct && compliantPackaging && (warningMark || chineseExplanation) && storageTransportPrecautions
theorem specialProductWarning13Positive : specialProductWarning13 true true false true true = true := rfl
example : specialProductWarning13 true true false true true = true := rfl
example : specialProductWarning13 true true false false true = false := rfl
```

</details>

> 第十六条　销售者对其售出产品的质量实行先行负责。
> 售出的产品有下列情形之一的，销售者应当负责修理、更换、退货；给消费者造成损失的，应当赔偿损失：
> （一）不具备产品应当具备的使用性能而事先未作说明的；
> （二）不符合在产品或者其包装上注明采用的产品标准的；
> （三）不符合以产品说明、实物样品等方式表明的质量状况的。
> 属于生产者的责任或者属于向销售者提供产品的其他销售者的责任的，销售者有权向生产者、提供产品的其他销售者追偿。

[第 16 条 · 第十六条，第二款 · 查看 Lean 形式化](上海市产品质量条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条，第二款。三项质量不合格情形择一触发销售者的修理、更换、退货责任，给消费者造成损失时另负赔偿责任。 -/
def sellerRemedyTriggered
    (lacksPerformance disclosed failsMarkedStandard failsRepresentedQuality : Bool) : Bool :=
  (lacksPerformance && !disclosed) || failsMarkedStandard || failsRepresentedQuality

def sellerCompensationTriggered (remedyTriggered causedConsumerLoss : Bool) : Bool :=
  remedyTriggered && causedConsumerLoss

theorem disclosedDefectAloneDoesNotTrigger :
    sellerRemedyTriggered true true false false = false := by decide

example : sellerRemedyTriggered true false false false = true := by decide
example : sellerRemedyTriggered false true true false = true := by decide
example : sellerCompensationTriggered true true = true := by decide
example : sellerCompensationTriggered true false = false := by decide
```

</details>

### [上海市人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4)

索引公布日 2021-11-25，施行日 2021-11-25。

> 第十三条　户籍所在地与现居住地不一致的，计划生育工作由其户籍所在地和现居住地的人民政府共同负责，以现居住地管理为主。

[第 13 条 · 第十三条，行政管理职责 · 查看 Lean 形式化](上海市人口与计划生育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条，行政管理职责。户籍所在地与现居住地不一致时，两地政府共责，以现居住地管理为主。 -/
inductive LocalResponsibility where
  | joint | primary
  deriving DecidableEq

def responsibilityWhenSeparate (locationsDiffer isResidence : Bool) :
    Option LocalResponsibility :=
  if locationsDiffer then
    some (if isResidence then .primary else .joint)
  else none

theorem jointResponsibilityWhenLocationsDiffer :
    responsibilityWhenSeparate true false = some .joint ∧
    responsibilityWhenSeparate true true = some .primary := by decide

example : responsibilityWhenSeparate true true = some .primary := by decide
example : responsibilityWhenSeparate false true = none := by decide
```

</details>

> 第三十八条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的公民，在子女十六周岁以前，由区卫生健康部门按照有关规定向其颁发《独生子女父母光荣证》（以下简称《光荣证》）。

[第 38 条 · 第三十八条，光荣证颁发 · 查看 Lean 形式化](上海市人口与计划生育条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条，光荣证颁发。以历史政策期间、自愿终身只生育一个子女、子女不足十六周岁及其他有关规定为颁证条件。 -/
def certificateConditions
    (duringOneChildPolicy voluntaryLifetimeOneChild meetsOtherRules : Bool)
    (childAge : Nat) : Bool :=
  duringOneChildPolicy && voluntaryLifetimeOneChild && meetsOtherRules && decide (childAge < 16)

theorem ageSixteenPrecludesCertificate :
    certificateConditions true true true 16 = false := by decide

example : certificateConditions true true true 15 = true := by decide
example : certificateConditions false true true 15 = false := by decide
example : certificateConditions true true false 15 = false := by decide
```

</details>

### [上海市人民代表大会专门委员会工作条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b)

索引公布日 2020-09-25，施行日 2020-10-01。

> 第十九条　专门委员会向市人民代表大会书面报告工作；承担市人民代表大会及其常务委员会交办的其他工作。

[第 19 条 · 全文 · 查看 Lean 形式化](上海市人民代表大会专门委员会工作条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。专门委员会书面报告并承担大会及常委会交办事务。 -/
def specialCommitteeReports19 (specialCommittee writtenReportToCongress assignedWork : Bool) : Bool := specialCommittee && (writtenReportToCongress || assignedWork)
theorem specialCommitteeReports19Positive : specialCommitteeReports19 true false true = true := rfl
example : specialCommitteeReports19 true false true = true := rfl
example : specialCommitteeReports19 false false true = false := rfl
```

</details>

> 第二十条　专门委员会通过专门委员会会议形式，讨论和决定有关事项。

[第 20 条 · 全文 · 查看 Lean 形式化](上海市人民代表大会专门委员会工作条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。通过专门委员会会议讨论和决定有关事项。 -/
def specialCommitteeMeeting20 (specialCommittee committeeMeeting discusses decides : Bool) : Bool := specialCommittee && committeeMeeting && (discusses || decides)
theorem specialCommitteeMeeting20Positive : specialCommitteeMeeting20 true true false true = true := rfl
example : specialCommitteeMeeting20 true true false true = true := rfl
example : specialCommitteeMeeting20 true false false true = false := rfl
```

</details>

> 第二十二条　专门委员会会议应当有专门委员会全体成员的过半数出席，始得举行。专门委员会成员因故不能出席专门委员会会议时，应当履行请假手续。
> 专门委员会会议议决事项，须经专门委员会全体成员的过半数通过。

[第 22 条 · 专门委员会会议出席与表决 · 查看 Lean 形式化](上海市人民代表大会专门委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会会议出席与表决。出席人数和赞成票数分别须超过全体成员的一半。 -/
def meetingQuorum (members present : Nat) : Prop := members < present + present

def majorityVote (members votes : Nat) : Prop := members < votes + votes

theorem quorum_of_majority_vote (members present votes : Nat)
    (votesLePresent : votes ≤ present) (passed : majorityVote members votes) :
    meetingQuorum members present := by
  exact Nat.lt_of_lt_of_le passed (Nat.add_le_add votesLePresent votesLePresent)

example : meetingQuorum 10 6 := by unfold meetingQuorum; decide
example : ¬ majorityVote 10 5 := by unfold majorityVote; decide
```

</details>

### [上海市人民代表大会关于代表议案的规定](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82)

索引公布日 2025-09-25，施行日 2025-09-26。

> 第二条　代表依法向市人民代表大会提出议案，是法律赋予代表参与管理地方国家事务的权利。

[第 2 条 · 代表提出议案的权利 · 查看 Lean 形式化](上海市人民代表大会关于代表议案的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表提出议案的权利。依法向市人民代表大会提出议案属于代表参与管理地方国家事务的权利。 -/
def isArticle2MotionRight (deputy lawful toMunicipalCongress : Bool) : Bool :=
  deputy && lawful && toMunicipalCongress

theorem article2MunicipalCongressRequired (deputy lawful : Bool) :
    isArticle2MotionRight deputy lawful false = false := by simp [isArticle2MotionRight]

example : isArticle2MotionRight true true true = true := rfl
example : isArticle2MotionRight false true true = false := rfl
```

</details>

> 第十一条　大会秘书处根据市人民代表大会有关专门委员会或者议案审查委员会的处理意见，向市人民代表大会主席团提出代表议案处理意见的报告，由主席团决定是否列入本次大会议程，或者先交有关专门委员会或者议案审查委员会审查，提出审查意见，再由主席团决定是否列入本次大会议程。
> 经市人民代表大会主席团审议通过的代表议案处理意见的报告，印发大会全体代表。

[第 11 条 · 议程决定程序及报告印发 · 查看 Lean 形式化](上海市人民代表大会关于代表议案的规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议程决定程序及报告印发。秘书处根据委员会处理意见向主席团报告。主席团可直接决定，也可先交委员会审查再决定。主席团审议通过的报告印发大会全体代表。 -/
inductive MotionAgendaStage where
  | committeeReview | presidiumDecision
  deriving DecidableEq

def motionAgendaStage (referred opinionReceived : Bool) : MotionAgendaStage :=
  if referred && !opinionReceived then .committeeReview else .presidiumDecision

inductive MotionReportDistribution where
  | circulateToAllDeputies | awaitingApproval

def motionReportDistribution (presidiumApproved : Bool) : MotionReportDistribution :=
  if presidiumApproved then .circulateToAllDeputies else .awaitingApproval

theorem article11ReferredMotionAwaitsOpinion :
    motionAgendaStage true false = .committeeReview := rfl

theorem article11ApprovedReportDistributed :
    motionReportDistribution true = .circulateToAllDeputies := rfl

example : motionAgendaStage true true = .presidiumDecision := rfl
example : motionAgendaStage false false = .presidiumDecision := rfl
example : motionReportDistribution false = .awaitingApproval := rfl
```

</details>

### [上海市人民代表大会常务委员会主任会议议事规则](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第九条　主任会议根据需要不定期召开，必须有全体成员的过半数出席始得举行。

[第 9 条 · 主任会议的出席人数门槛 · 查看 Lean 形式化](上海市人民代表大会常务委员会主任会议议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议的出席人数门槛。出席人数必须严格超过全体成员人数的一半。 -/
def meetsAttendanceQuorum (total attending : Nat) : Prop :=
  total < 2 * attending

theorem exactlyHalfFailsQuorum (half : Nat) :
    ¬ meetsAttendanceQuorum (2 * half) half :=
  Nat.lt_irrefl _

example : meetsAttendanceQuorum 8 5 := by
  unfold meetsAttendanceQuorum
  decide

example : ¬ meetsAttendanceQuorum 8 4 := by
  unfold meetsAttendanceQuorum
  decide
```

</details>

### [上海市人民代表大会常务委员会任免国家机关工作人员条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894)

索引公布日 2022-06-22，施行日 2022-06-22。

> 第二条　任免国家机关工作人员，必须坚持"革命化、年轻化、知识化、专业化"的方针和德才兼备的标准，充分发扬民主，严格依照法律程序办事。

[第 2 条 · 全文 · 查看 Lean 形式化](上海市人民代表大会常务委员会任免国家机关工作人员条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。国家机关工作人员任免坚持法定方针、德才标准、民主及法律程序。 -/
def appointmentProcedure2 (statePersonnelAppointmentOrRemoval prescribedPolicy meritsAndIntegrity democraticProcess lawfulProcedure : Bool) : Bool := statePersonnelAppointmentOrRemoval && prescribedPolicy && meritsAndIntegrity && democraticProcess && lawfulProcedure
theorem appointmentProcedure2Positive : appointmentProcedure2 true true true true true = true := rfl
example : appointmentProcedure2 true true true true true = true := rfl
example : appointmentProcedure2 true true true true false = false := rfl
```

</details>

> 第十六条　市人大常委会会议表决任免案前，市人大常委会组成人员认为有重大问题需要进一步研究的，经市人大常委会主任或者主任会议提议，出席会议的市人大常委会组成人员过半数同意，可以暂不付表决。
> 列入市人大常委会会议议程需要表决的任免案，在交付表决前，提名人要求撤回的，应当说明理由，经主任会议同意，对该任免案的审议即行终止。

[第 16 条 · 第一款，任免案付表决前 · 查看 Lean 形式化](上海市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，任免案付表决前。存在需进一步研究的重大问题，并经常委会主任或主任会议提议、出席组成人员过半数同意，才可按本款暂不付表决。 -/
def mayDeferVote (majorIssue chairProposal meetingProposal : Bool)
    (present approvals : Nat) : Bool :=
  majorIssue && (chairProposal || meetingProposal) &&
    decide (approvals ≤ present ∧ present < 2 * approvals)

theorem halfVotesDoNotPermitDeferral (half : Nat) :
    mayDeferVote true true false (2 * half) half = false := by
  simp [mayDeferVote]

example : mayDeferVote true false true 10 6 = true := by decide
example : mayDeferVote true true false 10 5 = false := by decide
example : mayDeferVote true false false 10 6 = false := by decide
```

</details>

### [上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第一条　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他有关法律法规，结合本市实际情况，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。规定以地方组织法等有关法律法规为依据，并结合本市实际情况 -/
def districtCongressBasis (usesLegalBasis accountsForShanghai : Bool) : Bool := usesLegalBasis && accountsForShanghai

theorem districtCongressBasisRule (usesLegalBasis : Bool) : districtCongressBasis usesLegalBasis false = false := by simp [districtCongressBasis]

example : districtCongressBasis true true = true := by decide
example : districtCongressBasis true false = false := by decide
```

</details>

### [上海市人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed)

索引公布日 2024-11-28，施行日 2024-12-01。

> 第十一条　规范性文件由下列机关负责报送备案：
> （一）市人民政府及其相关工作部门制定的规范性文件，由市人民政府办公厅报送备案；
> （二）市监察委员会制定的规范性文件，由监察委员会办公厅报送备案；
> （三）市高级人民法院、市人民检察院制定的规范性文件，由市高级人民法院办公室、市人民检察院办公室报送备案；
> （四）区人民代表大会及其常务委员会制定的规范性文件，由区人大常委会办公室报送备案。

[第 11 条 · 第十一条，报送备案机关 · 查看 Lean 形式化](上海市人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条，报送备案机关。按文件制定机关确定负责向市人大常委会报送备案的机关。 -/
inductive DocumentMaker where
  | cityGovernment | cityGovernmentDepartment | supervisionCommission
  | highCourt | cityProcuratorate | districtCongress | districtStandingCommittee
  deriving DecidableEq

inductive FilingOffice where
  | cityGovernmentGeneralOffice | supervisionCommissionGeneralOffice
  | highCourtOffice | cityProcuratorateOffice | districtStandingCommitteeOffice
  deriving DecidableEq

def filingOffice : DocumentMaker → FilingOffice
  | .cityGovernment | .cityGovernmentDepartment => .cityGovernmentGeneralOffice
  | .supervisionCommission => .supervisionCommissionGeneralOffice
  | .highCourt => .highCourtOffice
  | .cityProcuratorate => .cityProcuratorateOffice
  | .districtCongress | .districtStandingCommittee => .districtStandingCommitteeOffice

theorem cityGovernmentAndDepartmentsShareFiler :
    filingOffice .cityGovernment = filingOffice .cityGovernmentDepartment := rfl

example : filingOffice .districtCongress = .districtStandingCommitteeOffice := by decide
example : filingOffice .highCourt ≠ .cityProcuratorateOffice := by decide
```

</details>

> 第十九条　对审查建议进行初步审查研究后，法工委认为需要启动审查程序的，经报秘书长同意按第五条规定的职责分工送有关委员会提出审查研究意见。

[第 19 条 · 第十九条，审查建议的送审程序 · 查看 Lean 形式化](上海市人民代表大会常务委员会规范性文件备案审查条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条，审查建议的送审程序。初步审查研究完成、法工委认为需启动审查且秘书长同意后，按职责分工送有关委员会。 -/
def referToCommittee (preliminaryReviewComplete initiationNeeded secretaryApproved : Bool) :
    Bool :=
  preliminaryReviewComplete && initiationNeeded && secretaryApproved

theorem secretaryApprovalRequiredForReferral :
    referToCommittee true true false = false := by decide

example : referToCommittee true true true = true := by decide
example : referToCommittee false true true = false := by decide
```

</details>

### [上海市人民代表大会常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483)

索引公布日 2002-04-09。

> 第七条　拟提请市人大常委会审议并作决议、决定或者向市人大常委会报告的重大事项，一般应当在每年年初提出议题。
> 市人民政府、市高级人民法院、市人民检察院临时提出的重大事项议案或者报告，应当在市人大常委会主任会议举行的三日以前送交市人大常委会办公厅。

[第 7 条 · 第二款 · 查看 Lean 形式化](上海市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。市人民政府、市高级人民法院、市人民检察院临时提出重大事项议案或报告，须至少提前三日送交市人大常委会办公厅。 -/
def temporarySubmissionTimely (daysBeforeMeeting : Nat) : Prop :=
  3 ≤ daysBeforeMeeting

theorem short_notice_fails_temporary_submission_rule (daysBeforeMeeting : Nat)
    (h : daysBeforeMeeting < 3) : ¬ temporarySubmissionTimely daysBeforeMeeting :=
  Nat.not_le_of_gt h

example : temporarySubmissionTimely 3 := by
  unfold temporarySubmissionTimely
  decide

example : ¬ temporarySubmissionTimely 2 := by
  unfold temporarySubmissionTimely
  decide
```

</details>

### [上海市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8)

索引公布日 2022-09-22，施行日 2022-09-22。

> 第十三条　列席常务委员会会议的人员有发言权，没有表决权。

[第 13 条 · 全文 · 查看 Lean 形式化](上海市人民代表大会常务委员会议事规则.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列席常委会会议人员可发言，无表决权。 -/
def standingCommitteeObserverRights13 (observer maySpeak mayVote : Bool) : Bool := observer && maySpeak && !mayVote
theorem standingCommitteeObserverRights13Positive : standingCommitteeObserverRights13 true true false = true := rfl
example : standingCommitteeObserverRights13 true true false = true := rfl
example : standingCommitteeObserverRights13 true true true = false := rfl
```

</details>

> 第四十四条　常务委员会组成人员和列席会议的人员在全体会议上对会议议题的审议发言，第一次不超过八分钟，经主持人同意的，可以延长五分钟；第二次对同一议题的发言不超过五分钟。
> 对于超过时间或者与议题无关的发言，会议主持人可以加以制止。
> 在常务委员会会议上的发言，由常务委员会办事机构工作人员记录、存档。在分组会议上的发言，经发言人核对签字后，编印会议简报。会议简报可以为纸质版或者电子版。

[第 44 条 · 全体会议上对同一会议议题的第一、第二次审议发言 · 查看 Lean 形式化](上海市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议上对同一会议议题的第一、第二次审议发言。首次通常限八分钟，主持人同意可延长五分钟；第二次限五分钟。 -/
def firstSpeechWithinTime (minutes : Nat) (chairConsents : Bool) : Prop :=
  minutes ≤ (if chairConsents then 13 else 8)

def secondSpeechWithinTime (minutes : Nat) : Prop :=
  minutes ≤ 5

theorem longFirstSpeechNeedsConsent (minutes : Nat) (chairConsents : Bool)
    (over : 8 < minutes) (within : minutes ≤ 13) :
    firstSpeechWithinTime minutes chairConsents ↔ chairConsents = true := by
  cases chairConsents <;> simp [firstSpeechWithinTime, Nat.not_le.mpr over, within]

example : firstSpeechWithinTime 13 true := by
  unfold firstSpeechWithinTime
  decide

example : ¬ firstSpeechWithinTime 9 false := by
  unfold firstSpeechWithinTime
  decide

example : secondSpeechWithinTime 5 := by
  unfold secondSpeechWithinTime
  decide

example : ¬ secondSpeechWithinTime 6 := by
  unfold secondSpeechWithinTime
  decide
```

</details>

### [上海市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e)

索引公布日 2022-01-23，施行日 2022-01-23。

> 第八条　市人民代表大会会议必须有三分之二以上的代表出席，始得举行。

[第 8 条 · 市人民代表大会会议 · 查看 Lean 形式化](上海市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会会议。出席代表达到全体代表三分之二是举行会议的必要人数条件。 -/
def hasMeetingQuorum (total attendees : Nat) : Prop :=
  2 * total ≤ 3 * attendees

theorem belowQuorum (total attendees : Nat)
    (h : 3 * attendees < 2 * total) : ¬ hasMeetingQuorum total attendees :=
  Nat.not_le_of_gt h

example : hasMeetingQuorum 300 200 := by unfold hasMeetingQuorum; decide
example : ¬ hasMeetingQuorum 300 199 := by unfold hasMeetingQuorum; decide
```

</details>

> 第二十九条　市人民代表大会代表十人以上联名或者一个代表团全体代表过半数同意，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，由主席团决定是否列入会议议程，或者先交有关的专门委员会或议案审查委员会审查，提出审查意见，再由主席团审议决定是否列入大会议程。
> 代表联名或者经代表团全体代表过半数同意提出议案，应当在市人民代表大会常务委员会作出召开市人民代表大会会议的决定之日起至主席团决定的代表议案截止时间之前提出。

[第 29 条 · 市人大代表或代表团提出议案 · 查看 Lean 形式化](上海市人民代表大会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大代表或代表团提出议案。职权范围内的议案须于规定期间提出，并且有十名代表联名或一个代表团全体代表过半数同意。 -/
def representativeProposalEligible (inScope inTime : Bool)
    (signatories delegationSize delegationApprovals : Nat) : Prop :=
  inScope = true ∧ inTime = true ∧
    (10 ≤ signatories ∨ delegationSize < 2 * delegationApprovals)

theorem lateProposalIneligible (inScope : Bool) (signatories size approvals : Nat) :
    ¬ representativeProposalEligible inScope false signatories size approvals := by
  intro h
  cases h.2.1

example : representativeProposalEligible true true 10 30 15 := by
  unfold representativeProposalEligible
  decide
example : representativeProposalEligible true true 0 30 16 := by
  unfold representativeProposalEligible
  decide
example : ¬ representativeProposalEligible true true 9 30 15 := by
  unfold representativeProposalEligible
  decide
```

</details>

### [上海市人民建议征集若干规定](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129)

索引公布日 2021-06-23，施行日 2021-07-01。

> 第五条　本市各级国家机关是开展人民建议征集工作的主体，应当将人民建议征集作为贯彻落实"人民城市人民建，人民城市为人民"重要理念的工作方式方法，根据需要确定负责人民建议征集的工作机构，或者配备从事人民建议征集工作的人员，并保障工作所需经费。

[第 5 条 · 全文 · 查看 Lean 形式化](上海市人民建议征集若干规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。国家机关负责建议征集，按需明确机构或人员并保障经费。 -/
def publicSuggestionsDuties5 (stateOrgan designatesUnit assignsPersonnel fundsWork : Bool) : Bool := stateOrgan && (designatesUnit || assignsPersonnel) && fundsWork
theorem publicSuggestionsDuties5Positive : publicSuggestionsDuties5 true false true true = true := rfl
example : publicSuggestionsDuties5 true false true true = true := rfl
example : publicSuggestionsDuties5 true false true false = false := rfl
```

</details>

> 第八条　本市各级国家机关采取主动征求、收集和日常接收等方式，征集人民建议。
> 本市各级国家机关制定地方性法规、政府规章、规范性文件和作出重大决策，涉及社会公共利益和重大民生问题的，以及就人民群众反映集中的问题等主动征求、收集人民建议的，可以根据需要开展专项征集，并逐步实施目录管理。
> 专项征集的议题及相关情况说明、建议提交的途径和方式、征集期限应当向社会公开，相关信息同时在人民建议征集信息系统上发布。

[第 8 条 · 专项征集的信息公开 · 查看 Lean 形式化](上海市人民建议征集若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项征集的信息公开。专项征集须向社会公开议题及说明、建议提交途径和方式、征集期限，并同时在人民建议征集信息系统发布相关信息。 -/
def specialCollectionPublicationMet
    (topicAndExplanationPublic submissionChannelsAndMethodsPublic deadlinePublic
      simultaneouslyPublishedInSystem : Bool) : Bool :=
  topicAndExplanationPublic && submissionChannelsAndMethodsPublic &&
    deadlinePublic && simultaneouslyPublishedInSystem

theorem specialCollectionRequiresSystemPublication
    (topicAndExplanationPublic submissionChannelsAndMethodsPublic deadlinePublic : Bool) :
    specialCollectionPublicationMet topicAndExplanationPublic
      submissionChannelsAndMethodsPublic deadlinePublic false = false := by
  simp [specialCollectionPublicationMet]

example : specialCollectionPublicationMet true true true true = true := by decide
example : specialCollectionPublicationMet true true false true = false := by decide
example : specialCollectionPublicationMet true true true false = false := by decide
```

</details>

> 第十一条　本市各级国家机关应当按照规定的时限要求，登记、受理、转送、办理人民建议，并对具有价值的建议予以充分吸纳、落实。
> 本市各级国家机关办理人民建议，可以采用座谈会、研讨会、听证会、实地走访等形式进行调研论证，邀请建议人、专家学者等参加；人民建议涉及两个或者两个以上国家机关职责范围的，应当邀请相关国家机关共同参加。相关调研论证形成的意见作为办理人民建议的参考依据。

[第 11 条 · 办理中的共同参加义务 · 查看 Lean 形式化](上海市人民建议征集若干规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理中的共同参加义务。人民建议涉及两个或者两个以上国家机关职责范围的，应当邀请相关国家机关共同参加。以涉及的不同国家机关数表示门槛。 -/
def jointInvitationRequired (agencyCount : Nat) : Prop :=
  2 ≤ agencyCount

theorem twoAgenciesTriggerJointInvitation : jointInvitationRequired 2 := by
  unfold jointInvitationRequired
  decide

example : jointInvitationRequired 3 := by
  unfold jointInvitationRequired
  decide

example : ¬ jointInvitationRequired 1 := by
  unfold jointInvitationRequired
  decide
```

</details>

### [上海市价格管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03)

国家库快照版本 4028abcc612777930161285cc89f1c03。

> 第四条　上海市物价局（以下简称市物价局）是本市的价格行政主管部门，负责本市的价格平衡工作，统一组织实施本市的价格管理和监督工作。
> 区、县人民政府价格行政主管部门受市物价局的业务指导，负责本行政区域内的价格监督管理工作。
> 市和区、县物价检查所是同级价格主管部门的监督检查机构，依法行使价格监督检查和处理价格违法行为的职责。

[第 4 条 · 第四条，价格主管部门和检查所职责 · 查看 Lean 形式化](上海市价格管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条，价格主管部门和检查所职责。区县价格主管部门负责本区域监督管理，市和区县检查所依法进行价格监督检查和处理价格违法行为。 -/
inductive PriceAuthority where
  | cityBureau | districtDepartment | cityInspectionOffice | districtInspectionOffice
  deriving DecidableEq

inductive PriceFunction where
  | administer | inspect | handleViolation
  deriving DecidableEq

def performsPriceFunction (actor : PriceAuthority) (role : PriceFunction)
    (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction && match actor, role with
  | .cityBureau, .administer | .districtDepartment, .administer => true
  | .cityInspectionOffice, .inspect | .cityInspectionOffice, .handleViolation
  | .districtInspectionOffice, .inspect | .districtInspectionOffice, .handleViolation => true
  | _, _ => false

theorem districtManagementIsTerritorial (withinJurisdiction : Bool) :
    performsPriceFunction .districtDepartment .administer withinJurisdiction =
      withinJurisdiction := by
  cases withinJurisdiction <;> rfl

example : performsPriceFunction .districtInspectionOffice .handleViolation true = true := by decide
example : performsPriceFunction .districtDepartment .administer false = false := by decide
```

</details>

> 第七条　行业协会或者行业价格协调组织接受价格主管部门的指导、监督或者委托，配合价格主管部门依法做好本行业的价格协调和监督工作。

[第 7 条 · 全文 · 查看 Lean 形式化](上海市价格管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。行业组织受价格机关指导监督或委托，配合行业价格协调监督。 -/
def industryPriceCoordination7 (industryAssociation priceCoordinationOrganization guidance supervision entrustment supportsCoordination : Bool) : Bool := (industryAssociation || priceCoordinationOrganization) && (guidance || supervision || entrustment) && supportsCoordination
theorem industryPriceCoordination7Positive : industryPriceCoordination7 false true true false false true = true := rfl
example : industryPriceCoordination7 false true true false false true = true := rfl
example : industryPriceCoordination7 false true false false false true = false := rfl
```

</details>

> 第三十四条　本条例第三十三条所称情节严重，是指下列情形之一：
> （一）违法金额在二十万元以上或者违法所得在二万元以上的；
> （二）因价格违法行为受行政处罚未满一年又发生同类价格违法行为的；
> （三）伪造、涂改、销毁账册等价格资料或者阻碍、抗拒价格监督检查的；
> （四）给国家、消费者造成重大经济损失或者严重后果的。

[第 34 条 · 第三十四条，情节严重的认定 · 查看 Lean 形式化](上海市价格管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条，情节严重的认定。按元计金额，以是否距既往价格违法行政处罚未满一年为输入。各项择一认定情节严重。 -/
def seriousPriceViolation (illegalAmount illegalProceeds : Nat)
    (priorPricePenaltyWithinYear repeatedSameViolation alteredPriceRecords
      obstructedInspection majorEconomicLoss seriousConsequence : Bool) : Bool :=
  decide (200000 ≤ illegalAmount) || decide (20000 ≤ illegalProceeds) ||
    (priorPricePenaltyWithinYear && repeatedSameViolation) ||
    alteredPriceRecords || obstructedInspection || majorEconomicLoss || seriousConsequence

theorem illegalAmountThresholdSuffices :
    seriousPriceViolation 200000 0 false false false false false false = true := by decide

example : seriousPriceViolation 199999 19999 false false false false false false = false := by decide
example : seriousPriceViolation 0 20000 false false false false false false = true := by decide
example : seriousPriceViolation 0 0 true false false false false false = false := by decide
```

</details>

### [上海市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第四十条　本市探索建筑师负责制，在可行性研究、规划方案、设计方案、招标投标、施工图设计文件、工程管理、竣工验收等环节优化管理流程，发挥建筑师专业优势和全过程技术主导作用。

[第 40 条 · 全文 · 查看 Lean 形式化](上海市优化营商环境条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。探索建筑师负责制，优化从可研到竣工等管理环节。 -/
def architectResponsibilityPilot40 (municipalPilot architectLeads feasibility planning design bidding construction acceptance : Bool) : Bool := municipalPilot && architectLeads && (feasibility || planning || design || bidding || construction || acceptance)
theorem architectResponsibilityPilot40Positive : architectResponsibilityPilot40 true true false false false false false true = true := rfl
example : architectResponsibilityPilot40 true true false false false false false true = true := rfl
example : architectResponsibilityPilot40 true false false false false false false true = false := rfl
```

</details>

> 第六十七条　有关政府部门应当按照规定将经营主体的行政处罚信息向社会公示，期限为三年，法律、法规和国家另有规定的，从其规定。

[第 67 条 · 经营主体行政处罚信息的公示期限 · 查看 Lean 形式化](上海市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体行政处罚信息的公示期限。以另有适用规定及其期限为输入，普通情形公示三年。 -/
def publicationYears (specificPeriod : Option Nat) : Nat :=
  specificPeriod.getD 3

theorem specificPublicationPeriodPrevails (years : Nat) :
    publicationYears (some years) = years := rfl

example : publicationYears none = 3 := rfl
example : publicationYears (some 2) ≠ 3 := by decide
```

</details>

> 第七十一条　本市依托“互联网+监管”系统、上海市统一综合执法系统、综合监管运行管理系统，推动各部门监管业务系统互联互通，加强监管信息归集共享和应用，推行远程监管、移动监管、预警防控等非现场监管，为开展“双随机、一公开”监管、分类监管、信用监管、联合执法等提供支撑。在监管过程中涉及的企业等经营主体商业秘密，各部门应当依法予以保密。

[第 71 条 · 监管中涉及经营主体商业秘密时的保密义务 · 查看 Lean 形式化](上海市优化营商环境条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管中涉及经营主体商业秘密时的保密义务。并行记录监管支撑用途及商业秘密的保密触发条件。 -/
def supervisionDuties (informationSharing duringSupervision businessSecret : Bool) :
    Bool × Bool :=
  (informationSharing, duringSupervision && businessSecret)

theorem sharingDoesNotRemoveConfidentialityDuty (sharing : Bool) :
    (supervisionDuties sharing true true).2 = true := rfl

example : supervisionDuties true true true = (true, true) := rfl
example : supervisionDuties true true false = (true, false) := rfl
```

</details>

### [上海市会展业条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556)

索引公布日 2020-03-19，施行日 2020-05-01。

> 第七条　本市与会展业相关的行业协会、促进机构等行业组织（以下统称"会展行业组织"）应当加强行业自律和信用建设，开展市场研究、标准制定、业务培训和相关评价评估，促进行业信息交流与合作，引导会员规范经营，推动行业公平竞争和有序发展。

[第 7 条 · 全文 · 查看 Lean 形式化](上海市会展业条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。会展行业组织开展自律信用建设，引导依法经营与公平竞争。 -/
def exhibitionOrganizationDuties7 (association selfDiscipline creditBuilding memberCompliance fairCompetition : Bool) : Bool := association && selfDiscipline && creditBuilding && memberCompliance && fairCompetition
theorem exhibitionOrganizationDuties7Positive : exhibitionOrganizationDuties7 true true true true true = true := rfl
example : exhibitionOrganizationDuties7 true true true true true = true := rfl
example : exhibitionOrganizationDuties7 true true false true true = false := rfl
```

</details>

> 第二十条　本市遵循减量化、再利用和再循环的原则，积极发展绿色会展，制定、完善绿色会展相关标准，推广应用各种节能降耗的器材设备，鼓励举办单位、场馆单位、会展服务单位和参展单位（以下统称"会展活动各方主体"）采用绿色原材料、应用低碳环保技术。

[第 20 条 · 全文 · 查看 Lean 形式化](上海市会展业条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市依减量再用循环原则制定标准，推广绿色原料设备。 -/
def greenExhibition20 (municipality reduction reuse recycling standards supportsGreenMaterials : Bool) : Bool := municipality && (reduction || reuse || recycling) && standards && supportsGreenMaterials
theorem greenExhibition20Positive : greenExhibition20 true false false true true true = true := rfl
example : greenExhibition20 true false false true true true = true := rfl
example : greenExhibition20 true false false true false true = false := rfl
```

</details>

> 第三十三条　举办单位应当以自己的名义发布招展信息，并与会展活动备案信息相符，不得发布虚假或者引人误解的信息。
> 会展活动的名称、场所、时间、面积等发生变更的，举办单位应当提前变更备案信息，及时告知参展单位，并向社会公告。

[第 33 条 · 会展活动发生变更后的举办单位义务 · 查看 Lean 形式化](上海市会展业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会展活动发生变更后的举办单位义务。提前变更备案信息、及时告知参展单位及向社会公告三项均须满足。 -/
def changeDutiesMet (changed filingUpdatedInAdvance exhibitorsNotifiedPromptly publicNotice : Bool) : Bool :=
  !changed || (filingUpdatedInAdvance && exhibitorsNotifiedPromptly && publicNotice)

theorem changeWithoutPublicNoticeFails (filingUpdatedInAdvance exhibitorsNotifiedPromptly : Bool) :
    changeDutiesMet true filingUpdatedInAdvance exhibitorsNotifiedPromptly false = false := by
  simp [changeDutiesMet]

example : changeDutiesMet true true true true = true := by decide
example : changeDutiesMet true true false true = false := by decide
```

</details>

### [上海市住宅物业管理规定](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第十七条　业主大会除履行《中华人民共和国民法典》、国务院《物业管理条例》规定的职责外，还可以决定业主委员会的工作经费、撤销业主小组不适当的决定。

[第 17 条 · 全文 · 查看 Lean 形式化](上海市住宅物业管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。业主大会可决定业委会工作经费或撤销业主小组不当决定。 -/
def ownersMeetingAdditionalPower17 (ownersAssembly committeeOperatingCosts revokesImproperSubgroupDecision : Bool) : Bool := ownersAssembly && (committeeOperatingCosts || revokesImproperSubgroupDecision)
theorem ownersMeetingAdditionalPower17Positive : ownersMeetingAdditionalPower17 true false true = true := rfl
example : ownersMeetingAdditionalPower17 true false true = true := rfl
example : ownersMeetingAdditionalPower17 false false true = false := rfl
```

</details>

### [上海市住房公积金管理若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83)

国家库快照版本 4028abcc61277793016127efb55a2f83。

> 第三条　住房公积金由国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存。

[第 3 条 · 住房公积金缴存主体 · 查看 Lean 形式化](上海市住房公积金管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住房公积金缴存主体。列举单位为缴存主体，其职工须处于在职状态。本模型不涉及缴存金额。 -/
inductive EmployerKind where
  | stateOrgan | stateEnterprise | urbanCollective | foreignInvested
  | urbanPrivate | otherUrbanEnterprise | publicInstitution
  | civilNonEnterprise | socialOrganization | outsideScope
  deriving DecidableEq

inductive Contributor where
  | employer | employee (active : Bool)

def housingFundContributor (kind : EmployerKind) (party : Contributor) : Bool :=
  decide (kind ≠ .outsideScope) &&
    match party with
    | .employer => true
    | .employee active => active

theorem coveredActiveEmployeeContributes (kind : EmployerKind)
    (covered : kind ≠ .outsideScope) :
    housingFundContributor kind (.employee true) = true := by
  simp [housingFundContributor, covered]

example : housingFundContributor .socialOrganization .employer = true := by decide
example : housingFundContributor .stateOrgan (.employee false) = false := by decide
```

</details>

### [上海市住房租赁条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51)

索引公布日 2025-11-26，施行日 2025-11-27。

> 第九条　本市通过新增国有建设用地和利用已有国有建设用地建设租赁住房、在新建商品住房项目中配建租赁住房、利用非居住存量房屋改建租赁住房、利用集体建设用地建设租赁住房以及将闲置住房出租等方式，多渠道增加租赁住房供给。

[第 9 条 · 全文 · 查看 Lean 形式化](上海市住房租赁条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。多途径增加租赁住房，含使用国有或集体土地、配建改建及出租闲置住房。 -/
def rentalHousingSupply9 (municipalProgram stateLand commercialProject convertedNonresidential collectiveLand vacantRental : Bool) : Bool := municipalProgram && (stateLand || commercialProject || convertedNonresidential || collectiveLand || vacantRental)
theorem rentalHousingSupply9Positive : rentalHousingSupply9 true false false false false true = true := rfl
example : rentalHousingSupply9 true false false false false true = true := rfl
example : rentalHousingSupply9 false false false false false true = false := rfl
```

</details>

> 第四十八条　集中出租房屋供他人居住，出租房间或者居住人数达到规定数量的，出租人应当建立管理制度，明确管理人员，落实安全管理责任，建立信息登记簿或者登记系统，并将相关登记信息报送公安部门。具体规定由市公安部门会同住房城乡建设管理、房屋管理、消防救援等部门和机构制定。

[第 48 条 · 集中出租人登记和报送的触发门槛 · 查看 Lean 形式化](上海市住房租赁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中出租人登记和报送的触发门槛。门槛由具体规定给定，房间数或居住人数任一达标即可。 -/
def registrationRequired (concentrated residential : Bool)
    (rooms residents roomThreshold residentThreshold : Nat) : Bool :=
  concentrated && residential &&
    (decide (roomThreshold ≤ rooms) || decide (residentThreshold ≤ residents))

theorem residentThresholdTriggersRegistration (rooms residents roomThreshold residentThreshold : Nat)
    (reached : residentThreshold ≤ residents) :
    registrationRequired true true rooms residents roomThreshold residentThreshold = true := by
  simp [registrationRequired, reached]

example : registrationRequired true true 2 10 5 10 = true := by decide
example : registrationRequired true true 2 9 5 10 = false := by decide
```

</details>

> 第六十二条　对本条例规定应当由房屋管理部门行使的行政处罚权及相关的行政检查权和行政强制权，由城管执法部门以及街道办事处、乡镇人民政府依法实施。

[第 62 条 · 行政处罚及相关检查和强制的实施机关 · 查看 Lean 形式化](上海市住房租赁条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚及相关检查和强制的实施机关。以本条例规定的房管处罚权及其相关检查、强制权为范围，限定法定实施机关类别。 -/
inductive HousingPower
  | penalty | inspection | compulsion

inductive HousingEnforcer
  | urbanManagement | subdistrict | township | other

def housingEnforcerEligible (power : HousingPower) (assignedToHousing relatedToPenalty lawful : Bool)
    (enforcer : HousingEnforcer) : Bool :=
  lawful && (match power with
    | .penalty => assignedToHousing
    | .inspection | .compulsion => assignedToHousing && relatedToPenalty) &&
    (match enforcer with
    | .other => false
    | _ => true)

theorem subdistrictMayExerciseCoveredPower (power : HousingPower) :
    housingEnforcerEligible power true true true .subdistrict = true := by
  cases power <;> rfl

example : housingEnforcerEligible .inspection true true true .township = true := rfl
example : housingEnforcerEligible .inspection true false true .township = false := rfl
```

</details>

### [上海市促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630)

索引公布日 2018-05-24，施行日 2018-06-01。

> 第十二条　市和区人民政府鼓励中小企业创造就业岗位。招用本市就业困难人员，签订一年以上劳动合同并为其缴纳社会保险费的中小企业，可以向区人力资源社会保障行政管理部门申请一定期限的资金支持。

[第 12 条 · 就业资金支持申请 · 查看 Lean 形式化](上海市促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业资金支持申请。中小企业招用本市就业困难人员，签订至少十二个月的劳动合同并为其缴纳社会保险费的，可以向区人力资源社会保障行政管理部门申请一定期限的资金支持。 -/
def mayApplyForEmploymentSupport (localEmployeeWithEmploymentDifficulties : Bool)
    (contractMonths : Nat) (socialInsurancePaid : Bool) : Bool :=
  localEmployeeWithEmploymentDifficulties && decide (12 ≤ contractMonths) && socialInsurancePaid

theorem twelveMonthsSuffices :
    mayApplyForEmploymentSupport true 12 true = true := by decide

example : mayApplyForEmploymentSupport true 24 true = true := by decide
example : mayApplyForEmploymentSupport true 11 true = false := by decide
example : mayApplyForEmploymentSupport true 12 false = false := by decide
```

</details>

> 第十四条　市财政预算安排中小企业发展专项资金，并逐步加大资金投入力度，用于支持本市中小企业发展、改善中小企业发展环境。市中小企业发展专项资金用于小企业的资金比例应当不低于三分之一。
> 本市支持企业发展的其他相关专项资金应当适当向中小企业倾斜，用于中小企业的资金比例原则上不低于三分之一。
> 区人民政府应当根据实际情况，为中小企业提供财政支持。

[第 14 条 · 市中小企业发展专项资金的小企业份额 · 查看 Lean 形式化](上海市促进中小企业发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市中小企业发展专项资金的小企业份额。对总额为正的市中小企业发展专项资金，按同一货币单位计量总额和用于小企业的金额，后者的三倍应当至少为总额。 -/
def meetsSmallEnterpriseShare (total smallEnterpriseAmount : Nat) : Bool :=
  decide (0 < total ∧ total ≤ 3 * smallEnterpriseAmount)

theorem exactThirdSuffices (amount : Nat) (positive : 0 < 3 * amount) :
    meetsSmallEnterpriseShare (3 * amount) amount = true := by
  simp [meetsSmallEnterpriseShare, positive]

example : meetsSmallEnterpriseShare 100 34 = true := by decide
example : meetsSmallEnterpriseShare 100 33 = false := by decide
```

</details>

### [上海市促进农业科技进步若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第三条　本市按照农业科技发展相关规划要求，深化农业科技体制机制改革，重点聚焦生物育种、生物制造、现代设施农业等领域，促进农业产业链、创新链、资金链、人才链融合发展，提升农业科技服务农业强国建设的能力，推动上海率先实现农业农村现代化。

[第 3 条 · 规划及行政职责 · 查看 Lean 形式化](上海市促进农业科技进步若干规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划及行政职责。按农业科技规划深化体制机制改革并推进产业、创新、资金、人才融合。 -/
def agriculturalInnovationGovernance3 (municipalProgram agriculturalDevelopmentPlanning institutionalReform coordinatesIndustryInnovationFundingTalent : Bool) : Bool := municipalProgram && agriculturalDevelopmentPlanning && institutionalReform && coordinatesIndustryInnovationFundingTalent
theorem agriculturalInnovationGovernance3Positive : agriculturalInnovationGovernance3 true true true true = true := rfl
example : agriculturalInnovationGovernance3 true true true true = true := rfl
example : agriculturalInnovationGovernance3 true false true true = false := rfl
```

</details>

> 第八条　本市建立多层次、多元化的农业科技资金投入体系，完善农业科技领域基础研究稳定支持机制，健全农业科技多元投入机制。
> 农业农村、科技等部门应当安排资金用于农业技术攻关、成果转化、技术推广等农业科技创新项目。
> 高等学校、科研机构、农业技术推广机构、农业生产经营组织和其他相关企业申报国家科技重大专项、国家重要科技计划项目且获得立项的，按照国家和本市有关规定，给予相应的支持。

[第 8 条 · 第三款国家科技项目的相应支持 · 查看 Lean 形式化](上海市促进农业科技进步若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款国家科技项目的相应支持。列明的主体申报国家科技重大专项或国家重要科技计划项目并取得立项的，依有关规定给予相应支持。 -/
def projectSupportTrigger (eligibleApplicant appliedMajor appliedKey approved : Bool) : Bool :=
  eligibleApplicant && (appliedMajor || appliedKey) && approved

theorem approvedMajorProjectTriggersSupport (alsoAppliedKey : Bool) :
    projectSupportTrigger true true alsoAppliedKey true = true := by
  rfl

example : projectSupportTrigger true false true true = true := by decide
example : projectSupportTrigger true true false false = false := by decide
example : projectSupportTrigger false true false true = false := by decide
```

</details>

### [上海市促进多元化解矛盾纠纷条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc)

索引公布日 2021-02-26，施行日 2021-05-01。

> 第二十七条　仲裁机构应当完善仲裁程序中的调解规则，在作出仲裁裁决前，可以先行调解；当事人不愿调解或者调解不成的，应当及时作出裁决。

[第 27 条 · 仲裁调解后的裁决 · 查看 Lean 形式化](上海市促进多元化解矛盾纠纷条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仲裁调解后的裁决。当事人不愿调解或者调解不成时，仲裁机构应当及时作出裁决。 -/
def mustIssuePromptAward (unwilling mediationFailed : Bool) : Bool :=
  unwilling || mediationFailed

theorem failedMediationTriggersAward (unwilling : Bool) :
    mustIssuePromptAward unwilling true = true := by
  cases unwilling <;> rfl

example : mustIssuePromptAward true false = true := rfl
example : mustIssuePromptAward false false = false := rfl
```

</details>

> 第四十条　申请人与被申请人在行政复议决定作出前自愿达成和解的，应当向行政复议机关提交书面和解协议；和解协议内容不损害社会公共利益和他人合法权益的，行政复议机关应当准许，并终止行政复议。

[第 40 条 · 行政复议和解 · 查看 Lean 形式化](上海市促进多元化解矛盾纠纷条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政复议和解。在复议决定作出前自愿达成和解的，双方应当提交书面协议。对已提交且不损害社会公共利益且不损害他人合法权益的协议，应当准许和解并终止复议。 -/
def mustApproveSettlementAndEndReview
    (beforeDecision voluntary writtenSubmitted harmsPublic harmsOthers : Bool) : Bool :=
  beforeDecision && voluntary && writtenSubmitted && !harmsPublic && !harmsOthers

theorem harmToOthersBlocksApproval (beforeDecision voluntary writtenSubmitted harmsPublic : Bool) :
    mustApproveSettlementAndEndReview beforeDecision voluntary writtenSubmitted harmsPublic true =
      false := by
  simp [mustApproveSettlementAndEndReview]

example : mustApproveSettlementAndEndReview true true true false false = true := rfl
example : mustApproveSettlementAndEndReview true true false false false = false := rfl
```

</details>

### [上海市促进大型科学仪器设施共享规定](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012)

索引公布日 2021-11-25，施行日 2021-12-01。

> 第二十八条　本市将管理单位为长三角区域其他省市用户提供大型科学仪器设施共享服务的情况，纳入大型科学仪器设施共享评估范围，并作为对管理单位实施奖励的依据。

[第 28 条 · 全文 · 查看 Lean 形式化](上海市促进大型科学仪器设施共享规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。向长三角其他省市用户提供共享服务，纳入评估并作奖励依据。 -/
def regionalInstrumentSharingAssessment28 (managementOrganization largeInstrumentSharing userFromOtherDeltaRegion assessment rewardBasis : Bool) : Bool := managementOrganization && largeInstrumentSharing && userFromOtherDeltaRegion && (assessment || rewardBasis)
theorem regionalInstrumentSharingAssessment28Positive : regionalInstrumentSharingAssessment28 true true true false true = true := rfl
example : regionalInstrumentSharingAssessment28 true true true false true = true := rfl
example : regionalInstrumentSharingAssessment28 true true false false true = false := rfl
```

</details>

### [上海市促进家庭农场发展条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第七条　家庭农场应当通过农村土地经营权公开流转平台获取农村土地经营权，并签订土地经营权流转合同，明确流转期限、土地用途、流转价格等内容。推广使用农村土地经营权流转合同示范文本。
> 家庭农场依法取得流转期限为五年以上土地经营权的，可以持取得土地经营权的相关材料以及其他必要材料申请土地经营权首次登记。

[第 7 条 · 第二款土地经营权首次登记申请 · 查看 Lean 形式化](上海市促进家庭农场发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款土地经营权首次登记申请。家庭农场依法取得流转期限至少五年的土地经营权，且备有取得该权利的相关材料和其他必要材料时，可以申请首次登记。 -/
def mayApplyFirstRegistration (years : Nat) (lawfullyAcquired acquisitionMaterials otherMaterials : Bool) : Bool :=
  decide (5 ≤ years) && lawfullyAcquired && acquisitionMaterials && otherMaterials

theorem firstRegistrationConditions (years : Nat) :
    mayApplyFirstRegistration years true true true = decide (5 ≤ years) := by
  simp [mayApplyFirstRegistration]

example : mayApplyFirstRegistration 5 true true true = true := by decide
example : mayApplyFirstRegistration 4 true true true = false := by decide
example : mayApplyFirstRegistration 6 true true false = false := by decide
```

</details>

### [上海市促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28)

索引公布日 2017-04-20，施行日 2017-06-01。

> 第四十二条　本市财政资金设立的科技项目的承担者违反本条例第三十一条第三款规定，未汇总并报送科技成果和相关知识产权信息的，由组织实施项目的有关部门责令限期改正；逾期不改的，予以通报批评，并禁止其在二年内承担本市财政资金设立的科技项目。

[第 42 条 · 第四十二条关于逾期未改正的处理 · 查看 Lean 形式化](上海市促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十二条关于逾期未改正的处理。本市财政资金设立的科技项目承担者未按规定汇总并报送相关信息，且在责令期限内未改正的，其承担同类项目的禁止期间为二年。 -/
def projectBarYears (municipalProject missingReport overdueUncorrected : Bool) : Option Nat :=
  if municipalProject && missingReport && overdueUncorrected then some 2 else none

theorem projectBarLastsTwoYears
    (municipalProject missingReport overdueUncorrected : Bool)
    (hMunicipal : municipalProject = true) (hMissing : missingReport = true)
    (hOverdue : overdueUncorrected = true) :
    projectBarYears municipalProject missingReport overdueUncorrected = some 2 := by
  simp [projectBarYears, hMunicipal, hMissing, hOverdue]

example : projectBarYears true true true = some 2 := by decide
example : projectBarYears true true false = none := by decide
```

</details>

### [上海市促进虹桥国际中央商务区发展条例](https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0)

索引公布日 2022-10-28，施行日 2022-11-01。

> 第三十五条　商务区加强"一带一路"建设公共服务供给，为企业提供包括信息资讯、融资平台、专业服务、项目投资、人才服务和风险防范等方面的多方位、综合性服务。
> 商务区应当推动建设面向"一带一路"国家和地区的专业贸易平台和国别商品交易中心。

[第 35 条 · 全文 · 查看 Lean 形式化](上海市促进虹桥国际中央商务区发展条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。商务区为企业提供列举综合性公共服务。 -/
def hongqiaoBusinessSupport35 (businessDistrict servesEnterprises information finance professionalService investment talent riskPrevention : Bool) : Bool := businessDistrict && servesEnterprises && (information || finance || professionalService || investment || talent || riskPrevention)
theorem hongqiaoBusinessSupport35Positive : hongqiaoBusinessSupport35 true true false false false false false true = true := rfl
example : hongqiaoBusinessSupport35 true true false false false false false true = true := rfl
example : hongqiaoBusinessSupport35 true false false false false false false true = false := rfl
```

</details>

> 第四十七条　商务区构建布局合理、功能完备、优质高效的商务配套和生活服务体系，巩固区域绿色低碳发展基础，实现生产空间集约高效、生活空间便利完善、生态空间舒适宜人，打造产城融合示范区。

[第 47 条 · 全文 · 查看 Lean 形式化](上海市促进虹桥国际中央商务区发展条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。商务区统筹商务生活配套、绿色基础和产城融合。 -/
def hongqiaoIntegration47 (businessDistrict commercialSupport dailyServices greenDevelopment productiveLivingEcologicalSpace : Bool) : Bool := businessDistrict && commercialSupport && dailyServices && greenDevelopment && productiveLivingEcologicalSpace
theorem hongqiaoIntegration47Positive : hongqiaoIntegration47 true true true true true = true := rfl
example : hongqiaoIntegration47 true true true true true = true := rfl
example : hongqiaoIntegration47 true true false true true = false := rfl
```

</details>

> 第五十三条　商务区依托政务服务"一网通办"和城市运行"一网统管"平台、国际互联网数据专用通道，加强一流数字基础设施建设，鼓励新一代通信技术推广应用，开发商务贸易、交通组织、城市运行、产业发展等方面的场景应用，以数字底座、赋能平台、数字经济等为抓手，探索具有虹桥特色的城市数字化转型建设模式，推动形成智慧交通、智慧会展、智慧商务和智慧生活功能体系，打造智慧虹桥。

[第 53 条 · 全文 · 查看 Lean 形式化](上海市促进虹桥国际中央商务区发展条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。商务区依托政务平台推动数字基础设施及综合应用。 -/
def hongqiaoDigitalDevelopment53 (businessDistrict publicServicePlatforms digitalInfrastructure trade transport governance industrialApps : Bool) : Bool := businessDistrict && publicServicePlatforms && digitalInfrastructure && (trade || transport || governance || industrialApps)
theorem hongqiaoDigitalDevelopment53Positive : hongqiaoDigitalDevelopment53 true true true false false true false = true := rfl
example : hongqiaoDigitalDevelopment53 true true true false false true false = true := rfl
example : hongqiaoDigitalDevelopment53 true false true false false true false = false := rfl
```

</details>

> 第五十六条　本市支持商务区推动长三角公共服务共享，在知识产权保护、国际贸易法律服务、国际商事仲裁等领域，为长三角的各类市场主体联通国际提供便捷、可靠的服务。
> 市知识产权部门在商务区设立长三角企业商标受理窗口，向长三角企业提供商标注册、续展、变更、转让等服务。
> 注册在长三角并在商务区功能性平台备案的企业，其依法聘请或者雇佣的外籍人员，可以在本市办理外国人工作许可。

[第 56 条 · 第三款 · 查看 Lean 形式化](上海市促进虹桥国际中央商务区发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。在长三角注册且在商务区功能性平台备案的企业，其依法聘请或雇佣的外籍人员可以在上海办理外国人工作许可。 -/
def localWorkPermitRoute (registered filed lawfullyEngaged foreignWorker : Bool) : Bool :=
  registered && filed && lawfullyEngaged && foreignWorker

theorem noLocalWorkPermitRouteWithoutFiling (registered lawfullyEngaged foreignWorker : Bool) :
    localWorkPermitRoute registered false lawfullyEngaged foreignWorker = false := by
  cases registered <;> rfl

example : localWorkPermitRoute true true true true = true := by decide
example : localWorkPermitRoute true true false true = false := by decide
```

</details>

> 第五十七条　本市加强与长三角政务服务的合作交流，完善"跨省通办"工作机制，推进长三角电子证照互认和数据资源共享，打造在商务区的高频优质场景应用。

[第 57 条 · 全文 · 查看 Lean 形式化](上海市促进虹桥国际中央商务区发展条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。完善长三角跨省通办、证照互认及数据共享。 -/
def hongqiaoRegionalService57 (regionalCooperation crossProvincialProcessing credentialRecognition dataSharing : Bool) : Bool := regionalCooperation && crossProvincialProcessing && credentialRecognition && dataSharing
theorem hongqiaoRegionalService57Positive : hongqiaoRegionalService57 true true true true = true := rfl
example : hongqiaoRegionalService57 true true true true = true := rfl
example : hongqiaoRegionalService57 true true true false = false := rfl
```

</details>

> 第五十九条　本市在商务区建设长三角区域城市展示中心，协调长三角各城市共同打造"虹桥国际会客厅"。

[第 59 条 · 全文 · 查看 Lean 形式化](上海市促进虹桥国际中央商务区发展条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。在商务区建长三角展示中心并跨市协调。 -/
def hongqiaoExhibitionCenter59 (businessDistrict regionalCityDisplayCenter coordinatesDeltaCities : Bool) : Bool := businessDistrict && regionalCityDisplayCenter && coordinatesDeltaCities
theorem hongqiaoExhibitionCenter59Positive : hongqiaoExhibitionCenter59 true true true = true := rfl
example : hongqiaoExhibitionCenter59 true true true = true := rfl
example : hongqiaoExhibitionCenter59 true true false = false := rfl
```

</details>

### [上海市促进邮轮经济发展若干规定](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919)

索引公布日 2025-12-30，施行日 2026-03-01。

> 第七条　本市加强邮轮枢纽港建设，鼓励邮轮公司以上海为母港以及始发港开发不同船型、不同航程的国际邮轮航线。
> 本市有序发展外国籍邮轮多点挂靠航线，鼓励外国籍邮轮在国际航线运营中连续挂靠包含上海在内的两个及以上境内邮轮港口。
> 本市探索试点邮轮无目的地海上游航线，鼓励国际邮轮以上海为始发港，在经批准的水域范围内进行海上巡游，期间不停靠任何港口并返回始发港。

[第 7 条 · 第二款外国籍邮轮多点挂靠航线 · 查看 Lean 形式化](上海市促进邮轮经济发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款外国籍邮轮多点挂靠航线。鼓励外国籍邮轮在国际航线运营中连续挂靠包含上海在内的至少两个境内邮轮港口。 -/
def encouragedMultiPort (foreignFlag internationalRoute includesShanghai : Prop)
    (consecutiveDomesticPorts : Nat) : Prop :=
  foreignFlag ∧ internationalRoute ∧ includesShanghai ∧ 2 ≤ consecutiveDomesticPorts

theorem encouragedMultiPortCount {foreignFlag internationalRoute includesShanghai : Prop}
    {ports : Nat} (h : encouragedMultiPort foreignFlag internationalRoute includesShanghai ports) :
    2 ≤ ports := h.2.2.2

example : encouragedMultiPort True True True 2 := ⟨trivial, trivial, trivial, by decide⟩
example : ¬ encouragedMultiPort True True True 1 := by
  unfold encouragedMultiPort
  decide
example : ¬ encouragedMultiPort True True False 3 := by
  unfold encouragedMultiPort
  decide
```

</details>

### [上海市促进长三角政务服务“一网通办”规定](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca)

索引公布日 2026-03-31，施行日 2026-05-01。

> 第六条　本市与江苏省、浙江省、安徽省创新长三角政务服务“一网通办”服务模式，优化整合办理流程，强化跨省（市）、跨部门、跨层级协同和数据共享，实现接续办、集成办、免申办：
> （一）对需要跨省（市）多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请，多地协同接续办理；
> （二）对涉及多个部门、关联性强、办理量大、办理时间相对集中的跨省（市）办理事项，逐步实现一次申请，高效集成办理；
> （三）对惠企利民政策，依托长三角政务服务“一网通办”线上平台，建设企业和个人专属服务空间，主动推送跨省（市）适配政策，推动“免申即享”“直达快享”。

[第 6 条 · 第六条第二项 · 查看 Lean 形式化](上海市促进长三角政务服务“一网通办”规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第二项。跨省市事项涉及多个部门、关联性强、办理量大且办理时间相对集中时，逐步实现一次申请、高效集成办理。 -/
def targetsIntegratedHandling
    (crossRegion multipleDepartments closelyRelated highVolume concentratedTiming : Bool) : Bool :=
  crossRegion && multipleDepartments && closelyRelated && highVolume && concentratedTiming

theorem crossRegionIntegratedHandlingApplies
    (crossRegion multipleDepartments closelyRelated highVolume concentratedTiming : Bool)
    (hRegion : crossRegion = true) (hDepartments : multipleDepartments = true)
    (hRelated : closelyRelated = true) (hVolume : highVolume = true)
    (hTiming : concentratedTiming = true) :
    targetsIntegratedHandling crossRegion multipleDepartments closelyRelated highVolume concentratedTiming = true := by
  simp [targetsIntegratedHandling, hRegion, hDepartments, hRelated, hVolume, hTiming]

example : targetsIntegratedHandling true true true true true = true := by decide
example : targetsIntegratedHandling true true true true false = false := by decide
```

</details>

### [上海市促进长三角生态绿色一体化发展示范区高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df)

索引公布日 2024-09-27，施行日 2024-09-28。

> 第十四条　在跨区域项目建设中，行政许可依法由本市和江苏省、浙江省的行政机关分别实施的，本市可以会同江苏省、浙江省共同确定一个行政机关受理行政许可申请，实行集中办理、联合办理。
> 在跨区域项目建设中，本市具有行政许可权的行政机关在其法定职权范围内，可以依法委托江苏省或者浙江省的行政机关实施行政许可。

[第 14 条 · 跨区域项目建设中的联合办理及委托许可 · 查看 Lean 形式化](上海市促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域项目建设中的联合办理及委托许可。分别实施许可时，可以共同确定一个行政机关受理；上海有许可权的机关可在其法定职权内依法委托江苏或浙江的行政机关实施许可。 -/
def maySelectJointReceiver (separateImplementation : Bool) : Bool :=
  separateImplementation

def mayDelegateCrossRegionalPermit
    (hasPermitPower withinStatutoryPower otherProvinceAgency lawfulDelegation : Bool) : Bool :=
  hasPermitPower && withinStatutoryPower && otherProvinceAgency && lawfulDelegation

theorem jointReceptionDoesNotExtendDelegationPower (hasPower agency lawful : Bool) :
    maySelectJointReceiver true = true ∧
    mayDelegateCrossRegionalPermit hasPower false agency lawful = false := by
  simp [maySelectJointReceiver, mayDelegateCrossRegionalPermit]

example : mayDelegateCrossRegionalPermit true true true true = true := by decide
example : mayDelegateCrossRegionalPermit true true false true = false := by decide
```

</details>

> 第五十七条　支持本市行政机关与江苏省、浙江省有关行政机关在示范区加强行政执法协同，建立跨区域、跨部门行政执法联动响应和协作机制，完善常态化联合监管、违法线索移送、案件移送、联合执法、执法协助、信息共享等工作。
> 对吴江区、嘉善县行政机关依法调查收集的证据材料，青浦区有关行政机关经审核符合证据效力要求的，可以作为行政执法证据使用。

[第 57 条 · 吴江区、嘉善县行政机关收集的证据在青浦区使用 · 查看 Lean 形式化](上海市促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 吴江区、嘉善县行政机关收集的证据在青浦区使用。吴江区或嘉善县行政机关依法收集的材料，经青浦区有关行政机关审核符合证据效力要求，可以作为行政执法证据使用。 -/
def mayUseAdministrativeEvidence
    (wujiangAgency jiashanAgency lawfullyCollected passedQingpuReview : Bool) : Bool :=
  (wujiangAgency || jiashanAgency) && lawfullyCollected && passedQingpuReview

theorem lawfulCollectionStillRequiresReview (wujiang jiashan : Bool) :
    mayUseAdministrativeEvidence wujiang jiashan true false = false := by
  simp [mayUseAdministrativeEvidence]

example : mayUseAdministrativeEvidence false true true true = true := by decide
example : mayUseAdministrativeEvidence true false false true = false := by decide
```

</details>

> 第六十四条　示范区先行启动区包括青浦区金泽镇、朱家角镇，吴江区黎里镇，嘉善县西塘镇、姚庄镇。
> 水乡客厅包括青浦区金泽镇、吴江区黎里镇、嘉善县西塘镇和姚庄镇各一部分，北至沪渝高速，南至丁陶公路—纽扣路，西至汾湖大道，东至金商公路。

[第 64 条 · 全文 · 查看 Lean 形式化](上海市促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。先行启动区覆盖三地五镇。 -/
def isLaunchAreaTown64 (town : String) : Bool :=
  ["青浦区金泽镇", "青浦区朱家角镇", "吴江区黎里镇", "嘉善县西塘镇", "嘉善县姚庄镇"].contains town
theorem launchAreaTown64 : isLaunchAreaTown64 "青浦区金泽镇" = true := by decide
example : isLaunchAreaTown64 "嘉善县姚庄镇" = true := by decide
example : isLaunchAreaTown64 "青浦区徐泾镇" = false := by decide
```

</details>

### [上海市信访条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4)

索引公布日 2018-05-24，施行日 2018-06-01。

> 第十六条　依法应当通过行政许可等行政程序处理或者依法可以通过诉讼、仲裁、行政复议等法定途径解决的事项，信访人应当依照法定程序向有关国家机关或者机构提出。

[第 16 条 · 全文 · 查看 Lean 形式化](上海市信访条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。属行政程序及司法仲裁复议途径的依法向相应机关或机构提出。 -/
def petitionLegalRoute16 (administrativeProcedure litigation arbitration reconsideration appropriateAuthority statutoryProcess : Bool) : Bool := (administrativeProcedure || litigation || arbitration || reconsideration) && appropriateAuthority && statutoryProcess
theorem petitionLegalRoute16Positive : petitionLegalRoute16 false false true true true true = true := rfl
example : petitionLegalRoute16 false false true true true true = true := rfl
example : petitionLegalRoute16 false false true true true false = false := rfl
```

</details>

> 第三十六条　信访人提出的信访事项，属于本机关法定职权范围并符合本条例第三十三条规定的，应当受理；属于本机关法定职权范围但应当通过相关法定程序处理的，按照相关法定程序处理。
> 对不属于本机关职权的信访事项或者依法应当通过诉讼、仲裁、行政复议等法定途径解决的信访事项，不予受理并告知信访人向有关国家机关或者机构提出。

[第 36 条 · 信访事项受理及分流 · 查看 Lean 形式化](上海市信访条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信访事项受理及分流。区分本机关职权、第三十三条的条件、本机关其他法定程序，以及诉讼等法定途径。 -/
inductive PetitionDisposition
  | accept | followOtherProcedure | rejectAndNotify

def petitionDisposition (withinAuthority meetsArticle33 internalProcedure externalProcedure : Bool) :
    Option PetitionDisposition :=
  if !withinAuthority || externalProcedure then some .rejectAndNotify
  else if internalProcedure then some .followOtherProcedure
  else if meetsArticle33 then some .accept
  else none

theorem outsideAuthorityRequiresNotice (meetsArticle33 internalProcedure externalProcedure : Bool) :
    petitionDisposition false meetsArticle33 internalProcedure externalProcedure =
      some .rejectAndNotify := rfl

example : petitionDisposition true true false false = some .accept := rfl
example : petitionDisposition true true false true = some .rejectAndNotify := rfl
```

</details>

> 第四十二条　有下列情形之一的，信访受理程序终结。信访人仍然以同一事实和理由提出投诉请求的，各级人民政府信访工作机构和其他行政机关不再受理，并应当对信访人做好说服、解释等工作：
> （一）经行政机关复核完毕的；
> （二）经市人民政府所属工作部门或者区人民政府核查完毕，且核查结果经市人民政府信访工作机构审核同意的。
> 前款第二项规定的信访事项核查应当履行调查核实、听证评议、集体研究、结论告知等程序，具体办法由市人民政府另行规定。

[第 42 条 · 受理程序终结后的同一投诉请求 · 查看 Lean 形式化](上海市信访条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理程序终结后的同一投诉请求。行政复核完成或者规定机关完成核查且市政府信访机构审核同意后，对同一事实和理由的重复投诉不再受理。 -/
def repeatComplaintBarred (reviewCompleted verificationCompleted cityApproval sameFacts sameReasons :
    Bool) : Bool :=
  (reviewCompleted || (verificationCompleted && cityApproval)) && sameFacts && sameReasons

theorem reviewedRepeatRequiresSameFactsAndReasons
    (verificationCompleted cityApproval sameFacts sameReasons : Bool) :
    repeatComplaintBarred true verificationCompleted cityApproval sameFacts sameReasons =
      (sameFacts && sameReasons) := rfl

example : repeatComplaintBarred false true true true true = true := rfl
example : repeatComplaintBarred false true false true true = false := rfl
```

</details>

> 第四十七条　信访工作机构对前来走访的传染病患者、疑似传染病患者，应当通知市和区卫生等部门按照《中华人民共和国传染病防治法》的有关规定处理。

[第 47 条 · 机关通知程序 · 查看 Lean 形式化](上海市信访条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关通知程序。来访者患者或疑似患者情形，信访机构通知市区卫生部门依法处理。 -/
def petitionHealthNotification47 (petitionOffice onsiteVisitor infected suspected notifiedHealthDepartments : Bool) : Bool := petitionOffice && onsiteVisitor && (infected || suspected) && notifiedHealthDepartments
theorem petitionHealthNotification47Positive : petitionHealthNotification47 true true false true true = true := rfl
example : petitionHealthNotification47 true true false true true = true := rfl
example : petitionHealthNotification47 true true false true false = false := rfl
```

</details>

### [上海市公共卫生应急管理条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34)

索引公布日 2020-10-27，施行日 2020-11-01。

> 第六十五条　公共卫生领域的预防、应急准备、应急处置等所需经费，列入各级人民政府财政预算予以保障。

[第 65 条 · 全文 · 查看 Lean 形式化](上海市公共卫生应急管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。公共卫生预防、准备或处置经费列入各级财政预算。 -/
def publicHealthEmergencyBudget65 (governmentFiscalBudget prevention preparedness response : Bool) : Bool := governmentFiscalBudget && (prevention || preparedness || response)
theorem publicHealthEmergencyBudget65Positive : publicHealthEmergencyBudget65 true false false true = true := rfl
example : publicHealthEmergencyBudget65 true false false true = true := rfl
example : publicHealthEmergencyBudget65 false false false true = false := rfl
```

</details>

> 第六十六条　本市加大科研投入力度，加强公共卫生科技攻关体系和能力建设，鼓励、扶持科研机构和有关企业研究开发用于公共卫生事件预防与处置的技术和设备，加快疫苗、诊断试剂、医疗器械与药品研发，推进病原学与流行病学研究。

[第 66 条 · 行政支持对象 · 查看 Lean 形式化](上海市公共卫生应急管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政支持对象。本市扶持科研机构及有关企业开展公共卫生预防处置领域研究。 -/
def publicHealthResearchSupport66 (municipalSupport researchInstitution relevantEnterprise publicHealthPreventionOrResponse : Bool) : Bool := municipalSupport && (researchInstitution || relevantEnterprise) && publicHealthPreventionOrResponse
theorem publicHealthResearchSupport66Positive : publicHealthResearchSupport66 true false true true = true := rfl
example : publicHealthResearchSupport66 true false true true = true := rfl
example : publicHealthResearchSupport66 false false true true = false := rfl
```

</details>

> 第七十六条　各级人民政府应当通过多元化解矛盾纠纷机制，引导公众通过调解、仲裁等非诉讼途径，化解因公共卫生事件引发的矛盾纠纷。
> 本市建立公共卫生事件法律服务应急保障机制。鼓励律师、公证、司法鉴定等行业协会组建专业团队，健全快速通道，为公众提供及时、便捷的公共法律服务。因公共卫生事件造成经营或者生活困难、提出法律援助需求的，可以免于经济状况审查，优先受理、快速办理。

[第 76 条 · 第三款法律援助经济状况审查豁免 · 查看 Lean 形式化](上海市公共卫生应急管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款法律援助经济状况审查豁免。公共卫生事件造成经营或生活困难，且提出法律援助需求时，可以免于经济状况审查。 -/
def reviewWaiverApplies (businessHardship livingHardship requestsAid : Bool) : Bool :=
  (businessHardship || livingHardship) && requestsAid

theorem noHardshipBlocksReviewWaiver (requestsAid : Bool) :
    reviewWaiverApplies false false requestsAid = false := by
  cases requestsAid <;> rfl

example : reviewWaiverApplies false true true = true := rfl
example : reviewWaiverApplies true false false = false := rfl
```

</details>

### [上海市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85)

索引公布日 2022-10-28，施行日 2022-10-28。

> 第三条　本市控烟工作实行“限定场所、分类管理、单位负责、公众参与、综合治理”的原则。

[第 3 条 · 控烟工作的治理原则 · 查看 Lean 形式化](上海市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控烟工作的治理原则。以合取表示条例并列列出的场所限定、分类管理、单位负责、公众参与和综合治理。 -/
def reflectsSmokingControlPrinciples (limitedSites classifiedManagement
    unitResponsibility publicParticipation integratedGovernance : Bool) : Bool :=
  limitedSites && classifiedManagement && unitResponsibility &&
    publicParticipation && integratedGovernance

theorem lackOfPublicParticipationFailsPrinciples (sites classes units governance : Bool) :
    reflectsSmokingControlPrinciples sites classes units false governance = false := by
  simp [reflectsSmokingControlPrinciples]

example : reflectsSmokingControlPrinciples true true true true true = true := by decide
example : reflectsSmokingControlPrinciples true false true true true = false := by decide
```

</details>

### [上海市公共文化服务保障与促进条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a)

索引公布日 2020-10-27，施行日 2021-01-01。

> 第三条　本市公共文化服务保障与促进工作，坚持社会主义先进文化前进方向，坚持以人民为中心的发展思想，按照"人民城市建设"的要求，以社会主义核心价值观为引领，遵循政府主导、社会参与，保障基本、优质均衡，开放共享、服务群众的原则，彰显海纳百川、追求卓越、开明睿智、大气谦和的城市精神。

[第 3 条 · 公共服务原则 · 查看 Lean 形式化](上海市公共文化服务保障与促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务原则。公共文化服务坚持政府主导和社会参与，保障基本均衡、开放共享并服务群众。 -/
def publicCulturePrinciples3 (publicCulturalServices governmentLeadership publicParticipation fundamentalsAndBalance openSharing publicService : Bool) : Bool := publicCulturalServices && governmentLeadership && publicParticipation && fundamentalsAndBalance && openSharing && publicService
theorem publicCulturePrinciples3Positive : publicCulturePrinciples3 true true true true true true = true := rfl
example : publicCulturePrinciples3 true true true true true true = true := rfl
example : publicCulturePrinciples3 true true true false true true = false := rfl
```

</details>

> 第二十二条　公共文化设施管理单位应当建立服务信息公示制度，通过其网站或者服务场所等途径向社会公开服务项目、服务内容、开放时间等服务信息。
> 公共文化设施临时停止开放或者更改开放时间的，除突发原因外，应当提前七日向社会公告。
> 文化等有关主管部门应当汇集公共文化设施服务信息，纳入本市"一网通办"平台，为公众提供查询服务。

[第 22 条 · 第二款，临时调整的公告 · 查看 Lean 形式化](上海市公共文化服务保障与促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，临时调整的公告。临时停止开放或者更改开放时间，除突发原因外，应提前七日向社会公告。 -/
def noticeRequirementMet (temporarilyClosed hoursChanged suddenReason : Bool)
    (daysOfPublicNotice : Nat) : Bool :=
  !(temporarilyClosed || hoursChanged) || suddenReason || decide (7 ≤ daysOfPublicNotice)

theorem six_days_insufficient :
    noticeRequirementMet true false false 6 = false := by decide

example : noticeRequirementMet false true false 7 = true := by decide
example : noticeRequirementMet false true false 6 = false := by decide
example : noticeRequirementMet true false true 0 = true := by decide
```

</details>

> 第三十八条　本市按照加快建设社会主义国际文化大都市的目标，坚持国家标准、突出上海特色，加强"上海文化"品牌建设，传承和发扬红色文化、海派文化、江南文化等特色文化，促进公共文化服务高质量发展。

[第 38 条 · 全文 · 查看 Lean 形式化](上海市公共文化服务保障与促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。坚持国家标准、突出上海特色，推进品牌及各类地方文化传承与公共文化服务。 -/
def shanghaiCulturalService38 (nationalStandards shanghaiCharacteristics shanghaiCultureBrand revolutionaryCulture haipaiCulture jiangnanCulture : Bool) : Bool := nationalStandards && shanghaiCharacteristics && shanghaiCultureBrand && (revolutionaryCulture || haipaiCulture || jiangnanCulture)
theorem shanghaiCulturalService38Positive : shanghaiCulturalService38 true true true false false true = true := rfl
example : shanghaiCulturalService38 true true true false false true = true := rfl
example : shanghaiCulturalService38 true false true false false true = false := rfl
```

</details>

### [上海市公共汽车和电车客运管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647)

索引公布日 2020-05-14，施行日 2020-05-15。

> 第一条　为了加强本市公共汽车和电车客运管理，维护营运秩序，提高服务质量，保障乘客和经营者的合法权益，促进公共汽车和电车客运的发展，根据本市实际情况，制定本条例。

[第 1 条 · 立法目的中的营运和服务 · 查看 Lean 形式化](上海市公共汽车和电车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的营运和服务。条例将维护营运秩序和提高服务质量同时列为立法目标 -/
def busServiceObjectives (protectsOperatingOrder improvesService : Bool) : Bool := protectsOperatingOrder && improvesService

theorem busServiceObjectivesRule (protectsOperatingOrder : Bool) : busServiceObjectives protectsOperatingOrder false = false := by simp [busServiceObjectives]

example : busServiceObjectives true true = true := by decide
example : busServiceObjectives true false = false := by decide
```

</details>

> 第十六条　市和区交通行政管理部门应当加强城市公共汽车和电车客运基础设施的建设；加强公共汽车和电车客运市场管理，查处无证经营行为；除特殊情况外，对已经确定经营者的线路不再开辟复线。

[第 16 条 · 复线开辟的一般限制 · 查看 Lean 形式化](上海市公共汽车和电车客运管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复线开辟的一般限制。已经确定经营者的线路原则上不再开辟复线，特殊情况除外 -/
def parallelLineBar (operatorSelected exceptional : Bool) : Bool := operatorSelected && !exceptional

theorem parallelLineBarRule : parallelLineBar true false = true := by simp [parallelLineBar]

example : parallelLineBar true false = true := by decide
example : parallelLineBar true true = false := by decide
```

</details>

> 第二十五条　需要暂停或者终止线路营运、站点使用的，经营者应当向市或者区交通行政管理部门提出书面申请，经审核批准后实施。
> 需要变更站点或者营运线路的，经营者应当向市运输管理处或者区运输管理机构提出书面申请，经市运输管理处或者区运输管理机构会同公安、建设等行政管理部门审核批准后实施。
> 线网规划调整的，市运输管理处或者区运输管理机构可以要求经营者实施营运调整，经营者应当予以执行。
> 道路、地下管线等城市基础设施施工或者道路状况影响营运安全的，市运输管理处或者区运输管理机构根据公安、建设等行政管理部门提出的意见，可以要求经营者实施营运调整，经营者应当予以执行。

[第 25 条 · 暂停或终止营运或站点使用的程序 · 查看 Lean 形式化](上海市公共汽车和电车客运管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂停或终止营运或站点使用的程序。经营者须向市或区交通行政管理部门提出书面申请并经审核批准后实施 -/
def suspensionProcedure (writtenApplicationToTransportAuthority approved : Bool) : Bool := writtenApplicationToTransportAuthority && approved

theorem suspensionProcedureRule (writtenApplicationToTransportAuthority : Bool) : suspensionProcedure writtenApplicationToTransportAuthority false = false := by simp [suspensionProcedure]

example : suspensionProcedure true true = true := by decide
example : suspensionProcedure true false = false := by decide
```

</details>

> 第二十六条　除不可抗力或者其他紧急情况外，经市运输管理处或者区运输管理机构批准实施营运调整的，经营者应当于实施之日的五日前，在线路各站点公开告示。
> 除不可抗力或者其他紧急情况外，市运输管理处或者区运输管理机构根据本条例第二十五条第三款、第四款规定实施营运调整的，应当于实施之日的十日前，在线路各站点公开告示营运调整和临时站点设置情况。
> 两条或者两条以上相关联的线路同时发生营运调整的，市运输管理处或者区运输管理机构还应当通过新闻媒体公开告示。

[第 26 条 · 主管机构实施调整的站点告示时限 · 查看 Lean 形式化](上海市公共汽车和电车客运管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机构实施调整的站点告示时限。通常情况下，机构依第二十五条第三款或第四款实施调整，须至少提前十日在线路各站点告示 -/
def authorityNoticeTiming (forceMajeure otherEmergency : Bool) (daysBefore : Nat) : Bool := forceMajeure || otherEmergency || decide (10 ≤ daysBefore)

theorem authorityNoticeTimingRule : authorityNoticeTiming false false 9 = false := by simp [authorityNoticeTiming]

example : authorityNoticeTiming false false 10 = true := by decide
example : authorityNoticeTiming false false 9 = false := by decide
```

</details>

> 第三十三条　乘客不得携带易燃、易爆、有毒、有放射性、有腐蚀性以及有可能危及人身和财产安全的其他危险物品，并应当遵守《乘坐规则》，文明乘车。经营者及其从业人员发现乘客违反规定的，应当对其进行劝阻和制止，经劝阻拒不改正的，可以拒绝为其提供营运服务；对坚持携带危险物品乘车的，应当立即报告公安机关。
> 危险物品的目录和样式由市公安部门和交通行政管理部门公告，经营者按照规定方式予以张贴。
> 乘客乘车应当按照规定支付车费。乘客未按规定支付车费的，经营者及其从业人员可以要求其补交车费，并可以对其按照营运收费标准的五倍加收车费。

[第 33 条 · 欠付车费的补交要求 · 查看 Lean 形式化](上海市公共汽车和电车客运管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 欠付车费的补交要求。乘客未按规定支付车费时，经营者及其从业人员可以要求补交 -/
def fareSupplementAllowed (farePaid fareDue : Nat) : Bool := decide (farePaid < fareDue)

theorem fareSupplementAllowedRule : fareSupplementAllowed 2 2 = false := by simp [fareSupplementAllowed]

example : fareSupplementAllowed 1 2 = true := by decide
example : fareSupplementAllowed 2 2 = false := by decide
```

</details>

> 第五十三条　本条例中有关用语的含义：
> （一）复线，是指总长度百分之七十以上与原线路重复的新线路，或者经过原线路主要客源段且起讫站点与原线路相近的新线路。
> （二）城镇，是指中心城、新城、中心镇、一般镇。
> （三）驾驶员、乘务员、调度员违章率，是指违反本条例规定的驾驶员、乘务员、调度员人次占经培训合格的驾驶员、乘务员、调度员总数的百分比。

[第 53 条 · 复线的定义 · 查看 Lean 形式化](上海市公共汽车和电车客运管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复线的定义。新线路与原线路重复长度占总长度百分之七十以上，或者同时经过原线路主要客源段且起讫站点相近，构成复线 -/
def isParallelLine (totalLength sharedLength : Nat) (mainSegment similarTermini : Bool) : Bool := (decide (0 < totalLength) && decide (70 * totalLength ≤ 100 * sharedLength)) || (mainSegment && similarTermini)

theorem isParallelLineRule (totalLength sharedLength : Nat) : isParallelLine totalLength sharedLength true true = true := by simp [isParallelLine]

example : isParallelLine 100 70 false false = true := by decide
example : isParallelLine 100 69 false false = false := by decide
```

</details>

### [上海市公园管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232)

索引公布日 2017-11-23，施行日 2017-12-01。

> 第十三条　任何单位和个人不得侵占、出租公园用地，不得以合作、合资或者其他方式，将公园用地改作他用。
> 各类建设项目不得穿越或者使用公园用地。
> 市政工程、公用设施、高压供电走廊等建设项目因特殊需要穿越或者使用公园用地的，应当征得市绿化行政管理部门同意后，报市人民政府批准，并就近补偿不少于占用面积的土地和补偿经济损失。
> 已建成的公园绿化用地的比例未达到国家有关规定的，应当逐步调整达到。

[第 13 条 · 建设项目特殊占用公园用地的条件 · 查看 Lean 形式化](上海市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目特殊占用公园用地的条件。特殊需要下，需经市绿化行政管理部门同意、市政府批准，就近补偿不少于占用面积的土地，并补偿经济损失。 -/
def specialUseConditions (special consent approval nearby lossCompensated : Bool)
    (occupied replacement : Nat) : Bool :=
  special && consent && approval && nearby && decide (occupied ≤ replacement) && lossCompensated

theorem insufficientAreaFails (special consent approval nearby lossCompensated : Bool)
    (occupied replacement : Nat) (h : replacement < occupied) :
    specialUseConditions special consent approval nearby lossCompensated occupied replacement = false := by
  simp [specialUseConditions, Nat.not_le.mpr h]

example : specialUseConditions true true true true true 100 100 = true := by decide
example : specialUseConditions true true true true true 100 99 = false := by decide
example : specialUseConditions true true true true false 100 100 = false := by decide
```

</details>

> 第十五条　公园的植物、动物、园林设施管理应当做到：
> （一）按照园林植物栽植和养护的技术规程，加强养护和管理，提高园林艺术水平；
> （二）加强对观赏动物的饲养、保护、繁育和研究，扩大珍稀、濒危动物种群，依法做好动物的引进、交换、调配工作；
> （三）保持建筑、游乐、服务等设施完好，标牌齐全完整；
> （四）依法对古树名木、文物古迹、优秀近代建筑实行重点保护。

[第 15 条 · 第（三）、（四）项 · 查看 Lean 形式化](上海市公园管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）、（四）项。公园确保建筑游乐服务设施完好及标牌齐全，依法重点保护古树、文物和近代建筑。 -/
def parkFacilitiesAndProtection15 (parkManagement facilitiesIntact signsComplete heritageProtected : Bool) : Bool := parkManagement && facilitiesIntact && signsComplete && heritageProtected
theorem parkFacilitiesAndProtection15Positive : parkFacilitiesAndProtection15 true true true true = true := rfl
example : parkFacilitiesAndProtection15 true true true true = true := rfl
example : parkFacilitiesAndProtection15 true true false true = false := rfl
```

</details>

### [上海市公安机关警务辅助人员管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d)

索引公布日 2022-06-22，施行日 2022-08-01。

> 第一条　为了规范本市公安机关警务辅助人员履行职责行为，强化监督管理，保障警务辅助人员合法权益，根据有关法律、行政法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法依据和本市实际 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据和本市实际。条例以有关法律行政法规为依据，并结合本市实际制定 -/
def auxiliaryPoliceLegalBasis (usesLegalBasis accountsForShanghai : Bool) : Bool := usesLegalBasis && accountsForShanghai

theorem auxiliaryPoliceLegalBasisRule (usesLegalBasis : Bool) : auxiliaryPoliceLegalBasis usesLegalBasis false = false := by simp [auxiliaryPoliceLegalBasis]

example : auxiliaryPoliceLegalBasis true true = true := by decide
example : auxiliaryPoliceLegalBasis true false = false := by decide
```

</details>

> 第二条　本市公安机关警务辅助人员的招聘、工作职责与规范、监督管理、职业保障等，适用本条例。

[第 2 条 · 招聘事项的适用范围 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招聘事项的适用范围。本市公安机关警务辅助人员的招聘适用条例 -/
def recruitmentCovered (localPoliceAgency auxiliaryRecruitment : Bool) : Bool := localPoliceAgency && auxiliaryRecruitment

theorem recruitmentCoveredRule (localPoliceAgency : Bool) : recruitmentCovered localPoliceAgency false = false := by simp [recruitmentCovered]

example : recruitmentCovered true true = true := by decide
example : recruitmentCovered true false = false := by decide
```

</details>

> 第三条　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据本市社会治安形势和公安工作实际需要，面向社会招聘，为公安机关日常运作和警务活动提供辅助支持的非人民警察身份人员。

[第 3 条 · 辅警人员定义中的招聘及身份 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警人员定义中的招聘及身份。辅警面向社会招聘，提供辅助支持且不具有人民警察身份 -/
def auxiliaryPersonnel (publiclyRecruited suppliesSupport isPeoplePolice : Bool) : Bool := publiclyRecruited && suppliesSupport && !isPeoplePolice

theorem auxiliaryPersonnelRule (publiclyRecruited suppliesSupport : Bool) : auxiliaryPersonnel publiclyRecruited suppliesSupport true = false := by simp [auxiliaryPersonnel]

example : auxiliaryPersonnel true true false = true := by decide
example : auxiliaryPersonnel true true true = false := by decide
```

</details>

> 第七条　辅警应当在公安机关及其人民警察的管理、指挥和监督下，依法开展警务辅助工作。辅警履行职责行为的后果，由所在公安机关承担。
> 辅警依法履行职责的行为受法律保护。公民、法人和其他组织应当支持和配合辅警依法履行职责。

[第 7 条 · 履职后果的承担 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职后果的承担。辅警履行职责行为的后果由所在公安机关承担 -/
def agencyBearsConsequences (conductInPerformanceOfDuties isEmployingAgency : Bool) : Bool := conductInPerformanceOfDuties && isEmployingAgency

theorem agencyBearsConsequencesRule (conductInPerformanceOfDuties : Bool) : agencyBearsConsequences conductInPerformanceOfDuties false = false := by simp [agencyBearsConsequences]

example : agencyBearsConsequences true true = true := by decide
example : agencyBearsConsequences true false = false := by decide
```

</details>

> 第九条　本市根据经济社会发展和社会治安形势，按照总量控制、倾斜基层、动态调整、分类使用的原则，科学配置辅警人员额度。
> 辅警人员额度确定的标准和程序，按照本市有关规定执行。

[第 9 条 · 人员额度标准和程序 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员额度标准和程序。人员额度确定的标准和程序均应依本市有关规定执行 -/
def staffingQuotaProcedure (followsLocalStandard followsLocalProcedure : Bool) : Bool := followsLocalStandard && followsLocalProcedure

theorem staffingQuotaProcedureRule (followsLocalStandard : Bool) : staffingQuotaProcedure followsLocalStandard false = false := by simp [staffingQuotaProcedure]

example : staffingQuotaProcedure true true = true := by decide
example : staffingQuotaProcedure true false = false := by decide
```

</details>

> 第十条　市公安机关在市公务员主管部门的指导下，遵循公开平等、竞争择优的原则，按照统一的标准和程序，招聘辅警。

[第 10 条 · 招聘标准和程序 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招聘标准和程序。市公安机关招聘辅警应按统一的标准和程序 -/
def recruitmentProcedure (usesUniformStandard usesUniformProcedure : Bool) : Bool := usesUniformStandard && usesUniformProcedure

theorem recruitmentProcedureRule (usesUniformStandard : Bool) : recruitmentProcedure usesUniformStandard false = false := by simp [recruitmentProcedure]

example : recruitmentProcedure true true = true := by decide
example : recruitmentProcedure true false = false := by decide
```

</details>

> 第十四条　辅警按照岗位职责分为文职辅警和勤务辅警。
> 文职辅警依法协助公安机关人民警察开展行政管理、技术支持、警务保障等工作。
> 勤务辅警依法协助公安机关人民警察开展执法执勤和其他勤务活动。

[第 14 条 · 文职辅警行政协助 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文职辅警行政协助。文职辅警可以依法协助人民警察开展行政管理工作 -/
def civilianAdministrativeSupport (isCivilianAuxiliary lawfulAdministrativeAssistance : Bool) : Bool := isCivilianAuxiliary && lawfulAdministrativeAssistance

theorem civilianAdministrativeSupportRule (isCivilianAuxiliary : Bool) : civilianAdministrativeSupport isCivilianAuxiliary false = false := by simp [civilianAdministrativeSupport]

example : civilianAdministrativeSupport true true = true := by decide
example : civilianAdministrativeSupport true false = false := by decide
```

</details>

> 第十五条　文职辅警根据公安机关的安排，可以开展下列警务辅助工作：
> （一）文书档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
> （二）心理咨询、医疗、翻译、计算机网络维护、数据分析、软件研发、安全监测、通讯保障、资金分析、非涉密财务管理、实验室分析、现场勘查、检验鉴定等技术支持工作；
> （三）除武器、警械外的警用装备保管和维护保养，后勤服务等警务保障工作；
> （四）国家规定可以开展的其他警务辅助工作。

[第 15 条 · 档案管理 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案管理。文职辅警根据公安机关安排可以开展文书档案管理 -/
def civilianRecordsWork (isCivilianAuxiliary assignedByPoliceAgency : Bool) : Bool := isCivilianAuxiliary && assignedByPoliceAgency

theorem civilianRecordsWorkRule (isCivilianAuxiliary : Bool) : civilianRecordsWork isCivilianAuxiliary false = false := by simp [civilianRecordsWork]

example : civilianRecordsWork true true = true := by decide
example : civilianRecordsWork true false = false := by decide
```

</details>

> 第十六条　勤务辅警根据公安机关的安排，可以开展下列警务辅助工作：
> （一）治安巡逻、值守；
> （二）疏导交通；
> （三）指导当事人自行协商处理轻微交通事故；
> （四）预防违法犯罪活动，发现违法犯罪行为及时制止或者向公安机关报告；
> （五）维护案（事）件现场秩序，保护案（事）件现场，救助受伤受困人员；
> （六）社会治安防范、交通安全、禁毒等宣传教育；
> （七）国家规定可以开展的其他警务辅助工作。

[第 16 条 · 交通事故协商指导 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通事故协商指导。勤务辅警依公安机关安排可指导当事人自行协商处理轻微交通事故 -/
def minorCollisionSettlementGuidance (isMinorTrafficAccident assignedByPoliceAgency : Bool) : Bool := isMinorTrafficAccident && assignedByPoliceAgency

theorem minorCollisionSettlementGuidanceRule (isMinorTrafficAccident : Bool) : minorCollisionSettlementGuidance isMinorTrafficAccident false = false := by simp [minorCollisionSettlementGuidance]

example : minorCollisionSettlementGuidance true true = true := by decide
example : minorCollisionSettlementGuidance true false = false := by decide
```

</details>

> 第十七条　勤务辅警根据公安机关的安排，在人民警察的带领下，可以协助开展下列工作：
> （一）治安检查，以及对人员聚集场所进行安全检查；
> （二）日常消防监督检查；
> （三）劝阻、纠正交通安全违法行为，采集交通违法信息；
> （四）对易制毒化学品企业进行检查，公开查缉毒品，以及对戒毒人员进行日常管理；
> （五）公安监管场所的管理勤务；
> （六）盘查、堵控、监控、看管违法犯罪嫌疑人；
> （七）对严重危害社会治安秩序或者危害公共安全、他人人身安全的行为，或者重大突发案件现场，采取相应的临时性措施；
> （八）参加自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应对处置工作；
> （九）接报案、受案登记、接受证据、信息采集、文书送达、调解等行政案件办理工作；
> （十）国家规定可以协助开展的其他工作。
> 公安机关安排人民警察带领辅警从事前款工作的，应当符合法律、法规和规章关于人民警察人数的要求。

[第 17 条 · 行政案件文书送达协助 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政案件文书送达协助。勤务辅警依公安机关安排并在人民警察带领下可以协助行政案件文书送达 -/
def administrativeDocumentService (assignedByPoliceAgency ledByPeoplePolice : Bool) : Bool := assignedByPoliceAgency && ledByPeoplePolice

theorem administrativeDocumentServiceRule (assignedByPoliceAgency : Bool) : administrativeDocumentService assignedByPoliceAgency false = false := by simp [administrativeDocumentService]

example : administrativeDocumentService true true = true := by decide
example : administrativeDocumentService true false = false := by decide
```

</details>

> 第十八条　辅警不得从事下列工作：
> （一）从事涉及国家秘密的工作，办理涉及国家秘密的事项；
> （二）出具鉴定报告，认定交通事故责任；
> （三）作出行政许可、行政强制、行政处罚等行政处理决定；
> （四）执行刑事、行政强制措施；
> （五）开展案件调查取证、审核工作；
> （六）保管武器、警械；
> （七）国家规定不得从事的其他工作。
> 公安机关及其人民警察不得安排辅警从事只能由公安机关人民警察从事的工作，或者其他超越辅警职责范围的工作。

[第 18 条 · 行政处理决定 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处理决定。辅警不得作出行政许可、行政强制、行政处罚等行政处理决定 -/
def administrativeDecisionProhibited (auxiliary issuingDecision : Bool) : Bool := auxiliary && issuingDecision

theorem administrativeDecisionProhibitedRule : administrativeDecisionProhibited true true = true := by simp [administrativeDecisionProhibited]

example : administrativeDecisionProhibited true true = true := by decide
example : administrativeDecisionProhibited true false = false := by decide
```

</details>

> 第十九条　辅警应当遵守下列纪律要求：
> （一）遵守宪法、法律、法规和规章；
> （二）服从公安机关管理，听从人民警察指挥；
> （三）忠于职守，文明履职；
> （四）保守国家秘密和工作秘密，对在履行职责中知悉的商业秘密、个人隐私和个人信息予以保密；
> （五）国家和本市规定的其他纪律要求。

[第 19 条 · 履职所获个人信息的保密 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职所获个人信息的保密。辅警对履行职责中知悉的个人信息负有保密义务 -/
def personalInformationConfidentiality (personalInformation learnedInPerformanceOfDuties : Bool) : Bool := personalInformation && learnedInPerformanceOfDuties

theorem personalInformationConfidentialityRule (personalInformation : Bool) : personalInformationConfidentiality personalInformation false = false := by simp [personalInformationConfidentiality]

example : personalInformationConfidentiality true true = true := by decide
example : personalInformationConfidentiality true false = false := by decide
```

</details>

> 第二十三条　辅警履行职责，遇有下列情形之一的，应当回避；当事人或者其法定代理人也有权要求其回避：
> （一）是案件的当事人或者当事人的近亲属的；
> （二）本人或者其近亲属与案件有利害关系的；
> （三）本人与案件当事人有其他关系，可能影响公正履职的。
> 前款规定的回避，由辅警所在公安机关决定。

[第 23 条 · 回避事由 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回避事由。当事人或其近亲属、本人或近亲属与案件有利害关系，以及其他可能影响公正履职的关系均触发回避 -/
def auxiliaryRecusal (partyOrRelative caseInterest otherRelationship affectsImpartiality : Bool) : Bool := partyOrRelative || caseInterest || (otherRelationship && affectsImpartiality)

theorem auxiliaryRecusalRule (otherRelationship affectsImpartiality : Bool) : auxiliaryRecusal false true otherRelationship affectsImpartiality = true := by simp [auxiliaryRecusal]

example : auxiliaryRecusal false true false false = true := by decide
example : auxiliaryRecusal false false true false = false := by decide
```

</details>

> 第二十六条　辅警实行层级化管理，由高至低设置为一至七级。
> 公安机关应当综合辅警思想政治素质、工作业绩、业务能力、履职年限、考核奖励等情况，按照规定标准和程序，对辅警层级进行评定或者升降。

[第 26 条 · 层级范围 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 层级范围。辅警由高至低设一至七级 -/
def validAuxiliaryGrade (grade : Nat) : Bool := decide (1 ≤ grade ∧ grade ≤ 7)

theorem validAuxiliaryGradeRule : validAuxiliaryGrade 8 = false := by simp [validAuxiliaryGrade]

example : validAuxiliaryGrade 7 = true := by decide
example : validAuxiliaryGrade 8 = false := by decide
```

</details>

> 第二十八条　公安机关应当建立健全辅警违纪违规惩戒机制，对辅警违反纪律要求或者相关规章制度、妨碍公安机关正常工作秩序、损害公安机关声誉等行为，视情节轻重，给予相应惩戒。

[第 28 条 · 对应惩戒 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对应惩戒。公安机关针对辅警的违纪违规等行为须按情节轻重给予相应惩戒 -/
def disciplinaryResponse (addressesMisconduct proportionateToSeverity : Bool) : Bool := addressesMisconduct && proportionateToSeverity

theorem disciplinaryResponseRule (addressesMisconduct : Bool) : disciplinaryResponse addressesMisconduct false = false := by simp [disciplinaryResponse]

example : disciplinaryResponse true true = true := by decide
example : disciplinaryResponse true false = false := by decide
```

</details>

> 第二十九条　辅警履行职责应当接受社会监督。对辅警的违纪违规行为，任何单位和个人有权向公安机关举报、投诉。
> 公安机关应当建立健全举报投诉受理和反馈机制，依法依规处理有关辅警的举报、投诉，并将处理结果告知举报人、投诉人。

[第 29 条 · 举报投诉处理结果告知 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉处理结果告知。公安机关依法依规处理举报投诉并告知举报人或投诉人处理结果 -/
def complaintFollowUp (processedUnderApplicableRules notifiedComplainant : Bool) : Bool := processedUnderApplicableRules && notifiedComplainant

theorem complaintFollowUpRule (processedUnderApplicableRules : Bool) : complaintFollowUp processedUnderApplicableRules false = false := by simp [complaintFollowUp]

example : complaintFollowUp true true = true := by decide
example : complaintFollowUp true false = false := by decide
```

</details>

> 第三十一条　辅警依法享有基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等社会保险和住房公积金等社会保障待遇，以及体检、慰问、补助等福利待遇。

[第 31 条 · 社会保障待遇 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会保障待遇。辅警依法享有基本养老保险和住房公积金待遇 -/
def auxiliarySocialBenefits (basicPensionInsurance housingProvidentFund : Bool) : Bool := basicPensionInsurance && housingProvidentFund

theorem auxiliarySocialBenefitsRule (basicPensionInsurance : Bool) : auxiliarySocialBenefits basicPensionInsurance false = false := by simp [auxiliarySocialBenefits]

example : auxiliarySocialBenefits true true = true := by decide
example : auxiliarySocialBenefits true false = false := by decide
```

</details>

> 第三十三条　辅警依法参加工会组织，享有相关权利，承担相应义务。

[第 33 条 · 工会参加的法律效果 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会参加的法律效果。辅警依法参加工会组织并享有相关权利、承担相应义务 -/
def auxiliaryUnionParticipation (enjoysUnionRights assumesUnionDuties : Bool) : Bool := enjoysUnionRights && assumesUnionDuties

theorem auxiliaryUnionParticipationRule (enjoysUnionRights : Bool) : auxiliaryUnionParticipation enjoysUnionRights false = false := by simp [auxiliaryUnionParticipation]

example : auxiliaryUnionParticipation true true = true := by decide
example : auxiliaryUnionParticipation true false = false := by decide
```

</details>

> 第三十六条　经市公务员主管部门批准，公安机关可以从特别优秀的辅警中定向招录人民警察。

[第 36 条 · 定向招录 · 查看 Lean 形式化](上海市公安机关警务辅助人员管理条例.lean#L272)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定向招录。经市公务员主管部门批准，公安机关可以从特别优秀的辅警中定向招录人民警察 -/
def targetedRecruitmentEligible (exceptionallyOutstandingAuxiliary municipalCivilServiceApproval : Bool) : Bool := exceptionallyOutstandingAuxiliary && municipalCivilServiceApproval

theorem targetedRecruitmentEligibleRule (exceptionallyOutstandingAuxiliary : Bool) : targetedRecruitmentEligible exceptionallyOutstandingAuxiliary false = false := by simp [targetedRecruitmentEligible]

example : targetedRecruitmentEligible true true = true := by decide
example : targetedRecruitmentEligible true false = false := by decide
```

</details>

### [上海市公路管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第三十九条　新建、扩建、改建的公路竣工后五年内或者大修的公路竣工后三年内，不得挖掘。因特殊情况需要挖掘的，应当按照规定向市交通行政管理部门或者区交通行政管理部门交纳掘路修复费一至五倍的费用；影响交通安全的，还应当经公安交通管理部门批准。
> 因地下管线设施发生故障需要挖掘公路及公路用地进行紧急抢修的，抢修单位可以先行掘路，但应当立即通知市交通行政管理部门或者区交通行政管理部门和公安交通管理部门，并且在二十四小时内补办紧急掘路手续。

[第 39 条 · 第一款 · 查看 Lean 形式化](上海市公路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。以是否仍在法定保护期作为输入，仅建模非紧急挖掘及特殊情形的费用和同意条件。 -/
def nonEmergencyDigComplies (inProtectedPeriod specialNeed affectsTraffic approved : Bool)
    (repairFeeMultiplier : Rat) : Prop :=
  inProtectedPeriod = true →
    specialNeed = true ∧ 1 ≤ repairFeeMultiplier ∧ repairFeeMultiplier ≤ 5 ∧
      (affectsTraffic = true → approved = true)

theorem protectedTrafficDigNeedsApproval (inPeriod special traffic approval : Bool)
    (multiplier : Rat) (hp : inPeriod = true) (ht : traffic = true)
    (h : nonEmergencyDigComplies inPeriod special traffic approval multiplier) :
    approval = true :=
  (h hp).2.2.2 ht

example : nonEmergencyDigComplies true true true true 5 := by
  intro _
  exact ⟨rfl, by decide, by decide, fun _ => rfl⟩
example : ¬ nonEmergencyDigComplies true true true false 5 := by
  intro h
  cases protectedTrafficDigNeedsApproval true true true false 5 rfl rfl h
```

</details>

> 第四十条　跨越、穿越公路修建桥梁或者架设、埋设管线等设施的，以及在公路用地范围内架设、埋设管线、电缆等设施的，应当事先经市交通行政管理部门或者区交通行政管理部门同意；影响交通安全的，还须征得公安交通管理部门的同意。
> 因公路改建、扩建需要拆除或者移动前款所述管线的，管线单位应当及时予以拆除、迁移。

[第 40 条 · 第一款 · 查看 Lean 形式化](上海市公路管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。对本款所列涉路设施建设，须事先取得交通行政管理部门同意；影响交通安全时还须取得公安交通管理部门同意。 -/
def facilityConsents (affectsTraffic transportConsent policeConsent : Bool) : Prop :=
  transportConsent = true ∧ (affectsTraffic = true → policeConsent = true)

theorem trafficAffectingFacilityNeedsBothConsents (affectsTraffic transport police : Bool)
    (ht : affectsTraffic = true) (h : facilityConsents affectsTraffic transport police) :
    transport = true ∧ police = true :=
  ⟨h.1, h.2 ht⟩

example : facilityConsents false true false := by
  exact ⟨rfl, by simp⟩
example : ¬ facilityConsents true true false := by
  intro h
  cases (trafficAffectingFacilityNeedsBothConsents true true false rfl h).2
```

</details>

### [上海市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24)

国家库快照版本 4028abcc612777930161285ce97d1c24。

> 第三十二条　本市设立的犬只收容所，负责收容下列犬只：
> （一）走失犬只；
> （二）流浪犬只；
> （三）养犬人送交的犬只；
> （四）因养犬人违反本条例规定被收容的犬只。

[第 32 条 · 全条 · 查看 Lean 形式化](上海市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。本市设立的犬只收容所负责收容走失、流浪、养犬人送交或因养犬人违反本条例规定被收容的犬只。 -/
def cityShelterScope (lost stray surrendered takenForViolation : Bool) : Bool :=
  lost || stray || surrendered || takenForViolation

theorem violationIntakeWithinShelterScope (lost stray surrendered violation : Bool)
    (h : violation = true) : cityShelterScope lost stray surrendered violation = true := by
  simp [cityShelterScope, h]

example : cityShelterScope false true false false = true := by decide
example : cityShelterScope false false false false = false := by decide
```

</details>

> 第三十六条　相关行业协会、动物保护组织等社会团体经市公安部门认可，可以开展犬只的收容、领养工作，收容、领养的犬只不得用于经营活动。公安部门可以通过购买服务等形式予以支持，并履行监督职责。

[第 36 条 · 第一句 · 查看 Lean 形式化](上海市养犬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句。相关社会团体须经市公安部门认可方可开展收容、领养，收容、领养的犬只不得用于经营活动。 -/
def organizationIntakeComplies (recognized usedForBusiness : Bool) : Prop :=
  recognized = true ∧ usedForBusiness = false

theorem recognizedOrganizationCannotUseDogsForBusiness (recognized business : Bool)
    (hbusiness : business = true) : ¬ organizationIntakeComplies recognized business := by
  intro h
  rw [hbusiness] at h
  cases h.2

example : organizationIntakeComplies true false := ⟨rfl, rfl⟩
example : ¬ organizationIntakeComplies true true :=
  recognizedOrganizationCannotUseDogsForBusiness true true rfl
```

</details>

### [上海市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第二十条　居家养老服务，主要是通过上门、远程支持等方式，为老年人在其住所内提供的生活照料、常用临床护理等照护服务及其他支持性服务。

[第 20 条 · 服务范围 · 查看 Lean 形式化](上海市养老服务条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务范围。居家养老通过上门或远程方式向住所在家老人提供照料和支持。 -/
def homeCareDefinition20 (olderResident servicesInResidence homeVisit remoteSupport coveredCare : Bool) : Bool := olderResident && servicesInResidence && (homeVisit || remoteSupport) && coveredCare
theorem homeCareDefinition20Positive : homeCareDefinition20 true true false true true = true := rfl
example : homeCareDefinition20 true true false true true = true := rfl
example : homeCareDefinition20 true false false true true = false := rfl
```

</details>

> 第二十六条　社区养老服务，主要是依托社区养老服务设施或者场所，为老年人提供的日间照护、短期托养、助餐等服务以及其他支持性服务。

[第 26 条 · 全文 · 查看 Lean 形式化](上海市养老服务条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。社区养老依托设施场所提供日照、短托、助餐和支持服务。 -/
def communityCareDefinition26 (olderRecipient communityFacility dayCare shortStay meals supportService : Bool) : Bool := olderRecipient && communityFacility && (dayCare || shortStay || meals || supportService)
theorem communityCareDefinition26Positive : communityCareDefinition26 true true false false false true = true := rfl
example : communityCareDefinition26 true true false false false true = true := rfl
example : communityCareDefinition26 true false false false false true = false := rfl
```

</details>

> 第二十九条　乡镇人民政府、街道办事处应当开设社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供膳食加工配制、外送及集中用餐等服务，并保证膳食质量。
> 本市通过政府购买服务、合作共建等方式，支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区助餐服务。鼓励符合条件的养老机构或者机关、企业事业单位的食堂，为老年人提供社区助餐服务。

[第 29 条 · 第一款 · 查看 Lean 形式化](上海市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。以乡镇政府、街道办的社区助餐义务为范围，区分设置服务场所、服务内容和膳食质量。 -/
def communityMealDuties (site preparation delivery sharedDining quality : Bool) : Bool :=
  site && preparation && delivery && sharedDining && quality

theorem mealServicesStillRequireFoodQuality (site prep delivery dining quality : Bool)
    (h : communityMealDuties site prep delivery dining quality = true) :
    quality = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : communityMealDuties true true true true true = true := by decide
example : communityMealDuties true true true true false = false := by decide
```

</details>

> 第七十二条　养老服务机构对依法登记、备案承诺、履约服务、质量安全、应急管理、消防安全等承担主体责任，其主要负责人是第一责任人。

[第 72 条 · 全文 · 查看 Lean 形式化](上海市养老服务条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。养老服务机构对列举事项承担主体责任，主要负责人是第一责任人。 -/
def elderServiceAccountability72 (eldercareInstitution coveredComplianceDuty institutionResponsible primaryOfficerResponsible : Bool) : Bool := eldercareInstitution && coveredComplianceDuty && (institutionResponsible || primaryOfficerResponsible)
theorem elderServiceAccountability72Positive : elderServiceAccountability72 true true false true = true := rfl
example : elderServiceAccountability72 true true false true = true := rfl
example : elderServiceAccountability72 true false false true = false := rfl
```

</details>

> 第八十七条　营利性养老服务机构与非营利性养老服务机构提供同等基本养老服务的，在建设补助、运营补贴等方面享受同等待遇；政府投资建设的养老服务设施交由企业运营，与交由社会服务机构运营享受同等待遇。

[第 87 条 · 全条 · 查看 Lean 形式化](上海市养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。将同等基本服务的机构补助待遇与政府投资设施委托运营待遇的两项平等待遇规则分别编码。 -/
def elderCareParity (sameBasicServices publicInvestment equalSubsidies equalOperators : Bool) :
    Prop :=
  (sameBasicServices = true → equalSubsidies = true) ∧
    (publicInvestment = true → equalOperators = true)

theorem publicFacilityParityIndependentOfBasicServices
    (sameBasic publicInvestment subsidies operators : Bool)
    (hp : publicInvestment = true)
    (h : elderCareParity sameBasic publicInvestment subsidies operators) :
    operators = true :=
  h.2 hp

example : elderCareParity false true false true := ⟨by simp, fun _ => rfl⟩
example : ¬ elderCareParity false true false false := by
  intro h
  cases publicFacilityParityIndependentOfBasicServices false true false false rfl h
```

</details>

### [上海市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第二十八条　客运服务驾驶员对不遵守本条例第二十五条、第二十七条规定的乘客可拒绝提供运送服务。

[第 28 条 · 全文 · 查看 Lean 形式化](上海市出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。客运驾驶员可拒载违反第25或27条规定的乘客。 -/
def taxiServiceRefusal28 (passengerServiceDriver violatesArticle25 violatesArticle27 : Bool) : Bool := passengerServiceDriver && (violatesArticle25 || violatesArticle27)
theorem taxiServiceRefusal28Positive : taxiServiceRefusal28 true false true = true := rfl
example : taxiServiceRefusal28 true false true = true := rfl
example : taxiServiceRefusal28 true false false = false := rfl
```

</details>

### [上海市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第二十五条　拟提请常务委员会会议审议的地方性法规案，应当在会议举行的三十日前将法规案送常务委员会；未按规定期限送达的，一般不列入该次常务委员会会议议程。

[第 25 条 · 全条 · 查看 Lean 形式化](上海市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。不迟于会议举行前三十日送达；迟送时一般不列入该次议程，保留原文的一般性限定。 -/
def deliveredOnTime (deliveryDay meetingDay : Nat) : Prop :=
  deliveryDay + 30 ≤ meetingDay

theorem lateDeliveryMissesAgendaDeadline (delivery meeting : Nat)
    (h : meeting < delivery + 30) : ¬ deliveredOnTime delivery meeting :=
  Nat.not_le_of_lt h

example : deliveredOnTime 20 50 := by
  unfold deliveredOnTime
  decide
example : ¬ deliveredOnTime 21 50 := by
  unfold deliveredOnTime
  decide
```

</details>

> 第三十一条　常务委员会会议第二次审议地方性法规案，先在全体会议上听取法制委员会关于法规草案审议结果的报告，再由全体会议或者分组会议对法规草案修改稿进行审议。

[第 31 条 · 全文 · 查看 Lean 形式化](上海市制定地方性法规条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。法规案二审先全会听法委报告，再由全会或分组审议修改稿。 -/
def secondReadingProcedure31 (secondReading plenaryHearsLegalCommitteeReport plenaryOrGroupConsidersRevision : Bool) : Bool := secondReading && plenaryHearsLegalCommitteeReport && (plenaryOrGroupConsidersRevision)
theorem secondReadingProcedure31Positive : secondReadingProcedure31 true true true = true := rfl
example : secondReadingProcedure31 true true true = true := rfl
example : secondReadingProcedure31 true false true = false := rfl
```

</details>

> 第七十五条　交付市人民代表大会或者常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，并具备提请审议条件的，可以在表决的六个月后按照本条例规定的程序重新提出，由主席团决定是否列入会议议程，或者由主任会议决定是否提请常务委员会会议审议；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 75 条 · 全条中的重新提出条件和人大未通过案去向 · 查看 Lean 形式化](上海市制定地方性法规条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条中的重新提出条件和人大未通过案去向。以六个月等待期已结束为输入；原案未获通过、提案人仍认为必须制定且具备条件时才可按程序重新提出；人大未通过的重新提出案须由人大审议。 -/
inductive BillForum where
  | congress
  | standingCommittee
  deriving DecidableEq

def renewedBillRouteComplies (failed necessary eligible waited : Bool)
    (originalForum nextForum : BillForum) : Prop :=
  failed = true ∧ necessary = true ∧ eligible = true ∧ waited = true ∧
    (originalForum = .congress → nextForum = .congress)

theorem failedCongressBillReturnsToCongress (failed necessary eligible waited : Bool)
    (original next : BillForum) (hc : original = .congress)
    (h : renewedBillRouteComplies failed necessary eligible waited original next) :
    next = .congress :=
  h.2.2.2.2 hc

example : renewedBillRouteComplies true true true true .congress .congress :=
  ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩
example : ¬ renewedBillRouteComplies true true true true .congress .standingCommittee := by
  intro h
  cases failedCongressBillReturnsToCongress true true true true
    .congress .standingCommittee rfl h
```

</details>

### [上海市动物防疫条例](https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25)

索引公布日 2022-10-28，施行日 2022-12-01。

> 第一条　为了加强对动物防疫活动的管理，预防、控制、净化、消灭动物疫病，促进养殖业健康发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据《中华人民共和国动物防疫法》等法律、行政法规的规定，结合本市实际，制定本条例。

[第 1 条 · 制定依据和立法目的 · 查看 Lean 形式化](上海市动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据和立法目的。条例依据动物防疫法等法律行政法规，结合本市实际，旨在加强动物防疫活动管理 -/
def animalRegulationPurpose (hasStatutoryBasis aimsToStrengthenAdministration : Bool) : Bool := hasStatutoryBasis && aimsToStrengthenAdministration

theorem animalRegulationPurposeRule (hasStatutoryBasis : Bool) : animalRegulationPurpose hasStatutoryBasis false = false := by simp [animalRegulationPurpose]

example : animalRegulationPurpose true true = true := by decide
example : animalRegulationPurpose true false = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内动物防疫及其监督管理活动。
> 进出境动物、动物产品的检疫，适用《中华人民共和国进出境动植物检疫法》等相关法律、行政法规的规定。国家对实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。

[第 2 条 · 地域及事项适用范围 · 查看 Lean 形式化](上海市动物防疫条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项适用范围。本市行政区域内动物防疫监督管理活动适用本条例 -/
def localAnimalHealthOversight (withinShanghai animalHealthOversight : Bool) : Bool := withinShanghai && animalHealthOversight

theorem localAnimalHealthOversightRule (withinShanghai : Bool) : localAnimalHealthOversight withinShanghai false = false := by simp [localAnimalHealthOversight]

example : localAnimalHealthOversight true true = true := by decide
example : localAnimalHealthOversight true false = false := by decide
```

</details>

> 第三条　动物防疫实行预防为主，预防与控制、净化、消灭相结合的工作方针，坚持综合防治、依法检疫、重点控制、全程监管的工作原则。

[第 3 条 · 全程监管原则 · 查看 Lean 形式化](上海市动物防疫条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全程监管原则。动物防疫坚持依法检疫和全程监管等工作原则 -/
def animalHealthOversightPrinciples (inspectionAccordingToLaw oversightThroughout : Bool) : Bool := inspectionAccordingToLaw && oversightThroughout

theorem animalHealthOversightPrinciplesRule (inspectionAccordingToLaw : Bool) : animalHealthOversightPrinciples inspectionAccordingToLaw false = false := by simp [animalHealthOversightPrinciples]

example : animalHealthOversightPrinciples true true = true := by decide
example : animalHealthOversightPrinciples true false = false := by decide
```

</details>

> 第四条　市、区人民政府对动物防疫工作实行统一领导，将动物防疫工作纳入国民经济和社会发展规划及年度计划，采取有效措施，稳定基层机构队伍，加强动物防疫队伍建设，建立健全动物防疫体系，制定并组织实施动物疫病防治规划。
> 乡镇人民政府、街道办事处应当组织群众做好本辖区的动物疫病预防与控制工作，并配备相应的动物防疫管理人员。村民委员会、居民委员会协助做好动物防疫工作，引导村民、居民依法履行动物防疫义务。

[第 4 条 · 规划与年度计划 · 查看 Lean 形式化](上海市动物防疫条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与年度计划。市区人民政府应将动物防疫工作同时纳入国民经济和社会发展规划及年度计划 -/
def animalHealthPlanning (inDevelopmentPlan inAnnualPlan : Bool) : Bool := inDevelopmentPlan && inAnnualPlan

theorem animalHealthPlanningRule (inDevelopmentPlan : Bool) : animalHealthPlanning inDevelopmentPlan false = false := by simp [animalHealthPlanning]

example : animalHealthPlanning true true = true := by decide
example : animalHealthPlanning true false = false := by decide
```

</details>

> 第五条　市、区农业农村部门是本行政区域内动物防疫工作的行政主管部门。未设置农业农村部门的相关区的动物防疫工作由区市场监督管理部门负责。市、区农业农村部门和相关区市场监督管理部门统称为动物防疫主管部门。市动物防疫主管部门应当加强对区动物防疫主管部门的业务指导、技术支持和工作监督。
> 发展改革、市场监管、卫生健康、绿化市容、商务、公安、交通、城管执法、财政、规划资源、生态环境、海关等有关部门在各自职责范围内，做好动物防疫工作。

[第 5 条 · 未设农业农村部门的区 · 查看 Lean 形式化](上海市动物防疫条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未设农业农村部门的区。未设农业农村部门的相关区由区市场监督管理部门主管动物防疫工作 -/
def marketRegulatorResponsible (hasAgricultureDepartment : Bool) : Bool := !hasAgricultureDepartment

theorem marketRegulatorResponsibleRule : marketRegulatorResponsible true = false := by simp [marketRegulatorResponsible]

example : marketRegulatorResponsible false = true := by decide
example : marketRegulatorResponsible true = false := by decide
```

</details>

> 第六条　市、区人民政府应当明确承担动物卫生监督和动物疫病预防控制工作职责的机构。
> 动物卫生监督机构负责动物、动物产品的检疫工作。
> 动物疫病预防控制机构承担动物疫病的监测、检测、诊断、流行病学调查、疫情报告以及其他预防、控制等技术工作；承担动物疫病净化、消灭的技术工作。
> 动物防疫主管部门应当加强对动物卫生监督机构、动物疫病预防控制机构的指导和监督。

[第 6 条 · 机构明确义务 · 查看 Lean 形式化](上海市动物防疫条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构明确义务。市区人民政府应明确承担动物卫生监督及动物疫病预防控制工作职责的机构 -/
def animalHealthAgenciesDesignated (supervisionAgencyDesignated preventionAgencyDesignated : Bool) : Bool := supervisionAgencyDesignated && preventionAgencyDesignated

theorem animalHealthAgenciesDesignatedRule (supervisionAgencyDesignated : Bool) : animalHealthAgenciesDesignated supervisionAgencyDesignated false = false := by simp [animalHealthAgenciesDesignated]

example : animalHealthAgenciesDesignated true true = true := by decide
example : animalHealthAgenciesDesignated true false = false := by decide
```

</details>

> 第七条　市、区人民政府应当将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫和无害化处理，流浪犬、猫的管控和处置，以及监督管理等所需经费纳入本级财政预算。

[第 7 条 · 本级财政预算 · 查看 Lean 形式化](上海市动物防疫条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。市区政府应将相关监督管理和流浪犬猫管控处置所需经费纳入本级财政预算 -/
def animalHealthBudget (oversightFundedLocally strayAnimalManagementFundedLocally : Bool) : Bool := oversightFundedLocally && strayAnimalManagementFundedLocally

theorem animalHealthBudgetRule (oversightFundedLocally : Bool) : animalHealthBudget oversightFundedLocally false = false := by simp [animalHealthBudget]

example : animalHealthBudget true true = true := by decide
example : animalHealthBudget true false = false := by decide
```

</details>

> 第八条　从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等与动物和动物产品相关活动的单位和个人，应当依照国家和本市的规定，做好免疫、消毒、检测、隔离、净化、消灭、无害化处理等动物防疫工作，承担动物防疫相关责任，防止疫病传播。

[第 8 条 · 相关经营活动的责任主体 · 查看 Lean 形式化](上海市动物防疫条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关经营活动的责任主体。从事相关活动的单位和个人按国家和本市规定承担动物防疫相关责任 -/
def regulatedAnimalBusinessDuty (coveredAnimalRelatedActivity unitOrIndividual : Bool) : Bool := coveredAnimalRelatedActivity && unitOrIndividual

theorem regulatedAnimalBusinessDutyRule (coveredAnimalRelatedActivity : Bool) : regulatedAnimalBusinessDuty coveredAnimalRelatedActivity false = false := by simp [regulatedAnimalBusinessDuty]

example : regulatedAnimalBusinessDuty true true = true := by decide
example : regulatedAnimalBusinessDuty true false = false := by decide
```

</details>

> 第九条　本市鼓励科研院所、高等学校、企业等创新研发动物疫病诊断、净化、防控技术，开展针对常见、多发动物疫病的新型生物兽药、兽用中药和兽用疫苗等的研制，为提升动物疫病防控水平提供技术支撑。
> 本市完善基层动物防疫人才培养、引进以及生活待遇保障等制度，对长期在基层服务的动物防疫人员在职称评审、晋升以及聘用中予以政策倾斜。

[第 9 条 · 基层人员待遇 · 查看 Lean 形式化](上海市动物防疫条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层人员待遇。对长期在基层服务的动物防疫人员在职称评审、晋升和聘用中给予政策倾斜 -/
def grassrootsPreference (longTermGrassrootsService animalHealthWorker : Bool) : Bool := longTermGrassrootsService && animalHealthWorker

theorem grassrootsPreferenceRule (longTermGrassrootsService : Bool) : grassrootsPreference longTermGrassrootsService false = false := by simp [grassrootsPreference]

example : grassrootsPreference true true = true := by decide
example : grassrootsPreference true false = false := by decide
```

</details>

> 第十条　本市推动建立长江三角洲区域以及与其他省市动物防疫工作协同机制，在动物检验检疫、防疫风险评估、疫情分析预警、无规定动物疫病区和无规定动物疫病生物安全隔离区建设等方面，开展协作及信息交流，保障区域公共卫生安全。
> 市域外农场行政管理机构、市动物防疫主管部门应当加强与农场所在地政府沟通，推进落实域外农场的动物防疫工作。

[第 10 条 · 域外农场联系 · 查看 Lean 形式化](上海市动物防疫条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 域外农场联系。市域外农场行政管理机构和市动物防疫主管部门应与农场所在地政府加强沟通 -/
def externalFarmLiaison (cityExternalFarmAdministratorCoordinates cityAnimalHealthAuthorityCoordinates : Bool) : Bool := cityExternalFarmAdministratorCoordinates && cityAnimalHealthAuthorityCoordinates

theorem externalFarmLiaisonRule (cityExternalFarmAdministratorCoordinates : Bool) : externalFarmLiaison cityExternalFarmAdministratorCoordinates false = false := by simp [externalFarmLiaison]

example : externalFarmLiaison true true = true := by decide
example : externalFarmLiaison true false = false := by decide
```

</details>

> 第十一条　市动物防疫主管部门根据国内外和本市动物疫情以及保护养殖业发展和人体健康的需要，可以会同市卫生健康、绿化市容、海关等部门开展本市动物疫病风险评估，并落实动物疫病预防、控制、净化、消灭等措施。
> 市动物防疫主管部门可以根据国家要求或者风险评估情况，作出禁止或者限制特定动物、动物产品调入或者调出本市的决定。对于禁止或者限制的特定动物、动物产品，任何单位和个人不得擅自调入或者调出本市。

[第 11 条 · 跨市调入调出决定权限 · 查看 Lean 形式化](上海市动物防疫条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市调入调出决定权限。市动物防疫主管部门可以根据国家要求或者风险评估情况作出调入调出限制决定 -/
def movementRestrictionBasis (nationalRequirement riskAssessment : Bool) : Bool := nationalRequirement || riskAssessment

theorem movementRestrictionBasisRule (riskAssessment : Bool) : movementRestrictionBasis true riskAssessment = true := by simp [movementRestrictionBasis]

example : movementRestrictionBasis true false = true := by decide
example : movementRestrictionBasis false false = false := by decide
```

</details>

> 第十二条　市动物防疫主管部门按照国家规定，制定本市动物疫病强制免疫计划；根据本市动物疫病流行情况，以及对养殖业和人体健康的危害程度，提出增加实施强制免疫的动物疫病病种和区域，报市人民政府批准后执行，并报国务院农业农村主管部门备案。
> 动物防疫主管部门负责组织实施动物疫病强制免疫计划，对饲养动物的单位和个人履行强制免疫义务的情况进行监督检查，评估本行政区域的强制免疫计划实施情况和效果，并将评估结果向社会公布。乡镇人民政府、街道办事处组织本辖区饲养动物的单位和个人做好强制免疫，协助做好监督检查；村民委员会、居民委员会协助做好相关工作。
> 饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和技术规范，对动物实施免疫接种，并按照国家有关规定，建立免疫档案、加施畜禽标识，确保可追溯。

[第 12 条 · 增加强制免疫病种和区域的程序 · 查看 Lean 形式化](上海市动物防疫条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增加强制免疫病种和区域的程序。提出增列病种和区域后报市人民政府批准后执行并报国务院农业农村主管部门备案 -/
def expandedPlanAdministrativeProcedure (municipalGovernmentApproval filedWithNationalAgricultureDepartment : Bool) : Bool := municipalGovernmentApproval && filedWithNationalAgricultureDepartment

theorem expandedPlanAdministrativeProcedureRule (municipalGovernmentApproval : Bool) : expandedPlanAdministrativeProcedure municipalGovernmentApproval false = false := by simp [expandedPlanAdministrativeProcedure]

example : expandedPlanAdministrativeProcedure true true = true := by decide
example : expandedPlanAdministrativeProcedure true false = false := by decide
```

</details>

> 第十三条　市动物防疫主管部门应当根据国家动物疫病监测计划，结合本市动物疫病流行特点，制定本市动物疫病监测计划。区动物防疫主管部门结合本行政区域实际情况，制定动物疫病监测计划实施方案。
> 绿化市容部门应当根据国家和本市有关规定，对候鸟等野生动物携带病原体的情况实施监测。
> 动物防疫、卫生健康、海关等部门按照各自职责，共同做好动物疫病或者人畜共患传染病的监测预警工作。

[第 13 条 · 区级实施方案 · 查看 Lean 形式化](上海市动物防疫条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区级实施方案。区动物防疫主管部门结合本行政区域实际制定动物疫病监测计划实施方案 -/
def districtMonitoringPlan (districtAuthorityFormulates reflectsDistrictCircumstances : Bool) : Bool := districtAuthorityFormulates && reflectsDistrictCircumstances

theorem districtMonitoringPlanRule (districtAuthorityFormulates : Bool) : districtMonitoringPlan districtAuthorityFormulates false = false := by simp [districtMonitoringPlan]

example : districtMonitoringPlan true true = true := by decide
example : districtMonitoringPlan true false = false := by decide
```

</details>

> 第十四条　本市支持动物饲养场建设无规定动物疫病生物安全隔离区，支持饲养动物的单位和个人开展动物疫病净化。
> 对于通过国家或者市级无规定动物疫病生物安全隔离区评估或者达到国家规定的净化标准的，市、区人民政府可以给予政策支持和经费补助。

[第 14 条 · 政策支持与经费补助 · 查看 Lean 形式化](上海市动物防疫条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策支持与经费补助。通过国家或市级生物安全隔离区评估，或达到国家净化标准的，市区人民政府可以给予政策支持和经费补助 -/
def governmentSupportEligible (nationalAssessment municipalAssessment nationalStandardMet : Bool) : Bool := nationalAssessment || municipalAssessment || nationalStandardMet

theorem governmentSupportEligibleRule (nationalStandardMet : Bool) : governmentSupportEligible false true nationalStandardMet = true := by simp [governmentSupportEligible]

example : governmentSupportEligible false true false = true := by decide
example : governmentSupportEligible false false false = false := by decide
```

</details>

> 第十五条　动物饲养场所、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所应当符合国家规定的动物防疫条件，开办者应当提前向所在地的区动物防疫主管部门提出申请，提交相关材料，经审查合格的可以依法取得动物防疫条件合格证。进境动物隔离场所还应当符合海关的要求。
> 动物饲养场所、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所应当通过建立车辆清洗消毒烘干中心等方式，保证运输动物、动物产品的车辆符合国家规定的动物防疫要求。

[第 15 条 · 防疫条件合格证申请 · 查看 Lean 形式化](上海市动物防疫条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防疫条件合格证申请。开办者应提前向所在地的区动物防疫主管部门申请并提交相关材料 -/
def facilityCertificateApplication (appliedInAdvanceToLocalDistrictAuthority submittedMaterials : Bool) : Bool := appliedInAdvanceToLocalDistrictAuthority && submittedMaterials

theorem facilityCertificateApplicationRule (appliedInAdvanceToLocalDistrictAuthority : Bool) : facilityCertificateApplication appliedInAdvanceToLocalDistrictAuthority false = false := by simp [facilityCertificateApplication]

example : facilityCertificateApplication true true = true := by decide
example : facilityCertificateApplication true false = false := by decide
```

</details>

> 第十六条　本市对饲养的犬只实施狂犬病强制免疫。
> 区动物防疫主管部门应当按照合理布局、方便接种的原则设置狂犬病免疫点。狂犬病免疫点应当与动物诊疗区域有物理隔离，相对独立。
> 狂犬病免疫点对犬只实施免疫接种，应当建立免疫档案，记录相关信息，出具市动物疫病预防控制机构统一制式的狂犬病免疫证明。
> 饲养犬只的单位和个人凭狂犬病免疫证明向所在地公安部门办理养犬登记。携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。
> 鼓励对饲养的猫实施狂犬病免疫，具体要求参照犬只的有关规定执行。

[第 16 条 · 养犬登记程序 · 查看 Lean 形式化](上海市动物防疫条例.lean#L206)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记程序。养犬单位或个人凭狂犬病免疫证明向所在地公安部门办理养犬登记 -/
def dogRegistrationProcedure (holdsRabiesCertificate registersWithLocalPolice : Bool) : Bool := holdsRabiesCertificate && registersWithLocalPolice

theorem dogRegistrationProcedureRule (holdsRabiesCertificate : Bool) : dogRegistrationProcedure holdsRabiesCertificate false = false := by simp [dogRegistrationProcedure]

example : dogRegistrationProcedure true true = true := by decide
example : dogRegistrationProcedure true false = false := by decide
```

</details>

> 第十七条　区公安、动物防疫等部门应当按照本市有关犬类管理的规定，做好本辖区流浪犬的相关管理工作。
> 街道办事处、乡镇人民政府组织协调居民委员会、村民委员会，采取必要措施，做好本辖区流浪犬、猫的管控和处置，防止疫病传播。区公安、动物防疫等部门加强对流浪犬、猫管控和处置的指导和支持。
> 鼓励相关行业协会、物业服务企业等参与对流浪犬、猫的管理。

[第 17 条 · 流浪犬猫管控协调 · 查看 Lean 形式化](上海市动物防疫条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流浪犬猫管控协调。街道办和乡镇政府组织协调居民委员会和村民委员会做好管控处置 -/
def strayAnimalCoordination (coordinatesResidentsCommittee coordinatesVillagersCommittee : Bool) : Bool := coordinatesResidentsCommittee && coordinatesVillagersCommittee

theorem strayAnimalCoordinationRule (coordinatesResidentsCommittee : Bool) : strayAnimalCoordination coordinatesResidentsCommittee false = false := by simp [strayAnimalCoordination]

example : strayAnimalCoordination true true = true := by decide
example : strayAnimalCoordination true false = false := by decide
```

</details>

> 第十八条　在商场等公共场所开设室内动物展示及互动体验场馆，提供观赏、接触、投喂动物等经营服务，按照国家和本市规定应当取得行政许可、办理相关手续的，应当依法办理，并接受相关部门的检查；其中涉及受保护野生动物的，还应当取得人工繁育许可证。
> 室内动物展示及互动体验场馆的经营者应当按照国家和本市规定，取得相关动物的检疫证明或者进境动物检疫合格证明，确保饲养动物的区域与其他区域相对独立，并根据动物的规模和种类，配备必要的专业防疫人员、设施设备和药物耗材，对动物采取免疫、检测、消毒、驱虫、隔离、防逃逸等有效防疫措施，避免动物传播疫病。
> 行政许可证、动物检疫证明等材料应当在经营场所的显著位置予以公示。
> 商场等公共场所的经营者应当对行政许可证、动物检疫证明等材料进行核实。

[第 18 条 · 文书公示 · 查看 Lean 形式化](上海市动物防疫条例.lean#L236)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文书公示。经营场所显著位置应公示行政许可证和动物检疫证明等材料 -/
def indoorExhibitionDisclosure (licenseProminentlyDisplayed quarantineCertificateProminentlyDisplayed : Bool) : Bool := licenseProminentlyDisplayed && quarantineCertificateProminentlyDisplayed

theorem indoorExhibitionDisclosureRule (licenseProminentlyDisplayed : Bool) : indoorExhibitionDisclosure licenseProminentlyDisplayed false = false := by simp [indoorExhibitionDisclosure]

example : indoorExhibitionDisclosure true true = true := by decide
example : indoorExhibitionDisclosure true false = false := by decide
```

</details>

> 第二十条　市、区人民政府应当根据上级重大动物疫情应急预案和本地区的实际情况，分别制定市、区重大动物疫情应急预案，定期开展培训和演练。动物防疫主管部门按照不同动物疫病病种及其流行特点和危害程度，结合本行政区域实际，分别制定实施方案。
> 动物防疫主管部门应当根据重大动物疫情应急预案的要求，科学储备应对重大动物疫情所需的生物制品、诊断试剂、消毒药物、防护用品、防疫器械、交通和通讯工具等应急物资，并建立相应的管理制度，保障应急物资的及时供应。

[第 20 条 · 地方政府应急预案的制定依据 · 查看 Lean 形式化](上海市动物防疫条例.lean#L251)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府应急预案的制定依据。市区政府分别结合上级应急预案及本地区实际制定应急预案 -/
def emergencyPlanBasis (reflectsSuperiorPlan reflectsLocalCircumstances : Bool) : Bool := reflectsSuperiorPlan && reflectsLocalCircumstances

theorem emergencyPlanBasisRule (reflectsSuperiorPlan : Bool) : emergencyPlanBasis reflectsSuperiorPlan false = false := by simp [emergencyPlanBasis]

example : emergencyPlanBasis true true = true := by decide
example : emergencyPlanBasis true false = false := by decide
```

</details>

> 第二十一条　重大动物疫情发生后，市、区人民政府根据重大动物疫情应急预案，成立市级或者区级重大动物疫情应急处置指挥部，统一领导、指挥本市或者本区的重大动物疫情应急处置工作。
> 市动物防疫主管部门综合协调本市重大动物疫情的应急处置工作；公安、卫生健康、绿化市容、商务、市场监管、海关等有关部门和相关区人民政府、乡镇人民政府、街道办事处应当按照各自职责，共同做好重大动物疫情应急所需的物资紧急调度和运输、应急经费安排、疫区群众救济、人的疫病防治、动物及其产品市场监管、出入境检验检疫等工作。

[第 21 条 · 行政经费安排职责 · 查看 Lean 形式化](上海市动物防疫条例.lean#L264)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政经费安排职责。重大动物疫情发生后有关部门和地方政府按各自职责共同做好应急经费安排 -/
def emergencyFundingArrangement (majorOutbreakOccurred actorHasBudgetResponsibility : Bool) : Bool := majorOutbreakOccurred && actorHasBudgetResponsibility

theorem emergencyFundingArrangementRule (majorOutbreakOccurred : Bool) : emergencyFundingArrangement majorOutbreakOccurred false = false := by simp [emergencyFundingArrangement]

example : emergencyFundingArrangement true true = true := by decide
example : emergencyFundingArrangement true false = false := by decide
```

</details>

> 第二十三条　市、区人民政府可以根据重大动物疫病疫情防控工作需要，在一定区域、一定时间内禁止畜禽活体交易。

[第 23 条 · 活体交易临时禁止的适用范围 · 查看 Lean 形式化](上海市动物防疫条例.lean#L277)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活体交易临时禁止的适用范围。在依法设定的禁止区域及期限内，禁止畜禽活体交易 -/
def liveTradeBanApplies (withinDesignatedArea withinDesignatedPeriod : Bool) : Bool := withinDesignatedArea && withinDesignatedPeriod

theorem liveTradeBanAppliesRule (withinDesignatedArea : Bool) : liveTradeBanApplies withinDesignatedArea false = false := by simp [liveTradeBanApplies]

example : liveTradeBanApplies true true = true := by decide
example : liveTradeBanApplies true false = false := by decide
```

</details>

> 第二十四条　本市支持畜禽就近屠宰，采用冷链物流运输动物产品。除种畜、仔畜和符合"点对点"调运条件的畜禽外，逐步减少跨省份调运活畜禽。
> 畜禽调运应当直接运抵动物检疫合格证明标明的目的地，途中不得销售、调换、增减或者无正当理由转运。

[第 24 条 · 畜禽调运的到达要求 · 查看 Lean 形式化](上海市动物防疫条例.lean#L289)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽调运的到达要求。畜禽调运应直接运抵检疫合格证明标明的目的地 -/
def transportDestinationCompliance (arrivesDirectly matchesCertificateDestination : Bool) : Bool := arrivesDirectly && matchesCertificateDestination

theorem transportDestinationComplianceRule (arrivesDirectly : Bool) : transportDestinationCompliance arrivesDirectly false = false := by simp [transportDestinationCompliance]

example : transportDestinationCompliance true true = true := by decide
example : transportDestinationCompliance true false = false := by decide
```

</details>

> 第二十五条　通过道路向本市运输动物、动物产品的，应当经市人民政府设立的指定通道进入，并接受查证、验物、消毒等监督检查措施，经检查合格盖章后，方可进入本市。未经指定通道检查的，任何单位和个人不得接收。市动物防疫主管部门负责指定通道的管理，配备与指定通道监督检查工作相适应的执法人员以及辅助人员。
> 在非指定通道发现运输动物、动物产品的，由公安检查站、交通运政检查站交所在地的区动物防疫主管部门处理。非指定通道未设任何检查站的，由所在地的区人民政府设置公告牌、指示牌和禁令牌，必要时落实相关人员进行值勤检查。

[第 25 条 · 接收限制 · 查看 Lean 形式化](上海市动物防疫条例.lean#L302)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接收限制。任何单位和个人不得接收未经指定通道检查的动物或动物产品 -/
def receiptBar (coveredShipment inspectedAtDesignatedChannel : Bool) : Bool := coveredShipment && !inspectedAtDesignatedChannel

theorem receiptBarRule (coveredShipment : Bool) : receiptBar coveredShipment true = false := by simp [receiptBar]

example : receiptBar true false = true := by decide
example : receiptBar true true = false := by decide
```

</details>

> 第二十七条　动物饲养场（户）、动物隔离场所的病死动物由区动物防疫主管部门负责组织统一收集，送交动物和动物产品无害化处理场所处理。
> 动物饲养场因开展无规定动物疫病生物安全隔离区建设或者动物疫病净化，需要自行集中处理病死动物的，经区动物防疫主管部门批准，可以建设符合相关规定的自用的无害化处理场所。
> 不具备无害化处理能力的生产经营、科研教学、动物诊疗等单位，应当按照国家和本市有关规定，将需要无害化处理的动物、动物产品及其相关物品送交相关无害化处理场所，委托其进行处理。委托进行无害化处理的，相关单位应当与无害化处理场所签订合同，明确双方的权利义务。
> 任何单位和个人不得买卖、屠宰、加工、随意弃置病死动物、病害动物产品。

[第 27 条 · 委托处理合同 · 查看 Lean 形式化](上海市动物防疫条例.lean#L315)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托处理合同。委托无害化处理时，相关单位须与处理场所订立明确双方权利义务的合同 -/
def disposalServiceContract (contractWithDisposalFacility setsOutRightsAndDuties : Bool) : Bool := contractWithDisposalFacility && setsOutRightsAndDuties

theorem disposalServiceContractRule (contractWithDisposalFacility : Bool) : disposalServiceContract contractWithDisposalFacility false = false := by simp [disposalServiceContract]

example : disposalServiceContract true true = true := by decide
example : disposalServiceContract true false = false := by decide
```

</details>

> 第二十八条　财政对养殖环节的死亡动物、屠宰环节的病死动物和病害动物产品的无害化处理提供补助。具体补助标准和办法，由财政部门会同动物防疫主管部门制定。
> 对其他需要无害化处理的病死动物和病害动物产品，由处理场所按一定标准向委托人收取费用，收费标准应当公开，实行明码标价。

[第 28 条 · 委托处理收费公示 · 查看 Lean 形式化](上海市动物防疫条例.lean#L330)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托处理收费公示。其他病死动物和病害动物产品委托处理的收费标准应公开并明码标价 -/
def disposalFeesDisclosed (feeStandardPublic pricesClearlyMarked : Bool) : Bool := feeStandardPublic && pricesClearlyMarked

theorem disposalFeesDisclosedRule (feeStandardPublic : Bool) : disposalFeesDisclosed feeStandardPublic false = false := by simp [disposalFeesDisclosed]

example : disposalFeesDisclosed true true = true := by decide
example : disposalFeesDisclosed true false = false := by decide
```

</details>

> 第二十九条　从事动物诊疗活动的机构，应当具备国家规定的条件，并取得区动物防疫主管部门颁发的动物诊疗许可证。
> 动物诊疗机构应当在诊疗场所的显著位置悬挂动物诊疗许可证，公示从业人员基本情况和诊疗收费标准，并定期向颁发动物诊疗许可证的部门报告动物疫病诊疗情况。
> 动物诊疗机构应当按照规定落实防疫措施，做好诊疗活动中的安全防护、检验检测、消毒卫生、隔离、病死动物和诊疗废弃物处置等工作，不得在动物诊疗区域内从事动物销售、美容、寄养等其他经营活动。
> 本市对动物诊疗机构实施监督量化分级管理，具体办法由市动物防疫主管部门制定。

[第 29 条 · 诊疗收费公示及许可证悬挂 · 查看 Lean 形式化](上海市动物防疫条例.lean#L343)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诊疗收费公示及许可证悬挂。动物诊疗机构应在显著位置悬挂许可证并公示诊疗收费标准 -/
def veterinaryClinicDisclosure (licenseProminentlyPosted feeStandardPublished : Bool) : Bool := licenseProminentlyPosted && feeStandardPublished

theorem veterinaryClinicDisclosureRule (licenseProminentlyPosted : Bool) : veterinaryClinicDisclosure licenseProminentlyPosted false = false := by simp [veterinaryClinicDisclosure]

example : veterinaryClinicDisclosure true true = true := by decide
example : veterinaryClinicDisclosure true false = false := by decide
```

</details>

> 第三十条　本市按照国家规定实行官方兽医任命制度。官方兽医由市动物防疫主管部门按照程序确认，由动物防疫主管部门任命。官方兽医依法履行动物、动物产品检疫职责，任何单位和个人不得拒绝或者阻碍。
> 本市推进兽医社会化服务发展，支持执业兽医、乡村兽医以及取得相应资质的机构和组织依法参与动物免疫、动物诊疗、检疫辅助等工作。
> 动物防疫主管部门可以根据工作需要和有关要求，购买兽医社会化服务。

[第 30 条 · 官方兽医任命流程 · 查看 Lean 形式化](上海市动物防疫条例.lean#L358)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 官方兽医任命流程。官方兽医由市动物防疫主管部门按程序确认，再由动物防疫主管部门任命 -/
def officialVeterinarianAppointment (confirmedByCityAuthority appointedByAnimalHealthAuthority : Bool) : Bool := confirmedByCityAuthority && appointedByAnimalHealthAuthority

theorem officialVeterinarianAppointmentRule (confirmedByCityAuthority : Bool) : officialVeterinarianAppointment confirmedByCityAuthority false = false := by simp [officialVeterinarianAppointment]

example : officialVeterinarianAppointment true true = true := by decide
example : officialVeterinarianAppointment true false = false := by decide
```

</details>

> 第三十一条　本市依托政务服务"一网通办"和城市运行"一网统管"平台，推进动物防疫工作数字化转型，实现饲养、屠宰、经营、运输、无害化处理等全链条可追溯，以及动物疫病监测、重大动物疫情和人畜共患传染病疫情处置、动物防疫违法行为等信息互通与共享，提高动物疫病防控工作效能。

[第 31 条 · 政务平台依托 · 查看 Lean 形式化](上海市动物防疫条例.lean#L372)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务平台依托。本市依托一网通办和一网统管推进动物防疫工作数字化 -/
def animalHealthDigitalGovernance (usesGovernmentServicePlatform usesCityOperationsPlatform : Bool) : Bool := usesGovernmentServicePlatform && usesCityOperationsPlatform

theorem animalHealthDigitalGovernanceRule (usesGovernmentServicePlatform : Bool) : animalHealthDigitalGovernance usesGovernmentServicePlatform false = false := by simp [animalHealthDigitalGovernance]

example : animalHealthDigitalGovernance true true = true := by decide
example : animalHealthDigitalGovernance true false = false := by decide
```

</details>

### [上海市劳动合同条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf)

索引公布日 2001-11-15。

> 第三十六条　用人单位单方面解除职工劳动合同时，应当事先将理由通知工会，工会认为用人单位违反法律、法规和有关合同，要求重新研究处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。

[第 36 条 · 单方解除的工会程序 · 查看 Lean 形式化](上海市劳动合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单方解除的工会程序。单方解除前须告知理由。工会认为违反规定并要求重新研究处理时，须研究意见并书面反馈处理结果。 -/
def unionProcedureMet (unilateral reasonsGivenInAdvance unionAllegesViolation
    unionRequestsReview opinionConsidered writtenResult : Bool) : Prop :=
  unilateral = true → reasonsGivenInAdvance = true ∧
    (unionAllegesViolation = true → unionRequestsReview = true →
      opinionConsidered = true ∧ writtenResult = true)

theorem missingWrittenResultFailsAfterUnionRequest (reasonsGivenInAdvance opinionConsidered : Bool) :
    ¬ unionProcedureMet true reasonsGivenInAdvance true true opinionConsidered false := by
  intro h
  have result := ((h rfl).2 rfl rfl).2
  cases result

example : unionProcedureMet true true true true true true := by
  intro _
  exact ⟨rfl, fun _ _ => ⟨rfl, rfl⟩⟩
example : ¬ unionProcedureMet true true true true true false :=
  missingWrittenResultFailsAfterUnionRequest true true
```

</details>

> 第三十八条　劳动者患职业病或者因工负伤，被确认为完全或者大部分丧失劳动能力的，用人单位不得终止劳动合同，但经劳动合同当事人协商一致，并且用人单位按照规定支付伤残就业补助金的，劳动合同也可以终止。

[第 38 条 · 职业病或因工负伤后的终止限制 · 查看 Lean 形式化](上海市劳动合同条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业病或因工负伤后的终止限制。因职业病或因工负伤被确认为完全或大部分丧失劳动能力的，终止须同时满足协商一致及依规支付伤残就业补助金。 -/
def protectedTerminationBar (occupationalDisease workInjury substantialCapacityLoss agreed
    subsidyPaid : Bool) : Bool :=
  (occupationalDisease || workInjury) && substantialCapacityLoss && !(agreed && subsidyPaid)

theorem unpaidSubsidyBarsProtectedTermination (occupationalDisease workInjury agreed : Bool)
    (h : (occupationalDisease || workInjury) = true) :
    protectedTerminationBar occupationalDisease workInjury true agreed false = true := by
  cases agreed <;> simp [protectedTerminationBar, h]

example : protectedTerminationBar true false true true false = true := by decide
example : protectedTerminationBar false true true true true = false := by decide
```

</details>

> 第四十四条　用人单位根据本条例第三十二条第一款第（一）项的规定解除劳动合同的，除按规定给予经济补偿外，还应当给予不低于劳动者本人六个月工资收入的医疗补助费。

[第 44 条 · 指定解除事由的医疗补助费 · 查看 Lean 形式化](上海市劳动合同条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定解除事由的医疗补助费。依第三十二条第一款第一项解除时，医疗补助费不得低于本人六个月工资收入，且另行给予经济补偿。此处只建模医疗补助费最低金额，以相同货币单位计。 -/
def medicalAllowanceMinimumMet (specifiedTermination : Bool)
    (sixMonthsWages allowance : Nat) : Prop :=
  specifiedTermination = true → sixMonthsWages ≤ allowance

theorem belowSixMonthsFailsAllowanceMinimum (sixMonthsWages allowance : Nat)
    (h : allowance < sixMonthsWages) :
    ¬ medicalAllowanceMinimumMet true sixMonthsWages allowance := by
  intro meets
  exact Nat.not_le_of_lt h (meets rfl)

example : medicalAllowanceMinimumMet true 36000 36000 := by
  intro _
  decide
example : ¬ medicalAllowanceMinimumMet true 36000 35999 :=
  belowSixMonthsFailsAllowanceMinimum 36000 35999 (by decide)
```

</details>

### [上海市区人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc)

索引公布日 2021-12-29，施行日 2022-01-01。

> 第十一条　人大街道工委会议每季度至少召开一次，会议必须有过半数的人大街道工委组成人员出席。人大街道工委主任因故不能召集会议的，可以委托副主任召集。
> 人大街道工委年度工作计划、相关工作报告以及年度工作情况报告等重要事项，应当经人大街道工委会议讨论通过。
> 会议讨论通过有关事项，应当经人大街道工委全体组成人员的过半数同意。

[第 11 条 · 会议召开和表决人数 · 查看 Lean 形式化](上海市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议召开和表决人数。每季度至少召开一次，出席和通过事项所需同意人数均须超过全体组成人员半数。 -/
def meetsMeetingThresholds (quarterlyMeetings members present : Nat) : Prop :=
  1 ≤ quarterlyMeetings ∧ members < 2 * present

def meetsApprovalThreshold (members votesInFavor : Nat) : Prop :=
  members < 2 * votesInFavor

theorem no_quorum_at_exactly_half (quarterlyMeetings members present : Nat)
    (half : members = 2 * present) :
    ¬ meetsMeetingThresholds quarterlyMeetings members present := by
  intro meeting
  have threshold := meeting.2
  rw [half] at threshold
  exact (Nat.lt_irrefl _) threshold

example : meetsMeetingThresholds 1 6 4 := by
  unfold meetsMeetingThresholds
  decide

example : ¬ meetsApprovalThreshold 6 3 := by
  unfold meetsApprovalThreshold
  decide
```

</details>

### [上海市区和乡镇人民代表大会代表直接选举实施细则](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e)

索引公布日 2021-03-24，施行日 2021-04-01。

> 第十三条　中国人民解放军驻沪部队的代表名额，由所在区人民代表大会常务委员会根据驻军建制或者人数与驻军有关领导机关、人民武装部协商决定。

[第 13 条 · 代表名额决定程序 · 查看 Lean 形式化](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表名额决定程序。驻沪部队名额由所在区人大常委会依法协商决定。 -/
def stationedDeputyAllocation13 (districtStandingCommittee stationedUnitQuota consultation : Bool) : Bool := districtStandingCommittee && stationedUnitQuota && consultation
theorem stationedDeputyAllocation13Positive : stationedDeputyAllocation13 true true true = true := rfl
example : stationedDeputyAllocation13 true true true = true := rfl
example : stationedDeputyAllocation13 true true false = false := rfl
```

</details>

> 第十五条　选区的大小，按照每一选区选一名至三名代表划分。
> 本行政区域内各选区每一代表所代表的人口数应当大体相等。

[第 15 条 · 选区应选代表名额 · 查看 Lean 形式化](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选区应选代表名额。每一选区选一至三名代表。本行政区域各选区每一代表所代表的人口大体相等的要求未建模。 -/
def constituencySeatRange (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem overThreeSeatsFailsConstituencyRange (seats : Nat) (h : 3 < seats) :
    ¬ constituencySeatRange seats := by
  intro within
  exact Nat.not_le_of_lt h within.2

example : constituencySeatRange 3 := by unfold constituencySeatRange; decide
example : ¬ constituencySeatRange 4 := overThreeSeatsFailsConstituencyRange 4 (by decide)
```

</details>

> 第十九条　凡年满十八周岁具备选民资格的中华人民共和国公民，按选区进行选民登记。
> 年满十八周岁选民年龄的计算，以当地的选举日为标准。

[第 19 条 · 选举日年龄及按选区登记 · 查看 Lean 形式化](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举日年龄及按选区登记。具备选民资格的中国公民以当地选举日的年龄判断是否满十八周岁，达到条件的按选区登记。 -/
def districtRegistrationRequired (citizen eligible : Bool) (ageOnElectionDay : Nat) : Prop :=
  citizen = true ∧ eligible = true ∧ 18 ≤ ageOnElectionDay

theorem eligibleCitizenRegistersAtVotingAge (ageOnElectionDay : Nat)
    (h : 18 ≤ ageOnElectionDay) : districtRegistrationRequired true true ageOnElectionDay :=
  ⟨rfl, rfl, h⟩

example : districtRegistrationRequired true true 18 := eligibleCitizenRegistersAtVotingAge 18 (by decide)
example : ¬ districtRegistrationRequired true true 17 := by unfold districtRegistrationRequired; decide
```

</details>

> 第三十一条　正式代表候选人的人数应当多于应选代表名额的三分之一至一倍。

[第 31 条 · 正式代表候选人数的差额范围 · 查看 Lean 形式化](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正式代表候选人数的差额范围。以正式候选人数减去应选名额计差额，差额至少为应选名额的三分之一且至多为应选名额的一倍。用整数交叉相乘计算，不对分数作截断。 -/
def officialCandidateRange (seats candidates : Nat) : Prop :=
  seats < candidates ∧ seats ≤ 3 * (candidates - seats) ∧ candidates ≤ 2 * seats

theorem moreThanDoubleFailsCandidateRange (seats candidates : Nat)
    (h : 2 * seats < candidates) : ¬ officialCandidateRange seats candidates := by
  intro within
  exact Nat.not_le_of_lt h within.2.2

example : officialCandidateRange 3 4 := by unfold officialCandidateRange; decide
example : ¬ officialCandidateRange 3 7 := moreThanDoubleFailsCandidateRange 3 7 (by decide)
example : ¬ officialCandidateRange 4 5 := by unfold officialCandidateRange; decide
```

</details>

> 第三十七条　投票日期从选举日起，一般为一至三天。

[第 37 条 · 全文 · 查看 Lean 形式化](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。自选举日起计算，通常安排一至三日；本条未列出例外的具体条件。 -/
def inOrdinaryVotingWindow37 (electionDay scheduledFirstDay scheduledDays day : Nat) : Bool :=
  decide (scheduledFirstDay = electionDay ∧ 1 ≤ scheduledDays ∧ scheduledDays ≤ 3 ∧
    scheduledFirstDay ≤ day ∧ day < scheduledFirstDay + scheduledDays)
theorem ordinaryVotingThirdDay37 : inOrdinaryVotingWindow37 20 20 3 22 = true := by decide
example : inOrdinaryVotingWindow37 20 20 1 20 = true := by decide
example : inOrdinaryVotingWindow37 20 20 3 23 = false := by decide
example : inOrdinaryVotingWindow37 20 21 3 22 = false := by decide
```

</details>

> 第三十八条　选民凭选民证领取选票。选举一律采用无记名投票的方法。

[第 38 条 · 全文 · 查看 Lean 形式化](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。凭选民证领取并以无记名方式投票。 -/
def directElectionBallot38 (voterCredential secretBallot : Bool) : Bool := voterCredential && secretBallot
theorem directElectionBallot38Positive : directElectionBallot38 true true = true := rfl
example : directElectionBallot38 true true = true := rfl
example : directElectionBallot38 true false = false := rfl
```

</details>

### [上海市医疗保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808)

索引公布日 2024-12-31，施行日 2025-03-01。

> 第七条　工会、残疾人联合会、红十字会等群团组织，按照各自职责或者章程，发挥各自优势，协同做好医疗保障相关工作。

[第 7 条 · 全文 · 查看 Lean 形式化](上海市医疗保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。群团组织依职责或者章程开展医保协作。 -/
def medicalSupportCollaboration7 (massOrganization withinRoleOrCharter medicalCoverageWork : Bool) : Bool := massOrganization && withinRoleOrCharter && medicalCoverageWork
theorem medicalSupportCollaboration7Positive : medicalSupportCollaboration7 true true true = true := rfl
example : medicalSupportCollaboration7 true true true = true := rfl
example : medicalSupportCollaboration7 true false true = false := rfl
```

</details>

> 第四十条　本市在维护数据安全、保护个人信息和商业秘密前提下，依托医保大数据创新实验室平台等建立医疗机构、医疗保障部门与商业保险公司、医药企业间的数据合作利用机制，强化数据在创新药品研发、临床诊疗、商业健康保险产品开发等场景中的应用。
> 本市支持将创新性强、疗效确切、临床急需的创新药品和医疗器械纳入商业健康保险支付范围。

[第 40 条 · 第一款行政条件 · 查看 Lean 形式化](上海市医疗保障条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款行政条件。医保数据合作须维护数据安全及保护个人信息、商业秘密。 -/
def medicalDataCooperation40 (dataSecurity personalInformationProtection tradeSecretProtection authorizedDataCooperation : Bool) : Bool := dataSecurity && personalInformationProtection && tradeSecretProtection && authorizedDataCooperation
theorem medicalDataCooperation40Positive : medicalDataCooperation40 true true true true = true := rfl
example : medicalDataCooperation40 true true true true = true := rfl
example : medicalDataCooperation40 true false true true = false := rfl
```

</details>

> 第五十四条　医疗保障部门可以运用医疗保障智能监控和大数据分析手段，依托城市运行“一网统管”等平台，建立涵盖事前、事中、事后全流程的医疗保障智能监控体系，提升线索发现、调查取证、违规处理、结果应用等环节的监督管理效能。

[第 54 条 · 行政权限 · 查看 Lean 形式化](上海市医疗保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政权限。医保部门可依托市运行平台建立事前、事中、事后监督体系。 -/
def medicalOversightAuthority54 (medicalSecurityDepartment authorizedPlatform before during after : Bool) : Bool := medicalSecurityDepartment && authorizedPlatform && (before || during || after)
theorem medicalOversightAuthority54Positive : medicalOversightAuthority54 true true false true false = true := rfl
example : medicalOversightAuthority54 true true false true false = true := rfl
example : medicalOversightAuthority54 false true false true false = false := rfl
```

</details>

### [上海市华侨权益保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c)

索引公布日 2018-05-24，施行日 2018-06-01。

> 第二十七条　在本市居住的华侨因突发原因造成临时性困难的，其居住地的街道办事处和乡、镇人民政府应当给予必要的救助，其居住地的居民委员会、村民委员会协助做好相关救助工作。

[第 27 条 · 在沪居住华侨的临时困难救助 · 查看 Lean 形式化](上海市华侨权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在沪居住华侨的临时困难救助。在沪居住且困难由突发原因造成并具有临时性时，触发居住地街道办或乡镇政府的必要救助义务，以及居村委的协助义务。 -/
def rescueTrigger (livesLocally suddenCause temporaryHardship : Bool) : Bool :=
  livesLocally && suddenCause && temporaryHardship

theorem rescueTrigger_iff (livesLocally suddenCause temporaryHardship : Bool) :
    rescueTrigger livesLocally suddenCause temporaryHardship = true ↔
      livesLocally = true ∧ suddenCause = true ∧ temporaryHardship = true := by
  cases livesLocally <;> cases suddenCause <;> cases temporaryHardship <;> decide

example : rescueTrigger true true true = true := by decide
example : rescueTrigger true false true = false := by decide
example : rescueTrigger true true false = false := by decide
```

</details>

### [上海市单用途预付消费卡管理规定](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第二十二条　经营者提供的格式条款或者发布的通知、声明、店堂告示、消费者须知等，不得包含概不退款、记名单用途卡不予补办、经营者有权单方变更合同实质性内容、解释权归经营者以及其他排除或者限制消费者权利、减轻或者免除经营者责任、加重消费者责任等不公平、不合理的规定。
> 格式条款、通知、声明、店堂告示、消费者须知等包含前款所列内容的，其内容无效。

[第 22 条 · 全文 · 查看 Lean 形式化](上海市单用途预付消费卡管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。预付消费格式条款或告示含法定不公平内容的，该内容无效。 -/
def prepaidUnfairTermInvalid22 (operatorTermsOrNotice noRefund noReplacementForRegisteredCard unilateralMaterialChange exclusiveInterpretation otherUnfairBurden : Bool) : Bool := operatorTermsOrNotice && (noRefund || noReplacementForRegisteredCard || unilateralMaterialChange || exclusiveInterpretation || otherUnfairBurden)
theorem prepaidUnfairTermInvalid22Positive : prepaidUnfairTermInvalid22 true false false false true false = true := rfl
example : prepaidUnfairTermInvalid22 true false false false true false = true := rfl
example : prepaidUnfairTermInvalid22 false false false false true false = false := rfl
```

</details>

### [上海市历史文化名镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917)

索引公布日 2025-12-30，施行日 2026-03-01。

> 第十三条　在历史文化名镇核心保护范围内不得进行新建、扩建活动，但新建、扩建必要的基础设施和公共服务设施除外；新建、扩建必要的基础设施和公共服务设施，应当按照国家和本市规定办理相关手续。
> 历史文化名镇建设控制地带内新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求；建筑物、构筑物的高度、体量、色彩等，应当与核心保护范围传统格局、历史风貌相协调。

[第 13 条 · 第一款，核心保护范围内的新建、扩建活动 · 查看 Lean 形式化](上海市历史文化名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，核心保护范围内的新建、扩建活动。原则上禁止新建、扩建，必要的基础设施或者公共服务设施适用例外，但仍需办理相关手续。 -/
def coreConstructionCompliant
    (necessaryInfrastructure necessaryPublicService proceduresCompleted : Bool) : Bool :=
  (necessaryInfrastructure || necessaryPublicService) && proceduresCompleted

theorem coreConstructionFailsWithoutProcedure
    (necessaryInfrastructure necessaryPublicService : Bool) :
    coreConstructionCompliant necessaryInfrastructure necessaryPublicService false = false := by
  cases necessaryInfrastructure <;> cases necessaryPublicService <;> rfl

example : coreConstructionCompliant false true true = true := by decide
example : coreConstructionCompliant false false true = false := by decide
example : coreConstructionCompliant true false false = false := by decide
```

</details>

### [上海市反不正当竞争条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8)

国家库快照版本 4028abcc612777930161285b84311ad8。

> 第十六条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。但有下列情形之一的除外：
> （一）销售鲜活商品；
> （二）处理有效期限即将到期的商品或者其他积压的商品；
> （三）季节性降价；
> （四）因清偿债务、转产、歇业、拆迁降价销售商品。

[第 16 条 · 第十六条低价销售及法定例外 · 查看 Lean 形式化](上海市反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条低价销售及法定例外。以下模型比较价格与成本，并分别记录排挤目的与是否存在任一列举例外。 -/
def belowCostSaleProhibited (price cost : Nat) (exclusionaryPurpose listedException : Bool) : Bool :=
  decide (price < cost) && exclusionaryPurpose && !listedException

theorem belowCostWithoutExceptionProhibited (price cost : Nat) (h : price < cost) :
    belowCostSaleProhibited price cost true false = true := by
  simp [belowCostSaleProhibited, h]

example : belowCostSaleProhibited 99 100 true false = true := by decide
example : belowCostSaleProhibited 99 100 true true = false := by decide
example : belowCostSaleProhibited 100 100 true false = false := by decide
```

</details>

> 第二十八条　本条例所称情节严重是指下列之一的情形：
> （一）违法经营额在五十万元以上或者违法所得在五万元以上的，但违反本条例第十条规定，其违法经营额在二十万元以上或者违法所得在二万元以上的；
> （二）因不正当竞争行为受行政处罚未满一年又从事不正当竞争行为的；
> （三）利用职权进行不正当竞争行为，牟取经济利益五万元以上的；
> （四）给被侵权者造成重大经济损失或者严重后果的。

[第 28 条 · 第二十八条第一项金额标准 · 查看 Lean 形式化](上海市反不正当竞争条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条第一项金额标准。金额以元计，按是否违反第十条选取经营额和违法所得门槛。 -/
def seriousByAmount (articleTen : Bool) (turnover income : Nat) : Bool :=
  if articleTen then decide (200000 ≤ turnover ∨ 20000 ≤ income)
  else decide (500000 ≤ turnover ∨ 50000 ≤ income)

theorem articleTenIncomeThresholdSuffices (turnover income : Nat) (h : 20000 ≤ income) :
    seriousByAmount true turnover income = true := by
  simp [seriousByAmount, h]

example : seriousByAmount true 0 20000 = true := by decide
example : seriousByAmount false 0 20000 = false := by decide
example : seriousByAmount false 500000 0 = true := by decide
```

</details>

### [上海市反间谍安全防范条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19)

索引公布日 2021-12-29，施行日 2022-01-01。

> 第一条　为了维护国家安全，规范和加强反间谍安全防范工作，防范和制止间谍行为，筑牢维护国家安全的人民防线，根据《中华人民共和国国家安全法》《中华人民共和国反间谍法》和其他有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。制定依据包括国家安全法和反间谍法，并结合本市实际 -/
def ordinanceBasis (nationalLaw espionageLaw localConditions : Bool) : Bool :=
  nationalLaw && espionageLaw && localConditions

theorem ordinanceBasisCriterion (nationalLaw espionageLaw localConditions : Bool) :
    ordinanceBasis nationalLaw espionageLaw localConditions = true ↔ nationalLaw = true ∧ espionageLaw = true ∧ localConditions = true := by
  cases nationalLaw <;> cases espionageLaw <;> cases localConditions <;> decide

example : ordinanceBasis true true true = true := by decide
example : ordinanceBasis true false true = false := by decide
```

</details>

> 第三条　反间谍安全防范工作应当坚持党的领导，贯彻总体国家安全观，统筹传统安全和非传统安全，坚持专门工作与群众路线相结合、人防物防技防相结合、积极防范与依法惩治相结合的原则。

[第 3 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。工作坚持党的领导并贯彻总体国家安全观 -/
def leadershipPrinciple (partyLeadership overallSecurityView : Bool) : Bool :=
  partyLeadership && overallSecurityView

theorem leadershipPrincipleCriterion (partyLeadership overallSecurityView : Bool) :
    leadershipPrinciple partyLeadership overallSecurityView = true ↔ partyLeadership = true ∧ overallSecurityView = true := by
  cases partyLeadership <;> cases overallSecurityView <;> decide

example : leadershipPrinciple true true = true := by decide
example : leadershipPrinciple true false = false := by decide
```

</details>

> 第四条　国家安全机关是反间谍安全防范工作的主管机关。
> 公安、保密以及网信、经济信息化、商务、教育、科技、民族宗教、规划资源、住房城乡建设管理、农业农村、文化旅游、金融监管、外事、国资、海关等有关部门应当与国家安全机关密切配合，在各自职责范围内做好反间谍安全防范工作。

[第 4 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。有关部门在职责范围内工作并与主管机关配合 -/
def agencyCooperation (withinDuties cooperates : Bool) : Bool :=
  withinDuties && cooperates

theorem agencyCooperationCriterion (withinDuties cooperates : Bool) :
    agencyCooperation withinDuties cooperates = true ↔ withinDuties = true ∧ cooperates = true := by
  cases withinDuties <;> cases cooperates <;> decide

example : agencyCooperation true true = true := by decide
example : agencyCooperation false true = false := by decide
```

</details>

> 第六条　反间谍安全防范工作应当依法开展，尊重和保障人权，保护公民和组织的合法权益。

[第 6 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。工作同时遵守法律、保障人权和保护合法权益 -/
def rightsSafeguards (lawful respectsRights protectsInterests : Bool) : Bool :=
  lawful && respectsRights && protectsInterests

theorem rightsSafeguardsCriterion (lawful respectsRights protectsInterests : Bool) :
    rightsSafeguards lawful respectsRights protectsInterests = true ↔ lawful = true ∧ respectsRights = true ∧ protectsInterests = true := by
  cases lawful <;> cases respectsRights <;> cases protectsInterests <;> decide

example : rightsSafeguards true true true = true := by decide
example : rightsSafeguards true false true = false := by decide
```

</details>

> 第七条　有关部门及其工作人员对履行反间谍安全防范职责中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息等，应当严格保密。

[第 7 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。履职知悉的商业秘密或个人隐私触发严格保密义务 -/
def confidentialityDuty (learnedOnDuty businessSecret privateMatter : Bool) : Bool :=
  learnedOnDuty && (businessSecret || privateMatter)

theorem confidentialityDutyCriterion (learnedOnDuty businessSecret privateMatter : Bool) :
    confidentialityDuty learnedOnDuty businessSecret privateMatter = true ↔ learnedOnDuty = true ∧ (businessSecret = true ∨ privateMatter = true) := by
  cases learnedOnDuty <;> cases businessSecret <;> cases privateMatter <;> decide

example : confidentialityDuty true false true = true := by decide
example : confidentialityDuty false true false = false := by decide
```

</details>

> 第八条　本市加强与长江三角洲区域和国内其他省、自治区、直辖市反间谍安全防范工作的协作交流，推动实现信息互通、资源共享、处置联动，增强反间谍安全防范工作实效。

[第 8 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。协作对象包括本市之外的长三角地区和国内其他省级行政区 -/
def regionalExchange (yangtzeDelta otherDomesticProvince : Bool) : Bool :=
  yangtzeDelta || otherDomesticProvince

theorem regionalExchangeCriterion (yangtzeDelta otherDomesticProvince : Bool) :
    regionalExchange yangtzeDelta otherDomesticProvince = true ↔ yangtzeDelta = true ∨ otherDomesticProvince = true := by
  cases yangtzeDelta <;> cases otherDomesticProvince <;> decide

example : regionalExchange false true = true := by decide
example : regionalExchange false false = false := by decide
```

</details>

> 第九条　各级人民政府在党委的统一领导下，指导、推动本行政区域内的反间谍安全防范工作，保障反间谍安全防范工作有序开展。

[第 9 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。各级政府在党委统一领导下指导并推动本行政区域工作 -/
def localGovernmentCoordination (partyLeadership guides promotes : Bool) : Bool :=
  partyLeadership && guides && promotes

theorem localGovernmentCoordinationCriterion (partyLeadership guides promotes : Bool) :
    localGovernmentCoordination partyLeadership guides promotes = true ↔ partyLeadership = true ∧ guides = true ∧ promotes = true := by
  cases partyLeadership <;> cases guides <;> cases promotes <;> decide

example : localGovernmentCoordination true true true = true := by decide
example : localGovernmentCoordination true false true = false := by decide
```

</details>

> 第十二条　本市推动反间谍安全防范部门协作机制建设，加强各部门间情况通报、会商研判、风险预警、专业支持、协同指导、应对处置、联合督查、执法联动等工作。
> 行业主管部门应当与国家安全机关加强协作配合，及时提供反间谍安全防范工作所需的数据信息资料。

[第 12 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。部门协作机制加强情况通报和专业支持两方面工作 -/
def coordinationMechanism (notifies providesExpertSupport : Bool) : Bool :=
  notifies && providesExpertSupport

theorem coordinationMechanismCriterion (notifies providesExpertSupport : Bool) :
    coordinationMechanism notifies providesExpertSupport = true ↔ notifies = true ∧ providesExpertSupport = true := by
  cases notifies <;> cases providesExpertSupport <;> decide

example : coordinationMechanism true true = true := by decide
example : coordinationMechanism true false = false := by decide
```

</details>

> 第十三条　本市加强对经济、金融、科技、生物、网络、通信、数据等领域的反间谍安全风险防范。
> 国家安全机关应当会同行业主管部门定期开展反间谍安全风险评估，动态调整反间谍安全防范重点事项和重点范围。

[第 13 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。国家安全机关会同行业主管部门定期评估 -/
def assessmentProcedure (jointWithSectorAuthority periodic : Bool) : Bool :=
  jointWithSectorAuthority && periodic

theorem assessmentProcedureCriterion (jointWithSectorAuthority periodic : Bool) :
    assessmentProcedure jointWithSectorAuthority periodic = true ↔ jointWithSectorAuthority = true ∧ periodic = true := by
  cases jointWithSectorAuthority <;> cases periodic <;> decide

example : assessmentProcedure true true = true := by decide
example : assessmentProcedure false true = false := by decide
```

</details>

> 第十五条　公民应当履行下列反间谍安全防范义务：
> （一）为国家安全机关等有关部门开展反间谍安全防范工作提供便利或者协助；
> （二）及时报告涉及间谍行为的可疑情况及其线索；
> （三）接受反间谍安全防范教育，保守所知悉的有关反间谍安全防范工作的国家秘密；
> （四）配合国家安全机关调查取证工作，如实提供情况或者证据；
> （五）其他依法应当履行的反间谍安全防范义务。

[第 15 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。第三项要求接受相关教育并保守所知悉的有关国家秘密 -/
def citizenEducationDuty (acceptsEducation keepsKnownSecrets : Bool) : Bool :=
  acceptsEducation && keepsKnownSecrets

theorem citizenEducationDutyCriterion (acceptsEducation keepsKnownSecrets : Bool) :
    citizenEducationDuty acceptsEducation keepsKnownSecrets = true ↔ acceptsEducation = true ∧ keepsKnownSecrets = true := by
  cases acceptsEducation <;> cases keepsKnownSecrets <;> decide

example : citizenEducationDuty true true = true := by decide
example : citizenEducationDuty false true = false := by decide
```

</details>

> 第十六条　机关、人民团体、企业事业组织和其他社会组织应当履行下列反间谍安全防范义务：
> （一）开展反间谍安全防范宣传教育培训，提高本单位人员的安全防范意识和应对能力；
> （二）加强本单位反间谍安全防范管理，落实安全防范措施；
> （三）及时报告涉及间谍行为的可疑情况及其线索；
> （四）为国家安全机关等有关部门开展反间谍安全防范工作提供便利或者协助，配合国家安全机关依法开展工作；
> （五）其他依法应当履行的反间谍安全防范义务。
> 机关、人民团体、企业事业组织和其他社会组织的法定代表人或者主要负责人对本单位的反间谍安全防范工作负责。

[第 16 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。法定代表人或者主要负责人对单位工作负责 -/
def responsibleOfficer (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

theorem responsibleOfficerCriterion (legalRepresentative principalOfficer : Bool) :
    responsibleOfficer legalRepresentative principalOfficer = true ↔ legalRepresentative = true ∨ principalOfficer = true := by
  cases legalRepresentative <;> cases principalOfficer <;> decide

example : responsibleOfficer true false = true := by decide
example : responsibleOfficer false false = false := by decide
```

</details>

> 第十七条　反间谍安全防范重点单位除遵守本条例第十六条规定外，还应当履行下列反间谍安全防范义务：
> （一）建立健全本单位反间谍安全防范制度；
> （二）建立健全本单位国家安全人民防线组织，明确工作机构和责任人员；
> （三）加强对涉密事项、场所、载体、数据、岗位和人员的日常安全防范管理；
> （四）建立健全涉密、涉外人员国家安全事项定期报告制度，做好考核和数据信息管理；
> （五）按照反间谍技术安全防范标准，配备必要的设备、设施，落实有关技术安全防范措施；
> （六）定期开展反间谍安全防范工作自查，及时发现和消除安全隐患；
> （七）加强对外交流合作中的反间谍安全防范工作，做好出国（境）团组、人员和长期驻外人员的教育管理。

[第 17 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。重点单位同时遵守第十六条并建立健全本单位工作制度 -/
def additionalDuties (generalDuties internalRules : Bool) : Bool :=
  generalDuties && internalRules

theorem additionalDutiesCriterion (generalDuties internalRules : Bool) :
    additionalDuties generalDuties internalRules = true ↔ generalDuties = true ∧ internalRules = true := by
  cases generalDuties <;> cases internalRules <;> decide

example : additionalDuties true true = true := by decide
example : additionalDuties false true = false := by decide
```

</details>

> 第十八条　反间谍安全防范重点单位以外的涉及经济安全、科技安全、新型领域安全等重点领域的单位，除遵守本条例第十六条规定外，还应当履行下列反间谍安全防范义务：
> （一）涉及国民经济命脉的重要行业和关键领域的单位，应当加强反间谍安全风险管控，定期开展资金流向、数据处理、技术应用、人才交流、货物流通等方面的反间谍安全防范工作自查；
> （二）涉及科技安全的高等院校、科研机构、国防军工等单位，应当加强涉密专家、高新技术项目、试验场所等方面的反间谍安全防范管理；
> （三）涉及生物、数据等新型领域安全的单位，应当在国家安全机关和有关行业主管部门的指导下，根据新的安全需要加强相应领域的反间谍安全防范工作。

[第 18 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。属于重点领域且不属于重点单位的单位适用所列附加义务 -/
def sectorDutyScope (keySector keyEntity : Bool) : Bool :=
  keySector && !keyEntity

theorem sectorDutyScopeCriterion (keySector keyEntity : Bool) :
    sectorDutyScope keySector keyEntity = true ↔ keySector = true ∧ keyEntity = false := by
  cases keySector <;> cases keyEntity <;> decide

example : sectorDutyScope true false = true := by decide
example : sectorDutyScope true true = false := by decide
```

</details>

> 第十九条　本市在每年4月15日全民国家安全教育日等重要时间节点组织开展反间谍安全防范宣传教育活动。

[第 19 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。每年4月15日为条文列举的宣传教育活动时间节点 -/
def educationDay (month day : Nat) : Bool :=
  month == 4 && day == 15

theorem educationDayCriterion (month day : Nat) :
    educationDay month day = true ↔ month = 4 ∧ day = 15 := by
  simp [educationDay]

example : educationDay 4 15 = true := by decide
example : educationDay 4 14 = false := by decide
```

</details>

> 第二十一条　教育、人力资源社会保障等部门应当将反间谍安全防范知识纳入教育培训内容。
> 公务员主管部门应当将反间谍安全防范知识纳入公务员教育培训体系。
> 司法行政部门应当将反间谍安全防范法律、法规纳入法治宣传教育规划和年度计划，推动落实反间谍安全防范普法宣传工作。
> 其他行业主管部门应当结合本行业特点，工会、共产主义青年团、妇女联合会等应当结合各自工作对象特点，有针对性地组织开展多种形式的反间谍安全防范宣传教育活动。

[第 21 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L245)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。司法行政部门将相关法律法规纳入法治宣传教育规划和年度计划 -/
def legalEducationPlanning (inEducationStrategy inAnnualPlan : Bool) : Bool :=
  inEducationStrategy && inAnnualPlan

theorem legalEducationPlanningCriterion (inEducationStrategy inAnnualPlan : Bool) :
    legalEducationPlanning inEducationStrategy inAnnualPlan = true ↔ inEducationStrategy = true ∧ inAnnualPlan = true := by
  cases inEducationStrategy <;> cases inAnnualPlan <;> decide

example : legalEducationPlanning true true = true := by decide
example : legalEducationPlanning true false = false := by decide
```

</details>

> 第二十三条　广播、电视、报刊、网站等媒体应当坚持正确的舆论导向，通过新闻报道、开设专栏、刊登宣传材料、播放宣传教育节目、发布公益广告等方式，提高反间谍安全防范工作的知晓度和参与度，增强全社会反间谍安全防范意识。

[第 23 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。新闻报道或公益广告属于条文列举的宣传方式 -/
def mediaEducationChannel (newsReport publicServiceAnnouncement : Bool) : Bool :=
  newsReport || publicServiceAnnouncement

theorem mediaEducationChannelCriterion (newsReport publicServiceAnnouncement : Bool) :
    mediaEducationChannel newsReport publicServiceAnnouncement = true ↔ newsReport = true ∨ publicServiceAnnouncement = true := by
  cases newsReport <;> cases publicServiceAnnouncement <;> decide

example : mediaEducationChannel false true = true := by decide
example : mediaEducationChannel false false = false := by decide
```

</details>

> 第二十四条　市、区人民政府按照职责分工将地方开展反间谍安全防范工作所需经费列入同级财政预算。

[第 24 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L278)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市区政府按职责将所需经费纳入同级财政预算 -/
def budgetInclusion (withinAssignedDuties inSameLevelBudget : Bool) : Bool :=
  withinAssignedDuties && inSameLevelBudget

theorem budgetInclusionCriterion (withinAssignedDuties inSameLevelBudget : Bool) :
    budgetInclusion withinAssignedDuties inSameLevelBudget = true ↔ withinAssignedDuties = true ∧ inSameLevelBudget = true := by
  cases withinAssignedDuties <;> cases inSameLevelBudget <;> decide

example : budgetInclusion true true = true := by decide
example : budgetInclusion true false = false := by decide
```

</details>

> 第二十五条　本市建立完善反间谍安全防范工作表彰、奖励机制，对反间谍安全防范工作中取得显著成绩或者作出重大贡献的个人和组织，符合下列条件之一的，按照国家和本市有关规定给予表彰、奖励：
> （一）提供重要情况或者线索，为国家安全机关发现、破获间谍案件，或者为有关单位防范、消除重大风险隐患或者现实危害发挥重要作用的；
> （二）密切配合国家安全机关执行任务，表现突出的；
> （三）防范、制止间谍行为，表现突出的；
> （四）主动采取措施，及时消除本单位重大风险隐患或者现实危害，挽回重大损失的；
> （五）在反间谍安全防范工作中作出其他重大贡献的。

[第 25 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L293)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。取得显著成绩或作出重大贡献且符合所列至少一项条件的，按规定表彰奖励 -/
def recognitionThreshold (notableResults majorContribution listedCondition : Bool) : Bool :=
  (notableResults || majorContribution) && listedCondition

theorem recognitionThresholdCriterion (notableResults majorContribution listedCondition : Bool) :
    recognitionThreshold notableResults majorContribution listedCondition = true ↔ (notableResults = true ∨ majorContribution = true) ∧ listedCondition = true := by
  cases notableResults <;> cases majorContribution <;> cases listedCondition <;> decide

example : recognitionThreshold false true true = true := by decide
example : recognitionThreshold true false false = false := by decide
```

</details>

> 第二十七条　本市鼓励、支持反间谍安全防范领域的科学研究和技术创新，开发研究有助于提高反间谍安全防范水平的新技术、新设备；综合利用云计算、大数据、物联网、人工智能等现代信息技术，推动反间谍安全防范数据信息的互联、互通、互享，提升反间谍安全防范工作的智能化水平。

[第 27 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L313)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。鼓励支持相关科学研究和技术创新 -/
def researchSupport (scientificResearch technicalInnovation : Bool) : Bool :=
  scientificResearch || technicalInnovation

theorem researchSupportCriterion (scientificResearch technicalInnovation : Bool) :
    researchSupport scientificResearch technicalInnovation = true ↔ scientificResearch = true ∨ technicalInnovation = true := by
  cases scientificResearch <;> cases technicalInnovation <;> decide

example : researchSupport true false = true := by decide
example : researchSupport false false = false := by decide
```

</details>

> 第三十四条　国家安全机关、公安机关履行防范、制止《中华人民共和国反间谍法》及其实施细则规定的其他危害国家安全行为的职责，依照法律、法规有关规定执行。

[第 34 条 · 条文所列条件 · 查看 Lean 形式化](上海市反间谍安全防范条例.lean#L328)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。两类机关履行本条所述职责遵循法律法规 -/
def statutoryProcedure (followsLaw followsRegulation : Bool) : Bool :=
  followsLaw && followsRegulation

theorem statutoryProcedureCriterion (followsLaw followsRegulation : Bool) :
    statutoryProcedure followsLaw followsRegulation = true ↔ followsLaw = true ∧ followsRegulation = true := by
  cases followsLaw <;> cases followsRegulation <;> decide

example : statutoryProcedure true true = true := by decide
example : statutoryProcedure true false = false := by decide
```

</details>

### [上海市发展方式绿色转型促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211)

索引公布日 2023-12-28，施行日 2024-01-01。

> 第四十三条　国家和本市明令禁止或者限制的一次性用品，任何单位和个人不得违反规定进行生产、销售。
> 单位和个人应当按照国家和本市有关要求，停止或者减少使用一次性用品，优先使用可循环、易回收、可再生利用的替代产品。

[第 43 条 · 第一款关于一次性用品生产、销售的限制 · 查看 Lean 形式化](上海市发展方式绿色转型促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于一次性用品生产、销售的限制。生产或销售国家或者本市明令禁止或限制的一次性用品时，不得违反相关规定。 -/
def restrictedDisposablesViolation
    (nationallyRestricted locallyRestricted production sale againstRules : Bool) : Bool :=
  (nationallyRestricted || locallyRestricted) && (production || sale) && againstRules

theorem restricted_disposables_sale_is_prohibited
    (nationallyRestricted production : Bool) :
    restrictedDisposablesViolation nationallyRestricted true production true true = true := by
  cases nationallyRestricted <;> cases production <;> rfl

example : restrictedDisposablesViolation true false true false true = true := rfl
example : restrictedDisposablesViolation false true false true false = false := rfl
```

</details>

### [上海市司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9)

索引公布日 2019-12-19，施行日 2020-05-01。

> 第八条　本市将司法鉴定服务纳入本市公共法律服务平台，公告司法鉴定机构、司法鉴定人名册，发布其他鉴定机构、其他鉴定人信息，提供查询服务、接受业务咨询和网上办事的预约服务等。

[第 8 条 · 全文 · 查看 Lean 形式化](上海市司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。平台公告司法鉴定机构及人员、发布其他信息，提供查询咨询预约。 -/
def publicForensicsServices8 (publicLegalPlatform agencyAndExpertRoster otherExpertsPublished inquiries appointments : Bool) : Bool := publicLegalPlatform && agencyAndExpertRoster && otherExpertsPublished && inquiries && appointments
theorem publicForensicsServices8Positive : publicForensicsServices8 true true true true true = true := rfl
example : publicForensicsServices8 true true true true true = true := rfl
example : publicForensicsServices8 true true true true false = false := rfl
```

</details>

### [上海市各级人民代表大会常务委员会监督条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82)

索引公布日 2025-11-26，施行日 2025-12-01。

> 第二十二条　人民政府、监察委员会、人民法院或者人民检察院根据有关专门委员会或者常务委员会有关工作机构的意见，对专项工作报告进行修改后，在常务委员会举行会议的十日前送交常务委员会。
> 常务委员会办事机构应当在常务委员会举行会议的七日前，将专项工作报告发送常务委员会组成人员。

[第 22 条 · 专项工作报告的送交和发送时限 · 查看 Lean 形式化](上海市各级人民代表大会常务委员会监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项工作报告的送交和发送时限。送交常务委员会须至少提前十日，发送给组成人员须至少提前七日。 -/
def reportTimingMet (submissionLead memberLead : Nat) : Bool :=
  decide (10 ≤ submissionLead) && decide (7 ≤ memberLead)

theorem reportTimingAtBothDeadlines : reportTimingMet 10 7 = true := by decide

example : reportTimingMet 12 8 = true := by decide
example : reportTimingMet 9 7 = false := by decide
example : reportTimingMet 10 6 = false := by decide
```

</details>

> 第五十条　常务委员会对依法向其报送备案的规范性文件，经审查，认为有下列不适当的情形之一的，应当予以撤销：
> （一）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的；
> （二）同法律、法规规定相抵触的；
> （三）有其他不适当的情形，应当予以撤销的。

[第 50 条 · 备案规范性文件的撤销 · 查看 Lean 形式化](上海市各级人民代表大会常务委员会监督条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案规范性文件的撤销。审查认定越权且侵害合法权利或增加义务、与法律法规抵触，或者有其他应撤销情形时，应当撤销。 -/
def filedDocumentRequiresRevocation (exceedsAuthority impairsRights addsDuty
    conflictsWithLaw otherGround : Bool) : Bool :=
  (exceedsAuthority && (impairsRights || addsDuty)) || conflictsWithLaw || otherGround

theorem excessOfAuthorityWithAddedDutyRequiresRevocation (impairsRights : Bool) :
    filedDocumentRequiresRevocation true impairsRights true false false = true := by
  cases impairsRights <;> decide

example : filedDocumentRequiresRevocation false false false true false = true := by decide
example : filedDocumentRequiresRevocation true false false false false = false := by decide
```

</details>

### [上海市国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4)

索引公布日 2012-09-26。

> 第一条　为了普及和加强国防教育，发扬爱国主义精神，增强公民国防观念，促进国防建设和社会主义精神文明建设，根据《中华人民共和国国防教育法》等有关法律、行政法规，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](上海市国防教育条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。推动普及国防教育、爱国主义及精神文明建设。 -/
def publicEducationGoals1 (publicEducation promotesPatriotism publicCivicAwareness civilization : Bool) : Bool := publicEducation && promotesPatriotism && publicCivicAwareness && civilization
theorem publicEducationGoals1Positive : publicEducationGoals1 true true true true = true := rfl
example : publicEducationGoals1 true true true true = true := rfl
example : publicEducationGoals1 true true false true = false := rfl
```

</details>

> 第三条　本市通过开展国防教育，使公民增强国防观念，掌握国防基本知识，学习必要军事技能，激发爱国热情，自觉履行国防义务。
> 开展国防教育应当根据形势需要和实际情况，有针对性地设置教育内容。国防教育的基本内容包括国防理论、国防知识、国防历史、国防法规、国防形势与任务和国防技能等。

[第 3 条 · 公民教育目标 · 查看 Lean 形式化](上海市国防教育条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民教育目标。公民教育增进国防观念及爱国意识，促进依法履行国防义务。 -/
def civicDefenseEducation3 (cityProgram civicAwareness patriotism civicDuty : Bool) : Bool := cityProgram && civicAwareness && patriotism && civicDuty
theorem civicDefenseEducation3Positive : civicDefenseEducation3 true true true true = true := rfl
example : civicDefenseEducation3 true true true true = true := rfl
example : civicDefenseEducation3 true true false true = false := rfl
```

</details>

> 第五条　各级人民政府应当将国防教育工作纳入同级国民经济和社会发展规划，并将国防教育工作所需经费列入同级财政预算。

[第 5 条 · 各级人民政府的同级规划与财政预算 · 查看 Lean 形式化](上海市国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府的同级规划与财政预算。工作纳入同级国民经济和社会发展规划，所需经费列入同级财政预算。 -/
def planningAndBudgetSatisfied (inSameLevelPlan inSameLevelBudget : Bool) : Bool :=
  inSameLevelPlan && inSameLevelBudget

theorem budget_alone_insufficient :
    planningAndBudgetSatisfied false true = false := by decide

example : planningAndBudgetSatisfied true true = true := by decide
example : planningAndBudgetSatisfied true false = false := by decide
```

</details>

> 第七条　上海警备区和区、县人民武装部负责民兵、预备役人员的国防教育。
> 驻沪人民解放军和人民武装警察部队根据国家和军队的有关规定，为有组织的国防教育活动选派军事教员，提供必要的军事训练场地、设施以及其他便利条件。
> 按照国家和军队有关规定批准开放的军营，可以在国庆节、中国人民解放军建军节和全民国防教育日向社会开放。

[第 7 条 · 行政责任 · 查看 Lean 形式化](上海市国防教育条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任。法定部门承担指定对象的国防教育职责。 -/
def publicEducationAdministrativeAssignment7 (shanghaiGarrison districtCountyArmedDepartment militia reservist educationalResponsibility : Bool) : Bool := (shanghaiGarrison || districtCountyArmedDepartment) && (militia || reservist) && educationalResponsibility
theorem publicEducationAdministrativeAssignment7Positive : publicEducationAdministrativeAssignment7 false true false true true = true := rfl
example : publicEducationAdministrativeAssignment7 false true false true true = true := rfl
example : publicEducationAdministrativeAssignment7 false true false false true = false := rfl
```

</details>

> 第十三条　民兵、预备役人员的国防教育应当结合政治教育和组织整顿、军事训练、执行勤务以及重大节日、纪念日活动进行；在集中军事训练期间，安排国防教育课程的时间不少于政治教育总时间的百分之二十。

[第 13 条 · 规定期间民兵、预备役人员的国防教育课程课时比例 · 查看 Lean 形式化](上海市国防教育条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定期间民兵、预备役人员的国防教育课程课时比例。在条定集中期间，以同一时间单位计算该期间两个课时数，政治教育总时数为正，国防教育课程时间至少占该总时数百分之二十 -/
def defenseCourseTimeCheck
    (coveredPersonnel inStatutoryPeriod : Bool)
    (defenseCourseTime politicalEducationTotal : Nat) : Option Bool :=
  if coveredPersonnel && inStatutoryPeriod then
    some (decide (0 < politicalEducationTotal ∧
      politicalEducationTotal ≤ 5 * defenseCourseTime))
  else none

theorem exactOneFifthMeetsCourseTimeMinimum (courseTime : Nat) (positive : 0 < courseTime) :
    defenseCourseTimeCheck true true courseTime (5 * courseTime) = some true := by
  simp [defenseCourseTimeCheck, Nat.mul_pos (by decide : 0 < 5) positive]

example : defenseCourseTimeCheck true true 20 100 = some true := by decide
example : defenseCourseTimeCheck true true 19 100 = some false := by decide
example : defenseCourseTimeCheck true true 25 0 = some false := by decide
example : defenseCourseTimeCheck true false 19 100 = none := by decide
```

</details>

> 第十八条　图书馆、博物馆、科技馆、纪念馆、美术馆、文化馆（站）、工人文化宫、青少年活动中心等应当根据自身特点和社会需求，通过举办讲座、展览展示、播放视听资料等方式，开展国防教育活动。
> 鼓励在公共绿地、城市广场等公共场所，结合整体布局和要求，设置国防教育题材的城市雕塑等。

[第 18 条 · 全文 · 查看 Lean 形式化](上海市国防教育条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列公共文化机构依自身特点和社会需求开展公开教育活动。 -/
def publicVenueEducation18 (eligibleCulturalVenue respondsToPublicNeeds lecture exhibition audiovisual : Bool) : Bool := eligibleCulturalVenue && respondsToPublicNeeds && (lecture || exhibition || audiovisual)
theorem publicVenueEducation18Positive : publicVenueEducation18 true true false true false = true := rfl
example : publicVenueEducation18 true true false true false = true := rfl
example : publicVenueEducation18 false false false true false = false := rfl
```

</details>

> 第二十三条　市国防教育办公室应当会同市教育、人力资源社会保障、文广影视、新闻出版等部门，根据《全民国防教育大纲》的要求，针对不同教育对象的特点，组织编制或者开发相应的国防教育教材、国防知识读本、国防教育音像制品和网络教育资源等。

[第 23 条 · 行政组织 · 查看 Lean 形式化](上海市国防教育条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政组织。市国防教育办公室会同有关机关依大纲和受众特点组织公共教育资料。 -/
def publicEducationResources23 (municipalOffice relevantDepartments followsNationalOutline adaptsToAudience : Bool) : Bool := municipalOffice && relevantDepartments && followsNationalOutline && adaptsToAudience
theorem publicEducationResources23Positive : publicEducationResources23 true true true true = true := rfl
example : publicEducationResources23 true true true true = true := rfl
example : publicEducationResources23 true true true false = false := rfl
```

</details>

### [上海市地下空间规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba)

索引公布日 2020-12-30，施行日 2021-01-01。

> 第十八条　地上的建设用地使用权人可以申请开发其建设用地范围内的地下空间，但市政基础设施、民防工程等公益性建设项目需要使用地下空间的除外。
> 地上的建设用地使用权人开发其建设用地范围内的地下空间的，应当符合控制性详细规划的要求。

[第 18 条 · 地上建设用地使用权人在其用地范围内申请开发地下空间 · 查看 Lean 形式化](上海市地下空间规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地上建设用地使用权人在其用地范围内申请开发地下空间。公益性项目需要使用地下空间时，排除本款的申请许可。 -/
def mayApplyForUndergroundDevelopment (surfaceRight withinSite publicNeed : Bool) : Bool :=
  surfaceRight && withinSite && !publicNeed

theorem publicNeedBlocksApplication (surfaceRight withinSite : Bool) :
    mayApplyForUndergroundDevelopment surfaceRight withinSite true = false := by
  cases surfaceRight <;> cases withinSite <;> decide

example : mayApplyForUndergroundDevelopment true true false = true := by decide
example : mayApplyForUndergroundDevelopment true true true = false := by decide
example : mayApplyForUndergroundDevelopment true false false = false := by decide
```

</details>

> 第十九条　地下建设项目的建设用地使用权出让，应当采用招标、拍卖、挂牌的方式，但符合下列情形之一的，可以采用协议方式出让：
> （一）附着于地下交通设施等公益性项目且不具备独立开发条件的经营性地下建设项目；
> （二）地上的建设用地使用权人在其建设用地范围内单建的经营性地下建设项目；
> （三）国家和本市规定的其他符合协议出让条件的情形。

[第 19 条 · 地下建设项目建设用地使用权的出让 · 查看 Lean 形式化](上海市地下空间规划建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下建设项目建设用地使用权的出让。协议出让许可涵盖三种择一情形，分别编码公益性项目附着且不可独立开发、地上用地使用权人在其范围内单建的经营性项目，以及其他法定情形。 -/
def mayGrantByAgreement
    (commercial attachedToPublicProject independentlyDevelopable
      surfaceRight withinSite separatelyBuilt otherStatutoryGround : Bool) : Bool :=
  (commercial && attachedToPublicProject && !independentlyDevelopable) ||
    (commercial && surfaceRight && withinSite && separatelyBuilt) ||
    otherStatutoryGround

theorem independentProjectNeedsAnotherException (attachedToPublicProject withinSite separatelyBuilt : Bool) :
    mayGrantByAgreement true attachedToPublicProject true false withinSite separatelyBuilt false =
      false := by
  cases attachedToPublicProject <;> cases withinSite <;> cases separatelyBuilt <;> decide

example : mayGrantByAgreement true true false false false false false = true := by decide
example : mayGrantByAgreement true true true false false false false = false := by decide
example : mayGrantByAgreement true false true true true true false = true := by decide
example : mayGrantByAgreement false false true false false false true = true := by decide
```

</details>

> 第三十二条　建设单位违反本条例第二十六条第二款规定，未通知测绘单位对地下管线工程进行跟踪测量的，由规划资源行政管理部门责令限期改正；逾期未改正的，处补测费用两倍以上三倍以下的罚款。

[第 32 条 · 地下管线跟踪测量漏通知后逾期未改正的罚款 · 查看 Lean 形式化](上海市地下空间规划建设条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下管线跟踪测量漏通知后逾期未改正的罚款。以漏通知及逾期未改正为罚款触发条件，罚款为补测费用两倍以上三倍以下。 -/
def resurveyFineAllowed (omittedNotice failedToCorrectInTime : Bool)
    (resurveyCost fine : Nat) : Bool :=
  omittedNotice && failedToCorrectInTime &&
    decide (2 * resurveyCost ≤ fine ∧ fine ≤ 3 * resurveyCost)

theorem twiceResurveyCostWithinRange (resurveyCost : Nat) :
    resurveyFineAllowed true true resurveyCost (2 * resurveyCost) = true := by
  have bounds : 2 * resurveyCost ≤ 2 * resurveyCost ∧ 2 * resurveyCost ≤ 3 * resurveyCost := by
    omega
  simp [resurveyFineAllowed, bounds]

example : resurveyFineAllowed true true 100 300 = true := by decide
example : resurveyFineAllowed true true 100 301 = false := by decide
example : resurveyFineAllowed true false 100 200 = false := by decide
```

</details>

### [上海市地名管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea)

国家库快照版本 4028abcc61277793016128534c6c12ea。

> 第二十一条　因自然变化消失的地名，由区、县地名办报市地名办注销；因区划调整、城市建设而消失的地名，由主管部门或者建设单位报区、县地名办注销，区、县地名办报市地名办备案。
> 被注销的地名一般不再用作新的同类地名。

[第 21 条 · 全文 · 查看 Lean 形式化](上海市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。自然变化由区县报市注销；区划建设原因由主管部门或建设单位报区县注销并市备案。 -/
def placeNameCancellation21 (naturalDisappearance districtReportsCity constructionOrRedistricting sponsorReportsDistrict municipalFiling : Bool) : Bool := (naturalDisappearance && districtReportsCity) || (constructionOrRedistricting && sponsorReportsDistrict && municipalFiling)
theorem placeNameCancellation21Positive : placeNameCancellation21 false false true true true = true := rfl
example : placeNameCancellation21 false false true true true = true := rfl
example : placeNameCancellation21 false false true true false = false := rfl
```

</details>

### [上海市地方金融监督管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862)

索引公布日 2020-04-10，施行日 2020-07-01。

> 第二十五条　市地方金融监管部门应当在官方网站、"一网通办"等政务平台，公布地方金融组织设立、变更、终止和业务范围、行业运行监测等信息。

[第 25 条 · 全文 · 查看 Lean 形式化](上海市地方金融监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市金融监管机关通过政务平台公开地方金融组织及行业运行相关信息。 -/
def financialRegulatorDisclosure25 (cityFinancialRegulator officialGovernmentPlatform establishment change termination businessScope marketMonitoring : Bool) : Bool := cityFinancialRegulator && officialGovernmentPlatform && (establishment || change || termination || businessScope || marketMonitoring)
theorem financialRegulatorDisclosure25Positive : financialRegulatorDisclosure25 true true false false false true false = true := rfl
example : financialRegulatorDisclosure25 true true false false false true false = true := rfl
example : financialRegulatorDisclosure25 true false false false false true false = false := rfl
```

</details>

### [上海市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932)

索引公布日 2021-08-25，施行日 2021-09-01。

> 第三条　本市城市更新，坚持"留改拆"并举、以保留保护为主，遵循规划引领、统筹推进，政府推动、市场运作，数字赋能、绿色低碳，民生优先、共建共享的原则。

[第 3 条 · 全文 · 查看 Lean 形式化](上海市城市更新条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市更新以保留保护为主，遵循规划统筹、政市协作、数字低碳及民生共享。 -/
def urbanRenewalPrinciples3 (urbanRenewal preservationPrimary coordinatedPlanning governmentAndMarket digitallyEnabledLowCarbon livelihoodSharing : Bool) : Bool := urbanRenewal && preservationPrimary && coordinatedPlanning && governmentAndMarket && digitallyEnabledLowCarbon && livelihoodSharing
theorem urbanRenewalPrinciples3Positive : urbanRenewalPrinciples3 true true true true true true = true := rfl
example : urbanRenewalPrinciples3 true true true true true true = true := rfl
example : urbanRenewalPrinciples3 true false true true true true = false := rfl
```

</details>

> 第三十条　在城市更新过程中确需搬迁业主、公房承租人，更新项目建设单位与需搬迁的业主、公房承租人协商一致的，应当签订协议，明确房屋产权调换、货币补偿等方案。

[第 30 条 · 城市更新中确需搬迁业主或公房承租人的情形 · 查看 Lean 形式化](上海市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市更新中确需搬迁业主或公房承租人的情形。建设单位与需搬迁的业主或公房承租人协商一致时，应签订明确补偿等方案的协议。 -/
def relocationAgreementRequired (needsRelocation reachedAgreement : Bool) : Bool :=
  needsRelocation && reachedAgreement

theorem relocationAgreementRequiredWhenBothConditionsHold :
    relocationAgreementRequired true true = true := rfl

example : relocationAgreementRequired true true = true := rfl
example : relocationAgreementRequired true false = false := rfl
example : relocationAgreementRequired false true = false := rfl
```

</details>

> 第四十条　更新区域内项目的用地性质、容积率、建筑高度等指标，在保障公共利益、符合更新目标的前提下，可以按照规划予以优化。
> 对零星更新项目，在提供公共服务设施、市政基础设施、公共空间等公共要素的前提下，可以按照规定，采取转变用地性质、按比例增加经营性物业建筑量、提高建筑高度等鼓励措施。
> 旧住房更新可以按照规划增加建筑量；所增加的建筑量在满足原有住户安置需求后仍有增量空间的，可以用于保障性住房、租赁住房和配套设施用途。

[第 40 条 · 旧住房更新增加建筑量的用途安排 · 查看 Lean 形式化](上海市城市更新条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旧住房更新增加建筑量的用途安排。按照规划增加的建筑量满足原有住户安置需求后，仍有增量空间的，可以用于保障性住房、租赁住房和配套设施。 -/
def surplusFloorAreaAvailable (planned : Bool) (additionalArea resettlementArea : Nat) : Bool :=
  planned && decide (resettlementArea < additionalArea)

theorem surplusFloorAreaAvailableWhenPlannedAndAboveResettlementNeeds
    (additionalArea resettlementArea : Nat) (surplus : resettlementArea < additionalArea) :
    surplusFloorAreaAvailable true additionalArea resettlementArea = true := by
  simp [surplusFloorAreaAvailable, surplus]

example : surplusFloorAreaAvailable true 101 100 = true := by decide
example : surplusFloorAreaAvailable true 100 100 = false := by decide
example : surplusFloorAreaAvailable false 101 100 = false := by decide
```

</details>

> 第四十五条　鼓励在符合规划和相关规定的前提下，整合可利用空地与闲置用房等空间资源，增加公共空间，完善市政基础设施与公共服务设施，优化提升城市功能。
> 鼓励既有建筑在符合相关规定的前提下进行更新改造，改善功能。
> 经规划确定保留的建筑，在规划用地性质兼容的前提下，功能优化后予以利用的，可以依法改变使用用途。
> 鼓励旧住房与周边闲置用房进行联动更新改造，改善功能。

[第 45 条 · 经规划确定保留的建筑改变使用用途 · 查看 Lean 形式化](上海市城市更新条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经规划确定保留的建筑改变使用用途。经规划确定保留的建筑，在规划用地性质兼容且功能优化后予以利用的情况下，可以依法改变使用用途。 -/
def retainedBuildingUseChange (retainedByPlan compatibleLandUse optimizedAndReused : Bool) :
    Bool :=
  retainedByPlan && compatibleLandUse && optimizedAndReused

theorem retainedBuildingUseChangeConditionsMet :
    retainedBuildingUseChange true true true = true := rfl

example : retainedBuildingUseChange true true true = true := rfl
example : retainedBuildingUseChange true false true = false := rfl
example : retainedBuildingUseChange true true false = false := rfl
```

</details>

> 第六十三条　旧区改造、旧住房更新、"城中村"改造等城市更新活动，国家有相关规定的，从其规定。
> 对旧区改造、旧住房更新、"城中村"改造的计划、实施等方面，本条例未作具体规定的，适用本市其他相关规定。

[第 63 条 · 全文 · 查看 Lean 形式化](上海市城市更新条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。旧区、旧住房和城中村更新服从国家相关规定；条例对计划实施无具体规定时适用本市其他规定。 -/
inductive RenewalRule63 where
  | national | otherMunicipal | ordinance
def applicableRenewalRule63 (nationalRule ordinanceSpecific : Bool) : RenewalRule63 :=
  if nationalRule then .national
  else if ordinanceSpecific then .ordinance
  else .otherMunicipal
theorem urbanRenewalNationalPriority63 : applicableRenewalRule63 true true = .national := rfl
example : applicableRenewalRule63 false false = .otherMunicipal := rfl
example : applicableRenewalRule63 false true ≠ .otherMunicipal := by intro h; cases h
```

</details>

### [上海市外商投资条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13)

索引公布日 2020-09-25，施行日 2020-11-01。

> 第十条　中国（上海）自由贸易试验区（以下简称自贸试验区）应当发挥扩大开放试验田作用，加大对外开放力度，对标最高标准、最好水平，根据国家部署实行外商投资试验性政策措施，承担开放压力测试任务，积累可复制可推广经验。
> 有关外商投资试验性政策措施，本市可以在自贸试验区以外更大地域范围内适用，但国家明确仅适用于自贸试验区的除外。

[第 10 条 · 第二款 · 查看 Lean 形式化](上海市外商投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。国家未限定仅在试验区适用时，试验政策可扩大到本市区外。 -/
def pilotPolicyExtension10 (foreignInvestmentPilotPolicy municipalTerritoryOutsidePilot nationalPilotOnly : Bool) : Bool := foreignInvestmentPilotPolicy && municipalTerritoryOutsidePilot && !nationalPilotOnly
theorem pilotPolicyExtension10Positive : pilotPolicyExtension10 true true false = true := rfl
example : pilotPolicyExtension10 true true false = true := rfl
example : pilotPolicyExtension10 true true true = false := rfl
```

</details>

> 第四十八条　市商务部门会同有关部门依托"一网通办"开设涉外服务专窗，为外籍等人员和外商投资企业提供服务事项清单、办事指南等英文指引服务。

[第 48 条 · 全文 · 查看 Lean 形式化](上海市外商投资条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市商务部门会同有关部门开设英文办事指引专窗。 -/
def foreignServiceDesk48 (cityCommerce coordination onlineServiceDesk foreignPersonnel foreignInvestedCompany englishGuidance : Bool) : Bool := cityCommerce && coordination && onlineServiceDesk && (foreignPersonnel || foreignInvestedCompany) && englishGuidance
theorem foreignServiceDesk48Positive : foreignServiceDesk48 true true true false true true = true := rfl
example : foreignServiceDesk48 true true true false true true = true := rfl
example : foreignServiceDesk48 true true true false true false = false := rfl
```

</details>

### [上海市大气污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738)

索引公布日 2018-12-20，施行日 2019-01-01。

> 第二条　条例适用于本市行政区域内大气污染防治。

[第 2 条 · 适用地域与事项 · 查看 Lean 形式化](上海市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域与事项。适用范围为本市行政区域内的大气污染防治。 -/
def airPollutionRegulationApplies (inCity airPollutionPrevention : Bool) : Bool :=
  inCity && airPollutionPrevention

theorem article2OutsideCityExcluded (prevention : Bool) :
    airPollutionRegulationApplies false prevention = false := rfl

example : airPollutionRegulationApplies true true = true := rfl
example : airPollutionRegulationApplies true false = false := rfl
```

</details>

> 第十条　本市鼓励开展大气污染防治方面的科学技术研究以及国际、区域合作和交流，鼓励清洁能源的开发利用，推广先进的清洁能源技术和大气污染防治技术。

[第 10 条 · 鼓励与推广事项 · 查看 Lean 形式化](上海市大气污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励与推广事项。鼓励大气污染防治科研、国际和区域合作交流及清洁能源开发利用。推广先进清洁能源技术和大气污染防治技术。 -/
inductive AirPreventionActivity where
  | research | internationalExchange | regionalExchange | cleanEnergyUse
  | advancedCleanEnergyTechnology | airPollutionControlTechnology

inductive AirPreventionPolicy where
  | encourage | promote
  deriving DecidableEq

def airPreventionPolicy : AirPreventionActivity → AirPreventionPolicy
  | .research | .internationalExchange | .regionalExchange | .cleanEnergyUse => .encourage
  | .advancedCleanEnergyTechnology | .airPollutionControlTechnology => .promote

theorem article10CooperationAndTechnology :
    airPreventionPolicy .regionalExchange = .encourage ∧
    airPreventionPolicy .advancedCleanEnergyTechnology = .promote := ⟨rfl, rfl⟩

example : airPreventionPolicy .cleanEnergyUse = .encourage := rfl
example : airPreventionPolicy .airPollutionControlTechnology ≠ .encourage := by decide
```

</details>

> 第六十四条　本市根据实际需要逐步扩大烟花爆竹的禁止燃放区域，严格限制燃放时间。

[第 64 条 · 燃放管制的行政要求 · 查看 Lean 形式化](上海市大气污染防治条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放管制的行政要求。根据实际需要逐步扩大禁放区域，并严格限制燃放时间。 -/
inductive FireworksRegulationMeasure where
  | gradualAreaExpansion | strictTimeLimits
  deriving DecidableEq

def fireworksRegulationMeasures (expansionNeeded : Bool) : List FireworksRegulationMeasure :=
  if expansionNeeded then [.gradualAreaExpansion, .strictTimeLimits] else [.strictTimeLimits]

theorem article64TimeRestrictionStillApplies (needed : Bool) :
    FireworksRegulationMeasure.strictTimeLimits ∈ fireworksRegulationMeasures needed := by
  cases needed <;> simp [fireworksRegulationMeasures]

example : FireworksRegulationMeasure.gradualAreaExpansion ∈ fireworksRegulationMeasures true := by decide
example : FireworksRegulationMeasure.gradualAreaExpansion ∉ fireworksRegulationMeasures false := by decide
```

</details>

### [上海市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba)

索引公布日 2024-09-27，施行日 2024-09-28。

> 第三十七条　学校和有关部门应当执行国家有关规定，保障妇女在入学、升学、授予学位、派出留学、就业指导和服务等方面享有与男子平等的权利。
> 学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。

[第 37 条 · 学校录取学生时的性别差别待遇 · 查看 Lean 形式化](上海市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校录取学生时的性别差别待遇。除国家规定的特殊专业外，学校不得因性别拒绝录取女性或者提高女性录取标准。 -/
def prohibitedAdmission (nationalSpecialMajor sexBasedRefusal sexBasedHigherStandard : Bool) : Bool :=
  !nationalSpecialMajor && (sexBasedRefusal || sexBasedHigherStandard)

theorem sexBasedAdmissionProhibition
    (special refusal higher : Bool) :
    prohibitedAdmission special refusal higher = true ↔
      special = false ∧ (refusal = true ∨ higher = true) := by
  cases special <;> cases refusal <;> cases higher <;> decide

example : prohibitedAdmission false true false = true := by decide
example : prohibitedAdmission false false true = true := by decide
example : prohibitedAdmission true true false = false := by decide
```

</details>

> 第六十一条　夫妻双方应当共同负担家庭义务，共同照顾家庭生活。
> 女方因抚育子女、照顾老人、协助男方工作等负担较多义务的，有权在离婚时要求男方予以补偿。
> 因男方重大过错导致离婚的，无过错的女方有权请求损害赔偿。
> 女方在离婚时生活困难的，有负担能力的男方应当给予适当帮助。

[第 61 条 · 离婚时适当帮助义务 · 查看 Lean 形式化](上海市妇女权益保障条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离婚时适当帮助义务。女方在离婚时生活困难的，有负担能力的男方应当给予适当帮助。 -/
def assistanceRequired (atDivorce wifeInHardship husbandCanAfford : Bool) : Bool :=
  atDivorce && wifeInHardship && husbandCanAfford

theorem divorceAssistanceConditions (divorce hardship ability : Bool) :
    assistanceRequired divorce hardship ability = true ↔
      divorce = true ∧ hardship = true ∧ ability = true := by
  cases divorce <;> cases hardship <;> cases ability <;> decide

example : assistanceRequired true true true = true := by decide
example : assistanceRequired true true false = false := by decide
```

</details>

### [上海市学前教育与托育服务条例](https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb)

索引公布日 2022-11-23，施行日 2023-01-01。

> 第三条　本市学前教育与托育服务坚持以人民为中心的发展思想，按照"人民城市"建设要求，坚持政府主导、社会参与、普惠多元、安全优质、方便可及的原则，遵循儿童身心发展规律，促进儿童健康成长，实现幼有善育。

[第 3 条 · 学前教育与托育服务的治理原则 · 查看 Lean 形式化](上海市学前教育与托育服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学前教育与托育服务的治理原则。以合取表示并列列出的政府主导、社会参与、普惠多元、安全优质和方便可及，以布尔值抽象原则是否具备。 -/
def reflectsPreschoolServicePrinciples (governmentLed socialParticipation
    inclusiveAndDiverse safeAndHighQuality accessible : Bool) : Bool :=
  governmentLed && socialParticipation && inclusiveAndDiverse &&
    safeAndHighQuality && accessible

theorem accessibilityRequiredForServicePrinciples (government society inclusion quality : Bool) :
    reflectsPreschoolServicePrinciples government society inclusion quality false = false := by
  simp [reflectsPreschoolServicePrinciples]

example : reflectsPreschoolServicePrinciples true true true true true = true := by decide
example : reflectsPreschoolServicePrinciples false true true true true = false := by decide
```

</details>

> 第六十六条　对违反本条例规定的行为，除依法追究相应法律责任外，有关部门还应当按照规定，将有关单位及个人失信信息向本市公共信用信息平台归集，并依法采取惩戒措施。

[第 66 条 · 违规后的公共信用信息归集及惩戒 · 查看 Lean 形式化](上海市学前教育与托育服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规后的公共信用信息归集及惩戒。有关单位及个人失信信息的归集以违反本条例和符合归集规定为条件。惩戒措施也以违反本条例和符合依法惩戒条件为前提。 -/
def preschoolCreditMeasures
    (ordinanceViolation coveredCreditInformation lawfulDiscipline : Bool) : Bool × Bool :=
  (ordinanceViolation && coveredCreditInformation,
   ordinanceViolation && lawfulDiscipline)

theorem creditMeasuresRequireViolation (information discipline : Bool) :
    preschoolCreditMeasures false information discipline = (false, false) := by
  simp [preschoolCreditMeasures]

example : preschoolCreditMeasures true true true = (true, true) := by decide
example : preschoolCreditMeasures true false false = (false, false) := by decide
```

</details>

### [上海市安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801)

索引公布日 2021-10-28，施行日 2021-12-01。

> 第十二条　本市强化安全生产的数字化管控，推动"一网通办""一网统管"平台融合赋能安全生产，运用大数据、物联网、人工智能等现代信息技术，依托大数据资源平台，汇聚涉及安全生产的各类基础信息以及风险管控与隐患排查治理、事故查处、应急救援、行政执法等信息资源，加强数据共享和专业应用开放，提升对安全风险隐患实时动态感知、科学高效研判、快速响应处置的能力和水平。
> 本市依托"随申码"企业服务功能（企业码），支持各区、各部门在安全生产及应急管理场景应用。

[第 12 条 · 全文 · 查看 Lean 形式化](上海市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市安全生产平台汇聚法定信息并共享。 -/
def safetyInfoGovernance12 (municipalPlatform collectsRiskAndIncidentInformation sharesData : Bool) : Bool := municipalPlatform && collectsRiskAndIncidentInformation && sharesData
theorem safetyInfoGovernance12Positive : safetyInfoGovernance12 true true true = true := rfl
example : safetyInfoGovernance12 true true true = true := rfl
example : safetyInfoGovernance12 true true false = false := rfl
```

</details>

> 第二十三条　市应急管理部门应当会同市经济信息化、发展改革、公安、交通、海事、生态环境等部门，制定本市禁止、限制、管控危险化学品生产、储存、经营、使用、运输等的目录，并向社会公布。
> 本市建立危险化学品全过程监管信息系统，对生产、储存、运输、经营、使用、废弃处置等各环节进行全过程信息化管理和监控，并实现企业、监管部门以及应急救援相关部门之间信息互联互通。

[第 23 条 · 行政职责 · 查看 Lean 形式化](上海市安全生产条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职责。市应急部门会同有关部门制定并公开危险化学品分类管理目录。 -/
def hazardDirectoryPublication23 (cityEmergencyDepartment coordinatesListedDepartments publishesDirectory : Bool) : Bool := cityEmergencyDepartment && coordinatesListedDepartments && publishesDirectory
theorem hazardDirectoryPublication23Positive : hazardDirectoryPublication23 true true true = true := rfl
example : hazardDirectoryPublication23 true true true = true := rfl
example : hazardDirectoryPublication23 true true false = false := rfl
```

</details>

> 第九十条　本条例第三十八条、第三十九条涉及的生产经营单位从业人员的人数，包括接受其作业指令的劳务派遣人员、灵活用工人员的人数。

[第 90 条 · 全文 · 查看 Lean 形式化](上海市安全生产条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。计入受指令的劳务派遣和灵活用工人员。 -/
def workerHeadcountInclusion90 (coveredArticle obeysOperationsInstruction dispatchedWorker flexibleWorker : Bool) : Bool := coveredArticle && obeysOperationsInstruction && (dispatchedWorker || flexibleWorker)
theorem workerHeadcountInclusion90Positive : workerHeadcountInclusion90 true true false true = true := rfl
example : workerHeadcountInclusion90 true true false true = true := rfl
example : workerHeadcountInclusion90 true false false true = false := rfl
```

</details>

### [上海市实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d)

索引公布日 2024-09-27，施行日 2024-09-28。

> 第四条　本市将义务教育事业纳入全市国民经济和社会发展规划。

[第 4 条 · 全文 · 查看 Lean 形式化](上海市实施《中华人民共和国义务教育法》办法.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。义务教育纳入本市国民经济和社会发展规划。 -/
def compulsoryEducationPlanning4 (cityPlan economicSocialDevelopment compulsoryEducationIncluded : Bool) : Bool := cityPlan && economicSocialDevelopment && compulsoryEducationIncluded
theorem compulsoryEducationPlanning4Positive : compulsoryEducationPlanning4 true true true = true := rfl
example : compulsoryEducationPlanning4 true true true = true := rfl
example : compulsoryEducationPlanning4 true true false = false := rfl
```

</details>

> 第十一条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
> 适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请，由当地区教育行政部门或者乡镇人民政府批准。

[第 11 条 · 儿童达到入学年龄时监护人的送学义务 · 查看 Lean 形式化](上海市实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 儿童达到入学年龄时监护人的送学义务。已满六周岁时达到本款规定的年龄门槛。 -/
def enrollmentAgeReached (age : Nat) : Prop :=
  6 ≤ age

theorem enrollmentAgeFromSix (age : Nat) (h : 6 ≤ age) :
    enrollmentAgeReached age :=
  h

example : enrollmentAgeReached 6 := by unfold enrollmentAgeReached; decide
example : ¬ enrollmentAgeReached 5 := by unfold enrollmentAgeReached; decide
```

</details>

> 第十四条　父母或者其他法定监护人在本市工作或者居住期间，其同住的非本市户籍适龄儿童、少年需要在本市接受义务教育的，由其父母或者其他法定监护人持本人身份证明与就业证明或者本人身份证明与居住证明，以及适龄儿童、少年的身份证明等材料，到居住地所在区教育行政部门申请就读，区教育行政部门应当统筹解决。

[第 14 条 · 非本市户籍适龄儿童、少年申请就读的身份、就业或居住证明 · 查看 Lean 形式化](上海市实施《中华人民共和国义务教育法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非本市户籍适龄儿童、少年申请就读的身份、就业或居住证明。在本条适用情形下，列明的证明包括监护人和儿童少年的身份证明，以及监护人的就业证明或居住证明。 -/
def listedEnrollmentEvidence
    (guardianId childId employment residence : Bool) : Bool :=
  guardianId && childId && (employment || residence)

theorem residenceOrEmploymentEvidence (employment residence : Bool) :
    listedEnrollmentEvidence true true employment residence = (employment || residence) := by
  rfl

example : listedEnrollmentEvidence true true false true = true := by decide
example : listedEnrollmentEvidence true true true false = true := by decide
example : listedEnrollmentEvidence true false true true = false := by decide
example : listedEnrollmentEvidence true true false false = false := by decide
```

</details>

> 第二十五条　本市完善教师工资制度。市和区人民政府应当缩小区之间、学校之间教师工资差距，推进全市教师工资水平均衡化。教师的平均工资水平应当不低于当地公务员的平均工资水平。

[第 25 条 · 教师与当地公务员平均工资水平比较 · 查看 Lean 形式化](上海市实施《中华人民共和国义务教育法》办法.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师与当地公务员平均工资水平比较。教师平均工资不得低于当地公务员平均工资，允许二者相等。 -/
def meetsTeacherSalaryFloor (teacherAverage localCivilServantAverage : Nat) : Prop :=
  localCivilServantAverage ≤ teacherAverage

theorem equalAverageSalaryMeetsFloor (average : Nat) :
    meetsTeacherSalaryFloor average average :=
  Nat.le_refl average

example : meetsTeacherSalaryFloor 100 100 := by unfold meetsTeacherSalaryFloor; decide
example : ¬ meetsTeacherSalaryFloor 99 100 := by unfold meetsTeacherSalaryFloor; decide
```

</details>

### [上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9)

索引公布日 2025-09-25，施行日 2025-09-26。

> 第十六条　市、区人民代表大会代表十人以上联名，乡、镇人民代表大会代表五人以上联名，有权向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。代表提出的议案按照相关规定处理。

[第 16 条 · 市、区、乡、镇人大代表向本级人大提出议案 · 查看 Lean 形式化](上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区、乡、镇人大代表向本级人大提出议案。市、区代表联名至少十人，乡、镇代表联名至少五人，且议案属于本级人大职权范围。 -/
def proposalEligible (cityOrDistrict : Bool) (signers : Nat) (withinAuthority : Bool) : Bool :=
  decide ((if cityOrDistrict then 10 else 5) ≤ signers) && withinAuthority

theorem proposalEligibleOfThresholdAndScope (cityOrDistrict : Bool) (signers : Nat)
    (h : (if cityOrDistrict then 10 else 5) ≤ signers) :
    proposalEligible cityOrDistrict signers true = true := by
  simp [proposalEligible, h]

example : proposalEligible true 10 true = true := by decide
example : proposalEligible true 9 true = false := by decide
example : proposalEligible false 5 true = true := by decide
example : proposalEligible false 5 false = false := by decide
```

</details>

> 第二十一条　代表在审议议案和报告时，可以口头或者书面向本级有关国家机关提出询问。有关国家机关应当派负责人或者由其委托的负责人员在会议期间回答代表的询问。如果询问涉及的问题比较复杂，由受询问机关提出申请，经主席团或者有关的代表团同意，可以在闭会后两个月内作出答复。

[第 21 条 · 审议议案和报告时代表询问的闭会后答复 · 查看 Lean 形式化](上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议议案和报告时代表询问的闭会后答复。询问问题较复杂、受询问机关提出申请并获主席团或者有关代表团同意时，可在闭会后两个月内答复。 -/
def deferredReplyPermitted (complex applied presidiumConsent delegationConsent : Bool)
    (monthsAfterClose : Nat) : Bool :=
  complex && applied && (presidiumConsent || delegationConsent) &&
    decide (monthsAfterClose ≤ 2)

theorem deferredReplyPermittedOfDelegationConsent (presidiumConsent : Bool)
    (monthsAfterClose : Nat) (h : monthsAfterClose ≤ 2) :
    deferredReplyPermitted true true presidiumConsent true monthsAfterClose = true := by
  simp [deferredReplyPermitted, h]

example : deferredReplyPermitted true true true false 2 = true := by decide
example : deferredReplyPermitted true false true false 2 = false := by decide
example : deferredReplyPermitted true true false false 2 = false := by decide
example : deferredReplyPermitted true true true false 3 = false := by decide
```

</details>

### [上海市实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01)

国家库快照版本 4028abcc612777930161285aa38c1a01。

> 第二十六条　各级人民政府有关部门应当按照有关规定，核定、落实农业技术推广机构的人员编制。
> 农业技术推广机构中具有中等以上专业水平的技术人员不应少于编制人数的百分之八十。
> 任何部门不得占用农业技术推广机构的人员编制。

[第 26 条 · 第二款 · 查看 Lean 形式化](上海市实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。以编制人数为基数，中等以上专业水平的技术人员至少占百分之八十。 -/
def meetsTechnicalStaffMinimum (establishment qualified : Nat) : Prop :=
  4 * establishment ≤ 5 * qualified

theorem staffing_for_multiples_of_five (units qualified : Nat) :
    meetsTechnicalStaffMinimum (5 * units) qualified ↔ 4 * units ≤ qualified := by
  unfold meetsTechnicalStaffMinimum
  omega

example : meetsTechnicalStaffMinimum 10 8 := by
  unfold meetsTechnicalStaffMinimum
  decide

example : ¬ meetsTechnicalStaffMinimum 11 8 := by
  unfold meetsTechnicalStaffMinimum
  decide
```

</details>

> 第三十四条　当事人对行政主管部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
> 当事人逾期不申请复议，不提起诉讼，又不履行处罚决定的，作出处罚决定的部门可以申请人民法院强制执行。

[第 34 条 · 第二款 · 查看 Lean 形式化](上海市实施《中华人民共和国农业技术推广法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。当事人逾期未申请复议、未提起诉讼且未履行处罚决定，作出处罚决定的部门可以申请人民法院强制执行。 -/
def mayApplyForEnforcement (deadlinesExpired reviewFiled lawsuitFiled decisionPerformed : Bool) : Bool :=
  deadlinesExpired && !reviewFiled && !lawsuitFiled && !decisionPerformed

theorem performance_blocks_enforcement_application (expired reviewed sued : Bool) :
    mayApplyForEnforcement expired reviewed sued true = false := by
  cases expired <;> cases reviewed <;> cases sued <;> rfl

example : mayApplyForEnforcement true false false false = true := by decide

example : mayApplyForEnforcement true true false false = false := by decide
```

</details>

### [上海市实施《中华人民共和国农民专业合作社法》办法](https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f)

索引公布日 2020-03-19，施行日 2020-05-01。

> 第一条　为了规范本市农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益，鼓励、支持、引导农民专业合作社高质量发展，有效推进本市农村"美丽家园""绿色田园""幸福乐园"工程建设，促进乡村振兴战略实施，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合本市实际，制定本办法。

[第 1 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国农民专业合作社法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。制定目的包括保护合作社及成员权益并引导合作社高质量发展 -/
def cooperativeLegislativePurpose (protectsRights guidesDevelopment : Bool) : Bool :=
  protectsRights && guidesDevelopment

theorem cooperativeLegislativePurposeCriterion (protectsRights guidesDevelopment : Bool) :
    cooperativeLegislativePurpose protectsRights guidesDevelopment = true ↔ protectsRights = true ∧ guidesDevelopment = true := by
  cases protectsRights <;> cases guidesDevelopment <;> decide

example : cooperativeLegislativePurpose true true = true := by decide
example : cooperativeLegislativePurpose false true = false := by decide
```

</details>

> 第三十三条　农民专业合作社享受国家规定的对农业生产、加工、流通、服务和其他涉农经济活动的税收优惠。

[第 33 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国农民专业合作社法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。农民专业合作社享有国家对相关涉农经济活动规定的税收优惠 -/
def cooperativeTaxPreference (farmersCooperative nationalPreferenceApplies : Bool) : Bool :=
  farmersCooperative && nationalPreferenceApplies

theorem cooperativeTaxPreferenceCriterion (farmersCooperative nationalPreferenceApplies : Bool) :
    cooperativeTaxPreference farmersCooperative nationalPreferenceApplies = true ↔ farmersCooperative = true ∧ nationalPreferenceApplies = true := by
  cases farmersCooperative <;> cases nationalPreferenceApplies <;> decide

example : cooperativeTaxPreference true true = true := by decide
example : cooperativeTaxPreference true false = false := by decide
```

</details>

### [上海市实施《中华人民共和国反恐怖主义法》办法](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec)

索引公布日 2021-10-28，施行日 2021-12-01。

> 第一条　为了贯彻落实总体国家安全观，防范和惩治恐怖活动，加强反恐怖主义工作，维护国家安全、公共安全和人民生命财产安全，根据《中华人民共和国反恐怖主义法》（以下简称反恐怖主义法）和其他有关法律、行政法规，结合本市实际，制定本办法。

[第 1 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。依据反恐怖主义法和其他有关法律行政法规并结合本市实际制定 -/
def measureBasis (counterterrorismLaw relatedLegislation localConditions : Bool) : Bool :=
  counterterrorismLaw && relatedLegislation && localConditions

theorem measureBasisCriterion (counterterrorismLaw relatedLegislation localConditions : Bool) :
    measureBasis counterterrorismLaw relatedLegislation localConditions = true ↔ counterterrorismLaw = true ∧ relatedLegislation = true ∧ localConditions = true := by
  cases counterterrorismLaw <;> cases relatedLegislation <;> cases localConditions <;> decide

example : measureBasis true true true = true := by decide
example : measureBasis true false true = false := by decide
```

</details>

> 第三条　本市反恐怖主义工作应当坚持统一领导、分工负责，防范为主、惩防结合，先发制敌、保持主动，整体防控、专群结合的原则。

[第 3 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。第一项原则要求统一领导和分工负责 -/
def responsibilityPrinciple (unifiedLeadership assignedResponsibilities : Bool) : Bool :=
  unifiedLeadership && assignedResponsibilities

theorem responsibilityPrincipleCriterion (unifiedLeadership assignedResponsibilities : Bool) :
    responsibilityPrinciple unifiedLeadership assignedResponsibilities = true ↔ unifiedLeadership = true ∧ assignedResponsibilities = true := by
  cases unifiedLeadership <;> cases assignedResponsibilities <;> decide

example : responsibilityPrinciple true true = true := by decide
example : responsibilityPrinciple true false = false := by decide
```

</details>

> 第四条　反恐怖主义工作应当依法进行，尊重和保障人权，维护公民和组织的合法权益。
> 在反恐怖主义工作中，应当尊重公民的宗教信仰自由和民族风俗习惯，禁止任何基于地域、民族、宗教等理由的歧视性做法。

[第 4 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。禁止基于地域、民族或宗教的歧视性做法 -/
def nondiscrimination (discriminatesByRegion discriminatesByEthnicity discriminatesByReligion : Bool) : Bool :=
  discriminatesByRegion || discriminatesByEthnicity || discriminatesByReligion

theorem nondiscriminationCriterion (discriminatesByRegion discriminatesByEthnicity discriminatesByReligion : Bool) :
    nondiscrimination discriminatesByRegion discriminatesByEthnicity discriminatesByReligion = true ↔ discriminatesByRegion = true ∨ discriminatesByEthnicity = true ∨ discriminatesByReligion = true := by
  cases discriminatesByRegion <;> cases discriminatesByEthnicity <;> cases discriminatesByReligion <;> decide

example : nondiscrimination false true false = true := by decide
example : nondiscrimination false false false = false := by decide
```

</details>

> 第五条　市反恐怖主义工作领导机构按照国家反恐怖主义工作部署，统一领导和指挥本市反恐怖主义工作。
> 各区反恐怖主义工作领导机构在市反恐怖主义工作领导机构的领导和指挥下，负责本地区反恐怖主义工作。
> 乡镇人民政府、街道办事处根据需要设立反恐怖主义工作领导机构，在上级反恐怖主义工作领导机构的领导和指挥下，落实辖区内反恐怖主义工作要求。

[第 5 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。乡镇政府和街道办事处根据需要设立相应工作领导机构 -/
def localBodyEstablishment (townshipGovernment subdistrictOffice needed : Bool) : Bool :=
  (townshipGovernment || subdistrictOffice) && needed

theorem localBodyEstablishmentCriterion (townshipGovernment subdistrictOffice needed : Bool) :
    localBodyEstablishment townshipGovernment subdistrictOffice needed = true ↔ (townshipGovernment = true ∨ subdistrictOffice = true) ∧ needed = true := by
  cases townshipGovernment <;> cases subdistrictOffice <;> cases needed <;> decide

example : localBodyEstablishment false true true = true := by decide
example : localBodyEstablishment true false false = false := by decide
```

</details>

> 第六条　居民委员会、村民委员会通过开展群防群治、宣传教育等方式，依法协助人民政府及有关部门做好反恐怖主义工作。
> 鼓励企业事业单位、社会组织和个人开展反恐怖主义宣传教育、志愿服务等活动。

[第 6 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。鼓励企业事业单位、社会组织和个人参与宣传教育或志愿服务 -/
def publicParticipation (enterpriseOrInstitution socialOrganization individual publicEducation volunteerService : Bool) : Bool :=
  (enterpriseOrInstitution || socialOrganization || individual) && (publicEducation || volunteerService)

theorem publicParticipationCriterion (enterpriseOrInstitution socialOrganization individual publicEducation volunteerService : Bool) :
    publicParticipation enterpriseOrInstitution socialOrganization individual publicEducation volunteerService = true ↔ (enterpriseOrInstitution = true ∨ socialOrganization = true ∨ individual = true) ∧ (publicEducation = true ∨ volunteerService = true) := by
  cases enterpriseOrInstitution <;> cases socialOrganization <;> cases individual <;> cases publicEducation <;> cases volunteerService <;> decide

example : publicParticipation false true false true false = true := by decide
example : publicParticipation false false false false true = false := by decide
```

</details>

> 第七条　本市与相关省、自治区、直辖市开展信息沟通和工作协作，建立反恐怖主义工作跨行政区域合作机制。
> 本市推动建立长江三角洲区域反恐怖主义情报信息互通、数据资源共享、应对处置联动、执法标准统一的工作机制，增强区域反恐怖主义工作实效。

[第 7 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。与相关省、自治区、直辖市建立跨行政区域合作机制 -/
def interregionalCooperation (relevantProvince autonomousRegion municipality : Bool) : Bool :=
  relevantProvince || autonomousRegion || municipality

theorem interregionalCooperationCriterion (relevantProvince autonomousRegion municipality : Bool) :
    interregionalCooperation relevantProvince autonomousRegion municipality = true ↔ relevantProvince = true ∨ autonomousRegion = true ∨ municipality = true := by
  cases relevantProvince <;> cases autonomousRegion <;> cases municipality <;> decide

example : interregionalCooperation false false true = true := by decide
example : interregionalCooperation false false false = false := by decide
```

</details>

> 第八条　本市在国家有关部门的指导下，参与反恐怖主义国际合作，学习借鉴国际反恐怖主义经验，促进人员技术交流，提升超大城市防范和应对恐怖主义威胁的能力。

[第 8 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市参与国际合作并接受国家有关部门指导 -/
def internationalCooperation (participates nationalGuidance : Bool) : Bool :=
  participates && nationalGuidance

theorem internationalCooperationCriterion (participates nationalGuidance : Bool) :
    internationalCooperation participates nationalGuidance = true ↔ participates = true ∧ nationalGuidance = true := by
  cases participates <;> cases nationalGuidance <;> decide

example : internationalCooperation true true = true := by decide
example : internationalCooperation true false = false := by decide
```

</details>

> 第九条　市、区反恐怖主义工作领导机构承担下列工作职责：
> （一）制定本级反恐怖主义工作规划、计划和预案；
> （二）研究、协调反恐怖主义工作重大问题；
> （三）监督、检查工作职责落实情况，健全考核机制；
> （四）统筹、指导反恐怖主义情报信息工作，健全本级反恐怖主义情报信息机制；
> （五）指导反恐怖主义安全防范，领导、指挥恐怖事件的应对处置工作；
> （六）组织反恐怖主义宣传教育；
> （七）法律、法规规定的其他职责。
> 市、区反恐怖主义工作领导机构办公室承担本级反恐怖主义工作领导机构的日常工作。

[第 9 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市区工作领导机构办公室承担本级机构日常工作 -/
def officeDailyWork (municipalOffice districtOffice sameLevelDailyWork : Bool) : Bool :=
  (municipalOffice || districtOffice) && sameLevelDailyWork

theorem officeDailyWorkCriterion (municipalOffice districtOffice sameLevelDailyWork : Bool) :
    officeDailyWork municipalOffice districtOffice sameLevelDailyWork = true ↔ (municipalOffice = true ∨ districtOffice = true) ∧ sameLevelDailyWork = true := by
  cases municipalOffice <;> cases districtOffice <;> cases sameLevelDailyWork <;> decide

example : officeDailyWork false true true = true := by decide
example : officeDailyWork false true false = false := by decide
```

</details>

> 第十条　公安机关应当履行下列反恐怖主义工作职责：
> （一）预防、制止以及调查恐怖主义违法犯罪活动；
> （二）会同有关部门指导和监督反恐怖主义安全防范工作；
> （三）搜集、分析、研判反恐怖主义情报信息，通报、预警恐怖事件风险；
> （四）开展日常巡逻防控，加强对重点目标的巡逻、检查；
> （五）负责枪支弹药、管制器具、民用爆炸物品、烟花爆竹、易制爆危险化学品、剧毒化学品、核与放射物品等危险物品的公共安全管理；
> （六）开展恐怖事件的应对处置工作。

[第 10 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。公安机关会同有关部门履行指导和监督职责 -/
def jointOversight (withRelevantDepartments guides supervises : Bool) : Bool :=
  withRelevantDepartments && guides && supervises

theorem jointOversightCriterion (withRelevantDepartments guides supervises : Bool) :
    jointOversight withRelevantDepartments guides supervises = true ↔ withRelevantDepartments = true ∧ guides = true ∧ supervises = true := by
  cases withRelevantDepartments <;> cases guides <;> cases supervises <;> decide

example : jointOversight true true true = true := by decide
example : jointOversight true true false = false := by decide
```

</details>

> 第十一条　国家安全机关负责搜集、分析、研判反恐怖主义情报信息，调查涉及境外的恐怖活动嫌疑或者恐怖活动嫌疑人员等工作。

[第 11 条 · 行政机关分工 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L533)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关分工。国家安全机关依法承担涉境外案件的调查等法定职责。 -/
def counterterrorismLegalMandate11 (stateSecurityAgency withinStatutoryMandate overseasRelatedInvestigation : Bool) : Bool := stateSecurityAgency && withinStatutoryMandate && overseasRelatedInvestigation
theorem counterterrorismLegalMandate11Positive : counterterrorismLegalMandate11 true true true = true := rfl
example : counterterrorismLegalMandate11 true true true = true := rfl
example : counterterrorismLegalMandate11 false true true = false := rfl
```

</details>

> 第十二条　交通部门负责指导和监督货物运输、旅客运输、公共交通、机动车租赁行业反恐怖主义安全防范等工作。
> 邮政、商务、经济信息化部门分别负责指导和监督邮政快递、二手车交易、成品油销售行业反恐怖主义安全防范等工作。
> 网信、通信管理等部门按照各自职责，指导和监督电信业务经营者、互联网服务提供者落实网络安全与信息内容监督制度、安全技术防范措施等工作。
> 教育部门负责指导和监督各级各类学校反恐怖主义安全防范和反恐怖主义知识教育等工作。
> 人力资源社会保障、新闻出版、文化旅游、应急、市场监管、卫生健康、农业、规划资源、住房城乡建设管理、民族宗教等部门应当按照各自职责，做好反恐怖主义相关工作。

[第 12 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。教育部门负责指导和监督各级各类学校的相关知识教育 -/
def educationAuthorityDuties (educationAuthority schoolKnowledgeEducation : Bool) : Bool :=
  educationAuthority && schoolKnowledgeEducation

theorem educationAuthorityDutiesCriterion (educationAuthority schoolKnowledgeEducation : Bool) :
    educationAuthorityDuties educationAuthority schoolKnowledgeEducation = true ↔ educationAuthority = true ∧ schoolKnowledgeEducation = true := by
  cases educationAuthority <;> cases schoolKnowledgeEducation <;> decide

example : educationAuthorityDuties true true = true := by decide
example : educationAuthorityDuties true false = false := by decide
```

</details>

> 第十四条　任何单位和个人都有协助、配合有关部门开展反恐怖主义工作的义务，发现恐怖活动嫌疑或者恐怖活动嫌疑人员的，应当及时向公安机关或者有关部门报告，并配合调查核实。
> 相关行业组织应当加强行业自律，引导、督促会员单位建立和完善反恐怖主义安全防范制度，做好日常安全防范工作。

[第 14 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。行业组织加强自律并引导督促会员单位完善相关制度 -/
def industrySelfRegulation (selfRegulation guidesMembers supervisesMembers : Bool) : Bool :=
  selfRegulation && guidesMembers && supervisesMembers

theorem industrySelfRegulationCriterion (selfRegulation guidesMembers supervisesMembers : Bool) :
    industrySelfRegulation selfRegulation guidesMembers supervisesMembers = true ↔ selfRegulation = true ∧ guidesMembers = true ∧ supervisesMembers = true := by
  cases selfRegulation <;> cases guidesMembers <;> cases supervisesMembers <;> decide

example : industrySelfRegulation true true true = true := by decide
example : industrySelfRegulation true true false = false := by decide
```

</details>

> 第十五条　市、区人民政府及有关部门应当加强爱国主义、国家安全教育，通过多种形式普及反恐怖主义相关法律、法规和知识，引导公众自觉抵制恐怖主义、极端主义思想和活动，提高反恐怖主义意识。
> 教育、人力资源社会保障部门和学校、有关职业培训机构应当将恐怖活动预防、应急知识纳入教育、教学、培训的内容。
> 新闻、广播、电视、文化、宗教、互联网等有关单位应当有针对性地面向社会进行反恐怖主义宣传教育，依照有关规定刊登或者播放反恐怖主义公益广告。

[第 15 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L200)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。相关教育教学培训纳入预防与应急知识 -/
def curriculumRequirements (preventionKnowledge emergencyKnowledge : Bool) : Bool :=
  preventionKnowledge && emergencyKnowledge

theorem curriculumRequirementsCriterion (preventionKnowledge emergencyKnowledge : Bool) :
    curriculumRequirements preventionKnowledge emergencyKnowledge = true ↔ preventionKnowledge = true ∧ emergencyKnowledge = true := by
  cases preventionKnowledge <;> cases emergencyKnowledge <;> decide

example : curriculumRequirements true true = true := by decide
example : curriculumRequirements true false = false := by decide
```

</details>

> 第十七条　铁路、公路、水上、航空的货运运营单位应当实行安全查验制度，对客户身份进行查验，依照规定对运输物品进行安全检查或者开封验视，并实行运输客户身份、物品信息登记制度。
> 邮政、快递企业应当依照规定，落实收寄验视、实名收寄等安全防范制度，并对寄递客户身份、物品信息等进行登记。
> 对禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品，不得运输、寄递。

[第 17 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。货运运营单位登记运输客户身份和物品信息 -/
def freightRegistration (customerIdentityRecorded goodsInformationRecorded : Bool) : Bool :=
  customerIdentityRecorded && goodsInformationRecorded

theorem freightRegistrationCriterion (customerIdentityRecorded goodsInformationRecorded : Bool) :
    freightRegistration customerIdentityRecorded goodsInformationRecorded = true ↔ customerIdentityRecorded = true ∧ goodsInformationRecorded = true := by
  cases customerIdentityRecorded <;> cases goodsInformationRecorded <;> decide

example : freightRegistration true true = true := by decide
example : freightRegistration true false = false := by decide
```

</details>

> 第十八条　道路长途客运、省际水路客运业务经营者应当依照规定，对客户进行实名售票、实名查验和物品安检；对客户身份不明或者拒绝实名查验，以及违反规定携带、托运违禁或者管制物品的，不得提供服务。

[第 18 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。道路长途客运和省际水路客运经营者属于本条适用主体 -/
def passengerServiceScope (longDistanceRoadOperator interprovincialWaterOperator : Bool) : Bool :=
  longDistanceRoadOperator || interprovincialWaterOperator

theorem passengerServiceScopeCriterion (longDistanceRoadOperator interprovincialWaterOperator : Bool) :
    passengerServiceScope longDistanceRoadOperator interprovincialWaterOperator = true ↔ longDistanceRoadOperator = true ∨ interprovincialWaterOperator = true := by
  cases longDistanceRoadOperator <;> cases interprovincialWaterOperator <;> decide

example : passengerServiceScope false true = true := by decide
example : passengerServiceScope false false = false := by decide
```

</details>

> 第二十三条　对管制器具、危险化学品、民用爆炸物品，市人民政府可以决定在特定区域、特定时间，对其生产、进出口、运输、销售、使用、报废实施管制，可以禁止使用现金、实物进行交易或者对交易活动作出其他限制。

[第 23 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L249)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市人民政府作出本条所述管制决定可限定特定区域与特定时间 -/
def decisionExtent (municipalGovernment specifiedArea specifiedTime : Bool) : Bool :=
  municipalGovernment && specifiedArea && specifiedTime

theorem decisionExtentCriterion (municipalGovernment specifiedArea specifiedTime : Bool) :
    decisionExtent municipalGovernment specifiedArea specifiedTime = true ↔ municipalGovernment = true ∧ specifiedArea = true ∧ specifiedTime = true := by
  cases municipalGovernment <;> cases specifiedArea <;> cases specifiedTime <;> decide

example : decisionExtent true true true = true := by decide
example : decisionExtent true true false = false := by decide
```

</details>

> 第二十五条　疾病预防控制机构、医疗机构以及从事病原微生物实验的单位、保藏机构等，应当依照规定落实对传染菌种、毒种和传染病检测样本采集、保藏、携带、运输、使用过程的管理要求，采取相应的防护和安全保卫措施，防止丢失、泄漏或者被盗、被抢。

[第 25 条 · 管理主体与依法依规义务 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L543)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理主体与依法依规义务。列举机构应依法履行相关管理义务。 -/
def regulatedInstitutionDuty25 (diseaseControl medicalInstitution coveredLaboratoryOrRepository statutoryManagementApplies : Bool) : Bool := (diseaseControl || medicalInstitution || coveredLaboratoryOrRepository) && statutoryManagementApplies
theorem regulatedInstitutionDuty25Positive : regulatedInstitutionDuty25 false false true true = true := rfl
example : regulatedInstitutionDuty25 false false true true = true := rfl
example : regulatedInstitutionDuty25 false false true false = false := rfl
```

</details>

> 第二十六条　电信业务经营者、互联网服务提供者应当依法履行下列反恐怖主义安全防范义务：
> （一）落实网络安全保护责任，采取防范计算机病毒和网络攻击、网络侵入等危害网络安全行为的技术措施；
> （二）对用户进行真实身份验证，保存网络日志；
> （三）对用户发布信息进行管理和巡查，发现含有恐怖主义、极端主义内容的信息，应当立即停止传输、保存相关记录、删除相关信息，并向公安机关或者有关部门报告。
> 提供物流、住宿、机动车租赁、二手车交易等信息服务的互联网服务提供者，应当为公安机关、国家安全机关依法进行防范、调查恐怖活动，提供技术接口和解密等技术支持与协助。

[第 26 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L264)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。第二项要求电信业务经营者及互联网服务提供者核验用户真实身份并保存网络日志 -/
def providerIdentityRecords (identityVerified logsRetained : Bool) : Bool :=
  identityVerified && logsRetained

theorem providerIdentityRecordsCriterion (identityVerified logsRetained : Bool) :
    providerIdentityRecords identityVerified logsRetained = true ↔ identityVerified = true ∧ logsRetained = true := by
  cases identityVerified <;> cases logsRetained <;> decide

example : providerIdentityRecords true true = true := by decide
example : providerIdentityRecords true false = false := by decide
```

</details>

> 第三十一条　涉及重点目标新建、改建、扩建的建设项目，应当根据国土空间规划、相关标准和实际需要，同步设计、同步建设、同步运行符合规定的防范恐怖袭击技防、物防设备、设施。
> 规划资源部门在审核建设工程设计方案时，应当就重点目标配套的防范恐怖袭击技防、物防设备、设施建设要求，征询公安机关等相关部门的意见。
> 施工图审查机构在审核建设工程施工图设计文件时，应当依照有关法律、法规和防范恐怖袭击技防、物防设备、设施工程建设标准，对重点目标配套的防范恐怖袭击技防、物防设备、设施的设计内容进行审查；不符合有关强制性要求的，不予审查通过。

[第 31 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L283)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。规划资源部门在审核所涉建设工程设计方案时征询相关部门意见 -/
def planningConsultation (reviewsRelevantDesign consultsRelevantDepartments : Bool) : Bool :=
  reviewsRelevantDesign && consultsRelevantDepartments

theorem planningConsultationCriterion (reviewsRelevantDesign consultsRelevantDepartments : Bool) :
    planningConsultation reviewsRelevantDesign consultsRelevantDepartments = true ↔ reviewsRelevantDesign = true ∧ consultsRelevantDepartments = true := by
  cases reviewsRelevantDesign <;> cases consultsRelevantDepartments <;> decide

example : planningConsultation true true = true := by decide
example : planningConsultation true false = false := by decide
```

</details>

> 第三十二条　对重点目标以外涉及公共安全的其他单位、场所、活动、设施，其主管部门和管理单位应当依照法律、法规规定，建立健全安全管理制度，采取必要的反恐怖主义安全防范措施，落实安全防范责任。

[第 32 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L300)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。重点目标以外且涉及公共安全的对象属于本条适用范围 -/
def managementScope (affectsPublicSafety keyTarget : Bool) : Bool :=
  affectsPublicSafety && !keyTarget

theorem managementScopeCriterion (affectsPublicSafety keyTarget : Bool) :
    managementScope affectsPublicSafety keyTarget = true ↔ affectsPublicSafety = true ∧ keyTarget = false := by
  cases affectsPublicSafety <;> cases keyTarget <;> decide

example : managementScope true false = true := by decide
example : managementScope true true = false := by decide
```

</details>

> 第三十五条　市反恐怖主义情报信息中心根据需要，可以依托市大数据资源平台获取有关公共数据，用于反恐怖主义工作。
> 市大数据中心应当推动有关公共数据的归集、整合，并加强与市反恐怖主义情报信息中心的数据对接。

[第 35 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L315)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市大数据中心推动相关公共数据归集整合并加强数据对接 -/
def dataCenterCoordination (collects integrates coordinates : Bool) : Bool :=
  collects && integrates && coordinates

theorem dataCenterCoordinationCriterion (collects integrates coordinates : Bool) :
    dataCenterCoordination collects integrates coordinates = true ↔ collects = true ∧ integrates = true ∧ coordinates = true := by
  cases collects <;> cases integrates <;> cases coordinates <;> decide

example : dataCenterCoordination true true true = true := by decide
example : dataCenterCoordination true false true = false := by decide
```

</details>

> 第三十六条　公安机关、国家安全机关和有关部门应当加强反恐怖主义情报信息专业队伍建设，建立情报信息人员选用、培训、考核等制度。
> 公安机关、国家安全机关和有关部门可以依托基层组织和有关单位建立反恐怖主义信息报告员队伍。

[第 36 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L331)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。有关机关部门建立专业人员选用、培训及考核制度 -/
def personnelSystems (selectionSystem trainingSystem assessmentSystem : Bool) : Bool :=
  selectionSystem && trainingSystem && assessmentSystem

theorem personnelSystemsCriterion (selectionSystem trainingSystem assessmentSystem : Bool) :
    personnelSystems selectionSystem trainingSystem assessmentSystem = true ↔ selectionSystem = true ∧ trainingSystem = true ∧ assessmentSystem = true := by
  cases selectionSystem <;> cases trainingSystem <;> cases assessmentSystem <;> decide

example : personnelSystems true true true = true := by decide
example : personnelSystems true false true = false := by decide
```

</details>

> 第三十七条　反恐怖主义工作领导机构、有关部门和单位应当采取必要措施，保护反恐怖主义工作相关信息数据的安全。
> 反恐怖主义工作领导机构、有关部门和单位、个人应当对履行反恐怖主义工作职责、义务过程中知悉的国家秘密、商业秘密和个人隐私予以保密。

[第 37 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L347)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。履行职责义务过程中知悉的商业秘密或个人隐私须保密 -/
def informationConfidentiality (learnedOnDuty businessSecret privateMatter : Bool) : Bool :=
  learnedOnDuty && (businessSecret || privateMatter)

theorem informationConfidentialityCriterion (learnedOnDuty businessSecret privateMatter : Bool) :
    informationConfidentiality learnedOnDuty businessSecret privateMatter = true ↔ learnedOnDuty = true ∧ (businessSecret = true ∨ privateMatter = true) := by
  cases learnedOnDuty <;> cases businessSecret <;> cases privateMatter <;> decide

example : informationConfidentiality true false true = true := by decide
example : informationConfidentiality false true false = false := by decide
```

</details>

> 第三十九条　市、区反恐怖主义工作领导机构成员单位、乡镇人民政府、街道办事处、企业事业单位以及其他组织，应当结合实际情况组织开展反恐怖主义培训和应急演练，提高本单位人员、社会公众应对恐怖事件时的防卫、疏散、应急避险和自救互救等能力。
> 重点目标管理单位应当每年至少组织一次反恐怖主义培训和应急演练。

[第 39 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L363)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。重点目标管理单位每年组织培训和演练的要求 -/
def annualTraining (heldTrainingThisYear heldExerciseThisYear : Bool) : Bool :=
  heldTrainingThisYear && heldExerciseThisYear

theorem annualTrainingCriterion (heldTrainingThisYear heldExerciseThisYear : Bool) :
    annualTraining heldTrainingThisYear heldExerciseThisYear = true ↔ heldTrainingThisYear = true ∧ heldExerciseThisYear = true := by
  cases heldTrainingThisYear <;> cases heldExerciseThisYear <;> decide

example : annualTraining true true = true := by decide
example : annualTraining true false = false := by decide
```

</details>

> 第四十条　发现恐怖事件或者疑似恐怖事件后，公安机关应当立即进行处置，并向反恐怖主义工作领导机构报告。

[第 40 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L379)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。公安机关发现恐怖事件或疑似恐怖事件后应向领导机构报告 -/
def reportingTrigger (eventFound suspectedEventFound : Bool) : Bool :=
  eventFound || suspectedEventFound

theorem reportingTriggerCriterion (eventFound suspectedEventFound : Bool) :
    reportingTrigger eventFound suspectedEventFound = true ↔ eventFound = true ∨ suspectedEventFound = true := by
  cases eventFound <;> cases suspectedEventFound <;> decide

example : reportingTrigger false true = true := by decide
example : reportingTrigger false false = false := by decide
```

</details>

> 第四十一条　恐怖事件发生后，发生地反恐怖主义工作领导机构应当立即启动恐怖事件应对处置预案，成立指挥机构，确定指挥长；根据恐怖事件的性质和危害程度，必要时可以设立现场指挥机构，具体负责现场的应对处置工作。

[第 41 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L394)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。发生地工作领导机构在事件发生后成立指挥机构并确定指挥长 -/
def designationProcedure (commandBodyEstablished commanderDesignated : Bool) : Bool :=
  commandBodyEstablished && commanderDesignated

theorem designationProcedureCriterion (commandBodyEstablished commanderDesignated : Bool) :
    designationProcedure commandBodyEstablished commanderDesignated = true ↔ commandBodyEstablished = true ∧ commanderDesignated = true := by
  cases commandBodyEstablished <;> cases commanderDesignated <;> decide

example : designationProcedure true true = true := by decide
example : designationProcedure true false = false := by decide
```

</details>

> 第四十二条　恐怖事件发生后，负责应对处置的反恐怖主义工作领导机构依照反恐怖主义法规定的权限，可以决定由有关部门和单位采取相应的应对处置措施；对人员密集的活动、场所或者可能导致危害扩大的生产经营活动，可以采取下列应对处置措施：
> （一）中止正在举办或者准备举办的文化、体育、宗教、演出等人员密集的活动，对现场人员予以保护、疏散，并可以在一定时期或者特定区域内暂停此类活动的审批；
> （二）中止可能导致危害扩大的生产经营活动，对现场人员予以保护、疏散，并可以决定暂停此类生产经营活动或者采取其他限制措施；
> （三）暂停或者限制武器、弹药、管制器具、危险化学品、民用爆炸物品、核与放射物品、传染病病原体等物品的生产、经营和运输等活动；
> （四）加强对重点目标、人员密集场所和重要基础设施的巡逻、检查、监控、保卫等，组织专门力量加强社会防控；
> （五）其他必要的应对处置措施。
> 作出决定的反恐怖主义工作领导机构应当明确上述应对处置措施适用的时间和空间范围，并向社会公布。

[第 42 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L409)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。作出决定的机构明确应对措施适用的时间、空间并向社会公布 -/
def publicationRequirements (timeSpecified spaceSpecified published : Bool) : Bool :=
  timeSpecified && spaceSpecified && published

theorem publicationRequirementsCriterion (timeSpecified spaceSpecified published : Bool) :
    publicationRequirements timeSpecified spaceSpecified published = true ↔ timeSpecified = true ∧ spaceSpecified = true ∧ published = true := by
  cases timeSpecified <;> cases spaceSpecified <;> cases published <;> decide

example : publicationRequirements true true true = true := by decide
example : publicationRequirements true true false = false := by decide
```

</details>

> 第四十三条　恐怖事件发生、发展和应对处置信息，由市反恐怖主义工作领导机构统一发布。
> 任何单位和个人不得编造、传播虚假恐怖事件信息；不得报道、传播可能引起模仿的恐怖活动的实施细节；不得发布恐怖事件中残忍、不人道的场景。
> 在恐怖事件的应对处置过程中，除新闻媒体经市反恐怖主义工作领导机构批准外，不得报道、传播现场应对处置的工作人员、人质身份信息和应对处置行动情况。

[第 43 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L430)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。事件发生、发展及应对信息由市工作领导机构统一发布 -/
def officialPublication (municipalLeadingBody unifiedPublication : Bool) : Bool :=
  municipalLeadingBody && unifiedPublication

theorem officialPublicationCriterion (municipalLeadingBody unifiedPublication : Bool) :
    officialPublication municipalLeadingBody unifiedPublication = true ↔ municipalLeadingBody = true ∧ unifiedPublication = true := by
  cases municipalLeadingBody <;> cases unifiedPublication <;> decide

example : officialPublication true true = true := by decide
example : officialPublication true false = false := by decide
```

</details>

> 第四十四条　因报告和制止恐怖活动，在恐怖活动犯罪案件中作证，或者从事反恐怖主义工作，本人或者其近亲属的人身安全面临危险的，经本人或者其近亲属提出申请，公安机关、有关部门应当采取相应的保护措施。

[第 44 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L447)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。因条文所列事项面临人身危险时，本人或近亲属提出申请触发保护义务 -/
def protectionRequest (dangerFromListedActivity personApplied closeRelativeApplied : Bool) : Bool :=
  dangerFromListedActivity && (personApplied || closeRelativeApplied)

theorem protectionRequestCriterion (dangerFromListedActivity personApplied closeRelativeApplied : Bool) :
    protectionRequest dangerFromListedActivity personApplied closeRelativeApplied = true ↔ dangerFromListedActivity = true ∧ (personApplied = true ∨ closeRelativeApplied = true) := by
  cases dangerFromListedActivity <;> cases personApplied <;> cases closeRelativeApplied <;> decide

example : protectionRequest true false true = true := by decide
example : protectionRequest true false false = false := by decide
```

</details>

> 第四十五条　市、区人民政府应当将反恐怖主义工作经费列入同级财政预算，保障反恐怖主义工作基础设施建设、信息化建设、装备物资、表彰奖励等所需经费。

[第 45 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L462)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市、区政府将相关工作经费列入同级财政预算 -/
def counterterrorismBudget (municipalGovernment districtGovernment sameLevelBudget : Bool) : Bool :=
  (municipalGovernment || districtGovernment) && sameLevelBudget

theorem counterterrorismBudgetCriterion (municipalGovernment districtGovernment sameLevelBudget : Bool) :
    counterterrorismBudget municipalGovernment districtGovernment sameLevelBudget = true ↔ (municipalGovernment = true ∨ districtGovernment = true) ∧ sameLevelBudget = true := by
  cases municipalGovernment <;> cases districtGovernment <;> cases sameLevelBudget <;> decide

example : counterterrorismBudget false true true = true := by decide
example : counterterrorismBudget true false false = false := by decide
```

</details>

> 第四十六条　本市鼓励、支持反恐怖主义科学研究和技术创新，开发和推广使用先进的反恐怖主义技术、设备。
> 本市推动大数据、人工智能等现代信息技术在反恐怖主义工作中的应用，依托"一网通办""一网统管"平台赋能反恐怖主义工作，提升信息化、智能化水平。

[第 46 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L477)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。市鼓励支持相关科研和技术创新 -/
def researchAndInnovation (scientificResearch technicalInnovation : Bool) : Bool :=
  scientificResearch || technicalInnovation

theorem researchAndInnovationCriterion (scientificResearch technicalInnovation : Bool) :
    researchAndInnovation scientificResearch technicalInnovation = true ↔ scientificResearch = true ∨ technicalInnovation = true := by
  cases scientificResearch <;> cases technicalInnovation <;> decide

example : researchAndInnovation false true = true := by decide
example : researchAndInnovation false false = false := by decide
```

</details>

> 第四十七条　本市鼓励高等院校、职业学校开展反恐怖主义相关课程建设，提供专业支撑、培养专业人才。

[第 47 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L493)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。鼓励高等院校、职业学校开展相关课程建设 -/
def courseDevelopment (university vocationalSchool offersCourse : Bool) : Bool :=
  (university || vocationalSchool) && offersCourse

theorem courseDevelopmentCriterion (university vocationalSchool offersCourse : Bool) :
    courseDevelopment university vocationalSchool offersCourse = true ↔ (university = true ∨ vocationalSchool = true) ∧ offersCourse = true := by
  cases university <;> cases vocationalSchool <;> cases offersCourse <;> decide

example : courseDevelopment false true true = true := by decide
example : courseDevelopment true false false = false := by decide
```

</details>

> 第五十三条　反恐怖主义工作领导机构、有关部门的工作人员在反恐怖主义工作中滥用职权、玩忽职守、徇私舞弊或者有违反规定泄露国家秘密、商业秘密和个人隐私等行为，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由任免机关或者监察机关依法给予处分。

[第 53 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L508)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。有关人员有本条所列行为且尚不构成犯罪的，由任免机关或监察机关依法处分 -/
def administrativeDiscipline (listedMisconduct constitutesCrime appointmentAuthority supervisoryAuthority : Bool) : Bool :=
  listedMisconduct && !constitutesCrime && (appointmentAuthority || supervisoryAuthority)

theorem administrativeDisciplineCriterion (listedMisconduct constitutesCrime appointmentAuthority supervisoryAuthority : Bool) :
    administrativeDiscipline listedMisconduct constitutesCrime appointmentAuthority supervisoryAuthority = true ↔ listedMisconduct = true ∧ constitutesCrime = false ∧ (appointmentAuthority = true ∨ supervisoryAuthority = true) := by
  cases listedMisconduct <;> cases constitutesCrime <;> cases appointmentAuthority <;> cases supervisoryAuthority <;> decide

example : administrativeDiscipline true false false true = true := by decide
example : administrativeDiscipline true true true false = false := by decide
```

</details>

### [上海市实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006)

索引公布日 2005-12-29。

> 第九条　依照本办法第八条规定以普通话为基本用语的，遇有下列情形，可以使用方言：
> （一）国家机关工作人员执行公务和出版、教学、研究中确需使用方言的，以及戏曲、影视等艺术形式需要使用方言的；
> （二）广播电台、电视台的播音、主持，经市广播电视行政管理部门批准使用方言的。

[第 9 条 · 适用第八条时的电台、电视台播音和主持 · 查看 Lean 形式化](上海市实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用第八条时的电台、电视台播音和主持。电台、电视台播音或主持使用方言须经市广播电视行政管理部门批准。 -/
def broadcastDialectException (usesMandarinByDefault isBroadcastOrHosting cityAuthorityApproved : Bool) : Bool :=
  usesMandarinByDefault && isBroadcastOrHosting && cityAuthorityApproved

theorem broadcastDialectException_of_approval :
    broadcastDialectException true true true = true := rfl

example : broadcastDialectException true true true = true := rfl
example : broadcastDialectException true true false = false := rfl
```

</details>

> 第十二条　繁体字、异体字的保留或者使用，应当符合《中华人民共和国国家通用语言文字法》的有关规定。
> 题词和招牌中的手书字，提倡使用规范汉字。
> 法人和其他组织的名称牌中含有手书繁体字、异体字的，应当在适当的位置配放规范汉字书写的名称牌。

[第 12 条 · 法人和其他组织的名称牌 · 查看 Lean 形式化](上海市实施《中华人民共和国国家通用语言文字法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法人和其他组织的名称牌。法人或者其他组织的名称牌含手书繁体字或异体字的，应在适当位置配放规范汉字书写的名称牌。 -/
def standardNameplateRequired (isOrganizationNameplate hasHandwrittenTraditional hasHandwrittenVariant : Bool) : Bool :=
  isOrganizationNameplate && (hasHandwrittenTraditional || hasHandwrittenVariant)

theorem standardNameplateRequired_of_either_form (traditional variant : Bool)
    (h : traditional || variant = true) :
    standardNameplateRequired true traditional variant = true := by
  simpa [standardNameplateRequired] using h

example : standardNameplateRequired true false true = true := rfl
example : standardNameplateRequired true false false = false := rfl
example : standardNameplateRequired false true false = false := rfl
```

</details>

### [上海市实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec)

索引公布日 2010-11-11。

> 第十五条　各级人民政府应当重视发挥归侨、侨眷、华侨以及其他境外学有所长人员的人才资源优势，鼓励他们在本市创业发展，或者以其他方式为本市经济社会发展服务。
> 归侨在本市工作一年以上并从事专业工作的，可以参加本专业职称资格评定，其在境外的本专业工作年限和成果，可以作为本专业职称资格评定的依据。
> 对在本市工作的华侨以及其他境外学有所长的人员，有关部门应当在创业扶持、配偶就业、子女就读等方面提供便利。

[第 15 条 · 第二款参加本专业职称资格评定的条件 · 查看 Lean 形式化](上海市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款参加本专业职称资格评定的条件。归侨在本市工作满一年且从事专业工作，可以参加本专业职称资格评定。以完整工作月数表示该年限。 -/
def professionalTitleEligible (returnedOverseasChinese : Bool)
    (monthsWorkedInShanghai : Nat) (professionalWork : Bool) : Bool :=
  returnedOverseasChinese && decide (12 ≤ monthsWorkedInShanghai) && professionalWork

theorem eligible_for_professional_title (months : Nat) (yearWorked : 12 ≤ months) :
    professionalTitleEligible true months true = true := by
  simp [professionalTitleEligible, yearWorked]

example : professionalTitleEligible true 12 true = true := by decide
example : professionalTitleEligible true 11 true = false := by decide
example : professionalTitleEligible true 12 false = false := by decide
```

</details>

> 第二十九条　归侨、侨眷全家出境定居，需要保留原承租的公有居住房屋，而且按照本市有关规定允许继续保持租赁关系的，房屋管理部门应当为其办理相应的手续。

[第 29 条 · 保留原承租公有居住房屋的手续 · 查看 Lean 形式化](上海市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保留原承租公有居住房屋的手续。归侨、侨眷全家出境定居，且有保留原承租公有居住房屋的需要并符合本市继续保持租赁关系的规定时，房屋管理部门应办理手续。 -/
def mustProcessPublicHousingRetention (coveredHousehold wholeHouseholdSettlesAbroad
    needsToRetainOriginalPublicRental continuedTenancyPermitted : Bool) : Bool :=
  coveredHousehold && wholeHouseholdSettlesAbroad &&
    needsToRetainOriginalPublicRental && continuedTenancyPermitted

theorem no_processing_without_continued_tenancy (covered settles needs : Bool) :
    mustProcessPublicHousingRetention covered settles needs false = false := by
  simp [mustProcessPublicHousingRetention]

example : mustProcessPublicHousingRetention true true true true = true := by decide
example : mustProcessPublicHousingRetention true true true false = false := by decide
example : mustProcessPublicHousingRetention true false true true = false := by decide
```

</details>

### [上海市实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb)

索引公布日 1997-11-03。

> 第十一条　高等师范学校应当加强对学生的思想教育和职业道德教育，培养合格人才，充实教师队伍。本市对高等师范学校的毕业生实行任教服务期制度。
> 本市鼓励非师范高等学校的毕业生到中小学校任教。非师范高等学校毕业生到中小学校任教连续工作满五年的，由市和区县教育行政部门参照高等师范学校毕业生在校期间专业奖学金标准，发给一次性奖励金。

[第 11 条 · 非师范高校毕业生到中小学校任教的一次性奖励 · 查看 Lean 形式化](上海市实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非师范高校毕业生到中小学校任教的一次性奖励。非师范高校毕业生在中小学校连续任教满五年，由市和区县教育行政部门按规定发给一次性奖励金。 -/
def teachingReward (nonNormalGraduate primaryOrSecondary : Bool)
    (continuousYears : Nat) : Prop :=
  nonNormalGraduate = true ∧ primaryOrSecondary = true ∧ 5 ≤ continuousYears

theorem reward_of_five_continuous_years (years : Nat) (h : 5 ≤ years) :
    teachingReward true true years :=
  ⟨rfl, rfl, h⟩

example : teachingReward true true 5 := by unfold teachingReward; decide
example : ¬ teachingReward true true 4 := by unfold teachingReward; decide
example : ¬ teachingReward true false 8 := by unfold teachingReward; decide
```

</details>

> 第十二条　各级人民政府和有关行政部门应当对优秀教师给予表彰和奖励。对发展教育事业作出重大贡献的教师，由市人民政府授予"上海市教育功臣"的称号。
> 对从事教育工作满三十年（女教师满二十五年）的教师，在其退休时，由市教育行政部门授予终身从事教育荣誉证书。
> 各级人民政府应当支持和鼓励社会组织或者个人向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。

[第 12 条 · 退休时授予终身从事教育荣誉证书 · 查看 Lean 形式化](上海市实施《中华人民共和国教师法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退休时授予终身从事教育荣誉证书。教师退休时，教育工作满三十年，或者作为女教师教育工作满二十五年，由市教育行政部门授予证书。 -/
def lifetimeEducationCertificate (retiring woman : Bool)
    (educationYears : Nat) : Prop :=
  retiring = true ∧ (30 ≤ educationYears ∨ (woman = true ∧ 25 ≤ educationYears))

theorem certificate_at_retirement_for_woman (years : Nat) (h : 25 ≤ years) :
    lifetimeEducationCertificate true true years :=
  ⟨rfl, Or.inr ⟨rfl, h⟩⟩

example : lifetimeEducationCertificate true true 25 := by
  unfold lifetimeEducationCertificate
  decide

example : ¬ lifetimeEducationCertificate true false 29 := by
  unfold lifetimeEducationCertificate
  decide

example : ¬ lifetimeEducationCertificate false true 30 := by
  unfold lifetimeEducationCertificate
  decide
```

</details>

### [上海市实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742)

索引公布日 2020-05-14，施行日 2020-05-15。

> 第一条　根据《中华人民共和国村民委员会组织法》，结合本市实际，制定本办法。

[第 1 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。依据村民委员会组织法并结合本市实际制定办法 -/
def villageLegislativeBasis (groundedInOrganicLaw considersLocalConditions : Bool) : Bool :=
  groundedInOrganicLaw && considersLocalConditions

theorem villageLegislativeBasisCriterion (groundedInOrganicLaw considersLocalConditions : Bool) :
    villageLegislativeBasis groundedInOrganicLaw considersLocalConditions = true ↔ groundedInOrganicLaw = true ∧ considersLocalConditions = true := by
  cases groundedInOrganicLaw <;> cases considersLocalConditions <;> decide

example : villageLegislativeBasis true true = true := by decide
example : villageLegislativeBasis false true = false := by decide
```

</details>

> 第三条　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；依照宪法和法律，支持和保障村民开展自治活动、直接行使民主权利。

[第 3 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。农村党的基层组织依法支持村民自治及直接行使民主权利 -/
def localAutonomySupport (supportsAutonomy supportsDirectRights : Bool) : Bool :=
  supportsAutonomy && supportsDirectRights

theorem localAutonomySupportCriterion (supportsAutonomy supportsDirectRights : Bool) :
    localAutonomySupport supportsAutonomy supportsDirectRights = true ↔ supportsAutonomy = true ∧ supportsDirectRights = true := by
  cases supportsAutonomy <;> cases supportsDirectRights <;> decide

example : localAutonomySupport true true = true := by decide
example : localAutonomySupport true false = false := by decide
```

</details>

> 第十二条　村民小组组长主持召开村民小组会议，执行村民小组会议的决定，办理本组相关事项，向村民委员会反映本组村民的意见、要求和提出建议，向本组村民传达村民委员会的有关决定，协助村民委员会办理本村的公共事务和公益事业，完成村民委员会布置的任务。

[第 12 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。小组组长主持会议并执行会议决定 -/
def groupMeetingDuties (chairsMeetings executesDecisions : Bool) : Bool :=
  chairsMeetings && executesDecisions

theorem groupMeetingDutiesCriterion (chairsMeetings executesDecisions : Bool) :
    groupMeetingDuties chairsMeetings executesDecisions = true ↔ chairsMeetings = true ∧ executesDecisions = true := by
  cases chairsMeetings <;> cases executesDecisions <;> decide

example : groupMeetingDuties true true = true := by decide
example : groupMeetingDuties false true = false := by decide
```

</details>

> 第二十条　制定和修改村民自治章程、村规民约，应当广泛征求村民的意见，经村民会议讨论通过后报乡、镇人民政府备案。
> 村民自治章程一般包括制定章程的目的和依据，村民会议和村民代表会议的会议制度，村民委员会的成员分工、工作制度和下设工作机构，村民小组的划分，村民的权利和义务，村干部和村民的行为规范等内容。
> 村规民约一般针对村民福利、房屋管理、租赁管理、环境卫生、社会治安、精神文明建设、奖惩措施等事项逐一约定。

[第 20 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。制定修改自治章程或村规民约时广泛征求意见，由村民会议讨论通过后向乡镇政府备案 -/
def villageRulesProcedure (broadConsultation meetingApproval filedAfterApproval : Bool) : Bool :=
  broadConsultation && meetingApproval && filedAfterApproval

theorem villageRulesProcedureCriterion (broadConsultation meetingApproval filedAfterApproval : Bool) :
    villageRulesProcedure broadConsultation meetingApproval filedAfterApproval = true ↔ broadConsultation = true ∧ meetingApproval = true ∧ filedAfterApproval = true := by
  cases broadConsultation <;> cases meetingApproval <;> cases filedAfterApproval <;> decide

example : villageRulesProcedure true true true = true := by decide
example : villageRulesProcedure true true false = false := by decide
```

</details>

> 第三十六条　村民委员会纳入乡、镇网格化综合管理体系，加强与乡、镇网格化管理的协同联动，协助乡、镇人民政府对影响农村秩序和妨碍公共管理、公共安全的违法行为实施综合治理。

[第 36 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。村民委员会纳入乡镇网格化综合管理体系并加强协同联动 -/
def gridCoordination (includedInTownshipGrid coordinatesWithTownship : Bool) : Bool :=
  includedInTownshipGrid && coordinatesWithTownship

theorem gridCoordinationCriterion (includedInTownshipGrid coordinatesWithTownship : Bool) :
    gridCoordination includedInTownshipGrid coordinatesWithTownship = true ↔ includedInTownshipGrid = true ∧ coordinatesWithTownship = true := by
  cases includedInTownshipGrid <;> cases coordinatesWithTownship <;> decide

example : gridCoordination true true = true := by decide
example : gridCoordination true false = false := by decide
```

</details>

> 第四十五条　本办法有关乡、镇人民政府职责的规定，适用于辖区内设村的街道办事处。

[第 45 条 · 条文所列条件 · 查看 Lean 形式化](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列条件。乡镇职责规定扩及辖区内设村的街道办事处 -/
def subdistrictDutyExtension (subdistrictOffice hasVillage : Bool) : Bool :=
  subdistrictOffice && hasVillage

theorem subdistrictDutyExtensionCriterion (subdistrictOffice hasVillage : Bool) :
    subdistrictDutyExtension subdistrictOffice hasVillage = true ↔ subdistrictOffice = true ∧ hasVillage = true := by
  cases subdistrictOffice <;> cases hasVillage <;> decide

example : subdistrictDutyExtension true true = true := by decide
example : subdistrictDutyExtension true false = false := by decide
```

</details>

### [上海市实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e)

索引公布日 2021-11-25，施行日 2021-12-01。

> 第三十九条　实行政府定价或者政府指导价管理的游览参观点，对持有效证件的残疾人免费开放。
> 实行市场调节价的游览参观点，可以参照前款规定执行。

[第 39 条 · 政府定价或政府指导价游览参观点的免费开放义务 · 查看 Lean 形式化](上海市实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府定价或政府指导价游览参观点的免费开放义务。游览参观点适用政府定价或政府指导价且来访者是持有效证件的残疾人时，必须免费开放。市场调节价参观点可以参照执行。 -/
inductive ScenicSitePricing where
  | governmentFixed
  | governmentGuided
  | marketAdjusted
  deriving DecidableEq

def mandatoryFreeAdmission (pricing : ScenicSitePricing)
    (visitorHasDisability holdsValidCredential : Bool) : Bool :=
  ((pricing == .governmentFixed) || (pricing == .governmentGuided)) &&
    visitorHasDisability && holdsValidCredential

theorem mandatoryFreeAdmissionRequiresEligibleVisitor
    (pricing : ScenicSitePricing) (visitorHasDisability holdsValidCredential : Bool)
    (h : mandatoryFreeAdmission pricing visitorHasDisability holdsValidCredential = true) :
    visitorHasDisability = true ∧ holdsValidCredential = true := by
  cases pricing <;> cases visitorHasDisability <;> cases holdsValidCredential <;>
    simp_all [mandatoryFreeAdmission]

example : mandatoryFreeAdmission .governmentFixed true true = true := by decide
example : mandatoryFreeAdmission .governmentGuided true false = false := by decide
example : mandatoryFreeAdmission .marketAdjusted true true = false := by decide
```

</details>

> 第五十五条　盲人可以携带导盲犬出入公共场所或者乘坐公共交通工具。
> 盲人携带导盲犬出入公共场所或者乘坐公共交通工具，应当为导盲犬佩带导盲鞍、携带导盲犬使用证件，并遵守国家和本市的其他有关规定。

[第 55 条 · 盲人携导盲犬出入公共场所或乘坐公共交通工具时的随行要求 · 查看 Lean 形式化](上海市实施《中华人民共和国残疾人保障法》办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盲人携导盲犬出入公共场所或乘坐公共交通工具时的随行要求。在条文规定的两个场景中，须为导盲犬佩带导盲鞍、携带导盲犬使用证件并遵守国家和本市其他有关规定。 -/
def meetsGuideDogTravelRequirements
    (harnessWorn carriesUsageCredential observesOtherApplicableRules : Bool) : Bool :=
  harnessWorn && carriesUsageCredential && observesOtherApplicableRules

theorem guideDogComplianceRequiresHarnessAndCredential
    (harnessWorn carriesUsageCredential observesOtherApplicableRules : Bool)
    (h : meetsGuideDogTravelRequirements harnessWorn carriesUsageCredential
      observesOtherApplicableRules = true) :
    harnessWorn = true ∧ carriesUsageCredential = true := by
  cases harnessWorn <;> cases carriesUsageCredential <;>
    simp_all [meetsGuideDogTravelRequirements]

example : meetsGuideDogTravelRequirements true true true = true := by decide
example : meetsGuideDogTravelRequirements true false true = false := by decide
example : meetsGuideDogTravelRequirements true true false = false := by decide
```

</details>

> 第五十九条　残疾军人除享受国家给予的特别保障外，同时享受社会残疾人的相关待遇。

[第 59 条 · 全文 · 查看 Lean 形式化](上海市实施《中华人民共和国残疾人保障法》办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。残疾军人同时享受国家特别保障及社会残疾待遇。 -/
def disabledVeteranBenefits59 (disabledServiceMember specialNationalProtection generalDisabilityBenefit : Bool) : Bool := disabledServiceMember && specialNationalProtection && generalDisabilityBenefit
theorem disabledVeteranBenefits59Positive : disabledVeteranBenefits59 true true true = true := rfl
example : disabledVeteranBenefits59 true true true = true := rfl
example : disabledVeteranBenefits59 true true false = false := rfl
```

</details>

### [上海市实施《中华人民共和国突发事件应对法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686)

索引公布日 2018-05-24，施行日 2018-06-01。

> 第三十六条　重大和特别重大突发事件发生后，需要立即动用财政预备经费的，市和区财政部门应当按照规定安排落实；紧急情况下，可以简化相关资金的审批和划拨程序。

[第 36 条 · 财政预备经费的安排与资金程序简化 · 查看 Lean 形式化](上海市实施《中华人民共和国突发事件应对法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预备经费的安排与资金程序简化。重大或特别重大突发事件发生后，如需立即动用财政预备经费，市和区财政部门应按规定安排落实，紧急时可简化审批和划拨程序。 -/
inductive ReserveEventLevel where
  | major
  | especiallyMajor
  | other

def mustArrangeReserve (level : ReserveEventLevel)
    (eventOccurred immediateUseRequired : Bool) : Bool :=
  match level with
  | .major | .especiallyMajor => eventOccurred && immediateUseRequired
  | .other => false

def maySimplifyReserveProcedure (level : ReserveEventLevel)
    (eventOccurred immediateUseRequired urgent : Bool) : Bool :=
  mustArrangeReserve level eventOccurred immediateUseRequired && urgent

theorem urgentReserveArrangementAllowsSimplifiedProcedure
    (level : ReserveEventLevel) (eventOccurred immediateUseRequired : Bool)
    (h : mustArrangeReserve level eventOccurred immediateUseRequired = true) :
    maySimplifyReserveProcedure level eventOccurred immediateUseRequired true = true := by
  simp [maySimplifyReserveProcedure, h]

example : mustArrangeReserve .especiallyMajor true true = true := by decide
example : mustArrangeReserve .other true true = false := by decide
example : maySimplifyReserveProcedure .major true true true = true := by decide
example : maySimplifyReserveProcedure .major true true false = false := by decide
example : maySimplifyReserveProcedure .major true false true = false := by decide
```

</details>

### [上海市实施《中华人民共和国防震减灾法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710)

索引公布日 2018-12-20，施行日 2019-01-01。

> 第一条　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的与依据 · 查看 Lean 形式化](上海市实施《中华人民共和国防震减灾法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与依据。本办法以防震减灾法和有关法律、行政法规为依据，结合本市实际制定。 -/
inductive EarthquakeBasis where
  | nationalEarthquakeLaw
  | localCircumstances

def isNamedEarthquakeBasis : EarthquakeBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem EarthquakeNamed : isNamedEarthquakeBasis .nationalEarthquakeLaw = true := by decide

example : isNamedEarthquakeBasis .nationalEarthquakeLaw = true := by decide
example : isNamedEarthquakeBasis .localCircumstances = false := by decide
```

</details>

> 第十五条　本市新建、扩建、改建下列可能发生严重次生灾害的建设工程和对社会有重大价值或者重大影响的建设工程，应当进行地震安全性评价：
> （一）沿海堤防；
> （二）大型贮油、贮气工程；
> （三）贮存易燃易爆或者剧毒、强腐蚀性物质的工程；
> （四）三级以上病原微生物实验室；
> （五）越江隧道、特大桥梁和轨道交通工程；
> （六）机场的航站楼、航管楼，特大型铁路客运站、一级汽车客运站的候车楼；
> （七）水源地水库工程；
> （八）火力发电厂、超高压以上变电站和区域电力调度中心工程；
> （九）市级广播中心、电视中心和电视调频广播发射台的主体建筑，通信枢纽建筑；
> （十）法律、法规、规章和市人民政府规定的其他建设工程。
> 超限高层建设工程需要进行地震安全性评价的，由市地震工作管理部门会同市建设、发展改革等部门制定具体办法，报市人民政府批准后组织实施。

[第 15 条 · 公共工程地震安全性评价 · 查看 Lean 形式化](上海市实施《中华人民共和国防震减灾法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共工程地震安全性评价。新建、扩建、改建的越江隧道、特大桥梁或轨道交通工程应进行地震安全性评价。 -/
def publicTransportAssessment (regulatedConstruction listedTransportProject : Bool) : Bool :=
  regulatedConstruction && listedTransportProject

theorem publicTransportAssessmentApplies : publicTransportAssessment true true = true := by decide

example : publicTransportAssessment true true = true := by decide
example : publicTransportAssessment false true = false := by decide
```

</details>

> 第二十六条　本市下列单位应当制定地震应急预案，并按照分级管理的原则，报市或者区地震工作管理部门或者机构备案：
> （一）通信、供水、供电、排水、供气等城市基础设施的经营管理单位；
> （二）铁路、机场、港口、轨道交通等交通运输经营管理单位；
> （三）学校、托幼机构、医院、大型文体活动场馆、大型商场等人员密集场所的管理单位；
> （四）石油化工、易燃易爆、有毒有害、强腐蚀性、放射性、核设施、三级以上病原微生物实验室等可能发生严重次生灾害的工程项目或者设施的管理单位；
> （五）金融、广播电视、重要综合信息存储中心等单位；
> （六）档案馆、博物馆、市级以上重点文物保护单位；
> （七）因地震灾害可能产生严重后果或者影响的其他单位。

[第 26 条 · 应急预案制定及备案 · 查看 Lean 形式化](上海市实施《中华人民共和国防震减灾法》办法.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案制定及备案。城市基础设施和交通运输经营管理单位应制定地震应急预案，并按分级管理报送备案。 -/
def infrastructurePlanFiled (cityUtilityOperator transportOperator : Bool) : Bool :=
  cityUtilityOperator || transportOperator

theorem infrastructurePlanFiledApplies : infrastructurePlanFiled false true = true := by decide

example : infrastructurePlanFiled false true = true := by decide
example : infrastructurePlanFiled false false = false := by decide
```

</details>

> 第二十七条　市和区地震工作管理部门或者机构应当按照分级管理的原则，指导有关部门和单位制定地震应急预案，并对其报送备案的地震应急预案进行审查。

[第 27 条 · 应急预案审查 · 查看 Lean 形式化](上海市实施《中华人民共和国防震减灾法》办法.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案审查。对应层级地震工作管理部门或机构审查报送备案的预案。 -/
def earthquakePlanReview (responsibleTier submittedForFiling : Bool) : Bool :=
  responsibleTier && submittedForFiling

theorem earthquakePlanReviewApplies : earthquakePlanReview true true = true := by decide

example : earthquakePlanReview true true = true := by decide
example : earthquakePlanReview true false = false := by decide
```

</details>

> 第三十三条　对违反本办法规定，有危害地震观测环境、未依法进行地震安全性评价等行为的，依照《中华人民共和国防震减灾法》和有关法律、法规的规定予以处理。

[第 33 条 · 违法行为处理依据 · 查看 Lean 形式化](上海市实施《中华人民共和国防震减灾法》办法.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为处理依据。违反本办法危害地震观测环境或未依法进行地震安全性评价的，转接相关法律法规处理。 -/
def referEarthquakeViolation (violatesMeasure harmsObservation omittedLegalAssessment : Bool) : Bool :=
  violatesMeasure && (harmsObservation || omittedLegalAssessment)

theorem referEarthquakeViolationApplies : referEarthquakeViolation true false true = true := by decide

example : referEarthquakeViolation true false true = true := by decide
example : referEarthquakeViolation false false true = false := by decide
```

</details>

> 第三十六条　本办法自2010年1月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](上海市实施《中华人民共和国防震减灾法》办法.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文明定自2010年1月1日起施行，以八位年月日排序比较有效日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def earthquakeStartReached (validCalendarDateKey : Nat) : Bool :=
  20100101 ≤ validCalendarDateKey

theorem earthquakeStartsOnJanuaryFirst : earthquakeStartReached 20100101 = true := by decide

example : earthquakeStartReached 20100101 = true := by decide
example : earthquakeStartReached 20091231 = false := by decide
```

</details>

### [上海市实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272)

索引公布日 2018-07-27，施行日 2018-07-27。

> 第八条　由市和区及乡、镇人民代表大会主席团组织的宣誓仪式，一般在代表大会全体会议上进行，也可以由主席团决定另行组织。
> 主席团可以视不同情况决定进行单独宣誓或者集体宣誓。集体宣誓可以分批进行。集体宣誓的，由主席团指定一人领誓。

[第 8 条 · 由市、区及乡镇人民代表大会主席团组织的宪法宣誓仪式 · 查看 Lean 形式化](上海市实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 由市、区及乡镇人民代表大会主席团组织的宪法宣誓仪式。仪式一般在代表大会全体会议上进行，主席团也可以决定另行组织。集体宣誓可以分批进行，由主席团指定一人领誓。 -/
def PresidiumOathCompliant (atPlenary separatelyAuthorized collective batched : Bool)
    (leadersDesignatedByPresidium : Nat) : Prop :=
  (atPlenary = true ∨ separatelyAuthorized = true) ∧
  (batched = true → collective = true) ∧
  (collective = true → leadersDesignatedByPresidium = 1)

theorem separateBatchedOathRequiresOnePresidiumLeader (leaders : Nat)
    (compliant : PresidiumOathCompliant false true true true leaders) :
    leaders = 1 :=
  compliant.2.2 rfl

example : PresidiumOathCompliant false true true true 1 := by
  unfold PresidiumOathCompliant
  decide

example : ¬ PresidiumOathCompliant false true true true 2 := by
  unfold PresidiumOathCompliant
  decide

example : ¬ PresidiumOathCompliant true false false true 0 := by
  unfold PresidiumOathCompliant
  decide

example : ¬ PresidiumOathCompliant false false true true 1 := by
  unfold PresidiumOathCompliant
  decide
```

</details>

### [上海市少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59)

索引公布日 2025-11-26，施行日 2025-11-27。

> 第二十一条　清真食品单位的领导成员和职工中，应当保持适当比例的有清真饮食习惯的少数民族公民。清真单位的职工应当自觉尊重少数民族的饮食习惯。
> 清真食品单位实行承包或者租赁时的承包人或者租赁者、个体清真食品经营者，一般应当是具有清真饮食习惯的少数民族公民。不具备上述条件的，其承包人、租赁者、经营者，必须事先接受清真食品行业培训，并取得合格证书。

[第 21 条 · 第二款规定的人员培训要求 · 查看 Lean 形式化](上海市少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的人员培训要求。清真食品单位的承包人、租赁者和个体清真食品经营者不同时具备少数民族公民身份和清真饮食习惯时，必须事先接受行业培训并取得合格证书 -/
inductive HalalOperatorRole where
  | contractor
  | lessee
  | individualOperator

def halalTrainingAndCertificateRequired (_role : HalalOperatorRole)
    (isMinorityCitizen hasHalalDietaryCustom : Bool) : Bool :=
  !(isMinorityCitizen && hasHalalDietaryCustom)

theorem halalTrainingRequiredForMissingQualification (role : HalalOperatorRole)
    (isMinorityCitizen hasHalalDietaryCustom : Bool) :
    halalTrainingAndCertificateRequired role isMinorityCitizen hasHalalDietaryCustom = true ↔
      isMinorityCitizen = false ∨ hasHalalDietaryCustom = false := by
  cases role <;> cases isMinorityCitizen <;> cases hasHalalDietaryCustom <;> decide

example : halalTrainingAndCertificateRequired .contractor true false = true := by decide
example : halalTrainingAndCertificateRequired .lessee true true = false := by decide
```

</details>

> 第二十二条　拆迁清真食品供应点，应当坚持同等条件“拆一还一”、就近安置的原则。因市政建设需要而拆迁的，应当事先征求市或者区民族事务行政主管部门的意见，统筹安排；因非市政建设需要而拆迁的，应当征得市或者区民族事务行政主管部门的同意。在拆迁过渡期间应当设立临时清真食品供应点，并给予必要的经济补偿。

[第 22 条 · 清真食品供应点拆迁的主管部门程序 · 查看 Lean 形式化](上海市少数民族权益保障条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清真食品供应点拆迁的主管部门程序。因市政建设需要拆迁的，事先征求市或区民族事务行政主管部门的意见；因非市政建设需要拆迁的，征得市或区民族事务行政主管部门同意 -/
def halalRelocationAuthorityProcedureMet
    (municipalConstruction priorConsultation authorityConsent : Bool) : Bool :=
  if municipalConstruction then priorConsultation else authorityConsent

theorem halalRelocationProcedureByPurpose
    (municipalConstruction priorConsultation authorityConsent : Bool) :
    halalRelocationAuthorityProcedureMet municipalConstruction priorConsultation authorityConsent = true ↔
      (municipalConstruction = true ∧ priorConsultation = true) ∨
      (municipalConstruction = false ∧ authorityConsent = true) := by
  cases municipalConstruction <;> cases priorConsultation <;> cases authorityConsent <;> decide

example : halalRelocationAuthorityProcedureMet true true false = true := by decide
example : halalRelocationAuthorityProcedureMet false true false = false := by decide
example : halalRelocationAuthorityProcedureMet false false true = true := by decide
```

</details>

### [上海市居民委员会工作条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b)

索引公布日 2020-05-14，施行日 2020-05-15。

> 第十八条　街道办事处、乡镇人民政府应当建立健全居民委员会工作评价机制，提高居民评价的权重，以居民知晓度、参与度、满意度为重点，评价居民委员会及其成员的工作。
> 居民委员会及其成员应当接受居民会议对其履职情况的民主评议，听取居民意见，每年不得少于一次。

[第 18 条 · 居民委员会及其成员接受居民会议民主评议的年度频次 · 查看 Lean 形式化](上海市居民委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会及其成员接受居民会议民主评议的年度频次。年度内民主评议至少一次。 -/
def annualReviewMinimumMet (reviewCount : Nat) : Prop :=
  1 ≤ reviewCount

theorem annualReviewMinimumMetBySuccessor (earlierCount : Nat) :
    annualReviewMinimumMet (earlierCount + 1) := by
  unfold annualReviewMinimumMet
  exact Nat.succ_le_succ (Nat.zero_le earlierCount)

example : annualReviewMinimumMet 1 := by
  unfold annualReviewMinimumMet
  decide

example : ¬ annualReviewMinimumMet 0 := by
  unfold annualReviewMinimumMet
  decide
```

</details>

> 第三十条　居民委员会应当通过多种形式收集居民的意见和建议，对居民反映的问题及时协调处理；无法协调处理的，应当及时向街道办事处、乡镇人民政府或者相关政府职能部门报告。

[第 30 条 · 居民委员会对居民反映问题的协调处理与报告 · 查看 Lean 形式化](上海市居民委员会工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会对居民反映问题的协调处理与报告。问题无法协调处理时，及时向街道办事处、乡镇人民政府或者相关政府职能部门报告。 -/
def residentIssueReportingMet
    (raisedByResidents canResolve timelyReportToSpecifiedAuthority : Bool) : Bool :=
  !raisedByResidents || canResolve || timelyReportToSpecifiedAuthority

theorem unresolvedIssueNeedsTimelyReport (timelyReport : Bool) :
    residentIssueReportingMet true false timelyReport = timelyReport := by
  rfl

example : residentIssueReportingMet true false true = true := by decide
example : residentIssueReportingMet true false false = false := by decide
```

</details>

### [上海市工会条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f)

索引公布日 2022-05-24，施行日 2022-06-01。

> 第十三条　基层工会所在的用人单位终止或者被撤销，该工会组织相应撤销，并报上一级工会备案。

[第 13 条 · 全文 · 查看 Lean 形式化](上海市工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。基层工会用人单位终止或撤销时工会相应撤销并报上一级备案。 -/
def grassrootsUnionDissolution13 (grassrootsUnion employerTerminated employerRevoked higherUnionFiling : Bool) : Bool := grassrootsUnion && (employerTerminated || employerRevoked) && higherUnionFiling
theorem grassrootsUnionDissolution13Positive : grassrootsUnionDissolution13 true false true true = true := rfl
example : grassrootsUnionDissolution13 true false true true = true := rfl
example : grassrootsUnionDissolution13 true false true false = false := rfl
```

</details>

### [上海市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143)

索引公布日 2022-09-22，施行日 2022-12-01。

> 第一条　为了践行"人民城市人民建，人民城市为人民"重要理念，加强市容和环境卫生管理，保障城市整洁、有序、温馨、安全、美观，实现高效能治理，创造高品质生活，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等有关法律、行政法规规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的与依据 · 查看 Lean 形式化](上海市市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与依据。条例依据固体废物污染环境防治法、城市市容和环境卫生管理条例等法律、行政法规。 -/
inductive SanitationBasis where
  | solidWasteLaw | nationalAppearanceRegulation
  | localCircumstances

def isNamedSanitationBasis : SanitationBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem SanitationNamed : isNamedSanitationBasis .solidWasteLaw = true := by decide

example : isNamedSanitationBasis .solidWasteLaw = true := by decide
example : isNamedSanitationBasis .localCircumstances = false := by decide
```

</details>

> 第九条　本市推动市容环境卫生管理数字化转型，依托"一网通办""一网统管"平台，与公安、住房城乡建设管理、交通、水务、房屋管理、城管执法等部门共享市容环境卫生领域相关行政许可、行政处罚等信息，利用智能技术和网格化管理等方式，实现集感知、分析、处置、执法、服务为一体的智慧管理。

[第 9 条 · 数字化管理信息共享 · 查看 Lean 形式化](上海市市容环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化管理信息共享。市容环境卫生领域行政许可、行政处罚信息纳入跨部门共享。 -/
def sanitationInformationShared (inSanitationField administrativeLicense administrativePenalty : Bool) : Bool :=
  inSanitationField && (administrativeLicense || administrativePenalty)

theorem sanitationInformationSharedApplies : sanitationInformationShared true false true = true := by decide

example : sanitationInformationShared true false true = true := by decide
example : sanitationInformationShared false false true = false := by decide
```

</details>

> 第十六条　本市通过提高城乡容貌标准，规范影响城乡容貌的行为，完善建（构）筑物外立面、景观照明、户外设施管理，塑造城乡特色风貌，优化公共空间品质，打造美好人居环境。

[第 16 条 · 城乡容貌管理对象 · 查看 Lean 形式化](上海市市容环境卫生管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡容貌管理对象。完善建构筑物外立面、景观照明、户外设施管理。 -/
def appearanceManagementObject (buildingExterior landscapeLighting outdoorFacility : Bool) : Bool :=
  buildingExterior || landscapeLighting || outdoorFacility

theorem appearanceManagementObjectApplies : appearanceManagementObject false true false = true := by decide

example : appearanceManagementObject false true false = true := by decide
example : appearanceManagementObject false false false = false := by decide
```

</details>

> 第三十五条　本市通过制定环境卫生设施专项规划、建设配套环境卫生设施、优化环卫作业服务规范、完善垃圾综合治理，提升环境卫生品质，营造整洁有序的城乡环境。

[第 35 条 · 环境卫生治理措施 · 查看 Lean 形式化](上海市市容环境卫生管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生治理措施。制定专项规划、建设配套设施、优化作业规范及完善垃圾综合治理为规定的提升路径。 -/
def sanitationImprovementMeasure (facilityPlan supportingFacilities serviceStandards wasteGovernance : Bool) : Bool :=
  facilityPlan || supportingFacilities || serviceStandards || wasteGovernance

theorem sanitationImprovementMeasureApplies : sanitationImprovementMeasure false false true false = true := by decide

example : sanitationImprovementMeasure false false true false = true := by decide
example : sanitationImprovementMeasure false false false false = false := by decide
```

</details>

> 第五十三条　传染病等重大公共卫生事件发生后，公园绿地、公共厕所、垃圾收集设施、垃圾堆放场所的经营、管理单位应当按照有关规定开展消毒等工作。

[第 53 条 · 事件后的场所管理责任 · 查看 Lean 形式化](上海市市容环境卫生管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事件后的场所管理责任。重大公共卫生事件发生后，公园绿地、公共厕所、垃圾收集设施、垃圾堆放场所经营管理单位承担条文规定的处置责任。 -/
def listedSiteResponse (majorEvent hasOccurred operatorOfListedSite : Bool) : Bool :=
  majorEvent && hasOccurred && operatorOfListedSite

theorem listedSiteResponseApplies : listedSiteResponse true true true = true := by decide

example : listedSiteResponse true true true = true := by decide
example : listedSiteResponse true false true = false := by decide
```

</details>

### [上海市征兵工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4)

国家库快照版本 4028abcc612777930161285b6f3d1ac4。

> 第八条　征兵工作所需经费，由同级财政列支。
> 各单位自行解决征兵工作以及兵役登记所需经费。

[第 8 条 · 全文 · 查看 Lean 形式化](上海市征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。征兵工作财政经费由同级承担，单位自行承担征兵和兵役登记工作经费。 -/
def recruitmentExpenditure8 (governmentRecruitment sameLevelBudget unitWork recruitment registration ownFunds : Bool) : Bool := (governmentRecruitment && sameLevelBudget) || (unitWork && (recruitment || registration) && ownFunds)
theorem recruitmentExpenditure8Positive : recruitmentExpenditure8 false false true false true true = true := rfl
example : recruitmentExpenditure8 false false true false true true = true := rfl
example : recruitmentExpenditure8 false false true false true false = false := rfl
```

</details>

### [上海市志愿服务条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20)

索引公布日 2019-11-15，施行日 2020-01-01。

> 第十七条　志愿服务组织向社会招募志愿者时，应当将志愿服务活动项目的相关内容予以公布，并告知在志愿服务过程中可能出现的风险。

[第 17 条 · 向社会招募志愿者 · 查看 Lean 形式化](上海市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向社会招募志愿者。向社会招募时，应公布项目相关内容并告知可能出现的风险。 -/
def recruitmentCompliant (publicRecruitment contentsPublished risksDisclosed : Bool) : Bool :=
  !publicRecruitment || (contentsPublished && risksDisclosed)

theorem riskNoticeRequiredAfterPublication (risksDisclosed : Bool) :
    recruitmentCompliant true true risksDisclosed = risksDisclosed := rfl

example : recruitmentCompliant true true true = true := rfl
example : recruitmentCompliant true false true = false := rfl
example : recruitmentCompliant true true false = false := rfl
```

</details>

> 第二十一条　志愿服务组织安排志愿者参与志愿服务活动，应当按照国家有关规定，如实记录和录入志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息，并为有需要的志愿者无偿、如实出具志愿服务记录证明。

[第 21 条 · 志愿服务记录证明 · 查看 Lean 形式化](上海市志愿服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务记录证明。组织安排参加活动，且志愿者需要证明时，应无偿、如实出具证明。 -/
def recordCertificateCompliant
    (participationArranged certificateNeeded issued freeOfCharge truthful : Bool) : Bool :=
  !(participationArranged && certificateNeeded) || (issued && freeOfCharge && truthful)

theorem chargedRecordFailsDuty (truthful : Bool) :
    recordCertificateCompliant true true true false truthful = false := rfl

example : recordCertificateCompliant true true true true true = true := rfl
example : recordCertificateCompliant true true true false true = false := rfl
example : recordCertificateCompliant true true true true false = false := rfl
```

</details>

> 第三十二条　本市建立志愿服务领域信用信息归集机制，有关部门应当将有良好志愿服务记录或者受到表彰、奖励的志愿者和志愿服务组织信息向市公共信用信息服务平台归集，依法给予信用激励。

[第 32 条 · 向市公共信用信息服务平台归集 · 查看 Lean 形式化](上海市志愿服务条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市公共信用信息服务平台归集。有良好志愿服务记录，或者受到表彰、奖励，均触发有关部门归集志愿者或志愿服务组织信息的义务。 -/
def creditCollectionRequired (goodRecord commended rewarded : Bool) : Bool :=
  goodRecord || (commended || rewarded)

theorem recognitionSufficesForCollection (goodRecord rewarded : Bool) :
    creditCollectionRequired goodRecord true rewarded = true := by
  cases goodRecord <;> rfl

example : creditCollectionRequired false false true = true := rfl
example : creditCollectionRequired true false false = true := rfl
example : creditCollectionRequired false false false = false := rfl
```

</details>

### [上海市急救医疗服务条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a)

索引公布日 2020-05-14，施行日 2020-05-15。

> 第十六条　院前急救人员的薪酬待遇，根据其岗位职责、工作负荷、服务质量、服务效果等因素合理确定。

[第 16 条 · 全文 · 查看 Lean 形式化](上海市急救医疗服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。院前急救人员薪酬依岗位职责、负荷、服务质量和效果合理确定。 -/
def prehospitalPayFactors16 (prehospitalStaff roleDuties workload quality outcomes : Bool) : Bool := prehospitalStaff && roleDuties && workload && quality && outcomes
theorem prehospitalPayFactors16Positive : prehospitalPayFactors16 true true true true true = true := rfl
example : prehospitalPayFactors16 true true true true true = true := rfl
example : prehospitalPayFactors16 true true true true false = false := rfl
```

</details>

> 第二十六条　本市建立、健全陆上、水面、空中等门类齐全的立体化院前急救网络，加大政府扶持力度，实现陆上与水面、空中急救一体化。

[第 26 条 · 全文 · 查看 Lean 形式化](上海市急救医疗服务条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建立陆上、水面、空中一体化院前急救网络并由政府扶持。 -/
def integratedEmergencyNetwork26 (cityProgram ground water air integration governmentSupport : Bool) : Bool := cityProgram && ground && water && air && integration && governmentSupport
theorem integratedEmergencyNetwork26Positive : integratedEmergencyNetwork26 true true true true true true = true := rfl
example : integratedEmergencyNetwork26 true true true true true true = true := rfl
example : integratedEmergencyNetwork26 true true false true true true = false := rfl
```

</details>

> 第二十七条　对重大或者特别重大突发事件中的急救医疗，必要时，由应急医疗专家对现场患者情况进行专业判断后，由院前急救机构送往相关的医疗机构进行救治。

[第 27 条 · 机构职责 · 查看 Lean 形式化](上海市急救医疗服务条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构职责。重大或特别重大事件必要时经专家判断后，由院前急救机构转送相关医疗机构。 -/
def majorEmergencyTransfer27 (majorEvent especiallyMajorEvent necessary expertAssessmentCompleted prehospitalAgency : Bool) : Bool := (majorEvent || especiallyMajorEvent) && necessary && expertAssessmentCompleted && prehospitalAgency
theorem majorEmergencyTransfer27Positive : majorEmergencyTransfer27 false true true true true = true := rfl
example : majorEmergencyTransfer27 false true true true true = true := rfl
example : majorEmergencyTransfer27 false true true true false = false := rfl
```

</details>

> 第五十二条　对执行急救任务的救护车，免收道路通行费和停车费。

[第 52 条 · 全文 · 查看 Lean 形式化](上海市急救医疗服务条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。执行急救任务救护车免交道路通行费及停车费。 -/
def ambulanceFeeExemption52 (ambulance onEmergencyTask roadToll parkingFee : Bool) : Bool := ambulance && onEmergencyTask && (roadToll || parkingFee)
theorem ambulanceFeeExemption52Positive : ambulanceFeeExemption52 true true false true = true := rfl
example : ambulanceFeeExemption52 true true false true = true := rfl
example : ambulanceFeeExemption52 true false false true = false := rfl
```

</details>

> 第五十六条　本市建立急救医疗信息系统平台，对全市院前、院内急救资源状况等进行动态监控，实现院前与院内急救资源信息即时共享。

[第 56 条 · 全文 · 查看 Lean 形式化](上海市急救医疗服务条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市信息平台动态掌握院前院内资源并即时共享。 -/
def emergencyInformationSharing56 (municipalPlatform tracksPrehospital tracksInHospital immediateSharing : Bool) : Bool := municipalPlatform && tracksPrehospital && tracksInHospital && immediateSharing
theorem emergencyInformationSharing56Positive : emergencyInformationSharing56 true true true true = true := rfl
example : emergencyInformationSharing56 true true true true = true := rfl
example : emergencyInformationSharing56 true true true false = false := rfl
```

</details>

### [上海市慈善条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605)

索引公布日 2021-09-28，施行日 2021-11-01。

> 第四十三条　本市将慈善工作纳入群众性精神文明创建活动，提升市民文明素养和城市文明程度。

[第 43 条 · 全文 · 查看 Lean 形式化](上海市慈善条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市群众性精神文明创建活动纳入慈善工作。 -/
def charityInCivicProgram43 (municipalProgram charitableWork massCivicCreation : Bool) : Bool := municipalProgram && charitableWork && massCivicCreation
theorem charityInCivicProgram43Positive : charityInCivicProgram43 true true true = true := rfl
example : charityInCivicProgram43 true true true = true := rfl
example : charityInCivicProgram43 true true false = false := rfl
```

</details>

> 第四十九条　本市依托大数据资源平台整合慈善相关信息和数据资源，提升慈善信息平台的功能，实现全市慈善数据的统一归集、统一管理和共享交换。

[第 49 条 · 全文 · 查看 Lean 形式化](上海市慈善条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依托大数据平台统一归集管理慈善数据并共享交换。 -/
def charityDataIntegration49 (municipalDataPlatform charityInformation uniformCollection uniformAdministration sharing : Bool) : Bool := municipalDataPlatform && charityInformation && uniformCollection && uniformAdministration && sharing
theorem charityDataIntegration49Positive : charityDataIntegration49 true true true true true = true := rfl
example : charityDataIntegration49 true true true true true = true := rfl
example : charityDataIntegration49 true true true true false = false := rfl
```

</details>

> 第五十八条　捐赠人向慈善组织捐赠实物、有价证券、股权、知识产权等，免征权利转让环节的相关行政事业性收费。
> 慈善组织的公益性建设和服务项目，依法减免有关行政事业性收费。

[第 58 条 · 全文 · 查看 Lean 形式化](上海市慈善条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。向慈善组织捐赠所列财产免收转让环节相关行政事业收费；慈善组织公益项目依法减免有关收费。 -/
def transferFeeExempt58 (donationToCharity eligibleAsset administrativeTransferFee : Bool) : Bool :=
  donationToCharity && eligibleAsset && administrativeTransferFee
def projectFeeRelief58 (charity publicBenefitProject legalConditions : Bool) : Bool :=
  charity && publicBenefitProject && legalConditions
theorem charitableTransferExemption58 : transferFeeExempt58 true true true = true := rfl
example : transferFeeExempt58 true false true = false := rfl
example : projectFeeRelief58 true true true = true := rfl
example : projectFeeRelief58 true false true = false := rfl
```

</details>

### [上海市拆除违法建筑若干规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2)

索引公布日 2018-05-24，施行日 2018-06-01。

> 第九条　拆违实施部门应当依法将责令限期拆除决定送达当事人，并予以公告。当事人难以确定或者难以送达的，可以采用通告形式，告示期限自通告发布之日起不少于十日。

[第 9 条 · 限期拆除决定的通告形式与告示期限 · 查看 Lean 形式化](上海市拆除违法建筑若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期拆除决定的通告形式与告示期限。当事人难以确定或难以送达时，可以采用通告形式，告示自发布之日起不少于十日。 -/
def qualifiesForNotice (hardToIdentify hardToServe : Bool) (noticeDays : Nat) : Prop :=
  (hardToIdentify = true ∨ hardToServe = true) ∧ 10 ≤ noticeDays

theorem noticeForDifficultServiceIffTenDays (days : Nat) :
    qualifiesForNotice false true days ↔ 10 ≤ days := by
  simp [qualifiesForNotice]

example : qualifiesForNotice true false 10 := by
  unfold qualifiesForNotice
  decide

example : ¬ qualifiesForNotice true true 9 := by
  unfold qualifiesForNotice
  decide

example : ¬ qualifiesForNotice false false 15 := by
  unfold qualifiesForNotice
  decide
```

</details>

### [上海市推进国际商事仲裁中心建设条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598)

索引公布日 2023-11-22，施行日 2023-12-01。

> 第二十二条　本市仲裁机构和境外仲裁业务机构管理的仲裁地在上海的仲裁案件，当事人及其代理人因客观原因不能自行收集证据，仲裁庭调查收集亦有困难，但确有必要收集，且证据所在地或者可收集地在本市的，本市人民法院可以根据仲裁机构的申请给予支持。

[第 22 条 · 第二十二条规定的上海法院协助收集证据 · 查看 Lean 形式化](上海市推进国际商事仲裁中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条规定的上海法院协助收集证据。案件由本市仲裁机构或境外仲裁业务机构管理，仲裁地在上海。依仲裁机构申请，法院可以协助收集当事人及其代理人因客观原因不能自行收集、仲裁庭收集也有困难且确有必要的证据。证据须位于本市或可在本市收集。 -/
def mayAssistCollectingEvidence
    (eligibleInstitution seatInShanghai partiesUnableForObjectiveReasons
    tribunalHasDifficulty necessary evidenceInShanghai collectibleInShanghai
    institutionApplied : Bool) : Bool :=
  eligibleInstitution && seatInShanghai && partiesUnableForObjectiveReasons &&
    tribunalHasDifficulty && necessary && (evidenceInShanghai || collectibleInShanghai) &&
    institutionApplied

theorem collectibleInShanghaiSatisfiesLocation (evidenceInShanghai : Bool) :
    mayAssistCollectingEvidence true true true true true evidenceInShanghai true true = true := by
  cases evidenceInShanghai <;> rfl

example : mayAssistCollectingEvidence true true true true true true false true = true := rfl
example : mayAssistCollectingEvidence true true true true true false false true = false := rfl
example : mayAssistCollectingEvidence true true true true true false true false = false := rfl
```

</details>

### [上海市推进国际航运中心建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f)

索引公布日 2024-12-31，施行日 2025-02-01。

> 第十四条　市人民政府根据上海国际航运中心建设总体目标，围绕枢纽门户功能升级、辐射引领能力增强、科技创新驱动有力、资源配置能级提升，制定上海国际航运中心发展规划，并纳入国民经济和社会发展规划。
> 上海国际航运中心发展规划应当明确推进建设的战略部署、发展目标、主要任务以及具体的工作措施和责任部门。

[第 14 条 · 上海国际航运中心发展规划的内容要求 · 查看 Lean 形式化](上海市推进国际航运中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上海国际航运中心发展规划的内容要求。发展规划应同时明确战略部署、发展目标、主要任务、具体工作措施和责任部门 -/
def planningContents (strategy goals tasks measures departments : Bool) : Bool :=
  strategy && goals && tasks && measures && departments

theorem missingResponsibleDepartmentsFails (strategy goals tasks measures : Bool) :
    planningContents strategy goals tasks measures false = false := by
  simp [planningContents]

example : planningContents true true true true true = true := by decide

example : planningContents true true true true false = false := by decide
```

</details>

> 第十五条　市交通部门根据上海国际航运中心发展规划和世界级航运枢纽建设要求，按照布局合理、功能完善、资源节约、环境友好等原则，负责组织港口、航道、道路、轨道交通等交通设施专项规划的编制。
> 专项规划应当符合生态环境分区管控以及岸线分类保护与利用要求，并依法纳入相应的国土空间规划。

[第 15 条 · 交通设施专项规划的合规与纳入要求 · 查看 Lean 形式化](上海市推进国际航运中心建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通设施专项规划的合规与纳入要求。专项规划应符合生态环境分区管控和岸线分类保护与利用要求，并依法纳入相应的国土空间规划 -/
def specialPlanRequirements (ecologicalZoning shorelineRequirements lawfullyIncluded : Bool) : Bool :=
  ecologicalZoning && shorelineRequirements && lawfullyIncluded

theorem missingSpatialPlanInclusionFails (ecologicalZoning shorelineRequirements : Bool) :
    specialPlanRequirements ecologicalZoning shorelineRequirements false = false := by
  simp [specialPlanRequirements]

example : specialPlanRequirements true true true = true := by decide

example : specialPlanRequirements true true false = false := by decide
```

</details>

> 第二十一条　本市发挥中国（上海）自由贸易试验区临港新片区制度创新优势，为“中国洋山港”国际船舶登记提供便利服务。

[第 21 条 · 全文 · 查看 Lean 形式化](上海市推进国际航运中心建设条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依托临港制度创新便利中国洋山港国际船舶登记。 -/
def internationalShipRegistrationHelp21 (lingangNewArea chinaYangshanRegistration convenienceService : Bool) : Bool := lingangNewArea && chinaYangshanRegistration && convenienceService
theorem internationalShipRegistrationHelp21Positive : internationalShipRegistrationHelp21 true true true = true := rfl
example : internationalShipRegistrationHelp21 true true true = true := rfl
example : internationalShipRegistrationHelp21 true false true = false := rfl
```

</details>

### [上海市推进国际贸易中心建设条例](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a)

索引公布日 2023-12-28，施行日 2024-02-01。

> 第十九条　市商务部门会同新闻出版、电影、文化旅游、交通、地方金融监管、司法行政、财政等部门推动旅游、运输等传统服务贸易和知识产权、金融保险、专业服务等知识密集型服务贸易发展，推动服务贸易与现代服务业等融合协调发展。
> 市商务部门应当会同经济信息化等部门制定并发布本市服务贸易促进指导目录，对目录内符合相应标准的服务贸易经营者和项目予以支持。

[第 19 条 · 第十九条第二款对服务贸易经营者和项目的支持 · 查看 Lean 形式化](上海市推进国际贸易中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第二款对服务贸易经营者和项目的支持。支持对象须同时列入指导目录并符合相应标准 -/
def meetsCatalogSupportCriteria (listed meetsStandards : Bool) : Bool :=
  listed && meetsStandards

theorem catalogListingInsufficientWithoutStandards (listed : Bool) :
    meetsCatalogSupportCriteria listed false = false := by
  cases listed <;> rfl

example : meetsCatalogSupportCriteria true true = true := rfl
example : meetsCatalogSupportCriteria true false = false := rfl
example : meetsCatalogSupportCriteria false true = false := rfl
```

</details>

> 第三十二条　本市加强数字贸易领域国际交流合作，推动行业组织、企业等参与数字贸易国际规则与标准制定，支持在中国（上海）自由贸易试验区临港新片区建设国际数据经济产业园和国际数据与算力服务、跨境数字信任、数据治理等联合实验室。

[第 32 条 · 全文 · 查看 Lean 形式化](上海市推进国际贸易中心建设条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。促进数字贸易国际合作、组织参与标准制定及临港产业平台建设。 -/
def digitalTradeInternational32 (municipalDigitalTrade internationalCooperation organizationStandardsParticipation eligibleLingangPlatform : Bool) : Bool := municipalDigitalTrade && (internationalCooperation || organizationStandardsParticipation || eligibleLingangPlatform)
theorem digitalTradeInternational32Positive : digitalTradeInternational32 true false false true = true := rfl
example : digitalTradeInternational32 true false false true = true := rfl
example : digitalTradeInternational32 false false false true = false := rfl
```

</details>

### [上海市推进国际金融中心建设条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd)

索引公布日 2024-08-22，施行日 2024-10-01。

> 第五十条　本市引导有关部门和金融机构等查询、应用金融领域诚信档案等行业信用信息，依法强化守信激励与失信约束。
> 市发展改革、地方金融等部门应当会同中央金融管理部门在沪机构推进信用信息应用，发挥信用信息在金融风险识别、监测、管理、处置等环节的作用。
> 市、区市场监管部门应当加强经营主体名称和经营范围等商事登记管理。除法律、行政法规和国家另有规定外，经营主体不得在名称、经营范围中使用具有金融属性的字样。

[第 50 条 · 第五十条第三款中的经营主体名称和经营范围 · 查看 Lean 形式化](上海市推进国际金融中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十条第三款中的经营主体名称和经营范围。经营主体在名称或经营范围使用具有金融属性的字样，且无法律、行政法规或国家另有规定的例外时，适用该款禁止 -/
def financialWordingBarred (inName inScope hasException : Bool) : Bool :=
  (inName || inScope) && !hasException

theorem financial_wording_bar_iff_use_without_exception (inName inScope hasException : Bool) :
    financialWordingBarred inName inScope hasException = true ↔
      (inName = true ∨ inScope = true) ∧ hasException = false := by
  cases inName <;> cases inScope <;> cases hasException <;> decide

example : financialWordingBarred false true false = true := by decide
example : financialWordingBarred true false true = false := by decide
example : financialWordingBarred false false false = false := by decide
```

</details>

### [上海市推进科技创新中心建设条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7)

索引公布日 2020-01-20，施行日 2020-05-01。

> 第三条　本市按照国家战略部署，将上海建设成为创新主体活跃、创新人才集聚、创新能力突出、创新生态优良的综合性、开放型具有全球影响力的科技创新中心，成为科技创新重要策源地、自主创新战略高地和全球创新网络重要枢纽，为我国建设世界科技强国提供重要支撑。

[第 3 条 · 发展目标 · 查看 Lean 形式化](上海市推进科技创新中心建设条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展目标。依国家部署建设开放综合的科技创新中心，推动主体、人才、能力与生态建设。 -/
def scienceHubGoals3 (nationalStrategy activeInnovators talentConcentration innovationCapacity openEcosystem : Bool) : Bool := nationalStrategy && activeInnovators && talentConcentration && innovationCapacity && openEcosystem
theorem scienceHubGoals3Positive : scienceHubGoals3 true true true true true = true := rfl
example : scienceHubGoals3 true true true true true = true := rfl
example : scienceHubGoals3 true false true true true = false := rfl
```

</details>

> 第二十一条　本市建立健全激励创新的项目管理机制。自由探索类研究项目，项目主管部门应当采用开放竞争方式遴选研究人员和团队；目标导向类研究项目，项目主管部门可以采用定向委托方式确定承担主体；可能产生颠覆性创新成果但意见分歧较大的非共识项目，项目主管部门可以采用定向委托的方式予以支持。
> 财政资金支持的科研项目，项目承担单位应当按照国家和本市有关规定提交科技报告。

[第 21 条 · 第一款，目标导向类项目和非共识项目的定向委托 · 查看 Lean 形式化](上海市推进科技创新中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，目标导向类项目和非共识项目的定向委托。目标导向类项目可以定向委托。另一路径适用于可能产生颠覆性创新成果且意见分歧较大的非共识项目。 -/
def directCommissionPermitted
    (targetOriented nonConsensus disruptivePotential substantialDisagreement : Bool) : Bool :=
  targetOriented || (nonConsensus && disruptivePotential && substantialDisagreement)

theorem nonTargetedResearchNeedsAllConditions
    (nonConsensus disruptivePotential substantialDisagreement : Bool)
    (h : directCommissionPermitted false nonConsensus disruptivePotential
      substantialDisagreement = true) :
    nonConsensus = true ∧ disruptivePotential = true ∧ substantialDisagreement = true := by
  simp [directCommissionPermitted, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : directCommissionPermitted true false false false = true := by decide
example : directCommissionPermitted false true true true = true := by decide
example : directCommissionPermitted false true true false = false := by decide
```

</details>

> 第三十八条　鼓励用人单位完善收入分配机制，体现创新贡献的价值导向。科研人员的收入应当与岗位职责、工作业绩、实际贡献紧密联系。
> 除法律法规另有规定外，财政资金设立的竞争性科研项目的劳务费和绩效支出，经过技术合同认定登记的技术开发、技术咨询、技术服务等活动的奖酬支出，以及职务科技成果转化奖酬支出，可以不纳入当年本单位绩效工资总量。

[第 38 条 · 第二款，绩效工资总量的除外情形 · 查看 Lean 形式化](上海市推进科技创新中心建设条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，绩效工资总量的除外情形。法律法规无另行规定时，第二款列明的三类支出可以不计入本单位当年绩效工资总量。 -/
def canExcludeFromAnnualPerformancePay
    (separateRule competitiveProjectExpense registeredContractReward
      serviceAchievementReward : Bool) : Bool :=
  !separateRule && (competitiveProjectExpense || registeredContractReward || serviceAchievementReward)

theorem separateRuleDisablesGeneralExclusion
    (competitiveProjectExpense registeredContractReward serviceAchievementReward : Bool) :
    canExcludeFromAnnualPerformancePay true competitiveProjectExpense
      registeredContractReward serviceAchievementReward = false := by
  rfl

example : canExcludeFromAnnualPerformancePay false false true false = true := by decide
example : canExcludeFromAnnualPerformancePay false false false false = false := by decide
example : canExcludeFromAnnualPerformancePay true true true true = false := by decide
```

</details>

### [上海市教育督导条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c)

索引公布日 2020-05-14，施行日 2020-05-15。

> 第四条　教育督导机构对人民政府相关职能部门和下级人民政府依法履行教育职责，各级各类学校和其他教育机构（以下统称学校）规范办学实施监督、指导，并对教育发展状况和教育质量组织开展评估、监测。

[第 4 条 · 监督、指导、评估和监测职责 · 查看 Lean 形式化](上海市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督、指导、评估和监测职责。教育督导机构督导政府部门和下级政府履行教育职责，以及学校规范办学，并组织教育发展和质量的评估、监测。 -/
def educationSupervisionApplies4 (educationInspectorate governmentDepartment lowerGovernment schoolOrOtherInstitution : Bool) : Bool :=
  educationInspectorate && (governmentDepartment || lowerGovernment || schoolOrOtherInstitution)

theorem educationSupervisionApplies4Positive : educationSupervisionApplies4 true false false true = true := rfl
example : educationSupervisionApplies4 true false false true = true := rfl
example : educationSupervisionApplies4 true false false false = false := rfl
def educationAssessmentApplies4 (educationInspectorate educationDevelopment educationQuality : Bool) : Bool :=
  educationInspectorate && (educationDevelopment || educationQuality)
example : educationAssessmentApplies4 true false true = true := rfl
example : educationAssessmentApplies4 false true true = false := rfl
```

</details>

> 第二十二条　教育督导机构作出的督导意见书，除送达被督导单位外，还应当通过政府网站等方式向社会公布。

[第 22 条 · 全文 · 查看 Lean 形式化](上海市教育督导条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。教育督导机构作出督导意见书后须送达被督导单位，并向社会公布。 -/
def opinionDistributionComplies22 (issuedByInspectorate servedOnSupervisedBody publiclyReleased : Bool) : Bool :=
  issuedByInspectorate && servedOnSupervisedBody && publiclyReleased

theorem opinionDistributionComplies22Positive : opinionDistributionComplies22 true true true = true := rfl
example : opinionDistributionComplies22 true true true = true := rfl
example : opinionDistributionComplies22 true true false = false := rfl
```

</details>

### [上海市数据条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d)

索引公布日 2021-11-25，施行日 2022-01-01。

> 第六十二条　本市促进数据技术与政府管理、服务、运行深度融合，推动数据赋能治理数字化转型，深化政务服务"一网通办"、城市运行"一网统管"建设，推进经济治理、社会治理、城市治理领域重点综合场景应用体系构建，通过治理数字化转型驱动超大城市治理模式创新。

[第 62 条 · 全文 · 查看 Lean 形式化](上海市数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。推动数据融合，深化政务一网通办和城市运行一网统管及综合治理场景。 -/
def municipalDigitalGovernance62 (governmentDataIntegration onlinePublicService unifiedCityOperations economicGovernance socialGovernance urbanGovernance : Bool) : Bool := governmentDataIntegration && onlinePublicService && unifiedCityOperations && (economicGovernance || socialGovernance || urbanGovernance)
theorem municipalDigitalGovernance62Positive : municipalDigitalGovernance62 true true true false false true = true := rfl
example : municipalDigitalGovernance62 true true true false false true = true := rfl
example : municipalDigitalGovernance62 true false true false false true = false := rfl
```

</details>

> 第七十六条　本市与长三角区域其他省共同促进数字认证体系、电子证照等的跨区域互认互通，支撑政务服务和城市运行管理跨区域协同。

[第 76 条 · 全文 · 查看 Lean 形式化](上海市数据条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。与长三角其他省促进数字认证、电子证照跨区域互认互通。 -/
def deltaCredentialsRecognition76 (otherYangtzeDeltaProvince digitalAuthentication electronicCredential crossRegionalRecognition interoperable : Bool) : Bool := otherYangtzeDeltaProvince && (digitalAuthentication || electronicCredential) && crossRegionalRecognition && interoperable
theorem deltaCredentialsRecognition76Positive : deltaCredentialsRecognition76 true false true true true = true := rfl
example : deltaCredentialsRecognition76 true false true true true = true := rfl
example : deltaCredentialsRecognition76 true false true true false = false := rfl
```

</details>

> 第八十三条　本市按照国家统一部署，建立健全集中统一的数据安全风险评估、报告、信息共享、监测预警机制，加强本地区数据安全风险信息的获取、分析、研判、预警工作。

[第 83 条 · 行政监管机制 · 查看 Lean 形式化](上海市数据条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政监管机制。按国家统一部署建立数据安全风险评估、报告、共享及监测预警机制。 -/
def dataRiskGovernance83 (nationalDeployment centralizedMechanism riskAssessment reporting informationSharing monitoringAndWarnings : Bool) : Bool := nationalDeployment && centralizedMechanism && riskAssessment && reporting && informationSharing && monitoringAndWarnings
theorem dataRiskGovernance83Positive : dataRiskGovernance83 true true true true true true = true := rfl
example : dataRiskGovernance83 true true true true true true = true := rfl
example : dataRiskGovernance83 true true true true false true = false := rfl
```

</details>

### [上海市文物保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7)

索引公布日 2014-06-19。

> 第二十二条　非国有不可移动文物由其所有人负责修缮、保养。所有人对不可移动文物进行修缮、保养的，可以向市或者区、县文物行政管理部门申请经费补助。
> 非国有不可移动文物有损毁危险，所有人不具备修缮能力的，经市或者区、县文物行政管理部门组织专家评估确需抢救性修缮的，市或者区、县文物行政管理部门应当实施抢救性修缮。所有人具备修缮能力而拒不履行修缮义务的，市或者区、县文物行政管理部门可以给予抢救性修缮，所需费用由所有人负担。

[第 22 条 · 非国有不可移动文物的强制抢救性修缮 · 查看 Lean 形式化](上海市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有不可移动文物的强制抢救性修缮。文物有损毁危险、所有人无修缮能力，且经市或区县文物行政管理部门组织专家评估确需抢救性修缮时，该部门应实施抢救性修缮。 -/
def mandatoryRescue (atRisk ownerCanRepair expertFinding : Bool) : Bool :=
  atRisk && !ownerCanRepair && expertFinding

theorem noRequiredRescueWithoutExpertFinding (atRisk ownerCanRepair : Bool) :
    mandatoryRescue atRisk ownerCanRepair false = false := by
  simp [mandatoryRescue]

example : mandatoryRescue true false true = true := by decide
example : mandatoryRescue true true true = false := by decide
```

</details>

> 第二十五条　水下文物保护区范围内，不得进行危及水下文物安全的捕捞、爆破、钻探、挖掘、养殖等活动。

[第 25 条 · 区域和行政禁令 · 查看 Lean 形式化](上海市文物保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域和行政禁令。水下文物保护区禁止危及文物安全的列举活动。 -/
def underwaterHeritageRestriction25 (underwaterProtectionArea coveredActivity endangersHeritage : Bool) : Bool := underwaterProtectionArea && coveredActivity && endangersHeritage
theorem underwaterHeritageRestriction25Positive : underwaterHeritageRestriction25 true true true = true := rfl
example : underwaterHeritageRestriction25 true true true = true := rfl
example : underwaterHeritageRestriction25 false true true = false := rfl
```

</details>

> 第三十三条　文物、工商等相关行政管理部门依法对文物经营活动实施监督检查，对未经批准开展的文物经营行为进行查处，对收购、销售、拍卖国家禁止买卖的文物的行为进行处罚。

[第 33 条 · 全文 · 查看 Lean 形式化](上海市文物保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。主管机关查处未经批准经营及国家禁止买卖的文物交易。 -/
def culturalPropertyEnforcement33 (competentAgency unauthorizedTrade stateProhibitedSale lawfulProcedure : Bool) : Bool := competentAgency && (unauthorizedTrade || stateProhibitedSale) && lawfulProcedure
theorem culturalPropertyEnforcement33Positive : culturalPropertyEnforcement33 true false true true = true := rfl
example : culturalPropertyEnforcement33 true false true true = true := rfl
example : culturalPropertyEnforcement33 true false true false = false := rfl
```

</details>

### [上海市无废城市建设条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf)

索引公布日 2024-03-27，施行日 2024-06-05。

> 第三十三条　固体废物应当尽可能循环利用。在技术和经济许可的范围内，固体废物可以再利用或者资源化利用的，应当再利用或者资源化利用；不能再利用或者资源化利用但可以进行热回收的，应当进行热回收；不能再利用、资源化利用或者热回收的，应当依照环境保护法律、法规的要求进行妥善处理。
> 固体废物的再利用和资源化利用应当安全、可靠，不得造成新的环境污染和安全风险。

[第 33 条 · 第一款，技术和经济许可范围内的固体废物利用层级 · 查看 Lean 形式化](上海市无废城市建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，技术和经济许可范围内的固体废物利用层级。可再利用或资源化利用时优先采用该层级；二者均不可行时，依热回收可行性确定热回收或依法处理。 -/
inductive WasteRoute where
  | materialUse
  | heatRecovery
  | lawfulDisposal
  deriving DecidableEq

def wasteRoute (reuse resourceUse heatRecovery : Bool) : WasteRoute :=
  if reuse || resourceUse then .materialUse
  else if heatRecovery then .heatRecovery
  else .lawfulDisposal

theorem materialUseTakesPrecedence (reuse resourceUse heatRecovery : Bool)
    (h : (reuse || resourceUse) = true) :
    wasteRoute reuse resourceUse heatRecovery = .materialUse := by
  simp [wasteRoute, h]

example : wasteRoute false true true = .materialUse := by decide
example : wasteRoute false false true = .heatRecovery := by decide
example : wasteRoute false false false = .lawfulDisposal := by decide
```

</details>

### [上海市无障碍环境建设条例](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633)

索引公布日 2023-01-15，施行日 2023-03-01。

> 第十六条　本市将无障碍环境建设纳入文明城区、文明社区、文明村镇、文明单位、文明校园和文明行业等的创建、评定活动。

[第 16 条 · 全文 · 查看 Lean 形式化](上海市无障碍环境建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。无障碍建设纳入列举的文明创建与评定。 -/
def accessibilityAssessment16 (accessibilityConstruction civilDistrict civilCommunity civilVillage civilUnit civilCampus civilIndustry : Bool) : Bool := accessibilityConstruction && (civilDistrict || civilCommunity || civilVillage || civilUnit || civilCampus || civilIndustry)
theorem accessibilityAssessment16Positive : accessibilityAssessment16 true false false false false true false = true := rfl
example : accessibilityAssessment16 true false false false false true false = true := rfl
example : accessibilityAssessment16 false false false false false true false = false := rfl
```

</details>

> 第七十八条　违反本条例规定的行为，除依法追究相应法律责任外，相关部门还应当按照规定将违法行为的失信信息向市公共信用信息服务平台归集，并依照有关规定进行惩戒。

[第 78 条 · 全文 · 查看 Lean 形式化](上海市无障碍环境建设条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。有关部门按规定归集违法失信信息至市平台并惩戒。 -/
def accessibilityCreditConsequences78 (breach competentDepartment cityCreditPlatform lawfulSanction : Bool) : Bool := breach && competentDepartment && cityCreditPlatform && lawfulSanction
theorem accessibilityCreditConsequences78Positive : accessibilityCreditConsequences78 true true true true = true := rfl
example : accessibilityCreditConsequences78 true true true true = true := rfl
example : accessibilityCreditConsequences78 true true false true = false := rfl
```

</details>

### [上海市服务办好中国国际进口博览会条例](https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f)

索引公布日 2022-09-22，施行日 2022-10-01。

> 第三十条　市公安、交通、卫生健康、市场监管、绿化市容等部门和相关区应当依托城市运行"一网统管"等平台，加强数据互联互通，推动进口博览会相关区域数字化、智能化治理模式创新，提升进口博览会服务保障工作数字化、智能化水平。

[第 30 条 · 全文 · 查看 Lean 形式化](上海市服务办好中国国际进口博览会条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举部门及区依托市平台共享数据，服务进博会。 -/
def expoDataCoordination30 (listedDepartmentOrDistrict expoServiceArea municipalPlatform crossAgencyDataSharing : Bool) : Bool := listedDepartmentOrDistrict && expoServiceArea && municipalPlatform && crossAgencyDataSharing
theorem expoDataCoordination30Positive : expoDataCoordination30 true true true true = true := rfl
example : expoDataCoordination30 true true true true = true := rfl
example : expoDataCoordination30 true true true false = false := rfl
```

</details>

> 第三十五条　以展览品贸易方式进口的进口博览会展品在展后可以转入海关特殊监管区域或者保税物流中心（B型）予以核销并转为保税货物，符合条件的商品可以开展跨境电商网购保税业务。

[第 35 条 · 进博会展后展品转入 · 查看 Lean 形式化](上海市服务办好中国国际进口博览会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进博会展后展品转入。以展览品贸易方式进口的进博会展品，展后可转入海关特殊监管区域或B型保税物流中心予以核销并转为保税货物。 -/
inductive Destination where
  | specialCustomsArea
  | bondedLogisticsCenterB
  | other

def eligibleTransfer (afterExpo exhibitTrade : Bool) (destination : Destination) : Bool :=
  afterExpo && exhibitTrade && (match destination with
    | .specialCustomsArea | .bondedLogisticsCenterB => true
    | .other => false)

theorem bonded_center_route_after_expo :
    eligibleTransfer true true .bondedLogisticsCenterB = true := rfl

example : eligibleTransfer true true .specialCustomsArea = true := rfl
example : eligibleTransfer true true .other = false := rfl
example : eligibleTransfer false true .bondedLogisticsCenterB = false := rfl
```

</details>

### [上海市未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d)

索引公布日 2025-11-26，施行日 2025-11-27。

> 第五十七条　对尚未完成义务教育的辍学未成年学生，教育部门或者乡镇人民政府应当责令其父母或者其他监护人将其送入学校接受义务教育。
> 对学校拒绝接收符合条件的学生或者违反国家规定开除、变相开除学生的，教育部门应当及时予以处理。

[第 57 条 · 第一款规定的责令送学条件 · 查看 Lean 形式化](上海市未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规定的责令送学条件。未成年学生已经辍学且尚未完成义务教育的，教育部门或者乡镇人民政府应当责令其父母或者其他监护人将其送入学校接受义务教育。 -/
def triggersReturnOrder
    (minorStudent droppedOut completedCompulsoryEducation : Bool) : Bool :=
  minorStudent && droppedOut && !completedCompulsoryEducation

theorem completionExcludesReturnOrder (minorStudent droppedOut : Bool) :
    triggersReturnOrder minorStudent droppedOut true = false := by
  simp [triggersReturnOrder]

example : triggersReturnOrder true true false = true := rfl

example : triggersReturnOrder true false false = false := rfl

example : triggersReturnOrder true true true = false := rfl
```

</details>

### [上海市机关运行保障条例](https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490)

索引公布日 2022-09-22，施行日 2022-11-01。

> 第六条　本市加强与长江三角洲区域其他省市在机关运行保障领域的合作交流，构建机关事务政策共研、标准共建、信息共享等合作机制，探索公务出行、能源节约等领域的合作，为区域协同发展提供高质量服务保障。

[第 6 条 · 全文 · 查看 Lean 形式化](上海市机关运行保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。与长三角其他省市合作，涵盖机关事务政策、标准、信息及出行节能。 -/
def regionalAgencyCooperation6 (yangtzeDeltaPartner agencyOperations policyResearch sharedStandards informationSharing operationalCooperation : Bool) : Bool := yangtzeDeltaPartner && agencyOperations && (policyResearch || sharedStandards || informationSharing || operationalCooperation)
theorem regionalAgencyCooperation6Positive : regionalAgencyCooperation6 true true false true false false = true := rfl
example : regionalAgencyCooperation6 true true false true false false = true := rfl
example : regionalAgencyCooperation6 false true false true false false = false := rfl
```

</details>

### [上海市标准化条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84)

索引公布日 2019-07-25，施行日 2019-10-01。

> 第二十五条　本市推行"上海标准"标识制度。本市制定的地方标准、团体标准、企业标准，经自愿申请和第三方机构评价，符合国内领先、国际先进要求的，可以在标准文本上使用"上海标准"标识。
> "上海标准"评价的技术规范，由市标准化行政主管部门指导第三方机构制定。

[第 25 条 · 第一款，地方标准、团体标准、企业标准使用标识 · 查看 Lean 形式化](上海市标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，地方标准、团体标准、企业标准使用标识。本市制定的三类标准经自愿申请及第三方评价，符合国内领先和国际先进要求，可以在标准文本上使用标识。 -/
inductive StandardKind where
  | local | association | enterprise | other

def mayUseShanghaiMark (kind : StandardKind)
    (madeInShanghai applied evaluated domesticLeading internationalAdvanced : Bool) : Bool :=
  match kind with
  | .local | .association | .enterprise =>
    madeInShanghai && applied && evaluated && domesticLeading && internationalAdvanced
  | .other => false

theorem missingApplicationPrecludesMark (kind : StandardKind) :
    mayUseShanghaiMark kind true false true true true = false := by
  cases kind <;> decide

example : mayUseShanghaiMark .enterprise true true true true true = true := by decide
example : mayUseShanghaiMark .association true true true true false = false := by decide
example : mayUseShanghaiMark .other true true true true true = false := by decide
```

</details>

### [上海市检验检测条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第二十七条　检验检测机构申请以计量认证为前置条件的资质许可的，资质许可部门应当依法采信计量认证结果，对相同内容不再重复考核，但发现检验检测机构不再符合计量认证规定的除外。
> 前款所称计量认证，是指根据《中华人民共和国计量法》及其实施细则的规定，对检验检测机构的基本条件和技术能力是否符合法定要求实施的资质许可。

[第 27 条 · 全文 · 查看 Lean 形式化](上海市检验检测条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。资质部门依法采信计量认证结果且同一内容不重复考核，发现不再合规者除外。 -/
def testingCertificationReuse27 (testingInstitution qualifyingApplication prerequisiteCertification sameContent noLongerQualified : Bool) : Bool := testingInstitution && qualifyingApplication && prerequisiteCertification && sameContent && !noLongerQualified
theorem testingCertificationReuse27Positive : testingCertificationReuse27 true true true true false = true := rfl
example : testingCertificationReuse27 true true true true false = true := rfl
example : testingCertificationReuse27 true true true true true = false := rfl
```

</details>

### [上海市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7)

索引公布日 2024-08-22，施行日 2024-11-01。

> 第三条　本市殡葬活动及其管理的原则是：实行火葬，节约殡葬用地，保护环境，公益惠民，弘扬中华民族美德，革除殡葬陋俗，维护逝者尊严，提倡文明节俭办丧事。

[第 3 条 · 管理原则节选 · 查看 Lean 形式化](上海市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则节选。本市殡葬活动及其管理应体现节约用地、环境保护、公益惠民和维护逝者尊严。 -/
def meetsSelectedPrinciples3 (localActivity savesLand protectsEnvironment servesPublic preservesDignity : Bool) : Bool :=
  localActivity && savesLand && protectsEnvironment && servesPublic && preservesDignity

theorem meetsSelectedPrinciples3Positive : meetsSelectedPrinciples3 true true true true true = true := rfl
example : meetsSelectedPrinciples3 true true true true true = true := rfl
example : meetsSelectedPrinciples3 true true false true true = false := rfl
```

</details>

> 第三十三条　对于违反本条例规定的行为，除依法追究相应的法律责任外，有关部门还应当按照规定将有关失信信息归集至市公共信用信息服务平台，并依法实施信用惩戒措施。

[第 33 条 · 信用信息和信用惩戒 · 查看 Lean 形式化](上海市殡葬管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用信息和信用惩戒。有关部门须按规定归集失信信息至市公共信用信息服务平台并依法实施信用惩戒。 -/
def creditTreatmentComplies33 (violation relevantDepartment lawfulCollection cityPlatform lawfulDiscipline : Bool) : Bool :=
  violation && relevantDepartment && lawfulCollection && cityPlatform && lawfulDiscipline

theorem creditTreatmentComplies33Positive : creditTreatmentComplies33 true true true true true = true := rfl
example : creditTreatmentComplies33 true true true true true = true := rfl
example : creditTreatmentComplies33 true true true false true = false := rfl
```

</details>

### [上海市母婴保健条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5)

国家库快照版本 4028abcc612777930161285c95af1bd5。

> 第四十三条　本市成立上海市母婴保健医学技术鉴定委员会。
> 市母婴保健医学技术鉴定委员会依法对医疗保健机构作出的有异议的婚前医学检查、遗传病诊断和产前诊断结果进行医学技术鉴定。

[第 43 条 · 鉴定权限和受理范围 · 查看 Lean 形式化](上海市母婴保健条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定权限和受理范围。市母婴保健鉴定委员会依法受理医疗保健机构作出的法定有异议结果。 -/
def maternalChildDisputedResult43 (municipalAssessmentCommittee medicalInstitutionResult contested premaritalCheck geneticDiagnosis prenatalDiagnosis : Bool) : Bool := municipalAssessmentCommittee && medicalInstitutionResult && contested && (premaritalCheck || geneticDiagnosis || prenatalDiagnosis)
theorem maternalChildDisputedResult43Positive : maternalChildDisputedResult43 true true true false false true = true := rfl
example : maternalChildDisputedResult43 true true true false false true = true := rfl
example : maternalChildDisputedResult43 true true false false false true = false := rfl
```

</details>

### [上海市民兵预备役工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7)

索引公布日 2007-10-10。

> 第一条　为了做好民兵工作和预备役工作（以下统称民兵预备役工作），加强国防后备力量建设，根据《中华人民共和国国防法》、《中华人民共和国兵役法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的与依据 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与依据。条例根据国防法、兵役法等有关法律法规，结合本市实际制定。 -/
inductive ReserveBasis where
  | nationalDefenseLaw | militaryServiceLaw
  | localCircumstances

def isNamedReserveBasis : ReserveBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem ReserveNamed : isNamedReserveBasis .militaryServiceLaw = true := by decide

example : isNamedReserveBasis .militaryServiceLaw = true := by decide
example : isNamedReserveBasis .localCircumstances = false := by decide
```

</details>

> 第六条　各级人民政府、上海警备区、区县人民武装部和预备役部队对在民兵预备役工作中做出显著成绩的单位和个人，给予表彰和奖励。

[第 6 条 · 表彰和奖励 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰和奖励。对作出显著成绩的单位或个人给予表彰和奖励。 -/
def reserveRecognition (significantAchievement unit individual : Bool) : Bool :=
  significantAchievement && (unit || individual)

theorem reserveRecognitionApplies : reserveRecognition true false true = true := by decide

example : reserveRecognition true false true = true := by decide
example : reserveRecognition false true false = false := by decide
```

</details>

> 第八条　民兵预备役人员的编组工作应当根据有利于组织领导、有利于提高质量、有利于执行任务、有利于均衡负担的原则，按照现役部队预编预备役人员、预备役部队预备役人员、基干民兵、普通民兵的顺序进行。

[第 8 条 · 行政原则 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政原则。行政编组原则包含组织领导、质量、任务执行及负担均衡。 -/
def militiaAdministrativePrinciples8 (administrativeOrganization organizationalLeadership personnelQuality taskReadiness balancedBurden : Bool) : Bool := administrativeOrganization && organizationalLeadership && personnelQuality && taskReadiness && balancedBurden
theorem militiaAdministrativePrinciples8Positive : militiaAdministrativePrinciples8 true true true true true = true := rfl
example : militiaAdministrativePrinciples8 true true true true true = true := rfl
example : militiaAdministrativePrinciples8 true true true true false = false := rfl
```

</details>

> 第十条　民兵组织和预备役部队每年进行一次组织整顿，并应当接受上海警备区、区县人民武装部和预备役部队上级军事机关的指导和验收。

[第 10 条 · 年度验收程序 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度验收程序。组织整顿每年一次，接受规定机关指导验收。 -/
def annualAdministrativeReviewComplies10 (competentReview : Bool) (annualOccurrences : Nat) : Bool :=
  competentReview && decide (annualOccurrences = 1)
theorem annualAdministrativeReview10 : annualAdministrativeReviewComplies10 true 1 = true := by decide
example : annualAdministrativeReviewComplies10 true 2 = false := by decide
example : annualAdministrativeReviewComplies10 false 1 = false := by decide
```

</details>

> 第十一条　预编入现役部队、编入预备役部队的人员，其工作单位、住所等发生变更的，应当及时向原登记部门报告。
> 人民武装部和预备役部队应当加强对民兵预备役人员的管理，及时掌握和更新民兵预备役人员的相关信息。

[第 11 条 · 登记资料变更报告 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记资料变更报告。预编入现役或编入预备役部队人员工作单位、住所等变化需及时向原登记部门报告。 -/
def reportRegistryChange (preassigned assignedToReserve relevantChange : Bool) : Bool :=
  (preassigned || assignedToReserve) && relevantChange

theorem reportRegistryChangeApplies : reportRegistryChange false true true = true := by decide

example : reportRegistryChange false true true = true := by decide
example : reportRegistryChange false true false = false := by decide
```

</details>

> 第十二条　市和区、县人民政府应当把民兵预备役人员的政治教育工作纳入国防教育工作规划。
> 文化、新闻、出版、广播、电影、电视等部门和单位，应当配合上海警备区、区县人民武装部和预备役部队做好民兵预备役工作的宣传教育。

[第 12 条 · 教育规划 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育规划。市及区县人民政府将民兵预备役人员的政治教育纳入国防教育规划。 -/
def includeReservePoliticalEducation (cityGovernment districtOrCountyGovernment reservePoliticalEducation : Bool) : Bool :=
  (cityGovernment || districtOrCountyGovernment) && reservePoliticalEducation

theorem includeReservePoliticalEducationApplies : includeReservePoliticalEducation false true true = true := by decide

example : includeReservePoliticalEducation false true true = true := by decide
example : includeReservePoliticalEducation false true false = false := by decide
```

</details>

> 第十四条　基层人民武装部应当按照有关规定配备专职人民武装干部。专职人民武装干部应当具备政治可靠、身体健康、有一定的军事素质和组织指挥能力等条件。
> 未经市人民政府和上海警备区批准，不得撤销、合并基层人民武装部。

[第 14 条 · 基层机构的撤销和合并审批 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层机构的撤销和合并审批。撤销或合并基层人民武装部须经市人民政府和上海警备区共同批准。 -/
def basicDepartmentChangeApproved (municipalApproval garrisonApproval : Bool) : Bool :=
  municipalApproval && garrisonApproval

theorem basicDepartmentChangeApprovedApplies : basicDepartmentChangeApproved true true = true := by decide

example : basicDepartmentChangeApproved true true = true := by decide
example : basicDepartmentChangeApproved true false = false := by decide
```

</details>

> 第二十四条　民兵事业费由市和区、县分级保障。上海警备区和区、县人民武装部根据年度民兵工作任务，编制民兵事业费预算，由同级人民政府纳入财政预算。
> 民兵事业费主要用于民兵的军事训练、组织建设、政治工作、武器装备管理以及对企业事业单位保管民兵武器装备的补贴等项开支。

[第 24 条 · 民兵事业费财政预算 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民兵事业费财政预算。依据年度任务编制的民兵事业费预算由同级人民政府纳入财政预算。 -/
def militiaBudgetRecipient (annualTaskBudget sameLevelGovernment : Bool) : Bool :=
  annualTaskBudget && sameLevelGovernment

theorem militiaBudgetRecipientApplies : militiaBudgetRecipient true true = true := by decide

example : militiaBudgetRecipient true true = true := by decide
example : militiaBudgetRecipient true false = false := by decide
```

</details>

> 第二十五条　预备役部队建设所需经费根据国家和本市有关规定，由部队和本市各级人民政府共同保障。
> 预编入现役部队或者编入预备役部队的预备役人员，参加训练所需经费由上级军事机关按计划下拨，不足部分由市和区、县人民政府给予补助。

[第 25 条 · 训练经费补助 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 训练经费补助。预编入现役或编入预备役人员的训练经费不足部分由市和区县人民政府补助。 -/
def reserveFundingSupplement (preassigned assignedToReserve fundingShortfall : Bool) : Bool :=
  (preassigned || assignedToReserve) && fundingShortfall

theorem reserveFundingSupplementApplies : reserveFundingSupplement false true true = true := by decide

example : reserveFundingSupplement false true true = true := by decide
example : reserveFundingSupplement false true false = false := by decide
```

</details>

> 第二十六条　民兵事业费和预备役部队建设经费应当专款专用，严格管理，接受上级军事机关和同级人民政府财政、审计机关监督。

[第 26 条 · 经费专用 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费专用。民兵事业费和预备役部队建设经费应专款专用。 -/
def reserveFundsRestricted (militiaWorkFunds reserveConstructionFunds : Bool) : Bool :=
  militiaWorkFunds || reserveConstructionFunds

theorem reserveFundsRestrictedApplies : reserveFundsRestricted false true = true := by decide

example : reserveFundsRestricted false true = true := by decide
example : reserveFundsRestricted false false = false := by decide
```

</details>

> 第二十七条　民兵预备役人员参加军事训练或者执行战备执勤任务期间，其所在单位不得降低其应当享受的工资、奖金等待遇。
> 民兵预备役人员参加军事训练或者执行战备执勤任务，按照国家和本市有关规定给予补助。
> 民兵预备役人员参加军事训练或者执行战备执勤任务牺牲、致残的，由当地人民政府按照国家有关规定给予抚恤优待。

[第 27 条 · 工资奖金保护 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资奖金保护。参加军事训练或执行战备执勤任务期间所在单位不得降低待遇。 -/
def reservePayProtected (duringTraining duringDuty : Bool) : Bool :=
  duringTraining || duringDuty

theorem reservePayProtectedApplies : reservePayProtected false true = true := by decide

example : reservePayProtected false true = true := by decide
example : reservePayProtected false false = false := by decide
```

</details>

> 第三十四条　区、县人民政府对违反本条例的单位和个人实施行政处罚，由区、县人民政府兵役机关会同有关部门具体办理。

[第 34 条 · 地方行政处罚办理 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方行政处罚办理。区县政府对违反条例的单位或个人实施处罚，由本级兵役机关会同有关部门办理。 -/
def districtReservePenaltyHandled (districtOrCountyPenalty violationOfRegulation : Bool) : Bool :=
  districtOrCountyPenalty && violationOfRegulation

theorem districtReservePenaltyHandledApplies : districtReservePenaltyHandled true true = true := by decide

example : districtReservePenaltyHandled true true = true := by decide
example : districtReservePenaltyHandled true false = false := by decide
```

</details>

> 第三十五条　当事人对区、县人民政府依照本条例做出的行政处罚决定不服的，可以依法向上一级人民政府申请行政复议，也可以依法向人民法院提起行政诉讼，逾期不申请行政复议、不提起诉讼，又不履行处罚决定的，做出行政处罚决定的机关可以申请人民法院强制执行。

[第 35 条 · 强制执行申请条件 · 查看 Lean 形式化](上海市民兵预备役工作条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强制执行申请条件。期限届满未申请复议、未提起诉讼又不履行处罚决定时，作出处罚的机关可申请法院强制执行。 -/
def reservePenaltyEnforcement (deadlinePassed reviewFiled suitFiled decisionPerformed : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !decisionPerformed

theorem reservePenaltyEnforcementApplies : reservePenaltyEnforcement true false false false = true := by decide

example : reservePenaltyEnforcement true false false false = true := by decide
example : reservePenaltyEnforcement true true false false = false := by decide
```

</details>

### [上海市民营经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e)

索引公布日 2025-09-25，施行日 2025-10-20。

> 第十四条　本市完善公共资源交易管理制度，加强公共资源交易平台建设，平等设立各类经济组织参与公共资源交易条件，优化交易服务流程，依法公开公共资源交易规则、流程、结果、监管和信用等信息，保障各类经济组织公平参与公共资源交易。
> 除法律、行政法规或者国家另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。

[第 14 条 · 第二款 · 查看 Lean 形式化](上海市民营经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。列入公共资源交易目录的项目，除法律、行政法规或者国家另有规定外，须依法在公共资源交易平台采用竞争性方式交易。 -/
def requiresCompetitivePlatform (listed lawException regulationException nationalException : Bool) : Bool :=
  listed && !(lawException || regulationException || nationalException)

theorem listed_project_without_exception_requires_competitive_platform :
    requiresCompetitivePlatform true false false false = true := rfl

example : requiresCompetitivePlatform true false false false = true := rfl

example : requiresCompetitivePlatform true false true false = false := rfl
```

</details>

> 第四十一条　鼓励民营经济组织深度融入全球创新网络，通过举办国际科技交流活动、共建联合实验室和研发基地、建立海外研发中心和孵化载体等方式，参与全球科技创新合作，提高科技创新的国际化水平。

[第 41 条 · 全文 · 查看 Lean 形式化](上海市民营经济促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。鼓励民营组织以法定列举途径参加全球科技合作。 -/
def privateInternationalInnovation41 (privateEconomyOrganization internationalExchange jointLabOrBase overseasResearchCenter incubation globalInnovation : Bool) : Bool := privateEconomyOrganization && (internationalExchange || jointLabOrBase || overseasResearchCenter || incubation) && globalInnovation
theorem privateInternationalInnovation41Positive : privateInternationalInnovation41 true false true false false true = true := rfl
example : privateInternationalInnovation41 true false true false false true = true := rfl
example : privateInternationalInnovation41 false false true false false true = false := rfl
```

</details>

> 第四十五条　本市依托中国（上海）国际贸易单一窗口，为民营经济组织开展国际贸易提供通关物流全流程电子化服务，提升贸易融资、信用保险、出口退税等业务便利化水平。

[第 45 条 · 全文 · 查看 Lean 形式化](上海市民营经济促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依托单一窗口为民营组织提供电子化通关物流服务。 -/
def privateTradeWindow45 (privateOrganization internationalTrade singleWindow paperlessCustomsLogistics : Bool) : Bool := privateOrganization && internationalTrade && singleWindow && paperlessCustomsLogistics
theorem privateTradeWindow45Positive : privateTradeWindow45 true true true true = true := rfl
example : privateTradeWindow45 true true true true = true := rfl
example : privateTradeWindow45 true true true false = false := rfl
```

</details>

> 第五十一条　民营经济组织中的中国共产党的组织和党员，按照中国共产党章程和有关党内法规开展党的活动，在促进民营经济组织健康发展中发挥党组织的政治引领作用和党员先锋模范作用。

[第 51 条 · 全文 · 查看 Lean 形式化](上海市民营经济促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。民营经济中党组织和党员依章程法规开展活动。 -/
def privatePartyOrganization51 (privateEconomyOrganization partyOrganization partyMember followsPartyRules : Bool) : Bool := privateEconomyOrganization && (partyOrganization || partyMember) && followsPartyRules
theorem privatePartyOrganization51Positive : privatePartyOrganization51 true false true true = true := rfl
example : privatePartyOrganization51 true false true true = true := rfl
example : privatePartyOrganization51 true false true false = false := rfl
```

</details>

### [上海市民防条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551)

索引公布日 2018-12-20，施行日 2019-01-01。

> 第二条　本条例所称的民防，是指政府动员和组织群众采取防空袭、抗灾救灾措施，实施救援行动，防范与减轻灾害危害的活动。

[第 2 条 · 民防定义中的抗灾救灾 · 查看 Lean 形式化](上海市民防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民防定义中的抗灾救灾。政府动员组织群众采取抗灾救灾措施或实施救援属于本条所列的民防活动。 -/
def article2DisasterReliefScope (governmentOrganized disasterRelief rescue : Bool) : Bool :=
  governmentOrganized && (disasterRelief || rescue)

theorem article2GovernmentOrganizedDisasterRelief (rescue : Bool) :
    article2DisasterReliefScope true true rescue = true := rfl

example : article2DisasterReliefScope true false true = true := rfl
example : article2DisasterReliefScope false true true = false := rfl
```

</details>

> 第四条　本市民防工作由上海市人民政府领导，其中人民防空工作由上海市人民政府和上海警备区领导。
> 区民防工作由区人民政府领导，其中人民防空工作由区人民政府和同级军事机关领导。

[第 4 条 · 一般民防工作领导职责 · 查看 Lean 形式化](上海市民防条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般民防工作领导职责。市、区的一般民防工作分别由本级人民政府领导。 -/
inductive CivilDefenceLevel where
  | city | district

inductive CivilDefenceCivilianAuthority where
  | shanghaiGovernment | districtGovernment
  deriving DecidableEq

def generalCivilDefenceLeader : CivilDefenceLevel → CivilDefenceCivilianAuthority
  | .city => .shanghaiGovernment
  | .district => .districtGovernment

theorem article4DifferentCivilDefenceLeaders :
    generalCivilDefenceLeader .city ≠ generalCivilDefenceLeader .district := by decide

example : generalCivilDefenceLeader .city = .shanghaiGovernment := rfl
example : generalCivilDefenceLeader .district ≠ .shanghaiGovernment := by decide
```

</details>

> 第十七条　民防通信、防空警报设施必须保持良好使用状态。
> 通信、广播、电视系统战时必须优先传递、发放防空警报信号。

[第 17 条 · 第十七条两类设施的状态要求 · 查看 Lean 形式化](上海市民防条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条两类设施的状态要求。只核对已查明用途和状态的单个设施，是否属于两类法定对象之一且未保持良好使用状态。类别、状态由外部给定，不涉及设施的技术条件。 -/
def conditionMissing (communications warning good : Bool) : Bool :=
  (communications || warning) && !good

theorem goodConditionExcludesBreach (communications warning : Bool) :
    conditionMissing communications warning true = false := by
  simp [conditionMissing]

theorem conditionMissingIff (communications warning good : Bool) :
    conditionMissing communications warning good = true ↔
      (communications = true ∨ warning = true) ∧ good = false := by
  simp [conditionMissing]

example : conditionMissing true false false = true := by decide
example : conditionMissing false true false = true := by decide
example : conditionMissing true true true = false := by decide
example : conditionMissing false false false = false := by decide
```

</details>

> 第二十六条　市或者区民防办应当会同本级计划、财政、审计以及其他有关部门平衡、监督、检查人民防空和抗灾救灾资金、物资的分配和使用情况。

[第 26 条 · 抗灾救灾资金和物资监督 · 查看 Lean 形式化](上海市民防条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抗灾救灾资金和物资监督。市或区民防办会同本级计划、财政、审计及其他有关部门平衡、监督、检查抗灾救灾资金和物资的分配和使用。 -/
def disasterReliefJointOversight (civilDefence planning finance audit otherRelevant : Bool) : Bool :=
  civilDefence && planning && finance && audit && otherRelevant

theorem article26DisasterReliefAuditParticipation (civilDefence planning finance otherRelevant : Bool) :
    disasterReliefJointOversight civilDefence planning finance false otherRelevant = false := by
  simp [disasterReliefJointOversight]

example : disasterReliefJointOversight true true true true true = true := rfl
example : disasterReliefJointOversight true true false true true = false := rfl
```

</details>

> 第三十三条　本条例所称的民防工程，仅指人民防空工程，包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
> 民防工程平时由投资者使用管理，收益归投资者所有。

[第 33 条 · 平时使用管理和收益归属 · 查看 Lean 形式化](上海市民防条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时使用管理和收益归属。民防工程平时由投资者使用管理，收益归投资者所有。 -/
inductive PeacetimeCivilDefenceInterest where
  | use | management | proceeds

inductive CivilDefenceInterestHolder where
  | investor | allocationOutsideModel
  deriving DecidableEq

def civilDefenceInterestHolder (peacetime : Bool)
    (_interest : PeacetimeCivilDefenceInterest) : CivilDefenceInterestHolder :=
  if peacetime then .investor else .allocationOutsideModel

theorem article33OrdinaryTimeProceeds :
    civilDefenceInterestHolder true .proceeds = .investor := rfl

example : civilDefenceInterestHolder true .management = .investor := rfl
example : civilDefenceInterestHolder false .use ≠ .investor := by decide
```

</details>

> 第三十五条　本市的地铁、隧道等地下交通干线以及地下的电站、水库、车库等地下公共基础设施的建设，应当兼顾防空需要。
> 前款规定的地下交通干线以及地下公共基础设施的规划审查和竣工验收，市或者区民防办应当参与。

[第 35 条 · 规划审查和竣工验收参与 · 查看 Lean 形式化](上海市民防条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划审查和竣工验收参与。相关地下交通干线和地下公共基础设施的规划审查、竣工验收应当有市或区民防办参与。 -/
inductive UndergroundInfrastructureCategory where
  | transportTrunk | publicInfrastructure | other

inductive InfrastructureReviewStage where
  | planningReview | completionAcceptance | other

def civilDefenceOfficeParticipation (facility : UndergroundInfrastructureCategory)
    (stage : InfrastructureReviewStage) : Bool :=
  match facility, stage with
  | .transportTrunk, .planningReview | .transportTrunk, .completionAcceptance
  | .publicInfrastructure, .planningReview | .publicInfrastructure, .completionAcceptance => true
  | _, _ => false

theorem article35CompletionParticipation :
    civilDefenceOfficeParticipation .transportTrunk .completionAcceptance = true ∧
    civilDefenceOfficeParticipation .publicInfrastructure .completionAcceptance = true :=
  ⟨rfl, rfl⟩

example : civilDefenceOfficeParticipation .publicInfrastructure .planningReview = true := rfl
example : civilDefenceOfficeParticipation .transportTrunk .other = false := rfl
```

</details>

> 第三十七条　结合民用建筑修建防空地下室的，规划管理部门在审批规划方案时，应当征求市或者区民防办的意见。

[第 37 条 · 审批规划方案时征求意见 · 查看 Lean 形式化](上海市民防条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审批规划方案时征求意见。涉及结合民用建筑修建防空地下室的规划方案，规划管理部门审批时应当征求市或区民防办意见。 -/
def requiresCivilDefenceConsultation (combinedBasement planningApproval : Bool) : Bool :=
  combinedBasement && planningApproval

theorem article37PlanningConsultationRequired :
    requiresCivilDefenceConsultation true true = true := rfl

example : requiresCivilDefenceConsultation true false = false := rfl
example : requiresCivilDefenceConsultation false true = false := rfl
```

</details>

### [上海市气象条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871)

索引公布日 2024-09-27，施行日 2024-11-01。

> 第四十条　本条例所称的地方气象事业包括为当地服务的气象设施建设和管理、气象预报预警、气象灾害防御、气象科学技术研究和知识普及、气候资源利用、公共气象数据开放和应用等。

[第 40 条 · 全文 · 查看 Lean 形式化](上海市气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地方气象事业覆盖服务当地的设施、预警、防灾、科研普及、气候资源及公共数据。 -/
def localMeteorologicalFunctions40 (servesLocalArea meteorologicalFacilities forecastWarnings disasterPrevention scienceAndEducation climateResources publicData : Bool) : Bool := servesLocalArea && (meteorologicalFacilities || forecastWarnings || disasterPrevention || scienceAndEducation || climateResources || publicData)
theorem localMeteorologicalFunctions40Positive : localMeteorologicalFunctions40 true false false false false false true = true := rfl
example : localMeteorologicalFunctions40 true false false false false false true = true := rfl
example : localMeteorologicalFunctions40 false false false false false false true = false := rfl
```

</details>

### [上海市水上搜寻救助条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9)

索引公布日 2021-09-28，施行日 2021-10-01。

> 第十八条　市、区人民政府及有关部门确因水上搜救需要，可以依法征用单位和个人的财产。被征用的财产在使用完毕或者水上搜救结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当给予补偿。

[第 18 条 · 被征用财产的返还时点 · 查看 Lean 形式化](上海市水上搜寻救助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被征用财产的返还时点。被征用的财产在使用完毕或者水上搜救结束后，应当及时返还。 -/
def promptReturnDue (requisitioned useComplete rescueEnded : Bool) : Bool :=
  requisitioned && (useComplete || rescueEnded)

theorem completedUseTriggersReturn (rescueEnded : Bool) :
    promptReturnDue true true rescueEnded = true := rfl

example : promptReturnDue true false true = true := rfl
example : promptReturnDue true false false = false := rfl
example : promptReturnDue false true true = false := rfl
```

</details>

### [上海市水产养殖保护规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127)

索引公布日 2018-12-20，施行日 2019-01-01。

> 第十二条　在渔业水域内设置渔箔、渔簖等生产设施，不得影响引水、排水和航道畅通。

[第 12 条 · 渔业水域中设置生产设施 · 查看 Lean 形式化](上海市水产养殖保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔业水域中设置生产设施。设置渔箔、渔簖等设施时不得影响引水、排水或航道畅通。 -/
def facilityRespectsWaterway (affectsIntake affectsDrainage affectsNavigation : Bool) : Prop :=
  affectsIntake = false ∧ affectsDrainage = false ∧ affectsNavigation = false

theorem navigationImpactViolates (affectsIntake affectsDrainage : Bool) :
    ¬ facilityRespectsWaterway affectsIntake affectsDrainage true := by
  intro h
  cases h.2.2

example : facilityRespectsWaterway false false false := by
  unfold facilityRespectsWaterway
  decide
example : ¬ facilityRespectsWaterway false true false := by
  unfold facilityRespectsWaterway
  decide
```

</details>

> 第二十条　各级渔政监督管理机构的渔政检查员，由市渔政监督管理机构统一考核，发给渔政检查员证。
> 渔政检查员在执行任务时，必须统一标志，出示渔政检查员证件，秉公执法。被检查的单位和个人应服从检查。

[第 20 条 · 渔政检查员执行任务 · 查看 Lean 形式化](上海市水产养殖保护规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔政检查员执行任务。执行任务时须统一标志、出示检查员证件，并秉公执法。 -/
def inspectionMeetsDuties (uniformMark showsCredential impartial : Bool) : Prop :=
  uniformMark = true ∧ showsCredential = true ∧ impartial = true

theorem missingCredentialViolates (uniformMark impartial : Bool) :
    ¬ inspectionMeetsDuties uniformMark false impartial := by
  intro h
  cases h.2.1

example : inspectionMeetsDuties true true true := by unfold inspectionMeetsDuties; decide
example : ¬ inspectionMeetsDuties false true true := by unfold inspectionMeetsDuties; decide
```

</details>

### [上海市法律援助若干规定](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a)

索引公布日 2025-09-25，施行日 2025-12-01。

> 第七条　本市加强与长江三角洲区域相关省法律援助交流合作，鼓励和支持法律援助机构在信息互通、资源共享、人员培训、宣传教育、异地就近申请、案件移送和办理、质量评估等方面深化区域协作，提高法律援助办理效率和服务水平。

[第 7 条 · 全文 · 查看 Lean 形式化](上海市法律援助若干规定.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。长三角法援机构开展跨区域信息资源、申请移送和质量评估协作。 -/
def legalAidRegionalCooperation7 (yangtzeRiverDeltaJurisdiction legalAidInstitution informationResources trainingPublicity crossRegionApplication caseTransfer qualityAssessment : Bool) : Bool := yangtzeRiverDeltaJurisdiction && legalAidInstitution && (informationResources || trainingPublicity || crossRegionApplication || caseTransfer || qualityAssessment)
theorem legalAidRegionalCooperation7Positive : legalAidRegionalCooperation7 true true false false false false true = true := rfl
example : legalAidRegionalCooperation7 true true false false false false true = true := rfl
example : legalAidRegionalCooperation7 false true false false false false true = false := rfl
```

</details>

> 第十三条　对于诉讼事项的法律援助申请，由办理案件的公安机关、人民检察院、一审人民法院所在地的区法律援助机构受理。对非诉讼事项的法律援助申请，由争议处理机关所在地或者事由发生地的区法律援助机构受理。
> 申请人就同一事项向两个以上有权受理的法律援助机构提出申请的，由最先收到申请的法律援助机构受理。
> 法律援助机构之间因受理发生争议的，由市司法行政部门确定的法律援助机构受理。

[第 13 条 · 同一事项多机构受理及受理争议 · 查看 Lean 形式化](上海市法律援助若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一事项多机构受理及受理争议。同一事项向两个以上有权机构申请且无受理争议时，由最先收到申请的机构受理。有受理争议时，由市司法行政部门确定的机构受理。 -/
inductive IntakeBasis where
  | municipalDesignation
  | earliestReceipt
  | ordinaryJurisdiction
  deriving DecidableEq

def intakeBasis (sameMatter intakeDisputed : Bool) (authorizedAgencyCount : Nat) :
    IntakeBasis :=
  if intakeDisputed then .municipalDesignation
  else if sameMatter && decide (2 ≤ authorizedAgencyCount) then .earliestReceipt
  else .ordinaryJurisdiction

theorem intakeDisputeUsesMunicipalDesignation (authorizedAgencyCount : Nat) :
    intakeBasis true true authorizedAgencyCount = .municipalDesignation := by
  rfl

example : intakeBasis true false 2 = .earliestReceipt := by decide
example : intakeBasis true false 1 = .ordinaryJurisdiction := by decide
example : intakeBasis false false 2 = .ordinaryJurisdiction := by decide
```

</details>

### [上海市消防条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第三十六条　居民聚居区、大型商业区、党政机关、学校、铁路干线、名胜古迹、风景游览区以及其他重要场所周边，在国家规定的距离范围内不得新建、改建、扩建易燃易爆危险物品的生产设施或者储存场所。已经建成的易燃易爆危险物品的生产设施或者储存场所周边，在国家规定的距离范围内不得建造居民聚居区、大型商业区。

[第 36 条 · 行政选址 · 查看 Lean 形式化](上海市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政选址。国家规定距离内禁止在重要场所周边增建所列危险设施或在既有危险设施周边建聚居和大型商业区。 -/
def hazardSitePlanningBar36 (withinNationalDistance importantSite newAlteredExpandedHazardFacility existingHazardFacility newResidentialOrLargeCommercial : Bool) : Bool := withinNationalDistance && ((importantSite && newAlteredExpandedHazardFacility) || (existingHazardFacility && newResidentialOrLargeCommercial))
theorem hazardSitePlanningBar36Positive : hazardSitePlanningBar36 true false false true true = true := rfl
example : hazardSitePlanningBar36 true false false true true = true := rfl
example : hazardSitePlanningBar36 false false false true true = false := rfl
```

</details>

> 第四十一条　人民防空工程、普通地下建筑物、地铁、地下通道等地下空间的产权人、物业管理单位或者使用人应当遵守国家和本市有关地下空间消防安全的管理规定。

[第 41 条 · 全文 · 查看 Lean 形式化](上海市消防条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地下空间产权人、物业管理单位、使用人须遵守消防管理规则。 -/
def undergroundFireDuty41 (undergroundSpace owner propertyManager user compliesFireRules : Bool) : Bool := undergroundSpace && (owner || propertyManager || user) && compliesFireRules
theorem undergroundFireDuty41Positive : undergroundFireDuty41 true false true false true = true := rfl
example : undergroundFireDuty41 true false true false true = true := rfl
example : undergroundFireDuty41 false false true false true = false := rfl
```

</details>

### [上海市清真食品管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05)

国家库快照版本 4028abcc612777930161285bb6e51b05。

> 第十八条　生产、经营清真食品的，应当在其字号、招牌和食品的名称、包装上显著标明"清真"两字，并可以标有清真含义的符号。
> 未取得清真标志牌的，不得在其字号、招牌和食品的名称、包装上使用"清真"两字或者标有清真含义的符号。

[第 18 条 · 第二款 · 查看 Lean 形式化](上海市清真食品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。无标志牌不得在字号招牌和名称包装使用清真字样或符号。 -/
def halalMarkRestriction18 (commercialFoodLabel obtainedHalalPlaque halalWords halalSymbol : Bool) : Bool := commercialFoodLabel && !obtainedHalalPlaque && (halalWords || halalSymbol)
theorem halalMarkRestriction18Positive : halalMarkRestriction18 true false false true = true := rfl
example : halalMarkRestriction18 true false false true = true := rfl
example : halalMarkRestriction18 true true false true = false := rfl
```

</details>

### [上海市漕河泾新兴技术开发区条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第八条　上海市漕河泾新兴技术开发区发展总公司（以下简称开发区总公司）根据本条例和经批准的开发区发展规划，从事开发区的相关工作。

[第 8 条 · 全文 · 查看 Lean 形式化](上海市漕河泾新兴技术开发区条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。漕河泾开发区总公司依据获批规划在开发区开展相关工作。 -/
def developmentCompanyMandate8 (namedDevelopmentCompany approvedDevelopmentPlan developmentZoneWork : Bool) : Bool := namedDevelopmentCompany && approvedDevelopmentPlan && developmentZoneWork
theorem developmentCompanyMandate8Positive : developmentCompanyMandate8 true true true = true := rfl
example : developmentCompanyMandate8 true true true = true := rfl
example : developmentCompanyMandate8 true false true = false := rfl
```

</details>

> 第十三条　开发区内一切单位必须遵守国家和本市环境保护的法律、法规，并根据开发区的环境质量和污染物排放等标准，控制污染，处理和处置固体废弃物及有毒物质。
> 开发区内的一切项目必须是无污染或少污染的项目，并且必须实行防治环境污染的配套设施与主体工程同时设计、同时施工、同时投入使用的原则。
> 开发区内的企业事业单位，应当优先使用清洁能源。

[第 13 条 · 开发区内项目的污染程度及配套设施同步要求 · 查看 Lean 形式化](上海市漕河泾新兴技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区内项目的污染程度及配套设施同步要求。无污染或少污染的项目还须满足防治环境污染配套设施与主体工程同时设计、施工及投入使用。 -/
def projectRequirementsMet (noPollution lowPollution designedTogether builtTogether commissionedTogether : Bool) : Bool :=
  (noPollution || lowPollution) && designedTogether && builtTogether && commissionedTogether

theorem unsynchronizedCommissioningFails (noPollution lowPollution designedTogether builtTogether : Bool) :
    projectRequirementsMet noPollution lowPollution designedTogether builtTogether false = false := by
  simp [projectRequirementsMet]

example : projectRequirementsMet false true true true true = true := by decide
example : projectRequirementsMet true false true false true = false := by decide
```

</details>

### [上海市烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8)

国家库快照版本 4028abcc612777930161285b73ac1ac8。

> 第八条　烟花爆竹相关行业协会应当加强行业自律管理，组织制定并公布行业自律管理制度，引导烟花爆竹经营者依法经营，宣传禁止燃放烟花爆竹相关规定以及安全燃放知识，开展烟花爆竹安全教育培训。

[第 8 条 · 行政自律部分 · 查看 Lean 形式化](上海市烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政自律部分。协会组织并公布自律制度，引导依法经营并宣传禁放规定。 -/
def associationCompliance8 (industryAssociation publishesSelfDiscipline guidesLawfulBusiness publicizesRestrictions : Bool) : Bool := industryAssociation && publishesSelfDiscipline && guidesLawfulBusiness && publicizesRestrictions
theorem associationCompliance8Positive : associationCompliance8 true true true true = true := rfl
example : associationCompliance8 true true true true = true := rfl
example : associationCompliance8 true false true true = false := rfl
```

</details>

> 第十一条　违法经营、储存、运输、燃放烟花爆竹的有关信息，纳入本市公共信用信息服务平台。

[第 11 条 · 全文 · 查看 Lean 形式化](上海市烟花爆竹安全管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。违法经营储运燃放失信信息纳入市公共信用平台。 -/
def fireworksCreditRecords11 (unlawful business storage transportation discharge cityCreditPlatform : Bool) : Bool := unlawful && (business || storage || transportation || discharge) && cityCreditPlatform
theorem fireworksCreditRecords11Positive : fireworksCreditRecords11 true false true false true true = true := rfl
example : fireworksCreditRecords11 true false true false true true = true := rfl
example : fireworksCreditRecords11 false false true false true true = false := rfl
```

</details>

> 第十六条　除准许经营烟花爆竹的批发企业、零售经营者和燃放作业单位外，禁止其他单位和个人以经营为目的储存烟花爆竹。
> 禁止烟花爆竹零售经营者在经营场所以外储存烟花爆竹。

[第 16 条 · 全文 · 查看 Lean 形式化](上海市烟花爆竹安全管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。无准许主体不得经营性储存，零售者不得在经营场所之外储存。 -/
def commercialStorageBar16 (businessPurpose authorizedWholesale authorizedRetail dischargeOperator retailSeller outsideBusinessSite : Bool) : Bool := (businessPurpose && !(authorizedWholesale || authorizedRetail || dischargeOperator)) || (retailSeller && outsideBusinessSite)
theorem commercialStorageBar16Positive : commercialStorageBar16 true false false false false false = true := rfl
example : commercialStorageBar16 true false false false false false = true := rfl
example : commercialStorageBar16 true true false false false false = false := rfl
```

</details>

> 第二十条　禁止在外环线以内区域燃放烟花爆竹。
> 禁止在外环线以外区域的下列场所燃放烟花爆竹：
> （一）国家机关驻地；
> （二）文物保护单位；
> （三）车站、码头、机场等交通枢纽，轨道交通设施以及铁路线路安全保护区内；
> （四）易燃易爆危险物品生产、经营、储存单位；
> （五）输变电、燃气、燃油等能源设施安全保护区内；
> （六）医疗机构、幼儿园、学校、养老机构；
> （七）商场、集贸市场、公共文化设施、宗教活动场所等人员密集场所；
> （八）区、县人民政府划定并公布的其他区域、场所。
> 禁止燃放烟花爆竹的场所应当设置禁放警示标识，并做好安全提示和防范工作。

[第 20 条 · 行政区域与警示标识 · 查看 Lean 形式化](上海市烟花爆竹安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域与警示标识。外环以内及外环外所列场所禁止燃放，禁放场所须设警示标识并进行安全提示。 -/
def warningSignDuty20 (insideOuterRing outsideOuterRing listedSite signsPosted safetyReminder : Bool) : Bool := (insideOuterRing || (outsideOuterRing && listedSite)) && signsPosted && safetyReminder
theorem warningSignDuty20Positive : warningSignDuty20 false true true true true = true := rfl
example : warningSignDuty20 false true true true true = true := rfl
example : warningSignDuty20 false true false true true = false := rfl
```

</details>

> 第二十九条　对没收的非法烟花爆竹以及烟花爆竹经营单位弃置的废旧烟花爆竹，由公安部门就地封存并组织销毁、处置。

[第 29 条 · 行政主管主体 · 查看 Lean 形式化](上海市烟花爆竹安全管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政主管主体。没收物和经营单位弃置品由公安机关负责封存及组织处置。 -/
def policeAdministrativeCustody29 (police confiscatedIllegalFireworks abandonedByOperator : Bool) : Bool := police && (confiscatedIllegalFireworks || abandonedByOperator)
theorem policeAdministrativeCustody29Positive : policeAdministrativeCustody29 true false true = true := rfl
example : policeAdministrativeCustody29 true false true = true := rfl
example : policeAdministrativeCustody29 false false true = false := rfl
```

</details>

### [上海市爱国卫生与健康促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b)

索引公布日 2023-09-26，施行日 2023-11-01。

> 第五十条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传播给人的鼠、蚊、蝇、蟑等有害生物。

[第 50 条 · 全文 · 查看 Lean 形式化](上海市爱国卫生与健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。病媒生物指能把病原体从人或其他动物传给人的有害生物。 -/
def harmfulVectorDefinition50 (harmfulOrganism humanOrigin otherAnimalOrigin transmitsPathogen humanRecipient : Bool) : Bool := harmfulOrganism && (humanOrigin || otherAnimalOrigin) && transmitsPathogen && humanRecipient
theorem harmfulVectorDefinition50Positive : harmfulVectorDefinition50 true false true true true = true := rfl
example : harmfulVectorDefinition50 true false true true true = true := rfl
example : harmfulVectorDefinition50 true false true true false = false := rfl
```

</details>

### [上海市献血条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc)

索引公布日 2021-11-25，施行日 2021-12-01。

> 第一条　为保证本市医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进社会主义物质文明和精神文明建设，根据《中华人民共和国献血法》和其他法律、行政法规的规定，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的与依据 · 查看 Lean 形式化](上海市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与依据。条例根据献血法和其他法律、行政法规制定，并结合本市实际情况。 -/
inductive DonationBasis where
  | nationalDonationLaw
  | localCircumstances

def isNamedDonationBasis : DonationBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem DonationNamed : isNamedDonationBasis .nationalDonationLaw = true := by decide

example : isNamedDonationBasis .nationalDonationLaw = true := by decide
example : isNamedDonationBasis .localCircumstances = false := by decide
```

</details>

> 第八条　市和区卫生健康部门设立的血液管理机构，承担管辖范围内献血、采血、供血和医疗临床用血的日常管理工作。

[第 8 条 · 日常管理机构职责 · 查看 Lean 形式化](上海市献血条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常管理机构职责。市、区卫生健康部门设立的血液管理机构承担管辖范围内的日常管理。 -/
def bloodManagementJurisdiction (designatedManagementInstitution withinJurisdiction dailyManagement : Bool) : Bool :=
  designatedManagementInstitution && withinJurisdiction && dailyManagement

theorem bloodManagementJurisdictionApplies : bloodManagementJurisdiction true true true = true := by decide

example : bloodManagementJurisdiction true true true = true := by decide
example : bloodManagementJurisdiction true false true = false := by decide
```

</details>

> 第十条　本市各级红十字会依法参与推动献血工作。

[第 10 条 · 红十字会参与 · 查看 Lean 形式化](上海市献血条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红十字会参与。本市各级红十字会依法参与推动献血工作。 -/
def redCrossDonationParticipation (localRedCross promotingDonation : Bool) : Bool :=
  localRedCross && promotingDonation

theorem redCrossDonationParticipationApplies : redCrossDonationParticipation true true = true := by decide

example : redCrossDonationParticipation true true = true := by decide
example : redCrossDonationParticipation false true = false := by decide
```

</details>

> 第十一条　市卫生健康部门根据全市的医疗临床用血需求量和适龄公民人数，拟订本市年度献血计划，报市人民政府批准后下达至区人民政府。
> 区卫生健康部门根据市人民政府下达的年度献血计划，拟订本区的年度献血实施计划，报同级人民政府批准后，下达至各单位（包括中央和外省、市、自治区在本市的单位，下同）和乡、镇人民政府、街道办事处。

[第 11 条 · 年度计划批准和下达 · 查看 Lean 形式化](上海市献血条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划批准和下达。市级计划和区级实施计划均须报同级政府批准后下达。 -/
def annualDonationPlanRelease (annualPlan approvedBySameLevel : Bool) : Bool :=
  annualPlan && approvedBySameLevel

theorem annualDonationPlanReleaseApplies : annualDonationPlanRelease true true = true := by decide

example : annualDonationPlanRelease true true = true := by decide
example : annualDonationPlanRelease true false = false := by decide
```

</details>

> 第二十条　本市实行采血、供血许可制度。
> 未经市卫生健康部门批准，任何单位和个人不得从事采血、供血活动。

[第 20 条 · 采供血行政许可 · 查看 Lean 形式化](上海市献血条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采供血行政许可。从事采血或供血须经市卫生健康部门批准。 -/
def bloodActivityBarredForNoLicense (collectsBlood suppliesBlood approvedByCityHealth : Bool) : Bool :=
  (collectsBlood || suppliesBlood) && !approvedByCityHealth

theorem bloodActivityBarredForNoLicenseApplies : bloodActivityBarredForNoLicense true false false = true := by decide

example : bloodActivityBarredForNoLicense true false false = true := by decide
example : bloodActivityBarredForNoLicense true false true = false := by decide
```

</details>

> 第二十一条　采供血机构是不以营利为目的的公益性组织。
> 设置采供血机构，必须向市卫生健康部门提出申请，由市卫生健康部门按照国家有关规定审批。对符合执业条件的，发给采供血机构执业许可证。
> 采供血机构必须按照采供血机构执业许可证核定的执业范围从事采血、供血活动，并为献血者提供各种安全、卫生、便利的条件。采供血机构在执业场所以外设置采血点或者配备流动采血车，应当报市卫生健康部门备案。

[第 21 条 · 场外安排备案 · 查看 Lean 形式化](上海市献血条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场外安排备案。采供血机构在执业场所以外设置采血点或配备流动采血车，须向市卫生健康部门备案。 -/
def offsiteFilingRequired (licensedInstitution offsite collectionPoint mobileVehicle : Bool) : Bool :=
  licensedInstitution && offsite && (collectionPoint || mobileVehicle)

theorem offsiteFilingRequiredApplies : offsiteFilingRequired true true false true = true := by decide

example : offsiteFilingRequired true true false true = true := by decide
example : offsiteFilingRequired true false true false = false := by decide
```

</details>

> 第二十二条　采供血机构采血时应当核对献血公民的有效身份证件和献血健康检查合格证明。
> 采供血机构采集血液必须严格遵守有关操作规程和制度，采血必须由具有采血资格的医务人员进行，并使用符合国家标准的一次性采血器材，用后必须销毁。
> 采供血机构应当根据国家和本市规定的标准，保证血液质量。采供血机构对采集的血液必须进行检测，未经检测或者检测不合格的血液，不得向医疗机构提供；对血液的检测、分离、包装、储存、运输，必须符合国家规定的卫生标准和要求。
> 采供血机构应当按照市血液管理机构批准的医疗临床用血计划，及时向医疗机构供血。

[第 22 条 · 证件与证明的核对 · 查看 Lean 形式化](上海市献血条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件与证明的核对。采血时须核对献血人的有效身份证件与健康检查合格证明。 -/
def donorDocumentChecksComplete (validIdentityChecked healthCertificateChecked : Bool) : Bool :=
  validIdentityChecked && healthCertificateChecked

theorem donorDocumentChecksCompleteApplies : donorDocumentChecksComplete true true = true := by decide

example : donorDocumentChecksComplete true true = true := by decide
example : donorDocumentChecksComplete true false = false := by decide
```

</details>

> 第二十三条　采供血机构无法及时提供急救所需血液的，必须向市卫生健康部门报告。实施急救的医疗机构可以临时采集血液，但必须严格遵守采血操作规程和制度，确保采血、用血安全。

[第 23 条 · 急救供血情况报告 · 查看 Lean 形式化](上海市献血条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救供血情况报告。采供血机构无法及时提供急救所需血液时须向市卫生健康部门报告。 -/
def emergencySupplyReportRequired (neededForEmergency timelySupplyPossible : Bool) : Bool :=
  neededForEmergency && !timelySupplyPossible

theorem emergencySupplyReportRequiredApplies : emergencySupplyReportRequired true false = true := by decide

example : emergencySupplyReportRequired true false = true := by decide
example : emergencySupplyReportRequired true true = false := by decide
```

</details>

> 第二十四条　无偿献血的血液必须用于临床，不得买卖。采供血机构和医疗机构不得将无偿献血的血液出售给单采血浆站或者血液制品生产单位。

[第 24 条 · 无偿献血血液禁止买卖 · 查看 Lean 形式化](上海市献血条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血血液禁止买卖。涉及无偿献血血液的买卖属于本条禁止行为。 -/
def donatedBloodSaleForbidden (voluntaryDonation sale : Bool) : Bool :=
  voluntaryDonation && sale

theorem donatedBloodSaleForbiddenApplies : donatedBloodSaleForbidden true true = true := by decide

example : donatedBloodSaleForbidden true true = true := by decide
example : donatedBloodSaleForbidden true false = false := by decide
```

</details>

> 第二十六条　公民医疗临床用血时，医疗机构按照国家规定的标准收取用于血液的采集、储存、分离、检验等费用。
> 本市献血者及其近亲属、配偶的父母按照下列规定，减免上款规定的费用：
> （一）本市献血者自献血之日起五年内医疗临床用血的，按献血量的五倍免费用血；自献血之日起五年后医疗临床用血的，按献血量等量免费用血；
> （二）本市献血者自献血之日起五年内，其近亲属、配偶的父母需要医疗临床用血的，按献血量等量免费用血。

[第 26 条 · 费用减免额度 · 查看 Lean 形式化](上海市献血条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用减免额度。五年内本市献血者按五倍献血量，五年后按等量。五年内其近亲属、配偶父母按等量。 -/
inductive BloodFeeRecipient where
  | donor
  | closeRelativeOrSpousesParent
  | other

def bloodFeeAllowance (recipient : BloodFeeRecipient)
    (withinFiveYears : Bool) (donationAmount : Nat) : Nat :=
  match recipient, withinFiveYears with
  | .donor, true => 5 * donationAmount
  | .donor, false | .closeRelativeOrSpousesParent, true => donationAmount
  | _, _ => 0

theorem donorWithinFiveYearsAllowance (amount : Nat) :
    bloodFeeAllowance .donor true amount = 5 * amount := rfl

example : bloodFeeAllowance .closeRelativeOrSpousesParent true 2 = 2 := by decide
example : bloodFeeAllowance .closeRelativeOrSpousesParent false 2 = 0 := by decide
```

</details>

> 第四十条　本条例施行前在本市无偿献血的公民，本人需要医疗临床用血的，按照本条例的规定减免相关费用。

[第 40 条 · 施行前的无偿献血 · 查看 Lean 形式化](上海市献血条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行前的无偿献血。施行前在本市无偿献血的公民本人需要临床用血时，依据本条例减免费用。 -/
def priorDonationFeeRule (priorToStart localVoluntaryDonation donorNeedsClinicalBlood : Bool) : Bool :=
  priorToStart && localVoluntaryDonation && donorNeedsClinicalBlood

theorem priorDonationFeeRuleApplies : priorDonationFeeRule true true true = true := by decide

example : priorDonationFeeRule true true true = true := by decide
example : priorDonationFeeRule true false true = false := by decide
```

</details>

### [上海市环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c)

索引公布日 2022-07-21，施行日 2022-08-01。

> 第九条　本市加强环境治理数字化建设，依托"一网通办""一网统管"平台，运用大数据、物联网、人工智能等现代信息技术，加强环境监管等信息的归集、共享和应用，提升环境治理智能化水平。

[第 9 条 · 全文 · 查看 Lean 形式化](上海市环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市依托政务平台归集、共享和应用环境监管信息。 -/
def environmentDigitalGovernance9 (cityGovernance governmentPlatform informationCollection informationSharing enabledUse : Bool) : Bool := cityGovernance && governmentPlatform && informationCollection && informationSharing && enabledUse
theorem environmentDigitalGovernance9Positive : environmentDigitalGovernance9 true true true true true = true := rfl
example : environmentDigitalGovernance9 true true true true true = true := rfl
example : environmentDigitalGovernance9 true true true false true = false := rfl
```

</details>

> 第五十九条　本市加强对用于环境污染治理和生态环境保护的微生物菌剂的环境安全管理。
> 微生物菌剂提供单位应当对所提供的微生物菌剂进行环境安全评价。开展环境安全评价的单位，应当具备微生物分类鉴定、特性检测和环境保护研究或者评价的能力，并根据有关技术导则进行评价。微生物菌剂应用单位应当使用通过环境安全评价的微生物菌剂。

[第 59 条 · 评价合规门槛 · 查看 Lean 形式化](上海市环境保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评价合规门槛。应用单位须使用通过环境安全评价的微生物菌剂。 -/
def environmentAssessmentGate59 (applicationUnit remediationProduct passedEnvironmentalSafetyAssessment : Bool) : Bool := applicationUnit && remediationProduct && passedEnvironmentalSafetyAssessment
theorem environmentAssessmentGate59Positive : environmentAssessmentGate59 true true true = true := rfl
example : environmentAssessmentGate59 true true true = true := rfl
example : environmentAssessmentGate59 true true false = false := rfl
```

</details>

### [上海市知识产权保护条例](https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543)

索引公布日 2020-12-30，施行日 2021-03-01。

> 第三十八条　本市推动建立知识产权合规性承诺制度。参加政府采购和招标投标、政府资金扶持、参评奖项等活动的，应当向有关主管部门提交不存在侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
> 鼓励自然人、法人和非法人组织在合同中约定知识产权合规性承诺的内容以及相应的违约责任。

[第 38 条 · 所列活动的知识产权书面承诺及协议约定 · 查看 Lean 形式化](上海市知识产权保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列活动的知识产权书面承诺及协议约定。参加政府采购和招标投标、政府资金扶持、参评奖项活动，应向主管部门提交不存在侵权的书面承诺；签订协议时还应约定违背承诺的责任。 -/
def meetsListedActivityCommitment
    (writtenPromiseSubmitted agreementSigned liabilitySpecified : Bool) : Bool :=
  writtenPromiseSubmitted && (!agreementSigned || liabilitySpecified)

theorem submittedPromiseLeavesAgreementCondition (liabilitySpecified : Bool) :
    meetsListedActivityCommitment true false liabilitySpecified = true ∧
    meetsListedActivityCommitment true true liabilitySpecified = liabilitySpecified := by
  simp [meetsListedActivityCommitment]

example : meetsListedActivityCommitment true true true = true := by decide
example : meetsListedActivityCommitment true true false = false := by decide
example : meetsListedActivityCommitment false false false = false := by decide
```

</details>

### [上海市社会信用条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97)

索引公布日 2017-06-23，施行日 2017-10-01。

> 第十二条　市公共信用信息服务平台是本市社会信用体系建设的基础平台，承担信用信息互联互通的枢纽作用，对接国家信用信息共享平台和其他省（自治区、直辖市）信用信息平台，做好公共信用信息共享、发布和服务工作。

[第 12 条 · 全文 · 查看 Lean 形式化](上海市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市信用平台对接国家及异地平台并承担共享发布服务。 -/
def municipalCreditPlatform12 (cityCreditPlatform connectsNational connectsOtherRegions providesSharingPublicationServices : Bool) : Bool := cityCreditPlatform && connectsNational && connectsOtherRegions && providesSharingPublicationServices
theorem municipalCreditPlatform12Positive : municipalCreditPlatform12 true true true true = true := rfl
example : municipalCreditPlatform12 true true true true = true := rfl
example : municipalCreditPlatform12 true false true true = false := rfl
```

</details>

### [上海市社会救助条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第九条　本市对最低生活保障家庭、最低生活保障边缘家庭、刚性支出困难家庭、特困人员、自然灾害受灾人员和临时救助对象，根据其家庭经济状况或者实际困难，分类给予相应的社会救助。

[第 9 条 · 全文 · 查看 Lean 形式化](上海市社会救助条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。对列举对象依家庭经济状况或实际困难分类救助。 -/
def socialAssistanceClassification9 (listedEligibleGroup householdEconomicCircumstances actualHardship tailoredAid : Bool) : Bool := listedEligibleGroup && (householdEconomicCircumstances || actualHardship) && tailoredAid
theorem socialAssistanceClassification9Positive : socialAssistanceClassification9 true false true true = true := rfl
example : socialAssistanceClassification9 true false true true = true := rfl
example : socialAssistanceClassification9 true false false true = false := rfl
```

</details>

> 第十二条　刚性支出困难家庭，是指具有下列情形之一，且在本市共同生活的家庭成员年人均可支配收入低于本市上年度全市居民人均可支配收入、家庭财产符合本市最低生活保障边缘家庭申请专项救助财产标准规定的本市户籍家庭：
> （一）家庭可支配收入扣除医疗、教育费用等必需支出后，在本市共同生活的家庭成员月人均可支配收入低于本市最低生活保障标准的；
> （二）家庭年医疗费用支出在家庭年可支配收入中的占比达到或者超过规定比例的。

[第 12 条 · 刚性支出困难家庭的认定条件 · 查看 Lean 形式化](上海市社会救助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刚性支出困难家庭的认定条件。本市户籍家庭须同时满足年人均收入严格低于参照值、财产符合标准，并具备扣除必需支出后月人均收入低于低保标准或年医疗支出占比达到规定比例两种情形之一。 -/
def rigidExpenseHardship (localRegistration assetsMeet medicalRatioMeets : Bool)
    (annualPerPerson annualReference : Nat) (netMonthlyPerPerson minimumLiving : Int) : Bool :=
  localRegistration && assetsMeet && decide (annualPerPerson < annualReference) &&
    (decide (netMonthlyPerPerson < minimumLiving) || medicalRatioMeets)

theorem annualIncomeAtThresholdDoesNotQualify (annualReference : Nat)
    (netMonthlyPerPerson minimumLiving : Int) :
    rigidExpenseHardship true true true annualReference annualReference
      netMonthlyPerPerson minimumLiving = false := by
  simp [rigidExpenseHardship]

example : rigidExpenseHardship true true false 19 20 4 5 = true := by decide
example : rigidExpenseHardship true true true 19 20 5 5 = true := by decide
example : rigidExpenseHardship true true false 19 20 5 5 = false := by decide
```

</details>

### [上海市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c)

索引公布日 2018-05-24，施行日 2018-06-01。

> 第四条　社会治安综合治理坚持惩治与预防违法犯罪相结合和专门机关工作与群防群治相结合的方针，实行谁主管谁负责和属地管理的原则。

[第 4 条 · 行政原则 · 查看 Lean 形式化](上海市社会治安综合治理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政原则。治安综合治理结合预防惩治及公众参与，并实行主管负责、属地管理。 -/
def socialGovernancePrinciples4 (combinesPreventionAndEnforcement agenciesAndPublicParticipate competentAuthorityResponsible territorialManagement : Bool) : Bool := combinesPreventionAndEnforcement && agenciesAndPublicParticipate && competentAuthorityResponsible && territorialManagement
theorem socialGovernancePrinciples4Positive : socialGovernancePrinciples4 true true true true = true := rfl
example : socialGovernancePrinciples4 true true true true = true := rfl
example : socialGovernancePrinciples4 true true true false = false := rfl
```

</details>

> 第十条　市和区综治委可以根据需要在治安情况复杂或者跨行政区划的重要区域，建立特定区域综治委，组织、协调该地区的社会治安综合治理工作。
> 区设立特定区域综治委应当报市综治委备案。

[第 10 条 · 特定区域综治委的设立和备案 · 查看 Lean 形式化](上海市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定区域综治委的设立和备案。市和区综治委可以根据需要在治安情况复杂或者跨行政区划的重要区域设立特定区域综治委；区设立的应报市综治委备案。 -/
def mayEstablishAreaCommittee
    (needed complex crossBoundary important : Bool) : Bool :=
  needed && important && (complex || crossBoundary)

def mustFileWithMunicipalCommittee (establishedByDistrict : Bool) : Bool :=
  establishedByDistrict

theorem importantCrossBoundaryAreaQualifies (complex : Bool) :
    mayEstablishAreaCommittee true complex true true = true := by
  cases complex <;> rfl

example : mayEstablishAreaCommittee true true false true = true := rfl
example : mayEstablishAreaCommittee true false true false = false := rfl
example : mustFileWithMunicipalCommittee true = true := rfl
example : mustFileWithMunicipalCommittee false = false := rfl
```

</details>

### [上海市禁毒条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00)

索引公布日 2022-02-18，施行日 2022-03-01。

> 第三条　禁毒工作贯彻预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。

[第 3 条 · 工作机制 · 查看 Lean 形式化](上海市禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制。禁毒工作实行政府统一领导、部门各负其责、社会广泛参与。 -/
def meetsGovernanceStructure3 (governmentLeadership departmentalResponsibility broadParticipation : Bool) : Bool :=
  governmentLeadership && departmentalResponsibility && broadParticipation

theorem meetsGovernanceStructure3Positive : meetsGovernanceStructure3 true true true = true := rfl
example : meetsGovernanceStructure3 true true true = true := rfl
example : meetsGovernanceStructure3 true true false = false := rfl
```

</details>

> 第十六条　本市鼓励村民委员会、居民委员会开展公益性的禁毒宣传活动，在村规民约、居民公约中明确禁毒要求，教育和引导村民、居民自觉远离毒品，增强抵制和防范毒品的意识。

[第 16 条 · 鼓励主体和活动 · 查看 Lean 形式化](上海市禁毒条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励主体和活动。本市鼓励村民委员会、居民委员会开展公益性禁毒宣传。 -/
def coveredOutreach16 (villageCommittee residentsCommittee publicInterest antiDrugMessaging : Bool) : Bool :=
  (villageCommittee || residentsCommittee) && publicInterest && antiDrugMessaging

theorem coveredOutreach16Positive : coveredOutreach16 false true true true = true := rfl
example : coveredOutreach16 false true true true = true := rfl
example : coveredOutreach16 false true false true = false := rfl
```

</details>

> 第十八条　公安、药品监督管理、应急管理、商务、经济信息化、市场监督管理、卫生健康、海关等部门应当加强易制毒化学品的监督管理，建立易制毒化学品信息共享、流向追溯、责任倒查等制度。
> 生产、经营、购买、运输和进口、出口易制毒化学品的单位，应当严格执行国家有关许可、备案等规定，并建立和落实单位内部管理制度。申请生产国家规定的第一类中的药品类易制毒化学品的企业，应当在仓储场所等重点区域设置电视监控设施以及与公安机关联网的报警装置。

[第 18 条 · 第一款制度义务及第二款前句 · 查看 Lean 形式化](上海市禁毒条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款制度义务及第二款前句。相关单位在法定活动范围内须执行国家许可或备案规定，建立并落实内部管理制度。所列主管部门承担信息共享、流向追溯、责任倒查等制度建设职责。 -/
def regulatedUnitComplies18 (coveredActivity licensingAndFiling systemEstablished systemImplemented : Bool) : Bool :=
  coveredActivity && licensingAndFiling && systemEstablished && systemImplemented

theorem regulatedUnitComplies18Positive : regulatedUnitComplies18 true true true true = true := rfl
example : regulatedUnitComplies18 true true true true = true := rfl
example : regulatedUnitComplies18 true true true false = false := rfl
def oversightSystems18 (listedAuthority shared traceable accountable : Bool) : Bool :=
  listedAuthority && shared && traceable && accountable
example : oversightSystems18 true true true true = true := rfl
example : oversightSystems18 true false true true = false := rfl
```

</details>

> 第二十七条　娱乐场所和旅馆、酒吧、互联网上网服务营业场所、洗浴、会所等场所应当建立和落实内部管理制度，加强日常巡查，防止场所内发生毒品违法犯罪行为。发现场所内有毒品违法行为的，应当向公安机关报告。
> 对前款所列场所，相关主管部门应当加强监督管理，公安机关应当加强禁毒检查，及时发现和查处毒品违法犯罪行为。

[第 27 条 · 报告和主管部门职责 · 查看 Lean 形式化](上海市禁毒条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告和主管部门职责。所列场所发现毒品违法行为时向公安机关报告。相关主管部门对所列场所加强监督管理。 -/
def mustReportVenueViolation27 (listedVenue violationDiscovered : Bool) : Bool :=
  listedVenue && violationDiscovered

theorem mustReportVenueViolation27Positive : mustReportVenueViolation27 true true = true := rfl
example : mustReportVenueViolation27 true true = true := rfl
example : mustReportVenueViolation27 true false = false := rfl
def mustSuperviseVenue27 (relevantAuthority listedVenue : Bool) : Bool :=
  relevantAuthority && listedVenue
example : mustSuperviseVenue27 true true = true := rfl
example : mustSuperviseVenue27 true false = false := rfl
```

</details>

> 第三十条　住宅、厂房等房屋的出租人、管理人、物业服务企业发现出租房屋内有制造、贩卖、吸食毒品等违法活动的，应当向公安机关报告。

[第 30 条 · 全文 · 查看 Lean 形式化](上海市禁毒条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。出租人、管理人或者物业服务企业发现出租房屋内有法定违法活动时应向公安机关报告。 -/
def mustReportRentalActivity30 (landlord manager propertyService rentalPremises discoveredIllegalActivity : Bool) : Bool :=
  (landlord || manager || propertyService) && rentalPremises && discoveredIllegalActivity

theorem mustReportRentalActivity30Positive : mustReportRentalActivity30 false true false true true = true := rfl
example : mustReportRentalActivity30 false true false true true = true := rfl
example : mustReportRentalActivity30 false true false false true = false := rfl
```

</details>

> 第三十五条　吸毒成瘾人员申请参加戒毒药物维持治疗，应当符合国家和本市规定的条件。
> 吸毒成瘾人员申请参加戒毒药物维持治疗的，应当向现居住地或者户籍所在地的戒毒药物维持治疗机构提出；现居住地或者户籍所在地未设立戒毒药物维持治疗机构的，可以向其他戒毒药物维持治疗机构提出。
> 戒毒药物维持治疗期间，戒毒人员应当遵守治疗制度，自觉接受吸毒检测和其他相关医学检测，不得干扰医疗机构正常的诊疗和管理秩序。

[第 35 条 · 第一、二款申请资格与受理地点 · 查看 Lean 形式化](上海市禁毒条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款申请资格与受理地点。申请人应符合国家和本市规定，可向现居住地或者户籍所在地机构申请。法定地点未设机构时可向其他机构申请。 -/
def mayApplyToInstitution35 (drugDependent nationalConditions cityConditions localDestination localInstitutionAbsent : Bool) : Bool :=
  drugDependent && nationalConditions && cityConditions && (localDestination || localInstitutionAbsent)

theorem mayApplyToInstitution35Positive : mayApplyToInstitution35 true true true false true = true := rfl
example : mayApplyToInstitution35 true true true false true = true := rfl
example : mayApplyToInstitution35 true true true false false = false := rfl
```

</details>

> 第四十六条　各级人民政府通过委托或者购买服务等方式，引导、培育、扶持社会组织和社会工作者开展禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。

[第 46 条 · 全文 · 查看 Lean 形式化](上海市禁毒条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。各级政府通过委托、购买服务等方式扶持社会组织和社会工作者开展禁毒专业服务。 -/
def coveredSupport46 (government socialOrganization socialWorker professionalAntiDrugService : Bool) : Bool :=
  government && (socialOrganization || socialWorker) && professionalAntiDrugService

theorem coveredSupport46Positive : coveredSupport46 true false true true = true := rfl
example : coveredSupport46 true false true true = true := rfl
example : coveredSupport46 true false false true = false := rfl
```

</details>

### [上海市科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc)

索引公布日 2022-02-18，施行日 2022-03-01。

> 第十九条　影剧院、体育馆、机场、火车站、公交站点、客运码头、公路长途客运站、城市轨道交通站点等公共场所的经营管理单位，应当根据场所范围内相关人群特点，因地制宜开展科普活动，并重点针对台风、暴雨等自然灾害防御、消防安全、传染病防控、急救等方面开展科普活动。

[第 19 条 · 一般科普责任 · 查看 Lean 形式化](上海市科学技术普及条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般科普责任。公共场所经营管理单位按使用人群和实际开展科普。 -/
def publicVenueScienceDuty19 (listedPublicVenueOperator audienceConsidered locallyAdapted outreachProvided : Bool) : Bool := listedPublicVenueOperator && audienceConsidered && locallyAdapted && outreachProvided
theorem publicVenueScienceDuty19Positive : publicVenueScienceDuty19 true true true true = true := rfl
example : publicVenueScienceDuty19 true true true true = true := rfl
example : publicVenueScienceDuty19 true false true true = false := rfl
```

</details>

> 第二十五条　利用财政性资金建设的重大科学工程、大科学装置、重点实验室、工程（技术）中心等科技创新基地，应当结合自身特色开发相应的科普功能，面向社会开展多种形式的科普活动，但涉及国家秘密、商业秘密或者国家有特殊规定限制的除外。新建科技创新基地，应当实行科普功能与其科研功能同步规划、同步设计、同步建设。

[第 25 条 · 第一句所定科技创新基地科普义务及例外 · 查看 Lean 形式化](上海市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句所定科技创新基地科普义务及例外。财政性资金建设的科技创新基地应结合自身特色开发科普功能并面向社会开展科普活动，但涉及国家秘密、商业秘密或者国家有特殊规定限制的情形除外。 -/
def owesPublicScienceDuties (publiclyFunded stateSecret tradeSecret specialRestriction : Bool) : Bool :=
  publiclyFunded && !(stateSecret || tradeSecret || specialRestriction)

theorem fundedBaseDutiesIffNoException (stateSecret tradeSecret specialRestriction : Bool) :
    owesPublicScienceDuties true stateSecret tradeSecret specialRestriction = true ↔
      stateSecret = false ∧ tradeSecret = false ∧ specialRestriction = false := by
  cases stateSecret <;> cases tradeSecret <;> cases specialRestriction <;> decide

example : owesPublicScienceDuties true false false false = true := by decide
example : owesPublicScienceDuties true false true false = false := by decide
example : owesPublicScienceDuties false false false false = false := by decide
```

</details>

### [上海市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081)

索引公布日 2024-05-10，施行日 2024-06-01。

> 第二十一条　本市支持和服务保障在沪国家实验室和国家实验室基地、全国重点实验室建设；建立以国家实验室为引领，全国重点实验室、上海市重点实验室等为支撑的实验室体系。

[第 21 条 · 全文 · 查看 Lean 形式化](上海市科学技术进步条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。支持在沪国家和重点实验室建设，形成国家实验室引领的体系。 -/
def researchLabStructure21 (municipalSupport nationalLabLeadership nationalKeyLab municipalKeyLab : Bool) : Bool := municipalSupport && nationalLabLeadership && (nationalKeyLab || municipalKeyLab)
theorem researchLabStructure21Positive : researchLabStructure21 true true false true = true := rfl
example : researchLabStructure21 true true false true = true := rfl
example : researchLabStructure21 false true false true = false := rfl
```

</details>

> 第三十六条　本市建立以政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科学技术经费投入体系。
> 市、区人民政府应当逐步加大财政科技投入，并采取措施引导、鼓励各类科技创新主体增加对科学技术研究开发经费的投入。全社会科学技术研究开发经费应当占本市国内生产总值的百分之四以上。

[第 36 条 · 第三十六条第二款的全社会科学技术研究开发经费占比 · 查看 Lean 形式化](上海市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条第二款的全社会科学技术研究开发经费占比。全社会科学技术研究开发经费占本市国内生产总值的比例应达到百分之四，经费与总值采用相同单位。 -/
def meetsResearchSpendingMinimum (spending gdp : Nat) : Bool :=
  decide (0 < gdp) && decide (4 * gdp ≤ 100 * spending)

theorem exactlyFourPercentMeetsMinimum (spending gdp : Nat)
    (hPositive : 0 < gdp) (hExact : 100 * spending = 4 * gdp) :
    meetsResearchSpendingMinimum spending gdp = true := by
  simp [meetsResearchSpendingMinimum, hPositive, hExact]

example : meetsResearchSpendingMinimum 40 1000 = true := by decide
example : meetsResearchSpendingMinimum 39 1000 = false := by decide
example : meetsResearchSpendingMinimum 0 0 = false := by decide
```

</details>

### [上海市粮食安全保障条例](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6)

索引公布日 2025-07-31，施行日 2025-09-01。

> 第二十四条　本市政府成品粮储备规模应当符合国家规定的要求。区级政府粮食储备应当按照国家规定优先满足成品粮储备要求。鼓励承储政府粮食储备的企业或者其他组织提高小包装成品粮的储备比例。
> 轮入的政府成品粮储备应当由当年新粮加工，当年新粮未收获前，可以由上一年度新粮加工。

[第 24 条 · 第二款 · 查看 Lean 形式化](上海市粮食安全保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。轮入的政府成品粮可由当年新粮加工。在当年新粮尚未收获时，也可由上一年度新粮加工。 -/
inductive RotationGrainSource where
  | currentYear
  | previousYear
  | older

def eligibleRotationGrain (currentYearHarvested : Bool) : RotationGrainSource → Bool
  | .currentYear => true
  | .previousYear => !currentYearHarvested
  | .older => false

theorem previousYearDisallowedAfterHarvest :
    eligibleRotationGrain true .previousYear = false := rfl

example : eligibleRotationGrain false .previousYear = true := by decide
example : eligibleRotationGrain false .older = false := by decide
```

</details>

> 第三十二条　从事粮食收购、储存及其运输和政策性粮食购销活动的经营者，应当建立粮食质量安全档案，如实记录质量等级、品质情况、药剂使用情况以及其他有关质量安全信息。粮食质量安全档案的保存期不得少于三年。粮食物资储备部门应当对相关经营者加强指导。

[第 32 条 · 第一、二句 · 查看 Lean 形式化](上海市粮食安全保障条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二句。从事所列活动的经营者须建立粮食质量安全档案，如实记录规定信息，保存期至少三年。 -/
def grainRecordsCompliant (established accurateReport : Bool) (retentionYears : Nat) : Bool :=
  established && accurateReport && decide (3 ≤ retentionYears)

theorem twoYearsInsufficientForGrainRecords :
    grainRecordsCompliant true true 2 = false := by decide

example : grainRecordsCompliant true true 3 = true := by decide
example : grainRecordsCompliant true false 5 = false := by decide
```

</details>

### [上海市精神卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4)

国家库快照版本 4028abcc612777930161285355ba12f4。

> 第十四条　精神障碍患者社区康复机构为精神障碍患者提供生活自理能力和社会适应能力等方面的康复训练。
> 精神障碍患者社区养护机构为生活自理困难的精神障碍患者提供护理和照料服务。

[第 14 条 · 第二款服务对象 · 查看 Lean 形式化](上海市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款服务对象。社区养护机构向生活自理困难的精神障碍患者提供护理照料。 -/
def communityCareDuty14 (communityCareInstitution patient difficultySelfCare : Bool) : Bool := communityCareInstitution && patient && difficultySelfCare
theorem communityCareDuty14Positive : communityCareDuty14 true true true = true := rfl
example : communityCareDuty14 true true true = true := rfl
example : communityCareDuty14 true true false = false := rfl
```

</details>

> 第三十六条　实施暴力行为，危害公共安全或者严重危害公民人身安全，经法定程序鉴定依法不负刑事责任的精神障碍患者，有继续危害社会可能需要强制医疗的，依照法律规定的程序执行。

[第 36 条 · 法律程序条件 · 查看 Lean 形式化](上海市精神卫生条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律程序条件。符合行为、法定程序鉴定免责及继续危害等条件时，强制医疗依法律程序处理。 -/
def compulsoryMedicalProcess36 (violentAct publicSafetyHarm seriousPersonalHarm adjudicatedNoCriminalLiability possibleContinuingDanger : Bool) : Bool := violentAct && (publicSafetyHarm || seriousPersonalHarm) && adjudicatedNoCriminalLiability && possibleContinuingDanger
theorem compulsoryMedicalProcess36Positive : compulsoryMedicalProcess36 true false true true true = true := rfl
example : compulsoryMedicalProcess36 true false true true true = true := rfl
example : compulsoryMedicalProcess36 true false true true false = false := rfl
```

</details>

### [上海市红十字会条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c)

索引公布日 2022-06-22，施行日 2022-07-01。

> 第二十七条　本市将红十字工作纳入群众性精神文明创建活动，引导市民积极参与红十字应急救护培训、志愿服务等工作，弘扬社会文明新风尚。

[第 27 条 · 行政纳入 · 查看 Lean 形式化](上海市红十字会条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政纳入。红十字工作纳入群众性精神文明创建。 -/
def redCrossCivicInclusion27 (municipality civicCreation redCrossWork : Bool) : Bool := municipality && civicCreation && redCrossWork
theorem redCrossCivicInclusion27Positive : redCrossCivicInclusion27 true true true = true := rfl
example : redCrossCivicInclusion27 true true true = true := rfl
example : redCrossCivicInclusion27 true true false = false := rfl
```

</details>

> 第三十二条　红十字会应当向捐赠人开具由财政部门统一监（印）制的公益事业捐赠票据。捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。

[第 32 条 · 匿名捐赠与放弃接受捐赠票据的记录义务 · 查看 Lean 形式化](上海市红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 匿名捐赠与放弃接受捐赠票据的记录义务。捐赠人匿名或者放弃接受捐赠票据时，红十字会应当做好相关记录。 -/
def donationRecordRequired (anonymous waivesReceipt : Prop) : Prop :=
  anonymous ∨ waivesReceipt

theorem waiverRequiresDonationRecord {anonymous waivesReceipt : Prop}
    (h : waivesReceipt) : donationRecordRequired anonymous waivesReceipt := Or.inr h

example : donationRecordRequired False True := Or.inr trivial
example : donationRecordRequired True False := Or.inl trivial
example : ¬ donationRecordRequired False False := by
  unfold donationRecordRequired
  decide
```

</details>

### [上海市红色资源传承弘扬和保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874)

索引公布日 2021-05-21，施行日 2021-07-01。

> 第九条　本市成立由相关领域专业人士组成的红色资源保护利用专家委员会，对红色资源认定和保护管理等事项提供咨询、论证、评审等意见。

[第 9 条 · 全文 · 查看 Lean 形式化](上海市红色资源传承弘扬和保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市专家委员会由专业人士组成，为认定及保护管理提供咨询论证评审意见。 -/
def heritageExpertAdvice9 (municipalExpertCommittee qualifiedProfessionals recognition protectionManagement : Bool) : Bool := municipalExpertCommittee && qualifiedProfessionals && (recognition || protectionManagement)
theorem heritageExpertAdvice9Positive : heritageExpertAdvice9 true true false true = true := rfl
example : heritageExpertAdvice9 true true false true = true := rfl
example : heritageExpertAdvice9 true false false true = false := rfl
```

</details>

> 第十八条　本市贯彻"人民城市人民建、人民城市为人民"重要理念，弘扬海纳百川、追求卓越、开明睿智、大气谦和的城市精神和开放、创新、包容的城市品格，把红色资源作为坚定理想信念、加强党性修养的生动教材，开展党史、新中国史、改革开放史和社会主义发展史学习教育，实施党的诞生地发掘宣传工程、红色文化传承弘扬工程和上海市革命文物保护利用工程，深入发掘建党精神和新时代红色资源，发挥红色资源凝心聚力、铸魂育人、推动发展的社会功能，打响上海红色文化品牌。

[第 18 条 · 教育和工程范围 · 查看 Lean 形式化](上海市红色资源传承弘扬和保护利用条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育和工程范围。利用红色资源开展党史等教育及三项传承保护宣传工程。 -/
def heritageEducationProjects18 (redResources historicalEducation birthplaceProject culturalTransmission artifactProtection : Bool) : Bool := redResources && (historicalEducation || birthplaceProject || culturalTransmission || artifactProtection)
theorem heritageEducationProjects18Positive : heritageEducationProjects18 true false false false true = true := rfl
example : heritageEducationProjects18 true false false false true = true := rfl
example : heritageEducationProjects18 false false false false true = false := rfl
```

</details>

> 第四十条　本市推动长三角区域红色资源传承弘扬和保护利用的协同发展，开展红色资源理论研究、馆际交流、文艺创作、红色旅游等活动，加强红色资源共享共用，提升长三角区域发扬红色传统、传承红色基因的整体水平。

[第 40 条 · 全文 · 查看 Lean 形式化](上海市红色资源传承弘扬和保护利用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。长三角开展所列红色资源协作和共享。 -/
def regionalHeritageCollaboration40 (yangtzeDelta research museumExchange artisticCreation heritageTourism sharing : Bool) : Bool := yangtzeDelta && (research || museumExchange || artisticCreation || heritageTourism) && sharing
theorem regionalHeritageCollaboration40Positive : regionalHeritageCollaboration40 true false true false false true = true := rfl
example : regionalHeritageCollaboration40 true false true false false true = true := rfl
example : regionalHeritageCollaboration40 false false true false false true = false := rfl
```

</details>

> 第四十四条　本市以长三角旅游推广联盟等平台为依托，推动长三角区域红色旅游合作，丰富旅游产品和线路，打造以点带线、以线联面、点面结合的长三角区域红色旅游圈。

[第 44 条 · 全文 · 查看 Lean 形式化](上海市红色资源传承弘扬和保护利用条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依托联盟等平台推进长三角红色旅游产品线路合作。 -/
def regionalHeritageTourism44 (regionalPromotionPlatform yangtzeDeltaCooperation tourismProduct itinerary : Bool) : Bool := regionalPromotionPlatform && yangtzeDeltaCooperation && (tourismProduct || itinerary)
theorem regionalHeritageTourism44Positive : regionalHeritageTourism44 true true false true = true := rfl
example : regionalHeritageTourism44 true true false true = true := rfl
example : regionalHeritageTourism44 true false false true = false := rfl
```

</details>

> 第五十条　本市将红色资源传承弘扬和保护利用情况作为精神文明创建活动内容，纳入精神文明创建考核评价体系。

[第 50 条 · 全文 · 查看 Lean 形式化](上海市红色资源传承弘扬和保护利用条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。将红色资源传承、保护利用纳入精神文明创建考核评价。 -/
def civilizationAssessment50 (heritageTransmission heritageProtectionUse civilizationAssessment : Bool) : Bool := heritageTransmission && heritageProtectionUse && civilizationAssessment
theorem civilizationAssessment50Positive : civilizationAssessment50 true true true = true := rfl
example : civilizationAssessment50 true true true = true := rfl
example : civilizationAssessment50 true true false = false := rfl
```

</details>

> 第五十六条　违反本条例规定的行为，除依法追究相应法律责任外，相关部门还应当按照规定，将有关单位和个人的信息向本市公共信用信息平台归集，并依法采取惩戒措施。

[第 56 条 · 全文 · 查看 Lean 形式化](上海市红色资源传承弘扬和保护利用条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。违规信息由有关部门依法归集本市公共信用平台并采取惩戒。 -/
def heritageCreditMeasures56 (ordinanceViolation competentDepartment properCreditCollection lawfulDiscipline : Bool) : Bool := ordinanceViolation && competentDepartment && properCreditCollection && lawfulDiscipline
theorem heritageCreditMeasures56Positive : heritageCreditMeasures56 true true true true = true := rfl
example : heritageCreditMeasures56 true true true true = true := rfl
example : heritageCreditMeasures56 true true false true = false := rfl
```

</details>

### [上海市终身教育促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310)

索引公布日 2026-03-31，施行日 2026-04-01。

> 第八条　企业应当按照规定，足额提取职业培训经费，并可依法在税前扣除。企业用于一线职工的培训经费所占比例，应当高于职业培训经费总额的百分之六十，并每年将经费使用情况向职工代表大会报告。
> 民办非企业单位以及其他组织应当为本单位在职人员职业培训提供经费保障。

[第 8 条 · 第八条第一款的一线职工培训经费比例 · 查看 Lean 形式化](上海市终身教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第一款的一线职工培训经费比例。职业培训经费总额为正时，一线职工培训经费必须严格超过总额的百分之六十。 -/
def meetsFrontlineTrainingShare (frontline total : Nat) : Prop :=
  0 < total ∧ 60 * total < 100 * frontline

theorem sixtyPercentIsInsufficient (frontline total : Nat)
    (atThreshold : 60 * total = 100 * frontline) :
    ¬ meetsFrontlineTrainingShare frontline total := by
  intro meets
  exact (Nat.lt_irrefl _) (atThreshold ▸ meets.2)

example : meetsFrontlineTrainingShare 61 100 := by
  unfold meetsFrontlineTrainingShare
  decide
example : ¬ meetsFrontlineTrainingShare 60 100 := by
  unfold meetsFrontlineTrainingShare
  decide
```

</details>

### [上海市经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491)

国家库快照版本 4028abcc61277793016127f478cb3491。

> 第十二条　外商投资企业应在中国人民银行批准的金融机构开立帐户。如需在国外或港澳地区的金融机构开立帐户的，应事先经国家外汇管理部门批准。

[第 12 条 · 开发区外商投资企业的金融机构开户 · 查看 Lean 形式化](上海市经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区外商投资企业的金融机构开户。普通开户须选择中国人民银行批准的金融机构；需在国外或港澳地区开户时，须事先取得国家外汇管理部门批准。 -/
def meetsAccountOpeningRequirement
    (foreignOrHongKongMacau institutionApproved priorExchangeApproval : Bool) : Bool :=
  if foreignOrHongKongMacau then priorExchangeApproval else institutionApproved

theorem institutionApprovalCannotReplacePriorApproval (institutionApproved : Bool) :
    meetsAccountOpeningRequirement true institutionApproved false = false := by rfl

example : meetsAccountOpeningRequirement true false true = true := by decide
example : meetsAccountOpeningRequirement false false true = false := by decide
```

</details>

> 第二十六条　开发区内可以建立保税仓库，为开发区内外的企业提供服务。经国家主管部门批准，还可以建立转口型保税仓库和保税加工区。

[第 26 条 · 开发区保税仓库和保税加工区的设立 · 查看 Lean 形式化](上海市经济技术开发区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区保税仓库和保税加工区的设立。开发区内可以建立普通保税仓库；建立转口型保税仓库或保税加工区还须国家主管部门批准。 -/
inductive BondedFacility where
  | warehouse
  | reexportWarehouse
  | processingZone

def mayEstablishBondedFacility
    (inDevelopmentZone nationalApproval : Bool) (facility : BondedFacility) : Bool :=
  inDevelopmentZone && (match facility with
    | .warehouse => true
    | .reexportWarehouse | .processingZone => nationalApproval)

theorem processingZoneRequiresNationalApproval :
    mayEstablishBondedFacility true false .warehouse = true ∧
    mayEstablishBondedFacility true false .processingZone = false := by decide

example : mayEstablishBondedFacility true true .reexportWarehouse = true := by decide
example : mayEstablishBondedFacility false true .warehouse = false := by decide
```

</details>

### [上海市罢免和补选各级人民代表大会代表程序的规定](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887)

索引公布日 2023-12-28，施行日 2023-12-28。

> 第二十七条　补选的代表，其任期到本届人民代表大会届满为止。

[第 27 条 · 任期终点 · 查看 Lean 形式化](上海市罢免和补选各级人民代表大会代表程序的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任期终点。补选代表的任期终点为本届人民代表大会届满日。 -/
def withinReplacementTermEnd27 (replacement : Bool) (date congressTermEnd : Nat) : Bool :=
  replacement && decide (date ≤ congressTermEnd)
theorem replacementCannotExtendTerm27 : withinReplacementTermEnd27 true 11 10 = false := by decide
example : withinReplacementTermEnd27 true 10 10 = true := by decide
example : withinReplacementTermEnd27 false 9 10 = false := by decide
```

</details>

### [上海市老年人权益保障条例](https://mzj.sh.gov.cn/MZ_zhuzhan247_0-2-8-15-55-231/20260818/48241595d6734afdaddbde7c69c8322b.html)

2016年1月29日市人大通过，2025年9月25日市人大常委会修正。

> 第四十三条　各级人民政府和有关部门应当完善线上线下服务流程，为老年人办理相关事项提供咨询引导、操作指导、优先办理等服务，推广“免申即享”、代办帮办等便利服务方式。不动产登记机构或者公安机关在办理老年人自有或者承租的住房转移、抵押、变更等不动产登记和更改户主、户口迁入等涉及老年人权益的重大事项时，应当核实老年人的真实意思表示；未经核实改变老年人的房屋产权、租赁关系或者更改户主、迁入户口的，老年人投诉后，经查证属实的，不动产登记机构、公安机关应当及时依法纠正。
> 公安机关为老年人办理居民身份证时，对行动不便的老年人，应当提供上门采集指纹、拍照、送证等便利服务。

[第 43 条 · 第一款后段 · 查看 Lean 形式化](上海市老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十三条第一款后段。假定主体为所涉不动产登记机构或公安机关。
changed 仅涵盖文中所指的产权、租赁关系、户主或户口迁入变动。
confirmedAfter 指投诉后经查证属实。没有触发此款，不能推出机关无需纠正。 -/
def correctionDue (changed verified complained confirmedAfter : Prop) : Prop :=
  changed ∧ ¬ verified ∧ complained ∧ confirmedAfter

theorem afterUnverifiedChange (changed verified complained confirmedAfter : Prop)
    (hc : changed) (hv : ¬ verified) :
    correctionDue changed verified complained confirmedAfter ↔ complained ∧ confirmedAfter := by
  simp [correctionDue, hc, hv]

example : ¬ correctionDue True False True False := by simp [correctionDue]
```

</details>

> 第四十七条　实行政府定价或者政府指导价管理的公园、旅游景点等游览参观点的门票价格应当对老年人实行优惠；鼓励实行市场调节价的游览参观点参照执行。
> 博物馆、美术馆、科技馆、纪念馆、图书馆、文化馆、群艺馆、影剧院、体育场馆等公共文化体育设施，应当向老年人免费或者优惠开放，并提供便利服务。
> 公共体育场馆应当设置适合老年人体育健身活动的设施，加强科学健身指导，设立安全警示标志，并采取相应的安全防护措施；实行收费的体育健身项目，应当给予老年人价格优惠。

[第 47 条 · 第一款 · 查看 Lean 形式化](上海市老年人权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十七条第一款。假定游客属于老年人，且为本款所列游览参观点门票。
不确定具体优待额度，也不推断同条其他款或其他规定下的义务。 -/
inductive Pricing where
  | government
  | guided
  | market
  deriving DecidableEq

inductive Force where
  | required
  | encouraged
  deriving DecidableEq

def discount : Pricing → Force
  | .government | .guided => .required
  | .market => .encouraged

theorem dutyPriceModes (mode : Pricing) :
    discount mode = .required ↔ mode = .government ∨ mode = .guided := by
  cases mode <;> decide

example : discount .market = .encouraged := rfl
```

</details>

### [上海市职业教育条例](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74)

索引公布日 2018-11-22，施行日 2019-03-01。

> 第四条　本市建立健全与经济社会发展相适应，人才培养与劳动就业相结合，职业学校教育和职业培训并重，中等、高等职业教育相衔接，与其他教育互相沟通、协调发展，产教深度融合，体现终身教育理念的职业教育体系。

[第 4 条 · 全文 · 查看 Lean 形式化](上海市职业教育条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。职业教育体系须衔接就业、学校与培训、中高职、产教及终身教育。 -/
def vocationalEducationStructure4 (employmentIntegration schoolAndTraining secondaryHigherLink industryEducationIntegration lifelongLearning : Bool) : Bool := employmentIntegration && schoolAndTraining && secondaryHigherLink && industryEducationIntegration && lifelongLearning
theorem vocationalEducationStructure4Positive : vocationalEducationStructure4 true true true true true = true := rfl
example : vocationalEducationStructure4 true true true true true = true := rfl
example : vocationalEducationStructure4 true true true false true = false := rfl
```

</details>

> 第十九条　申请设立中等职业学校的，审批机关应当自受理之日起三个月内以书面形式作出是否批准的决定，并送达申请人；申请设立高等职业学校的，审批机关自受理之日起六个月内以书面形式作出是否批准的决定，并送达申请人。
> 经批准设立的职业学校，审批机关应当按照法律、行政法规的规定，向其颁发办学许可证。取得办学许可证的职业学校，应当依法办理法人登记。
> 审批机关对批准设立的职业学校，应当通过政府网站或者其他方式向社会公示。

[第 19 条 · 第一款书面审批决定及送达期限 · 查看 Lean 形式化](上海市职业教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款书面审批决定及送达期限。以受理日为起点，按已依法计算的经过月数检查书面决定及送达申请人是否均在期限内，中等职业学校为三个月，高等职业学校为六个月。 -/
inductive SchoolLevel where
  | secondary
  | higher

def approvalDeadlineMonths : SchoolLevel → Nat
  | .secondary => 3
  | .higher => 6

def timelyWrittenDecision (level : SchoolLevel)
    (decisionMonths deliveryMonths : Nat) (written : Bool) : Bool :=
  written && decide (decisionMonths ≤ approvalDeadlineMonths level) &&
    decide (deliveryMonths ≤ approvalDeadlineMonths level)

theorem fourMonthsDistinguishesApprovalDeadlines :
    timelyWrittenDecision .higher 4 4 true = true ∧
    timelyWrittenDecision .secondary 4 4 true = false := by decide

example : timelyWrittenDecision .secondary 3 3 true = true := rfl
example : timelyWrittenDecision .higher 6 7 true = false := rfl
```

</details>

### [上海市职业病防治条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0)

国家库快照版本 4028abcc612777930161285c7f741bc0。

> 第十一条　禁止将有害作业转移给没有相应防护设施的单位。

[第 11 条 · 全文 · 查看 Lean 形式化](上海市职业病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁止向无相应防护设施的单位转移有害作业。 -/
def hazardousWorkTransferBan11 (hazardousWork transferToUnit appropriateSafeguards : Bool) : Bool := hazardousWork && transferToUnit && !appropriateSafeguards
theorem hazardousWorkTransferBan11Positive : hazardousWorkTransferBan11 true true false = true := rfl
example : hazardousWorkTransferBan11 true true false = true := rfl
example : hazardousWorkTransferBan11 true true true = false := rfl
```

</details>

### [上海市职工代表大会条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4)

索引公布日 2017-11-23，施行日 2018-01-01。

> 第二条　本市行政区域内的企业、事业单位以及民办非企业单位等组织(以下统称"企事业单位")建立和实施职工代表大会制度，适用本条例。

[第 2 条 · 职工代表大会制度的适用范围 · 查看 Lean 形式化](上海市职工代表大会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工代表大会制度的适用范围。本市行政区域内的有关组织建立或实施职工代表大会制度，适用本条例。以布尔值表示地域与制度活动，以开放的类别记录组织范围。 -/
inductive OrganizationKind where
  | enterprise | publicInstitution | civilNonEnterprise | otherCovered | outsideScope
  deriving DecidableEq

def representativeCongressApplies (kind : OrganizationKind)
    (inShanghai establishes implements : Bool) : Bool :=
  inShanghai && (establishes || implements) && decide (kind ≠ .outsideScope)

theorem localCivilNonEnterpriseEstablishmentApplies :
    representativeCongressApplies .civilNonEnterprise true true false = true := by decide

example : representativeCongressApplies .publicInstitution true false true = true := by decide
example : representativeCongressApplies .enterprise false true true = false := by decide
```

</details>

### [上海市药品和医疗器械管理条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f)

索引公布日 2024-12-31，施行日 2025-03-01。

> 第五条　市、区人民政府设立的食品药品安全委员会具体承担研究部署、统筹指导药品和医疗器械安全工作，督促落实安全管理责任，协调指导重大药品和医疗器械安全事件、重大违法案件处置以及市、区人民政府授予的其他职责。

[第 5 条 · 全文 · 查看 Lean 形式化](上海市药品和医疗器械管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市区食品药品安全委员会部署、指导、督促安全工作，协调重大事项并承担授予职责。 -/
def safetyCommitteeMandate5 (cityOrDistrictCommittee planning oversight majorCaseCoordination delegatedDuty : Bool) : Bool := cityOrDistrictCommittee && (planning || oversight || majorCaseCoordination || delegatedDuty)
theorem safetyCommitteeMandate5Positive : safetyCommitteeMandate5 true false true false false = true := rfl
example : safetyCommitteeMandate5 true false true false false = true := rfl
example : safetyCommitteeMandate5 false false true false false = false := rfl
```

</details>

> 第二十二条　市药品监管部门指导符合条件的药品注册申请人，完成支持药品上市注册的药学、药理毒理学等研究，确定质量标准，完成商业规模生产工艺验证，且确证性临床试验数据表明具备安全性、有效性的，提出核发药品生产许可的申请或者增加生产范围的申请。

[第 22 条 · 许可程序 · 查看 Lean 形式化](上海市药品和医疗器械管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可程序。市药监部门指导法定条件具备的注册申请人申请生产许可或增加生产范围。 -/
def licensingGuidance22 (municipalRegulator eligibleApplicant statutoryPrerequisites initialPermit increaseScope : Bool) : Bool := municipalRegulator && eligibleApplicant && statutoryPrerequisites && (initialPermit || increaseScope)
theorem licensingGuidance22Positive : licensingGuidance22 true true true true false = true := rfl
example : licensingGuidance22 true true true true false = true := rfl
example : licensingGuidance22 true true false true false = false := rfl
```

</details>

> 第三十九条　本市支持医疗机构根据临床需要配制和使用中药制剂。医疗机构配制的中药制剂品种，应当依法取得制剂批准文号或者办理备案。
> 医疗机构应当收集医疗机构中药制剂人用经验资料并开展评估，每年度向市药品监管部门提交评估报告。
> 市科技、卫生健康、药品监管等部门支持疗效确切、特色优势明显、不良反应少的医疗机构中药制剂品种向新药转化。

[第 39 条 · 批准及报告 · 查看 Lean 形式化](上海市药品和医疗器械管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准及报告。医疗机构中药制剂须获批准文号或备案，并每年提交评估报告。 -/
def institutionalPreparationOversight39 (medicalInstitution institutionalPreparation approvedNumber filed annualEvaluationReport : Bool) : Bool := medicalInstitution && institutionalPreparation && (approvedNumber || filed) && annualEvaluationReport
theorem institutionalPreparationOversight39Positive : institutionalPreparationOversight39 true true false true true = true := rfl
example : institutionalPreparationOversight39 true true false true true = true := rfl
example : institutionalPreparationOversight39 true true false false true = false := rfl
```

</details>

> 第四十六条　本市依托政务服务“一网通办”、城市运行“一网统管”平台，建立药品和医疗器械数字化监管平台，加强监管信息的归集、共享、分析和利用，提升全过程监督管理、风险预警和信用管理信息化水平，实现药品和医疗器械智慧监管。

[第 46 条 · 全文 · 查看 Lean 形式化](上海市药品和医疗器械管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建立市级药械数字化监管平台并归集、共享和应用信息。 -/
def digitalRegulatoryPlatform46 (municipality governmentPlatforms informationCollection sharing management : Bool) : Bool := municipality && governmentPlatforms && informationCollection && sharing && management
theorem digitalRegulatoryPlatform46Positive : digitalRegulatoryPlatform46 true true true true true = true := rfl
example : digitalRegulatoryPlatform46 true true true true true = true := rfl
example : digitalRegulatoryPlatform46 true true true false true = false := rfl
```

</details>

### [上海市街道办事处条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8)

索引公布日 2021-07-29，施行日 2021-08-01。

> 第四条　街道办事处的设立、变更或者撤销，应当根据地域条件和居民分布状况，符合便于联系群众、有效服务和管理的原则。街道办事处的设立、变更或者撤销，由区人民政府提出，经市民政局审核后，报市人民政府批准。

[第 4 条 · 街道办事处设立、变更或撤销的报批程序 · 查看 Lean 形式化](上海市街道办事处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道办事处设立、变更或撤销的报批程序。应先由区人民政府提出，经市民政局审核后报市人民政府批准。 -/
def approvalStepsMet (districtProposal civilAffairsReviewedBeforeSubmission
    municipalApproval : Bool) : Bool :=
  districtProposal && civilAffairsReviewedBeforeSubmission && municipalApproval

theorem municipal_review_required :
    approvalStepsMet true false true = false := by decide

example : approvalStepsMet true true true = true := by decide
example : approvalStepsMet true true false = false := by decide
```

</details>

### [上海市道路交通管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285)

国家库快照版本 4028abcc6127779301612852dc7f1285。

> 第三十九条　本市外环线以内以及公安机关规定的其他区域为机动车禁鸣喇叭区域。

[第 39 条 · 全文 · 查看 Lean 形式化](上海市道路交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。外环线内与公安规定的其他区域禁鸣机动车喇叭。 -/
def hornRestrictionArea39 (insideOuterRing policeDesignatedOtherArea : Bool) : Bool := insideOuterRing || policeDesignatedOtherArea
theorem hornRestrictionArea39Positive : hornRestrictionArea39 false true = true := rfl
example : hornRestrictionArea39 false true = true := rfl
example : hornRestrictionArea39 false false = false := rfl
```

</details>

### [上海市遗体捐献条例](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3)

索引公布日 2020-12-30，施行日 2021-01-01。

> 第十五条　遗体捐献的执行人，可以是捐献人的近亲属或者在工作上、生活上有密切关系的其他自然人，也可以是捐献人生前所在单位、居住地的居（村）民委员会、养老机构或者其他有关单位。

[第 15 条 · 遗体捐献执行人资格 · 查看 Lean 形式化](上海市遗体捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗体捐献执行人资格。执行人可为近亲属、工作或生活上有密切关系的其他自然人、生前所在单位、居住地居（村）民委员会、养老机构或其他有关单位。 -/
def executorEligible (closeRelative closeAtWork closeInLife formerEmployer
    localCommittee elderCareInstitution otherRelatedUnit : Bool) : Bool :=
  closeRelative || closeAtWork || closeInLife || formerEmployer ||
    localCommittee || elderCareInstitution || otherRelatedUnit

theorem unrelatedCandidateIneligible :
    executorEligible false false false false false false false = false := by decide

example : executorEligible false false false false true false false = true := by decide
example : executorEligible false false true false false false false = true := by decide
example : executorEligible false false false false false false false = false := by decide
```

</details>

### [上海市野生动物保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581)

索引公布日 2023-06-20，施行日 2023-10-01。

> 第三十条　本市推动野生动物保护数字化转型，依托“一网通办”“一网统管”平台，加强野生动物保护主管部门与市场监管、公安、交通、规划资源、生态环境、水务（海洋）、邮政和城管执法等部门共享野生动物及其栖息地基础数据、行政许可、行政处罚等相关信息，促进业务协同，提升野生动物保护管理效能。

[第 30 条 · 全文 · 查看 Lean 形式化](上海市野生动物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。野生动物主管部门与相关部门依政务平台共享动物栖息地数据及行政许可、处罚信息。 -/
def wildlifeAgencyDataSharing30 (wildlifeAuthority participatingDepartment designatedPublicPlatform habitatData administrativeLicense administrativePenalty : Bool) : Bool := wildlifeAuthority && participatingDepartment && designatedPublicPlatform && (habitatData || administrativeLicense || administrativePenalty)
theorem wildlifeAgencyDataSharing30Positive : wildlifeAgencyDataSharing30 true true true false true false = true := rfl
example : wildlifeAgencyDataSharing30 true true true false true false = true := rfl
example : wildlifeAgencyDataSharing30 true false true false true false = false := rfl
```

</details>

### [上海市防汛条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05)

索引公布日 2021-11-25，施行日 2021-12-01。

> 第十一条　防汛预案是指对台风、暴雨、高潮和洪水可能引起的灾害进行防汛抢险、减轻灾害的对策、措施和应急部署，包括防汛风险分析、组织体系与职责、预防与预警、应急响应、应急保障、后期处置等内容。

[第 11 条 · 全文 · 查看 Lean 形式化](上海市防汛条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。防汛预案包括风险、组织职责、预警、响应、保障和后处置。 -/
def floodPlanCompleteness11 (riskAnalysis responsibilities preventionWarning response support aftermath : Bool) : Bool := riskAnalysis && responsibilities && preventionWarning && response && support && aftermath
theorem floodPlanCompleteness11Positive : floodPlanCompleteness11 true true true true true true = true := rfl
example : floodPlanCompleteness11 true true true true true true = true := rfl
example : floodPlanCompleteness11 true true true true false true = false := rfl
```

</details>

> 第三十三条　出现重大险情需要请求当地驻军、武警部队给予防汛抢险支援的，由市或者区防汛指挥机构与当地驻军、武警部队联系安排。

[第 33 条 · 联络职责 · 查看 Lean 形式化](上海市防汛条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联络职责。重大险情需要驻军或武警支援时由市区防汛指挥机构协调。 -/
def floodSupportCoordinator33 (majorDanger localAssistanceNeeded cityCommand districtCommand : Bool) : Bool := majorDanger && localAssistanceNeeded && (cityCommand || districtCommand)
theorem floodSupportCoordinator33Positive : floodSupportCoordinator33 true true false true = true := rfl
example : floodSupportCoordinator33 true true false true = true := rfl
example : floodSupportCoordinator33 true false false true = false := rfl
```

</details>

### [上海市集体合同条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29)

国家库快照版本 4028abcc612777930161285bdb791b29。

> 第十三条　工资集体协商一般包括下列内容：
> （一）工资分配制度、工资标准、工资分配形式和工资支付办法；
> （二）职工年度平均工资水平的调整幅度；
> （三）奖金、津贴、补贴等分配办法；
> （四）加班工资以及试用期、病假、事假等期间的工资待遇；
> （五）双方认为应当协商的其他工资事项。

[第 13 条 · 全文 · 查看 Lean 形式化](上海市集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。工资集体协商范围包括工资标准分配、年度调整、奖金津补贴、加班及休假等。 -/
def collectiveWageTopics13 (wageNegotiation paymentSystem annualAdjustment allowances leaveOvertime otherAgreedItem : Bool) : Bool := wageNegotiation && (paymentSystem || annualAdjustment || allowances || leaveOvertime || otherAgreedItem)
theorem collectiveWageTopics13Positive : collectiveWageTopics13 true false false false true false = true := rfl
example : collectiveWageTopics13 true false false false true false = true := rfl
example : collectiveWageTopics13 false false false false true false = false := rfl
```

</details>

### [上海市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001)

索引公布日 2015-12-30。

> 第二十七条　基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。

[第 27 条 · 全文 · 查看 Lean 形式化](上海市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。非遗所生著作权、商标及其他知识产权依法保护。 -/
def heritageIntellectualProperty27 (derivedFromIntangibleHeritage copyright trademark otherIntellectualProperty legallyProtected : Bool) : Bool := derivedFromIntangibleHeritage && (copyright || trademark || otherIntellectualProperty) && legallyProtected
theorem heritageIntellectualProperty27Positive : heritageIntellectualProperty27 true false true false true = true := rfl
example : heritageIntellectualProperty27 true false true false true = true := rfl
example : heritageIntellectualProperty27 false false true false true = false := rfl
```

</details>

### [上海市音像制品管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14)

索引公布日 2024-12-31，施行日 2025-01-01。

> 第二十四条　音像复制单位应当保存所复制的音像制品的样品和委托方提供的复制委托书及有关证明文件，保存的期限不少于两年。

[第 24 条 · 复制单位留存义务 · 查看 Lean 形式化](上海市音像制品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复制单位留存义务。复制单位应同时保存复制品样品、复制委托书和相关证明文件，三类材料各至少保存两年。 -/
def meetsRetentionRequirements (sampleYears mandateYears proofYears : Nat) : Prop :=
  2 ≤ sampleYears ∧ 2 ≤ mandateYears ∧ 2 ≤ proofYears

theorem short_proof_retention_fails (sampleYears mandateYears proofYears : Nat)
    (tooShort : proofYears < 2) :
    ¬ meetsRetentionRequirements sampleYears mandateYears proofYears := by
  intro retention
  exact (Nat.not_le_of_gt tooShort) retention.2.2

example : meetsRetentionRequirements 2 3 2 := by
  unfold meetsRetentionRequirements
  decide

example : ¬ meetsRetentionRequirements 2 2 1 := by
  unfold meetsRetentionRequirements
  decide
```

</details>

> 第三十九条　本条例所称的音像制品经营许可证，是《音像制品出版许可证》、《音像制品制作许可证》、音像制品类《复制经营许可证》、音像制品类《出版物经营许可证》的统称。

[第 39 条 · 全文 · 查看 Lean 形式化](上海市音像制品管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。音像制品经营许可证是所列四类证书的统称。 -/
def audiovisualPermitTypes39 (publicationPermit productionPermit audiovisualDuplicationPermit audiovisualDistributionPermit : Bool) : Bool := publicationPermit || productionPermit || audiovisualDuplicationPermit || audiovisualDistributionPermit
theorem audiovisualPermitTypes39Positive : audiovisualPermitTypes39 false false true false = true := rfl
example : audiovisualPermitTypes39 false false true false = true := rfl
example : audiovisualPermitTypes39 false false false false = false := rfl
```

</details>

### [上海市预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296)

索引公布日 2022-02-18，施行日 2022-03-01。

> 第十七条　乡镇人民政府、街道办事处应当统筹辖区内的社区服务中心、党群服务中心、青少年活动中心、法治教育实践基地、商贸市场、企业事业单位等资源，设置至少一处预防未成年人犯罪服务站点，为专业服务机构等开展预防未成年人犯罪工作提供条件。

[第 17 条 · 乡镇人民政府和街道办事处设置服务站点的数量要求 · 查看 Lean 形式化](上海市预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人民政府和街道办事处设置服务站点的数量要求。每个适用辖区至少设置一处预防未成年人犯罪服务站点，以下只建模站点数量。 -/
def stationMinimum (stationCount : Nat) : Prop :=
  1 ≤ stationCount

theorem stationMinimum_iff_nonzero (stationCount : Nat) :
    stationMinimum stationCount ↔ stationCount ≠ 0 := by
  cases stationCount with
  | zero => unfold stationMinimum; decide
  | succ n =>
    unfold stationMinimum
    simp

example : stationMinimum 1 := by unfold stationMinimum; decide
example : ¬ stationMinimum 0 := by unfold stationMinimum; decide
```

</details>

> 第三十四条　本市探索青少年事务社会工作者驻校或者联系学校工作机制，依托青少年事务社会工作站点及青少年事务社会工作者协助中小学校开展道德法治教育、生命教育、心理健康教育、毒品预防教育、行为矫治等活动。

[第 34 条 · 行政协作 · 查看 Lean 形式化](上海市预防未成年人犯罪条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政协作。探索青少年社工驻校或联系机制，协助学校开展各类教育。 -/
def youthWorkerSchoolRole34 (youthSocialWorker stationedAtSchool schoolContact assistsSchoolWithEducation : Bool) : Bool := youthSocialWorker && (stationedAtSchool || schoolContact) && assistsSchoolWithEducation
theorem youthWorkerSchoolRole34Positive : youthWorkerSchoolRole34 true false true true = true := rfl
example : youthWorkerSchoolRole34 true false true true = true := rfl
example : youthWorkerSchoolRole34 true false false true = false := rfl
```

</details>

### [上海市高等教育促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88)

索引公布日 2017-12-28，施行日 2018-03-15。

> 第二十三条　地方公办高校自主制定本校教师和相关专业技术人员职称评审办法和操作方案，报教育、人力资源社会保障部门备案后，在核定的岗位结构比例内，自主开展评聘工作。
> 市教育、人力资源社会保障等部门应当根据学校建设和发展情况，确定并动态调整地方公办高校的专业技术职务岗位结构比例。

[第 23 条 · 第一款，地方公办高校自主开展职称评聘 · 查看 Lean 形式化](上海市高等教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，地方公办高校自主开展职称评聘。报教育、人力资源社会保障两部门备案后，在核定的岗位结构比例内开展自主评聘。 -/
def titleReviewConditionsMet
    (educationFiled humanResourcesFiled withinApprovedRatio : Bool) : Bool :=
  educationFiled && humanResourcesFiled && withinApprovedRatio

theorem overQuotaFailsDespiteDualFiling :
    titleReviewConditionsMet true true false = false := by
  rfl

example : titleReviewConditionsMet true true true = true := by decide
example : titleReviewConditionsMet true false true = false := by decide
example : titleReviewConditionsMet false true true = false := by decide
```

</details>

> 第五十一条　本条例有关高等学校的规定适用于其他高等教育机构和经批准承担研究生教育任务的科学研究机构，但是对高等学校专门适用的规定除外。

[第 51 条 · 全文 · 查看 Lean 形式化](上海市高等教育促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。高校一般规定适用其他高等机构及获批承担研究生教育的科研机构，专门规定除外。 -/
def higherEducationExtension51 (otherHigherEducationInstitution authorizedGraduateResearchInstitution universitySpecificRule : Bool) : Bool := (otherHigherEducationInstitution || authorizedGraduateResearchInstitution) && !universitySpecificRule
theorem higherEducationExtension51Positive : higherEducationExtension51 false true false = true := rfl
example : higherEducationExtension51 false true false = true := rfl
example : higherEducationExtension51 false true true = false := rfl
```

</details>

### [上海市黄浦江苏州河滨水公共空间条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5)

索引公布日 2021-11-25，施行日 2022-01-01。

> 第一条　为了践行"人民城市人民建，人民城市为人民"重要理念，保障黄浦江、苏州河滨水公共空间的高起点规划、高标准建设、高品质开放和高水平管理，将黄浦江、苏州河沿岸地区建设成为世界级滨水区，根据有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](上海市黄浦江苏州河滨水公共空间条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条文把规划、建设、开放与管理列为滨水公共空间的四项保障目标。 -/
inductive WaterfrontObjective where
  | planning | construction | opening | management
  deriving DecidableEq

def coversWaterfrontObjectives (goals : List WaterfrontObjective) : Bool :=
  [WaterfrontObjective.planning, .construction, .opening, .management].all
    (fun objective => decide (objective ∈ goals))

theorem article1OpeningRequired (goals : List WaterfrontObjective)
    (h : WaterfrontObjective.opening ∉ goals) :
    coversWaterfrontObjectives goals = false := by
  simp [coversWaterfrontObjectives, h]

example : coversWaterfrontObjectives [.planning, .construction, .opening, .management] = true := by decide
example : coversWaterfrontObjectives [.planning, .construction, .management] = false := by decide
```

</details>

> 第三条　本市按照"百年大计、世纪精品"要求，根据黄浦江沿岸地区现代化国际大都市发展能级和核心竞争力集中展示区和苏州河沿岸地区超大城市宜居生活典型示范区的规划定位，建设黄浦江、苏州河全方位贯通开放、要素齐全、景观优美、亲水舒适、文化深厚、生态绿色的公共空间系统，促进一江一河沿岸地区成为宜业、宜居、宜乐、宜游的"生活秀带"和"发展绣带"。

[第 3 条 · 两岸规划定位 · 查看 Lean 形式化](上海市黄浦江苏州河滨水公共空间条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两岸规划定位。黄浦江沿岸定位为现代化国际大都市发展能级和核心竞争力集中展示区，苏州河沿岸定位为超大城市宜居生活典型示范区。 -/
inductive WaterfrontArea where
  | huangpu | suzhouCreek

inductive WaterfrontPlanningRole where
  | urbanCompetitivenessShowcase | livableMegacityDemonstration
  deriving DecidableEq

def waterfrontPlanningRole : WaterfrontArea → WaterfrontPlanningRole
  | .huangpu => .urbanCompetitivenessShowcase
  | .suzhouCreek => .livableMegacityDemonstration

theorem article3DifferentPlanningRoles :
    waterfrontPlanningRole .huangpu ≠ waterfrontPlanningRole .suzhouCreek := by decide

example : waterfrontPlanningRole .suzhouCreek = .livableMegacityDemonstration := rfl
example : waterfrontPlanningRole .huangpu ≠ .livableMegacityDemonstration := by decide
```

</details>

> 第十一条　本市推动滨水公共空间智慧建设，依托城市运行"一网统管"平台，利用视频监控、物联网监测等技术和网格化管理等方式，综合采集生态环境、安全运行、公共秩序、市容环境、防洪防涝等数据信息，实现集感知、分析、服务、指挥为一体的智慧管理。

[第 11 条 · 智慧管理的行政目标 · 查看 Lean 形式化](上海市黄浦江苏州河滨水公共空间条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧管理的行政目标。本市推动滨水公共空间智慧建设，管理目标包括感知、分析、服务与指挥一体化。 -/
def waterfrontIntegratedManagement (perception analysis service coordination : Bool) : Bool :=
  perception && analysis && service && coordination

theorem article11ServiceRequired (perception analysis coordination : Bool) :
    waterfrontIntegratedManagement perception analysis false coordination = false := by
  simp [waterfrontIntegratedManagement]

example : waterfrontIntegratedManagement true true true true = true := rfl
example : waterfrontIntegratedManagement true true false true = false := rfl
```

</details>

### [上海市鼓励引进技术的吸收与创新规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd)

国家库快照版本 4028abcc612777930161285bad911afd。

> 第二条　本规定所称引进技术的吸收与创新（以下简称吸收与创新），是指依法通过贸易、经济技术合作等方式，从国外取得先进技术并通过掌握其设计理论、工艺流程等技术要素，成功地运用于生产经营，以及在此基础上开发新技术、新产品并实现商业化的活动。

[第 2 条 · 法定活动的界定 · 查看 Lean 形式化](上海市鼓励引进技术的吸收与创新规定.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定活动的界定。依法经贸易合作引进先进境外技术，吸收后用于生产经营，并开发和商业化新技术或产品。 -/
def importedTechnologyInnovation2 (lawfulImport advancedForeignTechnology throughTradeOrCooperation integratedInOperations derivedNewTechnologyOrProduct commercialized : Bool) : Bool := lawfulImport && advancedForeignTechnology && throughTradeOrCooperation && integratedInOperations && derivedNewTechnologyOrProduct && commercialized
theorem importedTechnologyInnovation2Positive : importedTechnologyInnovation2 true true true true true true = true := rfl
example : importedTechnologyInnovation2 true true true true true true = true := rfl
example : importedTechnologyInnovation2 true true true true true false = false := rfl
```

</details>

> 第十条　市各有关部门用于技术进步的其他专项资金，应当确定高于百分之十的比例用于鼓励吸收与创新，重点支持引进高新技术的研究开发、成果转化和认证。

[第 10 条 · 第十条其他技术进步专项资金分配比例 · 查看 Lean 形式化](上海市鼓励引进技术的吸收与创新规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条其他技术进步专项资金分配比例。以同一精度的非负金额记录专项资金总额和其中用于鼓励吸收与创新的金额，通过乘法检验严格高于百分之十。 -/
def exceedsAllocationThreshold (allocated total : Nat) : Bool :=
  decide (total < allocated * 10)

theorem exactTenthFails (allocated : Nat) :
    exceedsAllocationThreshold allocated (allocated * 10) = false := by
  simp [exceedsAllocationThreshold]

example : exceedsAllocationThreshold 101 1000 = true := by decide
example : exceedsAllocationThreshold 100 1000 = false := by decide
```

</details>

> 第十二条　下列项目或者技术可以获得技术开发经费的补贴：
> （一）属于国家技术创新项目或者本市重点支持的吸收与创新项目；
> （二）在吸收基础上创新的、具有市场竞争力或者获得自主知识产权的技术；
> （三）未列入市吸收与创新年度计划，但符合指导目录要求，经过市经济行政管理部门组织鉴定，确认其技术上有重大突破并形成一定规模的项目。

[第 12 条 · 第十二条第三项未列入年度计划的项目 · 查看 Lean 形式化](上海市鼓励引进技术的吸收与创新规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第三项未列入年度计划的项目。配合目录与鉴定条件，第三项要求未列入年度计划，且经市经济行政管理部门组织鉴定确认技术有重大突破并形成一定规模。 -/
def eligibleUnderThirdItem
    (listed directoryFits departmentAppraisal majorBreakthrough adequateScale : Bool) : Bool :=
  !listed && directoryFits && departmentAppraisal && majorBreakthrough && adequateScale

theorem unlistedQualifiedProjectEligible :
    eligibleUnderThirdItem false true true true true = true := by decide

example : eligibleUnderThirdItem false true true true true = true := by decide
example : eligibleUnderThirdItem false true true true false = false := by decide
example : eligibleUnderThirdItem true true true true true = false := by decide
```

</details>

### [中国（上海）自由贸易试验区临港新片区条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b)

索引公布日 2022-02-18，施行日 2022-03-01。

> 第五十三条　取得相关资质或者当事人指定的外籍人员，可以采用线上或者线下方式出席涉临港新片区相关商事仲裁、调解程序。
> 执业年限满一年的外国律师，可以受聘担任注册在临港新片区内的律师事务所的法律顾问。鼓励注册在临港新片区内的律师事务所引进获得特许律师执业许可的中国籍涉外法律服务人才。

[第 53 条 · 第二款关于聘任外国律师为法律顾问的条件 · 查看 Lean 形式化](中国（上海）自由贸易试验区临港新片区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于聘任外国律师为法律顾问的条件。执业满一年的外国律师可以受聘担任注册在临港新片区的律师事务所的法律顾问。 -/
def foreignLawyerConsultantEligible
    (foreignLawyer firmRegisteredInLingang : Bool) (completedPracticeYears : Nat) : Bool :=
  foreignLawyer && firmRegisteredInLingang && decide (1 ≤ completedPracticeYears)

theorem one_completed_year_meets_foreign_lawyer_threshold
    (completedPracticeYears : Nat) (h : 1 ≤ completedPracticeYears) :
    foreignLawyerConsultantEligible true true completedPracticeYears = true := by
  simp [foreignLawyerConsultantEligible, h]

example : foreignLawyerConsultantEligible true true 1 = true := rfl
example : foreignLawyerConsultantEligible true true 0 = false := rfl
example : foreignLawyerConsultantEligible true false 2 = false := rfl
```

</details>

### [中国（上海）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad)

索引公布日 2025-09-25，施行日 2025-09-29。

> 第五条　充分激发经营主体活力，法律、法规、规章未禁止的事项，鼓励自然人、法人和非法人组织在自贸试验区积极开展改革创新活动。
> 本市营造自贸试验区敢为人先、改革创新、宽容失败的社会氛围。改革创新未能实现预期目标，但有关单位和个人依照国家和本市有关规定决策、实施，且勤勉尽责、未牟取私利的，不作负面评价，依法免除相关责任。

[第 5 条 · 未达预期目标的改革创新 · 查看 Lean 形式化](中国（上海）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未达预期目标的改革创新。依照国家和本市有关规定决策、实施，且勤勉尽责、未牟取私利的，不作负面评价并依法免除相关责任。 -/
def qualifiesForInnovationProtection (missedGoal compliantDecision
    compliantImplementation diligent privateGain : Bool) : Bool :=
  missedGoal && compliantDecision && compliantImplementation && diligent && !privateGain

theorem privateGainDefeatsInnovationProtection :
    qualifiesForInnovationProtection true true true true true = false := by decide

example : qualifiesForInnovationProtection true true true true false = true := by decide
example : qualifiesForInnovationProtection true true false true false = false := by decide
```

</details>

> 第十三条　自贸试验区落实外商投资准入前国民待遇加负面清单管理制度。外国投资者、外商投资企业在自贸试验区内投资，应当符合《自由贸易试验区外商投资准入特别管理措施（负面清单）》的有关规定。负面清单以外的领域，按照内外资一致原则实施管理，不得设置隐性壁垒。
> 负面清单以内的领域，符合自贸试验区发展实际的特殊投资项目，自贸试验区可以按照国家规定，实行外商投资试验性政策措施，开展更高水平开放试点。

[第 13 条 · 负面清单内特殊投资项目的试点措施 · 查看 Lean 形式化](中国（上海）自由贸易试验区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负面清单内特殊投资项目的试点措施。对负面清单以内且符合自贸试验区发展实际的特殊投资项目，可以按照国家规定实行试验性政策措施。 -/
def meetsInvestmentPilotConditions (insideNegativeList specialProject
    fitsZoneDevelopment followsNationalRules : Bool) : Bool :=
  insideNegativeList && specialProject && fitsZoneDevelopment && followsNationalRules

theorem listedSpecialProjectMeetsPilotConditions :
    meetsInvestmentPilotConditions true true true true = true := by decide

example : meetsInvestmentPilotConditions true true false true = false := by decide
example : meetsInvestmentPilotConditions true true true false = false := by decide
example : meetsInvestmentPilotConditions true true true true = true := by decide
```

</details>

> 第四十一条　本市推动自贸试验区生物医药全产业链创新发展，开展国际合作，研发重大创新药械产品，加快核心技术、零部件、原材料、科研仪器试剂攻关，加快推动生物医药分段生产改革，增强产业链供应链安全水平和韧性。
> 本市支持在自贸试验区开展外商投资企业从事人体干细胞、基因诊断与治疗技术开发和应用扩大开放试点，持续扩大外资开放准入，推动生物医药产业国际化发展。
> 本市支持在自贸试验区建立生物医药研发和检测用物品进口试点联合推进机制，优化实施血液等人体组织、病原微生物、生物制品等生物医药特殊物品进出境联合监管机制。

[第 41 条 · 行政支持 · 查看 Lean 形式化](中国（上海）自由贸易试验区条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政支持。在自贸区推动生物医药产业国际协作和供应链韧性建设。 -/
def pilotBiomedGovernance41 (pilotZone municipalSupport internationalCooperation supplyChainResilience : Bool) : Bool := pilotZone && municipalSupport && internationalCooperation && supplyChainResilience
theorem pilotBiomedGovernance41Positive : pilotBiomedGovernance41 true true true true = true := rfl
example : pilotBiomedGovernance41 true true true true = true := rfl
example : pilotBiomedGovernance41 true true false true = false := rfl
```

</details>

> 第四十五条　自贸试验区聚焦先进核能、燃气轮机、船用发动机、深海作业装备、商业卫星、新型储能等高端装备重点领域，推动整机制造与零部件产业链协同发展，加快标志性产品突破，支持首台套、首批次应用。
> 市经济信息化、科技等部门支持自贸试验区引育高端装备产业链关键企业和项目，支持燃气轮机、工业母机等重点领域中试平台建设，支持高端装备企业开展智能工厂建设。

[第 45 条 · 扶持范围 · 查看 Lean 形式化](中国（上海）自由贸易试验区条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶持范围。对试验区高端装备行业推动产业协同并支持首台套和首批应用。 -/
def pilotEquipmentSupport45 (pilotZone eligibleEquipmentSector industrialCoordination firstSet firstBatch : Bool) : Bool := pilotZone && eligibleEquipmentSector && industrialCoordination && (firstSet || firstBatch)
theorem pilotEquipmentSupport45Positive : pilotEquipmentSupport45 true true true false true = true := rfl
example : pilotEquipmentSupport45 true true true false true = true := rfl
example : pilotEquipmentSupport45 false true true false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [上海市不动产登记若干规定](原文/上海市不动产登记若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [4](上海市不动产登记若干规定.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 分句条件义务](条文补录601.lean#L14) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L41) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 数量上限](条文补录101.lean#L13) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [第 16 条 · 任一情形](条文补录001.lean#L28) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 登记备案要求](条文补录2401.lean#L11) · [20](上海市不动产登记若干规定.lean#L23) · [第 21 条 · 数量下限](条文补录101.lean#L29) · [第 22 条 · 条件许可行为](条文补录901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 并列行为核对](条文补录2301.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L93) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 30 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [第 31 条 · 期限余量](数值规则.lean#L26) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 条件义务](条文补录401.lean#L106) · [第 34 条 · 列举情形之一](条文补录301.lean#L14) · [第 35 条 · 义务](行为规范001.lean#L35) · [第 36 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 37 条 · 义务](行为规范001.lean#L39) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 条件许可行为](条文补录901.lean#L51) · [第 40 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 41 条 · 条件许可行为](条文补录901.lean#L64) · [第 42 条 · 何时开始施行](条文补录14202.lean#L28) |
| [上海市中医药条例](原文/上海市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0) | 58 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 12 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [13](上海市中医药条例.lean#L11) · [14](上海市中医药条例.lean#L43) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L65) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 23 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 24 条 · 并列义务](条文补录401.lean#L132) · [第 25 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 27 条 · 规定要求核对](条文补录1401.lean#L13) · [第 28 条 · 并列两项任务](条文补录1101.lean#L52) · [第 29 条 · 分句条件义务](条文补录601.lean#L66) · [第 30 条 · 并列义务](条文补录401.lean#L145) · [第 31 条 · 义务](行为规范001.lean#L69) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [33](上海市中医药条例.lean#L53) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 36 条 · 并列四项任务](条文补录1101.lean#L65) · [第 37 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 39 条 · 并列三项任务](条文补录1101.lean#L78) · [第 40 条 · 并列义务](条文补录401.lean#L171) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 42 条 · 并列四项任务](条文补录1101.lean#L91) · [43](上海市中医药条例.lean#L65) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 45 条 · 两项禁止](条文补录601.lean#L79) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 47 条 · 并列两项任务](条文补录1101.lean#L104) · [第 48 条 · 并列三项任务](条文补录1101.lean#L117) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 51 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 52 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 53 条 · 阶段义务](条文补录501.lean#L41) · [第 54 条 · 并列义务](条文补录401.lean#L184) · [第 55 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 57 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 58 条 · 何时开始施行](条文补录14401.lean#L14) |
| [上海市中华鲟保护管理条例](原文/上海市中华鲟保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L76) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 6 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 义务](行为规范001.lean#L88) · [第 12 条 · 并列两项任务](条文补录1101.lean#L130) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 义务](行为规范001.lean#L92) · [第 17 条 · 义务](行为规范001.lean#L96) · [第 18 条 · 义务](行为规范001.lean#L100) · [19](上海市中华鲟保护管理条例.lean#L11) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L104) · [第 22 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L108) · [第 24 条 · 职责分工事项](条文补录801.lean#L41) · [第 25 条 · 逐年办理](条文补录1201.lean#L52) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 义务](行为规范001.lean#L112) · [第 28 条 · 条件许可行为](条文补录901.lean#L116) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 30 条 · 义务](行为规范001.lean#L116) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L120) · [第 33 条 · 义务](行为规范001.lean#L124) · [第 34 条 · 义务](行为规范001.lean#L128) · [第 35 条 · 义务](行为规范001.lean#L132) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L52) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 40 条 · 何时开始施行](条文补录14202.lean#L56) |
| [上海市中小学校外实践教育促进规定](原文/上海市中小学校外实践教育促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L84) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 义务](行为规范001.lean#L139) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L139) · [11](上海市中小学校外实践教育促进规定.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L143) · [第 13 条 · 会同办理](条文补录1201.lean#L65) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L147) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 23 条 · 义务](行为规范001.lean#L151) · [第 24 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 25 条 · 何时开始施行](条文补录14202.lean#L70) |
| [上海市中小学校学生伤害事故处理条例](原文/上海市中小学校学生伤害事故处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24) | 26 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L101) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 4 条 · 并列四项任务](条文补录1101.lean#L143) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 6 条 · 规定要求核对](条文补录1401.lean#L26) · [第 7 条 · 标准规范核对](条文补录1401.lean#L39) · [第 8 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [11](上海市中小学校学生伤害事故处理条例.lean#L39) · [第 12 条 · 分句条件义务](条文补录601.lean#L92) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 条件义务](条文补录401.lean#L236) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 16 条 · 限定方式与选择办理](条文补录13801.lean#L11) · [第 17 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [18](上海市中小学校学生伤害事故处理条例.lean#L49) · [19](上海市中小学校学生伤害事故处理条例.lean#L11) · [第 20 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L12) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 26 条 · 何时开始施行](条文补录14401.lean#L28) |
| [上海市乡村振兴促进条例](原文/上海市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 3 条 · 各级职责](条文补录701.lean#L66) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 7 条 · 义务](行为规范001.lean#L158) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 10 条 · 义务](行为规范001.lean#L162) · [第 11 条 · 义务](行为规范001.lean#L166) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 13 条 · 并列四项任务](条文补录1101.lean#L156) · [第 14 条 · 推动职责核对](条文补录2801.lean#L52) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 16 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 18 条 · 结合情形核对](条文补录2701.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L170) · [第 20 条 · 义务](行为规范001.lean#L174) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 22 条 · 会同办理](条文补录1201.lean#L78) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 25 条 · 并列三项任务](条文补录1101.lean#L169) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 27 条 · 并列四项任务](条文补录1101.lean#L182) · [第 28 条 · 义务](行为规范001.lean#L178) · [第 29 条 · 开展活动](条文补录1701.lean#L25) · [第 30 条 · 各级职责](条文补录701.lean#L79) · [第 31 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L182) · [第 33 条 · 工作措施与目标分列核对](条文补录15009.lean#L12) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 35 条 · 义务](行为规范001.lean#L186) · [第 36 条 · 义务](行为规范001.lean#L190) · [第 37 条 · 义务](行为规范001.lean#L194) · [第 38 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 40 条 · 并列两项任务](条文补录1101.lean#L195) · [第 41 条 · 义务](行为规范001.lean#L198) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 43 条 · 义务](行为规范001.lean#L202) · [第 44 条 · 义务](行为规范001.lean#L206) · [第 45 条 · 义务](行为规范001.lean#L210) · [第 46 条 · 并列三项任务](条文补录1101.lean#L208) · [第 47 条 · 并列三项任务](条文补录1101.lean#L221) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 49 条 · 并列四项任务](条文补录1101.lean#L234) · [第 50 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 52 条 · 并列三项任务](条文补录1101.lean#L247) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 54 条 · 并列两项任务](条文补录1101.lean#L260) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L251) · [56](上海市乡村振兴促进条例.lean#L11) · [第 57 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 58 条 · 支持事项](条文补录1501.lean#L68) · [第 59 条 · 制定文件](条文补录1601.lean#L129) · [第 60 条 · 比例下限](条文补录101.lean#L41) · [第 61 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 62 条 · 可选行为记录](条文补录9901.lean#L12) · [第 63 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 65 条 · 支持事项](条文补录1501.lean#L82) · [第 66 条 · 支持事项](条文补录1501.lean#L96) · [第 67 条 · 支持事项](条文补录1501.lean#L110) · [第 68 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 69 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 70 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 71 条 · 义务](行为规范001.lean#L214) · [第 72 条 · 报告报送要求](条文补录2401.lean#L24) · [第 73 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 74 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 75 条 · 何时开始施行](条文补录14202.lean#L84) |
| [上海市产品质量条例](原文/上海市产品质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](上海市产品质量条例.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 7 条 · 分项义务](条文补录301.lean#L117) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [13](上海市产品质量条例.lean#L64) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 15 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [16](上海市产品质量条例.lean#L29) · [第 17 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 18 条 · 及时办理](条文补录1201.lean#L104) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L221) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 24 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L225) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 29 条 · 期限余量](数值规则.lean#L55) · [第 30 条 · 并列行为核对](条文补录2301.lean#L26) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 34 条 · 工作日数余量](条文补录001.lean#L122) · [第 35 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 38 条 · 义务](行为规范001.lean#L229) · [第 39 条 · 条件义务](条文补录401.lean#L249) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 44 条 · 倍数罚款](条文补录101.lean#L57) · [第 45 条 · 罚款区间](条文补录001.lean#L136) · [第 46 条 · 罚款区间](条文补录001.lean#L151) · [第 47 条 · 罚款区间](条文补录001.lean#L164) · [第 48 条 · 条件许可行为](条文补录901.lean#L129) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 50 条 · 何时开始施行](条文补录14202.lean#L98) |
| [上海市人口与计划生育条例](原文/上海市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L137) · [第 3 条 · 义务](行为规范001.lean#L236) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 协助职责核对](条文补录2801.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L240) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L244) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 11 条 · 直接负责事项](条文补录801.lean#L86) · [第 12 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [13](上海市人口与计划生育条例.lean#L11) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 义务](行为规范001.lean#L248) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 20 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 办理场合与履行记录](条文补录10701.lean#L120) · [第 23 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 24 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 27 条 · 期限余量](数值规则.lean#L69) · [第 28 条 · 清单义务适用](条文补录2001.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L252) · [第 30 条 · 周期办理](条文补录1201.lean#L117) · [第 31 条 · 年满周岁](条文补录101.lean#L71) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 34 条 · 义务](行为规范001.lean#L256) · [第 35 条 · 义务](行为规范001.lean#L260) · [第 36 条 · 义务](行为规范001.lean#L264) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L92) · [38](上海市人口与计划生育条例.lean#L33) · [第 39 条 · 年满周岁](条文补录101.lean#L85) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 42 条 · 阶段义务](条文补录501.lean#L80) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 44 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 45 条 · 罚款区间](条文补录001.lean#L177) · [第 46 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 48 条 · 转引依据与办理记录](条文补录14205.lean#L10) |
| [上海市人民代表大会专门委员会工作条例](原文/上海市人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 决定审批主体](条文补录2201.lean#L12) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 数量下限](条文补录101.lean#L102) · [第 8 条 · 及时办理](条文补录1201.lean#L130) · [第 9 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 11 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 15 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [19](上海市人民代表大会专门委员会工作条例.lean#L39) · [20](上海市人民代表大会专门委员会工作条例.lean#L49) · [第 21 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [22](上海市人民代表大会专门委员会工作条例.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L142) · [第 24 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 25 条 · 义务](行为规范001.lean#L271) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L275) · [第 28 条 · 义务](行为规范001.lean#L279) · [第 29 条 · 义务](行为规范001.lean#L283) · [第 30 条 · 义务](行为规范001.lean#L287) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 32 条 · 何时开始施行](条文补录14202.lean#L112) |
| [上海市人民代表大会关于代表议案的规定](原文/上海市人民代表大会关于代表议案的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [2](上海市人民代表大会关于代表议案的规定.lean#L11) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 4 条 · 义务](行为规范001.lean#L317) · [第 5 条 · 过半数](条文补录101.lean#L129) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 10 条 · 日数余量](条文补录001.lean#L208) · [11](上海市人民代表大会关于代表议案的规定.lean#L25) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 14 条 · 数量下限](条文补录101.lean#L147) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 17 条 · 期限余量](数值规则.lean#L101) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 阶段义务](条文补录501.lean#L119) · [第 21 条 · 阶段义务](条文补录501.lean#L132) · [第 22 条 · 可选办理方式](条文补录3101.lean#L96) · [第 23 条 · 条件义务](条文补录401.lean#L301) · [第 24 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 26 条 · 何时开始施行](条文补录14202.lean#L140) |
| [上海市人民代表大会常务委员会主任会议议事规则](原文/上海市人民代表大会常务委员会主任会议议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b) | 21 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L47) · [第 2 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [9](上海市人民代表大会常务委员会主任会议议事规则.lean#L11) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 11 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 14 条 · 可选办理方式](条文补录3101.lean#L138) · [第 15 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 16 条 · 过半数](条文补录101.lean#L159) · [第 17 条 · 条件许可行为](条文补录901.lean#L181) · [第 18 条 · 所列场合的承办核对](条文补录10601.lean#L46) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 20 条 · 可选办理方式](条文补录3101.lean#L166) · [第 21 条 · 何时开始施行](条文补录14202.lean#L154) |
| [上海市人民代表大会常务委员会任免国家机关工作人员条例](原文/上海市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [2](上海市人民代表大会常务委员会任免国家机关工作人员条例.lean#L40) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 4 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 5 条 · 并列义务](条文补录401.lean#L314) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 8 条 · 决定审批主体](条文补录2201.lean#L25) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 10 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L324) · [第 13 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 15 条 · 阶段义务](条文补录501.lean#L145) · [16](上海市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [第 17 条 · 过半数](条文补录101.lean#L172) · [第 18 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 21 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 24 条 · 明示办理机关与程序步骤](条文补录29201.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L327) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L116) · [第 27 条 · 条件许可行为](条文补录901.lean#L194) · [第 28 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 过半数](条文补录101.lean#L188) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 32 条 · 何时开始施行](条文补录27401.lean#L14) |
| [上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定](原文/上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5) | 25 | [1](上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 3 条 · 比例下限](条文补录101.lean#L202) · [第 4 条 · 数量上限](条文补录101.lean#L218) · [第 5 条 · 清单职权适用](条文补录2001.lean#L27) · [第 6 条 · 清单职权适用](条文补录2001.lean#L41) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 制定编制主体](条文补录2201.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L331) · [第 10 条 · 数量上限](条文补录101.lean#L233) · [第 11 条 · 分项义务](条文补录301.lean#L153) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 14 条 · 分项义务](条文补录301.lean#L175) · [第 15 条 · 分项义务](条文补录301.lean#L196) · [第 16 条 · 结合特定情况办理](条文补录1801.lean#L116) · [第 17 条 · 期限余量](数值规则.lean#L115) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 20 条 · 及时办理](条文补录1201.lean#L143) · [第 21 条 · 明示途径核对](条文补录2701.lean#L64) · [第 22 条 · 义务](行为规范001.lean#L335) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 25 条 · 何时开始施行](条文补录14202.lean#L171) |
| [上海市人民代表大会常务委员会规范性文件备案审查条例](原文/上海市人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14204.lean#L11) · [第 2 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 3 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 期限余量](数值规则.lean#L136) · [11](上海市人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 12 条 · 工作日数余量](条文补录001.lean#L223) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 15 条 · 日数余量](条文补录001.lean#L238) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 17 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 18 条 · 任一情形](条文补录001.lean#L252) · [19](上海市人民代表大会常务委员会规范性文件备案审查条例.lean#L43) · [第 20 条 · 可选办理方式](条文补录3101.lean#L180) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 23 条 · 可选行为记录](条文补录9901.lean#L50) · [第 24 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 25 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 26 条 · 可选办理方式](条文补录3101.lean#L208) · [第 27 条 · 条件许可行为](条文补录901.lean#L207) · [第 28 条 · 报告报送要求](条文补录2401.lean#L37) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 30 条 · 任一情形](条文补录001.lean#L270) · [第 31 条 · 任一情形](条文补录001.lean#L290) · [第 32 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 33 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 34 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 35 条 · 及时办理](条文补录1201.lean#L156) · [第 36 条 · 可选行为记录](条文补录9901.lean#L69) · [第 37 条 · 及时办理](条文补录1201.lean#L169) · [第 38 条 · 逐年办理](条文补录1201.lean#L182) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 40 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 41 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 42 条 · 何时开始施行](条文补录14202.lean#L185) |
| [上海市人民代表大会常务委员会讨论、决定重大事项的规定](原文/上海市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 4 条 · 前件合读与选择办理](条文补录15301.lean#L227) · [第 5 条 · 主体许可行为](条文补录901.lean#L220) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L194) · [7](上海市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 10 条 · 可选决策程序](条文补录3101.lean#L222) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 13 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 14 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 15 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 16 条 · 何时开始施行](条文补录14202.lean#L199) |
| [上海市人民代表大会常务委员会议事规则](原文/上海市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 5 条 · 办理程度核对](条文补录2501.lean#L52) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 7 条 · 过半数](条文补录101.lean#L244) · [第 8 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [第 9 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L340) · [第 11 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 12 条 · 可选行为及其限定核对](条文补录7601.lean#L108) · [13](上海市人民代表大会常务委员会议事规则.lean#L55) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 19 条 · 可选行为记录](条文补录9901.lean#L88) · [第 20 条 · 明示途径核对](条文补录2701.lean#L77) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 可选行为记录](条文补录9901.lean#L107) · [第 23 条 · 可选申请及提议](条文补录3101.lean#L264) · [第 24 条 · 过半数](条文补录101.lean#L258) · [第 25 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 26 条 · 过半数](条文补录101.lean#L271) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 31 条 · 决定审批主体](条文补录2201.lean#L51) · [第 32 条 · 分句条件义务](条文补录601.lean#L183) · [第 33 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 34 条 · 当时履责分支核对](条文补录3701.lean#L208) · [第 35 条 · 及时办理](条文补录1201.lean#L195) · [第 36 条 · 可选事项正反记录核对](条文补录9701.lean#L192) · [第 37 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 38 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 40 条 · 条件义务](条文补录401.lean#L353) · [第 41 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 42 条 · 可选行为记录](条文补录9901.lean#L126) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [44](上海市人民代表大会常务委员会议事规则.lean#L11) · [第 45 条 · 过半数](条文补录101.lean#L284) · [第 46 条 · 过半数](条文补录101.lean#L297) · [第 47 条 · 修正案优先表决](条文补录18601.lean#L9) · [第 48 条 · 可选行为记录](条文补录9901.lean#L145) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 50 条 · 特定发言或表决不受追究](条文补录23201.lean#L8) · [第 51 条 · 公告发布主体](条文补录2201.lean#L64) · [第 52 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 53 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 54 条 · 何时开始施行](条文补录18101.lean#L14) |
| [上海市人民代表大会议事规则](原文/上海市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L73) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 义务](行为规范001.lean#L342) · [第 6 条 · 决定审批主体](条文补录2201.lean#L77) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [8](上海市人民代表大会议事规则.lean#L11) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L46) · [第 10 条 · 可选行为记录](条文补录9901.lean#L164) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 14 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 15 条 · 过半数](条文补录101.lean#L312) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 18 条 · 决定审批主体](条文补录2201.lean#L90) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L278) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L292) · [第 21 条 · 分句条件义务](条文补录601.lean#L196) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L306) · [第 23 条 · 及时办理](条文补录1201.lean#L208) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L320) · [第 25 条 · 决定审批主体](条文补录2201.lean#L103) · [第 26 条 · 办理程度核对](条文补录2501.lean#L65) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [29](上海市人民代表大会议事规则.lean#L26) · [第 30 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 31 条 · 数量下限](条文补录101.lean#L335) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L334) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 36 条 · 可选行为记录](条文补录9901.lean#L183) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 38 条 · 过半数](条文补录101.lean#L348) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 40 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 41 条 · 可选办理方式](条文补录3101.lean#L348) · [第 42 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 43 条 · 可选委托、授权及邀请](条文补录3101.lean#L362) · [第 44 条 · 及时办理](条文补录1201.lean#L221) · [第 45 条 · 及时办理](条文补录1201.lean#L234) · [第 46 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 47 条 · 主体许可行为](条文补录901.lean#L233) · [第 48 条 · 数量下限](条文补录101.lean#L361) · [第 49 条 · 数量下限](条文补录101.lean#L374) · [第 50 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 51 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 52 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 56 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [第 57 条 · 登记备案要求](条文补录2401.lean#L50) · [第 58 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 59 条 · 登记备案要求](条文补录2401.lean#L63) · [第 60 条 · 通知告知要求](条文补录2401.lean#L76) · [第 61 条 · 可选申请及提议](条文补录3101.lean#L376) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 63 条 · 条件义务](条文补录401.lean#L366) · [第 64 条 · 可选申请及提议](条文补录3101.lean#L390) · [第 65 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 66 条 · 可选行为记录](条文补录9901.lean#L202) · [第 67 条 · 主体许可行为](条文补录901.lean#L246) · [第 68 条 · 条件义务](条文补录401.lean#L379) · [第 69 条 · 义务](行为规范001.lean#L346) · [第 70 条 · 代表发言表决范围](条文补录18601.lean#L26) · [第 71 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 72 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 73 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 74 条 · 过半数](条文补录101.lean#L386) · [第 75 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 76 条 · 过半数](条文补录101.lean#L401) · [第 77 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 78 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 79 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 80 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 81 条 · 何时开始施行](条文补录14202.lean#L213) |
| [上海市人民建议征集若干规定](原文/上海市人民建议征集若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129) | 22 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [5](上海市人民建议征集若干规定.lean#L65) · [第 6 条 · 按项核对列明工作](条文补录9301.lean#L97) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [8](上海市人民建议征集若干规定.lean#L11) · [第 9 条 · 列明手段与对应事项核对](条文补录14814.lean#L11) · [第 10 条 · 明示途径核对](条文补录2701.lean#L90) · [11](上海市人民建议征集若干规定.lean#L34) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 18 条 · 明示途径核对](条文补录2701.lean#L103) · [第 19 条 · 办理程度核对](条文补录2501.lean#L78) · [第 20 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 21 条 · 参照依据与可比性记录](条文补录13501.lean#L74) · [第 22 条 · 何时开始施行](条文补录27401.lean#L31) |
| [上海市价格管理条例](原文/上海市价格管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [4](上海市价格管理条例.lean#L11) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 6 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [7](上海市价格管理条例.lean#L75) · [第 8 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 11 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L168) · [第 16 条 · 及时办理](条文补录1201.lean#L247) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 21 条 · 规定要求核对](条文补录1401.lean#L52) · [第 22 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 可选办理方式](条文补录3101.lean#L404) · [第 25 条 · 禁止分支的明文例外](条文补录11501.lean#L48) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 28 条 · 同一记录可选事项核对](条文补录6701.lean#L139) · [第 29 条 · 主体权利行使](条文补录901.lean#L259) · [第 30 条 · 义务](行为规范001.lean#L353) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L155) · [第 32 条 · 前件合读与行使权利](条文补录15301.lean#L245) · [第 33 条 · 罚款区间](数值规则.lean#L151) · [34](上海市价格管理条例.lean#L42) · [第 35 条 · 条件义务](条文补录401.lean#L392) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 38 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L47) · [第 39 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 40 条 · 何时开始施行](条文补录14202.lean#L230) |
| [上海市优化营商环境条例](原文/上海市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1) | 99 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L216) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 结合情形核对](条文补录2701.lean#L116) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 10 条 · 可选行为记录](条文补录9901.lean#L221) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 13 条 · 义务与禁止](条文补录601.lean#L209) · [第 14 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 18 条 · 并列义务](条文补录401.lean#L405) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 20 条 · 条件义务](条文补录401.lean#L418) · [第 21 条 · 两项禁止](条文补录601.lean#L222) · [第 22 条 · 工作措施与目标分列核对](条文补录14820.lean#L12) · [第 23 条 · 禁止](行为规范001.lean#L360) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 25 条 · 条件禁止](条文补录401.lean#L431) · [第 26 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 29 条 · 条件义务](条文补录401.lean#L444) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 31 条 · 义务与禁止](条文补录601.lean#L235) · [第 32 条 · 期限余量](数值规则.lean#L176) · [第 33 条 · 工作日数余量](条文补录001.lean#L308) · [第 34 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 35 条 · 条件义务](条文补录401.lean#L457) · [第 36 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 39 条 · 并列义务](条文补录401.lean#L470) · [40](上海市优化营商环境条例.lean#L50) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 43 条 · 条件义务](条文补录401.lean#L483) · [第 44 条 · 工作日数余量](条文补录001.lean#L326) · [第 45 条 · 加强工作](条文补录1701.lean#L51) · [第 46 条 · 公示公开要求](条文补录2401.lean#L89) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 48 条 · 义务](行为规范001.lean#L364) · [第 49 条 · 义务与禁止](条文补录601.lean#L248) · [第 50 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 52 条 · 并列义务](条文补录401.lean#L496) · [第 53 条 · 支持事项](条文补录1501.lean#L124) · [第 54 条 · 并列义务](条文补录401.lean#L509) · [第 55 条 · 鼓励事项](条文补录1501.lean#L138) · [第 56 条 · 指定主体共同办理的核对](条文补录13901.lean#L129) · [第 57 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 58 条 · 条件义务](条文补录401.lean#L522) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 60 条 · 并列四项任务](条文补录1101.lean#L273) · [第 61 条 · 工作日数余量](条文补录001.lean#L341) · [第 62 条 · 并列义务](条文补录401.lean#L535) · [第 63 条 · 义务](行为规范001.lean#L368) · [第 64 条 · 并列义务](条文补录401.lean#L548) · [第 65 条 · 义务](行为规范001.lean#L372) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L236) · [67](上海市优化营商环境条例.lean#L11) · [第 68 条 · 办理程度核对](条文补录2501.lean#L91) · [第 69 条 · 工作日数余量](条文补录001.lean#L357) · [第 70 条 · 根据实际情况办理](条文补录1801.lean#L168) · [71](上海市优化营商环境条例.lean#L25) · [第 72 条 · 及时办理](条文补录1201.lean#L260) · [第 73 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 74 条 · 条件义务](条文补录401.lean#L561) · [第 75 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 76 条 · 阶段义务](条文补录501.lean#L171) · [第 77 条 · 阶段义务](条文补录501.lean#L184) · [第 78 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 79 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 80 条 · 可选申请及提议](条文补录3101.lean#L418) · [第 81 条 · 并列义务](条文补录401.lean#L574) · [第 82 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 83 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 84 条 · 义务](行为规范001.lean#L376) · [第 85 条 · 支持事项](条文补录1501.lean#L152) · [第 86 条 · 阶段义务](条文补录501.lean#L197) · [第 87 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 88 条 · 制度建立和完善分项核对](条文补录7201.lean#L101) · [第 89 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 90 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 91 条 · 条件义务](条文补录401.lean#L587) · [第 92 条 · 主体许可行为](条文补录901.lean#L272) · [第 93 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 94 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 95 条 · 列明手段与对应事项核对](条文补录14814.lean#L26) · [第 96 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 97 条 · 法律行政法规转致](条文补录1001.lean#L130) · [第 98 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 99 条 · 何时开始施行](条文补录14202.lean#L244) |
| [上海市会展业条例](原文/上海市会展业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556) | 55 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L383) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [7](上海市会展业条例.lean#L37) · [第 8 条 · 义务](行为规范001.lean#L387) · [第 9 条 · 义务](行为规范001.lean#L391) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 12 条 · 加强工作](条文补录1701.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L395) · [第 14 条 · 并列两项任务](条文补录1101.lean#L286) · [第 15 条 · 义务](行为规范001.lean#L399) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 17 条 · 义务](行为规范001.lean#L403) · [第 18 条 · 义务](行为规范001.lean#L407) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L349) · [20](上海市会展业条例.lean#L47) · [第 21 条 · 会同办理](条文补录1201.lean#L273) · [第 22 条 · 制定编制主体](条文补录2201.lean#L116) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 24 条 · 义务](行为规范001.lean#L411) · [第 25 条 · 条件义务](条文补录401.lean#L600) · [第 26 条 · 义务](行为规范001.lean#L415) · [第 27 条 · 义务](行为规范001.lean#L419) · [第 28 条 · 并列三项任务](条文补录1101.lean#L299) · [第 29 条 · 义务](行为规范001.lean#L423) · [第 30 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 31 条 · 义务](行为规范001.lean#L427) · [第 32 条 · 鼓励事项](条文补录1501.lean#L166) · [33](上海市会展业条例.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L431) · [第 35 条 · 义务](行为规范001.lean#L435) · [第 36 条 · 义务](行为规范001.lean#L439) · [第 37 条 · 阶段义务](条文补录501.lean#L210) · [第 38 条 · 两项禁止](条文补录601.lean#L261) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 40 条 · 鼓励事项](条文补录1501.lean#L180) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L264) · [第 42 条 · 义务](行为规范001.lean#L443) · [第 43 条 · 义务](行为规范001.lean#L447) · [第 44 条 · 职责分工事项](条文补录801.lean#L116) · [第 45 条 · 支持事项](条文补录1501.lean#L194) · [第 46 条 · 加强工作](条文补录1701.lean#L77) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 48 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 50 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L613) · [第 52 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 53 条 · 可选行为及其限定核对](条文补录7601.lean#L188) · [第 54 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 55 条 · 何时开始施行](条文补录14202.lean#L258) |
| [上海市住宅物业管理规定](原文/上海市住宅物业管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707) | 95 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L233) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L29) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L454) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 9 条 · 日数余量](条文补录001.lean#L373) · [第 10 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 11 条 · 清单义务适用](条文补录2001.lean#L55) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 14 条 · 日数余量](条文补录001.lean#L388) · [第 15 条 · 日数余量](条文补录001.lean#L407) · [第 16 条 · 日数余量](条文补录001.lean#L424) · [17](上海市住宅物业管理规定.lean#L11) · [第 18 条 · 业主参与及分类表决](条文补录201.lean#L30) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 20 条 · 分项义务](条文补录301.lean#L249) · [第 21 条 · 日数余量](条文补录001.lean#L447) · [第 22 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 23 条 · 日数余量](条文补录001.lean#L466) · [第 24 条 · 可选决策程序](条文补录3101.lean#L432) · [第 25 条 · 组织职责核对](条文补录2801.lean#L104) · [第 26 条 · 日数余量](条文补录001.lean#L487) · [第 27 条 · 义务](行为规范001.lean#L458) · [第 28 条 · 日数余量](条文补录001.lean#L503) · [第 29 条 · 日数余量](条文补录001.lean#L523) · [第 30 条 · 日数余量](条文补录001.lean#L538) · [第 31 条 · 列举情形之一](条文补录301.lean#L278) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 33 条 · 条件义务](条文补录401.lean#L626) · [第 34 条 · 日数余量](条文补录001.lean#L551) · [第 35 条 · 分项义务](条文补录301.lean#L300) · [第 36 条 · 可选事项正反记录核对](条文补录9701.lean#L292) · [第 37 条 · 义务](行为规范001.lean#L462) · [第 38 条 · 义务](行为规范001.lean#L466) · [第 39 条 · 阶段义务](条文补录501.lean#L223) · [第 40 条 · 义务](行为规范001.lean#L470) · [第 41 条 · 事前履责分支核对](条文补录3701.lean#L306) · [第 42 条 · 日数余量](条文补录001.lean#L564) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 44 条 · 日数余量](条文补录001.lean#L580) · [第 45 条 · 分项义务](条文补录301.lean#L320) · [第 46 条 · 提前量](条文补录101.lean#L416) · [第 47 条 · 并列两项任务](条文补录1101.lean#L312) · [第 48 条 · 周期办理](条文补录1201.lean#L286) · [第 49 条 · 分句条件义务](条文补录601.lean#L287) · [第 50 条 · 期限余量](数值规则.lean#L190) · [第 51 条 · 可选委托、授权及邀请](条文补录3101.lean#L446) · [第 52 条 · 义务](行为规范001.lean#L474) · [第 53 条 · 业主参与及过半同意](条文补录201.lean#L49) · [第 54 条 · 日数余量](条文补录001.lean#L604) · [第 55 条 · 义务](行为规范001.lean#L478) · [第 56 条 · 禁止行为](条文补录001.lean#L620) · [第 57 条 · 阶段义务](条文补录501.lean#L236) · [第 58 条 · 义务与禁止](条文补录601.lean#L300) · [第 59 条 · 阶段义务](条文补录501.lean#L249) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 61 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 62 条 · 条件许可行为](条文补录901.lean#L285) · [第 63 条 · 义务](行为规范001.lean#L482) · [第 64 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 65 条 · 日数余量](条文补录001.lean#L643) · [第 66 条 · 并列行为核对](条文补录2301.lean#L68) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 68 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 69 条 · 业主参与及分类表决](条文补录201.lean#L73) · [第 70 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 71 条 · 条件许可行为](条文补录901.lean#L298) · [第 72 条 · 义务](行为规范001.lean#L486) · [第 73 条 · 阶段义务](条文补录501.lean#L262) · [第 74 条 · 及时办理](条文补录1201.lean#L299) · [第 75 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 76 条 · 条件义务](条文补录401.lean#L639) · [第 77 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 78 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 79 条 · 分句条件义务](条文补录601.lean#L313) · [第 80 条 · 罚款区间](条文补录001.lean#L661) · [第 81 条 · 罚款区间](条文补录001.lean#L674) · [第 82 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 83 条 · 罚款区间](条文补录001.lean#L687) · [第 84 条 · 罚款区间](条文补录001.lean#L700) · [第 85 条 · 罚款区间](条文补录001.lean#L713) · [第 86 条 · 罚款区间](条文补录001.lean#L726) · [第 87 条 · 罚款区间](条文补录001.lean#L739) · [第 88 条 · 罚款区间](条文补录001.lean#L752) · [第 89 条 · 限期指令核对](条文补录2601.lean#L12) · [第 90 条 · 条件授权分支核对](条文补录3701.lean#L320) · [第 91 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 92 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 93 条 · 义务](行为规范001.lean#L490) · [第 94 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 95 条 · 何时开始施行](条文补录14202.lean#L272) |
| [上海市住房公积金管理若干规定](原文/上海市住房公积金管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 职责分工事项](条文补录801.lean#L146) · [3](上海市住房公积金管理若干规定.lean#L11) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 6 条 · 日数余量](条文补录001.lean#L765) · [第 7 条 · 列举情形之一](条文补录301.lean#L340) · [第 8 条 · 工作日数余量](条文补录001.lean#L780) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L209) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L334) · [第 12 条 · 阶段义务](条文补录501.lean#L275) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 14 条 · 前件和对应事项之事前办理](条文补录19501.lean#L170) · [第 15 条 · 办理程度核对](条文补录2501.lean#L130) · [第 16 条 · 日数余量](条文补录001.lean#L794) · [第 17 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 18 条 · 倍数罚款](条文补录101.lean#L429) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L348) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L332) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 23 条 · 何时开始施行](条文补录14202.lean#L286) |
| [上海市住房租赁条例](原文/上海市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L363) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L288) · [9](上海市住房租赁条例.lean#L66) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 12 条 · 义务](行为规范001.lean#L497) · [第 13 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L501) · [第 15 条 · 分项义务](条文补录301.lean#L379) · [第 16 条 · 签署事项核对](条文补录3001.lean#L64) · [第 17 条 · 并列义务](条文补录401.lean#L652) · [第 18 条 · 条件义务](条文补录401.lean#L665) · [第 19 条 · 分项义务](条文补录301.lean#L402) · [第 20 条 · 分项义务](条文补录301.lean#L423) · [第 21 条 · 鼓励事项](条文补录1501.lean#L222) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 23 条 · 期限余量](数值规则.lean#L223) · [第 24 条 · 并列两项任务](条文补录1101.lean#L325) · [第 25 条 · 条件义务](条文补录401.lean#L678) · [第 26 条 · 数量下限](条文补录101.lean#L444) · [第 27 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 28 条 · 如实提供](条文补录1201.lean#L312) · [第 29 条 · 分句条件义务](条文补录601.lean#L326) · [第 30 条 · 并列行为核对](条文补录2301.lean#L82) · [第 31 条 · 分项禁止](条文补录301.lean#L443) · [第 32 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 36 条 · 分项义务](条文补录301.lean#L465) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 38 条 · 数量上限](条文补录101.lean#L457) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 40 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 41 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 42 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 43 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 44 条 · 鼓励事项](条文补录1501.lean#L236) · [第 45 条 · 并列两项任务](条文补录1101.lean#L338) · [第 46 条 · 政策表述与方式](条文补录1901.lean#L377) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [48](上海市住房租赁条例.lean#L11) · [第 49 条 · 义务](行为规范001.lean#L505) · [第 50 条 · 支持事项](条文补录1501.lean#L250) · [第 51 条 · 分句条件义务](条文补录601.lean#L339) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 53 条 · 罚款区间](条文补录001.lean#L807) · [第 54 条 · 罚款区间](条文补录001.lean#L820) · [第 55 条 · 罚款区间](条文补录001.lean#L834) · [第 56 条 · 罚款区间](条文补录001.lean#L847) · [第 57 条 · 罚款区间](条文补录001.lean#L861) · [第 58 条 · 限期指令核对](条文补录2601.lean#L26) · [第 59 条 · 罚款区间](条文补录001.lean#L874) · [第 60 条 · 罚款区间](条文补录001.lean#L888) · [第 61 条 · 罚款区间](条文补录001.lean#L902) · [62](上海市住房租赁条例.lean#L29) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 64 条 · 制定编制主体](条文补录2201.lean#L129) · [第 65 条 · 何时开始施行](条文补录14202.lean#L300) |
| [上海市促进中小企业发展条例](原文/上海市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L645) · [第 4 条 · 分项义务](条文补录301.lean#L562) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 6 条 · 鼓励事项](条文补录1501.lean#L278) · [第 7 条 · 义务](行为规范001.lean#L649) · [第 8 条 · 义务](行为规范001.lean#L653) · [第 9 条 · 义务](行为规范001.lean#L657) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [12](上海市促进中小企业发展条例.lean#L11) · [第 13 条 · 可选行为记录](条文补录9901.lean#L240) · [14](上海市促进中小企业发展条例.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L661) · [第 16 条 · 支持事项](条文补录1501.lean#L292) · [第 17 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 18 条 · 鼓励事项](条文补录1501.lean#L306) · [第 19 条 · 义务](行为规范001.lean#L665) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 21 条 · 义务](行为规范001.lean#L669) · [第 22 条 · 鼓励事项](条文补录1501.lean#L320) · [第 23 条 · 义务](行为规范001.lean#L673) · [第 24 条 · 鼓励事项](条文补录1501.lean#L334) · [第 25 条 · 条件许可行为](条文补录901.lean#L311) · [第 26 条 · 义务](行为规范001.lean#L677) · [第 27 条 · 义务](行为规范001.lean#L681) · [第 28 条 · 并列两项任务](条文补录1101.lean#L442) · [第 29 条 · 义务](行为规范001.lean#L685) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 31 条 · 义务](行为规范001.lean#L689) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 33 条 · 义务](行为规范001.lean#L693) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 35 条 · 义务](行为规范001.lean#L697) · [第 36 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 37 条 · 加强工作](条文补录1701.lean#L90) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 39 条 · 义务](行为规范001.lean#L701) · [第 40 条 · 义务](行为规范001.lean#L705) · [第 41 条 · 义务](行为规范001.lean#L709) · [第 42 条 · 条件下的两项禁止](条文补录601.lean#L404) · [第 43 条 · 分项禁止](条文补录301.lean#L586) · [第 44 条 · 条件许可行为](条文补录901.lean#L324) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 47 条 · 何时开始施行](条文补录14202.lean#L342) |
| [上海市促进农业科技进步若干规定](原文/上海市促进农业科技进步若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L607) · [3](上海市促进农业科技进步若干规定.lean#L39) · [第 4 条 · 并列两项任务](条文补录1101.lean#L455) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 鼓励事项](条文补录1501.lean#L348) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [8](上海市促进农业科技进步若干规定.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L716) · [第 10 条 · 义务](行为规范001.lean#L720) · [第 11 条 · 义务](行为规范001.lean#L724) · [第 12 条 · 义务](行为规范001.lean#L728) · [第 13 条 · 并列三项任务](条文补录1101.lean#L468) · [第 14 条 · 义务](行为规范001.lean#L732) · [第 15 条 · 会同办理](条文补录1201.lean#L351) · [第 16 条 · 义务](行为规范001.lean#L736) · [第 17 条 · 义务](行为规范001.lean#L740) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 21 条 · 何时开始施行](条文补录14202.lean#L356) |
| [上海市促进多元化解矛盾纠纷条例](原文/上海市促进多元化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc) | 72 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L623) · [第 3 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 4 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 5 条 · 及时办理](条文补录1201.lean#L364) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 协调职责核对](条文补录2801.lean#L156) · [第 8 条 · 分工和事项分别核对](条文补录14808.lean#L10) · [第 9 条 · 并列三项任务](条文补录1101.lean#L481) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 13 条 · 办理管理主体](条文补录2201.lean#L181) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 16 条 · 条件义务](条文补录401.lean#L756) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 18 条 · 义务](行为规范001.lean#L747) · [第 19 条 · 义务](行为规范001.lean#L751) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 21 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 22 条 · 义务](行为规范001.lean#L755) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L759) · [第 25 条 · 条件许可行为](条文补录901.lean#L337) · [第 26 条 · 可选办理方式](条文补录3101.lean#L460) · [27](上海市促进多元化解矛盾纠纷条例.lean#L11) · [第 28 条 · 分句条件义务](条文补录601.lean#L417) · [第 29 条 · 条件许可行为](条文补录901.lean#L350) · [第 30 条 · 条件许可行为](条文补录901.lean#L363) · [第 31 条 · 条件义务](条文补录401.lean#L769) · [第 32 条 · 可选办理方式](条文补录3101.lean#L474) · [第 33 条 · 并列原则核对](条文补录1401.lean#L91) · [第 34 条 · 鼓励事项](条文补录1501.lean#L376) · [第 35 条 · 按项核对可选方式](条文补录9301.lean#L148) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 37 条 · 条件义务](条文补录401.lean#L782) · [第 38 条 · 法律转致](条文补录1001.lean#L221) · [第 39 条 · 条件许可行为](条文补录901.lean#L376) · [40](上海市促进多元化解矛盾纠纷条例.lean#L26) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 42 条 · 条件义务](条文补录401.lean#L795) · [第 43 条 · 鼓励事项](条文补录1501.lean#L390) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 46 条 · 义务](行为规范001.lean#L763) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 48 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 51 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 52 条 · 可选行为记录](条文补录9901.lean#L259) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 54 条 · 健全或完善事项](条文补录1601.lean#L350) · [第 55 条 · 结合特定情况办理](条文补录1801.lean#L220) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 57 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 59 条 · 分句条件义务](条文补录601.lean#L443) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 62 条 · 可选行为记录](条文补录9901.lean#L278) · [第 63 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 64 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 65 条 · 可选程序对象核对](条文补录14824.lean#L12) · [第 66 条 · 义务](行为规范001.lean#L767) · [第 67 条 · 并列义务](条文补录401.lean#L808) · [第 68 条 · 明示途径核对](条文补录2701.lean#L181) · [第 69 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 70 条 · 及时办理](条文补录1201.lean#L377) · [第 71 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 72 条 · 何时开始施行](条文补录14202.lean#L370) |
| [上海市促进大型科学仪器设施共享规定](原文/上海市促进大型科学仪器设施共享规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L234) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 4 条 · 职责分工事项](条文补录801.lean#L236) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 6 条 · 办理管理主体](条文补录2201.lean#L194) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L101) · [第 8 条 · 明确事项核对](条文补录3001.lean#L77) · [第 9 条 · 会同办理](条文补录1201.lean#L390) · [第 10 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 11 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 12 条 · 义务限定核对·接收方](条文补录10001.lean#L138) · [第 13 条 · 期限余量](数值规则.lean#L279) · [第 14 条 · 阶段义务](条文补录501.lean#L327) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 16 条 · 主体许可行为](条文补录901.lean#L389) · [第 17 条 · 并列义务](条文补录401.lean#L821) · [第 18 条 · 可选办理依据核对](条文补录6301.lean#L58) · [第 19 条 · 当时履责分支核对](条文补录3701.lean#L432) · [第 20 条 · 可选申请及提议](条文补录3101.lean#L488) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L363) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [28](上海市促进大型科学仪器设施共享规定.lean#L11) · [第 29 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 32 条 · 参照依据与可比性记录](条文补录13501.lean#L106) · [第 33 条 · 何时开始施行](条文补录001.lean#L1137) |
| [上海市促进家庭农场发展条例](原文/上海市促进家庭农场发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L639) · [第 3 条 · 职责分工事项](条文补录801.lean#L251) · [第 4 条 · 并列义务](条文补录401.lean#L834) · [第 5 条 · 可选办理方式](条文补录3101.lean#L502) · [第 6 条 · 数量下限](条文补录101.lean#L470) · [7](上海市促进家庭农场发展条例.lean#L11) · [第 8 条 · 明示途径核对](条文补录2701.lean#L194) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 11 条 · 义务](行为规范001.lean#L774) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 13 条 · 组织职责核对](条文补录2801.lean#L195) · [第 14 条 · 条件义务](条文补录401.lean#L847) · [第 15 条 · 并列三项任务](条文补录1101.lean#L494) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 17 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 18 条 · 义务](行为规范001.lean#L778) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 20 条 · 义务](行为规范001.lean#L782) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 22 条 · 鼓励事项](条文补录1501.lean#L404) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 25 条 · 何时开始施行](条文补录14202.lean#L384) |
| [上海市促进科技成果转化条例](原文/上海市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L672) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 4 条 · 另有规定例外核对](条文补录8001.lean#L176) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 6 条 · 加强工作](条文补录1701.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L796) · [第 8 条 · 可选委托记录](条文补录9901.lean#L297) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 10 条 · 按项核对可选方式](条文补录9301.lean#L182) · [第 11 条 · 支持事项](条文补录1501.lean#L418) · [第 12 条 · 并列两项任务](条文补录1101.lean#L507) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 17 条 · 鼓励事项](条文补录1501.lean#L432) · [第 18 条 · 报告报送要求](条文补录2401.lean#L102) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L199) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 24 条 · 并列四项任务](条文补录1101.lean#L520) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 27 条 · 义务](行为规范001.lean#L800) · [第 28 条 · 普遍禁止](条文补录701.lean#L144) · [第 29 条 · 阶段义务](条文补录501.lean#L340) · [第 30 条 · 会同办理](条文补录1201.lean#L403) · [第 31 条 · 分句条件义务](条文补录601.lean#L521) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 33 条 · 事后履责分支核对](条文补录3701.lean#L446) · [第 34 条 · 比例下限](条文补录101.lean#L497) · [第 35 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L460) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L286) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L299) · [42](上海市促进科技成果转化条例.lean#L11) · [第 43 条 · 何时开始施行](条文补录14202.lean#L412) |
| [上海市促进虹桥国际中央商务区发展条例](原文/上海市促进虹桥国际中央商务区发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 4 条 · 义务](行为规范001.lean#L807) · [第 5 条 · 分项义务](条文补录301.lean#L690) · [第 6 条 · 周期办理](条文补录1201.lean#L416) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L131) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 13 条 · 会同办理](条文补录1201.lean#L429) · [第 14 条 · 会同分工核对](条文补录4401.lean#L60) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 17 条 · 义务限定核对·所涉对象](条文补录10001.lean#L159) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 22 条 · 鼓励事项](条文补录1501.lean#L446) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 24 条 · 支持事项](条文补录1501.lean#L460) · [第 25 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 27 条 · 促进职责核对](条文补录2801.lean#L221) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 29 条 · 支持事项](条文补录1501.lean#L474) · [第 30 条 · 支持事项](条文补录1501.lean#L488) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [35](上海市促进虹桥国际中央商务区发展条例.lean#L38) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 38 条 · 条件许可行为](条文补录901.lean#L415) · [第 39 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 44 条 · 义务](行为规范001.lean#L811) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L544) · [第 46 条 · 会同办理](条文补录1201.lean#L442) · [47](上海市促进虹桥国际中央商务区发展条例.lean#L49) · [第 48 条 · 支持事项](条文补录1501.lean#L502) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 50 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 51 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 52 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [53](上海市促进虹桥国际中央商务区发展条例.lean#L59) · [第 54 条 · 并列行为核对](条文补录2301.lean#L96) · [第 55 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [56](上海市促进虹桥国际中央商务区发展条例.lean#L11) · [57](上海市促进虹桥国际中央商务区发展条例.lean#L69) · [第 58 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [59](上海市促进虹桥国际中央商务区发展条例.lean#L79) · [第 60 条 · 鼓励事项](条文补录1501.lean#L516) · [第 61 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 62 条 · 支持事项](条文补录1501.lean#L530) · [第 63 条 · 支持事项](条文补录1501.lean#L544) · [第 64 条 · 可选申请及提议](条文补录3101.lean#L516) · [第 65 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 66 条 · 鼓励事项](条文补录1501.lean#L558) · [第 67 条 · 可选办理方式](条文补录3101.lean#L530) · [第 68 条 · 范围含有明示项目](条文补录21201.lean#L56) · [第 69 条 · 何时开始施行](条文补录14202.lean#L426) |
| [上海市促进邮轮经济发展若干规定](原文/上海市促进邮轮经济发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 3 条 · 制度建立和完善分项核对](条文补录7201.lean#L146) · [第 4 条 · 职责分工事项](条文补录801.lean#L281) · [第 5 条 · 义务](行为规范001.lean#L818) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L563) · [7](上海市促进邮轮经济发展若干规定.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 9 条 · 并列两项任务](条文补录1101.lean#L533) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L161) · [第 12 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L201) · [第 13 条 · 工作措施与目标分列核对](条文补录14820.lean#L31) · [第 14 条 · 并列四项任务](条文补录1101.lean#L546) · [第 15 条 · 义务](行为规范001.lean#L822) · [第 16 条 · 义务](行为规范001.lean#L826) · [第 17 条 · 义务](行为规范001.lean#L830) · [第 18 条 · 会同办理](条文补录1201.lean#L455) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L468) · [第 21 条 · 并列两项任务](条文补录1101.lean#L559) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 23 条 · 加强工作](条文补录1701.lean#L116) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L582) · [第 26 条 · 制度建立和完善分项核对](条文补录7201.lean#L176) · [第 27 条 · 何时开始施行](条文补录14202.lean#L440) |
| [上海市促进长三角政务服务“一网通办”规定](原文/上海市促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 4 条 · 明确事项核对](条文补录3001.lean#L90) · [第 5 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [6](上海市促进长三角政务服务“一网通办”规定.lean#L11) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 13 条 · 完整前件与应办分支](条文补录13201.lean#L45) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 15 条 · 何时开始施行](条文补录14202.lean#L454) |
| [上海市促进长三角生态绿色一体化发展示范区高质量发展条例](原文/上海市促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df) | 66 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 4 条 · 义务](行为规范001.lean#L837) · [第 5 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 10 条 · 分项义务](条文补录301.lean#L718) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 13 条 · 层级权限核对](条文补录4701.lean#L73) · [14](上海市促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 17 条 · 并列行为核对](条文补录2301.lean#L110) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 19 条 · 规划方案核对](条文补录1401.lean#L104) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 21 条 · 办理程度核对](条文补录2501.lean#L182) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L601) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L221) · [第 27 条 · 义务](行为规范001.lean#L841) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 33 条 · 工作措施与目标分列核对](条文补录15009.lean#L31) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 40 条 · 支持事项](条文补录1501.lean#L572) · [第 41 条 · 支持事项](条文补录1501.lean#L586) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 54 条 · 可选决策程序](条文补录3101.lean#L544) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1175) · [57](上海市促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L32) · [第 58 条 · 许可条件与依据](条文补录2101.lean#L272) · [第 59 条 · 义务](行为规范001.lean#L845) · [第 60 条 · 义务](行为规范001.lean#L849) · [第 61 条 · 指定主体共同办理的核对](条文补录13901.lean#L214) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L1203) · [64](上海市促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L59) · [第 65 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 66 条 · 何时开始施行](条文补录14202.lean#L468) |
| [上海市信访条例](原文/上海市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 4 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 5 条 · 分项义务](条文补录301.lean#L755) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 7 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 9 条 · 村居委员会职责](条文补录701.lean#L157) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 义务](行为规范001.lean#L871) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L236) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 15 条 · 分项义务](条文补录301.lean#L773) · [16](上海市信访条例.lean#L64) · [第 17 条 · 条件义务](条文补录401.lean#L886) · [第 18 条 · 数量上限](条文补录101.lean#L514) · [第 19 条 · 义务](行为规范001.lean#L875) · [第 20 条 · 分项义务](条文补录301.lean#L792) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 22 条 · 义务](行为规范001.lean#L879) · [第 23 条 · 分项义务](条文补录301.lean#L815) · [第 24 条 · 条件义务](条文补录401.lean#L899) · [第 25 条 · 阶段义务](条文补录501.lean#L366) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 28 条 · 公示公开要求](条文补录2401.lean#L115) · [第 29 条 · 逐项权限核对](条文补录4301.lean#L60) · [第 30 条 · 日数余量](条文补录001.lean#L1214) · [第 31 条 · 日数余量](条文补录001.lean#L1231) · [第 32 条 · 加强工作](条文补录1701.lean#L129) · [第 33 条 · 逐项权限核对](条文补录4301.lean#L76) · [第 34 条 · 日数余量](条文补录001.lean#L1248) · [第 35 条 · 日数余量](条文补录001.lean#L1264) · [36](上海市信访条例.lean#L11) · [第 37 条 · 期限余量](数值规则.lean#L323) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 39 条 · 日数余量](条文补录001.lean#L1280) · [第 40 条 · 日数余量](条文补录001.lean#L1294) · [第 41 条 · 日数余量](条文补录001.lean#L1308) · [42](上海市信访条例.lean#L34) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 44 条 · 分句条件义务](条文补录601.lean#L534) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L249) · [第 46 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [47](上海市信访条例.lean#L74) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 52 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 53 条 · 何时开始施行](条文补录14202.lean#L496) |
| [上海市公共卫生应急管理条例](原文/上海市公共卫生应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34) | 85 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L836) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 4 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L26) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 7 条 · 义务](行为规范001.lean#L886) · [第 8 条 · 分句条件义务](条文补录601.lean#L560) · [第 9 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L620) · [第 13 条 · 义务](行为规范001.lean#L890) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 15 条 · 村居委员会职责](条文补录701.lean#L170) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 17 条 · 义务](行为规范001.lean#L894) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 19 条 · 义务](行为规范001.lean#L898) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L639) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 26 条 · 义务](行为规范001.lean#L902) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 28 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 29 条 · 并列两项任务](条文补录1101.lean#L572) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 31 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 33 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 35 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 36 条 · 立即办理](条文补录1201.lean#L481) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 38 条 · 立即办理](条文补录1201.lean#L494) · [第 39 条 · 阶段义务](条文补录501.lean#L379) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 42 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 43 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 44 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 46 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L48) · [第 47 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 49 条 · 条件下的义务与禁止](条文补录601.lean#L573) · [第 50 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 51 条 · 条件下的义务与禁止](条文补录601.lean#L586) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 53 条 · 义务](行为规范001.lean#L906) · [第 54 条 · 及时办理](条文补录1201.lean#L507) · [第 55 条 · 义务](行为规范001.lean#L910) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 57 条 · 制定文件](条文补录1601.lean#L454) · [第 58 条 · 阶段义务](条文补录501.lean#L392) · [第 59 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 60 条 · 分句条件义务](条文补录601.lean#L599) · [第 61 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 62 条 · 义务](行为规范001.lean#L914) · [第 63 条 · 并列两项任务](条文补录1101.lean#L585) · [第 64 条 · 加强工作](条文补录1701.lean#L142) · [65](上海市公共卫生应急管理条例.lean#L37) · [66](上海市公共卫生应急管理条例.lean#L47) · [第 67 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 68 条 · 及时办理](条文补录1201.lean#L520) · [第 69 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 70 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 71 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 72 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 73 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 74 条 · 加强工作](条文补录1701.lean#L155) · [第 75 条 · 及时办理](条文补录1201.lean#L533) · [76](上海市公共卫生应急管理条例.lean#L11) · [第 77 条 · 并列义务](条文补录401.lean#L912) · [第 78 条 · 明示途径核对](条文补录2701.lean#L207) · [第 79 条 · 及时办理](条文补录1201.lean#L546) · [第 80 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 81 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 84 条 · 本法规的违反与遵守](条文补录32601.lean#L8) · [第 85 条 · 何时开始施行](条文补录14401.lean#L42) |
| [上海市公共场所控制吸烟条例](原文/上海市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](上海市公共场所控制吸烟条例.lean#L11) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 5 条 · 义务](行为规范001.lean#L928) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 7 条 · 层级权限核对](条文补录4701.lean#L88) · [第 8 条 · 分项义务](条文补录301.lean#L868) · [第 9 条 · 分项义务](条文补录301.lean#L888) · [第 10 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 11 条 · 周期办理](条文补录1201.lean#L585) · [第 12 条 · 义务](行为规范001.lean#L932) · [第 13 条 · 义务](行为规范001.lean#L936) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 17 条 · 义务](行为规范001.lean#L940) · [第 18 条 · 罚款区间](条文补录001.lean#L1339) · [第 19 条 · 罚款区间](数值规则.lean#L350) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 23 条 · 何时开始施行](条文补录14202.lean#L510) |
| [上海市公共文化服务保障与促进条例](原文/上海市公共文化服务保障与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [3](上海市公共文化服务保障与促进条例.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L251) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 8 条 · 各级职责](条文补录701.lean#L209) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L677) · [第 11 条 · 社会公开](条文补录1201.lean#L598) · [第 12 条 · 义务](行为规范001.lean#L947) · [第 13 条 · 义务](行为规范001.lean#L951) · [第 14 条 · 义务](行为规范001.lean#L955) · [第 15 条 · 义务](行为规范001.lean#L959) · [第 16 条 · 推动职责核对](条文补录2801.lean#L234) · [第 17 条 · 义务](行为规范001.lean#L963) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 19 条 · 办理程度核对](条文补录2501.lean#L208) · [第 20 条 · 条件义务](条文补录401.lean#L938) · [第 21 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [22](上海市公共文化服务保障与促进条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L967) · [第 24 条 · 鼓励事项](条文补录1501.lean#L670) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 26 条 · 各级职责](条文补录701.lean#L222) · [第 27 条 · 组织活动](条文补录1701.lean#L168) · [第 28 条 · 各级职责](条文补录701.lean#L235) · [第 29 条 · 义务](行为规范001.lean#L971) · [第 30 条 · 各级职责](条文补录701.lean#L248) · [第 31 条 · 各级职责](条文补录701.lean#L261) · [第 32 条 · 鼓励事项](条文补录1501.lean#L684) · [第 33 条 · 各级职责](条文补录701.lean#L274) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L698) · [第 35 条 · 鼓励事项](条文补录1501.lean#L712) · [第 36 条 · 并列两项任务](条文补录1101.lean#L611) · [第 37 条 · 各级职责](条文补录701.lean#L287) · [38](上海市公共文化服务保障与促进条例.lean#L49) · [第 39 条 · 义务](行为规范001.lean#L975) · [第 40 条 · 义务](行为规范001.lean#L979) · [第 41 条 · 义务](行为规范001.lean#L983) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 43 条 · 加强工作](条文补录1701.lean#L181) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 46 条 · 明示途径核对](条文补录2701.lean#L220) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L558) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 49 条 · 义务](行为规范001.lean#L987) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 51 条 · 鼓励与支持事项](条文补录1501.lean#L726) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 54 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 55 条 · 另有规定例外核对](条文补录8001.lean#L206) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 57 条 · 支持职责核对](条文补录2801.lean#L247) · [第 58 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L506) · [第 59 条 · 并列四项任务](条文补录1101.lean#L624) · [第 60 条 · 义务](行为规范001.lean#L991) · [第 61 条 · 义务](行为规范001.lean#L995) · [第 62 条 · 健全或完善事项](条文补录1601.lean#L532) · [第 63 条 · 周期办理](条文补录1201.lean#L611) · [第 64 条 · 义务](行为规范001.lean#L999) · [第 65 条 · 办理程度核对](条文补录2501.lean#L221) · [第 66 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 67 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 69 条 · 何时开始施行](条文补录14202.lean#L524) |
| [上海市公共汽车和电车客运管理条例](原文/上海市公共汽车和电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647) | 55 | [1](上海市公共汽车和电车客运管理条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 5 条 · 义务](行为规范001.lean#L1006) · [第 6 条 · 并列原则核对](条文补录1401.lean#L169) · [第 7 条 · 所据情况和办理记录](条文补录10901.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L1010) · [第 9 条 · 义务](行为规范001.lean#L1014) · [第 10 条 · 义务](行为规范001.lean#L1018) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 12 条 · 数量上限](条文补录101.lean#L525) · [第 13 条 · 全部条件](条文补录001.lean#L1352) · [第 14 条 · 可选事项正反记录核对](条文补录9701.lean#L492) · [第 15 条 · 义务](行为规范001.lean#L1022) · [16](上海市公共汽车和电车客运管理条例.lean#L23) · [第 17 条 · 义务](行为规范001.lean#L1026) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 19 条 · 规定要求核对](条文补录1401.lean#L182) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 23 条 · 阶段义务](条文补录501.lean#L405) · [第 24 条 · 分句条件义务](条文补录601.lean#L625) · [25](上海市公共汽车和电车客运管理条例.lean#L35) · [26](上海市公共汽车和电车客运管理条例.lean#L50) · [第 27 条 · 任一情形](条文补录001.lean#L1371) · [第 28 条 · 阶段义务](条文补录501.lean#L418) · [第 29 条 · 义务](行为规范001.lean#L1030) · [第 30 条 · 立即办理](条文补录1201.lean#L624) · [第 31 条 · 清单义务适用](条文补录2001.lean#L97) · [第 32 条 · 列举情形之一](条文补录301.lean#L909) · [33](上海市公共汽车和电车客运管理条例.lean#L64) · [第 34 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 35 条 · 义务](行为规范001.lean#L1034) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 37 条 · 并列行为核对](条文补录2301.lean#L124) · [第 38 条 · 规定要求核对](条文补录1401.lean#L195) · [第 39 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 40 条 · 义务](行为规范001.lean#L1038) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 42 条 · 加强工作](条文补录1701.lean#L194) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 44 条 · 期限余量](数值规则.lean#L363) · [第 45 条 · 工作日数余量](条文补录001.lean#L1388) · [第 46 条 · 罚款区间](条文补录001.lean#L1401) · [第 47 条 · 罚款区间](条文补录001.lean#L1414) · [第 48 条 · 任一情形](条文补录001.lean#L1431) · [第 49 条 · 罚款区间](条文补录001.lean#L1447) · [第 50 条 · 罚款区间](条文补录001.lean#L1476) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 52 条 · 条件授权分支核对](条文补录3701.lean#L474) · [53](上海市公共汽车和电车客运管理条例.lean#L78) · [第 54 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 55 条 · 何时开始施行](条文补录14202.lean#L538) |
| [上海市公园管理条例](原文/上海市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 4 条 · 依规办理核对](条文补录3801.lean#L12) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 7 条 · 主体许可行为](条文补录901.lean#L441) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 规定要求核对](条文补录1401.lean#L208) · [第 10 条 · 分项义务](条文补录301.lean#L930) · [第 11 条 · 义务与禁止](条文补录601.lean#L638) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L156) · [13](上海市公园管理条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L1045) · [15](上海市公园管理条例.lean#L42) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 17 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 20 条 · 条件义务](条文补录401.lean#L951) · [第 21 条 · 决定审批主体](条文补录2201.lean#L207) · [第 22 条 · 必经手续要求](条文补录3501.lean#L27) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L488) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 34 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 35 条 · 何时开始施行](条文补录14202.lean#L552) |
| [上海市公安机关警务辅助人员管理条例](原文/上海市公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d) | 44 | [1](上海市公安机关警务辅助人员管理条例.lean#L11) · [2](上海市公安机关警务辅助人员管理条例.lean#L23) · [3](上海市公安机关警务辅助人员管理条例.lean#L35) · [第 4 条 · 并列原则核对](条文补录1401.lean#L221) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [7](上海市公安机关警务辅助人员管理条例.lean#L47) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L207) · [9](上海市公安机关警务辅助人员管理条例.lean#L60) · [10](上海市公安机关警务辅助人员管理条例.lean#L73) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 12 条 · 分项义务](条文补录301.lean#L949) · [第 13 条 · 任一情形](条文补录001.lean#L1497) · [14](上海市公安机关警务辅助人员管理条例.lean#L85) · [15](上海市公安机关警务辅助人员管理条例.lean#L99) · [16](上海市公安机关警务辅助人员管理条例.lean#L115) · [17](上海市公安机关警务辅助人员管理条例.lean#L134) · [18](上海市公安机关警务辅助人员管理条例.lean#L157) · [19](上海市公安机关警务辅助人员管理条例.lean#L177) · [第 20 条 · 普遍禁止](条文补录701.lean#L300) · [第 21 条 · 前件合读与选择办理](条文补录16701.lean#L11) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L651) · [23](上海市公安机关警务辅助人员管理条例.lean#L194) · [第 24 条 · 义务](行为规范001.lean#L1052) · [第 25 条 · 义务](行为规范001.lean#L1056) · [26](上海市公安机关警务辅助人员管理条例.lean#L210) · [第 27 条 · 义务](行为规范001.lean#L1060) · [28](上海市公安机关警务辅助人员管理条例.lean#L223) · [29](上海市公安机关警务辅助人员管理条例.lean#L235) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [31](上海市公安机关警务辅助人员管理条例.lean#L248) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L222) · [33](上海市公安机关警务辅助人员管理条例.lean#L260) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 35 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [36](上海市公安机关警务辅助人员管理条例.lean#L272) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L455) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 39 条 · 条件权利行使](条文补录901.lean#L454) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 41 条 · 罚款区间](数值规则.lean#L377) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 43 条 · 按参照援引核对办理](条文补录9401.lean#L88) · [第 44 条 · 何时开始施行](条文补录001.lean#L1515) |
| [上海市公路管理条例](原文/上海市公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a) | 77 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L972) · [第 4 条 · 各级职责](条文补录701.lean#L313) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 原则适用核对](条文补录3801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L1067) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 9 条 · 义务](行为规范001.lean#L1071) · [第 10 条 · 禁止](行为规范001.lean#L1075) · [第 11 条 · 协调关系核对](条文补录2701.lean#L259) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 14 条 · 条件许可行为](条文补录901.lean#L467) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 16 条 · 义务](行为规范001.lean#L1079) · [第 17 条 · 清单义务适用](条文补录2001.lean#L111) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L637) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 22 条 · 条件义务](条文补录401.lean#L964) · [第 23 条 · 分句条件禁止](条文补录601.lean#L664) · [第 24 条 · 数量下限](条文补录101.lean#L537) · [第 25 条 · 分句条件义务](条文补录601.lean#L677) · [第 26 条 · 阶段义务](条文补录501.lean#L431) · [第 27 条 · 并列义务](条文补录401.lean#L977) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L558) · [第 29 条 · 条件义务](条文补录401.lean#L990) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 31 条 · 数量下限](条文补录101.lean#L549) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 33 条 · 并列义务](条文补录401.lean#L1003) · [第 34 条 · 条件义务](条文补录401.lean#L1016) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 36 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 37 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 38 条 · 禁止](行为规范001.lean#L1083) · [39](上海市公路管理条例.lean#L11) · [40](上海市公路管理条例.lean#L36) · [第 41 条 · 条件义务](条文补录401.lean#L1029) · [第 42 条 · 条件义务](条文补录401.lean#L1042) · [第 43 条 · 禁止](行为规范001.lean#L1087) · [第 44 条 · 分句条件义务](条文补录601.lean#L690) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 46 条 · 条件权利行使](条文补录901.lean#L480) · [第 47 条 · 完整前件与应办分支](条文补录14806.lean#L11) · [第 48 条 · 期限余量](数值规则.lean#L390) · [第 49 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 50 条 · 分句条件义务](条文补录601.lean#L716) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 52 条 · 报请办理环节与受文机关](条文补录29201.lean#L44) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 54 条 · 匹配关系核对](条文补录2701.lean#L272) · [第 55 条 · 义务](行为规范001.lean#L1091) · [第 56 条 · 决定审批主体](条文补录2201.lean#L220) · [第 57 条 · 会同分工核对](条文补录4401.lean#L76) · [第 58 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 59 条 · 组织职责核对](条文补录2801.lean#L260) · [第 60 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 64 条 · 罚款区间](条文补录001.lean#L1528) · [第 65 条 · 罚款上限](条文补录101.lean#L562) · [第 66 条 · 罚款上限](条文补录101.lean#L573) · [第 67 条 · 任一情形](条文补录001.lean#L1541) · [第 68 条 · 罚款上限](条文补录101.lean#L584) · [第 69 条 · 罚款上限](条文补录101.lean#L595) · [第 70 条 · 罚款上限](条文补录101.lean#L606) · [第 71 条 · 同版引条前件](条文补录10201.lean#L30) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 73 条 · 条件义务](条文补录401.lean#L1055) · [第 74 条 · 分句条件义务](条文补录601.lean#L729) · [第 75 条 · 条件授权分支核对](条文补录3701.lean#L502) · [第 76 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 77 条 · 何时开始施行](条文补录14202.lean#L566) |
| [上海市养犬管理条例](原文/上海市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录301.lean#L988) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 4 条 · 加强工作](条文补录1701.lean#L220) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 6 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L1098) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 9 条 · 鼓励事项](条文补录1501.lean#L740) · [第 10 条 · 条件义务](条文补录401.lean#L1068) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 12 条 · 义务](行为规范001.lean#L1102) · [第 13 条 · 全部条件](条文补录001.lean#L1558) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 15 条 · 工作日数余量](条文补录001.lean#L1575) · [第 16 条 · 日数余量](条文补录001.lean#L1588) · [第 17 条 · 日数余量](条文补录001.lean#L1601) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 19 条 · 义务](行为规范001.lean#L1106) · [第 20 条 · 周期办理](条文补录1201.lean#L650) · [第 21 条 · 规定要求核对](条文补录1401.lean#L234) · [第 22 条 · 数量上限](条文补录101.lean#L617) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 24 条 · 明示途径核对](条文补录2701.lean#L285) · [第 25 条 · 立即办理](条文补录1201.lean#L663) · [第 26 条 · 鼓励事项](条文补录1501.lean#L754) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 28 条 · 立即办理](条文补录1201.lean#L676) · [第 29 条 · 前件合读与禁止行为](条文补录15301.lean#L767) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 31 条 · 主体权利行使](条文补录901.lean#L493) · [32](上海市养犬管理条例.lean#L11) · [第 33 条 · 工作日数余量](条文补录001.lean#L1617) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 35 条 · 期限余量](数值规则.lean#L403) · [36](上海市养犬管理条例.lean#L30) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L444) · [第 38 条 · 日数余量](条文补录001.lean#L1631) · [第 39 条 · 明示途径核对](条文补录2701.lean#L298) · [第 40 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 41 条 · 罚款上限](条文补录101.lean#L634) · [第 42 条 · 罚款区间](条文补录001.lean#L1646) · [第 43 条 · 罚款区间](条文补录001.lean#L1661) · [第 44 条 · 罚款区间](条文补录001.lean#L1677) · [第 45 条 · 罚款区间](条文补录001.lean#L1690) · [第 46 条 · 罚款区间](条文补录001.lean#L1703) · [第 47 条 · 罚款区间](条文补录001.lean#L1718) · [第 48 条 · 罚款区间](条文补录001.lean#L1731) · [第 49 条 · 罚款区间](条文补录001.lean#L1744) · [第 50 条 · 罚款区间](条文补录001.lean#L1758) · [第 51 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 52 条 · 罚款区间](条文补录001.lean#L1772) · [第 53 条 · 罚款区间](条文补录001.lean#L1786) · [第 54 条 · 罚款区间](条文补录001.lean#L1799) · [第 55 条 · 依法许可事项核对](条文补录5501.lean#L54) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 57 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 58 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 59 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 61 条 · 何时开始施行](条文补录14202.lean#L580) |
| [上海市养老服务条例](原文/上海市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105) | 110 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L1004) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L234) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 9 条 · 支持事项](条文补录1501.lean#L768) · [第 10 条 · 村居委员会职责](条文补录701.lean#L326) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 12 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 13 条 · 支持事项](条文补录1501.lean#L782) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 15 条 · 直接负责事项](条文补录801.lean#L371) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 17 条 · 义务](行为规范002.lean#L16) · [第 18 条 · 分句条件义务](条文补录601.lean#L742) · [第 19 条 · 标准规范核对](条文补录1401.lean#L247) · [20](上海市养老服务条例.lean#L60) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 22 条 · 整句前提与选择办理](条文补录27101.lean#L11) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 25 条 · 支持事项](条文补录1501.lean#L796) · [26](上海市养老服务条例.lean#L70) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1483) · [29](上海市养老服务条例.lean#L11) · [第 30 条 · 支持事项](条文补录1501.lean#L810) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 32 条 · 义务](行为规范002.lean#L20) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 34 条 · 义务](行为规范002.lean#L24) · [第 35 条 · 义务](行为规范002.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L1081) · [第 37 条 · 义务](行为规范002.lean#L32) · [第 38 条 · 并列义务](条文补录401.lean#L1094) · [第 39 条 · 政策表述与资格](条文补录1901.lean#L1497) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 43 条 · 按项核对政策支持](条文补录9301.lean#L216) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L696) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L715) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 49 条 · 支持事项](条文补录1501.lean#L824) · [第 50 条 · 义务](行为规范002.lean#L36) · [第 51 条 · 鼓励事项](条文补录1501.lean#L838) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 53 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 54 条 · 制度建设动作核对](条文补录7201.lean#L266) · [第 55 条 · 制定编制主体](条文补录2201.lean#L233) · [第 56 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 57 条 · 首项明确行为的选择办理](条文补录18401.lean#L130) · [第 58 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 59 条 · 可选办理方式](条文补录3101.lean#L572) · [第 60 条 · 并列三项任务](条文补录1101.lean#L637) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L734) · [第 62 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 63 条 · 分句条件义务](条文补录601.lean#L755) · [第 64 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 65 条 · 义务](行为规范002.lean#L40) · [第 66 条 · 义务](行为规范002.lean#L44) · [第 67 条 · 义务](行为规范002.lean#L48) · [第 68 条 · 义务](行为规范002.lean#L52) · [第 69 条 · 义务](行为规范002.lean#L56) · [第 70 条 · 义务](行为规范002.lean#L60) · [第 71 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [72](上海市养老服务条例.lean#L80) · [第 73 条 · 义务](行为规范002.lean#L64) · [第 74 条 · 并列两项任务](条文补录1101.lean#L650) · [第 75 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 76 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 77 条 · 义务](行为规范002.lean#L68) · [第 78 条 · 禁止行为](条文补录001.lean#L1812) · [第 79 条 · 工作措施与目标分列核对](条文补录10401.lean#L753) · [第 80 条 · 支持事项](条文补录1501.lean#L852) · [第 81 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 82 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 83 条 · 职责分工事项](条文补录801.lean#L386) · [第 84 条 · 鼓励事项](条文补录1501.lean#L866) · [第 85 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 86 条 · 条件许可行为](条文补录901.lean#L506) · [87](上海市养老服务条例.lean#L28) · [第 88 条 · 义务](行为规范002.lean#L72) · [第 89 条 · 比例下限](条文补录101.lean#L645) · [第 90 条 · 鼓励事项](条文补录1501.lean#L880) · [第 91 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 92 条 · 义务](行为规范002.lean#L76) · [第 93 条 · 并列两项任务](条文补录1101.lean#L663) · [第 94 条 · 期限余量](数值规则.lean#L416) · [第 95 条 · 并列义务](条文补录401.lean#L1107) · [第 96 条 · 义务](行为规范002.lean#L80) · [第 97 条 · 依规办理核对](条文补录3801.lean#L40) · [第 98 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 99 条 · 义务](行为规范002.lean#L84) · [第 100 条 · 义务](行为规范002.lean#L88) · [第 101 条 · 及时办理](条文补录1201.lean#L689) · [第 102 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 103 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 104 条 · 罚款区间](条文补录001.lean#L1829) · [第 105 条 · 倍数罚款](条文补录101.lean#L660) · [第 106 条 · 罚款区间](条文补录001.lean#L1853) · [第 107 条 · 罚款区间](条文补录001.lean#L1866) · [第 108 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 109 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 110 条 · 何时开始施行](条文补录14202.lean#L594) |
| [上海市出租汽车管理条例](原文/上海市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 6 条 · 办理程度核对](条文补录2501.lean#L247) · [第 7 条 · 义务](行为规范002.lean#L149) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 9 条 · 全部条件](条文补录001.lean#L1943) · [第 10 条 · 全部条件](条文补录001.lean#L1960) · [第 11 条 · 分项义务](条文补录301.lean#L1060) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 13 条 · 条件义务](条文补录401.lean#L1185) · [第 14 条 · 日数余量](条文补录001.lean#L1977) · [第 15 条 · 逐年办理](条文补录1201.lean#L728) · [第 16 条 · 期限余量](数值规则.lean#L457) · [第 17 条 · 清单义务适用](条文补录2001.lean#L125) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 19 条 · 标准规范核对](条文补录1401.lean#L260) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 21 条 · 日数余量](条文补录001.lean#L1991) · [第 22 条 · 分项义务](条文补录301.lean#L1080) · [第 23 条 · 分项义务](条文补录301.lean#L1098) · [第 24 条 · 任一情形](条文补录001.lean#L2006) · [第 25 条 · 正向行为及其限定核对](条文补录14823.lean#L12) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [28](上海市出租汽车管理条例.lean#L11) · [第 29 条 · 分句条件义务](条文补录601.lean#L794) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 32 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 33 条 · 清单义务适用](条文补录2001.lean#L139) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 36 条 · 阶段禁止](条文补录501.lean#L457) · [第 37 条 · 加强工作](条文补录1701.lean#L246) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 39 条 · 日数余量](条文补录001.lean#L2023) · [第 40 条 · 事后履责分支核对](条文补录3701.lean#L572) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L807) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 43 条 · 罚款区间](条文补录001.lean#L2037) · [第 44 条 · 罚款区间](条文补录001.lean#L2057) · [第 45 条 · 罚款区间](条文补录001.lean#L2075) · [第 46 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L83) · [第 47 条 · 罚款区间](条文补录001.lean#L2088) · [第 48 条 · 罚款区间](条文补录001.lean#L2101) · [第 49 条 · 条件许可行为](条文补录901.lean#L532) · [第 50 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 52 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 53 条 · 何时开始施行](条文补录14202.lean#L636) |
| [上海市制定地方性法规条例](原文/上海市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 9 条 · 授权范围和办理记录](条文补录10901.lean#L199) · [第 10 条 · 义务](行为规范002.lean#L156) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L600) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L614) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L628) · [第 19 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L642) · [第 21 条 · 过半数](条文补录101.lean#L747) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 24 条 · 条件义务](条文补录401.lean#L1198) · [25](上海市制定地方性法规条例.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L820) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L656) · [第 30 条 · 阶段义务](条文补录501.lean#L470) · [31](上海市制定地方性法规条例.lean#L68) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L586) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 34 条 · 可选申请及提议](条文补录3101.lean#L670) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L684) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L273) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 38 条 · 数量下限](条文补录101.lean#L760) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L600) · [第 40 条 · 议程及表决前阶段核对](条文补录5101.lean#L110) · [第 41 条 · 可选决策程序](条文补录3101.lean#L698) · [第 42 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 43 条 · 并列行为核对](条文补录2301.lean#L152) · [第 44 条 · 条件义务](条文补录401.lean#L1211) · [第 45 条 · 过半数](条文补录101.lean#L771) · [第 46 条 · 可选决策程序](条文补录3101.lean#L712) · [第 47 条 · 可选办理方式](条文补录3101.lean#L726) · [第 48 条 · 公告发布主体](条文补录2201.lean#L259) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 50 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 51 条 · 送交审议或审核与办理记录](条文补录11601.lean#L64) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L216) · [第 53 条 · 过半数](条文补录101.lean#L785) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L43) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 56 条 · 义务](行为规范002.lean#L160) · [第 57 条 · 阶段义务](条文补录501.lean#L483) · [第 58 条 · 阶段义务](条文补录501.lean#L496) · [第 59 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 60 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 61 条 · 前件合读与选择办理](条文补录15301.lean#L839) · [第 62 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 63 条 · 逐项权限核对](条文补录4301.lean#L108) · [第 64 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 65 条 · 可选行为记录](条文补录9901.lean#L335) · [第 66 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 67 条 · 办理程度核对](条文补录2501.lean#L273) · [第 68 条 · 所据情况和办理记录](条文补录10901.lean#L233) · [第 69 条 · 分句条件义务](条文补录601.lean#L833) · [第 70 条 · 可选决策程序](条文补录3101.lean#L740) · [第 71 条 · 阶段义务](条文补录501.lean#L509) · [第 72 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 73 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [75](上海市制定地方性法规条例.lean#L30) · [第 76 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 77 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 78 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L105) · [第 79 条 · 及时办理](条文补录1201.lean#L741) · [第 80 条 · 条件义务](条文补录401.lean#L1224) · [第 81 条 · 主体许可行为](条文补录901.lean#L545) · [第 82 条 · 期限余量](数值规则.lean#L470) · [第 83 条 · 本地机关的归属和特定职务](条文补录31401.lean#L121) · [第 84 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 85 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 86 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 87 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 88 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 89 条 · 何时开始施行](条文补录14202.lean#L650) |
| [上海市动物防疫条例](原文/上海市动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25) | 37 | [1](上海市动物防疫条例.lean#L11) · [2](上海市动物防疫条例.lean#L23) · [3](上海市动物防疫条例.lean#L36) · [4](上海市动物防疫条例.lean#L48) · [5](上海市动物防疫条例.lean#L61) · [6](上海市动物防疫条例.lean#L74) · [7](上海市动物防疫条例.lean#L89) · [8](上海市动物防疫条例.lean#L101) · [9](上海市动物防疫条例.lean#L113) · [10](上海市动物防疫条例.lean#L126) · [11](上海市动物防疫条例.lean#L139) · [12](上海市动物防疫条例.lean#L152) · [13](上海市动物防疫条例.lean#L166) · [14](上海市动物防疫条例.lean#L180) · [15](上海市动物防疫条例.lean#L193) · [16](上海市动物防疫条例.lean#L206) · [17](上海市动物防疫条例.lean#L222) · [18](上海市动物防疫条例.lean#L236) · [第 19 条 · 条件义务](条文补录401.lean#L1237) · [20](上海市动物防疫条例.lean#L251) · [21](上海市动物防疫条例.lean#L264) · [第 22 条 · 义务](行为规范002.lean#L167) · [23](上海市动物防疫条例.lean#L277) · [24](上海市动物防疫条例.lean#L289) · [25](上海市动物防疫条例.lean#L302) · [第 26 条 · 义务](行为规范002.lean#L171) · [27](上海市动物防疫条例.lean#L315) · [28](上海市动物防疫条例.lean#L330) · [29](上海市动物防疫条例.lean#L343) · [30](上海市动物防疫条例.lean#L358) · [31](上海市动物防疫条例.lean#L372) · [第 32 条 · 义务](行为规范002.lean#L175) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L251) · [第 34 条 · 罚款区间](数值规则.lean#L483) · [第 35 条 · 罚款区间](条文补录001.lean#L2115) · [第 36 条 · 罚款区间](条文补录001.lean#L2128) · [第 37 条 · 何时开始施行](条文补录001.lean#L2142) |
| [上海市劳动合同条例](原文/上海市劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L1120) · [第 3 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 4 条 · 义务事项明示除外核对](条文补录8601.lean#L83) · [第 5 条 · 并列原则核对](条文补录1401.lean#L273) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 7 条 · 指定主体实际经办的核对](条文补录14206.lean#L10) · [第 8 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 9 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 12 条 · 另有约定援引核对](条文补录8001.lean#L266) · [第 13 条 · 数量上限](条文补录101.lean#L798) · [第 14 条 · 主体许可行为](条文补录901.lean#L558) · [第 15 条 · 数量上限](条文补录101.lean#L810) · [第 16 条 · 数量上限](条文补录101.lean#L822) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 20 条 · 列举情形之一](条文补录301.lean#L1136) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 22 条 · 义务](行为规范002.lean#L182) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L281) · [第 24 条 · 另有约定援引核对](条文补录8001.lean#L296) · [第 25 条 · 条件义务](条文补录401.lean#L1250) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L63) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L846) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L857) · [第 30 条 · 书面办理要求核对](条文补录5801.lean#L24) · [第 31 条 · 任一情形](条文补录001.lean#L2155) · [第 32 条 · 期限余量](数值规则.lean#L496) · [第 33 条 · 任一情形](条文补录001.lean#L2171) · [第 34 条 · 任一情形](条文补录001.lean#L2189) · [第 35 条 · 提前量](条文补录101.lean#L835) · [36](上海市劳动合同条例.lean#L11) · [第 37 条 · 列举情形之一](条文补录301.lean#L1155) · [38](上海市劳动合同条例.lean#L34) · [第 39 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [第 40 条 · 提前量](条文补录101.lean#L848) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L628) · [44](上海市劳动合同条例.lean#L51) · [第 45 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 47 条 · 条件义务](条文补录401.lean#L1263) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 49 条 · 主体许可行为](条文补录901.lean#L571) · [第 50 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 51 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 52 条 · 制定编制主体](条文补录2201.lean#L272) · [第 53 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 55 条 · 条件义务](条文补录401.lean#L1276) · [第 56 条 · 限期指令核对](条文补录2601.lean#L40) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 58 条 · 明示办理依据和办理记录](条文补录10901.lean#L250) · [第 59 条 · 条件授权分支核对](条文补录3701.lean#L656) · [第 60 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 61 条 · 事项发生阶段核对](条文补录7001.lean#L176) · [第 62 条 · 何时开始施行](条文补录14202.lean#L664) |
| [上海市区人民代表大会常务委员会街道工作委员会工作条例](原文/上海市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 3 条 · 直接负责事项](条文补录801.lean#L416) · [第 4 条 · 分项义务](条文补录301.lean#L1176) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 7 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 8 条 · 条件义务](条文补录401.lean#L1289) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L286) · [11](上海市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L189) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [第 14 条 · 分句条件义务](条文补录601.lean#L859) · [第 15 条 · 并列两项任务](条文补录1101.lean#L676) · [第 16 条 · 条件许可行为](条文补录901.lean#L584) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L623) · [第 18 条 · 加强工作](条文补录1701.lean#L259) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 20 条 · 办理程度核对](条文补录2501.lean#L286) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 23 条 · 何时开始施行](条文补录14202.lean#L678) |
| [上海市区和乡镇人民代表大会代表直接选举实施细则](原文/上海市区和乡镇人民代表大会代表直接选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e) | 52 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L221) · [第 3 条 · 年满周岁](条文补录101.lean#L860) · [第 4 条 · 一次选举单一投票权](条文补录29401.lean#L8) · [第 5 条 · 本地机关的归属和特定职务](条文补录31401.lean#L137) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 7 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L1302) · [第 9 条 · 分项义务](条文补录301.lean#L1198) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 11 条 · 数量上限](条文补录101.lean#L872) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [13](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L71) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [15](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L11) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L670) · [第 17 条 · 参加职责核对](条文补录2801.lean#L299) · [第 18 条 · 本地机关的归属和特定职务](条文补录31401.lean#L153) · [19](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L28) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 21 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 23 条 · 义务中的两个备选分支](条文补录15008.lean#L12) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 25 条 · 公示公开要求](条文补录2401.lean#L128) · [第 26 条 · 期限余量](数值规则.lean#L513) · [第 27 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 28 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L222) · [第 29 条 · 条件义务](条文补录401.lean#L1315) · [第 30 条 · 先义务后禁止分句核对](条文补录4901.lean#L46) · [31](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L44) · [第 32 条 · 公示公开要求](条文补录2401.lean#L141) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 35 条 · 普遍禁止](条文补录701.lean#L352) · [第 36 条 · 分句条件义务](条文补录601.lean#L872) · [37](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L81) · [38](上海市区和乡镇人民代表大会代表直接选举实施细则.lean#L94) · [第 39 条 · 义务限定核对·实施方](条文补录10001.lean#L243) · [第 40 条 · 数量上限](条文补录101.lean#L885) · [第 41 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 42 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 43 条 · 分句条件义务](条文补录601.lean#L885) · [第 44 条 · 过半数](条文补录101.lean#L897) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 46 条 · 义务](行为规范002.lean#L196) · [第 47 条 · 及时办理](条文补录1201.lean#L754) · [第 48 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 49 条 · 禁止](行为规范002.lean#L200) · [第 50 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 51 条 · 及时办理](条文补录1201.lean#L767) · [第 52 条 · 何时开始施行](条文补录18101.lean#L31) |
| [上海市医疗保障条例](原文/上海市医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808) | 66 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1224) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L51) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [7](上海市医疗保障条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 12 条 · 两项禁止](条文补录601.lean#L898) · [第 13 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 14 条 · 可选行为记录](条文补录9901.lean#L354) · [第 15 条 · 条件许可行为](条文补录901.lean#L597) · [第 16 条 · 条件许可行为](条文补录901.lean#L610) · [第 17 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 18 条 · 主体许可行为](条文补录901.lean#L623) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 23 条 · 支持事项](条文补录1501.lean#L894) · [第 24 条 · 主体许可行为](条文补录901.lean#L636) · [第 25 条 · 标准规范核对](条文补录1401.lean#L286) · [第 26 条 · 义务](行为规范002.lean#L207) · [第 27 条 · 并列两项任务](条文补录1101.lean#L689) · [第 28 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 30 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 31 条 · 及时办理](条文补录1201.lean#L780) · [第 32 条 · 义务](行为规范002.lean#L211) · [第 33 条 · 义务](行为规范002.lean#L215) · [第 34 条 · 条件义务](条文补录401.lean#L1328) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 37 条 · 并列两项任务](条文补录1101.lean#L702) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 39 条 · 义务](行为规范002.lean#L219) · [40](上海市医疗保障条例.lean#L21) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 43 条 · 义务](行为规范002.lean#L223) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 45 条 · 并列义务](条文补录401.lean#L1341) · [第 46 条 · 条件义务](条文补录401.lean#L1354) · [第 47 条 · 行使条件与完整事项](条文补录2101.lean#L350) · [第 48 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 50 条 · 条件许可行为](条文补录901.lean#L649) · [第 51 条 · 健全或完善事项](条文补录1601.lean#L636) · [第 52 条 · 清单许可适用](条文补录2001.lean#L153) · [第 53 条 · 分句条件义务](条文补录601.lean#L911) · [54](上海市医疗保障条例.lean#L32) · [第 55 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 56 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 57 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 58 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 59 条 · 主体许可行为](条文补录901.lean#L662) · [第 60 条 · 另有规定援引核对](条文补录8001.lean#L311) · [第 61 条 · 倍数罚款](条文补录101.lean#L910) · [第 62 条 · 倍数罚款](条文补录101.lean#L931) · [第 63 条 · 罚款区间](数值规则.lean#L526) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 66 条 · 何时开始施行](条文补录001.lean#L2206) |
| [上海市华侨权益保护条例](原文/上海市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L357) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 义务](行为规范002.lean#L230) · [第 5 条 · 义务](行为规范002.lean#L234) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 9 条 · 普遍禁止](条文补录701.lean#L378) · [第 10 条 · 并列两项任务](条文补录1101.lean#L715) · [第 11 条 · 鼓励事项](条文补录1501.lean#L908) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 13 条 · 条件许可行为](条文补录901.lean#L675) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L768) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L387) · [第 16 条 · 条件义务](条文补录401.lean#L1367) · [第 17 条 · 分句条件义务](条文补录601.lean#L924) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L782) · [第 19 条 · 鼓励事项](条文补录1501.lean#L922) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 22 条 · 限定方式与履行义务](条文补录13801.lean#L147) · [第 23 条 · 阶段义务](条文补录501.lean#L522) · [第 24 条 · 前件合读与选择办理](条文补录15301.lean#L947) · [第 25 条 · 明示前提的承办核对](条文补录10601.lean#L165) · [第 26 条 · 转引依据与办理记录](条文补录14815.lean#L10) · [27](上海市华侨权益保护条例.lean#L11) · [第 28 条 · 逐项可选行为核对](条文补录7901.lean#L79) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 32 条 · 何时开始施行](条文补录14202.lean#L692) |
| [上海市单用途预付消费卡管理规定](原文/上海市单用途预付消费卡管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 义务](行为规范002.lean#L241) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 6 条 · 规定要求核对](条文补录1401.lean#L312) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 8 条 · 条件许可行为](条文补录901.lean#L688) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 10 条 · 直接负责事项](条文补录801.lean#L431) · [第 11 条 · 条件义务](条文补录401.lean#L1380) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 14 条 · 列举情形之一](条文补录301.lean#L1240) · [第 15 条 · 条件义务](条文补录401.lean#L1393) · [第 16 条 · 加强工作](条文补录1701.lean#L272) · [第 17 条 · 并列行为核对](条文补录2301.lean#L166) · [第 18 条 · 前件与履行记录](条文补录10701.lean#L444) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 21 条 · 分句条件义务](条文补录601.lean#L950) · [22](上海市单用途预付消费卡管理规定.lean#L11) · [第 23 条 · 提前量](条文补录101.lean#L946) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 26 条 · 逐项权限核对](条文补录4301.lean#L124) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 28 条 · 义务](行为规范002.lean#L245) · [第 29 条 · 办理管理主体](条文补录2201.lean#L285) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 31 条 · 义务](行为规范002.lean#L249) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L326) · [第 33 条 · 罚款区间](数值规则.lean#L540) · [第 34 条 · 倍数罚款](条文补录101.lean#L958) · [第 35 条 · 罚款上限](条文补录101.lean#L972) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 37 条 · 义务](行为规范002.lean#L253) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 39 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 40 条 · 何时开始施行](条文补录001.lean#L2219) |
| [上海市历史文化名镇保护条例](原文/上海市历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L173) · [第 2 条 · 地域和事项](条文补录301.lean#L1264) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 义务](行为规范002.lean#L260) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范002.lean#L264) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L772) · [第 9 条 · 分项义务](条文补录301.lean#L1280) · [第 10 条 · 义务](行为规范002.lean#L268) · [第 11 条 · 协调关系核对](条文补录2701.lean#L376) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [13](上海市历史文化名镇保护条例.lean#L11) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 15 条 · 清单义务适用](条文补录2001.lean#L167) · [第 16 条 · 并列四项任务](条文补录1101.lean#L728) · [第 17 条 · 分句条件义务](条文补录601.lean#L963) · [第 18 条 · 正向行为及其限定核对](条文补录14823.lean#L28) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 20 条 · 条件义务](条文补录401.lean#L1406) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L791) · [第 22 条 · 义务](行为规范002.lean#L272) · [第 23 条 · 并列两项任务](条文补录1101.lean#L741) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L810) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 28 条 · 义务](行为规范002.lean#L276) · [第 29 条 · 义务](行为规范002.lean#L280) · [第 30 条 · 义务](行为规范002.lean#L284) · [第 31 条 · 鼓励事项](条文补录1501.lean#L936) · [第 32 条 · 义务](行为规范002.lean#L288) · [第 33 条 · 层级履行核对](条文补录4701.lean#L103) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 35 条 · 义务](行为规范002.lean#L292) · [第 36 条 · 层级履行核对](条文补录4701.lean#L118) · [第 37 条 · 并列行为核对](条文补录2301.lean#L180) · [第 38 条 · 分句条件义务](条文补录601.lean#L976) · [第 39 条 · 及时办理](条文补录1201.lean#L806) · [第 40 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 42 条 · 何时开始施行](条文补录14202.lean#L706) |
| [上海市反不正当竞争条例](原文/上海市反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 6 条 · 禁止](行为规范002.lean#L314) · [第 7 条 · 清单禁止适用](条文补录2001.lean#L195) · [第 8 条 · 禁止行为明示修饰语核对](条文补录14823.lean#L44) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L299) · [第 10 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L182) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L368) · [第 12 条 · 禁止](行为规范002.lean#L318) · [第 13 条 · 条件义务](条文补录401.lean#L1497) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 15 条 · 首项核对明列禁止](条文补录17501.lean#L117) · [16](上海市反不正当竞争条例.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 19 条 · 适用语境与禁止行为](条文补录13801.lean#L164) · [第 20 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [第 21 条 · 明列事项的承办核对](条文补录10601.lean#L182) · [第 22 条 · 清单职权适用](条文补录2001.lean#L209) · [第 23 条 · 如实提供](条文补录1201.lean#L858) · [第 24 条 · 阶段义务](条文补录501.lean#L600) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 26 条 · 条件许可行为](条文补录901.lean#L701) · [第 27 条 · 事项发生阶段核对](条文补录14810.lean#L11) · [28](上海市反不正当竞争条例.lean#L31) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 30 条 · 义务](行为规范002.lean#L322) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 32 条 · 何时开始施行](条文补录14202.lean#L734) |
| [上海市反间谍安全防范条例](原文/上海市反间谍安全防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19) | 35 | [1](上海市反间谍安全防范条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1325) · [3](上海市反间谍安全防范条例.lean#L26) · [4](上海市反间谍安全防范条例.lean#L41) · [第 5 条 · 并列两项任务](条文补录1101.lean#L754) · [6](上海市反间谍安全防范条例.lean#L57) · [7](上海市反间谍安全防范条例.lean#L72) · [8](上海市反间谍安全防范条例.lean#L87) · [9](上海市反间谍安全防范条例.lean#L102) · [第 10 条 · 分项义务](条文补录301.lean#L1341) · [第 11 条 · 分项义务](条文补录301.lean#L1362) · [12](上海市反间谍安全防范条例.lean#L117) · [13](上海市反间谍安全防范条例.lean#L133) · [第 14 条 · 阶段义务](条文补录501.lean#L613) · [15](上海市反间谍安全防范条例.lean#L149) · [16](上海市反间谍安全防范条例.lean#L169) · [17](上海市反间谍安全防范条例.lean#L190) · [18](上海市反间谍安全防范条例.lean#L212) · [19](上海市反间谍安全防范条例.lean#L230) · [第 20 条 · 并列三项任务](条文补录1101.lean#L767) · [21](上海市反间谍安全防范条例.lean#L245) · [第 22 条 · 义务](行为规范002.lean#L329) · [23](上海市反间谍安全防范条例.lean#L263) · [24](上海市反间谍安全防范条例.lean#L278) · [25](上海市反间谍安全防范条例.lean#L293) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [27](上海市反间谍安全防范条例.lean#L313) · [第 28 条 · 条件义务](条文补录401.lean#L1510) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 31 条 · 期限余量](数值规则.lean#L566) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L676) · [34](上海市反间谍安全防范条例.lean#L328) · [第 35 条 · 何时开始施行](条文补录001.lean#L2251) |
| [上海市发展方式绿色转型促进条例](原文/上海市发展方式绿色转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1381) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 6 条 · 办理程度核对](条文补录2501.lean#L312) · [第 7 条 · 义务](行为规范002.lean#L336) · [第 8 条 · 义务](行为规范002.lean#L340) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 11 条 · 义务](行为规范002.lean#L344) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L318) · [第 13 条 · 阶段义务](条文补录501.lean#L626) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 15 条 · 指定主体共同办理的核对](条文补录13901.lean#L350) · [第 16 条 · 支持事项](条文补录1501.lean#L950) · [第 17 条 · 义务](行为规范002.lean#L348) · [第 18 条 · 支持事项](条文补录1501.lean#L964) · [第 19 条 · 条件许可行为](条文补录901.lean#L714) · [第 20 条 · 会同办理](条文补录1201.lean#L871) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 22 条 · 义务](行为规范002.lean#L352) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 24 条 · 支持事项](条文补录1501.lean#L978) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L829) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 28 条 · 并列两项任务](条文补录1101.lean#L780) · [第 29 条 · 并列两项任务](条文补录1101.lean#L793) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 31 条 · 会同办理](条文补录1201.lean#L884) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 33 条 · 并列三项任务](条文补录1101.lean#L806) · [第 34 条 · 义务](行为规范002.lean#L356) · [第 35 条 · 加强工作](条文补录1701.lean#L285) · [第 36 条 · 义务](行为规范002.lean#L360) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L848) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 39 条 · 鼓励事项](条文补录1501.lean#L992) · [第 40 条 · 并列两项任务](条文补录1101.lean#L819) · [第 41 条 · 并列三项任务](条文补录1101.lean#L832) · [第 42 条 · 会同办理](条文补录1201.lean#L897) · [43](上海市发展方式绿色转型促进条例.lean#L11) · [第 44 条 · 规定要求核对](条文补录1401.lean#L364) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 48 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 51 条 · 并列原则分项复核](条文补录5901.lean#L131) · [第 52 条 · 会同办理](条文补录1201.lean#L910) · [第 53 条 · 并列三项任务](条文补录1101.lean#L845) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 55 条 · 义务](行为规范002.lean#L364) · [第 56 条 · 职责分工事项](条文补录801.lean#L476) · [第 57 条 · 何时开始施行](条文补录14202.lean#L748) |
| [上海市司法鉴定管理条例](原文/上海市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L1429) · [第 4 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 6 条 · 直接负责事项](条文补录801.lean#L506) · [第 7 条 · 工作措施与目标分列核对](条文补录15009.lean#L50) · [8](上海市司法鉴定管理条例.lean#L11) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 10 条 · 义务](行为规范002.lean#L420) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 13 条 · 期限余量](数值规则.lean#L628) · [第 14 条 · 及时办理](条文补录1201.lean#L949) · [第 15 条 · 日数余量](条文补录001.lean#L2365) · [第 16 条 · 任一情形](条文补录001.lean#L2379) · [第 17 条 · 任一情形](条文补录001.lean#L2397) · [第 18 条 · 义务](行为规范002.lean#L424) · [第 19 条 · 条件义务](条文补录401.lean#L1601) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 21 条 · 条件义务](条文补录401.lean#L1614) · [第 22 条 · 条件义务](条文补录401.lean#L1627) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 24 条 · 任一情形](条文补录001.lean#L2418) · [第 25 条 · 条件许可行为](条文补录901.lean#L740) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 28 条 · 条件义务](条文补录401.lean#L1640) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 31 条 · 数量下限](条文补录101.lean#L996) · [第 32 条 · 列举情形之一](条文补录301.lean#L1445) · [第 33 条 · 列举情形之一](条文补录301.lean#L1464) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L838) · [第 35 条 · 支持职责核对](条文补录2801.lean#L364) · [第 36 条 · 条件义务](条文补录401.lean#L1653) · [第 37 条 · 义务与禁止](条文补录601.lean#L1054) · [第 38 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L96) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 40 条 · 义务](行为规范002.lean#L428) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 42 条 · 并列依据核对](条文补录2301.lean#L208) · [第 43 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 44 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L48) · [第 45 条 · 任一情形](条文补录001.lean#L2438) · [第 46 条 · 义务](行为规范002.lean#L432) · [第 47 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 48 条 · 任一情形](条文补录001.lean#L2457) · [第 49 条 · 任一情形](条文补录001.lean#L2477) · [第 50 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L79) · [第 51 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 52 条 · 条件许可行为](条文补录901.lean#L753) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 54 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 55 条 · 按参照援引核对办理](条文补录9401.lean#L202) · [第 56 条 · 何时开始施行](条文补录001.lean#L2497) |
| [上海市各级人民代表大会常务委员会监督条例](原文/上海市各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 6 条 · 各级职责](条文补录701.lean#L404) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 9 条 · 报告报送要求](条文补录2401.lean#L154) · [第 10 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 12 条 · 制定文件](条文补录1601.lean#L688) · [第 13 条 · 义务](行为规范002.lean#L439) · [第 14 条 · 义务](行为规范002.lean#L443) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L852) · [第 19 条 · 指定事件之前的办理记录](条文补录13601.lean#L42) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L40) · [22](上海市各级人民代表大会常务委员会监督条例.lean#L11) · [第 23 条 · 可选委托记录](条文补录9901.lean#L411) · [第 24 条 · 按项核对审议与决定事项](条文补录9301.lean#L369) · [第 25 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 27 条 · 可选决策程序](条文补录3101.lean#L866) · [第 28 条 · 并列行为核对](条文补录2301.lean#L222) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L335) · [第 31 条 · 制定编制主体](条文补录2201.lean#L337) · [第 32 条 · 阶段义务](条文补录501.lean#L652) · [第 33 条 · 阶段义务](条文补录501.lean#L665) · [第 34 条 · 义务](行为规范002.lean#L447) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L772) · [第 36 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L93) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 38 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 39 条 · 条件许可行为](条文补录901.lean#L766) · [第 40 条 · 明确事项核对](条文补录3001.lean#L116) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L1067) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L376) · [第 45 条 · 及时办理](条文补录1201.lean#L962) · [第 46 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 47 条 · 决定审批主体](条文补录2201.lean#L350) · [第 48 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 49 条 · 按项核对办理要求](条文补录9301.lean#L386) · [50](上海市各级人民代表大会常务委员会监督条例.lean#L26) · [第 51 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 52 条 · 义务](行为规范002.lean#L451) · [第 53 条 · 当时授权分支核对](条文补录3701.lean#L740) · [第 54 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 55 条 · 可选行为记录](条文补录9901.lean#L430) · [第 56 条 · 主体许可行为](条文补录901.lean#L779) · [第 57 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 58 条 · 义务](行为规范002.lean#L455) · [第 59 条 · 条件许可行为](条文补录901.lean#L792) · [第 60 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 61 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 62 条 · 可选议事与提交程序](条文补录3101.lean#L880) · [第 63 条 · 说明与告知内容核对](条文补录3001.lean#L129) · [第 64 条 · 事后履责分支核对](条文补录3701.lean#L754) · [第 65 条 · 可选事项正反记录核对](条文补录9701.lean#L792) · [第 66 条 · 可选决策程序](条文补录3101.lean#L894) · [第 67 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 68 条 · 何时开始施行](条文补录14202.lean#L790) |
| [上海市国防教育条例](原文/上海市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4) | 28 | [1](上海市国防教育条例.lean#L35) · [第 2 条 · 公民教育的权利及义务并存](条文补录32501.lean#L8) · [3](上海市国防教育条例.lean#L45) · [第 4 条 · 地方机关的辖区与机构类别](条文补录32005.lean#L9) · [5](上海市国防教育条例.lean#L11) · [第 6 条 · 所引规范类别与依据范围](条文补录32003.lean#L9) · [7](上海市国防教育条例.lean#L56) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 9 条 · 义务](行为规范002.lean#L520) · [第 10 条 · 教育方式结合与方针要素](条文补录32502.lean#L8) · [第 11 条 · 义务](行为规范002.lean#L524) · [第 12 条 · 义务](行为规范002.lean#L528) · [13](上海市国防教育条例.lean#L99) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 15 条 · 结合情形核对](条文补录2701.lean#L467) · [第 16 条 · 义务](行为规范002.lean#L532) · [第 17 条 · 指导职责核对](条文补录2801.lean#L377) · [18](上海市国防教育条例.lean#L68) · [第 19 条 · 并列义务](条文补录401.lean#L1731) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L908) · [第 21 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [第 22 条 · 有关部门协作的角色与方向](条文补录32902.lean#L22) · [23](上海市国防教育条例.lean#L79) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 25 条 · 有关部门协作的角色与方向](条文补录32902.lean#L35) · [第 26 条 · 同一事项的多项并列要求](条文补录32006.lean#L8) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 28 条 · 何时开始施行](条文补录32002.lean#L14) |
| [上海市地下空间规划建设条例](原文/上海市地下空间规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1573) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L338) · [第 9 条 · 义务](行为规范002.lean#L582) · [第 10 条 · 明确事项核对](条文补录3001.lean#L142) · [第 11 条 · 会同分工核对](条文补录4401.lean#L108) · [第 12 条 · 义务](行为规范002.lean#L586) · [第 13 条 · 制定文件](条文补录1601.lean#L766) · [第 14 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 15 条 · 分句条件义务](条文补录601.lean#L1119) · [第 16 条 · 标准规范核对](条文补录1401.lean#L390) · [第 17 条 · 并列行为核对](条文补录2301.lean#L264) · [18](上海市地下空间规划建设条例.lean#L11) · [19](上海市地下空间规划建设条例.lean#L28) · [第 20 条 · 制定编制主体](条文补录2201.lean#L363) · [第 21 条 · 义务](行为规范002.lean#L590) · [第 22 条 · 主体许可行为](条文补录901.lean#L883) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 24 条 · 标准规范核对](条文补录1401.lean#L403) · [第 25 条 · 条件禁止](条文补录401.lean#L1809) · [第 26 条 · 条件义务](条文补录401.lean#L1822) · [第 27 条 · 阶段义务](条文补录501.lean#L691) · [第 28 条 · 阶段义务](条文补录501.lean#L704) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 31 条 · 责令事项核对](条文补录2601.lean#L54) · [32](上海市地下空间规划建设条例.lean#L53) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 34 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 35 条 · 何时开始施行](条文补录14202.lean#L846) |
| [上海市地名管理条例](原文/上海市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1589) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 7 条 · 分项义务](条文补录301.lean#L1605) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 10 条 · 决定审批主体](条文补录2201.lean#L376) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 12 条 · 决定审批主体](条文补录2201.lean#L389) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L199) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 15 条 · 决定审批主体](条文补录2201.lean#L402) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 20 条 · 择一事由和适用性核对](条文补录7901.lean#L115) · [21](上海市地名管理条例.lean#L11) · [第 22 条 · 如实提供](条文补录1201.lean#L1014) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 24 条 · 期限余量](数值规则.lean#L697) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 26 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L114) · [第 27 条 · 符合要求核对](条文补录3801.lean#L110) · [第 28 条 · 义务事项明示除外核对](条文补录8601.lean#L119) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 31 条 · 转引依据与办理记录](条文补录13501.lean#L154) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 34 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L306) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 37 条 · 分项禁止](条文补录301.lean#L1627) · [第 38 条 · 罚款区间](条文补录001.lean#L2601) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 41 条 · 明列依据与可选行为核对](条文补录14801.lean#L11) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 43 条 · 何时开始施行](条文补录14202.lean#L860) |
| [上海市地方金融监督管理条例](原文/上海市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 义务](行为规范002.lean#L597) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 6 条 · 办理管理主体](条文补录2201.lean#L415) · [第 7 条 · 义务](行为规范002.lean#L601) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L326) · [第 9 条 · 条件义务](条文补录402.lean#L15) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 11 条 · 义务](行为规范002.lean#L605) · [第 12 条 · 并列三项任务](条文补录1101.lean#L871) · [第 13 条 · 规定要求核对](条文补录1401.lean#L429) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 15 条 · 并列义务](条文补录402.lean#L28) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 17 条 · 主体许可行为](条文补录901.lean#L896) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L237) · [第 19 条 · 义务](行为规范002.lean#L609) · [第 20 条 · 义务](行为规范002.lean#L613) · [第 21 条 · 数量下限](条文补录101.lean#L1012) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 24 条 · 义务](行为规范002.lean#L617) · [25](上海市地方金融监督管理条例.lean#L11) · [第 26 条 · 义务](行为规范002.lean#L621) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 28 条 · 同句分段核对义务与禁止](条文补录14819.lean#L12) · [第 29 条 · 条件义务](条文补录402.lean#L41) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 32 条 · 阶段义务](条文补录501.lean#L717) · [第 33 条 · 条件许可行为](条文补录901.lean#L909) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L741) · [第 35 条 · 罚款区间](条文补录001.lean#L2620) · [第 36 条 · 罚款区间](条文补录001.lean#L2633) · [第 37 条 · 罚款区间](条文补录001.lean#L2647) · [第 38 条 · 罚款区间](条文补录002.lean#L14) · [第 39 条 · 罚款区间](数值规则.lean#L712) · [第 40 条 · 任一情形](条文补录002.lean#L27) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 42 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 43 条 · 何时开始施行](条文补录002.lean#L44) |
| [上海市城市更新条例](原文/上海市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932) | 64 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L1685) · [3](上海市城市更新条例.lean#L74) · [第 4 条 · 义务](行为规范002.lean#L706) · [第 5 条 · 职责分工事项](条文补录801.lean#L626) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L352) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 9 条 · 制度建立和完善分项核对](条文补录7201.lean#L341) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L552) · [第 11 条 · 义务](行为规范002.lean#L710) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L453) · [第 13 条 · 明确事项核对](条文补录3001.lean#L155) · [第 14 条 · 阶段义务](条文补录501.lean#L769) · [第 15 条 · 并列义务](条文补录402.lean#L119) · [第 16 条 · 分句条件义务](条文补录601.lean#L1197) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 18 条 · 分句条件义务](条文补录601.lean#L1210) · [第 19 条 · 分句条件义务](条文补录601.lean#L1223) · [第 20 条 · 制定编制主体](条文补录2201.lean#L441) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 23 条 · 加强工作](条文补录1701.lean#L311) · [第 24 条 · 制定编制主体](条文补录2201.lean#L454) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 26 条 · 前件和对应事项之事后办理](条文补录19501.lean#L296) · [第 27 条 · 按参照援引核对办理](条文补录9401.lean#L259) · [第 28 条 · 清单义务适用](条文补录2001.lean#L251) · [第 29 条 · 分句条件义务](条文补录601.lean#L1236) · [30](上海市城市更新条例.lean#L11) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 32 条 · 并列义务](条文补录402.lean#L132) · [第 33 条 · 条件义务](条文补录402.lean#L145) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 35 条 · 并列四项任务](条文补录1101.lean#L884) · [第 36 条 · 政策表述与方式](条文补录1901.lean#L1791) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 38 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L454) · [40](上海市城市更新条例.lean#L26) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 42 条 · 指定主体共同办理的核对](条文补录13901.lean#L435) · [第 43 条 · 条件许可行为](条文补录901.lean#L935) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [45](上海市城市更新条例.lean#L45) · [第 46 条 · 可选行为记录](条文补录9901.lean#L449) · [第 47 条 · 条件许可行为](条文补录901.lean#L948) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 49 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 50 条 · 条件义务](条文补录402.lean#L158) · [第 51 条 · 加强工作](条文补录1701.lean#L324) · [第 52 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 53 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 54 条 · 办理程度核对](条文补录2501.lean#L364) · [第 55 条 · 条件许可行为](条文补录901.lean#L961) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 57 条 · 当时履责分支核对](条文补录3701.lean#L838) · [第 58 条 · 明示途径核对](条文补录2701.lean#L532) · [第 59 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L570) · [第 61 条 · 另有规定援引核对](条文补录8001.lean#L341) · [第 62 条 · 履职行为处分核对](条文补录3401.lean#L68) · [63](上海市城市更新条例.lean#L84) · [第 64 条 · 何时开始施行](条文补录14202.lean#L902) |
| [上海市外商投资条例](原文/上海市外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1740) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 5 条 · 职责分工事项](条文补录801.lean#L671) · [第 6 条 · 及时办理](条文补录1201.lean#L1066) · [第 7 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [10](上海市外商投资条例.lean#L11) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 13 条 · 义务](行为规范002.lean#L740) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 15 条 · 层级履行核对](条文补录4701.lean#L148) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L867) · [第 17 条 · 并列四项任务](条文补录1101.lean#L897) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 19 条 · 义务](行为规范002.lean#L744) · [第 20 条 · 在字限定与同案行为核对](条文补录8101.lean#L146) · [第 21 条 · 主体许可行为](条文补录901.lean#L1026) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L588) · [第 27 条 · 条件义务](条文补录402.lean#L223) · [第 28 条 · 普遍禁止](条文补录701.lean#L469) · [第 29 条 · 并列时效核对](条文补录2301.lean#L306) · [第 30 条 · 义务](行为规范002.lean#L748) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 32 条 · 并列禁止记录核对](条文补录10101.lean#L92) · [第 33 条 · 义务事项明示除外核对](条文补录8601.lean#L137) · [第 34 条 · 条件义务](条文补录402.lean#L236) · [第 35 条 · 主体许可行为](条文补录901.lean#L1039) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 37 条 · 并列义务](条文补录402.lean#L249) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 39 条 · 另有规定例外核对](条文补录8001.lean#L371) · [第 40 条 · 规定要求核对](条文补录1401.lean#L494) · [第 41 条 · 首项明确行为的选择办理](条文补录18401.lean#L147) · [第 42 条 · 制定编制主体](条文补录2201.lean#L493) · [第 43 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 44 条 · 义务](行为规范002.lean#L752) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L886) · [第 47 条 · 期限余量](数值规则.lean#L778) · [48](上海市外商投资条例.lean#L22) · [第 49 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 51 条 · 何时开始施行](条文补录002.lean#L421) |
| [上海市大气污染防治条例](原文/上海市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738) | 109 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [2](上海市大气污染防治条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 义务](行为规范002.lean#L759) · [第 5 条 · 直接负责事项](条文补录801.lean#L686) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 7 条 · 并列公开核对](条文补录2301.lean#L320) · [第 8 条 · 分句条件义务](条文补录601.lean#L1314) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L905) · [10](上海市大气污染防治条例.lean#L25) · [第 11 条 · 各级职责](条文补录701.lean#L482) · [第 12 条 · 条件义务](条文补录402.lean#L262) · [第 13 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L132) · [第 14 条 · 义务](行为规范002.lean#L763) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 17 条 · 义务](行为规范002.lean#L767) · [第 18 条 · 分句条件禁止](条文补录601.lean#L1327) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 21 条 · 分句条件义务](条文补录601.lean#L1340) · [第 22 条 · 列举情形之一](条文补录301.lean#L1756) · [第 23 条 · 会同办理](条文补录1201.lean#L1079) · [第 24 条 · 并列时效核对](条文补录2301.lean#L334) · [第 25 条 · 规定要求核对](条文补录1401.lean#L507) · [第 26 条 · 义务](行为规范002.lean#L771) · [第 27 条 · 义务](行为规范002.lean#L775) · [第 28 条 · 会同办理](条文补录1201.lean#L1092) · [第 29 条 · 阶段义务](条文补录501.lean#L886) · [第 30 条 · 并列义务](条文补录402.lean#L275) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 33 条 · 列举情形之一](条文补录301.lean#L1777) · [第 34 条 · 义务](行为规范002.lean#L779) · [第 35 条 · 义务](行为规范002.lean#L783) · [第 36 条 · 义务](行为规范002.lean#L787) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 38 条 · 禁止](行为规范002.lean#L791) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 40 条 · 及时办理](条文补录1201.lean#L1105) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 42 条 · 加强工作](条文补录1701.lean#L350) · [第 43 条 · 义务](行为规范002.lean#L795) · [第 44 条 · 主体许可行为](条文补录901.lean#L1052) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 46 条 · 条件下的义务与禁止](条文补录601.lean#L1353) · [第 47 条 · 会同办理](条文补录1201.lean#L1118) · [第 48 条 · 并列义务](条文补录402.lean#L288) · [第 49 条 · 义务](行为规范002.lean#L799) · [第 50 条 · 会同办理](条文补录1201.lean#L1131) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 52 条 · 义务](行为规范002.lean#L803) · [第 53 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 54 条 · 制定文件](条文补录1601.lean#L805) · [第 55 条 · 义务](行为规范002.lean#L807) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 57 条 · 逐项履行和适用性核对](条文补录7901.lean#L150) · [第 58 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 59 条 · 符合要求核对](条文补录3801.lean#L152) · [第 60 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 61 条 · 单独分句中的禁止行为](条文补录16401.lean#L173) · [第 62 条 · 周期办理](条文补录1201.lean#L1144) · [第 63 条 · 条件下的义务与禁止](条文补录601.lean#L1366) · [64](上海市大气污染防治条例.lean#L49) · [第 65 条 · 义务](行为规范002.lean#L811) · [第 66 条 · 当时履责分支核对](条文补录3701.lean#L880) · [第 67 条 · 义务](行为规范002.lean#L815) · [第 68 条 · 义务](行为规范002.lean#L819) · [第 69 条 · 义务](行为规范002.lean#L823) · [第 70 条 · 义务](行为规范002.lean#L827) · [第 71 条 · 层级履行核对](条文补录4701.lean#L163) · [第 72 条 · 与字限定与同案行为核对](条文补录8101.lean#L161) · [第 73 条 · 义务](行为规范002.lean#L831) · [第 74 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 75 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 76 条 · 罚款区间](条文补录002.lean#L434) · [第 77 条 · 同版引款前件](条文补录10201.lean#L48) · [第 78 条 · 罚款区间](条文补录002.lean#L447) · [第 79 条 · 罚款区间](条文补录002.lean#L461) · [第 80 条 · 罚款区间](条文补录002.lean#L474) · [第 81 条 · 罚款区间](条文补录002.lean#L487) · [第 82 条 · 罚款区间](条文补录002.lean#L500) · [第 83 条 · 罚款区间](数值规则.lean#L793) · [第 84 条 · 罚款区间](条文补录002.lean#L513) · [第 85 条 · 罚款区间](条文补录002.lean#L527) · [第 86 条 · 罚款区间](条文补录002.lean#L540) · [第 87 条 · 责令事项核对](条文补录2601.lean#L82) · [第 88 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 89 条 · 同版引款前件](条文补录10201.lean#L66) · [第 90 条 · 罚款区间](条文补录002.lean#L554) · [第 91 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 92 条 · 罚款区间](条文补录002.lean#L567) · [第 93 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 94 条 · 罚款区间](条文补录002.lean#L580) · [第 95 条 · 罚款区间](条文补录002.lean#L594) · [第 96 条 · 罚款区间](条文补录002.lean#L608) · [第 97 条 · 罚款区间](条文补录002.lean#L621) · [第 98 条 · 罚款区间](条文补录002.lean#L634) · [第 99 条 · 罚款区间](条文补录002.lean#L654) · [第 100 条 · 罚款区间](条文补录002.lean#L668) · [第 101 条 · 罚款区间](条文补录002.lean#L681) · [第 102 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 103 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 104 条 · 罚款区间](条文补录002.lean#L694) · [第 105 条 · 条件授权分支核对](条文补录3701.lean#L894) · [第 106 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 107 条 · 条件义务](条文补录402.lean#L301) · [第 108 条 · 条件授权分支核对](条文补录3701.lean#L908) · [第 109 条 · 何时开始施行](条文补录14401.lean#L56) |
| [上海市妇女权益保障条例](原文/上海市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 5 条 · 各级职责](条文补录701.lean#L495) · [第 6 条 · 分项义务](条文补录301.lean#L1797) · [第 7 条 · 职责分工事项](条文补录801.lean#L701) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1202) · [第 9 条 · 文书及材料核对](条文补录3001.lean#L168) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [第 12 条 · 开展活动](条文补录1701.lean#L363) · [第 13 条 · 主体权利行使](条文补录901.lean#L1065) · [第 14 条 · 村居委员会职责](条文补录701.lean#L508) · [第 15 条 · 并列行为核对](条文补录2301.lean#L348) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 17 条 · 义务](行为规范002.lean#L838) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 20 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 21 条 · 分项禁止](条文补录301.lean#L1819) · [第 22 条 · 分项禁止](条文补录301.lean#L1837) · [第 23 条 · 条件许可行为](条文补录901.lean#L1078) · [第 24 条 · 分项禁止](条文补录301.lean#L1856) · [第 25 条 · 普遍禁止](条文补录701.lean#L521) · [第 26 条 · 并列义务](条文补录402.lean#L314) · [第 27 条 · 义务](行为规范002.lean#L842) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 32 条 · 义务](行为规范002.lean#L846) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L924) · [第 34 条 · 阶段义务](条文补录501.lean#L899) · [第 35 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 36 条 · 村居委员会职责](条文补录701.lean#L534) · [37](上海市妇女权益保障条例.lean#L11) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 39 条 · 可选行为记录](条文补录9901.lean#L487) · [第 40 条 · 各级职责](条文补录701.lean#L547) · [第 41 条 · 另有规定例外核对](条文补录8001.lean#L386) · [第 42 条 · 阶段义务](条文补录501.lean#L912) · [第 43 条 · 义务](行为规范002.lean#L850) · [第 44 条 · 义务](行为规范002.lean#L854) · [第 45 条 · 条件许可行为](条文补录901.lean#L1091) · [第 46 条 · 义务](行为规范002.lean#L858) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 48 条 · 义务](行为规范002.lean#L862) · [第 49 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 50 条 · 禁止行为与对象同案核对](条文补录7601.lean#L588) · [第 51 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 52 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 53 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [第 54 条 · 义务](行为规范002.lean#L866) · [第 55 条 · 禁止事项明示除外核对](条文补录8601.lean#L155) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 57 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 58 条 · 义务](行为规范002.lean#L870) · [第 59 条 · 条件义务](条文补录402.lean#L327) · [第 60 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [61](上海市妇女权益保障条例.lean#L30) · [第 62 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 64 条 · 分句条件义务](条文补录601.lean#L1379) · [第 65 条 · 前件合读与选择办理](条文补录15301.lean#L1109) · [第 66 条 · 可选行为及其限定核对](条文补录7601.lean#L604) · [第 67 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 70 条 · 何时开始施行](条文补录14202.lean#L944) |
| [上海市学前教育与托育服务条例](原文/上海市学前教育与托育服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [3](上海市学前教育与托育服务条例.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L943) · [第 5 条 · 义务](行为规范002.lean#L877) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 8 条 · 村居委员会职责](条文补录701.lean#L560) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L606) · [第 11 条 · 支持事项](条文补录1501.lean#L1244) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 13 条 · 直接负责事项](条文补录801.lean#L716) · [第 14 条 · 可选办理方式](条文补录3101.lean#L936) · [第 15 条 · 分句条件义务](条文补录601.lean#L1392) · [第 16 条 · 义务](行为规范002.lean#L881) · [第 17 条 · 义务](行为规范002.lean#L885) · [第 18 条 · 可选办理依据核对](条文补录6301.lean#L122) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 20 条 · 清单义务适用](条文补录2001.lean#L265) · [第 21 条 · 工作日数余量](条文补录002.lean#L707) · [第 22 条 · 主体许可行为](条文补录901.lean#L1104) · [第 23 条 · 普遍禁止](条文补录701.lean#L573) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 25 条 · 义务](行为规范002.lean#L889) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L109) · [第 28 条 · 并列原则分项复核](条文补录5901.lean#L206) · [第 29 条 · 义务](行为规范002.lean#L893) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 31 条 · 列明手段与对应事项核对](条文补录9001.lean#L161) · [第 32 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 33 条 · 义务](行为规范002.lean#L897) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L624) · [第 35 条 · 义务](行为规范002.lean#L901) · [第 36 条 · 两项禁止](条文补录601.lean#L1405) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 38 条 · 义务](行为规范002.lean#L905) · [第 39 条 · 标准规范核对](条文补录1401.lean#L520) · [第 40 条 · 义务](行为规范002.lean#L909) · [第 41 条 · 可选办理方式](条文补录3101.lean#L950) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 43 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 44 条 · 两项禁止](条文补录601.lean#L1418) · [第 45 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 46 条 · 列明手段与对应事项核对](条文补录9001.lean#L176) · [第 47 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 48 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 49 条 · 各级职责](条文补录701.lean#L586) · [第 50 条 · 层级履行核对](条文补录4701.lean#L178) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L477) · [第 52 条 · 鼓励与支持事项](条文补录1501.lean#L1272) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 55 条 · 各级职责](条文补录701.lean#L599) · [第 56 条 · 义务](行为规范002.lean#L913) · [第 57 条 · 两项禁止](条文补录601.lean#L1431) · [第 58 条 · 健全或完善事项](条文补录1601.lean#L857) · [第 59 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 60 条 · 地方治理明确措施的记录](条文补录21101.lean#L373) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 62 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 63 条 · 罚款区间](数值规则.lean#L806) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 65 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [66](上海市学前教育与托育服务条例.lean#L28) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 68 条 · 登记备案要求](条文补录2401.lean#L193) · [第 69 条 · 何时开始施行](条文补录002.lean#L723) |
| [上海市安全生产条例](原文/上海市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 分句条件义务](条文补录601.lean#L1444) · [第 5 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 6 条 · 义务](行为规范002.lean#L920) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 9 条 · 职责分工事项](条文补录801.lean#L731) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 11 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L32) · [12](上海市安全生产条例.lean#L11) · [第 13 条 · 会同职责核对](条文补录2801.lean#L416) · [第 14 条 · 奖励适用对象核对](条文补录4801.lean#L147) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L870) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 17 条 · 义务](行为规范002.lean#L924) · [第 18 条 · 义务](行为规范002.lean#L928) · [第 19 条 · 及时办理](条文补录1201.lean#L1157) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 21 条 · 义务](行为规范002.lean#L932) · [第 22 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [23](上海市安全生产条例.lean#L22) · [第 24 条 · 义务](行为规范002.lean#L936) · [第 25 条 · 义务](行为规范002.lean#L940) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 28 条 · 支持事项](条文补录1501.lean#L1286) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 30 条 · 并列三项任务](条文补录1101.lean#L910) · [第 31 条 · 可选办理方式](条文补录3101.lean#L964) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 33 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 35 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 40 条 · 义务](行为规范002.lean#L944) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L1457) · [第 42 条 · 条件禁止](条文补录402.lean#L340) · [第 43 条 · 条件义务](条文补录402.lean#L353) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 45 条 · 义务](行为规范002.lean#L948) · [第 46 条 · 列举情形之一](条文补录301.lean#L1877) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 48 条 · 义务](行为规范002.lean#L952) · [第 49 条 · 条件义务](条文补录402.lean#L366) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 52 条 · 禁止](行为规范002.lean#L956) · [第 53 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 54 条 · 条件义务](条文补录402.lean#L379) · [第 55 条 · 义务](行为规范002.lean#L960) · [第 56 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L74) · [第 57 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 58 条 · 分项义务](条文补录301.lean#L1897) · [第 59 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 60 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 61 条 · 两类引用要求核对](条文补录5201.lean#L507) · [第 62 条 · 制度运行与推行核对](条文补录7201.lean#L356) · [第 63 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 64 条 · 会同办理](条文补录1201.lean#L1170) · [第 65 条 · 加强工作力度核对](条文补录2801.lean#L429) · [第 66 条 · 并列三项任务](条文补录1101.lean#L923) · [第 67 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 68 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 69 条 · 可选办理方式](条文补录3101.lean#L978) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 71 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 72 条 · 并列三项任务](条文补录1101.lean#L936) · [第 73 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 74 条 · 义务](行为规范002.lean#L964) · [第 75 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 76 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 77 条 · 义务](行为规范002.lean#L968) · [第 78 条 · 并列义务](条文补录402.lean#L392) · [第 79 条 · 立即办理](条文补录1201.lean#L1183) · [第 80 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 81 条 · 报告报送要求](条文补录2401.lean#L206) · [第 82 条 · 义务](行为规范002.lean#L972) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 84 条 · 任一情形](条文补录002.lean#L736) · [第 85 条 · 罚款区间](条文补录002.lean#L754) · [第 86 条 · 任一情形](条文补录002.lean#L767) · [第 87 条 · 任一情形](条文补录002.lean#L784) · [第 88 条 · 罚款区间](数值规则.lean#L820) · [第 89 条 · 法律法规转致](条文补录1001.lean#L858) · [90](上海市安全生产条例.lean#L33) · [第 91 条 · 何时开始施行](条文补录23801.lean#L14) |
| [上海市实施《中华人民共和国义务教育法》办法](原文/上海市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录302.lean#L33) · [第 3 条 · 职责分工事项](条文补录801.lean#L746) · [4](上海市实施《中华人民共和国义务教育法》办法.lean#L70) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L962) · [第 6 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 7 条 · 义务](行为规范002.lean#L1021) · [第 8 条 · 义务](行为规范002.lean#L1025) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L296) · [11](上海市实施《中华人民共和国义务教育法》办法.lean#L11) · [第 12 条 · 两项禁止](条文补录601.lean#L1535) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [14](上海市实施《中华人民共和国义务教育法》办法.lean#L27) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 18 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L84) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 20 条 · 义务](行为规范002.lean#L1029) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 22 条 · 义务](行为规范002.lean#L1033) · [第 23 条 · 义务](行为规范002.lean#L1037) · [第 24 条 · 两项禁止](条文补录601.lean#L1548) · [25](上海市实施《中华人民共和国义务教育法》办法.lean#L45) · [第 26 条 · 会同办理](条文补录1201.lean#L1209) · [第 27 条 · 条件义务](条文补录402.lean#L431) · [第 28 条 · 办理程度核对](条文补录2501.lean#L429) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 30 条 · 义务](行为规范002.lean#L1041) · [第 31 条 · 义务](行为规范002.lean#L1045) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 33 条 · 义务](行为规范002.lean#L1049) · [第 34 条 · 义务](行为规范002.lean#L1053) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 36 条 · 禁止](行为规范002.lean#L1057) · [第 37 条 · 义务](行为规范002.lean#L1061) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 39 条 · 义务](行为规范002.lean#L1065) · [第 40 条 · 义务](行为规范002.lean#L1069) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 42 条 · 义务](行为规范002.lean#L1073) · [第 43 条 · 义务](行为规范002.lean#L1077) · [第 44 条 · 义务](行为规范002.lean#L1081) · [第 45 条 · 义务](行为规范002.lean#L1085) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L281) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L299) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 50 条 · 处理依据转引核对](条文补录13701.lean#L317) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 52 条 · 何时开始施行](条文补录14202.lean#L972) |
| [上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9) | 68 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L300) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 5 条 · 义务](行为规范002.lean#L1092) · [第 6 条 · 义务](行为规范002.lean#L1096) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 8 条 · 分项义务](条文补录302.lean#L49) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 10 条 · 监督主体与受监督对象](条文补录23201.lean#L29) · [第 11 条 · 各级职责](条文补录701.lean#L638) · [第 12 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 13 条 · 义务](行为规范002.lean#L1100) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L936) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [16](上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 17 条 · 可选办理依据核对](条文补录6301.lean#L138) · [第 18 条 · 分句条件义务](条文补录601.lean#L1561) · [第 19 条 · 条件权利行使](条文补录901.lean#L1143) · [第 20 条 · 本地机关的归属和特定职务](条文补录31401.lean#L169) · [21](上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L29) · [第 22 条 · 明示记载内容核对](条文补录3001.lean#L181) · [第 23 条 · 明示记载内容核对](条文补录3001.lean#L194) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 25 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 26 条 · 主体权利行使](条文补录901.lean#L1156) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L981) · [第 28 条 · 主体许可行为](条文补录901.lean#L1169) · [第 29 条 · 清单许可适用](条文补录2001.lean#L293) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L369) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 32 条 · 可选行为记录](条文补录9901.lean#L544) · [第 33 条 · 可选手段及所属事项核对](条文补录9001.lean#L191) · [第 34 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L9) · [第 35 条 · 联名路径比例下限](条文补录11001.lean#L13) · [第 36 条 · 主体许可行为](条文补录901.lean#L1182) · [第 37 条 · 数量下限](条文补录101.lean#L1082) · [第 38 条 · 通知告知要求](条文补录2401.lean#L245) · [第 39 条 · 条件权利行使](条文补录901.lean#L1195) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L386) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 42 条 · 代表发言表决范围](条文补录18601.lean#L60) · [第 43 条 · 立即办理](条文补录1201.lean#L1222) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 45 条 · 所据情况和办理记录](条文补录10901.lean#L403) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 47 条 · 并列四项任务](条文补录1101.lean#L949) · [第 48 条 · 加强工作](条文补录1701.lean#L376) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 50 条 · 及时办理](条文补录1201.lean#L1235) · [第 51 条 · 并列三项任务](条文补录1101.lean#L962) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L948) · [第 54 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 55 条 · 办理程度核对](条文补录2501.lean#L442) · [第 56 条 · 阶段义务](条文补录501.lean#L925) · [第 57 条 · 处分对象及认定核对](条文补录13701.lean#L335) · [第 58 条 · 明示途径核对](条文补录2701.lean#L571) · [第 59 条 · 义务](行为规范002.lean#L1104) · [第 60 条 · 义务](行为规范002.lean#L1108) · [第 61 条 · 及时办理](条文补录1201.lean#L1248) · [第 62 条 · 条件义务](条文补录402.lean#L444) · [第 63 条 · 禁止行为与对象同案核对](条文补录7601.lean#L716) · [第 64 条 · 主体权利行使](条文补录901.lean#L1208) · [第 65 条 · 列举情形之一](条文补录302.lean#L72) · [第 66 条 · 条件义务](条文补录402.lean#L457) · [第 67 条 · 列举情形之一](条文补录302.lean#L92) · [第 68 条 · 何时开始施行](条文补录14202.lean#L986) |
| [上海市实施《中华人民共和国农业技术推广法》办法](原文/上海市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L420) · [第 5 条 · 义务](行为规范002.lean#L1115) · [第 6 条 · 义务](行为规范002.lean#L1119) · [第 7 条 · 分项义务](条文补录302.lean#L117) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L27) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 13 条 · 并列行为核对](条文补录2301.lean#L376) · [第 14 条 · 清单权利适用](条文补录2001.lean#L307) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 18 条 · 义务](行为规范002.lean#L1123) · [第 19 条 · 首项明确行为的选择办理](条文补录18401.lean#L249) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 22 条 · 制定编制主体](条文补录2201.lean#L519) · [第 23 条 · 组织实施主体](条文补录2201.lean#L532) · [第 24 条 · 可选办理依据核对](条文补录6301.lean#L154) · [第 25 条 · 普遍禁止](条文补录701.lean#L651) · [26](上海市实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 27 条 · 列举条件择一核对](条文补录4201.lean#L137) · [第 28 条 · 分句条件义务](条文补录601.lean#L1574) · [第 29 条 · 义务](行为规范002.lean#L1127) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 32 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [34](上海市实施《中华人民共和国农业技术推广法》办法.lean#L34) · [第 35 条 · 办理管理主体](条文补录2201.lean#L545) · [第 36 条 · 何时开始施行](条文补录14202.lean#L1000) |
| [上海市实施《中华人民共和国农民专业合作社法》办法](原文/上海市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f) | 53 | [1](上海市实施《中华人民共和国农民专业合作社法》办法.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L138) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L642) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 5 条 · 职责分工事项](条文补录801.lean#L761) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L41) · [第 8 条 · 期限余量](数值规则.lean#L860) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 10 条 · 会同办理](条文补录1201.lean#L1261) · [第 11 条 · 条件与行为同案核对](条文补录8201.lean#L71) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L168) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 14 条 · 义务](行为规范002.lean#L1134) · [第 15 条 · 并列依据核对](条文补录2301.lean#L390) · [第 16 条 · 可选办理方式](条文补录3101.lean#L1006) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 18 条 · 清单义务适用](条文补录2001.lean#L321) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 20 条 · 条件许可行为](条文补录901.lean#L1221) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L232) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L987) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L1020) · [第 30 条 · 条件许可行为](条文补录901.lean#L1234) · [第 31 条 · 并列两项任务](条文补录1101.lean#L975) · [第 32 条 · 择一事由和适用性核对](条文补录7901.lean#L184) · [33](上海市实施《中华人民共和国农民专业合作社法》办法.lean#L26) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 35 条 · 条件许可行为](条文补录901.lean#L1247) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 37 条 · 两项措施逐项核对](条文补录10401.lean#L1000) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L567) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 40 条 · 义务](行为规范002.lean#L1138) · [第 41 条 · 义务](行为规范002.lean#L1142) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L1384) · [第 43 条 · 义务](行为规范002.lean#L1146) · [第 44 条 · 义务](行为规范002.lean#L1150) · [第 45 条 · 组织开展活动](条文补录1701.lean#L389) · [第 46 条 · 义务](行为规范002.lean#L1154) · [第 47 条 · 条件义务](条文补录402.lean#L470) · [第 48 条 · 可选办理方式](条文补录3101.lean#L1034) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L401) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 51 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L155) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 53 条 · 何时开始施行](条文补录002.lean#L915) |
| [上海市实施《中华人民共和国反恐怖主义法》办法](原文/上海市实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec) | 54 | [1](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L155) · [3](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L26) · [4](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L41) · [5](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L57) · [6](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L74) · [7](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L90) · [8](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L106) · [9](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L121) · [10](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L144) · [11](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L533) · [12](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L165) · [第 13 条 · 义务](行为规范003.lean#L12) · [14](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L184) · [15](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L200) · [第 16 条 · 义务](行为规范003.lean#L16) · [17](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L217) · [18](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L234) · [第 19 条 · 立即办理](条文补录1201.lean#L1274) · [第 20 条 · 分句条件禁止](条文补录601.lean#L1587) · [第 21 条 · 分句条件禁止](条文补录601.lean#L1600) · [第 22 条 · 分句条件禁止](条文补录601.lean#L1613) · [23](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L249) · [第 24 条 · 条件义务](条文补录402.lean#L483) · [25](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L543) · [26](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L264) · [第 27 条 · 义务](行为规范003.lean#L20) · [第 28 条 · 义务](行为规范003.lean#L24) · [第 29 条 · 义务](行为规范003.lean#L28) · [第 30 条 · 义务](行为规范003.lean#L32) · [31](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L283) · [32](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L300) · [第 33 条 · 地方程序中的时间与方式要求](条文补录32007.lean#L9) · [第 34 条 · 义务](行为规范003.lean#L36) · [35](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L315) · [36](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L331) · [37](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L347) · [第 38 条 · 义务](行为规范003.lean#L40) · [39](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L363) · [40](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L379) · [41](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L394) · [42](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L409) · [43](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L430) · [44](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L447) · [45](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L462) · [46](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L477) · [47](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L493) · [第 48 条 · 任一情形](条文补录002.lean#L928) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 50 条 · 罚款区间](数值规则.lean#L874) · [第 51 条 · 责令事项及前提核对](条文补录13701.lean#L353) · [第 52 条 · 罚款上限](条文补录101.lean#L1095) · [53](上海市实施《中华人民共和国反恐怖主义法》办法.lean#L508) · [第 54 条 · 何时开始施行](条文补录002.lean#L944) |
| [上海市实施《中华人民共和国国家通用语言文字法》办法](原文/上海市实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和事项](条文补录302.lean#L171) · [第 3 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 4 条 · 加强工作](条文补录1701.lean#L402) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L664) · [第 6 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L92) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 8 条 · 明示途径核对](条文补录2701.lean#L584) · [9](上海市实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 10 条 · 清单义务适用](条文补录2001.lean#L335) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [12](上海市实施《中华人民共和国国家通用语言文字法》办法.lean#L27) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 14 条 · 义务限定核对·依据或标准](条文补录10001.lean#L348) · [第 15 条 · 条件义务](条文补录402.lean#L496) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L392) · [第 19 条 · 责令事项核对](条文补录2601.lean#L96) · [第 20 条 · 履职行为行政处分核对](条文补录3401.lean#L96) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L311) · [第 22 条 · 何时开始施行](条文补录14202.lean#L1014) |
| [上海市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/上海市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec) | 36 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L318) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L690) · [第 5 条 · 义务](行为规范003.lean#L62) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 7 条 · 分句条件义务](条文补录601.lean#L1665) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 9 条 · 转引依据与办理记录](条文补录13501.lean#L186) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L1048) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L582) · [第 13 条 · 为字限定与同案行为核对](条文补录8101.lean#L176) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L446) · [15](上海市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 16 条 · 义务](行为规范003.lean#L66) · [第 17 条 · 办理程度核对](条文补录2501.lean#L455) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 19 条 · 阶段义务](条文补录501.lean#L938) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L299) · [第 21 条 · 条件义务](条文补录402.lean#L561) · [第 22 条 · 并列义务](条文补录402.lean#L574) · [第 23 条 · 条件义务](条文补录402.lean#L587) · [第 24 条 · 条件义务](条文补录402.lean#L600) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 27 条 · 触发事实下的可选路径记录](条文补录12301.lean#L64) · [第 28 条 · 可选办理依据核对](条文补录6301.lean#L170) · [29](上海市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L30) · [第 30 条 · 条件义务](条文补录402.lean#L613) · [第 31 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L66) · [第 32 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L326) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L249) · [第 36 条 · 何时开始施行](条文补录14202.lean#L1028) |
| [上海市实施《中华人民共和国教师法》办法](原文/上海市实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L806) · [第 4 条 · 各级职责](条文补录701.lean#L703) · [第 5 条 · 义务](行为规范003.lean#L73) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L148) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1038) · [第 9 条 · 并列两项任务](条文补录1101.lean#L988) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L371) · [11](上海市实施《中华人民共和国教师法》办法.lean#L11) · [12](上海市实施《中华人民共和国教师法》办法.lean#L29) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 16 条 · 完整引文语境下的选择办理](条文补录17801.lean#L155) · [第 17 条 · 义务](行为规范003.lean#L77) · [第 18 条 · 年满周岁](条文补录101.lean#L1119) · [第 19 条 · 各级职责](条文补录701.lean#L716) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 22 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 23 条 · 办理管理主体](条文补录2201.lean#L584) · [第 24 条 · 何时开始施行](条文补录14202.lean#L1042) |
| [上海市实施《中华人民共和国村民委员会组织法》办法](原文/上海市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742) | 46 | [1](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L29) · [3](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L26) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1057) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L1678) · [第 7 条 · 义务](行为规范003.lean#L84) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L437) · [第 9 条 · 可选事项正反记录核对](条文补录9701.lean#L1032) · [第 10 条 · 分项义务](条文补录302.lean#L187) · [第 11 条 · 过半数](条文补录101.lean#L1132) · [12](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L41) · [第 13 条 · 提前量](条文补录101.lean#L1147) · [第 14 条 · 比例下限](条文补录101.lean#L1159) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L431) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 17 条 · 数量下限](条文补录101.lean#L1173) · [第 18 条 · 过半数](条文补录101.lean#L1186) · [第 19 条 · 过半数](条文补录101.lean#L1202) · [20](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L56) · [第 21 条 · 并列四项任务](条文补录1101.lean#L1001) · [第 22 条 · 义务](行为规范003.lean#L88) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 24 条 · 日数余量](条文补录002.lean#L970) · [第 25 条 · 条件许可行为](条文补录901.lean#L1286) · [第 26 条 · 期限余量](数值规则.lean#L901) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 28 条 · 列举情形之一](条文补录302.lean#L213) · [第 29 条 · 及时办理](条文补录1201.lean#L1300) · [第 30 条 · 义务](行为规范003.lean#L92) · [第 31 条 · 年满周岁](条文补录101.lean#L1216) · [第 32 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 33 条 · 义务](行为规范003.lean#L96) · [第 34 条 · 义务](行为规范003.lean#L100) · [第 35 条 · 义务](行为规范003.lean#L104) · [36](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L73) · [第 37 条 · 义务](行为规范003.lean#L108) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L1076) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 41 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L936) · [45](上海市实施《中华人民共和国村民委员会组织法》办法.lean#L88) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1056) |
| [上海市实施《中华人民共和国残疾人保障法》办法](原文/上海市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 普遍禁止](条文补录701.lean#L729) · [第 3 条 · 义务](行为规范003.lean#L115) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L454) · [第 5 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 8 条 · 义务](行为规范003.lean#L119) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L1271) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L1289) · [第 11 条 · 义务](行为规范003.lean#L123) · [第 12 条 · 义务](行为规范003.lean#L127) · [第 13 条 · 义务](行为规范003.lean#L131) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L519) · [第 15 条 · 义务](行为规范003.lean#L135) · [第 16 条 · 义务](行为规范003.lean#L139) · [第 17 条 · 所据情况和办理记录](条文补录10901.lean#L471) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L660) · [第 19 条 · 义务](行为规范003.lean#L143) · [第 20 条 · 办理程度核对](条文补录2501.lean#L468) · [第 21 条 · 义务](行为规范003.lean#L147) · [第 22 条 · 义务](行为规范003.lean#L151) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 25 条 · 义务](行为规范003.lean#L155) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 27 条 · 义务](行为规范003.lean#L159) · [第 28 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 29 条 · 义务](行为规范003.lean#L163) · [第 30 条 · 义务](行为规范003.lean#L167) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 32 条 · 并列行为核对](条文补录2301.lean#L418) · [第 33 条 · 义务](行为规范003.lean#L171) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 35 条 · 义务](行为规范003.lean#L175) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 38 条 · 明示途径核对](条文补录2701.lean#L610) · [39](上海市实施《中华人民共和国残疾人保障法》办法.lean#L11) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 41 条 · 义务](行为规范003.lean#L179) · [第 42 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 43 条 · 义务](行为规范003.lean#L183) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 45 条 · 义务](行为规范003.lean#L187) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 47 条 · 鼓励与支持事项](条文补录1501.lean#L1482) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 49 条 · 层级职责核对](条文补录4701.lean#L193) · [第 50 条 · 标准规范核对](条文补录1401.lean#L585) · [第 51 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [第 52 条 · 明示途径核对](条文补录2701.lean#L623) · [第 53 条 · 义务](行为规范003.lean#L191) · [第 54 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [55](上海市实施《中华人民共和国残疾人保障法》办法.lean#L39) · [第 56 条 · 指定主体实际经办的核对](条文补录14817.lean#L10) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 58 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [59](上海市实施《中华人民共和国残疾人保障法》办法.lean#L71) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1070) |
| [上海市实施《中华人民共和国突发事件应对法》办法](原文/上海市实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686) | 46 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 4 条 · 分项义务](条文补录302.lean#L233) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 8 条 · 义务](行为规范003.lean#L198) · [第 9 条 · 义务](行为规范003.lean#L202) · [第 10 条 · 结合特定情况办理](条文补录1801.lean#L545) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 13 条 · 周期办理](条文补录1201.lean#L1313) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 15 条 · 配合职责核对](条文补录2801.lean#L455) · [第 16 条 · 义务](行为规范003.lean#L206) · [第 17 条 · 加强工作](条文补录1701.lean#L415) · [第 18 条 · 义务](行为规范003.lean#L210) · [第 19 条 · 义务](行为规范003.lean#L214) · [第 20 条 · 明示途径核对](条文补录2701.lean#L636) · [第 21 条 · 义务](行为规范003.lean#L218) · [第 22 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 25 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 26 条 · 义务](行为规范003.lean#L222) · [第 27 条 · 配合职责核对](条文补录2801.lean#L468) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 30 条 · 阶段义务](条文补录501.lean#L951) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L688) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L1691) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 35 条 · 条件义务](条文补录402.lean#L626) · [36](上海市实施《中华人民共和国突发事件应对法》办法.lean#L11) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 38 条 · 义务](行为规范003.lean#L226) · [第 39 条 · 义务](行为规范003.lean#L230) · [第 40 条 · 义务](行为规范003.lean#L234) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 43 条 · 法律法规转致](条文补录1001.lean#L949) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 45 条 · 列举情形之一](条文补录302.lean#L252) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1084) |
| [上海市实施《中华人民共和国防震减灾法》办法](原文/上海市实施《中华人民共和国防震减灾法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710) | 36 | [1](上海市实施《中华人民共和国防震减灾法》办法.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L288) · [第 3 条 · 直接负责事项](条文补录801.lean#L836) · [第 4 条 · 义务](行为规范003.lean#L288) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 6 条 · 义务](行为规范003.lean#L292) · [第 7 条 · 义务](行为规范003.lean#L296) · [第 8 条 · 办理管理主体](条文补录2201.lean#L597) · [第 9 条 · 条件义务](条文补录402.lean#L678) · [第 10 条 · 条件义务](条文补录402.lean#L691) · [第 11 条 · 并列行为核对](条文补录2301.lean#L432) · [第 12 条 · 两项禁止](条文补录601.lean#L1730) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 14 条 · 义务](行为规范003.lean#L300) · [15](上海市实施《中华人民共和国防震减灾法》办法.lean#L29) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 17 条 · 义务](行为规范003.lean#L304) · [第 18 条 · 规定要求核对](条文补录1401.lean#L624) · [第 19 条 · 阶段义务](条文补录501.lean#L964) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1743) · [第 21 条 · 义务](行为规范003.lean#L308) · [第 22 条 · 义务](行为规范003.lean#L312) · [第 23 条 · 并列公开核对](条文补录2301.lean#L446) · [第 24 条 · 义务](行为规范003.lean#L316) · [第 25 条 · 层级履行核对](条文补录4701.lean#L208) · [26](上海市实施《中华人民共和国防震减灾法》办法.lean#L53) · [27](上海市实施《中华人民共和国防震减灾法》办法.lean#L73) · [第 28 条 · 登记备案要求](条文补录2401.lean#L258) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L1062) · [第 31 条 · 会同办理](条文补录1201.lean#L1339) · [第 32 条 · 义务](行为规范003.lean#L320) · [33](上海市实施《中华人民共和国防震减灾法》办法.lean#L86) · [第 34 条 · 罚款区间](数值规则.lean#L937) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L975) · [36](上海市实施《中华人民共和国防震减灾法》办法.lean#L99) |
| [上海市实施宪法宣誓制度办法](原文/上海市实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272) | 11 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L354) · [第 2 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 3 条 · 地方宣誓条款的承诺次序](条文补录32503.lean#L8) · [第 4 条 · 组织实施主体](条文补录2201.lean#L623) · [第 5 条 · 组织实施主体](条文补录2201.lean#L636) · [第 6 条 · 组织实施主体](条文补录2201.lean#L649) · [第 7 条 · 组织实施主体](条文补录2201.lean#L662) · [8](上海市实施宪法宣誓制度办法.lean#L11) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 10 条 · 事项发生阶段核对](条文补录7001.lean#L341) · [第 11 条 · 何时开始施行](条文补录14202.lean#L1112) |
| [上海市少数民族权益保障条例](原文/上海市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 3 条 · 义务与禁止](条文补录601.lean#L1795) · [第 4 条 · 义务](行为规范003.lean#L404) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 7 条 · 可选行为记录](条文补录9901.lean#L582) · [第 8 条 · 义务](行为规范003.lean#L408) · [第 9 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 11 条 · 义务](行为规范003.lean#L412) · [第 12 条 · 办理程度核对](条文补录2501.lean#L494) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L672) · [第 14 条 · 义务](行为规范003.lean#L416) · [第 15 条 · 义务](行为规范003.lean#L420) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 17 条 · 义务](行为规范003.lean#L424) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 19 条 · 义务](行为规范003.lean#L428) · [第 20 条 · 义务限定核对·依据或标准](条文补录10001.lean#L369) · [21](上海市少数民族权益保障条例.lean#L11) · [22](上海市少数民族权益保障条例.lean#L35) · [第 23 条 · 条件义务](条文补录402.lean#L743) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L992) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L1378) · [第 28 条 · 条件义务](条文补录402.lean#L756) · [第 29 条 · 两项禁止](条文补录601.lean#L1808) · [第 30 条 · 可选办理方式](条文补录3101.lean#L1104) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L277) · [第 33 条 · 何时开始施行](条文补录14202.lean#L1140) |
| [上海市居民委员会工作条例](原文/上海市居民委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录302.lean#L361) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 7 条 · 支持职责核对](条文补录2801.lean#L520) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L237) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L284) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L779) · [第 11 条 · 并列行为核对](条文补录2301.lean#L488) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L688) · [第 13 条 · 义务](行为规范003.lean#L486) · [第 14 条 · 义务](行为规范003.lean#L490) · [第 15 条 · 义务](行为规范003.lean#L494) · [第 16 条 · 义务](行为规范003.lean#L498) · [第 17 条 · 在字限定与同案行为核对](条文补录8101.lean#L236) · [18](上海市居民委员会工作条例.lean#L11) · [第 19 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 20 条 · 义务](行为规范003.lean#L502) · [第 21 条 · 阶段义务](条文补录501.lean#L1016) · [第 22 条 · 义务](行为规范003.lean#L506) · [第 23 条 · 条件下的两项义务](条文补录602.lean#L27) · [第 24 条 · 义务](行为规范003.lean#L510) · [第 25 条 · 义务](行为规范003.lean#L514) · [第 26 条 · 组织活动](条文补录1701.lean#L441) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 28 条 · 义务](行为规范003.lean#L518) · [第 29 条 · 听取职责核对](条文补录2801.lean#L533) · [30](上海市居民委员会工作条例.lean#L33) · [第 31 条 · 义务](行为规范003.lean#L522) · [第 32 条 · 义务](行为规范003.lean#L526) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L623) · [第 34 条 · 许可条件与依据](条文补录2101.lean#L792) · [第 35 条 · 明示途径核对](条文补录2701.lean#L701) · [第 36 条 · 义务](行为规范003.lean#L530) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 38 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L48) · [第 39 条 · 何时开始施行](条文补录14202.lean#L1154) |
| [上海市工会条例](原文/上海市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L390) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L431) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 8 条 · 适用语境与禁止行为](条文补录14826.lean#L11) · [第 9 条 · 明文权利的行使记录](条文补录19201.lean#L45) · [第 10 条 · 分句条件义务](条文补录602.lean#L40) · [第 11 条 · 支持职责核对](条文补录2801.lean#L546) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L876) · [13](上海市工会条例.lean#L11) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 15 条 · 可选行为记录](条文补录9901.lean#L639) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 17 条 · 各级职责](条文补录701.lean#L768) · [第 18 条 · 听取职责核对](条文补录2801.lean#L559) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L732) · [第 20 条 · 听取职责核对](条文补录2801.lean#L572) · [第 21 条 · 条件义务](条文补录402.lean#L782) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L1020) · [第 23 条 · 阶段义务](条文补录501.lean#L1029) · [第 24 条 · 办理场合与履行记录](条文补录10701.lean#L714) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 30 条 · 行使条件与完整事项](条文补录2101.lean#L818) · [第 31 条 · 期限余量](数值规则.lean#L1010) · [第 32 条 · 立即办理](条文补录1201.lean#L1417) · [第 33 条 · 并列行为核对](条文补录2301.lean#L502) · [第 34 条 · 支持职责核对](条文补录2801.lean#L585) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [第 36 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 37 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L88) · [第 38 条 · 条件义务](条文补录402.lean#L795) · [第 39 条 · 日数余量](条文补录002.lean#L1059) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L1034) · [第 41 条 · 条件义务](条文补录402.lean#L808) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 44 条 · 为字限定与同案行为核对](条文补录8101.lean#L251) · [第 45 条 · 完整前件与行权分支](条文补录13201.lean#L113) · [第 46 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 47 条 · 可选行为及其限定核对](条文补录14823.lean#L60) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 49 条 · 任一情形](条文补录002.lean#L1076) · [第 50 条 · 条件授权分支核对](条文补录3701.lean#L1048) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L831) · [第 53 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L191) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 55 条 · 何时开始施行](条文补录14202.lean#L1168) |
| [上海市市容环境卫生管理条例](原文/上海市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143) | 68 | [1](上海市市容环境卫生管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L377) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 4 条 · 义务](行为规范003.lean#L537) · [第 5 条 · 直接负责事项](条文补录801.lean#L866) · [第 6 条 · 决定审批主体](条文补录2201.lean#L675) · [第 7 条 · 义务](行为规范003.lean#L541) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L488) · [9](上海市市容环境卫生管理条例.lean#L29) · [第 10 条 · 阶段义务](条文补录501.lean#L1042) · [第 11 条 · 分句条件义务](条文补录602.lean#L53) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L1104) · [第 15 条 · 并列主体义务核对](条文补录5401.lean#L25) · [16](上海市市容环境卫生管理条例.lean#L42) · [第 17 条 · 义务](行为规范003.lean#L545) · [第 18 条 · 义务](行为规范003.lean#L549) · [第 19 条 · 分句条件义务](条文补录602.lean#L66) · [第 20 条 · 罚款区间](条文补录002.lean#L1093) · [第 21 条 · 罚款区间](条文补录002.lean#L1111) · [第 22 条 · 罚款区间](条文补录002.lean#L1128) · [第 23 条 · 罚款区间](条文补录002.lean#L1142) · [第 24 条 · 适应关系核对](条文补录2701.lean#L714) · [第 25 条 · 罚款区间](条文补录002.lean#L1155) · [第 26 条 · 罚款区间](条文补录002.lean#L1170) · [第 27 条 · 罚款区间](条文补录002.lean#L1184) · [第 28 条 · 义务](行为规范003.lean#L553) · [第 29 条 · 罚款区间](条文补录002.lean#L1197) · [第 30 条 · 罚款区间](条文补录002.lean#L1214) · [第 31 条 · 罚款区间](条文补录002.lean#L1227) · [第 32 条 · 罚款区间](条文补录002.lean#L1243) · [第 33 条 · 触发事实下的义务记录](条文补录12301.lean#L81) · [第 34 条 · 许可条件与方式](条文补录2101.lean#L844) · [35](上海市市容环境卫生管理条例.lean#L55) · [第 36 条 · 义务](行为规范003.lean#L557) · [第 37 条 · 阶段义务](条文补录501.lean#L1055) · [第 38 条 · 条件义务](条文补录402.lean#L821) · [第 39 条 · 罚款区间](条文补录002.lean#L1260) · [第 40 条 · 加强工作](条文补录1701.lean#L454) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 42 条 · 罚款区间](条文补录002.lean#L1275) · [第 43 条 · 并列三项任务](条文补录1101.lean#L1235) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 45 条 · 罚款区间](数值规则.lean#L1023) · [第 46 条 · 罚款区间](条文补录002.lean#L1289) · [第 47 条 · 罚款区间](条文补录002.lean#L1305) · [第 48 条 · 罚款区间](条文补录002.lean#L1320) · [第 49 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 50 条 · 罚款区间](条文补录002.lean#L1334) · [第 51 条 · 罚款区间](条文补录002.lean#L1354) · [第 52 条 · 罚款区间](条文补录002.lean#L1370) · [53](上海市市容环境卫生管理条例.lean#L68) · [第 54 条 · 条件许可行为](条文补录901.lean#L1455) · [第 55 条 · 事后履责分支核对](条文补录3701.lean#L1062) · [第 56 条 · 听取职责核对](条文补录2801.lean#L598) · [第 57 条 · 加强工作力度核对](条文补录2801.lean#L611) · [第 58 条 · 义务](行为规范003.lean#L561) · [第 59 条 · 办理管理主体](条文补录2201.lean#L688) · [第 60 条 · 罚款区间](条文补录002.lean#L1388) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 62 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L1117) · [第 64 条 · 义务](行为规范003.lean#L565) · [第 65 条 · 将字限定与同案行为核对](条文补录8101.lean#L266) · [第 66 条 · 政策表述与事项](条文补录1902.lean#L265) · [第 67 条 · 另有规定援引核对](条文补录8001.lean#L461) · [第 68 条 · 何时开始施行](条文补录002.lean#L1406) |
| [上海市征兵工作条例](原文/上海市征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域和事项](条文补录302.lean#L477) · [第 3 条 · 明文义务的履行记录](条文补录19201.lean#L62) · [第 4 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [8](上海市征兵工作条例.lean#L11) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L301) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 11 条 · 并列义务](条文补录402.lean#L1029) · [第 12 条 · 分句条件义务](条文补录602.lean#L222) · [第 13 条 · 义务](行为规范003.lean#L775) · [第 14 条 · 直接负责事项](条文补录801.lean#L926) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L820) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L1469) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 18 条 · 义务](行为规范003.lean#L779) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L1487) · [第 20 条 · 并列行为核对](条文补录2301.lean#L558) · [第 21 条 · 办理管理主体](条文补录2201.lean#L727) · [第 22 条 · 义务](行为规范003.lean#L783) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 25 条 · 义务](行为规范003.lean#L787) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 28 条 · 按时办理](条文补录1201.lean#L1456) · [第 29 条 · 并列行为核对](条文补录2301.lean#L572) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 31 条 · 完整引文语境下的行使权利](条文补录17801.lean#L227) · [第 32 条 · 制定编制主体](条文补录2201.lean#L740) · [第 33 条 · 清单权利适用](条文补录2001.lean#L377) · [第 34 条 · 可选行为记录](条文补录9901.lean#L658) · [第 35 条 · 制定编制主体](条文补录2201.lean#L753) · [第 36 条 · 罚款区间](条文补录002.lean#L1740) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L425) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 39 条 · 倍数罚款](条文补录101.lean#L1257) · [第 40 条 · 罚款区间](数值规则.lean#L1103) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 43 条 · 阶段义务](条文补录501.lean#L1133) · [第 44 条 · 条件授权分支核对](条文补录3701.lean#L1104) · [第 45 条 · 可选行为逐份记录核对](条文补录9101.lean#L426) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1252) |
| [上海市志愿服务条例](原文/上海市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1692) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L833) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 9 条 · 职责分工事项](条文补录801.lean#L941) · [第 10 条 · 义务](行为规范003.lean#L794) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L123) · [第 12 条 · 义务](行为规范003.lean#L798) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L1118) · [第 14 条 · 清单权利适用](条文补录2001.lean#L391) · [第 15 条 · 分项义务](条文补录302.lean#L493) · [第 16 条 · 可选行为逐份记录核对](条文补录9101.lean#L444) · [17](上海市志愿服务条例.lean#L11) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L462) · [第 19 条 · 可选办理方式](条文补录3101.lean#L1132) · [第 20 条 · 义务](行为规范003.lean#L802) · [21](上海市志愿服务条例.lean#L26) · [第 22 条 · 可选办理方式](条文补录3101.lean#L1146) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 24 条 · 阶段义务](条文补录501.lean#L1146) · [第 25 条 · 禁止](行为规范003.lean#L806) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L857) · [第 27 条 · 并列行为核对](条文补录2301.lean#L586) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L1152) · [第 29 条 · 周期办理](条文补录1201.lean#L1469) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 31 条 · 条件许可行为](条文补录901.lean#L1494) · [32](上海市志愿服务条例.lean#L42) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 34 条 · 可选办理方式](条文补录3101.lean#L1160) · [第 35 条 · 按参照援引核对办理](条文补录9401.lean#L373) · [第 36 条 · 何时开始施行](条文补录14202.lean#L1266) |
| [上海市急救医疗服务条例](原文/上海市急救医疗服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a) | 66 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域和事项](条文补录302.lean#L513) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L956) · [第 6 条 · 义务](行为规范003.lean#L813) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 8 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L134) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L476) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 11 条 · 义务](行为规范003.lean#L817) · [第 12 条 · 义务](行为规范003.lean#L821) · [第 13 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 14 条 · 普遍禁止](条文补录701.lean#L846) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [16](上海市急救医疗服务条例.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 18 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L245) · [第 19 条 · 立即办理](条文补录1201.lean#L1482) · [第 20 条 · 阶段义务](条文补录501.lean#L1159) · [第 21 条 · 及时办理](条文补录1201.lean#L1495) · [第 22 条 · 任一情形](条文补录002.lean#L1761) · [第 23 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L120) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 25 条 · 义务](行为规范003.lean#L825) · [26](上海市急救医疗服务条例.lean#L21) · [27](上海市急救医疗服务条例.lean#L31) · [第 28 条 · 义务](行为规范003.lean#L829) · [第 29 条 · 义务](行为规范003.lean#L833) · [第 30 条 · 义务](行为规范003.lean#L837) · [第 31 条 · 批准或同意等前提](条文补录501.lean#L1172) · [第 32 条 · 义务](行为规范003.lean#L841) · [第 33 条 · 义务](行为规范003.lean#L845) · [第 34 条 · 义务](行为规范003.lean#L849) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1169) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 37 条 · 义务](行为规范003.lean#L853) · [第 38 条 · 义务](行为规范003.lean#L857) · [第 39 条 · 义务](行为规范003.lean#L861) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L491) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L307) · [第 43 条 · 工作措施与目标分列核对](条文补录14820.lean#L50) · [第 44 条 · 政策表述与事项](条文补录1902.lean#L321) · [第 45 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L138) · [第 46 条 · 村居委员会职责](条文补录701.lean#L859) · [第 47 条 · 条件义务](条文补录402.lean#L1042) · [第 48 条 · 义务](行为规范003.lean#L865) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 50 条 · 条件许可行为](条文补录901.lean#L1507) · [第 51 条 · 完整引文语境下的选择办理](条文补录17801.lean#L263) · [52](上海市急救医疗服务条例.lean#L41) · [第 53 条 · 完整引文语境下的履行义务](条文补录17801.lean#L281) · [第 54 条 · 及时办理](条文补录1201.lean#L1508) · [第 55 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [56](上海市急救医疗服务条例.lean#L51) · [第 57 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 58 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 59 条 · 罚款区间](条文补录002.lean#L1778) · [第 60 条 · 罚款区间](条文补录002.lean#L1791) · [第 61 条 · 罚款区间](条文补录002.lean#L1804) · [第 62 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L30) · [第 63 条 · 罚款区间](数值规则.lean#L1116) · [第 64 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 65 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L67) · [第 66 条 · 何时开始施行](条文补录14401.lean#L70) |
| [上海市慈善条例](原文/上海市慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605) | 74 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 并列原则核对](条文补录1401.lean#L676) · [第 4 条 · 义务](行为规范003.lean#L872) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L335) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1171) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 10 条 · 主体许可行为](条文补录901.lean#L1520) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L1132) · [第 12 条 · 规定要求核对](条文补录1401.lean#L689) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 15 条 · 普遍禁止](条文补录701.lean#L872) · [第 16 条 · 登记备案要求](条文补录2401.lean#L297) · [第 17 条 · 分句条件义务](条文补录602.lean#L235) · [第 18 条 · 义务](行为规范003.lean#L876) · [第 19 条 · 条件权利行使](条文补录901.lean#L1533) · [第 20 条 · 制定编制主体](条文补录2201.lean#L766) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 22 条 · 日数余量](条文补录002.lean#L1817) · [第 23 条 · 分项义务](条文补录302.lean#L529) · [第 24 条 · 清单许可适用](条文补录2001.lean#L405) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 27 条 · 条件义务](条文补录402.lean#L1055) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L335) · [第 29 条 · 条件下的义务与禁止](条文补录602.lean#L248) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L1190) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L768) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 33 条 · 期限余量](数值规则.lean#L1129) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L371) · [第 35 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 36 条 · 分句条件义务](条文补录602.lean#L261) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L506) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 40 条 · 地方治理明确措施的记录](条文补录21101.lean#L449) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L349) · [第 42 条 · 加强工作](条文补录1701.lean#L493) · [43](上海市慈善条例.lean#L11) · [第 44 条 · 政策表述与事项](条文补录1902.lean#L363) · [第 45 条 · 指定日期所在周的归属](条文补录31101.lean#L8) · [第 46 条 · 政策表述与事项](条文补录1902.lean#L377) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 48 条 · 逐年办理](条文补录1201.lean#L1521) · [49](上海市慈善条例.lean#L21) · [第 50 条 · 条件义务](条文补录402.lean#L1068) · [第 51 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 52 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L101) · [第 53 条 · 工作日数余量](条文补录002.lean#L1832) · [第 54 条 · 条件义务](条文补录402.lean#L1081) · [第 55 条 · 纳入或列入事项](条文补录1601.lean#L1208) · [第 56 条 · 义务](行为规范003.lean#L880) · [第 57 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [58](上海市慈善条例.lean#L31) · [第 59 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 60 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 61 条 · 乡镇和街道职责](条文补录701.lean#L885) · [第 62 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 63 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 64 条 · 义务](行为规范003.lean#L884) · [第 65 条 · 分句条件义务](条文补录602.lean#L274) · [第 66 条 · 义务](行为规范003.lean#L888) · [第 67 条 · 义务](行为规范003.lean#L892) · [第 68 条 · 义务](行为规范003.lean#L896) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 70 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 71 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 72 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 73 条 · 按参照援引核对办理](条文补录9401.lean#L392) · [第 74 条 · 何时开始施行](条文补录14202.lean#L1280) |
| [上海市拆除违法建筑若干规定](原文/上海市拆除违法建筑若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 3 条 · 职责分工事项](条文补录801.lean#L986) · [第 4 条 · 分句条件义务](条文补录602.lean#L287) · [第 5 条 · 义务](行为规范003.lean#L918) · [第 6 条 · 义务](行为规范003.lean#L922) · [第 7 条 · 立即办理](条文补录1201.lean#L1547) · [第 8 条 · 条件义务](条文补录402.lean#L1094) · [9](上海市拆除违法建筑若干规定.lean#L11) · [第 10 条 · 条件义务](条文补录402.lean#L1107) · [第 11 条 · 当场办理](条文补录1201.lean#L1560) · [第 12 条 · 阶段义务](条文补录501.lean#L1185) · [第 13 条 · 分句条件义务](条文补录602.lean#L300) · [第 14 条 · 分句条件义务](条文补录602.lean#L313) · [第 15 条 · 义务](行为规范003.lean#L926) · [第 16 条 · 条件禁止](条文补录402.lean#L1120) · [第 17 条 · 义务](行为规范003.lean#L930) · [第 18 条 · 条件授权分支核对](条文补录3701.lean#L1174) · [第 19 条 · 义务](行为规范003.lean#L934) · [第 20 条 · 列举行为行政处分核对](条文补录3401.lean#L152) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 22 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L66) · [第 23 条 · 参照依据与可比性记录](条文补录13501.lean#L202) · [第 24 条 · 何时开始施行](条文补录14202.lean#L1308) |
| [上海市推进国际商事仲裁中心建设条例](原文/上海市推进国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 3 条 · 义务](行为规范003.lean#L984) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L551) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L405) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [第 8 条 · 义务](行为规范003.lean#L988) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 10 条 · 政策表述与事项](条文补录1902.lean#L419) · [第 11 条 · 并列义务](条文补录402.lean#L1146) · [第 12 条 · 义务](行为规范003.lean#L992) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L433) · [第 14 条 · 义务](行为规范003.lean#L996) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1776) · [第 16 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 17 条 · 政策表述与事项](条文补录1902.lean#L447) · [第 18 条 · 义务](行为规范003.lean#L1000) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L461) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L475) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L1152) · [22](上海市推进国际商事仲裁中心建设条例.lean#L11) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L637) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L807) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L1586) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 27 条 · 义务](行为规范003.lean#L1004) · [第 28 条 · 政策表述与事项](条文补录1902.lean#L489) · [第 29 条 · 政策表述与事项](条文补录1902.lean#L503) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L517) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L531) · [第 32 条 · 可选办理方式](条文补录3101.lean#L1174) · [第 33 条 · 义务](行为规范003.lean#L1008) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1790) · [第 35 条 · 工作措施与目标分列核对](条文补录14820.lean#L69) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L822) · [第 38 条 · 何时开始施行](条文补录14202.lean#L1336) |
| [上海市推进国际航运中心建设条例](原文/上海市推进国际航运中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L444) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1209) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1228) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L924) · [第 9 条 · 义务](行为规范003.lean#L1015) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L566) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L1247) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 13 条 · 表彰奖励适用对象核对](条文补录4801.lean#L177) · [14](上海市推进国际航运中心建设条例.lean#L11) · [15](上海市推进国际航运中心建设条例.lean#L28) · [第 16 条 · 阶段义务](条文补录501.lean#L1211) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L545) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L559) · [第 20 条 · 会同办理](条文补录1201.lean#L1599) · [21](上海市推进国际航运中心建设条例.lean#L55) · [第 22 条 · 政策表述与事项](条文补录1902.lean#L573) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L1266) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L587) · [第 25 条 · 政策表述与事项](条文补录1902.lean#L601) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L615) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L629) · [第 28 条 · 支持事项](条文补录1501.lean#L1804) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L643) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L1285) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L981) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L1304) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L581) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L740) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L1323) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L657) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1818) · [第 39 条 · 为字限定与同案行为核对](条文补录8101.lean#L311) · [第 40 条 · 何时开始施行](条文补录14202.lean#L1350) |
| [上海市推进国际贸易中心建设条例](原文/上海市推进国际贸易中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 3 条 · 义务](行为规范003.lean#L1022) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 5 条 · 加强工作](条文补录1701.lean#L519) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1000) · [第 7 条 · 义务](行为规范003.lean#L1026) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1342) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1361) · [第 11 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1326) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 14 条 · 加强工作](条文补录1701.lean#L532) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L779) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L671) · [第 17 条 · 并列五项任务](条文补录1101.lean#L1339) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L753) · [19](上海市推进国际贸易中心建设条例.lean#L11) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L1380) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 22 条 · 加强工作](条文补录1701.lean#L545) · [第 23 条 · 义务](行为规范003.lean#L1030) · [第 24 条 · 政策表述与资格](条文补录1902.lean#L685) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L766) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L1399) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1832) · [第 29 条 · 支持职责核对](条文补录2801.lean#L650) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 31 条 · 并列两项任务](条文补录1101.lean#L1378) · [32](上海市推进国际贸易中心建设条例.lean#L38) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L699) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 36 条 · 组织职责核对](条文补录2801.lean#L663) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L146) · [第 38 条 · 制定文件](条文补录1601.lean#L1234) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 40 条 · 明示途径核对](条文补录2701.lean#L792) · [第 41 条 · 义务](行为规范003.lean#L1034) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L1418) · [第 44 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L943) · [第 46 条 · 义务](行为规范003.lean#L1038) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L581) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L713) · [第 49 条 · 引导职责核对](条文补录2801.lean#L676) · [第 50 条 · 会同办理](条文补录1201.lean#L1612) · [第 51 条 · 会同职责核对](条文补录2801.lean#L689) · [第 52 条 · 并列行为核对](条文补录2301.lean#L600) · [第 53 条 · 义务](行为规范003.lean#L1042) · [第 54 条 · 行动与明示依据核对](条文补录2501.lean#L546) · [第 55 条 · 义务](行为规范003.lean#L1046) · [第 56 条 · 会同职责核对](条文补录2801.lean#L702) · [第 57 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 58 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 59 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1364) |
| [上海市推进国际金融中心建设条例](原文/上海市推进国际金融中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L728) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1437) · [第 5 条 · 义务](行为规范003.lean#L1053) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 7 条 · 义务](行为规范003.lean#L1057) · [第 8 条 · 义务](行为规范003.lean#L1061) · [第 9 条 · 义务](行为规范003.lean#L1065) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1019) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L962) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1846) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L596) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 15 条 · 义务](行为规范003.lean#L1069) · [第 16 条 · 义务](行为规范003.lean#L1073) · [第 17 条 · 政策表述与事项](条文补录1902.lean#L727) · [第 18 条 · 义务](行为规范003.lean#L1077) · [第 19 条 · 义务](行为规范003.lean#L1081) · [第 20 条 · 义务](行为规范003.lean#L1085) · [第 21 条 · 义务](行为规范003.lean#L1089) · [第 22 条 · 义务](行为规范003.lean#L1093) · [第 23 条 · 支持事项](条文补录1501.lean#L1860) · [第 24 条 · 义务](行为规范003.lean#L1097) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L1456) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L741) · [第 27 条 · 指定主体共同办理的核对](条文补录13901.lean#L622) · [第 28 条 · 义务](行为规范003.lean#L1101) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L1475) · [第 30 条 · 支持事项](条文补录1501.lean#L1874) · [第 31 条 · 支持事项](条文补录1501.lean#L1888) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L755) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1902) · [第 34 条 · 义务](行为规范003.lean#L1105) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L769) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L1494) · [第 38 条 · 义务](行为规范003.lean#L1109) · [第 39 条 · 支持事项](条文补录1501.lean#L1916) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L1513) · [第 41 条 · 会同办理义务核对](条文补录4401.lean#L140) · [第 42 条 · 义务](行为规范003.lean#L1113) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L1532) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L596) · [第 45 条 · 两项义务分句核对](条文补录4901.lean#L182) · [第 46 条 · 条件义务](条文补录402.lean#L1159) · [第 47 条 · 义务](行为规范003.lean#L1117) · [第 48 条 · 会同职责核对](条文补录2801.lean#L741) · [第 49 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [50](上海市推进国际金融中心建设条例.lean#L11) · [第 51 条 · 并列四项任务](条文补录1101.lean#L1430) · [第 52 条 · 义务](行为规范003.lean#L1121) · [第 53 条 · 政策表述与事项](条文补录1902.lean#L783) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1930) · [第 55 条 · 义务](行为规范003.lean#L1125) · [第 56 条 · 制度建设动作核对](条文补录7201.lean#L611) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L1551) · [第 58 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 59 条 · 义务](行为规范003.lean#L1129) · [第 60 条 · 工作措施与目标分列核对](条文补录14820.lean#L88) · [第 61 条 · 政策表述与事项](条文补录1902.lean#L797) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L1570) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L1589) · [第 64 条 · 义务](行为规范003.lean#L1133) · [第 65 条 · 何时开始施行](条文补录14202.lean#L1378) |
| [上海市推进科技创新中心建设条例](原文/上海市推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录302.lean#L549) · [3](上海市推进科技创新中心建设条例.lean#L64) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1443) · [第 6 条 · 直接负责事项](条文补录801.lean#L1016) · [第 7 条 · 加强工作](条文补录1701.lean#L558) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1456) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L611) · [第 10 条 · 义务](行为规范003.lean#L1140) · [第 11 条 · 政策表述与事项](条文补录1902.lean#L811) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 13 条 · 可选行为记录](条文补录9901.lean#L696) · [第 14 条 · 支持事项](条文补录1501.lean#L1944) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L825) · [第 17 条 · 鼓励事项](条文补录1502.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L839) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L853) · [21](上海市推进科技创新中心建设条例.lean#L11) · [第 22 条 · 职责分工事项](条文补录801.lean#L1031) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 24 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 25 条 · 选项和选项分句分别核对](条文补录10301.lean#L76) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1038) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L656) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L1703) · [第 29 条 · 支持事项](条文补录1502.lean#L26) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 31 条 · 支持事项](条文补录1502.lean#L40) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L559) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L867) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L881) · [38](上海市推进科技创新中心建设条例.lean#L33) · [第 39 条 · 主体许可行为](条文补录901.lean#L1559) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1057) · [第 41 条 · 鼓励事项](条文补录1502.lean#L54) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L1247) · [第 43 条 · 支持事项](条文补录1502.lean#L68) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L1260) · [第 45 条 · 引导职责核对](条文补录2801.lean#L754) · [第 46 条 · 会同职责核对](条文补录2801.lean#L767) · [第 47 条 · 并列两项任务](条文补录1101.lean#L1521) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1076) · [第 49 条 · 制度建设动作核对](条文补录7201.lean#L626) · [第 50 条 · 明示途径核对](条文补录2701.lean#L805) · [第 51 条 · 公示公开要求](条文补录2401.lean#L310) · [第 52 条 · 义务](行为规范003.lean#L1144) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1095) · [第 54 条 · 政策表述与事项](条文补录1902.lean#L895) · [第 55 条 · 制度建立和完善分项核对](条文补录7201.lean#L641) · [第 56 条 · 条件义务](条文补录402.lean#L1172) · [第 57 条 · 鼓励事项](条文补录1502.lean#L82) · [第 58 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L176) · [第 59 条 · 何时开始施行](条文补录14202.lean#L1392) |
| [上海市教育督导条例](原文/上海市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L375) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [4](上海市教育督导条例.lean#L11) · [第 5 条 · 义务](行为规范004.lean#L12) · [第 6 条 · 鼓励与支持事项](条文补录1502.lean#L96) · [第 7 条 · 可选行为记录](条文补录9901.lean#L715) · [第 8 条 · 义务](行为规范004.lean#L16) · [第 9 条 · 义务](行为规范004.lean#L20) · [第 10 条 · 条件义务](条文补录402.lean#L1185) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L300) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L317) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L539) · [第 14 条 · 数量下限](条文补录101.lean#L1271) · [第 15 条 · 义务](行为规范004.lean#L24) · [第 16 条 · 清单许可适用](条文补录2001.lean#L419) · [第 17 条 · 义务与禁止](条文补录602.lean#L378) · [第 18 条 · 条件义务](条文补录402.lean#L1198) · [第 19 条 · 义务](行为规范004.lean#L28) · [第 20 条 · 及时办理](条文补录1201.lean#L1625) · [第 21 条 · 期限余量](数值规则.lean#L1168) · [22](上海市教育督导条例.lean#L27) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 24 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 25 条 · 义务](行为规范004.lean#L36) · [第 26 条 · 义务](行为规范004.lean#L40) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 30 条 · 何时开始施行](条文补录14202.lean#L1406) |
| [上海市数据条例](原文/上海市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 分项释义同一对象核对](条文补录9201.lean#L161) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1114) · [第 4 条 · 义务](行为规范004.lean#L47) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 鼓励事项](条文补录1502.lean#L110) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1608) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1627) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L1273) · [第 10 条 · 义务](行为规范004.lean#L51) · [第 11 条 · 支持事项](条文补录1502.lean#L124) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L673) · [第 13 条 · 条件义务](条文补录402.lean#L1211) · [第 14 条 · 可选事项明示除外核对](条文补录8601.lean#L227) · [第 15 条 · 主体许可行为](条文补录901.lean#L1572) · [第 16 条 · 条件下的两项义务](条文补录602.lean#L404) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L299) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L521) · [第 19 条 · 条件下的义务与禁止](条文补录602.lean#L417) · [第 20 条 · 清单义务适用](条文补录2001.lean#L433) · [第 21 条 · 法律行政法规转致](条文补录1001.lean#L1157) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L430) · [第 23 条 · 义务中的两项关联记录](条文补录11901.lean#L29) · [第 24 条 · 并列原则核对](条文补录1401.lean#L754) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L656) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L818) · [第 27 条 · 分句条件义务](条文补录602.lean#L443) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L805) · [第 30 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 31 条 · 可选行为记录](条文补录9901.lean#L734) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L1188) · [第 33 条 · 条件义务](条文补录402.lean#L1224) · [第 34 条 · 并列行为核对](条文补录2301.lean#L614) · [第 35 条 · 义务](行为规范004.lean#L55) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L690) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 39 条 · 期限余量](数值规则.lean#L1184) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L1299) · [第 41 条 · 适用语境与选择办理](条文补录13801.lean#L470) · [第 42 条 · 制定编制主体](条文补录2201.lean#L805) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1133) · [第 44 条 · 组织职责核对](条文补录2801.lean#L780) · [第 45 条 · 规定要求核对](条文补录1401.lean#L767) · [第 46 条 · 分句条件义务](条文补录602.lean#L456) · [第 47 条 · 义务](行为规范004.lean#L59) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L1646) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1152) · [第 51 条 · 义务](行为规范004.lean#L63) · [第 52 条 · 规定要求核对](条文补录1401.lean#L780) · [第 53 条 · 政策表述与事项](条文补录1902.lean#L909) · [第 54 条 · 义务](行为规范004.lean#L67) · [第 55 条 · 任一情形](条文补录002.lean#L1947) · [第 56 条 · 两条可选路径核对](条文补录5301.lean#L137) · [第 57 条 · 组织活动](条文补录1701.lean#L571) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L1665) · [第 59 条 · 列明手段与对应事项核对](条文补录9001.lean#L206) · [第 60 条 · 政策表述与事项](条文补录1902.lean#L923) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L1684) · [62](上海市数据条例.lean#L11) · [第 63 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1171) · [第 64 条 · 根据实际情况办理](条文补录1801.lean#L818) · [第 65 条 · 政策表述与事项](条文补录1902.lean#L937) · [第 66 条 · 健全或完善事项](条文补录1601.lean#L1312) · [第 67 条 · 制定文件](条文补录1601.lean#L1325) · [第 68 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L981) · [第 69 条 · 行动与明示依据核对](条文补录2501.lean#L572) · [第 70 条 · 政策表述与事项](条文补录1902.lean#L951) · [第 71 条 · 政策表述与事项](条文补录1902.lean#L965) · [第 72 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1000) · [第 73 条 · 实际情况和需要核对](条文补录7401.lean#L626) · [第 74 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1019) · [第 75 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1038) · [76](上海市数据条例.lean#L21) · [第 77 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1057) · [第 78 条 · 制度运行与推行核对](条文补录7201.lean#L671) · [第 79 条 · 按引导语核对前两项义务](条文补录16301.lean#L657) · [第 80 条 · 制度建设动作核对](条文补录7201.lean#L686) · [第 81 条 · 并列依据核对](条文补录2301.lean#L628) · [第 82 条 · 义务](行为规范004.lean#L71) · [83](上海市数据条例.lean#L31) · [第 84 条 · 会同办理](条文补录1201.lean#L1638) · [第 85 条 · 支持事项](条文补录1502.lean#L138) · [第 86 条 · 法律行政法规转致](条文补录1001.lean#L1170) · [第 87 条 · 列举行为择一核对](条文补录4201.lean#L291) · [第 88 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 89 条 · 限定方式与选择办理](条文补录13801.lean#L487) · [第 90 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 91 条 · 何时开始施行](条文补录002.lean#L1963) |
| [上海市文物保护条例](原文/上海市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L29) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L707) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1338) · [第 7 条 · 义务](行为规范004.lean#L85) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L793) · [第 9 条 · 鼓励事项](条文补录1502.lean#L152) · [第 10 条 · 鼓励与支持事项](条文补录1502.lean#L166) · [第 11 条 · 按项核对明列职责](条文补录9301.lean#L556) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 13 条 · 制定编制主体](条文补录2201.lean#L844) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L199) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L1188) · [第 16 条 · 并列行为核对](条文补录2301.lean#L656) · [第 17 条 · 条件下的两项义务](条文补录602.lean#L482) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L1721) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [22](上海市文物保护条例.lean#L11) · [第 23 条 · 义务](行为规范004.lean#L89) · [第 24 条 · 分句条件义务](条文补录602.lean#L495) · [25](上海市文物保护条例.lean#L37) · [第 26 条 · 立即办理](条文补录1201.lean#L1651) · [第 27 条 · 义务](行为规范004.lean#L93) · [第 28 条 · 义务](行为规范004.lean#L97) · [第 29 条 · 义务](行为规范004.lean#L101) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L979) · [第 31 条 · 并列两项任务](条文补录1101.lean#L1534) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L1664) · [33](上海市文物保护条例.lean#L47) · [第 34 条 · 并列义务](条文补录402.lean#L1263) · [第 35 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 36 条 · 条件与行为同案核对](条文补录8201.lean#L86) · [第 37 条 · 免费办理](条文补录1201.lean#L1677) · [第 38 条 · 鼓励事项](条文补录1502.lean#L180) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L993) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 41 条 · 列举情形之一](条文补录302.lean#L565) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 43 条 · 明示前提的承办核对](条文补录10601.lean#L318) · [第 44 条 · 何时开始施行](条文补录14203.lean#L28) |
| [上海市无废城市建设条例](原文/上海市无废城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 地域和事项](条文补录302.lean#L623) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1076) · [第 4 条 · 普遍义务](条文补录701.lean#L924) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L937) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1703) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1722) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 9 条 · 鼓励事项](条文补录1502.lean#L194) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 11 条 · 会同办理](条文补录1201.lean#L1716) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 13 条 · 义务](行为规范004.lean#L159) · [第 14 条 · 义务](行为规范004.lean#L163) · [第 15 条 · 明示办理依据和办理记录](条文补录10901.lean#L505) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L468) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L585) · [第 19 条 · 义务](行为规范004.lean#L167) · [第 20 条 · 加强工作](条文补录1701.lean#L610) · [第 21 条 · 组织活动](条文补录1701.lean#L623) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 23 条 · 政策表述与事项](条文补录1902.lean#L1007) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L1021) · [第 25 条 · 并列四项任务](条文补录1101.lean#L1560) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L1035) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L950) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1573) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L202) · [第 30 条 · 会同办理](条文补录1201.lean#L1729) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L1049) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L1742) · [33](上海市无废城市建设条例.lean#L11) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L837) · [第 35 条 · 义务](行为规范004.lean#L171) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L1063) · [第 37 条 · 并列行为核对](条文补录2301.lean#L698) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L1077) · [第 39 条 · 支持事项](条文补录1502.lean#L208) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L1091) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L1105) · [第 42 条 · 结合特定情况办理](条文补录1801.lean#L857) · [第 43 条 · 层级履行核对](条文补录4701.lean#L253) · [第 44 条 · 并列行为核对](条文补录2301.lean#L712) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 46 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L31) · [第 47 条 · 义务](行为规范004.lean#L175) · [第 48 条 · 职责分工事项](条文补录801.lean#L1091) · [第 49 条 · 明示途径核对](条文补录2701.lean#L857) · [第 50 条 · 制度运行与推行核对](条文补录7201.lean#L731) · [第 51 条 · 鼓励事项](条文补录1502.lean#L222) · [第 52 条 · 层级履行核对](条文补录4701.lean#L268) · [第 53 条 · 转引依据与办理记录](条文补录13501.lean#L218) · [第 54 条 · 两类引用要求核对](条文补录5201.lean#L852) · [第 55 条 · 何时开始施行](条文补录14203.lean#L70) |
| [上海市无障碍环境建设条例](原文/上海市无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633) | 80 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L462) · [第 2 条 · 地域和事项](条文补录302.lean#L640) · [第 3 条 · 适应关系核对](条文补录2701.lean#L870) · [第 4 条 · 义务](行为规范004.lean#L182) · [第 5 条 · 直接负责事项](条文补录801.lean#L1106) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L883) · [第 8 条 · 征求职责核对](条文补录2801.lean#L819) · [第 9 条 · 鼓励事项](条文补录1502.lean#L236) · [第 10 条 · 政策表述与事项](条文补录1902.lean#L1119) · [第 11 条 · 政策表述与事项](条文补录1902.lean#L1133) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L832) · [第 13 条 · 职责分工事项](条文补录801.lean#L1121) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1190) · [第 15 条 · 制度建设动作核对](条文补录7201.lean#L746) · [16](上海市无障碍环境建设条例.lean#L11) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L1377) · [第 18 条 · 标准规范核对](条文补录1401.lean#L845) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L1390) · [第 20 条 · 义务](行为规范004.lean#L186) · [第 21 条 · 当时履责分支核对](条文补录3701.lean#L1216) · [第 22 条 · 法律法规转致](条文补录1001.lean#L1222) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 24 条 · 分句条件义务](条文补录602.lean#L560) · [第 25 条 · 阶段义务](条文补录501.lean#L1276) · [第 26 条 · 标准规范核对](条文补录1401.lean#L858) · [第 27 条 · 分句条件义务](条文补录602.lean#L573) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 29 条 · 政策表述与事项](条文补录1902.lean#L1147) · [第 30 条 · 分句条件义务](条文补录602.lean#L586) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L867) · [第 32 条 · 禁止行为](条文补录002.lean#L2161) · [第 33 条 · 条件义务](条文补录402.lean#L1315) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L1161) · [第 35 条 · 并列行为核对](条文补录2301.lean#L726) · [第 36 条 · 义务](行为规范004.lean#L190) · [第 37 条 · 阶段义务](条文补录501.lean#L1289) · [第 38 条 · 数量下限](条文补录101.lean#L1282) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L1175) · [第 40 条 · 标准规范核对](条文补录1401.lean#L871) · [第 41 条 · 鼓励事项](条文补录1502.lean#L250) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L1189) · [第 43 条 · 当时履责分支核对](条文补录3701.lean#L1230) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L1244) · [第 45 条 · 根据实际情况办理](条文补录1801.lean#L883) · [第 46 条 · 义务](行为规范004.lean#L194) · [第 47 条 · 并列义务](条文补录402.lean#L1328) · [第 48 条 · 义务](行为规范004.lean#L198) · [第 49 条 · 义务](行为规范004.lean#L202) · [第 50 条 · 标准规范核对](条文补录1401.lean#L884) · [第 51 条 · 鼓励事项](条文补录1502.lean#L264) · [第 52 条 · 义务](行为规范004.lean#L206) · [第 53 条 · 条件义务](条文补录402.lean#L1341) · [第 54 条 · 政策表述与事项](条文补录1902.lean#L1203) · [第 55 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L156) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L896) · [第 57 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1209) · [第 58 条 · 制度建立和完善分项核对](条文补录7201.lean#L761) · [第 59 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 60 条 · 鼓励事项](条文补录1502.lean#L278) · [第 61 条 · 制度建设动作核对](条文补录7201.lean#L776) · [第 62 条 · 明示途径核对](条文补录2701.lean#L909) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L1741) · [第 64 条 · 政策表述与事项](条文补录1902.lean#L1217) · [第 65 条 · 按项核对政策支持](条文补录9301.lean#L573) · [第 66 条 · 周期办理](条文补录1201.lean#L1755) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 68 条 · 周期办理](条文补录1201.lean#L1768) · [第 69 条 · 阶段义务](条文补录501.lean#L1302) · [第 70 条 · 地方治理明确措施的记录](条文补录21101.lean#L487) · [第 71 条 · 条件授权分支核对](条文补录3701.lean#L1258) · [第 72 条 · 另有规定援引核对](条文补录8001.lean#L536) · [第 73 条 · 限期指令核对](条文补录2601.lean#L152) · [第 74 条 · 罚款区间](数值规则.lean#L1243) · [第 75 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 76 条 · 限期指令核对](条文补录2601.lean#L166) · [第 77 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [78](上海市无障碍环境建设条例.lean#L21) · [第 79 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 80 条 · 何时开始施行](条文补录002.lean#L2177) |
| [上海市服务办好中国国际进口博览会条例](原文/上海市服务办好中国国际进口博览会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L1760) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 4 条 · 义务](行为规范004.lean#L213) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L883) · [第 7 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L44) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L222) · [第 9 条 · 主体许可行为](条文补录901.lean#L1624) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L922) · [第 11 条 · 义务](行为规范004.lean#L217) · [第 12 条 · 义务](行为规范004.lean#L221) · [第 13 条 · 鼓励事项](条文补录1502.lean#L292) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L1231) · [第 15 条 · 并列三项任务](条文补录1101.lean#L1599) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L882) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L280) · [第 19 条 · 阶段义务](条文补录501.lean#L1315) · [第 20 条 · 义务](行为规范004.lean#L225) · [第 21 条 · 并列三项任务](条文补录1101.lean#L1625) · [第 22 条 · 并列行为核对](条文补录2301.lean#L740) · [第 23 条 · 义务](行为规范004.lean#L229) · [第 24 条 · 义务](行为规范004.lean#L233) · [第 25 条 · 义务](行为规范004.lean#L237) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1638) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L1779) · [第 28 条 · 组织职责核对](条文补录2801.lean#L845) · [第 29 条 · 会同办理](条文补录1201.lean#L1781) · [30](上海市服务办好中国国际进口博览会条例.lean#L43) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L1798) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1651) · [第 33 条 · 地方治理明确措施的记录](条文补录21101.lean#L506) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L1245) · [35](上海市服务办好中国国际进口博览会条例.lean#L11) · [第 36 条 · 义务](行为规范004.lean#L241) · [第 37 条 · 义务](行为规范004.lean#L245) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L876) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L1817) · [第 40 条 · 何时开始施行](条文补录14203.lean#L84) |
| [上海市未成年人保护条例](原文/上海市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d) | 87 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L209) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1228) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L216) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 5 条 · 各级职责](条文补录701.lean#L963) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1403) · [第 7 条 · 义务](行为规范004.lean#L252) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L656) · [第 9 条 · 立即办理](条文补录1201.lean#L1794) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L897) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 13 条 · 分句条件义务](条文补录602.lean#L599) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L1259) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 16 条 · 未满周岁](条文补录101.lean#L1296) · [第 17 条 · 未满周岁](条文补录101.lean#L1311) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 19 条 · 条件许可行为](条文补录901.lean#L1637) · [第 20 条 · 义务](行为规范004.lean#L256) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 23 条 · 义务](行为规范004.lean#L260) · [第 24 条 · 义务](行为规范004.lean#L264) · [第 25 条 · 义务](行为规范004.lean#L268) · [第 26 条 · 义务](行为规范004.lean#L272) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L1416) · [第 29 条 · 条件下的两项义务](条文补录602.lean#L612) · [第 30 条 · 制定文件](条文补录1601.lean#L1429) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 32 条 · 义务](行为规范004.lean#L276) · [第 33 条 · 及时办理](条文补录1201.lean#L1807) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L1273) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L390) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L1287) · [第 37 条 · 村居委员会职责](条文补录701.lean#L976) · [第 38 条 · 办理程度核对](条文补录2501.lean#L598) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L1301) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L1315) · [第 41 条 · 未满周岁](条文补录101.lean#L1323) · [第 42 条 · 条件下的义务与禁止](条文补录602.lean#L625) · [第 43 条 · 立即办理](条文补录1201.lean#L1820) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 46 条 · 两项禁止](条文补录602.lean#L638) · [第 47 条 · 条件义务](条文补录402.lean#L1354) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L858) · [第 49 条 · 直接负责事项](条文补录801.lean#L1136) · [第 50 条 · 义务](行为规范004.lean#L280) · [第 51 条 · 义务](行为规范004.lean#L284) · [第 52 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 54 条 · 普遍禁止](条文补录701.lean#L989) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 56 条 · 会同职责核对](条文补录2801.lean#L871) · [57](上海市未成年人保护条例.lean#L11) · [第 58 条 · 义务](行为规范004.lean#L288) · [第 59 条 · 制度建立和完善分项核对](条文补录7201.lean#L791) · [第 60 条 · 义务](行为规范004.lean#L292) · [第 61 条 · 并列三项任务](条文补录1101.lean#L1690) · [第 62 条 · 义务](行为规范004.lean#L296) · [第 63 条 · 乡镇和街道职责](条文补录701.lean#L1002) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 65 条 · 义务](行为规范004.lean#L300) · [第 66 条 · 乡镇和街道职责](条文补录701.lean#L1015) · [第 67 条 · 及时办理](条文补录1202.lean#L13) · [第 68 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 69 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [第 70 条 · 条件权利行使](条文补录901.lean#L1650) · [第 71 条 · 分句条件义务](条文补录602.lean#L651) · [第 72 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L147) · [第 73 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 74 条 · 政策表述与事项](条文补录1902.lean#L1329) · [第 75 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 76 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 77 条 · 数量上限](条文补录101.lean#L1335) · [第 78 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 79 条 · 适用语境与选择办理](条文补录13801.lean#L572) · [第 80 条 · 前件合读与选择办理](条文补录15302.lean#L11) · [第 81 条 · 条件履责分支核对](条文补录3701.lean#L1272) · [第 82 条 · 会同办理](条文补录1202.lean#L26) · [第 83 条 · 条件义务](条文补录402.lean#L1367) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 85 条 · 分句条件义务](条文补录602.lean#L664) · [第 86 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 87 条 · 何时开始施行](条文补录14203.lean#L98) |
| [上海市机关运行保障条例](原文/上海市机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 5 条 · 标准规范核对](条文补录1401.lean#L897) · [6](上海市机关运行保障条例.lean#L11) · [第 7 条 · 义务](行为规范004.lean#L307) · [第 8 条 · 义务](行为规范004.lean#L311) · [第 9 条 · 义务](行为规范004.lean#L315) · [第 10 条 · 义务](行为规范004.lean#L319) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L1442) · [第 12 条 · 办理管理主体](条文补录2201.lean#L857) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L551) · [第 14 条 · 并列四项任务](条文补录1101.lean#L1716) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L590) · [第 16 条 · 义务](行为规范004.lean#L323) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L922) · [第 18 条 · 制度建立和完善分项核对](条文补录7201.lean#L806) · [第 19 条 · 会同办理](条文补录1202.lean#L39) · [第 20 条 · 义务](行为规范004.lean#L327) · [第 21 条 · 义务](行为规范004.lean#L331) · [第 22 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L72) · [第 23 条 · 义务](行为规范004.lean#L335) · [第 24 条 · 义务](行为规范004.lean#L339) · [第 25 条 · 期限余量](数值规则.lean#L1256) · [第 26 条 · 义务](行为规范004.lean#L343) · [第 27 条 · 义务](行为规范004.lean#L347) · [第 28 条 · 义务](行为规范004.lean#L351) · [第 29 条 · 义务](行为规范004.lean#L355) · [第 30 条 · 义务](行为规范004.lean#L359) · [第 31 条 · 加强工作](条文补录1701.lean#L636) · [第 32 条 · 会同办理](条文补录1202.lean#L52) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L821) · [第 34 条 · 可选行为记录](条文补录9901.lean#L753) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L1836) · [第 36 条 · 分句条件义务](条文补录602.lean#L677) · [第 37 条 · 义务](行为规范004.lean#L363) · [第 38 条 · 义务](行为规范004.lean#L367) · [第 39 条 · 义务](行为规范004.lean#L371) · [第 40 条 · 义务](行为规范004.lean#L375) · [第 41 条 · 义务](行为规范004.lean#L379) · [第 42 条 · 职责分工事项](条文补录801.lean#L1151) · [第 43 条 · 组织及个人监督权核对](条文补录4001.lean#L71) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 45 条 · 何时开始施行](条文补录002.lean#L2190) |
| [上海市标准化条例](原文/上海市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1455) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L724) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1247) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L1343) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L913) · [第 8 条 · 前件合读与禁止行为](条文补录15302.lean#L29) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L1244) · [第 10 条 · 义务](行为规范004.lean#L397) · [第 11 条 · 义务](行为规范004.lean#L401) · [第 12 条 · 数量上限](条文补录101.lean#L1389) · [第 13 条 · 分句条件义务](条文补录602.lean#L690) · [第 14 条 · 条件许可行为](条文补录901.lean#L1663) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L1300) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 17 条 · 义务](行为规范004.lean#L405) · [第 18 条 · 鼓励事项](条文补录1502.lean#L306) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 20 条 · 明示途径核对](条文补录2701.lean#L935) · [第 21 条 · 许可条件与方式](条文补录2101.lean#L896) · [第 22 条 · 政策表述与事项](条文补录1902.lean#L1357) · [第 23 条 · 义务](行为规范004.lean#L409) · [第 24 条 · 加强工作](条文补录1701.lean#L649) · [25](上海市标准化条例.lean#L11) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1095) · [第 27 条 · 会同办理](条文补录1202.lean#L78) · [第 28 条 · 义务](行为规范004.lean#L413) · [第 29 条 · 义务](行为规范004.lean#L417) · [第 30 条 · 义务](行为规范004.lean#L421) · [第 31 条 · 义务](行为规范004.lean#L425) · [第 32 条 · 授权范围和办理记录](条文补录10901.lean#L522) · [第 33 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L352) · [第 34 条 · 主体许可行为](条文补录901.lean#L1676) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L218) · [第 36 条 · 并列义务](条文补录402.lean#L1406) · [第 37 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 38 条 · 义务](行为规范004.lean#L429) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L202) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 41 条 · 条件许可行为](条文补录901.lean#L1689) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 43 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 44 条 · 何时开始施行](条文补录14203.lean#L140) |
| [上海市检验检测条例](原文/上海市检验检测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 并列原则核对](条文补录1401.lean#L923) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1468) · [第 6 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 7 条 · 义务](行为规范004.lean#L447) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1266) · [第 9 条 · 义务](行为规范004.lean#L451) · [第 10 条 · 义务](行为规范004.lean#L455) · [第 11 条 · 义务](行为规范004.lean#L459) · [第 12 条 · 义务](行为规范004.lean#L463) · [第 13 条 · 立即办理](条文补录1202.lean#L104) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L1441) · [第 15 条 · 条件义务](条文补录402.lean#L1445) · [第 16 条 · 义务](行为规范004.lean#L467) · [第 17 条 · 特定人义务与承担记录](条文补录21401.lean#L43) · [第 18 条 · 分项禁止](条文补录302.lean#L762) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 22 条 · 条件义务](条文补录402.lean#L1458) · [第 23 条 · 义务](行为规范004.lean#L471) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 25 条 · 义务](行为规范004.lean#L475) · [第 26 条 · 义务](行为规范004.lean#L479) · [27](上海市检验检测条例.lean#L11) · [第 28 条 · 依法许可事项核对](条文补录5501.lean#L124) · [第 29 条 · 会同办理](条文补录1202.lean#L117) · [第 30 条 · 义务](行为规范004.lean#L483) · [第 31 条 · 义务](行为规范004.lean#L487) · [第 32 条 · 逐项职权核对](条文补录4301.lean#L252) · [第 33 条 · 义务](行为规范004.lean#L491) · [第 34 条 · 报告报送要求](条文补录2401.lean#L336) · [第 35 条 · 义务](行为规范004.lean#L495) · [第 36 条 · 条件义务](条文补录402.lean#L1471) · [第 37 条 · 工作日数余量](条文补录002.lean#L2289) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L240) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 40 条 · 限期指令核对](条文补录2601.lean#L180) · [第 41 条 · 限期指令核对](条文补录2601.lean#L194) · [第 42 条 · 罚款区间](条文补录002.lean#L2303) · [第 43 条 · 罚款区间](条文补录002.lean#L2316) · [第 44 条 · 罚款区间](条文补录002.lean#L2330) · [第 45 条 · 罚款区间](数值规则.lean#L1312) · [第 46 条 · 任一情形](条文补录002.lean#L2344) · [第 47 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L135) · [第 48 条 · 何时开始施行](条文补录14401.lean#L84) |
| [上海市殡葬管理条例](原文/上海市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [3](上海市殡葬管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L1181) · [第 5 条 · 义务](行为规范004.lean#L502) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 7 条 · 义务](行为规范004.lean#L506) · [第 8 条 · 并列行为核对](条文补录2301.lean#L782) · [第 9 条 · 依指定依据办理](条文补录1202.lean#L130) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L181) · [第 11 条 · 条件禁止](条文补录402.lean#L1484) · [第 12 条 · 条件与行为同案核对](条文补录8201.lean#L116) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L686) · [第 14 条 · 义务](行为规范004.lean#L510) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L836) · [第 16 条 · 会同办理](条文补录1202.lean#L143) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [第 18 条 · 条件义务](条文补录402.lean#L1497) · [第 19 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L29) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 22 条 · 普遍禁止](条文补录701.lean#L1067) · [第 23 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 24 条 · 期限余量](数值规则.lean#L1325) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1084) · [第 26 条 · 规定要求核对](条文补录1401.lean#L936) · [第 27 条 · 禁止事项明示除外核对](条文补录8601.lean#L245) · [第 28 条 · 阶段义务](条文补录501.lean#L1328) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 32 条 · 罚款区间](条文补录002.lean#L2361) · [33](上海市殡葬管理条例.lean#L23) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 36 条 · 何时开始施行](条文补录14203.lean#L154) |
| [上海市母婴保健条例](原文/上海市母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 地域和事项](条文补录302.lean#L781) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1114) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1481) · [第 5 条 · 直接负责事项](条文补录801.lean#L1196) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L851) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L1455) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L252) · [第 9 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 10 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L544) · [第 12 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L589) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1133) · [第 15 条 · 义务](行为规范004.lean#L517) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 17 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 18 条 · 条件权利行使](条文补录901.lean#L1702) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 21 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L198) · [第 22 条 · 义务](行为规范004.lean#L521) · [第 23 条 · 前件和对应事项之事后办理](条文补录19501.lean#L350) · [第 24 条 · 阶段义务](条文补录501.lean#L1341) · [第 25 条 · 义务](行为规范004.lean#L525) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L948) · [第 27 条 · 及时办理](条文补录1202.lean#L156) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 29 条 · 及时办理](条文补录1202.lean#L169) · [第 30 条 · 条件义务](条文补录402.lean#L1510) · [第 31 条 · 义务](行为规范004.lean#L529) · [第 32 条 · 义务](行为规范004.lean#L533) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L181) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1285) · [第 35 条 · 禁止行为与对象同案核对](条文补录14823.lean#L76) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L961) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L931) · [第 38 条 · 义务](行为规范004.lean#L537) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L174) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [43](上海市母婴保健条例.lean#L11) · [第 44 条 · 组织构成及任职来源](条文补录23101.lean#L8) · [第 45 条 · 日数余量](条文补录002.lean#L2380) · [第 46 条 · 阶段义务](条文补录501.lean#L1354) · [第 47 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 48 条 · 罚款区间](数值规则.lean#L1340) · [第 49 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L263) · [第 50 条 · 条件与规范方向核对](条文补录7001.lean#L401) · [第 51 条 · 义务](行为规范004.lean#L541) · [第 52 条 · 何时开始施行](条文补录14203.lean#L168) |
| [上海市民兵预备役工作条例](原文/上海市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7) | 36 | [1](上海市民兵预备役工作条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1494) · [第 4 条 · 同级机关与参照层级的匹配](条文补录32008.lean#L9) · [第 5 条 · 列举的两种以上主体身份](条文补录32001.lean#L8) · [6](上海市民兵预备役工作条例.lean#L29) · [第 7 条 · 所引规范类别与依据范围](条文补录32003.lean#L24) · [8](上海市民兵预备役工作条例.lean#L176) · [第 9 条 · 列举的两种以上主体身份](条文补录32001.lean#L23) · [10](上海市民兵预备役工作条例.lean#L186) · [11](上海市民兵预备役工作条例.lean#L42) · [12](上海市民兵预备役工作条例.lean#L56) · [第 13 条 · 列举的两种以上主体身份](条文补录32001.lean#L38) · [14](上海市民兵预备役工作条例.lean#L70) · [第 15 条 · 制度或文件的指定形成与实施阶段](条文补录32011.lean#L9) · [第 16 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 17 条 · 地方分句所列主体与事项类别](条文补录32009.lean#L8) · [第 18 条 · 条款指定单位与人员的关系](条文补录32901.lean#L35) · [第 19 条 · 所引规范类别与依据范围](条文补录32003.lean#L39) · [第 20 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L9) · [第 21 条 · 本地与国家依据的并列检查](条文补录32602.lean#L8) · [第 22 条 · 按并列称谓核对人员和机关范围](条文补录32010.lean#L8) · [第 23 条 · 保管主体与标准的转引](条文补录48103.lean#L8) · [24](上海市民兵预备役工作条例.lean#L84) · [25](上海市民兵预备役工作条例.lean#L98) · [26](上海市民兵预备役工作条例.lean#L112) · [27](上海市民兵预备役工作条例.lean#L125) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L912) · [第 29 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L26) · [第 30 条 · 罚款区间](条文补录002.lean#L2394) · [第 31 条 · 罚款区间](数值规则.lean#L1355) · [第 32 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L43) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1339) · [34](上海市民兵预备役工作条例.lean#L140) · [35](上海市民兵预备役工作条例.lean#L153) · [第 36 条 · 何时开始施行](条文补录14203.lean#L182) |
| [上海市民营经济促进条例](原文/上海市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e) | 88 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L227) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1152) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L741) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1171) · [第 6 条 · 义务](行为规范004.lean#L619) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1893) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1912) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L236) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1931) · [第 11 条 · 依法许可事项核对](条文补录5501.lean#L138) · [第 12 条 · 社会公开](条文补录1202.lean#L221) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [14](上海市民营经济促进条例.lean#L11) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1950) · [第 16 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L370) · [第 17 条 · 政策表述与事项](条文补录1902.lean#L1469) · [第 18 条 · 结合情形核对](条文补录2701.lean#L961) · [第 19 条 · 支持事项](条文补录1502.lean#L348) · [第 20 条 · 鼓励事项](条文补录1502.lean#L362) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L251) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L102) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [第 24 条 · 条件禁止](条文补录402.lean#L1562) · [第 25 条 · 并列六项任务](条文补录1101.lean#L1807) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L1969) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L1483) · [第 28 条 · 政策表述与事项](条文补录1902.lean#L1497) · [第 29 条 · 义务](行为规范004.lean#L623) · [第 30 条 · 可选行为记录](条文补录9901.lean#L772) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L1511) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L1525) · [第 33 条 · 鼓励与支持事项](条文补录1502.lean#L376) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L866) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L1988) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L1539) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L1553) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1304) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L1567) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L1581) · [41](上海市民营经济促进条例.lean#L37) · [第 42 条 · 指定主体共同办理的核对](条文补录13901.lean#L758) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L2007) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L881) · [45](上海市民营经济促进条例.lean#L47) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L716) · [第 47 条 · 义务](行为规范004.lean#L627) · [第 48 条 · 义务](行为规范004.lean#L631) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L1595) · [第 50 条 · 义务](行为规范004.lean#L635) · [51](上海市民营经济促进条例.lean#L57) · [第 52 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 53 条 · 单类引用要求核对](条文补录5201.lean#L927) · [第 54 条 · 鼓励事项](条文补录1502.lean#L390) · [第 55 条 · 义务](行为规范004.lean#L639) · [第 56 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L78) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L2026) · [第 58 条 · 行动与明示依据核对](条文补录2501.lean#L637) · [第 59 条 · 列明手段与对应事项核对](条文补录9001.lean#L266) · [第 60 条 · 政策表述与事项](条文补录1902.lean#L1609) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1820) · [第 62 条 · 义务](行为规范004.lean#L643) · [第 63 条 · 健全或完善事项](条文补录1601.lean#L1507) · [第 64 条 · 制度建设动作核对](条文补录7201.lean#L896) · [第 65 条 · 条件许可行为](条文补录901.lean#L1715) · [第 66 条 · 事项发生阶段核对](条文补录7001.lean#L416) · [第 67 条 · 制度建设动作核对](条文补录7201.lean#L911) · [第 68 条 · 转引依据与办理记录](条文补录13501.lean#L234) · [第 69 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [第 70 条 · 普遍禁止](条文补录701.lean#L1080) · [第 71 条 · 禁止](行为规范004.lean#L647) · [第 72 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 73 条 · 分句条件义务](条文补录602.lean#L833) · [第 74 条 · 分句条件义务](条文补录602.lean#L846) · [第 75 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L388) · [第 76 条 · 可选程序对象核对](条文补录2901.lean#L180) · [第 77 条 · 条件义务](条文补录402.lean#L1575) · [第 78 条 · 另有规定例外核对](条文补录8001.lean#L581) · [第 79 条 · 可选办理方式](条文补录3101.lean#L1258) · [第 80 条 · 分句条件义务](条文补录602.lean#L859) · [第 81 条 · 义务与禁止](条文补录602.lean#L872) · [第 82 条 · 列举情形择一核对](条文补录4201.lean#L319) · [第 83 条 · 损害赔偿的分支记录](条文补录19101.lean#L28) · [第 84 条 · 追责前提及认定核对](条文补录13701.lean#L461) · [第 85 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 86 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 87 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 88 条 · 何时开始施行](条文补录14203.lean#L210) |
| [上海市民防条例](原文/上海市民防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551) | 48 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [2](上海市民防条例.lean#L11) · [第 3 条 · 地域和事项](条文补录302.lean#L797) · [4](上海市民防条例.lean#L25) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录15004.lean#L11) · [第 6 条 · 义务](行为规范004.lean#L654) · [第 7 条 · 义务](行为规范004.lean#L658) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L650) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L606) · [第 10 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L192) · [第 12 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L210) · [第 14 条 · 义务](行为规范004.lean#L662) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L228) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L923) · [17](上海市民防条例.lean#L137) · [第 18 条 · 条件义务](条文补录402.lean#L1588) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L1272) · [第 20 条 · 义务](行为规范004.lean#L666) · [第 21 条 · 制定编制主体](条文补录2201.lean#L870) · [第 22 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 24 条 · 阶段义务](条文补录501.lean#L1393) · [第 25 条 · 条件义务](条文补录402.lean#L1601) · [26](上海市民防条例.lean#L48) · [第 27 条 · 并列时效核对](条文补录2301.lean#L796) · [第 28 条 · 义务](行为规范004.lean#L670) · [第 29 条 · 组织实施主体](条文补录2201.lean#L883) · [第 30 条 · 义务](行为规范004.lean#L674) · [第 31 条 · 制定编制主体](条文补录2201.lean#L896) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L246) · [33](上海市民防条例.lean#L63) · [第 34 条 · 明列依据与办理记录核对](条文补录15001.lean#L11) · [35](上海市民防条例.lean#L86) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L663) · [37](上海市民防条例.lean#L113) · [第 38 条 · 分句条件义务](条文补录602.lean#L885) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L676) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L942) · [第 41 条 · 期限余量](数值规则.lean#L1382) · [第 42 条 · 分句条件义务](条文补录602.lean#L898) · [第 43 条 · 罚款区间](条文补录002.lean#L2500) · [第 44 条 · 任一情形](条文补录002.lean#L2517) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 46 条 · 条件授权分支核对](条文补录3701.lean#L1356) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 48 条 · 何时开始施行](条文补录14203.lean#L224) |
| [上海市气象条例](原文/上海市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L498) · [第 2 条 · 地域和事项](条文补录302.lean#L813) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1323) · [第 4 条 · 加强工作](条文补录1701.lean#L675) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L974) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L926) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L2045) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L1623) · [第 9 条 · 并列两项任务](条文补录1102.lean#L13) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L250) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L775) · [第 13 条 · 阶段义务](条文补录501.lean#L1406) · [第 14 条 · 条件义务](条文补录402.lean#L1614) · [第 15 条 · 依指定依据办理](条文补录1202.lean#L234) · [第 16 条 · 条件义务](条文补录402.lean#L1627) · [第 17 条 · 条件下的两项义务](条文补录602.lean#L911) · [第 18 条 · 条件义务](条文补录402.lean#L1640) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L247) · [第 20 条 · 推动职责核对](条文补录2801.lean#L910) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L987) · [第 22 条 · 周期办理](条文补录1202.lean#L260) · [第 23 条 · 义务](行为规范004.lean#L681) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 25 条 · 义务](行为规范004.lean#L685) · [第 26 条 · 并列义务](条文补录402.lean#L1653) · [第 27 条 · 职责分工事项](条文补录801.lean#L1211) · [第 28 条 · 条件义务](条文补录402.lean#L1666) · [第 29 条 · 周期办理](条文补录1202.lean#L273) · [第 30 条 · 组织活动](条文补录1701.lean#L688) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L2064) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L266) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L731) · [第 34 条 · 规定要求核对](条文补录1401.lean#L962) · [第 35 条 · 明确事项核对](条文补录3001.lean#L220) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L596) · [第 37 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L215) · [第 38 条 · 罚款区间](数值规则.lean#L1396) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1417) · [40](上海市气象条例.lean#L11) · [第 41 条 · 何时开始施行](条文补录14203.lean#L238) |
| [上海市水上搜寻救助条例](原文/上海市水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L431) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 加强工作](条文补录1701.lean#L701) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L746) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L792) · [第 7 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L95) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L1637) · [第 9 条 · 加强工作](条文补录1701.lean#L714) · [第 10 条 · 义务](行为规范004.lean#L692) · [第 11 条 · 义务](行为规范004.lean#L696) · [第 12 条 · 义务](行为规范004.lean#L700) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L1000) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 15 条 · 义务](行为规范004.lean#L704) · [第 16 条 · 鼓励事项](条文补录1502.lean#L404) · [第 17 条 · 鼓励事项](条文补录1502.lean#L418) · [18](上海市水上搜寻救助条例.lean#L11) · [第 19 条 · 义务](行为规范004.lean#L708) · [第 20 条 · 鼓励事项](条文补录1502.lean#L432) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L1651) · [第 22 条 · 义务](行为规范004.lean#L712) · [第 23 条 · 并列义务](条文补录402.lean#L1679) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L1412) · [第 25 条 · 阶段义务](条文补录501.lean#L1419) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 27 条 · 立即办理](条文补录1202.lean#L286) · [第 28 条 · 分句条件义务](条文补录602.lean#L924) · [第 29 条 · 分句条件义务](条文补录602.lean#L937) · [第 30 条 · 条件许可行为](条文补录901.lean#L1728) · [第 31 条 · 批准或同意等前提](条文补录501.lean#L1432) · [第 32 条 · 普遍禁止](条文补录701.lean#L1093) · [第 33 条 · 并列行为核对](条文补录2301.lean#L810) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L941) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L956) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L2083) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 38 条 · 另有规定援引核对](条文补录8001.lean#L611) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 40 条 · 何时开始施行](条文补录14203.lean#L252) |
| [上海市水产养殖保护规定](原文/上海市水产养殖保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L445) · [第 3 条 · 直接负责事项](条文补录801.lean#L1226) · [第 4 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L185) · [第 5 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L335) · [第 7 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 10 条 · 适用语境与禁止行为](条文补录13801.lean#L623) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L949) · [12](上海市水产养殖保护规定.lean#L11) · [第 13 条 · 必经手续要求](条文补录3501.lean#L41) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 15 条 · 必经手续要求](条文补录3501.lean#L55) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 18 条 · 禁止](行为规范004.lean#L719) · [第 19 条 · 所据情况和办理记录](条文补录10901.lean#L539) · [20](上海市水产养殖保护规定.lean#L31) · [第 21 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L267) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 24 条 · 前件和对应事项之同时办理](条文补录19501.lean#L386) · [第 25 条 · 处分对象及认定核对](条文补录13701.lean#L479) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L497) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L249) · [第 28 条 · 何时开始施行](条文补录27401.lean#L45) |
| [上海市法律援助若干规定](原文/上海市法律援助若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域和事项](条文补录302.lean#L848) · [第 3 条 · 职责分工事项](条文补录801.lean#L1256) · [第 4 条 · 并列三项任务](条文补录1102.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1520) · [第 6 条 · 鼓励与支持事项](条文补录1502.lean#L446) · [7](上海市法律援助若干规定.lean#L48) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 9 条 · 主体许可行为](条文补录901.lean#L1767) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 11 条 · 列举情形之一](条文补录302.lean#L864) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L318) · [13](上海市法律援助若干规定.lean#L11) · [第 14 条 · 完整前件与应办分支](条文补录13201.lean#L164) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1002) · [第 16 条 · 义务](行为规范004.lean#L827) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L2102) · [第 19 条 · 可选办理方式](条文补录3101.lean#L1286) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L1468) · [第 21 条 · 鼓励与支持事项](条文补录1502.lean#L460) · [第 22 条 · 义务](行为规范004.lean#L831) · [第 23 条 · 义务](行为规范004.lean#L835) · [第 24 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L156) · [第 25 条 · 何时开始施行](条文补录14203.lean#L308) |
| [上海市消防条例](原文/上海市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 地域和事项](条文补录302.lean#L923) · [第 3 条 · 直接负责事项](条文补录801.lean#L1286) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 5 条 · 列举的两种以上主体身份](条文补录31801.lean#L68) · [第 6 条 · 义务](行为规范004.lean#L872) · [第 7 条 · 鼓励事项](条文补录1502.lean#L516) · [第 8 条 · 地方活动日的日期和历法](条文补录31101.lean#L22) · [第 9 条 · 义务](行为规范004.lean#L876) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L708) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L691) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 14 条 · 分项义务](条文补录302.lean#L939) · [第 15 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L590) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 17 条 · 工作日数余量](条文补录003.lean#L205) · [第 18 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L232) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 20 条 · 义务](行为规范004.lean#L880) · [第 21 条 · 条件义务](条文补录403.lean#L67) · [第 22 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L79) · [第 23 条 · 条件义务](条文补录403.lean#L80) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L1013) · [第 25 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 26 条 · 条件义务](条文补录403.lean#L93) · [第 27 条 · 分句条件义务](条文补录602.lean#L1132) · [第 28 条 · 义务](行为规范004.lean#L884) · [第 29 条 · 分句条件义务](条文补录602.lean#L1145) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L1026) · [第 31 条 · 分句条件义务](条文补录602.lean#L1158) · [第 32 条 · 阶段义务](条文补录501.lean#L1523) · [第 33 条 · 分句条件义务](条文补录602.lean#L1171) · [第 34 条 · 分句条件义务](条文补录602.lean#L1184) · [第 35 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [36](上海市消防条例.lean#L11) · [第 37 条 · 条件义务](条文补录403.lean#L106) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 39 条 · 规定要求核对](条文补录1401.lean#L1014) · [第 40 条 · 加强工作](条文补录1701.lean#L753) · [41](上海市消防条例.lean#L21) · [第 42 条 · 条件义务](条文补录403.lean#L119) · [第 43 条 · 分项禁止](条文补录302.lean#L962) · [第 44 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 45 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 46 条 · 义务](行为规范004.lean#L888) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 48 条 · 条件义务](条文补录403.lean#L132) · [第 49 条 · 批准或同意等前提](条文补录501.lean#L1536) · [第 50 条 · 乡镇和街道职责](条文补录701.lean#L1145) · [第 51 条 · 条款指定单位与人员的关系](条文补录32901.lean#L48) · [第 52 条 · 批准或同意等前提](条文补录501.lean#L1549) · [第 53 条 · 单类引用要求核对](条文补录5201.lean#L1032) · [第 54 条 · 两类引用要求核对](条文补录5201.lean#L1047) · [第 55 条 · 并列行为核对](条文补录2301.lean#L908) · [第 56 条 · 两项义务分句核对](条文补录4901.lean#L250) · [第 57 条 · 并列行为核对](条文补录2301.lean#L922) · [第 58 条 · 条件禁止](条文补录403.lean#L145) · [第 59 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 60 条 · 普遍义务](条文补录701.lean#L1158) · [第 61 条 · 同案履行及禁止核对](条文补录6001.lean#L325) · [第 62 条 · 行动优先性核对](条文补录2501.lean#L689) · [第 63 条 · 行使条件与完整事项](条文补录2101.lean#L935) · [第 64 条 · 主体权利行使](条文补录902.lean#L12) · [第 65 条 · 主体许可行为](条文补录902.lean#L25) · [第 66 条 · 办理管理主体](条文补录2201.lean#L961) · [第 67 条 · 有外部责任规定时转引](条文补录10501.lean#L278) · [第 68 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 69 条 · 罚款区间](条文补录003.lean#L224) · [第 70 条 · 罚款区间](条文补录003.lean#L237) · [第 71 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 72 条 · 罚款区间](条文补录003.lean#L253) · [第 73 条 · 罚款区间](条文补录003.lean#L267) · [第 74 条 · 期限余量](数值规则.lean#L1488) · [第 75 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 76 条 · 任一情形](条文补录003.lean#L280) · [第 77 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 78 条 · 何时开始施行](条文补录14401.lean#L98) |
| [上海市清真食品管理条例](原文/上海市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05) | 30 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L534) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 3 条 · 地域和事项](条文补录302.lean#L983) · [第 4 条 · 直接负责事项](条文补录801.lean#L1301) · [第 5 条 · 义务](行为规范004.lean#L895) · [第 6 条 · 加强工作](条文补录1701.lean#L766) · [第 7 条 · 层级履行核对](条文补录4701.lean#L298) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L156) · [第 9 条 · 条件禁止](条文补录403.lean#L158) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 11 条 · 全部条件](条文补录003.lean#L301) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L1496) · [第 13 条 · 期限余量](数值规则.lean#L1503) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 15 条 · 条件义务](条文补录403.lean#L171) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L370) · [18](上海市清真食品管理条例.lean#L11) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1164) · [第 20 条 · 主体权利行使](条文补录902.lean#L38) · [第 21 条 · 条件义务](条文补录403.lean#L184) · [第 22 条 · 符合要求核对](条文补录3801.lean#L250) · [第 23 条 · 可选办理方式](条文补录3101.lean#L1314) · [第 24 条 · 完整前件与排除分支](条文补录13201.lean#L198) · [第 25 条 · 办理场合与履行记录](条文补录10701.lean#L967) · [第 26 条 · 罚款区间](条文补录003.lean#L318) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L1510) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 29 条 · 可选行为逐份记录核对](条文补录9101.lean#L606) · [第 30 条 · 何时开始施行](条文补录14203.lean#L336) |
| [上海市漕河泾新兴技术开发区条例](原文/上海市漕河泾新兴技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L582) · [第 3 条 · 职责清单中适用项目的记录](条文补录12801.lean#L114) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L371) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L205) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L406) · [8](上海市漕河泾新兴技术开发区条例.lean#L38) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1247) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L1328) · [第 11 条 · 政策表述与事项](条文补录1902.lean#L1693) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [13](上海市漕河泾新兴技术开发区条例.lean#L11) · [第 14 条 · 明文义务的履行记录](条文补录19201.lean#L113) · [第 15 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L112) · [第 16 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L33) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L556) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L2159) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1266) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L809) · [第 21 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L249) · [第 22 条 · 何时开始施行](条文补录14203.lean#L350) |
| [上海市烟花爆竹安全管理条例](原文/上海市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8) | 33 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域和事项](条文补录302.lean#L999) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L826) · [第 4 条 · 直接负责事项](条文补录801.lean#L1316) · [第 5 条 · 条件下的两项禁止](条文补录602.lean#L1197) · [第 6 条 · 义务](行为规范004.lean#L902) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1171) · [8](上海市烟花爆竹安全管理条例.lean#L11) · [第 9 条 · 条件义务](条文补录403.lean#L197) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1285) · [11](上海市烟花爆竹安全管理条例.lean#L21) · [第 12 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L218) · [第 13 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L124) · [第 14 条 · 明示工作方针与并列要求](条文补录25101.lean#L46) · [第 15 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [16](上海市烟花爆竹安全管理条例.lean#L31) · [第 17 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L177) · [第 18 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 19 条 · 条件下的义务与禁止](条文补录602.lean#L1210) · [20](上海市烟花爆竹安全管理条例.lean#L42) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L453) · [第 22 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L283) · [第 23 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L96) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 25 条 · 罚款区间](条文补录003.lean#L335) · [第 26 条 · 罚款区间](条文补录003.lean#L349) · [第 27 条 · 罚款区间](数值规则.lean#L1517) · [第 28 条 · 罚款区间](条文补录003.lean#L362) · [29](上海市烟花爆竹安全管理条例.lean#L62) · [第 30 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 31 条 · 主体许可行为](条文补录902.lean#L51) · [第 32 条 · 明示办理机关与程序步骤](条文补录29201.lean#L80) · [第 33 条 · 何时开始施行](条文补录14401.lean#L112) |
| [上海市爱国卫生与健康促进条例](原文/上海市爱国卫生与健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L245) · [第 2 条 · 地域和事项](条文补录302.lean#L1037) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1380) · [第 4 条 · 加强工作](条文补录1701.lean#L792) · [第 5 条 · 直接负责事项](条文补录801.lean#L1346) · [第 6 条 · 并列三项任务](条文补录1102.lean#L65) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 8 条 · 并列两项任务](条文补录1102.lean#L78) · [第 9 条 · 前件和对应事项之期间办理](条文补录19501.lean#L422) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1304) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L282) · [第 12 条 · 义务](行为规范004.lean#L944) · [第 13 条 · 义务](行为规范004.lean#L948) · [第 14 条 · 义务](行为规范004.lean#L952) · [第 15 条 · 义务](行为规范004.lean#L956) · [第 16 条 · 义务](行为规范004.lean#L960) · [第 17 条 · 义务](行为规范004.lean#L964) · [第 18 条 · 村居委员会职责](条文补录701.lean#L1210) · [第 19 条 · 并列三项任务](条文补录1102.lean#L91) · [第 20 条 · 义务](行为规范004.lean#L968) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L470) · [第 22 条 · 日数余量](条文补录003.lean#L488) · [第 23 条 · 义务](行为规范004.lean#L972) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L1735) · [第 25 条 · 鼓励事项](条文补录1502.lean#L544) · [第 26 条 · 鼓励事项](条文补录1502.lean#L558) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L702) · [第 28 条 · 义务](行为规范004.lean#L976) · [第 29 条 · 义务](行为规范004.lean#L980) · [第 30 条 · 加强工作](条文补录1701.lean#L805) · [第 31 条 · 并列行为核对](条文补录2301.lean#L950) · [第 32 条 · 并列四项任务](条文补录1102.lean#L104) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L2178) · [第 34 条 · 义务](行为规范004.lean#L984) · [第 35 条 · 鼓励事项](条文补录1502.lean#L572) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1323) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L2197) · [第 38 条 · 义务](行为规范004.lean#L988) · [第 39 条 · 并列四项任务](条文补录1102.lean#L117) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L1223) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L1039) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L1327) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L1572) · [第 44 条 · 义务](行为规范004.lean#L992) · [第 45 条 · 并列两项任务](条文补录1102.lean#L130) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L671) · [第 47 条 · 罚款区间](数值规则.lean#L1543) · [第 48 条 · 罚款区间](条文补录003.lean#L503) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1560) · [50](上海市爱国卫生与健康促进条例.lean#L11) · [第 51 条 · 何时开始施行](条文补录003.lean#L517) |
| [上海市献血条例](原文/上海市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc) | 41 | [1](上海市献血条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 单项政策用词核对](条文补录6401.lean#L200) · [第 4 条 · 义务](行为规范004.lean#L1022) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 6 条 · 首项核对列明范围](条文补录17501.lean#L285) · [第 7 条 · 首项核对列明范围](条文补录17501.lean#L306) · [8](上海市献血条例.lean#L29) · [第 9 条 · 职责分工事项](条文补录801.lean#L1376) · [10](上海市献血条例.lean#L42) · [11](上海市献血条例.lean#L55) · [第 12 条 · 义务](行为规范004.lean#L1026) · [第 13 条 · 完整引文语境下的选择办理](条文补录17801.lean#L353) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L1749) · [第 15 条 · 阶段义务](条文补录501.lean#L1562) · [第 16 条 · 数量下限](条文补录101.lean#L1481) · [第 17 条 · 义务](行为规范004.lean#L1030) · [第 18 条 · 义务](行为规范004.lean#L1034) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1066) · [20](上海市献血条例.lean#L69) · [21](上海市献血条例.lean#L83) · [22](上海市献血条例.lean#L98) · [23](上海市献血条例.lean#L114) · [24](上海市献血条例.lean#L127) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L971) · [26](上海市献血条例.lean#L140) · [第 27 条 · 义务](行为规范004.lean#L1038) · [第 28 条 · 义务](行为规范004.lean#L1042) · [第 29 条 · 标准规范核对](条文补录1401.lean#L1066) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [第 31 条 · 罚款区间](条文补录003.lean#L571) · [第 32 条 · 罚款区间](条文补录003.lean#L585) · [第 33 条 · 罚款区间](数值规则.lean#L1569) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 36 条 · 阶段义务](条文补录501.lean#L1575) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L1524) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 39 条 · 前件合读与选择办理](条文补录15302.lean#L461) · [40](上海市献血条例.lean#L166) · [第 41 条 · 何时开始施行](条文补录14203.lean#L378) |
| [上海市环境保护条例](原文/上海市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c) | 101 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 制度建立和完善分项核对](条文补录7201.lean#L986) · [第 4 条 · 义务](行为规范004.lean#L1049) · [第 5 条 · 义务](行为规范004.lean#L1053) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 7 条 · 授权范围和办理记录](条文补录14803.lean#L12) · [第 8 条 · 分句条件义务](条文补录602.lean#L1353) · [9](上海市环境保护条例.lean#L11) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L281) · [第 11 条 · 义务](行为规范004.lean#L1057) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L806) · [第 13 条 · 义务](行为规范004.lean#L1061) · [第 14 条 · 义务](行为规范004.lean#L1065) · [第 15 条 · 义务](行为规范004.lean#L1069) · [第 16 条 · 义务](行为规范004.lean#L1073) · [第 17 条 · 阶段义务](条文补录501.lean#L1588) · [第 18 条 · 符合要求核对](条文补录3801.lean#L264) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L1052) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L948) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1342) · [第 22 条 · 制定文件](条文补录1601.lean#L1585) · [第 23 条 · 主体许可行为](条文补录902.lean#L64) · [第 24 条 · 并列两项任务](条文补录1102.lean#L143) · [第 25 条 · 分句条件义务](条文补录602.lean#L1366) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L1763) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L1065) · [第 28 条 · 义务](行为规范004.lean#L1077) · [第 29 条 · 加强工作](条文补录1701.lean#L818) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L961) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L1777) · [第 33 条 · 日数余量](条文补录003.lean#L601) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1079) · [第 35 条 · 阶段义务](条文补录501.lean#L1601) · [第 36 条 · 数量上限](条文补录101.lean#L1492) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L728) · [第 38 条 · 列举情形之一](条文补录302.lean#L1094) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L525) · [第 40 条 · 鼓励事项](条文补录1502.lean#L586) · [第 41 条 · 义务](行为规范004.lean#L1081) · [第 42 条 · 义务](行为规范004.lean#L1085) · [第 43 条 · 统筹协调职责核对](条文补录2801.lean#L949) · [第 44 条 · 列举情形之一](条文补录302.lean#L1115) · [第 45 条 · 条件许可行为](条文补录902.lean#L77) · [第 46 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L624) · [第 47 条 · 任一情形](条文补录003.lean#L616) · [第 48 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 49 条 · 义务](行为规范004.lean#L1089) · [第 50 条 · 数量下限](条文补录101.lean#L1505) · [第 51 条 · 主体许可行为](条文补录902.lean#L90) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1399) · [第 53 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L300) · [第 54 条 · 阶段义务](条文补录501.lean#L1614) · [第 55 条 · 标准规范核对](条文补录1401.lean#L1092) · [第 56 条 · 义务](行为规范004.lean#L1093) · [第 57 条 · 义务](行为规范004.lean#L1097) · [第 58 条 · 适用语境与履行义务](条文补录13801.lean#L725) · [59](上海市环境保护条例.lean#L21) · [第 60 条 · 条件义务](条文补录403.lean#L275) · [第 61 条 · 工作日数余量](条文补录003.lean#L634) · [第 62 条 · 单独分句中的禁止行为](条文补录16401.lean#L461) · [第 63 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 64 条 · 条件义务](条文补录403.lean#L288) · [第 65 条 · 适用语境与履行义务](条文补录13801.lean#L742) · [第 66 条 · 条件义务](条文补录403.lean#L301) · [第 67 条 · 义务](行为规范004.lean#L1101) · [第 68 条 · 列举情形之一](条文补录302.lean#L1136) · [第 69 条 · 分句条件义务](条文补录602.lean#L1379) · [第 70 条 · 并列义务](条文补录403.lean#L314) · [第 71 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1361) · [第 72 条 · 条件许可行为](条文补录902.lean#L103) · [第 73 条 · 鼓励与支持事项](条文补录1502.lean#L600) · [第 74 条 · 法律行政法规转致](条文补录1001.lean#L1638) · [第 75 条 · 任一情形](条文补录003.lean#L650) · [第 76 条 · 罚款区间](条文补录003.lean#L672) · [第 77 条 · 罚款区间](数值规则.lean#L1584) · [第 78 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 79 条 · 罚款区间](条文补录003.lean#L685) · [第 80 条 · 罚款区间](条文补录003.lean#L700) · [第 81 条 · 罚款区间](条文补录003.lean#L713) · [第 82 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 83 条 · 罚款区间](条文补录003.lean#L726) · [第 84 条 · 罚款区间](条文补录003.lean#L739) · [第 85 条 · 罚款区间](条文补录003.lean#L753) · [第 86 条 · 罚款区间](条文补录003.lean#L766) · [第 87 条 · 罚款区间](条文补录003.lean#L781) · [第 88 条 · 罚款区间](条文补录003.lean#L796) · [第 89 条 · 罚款区间](条文补录003.lean#L811) · [第 90 条 · 罚款区间](条文补录003.lean#L825) · [第 91 条 · 罚款区间](条文补录003.lean#L839) · [第 92 条 · 罚款区间](条文补录003.lean#L856) · [第 93 条 · 罚款区间](条文补录003.lean#L869) · [第 94 条 · 罚款区间](条文补录003.lean#L883) · [第 95 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 96 条 · 罚款区间](条文补录003.lean#L896) · [第 97 条 · 罚款区间](条文补录003.lean#L909) · [第 98 条 · 罚款区间](条文补录003.lean#L927) · [第 99 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 100 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L353) · [第 101 条 · 何时开始施行](条文补录14203.lean#L392) |
| [上海市知识产权保护条例](原文/上海市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 地域和事项](条文补录302.lean#L1193) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1418) · [第 4 条 · 加强工作](条文补录1701.lean#L831) · [第 5 条 · 职责分工事项](条文补录801.lean#L1406) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1437) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L656) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L297) · [第 10 条 · 明示途径核对](条文补录2701.lean#L1039) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L776) · [第 12 条 · 义务](行为规范005.lean#L12) · [第 13 条 · 义务](行为规范005.lean#L16) · [第 14 条 · 层级履行核对](条文补录4701.lean#L313) · [第 15 条 · 加强工作](条文补录1701.lean#L844) · [第 16 条 · 配合职责核对](条文补录2801.lean#L975) · [第 17 条 · 义务](行为规范005.lean#L20) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L2216) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L851) · [第 20 条 · 并列两项任务](条文补录1102.lean#L208) · [第 21 条 · 义务](行为规范005.lean#L24) · [第 22 条 · 办理程度核对](条文补录2501.lean#L741) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 24 条 · 条件义务](条文补录403.lean#L392) · [第 25 条 · 条件义务](条文补录403.lean#L405) · [第 26 条 · 决定审批主体](条文补录2201.lean#L1000) · [第 27 条 · 及时办理](条文补录1202.lean#L455) · [第 28 条 · 制度建立和完善分项核对](条文补录14816.lean#L11) · [第 29 条 · 加强工作](条文补录1701.lean#L857) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1456) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L1405) · [第 33 条 · 许可条件与方式](条文补录2101.lean#L974) · [第 34 条 · 办理程度核对](条文补录2501.lean#L754) · [第 35 条 · 会同职责核对](条文补录2801.lean#L988) · [第 36 条 · 鼓励与支持事项](条文补录1502.lean#L670) · [第 37 条 · 并列四项任务](条文补录1102.lean#L221) · [38](上海市知识产权保护条例.lean#L11) · [第 39 条 · 条件禁止](条文补录403.lean#L418) · [第 40 条 · 义务](行为规范005.lean#L28) · [第 41 条 · 支持事项](条文补录1502.lean#L684) · [第 42 条 · 鼓励事项](条文补录1502.lean#L698) · [第 43 条 · 政策表述与事项](条文补录1902.lean#L1819) · [第 44 条 · 政策表述与事项](条文补录1902.lean#L1833) · [第 45 条 · 义务](行为规范005.lean#L32) · [第 46 条 · 何时开始施行](条文补录14203.lean#L406) |
| [上海市社会信用条例](原文/上海市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L552) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L221) · [第 3 条 · 地域及另有规定](条文补录302.lean#L1218) · [第 4 条 · 义务](行为规范005.lean#L39) · [第 5 条 · 政策表述与事项](条文补录1902.lean#L1847) · [第 6 条 · 并列原则核对](条文补录1401.lean#L1118) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 8 条 · 同版术语与属类核对](条文补录10801.lean#L63) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 10 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 11 条 · 并列义务](条文补录403.lean#L431) · [12](上海市社会信用条例.lean#L11) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L1861) · [第 14 条 · 义务分支的明文例外](条文补录11501.lean#L84) · [第 15 条 · 分句条件义务](条文补录602.lean#L1418) · [第 16 条 · 义务](行为规范005.lean#L43) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L1627) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 19 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L641) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L517) · [第 21 条 · 制度建设动作核对](条文补录7201.lean#L1016) · [第 22 条 · 义务](行为规范005.lean#L47) · [第 23 条 · 政策表述与事项](条文补录1902.lean#L1875) · [第 24 条 · 选项和义务分句分别核对](条文补录10301.lean#L108) · [第 25 条 · 条件义务](条文补录403.lean#L444) · [第 26 条 · 鼓励事项](条文补录1502.lean#L712) · [第 27 条 · 义务](行为规范005.lean#L51) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 29 条 · 清单许可适用](条文补录2001.lean#L531) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L624) · [第 32 条 · 适应关系核对](条文补录2701.lean#L1052) · [第 33 条 · 主体许可行为](条文补录902.lean#L116) · [第 34 条 · 分句条件禁止](条文补录602.lean#L1431) · [第 35 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L371) · [第 36 条 · 工作日数余量](条文补录003.lean#L1015) · [第 37 条 · 工作日数余量](条文补录003.lean#L1032) · [第 38 条 · 工作日数余量](条文补录003.lean#L1045) · [第 39 条 · 义务](行为规范005.lean#L55) · [第 40 条 · 并列原则核对](条文补录1401.lean#L1131) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L1889) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L1903) · [第 43 条 · 义务](行为规范005.lean#L59) · [第 44 条 · 支持事项](条文补录1502.lean#L726) · [第 45 条 · 义务](行为规范005.lean#L63) · [第 46 条 · 并列两项任务](条文补录1102.lean#L234) · [第 47 条 · 制定文件](条文补录1601.lean#L1637) · [第 48 条 · 义务](行为规范005.lean#L67) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L686) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 51 条 · 罚款区间](数值规则.lean#L1610) · [第 52 条 · 行动合法性核对](条文补录2501.lean#L767) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 54 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 55 条 · 可选组织及规划](条文补录3101.lean#L1342) · [第 56 条 · 何时开始施行](条文补录003.lean#L1058) |
| [上海市社会救助条例](原文/上海市社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L570) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L620) · [第 3 条 · 原则适用核对](条文补录3801.lean#L278) · [第 4 条 · 各级职责](条文补录701.lean#L1262) · [第 5 条 · 职责分工事项](条文补录801.lean#L1421) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L118) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L740) · [第 8 条 · 义务](行为规范005.lean#L74) · [9](上海市社会救助条例.lean#L43) · [第 10 条 · 条内完整释义与用语一致性](条文补录19401.lean#L66) · [第 11 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L236) · [12](上海市社会救助条例.lean#L11) · [第 13 条 · 未满周岁](条文补录101.lean#L1517) · [第 14 条 · 条内完整释义与用语一致性](条文补录19401.lean#L84) · [第 15 条 · 可选行为记录](条文补录9901.lean#L810) · [第 16 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L317) · [第 17 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L334) · [第 18 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L351) · [第 19 条 · 年满周岁](条文补录101.lean#L1531) · [第 20 条 · 制度建设动作核对](条文补录7201.lean#L1031) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L1062) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L573) · [第 26 条 · 明示途径核对](条文补录2701.lean#L1065) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L1538) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 29 条 · 数量上限](条文补录101.lean#L1549) · [第 30 条 · 分句条件义务](条文补录602.lean#L1444) · [第 31 条 · 条件许可行为](条文补录902.lean#L129) · [第 32 条 · 如实提供](条文补录1202.lean#L468) · [第 33 条 · 明示途径核对](条文补录2701.lean#L1078) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L987) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 36 条 · 分句条件义务](条文补录602.lean#L1457) · [第 37 条 · 分句条件义务](条文补录602.lean#L1470) · [第 38 条 · 乡镇和街道职责](条文补录701.lean#L1275) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L1077) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L1917) · [第 41 条 · 义务](行为规范005.lean#L78) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L1931) · [第 43 条 · 衔接关系核对](条文补录2701.lean#L1091) · [第 44 条 · 完整引文语境下的履行义务](条文补录17801.lean#L389) · [第 45 条 · 列举情形之一](条文补录302.lean#L1237) · [第 46 条 · 并列行为核对](条文补录2301.lean#L964) · [第 47 条 · 依法履行事项核对](条文补录5501.lean#L166) · [第 48 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 49 条 · 并列两项任务](条文补录1102.lean#L247) · [第 50 条 · 及时办理](条文补录1202.lean#L481) · [第 51 条 · 义务](行为规范005.lean#L82) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 54 条 · 倍数罚款](条文补录101.lean#L1562) · [第 55 条 · 列明范围的单向归入](条文补录19401.lean#L102) · [第 56 条 · 何时开始施行](条文补录14203.lean#L420) |
| [上海市社会治安综合治理条例](原文/上海市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c) | 40 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 地域和事项](条文补录302.lean#L1259) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [4](上海市社会治安综合治理条例.lean#L43) · [第 5 条 · 义务](行为规范005.lean#L89) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1399) · [第 7 条 · 分项义务](条文补录302.lean#L1275) · [第 8 条 · 分项义务](条文补录302.lean#L1296) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [10](上海市社会治安综合治理条例.lean#L11) · [第 11 条 · 义务](行为规范005.lean#L93) · [第 12 条 · 直接负责事项](条文补录801.lean#L1436) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L479) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 15 条 · 并列义务](条文补录403.lean#L457) · [第 16 条 · 并列两项任务](条文补录1102.lean#L260) · [第 17 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L239) · [第 18 条 · 义务](行为规范005.lean#L97) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L793) · [第 20 条 · 主语或事项与履行记录](条文补录14809.lean#L12) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 22 条 · 义务](行为规范005.lean#L101) · [第 23 条 · 周期办理](条文补录1202.lean#L494) · [第 24 条 · 及时办理](条文补录1202.lean#L507) · [第 25 条 · 及时办理](条文补录1202.lean#L520) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L2235) · [第 27 条 · 并列三项任务](条文补录1102.lean#L273) · [第 28 条 · 组织职责核对](条文补录2801.lean#L1001) · [第 29 条 · 义务](行为规范005.lean#L105) · [第 30 条 · 义务](行为规范005.lean#L109) · [第 31 条 · 各级职责](条文补录701.lean#L1288) · [第 32 条 · 主体许可行为](条文补录902.lean#L142) · [第 33 条 · 义务](行为规范005.lean#L113) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L810) · [第 35 条 · 依指定依据办理](条文补录1202.lean#L533) · [第 36 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 37 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L260) · [第 38 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L371) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 40 条 · 何时开始施行](条文补录14401.lean#L126) |
| [上海市禁毒条例](原文/上海市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00) | 60 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L1335) · [3](上海市禁毒条例.lean#L11) · [第 4 条 · 各级职责](条文补录701.lean#L1301) · [第 5 条 · 分项义务](条文补录302.lean#L1351) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 8 条 · 并列义务](条文补录403.lean#L483) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1437) · [第 10 条 · 并列两项任务](条文补录1102.lean#L286) · [第 11 条 · 义务](行为规范005.lean#L131) · [第 12 条 · 并列行为核对](条文补录2301.lean#L978) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 14 条 · 并列行为核对](条文补录2301.lean#L992) · [第 15 条 · 规定要求核对](条文补录1401.lean#L1157) · [16](上海市禁毒条例.lean#L23) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L487) · [18](上海市禁毒条例.lean#L35) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 22 条 · 义务](行为规范005.lean#L135) · [第 23 条 · 数量下限](条文补录101.lean#L1593) · [第 24 条 · 会同办理](条文补录1202.lean#L559) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L504) · [第 26 条 · 禁止](行为规范005.lean#L139) · [27](上海市禁毒条例.lean#L52) · [第 28 条 · 义务](行为规范005.lean#L143) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L521) · [30](上海市禁毒条例.lean#L69) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L1483) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L264) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1456) · [35](上海市禁毒条例.lean#L81) · [第 36 条 · 职责分工事项](条文补录801.lean#L1481) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1475) · [第 38 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 39 条 · 会同办理](条文补录1202.lean#L572) · [第 40 条 · 期限余量](数值规则.lean#L1639) · [第 41 条 · 数量上限](条文补录101.lean#L1606) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L282) · [第 43 条 · 义务](行为规范005.lean#L147) · [第 44 条 · 鼓励事项](条文补录1502.lean#L782) · [第 45 条 · 义务](行为规范005.lean#L151) · [46](上海市禁毒条例.lean#L95) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 48 条 · 并列三项任务](条文补录1102.lean#L299) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1729) · [第 50 条 · 罚款区间](条文补录003.lean#L1071) · [第 51 条 · 罚款区间](条文补录003.lean#L1085) · [第 52 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L48) · [第 53 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L266) · [第 54 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L147) · [第 55 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L283) · [第 56 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L66) · [第 57 条 · 罚款区间](条文补录003.lean#L1098) · [第 58 条 · 罚款区间](条文补录003.lean#L1111) · [第 59 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L47) · [第 60 条 · 何时开始施行](条文补录14401.lean#L140) |
| [上海市科学技术普及条例](原文/上海市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [第 2 条 · 地域和事项](条文补录302.lean#L1391) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L453) · [第 4 条 · 加强工作](条文补录1701.lean#L896) · [第 5 条 · 职责分工事项](条文补录801.lean#L1511) · [第 6 条 · 鼓励事项](条文补录1502.lean#L810) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L866) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L793) · [第 10 条 · 周期办理](条文补录1202.lean#L624) · [第 11 条 · 鼓励事项](条文补录1502.lean#L824) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 13 条 · 并列三项任务](条文补录1102.lean#L390) · [第 14 条 · 义务](行为规范005.lean#L173) · [第 15 条 · 义务](行为规范005.lean#L177) · [第 16 条 · 结合特定情况办理](条文补录1801.lean#L1156) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L1314) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L1143) · [19](上海市科学技术普及条例.lean#L38) · [第 20 条 · 结合情形核对](条文补录2701.lean#L1156) · [第 21 条 · 普遍禁止](条文补录701.lean#L1327) · [第 22 条 · 义务](行为规范005.lean#L181) · [第 23 条 · 层级履行核对](条文补录4701.lean#L328) · [第 24 条 · 支持事项](条文补录1502.lean#L838) · [25](上海市科学技术普及条例.lean#L11) · [第 26 条 · 并列义务](条文补录403.lean#L535) · [第 27 条 · 鼓励事项](条文补录1502.lean#L852) · [第 28 条 · 政策表述与事项](条文补录1903.lean#L13) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1494) · [第 30 条 · 及时办理](条文补录1202.lean#L637) · [第 31 条 · 并列三项任务](条文补录1102.lean#L403) · [第 32 条 · 支持事项](条文补录1502.lean#L866) · [第 33 条 · 并列三项任务](条文补录1102.lean#L416) · [第 34 条 · 会同办理](条文补录1202.lean#L650) · [第 35 条 · 义务](行为规范005.lean#L185) · [第 36 条 · 制度建立和完善分项核对](条文补录7201.lean#L1046) · [第 37 条 · 鼓励事项](条文补录1502.lean#L880) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L806) · [第 40 条 · 层级履行核对](条文补录4701.lean#L343) · [第 41 条 · 政策表述与事项](条文补录1903.lean#L27) · [第 42 条 · 义务](行为规范005.lean#L189) · [第 43 条 · 何时开始施行](条文补录14203.lean#L448) |
| [上海市科学技术进步条例](原文/上海市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1513) · [第 3 条 · 政策表述与事项](条文补录1903.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L1526) · [第 5 条 · 鼓励与支持事项](条文补录1502.lean#L894) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L2273) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L2292) · [第 8 条 · 义务](行为规范005.lean#L196) · [第 9 条 · 义务](行为规范005.lean#L200) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L2311) · [第 11 条 · 鼓励事项](条文补录1502.lean#L908) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L544) · [第 14 条 · 义务](行为规范005.lean#L204) · [第 15 条 · 会同办理](条文补录1202.lean#L663) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L2330) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1689) · [第 18 条 · 并列三项任务](条文补录1102.lean#L429) · [第 19 条 · 支持事项](条文补录1502.lean#L922) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L881) · [21](上海市科学技术进步条例.lean#L39) · [第 22 条 · 并列两项任务](条文补录1102.lean#L442) · [第 23 条 · 义务](行为规范005.lean#L208) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L2349) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L2368) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1532) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L2387) · [第 28 条 · 鼓励事项](条文补录1502.lean#L936) · [第 29 条 · 制度建设动作核对](条文补录7201.lean#L1061) · [第 30 条 · 支持事项](条文补录1502.lean#L950) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L2406) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L639) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L1076) · [第 34 条 · 政策表述与事项](条文补录1903.lean#L55) · [第 35 条 · 鼓励事项](条文补录1502.lean#L964) · [36](上海市科学技术进步条例.lean#L11) · [第 37 条 · 会同办理](条文补录1202.lean#L676) · [第 38 条 · 义务](行为规范005.lean#L212) · [第 39 条 · 义务](行为规范005.lean#L216) · [第 40 条 · 义务](行为规范005.lean#L220) · [第 41 条 · 并列三项任务](条文补录1102.lean#L455) · [第 42 条 · 义务](行为规范005.lean#L224) · [第 43 条 · 规定要求核对](条文补录1401.lean#L1170) · [第 44 条 · 工作措施与目标分列核对](条文补录14820.lean#L107) · [第 45 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L281) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1551) · [第 47 条 · 何时开始施行](条文补录14203.lean#L462) |
| [上海市粮食安全保障条例](原文/上海市粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 地域和事项](条文补录302.lean#L1408) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L985) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1340) · [第 5 条 · 直接负责事项](条文补录801.lean#L1541) · [第 6 条 · 会同办理](条文补录1202.lean#L689) · [第 7 条 · 政策表述与事项](条文补录1903.lean#L69) · [第 8 条 · 规定要求核对](条文补录1401.lean#L1183) · [第 9 条 · 政策表述与事项](条文补录1903.lean#L83) · [第 10 条 · 会同办理](条文补录1202.lean#L702) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L424) · [第 12 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L327) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L1169) · [第 14 条 · 义务](行为规范005.lean#L231) · [第 15 条 · 层级履行核对](条文补录4701.lean#L358) · [第 16 条 · 并列三项任务](条文补录1102.lean#L468) · [第 17 条 · 政策表述与事项](条文补录1903.lean#L97) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1570) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L1091) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 21 条 · 条件义务](条文补录403.lean#L548) · [第 22 条 · 依规办理核对](条文补录3801.lean#L292) · [第 23 条 · 条件禁止](条文补录403.lean#L561) · [24](上海市粮食安全保障条例.lean#L11) · [第 25 条 · 会同办理](条文补录1202.lean#L715) · [第 26 条 · 鼓励事项](条文补录1502.lean#L978) · [第 27 条 · 层级履行核对](条文补录4701.lean#L373) · [第 28 条 · 两项禁止](条文补录602.lean#L1522) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L1552) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 31 条 · 政策表述与事项](条文补录1903.lean#L111) · [32](上海市粮食安全保障条例.lean#L33) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L1535) · [第 34 条 · 制度建立和完善分项核对](条文补录7201.lean#L1106) · [第 35 条 · 政策表述与事项](条文补录1903.lean#L125) · [第 36 条 · 政策表述与事项](条文补录1903.lean#L139) · [第 37 条 · 政策表述与事项](条文补录1903.lean#L153) · [第 38 条 · 两项措施逐项核对](条文补录10401.lean#L2425) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1589) · [第 40 条 · 分句明示机构与承办事项](条文补录16201.lean#L262) · [第 41 条 · 两项措施逐项核对](条文补录10401.lean#L2444) · [第 42 条 · 层级履行核对](条文补录4701.lean#L388) · [第 43 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 44 条 · 义务](行为规范005.lean#L235) · [第 45 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 46 条 · 清单许可适用](条文补录2001.lean#L545) · [第 47 条 · 条件义务](条文补录403.lean#L574) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L1548) · [第 49 条 · 并列两项任务](条文补录1102.lean#L481) · [第 50 条 · 政策表述与事项](条文补录1903.lean#L167) · [第 51 条 · 分句明示机构与承办事项](条文补录16201.lean#L280) · [第 52 条 · 政策表述与事项](条文补录1903.lean#L181) · [第 53 条 · 义务](行为规范005.lean#L239) · [第 54 条 · 主语或事项与履行记录](条文补录10701.lean#L1003) · [第 55 条 · 明示途径核对](条文补录2701.lean#L1182) · [第 56 条 · 并列行为核对](条文补录2301.lean#L1006) · [第 57 条 · 义务](行为规范005.lean#L243) · [第 58 条 · 周期办理](条文补录1202.lean#L728) · [第 59 条 · 条件许可行为](条文补录902.lean#L194) · [第 60 条 · 明示途径核对](条文补录2701.lean#L1195) · [第 61 条 · 另有规定援引核对](条文补录8001.lean#L701) · [第 62 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 63 条 · 罚款上限](条文补录101.lean#L1619) · [第 64 条 · 文内指定范围与参照适用](条文补录21301.lean#L11) · [第 65 条 · 何时开始施行](条文补录14203.lean#L476) |
| [上海市精神卫生条例](原文/上海市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 地域和事项](条文补录302.lean#L1424) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L860) · [第 4 条 · 直接负责事项](条文补录801.lean#L1556) · [第 5 条 · 政策表述与事项](条文补录1903.lean#L195) · [第 6 条 · 机构身份与禁止事项记录](条文补录13401.lean#L136) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 8 条 · 义务](行为规范005.lean#L250) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1608) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 11 条 · 分句明示机构与承办事项](条文补录16201.lean#L298) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L877) · [14](上海市精神卫生条例.lean#L11) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 16 条 · 村居委员会职责](条文补录701.lean#L1353) · [第 17 条 · 义务](行为规范005.lean#L254) · [第 18 条 · 义务](行为规范005.lean#L258) · [第 19 条 · 义务](行为规范005.lean#L262) · [第 20 条 · 义务](行为规范005.lean#L266) · [第 21 条 · 阶段义务](条文补录501.lean#L1666) · [第 22 条 · 分句条件义务](条文补录602.lean#L1561) · [第 23 条 · 分项义务](条文补录302.lean#L1440) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L894) · [第 25 条 · 义务](行为规范005.lean#L270) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 27 条 · 义务](行为规范005.lean#L274) · [第 28 条 · 义务](行为规范005.lean#L278) · [第 29 条 · 分项义务](条文补录302.lean#L1458) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [第 31 条 · 条件义务](条文补录403.lean#L587) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L300) · [第 33 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L368) · [第 34 条 · 义务](行为规范005.lean#L282) · [第 35 条 · 条件义务](条文补录403.lean#L600) · [36](上海市精神卫生条例.lean#L22) · [第 37 条 · 条件许可行为](条文补录902.lean#L207) · [第 38 条 · 条件义务](条文补录403.lean#L613) · [第 39 条 · 义务](行为规范005.lean#L286) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 41 条 · 条件义务](条文补录403.lean#L626) · [第 42 条 · 条件义务](条文补录403.lean#L639) · [第 43 条 · 分句条件义务](条文补录602.lean#L1574) · [第 44 条 · 会同办理](条文补录1202.lean#L741) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 46 条 · 数量上限](条文补录101.lean#L1630) · [第 47 条 · 义务](行为规范005.lean#L290) · [第 48 条 · 义务](行为规范005.lean#L294) · [第 49 条 · 条件义务](条文补录403.lean#L652) · [第 50 条 · 乡镇和街道职责](条文补录701.lean#L1366) · [第 51 条 · 指定主体共同办理的核对](条文补录13901.lean#L911) · [第 52 条 · 义务](行为规范005.lean#L298) · [第 53 条 · 义务](行为规范005.lean#L302) · [第 54 条 · 义务](行为规范005.lean#L306) · [第 55 条 · 义务](行为规范005.lean#L310) · [第 56 条 · 并列两项任务](条文补录1102.lean#L494) · [第 57 条 · 适用语境与履行义务](条文补录13801.lean#L844) · [第 58 条 · 并列义务](条文补录403.lean#L665) · [第 59 条 · 义务](行为规范005.lean#L314) · [第 60 条 · 并列三项任务](条文补录1102.lean#L507) · [第 61 条 · 条件许可行为](条文补录902.lean#L220) · [第 62 条 · 并列两项任务](条文补录1102.lean#L520) · [第 63 条 · 并列义务](条文补录403.lean#L678) · [第 64 条 · 义务](行为规范005.lean#L318) · [第 65 条 · 有外部责任规定时转引](条文补录10501.lean#L335) · [第 66 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [第 67 条 · 备选经办方的同案记录](条文补录12401.lean#L102) · [第 68 条 · 罚款区间](数值规则.lean#L1667) · [第 69 条 · 罚款区间](条文补录003.lean#L1138) · [第 70 条 · 责令事项核对](条文补录2601.lean#L222) · [第 71 条 · 罚款区间](条文补录003.lean#L1153) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 73 条 · 何时开始施行](条文补录14203.lean#L490) |
| [上海市红十字会条例](原文/上海市红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域和事项](条文补录302.lean#L1476) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L474) · [第 4 条 · 义务](行为规范005.lean#L325) · [第 5 条 · 指定日期所在周的归属](条文补录31101.lean#L37) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L1208) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L658) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L928) · [第 9 条 · 可选事项正反记录核对](条文补录9701.lean#L1592) · [第 10 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L46) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L590) · [第 13 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 14 条 · 条件许可行为](条文补录902.lean#L233) · [第 15 条 · 分项义务](条文补录302.lean#L1492) · [第 16 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L1702) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 19 条 · 义务](行为规范005.lean#L329) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L1379) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L1715) · [第 22 条 · 义务](行为规范005.lean#L333) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L555) · [第 24 条 · 两项义务分句核对](条文补录4901.lean#L267) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L1026) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1728) · [27](上海市红十字会条例.lean#L38) · [第 28 条 · 两项禁止](条文补录602.lean#L1587) · [第 29 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1228) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L1600) · [32](上海市红十字会条例.lean#L11) · [第 33 条 · 条件义务](条文补录403.lean#L691) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L1370) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L832) · [第 36 条 · 及时办理](条文补录1202.lean#L754) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1741) · [第 38 条 · 并列义务](条文补录403.lean#L704) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L716) · [第 40 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 42 条 · 何时开始施行](条文补录14203.lean#L504) |
| [上海市红色资源传承弘扬和保护利用条例](原文/上海市红色资源传承弘扬和保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874) | 58 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L588) · [第 2 条 · 地域和事项](条文补录302.lean#L1516) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L572) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1754) · [第 5 条 · 办理管理主体](条文补录2201.lean#L1013) · [第 6 条 · 直接负责事项](条文补录801.lean#L1571) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1131) · [9](上海市红色资源传承弘扬和保护利用条例.lean#L11) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L342) · [第 11 条 · 前一环节结束后的事项时序](条文补录11201.lean#L84) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L1121) · [第 13 条 · 主体许可行为](条文补录902.lean#L246) · [第 14 条 · 数量下限](条文补录101.lean#L1643) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1494) · [第 16 条 · 普遍禁止](条文补录701.lean#L1392) · [第 17 条 · 并列行为核对](条文补录2301.lean#L1020) · [18](上海市红色资源传承弘扬和保护利用条例.lean#L21) · [第 19 条 · 鼓励事项](条文补录1502.lean#L992) · [第 20 条 · 组织开展职责核对](条文补录2801.lean#L1014) · [第 21 条 · 义务](行为规范005.lean#L340) · [第 22 条 · 并列行为核对](条文补录2301.lean#L1034) · [第 23 条 · 鼓励事项](条文补录1502.lean#L1006) · [第 24 条 · 义务](行为规范005.lean#L344) · [第 25 条 · 条件义务](条文补录403.lean#L717) · [第 26 条 · 并列两项任务](条文补录1102.lean#L533) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L2463) · [第 28 条 · 政策表述与事项](条文补录1903.lean#L209) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L284) · [第 30 条 · 义务](行为规范005.lean#L348) · [第 31 条 · 鼓励事项](条文补录1502.lean#L1020) · [第 32 条 · 义务](行为规范005.lean#L352) · [第 33 条 · 阶段义务](条文补录501.lean#L1679) · [第 34 条 · 两类引用要求核对](条文补录15002.lean#L12) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L767) · [第 36 条 · 立即办理](条文补录1202.lean#L767) · [第 37 条 · 两项禁止](条文补录602.lean#L1613) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 39 条 · 并列原则核对](条文补录1401.lean#L1196) · [40](上海市红色资源传承弘扬和保护利用条例.lean#L31) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1627) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L2482) · [第 43 条 · 指定主体实际经办的核对](条文补录13901.lean#L945) · [44](上海市红色资源传承弘扬和保护利用条例.lean#L41) · [第 45 条 · 政策表述与事项](条文补录1903.lean#L223) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L1767) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L1221) · [第 48 条 · 政策表述与事项](条文补录1903.lean#L237) · [第 49 条 · 政策表述与事项](条文补录1903.lean#L251) · [50](上海市红色资源传承弘扬和保护利用条例.lean#L51) · [第 51 条 · 办理程度核对](条文补录2501.lean#L845) · [第 52 条 · 义务](行为规范005.lean#L356) · [第 53 条 · 另有规定援引核对](条文补录8001.lean#L731) · [第 54 条 · 罚款区间](数值规则.lean#L1680) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L1768) · [56](上海市红色资源传承弘扬和保护利用条例.lean#L61) · [第 57 条 · 责令事项核对](条文补录2601.lean#L236) · [第 58 条 · 何时开始施行](条文补录003.lean#L1169) |
| [上海市终身教育促进条例](原文/上海市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L39) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1612) · [第 4 条 · 义务](行为规范005.lean#L363) · [第 5 条 · 职责分工事项](条文补录801.lean#L1586) · [第 6 条 · 鼓励事项](条文补录1502.lean#L1034) · [第 7 条 · 义务](行为规范005.lean#L367) · [8](上海市终身教育促进条例.lean#L11) · [第 9 条 · 鼓励事项](条文补录1502.lean#L1048) · [第 10 条 · 鼓励事项](条文补录1502.lean#L1062) · [第 11 条 · 直接负责事项](条文补录801.lean#L1601) · [第 12 条 · 直接负责事项](条文补录801.lean#L1616) · [第 13 条 · 直接负责事项](条文补录801.lean#L1631) · [第 14 条 · 直接负责事项](条文补录801.lean#L1646) · [第 15 条 · 直接负责事项](条文补录801.lean#L1661) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L1234) · [第 17 条 · 义务](行为规范005.lean#L371) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L1021) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L1247) · [第 20 条 · 鼓励事项](条文补录1502.lean#L1076) · [第 21 条 · 政策表述与事项](条文补录1903.lean#L265) · [第 22 条 · 义务](行为规范005.lean#L375) · [第 23 条 · 许可条件与方式](条文补录2101.lean#L1039) · [第 24 条 · 表彰奖励适用对象核对](条文补录4801.lean#L357) · [第 25 条 · 并列时效核对](条文补录2301.lean#L1048) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L962) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L298) · [第 28 条 · 何时开始施行](条文补录14203.lean#L518) |
| [上海市经济技术开发区条例](原文/上海市经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L263) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L415) · [第 6 条 · 清单职权适用](条文补录2001.lean#L559) · [第 7 条 · 特定区域内外与界线核定](条文补录31601.lean#L62) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L607) · [第 9 条 · 政策表述与事项](条文补录1903.lean#L279) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L1107) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L563) · [12](上海市经济技术开发区条例.lean#L11) · [第 13 条 · 义务](行为规范005.lean#L382) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 15 条 · 行使条件与完整事项](条文补录2101.lean#L1052) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L896) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L582) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L2501) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 20 条 · 义务和选项分句分别核对](条文补录10301.lean#L124) · [第 21 条 · 特定区域内外与界线核定](条文补录31601.lean#L80) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L979) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 24 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L138) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L1384) · [26](上海市经济技术开发区条例.lean#L26) · [第 27 条 · 列举的两种以上主体身份](条文补录31801.lean#L83) · [第 28 条 · 明确转引的办理依据及事项](条文补录21601.lean#L74) · [第 29 条 · 条内完整释义与用语一致性](条文补录19401.lean#L124) · [第 30 条 · 何时开始施行](条文补录14203.lean#L532) |
| [上海市罢免和补选各级人民代表大会代表程序的规定](原文/上海市罢免和补选各级人民代表大会代表程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L606) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1513) · [第 3 条 · 适用语境与行使权利](条文补录13801.lean#L878) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L352) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1632) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 8 条 · 期限余量](数值规则.lean#L1738) · [第 9 条 · 组织实施主体](条文补录2201.lean#L1052) · [第 10 条 · 事项发生阶段核对](条文补录7001.lean#L461) · [第 11 条 · 投票表决方式与适用事项](条文补录23101.lean#L27) · [第 12 条 · 阶段义务](条文补录501.lean#L1744) · [第 13 条 · 办理管理主体](条文补录2201.lean#L1065) · [第 14 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L300) · [第 15 条 · 组织实施主体](条文补录2201.lean#L1078) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [第 17 条 · 选项和选项分句分别核对](条文补录10301.lean#L156) · [第 18 条 · 条件许可行为](条文补录902.lean#L272) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L1652) · [第 20 条 · 事项发生阶段核对](条文补录7001.lean#L476) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 22 条 · 可选行为记录](条文补录9901.lean#L829) · [第 23 条 · 投票表决方式与适用事项](条文补录23101.lean#L46) · [第 24 条 · 过半数参选条件](条文补录21801.lean#L23) · [第 25 条 · 将字限定与同案行为核对](条文补录8101.lean#L371) · [第 26 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [27](上海市罢免和补选各级人民代表大会代表程序的规定.lean#L11) · [第 28 条 · 本法规的直接适用与参照](条文补录32603.lean#L22) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L369) · [第 30 条 · 何时开始施行](条文补录27401.lean#L59) |
| [上海市老年人权益保障条例](原文/上海市老年人权益保障条例.md) | [法源](https://mzj.sh.gov.cn/MZ_zhuzhan247_0-2-8-15-55-231/20260818/48241595d6734afdaddbde7c69c8322b.html) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L43) · [第 2 条 · 地域和事项](条文补录48101.lean#L71) · [第 3 条 · 主语或事项与履行记录](条文补录48101.lean#L98) · [第 4 条 · 主语或事项与履行记录](条文补录48101.lean#L116) · [第 5 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L145) · [第 6 条 · 各级职责](条文补录48101.lean#L215) · [第 7 条 · 直接负责事项](条文补录48101.lean#L264) · [第 8 条 · 前件合读与履行义务](条文补录48101.lean#L289) · [第 9 条 · 行动合法性核对](条文补录48101.lean#L319) · [第 10 条 · 直接禁止行为](条文补录48101.lean#L357) · [第 11 条 · 同一记录办理事项核对](条文补录48101.lean#L432) · [第 12 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L164) · [第 13 条 · 直接禁止行为](条文补录48101.lean#L370) · [第 14 条 · 直接禁止行为](条文补录48101.lean#L383) · [第 15 条 · 条件许可行为](条文补录48101.lean#L459) · [第 16 条 · 可选申请及提议](条文补录48101.lean#L483) · [第 17 条 · 直接禁止行为](条文补录48101.lean#L396) · [第 18 条 · 条件与规范方向核对](条文补录48101.lean#L507) · [第 19 条 · 行动合法性核对](条文补录48101.lean#L332) · [第 20 条 · 并列义务](条文补录48101.lean#L536) · [第 21 条 · 条件义务](条文补录48101.lean#L563) · [第 22 条 · 明文义务的履行记录](条文补录48101.lean#L612) · [第 23 条 · 工作措施与目标分列核对](条文补录48101.lean#L640) · [第 24 条 · 数量上限](条文补录48101.lean#L690) · [第 25 条 · 条件义务](条文补录48101.lean#L576) · [第 26 条 · 制度建设动作核对](条文补录48101.lean#L713) · [第 27 条 · 依明示要求办理](条文补录48101.lean#L754) · [第 28 条 · 并列三项任务](条文补录48101.lean#L792) · [第 29 条 · 分项核对（综合津贴）](条文补录48101.lean#L811) · [第 30 条 · 办理事项与权限核对](条文补录48101.lean#L841) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录48101.lean#L870) · [第 32 条 · 阶段义务](条文补录48101.lean#L901) · [第 33 条 · 明示主体的整句履行义务](条文补录48101.lean#L924) · [第 34 条 · 制度建设动作核对](条文补录48101.lean#L728) · [第 35 条 · 并列五项任务](条文补录48101.lean#L953) · [第 36 条 · 乡镇和街道职责](条文补录48101.lean#L979) · [第 37 条 · 推动职责核对](条文补录48101.lean#L1017) · [第 38 条 · 条款中的公民权益与法定事项](条文补录48101.lean#L1049) · [第 39 条 · 直接禁止行为](条文补录48101.lean#L409) · [第 40 条 · 推动职责核对](条文补录48101.lean#L1030) · [第 41 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L183) · [第 42 条 · 遵照依据核对](条文补录48101.lean#L1077) · [43](上海市老年人权益保障条例.lean#L11) · [第 44 条 · 鼓励事项](条文补录48101.lean#L1101) · [第 45 条 · 为字限定与同案行为核对](条文补录48101.lean#L1139) · [第 46 条 · 依明示要求办理](条文补录48101.lean#L767) · [47](上海市老年人权益保障条例.lean#L29) · [第 48 条 · 鼓励事项](条文补录48101.lean#L1115) · [第 49 条 · 正向行为及其限定核对](条文补录48101.lean#L1165) · [第 50 条 · 各级职责](条文补录48101.lean#L228) · [第 51 条 · 标准规范核对](条文补录48101.lean#L1193) · [第 52 条 · 政策表述与事项](条文补录48101.lean#L1218) · [第 53 条 · 工作措施与目标分列核对](条文补录48101.lean#L659) · [第 54 条 · 乡镇和街道职责](条文补录48101.lean#L992) · [第 55 条 · 条件义务](条文补录48101.lean#L589) · [第 56 条 · 各级职责](条文补录48101.lean#L241) · [第 57 条 · 加强工作](条文补录48101.lean#L1243) · [第 58 条 · 有外部责任规定时转引](条文补录48101.lean#L1267) · [第 59 条 · 刑事责任分支](条文补录48101.lean#L1298) · [第 60 条 · 刑事责任分支](条文补录48101.lean#L1311) · [第 61 条 · 何时开始施行](条文补录48101.lean#L1336) |
| [上海市职业教育条例](原文/上海市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74) | 71 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L299) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [4](上海市职业教育条例.lean#L48) · [第 5 条 · 同一对象的两项工作措施分别核实](条文补录24101.lean#L50) · [第 6 条 · 义务](行为规范005.lean#L466) · [第 7 条 · 义务](行为规范005.lean#L470) · [第 8 条 · 并列原则核对](条文补录1401.lean#L1235) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L2615) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L2634) · [第 11 条 · 义务](行为规范005.lean#L474) · [第 12 条 · 义务](行为规范005.lean#L478) · [第 13 条 · 组织实施主体](条文补录2201.lean#L1091) · [第 14 条 · 义务](行为规范005.lean#L482) · [第 15 条 · 条件义务](条文补录403.lean#L756) · [第 16 条 · 决定审批主体](条文补录2201.lean#L1104) · [第 17 条 · 分项义务](条文补录302.lean#L1591) · [第 18 条 · 法律行政法规转致](条文补录1001.lean#L1781) · [19](上海市职业教育条例.lean#L11) · [第 20 条 · 条件义务](条文补录403.lean#L769) · [第 21 条 · 并列两项任务](条文补录1102.lean#L585) · [第 22 条 · 义务](行为规范005.lean#L486) · [第 23 条 · 义务](行为规范005.lean#L490) · [第 24 条 · 条件许可行为](条文补录902.lean#L285) · [第 25 条 · 明示途径核对](条文补录2701.lean#L1299) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L2653) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L1169) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L1312) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L1325) · [第 30 条 · 条件义务](条文补录403.lean#L782) · [第 31 条 · 可选行为记录](条文补录9901.lean#L848) · [第 32 条 · 条件义务](条文补录403.lean#L795) · [第 33 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L198) · [第 34 条 · 许可条件与方式](条文补录2101.lean#L1065) · [第 35 条 · 条件义务](条文补录403.lean#L808) · [第 36 条 · 分项义务](条文补录302.lean#L1610) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L871) · [第 38 条 · 制定文件](条文补录1601.lean#L1806) · [第 39 条 · 义务](行为规范005.lean#L494) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L1078) · [第 41 条 · 义务](行为规范005.lean#L498) · [第 42 条 · 义务](行为规范005.lean#L502) · [第 43 条 · 义务](行为规范005.lean#L506) · [第 44 条 · 比例下限](条文补录101.lean#L1692) · [第 45 条 · 义务](行为规范005.lean#L510) · [第 46 条 · 义务](行为规范005.lean#L514) · [第 47 条 · 政策表述与事项](条文补录1903.lean#L307) · [第 48 条 · 主体许可行为](条文补录902.lean#L298) · [第 49 条 · 义务](行为规范005.lean#L518) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L1672) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L1091) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L1692) · [第 55 条 · 制度建设动作核对](条文补录7201.lean#L1151) · [第 56 条 · 公示公开要求](条文补录2401.lean#L362) · [第 57 条 · 并列两项任务](条文补录1102.lean#L598) · [第 58 条 · 许可条件与依据](条文补录2101.lean#L1104) · [第 59 条 · 义务](行为规范005.lean#L522) · [第 60 条 · 制定编制主体](条文补录2201.lean#L1117) · [第 61 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 62 条 · 制度建立和完善分项核对](条文补录7201.lean#L1166) · [第 63 条 · 制度运行与推行核对](条文补录7201.lean#L1181) · [第 64 条 · 表彰奖励适用对象核对](条文补录4801.lean#L372) · [第 65 条 · 鼓励事项](条文补录1502.lean#L1146) · [第 66 条 · 单类引用要求核对](条文补录5201.lean#L1152) · [第 67 条 · 主语或事项与履行记录](条文补录10701.lean#L1075) · [第 68 条 · 有外部责任规定时转引](条文补录10501.lean#L354) · [第 69 条 · 条件与规范方向核对](条文补录7001.lean#L491) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L1794) · [第 71 条 · 何时开始施行](条文补录14203.lean#L588) |
| [上海市职业病防治条例](原文/上海市职业病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1586) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L174) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 5 条 · 义务](行为规范005.lean#L529) · [第 6 条 · 直接负责事项](条文补录801.lean#L1676) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L996) · [第 8 条 · 义务](行为规范005.lean#L533) · [第 9 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 10 条 · 义务](行为规范005.lean#L537) · [11](上海市职业病防治条例.lean#L11) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L884) · [第 13 条 · 条件义务](条文补录403.lean#L821) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L336) · [第 15 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L129) · [第 16 条 · 立即办理](条文补录1202.lean#L819) · [第 17 条 · 义务](行为规范005.lean#L541) · [第 18 条 · 义务](行为规范005.lean#L545) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L761) · [第 20 条 · 条件义务](条文补录403.lean#L834) · [第 21 条 · 义务](行为规范005.lean#L549) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 23 条 · 日数余量](条文补录003.lean#L1314) · [第 24 条 · 办理程度核对](条文补录2501.lean#L897) · [第 25 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 26 条 · 两项明确义务](条文补录602.lean#L1704) · [第 27 条 · 禁止](行为规范005.lean#L553) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 29 条 · 另有规定例外核对](条文补录8001.lean#L776) · [第 30 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L354) · [第 32 条 · 条件许可行为](条文补录902.lean#L311) · [第 33 条 · 依指定依据办理](条文补录1202.lean#L832) · [第 34 条 · 及时办理](条文补录1202.lean#L845) · [第 35 条 · 办理管理主体](条文补录2201.lean#L1143) · [第 36 条 · 罚款区间](数值规则.lean#L1751) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L385) · [第 38 条 · 文书及材料核对](条文补录3001.lean#L259) · [第 39 条 · 可选办理方式](条文补录3101.lean#L1398) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L506) · [第 42 条 · 义务](行为规范005.lean#L557) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 44 条 · 何时开始施行](条文补录14203.lean#L602) |
| [上海市职工代表大会条例](原文/上海市职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1601) · [2](上海市职工代表大会条例.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L252) · [第 4 条 · 义务](行为规范005.lean#L564) · [第 5 条 · 义务](行为规范005.lean#L568) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L210) · [第 7 条 · 义务](行为规范005.lean#L572) · [第 8 条 · 指导帮助职责核对](条文补录2801.lean#L1053) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L1013) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L1167) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L675) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L692) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 15 条 · 比例下限](条文补录101.lean#L1707) · [第 16 条 · 比例上限](条文补录101.lean#L1722) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L844) · [第 19 条 · 比例下限](条文补录101.lean#L1736) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 21 条 · 数量下限](条文补录101.lean#L1750) · [第 22 条 · 数量上限](条文补录101.lean#L1765) · [第 23 条 · 数量下限](条文补录101.lean#L1777) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L1412) · [第 25 条 · 职责分配中的具体承办事项](条文补录21501.lean#L75) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1819) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L1030) · [第 28 条 · 比例下限](条文补录101.lean#L1790) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L336) · [第 30 条 · 组织职责核对](条文补录2801.lean#L1066) · [第 31 条 · 比例下限](条文补录101.lean#L1803) · [第 32 条 · 公示公开要求](条文补录2401.lean#L375) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L476) · [第 34 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 35 条 · 分项义务](条文补录302.lean#L1629) · [第 36 条 · 分项义务](条文补录302.lean#L1650) · [第 37 条 · 期限余量](数值规则.lean#L1774) · [第 38 条 · 主体许可行为](条文补录902.lean#L324) · [第 39 条 · 分项义务](条文补录302.lean#L1669) · [第 40 条 · 清单职权适用](条文补录2001.lean#L573) · [第 41 条 · 数量下限](条文补录101.lean#L1816) · [第 42 条 · 公示公开要求](条文补录2401.lean#L388) · [第 43 条 · 按参照援引核对办理](条文补录9401.lean#L620) · [第 44 条 · 地方治理明确措施的记录](条文补录21101.lean#L696) · [第 45 条 · 阶段义务](条文补录501.lean#L1757) · [第 46 条 · 纳入或列入事项](条文补录1602.lean#L12) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 49 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 51 条 · 何时开始施行](条文补录14203.lean#L616) |
| [上海市药品和医疗器械管理条例](原文/上海市药品和医疗器械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f) | 54 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域和事项](条文补录302.lean#L1721) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L316) · [5](上海市药品和医疗器械管理条例.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L1736) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L606) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 9 条 · 义务](行为规范005.lean#L755) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1646) · [第 11 条 · 政策表述与事项](条文补录1903.lean#L461) · [第 12 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 13 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L77) · [第 14 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L146) · [第 15 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L163) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L965) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1665) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1684) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 21 条 · 分句明示机构与承办事项](条文补录16201.lean#L334) · [22](上海市药品和医疗器械管理条例.lean#L21) · [第 23 条 · 条件义务](条文补录403.lean#L1003) · [第 24 条 · 同句分段核对义务与禁止](条文补录14819.lean#L30) · [第 25 条 · 建立或设立事项](条文补录1602.lean#L38) · [第 26 条 · 建立或设立事项](条文补录1602.lean#L51) · [第 27 条 · 加强工作](条文补录1701.lean#L987) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L983) · [第 29 条 · 建立或设立事项](条文补录1602.lean#L64) · [第 30 条 · 前件合读与选择办理](条文补录15302.lean#L1001) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L923) · [第 33 条 · 义务](行为规范005.lean#L759) · [第 34 条 · 依指定依据办理](条文补录1202.lean#L936) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [第 36 条 · 建立或设立事项](条文补录1602.lean#L77) · [第 37 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [39](上海市药品和医疗器械管理条例.lean#L31) · [第 40 条 · 并列三项任务](条文补录1102.lean#L663) · [第 41 条 · 义务](行为规范005.lean#L763) · [第 42 条 · 条件下的两项义务](条文补录603.lean#L14) · [第 43 条 · 条件下的两项义务](条文补录603.lean#L27) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L1073) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1703) · [46](上海市药品和医疗器械管理条例.lean#L43) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1722) · [第 48 条 · 义务](行为规范005.lean#L767) · [第 49 条 · 前件合读与选择办理](条文补录15302.lean#L1091) · [第 50 条 · 义务](行为规范005.lean#L771) · [第 51 条 · 义务](行为规范005.lean#L775) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L851) · [第 53 条 · 罚款区间](数值规则.lean#L1841) · [第 54 条 · 何时开始施行](条文补录003.lean#L1585) |
| [上海市街道办事处条例](原文/上海市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L642) · [第 2 条 · 加强工作](条文补录1701.lean#L1000) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L658) · [4](上海市街道办事处条例.lean#L11) · [第 5 条 · 限定方式与履行义务](条文补录13801.lean#L963) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L1234) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L372) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L658) · [第 9 条 · 前件合读与选择办理](条文补录15302.lean#L1109) · [第 10 条 · 办理管理主体](条文补录2201.lean#L1182) · [第 11 条 · 并列义务](条文补录403.lean#L1029) · [第 12 条 · 阶段义务](条文补录501.lean#L1809) · [第 13 条 · 及时办理](条文补录1202.lean#L962) · [第 14 条 · 条件下的两项义务](条文补录603.lean#L40) · [第 15 条 · 层级履行核对](条文补录4701.lean#L478) · [第 16 条 · 及时办理](条文补录1202.lean#L975) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L301) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L1169) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L936) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L1287) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 22 条 · 义务](行为规范005.lean#L782) · [第 23 条 · 义务](行为规范005.lean#L786) · [第 24 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L317) · [第 25 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 26 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 27 条 · 何时开始施行](条文补录14203.lean#L672) |
| [上海市道路交通管理条例](原文/上海市道路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1706) · [第 2 条 · 地域和事项](条文补录302.lean#L1838) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L1145) · [第 4 条 · 直接负责事项](条文补录801.lean#L1766) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1812) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L1064) · [第 7 条 · 指定主体共同办理的核对](条文补录13901.lean#L1081) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L1014) · [第 9 条 · 义务](行为规范005.lean#L859) · [第 10 条 · 政策表述与事项](条文补录1903.lean#L531) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L1031) · [第 12 条 · 标准规范核对](条文补录1401.lean#L1339) · [第 13 条 · 普遍禁止](条文补录701.lean#L1470) · [第 14 条 · 直接负责事项](条文补录801.lean#L1781) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L1247) · [第 16 条 · 及时办理](条文补录1202.lean#L1027) · [第 17 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L1260) · [第 19 条 · 触发事实下的义务记录](条文补录14811.lean#L13) · [第 20 条 · 义务](行为规范005.lean#L863) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1589) · [第 22 条 · 数量上限](条文补录101.lean#L1873) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 25 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L425) · [第 26 条 · 日数余量](条文补录003.lean#L1674) · [第 27 条 · 条件许可行为](条文补录902.lean#L428) · [第 28 条 · 日数余量](条文补录003.lean#L1687) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L929) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L443) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 32 条 · 按项核对明列禁止](条文补录9301.lean#L777) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L946) · [第 34 条 · 未满周岁](条文补录101.lean#L1885) · [第 35 条 · 分项禁止](条文补录302.lean#L1854) · [第 36 条 · 分项义务](条文补录302.lean#L1877) · [第 37 条 · 阶段义务](条文补录502.lean#L28) · [第 38 条 · 清单义务适用](条文补录2001.lean#L601) · [39](上海市道路交通管理条例.lean#L11) · [第 40 条 · 条件义务](条文补录403.lean#L1055) · [第 41 条 · 条件许可行为](条文补录902.lean#L441) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L1182) · [第 43 条 · 任一情形](条文补录003.lean#L1701) · [第 44 条 · 义务](行为规范005.lean#L867) · [第 45 条 · 义务](行为规范005.lean#L871) · [第 46 条 · 多项原则分项复核](条文补录5901.lean#L446) · [第 47 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L193) · [第 48 条 · 义务](行为规范005.lean#L875) · [第 49 条 · 政策表述与事项](条文补录1903.lean#L545) · [第 50 条 · 义务](行为规范005.lean#L879) · [第 51 条 · 条件许可行为](条文补录902.lean#L454) · [第 52 条 · 制度建设动作核对](条文补录7201.lean#L1226) · [第 53 条 · 单项政策用词核对](条文补录6401.lean#L257) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L1594) · [第 55 条 · 阶段义务](条文补录502.lean#L41) · [第 56 条 · 工作措施与目标分列核对](条文补录14820.lean#L126) · [第 57 条 · 鼓励事项](条文补录1502.lean#L1328) · [第 58 条 · 任一情形](条文补录003.lean#L1718) · [第 59 条 · 数量下限](条文补录101.lean#L1904) · [第 60 条 · 义务接收对象核对](条文补录2901.lean#L194) · [第 61 条 · 分句条件义务](条文补录603.lean#L105) · [第 62 条 · 阶段义务](条文补录502.lean#L54) · [第 63 条 · 条件许可行为](条文补录902.lean#L467) · [第 64 条 · 主体许可行为](条文补录902.lean#L480) · [第 65 条 · 同一义务下的连续要求记录](条文补录14802.lean#L28) · [第 66 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [第 67 条 · 会同办理](条文补录1202.lean#L1040) · [第 68 条 · 条件义务](条文补录403.lean#L1068) · [第 69 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 70 条 · 前件合读与履行义务](条文补录15302.lean#L1163) · [第 71 条 · 条件禁止](条文补录403.lean#L1081) · [第 72 条 · 有外部责任规定时转引](条文补录10501.lean#L411) · [第 73 条 · 罚款区间](条文补录003.lean#L1735) · [第 74 条 · 罚款区间](条文补录003.lean#L1749) · [第 75 条 · 罚款区间](条文补录003.lean#L1766) · [第 76 条 · 罚款区间](条文补录003.lean#L1786) · [第 77 条 · 罚款区间](数值规则.lean#L1897) · [第 78 条 · 罚款区间](条文补录003.lean#L1800) · [第 79 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L402) · [第 80 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L811) · [第 81 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L419) · [第 82 条 · 何时开始施行](条文补录14203.lean#L714) |
| [上海市遗体捐献条例](原文/上海市遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 3 条 · 地域和事项](条文补录303.lean#L74) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 5 条 · 受保护事项及适用前提](条文补录23201.lean#L71) · [第 6 条 · 职责分工事项](条文补录801.lean#L1811) · [第 7 条 · 配合职责核对](条文补录2801.lean#L1092) · [第 8 条 · 政策表述与事项](条文补录1903.lean#L573) · [第 9 条 · 分项义务](条文补录303.lean#L90) · [第 10 条 · 前件和对应事项之事后办理](条文补录19501.lean#L494) · [第 11 条 · 社会公开](条文补录1202.lean#L1092) · [第 12 条 · 条件禁止](条文补录403.lean#L1159) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L1048) · [第 14 条 · 可选决策程序](条文补录3101.lean#L1440) · [15](上海市遗体捐献条例.lean#L11) · [第 16 条 · 条件许可行为](条文补录902.lean#L493) · [第 17 条 · 阶段义务](条文补录502.lean#L80) · [第 18 条 · 阶段义务](条文补录502.lean#L93) · [第 19 条 · 及时办理](条文补录1202.lean#L1105) · [第 20 条 · 明列事项的承办核对](条文补录14813.lean#L12) · [第 21 条 · 义务](行为规范005.lean#L905) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 23 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L120) · [第 24 条 · 条件许可行为](条文补录902.lean#L506) · [第 25 条 · 同版引款前件](条文补录10201.lean#L84) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L623) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L1636) · [第 28 条 · 何时开始施行](条文补录14203.lean#L742) |
| [上海市野生动物保护条例](原文/上海市野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L173) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 加强工作](条文补录1701.lean#L1013) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L352) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L640) · [第 7 条 · 并列两项任务](条文补录1102.lean#L676) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1741) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L956) · [第 10 条 · 义务](行为规范005.lean#L912) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1760) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1221) · [第 13 条 · 义务](行为规范005.lean#L916) · [第 14 条 · 义务](行为规范005.lean#L920) · [第 15 条 · 周期办理](条文补录1202.lean#L1118) · [第 16 条 · 义务](行为规范005.lean#L924) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 18 条 · 并列三项任务](条文补录1102.lean#L689) · [第 19 条 · 条件义务](条文补录403.lean#L1172) · [第 20 条 · 分句条件义务](条文补录603.lean#L157) · [第 21 条 · 明示选择分句的行使与保留](条文补录30201.lean#L216) · [第 22 条 · 期限余量](数值规则.lean#L1938) · [第 23 条 · 条件义务](条文补录403.lean#L1185) · [第 24 条 · 条件义务](条文补录403.lean#L1198) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L515) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 27 条 · 会同办理](条文补录1202.lean#L1131) · [第 28 条 · 条件下的两项义务](条文补录603.lean#L170) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1779) · [30](上海市野生动物保护条例.lean#L11) · [第 31 条 · 义务](行为规范005.lean#L928) · [第 32 条 · 并列四项任务](条文补录1102.lean#L702) · [第 33 条 · 条件下的两项义务](条文补录603.lean#L183) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L866) · [第 35 条 · 罚款区间](条文补录003.lean#L1843) · [第 36 条 · 罚款区间](条文补录003.lean#L1857) · [第 37 条 · 何时开始施行](条文补录003.lean#L1871) |
| [上海市防汛条例](原文/上海市防汛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05) | 58 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L191) · [第 2 条 · 地域和事项](条文补录303.lean#L145) · [第 3 条 · 规定要求核对](条文补录1401.lean#L1378) · [第 4 条 · 义务](行为规范005.lean#L966) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L971) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 7 条 · 义务](行为规范005.lean#L970) · [第 8 条 · 登记备案要求](条文补录2401.lean#L401) · [第 9 条 · 义务和禁令分句分别核对](条文补录10301.lean#L188) · [第 10 条 · 规定要求核对](条文补录1401.lean#L1391) · [11](上海市防汛条例.lean#L11) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L1483) · [第 13 条 · 制定文件](条文补录1602.lean#L90) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L1286) · [第 15 条 · 列明范围的单向归入](条文补录19401.lean#L142) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L1299) · [第 17 条 · 分句条件义务](条文补录603.lean#L222) · [第 18 条 · 义务](行为规范005.lean#L974) · [第 19 条 · 分句条件义务](条文补录603.lean#L235) · [第 20 条 · 会同办理](条文补录1202.lean#L1144) · [第 21 条 · 条件义务](条文补录403.lean#L1250) · [第 22 条 · 分项禁止](条文补录303.lean#L161) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 24 条 · 条件义务](条文补录403.lean#L1263) · [第 25 条 · 标准规范核对](条文补录1401.lean#L1404) · [第 26 条 · 阶段义务](条文补录502.lean#L106) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [第 29 条 · 分句条件义务](条文补录603.lean#L248) · [第 30 条 · 立即办理](条文补录1202.lean#L1157) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L1065) · [第 32 条 · 结合因素核对](条文补录3801.lean#L306) · [33](上海市防汛条例.lean#L21) · [第 34 条 · 两项义务分句核对](条文补录4901.lean#L335) · [第 35 条 · 义务和义务分句分别核对](条文补录10301.lean#L204) · [第 36 条 · 义务](行为规范005.lean#L978) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L1852) · [第 38 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L130) · [第 39 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L334) · [第 40 条 · 及时办理](条文补录1202.lean#L1170) · [第 41 条 · 可选行为记录](条文补录9901.lean#L867) · [第 42 条 · 会同办理](条文补录1202.lean#L1183) · [第 43 条 · 义务](行为规范005.lean#L982) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L1253) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L1312) · [第 46 条 · 各级职责](条文补录701.lean#L1496) · [第 47 条 · 并列行动分别核对](条文补录6001.lean#L445) · [第 48 条 · 普遍禁止](条文补录701.lean#L1509) · [第 49 条 · 任一情形](条文补录003.lean#L1953) · [第 50 条 · 罚款区间](数值规则.lean#L1975) · [第 51 条 · 罚款区间](条文补录003.lean#L1971) · [第 52 条 · 罚款区间](条文补录003.lean#L1985) · [第 53 条 · 限期指令核对](条文补录2601.lean#L278) · [第 54 条 · 罚款区间](条文补录003.lean#L1998) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L143) · [第 56 条 · 首项核对列明范围](条文补录17501.lean#L348) · [第 57 条 · 条件授权分支核对](条文补录3701.lean#L1664) · [第 58 条 · 何时开始施行](条文补录14203.lean#L756) |
| [上海市集体合同条例](原文/上海市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L660) · [第 2 条 · 地域和事项](条文补录303.lean#L182) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 4 条 · 建立或设立事项](条文补录1602.lean#L103) · [第 5 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 6 条 · 数量下限](条文补录101.lean#L1923) · [第 7 条 · 比例下限](条文补录101.lean#L1934) · [第 8 条 · 前件和对应事项之事实前提](条文补录19501.lean#L512) · [第 9 条 · 分项义务](条文补录303.lean#L198) · [第 10 条 · 数量上限](条文补录101.lean#L1951) · [第 11 条 · 分项义务](条文补录303.lean#L218) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [13](上海市集体合同条例.lean#L11) · [第 14 条 · 按项核对可选方式](条文补录9301.lean#L794) · [第 15 条 · 日数余量](条文补录003.lean#L2011) · [第 16 条 · 分句条件义务](条文补录603.lean#L261) · [第 17 条 · 日数余量](条文补录003.lean#L2028) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L1082) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L1340) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L1678) · [第 21 条 · 条件下的义务与禁止](条文补录603.lean#L274) · [第 22 条 · 条件与行为同案核对](条文补录8201.lean#L131) · [第 23 条 · 日数余量](条文补录003.lean#L2048) · [第 24 条 · 可选行为记录](条文补录9901.lean#L886) · [第 25 条 · 适用语境与禁止行为](条文补录13801.lean#L1099) · [第 26 条 · 可选行为记录](条文补录9901.lean#L905) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1356) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L1372) · [第 31 条 · 期限余量](数值规则.lean#L1988) · [第 32 条 · 适用语境与禁止行为](条文补录13801.lean#L1116) · [第 33 条 · 工作措施与目标分列核对](条文补录10402.lean#L50) · [第 34 条 · 条件许可行为](条文补录902.lean#L532) · [第 35 条 · 并列行为核对](条文补录2301.lean#L1160) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L1692) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L449) · [第 38 条 · 同版引款前件](条文补录10201.lean#L102) · [第 39 条 · 条件与规范方向核对](条文补录7001.lean#L521) · [第 40 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 41 条 · 明示办理依据和办理记录](条文补录10901.lean#L675) · [第 42 条 · 何时开始施行](条文补录14203.lean#L770) |
| [上海市非物质文化遗产保护条例](原文/上海市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1766) · [第 2 条 · 地域和事项](条文补录303.lean#L273) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L1522) · [第 4 条 · 直接负责事项](条文补录801.lean#L1856) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L1325) · [第 6 条 · 工作措施与目标分列核对](条文补录10402.lean#L69) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L692) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L295) · [第 9 条 · 并列两项任务](条文补录1102.lean#L728) · [第 10 条 · 并列义务](条文补录403.lean#L1328) · [第 11 条 · 并列行为核对](条文补录2301.lean#L1174) · [第 12 条 · 义务](行为规范005.lean#L1024) · [第 13 条 · 制定文件](条文补录1602.lean#L129) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L1208) · [第 15 条 · 并列原则核对](条文补录1401.lean#L1443) · [第 16 条 · 期限余量](数值规则.lean#L2019) · [第 17 条 · 登记备案要求](条文补录2401.lean#L414) · [第 18 条 · 层级履行核对](条文补录4701.lean#L493) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 20 条 · 可选手段及所属事项核对](条文补录9001.lean#L311) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L551) · [第 22 条 · 政策表述与事项](条文补录1903.lean#L587) · [第 23 条 · 层级履行核对](条文补录4701.lean#L508) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L1468) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 26 条 · 政策表述与事项](条文补录1903.lean#L601) · [27](上海市非物质文化遗产保护条例.lean#L11) · [第 28 条 · 分项义务](条文补录303.lean#L289) · [第 29 条 · 逐项权利行使核对](条文补录7901.lean#L253) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L1706) · [第 31 条 · 政策表述与资格](条文补录1903.lean#L615) · [第 32 条 · 逐项权利行使核对](条文补录7901.lean#L270) · [第 33 条 · 组织活动](条文补录1701.lean#L1039) · [第 34 条 · 鼓励与支持事项](条文补录1502.lean#L1370) · [第 35 条 · 义务](行为规范005.lean#L1028) · [第 36 条 · 两项政策用词核对](条文补录6401.lean#L314) · [第 37 条 · 按参照援引核对办理](条文补录9401.lean#L696) · [第 38 条 · 当时履责分支核对](条文补录3701.lean#L1720) · [第 39 条 · 层级履行核对](条文补录4701.lean#L523) · [第 40 条 · 义务](行为规范005.lean#L1032) · [第 41 条 · 建立与健全事项](条文补录1602.lean#L142) · [第 42 条 · 政策表述与事项](条文补录1903.lean#L629) · [第 43 条 · 层级履行核对](条文补录4701.lean#L538) · [第 44 条 · 并列义务](条文补录403.lean#L1341) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L468) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 47 条 · 何时开始施行](条文补录14203.lean#L798) |
| [上海市音像制品管理条例](原文/上海市音像制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1781) · [第 2 条 · 地域和事项](条文补录303.lean#L310) · [第 3 条 · 鼓励事项](条文补录1502.lean#L1384) · [第 4 条 · 工作措施与目标分列核对](条文补录10402.lean#L88) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L1256) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L368) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L385) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L368) · [第 9 条 · 分项义务](条文补录303.lean#L326) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1872) · [第 11 条 · 条件义务](条文补录403.lean#L1354) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L963) · [第 14 条 · 主体许可行为](条文补录902.lean#L571) · [第 15 条 · 义务](行为规范005.lean#L1039) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L1392) · [第 17 条 · 义务](行为规范005.lean#L1043) · [第 18 条 · 禁止](行为规范005.lean#L1047) · [第 19 条 · 义务](行为规范005.lean#L1051) · [第 20 条 · 条件义务](条文补录403.lean#L1367) · [第 21 条 · 并列义务](条文补录403.lean#L1380) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 23 条 · 条件下的两项义务](条文补录603.lean#L313) · [24](上海市音像制品管理条例.lean#L11) · [第 25 条 · 依指定依据办理](条文补录1202.lean#L1196) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 27 条 · 主体许可行为](条文补录902.lean#L584) · [第 28 条 · 义务限定核对·接收方](条文补录10001.lean#L537) · [第 29 条 · 列举条件择一核对](条文补录4201.lean#L431) · [第 30 条 · 前件合读与禁止行为](条文补录15302.lean#L1307) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L1209) · [第 32 条 · 明列经办方与办理记录](条文补录12401.lean#L192) · [第 33 条 · 阶段义务](条文补录502.lean#L119) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L1892) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L346) · [第 36 条 · 处罚条件及认定核对](条文补录13701.lean#L641) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L536) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L182) · [39](上海市音像制品管理条例.lean#L43) · [第 40 条 · 何时开始施行](条文补录14203.lean#L812) |
| [上海市预防未成年人犯罪条例](原文/上海市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296) | 60 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 地域和事项](条文补录303.lean#L387) · [第 3 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 4 条 · 分项义务](条文补录303.lean#L403) · [第 5 条 · 直接负责事项](条文补录801.lean#L1871) · [第 6 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L107) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L1271) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L1286) · [第 9 条 · 明确转引的办理依据及事项](条文补录21601.lean#L90) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1798) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L372) · [第 12 条 · 逐年办理](条文补录1202.lean#L1261) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L1247) · [第 14 条 · 加强工作](条文补录1701.lean#L1052) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 16 条 · 并列两项任务](条文补录1102.lean#L767) · [17](上海市预防未成年人犯罪条例.lean#L11) · [第 18 条 · 鼓励与支持事项](条文补录1502.lean#L1398) · [第 19 条 · 分句条件义务](条文补录603.lean#L365) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L657) · [第 22 条 · 鼓励事项](条文补录1502.lean#L1412) · [第 23 条 · 义务](行为规范005.lean#L1065) · [第 24 条 · 明示途径核对](条文补录2701.lean#L1403) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1343) · [第 26 条 · 村居委员会职责](条文补录701.lean#L1535) · [第 27 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 28 条 · 政策表述与事项](条文补录1903.lean#L643) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L980) · [第 31 条 · 条件义务](条文补录403.lean#L1406) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L1131) · [第 33 条 · 分句条件义务](条文补录603.lean#L378) · [34](上海市预防未成年人犯罪条例.lean#L40) · [第 35 条 · 及时办理](条文补录1202.lean#L1274) · [第 36 条 · 分句条件义务](条文补录603.lean#L391) · [第 37 条 · 及时办理](条文补录1202.lean#L1287) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L369) · [第 39 条 · 条件义务](条文补录403.lean#L1419) · [第 40 条 · 可选办理方式](条文补录3101.lean#L1482) · [第 41 条 · 义务](行为规范005.lean#L1069) · [第 42 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L879) · [第 43 条 · 并列两项任务](条文补录1102.lean#L780) · [第 44 条 · 依指定依据办理](条文补录1202.lean#L1300) · [第 45 条 · 地方治理明确措施的记录](条文补录21101.lean#L734) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L997) · [第 47 条 · 义务](行为规范005.lean#L1073) · [第 48 条 · 层级履行核对](条文补录14812.lean#L13) · [第 49 条 · 义务](行为规范005.lean#L1077) · [第 50 条 · 适用语境与履行义务](条文补录14601.lean#L45) · [第 51 条 · 完整引文语境下的选择办理](条文补录17801.lean#L461) · [第 52 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L436) · [第 53 条 · 加强工作](条文补录1701.lean#L1065) · [第 54 条 · 机构身份与应办事项记录](条文补录14818.lean#L10) · [第 55 条 · 义务](行为规范005.lean#L1081) · [第 56 条 · 有外部责任规定时转引](条文补录10501.lean#L506) · [第 57 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L407) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L874) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 60 条 · 何时开始施行](条文补录14203.lean#L840) |
| [上海市高等教育促进条例](原文/上海市高等教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88) | 52 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L119) · [第 2 条 · 地域和事项](条文补录303.lean#L576) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1912) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L1147) · [第 5 条 · 义务](行为规范006.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L1931) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1932) · [第 8 条 · 办理程度核对](条文补录2501.lean#L975) · [第 9 条 · 义务](行为规范006.lean#L16) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L714) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L341) · [第 13 条 · 义务](行为规范006.lean#L20) · [第 14 条 · 并列六项任务](条文补录1102.lean#L832) · [第 15 条 · 义务](行为规范006.lean#L24) · [第 16 条 · 义务](行为规范006.lean#L28) · [第 17 条 · 并列两项任务](条文补录1102.lean#L845) · [第 18 条 · 义务](行为规范006.lean#L32) · [第 19 条 · 义务](行为规范006.lean#L36) · [第 20 条 · 义务](行为规范006.lean#L40) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L1422) · [第 22 条 · 阶段义务](条文补录502.lean#L145) · [23](上海市高等教育促进条例.lean#L11) · [第 24 条 · 制定文件](条文补录1602.lean#L181) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 26 条 · 并列行为核对](条文补录2301.lean#L1202) · [第 27 条 · 并列两项任务](条文补录1102.lean#L858) · [第 28 条 · 并列三项任务](条文补录1102.lean#L871) · [第 29 条 · 政策表述与事项](条文补录1903.lean#L713) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L1390) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L1301) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1468) · [第 33 条 · 鼓励事项](条文补录1502.lean#L1482) · [第 34 条 · 政策表述与事项](条文补录1903.lean#L727) · [第 35 条 · 政策表述与事项](条文补录1903.lean#L741) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1496) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L1403) · [第 38 条 · 义务](行为规范006.lean#L44) · [第 39 条 · 制定编制主体](条文补录2201.lean#L1273) · [第 40 条 · 政策表述与事项](条文补录1903.lean#L755) · [第 41 条 · 制定编制主体](条文补录2201.lean#L1286) · [第 42 条 · 义务](行为规范006.lean#L48) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L1416) · [第 44 条 · 义务](行为规范006.lean#L52) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1627) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1817) · [第 47 条 · 政策表述与事项](条文补录1903.lean#L769) · [第 48 条 · 义务](行为规范006.lean#L56) · [第 49 条 · 并列三项任务](条文补录1102.lean#L884) · [第 50 条 · 有外部责任规定时转引](条文补录10501.lean#L525) · [51](上海市高等教育促进条例.lean#L39) · [第 52 条 · 何时开始施行](条文补录14203.lean#L882) |
| [上海市黄浦江苏州河滨水公共空间条例](原文/上海市黄浦江苏州河滨水公共空间条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5) | 59 | [1](上海市黄浦江苏州河滨水公共空间条例.lean#L11) · [第 2 条 · 决定审批主体](条文补录2201.lean#L1299) · [3](上海市黄浦江苏州河滨水公共空间条例.lean#L32) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L1316) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L913) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L1098) · [第 9 条 · 义务](行为规范006.lean#L63) · [第 10 条 · 义务](行为规范006.lean#L67) · [11](上海市黄浦江苏州河滨水公共空间条例.lean#L54) · [第 12 条 · 工作措施与目标分列核对](条文补录10402.lean#L107) · [第 13 条 · 并列行为核对](条文补录2301.lean#L1216) · [第 14 条 · 义务](行为规范006.lean#L71) · [第 15 条 · 制度建设动作核对](条文补录7201.lean#L1331) · [第 16 条 · 义务](行为规范006.lean#L75) · [第 17 条 · 义务](行为规范006.lean#L79) · [第 18 条 · 事后授权分支核对](条文补录3701.lean#L1748) · [第 19 条 · 义务](行为规范006.lean#L83) · [第 20 条 · 规定要求核对](条文补录1401.lean#L1508) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L1420) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L1436) · [第 23 条 · 义务](行为规范006.lean#L87) · [第 24 条 · 政策表述与事项](条文补录1903.lean#L783) · [第 25 条 · 义务](行为规范006.lean#L91) · [第 26 条 · 可选办理依据核对](条文补录6301.lean#L298) · [第 27 条 · 义务](行为规范006.lean#L95) · [第 28 条 · 加强工作](条文补录1701.lean#L1078) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L1273) · [第 30 条 · 可选行为记录](条文补录9901.lean#L924) · [第 31 条 · 义务](行为规范006.lean#L99) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L356) · [第 33 条 · 规定要求核对](条文补录1401.lean#L1521) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [第 36 条 · 义务](行为规范006.lean#L103) · [第 37 条 · 规定要求核对](条文补录1401.lean#L1534) · [第 38 条 · 分句条件义务](条文补录603.lean#L482) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1646) · [第 40 条 · 加强工作](条文补录1701.lean#L1091) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L1165) · [第 42 条 · 条件义务](条文补录403.lean#L1510) · [第 43 条 · 可选行为记录](条文补录9901.lean#L943) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L1416) · [第 45 条 · 条件下的两项义务](条文补录603.lean#L495) · [第 46 条 · 条件下的两项义务](条文补录603.lean#L508) · [第 47 条 · 条件义务](条文补录403.lean#L1523) · [第 48 条 · 禁止行为](条文补录003.lean#L2528) · [第 49 条 · 阶段义务](条文补录502.lean#L158) · [第 50 条 · 政策表述与事项](条文补录1903.lean#L797) · [第 51 条 · 义务](行为规范006.lean#L107) · [第 52 条 · 义务](行为规范006.lean#L111) · [第 53 条 · 单位及个人监督权核对](条文补录4001.lean#L131) · [第 54 条 · 办理程度核对](条文补录2501.lean#L988) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L911) · [第 56 条 · 罚款区间](条文补录003.lean#L2549) · [第 57 条 · 罚款区间](数值规则.lean#L2076) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L222) · [第 59 条 · 何时开始施行](条文补录003.lean#L2562) |
| [上海市鼓励引进技术的吸收与创新规定](原文/上海市鼓励引进技术的吸收与创新规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1826) · [2](上海市鼓励引进技术的吸收与创新规定.lean#L55) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L571) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L1150) · [第 5 条 · 直接负责事项](条文补录801.lean#L1946) · [第 6 条 · 适用语境与选择办理](条文补录13801.lean#L1167) · [第 7 条 · 政策表述与事项](条文补录1903.lean#L811) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L1286) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L1299) · [10](上海市鼓励引进技术的吸收与创新规定.lean#L11) · [第 11 条 · 条件许可行为](条文补录902.lean#L623) · [12](上海市鼓励引进技术的吸收与创新规定.lean#L26) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L1762) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L715) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L222) · [第 16 条 · 条件许可行为](条文补录902.lean#L636) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L233) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L236) · [第 19 条 · 条件许可行为](条文补录902.lean#L649) · [第 20 条 · 履行方式限定核对](条文补录6201.lean#L154) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L1437) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L1496) · [第 23 条 · 并列行为核对](条文补录2301.lean#L1230) · [第 24 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 25 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L1452) · [第 27 条 · 何时开始施行](条文补录14203.lean#L896) |
| [中国（上海）自由贸易试验区临港新片区条例](原文/中国（上海）自由贸易试验区临港新片区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b) | 55 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L317) · [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L1452) · [第 3 条 · 并列义务](条文补录403.lean#L1588) · [第 4 条 · 条件履责分支核对](条文补录3701.lean#L1776) · [第 5 条 · 工作措施与目标分列核对](条文补录10402.lean#L126) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1836) · [第 7 条 · 配合职责核对](条文补录2801.lean#L1157) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L930) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1665) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L1312) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L1442) · [第 12 条 · 两项措施逐项核对](条文补录10402.lean#L145) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L1325) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L1338) · [第 15 条 · 条件许可行为](条文补录902.lean#L662) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L709) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L1972) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L1467) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L734) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L1351) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L1482) · [第 22 条 · 支持事项](条文补录1502.lean#L1510) · [第 23 条 · 鼓励事项](条文补录1502.lean#L1524) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L1364) · [第 25 条 · 义务](行为规范006.lean#L141) · [第 26 条 · 条件许可行为](条文补录902.lean#L675) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L1377) · [第 28 条 · 主体许可行为](条文补录902.lean#L688) · [第 29 条 · 主体许可行为](条文补录902.lean#L701) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L1390) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L1403) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1684) · [第 33 条 · 行动与明示依据核对](条文补录2501.lean#L1001) · [第 34 条 · 政策表述与事项](条文补录1903.lean#L825) · [第 35 条 · 政策表述与事项](条文补录1903.lean#L839) · [第 36 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L239) · [第 37 条 · 政策表述与事项](条文补录1903.lean#L853) · [第 38 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L94) · [第 39 条 · 条件许可行为](条文补录902.lean#L714) · [第 40 条 · 可选行为记录](条文补录9901.lean#L962) · [第 41 条 · 数量下限](条文补录101.lean#L2044) · [第 42 条 · 完整前件与排除分支](条文补录13201.lean#L232) · [第 43 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L240) · [第 44 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L180) · [第 45 条 · 政策表述与事项](条文补录1903.lean#L867) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L461) · [第 47 条 · 政策表述与事项](条文补录1903.lean#L881) · [第 48 条 · 会同职责核对](条文补录2801.lean#L1170) · [第 49 条 · 主体许可行为](条文补录902.lean#L727) · [第 50 条 · 加强工作力度核对](条文补录2801.lean#L1183) · [第 51 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1703) · [第 52 条 · 条件许可行为](条文补录902.lean#L740) · [53](中国（上海）自由贸易试验区临港新片区条例.lean#L11) · [第 54 条 · 前件合读与选择办理](条文补录15302.lean#L1415) · [第 55 条 · 何时开始施行](条文补录14401.lean#L154) |
| [中国（上海）自由贸易试验区条例](原文/中国（上海）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad) | 69 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L335) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L53) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L1183) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L390) · [5](中国（上海）自由贸易试验区条例.lean#L11) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L1202) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1722) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1741) · [第 9 条 · 明示办理主体与职责范围](条文补录27201.lean#L72) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L409) · [第 11 条 · 工作措施与目标分列核对](条文补录10402.lean#L164) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L1992) · [13](中国（上海）自由贸易试验区条例.lean#L27) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L1416) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L411) · [第 16 条 · 可选行为记录](条文补录9901.lean#L981) · [第 17 条 · 工作措施与目标分列核对](条文补录10402.lean#L183) · [第 18 条 · 明确转引的办理依据及事项](条文补录21601.lean#L106) · [第 19 条 · 可选办理方式](条文补录15003.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L1429) · [第 21 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L197) · [第 22 条 · 支持事项](条文补录1502.lean#L1538) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L432) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L521) · [第 25 条 · 支持事项](条文补录1502.lean#L1552) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L845) · [第 27 条 · 支持事项](条文补录1502.lean#L1566) · [第 28 条 · 工作措施与目标分列核对](条文补录10402.lean#L202) · [第 29 条 · 工作措施与目标分列核对](条文补录10402.lean#L221) · [第 30 条 · 工作措施与目标分列核对](条文补录10402.lean#L240) · [第 31 条 · 地方治理明确措施的记录](条文补录21101.lean#L753) · [第 32 条 · 政策表述与事项](条文补录1903.lean#L895) · [第 33 条 · 工作措施与目标分列核对](条文补录10402.lean#L259) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L1497) · [第 35 条 · 鼓励事项](条文补录1502.lean#L1580) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L1512) · [第 37 条 · 政策表述与事项](条文补录1903.lean#L909) · [第 38 条 · 条件许可行为](条文补录902.lean#L753) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1760) · [第 40 条 · 政策表述与事项](条文补录1903.lean#L923) · [41](中国（上海）自由贸易试验区条例.lean#L54) · [第 42 条 · 政策表述与事项](条文补录1903.lean#L937) · [第 43 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L51) · [第 44 条 · 政策表述与事项](条文补录1903.lean#L951) · [45](中国（上海）自由贸易试验区条例.lean#L66) · [第 46 条 · 推进职责核对](条文补录2801.lean#L1196) · [第 47 条 · 工作措施与目标分列核对](条文补录10402.lean#L278) · [第 48 条 · 鼓励事项](条文补录1502.lean#L1594) · [第 49 条 · 政策表述与事项](条文补录1903.lean#L965) · [第 50 条 · 工作措施与目标分列核对](条文补录10402.lean#L297) · [第 51 条 · 政策表述与事项](条文补录1903.lean#L979) · [第 52 条 · 政策表述与事项](条文补录1903.lean#L993) · [第 53 条 · 按明文援引核对办理](条文补录9401.lean#L753) · [第 54 条 · 工作措施与目标分列核对](条文补录10402.lean#L316) · [第 55 条 · 会同机构与办理环节](条文补录7501.lean#L236) · [第 56 条 · 工作措施与目标分列核对](条文补录10402.lean#L335) · [第 57 条 · 政策表述与事项](条文补录1903.lean#L1007) · [第 58 条 · 两项措施逐项核对](条文补录10402.lean#L354) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L772) · [第 60 条 · 分句条件义务](条文补录603.lean#L612) · [第 61 条 · 支持事项](条文补录1502.lean#L1608) · [第 62 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1779) · [第 63 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L214) · [第 64 条 · 制度建立健全的事项与责任范围](条文补录25201.lean#L12) · [第 65 条 · 条件义务](条文补录403.lean#L1601) · [第 66 条 · 政策表述与事项](条文补录1903.lean#L1021) · [第 67 条 · 政策表述与事项](条文补录1903.lean#L1035) · [第 68 条 · 另有规定转致核对](条文补录3301.lean#L264) · [第 69 条 · 何时开始施行](条文补录14401.lean#L168) |
| [上海口岸服务条例](原文/上海口岸服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 及时办理](条文补录1201.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 并列三项任务](条文补录1101.lean#L13) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 会同办理](条文补录1201.lean#L26) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 配合职责核对](条文补录2801.lean#L13) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 23 条 · 加强工作](条文补录1701.lean#L12) · [第 24 条 · 会同职责核对](条文补录2801.lean#L26) · [第 25 条 · 协同职责核对](条文补录2801.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 27 条 · 义务](行为规范001.lean#L28) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L14) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 何时开始施行](条文补录14202.lean#L14) |
| [上海市专利保护条例](原文/上海市专利保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 义务](行为规范001.lean#L46) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L50) · [第 6 条 · 主体权利行使](条文补录901.lean#L77) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 条件权利行使](条文补录901.lean#L90) · [第 13 条 · 义务](行为规范001.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L58) · [第 15 条 · 普遍禁止](条文补录701.lean#L14) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 17 条 · 全部条件](条文补录001.lean#L47) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 期限余量](数值规则.lean#L42) · [第 20 条 · 日数余量](条文补录001.lean#L64) · [第 21 条 · 条件许可行为](条文补录901.lean#L103) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 28 条 · 同版引款前件](条文补录10201.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L78) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L91) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 33 条 · 任一情形](条文补录001.lean#L104) · [第 34 条 · 何时开始施行](条文补录14202.lean#L42) |
| [上海市人民代表大会关于代表建议、批评和意见的规定](原文/上海市人民代表大会关于代表建议、批评和意见的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 过半数](条文补录101.lean#L114) · [第 5 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L294) · [第 7 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 8 条 · 后续时点下的可选路径记录](条文补录12301.lean#L13) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 10 条 · 条件许可行为](条文补录901.lean#L155) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 12 条 · 工作日数余量](条文补录001.lean#L191) · [第 13 条 · 主体许可行为](条文补录901.lean#L168) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 期限余量](数值规则.lean#L86) · [第 16 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L298) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 20 条 · 义务](行为规范001.lean#L302) · [第 21 条 · 分句条件义务](条文补录601.lean#L105) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 分句条件义务](条文补录601.lean#L118) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 25 条 · 义务](行为规范001.lean#L306) · [第 26 条 · 义务](行为规范001.lean#L310) · [第 27 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 29 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 30 条 · 何时开始施行](条文补录14202.lean#L126) |
| [上海市体育发展条例](原文/上海市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 11 条 · 并列两项任务](条文补录1101.lean#L351) · [第 12 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 14 条 · 义务](行为规范001.lean#L512) · [第 15 条 · 协同职责核对](条文补录2801.lean#L117) · [第 16 条 · 义务](行为规范001.lean#L516) · [第 17 条 · 义务](行为规范001.lean#L520) · [第 18 条 · 义务](行为规范001.lean#L524) · [第 19 条 · 义务](行为规范001.lean#L528) · [第 20 条 · 义务](行为规范001.lean#L532) · [第 21 条 · 并列四项任务](条文补录1101.lean#L364) · [第 22 条 · 并列两项任务](条文补录1101.lean#L377) · [第 23 条 · 义务](行为规范001.lean#L536) · [第 24 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L540) · [第 26 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 28 条 · 直接负责事项](条文补录801.lean#L191) · [第 29 条 · 并列三项任务](条文补录1101.lean#L390) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 31 条 · 许可条件与方式](条文补录2101.lean#L181) · [第 32 条 · 义务](行为规范001.lean#L544) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 34 条 · 明示途径核对](条文补录2701.lean#L129) · [第 35 条 · 并列五项任务](条文补录1101.lean#L403) · [第 36 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 37 条 · 职责分工事项](条文补录801.lean#L206) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 39 条 · 义务](行为规范001.lean#L548) · [第 40 条 · 义务](行为规范001.lean#L552) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 42 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 44 条 · 阶段义务](条文补录501.lean#L301) · [第 45 条 · 义务](行为规范001.lean#L556) · [第 46 条 · 两项禁止](条文补录601.lean#L352) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 48 条 · 义务](行为规范001.lean#L560) · [第 49 条 · 鼓励事项](条文补录1501.lean#L264) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 51 条 · 法律法规转致](条文补录1001.lean#L169) · [第 52 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 53 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 54 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 56 条 · 义务](行为规范001.lean#L564) · [第 57 条 · 义务](行为规范001.lean#L568) · [第 58 条 · 义务](行为规范001.lean#L572) · [第 59 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 60 条 · 工作日数余量](条文补录001.lean#L915) · [第 61 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 62 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 63 条 · 并列四项任务](条文补录1101.lean#L416) · [第 64 条 · 并列三项任务](条文补录1101.lean#L429) · [第 65 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 66 条 · 罚款区间](数值规则.lean#L237) · [第 67 条 · 罚款区间](条文补录001.lean#L930) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 69 条 · 何时开始施行](条文补录001.lean#L944) |
| [上海市供水管理条例](原文/上海市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L484) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 8 条 · 办理管理主体](条文补录2201.lean#L142) · [第 9 条 · 义务](行为规范001.lean#L579) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [第 12 条 · 任一情形](条文补录001.lean#L957) · [第 13 条 · 会同办理](条文补录1201.lean#L325) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 15 条 · 义务](行为规范001.lean#L583) · [第 16 条 · 阶段义务](条文补录501.lean#L314) · [第 17 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 20 条 · 禁止](行为规范001.lean#L587) · [第 21 条 · 义务](行为规范001.lean#L591) · [第 22 条 · 义务](行为规范001.lean#L595) · [第 23 条 · 义务](行为规范001.lean#L599) · [第 24 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L391) · [第 27 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 29 条 · 并列义务](条文补录401.lean#L691) · [第 30 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 31 条 · 禁止行为](条文补录001.lean#L976) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 34 条 · 会同办理](条文补录1201.lean#L338) · [第 35 条 · 义务](行为规范001.lean#L603) · [第 36 条 · 罚款区间](数值规则.lean#L250) · [第 37 条 · 罚款区间](条文补录001.lean#L992) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 39 条 · 单独分句中的选择办理](条文补录16401.lean#L83) · [第 40 条 · 罚款区间](条文补录001.lean#L1012) · [第 41 条 · 罚款区间](条文补录001.lean#L1031) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 43 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 45 条 · 条件授权分支核对](条文补录3701.lean#L376) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 47 条 · 制定编制主体](条文补录2201.lean#L155) · [第 48 条 · 何时开始施行](条文补录14202.lean#L314) |
| [上海市供用电条例](原文/上海市供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L500) · [第 3 条 · 义务](行为规范001.lean#L610) · [第 4 条 · 义务](行为规范001.lean#L614) · [第 5 条 · 并列原则核对](条文补录1401.lean#L65) · [第 6 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L221) · [第 7 条 · 义务](行为规范001.lean#L618) · [第 8 条 · 条件禁止](条文补录401.lean#L704) · [第 9 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 10 条 · 另有约定援引核对](条文补录8001.lean#L146) · [第 11 条 · 标准规范核对](条文补录1401.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L622) · [第 13 条 · 义务](行为规范001.lean#L626) · [第 14 条 · 义务](行为规范001.lean#L630) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 16 条 · 列举情形之一](条文补录301.lean#L516) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 20 条 · 条件义务](条文补录401.lean#L730) · [第 21 条 · 义务](行为规范001.lean#L634) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 24 条 · 办理管理主体](条文补录2201.lean#L168) · [第 25 条 · 工作日数余量](条文补录001.lean#L1048) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 27 条 · 工作日数余量](条文补录001.lean#L1063) · [第 28 条 · 普遍禁止](条文补录701.lean#L118) · [第 29 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L638) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 33 条 · 条件义务](条文补录401.lean#L743) · [第 34 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 35 条 · 分项禁止](条文补录301.lean#L543) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 37 条 · 罚款区间](条文补录001.lean#L1078) · [第 38 条 · 罚款区间](条文补录001.lean#L1094) · [第 39 条 · 罚款区间](数值规则.lean#L266) · [第 40 条 · 罚款区间](条文补录001.lean#L1107) · [第 41 条 · 任一情形](条文补录001.lean#L1120) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 43 条 · 何时开始施行](条文补录14202.lean#L328) |
| [上海市促进电子商务发展规定](原文/上海市促进电子商务发展规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e) | 22 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L656) · [第 3 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L165) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L789) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L131) · [第 13 条 · 推进职责核对](条文补录2801.lean#L208) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 15 条 · 数量下限](条文补录101.lean#L484) · [第 16 条 · 分句条件禁止](条文补录601.lean#L469) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 19 条 · 条件许可行为](条文补录901.lean#L402) · [第 20 条 · 罚款区间](数值规则.lean#L293) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 22 条 · 何时开始施行](条文补录14202.lean#L398) |
| [上海市保护电力设施和维护用电秩序规定](原文/上海市保护电力设施和维护用电秩序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L739) · [第 3 条 · 义务](行为规范001.lean#L856) · [第 4 条 · 职责分工事项](条文补录801.lean#L296) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L285) · [第 6 条 · 义务](行为规范001.lean#L860) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 8 条 · 义务](行为规范001.lean#L864) · [第 9 条 · 条件义务](条文补录401.lean#L860) · [第 10 条 · 禁止行为](条文补录001.lean#L1150) · [第 11 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 12 条 · 禁止行为](条文补录001.lean#L1168) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 14 条 · 规划方案核对](条文补录1401.lean#L117) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 16 条 · 条件义务](条文补录401.lean#L873) · [第 17 条 · 阶段义务](条文补录501.lean#L353) · [第 18 条 · 罚款区间](数值规则.lean#L309) · [第 19 条 · 罚款区间](条文补录001.lean#L1185) · [第 20 条 · 罚款区间](条文补录001.lean#L1200) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 22 条 · 何时开始施行](条文补录14202.lean#L482) |
| [上海市公共图书馆条例](原文/上海市公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L852) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 4 条 · 各级职责](条文补录701.lean#L196) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L658) · [第 7 条 · 并列五项任务](条文补录1101.lean#L598) · [第 8 条 · 鼓励事项](条文补录1501.lean#L600) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 10 条 · 清单职责适用](条文补录2001.lean#L83) · [第 11 条 · 鼓励事项](条文补录1501.lean#L614) · [第 12 条 · 规定要求核对](条文补录1401.lean#L130) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 15 条 · 标准规范核对](条文补录1401.lean#L143) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 17 条 · 期限余量](数值规则.lean#L336) · [第 18 条 · 鼓励事项](条文补录1501.lean#L628) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 20 条 · 分句条件义务](条文补录601.lean#L612) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 23 条 · 标准规范核对](条文补录1401.lean#L156) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 27 条 · 主体许可行为](条文补录901.lean#L428) · [第 28 条 · 条件义务](条文补录401.lean#L925) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L1259) · [第 30 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 34 条 · 鼓励事项](条文补录1501.lean#L642) · [第 35 条 · 鼓励事项](条文补录1501.lean#L656) · [第 36 条 · 义务](行为规范001.lean#L921) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 38 条 · 何时开始施行](条文补录001.lean#L1326) |
| [上海市农村集体资产监督管理条例](原文/上海市农村集体资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L1022) · [第 3 条 · 义务](行为规范002.lean#L95) · [第 4 条 · 义务](行为规范002.lean#L99) · [第 5 条 · 义务](行为规范002.lean#L103) · [第 6 条 · 普遍禁止](条文补录701.lean#L339) · [第 7 条 · 加强工作](条文补录1701.lean#L233) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 11 条 · 可选行为记录](条文补录9901.lean#L316) · [第 12 条 · 办理管理主体](条文补录2201.lean#L246) · [第 13 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 14 条 · 并列行为核对](条文补录2301.lean#L138) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L233) · [第 16 条 · 比例下限](条文补录101.lean#L674) · [第 17 条 · 数量上限](条文补录101.lean#L689) · [第 18 条 · 数量上限](条文补录101.lean#L708) · [第 19 条 · 义务](行为规范002.lean#L107) · [第 20 条 · 义务](行为规范002.lean#L111) · [第 21 条 · 条件义务](条文补录401.lean#L1120) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 23 条 · 义务](行为规范002.lean#L115) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 28 条 · 列举情形之一](条文补录301.lean#L1040) · [第 29 条 · 义务](行为规范002.lean#L119) · [第 30 条 · 分句条件义务](条文补录601.lean#L768) · [第 31 条 · 可选办理方式](条文补录3101.lean#L586) · [第 32 条 · 义务](行为规范002.lean#L123) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 34 条 · 义务](行为规范002.lean#L127) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 36 条 · 期限余量](数值规则.lean#L430) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L546) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L530) · [第 40 条 · 条件许可行为](条文补录901.lean#L519) · [第 41 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 42 条 · 何时开始施行](条文补录14202.lean#L608) |
| [上海市出版物发行管理条例](原文/上海市出版物发行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 4 条 · 职责分工事项](条文补录801.lean#L401) · [第 5 条 · 义务](行为规范002.lean#L134) · [第 6 条 · 条件义务](条文补录401.lean#L1133) · [第 7 条 · 全部条件](条文补录001.lean#L1881) · [第 8 条 · 全部条件](条文补录001.lean#L1898) · [第 9 条 · 条件义务](条文补录401.lean#L1146) · [第 10 条 · 期限余量](数值规则.lean#L444) · [第 11 条 · 条件义务](条文补录401.lean#L1159) · [第 12 条 · 工作日数余量](条文补录001.lean#L1914) · [第 13 条 · 义务](行为规范002.lean#L138) · [第 14 条 · 日数余量](条文补录001.lean#L1928) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 16 条 · 条件义务](条文补录401.lean#L1172) · [第 17 条 · 禁止](行为规范002.lean#L142) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 20 条 · 并列主体禁令核对](条文补录14822.lean#L11) · [第 21 条 · 当时授权分支核对](条文补录3701.lean#L544) · [第 22 条 · 倍数罚款](条文补录101.lean#L726) · [第 23 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L558) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 27 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 28 条 · 何时开始施行](条文补录14202.lean#L622) |
| [上海市历史风貌区和优秀历史建筑保护条例](原文/上海市历史风貌区和优秀历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L461) · [第 4 条 · 并列原则核对](条文补录1401.lean#L338) · [第 5 条 · 及时办理](条文补录1201.lean#L819) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L301) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L684) · [第 9 条 · 可选行为记录](条文补录9901.lean#L373) · [第 10 条 · 任一情形](条文补录001.lean#L2232) · [第 11 条 · 阶段义务](条文补录501.lean#L535) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L273) · [第 14 条 · 后续时点下的可选路径记录](条文补录12301.lean#L30) · [第 15 条 · 并列行为核对](条文补录2301.lean#L194) · [第 16 条 · 分项义务](条文补录301.lean#L1300) · [第 17 条 · 条件义务](条文补录401.lean#L1419) · [第 18 条 · 可选办理方式](条文补录3101.lean#L796) · [第 19 条 · 阶段义务](条文补录501.lean#L548) · [第 20 条 · 条件义务](条文补录401.lean#L1432) · [第 21 条 · 条件义务](条文补录401.lean#L1445) · [第 22 条 · 规定要求核对](条文补录1401.lean#L351) · [第 23 条 · 制定编制主体](条文补录2201.lean#L298) · [第 24 条 · 阶段义务](条文补录501.lean#L561) · [第 25 条 · 义务](行为规范002.lean#L299) · [第 26 条 · 阶段义务](条文补录501.lean#L574) · [第 27 条 · 条件义务](条文补录401.lean#L1458) · [第 28 条 · 会同办理](条文补录1201.lean#L832) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 30 条 · 清单义务适用](条文补录2001.lean#L181) · [第 31 条 · 义务](行为规范002.lean#L303) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 33 条 · 义务](行为规范002.lean#L307) · [第 34 条 · 协调关系核对](条文补录2701.lean#L389) · [第 35 条 · 两项禁止](条文补录601.lean#L1002) · [第 36 条 · 分句条件义务](条文补录601.lean#L1015) · [第 37 条 · 分句条件义务](条文补录601.lean#L1028) · [第 38 条 · 提前量](条文补录101.lean#L983) · [第 39 条 · 可选事项正反记录核对](条文补录9701.lean#L712) · [第 40 条 · 条件义务](条文补录401.lean#L1471) · [第 41 条 · 阶段义务](条文补录501.lean#L587) · [第 42 条 · 条件义务](条文补录401.lean#L1484) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 44 条 · 立即办理](条文补录1201.lean#L845) · [第 45 条 · 擅自行为限制](条文补录1301.lean#L286) · [第 46 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 47 条 · 罚款区间](数值规则.lean#L553) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 53 条 · 条件授权分支核对](条文补录3701.lean#L698) · [第 54 条 · 两类引用要求核对](条文补录5201.lean#L402) · [第 55 条 · 何时开始施行](条文补录14202.lean#L720) |
| [上海市发展规划条例](原文/上海市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L278) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L296) · [第 5 条 · 加强工作](条文补录1701.lean#L298) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L311) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 12 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 13 条 · 制定编制主体](条文补录2201.lean#L311) · [第 14 条 · 清单义务适用](条文补录2001.lean#L223) · [第 15 条 · 一致关系核对](条文补录2701.lean#L441) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 17 条 · 义务限定核对·处置对象](条文补录10001.lean#L264) · [第 18 条 · 义务](行为规范002.lean#L371) · [第 19 条 · 义务](行为规范002.lean#L375) · [第 20 条 · 征求职责核对](条文补录2801.lean#L338) · [第 21 条 · 社会公开](条文补录1201.lean#L923) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L675) · [第 23 条 · 期限余量](数值规则.lean#L586) · [第 24 条 · 工作日数余量](条文补录001.lean#L2264) · [第 25 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 26 条 · 直接负责事项](条文补录801.lean#L491) · [第 27 条 · 义务](行为规范002.lean#L379) · [第 28 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 29 条 · 引导职责核对](条文补录2801.lean#L351) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L516) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 34 条 · 阶段义务](条文补录501.lean#L639) · [第 35 条 · 列明手段与对应事项核对](条文补录9001.lean#L131) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 37 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 38 条 · 义务限定核对·用途限定](条文补录10001.lean#L285) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L191) · [第 40 条 · 何时开始施行](条文补录001.lean#L2278) |
| [上海市古树名木和古树后续资源保护条例](原文/上海市古树名木和古树后续资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L264) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 地域和事项](条文补录301.lean#L1397) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 5 条 · 义务](行为规范002.lean#L386) · [第 6 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L301) · [第 9 条 · 制定编制主体](条文补录2201.lean#L324) · [第 10 条 · 义务](行为规范002.lean#L390) · [第 11 条 · 义务](行为规范002.lean#L394) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 13 条 · 期限余量](数值规则.lean#L600) · [第 14 条 · 条件义务](条文补录401.lean#L1523) · [第 15 条 · 义务](行为规范002.lean#L398) · [第 16 条 · 义务](行为规范002.lean#L402) · [第 17 条 · 主体许可行为](条文补录901.lean#L727) · [第 18 条 · 及时办理](条文补录1201.lean#L936) · [第 19 条 · 条件义务](条文补录401.lean#L1536) · [第 20 条 · 工作日数余量](条文补录001.lean#L2291) · [第 21 条 · 可选申请及提议](条文补录3101.lean#L810) · [第 22 条 · 禁止行为](条文补录001.lean#L2307) · [第 23 条 · 条件义务](条文补录401.lean#L1549) · [第 24 条 · 条件禁止](条文补录401.lean#L1562) · [第 25 条 · 罚款区间](条文补录001.lean#L2325) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L712) · [第 29 条 · 何时开始施行](条文补录14202.lean#L762) |
| [上海市台湾同胞投资权益保护规定](原文/上海市台湾同胞投资权益保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 3 条 · 地域和事项](条文补录301.lean#L1413) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 5 条 · 义务](行为规范002.lean#L409) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L146) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 10 条 · 义务](行为规范002.lean#L413) · [第 11 条 · 支持事项](条文补录1501.lean#L1034) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 13 条 · 支持事项](条文补录1501.lean#L1048) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 15 条 · 可选行为记录](条文补录9901.lean#L392) · [第 16 条 · 支持事项](条文补录1501.lean#L1062) · [第 17 条 · 支持事项](条文补录1501.lean#L1076) · [第 18 条 · 条件义务](条文补录401.lean#L1575) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L249) · [第 20 条 · 并列义务](条文补录401.lean#L1588) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L824) · [第 22 条 · 政策表述与事项](条文补录14821.lean#L13) · [第 23 条 · 逐项可选行为核对](条文补录7901.lean#L97) · [第 24 条 · 期限余量](数值规则.lean#L614) · [第 25 条 · 任一情形](条文补录001.lean#L2346) · [第 26 条 · 何时开始施行](条文补录14202.lean#L776) |
| [上海市合同格式条款监督条例](原文/上海市合同格式条款监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 条内完整释义与用语一致性](条文补录19401.lean#L30) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 7 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L250) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 10 条 · 主体许可行为](条文补录901.lean#L805) · [第 11 条 · 并列义务](条文补录401.lean#L1666) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 13 条 · 分句条件义务](条文补录601.lean#L1080) · [第 14 条 · 期限余量](数值规则.lean#L644) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 18 条 · 条件授权分支核对](条文补录3701.lean#L768) · [第 19 条 · 条件许可行为](条文补录901.lean#L818) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 21 条 · 何时开始施行](条文补录14202.lean#L804) |
| [上海市商品交易市场管理条例](原文/上海市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 地域和事项](条文补录301.lean#L1485) · [第 4 条 · 直接负责事项](条文补录801.lean#L521) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 6 条 · 义务](行为规范002.lean#L462) · [第 7 条 · 分句条件义务](条文补录601.lean#L1093) · [第 8 条 · 义务](行为规范002.lean#L466) · [第 9 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 10 条 · 义务](行为规范002.lean#L470) · [第 11 条 · 义务](行为规范002.lean#L474) · [第 12 条 · 条件义务](条文补录401.lean#L1679) · [第 13 条 · 条件义务](条文补录401.lean#L1692) · [第 14 条 · 规定要求核对](条文补录1401.lean#L377) · [第 15 条 · 制定文件](条文补录1601.lean#L701) · [第 16 条 · 义务](行为规范002.lean#L478) · [第 17 条 · 会同分工核对](条文补录4401.lean#L92) · [第 18 条 · 义务](行为规范002.lean#L482) · [第 19 条 · 义务](行为规范002.lean#L486) · [第 20 条 · 义务](行为规范002.lean#L490) · [第 21 条 · 义务](行为规范002.lean#L494) · [第 22 条 · 义务](行为规范002.lean#L498) · [第 23 条 · 条件许可行为](条文补录901.lean#L831) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 25 条 · 义务](行为规范002.lean#L502) · [第 26 条 · 条件义务](条文补录401.lean#L1705) · [第 27 条 · 义务事项明示除外核对](条文补录8601.lean#L101) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 29 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L66) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 31 条 · 罚款区间](数值规则.lean#L658) · [第 32 条 · 罚款区间](条文补录001.lean#L2510) · [第 33 条 · 罚款区间](条文补录001.lean#L2523) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 35 条 · 何时开始施行](条文补录14202.lean#L818) |
| [上海市商品包装物减量若干规定](原文/上海市商品包装物减量若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5) | 12 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 地域和事项](条文补录301.lean#L1501) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 4 条 · 并列义务](条文补录401.lean#L1718) · [第 5 条 · 条件许可行为](条文补录901.lean#L844) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 8 条 · 义务](行为规范002.lean#L509) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 义务](行为规范002.lean#L513) · [第 11 条 · 罚款区间](数值规则.lean#L671) · [第 12 条 · 何时开始施行](条文补录14202.lean#L832) |
| [上海市土壤污染防治条例](原文/上海市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1517) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 明示途径核对](条文补录2701.lean#L480) · [第 5 条 · 义务](行为规范002.lean#L539) · [第 6 条 · 并列三项任务](条文补录1101.lean#L858) · [第 7 条 · 职责分工事项](条文补录801.lean#L536) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 9 条 · 支持事项](条文补录1501.lean#L1118) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 13 条 · 并列行为核对](条文补录2301.lean#L236) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L467) · [第 15 条 · 义务](行为规范002.lean#L543) · [第 16 条 · 会同办理](条文补录1201.lean#L975) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 19 条 · 义务](行为规范002.lean#L547) · [第 20 条 · 义务](行为规范002.lean#L551) · [第 21 条 · 义务](行为规范002.lean#L555) · [第 22 条 · 义务](行为规范002.lean#L559) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 24 条 · 支持事项](条文补录1501.lean#L1146) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 26 条 · 义务](行为规范002.lean#L563) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 29 条 · 各级职责](条文补录701.lean#L417) · [第 30 条 · 条件义务](条文补录401.lean#L1744) · [第 31 条 · 主体许可行为](条文补录901.lean#L857) · [第 32 条 · 并列行为核对](条文补录2301.lean#L250) · [第 33 条 · 分项义务](条文补录301.lean#L1534) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L430) · [第 35 条 · 列举情形之一](条文补录301.lean#L1552) · [第 36 条 · 条件义务](条文补录401.lean#L1757) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 38 条 · 会同办理](条文补录1201.lean#L988) · [第 39 条 · 义务](行为规范002.lean#L567) · [第 40 条 · 会同办理](条文补录1201.lean#L1001) · [第 41 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 42 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 43 条 · 义务](行为规范002.lean#L571) · [第 44 条 · 条件义务](条文补录401.lean#L1770) · [第 45 条 · 层级履行核对](条文补录4701.lean#L133) · [第 46 条 · 条件禁止](条文补录401.lean#L1783) · [第 47 条 · 义务](行为规范002.lean#L575) · [第 48 条 · 条件义务](条文补录401.lean#L1796) · [第 49 条 · 罚款区间](条文补录001.lean#L2536) · [第 50 条 · 罚款区间](条文补录001.lean#L2549) · [第 51 条 · 罚款区间](条文补录001.lean#L2562) · [第 52 条 · 罚款区间](条文补录001.lean#L2575) · [第 53 条 · 罚款区间](数值规则.lean#L684) · [第 54 条 · 条件许可行为](条文补录901.lean#L870) · [第 55 条 · 何时开始施行](条文补录001.lean#L2588) |
| [上海市地面沉降防治管理条例](原文/上海市地面沉降防治管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1647) · [第 3 条 · 义务](行为规范002.lean#L628) · [第 4 条 · 直接负责事项](条文补录801.lean#L581) · [第 5 条 · 义务](行为规范002.lean#L632) · [第 6 条 · 义务](行为规范002.lean#L636) · [第 7 条 · 义务](行为规范002.lean#L640) · [第 8 条 · 办理程度核对](条文补录2501.lean#L351) · [第 9 条 · 义务](行为规范002.lean#L644) · [第 10 条 · 义务](行为规范002.lean#L648) · [第 11 条 · 义务](行为规范002.lean#L652) · [第 12 条 · 义务](行为规范002.lean#L656) · [第 13 条 · 符合要求核对](条文补录3801.lean#L124) · [第 14 条 · 职责分工事项](条文补录801.lean#L596) · [第 15 条 · 普遍禁止](条文补录701.lean#L443) · [第 16 条 · 分句条件义务](条文补录601.lean#L1145) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 18 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L327) · [第 19 条 · 条件义务](条文补录402.lean#L54) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 21 条 · 义务](行为规范002.lean#L660) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L796) · [第 23 条 · 分句条件义务](条文补录601.lean#L1158) · [第 24 条 · 并列行为核对](条文补录2301.lean#L278) · [第 25 条 · 义务](行为规范002.lean#L664) · [第 26 条 · 分句条件义务](条文补录601.lean#L1171) · [第 27 条 · 阶段义务](条文补录501.lean#L730) · [第 28 条 · 义务](行为规范002.lean#L668) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 31 条 · 逐项可选行为核对](条文补录7901.lean#L133) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L767) · [第 33 条 · 罚款区间](条文补录002.lean#L57) · [第 34 条 · 罚款区间](数值规则.lean#L725) · [第 35 条 · 罚款区间](条文补录002.lean#L72) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 37 条 · 条内完整释义与用语一致性](条文补录19401.lean#L48) · [第 38 条 · 何时开始施行](条文补录14202.lean#L874) |
| [上海市城乡规划条例](原文/上海市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 结合关系核对](条文补录2701.lean#L506) · [第 4 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 5 条 · 普遍义务](条文补录701.lean#L456) · [第 6 条 · 直接负责事项](条文补录801.lean#L611) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L534) · [第 8 条 · 逐年办理](条文补录1201.lean#L1027) · [第 9 条 · 义务](行为规范002.lean#L675) · [第 10 条 · 义务](行为规范002.lean#L679) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L922) · [第 13 条 · 组织实施主体](条文补录2201.lean#L428) · [第 14 条 · 报告报送要求](条文补录2401.lean#L167) · [第 15 条 · 报告报送要求](条文补录2401.lean#L180) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L810) · [第 18 条 · 主体许可行为](条文补录901.lean#L922) · [第 19 条 · 阶段义务](条文补录501.lean#L743) · [第 20 条 · 参照事件与行动次序核对](条文补录8201.lean#L56) · [第 21 条 · 分句条件义务](条文补录601.lean#L1184) · [第 22 条 · 条件义务](条文补录402.lean#L67) · [第 23 条 · 数量下限](条文补录101.lean#L1031) · [第 24 条 · 日数余量](条文补录002.lean#L87) · [第 25 条 · 义务](行为规范002.lean#L683) · [第 26 条 · 义务](行为规范002.lean#L687) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 29 条 · 工作日数余量](条文补录002.lean#L101) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L519) · [第 31 条 · 工作日数余量](条文补录002.lean#L115) · [第 32 条 · 工作日数余量](条文补录002.lean#L129) · [第 33 条 · 阶段义务](条文补录501.lean#L756) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L420) · [第 35 条 · 工作日数余量](条文补录002.lean#L143) · [第 36 条 · 条件义务](条文补录402.lean#L80) · [第 37 条 · 数量下限](条文补录101.lean#L1044) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 39 条 · 工作日数余量](条文补录002.lean#L159) · [第 40 条 · 工作日数余量](条文补录002.lean#L174) · [第 41 条 · 义务](行为规范002.lean#L691) · [第 42 条 · 工作日数余量](条文补录002.lean#L189) · [第 43 条 · 工作日数余量](条文补录002.lean#L203) · [第 44 条 · 规定要求核对](条文补录1401.lean#L442) · [第 45 条 · 条件禁止](条文补录402.lean#L93) · [第 46 条 · 规定要求核对](条文补录1401.lean#L455) · [第 47 条 · 并列义务](条文补录402.lean#L106) · [第 48 条 · 列举情形之一](条文补录301.lean#L1663) · [第 49 条 · 依规办理核对](条文补录3801.lean#L138) · [第 50 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 51 条 · 义务](行为规范002.lean#L695) · [第 52 条 · 义务](行为规范002.lean#L699) · [第 53 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 54 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L79) · [第 55 条 · 法律法规转致](条文补录1001.lean#L793) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 57 条 · 处罚条件及认定核对](条文补录13701.lean#L227) · [第 58 条 · 责令事项核对](条文补录2601.lean#L68) · [第 59 条 · 罚款上限](条文补录101.lean#L1056) · [第 60 条 · 罚款区间](数值规则.lean#L738) · [第 61 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 62 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 63 条 · 何时开始施行](条文补录14202.lean#L888) |
| [上海市城市管理综合行政执法条例](原文/上海市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1707) · [第 3 条 · 义务](行为规范002.lean#L717) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L100) · [第 5 条 · 职责分工事项](条文补录801.lean#L641) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L117) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 12 条 · 可选行为记录](条文补录9901.lean#L468) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 14 条 · 直接负责事项](条文补录801.lean#L656) · [第 15 条 · 主体许可行为](条文补录901.lean#L974) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L356) · [第 17 条 · 条件许可行为](条文补录901.lean#L987) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L506) · [第 19 条 · 分句条件义务](条文补录601.lean#L1249) · [第 20 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L852) · [第 22 条 · 日数余量](条文补录002.lean#L217) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 24 条 · 条件义务](条文补录402.lean#L171) · [第 25 条 · 条件许可行为](条文补录901.lean#L1000) · [第 26 条 · 日数余量](条文补录002.lean#L232) · [第 27 条 · 工作日数余量](条文补录002.lean#L245) · [第 28 条 · 义务](行为规范002.lean#L721) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 30 条 · 期限余量](数值规则.lean#L751) · [第 31 条 · 分句条件义务](条文补录601.lean#L1262) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 33 条 · 义务](行为规范002.lean#L725) · [第 34 条 · 义务](行为规范002.lean#L729) · [第 35 条 · 加强工作](条文补录1701.lean#L337) · [第 36 条 · 义务](行为规范002.lean#L733) · [第 37 条 · 分句条件义务](条文补录601.lean#L1275) · [第 38 条 · 并列义务](条文补录402.lean#L184) · [第 39 条 · 分句条件义务](条文补录601.lean#L1288) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 41 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L852) · [第 43 条 · 何时开始施行](条文补录14202.lean#L916) |
| [上海市城市道路管理条例](原文/上海市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 分类列举的正向归入](条文补录21201.lean#L78) · [第 3 条 · 地域和事项](条文补录301.lean#L1724) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 5 条 · 阶段义务](条文补录501.lean#L782) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 8 条 · 标准规范核对](条文补录1401.lean#L468) · [第 9 条 · 阶段义务](条文补录501.lean#L795) · [第 10 条 · 阶段义务](条文补录501.lean#L808) · [第 11 条 · 条件义务](条文补录402.lean#L197) · [第 12 条 · 阶段义务](条文补录501.lean#L821) · [第 13 条 · 日数余量](条文补录002.lean#L260) · [第 14 条 · 周期办理](条文补录1201.lean#L1040) · [第 15 条 · 办理程度核对](条文补录2501.lean#L377) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 17 条 · 阶段义务](条文补录501.lean#L834) · [第 18 条 · 并列行为核对](条文补录2301.lean#L292) · [第 19 条 · 办理管理主体](条文补录2201.lean#L467) · [第 20 条 · 禁止行为](条文补录002.lean#L275) · [第 21 条 · 日数余量](条文补录002.lean#L296) · [第 22 条 · 数量上限](条文补录101.lean#L1068) · [第 23 条 · 决定审批主体](条文补录2201.lean#L480) · [第 24 条 · 日数余量](条文补录002.lean#L311) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L1073) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1301) · [第 27 条 · 日数余量](条文补录002.lean#L329) · [第 28 条 · 阶段义务](条文补录501.lean#L847) · [第 29 条 · 标准规范核对](条文补录1401.lean#L481) · [第 30 条 · 期限余量](数值规则.lean#L765) · [第 31 条 · 转引依据与办理记录](条文补录13501.lean#L170) · [第 32 条 · 日数余量](条文补录002.lean#L345) · [第 33 条 · 条件义务](条文补录402.lean#L210) · [第 34 条 · 日数余量](条文补录002.lean#L359) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 36 条 · 阶段义务](条文补录501.lean#L860) · [第 37 条 · 立即办理](条文补录1201.lean#L1053) · [第 38 条 · 阶段义务](条文补录501.lean#L873) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 40 条 · 主体许可行为](条文补录901.lean#L1013) · [第 41 条 · 罚款区间](条文补录002.lean#L373) · [第 42 条 · 罚款区间](条文补录002.lean#L388) · [第 43 条 · 罚款区间](条文补录002.lean#L402) · [第 44 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 45 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 46 条 · 何时开始施行](条文补录14202.lean#L930) |
| [上海市安置帮教工作规定](原文/上海市安置帮教工作规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L1917) · [第 3 条 · 义务](行为规范002.lean#L979) · [第 4 条 · 主体许可行为](条文补录901.lean#L1117) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 6 条 · 期限余量](数值规则.lean#L833) · [第 7 条 · 义务履行逐份记录核对](条文补录14825.lean#L12) · [第 8 条 · 事后履责分支核对](条文补录3701.lean#L922) · [第 9 条 · 义务](行为规范002.lean#L983) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L597) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 14 条 · 义务](行为规范002.lean#L987) · [第 15 条 · 任一情形](条文补录002.lean#L802) · [第 16 条 · 何时开始施行](条文补录14202.lean#L958) |
| [上海市宗教事务条例](原文/上海市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 普遍禁止](条文补录701.lean#L612) · [第 5 条 · 村居委员会职责](条文补录701.lean#L625) · [第 6 条 · 日数余量](条文补录002.lean#L818) · [第 7 条 · 义务](行为规范002.lean#L994) · [第 8 条 · 义务](行为规范002.lean#L998) · [第 9 条 · 义务](行为规范002.lean#L1002) · [第 10 条 · 义务](行为规范002.lean#L1006) · [第 11 条 · 期限余量](数值规则.lean#L847) · [第 12 条 · 清单义务适用](条文补录2001.lean#L279) · [第 13 条 · 并列行为核对](条文补录2301.lean#L362) · [第 14 条 · 日数余量](条文补录002.lean#L831) · [第 15 条 · 义务](行为规范002.lean#L1010) · [第 16 条 · 日数余量](条文补录002.lean#L845) · [第 17 条 · 制定编制主体](条文补录2201.lean#L506) · [第 18 条 · 义务](行为规范002.lean#L1014) · [第 19 条 · 日数余量](条文补录002.lean#L858) · [第 20 条 · 日数余量](条文补录002.lean#L873) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 23 条 · 制定文件](条文补录1601.lean#L922) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 25 条 · 分句条件义务](条文补录601.lean#L1496) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 27 条 · 条件禁止](条文补录402.lean#L405) · [第 28 条 · 列举情形之一](条文补录302.lean#L14) · [第 29 条 · 许可条件与依据](条文补录2101.lean#L610) · [第 30 条 · 登记备案要求](条文补录2401.lean#L219) · [第 31 条 · 可选行为记录](条文补录9901.lean#L506) · [第 32 条 · 日数余量](条文补录002.lean#L888) · [第 33 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 34 条 · 可选行为记录](条文补录9901.lean#L525) · [第 35 条 · 两项禁止](条文补录601.lean#L1509) · [第 36 条 · 规定要求核对](条文补录1401.lean#L533) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 38 条 · 报告报送要求](条文补录2401.lean#L232) · [第 39 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L60) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L1522) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 45 条 · 主体许可行为](条文补录901.lean#L1130) · [第 46 条 · 单独分句中的禁止行为](条文补录16401.lean#L245) · [第 47 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 49 条 · 条件义务](条文补录402.lean#L418) · [第 50 条 · 可选委托、授权及邀请](条文补录3101.lean#L992) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 52 条 · 依指定依据办理](条文补录1201.lean#L1196) · [第 53 条 · 并列原则核对](条文补录1401.lean#L546) · [第 54 条 · 禁止行为与对象同案核对](条文补录7601.lean#L636) · [第 55 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 59 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 60 条 · 何时开始施行](条文补录002.lean#L902) |
| [上海市实施《中华人民共和国土地管理法》办法](原文/上海市实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 直接负责事项](条文补录801.lean#L776) · [第 3 条 · 规划方案核对](条文补录1401.lean#L559) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L597) · [第 5 条 · 制定编制主体](条文补录2201.lean#L558) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 7 条 · 条件义务](条文补录402.lean#L509) · [第 8 条 · 并列行为核对](条文补录2301.lean#L404) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L416) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 11 条 · 义务](行为规范003.lean#L47) · [第 12 条 · 职责分工事项](条文补录801.lean#L791) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L677) · [第 14 条 · 条件义务](条文补录402.lean#L522) · [第 15 条 · 分句条件义务](条文补录601.lean#L1626) · [第 16 条 · 分句条件义务](条文补录601.lean#L1639) · [第 17 条 · 义务](行为规范003.lean#L51) · [第 18 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 19 条 · 决定审批主体](条文补录2201.lean#L571) · [第 20 条 · 明示前提的承办核对](条文补录10601.lean#L267) · [第 21 条 · 分句条件义务](条文补录601.lean#L1652) · [第 22 条 · 数量下限](条文补录101.lean#L1106) · [第 23 条 · 规定要求核对](条文补录1401.lean#L572) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L69) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 26 条 · 条件义务](条文补录402.lean#L535) · [第 27 条 · 主体许可行为](条文补录901.lean#L1260) · [第 28 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 29 条 · 主体许可行为](条文补录901.lean#L1273) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L1019) · [第 31 条 · 义务](行为规范003.lean#L55) · [第 32 条 · 明确事项核对](条文补录3001.lean#L207) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 35 条 · 支持事项](条文补录1501.lean#L1426) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 37 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 38 条 · 并列义务](条文补录402.lean#L548) · [第 39 条 · 会同办理](条文补录1201.lean#L1287) · [第 40 条 · 罚款区间](数值规则.lean#L887) · [第 41 条 · 何时开始施行](条文补录002.lean#L957) |
| [上海市实施《中华人民共和国邮政法》办法](原文/上海市实施《中华人民共和国邮政法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录302.lean#L272) · [第 3 条 · 直接负责事项](条文补录801.lean#L821) · [第 4 条 · 义务](行为规范003.lean#L241) · [第 5 条 · 义务](行为规范003.lean#L245) · [第 6 条 · 义务](行为规范003.lean#L249) · [第 7 条 · 标准规范核对](条文补录1401.lean#L598) · [第 8 条 · 条件义务](条文补录402.lean#L639) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L950) · [第 10 条 · 条件义务](条文补录402.lean#L652) · [第 11 条 · 各级职责](条文补录701.lean#L742) · [第 12 条 · 义务](行为规范003.lean#L253) · [第 13 条 · 义务](行为规范003.lean#L257) · [第 14 条 · 义务](行为规范003.lean#L261) · [第 15 条 · 分句条件义务](条文补录601.lean#L1704) · [第 16 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 18 条 · 义务](行为规范003.lean#L265) · [第 19 条 · 义务](行为规范003.lean#L269) · [第 20 条 · 期限余量](数值规则.lean#L923) · [第 21 条 · 义务](行为规范003.lean#L273) · [第 22 条 · 规定要求核对](条文补录1401.lean#L611) · [第 23 条 · 条件义务](条文补录402.lean#L665) · [第 24 条 · 义务事项明示除外核对](条文补录8601.lean#L173) · [第 25 条 · 义务](行为规范003.lean#L277) · [第 26 条 · 义务事项明示除外核对](条文补录8601.lean#L191) · [第 27 条 · 义务与禁止](条文补录601.lean#L1717) · [第 28 条 · 义务](行为规范003.lean#L281) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 30 条 · 数量下限](条文补录101.lean#L1234) · [第 31 条 · 立即办理](条文补录1201.lean#L1326) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L962) · [第 33 条 · 限期指令核对](条文补录2601.lean#L110) · [第 34 条 · 罚款区间](条文补录002.lean#L984) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 36 条 · 何时开始施行](条文补录14202.lean#L1098) |
| [上海市实施《中华人民共和国集会游行示威法》办法](原文/上海市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 义务](行为规范003.lean#L327) · [第 4 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 5 条 · 义务事项明示除外核对](条文补录8601.lean#L209) · [第 6 条 · 登记备案要求](条文补录2401.lean#L271) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L678) · [第 8 条 · 条件义务](条文补录402.lean#L704) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 10 条 · 可选决策程序](条文补录3101.lean#L1076) · [第 11 条 · 任一情形](条文补录002.lean#L997) · [第 12 条 · 期限余量](数值规则.lean#L950) · [第 13 条 · 条件许可行为](条文补录901.lean#L1299) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 19 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 20 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L977) · [第 22 条 · 前件合读与行使权利](条文补录15301.lean#L1379) · [第 23 条 · 追责前提及认定核对](条文补录13701.lean#L371) · [第 24 条 · 须事先取得批准](条文补录1301.lean#L611) · [第 25 条 · 办理管理主体](条文补录2201.lean#L610) · [第 26 条 · 何时开始施行](条文补录18101.lean#L45) |
| [上海市审计条例](原文/上海市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 义务](行为规范003.lean#L334) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 5 条 · 义务](行为规范003.lean#L338) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L1352) · [第 7 条 · 条件许可行为](条文补录901.lean#L1312) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 9 条 · 义务](行为规范003.lean#L342) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 11 条 · 分项义务](条文补录302.lean#L304) · [第 12 条 · 按项核对审议与决定事项](条文补录9301.lean#L437) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L454) · [第 14 条 · 按项核对审议与决定事项](条文补录9301.lean#L471) · [第 15 条 · 按项核对审议与决定事项](条文补录9301.lean#L488) · [第 16 条 · 条件许可行为](条文补录901.lean#L1325) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L657) · [第 18 条 · 义务](行为规范003.lean#L346) · [第 19 条 · 可选办理方式](条文补录3101.lean#L1090) · [第 20 条 · 条件权利行使](条文补录901.lean#L1338) · [第 21 条 · 条件权利行使](条文补录901.lean#L1351) · [第 22 条 · 条件许可行为](条文补录901.lean#L1364) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 24 条 · 阶段义务](条文补录501.lean#L990) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L964) · [第 27 条 · 阶段义务](条文补录501.lean#L1003) · [第 28 条 · 义务](行为规范003.lean#L350) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 30 条 · 并列义务](条文补录402.lean#L717) · [第 31 条 · 期限余量](数值规则.lean#L963) · [第 32 条 · 义务](行为规范003.lean#L354) · [第 33 条 · 义务](行为规范003.lean#L358) · [第 34 条 · 义务](行为规范003.lean#L362) · [第 35 条 · 书面办理要求核对](条文补录5801.lean#L38) · [第 36 条 · 义务](行为规范003.lean#L366) · [第 37 条 · 并列行为核对](条文补录2301.lean#L460) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 39 条 · 义务](行为规范003.lean#L370) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L389) · [第 41 条 · 分句条件义务](条文补录601.lean#L1756) · [第 42 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L173) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 44 条 · 何时开始施行](条文补录14202.lean#L1126) |
| [上海市家政服务条例](原文/上海市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域和事项](条文补录302.lean#L328) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1052) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 协助职责核对](条文补录2801.lean#L494) · [第 7 条 · 并列五项任务](条文补录1101.lean#L1040) · [第 8 条 · 并列行为核对](条文补录2301.lean#L474) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 10 条 · 义务与禁止](条文补录601.lean#L1769) · [第 11 条 · 行使条件与完整事项](条文补录2101.lean#L714) · [第 12 条 · 禁止行为](条文补录002.lean#L1014) · [第 13 条 · 主体权利行使](条文补录901.lean#L1377) · [第 14 条 · 义务](行为规范003.lean#L377) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 16 条 · 并列三项任务](条文补录1101.lean#L1053) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 18 条 · 并列义务](条文补录402.lean#L730) · [第 19 条 · 日数余量](条文补录002.lean#L1032) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 21 条 · 周期办理](条文补录1201.lean#L1365) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L481) · [第 23 条 · 义务](行为规范003.lean#L381) · [第 24 条 · 可选行为记录](条文补录9901.lean#L563) · [第 25 条 · 义务](行为规范003.lean#L385) · [第 26 条 · 义务](行为规范003.lean#L389) · [第 27 条 · 义务](行为规范003.lean#L393) · [第 28 条 · 条件许可行为](条文补录901.lean#L1390) · [第 29 条 · 支持事项](条文补录1501.lean#L1538) · [第 30 条 · 条件许可行为](条文补录901.lean#L1403) · [第 31 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 32 条 · 义务](行为规范003.lean#L397) · [第 33 条 · 主体权利行使](条文补录901.lean#L1416) · [第 34 条 · 逐项权限核对](条文补录4301.lean#L188) · [第 35 条 · 许可条件与依据](条文补录2101.lean#L740) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L753) · [第 37 条 · 分句条件义务](条文补录601.lean#L1782) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 39 条 · 罚款区间](数值规则.lean#L981) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 43 条 · 何时开始施行](条文补录002.lean#L1046) |
| [上海市就业促进条例](原文/上海市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域和事项](条文补录302.lean#L345) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L153) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 6 条 · 义务](行为规范003.lean#L435) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 9 条 · 义务](行为规范003.lean#L439) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L162) · [第 12 条 · 并列六项任务](条文补录1101.lean#L1092) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L1006) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L1095) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L507) · [第 17 条 · 义务](行为规范003.lean#L443) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L696) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 21 条 · 义务](行为规范003.lean#L447) · [第 22 条 · 义务](行为规范003.lean#L451) · [第 23 条 · 并列四项任务](条文补录1101.lean#L1118) · [第 24 条 · 义务](行为规范003.lean#L455) · [第 25 条 · 义务](行为规范003.lean#L459) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 28 条 · 可选行为记录](条文补录9901.lean#L601) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 30 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L209) · [第 32 条 · 制度建设动作核对](条文补录7201.lean#L386) · [第 33 条 · 加强工作](条文补录1701.lean#L428) · [第 34 条 · 义务](行为规范003.lean#L463) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [第 36 条 · 义务](行为规范003.lean#L467) · [第 37 条 · 义务](行为规范003.lean#L471) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L195) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L1552) · [第 40 条 · 条件义务](条文补录402.lean#L769) · [第 41 条 · 义务与禁止](条文补录601.lean#L1821) · [第 42 条 · 分句条件义务](条文补录602.lean#L14) · [第 43 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 44 条 · 并列三项任务](条文补录1101.lean#L1144) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L1114) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L597) · [第 48 条 · 制定文件](条文补录1601.lean#L1065) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1078) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 51 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L78) · [第 52 条 · 层级履行核对](条文补录4701.lean#L223) · [第 53 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 54 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 55 条 · 制度建立和完善分项核对](条文补录7201.lean#L401) · [第 56 条 · 会同办理](条文补录1201.lean#L1391) · [第 57 条 · 制度运行与推行核对](条文补录7201.lean#L416) · [第 58 条 · 义务](行为规范003.lean#L475) · [第 59 条 · 条件许可行为](条文补录901.lean#L1429) · [第 60 条 · 数量下限](条文补录101.lean#L1246) · [第 61 条 · 政策表述与资格](条文补录1902.lean#L223) · [第 62 条 · 各级职责](条文补录701.lean#L755) · [第 63 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 64 条 · 制定文件](条文补录1601.lean#L1091) · [第 65 条 · 及时办理](条文补录1201.lean#L1404) · [第 66 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 67 条 · 许可条件与方式](条文补录2101.lean#L766) · [第 68 条 · 条件许可行为](条文补录901.lean#L1442) · [第 69 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 70 条 · 可选议事与提交程序](条文补录3101.lean#L1118) · [第 71 条 · 可选行为记录](条文补录9901.lean#L620) · [第 72 条 · 层级履行核对](条文补录4701.lean#L238) · [第 73 条 · 义务](行为规范003.lean#L479) · [第 74 条 · 并列四项任务](条文补录1101.lean#L1183) · [第 75 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 76 条 · 另有规定援引核对](条文补录8001.lean#L446) · [第 77 条 · 罚款区间](数值规则.lean#L997) · [第 78 条 · 责令事项核对](条文补录2601.lean#L124) · [第 79 条 · 本法规的违反与遵守](条文补录32601.lean#L22) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 81 条 · 何时开始施行](条文补录18101.lean#L62) |
| [上海市市民体育健身条例](原文/上海市市民体育健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域和事项](条文补录302.lean#L393) · [第 3 条 · 各级职责](条文补录701.lean#L781) · [第 4 条 · 各级职责](条文补录701.lean#L794) · [第 5 条 · 义务](行为规范003.lean#L572) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L1430) · [第 7 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L649) · [第 10 条 · 义务](行为规范003.lean#L576) · [第 11 条 · 义务](行为规范003.lean#L580) · [第 12 条 · 结合特定情况办理](条文补录1801.lean#L662) · [第 13 条 · 义务](行为规范003.lean#L584) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 15 条 · 义务](行为规范003.lean#L588) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 17 条 · 义务](行为规范003.lean#L592) · [第 18 条 · 义务](行为规范003.lean#L596) · [第 19 条 · 阶段义务](条文补录501.lean#L1068) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 21 条 · 义务](行为规范003.lean#L600) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 23 条 · 决定审批主体](条文补录2201.lean#L701) · [第 24 条 · 清单义务适用](条文补录2001.lean#L349) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 27 条 · 规划方案核对](条文补录1401.lean#L637) · [第 28 条 · 义务](行为规范003.lean#L604) · [第 29 条 · 义务](行为规范003.lean#L608) · [第 30 条 · 义务](行为规范003.lean#L612) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 32 条 · 义务](行为规范003.lean#L616) · [第 33 条 · 分句条件义务](条文补录602.lean#L79) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L279) · [第 37 条 · 并列义务](条文补录402.lean#L834) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 39 条 · 期限余量](数值规则.lean#L1036) · [第 40 条 · 明示办理依据核对](条文补录6301.lean#L186) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L407) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1053) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 45 条 · 何时开始施行](条文补录14202.lean#L1182) |
| [上海市市级预算审查监督规定](原文/上海市市级预算审查监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511) | 17 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 加强工作](条文补录1701.lean#L467) · [第 3 条 · 义务](行为规范003.lean#L623) · [第 4 条 · 期限余量](数值规则.lean#L1050) · [第 5 条 · 阶段义务](条文补录501.lean#L1081) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 7 条 · 义务](行为规范003.lean#L627) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L732) · [第 9 条 · 日数余量](条文补录002.lean#L1419) · [第 10 条 · 条件义务](条文补录402.lean#L847) · [第 11 条 · 义务](行为规范003.lean#L631) · [第 12 条 · 义务](行为规范003.lean#L635) · [第 13 条 · 主体许可行为](条文补录901.lean#L1468) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 15 条 · 机构定位的正向归入](条文补录21201.lean#L144) · [第 16 条 · 可选参照与事项核对](条文补录8501.lean#L291) · [第 17 条 · 何时开始施行](条文补录14202.lean#L1196) |
| [上海市建筑市场管理条例](原文/上海市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地域和事项](条文补录302.lean#L409) · [第 3 条 · 直接负责事项](条文补录801.lean#L881) · [第 4 条 · 并列原则核对](条文补录1401.lean#L650) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L446) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1133) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 8 条 · 并列义务](条文补录402.lean#L860) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L750) · [第 10 条 · 指定事件之后的办理记录](条文补录13601.lean#L58) · [第 11 条 · 禁止行为](条文补录002.lean#L1434) · [第 12 条 · 并列行为核对](条文补录2301.lean#L516) · [第 13 条 · 义务](行为规范003.lean#L642) · [第 14 条 · 转引依据与办理记录](条文补录14815.lean#L26) · [第 15 条 · 指定事件之后的办理记录](条文补录13601.lean#L74) · [第 16 条 · 分项义务](条文补录302.lean#L425) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 18 条 · 分类列举的正向归入](条文补录21201.lean#L166) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L476) · [第 20 条 · 条件许可行为](条文补录901.lean#L1481) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 22 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 23 条 · 条件义务](条文补录402.lean#L873) · [第 24 条 · 分句条件义务](条文补录602.lean#L92) · [第 25 条 · 清单义务适用](条文补录2001.lean#L363) · [第 26 条 · 条件义务](条文补录402.lean#L886) · [第 27 条 · 禁止行为](条文补录002.lean#L1451) · [第 28 条 · 任一情形](条文补录002.lean#L1470) · [第 29 条 · 任一情形](条文补录002.lean#L1486) · [第 30 条 · 两项禁止](条文补录602.lean#L105) · [第 31 条 · 条件禁止](条文补录402.lean#L899) · [第 32 条 · 条件义务](条文补录402.lean#L912) · [第 33 条 · 日数余量](条文补录002.lean#L1503) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 35 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 36 条 · 日数余量](条文补录002.lean#L1517) · [第 37 条 · 义务](行为规范003.lean#L646) · [第 38 条 · 条件义务](条文补录402.lean#L925) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 40 条 · 义务](行为规范003.lean#L650) · [第 41 条 · 义务](行为规范003.lean#L654) · [第 42 条 · 义务](行为规范003.lean#L658) · [第 43 条 · 制度运行与推行核对](条文补录7201.lean#L461) · [第 44 条 · 禁止行为](条文补录002.lean#L1534) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 46 条 · 义务](行为规范003.lean#L662) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 48 条 · 义务](行为规范003.lean#L666) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L792) · [第 51 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 52 条 · 罚款区间](数值规则.lean#L1064) · [第 53 条 · 罚款区间](条文补录002.lean#L1552) · [第 54 条 · 罚款区间](条文补录002.lean#L1565) · [第 55 条 · 罚款区间](条文补录002.lean#L1578) · [第 56 条 · 罚款区间](条文补录002.lean#L1595) · [第 57 条 · 罚款区间](条文补录002.lean#L1608) · [第 58 条 · 罚款区间](条文补录002.lean#L1621) · [第 59 条 · 责令事项核对](条文补录2601.lean#L138) · [第 60 条 · 罚款区间](条文补录002.lean#L1634) · [第 61 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 62 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 63 条 · 何时开始施行](条文补录14202.lean#L1210) |
| [上海市建设工程材料管理条例](原文/上海市建设工程材料管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录302.lean#L444) · [第 3 条 · 直接负责事项](条文补录801.lean#L896) · [第 4 条 · 义务](行为规范003.lean#L673) · [第 5 条 · 义务](行为规范003.lean#L677) · [第 6 条 · 分句条件义务](条文补录602.lean#L118) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L522) · [第 8 条 · 义务](行为规范003.lean#L681) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L124) · [第 11 条 · 义务](行为规范003.lean#L685) · [第 12 条 · 并列义务](条文补录402.lean#L938) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 15 条 · 制定编制主体](条文补录2201.lean#L714) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 17 条 · 另有规定援引核对](条文补录8001.lean#L491) · [第 18 条 · 罚款区间](数值规则.lean#L1077) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 20 条 · 何时开始施行](条文补录14202.lean#L1224) |
| [上海市建设工程质量和安全管理条例](原文/上海市建设工程质量和安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 地域和事项](条文补录302.lean#L461) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 4 条 · 普遍禁止](条文补录701.lean#L807) · [第 5 条 · 并列义务](条文补录402.lean#L951) · [第 6 条 · 两项禁止](条文补录602.lean#L131) · [第 7 条 · 适用语境与选择办理](条文补录13801.lean#L402) · [第 8 条 · 及时办理](条文补录1201.lean#L1443) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L293) · [第 10 条 · 义务](行为规范003.lean#L692) · [第 11 条 · 并列行为核对](条文补录2301.lean#L530) · [第 12 条 · 条件义务](条文补录402.lean#L964) · [第 13 条 · 义务与禁止](条文补录602.lean#L144) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 15 条 · 义务](行为规范003.lean#L696) · [第 16 条 · 义务](行为规范003.lean#L700) · [第 17 条 · 两项禁止](条文补录602.lean#L157) · [第 18 条 · 分句条件义务](条文补录602.lean#L170) · [第 19 条 · 条件义务](条文补录402.lean#L977) · [第 20 条 · 事后履责分支核对](条文补录3701.lean#L1090) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L281) · [第 22 条 · 义务](行为规范003.lean#L704) · [第 23 条 · 规定要求核对](条文补录1401.lean#L663) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 25 条 · 分句条件义务](条文补录602.lean#L183) · [第 26 条 · 义务](行为规范003.lean#L708) · [第 27 条 · 义务](行为规范003.lean#L712) · [第 28 条 · 并列义务](条文补录402.lean#L990) · [第 29 条 · 分句条件义务](条文补录602.lean#L196) · [第 30 条 · 阶段义务](条文补录501.lean#L1094) · [第 31 条 · 义务](行为规范003.lean#L716) · [第 32 条 · 条件义务](条文补录402.lean#L1003) · [第 33 条 · 义务](行为规范003.lean#L720) · [第 34 条 · 前件和对应事项之同时办理](条文补录19501.lean#L332) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 36 条 · 义务](行为规范003.lean#L724) · [第 37 条 · 并列时效核对](条文补录2301.lean#L544) · [第 38 条 · 条件义务](条文补录402.lean#L1016) · [第 39 条 · 阶段义务](条文补录501.lean#L1107) · [第 40 条 · 条件与规范方向核对](条文补录7001.lean#L356) · [第 41 条 · 义务](行为规范003.lean#L728) · [第 42 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 43 条 · 义务](行为规范003.lean#L732) · [第 44 条 · 义务](行为规范003.lean#L736) · [第 45 条 · 义务](行为规范003.lean#L740) · [第 46 条 · 义务](行为规范003.lean#L744) · [第 47 条 · 义务](行为规范003.lean#L748) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L209) · [第 49 条 · 义务](行为规范003.lean#L752) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 51 条 · 报告报送要求](条文补录2401.lean#L284) · [第 52 条 · 义务](行为规范003.lean#L756) · [第 53 条 · 义务](行为规范003.lean#L760) · [第 54 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 55 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 56 条 · 阶段义务](条文补录501.lean#L1120) · [第 57 条 · 义务](行为规范003.lean#L764) · [第 58 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 59 条 · 义务](行为规范003.lean#L768) · [第 60 条 · 法律行政法规转致](条文补录1001.lean#L1079) · [第 61 条 · 罚款区间](条文补录002.lean#L1647) · [第 62 条 · 罚款区间](条文补录002.lean#L1664) · [第 63 条 · 罚款区间](条文补录002.lean#L1677) · [第 64 条 · 罚款区间](条文补录002.lean#L1690) · [第 65 条 · 罚款区间](条文补录002.lean#L1708) · [第 66 条 · 罚款区间](条文补录002.lean#L1723) · [第 67 条 · 罚款区间](数值规则.lean#L1090) · [第 68 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 69 条 · 列举行为处分核对](条文补录3401.lean#L138) · [第 70 条 · 何时开始施行](条文补录14202.lean#L1238) |
| [上海市技术市场条例](原文/上海市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 义务](行为规范003.lean#L903) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L521) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 6 条 · 义务](行为规范003.lean#L907) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L786) · [第 8 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 9 条 · 可选行为记录](条文补录9901.lean#L677) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 11 条 · 规定要求核对](条文补录1401.lean#L702) · [第 12 条 · 禁止行为](条文补录002.lean#L1845) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 14 条 · 义务](行为规范003.lean#L911) · [第 15 条 · 全部条件](条文补录002.lean#L1861) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1534) · [第 17 条 · 制定编制主体](条文补录2201.lean#L779) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 19 条 · 加强工作](条文补录1701.lean#L506) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L536) · [第 21 条 · 可选行为逐份记录核对](条文补录9101.lean#L498) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L1160) · [第 23 条 · 罚款区间](数值规则.lean#L1142) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L386) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 29 条 · 何时开始施行](条文补录14202.lean#L1294) |
| [上海市排水与污水处理条例](原文/上海市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录15006.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L715) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L391) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L624) · [第 9 条 · 义务](行为规范003.lean#L941) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L566) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 12 条 · 一致关系核对](条文补录2701.lean#L753) · [第 13 条 · 义务](行为规范003.lean#L945) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 15 条 · 义务](行为规范003.lean#L949) · [第 16 条 · 分句条件义务](条文补录602.lean#L326) · [第 17 条 · 分句条件义务](条文补录602.lean#L339) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 20 条 · 分句条件义务](条文补录602.lean#L352) · [第 21 条 · 条件义务](条文补录402.lean#L1133) · [第 22 条 · 期限余量](数值规则.lean#L1155) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L1573) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 26 条 · 办理管理主体](条文补录2201.lean#L792) · [第 27 条 · 义务](行为规范003.lean#L953) · [第 28 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 29 条 · 规定要求核对](条文补录1401.lean#L728) · [第 30 条 · 主体许可行为](条文补录901.lean#L1546) · [第 31 条 · 义务](行为规范003.lean#L957) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 33 条 · 义务](行为规范003.lean#L961) · [第 34 条 · 标准规范核对](条文补录1401.lean#L741) · [第 35 条 · 普遍禁止](条文补录701.lean#L898) · [第 36 条 · 并列四项任务](条文补录1101.lean#L1287) · [第 37 条 · 义务](行为规范003.lean#L965) · [第 38 条 · 义务](行为规范003.lean#L969) · [第 39 条 · 义务](行为规范003.lean#L973) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L296) · [第 41 条 · 阶段义务](条文补录501.lean#L1198) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L365) · [第 43 条 · 义务](行为规范003.lean#L977) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L640) · [第 46 条 · 职责分工事项](条文补录801.lean#L1001) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L506) · [第 48 条 · 罚款区间](条文补录002.lean#L1878) · [第 49 条 · 罚款区间](条文补录002.lean#L1891) · [第 50 条 · 罚款区间](条文补录002.lean#L1904) · [第 51 条 · 罚款区间](条文补录002.lean#L1917) · [第 52 条 · 任一情形](条文补录002.lean#L1930) · [第 53 条 · 何时开始施行](条文补录14202.lean#L1322) |
| [上海市文化娱乐市场管理条例](原文/上海市文化娱乐市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L701) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L207) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 9 条 · 分句条件禁止](条文补录602.lean#L469) · [第 10 条 · 全部条件](条文补录002.lean#L1976) · [第 11 条 · 全部条件](条文补录002.lean#L1994) · [第 12 条 · 全部条件](条文补录002.lean#L2010) · [第 13 条 · 条件义务](条文补录402.lean#L1237) · [第 14 条 · 全部条件](条文补录002.lean#L2027) · [第 15 条 · 制定编制主体](条文补录2201.lean#L818) · [第 16 条 · 期限余量](数值规则.lean#L1198) · [第 17 条 · 阶段义务](条文补录501.lean#L1224) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 21 条 · 制定编制主体](条文补录2201.lean#L831) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 24 条 · 并列行为核对](条文补录2301.lean#L642) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L804) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L822) · [第 27 条 · 条件义务](条文补录402.lean#L1250) · [第 28 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 34 条 · 罚款区间](条文补录002.lean#L2045) · [第 35 条 · 罚款区间](条文补录002.lean#L2059) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 38 条 · 日数余量](条文补录002.lean#L2077) · [第 39 条 · 条件许可行为](条文补录901.lean#L1585) · [第 40 条 · 义务](行为规范004.lean#L78) · [第 41 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 43 条 · 何时开始施行](条文补录14203.lean#L14) |
| [上海市新建住宅交付使用许可规定](原文/上海市新建住宅交付使用许可规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1) | 11 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L1106) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L403) · [第 3 条 · 直接负责事项](条文补录801.lean#L1061) · [第 4 条 · 阶段义务](条文补录501.lean#L1237) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 6 条 · 期限余量](数值规则.lean#L1217) · [第 7 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L45) · [第 8 条 · 条件权利行使](条文补录901.lean#L1598) · [第 9 条 · 责令事项及前提核对](条文补录13701.lean#L443) · [第 10 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L227) · [第 11 条 · 何时开始施行](条文补录14203.lean#L42) |
| [上海市旅游条例](原文/上海市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 定义的列明主体择一核对](条文补录7301.lean#L116) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L417) · [第 4 条 · 协调关系核对](条文补录2701.lean#L831) · [第 5 条 · 义务](行为规范004.lean#L108) · [第 6 条 · 职责分工事项](条文补录801.lean#L1076) · [第 7 条 · 主体许可行为](条文补录901.lean#L1611) · [第 8 条 · 义务](行为规范004.lean#L112) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L161) · [第 10 条 · 阶段义务](条文补录501.lean#L1250) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L1202) · [第 12 条 · 义务](行为规范004.lean#L116) · [第 13 条 · 并列原则核对](条文补录1401.lean#L793) · [第 14 条 · 组织活动](条文补录1701.lean#L584) · [第 15 条 · 分句条件义务](条文补录602.lean#L508) · [第 16 条 · 义务](行为规范004.lean#L120) · [第 17 条 · 义务](行为规范004.lean#L124) · [第 18 条 · 分句条件义务](条文补录602.lean#L521) · [第 19 条 · 义务](行为规范004.lean#L128) · [第 20 条 · 义务](行为规范004.lean#L132) · [第 21 条 · 阶段义务](条文补录501.lean#L1263) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 23 条 · 加强工作](条文补录1701.lean#L597) · [第 24 条 · 义务](行为规范004.lean#L136) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L1216) · [第 26 条 · 义务](行为规范004.lean#L140) · [第 27 条 · 义务](行为规范004.lean#L144) · [第 28 条 · 义务](行为规范004.lean#L148) · [第 29 条 · 标准规范核对](条文补录1401.lean#L806) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L641) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 32 条 · 并列行为核对](条文补录2301.lean#L670) · [第 33 条 · 听取职责核对](条文补录2801.lean#L806) · [第 34 条 · 并列依据核对](条文补录2301.lean#L684) · [第 35 条 · 会同机构与办理环节](条文补录7501.lean#L176) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 37 条 · 规定要求核对](条文补录1401.lean#L819) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L840) · [第 39 条 · 清单权利适用](条文补录2001.lean#L447) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L1690) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 42 条 · 普遍禁止](条文补录701.lean#L911) · [第 43 条 · 条件义务](条文补录402.lean#L1276) · [第 44 条 · 义务](行为规范004.lean#L152) · [第 45 条 · 公示公开要求](条文补录2401.lean#L323) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 47 条 · 分句条件义务](条文补录602.lean#L534) · [第 48 条 · 逐项履行和适用性核对](条文补录7901.lean#L201) · [第 49 条 · 分项义务](条文补录302.lean#L582) · [第 50 条 · 清单义务适用](条文补录2001.lean#L461) · [第 51 条 · 如实提供](条文补录1201.lean#L1703) · [第 52 条 · 可选组织及规划](条文补录3101.lean#L1230) · [第 53 条 · 条件义务](条文补录402.lean#L1289) · [第 54 条 · 制度运行与推行核对](条文补录7201.lean#L716) · [第 55 条 · 列举情形之一](条文补录302.lean#L601) · [第 56 条 · 标准规范核对](条文补录1401.lean#L832) · [第 57 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 58 条 · 建立或设立事项](条文补录1601.lean#L1351) · [第 59 条 · 条件下的两项禁止](条文补录602.lean#L547) · [第 60 条 · 条件义务](条文补录402.lean#L1302) · [第 61 条 · 结合特定情况办理](条文补录1801.lean#L844) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L858) · [第 63 条 · 禁止行为](条文补录002.lean#L2091) · [第 64 条 · 逐项可选行为核对](条文补录7901.lean#L218) · [第 65 条 · 日数余量](条文补录002.lean#L2109) · [第 66 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 67 条 · 罚款区间](条文补录002.lean#L2122) · [第 68 条 · 罚款区间](数值规则.lean#L1230) · [第 69 条 · 罚款区间](条文补录002.lean#L2135) · [第 70 条 · 罚款区间](条文补录002.lean#L2148) · [第 71 条 · 单独分句中的履行义务](条文补录16401.lean#L371) · [第 72 条 · 条件授权分支核对](条文补录3701.lean#L1202) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 74 条 · 何时开始施行](条文补录14203.lean#L56) |
| [上海市村民委员会选举办法](原文/上海市村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 普遍禁止](条文补录701.lean#L1028) · [第 3 条 · 年满周岁](条文补录101.lean#L1349) · [第 4 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 5 条 · 直接负责事项](条文补录801.lean#L1166) · [第 6 条 · 分项义务](条文补录302.lean#L658) · [第 7 条 · 条件义务](条文补录402.lean#L1380) · [第 8 条 · 分项义务](条文补录302.lean#L678) · [第 9 条 · 年满周岁](条文补录101.lean#L1360) · [第 10 条 · 期限余量](数值规则.lean#L1269) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L671) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L895) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L317) · [第 14 条 · 清单义务适用](条文补录2001.lean#L475) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1332) · [第 16 条 · 数量上限](条文补录101.lean#L1377) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 18 条 · 立即办理](条文补录1202.lean#L65) · [第 19 条 · 过半数参选条件](条文补录21801.lean#L8) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L1286) · [第 21 条 · 日数余量](条文补录002.lean#L2203) · [第 22 条 · 义务](行为规范004.lean#L386) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L411) · [第 24 条 · 日数余量](条文补录002.lean#L2217) · [第 25 条 · 义务](行为规范004.lean#L390) · [第 26 条 · 列举情形之一](条文补录302.lean#L705) · [第 27 条 · 日数余量](条文补录002.lean#L2230) · [第 28 条 · 备选经办方的同案记录](条文补录12401.lean#L87) · [第 29 条 · 按参照援引核对办理](条文补录9401.lean#L449) · [第 30 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 31 条 · 条件与行为同案核对](条文补录8201.lean#L101) · [第 32 条 · 条件义务](条文补录402.lean#L1393) · [第 33 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L334) · [第 34 条 · 何时开始施行](条文补录14203.lean#L112) |
| [上海市查处车辆非法客运若干规定](原文/上海市查处车辆非法客运若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e) | 7 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L480) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 3 条 · 禁止分支的明文例外](条文补录11501.lean#L66) · [第 4 条 · 罚款区间](条文补录002.lean#L2249) · [第 5 条 · 罚款区间](条文补录002.lean#L2263) · [第 6 条 · 期限余量](数值规则.lean#L1283) · [第 7 条 · 何时开始施行](条文补录14203.lean#L126) |
| [上海市档案条例](原文/上海市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地域和事项](条文补录302.lean#L725) · [第 3 条 · 各级职责](条文补录701.lean#L1041) · [第 4 条 · 并列原则核对](条文补录1401.lean#L910) · [第 5 条 · 政策表述与事项](条文补录1902.lean#L1371) · [第 6 条 · 明示途径核对](条文补录2701.lean#L948) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L1385) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L237) · [第 9 条 · 分项义务](条文补录302.lean#L741) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1352) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [第 12 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 13 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 14 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L61) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L525) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L935) · [第 17 条 · 条件下的义务与禁止](条文补录602.lean#L703) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L1314) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L1399) · [第 20 条 · 分句条件义务](条文补录602.lean#L716) · [第 21 条 · 加强工作](条文补录1701.lean#L662) · [第 22 条 · 会同职责核对](条文补录2801.lean#L884) · [第 23 条 · 分句条件义务](条文补录602.lean#L729) · [第 24 条 · 并列义务](条文补录402.lean#L1419) · [第 25 条 · 分句条件义务](条文补录602.lean#L742) · [第 26 条 · 分句条件义务](条文补录602.lean#L755) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L858) · [第 28 条 · 义务](行为规范004.lean#L436) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L1413) · [第 31 条 · 期限余量](数值规则.lean#L1297) · [第 32 条 · 条件义务](条文补录402.lean#L1432) · [第 33 条 · 普遍禁止](条文补录701.lean#L1054) · [第 34 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 35 条 · 办理程度核对](条文补录2501.lean#L611) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L1855) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L191) · [第 38 条 · 并列三项任务](条文补录1101.lean#L1742) · [第 39 条 · 条件下的两项义务](条文补录602.lean#L768) · [第 40 条 · 鼓励与支持事项](条文补录1502.lean#L320) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L1874) · [第 42 条 · 列明手段与对应事项核对](条文补录9001.lean#L221) · [第 43 条 · 并列四项任务](条文补录1101.lean#L1755) · [第 44 条 · 并列行为核对](条文补录2301.lean#L754) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L1328) · [第 46 条 · 另有规定例外核对](条文补录8001.lean#L566) · [第 47 条 · 政策表述与事项](条文补录1902.lean#L1427) · [第 48 条 · 鼓励与支持事项](条文补录1502.lean#L334) · [第 49 条 · 并列行为核对](条文补录2301.lean#L768) · [第 50 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 52 条 · 及时办理](条文补录1202.lean#L91) · [第 53 条 · 义务](行为规范004.lean#L440) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L221) · [第 55 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L197) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 57 条 · 何时开始施行](条文补录002.lean#L2276) |
| [上海市民用机场地区管理条例](原文/上海市民用机场地区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L701) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 5 条 · 并列原则核对](条文补录1401.lean#L949) · [第 6 条 · 阶段义务](条文补录501.lean#L1367) · [第 7 条 · 依指定依据办理](条文补录1202.lean#L182) · [第 8 条 · 条件义务](条文补录402.lean#L1523) · [第 9 条 · 义务](行为规范004.lean#L548) · [第 10 条 · 义务](行为规范004.lean#L552) · [第 11 条 · 义务](行为规范004.lean#L556) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 14 条 · 条件下的两项义务](条文补录602.lean#L781) · [第 15 条 · 并列义务](条文补录402.lean#L1536) · [第 16 条 · 禁止行为](条文补录002.lean#L2410) · [第 17 条 · 分句条件义务](条文补录602.lean#L794) · [第 18 条 · 义务](行为规范004.lean#L560) · [第 19 条 · 并列三项任务](条文补录1101.lean#L1768) · [第 20 条 · 协助职责核对](条文补录2801.lean#L897) · [第 21 条 · 条件义务](条文补录402.lean#L1549) · [第 22 条 · 义务](行为规范004.lean#L564) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 24 条 · 义务](行为规范004.lean#L568) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 26 条 · 义务](行为规范004.lean#L572) · [第 27 条 · 禁止行为](条文补录002.lean#L2429) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L607) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 31 条 · 逐项禁令核对](条文补录4301.lean#L268) · [第 32 条 · 义务](行为规范004.lean#L576) · [第 33 条 · 逐项禁令核对](条文补录4301.lean#L284) · [第 34 条 · 禁止行为](条文补录002.lean#L2446) · [第 35 条 · 义务](行为规范004.lean#L580) · [第 36 条 · 禁止行为](条文补录002.lean#L2463) · [第 37 条 · 分句条件义务](条文补录602.lean#L807) · [第 38 条 · 禁止](行为规范004.lean#L584) · [第 39 条 · 义务](行为规范004.lean#L588) · [第 40 条 · 条件下的两项义务](条文补录602.lean#L820) · [第 41 条 · 义务](行为规范004.lean#L592) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 43 条 · 义务](行为规范004.lean#L596) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1794) · [第 45 条 · 义务](行为规范004.lean#L600) · [第 46 条 · 义务](行为规范004.lean#L604) · [第 47 条 · 期限余量](数值规则.lean#L1368) · [第 48 条 · 会同办理](条文补录1202.lean#L195) · [第 49 条 · 义务](行为规范004.lean#L608) · [第 50 条 · 及时办理](条文补录1202.lean#L208) · [第 51 条 · 法律行政法规转致](条文补录1001.lean#L1352) · [第 52 条 · 罚款区间](条文补录002.lean#L2485) · [第 53 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 54 条 · 阶段义务](条文补录501.lean#L1380) · [第 55 条 · 义务](行为规范004.lean#L612) · [第 56 条 · 条件授权分支核对](条文补录3701.lean#L1342) · [第 57 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 58 条 · 何时开始施行](条文补录14203.lean#L196) |
| [上海市水资源管理若干规定](原文/上海市水资源管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 层级履行核对](条文补录4701.lean#L283) · [第 3 条 · 直接负责事项](条文补录801.lean#L1241) · [第 4 条 · 阶段义务](条文补录501.lean#L1445) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L974) · [第 6 条 · 制定编制主体](条文补录2201.lean#L909) · [第 7 条 · 阶段义务](条文补录501.lean#L1458) · [第 8 条 · 义务](行为规范004.lean#L726) · [第 9 条 · 义务](行为规范004.lean#L730) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L326) · [第 11 条 · 并列义务](条文补录402.lean#L1692) · [第 12 条 · 期限余量](数值规则.lean#L1410) · [第 13 条 · 条件义务](条文补录402.lean#L1705) · [第 14 条 · 分句条件义务](条文补录602.lean#L950) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L923) · [第 16 条 · 向特定机关报告或申请](条文补录29201.lean#L62) · [第 17 条 · 标准规范核对](条文补录1401.lean#L975) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L922) · [第 19 条 · 义务](行为规范004.lean#L734) · [第 20 条 · 义务](行为规范004.lean#L738) · [第 21 条 · 主体许可行为](条文补录901.lean#L1741) · [第 22 条 · 义务](行为规范004.lean#L742) · [第 23 条 · 条件义务](条文补录402.lean#L1718) · [第 24 条 · 义务](行为规范004.lean#L746) · [第 25 条 · 义务](行为规范004.lean#L750) · [第 26 条 · 义务](行为规范004.lean#L754) · [第 27 条 · 义务](行为规范004.lean#L758) · [第 28 条 · 义务](行为规范004.lean#L762) · [第 29 条 · 罚款区间](条文补录002.lean#L2535) · [第 30 条 · 罚款区间](条文补录002.lean#L2550) · [第 31 条 · 罚款区间](条文补录003.lean#L14) · [第 32 条 · 罚款区间](条文补录003.lean#L27) · [第 33 条 · 何时开始施行](条文补录14203.lean#L266) |
| [上海市水路运输管理条例](原文/上海市水路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L41) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 5 条 · 义务](行为规范004.lean#L769) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L563) · [第 7 条 · 并列行为核对](条文补录2301.lean#L824) · [第 8 条 · 清单义务适用](条文补录2001.lean#L489) · [第 9 条 · 分项义务](条文补录302.lean#L829) · [第 10 条 · 并列行为核对](条文补录2301.lean#L838) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1432) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 13 条 · 提前量](条文补录101.lean#L1402) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L957) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 17 条 · 期限余量](数值规则.lean#L1425) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 19 条 · 先义务后禁止分句核对](条文补录4901.lean#L233) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L936) · [第 21 条 · 禁止](行为规范004.lean#L773) · [第 22 条 · 普遍禁止](条文补录701.lean#L1106) · [第 23 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L987) · [第 25 条 · 制定编制主体](条文补录2201.lean#L922) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1190) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L972) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1209) · [第 29 条 · 义务](行为规范004.lean#L777) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L1370) · [第 31 条 · 标准规范核对](条文补录1401.lean#L988) · [第 32 条 · 义务](行为规范004.lean#L781) · [第 33 条 · 义务](行为规范004.lean#L785) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 35 条 · 义务](行为规范004.lean#L789) · [第 36 条 · 同一记录可选事项核对](条文补录6701.lean#L683) · [第 37 条 · 义务](行为规范004.lean#L793) · [第 38 条 · 当时履责分支核对](条文补录3701.lean#L1384) · [第 39 条 · 清单禁止适用](条文补录2001.lean#L503) · [第 40 条 · 义务](行为规范004.lean#L797) · [第 41 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L266) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L431) · [第 43 条 · 追责前提及认定核对](条文补录13701.lean#L515) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 45 条 · 阶段义务](条文补录501.lean#L1471) · [第 46 条 · 条件许可行为](条文补录901.lean#L1754) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L206) · [第 48 条 · 按参照援引核对办理](条文补录9401.lean#L506) · [第 49 条 · 明列依据与办理记录核对](条文补录7401.lean#L761) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 51 条 · 何时开始施行](条文补录14203.lean#L280) |
| [上海市河道管理条例](原文/上海市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1) | 50 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L626) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 义务](行为规范004.lean#L804) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L776) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L641) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L300) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L1119) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 规划方案核对](条文补录1401.lean#L1001) · [第 11 条 · 条件义务](条文补录402.lean#L1731) · [第 12 条 · 并列行为核对](条文补录2301.lean#L852) · [第 13 条 · 阶段义务](条文补录501.lean#L1484) · [第 14 条 · 并列义务](条文补录402.lean#L1744) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L963) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L1398) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L987) · [第 18 条 · 条件禁止](条文补录402.lean#L1757) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L1412) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L335) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L1426) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L1440) · [第 23 条 · 分句条件义务](条文补录602.lean#L976) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L1002) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L989) · [第 26 条 · 条件义务](条文补录402.lean#L1770) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 29 条 · 适用语境与禁止行为](条文补录13801.lean#L640) · [第 30 条 · 会同办理](条文补录1202.lean#L299) · [第 31 条 · 阶段义务](条文补录501.lean#L1497) · [第 32 条 · 义务](行为规范004.lean#L808) · [第 33 条 · 前件合读与选择办理](条文补录15302.lean#L281) · [第 34 条 · 首项核对明列禁止](条文补录17501.lean#L222) · [第 35 条 · 各级职责](条文补录701.lean#L1132) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L1000) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L1017) · [第 38 条 · 制定编制主体](条文补录2201.lean#L935) · [第 39 条 · 义务](行为规范004.lean#L812) · [第 40 条 · 禁止](行为规范004.lean#L816) · [第 41 条 · 罚款区间](数值规则.lean#L1439) · [第 42 条 · 罚款区间](条文补录003.lean#L40) · [第 43 条 · 罚款上限](条文补录101.lean#L1413) · [第 44 条 · 罚款区间](条文补录003.lean#L53) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L1452) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L1454) · [第 48 条 · 义务](行为规范004.lean#L820) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 50 条 · 何时开始施行](条文补录14203.lean#L294) |
| [上海市测绘管理条例](原文/上海市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L516) · [第 2 条 · 地域和事项](条文补录302.lean#L887) · [第 3 条 · 释义的正向归入](条文补录21201.lean#L188) · [第 4 条 · 职责分工事项](条文补录801.lean#L1271) · [第 5 条 · 同句分段核对义务与义务](条文补录13001.lean#L120) · [第 6 条 · 义务与禁止](条文补录602.lean#L1015) · [第 7 条 · 条件下的两项义务](条文补录602.lean#L1028) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L191) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L206) · [第 10 条 · 转引依据与办理记录](条文补录13501.lean#L282) · [第 11 条 · 必经手续要求](条文补录3501.lean#L69) · [第 12 条 · 日数余量](条文补录003.lean#L66) · [第 13 条 · 决定审批主体](条文补录2201.lean#L948) · [第 14 条 · 全部条件](条文补录003.lean#L80) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L1472) · [第 18 条 · 条件禁止](条文补录402.lean#L1783) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1116) · [第 20 条 · 组织活动](条文补录1701.lean#L727) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 22 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 23 条 · 组织活动](条文补录1701.lean#L740) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L1492) · [第 25 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 27 条 · 未办手续禁止分支](条文补录14805.lean#L13) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L657) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 31 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 32 条 · 日数余量](条文补录003.lean#L97) · [第 33 条 · 周期办理](条文补录1202.lean#L312) · [第 34 条 · 义务](行为规范004.lean#L842) · [第 35 条 · 义务](行为规范004.lean#L846) · [第 36 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 37 条 · 会同办理](条文补录1202.lean#L325) · [第 38 条 · 罚款区间](数值规则.lean#L1452) · [第 39 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1469) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L446) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 44 条 · 何时开始施行](条文补录14203.lean#L322) |
| [上海市消费者权益保护条例](原文/上海市消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1482) · [第 3 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L1665) · [第 5 条 · 义务](行为规范004.lean#L853) · [第 6 条 · 义务](行为规范004.lean#L857) · [第 7 条 · 并列三项任务](条文补录1102.lean#L39) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L791) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1342) · [第 10 条 · 主体权利行使](条文补录901.lean#L1780) · [第 11 条 · 同句分段核对权利与权利](条文补录13001.lean#L138) · [第 12 条 · 条件权利行使](条文补录901.lean#L1793) · [第 13 条 · 同句分段核对权利与权利](条文补录13001.lean#L156) · [第 14 条 · 明文权利的行使记录](条文补录19201.lean#L79) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 16 条 · 明文权利的行使记录](条文补录19201.lean#L96) · [第 17 条 · 赔偿和致损归属核对](条文补录13701.lean#L533) · [第 18 条 · 主体权利行使](条文补录901.lean#L1806) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L1041) · [第 20 条 · 并列行为核对](条文补录2301.lean#L866) · [第 21 条 · 立即办理](条文补录1202.lean#L338) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L949) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1512) · [第 24 条 · 条件义务](条文补录402.lean#L1796) · [第 25 条 · 条件义务](条文补录402.lean#L1809) · [第 26 条 · 明示记载内容核对](条文补录3001.lean#L233) · [第 27 条 · 并列行为核对](条文补录2301.lean#L880) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L1482) · [第 29 条 · 分句条件义务](条文补录602.lean#L1054) · [第 30 条 · 期限余量](数值规则.lean#L1473) · [第 31 条 · 立即办理](条文补录1202.lean#L351) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L1067) · [第 34 条 · 分项禁止](条文补录302.lean#L903) · [第 35 条 · 单项禁止记录核对](条文补录10101.lean#L232) · [第 36 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1132) · [第 38 条 · 条件下的义务与禁止](条文补录602.lean#L1080) · [第 39 条 · 日数余量](条文补录003.lean#L112) · [第 40 条 · 条件义务](条文补录402.lean#L1822) · [第 41 条 · 条件义务](条文补录403.lean#L15) · [第 42 条 · 明示办理依据核对](条文补录6301.lean#L234) · [第 43 条 · 条件义务](条文补录403.lean#L28) · [第 44 条 · 鼓励事项](条文补录1502.lean#L474) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L1533) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L1532) · [第 47 条 · 义务限定核对·接收方](条文补录10001.lean#L432) · [第 48 条 · 阶段义务](条文补录501.lean#L1510) · [第 49 条 · 机构身份与可选事项记录](条文补录13401.lean#L100) · [第 50 条 · 义务](行为规范004.lean#L861) · [第 51 条 · 逐项职权核对](条文补录4301.lean#L300) · [第 52 条 · 并列行为核对](条文补录2301.lean#L894) · [第 53 条 · 并列义务](条文补录403.lean#L41) · [第 54 条 · 政策表述与事项](条文补录1902.lean#L1679) · [第 55 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 56 条 · 及时办理](条文补录1202.lean#L364) · [第 57 条 · 条件许可行为](条文补录901.lean#L1819) · [第 58 条 · 两项禁止](条文补录602.lean#L1093) · [第 59 条 · 可选办理方式](条文补录3101.lean#L1300) · [第 60 条 · 鼓励事项](条文补录1502.lean#L488) · [第 61 条 · 日数余量](条文补录003.lean#L133) · [第 62 条 · 工作日数余量](条文补录003.lean#L149) · [第 63 条 · 条件义务](条文补录403.lean#L54) · [第 64 条 · 分句条件义务](条文补录602.lean#L1106) · [第 65 条 · 可选行为记录](条文补录9901.lean#L791) · [第 66 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1148) · [第 67 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1361) · [第 68 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1228) · [第 69 条 · 工作措施与目标分列核对](条文补录10401.lean#L2121) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L2140) · [第 71 条 · 义务](行为规范004.lean#L865) · [第 72 条 · 公示公开要求](条文补录2401.lean#L349) · [第 73 条 · 鼓励与支持事项](条文补录1502.lean#L502) · [第 74 条 · 有外部责任规定时转引](条文补录10501.lean#L259) · [第 75 条 · 分句条件义务](条文补录602.lean#L1119) · [第 76 条 · 法律法规转致](条文补录1001.lean#L1495) · [第 77 条 · 倍数罚款](条文补录101.lean#L1424) · [第 78 条 · 罚款区间](条文补录003.lean#L165) · [第 79 条 · 倍数罚款](条文补录101.lean#L1438) · [第 80 条 · 罚款区间](条文补录003.lean#L179) · [第 81 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L299) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 83 条 · 参照执行与事项核对](条文补录8501.lean#L459) · [第 84 条 · 何时开始施行](条文补录003.lean#L192) |
| [上海市燃气条例](原文/上海市燃气条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L473) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1184) · [第 5 条 · 职责分工事项](条文补录801.lean#L1331) · [第 6 条 · 义务](行为规范004.lean#L909) · [第 7 条 · 义务](行为规范004.lean#L913) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L1707) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L1721) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L601) · [第 12 条 · 义务](行为规范004.lean#L917) · [第 13 条 · 鼓励事项](条文补录1502.lean#L530) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1027) · [第 15 条 · 义务](行为规范004.lean#L921) · [第 16 条 · 会同办理](条文补录1202.lean#L377) · [第 17 条 · 会同办理义务核对](条文补录4401.lean#L172) · [第 18 条 · 分项义务](条文补录302.lean#L1015) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L708) · [第 20 条 · 禁止行为](条文补录003.lean#L379) · [第 21 条 · 条件禁止](条文补录403.lean#L210) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1546) · [第 23 条 · 条件义务](条文补录403.lean#L223) · [第 24 条 · 办理管理主体](条文补录2201.lean#L974) · [第 25 条 · 分句条件义务](条文补录602.lean#L1223) · [第 26 条 · 义务](行为规范004.lean#L925) · [第 27 条 · 立即办理](条文补录1202.lean#L390) · [第 28 条 · 提前量](条文补录101.lean#L1455) · [第 29 条 · 条件下的两项义务](条文补录602.lean#L1236) · [第 30 条 · 并列义务](条文补录403.lean#L236) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L1559) · [第 32 条 · 禁止行为](条文补录003.lean#L403) · [第 33 条 · 条件义务](条文补录403.lean#L249) · [第 34 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 35 条 · 规定要求核对](条文补录1401.lean#L1040) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L1262) · [第 37 条 · 在字限定与同案行为核对](条文补录8101.lean#L341) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 39 条 · 义务](行为规范004.lean#L929) · [第 40 条 · 首项核对明列禁止](条文补录17501.lean#L264) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L1275) · [第 43 条 · 分句条件义务](条文补录602.lean#L1288) · [第 44 条 · 条件下的两项义务](条文补录602.lean#L1301) · [第 45 条 · 规划方案核对](条文补录1401.lean#L1053) · [第 46 条 · 条件下的两项义务](条文补录602.lean#L1314) · [第 47 条 · 义务](行为规范004.lean#L933) · [第 48 条 · 加强工作](条文补录1701.lean#L779) · [第 49 条 · 乡镇和街道职责](条文补录701.lean#L1197) · [第 50 条 · 并列三项任务](条文补录1102.lean#L52) · [第 51 条 · 义务](行为规范004.lean#L937) · [第 52 条 · 并列行为核对](条文补录2301.lean#L936) · [第 53 条 · 会同办理](条文补录1202.lean#L403) · [第 54 条 · 另有规定援引核对](条文补录8001.lean#L656) · [第 55 条 · 罚款区间](条文补录003.lean#L427) · [第 56 条 · 罚款区间](条文补录003.lean#L442) · [第 57 条 · 罚款上限](条文补录101.lean#L1468) · [第 58 条 · 罚款区间](数值规则.lean#L1530) · [第 59 条 · 罚款区间](条文补录003.lean#L459) · [第 60 条 · 罚款区间](条文补录003.lean#L474) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 62 条 · 何时开始施行](条文补录14203.lean#L364) |
| [上海市特种行业和公共场所治安管理条例](原文/上海市特种行业和公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 3 条 · 直接负责事项](条文补录801.lean#L1361) · [第 4 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 5 条 · 义务](行为规范004.lean#L999) · [第 6 条 · 日数余量](条文补录003.lean#L530) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L715) · [第 9 条 · 分项义务](条文补录302.lean#L1053) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 11 条 · 条件义务](条文补录403.lean#L262) · [第 12 条 · 分句条件义务](条文补录602.lean#L1340) · [第 13 条 · 分项义务](条文补录302.lean#L1075) · [第 14 条 · 义务](行为规范004.lean#L1003) · [第 15 条 · 义务](行为规范004.lean#L1007) · [第 16 条 · 义务](行为规范004.lean#L1011) · [第 17 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L102) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 19 条 · 义务](行为规范004.lean#L1015) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L1573) · [第 21 条 · 罚款区间](条文补录003.lean#L544) · [第 22 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L317) · [第 23 条 · 罚款区间](数值规则.lean#L1556) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 26 条 · 何时开始施行](条文补录003.lean#L558) |
| [上海市生活垃圾管理条例](原文/上海市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 2 条 · 地域和事项](条文补录302.lean#L1156) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1380) · [第 4 条 · 可选行为记录](条文补录15007.lean#L12) · [第 5 条 · 义务](行为规范004.lean#L1108) · [第 6 条 · 直接负责事项](条文补录801.lean#L1391) · [第 7 条 · 义务](行为规范004.lean#L1112) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L1078) · [第 9 条 · 义务](行为规范004.lean#L1116) · [第 10 条 · 支持事项](条文补录1502.lean#L614) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L962) · [第 12 条 · 义务](行为规范004.lean#L1120) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L1091) · [第 14 条 · 条件义务](条文补录403.lean#L327) · [第 15 条 · 鼓励事项](条文补录1502.lean#L628) · [第 16 条 · 并列两项任务](条文补录1102.lean#L156) · [第 17 条 · 义务](行为规范004.lean#L1124) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L1104) · [第 19 条 · 条件义务](条文补录403.lean#L340) · [第 20 条 · 条件义务](条文补录403.lean#L353) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L1117) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 23 条 · 义务](行为规范004.lean#L1128) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L1001) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L1236) · [第 26 条 · 并列义务](条文补录403.lean#L366) · [第 27 条 · 条件义务](条文补录403.lean#L379) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L759) · [第 29 条 · 分句条件义务](条文补录602.lean#L1392) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 31 条 · 并列两项任务](条文补录1102.lean#L169) · [第 32 条 · 标准规范核对](条文补录1401.lean#L1105) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L821) · [第 34 条 · 逐项履行和适用性核对](条文补录7901.lean#L236) · [第 35 条 · 义务](行为规范004.lean#L1132) · [第 36 条 · 义务](行为规范004.lean#L1136) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L1791) · [第 38 条 · 并列两项任务](条文补录1102.lean#L182) · [第 39 条 · 明示途径核对](条文补录2701.lean#L1013) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L1598) · [第 41 条 · 村居委员会职责](条文补录701.lean#L1249) · [第 42 条 · 鼓励事项](条文补录1502.lean#L642) · [第 43 条 · 制定文件](条文补录1601.lean#L1611) · [第 44 条 · 政策表述与事项](条文补录1902.lean#L1805) · [第 45 条 · 将字限定与同案行为核对](条文补录8101.lean#L356) · [第 46 条 · 社会公开](条文补录1202.lean#L416) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L836) · [第 48 条 · 及时办理](条文补录1202.lean#L429) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L1026) · [第 50 条 · 会同办理](条文补录1202.lean#L442) · [第 51 条 · 并列两项任务](条文补录1102.lean#L195) · [第 52 条 · 制定编制主体](条文补录2201.lean#L987) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L1624) · [第 54 条 · 列举情形之一](条文补录302.lean#L1173) · [第 55 条 · 有外部责任规定时转引](条文补录10501.lean#L297) · [第 56 条 · 罚款区间](条文补录003.lean#L940) · [第 57 条 · 罚款区间](条文补录003.lean#L955) · [第 58 条 · 限期指令核对](条文补录2601.lean#L208) · [第 59 条 · 罚款区间](数值规则.lean#L1597) · [第 60 条 · 罚款区间](条文补录003.lean#L969) · [第 61 条 · 责令事项及前提核对](条文补录13701.lean#L551) · [第 62 条 · 任一情形](条文补录003.lean#L985) · [第 63 条 · 同句分段核对义务与义务](条文补录13001.lean#L174) · [第 64 条 · 转引依据与办理记录](条文补录14815.lean#L42) · [第 65 条 · 何时开始施行](条文补录003.lean#L1002) |
| [上海市社区公共文化服务规定](原文/上海市社区公共文化服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 地域和事项](条文补录302.lean#L1319) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1418) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L843) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L1104) · [第 7 条 · 规定要求核对](条文补录1401.lean#L1144) · [第 8 条 · 条件许可行为](条文补录902.lean#L155) · [第 9 条 · 直接负责事项](条文补录801.lean#L1466) · [第 10 条 · 可选办理方式](条文补录3101.lean#L1356) · [第 11 条 · 义务](行为规范005.lean#L120) · [第 12 条 · 明示途径核对](条文补录2701.lean#L1117) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L1945) · [第 14 条 · 支持事项](条文补录1502.lean#L754) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L1130) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1552) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 18 条 · 提前量](条文补录101.lean#L1579) · [第 19 条 · 单类引用要求核对](条文补录14804.lean#L12) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L827) · [第 21 条 · 条件义务](条文补录403.lean#L470) · [第 22 条 · 周期办理](条文补录1202.lean#L546) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L1650) · [第 24 条 · 义务](行为规范005.lean#L124) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L2254) · [第 26 条 · 鼓励事项](条文补录1502.lean#L768) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L250) · [第 28 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L312) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L1703) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 31 条 · 罚款区间](数值规则.lean#L1626) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1716) · [第 33 条 · 何时开始施行](条文补录14203.lean#L434) |
| [上海市种子条例](原文/上海市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15005.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L1374) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L1130) · [第 4 条 · 并列两项任务](条文补录1102.lean#L312) · [第 5 条 · 职责分工事项](条文补录801.lean#L1496) · [第 6 条 · 义务](行为规范005.lean#L158) · [第 7 条 · 周期办理](条文补录1202.lean#L585) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L598) · [第 9 条 · 并列两项任务](条文补录1102.lean#L325) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1572) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L1143) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L1496) · [第 13 条 · 办理程度核对](条文补录2501.lean#L780) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [第 15 条 · 条件义务](条文补录403.lean#L496) · [第 16 条 · 禁止](行为规范005.lean#L162) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L1092) · [第 18 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L65) · [第 19 条 · 条件义务](条文补录403.lean#L509) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L538) · [第 21 条 · 并列两项任务](条文补录1102.lean#L338) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1475) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L219) · [第 24 条 · 并列五项任务](条文补录1102.lean#L351) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L1000) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L1013) · [第 27 条 · 支持事项](条文补录1502.lean#L796) · [第 28 条 · 阶段义务](条文补录501.lean#L1640) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 30 条 · 阶段义务](条文补录501.lean#L1653) · [第 31 条 · 条件义务](条文补录403.lean#L522) · [第 32 条 · 义务](行为规范005.lean#L166) · [第 33 条 · 条件许可行为](条文补录902.lean#L168) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 35 条 · 分句条件义务](条文补录602.lean#L1509) · [第 36 条 · 制定文件](条文补录1601.lean#L1663) · [第 37 条 · 依指定依据办理](条文补录1202.lean#L611) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L1959) · [第 39 条 · 并列两项任务](条文补录1102.lean#L364) · [第 40 条 · 并列四项任务](条文补录1102.lean#L377) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 42 条 · 加强工作](条文补录1701.lean#L870) · [第 43 条 · 加强工作](条文补录1701.lean#L883) · [第 44 条 · 本法规的违反与遵守](条文补录32601.lean#L36) · [第 45 条 · 主体权利行使](条文补录902.lean#L181) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L316) · [第 47 条 · 罚款区间](数值规则.lean#L1654) · [第 48 条 · 本法规的直接适用与参照](条文补录32603.lean#L8) · [第 49 条 · 何时开始施行](条文补录003.lean#L1125) |
| [上海市统计条例](原文/上海市统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L281) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L487) · [第 3 条 · 义务](行为规范005.lean#L389) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L1122) · [第 5 条 · 适用语境与禁止行为](条文补录13801.lean#L861) · [第 6 条 · 义务](行为规范005.lean#L393) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L2520) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L858) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L2539) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L1137) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1780) · [第 12 条 · 依法履行事项核对](条文补录5501.lean#L180) · [第 13 条 · 义务](行为规范005.lean#L397) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L911) · [第 15 条 · 督促职责核对](条文补录2801.lean#L1027) · [第 16 条 · 依指定依据办理](条文补录1202.lean#L780) · [第 17 条 · 层级履行核对](条文补录4701.lean#L403) · [第 18 条 · 决定审批主体](条文补录2201.lean#L1026) · [第 19 条 · 义务](行为规范005.lean#L401) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 21 条 · 期限余量](数值规则.lean#L1693) · [第 22 条 · 义务分支的明文例外](条文补录11501.lean#L102) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 25 条 · 义务](行为规范005.lean#L405) · [第 26 条 · 选项和义务分句分别核对](条文补录10301.lean#L140) · [第 27 条 · 义务](行为规范005.lean#L409) · [第 28 条 · 制度建立和完善分项核对](条文补录14816.lean#L26) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L601) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 31 条 · 一致关系核对](条文补录2701.lean#L1260) · [第 32 条 · 制定文件](条文补录1601.lean#L1793) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 34 条 · 协助职责核对](条文补录2801.lean#L1040) · [第 35 条 · 义务](行为规范005.lean#L413) · [第 36 条 · 条件义务](条文补录403.lean#L730) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L589) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L318) · [第 39 条 · 并列行为核对](条文补录2301.lean#L1062) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L222) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 42 条 · 处分对象及认定核对](条文补录13701.lean#L569) · [第 43 条 · 何时开始施行](条文补录14203.lean#L546) |
| [上海市绿化条例](原文/上海市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 义务](行为规范005.lean#L420) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L926) · [第 5 条 · 主体许可行为](条文补录902.lean#L259) · [第 6 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L147) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 8 条 · 义务](行为规范005.lean#L424) · [第 9 条 · 明确事项核对](条文补录3001.lean#L246) · [第 10 条 · 义务](行为规范005.lean#L428) · [第 11 条 · 阶段义务](条文补录501.lean#L1692) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L1039) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L1057) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 15 条 · 比例下限](条文补录101.lean#L1656) · [第 16 条 · 阶段义务](条文补录501.lean#L1705) · [第 17 条 · 数量上限](条文补录101.lean#L1677) · [第 18 条 · 规定要求核对](条文补录1401.lean#L1209) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L641) · [第 20 条 · 阶段义务](条文补录501.lean#L1718) · [第 21 条 · 义务](行为规范005.lean#L432) · [第 22 条 · 工作日数余量](条文补录003.lean#L1182) · [第 23 条 · 办理管理主体](条文补录2201.lean#L1039) · [第 24 条 · 条件义务](条文补录403.lean#L743) · [第 25 条 · 义务](行为规范005.lean#L436) · [第 26 条 · 分项义务](条文补录302.lean#L1536) · [第 27 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 28 条 · 工作日数余量](条文补录003.lean#L1195) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L497) · [第 30 条 · 工作日数余量](条文补录003.lean#L1217) · [第 31 条 · 期限余量](数值规则.lean#L1708) · [第 32 条 · 工作日数余量](条文补录003.lean#L1239) · [第 33 条 · 规定要求核对](条文补录1401.lean#L1222) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L658) · [第 36 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 37 条 · 禁止行为](条文补录003.lean#L1254) · [第 38 条 · 义务](行为规范005.lean#L440) · [第 39 条 · 并列两项任务](条文补录1102.lean#L546) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L147) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 42 条 · 罚款区间](条文补录003.lean#L1273) · [第 43 条 · 责令改正事项核对](条文补录8901.lean#L116) · [第 44 条 · 转引依据与办理记录](条文补录13501.lean#L314) · [第 45 条 · 责令改正事项核对](条文补录8901.lean#L131) · [第 46 条 · 明列经办方与办理记录](条文补录12401.lean#L162) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L194) · [第 49 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 50 条 · 何时开始施行](条文补录14203.lean#L560) |
| [上海市绿色建筑条例](原文/上海市绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1571) · [第 2 条 · 地域和事项](条文补录302.lean#L1554) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 4 条 · 并列两项任务](条文补录1102.lean#L559) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L624) · [第 6 条 · 政策表述与事项](条文补录1903.lean#L293) · [第 7 条 · 鼓励和支持措施的记录](条文补录21101.lean#L677) · [第 8 条 · 会同办理](条文补录1202.lean#L793) · [第 9 条 · 义务](行为规范005.lean#L447) · [第 10 条 · 明示途径核对](条文补录2701.lean#L1273) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L1136) · [第 12 条 · 义务](行为规范005.lean#L451) · [第 13 条 · 鼓励事项](条文补录1502.lean#L1090) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L1286) · [第 15 条 · 并列两项任务](条文补录1102.lean#L572) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L266) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L1566) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 19 条 · 分句条件义务](条文补录602.lean#L1626) · [第 20 条 · 分句条件义务](条文补录602.lean#L1639) · [第 21 条 · 义务](行为规范005.lean#L455) · [第 22 条 · 分句条件义务](条文补录602.lean#L1652) · [第 23 条 · 条件下的两项义务](条文补录602.lean#L1665) · [第 24 条 · 办理场合下的义务记录](条文补录12301.lean#L98) · [第 25 条 · 及时办理](条文补录1202.lean#L806) · [第 26 条 · 分项义务](条文补录302.lean#L1571) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1104) · [第 28 条 · 阶段义务](条文补录501.lean#L1731) · [第 29 条 · 分句条件义务](条文补录602.lean#L1678) · [第 30 条 · 鼓励事项](条文补录1502.lean#L1118) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L1691) · [第 32 条 · 层级履行核对](条文补录4701.lean#L418) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L2558) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L2577) · [第 36 条 · 支持事项](条文补录1502.lean#L1132) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L2596) · [第 38 条 · 加强工作](条文补录1701.lean#L909) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [第 40 条 · 义务](行为规范005.lean#L459) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L746) · [第 42 条 · 罚款区间](条文补录003.lean#L1286) · [第 43 条 · 罚款区间](数值规则.lean#L1725) · [第 44 条 · 罚款区间](条文补录003.lean#L1300) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L501) · [第 46 条 · 何时开始施行](条文补录14203.lean#L574) |
| [上海市航道条例](原文/上海市航道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1616) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L515) · [第 3 条 · 根据实际情况办理](条文补录1801.lean#L1182) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L641) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L910) · [第 6 条 · 并列四项任务](条文补录1102.lean#L611) · [第 7 条 · 层级履行核对](条文补录4701.lean#L433) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L221) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1712) · [第 12 条 · 会同分工核对](条文补录4401.lean#L188) · [第 13 条 · 规定要求核对](条文补录1401.lean#L1248) · [第 14 条 · 条件下的两项义务](条文补录602.lean#L1717) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L330) · [第 16 条 · 义务](行为规范005.lean#L579) · [第 17 条 · 分句条件义务](条文补录602.lean#L1730) · [第 18 条 · 制定文件](条文补录1602.lean#L25) · [第 19 条 · 并列两项任务](条文补录1102.lean#L624) · [第 20 条 · 条件义务](条文补录403.lean#L847) · [第 21 条 · 条件禁止](条文补录403.lean#L860) · [第 22 条 · 另有规定例外核对](条文补录8001.lean#L791) · [第 23 条 · 立即办理](条文补录1202.lean#L858) · [第 24 条 · 义务](行为规范005.lean#L583) · [第 25 条 · 条件禁止](条文补录403.lean#L873) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L1732) · [第 27 条 · 并列两项任务](条文补录1102.lean#L637) · [第 28 条 · 分句条件义务](条文补录602.lean#L1743) · [第 29 条 · 禁止行为](条文补录003.lean#L1327) · [第 30 条 · 条件义务](条文补录403.lean#L886) · [第 31 条 · 与字限定与同案行为核对](条文补录8101.lean#L386) · [第 32 条 · 征求职责核对](条文补录2801.lean#L1079) · [第 33 条 · 义务](行为规范005.lean#L587) · [第 34 条 · 条件义务](条文补录403.lean#L899) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L401) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L1752) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L373) · [第 38 条 · 任一情形](条文补录003.lean#L1343) · [第 39 条 · 罚款区间](数值规则.lean#L1787) · [第 40 条 · 罚款区间](条文补录003.lean#L1360) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L13) · [第 42 条 · 何时开始施行](条文补录14203.lean#L630) |
| [上海市船舶污染防治条例](原文/上海市船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1631) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L895) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 加强工作](条文补录1701.lean#L922) · [第 5 条 · 职责分工事项](条文补录801.lean#L1691) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L1195) · [第 7 条 · 政策表述与事项](条文补录1903.lean#L321) · [第 8 条 · 主体权利行使](条文补录902.lean#L337) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 10 条 · 条件下的两项义务](条文补录602.lean#L1756) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L861) · [第 12 条 · 义务限定核对·依据或标准](条文补录10001.lean#L495) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L1093) · [第 14 条 · 条件义务](条文补录403.lean#L912) · [第 15 条 · 并列义务](条文补录403.lean#L925) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 17 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L172) · [第 18 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L407) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L354) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L912) · [第 21 条 · 并列行为核对](条文补录2301.lean#L1076) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L929) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L639) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 25 条 · 标准规范核对](条文补录1401.lean#L1261) · [第 26 条 · 义务](行为规范005.lean#L594) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L1338) · [第 28 条 · 条件义务](条文补录403.lean#L938) · [第 29 条 · 义务](行为规范005.lean#L598) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L282) · [第 32 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L516) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L1208) · [第 34 条 · 条件义务](条文补录403.lean#L951) · [第 35 条 · 义务](行为规范005.lean#L602) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L1221) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L1769) · [第 39 条 · 立即办理](条文补录1202.lean#L871) · [第 40 条 · 条件下的两项义务](条文补录602.lean#L1782) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L1117) · [第 42 条 · 单类引用要求核对](条文补录5201.lean#L1182) · [第 43 条 · 单类引用要求核对](条文补录14804.lean#L27) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L416) · [第 45 条 · 与字限定与同案行为核对](条文补录8101.lean#L431) · [第 46 条 · 义务](行为规范005.lean#L606) · [第 47 条 · 义务](行为规范005.lean#L610) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L806) · [第 49 条 · 罚款区间](条文补录003.lean#L1373) · [第 50 条 · 罚款区间](条文补录003.lean#L1386) · [第 51 条 · 罚款区间](条文补录003.lean#L1401) · [第 52 条 · 罚款区间](条文补录003.lean#L1414) · [第 53 条 · 罚款区间](条文补录003.lean#L1427) · [第 54 条 · 罚款区间](条文补录003.lean#L1440) · [第 55 条 · 罚款区间](条文补录003.lean#L1453) · [第 56 条 · 罚款区间](数值规则.lean#L1800) · [第 57 条 · 罚款区间](条文补录003.lean#L1466) · [第 58 条 · 罚款区间](条文补录003.lean#L1479) · [第 59 条 · 罚款区间](条文补录003.lean#L1492) · [第 60 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 61 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L219) · [第 62 条 · 何时开始施行](条文补录003.lean#L1505) |
| [上海市节约用水条例](原文/上海市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1646) · [第 2 条 · 地域和事项](条文补录302.lean#L1689) · [第 3 条 · 普遍义务](条文补录701.lean#L1405) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1274) · [第 5 条 · 加强工作](条文补录1701.lean#L935) · [第 6 条 · 直接负责事项](条文补录801.lean#L1706) · [第 7 条 · 政策表述与事项](条文补录1903.lean#L335) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1532) · [第 10 条 · 明确事项核对](条文补录3001.lean#L272) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L1197) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L1351) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1551) · [第 14 条 · 加强工作](条文补录1701.lean#L948) · [第 15 条 · 期限余量](数值规则.lean#L1813) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L1212) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L1227) · [第 18 条 · 鼓励事项](条文补录1502.lean#L1160) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L1795) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 21 条 · 义务](行为规范005.lean#L617) · [第 22 条 · 加强工作](条文补录1701.lean#L961) · [第 23 条 · 并列两项任务](条文补录1102.lean#L650) · [第 24 条 · 条件义务](条文补录403.lean#L964) · [第 25 条 · 义务](行为规范005.lean#L621) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L923) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1174) · [第 28 条 · 政策表述与事项](条文补录1903.lean#L349) · [第 29 条 · 层级履行核对](条文补录4701.lean#L448) · [第 30 条 · 列明手段与对应事项核对](条文补录9001.lean#L296) · [第 31 条 · 鼓励事项](条文补录1502.lean#L1188) · [第 32 条 · 义务](行为规范005.lean#L625) · [第 33 条 · 职责分工事项](条文补录801.lean#L1721) · [第 34 条 · 明示途径核对](条文补录2701.lean#L1364) · [第 35 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L387) · [第 36 条 · 条件许可行为](条文补录902.lean#L350) · [第 37 条 · 义务](行为规范005.lean#L629) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L1242) · [第 39 条 · 义务](行为规范005.lean#L633) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L821) · [第 41 条 · 罚款区间](条文补录003.lean#L1518) · [第 42 条 · 何时开始施行](条文补录003.lean#L1533) |
| [上海市节约能源条例](原文/上海市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1661) · [第 2 条 · 地域和事项](条文补录302.lean#L1705) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1570) · [第 4 条 · 义务](行为规范005.lean#L640) · [第 5 条 · 鼓励与支持事项](条文补录1502.lean#L1202) · [第 6 条 · 加强工作](条文补录1701.lean#L974) · [第 7 条 · 政策表述与事项](条文补录1903.lean#L363) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L402) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 10 条 · 义务](行为规范005.lean#L644) · [第 11 条 · 义务](行为规范005.lean#L648) · [第 12 条 · 义务](行为规范005.lean#L652) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1772) · [第 14 条 · 义务](行为规范005.lean#L656) · [第 15 条 · 层级履行核对](条文补录4701.lean#L463) · [第 16 条 · 并列义务](条文补录403.lean#L977) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L836) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 19 条 · 会同办理](条文补录1202.lean#L884) · [第 20 条 · 义务](行为规范005.lean#L660) · [第 21 条 · 条件义务](条文补录403.lean#L990) · [第 22 条 · 义务](行为规范005.lean#L664) · [第 23 条 · 义务](行为规范005.lean#L668) · [第 24 条 · 禁止](行为规范005.lean#L672) · [第 25 条 · 义务](行为规范005.lean#L676) · [第 26 条 · 鼓励事项](条文补录1502.lean#L1216) · [第 27 条 · 政策表述与事项](条文补录1903.lean#L377) · [第 28 条 · 支持事项](条文补录1502.lean#L1230) · [第 29 条 · 义务](行为规范005.lean#L680) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L1047) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L1808) · [第 32 条 · 政策表述与事项](条文补录1903.lean#L391) · [第 33 条 · 义务](行为规范005.lean#L684) · [第 34 条 · 单项禁止记录核对](条文补录10101.lean#L272) · [第 35 条 · 阶段义务](条文补录501.lean#L1770) · [第 36 条 · 标准规范核对](条文补录1401.lean#L1287) · [第 37 条 · 阶段义务](条文补录501.lean#L1783) · [第 38 条 · 会同办理](条文补录1202.lean#L897) · [第 39 条 · 政策表述与事项](条文补录1903.lean#L405) · [第 40 条 · 义务](行为规范005.lean#L688) · [第 41 条 · 义务](行为规范005.lean#L692) · [第 42 条 · 义务](行为规范005.lean#L696) · [第 43 条 · 鼓励事项](条文补录1502.lean#L1244) · [第 44 条 · 制度运行与推行核对](条文补录7201.lean#L1196) · [第 45 条 · 义务](行为规范005.lean#L700) · [第 46 条 · 义务](行为规范005.lean#L704) · [第 47 条 · 义务](行为规范005.lean#L708) · [第 48 条 · 分句条件义务](条文补录602.lean#L1821) · [第 49 条 · 义务](行为规范005.lean#L712) · [第 50 条 · 义务](行为规范005.lean#L716) · [第 51 条 · 义务](行为规范005.lean#L720) · [第 52 条 · 义务](行为规范005.lean#L724) · [第 53 条 · 义务](行为规范005.lean#L728) · [第 54 条 · 义务](行为规范005.lean#L732) · [第 55 条 · 义务](行为规范005.lean#L736) · [第 56 条 · 义务](行为规范005.lean#L740) · [第 57 条 · 义务](行为规范005.lean#L744) · [第 58 条 · 会同办理](条文补录1202.lean#L910) · [第 59 条 · 单类引用要求核对](条文补录5201.lean#L1257) · [第 60 条 · 政策表述与事项](条文补录1903.lean#L419) · [第 61 条 · 按项核对政策支持](条文补录9301.lean#L709) · [第 62 条 · 政策表述与事项](条文补录1903.lean#L433) · [第 63 条 · 条件许可行为](条文补录902.lean#L363) · [第 64 条 · 义务](行为规范005.lean#L748) · [第 65 条 · 工作措施与目标分列核对](条文补录10402.lean#L12) · [第 66 条 · 条件许可行为](条文补录902.lean#L376) · [第 67 条 · 政策表述与事项](条文补录1903.lean#L447) · [第 68 条 · 责令事项及前提核对](条文补录13701.lean#L587) · [第 69 条 · 罚款区间](条文补录003.lean#L1546) · [第 70 条 · 罚款区间](条文补录003.lean#L1559) · [第 71 条 · 罚款区间](条文补录003.lean#L1572) · [第 72 条 · 罚款区间](数值规则.lean#L1828) · [第 73 条 · 责令事项核对](条文补录2601.lean#L250) · [第 74 条 · 有外部责任规定时转引](条文补录10501.lean#L392) · [第 75 条 · 追责前提及认定核对](条文补录13701.lean#L605) · [第 76 条 · 分项释义同一对象核对](条文补录9201.lean#L251) · [第 77 条 · 何时开始施行](条文补录14203.lean#L644) |
| [上海市行业协会商会条例](原文/上海市行业协会商会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L624) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L236) · [第 3 条 · 机构身份与职责记录](条文补录13401.lean#L154) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L715) · [第 5 条 · 普遍禁止](条文补录701.lean#L1418) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1431) · [第 7 条 · 职责分工事项](条文补录801.lean#L1751) · [第 8 条 · 政策表述与事项](条文补录1903.lean#L475) · [第 9 条 · 支持事项](条文补录1502.lean#L1258) · [第 10 条 · 一致关系核对](条文补录2701.lean#L1377) · [第 11 条 · 办理管理主体](条文补录2201.lean#L1169) · [第 12 条 · 并列行为核对](条文补录2301.lean#L1090) · [第 13 条 · 并列行为核对](条文补录2301.lean#L1104) · [第 14 条 · 期限余量](数值规则.lean#L1854) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 17 条 · 逐项权利核对](条文补录4301.lean#L332) · [第 18 条 · 清单义务适用](条文补录2001.lean#L587) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L334) · [第 20 条 · 机构定位的正向归入](条文补录21201.lean#L232) · [第 21 条 · 适用语境与禁止行为](条文补录13801.lean#L946) · [第 22 条 · 可选事项明示除外核对](条文补录8601.lean#L263) · [第 23 条 · 分项禁止](条文补录302.lean#L1737) · [第 24 条 · 普遍禁止](条文补录701.lean#L1444) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L348) · [第 26 条 · 按项核对可选方式](条文补录9301.lean#L726) · [第 27 条 · 条件许可行为](条文补录902.lean#L389) · [第 28 条 · 按项核对可选方式](条文补录9301.lean#L743) · [第 29 条 · 政策表述与资格](条文补录1903.lean#L489) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L878) · [第 31 条 · 分项禁止](条文补录302.lean#L1757) · [第 32 条 · 支持事项](条文补录1502.lean#L1272) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L1130) · [第 34 条 · 阶段义务](条文补录501.lean#L1796) · [第 35 条 · 政策表述与事项](条文补录1903.lean#L503) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1286) · [第 37 条 · 单项政策用词核对](条文补录6401.lean#L238) · [第 38 条 · 工作措施与目标分列核对](条文补录10402.lean#L31) · [第 39 条 · 政策表述与事项](条文补录1903.lean#L517) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L1143) · [第 41 条 · 许可条件与依据](条文补录2101.lean#L1156) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L1272) · [第 43 条 · 条件义务](条文补录403.lean#L1016) · [第 44 条 · 主体许可行为](条文补录902.lean#L402) · [第 45 条 · 社会公开](条文补录1202.lean#L949) · [第 46 条 · 法律行政法规转致](条文补录1002.lean#L39) · [第 47 条 · 限期指令核对](条文补录2601.lean#L264) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L52) · [第 49 条 · 何时开始施行](条文补录14203.lean#L658) |
| [上海市计量监督管理条例](原文/上海市计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1676) · [第 2 条 · 地域和事项](条文补录302.lean#L1778) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L235) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L941) · [第 5 条 · 并列原则核对](条文补录1401.lean#L1300) · [第 6 条 · 义务](行为规范005.lean#L793) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L1302) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L760) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L1317) · [第 10 条 · 义务](行为规范005.lean#L797) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L988) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L1332) · [第 13 条 · 明列依据与办理记录核对](条文补录14801.lean#L26) · [第 14 条 · 鼓励事项](条文补录1502.lean#L1300) · [第 15 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 17 条 · 并列行为核对](条文补录2301.lean#L1118) · [第 18 条 · 并列行为核对](条文补录2301.lean#L1132) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L1580) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L1308) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 22 条 · 条件许可行为](条文补录902.lean#L415) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L1324) · [第 24 条 · 对字限定与同案行为核对](条文补录8101.lean#L446) · [第 25 条 · 组织实施主体](条文补录2201.lean#L1195) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L1792) · [第 27 条 · 规定要求核对](条文补录1401.lean#L1313) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L1211) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L1426) · [第 31 条 · 罚款上限](条文补录101.lean#L1828) · [第 32 条 · 罚款上限](条文补录101.lean#L1839) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 34 条 · 罚款上限](条文补录101.lean#L1850) · [第 35 条 · 罚款区间](条文补录003.lean#L1598) · [第 36 条 · 罚款区间](数值规则.lean#L1869) · [第 37 条 · 罚款区间](条文补录003.lean#L1611) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L826) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 40 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L266) · [第 41 条 · 何时开始施行](条文补录14203.lean#L686) |
| [上海市轨道交通管理条例](原文/上海市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1691) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 3 条 · 地域和事项](条文补录302.lean#L1795) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L980) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 6 条 · 各级职责](条文补录701.lean#L1457) · [第 7 条 · 义务](行为规范005.lean#L804) · [第 8 条 · 并列义务](条文补录403.lean#L1042) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L1313) · [第 10 条 · 义务](行为规范005.lean#L808) · [第 11 条 · 鼓励事项](条文补录1502.lean#L1314) · [第 12 条 · 义务](行为规范005.lean#L812) · [第 13 条 · 阶段义务](条文补录501.lean#L1822) · [第 14 条 · 规定要求核对](条文补录1401.lean#L1326) · [第 15 条 · 分句条件义务](条文补录603.lean#L53) · [第 16 条 · 义务](行为规范005.lean#L816) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L318) · [第 18 条 · 义务](行为规范005.lean#L820) · [第 19 条 · 义务](行为规范005.lean#L824) · [第 20 条 · 义务](行为规范005.lean#L828) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L351) · [第 22 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 23 条 · 义务](行为规范005.lean#L832) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L949) · [第 25 条 · 周期办理](条文补录1202.lean#L1001) · [第 26 条 · 义务](行为规范005.lean#L836) · [第 27 条 · 并列行为核对](条文补录2301.lean#L1146) · [第 28 条 · 条件下的两项义务](条文补录603.lean#L66) · [第 29 条 · 义务](行为规范005.lean#L840) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 31 条 · 分项禁止](条文补录302.lean#L1811) · [第 32 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L997) · [第 34 条 · 期限余量](数值规则.lean#L1882) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L623) · [第 36 条 · 义务](行为规范005.lean#L844) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [第 39 条 · 义务](行为规范005.lean#L848) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 41 条 · 禁止行为](条文补录003.lean#L1624) · [第 42 条 · 义务](行为规范005.lean#L852) · [第 43 条 · 阶段义务](条文补录502.lean#L15) · [第 44 条 · 分句条件义务](条文补录603.lean#L79) · [第 45 条 · 分句条件义务](条文补录603.lean#L92) · [第 46 条 · 及时办理](条文补录1202.lean#L1014) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L250) · [第 48 条 · 罚款区间](条文补录003.lean#L1641) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L389) · [第 50 条 · 罚款区间](条文补录003.lean#L1661) · [第 51 条 · 罚款上限](条文补录101.lean#L1861) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 53 条 · 赔偿和致损归属核对](条文补录14807.lean#L11) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L912) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L529) · [第 56 条 · 何时开始施行](条文补录14203.lean#L700) |
| [上海市道路运输管理条例](原文/上海市道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1721) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 直接负责事项](条文补录801.lean#L1796) · [第 4 条 · 义务](行为规范005.lean#L886) · [第 5 条 · 条件义务](条文补录403.lean#L1094) · [第 6 条 · 日数余量](条文补录003.lean#L1815) · [第 7 条 · 条件下的两项义务](条文补录603.lean#L118) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 9 条 · 并列义务](条文补录403.lean#L1107) · [第 10 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 11 条 · 制定编制主体](条文补录2201.lean#L1208) · [第 12 条 · 条件义务](条文补录403.lean#L1120) · [第 13 条 · 行使条件与完整事项](条文补录2101.lean#L1195) · [第 14 条 · 日数余量](条文补录003.lean#L1828) · [第 15 条 · 制度建设动作核对](条文补录7201.lean#L1241) · [第 16 条 · 同句分段核对义务与义务](条文补录13001.lean#L192) · [第 17 条 · 及时办理](条文补录1202.lean#L1053) · [第 18 条 · 义务](行为规范005.lean#L890) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L1347) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1066) · [第 21 条 · 条件义务](条文补录403.lean#L1133) · [第 22 条 · 政策表述与事项](条文补录1903.lean#L559) · [第 23 条 · 义务](行为规范005.lean#L894) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L1608) · [第 25 条 · 义务](行为规范005.lean#L898) · [第 26 条 · 条件义务](条文补录403.lean#L1146) · [第 27 条 · 分句条件义务](条文补录603.lean#L131) · [第 28 条 · 依指定依据办理](条文补录1202.lean#L1079) · [第 29 条 · 分项义务](条文补录303.lean#L14) · [第 30 条 · 阶段义务](条文补录502.lean#L67) · [第 31 条 · 分项义务](条文补录303.lean#L35) · [第 32 条 · 分项义务](条文补录303.lean#L55) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1832) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L430) · [第 35 条 · 罚款区间](数值规则.lean#L1910) · [第 36 条 · 分句条件义务](条文补录603.lean#L144) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L1622) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 39 条 · 何时开始施行](条文补录14203.lean#L728) |
| [上海市铁路安全管理条例](原文/上海市铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1736) · [第 2 条 · 地域和事项](条文补录303.lean#L108) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L46) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L1273) · [第 5 条 · 直接负责事项](条文补录801.lean#L1826) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 7 条 · 并列义务](条文补录403.lean#L1211) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L276) · [第 9 条 · 加强工作](条文补录1701.lean#L1026) · [第 10 条 · 义务](行为规范005.lean#L935) · [第 11 条 · 义务](行为规范005.lean#L939) · [第 12 条 · 规定要求核对](条文补录1401.lean#L1365) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L1650) · [第 14 条 · 条件义务](条文补录403.lean#L1224) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L677) · [第 16 条 · 期限余量](数值规则.lean#L1954) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L1454) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1199) · [第 19 条 · 条件下的两项义务](条文补录603.lean#L196) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 22 条 · 条件许可行为](条文补录902.lean#L519) · [第 23 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L113) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L1362) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1217) · [第 26 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 27 条 · 分项禁止](条文补录303.lean#L125) · [第 28 条 · 并列两项任务](条文补录1102.lean#L715) · [第 29 条 · 义务](行为规范005.lean#L943) · [第 30 条 · 分句条件义务](条文补录603.lean#L209) · [第 31 条 · 条件义务](条文补录403.lean#L1237) · [第 32 条 · 义务](行为规范005.lean#L947) · [第 33 条 · 义务](行为规范005.lean#L951) · [第 34 条 · 明示主体的整句履行义务](条文补录15010.lean#L11) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 36 条 · 义务](行为规范005.lean#L955) · [第 37 条 · 义务](行为规范005.lean#L959) · [第 38 条 · 另有规定援引核对](条文补录8001.lean#L881) · [第 39 条 · 罚款区间](条文补录003.lean#L1884) · [第 40 条 · 罚款区间](条文补录003.lean#L1898) · [第 41 条 · 罚款区间](条文补录003.lean#L1911) · [第 42 条 · 任一情形](条文补录003.lean#L1924) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L130) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L543) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L1377) · [第 46 条 · 何时开始施行](条文补录003.lean#L1940) |
| [上海市非机动车安全管理条例](原文/上海市非机动车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1751) · [第 2 条 · 地域和事项](条文补录303.lean#L236) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1417) · [第 4 条 · 义务](行为规范005.lean#L989) · [第 5 条 · 直接负责事项](条文补录801.lean#L1841) · [第 6 条 · 义务](行为规范005.lean#L993) · [第 7 条 · 制定编制主体](条文补录2201.lean#L1234) · [第 8 条 · 建立或设立事项](条文补录1602.lean#L116) · [第 9 条 · 义务](行为规范005.lean#L997) · [第 10 条 · 标准规范核对](条文补录1401.lean#L1430) · [第 11 条 · 依规办理核对](条文补录3801.lean#L320) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L364) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1271) · [第 14 条 · 期限余量](数值规则.lean#L2002) · [第 15 条 · 义务](行为规范005.lean#L1001) · [第 16 条 · 条件义务](条文补录403.lean#L1276) · [第 17 条 · 义务](行为规范005.lean#L1005) · [第 18 条 · 条件义务](条文补录403.lean#L1289) · [第 19 条 · 日数余量](条文补录003.lean#L2067) · [第 20 条 · 条件义务](条文补录403.lean#L1302) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L533) · [第 22 条 · 年满周岁](条文补录101.lean#L1963) · [第 23 条 · 鼓励事项](条文补录1502.lean#L1342) · [第 24 条 · 义务](行为规范005.lean#L1009) · [第 25 条 · 条件义务](条文补录403.lean#L1315) · [第 26 条 · 义务](行为规范005.lean#L1013) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L1133) · [第 28 条 · 条件权利行使](条文补录902.lean#L545) · [第 29 条 · 分句条件义务](条文补录603.lean#L287) · [第 30 条 · 日数余量](条文补录003.lean#L2085) · [第 31 条 · 义务](行为规范005.lean#L1017) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L828) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L845) · [第 34 条 · 分句明示机构与承办事项](条文补录16201.lean#L370) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 36 条 · 列举情形之一](条文补录303.lean#L252) · [第 37 条 · 鼓励事项](条文补录1502.lean#L1356) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L530) · [第 39 条 · 主体权利行使](条文补录902.lean#L558) · [第 40 条 · 法律行政法规转致](条文补录1002.lean#L169) · [第 41 条 · 明列经办方与办理记录](条文补录12401.lean#L177) · [第 42 条 · 罚款区间](条文补录003.lean#L2102) · [第 43 条 · 罚款区间](条文补录003.lean#L2115) · [第 44 条 · 罚款区间](条文补录003.lean#L2132) · [第 45 条 · 罚款区间](条文补录003.lean#L2152) · [第 46 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L351) · [第 47 条 · 分句条件义务](条文补录603.lean#L300) · [第 48 条 · 任一情形](条文补录003.lean#L2168) · [第 49 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 50 条 · 何时开始施行](条文补录14203.lean#L784) |
| [上海市预算审查监督条例](原文/上海市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L678) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L557) · [第 3 条 · 原则适用核对](条文补录3801.lean#L334) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L1111) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L388) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L1221) · [第 7 条 · 本地机关的归属和特定职务](条文补录31401.lean#L201) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L402) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L419) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L436) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L453) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L470) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L487) · [第 14 条 · 日数余量](条文补录003.lean#L2186) · [第 15 条 · 条件义务](条文补录403.lean#L1393) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L272) · [第 17 条 · 并列两项任务](条文补录1102.lean#L741) · [第 18 条 · 许可条件与方式](条文补录2101.lean#L1234) · [第 19 条 · 条件下的两项义务](条文补录603.lean#L326) · [第 20 条 · 两项义务分句核对](条文补录4901.lean#L352) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L962) · [第 22 条 · 义务与禁止](条文补录603.lean#L339) · [第 23 条 · 清单义务适用](条文补录2001.lean#L615) · [第 24 条 · 列明手段与对应事项核对](条文补录9001.lean#L326) · [第 25 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L862) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L182) · [第 28 条 · 前件和对应事项之事前办理](条文补录19501.lean#L548) · [第 29 条 · 前件和对应事项之事前办理](条文补录19501.lean#L566) · [第 30 条 · 前件和对应事项之事前办理](条文补录19501.lean#L584) · [第 31 条 · 及时办理](条文补录1202.lean#L1222) · [第 32 条 · 分句条件义务](条文补录603.lean#L352) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L504) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L369) · [第 36 条 · 报告报送要求](条文补录2401.lean#L427) · [第 37 条 · 期限余量](数值规则.lean#L2033) · [第 38 条 · 义务](行为规范005.lean#L1058) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L602) · [第 40 条 · 及时办理](条文补录1202.lean#L1235) · [第 41 条 · 按项核对审议与决定事项](条文补录9301.lean#L811) · [第 42 条 · 分项义务](条文补录303.lean#L346) · [第 43 条 · 前件合读与履行义务](条文补录15302.lean#L1325) · [第 44 条 · 及时办理](条文补录1202.lean#L1248) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L858) · [第 46 条 · 两项义务分句核对](条文补录4901.lean#L386) · [第 47 条 · 按项核对审议与决定事项](条文补录9301.lean#L828) · [第 48 条 · 分项义务](条文补录303.lean#L367) · [第 49 条 · 日数余量](条文补录003.lean#L2200) · [第 50 条 · 阶段义务](条文补录502.lean#L132) · [第 51 条 · 列举事项的分项归属](条文补录12801.lean#L199) · [第 52 条 · 列举事项的分项归属](条文补录12801.lean#L216) · [第 53 条 · 并列三项任务](条文补录1102.lean#L754) · [第 54 条 · 当时授权分支核对](条文补录3701.lean#L1734) · [第 55 条 · 遵照依据核对](条文补录2701.lean#L1390) · [第 56 条 · 听取审议职责核对](条文补录2801.lean#L1118) · [第 57 条 · 条件许可行为](条文补录902.lean#L597) · [第 58 条 · 建立与健全事项](条文补录1602.lean#L155) · [第 59 条 · 报告报送要求](条文补录2401.lean#L440) · [第 60 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L442) · [第 61 条 · 有外部责任规定时转引](条文补录10501.lean#L487) · [第 62 条 · 责令事项及前提核对](条文补录13701.lean#L659) · [第 63 条 · 刑事责任分支](条文补录1002.lean#L195) · [第 64 条 · 可选行为逐份记录核对](条文补录9101.lean#L696) · [第 65 条 · 何时开始施行](条文补录14203.lean#L826) |
| [上海市食品安全条例](原文/上海市食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5) | 115 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1796) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L986) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L1338) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L896) · [第 7 条 · 直接负责事项](条文补录801.lean#L1886) · [第 8 条 · 直接负责事项](条文补录801.lean#L1901) · [第 9 条 · 义务](行为规范005.lean#L1088) · [第 10 条 · 政策表述与事项](条文补录1903.lean#L657) · [第 11 条 · 纳入或列入事项](条文补录1602.lean#L168) · [第 12 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L417) · [第 13 条 · 义务](行为规范005.lean#L1092) · [第 14 条 · 义务](行为规范005.lean#L1096) · [第 15 条 · 条件下的两项义务](条文补录603.lean#L404) · [第 16 条 · 分句条件义务](条文补录603.lean#L417) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L1351) · [第 18 条 · 政策表述与事项](条文补录1903.lean#L671) · [第 19 条 · 条件义务](条文补录403.lean#L1432) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L1001) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L1407) · [第 22 条 · 鼓励事项](条文补录1502.lean#L1426) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1014) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L390) · [第 25 条 · 依指定依据办理](条文补录1202.lean#L1313) · [第 26 条 · 义务](行为规范005.lean#L1100) · [第 27 条 · 义务](行为规范005.lean#L1104) · [第 28 条 · 规定要求核对](条文补录1401.lean#L1456) · [第 29 条 · 义务](行为规范005.lean#L1108) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L551) · [第 31 条 · 义务](行为规范005.lean#L1112) · [第 32 条 · 义务](行为规范005.lean#L1116) · [第 33 条 · 条件义务](条文补录403.lean#L1445) · [第 34 条 · 数量下限](条文补录101.lean#L1980) · [第 35 条 · 逐项履行和适用性核对](条文补录7901.lean#L287) · [第 36 条 · 数量下限](条文补录101.lean#L1992) · [第 37 条 · 分项义务](条文补录303.lean#L424) · [第 38 条 · 并列行为核对](条文补录2301.lean#L1188) · [第 39 条 · 分项义务](条文补录303.lean#L446) · [第 40 条 · 条件下的两项义务](条文补录603.lean#L430) · [第 41 条 · 分项义务](条文补录303.lean#L467) · [第 42 条 · 条件义务](条文补录403.lean#L1458) · [第 43 条 · 及时办理](条文补录1202.lean#L1326) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 45 条 · 制定编制主体](条文补录2201.lean#L1247) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L1388) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L1364) · [第 48 条 · 并列两项任务](条文补录1102.lean#L793) · [第 49 条 · 条件义务](条文补录403.lean#L1471) · [第 50 条 · 分句条件义务](条文补录603.lean#L443) · [第 51 条 · 禁止行为](条文补录003.lean#L2214) · [第 52 条 · 单独分句中的履行义务](条文补录16401.lean#L569) · [第 53 条 · 期限余量](数值规则.lean#L2046) · [第 54 条 · 日数余量](条文补录003.lean#L2233) · [第 55 条 · 逐项履行核对](条文补录4301.lean#L380) · [第 56 条 · 规定要求核对](条文补录1401.lean#L1469) · [第 57 条 · 义务](行为规范005.lean#L1120) · [第 58 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1608) · [第 59 条 · 全部条件](条文补录003.lean#L2247) · [第 60 条 · 分句条件义务](条文补录603.lean#L456) · [第 61 条 · 按引导语核对前两项义务](条文补录16301.lean#L1031) · [第 62 条 · 如实提供](条文补录1202.lean#L1339) · [第 63 条 · 规定要求核对](条文补录1401.lean#L1482) · [第 64 条 · 义务](行为规范005.lean#L1124) · [第 65 条 · 分项义务](条文补录303.lean#L488) · [第 66 条 · 分项义务](条文补录303.lean#L508) · [第 67 条 · 数量下限](条文补录101.lean#L2005) · [第 68 条 · 义务](行为规范005.lean#L1128) · [第 69 条 · 义务](行为规范005.lean#L1132) · [第 70 条 · 鼓励事项](条文补录1502.lean#L1440) · [第 71 条 · 鼓励事项](条文补录1502.lean#L1454) · [第 72 条 · 及时办理](条文补录1202.lean#L1352) · [第 73 条 · 各级职责](条文补录701.lean#L1548) · [第 74 条 · 义务](行为规范005.lean#L1136) · [第 75 条 · 立即办理](条文补录1202.lean#L1365) · [第 76 条 · 依指定依据办理](条文补录1202.lean#L1378) · [第 77 条 · 依明示要求办理](条文补录1801.lean#L1377) · [第 78 条 · 并列义务](条文补录403.lean#L1484) · [第 79 条 · 许可条件与完整事项](条文补录2101.lean#L1260) · [第 80 条 · 义务](行为规范005.lean#L1140) · [第 81 条 · 制定编制主体](条文补录2201.lean#L1260) · [第 82 条 · 政策表述与事项](条文补录1903.lean#L685) · [第 83 条 · 前件与履行记录](条文补录10701.lean#L1129) · [第 84 条 · 义务](行为规范005.lean#L1144) · [第 85 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 86 条 · 义务](行为规范005.lean#L1148) · [第 87 条 · 工作日数余量](条文补录003.lean#L2264) · [第 88 条 · 及时办理](条文补录1202.lean#L1391) · [第 89 条 · 条件义务](条文补录403.lean#L1497) · [第 90 条 · 刑事责任分支](条文补录1002.lean#L221) · [第 91 条 · 罚款区间](条文补录003.lean#L2279) · [第 92 条 · 罚款区间](条文补录003.lean#L2294) · [第 93 条 · 罚款区间](条文补录003.lean#L2309) · [第 94 条 · 责令改正事项核对](条文补录8901.lean#L146) · [第 95 条 · 罚款区间](条文补录003.lean#L2328) · [第 96 条 · 罚款区间](条文补录003.lean#L2348) · [第 97 条 · 罚款区间](条文补录003.lean#L2362) · [第 98 条 · 罚款区间](条文补录003.lean#L2375) · [第 99 条 · 罚款区间](条文补录003.lean#L2394) · [第 100 条 · 罚款区间](条文补录003.lean#L2407) · [第 101 条 · 罚款区间](条文补录003.lean#L2423) · [第 102 条 · 罚款上限](条文补录101.lean#L2016) · [第 103 条 · 责令改正事项核对](条文补录8901.lean#L161) · [第 104 条 · 倍数罚款](条文补录101.lean#L2027) · [第 105 条 · 罚款区间](条文补录003.lean#L2438) · [第 106 条 · 罚款区间](条文补录003.lean#L2452) · [第 107 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L453) · [第 108 条 · 罚款区间](条文补录003.lean#L2466) · [第 109 条 · 明示承办与办理环节](条文补录6501.lean#L890) · [第 110 条 · 条件许可行为](条文补录902.lean#L610) · [第 111 条 · 罚款区间](条文补录003.lean#L2479) · [第 112 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1048) · [第 113 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L138) · [第 114 条 · 条内完整释义与用语一致性](条文补录19401.lean#L164) · [第 115 条 · 何时开始施行](条文补录14203.lean#L854) |
| [上海市饮用水水源保护条例](原文/上海市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1811) · [第 2 条 · 地域和事项](条文补录303.lean#L531) · [第 3 条 · 义务](行为规范005.lean#L1155) · [第 4 条 · 直接负责事项](条文补录801.lean#L1916) · [第 5 条 · 权利行使对象核对](条文补录2901.lean#L208) · [第 6 条 · 并列两项任务](条文补录1102.lean#L806) · [第 7 条 · 并列两项任务](条文补录1102.lean#L819) · [第 8 条 · 义务](行为规范005.lean#L1159) · [第 9 条 · 标准规范核对](条文补录1401.lean#L1495) · [第 10 条 · 普遍禁止](条文补录701.lean#L1561) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1065) · [第 12 条 · 分项禁止](条文补录303.lean#L548) · [第 13 条 · 另有规定援引核对](条文补录8001.lean#L896) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 15 条 · 义务](行为规范005.lean#L1163) · [第 16 条 · 依法许可事项核对](条文补录5501.lean#L194) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1379) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L587) · [第 20 条 · 条件下的两项义务](条文补录603.lean#L469) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L1404) · [第 22 条 · 政策表述与事项](条文补录1903.lean#L699) · [第 23 条 · 义务](行为规范005.lean#L1167) · [第 24 条 · 及时办理](条文补录1202.lean#L1404) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L232) · [第 26 条 · 义务](行为规范005.lean#L1171) · [第 27 条 · 罚款区间](条文补录003.lean#L2492) · [第 28 条 · 责令事项核对](条文补录2601.lean#L292) · [第 29 条 · 罚款区间](数值规则.lean#L2062) · [第 30 条 · 罚款区间](条文补录003.lean#L2512) · [第 31 条 · 法律法规转致](条文补录1002.lean#L234) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L425) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L208) · [第 34 条 · 何时开始施行](条文补录14203.lean#L868) |
| [上海港口条例](原文/上海港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1841) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L585) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L406) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1547) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1560) · [第 6 条 · 日数余量](条文补录004.lean#L14) · [第 7 条 · 义务与禁止](条文补录603.lean#L521) · [第 8 条 · 期限余量](数值规则.lean#L2089) · [第 9 条 · 义务](行为规范006.lean#L118) · [第 10 条 · 分句条件义务](条文补录603.lean#L534) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L1346) · [第 12 条 · 规定要求核对](条文补录1401.lean#L1573) · [第 13 条 · 分句条件义务](条文补录603.lean#L547) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L1429) · [第 15 条 · 义务](行为规范006.lean#L122) · [第 16 条 · 条件禁止](条文补录403.lean#L1536) · [第 17 条 · 层级履行核对](条文补录4701.lean#L553) · [第 18 条 · 并列原则核对](条文补录1401.lean#L1586) · [第 19 条 · 规定要求核对](条文补录1401.lean#L1599) · [第 20 条 · 条件下的两项义务](条文补录603.lean#L560) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1952) · [第 22 条 · 阶段义务](条文补录502.lean#L171) · [第 23 条 · 条件义务](条文补录403.lean#L1549) · [第 24 条 · 条件义务](条文补录403.lean#L1562) · [第 25 条 · 全部条件](条文补录004.lean#L28) · [第 26 条 · 条件下的两项义务](条文补录603.lean#L573) · [第 27 条 · 依指定依据办理](条文补录1202.lean#L1417) · [第 28 条 · 义务](行为规范006.lean#L126) · [第 29 条 · 并列两项任务](条文补录1102.lean#L897) · [第 30 条 · 义务](行为规范006.lean#L130) · [第 31 条 · 义务](行为规范006.lean#L134) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 33 条 · 并列义务](条文补录403.lean#L1575) · [第 34 条 · 及时办理](条文补录1202.lean#L1430) · [第 35 条 · 标准规范核对](条文补录1401.lean#L1612) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L1397) · [第 37 条 · 条件下的两项义务](条文补录603.lean#L586) · [第 38 条 · 分句条件义务](条文补录603.lean#L599) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L544) · [第 40 条 · 罚款区间](条文补录004.lean#L47) · [第 41 条 · 责令改正事项核对](条文补录8901.lean#L176) · [第 42 条 · 何时开始施行](条文补录14203.lean#L910) |
| [上海市人民代表大会常务委员会关于促进和保障崇明世界级生态岛建设的决定](原文/上海市人民代表大会常务委员会关于促进和保障崇明世界级生态岛建设的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab17a6da0) | 待核 | [原文第 31 行](原文/上海市人民代表大会常务委员会关于促进和保障崇明世界级生态岛建设的决定.md?plain=1#L31) · [节选 · 行为要求](条文节选.lean#L8) |
| [上海市人民代表大会常务委员会关于促进和保障浦东新区改革开放再出发实现新时代高质量发展的决定](原文/上海市人民代表大会常务委员会关于促进和保障浦东新区改革开放再出发实现新时代高质量发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6713c8e86041) | 待核 | [原文第 41 行](原文/上海市人民代表大会常务委员会关于促进和保障浦东新区改革开放再出发实现新时代高质量发展的决定.md?plain=1#L41) · [节选 · 行为要求](条文节选.lean#L33) |
| [上海市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定](原文/上海市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019319defb3d31b0) | 待核 | [原文第 30 行](原文/上海市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定.md?plain=1#L30) · [节选 · 行为要求](条文节选.lean#L58) |
| [上海市人民代表大会常务委员会关于加强本市基础通信管线管理的决定](原文/上海市人民代表大会常务委员会关于加强本市基础通信管线管理的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb1e61b01) | 待核 | [原文第 42 行](原文/上海市人民代表大会常务委员会关于加强本市基础通信管线管理的决定.md?plain=1#L42) · [节选 · 决定的起始日期](条文节选.lean#L83) |
| [上海市人民代表大会常务委员会关于市人民政府制定规章设定行政处罚罚款限额的规定](原文/上海市人民代表大会常务委员会关于市人民政府制定规章设定行政处罚罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d784f2026152d) | 待核 | [原文第 27 行](原文/上海市人民代表大会常务委员会关于市人民政府制定规章设定行政处罚罚款限额的规定.md?plain=1#L27) · [节选 · 通常的罚款设定上限](条文节选.lean#L102) |
| [上海市人民代表大会常务委员会关于支持和保障长三角地区更高质量一体化发展的决定](原文/上海市人民代表大会常务委员会关于支持和保障长三角地区更高质量一体化发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190169039ce23014aa) | 待核 | [原文第 53 行](原文/上海市人民代表大会常务委员会关于支持和保障长三角地区更高质量一体化发展的决定.md?plain=1#L53) · [节选 · 行为要求](条文节选.lean#L121) |
| [上海市人民代表大会常务委员会关于本市机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/上海市人民代表大会常务委员会关于本市机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6888227301690397be2014d9) | 待核 | [原文第 29 行](原文/上海市人民代表大会常务委员会关于本市机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md?plain=1#L29) · [节选 · 原机关继续承担职责](条文节选.lean#L146) |
