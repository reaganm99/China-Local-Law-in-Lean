# 南阳市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 709 / 709 个可计条号，其中 691 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南阳市中医药产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32)

索引公布日 2025-11-02，施行日 2026-01-01。

> 第一条　为了促进中医药产业发展，加快中医药强市建设，根据《中华人民共和国中医药法》、《河南省中医药条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法目的包括促进产业发展、加快强市建设。 -/
def coversLegislativePurposes (industryDevelopment strongCity : Bool) : Bool :=
  industryDevelopment && strongCity

theorem coversLegislativePurposesCases : coversLegislativePurposes true true = true ∧ coversLegislativePurposes true false = false := by decide

example : coversLegislativePurposes true true = true := by decide
example : coversLegislativePurposes true false = false := by decide
```

</details>

> 第十条　市、县（市）、区人民政府应当支持符合条件的道地中药材申报国家地理标志保护产品，注册地理标志商标。

[第 10 条 · 政府支持对象 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府支持对象。市、县（市）、区人民政府支持符合条件的道地中药材申报地理标志产品和注册地理标志商标。 -/
def eligibleForOriginSupport (authenticOrigin meetsConditions : Bool) : Bool :=
  authenticOrigin && meetsConditions

theorem eligibleForOriginSupportCases : eligibleForOriginSupport true true = true ∧ eligibleForOriginSupport true false = false := by decide

example : eligibleForOriginSupport true true = true := by decide
example : eligibleForOriginSupport true false = false := by decide
```

</details>

> 第十一条　中药材种植（养殖）应当严格管理农药、化肥、植物生长调节剂、饲料添加剂等农业投入品的使用，不得使用剧毒、高毒、高残留农药和国家禁止使用的其他物质。

[第 11 条 · 种植投入品合规 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种植投入品合规。严格管理农业投入品，并排除禁用物质。 -/
def inputManagementCompliant (strictManagement usesProhibited : Bool) : Bool :=
  strictManagement && !usesProhibited

theorem inputManagementCompliantCases : inputManagementCompliant true false = true ∧ inputManagementCompliant true true = false := by decide

example : inputManagementCompliant true false = true := by decide
example : inputManagementCompliant true true = false := by decide
```

</details>

> 第十二条　鼓励社会团体、企业制定高于国家标准、行业标准和地方标准的中药材团体标准、企业标准。

[第 12 条 · 较高标准 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 较高标准。鼓励制定同时高于国家、行业和地方标准的团体或企业标准。 -/
def aboveExistingStandards (aboveNational aboveIndustry aboveLocal : Bool) : Bool :=
  aboveNational && aboveIndustry && aboveLocal

theorem aboveExistingStandardsCases : aboveExistingStandards true true true = true ∧ aboveExistingStandards true false true = false := by decide

example : aboveExistingStandards true true true = true := by decide
example : aboveExistingStandards true false true = false := by decide
```

</details>

> 第十六条　鼓励和支持中药生产企业向中药材产地延伸产业链，在中药材产地建立中药材生产质量管理规范基地、定制药园、趁鲜加工基地和仓储物流基地等。

[第 16 条 · 产地产业链延伸 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产地产业链延伸。鼓励中药生产企业向产地延伸产业链，例如在产地建立仓储物流基地。 -/
def localLogisticsExample (isAtOrigin storageLogisticsBase : Bool) : Bool :=
  isAtOrigin && storageLogisticsBase

theorem localLogisticsExampleCases : localLogisticsExample true true = true ∧ localLogisticsExample false true = false := by decide

example : localLogisticsExample true true = true := by decide
example : localLogisticsExample false true = false := by decide
```

</details>

> 第十七条　市、县（市）、区人民政府应当引导并规范中药材产地趁鲜切制加工，实现中药材趁鲜切制加工与炮制一体化。
> 中药饮片应当按照国家药品标准炮制；国家药品标准没有规定的，应当按照省药品监督管理部门制定的炮制规范炮制。
> 加工和生产中药材、中药饮片、中成药、中药制剂，不得使用掺杂使假、染色增重、霉烂变质的中药材，不得违反规定采取硫熏等加工方式。

[第 17 条 · 标准适用顺序 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准适用顺序。有国家药品标准规定时适用国家标准，无规定时适用省药监部门制定的规范。 -/
def meetsApplicableStandard (hasNational meetsNational meetsProvincial : Bool) : Bool :=
  if hasNational then meetsNational else meetsProvincial

theorem meetsApplicableStandardCases : meetsApplicableStandard false false true = true ∧ meetsApplicableStandard true false true = false := by decide

example : meetsApplicableStandard false false true = true := by decide
example : meetsApplicableStandard true false true = false := by decide
```

</details>

> 第十八条　医疗机构可以按照法律规定，根据本医疗机构医师处方需要，在本医疗机构炮制、使用市场上没有供应的中药饮片，并对其炮制的中药饮片质量负责，保证药品安全。

[第 18 条 · 质量责任主体 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量责任主体。医疗机构对本机构依法炮制的中药饮片质量负责。 -/
def hasOwnPreparationResponsibility (medicalInstitution ownPreparation : Bool) : Bool :=
  medicalInstitution && ownPreparation

theorem hasOwnPreparationResponsibilityCases : hasOwnPreparationResponsibility true true = true ∧ hasOwnPreparationResponsibility true false = false := by decide

example : hasOwnPreparationResponsibility true true = true := by decide
example : hasOwnPreparationResponsibility true false = false := by decide
```

</details>

> 第十九条　鼓励和支持中医医疗机构建设符合中药制剂生产规范的制剂中心，推动医疗机构中药制剂共享和研发转化。
> 医疗机构配制的中药制剂品种，应当依法取得制剂批准文号。仅应用传统工艺配制的中药制剂品种，按照国家有关规定向省药品监督管理部门备案后即可配制，不需要取得制剂批准文号。
> 医疗机构配制的中药制剂，依法经省药品监督管理部门批准，可以在指定的医疗机构之间调剂使用。
> 市中医药主管部门会同市场监管部门按照程序向省药品监督管理部门推荐适宜调剂使用的医疗机构中药制剂品种目录。

[第 19 条 · 跨机构调剂审批 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨机构调剂审批。医疗机构制剂经省药监部门批准，可以在指定机构间调剂。 -/
def transferApprovalSatisfied (provincialApproval designatedInstitutions : Bool) : Bool :=
  provincialApproval && designatedInstitutions

theorem transferApprovalSatisfiedCases : transferApprovalSatisfied true true = true ∧ transferApprovalSatisfied true false = false := by decide

example : transferApprovalSatisfied true true = true := by decide
example : transferApprovalSatisfied true false = false := by decide
```

</details>

> 第二十三条　鼓励医疗机构、科研机构、高等院校依据张仲景学术理论，开展药食同源中药材的药膳、食疗基础理论研究，建立仲景药膳体系和食疗食养标准。
> 鼓励生产企业、餐饮企业生产销售以药食同源中药材为主要原料的药膳、食养产品，鼓励医疗机构、养生保健机构等提供药膳服务。

[第 23 条 · 研究倡导 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研究倡导。鼓励医疗机构、科研机构和高校依据张仲景学术理论开展相关食养基础理论研究。 -/
def foodResearchEncouraged (listedInstitution usesZhongjingTheory relevantBasicResearch : Bool) : Bool :=
  listedInstitution && usesZhongjingTheory && relevantBasicResearch

theorem foodResearchEncouragedCases : foodResearchEncouraged true true true = true ∧ foodResearchEncouraged true false true = false := by decide

example : foodResearchEncouraged true true true = true := by decide
example : foodResearchEncouraged true false true = false := by decide
```

</details>

> 第二十八条　鼓励医疗机构、科研机构、生产企业、高等院校等开展中药作用机理、质量控制及循证医学研究，促进经典名方、名老中医验方及医疗机构中药制剂的转化应用。
> 支持医疗机构、科研机构、生产企业、高等院校等发展中药炮制技术，创新生产制备工艺，开展中药新药、新型中药饮片、中药配方颗粒的研究、生产和应用，研发中医药健康产品、中药制药设备和以中医药理论为指导的医疗器械。

[第 28 条 · 质量控制研究 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量控制研究。鼓励医疗机构、科研机构、生产企业、高等院校等开展中药质量控制研究。 -/
def qualityResearchEncouraged (coveredInstitution herbalQualityResearch : Bool) : Bool :=
  coveredInstitution && herbalQualityResearch

theorem qualityResearchEncouragedCases : qualityResearchEncouraged true true = true ∧ qualityResearchEncouraged true false = false := by decide

example : qualityResearchEncouraged true true = true := by decide
example : qualityResearchEncouraged true false = false := by decide
```

</details>

> 第三十条　市、县（市）、区人民政府应当支持医疗机构、科研机构、生产企业、高等院校等建设人才培育平台，开展中医药技术技能培训，培养应用型、复合型、创新型、技能型中医药人才队伍。

[第 30 条 · 人才培育平台支持 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才培育平台支持。市、县（市）、区人民政府应支持有关单位建设中医药人才培育平台。 -/
def trainingPlatformSupport (coveredInstitution talentPlatform : Bool) : Bool :=
  coveredInstitution && talentPlatform

theorem trainingPlatformSupportCases : trainingPlatformSupport true true = true ∧ trainingPlatformSupport true false = false := by decide

example : trainingPlatformSupport true true = true := by decide
example : trainingPlatformSupport true false = false := by decide
```

</details>

> 第三十三条　提供中医养生保健服务的非医疗机构及其人员，不得开展中医医疗活动，不得进行带有中医医疗性质的宣传，不得假借中医药理论和术语开展虚假宣传，欺骗和误导消费者，牟取不正当利益。
> 中医药、卫生健康部门应当会同市场监管等有关部门，加强对中医养生保健机构的监督管理，依法查处养生保健服务中的虚假宣传和欺诈等行为。

[第 33 条 · 协同监管与虚假宣传查处 · 查看 Lean 形式化](南阳市中医药产业发展促进条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协同监管与虚假宣传查处。中医药、卫生健康部门会同市场监管等有关部门依法查处养生保健服务中的虚假宣传。 -/
def jointFalseAdvertisingEnforcement (medicineDepartment healthDepartment marketRegulator falseAdvertising : Bool) : Bool :=
  medicineDepartment && healthDepartment && marketRegulator && falseAdvertising

theorem jointFalseAdvertisingEnforcementCases : jointFalseAdvertisingEnforcement true true true true = true ∧ jointFalseAdvertisingEnforcement true true false true = false := by decide

example : jointFalseAdvertisingEnforcement true true true true = true := by decide
example : jointFalseAdvertisingEnforcement true true false true = false := by decide
```

</details>

### [南阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9)

索引公布日 2022-09-08，施行日 2022-10-01。

> 第六条　市、县(市）、区人民政府应当建立健全优化营商环境考核和激励机制，将优化营商环境工作纳入绩效考核体系，对做出显著成绩的单位和个人按照有关规定给予表彰奖励。

[第 6 条 · 市、县（市）、区人民政府 · 查看 Lean 形式化](南阳市优化营商环境条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）、区人民政府。建立健全营商环境考核和激励机制，将工作纳入绩效考核，对成绩显著的单位和个人按有关规定给予表彰奖励。 -/
def assessmentImplemented (mechanism performanceReview significantAchievement
    eligibleUnderRules recognition : Bool) : Bool :=
  mechanism && performanceReview &&
    (!(significantAchievement && eligibleUnderRules) || recognition)

theorem assessmentRequiresRecognition :
    assessmentImplemented true true true true false = false := by decide

example : assessmentImplemented true true true true true = true := by decide
example : assessmentImplemented true false false false false = false := by decide
example : assessmentImplemented true true false true false = true := by decide
```

</details>

> 第十一条　市、县(市）、区人民政府应当发挥政府引导作用，加强产业生态链建设，完善产业体系布局，降低市场主体采购、运输、生产、流通和交易成本，增强本地区产业发展的便利化水平。

[第 11 条 · 市、县（市）、区人民政府 · 查看 Lean 形式化](南阳市优化营商环境条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）、区人民政府。政府发挥引导作用，加强产业生态链、完善产业布局，降低采购、运输、生产、流通和交易成本，提高本地区产业发展便利化水平。 -/
def industrialDevelopmentImplemented (governmentGuidance ecosystem layout procurement
    transport production circulation transactions convenience : Bool) : Bool :=
  governmentGuidance && ecosystem && layout && procurement && transport &&
    production && circulation && transactions && convenience

theorem circulationCostIsIncluded :
    industrialDevelopmentImplemented true true true true true true false true true =
      false := by decide

example : industrialDevelopmentImplemented true true true true true true true true true =
    true := by decide
example : industrialDevelopmentImplemented true true true true true true true true false =
    false := by decide
```

</details>

> 第十三条　市、县(市）、区人民政府及其有关部门和工作人员应当依法保护市场主体经营自主权、财产权等合法权益，不得干预应当由市场主体依法自主决策的各类事项，不得对市场主体实施任何形式的摊派，不得干扰市场主体正常生产经营活动。

[第 13 条 · 经营自主权保护 · 查看 Lean 形式化](南阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营自主权保护。分别检查干预依法自主决策、摊派和干扰正常经营三项禁止行为。 -/
def businessProtectionCompliant
    (interferesWithLawfulDecisions imposesApportionment disruptsNormalOperations : Bool) : Bool :=
  !interferesWithLawfulDecisions && !imposesApportionment && !disruptsNormalOperations

theorem apportionmentViolatesBusinessProtection (interferes disrupts : Bool) :
    businessProtectionCompliant interferes true disrupts = false := by
  cases interferes <;> rfl

example : businessProtectionCompliant false false false = true := rfl
example : businessProtectionCompliant false false true = false := rfl
```

</details>

> 第十九条　市、县(市）、区人民政府可以设立创业投资引导基金，引导社会各类资本投资经济社会发展的重点领域和薄弱环节，支持外部性强、基础性、带动性、战略性特征明显的产业领域及中小企业创业成长，落实财政金融支持返乡创业政策。

[第 19 条 · 市、县（市）、区人民政府设立创业投资引导基金 · 查看 Lean 形式化](南阳市优化营商环境条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）、区人民政府设立创业投资引导基金。概括基金设立的可选择性及其引导资本、支持产业和中小企业、落实财政金融支持返乡创业政策的方向。 -/
def fundDirectionsMet (established priorityFields weakLinks spillovers foundational
    catalytic strategic smallBusinessGrowth returneePolicy : Bool) : Bool :=
  !established || (priorityFields && weakLinks && spillovers && foundational &&
    catalytic && strategic && smallBusinessGrowth && returneePolicy)

theorem fundIncludesReturneePolicy :
    fundDirectionsMet true true true true true true true true false = false := by decide

example : fundDirectionsMet true true true true true true true true true = true := by decide
example : fundDirectionsMet false false false false false false false false false =
    true := by decide
example : fundDirectionsMet true true true true true true true false true = false := by decide
```

</details>

> 第二十二条　市场主体因自然灾害、事故灾难或者公共卫生事件等突发事件造成生产经营困难的，市、县(市）、区人民政府应当依法及时制定救助、安置以及推动经济社会稳定持续发展的相关措施并组织实施。

[第 22 条 · 突发事件救助 · 查看 Lean 形式化](南阳市优化营商环境条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件救助。以突发事件造成市场主体生产经营困难为触发事实，检查及时依法制定并组织实施相关措施。 -/
def emergencyResponseCompliant
    (difficultyCausedByEmergency timelyLawfulFormulation organizedImplementation : Bool) : Bool :=
  !difficultyCausedByEmergency || (timelyLawfulFormulation && organizedImplementation)

theorem formulationAloneInsufficient :
    emergencyResponseCompliant true true false = false := rfl

example : emergencyResponseCompliant true true true = true := rfl
example : emergencyResponseCompliant true false true = false := rfl
example : emergencyResponseCompliant false false false = true := rfl
```

</details>

> 第三十六条　市、县(市）、区人民政府有关部门应当按照教育与处罚相结合原则，对市场主体实行下列柔性执法方式：
> （一）采用告知、建议、教育和劝导，预防违法违规行为；
> （二）采用约谈、告诫或者行政指导纠正轻微违法违规行为；
> （三）通过行政调解化解矛盾纠纷；
> （四）采用行政协议规范政府、行政机关和市场主体的权利和义务；
> （五）其他非强制性执法方式。

[第 36 条 · 轻微违法违规行为的柔性纠正 · 查看 Lean 形式化](南阳市优化营商环境条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法违规行为的柔性纠正。限定第二项列举的具体方式，用约谈、告诫或行政指导三项择一表示。 -/
def usesListedMinorCorrectionMethod (interview admonition guidance : Bool) : Bool :=
  interview || admonition || guidance

theorem administrativeGuidanceSuffices (interview admonition : Bool) :
    usesListedMinorCorrectionMethod interview admonition true = true := by
  cases interview <;> cases admonition <;> rfl

example : usesListedMinorCorrectionMethod false true false = true := rfl
example : usesListedMinorCorrectionMethod false false false = false := rfl
```

</details>

### [南阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门联动、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](南阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理实行统一领导、分级负责、属地管理、部门联动、公众参与和社会监督。 -/
def coversManagementPrinciples (unifiedLeadership tieredResponsibility territorialManagement agencyCoordination publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && territorialManagement && agencyCoordination && publicParticipation && socialOversight

theorem coversManagementPrinciplesCases : coversManagementPrinciples true true true true true true = true ∧ coversManagementPrinciples true true true true false true = false := by decide

example : coversManagementPrinciples true true true true true true = true := by decide
example : coversManagementPrinciples true true true true false true = false := by decide
```

</details>

> 第十条　城市市容和环境卫生责任人应当在其责任区履行下列责任：
> （一）保持市容整洁，对违规占道经营、店外经营和违规搭建、张贴、吊挂、堆放等行为予以劝阻、举报和投诉；
> （二）保持环境卫生整洁，无暴露垃圾、粪便、污水、渣土和引发病媒生物孳生的其他污染源，水域无明显聚集漂浮物和污染物；
> （三）按照规定设置或者维护环境卫生设施，保持整洁、完好；
> （四）及时清除积水、积雪、结冰；
> （五）其他应当履行的城市市容和环境卫生责任。

[第 10 条 · 责任区清除义务 · 查看 Lean 形式化](南阳市城市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区清除义务。责任人应当在责任区及时清除积水、积雪和结冰。 -/
def timelyWeatherCleanup (clearsWater clearsSnow clearsIce : Bool) : Bool :=
  clearsWater && clearsSnow && clearsIce

theorem timelyWeatherCleanupCases : timelyWeatherCleanup true true true = true ∧ timelyWeatherCleanup true true false = false := by decide

example : timelyWeatherCleanup true true true = true := by decide
example : timelyWeatherCleanup true true false = false := by decide
```

</details>

### [南阳市城市管理综合执法条例](https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638)

索引公布日 2022-05-26，施行日 2022-07-01。

> 第十二条　城市管理综合执法部门在执法过程中，发现违法行为不属于本部门管辖的，应当依法移送有管辖权的部门，受移送部门无正当理由不得拒绝。

[第 12 条 · 城市管理综合执法案件移送 · 查看 Lean 形式化](南阳市城市管理综合执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理综合执法案件移送。执法中发现违法行为超出管辖时依法向有管辖权的部门移送，受移送部门无正当理由不得拒绝 -/
def referralRequired (discoveredInEnforcement isViolation withinJurisdiction : Bool) : Bool :=
  discoveredInEnforcement && isViolation && !withinJurisdiction

def refusalProhibited (referred recipientHasJurisdiction validReason : Bool) : Bool :=
  referred && recipientHasJurisdiction && !validReason

theorem transferAndAcceptanceRequired :
    referralRequired true true false = true ∧ refusalProhibited true true false = true := by
  decide

example : referralRequired true true true = false := by decide
example : refusalProhibited true true true = false := by decide
```

</details>

> 第三十五条　有关行政主管部门发现同级城市管理综合执法部门有违法、不履行法定职责等行为，或者城市管理综合执法部门发现同级行政主管部门有不配合综合执法、不履行法定职责等行为，应当向对方提出书面建议，或者报请同级人民政府、上级行政主管部门依法予以处理。

[第 35 条 · 同级行政主管部门与综合执法部门的监督处理 · 查看 Lean 形式化](南阳市城市管理综合执法条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级行政主管部门与综合执法部门的监督处理。对所列履职问题，书面建议或报请同级政府、上级行政主管部门处理 -/
def mutualOversightDischarged (qualifyingFinding writtenAdvice reportedToGovernment
    reportedToSuperior : Bool) : Bool :=
  !qualifyingFinding || writtenAdvice || reportedToGovernment || reportedToSuperior

theorem mutualOversightRequiresResponse :
    mutualOversightDischarged true false false false = false := by decide

example : mutualOversightDischarged true true false false = true := by decide
example : mutualOversightDischarged true false true false = true := by decide
example : mutualOversightDischarged true false false true = true := by decide
```

</details>

### [南阳市学校食品安全管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0)

索引公布日 2025-08-25，施行日 2025-09-01。

> 第十二条　学校供餐单位使用的餐具、饮具和盛放直接入口食品的容器，使用前应当洗净、消毒，炊具、用具用后应当洗净，保持清洁。

[第 12 条 · 学校供餐单位餐饮器具清洁 · 查看 Lean 形式化](南阳市学校食品安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校供餐单位餐饮器具清洁。餐具、饮具和直接入口食品容器使用前洗净并消毒，炊具和用具用后洗净并保持清洁 -/
def tablewareReady (washedBefore disinfectedBefore : Bool) : Bool :=
  washedBefore && disinfectedBefore

def cookingToolsClean (washedAfter keptClean : Bool) : Bool :=
  washedAfter && keptClean

theorem tablewareRequiresBothBeforeUse :
    tablewareReady true false = false ∧ tablewareReady false true = false := by decide

example : tablewareReady true true = true := by decide
example : tablewareReady false false = false := by decide
example : cookingToolsClean true true = true := by decide
example : cookingToolsClean true false = false := by decide
```

</details>

### [南阳市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc)

索引公布日 2021-11-09，施行日 2022-01-01。

> 第三条　居民住宅区消防安全管理贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、居民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络，增强居民住宅区的火灾防控能力。

[第 3 条 · 管理机制 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机制。管理实行消防安全责任制，建立健全社会化消防工作网络。 -/
def fireManagementMechanisms (responsibilitySystem socialNetwork : Bool) : Bool :=
  responsibilitySystem && socialNetwork

theorem fireManagementMechanismsCases : fireManagementMechanisms true true = true ∧ fireManagementMechanisms true false = false := by decide

example : fireManagementMechanisms true true = true := by decide
example : fireManagementMechanisms true false = false := by decide
```

</details>

> 第八条　任何单位和个人都有依法维护消防安全、保护消防设施、预防火灾、报告火警的义务，有权对危害消防安全的行为进行制止和举报。

[第 8 条 · 举报权 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报权。单位或个人有权举报危害消防安全的行为。 -/
def canReportFireHazard (unitReporter individualReporter fireHazard : Bool) : Bool :=
  (unitReporter || individualReporter) && fireHazard

theorem canReportFireHazardCases : canReportFireHazard false true true = true ∧ canReportFireHazard false true false = false := by decide

example : canReportFireHazard false true true = true := by decide
example : canReportFireHazard false true false = false := by decide
```

</details>

> 第十五条　公安机关应当履行下列职责：
> （一）负责查处消防救援机构依法移送的消防安全违法行为；
> （二）协助开展火灾扑救和应急救援行动中消防车辆及其他救援车辆的通行、停靠等保障工作；
> （三）负责火灾扑救和应急救援现场及周边道路的交通管制、指挥、疏导工作。
> 公安派出所应当履行下列职责：
> （一）开展消防安全宣传教育，指导、督促村（居）民委员会、物业服务人等有关单位和个人落实消防安全措施；
> （二）开展日常消防监督检查，按照有关规定处理消防安全违法行为；
> （三）协助消防救援机构开展火灾扑救、应急救援和火灾事故调查；
> （四）法律、法规规定的其他职责。

[第 15 条 · 公安机关移送查处 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关移送查处。公安机关查处消防救援机构依法移送的消防安全违法行为。 -/
def investigateReferredViolation (lawfulFireRescueReferral fireViolation : Bool) : Bool :=
  lawfulFireRescueReferral && fireViolation

theorem investigateReferredViolationCases : investigateReferredViolation true true = true ∧ investigateReferredViolation false true = false := by decide

example : investigateReferredViolation true true = true := by decide
example : investigateReferredViolation false true = false := by decide
```

</details>

> 第十七条　物业服务人承接物业项目，应当与建设单位或者负有交接义务的物业管理单位按照相关规定和约定共同查验共用消防设施的设置以及完好状况，及时将查验结果书面报送住房城乡建设部门，并告知业主委员会或者全体业主。

[第 17 条 · 承接查验程序 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承接查验程序。物业承接中共同查验、及时向住建部门书面报送结果并告知业委会或全体业主。 -/
def handoverProcedureCompleted (jointInspection timelyWrittenSubmission ownerNotification : Bool) : Bool :=
  jointInspection && timelyWrittenSubmission && ownerNotification

theorem handoverProcedureCompletedCases : handoverProcedureCompleted true true true = true ∧ handoverProcedureCompleted true false true = false := by decide

example : handoverProcedureCompleted true true true = true := by decide
example : handoverProcedureCompleted true false true = false := by decide
```

</details>

> 第十八条　居民住宅区的物业服务人应当在管理区域内履行下列消防安全责任：
> （一）制定消防安全制度，确定消防安全管理人，对物业服务人员进行消防安全培训；
> （二）开展消防安全巡查，进行初起火灾扑救，对高层住宅建筑进行每日防火巡查，并做好记录；
> （三）按照规定每月至少进行一次防火检查，及时发现和消除火灾隐患，并做好记录；
> （四）对共用消防设施、器材和消防标志定期进行检测、维护保养，确保其完好有效，并做好记录；
> （五）制定灭火和应急疏散预案，定期开展消防演练；
> （六）按照规定在物业管理区域显著位置定期公示消防安全管理相关信息，设置消防知识宣传设施，开展消防安全宣传教育，定期向业主委员会和业主、物业使用人通报消防安全情况、提示消防安全风险；
> （七）高层住宅建筑的物业服务人应当按照规定建立微型消防站，配备必要的消防器材；
> （八）督促业主、物业使用人履行消防安全义务，对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止，不听劝阻、制止的，及时向乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门或者机构报告；
> （九）法律、法规规定的其他责任。

[第 18 条 · 月度防火检查和记录 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 月度防火检查和记录。每月至少检查一次并做好记录。 -/
def monthlyInspectionRecorded (inspections : Nat) (hasRecord : Bool) : Bool :=
  decide (1 ≤ inspections) && hasRecord

theorem monthlyInspectionBoundary :
    monthlyInspectionRecorded 1 true = true ∧
    monthlyInspectionRecorded 0 true = false := by decide

example : monthlyInspectionRecorded 1 true = true := by decide
example : monthlyInspectionRecorded 0 true = false := by decide
```

</details>

> 第二十一条　市、县（市、区）人民政府应当将公共消防设施与其他公共基础设施统一规划、统一设计、同步建设，做好消防救援站、市政消火栓、消防取水设施、智慧消防系统等公共消防设施及消防装备的规划、建设工作。

[第 21 条 · 公共基础设施建设协调 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共基础设施建设协调。政府应将公共消防设施与其他公共基础设施统一规划、统一设计、同步建设。 -/
def coordinatesPublicConstruction (jointPlanning jointDesign simultaneousConstruction : Bool) : Bool :=
  jointPlanning && jointDesign && simultaneousConstruction

theorem coordinatesPublicConstructionCases : coordinatesPublicConstruction true true true = true ∧ coordinatesPublicConstruction true true false = false := by decide

example : coordinatesPublicConstruction true true true = true := by decide
example : coordinatesPublicConstruction true true false = false := by decide
```

</details>

> 第二十二条　居民住宅区应当按照规定配置消防设施和器材，并保障其正常使用。
> 高层住宅建筑应当在公共区域的显著位置摆放灭火器材，按照规定配置自救呼吸器、逃生绳、救援哨、疏散用手电筒等疏散逃生器材。

[第 22 条 · 普通配置义务 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通配置义务。居民住宅区应按规定配置消防设施和器材并保障其正常使用。 -/
def generalEquipmentCompliance (lawfulProvision normalUseSecured : Bool) : Bool :=
  lawfulProvision && normalUseSecured

theorem generalEquipmentComplianceCases : generalEquipmentCompliance true true = true ∧ generalEquipmentCompliance true false = false := by decide

example : generalEquipmentCompliance true true = true := by decide
example : generalEquipmentCompliance true false = false := by decide
```

</details>

> 第二十七条　生产、储存、经营易燃易爆危险品的场所不得设置在居民住宅区，并应当与居民住宅区保持安全距离。
> 生产、储存、经营其他物品的场所与居住场所设置在同一建筑内的，应当按照消防技术标准和消防安全管理规定，采取防火分隔措施，设置报警、灭火和疏散等设施，加强用火、用电、用气等方面的管理。

[第 27 条 · 居民住宅区选址限制 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区选址限制。生产、储存、经营易燃易爆危险品的场所不得设置在居民住宅区。 -/
def residentialSitingProhibited (coveredHazardousGoodsSite inResidentialArea : Bool) : Bool :=
  coveredHazardousGoodsSite && inResidentialArea

theorem residentialSitingProhibitedCases : residentialSitingProhibited true true = true ∧ residentialSitingProhibited true false = false := by decide

example : residentialSitingProhibited true true = true := by decide
example : residentialSitingProhibited true false = false := by decide
```

</details>

> 第二十八条　按照规定住宅小区应当设置消防控制室的，物业服务人应当按照规定实行二十四小时专人值班制度，每班不应少于二名值班人员。
> 消防控制室值班操作人员应当依法取得相应等级的消防行业特有工种职业资格证书，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。

[第 28 条 · 值班资格 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 值班资格。值班操作人员须依法取得相应等级的消防行业特有工种职业资格证书。 -/
def hasRequiredDutyCredential (lawfullyCertified matchingGrade : Bool) : Bool :=
  lawfullyCertified && matchingGrade

theorem hasRequiredDutyCredentialCases : hasRequiredDutyCredential true true = true ∧ hasRequiredDutyCredential true false = false := by decide

example : hasRequiredDutyCredential true true = true := by decide
example : hasRequiredDutyCredential true false = false := by decide
```

</details>

> 第三十条　住宅局部改造或者内部装修，应当符合消防技术标准和消防安全管理规定，不得影响其他区域消防设施的使用，并事先告知物业服务人。

[第 30 条 · 改造装修事先告知 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改造装修事先告知。住宅局部改造或者内部装修须事先告知物业服务人。 -/
def renovationNoticeSatisfied (coveredRenovation priorNotice : Bool) : Bool :=
  coveredRenovation && priorNotice

theorem renovationNoticeSatisfiedCases : renovationNoticeSatisfied true true = true ∧ renovationNoticeSatisfied true false = false := by decide

example : renovationNoticeSatisfied true true = true := by decide
example : renovationNoticeSatisfied true false = false := by decide
```

</details>

> 第三十三条　任何单位和个人不得在居民住宅区实施下列行为：
> (一）遮挡、覆盖疏散指示标志，占用、堵塞、封闭疏散通道、安全出口、消防车通道；
> (二）占用、堵塞、封闭消防车登高作业场地，在消防车通道上方、登高作业面设置妨碍消防车作业的障碍物；
> （三）在建筑的公共走道、楼梯间、门厅、安全出口及居住场所内停放电动车或者对其充电；
> （四）损坏、挪用或者擅自拆除、停用消防设施、器材；
> （五）埋压、圈占、遮挡消火栓或者占用防火间距；
> （六）妨碍防火门、防火卷帘的正常使用，或者拆除防火门、防火卷帘；
> （七）侵占、损坏建筑共用部位、共用设施设备影响消防安全；
> （八）损坏建筑内楼层间电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
> （九）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备和用具；
> （十）违反规定进行电焊、气焊、气割作业；
> （十一）违反消防安全管理规定对建筑物外立面进行装修、装饰，影响建筑防火、防烟性能和灭火救援；
> （十二）在人员密集场所的窗户、阳台安装影响逃生和灭火救援的防盗网、户外广告、大型显示器等障碍物；
> （十三）擅自改变住宅用途，用于餐饮、生产加工储存、歌舞娱乐、校外培训等经营活动。
> （十四）其他影响消防安全的行为。

[第 33 条 · 禁止擅自改变住宅用途经营 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止擅自改变住宅用途经营。禁止在居民住宅区擅自改变住宅用途从事所列经营活动。 -/
def prohibitedResidentialBusinessConversion (unauthorizedConversion coveredBusiness inResidentialArea : Bool) : Bool :=
  unauthorizedConversion && coveredBusiness && inResidentialArea

theorem prohibitedResidentialBusinessConversionCases : prohibitedResidentialBusinessConversion true true true = true ∧ prohibitedResidentialBusinessConversion false true true = false := by decide

example : prohibitedResidentialBusinessConversion true true true = true := by decide
example : prohibitedResidentialBusinessConversion false true true = false := by decide
```

</details>

> 第四十一条　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依据本条例做好本辖区居民住宅区消防安全管理工作。

[第 41 条 · 管委会管理授权 · 查看 Lean 形式化](南阳市居民住宅区消防安全管理条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会管理授权。所列管委会依据市人民政府的授权在辖区开展管理。 -/
def committeeManagementAuthorized (cityAuthorization inJurisdiction : Bool) : Bool :=
  cityAuthorization && inJurisdiction

theorem committeeManagementAuthorizedCases : committeeManagementAuthorized true true = true ∧ committeeManagementAuthorized false true = false := by decide

example : committeeManagementAuthorized true true = true := by decide
example : committeeManagementAuthorized false true = false := by decide
```

</details>

### [南阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a)

索引公布日 2021-06-07，施行日 2021-07-01。

> 第二十四条　鼓励公民无偿献血，捐献造血干细胞、遗体、人体器官（组织），依法保障捐献者的合法权益。

[第 24 条 · 全文 · 查看 Lean 形式化](南阳市文明行为促进条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。鼓励公民无偿献血及捐献造血干细胞、遗体、人体器官或组织，并依法保障捐献者合法权益。 -/
inductive DonationKind24 where
  | blood | hematopoieticCells | body | organOrTissue | other

def donationEncouraged24 (citizen unpaid : Bool) (kind : DonationKind24) : Bool :=
  citizen && (match kind with
    | .blood => unpaid
    | .hematopoieticCells | .body | .organOrTissue => true
    | .other => false)

def protectDonorRight24 (qualifiesAsDonor rightIsLawful : Bool) : Bool :=
  qualifiesAsDonor && rightIsLawful

theorem unpaidBloodEncouraged24 : donationEncouraged24 true true .blood = true := rfl
example : donationEncouraged24 true false .blood = false := rfl
example : donationEncouraged24 true false .body = true := rfl
example : protectDonorRight24 true true = true := rfl
example : protectDonorRight24 true false = false := rfl
```

</details>

> 第三十五条　市、县（市、区）精神文明建设指导委员会办事机构应当在每年3月第一周依法组织开展新时代文明实践推动周活动。
> 市、县（市、区）精神文明建设指导委员会办事机构应当会同新闻媒体及有关部门对社会反响强烈、群众反映集中的不文明行为予以曝光，但涉及未成年人个人信息、个人隐私、国家秘密、商业秘密及法律规定不得曝光的信息除外。

[第 35 条 · 曝光义务及信息例外 · 查看 Lean 形式化](南阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 曝光义务及信息例外。限于该条第二款，合取两项社会反映条件，并逐项检查五类不得曝光的信息例外。 -/
def disclosureRequired
    (strongPublicReaction concentratedReports minorsInformation privacy
      stateSecret tradeSecret otherwiseProtected : Bool) : Bool :=
  strongPublicReaction && concentratedReports &&
    !(minorsInformation || privacy || stateSecret || tradeSecret || otherwiseProtected)

theorem minorsInformationPrecludesDisclosureDuty
    (privacy stateSecret tradeSecret otherwiseProtected : Bool) :
    disclosureRequired true true true privacy stateSecret tradeSecret otherwiseProtected = false := rfl

example : disclosureRequired true true false false false false false = true := rfl
example : disclosureRequired true false false false false false false = false := rfl
example : disclosureRequired true true false false false true false = false := rfl
```

</details>

> 第三十六条　行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业等服务行业应当将文明行为促进工作纳入本行业窗口服务承诺，增强文明服务意识，提升服务质量。

[第 36 条 · 窗口服务承诺 · 查看 Lean 形式化](南阳市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 窗口服务承诺。判断行政审批、公共资源交易、公用事业及条文列举的其他行业或同属适用范围的服务行业，是否将文明行为促进工作纳入窗口服务承诺。 -/
def windowCommitmentCompliant
    (administrativeApproval publicResourceTrading publicUtility otherCoveredService
      includesCivilConductPromotion : Bool) : Bool :=
  !(administrativeApproval || publicResourceTrading || publicUtility || otherCoveredService) ||
    includesCivilConductPromotion

theorem coveredWindowServiceNeedsCommitment
    (approval trading utility otherService : Bool)
    (covered : (approval || trading || utility || otherService) = true) :
    windowCommitmentCompliant approval trading utility otherService false = false := by
  unfold windowCommitmentCompliant
  rw [covered]
  rfl

example : windowCommitmentCompliant true false false false true = true := rfl
example : windowCommitmentCompliant false true false false false = false := rfl
example : windowCommitmentCompliant false false false false false = true := rfl
```

</details>

> 第四十三条　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依据本条例做好本辖区文明行为促进工作。

[第 43 条 · 城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会 · 查看 Lean 形式化](南阳市文明行为促进条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会。有关管委会根据市人民政府授权，依本条例在本辖区开展文明行为促进工作。 -/
inductive ZoneCommittee where
  | urbanRuralDemonstration
  | highTechDevelopment
  | guanzhuang
  | yahe
  | wolongBonded
  | otherCovered

def localPromotionImplemented (_committee : ZoneCommittee)
    (cityAuthorization ownJurisdiction followsRegulation : Bool) : Bool :=
  cityAuthorization && ownJurisdiction && followsRegulation

theorem committeeNeedsCityAuthorization (committee : ZoneCommittee) :
    localPromotionImplemented committee false true true = false := rfl

example : localPromotionImplemented .guanzhuang true true true = true := by decide
example : localPromotionImplemented .yahe true false true = false := by decide
```

</details>

### [南阳市月季产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd)

索引公布日 2026-08-28，施行日 2026-10-01。

> 第七条　市、县（市）、区林业主管部门应当加强月季种质资源保护，做好种质资源的普查、整理、鉴定、保存和利用等工作。
> 市林业主管部门应当运用月季国家林业和草原局重点实验室、南阳市月季国家林木种质资源库等平台，创新月季种质资源利用，推动南阳月季产业升级。

[第 7 条 · 市县区林业主管部门的月季种质资源管理 · 查看 Lean 形式化](南阳市月季产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县区林业主管部门的月季种质资源管理。对普查、整理、鉴定、保存和利用工作建模 -/
def roseResourceDuties (survey catalog identify preserve use : Bool) : Bool :=
  survey && catalog && identify && preserve && use

theorem roseResourceSurveyAndPreservation (survey catalog identify preserve use : Bool)
    (h : roseResourceDuties survey catalog identify preserve use = true) :
    survey = true ∧ preserve = true := by
  cases survey <;> cases catalog <;> cases identify <;> cases preserve <;> cases use <;>
    simp_all [roseResourceDuties]

def municipalRosePlatformDuty (usesPlatforms promotesNewUses promotesUpgrade : Bool) : Bool :=
  usesPlatforms && promotesNewUses && promotesUpgrade

example : roseResourceDuties true true true true true = true := by decide
example : roseResourceDuties true true true false true = false := by decide
example : municipalRosePlatformDuty true true true = true := by decide
example : municipalRosePlatformDuty false true true = false := by decide
```

</details>

> 第三十二条　本条例自2026年10月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [南阳市河湖保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce)

索引公布日 2024-09-03，施行日 2025-01-01。

> 第六条　全面实行河（湖）长制，落实河湖保护与管理地方主体责任，建立健全河（湖）长制工作考核机制和部门联动机制，统筹推进水资源保护、水空间管控、水污染防治、水环境治理、水生态修复等工作，维护河湖健康和安全，提升河湖综合功能。

[第 6 条 · 河湖长制 · 查看 Lean 形式化](南阳市河湖保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长制。落实河湖长制和地方主体责任，建立考核与部门联动机制，统筹五项河湖保护治理工作 -/
def riverChiefGovernance (system localDuty assessment coordination : Bool) : Bool :=
  system && localDuty && assessment && coordination

def riverProtectionCoordination (protectWaterResources manageWaterSpace preventPollution
    governWaterEnvironment restoreWaterEcology : Bool) : Bool :=
  protectWaterResources && manageWaterSpace && preventPollution &&
    governWaterEnvironment && restoreWaterEcology

theorem riverChiefMechanismsRequired (system localDuty assessment coordination : Bool)
    (h : riverChiefGovernance system localDuty assessment coordination = true) :
    assessment = true ∧ coordination = true := by
  cases system <;> cases localDuty <;> cases assessment <;> cases coordination <;>
    simp_all [riverChiefGovernance]

example : riverChiefGovernance true true true true = true := by decide
example : riverChiefGovernance true true true false = false := by decide
example : riverProtectionCoordination true true true true true = true := by decide
example : riverProtectionCoordination true true false true true = false := by decide
```

</details>

### [南阳市生态文明建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十七条　市、县（市、区）人民政府在绿化建设中应当选用适应本市自然条件的植物种类，注重市树望春玉兰、市花月季等优质种质资源的种植与养护，科学合理配置乔木、灌木、地被植物和花卉，保护植物的多样性，确保绿地系统的稳定。

[第 27 条 · 市、县（市、区）人民政府的绿化建设 · 查看 Lean 形式化](南阳市生态文明建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府的绿化建设。用记录标记选用适生植物、注重优质种质资源的种植与养护、合理配置植物、保护多样性与确保绿地系统稳定五项要求。 -/
structure GreeningMeasures where
  locallyAdaptedPlants : Bool
  qualityGermplasmPlantingAndCare : Bool
  scientificallyArrangedPlants : Bool
  protectsPlantDiversity : Bool
  ensuresGreenSpaceStability : Bool

def meetsGreeningRequirements (measures : GreeningMeasures) : Bool :=
  measures.locallyAdaptedPlants && measures.qualityGermplasmPlantingAndCare &&
  measures.scientificallyArrangedPlants && measures.protectsPlantDiversity &&
  measures.ensuresGreenSpaceStability

theorem compliantGreeningUsesLocallyAdaptedPlants (measures : GreeningMeasures)
    (h : meetsGreeningRequirements measures = true) :
    measures.locallyAdaptedPlants = true := by
  simp only [meetsGreeningRequirements, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : meetsGreeningRequirements ⟨true, true, true, true, true⟩ = true := by decide
example : meetsGreeningRequirements ⟨true, false, true, true, true⟩ = false := by decide
```

</details>

> 第六十二条　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依据本条例做好本辖区生态文明建设促进工作。

[第 62 条 · 依市人民政府授权开展本辖区生态文明建设促进工作的管委会 · 查看 Lean 形式化](南阳市生态文明建设促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依市人民政府授权开展本辖区生态文明建设促进工作的管委会。由输入标记适用管委会及市人民政府是否已就有关工作授权，并检查工作是否在辖区内且依据本条例开展。 -/
def committeeWorkUnderArticle (coveredCommittee municipalAuthorization
    inOwnJurisdiction followsOrdinance : Bool) : Bool :=
  coveredCommittee && municipalAuthorization && inOwnJurisdiction && followsOrdinance

theorem noArticleBasisWithoutMunicipalAuthorization (coveredCommittee
    inOwnJurisdiction followsOrdinance : Bool) :
    committeeWorkUnderArticle coveredCommittee false inOwnJurisdiction followsOrdinance =
      false := by
  simp [committeeWorkUnderArticle]

example : committeeWorkUnderArticle true true true true = true := by decide
example : committeeWorkUnderArticle true true false true = false := by decide
```

</details>

### [南阳市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58)

国家库镜像公布日 2023-07-14，施行日 2023-08-01。

> 第二十五条　除不可抗力外，承担法定救援责任的电梯维护保养单位应急救援电话应当保持即时有效应答；接到乘客被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，电梯维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区外的其他区域的，应当在一小时内到达现场。

[第 25 条 · 维护保养人员到场时限 · 查看 Lean 形式化](南阳市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide
```

</details>

### [南阳市白河水系水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　本条例中的县（市）、区、乡（镇）人民政府和街道办事处是指白河水系水环境保护工作涉及的政府和相关机构。

[第 3 条 · 机构定义范围 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构定义范围。本条例所称政府及街道办事处限于白河水系水环境保护涉及的机构。 -/
def coveredLocalAuthority (listedGovernment streetOffice involvedInProtection : Bool) : Bool :=
  (listedGovernment || streetOffice) && involvedInProtection

theorem coveredLocalAuthorityCases : coveredLocalAuthority false true true = true ∧ coveredLocalAuthority false true false = false := by decide

example : coveredLocalAuthority false true true = true := by decide
example : coveredLocalAuthority false true false = false := by decide
```

</details>

> 第十条　白河水系干流按照水体功能划分为饮用水水源保护区、城市用水区、排污控制区、过渡区、保留区和缓冲区。

[第 10 条 · 干流水功能区类型 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 干流水功能区类型。干流水功能区包括饮用水水源保护区、城市用水区、排污控制区、过渡区、保留区和缓冲区。 -/
def coversMainStemWaterZones (drinkingWater urbanWater dischargeControl transition reserve buffer : Bool) : Bool :=
  drinkingWater && urbanWater && dischargeControl && transition && reserve && buffer

theorem coversMainStemWaterZonesCases : coversMainStemWaterZones true true true true true true = true ∧ coversMainStemWaterZones true true true true true false = false := by decide

example : coversMainStemWaterZones true true true true true true = true := by decide
example : coversMainStemWaterZones true true true true true false = false := by decide
```

</details>

> 第十七条　在干流、主要支流两岸和水库、湖泊兴利水位线外各二千米范围内，应当按照规定使用肥料、农药等农业投入品。

[第 17 条 · 农业投入品规定适用的距离边界 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业投入品规定适用的距离边界。在条文所列岸线或水库、湖泊兴利水位线外二千米范围内，应按规定使用农业投入品。 -/
def inAgriculturalInputRange (coveredReferenceLine : Bool) (metersOutside : Nat) : Bool :=
  coveredReferenceLine && decide (metersOutside ≤ 2000)

theorem agriculturalInputBoundary :
    inAgriculturalInputRange true 2000 = true ∧
    inAgriculturalInputRange true 2001 = false := by decide

example : inAgriculturalInputRange true 2000 = true := by decide
example : inAgriculturalInputRange true 2001 = false := by decide
```

</details>

> 第二十四条　县级以上人民政府农业农村主管部门负责水生生物资源的保护，管理水生生物的引进和放生活动；负责制订并实施水产养殖计划，确定水产养殖容量和种类，推行健康清洁的水产养殖。

[第 24 条 · 水产养殖计划的主管机关职责 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产养殖计划的主管机关职责。县级以上农业农村主管部门负责制订并实施水产养殖计划。 -/
def coversAquaculturePlanning (countyLevelOrAbove agricultureAuthority draftsPlan implementsPlan : Bool) : Bool :=
  countyLevelOrAbove && agricultureAuthority && draftsPlan && implementsPlan

theorem coversAquaculturePlanningCases : coversAquaculturePlanning true true true true = true ∧ coversAquaculturePlanning true true true false = false := by decide

example : coversAquaculturePlanning true true true true = true := by decide
example : coversAquaculturePlanning true true true false = false := by decide
```

</details>

> 第二十五条　县级以上人民政府林业、城市管理等主管部门负责饮用水水源保护区的水源涵养林、护岸林及植被保护和城市截污管网的监督管理，加强水源涵养林、护岸林、湿地建设，保障饮用水水源安全；负责白河水系干流其他水功能区、主要支流、水库、湖泊沿岸林木、植被种植的统一规划、组织实施和监督管理工作，保障沿线生态环境安全。

[第 25 条 · 沿岸植被管理职责 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿岸植被管理职责。县级以上所列主管部门负责对所列沿岸林木植被种植统一规划、组织实施和监督管理。 -/
def coversShorePlantingOversight (unifiedPlanning organizedImplementation supervision : Bool) : Bool :=
  unifiedPlanning && organizedImplementation && supervision

theorem coversShorePlantingOversightCases : coversShorePlantingOversight true true true = true ∧ coversShorePlantingOversight true true false = false := by decide

example : coversShorePlantingOversight true true true = true := by decide
example : coversShorePlantingOversight true true false = false := by decide
```

</details>

> 第二十六条　县级以上人民政府农业农村、生态环境等主管部门，应当按照各自职责加强农业面源污染防治，推广科学施肥和农药安全使用技术，实施畜禽养殖禁养区和限养区制度，规范和指导畜禽养殖场、养殖小区按照规定收集、存贮、利用和处置畜禽养殖废弃物，规范畜禽养殖抗生素的使用，保护和改善水生态环境。

[第 26 条 · 养殖区域管理制度 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖区域管理制度。县级以上有关主管部门按职责实施畜禽养殖禁养区、限养区制度。 -/
def implementsLivestockZoneRules (exclusionAreas restrictionAreas : Bool) : Bool :=
  exclusionAreas && restrictionAreas

theorem implementsLivestockZoneRulesCases : implementsLivestockZoneRules true true = true ∧ implementsLivestockZoneRules true false = false := by decide

example : implementsLivestockZoneRules true true = true := by decide
example : implementsLivestockZoneRules true false = false := by decide
```

</details>

> 第四十一条　违反本条例规定，造成水环境损害的，应当依法承担民事赔偿责任；构成违反治安管理行为的，应当依法给予治安管理处罚；构成犯罪的，应当依法追究刑事责任。

[第 41 条 · 水环境损害的赔偿责任 · 查看 Lean 形式化](南阳市白河水系水环境保护条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水环境损害的赔偿责任。违反条例并造成水环境损害时，应依法承担民事赔偿责任。 -/
def waterDamageCivilLiability (violatesRegulation causedWaterDamage : Bool) : Bool :=
  violatesRegulation && causedWaterDamage

theorem waterDamageCivilLiabilityCases : waterDamageCivilLiability true true = true ∧ waterDamageCivilLiability true false = false := by decide

example : waterDamageCivilLiability true true = true := by decide
example : waterDamageCivilLiability true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [南阳市中医药产业发展促进条例](原文/南阳市中医药产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32) | 34 | [1](南阳市中医药产业发展促进条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 加强工作](条文补录1701.lean#L38) · [第 9 条 · 并列四项任务](条文补录1101.lean#L13) · [10](南阳市中医药产业发展促进条例.lean#L24) · [11](南阳市中医药产业发展促进条例.lean#L37) · [12](南阳市中医药产业发展促进条例.lean#L50) · [第 13 条 · 并列三项任务](条文补录1101.lean#L26) · [第 14 条 · 并列四项任务](条文补录1101.lean#L39) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [16](南阳市中医药产业发展促进条例.lean#L63) · [17](南阳市中医药产业发展促进条例.lean#L76) · [18](南阳市中医药产业发展促进条例.lean#L91) · [19](南阳市中医药产业发展促进条例.lean#L104) · [第 20 条 · 并列三项任务](条文补录1101.lean#L65) · [第 21 条 · 并列两项任务](条文补录1101.lean#L78) · [第 22 条 · 义务](行为规范001.lean#L35) · [23](南阳市中医药产业发展促进条例.lean#L120) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 并列三项任务](条文补录1101.lean#L91) · [第 26 条 · 义务](行为规范001.lean#L39) · [第 27 条 · 义务](行为规范001.lean#L43) · [28](南阳市中医药产业发展促进条例.lean#L134) · [第 29 条 · 并列两项任务](条文补录1101.lean#L104) · [30](南阳市中医药产业发展促进条例.lean#L148) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 32 条 · 并列三项任务](条文补录1101.lean#L117) · [33](南阳市中医药产业发展促进条例.lean#L161) · [第 34 条 · 何时开始施行](条文补录001.lean#L14) |
| [南阳市优化营商环境条例](原文/南阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](南阳市优化营商环境条例.lean#L73) · [第 7 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 8 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 9 条 · 公示公开要求](条文补录2401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L65) · [11](南阳市优化营商环境条例.lean#L90) · [第 12 条 · 日数余量](条文补录001.lean#L81) · [13](南阳市优化营商环境条例.lean#L11) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 15 条 · 制定文件](条文补录1601.lean#L38) · [第 16 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L64) · [19](南阳市优化营商环境条例.lean#L109) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L69) · [22](南阳市优化营商环境条例.lean#L27) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L73) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 28 条 · 并列两项任务](条文补录1101.lean#L143) · [第 29 条 · 期限余量](数值规则.lean#L24) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L77) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 34 条 · 数量下限](条文补录101.lean#L43) · [第 35 条 · 鼓励事项](条文补录1501.lean#L26) · [36](南阳市优化营商环境条例.lean#L43) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 39 条 · 分句条件义务](条文补录601.lean#L40) · [第 40 条 · 义务](行为规范001.lean#L81) · [第 41 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 42 条 · 加强工作](条文补录1701.lean#L51) · [第 43 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 44 条 · 法律法规转致](条文补录1001.lean#L39) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 47 条 · 何时开始施行](条文补录001.lean#L96) |
| [南阳市城市市容和环境卫生管理条例](原文/南阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](南阳市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 办理管理主体](条文补录2201.lean#L25) · [10](南阳市城市市容和环境卫生管理条例.lean#L24) · [第 11 条 · 分项义务](条文补录301.lean#L195) · [第 12 条 · 并列两项任务](条文补录1101.lean#L156) · [第 13 条 · 禁止](行为规范001.lean#L119) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 分项义务](条文补录301.lean#L216) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L123) · [第 19 条 · 决定审批主体](条文补录2201.lean#L38) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 义务](行为规范001.lean#L127) · [第 22 条 · 分项义务](条文补录301.lean#L236) · [第 23 条 · 禁止行为](条文补录001.lean#L176) · [第 24 条 · 义务](行为规范001.lean#L131) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 26 条 · 并列三项任务](条文补录1101.lean#L182) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 组织活动](条文补录1701.lean#L90) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 并列义务](条文补录401.lean#L80) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 34 条 · 禁止行为](条文补录001.lean#L194) · [第 35 条 · 法律法规转致](条文补录1001.lean#L91) · [第 36 条 · 罚款区间](条文补录001.lean#L214) · [第 37 条 · 罚款区间](条文补录001.lean#L227) · [第 38 条 · 罚款区间](条文补录001.lean#L244) · [第 39 条 · 罚款区间](条文补录001.lean#L258) · [第 40 条 · 罚款区间](条文补录001.lean#L272) · [第 41 条 · 同版引条前件](条文补录10201.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L285) · [第 43 条 · 罚款区间](条文补录001.lean#L299) · [第 44 条 · 罚款区间](条文补录001.lean#L316) · [第 45 条 · 罚款区间](数值规则.lean#L53) · [第 46 条 · 罚款区间](条文补录001.lean#L329) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 49 条 · 何时开始施行](条文补录14201.lean#L14) |
| [南阳市城市管理综合执法条例](原文/南阳市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 主体权利行使](条文补录901.lean#L38) · [第 10 条 · 主体许可行为](条文补录901.lean#L51) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [12](南阳市城市管理综合执法条例.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 直接负责事项](条文补录801.lean#L116) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 数量下限](条文补录101.lean#L70) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L142) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 事项发生阶段核对](条文补录14801.lean#L11) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 23 条 · 日数余量](条文补录001.lean#L344) · [第 24 条 · 条件义务](条文补录401.lean#L93) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 并列两项任务](条文补录1101.lean#L208) · [第 27 条 · 日数余量](条文补录001.lean#L359) · [第 28 条 · 工作日数余量](条文补录001.lean#L376) · [第 29 条 · 工作日数余量](条文补录001.lean#L389) · [第 30 条 · 期限余量](数值规则.lean#L66) · [第 31 条 · 条件义务](条文补录401.lean#L119) · [第 32 条 · 义务](行为规范001.lean#L146) · [第 33 条 · 并列公开核对](条文补录2301.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L150) · [35](南阳市城市管理综合执法条例.lean#L29) · [第 36 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L407) |
| [南阳市学校食品安全管理规定](原文/南阳市学校食品安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L276) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 义务](行为规范001.lean#L199) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L203) · [第 8 条 · 并列原则核对](条文补录1401.lean#L78) · [第 9 条 · 义务](行为规范001.lean#L207) · [第 10 条 · 义务](行为规范001.lean#L211) · [第 11 条 · 义务](行为规范001.lean#L215) · [12](南阳市学校食品安全管理规定.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L219) · [第 14 条 · 规定要求核对](条文补录1401.lean#L91) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 18 条 · 义务](行为规范001.lean#L223) · [第 19 条 · 加强工作](条文补录1701.lean#L155) · [第 20 条 · 义务](行为规范001.lean#L227) · [第 21 条 · 罚款区间](数值规则.lean#L105) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 23 条 · 法律法规转致](条文补录1001.lean#L156) · [第 24 条 · 何时开始施行](条文补录001.lean#L631) |
| [南阳市居民住宅区消防安全管理条例](原文/南阳市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [3](南阳市居民住宅区消防安全管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 义务](行为规范001.lean#L234) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [8](南阳市居民住宅区消防安全管理条例.lean#L24) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 加强工作](条文补录1701.lean#L168) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 12 条 · 并列义务](条文补录401.lean#L171) · [第 13 条 · 分项义务](条文补录301.lean#L311) · [第 14 条 · 分项义务](条文补录301.lean#L330) · [15](南阳市居民住宅区消防安全管理条例.lean#L37) · [第 16 条 · 分项义务](条文补录301.lean#L351) · [17](南阳市居民住宅区消防安全管理条例.lean#L58) · [18](南阳市居民住宅区消防安全管理条例.lean#L71) · [第 19 条 · 分句条件义务](条文补录601.lean#L170) · [第 20 条 · 并列两项任务](条文补录1101.lean#L234) · [21](南阳市居民住宅区消防安全管理条例.lean#L95) · [22](南阳市居民住宅区消防安全管理条例.lean#L108) · [第 23 条 · 办理管理主体](条文补录2201.lean#L51) · [第 24 条 · 加强工作](条文补录1701.lean#L181) · [第 25 条 · 分句条件义务](条文补录601.lean#L183) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [27](南阳市居民住宅区消防安全管理条例.lean#L122) · [28](南阳市居民住宅区消防安全管理条例.lean#L136) · [第 29 条 · 条件义务](条文补录401.lean#L184) · [30](南阳市居民住宅区消防安全管理条例.lean#L150) · [第 31 条 · 规定要求核对](条文补录1401.lean#L104) · [第 32 条 · 义务](行为规范001.lean#L238) · [33](南阳市居民住宅区消防安全管理条例.lean#L163) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 35 条 · 分句条件义务](条文补录601.lean#L196) · [第 36 条 · 条件义务](条文补录401.lean#L197) · [第 37 条 · 分句条件义务](条文补录601.lean#L209) · [第 38 条 · 法律法规转致](条文补录1001.lean#L169) · [第 39 条 · 罚款区间](数值规则.lean#L118) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L182) · [41](南阳市居民住宅区消防安全管理条例.lean#L190) · [第 42 条 · 何时开始施行](条文补录001.lean#L644) |
| [南阳市文明行为促进条例](原文/南阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L245) · [第 8 条 · 义务](行为规范001.lean#L249) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 12 条 · 分句条件义务](条文补录601.lean#L222) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 18 条 · 义务](行为规范001.lean#L253) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L65) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 21 条 · 层级履行核对](条文补录4701.lean#L58) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [24](南阳市文明行为促进条例.lean#L97) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 27 条 · 鼓励事项](条文补录1501.lean#L152) · [第 28 条 · 层级履行核对](条文补录4701.lean#L73) · [第 29 条 · 层级履行核对](条文补录4701.lean#L88) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 31 条 · 层级履行核对](条文补录4701.lean#L103) · [第 32 条 · 并列四项任务](条文补录1101.lean#L247) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 34 条 · 组织开展职责核对](条文补录2801.lean#L26) · [35](南阳市文明行为促进条例.lean#L11) · [36](南阳市文明行为促进条例.lean#L31) · [第 37 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 38 条 · 并列两项任务](条文补录1101.lean#L260) · [第 39 条 · 义务](行为规范001.lean#L257) · [第 40 条 · 指定主体实际经办的核对](条文补录14401.lean#L10) · [第 41 条 · 责任转致核对](条文补录3301.lean#L26) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L195) · [43](南阳市文明行为促进条例.lean#L64) · [第 44 条 · 何时开始施行](条文补录001.lean#L657) |
| [南阳市月季产业发展促进条例](原文/南阳市月季产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L387) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L271) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范001.lean#L275) · [7](南阳市月季产业发展促进条例.lean#L11) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 10 条 · 办理程度核对](条文补录2501.lean#L78) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 并列两项任务](条文补录1101.lean#L286) · [第 15 条 · 并列三项任务](条文补录1101.lean#L299) · [第 16 条 · 义务](行为规范001.lean#L279) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 18 条 · 层级履行核对](条文补录4701.lean#L133) · [第 19 条 · 并列四项任务](条文补录1101.lean#L312) · [第 20 条 · 并列四项任务](条文补录1101.lean#L325) · [第 21 条 · 并列三项任务](条文补录1101.lean#L338) · [第 22 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 23 条 · 鼓励事项](条文补录1501.lean#L194) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 鼓励事项](条文补录1501.lean#L208) · [第 26 条 · 层级履行核对](条文补录4701.lean#L148) · [第 27 条 · 引导职责核对](条文补录2801.lean#L39) · [第 28 条 · 加强工作](条文补录1701.lean#L194) · [第 29 条 · 鼓励事项](条文补录1501.lean#L222) · [第 30 条 · 法律法规转致](条文补录1001.lean#L221) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L234) · [32](施行日期.lean#L1) |
| [南阳市河湖保护管理条例](原文/南阳市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L403) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [6](南阳市河湖保护管理条例.lean#L11) · [第 7 条 · 组织开展活动](条文补录1701.lean#L207) · [第 8 条 · 会同办理](条文补录1201.lean#L39) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 会同办理](条文补录1201.lean#L52) · [第 12 条 · 普遍禁止](条文补录701.lean#L92) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 禁止行为](条文补录001.lean#L748) · [第 15 条 · 禁止行为](条文补录001.lean#L770) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 18 条 · 鼓励事项](条文补录1501.lean#L236) · [第 19 条 · 并列两项任务](条文补录1101.lean#L351) · [第 20 条 · 层级履行核对](条文补录4701.lean#L163) · [第 21 条 · 并列四项任务](条文补录1101.lean#L364) · [第 22 条 · 周期办理](条文补录1201.lean#L65) · [第 23 条 · 推进职责核对](条文补录2801.lean#L52) · [第 24 条 · 普遍禁止](条文补录701.lean#L105) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 27 条 · 阶段义务](条文补录501.lean#L67) · [第 28 条 · 条件义务](条文补录401.lean#L249) · [第 29 条 · 并列两项任务](条文补录1101.lean#L377) · [第 30 条 · 加强工作](条文补录1701.lean#L220) · [第 31 条 · 法律法规转致](条文补录1001.lean#L247) · [第 32 条 · 罚款区间](条文补录001.lean#L787) · [第 33 条 · 罚款区间](数值规则.lean#L149) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 35 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 36 条 · 何时开始施行](条文补录001.lean#L801) |
| [南阳市生态文明建设促进条例](原文/南阳市生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L421) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 组织活动](条文补录1701.lean#L233) · [第 7 条 · 层级履行核对](条文补录4701.lean#L178) · [第 8 条 · 层级履行核对](条文补录4701.lean#L193) · [第 9 条 · 层级履行核对](条文补录4701.lean#L208) · [第 10 条 · 层级履行核对](条文补录4701.lean#L223) · [第 11 条 · 普遍义务](条文补录701.lean#L118) · [第 12 条 · 加强工作](条文补录1701.lean#L246) · [第 13 条 · 层级履行核对](条文补录4701.lean#L238) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 加强工作](条文补录1701.lean#L259) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 18 条 · 办理程度核对](条文补录2501.lean#L91) · [第 19 条 · 并列两项任务](条文补录1101.lean#L390) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 21 条 · 并列行为核对](条文补录2301.lean#L82) · [第 22 条 · 明示途径核对](条文补录2701.lean#L64) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 24 条 · 推进职责核对](条文补录2801.lean#L65) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 并列五项任务](条文补录1101.lean#L403) · [27](南阳市生态文明建设促进条例.lean#L11) · [第 28 条 · 层级履行核对](条文补录4701.lean#L253) · [第 29 条 · 并列三项任务](条文补录1101.lean#L416) · [第 30 条 · 并列三项任务](条文补录1101.lean#L429) · [第 31 条 · 并列三项任务](条文补录1101.lean#L442) · [第 32 条 · 并列两项任务](条文补录1101.lean#L455) · [第 33 条 · 并列两项任务](条文补录1101.lean#L468) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 36 条 · 并列三项任务](条文补录1101.lean#L481) · [第 37 条 · 义务](行为规范001.lean#L20) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 39 条 · 各级职责](条文补录701.lean#L131) · [第 40 条 · 层级履行核对](条文补录4701.lean#L268) · [第 41 条 · 并列三项任务](条文补录1101.lean#L494) · [第 42 条 · 并列五项任务](条文补录1101.lean#L507) · [第 43 条 · 并列三项任务](条文补录1101.lean#L520) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 45 条 · 层级履行核对](条文补录4701.lean#L283) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 47 条 · 并列两项任务](条文补录1101.lean#L533) · [第 48 条 · 鼓励事项](条文补录1501.lean#L250) · [第 49 条 · 并列四项任务](条文补录1101.lean#L546) · [第 50 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 51 条 · 并列两项任务](条文补录1101.lean#L559) · [第 52 条 · 层级履行核对](条文补录4701.lean#L298) · [第 53 条 · 阶段义务](条文补录501.lean#L80) · [第 54 条 · 义务](行为规范001.lean#L24) · [第 55 条 · 并列两项任务](条文补录1101.lean#L572) · [第 56 条 · 主体权利行使](条文补录901.lean#L90) · [第 57 条 · 义务](行为规范001.lean#L28) · [第 58 条 · 并列三项任务](条文补录1101.lean#L585) · [第 59 条 · 加强工作](条文补录1701.lean#L272) · [第 60 条 · 责任转致核对](条文补录3301.lean#L40) · [第 61 条 · 列举行为处分核对](条文补录3401.lean#L12) · [62](南阳市生态文明建设促进条例.lean#L37) · [第 63 条 · 何时开始施行](条文补录14201.lean#L56) |
| [南阳市电梯安全管理条例](原文/南阳市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L286) · [第 7 条 · 义务](行为规范001.lean#L290) · [第 8 条 · 鼓励事项](条文补录1501.lean#L278) · [第 9 条 · 义务](行为规范001.lean#L294) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L84) · [第 11 条 · 义务](行为规范001.lean#L298) · [第 12 条 · 条件义务](条文补录401.lean#L262) · [第 13 条 · 鼓励事项](条文补录1501.lean#L292) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 15 条 · 鼓励事项](条文补录1501.lean#L306) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 17 条 · 日数余量](条文补录001.lean#L814) · [第 18 条 · 禁止](行为规范001.lean#L302) · [第 19 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 20 条 · 分项禁止](条文补录301.lean#L439) · [第 21 条 · 工作日数余量](条文补录001.lean#L832) · [第 22 条 · 数量下限](条文补录101.lean#L124) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 24 条 · 任一情形](条文补录001.lean#L845) · [25](南阳市电梯安全管理条例.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L306) · [第 27 条 · 任一情形](条文补录001.lean#L862) · [第 28 条 · 义务](行为规范001.lean#L310) · [第 29 条 · 义务](行为规范001.lean#L314) · [第 30 条 · 并列三项任务](条文补录1101.lean#L598) · [第 31 条 · 工作日数余量](条文补录001.lean#L880) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L894) · [第 34 条 · 罚款区间](条文补录001.lean#L907) · [第 35 条 · 罚款区间](条文补录001.lean#L920) · [第 36 条 · 罚款区间](条文补录001.lean#L933) · [第 37 条 · 罚款区间](条文补录001.lean#L947) · [第 38 条 · 罚款区间](条文补录001.lean#L964) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 40 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 41 条 · 何时开始施行](条文补录001.lean#L977) |
| [南阳市白河水系水环境保护条例](原文/南阳市白河水系水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [3](南阳市白河水系水环境保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 组织开展活动](条文补录1701.lean#L285) · [10](南阳市白河水系水环境保护条例.lean#L24) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 并列义务](条文补录401.lean#L275) · [第 14 条 · 禁止行为](条文补录001.lean#L990) · [第 15 条 · 分项禁止](条文补录301.lean#L463) · [第 16 条 · 分项禁止](条文补录301.lean#L485) · [17](南阳市白河水系水环境保护条例.lean#L37) · [第 18 条 · 分项义务](条文补录301.lean#L504) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 20 条 · 普遍禁止](条文补录701.lean#L170) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 22 条 · 层级履行核对](条文补录4701.lean#L313) · [第 23 条 · 分项义务](条文补录301.lean#L524) · [24](南阳市白河水系水环境保护条例.lean#L52) · [25](南阳市白河水系水环境保护条例.lean#L65) · [26](南阳市白河水系水环境保护条例.lean#L78) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 29 条 · 义务](行为规范001.lean#L321) · [第 30 条 · 义务](行为规范001.lean#L325) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L329) · [第 35 条 · 立即办理](条文补录1201.lean#L78) · [第 36 条 · 法律法规转致](条文补录1001.lean#L286) · [第 37 条 · 罚款区间](条文补录001.lean#L1007) · [第 38 条 · 罚款区间](数值规则.lean#L163) · [第 39 条 · 罚款区间](条文补录001.lean#L1021) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L53) · [41](南阳市白河水系水环境保护条例.lean#L91) · [第 42 条 · 何时开始施行](条文补录14201.lean#L70) |
| [南阳市中小学校幼儿园规划建设条例](原文/南阳市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 会同办理](条文补录1201.lean#L13) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L27) · [第 13 条 · 分项义务](条文补录301.lean#L47) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 禁止](行为规范001.lean#L50) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 并列两项任务](条文补录1101.lean#L130) · [第 22 条 · 义务](行为规范001.lean#L54) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 26 条 · 分项义务](条文补录301.lean#L68) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L58) · [第 31 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 及时办理](条文补录1201.lean#L26) · [第 34 条 · 办理管理主体](条文补录2201.lean#L12) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 37 条 · 任一情形](条文补录001.lean#L40) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 41 条 · 何时开始施行](条文补录001.lean#L55) |
| [南阳市中心城区工业用地控制线管理规定](原文/南阳市中心城区工业用地控制线管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 协调关系核对](条文补录2701.lean#L25) · [第 7 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 8 条 · 数量下限](条文补录101.lean#L25) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 规定要求核对](条文补录1401.lean#L39) · [第 13 条 · 制定文件](条文补录1601.lean#L25) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 16 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 17 条 · 何时开始施行](条文补录001.lean#L68) |
| [南阳市公共停车场建设与管理条例](原文/南阳市公共停车场建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L88) · [第 7 条 · 义务](行为规范001.lean#L92) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L96) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 12 条 · 标准规范核对](条文补录1401.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 义务](行为规范001.lean#L100) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 16 条 · 办理程度核对](条文补录2501.lean#L39) · [第 17 条 · 期限余量](数值规则.lean#L37) · [第 18 条 · 分项义务](条文补录301.lean#L88) · [第 19 条 · 分项义务](条文补录301.lean#L114) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L104) · [第 22 条 · 分项义务](条文补录301.lean#L135) · [第 23 条 · 数量下限](条文补录101.lean#L54) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L154) · [第 26 条 · 分项禁止](条文补录301.lean#L174) · [第 27 条 · 义务](行为规范001.lean#L108) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L112) · [第 30 条 · 法律法规转致](条文补录1001.lean#L65) · [第 31 条 · 罚款区间](条文补录001.lean#L109) · [第 32 条 · 罚款区间](条文补录001.lean#L122) · [第 33 条 · 罚款区间](条文补录001.lean#L135) · [第 34 条 · 罚款区间](条文补录001.lean#L149) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 37 条 · 何时开始施行](条文补录001.lean#L163) |
| [南阳市城市绿化条例](原文/南阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 分句条件禁止](条文补录601.lean#L79) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 10 条 · 比例下限](条文补录101.lean#L81) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 日数余量](条文补录001.lean#L420) · [第 16 条 · 义务](行为规范001.lean#L157) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 鼓励事项](条文补录1501.lean#L96) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 20 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 22 条 · 并列义务](条文补录401.lean#L145) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 24 条 · 数量上限](条文补录101.lean#L100) · [第 25 条 · 禁止事项正反记录核对](条文补录9701.lean#L112) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 27 条 · 并列行为核对](条文补录2301.lean#L54) · [第 28 条 · 工作日数余量](条文补录001.lean#L434) · [第 29 条 · 禁止行为](条文补录001.lean#L448) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 禁止行为](条文补录001.lean#L470) · [第 32 条 · 任一情形](条文补录001.lean#L488) · [第 33 条 · 罚款区间](数值规则.lean#L79) · [第 34 条 · 罚款区间](条文补录001.lean#L504) · [第 35 条 · 罚款区间](条文补录001.lean#L517) · [第 36 条 · 罚款区间](条文补录001.lean#L533) · [第 37 条 · 罚款区间](条文补录001.lean#L550) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 40 条 · 何时开始施行](条文补录14201.lean#L28) |
| [南阳市大气污染防治条例](原文/南阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 义务](行为规范001.lean#L164) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 公示公开要求](条文补录2401.lean#L24) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 义务](行为规范001.lean#L168) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 义务](行为规范001.lean#L172) · [第 13 条 · 加强工作](条文补录1701.lean#L129) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 数量下限](条文补录101.lean#L113) · [第 19 条 · 两项禁止](条文补录601.lean#L144) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 22 条 · 条件禁止](条文补录401.lean#L158) · [第 23 条 · 并列两项任务](条文补录1101.lean#L221) · [第 24 条 · 分项义务](条文补录301.lean#L254) · [第 25 条 · 分句条件义务](条文补录601.lean#L157) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L176) · [第 28 条 · 义务](行为规范001.lean#L180) · [第 29 条 · 制定文件](条文补录1601.lean#L103) · [第 30 条 · 各级职责](条文补录701.lean#L40) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 33 条 · 禁止](行为规范001.lean#L184) · [第 34 条 · 义务](行为规范001.lean#L188) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L192) · [第 37 条 · 责任转致核对](条文补录3301.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L566) · [第 39 条 · 罚款区间](条文补录001.lean#L579) · [第 40 条 · 罚款区间](条文补录001.lean#L592) · [第 41 条 · 罚款区间](条文补录001.lean#L605) · [第 42 条 · 罚款区间](条文补录001.lean#L618) · [第 43 条 · 罚款区间](数值规则.lean#L92) · [第 44 条 · 责令事项核对](条文补录2601.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 46 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 47 条 · 何时开始施行](条文补录14201.lean#L42) |
| [南阳市文物保护条例](原文/南阳市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L371) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 并列两项任务](条文补录1101.lean#L273) · [第 6 条 · 层级履行核对](条文补录4701.lean#L118) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 按项核对明列职责](条文补录9301.lean#L80) · [第 12 条 · 期限余量](数值规则.lean#L132) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 14 条 · 条件许可行为](条文补录901.lean#L64) · [第 15 条 · 条件义务](条文补录401.lean#L210) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 鼓励事项](条文补录1501.lean#L166) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 条件义务](条文补录401.lean#L236) · [第 21 条 · 日数余量](条文补录001.lean#L670) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L264) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 25 条 · 主体许可行为](条文补录901.lean#L77) · [第 26 条 · 法律法规转致](条文补录1001.lean#L208) · [第 27 条 · 罚款区间](条文补录001.lean#L683) · [第 28 条 · 罚款区间](条文补录001.lean#L696) · [第 29 条 · 罚款区间](条文补录001.lean#L709) · [第 30 条 · 罚款区间](条文补录001.lean#L722) · [第 31 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 32 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 33 条 · 何时开始施行](条文补录001.lean#L735) |
