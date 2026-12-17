# 天津市地方性法规

[返回天津市](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 236 件**　共归档 236 件，其中 16 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 10,162 / 10,162 个可计条号，其中 9,942 条涉及具体规则，另有 220 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（天津）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe)

索引公布日 2022-09-27，施行日 2022-09-27。

> 第三条　自贸试验区以制度创新为核心，加快政府职能转变，扩大投资领域开放，推动贸易转型升级，深化金融领域开放创新，建立与国际贸易投资规则相衔接的制度框架和监管模式。

[第 3 条 · 自贸区制度建设原则 · 查看 Lean 形式化](中国（天津）自由贸易试验区条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自贸区制度建设原则。制度创新、职能转变、投资金融开放和国际规则衔接相结合 -/
def freeTradeGovernanceFramework (institutionalInnovation governmentFunctionReform investmentAndFinancialOpening alignedWithInternationalTradeRules : Bool) : Bool :=
  institutionalInnovation && governmentFunctionReform && investmentAndFinancialOpening && alignedWithInternationalTradeRules

theorem freeTradeGovernanceFrameworkBoundary :
    freeTradeGovernanceFramework true true true true = true ∧ freeTradeGovernanceFramework true true true false = false := by decide

example : freeTradeGovernanceFramework true true true true = true := by decide
example : freeTradeGovernanceFramework true true true false = false := by decide
```

</details>

> 第八条　中国（天津）自由贸易试验区推进工作领导小组，负责领导自贸试验区整体改革工作，研究决定自贸试验区改革的重大事项。

[第 8 条 · 推进领导小组整体改革职权 · 查看 Lean 形式化](中国（天津）自由贸易试验区条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推进领导小组整体改革职权。领导自贸区整体改革并研究决定改革重大事项 -/
def freeTradeZoneLeadership (freeTradeZoneLeadingGroup overallReformLeadership majorReformDecision : Bool) : Bool :=
  freeTradeZoneLeadingGroup && (overallReformLeadership || majorReformDecision)

theorem freeTradeZoneLeadershipBoundary :
    freeTradeZoneLeadership true true true = true ∧ freeTradeZoneLeadership false true true = false := by decide

example : freeTradeZoneLeadership true true true = true := by decide
example : freeTradeZoneLeadership false true true = false := by decide
```

</details>

> 第二十四条　自贸试验区实行国际贸易“单一窗口”管理服务模式，实施贸易数据协同、简化和标准化，拓展符合自贸试验区创新发展的特色业务服务功能，加快推进“单一窗口”功能覆盖海运和贸易全链条，推动运输和通关便利化、一体化，推进“单一窗口”与“一带一路”沿线国家和地区口岸信息互换和服务共享。

[第 24 条 · 国际贸易单一窗口行政服务 · 查看 Lean 形式化](中国（天津）自由贸易试验区条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国际贸易单一窗口行政服务。实施单一窗口，推进贸易数据协同、简化和标准化 -/
def singleTradeWindowService (freeTradeZone singleTradeWindow coordinatedTradeData simplifiedAndStandardized : Bool) : Bool :=
  freeTradeZone && singleTradeWindow && coordinatedTradeData && simplifiedAndStandardized

theorem singleTradeWindowServiceBoundary :
    singleTradeWindowService true true true true = true ∧ singleTradeWindowService true true true false = false := by decide

example : singleTradeWindowService true true true true = true := by decide
example : singleTradeWindowService true true true false = false := by decide
```

</details>

> 第二十九条　在自贸试验区内注册的快递物流企业符合规定条件的，经市邮政管理部门批准，可以从事国际快递业务经营。
> 自贸试验区支持经营国际快递业务的企业通过自营、合资、并购和联盟等方式拓展国际寄递物流网络，增强服务跨境电商能力。

[第 29 条 · 第一款国际快递业务经营 · 查看 Lean 形式化](中国（天津）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款国际快递业务经营。对自贸试验区内注册的快递物流企业，经营许可条件包括符合规定条件并经市邮政管理部门批准 -/
def internationalExpressConditions (zoneRegistration prescribedConditions postalApproval : Bool) : Bool :=
  zoneRegistration && prescribedConditions && postalApproval

theorem internationalExpressAfterApproval (approved : Bool) :
    internationalExpressConditions true true approved = approved := by
  cases approved <;> rfl

example : internationalExpressConditions true true true = true := rfl
example : internationalExpressConditions true false true = false := rfl
```

</details>

> 第三十一条　在自贸试验区海关特殊监管区域实施“一线放开”、“二线安全高效管住”的通关监管服务模式。
> 自贸试验区海关特殊监管区域支持研发、加工、制造、再制造、检测、维修、货物存储、物流分拨、融资租赁、跨境电商、商品展示、国际转口贸易、国际中转、港口作业、期货保税交割等业态发展。
> 推动自贸试验区与海关特殊监管区域统筹发展，支持将自贸试验区中与海关特殊监管区域相关的改革试点经验，经政策评估后，优先复制到自贸试验区以及自贸试验区外的本市其他综合保税区。

[第 31 条 · 海关特殊监管改革试点推广条件 · 查看 Lean 形式化](中国（天津）自由贸易试验区条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海关特殊监管改革试点推广条件。与特殊监管区域相关试点通过政策评估后优先在试验区或其他综合保税区复制 -/
def customsPilotPolicyReplication (reformTrialRelatedToSpecialCustomsArea policyEvaluated freeTradeZoneDestination otherLocalBondedZone : Bool) : Bool :=
  reformTrialRelatedToSpecialCustomsArea && policyEvaluated && (freeTradeZoneDestination || otherLocalBondedZone)

theorem customsPilotPolicyReplicationBoundary :
    customsPilotPolicyReplication true true true true = true ∧ customsPilotPolicyReplication true false true true = false := by decide

example : customsPilotPolicyReplication true true true true = true := by decide
example : customsPilotPolicyReplication true false true true = false := by decide
```

</details>

### [天津国家自主创新示范区条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第九条　市人民政府及其职能部门应当支持示范区自主发展，除依法应当由市人民政府管理或者需要全市统筹的重大事项以外，可以将市级管理权限授权或者委托管委会行使。具体事项由市人民政府规定。
> 除法律、行政法规规定实行垂直领导的以外，市级行政管理部门不向示范区派出机构。

[第 9 条 · 第一款市级管理权限的授权或者委托 · 查看 Lean 形式化](天津国家自主创新示范区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市级管理权限的授权或者委托。在市人民政府规定的具体事项中，依法由市人民政府管理的事项及需要全市统筹的重大事项不适用此授权或委托规则 -/
def mayDelegateCityPower (listed cityMustManage majorCitywideCoordination : Bool) : Bool :=
  listed && !(cityMustManage || majorCitywideCoordination)

theorem delegationBlockedByEitherException (listed cityMustManage majorCitywideCoordination : Bool)
    (h : (cityMustManage || majorCitywideCoordination) = true) :
    mayDelegateCityPower listed cityMustManage majorCitywideCoordination = false := by
  unfold mayDelegateCityPower
  rw [h]
  cases listed <;> decide

example : mayDelegateCityPower true false false = true := by decide
example : mayDelegateCityPower true false true = false := by decide
example : mayDelegateCityPower false false false = false := by decide
```

</details>

> 第十二条　在示范区重点发展新一代信息技术、高端装备制造、新能源与新能源汽车、新材料、生物医药等战略性新兴产业，加快发展现代服务业，推动信息技术应用创新、人工智能、大数据、区块链、科技金融、海洋经济等细分产业发展。

[第 12 条 · 示范区产业发展方向 · 查看 Lean 形式化](天津国家自主创新示范区条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 示范区产业发展方向。示范区重点促进条列战略新兴产业及现代服务业 -/
def innovationZoneIndustryPromotion (withinInnovationZone listedStrategicEmergingIndustry modernServiceIndustry : Bool) : Bool :=
  withinInnovationZone && (listedStrategicEmergingIndustry || modernServiceIndustry)

theorem innovationZoneIndustryPromotionBoundary :
    innovationZoneIndustryPromotion true true true = true ∧ innovationZoneIndustryPromotion false true true = false := by decide

example : innovationZoneIndustryPromotion true true true = true := by decide
example : innovationZoneIndustryPromotion false true true = false := by decide
```

</details>

> 第十七条　在示范区营造稳定、公平、透明和可预期的营商环境，为企业投资经营提供优质高效的服务、配套完备的设施、共享便捷的资源，平等保护市场主体的合法权益。

[第 17 条 · 营商环境和权益保护 · 查看 Lean 形式化](天津国家自主创新示范区条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境和权益保护。示范区为经营主体提供优质服务配套和资源并平等保护合法权益 -/
def innovationZoneEqualBusinessProtection (withinInnovationZone businessEntity investmentServicesAvailable equalProtection : Bool) : Bool :=
  withinInnovationZone && businessEntity && investmentServicesAvailable && equalProtection

theorem innovationZoneEqualBusinessProtectionBoundary :
    innovationZoneEqualBusinessProtection true true true true = true ∧ innovationZoneEqualBusinessProtection true true true false = false := by decide

example : innovationZoneEqualBusinessProtection true true true true = true := by decide
example : innovationZoneEqualBusinessProtection true true true false = false := by decide
```

</details>

### [天津市不动产登记条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第二十三条　不动产权属证书或者不动产登记证明记载的事项应当与不动产登记簿一致；记载不一致的，除有证据证明不动产登记簿确有错误外，以不动产登记簿为准。

[第 23 条 · 登记簿优先的条件 · 查看 Lean 形式化](天津市不动产登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记簿优先的条件。权属证书或登记证明记载与登记簿不一致且无证据证明登记簿确有错误时，以登记簿为准。 -/
def registerControls (conflict provenRegisterError : Bool) : Bool :=
  conflict && !provenRegisterError

theorem registerControlsOnConflict (provenRegisterError : Bool) :
    registerControls true provenRegisterError = !provenRegisterError := rfl

example : registerControls true false = true := rfl
example : registerControls true true = false := rfl
example : registerControls false false = false := rfl
```

</details>

> 第三十六条　集体土地所有权不动产登记，依照下列规定提出申请：
> (一)土地属于村农民集体所有的，由村集体经济组织申请。没有集体经济组织的，由村民委员会代为申请。
> (二)土地分别属于村内两个以上农民集体所有的，由村内各集体经济组织申请。没有村集体经济组织的，由村民小组代为申请。
> (三)土地属于乡(镇)农民集体所有的，由乡(镇)集体经济组织申请。

[第 36 条 · 集体土地所有权登记的申请主体 · 查看 Lean 形式化](天津市不动产登记条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体土地所有权登记的申请主体。按土地所属集体和是否设集体经济组织确定申请主体。 -/
inductive CollectiveScope where
  | village | withinVillage | township

inductive CollectiveApplicant where
  | villageOrganization | villageCommittee | withinVillageOrganizations
  | villageGroups | townshipOrganization
  deriving DecidableEq

def collectiveApplicant (scope : CollectiveScope) (hasOrganization : Bool) :
    CollectiveApplicant :=
  match scope, hasOrganization with
  | .village, true => .villageOrganization
  | .village, false => .villageCommittee
  | .withinVillage, true => .withinVillageOrganizations
  | .withinVillage, false => .villageGroups
  | .township, _ => .townshipOrganization

theorem villageCommitteeFallback :
    collectiveApplicant .village false = .villageCommittee := rfl

example : collectiveApplicant .withinVillage false = .villageGroups := rfl
example : collectiveApplicant .withinVillage true ≠ .villageGroups := by decide
example : collectiveApplicant .township false = .townshipOrganization := rfl
```

</details>

> 第七十八条　本条例实施前依法制作的不动产登记簿、核发的各类不动产权属证书、登记证明继续有效。

[第 78 条 · 旧有登记簿证书和证明的过渡有效 · 查看 Lean 形式化](天津市不动产登记条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旧有登记簿证书和证明的过渡有效。施行前依法制作核发的登记簿、产权证和登记证明继续有效 -/
def previousPropertyRecordsValidity (legallyMadeBeforeCommencement propertyRegister titleCertificate registrationProof : Bool) : Bool :=
  legallyMadeBeforeCommencement && (propertyRegister || titleCertificate || registrationProof)

theorem previousPropertyRecordsValidityBoundary :
    previousPropertyRecordsValidity true true true true = true ∧ previousPropertyRecordsValidity false true true true = false := by decide

example : previousPropertyRecordsValidity true true true true = true := by decide
example : previousPropertyRecordsValidity false true true true = false := by decide
```

</details>

### [天津市专利促进条例](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224)

索引公布日 2025-09-24，施行日 2025-11-01。

> 第十八条　本市建立专利合规性承诺制度。单位或者个人申请政府资金、参评政府奖项等活动涉及专利的，应当以书面形式作出相关产品、服务或者项目不侵犯他人专利权的承诺，并约定违背承诺的责任。
> 鼓励市场主体在交易、投资、合作等市场活动中作出不侵犯他人专利权的承诺。

[第 18 条 · 第一款政府资金申请与政府奖项参评 · 查看 Lean 形式化](天津市专利促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府资金申请与政府奖项参评。活动涉及专利时，需提交书面不侵权承诺并约定违约责任 -/
def commitmentCheck (funding award patent written liability : Bool) : Bool :=
  !((funding || award) && patent) || (written && liability)

theorem missingLiabilityFails (funding award : Bool)
    (covered : (funding || award) = true) :
    commitmentCheck funding award true true false = false := by
  simp [commitmentCheck, covered]

example : commitmentCheck true false true true true = true := by decide
example : commitmentCheck false true true true false = false := by decide
example : commitmentCheck false true false false false = true := by decide
```

</details>

### [天津市中医药条例](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242)

索引公布日 2021-09-27，施行日 2021-11-01。

> 第十条　本市健全与北京市、河北省等地区中医药发展合作交流机制，共建中医药传承创新发展平台，推进区域中医药服务、产业、教育、科研等协同发展。

[第 10 条 · 京津冀等地区中医药发展的交流合作 · 查看 Lean 形式化](天津市中医药条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 京津冀等地区中医药发展的交流合作。建立区域合作机制并推动传统医药传承平台及服务产业教育科研协同 -/
def regionalTraditionalMedicineCooperation (regionalPartner traditionalMedicineCooperation jointPlatform coordinatedSectorDevelopment : Bool) : Bool :=
  regionalPartner && traditionalMedicineCooperation && jointPlatform && coordinatedSectorDevelopment

theorem regionalTraditionalMedicineCooperationBoundary :
    regionalTraditionalMedicineCooperation true true true true = true ∧ regionalTraditionalMedicineCooperation true true true false = false := by decide

example : regionalTraditionalMedicineCooperation true true true true = true := by decide
example : regionalTraditionalMedicineCooperation true true true false = false := by decide
```

</details>

> 第二十七条　本市鼓励医疗机构根据临床用药需要依法配制和使用中药制剂，支持以中药制剂为基础研制中药新药。
> 市药监部门应当优化中药制剂注册和备案管理，促进中药制剂研发和合理使用。医疗机构配制的中药制剂品种，应当依法取得制剂批准文号。仅应用传统工艺配制的中药制剂品种，向市药监部门备案后即可配制，不需要取得制剂批准文号。
> 医疗机构委托配制中药制剂的，应当委托取得药品生产许可证并通过药品生产质量管理规范符合性检查的药品生产企业，或者取得医疗机构制剂许可证的其他医疗机构。委托配制中药制剂，应当向市药监部门备案。

[第 27 条 · 中药制剂的行政准入和委托备案 · 查看 Lean 形式化](天津市中医药条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中药制剂的行政准入和委托备案。原则依法获得批准，法定例外履行备案；委托须符合法定资质并向市药监部门备案 -/
def traditionalPreparationAdministrativeFiling (medicalInstitution nonEntrusted approvalNumber traditionalProcessException filedWithMunicipalRegulator entrusted qualifiedProvider : Bool) : Bool :=
  medicalInstitution && ((nonEntrusted && (approvalNumber || (traditionalProcessException && filedWithMunicipalRegulator))) || (entrusted && qualifiedProvider && filedWithMunicipalRegulator))

theorem traditionalPreparationAdministrativeFilingBoundary :
    traditionalPreparationAdministrativeFiling true true true true true true true = true ∧ traditionalPreparationAdministrativeFiling false true true true true true true = false := by decide

example : traditionalPreparationAdministrativeFiling true true true true true true true = true := by decide
example : traditionalPreparationAdministrativeFiling false true true true true true true = false := by decide
```

</details>

> 第四十条　本市鼓励科研机构、高等学校、医疗机构等运用现代科学技术和传统中医药研究方法，加强对中医药文献、中医药专家的学术思想和诊疗经验以及民间中医药技术方法的整理、研究和利用。
> 本市支持企业基于经典名方、名中医经验方、医疗机构中药制剂的新药研发，运用新技术、新工艺、新剂型改进已上市中药品种，开展中医医疗器械和中药制药设备研发。

[第 40 条 · 中医药文献和经验研究的鼓励 · 查看 Lean 形式化](天津市中医药条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医药文献和经验研究的鼓励。鼓励条列科研高校医疗机构对文献理论经验及民间传统资料整理研究利用 -/
def traditionalMedicineArchivalResearch (researchUniversityOrMedicalInstitution historicalLiterature expertExperience folkTraditionArchive organizes studies uses : Bool) : Bool :=
  researchUniversityOrMedicalInstitution && (historicalLiterature || expertExperience || folkTraditionArchive) && (organizes || studies || uses)

theorem traditionalMedicineArchivalResearchBoundary :
    traditionalMedicineArchivalResearch true true true true true true true = true ∧ traditionalMedicineArchivalResearch false true true true true true true = false := by decide

example : traditionalMedicineArchivalResearch true true true true true true true = true := by decide
example : traditionalMedicineArchivalResearch false true true true true true true = false := by decide
```

</details>

> 第五十二条　开展下列与中医药有关的评审、评估、鉴定活动时，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参与：
> （一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
> （二）中医医疗服务收费项目和价格标准的制定、调整；
> （三）中医药专业技术职务任职资格评审；
> （四）中医药医疗、教学、科研机构评审、评估；
> （五）中医药科研项目评审、成果鉴定；
> （六）其他与中医药评审、评估、鉴定有关的活动。

[第 52 条 · 第五十二条列举活动的组织要求 · 查看 Lean 形式化](天津市中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十二条列举活动的组织要求。开展条文所列活动，须成立相应专门组织或者有中医药专家参与。 -/
def reviewOrganizationSatisfied (listedActivity hasPanel hasExpert : Prop) : Prop :=
  listedActivity → hasPanel ∨ hasExpert

theorem listedReviewWithoutPanelRequiresExpert {listedActivity hasPanel hasExpert : Prop}
    (satisfied : reviewOrganizationSatisfied listedActivity hasPanel hasExpert)
    (listed : listedActivity) (noPanel : ¬ hasPanel) : hasExpert :=
  (satisfied listed).resolve_left noPanel

example : reviewOrganizationSatisfied True False True := by
  intro _
  exact Or.inr trivial

example : ¬ reviewOrganizationSatisfied True False False := by
  intro satisfied
  exact (satisfied trivial).elim id id
```

</details>

### [天津市义务植树条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第四条　本条例所称适龄公民，是指年满11岁至60岁的男性公民和年满11岁至55岁的女性公民。但丧失劳动能力的除外。

[第 4 条 · 适龄公民的年龄界限和劳动能力例外 · 查看 Lean 形式化](天津市义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适龄公民的年龄界限和劳动能力例外。使用周岁及劳动能力状态判断，男性上限六十周岁、女性五十五周岁。 -/
def treePlantingAgeEligible (age : Nat) (male lostWorkCapacity : Bool) : Prop :=
  lostWorkCapacity = false ∧ 11 ≤ age ∧ age ≤ (if male then 60 else 55)

theorem female_over_upper_age_ineligible (age : Nat) (lostWorkCapacity : Bool)
    (above : 55 < age) : ¬ treePlantingAgeEligible age false lostWorkCapacity := by
  intro eligible
  have upper : age ≤ 55 := eligible.2.2
  omega

example : treePlantingAgeEligible 60 true false := by
  unfold treePlantingAgeEligible
  decide

example : ¬ treePlantingAgeEligible 55 false true := by
  unfold treePlantingAgeEligible
  decide
```

</details>

> 第二十条　义务栽植的树木、花草，由所有权人或者管护责任人负责养护管理。

[第 20 条 · 义务栽植的后续管护 · 查看 Lean 形式化](天津市义务植树条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 义务栽植的后续管护。义务栽植的树木花草由所有权人或管护责任人养护 -/
def voluntaryPlantingCareDuty (statutoryPlanting owner steward : Bool) : Bool :=
  statutoryPlanting && (owner || steward)

theorem plantedTreeMaintenanceBoundary : voluntaryPlantingCareDuty true false true = true := by decide

example : voluntaryPlantingCareDuty true true false = true := by decide
example : voluntaryPlantingCareDuty true false false = false := by decide
```

</details>

> 第二十四条　不完成下达的义务植树任务，又拒不缴纳绿化费的单位，由义务植树主管部门处以应缴绿化费数额三倍以下罚款。

[第 24 条 · 单位未完成义务植树任务且拒缴绿化费的罚款上限 · 查看 Lean 形式化](天津市义务植树条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位未完成义务植树任务且拒缴绿化费的罚款上限。同时核对任务完成和拒缴状态，并以应缴费的三倍限定罚款。 -/
def plantingFineWithinArticle (completed refusesPayment : Bool) (fee fine : Nat) : Prop :=
  completed = false ∧ refusesPayment = true ∧ fine ≤ 3 * fee

theorem fine_above_three_times_fee_excluded (completed refusesPayment : Bool)
    (fee fine : Nat) (above : 3 * fee < fine) :
    ¬ plantingFineWithinArticle completed refusesPayment fee fine := by
  intro admissible
  exact Nat.not_lt_of_ge admissible.2.2 above

example : plantingFineWithinArticle false true 100 300 := by
  unfold plantingFineWithinArticle
  decide

example : ¬ plantingFineWithinArticle false false 100 200 := by
  unfold plantingFineWithinArticle
  decide
```

</details>

> 第二十六条　不按期缴纳绿化费的，从逾期之日起，按日加收千分之二的滞纳金。

[第 26 条 · 逾期日滞纳金 · 查看 Lean 形式化](天津市义务植树条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期日滞纳金。逾期后按日加收本金千分之二，模型表示未作货币舍入的千分量 -/
def lateGreeningChargeMilli (unpaidPrincipal overdueDays : Nat) : Nat :=
  2 * unpaidPrincipal * overdueDays

theorem greeningFeeLateChargeBoundary : lateGreeningChargeMilli 1000 1 = 2000 ∧ lateGreeningChargeMilli 1000 0 = 0 := by decide

example : lateGreeningChargeMilli 550 2 = 2200 := by decide
example : lateGreeningChargeMilli 550 2 ≠ 1100 := by decide
```

</details>

### [天津市乡、民族乡、镇人民代表大会工作若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b)

索引公布日 2024-09-27，施行日 2024-09-27。

> 第七条　乡、民族乡、镇人民代表大会会议有三分之二以上的代表出席，始得举行。

[第 7 条 · 举行会议的出席门槛 · 查看 Lean 形式化](天津市乡、民族乡、镇人民代表大会工作若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举行会议的出席门槛。实际出席的代表人数须达到代表总数的三分之二，以乘法表达整数比较。 -/
def meetsAttendanceQuorum (present total : Nat) : Prop := total * 2 ≤ present * 3

theorem quorumForMultipleOfThree (present groups : Nat) :
    meetsAttendanceQuorum present (groups * 3) ↔ groups * 2 ≤ present := by
  unfold meetsAttendanceQuorum
  omega

example : meetsAttendanceQuorum 14 21 := by
  unfold meetsAttendanceQuorum
  decide
example : ¬ meetsAttendanceQuorum 14 22 := by
  unfold meetsAttendanceQuorum
  decide
```

</details>

> 第十二条　乡、民族乡、镇人民代表大会主席团由五人至十一人组成。
> 乡、民族乡、镇的人民代表大会主席团成员不得担任国家行政机关的职务；如果担任国家行政机关的职务，必须向本级人民代表大会辞去主席团成员的职务。

[第 12 条 · 主席团人数及成员兼职限制 · 查看 Lean 形式化](天津市乡、民族乡、镇人民代表大会工作若干规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团人数及成员兼职限制。主席团由五至十一人组成，成员不得担任国家行政机关职务。 -/
def presidiumCompositionComplies (members : Nat) (hasAdministrativeOfficer : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ hasAdministrativeOfficer = false

theorem administrativeOfficePreventsCompliance (members : Nat) :
    ¬ presidiumCompositionComplies members true := by
  simp [presidiumCompositionComplies]

example : presidiumCompositionComplies 11 false := by
  unfold presidiumCompositionComplies
  decide
example : ¬ presidiumCompositionComplies 12 false := by
  unfold presidiumCompositionComplies
  decide
example : ¬ presidiumCompositionComplies 5 true := by
  unfold presidiumCompositionComplies
  decide
```

</details>

### [天津市乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537)

索引公布日 2021-09-27，施行日 2021-11-01。

> 第二十六条　支持引进国内外现代农业领域科技顶尖人才、专家，鼓励涉农科研院所、涉农企业引进育种、农药、肥料、兽药、兽用生物制品及疫苗等方面专业人才。

[第 26 条 · 现代农业高端专家及专业人才鼓励政策 · 查看 Lean 形式化](天津市乡村振兴促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现代农业高端专家及专业人才鼓励政策。支持引进现代农业专家，鼓励涉农科研院所企业引进专业人才 -/
def ruralAgriculturalTalentRecruitment (modernAgriculturalTalent topExpert professionalSpecialist agricultureResearchOrBusiness : Bool) : Bool :=
  modernAgriculturalTalent && (topExpert || (professionalSpecialist && agricultureResearchOrBusiness))

theorem ruralAgriculturalTalentRecruitmentBoundary :
    ruralAgriculturalTalentRecruitment true true true true = true ∧ ruralAgriculturalTalentRecruitment false true true true = false := by decide

example : ruralAgriculturalTalentRecruitment true true true true = true := by decide
example : ruralAgriculturalTalentRecruitment false true true true = false := by decide
```

</details>

> 第三十八条　市和区人民政府应当统筹城乡环境治理。禁止违法将污染环境、破坏生态的产业、企业向农村转移。禁止违法将城镇垃圾、工业固体废物、未经达标处理的城镇污水等向农业农村转移。禁止向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥以及可能造成土壤污染的清淤底泥、尾矿、矿渣等；禁止将有毒有害废物用作肥料或者用于造田和土地复垦。

[第 38 条 · 向农用地排放超标污水、污泥的禁止规定 · 查看 Lean 形式化](天津市乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向农用地排放超标污水、污泥的禁止规定。向农用地排放的污水或者污泥，重金属或其他有毒有害物质含量超标即触发该项禁止 -/
inductive DischargeMaterial where
  | wastewater | sludge | other
  deriving DecidableEq

def article38DischargeForbidden (ontoAgriculturalLand : Bool)
    (material : DischargeMaterial) (heavyMetalExcess toxicExcess : Bool) : Prop :=
  ontoAgriculturalLand = true ∧
    (material = .wastewater ∨ material = .sludge) ∧
    (heavyMetalExcess = true ∨ toxicExcess = true)

theorem sludgeDischargeForbiddenOnEitherExcess (heavyMetalExcess toxicExcess : Bool)
    (excess : heavyMetalExcess = true ∨ toxicExcess = true) :
    article38DischargeForbidden true .sludge heavyMetalExcess toxicExcess :=
  ⟨rfl, Or.inr rfl, excess⟩

example : article38DischargeForbidden true .wastewater false true := by
  unfold article38DischargeForbidden
  decide

example : ¬ article38DischargeForbidden false .sludge true true := by
  unfold article38DischargeForbidden
  decide

example : ¬ article38DischargeForbidden true .sludge false false := by
  unfold article38DischargeForbidden
  decide
```

</details>

### [天津市人体器官捐献条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684)

索引公布日 2012-12-24，施行日 2013-03-01。

> 第八条　市人体器官捐献委员会负责人体器官捐献的组织协调和推动工作。
> 市卫生行政管理部门负责人体器官捐献的监督管理工作。
> 市红十字会负责人体器官捐献的宣传动员、捐献登记、捐献见证、捐献颁证、人道救助、缅怀纪念等工作。

[第 8 条 · 捐献行政职责分配 · 查看 Lean 形式化](天津市人体器官捐献条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献行政职责分配。委员会组织协调、卫生主管监督、红十字会办理登记等行政服务 -/
def organDonationAdministrativeAllocation (donationCommittee organizationCoordination healthAuthority supervision municipalRedCross registrationOrService : Bool) : Bool :=
  (donationCommittee && organizationCoordination) || (healthAuthority && supervision) || (municipalRedCross && registrationOrService)

theorem organDonationAdministrativeAllocationBoundary :
    organDonationAdministrativeAllocation true true true true true true = true ∧ organDonationAdministrativeAllocation true false true false true false = false := by decide

example : organDonationAdministrativeAllocation true true true true true true = true := by decide
example : organDonationAdministrativeAllocation true false true false true false = false := by decide
```

</details>

> 第十条　人体器官捐献协调员负责人体器官捐献的知识普及、宣传咨询、信息报送，与具有捐献意愿的人员及其亲属沟通交流，参与人体器官捐献者的缅怀纪念活动。

[第 10 条 · 人体器官捐献协调员职责 · 查看 Lean 形式化](天津市人体器官捐献条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人体器官捐献协调员职责。承担宣传咨询信息报送、同意愿人及其家属沟通、参与纪念 -/
def organDonationCoordinatorAdministration (donationCoordinator educationConsultation informationReporting donorFamilyCommunication commemorativeActivity : Bool) : Bool :=
  donationCoordinator && (educationConsultation || informationReporting || donorFamilyCommunication || commemorativeActivity)

theorem organDonationCoordinatorAdministrationBoundary :
    organDonationCoordinatorAdministration true true true true true = true ∧ organDonationCoordinatorAdministration false true true true true = false := by decide

example : organDonationCoordinatorAdministration true true true true true = true := by decide
example : organDonationCoordinatorAdministration false true true true true = false := by decide
```

</details>

> 第十二条　市红十字会及其委托的区县红十字会是人体器官捐献的登记机构。
> 人体器官捐献登记机构应当将其联系地址、联系方式等信息向社会公布。

[第 12 条 · 第一款登记机构认定 · 查看 Lean 形式化](天津市人体器官捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款登记机构认定。市红十字会和经其委托的区县红十字会均属于登记机构。 -/
inductive RedCrossOffice where
  | municipal
  | districtOrCounty
  | other
  deriving DecidableEq

def isRegistrationOffice (office : RedCrossOffice) (delegated : Bool) : Bool :=
  match office with
  | .municipal => true
  | .districtOrCounty => delegated
  | .other => false

theorem registrationOfficeWithoutDelegation (office : RedCrossOffice) :
    isRegistrationOffice office false = true ↔ office = .municipal := by
  cases office <;> decide

example : isRegistrationOffice .districtOrCounty true = true := rfl
example : isRegistrationOffice .districtOrCounty false = false := rfl
example : isRegistrationOffice .other true = false := rfl
```

</details>

> 第十八条　捐献意愿表达人和捐献者的捐献意愿、捐献行为、人格尊严受法律保护和社会尊重。

[第 18 条 · 捐献意愿和人格受保护 · 查看 Lean 形式化](天津市人体器官捐献条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献意愿和人格受保护。捐献者和意愿表示人的意愿行为人格尊严均受保护 -/
def organDonorRightsProtection (donor expressesDonationIntent donationIntent donationConduct dignity : Bool) : Bool :=
  (donor || expressesDonationIntent) && (donationIntent || donationConduct || dignity)

theorem organDonorRightsProtectionBoundary :
    organDonorRightsProtection true true true true true = true ∧ organDonorRightsProtection false false true true true = false := by decide

example : organDonorRightsProtection true true true true true = true := by decide
example : organDonorRightsProtection false false true true true = false := by decide
```

</details>

### [天津市人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第十八条　依法办理结婚登记的公民，享受婚假十日。
> 符合法律、法规规定生育子女的夫妻，女方在享受国家规定的生育假（产假）的基础上增加生育假（产假）六十日，男方享受十五日的陪产假。
> 符合法律、法规规定生育子女的夫妻，在子女三周岁以下期间，用人单位每年给予夫妻双方各十日的育儿假。
> 农村居民符合法律、法规规定生育子女的，由所在乡、镇人民政府、街道办事处、居民委员会、村民委员会根据实际情况给予奖励。

[第 18 条 · 第三款年度育儿假 · 查看 Lean 形式化](天津市人口与计划生育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款年度育儿假。符合法规规定生育且子女未满三周岁时，夫妻双方每人每年十日。 -/
def annualChildcareLeavePerParent (qualifyingBirth : Bool) (childAgeYears : Nat) : Nat :=
  if qualifyingBirth && childAgeYears < 3 then 10 else 0

theorem noAnnualChildcareLeaveAtThree : annualChildcareLeavePerParent true 3 = 0 := by
  decide

example : annualChildcareLeavePerParent true 2 = 10 := by decide
example : annualChildcareLeavePerParent false 2 = 0 := by decide
```

</details>

> 第二十六条　六十周岁以上的老年人患病住院的，其子女所在单位应当支持护理照料，给予独生子女每年累计二十日、非独生子女每年累计十日的护理假。

[第 26 条 · 按年龄、住院及独生子女身份判断年度护理假 · 查看 Lean 形式化](天津市人口与计划生育条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按年龄、住院及独生子女身份判断年度护理假。年满六十周岁的老年人患病住院时，独生子女每年累计二十日，非独生子女累计十日。 -/
def annualCareLeave (parentAgeYears : Nat) (hospitalizedForIllness onlyChild : Bool) : Nat :=
  if parentAgeYears >= 60 && hospitalizedForIllness then
    if onlyChild then 20 else 10
  else 0

theorem onlyChildReceivesTenMoreCareDays :
    annualCareLeave 60 true true = annualCareLeave 60 true false + 10 := by
  decide

example : annualCareLeave 70 true false = 10 := by decide
example : annualCareLeave 59 true true = 0 := by decide
example : annualCareLeave 70 false true = 0 := by decide
```

</details>

> 第四十条　本条例所称的城镇居民、农村居民，依照居民户口登记簿确定。

[第 40 条 · 城乡居民认定依据 · 查看 Lean 形式化](天津市人口与计划生育条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡居民认定依据。城镇或农村居民依居民户口登记簿判定 -/
def householdRegisterResidentClassification (populationPlanningProvision classifiesUrbanResident classifiesRuralResident basedOnHouseholdRegister : Bool) : Bool :=
  populationPlanningProvision && (classifiesUrbanResident || classifiesRuralResident) && basedOnHouseholdRegister

theorem householdRegisterResidentClassificationBoundary :
    householdRegisterResidentClassification true true true true = true ∧ householdRegisterResidentClassification true true true false = false := by decide

example : householdRegisterResidentClassification true true true true = true := by decide
example : householdRegisterResidentClassification true true true false = false := by decide
```

</details>

### [天津市人工影响天气管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第六条　市和有农业的区人民政府应当将人工影响天气工作纳入本区域国民经济和社会发展规划和计划，人工影响天气工作所需经费应当列入同级财政预算。

[第 6 条 · 规划、计划和同级预算 · 查看 Lean 形式化](天津市人工影响天气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划、计划和同级预算。市人民政府和有农业的区人民政府须将有关工作纳入规划和计划，并将工作经费纳入同级财政预算。 -/
inductive Government where
  | city
  | district (hasAgriculture : Bool)

def weatherFundingReview (government : Government)
    (inDevelopmentPlan inDevelopmentProgram inSameLevelBudget : Bool) : Option Bool :=
  match government with
  | .district false => none
  | _ => some (inDevelopmentPlan && inDevelopmentProgram && inSameLevelBudget)

theorem agriculturalDistrictMissingBudget (inPlan inProgram : Bool) :
    weatherFundingReview (.district true) inPlan inProgram false = some false := by
  cases inPlan <;> cases inProgram <;> rfl

example : weatherFundingReview .city true true true = some true := by decide
example : weatherFundingReview (.district true) true false true = some false := by decide
example : weatherFundingReview (.district false) false false false = none := by decide
```

</details>

### [天津市人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd)

索引公布日 2024-01-26，施行日 2024-03-01。

> 第五十二条　本市健全完善流动人员人事档案管理服务体系，促进人才资源顺畅有序流动。
> 公共人力资源服务机构和经市人力资源和社会保障部门授权的单位应当免费为流动人员提供人事档案基本公共服务。

[第 52 条 · 第二款的流动人员人事档案基本公共服务 · 查看 Lean 形式化](天津市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的流动人员人事档案基本公共服务。服务对象为流动人员、事项为人事档案基本公共服务，且提供方为公共人力资源服务机构或经市人力资源和社会保障部门授权的单位时，应当免费提供。 -/
def mustProvideFreeArchiveService
    (mobileWorker basicArchiveService publicAgency cityAuthorized : Bool) : Bool :=
  mobileWorker && basicArchiveService && (publicAgency || cityAuthorized)

theorem authorizedUnitMustProvideFreeArchiveService (publicAgency : Bool) :
    mustProvideFreeArchiveService true true publicAgency true = true := by
  cases publicAgency <;> decide

example : mustProvideFreeArchiveService true true true false = true := by decide
example : mustProvideFreeArchiveService true true false false = false := by decide
example : mustProvideFreeArchiveService true false true true = false := by decide
```

</details>

### [天津市人民代表大会代表建议、批评和意见工作条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd)

索引公布日 2022-12-01，施行日 2022-12-01。

> 第五条　代表要围绕改革发展稳定大局和人民群众普遍关注的问题，积极提出建议、批评和意见。

[第 5 条 · 代表建议批评意见的着眼点 · 查看 Lean 形式化](天津市人民代表大会代表建议、批评和意见工作条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议批评意见的着眼点。代表围绕改革发展稳定和群众普遍关注问题积极建言 -/
def deputyProposalSubjectMatter (peopleCongressDeputy reformDevelopmentStability publicConcern proposal criticism opinion : Bool) : Bool :=
  peopleCongressDeputy && (reformDevelopmentStability || publicConcern) && (proposal || criticism || opinion)

theorem deputyProposalSubjectMatterBoundary :
    deputyProposalSubjectMatter true true true true true true = true ∧ deputyProposalSubjectMatter false true true true true true = false := by decide

example : deputyProposalSubjectMatter true true true true true true = true := by decide
example : deputyProposalSubjectMatter false true true true true true = false := by decide
```

</details>

> 第十条　下列事项不作为代表建议、批评和意见：
> （一）不属于本市有关机关、组织职责范围的；
> （二）解决代表本人及其亲属个人问题的；
> （三）应当通过检举、控告、申诉等程序解决的；
> （四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；
> （五）其他不宜作为代表建议、批评和意见的。

[第 10 条 · 代表建议、批评和意见的排除条件 · 查看 Lean 形式化](天津市人民代表大会代表建议、批评和意见工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的排除条件。超出本市有关机关或组织职责、解决代表本人及亲属个人问题、应走检举等程序、涉及所列机关具体案件或其他不宜事项，任一情形触发排除。 -/
def excludedSuggestion (outOfScope personal otherProcedure specificCase otherwiseUnsuitable : Bool) :
    Bool :=
  outOfScope || personal || otherProcedure || specificCase || otherwiseUnsuitable

theorem specificCaseExcluded (outOfScope personal otherProcedure otherwiseUnsuitable : Bool) :
    excludedSuggestion outOfScope personal otherProcedure true otherwiseUnsuitable = true := by
  simp [excludedSuggestion]

example : excludedSuggestion false true false false false = true := rfl
example : excludedSuggestion false false false false false = false := rfl
```

</details>

> 第二十三条　承办单位应当针对代表建议、批评和意见的内容，区别不同情况，实事求是、具体明确地答复代表：
> （一）代表建议、批评和意见所提事项已经解决或者采纳的，应当将解决或者采纳的情况答复代表；
> （二）代表建议、批评和意见所提事项正在解决的，应当将解决方案、解决时限、工作进度等答复代表并予以落实；
> （三）代表建议、批评和意见所提事项不具备解决条件或者不能采纳的，应当将具体原因如实向代表说明。

[第 23 条 · 按事项进展作答 · 查看 Lean 形式化](天津市人民代表大会代表建议、批评和意见工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按事项进展作答。区分已解决或采纳、正在解决、无法解决或采纳三种情况，确定相应答复内容及落实要求。 -/
inductive SuggestionProgress where
  | resolvedOrAdopted | ongoing | cannotResolveOrAdopt

structure ReplyDuty where
  reportOutcome : Bool
  reportPlanDeadlineProgress : Bool
  implement : Bool
  explainSpecificReasonsTruthfully : Bool
  deriving DecidableEq

def replyDuty : SuggestionProgress → ReplyDuty
  | .resolvedOrAdopted => ⟨true, false, false, false⟩
  | .ongoing => ⟨false, true, true, false⟩
  | .cannotResolveOrAdopt => ⟨false, false, false, true⟩

theorem ongoingReplyAndImplementation :
    (replyDuty .ongoing).reportPlanDeadlineProgress = true ∧
      (replyDuty .ongoing).implement = true := ⟨rfl, rfl⟩

example : (replyDuty .cannotResolveOrAdopt).explainSpecificReasonsTruthfully = true := rfl
example : (replyDuty .resolvedOrAdopted).implement = false := rfl
```

</details>

### [天津市人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03)

索引公布日 2017-12-22，施行日 2017-12-22。

> 第二十二条　市人大常委会表决人事任免案，采用无记名方式，可以使用电子表决器。表决撤职案应当采用无记名投票方式。
> 市人大常委会表决人事任免案，以全体组成人员的过半数通过。
> 表决结果由会议主持人当场宣布。

[第 22 条 · 表决的通过票数 · 查看 Lean 形式化](天津市人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决的通过票数。赞成票以全体组成人员为基数计算，须严格超过一半 -/
def article22EnoughVotes (total affirmative : Nat) : Prop :=
  total < 2 * affirmative

theorem exactlyHalfInsufficient (half : Nat) :
    ¬ article22EnoughVotes (half + half) half := by
  unfold article22EnoughVotes
  omega

example : article22EnoughVotes 41 21 := by
  unfold article22EnoughVotes
  decide
example : ¬ article22EnoughVotes 40 20 := by
  unfold article22EnoughVotes
  decide
```

</details>

> 第二十四条　市人大常委会对已通过任命职务的人员颁发任命书，但专门委员会、代表资格审查委员会、特定问题调查委员会的人员，决定任命的副市长和代理职务除外。
> 任命书由市人大常委会主任签署。

[第 24 条 · 任命书颁发的主体及例外 · 查看 Lean 形式化](天津市人民代表大会常务委员会人事任免办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任命书颁发的主体及例外。市人大常委会向已通过任命者颁发主任签署任命书，所列委员会人员和决定任命副市长代理除外 -/
def appointmentCertificateIssuance (approvedAppointment municipalStandingCommittee committeeMemberException decidedDeputyMayorOrActingRole signedByCommitteeDirector : Bool) : Bool :=
  approvedAppointment && municipalStandingCommittee && !committeeMemberException && !decidedDeputyMayorOrActingRole && signedByCommitteeDirector

theorem appointmentCertificateIssuanceBoundary :
    appointmentCertificateIssuance true true false false true = true ∧ appointmentCertificateIssuance true true true false true = false := by decide

example : appointmentCertificateIssuance true true false false true = true := by decide
example : appointmentCertificateIssuance true true true false true = false := by decide
```

</details>

### [天津市人民代表大会常务委员会公示地方性法规案办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb)

索引公布日 2014-07-25。

> 第三条　对市人大常委会主任会议决定列入市人大常委会会议议程的地方性法规案，市人大常委会有关工作机构应当及时在天津市人大常委会门户网站上公示法规草案全文，公开征求社会意见。
> 对不宜提前公开的法规草案，市人大常委会主任会议可以决定暂缓公示。

[第 3 条 · 第三条门户网站公示 · 查看 Lean 形式化](天津市人民代表大会常务委员会公示地方性法规案办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条门户网站公示。已列入会议议程的法规案应当及时公示草案全文，主任会议决定暂缓公示时除外。 -/
def publishFullDraftPromptly (listed deferredByChairMeeting : Bool) : Bool :=
  listed && !deferredByChairMeeting

theorem listed_without_immediate_publication_has_deferral (deferred : Bool)
    (h : publishFullDraftPromptly true deferred = false) : deferred = true := by
  cases deferred <;> simp_all [publishFullDraftPromptly]

example : publishFullDraftPromptly true false = true := by decide
example : publishFullDraftPromptly true true = false := by decide
```

</details>

> 第四条　下列地方性法规案，经主任会议决定，还应当通过《天津日报》、《今晚报》、北方网等新闻媒体向社会公示法规草案，公开征求意见：
> (一)涉及全市经济、社会发展重大问题的；
> (二)对公民、法人或者其他组织权利义务有重大影响的；
> (三)社会普遍关注的；
> (四)其他需要广泛听取各方面意见的。
> 按照前款规定公示法规草案，由市人大常委会办公厅发布公告，公开征求意见时间一般为十天。

[第 4 条 · 第四条第一款新闻媒体公示 · 查看 Lean 形式化](天津市人民代表大会常务委员会公示地方性法规案办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条第一款新闻媒体公示。主任会议决定且草案符合四类情形之一时，还应通过新闻媒体向社会公示。 -/
def publishViaNewsMedia
    (chairDecision citywideImportance majorRightsImpact broadConcern broadInputNeeded : Bool) : Bool :=
  chairDecision && (citywideImportance || majorRightsImpact || broadConcern || broadInputNeeded)

theorem public_concern_requires_chair_decision
    (chairDecision citywideImportance majorRightsImpact broadInputNeeded : Bool) :
    publishViaNewsMedia chairDecision citywideImportance majorRightsImpact true broadInputNeeded =
      chairDecision := by
  simp [publishViaNewsMedia]

example : publishViaNewsMedia true false true false false = true := by decide
example : publishViaNewsMedia false true true true true = false := by decide
```

</details>

### [天津市人民代表大会常务委员会执法检查办法](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013)

索引公布日 2025-07-30，施行日 2025-07-30。

> 第二十六条　市人大常委会分组会议审议执法检查报告时，法律、法规或者相关法律制度实施主管机关应当派人到会，听取意见，回答询问。
> 市人大常委会全体会议、联组会议审议执法检查报告时，法律、法规或者相关法律制度实施主管机关的负责人应当到会听取意见，回答询问。

[第 26 条 · 市人大常委会审议执法检查报告时实施主管机关的到会要求 · 查看 Lean 形式化](天津市人民代表大会常务委员会执法检查办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会审议执法检查报告时实施主管机关的到会要求。分组会议要求派人到会。全体会议和联组会议要求负责人到会。到会人员均须听取意见并回答询问。 -/
inductive ReviewMeeting where
  | group | plenary | joint

inductive Attendee where
  | absent | delegate | head

def attendanceMeetsArticle26 (meeting : ReviewMeeting) (attendee : Attendee)
    (heardComments answeredQuestions : Bool) : Bool :=
  let acceptedRole :=
    match meeting, attendee with
    | _, .head => true
    | .group, .delegate => true
    | _, _ => false
  acceptedRole && heardComments && answeredQuestions

theorem delegateSufficesOnlyForGroup :
    attendanceMeetsArticle26 .group .delegate true true = true ∧
    attendanceMeetsArticle26 .plenary .delegate true true = false ∧
    attendanceMeetsArticle26 .joint .delegate true true = false := by decide

example : attendanceMeetsArticle26 .joint .head true true = true := by decide
example : attendanceMeetsArticle26 .group .delegate true false = false := by decide
```

</details>

### [天津市人民代表大会常务委员会联系市人民代表大会代表办法](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd)

索引公布日 2025-07-30，施行日 2025-07-30。

> 第十条　常务委员会应当建立健全常务委员会组成人员联系代表制度。
> 常务委员会组成人员每人重点联系三至六名基层代表，每年至少开展一次同代表面对面交流活动，听取代表的意见和建议，并做好代表意见和建议的反馈工作。
> 常务委员会组成人员应当通过走访、座谈、调研、信函、电话等方式，加强同代表的联系。
> 常务委员会办事机构、工作机构应当做好常务委员会组成人员联系代表的相关服务工作。

[第 10 条 · 常委会组成人员每年联系代表的数量、面对面交流及反馈要求 · 查看 Lean 形式化](天津市人民代表大会常务委员会联系市人民代表大会代表办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会组成人员每年联系代表的数量、面对面交流及反馈要求。重点联系三至六名基层代表，每年至少开展一次面对面交流，并做好意见建议反馈。 -/
def memberContactMeetsRequirements (representatives exchanges : Nat) (feedback : Bool) : Bool :=
  decide (3 ≤ representatives ∧ representatives ≤ 6 ∧ 1 ≤ exchanges) && feedback

theorem sevenRepresentativesExceedsRange (exchanges : Nat) (feedback : Bool) :
    memberContactMeetsRequirements 7 exchanges feedback = false := by
  simp [memberContactMeetsRequirements]

example : memberContactMeetsRequirements 3 1 true = true := by decide
example : memberContactMeetsRequirements 6 0 true = false := by decide
example : memberContactMeetsRequirements 6 1 false = false := by decide
```

</details>

### [天津市人民代表大会常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852)

索引公布日 2018-07-25，施行日 2018-07-25。

> 第十条　提请市人大常委会讨论、决定重大事项的议案，应当在常委会会议举行的十五日以前提出。法律法规另有规定的，从其规定。
> 提请市人大常委会讨论、决定重大事项的议案，应当包括以下内容：
> （一）基本情况；
> （二）必要性、可行性说明；
> （三）法律、法规和政策依据；
> （四）需要解决的主要问题和解决方案；
> （五）其他有关资料。

[第 10 条 · 第十条第一款一般提出期限与第二款议案内容 · 查看 Lean 形式化](天津市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第一款一般提出期限与第二款议案内容。法律法规另有期限规定时，由外部给出按该规定判断的结果。通常期限按距会议至少十五日判断。议案内容需同时具备五项。 -/
structure ProposalMaterials where
  background : Bool
  necessityAndFeasibility : Bool
  legalAndPolicyBasis : Bool
  issuesAndSolutions : Bool
  otherRelevantMaterials : Bool

def materialsComplete (materials : ProposalMaterials) : Bool :=
  materials.background && materials.necessityAndFeasibility &&
    materials.legalAndPolicyBasis && materials.issuesAndSolutions &&
    materials.otherRelevantMaterials

def meetsSubmissionRequirements
    (daysBeforeMeeting : Nat) (specialDeadlineMet : Option Bool)
    (materials : ProposalMaterials) : Bool :=
  specialDeadlineMet.getD (decide (15 ≤ daysBeforeMeeting)) &&
    materialsComplete materials

theorem ordinarySubmissionWithCompleteMaterials
    (daysBeforeMeeting : Nat) (materials : ProposalMaterials)
    (complete : materialsComplete materials = true) :
    meetsSubmissionRequirements daysBeforeMeeting none materials = true ↔
      15 ≤ daysBeforeMeeting := by
  simp [meetsSubmissionRequirements, complete]

example : meetsSubmissionRequirements 15 none ⟨true, true, true, true, true⟩ = true := by decide
example : meetsSubmissionRequirements 14 none ⟨true, true, true, true, true⟩ = false := by decide
example : meetsSubmissionRequirements 10 (some true) ⟨true, true, true, true, true⟩ = true := by decide
example : meetsSubmissionRequirements 20 none ⟨true, true, true, false, true⟩ = false := by decide
```

</details>

### [天津市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a)

索引公布日 2022-02-14，施行日 2022-02-14。

> 第十四条　主席团主持市人民代表大会会议。主席团人数最多不超过市人民代表大会代表总数的十分之一。主席团的决定，由主席团全体成员的过半数通过。

[第 14 条 · 主席团规模与决定的票数门槛 · 查看 Lean 形式化](天津市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团规模与决定的票数门槛。主席团人数至多为代表总数的十分之一，决定须经主席团全体成员过半数通过 -/
def presidiumRule (delegates members yesVotes : Nat) : Prop :=
  10 * members ≤ delegates ∧ 2 * yesVotes > members

theorem halfVotesInsufficient {delegates members yesVotes : Nat}
    (half : 2 * yesVotes = members) :
    ¬ presidiumRule delegates members yesVotes := by
  intro compliance
  exact (Nat.ne_of_gt compliance.2) half

example : presidiumRule 100 10 6 := by unfold presidiumRule; decide
example : ¬ presidiumRule 100 11 11 := by unfold presidiumRule; decide
```

</details>

> 第七十三条　市人民代表大会通过的地方性法规，以市人民代表大会公告予以公布。

[第 73 条 · 市人大地方性法规的公布方式 · 查看 Lean 形式化](天津市人民代表大会议事规则.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大地方性法规的公布方式。市人大通过的地方性法规由大会公告公布 -/
def peopleCongressPromulgationForm (localRegulation adoptedByMunicipalPeopleCongress congressAnnouncement : Bool) : Bool :=
  localRegulation && adoptedByMunicipalPeopleCongress && congressAnnouncement

theorem peopleCongressPromulgationFormBoundary :
    peopleCongressPromulgationForm true true true = true ∧ peopleCongressPromulgationForm true true false = false := by decide

example : peopleCongressPromulgationForm true true true = true := by decide
example : peopleCongressPromulgationForm true true false = false := by decide
```

</details>

### [天津市企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa)

索引公布日 2010-07-22。

> 第十九条　工资集体协商会议由协商双方首席代表轮流主持，首次会议由提出协商意向一方的首席代表主持。

[第 19 条 · 首次工资协商会议主持人 · 查看 Lean 形式化](天津市企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次工资协商会议主持人。首次由提出协商意向的一方首席代表主持，此后双方首席代表轮流 -/
def firstWageNegotiationChair (wageBargainingMeeting chiefRepresentative firstMeeting initiatesBargaining chairsByRotation : Bool) : Bool :=
  wageBargainingMeeting && chiefRepresentative && ((firstMeeting && initiatesBargaining) || (!firstMeeting && chairsByRotation))

theorem firstWageNegotiationChairBoundary :
    firstWageNegotiationChair true true true true true = true ∧ firstWageNegotiationChair true true true false true = false := by decide

example : firstWageNegotiationChair true true true true true = true := by decide
example : firstWageNegotiationChair true true true false true = false := by decide
```

</details>

### [天津市企业职工民主管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第八条　集体企业职工，通过职工大会或者职工代表大会行使城镇集体所有制企业条例和乡村集体所有制企业条例规定的民主管理权利。

[第 8 条 · 集体企业职工民主管理渠道 · 查看 Lean 形式化](天津市企业职工民主管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体企业职工民主管理渠道。职工通过职工大会或职工代表大会行使民主管理权 -/
def collectiveEnterpriseWorkerParticipation (collectiveEnterpriseEmployee employeesMeeting employeesRepresentativeCongress : Bool) : Bool :=
  collectiveEnterpriseEmployee && (employeesMeeting || employeesRepresentativeCongress)

theorem collectiveEnterpriseWorkerParticipationBoundary :
    collectiveEnterpriseWorkerParticipation true true true = true ∧ collectiveEnterpriseWorkerParticipation false true true = false := by decide

example : collectiveEnterpriseWorkerParticipation true true true = true := by decide
example : collectiveEnterpriseWorkerParticipation false true true = false := by decide
```

</details>

> 第十一条　职工民主管理会议一般每半年召开一次。三分之一以上职工或者企业工会提议，经与企业协商，可以临时召开职工民主管理会议；企业也可以提议临时召开职工民主管理会议。

[第 11 条 · 职工或企业工会提议的临时会议 · 查看 Lean 形式化](天津市企业职工民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工或企业工会提议的临时会议。职工提议达到三分之一或企业工会提议时，还须经与企业协商。 -/
def temporaryMeetingByWorkersOrUnion
    (employees proposing : Nat) (unionProposed consulted : Bool) : Bool :=
  ((decide (0 < employees ∧ employees ≤ 3 * proposing)) || unionProposed) && consulted

theorem noTemporaryMeetingWithoutConsultation (employees proposing : Nat)
    (unionProposed : Bool) :
    temporaryMeetingByWorkersOrUnion employees proposing unionProposed false = false := by
  simp [temporaryMeetingByWorkersOrUnion]

example : temporaryMeetingByWorkersOrUnion 30 10 false true = true := by decide
example : temporaryMeetingByWorkersOrUnion 30 9 false true = false := by decide
example : temporaryMeetingByWorkersOrUnion 30 0 true true = true := by decide
```

</details>

> 第十五条　有限责任公司、股份有限公司的董事会、监事会中的职工代表（以下称为职工董事、职工监事），代表职工参与企业民主管理。

[第 15 条 · 公司职工董事监事的代表职责 · 查看 Lean 形式化](天津市企业职工民主管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公司职工董事监事的代表职责。有限责任公司股份公司中职工董事监事代表职工参与企业民主管理 -/
def employeeDirectorSupervisorRepresentation (limitedLiabilityCompany jointStockCompany employeeDirector employeeSupervisor workerRepresentation : Bool) : Bool :=
  (limitedLiabilityCompany || jointStockCompany) && (employeeDirector || employeeSupervisor) && workerRepresentation

theorem employeeDirectorSupervisorRepresentationBoundary :
    employeeDirectorSupervisorRepresentation true true true true true = true ∧ employeeDirectorSupervisorRepresentation true true true true false = false := by decide

example : employeeDirectorSupervisorRepresentation true true true true true = true := by decide
example : employeeDirectorSupervisorRepresentation true true true true false = false := by decide
```

</details>

> 第十六条　职工董事、职工监事通过职工大会、职工代表大会或者其他形式民主选举产生，应当经全体职工过半数或者全体职工代表过半数同意。工会主席、副主席可以作为职工董事、职工监事的候选人。
> 职工董事、职工监事的罢免案，由五分之一以上的职工或者五分之一以上的职工代表联名提出，经全体职工过半数或者全体职工代表过半数同意，方可罢免。
> 职工董事、职工监事出缺的，应当在三个月内按照程序补选。

[第 16 条 · 罢免案的联名提案和表决门槛 · 查看 Lean 形式化](天津市企业职工民主管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罢免案的联名提案和表决门槛。全体职工或全体职工代表各为一组，任一组联名达到五分之一即可提出罢免案，任一组过半数同意方可罢免。 -/
def passesRemovalThresholds
    (employees delegates employeeSigners delegateSigners employeeVotes delegateVotes : Nat) : Prop :=
  ((0 < employees ∧ employees ≤ 5 * employeeSigners) ∨
    (0 < delegates ∧ delegates ≤ 5 * delegateSigners)) ∧
  (employees < 2 * employeeVotes ∨ delegates < 2 * delegateVotes)

theorem exactHalfInsufficientWithoutDelegateMajority
    (employees delegates employeeSigners delegateSigners employeeVotes delegateVotes : Nat)
    (half : 2 * employeeVotes = employees) (noMajority : 2 * delegateVotes ≤ delegates) :
    ¬ passesRemovalThresholds employees delegates employeeSigners delegateSigners
      employeeVotes delegateVotes := by
  intro passed
  rcases passed.2 with employeeMajority | delegateMajority
  · omega
  · omega

example : passesRemovalThresholds 100 30 20 0 0 16 := by
  unfold passesRemovalThresholds
  decide

example : ¬ passesRemovalThresholds 100 30 20 0 50 15 := by
  unfold passesRemovalThresholds
  decide
```

</details>

### [天津市优化营商环境条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8)

索引公布日 2019-07-31，施行日 2019-09-01。

> 第二十五条　工业和信息化、财政等部门应当按照规定清理规范涉企保证金，及时向社会公布涉企保证金目录清单，并实行动态管理。
> 除国家另有规定的以外，任何单位不得收取目录清单之外的涉企保证金。涉企保证金已经取消的、逾期未返还或者超额收取的，应当及时清退返还。
> 本市推行以银行保函替代现金缴纳保证金。对于信用记录良好的企业，可以按照规定降低保证金比例或者分期收缴。

[第 25 条 · 目录外涉企保证金与国家例外 · 查看 Lean 形式化](天津市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录外涉企保证金与国家例外。目录外保证金原则上不得收取，国家另有规定的除外 -/
def depositCollectionProhibited (listed nationalException : Bool) : Bool :=
  !listed && !nationalException

theorem unlistedDepositProhibitedWithoutNationalException (nationalException : Bool) :
    depositCollectionProhibited false nationalException = !nationalException := by
  simp [depositCollectionProhibited]

example : depositCollectionProhibited false false = true := by decide
example : depositCollectionProhibited false true = false := by decide
```

</details>

> 第七十一条　在优化营商环境工作中推进改革、探索试验、敢于担当，但未能实现预期目标或者出现偏差失误，其工作未违反法律、法规中的禁止性、义务性规定，符合国家和本市确定的改革方向，决策程序符合规定，未谋取私利且未损害公共利益的，按照有关规定对其不作负面评价，免除相关责任。

[第 71 条 · 改革试验未达预期或偏差失误的责任处理 · 查看 Lean 形式化](天津市优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革试验未达预期或偏差失误的责任处理。方向、程序、禁止性及义务性规定、私利和公共利益条件均符合时，按规定不作负面评价并免除相关责任 -/
def reformProtectionApplies
    (missedTarget mistake legalCompliance reformDirection procedure privateGain publicHarm : Bool) :
    Bool :=
  (missedTarget || mistake) && legalCompliance && reformDirection && procedure &&
    !privateGain && !publicHarm

theorem privateGainPrecludesReformProtection
    (missedTarget mistake legalCompliance reformDirection procedure publicHarm : Bool) :
    reformProtectionApplies missedTarget mistake legalCompliance reformDirection procedure
      true publicHarm = false := by
  simp [reformProtectionApplies]

example : reformProtectionApplies false true true true true false false = true := by decide
example : reformProtectionApplies true false true true true false true = false := by decide
```

</details>

### [天津市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2)

索引公布日 2017-06-02，施行日 2017-10-01。

> 第二十三条　本市住房公积金的结算年度、住房公积金缴存比例以及缴存基数的调整年度为当年的7月1日至下一年的6月30日。

[第 23 条 · 公积金结算及调整年度 · 查看 Lean 形式化](天津市住房公积金管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公积金结算及调整年度。每年七月一日至次年六月三十日为一年度，以有效月日编码决定归属 -/
def housingFundAccountingYear (calendarYear monthDay : Nat) : Nat :=
  if 701 ≤ monthDay then calendarYear else calendarYear - 1

theorem housingFundYearCutoverBoundary : housingFundAccountingYear 2026 630 = 2025 ∧ housingFundAccountingYear 2026 701 = 2026 := by decide

example : housingFundAccountingYear 2027 101 = 2026 := by decide
example : housingFundAccountingYear 2027 101 ≠ 2027 := by decide
```

</details>

> 第二十九条　职工申请提取住房公积金账户内的存储余额的，应当按照规定提供相关证明文件。市住房公积金管理中心应当自受理申请之日起三日内作出是否准予提取的决定，并通知申请人。
> 住房公积金使用

[第 29 条 · 提取证明与受理后处理 · 查看 Lean 形式化](天津市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提取证明与受理后处理。职工按规定提供相关证明文件。市住房公积金管理中心须在受理之日起三日内作出是否准予提取的决定，并通知申请人。 -/
-- 仅核对申请人证明义务。未申请时本项义务未触发。
def withdrawalDocumentsCompliant (appliesForWithdrawal requiredProofProvided : Bool) : Bool :=
  !appliesForWithdrawal || requiredProofProvided

example : withdrawalDocumentsCompliant true true = true := rfl
example : withdrawalDocumentsCompliant true false = false := rfl
example : withdrawalDocumentsCompliant false false = true := rfl

def withdrawalHandlingCompliant (decisionDay : Option Nat) (applicantNotified : Bool) : Bool :=
  match decisionDay with
  | none => false
  | some elapsedDays => decide (elapsedDays ≤ 3) && applicantNotified

theorem timelyDecisionAloneInsufficient (elapsedDays : Nat) :
    withdrawalHandlingCompliant (some elapsedDays) false = false := by
  simp [withdrawalHandlingCompliant]

example : withdrawalHandlingCompliant (some 3) true = true := by decide
example : withdrawalHandlingCompliant (some 4) true = false := by decide
example : withdrawalHandlingCompliant none true = false := rfl
```

</details>

> 第四十一条　职工和市住房公积金管理中心有权督促单位按时履行下列义务：
> （一）办理住房公积金的缴存登记或者变更、注销登记；
> （二）办理住房公积金账户的设立、转移或者封存；
> （三）足额缴存住房公积金。
> 职工发现所在单位未履行前款义务的，可以向市住房公积金管理中心举报。

[第 41 条 · 职工举报单位未履行义务 · 查看 Lean 形式化](天津市住房公积金管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工举报单位未履行义务。职工发现所在单位没有按时履行登记、账户或足额缴存任一类义务时，可以向市住房公积金管理中心举报。 -/
def mayReportToFundCenter (discovered registrationMet accountMet paidInFull : Bool) : Bool :=
  discovered && !(registrationMet && accountMet && paidInFull)

theorem discoveredUnderpaymentReportable (registrationMet accountMet : Bool) :
    mayReportToFundCenter true registrationMet accountMet false = true := by
  simp [mayReportToFundCenter]

example : mayReportToFundCenter true true false true = true := rfl
example : mayReportToFundCenter true true true true = false := rfl
example : mayReportToFundCenter false false true true = false := rfl
```

</details>

### [天津市促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1)

索引公布日 2014-05-23。

> 第十三条　小型微型企业在创办期和创业辅导期从事鼓励类行业需要贷款担保的，政府出资的中小企业融资性担保机构应当按照规定优先提供担保。

[第 13 条 · 小型微型企业创业贷款担保 · 查看 Lean 形式化](天津市促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型微型企业创业贷款担保。对政府出资的中小企业融资性担保机构，建模小微企业在规定创业阶段从事鼓励类行业并需要贷款担保时的优先担保条件。 -/
def priorityGuarantee (smallOrMicro startup guidance encouraged needsGuarantee : Bool) : Bool :=
  smallOrMicro && (startup || guidance) && encouraged && needsGuarantee

theorem priorityDuringStartupOrGuidance (startup guidance : Bool) :
    priorityGuarantee true startup guidance true true = (startup || guidance) := by
  cases startup <;> cases guidance <;> rfl

example : priorityGuarantee true false true true true = true := by decide
example : priorityGuarantee true true false false true = false := by decide
```

</details>

> 第五十条　任何单位和个人不得利用职权或者职权影响强制或者变相强制中小企业订购报刊图书或者参加考核、评比、达标、研讨、培训等活动。但法律法规规章另有规定的除外。

[第 50 条 · 利用职权或职权影响强制中小企业订购或参加活动 · 查看 Lean 形式化](天津市促进中小企业发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用职权或职权影响强制中小企业订购或参加活动。将定向强制行为与法律法规规章另有规定的例外一并建模。 -/
def coercionProhibited (usesAuthority coerces ordering coveredActivity separateRule : Bool) : Bool :=
  usesAuthority && coerces && (ordering || coveredActivity) && !separateRule

theorem separateRuleOverridesGeneralProhibition (usesAuthority coerces ordering coveredActivity : Bool) :
    coercionProhibited usesAuthority coerces ordering coveredActivity true = false := by
  simp [coercionProhibited]

example : coercionProhibited true true false true false = true := by decide
example : coercionProhibited true true false true true = false := by decide
```

</details>

### [天津市促进商业发展若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704)

索引公布日 2013-07-23，施行日 2013-09-01。

> 第八条　市商务行政管理部门会同城乡规划行政管理部门，根据城市总体规划、土地利用总体规划和本市商业发展专项规划，组织编制全市商业布局规划，经市人民政府批准后实施。
> 各区县人民政府应当依据全市商业布局规划确定本区域的实施规划，并与控制性详细规划相互衔接。

[第 8 条 · 第一款全市商业布局规划 · 查看 Lean 形式化](天津市促进商业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款全市商业布局规划。规划组织编制以三项规划为依据，由市商务行政管理部门会同城乡规划行政管理部门组织编制，经市人民政府批准后实施 -/
def layoutImplementationConditions (jointPreparation cityPlan landPlan commercePlan cityApproval : Bool) : Bool :=
  jointPreparation && cityPlan && landPlan && commercePlan && cityApproval

theorem cityApprovalCompletesLayoutConditions (approved : Bool) :
    layoutImplementationConditions true true true true approved = approved := by
  cases approved <;> rfl

example : layoutImplementationConditions true true true true true = true := rfl
example : layoutImplementationConditions true true false true true = false := rfl
```

</details>

### [天津市促进大数据发展应用条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3)

索引公布日 2018-12-14，施行日 2019-01-01。

> 第十五条　政务数据以在政务部门之间共享为原则、不共享为例外。政务数据共享分为无条件共享、有条件共享和不予共享三种类型。

[第 15 条 · 政务共享原则和分类 · 查看 Lean 形式化](天津市促进大数据发展应用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务共享原则和分类。部门间共享为原则，区分无条件、有条件和不共享；有条件共享需要满足条件 -/
def governmentDataInteragencySharing (governmentData betweenGovernmentDepartments unconditionalSharing conditionalSharing satisfiesConditions nonShareable : Bool) : Bool :=
  governmentData && betweenGovernmentDepartments && (unconditionalSharing || (conditionalSharing && satisfiesConditions)) && !nonShareable

theorem governmentDataInteragencySharingBoundary :
    governmentDataInteragencySharing true true true true true false = true ∧ governmentDataInteragencySharing true true true true true true = false := by decide

example : governmentDataInteragencySharing true true true true true false = true := by decide
example : governmentDataInteragencySharing true true true true true true = false := by decide
```

</details>

> 第十八条　政务部门通过共享平台获取的政务数据，应当用于本部门履行职责需要，不得提供给第三方，也不得用于或者变相用于其他目的。

[第 18 条 · 共享数据的履职用途限制 · 查看 Lean 形式化](天津市促进大数据发展应用条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共享数据的履职用途限制。共享平台所得政务数据仅供本部门履职，不得提供第三方或用于其他目的 -/
def governmentDataPurposeLimitation (governmentDataViaPlatform forOwnAgencyDuty givenToThirdParty : Bool) : Bool :=
  governmentDataViaPlatform && (!forOwnAgencyDuty || givenToThirdParty)

theorem governmentDataPurposeLimitationBoundary :
    governmentDataPurposeLimitation true true true = true ∧ governmentDataPurposeLimitation true true false = false := by decide

example : governmentDataPurposeLimitation true true true = true := by decide
example : governmentDataPurposeLimitation true true false = false := by decide
```

</details>

### [天津市促进天开高教科创园发展条例](https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第十三条　本市支持企业、高等学校、科研院所以及实验室、创新中心、新型研究开发机构等各类创新主体在天开高教科创园开展创新活动，推动在基础研究和关键核心技术领域取得原创性、颠覆性创新成果。

[第 13 条 · 天开园创新扶持主体及范围 · 查看 Lean 形式化](天津市促进天开高教科创园发展条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天开园创新扶持主体及范围。支持所列企事业院校科研主体在园区开展创新活动 -/
def tiankaiInnovationSupportEligibility (tiankaiInnovationPark enterprise university researchEntity innovationActivity : Bool) : Bool :=
  tiankaiInnovationPark && (enterprise || university || researchEntity) && innovationActivity

theorem tiankaiInnovationSupportEligibilityBoundary :
    tiankaiInnovationSupportEligibility true true true true true = true ∧ tiankaiInnovationSupportEligibility true true true true false = false := by decide

example : tiankaiInnovationSupportEligibility true true true true true = true := by decide
example : tiankaiInnovationSupportEligibility true true true true false = false := by decide
```

</details>

> 第十八条　市人民政府及有关部门支持企业、高等学校、科研院所在天开高教科创园建设全国重点实验室、海河实验室和市级重点实验室等各类实验室，开展战略性、前瞻性、系统性基础研究和关键共性技术攻关，推动学科理论与前沿技术突破创新。
> 市人民政府支持天开高教科创园创新主体通过合作研发等方式积极参与国家实验室工作。
> 市科学技术部门推动天开实验室创新发展联盟建设，建立优势互补、要素互通、联合协作、共促发展的交流合作平台，赋能天开高教科创园发展，推动重大成果产出和落地转化。

[第 18 条 · 实验室联盟和科研支持 · 查看 Lean 形式化](天津市促进天开高教科创园发展条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实验室联盟和科研支持。市政府及有关部门支持园区实验室建设科研协作，市科技部门推动联盟平台 -/
def tiankaiResearchPlatformSupport (governmentOrScienceAuthority tiankaiInnovationPark laboratoryDevelopment collaborativeResearch laboratoryAlliance : Bool) : Bool :=
  governmentOrScienceAuthority && tiankaiInnovationPark && (laboratoryDevelopment || collaborativeResearch || laboratoryAlliance)

theorem tiankaiResearchPlatformSupportBoundary :
    tiankaiResearchPlatformSupport true true true true true = true ∧ tiankaiResearchPlatformSupport true false true true true = false := by decide

example : tiankaiResearchPlatformSupport true true true true true = true := by decide
example : tiankaiResearchPlatformSupport true false true true true = false := by decide
```

</details>

> 第二十六条　鼓励高等学校、科研院所将财政资金支持形成、超过三年无正当理由未实施的专利，依据国家规定在信息平台发布，支持向天开高教科创园等开放许可。
> 鼓励高等学校、科研院所将专利进行阶段性免费许可，探索先试用、后付费等方式，面向天开高教科创园企业转化，促进存量专利加快转化。

[第 26 条 · 第一款信息平台发布的鼓励范围 · 查看 Lean 形式化](天津市促进天开高教科创园发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款信息平台发布的鼓励范围。以月为单位，超过三十六个月无正当理由未实施的财政资金支持专利，且由高等学校或科研院所依国家规定发布，符合该项鼓励条件 -/
def patentPublicationEncouraged (researchOrHigherEd fiscallySupported
    unjustifiedNonuse followsNationalRules : Bool) (monthsWithoutImplementation : Nat) : Bool :=
  researchOrHigherEd && fiscallySupported && unjustifiedNonuse && followsNationalRules &&
    decide (36 < monthsWithoutImplementation)

theorem exactlyThreeYearsInsufficient (institution funding nonuse rules : Bool) :
    patentPublicationEncouraged institution funding nonuse rules 36 = false := by
  simp [patentPublicationEncouraged]

example : patentPublicationEncouraged true true true true 37 = true := by decide
example : patentPublicationEncouraged true true false true 37 = false := by decide
example : patentPublicationEncouraged true true true true 36 = false := by decide
```

</details>

### [天津市促进智能制造发展条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298)

索引公布日 2021-09-27，施行日 2021-11-01。

> 第六条　市工业和信息化部门应当组织编制本市智能制造发展规划，明确智能制造发展的总体目标、主要任务、工作重点和保障措施，报市人民政府批准后实施。
> 区人民政府可以组织编制本行政区域智能制造发展规划，并与本市智能制造发展规划相衔接。

[第 6 条 · 第一款市级智能制造发展规划 · 查看 Lean 形式化](天津市促进智能制造发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市级智能制造发展规划。规划应明确总体目标、主要任务、工作重点和保障措施，实施前须经市人民政府批准 -/
def implementationCheck (goals tasks priorities safeguards approved : Bool) : Bool :=
  goals && tasks && priorities && safeguards && approved

theorem approvalRequired (goals tasks priorities safeguards : Bool) :
    implementationCheck goals tasks priorities safeguards false = false := by
  simp [implementationCheck]

example : implementationCheck true true true true true = true := by decide
example : implementationCheck true true true false true = false := by decide
```

</details>

### [天津市促进海水淡化产业发展若干规定](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910)

索引公布日 2022-01-07，施行日 2022-03-01。

> 第十三条　本市推动海水淡化水生产企业为工业企业点对点供水。
> 市和相关区人民政府应当在沿海区域规划建设海水淡化工程，推动工业园区规模化应用海水淡化水。
> 鼓励沿海区域新建、改建、扩建高耗水建设项目优先使用海水淡化水。

[第 13 条 · 第三款沿海高耗水项目用水鼓励 · 查看 Lean 形式化](天津市促进海水淡化产业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款沿海高耗水项目用水鼓励。沿海区域新建、改建或者扩建的高耗水建设项目受到优先使用海水淡化水的鼓励。 -/
def priorityUseEncouraged (coastal waterIntensive newBuild reconstruction expansion : Prop) : Prop :=
  coastal ∧ waterIntensive ∧ (newBuild ∨ reconstruction ∨ expansion)

theorem coastalWaterIntensiveExpansionCovered {coastal waterIntensive newBuild reconstruction expansion : Prop}
    (atCoast : coastal) (highDemand : waterIntensive) (isExpansion : expansion) :
    priorityUseEncouraged coastal waterIntensive newBuild reconstruction expansion :=
  ⟨atCoast, highDemand, Or.inr (Or.inr isExpansion)⟩

example : priorityUseEncouraged True True False True False :=
  ⟨trivial, trivial, Or.inr (Or.inl trivial)⟩

example : ¬ priorityUseEncouraged True False True False False := by
  intro covered
  exact covered.2.1
```

</details>

### [天津市促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第二十五条　单位对在研究开发和科技成果转化项目中做出主要贡献的人员给予奖励的份额，应当不低于该项目奖励总额的百分之五十。

[第 25 条 · 主要贡献人员奖励份额下限 · 查看 Lean 形式化](天津市促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要贡献人员奖励份额下限。同一项目以同一非负最小单位计量奖励，主要贡献人员份额至少为项目奖励总额的一半。 -/
def mainContributorShareMeetsMinimum (mainContributorReward totalProjectReward : Nat) : Bool :=
  decide (totalProjectReward ≤ 2 * mainContributorReward)

theorem exactHalfMeetsMinimum (reward : Nat) :
    mainContributorShareMeetsMinimum reward (2 * reward) = true := by
  simp [mainContributorShareMeetsMinimum]

example : mainContributorShareMeetsMinimum 51 101 = true := by decide
example : mainContributorShareMeetsMinimum 50 101 = false := by decide
```

</details>

> 第二十八条　利用财政资金设立的研究开发机构、高等院校应当按照有关规定，在每年第一季度末向其主管部门提交本单位上年度科技成果转化情况报告，说明本单位依法取得的科技成果数量、实施转化情况以及相关收入分配情况，该主管部门审核后按照要求报送市财政部门和市科学技术行政部门。
> 企业主体

[第 28 条 · 上年度成果转化报告和转报 · 查看 Lean 形式化](天津市促进科技成果转化条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上年度成果转化报告和转报。财政资金设立的研发机构、高校于一季度末向主管部门提交上年度报告，报告说明依法取得成果的数量、实施转化及收入分配。主管部门审核后向市财政和科技行政部门转报。 -/
inductive ReportingInstitution where
  | researchInstitution | higherEducation | other

def annualReportRequired (institution : ReportingInstitution) (publiclyEstablished : Bool) : Bool :=
  match institution with
  | .researchInstitution | .higherEducation => publiclyEstablished
  | .other => false

def annualReportFiled (atFirstQuarterEnd toSupervisor previousYear count conversion income : Bool) :
    Bool :=
  atFirstQuarterEnd && toSupervisor && previousYear && count && conversion && income

def annualReportForwarded (reviewed toFinance toScience : Bool) : Bool :=
  reviewed && toFinance && toScience

theorem bothDepartmentsRequired (reviewed toFinance : Bool) :
    annualReportForwarded reviewed toFinance false = false := by
  simp [annualReportForwarded]

theorem missingIncomeDistributionIncomplete (deadline recipient year count conversion : Bool) :
    annualReportFiled deadline recipient year count conversion false = false := by
  simp [annualReportFiled]

example : annualReportRequired .higherEducation true = true := rfl
example : annualReportRequired .researchInstitution false = false := rfl
example : annualReportFiled true true true true true true = true := rfl
example : annualReportFiled true true true true true false = false := rfl
example : annualReportForwarded true true true = true := rfl
example : annualReportForwarded true true false = false := rfl
```

</details>

### [天津市促进精神文明建设条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291)

索引公布日 2018-11-21，施行日 2019-01-01。

> 第二十九条　加强军民共建精神文明，广泛开展拥军优属、拥政爱民活动，巩固发展军政军民团结。

[第 29 条 · 军民共建精神文明政策 · 查看 Lean 形式化](天津市促进精神文明建设条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军民共建精神文明政策。加强双方精神文明共建及军人优属等社会活动 -/
def civilMilitaryPublicCultureCooperation (civilMilitaryCooperation publicCivicDevelopment communitySupportProgram : Bool) : Bool :=
  civilMilitaryCooperation && publicCivicDevelopment && communitySupportProgram

theorem civilMilitaryPublicCultureCooperationBoundary :
    civilMilitaryPublicCultureCooperation true true true = true ∧ civilMilitaryPublicCultureCooperation true true false = false := by decide

example : civilMilitaryPublicCultureCooperation true true true = true := by decide
example : civilMilitaryPublicCultureCooperation true true false = false := by decide
```

</details>

> 第四十七条　获得国家或者市级精神文明表彰的人员，市、区人民政府应当将其纳入政府公共就业服务范围，对符合就业困难条件的优先纳入就业援助。
> 鼓励用人单位在招聘招录时，同等条件下优先聘用录用获得精神文明表彰的人员。申请在本市落户的予以加分奖励。

[第 47 条 · 精神文明表彰后的公共就业服务和优先援助 · 查看 Lean 形式化](天津市促进精神文明建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精神文明表彰后的公共就业服务和优先援助。国家级或市级表彰触发公共就业服务，优先就业援助另须符合就业困难条件。 -/
def publicEmploymentServiceRequired (nationalAward cityAward : Bool) : Prop :=
  nationalAward = true ∨ cityAward = true

def priorityEmploymentAidRequired (nationalAward cityAward employmentHardship : Bool) : Prop :=
  publicEmploymentServiceRequired nationalAward cityAward ∧ employmentHardship = true

theorem priority_aid_requires_service_and_hardship (nationalAward cityAward employmentHardship : Bool)
    (priority : priorityEmploymentAidRequired nationalAward cityAward employmentHardship) :
    (nationalAward = true ∨ cityAward = true) ∧ employmentHardship = true := by
  exact ⟨priority.1, priority.2⟩

example : priorityEmploymentAidRequired false true true := by
  unfold priorityEmploymentAidRequired publicEmploymentServiceRequired
  decide

example : ¬ priorityEmploymentAidRequired true false false := by
  unfold priorityEmploymentAidRequired publicEmploymentServiceRequired
  decide
```

</details>

### [天津市全民健身条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第二十七条　市和区人民政府应当将本行政区域内公共体育场地设施的建设纳入本级国民经济和社会发展规划、国土空间规划，未经法定程序不得变更。
> 市和区人民政府及规划资源部门应当按照国家有关规定将公共体育场地设施建设预留地纳入国土空间规划。任何单位或者个人不得侵占公共体育场地设施建设预留地或者改变其用途。因特殊情况需要调整公共体育场地设施建设预留地的，应当依法调整国土空间规划，以不少于原有面积的标准重新确定。

[第 27 条 · 公共体育场地设施建设预留地的特殊调整 · 查看 Lean 形式化](天津市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共体育场地设施建设预留地的特殊调整。特殊情况需要调整时，应依法调整国土空间规划，重新确定的面积不得少于原有面积。 -/
def reservedLandAdjustmentComplies (specialNeed planningUpdatedLawfully : Bool)
    (originalArea replacementArea : Nat) : Prop :=
  specialNeed = true ∧ planningUpdatedLawfully = true ∧ originalArea ≤ replacementArea

theorem smallerAreaFailsAdjustment (originalArea replacementArea : Nat)
    (h : replacementArea < originalArea) :
    ¬ reservedLandAdjustmentComplies true true originalArea replacementArea := by
  intro complies
  exact (Nat.not_le_of_gt h) complies.2.2

example : reservedLandAdjustmentComplies true true 100 100 := by
  unfold reservedLandAdjustmentComplies
  decide
example : ¬ reservedLandAdjustmentComplies true true 100 99 := by
  unfold reservedLandAdjustmentComplies
  decide
example : ¬ reservedLandAdjustmentComplies true false 100 101 := by
  unfold reservedLandAdjustmentComplies
  decide
```

</details>

> 第三十条　公共体育场地设施应当根据其功能、特点，按照国家和本市有关规定向公众免费或者低收费开放。公共体育场地设施管理单位应当公开向社会开放的办法，因维修等原因暂停开放的，应当提前七日向公众公示。
> 向社会开放的公共体育场地设施管理单位应当对未成年人、老年人、残疾人等实行优惠。
> 鼓励公共体育场地设施免费向学校开放使用，为学校举办体育运动会提供服务保障。

[第 30 条 · 因维修等原因暂停开放的公示期限 · 查看 Lean 形式化](天津市全民健身条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因维修等原因暂停开放的公示期限。公共体育场地设施因维修等原因暂停开放，管理单位应至少提前七日向公众公示。 -/
def suspensionNoticeComplies (suspendsForMaintenanceOrSimilar publiclyAnnounced : Bool)
    (daysBefore : Nat) : Prop :=
  suspendsForMaintenanceOrSimilar = true → publiclyAnnounced = true ∧ 7 ≤ daysBefore

theorem sixDaysNoticeFallsShort (publiclyAnnounced : Bool) :
    ¬ suspensionNoticeComplies true publiclyAnnounced 6 := by
  intro complies
  exact (by decide : ¬ 7 ≤ 6) (complies rfl).2

example : suspensionNoticeComplies true true 7 := by
  unfold suspensionNoticeComplies
  decide
example : ¬ suspensionNoticeComplies true false 8 := by
  unfold suspensionNoticeComplies
  decide
```

</details>

### [天津市公共交通治安管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a)

索引公布日 2004-11-12。

> 第一条　为加强本市公共交通的治安管理，维护公共交通治安秩序，保障乘客、公共交通经营者和从业人员的人身、财产安全以及其他合法权益，根据有关法律、法规，结合本市实际情况，制定本条例。

[第 1 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：乘客、公共交通经营者、从业人员。 -/
def article1Rule : String → Bool
  | "乘客" => true
  | "公共交通经营者" => true
  | "从业人员" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "从业人员" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第四条　市和区、县人民政府对在公共交通治安管理工作中做出显著成绩的单位和个人，应当给予表彰或者奖励。

[第 4 条 · 政府表彰或奖励 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府表彰或奖励。同时满足以下条件，按参数顺序：公交治安管理、成绩显著。 -/
def article4Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article4Boundary : article4Rule false true = false := by decide
example : article4Rule true true = true := by decide
example : article4Rule false true ≠ true := by decide
```

</details>

> 第七条　公共交通的经营单位负责人为治安责任人；属于个人经营的，车站的经营者或者车辆的所有人为治安责任人。治安责任人负责治安目标管理责任制的实施。

[第 7 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：经营单位负责人、个体车站经营者、个体经营车辆所有人。 -/
def article7Rule : String → Bool
  | "经营单位负责人" => true
  | "个体车站经营者" => true
  | "个体经营车辆所有人" => true
  | _ => false
theorem article7Boundary : article7Rule "其他未列事项" = false := by decide
example : article7Rule "个体经营车辆所有人" = true := by decide
example : article7Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第九条　客运出租汽车应当安装符合标准的报警、隔离等技术安全防范装置。
> 技术安全防范装置应当完好有效。

[第 9 条 · 客运出租汽车的安全合规职责 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运出租汽车的安全合规职责。客运出租汽车按规定设置合规安全设备并保证状态有效 -/
def taxiSecurityComplianceDuty (passengerTaxi meetsStatutoryEquipmentStandard safetyEquipmentEffective : Bool) : Bool :=
  passengerTaxi && meetsStatutoryEquipmentStandard && safetyEquipmentEffective

theorem taxiSecurityComplianceDutyBoundary :
    taxiSecurityComplianceDuty true true true = true ∧ taxiSecurityComplianceDuty true true false = false := by decide

example : taxiSecurityComplianceDuty true true true = true := by decide
example : taxiSecurityComplianceDuty true true false = false := by decide
```

</details>

> 第十一条　公交治安管理部门根据需要在车站设置治安民警办公场所，车站的经营者应当提供便利条件。

[第 11 条 · 车站经营者提供便利 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车站经营者提供便利。同时满足以下条件，按参数顺序：车站、管理部门设办公场所。 -/
def article11Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article11Boundary : article11Rule false true = false := by decide
example : article11Rule true true = true := by decide
example : article11Rule false true ≠ true := by decide
```

</details>

> 第十四条　公共交通从业人员应当遵守下列规定：
> （一）服从治安管理，维护车站、车厢的治安秩序，保护乘客的人身、财产安全；
> （二）运营时携带治安备案标志；
> （三）发现违法犯罪行为，予以制止，并及时报告公安机关；
> （四）发现携带违禁品、危险品、易燃易爆物品进站、上车的，予以阻止，并报告公安机关；
> （五）定员座位六人以下的客运出租汽车出市区运营时，到就近的出租汽车站或者治安检查站进行登记；
> （六）发现乘客遗忘在车上的财物，主动送交失主或者交由公安机关处理，不得隐匿、侵占。

[第 14 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：失主、公安机关。 -/
def article14Rule : String → Bool
  | "失主" => true
  | "公安机关" => true
  | _ => false
theorem article14Boundary : article14Rule "其他未列事项" = false := by decide
example : article14Rule "公安机关" = true := by decide
example : article14Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二十一条　违反本条例第十四条第（二）项规定的，由公交治安管理部门给予警告、责令改正。
> 违反本条例第十四条第（五）项规定的，由公交治安管理部门给予警告。

[第 21 条 · 公交治安管理部门警告并责令改正 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交治安管理部门警告并责令改正。同时满足以下条件，按参数顺序：运营中、未携带备案标志。 -/
def article21Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article21Boundary : article21Rule false true = false := by decide
example : article21Rule true true = true := by decide
example : article21Rule false true ≠ true := by decide
```

</details>

> 第二十五条　本条例自1998年1月1日起施行。
> - 1930 -
> - 1929 -

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](天津市公共交通治安管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。施行日为 19980101，定理核对其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article25Rule (date : Nat) : Bool := decide (19980101 ≤ date)
theorem article25Boundary : article25Rule 19971231 = false := by decide
example : article25Rule 19980101 = true := by decide
example : article25Rule 19971231 ≠ true := by decide
```

</details>

### [天津市公共文化服务保障与促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc)

索引公布日 2018-09-29，施行日 2018-11-01。

> 第五十二条　本市鼓励通过捐赠等方式设立公共文化服务基金，专门用于公共文化服务。自然人、法人和非法人组织按照国家和本市有关规定捐赠财产用于公共文化服务的，依法享受税收优惠。
> 捐赠人对于捐赠的公共文化设施可以留名纪念。捐赠人单独捐赠或者主要由捐赠人出资建设的公共文化设施，可以由捐赠人提出名称建议，文化等主管部门按照本市有关规定办理。

[第 52 条 · 第二款名称建议 · 查看 Lean 形式化](天津市公共文化服务保障与促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款名称建议。捐赠人可以就其单独捐赠或主要由其出资建设的公共文化设施提出名称建议 -/
def article52MayProposeName (publicCulturalFacility soleDonation mainConstructionFunder : Bool) : Prop :=
  publicCulturalFacility = true ∧ (soleDonation = true ∨ mainConstructionFunder = true)

theorem namingProposalAllowedByEitherFundingRoute :
    article52MayProposeName true true false ∧ article52MayProposeName true false true :=
  ⟨⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩⟩

example : article52MayProposeName true true false := by
  unfold article52MayProposeName
  decide

example : ¬ article52MayProposeName true false false := by
  unfold article52MayProposeName
  decide

example : ¬ article52MayProposeName false true true := by
  unfold article52MayProposeName
  decide
```

</details>

### [天津市公共消防设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6)

索引公布日 2024-09-27，施行日 2024-11-09。

> 第一条　为了加强公共消防设施管理，提高城乡抗御火灾和其他灾害事故的能力，保护人身、财产安全，维护公共安全，服务韧性安全城市建设，保障经济社会高质量发展，根据《中华人民共和国消防法》和《天津市消防条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：保护人身财产安全、维护公共安全、服务韧性安全城市建设。 -/
def article1Rule : String → Bool
  | "保护人身财产安全" => true
  | "维护公共安全" => true
  | "服务韧性安全城市建设" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "服务韧性安全城市建设" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二条　本市行政区域内下列公共消防设施的规划、建设、使用和维护适用本条例：
> （一）消防站、消防指挥中心；
> （二）消防通信指挥系统、火警信号传输线路、消防指挥调度通信线路等消防通信设施；
> （三）市政消火栓、消防水池、消防取水平台（码头）、消防供水管网等消防供水设施；
> （四）消防车通道；
> （五）其他公共消防设施。

[第 2 条 · 规划建设使用维护适用本条例 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划建设使用维护适用本条例。同时满足以下条件，按参数顺序：本市行政区域、公共消防设施、规划建设使用或维护。 -/
def article2Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article2Boundary : article2Rule false true true = false := by decide
example : article2Rule true true true = true := by decide
example : article2Rule false true true ≠ true := by decide
```

</details>

> 第七条　乡镇人民政府、街道办事处应当将保护公共消防设施纳入消防安全网格化管理内容，对本辖区内公共消防设施实施定期排查和日常巡查，及时发现埋压、圈占、遮挡消火栓或者占用、堵塞、封闭消防车通道等消防安全隐患，对检查发现或者群众举报、投诉的消防安全隐患进行核查处理。

[第 7 条 · 启动安全隐患核查处理 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 启动安全隐患核查处理。任一情形触发以下条件，按参数顺序：检查发现、群众举报、群众投诉。 -/
def article7Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 || condition2 || condition3
theorem article7Boundary : article7Rule false false false = false := by decide
example : article7Rule true false false = true := by decide
example : article7Rule false false false ≠ true := by decide
```

</details>

> 第八条　本市加强智慧消防建设，鼓励将物联网、云计算、大数据以及人工智能等现代信息技术运用于公共消防设施的建设和管理，支持智能消防装备的研发和使用，提升火灾预防、火灾扑救和应急救援数字化管理水平。

[第 8 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：物联网、云计算、大数据、人工智能。 -/
def article8Rule : String → Bool
  | "物联网" => true
  | "云计算" => true
  | "大数据" => true
  | "人工智能" => true
  | _ => false
theorem article8Boundary : article8Rule "其他未列事项" = false := by decide
example : article8Rule "人工智能" = true := by decide
example : article8Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第十条　本市建立健全区域公共消防设施协同工作机制，协同推进京津冀城乡公共消防设施信息互通、资源共享，加强一体化消防救援，推动京津冀消防工作协同发展。

[第 10 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：信息互通、资源共享、一体化消防救援。 -/
def article10Rule : String → Bool
  | "信息互通" => true
  | "资源共享" => true
  | "一体化消防救援" => true
  | _ => false
theorem article10Boundary : article10Rule "其他未列事项" = false := by decide
example : article10Rule "一体化消防救援" = true := by decide
example : article10Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第三十条　公安、城市管理、交通运输等部门应当将公路和城市道路等限高限宽设施的位置权属信息与消防救援机构数据交换和共享，对违规设置的限高限宽设施依法处置。
> 区交通运输主管部门或者乡镇人民政府应当将其批准的乡道、村道上的限高限宽设施信息通报当地消防救援机构。
> 公路和城乡道路限高限宽等设施的设置单位或者道路管理单位应当制定并落实保障灾害发生后消防车能够顺畅通过的应急措施。

[第 30 条 · 向当地消防救援机构通报设施信息 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向当地消防救援机构通报设施信息。同时满足以下条件，按参数顺序：乡道或村道、区交通主管部门或乡镇政府批准。 -/
def article30Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article30Boundary : article30Rule false true = false := by decide
example : article30Rule true true = true := by decide
example : article30Rule false true ≠ true := by decide
```

</details>

> 第三十一条　工业园区、物流园区、大型商业综合体以及重大建设项目等，应当配套规划建设相关的公共消防设施。
> 建设工程的建设单位应当按照相关规定保障消防站、消防供水、消防车通道等公共消防设施的配套建设。

[第 31 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：工业园区、物流园区、大型商业综合体、重大建设项目。 -/
def article31Rule : String → Bool
  | "工业园区" => true
  | "物流园区" => true
  | "大型商业综合体" => true
  | "重大建设项目" => true
  | _ => false
theorem article31Boundary : article31Rule "其他未列事项" = false := by decide
example : article31Rule "重大建设项目" = true := by decide
example : article31Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第三十三条　隧道、设有危险化学品运输车辆和大型客货运输车辆专用停车区的高速公路服务区，应当配置与灭火救援相适应的消防装备和消防器材。

[第 33 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：隧道、设条文所指专用停车区的高速服务区。 -/
def article33Rule : String → Bool
  | "隧道" => true
  | "设条文所指专用停车区的高速服务区" => true
  | _ => false
theorem article33Boundary : article33Rule "其他未列事项" = false := by decide
example : article33Rule "设条文所指专用停车区的高速服务区" = true := by decide
example : article33Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第三十七条　各级人民政府及其有关部门和消防救援机构未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对负有责任的领导人员和直接责任人员，依法给予处分。

[第 37 条 · 依法处分责任人员 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法处分责任人员。同时满足以下条件，按参数顺序：未履行职责、情节严重、当事人负有责任。 -/
def article37Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article37Boundary : article37Rule false true true = false := by decide
example : article37Rule true true true = true := by decide
example : article37Rule false true true ≠ true := by decide
```

</details>

> 第三十八条　违反本条例规定，未能保持公共消防设施完好有效的，由相关部门按照各自职责依法处理。

[第 38 条 · 相关部门按职责依法处理 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门按职责依法处理。同时满足以下条件，按参数顺序：公共消防设施、未保持完好有效。 -/
def article38Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article38Boundary : article38Rule false true = false := by decide
example : article38Rule true true = true := by decide
example : article38Rule false true ≠ true := by decide
```

</details>

> 第四十一条　违反本条例受到行政处罚的，由有关行政管理部门按照规定将处罚信息推送至信用信息共享平台，依法实施失信惩戒。

[第 41 条 · 按规定向信用信息共享平台推送处罚信息 · 查看 Lean 形式化](天津市公共消防设施管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按规定向信用信息共享平台推送处罚信息。同时满足以下条件，按参数顺序：违反本条例、受到行政处罚。 -/
def article41Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article41Boundary : article41Rule false true = false := by decide
example : article41Rule true true = true := by decide
example : article41Rule false true ≠ true := by decide
```

</details>

### [天津市公安机关警务辅助人员管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34)

索引公布日 2019-09-27，施行日 2019-11-01。

> 第一条　为了规范公安机关警务辅助人员管理，保障警务辅助人员合法权益，发挥警务辅助人员协助公安机关维护社会治安、打击违法犯罪、开展行政管理和服务人民群众等方面的作用，根据有关法律、行政法规，结合本市实际情况，制定本条例。

[第 1 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：规范辅警管理、保障辅警权益。 -/
def article1Rule : String → Bool
  | "规范辅警管理" => true
  | "保障辅警权益" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "保障辅警权益" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二条　本市公安机关警务辅助人员的招聘、管理、监督和保障适用本条例。

[第 2 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：招聘、管理、监督、保障。 -/
def article2Rule : String → Bool
  | "招聘" => true
  | "管理" => true
  | "监督" => true
  | "保障" => true
  | _ => false
theorem article2Boundary : article2Rule "其他未列事项" = false := by decide
example : article2Rule "保障" = true := by decide
example : article2Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第三条　本条例所称的警务辅助人员，是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
> 警务辅助人员的职责按照国家有关规定执行。

[第 3 条 · 纳入辅警定义 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入辅警定义。同时满足以下条件，按参数顺序：面向社会招聘、提供辅助支持、非人民警察。 -/
def article3Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article3Boundary : article3Rule false true true = false := by decide
example : article3Rule true true true = true := by decide
example : article3Rule false true true ≠ true := by decide
```

</details>

> 第九条　获得国家或者本市见义勇为、精神文明、志愿服务等表彰的人员以及退役军人报考警务辅助人员的，在同等条件下优先聘用。

[第 9 条 · 优先聘用 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先聘用。同时满足以下条件，按参数顺序：条件同等、报考人员获规定表彰或为退役军人。 -/
def article9Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article9Boundary : article9Rule false true = false := by decide
example : article9Rule true true = true := by decide
example : article9Rule false true ≠ true := by decide
```

</details>

> 第十一条　警务辅助人员招聘按照报名、考试、体检、考察、公示等程序实施。
> 公安机关应当与拟聘用警务辅助人员签订劳动合同。

[第 11 条 · 与拟聘辅警签订劳动合同 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与拟聘辅警签订劳动合同。同时满足以下条件，按参数顺序：公安机关、已确定拟聘辅警。 -/
def article11Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article11Boundary : article11Rule false true = false := by decide
example : article11Rule true true = true := by decide
example : article11Rule false true ≠ true := by decide
```

</details>

> 第十二条　公安机关对警务辅助人员实行分类分级管理，遵循谁使用、谁管理、谁负责的原则。
> 警务辅助人员分为文职辅警和勤务辅警。
> 警务辅助人员分级管理按照国家有关规定执行。

[第 12 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：文职辅警、勤务辅警。 -/
def article12Rule : String → Bool
  | "文职辅警" => true
  | "勤务辅警" => true
  | _ => false
theorem article12Boundary : article12Rule "其他未列事项" = false := by decide
example : article12Rule "勤务辅警" = true := by decide
example : article12Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第十五条　警务辅助人员履行职责期间，应当持工作证件，着制式服装，佩戴标识。

[第 15 条 · 满足履职期间证件服装标识要求 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满足履职期间证件服装标识要求。同时满足以下条件，按参数顺序：持有工作证件、着制式服装、佩戴标识。 -/
def article15Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article15Boundary : article15Rule false true true = false := by decide
example : article15Rule true true true = true := by decide
example : article15Rule false true true ≠ true := by decide
```

</details>

> 第十六条　根据工作需要，警务辅助人员可以配备必要的执勤及安全防护装备，但不得配备或者使用武器、警械。

[第 16 条 · 警务辅助人员配备使用的禁止类别 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警务辅助人员配备使用的禁止类别。辅助人员按工作需要配备防护用品，但不得配备或使用法定禁止装备 -/
def policeAssistantStatutoryProhibition (policeAuxiliary equips uses statutorilyProhibitedEquipment : Bool) : Bool :=
  policeAuxiliary && (equips || uses) && statutorilyProhibitedEquipment

theorem policeAssistantStatutoryProhibitionBoundary :
    policeAssistantStatutoryProhibition true true true true = true ∧ policeAssistantStatutoryProhibition true true true false = false := by decide

example : policeAssistantStatutoryProhibition true true true true = true := by decide
example : policeAssistantStatutoryProhibition true true true false = false := by decide
```

</details>

> 第十八条　警务辅助人员履行职责应当接受社会监督。
> 单位和个人可以向公安机关举报和投诉警务辅助人员履行职责中涉嫌违法违纪的行为，受理举报和投诉的机关应当及时查处，并按照有关规定将查处结果告知举报人、投诉人。

[第 18 条 · 受理机关及时查处并依法告知结果 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理机关及时查处并依法告知结果。同时满足以下条件，按参数顺序：履职涉嫌违法违纪、机关受理举报投诉。 -/
def article18Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article18Boundary : article18Rule false true = false := by decide
example : article18Rule true true = true := by decide
example : article18Rule false true ≠ true := by decide
```

</details>

> 第十九条　警务辅助人员在协助开展警务活动过程中，遇有可能影响其公正执行警务辅助活动的情形应当回避。当事人或者其法定代理人有权提出回避申请。
> 警务辅助人员的回避，由使用警务辅助人员的公安机关决定。

[第 19 条 · 应当回避 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当回避。同时满足以下条件，按参数顺序：协助警务活动中、可能影响公正执行。 -/
def article19Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article19Boundary : article19Rule false true = false := by decide
example : article19Rule true true = true := by decide
example : article19Rule false true ≠ true := by decide
```

</details>

> 第二十条　警务辅助人员享有下列权利：
> （一）获得履行职责应当具有的工作条件；
> （二）获得工作报酬、享受福利和保险待遇；
> （三）参加培训；
> （四）对公安机关工作提出意见和建议；
> （五）提出申诉和控告；
> （六）依法解除劳动合同；
> （七）法律、法规规定和劳动合同约定的其他权利。

[第 20 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：工作条件、报酬福利保险、参加培训、提意见建议、申诉控告、依法解除劳动合同。 -/
def article20Rule : String → Bool
  | "工作条件" => true
  | "报酬福利保险" => true
  | "参加培训" => true
  | "提意见建议" => true
  | "申诉控告" => true
  | "依法解除劳动合同" => true
  | _ => false
theorem article20Boundary : article20Rule "其他未列事项" = false := by decide
example : article20Rule "依法解除劳动合同" = true := by decide
example : article20Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二十二条　本市建立符合警务辅助人员特点的薪酬制度，按照分类分级管理要求，按照上一年度全市职工平均工资水平，合理确定警务辅助人员薪酬标准，并根据经济社会发展情况、财政状况等因素实施动态调整。

[第 22 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：经济社会发展情况、财政状况。 -/
def article22Rule : String → Bool
  | "经济社会发展情况" => true
  | "财政状况" => true
  | _ => false
theorem article22Boundary : article22Rule "其他未列事项" = false := by decide
example : article22Rule "财政状况" = true := by decide
example : article22Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二十四条　警务辅助人员因工受伤、致残、死亡的，依照有关规定享受工伤等社会保险待遇；符合烈士评定条件的，依法评定为烈士，其遗属依照烈士褒扬的有关规定享受相关待遇。

[第 24 条 · 享受规定的工伤等社会保险待遇 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 享受规定的工伤等社会保险待遇。同时满足以下条件，按参数顺序：因工、受伤致残或死亡。 -/
def article24Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article24Boundary : article24Rule false true = false := by decide
example : article24Rule true true = true := by decide
example : article24Rule false true ≠ true := by decide
```

</details>

> 第二十五条　警务辅助人员在本职岗位有突出贡献的，按照国家有关规定给予表彰。
> 公安机关面向优秀警务辅助人员招录人民警察的，按照国家有关规定执行。

[第 25 条 · 依国家规定给予表彰 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依国家规定给予表彰。同时满足以下条件，按参数顺序：警务辅助人员、本职岗位贡献突出。 -/
def article25Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article25Boundary : article25Rule false true = false := by decide
example : article25Rule true true = true := by decide
example : article25Rule false true ≠ true := by decide
```

</details>

> 第二十七条　警务辅助人员履行职责的后果，由使用警务辅助人员的公安机关承担；对公民、法人和其他组织合法权益造成损害的，由使用警务辅助人员的公安机关依法承担赔偿责任。

[第 27 条 · 使用机关依法承担赔偿责任 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用机关依法承担赔偿责任。同时满足以下条件，按参数顺序：辅警履职、损害合法权益。 -/
def article27Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article27Boundary : article27Rule false true = false := by decide
example : article27Rule true true = true := by decide
example : article27Rule false true ≠ true := by decide
```

</details>

> 第二十九条　本条例自2019年11月1日起施行。
> - 7 -

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](天津市公安机关警务辅助人员管理条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。施行日为 20191101，定理核对其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article29Rule (date : Nat) : Bool := decide (20191101 ≤ date)
theorem article29Boundary : article29Rule 20191031 = false := by decide
example : article29Rule 20191101 = true := by decide
example : article29Rule 20191031 ≠ true := by decide
```

</details>

### [天津市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1)

索引公布日 2005-12-08。

> 第十条　在本市行政区域内养犬，应当经公安机关登记，领取养犬登记证。
> 单位和个人养犬到其所在地的公安派出所办理养犬登记；其中部队、公安、科研、医疗卫生、动物表演、重要仓储单位养犬，以及境外来津人员养犬的，到市公安机关办理养犬登记。

[第 10 条 · 第二款 · 查看 Lean 形式化](天津市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。所列六类单位和境外来津人员到市公安机关登记，其他养犬单位和个人到所在地公安派出所登记 -/
inductive KeeperRegistrationClass where
  | military | publicSecurity | research | healthInstitution
  | animalPerformance | importantStorage | overseasArrival | ordinary

inductive DogRegistrationOffice where
  | localPoliceStation | municipalPublicSecurity
  deriving DecidableEq

def usesMunicipalRegistration : KeeperRegistrationClass → Bool
  | .ordinary => false
  | _ => true

def dogRegistrationOffice (keepsInTianjin : Bool) (keeper : KeeperRegistrationClass) :
    Option DogRegistrationOffice :=
  if keepsInTianjin then
    some (if usesMunicipalRegistration keeper then .municipalPublicSecurity else .localPoliceStation)
  else none

theorem registrationOfficeForLocalKeeping (keeper : KeeperRegistrationClass)
    (keepsInTianjin : Bool) (h : keepsInTianjin = true) :
    dogRegistrationOffice keepsInTianjin keeper = some .municipalPublicSecurity ↔
      keeper ≠ .ordinary := by
  cases keeper <;> simp [dogRegistrationOffice, h, usesMunicipalRegistration, reduceCtorEq]

example : dogRegistrationOffice true .overseasArrival = some .municipalPublicSecurity := by decide
example : dogRegistrationOffice true .ordinary ≠ some .municipalPublicSecurity := by decide
example : dogRegistrationOffice false .research = none := by decide
```

</details>

> 第十五条　部队、公安、科研、医疗卫生单位因工作特殊需要养犬的，免收养犬管理服务费。
> 盲人养导盲犬和肢体重残人养扶助犬的，凭《中华人民共和国残疾人证》免收养犬管理服务费。独居的生活困难的鳏寡老人养犬的，减半收取第一年度的管理服务费。

[第 15 条 · 第二款末句 · 查看 Lean 形式化](天津市养犬管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款末句。独居、生活困难的鳏寡老人养犬，首年度适用管理服务费减半规则 -/
def eligibleForFirstYearHalfFee (livesAlone hardship widowedElder : Bool) (year : Nat) : Bool :=
  livesAlone && hardship && widowedElder && (year == 1)

theorem halfFeeOnlyForEligibleFirstYear (livesAlone hardship widowedElder : Bool)
    (year : Nat) (h : eligibleForFirstYearHalfFee livesAlone hardship widowedElder year = true) :
    livesAlone = true ∧ hardship = true ∧ widowedElder = true ∧ year = 1 := by
  simpa [eligibleForFirstYearHalfFee, Bool.and_eq_true, and_assoc] using h

example : eligibleForFirstYearHalfFee true true true 1 = true := by decide
example : eligibleForFirstYearHalfFee true true true 2 = false := by decide
example : eligibleForFirstYearHalfFee false true true 1 = false := by decide
```

</details>

> 第十六条　养犬缴纳的费用集中上缴国库，纳入财政预算管理。养犬管理工作以及服务需要支出的费用，由政府财政预算列支。

[第 16 条 · 养犬费用上缴及支出预算 · 查看 Lean 形式化](天津市养犬管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬费用上缴及支出预算。缴费集中上缴国库并纳财政预算，管理支出由财政预算列支 -/
def dogFeesFiscalBudget (dogManagementFee paidToTreasury includedInFiscalBudget dogServiceExpense fundedFromFiscalBudget : Bool) : Bool :=
  (dogManagementFee && paidToTreasury && includedInFiscalBudget) || (dogServiceExpense && fundedFromFiscalBudget)

theorem dogFeesFiscalBudgetBoundary :
    dogFeesFiscalBudget true true true true true = true ∧ dogFeesFiscalBudget true true false true false = false := by decide

example : dogFeesFiscalBudget true true true true true = true := by decide
example : dogFeesFiscalBudget true true false true false = false := by decide
```

</details>

> 第十九条　养犬人必须遵守下列规定：
> （一）携犬出户时携带养犬登记证，由成年人用束犬链牵领，并应当避让他人，特别是避让老年人、残疾人、孕妇和儿童；因检疫、诊疗等特殊情况携犬出户时，将犬装在犬笼内，不得牵领。
> （二）携犬乘坐电梯的，应当避开乘坐电梯的高峰时间，并为犬戴嘴套或者将犬装入犬笼、犬袋。居民委员会、村民委员会、业主委员会可以根据实际情况确定禁止携犬进入电梯的时间。
> （三）不得携犬乘坐除客运出租车以外的公共交通工具，携犬乘坐客运出租车时须征得驾驶人同意。
> （四）不得携犬进入市场、商店、商业街区、饭店、公园、公共绿地、学校、医院、展览馆、影剧院、体育场馆、社区公共健身场所、游乐场、候车室和其他人员聚集的公共场所。
> （五）在重点管理区携犬出户时，携犬人及时清除犬排泄的粪便。
> （六）对烈性犬、大型犬实行拴养或者圈养。
> （七）不得虐待、遗弃所养犬。
> （八）不得妨碍、侵害他人的合法权益，不得干扰、影响相邻居民的正常生活。

[第 19 条 · 第二项 · 查看 Lean 形式化](天津市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。携犬乘坐电梯应避开高峰和有关委员会确定的禁入时段，并使用嘴套、犬笼或犬袋 -/
def compliesWithDogElevatorRule (peakTime restrictedTime muzzle cage bag : Bool) : Bool :=
  !peakTime && !restrictedTime && (muzzle || cage || bag)

theorem elevatorTimeRestrictionAppliesWithEquipment (peakTime restrictedTime muzzle cage bag : Bool)
    (h : peakTime = true ∨ restrictedTime = true) :
    compliesWithDogElevatorRule peakTime restrictedTime muzzle cage bag = false := by
  rcases h with hp | hr
  · simp [compliesWithDogElevatorRule, hp]
  · simp [compliesWithDogElevatorRule, hr]

example : compliesWithDogElevatorRule false false false false true = true := by decide
example : compliesWithDogElevatorRule false true true false false = false := by decide
example : compliesWithDogElevatorRule false false false false false = false := by decide
```

</details>

> 第二十二条　所养犬伤害他人的，养犬人应当立即将被伤害人送至医疗卫生机构诊治并先行垫付医疗费，将伤人犬及时送交公安机关设立的犬类留检所，由畜牧部门进行检疫，医疗和检疫所需费用由相关责任人承担。

[第 22 条 · 犬伤先行垫付及责任费用 · 查看 Lean 形式化](天津市养犬管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬伤先行垫付及责任费用。养犬人应送受害人诊治并先垫付，医疗检疫费用由责任人负担 -/
def dogInjuryInitialMedicalCost (dogInjuredAnother keeperInitialMedicalAdvance responsibleParty listedMedicalOrQuarantineExpense : Bool) : Bool :=
  dogInjuredAnother && (keeperInitialMedicalAdvance || (responsibleParty && listedMedicalOrQuarantineExpense))

theorem dogInjuryInitialMedicalCostBoundary :
    dogInjuryInitialMedicalCost true true true true = true ∧ dogInjuryInitialMedicalCost false true true true = false := by decide

example : dogInjuryInitialMedicalCost true true true true = true := by decide
example : dogInjuryInitialMedicalCost false true true true = false := by decide
```

</details>

### [天津市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第四十五条　养老服务机构用电、用水、用气、用热，按照居民生活类价格执行。

[第 45 条 · 养老机构适用居民生活价格 · 查看 Lean 形式化](天津市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构适用居民生活价格。养老服务机构水电气热按居民生活类价格 -/
def elderCareUtilityPriceClassification (elderCareInstitution electricity water gas heat : Bool) : Bool :=
  elderCareInstitution && (electricity || water || gas || heat)

theorem elderCareUtilityPriceClassificationBoundary :
    elderCareUtilityPriceClassification true true true true true = true ∧ elderCareUtilityPriceClassification false true true true true = false := by decide

example : elderCareUtilityPriceClassification true true true true true = true := by decide
example : elderCareUtilityPriceClassification false true true true true = false := by decide
```

</details>

> 第四十九条　经济困难需要生活照料的老年人，由本人或者其家属申请，经民政部门组织评估并审核后给予居家养老服务补贴、护理补贴。

[第 49 条 · 居家和护理补贴的评估资格 · 查看 Lean 形式化](天津市养老服务促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家和护理补贴的评估资格。经济困难且需照料老人由本人或家属申请，经民政部门评估审核可获补贴 -/
def elderHomeCareSubsidyEligibility (elderlyApplicant financialHardship needsCare selfApplied familyApplied civilAffairsAssessmentAndApproval : Bool) : Bool :=
  elderlyApplicant && financialHardship && needsCare && (selfApplied || familyApplied) && civilAffairsAssessmentAndApproval

theorem elderHomeCareSubsidyEligibilityBoundary :
    elderHomeCareSubsidyEligibility true true true true true true = true ∧ elderHomeCareSubsidyEligibility true true true true true false = false := by decide

example : elderHomeCareSubsidyEligibility true true true true true true = true := by decide
example : elderHomeCareSubsidyEligibility true true true true true false = false := by decide
```

</details>

### [天津市农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第十七条　村集体经济组织成员大会或者村集体经济组织成员代表大会民主推选民主理财监督小组，对村集体资产的管理进行监督。

[第 17 条 · 村集体资产监督组产生方式 · 查看 Lean 形式化](天津市农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村集体资产监督组产生方式。由村集体成员大会或代表大会民主推选民主理财监督小组监督管理 -/
def villageAssetOversightElection (generalMembershipMeeting representativeAssembly democraticSelection villageAssetOversight : Bool) : Bool :=
  (generalMembershipMeeting || representativeAssembly) && democraticSelection && villageAssetOversight

theorem villageAssetOversightElectionBoundary :
    villageAssetOversightElection true true true true = true ∧ villageAssetOversightElection true true true false = false := by decide

example : villageAssetOversightElection true true true true = true := by decide
example : villageAssetOversightElection true true true false = false := by decide
```

</details>

### [天津市农民专业合作社促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee)

索引公布日 2014-07-25。

> 第二条　农民专业合作社是以农村家庭承包经营为基础，以农民为主体，以服务成员为宗旨，以市场为导向，由社员自愿联合成为民主管理、利益共享、风险共担的互助性经济组织。

[第 2 条 · 合作社法定组织性质 · 查看 Lean 形式化](天津市农民专业合作社促进条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作社法定组织性质。以家庭承包为基础、农民为主体、自愿联合、民主管理、服务成员及共享共担 -/
def farmersCooperativeLegalNature (familyContractingBasis farmerMembersPrimary voluntaryMembership democraticManagement memberServices sharesBenefitsAndRisks : Bool) : Bool :=
  familyContractingBasis && farmerMembersPrimary && voluntaryMembership && democraticManagement && memberServices && sharesBenefitsAndRisks

theorem farmersCooperativeLegalNatureBoundary :
    farmersCooperativeLegalNature true true true true true true = true ∧ farmersCooperativeLegalNature true true true true true false = false := by decide

example : farmersCooperativeLegalNature true true true true true true = true := by decide
example : farmersCooperativeLegalNature true true true true true false = false := by decide
```

</details>

> 第九条　在本市承租土地、水面等从事农业生产的本市非农业户籍人员、非本市户籍人员，凭本人身份证和土地承包经营权证、承租合同或者村民委员会出具的承租证明，可以申请加入、设立农民专业合作社，并计入农民成员比例。

[第 9 条 · 承租从事农业生产人员的申请条件 · 查看 Lean 形式化](天津市农民专业合作社促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承租从事农业生产人员的申请条件。适用本市非农业户籍和非本市户籍人员。要求在本市承租并从事农业生产、持本人身份证，并具备三类证明之一。 -/
inductive ApplicantRegistration where
  | localAgricultural
  | localNonAgricultural
  | nonLocal

def mayApplyUnderArticle9 (registration : ApplicantRegistration)
    (leasesLocally conductsAgriculture hasIdentityCard hasContractRightCertificate
      hasLease hasVillageCommitteeProof : Bool) : Bool :=
  let eligibleRegistration :=
    match registration with
    | .localAgricultural => false
    | .localNonAgricultural | .nonLocal => true
  eligibleRegistration && leasesLocally && conductsAgriculture && hasIdentityCard &&
    (hasContractRightCertificate || hasLease || hasVillageCommitteeProof)

theorem noApplicationWithoutLeaseEvidence (registration : ApplicantRegistration)
    (leasesLocally conductsAgriculture hasIdentityCard : Bool) :
    mayApplyUnderArticle9 registration leasesLocally conductsAgriculture hasIdentityCard
      false false false = false := by
  simp [mayApplyUnderArticle9]

example : mayApplyUnderArticle9 .nonLocal true true true false true false = true := rfl
example : mayApplyUnderArticle9 .localNonAgricultural true true false false true false = false := rfl
```

</details>

> 第十四条　农民专业合作社盈余分配办法，由其章程规定。
> 按照成员与本社交易量（额）分配的，返还比例不得低于可分配盈余的百分之六十。理事长及主要管理人员可以按照本社年度经营状况及其贡献情况，由成员大会（成员代表大会）决定其分配额或者适当提高其分配额。
> 以土地承包经营权为主要出资方式，实行集约化、规模化生产经营的农民专业合作社，以及其他与成员没有产品或者服务交易的农民专业合作社，可以按照成员出资比例分配盈余。

[第 14 条 · 第二款按交易量或交易额分配时的返还比例 · 查看 Lean 形式化](天津市农民专业合作社促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款按交易量或交易额分配时的返还比例。以同一单位表示可分配盈余和返还额，用整数乘积比较百分之六十下限。 -/
def meetsTransactionReturnMinimum (distributable returned : Nat) : Prop :=
  3 * distributable ≤ 5 * returned

theorem sixtyPercentBoundary (units : Nat) :
    meetsTransactionReturnMinimum (5 * units) (3 * units) := by
  unfold meetsTransactionReturnMinimum
  omega

example : meetsTransactionReturnMinimum 100 60 := by
  unfold meetsTransactionReturnMinimum
  decide

example : ¬ meetsTransactionReturnMinimum 100 59 := by
  unfold meetsTransactionReturnMinimum
  decide
```

</details>

> 第二十七条　农民专业合作社销售成员生产和初加工农产品、销售非本社成员同类农产品不超过本社成员自产农产品总额部分，视同农户自产自销。

[第 27 条 · 成员及非成员农产品视同自产自销的范围 · 查看 Lean 形式化](天津市农民专业合作社促进条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成员及非成员农产品视同自产自销的范围。成员生产和初加工农产品视同自产自销；非成员同类农产品仅在成员自产总额限度内视同自产自销 -/
def memberAgriculturalSalesEligible (cooperativeSale producedOrInitiallyProcessedByMember : Bool) : Bool :=
  cooperativeSale && producedOrInitiallyProcessedByMember

def qualifyingNonmemberSales
    (cooperativeSale sameProductClass : Bool) (nonmemberSales memberProducedTotal : Nat) : Nat :=
  if cooperativeSale && sameProductClass then min nonmemberSales memberProducedTotal else 0

theorem nonmemberCooperativeSalesPortionBoundary :
    qualifyingNonmemberSales true true 110 100 = 100 ∧
    qualifyingNonmemberSales true true 90 100 = 90 := by decide

example : memberAgriculturalSalesEligible true true = true := by decide
example : qualifyingNonmemberSales true false 90 100 = 0 := by decide
```

</details>

### [天津市农药管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第一条　为加强农药监督管理，保证农药质量，保护生态环境，保障农产品质量和人畜安全，根据国家有关法律、法规规定，结合我市实际，制定本条例。

[第 1 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：监督管理、保证农药质量、保护生态环境、保障农产品质量和人畜安全。 -/
def article1Rule : String → Bool
  | "监督管理" => true
  | "保证农药质量" => true
  | "保护生态环境" => true
  | "保障农产品质量和人畜安全" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "保障农产品质量和人畜安全" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二条　在本市行政区域内生产（含原药生产、制剂加工）、分装、经营、运输和使用农药的单位和个人，必须遵守本条例。

[第 2 条 · 适用本条例 · 查看 Lean 形式化](天津市农药管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用本条例。同时满足以下条件，按参数顺序：在本市行政区域、从事所列活动。 -/
def article2Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article2Boundary : article2Rule false true = false := by decide
example : article2Rule true true = true := by decide
example : article2Rule false true ≠ true := by decide
```

</details>

> 第四条　本市鼓励和支持开发、研制、生产及使用安全、高效、经济的农药，对研制、开发者的合法权益予以保护。

[第 4 条 · 开发研制生产及使用获鼓励支持 · 查看 Lean 形式化](天津市农药管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发研制生产及使用获鼓励支持。同时满足以下条件，按参数顺序：安全、高效、经济。 -/
def article4Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article4Boundary : article4Rule false true true = false := by decide
example : article4Rule true true true = true := by decide
example : article4Rule false true true ≠ true := by decide
```

</details>

> 第七条　在本市生产、分装和进口农药必须依法取得农药临时登记证、农药登记证。

[第 7 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：生产、分装、进口。 -/
def article7Rule : String → Bool
  | "生产" => true
  | "分装" => true
  | "进口" => true
  | _ => false
theorem article7Boundary : article7Rule "其他未列事项" = false := by decide
example : article7Rule "进口" = true := by decide
example : article7Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第八条　申请生产、进口农药登记，应当提供农药样品及下列资料：
> （一）农药的产品化学资料；
> （二）农药毒理学、药效试验报告；
> （三）环境影响评价、残留试验报告；
> （四）标签、标准等其他资料。

[第 8 条 · 满足登记申请的样品和资料要求 · 查看 Lean 形式化](天津市农药管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满足登记申请的样品和资料要求。同时满足以下条件，按参数顺序：农药样品、条文所列申请资料。 -/
def article8Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article8Boundary : article8Rule false true = false := by decide
example : article8Rule true true = true := by decide
example : article8Rule false true ≠ true := by decide
```

</details>

> 第九条　申请农药分装登记，应当提供分装授权书、农药登记证、产品质量标准、产品质量检测报告、标签等资料。

[第 9 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：分装授权书、农药登记证、产品质量标准、产品质量检测报告、标签。 -/
def article9Rule : String → Bool
  | "分装授权书" => true
  | "农药登记证" => true
  | "产品质量标准" => true
  | "产品质量检测报告" => true
  | "标签" => true
  | _ => false
theorem article9Boundary : article9Rule "其他未列事项" = false := by decide
example : article9Rule "标签" = true := by decide
example : article9Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二十一条　下列农药不得经营：
> （一）未经登记的；
> （二）未取得农药生产许可证或者生产批准证书的；
> （三）未取得产品质量合格证书的；
> （四）假冒、伪劣的；
> （五）国家已撤销农药登记或明令禁止生产的；
> （六）超过质量保证期限而未经鉴定的。

[第 21 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：未经登记、缺生产许可或批准证书、缺质量合格证书、假冒伪劣、登记撤销或明令禁产、超期未经鉴定。 -/
def article21Rule : String → Bool
  | "未经登记" => true
  | "缺生产许可或批准证书" => true
  | "缺质量合格证书" => true
  | "假冒伪劣" => true
  | "登记撤销或明令禁产" => true
  | "超期未经鉴定" => true
  | _ => false
theorem article21Boundary : article21Rule "其他未列事项" = false := by decide
example : article21Rule "超期未经鉴定" = true := by decide
example : article21Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二十四条　市农业行政主管部门可以根据国家有关规定，划定一定区域禁止销售某些限制使用的农药。
> 前款规定区域的划定，由市农业行政主管部门提出，报市人民政府批准并发布。

[第 24 条 · 满足禁售区域的划定程序 · 查看 Lean 形式化](天津市农药管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满足禁售区域的划定程序。同时满足以下条件，按参数顺序：市农业主管部门提出、市政府批准、发布。 -/
def article24Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article24Boundary : article24Rule false true true = false := by decide
example : article24Rule true true true = true := by decide
example : article24Rule false true true ≠ true := by decide
```

</details>

> 第二十六条　农业行政主管部门应当根据预防为主、综合防治的方针，加强对农药合理使用的指导，推广使用安全高效农药，开展技术培训，提高农药使用者科学施药技术水平；开展农药对农业生态环境影响的调查评估，减少和消除农药对农业生态环境的不利影响。

[第 26 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：合理使用指导、技术培训、农业生态环境影响调查评估。 -/
def article26Rule : String → Bool
  | "合理使用指导" => true
  | "技术培训" => true
  | "农业生态环境影响调查评估" => true
  | _ => false
theorem article26Boundary : article26Rule "其他未列事项" = false := by decide
example : article26Rule "农业生态环境影响调查评估" = true := by decide
example : article26Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第二十七条　农药使用者应当严格执行农药使用安全间隔期或者休药期规定，按照标签标明的内容施用农药，不得随意扩大使用范围、加大施药剂量和改变使用方法。

[第 27 条 · 满足间隔期和标签要求 · 查看 Lean 形式化](天津市农药管理条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满足间隔期和标签要求。同时满足以下条件，按参数顺序：遵守安全间隔期或休药期、遵守标签。 -/
def article27Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article27Boundary : article27Rule false true = false := by decide
example : article27Rule true true = true := by decide
example : article27Rule false true ≠ true := by decide
```

</details>

> 第二十九条　以下情况不得使用高毒、剧毒农药：
> （一）蔬菜、瓜类、果树和中草药材等作物；
> （二）园林绿化、花卉种植和一定区域内的森林病虫害防治；
> （三）蝗虫等病虫害防治；
> （四）苍蝇、蚊子、蟑螂等卫生害虫防治。
> 饲料中不得含有农药成份。

[第 29 条 · 不得含有农药成份 · 查看 Lean 形式化](天津市农药管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不得含有农药成份。同时满足以下条件，按参数顺序：属于饲料、含农药成份。 -/
def article29Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article29Boundary : article29Rule false true = false := by decide
example : article29Rule true true = true := by decide
example : article29Rule false true ≠ true := by decide
```

</details>

> 第三十条　市农业行政主管部门根据本市农业生态环境安全和农产品质量安全需要，报经国务院农业行政主管部门审查批准后，在一定区域内限制使用某些农药。

[第 30 条 · 区域限制使用须经的行政审查 · 查看 Lean 形式化](天津市农药管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域限制使用须经的行政审查。同时满足以下条件，按参数顺序：本地农业生态或农产品安全需要、国务院农业主管部门批准。 -/
def article30Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article30Boundary : article30Rule false true = false := by decide
example : article30Rule true true = true := by decide
example : article30Rule false true ≠ true := by decide
```

</details>

> 第三十一条　实施统一灭鼠应当使用国家规定的杀鼠剂，其组织者应在施药前将杀鼠剂样品送检，并经市农药监督管理机构检验合格后方可使用。
> 农药监督管理机构应当对销售的杀鼠剂产品进行抽检。

[第 31 条 · 满足统一灭鼠的检验程序 · 查看 Lean 形式化](天津市农药管理条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满足统一灭鼠的检验程序。同时满足以下条件，按参数顺序：施药前送样、市农药监督管理机构检验合格。 -/
def article31Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article31Boundary : article31Rule false true = false := by decide
example : article31Rule true true = true := by decide
example : article31Rule false true ≠ true := by decide
```

</details>

> 第三十五条　农药监督管理机构进行执法检查时，按照规定抽取样品和索取有关资料，有关单位和个人应当予以配合，不得隐瞒和拒绝。
> 农药监督管理人员对农药生产、经营单位提供的技术资料和所涉及的商业秘密，应当承担保密责任。

[第 35 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：生产经营单位提供的技术资料、涉及的商业秘密。 -/
def article35Rule : String → Bool
  | "生产经营单位提供的技术资料" => true
  | "涉及的商业秘密" => true
  | _ => false
theorem article35Boundary : article35Rule "其他未列事项" = false := by decide
example : article35Rule "涉及的商业秘密" = true := by decide
example : article35Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第三十七条　运输农药的承运人，应当采取必要的安全防范措施，防止农药的洒落、污染。运输列入国家《危险货物品名表》的农药，承运人应当遵守国家有关危险化学品运输的管理规定。

[第 37 条 · 承运人遵守危险化学品运输管理规定 · 查看 Lean 形式化](天津市农药管理条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承运人遵守危险化学品运输管理规定。同时满足以下条件，按参数顺序：承运农药、列入危险货物品名表。 -/
def article37Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article37Boundary : article37Rule false true = false := by decide
example : article37Rule true true = true := by decide
example : article37Rule false true ≠ true := by decide
```

</details>

> 第四十三条　违反本条例规定，经营与农药登记证、生产许可证或者农药生产批准证书及产品标准号等复印资料不相符农药的，由农药监督管理机构给予警告，责令限期改正，并可对销售的农药先行登记保存。

[第 43 条 · 农药监督管理机构警告并责令限期改正 · 查看 Lean 形式化](天津市农药管理条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农药监督管理机构警告并责令限期改正。同时满足以下条件，按参数顺序：经营农药、与所列复印资料不符。 -/
def article43Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article43Boundary : article43Rule false true = false := by decide
example : article43Rule true true = true := by decide
example : article43Rule false true ≠ true := by decide
```

</details>

> 第四十五条　违反本条例规定，对超过质量保证期限的农药未经检验而销售的，由农药监督管理机构按照国家有关规定予以处罚。

[第 45 条 · 农药监督管理机构按国家规定处罚 · 查看 Lean 形式化](天津市农药管理条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农药监督管理机构按国家规定处罚。同时满足以下条件，按参数顺序：销售、超过质量保证期限、未经检验。 -/
def article45Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article45Boundary : article45Rule false true true = false := by decide
example : article45Rule true true true = true := by decide
example : article45Rule false true true ≠ true := by decide
```

</details>

> 第五十条　本条例所称农药包括：
> （一）用于预防、消灭或者控制危害农业、林业的病、虫、草和其他有害生物以及有目的地调节植物、昆虫生长的化学合成或者来源于生物、其他天然物质的一种物质或者几种物质的混合物及其制剂；
> （二）预防、消灭或者控制苍蝇、蚊子、蟑螂、鼠和其他有害生物的物质或者制剂；
> （三）用于农业、林业产品防腐或者保鲜的化合物或者混合物；
> （四）有害生物的商业化天敌生物；
> （五）农药与肥料等物质的混合物。

[第 50 条 · 核对本条所取范围内明确列举的事项 · 查看 Lean 形式化](天津市农药管理条例.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：农林产品防腐保鲜化合物、农林产品防腐保鲜混合物、农药与肥料的混合物。 -/
def article50Rule : String → Bool
  | "农林产品防腐保鲜化合物" => true
  | "农林产品防腐保鲜混合物" => true
  | "农药与肥料的混合物" => true
  | _ => false
theorem article50Boundary : article50Rule "其他未列事项" = false := by decide
example : article50Rule "农药与肥料的混合物" = true := by decide
example : article50Rule "其他未列事项" ≠ true := by decide
```

</details>

> 第五十一条　对农药生产的管理，法律、法规另有规定的，从其规定。
> 农药生产许可证或者农药生产批准证书，按照国家有关规定办理。

[第 51 条 · 适用另有规定 · 查看 Lean 形式化](天津市农药管理条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用另有规定。同时满足以下条件，按参数顺序：农药生产管理、法律法规另有规定。 -/
def article51Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article51Boundary : article51Rule false true = false := by decide
example : article51Rule true true = true := by decide
example : article51Rule false true ≠ true := by decide
```

</details>

> 第五十二条　本条例自2006年8月1日起施行。2001年天津市人民政府发布的《天津市农药管理办法》（2001年市政府令第39号）同时废止。
> - 1 -

[第 52 条 · 何时开始施行 · 查看 Lean 形式化](天津市农药管理条例.lean#L258)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。施行日为 20060801，定理核对其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article52Rule (date : Nat) : Bool := decide (20060801 ≤ date)
theorem article52Boundary : article52Rule 20060731 = false := by decide
example : article52Rule 20060801 = true := by decide
example : article52Rule 20060731 ≠ true := by decide
```

</details>

### [天津市制定规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87)

索引公布日 1996-10-16。

> 第二条　在尚未制定法律、法规的情况下，市人民政府制定规章需要设定罚款的，其罚款限额按照下列规定执行：
> （一）对非经营活动中违反行政管理秩序的行为设定罚款不得超过1000元；
> （二）对经营活动中违反行政管理秩序的行为设定罚款，有违法所得的，不得超过30000元；无违法所得的，不得超过10000元。

[第 2 条 · 法律、法规尚未制定时市政府规章罚款上限 · 查看 Lean 形式化](天津市制定规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律、法规尚未制定时市政府规章罚款上限。非经营行为上限一千元，经营行为无违法所得上限一万元，有违法所得上限三万元。 -/
def fineCapYuan (commercial hasUnlawfulProceeds : Bool) : Nat :=
  if commercial then
    if hasUnlawfulProceeds then 30000 else 10000
  else 1000

def fineWithinCap (commercial hasUnlawfulProceeds : Bool) (amountYuan : Nat) : Prop :=
  amountYuan ≤ fineCapYuan commercial hasUnlawfulProceeds

theorem commercialFineWithoutProceedsHasTenThousandCap (amountYuan : Nat) :
    fineWithinCap true false amountYuan ↔ amountYuan ≤ 10000 := by
  rfl

example : fineWithinCap true true 30000 := by unfold fineWithinCap fineCapYuan; decide
example : ¬ fineWithinCap true false 10001 := by unfold fineWithinCap fineCapYuan; decide
example : ¬ fineWithinCap false true 1001 := by unfold fineWithinCap fineCapYuan; decide
```

</details>

### [天津市动物防疫条例](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580)

索引公布日 2021-07-30，施行日 2021-12-01。

> 第一条　为了加强对动物防疫活动的管理，预防、控制、净化和消灭动物疫病，促进养殖业发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据《中华人民共和国动物防疫法》等有关法律、行政法规，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的中的卫生与健康目标 · 查看 Lean 形式化](天津市动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的卫生与健康目标。公共卫生安全和人体健康均属立法目的 -/
def animalOrdinancePurposes (publicHealthProtected humanHealthProtected: Bool) : Bool :=
  publicHealthProtected && humanHealthProtected

theorem animalOrdinancePurposesRequires1 (publicHealthProtected humanHealthProtected: Bool)
    (h : animalOrdinancePurposes publicHealthProtected humanHealthProtected = true) : (publicHealthProtected) = true := by
  cases publicHealthProtected <;> cases humanHealthProtected <;> simp_all [animalOrdinancePurposes]

example : animalOrdinancePurposes true true = true := by decide
example : animalOrdinancePurposes true false = false := by decide
```

</details>

> 第三条　本市动物防疫实行预防为主，预防与控制、净化、消灭相结合的方针，建立健全政府主导、企业承担主体责任、行业自律、社会参与的工作机制。

[第 3 条 · 工作机制 · 查看 Lean 形式化](天津市动物防疫条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制。政府主导与企业主体责任并列，兼顾行业自律和社会参与 -/
def animalGovernanceMechanism (ledByGovernment enterpriseResponsible industrySelfRegulates publicParticipates: Bool) : Bool :=
  ledByGovernment && enterpriseResponsible && industrySelfRegulates && publicParticipates

theorem animalGovernanceMechanismRequires3 (ledByGovernment enterpriseResponsible industrySelfRegulates publicParticipates: Bool)
    (h : animalGovernanceMechanism ledByGovernment enterpriseResponsible industrySelfRegulates publicParticipates = true) : (ledByGovernment && enterpriseResponsible) = true := by
  cases ledByGovernment <;> cases enterpriseResponsible <;> cases industrySelfRegulates <;> cases publicParticipates <;> simp_all [animalGovernanceMechanism]

example : animalGovernanceMechanism true true true true = true := by decide
example : animalGovernanceMechanism true true true false = false := by decide
```

</details>

> 第五条　市农业农村主管部门、区农业农村主管部门或者区人民政府确定的动物防疫部门（以下统称动物防疫主管部门），负责本行政区域内动物防疫工作的组织、实施和监督检查。
> 发展改革、公安、财政、规划资源、城市管理、交通运输、卫生健康、应急、市场监管、林业等部门按照各自职责做好动物防疫工作。

[第 5 条 · 主管部门组织职责 · 查看 Lean 形式化](天津市动物防疫条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门组织职责。主管部门兼负组织实施与监督检查职责 -/
def animalAuthorityDuties (organises implements inspects: Bool) : Bool :=
  organises && implements && inspects

theorem animalAuthorityDutiesRequires5 (organises implements inspects: Bool)
    (h : animalAuthorityDuties organises implements inspects = true) : (implements && inspects) = true := by
  cases organises <;> cases implements <;> cases inspects <;> simp_all [animalAuthorityDuties]

example : animalAuthorityDuties true true true = true := by decide
example : animalAuthorityDuties true true false = false := by decide
```

</details>

> 第六条　市和区人民政府的动物卫生监督机构依照国家和本市规定，负责动物和动物产品的检疫工作。
> 市和区动物疫病预防控制机构承担动物疫病监测、检测、诊断、流行病学调查、疫情报告、动物防疫知识宣传以及其他预防、控制等技术工作；承担动物疫病净化、消灭的技术工作。

[第 6 条 · 行政分工 · 查看 Lean 形式化](天津市动物防疫条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政分工。监督机构承担动物与动物产品检疫职责 -/
def animalInspectionInstitution (inspectsAnimals inspectsProducts: Bool) : Bool :=
  inspectsAnimals && inspectsProducts

theorem animalInspectionInstitutionRequires6 (inspectsAnimals inspectsProducts: Bool)
    (h : animalInspectionInstitution inspectsAnimals inspectsProducts = true) : (inspectsProducts) = true := by
  cases inspectsAnimals <;> cases inspectsProducts <;> simp_all [animalInspectionInstitution]

example : animalInspectionInstitution true true = true := by decide
example : animalInspectionInstitution true false = false := by decide
```

</details>

> 第七条　从事动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当依照国家和本市相关规定，做好免疫、消毒、检测、隔离、净化、消灭、无害化处理等动物防疫工作，依法承担动物防疫相关责任。
> 鼓励社会力量参与免疫接种、疫病检测、无害化处理等动物防疫工作，支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。
> 动物防疫相关行业协会应当加强行业自律，按照章程建立健全行业规范和奖惩机制，推动行业诚信建设，维护会员合法权益，提供动物防疫相关信息、技术、培训等服务，宣传动物防疫知识。

[第 7 条 · 行业协会自律 · 查看 Lean 形式化](天津市动物防疫条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业协会自律。依据章程建立行业规范和奖惩机制 -/
def animalAssociationGovernance (followsArticles maintainsStandards maintainsIncentiveRules: Bool) : Bool :=
  followsArticles && maintainsStandards && maintainsIncentiveRules

theorem animalAssociationGovernanceRequires7 (followsArticles maintainsStandards maintainsIncentiveRules: Bool)
    (h : animalAssociationGovernance followsArticles maintainsStandards maintainsIncentiveRules = true) : (maintainsStandards && maintainsIncentiveRules) = true := by
  cases followsArticles <;> cases maintainsStandards <;> cases maintainsIncentiveRules <;> simp_all [animalAssociationGovernance]

example : animalAssociationGovernance true true true = true := by decide
example : animalAssociationGovernance true true false = false := by decide
```

</details>

> 第八条　本市支持和鼓励开展动物疫病的科学研究与交流合作，推广先进适用的科学研究成果，推动使用信息化、智能化、大数据等手段开展动物防疫和动物防疫信息追溯管理，加强科技人才培养，提高动物疫病防治的科学技术水平。
> 各级人民政府和有关部门、新闻媒体，应当加强对动物防疫法律、法规和动物防疫知识的宣传。

[第 8 条 · 法治宣传 · 查看 Lean 形式化](天津市动物防疫条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法治宣传。政府、有关部门及新闻媒体加强法规和知识宣传 -/
def animalLegalOutreach (publicisesLegislation publicisesKnowledge: Bool) : Bool :=
  publicisesLegislation && publicisesKnowledge

theorem animalLegalOutreachRequires8 (publicisesLegislation publicisesKnowledge: Bool)
    (h : animalLegalOutreach publicisesLegislation publicisesKnowledge = true) : (publicisesLegislation) = true := by
  cases publicisesLegislation <;> cases publicisesKnowledge <;> simp_all [animalLegalOutreach]

example : animalLegalOutreach true true = true := by decide
example : animalLegalOutreach true false = false := by decide
```

</details>

> 第九条　本市与北京市、河北省以及周边地区建立健全区域联防联控机制，在动物检疫检验、防疫风险评估、疫情分析预警、动物疫病预防和控制等方面开展协作，推进信息共享，共同做好区域动物防疫联防协作工作。

[第 9 条 · 区域协作 · 查看 Lean 形式化](天津市动物防疫条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协作。与京冀及周边地区完善联防联控并推进共享 -/
def animalRegionalGovernance (cooperationMechanism advancesInformationSharing: Bool) : Bool :=
  cooperationMechanism && advancesInformationSharing

theorem animalRegionalGovernanceRequires9 (cooperationMechanism advancesInformationSharing: Bool)
    (h : animalRegionalGovernance cooperationMechanism advancesInformationSharing = true) : (advancesInformationSharing) = true := by
  cases cooperationMechanism <;> cases advancesInformationSharing <;> simp_all [animalRegionalGovernance]

example : animalRegionalGovernance true true = true := by decide
example : animalRegionalGovernance true false = false := by decide
```

</details>

> 第十条　市动物防疫主管部门会同有关部门开展动物疫病风险评估，评估结果应当及时向有关部门通报，并按照国家规定落实动物疫病预防、控制、净化、消灭措施。

[第 10 条 · 评估通报 · 查看 Lean 形式化](天津市动物防疫条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评估通报。会同有关部门开展风险评估，结果及时通报有关部门 -/
def animalAssessmentNotice (jointAssessment timelyNotice: Bool) : Bool :=
  jointAssessment && timelyNotice

theorem animalAssessmentNoticeRequires10 (jointAssessment timelyNotice: Bool)
    (h : animalAssessmentNotice jointAssessment timelyNotice = true) : (timelyNotice) = true := by
  cases jointAssessment <;> cases timelyNotice <;> simp_all [animalAssessmentNotice]

example : animalAssessmentNotice true true = true := by decide
example : animalAssessmentNotice true false = false := by decide
```

</details>

> 第十一条　市动物防疫主管部门根据国家确定的强制免疫动物疫病病种和区域，制订和组织实施本市强制免疫计划；根据动物疫病流行和控制情况，增加实施强制免疫的动物疫病病种和区域，报市人民政府批准后执行，并报国务院农业农村主管部门备案。区动物防疫主管部门根据本市强制免疫计划，制订和组织实施本行政区域强制免疫实施方案。
> 饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和技术规范，对动物实施免疫接种，按照国家有关规定建立免疫档案，加施畜禽标识，保证可追溯。实施强制免疫接种的动物未达到免疫质量要求，实施补充免疫接种后仍不符合免疫质量要求的，有关单位和个人应当按照国家有关规定处理。
> 动物防疫主管部门应当加强对强制免疫生物制品和强制免疫工作的监督管理，定期对强制免疫计划实施情况和效果进行评估，并向社会公布评估结果。
> 乡镇人民政府、街道办事处组织本辖区内饲养动物的单位和个人做好动物疫病强制免疫工作，协助做好监督检查；村民委员会、居民委员会协助做好相关工作。

[第 11 条 · 增加强制免疫范围的行政程序 · 查看 Lean 形式化](天津市动物防疫条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增加强制免疫范围的行政程序。增加实施范围须报市政府批准后执行，并报中央农业农村主管部门备案 -/
def animalPlanAdditionalApproval (cityApprovedBeforeImplementation nationalAuthorityFiled: Bool) : Bool :=
  cityApprovedBeforeImplementation && nationalAuthorityFiled

theorem animalPlanAdditionalApprovalRequires11 (cityApprovedBeforeImplementation nationalAuthorityFiled: Bool)
    (h : animalPlanAdditionalApproval cityApprovedBeforeImplementation nationalAuthorityFiled = true) : (cityApprovedBeforeImplementation) = true := by
  cases cityApprovedBeforeImplementation <;> cases nationalAuthorityFiled <;> simp_all [animalPlanAdditionalApproval]

example : animalPlanAdditionalApproval true true = true := by decide
example : animalPlanAdditionalApproval true false = false := by decide
```

</details>

> 第十三条　市人民政府制定并组织实施本市无规定动物疫病区建设方案，推动与北京市、河北省联合建立无规定动物疫病区。
> 本市支持和鼓励动物饲养场建设无规定动物疫病生物安全隔离区。

[第 13 条 · 市政府建设安排 · 查看 Lean 形式化](天津市动物防疫条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府建设安排。市政府制定并组织实施建设方案，并推动与京冀联合建立 -/
def animalJointZoneGovernance (makesCityPlan organisesCityPlan promotesJointEstablishment: Bool) : Bool :=
  makesCityPlan && organisesCityPlan && promotesJointEstablishment

theorem animalJointZoneGovernanceRequires13 (makesCityPlan organisesCityPlan promotesJointEstablishment: Bool)
    (h : animalJointZoneGovernance makesCityPlan organisesCityPlan promotesJointEstablishment = true) : (makesCityPlan && organisesCityPlan) = true := by
  cases makesCityPlan <;> cases organisesCityPlan <;> cases promotesJointEstablishment <;> simp_all [animalJointZoneGovernance]

example : animalJointZoneGovernance true true true = true := by decide
example : animalJointZoneGovernance true true false = false := by decide
```

</details>

> 第十四条　市和区人民政府根据国家动物疫病净化、消灭规划，制定本行政区域动物疫病净化、消灭计划并组织实施。
> 动物疫病预防控制机构按照动物疫病净化、消灭规划、计划，开展动物疫病净化技术指导、培训，对动物疫病净化效果进行监测和评估。
> 鼓励和支持饲养动物的单位和个人开展动物疫病净化，达到国家规定的净化标准的，由市动物防疫主管部门予以公布。

[第 14 条 · 达标公布 · 查看 Lean 形式化](天津市动物防疫条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 达标公布。饲养者达到国家规定净化标准时，由市主管部门公布 -/
def animalAchievementAnnouncement (keepsAnimals reachesNationalStandard announcedByCityAuthority: Bool) : Bool :=
  keepsAnimals && reachesNationalStandard && announcedByCityAuthority

theorem animalAchievementAnnouncementRequires14 (keepsAnimals reachesNationalStandard announcedByCityAuthority: Bool)
    (h : animalAchievementAnnouncement keepsAnimals reachesNationalStandard announcedByCityAuthority = true) : (announcedByCityAuthority) = true := by
  cases keepsAnimals <;> cases reachesNationalStandard <;> cases announcedByCityAuthority <;> simp_all [animalAchievementAnnouncement]

example : animalAchievementAnnouncement true true true = true := by decide
example : animalAchievementAnnouncement true true false = false := by decide
```

</details>

> 第十五条　开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合国家规定的动物防疫条件，并依法取得动物防疫条件合格证。
> 经营动物、动物产品的集贸市场应当具备国家规定的动物防疫条件，并接受动物防疫主管部门的监督检查。
> 市和区人民政府应当根据实际情况，决定禁止家畜家禽活体交易的区域和场所，并向社会公布。

[第 15 条 · 开办场所的行政许可 · 查看 Lean 形式化](天津市动物防疫条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开办场所的行政许可。开办所列场所须符合国家条件并依法取得合格证 -/
def animalPremisesOpening (meetsNationalConditions holdsCertificate: Bool) : Bool :=
  meetsNationalConditions && holdsCertificate

theorem animalPremisesOpeningRequires15 (meetsNationalConditions holdsCertificate: Bool)
    (h : animalPremisesOpening meetsNationalConditions holdsCertificate = true) : (holdsCertificate) = true := by
  cases meetsNationalConditions <;> cases holdsCertificate <;> simp_all [animalPremisesOpening]

example : animalPremisesOpening true true = true := by decide
example : animalPremisesOpening true false = false := by decide
```

</details>

> 第十六条　本市对猪、牛、羊实行定点屠宰、集中检疫，农村地区个人自宰自食的除外。
> 牛、羊定点屠宰、集中检疫的管理办法由市人民政府制定，向社会公布后实施。

[第 16 条 · 牛羊管理办法的制定与公布 · 查看 Lean 形式化](天津市动物防疫条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 牛羊管理办法的制定与公布。牛羊管理办法由市政府制定并在公布后实施 -/
def animalSlaughterAdministration (madeByCity publishedBeforeImplementation: Bool) : Bool :=
  madeByCity && publishedBeforeImplementation

theorem animalSlaughterAdministrationRequires16 (madeByCity publishedBeforeImplementation: Bool)
    (h : animalSlaughterAdministration madeByCity publishedBeforeImplementation = true) : (publishedBeforeImplementation) = true := by
  cases madeByCity <;> cases publishedBeforeImplementation <;> simp_all [animalSlaughterAdministration]

example : animalSlaughterAdministration true true = true := by decide
example : animalSlaughterAdministration true false = false := by decide
```

</details>

> 第十七条　从事动物诊疗活动的机构，应当符合国家规定的动物防疫条件，依法取得动物诊疗许可证，按照国家规定做好诊疗活动中的卫生安全防护、消毒、隔离和诊疗废弃物处置等工作。

[第 17 条 · 诊疗机构许可 · 查看 Lean 形式化](天津市动物防疫条例.lean#L220)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诊疗机构许可。机构应当符合国家防疫条件并依法取得诊疗许可 -/
def animalClinicPermit (meetsNationalConditions holdsClinicLicence: Bool) : Bool :=
  meetsNationalConditions && holdsClinicLicence

theorem animalClinicPermitRequires17 (meetsNationalConditions holdsClinicLicence: Bool)
    (h : animalClinicPermit meetsNationalConditions holdsClinicLicence = true) : (holdsClinicLicence) = true := by
  cases meetsNationalConditions <;> cases holdsClinicLicence <;> simp_all [animalClinicPermit]

example : animalClinicPermit true true = true := by decide
example : animalClinicPermit true false = false := by decide
```

</details>

> 第十八条　禁止屠宰、经营、运输下列动物和生产、经营、加工、贮藏、运输下列动物产品:
> （一）封锁疫区内与所发生动物疫病有关的；
> （二）疫区内易感染的；
> （三）依法应当检疫而未经检疫或者检疫不合格的；
> （四）染疫或者疑似染疫的；
> （五）病死或者死因不明的；
> （六）其他不符合国家有关动物防疫规定的。
> 因实施集中无害化处理需要暂存、运输动物和动物产品并按照规定采取防疫措施的，不适用前款规定。

[第 18 条 · 应检未检和不合格的经营限制 · 查看 Lean 形式化](天津市动物防疫条例.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应检未检和不合格的经营限制。在非第二款例外情形中，法定应检而无合格结果时禁止条文所列行为 -/
def animalStatutoryQuarantineRestriction (quarantineRequired passedQuarantine statutoryException: Bool) : Bool :=
  quarantineRequired && !passedQuarantine && !statutoryException

theorem animalStatutoryQuarantineRestrictionRequires18 (quarantineRequired passedQuarantine statutoryException: Bool)
    (h : animalStatutoryQuarantineRestriction quarantineRequired passedQuarantine statutoryException = true) : (!passedQuarantine) = true := by
  cases quarantineRequired <;> cases passedQuarantine <;> cases statutoryException <;> simp_all [animalStatutoryQuarantineRestriction]

example : animalStatutoryQuarantineRestriction true false false = true := by decide
example : animalStatutoryQuarantineRestriction true true true = false := by decide
```

</details>

> 第十九条　饲养犬只的单位和个人，应当按照规定到动物防疫主管部门指定的狂犬病免疫点对犬只进行狂犬病疫苗的免疫接种，凭犬类免疫证明向公安机关申领养犬登记证和犬牌。
> 已办理养犬登记的单位和个人，应当按照规定定期到动物防疫主管部门指定的狂犬病免疫点对犬只进行狂犬病疫苗的免疫接种，领取犬类免疫证明，并凭免疫证明办理养犬注册。
> 携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。

[第 19 条 · 犬只初次登记材料 · 查看 Lean 形式化](天津市动物防疫条例.lean#L257)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只初次登记材料。初次犬只登记以犬类免疫证明为凭，向公安机关申领证牌 -/
def dogRegistrationProof (proofSubmitted policeApplication requestsCertificateAndTag: Bool) : Bool :=
  proofSubmitted && policeApplication && requestsCertificateAndTag

theorem dogRegistrationProofRequires19 (proofSubmitted policeApplication requestsCertificateAndTag: Bool)
    (h : dogRegistrationProof proofSubmitted policeApplication requestsCertificateAndTag = true) : (proofSubmitted) = true := by
  cases proofSubmitted <;> cases policeApplication <;> cases requestsCertificateAndTag <;> simp_all [dogRegistrationProof]

example : dogRegistrationProof true true true = true := by decide
example : dogRegistrationProof true true false = false := by decide
```

</details>

> 第二十三条　饲养犬只防疫管理的具体办法，由市人民政府制定，向社会公布后实施。

[第 23 条 · 管理办法公布 · 查看 Lean 形式化](天津市动物防疫条例.lean#L274)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理办法公布。市政府制定犬只防疫具体办法，向社会公布后实施 -/
def dogManagementPublication (cityMade publiclyPostedBeforeImplementation: Bool) : Bool :=
  cityMade && publiclyPostedBeforeImplementation

theorem dogManagementPublicationRequires23 (cityMade publiclyPostedBeforeImplementation: Bool)
    (h : dogManagementPublication cityMade publiclyPostedBeforeImplementation = true) : (publiclyPostedBeforeImplementation) = true := by
  cases cityMade <;> cases publiclyPostedBeforeImplementation <;> simp_all [dogManagementPublication]

example : dogManagementPublication true true = true := by decide
example : dogManagementPublication true false = false := by decide
```

</details>

> 第二十六条　动物疫情报告内容包括：
> （一）疫情发生的时间、地点；
> （二）染疫、疑似染疫动物的种类和数量、同群动物数量、免疫情况、死亡数量、临床症状、病理变化、诊断情况；
> （三）已采取的措施；
> （四）按照国家规定需要报告的其他事项。

[第 26 条 · 疫情报告的发生信息 · 查看 Lean 形式化](天津市动物防疫条例.lean#L289)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情报告的发生信息。动物疫情报告应包括发生时间及地点 -/
def animalReportOccurrenceDetails (includesOccurrenceTime includesOccurrencePlace: Bool) : Bool :=
  includesOccurrenceTime && includesOccurrencePlace

theorem animalReportOccurrenceDetailsRequires26 (includesOccurrenceTime includesOccurrencePlace: Bool)
    (h : animalReportOccurrenceDetails includesOccurrenceTime includesOccurrencePlace = true) : (includesOccurrencePlace) = true := by
  cases includesOccurrenceTime <;> cases includesOccurrencePlace <;> simp_all [animalReportOccurrenceDetails]

example : animalReportOccurrenceDetails true true = true := by decide
example : animalReportOccurrenceDetails true false = false := by decide
```

</details>

> 第三十二条　发生重大动物疫情时，动物防疫主管部门应当按照国家有关规定，立即划定疫点、疫区和受威胁区，溯源追踪，向本级人民政府提出启动重大动物疫情应急指挥系统、应急预案和对疫区实行封锁的建议。市或者区人民政府应当立即作出决定，采取应急处置措施，迅速控制、扑灭疫情。

[第 32 条 · 政府应急决定 · 查看 Lean 形式化](天津市动物防疫条例.lean#L308)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府应急决定。重大动物疫情发生时本级政府应立即作出决定并采取应急处置 -/
def animalEmergencyDecision (governmentDecidesImmediately governmentTakesResponse: Bool) : Bool :=
  governmentDecidesImmediately && governmentTakesResponse

theorem animalEmergencyDecisionRequires32 (governmentDecidesImmediately governmentTakesResponse: Bool)
    (h : animalEmergencyDecision governmentDecidesImmediately governmentTakesResponse = true) : (governmentDecidesImmediately) = true := by
  cases governmentDecidesImmediately <;> cases governmentTakesResponse <;> simp_all [animalEmergencyDecision]

example : animalEmergencyDecision true true = true := by decide
example : animalEmergencyDecision true false = false := by decide
```

</details>

> 第三十三条　疫区内的单位和个人，应当遵守市和区人民政府及其动物防疫主管部门依法作出的有关控制动物疫病的规定。
> 任何单位和个人不得藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品。

[第 33 条 · 疫区服从依法决定 · 查看 Lean 形式化](天津市动物防疫条例.lean#L323)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫区服从依法决定。疫区内的单位和个人应遵守政府或主管部门依法作出的控制规定 -/
def animalControlOrdersObligation (insideAffectedArea coveredPerson validGovernmentOrder validAuthorityOrder: Bool) : Bool :=
  insideAffectedArea && coveredPerson && (validGovernmentOrder || validAuthorityOrder)

theorem animalControlOrdersObligationRequires33 (insideAffectedArea coveredPerson validGovernmentOrder validAuthorityOrder: Bool)
    (h : animalControlOrdersObligation insideAffectedArea coveredPerson validGovernmentOrder validAuthorityOrder = true) : (insideAffectedArea && coveredPerson) = true := by
  cases insideAffectedArea <;> cases coveredPerson <;> cases validGovernmentOrder <;> cases validAuthorityOrder <;> simp_all [animalControlOrdersObligation]

example : animalControlOrdersObligation true true true true = true := by decide
example : animalControlOrdersObligation true true false false = false := by decide
```

</details>

> 第三十四条　市和区卫生健康主管部门和同级动物防疫、规划资源、林业等主管部门应当建立人畜共患传染病防治的协作机制，及时相互通报人畜共患传染病相关情况。
> 发生人畜共患传染病时，卫生健康主管部门应当对疫区易感染的人群进行监测，并采取相应的预防、控制措施。

[第 34 条 · 部门通报责任 · 查看 Lean 形式化](天津市动物防疫条例.lean#L339)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门通报责任。同级有关主管部门建立协作机制并及时相互通报 -/
def zoonosisAgencyCoordination (hasCoordinationMechanism promptMutualNotice: Bool) : Bool :=
  hasCoordinationMechanism && promptMutualNotice

theorem zoonosisAgencyCoordinationRequires34 (hasCoordinationMechanism promptMutualNotice: Bool)
    (h : zoonosisAgencyCoordination hasCoordinationMechanism promptMutualNotice = true) : (promptMutualNotice) = true := by
  cases hasCoordinationMechanism <;> cases promptMutualNotice <;> simp_all [zoonosisAgencyCoordination]

example : zoonosisAgencyCoordination true true = true := by decide
example : zoonosisAgencyCoordination true false = false := by decide
```

</details>

> 第三十六条　动物卫生监督机构依照国家规定，对动物、动物产品实施检疫。
> 动物卫生监督机构的官方兽医具体实施动物、动物产品检疫。

[第 36 条 · 检疫实施主体 · 查看 Lean 形式化](天津市动物防疫条例.lean#L355)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫实施主体。监督机构中的官方兽医具体实施检疫并依国家规定开展 -/
def animalOfficialInspector (officialInSupervisionBody followsNationalRules: Bool) : Bool :=
  officialInSupervisionBody && followsNationalRules

theorem animalOfficialInspectorRequires36 (officialInSupervisionBody followsNationalRules: Bool)
    (h : animalOfficialInspector officialInSupervisionBody followsNationalRules = true) : (officialInSupervisionBody) = true := by
  cases officialInSupervisionBody <;> cases followsNationalRules <;> simp_all [animalOfficialInspector]

example : animalOfficialInspector true true = true := by decide
example : animalOfficialInspector true false = false := by decide
```

</details>

> 第三十九条　因科研、药用、展示等特殊情形需要非食用性利用的野生动物，应当按照国家有关规定报动物卫生监督机构检疫，检疫合格的，方可利用。

[第 39 条 · 非食用利用的检疫程序 · 查看 Lean 形式化](天津市动物防疫条例.lean#L371)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非食用利用的检疫程序。有特殊利用需要时，依法报监督机构检疫且取得合格结果后方可利用 -/
def wildlifeQualifiedNonFoodUse (declaredToSupervisionBody passedInspection specialNonFoodUse: Bool) : Bool :=
  declaredToSupervisionBody && passedInspection && specialNonFoodUse

theorem wildlifeQualifiedNonFoodUseRequires39 (declaredToSupervisionBody passedInspection specialNonFoodUse: Bool)
    (h : wildlifeQualifiedNonFoodUse declaredToSupervisionBody passedInspection specialNonFoodUse = true) : (passedInspection) = true := by
  cases declaredToSupervisionBody <;> cases passedInspection <;> cases specialNonFoodUse <;> simp_all [wildlifeQualifiedNonFoodUse]

example : wildlifeQualifiedNonFoodUse true true true = true := by decide
example : wildlifeQualifiedNonFoodUse true true false = false := by decide
```

</details>

> 第四十条　屠宰、经营、运输的动物，以及用于科研、展示、演出和比赛等非食用性利用的动物，应当附有检疫证明；经营和运输的动物产品，应当附有检疫证明、检疫标志。

[第 40 条 · 动物产品经营运输凭证 · 查看 Lean 形式化](天津市动物防疫条例.lean#L386)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动物产品经营运输凭证。经营或运输动物产品须同时附有检疫证明和检疫标志 -/
def animalProductTradeDocumentation (hasInspectionCertificate hasInspectionMark: Bool) : Bool :=
  hasInspectionCertificate && hasInspectionMark

theorem animalProductTradeDocumentationRequires40 (hasInspectionCertificate hasInspectionMark: Bool)
    (h : animalProductTradeDocumentation hasInspectionCertificate hasInspectionMark = true) : (hasInspectionMark) = true := by
  cases hasInspectionCertificate <;> cases hasInspectionMark <;> simp_all [animalProductTradeDocumentation]

example : animalProductTradeDocumentation true true = true := by decide
example : animalProductTradeDocumentation true false = false := by decide
```

</details>

> 第四十一条　从事动物运输的单位、个人以及车辆，应当按照国家规定向所在区动物防疫主管部门备案，妥善保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息，并按照检疫证明载明的目的地运输动物。

[第 41 条 · 运输备案和记录 · 查看 Lean 形式化](天津市动物防疫条例.lean#L401)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输备案和记录。运输主体及车辆应按规定备案并保存规定的运输信息 -/
def animalTransportAdministrativeRecords (recordFiled routeRecord retainedConsignmentInfo: Bool) : Bool :=
  recordFiled && routeRecord && retainedConsignmentInfo

theorem animalTransportAdministrativeRecordsRequires41 (recordFiled routeRecord retainedConsignmentInfo: Bool)
    (h : animalTransportAdministrativeRecords recordFiled routeRecord retainedConsignmentInfo = true) : (recordFiled && retainedConsignmentInfo) = true := by
  cases recordFiled <;> cases routeRecord <;> cases retainedConsignmentInfo <;> simp_all [animalTransportAdministrativeRecords]

example : animalTransportAdministrativeRecords true true true = true := by decide
example : animalTransportAdministrativeRecords true true false = false := by decide
```

</details>

> 第四十四条　输入到无规定动物疫病区的动物、动物产品，货主应当按照国家规定向无规定动物疫病区所在地动物卫生监督机构申报检疫，经检疫合格的，方可进入。

[第 44 条 · 无规定动物疫病区进入审批 · 查看 Lean 形式化](天津市动物防疫条例.lean#L416)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无规定动物疫病区进入审批。货主向所在地监督机构申报检疫，通过后方能入区 -/
def animalZoneEntryApproval (ownerDeclaredToLocalBody passedInspection: Bool) : Bool :=
  ownerDeclaredToLocalBody && passedInspection

theorem animalZoneEntryApprovalRequires44 (ownerDeclaredToLocalBody passedInspection: Bool)
    (h : animalZoneEntryApproval ownerDeclaredToLocalBody passedInspection = true) : (passedInspection) = true := by
  cases ownerDeclaredToLocalBody <;> cases passedInspection <;> simp_all [animalZoneEntryApproval]

example : animalZoneEntryApproval true true = true := by decide
example : animalZoneEntryApproval true false = false := by decide
```

</details>

> 第四十五条　经检疫不合格的动物、动物产品，货主应当在动物防疫主管部门的监督下按照国家有关规定处理，处理费用由货主承担。

[第 45 条 · 检疫不合格处理的监督与费用 · 查看 Lean 形式化](天津市动物防疫条例.lean#L431)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫不合格处理的监督与费用。货主按规定在主管部门监督下处理并自行承担费用 -/
def rejectedAnimalOwnerLiability (underAuthoritySupervision nationalRulesFollowed ownerPays: Bool) : Bool :=
  underAuthoritySupervision && nationalRulesFollowed && ownerPays

theorem rejectedAnimalOwnerLiabilityRequires45 (underAuthoritySupervision nationalRulesFollowed ownerPays: Bool)
    (h : rejectedAnimalOwnerLiability underAuthoritySupervision nationalRulesFollowed ownerPays = true) : (underAuthoritySupervision && ownerPays) = true := by
  cases underAuthoritySupervision <;> cases nationalRulesFollowed <;> cases ownerPays <;> simp_all [rejectedAnimalOwnerLiability]

example : rejectedAnimalOwnerLiability true true true = true := by decide
example : rejectedAnimalOwnerLiability true true false = false := by decide
```

</details>

> 第四十八条　从事动物饲养、屠宰、经营、隔离以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当按照国家有关规定做好病死动物、病害动物产品的无害化处理，或者委托动物和动物产品无害化处理场所处理。
> 动物防疫主管部门应当为有关单位和个人提供信息咨询、技术指导等服务，加强对病死动物和病害动物产品无害化处理的监督管理。

[第 48 条 · 法定义务履行主体 · 查看 Lean 形式化](天津市动物防疫条例.lean#L446)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定义务履行主体。经营主体可依法自行履行无害化处理义务或委托规定场所 -/
def animalDisposalResponsibility (regulatedOperator selfHandlesLawfully entrustsEligibleFacility: Bool) : Bool :=
  regulatedOperator && (selfHandlesLawfully || entrustsEligibleFacility)

theorem animalDisposalResponsibilityRequires48 (regulatedOperator selfHandlesLawfully entrustsEligibleFacility: Bool)
    (h : animalDisposalResponsibility regulatedOperator selfHandlesLawfully entrustsEligibleFacility = true) : (selfHandlesLawfully || entrustsEligibleFacility) = true := by
  cases regulatedOperator <;> cases selfHandlesLawfully <;> cases entrustsEligibleFacility <;> simp_all [animalDisposalResponsibility]

example : animalDisposalResponsibility true true true = true := by decide
example : animalDisposalResponsibility true false false = false := by decide
```

</details>

> 第五十条　动物和动物产品集中无害化处理场所转运病死动物和病害动物产品，应当符合下列动物防疫要求：
> （一）使用符合国家标准的车辆或者专用封闭厢式运载车辆，并采取防渗措施；
> （二）转运车辆应当加装车载定位系统，记录转运时间和路径等信息；
> （三）转运车辆驶离暂存、养殖等场所前和卸载后，应当对车辆及相关工具等进行清洗、消毒；
> （四）国家和本市规定的其他动物防疫要求。

[第 50 条 · 转运记录义务 · 查看 Lean 形式化](天津市动物防疫条例.lean#L462)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转运记录义务。集中处理场所的转运记录包括时间和路径 -/
def animalTransferRecordkeeping (recordsTransferTime recordsTransferRoute: Bool) : Bool :=
  recordsTransferTime && recordsTransferRoute

theorem animalTransferRecordkeepingRequires50 (recordsTransferTime recordsTransferRoute: Bool)
    (h : animalTransferRecordkeeping recordsTransferTime recordsTransferRoute = true) : (recordsTransferRoute) = true := by
  cases recordsTransferTime <;> cases recordsTransferRoute <;> simp_all [animalTransferRecordkeeping]

example : animalTransferRecordkeeping true true = true := by decide
example : animalTransferRecordkeeping true false = false := by decide
```

</details>

> 第五十一条　市和区财政对病死动物无害化处理提供补助。具体补助标准和补助办法由财政部门会同本级动物防疫、规划资源、林业等有关部门制定。

[第 51 条 · 补助办法制定 · 查看 Lean 形式化](天津市动物防疫条例.lean#L481)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补助办法制定。财政部门会同本级有关部门制定补助标准及办法 -/
def animalDisposalFundingRules (financeCoordinates formulatesSubsidyStandards formulatesSubsidyMeasures: Bool) : Bool :=
  financeCoordinates && formulatesSubsidyStandards && formulatesSubsidyMeasures

theorem animalDisposalFundingRulesRequires51 (financeCoordinates formulatesSubsidyStandards formulatesSubsidyMeasures: Bool)
    (h : animalDisposalFundingRules financeCoordinates formulatesSubsidyStandards formulatesSubsidyMeasures = true) : (financeCoordinates) = true := by
  cases financeCoordinates <;> cases formulatesSubsidyStandards <;> cases formulatesSubsidyMeasures <;> simp_all [animalDisposalFundingRules]

example : animalDisposalFundingRules true true true = true := by decide
example : animalDisposalFundingRules true true false = false := by decide
```

</details>

> 第五十三条　动物防疫主管部门执行监督检查任务，可以采取下列措施，有关单位和个人不得拒绝或者阻碍：
> （一）对动物、动物产品按照规定采样、留验、抽检；
> （二）对染疫或者疑似染疫的动物、动物产品及相关物品进行隔离、查封、扣押和处理；
> （三）对依法应当检疫而未经检疫的动物和动物产品，具备补检条件的实施补检，不具备补检条件的予以收缴销毁；
> （四）查验检疫证明、检疫标志和畜禽标识；
> （五）进入有关场所调查取证，查阅、复制与动物防疫有关的资料。
> 动物防疫主管部门根据动物疫病预防、控制需要，经本级人民政府批准，可以在车站、港口、机场等相关场所派驻官方兽医或者工作人员。

[第 53 条 · 派驻工作人员的行政程序 · 查看 Lean 形式化](天津市动物防疫条例.lean#L496)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派驻工作人员的行政程序。主管部门因工作需要经本级政府批准，可在相关场所派驻官方兽医或工作人员 -/
def animalOfficialAssignmentApproval (hasPreventionOrControlNeed approvedBySameLevelGovernment appropriateSite: Bool) : Bool :=
  hasPreventionOrControlNeed && approvedBySameLevelGovernment && appropriateSite

theorem animalOfficialAssignmentApprovalRequires53 (hasPreventionOrControlNeed approvedBySameLevelGovernment appropriateSite: Bool)
    (h : animalOfficialAssignmentApproval hasPreventionOrControlNeed approvedBySameLevelGovernment appropriateSite = true) : (approvedBySameLevelGovernment) = true := by
  cases hasPreventionOrControlNeed <;> cases approvedBySameLevelGovernment <;> cases appropriateSite <;> simp_all [animalOfficialAssignmentApproval]

example : animalOfficialAssignmentApproval true true true = true := by decide
example : animalOfficialAssignmentApproval true true false = false := by decide
```

</details>

> 第五十四条　为控制动物疫病，区动物防疫主管部门应当派人在本市依法设立的动物防疫监督检查站执行监督检查任务。必要时，经市人民政府批准，区人民政府可以设立临时性的动物防疫检查站，执行监督检查任务。

[第 54 条 · 临时检查站设立程序 · 查看 Lean 形式化](天津市动物防疫条例.lean#L517)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时检查站设立程序。区政府设临时检查站需有必要且经市政府批准 -/
def animalTemporaryCheckpointApproval (necessary approvedByCity districtEstablishes: Bool) : Bool :=
  necessary && approvedByCity && districtEstablishes

theorem animalTemporaryCheckpointApprovalRequires54 (necessary approvedByCity districtEstablishes: Bool)
    (h : animalTemporaryCheckpointApproval necessary approvedByCity districtEstablishes = true) : (approvedByCity) = true := by
  cases necessary <;> cases approvedByCity <;> cases districtEstablishes <;> simp_all [animalTemporaryCheckpointApproval]

example : animalTemporaryCheckpointApproval true true true = true := by decide
example : animalTemporaryCheckpointApproval true true false = false := by decide
```

</details>

> 第五十六条　市和区人民政府按照本级政府职责，将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫和病死动物、病害动物产品的无害化处理，以及监督管理所需经费纳入本级预算。

[第 56 条 · 本级财政预算 · 查看 Lean 形式化](天津市动物防疫条例.lean#L532)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。市区政府按各自职责将检疫及监督管理等所需经费列入本级预算 -/
def animalBudgetRequirements (budgetIncludesInspection budgetIncludesSupervision: Bool) : Bool :=
  budgetIncludesInspection && budgetIncludesSupervision

theorem animalBudgetRequirementsRequires56 (budgetIncludesInspection budgetIncludesSupervision: Bool)
    (h : animalBudgetRequirements budgetIncludesInspection budgetIncludesSupervision = true) : (budgetIncludesSupervision) = true := by
  cases budgetIncludesInspection <;> cases budgetIncludesSupervision <;> simp_all [animalBudgetRequirements]

example : animalBudgetRequirements true true = true := by decide
example : animalBudgetRequirements true false = false := by decide
```

</details>

> 第六十条　各级人民政府、街道办事处及其工作人员未依法履行动物防疫职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 60 条 · 直接责任人员处分 · 查看 Lean 形式化](天津市动物防疫条例.lean#L547)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员处分。政府或街道办方面未依法履责时，对直接负责的主管或其他直接责任人员依法处分 -/
def animalOfficialDiscipline (authorityFailedDuty directlyResponsibleManager otherDirectlyResponsibleStaff: Bool) : Bool :=
  authorityFailedDuty && (directlyResponsibleManager || otherDirectlyResponsibleStaff)

theorem animalOfficialDisciplineRequires60 (authorityFailedDuty directlyResponsibleManager otherDirectlyResponsibleStaff: Bool)
    (h : animalOfficialDiscipline authorityFailedDuty directlyResponsibleManager otherDirectlyResponsibleStaff = true) : (authorityFailedDuty) = true := by
  cases authorityFailedDuty <;> cases directlyResponsibleManager <;> cases otherDirectlyResponsibleStaff <;> simp_all [animalOfficialDiscipline]

example : animalOfficialDiscipline true true true = true := by decide
example : animalOfficialDiscipline true false false = false := by decide
```

</details>

> 第六十一条　动物防疫主管部门及其工作人员有下列行为之一的，由本级人民政府责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）未及时采取预防、控制、扑灭等措施的；
> （二）对不符合条件的颁发动物防疫条件合格证、动物诊疗许可证，或者对符合条件的拒不颁发动物防疫条件合格证、动物诊疗许可证的；
> （三）从事与动物防疫有关的经营性活动，或者违法收取费用的；
> （四）其他未依照国家和本市规定履行职责的行为。

[第 61 条 · 违法收费的责令改正与通报 · 查看 Lean 形式化](天津市动物防疫条例.lean#L562)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法收费的责令改正与通报。防疫主管部门及其工作人员违法收费的，由本级政府责令改正并通报批评 -/
def animalAdministrativeCorrection (illegallyCharges sameLevelGovernmentOrdersCorrection governmentCriticises: Bool) : Bool :=
  illegallyCharges && sameLevelGovernmentOrdersCorrection && governmentCriticises

theorem animalAdministrativeCorrectionRequires61 (illegallyCharges sameLevelGovernmentOrdersCorrection governmentCriticises: Bool)
    (h : animalAdministrativeCorrection illegallyCharges sameLevelGovernmentOrdersCorrection governmentCriticises = true) : (sameLevelGovernmentOrdersCorrection && governmentCriticises) = true := by
  cases illegallyCharges <;> cases sameLevelGovernmentOrdersCorrection <;> cases governmentCriticises <;> simp_all [animalAdministrativeCorrection]

example : animalAdministrativeCorrection true true true = true := by decide
example : animalAdministrativeCorrection true true false = false := by decide
```

</details>

> 第六十二条　动物卫生监督机构及其工作人员有下列行为之一的，由本级人民政府或者动物防疫主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）对未经检疫或者检疫不合格的动物、动物产品出具检疫证明、加施检疫标志，或者对检疫合格的动物、动物产品拒不出具检疫证明、加施检疫标志的；
> （二）对附有检疫证明、检疫标志的动物、动物产品重复检疫的；
> （三）从事与动物防疫有关的经营性活动，或者违法收取费用的；
> （四）其他未依照国家和本市规定履行职责的行为。

[第 62 条 ·  重复检疫的纠正机关 · 查看 Lean 形式化](天津市动物防疫条例.lean#L581)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-  重复检疫的纠正机关。监督机构重复检疫时，由本级政府或防疫主管部门责令改正并通报批评 -/
def animalInspectionCorrectionAuthority (repeatInspection sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool) : Bool :=
  repeatInspection && (sameLevelGovernmentActs || preventionAuthorityActs) && criticismIssued

theorem animalInspectionCorrectionAuthorityRequires62 (repeatInspection sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool)
    (h : animalInspectionCorrectionAuthority repeatInspection sameLevelGovernmentActs preventionAuthorityActs criticismIssued = true) : (criticismIssued) = true := by
  cases repeatInspection <;> cases sameLevelGovernmentActs <;> cases preventionAuthorityActs <;> cases criticismIssued <;> simp_all [animalInspectionCorrectionAuthority]

example : animalInspectionCorrectionAuthority true true true true = true := by decide
example : animalInspectionCorrectionAuthority true true true false = false := by decide
```

</details>

> 第六十三条　动物疫病预防控制机构及其工作人员有下列行为之一的，由本级人民政府或者动物防疫主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）未履行动物疫病监测、检测、评估职责或者伪造监测、检测、评估结果的；
> （二）发生动物疫情时未及时进行诊断、调查的；
> （三）接到染疫或者疑似染疫报告后，未及时按照国家规定采取措施、上报的；
> （四）其他未依照国家和本市规定履行职责的行为。

[第 63 条 · 伪造评估结果的责任 · 查看 Lean 形式化](天津市动物防疫条例.lean#L600)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伪造评估结果的责任。预防控制机构或其工作人员伪造评估结果时，应由本级政府或主管部门责令改正并通报批评 -/
def animalFalseAssessmentCorrection (fakesAssessment sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool) : Bool :=
  fakesAssessment && (sameLevelGovernmentActs || preventionAuthorityActs) && criticismIssued

theorem animalFalseAssessmentCorrectionRequires63 (fakesAssessment sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool)
    (h : animalFalseAssessmentCorrection fakesAssessment sameLevelGovernmentActs preventionAuthorityActs criticismIssued = true) : (sameLevelGovernmentActs || preventionAuthorityActs) = true := by
  cases fakesAssessment <;> cases sameLevelGovernmentActs <;> cases preventionAuthorityActs <;> cases criticismIssued <;> simp_all [animalFalseAssessmentCorrection]

example : animalFalseAssessmentCorrection true true true true = true := by decide
example : animalFalseAssessmentCorrection true true true false = false := by decide
```

</details>

> 第六十四条　本市各级人民政府、有关部门及其工作人员瞒报、谎报、迟报、漏报或者授意他人瞒报、谎报、迟报动物疫情，或者阻碍他人报告动物疫情的，由上级人民政府或者有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 64 条 · 阻碍他人报告的责任 · 查看 Lean 形式化](天津市动物防疫条例.lean#L619)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍他人报告的责任。政府及有关部门等阻碍疫情报告的，由上级政府或者有关部门责令改正并通报批评 -/
def animalObstructedReportCorrection (obstructsReport upperGovernmentActs relevantAgencyActs criticismIssued: Bool) : Bool :=
  obstructsReport && (upperGovernmentActs || relevantAgencyActs) && criticismIssued

theorem animalObstructedReportCorrectionRequires64 (obstructsReport upperGovernmentActs relevantAgencyActs criticismIssued: Bool)
    (h : animalObstructedReportCorrection obstructsReport upperGovernmentActs relevantAgencyActs criticismIssued = true) : (upperGovernmentActs || relevantAgencyActs) = true := by
  cases obstructsReport <;> cases upperGovernmentActs <;> cases relevantAgencyActs <;> cases criticismIssued <;> simp_all [animalObstructedReportCorrection]

example : animalObstructedReportCorrection true true true true = true := by decide
example : animalObstructedReportCorrection true true true false = false := by decide
```

</details>

### [天津市区人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5)

索引公布日 2022-07-27，施行日 2022-07-27。

> 第八条　人大街道工委由主任、副主任和委员组成，由区人大常委会任免。人大街道工委主任、副主任不得同时担任国家行政机关、监察机关、审判机关、检察机关的职务。
> 人大街道工委设主任一人，副主任一人。主任不是区人大代表的，应当依法推荐为区人大代表的人选。
> 人大街道工委设委员三至五人，由街道辖区内的区人大代表担任。

[第 8 条 · 第二、三款的组成人数 · 查看 Lean 形式化](天津市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款的组成人数。街道工委设主任、副主任各一人，另设委员三至五人。 -/
def staffingNumbers (directors deputies members : Nat) : Prop :=
  directors = 1 ∧ deputies = 1 ∧ 3 ≤ members ∧ members ≤ 5

theorem staffTotalBounds {directors deputies members : Nat}
    (h : staffingNumbers directors deputies members) :
    5 ≤ directors + deputies + members ∧ directors + deputies + members ≤ 7 := by
  rcases h with ⟨hd, hv, hl, hu⟩
  omega

example : staffingNumbers 1 1 3 := by unfold staffingNumbers; decide
example : ¬ staffingNumbers 1 1 6 := by unfold staffingNumbers; decide
```

</details>

> 第十一条　人大街道工委应当定期召开工委会议。工委会议应当有过半数的人大街道工委组成人员出席。
> 人大街道工委年度工作计划、相关工作报告以及其他重要工作事项，应当经工委会议讨论通过。工委会议讨论通过有关事项，应当经全体组成人员的过半数同意。

[第 11 条 · 会议出席及重要事项表决人数 · 查看 Lean 形式化](天津市区人民代表大会常务委员会街道工作委员会工作条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席及重要事项表决人数。会议须有全体组成人员的过半数出席，相关重要事项须获全体组成人员的过半数同意。 -/
def exceedsHalf (total counted : Nat) : Prop :=
  counted ≤ total ∧ total < 2 * counted

def meetsDiscussionThresholds (total present votesFor : Nat) : Prop :=
  exceedsHalf total present ∧ votesFor ≤ present ∧ exceedsHalf total votesFor

theorem sevenMembersThreeVotes :
    exceedsHalf 7 4 ∧ ¬ meetsDiscussionThresholds 7 4 3 := by
  unfold meetsDiscussionThresholds exceedsHalf
  decide

example : meetsDiscussionThresholds 7 4 4 := by
  unfold meetsDiscussionThresholds exceedsHalf
  decide

example : ¬ meetsDiscussionThresholds 6 3 3 := by
  unfold meetsDiscussionThresholds exceedsHalf
  decide
```

</details>

### [天津市区级以下人民代表大会代表选举实施细则](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d)

索引公布日 2026-03-27，施行日 2026-03-27。

> 第二十条　选举区和乡、民族乡、镇人民代表大会代表，区和乡、民族乡、镇划分为若干选区。
> 选区的划分，要便于选民参加选举活动和选举组织工作，便于代表联系选民，便于选民监督代表。
> 选区的大小，按照每一选区选举一名至三名代表划分。
> 本行政区域内各选区每一代表所代表的人口数应当大体相等。

[第 20 条 · 选区席位数量 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选区席位数量。区和乡、民族乡、镇人大代表选区每区按一至三名划分。 -/
def constituencySeatCount (seats : Nat) : Prop := 1 ≤ seats ∧ seats ≤ 3

theorem twoConstituenciesSeatBounds (first second : Nat)
    (hFirst : constituencySeatCount first) (hSecond : constituencySeatCount second) :
    2 ≤ first + second ∧ first + second ≤ 6 := by
  unfold constituencySeatCount at hFirst hSecond
  omega

example : constituencySeatCount 3 := by unfold constituencySeatCount; decide
example : ¬ constituencySeatCount 4 := by unfold constituencySeatCount; decide
```

</details>

> 第二十八条　不能行使选举权利的精神病患者和其他无行为能力的人员，在征得其监护人同意或者取得医院证明后，经选举委员会确认，不列入选民名单。

[第 28 条 · 选民资格认定程序 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选民资格认定程序。不能行使权利的所列人员在监护人同意或有医院证明并经选举委员会确认后不列选民名单 -/
def tianjinVoterExcluded (coveredIncapacity unableToExercise guardianConsent certificate committeeConfirmed : Bool) : Bool :=
  coveredIncapacity && unableToExercise && (guardianConsent || certificate) && committeeConfirmed

theorem voterCapacityExclusionBoundary : tianjinVoterExcluded true true true false true = true := by decide

example : tianjinVoterExcluded true true false true true = true := by decide
example : tianjinVoterExcluded true true true false false = false := by decide
```

</details>

> 第三十二条　区和乡、民族乡、镇人民代表大会代表候选人按选区提名产生。

[第 32 条 · 按选区提名代表候选人 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按选区提名代表候选人。区和乡镇民族乡人大代表候选人按选区产生 -/
def nominatedInConstituency (coveredCongress localConstituencyNomination : Bool) : Bool :=
  coveredCongress && localConstituencyNomination

theorem districtNominationBoundary : nominatedInConstituency true true = true := by decide

example : nominatedInConstituency true true = true := by decide
example : nominatedInConstituency true false = false := by decide
```

</details>

> 第三十六条　正式代表候选人名额应当比应选代表名额多三分之一至一倍。

[第 36 条 · 差额候选人数 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 差额候选人数。以正数应选名额为基数，正式候选人数须达到应选名额的 4/3 至 2 倍，以下限的交叉乘法避免整数除法截断。 -/
def candidateCountInRange (seats candidates : Nat) : Prop :=
  0 < seats ∧ 4 * seats ≤ 3 * candidates ∧ candidates ≤ 2 * seats

theorem twoSeatsCandidateCounts (candidates : Nat) :
    candidateCountInRange 2 candidates ↔ candidates = 3 ∨ candidates = 4 := by
  unfold candidateCountInRange
  omega

example : candidateCountInRange 3 4 := by unfold candidateCountInRange; decide
example : ¬ candidateCountInRange 2 2 := by unfold candidateCountInRange; decide
```

</details>

> 第三十七条　选举委员会将代表候选人名单交各该选区的选民小组讨论、协商，确定正式代表候选人名单。如果所提候选人的人数超过本实施细则规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。

[第 37 条 · 超最高差额时的名单确定 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超最高差额时的名单确定。超出最高差额时先由选民小组讨论、协商。能形成较为一致意见的，按较多数选民意见确定，否则按预选得票顺序确定。 -/
inductive ExcessListBasis where
  | opinionOfGreaterNumber
  | primaryVoteRanking
  deriving DecidableEq

def excessNominationBasis (seats nominees : Nat) (substantialAgreement : Bool) :
    Option ExcessListBasis :=
  if 2 * seats < nominees then
    some (if substantialAgreement then .opinionOfGreaterNumber else .primaryVoteRanking)
  else
    none

theorem unresolvedExcessUsesPrimaryRanking (seats nominees : Nat)
    (exceeds : 2 * seats < nominees) :
    excessNominationBasis seats nominees false = some .primaryVoteRanking := by
  simp [excessNominationBasis, exceeds]

example : excessNominationBasis 3 7 true = some .opinionOfGreaterNumber := by decide
example : excessNominationBasis 3 6 false ≠ some .primaryVoteRanking := by decide
```

</details>

> 第三十九条　推荐代表候选人的政党、人民团体和选民，可以在选民小组会议上介绍所推荐的代表候选人的情况，但是在选举日必须停止对代表候选人的介绍。

[第 39 条 · 选举日停止介绍候选人 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举日停止介绍候选人。推荐者可在选民小组会议介绍其候选人，选举日停止 -/
def candidateIntroductionAllowed (authorizedRecommender voterGroupMeeting electionDay : Bool) : Bool :=
  authorizedRecommender && voterGroupMeeting && !electionDay

theorem candidateIntroductionStopBoundary : candidateIntroductionAllowed true true false = true ∧ candidateIntroductionAllowed true true true = false := by decide

example : candidateIntroductionAllowed true true false = true := by decide
example : candidateIntroductionAllowed false true false = false := by decide
```

</details>

> 第四十三条　选举投票的时间为一至五日。

[第 43 条 · 选举投票期日数 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举投票期日数。选举投票时间一至五日 -/
def electionVotingLengthAllowed (days : Nat) : Bool :=
  decide (1 ≤ days ∧ days ≤ 5)

theorem votingPeriodDaysBoundary : electionVotingLengthAllowed 1 = true ∧ electionVotingLengthAllowed 5 = true ∧ electionVotingLengthAllowed 6 = false := by decide

example : electionVotingLengthAllowed 3 = true := by decide
example : electionVotingLengthAllowed 0 = false := by decide
```

</details>

> 第五十五条　区和乡、民族乡、镇的人民代表大会代表在任期内因故出缺的，由原选区补选。

[第 55 条 · 代表出缺后的补选选区 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表出缺后的补选选区。列明各级代表任内出缺由原选区补选 -/
def constituencyHoldsByElection (coveredDeputy vacantDuringTerm originalConstituency : Bool) : Bool :=
  coveredDeputy && vacantDuringTerm && originalConstituency

theorem constituencyByElectionBoundary : constituencyHoldsByElection true true true = true := by decide

example : constituencyHoldsByElection true true true = true := by decide
example : constituencyHoldsByElection true true false = false := by decide
```

</details>

> 第六十条　补选的代表的任期到本届人民代表大会任期届满时止。

[第 60 条 · 补选代表任期截止 · 查看 Lean 形式化](天津市区级以下人民代表大会代表选举实施细则.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补选代表任期截止。补选代表任期至当前人大任期届满为止，以时点序号检验起止 -/
def byElectionMandateActive (wonByElection : Bool) (electedAt currentTime congressTermEnds : Nat) : Bool :=
  wonByElection && decide (electedAt ≤ currentTime ∧ currentTime < congressTermEnds)

theorem byElectionTermExpiryBoundary : byElectionMandateActive true 10 19 20 = true ∧ byElectionMandateActive true 10 20 20 = false := by decide

example : byElectionMandateActive true 10 10 20 = true := by decide
example : byElectionMandateActive true 10 9 20 = false := by decide
```

</details>

### [天津市医疗纠纷处置条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe)

索引公布日 2014-11-28。

> 第三十条　医务人员在执业活动中和人民调解员在调解过程中，其人格尊严、人身安全不受侵犯。

[第 30 条 · 执业和调解中的人格与人身权益 · 查看 Lean 形式化](天津市医疗纠纷处置条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执业和调解中的人格与人身权益。医务人员执业及人民调解员调解中人格尊严、人身安全不受侵害 -/
def medicalDisputeDignityRights (medicalProfessionalPracticing peopleMediatorMediating personalDignity personalSafety : Bool) : Bool :=
  (medicalProfessionalPracticing || peopleMediatorMediating) && (personalDignity || personalSafety)

theorem medicalDisputeDignityRightsBoundary :
    medicalDisputeDignityRights true true true true = true ∧ medicalDisputeDignityRights true true false false = false := by decide

example : medicalDisputeDignityRights true true true true = true := by decide
example : medicalDisputeDignityRights true true false false = false := by decide
```

</details>

### [天津市医院安全秩序管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7)

索引公布日 2017-01-09，施行日 2017-03-01。

> 第十一条　医院应当按照有关规定和标准配备必要的安全防护设备及监控报警设施，保证其正常运转，医院内各主要出入口、主要通道、重点区域、重点部门监控视频全覆盖。
> 医院应当设置安全监控中心。三级医院和有条件的二级医院的安全监控中心应当设置应急报警装置并与公安机关联网。

[第 11 条 · 医院安全管理义务 · 查看 Lean 形式化](天津市医院安全秩序管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医院安全管理义务。医院依规定配备必要安全设施并设置安全监控制度，保障相关管理有效 -/
def hospitalSafetyGovernanceCompliance (hospital safetyProvisionCompliant safetyAdministrationEstablished operationalCompliance : Bool) : Bool :=
  hospital && safetyProvisionCompliant && safetyAdministrationEstablished && operationalCompliance

theorem hospitalSafetyGovernanceComplianceBoundary :
    hospitalSafetyGovernanceCompliance true true true true = true ∧ hospitalSafetyGovernanceCompliance true true true false = false := by decide

example : hospitalSafetyGovernanceCompliance true true true true = true := by decide
example : hospitalSafetyGovernanceCompliance true true true false = false := by decide
```

</details>

> 第十七条　医院应当在显要位置设置就医流程指导图和导诊标识，提供导诊服务，方便患者就诊。当候诊患者过多、等候时间过长时，医院应当采取措施及时疏导。

[第 17 条 · 末句所列候诊疏导义务 · 查看 Lean 形式化](天津市医院安全秩序管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末句所列候诊疏导义务。医院在候诊患者过多且等候时间过长时，应当采取措施及时疏导。两个条件的事实判断均作为输入。 -/
def waitingAreaGuidanceRequired (tooManyWaiting waitTooLong : Bool) : Bool :=
  tooManyWaiting && waitTooLong

theorem waitingTimeConditionIsNecessary (tooManyWaiting : Bool) :
    waitingAreaGuidanceRequired tooManyWaiting false = false := by
  cases tooManyWaiting <;> decide

example : waitingAreaGuidanceRequired true true = true := by decide
example : waitingAreaGuidanceRequired false true = false := by decide
example : waitingAreaGuidanceRequired true false = false := by decide
```

</details>

### [天津市司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e)

索引公布日 2019-09-27，施行日 2019-11-01。

> 第十四条　司法鉴定人和司法鉴定机构变更登记事项，应当由司法鉴定机构向市司法行政部门提出变更登记申请，市司法行政部门按照有关规定审核办理。

[第 14 条 · 变更登记申请和审核 · 查看 Lean 形式化](天津市司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更登记申请和审核。司法鉴定人或司法鉴定机构的登记事项变更均由司法鉴定机构向市司法行政部门申请，由市司法行政部门依规审核办理。 -/
inductive RegistrationActor where
  | examiner
  | institution
  | municipalJusticeDepartment
  | districtJusticeDepartment
  deriving DecidableEq

def registrationChangeRoute (applicant recipient reviewer : RegistrationActor) : Prop :=
  applicant = .institution ∧ recipient = .municipalJusticeDepartment ∧
    reviewer = .municipalJusticeDepartment

theorem examinerCannotApplyDirectly (recipient reviewer : RegistrationActor) :
    ¬ registrationChangeRoute .examiner recipient reviewer := by
  simp [registrationChangeRoute]

example : registrationChangeRoute .institution .municipalJusticeDepartment
    .municipalJusticeDepartment := by unfold registrationChangeRoute; decide
example : ¬ registrationChangeRoute .institution .districtJusticeDepartment
    .districtJusticeDepartment := by unfold registrationChangeRoute; decide
```

</details>

> 第四十条　司法鉴定人或者司法鉴定机构有下列情形之一的，由市司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记：
> （一）因严重不负责任给当事人合法权益造成重大损失的；
> （二）提供虚假证明文件或者采取其他欺诈手段，骗取登记的；
> （三）经人民法院依法通知，拒绝出庭作证的；
> （四）法律、行政法规规定的其他情形。
> 司法鉴定人故意作虚假鉴定，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依照前款规定处罚。

[第 40 条 · 第一款所列情形的行政处罚 · 查看 Lean 形式化](天津市司法鉴定管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列情形的行政处罚。将第一款所列任一情形成立作为输入，情节严重时撤销登记，其余情形停业三个月以上一年以下。 -/
inductive FirstParagraphSanction where
  | suspend (months : Nat)
  | revokeRegistration
  deriving DecidableEq

def firstParagraphSanctionFits (listedGround serious : Bool)
    (sanction : FirstParagraphSanction) : Prop :=
  listedGround = true ∧
    match sanction with
    | .suspend months => serious = false ∧ 3 ≤ months ∧ months ≤ 12
    | .revokeRegistration => serious = true

theorem ordinarySuspensionMonthBounds (months : Nat) (listedGround : Bool)
    (h : firstParagraphSanctionFits listedGround false (.suspend months)) :
    3 ≤ months ∧ months ≤ 12 :=
  h.2.2

example : firstParagraphSanctionFits true false (.suspend 12) := by
  unfold firstParagraphSanctionFits
  decide
example : ¬ firstParagraphSanctionFits true true (.suspend 3) := by
  unfold firstParagraphSanctionFits
  decide
example : firstParagraphSanctionFits true true .revokeRegistration := by
  unfold firstParagraphSanctionFits
  decide
```

</details>

### [天津市国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef)

索引公布日 1991-01-29。

> 第一条　为增强公民的国防观念，振奋民族精神，促进国防建设、经济建设和社会主义精神文明建设，根据宪法、法律的有关规定，结合本市实际情况，制定本条例。

[第 1 条 · 国防教育立法目的 · 查看 Lean 形式化](天津市国防教育条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国防教育立法目的。依宪法法律并结合本市实际，增强公民国防观念及促进国防经济精神文明建设 -/
def civilDefenseEducationLegislativeGoals (constitutionalAndStatutoryBasis reflectsLocalCircumstances strengthensCitizenAwareness promotesPublicDevelopment : Bool) : Bool :=
  constitutionalAndStatutoryBasis && reflectsLocalCircumstances && strengthensCitizenAwareness && promotesPublicDevelopment

theorem civilDefenseEducationLegislativeGoalsBoundary :
    civilDefenseEducationLegislativeGoals true true true true = true ∧ civilDefenseEducationLegislativeGoals true true true false = false := by decide

example : civilDefenseEducationLegislativeGoals true true true true = true := by decide
example : civilDefenseEducationLegislativeGoals true true true false = false := by decide
```

</details>

> 第二条　本条例所称国防教育，是指对公民进行以爱国主义为核心的国防观念、国防知识和启发公民依法履行保卫祖国以及其他国防义务的教育。

[第 2 条 · 国防教育教育对象和内容 · 查看 Lean 形式化](天津市国防教育条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国防教育教育对象和内容。对公民开展以爱国主义为核心的国防知识观念与依法履行义务教育 -/
def nationalDefenseEducationDefinition (citizenAudience patriotismCentral defenseAwareness defenseKnowledge legalDutyEducation : Bool) : Bool :=
  citizenAudience && patriotismCentral && (defenseAwareness || defenseKnowledge || legalDutyEducation)

theorem nationalDefenseEducationDefinitionBoundary :
    nationalDefenseEducationDefinition true true true true true = true ∧ nationalDefenseEducationDefinition true false true true true = false := by decide

example : nationalDefenseEducationDefinition true true true true true = true := by decide
example : nationalDefenseEducationDefinition true false true true true = false := by decide
```

</details>

> 第三条　国防教育的内容，包括国防理论、国防历史、国防法制、国防常识、军事训练、国防体育和形势教育等。

[第 3 条 · 国防教育的民事教学范围 · 查看 Lean 形式化](天津市国防教育条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国防教育的民事教学范围。包括国防理论历史法制常识和形势等教育 -/
def civilianDefenseEducationSubjects (defenseEducation theory history legalSystem basicKnowledge publicAffairs : Bool) : Bool :=
  defenseEducation && (theory || history || legalSystem || basicKnowledge || publicAffairs)

theorem civilianDefenseEducationSubjectsBoundary :
    civilianDefenseEducationSubjects true true true true true true = true ∧ civilianDefenseEducationSubjects false true true true true true = false := by decide

example : civilianDefenseEducationSubjects true true true true true true = true := by decide
example : civilianDefenseEducationSubjects false true true true true true = false := by decide
```

</details>

> 第六条　本条例适用于本市行政区域的国家机关、武装力量、社会团体、企业事业单位、居民委员会、村民委员会以及年满六周岁以上的公民。

[第 6 条 · 公民的适用范围 · 查看 Lean 形式化](天津市国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民的适用范围。本市行政区域内年满六周岁的公民处于该条规定的适用范围 -/
def article6CitizenCovered (inTianjin : Bool) (ageInYears : Nat) : Prop :=
  inTianjin = true ∧ 6 ≤ ageInYears

theorem fiveYearsOldOutsideScope :
    ¬ article6CitizenCovered true 5 := by
  unfold article6CitizenCovered
  decide

example : article6CitizenCovered true 6 := by
  unfold article6CitizenCovered
  decide

example : ¬ article6CitizenCovered false 18 := by
  unfold article6CitizenCovered
  decide
```

</details>

> 第八条　市和区、县国防教育委员会指定有关部门为其办事机构，负责国防教育的日常工作。

[第 8 条 · 教育委员会日常工作机构 · 查看 Lean 形式化](天津市国防教育条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育委员会日常工作机构。市区县委员会指定有关部门负责日常工作 -/
def defenseEducationCommissionOffice (municipalDistrictOrCountyEducationCommission designatedAgency dailyEducationAdministration : Bool) : Bool :=
  municipalDistrictOrCountyEducationCommission && designatedAgency && dailyEducationAdministration

theorem defenseEducationCommissionOfficeBoundary :
    defenseEducationCommissionOffice true true true = true ∧ defenseEducationCommissionOffice true true false = false := by decide

example : defenseEducationCommissionOffice true true true = true := by decide
example : defenseEducationCommissionOffice true true false = false := by decide
```

</details>

> 第九条　下列人员为接受国防教育的重点对象：
> （一）国家机关、社会团体、企业事业单位的负责人；
> （二）高等学校、高中、中等专业学校、中等技工学校以及职业学校的学生；
> （三）现役军人、民兵、预备役人员。

[第 9 条 · 重点教育对象 · 查看 Lean 形式化](天津市国防教育条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点教育对象。列举单位负责人、所列学校学生及现役民兵预备役为重点对象 -/
def priorityDefenseEducationAudience (institutionalHead listedSchoolStudent activeMilitaryMilitiaOrReservist : Bool) : Bool :=
  institutionalHead || listedSchoolStudent || activeMilitaryMilitiaOrReservist

theorem priorityDefenseEducationAudienceBoundary :
    priorityDefenseEducationAudience true true true = true ∧ priorityDefenseEducationAudience false false false = false := by decide

example : priorityDefenseEducationAudience true true true = true := by decide
example : priorityDefenseEducationAudience false false false = false := by decide
```

</details>

> 第十条　各级国防教育委员会和各部门、各单位，要在每年建军节、春节前后，开展集中性的国防教育活动，并结合征兵工作或者其他工作，开展多种形式的国防教育活动。

[第 10 条 · 集中教育时点及结合安排 · 查看 Lean 形式化](天津市国防教育条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中教育时点及结合安排。各级有关主体在建军节春节前后开展集中教育，并结合相关工作开展多种活动 -/
def defenseEducationSeasonalArrangements (coveredCommissionOrAgencyOrUnit armyDayPeriod springFestivalPeriod concentratedEducation : Bool) : Bool :=
  coveredCommissionOrAgencyOrUnit && (armyDayPeriod || springFestivalPeriod) && concentratedEducation

theorem defenseEducationSeasonalArrangementsBoundary :
    defenseEducationSeasonalArrangements true true true true = true ∧ defenseEducationSeasonalArrangements true true true false = false := by decide

example : defenseEducationSeasonalArrangements true true true true = true := by decide
example : defenseEducationSeasonalArrangements true true true false = false := by decide
```

</details>

> 第十二条　各级各类学校应当把国防教育列入教学计划。高等学校、高中、中等专业学校、中等技工学校以及职业学校，通过开设国防教育课、组织实施军事训练等形式进行国防教育；初中和小学结合教学和课外活动进行国防教育。

[第 12 条 · 学校国防教育教学义务 · 查看 Lean 形式化](天津市国防教育条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校国防教育教学义务。各级各类学校纳入教学计划，中小学依法通过相应课堂和课外方式组织 -/
def schoolDefenseEducationCurriculum (school includedInTeachingPlan listedSecondaryOrHigherSchool primaryOrJuniorHighSchool : Bool) : Bool :=
  school && includedInTeachingPlan && (listedSecondaryOrHigherSchool || primaryOrJuniorHighSchool)

theorem schoolDefenseEducationCurriculumBoundary :
    schoolDefenseEducationCurriculum true true true true = true ∧ schoolDefenseEducationCurriculum true false true true = false := by decide

example : schoolDefenseEducationCurriculum true true true true = true := by decide
example : schoolDefenseEducationCurriculum true false true true = false := by decide
```

</details>

> 第十三条　人民武装部门和预备役部队应当结合军事训练、政治教育和组织整顿等工作，对民兵、预备役人员进行国防教育。

[第 13 条 · 武装部门与预备役部队教育责任 · 查看 Lean 形式化](天津市国防教育条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 武装部门与预备役部队教育责任。人民武装部门和预备役部队对民兵预备役开展国防教育 -/
def militiaReservistEducationResponsibility (armedForcesDepartment reserveUnit militia reserveMember education : Bool) : Bool :=
  (armedForcesDepartment || reserveUnit) && (militia || reserveMember) && education

theorem militiaReservistEducationResponsibilityBoundary :
    militiaReservistEducationResponsibility true true true true true = true ∧ militiaReservistEducationResponsibility true true true true false = false := by decide

example : militiaReservistEducationResponsibility true true true true true = true := by decide
example : militiaReservistEducationResponsibility true true true true false = false := by decide
```

</details>

> 第十五条　新闻、出版、广播、电视和其他文化宣传部门，应当利用报刊和其他出版物、广播、电视、文学艺术等形式以及各种文化场所，做好国防教育工作。

[第 15 条 · 文化宣传部门的教育职责 · 查看 Lean 形式化](天津市国防教育条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化宣传部门的教育职责。新闻出版广播电视等文化宣传部门利用媒体文化场所做好国防教育 -/
def mediaDefensePublicEducation (culturalPublicityBody pressOrPublication broadcasting literaryArts culturalVenue education : Bool) : Bool :=
  culturalPublicityBody && (pressOrPublication || broadcasting || literaryArts || culturalVenue) && education

theorem mediaDefensePublicEducationBoundary :
    mediaDefensePublicEducation true true true true true true = true ∧ mediaDefensePublicEducation true true true true true false = false := by decide

example : mediaDefensePublicEducation true true true true true true = true := by decide
example : mediaDefensePublicEducation true true true true true false = false := by decide
```

</details>

> 第十六条　国防教育的教员从下列人员中选聘：
> （一）各部门、各单位的负责人、离退休人员、政治工作人员以及中等以上学校的教员；
> （二）人民武装人员、复员转业军人和民兵、预备役人员中能够担任国防教育工作的人员；
> （三）现役军人、军事院校的教员。
> 各级国防教育委员会应当采取措施，培养、培训国防教育师资。

[第 16 条 · 国防教育教员的选聘与培养主体 · 查看 Lean 形式化](天津市国防教育条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国防教育教员的选聘与培养主体。教员从列举人员中选聘，各级委员会培养培训师资 -/
def defenseEducationInstructorSelection (defenseEducation listedInstructorPool instructorSelected educationCommission instructorTraining : Bool) : Bool :=
  defenseEducation && ((listedInstructorPool && instructorSelected) || (educationCommission && instructorTraining))

theorem defenseEducationInstructorSelectionBoundary :
    defenseEducationInstructorSelection true true true true true = true ∧ defenseEducationInstructorSelection false true true true true = false := by decide

example : defenseEducationInstructorSelection true true true true true = true := by decide
example : defenseEducationInstructorSelection false true true true true = false := by decide
```

</details>

### [天津市图书报刊管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a)

索引公布日 2016-03-30，施行日 2016-03-30。

> 第二十条　准印证按一种内部资料一证的原则核发，一次性使用有效。

[第 20 条 · 内部资料准印证核发与使用次数 · 查看 Lean 形式化](天津市图书报刊管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部资料准印证核发与使用次数。一种资料一证，且证件仅一次有效 -/
def internalPublicationPermitUse (onePublicationCovered onePermitIssued alreadyUsed : Bool) : Bool :=
  onePublicationCovered && onePermitIssued && !alreadyUsed

theorem internalPublicationPermitUseBoundary :
    internalPublicationPermitUse true true false = true ∧ internalPublicationPermitUse true true true = false := by decide

example : internalPublicationPermitUse true true false = true := by decide
example : internalPublicationPermitUse true true true = false := by decide
```

</details>

### [天津市地下空间规划管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第五十一条　地下空间的范围通过三维空间坐标确定。

[第 51 条 · 地下空间法定坐标维度 · 查看 Lean 形式化](天津市地下空间规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间法定坐标维度。地下空间范围由三维坐标确定，需提供三个维度 -/
def threeDimensionalUndergroundScope (undergroundBounds horizontalCoordinateX horizontalCoordinateY verticalCoordinate : Bool) : Bool :=
  undergroundBounds && horizontalCoordinateX && horizontalCoordinateY && verticalCoordinate

theorem threeDimensionalUndergroundScopeBoundary :
    threeDimensionalUndergroundScope true true true true = true ∧ threeDimensionalUndergroundScope true true true false = false := by decide

example : threeDimensionalUndergroundScope true true true true = true := by decide
example : threeDimensionalUndergroundScope true true true false = false := by decide
```

</details>

### [天津市地名管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0)

索引公布日 2018-12-14，施行日 2019-03-01。

> 第二十条　因自然变化、行政区划调整、城市建设等原因，已不再使用的地名，由市或者区地名主管部门予以注销。

[第 20 条 · 不再使用的地名注销 · 查看 Lean 形式化](天津市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不再使用的地名注销。因自然变化区划调整或城市建设等不再使用的地名由市区主管部门注销 -/
def retiredPlaceNameCancellation (unusedPlaceName naturalChange districtAdjustment construction municipalOrDistrictPlaceNameAuthority : Bool) : Bool :=
  unusedPlaceName && (naturalChange || districtAdjustment || construction) && municipalOrDistrictPlaceNameAuthority

theorem retiredPlaceNameCancellationBoundary :
    retiredPlaceNameCancellation true true true true true = true ∧ retiredPlaceNameCancellation true true true true false = false := by decide

example : retiredPlaceNameCancellation true true true true true = true := by decide
example : retiredPlaceNameCancellation true true true true false = false := by decide
```

</details>

### [天津市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第二十六条　中心城区、环城四区、滨海新区和新城规划范围内的镇、乡和村庄，不再单独编制镇规划、乡规划和村庄规划。
> 镇总体规划确定的镇规划范围内的村庄，不再单独编制村庄规划。

[第 26 条 · 乡镇村规划不单编的区域 · 查看 Lean 形式化](天津市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇村规划不单编的区域。中心城区环城四区滨海新区和新城规划范围内乡镇村不另编，镇总体规划范围内村亦不另编 -/
def separateLocalPlanningOmitted (specifiedHigherPlanningArea villageTownOrTownship village coveredByTownMasterPlan : Bool) : Bool :=
  (specifiedHigherPlanningArea && villageTownOrTownship) || (village && coveredByTownMasterPlan)

theorem separateLocalPlanningOmittedBoundary :
    separateLocalPlanningOmitted true true true true = true ∧ separateLocalPlanningOmitted true false true false = false := by decide

example : separateLocalPlanningOmitted true true true true = true := by decide
example : separateLocalPlanningOmitted true false true false = false := by decide
```

</details>

### [天津市城市供水用水条例](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第五十二条　新建、改建、扩建的城市供水管道，在投入使用或者与城市供水管网系统连接前，必须进行清洗消毒，经具有相应资质的检测机构进行水质检测合格后，方可投入使用。

[第 52 条 · 新改扩建管道投入使用的前置条件 · 查看 Lean 形式化](天津市城市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新改扩建管道投入使用的前置条件。在投用或接通管网前完成法定准备且由有资格检测机构水质检测合格后投用 -/
def newSupplyPipeAdmission (newAlteredOrExpandedUrbanWaterPipe statutoryPreparationsComplete qualifiedTestingAgency passedWaterTest : Bool) : Bool :=
  newAlteredOrExpandedUrbanWaterPipe && statutoryPreparationsComplete && qualifiedTestingAgency && passedWaterTest

theorem newSupplyPipeAdmissionBoundary :
    newSupplyPipeAdmission true true true true = true ∧ newSupplyPipeAdmission true true true false = false := by decide

example : newSupplyPipeAdmission true true true true = true := by decide
example : newSupplyPipeAdmission true true true false = false := by decide
```

</details>

### [天津市城市道路管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第十一条　城市道路建设资金采取政府和社会投资、国内外贷款、国有土地使用权有偿出让、发行债券等多种渠道筹措。

[第 11 条 · 城市道路筹资渠道 · 查看 Lean 形式化](天津市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路筹资渠道。城市道路建设资金可经投资、贷款、土地使用权有偿出让、债券等筹集 -/
def urbanRoadFundingChannels (urbanRoadConstruction governmentOrSocialInvestment loan paidLandUseGrant bond : Bool) : Bool :=
  urbanRoadConstruction && (governmentOrSocialInvestment || loan || paidLandUseGrant || bond)

theorem urbanRoadFundingChannelsBoundary :
    urbanRoadFundingChannels true true true true true = true ∧ urbanRoadFundingChannels false true true true true = false := by decide

example : urbanRoadFundingChannels true true true true true = true := by decide
example : urbanRoadFundingChannels false true true true true = false := by decide
```

</details>

> 第二十一条　城市道路管理部门设置监察管理队伍，依法行使道路设施、桥梁设施管理职能。

[第 21 条 · 道路管理部门的监察职责 · 查看 Lean 形式化](天津市城市道路管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路管理部门的监察职责。设置监察队伍并依法履行道路桥梁设施管理 -/
def urbanRoadInspectionMandate (urbanRoadAuthority inspectorateEstablished roadFacility bridgeFacility lawfulManagement : Bool) : Bool :=
  urbanRoadAuthority && inspectorateEstablished && (roadFacility || bridgeFacility) && lawfulManagement

theorem urbanRoadInspectionMandateBoundary :
    urbanRoadInspectionMandate true true true true true = true ∧ urbanRoadInspectionMandate true true true true false = false := by decide

example : urbanRoadInspectionMandate true true true true true = true := by decide
example : urbanRoadInspectionMandate true true true true false = false := by decide
```

</details>

### [天津市城镇企业职工养老保险条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第十二条　用人单位在办理工商登记注册手续之日起三十日内，必须向养老保险基金经办机构办理养老保险登记，并按照规定缴纳基本养老保险费。用人单位终止或者变更与养老保险有关事项时，应当在终止或者变更之日起三十日内，向原受理登记的养老保险基金经办机构办理注销或者变更手续。
> 用人单位与职工建立或者终止劳动关系时，应当及时向养老保险基金经办机构办理职工增减登记。

[第 12 条 · 第十二条第一款登记时限 · 查看 Lean 形式化](天津市城镇企业职工养老保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第一款登记时限。工商登记后办理初始登记，终止或变更有关事项后向原受理机构办理相应手续，均适用三十日界限。 -/
inductive RegistrationEvent where
  | initial
  | termination
  | change

def registrationComplies (event : RegistrationEvent) (elapsedDays : Nat)
    (filedWithInsuranceAgency filedWithOriginalAgency : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && filedWithInsuranceAgency &&
    (match event with
     | .initial => true
     | .termination | .change => filedWithOriginalAgency)

theorem day_thirty_requires_original_agency (event : RegistrationEvent)
    (h : event ≠ .initial) (atAgency : Bool) :
    registrationComplies event 30 atAgency false = false := by
  cases event <;> simp_all [registrationComplies]

example : registrationComplies .initial 30 true false = true := by decide
example : registrationComplies .change 30 true false = false := by decide
example : registrationComplies .termination 31 true true = false := by decide
```

</details>

> 第十六条　基本养老保险个人账户储存额，每年参考银行同期城乡居民储蓄存款利率计算利息。

[第 16 条 · 个人养老账户计息参照 · 查看 Lean 形式化](天津市城镇企业职工养老保险条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人养老账户计息参照。每年参照同期城乡居民银行储蓄利率计算 -/
def pensionAccountAnnualInterest (basicPensionPersonalBalance annualAccrual contemporaneousResidentSavingsRateReference : Bool) : Bool :=
  basicPensionPersonalBalance && annualAccrual && contemporaneousResidentSavingsRateReference

theorem pensionAccountAnnualInterestBoundary :
    pensionAccountAnnualInterest true true true = true ∧ pensionAccountAnnualInterest true true false = false := by decide

example : pensionAccountAnnualInterest true true true = true := by decide
example : pensionAccountAnnualInterest true true false = false := by decide
```

</details>

### [天津市基因和细胞产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681)

索引公布日 2023-07-27，施行日 2023-09-01。

> 第一条　为了促进基因和细胞技术及产品在医学上的研究、应用和产业化，推动医疗卫生事业和健康产业高质量发展，满足人民群众对健康的需求，根据有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。推动医疗卫生事业与健康产业高质量发展并满足群众健康需求 -/
def geneIndustryLegislativePurposes (advancesHealthServices advancesHealthIndustry addressesPublicNeeds: Bool) : Bool :=
  advancesHealthServices && advancesHealthIndustry && addressesPublicNeeds

theorem geneIndustryLegislativePurposesRequires1 (advancesHealthServices advancesHealthIndustry addressesPublicNeeds: Bool)
    (h : geneIndustryLegislativePurposes advancesHealthServices advancesHealthIndustry addressesPublicNeeds = true) : (addressesPublicNeeds) = true := by
  cases advancesHealthServices <;> cases advancesHealthIndustry <;> cases addressesPublicNeeds <;> simp_all [geneIndustryLegislativePurposes]

example : geneIndustryLegislativePurposes true true true = true := by decide
example : geneIndustryLegislativePurposes true true false = false := by decide
```

</details>

> 第五条　市发展改革、科技、工业和信息化、卫生健康、市场监管、人力资源和社会保障、药品监管、知识产权等部门应当按照各自职责采取有力措施，做好促进基因和细胞产业发展的相关工作。
> 中国（天津）自由贸易试验区管理委员会以及天津经济技术开发区、天津港保税区、天津国家自主创新示范区的管理机构，按照国家有关规定制定和实施本区域促进基因和细胞产业发展的相关措施。

[第 5 条 · 区域管理机构职责 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域管理机构职责。所列区域管理机构依国家规定制定并实施辖区促进措施 -/
def geneZonePolicyAdministration (observesNationalRules adoptsLocalMeasures implementsLocalMeasures: Bool) : Bool :=
  observesNationalRules && adoptsLocalMeasures && implementsLocalMeasures

theorem geneZonePolicyAdministrationRequires5 (observesNationalRules adoptsLocalMeasures implementsLocalMeasures: Bool)
    (h : geneZonePolicyAdministration observesNationalRules adoptsLocalMeasures implementsLocalMeasures = true) : (implementsLocalMeasures) = true := by
  cases observesNationalRules <;> cases adoptsLocalMeasures <;> cases implementsLocalMeasures <;> simp_all [geneZonePolicyAdministration]

example : geneZonePolicyAdministration true true true = true := by decide
example : geneZonePolicyAdministration true true false = false := by decide
```

</details>

> 第六条　市和区卫生健康、药品监管、科技、市场监管等部门按照各自职责和分类（级）管理权限，对基因和细胞技术及产品的研发、生产和服务进行监督管理。

[第 6 条 · 监管权限 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管权限。市区有关部门按职责及分类分级管理权限开展监管 -/
def geneAdministrativeScope (withinDepartmentsDuties withinClassifiedAuthority: Bool) : Bool :=
  withinDepartmentsDuties && withinClassifiedAuthority

theorem geneAdministrativeScopeRequires6 (withinDepartmentsDuties withinClassifiedAuthority: Bool)
    (h : geneAdministrativeScope withinDepartmentsDuties withinClassifiedAuthority = true) : (withinClassifiedAuthority) = true := by
  cases withinDepartmentsDuties <;> cases withinClassifiedAuthority <;> simp_all [geneAdministrativeScope]

example : geneAdministrativeScope true true = true := by decide
example : geneAdministrativeScope true false = false := by decide
```

</details>

> 第七条　从事基因和细胞技术及产品研发、生产和服务的单位，应当对本单位基因和细胞技术及产品研发、生产和服务的安全负责，采取符合规定的生物安全风险防控措施，制定生物安全培训、跟踪检查、定期报告等工作制度，强化全过程管理。
> 从事基因和细胞技术及产品的研发、生产和服务涉及人类遗传资源的，应当遵守法律、行政法规的规定。

[第 7 条 · 单位内部管理制度 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部管理制度。有关单位建立培训、跟踪检查及定期报告制度 -/
def geneOrganisationGovernance (hasTrainingSystem hasFollowupInspectionSystem hasPeriodicReports: Bool) : Bool :=
  hasTrainingSystem && hasFollowupInspectionSystem && hasPeriodicReports

theorem geneOrganisationGovernanceRequires7 (hasTrainingSystem hasFollowupInspectionSystem hasPeriodicReports: Bool)
    (h : geneOrganisationGovernance hasTrainingSystem hasFollowupInspectionSystem hasPeriodicReports = true) : (hasPeriodicReports) = true := by
  cases hasTrainingSystem <;> cases hasFollowupInspectionSystem <;> cases hasPeriodicReports <;> simp_all [geneOrganisationGovernance]

example : geneOrganisationGovernance true true true = true := by decide
example : geneOrganisationGovernance true true false = false := by decide
```

</details>

> 第八条　本市统筹整合优势资源，完善政产学研医协同创新体系，鼓励社会力量投入基因和细胞领域的创新和产业发展，支持强强联合，促进产业集聚，推动形成上下游协同发展的产业链。

[第 8 条 · 产业协同政策 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业协同政策。统筹优势资源、完善协同创新体系并推动上下游协同 -/
def geneInnovationCoordination (coordinatesResources improvesInnovationCollaboration promotesSupplyChainCooperation: Bool) : Bool :=
  coordinatesResources && improvesInnovationCollaboration && promotesSupplyChainCooperation

theorem geneInnovationCoordinationRequires8 (coordinatesResources improvesInnovationCollaboration promotesSupplyChainCooperation: Bool)
    (h : geneInnovationCoordination coordinatesResources improvesInnovationCollaboration promotesSupplyChainCooperation = true) : (promotesSupplyChainCooperation) = true := by
  cases coordinatesResources <;> cases improvesInnovationCollaboration <;> cases promotesSupplyChainCooperation <;> simp_all [geneInnovationCoordination]

example : geneInnovationCoordination true true true = true := by decide
example : geneInnovationCoordination true true false = false := by decide
```

</details>

> 第九条　本市支持和推动基因和细胞产业的国际国内合作，支持以多种形式开展科技研发和产业发展交流，鼓励参与相关规则研究和制定，促进产业创新发展。

[第 9 条 · 产业合作与交流 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业合作与交流。支持国内外产业合作，并以多种形式支持交流 -/
def geneIndustryCooperationPolicy (supportsDomesticCooperation supportsInternationalCooperation supportsMultipleExchangeFormats: Bool) : Bool :=
  supportsDomesticCooperation && supportsInternationalCooperation && supportsMultipleExchangeFormats

theorem geneIndustryCooperationPolicyRequires9 (supportsDomesticCooperation supportsInternationalCooperation supportsMultipleExchangeFormats: Bool)
    (h : geneIndustryCooperationPolicy supportsDomesticCooperation supportsInternationalCooperation supportsMultipleExchangeFormats = true) : (supportsDomesticCooperation && supportsInternationalCooperation) = true := by
  cases supportsDomesticCooperation <;> cases supportsInternationalCooperation <;> cases supportsMultipleExchangeFormats <;> simp_all [geneIndustryCooperationPolicy]

example : geneIndustryCooperationPolicy true true true = true := by decide
example : geneIndustryCooperationPolicy true true false = false := by decide
```

</details>

> 第十一条　开展细胞采集和储存业务的单位，应当建立符合国家规定的管理制度、质量控制体系和标准操作规程，配备符合规定的人员、场所、设施、设备和仪器，制定相应的应急处理预案。
> 开展细胞采集和储存业务，应当严格执行符合规定的技术操作规程和管理制度。

[第 11 条 · 采集储存单位制度建设 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采集储存单位制度建设。开展相关业务的单位应有符合国家规定的管理制度和质量控制体系 -/
def cellServiceGovernance (nationallyCompliantManagement nationallyCompliantQualitySystem: Bool) : Bool :=
  nationallyCompliantManagement && nationallyCompliantQualitySystem

theorem cellServiceGovernanceRequires11 (nationallyCompliantManagement nationallyCompliantQualitySystem: Bool)
    (h : cellServiceGovernance nationallyCompliantManagement nationallyCompliantQualitySystem = true) : (nationallyCompliantQualitySystem) = true := by
  cases nationallyCompliantManagement <;> cases nationallyCompliantQualitySystem <;> simp_all [cellServiceGovernance]

example : cellServiceGovernance true true = true := by decide
example : cellServiceGovernance true false = false := by decide
```

</details>

> 第十三条　本市支持标准化、规范化的细胞储存平台和大数据建设，为开展相关研究、开发活动提供支持和服务。
> 鼓励企业、科研机构、高等学校、医疗机构根据自身条件和研发活动需要开展细胞保藏工作，并为其他单位开展相关研发活动提供便利。

[第 13 条 · 公共支持目标 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共支持目标。本市支持标准化规范化平台和大数据建设 -/
def cellStorageSupportPolicy (supportsStandardisedPlatform supportsDataDevelopment: Bool) : Bool :=
  supportsStandardisedPlatform && supportsDataDevelopment

theorem cellStorageSupportPolicyRequires13 (supportsStandardisedPlatform supportsDataDevelopment: Bool)
    (h : cellStorageSupportPolicy supportsStandardisedPlatform supportsDataDevelopment = true) : (supportsStandardisedPlatform) = true := by
  cases supportsStandardisedPlatform <;> cases supportsDataDevelopment <;> simp_all [cellStorageSupportPolicy]

example : cellStorageSupportPolicy true true = true := by decide
example : cellStorageSupportPolicy true false = false := by decide
```

</details>

> 第十五条　本市支持开展基因和细胞领域的基础研究，鼓励企业、科研机构、高等学校、医疗机构以及科研人员加强基因和细胞领域重大原创性研究和前沿交叉研究。

[第 15 条 · 支持与鼓励的政策内容 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持与鼓励的政策内容。支持基础研究并鼓励原创和交叉研究 -/
def geneResearchSupportScope (supportsBasicResearch encouragesOriginalResearch encouragesInterdisciplinaryResearch: Bool) : Bool :=
  supportsBasicResearch && encouragesOriginalResearch && encouragesInterdisciplinaryResearch

theorem geneResearchSupportScopeRequires15 (supportsBasicResearch encouragesOriginalResearch encouragesInterdisciplinaryResearch: Bool)
    (h : geneResearchSupportScope supportsBasicResearch encouragesOriginalResearch encouragesInterdisciplinaryResearch = true) : (supportsBasicResearch) = true := by
  cases supportsBasicResearch <;> cases encouragesOriginalResearch <;> cases encouragesInterdisciplinaryResearch <;> simp_all [geneResearchSupportScope]

example : geneResearchSupportScope true true true = true := by decide
example : geneResearchSupportScope true true false = false := by decide
```

</details>

> 第十七条　本市支持开展基因和细胞领域的应用研究。引导和鼓励产学研医合作开展以注册药品、医疗器械为目的的基因和细胞产品的临床试验。

[第 17 条 · 应用研究政策 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应用研究政策。支持应用研究并引导鼓励产学研医合作开展面向注册的临床试验 -/
def geneClinicalCollaborationPolicy (supportsAppliedResearch encouragesRegistrationCollaboration: Bool) : Bool :=
  supportsAppliedResearch && encouragesRegistrationCollaboration

theorem geneClinicalCollaborationPolicyRequires17 (supportsAppliedResearch encouragesRegistrationCollaboration: Bool)
    (h : geneClinicalCollaborationPolicy supportsAppliedResearch encouragesRegistrationCollaboration = true) : (supportsAppliedResearch) = true := by
  cases supportsAppliedResearch <;> cases encouragesRegistrationCollaboration <;> simp_all [geneClinicalCollaborationPolicy]

example : geneClinicalCollaborationPolicy true true = true := by decide
example : geneClinicalCollaborationPolicy true false = false := by decide
```

</details>

> 第十八条　基因和细胞技术及产品的临床研究、临床试验，应当在三级医疗机构开展；国家另有规定的，从其规定。
> 市卫生健康、药品监管部门应当按照国家卫生健康、药品监管部门的要求，支持本市医疗机构申报备案，推动本市符合条件的医疗机构成为基因和细胞技术及产品的临床研究、临床试验的机构。
> 支持符合条件的医疗机构开展基因和细胞技术及产品的临床研究、临床试验。

[第 18 条 · 临床机构等级 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床机构等级。一般规则下为三级医疗机构，国家另有规定时须符合其规定 -/
def geneClinicalInstitutionRequirement (nationalException appliesNationalException tertiaryMedicalInstitution: Bool) : Bool :=
  (nationalException && appliesNationalException) || (!nationalException && tertiaryMedicalInstitution)

theorem geneClinicalInstitutionRequirementRequires18 (nationalException appliesNationalException tertiaryMedicalInstitution: Bool)
    (h : geneClinicalInstitutionRequirement nationalException appliesNationalException tertiaryMedicalInstitution = true) : (nationalException || tertiaryMedicalInstitution) = true := by
  cases nationalException <;> cases appliesNationalException <;> cases tertiaryMedicalInstitution <;> simp_all [geneClinicalInstitutionRequirement]

example : geneClinicalInstitutionRequirement true true true = true := by decide
example : geneClinicalInstitutionRequirement true false true = false := by decide
```

</details>

> 第十九条　开展基因和细胞技术及产品的临床研究、临床试验，应当事先按照国家和本市有关规定开展学术、伦理审查，严格执行符合规定的操作规程和管理制度，实行全过程质量管理和风险管控。
> 医疗机构主要负责人应当对相关的临床研究、临床试验工作全面负责。

[第 19 条 · 临床项目事前审查 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床项目事前审查。开展前按规定同时进行学术和伦理审查 -/
def genePriorClinicalReview (priorAcademicReview priorEthicsReview inAccordanceWithRules: Bool) : Bool :=
  priorAcademicReview && priorEthicsReview && inAccordanceWithRules

theorem genePriorClinicalReviewRequires19 (priorAcademicReview priorEthicsReview inAccordanceWithRules: Bool)
    (h : genePriorClinicalReview priorAcademicReview priorEthicsReview inAccordanceWithRules = true) : (priorAcademicReview && priorEthicsReview) = true := by
  cases priorAcademicReview <;> cases priorEthicsReview <;> cases inAccordanceWithRules <;> simp_all [genePriorClinicalReview]

example : genePriorClinicalReview true true true = true := by decide
example : genePriorClinicalReview true true false = false := by decide
```

</details>

> 第二十条　基因和细胞产品的临床试验应当符合国家关于药物、医疗器械临床试验质量管理的有关规定。基因和细胞技术临床研究中的制剂制备应当符合国家有关规定。

[第 20 条 · 试验的国家规范适用 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 试验的国家规范适用。基因和细胞产品临床试验须符合国家药物及医疗器械临床试验质量管理有关规定 -/
def geneTrialExternalQualityCompliance (isTrialOfCoveredProduct satisfiesApplicableNationalTrialQualityRules: Bool) : Bool :=
  isTrialOfCoveredProduct && satisfiesApplicableNationalTrialQualityRules

theorem geneTrialExternalQualityComplianceRequires20 (isTrialOfCoveredProduct satisfiesApplicableNationalTrialQualityRules: Bool)
    (h : geneTrialExternalQualityCompliance isTrialOfCoveredProduct satisfiesApplicableNationalTrialQualityRules = true) : (satisfiesApplicableNationalTrialQualityRules) = true := by
  cases isTrialOfCoveredProduct <;> cases satisfiesApplicableNationalTrialQualityRules <;> simp_all [geneTrialExternalQualityCompliance]

example : geneTrialExternalQualityCompliance true true = true := by decide
example : geneTrialExternalQualityCompliance true false = false := by decide
```

</details>

> 第二十二条　基因和细胞产品临床试验期间，用于防治严重危及生命或者严重影响生存质量的疾病，且尚无有效防治手段或者与现有治疗手段相比有足够证据表明具有明显临床优势的创新药或者改良型新药等，申请人可以按照国家有关规定申请适用突破性治疗药物程序。

[第 22 条 · 特殊程序申请主体与程序 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊程序申请主体与程序。就本条所规定的情形，申请人可按国家有关规定提出突破性程序申请 -/
def geneBreakthroughApplicationSubject (statutoryCase applicationByApplicant followsNationalProcedure: Bool) : Bool :=
  statutoryCase && applicationByApplicant && followsNationalProcedure

theorem geneBreakthroughApplicationSubjectRequires22 (statutoryCase applicationByApplicant followsNationalProcedure: Bool)
    (h : geneBreakthroughApplicationSubject statutoryCase applicationByApplicant followsNationalProcedure = true) : (followsNationalProcedure) = true := by
  cases statutoryCase <;> cases applicationByApplicant <;> cases followsNationalProcedure <;> simp_all [geneBreakthroughApplicationSubject]

example : geneBreakthroughApplicationSubject true true true = true := by decide
example : geneBreakthroughApplicationSubject true true false = false := by decide
```

</details>

> 第二十三条　基因和细胞产品临床试验期间，治疗严重危及生命且尚无有效治疗手段的疾病的药品，临床试验已有数据证实疗效并能预测其临床价值的，可以按照国家有关规定申请附条件批准。

[第 23 条 · 附条件批准的申请 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 附条件批准的申请。属于本条所规定的临床试验情形，可按国家有关规定申请附条件批准 -/
def geneConditionalAuthorisationProcedure (statutoryClinicalTrialCase conditionalApprovalApplication followsNationalProcedure: Bool) : Bool :=
  statutoryClinicalTrialCase && conditionalApprovalApplication && followsNationalProcedure

theorem geneConditionalAuthorisationProcedureRequires23 (statutoryClinicalTrialCase conditionalApprovalApplication followsNationalProcedure: Bool)
    (h : geneConditionalAuthorisationProcedure statutoryClinicalTrialCase conditionalApprovalApplication followsNationalProcedure = true) : (followsNationalProcedure) = true := by
  cases statutoryClinicalTrialCase <;> cases conditionalApprovalApplication <;> cases followsNationalProcedure <;> simp_all [geneConditionalAuthorisationProcedure]

example : geneConditionalAuthorisationProcedure true true true = true := by decide
example : geneConditionalAuthorisationProcedure true true false = false := by decide
```

</details>

> 第二十四条　纳入突破性治疗药物程序或者符合附条件批准的基因和细胞产品，在药品上市许可申请时，可以按照国家有关规定申请适用优先审评审批程序。

[第 24 条 · 优先审评的申请节点 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先审评的申请节点。进入突破性治疗程序或符合附条件批准的产品，在上市许可申请时依法提出优先审评申请 -/
def genePriorityReviewApplication (inBreakthroughProcedure qualifiesConditionalApproval duringMarketingApplication followsNationalProcedure: Bool) : Bool :=
  (inBreakthroughProcedure || qualifiesConditionalApproval) && duringMarketingApplication && followsNationalProcedure

theorem genePriorityReviewApplicationRequires24 (inBreakthroughProcedure qualifiesConditionalApproval duringMarketingApplication followsNationalProcedure: Bool)
    (h : genePriorityReviewApplication inBreakthroughProcedure qualifiesConditionalApproval duringMarketingApplication followsNationalProcedure = true) : (duringMarketingApplication && followsNationalProcedure) = true := by
  cases inBreakthroughProcedure <;> cases qualifiesConditionalApproval <;> cases duringMarketingApplication <;> cases followsNationalProcedure <;> simp_all [genePriorityReviewApplication]

example : genePriorityReviewApplication true true true true = true := by decide
example : genePriorityReviewApplication true true true false = false := by decide
```

</details>

> 第二十五条　对正在开展临床试验的用于治疗严重危及生命且尚无有效治疗手段的疾病的基因和细胞产品，经医学观察可能获益，并且符合伦理原则的，经审查、知情同意后可以在开展临床试验的医疗机构内依法进行拓展性使用，或者开展拓展性临床试验。

[第 25 条 · 审查与知情同意 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L258)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查与知情同意。满足条文其他前提时，依法开展所列活动须经审查和知情同意 -/
def geneExpandedAccessConsent (otherStatutoryCriteria reviewed consentInformed: Bool) : Bool :=
  otherStatutoryCriteria && reviewed && consentInformed

theorem geneExpandedAccessConsentRequires25 (otherStatutoryCriteria reviewed consentInformed: Bool)
    (h : geneExpandedAccessConsent otherStatutoryCriteria reviewed consentInformed = true) : (reviewed && consentInformed) = true := by
  cases otherStatutoryCriteria <;> cases reviewed <;> cases consentInformed <;> simp_all [geneExpandedAccessConsent]

example : geneExpandedAccessConsent true true true = true := by decide
example : geneExpandedAccessConsent true true false = false := by decide
```

</details>

> 第二十六条　市卫生健康、药品监管部门应当按照职责加强对基因和细胞产品拓展性使用和拓展性临床试验的监督管理，保障患者、受试者权益。

[第 26 条 · 市级部门监管理由 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L273)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级部门监管理由。卫生健康、药品监管部门按职责加强监管，并保障患者和受试者权益 -/
def geneExpandedAccessOversight (oversightWithinDuties protectsPatients protectsParticipants: Bool) : Bool :=
  oversightWithinDuties && protectsPatients && protectsParticipants

theorem geneExpandedAccessOversightRequires26 (oversightWithinDuties protectsPatients protectsParticipants: Bool)
    (h : geneExpandedAccessOversight oversightWithinDuties protectsPatients protectsParticipants = true) : (protectsPatients && protectsParticipants) = true := by
  cases oversightWithinDuties <;> cases protectsPatients <;> cases protectsParticipants <;> simp_all [geneExpandedAccessOversight]

example : geneExpandedAccessOversight true true true = true := by decide
example : geneExpandedAccessOversight true true false = false := by decide
```

</details>

> 第二十七条　基因和细胞产品拓展性使用和拓展性临床试验应当符合国家关于药物、医疗器械临床试验质量管理的有关规定。

[第 27 条 · 国家临床试验质量规范适用 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L288)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家临床试验质量规范适用。拓展性使用或拓展性临床试验均应符合所指国家质量管理规定 -/
def geneExpandedExternalTrialQuality (expandedUse expandedTrial followsNationalTrialQualityRules: Bool) : Bool :=
  (expandedUse || expandedTrial) && followsNationalTrialQualityRules

theorem geneExpandedExternalTrialQualityRequires27 (expandedUse expandedTrial followsNationalTrialQualityRules: Bool)
    (h : geneExpandedExternalTrialQuality expandedUse expandedTrial followsNationalTrialQualityRules = true) : (followsNationalTrialQualityRules) = true := by
  cases expandedUse <;> cases expandedTrial <;> cases followsNationalTrialQualityRules <;> simp_all [geneExpandedExternalTrialQuality]

example : geneExpandedExternalTrialQuality true true true = true := by decide
example : geneExpandedExternalTrialQuality true true false = false := by decide
```

</details>

> 第二十九条　基因检测机构在检测样本流转和检测信息传递过程中，应当采取去身份化等必要措施，保障基因信息的安全，保护受检者的隐私权。

[第 29 条 · 受检者隐私权保护 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L303)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受检者隐私权保护。样本流转及信息传递过程中，检测机构有采取必要措施保障信息安全与隐私的义务 -/
def genePersonalDataProtection (duringSampleTransfer duringInformationTransfer requiredSafeguards: Bool) : Bool :=
  (duringSampleTransfer || duringInformationTransfer) && requiredSafeguards

theorem genePersonalDataProtectionRequires29 (duringSampleTransfer duringInformationTransfer requiredSafeguards: Bool)
    (h : genePersonalDataProtection duringSampleTransfer duringInformationTransfer requiredSafeguards = true) : (duringSampleTransfer || duringInformationTransfer) = true := by
  cases duringSampleTransfer <;> cases duringInformationTransfer <;> cases requiredSafeguards <;> simp_all [genePersonalDataProtection]

example : genePersonalDataProtection true true true = true := by decide
example : genePersonalDataProtection true true false = false := by decide
```

</details>

> 第三十二条　支持医疗机构运用基因诊断技术辅助临床诊断。

[第 32 条 · 医疗机构的支持范围 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L318)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗机构的支持范围。本条支持医疗机构将基因诊断用于辅助临床诊断 -/
def geneDiagnosticPolicyScope (medicalInstitution geneDiagnosisUsed clinicalDiagnosticSupport: Bool) : Bool :=
  medicalInstitution && geneDiagnosisUsed && clinicalDiagnosticSupport

theorem geneDiagnosticPolicyScopeRequires32 (medicalInstitution geneDiagnosisUsed clinicalDiagnosticSupport: Bool)
    (h : geneDiagnosticPolicyScope medicalInstitution geneDiagnosisUsed clinicalDiagnosticSupport = true) : (clinicalDiagnosticSupport) = true := by
  cases medicalInstitution <;> cases geneDiagnosisUsed <;> cases clinicalDiagnosticSupport <;> simp_all [geneDiagnosticPolicyScope]

example : geneDiagnosticPolicyScope true true true = true := by decide
example : geneDiagnosticPolicyScope true true false = false := by decide
```

</details>

> 第三十三条　经批准取得药品、医疗器械注册证书后，基因和细胞产品依法上市。

[第 33 条 · 注册证书和上市程序 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L333)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注册证书和上市程序。相关产品取得依法批准的注册证书后才依法上市 -/
def geneProductMarketAuthorisation (approvedRegistrationCertificate certificateBeforeMarketing legallyMarketed: Bool) : Bool :=
  approvedRegistrationCertificate && certificateBeforeMarketing && legallyMarketed

theorem geneProductMarketAuthorisationRequires33 (approvedRegistrationCertificate certificateBeforeMarketing legallyMarketed: Bool)
    (h : geneProductMarketAuthorisation approvedRegistrationCertificate certificateBeforeMarketing legallyMarketed = true) : (certificateBeforeMarketing) = true := by
  cases approvedRegistrationCertificate <;> cases certificateBeforeMarketing <;> cases legallyMarketed <;> simp_all [geneProductMarketAuthorisation]

example : geneProductMarketAuthorisation true true true = true := by decide
example : geneProductMarketAuthorisation true true false = false := by decide
```

</details>

> 第三十九条　市卫生健康、药品监管等部门按照职责组建市级专家委员会和伦理委员会，对基因和细胞技术及产品的临床研究、临床试验、制剂制备、质量控制、监督管理等提供专业支持。

[第 39 条 · 市级委员会设立 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L348)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级委员会设立。有关部门按职责组建市级专家委员会和伦理委员会 -/
def geneExpertAndEthicsCommittees (withinDepartmentDuties establishesCityExpertCommittee establishesCityEthicsCommittee: Bool) : Bool :=
  withinDepartmentDuties && establishesCityExpertCommittee && establishesCityEthicsCommittee

theorem geneExpertAndEthicsCommitteesRequires39 (withinDepartmentDuties establishesCityExpertCommittee establishesCityEthicsCommittee: Bool)
    (h : geneExpertAndEthicsCommittees withinDepartmentDuties establishesCityExpertCommittee establishesCityEthicsCommittee = true) : (establishesCityExpertCommittee && establishesCityEthicsCommittee) = true := by
  cases withinDepartmentDuties <;> cases establishesCityExpertCommittee <;> cases establishesCityEthicsCommittee <;> simp_all [geneExpertAndEthicsCommittees]

example : geneExpertAndEthicsCommittees true true true = true := by decide
example : geneExpertAndEthicsCommittees true true false = false := by decide
```

</details>

> 第四十条　市级专家委员会按照市卫生健康、药品监管等部门对基因和细胞技术及产品研发的日常监管需要，及时了解发展状况和存在问题，提出政策建议，提供技术支撑；根据监管工作需要对机构已备案的基因和细胞研究项目按照国家有关规定进行审查和检查。

[第 40 条 · 已备案项目的行政审查 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L363)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已备案项目的行政审查。专家委员会根据监管工作需要，按照国家规定审查检查已备案项目 -/
def geneFiledResearchProjectReview (oversightRequires reviewOfFiledProject followsNationalRules: Bool) : Bool :=
  oversightRequires && reviewOfFiledProject && followsNationalRules

theorem geneFiledResearchProjectReviewRequires40 (oversightRequires reviewOfFiledProject followsNationalRules: Bool)
    (h : geneFiledResearchProjectReview oversightRequires reviewOfFiledProject followsNationalRules = true) : (reviewOfFiledProject) = true := by
  cases oversightRequires <;> cases reviewOfFiledProject <;> cases followsNationalRules <;> simp_all [geneFiledResearchProjectReview]

example : geneFiledResearchProjectReview true true true = true := by decide
example : geneFiledResearchProjectReview true true false = false := by decide
```

</details>

> 第四十一条　市级伦理委员会针对本市基因和细胞技术及产品研发中的伦理问题进行研究；推动伦理审查规范化；根据监管工作需要对本市医疗机构伦理委员会工作进行检查，提出改进意见；接受本市医疗机构伦理委员会的咨询并提供工作指导；对从事伦理审查工作的人员进行培训。

[第 41 条 · 伦理委员会咨询指导 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L378)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伦理委员会咨询指导。市级伦理委员会接受本市医疗机构伦理委员会咨询并提供工作指导 -/
def geneEthicsOversightConsultation (receivesLocalCommitteeConsultation providesGuidance: Bool) : Bool :=
  receivesLocalCommitteeConsultation && providesGuidance

theorem geneEthicsOversightConsultationRequires41 (receivesLocalCommitteeConsultation providesGuidance: Bool)
    (h : geneEthicsOversightConsultation receivesLocalCommitteeConsultation providesGuidance = true) : (providesGuidance) = true := by
  cases receivesLocalCommitteeConsultation <;> cases providesGuidance <;> simp_all [geneEthicsOversightConsultation]

example : geneEthicsOversightConsultation true true = true := by decide
example : geneEthicsOversightConsultation true false = false := by decide
```

</details>

> 第四十三条　推动建立本市医疗机构伦理委员会协作审查机制，开展多中心临床研究、临床试验协作伦理审查，探索对多中心临床研究、临床试验实行伦理审查结果互认。

[第 43 条 · 多中心伦理协作 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L393)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多中心伦理协作。推动收录的多中心事项开展协作伦理审查，并探索结果互认 -/
def geneMultiCentreEthicsReview (multiCentreResearch multiCentreTrial collaborativeEthicsReview: Bool) : Bool :=
  (multiCentreResearch || multiCentreTrial) && collaborativeEthicsReview

theorem geneMultiCentreEthicsReviewRequires43 (multiCentreResearch multiCentreTrial collaborativeEthicsReview: Bool)
    (h : geneMultiCentreEthicsReview multiCentreResearch multiCentreTrial collaborativeEthicsReview = true) : (multiCentreResearch || multiCentreTrial) = true := by
  cases multiCentreResearch <;> cases multiCentreTrial <;> cases collaborativeEthicsReview <;> simp_all [geneMultiCentreEthicsReview]

example : geneMultiCentreEthicsReview true true true = true := by decide
example : geneMultiCentreEthicsReview true true false = false := by decide
```

</details>

> 第四十九条　市发展改革、卫生健康、药品监管等部门应当采取必要措施，在各自职责范围内提高行政审批效率。

[第 49 条 · 行政审批职责 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L408)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政审批职责。相关市级部门在各自职责范围采取必要措施提高行政审批效率 -/
def geneApprovalEfficiencyDuty (withinDepartmentMandate necessaryMeasures improvesApprovalEfficiency: Bool) : Bool :=
  withinDepartmentMandate && necessaryMeasures && improvesApprovalEfficiency

theorem geneApprovalEfficiencyDutyRequires49 (withinDepartmentMandate necessaryMeasures improvesApprovalEfficiency: Bool)
    (h : geneApprovalEfficiencyDuty withinDepartmentMandate necessaryMeasures improvesApprovalEfficiency = true) : (withinDepartmentMandate) = true := by
  cases withinDepartmentMandate <;> cases necessaryMeasures <;> cases improvesApprovalEfficiency <;> simp_all [geneApprovalEfficiencyDuty]

example : geneApprovalEfficiencyDuty true true true = true := by decide
example : geneApprovalEfficiencyDuty true true false = false := by decide
```

</details>

> 第五十二条　鼓励金融机构为基因和细胞产业发展提供金融支持，加大信贷支持力度，降低企业的融资成本。

[第 52 条 · 金融机构鼓励范围 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L423)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 金融机构鼓励范围。鼓励提供产业金融支持，加大信贷支持并降低融资成本 -/
def geneFinancialSupportPolicy (financialSector supportsIndustry expandsCredit cutsFinancingCosts: Bool) : Bool :=
  financialSector && supportsIndustry && expandsCredit && cutsFinancingCosts

theorem geneFinancialSupportPolicyRequires52 (financialSector supportsIndustry expandsCredit cutsFinancingCosts: Bool)
    (h : geneFinancialSupportPolicy financialSector supportsIndustry expandsCredit cutsFinancingCosts = true) : (expandsCredit && cutsFinancingCosts) = true := by
  cases financialSector <;> cases supportsIndustry <;> cases expandsCredit <;> cases cutsFinancingCosts <;> simp_all [geneFinancialSupportPolicy]

example : geneFinancialSupportPolicy true true true true = true := by decide
example : geneFinancialSupportPolicy true true true false = false := by decide
```

</details>

> 第五十三条　鼓励保险公司开发基因和细胞产业相关的临床研究、临床试验责任保险、产品责任保险和商业健康保险等保险产品。

[第 53 条 · 相关保险产品鼓励范围 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L438)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关保险产品鼓励范围。鼓励保险公司开发临床研究或试验责任险、产品责任险和商业健康险等 -/
def geneLiabilityInsurancePolicy (insurer clinicalLiability productLiability commercialHealth: Bool) : Bool :=
  insurer && (clinicalLiability || productLiability || commercialHealth)

theorem geneLiabilityInsurancePolicyRequires53 (insurer clinicalLiability productLiability commercialHealth: Bool)
    (h : geneLiabilityInsurancePolicy insurer clinicalLiability productLiability commercialHealth = true) : (insurer) = true := by
  cases insurer <;> cases clinicalLiability <;> cases productLiability <;> cases commercialHealth <;> simp_all [geneLiabilityInsurancePolicy]

example : geneLiabilityInsurancePolicy true true true true = true := by decide
example : geneLiabilityInsurancePolicy true false false false = false := by decide
```

</details>

> 第五十四条　本市加强基因和细胞产业知识产权保护，强化部门协同配合，严厉打击侵犯知识产权行为，依法保障知识产权权利人的权益。
> 天津市滨海新区知识产权保护中心，按照国家有关规定对生物医药领域的专利提供专利预审服务。
> 鼓励金融、保险、投资等服务机构为基因和细胞企业提供知识产权质押融资、保险等知识产权金融服务。

[第 54 条 · 专利预审服务 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L453)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利预审服务。滨海新区知识产权保护中心依国家规定为生物医药专利提供预审 -/
def genePatentPreExamination (binhaiProtectionCentre biomedicalPatent followsNationalRules: Bool) : Bool :=
  binhaiProtectionCentre && biomedicalPatent && followsNationalRules

theorem genePatentPreExaminationRequires54 (binhaiProtectionCentre biomedicalPatent followsNationalRules: Bool)
    (h : genePatentPreExamination binhaiProtectionCentre biomedicalPatent followsNationalRules = true) : (followsNationalRules) = true := by
  cases binhaiProtectionCentre <;> cases biomedicalPatent <;> cases followsNationalRules <;> simp_all [genePatentPreExamination]

example : genePatentPreExamination true true true = true := by decide
example : genePatentPreExamination true true false = false := by decide
```

</details>

> 第五十七条　市卫生健康、药品监管、科技等部门应当按照职责，对医疗机构开展的基因和细胞技术及产品的临床研究、临床试验项目进行监督检查，对监督检查中发现的风险和问题及时处理，并督促指导整改。

[第 57 条 · 监督发现问题后的处理 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L470)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督发现问题后的处理。相关主管部门按职责及时处理监督检查发现的风险问题，并督促指导整改 -/
def geneSupervisionRectification (withinMandate timelyHandling supervisesRectification: Bool) : Bool :=
  withinMandate && timelyHandling && supervisesRectification

theorem geneSupervisionRectificationRequires57 (withinMandate timelyHandling supervisesRectification: Bool)
    (h : geneSupervisionRectification withinMandate timelyHandling supervisesRectification = true) : (timelyHandling && supervisesRectification) = true := by
  cases withinMandate <;> cases timelyHandling <;> cases supervisesRectification <;> simp_all [geneSupervisionRectification]

example : geneSupervisionRectification true true true = true := by decide
example : geneSupervisionRectification true true false = false := by decide
```

</details>

> 第五十八条　本市加强药品法定检验机构检验检测能力建设，按照有关规定开展基因和细胞产品的质量检验检测工作。
> 鼓励引进和建设具有资质的第三方检验检测机构，承担基因和细胞产品的质量检验检测工作。

[第 58 条 · 第三方机构资质 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L485)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三方机构资质。本条鼓励建设和引进具有资质的第三方检验检测机构 -/
def geneQualityInstitutionQualification (thirdParty broughtInOrBuilt qualified: Bool) : Bool :=
  thirdParty && broughtInOrBuilt && qualified

theorem geneQualityInstitutionQualificationRequires58 (thirdParty broughtInOrBuilt qualified: Bool)
    (h : geneQualityInstitutionQualification thirdParty broughtInOrBuilt qualified = true) : (qualified) = true := by
  cases thirdParty <;> cases broughtInOrBuilt <;> cases qualified <;> simp_all [geneQualityInstitutionQualification]

example : geneQualityInstitutionQualification true true true = true := by decide
example : geneQualityInstitutionQualification true true false = false := by decide
```

</details>

> 第五十九条　各级人民政府及其有关部门、行业协会、新闻媒体等应当加强生物安全、药品安全宣传教育，开展生物安全、药品安全法律法规和相关知识宣传普及工作。

[第 59 条 · 法治教育 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L501)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法治教育。有关单位开展生物安全和药品安全宣传教育，普及相关法律法规知识 -/
def geneLegalEducationTopics (biologicalSafetyLegalOutreach drugSafetyLegalOutreach: Bool) : Bool :=
  biologicalSafetyLegalOutreach && drugSafetyLegalOutreach

theorem geneLegalEducationTopicsRequires59 (biologicalSafetyLegalOutreach drugSafetyLegalOutreach: Bool)
    (h : geneLegalEducationTopics biologicalSafetyLegalOutreach drugSafetyLegalOutreach = true) : (drugSafetyLegalOutreach) = true := by
  cases biologicalSafetyLegalOutreach <;> cases drugSafetyLegalOutreach <;> simp_all [geneLegalEducationTopics]

example : geneLegalEducationTopics true true = true := by decide
example : geneLegalEducationTopics true false = false := by decide
```

</details>

> 第六十条　有关部门工作人员、科研人员、医护人员、管理人员在推动基因和细胞产业发展中，履职尽责、担当作为、锐意创新，但未能实现预期目标或者出现偏差失误，其工作未违反法律法规禁止性、义务性规定的，按照有关规定予以减轻或者免除责任。

[第 60 条 · 履职创新中的责任减免 · 查看 Lean 形式化](天津市基因和细胞产业促进条例.lean#L516)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职创新中的责任减免。所列人员尽责履职等而未达预期或出现偏差时，须未违反禁止性义务性规定，依法减免 -/
def geneInnovationResponsibilityRelief (diligent innovative unmetGoals deviationOrMistake noViolation underApplicableRules: Bool) : Bool :=
  diligent && innovative && (unmetGoals || deviationOrMistake) && noViolation && underApplicableRules

theorem geneInnovationResponsibilityReliefRequires60 (diligent innovative unmetGoals deviationOrMistake noViolation underApplicableRules: Bool)
    (h : geneInnovationResponsibilityRelief diligent innovative unmetGoals deviationOrMistake noViolation underApplicableRules = true) : (noViolation && underApplicableRules) = true := by
  cases diligent <;> cases innovative <;> cases unmetGoals <;> cases deviationOrMistake <;> cases noViolation <;> cases underApplicableRules <;> simp_all [geneInnovationResponsibilityRelief]

example : geneInnovationResponsibilityRelief true true true true true true = true := by decide
example : geneInnovationResponsibilityRelief true true true true true false = false := by decide
```

</details>

### [天津市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b)

索引公布日 2020-09-25，施行日 2020-09-25。

> 第二十一条　向大气排放污染物的单位，应当履行下列义务：
> （一）按照规定对本单位排污情况自行监测，不具备监测能力的，应当委托环境监测机构或者有资质的社会检测机构进行监测。
> （二）建立监测数据档案，原始监测记录应当至少保存三年。
> （三）按照规定设置和使用监测点位和采样平台。
> （四）配合生态环境主管部门开展监督性监测。
> （五）按规定向社会公开监测数据等。

[第 21 条 · 第二项原始监测记录保存 · 查看 Lean 形式化](天津市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项原始监测记录保存。向大气排放污染物的单位原始监测记录至少保存三年 -/
def meetsOriginalRecordRetention (yearsRetained : Nat) : Prop :=
  3 ≤ yearsRetained

theorem retentionBelowThreeYearsFails (yearsRetained : Nat)
    (short : yearsRetained < 3) : ¬meetsOriginalRecordRetention yearsRetained :=
  Nat.not_le_of_gt short

example : meetsOriginalRecordRetention 3 := by unfold meetsOriginalRecordRetention; decide
example : ¬meetsOriginalRecordRetention 2 := by unfold meetsOriginalRecordRetention; decide
```

</details>

> 第三十四条　高污染燃料禁燃区内已建的燃煤电厂和企业事业单位及其他生产经营者使用高污染燃料的锅炉、窑炉，应当按照市或者区人民政府规定的期限改用天然气等清洁能源、并网或者拆除，国家另有规定的除外。

[第 34 条 · 高污染燃料禁燃区内改造义务 · 查看 Lean 形式化](天津市大气污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高污染燃料禁燃区内改造义务。禁燃区内已建的燃煤电厂或者条文所列用高污染燃料锅炉、窑炉，在无国家另行规定时，须在市或区政府规定期限内改用清洁能源、并网或者拆除 -/
def conversionRequired (inFuelBanZone existingCoalPlant
    listedOperatorHighPollutionBoilerOrKiln nationalException : Bool) : Bool :=
  inFuelBanZone && (existingCoalPlant || listedOperatorHighPollutionBoilerOrKiln)
    && !nationalException

def conversionCompleted (byGovernmentDeadline switchedToCleanEnergy
    connectedToGrid dismantled : Bool) : Bool :=
  byGovernmentDeadline && (switchedToCleanEnergy || connectedToGrid || dismantled)

theorem nationalExceptionDisablesGeneralConversionDuty (inZone plant equipment : Bool) :
    conversionRequired inZone plant equipment true = false := by
  simp [conversionRequired]

example : conversionRequired true false true false = true := by decide
example : conversionRequired true true false true = false := by decide
example : conversionCompleted true false true false = true := by decide
example : conversionCompleted false true false false = false := by decide
```

</details>

> 第八十九条　违反本条例规定，造成一般或者较大大气污染事故的，由生态环境主管部门按照污染事故造成的直接损失的一倍以上三倍以下处以罚款；造成重大或者特大大气污染事故的，由生态环境主管部门按照污染事故造成的直接损失的三倍以上五倍以下处以罚款。对直接负责的主管人员和其他直接责任人员可以处上一年度从本企业事业单位取得收入百分之五十以下的罚款。

[第 89 条 · 违法造成大气污染事故的事故罚款 · 查看 Lean 形式化](天津市大气污染防治条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法造成大气污染事故的事故罚款。一般或较大事故按直接损失一倍至三倍，重大或特大事故按三倍至五倍，由生态环境主管部门处以罚款 -/
inductive AccidentLevel where
  | ordinary | relativelyLarge | major | exceptionallyMajor

def accidentFineWithinRange (level : AccidentLevel) (directLoss fine : Nat) : Prop :=
  match level with
  | .ordinary | .relativelyLarge => directLoss ≤ fine ∧ fine ≤ 3 * directLoss
  | .major | .exceptionallyMajor => 3 * directLoss ≤ fine ∧ fine ≤ 5 * directLoss

theorem majorAccidentFineHasThreefoldMinimum (level : AccidentLevel) (directLoss fine : Nat)
    (severe : level = .major ∨ level = .exceptionallyMajor)
    (withinRange : accidentFineWithinRange level directLoss fine) : 3 * directLoss ≤ fine := by
  rcases severe with rfl | rfl
  · exact withinRange.1
  · exact withinRange.1

example : accidentFineWithinRange .relativelyLarge 100 300 := by unfold accidentFineWithinRange; decide
example : ¬accidentFineWithinRange .ordinary 100 301 := by unfold accidentFineWithinRange; decide
example : accidentFineWithinRange .exceptionallyMajor 100 500 := by unfold accidentFineWithinRange; decide
example : ¬accidentFineWithinRange .major 100 299 := by unfold accidentFineWithinRange; decide
```

</details>

### [天津市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099)

索引公布日 2025-09-24，施行日 2025-12-01。

> 第三十六条　用人单位在招录（聘）人员时，应当向妇女提供平等的就业机会和职业待遇，除国家另有规定外，不得实施下列行为：
> （一）限定为男性或者规定男性优先；
> （二）除个人基本信息外，进一步询问或者调查女性求职者的婚育情况；
> （三）将妊娠测试作为入职体检项目；
> （四）将限制结婚、生育或者婚姻、生育状况作为录（聘）用条件；
> （五）其他以性别为由拒绝录（聘）用妇女或者差别化地提高对妇女录（聘）用标准的行为。

[第 36 条 · 招录（聘）中的第一项、第四项限制 · 查看 Lean 形式化](天津市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招录（聘）中的第一项、第四项限制。用人单位招录（聘）时，无国家另行规定，不得限定为男性、规定男性优先或把限制结婚、生育或婚姻、生育状况作为录（聘）用条件 -/
def prohibitedRecruitmentRestriction (recruiting nationalException menOnly
    menPreferred marriageOrChildbearingCondition : Bool) : Bool :=
  recruiting && !nationalException && (menOnly || menPreferred || marriageOrChildbearingCondition)

theorem malePreferenceProhibitedInCoveredRecruitment (menOnly familyCondition : Bool) :
    prohibitedRecruitmentRestriction true false menOnly true familyCondition = true := by
  simp [prohibitedRecruitmentRestriction]

example : prohibitedRecruitmentRestriction true false false false true = true := by decide
example : prohibitedRecruitmentRestriction true true true true false = false := by decide
example : prohibitedRecruitmentRestriction false false true false false = false := by decide
```

</details>

> 第四十七条　妇女对夫妻共同财产享有与其配偶平等的占有、使用、收益、处分的权利，不受双方收入状况等情形的影响。
> 对夫妻共同所有的不动产以及可以联名登记的动产，女方有权要求在权属证书上记载其姓名；认为记载的权利人、标的物、权利比例等事项有错误的，有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续。

[第 47 条 · 第二款权属证书记名 · 查看 Lean 形式化](天津市妇女权益保障条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款权属证书记名。女方有权要求在夫妻共同所有的不动产以及可以联名登记的夫妻共同所有的动产权属证书上记载其姓名 -/
def mayRequestNameOnTitle (jointlyOwned immovable movableJointRegistrationAvailable : Bool) :
    Bool :=
  jointlyOwned && (immovable || movableJointRegistrationAvailable)

theorem jointRealPropertySupportsNameRequest (movableJointRegistrationAvailable : Bool) :
    mayRequestNameOnTitle true true movableJointRegistrationAvailable = true := by
  simp [mayRequestNameOnTitle]

example : mayRequestNameOnTitle true false true = true := by decide
example : mayRequestNameOnTitle true false false = false := by decide
example : mayRequestNameOnTitle false true false = false := by decide
```

</details>

> 第五十条　村民自治章程、村规民约，村民会议、村民代表会议、农村集体经济组织成员（代表）大会的决定以及其他涉及村民利益事项的决定，不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。

[第 50 条 · 村规民约等侵害农村集体经济组织权益的禁止规则 · 查看 Lean 形式化](天津市妇女权益保障条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村规民约等侵害农村集体经济组织权益的禁止规则。村民自治章程、村规民约及条文所列决定不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由侵害其在农村集体经济组织中的权益 -/
def prohibitedCollectiveRightsDecision (coveredInstrument harmsCollectiveRights
    unmarried married divorced widowed householdWithoutMan : Bool) : Bool :=
  coveredInstrument && harmsCollectiveRights
    && (unmarried || married || divorced || widowed || householdWithoutMan)

theorem widowhoodBasedHarmIsProhibited (unmarried married divorced householdWithoutMan : Bool) :
    prohibitedCollectiveRightsDecision true true unmarried married divorced true
      householdWithoutMan = true := by
  simp [prohibitedCollectiveRightsDecision]

example : prohibitedCollectiveRightsDecision true true false false false false true = true := by
  decide
example : prohibitedCollectiveRightsDecision true false false false false true false = false := by
  decide
```

</details>

### [天津市学校安全条例](https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a)

索引公布日 2020-09-25，施行日 2020-09-25。

> 第十九条　提供学生住宿的学校应当建立健全宿舍管理制度，配备专职人员负责学生宿舍管理，落实值班、巡查责任。提供的宿舍必须符合国家有关规定，并根据男生、女生的不同特点加强对宿舍的安全管理。

[第 19 条 · 学校提供学生住宿时的宿舍管理与住宿条件 · 查看 Lean 形式化](天津市学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校提供学生住宿时的宿舍管理与住宿条件。提供住宿的学校须建立健全宿舍管理制度，配备专职管理人员，落实值班和巡查责任，保证宿舍符合国家有关规定，并根据男生、女生的不同特点加强安全管理。 -/
def dormitoryRequirementsMet (providesHousing hasRules hasDedicatedStaff
    hasDutyCoverage hasPatrol meetsNationalRules tailoredManagement : Bool) : Bool :=
  !providesHousing ||
    (hasRules && hasDedicatedStaff && hasDutyCoverage && hasPatrol &&
      meetsNationalRules && tailoredManagement)

theorem missingPatrolFails (rules staff duty national tailored : Bool) :
    dormitoryRequirementsMet true rules staff duty false national tailored = false := by
  cases rules <;> cases staff <;> cases duty <;> rfl

example : dormitoryRequirementsMet true true true true true true true = true := by decide
example : dormitoryRequirementsMet true true false true true true true = false := by decide
example : dormitoryRequirementsMet false false false false false false false = true := by decide
```

</details>

### [天津市安全技术防范管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第一条　为了正确运用安全技术，规范安全技术防范手段，维护公共安全，保障国家、集体财产和公民人身、财产安全，根据有关法律、法规规定，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例将维护公共安全和保护公民人身财产安全列为立法目的 -/
def technicalProtectionLegislativePurpose (protectsPublicSafety protectsPersonalSafety protectsProperty: Bool) : Bool :=
  protectsPublicSafety && protectsPersonalSafety && protectsProperty

theorem technicalProtectionLegislativePurposeRequires1 (protectsPublicSafety protectsPersonalSafety protectsProperty: Bool)
    (h : technicalProtectionLegislativePurpose protectsPublicSafety protectsPersonalSafety protectsProperty = true) : (protectsPersonalSafety && protectsProperty) = true := by
  cases protectsPublicSafety <;> cases protectsPersonalSafety <;> cases protectsProperty <;> simp_all [technicalProtectionLegislativePurpose]

example : technicalProtectionLegislativePurpose true true true = true := by decide
example : technicalProtectionLegislativePurpose true true false = false := by decide
```

</details>

> 第二条　本条例所称安全技术防范是指运用安全技术防范产品（以下简称技防产品）、安全技术防范系统（以下简称技防系统），预防、制止违法犯罪行为和重大治安事故，维护公共安全的活动。
> 本条例所称技防产品是指列入国家《安全技术防范产品目录》，具有防入侵、防抢劫、防盗窃、防爆炸、防破坏等功能的专用产品。
> 本条例所称技防系统是指综合运用技防产品和相关科学技术手段、管理活动所组成的安全防范系统。

[第 2 条 · 产品定义中的目录条件 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产品定义中的目录条件。归类为条例所称技防产品须列入国家目录并具备该条所指专门功能 -/
def technicalProtectionProductCatalogue (inNationalProductCatalogue performsStatutoryDedicatedFunction: Bool) : Bool :=
  inNationalProductCatalogue && performsStatutoryDedicatedFunction

theorem technicalProtectionProductCatalogueRequires2 (inNationalProductCatalogue performsStatutoryDedicatedFunction: Bool)
    (h : technicalProtectionProductCatalogue inNationalProductCatalogue performsStatutoryDedicatedFunction = true) : (inNationalProductCatalogue) = true := by
  cases inNationalProductCatalogue <;> cases performsStatutoryDedicatedFunction <;> simp_all [technicalProtectionProductCatalogue]

example : technicalProtectionProductCatalogue true true = true := by decide
example : technicalProtectionProductCatalogue true false = false := by decide
```

</details>

> 第三条　公安机关主管本市安全技术防范管理工作。
> 建设、市场监管、进出口商品检验等有关行政主管部门，在各自职责范围内依法做好安全技术防范管理工作。

[第 3 条 · 主管机关分工 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关分工。公安机关主管，其他所列行政主管部门依法在其职责范围履行管理职责 -/
def technicalProtectionSectorAdministration (publicSecurityLeads sectorAuthority withinSectorMandate: Bool) : Bool :=
  (publicSecurityLeads || (sectorAuthority && withinSectorMandate))

theorem technicalProtectionSectorAdministrationRequires3 (publicSecurityLeads sectorAuthority withinSectorMandate: Bool)
    (h : technicalProtectionSectorAdministration publicSecurityLeads sectorAuthority withinSectorMandate = true) : (publicSecurityLeads || withinSectorMandate) = true := by
  cases publicSecurityLeads <;> cases sectorAuthority <;> cases withinSectorMandate <;> simp_all [technicalProtectionSectorAdministration]

example : technicalProtectionSectorAdministration true true true = true := by decide
example : technicalProtectionSectorAdministration false true false = false := by decide
```

</details>

> 第四条　治安保卫重点单位对重要部位应当设置必要的技防系统，实施重点保护。治安保卫重点单位由市或者区人民政府按照有关法规的规定确定。
> 新建成片住宅小区应当按照国家和本市有关安全防范强制性技术标准的要求，设置技防系统。
> 非治安保卫重点单位的财务室、档案室、配电室、收银台、出入口等重要部位，应当根据实际需要采取安全技术防范措施。

[第 4 条 · 重点单位的行政认定 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点单位的行政认定。治安保卫重点单位由市或区政府依照有关法规确定 -/
def technicalProtectionKeyUnitDesignation (cityGovernment districtGovernment followsApplicableRegulations: Bool) : Bool :=
  (cityGovernment || districtGovernment) && followsApplicableRegulations

theorem technicalProtectionKeyUnitDesignationRequires4 (cityGovernment districtGovernment followsApplicableRegulations: Bool)
    (h : technicalProtectionKeyUnitDesignation cityGovernment districtGovernment followsApplicableRegulations = true) : (followsApplicableRegulations) = true := by
  cases cityGovernment <;> cases districtGovernment <;> cases followsApplicableRegulations <;> simp_all [technicalProtectionKeyUnitDesignation]

example : technicalProtectionKeyUnitDesignation true true true = true := by decide
example : technicalProtectionKeyUnitDesignation true true false = false := by decide
```

</details>

> 第九条　安全技术防范产品质量监督抽查由市场监管部门组织实施或者会同公安机关组织实施。
> 日常监督检查由市场监管部门和公安机关在各自职责范围内依法组织实施，并避免重复检查。

[第 9 条 · 产品质量监督抽查机关 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产品质量监督抽查机关。由市场监管部门单独组织或会同公安机关组织抽查 -/
def technicalProtectionProductSpotChecks (marketAuthorityOrganises policeParticipates policeSharesOrganisation: Bool) : Bool :=
  marketAuthorityOrganises && (!policeParticipates || policeSharesOrganisation)

theorem technicalProtectionProductSpotChecksRequires9 (marketAuthorityOrganises policeParticipates policeSharesOrganisation: Bool)
    (h : technicalProtectionProductSpotChecks marketAuthorityOrganises policeParticipates policeSharesOrganisation = true) : (marketAuthorityOrganises) = true := by
  cases marketAuthorityOrganises <;> cases policeParticipates <;> cases policeSharesOrganisation <;> simp_all [technicalProtectionProductSpotChecks]

example : technicalProtectionProductSpotChecks true true true = true := by decide
example : technicalProtectionProductSpotChecks true true false = false := by decide
```

</details>

> 第十三条　生产、销售、设计、安装、维修单位及其人员对使用单位已投入使用的技防产品、技防系统的安全技术特性，应当采取措施保守秘密。

[第 13 条 · 使用单位的保密权利 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用单位的保密权利。条例所列单位和人员对使用单位已投入使用的产品、系统技术特性承担保密义务 -/
def technicalProtectionConfidentialityDuty (coveredProvider alreadyInUse concernsTechnicalCharacteristics: Bool) : Bool :=
  coveredProvider && alreadyInUse && concernsTechnicalCharacteristics

theorem technicalProtectionConfidentialityDutyRequires13 (coveredProvider alreadyInUse concernsTechnicalCharacteristics: Bool)
    (h : technicalProtectionConfidentialityDuty coveredProvider alreadyInUse concernsTechnicalCharacteristics = true) : (alreadyInUse) = true := by
  cases coveredProvider <;> cases alreadyInUse <;> cases concernsTechnicalCharacteristics <;> simp_all [technicalProtectionConfidentialityDuty]

example : technicalProtectionConfidentialityDuty true true true = true := by decide
example : technicalProtectionConfidentialityDuty true true false = false := by decide
```

</details>

> 第二十条　违反本条例规定，单位和个人利用技防产品或者技防系统侵犯他人隐私以及其他合法权益的，由公安机关责令停止违法行为，拒不停止的，由公安机关强制拆除；违反治安管理规定的，依法给予处罚。

[第 20 条 · 侵权停止与强制拆除 · 查看 Lean 形式化](天津市安全技术防范管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侵权停止与强制拆除。公安机关责令停止侵权行为，拒不停止才进入本条强制拆除情形 -/
def technicalProtectionPrivacyRemedy (rightsInfringement policeOrderedStop refusedToStop: Bool) : Bool :=
  rightsInfringement && policeOrderedStop && refusedToStop

theorem technicalProtectionPrivacyRemedyRequires20 (rightsInfringement policeOrderedStop refusedToStop: Bool)
    (h : technicalProtectionPrivacyRemedy rightsInfringement policeOrderedStop refusedToStop = true) : (policeOrderedStop && refusedToStop) = true := by
  cases rightsInfringement <;> cases policeOrderedStop <;> cases refusedToStop <;> simp_all [technicalProtectionPrivacyRemedy]

example : technicalProtectionPrivacyRemedy true true true = true := by decide
example : technicalProtectionPrivacyRemedy true true false = false := by decide
```

</details>

### [天津市安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017)

索引公布日 2024-09-27，施行日 2024-11-01。

> 第三十一条　对危险化学品生产、储存项目相对集中的化工园区或者工业园区内的化工集中区，园区管理机构应当至少每三年开展一次整体性安全风险评估，科学评估区域安全风险，提出消除、降低或者控制安全风险的措施。

[第 31 条 · 化工集中区整体风险评估频次 · 查看 Lean 形式化](天津市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 化工集中区整体风险评估频次。化工园区或工业园区化工集中区由管理机构至少每三年开展整体评估 -/
def parkRiskAssessmentCompliant (coveredPark properAgency : Bool) (years : Nat) : Bool :=
  coveredPark && properAgency && decide (years ≤ 3)

theorem parkPeriodicRiskAssessmentBoundary : parkRiskAssessmentCompliant true true 3 = true ∧ parkRiskAssessmentCompliant true true 4 = false := by decide

example : parkRiskAssessmentCompliant true true 2 = true := by decide
example : parkRiskAssessmentCompliant true false 2 = false := by decide
```

</details>

### [天津市实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819)

索引公布日 2012-11-22。

> 第十七条　撤并义务教育学校，区、县人民政府应当制定撤并方案，进行论证、公示后，报市人民政府批准。
> 撤并义务教育学校，应当符合学校设置规划的基本要求。

[第 17 条 · 区、县人民政府撤并义务教育学校的程序和规划要求 · 查看 Lean 形式化](天津市实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区、县人民政府撤并义务教育学校的程序和规划要求。区、县人民政府须制定方案，经论证、公示后报市政府批准，撤并须符合学校设置规划。 -/
def schoolMergerMeetsRequirements
    (hasPlan reviewedBeforeSubmission publicizedBeforeSubmission approved conformsToPlanning : Bool) : Bool :=
  hasPlan && reviewedBeforeSubmission && publicizedBeforeSubmission && approved && conformsToPlanning

theorem schoolMergerRequiresPlanningConformity
    (hasPlan reviewed publicized approved : Bool) :
    schoolMergerMeetsRequirements hasPlan reviewed publicized approved false = false := by
  simp [schoolMergerMeetsRequirements]

example : schoolMergerMeetsRequirements true true true true true = true := by decide
example : schoolMergerMeetsRequirements true true false true true = false := by decide
```

</details>

> 第四十四条　市人民政府应当按照国家有关规定制定本市学校学生人均公用经费标准并逐步提高。
> 特殊教育学校（班）学生人均公用经费标准应当高于普通学校学生人均公用经费标准。

[第 44 条 · 特殊教育学校或班与普通学校的学生人均公用经费标准比较 · 查看 Lean 形式化](天津市实施《中华人民共和国义务教育法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊教育学校或班与普通学校的学生人均公用经费标准比较。特殊教育学校或班的学生人均公用经费标准必须高于普通学校的标准。 -/
def specialEducationFundingMeetsRequirement (special ordinary : Nat) : Bool :=
  decide (ordinary < special)

theorem equalFundingStandardsFail (standard : Nat) :
    specialEducationFundingMeetsRequirement standard standard = false := by
  simp [specialEducationFundingMeetsRequirement]

example : specialEducationFundingMeetsRequirement 1001 1000 = true := by decide
example : specialEducationFundingMeetsRequirement 1000 1000 = false := by decide
```

</details>

### [天津市实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第一条　为了贯彻实施《中华人民共和国人民防空法》，结合本市实际情况，制定本办法。

[第 1 条 · 制定目的与地方情况 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的与地方情况。贯彻人防法并结合天津实际 -/
def tianjinCivilDefenseLawImplementation (implementsNationalCivilDefenseLaw reflectsTianjinCircumstances : Bool) : Bool :=
  implementsNationalCivilDefenseLaw && reflectsTianjinCircumstances

theorem tianjinCivilDefenseLawImplementationBoundary :
    tianjinCivilDefenseLawImplementation true true = true ∧ tianjinCivilDefenseLawImplementation true false = false := by decide

example : tianjinCivilDefenseLawImplementation true true = true := by decide
example : tianjinCivilDefenseLawImplementation true false = false := by decide
```

</details>

> 第三条　市和区人民政府应当把人民防空建设纳入国民经济和社会发展计划，保证人民防空建设与经济建设协调发展，与城市建设相结合。

[第 3 条 · 市区政府将人防建设纳入发展计划 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区政府将人防建设纳入发展计划。纳入国民经济社会发展计划并同城市经济建设协同 -/
def civilDefenseEconomicDevelopmentPlanning (municipalOrDistrictGovernment includedInEconomicSocialPlan coordinatedCityAndEconomicDevelopment : Bool) : Bool :=
  municipalOrDistrictGovernment && includedInEconomicSocialPlan && coordinatedCityAndEconomicDevelopment

theorem civilDefenseEconomicDevelopmentPlanningBoundary :
    civilDefenseEconomicDevelopmentPlanning true true true = true ∧ civilDefenseEconomicDevelopmentPlanning true true false = false := by decide

example : civilDefenseEconomicDevelopmentPlanning true true true = true := by decide
example : civilDefenseEconomicDevelopmentPlanning true true false = false := by decide
```

</details>

> 第七条　市和区人民政府应当把人民防空经费列入本级财政预算，并根据人民防空建设需要和国民经济发展水平增长，进行相应调整。
> 依法承担人民防空任务的组织，应当按照国家和本市的有关规定负担相应的人民防空费用。
> 人民防空主管部门对人民防空经费，必须专款专用，并接受财政和审计部门的监督。

[第 7 条 · 第七条第三款经费使用和监督 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第三款经费使用和监督。人民防空主管部门应将人民防空经费专款专用，并接受财政部门和审计部门监督。 -/
def meetsFundControls
    (dedicatedUse fiscalOversight auditOversight : Bool) : Bool :=
  dedicatedUse && fiscalOversight && auditOversight

theorem missingAuditOversightFails (dedicatedUse fiscalOversight : Bool) :
    meetsFundControls dedicatedUse fiscalOversight false = false := by
  simp [meetsFundControls]

example : meetsFundControls true true true = true := by decide
example : meetsFundControls true true false = false := by decide
example : meetsFundControls false true true = false := by decide
```

</details>

> 第八条　鼓励、支持单位和个人投资建设人民防空工程。单位和个人投资建设人民防空工程的，享受国家和本市规定的税收优惠待遇。
> 人民防空设施的建设和使用，在用电、给排水、城市公共服务等收费方面，享受国家和本市规定的优惠待遇。

[第 8 条 · 依法享受投资税收及设施收费优惠 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法享受投资税收及设施收费优惠。投资人防工程的单位个人享税收优惠，设施建设使用享相关收费优惠 -/
def civilDefensePublicFeeBenefits (statutoryBenefitTerms unitOrIndividualInvestor taxPreference facilityConstructionOrUse publicServiceFeePreference : Bool) : Bool :=
  statutoryBenefitTerms && ((unitOrIndividualInvestor && taxPreference) || (facilityConstructionOrUse && publicServiceFeePreference))

theorem civilDefensePublicFeeBenefitsBoundary :
    civilDefensePublicFeeBenefits true true true true true = true ∧ civilDefensePublicFeeBenefits false true true true true = false := by decide

example : civilDefensePublicFeeBenefits true true true true true = true := by decide
example : civilDefensePublicFeeBenefits false true true true true = false := by decide
```

</details>

> 第十二条　城市地下铁路、隧道和供水、供电、供气、供热、排水、通讯等地下管网的建设，在满足平时生产、生活前提下，应当兼顾人民防空的需要。
> 城市广场、绿地、公园、文化、体育等公共场所，应当根据人民防空的需要，修建人民防空设施。

[第 12 条 · 地下工程和公共空间规划义务 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下工程和公共空间规划义务。城市地下工程平时功能前提下兼顾人防，条列公共空间根据法定需要设置设施 -/
def civilDefensePlanningConsiderations (listedUndergroundProject everydayNeedsMet considersCivilDefense listedPublicSpace statutoryNeed civilDefenseProvision : Bool) : Bool :=
  (listedUndergroundProject && everydayNeedsMet && considersCivilDefense) || (listedPublicSpace && statutoryNeed && civilDefenseProvision)

theorem civilDefensePlanningConsiderationsBoundary :
    civilDefensePlanningConsiderations true true true true true true = true ∧ civilDefensePlanningConsiderations true true false true true false = false := by decide

example : civilDefensePlanningConsiderations true true true true true true = true := by decide
example : civilDefensePlanningConsiderations true true false true true false = false := by decide
```

</details>

> 第十六条　在城区和建制镇、独立工业区以及重要经济目标区新建、翻建民用建筑的，应当按照下列规定修建防空地下室，并应当与批准建设的地面建筑同时竣工验收：
> （一）十层以上或者基础挖掘深度超过三米的，必须修建与建筑物首层同等建筑面积和相应等级的防空地下室；
> （二）九层以下的，按照一次性规划地上建筑物总面积的百分之四至百分之五，修建相应等级的防空地下室。
> 因地形、地质、施工条件等特殊情况，或者应当修建防空地下室的面积小于地面首层建筑面积不能修建防空地下室的，按照有关规定交纳易地建设费。
> 临时民用建筑或者一次性规划建筑面积在两千平方米以下的，免建防空地下室或者免交易地建设费。

[第 16 条 · 民用建筑免建或免缴易地建设费的面积边界 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用建筑免建或免缴易地建设费的面积边界。临时民用建筑或一次性规划面积在两千平方米以下的，免建或免缴；本办法以下包括本数 -/
def civilDefenseBasementExemption
    (civilBuilding temporary : Bool) (oneTimePlannedAreaSqM : Nat) : Bool :=
  civilBuilding && (temporary || decide (oneTimePlannedAreaSqM ≤ 2000))

theorem civilDefenseFeeExemptionAreaBoundary :
    civilDefenseBasementExemption true false 2000 = true ∧
    civilDefenseBasementExemption true false 2001 = false := by decide

example : civilDefenseBasementExemption true true 2001 = true := by decide
example : civilDefenseBasementExemption false true 1000 = false := by decide
```

</details>

> 第三十六条　本办法所称人民防空设施，是指人民防空工程及其配套的孔口、口部伪装房和人民防空通信、警报等设施。
> 本办法所称以上、以下，均包含本数在内。

[第 36 条 · 以上以下包含本数的解释 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以上以下包含本数的解释。本办法中的以上以下均包含本数 -/
def civilDefenseNumericTermsInclusive (above : Bool) (value boundary : Nat) : Bool :=
  if above then decide (value ≥ boundary) else decide (value ≤ boundary)

theorem civilDefenseNumericTermsInclusiveBoundary (n : Nat) :
    civilDefenseNumericTermsInclusive true n n = true ∧ civilDefenseNumericTermsInclusive false n n = true := by
  simp [civilDefenseNumericTermsInclusive]

example : civilDefenseNumericTermsInclusive true 5 5 = true := by decide
example : civilDefenseNumericTermsInclusive true 4 5 = false := by decide
example : civilDefenseNumericTermsInclusive false 5 5 = true := by decide
example : civilDefenseNumericTermsInclusive false 6 5 = false := by decide
```

</details>

> 第三十七条　天津经济技术开发区、天津港保税区、天津新技术产业园区的管理机构，负责所辖区域的人民防空工作。

[第 37 条 · 列明园区管理机构的属地职责 · 查看 Lean 形式化](天津市实施《中华人民共和国人民防空法》办法.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明园区管理机构的属地职责。天津经开区港保税区新技术产业园区管理机关负责各自区域人防工作 -/
def developmentZoneCivilDefenseResponsibility (economicDevelopmentZoneAuthority portFreeTradeZoneAuthority newTechnologyZoneAuthority withinItsJurisdiction : Bool) : Bool :=
  (economicDevelopmentZoneAuthority || portFreeTradeZoneAuthority || newTechnologyZoneAuthority) && withinItsJurisdiction

theorem developmentZoneCivilDefenseResponsibilityBoundary :
    developmentZoneCivilDefenseResponsibility true true true true = true ∧ developmentZoneCivilDefenseResponsibility true true true false = false := by decide

example : developmentZoneCivilDefenseResponsibility true true true true = true := by decide
example : developmentZoneCivilDefenseResponsibility true true true false = false := by decide
```

</details>

### [天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d)

索引公布日 2025-07-30，施行日 2025-07-30。

> 第二条　本市各级人民代表大会代表是本市各级国家权力机关组成人员。
> 本市各级人民代表大会代表每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止。

[第 2 条 · 代表任期五年起止 · 查看 Lean 形式化](天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表任期五年起止。本级人大代表任期五年，本届首次会议起至下届首次会议止 -/
def delegateTermOfOffice (localPeopleCongressDeputy fiveYearTerm currentOrLaterThanFirstMeeting beforeNextCongressFirstMeeting : Bool) : Bool :=
  localPeopleCongressDeputy && fiveYearTerm && currentOrLaterThanFirstMeeting && beforeNextCongressFirstMeeting

theorem delegateTermOfOfficeBoundary :
    delegateTermOfOffice true true true true = true ∧ delegateTermOfOffice true true true false = false := by decide

example : delegateTermOfOffice true true true true = true := by decide
example : delegateTermOfOffice true true true false = false := by decide
```

</details>

> 第三十条　市、区和乡、民族乡、镇的人民代表大会五分之一以上的代表，有权提议临时召集本级人民代表大会会议。

[第 30 条 · 代表提议临时召集本级会议的比例门槛 · 查看 Lean 形式化](天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表提议临时召集本级会议的比例门槛。各级人大代表达到本级代表总数五分之一即满足联名人数要求 -/
def canProposeSpecialSession (total sponsors : Nat) : Prop :=
  total ≤ 5 * sponsors

theorem exactFifthQualifies (sponsors : Nat) :
    canProposeSpecialSession (5 * sponsors) sponsors := Nat.le_refl _

example : canProposeSpecialSession 101 21 := by unfold canProposeSpecialSession; decide
example : ¬ canProposeSpecialSession 101 20 := by unfold canProposeSpecialSession; decide
```

</details>

### [天津市实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a)

索引公布日 2016-12-15。

> 第十四条　各级国家农业技术推广机构的岗位设置应当以专业技术岗位为主。市国家农业技术推广机构的专业技术岗位不得低于机构岗位总量的百分之八十，区国家农业技术推广机构的专业技术岗位不得低于机构岗位总量的百分之八十五，乡镇国家农业技术推广机构的岗位应当全部为专业技术岗位。
> 各级国家农业技术推广机构应当根据农业生产实际需要配备相关专业人员，并保持各专业人员的合理比例。

[第 14 条 · 国家农业技术推广机构专业技术岗位比例 · 查看 Lean 形式化](天津市实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家农业技术推广机构专业技术岗位比例。市级不少于八成，区级不少于百分之八十五，乡镇全部为专业技术岗位。 -/
inductive ExtensionLevel where
  | municipal
  | district
  | township

def professionalPositionThreshold (level : ExtensionLevel) (professional total : Nat) : Prop :=
  match level with
  | .municipal => 80 * total ≤ 100 * professional
  | .district => 85 * total ≤ 100 * professional
  | .township => professional = total

theorem districtThresholdImpliesMunicipalThreshold (professional total : Nat)
    (district : professionalPositionThreshold .district professional total) :
    professionalPositionThreshold .municipal professional total := by
  unfold professionalPositionThreshold at district ⊢
  omega

example : professionalPositionThreshold .district 17 20 := by
  unfold professionalPositionThreshold
  decide

example : ¬ professionalPositionThreshold .district 16 20 := by
  unfold professionalPositionThreshold
  decide

example : ¬ professionalPositionThreshold .township 19 20 := by
  unfold professionalPositionThreshold
  decide
```

</details>

### [天津市实施《中华人民共和国反不正当竞争法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717)

索引公布日 2012-05-09，施行日 2012-05-09。

> 第二条　在本市行政区域内从事商品经营或者营利性服务（以下所称商品包括服务）的法人、其他经济组织和个人（以下统称经营者），必须遵守本办法。

[第 2 条 · 经营者适用范围 · 查看 Lean 形式化](天津市实施《中华人民共和国反不正当竞争法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者适用范围。在天津从事商品经营或营利性服务的法人、其他经济组织和个人均适用 -/
def mustFollowCompetitionMeasures (inCity : Bool) (goodsBusiness : Bool) (forProfitService : Bool) (legalPerson : Bool) (otherEconomicOrganization : Bool) (individual : Bool) : Bool :=
  inCity && (goodsBusiness || forProfitService) && (legalPerson || otherEconomicOrganization || individual)

theorem mustFollowCompetitionMeasuresRule (inCity : Bool) (goodsBusiness : Bool) (forProfitService : Bool) (legalPerson : Bool) (otherEconomicOrganization : Bool) (individual : Bool) :
    mustFollowCompetitionMeasures inCity goodsBusiness forProfitService legalPerson otherEconomicOrganization individual = (inCity && (goodsBusiness || forProfitService) && (legalPerson || otherEconomicOrganization || individual)) := rfl

example : mustFollowCompetitionMeasures true false true false false true = true := by decide
example : mustFollowCompetitionMeasures true false false true false false = false := by decide
example : mustFollowCompetitionMeasures false true false true false false = false := by decide
```

</details>

### [天津市实施《中华人民共和国台湾同胞投资保护法》办法](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076)

索引公布日 2025-07-30，施行日 2025-07-30。

> 第九条　台湾同胞投资企业依法进行经营管理活动，其经营管理的自主权不受干涉。

[第 9 条 · 合法经营管理的自主权 · 查看 Lean 形式化](天津市实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合法经营管理的自主权。台湾同胞投资企业依法经营管理，其自主权不受干涉 -/
def taiwanInvestmentBusinessAutonomy (taiwanInvestedEnterprise lawfulBusinessManagement : Bool) : Bool :=
  taiwanInvestedEnterprise && lawfulBusinessManagement

theorem taiwanInvestmentBusinessAutonomyBoundary :
    taiwanInvestmentBusinessAutonomy true true = true ∧ taiwanInvestmentBusinessAutonomy true false = false := by decide

example : taiwanInvestmentBusinessAutonomy true true = true := by decide
example : taiwanInvestmentBusinessAutonomy true false = false := by decide
```

</details>

### [天津市实施《中华人民共和国国防动员法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff)

索引公布日 2014-12-23。

> 第一条　为了贯彻实施《中华人民共和国国防动员法》，加强国防建设，增强国防动员力量，保障国防动员工作顺利进行，结合本市实际情况，制定本办法。

[第 1 条 · 贯彻上位法的立法目的 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贯彻上位法的立法目的。制定本办法贯彻实施国防动员法，并保障相关工作顺利进行 -/
def civilMobilisationLegislativePurpose (implementsNationalStatute ensuresOrderlyWork: Bool) : Bool :=
  implementsNationalStatute && ensuresOrderlyWork

theorem civilMobilisationLegislativePurposeRequires1 (implementsNationalStatute ensuresOrderlyWork: Bool)
    (h : civilMobilisationLegislativePurpose implementsNationalStatute ensuresOrderlyWork = true) : (implementsNationalStatute) = true := by
  cases implementsNationalStatute <;> cases ensuresOrderlyWork <;> simp_all [civilMobilisationLegislativePurpose]

example : civilMobilisationLegislativePurpose true true = true := by decide
example : civilMobilisationLegislativePurpose true false = false := by decide
```

</details>

> 第二条　本市国防动员的准备、实施以及相关活动，适用本办法。

[第 2 条 · 地域及活动适用范围 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动适用范围。本市范围内的准备、实施或相关活动受本办法调整 -/
def civilMobilisationTerritorialScope (insideCity preparation implementation relatedActivity: Bool) : Bool :=
  insideCity && (preparation || implementation || relatedActivity)

theorem civilMobilisationTerritorialScopeRequires2 (insideCity preparation implementation relatedActivity: Bool)
    (h : civilMobilisationTerritorialScope insideCity preparation implementation relatedActivity = true) : (insideCity) = true := by
  cases insideCity <;> cases preparation <;> cases implementation <;> cases relatedActivity <;> simp_all [civilMobilisationTerritorialScope]

example : civilMobilisationTerritorialScope true true true true = true := by decide
example : civilMobilisationTerritorialScope true false false false = false := by decide
```

</details>

> 第三条　国防动员坚持平战结合、军民结合、寓军于民的方针，遵循统一领导、全民参与、长期准备、重点建设、统筹兼顾、有序高效的原则。

[第 3 条 · 行政工作原则 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政工作原则。统一领导、全民参与、统筹兼顾及有序高效均是条文明列的原则 -/
def civilMobilisationGovernancePrinciples (unifiedLeadership publicParticipation balancedCoordination orderlyAndEfficient: Bool) : Bool :=
  unifiedLeadership && publicParticipation && balancedCoordination && orderlyAndEfficient

theorem civilMobilisationGovernancePrinciplesRequires3 (unifiedLeadership publicParticipation balancedCoordination orderlyAndEfficient: Bool)
    (h : civilMobilisationGovernancePrinciples unifiedLeadership publicParticipation balancedCoordination orderlyAndEfficient = true) : (unifiedLeadership && publicParticipation) = true := by
  cases unifiedLeadership <;> cases publicParticipation <;> cases balancedCoordination <;> cases orderlyAndEfficient <;> simp_all [civilMobilisationGovernancePrinciples]

example : civilMobilisationGovernancePrinciples true true true true = true := by decide
example : civilMobilisationGovernancePrinciples true true true false = false := by decide
```

</details>

> 第五条　鼓励企业事业单位、社会团体、其他组织和公民为国防动员活动提供支持和协助。

[第 5 条 · 鼓励参与的主体 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励参与的主体。鼓励企事业单位、社会团体、其他组织及公民提供支持协助 -/
def civilMobilisationEncouragedSupport (enterpriseOrInstitution communityAssociation otherOrganisation citizen providesSupportOrAssistance: Bool) : Bool :=
  (enterpriseOrInstitution || communityAssociation || otherOrganisation || citizen) && providesSupportOrAssistance

theorem civilMobilisationEncouragedSupportRequires5 (enterpriseOrInstitution communityAssociation otherOrganisation citizen providesSupportOrAssistance: Bool)
    (h : civilMobilisationEncouragedSupport enterpriseOrInstitution communityAssociation otherOrganisation citizen providesSupportOrAssistance = true) : (providesSupportOrAssistance) = true := by
  cases enterpriseOrInstitution <;> cases communityAssociation <;> cases otherOrganisation <;> cases citizen <;> cases providesSupportOrAssistance <;> simp_all [civilMobilisationEncouragedSupport]

example : civilMobilisationEncouragedSupport true true true true true = true := by decide
example : civilMobilisationEncouragedSupport true true true true false = false := by decide
```

</details>

> 第六条　市人民政府和天津警备区领导本市的国防动员工作。

[第 6 条 · 领导职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领导职责。市人民政府与天津警备区领导本市国防动员工作 -/
def civilMobilisationCityLeadership (ledByMunicipalGovernment ledByTianjinGarrison: Bool) : Bool :=
  ledByMunicipalGovernment && ledByTianjinGarrison

theorem civilMobilisationCityLeadershipRequires6 (ledByMunicipalGovernment ledByTianjinGarrison: Bool)
    (h : civilMobilisationCityLeadership ledByMunicipalGovernment ledByTianjinGarrison = true) : (ledByMunicipalGovernment) = true := by
  cases ledByMunicipalGovernment <;> cases ledByTianjinGarrison <;> simp_all [civilMobilisationCityLeadership]

example : civilMobilisationCityLeadership true true = true := by decide
example : civilMobilisationCityLeadership true false = false := by decide
```

</details>

> 第七条　市和区县国防动员委员会在上级国防动员委员会、本级人民政府和同级军事机关的领导下，负责组织、指导、协调本行政区域内国防动员工作。
> 市和区县国防动员委员会成员单位在本级国防动员委员会的统一组织、指导、协调下，负责具体承办国防动员工作。

[第 7 条 · 市及区县委员会工作职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及区县委员会工作职责。有关委员会负责组织指导协调，成员单位在其统一安排下具体承办 -/
def civilMobilisationCommitteeCoordination (organises guides coordinates memberUnitsImplement: Bool) : Bool :=
  organises && guides && coordinates && memberUnitsImplement

theorem civilMobilisationCommitteeCoordinationRequires7 (organises guides coordinates memberUnitsImplement: Bool)
    (h : civilMobilisationCommitteeCoordination organises guides coordinates memberUnitsImplement = true) : (coordinates && memberUnitsImplement) = true := by
  cases organises <;> cases guides <;> cases coordinates <;> cases memberUnitsImplement <;> simp_all [civilMobilisationCommitteeCoordination]

example : civilMobilisationCommitteeCoordination true true true true = true := by decide
example : civilMobilisationCommitteeCoordination true true true false = false := by decide
```

</details>

> 第八条　市和区县国防动员委员会办事机构，承担本级国防动员委员会的日常工作。

[第 8 条 · 办事机构的同级关系 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办事机构的同级关系。市和区县委员会办事机构承担本级委员会日常工作 -/
def civilMobilisationCommitteeRoutineWork (committeeOffice sameLevelRoutineWork: Bool) : Bool :=
  committeeOffice && sameLevelRoutineWork

theorem civilMobilisationCommitteeRoutineWorkRequires8 (committeeOffice sameLevelRoutineWork: Bool)
    (h : civilMobilisationCommitteeRoutineWork committeeOffice sameLevelRoutineWork = true) : (sameLevelRoutineWork) = true := by
  cases committeeOffice <;> cases sameLevelRoutineWork <;> simp_all [civilMobilisationCommitteeRoutineWork]

example : civilMobilisationCommitteeRoutineWork true true = true := by decide
example : civilMobilisationCommitteeRoutineWork true false = false := by decide
```

</details>

> 第九条　乡镇人民政府、街道办事处，在区县国防动员委员会的指导下，完成相应的国防动员任务。

[第 9 条 · 乡镇及街道的指导关系 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇及街道的指导关系。乡镇政府或街道办完成相应任务须受区县委员会指导 -/
def civilMobilisationLocalGuidance (townGovernment subdistrictOffice districtOrCountyCommitteeGuides: Bool) : Bool :=
  (townGovernment || subdistrictOffice) && districtOrCountyCommitteeGuides

theorem civilMobilisationLocalGuidanceRequires9 (townGovernment subdistrictOffice districtOrCountyCommitteeGuides: Bool)
    (h : civilMobilisationLocalGuidance townGovernment subdistrictOffice districtOrCountyCommitteeGuides = true) : (districtOrCountyCommitteeGuides) = true := by
  cases townGovernment <;> cases subdistrictOffice <;> cases districtOrCountyCommitteeGuides <;> simp_all [civilMobilisationLocalGuidance]

example : civilMobilisationLocalGuidance true true true = true := by decide
example : civilMobilisationLocalGuidance true true false = false := by decide
```

</details>

> 第十条　市和区县国防动员委员会在履行支援保障战争职能的同时，积极参加突发事件预防和处置工作。
> 市和区县国防动员委员会办事机构，应当根据担负的应急任务，建立与本级政府应急机制相衔接的日常联系、协调会商、信息共享、通用物资联合储备保障等制度，组织国防动员专业应急力量参加应急救援和处置工作。
> 军事机关和政府有关部门应当加强突发事件信息的沟通交流，建立健全分级对应的信息共享机制。
> 国防动员专业应急力量，应当将应急处置和救援课目列入训练内容，依照有关法律、法规以及上级命令，参加突发事件的应急救援和处置工作。

[第 10 条 · 突发事件日常联系制度 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件日常联系制度。委员会办事机构依应急任务建立与本级政府应急机制衔接的日常联系及会商制度 -/
def civilMobilisationEmergencyCoordination (routineLiaison consultationSystem connectedToSameLevelEmergencyMechanism: Bool) : Bool :=
  routineLiaison && consultationSystem && connectedToSameLevelEmergencyMechanism

theorem civilMobilisationEmergencyCoordinationRequires10 (routineLiaison consultationSystem connectedToSameLevelEmergencyMechanism: Bool)
    (h : civilMobilisationEmergencyCoordination routineLiaison consultationSystem connectedToSameLevelEmergencyMechanism = true) : (connectedToSameLevelEmergencyMechanism) = true := by
  cases routineLiaison <;> cases consultationSystem <;> cases connectedToSameLevelEmergencyMechanism <;> simp_all [civilMobilisationEmergencyCoordination]

example : civilMobilisationEmergencyCoordination true true true = true := by decide
example : civilMobilisationEmergencyCoordination true true false = false := by decide
```

</details>

> 第十二条　国防动员总体计划和国防动员总体实施预案，由市和区县国防动员委员会组织编制，报同级人民政府、军事机关审批后，报上一级国防动员委员会备案。
> 国防动员专项计划和国防动员专项实施预案，由市和区县国防动员委员会办事机构编制，报同级国防动员委员会审批后实施，并报上一级国防动员委员会办事机构备案。

[第 12 条 · 总体文件的审批备案顺序 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总体文件的审批备案顺序。总体文件经同级政府及军事机关审批后报上一级委员会备案 -/
def civilMobilisationGeneralPlanFiling (sameLevelGovernmentApproval sameLevelMilitaryAuthorityApproval upperCommitteeFilingAfterApprovals: Bool) : Bool :=
  sameLevelGovernmentApproval && sameLevelMilitaryAuthorityApproval && upperCommitteeFilingAfterApprovals

theorem civilMobilisationGeneralPlanFilingRequires12 (sameLevelGovernmentApproval sameLevelMilitaryAuthorityApproval upperCommitteeFilingAfterApprovals: Bool)
    (h : civilMobilisationGeneralPlanFiling sameLevelGovernmentApproval sameLevelMilitaryAuthorityApproval upperCommitteeFilingAfterApprovals = true) : (sameLevelGovernmentApproval && sameLevelMilitaryAuthorityApproval) = true := by
  cases sameLevelGovernmentApproval <;> cases sameLevelMilitaryAuthorityApproval <;> cases upperCommitteeFilingAfterApprovals <;> simp_all [civilMobilisationGeneralPlanFiling]

example : civilMobilisationGeneralPlanFiling true true true = true := by decide
example : civilMobilisationGeneralPlanFiling true true false = false := by decide
```

</details>

> 第十三条　市和区县国防动员委员会，定期组织国防动员工作综合检查。根据工作需要，市和区县国防动员委员会办事机构组织国防动员工作专项检查。

[第 13 条 · 专项检查职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项检查职责。办事机构根据工作需要组织专项检查 -/
def civilMobilisationSpecialAdministrativeInspection (requiredForWork organisedByCommitteeOffice: Bool) : Bool :=
  requiredForWork && organisedByCommitteeOffice

theorem civilMobilisationSpecialAdministrativeInspectionRequires13 (requiredForWork organisedByCommitteeOffice: Bool)
    (h : civilMobilisationSpecialAdministrativeInspection requiredForWork organisedByCommitteeOffice = true) : (organisedByCommitteeOffice) = true := by
  cases requiredForWork <;> cases organisedByCommitteeOffice <;> simp_all [civilMobilisationSpecialAdministrativeInspection]

example : civilMobilisationSpecialAdministrativeInspection true true = true := by decide
example : civilMobilisationSpecialAdministrativeInspection true false = false := by decide
```

</details>

> 第十四条　市和区县国防动员委员会，应当根据国防动员实施预案，按计划组织国防动员演练。
> 国防动员演练可以专门进行，也可以结合军队演习和应急演练进行。
> 市和区县国防动员委员会，应当组织任务单位、保障对象进行供需对接训练。
> 军队有关部门应当将国防动员实施预案纳入战备计划，按照职责组织实施。

[第 14 条 · 按照预案组织法定演练的行政职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L416)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按照预案组织法定演练的行政职责。市区县国防动员委员会依据实施预案按计划组织 -/
def mobilizationCommitteeAdministrativeResponsibility (municipalDistrictCountyCommittee validImplementationPlan scheduledAdministrativeOrganization : Bool) : Bool :=
  municipalDistrictCountyCommittee && validImplementationPlan && scheduledAdministrativeOrganization

theorem mobilizationCommitteeAdministrativeResponsibilityBoundary :
    mobilizationCommitteeAdministrativeResponsibility true true true = true ∧ mobilizationCommitteeAdministrativeResponsibility true true false = false := by decide

example : mobilizationCommitteeAdministrativeResponsibility true true true = true := by decide
example : mobilizationCommitteeAdministrativeResponsibility true true false = false := by decide
```

</details>

> 第二十条　市和区县人民政府兵役机关，负责组织本行政区域预备役人员的储备工作。
> 市和区县人民政府应当完善预备役人员储备的相关制度，按照规定提供训练场地、装备器材、物资经费等方面的支持和保障。

[第 20 条 · 相关制度建设职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关制度建设职责。市及区县政府在各自层级完善预备役人员储备相关制度 -/
def civilMobilisationReserveAdministration (municipalGovernment districtOrCountyGovernment improvesReservePersonnelSystem: Bool) : Bool :=
  (municipalGovernment || districtOrCountyGovernment) && improvesReservePersonnelSystem

theorem civilMobilisationReserveAdministrationRequires20 (municipalGovernment districtOrCountyGovernment improvesReservePersonnelSystem: Bool)
    (h : civilMobilisationReserveAdministration municipalGovernment districtOrCountyGovernment improvesReservePersonnelSystem = true) : (improvesReservePersonnelSystem) = true := by
  cases municipalGovernment <;> cases districtOrCountyGovernment <;> cases improvesReservePersonnelSystem <;> simp_all [civilMobilisationReserveAdministration]

example : civilMobilisationReserveAdministration true true true = true := by decide
example : civilMobilisationReserveAdministration true true false = false := by decide
```

</details>

> 第二十二条　预备役人员参加军事演习、军事训练、抢险救灾、战备执勤、大型活动安全保卫等任务时，所在单位应当为其提供条件，并保障相关福利待遇。
> 从事交通运输的单位和个人，应当优先运送执行任务的人员。

[第 22 条 · 执行所列任务时所在单位的福利义务 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执行所列任务时所在单位的福利义务。预备役人员参加所列任务期间，所在单位应提供条件并保障相关福利待遇 -/
def civilMobilisationEmployeeBenefits (coveredDuty employerProvidesConditions employerProtectsBenefits: Bool) : Bool :=
  coveredDuty && employerProvidesConditions && employerProtectsBenefits

theorem civilMobilisationEmployeeBenefitsRequires22 (coveredDuty employerProvidesConditions employerProtectsBenefits: Bool)
    (h : civilMobilisationEmployeeBenefits coveredDuty employerProvidesConditions employerProtectsBenefits = true) : (employerProtectsBenefits) = true := by
  cases coveredDuty <;> cases employerProvidesConditions <;> cases employerProtectsBenefits <;> simp_all [civilMobilisationEmployeeBenefits]

example : civilMobilisationEmployeeBenefits true true true = true := by decide
example : civilMobilisationEmployeeBenefits true true false = false := by decide
```

</details>

> 第二十七条　承担战略物资储备任务的单位，依法享受国家规定的补贴和其他政策优惠。

[第 27 条 · 储备任务的国家规定补贴 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 储备任务的国家规定补贴。承担条文所列储备任务的单位依法享有国家规定补贴和其他政策优惠 -/
def civilMobilisationStatutorySubsidy (holdsStatutoryReserveAssignment claimsNationalSubsidy claimsOtherNationalPreference: Bool) : Bool :=
  holdsStatutoryReserveAssignment && (claimsNationalSubsidy || claimsOtherNationalPreference)

theorem civilMobilisationStatutorySubsidyRequires27 (holdsStatutoryReserveAssignment claimsNationalSubsidy claimsOtherNationalPreference: Bool)
    (h : civilMobilisationStatutorySubsidy holdsStatutoryReserveAssignment claimsNationalSubsidy claimsOtherNationalPreference = true) : (holdsStatutoryReserveAssignment) = true := by
  cases holdsStatutoryReserveAssignment <;> cases claimsNationalSubsidy <;> cases claimsOtherNationalPreference <;> simp_all [civilMobilisationStatutorySubsidy]

example : civilMobilisationStatutorySubsidy true true true = true := by decide
example : civilMobilisationStatutorySubsidy true false false = false := by decide
```

</details>

> 第二十九条　本市行政区域内承担转产、扩大生产军品和维修保障任务的企业事业单位，应当根据所担负的国防动员任务，做好战时转产、扩大生产各项准备。接到市国防动员委员会命令后，应当按照军事订货合同和转产、扩大生产要求，按时交付订货，协助军队完成维修保障任务。
> 因承担转产、扩大生产军品任务造成直接经济损失的企业事业单位，应当得到补偿。

[第 29 条 · 承担任务导致直接经济损失的补偿 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承担任务导致直接经济损失的补偿。企事业单位因承担条文规定任务造成直接经济损失时，依法取得补偿 -/
def civilMobilisationDirectLossCompensation (enterpriseOrPublicInstitution lossCausedByStatutoryTask directEconomicLoss: Bool) : Bool :=
  enterpriseOrPublicInstitution && lossCausedByStatutoryTask && directEconomicLoss

theorem civilMobilisationDirectLossCompensationRequires29 (enterpriseOrPublicInstitution lossCausedByStatutoryTask directEconomicLoss: Bool)
    (h : civilMobilisationDirectLossCompensation enterpriseOrPublicInstitution lossCausedByStatutoryTask directEconomicLoss = true) : (directEconomicLoss) = true := by
  cases enterpriseOrPublicInstitution <;> cases lossCausedByStatutoryTask <;> cases directEconomicLoss <;> simp_all [civilMobilisationDirectLossCompensation]

example : civilMobilisationDirectLossCompensation true true true = true := by decide
example : civilMobilisationDirectLossCompensation true true false = false := by decide
```

</details>

> 第三十条　市和区县人民政府及其有关部门，应当按照国防保密的要求，对军品科研、生产单位采取必要的安全措施。

[第 30 条 · 机关的保密职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L244)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关的保密职责。市和区县政府及有关部门履行本条职责时遵守国防保密要求 -/
def civilMobilisationPublicConfidentialityDuty (coveredAuthority followsDefenceConfidentialityRequirements: Bool) : Bool :=
  coveredAuthority && followsDefenceConfidentialityRequirements

theorem civilMobilisationPublicConfidentialityDutyRequires30 (coveredAuthority followsDefenceConfidentialityRequirements: Bool)
    (h : civilMobilisationPublicConfidentialityDuty coveredAuthority followsDefenceConfidentialityRequirements = true) : (followsDefenceConfidentialityRequirements) = true := by
  cases coveredAuthority <;> cases followsDefenceConfidentialityRequirements <;> simp_all [civilMobilisationPublicConfidentialityDuty]

example : civilMobilisationPublicConfidentialityDuty true true = true := by decide
example : civilMobilisationPublicConfidentialityDuty true false = false := by decide
```

</details>

> 第三十二条　市和区县人民政府及军事机关，应当制定人员、物资疏散隐蔽方案，定期组织训练演练。

[第 32 条 · 政府及军事机关法定预案职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L433)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及军事机关法定预案职责。市区县政府及军事机关承担条列人员物资预案的制定与定期组织职责 -/
def governmentCoordinationForPreparedness (municipalDistrictCountyGovernment militaryAuthority preparednessPlan regularAdministrativeReview : Bool) : Bool :=
  (municipalDistrictCountyGovernment || militaryAuthority) && preparednessPlan && regularAdministrativeReview

theorem governmentCoordinationForPreparednessBoundary :
    governmentCoordinationForPreparedness true true true true = true ∧ governmentCoordinationForPreparedness true true true false = false := by decide

example : governmentCoordinationForPreparedness true true true true = true := by decide
example : governmentCoordinationForPreparedness true true true false = false := by decide
```

</details>

> 第三十三条　战争灾害发生时，市和区县人民政府应当迅速启动应急救助机制，组织各类专业力量展开抢救抢修行动，发动群众开展自救互救，尽快消除战争灾害后果，减少灾害造成的损失，恢复正常生产生活秩序。

[第 33 条 · 战争灾害应急救助责任 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L259)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战争灾害应急救助责任。战争灾害发生时，市和区县政府应迅速启动应急救助机制 -/
def civilMobilisationDisasterReliefMechanism (warDisasterOccurs competentLocalGovernment promptlyActivatesRelief: Bool) : Bool :=
  warDisasterOccurs && competentLocalGovernment && promptlyActivatesRelief

theorem civilMobilisationDisasterReliefMechanismRequires33 (warDisasterOccurs competentLocalGovernment promptlyActivatesRelief: Bool)
    (h : civilMobilisationDisasterReliefMechanism warDisasterOccurs competentLocalGovernment promptlyActivatesRelief = true) : (promptlyActivatesRelief) = true := by
  cases warDisasterOccurs <;> cases competentLocalGovernment <;> cases promptlyActivatesRelief <;> simp_all [civilMobilisationDisasterReliefMechanism]

example : civilMobilisationDisasterReliefMechanism true true true = true := by decide
example : civilMobilisationDisasterReliefMechanism true true false = false := by decide
```

</details>

> 第三十四条　国家决定实施国防动员后，市和区县人民政府应当根据支援军队作战、预防与救助战争灾害以及协助维护社会秩序等国防勤务的需要，明确担负国防勤务公民和组织的数量规模、专业种类、组织方式、具体任务和相关保障。
> 被确定担负国防勤务的组织和人员，应当按照政府和军事机关明确的任务，积极参加国防勤务。担负国防勤务人员的所在单位应当给予支持和协助。

[第 34 条 · 担负国防勤务人员所在单位的协助责任 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L274)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 担负国防勤务人员所在单位的协助责任。人员被确定担负勤务时，其所在单位应给予支持及协助 -/
def civilMobilisationEmployerAssistance (assignedCivilDuty employerSupports employerAssists: Bool) : Bool :=
  assignedCivilDuty && employerSupports && employerAssists

theorem civilMobilisationEmployerAssistanceRequires34 (assignedCivilDuty employerSupports employerAssists: Bool)
    (h : civilMobilisationEmployerAssistance assignedCivilDuty employerSupports employerAssists = true) : (employerSupports && employerAssists) = true := by
  cases assignedCivilDuty <;> cases employerSupports <;> cases employerAssists <;> simp_all [civilMobilisationEmployerAssistance]

example : civilMobilisationEmployerAssistance true true true = true := by decide
example : civilMobilisationEmployerAssistance true true false = false := by decide
```

</details>

> 第三十五条　交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等单位，应当依法担负国防勤务。
> 前款规定的单位，平时应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，配备相关专业技术装备器材，定期进行训练演练，提高专业保障队伍快速动员和执行国防勤务能力。

[第 35 条 · 承担国防勤务的法定行业主体 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L447)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承担国防勤务的法定行业主体。条列服务保障单位依法履行法定国防勤务 -/
def civilianEntitiesNationalServiceDuty (listedCivilSupportEntity statutoryNationalServiceDuty : Bool) : Bool :=
  listedCivilSupportEntity && statutoryNationalServiceDuty

theorem civilianEntitiesNationalServiceDutyBoundary :
    civilianEntitiesNationalServiceDuty true true = true ∧ civilianEntitiesNationalServiceDuty true false = false := by decide

example : civilianEntitiesNationalServiceDuty true true = true := by decide
example : civilianEntitiesNationalServiceDuty true false = false := by decide
```

</details>

> 第三十六条　市和区县国防动员委员会办事机构，根据上级要求和国防动员任务需要，编制专业保障队伍的组建计划，报本级国防动员委员会批准后实施。

[第 36 条 · 组建计划的批准程序 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L290)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组建计划的批准程序。办事机构编制组建计划并在本级委员会批准后实施 -/
def civilMobilisationCommitteePlanApproval (preparedByCommitteeOffice sameLevelCommitteeApproved approvalBeforeImplementation: Bool) : Bool :=
  preparedByCommitteeOffice && sameLevelCommitteeApproved && approvalBeforeImplementation

theorem civilMobilisationCommitteePlanApprovalRequires36 (preparedByCommitteeOffice sameLevelCommitteeApproved approvalBeforeImplementation: Bool)
    (h : civilMobilisationCommitteePlanApproval preparedByCommitteeOffice sameLevelCommitteeApproved approvalBeforeImplementation = true) : (sameLevelCommitteeApproved && approvalBeforeImplementation) = true := by
  cases preparedByCommitteeOffice <;> cases sameLevelCommitteeApproved <;> cases approvalBeforeImplementation <;> simp_all [civilMobilisationCommitteePlanApproval]

example : civilMobilisationCommitteePlanApproval true true true = true := by decide
example : civilMobilisationCommitteePlanApproval true true false = false := by decide
```

</details>

> 第三十八条　被征用的物资器材需要进行军事改造的，由市和区县人民政府会同军事机关组织承担改造任务的单位，按照使用需求进行改造。
> 被征用民用资源的返还和补偿工作，由区县人民政府组织落实。

[第 38 条 · 民用资源返还补偿职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L305)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用资源返还补偿职责。区县政府组织落实被征用民用资源的返还和补偿工作 -/
def civilMobilisationCivilResourceRestitution (districtOrCountyOrganises returnArranged compensationArranged: Bool) : Bool :=
  districtOrCountyOrganises && returnArranged && compensationArranged

theorem civilMobilisationCivilResourceRestitutionRequires38 (districtOrCountyOrganises returnArranged compensationArranged: Bool)
    (h : civilMobilisationCivilResourceRestitution districtOrCountyOrganises returnArranged compensationArranged = true) : (returnArranged && compensationArranged) = true := by
  cases districtOrCountyOrganises <;> cases returnArranged <;> cases compensationArranged <;> simp_all [civilMobilisationCivilResourceRestitution]

example : civilMobilisationCivilResourceRestitution true true true = true := by decide
example : civilMobilisationCivilResourceRestitution true true false = false := by decide
```

</details>

> 第四十条　国防动员委员会领导成员，国防动员委员会办事机构、成员单位的负责人，与国防密切相关的企业事业单位负责人，应当增强国防意识，履行国防教育职责。
> 民兵、预备役人员、兵员征集对象，应当按照规定定期接受国防动员教育。

[第 40 条 · 负责人教育职责 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L321)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责人教育职责。所列组织机构或有关企事业单位负责人应履行国防教育职责 -/
def civilMobilisationEducationResponsibility (coveredLeader nationalDefenceAwareness fulfilsEducationDuties: Bool) : Bool :=
  coveredLeader && nationalDefenceAwareness && fulfilsEducationDuties

theorem civilMobilisationEducationResponsibilityRequires40 (coveredLeader nationalDefenceAwareness fulfilsEducationDuties: Bool)
    (h : civilMobilisationEducationResponsibility coveredLeader nationalDefenceAwareness fulfilsEducationDuties = true) : (fulfilsEducationDuties) = true := by
  cases coveredLeader <;> cases nationalDefenceAwareness <;> cases fulfilsEducationDuties <;> simp_all [civilMobilisationEducationResponsibility]

example : civilMobilisationEducationResponsibility true true true = true := by decide
example : civilMobilisationEducationResponsibility true true false = false := by decide
```

</details>

> 第四十一条　国家决定实施国防动员后，国务院、中央军事委员会决定在本市范围内的部分地区实行特别措施的，由市人民政府和天津警备区组织实施。
> 市人民政府和天津警备区应当将实施特别措施的区域和时限向社会公告。
> 特别措施实施区域内的组织和个人在规定的时限内，应当服从组织实施特别措施的机关的管理。

[第 41 条 · 特别措施的公众公告 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L337)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特别措施的公众公告。组织实施机关应公告实施区域和时限 -/
def civilMobilisationSpecialMeasuresPublicNotice (municipalityAndGarrison announceArea announceDuration: Bool) : Bool :=
  municipalityAndGarrison && announceArea && announceDuration

theorem civilMobilisationSpecialMeasuresPublicNoticeRequires41 (municipalityAndGarrison announceArea announceDuration: Bool)
    (h : civilMobilisationSpecialMeasuresPublicNotice municipalityAndGarrison announceArea announceDuration = true) : (announceArea && announceDuration) = true := by
  cases municipalityAndGarrison <;> cases announceArea <;> cases announceDuration <;> simp_all [civilMobilisationSpecialMeasuresPublicNotice]

example : civilMobilisationSpecialMeasuresPublicNotice true true true = true := by decide
example : civilMobilisationSpecialMeasuresPublicNotice true true false = false := by decide
```

</details>

> 第四十二条　国务院、中央军事委员会决定不再需要实行特别措施时，市人民政府和天津警备区应当及时终止。

[第 42 条 · 特别措施的终止程序 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L354)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特别措施的终止程序。国务院、中央军委决定不再实行特别措施时，市政府及天津警备区应及时终止 -/
def civilMobilisationEndSpecialMeasures (nationalDecisionNoLongerNeeded cityAndGarrisonTerminate timely: Bool) : Bool :=
  nationalDecisionNoLongerNeeded && cityAndGarrisonTerminate && timely

theorem civilMobilisationEndSpecialMeasuresRequires42 (nationalDecisionNoLongerNeeded cityAndGarrisonTerminate timely: Bool)
    (h : civilMobilisationEndSpecialMeasures nationalDecisionNoLongerNeeded cityAndGarrisonTerminate timely = true) : (nationalDecisionNoLongerNeeded && timely) = true := by
  cases nationalDecisionNoLongerNeeded <;> cases cityAndGarrisonTerminate <;> cases timely <;> simp_all [civilMobilisationEndSpecialMeasures]

example : civilMobilisationEndSpecialMeasures true true true = true := by decide
example : civilMobilisationEndSpecialMeasures true true false = false := by decide
```

</details>

> 第四十三条　违反本办法规定，在承建的贯彻国防要求的建设项目中未按照国防要求和技术规范、标准进行设计或者施工、生产的，由市或者区县人民政府责令限期改正；逾期不改的，强制其履行义务，并可按照《天津市建设工程质量管理条例》的有关规定处以罚款。

[第 43 条 · 逾期未改的行政程序 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L369)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改的行政程序。所列违反建设项目规范行为，先由市或区县政府责令限期改正，逾期未改才强制履行 -/
def civilMobilisationCorrectionDeadline (coveredViolation orderedByCityOrDistrict deadlineExpired uncorrected: Bool) : Bool :=
  coveredViolation && orderedByCityOrDistrict && deadlineExpired && uncorrected

theorem civilMobilisationCorrectionDeadlineRequires43 (coveredViolation orderedByCityOrDistrict deadlineExpired uncorrected: Bool)
    (h : civilMobilisationCorrectionDeadline coveredViolation orderedByCityOrDistrict deadlineExpired uncorrected = true) : (orderedByCityOrDistrict && deadlineExpired && uncorrected) = true := by
  cases coveredViolation <;> cases orderedByCityOrDistrict <;> cases deadlineExpired <;> cases uncorrected <;> simp_all [civilMobilisationCorrectionDeadline]

example : civilMobilisationCorrectionDeadline true true true true = true := by decide
example : civilMobilisationCorrectionDeadline true true true false = false := by decide
```

</details>

> 第四十六条　本办法自2015年2月1日起施行。
> - 1930 -
> - 1929 -

[第 46 条 · 何时开始施行 · 查看 Lean 形式化](天津市实施《中华人民共和国国防动员法》办法.lean#L384)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。从2015年2月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def civilMobilisationCommencedBy (date : Nat) : Prop :=
  20150201 ≤ date

theorem civilMobilisationCommencementBoundary :
    civilMobilisationCommencedBy 20150201 ∧ ¬ civilMobilisationCommencedBy 20150131 := by
  unfold civilMobilisationCommencedBy
  decide

example : civilMobilisationCommencedBy 20150201 := by
  unfold civilMobilisationCommencedBy
  decide
example : ¬ civilMobilisationCommencedBy 20150131 := by
  unfold civilMobilisationCommencedBy
  decide
```

</details>

### [天津市实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第十条　居民委员会由主任、副主任和委员共五至九人组成。
> 多民族居住地区的居民委员会中，应当有人数较少的民族的成员。

[第 10 条 · 居民委员会人数和多民族地区代表要求 · 查看 Lean 形式化](天津市实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会人数和多民族地区代表要求。主任、副主任和委员共五至九人，多民族居住地区还须有人数较少的民族的成员 -/
def committeeCompositionCompliant
    (members : Nat) (multiethnicArea hasLessNumerousEthnicMember : Bool) : Bool :=
  decide (5 ≤ members ∧ members ≤ 9) &&
    (!multiethnicArea || hasLessNumerousEthnicMember)

theorem minorityMembershipRequiredInMultiethnicArea (members : Nat) :
    committeeCompositionCompliant members true false = false := by
  simp [committeeCompositionCompliant]

example : committeeCompositionCompliant 5 true true = true := by decide
example : committeeCompositionCompliant 9 true false = false := by decide
example : committeeCompositionCompliant 10 false false = false := by decide
```

</details>

> 第十四条　居民委员会组成人员的候选人，可以由居民委员会换届选举工作领导小组推荐，也可以由选民十人以上、户代表五人以上或者居民小组代表三人以上联合提名。对所提候选人应反复酝酿协商，根据较多数选民的意愿，确定正式候选人。正式候选人名单应当在选举日前张榜公布。

[第 14 条 · 候选人的推荐与联合提名 · 查看 Lean 形式化](天津市实施《中华人民共和国城市居民委员会组织法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选人的推荐与联合提名。换届选举工作领导小组推荐，或者由十名选民、五名户代表、三名居民小组代表中任一种达到最低人数联合提名 -/
def candidateProposed (leadershipRecommendation : Bool)
    (voters householdDelegates groupDelegates : Nat) : Bool :=
  leadershipRecommendation ||
    decide (10 ≤ voters ∨ 5 ≤ householdDelegates ∨ 3 ≤ groupDelegates)

theorem subthresholdCountsRequireLeadershipRecommendation
    (voters householdDelegates groupDelegates : Nat)
    (voterCount : voters < 10) (householdCount : householdDelegates < 5)
    (groupCount : groupDelegates < 3) :
    candidateProposed false voters householdDelegates groupDelegates = false := by
  simp [candidateProposed, Nat.not_le.mpr voterCount, Nat.not_le.mpr householdCount,
    Nat.not_le.mpr groupCount]

example : candidateProposed false 0 0 3 = true := by decide
example : candidateProposed false 9 4 2 = false := by decide
```

</details>

### [天津市实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff)

索引公布日 2012-09-11。

> 第四条　归侨身份由市人民政府负责侨务工作的机构根据本人申请审核认定；侨眷身份由其常住户口所在地的区、县人民政府负责侨务工作的机构根据本人申请审核认定。
> 同华侨、归侨有五年以上扶养关系的其他亲属，在申请确认侨眷身份时，应当提供由公证机构出具的具有五年以上扶养关系且仍保持扶养关系的证明。

[第 4 条 · 以扶养关系为依据申请确认侨眷身份的其他亲属 · 查看 Lean 形式化](天津市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以扶养关系为依据申请确认侨眷身份的其他亲属。核验公证机构出具、五年以上和仍保持扶养关系三项证明条件。 -/
def supportProofSufficient (years : Nat) (issuedByNotary ongoing : Bool) : Bool :=
  decide (5 ≤ years) && issuedByNotary && ongoing

theorem fiveYearsMeetsDurationThreshold (issuedByNotary ongoing : Bool) :
    supportProofSufficient 5 issuedByNotary ongoing = (issuedByNotary && ongoing) := by
  rfl

example : supportProofSufficient 5 true true = true := by decide
example : supportProofSufficient 4 true true = false := by decide
example : supportProofSufficient 8 true false = false := by decide
```

</details>

> 第十一条　归侨、侨眷境外亲友向本市捐赠财产的，市和区、县人民政府负责侨务工作的机构应捐赠人的请求协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并依法对捐赠财产的使用与管理进行监督。
> 受赠人应当依法使用和管理受赠财产，并按照本市有关规定将受赠财产的使用和管理措施，报送市或者区、县人民政府负责侨务工作的机构备案。
> 改变捐赠财产用途的，受赠人应当征得捐赠人同意。

[第 11 条 · 归侨、侨眷境外亲友向本市捐赠财产的用途变更 · 查看 Lean 形式化](天津市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归侨、侨眷境外亲友向本市捐赠财产的用途变更。本条所涉财产发生用途变更时，受赠人应征得捐赠人同意。 -/
def donationUseChangeComplies (coveredDonation changesUse donorConsents : Bool) : Bool :=
  !(coveredDonation && changesUse) || donorConsents

theorem missingConsentForCoveredChange (changesUse : Bool) :
    donationUseChangeComplies true changesUse false = !changesUse := by
  cases changesUse <;> rfl

example : donationUseChangeComplies true true true = true := by decide
example : donationUseChangeComplies true true false = false := by decide
```

</details>

### [天津市实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第十五条　村民代表会议有三分之二以上组成人员参加方可举行，所作决定应当经到会人员的过半数同意。
>   村民代表会议决定的事项，应当及时向村民公布。

[第 15 条 · 第一款村民代表会议 · 查看 Lean 形式化](天津市实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款村民代表会议。参会组成人数至少达到全体组成人数的三分之二且同意票超过到会人数的一半时，满足会议举行及决定的两个比例门槛 -/
def representativeDecisionThresholds (members present votesFor : Nat) : Prop :=
  2 * members ≤ 3 * present ∧ present < 2 * votesFor

theorem decisionFailsWithoutQuorum (members present votesFor : Nat)
    (belowQuorum : 3 * present < 2 * members) :
    ¬ representativeDecisionThresholds members present votesFor := by
  intro thresholds
  exact (Nat.not_le_of_gt belowQuorum) thresholds.1

example : representativeDecisionThresholds 30 20 11 := by
  unfold representativeDecisionThresholds
  decide

example : ¬ representativeDecisionThresholds 30 20 10 := by
  unfold representativeDecisionThresholds
  decide
```

</details>

### [天津市实施《中华人民共和国森林法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第二条　在本市行政区域内从事森林资源的培育种植、采伐利用、经营管理的，都必须遵守本办法。

[第 2 条 · 适用范围 · 查看 Lean 形式化](天津市实施《中华人民共和国森林法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。在天津市辖区从事列明的林业活动须遵守本办法 -/
inductive ForestActivity where
  | cultivation | harvesting | management | other
  deriving DecidableEq

def forestRulesApply (inCity : Bool) (activity : ForestActivity) : Bool :=
  inCity && decide (activity ≠ .other)

theorem forestManagementInCity : forestRulesApply true .management = true := by decide
example : forestRulesApply true .cultivation = true := by decide
example : forestRulesApply false .harvesting = false := by decide
```

</details>

> 第二十七条　市和区、县林业行政主管部门负责组织森林病虫害防治工作。
> 森林、林木经营单位或者个人，发现其经营管理的森林、林木可能发生或者已经发生病虫害，应当及时进行防治，并报告当地林业行政主管部门；发生严重森林病虫害时，当地人民政府应当采取措施，组织除治；发生危险性检疫病虫害时，经市人民政府批准，可以在发生疫情的地区设立临时性森林病虫害检疫检查站，防止疫情蔓延。
> 市林业行政主管部门负责规定森林植物的补充检疫对象，并负责对森林植物进行检疫。

[第 27 条 · 组织和报告职责 · 查看 Lean 形式化](天津市实施《中华人民共和国森林法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织和报告职责。市和区县林业主管部门组织工作，经营者发现可能或已发生的情形应及时向当地林业主管部门报告 -/
inductive ForestryAuthority where
  | city | districtOrCounty | other
  deriving DecidableEq

def organizesForestProtection (authority : ForestryAuthority) : Bool :=
  decide (authority ≠ .other)

def timelyLocalForestReport (managed possible occurred : Bool) : Bool :=
  managed && (possible || occurred)

def localGovernmentOrganizesResponse (seriousForestIncident : Bool) (localGovernment : Bool) : Bool :=
  seriousForestIncident && localGovernment

def approvesTemporaryQuarantineStation (cityGovernment : Bool) (dangerousQuarantineIncident : Bool) : Bool :=
  cityGovernment && dangerousQuarantineIncident

def handlesSupplementalQuarantineDesignation (authority : ForestryAuthority) : Bool :=
  decide (authority = .city)

theorem possibleIncidentRequiresReport : timelyLocalForestReport true true false = true := by decide
example : organizesForestProtection .districtOrCounty = true := by decide
example : timelyLocalForestReport false true true = false := by decide
```

</details>

> 第四十二条　森林火灾消防、森林病虫害防治、林业执法和森林资源的清查、保护管理所需经费，列入各级财政预算。

[第 42 条 · 财政预算 · 查看 Lean 形式化](天津市实施《中华人民共和国森林法》办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。所列林业公共事务经费纳入各级财政预算 -/
inductive ForestryExpense where
  | firefighting | pestControl | enforcement | inventory | resourceProtection | other
  deriving DecidableEq

def includedInFiscalBudgets (expense : ForestryExpense) : Bool :=
  decide (expense ≠ .other)

theorem inventoryExpenseBudgeted : includedInFiscalBudgets .inventory = true := by decide
example : includedInFiscalBudgets .enforcement = true := by decide
example : includedInFiscalBudgets .other = false := by decide
```

</details>

### [天津市实施《中华人民共和国母婴保健法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4)

索引公布日 2017-07-26，施行日 2017-07-26。

> 第二条　母婴保健工作应当以预防为主，面向群体、面向基层，实行以保健为中心、保健与临床相结合、医疗保健服务与自我保健相结合的原则。

[第 2 条 · 工作原则 · 查看 Lean 形式化](天津市实施《中华人民共和国母婴保健法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。六项法定工作原则共同适用 -/
def followsHealthPrinciples (prevention population community healthFocus clinicalIntegration selfCareIntegration : Bool) : Bool :=
  prevention && population && community && healthFocus && clinicalIntegration && selfCareIntegration

theorem principlesRequireCommunityFocus (p g h c s : Bool) :
    followsHealthPrinciples p g false h c s = false := by
  simp [followsHealthPrinciples]
example : followsHealthPrinciples true true true true true true = true := by decide
example : followsHealthPrinciples true true true true false true = false := by decide
```

</details>

> 第十三条　孕产期保健包括为育龄妇女和孕产妇提供孕前保健、孕期保健、分娩期保健、产褥期保健，以及影响妇女孕产期健康的主要疾病预防与干预等服务。

[第 13 条 · 服务范围 · 查看 Lean 形式化](天津市实施《中华人民共和国母婴保健法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务范围。以服务阶段和期间主要健康问题服务类别表示孕产期保健范围 -/
inductive MaternalService where
  | preconception | pregnancy | childbirth | postpartum | principalHealthProblems | other
  deriving DecidableEq

def maternalServiceIncluded (service : MaternalService) : Bool :=
  decide (service ≠ .other)

theorem postpartumCareInScope : maternalServiceIncluded .postpartum = true := by decide
example : maternalServiceIncluded .preconception = true := by decide
example : maternalServiceIncluded .other = false := by decide
```

</details>

> 第二十二条　本市将婴儿保健服务普及到六周岁以下幼儿。
> 婴幼儿保健包括新生儿保健、六周岁以下幼儿健康管理、缺陷疾病筛查和管理、托儿所和幼儿园卫生保健，以及影响婴幼儿身心健康的常见病、多发病防治。

[第 22 条 · 服务普及年龄 · 查看 Lean 形式化](天津市实施《中华人民共和国母婴保健法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务普及年龄。采用已满周岁表示未满六周岁的普及边界 -/
def childServiceAgeEligible (completedYears : Nat) : Bool :=
  decide (completedYears < 6)

inductive ChildHealthService where
  | newbornCare | ageBasedManagement | screeningAndManagement | nurseryAndKindergartenCare
  | commonHealthConditions | other
  deriving DecidableEq

def listedChildHealthService (service : ChildHealthService) (completedYears : Nat) : Bool :=
  match service with
  | .ageBasedManagement => childServiceAgeEligible completedYears
  | .other => false
  | _ => true

theorem ageSixOutsideExtension : childServiceAgeEligible 6 = false := by decide
example : childServiceAgeEligible 5 = true := by decide
example : childServiceAgeEligible 7 = false := by decide
```

</details>

> 第三十四条　市和区卫生计生行政部门设母婴保健监督员，负责母婴保健工作的监督检查。

[第 34 条 · 监督职责 · 查看 Lean 形式化](天津市实施《中华人民共和国母婴保健法》办法.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督职责。市和区卫生计生行政部门设置母婴保健监督员并由监督员执行监督检查 -/
inductive HealthDepartment where
  | cityHealth | districtHealth | other
  deriving DecidableEq

def mustAppointHealthInspectionSupervisor (department : HealthDepartment) : Bool :=
  decide (department ≠ .other)

theorem districtHealthSupervisorRequired :
    mustAppointHealthInspectionSupervisor .districtHealth = true := by decide
example : mustAppointHealthInspectionSupervisor .cityHealth = true := by decide
example : mustAppointHealthInspectionSupervisor .other = false := by decide
```

</details>

### [天津市实施《中华人民共和国水土保持法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第二十二条　生产建设项目在建设过程中发生的水土保持费用，从基本建设投资中列支；在生产过程中发生的水土保持费用，从企业成本费用中列支。

[第 22 条 · 水土保持费用分类列支 · 查看 Lean 形式化](天津市实施《中华人民共和国水土保持法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持费用分类列支。建设过程中列基本建设投资，生产过程中列企业成本 -/
def soilWaterConservationExpenseSource (constructionStage capitalConstructionInvestment productionStage enterpriseOperatingCost : Bool) : Bool :=
  (constructionStage && capitalConstructionInvestment) || (productionStage && enterpriseOperatingCost)

theorem soilWaterConservationExpenseSourceBoundary :
    soilWaterConservationExpenseSource true true true true = true ∧ soilWaterConservationExpenseSource true false true false = false := by decide

example : soilWaterConservationExpenseSource true true true true = true := by decide
example : soilWaterConservationExpenseSource true false true false = false := by decide
```

</details>

### [天津市实施《中华人民共和国种子法》办法](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a)

索引公布日 2018-09-29，施行日 2018-11-01。

> 第十二条　种质资源保护区或者种质资源保护地内禁止以下行为：
> （一）采集或者采伐种质资源；
> （二）狩猎、放牧、开垦、烧荒、采矿等；
> （三）倾倒废弃物、排放污水和有毒有害物质；
> （四）引进新的物种；
> （五）其他危害种质资源的行为。

[第 12 条 · 保护区保护地内禁止倾倒排放 · 查看 Lean 形式化](天津市实施《中华人民共和国种子法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区保护地内禁止倾倒排放。种质资源保护区或保护地内禁止倾倒废物排放污水及有毒有害物质 -/
def seedResourceZonePollutionBan (resourceReserve protectedSite wasteDumping sewageDischarge toxicDischarge : Bool) : Bool :=
  (resourceReserve || protectedSite) && (wasteDumping || sewageDischarge || toxicDischarge)

theorem seedResourceZonePollutionBanBoundary :
    seedResourceZonePollutionBan true true true true true = true ∧ seedResourceZonePollutionBan false false true true true = false := by decide

example : seedResourceZonePollutionBan true true true true true = true := by decide
example : seedResourceZonePollutionBan false false true true true = false := by decide
```

</details>

> 第二十二条　经备案引种的品种被原审定省、自治区、直辖市撤销审定的，停止在本市推广、销售。

[第 22 条 · 原审定撤销后的推广销售停止 · 查看 Lean 形式化](天津市实施《中华人民共和国种子法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原审定撤销后的推广销售停止。备案引种品种原省级审定撤销的停止在天津推广销售 -/
def revokedSeedVarietySaleStopped (introducedByFiling revokedByOriginalProvince inTianjin promotion sale : Bool) : Bool :=
  introducedByFiling && revokedByOriginalProvince && inTianjin && (promotion || sale)

theorem revokedSeedVarietySaleStoppedBoundary :
    revokedSeedVarietySaleStopped true true true true true = true ∧ revokedSeedVarietySaleStopped true true false true true = false := by decide

example : revokedSeedVarietySaleStopped true true true true true = true := by decide
example : revokedSeedVarietySaleStopped true true false true true = false := by decide
```

</details>

> 第四十条　市和区人民政府采取措施，支持育种研究、种源农业基础建设、培育“育繁推一体化”企业，促进现代农作物种业发展。

[第 40 条 · 市区政府种业支持职责 · 查看 Lean 形式化](天津市实施《中华人民共和国种子法》办法.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区政府种业支持职责。市政府及区政府采取措施支持育种科研、种业基础建设和一体化企业 -/
def publicSeedIndustrySupport (municipalGovernment districtGovernment breedingResearchSupport seedInfrastructure integratedSeedEnterpriseSupport : Bool) : Bool :=
  (municipalGovernment || districtGovernment) && (breedingResearchSupport || seedInfrastructure || integratedSeedEnterpriseSupport)

theorem publicSeedIndustrySupportBoundary :
    publicSeedIndustrySupport true true true true true = true ∧ publicSeedIndustrySupport false false true true true = false := by decide

example : publicSeedIndustrySupport true true true true true = true := by decide
example : publicSeedIndustrySupport false false true true true = false := by decide
```

</details>

> 第四十三条　扶持专业化良种繁育基地建设，鼓励种子企业建立稳定的种子生产基地。

[第 43 条 · 良种基地和企业生产基地扶持 · 查看 Lean 形式化](天津市实施《中华人民共和国种子法》办法.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 良种基地和企业生产基地扶持。扶持专业良种繁育基地，鼓励种子企业建立稳定生产基地 -/
def seedBasePublicSupport (specializedImprovedSeedBase seedEnterprise stableProductionBase : Bool) : Bool :=
  specializedImprovedSeedBase || (seedEnterprise && stableProductionBase)

theorem seedBasePublicSupportBoundary :
    seedBasePublicSupport true true true = true ∧ seedBasePublicSupport false true false = false := by decide

example : seedBasePublicSupport true true true = true := by decide
example : seedBasePublicSupport false true false = false := by decide
```

</details>

### [天津市实施《中华人民共和国老年人权益保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59)

索引公布日 1998-11-24。

> 第十五条　各级人民政府根据条件，可以在参观、游览、乘坐公共交通工具等方面，对老年人给予优待和照顾。
> 七十周岁以上的老年人，凭本人的《居民身份证》，游览公园免收门票费（不包括园内门票）；观看日场电影享受半费优待。

[第 15 条 · 第二款游园门票与日场电影优待 · 查看 Lean 形式化](天津市实施《中华人民共和国老年人权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款游园门票与日场电影优待。年满七十周岁且凭本人居民身份证时，公园入园门票免收，日场电影半费，园内门票不在免收范围 -/
inductive Activity where
  | parkAdmission | internalParkTicket | daytimeFilm
  deriving DecidableEq

inductive TicketBenefit where
  | freeAdmission | halfPrice | noBenefit
  deriving DecidableEq

def ticketBenefit (age : Nat) (ownResidentId : Bool) (activity : Activity) : TicketBenefit :=
  if decide (70 ≤ age) && ownResidentId then
    match activity with
    | .parkAdmission => .freeAdmission
    | .daytimeFilm => .halfPrice
    | .internalParkTicket => .noBenefit
  else .noBenefit

theorem internalParkTicketExcluded (age : Nat) (ownResidentId : Bool) :
    ticketBenefit age ownResidentId .internalParkTicket = .noBenefit := by
  unfold ticketBenefit
  split <;> rfl

example : ticketBenefit 70 true .parkAdmission = .freeAdmission := by decide
example : ticketBenefit 70 true .daytimeFilm = .halfPrice := by decide
example : ticketBenefit 69 true .parkAdmission = .noBenefit := by decide
example : ticketBenefit 71 false .daytimeFilm = .noBenefit := by decide
```

</details>

### [天津市实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a)

索引公布日 1990-04-18。

> 第七条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的公安分局、县公安局；游行、示威路线和集会地点跨越两个以上区、县的，主管机关为市公安局。

[第 7 条 · 跨区县游行示威路线及集会地点的主管机关 · 查看 Lean 形式化](天津市实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区县游行示威路线及集会地点的主管机关。一般由举行地公安分局或县公安局主管，跨两个以上区县由市公安局主管 -/
def cityPublicSecurityJurisdiction (coveredAssemblyMarchOrDemonstration crossesAtLeastTwoDistrictsOrCounties : Bool) : Bool :=
  coveredAssemblyMarchOrDemonstration && crossesAtLeastTwoDistrictsOrCounties

theorem cityPublicSecurityJurisdictionBoundary :
    cityPublicSecurityJurisdiction true true = true ∧ cityPublicSecurityJurisdiction true false = false := by decide

example : cityPublicSecurityJurisdiction true true = true := by decide
example : cityPublicSecurityJurisdiction true false = false := by decide
```

</details>

> 第八条　在本市举行集会、游行、示威，除《中华人民共和国集会游行示威法》第七条第二款规定不需要申请的以外，必须依法向主管机关提出书面申请并获得许可。

[第 8 条 · 集会游行示威书面申请许可与例外 · 查看 Lean 形式化](天津市实施《中华人民共和国集会游行示威法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集会游行示威书面申请许可与例外。在天津举行且不属于国家法规定免申请情形的须书面申请并获许可 -/
def assemblyWrittenPermitRequired (insideTianjin assemblyMarchOrDemonstration nationalStatutoryExemption : Bool) : Bool :=
  insideTianjin && assemblyMarchOrDemonstration && !nationalStatutoryExemption

theorem assemblyWrittenPermitRequiredBoundary :
    assemblyWrittenPermitRequired true true false = true ∧ assemblyWrittenPermitRequired true true true = false := by decide

example : assemblyWrittenPermitRequired true true false = true := by decide
example : assemblyWrittenPermitRequired true true true = false := by decide
```

</details>

> 第二十二条　集会、游行、示威在国家机关、军事机关、广播电台、电视台等单位所在地附近举行或者经过的，公安机关可以在国家机关、军事机关、广播电台、电视台等单位附近设置临时警戒线，未经人民警察许可，任何人不得逾越。
> 临时警戒线为有金黄色标志的警戒柱、警戒带、警戒栏，以及警戒标兵线等。

[第 22 条 · 依法设置临时警戒线的行政权限 · 查看 Lean 形式化](天津市实施《中华人民共和国集会游行示威法》办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法设置临时警戒线的行政权限。公安机关可在所列单位附近有活动时依法设置临时警戒线，逾越须获许可 -/
def publicAssemblyTemporaryBoundaryPermission (coveredEventNearListedInstitution publicSecurityAuthority lawfulTemporaryBoundary : Bool) : Bool :=
  coveredEventNearListedInstitution && publicSecurityAuthority && lawfulTemporaryBoundary

theorem publicAssemblyTemporaryBoundaryPermissionBoundary :
    publicAssemblyTemporaryBoundaryPermission true true true = true ∧ publicAssemblyTemporaryBoundaryPermission true true false = false := by decide

example : publicAssemblyTemporaryBoundaryPermission true true true = true := by decide
example : publicAssemblyTemporaryBoundaryPermission true true false = false := by decide
```

</details>

### [天津市实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9)

索引公布日 2018-03-29，施行日 2018-03-29。

> 第九条　宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。
> 宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
> 举行宣誓仪式，在场人员应当肃立，举止庄重，奏唱中华人民共和国国歌。
> 负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对具体事项作出规定。

[第 9 条 · 第一款集体宣誓 · 查看 Lean 形式化](天津市实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款集体宣誓。集体宣誓须由一人领誓，领誓人与其他宣誓人分别依规定完成动作和诵读 -/
def collectiveOathCheck (leaders : Nat)
    (leaderLeftOnConstitution leaderRightFist leaderRecites
      othersInOrder othersRightFist othersRepeat : Bool) : Bool :=
  (leaders == 1) && leaderLeftOnConstitution && leaderRightFist && leaderRecites &&
    othersInOrder && othersRightFist && othersRepeat

theorem twoLeadersFail :
    collectiveOathCheck 2 true true true true true true = false := by decide

example : collectiveOathCheck 1 true true true true true true = true := by decide
example : collectiveOathCheck 1 true true true true true false = false := by decide
```

</details>

### [天津市审计监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8)

索引公布日 2009-11-19。

> 第七条　审计机关接受干部管理部门的委托，对国家机关和依法属于审计监督对象的其他单位的主要负责人任职期间应负经济责任的履行情况，进行经济责任审计。

[第 7 条 · 审计委托和任期事项 · 查看 Lean 形式化](天津市审计监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计委托和任期事项。受干部管理部门委托，审计监督对象主要负责人任内经济责任履行情况 -/
def economicResponsibilityAudit (auditAuthority entrustedByCadreManagement auditedUnit principalOfficer economicResponsibilityDuringTenure : Bool) : Bool :=
  auditAuthority && entrustedByCadreManagement && auditedUnit && principalOfficer && economicResponsibilityDuringTenure

theorem economicResponsibilityAuditBoundary :
    economicResponsibilityAudit true true true true true = true ∧ economicResponsibilityAudit true true true true false = false := by decide

example : economicResponsibilityAudit true true true true true = true := by decide
example : economicResponsibilityAudit true true true true false = false := by decide
```

</details>

### [天津市家庭医生签约服务若干规定](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第七条　家庭医生团队应当由家庭医生、护理人员和公共卫生人员组成，并可以根据居民健康需求和签约服务内容，选配具备相应资质的其他人员作为成员。
> 家庭医生团队原则上由家庭医生担任团队负责人。

[第 7 条 · 第一款家庭医生团队的人员组成 · 查看 Lean 形式化](天津市家庭医生签约服务若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款家庭医生团队的人员组成。团队应当配备家庭医生、护理人员和公共卫生人员。选配的其他人员须具有相应资质。 -/
def teamCompositionSatisfied (hasDoctor hasNurse hasPublicHealth selectedExtras extrasQualified : Prop) : Prop :=
  hasDoctor ∧ hasNurse ∧ hasPublicHealth ∧ (selectedExtras → extrasQualified)

theorem optionalStaffCannotReplacePublicHealthStaff
    {hasDoctor hasNurse hasPublicHealth selectedExtras extrasQualified : Prop}
    (noPublicHealth : ¬ hasPublicHealth) :
    ¬ teamCompositionSatisfied hasDoctor hasNurse hasPublicHealth selectedExtras extrasQualified := by
  intro satisfied
  exact noPublicHealth satisfied.2.2.1

example : teamCompositionSatisfied True True True False False :=
  ⟨trivial, trivial, trivial, False.elim⟩

example : ¬ teamCompositionSatisfied True True True True False := by
  intro satisfied
  exact satisfied.2.2.2 trivial
```

</details>

### [天津市少数民族权益保障规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688)

索引公布日 2013-11-07。

> 第十条　少数民族人口占全村总人口百分之三十以上的村，经村民会议讨论通过，并经所在乡、镇人民政府同意后，报区、县人民政府认定为民族村，并报市民族事务工作部门备案。

[第 10 条 · 民族村报请区县政府认定的前置条件 · 查看 Lean 形式化](天津市少数民族权益保障规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族村报请区县政府认定的前置条件。按人口比例、村民会议通过及所在乡镇政府同意判断报请认定的前置条件。 -/
def canSubmitEthnicVillageRecognition (minorityPopulation totalPopulation : Nat)
    (assemblyApproved townshipAgreed : Bool) : Prop :=
  0 < totalPopulation ∧ minorityPopulation ≤ totalPopulation ∧
    30 * totalPopulation ≤ 100 * minorityPopulation ∧
    assemblyApproved = true ∧ townshipAgreed = true

theorem village_submission_requires_township_consent (minorityPopulation totalPopulation : Nat)
    (assemblyApproved : Bool) :
    ¬ canSubmitEthnicVillageRecognition minorityPopulation totalPopulation assemblyApproved false := by
  intro eligible
  have consent : false = true := eligible.2.2.2.2
  contradiction

example : canSubmitEthnicVillageRecognition 30 100 true true := by
  unfold canSubmitEthnicVillageRecognition
  decide

example : ¬ canSubmitEthnicVillageRecognition 29 100 true true := by
  unfold canSubmitEthnicVillageRecognition
  decide
```

</details>

### [天津市市场主体登记管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429)

索引公布日 2022-01-07，施行日 2022-03-01。

> 第九条　市场主体只能登记一个住所或者主要经营场所。
> 本市市场主体在住所或者主要经营场所外有多个符合规定的实际经营场所，可以自主选择在登记地或者其他实际经营场所所在地的市场监督管理部门申报多址信息，免于设立分支机构。国家和本市另有规定的除外。

[第 9 条 · 多址信息申报的分支机构豁免 · 查看 Lean 形式化](天津市市场主体登记管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多址信息申报的分支机构豁免。本市市场主体在登记的住所或主要经营场所之外有两个以上符合规定的实际经营场所时，可选择登记地或其他实际经营场所所在地申报，国家或本市另有规定的情形除外。 -/
inductive MultiSiteFilingOffice where
  | registrationPlace
  | otherOperatingPlace
  | elsewhere
  deriving DecidableEq

def canFileWithoutSettingUpBranches (localEntity specialProvision : Bool)
    (qualifyingAdditionalSites : Nat) (office : MultiSiteFilingOffice) : Prop :=
  localEntity = true ∧ 2 ≤ qualifyingAdditionalSites ∧
    (office = .registrationPlace ∨ office = .otherOperatingPlace) ∧ specialProvision = false

theorem specialProvisionPrecludesBranchExemption (localEntity : Bool)
    (sites : Nat) (office : MultiSiteFilingOffice) :
    ¬ canFileWithoutSettingUpBranches localEntity true sites office := by
  simp [canFileWithoutSettingUpBranches]

example : canFileWithoutSettingUpBranches true false 2 .otherOperatingPlace := by
  unfold canFileWithoutSettingUpBranches
  decide
example : ¬ canFileWithoutSettingUpBranches true false 1 .registrationPlace := by
  unfold canFileWithoutSettingUpBranches
  decide
example : ¬ canFileWithoutSettingUpBranches true false 3 .elsewhere := by
  unfold canFileWithoutSettingUpBranches
  decide
```

</details>

### [天津市平安建设条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44)

索引公布日 2026-05-22，施行日 2026-05-22。

> 第二十条　鼓励公民积极参与平安建设，对平安建设工作提出意见和建议。
> 各级人民政府、有关部门应当拓宽公民参与平安建设工作的渠道，搭建多种形式的参与平台，健全服务诉求处理机制，对于公民反映的诉求和意见建议，应当及时受理并反馈。

[第 20 条 · 第二款公民诉求和意见建议的办理 · 查看 Lean 形式化](天津市平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公民诉求和意见建议的办理。对公民反映的诉求或意见建议，相关政府或部门应当及时受理并反馈 -/
inductive CitizenSubmission where
  | request | suggestion | other
  deriving DecidableEq

def article20HandlingCompliant (fromCitizen : Bool) (submission : CitizenSubmission)
    (timelyAcceptance timelyFeedback : Bool) : Prop :=
  (fromCitizen = true ∧ (submission = .request ∨ submission = .suggestion)) →
    timelyAcceptance = true ∧ timelyFeedback = true

theorem citizenSuggestionRequiresFeedbackInAdditionToAcceptance :
    ¬ article20HandlingCompliant true .suggestion true false := by
  intro handling
  have feedback := (handling ⟨rfl, Or.inr rfl⟩).2
  cases feedback

example : article20HandlingCompliant true .request true true := by
  unfold article20HandlingCompliant
  decide

example : ¬ article20HandlingCompliant true .request false true := by
  unfold article20HandlingCompliant
  decide

example : article20HandlingCompliant false .request false false := by
  unfold article20HandlingCompliant
  decide
```

</details>

> 第二十一条　本市加强维护国家政治安全工作体系和能力建设，严密防范和依法打击各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害国家政治安全的违法犯罪行为。

[第 21 条 · 国家政治安全体系和依法治理 · 查看 Lean 形式化](天津市平安建设条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家政治安全体系和依法治理。本市加强国家政治安全体系和能力建设并依法履行治理职责 -/
def municipalPoliticalSafetyGovernance (municipalResponsibility politicalSafetySystem capacityDevelopment lawfulEnforcement : Bool) : Bool :=
  municipalResponsibility && politicalSafetySystem && capacityDevelopment && lawfulEnforcement

theorem municipalPoliticalSafetyGovernanceBoundary :
    municipalPoliticalSafetyGovernance true true true true = true ∧ municipalPoliticalSafetyGovernance true true true false = false := by decide

example : municipalPoliticalSafetyGovernance true true true true = true := by decide
example : municipalPoliticalSafetyGovernance true true true false = false := by decide
```

</details>

> 第二十三条　本市加强反间谍安全防范工作，建设国家安全人民防线，开展反间谍安全防范宣传教育，依靠人民群众的支持，动员、组织人民群众依法防范、制止间谍行为和其他危害国家安全的行为。

[第 23 条 · 国家安全群众教育职责 · 查看 Lean 形式化](天津市平安建设条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家安全群众教育职责。开展反间谍安全防范宣传教育并依法组织社会参与 -/
def publicNationalSecurityEducation (municipalAuthority publicEducation lawfulCommunityParticipation : Bool) : Bool :=
  municipalAuthority && publicEducation && lawfulCommunityParticipation

theorem publicNationalSecurityEducationBoundary :
    publicNationalSecurityEducation true true true = true ∧ publicNationalSecurityEducation true true false = false := by decide

example : publicNationalSecurityEducation true true true = true := by decide
example : publicNationalSecurityEducation true true false = false := by decide
```

</details>

> 第六十条　本市推进大数据、云计算、人工智能等信息技术与平安建设的深度融合，深化公安专业平台、公共安全视频监控系统的建设和联网应用，推进交通、警务、消防、城市管理、市场监管、安全生产、生态环保等平安建设重点领域的智能化建设，提升预测社会需求、预判社会发展、预警社会风险的智慧治理水平。

[第 60 条 · 平安建设信息技术治理 · 查看 Lean 形式化](天津市平安建设条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平安建设信息技术治理。推进信息技术同交通、消防、城管、市场和生态等公共治理协同 -/
def digitalPublicGovernance (digitalPublicSafetyProgram transport fireServices urbanManagement marketOversight environmentalProtection : Bool) : Bool :=
  digitalPublicSafetyProgram && (transport || fireServices || urbanManagement || marketOversight || environmentalProtection)

theorem digitalPublicGovernanceBoundary :
    digitalPublicGovernance true true true true true true = true ∧ digitalPublicGovernance false true true true true true = false := by decide

example : digitalPublicGovernance true true true true true true = true := by decide
example : digitalPublicGovernance false true true true true true = false := by decide
```

</details>

### [天津市建筑节约能源条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第三十八条　既有居住建筑节能改造费用，由市和区人民政府以及建筑所有权人、供热单位等共同负担。
> 国家机关办公建筑和教育、科学、文化、卫生、体育等公益事业使用的既有公共建筑节能改造费用，由政府、建筑所有权人和使用权人共同负担。
> 商场、酒店、写字楼等既有商业性公共建筑的节能改造费用，由建筑所有权人、使用权人负担。

[第 38 条 · 既有建筑节能改造费用的主体分工 · 查看 Lean 形式化](天津市建筑节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建筑节能改造费用的主体分工。住宅由政府所有者及供热单位等，机关和公益公共建筑由政府所有者使用者，商业公共建筑由所有权人与使用权人承担 -/
def energyRetrofitCostAllocation (residentialRenovation governmentsAndOwnerAndHeatProvider publicServiceRenovation governmentOwnerAndUser commercialPublicRenovation ownerAndUser : Bool) : Bool :=
  (residentialRenovation && governmentsAndOwnerAndHeatProvider) || (publicServiceRenovation && governmentOwnerAndUser) || (commercialPublicRenovation && ownerAndUser)

theorem energyRetrofitCostAllocationBoundary :
    energyRetrofitCostAllocation true true true true true true = true ∧ energyRetrofitCostAllocation true false true false true false = false := by decide

example : energyRetrofitCostAllocation true true true true true true = true := by decide
example : energyRetrofitCostAllocation true false true false true false = false := by decide
```

</details>

### [天津市建设工程施工安全管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第三十二条　施工单位可以对危险性较大的分部分项工程施工进行视频监控，监控资料应当保存至工程验收合格。

[第 32 条 · 危险性较大分项监控资料保存 · 查看 Lean 形式化](天津市建设工程施工安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险性较大分项监控资料保存。施工单位实施视频监控时，记录保存至竣工工程验收合格 -/
def constructionRecordingRetention (constructionContractor higherRiskSubproject videoRecordsCreated acceptancePassed : Bool) : Bool :=
  constructionContractor && higherRiskSubproject && videoRecordsCreated && !acceptancePassed

theorem constructionRecordingRetentionBoundary :
    constructionRecordingRetention true true true false = true ∧ constructionRecordingRetention true true true true = false := by decide

example : constructionRecordingRetention true true true false = true := by decide
example : constructionRecordingRetention true true true true = false := by decide
```

</details>

### [天津市征兵工作若干规定](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac)

索引公布日 2025-05-28，施行日 2025-07-01。

> 第三条　征兵工作坚持中国共产党的领导，贯彻习近平强军思想，贯彻新时代军事战略方针，服从国防需要，聚焦备战打仗，依法、精准、高效征集高素质兵员。

[第 3 条 · 领导原则及依法行政 · 查看 Lean 形式化](天津市征兵工作若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领导原则及依法行政。征兵工作坚持中国共产党的领导并依法开展 -/
def satisfiesRecruitmentGovernancePrinciples (partyLeadership lawful : Bool) : Bool :=
  partyLeadership && lawful

theorem lawfulnessRequired (partyLeadership : Bool) :
    satisfiesRecruitmentGovernancePrinciples partyLeadership false = false := by
  simp [satisfiesRecruitmentGovernancePrinciples]

example : satisfiesRecruitmentGovernancePrinciples true true = true := by decide
example : satisfiesRecruitmentGovernancePrinciples true false = false := by decide
```

</details>

> 第五条　市人民政府和天津警备区根据国务院和中央军事委员会的征兵命令，确定本市每年征兵的人数、范围、时间和要求，下达本市征兵命令，部署本市征兵工作。

[第 5 条 · 市年度征兵命令机关及依据 · 查看 Lean 形式化](天津市征兵工作若干规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市年度征兵命令机关及依据。市政府及天津警备区依据国务院中央军委命令确定年度行政安排 -/
def municipalRecruitmentAdministrativeResponsibility (municipalGovernmentAndGarrison nationalRecruitmentOrder annualRecruitmentAdministration : Bool) : Bool :=
  municipalGovernmentAndGarrison && nationalRecruitmentOrder && annualRecruitmentAdministration

theorem municipalRecruitmentAdministrativeResponsibilityBoundary :
    municipalRecruitmentAdministrativeResponsibility true true true = true ∧ municipalRecruitmentAdministrativeResponsibility true true false = false := by decide

example : municipalRecruitmentAdministrativeResponsibility true true true = true := by decide
example : municipalRecruitmentAdministrativeResponsibility true true false = false := by decide
```

</details>

> 第九条　普通高等学校、技师学院、高级技工学校在兵役机关、教育部门、人力资源和社会保障部门、共青团指导下，引导成立军事兴趣类社团，开展国防和爱国主义教育、心理和体能训练、军事类兴趣活动等，预征预储有应征意愿、符合应征条件的在校学生。

[第 9 条 · 适用学校及爱国主义教育 · 查看 Lean 形式化](天津市征兵工作若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用学校及爱国主义教育。规定列出普通高等学校、技师学院、高级技工学校，并列举爱国主义教育 -/
inductive SchoolKind where
  | higherEducation | technicianCollege | advancedTechnicalSchool | other

def coveredForPatrioticEducation : SchoolKind → Bool
  | .higherEducation | .technicianCollege | .advancedTechnicalSchool => true
  | .other => false

theorem otherSchoolOutsideEducationClause :
    coveredForPatrioticEducation .other = false := rfl

example : coveredForPatrioticEducation .technicianCollege = true := by decide
example : coveredForPatrioticEducation .other = false := by decide
```

</details>

> 第十一条　对在征兵工作中作出突出贡献的组织和个人，按照国家和军队有关规定给予表彰和奖励。

[第 11 条 · 组织和个人的表彰奖励 · 查看 Lean 形式化](天津市征兵工作若干规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织和个人的表彰奖励。作出突出贡献的组织或个人按照国家和军队有关规定给予表彰和奖励 -/
inductive Contributor where
  | organization | individual | other

def qualifiesForCommendation (contributor : Contributor)
    (outstandingContribution applicableRulesSatisfied : Bool) : Bool :=
  match contributor with
  | .organization | .individual => outstandingContribution && applicableRulesSatisfied
  | .other => false

theorem outstandingContributionQualifies :
    qualifiesForCommendation .organization true true = true ∧
      qualifiesForCommendation .individual true true = true := by decide

example : qualifiesForCommendation .organization true true = true := by decide
example : qualifiesForCommendation .individual false true = false := by decide
```

</details>

### [天津市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4)

索引公布日 2017-11-28，施行日 2017-12-01。

> 第九条　鼓励和支持志愿者依法开展志愿服务活动。
> 志愿者应当具有相应的民事行为能力。限制民事行为能力的志愿者，经其监护人同意，可以参加符合其年龄、智力、身心状况的志愿服务活动。

[第 9 条 · 第二款限制民事行为能力的志愿者 · 查看 Lean 形式化](天津市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款限制民事行为能力的志愿者。参加该项活动须获监护人同意，并符合其年龄、智力和身心状况。 -/
def mayParticipateWithLimitedCapacity
    (guardianConsent suitableAge suitableIntellect suitableWellbeing : Bool) : Bool :=
  guardianConsent && suitableAge && suitableIntellect && suitableWellbeing

theorem guardianConsentRequired (suitableAge suitableIntellect suitableWellbeing : Bool) :
    mayParticipateWithLimitedCapacity false suitableAge suitableIntellect suitableWellbeing =
      false := rfl

example : mayParticipateWithLimitedCapacity true true true true = true := rfl
example : mayParticipateWithLimitedCapacity true true false true = false := rfl
```

</details>

> 第十三条　志愿服务组织可以采取社会团体、社会服务机构、基金会等组织形式，依法向市或者区登记审批部门登记，并接受民政部门监督管理。
> 不具备独立登记条件的，可以向依法登记的志愿服务组织申请成为其团体会员或者分支机构，也可以向所在地乡镇人民政府、街道办事处备案成为社区的志愿服务组织。

[第 13 条 · 第二款不具备独立登记条件的组织 · 查看 Lean 形式化](天津市志愿服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款不具备独立登记条件的组织。可向依法登记的志愿服务组织申请团体会员或分支机构，也可向所在地乡镇政府或街道办事处备案。 -/
inductive OrganizationRoute where
  | groupMembership (hostRegistered : Bool)
  | branch (hostRegistered : Bool)
  | communityFiling (localTownshipOrSubdistrict : Bool)

def routeAvailableWithoutIndependentRegistration (route : OrganizationRoute) : Bool :=
  match route with
  | .groupMembership hostRegistered | .branch hostRegistered => hostRegistered
  | .communityFiling localTownshipOrSubdistrict => localTownshipOrSubdistrict

theorem unregisteredHostCannotAcceptBranch :
    routeAvailableWithoutIndependentRegistration (.branch false) = false := rfl

example : routeAvailableWithoutIndependentRegistration (.groupMembership true) = true := rfl
example : routeAvailableWithoutIndependentRegistration (.communityFiling true) = true := rfl
example : routeAvailableWithoutIndependentRegistration (.communityFiling false) = false := rfl
```

</details>

> 第二十条　志愿服务活动范围主要包括：扶贫助困、支教助学、扶老助幼、帮孤助残，社区服务、文化服务、展会服务、赛事服务，生态保护、环境维护、医疗救护、心理疏导，治安防范、交通疏导、应急救援、法律援助，文明宣传、科普宣传、普法宣传、健康宣传，以及其他社会公益服务活动。

[第 20 条 · 志愿服务的主要公益范围 · 查看 Lean 形式化](天津市志愿服务条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务的主要公益范围。扶贫助困、社区文体、生态保护、应急救援、法律援助和宣传等公益活动 -/
def volunteerServiceEligibleActivities (volunteerService supportsVulnerablePeople communityCulturalService environmentalProtection emergencyAssistance legalAid educationOutreach otherPublicWelfare : Bool) : Bool :=
  volunteerService && (supportsVulnerablePeople || communityCulturalService || environmentalProtection || emergencyAssistance || legalAid || educationOutreach || otherPublicWelfare)

theorem volunteerServiceEligibleActivitiesBoundary :
    volunteerServiceEligibleActivities true true true true true true true true = true ∧ volunteerServiceEligibleActivities false true true true true true true true = false := by decide

example : volunteerServiceEligibleActivities true true true true true true true true = true := by decide
example : volunteerServiceEligibleActivities false true true true true true true true = false := by decide
```

</details>

### [天津市房地产交易管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee)

索引公布日 2014-05-23。

> 第十条　房地产在个人独资企业与其投资人之间的转移，按照房地产权属变更登记办理。

[第 10 条 · 个人独资企业与投资人间转移登记 · 查看 Lean 形式化](天津市房地产交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人独资企业与投资人间转移登记。个人独资企业和本企业投资人间转移房地产按权属变更登记办理 -/
def soleProprietorPropertyChangeRegistration (realEstateTransfer soleProprietorship itsOwnInvestor : Bool) : Bool :=
  realEstateTransfer && soleProprietorship && itsOwnInvestor

theorem soleProprietorPropertyChangeRegistrationBoundary :
    soleProprietorPropertyChangeRegistration true true true = true ∧ soleProprietorPropertyChangeRegistration true true false = false := by decide

example : soleProprietorPropertyChangeRegistration true true true = true := by decide
example : soleProprietorPropertyChangeRegistration true true false = false := by decide
```

</details>

### [天津市房屋安全使用管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2)

索引公布日 2012-05-09，施行日 2012-05-09。

> 第二条　本条例适用于本市行政区域内已建成交付使用房屋的安全使用和相关管理活动，村民在宅基地上自建的房屋除外。

[第 2 条 · 房屋与活动适用范围 · 查看 Lean 形式化](天津市房屋安全使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋与活动适用范围。辖区内建成且交付使用的房屋适用安全使用与相关管理规则，排除村民宅基地自建房屋 -/
def coveredBuildingUse (inCity completed delivered relevantActivity villageHomesteadSelfBuild : Bool) : Bool :=
  inCity && completed && delivered && relevantActivity && !villageHomesteadSelfBuild

theorem homesteadSelfBuildExcluded (l c d r : Bool) :
    coveredBuildingUse l c d r true = false := by simp [coveredBuildingUse]
example : coveredBuildingUse true true true true false = true := by decide
example : coveredBuildingUse true true false true false = false := by decide
```

</details>

> 第十八条　依照国家有关规定设立的房屋安全鉴定机构，负责房屋安全鉴定的具体工作。

[第 18 条 · 鉴定责任主体 · 查看 Lean 形式化](天津市房屋安全使用管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定责任主体。依国家有关规定设立的鉴定机构负责房屋安全鉴定具体工作 -/
def handlesBuildingAssessment (assessmentInstitution establishedUnderNationalRules : Bool) : Bool :=
  assessmentInstitution && establishedUnderNationalRules

theorem lawfulBuildingAssessmentInstitutionResponsible :
    handlesBuildingAssessment true true = true := by decide
example : handlesBuildingAssessment false true = false := by decide
example : handlesBuildingAssessment true false = false := by decide
```

</details>

### [天津市招标投标条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd)

索引公布日 2004-11-12。

> 第四十条　市重大建设项目稽察特派员对市重大建设项目的招标投标活动实施监督检查。

[第 40 条 · 重大项目招投标监督检查 · 查看 Lean 形式化](天津市招标投标条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大项目招投标监督检查。市重大项目稽察特派员对市重大项目招标投标实施监督检查 -/
def majorProjectProcurementInspection (municipalSpecialInspector municipalMajorProject tendering bidding : Bool) : Bool :=
  municipalSpecialInspector && municipalMajorProject && (tendering || bidding)

theorem majorProjectProcurementInspectionBoundary :
    majorProjectProcurementInspection true true true true = true ∧ majorProjectProcurementInspection true false true true = false := by decide

example : majorProjectProcurementInspection true true true true = true := by decide
example : majorProjectProcurementInspection true false true true = false := by decide
```

</details>

### [天津市拥军优属条例](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第一条　为了加强拥军优属工作，巩固发展军政军民团结，营造关心国防、热爱军队、尊崇军人的良好社会氛围，支持国防和军队建设，根据《中华人民共和国军人地位和权益保障法》、《中华人民共和国退役军人保障法》、《军人抚恤优待条例》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 条例的制定依据与地方实际 · 查看 Lean 形式化](天津市拥军优属条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例的制定依据与地方实际。制定依据包括军人地位和权益保障法等法律法规，并结合本市实际 -/
def hasStatedLegislativeBasis (legalBasis : Bool) (localCircumstances : Bool) : Bool :=
  legalBasis && localCircumstances

theorem hasStatedLegislativeBasisRule (legalBasis : Bool) (localCircumstances : Bool) :
    hasStatedLegislativeBasis legalBasis localCircumstances = (legalBasis && localCircumstances) := rfl

example : hasStatedLegislativeBasis true true = true := by decide
example : hasStatedLegislativeBasis true false = false := by decide
```

</details>

> 第三条　拥军优属工作坚持中国共产党的领导，发挥桥梁纽带作用，服务党和国家工作大局，服务国防和军队建设全局。

[第 3 条 · 拥军优属工作原则 · 查看 Lean 形式化](天津市拥军优属条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拥军优属工作原则。坚持党的领导并发挥桥梁纽带作用，服务党和国家工作大局与国防和军队建设全局 -/
def meetsMilitarySupportPrinciples (partyLeadership : Bool) (liaison : Bool) (servesNationalWork : Bool) (servesDefense : Bool) : Bool :=
  partyLeadership && liaison && servesNationalWork && servesDefense

theorem meetsMilitarySupportPrinciplesRule (partyLeadership : Bool) (liaison : Bool) (servesNationalWork : Bool) (servesDefense : Bool) :
    meetsMilitarySupportPrinciples partyLeadership liaison servesNationalWork servesDefense = (partyLeadership && liaison && servesNationalWork && servesDefense) := rfl

example : meetsMilitarySupportPrinciples true true true true = true := by decide
example : meetsMilitarySupportPrinciples true true true false = false := by decide
```

</details>

> 第十七条　本市行政区域内的公路、桥梁、隧道、渡口等收费交通站点对军车免收通行费，各类停车场对军车免收停车费。

[第 17 条 · 军车收费豁免 · 查看 Lean 形式化](天津市拥军优属条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军车收费豁免。本市收费交通站点通行费和各类停车场停车费对军车免收 -/
def exemptMilitaryVehicleFee (inCity : Bool) (militaryVehicle : Bool) (tollPoint : Bool) (parkingLot : Bool) : Bool :=
  inCity && militaryVehicle && (tollPoint || parkingLot)

theorem exemptMilitaryVehicleFeeRule (inCity : Bool) (militaryVehicle : Bool) (tollPoint : Bool) (parkingLot : Bool) :
    exemptMilitaryVehicleFee inCity militaryVehicle tollPoint parkingLot = (inCity && militaryVehicle && (tollPoint || parkingLot)) := rfl

example : exemptMilitaryVehicleFee true true true false = true := by decide
example : exemptMilitaryVehicleFee true true false true = true := by decide
example : exemptMilitaryVehicleFee true false false true = false := by decide
```

</details>

> 第二十条　烈士遗属、因公牺牲军人遗属、病故军人遗属、残疾军人等符合条件的抚恤优待对象按照国家和本市有关规定享受抚恤金、补助金等抚恤待遇。

[第 20 条 · 抚恤待遇 · 查看 Lean 形式化](天津市拥军优属条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抚恤待遇。抚恤优待对象符合国家和本市规定的条件时享受抚恤待遇 -/
def receivesPensionTreatment (preferredRecipient : Bool) (meetsApplicableConditions : Bool) : Bool :=
  preferredRecipient && meetsApplicableConditions

theorem receivesPensionTreatmentRule (preferredRecipient : Bool) (meetsApplicableConditions : Bool) :
    receivesPensionTreatment preferredRecipient meetsApplicableConditions = (preferredRecipient && meetsApplicableConditions) := rfl

example : receivesPensionTreatment true true = true := by decide
example : receivesPensionTreatment true false = false := by decide
```

</details>

> 第三十条　军人凭军官证、军士证、义务兵证、学员证等有效证件，残疾军人凭《中华人民共和国残疾军人证》，烈士遗属、因公牺牲军人遗属、病故军人遗属凭优待证，在本市行政区域内乘坐铁路旅客列车、轮船、长途客运班车和民航班机，享受购票、安检、候乘、通行等优先服务，随同出行的家属可以一同享受优先服务；残疾军人享受减收国内运输经营者对外公布票价百分之五十的优待。
> 军人、残疾军人凭证免费乘坐市内公共汽车、电车、轮渡和轨道交通工具。

[第 30 条 · 乘车优待与票价 · 查看 Lean 形式化](天津市拥军优属条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乘车优待与票价。本市规定运输方式下凭对应有效证件享受优待，随行家属共享优先服务；残疾军人享受国内运输公布票价五折，军人和残疾军人凭证免费乘坐所列本市公交 -/
def getsTravelPriority (inCity : Bool) (listedPassengerMode : Bool) (eligibleCredential : Bool) : Bool :=
  inCity && listedPassengerMode && eligibleCredential

theorem getsTravelPriorityRule (inCity : Bool) (listedPassengerMode : Bool) (eligibleCredential : Bool) :
    getsTravelPriority inCity listedPassengerMode eligibleCredential = (inCity && listedPassengerMode && eligibleCredential) := rfl

example : getsTravelPriority true true true = true := by decide
example : getsTravelPriority true true false = false := by decide

def getsAccompanyingFamilyPriority (principalHasPriority accompanyingFamily : Bool) : Bool :=
  principalHasPriority && accompanyingFamily

theorem accompanyingFamilyPriorityRule (principalHasPriority accompanyingFamily : Bool) :
    getsAccompanyingFamilyPriority principalHasPriority accompanyingFamily =
      (principalHasPriority && accompanyingFamily) := rfl

def getsHalfFare (domesticPublishedFare disabledServiceMember eligibleCredential : Bool) : Bool :=
  domesticPublishedFare && disabledServiceMember && eligibleCredential

theorem halfFareRule (domesticPublishedFare disabledServiceMember eligibleCredential : Bool) :
    getsHalfFare domesticPublishedFare disabledServiceMember eligibleCredential =
      (domesticPublishedFare && disabledServiceMember && eligibleCredential) := rfl

def getsFreeLocalTransit (listedLocalTransit eligibleCredential serviceMember disabledServiceMember : Bool) : Bool :=
  listedLocalTransit && eligibleCredential && (serviceMember || disabledServiceMember)

theorem freeLocalTransitRule (listedLocalTransit eligibleCredential serviceMember disabledServiceMember : Bool) :
    getsFreeLocalTransit listedLocalTransit eligibleCredential serviceMember disabledServiceMember =
      (listedLocalTransit && eligibleCredential && (serviceMember || disabledServiceMember)) := rfl

example : getsAccompanyingFamilyPriority true true = true := by decide
example : getsAccompanyingFamilyPriority true false = false := by decide
example : getsHalfFare true true true = true := by decide
example : getsHalfFare true false true = false := by decide
example : getsFreeLocalTransit true true false true = true := by decide
example : getsFreeLocalTransit true false true false = false := by decide
```

</details>

> 第三十五条　本条例所称抚恤优待对象是指军人、服现役和退出现役的残疾军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、军人家属、退役军人。

[第 35 条 · 抚恤优待对象 · 查看 Lean 形式化](天津市拥军优属条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抚恤优待对象。对象包括军人、现役或退役残疾军人、三类遗属、军人家属和退役军人 -/
def isPreferredRecipient (serviceMember : Bool) (activeDisabled : Bool) (retiredDisabled : Bool) (martyrFamily : Bool) (dutyDeathFamily : Bool) (illnessDeathFamily : Bool) (militaryFamily : Bool) (veteran : Bool) : Bool :=
  serviceMember || activeDisabled || retiredDisabled || martyrFamily || dutyDeathFamily || illnessDeathFamily || militaryFamily || veteran

theorem isPreferredRecipientRule (serviceMember : Bool) (activeDisabled : Bool) (retiredDisabled : Bool) (martyrFamily : Bool) (dutyDeathFamily : Bool) (illnessDeathFamily : Bool) (militaryFamily : Bool) (veteran : Bool) :
    isPreferredRecipient serviceMember activeDisabled retiredDisabled martyrFamily dutyDeathFamily illnessDeathFamily militaryFamily veteran = (serviceMember || activeDisabled || retiredDisabled || martyrFamily || dutyDeathFamily || illnessDeathFamily || militaryFamily || veteran) := rfl

example : isPreferredRecipient false false false false false false false true = true := by decide
example : isPreferredRecipient false false false false false false false false = false := by decide
```

</details>

### [天津市控制吸烟条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5)

索引公布日 2012-03-28。

> 第九条　在各类公务和大型公共活动中不吸烟、不备烟、不敬烟。

[第 9 条 · 公务及大型公共活动控烟 · 查看 Lean 形式化](天津市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务及大型公共活动控烟。公务和大型公共活动不吸烟不备烟不敬烟 -/
def publicEventsTobaccoRule (officialEvent largePublicEvent smokes providesTobacco offersTobacco : Bool) : Bool :=
  (officialEvent || largePublicEvent) && (smokes || providesTobacco || offersTobacco)

theorem publicEventsTobaccoRuleBoundary :
    publicEventsTobaccoRule true true true true true = true ∧ publicEventsTobaccoRule false false true true true = false := by decide

example : publicEventsTobaccoRule true true true true true = true := by decide
example : publicEventsTobaccoRule false false true true true = false := by decide
```

</details>

### [天津市推进京津冀社会保障卡一卡通规定](https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a)

索引公布日 2024-09-27，施行日 2024-09-27。

> 第八条　本市与北京市、河北省共同编制京津冀一卡通应用项目清单并实行动态调整，及时向社会公布。
> 应用项目清单应当包括应用事项、业务场景说明、应用场所、用卡形式等内容。

[第 8 条 · 应用项目清单列明的四类内容 · 查看 Lean 形式化](天津市推进京津冀社会保障卡一卡通规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应用项目清单列明的四类内容。应用项目清单列明应用事项、业务场景说明、应用场所及用卡形式。 -/
def hasRequiredListContents (applicationItem scenarioDescription venue cardForm : Bool) : Bool :=
  applicationItem && scenarioDescription && venue && cardForm

theorem missingCardFormFailsListRequirements :
    hasRequiredListContents true true true false = false := by
  decide

example : hasRequiredListContents true true true true = true := by decide
example : hasRequiredListContents true false true true = false := by decide
```

</details>

> 第十三条　京津冀社会保障卡持卡人可以凭社会保障卡，在纳入应用项目清单的图书馆、博物馆、旅游景区、公园等文化和旅游场所入馆借阅、入馆参观、入园游览。

[第 13 条 · 凭卡进入列入清单的文化、旅游场所办理所述活动 · 查看 Lean 形式化](天津市推进京津冀社会保障卡一卡通规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 凭卡进入列入清单的文化、旅游场所办理所述活动。京津冀社会保障卡持卡人可以凭卡在列入清单的文化和旅游场所入馆借阅、参观或者入园游览。 -/
def meetsCulturalCardAccessConditions (regionalCardPresented venueListed : Bool) : Bool :=
  regionalCardPresented && venueListed

theorem unlistedVenueFailsCardAccessConditions (regionalCardPresented : Bool) :
    meetsCulturalCardAccessConditions regionalCardPresented false = false := by
  cases regionalCardPresented <;> decide

example : meetsCulturalCardAccessConditions true true = true := by decide
example : meetsCulturalCardAccessConditions false true = false := by decide
```

</details>

### [天津市推进北方国际航运枢纽建设条例](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5)

索引公布日 2021-07-30，施行日 2021-09-01。

> 第二十四条　港口经营人应当优先采用清洁化生产方式，优化用能结构，推动电能、风能、氢能等清洁能源应用，完善生产作业流程，提高大宗散货作业清洁化水平。
> 新建、改建、扩建码头工程应当同步设计、建设岸基供电设施，已建码头按照规定逐步实施岸基供电设施改造。油气化工码头除外。
> 本市采取措施推动靠港船舶按照规定使用岸电，提升船舶靠港岸电使用率。

[第 24 条 · 第二款的岸基供电设施 · 查看 Lean 形式化](天津市推进北方国际航运枢纽建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的岸基供电设施。普通码头的新建、改建及扩建工程须同步设计、建设岸基供电设施，已建码头按规定逐步改造；油气化工码头除外。 -/
inductive TerminalProject where
  | newBuild
  | reconstruction
  | expansion
  | existing

inductive ShorePowerRequirement where
  | concurrentDesignAndConstruction
  | gradualRetrofit
  deriving DecidableEq

def shorePowerRequirement (oilGasChemical : Bool) (project : TerminalProject) :
    Option ShorePowerRequirement :=
  match oilGasChemical, project with
  | true, _ => none
  | false, .existing => some .gradualRetrofit
  | false, _ => some .concurrentDesignAndConstruction

theorem specialTerminalExcepted (project : TerminalProject) :
    shorePowerRequirement true project = none := by
  cases project <;> rfl

example : shorePowerRequirement false .expansion = some .concurrentDesignAndConstruction := by
  decide
example : shorePowerRequirement false .existing ≠ some .concurrentDesignAndConstruction := by
  decide
```

</details>

### [天津市教育督导条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第六条　市、区人民政府任命的专职督学和教育督导委员会聘任的兼职督学，受教育督导委员会指派实施教育督导。
> 教育督导委员会聘任的首席督学、督学顾问，负责督导活动的专业指导工作。

[第 6 条 · 受指派督导及专业指导的人员分工 · 查看 Lean 形式化](天津市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受指派督导及专业指导的人员分工。受任命专职督学或受聘兼职督学由督导委员会指派实施督导，受聘首席督学及顾问负责专业指导 -/
def supervisoryAssignment (appointedFullTime recruitedPartTime assignedByCommittee : Bool) : Bool :=
  (appointedFullTime || recruitedPartTime) && assignedByCommittee

theorem supervisoryAssignmentBoundary :
    supervisoryAssignment true true true = true ∧ supervisoryAssignment true true false = false := by decide

example : supervisoryAssignment true true true = true := by decide
example : supervisoryAssignment true true false = false := by decide
```

</details>

### [天津市文明行为促进条例](https://www.tjftz.gov.cn/contents/7221/383822.html)

2019年3月29日通过，2026年11月27日修正。

> 第一条　为了培育和践行社会主义核心价值观，倡导文明行为，治理不文明行为，提升社会文明程度，建设文明幸福的现代化天津，根据有关法律、法规的规定，结合本市实际情况，制定本条例。

[第 1 条 · 制定目的与概括依据核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的制定目的与概括依据核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导文明行为，治理不文明行为，提升社会文明程度，建设文明幸福的现代化天津", [], some "有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_5de90f8ca7f2_1 (e : Point → Fact) :
    review check_5de90f8ca7f2_1 e = .consistent ↔
    e (.aim check_5de90f8ca7f2_1.purpose) = .yes ∧ e (.localFacts check_5de90f8ca7f2_1.locality) = .yes ∧
    (∀ s ∈ check_5de90f8ca7f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5de90f8ca7f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_5de90f8ca7f2_1 e
example : tests check_5de90f8ca7f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl
```

</details>

> 第二条　本条例适用于本市行政区域内的文明行为促进工作。

[第 2 条 · 地域和事项 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的地域和事项。适用前提、是否属于例外及其他款项另核。
def domain_5de90f8ca7f2_2 : Domain := ⟨"天津市", "", "的文明行为促进工作", false⟩
def check_5de90f8ca7f2_2 := route domain_5de90f8ca7f2_2
theorem rule_5de90f8ca7f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5de90f8ca7f2_2 p c fact other = .included ↔ territory domain_5de90f8ca7f2_2 p c ∧
    fact domain_5de90f8ca7f2_2.subject = .yes ∧ (domain_5de90f8ca7f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5de90f8ca7f2_2 p c fact other
example : check_5de90f8ca7f2_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_5de90f8ca7f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5de90f8ca7f2_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide
```

</details>

> 第三条　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步的行为。

[第 3 条 · 定义的属类与限定语核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的定义的属类与限定语核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_5de90f8ca7f2_3 (e : Evidence) :
    review check_5de90f8ca7f2_3 e = .matched ↔ fits check_5de90f8ca7f2_3 e :=
  matched_iff check_5de90f8ca7f2_3 e
example : tests check_5de90f8ca7f2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl
```

</details>

> 第四条　文明行为促进工作在各级党委的统一领导下，政府组织推进，部门各负其责，全社会共同参与，形成共建、共治、共享的长效机制……

[第 4 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 组织机制中党委领导、政府组织、分工与公众参与四项要素
def branch_5de90f8ca7f2_4 (partyLeadership govtAction assignedDepartments publicParticipation : Bool) : Bool :=
  partyLeadership && (govtAction && (assignedDepartments && publicParticipation))

theorem rule_5de90f8ca7f2_4 (partyLeadership govtAction assignedDepartments publicParticipation : Bool) :
    branch_5de90f8ca7f2_4 partyLeadership govtAction assignedDepartments publicParticipation = true ↔
      partyLeadership = true ∧ (govtAction = true ∧ (assignedDepartments = true ∧ publicParticipation = true)) := by
  simp [branch_5de90f8ca7f2_4]
example : branch_5de90f8ca7f2_4 true true true true = true := by decide
example : branch_5de90f8ca7f2_4 false true true true = false := by decide
example : branch_5de90f8ca7f2_4 true false true true = false := by decide
example : branch_5de90f8ca7f2_4 true true false true = false := by decide
example : branch_5de90f8ca7f2_4 true true true false = false := by decide
```

</details>

> 第五条　市和区精神文明建设指导机构负责指导、协调、监督、检查本行政区域内文明行为促进工作，……

[第 5 条 · 分工和事项分别核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的分工和事项分别核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_5 : Rule :=
  ⟨"市和区精神文明建设指导机构", "", .responsible, none, "指导、协调、监督、检查本行政区域内文明行为促进工作"⟩
theorem rule_5de90f8ca7f2_5 (e : Evidence) :
    review check_5de90f8ca7f2_5 e = .matched ↔ confirmed check_5de90f8ca7f2_5 e :=
  matched_iff check_5de90f8ca7f2_5 e
example : tests check_5de90f8ca7f2_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl
```

</details>

> 第六条　市和区人民政府应当将文明行为促进工作作为精神文明建设的重要内容，制定相关政策措施，推动文明行为促进工作与经济社会协调发展。……

[第 6 条 · 层级履行核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的层级履行核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_6 : Rule :=
  ⟨"市和区人民政府", [.city, .district], none, false, .duty, "将文明行为促进工作作为精神文明建设的重要内容，制定相关政策措施，推动文明行为促进工作与经济社会协调发展"⟩
theorem rule_5de90f8ca7f2_6 (e : Evidence) :
    review check_5de90f8ca7f2_6 e = .differentLevel ↔
    (e check_5de90f8ca7f2_6).area = .yes ∧ ∃ k, (e check_5de90f8ca7f2_6).category = some k ∧
      k ∉ check_5de90f8ca7f2_6.named := other_level_iff check_5de90f8ca7f2_6 e
example : tests check_5de90f8ca7f2_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl
```

</details>

> 第七条　网信、发展改革、教育、公安、民政……城市管理、交通运输、农业农村、商务、文化和旅游、市场监管等部门，工会、共青团、妇联等群团组织，按照各自职责做好文明行为促进相关工作……

[第 7 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 列举部门或群团组织在各自职责范围内开展工作
def branch_5de90f8ca7f2_7 (listedDept massGroup withinRemit promotesCivility : Bool) : Bool :=
  (listedDept || massGroup) && (withinRemit && promotesCivility)

theorem rule_5de90f8ca7f2_7 (listedDept massGroup withinRemit promotesCivility : Bool) :
    branch_5de90f8ca7f2_7 listedDept massGroup withinRemit promotesCivility = true ↔
      (listedDept = true ∨ massGroup = true) ∧ (withinRemit = true ∧ promotesCivility = true) := by
  simp [branch_5de90f8ca7f2_7]
example : branch_5de90f8ca7f2_7 true false true true = true := by decide
example : branch_5de90f8ca7f2_7 false false true true = false := by decide
example : branch_5de90f8ca7f2_7 false true true true = true := by decide
example : branch_5de90f8ca7f2_7 false true false true = false := by decide
example : branch_5de90f8ca7f2_7 false true true false = false := by decide
```

</details>

> 第八条　……机关、团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当结合自身实际积极参与文明行为促进工作。……

[第 8 条 · 正向行为及其限定核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_8 : Rule :=
  ⟨"机关、团体、企业事业单位、基层群众性自治组织、其他组织和个人，", .duty, none, "结合", "自身实际积极参与文明行为促进工作"⟩
theorem rule_5de90f8ca7f2_8 (e : Evidence) :
    review check_5de90f8ca7f2_8 e = .fulfilled ∨ review check_5de90f8ca7f2_8 e = .exercised ∨
      review check_5de90f8ca7f2_8 e = .prohibited ↔ occurred check_5de90f8ca7f2_8 e :=
  event_iff check_5de90f8ca7f2_8 e
example : tests check_5de90f8ca7f2_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl
```

</details>

> 第九条　新闻媒体应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围。

[第 9 条 · 主语或事项与履行记录 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_9 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围"⟩
theorem rule_5de90f8ca7f2_9 (e : Evidence) :
    review check_5de90f8ca7f2_9 e = .supports ↔ e.scope check_5de90f8ca7f2_9.lead = .yes ∧
      e.subject check_5de90f8ca7f2_9.lead = .yes ∧ frameMatches check_5de90f8ca7f2_9 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_9 e true = true ∧ found check_5de90f8ca7f2_9 e false = false :=
  support_iff check_5de90f8ca7f2_9 e
example : tests check_5de90f8ca7f2_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl
```

</details>

> 第十条　单位和个人应当遵守法律法规、公序良俗和文明行为规范，……

[第 10 条 · 规定要求核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L276)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_10 : Rule := ⟨.provisions, "单位和个人", "遵守", "法律法规、公序良俗和文明行为规范", []⟩
theorem rule_5de90f8ca7f2_10 (e : Evidence) :
    review check_5de90f8ca7f2_10 e = .unmet ↔ gap check_5de90f8ca7f2_10 e :=
  gap_iff check_5de90f8ca7f2_10 e
example : tests check_5de90f8ca7f2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl
```

</details>

> 第十一条　在公共场所应当遵守下列规定：……

[第 11 条 · 分项义务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L292)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的分项义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_11 := review .obligation 7
theorem rule_5de90f8ca7f2_11 (xs : List Item) :
    check_5de90f8ca7f2_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5de90f8ca7f2_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5de90f8ca7f2_11 (List.replicate 7 .yes) = .clear := by decide
example : check_5de90f8ca7f2_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_5de90f8ca7f2_11 (List.replicate 6 .no) = .wrongCount := by decide
```

</details>

> 第十二条　在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，应当遵守祭扫制度和礼仪规范，……

[第 12 条 · 规定要求核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L310)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_12 : Rule := ⟨.provisions, "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，", "遵守", "祭扫制度和礼仪规范", []⟩
theorem rule_5de90f8ca7f2_12 (e : Evidence) :
    review check_5de90f8ca7f2_12 e = .unmet ↔ gap check_5de90f8ca7f2_12 e :=
  gap_iff check_5de90f8ca7f2_12 e
example : tests check_5de90f8ca7f2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl
```

</details>

> 第十三条　在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内和乘坐公共交通工具时，应当保持安静，防止干扰他人。

[第 13 条 · 当时履责分支核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L326)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的当时履责分支核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_13 : Rule := ⟨"在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内和乘坐公共交通工具时", .atEvent, "", .duty, "保持安静，防止干扰他人"⟩
theorem rule_5de90f8ca7f2_13 (e : Evidence) :
    favorable (review check_5de90f8ca7f2_13 e) ↔ supported check_5de90f8ca7f2_13 e :=
  review_iff check_5de90f8ca7f2_13 e
example : tests check_5de90f8ca7f2_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl
```

</details>

> 第十四条　观看体育比赛、文艺演出，应当尊重运动员、教练员、裁判员、演职员和其他观众，……

[第 14 条 · 正向行为及其限定核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L343)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的正向行为及其限定核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_14 : Rule :=
  ⟨"观看体育比赛、文艺演出，", .duty, none, "尊重", "运动员、教练员、裁判员、演职员和其他观众"⟩
theorem rule_5de90f8ca7f2_14 (e : Evidence) :
    review check_5de90f8ca7f2_14 e = .fulfilled ∨ review check_5de90f8ca7f2_14 e = .exercised ∨
      review check_5de90f8ca7f2_14 e = .prohibited ↔ occurred check_5de90f8ca7f2_14 e :=
  event_iff check_5de90f8ca7f2_14 e
example : tests check_5de90f8ca7f2_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl
```

</details>

> 第十五条　在公共场所进行健身、歌舞等文体娱乐活动，应当符合……噪声管理有关规定，合理使用场地及设施设备，防止影响他人正常学习、工作和生活……

[第 15 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L361)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 公共场所文体活动的噪声、场地使用及避免干扰要求
def branch_5de90f8ca7f2_15 (publicRecreation noiseRules reasonableUse avoidDisturbance : Bool) : Bool :=
  publicRecreation && (noiseRules && (reasonableUse && avoidDisturbance))

theorem rule_5de90f8ca7f2_15 (publicRecreation noiseRules reasonableUse avoidDisturbance : Bool) :
    branch_5de90f8ca7f2_15 publicRecreation noiseRules reasonableUse avoidDisturbance = true ↔
      publicRecreation = true ∧ (noiseRules = true ∧ (reasonableUse = true ∧ avoidDisturbance = true)) := by
  simp [branch_5de90f8ca7f2_15]
example : branch_5de90f8ca7f2_15 true true true true = true := by decide
example : branch_5de90f8ca7f2_15 false true true true = false := by decide
example : branch_5de90f8ca7f2_15 true false true true = false := by decide
example : branch_5de90f8ca7f2_15 true true false true = false := by decide
example : branch_5de90f8ca7f2_15 true true true false = false := by decide
```

</details>

> 第十六条　遇有突发事件，应当服从现场指挥，配合应急处置。

[第 16 条 · 并列行动分别核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L383)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列行动分别核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_16 : Rule :=
  ⟨"遇有突发事件，应当", "服从现场指挥", "", "配合应急处置", .must⟩
theorem rule_5de90f8ca7f2_16 (e : Evidence) :
    review check_5de90f8ca7f2_16 e = .met ↔ complete check_5de90f8ca7f2_16 e :=
  met_iff check_5de90f8ca7f2_16 e
example : tests check_5de90f8ca7f2_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl
```

</details>

> 第十七条　驾驶车辆应当遵守道路交通安全法律法规，……

[第 17 条 · 同一记录办理事项核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L401)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的同一记录办理事项核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_17 : Rule :=
  ⟨"驾驶车辆应当", false, .actObserve, "道路交通安全法律法规"⟩
theorem rule_5de90f8ca7f2_17 (e : Evidence) :
    review check_5de90f8ca7f2_17 e = .matched ↔ backed check_5de90f8ca7f2_17 e :=
  matched_iff check_5de90f8ca7f2_17 e
example : tests check_5de90f8ca7f2_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl
```

</details>

> 第十八条　行人通过路口或者横过道路，应当走人行横道或者过街设施；通过有交通信号灯的人行横道，应当按照交通信号指示通行；帮助行走不便的行人及时安全通过……

[第 18 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L419)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 行人在路口或横过道路时的两种过街途径。信号灯义务另核
def branch_5de90f8ca7f2_18 (intersection acrossRoad crosswalk crossingFacility : Bool) : Bool :=
  (intersection || acrossRoad) && (crosswalk || crossingFacility)

theorem rule_5de90f8ca7f2_18 (intersection acrossRoad crosswalk crossingFacility : Bool) :
    branch_5de90f8ca7f2_18 intersection acrossRoad crosswalk crossingFacility = true ↔
      (intersection = true ∨ acrossRoad = true) ∧ (crosswalk = true ∨ crossingFacility = true) := by
  simp [branch_5de90f8ca7f2_18]
example : branch_5de90f8ca7f2_18 true false false true = true := by decide
example : branch_5de90f8ca7f2_18 false false false true = false := by decide
example : branch_5de90f8ca7f2_18 false true false true = true := by decide
example : branch_5de90f8ca7f2_18 false true true false = true := by decide
example : branch_5de90f8ca7f2_18 false true false false = false := by decide
```

</details>

> 第十九条　乘坐公共交通工具、电梯应当先下后上，上下楼梯应当靠右侧通行。

[第 19 条 · 同句分段核对义务与义务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L441)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的同句分段核对义务与义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_19 : Rule :=
  ⟨⟨"乘坐公共交通工具、电梯", .duty, "先下后上"⟩, ⟨"上下楼梯", .duty, "靠右侧通行"⟩⟩
theorem rule_5de90f8ca7f2_19 (a b : Evidence) :
    review check_5de90f8ca7f2_19 a b =
      (interpret check_5de90f8ca7f2_19.first.mode .yes, interpret check_5de90f8ca7f2_19.second.mode .yes) ↔
      (a.applies check_5de90f8ca7f2_19.first = .yes ∧ a.occurrence check_5de90f8ca7f2_19.first = .yes) ∧
      (b.applies check_5de90f8ca7f2_19.second = .yes ∧ b.occurrence check_5de90f8ca7f2_19.second = .yes) :=
  review_iff check_5de90f8ca7f2_19 a b
example : tests check_5de90f8ca7f2_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl
```

</details>

> 第二十条　使用共享交通工具及相关设施，应当爱护车辆及设施，使用后规范有序停放。

[第 20 条 · 主语或事项与履行记录 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L463)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_20 : Rule :=
  ⟨"使用共享交通工具及相关设施，", .subject, "应当爱护车辆及设施，使用后规范有序停放"⟩
theorem rule_5de90f8ca7f2_20 (e : Evidence) :
    review check_5de90f8ca7f2_20 e = .supports ↔ e.scope check_5de90f8ca7f2_20.lead = .yes ∧
      e.subject check_5de90f8ca7f2_20.lead = .yes ∧ frameMatches check_5de90f8ca7f2_20 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_20 e true = true ∧ found check_5de90f8ca7f2_20 e false = false :=
  support_iff check_5de90f8ca7f2_20 e
example : tests check_5de90f8ca7f2_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl
```

</details>

> 第二十一条　城乡居民应当遵守社区公共文明行为规范；……

[第 21 条 · 遵守执行核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L484)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的遵守执行核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_21 : Rule := ⟨"城乡居民", none, .observe, "社区公共文明行为规范",
    "社区公共文明行为规范", [], none⟩
theorem rule_5de90f8ca7f2_21 (e : Evidence) :
    review check_5de90f8ca7f2_21 e = .unmet ↔ gap check_5de90f8ca7f2_21 e :=
  gap_iff check_5de90f8ca7f2_21 e
example : tests check_5de90f8ca7f2_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl
```

</details>

> 第二十二条　……饲养其他动物，应当遵守相关法律法规，……

[第 22 条 · 规定要求核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L501)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_22 : Rule := ⟨.provisions, "饲养其他动物，", "遵守", "相关法律法规", []⟩
theorem rule_5de90f8ca7f2_22 (e : Evidence) :
    review check_5de90f8ca7f2_22 e = .unmet ↔ gap check_5de90f8ca7f2_22 e :=
  gap_iff check_5de90f8ca7f2_22 e
example : tests check_5de90f8ca7f2_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl
```

</details>

> 第二十三条　城乡居民应当文明办理喜庆事宜，倡导勤俭节约，避免攀比和铺张浪费。

[第 23 条 · 义务履行逐份记录核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L518)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的义务履行逐份记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_23 : Rule :=
  ⟨"城乡居民", .duty, "文明办理喜庆事宜，倡导勤俭节约，避免攀比和铺张浪费"⟩
theorem rule_5de90f8ca7f2_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_5de90f8ca7f2_23 s allSeen xs = positive check_5de90f8ca7f2_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5de90f8ca7f2_23 x) ∧
    (review check_5de90f8ca7f2_23 s allSeen xs = negative check_5de90f8ca7f2_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5de90f8ca7f2_23 xs = .no) :=
  ⟨positive_iff check_5de90f8ca7f2_23 s allSeen xs, negative_iff check_5de90f8ca7f2_23 s allSeen xs⟩
example : tests check_5de90f8ca7f2_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl
```

</details>

> 第二十四条　殡葬、祭扫活动应当摒弃陈规陋习，抵制封建迷信。

[第 24 条 · 应为事项正反记录核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L540)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的应为事项正反记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_24 : Rule :=
  ⟨"殡葬、祭扫活动", .duty, "摒弃陈规陋习，抵制封建迷信"⟩
theorem rule_5de90f8ca7f2_24 (e : Evidence) :
    (review check_5de90f8ca7f2_24 e = present check_5de90f8ca7f2_24.mode ↔ eligible check_5de90f8ca7f2_24 e ∧
      e.confirms check_5de90f8ca7f2_24.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_24.conduct = .no) ∧
    (review check_5de90f8ca7f2_24 e = absent check_5de90f8ca7f2_24.mode ↔ eligible check_5de90f8ca7f2_24 e ∧
      e.confirms check_5de90f8ca7f2_24.conduct = .no ∧ e.refutes check_5de90f8ca7f2_24.conduct = .yes) ∧
    (review check_5de90f8ca7f2_24 e = .conflict ↔ eligible check_5de90f8ca7f2_24 e ∧
      e.confirms check_5de90f8ca7f2_24.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_24.conduct = .yes) :=
  outcomes check_5de90f8ca7f2_24 e
example : tests check_5de90f8ca7f2_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl
```

</details>

> 第二十五条　旅游应当遵守下列规定：……

[第 25 条 · 分项义务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L563)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的分项义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_25 := review .obligation 3
theorem rule_5de90f8ca7f2_25 (xs : List Item) :
    check_5de90f8ca7f2_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5de90f8ca7f2_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5de90f8ca7f2_25 (List.replicate 3 .yes) = .clear := by decide
example : check_5de90f8ca7f2_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_5de90f8ca7f2_25 (List.replicate 2 .no) = .wrongCount := by decide
```

</details>

> 第二十六条　使用互联网应当遵守网络信息管理的法律法规和规定，……

[第 26 条 · 规定要求核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L581)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的规定要求核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_26 : Rule := ⟨.provisions, "使用互联网", "遵守", "网络信息管理的法律法规和规定", []⟩
theorem rule_5de90f8ca7f2_26 (e : Evidence) :
    review check_5de90f8ca7f2_26 e = .unmet ↔ gap check_5de90f8ca7f2_26 e :=
  gap_iff check_5de90f8ca7f2_26 e
example : tests check_5de90f8ca7f2_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl
```

</details>

> 第二十七条　单位和个人应当遵守生态环境……法律法规，履行生态环境保护义务，参与生态文明建设，维护人与自然和谐共生……简约适度、绿色低碳的生活方式……

[第 27 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L596)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 单位或个人遵守环保法规、履行保护义务并参与生态文明建设
def branch_5de90f8ca7f2_27 (entity person observesLaws protectsEnvironment participates : Bool) : Bool :=
  (entity || person) && (observesLaws && (protectsEnvironment && participates))

theorem rule_5de90f8ca7f2_27 (entity person observesLaws protectsEnvironment participates : Bool) :
    branch_5de90f8ca7f2_27 entity person observesLaws protectsEnvironment participates = true ↔
      (entity = true ∨ person = true) ∧ (observesLaws = true ∧ (protectsEnvironment = true ∧ participates = true)) := by
  simp [branch_5de90f8ca7f2_27]
example : branch_5de90f8ca7f2_27 true false true true true = true := by decide
example : branch_5de90f8ca7f2_27 false false true true true = false := by decide
example : branch_5de90f8ca7f2_27 false true true true true = true := by decide
example : branch_5de90f8ca7f2_27 false true false true true = false := by decide
example : branch_5de90f8ca7f2_27 false true true false true = false := by decide
example : branch_5de90f8ca7f2_27 false true true true false = false := by decide
```

</details>

> 第二十八条　商品经营者和服务提供者应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益。

[第 28 条 · 主语或事项与履行记录 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L620)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_28 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益"⟩
theorem rule_5de90f8ca7f2_28 (e : Evidence) :
    review check_5de90f8ca7f2_28 e = .supports ↔ e.scope check_5de90f8ca7f2_28.lead = .yes ∧
      e.subject check_5de90f8ca7f2_28.lead = .yes ∧ frameMatches check_5de90f8ca7f2_28 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_28 e true = true ∧ found check_5de90f8ca7f2_28 e false = false :=
  support_iff check_5de90f8ca7f2_28 e
example : tests check_5de90f8ca7f2_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl
```

</details>

> 第二十九条　……客运出租汽车驾驶员应当执行服务标准，……

[第 29 条 · 标准规范核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L641)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的标准规范核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_29 : Rule := ⟨.technical, "客运出租汽车驾驶员", "执行", "服务标准", []⟩
theorem rule_5de90f8ca7f2_29 (e : Evidence) :
    review check_5de90f8ca7f2_29 e = .unmet ↔ gap check_5de90f8ca7f2_29 e :=
  gap_iff check_5de90f8ca7f2_29 e
example : tests check_5de90f8ca7f2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl
```

</details>

> 第三十条　精神文明建设指导机构的办事机构负责以下工作……将文明行为促进工作纳入群众性精神文明创建活动和年度目标责任考核……分析掌握本行政区域文明行为促进工作情况，总结推广文明行为促进工作先进经验……

[第 30 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L656)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 指导机构办事机构将促进工作纳入创建活动及年度考核
def branch_5de90f8ca7f2_30 (guidanceOffice includedInCampaign annualAssessment : Bool) : Bool :=
  guidanceOffice && (includedInCampaign && annualAssessment)

theorem rule_5de90f8ca7f2_30 (guidanceOffice includedInCampaign annualAssessment : Bool) :
    branch_5de90f8ca7f2_30 guidanceOffice includedInCampaign annualAssessment = true ↔
      guidanceOffice = true ∧ (includedInCampaign = true ∧ annualAssessment = true) := by
  simp [branch_5de90f8ca7f2_30]
example : branch_5de90f8ca7f2_30 true true true = true := by decide
example : branch_5de90f8ca7f2_30 false true true = false := by decide
example : branch_5de90f8ca7f2_30 true false true = false := by decide
example : branch_5de90f8ca7f2_30 true true false = false := by decide
```

</details>

> 第三十一条　网信部门应当加强网络空间治理，……

[第 31 条 · 加强工作 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L677)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的加强工作。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_31 : Rule := ⟨"网信部门", .strengthen, "网络空间治理"⟩
theorem rule_5de90f8ca7f2_31 (e : Evidence) :
    review check_5de90f8ca7f2_31 e = .missing ↔ gap check_5de90f8ca7f2_31 e :=
  gap_iff check_5de90f8ca7f2_31 e
example : tests check_5de90f8ca7f2_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl
```

</details>

> 第三十二条　发展改革、市场监管等部门应当加强社会信用体系建设，建立完善全市统一的信用信息系统，健全守信联合激励和失信联合惩戒机制，提高全社会诚信意识和信用水平。

[第 32 条 · 并列四项任务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L693)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列四项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_32 : Rule := ⟨"发展改革、市场监管等部门", "加强社会信用体系建设", "建立完善全市统一的信用信息系统", ["健全守信联合激励和失信联合惩戒机制", "提高全社会诚信意识和信用水平"]⟩
theorem rule_5de90f8ca7f2_32 (x : Record) :
    review check_5de90f8ca7f2_32 x = .missing ↔ gap check_5de90f8ca7f2_32 x :=
  missing_iff check_5de90f8ca7f2_32 x
example : tests check_5de90f8ca7f2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl
```

</details>

> 第三十三条　公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育和道德教育，维护社会和谐稳定。公安交通管理部门应当加强道路交通法律法规和安全知识宣传教育……

[第 33 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L708)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 公安机关在条列工作过程中加强法治与道德教育
def branch_5de90f8ca7f2_33 (police statutoryContext legalEducation ethicsEducation : Bool) : Bool :=
  police && (statutoryContext && (legalEducation && ethicsEducation))

theorem rule_5de90f8ca7f2_33 (police statutoryContext legalEducation ethicsEducation : Bool) :
    branch_5de90f8ca7f2_33 police statutoryContext legalEducation ethicsEducation = true ↔
      police = true ∧ (statutoryContext = true ∧ (legalEducation = true ∧ ethicsEducation = true)) := by
  simp [branch_5de90f8ca7f2_33]
example : branch_5de90f8ca7f2_33 true true true true = true := by decide
example : branch_5de90f8ca7f2_33 false true true true = false := by decide
example : branch_5de90f8ca7f2_33 true false true true = false := by decide
example : branch_5de90f8ca7f2_33 true true false true = false := by decide
example : branch_5de90f8ca7f2_33 true true true false = false := by decide
```

</details>

> 第三十四条　民政部门应当提升社区治理水平，推进美丽社区建设；……

[第 34 条 · 并列两项任务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L730)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列两项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_34 : Rule := ⟨"民政部门", "提升社区治理水平", "推进美丽社区建设", []⟩
theorem rule_5de90f8ca7f2_34 (x : Record) :
    review check_5de90f8ca7f2_34 x = .missing ↔ gap check_5de90f8ca7f2_34 x :=
  missing_iff check_5de90f8ca7f2_34 x
example : tests check_5de90f8ca7f2_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl
```

</details>

> 第三十五条　交通运输部门应当加强对地铁、公共汽车、出租车等公共交通工具运营单位的监督管理，提高从业者职业道德和文明素质，提升文明服务水平。

[第 35 条 · 并列三项任务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L746)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列三项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_35 : Rule := ⟨"交通运输部门", "加强对地铁、公共汽车、出租车等公共交通工具运营单位的监督管理", "提高从业者职业道德和文明素质", ["提升文明服务水平"]⟩
theorem rule_5de90f8ca7f2_35 (x : Record) :
    review check_5de90f8ca7f2_35 x = .missing ↔ gap check_5de90f8ca7f2_35 x :=
  missing_iff check_5de90f8ca7f2_35 x
example : tests check_5de90f8ca7f2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl
```

</details>

> 第三十六条　农业农村部门应当培育乡风文明，提升农民精神风貌，推进美丽乡村建设。

[第 36 条 · 并列三项任务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L762)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列三项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_36 : Rule := ⟨"农业农村部门", "培育乡风文明", "提升农民精神风貌", ["推进美丽乡村建设"]⟩
theorem rule_5de90f8ca7f2_36 (x : Record) :
    review check_5de90f8ca7f2_36 x = .missing ↔ gap check_5de90f8ca7f2_36 x :=
  missing_iff check_5de90f8ca7f2_36 x
example : tests check_5de90f8ca7f2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl
```

</details>

> 第三十七条　商务、文化和旅游、城市管理等部门，应当将文明服务纳入行业服务标准，……

[第 37 条 · 将字限定与同案行为核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L778)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的将字限定与同案行为核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_37 : Rule :=
  ⟨"商务、文化和旅游、城市管理等部门，", false, .object, "文明服务", "纳入", "行业服务标准"⟩
theorem rule_5de90f8ca7f2_37 (e : Evidence) :
    review check_5de90f8ca7f2_37 e = .matched ↔ confirmed check_5de90f8ca7f2_37 e :=
  matched_iff check_5de90f8ca7f2_37 e
example : tests check_5de90f8ca7f2_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl
```

</details>

> 第三十八条　学校和其他教育机构，应当结合自身特点，开展文明校园创建和文明教育实践活动，……

[第 38 条 · 结合特定情况办理 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L796)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的结合特定情况办理。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_38 : Rule := ⟨"学校和其他教育机构，", .consider, "结合自身特点", "开展文明校园创建和文明教育实践活动"⟩
theorem rule_5de90f8ca7f2_38 (e : Evidence) :
    review check_5de90f8ca7f2_38 e = .missing ↔ gap check_5de90f8ca7f2_38 e :=
  gap_iff check_5de90f8ca7f2_38 e
example : tests check_5de90f8ca7f2_38 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl
```

</details>

> 第三十九条　居民委员会、村民委员会应当组织实施居民公约、村规民约，引导文明行为，劝阻不文明行为，宣传文明先进典型。

[第 39 条 · 村居委员会职责 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L812)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的村居委员会职责。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_39 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织实施居民公约、村规民约，引导文明行为，劝阻不文明行为，宣传文明先进典型", false⟩
theorem rule_5de90f8ca7f2_39 (xs : List Entry) :
    review check_5de90f8ca7f2_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5de90f8ca7f2_39 x :=
  witness _ _
example : tests check_5de90f8ca7f2_39 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第四十条　……机场、车站、港口、码头等应当规范设置购票区、等候区、出入通道，……

[第 40 条 · 办理程度核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L828)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的办理程度核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_40 : Rule := ⟨"机场、车站、港口、码头等", .quality, "规范", "设置购票区、等候区、出入通道"⟩
theorem rule_5de90f8ca7f2_40 (e : Evidence) :
    review check_5de90f8ca7f2_40 e = .met ↔ fulfilled check_5de90f8ca7f2_40 e :=
  met_iff check_5de90f8ca7f2_40 e
example : tests check_5de90f8ca7f2_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl
```

</details>

> 第四十一条　报刊、广播、电视及网络媒体和户外广告设施经营管理单位应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，褒扬和宣传文明行为，曝光和批评不文明行为。

[第 41 条 · 主语或事项与履行记录 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L845)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_41 : Rule :=
  ⟨"报刊、广播、电视及网络媒体和户外广告设施经营管理单位", .subject, "应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，褒扬和宣传文明行为，曝光和批评不文明行为"⟩
theorem rule_5de90f8ca7f2_41 (e : Evidence) :
    review check_5de90f8ca7f2_41 e = .supports ↔ e.scope check_5de90f8ca7f2_41.lead = .yes ∧
      e.subject check_5de90f8ca7f2_41.lead = .yes ∧ frameMatches check_5de90f8ca7f2_41 e = .yes ∧ e.excepted = .no ∧
      found check_5de90f8ca7f2_41 e true = true ∧ found check_5de90f8ca7f2_41 e false = false :=
  support_iff check_5de90f8ca7f2_41 e
example : tests check_5de90f8ca7f2_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl
```

</details>

> 第四十二条　单位和个人有权通过电话、信函、电子邮件、提供视频或者照片等方式举报、投诉不文明行为和不履行文明行为促进工作职责的单位及工作人员，对文明行为促进工作提出意见和建议……

[第 42 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L865)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 举报投诉权的主体与事由。履职事项限本条所指单位及人员
def branch_5de90f8ca7f2_42 (entity person uncivilConduct unfulfilledDuty : Bool) : Bool :=
  (entity || person) && (uncivilConduct || unfulfilledDuty)

theorem rule_5de90f8ca7f2_42 (entity person uncivilConduct unfulfilledDuty : Bool) :
    branch_5de90f8ca7f2_42 entity person uncivilConduct unfulfilledDuty = true ↔
      (entity = true ∨ person = true) ∧ (uncivilConduct = true ∨ unfulfilledDuty = true) := by
  simp [branch_5de90f8ca7f2_42]
example : branch_5de90f8ca7f2_42 true false false true = true := by decide
example : branch_5de90f8ca7f2_42 false false false true = false := by decide
example : branch_5de90f8ca7f2_42 false true false true = true := by decide
example : branch_5de90f8ca7f2_42 false true true false = true := by decide
example : branch_5de90f8ca7f2_42 false true false false = false := by decide
```

</details>

> 第四十三条　……文化和旅游、市场监管等部门应当向社会公布受理举报、投诉的方式和途径。接到举报、投诉和意见建议的部门，应当依法及时调查处理，并将处理结果告知有关单位和个人。对举报人、投诉……

[第 43 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L886)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 有关部门公开受理举报投诉的方式和途径
def branch_5de90f8ca7f2_43 (namedOffice publicIntake methods channels : Bool) : Bool :=
  namedOffice && (publicIntake && (methods && channels))

theorem rule_5de90f8ca7f2_43 (namedOffice publicIntake methods channels : Bool) :
    branch_5de90f8ca7f2_43 namedOffice publicIntake methods channels = true ↔
      namedOffice = true ∧ (publicIntake = true ∧ (methods = true ∧ channels = true)) := by
  simp [branch_5de90f8ca7f2_43]
example : branch_5de90f8ca7f2_43 true true true true = true := by decide
example : branch_5de90f8ca7f2_43 false true true true = false := by decide
example : branch_5de90f8ca7f2_43 true false true true = false := by decide
example : branch_5de90f8ca7f2_43 true true false true = false := by decide
example : branch_5de90f8ca7f2_43 true true true false = false := by decide
```

</details>

> 第四十四条　精神文明建设指导机构在开展精神文明建设先进典型评选表彰活动中，应当将文明行为表现情况作为评选标准和推选条件。

[第 44 条 · 将字限定与同案行为核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L908)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的将字限定与同案行为核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_44 : Rule :=
  ⟨"精神文明建设指导机构在开展精神文明建设先进典型评选表彰活动中，", false, .object, "文明行为表现情况", "作为", "评选标准和推选条件"⟩
theorem rule_5de90f8ca7f2_44 (e : Evidence) :
    review check_5de90f8ca7f2_44 e = .matched ↔ confirmed check_5de90f8ca7f2_44 e :=
  matched_iff check_5de90f8ca7f2_44 e
example : tests check_5de90f8ca7f2_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl
```

</details>

> 第四十五条　机关、企业事业单位和其他组织应当支持其工作人员、成员参与文明行为促进工作，……

[第 45 条 · 支持职责核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L926)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的支持职责核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_45 : Rule := ⟨"机关、企业事业单位和其他组织", .assistance, "支持", "其工作人员、成员参与文明行为促进工作"⟩
theorem rule_5de90f8ca7f2_45 (e : Evidence) :
    review check_5de90f8ca7f2_45 e = .met ↔ fulfilled check_5de90f8ca7f2_45 e :=
  met_iff check_5de90f8ca7f2_45 e
example : tests check_5de90f8ca7f2_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl
```

</details>

> 第四十六条　……获得市级以上文明家庭等荣誉称号的，按照有关规定享受优待政策。

[第 46 条 · 明列依据与办理记录核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L942)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的明列依据与办理记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_46 : Rule :=
  ⟨"获得市级以上文明家庭等荣誉称号的，", .record, .rule, "按照有关规定", "享受优待政策"⟩
theorem rule_5de90f8ca7f2_46 (e : Evidence) :
    review check_5de90f8ca7f2_46 e = .matched ↔ confirmed check_5de90f8ca7f2_46 e :=
  matched_iff check_5de90f8ca7f2_46 e
example : tests check_5de90f8ca7f2_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl
```

</details>

> 第四十七条　倡导和鼓励单位、个人积极参与志愿服务活动。……

[第 47 条 · 政策表述与事项 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L960)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_47 : Rule := ⟨"", [.advocate, .encourage], .none, "单位、个人积极参与志愿服务活动"⟩
theorem rule_5de90f8ca7f2_47 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_47 e cs = .matchesText ↔ applies check_5de90f8ca7f2_47 e cs :=
  matches_iff check_5de90f8ca7f2_47 e cs
example : tests check_5de90f8ca7f2_47 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl
```

</details>

> 第四十八条　倡导和鼓励个人无偿献血、自愿捐献人体组织和器官。……

[第 48 条 · 政策表述与事项 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L977)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_48 : Rule := ⟨"", [.advocate, .encourage], .none, "个人无偿献血、自愿捐献人体组织和器官"⟩
theorem rule_5de90f8ca7f2_48 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_48 e cs = .matchesText ↔ applies check_5de90f8ca7f2_48 e cs :=
  matches_iff check_5de90f8ca7f2_48 e cs
example : tests check_5de90f8ca7f2_48 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl
```

</details>

> 第四十九条　鼓励见义勇为行为，保护和奖励见义勇为人员。……

[第 49 条 · 政策表述与事项 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L994)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_49 : Rule := ⟨"", [.encourage], .none, "见义勇为行为，保护和奖励见义勇为人员"⟩
theorem rule_5de90f8ca7f2_49 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_49 e cs = .matchesText ↔ applies check_5de90f8ca7f2_49 e cs :=
  matches_iff check_5de90f8ca7f2_49 e cs
example : tests check_5de90f8ca7f2_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl
```

</details>

> 第五十条　倡导和鼓励单位、个人开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动。……

[第 50 条 · 政策表述与事项 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1011)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的政策表述与事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_50 : Rule := ⟨"", [.advocate, .encourage], .none, "单位、个人开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动"⟩
theorem rule_5de90f8ca7f2_50 (e : Evidence) (cs : List Claim) :
    review check_5de90f8ca7f2_50 e cs = .matchesText ↔ applies check_5de90f8ca7f2_50 e cs :=
  matches_iff check_5de90f8ca7f2_50 e cs
example : tests check_5de90f8ca7f2_50 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl
```

</details>

> 第五十一条　行政执法部门应当加强对执法人员的管理和培训，提高执法人员文明执法能力和水平。

[第 51 条 · 并列两项任务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1028)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的并列两项任务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_51 : Rule := ⟨"行政执法部门", "加强对执法人员的管理和培训", "提高执法人员文明执法能力和水平", []⟩
theorem rule_5de90f8ca7f2_51 (x : Record) :
    review check_5de90f8ca7f2_51 x = .missing ↔ gap check_5de90f8ca7f2_51 x :=
  missing_iff check_5de90f8ca7f2_51 x
example : tests check_5de90f8ca7f2_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl
```

</details>

> 第五十二条　执法人员应当规范、文明执法。……

[第 52 条 · 应为事项正反记录核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1045)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的应为事项正反记录核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_52 : Rule :=
  ⟨"执法人员", .duty, "规范、文明执法"⟩
theorem rule_5de90f8ca7f2_52 (e : Evidence) :
    (review check_5de90f8ca7f2_52 e = present check_5de90f8ca7f2_52.mode ↔ eligible check_5de90f8ca7f2_52 e ∧
      e.confirms check_5de90f8ca7f2_52.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_52.conduct = .no) ∧
    (review check_5de90f8ca7f2_52 e = absent check_5de90f8ca7f2_52.mode ↔ eligible check_5de90f8ca7f2_52 e ∧
      e.confirms check_5de90f8ca7f2_52.conduct = .no ∧ e.refutes check_5de90f8ca7f2_52.conduct = .yes) ∧
    (review check_5de90f8ca7f2_52 e = .conflict ↔ eligible check_5de90f8ca7f2_52 e ∧
      e.confirms check_5de90f8ca7f2_52.conduct = .yes ∧ e.refutes check_5de90f8ca7f2_52.conduct = .yes) :=
  outcomes check_5de90f8ca7f2_52 e
example : tests check_5de90f8ca7f2_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl
```

</details>

> 第五十三条　……行政执法部门应当建立查处不文明行为的执法信息共享机制。……

[第 53 条 · 建立或设立事项 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1068)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的建立或设立事项。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_53 : Rule := ⟨.establish, "行政执法部门", "查处不文明行为的执法信息共享机制"⟩
theorem rule_5de90f8ca7f2_53 (e : Evidence) :
    review check_5de90f8ca7f2_53 e = .missing ↔ gap check_5de90f8ca7f2_53 e :=
  gap_iff check_5de90f8ca7f2_53 e
example : tests check_5de90f8ca7f2_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl
```

</details>

> 第五十四条　行政执法人员处罚不文明行为，可以根据执法需要，依法要求行为人提供姓名或者名称、地址。行为人拒不提供的，执法部门可提请公安机关协助核查……

[第 54 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1083)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 依法要求提供身份地址资料遭拒后可提请协助核查，保留裁量
def branch_5de90f8ca7f2_54 (officer penalizing need lawfulRequest refused : Bool) : Bool :=
  officer && (penalizing && (need && (lawfulRequest && refused)))

theorem rule_5de90f8ca7f2_54 (officer penalizing need lawfulRequest refused : Bool) :
    branch_5de90f8ca7f2_54 officer penalizing need lawfulRequest refused = true ↔
      officer = true ∧ (penalizing = true ∧ (need = true ∧ (lawfulRequest = true ∧ refused = true))) := by
  simp [branch_5de90f8ca7f2_54]
example : branch_5de90f8ca7f2_54 true true true true true = true := by decide
example : branch_5de90f8ca7f2_54 false true true true true = false := by decide
example : branch_5de90f8ca7f2_54 true false true true true = false := by decide
example : branch_5de90f8ca7f2_54 true true false true true = false := by decide
example : branch_5de90f8ca7f2_54 true true true false true = false := by decide
example : branch_5de90f8ca7f2_54 true true true true false = false := by decide
```

</details>

> 第五十五条　有下列行为之一不听劝阻的，由接到报警的公安机关责令改正，拒不改正的处五十元以上二百元以下罚款：……

[第 55 条 · 任一情形 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只核对列举情形是否命中，另核处罚前件、例外及其他责任。
def check_5de90f8ca7f2_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5de90f8ca7f2_55 (x1 x2 x3 x4 x5 : Bool) :
    check_5de90f8ca7f2_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5de90f8ca7f2_55, and_assoc]
example : (check_5de90f8ca7f2_55 false false false false false, check_5de90f8ca7f2_55 false false false false true, check_5de90f8ca7f2_55 true false false false false) =
    (false, true, true) := by decide
```

</details>

> 第五十六条　在英雄烈士纪念设施内从事有损纪念英雄烈士环境和氛围的活动不听劝阻的，由设施的主管部门给予批评教育，责令改正。……

[第 56 条 · 明列经办方与办理记录 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的明列经办方与办理记录。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_56 : Rule :=
  ⟨"在英雄烈士纪念设施内从事有损纪念英雄烈士环境和氛围的活动不听劝阻的，", "设施的主管部门", .listed, "给予批评教育，责令改正"⟩
theorem rule_5de90f8ca7f2_56 (e : Evidence) :
    recorded check_5de90f8ca7f2_56 e = true ↔ e.inScope check_5de90f8ca7f2_56.context = true ∧
      e.sameMatter = true ∧ required check_5de90f8ca7f2_56 e :=
  recorded_iff check_5de90f8ca7f2_56 e
example : tests check_5de90f8ca7f2_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl
```

</details>

> 第五十七条　观看体育比赛、文艺演出，辱骂运动员、教练员、裁判员、演职员等人员或者毁坏设施的，由公安机关……处二百元罚款；构成违反治安管理行为的，由公安机关依法处理……

[第 57 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 观赛观演时辱骂列举人员或损坏设施的改正事由，另行处罚从略
def branch_5de90f8ca7f2_57 (spectator sports performance insult damage : Bool) : Bool :=
  spectator && ((sports || performance) && (insult || damage))

theorem rule_5de90f8ca7f2_57 (spectator sports performance insult damage : Bool) :
    branch_5de90f8ca7f2_57 spectator sports performance insult damage = true ↔
      spectator = true ∧ ((sports = true ∨ performance = true) ∧ (insult = true ∨ damage = true)) := by
  simp [branch_5de90f8ca7f2_57]
example : branch_5de90f8ca7f2_57 true false true false true = true := by decide
example : branch_5de90f8ca7f2_57 false false true false true = false := by decide
example : branch_5de90f8ca7f2_57 true true false false true = true := by decide
example : branch_5de90f8ca7f2_57 true false false false true = false := by decide
example : branch_5de90f8ca7f2_57 true false true true false = true := by decide
example : branch_5de90f8ca7f2_57 true false true false false = false := by decide
```

</details>

> 第五十八条　在公共场所组织或者开展娱乐、健身等活动，使用音响器材，音量过大干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。构成违反治安管理行为的，由公安机关依法处理。

[第 58 条 · 拒不改正时的罚款幅度 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十八条。假定公共场所、活动类型、音响扰民、责令改正后拒不改正等
均已认定。条文用“可以”，这里只判断选择罚款时的通常幅度，不预测裁量。
不处理警告、治安管理、从轻、减免等问题。所有金额均限定为整数元。 -/
inductive Actor where
  | individual
  | organization

def soundFine (actor : Actor) (yuan : Nat) : Prop :=
  match actor with
  | .individual => 200 ≤ yuan ∧ yuan ≤ 1000
  | .organization => 2000 ≤ yuan ∧ yuan ≤ 20000

theorem minimumGap (person org : Nat)
    (hp : soundFine .individual person) (ho : soundFine .organization org) :
    person + 1000 ≤ org := by
  unfold soundFine at hp ho
  omega

example : soundFine .individual 1000 ∧ soundFine .organization 2000 ∧
    1000 + 1000 = (2000 : Nat) := by
  simp [soundFine]
```

</details>

> 第五十九条　有下列行为之一的，由公安交通管理部门处五十元罚款：……

[第 59 条 · 任一情形 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只核对列举情形是否命中，另核处罚前件、例外及其他责任。
def check_5de90f8ca7f2_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5de90f8ca7f2_59 (x1 x2 : Bool) :
    check_5de90f8ca7f2_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5de90f8ca7f2_59]
example : (check_5de90f8ca7f2_59 false false, check_5de90f8ca7f2_59 false true, check_5de90f8ca7f2_59 true false) =
    (false, true, true) := by decide
```

</details>

> 第六十条　驾驶机动车有下列行为之一的，由公安交通管理部门依照道路交通安全法律法规予以处罚：……

[第 60 条 · 列举情形之一 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的列举情形之一。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_60 := review .alternative 5
theorem rule_5de90f8ca7f2_60 (xs : List Item) :
    check_5de90f8ca7f2_60 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5de90f8ca7f2_60 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5de90f8ca7f2_60 (List.replicate 5 .no) = .clear := by decide
example : check_5de90f8ca7f2_60 (List.replicate 5 .unknown) = .pending := by decide
example : check_5de90f8ca7f2_60 (List.replicate 4 .yes) = .wrongCount := by decide
```

</details>

> 第六十一条　……构成犯罪的，依法追究刑事责任。

[第 61 条 · 刑事责任分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_61 : Rule := ⟨"5de90f8ca7f2_61", .criminal, "构成犯罪的"⟩
theorem rule_5de90f8ca7f2_61 (x : Evidence) :
    review check_5de90f8ca7f2_61 x = .criminal ↔ supported check_5de90f8ca7f2_61 x :=
  supported_iff check_5de90f8ca7f2_61 x
example : tests check_5de90f8ca7f2_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl
```

</details>

> 第六十二条　……构成犯罪的，依法追究刑事责任。

[第 62 条 · 刑事责任分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_62 : Rule := ⟨"5de90f8ca7f2_62", .criminal, "构成犯罪的"⟩
theorem rule_5de90f8ca7f2_62 (x : Evidence) :
    review check_5de90f8ca7f2_62 x = .criminal ↔ supported check_5de90f8ca7f2_62 x :=
  supported_iff check_5de90f8ca7f2_62 x
example : tests check_5de90f8ca7f2_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl
```

</details>

> 第六十三条　……五十元以上二百元以下罚款……

[第 63 条 · 罚款区间 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_63 := inBand 5000 20000
theorem rule_5de90f8ca7f2_63 (fen : Nat) :
    check_5de90f8ca7f2_63 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5de90f8ca7f2_63 4999, check_5de90f8ca7f2_63 5000, check_5de90f8ca7f2_63 20000, check_5de90f8ca7f2_63 20001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十四条　……五十元以上二百元以下罚款……

[第 64 条 · 罚款区间 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1244)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_64 := inBand 5000 20000
theorem rule_5de90f8ca7f2_64 (fen : Nat) :
    check_5de90f8ca7f2_64 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5de90f8ca7f2_64 4999, check_5de90f8ca7f2_64 5000, check_5de90f8ca7f2_64 20000, check_5de90f8ca7f2_64 20001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十五条　乱涂、乱画、乱刻，随意张贴、喷涂广告，由城市管理部门责令清除……元以下罚款；情节严重的……的，由城市管理部门责令……

[第 65 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1259)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 涂画刻写或随意张贴喷涂广告时由城管责令清除，罚款分支另核
def branch_5de90f8ca7f2_65 (graffiti unregulatedAds cityOffice ordersRemoval : Bool) : Bool :=
  (graffiti || unregulatedAds) && (cityOffice && ordersRemoval)

theorem rule_5de90f8ca7f2_65 (graffiti unregulatedAds cityOffice ordersRemoval : Bool) :
    branch_5de90f8ca7f2_65 graffiti unregulatedAds cityOffice ordersRemoval = true ↔
      (graffiti = true ∨ unregulatedAds = true) ∧ (cityOffice = true ∧ ordersRemoval = true) := by
  simp [branch_5de90f8ca7f2_65]
example : branch_5de90f8ca7f2_65 true false true true = true := by decide
example : branch_5de90f8ca7f2_65 false false true true = false := by decide
example : branch_5de90f8ca7f2_65 false true true true = true := by decide
example : branch_5de90f8ca7f2_65 false true false true = false := by decide
example : branch_5de90f8ca7f2_65 false true true false = false := by decide
```

</details>

> 第六十六条　在建成区露天焚烧落叶、秸秆……的，由城市管理部门责令……处五百元以上二千元以下罚款；在其他区域露天焚烧的，由生态环境部门……

[第 66 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1280)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 建成区露天焚烧所列产烟物质的主管机关和改正要求
def branch_5de90f8ca7f2_66 (builtArea outdoorBurn smokeMaterial cityOffice ordersCorrection : Bool) : Bool :=
  builtArea && (outdoorBurn && (smokeMaterial && (cityOffice && ordersCorrection)))

theorem rule_5de90f8ca7f2_66 (builtArea outdoorBurn smokeMaterial cityOffice ordersCorrection : Bool) :
    branch_5de90f8ca7f2_66 builtArea outdoorBurn smokeMaterial cityOffice ordersCorrection = true ↔
      builtArea = true ∧ (outdoorBurn = true ∧ (smokeMaterial = true ∧ (cityOffice = true ∧ ordersCorrection = true))) := by
  simp [branch_5de90f8ca7f2_66]
example : branch_5de90f8ca7f2_66 true true true true true = true := by decide
example : branch_5de90f8ca7f2_66 false true true true true = false := by decide
example : branch_5de90f8ca7f2_66 true false true true true = false := by decide
example : branch_5de90f8ca7f2_66 true true false true true = false := by decide
example : branch_5de90f8ca7f2_66 true true true false true = false := by decide
example : branch_5de90f8ca7f2_66 true true true true false = false := by decide
```

</details>

> 第六十七条　……五千元以上二万元以下罚款……

[第 67 条 · 罚款区间 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1303)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_67 := inBand 500000 2000000
theorem rule_5de90f8ca7f2_67 (fen : Nat) :
    check_5de90f8ca7f2_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5de90f8ca7f2_67 499999, check_5de90f8ca7f2_67 500000, check_5de90f8ca7f2_67 2000000, check_5de90f8ca7f2_67 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十八条　违反规定猎捕野生动物的，按照野生动物保护法律法规予以处罚……

[第 68 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1318)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 违规猎捕野生动物时处罚转引的法规范围
def branch_5de90f8ca7f2_68 (wildAnimal unlawfulHunt wildlifeLawApplied : Bool) : Bool :=
  wildAnimal && (unlawfulHunt && wildlifeLawApplied)

theorem rule_5de90f8ca7f2_68 (wildAnimal unlawfulHunt wildlifeLawApplied : Bool) :
    branch_5de90f8ca7f2_68 wildAnimal unlawfulHunt wildlifeLawApplied = true ↔
      wildAnimal = true ∧ (unlawfulHunt = true ∧ wildlifeLawApplied = true) := by
  simp [branch_5de90f8ca7f2_68]
example : branch_5de90f8ca7f2_68 true true true = true := by decide
example : branch_5de90f8ca7f2_68 false true true = false := by decide
example : branch_5de90f8ca7f2_68 true false true = false := by decide
example : branch_5de90f8ca7f2_68 true true false = false := by decide
```

</details>

> 第六十九条　……二百元以上二千元以下罚款……

[第 69 条 · 罚款区间 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1339)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_69 := inBand 20000 200000
theorem rule_5de90f8ca7f2_69 (fen : Nat) :
    check_5de90f8ca7f2_69 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5de90f8ca7f2_69 19999, check_5de90f8ca7f2_69 20000, check_5de90f8ca7f2_69 200000, check_5de90f8ca7f2_69 200001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十条　违反规定在建成区的居民区内饲养家禽、家畜、鸽子的，由城市管理部门责令限期改正……不改正的，予以没收……元以上五百元以下罚款……

[第 70 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1354)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 建成区居民区违规饲养列举动物，限期届满未改正才进入没收分支
def branch_5de90f8ca7f2_70 (builtArea residentialZone forbiddenKeeping overdue uncorrected : Bool) : Bool :=
  builtArea && (residentialZone && (forbiddenKeeping && (overdue && uncorrected)))

theorem rule_5de90f8ca7f2_70 (builtArea residentialZone forbiddenKeeping overdue uncorrected : Bool) :
    branch_5de90f8ca7f2_70 builtArea residentialZone forbiddenKeeping overdue uncorrected = true ↔
      builtArea = true ∧ (residentialZone = true ∧ (forbiddenKeeping = true ∧ (overdue = true ∧ uncorrected = true))) := by
  simp [branch_5de90f8ca7f2_70]
example : branch_5de90f8ca7f2_70 true true true true true = true := by decide
example : branch_5de90f8ca7f2_70 false true true true true = false := by decide
example : branch_5de90f8ca7f2_70 true false true true true = false := by decide
example : branch_5de90f8ca7f2_70 true true false true true = false := by decide
example : branch_5de90f8ca7f2_70 true true true false true = false := by decide
example : branch_5de90f8ca7f2_70 true true true true false = false := by decide
```

</details>

> 第七十一条　……一百元以上五百元以下罚款……

[第 71 条 · 罚款区间 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1377)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅在本款罚款分支适用的前提下比较金额上下限，不判断是否处罚或其他制裁。
def check_5de90f8ca7f2_71 := inBand 10000 50000
theorem rule_5de90f8ca7f2_71 (fen : Nat) :
    check_5de90f8ca7f2_71 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5de90f8ca7f2_71 9999, check_5de90f8ca7f2_71 10000, check_5de90f8ca7f2_71 50000, check_5de90f8ca7f2_71 50001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十二条　在殡葬、祭扫中有下列行为之一的，由街道办事处、乡镇人民政府责令改正，拒不改正的，处二千元罚款；构成违反治安管理行为的，由公安机关依法予以处罚……用品，搭设灵棚，吹打念经，“送路”的……

[第 72 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1392)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 殡葬或祭扫中列明行为被责令改正后拒改的处罚前件，治安责任另核
def branch_5de90f8ca7f2_72 (funeral memorial listedAct correctionOrdered refusal : Bool) : Bool :=
  (funeral || memorial) && (listedAct && (correctionOrdered && refusal))

theorem rule_5de90f8ca7f2_72 (funeral memorial listedAct correctionOrdered refusal : Bool) :
    branch_5de90f8ca7f2_72 funeral memorial listedAct correctionOrdered refusal = true ↔
      (funeral = true ∨ memorial = true) ∧ (listedAct = true ∧ (correctionOrdered = true ∧ refusal = true)) := by
  simp [branch_5de90f8ca7f2_72]
example : branch_5de90f8ca7f2_72 true false true true true = true := by decide
example : branch_5de90f8ca7f2_72 false false true true true = false := by decide
example : branch_5de90f8ca7f2_72 false true true true true = true := by decide
example : branch_5de90f8ca7f2_72 false true false true true = false := by decide
example : branch_5de90f8ca7f2_72 false true true false true = false := by decide
example : branch_5de90f8ca7f2_72 false true true true false = false := by decide
```

</details>

> 第七十三条　制造、销售违反法律法规或者违背公序良俗的丧葬用品的，由民政部门会同市场监管部门责令改正，没收违法所得；没有违法所得或者违法所得不足十万元的，处三万元以上二十万元以下罚款；违法所得十万元以上的，处违法所得二倍以上五倍以下罚款。

[第 73 条 · 罚款幅度 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七十三条。以制造、销售违反法律法规或者违背公序良俗的丧葬用品为前提。
gain 是已认定的违法所得（无所得记零），不含另行没收的计算，也不等同于销售额。 -/
def funeralFine (gain yuan : Nat) : Prop :=
  if gain < 100000 then 30000 ≤ yuan ∧ yuan ≤ 200000
  else 2 * gain ≤ yuan ∧ yuan ≤ 5 * gain

theorem sharedBoundary (low high yuan : Nat) (hl : low < 100000) (hh : 100000 ≤ high) :
    (funeralFine low yuan ∧ funeralFine high yuan) ↔ high = 100000 ∧ yuan = 200000 := by
  simp only [funeralFine, if_pos hl, if_neg (Nat.not_lt.mpr hh)]
  omega

example : funeralFine 99999 200000 ∧ funeralFine 100000 200000 ∧
    ¬ funeralFine 100001 200000 := by simp [funeralFine]
```

</details>

> 第七十四条　……申请参加与文明行为促进工作相关的社会服务。行政执法部门可以根据违法行为和社会服务岗位设置的实际情况，安排违法行为人参加一定时长的社会服务；违法行为人参加并完成相应的社会……

[第 74 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1414)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 应受罚款者可申请参加相关社会服务，申请不自动抵免罚款
def branch_5de90f8ca7f2_74 (violation fineDue applicant relevantService : Bool) : Bool :=
  violation && (fineDue && (applicant && relevantService))

theorem rule_5de90f8ca7f2_74 (violation fineDue applicant relevantService : Bool) :
    branch_5de90f8ca7f2_74 violation fineDue applicant relevantService = true ↔
      violation = true ∧ (fineDue = true ∧ (applicant = true ∧ relevantService = true)) := by
  simp [branch_5de90f8ca7f2_74]
example : branch_5de90f8ca7f2_74 true true true true = true := by decide
example : branch_5de90f8ca7f2_74 false true true true = false := by decide
example : branch_5de90f8ca7f2_74 true false true true = false := by decide
example : branch_5de90f8ca7f2_74 true true false true = false := by decide
example : branch_5de90f8ca7f2_74 true true true false = false := by decide
```

</details>

> 第七十五条　……不文明行为实施人对劝阻者进行辱骂、推搡、威胁的，相关行政执法部门应当对其不文明行为依法从重处罚。……

[第 75 条 · 条件义务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1436)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的条件义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_75 : Clause := .duty "不文明行为实施人对劝阻者进行辱骂、推搡、威胁的" "相关行政执法部门" "对其不文明行为依法从重处罚"
theorem rule_5de90f8ca7f2_75 (f : Key → Fact) :
    evaluate check_5de90f8ca7f2_75 f = .opposed ↔ Opposed check_5de90f8ca7f2_75 f :=
  opposed_iff _ _
example : probes check_5de90f8ca7f2_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide
```

</details>

> 第七十六条　实施不文明行为屡教不改的，依法从重处罚;恶意连续或者多次实施不文明行为的，由公安机关依法处理……

[第 76 条 · 适用条件与行为分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1451)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 恶意连续或多次实施不文明行为的公安处理分支
def branch_5de90f8ca7f2_76 (uncivil malicious consecutive repeated : Bool) : Bool :=
  uncivil && (malicious && (consecutive || repeated))

theorem rule_5de90f8ca7f2_76 (uncivil malicious consecutive repeated : Bool) :
    branch_5de90f8ca7f2_76 uncivil malicious consecutive repeated = true ↔
      uncivil = true ∧ (malicious = true ∧ (consecutive = true ∨ repeated = true)) := by
  simp [branch_5de90f8ca7f2_76]
example : branch_5de90f8ca7f2_76 true true false true = true := by decide
example : branch_5de90f8ca7f2_76 false true false true = false := by decide
example : branch_5de90f8ca7f2_76 true false false true = false := by decide
example : branch_5de90f8ca7f2_76 true true true false = true := by decide
example : branch_5de90f8ca7f2_76 true true false false = false := by decide
```

</details>

> 第七十七条　行政执法部门对不文明行为作出处罚的，应当按照规定将处罚情况录入信用信息系统。……

[第 77 条 · 条件义务 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1473)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的条件义务。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_77 : Clause := .duty "行政执法部门对不文明行为作出处罚的" "" "按照规定将处罚情况录入信用信息系统"
theorem rule_5de90f8ca7f2_77 (f : Key → Fact) :
    evaluate check_5de90f8ca7f2_77 f = .opposed ↔ Opposed check_5de90f8ca7f2_77 f :=
  opposed_iff _ _
example : probes check_5de90f8ca7f2_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide
```

</details>

> 第七十八条　违反本条例的其他行为，法律法规有处罚规定的，从其规定。

[第 78 条 · 处罚转致核对 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1489)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的处罚转致核对。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_78 : Rule := ⟨"违反本条例的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_5de90f8ca7f2_78 (e : Evidence) :
    review check_5de90f8ca7f2_78 e = .refer ↔ directs check_5de90f8ca7f2_78 e :=
  refer_iff check_5de90f8ca7f2_78 e
example : tests check_5de90f8ca7f2_78 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl
```

</details>

> 第七十九条　被处罚人对行政执法部门作出的处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。

[第 79 条 · 条件许可行为 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1506)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的条件许可行为。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_79 : Rule := ⟨.may, some "被处罚人对行政执法部门作出的处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_5de90f8ca7f2_79 (x : Request) :
    basis check_5de90f8ca7f2_79 x = .allowed ↔ established check_5de90f8ca7f2_79 x :=
  basis_iff check_5de90f8ca7f2_79 x
example : tests check_5de90f8ca7f2_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl
```

</details>

> 第八十条　……构成犯罪的，依法追究刑事责任。

[第 80 条 · 刑事责任分支 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1522)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的刑事责任分支。适用前提、是否属于例外及其他款项另核。
def check_5de90f8ca7f2_80 : Rule := ⟨"5de90f8ca7f2_80", .criminal, "构成犯罪的"⟩
theorem rule_5de90f8ca7f2_80 (x : Evidence) :
    review check_5de90f8ca7f2_80 x = .criminal ↔ supported check_5de90f8ca7f2_80 x :=
  supported_iff check_5de90f8ca7f2_80 x
example : tests check_5de90f8ca7f2_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl
```

</details>

> 第八十一条　本条例自2019年5月1日起施行。

[第 81 条 · 何时开始施行 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L1538)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_5de90f8ca7f2_81 := reached 20190501
theorem rule_5de90f8ca7f2_81 (d : Nat) (h : check_5de90f8ca7f2_81 d) (later : Nat) (le : d ≤ later) :
    check_5de90f8ca7f2_81 later := reached_later h le
example : ¬ check_5de90f8ca7f2_81 20190430 ∧ check_5de90f8ca7f2_81 20190501 := by
  unfold check_5de90f8ca7f2_81 reached
  decide
```

</details>

### [天津市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf)

索引公布日 2022-07-27，施行日 2022-09-01。

> 第四十二条　本市实行景区、宾馆饭店、旅行社、旅游民宿质量标准等级评定制度，对提出评定申请的经营者，按照有关规定予以评定并公布。
> 取得质量标准等级的景区、宾馆饭店、旅行社、旅游民宿，其提供的设施和服务不得低于相应标准；未取得质量标准等级的，不得使用相关质量等级的称谓和标识。
> 对已取得质量标准等级的单位，应当定期复核并公布。

[第 42 条 · 第二款所列四类经营者的设施服务标准及等级称谓、标识 · 查看 Lean 形式化](天津市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列四类经营者的设施服务标准及等级称谓、标识。已取得等级的经营者所提供的设施与服务均须达到相应标准；未取得等级的经营者不得使用相关等级称谓或标识。 -/
def compliesWithRatingRule
    (hasRating facilitiesMeetStandard serviceMeetsStandard usesTitle usesMark : Bool) : Bool :=
  if hasRating then
    facilitiesMeetStandard && serviceMeetsStandard
  else
    !usesTitle && !usesMark

theorem substandardServiceFailsRatingRule (usesTitle usesMark : Bool) :
    compliesWithRatingRule true true false usesTitle usesMark = false := by
  rfl

example : compliesWithRatingRule true true true true true = true := by decide
example : compliesWithRatingRule false false false false false = true := by decide
example : compliesWithRatingRule false true true false true = false := by decide
```

</details>

### [天津市村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第三十六条　村民委员会的任期，从公布新的村民委员会成员开始到公布选举出下一届村民委员会成员为止。

[第 36 条 · 任期的公告起止 · 查看 Lean 形式化](天津市村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任期的公告起止。从公布本届成员至公布下届选举成员为止，以事件顺序号表示 -/
def inVillageCommitteeTerm (announcedCurrent announcedNext currentEvent : Nat) : Bool :=
  decide (announcedCurrent ≤ currentEvent ∧ currentEvent < announcedNext)

theorem villageCommitteeTermPublicationBoundary : inVillageCommitteeTerm 10 20 10 = true ∧ inVillageCommitteeTerm 10 20 20 = false := by decide

example : inVillageCommitteeTerm 10 20 19 = true := by decide
example : inVillageCommitteeTerm 10 20 9 = false := by decide
```

</details>

> 第四十一条　被罢免的村民委员会成员，自罢免要求通过之日起终止职务，十日内办理完工作交接手续。

[第 41 条 · 罢免后交接时限 · 查看 Lean 形式化](天津市村民委员会选举办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罢免后交接时限。罢免要求通过日起终止职务，交接应在十日内完成 -/
def removedMemberHandoverTimely (removalApproved : Bool) (daysSinceApproval : Nat) : Bool :=
  removalApproved && decide (daysSinceApproval ≤ 10)

theorem villageCommitteeHandoverBoundary : removedMemberHandoverTimely true 10 = true ∧ removedMemberHandoverTimely true 11 = false := by decide

example : removedMemberHandoverTimely true 9 = true := by decide
example : removedMemberHandoverTimely false 9 = false := by decide
```

</details>

> 第四十九条　以暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等不正当手段当选村民委员会成员的，当选无效。

[第 49 条 · 以不正当手段当选无效 · 查看 Lean 形式化](天津市村民委员会选举办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以不正当手段当选无效。条示不正当手段促成村委会成员当选的，当选无效 -/
def irregularVillageElectionInvalid (elected councilMember electionWonByUnlawfulMeans : Bool) : Bool :=
  elected && councilMember && electionWonByUnlawfulMeans

theorem villageElectionInvalidityBoundary : irregularVillageElectionInvalid true true true = true := by decide

example : irregularVillageElectionInvalid true true true = true := by decide
example : irregularVillageElectionInvalid true true false = false := by decide
```

</details>

### [天津市标准化条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340)

索引公布日 2022-09-27，施行日 2022-11-01。

> 第八条　本市积极参与国家标准化工作，支持企业、社会团体和教育、科研机构等主导或者参与国家标准、行业标准的制定，在高端装备制造、智能科技、碳达峰碳中和、生物医药、汽车及新能源汽车等关键技术领域加强标准化研究，将科技成果、先进技术和管理经验转化为先进标准。

[第 8 条 · 参与制定国家及行业标准的支持 · 查看 Lean 形式化](天津市标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与制定国家及行业标准的支持。支持企业社会团体教育科研机构主导或参加国家行业标准制定 -/
def nationalStandardsParticipationSupported (enterprise socialOrganization educationResearchInstitution nationalStandard sectorStandard standardsDevelopment : Bool) : Bool :=
  (enterprise || socialOrganization || educationResearchInstitution) && (nationalStandard || sectorStandard) && standardsDevelopment

theorem nationalStandardsParticipationSupportedBoundary :
    nationalStandardsParticipationSupported true true true true true true = true ∧ nationalStandardsParticipationSupported true true true true true false = false := by decide

example : nationalStandardsParticipationSupported true true true true true true = true := by decide
example : nationalStandardsParticipationSupported true true true true true false = false := by decide
```

</details>

### [天津市档案条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第三十三条　经开放审核到期不宜开放的档案，由国家档案馆报同级档案主管部门同意，可以延期向社会开放。
> 延期向社会开放档案的具体标准和范围，由国家档案馆结合职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法依规确定。

[第 33 条 · 国家档案馆延期开放的条件 · 查看 Lean 形式化](天津市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家档案馆延期开放的条件。国家档案馆经开放审核认定档案到期不宜开放并报经同级档案主管部门同意后，可以延期开放 -/
def article33MayDefer (unsuitableOnReview approvedByPeerAuthority : Bool) : Bool :=
  unsuitableOnReview && approvedByPeerAuthority

theorem reviewWithoutConsentInsufficient (unsuitableOnReview : Bool) :
    article33MayDefer unsuitableOnReview false = false := by
  cases unsuitableOnReview <;> rfl

example : article33MayDefer true true = true := rfl
example : article33MayDefer false true = false := rfl
example : article33MayDefer true false = false := rfl
```

</details>

### [天津市植物保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第二条　本条例所称植物保护，是指对农业、林业有害生物的监测、预报、预防、治理和控制。

[第 2 条 · 定义 · 查看 Lean 形式化](天津市植物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义。植物保护包括对农业林业有害生物开展的所列活动 -/
inductive ProtectionActivity where
  | monitoring | forecast | prevention | management | control | other
  deriving DecidableEq

def plantProtectionActivity (agricultureOrForestryPest : Bool) (activity : ProtectionActivity) : Bool :=
  agricultureOrForestryPest && decide (activity ≠ .other)

theorem monitoringFallsWithinPlantProtection :
    plantProtectionActivity true .monitoring = true := by decide
example : plantProtectionActivity true .forecast = true := by decide
example : plantProtectionActivity false .monitoring = false := by decide
```

</details>

> 第十一条　全市及跨区农业、林业有害生物的预报和警报，分别由市农业、林业植物保护机构发布。
> 区行政区域内农业、林业有害生物的预报和警报，分别由区农业、林业植物保护机构发布。
> 其他任何组织和个人不得擅自向社会发布农业、林业有害生物的预报和警报。

[第 11 条 · 预报警报发布职责 · 查看 Lean 形式化](天津市植物保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预报警报发布职责。按预警地域与农业林业类别确定负责发布的机构 -/
inductive Coverage where
  | citywide | crossDistrict | oneDistrict
  deriving DecidableEq
inductive Sector where
  | agriculture | forestry
  deriving DecidableEq
inductive Publisher where
  | city (sector : Sector) | district (sector : Sector) | other
  deriving DecidableEq

def authorizedPublisher (coverage : Coverage) (sector : Sector) (publisher : Publisher) : Bool :=
  match coverage with
  | .citywide | .crossDistrict => decide (publisher = .city sector)
  | .oneDistrict => decide (publisher = .district sector)

theorem crossDistrictForestryPublication :
    authorizedPublisher .crossDistrict .forestry (.city .forestry) = true := by decide
example : authorizedPublisher .oneDistrict .agriculture (.district .agriculture) = true := by decide
example : authorizedPublisher .citywide .forestry .other = false := by decide
```

</details>

> 第十四条　农业、林业生产经营组织和个人应当按照“谁经营、谁防治”的原则，对农业、林业有害生物进行预防和治理。
> 在发生有害生物危害时，有关农业、林业生产经营组织或者个人应当及时除治，并对被有害生物污染的植物残株进行无害化处理，防止有害生物扩散蔓延。

[第 14 条 · 经营者责任 · 查看 Lean 形式化](天津市植物保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者责任。农业林业生产经营组织和个人对自身经营活动承担预防治理职责 -/
inductive Operator where
  | organization | individual | nonOperator
  deriving DecidableEq

def responsibleForPlantProtection (agricultureOrForestry : Bool) (operator : Operator) : Bool :=
  agricultureOrForestry && decide (operator ≠ .nonOperator)

theorem individualOperatorResponsible : responsibleForPlantProtection true .individual = true := by decide
example : responsibleForPlantProtection true .organization = true := by decide
example : responsibleForPlantProtection false .organization = false := by decide
```

</details>

> 第十五条　市农业、林业行政主管部门根据农业、林业有害生物的抗药性、农林产品质量安全和环境保护的要求，提出在一定区域或者时段内禁用、限用的植物保护技术和产品的目录，报市人民政府批准并公布实施。

[第 15 条 · 目录审批程序 · 查看 Lean 形式化](天津市植物保护条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录审批程序。市农业林业主管部门提出目录，经市政府批准并公布实施 -/
def catalogProcedureComplete (proposedByCitySectorAuthorities cityGovernmentApproved published : Bool) : Bool :=
  proposedByCitySectorAuthorities && cityGovernmentApproved && published

theorem catalogRequiresCityApproval (p u : Bool) : catalogProcedureComplete p false u = false := by
  simp [catalogProcedureComplete]
example : catalogProcedureComplete true true true = true := by decide
example : catalogProcedureComplete true true false = false := by decide
```

</details>

> 第十九条　发生重大农业、林业有害生物灾害或者外来有害生物入侵突发事件时，农业、林业植物保护机构应当及时将灾情、疫情向本级农业、林业行政主管部门和上级植物保护机构报告，市和区农业、林业行政主管部门核实灾情、疫情后，应当立即报告同级人民政府。

[第 19 条 · 机构报告职责 · 查看 Lean 形式化](天津市植物保护条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构报告职责。重大灾害或外来入侵突发事件触发植物保护机构及时双线报告，同级主管部门核实后立即报告同级政府 -/
inductive ReportRecipient where
  | sameLevelSectorAuthority | superiorProtectionInstitution | sameLevelGovernment | other
  deriving DecidableEq

def protectionInstitutionReport (majorDisaster invasionEmergency : Bool) (recipient : ReportRecipient) : Bool :=
  (majorDisaster || invasionEmergency) &&
    (decide (recipient = .sameLevelSectorAuthority) || decide (recipient = .superiorProtectionInstitution))

def authorityReportsImmediately (majorDisaster invasionEmergency verified : Bool) (recipient : ReportRecipient) : Bool :=
  (majorDisaster || invasionEmergency) && verified && decide (recipient = .sameLevelGovernment)

theorem invasionReportRecipients :
    protectionInstitutionReport false true .sameLevelSectorAuthority = true ∧
    protectionInstitutionReport false true .superiorProtectionInstitution = true := by decide
example : authorityReportsImmediately true false true .sameLevelGovernment = true := by decide
example : authorityReportsImmediately true false false .sameLevelGovernment = false := by decide
```

</details>

> 第二十条　重大农业、林业有害生物灾区和外来有害生物入侵疫区的划定及撤销，由市农业、林业行政主管部门提出，报市人民政府批准并公布。

[第 20 条 · 划定和撤销程序 · 查看 Lean 形式化](天津市植物保护条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定和撤销程序。灾区和疫区的划定或撤销均由市主管部门提出，报市政府批准并公布 -/
inductive ZoneDecision where
  | designate | revoke | other
  deriving DecidableEq

def zoneProcedureComplete (decision : ZoneDecision) (cityAuthoritiesProposed cityGovernmentApproved published : Bool) : Bool :=
  decide (decision ≠ .other) && cityAuthoritiesProposed && cityGovernmentApproved && published

theorem revocationRequiresApprovalAndPublication (approved published : Bool) :
    zoneProcedureComplete .revoke true approved published = (approved && published) := by
  simp [zoneProcedureComplete]
example : zoneProcedureComplete .designate true true true = true := by decide
example : zoneProcedureComplete .revoke false true true = false := by decide
```

</details>

> 第二十六条　任何组织和个人不得擅自引进本市未曾发生的农业、林业有害生物活体，因教学、科学研究等特殊情况确需引进的，应当经市农业、林业行政主管部门批准，并采取严密措施，防止扩散。

[第 26 条 · 许可的必要条件 · 查看 Lean 形式化](天津市植物保护条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可的必要条件。对法定引进例外抽象表示主管部门批准的必要性 -/
def introductionExceptionConditionsMet (demonstratedSpecialNeed citySectorApproval containmentSafeguards : Bool) : Bool :=
  demonstratedSpecialNeed && citySectorApproval && containmentSafeguards

theorem exceptionRequiresSectorApproval (n s : Bool) :
    introductionExceptionConditionsMet n false s = false := by
  simp [introductionExceptionConditionsMet]
example : introductionExceptionConditionsMet true true true = true := by decide
example : introductionExceptionConditionsMet false true true = false := by decide
```

</details>

> 第三十四条　本条例下列用语的含义：
> （一）农业、林业有害生物，是指对农业、林业植物及产品产生危害的病（有害微生物）、虫（害虫、害螨）、草、鼠及其他有害动物和植物。
> （二）重大农业、林业有害生物灾害，是指对农业、林业植物及产品造成重大危害和严重损失的迁飞性、暴发性虫害和流行性植物病害及其他生物灾害。
> （三）农业、林业外来有害生物入侵，是指某种有害生物由本市以外经自然的或者人为的途径侵入到本市，并对农林生产、生物多样性、人身健康造成危害的过程。

[第 34 条 · 法定概念 · 查看 Lean 形式化](天津市植物保护条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定概念。以法定对象、重大危害和严重损失及外来地点与危害要素描述定义 -/
def statutoryPest (listedOrganismType harmsPlantOrProduct : Bool) : Bool :=
  listedOrganismType && harmsPlantOrProduct

def statutoryMajorDisaster (listedDisasterType majorHarm severeLoss : Bool) : Bool :=
  listedDisasterType && majorHarm && severeLoss

def statutoryInvasion (pest entersFromOutside statutoryHarm : Bool) : Bool :=
  pest && entersFromOutside && statutoryHarm

theorem majorDisasterRequiresSevereLoss (t h : Bool) : statutoryMajorDisaster t h false = false := by
  simp [statutoryMajorDisaster]
example : statutoryPest true true = true := by decide
example : statutoryInvasion true false true = false := by decide
```

</details>

> 第三十五条　植物保护工作中的植物检疫和农药管理，法律、法规另有规定的从其规定。

[第 35 条 · 适用顺序 · 查看 Lean 形式化](天津市植物保护条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用顺序。植物检疫或者农药管理有法律法规另行规定时适用另行规定 -/
inductive PlantMatter where
  | quarantine | pesticideManagement | other
  deriving DecidableEq

def followsSeparateRules (matter : PlantMatter) (separateLawOrRegulation : Bool) : Bool :=
  decide (matter ≠ .other) && separateLawOrRegulation

theorem separateQuarantineRulesTakePrecedence : followsSeparateRules .quarantine true = true := by decide
example : followsSeparateRules .pesticideManagement true = true := by decide
example : followsSeparateRules .quarantine false = false := by decide
```

</details>

> 第三十六条　城市管理部门管理的林木等植物，其病虫害防治工作由城市管理部门参照本条例执行。

[第 36 条 · 城市管理部门职责 · 查看 Lean 形式化](天津市植物保护条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理部门职责。城市管理部门对其管理植物的病虫害防治参照本条例执行 -/
def urbanDepartmentFollowsRules (managedPlants protectionWork : Bool) : Bool :=
  managedPlants && protectionWork

theorem urbanManagementAppliesRulesByReference :
    urbanDepartmentFollowsRules true true = true := by decide
example : urbanDepartmentFollowsRules true false = false := by decide
example : urbanDepartmentFollowsRules false true = false := by decide
```

</details>

### [天津市残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f)

索引公布日 2012-02-22，施行日 2012-05-01。

> 第二十七条　本市行政区域内的机关、团体、企业事业单位和民办非企业单位应当按不低于本单位在职职工总数百分之一点五的比例安排残疾人就业。
> 安排残疾人就业达不到规定比例的，应当说明情况、做出安置计划，并依法缴纳残疾人就业保障金。
> 残疾人就业保障金的征收、管理、使用和监督，按照国家和本市有关规定执行。

[第 27 条 · 第二十七条前两款就业比例与未达标义务 · 查看 Lean 形式化](天津市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条前两款就业比例与未达标义务。对条文所列本市单位，以整数交叉相乘检验百分之一点五的最低比例。未达标须说明情况、作出安置计划并依法缴纳保障金。 -/
def meetsEmploymentShare (total employedWithDisabilities : Nat) : Prop :=
  3 * total ≤ 200 * employedWithDisabilities

def owesShortfallActions (total employedWithDisabilities : Nat) : Prop :=
  ¬ meetsEmploymentShare total employedWithDisabilities

theorem two_hundred_staff_requires_three (employedWithDisabilities : Nat) :
    owesShortfallActions 200 employedWithDisabilities ↔ employedWithDisabilities < 3 := by
  unfold owesShortfallActions meetsEmploymentShare
  omega

example : meetsEmploymentShare 200 3 := by unfold meetsEmploymentShare; decide
example : owesShortfallActions 200 2 := by unfold owesShortfallActions meetsEmploymentShare; decide
```

</details>

> 第三十二条　公园、展览馆、博物馆、文化馆、纪念馆、图书馆、体育馆等公共文化体育设施和旅游景点，应当对残疾人免费开放。
> 城乡公共体育健身场所应当配置适合残疾人身心特点的健身康复器材。
> 残疾人持有效证件免费乘坐市内公共汽车、地铁等公共交通工具。

[第 32 条 · 第三十二条第三款市内公共交通 · 查看 Lean 形式化](天津市残疾人保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第三款市内公共交通。残疾人持有效证件免费乘坐市内公共交通工具。 -/
def qualifiesForFreeCityTransit (hasDisability hasValidDocument isCityPublicTransit : Bool) : Bool :=
  hasDisability && hasValidDocument && isCityPublicTransit

theorem free_ride_requires_valid_document (hasDisability hasValidDocument : Bool)
    (h : qualifiesForFreeCityTransit hasDisability hasValidDocument true = true) :
    hasValidDocument = true := by
  simp [qualifiesForFreeCityTransit] at h
  exact h.2

example : qualifiesForFreeCityTransit true true true = true := by decide
example : qualifiesForFreeCityTransit true false true = false := by decide
```

</details>

### [天津市民办教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5)

索引公布日 2011-01-06。

> 第三条　民办教育事业属于公益性事业，是国家教育事业的组成部分。民办学校与公办学校具有同等的法律地位。

[第 3 条 · 民办教育公益属性及学校法律地位 · 查看 Lean 形式化](天津市民办教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办教育公益属性及学校法律地位。民办教育属于公益性事业和国家教育事业组成部分，民办学校与公办学校法律地位同等 -/
inductive SchoolSector where
  | privateSchool | publicSchool

inductive LegalStatus where
  | school

def schoolLegalStatus : SchoolSector → LegalStatus
  | .privateSchool | .publicSchool => .school

def satisfiesPrivateEducationClassification
    (publicWelfare partOfNationalEducation : Bool) : Bool :=
  publicWelfare && partOfNationalEducation

theorem privatePublicLegalStatusEqual :
    schoolLegalStatus .privateSchool = schoolLegalStatus .publicSchool := rfl

example : satisfiesPrivateEducationClassification true true = true := by decide
example : satisfiesPrivateEducationClassification true false = false := by decide
```

</details>

> 第二十三条　民办学校和公办学校之间、民办学校之间的教师流动，其工龄和教龄均应连续计算。

[第 23 条 · 教师流动的工龄与教龄 · 查看 Lean 形式化](天津市民办教育促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师流动的工龄与教龄。民办学校与公办学校之间以及民办学校之间流动时，两类年限连续计算 -/
def transferContinuity (fromSector toSector : SchoolSector) : Option (Bool × Bool) :=
  match fromSector, toSector with
  | .publicSchool, .publicSchool => none
  | _, _ => some (true, true)

theorem privateTransferPreservesBothServiceClocks :
    transferContinuity .privateSchool .privateSchool = some (true, true) := rfl

example : transferContinuity .publicSchool .privateSchool = some (true, true) := by decide
example : transferContinuity .publicSchool .publicSchool = none := by decide
```

</details>

> 第四十四条　民办学校受教育者在升学、就业、参加先进评选、乘坐交通工具、社会优待、医疗保险等方面，享有与同级同类公办学校受教育者同等的权利。

[第 44 条 · 同级同类教育者权利比较 · 查看 Lean 形式化](天津市民办教育促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级同类教育者权利比较。列举的升学、就业、参加先进评选、交通工具、社会优待、医疗保险等方面适用同级同类公办学校的权利基准 -/
inductive ListedRight where
  | furtherStudy | employment | honors | transport | socialPreferences | healthInsurance

def publicBenchmarkFor (sameLevel sameType : Bool) (_ : ListedRight) : Bool :=
  sameLevel && sameType

theorem comparableStudentsUsePublicBenchmark (area : ListedRight) :
    publicBenchmarkFor true true area = true := rfl

example : publicBenchmarkFor true true .employment = true := by decide
example : publicBenchmarkFor true false .healthInsurance = false := by decide
```

</details>

### [天津市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4)

索引公布日 2012-07-17。

> 第三条　气象灾害防御工作实行以人为本、科学防御、统筹规划、政府主导、分级负责、部门联动、社会参与的原则。

[第 3 条 · 气象灾害防御总体原则 · 查看 Lean 形式化](天津市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害防御总体原则。七项并列原则包括以人为本、科学防御、统筹规划、政府主导、分级负责、部门联动及社会参与 -/
structure DisasterPreventionPrinciples where
  peopleCentered : Bool
  scienceBased : Bool
  coordinatedPlanning : Bool
  governmentLed : Bool
  tieredResponsibility : Bool
  interagencyCoordination : Bool
  publicParticipation : Bool

def coversAllPrinciples (p : DisasterPreventionPrinciples) : Bool :=
  p.peopleCentered && p.scienceBased && p.coordinatedPlanning &&
    p.governmentLed && p.tieredResponsibility && p.interagencyCoordination &&
    p.publicParticipation

theorem socialParticipationRequired (p : DisasterPreventionPrinciples)
    (h : p.publicParticipation = false) : coversAllPrinciples p = false := by
  simp [coversAllPrinciples, h]

example : coversAllPrinciples ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : coversAllPrinciples ⟨true, true, true, true, true, true, false⟩ = false := by decide
```

</details>

### [天津市水污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391)

索引公布日 2020-09-25，施行日 2020-09-25。

> 第五十二条　排放下列污水的单位，应当按照相关标准进行预处理后排入城镇污水管网：
> （一）医疗卫生机构产生的含病原体的污水；
> （二）含难以生物降解的有机污染物的废水；
> （三）含高盐的工业废水。

[第 52 条 · 所列污水排入城镇管网条件 · 查看 Lean 形式化](天津市水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列污水排入城镇管网条件。所列医疗机构污水、难降解有机废水或高盐工业废水须符合规定的预处理标准 -/
def industrialAndMedicalSewagePrecondition (coveredMedicalSewage persistentOrganicSewage highSaltIndustrialSewage urbanSewageNetworkDischarge conformsToPretreatmentStandard : Bool) : Bool :=
  (coveredMedicalSewage || persistentOrganicSewage || highSaltIndustrialSewage) && urbanSewageNetworkDischarge && conformsToPretreatmentStandard

theorem industrialAndMedicalSewagePreconditionBoundary :
    industrialAndMedicalSewagePrecondition true true true true true = true ∧ industrialAndMedicalSewagePrecondition true true true true false = false := by decide

example : industrialAndMedicalSewagePrecondition true true true true true = true := by decide
example : industrialAndMedicalSewagePrecondition true true true true false = false := by decide
```

</details>

> 第五十八条　本市鼓励种植业采取测土配方施肥、病虫害生物防治、节水灌溉等措施，减少化肥、农药施用量，防止污染水环境。

[第 58 条 · 种植业防治水污染的鼓励事项 · 查看 Lean 形式化](天津市水污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种植业防治水污染的鼓励事项。鼓励节水灌溉和减少化肥农药使用以防止水污染 -/
def cropWaterPollutionReductionPolicy (cropProduction waterSavingIrrigation reducedFertilizerUse reducedPesticideUse : Bool) : Bool :=
  cropProduction && (waterSavingIrrigation || reducedFertilizerUse || reducedPesticideUse)

theorem cropWaterPollutionReductionPolicyBoundary :
    cropWaterPollutionReductionPolicy true true true true = true ∧ cropWaterPollutionReductionPolicy false true true true = false := by decide

example : cropWaterPollutionReductionPolicy true true true true = true := by decide
example : cropWaterPollutionReductionPolicy false true true true = false := by decide
```

</details>

> 第五十九条　禁止在农业种植中利用工业废水和城镇污水灌溉，禁止利用有毒有害的污泥做肥料，禁止违反规定使用剧毒、高残留农药。

[第 59 条 · 农业种植禁止的灌溉肥料农药 · 查看 Lean 形式化](天津市水污染防治条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业种植禁止的灌溉肥料农药。不得工业废水城镇污水灌溉、使用有害污泥，或违规使用规定农药 -/
def prohibitedAgriculturalInputs (agriculturalPlanting industrialWastewaterIrrigation municipalSewageIrrigation hazardousSludgeFertilizer unlawfulListedPesticideUse : Bool) : Bool :=
  agriculturalPlanting && (industrialWastewaterIrrigation || municipalSewageIrrigation || hazardousSludgeFertilizer || unlawfulListedPesticideUse)

theorem prohibitedAgriculturalInputsBoundary :
    prohibitedAgriculturalInputs true true true true true = true ∧ prohibitedAgriculturalInputs false true true true true = false := by decide

example : prohibitedAgriculturalInputs true true true true true = true := by decide
example : prohibitedAgriculturalInputs false true true true true = false := by decide
```

</details>

### [天津市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第十六条　河道入海口的划定，纵向由挡潮闸起，无挡潮闸的由河道入海口的海岸线起，向海侧延伸至拦门沙的外缘；横向由河道入海口的中心线起，向两侧各延伸一千五百米至四千米。

[第 16 条 · 入海口横向边界法定区间 · 查看 Lean 形式化](天津市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入海口横向边界法定区间。横向自中心线向两侧各延伸一千五百至四千米，纵向起点按是否有挡潮闸确定 -/
def riverMouthSideDistanceValid (meters : Nat) : Bool :=
  decide (1500 ≤ meters ∧ meters ≤ 4000)

def riverMouthOriginCorrect (hasTidalGate startsAtGate startsAtCoastline : Bool) : Bool :=
  if hasTidalGate then startsAtGate else startsAtCoastline

theorem riverMouthWidthBounds :
    riverMouthSideDistanceValid 1500 = true ∧ riverMouthSideDistanceValid 4000 = true ∧
    riverMouthSideDistanceValid 4001 = false := by decide

example : riverMouthOriginCorrect false false true = true := by decide
example : riverMouthSideDistanceValid 1499 = false := by decide
```

</details>

### [天津市沿海边防治安管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c)

索引公布日 2016-03-30。

> 第十六条　公安边防部门对船舶所有人和出海作业人员，应当进行治安防范和相关法律知识的宣传教育活动。

[第 16 条 · 公安边防宣传教育职责 · 查看 Lean 形式化](天津市沿海边防治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安边防宣传教育职责。公安边防部门对船舶所有人及出海作业人员开展治安防范和法律知识教育 -/
def coastalLegalEducationDuty (publicSecurityBorderAuthority vesselOwner seaWorker legalAndPreventionEducation : Bool) : Bool :=
  publicSecurityBorderAuthority && (vesselOwner || seaWorker) && legalAndPreventionEducation

theorem coastalLegalEducationDutyBoundary :
    coastalLegalEducationDuty true true true true = true ∧ coastalLegalEducationDuty true true true false = false := by decide

example : coastalLegalEducationDuty true true true true = true := by decide
example : coastalLegalEducationDuty true true true false = false := by decide
```

</details>

### [天津市法律援助若干规定](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392)

索引公布日 2024-09-27，施行日 2024-11-01。

> 第十一条　本市加强与北京市、河北省以及其他地区的法律援助交流合作，鼓励和支持法律援助机构在案件办理和质量评估、人员培训、业务交流、宣传教育等方面深化区域协作，提高法律援助服务水平。

[第 11 条 · 法律援助机构跨地区协作 · 查看 Lean 形式化](天津市法律援助若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助机构跨地区协作。支持与列明地区协作办案、质量评估、培训及业务宣传等 -/
def regionalLegalAidCollaboration (legalAidInstitution regionalCooperation caseHandling qualityEvaluation staffTraining communicationOrEducation : Bool) : Bool :=
  legalAidInstitution && regionalCooperation && (caseHandling || qualityEvaluation || staffTraining || communicationOrEducation)

theorem regionalLegalAidCollaborationBoundary :
    regionalLegalAidCollaboration true true true true true true = true ∧ regionalLegalAidCollaboration true false true true true true = false := by decide

example : regionalLegalAidCollaboration true true true true true true = true := by decide
example : regionalLegalAidCollaboration true false true true true true = false := by decide
```

</details>

### [天津市法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966)

索引公布日 2023-07-27，施行日 2023-09-01。

> 第九条　市和区法治宣传教育主管部门应当会同有关部门拟订本行政区域的法治宣传教育规划，按照有关规定报请批准后组织实施，并向社会公开。
> 拟订法治宣传教育规划应当深入开展调查研究，通过多种途径和方式广泛听取各方面的意见和建议，明确法治宣传教育的重点对象和主要内容，提升法治宣传教育规划的科学化、法治化、规范化水平。
> 法治宣传教育主管部门应当会同有关部门按照法治宣传教育规划制定年度法治宣传教育计划，并组织实施。

[第 9 条 · 市和区法治宣传教育主管部门组织实施和公开规划的程序 · 查看 Lean 形式化](天津市法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区法治宣传教育主管部门组织实施和公开规划的程序。本模型检验主管部门与有关部门共同拟订规划，开展调查研究并广泛听取意见和建议，经报请批准后组织实施并向社会公开的要求。 -/
def planningProcedureMet (jointDraft researched broadConsultation : Bool)
    (approvalStep implementationStep : Nat) (madePublic : Bool) : Bool :=
  jointDraft && researched && broadConsultation &&
    decide (approvalStep < implementationStep) && madePublic

theorem approvalMustPrecedeImplementation (approvalStep implementationStep : Nat)
    (h : implementationStep ≤ approvalStep) :
    planningProcedureMet true true true approvalStep implementationStep true = false := by
  simp [planningProcedureMet, Nat.not_lt.mpr h]

example : planningProcedureMet true true true 1 2 true = true := by decide
example : planningProcedureMet true true true 2 2 true = false := by decide
example : planningProcedureMet true true false 1 2 true = false := by decide
```

</details>

### [天津市测绘条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第三十二条　向社会公开主要表现地在本市行政区域范围内的地图，应当报送市规划资源部门审核。景区图、街区图、地铁线路图等内容简单的地图除外。

[第 32 条 · 须报市规划资源部门审核的公开地图及简单地图例外 · 查看 Lean 形式化](天津市测绘条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 须报市规划资源部门审核的公开地图及简单地图例外。向社会公开且主要表现地在天津市行政区域范围内的地图须报审，内容简单的地图可适用例外。 -/
def municipalMapReviewRequired (publiclyReleased primarilyInTianjin simpleContent : Bool) : Bool :=
  publiclyReleased && primarilyInTianjin && !simpleContent

theorem simpleMapIsExempt (publiclyReleased primarilyInTianjin : Bool) :
    municipalMapReviewRequired publiclyReleased primarilyInTianjin true = false := by
  simp [municipalMapReviewRequired]

example : municipalMapReviewRequired true true false = true := by decide
example : municipalMapReviewRequired true true true = false := by decide
example : municipalMapReviewRequired true false false = false := by decide
```

</details>

### [天津市消防条例](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369)

索引公布日 2021-09-27，施行日 2021-11-09。

> 第五条　维护消防安全是全社会的共同责任。
> 任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务。任何单位和成年人都有参加有组织的灭火工作的义务。

[第 5 条 · 有组织灭火参与义务 · 查看 Lean 形式化](天津市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有组织灭火参与义务。单位和成年人有参加有组织灭火工作的义务 -/
def organizedSuppressionDuty (organizedSuppression unit adult : Bool) : Bool :=
  organizedSuppression && (unit || adult)

theorem organizedSuppressionDutyBoundary :
    organizedSuppressionDuty true true true = true ∧ organizedSuppressionDuty false true true = false := by decide

example : organizedSuppressionDuty true true true = true := by decide
example : organizedSuppressionDuty false true true = false := by decide
```

</details>

> 第三十条　人员密集场所应当在醒目位置设置视频、警示牌或者采用广播等形式对公众提示下列事项：
> 场所的消防安全注意事项；
> 场所的安全逃生路线、安全出口的具体位置以及遇到火灾等紧急情况时正确逃生、自救的方法；
> 场所内灭火器、火灾逃生面罩、手电筒等灭火、逃生设备器材的具体位置和使用方法。

[第 30 条 · 人员密集场所提供消防提示 · 查看 Lean 形式化](天津市消防条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员密集场所提供消防提示。人员密集场所在醒目位置或者通过广播向公众告知消防安全注意事项 -/
def publicFireNoticeDuty (crowdedVenue publicNotice prominentDisplay broadcast : Bool) : Bool :=
  crowdedVenue && publicNotice && (prominentDisplay || broadcast)

theorem publicFireNoticeDutyBoundary :
    publicFireNoticeDuty true true true true = true ∧ publicFireNoticeDuty true false true true = false := by decide

example : publicFireNoticeDuty true true true true = true := by decide
example : publicFireNoticeDuty true false true true = false := by decide
```

</details>

> 第四十九条　公安派出所按照国务院公安部门的消防监督检查的有关规定，负责日常消防监督检查，开展消防宣传教育。

[第 49 条 · 公安派出所的宣传和日常监督职责 · 查看 Lean 形式化](天津市消防条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安派出所的宣传和日常监督职责。公安派出所按照国务院公安部门有关规定负责日常检查及宣传教育 -/
def policeStationFireResponsibilities (policeStation actsUnderNationalRules routineInspection publicEducation : Bool) : Bool :=
  policeStation && actsUnderNationalRules && routineInspection && publicEducation

theorem policeStationFireResponsibilitiesBoundary :
    policeStationFireResponsibilities true true true true = true ∧ policeStationFireResponsibilities true true true false = false := by decide

example : policeStationFireResponsibilities true true true true = true := by decide
example : policeStationFireResponsibilities true true true false = false := by decide
```

</details>

> 第五十四条　住房和城乡建设部门在开展施工现场消防安全检查过程中，发现施工单位在尚未竣工的建筑物内设置员工宿舍或者允许员工留宿等违法违规行为的，依据《中华人民共和国消防法》《建设工程安全生产管理条例》处理。

[第 54 条 · 未竣工建筑违规安排住宿的处理机关 · 查看 Lean 形式化](天津市消防条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未竣工建筑违规安排住宿的处理机关。住建部门在施工现场消防检查中发现施工单位安排宿舍或允许留宿时依法处理 -/
def constructionAccommodationEnforcement (constructionAuthority siteInspection buildingIncomplete employeeDormitory employeesAllowedOvernight : Bool) : Bool :=
  constructionAuthority && siteInspection && buildingIncomplete && (employeeDormitory || employeesAllowedOvernight)

theorem constructionAccommodationEnforcementBoundary :
    constructionAccommodationEnforcement true true true true true = true ∧ constructionAccommodationEnforcement true true false true true = false := by decide

example : constructionAccommodationEnforcement true true true true true = true := by decide
example : constructionAccommodationEnforcement true true false true true = false := by decide
```

</details>

> 第五十八条　违反本条例规定，在共用走道、楼梯间、安全出口等公共区域停放电动车、在禁止停放区域充电，或者给电动车充电不符合用电安全要求的，由消防救援机构或者乡镇人民政府、街道办事处责令改正，拒不改正的，处警告或者一千元以下罚款。

[第 58 条 · 责令改正与拒不改正时处罚 · 查看 Lean 形式化](天津市消防条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正与拒不改正时处罚。电动车停放或充电违反条示规定由法定主体责令改正，拒不改正可处警告或者不超过一千元罚款 -/
def refusalFineAllowed (listedParkingOrChargingViolation refusedCorrection : Bool) (yuan : Nat) : Bool :=
  listedParkingOrChargingViolation && refusedCorrection && decide (0 < yuan ∧ yuan ≤ 1000)

theorem refusalFineAtLimit :
    refusalFineAllowed true true 1000 = true ∧ refusalFineAllowed true true 1001 = false := by decide

example : refusalFineAllowed true true 1 = true := by decide
example : refusalFineAllowed true false 1000 = false := by decide
```

</details>

### [天津市渔业管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第九条　从事养殖生产应当科学确定养殖密度，合理投饵、施肥、使用药物，不得使用含有毒有害物质的渔用饵料、饲料、饲料添加剂，不得利用污水进行养殖生产，不得污染水域环境。

[第 9 条 · 养殖生产的环保义务 · 查看 Lean 形式化](天津市渔业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖生产的环保义务。养殖生产不得使用有毒有害渔用饵料等、利用污水养殖或污染水域 -/
def aquaculturePollutionProhibition (aquacultureProduction toxicFishFeedMaterials sewageForProduction pollutesWaters : Bool) : Bool :=
  aquacultureProduction && (toxicFishFeedMaterials || sewageForProduction || pollutesWaters)

theorem aquaculturePollutionProhibitionBoundary :
    aquaculturePollutionProhibition true true true true = true ∧ aquaculturePollutionProhibition false true true true = false := by decide

example : aquaculturePollutionProhibition true true true true = true := by decide
example : aquaculturePollutionProhibition false true true true = false := by decide
```

</details>

> 第四十一条　非法出售水产苗种和出售、投放未经检验、检疫的水产苗种的，责令立即停止出售和投放，并按有关规定给予处罚。

[第 41 条 · 水产苗种违法出售投放处理 · 查看 Lean 形式化](天津市渔业管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产苗种违法出售投放处理。非法出售或出售投放未经检验检疫苗种，责令立即停止并按规定处罚 -/
def unlawfulAquaticSeedOrders (illegalSeedSale uninspectedOrUnquarantinedSeed sale release : Bool) : Bool :=
  illegalSeedSale || (uninspectedOrUnquarantinedSeed && (sale || release))

theorem unlawfulAquaticSeedOrdersBoundary :
    unlawfulAquaticSeedOrders true true true true = true ∧ unlawfulAquaticSeedOrders false false true true = false := by decide

example : unlawfulAquaticSeedOrders true true true true = true := by decide
example : unlawfulAquaticSeedOrders false false true true = false := by decide
```

</details>

> 第四十二条　未取得动物检疫合格证，非法运输、销售水生动物及其产品的，责令停止经营，没收违法所得；对未售出的水生动物及其产品依法进行补检和处理。

[第 42 条 · 无证非法运输销售的行政处置 · 查看 Lean 形式化](天津市渔业管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无证非法运输销售的行政处置。未获动物检疫合格证而非法运输销售水生动物或产品的，责令停止及没收违法所得 -/
def uncertifiedAquaticTradePenalty (aquaticAnimalOrProduct animalQuarantineCertificate illegalTransportOrSale : Bool) : Bool :=
  aquaticAnimalOrProduct && !animalQuarantineCertificate && illegalTransportOrSale

theorem uncertifiedAquaticTradePenaltyBoundary :
    uncertifiedAquaticTradePenalty true false true = true ∧ uncertifiedAquaticTradePenalty true true true = false := by decide

example : uncertifiedAquaticTradePenalty true false true = true := by decide
example : uncertifiedAquaticTradePenalty true true true = false := by decide
```

</details>

> 第五十一条　本条例所称渔业船舶，是指从事渔业生产的船舶和为渔业生产提供服务的渔业辅助船舶及休闲渔业船舶，但从事国际航运的渔业辅助船舶除外。

[第 51 条 · 渔业船舶法定范围和例外 · 查看 Lean 形式化](天津市渔业管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔业船舶法定范围和例外。从事生产、生产辅助及休闲渔业船舶纳入定义，国际航运的渔业辅助船例外 -/
def fisheryVesselScope (fishingProduction leisureFishery supportVessel internationalShipping : Bool) : Bool :=
  fishingProduction || leisureFishery || (supportVessel && !internationalShipping)

theorem fisheryVesselScopeBoundary :
    fisheryVesselScope true true true true = true ∧ fisheryVesselScope false false true true = false := by decide

example : fisheryVesselScope true true true true = true := by decide
example : fisheryVesselScope false false true true = false := by decide
```

</details>

### [天津市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880)

索引公布日 2023-11-29，施行日 2024-01-01。

> 第四十四条　湿地的保护、修复和管理情况，依法纳入领导干部自然资源资产离任审计。

[第 44 条 · 离任自然资源审计纳入湿地事项 · 查看 Lean 形式化](天津市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离任自然资源审计纳入湿地事项。保护修复和管理情况依法纳入领导干部离任审计 -/
def wetlandOfficerExitAudit (officialNaturalResourceExitAudit wetlandProtection wetlandRestoration wetlandManagement : Bool) : Bool :=
  officialNaturalResourceExitAudit && (wetlandProtection || wetlandRestoration || wetlandManagement)

theorem wetlandOfficerExitAuditBoundary :
    wetlandOfficerExitAudit true true true true = true ∧ wetlandOfficerExitAudit false true true true = false := by decide

example : wetlandOfficerExitAudit true true true true = true := by decide
example : wetlandOfficerExitAudit false true true true = false := by decide
```

</details>

### [天津市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第十八条　医院、宾馆、饭店、单位食堂、集体宿舍、商场、娱乐场所、机场、港口、车站、公园等人员集中的场所，食品生产经营单位、建筑工地、农贸市场、粮库、养殖场、废品收购站、垃圾转运站、垃圾处理场、公厕等容易孳生或者栖息病媒生物的场所，应当建立健全病媒生物预防控制制度，设置病媒生物防治设施，进行经常性病媒生物杀灭工作。

[第 18 条 · 重点场所的病媒生物管理义务 · 查看 Lean 形式化](天津市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点场所的病媒生物管理义务。人员集中或易孳生栖息的条列场所应当建立防治制度并落实法定措施 -/
def venueVectorAdministration (listedCrowdedVenue listedVectorProneVenue preventionManagementSystem statutoryMeasuresImplemented : Bool) : Bool :=
  (listedCrowdedVenue || listedVectorProneVenue) && preventionManagementSystem && statutoryMeasuresImplemented

theorem venueVectorAdministrationBoundary :
    venueVectorAdministration true true true true = true ∧ venueVectorAdministration true true true false = false := by decide

example : venueVectorAdministration true true true true = true := by decide
example : venueVectorAdministration true true true false = false := by decide
```

</details>

### [天津市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第二十二条　管理规约应当对有关物业的使用、维护、管理，业主的共同利益，业主享有的权利和履行的义务，违反管理规约应当承担的责任等事项，依法作出约定。
> 管理规约对全体业主具有约束力。

[第 22 条 · 物业管理规约的内容与约束力 · 查看 Lean 形式化](天津市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理规约的内容与约束力。对使用维护管理及业主共同利益权利义务与责任依法约定，对全体业主约束 -/
def managementCovenantBindingForce (managementCovenant propertyOwner lawfulCovenant : Bool) : Bool :=
  managementCovenant && propertyOwner && lawfulCovenant

theorem managementCovenantBindingForceBoundary :
    managementCovenantBindingForce true true true = true ∧ managementCovenantBindingForce true true false = false := by decide

example : managementCovenantBindingForce true true true = true := by decide
example : managementCovenantBindingForce true true false = false := by decide
```

</details>

> 第六十三条　物业管理服务费应当按照业主拥有物业的建筑面积计算，按月交纳，业主或者物业使用人与物业服务企业另有约定的，从其约定。

[第 63 条 · 物业服务费按面积月缴和约定例外 · 查看 Lean 形式化](天津市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务费按面积月缴和约定例外。默认按业主建筑面积计、按月交，双方另有约定按约定 -/
def propertyFeeDefaultRule (otherAgreement followsAgreement measuredByOwnerFloorArea paidMonthly : Bool) : Bool :=
  (otherAgreement && followsAgreement) || (!otherAgreement && measuredByOwnerFloorArea && paidMonthly)

theorem propertyFeeDefaultRuleBoundary :
    propertyFeeDefaultRule true true true true = true ∧ propertyFeeDefaultRule true false true true = false := by decide

example : propertyFeeDefaultRule true true true true = true := by decide
example : propertyFeeDefaultRule true false true true = false := by decide
```

</details>

### [天津市特种设备安全条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9)

索引公布日 2018-09-29，施行日 2018-11-01。

> 第二十二条　禁止销售、出租、出借、进口未经许可生产、国家或者本市明令淘汰、已经报废、未经检验或者检验不合格、相关技术资料和文件不齐全以及未按照安全技术规范的要求进行维护保养的特种设备。

[第 22 条 · 不合规特种设备的交易禁令 · 查看 Lean 形式化](天津市特种设备安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不合规特种设备的交易禁令。无许可生产、明令淘汰报废、不合格或缺少资料维保的特种设备禁售租借进口 -/
def ineligibleSpecialEquipmentTransactionsProhibited (specialEquipment sale rent lend importing unlicensedManufacture supersededOrScrapped noValidInspection incompleteRecords maintenanceNoncompliance : Bool) : Bool :=
  specialEquipment && (sale || rent || lend || importing) && (unlicensedManufacture || supersededOrScrapped || noValidInspection || incompleteRecords || maintenanceNoncompliance)

theorem ineligibleSpecialEquipmentTransactionsProhibitedBoundary :
    ineligibleSpecialEquipmentTransactionsProhibited true true true true true true true true true true = true ∧ ineligibleSpecialEquipmentTransactionsProhibited false true true true true true true true true true = false := by decide

example : ineligibleSpecialEquipmentTransactionsProhibited true true true true true true true true true true = true := by decide
example : ineligibleSpecialEquipmentTransactionsProhibited false true true true true true true true true true = false := by decide
```

</details>

### [天津市献血条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808)

索引公布日 1999-01-04。

> 第一条　为保证本市医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进社会主义物质文明和精神文明建设，根据《中华人民共和国献血法》（以下简称《献血法》）和有关法律、法规的规定，结合本市实际情况，制定本条例。

[第 1 条 · 条例的制定依据与地方实际 · 查看 Lean 形式化](天津市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例的制定依据与地方实际。以献血法及有关法律法规和本市实际为制定依据，立法目的包括保障临床用血需要与安全 -/
def hasStatedLegislativeBasis (legalBasis : Bool) (localCircumstances : Bool) : Bool :=
  legalBasis && localCircumstances

theorem hasStatedLegislativeBasisRule (legalBasis : Bool) (localCircumstances : Bool) :
    hasStatedLegislativeBasis legalBasis localCircumstances = (legalBasis && localCircumstances) := rfl

example : hasStatedLegislativeBasis true true = true := by decide
example : hasStatedLegislativeBasis true false = false := by decide
```

</details>

> 第二十八条　临床应急用血而血站无法及时提供急救所需血液时，医疗机构可以临时采集血液，但必须依法确保采血、用血安全。

[第 28 条 · 临床应急但血站供给不足时的法定权限 · 查看 Lean 形式化](天津市献血条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床应急但血站供给不足时的法定权限。仅当临床应急且血站不能及时供应急所需血液时，医疗机构可依本条采取依法授权措施 -/
def emergencyBloodServicePermission (medicalInstitution clinicalEmergencyNeed bloodBankUnableToSupplyInTime legallyCompliantResponse : Bool) : Bool :=
  medicalInstitution && clinicalEmergencyNeed && bloodBankUnableToSupplyInTime && legallyCompliantResponse

theorem emergencyBloodServicePermissionBoundary :
    emergencyBloodServicePermission true true true true = true ∧ emergencyBloodServicePermission true true true false = false := by decide

example : emergencyBloodServicePermission true true true true = true := by decide
example : emergencyBloodServicePermission true true true false = false := by decide
```

</details>

> 第三十四条　血站、医疗机构违反《献血法》和本条例有关规定，依照《献血法》第十九条、第二十条、第二十一条、第二十二条的规定，追究法律责任，并可以收缴依照本条例发给的许可证。

[第 34 条 · 违法机构责任与许可证 · 查看 Lean 形式化](天津市献血条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法机构责任与许可证。血站、医疗机构违反有关规定时依法追责，可收缴本条例颁发的许可证 -/
def mayCollectBloodServiceLicense (bloodStation : Bool) (medicalInstitution : Bool) (violation : Bool) (licenseUnderRegulation : Bool) : Bool :=
  (bloodStation || medicalInstitution) && violation && licenseUnderRegulation

theorem mayCollectBloodServiceLicenseRule (bloodStation : Bool) (medicalInstitution : Bool) (violation : Bool) (licenseUnderRegulation : Bool) :
    mayCollectBloodServiceLicense bloodStation medicalInstitution violation licenseUnderRegulation = ((bloodStation || medicalInstitution) && violation && licenseUnderRegulation) := rfl

example : mayCollectBloodServiceLicense true false true true = true := by decide
example : mayCollectBloodServiceLicense false true true false = false := by decide
```

</details>

> 第三十五条　卫生行政部门和献血管理机构的工作人员在献血、采血、供血、用血的监督管理工作中玩忽职守，造成严重后果，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。

[第 35 条 · 监督管理人员失职责任 · 查看 Lean 形式化](天津市献血条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理人员失职责任。监督人员玩忽职守造成严重后果时，依是否构成犯罪分流至刑事责任或行政处分 -/
def hasBloodOversightLiability (eligibleOfficial : Bool) (neglect : Bool) (severeConsequences : Bool) : Bool :=
  eligibleOfficial && neglect && severeConsequences

theorem hasBloodOversightLiabilityRule (eligibleOfficial : Bool) (neglect : Bool) (severeConsequences : Bool) :
    hasBloodOversightLiability eligibleOfficial neglect severeConsequences = (eligibleOfficial && neglect && severeConsequences) := rfl

example : hasBloodOversightLiability true true true = true := by decide
example : hasBloodOversightLiability true true false = false := by decide

def bloodOversightSanction (liable constitutesCrime : Bool) : Option Bool :=
  if liable then some constitutesCrime else none

theorem bloodOversightCriminalPath (constitutesCrime : Bool) :
    bloodOversightSanction true constitutesCrime = some constitutesCrime := rfl

example : bloodOversightSanction true true = some true := by decide
example : bloodOversightSanction true false = some false := by decide
example : bloodOversightSanction false false = none := by decide
```

</details>

> 第三十八条　本条例所称血站是指血液中心、中心血站、基层血站和中心血库。

[第 38 条 · 血站定义 · 查看 Lean 形式化](天津市献血条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站定义。包括血液中心、中心血站、基层血站和中心血库 -/
def isBloodStation (bloodCenter : Bool) (centralStation : Bool) (communityStation : Bool) (centralBank : Bool) : Bool :=
  bloodCenter || centralStation || communityStation || centralBank

theorem isBloodStationRule (bloodCenter : Bool) (centralStation : Bool) (communityStation : Bool) (centralBank : Bool) :
    isBloodStation bloodCenter centralStation communityStation centralBank = (bloodCenter || centralStation || communityStation || centralBank) := rfl

example : isBloodStation false false false true = true := by decide
example : isBloodStation false false false false = false := by decide
```

</details>

### [天津市生态文明教育促进条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十一条　企业事业单位和其他生产经营者应当将生态文明教育纳入年度工作计划或者工作安排，结合自身特点，安排对从业人员的生态文明相关法律法规、政策标准等教育。
> 实行排污许可重点管理的企业事业单位和其他生产经营者的负责人、管理人员、环境保护设施操作人员，每年接受生态环境教育培训的时间不得少于八学时。
> 违反生态文明相关法律法规受到行政处罚的单位，其负责人及相关责任人员应当接受执法部门相应的法律法规等教育。

[第 11 条 · 第十一条第二款年度生态环境教育培训最低学时 · 查看 Lean 形式化](天津市生态文明教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第二款年度生态环境教育培训最低学时。实行排污许可重点管理的单位和其他生产经营者，其负责人、管理人员和环境保护设施操作人员每年需至少接受八学时培训。模型只检查本款的最低学时要求。 -/
inductive TrainingRole where
  | personInCharge
  | manager
  | environmentalFacilityOperator
  | other

def coveredTrainingRole : TrainingRole → Bool
  | .personInCharge | .manager | .environmentalFacilityOperator => true
  | .other => false

def satisfiesAnnualMinimum
    (subjectToKeyPermitManagement : Bool) (role : TrainingRole) (hours : Nat) : Bool :=
  !(subjectToKeyPermitManagement && coveredTrainingRole role) || decide (8 ≤ hours)

theorem coveredOperatorMeetsMinimumIff (hours : Nat) :
    satisfiesAnnualMinimum true .environmentalFacilityOperator hours = true ↔
      8 ≤ hours := by
  simp [satisfiesAnnualMinimum, coveredTrainingRole]

example : satisfiesAnnualMinimum true .manager 8 = true := by decide
example : satisfiesAnnualMinimum true .personInCharge 7 = false := by decide
example : satisfiesAnnualMinimum false .manager 0 = true := by decide
example : satisfiesAnnualMinimum true .other 0 = true := by decide
```

</details>

### [天津市生态环境保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665)

索引公布日 2019-01-18，施行日 2019-03-01。

> 第六十九条　本市建立、健全与北京市、河北省及周边地区的跨区域、跨流域横向生态保护补偿机制，共同推进区域协调发展。

[第 69 条 · 跨区域跨流域的横向生态补偿 · 查看 Lean 形式化](天津市生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域跨流域的横向生态补偿。天津同京冀及周边建立健全横向生态保护补偿机制 -/
def regionalEcologicalCompensation (coveredRegionalPartner crossRegionalOrBasinArrangement horizontalEcologicalCompensation : Bool) : Bool :=
  coveredRegionalPartner && crossRegionalOrBasinArrangement && horizontalEcologicalCompensation

theorem regionalEcologicalCompensationBoundary :
    regionalEcologicalCompensation true true true = true ∧ regionalEcologicalCompensation true true false = false := by decide

example : regionalEcologicalCompensation true true true = true := by decide
example : regionalEcologicalCompensation true true false = false := by decide
```

</details>

### [天津市畜牧条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第三条　本市鼓励和扶持生态型、集约型、效益型畜牧业的发展，推广畜禽规模化、标准化养殖，提高畜牧业综合生产能力，增加农民收入。

[第 3 条 · 市级畜牧业发展扶持方向 · 查看 Lean 形式化](天津市畜牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级畜牧业发展扶持方向。鼓励扶持生态型集约型效益型发展并提高综合生产能力和农民收入 -/
def alignedLivestockSupport (ecological intensive efficient supportsProductionCapacity supportsFarmIncome : Bool) : Bool :=
  ecological && intensive && efficient && supportsProductionCapacity && supportsFarmIncome

theorem alignedLivestockSupportBoundary :
    alignedLivestockSupport true true true true true = true ∧ alignedLivestockSupport true true true true false = false := by decide

example : alignedLivestockSupport true true true true true = true := by decide
example : alignedLivestockSupport true true true true false = false := by decide
```

</details>

> 第十八条　为预防、控制畜禽疫病，养殖场、养殖小区内的水禽与旱禽、家禽与家畜不得混养。
> 农户利用房前屋后空地零星饲养畜禽，应当符合防疫要求。

[第 18 条 · 农户零星饲养的防疫合规义务 · 查看 Lean 形式化](天津市畜牧条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农户零星饲养的防疫合规义务。 农户在房前屋后零星饲养畜禽应符合防疫要求 -/
def livestockHouseholdPreventionDuty (farmHousehold scatteredHomeRaising meetsEpidemicPreventionRules : Bool) : Bool :=
  farmHousehold && scatteredHomeRaising && meetsEpidemicPreventionRules

theorem livestockHouseholdPreventionDutyBoundary :
    livestockHouseholdPreventionDuty true true true = true ∧ livestockHouseholdPreventionDuty true true false = false := by decide

example : livestockHouseholdPreventionDuty true true true = true := by decide
example : livestockHouseholdPreventionDuty true true false = false := by decide
```

</details>

### [天津市矛盾纠纷多元化解条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6)

索引公布日 2026-05-22，施行日 2026-05-22。

> 第四十条　行政复议机关应当依法健全优化行政复议受理、审查、决定工作机制，加强行政复议规范化、信息化、专业化建设。
> 行政复议机关可以按照自愿、合法的原则对依法可以调解的案件进行调解。经调解达成协议的，行政复议机关应当制作行政复议调解书；调解未达成协议或者调解书生效前一方反悔的，行政复议机关应当及时作出行政复议决定。

[第 40 条 · 行政复议调解后的文书和决定 · 查看 Lean 形式化](天津市矛盾纠纷多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政复议调解后的文书和决定。达成协议应制作调解书，未达成协议或生效前一方反悔应及时作出复议决定 -/
def reviewMediationDuties (agreement withdrawalBeforeEffect : Bool) : Bool × Bool :=
  (agreement, !agreement || withdrawalBeforeEffect)

theorem withdrawalRequiresDecision (agreement : Bool) :
    (reviewMediationDuties agreement true).2 = true := by
  cases agreement <;> decide

example : reviewMediationDuties true false = (true, false) := by decide
example : reviewMediationDuties false false = (false, true) := by decide
example : reviewMediationDuties true true = (true, true) := by decide
```

</details>

### [天津市石油天然气管道保护条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5)

索引公布日 2021-09-27，施行日 2021-11-01。

> 第二十三条　在穿越河流的管道线路中心线两侧各五百米地域范围内，禁止抛锚、拖锚、挖砂、挖泥、采石、水下爆破。但在保障管道安全的条件下，为防洪和航道通畅而进行的养护疏浚作业除外。

[第 23 条 · 河道穿越管线保护的作业限制与例外 · 查看 Lean 形式化](天津市石油天然气管道保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道穿越管线保护的作业限制与例外。法定保护范围内禁止列明作业，保障管道安全而为防洪航道畅通开展养护疏浚除外 -/
def riverCrossingPipelineProtectionDuty (protectedRiverCrossingArea listedActivity pipelineSafetyEnsured maintenanceDredging floodControlAndNavigation : Bool) : Bool :=
  protectedRiverCrossingArea && listedActivity && !(pipelineSafetyEnsured && maintenanceDredging && floodControlAndNavigation)

theorem riverCrossingPipelineProtectionDutyBoundary :
    riverCrossingPipelineProtectionDuty true true true true false = true ∧ riverCrossingPipelineProtectionDuty true true true true true = false := by decide

example : riverCrossingPipelineProtectionDuty true true true true false = true := by decide
example : riverCrossingPipelineProtectionDuty true true true true true = false := by decide
```

</details>

> 第二十四条　在管道专用隧道中心线两侧各一千米地域范围内，除本条第二款规定的情形外，禁止采石、采矿、爆破。
> 在前款规定的地域范围内，因修建铁路、公路、水利工程等公共工程，确需实施采石、爆破作业的，应当经管道所在地的区发展改革部门批准，并采取必要的安全防护措施，方可实施。

[第 24 条 · 管道专用隧道保护区的公共工程审批 · 查看 Lean 形式化](天津市石油天然气管道保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管道专用隧道保护区的公共工程审批。保护范围内公共工程确需开展条列作业须经所在地的区发展改革部门批准并采取必要安全措施 -/
def pipelineTunnelPublicWorksApproval (tunnelProtectionArea qualifyingPublicProject listedWorkNeeded approvedByLocalDistrictDevelopmentDepartment statutorySafetyMeasures : Bool) : Bool :=
  tunnelProtectionArea && qualifyingPublicProject && listedWorkNeeded && approvedByLocalDistrictDevelopmentDepartment && statutorySafetyMeasures

theorem pipelineTunnelPublicWorksApprovalBoundary :
    pipelineTunnelPublicWorksApproval true true true true true = true ∧ pipelineTunnelPublicWorksApproval true true true true false = false := by decide

example : pipelineTunnelPublicWorksApproval true true true true true = true := by decide
example : pipelineTunnelPublicWorksApproval true true true true false = false := by decide
```

</details>

### [天津市碳达峰碳中和促进条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十条　本市加强与北京市、河北省及其他地区碳达峰、碳中和工作沟通协作，推动资源能源合作，促进绿色低碳科研合作和技术成果转化，协同推进绿色转型、节能降碳、增加碳汇等工作。

[第 10 条 · 碳达峰碳中和区域协作 · 查看 Lean 形式化](天津市碳达峰碳中和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 碳达峰碳中和区域协作。天津与京冀及其他地区推动资源能源和绿色低碳科研合作及绿色转型 -/
def regionalCarbonPolicyCoordination (tianjin regionalPartner carbonPolicyCooperation resourceEnergyCooperation lowCarbonResearch greenTransition : Bool) : Bool :=
  tianjin && regionalPartner && carbonPolicyCooperation && (resourceEnergyCooperation || lowCarbonResearch || greenTransition)

theorem regionalCarbonPolicyCoordinationBoundary :
    regionalCarbonPolicyCoordination true true true true true true = true ∧ regionalCarbonPolicyCoordination true true false true true true = false := by decide

example : regionalCarbonPolicyCoordination true true true true true true = true := by decide
example : regionalCarbonPolicyCoordination true true false true true true = false := by decide
```

</details>

> 第二十九条　本市立足全国先进制造研发基地定位，推进工业绿色升级，聚焦信息技术应用创新、集成电路、车联网、生物医药、新能源、新材料、高端装备、汽车和新能源汽车、绿色石化、航空航天等产业链，推动战略性新兴产业、高技术产业发展，加快构建绿色低碳工业体系，推广产品绿色设计，推进绿色制造，促进资源循环利用。

[第 29 条 · 工业绿色升级行政目标 · 查看 Lean 形式化](天津市碳达峰碳中和促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业绿色升级行政目标。推进绿色设计制造和资源循环利用，促进绿色低碳工业体系建设 -/
def greenIndustrialTransitionProgram (industrialUpgrade greenDesign greenManufacturing resourceRecirculation : Bool) : Bool :=
  industrialUpgrade && greenDesign && greenManufacturing && resourceRecirculation

theorem greenIndustrialTransitionProgramBoundary :
    greenIndustrialTransitionProgram true true true true = true ∧ greenIndustrialTransitionProgram true true true false = false := by decide

example : greenIndustrialTransitionProgram true true true true = true := by decide
example : greenIndustrialTransitionProgram true true true false = false := by decide
```

</details>

> 第三十二条　本市发展绿色低碳循环农业，合理调整种植养殖结构，鼓励开展生态种植、生态养殖，推广农业低碳生产技术，促进规模化、集约化经营。

[第 32 条 · 农业绿色低碳发展 · 查看 Lean 形式化](天津市碳达峰碳中和促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业绿色低碳发展。合理调整农业生产结构并鼓励生态种植和养殖 -/
def greenAgriculturePolicy (lowCarbonCircularAgriculture adjustmentOfPlantingAndLivestockStructure encouragesEcologicalProduction : Bool) : Bool :=
  lowCarbonCircularAgriculture && adjustmentOfPlantingAndLivestockStructure && encouragesEcologicalProduction

theorem greenAgriculturePolicyBoundary :
    greenAgriculturePolicy true true true = true ∧ greenAgriculturePolicy true true false = false := by decide

example : greenAgriculturePolicy true true true = true := by decide
example : greenAgriculturePolicy true true false = false := by decide
```

</details>

### [天津市禁毒条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef)

索引公布日 2017-11-28，施行日 2018-01-01。

> 第一条　为了预防和惩治毒品违法犯罪行为，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》等有关法律、行政法规，结合本市实际情况，制定本条例。

[第 1 条 · 条例的制定依据与地方实际 · 查看 Lean 形式化](天津市禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例的制定依据与地方实际。依据禁毒法、戒毒条例等法律行政法规并结合本市实际 -/
def hasStatedLegislativeBasis (legalBasis : Bool) (localCircumstances : Bool) : Bool :=
  legalBasis && localCircumstances

theorem hasStatedLegislativeBasisRule (legalBasis : Bool) (localCircumstances : Bool) :
    hasStatedLegislativeBasis legalBasis localCircumstances = (legalBasis && localCircumstances) := rfl

example : hasStatedLegislativeBasis true true = true := by decide
example : hasStatedLegislativeBasis true false = false := by decide
```

</details>

> 第二条　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
> 根据医疗、教学、科研的需要，依法可以生产、经营、使用、储存、运输麻醉药品和精神药品。

[第 2 条 · 管制类别和法定用途 · 查看 Lean 形式化](天津市禁毒条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管制类别和法定用途。六种列举毒品及符合成瘾性和国家管制条件的其他麻醉药品或精神药品纳入定义，医疗、教学、科研用途依法许可 -/
def isCoveredDrug (listed : Bool) (narcotic : Bool) (psychotropic : Bool) (nationalControl : Bool) (habitForming : Bool) : Bool :=
  listed || ((narcotic || psychotropic) && nationalControl && habitForming)

theorem isCoveredDrugRule (listed : Bool) (narcotic : Bool) (psychotropic : Bool) (nationalControl : Bool) (habitForming : Bool) :
    isCoveredDrug listed narcotic psychotropic nationalControl habitForming = (listed || ((narcotic || psychotropic) && nationalControl && habitForming)) := rfl

example : isCoveredDrug true false false false false = true := by decide
example : isCoveredDrug false true false true false = false := by decide

def hasAuthorizedDrugPurpose (medical teaching research lawful : Bool) : Bool :=
  (medical || teaching || research) && lawful

theorem authorizedDrugPurposeRule (medical teaching research lawful : Bool) :
    hasAuthorizedDrugPurpose medical teaching research lawful =
      ((medical || teaching || research) && lawful) := rfl

example : hasAuthorizedDrugPurpose false true false true = true := by decide
example : hasAuthorizedDrugPurpose true false false false = false := by decide
```

</details>

> 第三条　本条例适用于本市的禁毒宣传教育、毒品管制、戒毒管理及相关管理工作。

[第 3 条 · 地域和事项范围 · 查看 Lean 形式化](天津市禁毒条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项范围。本市禁毒宣传教育、毒品管制、戒毒管理及相关管理适用条例 -/
def isWithinDrugControlScope (inCity : Bool) (education : Bool) (control : Bool) (rehabilitation : Bool) (relatedManagement : Bool) : Bool :=
  inCity && (education || control || rehabilitation || relatedManagement)

theorem isWithinDrugControlScopeRule (inCity : Bool) (education : Bool) (control : Bool) (rehabilitation : Bool) (relatedManagement : Bool) :
    isWithinDrugControlScope inCity education control rehabilitation relatedManagement = (inCity && (education || control || rehabilitation || relatedManagement)) := rfl

example : isWithinDrugControlScope true false false true false = true := by decide
example : isWithinDrugControlScope false true false false false = false := by decide
```

</details>

> 第九条　居民委员会、村民委员会应当协助人民政府以及公安机关等部门开展禁毒宣传、毒品预防、社区戒毒、社区康复等工作。

[第 9 条 · 基层自治组织协助义务 · 查看 Lean 形式化](天津市禁毒条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层自治组织协助义务。居委会与村委会协助政府和有关部门开展四类工作 -/
def mustAssistCommunityDrugWork (residentsCommittee : Bool) (villagersCommittee : Bool) (publicity : Bool) (prevention : Bool) (communityTreatment : Bool) (communityRecovery : Bool) : Bool :=
  (residentsCommittee || villagersCommittee) && (publicity || prevention || communityTreatment || communityRecovery)

theorem mustAssistCommunityDrugWorkRule (residentsCommittee : Bool) (villagersCommittee : Bool) (publicity : Bool) (prevention : Bool) (communityTreatment : Bool) (communityRecovery : Bool) :
    mustAssistCommunityDrugWork residentsCommittee villagersCommittee publicity prevention communityTreatment communityRecovery = ((residentsCommittee || villagersCommittee) && (publicity || prevention || communityTreatment || communityRecovery)) := rfl

example : mustAssistCommunityDrugWork false true false false false true = true := by decide
example : mustAssistCommunityDrugWork false false true false false false = false := by decide
```

</details>

> 第十一条　各级人民政府通过委托或者购买服务等方式，引导、培育、扶持社会组织和社会工作者开展禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。

[第 11 条 · 政府扶持专业服务 · 查看 Lean 形式化](天津市禁毒条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府扶持专业服务。各级政府通过委托、购买服务等方式扶持社会组织和社会工作者开展禁毒专业服务 -/
def qualifiesForDrugServiceSupport (socialOrganization : Bool) (socialWorker : Bool) (education : Bool) (recoveryGuidance : Bool) (psychologicalSupport : Bool) : Bool :=
  (socialOrganization || socialWorker) && (education || recoveryGuidance || psychologicalSupport)

theorem qualifiesForDrugServiceSupportRule (socialOrganization : Bool) (socialWorker : Bool) (education : Bool) (recoveryGuidance : Bool) (psychologicalSupport : Bool) :
    qualifiesForDrugServiceSupport socialOrganization socialWorker education recoveryGuidance psychologicalSupport = ((socialOrganization || socialWorker) && (education || recoveryGuidance || psychologicalSupport)) := rfl

example : qualifiesForDrugServiceSupport false true true false false = true := by decide
example : qualifiesForDrugServiceSupport false true false false false = false := by decide
```

</details>

> 第二十一条　公安机关负责毒品查缉，毒品原植物禁种，吸贩毒重点问题整治，毒品案件侦查，吸毒人员查处和动态管控，涉毒重点场所整治等工作。

[第 21 条 · 公安禁毒工作职责 · 查看 Lean 形式化](天津市禁毒条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安禁毒工作职责。公安负责毒品查缉、禁止种植、依法办理案和治理所列相关事项 -/
def policeDrugControlAdministration (publicSecurityAuthority drugControlEnforcement illegalCultivationControl criminalCaseInvestigation designatedVenueGovernance : Bool) : Bool :=
  publicSecurityAuthority && (drugControlEnforcement || illegalCultivationControl || criminalCaseInvestigation || designatedVenueGovernance)

theorem policeDrugControlAdministrationBoundary :
    policeDrugControlAdministration true true true true true = true ∧ policeDrugControlAdministration false true true true true = false := by decide

example : policeDrugControlAdministration true true true true true = true := by decide
example : policeDrugControlAdministration false true true true true = false := by decide
```

</details>

> 第二十二条　公安、市场和质量监督管理、安全生产、商务、卫生计生、交通、海关等部门应当在各自的职责范围内，按照国家有关规定，加强对麻醉药品、精神药品和易制毒化学品的管理，建立健全协作机制和信息通报制度。

[第 22 条 · 部门协作和信息通报 · 查看 Lean 形式化](天津市禁毒条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门协作和信息通报。相关部门在职责范围内依法加强对三类物品管理并建立协作和信息通报制度 -/
def mustCoordinateControlledGoods (listedDepartment : Bool) (withinAuthority : Bool) (narcotic : Bool) (psychotropic : Bool) (precursor : Bool) : Bool :=
  listedDepartment && withinAuthority && (narcotic || psychotropic || precursor)

theorem mustCoordinateControlledGoodsRule (listedDepartment : Bool) (withinAuthority : Bool) (narcotic : Bool) (psychotropic : Bool) (precursor : Bool) :
    mustCoordinateControlledGoods listedDepartment withinAuthority narcotic psychotropic precursor = (listedDepartment && withinAuthority && (narcotic || psychotropic || precursor)) := rfl

example : mustCoordinateControlledGoods true true false false true = true := by decide
example : mustCoordinateControlledGoods true false true false false = false := by decide
```

</details>

> 第三十条　三年内有吸食、注射毒品行为或者解除强制隔离戒毒措施未满三年的人员，不得申请机动车驾驶证。

[第 30 条 · 机动车驾驶证申请限制 · 查看 Lean 形式化](天津市禁毒条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车驾驶证申请限制。三年内吸食注射毒品或者解除强制隔离戒毒未满三年不得申请 -/
def barredFromLicenseApplication (usedWithinThreeYears : Bool) (completedYearsSinceRelease : Option Nat) : Bool :=
  usedWithinThreeYears || (completedYearsSinceRelease.any (fun years => years < 3))

theorem barredFromLicenseApplicationRule (usedWithinThreeYears : Bool) (completedYearsSinceRelease : Option Nat) :
    barredFromLicenseApplication usedWithinThreeYears completedYearsSinceRelease = (usedWithinThreeYears || (completedYearsSinceRelease.any (fun years => years < 3))) := rfl

example : barredFromLicenseApplication false (some 2) = true := by decide
example : barredFromLicenseApplication false (some 3) = false := by decide
example : barredFromLicenseApplication true none = true := by decide
example : barredFromLicenseApplication false none = false := by decide
```

</details>

> 第三十一条　对吸食、注射毒品后驾驶机动车、船舶、轨道交通等交通运输工具行为的人员，以及正在执行社区戒毒、强制隔离戒毒、社区康复措施的人员，有关部门应当依法注销其相关驾驶证照。

[第 31 条 · 驾驶证照注销 · 查看 Lean 形式化](天津市禁毒条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶证照注销。毒后驾驶指定运输工具，或正执行任一所列措施时依法注销相关证照 -/
def mustCancelDrivingCredential (droveListedVehicleAfterUse : Bool) (communityTreatment : Bool) (compulsoryIsolation : Bool) (communityRecovery : Bool) : Bool :=
  droveListedVehicleAfterUse || communityTreatment || compulsoryIsolation || communityRecovery

theorem mustCancelDrivingCredentialRule (droveListedVehicleAfterUse : Bool) (communityTreatment : Bool) (compulsoryIsolation : Bool) (communityRecovery : Bool) :
    mustCancelDrivingCredential droveListedVehicleAfterUse communityTreatment compulsoryIsolation communityRecovery = (droveListedVehicleAfterUse || communityTreatment || compulsoryIsolation || communityRecovery) := rfl

example : mustCancelDrivingCredential false false false true = true := by decide
example : mustCancelDrivingCredential false false false false = false := by decide
```

</details>

> 第四十三条　对依法查获的毒品，吸食、注射毒品的用具，毒品违法犯罪的非法所得及其收益，以及直接用于实施毒品违法犯罪行为的本人所有的工具、设备、资金，公安机关应当收缴，依照国家规定统一管理或者销毁。

[第 43 条 · 收缴范围和管理 · 查看 Lean 形式化](天津市禁毒条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收缴范围和管理。公安机关依法收缴毒品、吸注用具、违法所得收益及本人所有直接用于违法犯罪的工具设备资金，统一管理或销毁 -/
def mustConfiscateDrugRelatedProperty (lawfullySeized : Bool) (controlledDrug : Bool) (consumptionImplement : Bool) (illegalProceeds : Bool) (toolEquipmentOrFunds : Bool) (personallyOwned : Bool) (usedDirectly : Bool) : Bool :=
  lawfullySeized && (controlledDrug || consumptionImplement || illegalProceeds || (toolEquipmentOrFunds && personallyOwned && usedDirectly))

theorem mustConfiscateDrugRelatedPropertyRule (lawfullySeized : Bool) (controlledDrug : Bool) (consumptionImplement : Bool) (illegalProceeds : Bool) (toolEquipmentOrFunds : Bool) (personallyOwned : Bool) (usedDirectly : Bool) :
    mustConfiscateDrugRelatedProperty lawfullySeized controlledDrug consumptionImplement illegalProceeds toolEquipmentOrFunds personallyOwned usedDirectly = (lawfullySeized && (controlledDrug || consumptionImplement || illegalProceeds || (toolEquipmentOrFunds && personallyOwned && usedDirectly))) := rfl

example : mustConfiscateDrugRelatedProperty true false false false true true true = true := by decide
example : mustConfiscateDrugRelatedProperty true false false false true false true = false := by decide
```

</details>

> 第四十四条　违反本条例规定，法律、行政法规有处罚规定的，依照法律、行政法规予以处罚;构成犯罪的，依法追究刑事责任。

[第 44 条 · 法律责任衔接 · 查看 Lean 形式化](天津市禁毒条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律责任衔接。违反本条例时适用法律、行政法规规定的处罚，构成犯罪依法追究刑事责任 -/
def hasStatutoryDrugPenalty (ordinanceViolation : Bool) (superiorLawPenalty : Bool) : Bool :=
  ordinanceViolation && superiorLawPenalty

theorem hasStatutoryDrugPenaltyRule (ordinanceViolation : Bool) (superiorLawPenalty : Bool) :
    hasStatutoryDrugPenalty ordinanceViolation superiorLawPenalty = (ordinanceViolation && superiorLawPenalty) := rfl

example : hasStatutoryDrugPenalty true true = true := by decide
example : hasStatutoryDrugPenalty true false = false := by decide

def hasDrugCriminalLiability (ordinanceViolation constitutesCrime : Bool) : Bool :=
  ordinanceViolation && constitutesCrime

theorem drugCriminalLiabilityRule (ordinanceViolation constitutesCrime : Bool) :
    hasDrugCriminalLiability ordinanceViolation constitutesCrime =
      (ordinanceViolation && constitutesCrime) := rfl

example : hasDrugCriminalLiability true true = true := by decide
example : hasDrugCriminalLiability true false = false := by decide
```

</details>

### [天津市科学技术进步促进条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第三条　本市完善高效、协同、开放的科技创新体系，积极融入国家和京津冀创新战略布局，培育壮大以全国重点实验室、海河实验室、科学技术研究开发机构、高等学校、科技领军企业为骨干的战略科技力量，在关键领域和重点方向上发挥战略支撑引领作用和重大原始创新效能。

[第 3 条 · 科技创新体系建设 · 查看 Lean 形式化](天津市科学技术进步促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技创新体系建设。完善高效协同开放体系并融入国家和京津冀创新布局 -/
def regionalInnovationSystem (efficient coordinated openInnovation integratedNationally regionalStrategy : Bool) : Bool :=
  efficient && coordinated && openInnovation && integratedNationally && regionalStrategy

theorem regionalInnovationSystemBoundary :
    regionalInnovationSystem true true true true true = true ∧ regionalInnovationSystem true true true true false = false := by decide

example : regionalInnovationSystem true true true true true = true := by decide
example : regionalInnovationSystem true true true true false = false := by decide
```

</details>

> 第六条　本市围绕加快构建“津城”“滨城”双城发展格局，发挥滨海新区创新引领、资源集聚和辐射带动作用，优化科技创新空间布局，提升全市自主创新能力。

[第 6 条 · 津城滨城创新布局 · 查看 Lean 形式化](天津市科学技术进步促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 津城滨城创新布局。发挥滨海新区引领和资源集聚带动作用并优化全市科技创新空间布局 -/
def bilingualCityInnovation (reflectsDualCityDevelopment integratesBinhaiInnovation optimizesSpatialLayout : Bool) : Bool :=
  reflectsDualCityDevelopment && integratesBinhaiInnovation && optimizesSpatialLayout

theorem bilingualCityInnovationBoundary :
    bilingualCityInnovation true true true = true ∧ bilingualCityInnovation true true false = false := by decide

example : bilingualCityInnovation true true true = true := by decide
example : bilingualCityInnovation true true false = false := by decide
```

</details>

> 第十八条　本市完善基础研究和应用研究的基础条件建设，推动建设实验室体系等重大科研设施和创新平台，创新管理体制和运营机制，推进开放共享。

[第 18 条 · 基础应用研究平台治理 · 查看 Lean 形式化](天津市科学技术进步促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础应用研究平台治理。完善基础和应用研究条件，创新管理运营并促进开放共享 -/
def researchInfrastructureGovernance (supportsBasicAndAppliedResearch improvesGovernance sharesFacilities : Bool) : Bool :=
  supportsBasicAndAppliedResearch && improvesGovernance && sharesFacilities

theorem researchInfrastructureGovernanceBoundary :
    researchInfrastructureGovernance true true true = true ∧ researchInfrastructureGovernance true true false = false := by decide

example : researchInfrastructureGovernance true true true = true := by decide
example : researchInfrastructureGovernance true true false = false := by decide
```

</details>

> 第四十八条　科研诚信记录作为对科学技术人员聘任专业技术职务或者职称、审批科学技术人员申请科学技术研究开发项目、授予科学技术奖励等的重要依据。

[第 48 条 · 科研诚信记录应用场合 · 查看 Lean 形式化](天津市科学技术进步促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研诚信记录应用场合。将诚信记录作为职务或职称聘任、研发申请审批及科技奖励的重要依据 -/
def researchIntegrityRecordRelevant (researcher professionalAppointment projectApproval scienceAward : Bool) : Bool :=
  researcher && (professionalAppointment || projectApproval || scienceAward)

theorem researchIntegrityRecordRelevantBoundary :
    researchIntegrityRecordRelevant true true true true = true ∧ researchIntegrityRecordRelevant false true true true = false := by decide

example : researchIntegrityRecordRelevant true true true true = true := by decide
example : researchIntegrityRecordRelevant false true true true = false := by decide
```

</details>

> 第五十条　本市深入推进京津冀协同创新共同体建设，积极融入北京国际科技创新中心建设和雄安新区创新发展，共建国家创新基础设施和国家级科技创新基地，打造自主创新的重要源头和原始创新的主要策源地，建设具有全国影响力的区域创新中心。

[第 50 条 · 京津冀创新共同体建设 · 查看 Lean 形式化](天津市科学技术进步促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 京津冀创新共同体建设。促进北京和雄安协同发展并共建国家级基础设施和创新基地 -/
def regionalInnovationCooperation (cooperationWithBeijing cooperationWithXiongan sharedInfrastructure sharedInnovationBases : Bool) : Bool :=
  cooperationWithBeijing && cooperationWithXiongan && sharedInfrastructure && sharedInnovationBases

theorem regionalInnovationCooperationBoundary :
    regionalInnovationCooperation true true true true = true ∧ regionalInnovationCooperation true true true false = false := by decide

example : regionalInnovationCooperation true true true true = true := by decide
example : regionalInnovationCooperation true true true false = false := by decide
```

</details>

> 第六十三条　本市严格落实科学技术保密制度，依法对重要的生物种质资源、遗传资源、数据资源等科学技术资源和关键核心技术出境实行监管。

[第 63 条 · 科技资源与关键技术出境监管 · 查看 Lean 形式化](天津市科学技术进步促进条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技资源与关键技术出境监管。重要科技资源和关键核心技术出境受依法监管 -/
def lawfulOutboundOversight (outbound importantScienceResource criticalTechnology : Bool) : Bool :=
  outbound && (importantScienceResource || criticalTechnology)

theorem lawfulOutboundOversightBoundary :
    lawfulOutboundOversight true true true = true ∧ lawfulOutboundOversight false true true = false := by decide

example : lawfulOutboundOversight true true true = true := by decide
example : lawfulOutboundOversight false true true = false := by decide
```

</details>

### [天津市突发事件应对条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3)

索引公布日 2026-09-23，施行日 2026-11-01。

> 第七条　本市加强与北京市、河北省突发事件应对区域合作与交流，强化信息互通、资源共享和重大突发事件联防联控，在应急预案联编联演、应急指挥会商研判、应急处置和应急救援机制建设等方面加强协同联动，提升区域突发事件协同应对能力。

[第 7 条 · 京津冀突发事件协作职责 · 查看 Lean 形式化](天津市突发事件应对条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 京津冀突发事件协作职责。天津同北京河北共享信息资源、开展联防联控及预案协调 -/
def regionalEmergencyCoordination (beijingOrHebeiPartner sharedInformationAndResources jointPreparedness : Bool) : Bool :=
  beijingOrHebeiPartner && sharedInformationAndResources && jointPreparedness

theorem regionalEmergencyCoordinationBoundary :
    regionalEmergencyCoordination true true true = true ∧ regionalEmergencyCoordination true true false = false := by decide

example : regionalEmergencyCoordination true true true = true := by decide
example : regionalEmergencyCoordination true true false = false := by decide
```

</details>

> 第六十二条　市和区人民政府及其有关部门为应对突发事件的紧急需要，可以依法征用单位或者个人的房屋、设备、设施、场地、交通工具和其他财产。
> 被征用的财产在使用完毕或者突发事件应急处置工作结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当按照有关规定给予公平、合理的补偿。

[第 62 条 · 被征用财产的返还和补偿 · 查看 Lean 形式化](天津市突发事件应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被征用财产的返还和补偿。财产一经征用即产生补偿要求，使用完毕或应急处置结束时还应及时返还。 -/
def requisitionObligations
    (requisitioned useEnded responseEnded : Bool) : Bool × Bool :=
  (requisitioned && (useEnded || responseEnded), requisitioned)

theorem responseEndRequiresReturnAndCompensation (useEnded : Bool) :
    requisitionObligations true useEnded true = (true, true) := by
  simp [requisitionObligations]

example : requisitionObligations true true false = (true, true) := by decide
example : requisitionObligations true false false = (false, true) := by decide
example : requisitionObligations false false true = (false, false) := by decide
```

</details>

> 第六十四条　突发事件的威胁和危害得到控制或者消除的，履行统一领导职责或者组织处置突发事件的人民政府应当宣布解除应急响应，停止执行应急处置措施，有序撤离现场应急救援人员，同时视情况采取或者继续实施疫病防治、疫情或者灾害监控、污染治理、宣传疏导以及心理援助等必要措施，防止发生自然灾害、事故灾难、公共卫生事件的次生衍生事件或者重新引发社会安全事件，组织受影响地区尽快恢复社会秩序。

[第 64 条 · 法定政府解除应急的条件 · 查看 Lean 形式化](天津市突发事件应对条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定政府解除应急的条件。突发事件威胁危害得到控制或消除时由统一领导或处置政府宣布解除响应 -/
def emergencyResponseTerminationRequired (threatControlled threatEliminated unifiedLeadingGovernment governmentOrganizingResponse : Bool) : Bool :=
  (threatControlled || threatEliminated) && (unifiedLeadingGovernment || governmentOrganizingResponse)

theorem emergencyResponseTerminationRequiredBoundary :
    emergencyResponseTerminationRequired true true true true = true ∧ emergencyResponseTerminationRequired true true false false = false := by decide

example : emergencyResponseTerminationRequired true true true true = true := by decide
example : emergencyResponseTerminationRequired true true false false = false := by decide
```

</details>

### [天津市突发公共卫生事件应急管理办法](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183)

索引公布日 2020-05-18，施行日 2020-05-18。

> 第十二条　突发公共卫生事件发生后，卫生健康主管部门应当立即组织专家和专业技术机构，对突发公共卫生事件的原因、性质、影响范围、危害程度和发展趋势等进行综合分析、评估，判断突发公共卫生事件的类型，按照国家规定确认突发公共卫生事件级别，并向本级人民政府提出启动突发公共卫生事件应急预案的建议。
> 在全市范围内或者跨区启动应急预案，由市人民政府决定；在单个区范围内启动应急预案，由区人民政府决定，向市人民政府和市卫生健康主管部门报告后实施。

[第 12 条 · 应急预案启动决定与单区报告程序 · 查看 Lean 形式化](天津市突发公共卫生事件应急管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案启动决定与单区报告程序。全市或跨区由市政府决定，单区由区政府决定并向市政府和市卫生健康主管部门报告后实施 -/
inductive ActivationScope where
  | citywide
  | crossDistrict
  | singleDistrict

def activationProcedureSatisfied (scope : ActivationScope)
    (municipalDecision districtDecision reportedToMunicipality reportedToMunicipalHealth : Bool) :
    Bool :=
  match scope with
  | .citywide | .crossDistrict => municipalDecision
  | .singleDistrict => districtDecision && reportedToMunicipality && reportedToMunicipalHealth

theorem singleDistrictRequiresReportToMunicipalHealthAuthority
    (municipalDecision districtDecision reportedToMunicipality : Bool) :
    activationProcedureSatisfied .singleDistrict municipalDecision districtDecision
      reportedToMunicipality false = false := by
  simp [activationProcedureSatisfied]

example : activationProcedureSatisfied .singleDistrict false true true true = true := by decide
example : activationProcedureSatisfied .singleDistrict false true true false = false := by decide
example : activationProcedureSatisfied .crossDistrict false true true true = false := by decide
```

</details>

### [天津市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第二十七条　依托水系、道路、公园绿地、防护林带等自然资源和线性廊道，统筹规划和建设纵横贯通的绿道网络，坚持自然生态、简约多样，为公众提供便捷舒适的慢行、健身、休闲空间。

[第 27 条 · 绿道网络的资源依托及公众用途 · 查看 Lean 形式化](天津市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿道网络的资源依托及公众用途。依托自然资源或线性廊道统筹规划和建设贯通绿道，为公众提供慢行健身休闲空间 -/
def greenwayNetworkPlanning (naturalResource linearCorridor coordinatedNetworkPlanning publicRecreationalService : Bool) : Bool :=
  (naturalResource || linearCorridor) && coordinatedNetworkPlanning && publicRecreationalService

theorem greenwayNetworkPlanningBoundary :
    greenwayNetworkPlanning true true true true = true ∧ greenwayNetworkPlanning true true true false = false := by decide

example : greenwayNetworkPlanning true true true true = true := by decide
example : greenwayNetworkPlanning true true true false = false := by decide
```

</details>

### [天津市网络安全和信息化条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb)

索引公布日 2026-03-27，施行日 2026-05-01。

> 第三条　本市网络安全和信息化工作坚持中国共产党的领导，贯彻总体国家安全观，坚持网络安全与信息化发展并重，遵循统筹规划、融合创新、开放共享、保障安全、赋能发展的原则，提升网络安全保护能力和信息化发展水平。

[第 3 条 · 网络安全与信息化统筹原则 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络安全与信息化统筹原则。坚持党领导，统筹规划、融合创新、开放共享、保障安全及赋能发展 -/
def networkInformationPlanningPrinciples (partyLeadership securityAndDevelopment integratedPlanning openSharing safetySafeguard : Bool) : Bool :=
  partyLeadership && securityAndDevelopment && integratedPlanning && openSharing && safetySafeguard

theorem networkInformationPlanningPrinciplesBoundary :
    networkInformationPlanningPrinciples true true true true true = true ∧ networkInformationPlanningPrinciples true true true true false = false := by decide

example : networkInformationPlanningPrinciples true true true true true = true := by decide
example : networkInformationPlanningPrinciples true true true true false = false := by decide
```

</details>

> 第四条　市和区人民政府应当将网络安全和信息化工作纳入国民经济和社会发展规划，制定并组织实施网络安全和信息化发展政策措施。

[第 4 条 · 市区网络安全信息化规划 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区网络安全信息化规划。列入经济社会发展规划，制定组织实施有关政策 -/
def governmentNetworkInformatizationPlanning (cityOrDistrictGovernment includedInEconomicSocialPlan developsAndImplementsPolicy : Bool) : Bool :=
  cityOrDistrictGovernment && includedInEconomicSocialPlan && developsAndImplementsPolicy

theorem governmentNetworkInformatizationPlanningBoundary :
    governmentNetworkInformatizationPlanning true true true = true ∧ governmentNetworkInformatizationPlanning true true false = false := by decide

example : governmentNetworkInformatizationPlanning true true true = true := by decide
example : governmentNetworkInformatizationPlanning true true false = false := by decide
```

</details>

> 第七条　本市加强与北京市、河北省在信息化发展领域的合作，在网络互通、资源共享、服务协同等方面开展协同联动，加强网络安全和工业互联网等重点产业链分工协作，优化区域产业布局，以信息化、数智化赋能区域高质量发展。

[第 7 条 · 京津冀信息化区域联动 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 京津冀信息化区域联动。与北京河北加强网络资源服务合作和重点产业分工 -/
def regionalDigitalCooperation (beijingPartner hebeiPartner regionalInformationCooperation resourceOrServiceCoordination : Bool) : Bool :=
  (beijingPartner || hebeiPartner) && regionalInformationCooperation && resourceOrServiceCoordination

theorem regionalDigitalCooperationBoundary :
    regionalDigitalCooperation true true true true = true ∧ regionalDigitalCooperation true true true false = false := by decide

example : regionalDigitalCooperation true true true true = true := by decide
example : regionalDigitalCooperation true true true false = false := by decide
```

</details>

> 第十条　本市建立健全网络安全保障工作体系，加强网络安全风险防范、监测预警、应急处置等工作，防范和处置网络安全风险，提升网络安全保护能力，保障网络、关键信息基础设施、重要信息基础设施和数据的安全。

[第 10 条 · 网络安全治理职责 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络安全治理职责。建立网络安全保障体系，开展风险防范监测预警和应急处置 -/
def networkRiskGovernanceDuties (securityGovernanceFramework riskPrevention monitoringAndWarning incidentResponse : Bool) : Bool :=
  securityGovernanceFramework && riskPrevention && monitoringAndWarning && incidentResponse

theorem networkRiskGovernanceDutiesBoundary :
    networkRiskGovernanceDuties true true true true = true ∧ networkRiskGovernanceDuties true true true false = false := by decide

example : networkRiskGovernanceDuties true true true true = true := by decide
example : networkRiskGovernanceDuties true true true false = false := by decide
```

</details>

> 第十九条　本市推进网络安全社会化服务体系建设，鼓励有关企业、机构依法开展网络安全认证、检测和风险评估等安全服务，提高网络安全保护水平。

[第 19 条 · 社会化安全服务鼓励 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会化安全服务鼓励。鼓励机构企业依法开展网络安全认证、检测和风险评估 -/
def lawfulNetworkSecurityServices (enterprise institution lawfulService certification defensiveAssessment riskEvaluation : Bool) : Bool :=
  (enterprise || institution) && lawfulService && (certification || defensiveAssessment || riskEvaluation)

theorem lawfulNetworkSecurityServicesBoundary :
    lawfulNetworkSecurityServices true true true true true true = true ∧ lawfulNetworkSecurityServices true true false true true true = false := by decide

example : lawfulNetworkSecurityServices true true true true true true = true := by decide
example : lawfulNetworkSecurityServices true true false true true true = false := by decide
```

</details>

> 第二十条　本市加强网络信息安全保障，依法规范网络数据处理活动，强化个人信息保护和网络信息内容管理，深化网络生态治理。

[第 20 条 · 网络数据依法治理和个资保护 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络数据依法治理和个资保护。加强安全保障、规范数据处理及个人信息保护 -/
def lawfulDataAndPersonalInformationGovernance (municipalOnlineGovernance lawfulDataProcessing personalInformationProtection : Bool) : Bool :=
  municipalOnlineGovernance && lawfulDataProcessing && personalInformationProtection

theorem lawfulDataAndPersonalInformationGovernanceBoundary :
    lawfulDataAndPersonalInformationGovernance true true true = true ∧ lawfulDataAndPersonalInformationGovernance true true false = false := by decide

example : lawfulDataAndPersonalInformationGovernance true true true = true := by decide
example : lawfulDataAndPersonalInformationGovernance true true false = false := by decide
```

</details>

> 第二十四条　利用网络处理个人信息应当遵循合法、正当、必要和诚信原则，不得通过误导、欺诈、胁迫等方式处理个人信息。
> 处理个人信息应当具有明确、合理的目的，并应当与处理目的直接相关，采取对个人权益影响最小的方式。收集个人信息，应当限于实现处理目的的最小范围，不得过度收集个人信息。
> 除法律、行政法规另有规定外，处理个人信息应当取得个人同意。法律、行政法规规定处理个人信息应当取得个人单独同意或者书面同意的，从其规定。

[第 24 条 · 利用网络处理个人信息的同意要求 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用网络处理个人信息的同意要求。分别建模一般同意、单独同意、书面同意及法律或行政法规另定免同意的情形。 -/
inductive ConsentRequirement where
  | ordinary
  | separate
  | written
  | exempt

def consentSatisfied (requirement : ConsentRequirement)
    (ordinary separate written : Bool) : Bool :=
  match requirement with
  | .ordinary => ordinary
  | .separate => separate
  | .written => written
  | .exempt => true

theorem writtenRequirementDependsOnWrittenConsent (ordinary separate written : Bool) :
    consentSatisfied .written ordinary separate written = written := by
  rfl

example : consentSatisfied .written false false true = true := by decide
example : consentSatisfied .written true true false = false := by decide
example : consentSatisfied .exempt false false false = true := by decide
```

</details>

> 第二十七条　本市深化网络信息内容生态治理，依法处置违法信息和不良信息，规范网络传播秩序，营造清朗网络空间。

[第 27 条 · 网络有害信息的依法治理职责 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络有害信息的依法治理职责。对违法及不良信息依法处置、规范网络传播秩序 -/
def onlineInformationContentGovernance (onlineInformation illegalContent harmfulContent lawfulHandling : Bool) : Bool :=
  onlineInformation && (illegalContent || harmfulContent) && lawfulHandling

theorem onlineInformationContentGovernanceBoundary :
    onlineInformationContentGovernance true true true true = true ∧ onlineInformationContentGovernance true true true false = false := by decide

example : onlineInformationContentGovernance true true true true = true := by decide
example : onlineInformationContentGovernance true true true false = false := by decide
```

</details>

> 第三十条　本市推进信息化发展，以数字化、智能化转型升级为重点，推动信息技术在农业、制造业、服务业以及政务服务、社会民生等领域的应用场景建设和融合创新，培育壮大信息产业和数字经济，发挥信息化对经济社会发展的驱动引领作用，因地制宜发展新质生产力。

[第 30 条 · 信息化数字转型的适用领域 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息化数字转型的适用领域。推进农业制造服务政务民生等数字转型和创新 -/
def digitizationDevelopmentPolicy (digitizationProgram agriculture manufacturing services publicAdministration communityServices : Bool) : Bool :=
  digitizationProgram && (agriculture || manufacturing || services || publicAdministration || communityServices)

theorem digitizationDevelopmentPolicyBoundary :
    digitizationDevelopmentPolicy true true true true true true = true ∧ digitizationDevelopmentPolicy false true true true true true = false := by decide

example : digitizationDevelopmentPolicy true true true true true true = true := by decide
example : digitizationDevelopmentPolicy false true true true true true = false := by decide
```

</details>

> 第四十六条　市教育、科技、网信等部门应当支持高等学校、科研院所等加强网络安全和信息化基础研究、应用研究，促进高等学校、科研院所开展跨学科、跨专业研究，支持高等学校加强计算机科学与技术、网络空间安全、密码科学与技术、电子信息等网络安全和信息化基础学科建设，优化前沿交叉学科布局，搭建交叉学科发展平台，支持建设国家一流网络安全学院。

[第 46 条 · 部门支持高校科研网络领域研究 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门支持高校科研网络领域研究。教育科技网信等部门支持高校科研机构开展网络安全信息化研究及跨学科平台建设 -/
def publicSupportForNetworkResearch (listedMunicipalAuthority university researchInstitution foundationalResearch appliedResearch interdisciplinaryResearch : Bool) : Bool :=
  listedMunicipalAuthority && (university || researchInstitution) && (foundationalResearch || appliedResearch || interdisciplinaryResearch)

theorem publicSupportForNetworkResearchBoundary :
    publicSupportForNetworkResearch true true true true true true = true ∧ publicSupportForNetworkResearch false true true true true true = false := by decide

example : publicSupportForNetworkResearch true true true true true true = true := by decide
example : publicSupportForNetworkResearch false true true true true true = false := by decide
```

</details>

> 第四十八条　网络安全和信息化相关行业组织按照章程，加强行业自律，指导会员加强网络安全保护，推动信息技术应用，开展学术交流和科普教育，参与政策咨询和标准制定，促进行业健康发展。

[第 48 条 · 行业组织自律和教育职责 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业组织自律和教育职责。依据章程自律、指导网络安全保护并开展交流科普政策咨询标准活动 -/
def informationIndustryBodySelfGovernance (networkInformationIndustryBody underCharter memberProtectionGuidance industrySelfGovernance : Bool) : Bool :=
  networkInformationIndustryBody && underCharter && memberProtectionGuidance && industrySelfGovernance

theorem informationIndustryBodySelfGovernanceBoundary :
    informationIndustryBodySelfGovernance true true true true = true ∧ informationIndustryBodySelfGovernance true true true false = false := by decide

example : informationIndustryBodySelfGovernance true true true true = true := by decide
example : informationIndustryBodySelfGovernance true true true false = false := by decide
```

</details>

> 第四十九条　本市建立网络安全和信息化专家咨询制度。网络安全和信息化的重大决策、规划编制、标准制定、重大项目建设，应当经过专家论证或者听取专家咨询意见。

[第 49 条 · 网络安全和信息化专家咨询程序 · 查看 Lean 形式化](天津市网络安全和信息化条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络安全和信息化专家咨询程序。对重大决策、规划编制、标准制定或重大项目建设，可以通过专家论证或听取专家咨询意见满足本条程序。 -/
def expertProcedureSatisfied (majorDecision planning standards majorProject reviewed consulted : Bool) : Bool :=
  !(majorDecision || planning || standards || majorProject) || reviewed || consulted

theorem consultationSufficesWithoutExpertReview
    (majorDecision standards majorProject consulted : Bool) :
    expertProcedureSatisfied majorDecision true standards majorProject false consulted = consulted := by
  cases majorDecision <;> rfl

example : expertProcedureSatisfied false false true false false true = true := by decide
example : expertProcedureSatisfied false false true false false false = false := by decide
```

</details>

### [天津市老年人教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738)

索引公布日 2002-07-18。

> 第六条　老年人教育工作的重点在社区、在基层。
> 各街道、乡、镇及有条件的居民委员会、村民委员会应当有老年人学校。
> 各街道、乡、镇及居民委员会、村民委员会应当举办各种形式的老年人文化、体育等教育活动。

[第 6 条 · 第二、三款基层教育 · 查看 Lean 形式化](天津市老年人教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款基层教育。街道、乡、镇应当有老年人学校，居委会、村委会在有条件时也负有此义务；条文所列各类主体均应当举办教育活动 -/
inductive CommunityBody where
  | subdistrict
  | township
  | town
  | residentsCommittee
  | villagersCommittee

def communityEducationDuties (body : CommunityBody) (hasCapacity : Bool) : Bool × Bool :=
  let schoolRequired := match body with
    | .subdistrict | .township | .town => true
    | .residentsCommittee | .villagersCommittee => hasCapacity
  (schoolRequired, true)

theorem committeeCapacityDeterminesSchoolDuty (hasCapacity : Bool) :
    communityEducationDuties .residentsCommittee hasCapacity = (hasCapacity, true) ∧
    communityEducationDuties .villagersCommittee hasCapacity = (hasCapacity, true) :=
  ⟨rfl, rfl⟩

example : communityEducationDuties .town false = (true, true) := rfl
example : communityEducationDuties .villagersCommittee false = (false, true) := rfl
```

</details>

### [天津市肥料管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd)

索引公布日 2009-11-19，施行日 2010-02-01。

> 第十五条　肥料登记部门及其工作人员对在登记中所获知的技术秘密、试验数据等负有保密义务。

[第 15 条 · 肥料登记秘密保护义务 · 查看 Lean 形式化](天津市肥料管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 肥料登记秘密保护义务。登记机关及工作人员对登记获知的技术秘密试验数据等负保密义务 -/
def fertilizerDataConfidentiality (registrationDepartmentOrStaff acquiredDuringRegistration technicalSecret trialData : Bool) : Bool :=
  registrationDepartmentOrStaff && acquiredDuringRegistration && (technicalSecret || trialData)

theorem fertilizerDataConfidentialityBoundary :
    fertilizerDataConfidentiality true true true true = true ∧ fertilizerDataConfidentiality true false true true = false := by decide

example : fertilizerDataConfidentiality true true true true = true := by decide
example : fertilizerDataConfidentiality true false true true = false := by decide
```

</details>

### [天津市节约用水条例](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第三十三条　取用地热水的单位，有条件的应当对地热水进行梯级开发利用，地热水利用后必须进行回灌，回灌水质应当符合回灌标准。

[第 33 条 · 地热水的利用后回灌合规义务 · 查看 Lean 形式化](天津市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地热水的利用后回灌合规义务。单位利用地热水后必须依法回灌并满足回灌水质标准 -/
def geothermalWaterReinjectionDuty (geothermalWaterUser utilizedGeothermalWater reinjected meetsReinjectionWaterStandard : Bool) : Bool :=
  geothermalWaterUser && utilizedGeothermalWater && reinjected && meetsReinjectionWaterStandard

theorem geothermalWaterReinjectionDutyBoundary :
    geothermalWaterReinjectionDuty true true true true = true ∧ geothermalWaterReinjectionDuty true true true false = false := by decide

example : geothermalWaterReinjectionDuty true true true true = true := by decide
example : geothermalWaterReinjectionDuty true true true false = false := by decide
```

</details>

### [天津市蓄滞洪区管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72)

索引公布日 2010-09-25，施行日 2010-09-25。

> 第十六条　蓄滞洪区围堤的管理范围是从围堤内、外坡脚各向外延伸三十米；保护范围是从管理范围外沿各向外延伸三十米。
> 围堤管理范围内禁止采砂、取土、弃置砂石、爆破、打井、钻探、挖筑鱼塘、存放物料、建房、开采地下资源、考古发掘。
> 围堤保护范围内禁止采砂、取土、爆破、打井、钻探、挖筑鱼塘。

[第 16 条 · 围堤管理及保护范围的不同禁令 · 查看 Lean 形式化](天津市蓄滞洪区管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 围堤管理及保护范围的不同禁令。两区域共有禁止类别，部分活动仅在管理范围内禁止 -/
def floodStorageDikeActivityBan (listedBothZonesActivity managementArea protectionArea managementOnlyProhibitedActivity : Bool) : Bool :=
  (listedBothZonesActivity && (managementArea || protectionArea)) || (managementOnlyProhibitedActivity && managementArea)

theorem floodStorageDikeActivityBanBoundary :
    floodStorageDikeActivityBan true true true true = true ∧ floodStorageDikeActivityBan true false false true = false := by decide

example : floodStorageDikeActivityBan true true true true = true := by decide
example : floodStorageDikeActivityBan true false false true = false := by decide
```

</details>

> 第二十七条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。当事人逾期不申请复议，也不起诉，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。

[第 27 条 · 逾期后向人民法院申请强制执行 · 查看 Lean 形式化](天津市蓄滞洪区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期后向人民法院申请强制执行。处罚决定涉及的有关期限均已届满，当事人未申请复议、未起诉且未履行时，由作出决定的机关申请强制执行 -/
def mustApplyForJudicialEnforcement (deadlinesExpired reviewRequested sued performed : Bool) : Bool :=
  deadlinesExpired && !(reviewRequested || sued || performed)

theorem performancePrecludesApplication (deadlinesExpired reviewRequested sued : Bool) :
    mustApplyForJudicialEnforcement deadlinesExpired reviewRequested sued true = false := by
  simp [mustApplyForJudicialEnforcement]

example : mustApplyForJudicialEnforcement true false false false = true := by decide
example : mustApplyForJudicialEnforcement true true false false = false := by decide
example : mustApplyForJudicialEnforcement false false false false = false := by decide
```

</details>

### [天津市计量管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe)

索引公布日 2018-12-14，施行日 2018-12-14。

> 第九条　再版、出版古籍和文学作品不适用本条例第八条规定。

[第 9 条 · 第八条的古籍文学作品例外 · 查看 Lean 形式化](天津市计量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条的古籍文学作品例外。再版出版古籍及文学作品不适用第八条 -/
def literaryPublishingExemption (reprint publishing classicText literaryWork : Bool) : Bool :=
  (reprint || publishing) && (classicText || literaryWork)

theorem literaryPublishingExemptionBoundary :
    literaryPublishingExemption true true true true = true ∧ literaryPublishingExemption true true false false = false := by decide

example : literaryPublishingExemption true true true true = true := by decide
example : literaryPublishingExemption true true false false = false := by decide
```

</details>

### [天津市轨道交通运营安全条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第九条　轨道交通规划中涉及公共安全、人民防空、防洪排涝等方面的设施设备和场地、用房等，应当与轨道交通工程同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理，为安全运营提供基础条件。

[第 9 条 · 配套设施同步义务 · 查看 Lean 形式化](天津市轨道交通运营安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套设施同步义务。轨道交通所列公共配套设施和场地、用房与工程同步规划设计施工验收投用 -/
def railPlanningParallelImplementation (railProject coveredAuxiliaryProvision synchronizedPlanning synchronizedDesign synchronizedConstruction synchronizedAcceptance synchronizedUse : Bool) : Bool :=
  railProject && coveredAuxiliaryProvision && synchronizedPlanning && synchronizedDesign && synchronizedConstruction && synchronizedAcceptance && synchronizedUse

theorem railPlanningParallelImplementationBoundary :
    railPlanningParallelImplementation true true true true true true true = true ∧ railPlanningParallelImplementation true true true true true true false = false := by decide

example : railPlanningParallelImplementation true true true true true true true = true := by decide
example : railPlanningParallelImplementation true true true true true true false = false := by decide
```

</details>

### [天津市院前医疗急救服务条例](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb)

索引公布日 2021-07-30，施行日 2021-09-01。

> 第七条　本市加强与北京市、河北省在院前医疗急救服务领域的交流与合作，推动构建跨区域联动机制，促进京津冀院前医疗急救服务工作协同发展。

[第 7 条 · 院前急救跨区域合作职责 · 查看 Lean 形式化](天津市院前医疗急救服务条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前急救跨区域合作职责。天津与北京河北加强交流合作并推进跨区域联动 -/
def crossRegionEmergencyMedicalCoordination (partnerIsBeijingOrHebei prehospitalEmergencyServices regionalCoordination : Bool) : Bool :=
  partnerIsBeijingOrHebei && prehospitalEmergencyServices && regionalCoordination

theorem crossRegionEmergencyMedicalCoordinationBoundary :
    crossRegionEmergencyMedicalCoordination true true true = true ∧ crossRegionEmergencyMedicalCoordination true true false = false := by decide

example : crossRegionEmergencyMedicalCoordination true true true = true := by decide
example : crossRegionEmergencyMedicalCoordination true true false = false := by decide
```

</details>

> 第二十三条　院前医疗急救病历由院前医疗急救机构按照医疗机构病历管理规定管理，保存时间按照门（急）诊病历管理规定执行。
> 院前医疗急救呼叫电话录音、派车记录等资料应当至少保存三年。

[第 23 条 · 第二款呼叫录音及派车记录等资料保存期限 · 查看 Lean 形式化](天津市院前医疗急救服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款呼叫录音及派车记录等资料保存期限。院前医疗急救呼叫电话录音、派车记录等资料应当至少保存三年。 -/
def dispatchRecordMinimumMet (yearsRetained : Nat) : Prop :=
  3 ≤ yearsRetained

theorem threeYearsSatisfiesDispatchRecordMinimum : dispatchRecordMinimumMet 3 := by
  unfold dispatchRecordMinimumMet
  decide

example : dispatchRecordMinimumMet 4 := by
  unfold dispatchRecordMinimumMet
  decide

example : ¬ dispatchRecordMinimumMet 2 := by
  unfold dispatchRecordMinimumMet
  decide
```

</details>

### [天津市预算审查监督条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c)

索引公布日 2018-11-21，施行日 2019-01-01。

> 第三十七条　市、区人民代表大会及其常务委员会，乡镇人民代表大会，在作出批准预算、预算调整、决算的决议之日起二十日内，应当向社会公开相关的决议。
> 经市、区人民代表大会及其常务委员会批准的预算、预算调整、决算、预算执行情况的报告及报表，应当在批准之日起二十日内由本级人民政府财政部门向社会公开；经乡镇人民代表大会批准的预算、预算调整、决算、预算执行情况的报告及报表，应当在批准之日起二十日内由本级人民政府向社会公开。

[第 37 条 · 经批准的预算等报告及报表的社会公开 · 查看 Lean 形式化](天津市预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的预算等报告及报表的社会公开。区分市区财政部门与乡镇人民政府的公开责任主体，并检查获批准后是否在二十日内公开。 -/
def approvedBudgetMaterialsDisclosedOnTime
    (cityOrDistrict byFinanceDepartment byTownshipGovernment : Bool) (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 20 ∧
    ((cityOrDistrict = true ∧ byFinanceDepartment = true) ∨
      (cityOrDistrict = false ∧ byTownshipGovernment = true))

theorem finance_department_disclosure_requires_city_or_district (cityOrDistrict : Bool)
    (elapsedDays : Nat)
    (disclosed : approvedBudgetMaterialsDisclosedOnTime cityOrDistrict true false elapsedDays) :
    cityOrDistrict = true := by
  rcases disclosed.2 with city | township
  · exact city.1
  · have impossible : false = true := township.2
    contradiction

example : approvedBudgetMaterialsDisclosedOnTime false false true 20 := by
  unfold approvedBudgetMaterialsDisclosedOnTime
  decide

example : ¬ approvedBudgetMaterialsDisclosedOnTime true true false 21 := by
  unfold approvedBudgetMaterialsDisclosedOnTime
  decide
```

</details>

> 第四十条　本章规定的公开事项，涉及国家秘密的除外。
> 附 则

[第 40 条 · 预算审查章节公开事项的保密例外 · 查看 Lean 形式化](天津市预算审查监督条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预算审查章节公开事项的保密例外。本章规定公开事项涉及国家秘密的除外 -/
def budgetDisclosureSecrecyException (chapterDisclosureMatter stateSecret : Bool) : Bool :=
  chapterDisclosureMatter && !stateSecret

theorem budgetDisclosureSecrecyExceptionBoundary :
    budgetDisclosureSecrecyException true false = true ∧ budgetDisclosureSecrecyException true true = false := by decide

example : budgetDisclosureSecrecyException true false = true := by decide
example : budgetDisclosureSecrecyException true true = false := by decide
```

</details>

### [天津市预防和治理校园欺凌若干规定](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6)

索引公布日 2018-11-21，施行日 2018-11-21。

> 第八条　公安机关负责校园周边的治安管理，加强对学校周边的治安巡逻，在治安状况复杂的学校周边设置报警点或者治安岗亭；在中小学校上学和放学时段，安排警力维护学校周边治安秩序；及时制止、处理涉及校园欺凌的违法犯罪行为。

[第 8 条 · 公安机关处理校园欺凌违法行为 · 查看 Lean 形式化](天津市预防和治理校园欺凌若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关处理校园欺凌违法行为。公安机关负责学校周边治安并及时制止处理涉及校园欺凌的违法犯罪行为 -/
def schoolBullyingPoliceResponsibility (publicSecurityAuthority schoolVicinityOrder unlawfulCampusBullying : Bool) : Bool :=
  publicSecurityAuthority && (schoolVicinityOrder || unlawfulCampusBullying)

theorem schoolBullyingPoliceResponsibilityBoundary :
    schoolBullyingPoliceResponsibility true true true = true ∧ schoolBullyingPoliceResponsibility false true true = false := by decide

example : schoolBullyingPoliceResponsibility true true true = true := by decide
example : schoolBullyingPoliceResponsibility false true true = false := by decide
```

</details>

> 第三十八条　对预防和治理校园欺凌职责落实不到位、造成校园欺凌问题突出的地区和单位，按照国家和本市社会治安综合治理领导责任制等有关规定，进行责任督导和追究。

[第 38 条 · 地区和单位的职责督导追究条件 · 查看 Lean 形式化](天津市预防和治理校园欺凌若干规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地区和单位的职责督导追究条件。职责落实不到位且造成校园欺凌问题突出的，按国家和本市有关规定予以督导和追责 -/
def bullyingGovernanceAccountability (districtOrUnit deficientPreventionOrGovernance significantBullyingProblem : Bool) : Bool :=
  districtOrUnit && deficientPreventionOrGovernance && significantBullyingProblem

theorem bullyingGovernanceAccountabilityBoundary :
    bullyingGovernanceAccountability true true true = true ∧ bullyingGovernanceAccountability true true false = false := by decide

example : bullyingGovernanceAccountability true true true = true := by decide
example : bullyingGovernanceAccountability true true false = false := by decide
```

</details>

### [天津市食品安全条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0)

索引公布日 2023-11-29，施行日 2024-05-01。

> 第九十三条　本条例施行前已经取得的食品小作坊登记证、食品摊贩备案证，在其有效期内继续有效。

[第 93 条 · 新条例施行前的登记备案证件有效期 · 查看 Lean 形式化](天津市食品安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新条例施行前的登记备案证件有效期。食品小作坊登记证及摊贩备案证于2024年5月1日施行前已取得的，在其有效期内继续有效；按有效年月日整数传入颁证日 -/
inductive LegacyFoodCredential where
  | workshopRegistration | vendorFiling | other

def legacyFoodCredentialTransition (credential : LegacyFoodCredential)
    (issuedOn : Nat) (stillWithinValidity : Bool) : Bool :=
  stillWithinValidity && decide (issuedOn < 20240501) &&
    match credential with
    | .workshopRegistration | .vendorFiling => true
    | .other => false

theorem previousFoodCredentialsTransitionDate :
    legacyFoodCredentialTransition .workshopRegistration 20240430 true = true ∧
    legacyFoodCredentialTransition .workshopRegistration 20240501 true = false := by decide

example : legacyFoodCredentialTransition .vendorFiling 20240430 true = true := by decide
example : legacyFoodCredentialTransition .vendorFiling 20240430 false = false := by decide
```

</details>

### [天津新技术产业园区管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb)

索引公布日 2016-03-30，施行日 2016-03-30。

> 第二条　天津新技术产业园区（以下简称园区）是经中华人民共和国国务院批准的国家高新技术产业开发区。园区由华苑产业区，政策区和京津塘高速公路沿线高新技术产业带各辐射区（以下简称辐射区）组成。
> 华苑产业区、政策区和辐射区按照国务院批准的区域范围和面积界定。

[第 2 条 · 园区组成与范围 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区组成与范围。华苑产业区政策区辐射区按国务院批准范围界定 -/
def tianjinTechnologyParkArea (approvedScope huayuan policyArea radiationArea : Bool) : Bool :=
  approvedScope && (huayuan || policyArea || radiationArea)

theorem technologyParkAreaBoundary : tianjinTechnologyParkArea true false false true = true := by decide

example : tianjinTechnologyParkArea true true false false = true := by decide
example : tianjinTechnologyParkArea false true false false = false := by decide
```

</details>

> 第十九条　初审合格的高新技术企业，位于华苑产业区和政策区内的依法到园区工商、税务管理部门办理工商、税务登记；位于辐射区内的依法到所在区、县工商、税务管理部门办理工商、税务登记。

[第 19 条 · 高新企业工商税务登记机关 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新企业工商税务登记机关。初审合格后华苑产业区和政策区到园区部门登记，辐射区去所在区县登记 -/
def highTechRegistrationAtProperOffice
    (prequalified huayuanOrPolicy radiationArea parkOffice districtCountyOffice : Bool) : Bool :=
  prequalified && ((huayuanOrPolicy && parkOffice) || (radiationArea && districtCountyOffice))

theorem technologyParkRegistrationBoundary : highTechRegistrationAtProperOffice true true false true false = true ∧ highTechRegistrationAtProperOffice true true false false true = false := by decide

example : highTechRegistrationAtProperOffice true false true false true = true := by decide
example : highTechRegistrationAtProperOffice false false true false true = false := by decide
```

</details>

> 第二十条　初审合格的高新技术企业经营期满一年的，应当向园区管委会提出认定申请。经园区管委会审核，符合本条例第十七条规定的，即认定为高新技术企业，发给高新技术企业认定证书，并批准其正式享受本条例规定的优惠待遇。经审核不合格的企业，不得享受本条例规定的优惠待遇，并由税务部门追缴该企业已被减免的税款。

[第 20 条 · 初审合格企业的认定申请时点 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初审合格企业的认定申请时点。初审合格的高新技术企业经营期满一年后，应向园区管委会提出认定申请。 -/
def recognitionApplicationRequired (passedPreliminaryReview : Bool)
    (completedOperatingYears : Nat) : Prop :=
  passedPreliminaryReview = true ∧ 1 ≤ completedOperatingYears

theorem recognitionApplicationAtCompletedYear (years : Nat) :
    recognitionApplicationRequired true years ↔ 1 ≤ years := by
  simp [recognitionApplicationRequired]

example : recognitionApplicationRequired true 1 := by
  unfold recognitionApplicationRequired
  decide
example : ¬ recognitionApplicationRequired true 0 := by
  unfold recognitionApplicationRequired
  decide
example : ¬ recognitionApplicationRequired false 2 := by
  unfold recognitionApplicationRequired
  decide
```

</details>

> 第三十一条　园区内的高新技术企业，按百分之十五的税率征收企业所得税。

[第 31 条 · 历史文本税率 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文本税率。园区高新技术企业档案规定企业所得税税率为百分之十五 -/
def highTechTaxRateMatches (eligibleParkEnterprise : Bool) (percent : Nat) : Bool :=
  eligibleParkEnterprise && decide (percent = 15)

theorem highTechEnterpriseTaxRateBoundary : highTechTaxRateMatches true 15 = true ∧ highTechTaxRateMatches true 16 = false := by decide

example : highTechTaxRateMatches true 15 = true := by decide
example : highTechTaxRateMatches false 15 = false := by decide
```

</details>

> 第三十二条　新办的高新技术企业自投产年度起，第一年和第二年免征企业所得税。
> 对被认定为高新技术企业的生产性外商投资企业，从获利年度起，第一年和第二年免征企业所得税，第三年至第五年减半征收企业所得税。

[第 32 条 · 档案版本免减企业所得税期间 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案版本免减企业所得税期间。新办高企投产后头两年免税；认定为高企的生产性外企自获利后头两年免税、第三至第五年减半 -/
inductive HighTechHistoricRelief where
  | exempt | halfRate | ordinary
  deriving DecidableEq

def newHighTechHistoricRelief (yearFromProduction : Nat) : HighTechHistoricRelief :=
  if 1 ≤ yearFromProduction ∧ yearFromProduction ≤ 2 then .exempt else .ordinary

def foreignHighTechHistoricRelief (yearFromProfit : Nat) : HighTechHistoricRelief :=
  if 1 ≤ yearFromProfit ∧ yearFromProfit ≤ 2 then .exempt
  else if 3 ≤ yearFromProfit ∧ yearFromProfit ≤ 5 then .halfRate else .ordinary

theorem highTechEnterpriseTaxReliefBoundary : foreignHighTechHistoricRelief 2 = .exempt ∧ foreignHighTechHistoricRelief 3 = .halfRate ∧ foreignHighTechHistoricRelief 6 = .ordinary := by decide

example : newHighTechHistoricRelief 2 = .exempt := by decide
example : newHighTechHistoricRelief 3 ≠ .exempt := by decide
```

</details>

> 第三十三条　园区内的高新技术企业进行技术转让，以及在技术转让过程中发生的与技术转让有关的技术咨询、技术服务、技术培训的所得，年净收入在五十万元以下部分，免征企业所得税。

[第 33 条 · 技术转让相关所得免税部分 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术转让相关所得免税部分。经确认符合的技术转让及所列活动年净收入中免税部分最多五十万元 -/
def eligibleTechnicalIncomeExemptPortion (coveredParkEnterprise eligibleIncome : Bool) (annualNetYuan : Nat) : Nat :=
  if coveredParkEnterprise && eligibleIncome then min annualNetYuan 500000 else 0

theorem technologyTransferIncomeExemptionBoundary : eligibleTechnicalIncomeExemptPortion true true 500001 = 500000 := by decide

example : eligibleTechnicalIncomeExemptPortion true true 499999 = 499999 := by decide
example : eligibleTechnicalIncomeExemptPortion false true 499999 = 0 := by decide
```

</details>

> 第三十五条　园区内高新技术企业自筹资金新建的技术开发和生产经营用房，按照国家产业政策规定，免征固定资产投资方向调节税。

[第 35 条 · 历史文本中新建开发经营用房调节税免税条件 · 查看 Lean 形式化](天津新技术产业园区管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文本中新建开发经营用房调节税免税条件。园区高新企业自筹新建技术开发或产营用房并符合国家产业政策时免征 -/
def developmentBuildingHistoricRelief (parkHighTech selfFinanced newlyBuilt coveredUses agreesWithNationalPolicy : Bool) : Bool :=
  parkHighTech && selfFinanced && newlyBuilt && coveredUses && agreesWithNationalPolicy

theorem developmentBuildingInvestmentTaxReliefBoundary : developmentBuildingHistoricRelief true true true true false = false := by decide

example : developmentBuildingHistoricRelief true true true true true = true := by decide
example : developmentBuildingHistoricRelief true false true true true = false := by decide
```

</details>

### [天津滨海新区条例](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第二条　本条例所称天津滨海新区（以下简称滨海新区），是国务院批准的全国综合配套改革试验区和国家级新区，是承担国家重大发展和改革开放战略任务的综合功能平台。

[第 2 条 · 新区法定定位 · 查看 Lean 形式化](天津滨海新区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新区法定定位。国务院批准的综合配套改革试验区和国家级新区两项定位，以及综合功能平台职能 -/
structure BinhaiStatus where
  approvedByStateCouncil : Bool
  nationalReformPilot : Bool
  nationalNewArea : Bool
  servesNationalDevelopmentAndReform : Bool

def hasBinhaiStatus (s : BinhaiStatus) : Bool :=
  s.approvedByStateCouncil && s.nationalReformPilot &&
    s.nationalNewArea && s.servesNationalDevelopmentAndReform

theorem binhaisStatusRequiresNationalNewArea (s : BinhaiStatus)
    (h : s.nationalNewArea = false) : hasBinhaiStatus s = false := by
  simp [hasBinhaiStatus, h]

example : hasBinhaiStatus ⟨true, true, true, true⟩ = true := by decide
example : hasBinhaiStatus ⟨true, true, false, true⟩ = false := by decide
```

</details>

> 第十二条　赋予滨海新区更大自主发展权。除依法应当由市人民政府管理或者需要全市统筹的事项外，市人民政府及其部门可以将市级管理权限授权或者委托滨海新区人民政府及其部门行使，具体事项范围由市人民政府规定。

[第 12 条 · 市级权限授权或委托的事项范围 · 查看 Lean 形式化](天津滨海新区条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级权限授权或委托的事项范围。依法须由市政府管理或须全市统筹的事项排除，具体范围由市政府规定 -/
def mayAssignMunicipalPower
    (reservedToCity requiresCitywideCoordination inCityDefinedScope : Bool) : Bool :=
  !reservedToCity && !requiresCitywideCoordination && inCityDefinedScope

theorem citywideCoordinationBarsDelegation (reserved scope : Bool) :
    mayAssignMunicipalPower reserved true scope = false := by
  simp [mayAssignMunicipalPower]

example : mayAssignMunicipalPower false false true = true := by decide
example : mayAssignMunicipalPower true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中国（天津）自由贸易试验区条例](原文/中国（天津）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [3](中国（天津）自由贸易试验区条例.lean#L37) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [8](中国（天津）自由贸易试验区条例.lean#L51) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 公示公开要求](条文补录2401.lean#L11) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 14 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 16 条 · 支持职责核对](条文补录2801.lean#L13) · [第 17 条 · 鼓励事项](条文补录1501.lean#L12) · [第 18 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 支持事项](条文补录1501.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [24](中国（天津）自由贸易试验区条例.lean#L65) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 28 条 · 支持事项](条文补录1501.lean#L54) · [29](中国（天津）自由贸易试验区条例.lean#L11) · [第 30 条 · 并列原则分项复核](条文补录5901.lean#L11) · [31](中国（天津）自由贸易试验区条例.lean#L79) · [第 32 条 · 鼓励事项](条文补录1501.lean#L68) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 38 条 · 鼓励事项](条文补录1501.lean#L82) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 40 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 41 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 47 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 49 条 · 制度建立的事项与责任范围](条文补录25201.lean#L12) · [第 50 条 · 支持事项](条文补录1501.lean#L96) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 56 条 · 公示公开要求](条文补录2401.lean#L24) · [第 57 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 58 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 60 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 62 条 · 配合职责核对](条文补录2801.lean#L26) · [第 63 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 66 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 67 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 68 条 · 何时开始施行](条文补录14401.lean#L14) |
| [天津国家自主创新示范区条例](原文/天津国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 推进职责核对](条文补录2801.lean#L39) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 制度建立和完善分项核对](条文补录14814.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 清单职责适用](条文补录2001.lean#L13) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [9](天津国家自主创新示范区条例.lean#L11) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [12](天津国家自主创新示范区条例.lean#L41) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 14 条 · 支持职责核对](条文补录2801.lean#L52) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [17](天津国家自主创新示范区条例.lean#L55) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 19 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 鼓励事项](条文补录1501.lean#L110) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 24 条 · 支持事项](条文补录1501.lean#L124) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 28 条 · 鼓励事项](条文补录1501.lean#L138) · [第 29 条 · 制定文件](条文补录1601.lean#L25) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 33 条 · 鼓励事项](条文补录1501.lean#L152) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 38 条 · 支持事项](条文补录1501.lean#L166) · [第 39 条 · 支持事项](条文补录1501.lean#L180) · [第 40 条 · 可选行为记录](条文补录9901.lean#L12) · [第 41 条 · 何时开始施行](条文补录14204.lean#L14) |
| [天津市不动产登记条例](原文/天津市不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c) | 80 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14206.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 5 条 · 主体许可行为](条文补录901.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 任一情形](条文补录001.lean#L14) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 15 条 · 分句条件义务](条文补录601.lean#L27) · [第 16 条 · 任一情形](条文补录001.lean#L34) · [第 17 条 · 数量下限](条文补录101.lean#L13) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L16) · [23](天津市不动产登记条例.lean#L11) · [第 24 条 · 条件许可行为](条文补录901.lean#L38) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 27 条 · 按项核对择一事由](条文补录9301.lean#L29) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 29 条 · 列举情形之一](条文补录301.lean#L53) · [第 30 条 · 可选行为记录](条文补录9901.lean#L31) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 32 条 · 日数余量](条文补录001.lean#L51) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [36](天津市不动产登记条例.lean#L26) · [第 37 条 · 条件许可行为](条文补录901.lean#L51) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 39 条 · 触发事实下的义务记录](条文补录14207.lean#L13) · [第 40 条 · 条件许可行为](条文补录901.lean#L64) · [第 41 条 · 触发事实下的义务记录](条文补录14207.lean#L30) · [第 42 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 43 条 · 分句条件义务](条文补录601.lean#L40) · [第 44 条 · 条件许可行为](条文补录901.lean#L77) · [第 45 条 · 任一情形](条文补录001.lean#L65) · [第 46 条 · 列举情形之一](条文补录301.lean#L74) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 49 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 50 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 52 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 53 条 · 条件义务](条文补录401.lean#L28) · [第 54 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 55 条 · 条件义务](条文补录401.lean#L41) · [第 56 条 · 触发事实下的义务记录](条文补录14207.lean#L47) · [第 57 条 · 任一情形](条文补录001.lean#L85) · [第 58 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 59 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 60 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 61 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 62 条 · 日数余量](条文补录001.lean#L102) · [第 63 条 · 书面方式](条文补录1201.lean#L13) · [第 64 条 · 日数余量](条文补录001.lean#L116) · [第 65 条 · 条件许可行为](条文补录901.lean#L90) · [第 66 条 · 书面方式](条文补录1201.lean#L26) · [第 67 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 68 条 · 条件义务](条文补录401.lean#L54) · [第 69 条 · 工作日数余量](条文补录001.lean#L129) · [第 70 条 · 义务与禁止](条文补录601.lean#L53) · [第 71 条 · 罚款区间](条文补录001.lean#L142) · [第 72 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 75 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 76 条 · 分句条件义务](条文补录601.lean#L66) · [第 77 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [78](天津市不动产登记条例.lean#L68) · [第 79 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 80 条 · 何时开始施行](条文补录14204.lean#L28) |
| [天津市专利促进条例](原文/天津市专利促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 鼓励事项](条文补录1501.lean#L194) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 11 条 · 会同办理](条文补录1201.lean#L39) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 14 条 · 加强工作](条文补录1701.lean#L25) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 16 条 · 加强工作](条文补录1701.lean#L38) · [第 17 条 · 推动职责核对](条文补录2801.lean#L65) · [18](天津市专利促进条例.lean#L11) · [第 19 条 · 并列四项任务](条文补录1101.lean#L13) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 25 条 · 会同办理](条文补录1201.lean#L52) · [第 26 条 · 并列两项任务](条文补录1101.lean#L26) · [第 27 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 28 条 · 加强工作](条文补录1701.lean#L51) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 31 条 · 并列两项任务](条文补录1101.lean#L39) · [第 32 条 · 可选办理方式](条文补录3101.lean#L40) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 34 条 · 并列三项任务](条文补录1101.lean#L52) · [第 35 条 · 何时开始施行](条文补录14204.lean#L56) |
| [天津市中医药条例](原文/天津市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242) | 59 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L110) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 5 条 · 并列四项任务](条文补录1101.lean#L65) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 并列三项任务](条文补录1101.lean#L78) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 9 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [10](天津市中医药条例.lean#L48) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 鼓励事项](条文补录1501.lean#L222) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 数量下限](条文补录101.lean#L37) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L91) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [27](天津市中医药条例.lean#L62) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L39) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 33 条 · 并列三项任务](条文补录1101.lean#L104) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 35 条 · 加强工作](条文补录1701.lean#L64) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 37 条 · 并列两项任务](条文补录1101.lean#L117) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L77) · [40](天津市中医药条例.lean#L78) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 42 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 43 条 · 并列两项任务](条文补录1101.lean#L130) · [第 44 条 · 鼓励事项](条文补录1501.lean#L236) · [第 45 条 · 并列三项任务](条文补录1101.lean#L143) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 47 条 · 两项禁止](条文补录601.lean#L92) · [第 48 条 · 并列两项任务](条文补录1101.lean#L156) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 51 条 · 会同办理](条文补录1201.lean#L91) · [52](天津市中医药条例.lean#L11) · [第 53 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 54 条 · 并列义务](条文补录401.lean#L93) · [第 55 条 · 加强工作](条文补录1701.lean#L77) · [第 56 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 57 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 59 条 · 何时开始施行](条文补录14401.lean#L31) |
| [天津市义务植树条例](原文/天津市义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L126) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [4](天津市义务植树条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L316) · [第 8 条 · 直接负责事项](条文补录801.lean#L56) · [第 9 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 参加职责核对](条文补录2801.lean#L78) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 15 条 · 并列义务](条文补录401.lean#L106) · [第 16 条 · 办理程度核对](条文补录2501.lean#L65) · [第 17 条 · 加强工作](条文补录1701.lean#L90) · [第 18 条 · 各级职责](条文补录701.lean#L14) · [第 19 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [20](天津市义务植树条例.lean#L65) · [第 21 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 并列时效核对](条文补录2301.lean#L12) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [24](天津市义务植树条例.lean#L33) · [第 25 条 · 倍数罚款](条文补录101.lean#L49) · [26](天津市义务植树条例.lean#L78) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 28 条 · 何时开始施行](条文补录14204.lean#L70) |
| [天津市乡、民族乡、镇人民代表大会工作若干规定](原文/天津市乡、民族乡、镇人民代表大会工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 5 条 · 数量下限](条文补录101.lean#L63) · [第 6 条 · 数量下限](条文补录101.lean#L74) · [7](天津市乡、民族乡、镇人民代表大会工作若干规定.lean#L11) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [12](天津市乡、民族乡、镇人民代表大会工作若干规定.lean#L30) · [第 13 条 · 分项义务](条文补录301.lean#L142) · [第 14 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 15 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L162) · [第 17 条 · 条件义务](条文补录401.lean#L132) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [第 20 条 · 何时开始施行](条文补录14204.lean#L87) |
| [天津市乡村振兴促进条例](原文/天津市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L183) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 5 条 · 各级职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 各级职责](条文补录701.lean#L40) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 9 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 10 条 · 并列六项任务](条文补录1101.lean#L169) · [第 11 条 · 并列四项任务](条文补录1101.lean#L182) · [第 12 条 · 办理程度核对](条文补录2501.lean#L78) · [第 13 条 · 加强工作](条文补录1701.lean#L103) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 并列三项任务](条文补录1101.lean#L195) · [第 17 条 · 并列三项任务](条文补录1101.lean#L208) · [第 18 条 · 各级职责](条文补录701.lean#L53) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 21 条 · 义务履行逐份记录核对](条文补录14826.lean#L12) · [第 22 条 · 并列三项任务](条文补录1101.lean#L221) · [第 23 条 · 并列六项任务](条文补录1101.lean#L234) · [第 24 条 · 并列三项任务](条文补录1101.lean#L247) · [第 25 条 · 并列两项任务](条文补录1101.lean#L260) · [26](天津市乡村振兴促进条例.lean#L53) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 28 条 · 主体许可行为](条文补录901.lean#L116) · [第 29 条 · 各级职责](条文补录701.lean#L66) · [第 30 条 · 各级职责](条文补录701.lean#L79) · [第 31 条 · 各级职责](条文补录701.lean#L92) · [第 32 条 · 各级职责](条文补录701.lean#L105) · [第 33 条 · 加强工作](条文补录1701.lean#L129) · [第 34 条 · 并列四项任务](条文补录1101.lean#L273) · [第 35 条 · 加强工作](条文补录1701.lean#L142) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 37 条 · 并列四项任务](条文补录1101.lean#L286) · [38](天津市乡村振兴促进条例.lean#L11) · [第 39 条 · 并列两项任务](条文补录1101.lean#L299) · [第 40 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 42 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 43 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 45 条 · 层级履行核对](条文补录4701.lean#L43) · [第 46 条 · 各级职责](条文补录701.lean#L118) · [第 47 条 · 并列三项任务](条文补录1101.lean#L312) · [第 48 条 · 各级职责](条文补录701.lean#L131) · [第 49 条 · 各级职责](条文补录701.lean#L144) · [第 50 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 51 条 · 并列两项任务](条文补录1101.lean#L325) · [第 52 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 53 条 · 加强工作](条文补录1701.lean#L155) · [第 54 条 · 层级履行核对](条文补录4701.lean#L58) · [第 55 条 · 各级职责](条文补录701.lean#L157) · [第 56 条 · 各级职责](条文补录701.lean#L170) · [第 57 条 · 并列三项任务](条文补录1101.lean#L338) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 59 条 · 并列四项任务](条文补录1101.lean#L351) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 61 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 62 条 · 禁止性分句的行为核对](条文补录30201.lean#L9) · [第 63 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 64 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 65 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 66 条 · 报告报送要求](条文补录2401.lean#L50) · [第 67 条 · 各级职责](条文补录701.lean#L183) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 69 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 70 条 · 何时开始施行](条文补录14204.lean#L104) |
| [天津市人体器官捐献条例](原文/天津市人体器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684) | 31 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 各级职责](条文补录701.lean#L196) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 6 条 · 协助职责核对](条文补录2801.lean#L104) · [第 7 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [8](天津市人体器官捐献条例.lean#L47) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [10](天津市人体器官捐献条例.lean#L63) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [12](天津市人体器官捐献条例.lean#L11) · [第 13 条 · 明确事项核对](条文补录3001.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 及时办理](条文补录1201.lean#L104) · [第 17 条 · 可选办理方式](条文补录3101.lean#L68) · [18](天津市人体器官捐献条例.lean#L77) · [第 19 条 · 条件许可行为](条文补录901.lean#L129) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 21 条 · 并列义务](条文补录401.lean#L145) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 31 条 · 何时开始施行](条文补录14204.lean#L132) |
| [天津市人口与计划生育条例](原文/天津市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 6 条 · 各级职责](条文补录701.lean#L209) · [第 7 条 · 各级职责](条文补录701.lean#L222) · [第 8 条 · 层级职责核对](条文补录4701.lean#L73) · [第 9 条 · 并列行为核对](条文补录2301.lean#L54) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 11 条 · 村居委员会职责](条文补录701.lean#L235) · [第 12 条 · 并列两项任务](条文补录1101.lean#L364) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 14 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 16 条 · 分句条件义务](条文补录601.lean#L131) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [18](天津市人口与计划生育条例.lean#L11) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 20 条 · 并列三项任务](条文补录1101.lean#L377) · [第 21 条 · 鼓励事项](条文补录1501.lean#L250) · [第 22 条 · 会同办理](条文补录1201.lean#L117) · [第 23 条 · 层级履行核对](条文补录4701.lean#L88) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 25 条 · 年满周岁](条文补录101.lean#L86) · [26](天津市人口与计划生育条例.lean#L28) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 28 条 · 并列三项任务](条文补录1101.lean#L390) · [第 29 条 · 并列行为核对](条文补录2301.lean#L68) · [第 30 条 · 各级职责](条文补录701.lean#L248) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 33 条 · 职责分工事项](条文补录801.lean#L116) · [第 34 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 36 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 39 条 · 可选申请及提议](条文补录3101.lean#L110) · [40](天津市人口与计划生育条例.lean#L56) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 何时开始施行](条文补录14204.lean#L146) |
| [天津市人工影响天气管理条例](原文/天津市人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [6](天津市人工影响天气管理条例.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 8 条 · 并列两项任务](条文补录1101.lean#L403) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 11 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 12 条 · 分项禁止](条文补录301.lean#L218) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 15 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L97) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 18 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 20 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 21 条 · 及时办理](条文补录1201.lean#L130) · [第 22 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 23 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 26 条 · 何时开始施行](条文补录14204.lean#L160) |
| [天津市人才发展促进条例](原文/天津市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 13 条 · 层级履行核对](条文补录4701.lean#L118) · [第 14 条 · 加强工作](条文补录1701.lean#L168) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 18 条 · 并列两项任务](条文补录1101.lean#L416) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 20 条 · 并列三项任务](条文补录1101.lean#L429) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 25 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 26 条 · 办理依据核对](条文补录3801.lean#L12) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 29 条 · 并列行为核对](条文补录2301.lean#L96) · [第 30 条 · 支持事项](条文补录1501.lean#L264) · [第 31 条 · 鼓励事项](条文补录1501.lean#L278) · [第 32 条 · 并列三项任务](条文补录1101.lean#L442) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 35 条 · 支持事项](条文补录1501.lean#L292) · [第 36 条 · 并列原则核对](条文补录1401.lean#L52) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 38 条 · 并列两项任务](条文补录1101.lean#L455) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 40 条 · 制度建立和完善分项核对](条文补录7201.lean#L86) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 45 条 · 并列两项任务](条文补录1101.lean#L468) · [第 46 条 · 推进职责核对](条文补录2801.lean#L130) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 51 条 · 并列三项任务](条文补录1101.lean#L481) · [52](天津市人才发展促进条例.lean#L11) · [第 53 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 54 条 · 鼓励事项](条文补录1501.lean#L306) · [第 55 条 · 主体许可行为](条文补录901.lean#L142) · [第 56 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 58 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 61 条 · 何时开始施行](条文补录14204.lean#L174) |
| [天津市人民代表大会代表建议、批评和意见工作条例](原文/天津市人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 条件权利行使](条文补录901.lean#L155) · [第 3 条 · 义务](行为规范001.lean#L45) · [第 4 条 · 义务](行为规范001.lean#L49) · [5](天津市人民代表大会代表建议、批评和意见工作条例.lean#L72) · [第 6 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 7 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L158) · [第 9 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [10](天津市人民代表大会代表建议、批评和意见工作条例.lean#L11) · [第 11 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 12 条 · 主体许可行为](条文补录901.lean#L168) · [第 13 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 15 条 · 期限余量](数值规则.lean#L51) · [第 16 条 · 日数余量](条文补录001.lean#L334) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 指定事件之后的办理记录](条文补录14810.lean#L10) · [第 19 条 · 明确事项核对](条文补录3001.lean#L25) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 数量上限](条文补录101.lean#L97) · [23](天津市人民代表大会代表建议、批评和意见工作条例.lean#L32) · [第 24 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 26 条 · 义务](行为规范001.lean#L53) · [第 27 条 · 办理程度核对](条文补录2501.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L57) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 32 条 · 主体许可行为](条文补录901.lean#L181) · [第 33 条 · 可选行为记录](条文补录9901.lean#L50) · [第 34 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 35 条 · 逐年办理](条文补录1201.lean#L156) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 37 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 38 条 · 何时开始施行](条文补录14204.lean#L188) |
| [天津市人民代表大会常务委员会人事任免办法](原文/天津市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 3 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 4 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 7 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 14 条 · 可选决策程序](条文补录3101.lean#L124) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 16 条 · 可选行为记录](条文补录9901.lean#L88) · [第 17 条 · 条件义务](条文补录401.lean#L210) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 21 条 · 说明与告知内容核对](条文补录3001.lean#L51) · [22](天津市人民代表大会常务委员会人事任免办法.lean#L11) · [第 23 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [24](天津市人民代表大会常务委员会人事任免办法.lean#L43) · [第 25 条 · 公示公开要求](条文补录2401.lean#L76) · [第 26 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 27 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 28 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 29 条 · 何时开始施行](条文补录14204.lean#L219) |
| [天津市人民代表大会常务委员会公示地方性法规案办法](原文/天津市人民代表大会常务委员会公示地方性法规案办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [3](天津市人民代表大会常务委员会公示地方性法规案办法.lean#L11) · [4](天津市人民代表大会常务委员会公示地方性法规案办法.lean#L27) · [第 5 条 · 可选办理方式](条文补录3101.lean#L138) · [第 6 条 · 可选行为记录](条文补录9901.lean#L107) · [第 7 条 · 办理管理主体](条文补录2201.lean#L25) · [第 8 条 · 可选办理方式](条文补录3101.lean#L152) · [第 9 条 · 及时办理](条文补录1201.lean#L182) · [第 10 条 · 办理程度核对](条文补录2501.lean#L104) · [第 11 条 · 并列行为核对](条文补录2301.lean#L110) · [第 12 条 · 何时开始施行](条文补录14204.lean#L233) |
| [天津市人民代表大会常务委员会执法检查办法](原文/天津市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 5 条 · 可选行为记录](条文补录9901.lean#L126) · [第 6 条 · 主体许可行为](条文补录901.lean#L246) · [第 7 条 · 明确事项核对](条文补录3001.lean#L90) · [第 8 条 · 可选决策程序](条文补录3101.lean#L208) · [第 9 条 · 加强工作](条文补录1701.lean#L233) · [第 10 条 · 条件许可行为](条文补录901.lean#L259) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 12 条 · 主体许可行为](条文补录901.lean#L272) · [第 13 条 · 分项义务](条文补录301.lean#L237) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 16 条 · 数量下限](条文补录101.lean#L123) · [第 17 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 18 条 · 清单许可适用](条文补录2001.lean#L27) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 22 条 · 分项义务](条文补录301.lean#L260) · [第 23 条 · 决定审批主体](条文补录2201.lean#L38) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L292) · [第 25 条 · 条件许可行为](条文补录901.lean#L285) · [26](天津市人民代表大会常务委员会执法检查办法.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 28 条 · 可选行为记录](条文补录9901.lean#L145) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 30 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 31 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 32 条 · 可选决策程序](条文补录3101.lean#L236) · [第 33 条 · 条件许可行为](条文补录901.lean#L298) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 35 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 36 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 37 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 38 条 · 何时开始施行](条文补录14204.lean#L278) |
| [天津市人民代表大会常务委员会联系市人民代表大会代表办法](原文/天津市人民代表大会常务委员会联系市人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接负责事项](条文补录801.lean#L146) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 4 条 · 通知告知要求](条文补录2401.lean#L115) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 6 条 · 并列三项任务](条文补录1101.lean#L533) · [第 7 条 · 并列三项任务](条文补录1101.lean#L546) · [第 8 条 · 加强工作](条文补录1701.lean#L246) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [10](天津市人民代表大会常务委员会联系市人民代表大会代表办法.lean#L11) · [第 11 条 · 明示途径核对](条文补录2701.lean#L51) · [第 12 条 · 协助职责核对](条文补录2801.lean#L208) · [第 13 条 · 推动职责核对](条文补录2801.lean#L221) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 何时开始施行](条文补录14204.lean#L295) |
| [天津市人民代表大会常务委员会讨论、决定重大事项的规定](原文/天津市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 7 条 · 决定审批主体](条文补录2201.lean#L51) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 9 条 · 联名路径人数下限](条文补录11001.lean#L13) · [10](天津市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L139) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 14 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 15 条 · 可选决策程序](条文补录3101.lean#L250) · [第 16 条 · 条件义务](条文补录401.lean#L249) · [第 17 条 · 分句条件义务](条文补录601.lean#L183) · [第 18 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 20 条 · 可选行为记录](条文补录9901.lean#L164) · [第 21 条 · 何时开始施行](条文补录14204.lean#L312) |
| [天津市人民代表大会议事规则](原文/天津市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a) | 75 | [第 1 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 6 条 · 决定审批主体](条文补录2201.lean#L64) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 8 条 · 比例下限](条文补录101.lean#L135) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L114) · [第 10 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 11 条 · 公告发布主体](条文补录2201.lean#L77) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L264) · [14](天津市人民代表大会议事规则.lean#L11) · [第 15 条 · 按项核对审议与决定事项](条文补录9301.lean#L131) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 17 条 · 可选行为记录](条文补录9901.lean#L183) · [第 18 条 · 报告报送要求](条文补录2401.lean#L128) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 21 条 · 分句条件义务](条文补录601.lean#L196) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 25 条 · 决定审批主体](条文补录2201.lean#L90) · [第 26 条 · 办理程度核对](条文补录2501.lean#L117) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L209) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 34 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 41 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 42 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 45 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L47) · [第 46 条 · 如实提供](条文补录1201.lean#L208) · [第 47 条 · 数量下限](条文补录101.lean#L148) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 50 条 · 决定审批主体](条文补录2201.lean#L103) · [第 51 条 · 决定审批主体](条文补录2201.lean#L116) · [第 52 条 · 前件和对应事项之事后办理](条文补录19501.lean#L116) · [第 53 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 55 条 · 提请议决的对象和环节](条文补录29201.lean#L44) · [第 56 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 58 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 59 条 · 明示记载内容核对](条文补录3001.lean#L116) · [第 60 条 · 条件义务](条文补录401.lean#L275) · [第 61 条 · 可选事项正反记录核对](条文补录9701.lean#L332) · [第 62 条 · 主体许可行为](条文补录901.lean#L311) · [第 63 条 · 条件义务](条文补录401.lean#L288) · [第 64 条 · 报告报送要求](条文补录2401.lean#L141) · [第 65 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 66 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 67 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 68 条 · 决定审批主体](条文补录2201.lean#L129) · [第 69 条 · 过半数](条文补录101.lean#L159) · [第 70 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 71 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 72 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [73](天津市人民代表大会议事规则.lean#L38) · [第 74 条 · 及时办理](条文补录1201.lean#L221) · [第 75 条 · 何时开始施行](条文补录14204.lean#L329) |
| [天津市企业工资集体协商条例](原文/天津市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 5 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 6 条 · 义务](行为规范001.lean#L86) · [第 7 条 · 条件义务](条文补录401.lean#L301) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 9 条 · 数量下限](条文补录101.lean#L174) · [第 10 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 11 条 · 分项义务](条文补录301.lean#L282) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 13 条 · 义务](行为规范001.lean#L90) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 16 条 · 明示途径核对](条文补录2701.lean#L64) · [第 17 条 · 工作日数余量](条文补录001.lean#L521) · [第 18 条 · 前件和对应事项之事前办理](条文补录19501.lean#L152) · [19](天津市企业工资集体协商条例.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 22 条 · 及时办理](条文补录1201.lean#L234) · [第 23 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 26 条 · 明确事项核对](条文补录3001.lean#L129) · [第 27 条 · 期限余量](数值规则.lean#L106) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L320) · [第 29 条 · 任一情形](条文补录001.lean#L535) · [第 30 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L83) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 32 条 · 可选事项正反记录核对](条文补录9701.lean#L352) · [第 33 条 · 何时开始施行](条文补录14204.lean#L346) |
| [天津市企业职工民主管理条例](原文/天津市企业职工民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 7 条 · 清单权利适用](条文补录2001.lean#L41) · [8](天津市企业职工民主管理条例.lean#L70) · [第 9 条 · 清单权利适用](条文补录2001.lean#L55) · [第 10 条 · 另有规定援引核对](条文补录8001.lean#L56) · [11](天津市企业职工民主管理条例.lean#L11) · [第 12 条 · 通知告知要求](条文补录2401.lean#L154) · [第 13 条 · 条件义务](条文补录401.lean#L314) · [第 14 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L30) · [15](天津市企业职工民主管理条例.lean#L84) · [16](天津市企业职工民主管理条例.lean#L29) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 21 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L101) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 23 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 24 条 · 何时开始施行](条文补录14204.lean#L360) |
| [天津市优化营商环境条例](原文/天津市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8) | 73 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L302) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 各级职责](条文补录701.lean#L274) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 加强工作](条文补录1701.lean#L259) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L157) · [第 12 条 · 实际情况和需要核对](条文补录7401.lean#L71) · [第 13 条 · 各级职责](条文补录701.lean#L287) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 17 条 · 条件义务](条文补录401.lean#L327) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L222) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 20 条 · 分句条件义务](条文补录601.lean#L235) · [第 21 条 · 层级履行核对](条文补录4701.lean#L148) · [第 22 条 · 层级履行核对](条文补录4701.lean#L163) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 并列行为核对](条文补录2301.lean#L138) · [25](天津市优化营商环境条例.lean#L11) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 28 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 29 条 · 加强工作](条文补录1701.lean#L272) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 31 条 · 并列四项任务](条文补录1101.lean#L559) · [第 32 条 · 组织开展活动](条文补录1701.lean#L285) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 35 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 36 条 · 公示材料内容核对](条文补录3001.lean#L142) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 38 条 · 加强工作](条文补录1701.lean#L298) · [第 39 条 · 规定要求核对](条文补录1401.lean#L65) · [第 40 条 · 并列义务](条文补录401.lean#L340) · [第 41 条 · 条件义务](条文补录401.lean#L353) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 47 条 · 配合职责核对](条文补录2801.lean#L273) · [第 48 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 50 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 51 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 52 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 56 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 57 条 · 制度建设动作核对](条文补录7201.lean#L146) · [第 58 条 · 并列六项任务](条文补录1101.lean#L572) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L544) · [第 60 条 · 鼓励事项](条文补录1501.lean#L320) · [第 61 条 · 层级履行核对](条文补录4701.lean#L178) · [第 62 条 · 层级履行核对](条文补录4701.lean#L193) · [第 63 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 64 条 · 制度建立和完善分项核对](条文补录7201.lean#L161) · [第 65 条 · 可选委托、授权及邀请](条文补录3101.lean#L334) · [第 66 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L563) · [第 68 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 69 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 70 条 · 责任转致核对](条文补录3301.lean#L40) · [71](天津市优化营商环境条例.lean#L28) · [第 72 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 73 条 · 何时开始施行](条文补录14204.lean#L374) |
| [天津市住房公积金管理条例](原文/天津市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 义务](行为规范001.lean#L97) · [第 5 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录14815.lean#L10) · [第 7 条 · 分项义务](条文补录301.lean#L335) · [第 8 条 · 分项义务](条文补录301.lean#L357) · [第 9 条 · 职责分工事项](条文补录801.lean#L161) · [第 10 条 · 义务](行为规范001.lean#L101) · [第 11 条 · 主语或事项与履行记录](条文补录14809.lean#L12) · [第 12 条 · 日数余量](条文补录001.lean#L552) · [第 13 条 · 日数余量](条文补录001.lean#L567) · [第 14 条 · 义务](行为规范001.lean#L105) · [第 15 条 · 日数余量](条文补录001.lean#L581) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 18 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 19 条 · 日数余量](条文补录001.lean#L594) · [第 20 条 · 事后履责分支核对](条文补录3701.lean#L180) · [第 21 条 · 义务](行为规范001.lean#L109) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [23](天津市住房公积金管理条例.lean#L68) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 26 条 · 明示承办与办理环节](条文补录14803.lean#L10) · [第 27 条 · 择一事由和适用性核对](条文补录7901.lean#L30) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [29](天津市住房公积金管理条例.lean#L11) · [第 30 条 · 条件许可行为](条文补录901.lean#L324) · [第 31 条 · 制定编制主体](条文补录2201.lean#L142) · [第 32 条 · 期限余量](数值规则.lean#L120) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 36 条 · 经准许或通过后的事项时序](条文补录14825.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L113) · [第 38 条 · 逐年办理](条文补录1201.lean#L247) · [第 39 条 · 公告发布主体](条文补录2201.lean#L155) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L195) · [41](天津市住房公积金管理条例.lean#L38) · [第 42 条 · 日数余量](条文补录001.lean#L608) · [第 43 条 · 两项禁止](条文补录601.lean#L248) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 45 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 46 条 · 并列主体的权利行使](条文补录14821.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L622) · [第 48 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 49 条 · 罚款区间](条文补录001.lean#L635) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 条件许可行为](条文补录901.lean#L337) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 54 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 55 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 56 条 · 处理依据转引核对](条文补录14808.lean#L11) · [第 57 条 · 何时开始施行](条文补录14204.lean#L388) |
| [天津市促进中小企业发展条例](原文/天津市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 加强工作](条文补录1701.lean#L324) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 普遍禁止](条文补录701.lean#L313) · [第 6 条 · 规定要求核对](条文补录1401.lean#L91) · [第 7 条 · 加强工作](条文补录1701.lean#L337) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L86) · [第 9 条 · 并列三项任务](条文补录1101.lean#L585) · [第 10 条 · 并列三项任务](条文补录1101.lean#L598) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L162) · [13](天津市促进中小企业发展条例.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 15 条 · 为字限定与同案行为核对](条文补录8101.lean#L71) · [第 16 条 · 并列义务](条文补录401.lean#L457) · [第 17 条 · 及时办理](条文补录1201.lean#L273) · [第 18 条 · 并列两项任务](条文补录1101.lean#L611) · [第 19 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 20 条 · 两项措施逐项核对](条文补录10401.lean#L601) · [第 21 条 · 组织开展活动](条文补录1701.lean#L350) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 23 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 27 条 · 可选办理方式](条文补录3101.lean#L348) · [第 28 条 · 条件许可行为](条文补录901.lean#L376) · [第 29 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L373) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 31 条 · 支持职责核对](条文补录2801.lean#L286) · [第 32 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 33 条 · 并列三项任务](条文补录1101.lean#L624) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 37 条 · 健全或完善事项](条文补录1601.lean#L233) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 39 条 · 两项措施逐项核对](条文补录10401.lean#L620) · [第 40 条 · 会同办理](条文补录1201.lean#L286) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 43 条 · 推进职责核对](条文补录2801.lean#L299) · [第 44 条 · 并列义务](条文补录401.lean#L470) · [第 45 条 · 两项政策用词核对](条文补录6401.lean#L105) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 47 条 · 会同办理](条文补录1201.lean#L299) · [第 48 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [第 49 条 · 普遍禁止](条文补录701.lean#L326) · [50](天津市促进中小企业发展条例.lean#L26) · [第 51 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 53 条 · 何时开始施行](条文补录14204.lean#L430) |
| [天津市促进商业发展若干规定](原文/天津市促进商业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 3 条 · 加强工作](条文补录1701.lean#L376) · [第 4 条 · 职责分工事项](条文补录801.lean#L221) · [第 5 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [8](天津市促进商业发展若干规定.lean#L11) · [第 9 条 · 规划方案核对](条文补录1401.lean#L104) · [第 10 条 · 并列行为核对](条文补录2301.lean#L166) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L677) · [第 15 条 · 鼓励事项](条文补录1501.lean#L348) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L696) · [第 17 条 · 并列三项任务](条文补录1101.lean#L650) · [第 18 条 · 职责分工事项](条文补录801.lean#L236) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L372) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 21 条 · 为字限定与同案行为核对](条文补录8101.lean#L101) · [第 22 条 · 并列四项任务](条文补录1101.lean#L663) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 24 条 · 鼓励事项](条文补录1501.lean#L362) · [第 25 条 · 鼓励事项](条文补录1501.lean#L376) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 30 条 · 制度建设动作核对](条文补录7201.lean#L176) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 32 条 · 各级职责](条文补录701.lean#L339) · [第 33 条 · 主体权利行使](条文补录901.lean#L389) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 35 条 · 何时开始施行](条文补录23801.lean#L14) |
| [天津市促进大数据发展应用条例](原文/天津市促进大数据发展应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 6 条 · 义务](行为规范001.lean#L261) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 11 条 · 义务](行为规范001.lean#L265) · [第 12 条 · 义务](行为规范001.lean#L269) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 14 条 · 义务](行为规范001.lean#L273) · [15](天津市促进大数据发展应用条例.lean#L11) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 17 条 · 工作日数余量](条文补录001.lean#L813) · [18](天津市促进大数据发展应用条例.lean#L25) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 20 条 · 义务](行为规范001.lean#L277) · [第 21 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 22 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L30) · [第 23 条 · 期限余量](数值规则.lean#L163) · [第 24 条 · 义务](行为规范001.lean#L281) · [第 25 条 · 层级履行核对](条文补录4701.lean#L208) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 29 条 · 条件许可行为](条文补录901.lean#L402) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 31 条 · 义务](行为规范001.lean#L285) · [第 32 条 · 义务](行为规范001.lean#L289) · [第 33 条 · 义务](行为规范001.lean#L293) · [第 34 条 · 义务](行为规范001.lean#L297) · [第 35 条 · 义务](行为规范001.lean#L301) · [第 36 条 · 义务](行为规范001.lean#L305) · [第 37 条 · 义务](行为规范001.lean#L309) · [第 38 条 · 义务](行为规范001.lean#L313) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 40 条 · 义务](行为规范001.lean#L317) · [第 41 条 · 义务](行为规范001.lean#L321) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L247) · [第 43 条 · 并列两项任务](条文补录1101.lean#L676) · [第 44 条 · 鼓励事项](条文补录1501.lean#L404) · [第 45 条 · 义务](行为规范001.lean#L325) · [第 46 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 47 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 48 条 · 义务](行为规范001.lean#L329) · [第 49 条 · 义务](行为规范001.lean#L333) · [第 50 条 · 并列三项任务](条文补录1101.lean#L689) · [第 51 条 · 工作措施与目标分列核对](条文补录10401.lean#L715) · [第 52 条 · 限期指令核对](条文补录2601.lean#L12) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 54 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 56 条 · 按参照援引核对办理](条文补录9401.lean#L164) · [第 57 条 · 何时开始施行](条文补录001.lean#L827) |
| [天津市促进天开高教科创园发展条例](原文/天津市促进天开高教科创园发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L403) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 6 条 · 并列三项任务](条文补录1101.lean#L702) · [第 7 条 · 并列两项任务](条文补录1101.lean#L715) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 10 条 · 鼓励事项](条文补录1501.lean#L418) · [第 11 条 · 鼓励事项](条文补录1501.lean#L432) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L734) · [13](天津市促进天开高教科创园发展条例.lean#L40) · [第 14 条 · 并列三项任务](条文补录1101.lean#L728) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L753) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L727) · [18](天津市促进天开高教科创园发展条例.lean#L54) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L772) · [第 20 条 · 支持事项](条文补录1501.lean#L446) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L791) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L755) · [26](天津市促进天开高教科创园发展条例.lean#L11) · [第 27 条 · 支持事项](条文补录1501.lean#L460) · [第 28 条 · 支持事项](条文补录1501.lean#L474) · [第 29 条 · 条件许可行为](条文补录901.lean#L415) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 31 条 · 并列三项任务](条文补录1101.lean#L741) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 34 条 · 主体许可行为](条文补录901.lean#L428) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 37 条 · 支持事项](条文补录1501.lean#L488) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 47 条 · 并列两项任务](条文补录1101.lean#L754) · [第 48 条 · 支持事项](条文补录1501.lean#L502) · [第 49 条 · 并列两项任务](条文补录1101.lean#L767) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 52 条 · 支持事项](条文补录1501.lean#L516) · [第 53 条 · 何时开始施行](条文补录14204.lean#L444) |
| [天津市促进智能制造发展条例](原文/天津市促进智能制造发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298) | 37 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L419) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L389) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [6](天津市促进智能制造发展条例.lean#L11) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 8 条 · 层级履行核对](条文补录4701.lean#L223) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 10 条 · 并列六项任务](条文补录1101.lean#L780) · [第 11 条 · 明示途径核对](条文补录2701.lean#L116) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 14 条 · 并列三项任务](条文补录1101.lean#L793) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L810) · [第 17 条 · 并列三项任务](条文补录1101.lean#L806) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L829) · [第 22 条 · 并列两项任务](条文补录1101.lean#L819) · [第 23 条 · 并列三项任务](条文补录1101.lean#L832) · [第 24 条 · 加强工作](条文补录1701.lean#L402) · [第 25 条 · 并列六项任务](条文补录1101.lean#L845) · [第 26 条 · 鼓励事项](条文补录1501.lean#L530) · [第 27 条 · 并列两项任务](条文补录1101.lean#L858) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 29 条 · 按项核对政策支持](条文补录9301.lean#L165) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 31 条 · 鼓励事项](条文补录1501.lean#L544) · [第 32 条 · 支持事项](条文补录1501.lean#L558) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 34 条 · 办理程度核对](条文补录2501.lean#L260) · [第 35 条 · 层级履行核对](条文补录4701.lean#L238) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 37 条 · 何时开始施行](条文补录14204.lean#L461) |
| [天津市促进海水淡化产业发展若干规定](原文/天津市促进海水淡化产业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 并列两项任务](条文补录1101.lean#L884) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 8 条 · 加强工作](条文补录1701.lean#L441) · [第 9 条 · 并列两项任务](条文补录1101.lean#L897) · [第 10 条 · 鼓励支持职责核对](条文补录2801.lean#L364) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 12 条 · 明示途径核对](条文补录2701.lean#L142) · [13](天津市促进海水淡化产业发展若干规定.lean#L11) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L848) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 22 条 · 何时开始施行](条文补录14204.lean#L475) |
| [天津市促进科技成果转化条例](原文/天津市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14206.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L379) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 7 条 · 义务](行为规范001.lean#L383) · [第 8 条 · 义务](行为规范001.lean#L387) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 10 条 · 支持事项](条文补录1501.lean#L600) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 12 条 · 并列三项任务](条文补录1101.lean#L910) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 14 条 · 鼓励事项](条文补录1501.lean#L614) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L298) · [第 17 条 · 阶段禁止](条文补录501.lean#L93) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 20 条 · 可选行为记录](条文补录9901.lean#L202) · [第 21 条 · 数量下限](条文补录101.lean#L237) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [25](天津市促进科技成果转化条例.lean#L11) · [第 26 条 · 公示公开要求](条文补录2401.lean#L167) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [28](天津市促进科技成果转化条例.lean#L26) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L867) · [第 30 条 · 任一情形](条文补录001.lean#L853) · [第 31 条 · 支持事项](条文补录1501.lean#L628) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L376) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 35 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L886) · [第 37 条 · 鼓励和支持措施的记录](条文补录21101.lean#L126) · [第 38 条 · 工作措施与目标分列核对](条文补录14820.lean#L12) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 40 条 · 支持事项](条文补录1501.lean#L642) · [第 41 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 42 条 · 禁止行为](条文补录001.lean#L871) · [第 43 条 · 条件义务](条文补录401.lean#L496) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 45 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 46 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 48 条 · 处分对象及认定核对](条文补录14808.lean#L29) · [第 49 条 · 何时开始施行](条文补录14204.lean#L489) |
| [天津市促进精神文明建设条例](原文/天津市促进精神文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L497) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 6 条 · 清单职责适用](条文补录2001.lean#L83) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L352) · [第 8 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 10 条 · 并列四项任务](条文补录1101.lean#L923) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 12 条 · 并列两项任务](条文补录1101.lean#L936) · [第 13 条 · 明示主体的整句履行义务](条文补录15004.lean#L28) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 16 条 · 并列三项任务](条文补录1101.lean#L949) · [第 17 条 · 加强工作](条文补录1701.lean#L454) · [第 18 条 · 加强工作](条文补录1701.lean#L467) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L905) · [第 20 条 · 加强工作](条文补录1701.lean#L480) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 22 条 · 并列两项任务](条文补录1101.lean#L962) · [第 23 条 · 并列三项任务](条文补录1101.lean#L975) · [第 24 条 · 并列四项任务](条文补录1101.lean#L988) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 26 条 · 制定文件](条文补录1601.lean#L337) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [29](天津市促进精神文明建设条例.lean#L46) · [第 30 条 · 结合特定情况办理](条文补录1801.lean#L233) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 33 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 35 条 · 制定文件](条文补录1601.lean#L350) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 37 条 · 村居委员会职责](条文补录701.lean#L365) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 39 条 · 机构身份与应办事项记录](条文补录14816.lean#L10) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 42 条 · 规定要求核对](条文补录1401.lean#L156) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 44 条 · 同句分段核对可选行为与权利](条文补录14818.lean#L12) · [第 45 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 46 条 · 并列行为核对](条文补录2301.lean#L180) · [47](天津市促进精神文明建设条例.lean#L11) · [第 48 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 49 条 · 指定主体实际经办的核对](条文补录14815.lean#L44) · [第 50 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 53 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 54 条 · 何时开始施行](条文补录14204.lean#L503) |
| [天津市全民健身条例](原文/天津市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L513) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 5 条 · 职责分工事项](条文补录801.lean#L296) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L259) · [第 7 条 · 鼓励事项](条文补录1501.lean#L656) · [第 8 条 · 加强工作](条文补录1701.lean#L493) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L267) · [第 11 条 · 组织开展活动](条文补录1701.lean#L506) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L378) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 14 条 · 村居委员会职责](条文补录701.lean#L391) · [第 15 条 · 鼓励事项](条文补录1501.lean#L670) · [第 16 条 · 支持事项](条文补录1501.lean#L684) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L924) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 19 条 · 数量下限](条文补录101.lean#L248) · [第 20 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 21 条 · 组织活动](条文补录1701.lean#L519) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 25 条 · 两项禁止](条文补录601.lean#L352) · [第 26 条 · 并列三项任务](条文补录1101.lean#L1014) · [27](天津市全民健身条例.lean#L11) · [第 28 条 · 征求职责核对](条文补录2801.lean#L390) · [第 29 条 · 办理程度核对](条文补录2501.lean#L312) · [30](天津市全民健身条例.lean#L37) · [第 31 条 · 条件义务](条文补录401.lean#L509) · [第 32 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 鼓励事项](条文补录1501.lean#L712) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 35 条 · 会同办理](条文补录1201.lean#L325) · [第 36 条 · 并列义务](条文补录401.lean#L522) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 41 条 · 可选办理方式](条文补录3101.lean#L390) · [第 42 条 · 两项措施逐项核对](条文补录10401.lean#L943) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 46 条 · 鼓励事项](条文补录1501.lean#L726) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 50 条 · 何时开始施行](条文补录14204.lean#L517) |
| [天津市公共交通治安管理条例](原文/天津市公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a) | 25 | [1](天津市公共交通治安管理条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 职责分工事项](条文补录801.lean#L311) · [4](天津市公共交通治安管理条例.lean#L25) · [第 5 条 · 日数余量](条文补录001.lean#L904) · [第 6 条 · 义务](行为规范001.lean#L437) · [7](天津市公共交通治安管理条例.lean#L35) · [第 8 条 · 分项义务](条文补录301.lean#L545) · [9](天津市公共交通治安管理条例.lean#L111) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L143) · [11](天津市公共交通治安管理条例.lean#L49) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 13 条 · 条件义务](条文补录401.lean#L548) · [14](天津市公共交通治安管理条例.lean#L59) · [第 15 条 · 分项义务](条文补录301.lean#L565) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 17 条 · 罚款区间](条文补录001.lean#L918) · [第 18 条 · 罚款区间](条文补录001.lean#L932) · [第 19 条 · 罚款区间](数值规则.lean#L177) · [第 20 条 · 罚款上限](条文补录101.lean#L261) · [21](天津市公共交通治安管理条例.lean#L78) · [第 22 条 · 条件许可行为](条文补录901.lean#L467) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 24 条 · 定义的列明主体择一核对](条文补录7301.lean#L26) · [25](天津市公共交通治安管理条例.lean#L89) |
| [天津市公共文化服务保障与促进条例](原文/天津市公共文化服务保障与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 5 条 · 并列行为核对](条文补录2301.lean#L194) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 7 条 · 直接负责事项](条文补录801.lean#L326) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L403) · [第 9 条 · 各级职责](条文补录701.lean#L404) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L981) · [第 11 条 · 公示公开要求](条文补录2401.lean#L180) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 13 条 · 村居委员会职责](条文补录701.lean#L417) · [第 14 条 · 规划方案核对](条文补录1401.lean#L182) · [第 15 条 · 并列行为核对](条文补录2301.lean#L208) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 17 条 · 各级职责](条文补录701.lean#L430) · [第 18 条 · 并列三项任务](条文补录1101.lean#L1053) · [第 19 条 · 鼓励事项](条文补录1501.lean#L824) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L1000) · [第 21 条 · 会同办理](条文补录1201.lean#L338) · [第 22 条 · 直接负责事项](条文补录801.lean#L341) · [第 23 条 · 各级职责](条文补录701.lean#L443) · [第 24 条 · 条件权利行使](条文补录901.lean#L480) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [第 26 条 · 条件义务](条文补录401.lean#L561) · [第 27 条 · 公示公开要求](条文补录2401.lean#L193) · [第 28 条 · 条件义务](条文补录401.lean#L574) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1066) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 33 条 · 各级职责](条文补录701.lean#L456) · [第 34 条 · 各级职责](条文补录701.lean#L469) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L852) · [第 36 条 · 普遍禁止](条文补录701.lean#L482) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 38 条 · 层级履行核对](条文补录4701.lean#L253) · [第 39 条 · 村居委员会职责](条文补录701.lean#L495) · [第 40 条 · 周期办理](条文补录1201.lean#L351) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 44 条 · 依规办理核对](条文补录3801.lean#L96) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 48 条 · 两项措施逐项核对](条文补录10401.lean#L1019) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L866) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 51 条 · 并列四项任务](条文补录1101.lean#L1092) · [52](天津市公共文化服务保障与促进条例.lean#L11) · [第 53 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 54 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 55 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 58 条 · 何时开始施行](条文补录14204.lean#L531) |
| [天津市公共消防设施管理条例](原文/天津市公共消防设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6) | 42 | [1](天津市公共消防设施管理条例.lean#L11) · [2](天津市公共消防设施管理条例.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L444) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [7](天津市公共消防设施管理条例.lean#L40) · [8](天津市公共消防设施管理条例.lean#L50) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1245) · [10](天津市公共消防设施管理条例.lean#L65) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 12 条 · 义务](行为规范001.lean#L448) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L377) · [第 15 条 · 加强工作](条文补录1701.lean#L532) · [第 16 条 · 义务](行为规范001.lean#L452) · [第 17 条 · 义务](行为规范001.lean#L456) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 20 条 · 工作日数余量](条文补录001.lean#L945) · [第 21 条 · 直接负责事项](条文补录801.lean#L356) · [第 22 条 · 义务](行为规范001.lean#L460) · [第 23 条 · 办理管理主体](条文补录2201.lean#L233) · [第 24 条 · 分句条件义务](条文补录601.lean#L391) · [第 25 条 · 规定要求核对](条文补录1401.lean#L195) · [第 26 条 · 义务](行为规范001.lean#L464) · [第 27 条 · 义务](行为规范001.lean#L468) · [第 28 条 · 组织实施主体](条文补录2201.lean#L246) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L404) · [30](天津市公共消防设施管理条例.lean#L79) · [31](天津市公共消防设施管理条例.lean#L91) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [33](天津市公共消防设施管理条例.lean#L107) · [第 34 条 · 鼓励事项](条文补录1501.lean#L880) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 36 条 · 条件义务](条文补录401.lean#L587) · [37](天津市公共消防设施管理条例.lean#L120) · [38](天津市公共消防设施管理条例.lean#L130) · [第 39 条 · 罚款区间](数值规则.lean#L190) · [第 40 条 · 法律法规转致](条文补录1001.lean#L338) · [41](天津市公共消防设施管理条例.lean#L140) · [第 42 条 · 何时开始施行](条文补录001.lean#L959) |
| [天津市公安机关警务辅助人员管理条例](原文/天津市公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34) | 29 | [1](天津市公安机关警务辅助人员管理条例.lean#L11) · [2](天津市公安机关警务辅助人员管理条例.lean#L24) · [3](天津市公安机关警务辅助人员管理条例.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L501) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范001.lean#L505) · [第 7 条 · 义务](行为规范001.lean#L509) · [第 8 条 · 全部条件](条文补录001.lean#L1037) · [9](天津市公安机关警务辅助人员管理条例.lean#L50) · [第 10 条 · 任一情形](条文补录001.lean#L1056) · [11](天津市公安机关警务辅助人员管理条例.lean#L60) · [12](天津市公安机关警务辅助人员管理条例.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L513) · [第 14 条 · 义务](行为规范001.lean#L517) · [15](天津市公安机关警务辅助人员管理条例.lean#L86) · [16](天津市公安机关警务辅助人员管理条例.lean#L207) · [第 17 条 · 任一情形](条文补录001.lean#L1073) · [18](天津市公安机关警务辅助人员管理条例.lean#L96) · [19](天津市公安机关警务辅助人员管理条例.lean#L107) · [20](天津市公安机关警务辅助人员管理条例.lean#L118) · [第 21 条 · 分项义务](条文补录301.lean#L642) · [22](天津市公安机关警务辅助人员管理条例.lean#L142) · [第 23 条 · 义务](行为规范001.lean#L521) · [24](天津市公安机关警务辅助人员管理条例.lean#L155) · [25](天津市公安机关警务辅助人员管理条例.lean#L165) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L377) · [27](天津市公安机关警务辅助人员管理条例.lean#L176) · [第 28 条 · 责任转致核对](条文补录3301.lean#L96) · [29](天津市公安机关警务辅助人员管理条例.lean#L186) |
| [天津市养犬管理条例](原文/天津市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L454) · [第 5 条 · 村居委员会职责](条文补录701.lean#L508) · [第 6 条 · 可选行为记录](条文补录9901.lean#L221) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 8 条 · 全部条件](条文补录001.lean#L1105) · [第 9 条 · 全部条件](条文补录001.lean#L1121) · [10](天津市养犬管理条例.lean#L11) · [第 11 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 12 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 13 条 · 日数余量](条文补录001.lean#L1137) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L246) · [15](天津市养犬管理条例.lean#L45) · [16](天津市养犬管理条例.lean#L100) · [第 17 条 · 日数余量](条文补录001.lean#L1152) · [第 18 条 · 层级权限核对](条文补录4701.lean#L268) · [19](天津市养犬管理条例.lean#L63) · [第 20 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L137) · [第 21 条 · 期限余量](数值规则.lean#L248) · [22](天津市养犬管理条例.lean#L114) · [第 23 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L30) · [第 24 条 · 阶段义务](条文补录501.lean#L158) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 26 条 · 罚款区间](条文补录001.lean#L1168) · [第 27 条 · 罚款区间](条文补录001.lean#L1181) · [第 28 条 · 罚款区间](条文补录001.lean#L1195) · [第 29 条 · 罚款区间](条文补录001.lean#L1208) · [第 30 条 · 罚款区间](条文补录001.lean#L1221) · [第 31 条 · 罚款区间](条文补录001.lean#L1235) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 34 条 · 何时开始施行](条文补录14204.lean#L587) |
| [天津市养老服务促进条例](原文/天津市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L682) · [第 3 条 · 适应关系核对](条文补录2701.lean#L207) · [第 4 条 · 义务](行为规范001.lean#L559) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 7 条 · 村居委员会职责](条文补录701.lean#L521) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 10 条 · 义务](行为规范001.lean#L563) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L292) · [第 12 条 · 分句条件义务](条文补录601.lean#L521) · [第 13 条 · 义务](行为规范001.lean#L567) · [第 14 条 · 并列行为核对](条文补录2301.lean#L264) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 16 条 · 义务](行为规范001.lean#L571) · [第 17 条 · 义务](行为规范001.lean#L575) · [第 18 条 · 义务](行为规范001.lean#L579) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L534) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 22 条 · 支持事项](条文补录1501.lean#L922) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L936) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L583) · [第 26 条 · 登记备案要求](条文补录2401.lean#L206) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 28 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L950) · [第 30 条 · 义务](行为规范001.lean#L587) · [第 31 条 · 公示公开要求](条文补录2401.lean#L219) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 33 条 · 义务](行为规范001.lean#L591) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 35 条 · 义务](行为规范001.lean#L595) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 37 条 · 加强工作](条文补录1701.lean#L545) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L964) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L1038) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 41 条 · 义务](行为规范001.lean#L599) · [第 42 条 · 条件许可行为](条文补录901.lean#L519) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 44 条 · 义务](行为规范001.lean#L603) · [45](天津市养老服务促进条例.lean#L11) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 47 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1315) · [49](天津市养老服务促进条例.lean#L25) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 51 条 · 责令事项核对](条文补录2601.lean#L26) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 53 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 54 条 · 何时开始施行](条文补录001.lean#L1248) |
| [天津市农村集体资产管理条例](原文/天津市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L715) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 7 条 · 直接禁止行为](条文补录14827.lean#L13) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 9 条 · 分项义务](条文补录301.lean#L736) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 11 条 · 任一情形](条文补录001.lean#L1315) · [第 12 条 · 义务](行为规范001.lean#L673) · [第 13 条 · 义务](行为规范001.lean#L677) · [第 14 条 · 义务](行为规范001.lean#L681) · [第 15 条 · 列举情形之一](条文补录301.lean#L759) · [第 16 条 · 义务](行为规范001.lean#L685) · [17](天津市农村集体资产管理条例.lean#L11) · [第 18 条 · 分项义务](条文补录301.lean#L779) · [第 19 条 · 义务](行为规范001.lean#L689) · [第 20 条 · 阶段义务](条文补录501.lean#L171) · [第 21 条 · 期限余量](数值规则.lean#L274) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 23 条 · 同版引款前件](条文补录10201.lean#L48) · [第 24 条 · 罚款上限](条文补录101.lean#L350) · [第 25 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 29 条 · 何时开始施行](条文补录14204.lean#L618) |
| [天津市农民专业合作社促进条例](原文/天津市农民专业合作社促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [2](天津市农民专业合作社促进条例.lean#L73) · [第 3 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L114) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [9](天津市农民专业合作社促进条例.lean#L11) · [第 10 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L216) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L228) · [14](天津市农民专业合作社促进条例.lean#L40) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 17 条 · 并列行为核对](条文补录2301.lean#L292) · [第 18 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 20 条 · 主体许可行为](条文补录901.lean#L532) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 24 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L404) · [27](天津市农民专业合作社促进条例.lean#L87) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L327) · [第 30 条 · 行动优先性核对](条文补录2501.lean#L351) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L1076) · [第 33 条 · 会同办理](条文补录1201.lean#L442) · [第 34 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 38 条 · 两项禁止](条文补录601.lean#L560) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 40 条 · 何时开始施行](条文补录14204.lean#L635) |
| [天津市农药管理条例](原文/天津市农药管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b) | 52 | [1](天津市农药管理条例.lean#L11) · [2](天津市农药管理条例.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L711) · [4](天津市农药管理条例.lean#L36) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范001.lean#L715) · [7](天津市农药管理条例.lean#L46) · [8](天津市农药管理条例.lean#L60) · [9](天津市农药管理条例.lean#L74) · [第 10 条 · 工作日数余量](条文补录001.lean#L1334) · [第 11 条 · 分句条件义务](条文补录601.lean#L573) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 13 条 · 义务](行为规范001.lean#L719) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 15 条 · 义务](行为规范001.lean#L723) · [第 16 条 · 规定要求核对](条文补录1401.lean#L312) · [第 17 条 · 阶段义务](条文补录501.lean#L197) · [第 18 条 · 全部条件](条文补录001.lean#L1347) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 20 条 · 周期办理](条文补录1201.lean#L455) · [21](天津市农药管理条例.lean#L90) · [第 22 条 · 义务](行为规范001.lean#L727) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [24](天津市农药管理条例.lean#L113) · [第 25 条 · 义务](行为规范001.lean#L731) · [26](天津市农药管理条例.lean#L124) · [27](天津市农药管理条例.lean#L138) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L571) · [29](天津市农药管理条例.lean#L148) · [30](天津市农药管理条例.lean#L163) · [31](天津市农药管理条例.lean#L173) · [第 32 条 · 立即办理](条文补录1201.lean#L468) · [第 33 条 · 义务](行为规范001.lean#L735) · [第 34 条 · 义务](行为规范001.lean#L739) · [35](天津市农药管理条例.lean#L184) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L481) · [37](天津市农药管理条例.lean#L198) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 39 条 · 义务](行为规范001.lean#L743) · [第 40 条 · 罚款区间](数值规则.lean#L305) · [第 41 条 · 罚款区间](条文补录001.lean#L1365) · [第 42 条 · 罚款区间](条文补录001.lean#L1378) · [43](天津市农药管理条例.lean#L208) · [第 44 条 · 罚款区间](条文补录001.lean#L1391) · [45](天津市农药管理条例.lean#L218) · [第 46 条 · 罚款区间](条文补录001.lean#L1404) · [第 47 条 · 罚款区间](条文补录001.lean#L1417) · [第 48 条 · 罚款区间](条文补录001.lean#L1430) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L507) · [50](天津市农药管理条例.lean#L228) · [51](天津市农药管理条例.lean#L247) · [52](天津市农药管理条例.lean#L258) |
| [天津市制定规章设定罚款限额规定](原文/天津市制定规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87) | 5 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [2](天津市制定规章设定罚款限额规定.lean#L11) · [第 3 条 · 单独分句中的选择办理](条文补录16401.lean#L137) · [第 4 条 · 条件义务](条文补录401.lean#L743) · [第 5 条 · 何时开始施行](条文补录14204.lean#L677) |
| [天津市动物防疫条例](原文/天津市动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580) | 75 | [1](天津市动物防疫条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L799) · [3](天津市动物防疫条例.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L761) · [5](天津市动物防疫条例.lean#L41) · [6](天津市动物防疫条例.lean#L57) · [7](天津市动物防疫条例.lean#L73) · [8](天津市动物防疫条例.lean#L90) · [9](天津市动物防疫条例.lean#L106) · [10](天津市动物防疫条例.lean#L121) · [11](天津市动物防疫条例.lean#L136) · [第 12 条 · 义务](行为规范001.lean#L765) · [13](天津市动物防疫条例.lean#L154) · [14](天津市动物防疫条例.lean#L170) · [15](天津市动物防疫条例.lean#L187) · [16](天津市动物防疫条例.lean#L204) · [17](天津市动物防疫条例.lean#L220) · [18](天津市动物防疫条例.lean#L235) · [19](天津市动物防疫条例.lean#L257) · [第 20 条 · 义务](行为规范001.lean#L769) · [第 21 条 · 义务](行为规范001.lean#L773) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [23](天津市动物防疫条例.lean#L274) · [第 24 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 条件义务](条文补录401.lean#L769) · [26](天津市动物防疫条例.lean#L289) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 28 条 · 义务](行为规范001.lean#L777) · [第 29 条 · 阶段义务](条文补录501.lean#L223) · [第 30 条 · 义务](行为规范001.lean#L781) · [第 31 条 · 义务](行为规范001.lean#L785) · [32](天津市动物防疫条例.lean#L308) · [33](天津市动物防疫条例.lean#L323) · [34](天津市动物防疫条例.lean#L339) · [第 35 条 · 禁止](行为规范001.lean#L789) · [36](天津市动物防疫条例.lean#L355) · [第 37 条 · 义务](行为规范001.lean#L793) · [第 38 条 · 阶段义务](条文补录501.lean#L236) · [39](天津市动物防疫条例.lean#L371) · [40](天津市动物防疫条例.lean#L386) · [41](天津市动物防疫条例.lean#L401) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 43 条 · 依指定依据办理](条文补录1201.lean#L507) · [44](天津市动物防疫条例.lean#L416) · [45](天津市动物防疫条例.lean#L431) · [第 46 条 · 普遍禁止](条文补录701.lean#L560) · [第 47 条 · 义务](行为规范001.lean#L797) · [48](天津市动物防疫条例.lean#L446) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [50](天津市动物防疫条例.lean#L462) · [51](天津市动物防疫条例.lean#L481) · [第 52 条 · 义务](行为规范001.lean#L801) · [53](天津市动物防疫条例.lean#L496) · [54](天津市动物防疫条例.lean#L517) · [第 55 条 · 义务](行为规范001.lean#L805) · [56](天津市动物防疫条例.lean#L532) · [第 57 条 · 义务](行为规范001.lean#L809) · [第 58 条 · 会同办理事项与权限核对](条文补录9801.lean#L138) · [第 59 条 · 单项政策用词核对](条文补录6401.lean#L143) · [60](天津市动物防疫条例.lean#L547) · [61](天津市动物防疫条例.lean#L562) · [62](天津市动物防疫条例.lean#L581) · [63](天津市动物防疫条例.lean#L600) · [64](天津市动物防疫条例.lean#L619) · [第 65 条 · 罚款区间](条文补录001.lean#L1460) · [第 66 条 · 罚款区间](条文补录001.lean#L1473) · [第 67 条 · 罚款区间](条文补录001.lean#L1487) · [第 68 条 · 罚款区间](数值规则.lean#L336) · [第 69 条 · 罚款区间](条文补录001.lean#L1501) · [第 70 条 · 罚款区间](条文补录001.lean#L1514) · [第 71 条 · 罚款区间](条文补录001.lean#L1528) · [第 72 条 · 罚款区间](条文补录001.lean#L1541) · [第 73 条 · 罚款区间](条文补录001.lean#L1561) · [第 74 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 75 条 · 何时开始施行](条文补录001.lean#L1579) |
| [天津市区人民代表大会常务委员会街道工作委员会工作条例](原文/天津市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 分项义务](条文补录301.lean#L852) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [8](天津市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 9 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L455) · [11](天津市区人民代表大会常务委员会街道工作委员会工作条例.lean#L30) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L460) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L206) · [第 15 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L474) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L364) · [第 18 条 · 阶段义务](条文补录501.lean#L262) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 20 条 · 加强工作](条文补录1701.lean#L571) · [第 21 条 · 将字限定与同案行为核对](条文补录8101.lean#L146) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 23 条 · 加强工作](条文补录1701.lean#L584) · [第 24 条 · 何时开始施行](条文补录14204.lean#L708) |
| [天津市区级以下人民代表大会代表选举实施细则](原文/天津市区级以下人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d) | 64 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L164) · [第 3 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 4 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 6 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 8 条 · 条件义务](条文补录401.lean#L782) · [第 9 条 · 及时办理](条文补录1201.lean#L533) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 11 条 · 可选行为记录](条文补录9901.lean#L278) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 13 条 · 适用语境与选择办理](条文补录13801.lean#L215) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 15 条 · 数量上限](条文补录101.lean#L361) · [第 16 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 17 条 · 日数余量](条文补录001.lean#L1683) · [第 18 条 · 制定编制主体](条文补录2201.lean#L285) · [第 19 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [20](天津市区级以下人民代表大会代表选举实施细则.lean#L11) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 22 条 · 可选行为记录](条文补录9901.lean#L297) · [第 23 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L164) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 25 条 · 剥夺政治权利与两项选举权能](条文补录33001.lean#L9) · [第 26 条 · 明列事项的承办核对](条文补录15001.lean#L12) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L54) · [28](天津市区级以下人民代表大会代表选举实施细则.lean#L81) · [第 29 条 · 可选行为记录](条文补录9901.lean#L316) · [第 30 条 · 前件和对应事项之事后办理](条文补录19501.lean#L224) · [第 31 条 · 期限余量](数值规则.lean#L362) · [32](天津市区级以下人民代表大会代表选举实施细则.lean#L94) · [第 33 条 · 阶段义务](条文补录501.lean#L275) · [第 34 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 35 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [36](天津市区级以下人民代表大会代表选举实施细则.lean#L30) · [37](天津市区级以下人民代表大会代表选举实施细则.lean#L46) · [第 38 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [39](天津市区级以下人民代表大会代表选举实施细则.lean#L107) · [第 40 条 · 组织职责核对](条文补录2801.lean#L468) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L286) · [43](天津市区级以下人民代表大会代表选举实施细则.lean#L120) · [第 44 条 · 清单义务适用](条文补录2001.lean#L139) · [第 45 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 47 条 · 数量上限](条文补录101.lean#L375) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 49 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 50 条 · 投出票数与投票人数的上界](条文补录21801.lean#L8) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 52 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 53 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 54 条 · 所列节点之后的承办核对](条文补录10601.lean#L114) · [55](天津市区级以下人民代表大会代表选举实施细则.lean#L133) · [第 56 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 58 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 59 条 · 投票表决方式与适用事项](条文补录23101.lean#L27) · [60](天津市区级以下人民代表大会代表选举实施细则.lean#L146) · [第 61 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 62 条 · 完整前件与适用依据分支](条文补录14202.lean#L11) · [第 63 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 64 条 · 何时开始施行](条文补录18101.lean#L14) |
| [天津市医疗纠纷处置条例](原文/天津市医疗纠纷处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe) | 40 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 6 条 · 义务](行为规范001.lean#L823) · [第 7 条 · 配合职责核对](条文补录2801.lean#L481) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 9 条 · 规定要求核对](条文补录1401.lean#L325) · [第 10 条 · 主体许可行为](条文补录901.lean#L558) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 13 条 · 义务](行为规范001.lean#L827) · [第 14 条 · 义务](行为规范001.lean#L831) · [第 15 条 · 数量上限](条文补录101.lean#L387) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 18 条 · 前件合读与选择办理](条文补录15301.lean#L839) · [第 19 条 · 期限余量](数值规则.lean#L375) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 21 条 · 分项义务](条文补录301.lean#L874) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 23 条 · 主体许可行为](条文补录901.lean#L571) · [第 24 条 · 工作日数余量](条文补录001.lean#L1697) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 26 条 · 如实提供](条文补录1201.lean#L546) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 28 条 · 义务](行为规范001.lean#L835) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [30](天津市医疗纠纷处置条例.lean#L11) · [第 31 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 32 条 · 义务](行为规范001.lean#L839) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 34 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 35 条 · 任一情形](条文补录001.lean#L1710) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 37 条 · 责令事项核对](条文补录2601.lean#L54) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 39 条 · 前件合读与选择办理](条文补录15301.lean#L893) · [第 40 条 · 何时开始施行](条文补录14401.lean#L45) |
| [天津市医院安全秩序管理条例](原文/天津市医院安全秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7) | 29 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 5 条 · 分项义务](条文补录301.lean#L892) · [第 6 条 · 分项义务](条文补录301.lean#L912) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L233) · [11](天津市医院安全秩序管理条例.lean#L37) · [第 12 条 · 及时办理](条文补录1201.lean#L559) · [第 13 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 14 条 · 及时办理](条文补录1201.lean#L572) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L625) · [17](天津市医院安全秩序管理条例.lean#L11) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 23 条 · 明示途径核对](条文补录2701.lean#L259) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 25 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L191) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 27 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 28 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L53) · [第 29 条 · 何时开始施行](条文补录14204.lean#L725) |
| [天津市司法鉴定管理条例](原文/天津市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1002) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 6 条 · 转引依据与办理记录](条文补录14208.lean#L10) · [第 7 条 · 鼓励和支持措施的记录](条文补录21101.lean#L240) · [第 8 条 · 义务](行为规范001.lean#L946) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L248) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 11 条 · 条件义务](条文补录401.lean#L834) · [第 12 条 · 任一情形](条文补录001.lean#L1844) · [第 13 条 · 分句条件义务](条文补录601.lean#L716) · [14](天津市司法鉴定管理条例.lean#L11) · [第 15 条 · 任一情形](条文补录001.lean#L1863) · [第 16 条 · 任一情形](条文补录001.lean#L1880) · [第 17 条 · 依规办理核对](条文补录3801.lean#L222) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 20 条 · 分项义务](条文补录301.lean#L1018) · [第 21 条 · 义务](行为规范001.lean#L950) · [第 22 条 · 义务](行为规范001.lean#L954) · [第 23 条 · 禁止](行为规范001.lean#L958) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 25 条 · 分句条件义务](条文补录601.lean#L729) · [第 26 条 · 任一情形](条文补录001.lean#L1898) · [第 27 条 · 分句条件义务](条文补录601.lean#L742) · [第 28 条 · 列举情形之一](条文补录301.lean#L1044) · [第 29 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [第 31 条 · 列举情形之一](条文补录301.lean#L1064) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 37 条 · 任一情形](条文补录001.lean#L1917) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 39 条 · 加强工作](条文补录1701.lean#L623) · [40](天津市司法鉴定管理条例.lean#L36) · [第 41 条 · 罚款区间](数值规则.lean#L414) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L191) · [第 45 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 46 条 · 何时开始施行](条文补录14204.lean#L770) |
| [天津市国防教育条例](原文/天津市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef) | 19 | [1](天津市国防教育条例.lean#L42) · [2](天津市国防教育条例.lean#L56) · [3](天津市国防教育条例.lean#L70) · [第 4 条 · 公民教育的权利及义务并存](条文补录32501.lean#L8) · [第 5 条 · 教育方式结合与方针要素](条文补录32502.lean#L8) · [6](天津市国防教育条例.lean#L11) · [第 7 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [8](天津市国防教育条例.lean#L84) · [9](天津市国防教育条例.lean#L98) · [10](天津市国防教育条例.lean#L115) · [第 11 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L9) · [12](天津市国防教育条例.lean#L129) · [13](天津市国防教育条例.lean#L143) · [第 14 条 · 列举的两种以上主体身份](条文补录32001.lean#L8) · [15](天津市国防教育条例.lean#L157) · [16](天津市国防教育条例.lean#L171) · [第 17 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L8) · [第 19 条 · 何时开始施行](条文补录32002.lean#L14) |
| [天津市图书报刊管理条例](原文/天津市图书报刊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1106) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 4 条 · 义务](行为规范001.lean#L976) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 日数余量](条文补录001.lean#L2086) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 8 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 12 条 · 规定要求核对](条文补录1401.lean#L377) · [第 13 条 · 日数余量](条文补录001.lean#L2102) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 19 条 · 日数余量](条文补录001.lean#L2119) · [20](天津市图书报刊管理条例.lean#L11) · [第 21 条 · 分项义务](条文补录301.lean#L1124) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L9) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 25 条 · 期限余量](数值规则.lean#L441) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 28 条 · 日数余量](条文补录001.lean#L2134) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 30 条 · 日数余量](条文补录001.lean#L2148) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L302) · [第 32 条 · 分项义务](条文补录301.lean#L1143) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L227) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 35 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L232) · [第 36 条 · 司法机关追究分支](条文补录1001.lean#L624) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 38 条 · 何时开始施行](条文补录14204.lean#L798) |
| [天津市地下空间规划管理条例](原文/天津市地下空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 4 条 · 规划方案核对](条文补录1401.lean#L429) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 分类列举的正向归入](条文补录21201.lean#L34) · [第 7 条 · 制定编制主体](条文补录2201.lean#L376) · [第 8 条 · 编制文件](条文补录1601.lean#L675) · [第 9 条 · 分项义务](条文补录301.lean#L1196) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L191) · [第 11 条 · 明确事项核对](条文补录3001.lean#L168) · [第 12 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 13 条 · 组织实施主体](条文补录2201.lean#L389) · [第 14 条 · 条件义务](条文补录401.lean#L951) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 17 条 · 义务](行为规范001.lean#L1073) · [第 18 条 · 义务](行为规范001.lean#L1077) · [第 19 条 · 阶段义务](条文补录501.lean#L314) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L161) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L24) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L165) · [第 24 条 · 首项明确行为的选择办理](条文补录18401.lean#L62) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L39) · [第 27 条 · 条件义务](条文补录401.lean#L964) · [第 28 条 · 分句条件义务](条文补录601.lean#L937) · [第 29 条 · 条件义务](条文补录401.lean#L977) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 31 条 · 规定要求核对](条文补录1401.lean#L442) · [第 32 条 · 条件义务](条文补录401.lean#L990) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 34 条 · 制定编制主体](条文补录2201.lean#L402) · [第 35 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 36 条 · 义务](行为规范001.lean#L1081) · [第 37 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L320) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 41 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 43 条 · 条件义务](条文补录401.lean#L1003) · [第 44 条 · 条件义务](条文补录401.lean#L1016) · [第 45 条 · 处罚条件及认定核对](条文补录13701.lean#L245) · [第 46 条 · 罚款区间](条文补录001.lean#L2267) · [第 47 条 · 罚款区间](数值规则.lean#L483) · [第 48 条 · 条件义务](条文补录401.lean#L1029) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 50 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [51](天津市地下空间规划管理条例.lean#L11) · [第 52 条 · 补充转引与本地空缺记录](条文补录13501.lean#L106) · [第 53 条 · 何时开始施行](条文补录14204.lean#L843) |
| [天津市地名管理条例](原文/天津市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1215) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 4 条 · 义务](行为规范001.lean#L1088) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 7 条 · 义务](行为规范001.lean#L1092) · [第 8 条 · 并列义务](条文补录401.lean#L1042) · [第 9 条 · 分项义务](条文补录301.lean#L1231) · [第 10 条 · 列举禁令的行为命中](条文补录12801.lean#L97) · [第 11 条 · 分项义务](条文补录301.lean#L1256) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 13 条 · 工作日数余量](条文补录001.lean#L2284) · [第 14 条 · 前一环节结束后的事项时序](条文补录11201.lean#L84) · [第 15 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 18 条 · 任一情形](条文补录001.lean#L2299) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [20](天津市地名管理条例.lean#L11) · [第 21 条 · 及时办理](条文补录1201.lean#L767) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 24 条 · 义务](行为规范001.lean#L1096) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 26 条 · 期限余量](数值规则.lean#L496) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 28 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 30 条 · 罚款区间](条文补录001.lean#L2316) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 32 条 · 何时开始施行](条文补录14204.lean#L857) |
| [天津市城乡规划条例](原文/天津市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 3 条 · 规划方案核对](条文补录1401.lean#L455) · [第 4 条 · 并列义务](条文补录401.lean#L1107) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 7 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 8 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 9 条 · 明示途径核对](条文补录2701.lean#L324) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 编制文件](条文补录1601.lean#L688) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 15 条 · 工作日数余量](条文补录001.lean#L2403) · [第 16 条 · 义务](行为规范001.lean#L1165) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 18 条 · 组织实施主体](条文补录2201.lean#L467) · [第 19 条 · 组织开展职责核对](条文补录2801.lean#L611) · [第 20 条 · 组织实施主体](条文补录2201.lean#L480) · [第 21 条 · 办理管理主体](条文补录2201.lean#L493) · [第 22 条 · 组织实施主体](条文补录2201.lean#L506) · [第 23 条 · 会同分工核对](条文补录4401.lean#L28) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 25 条 · 阶段义务](条文补录501.lean#L353) · [26](天津市城乡规划条例.lean#L11) · [第 27 条 · 并列行为核对](条文补录2301.lean#L418) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 29 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 30 条 · 任一情形](条文补录001.lean#L2418) · [第 31 条 · 条件义务](条文补录401.lean#L1120) · [第 32 条 · 条件义务](条文补录401.lean#L1133) · [第 33 条 · 并列原则核对](条文补录1401.lean#L468) · [第 34 条 · 并列原则核对](条文补录1401.lean#L481) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L182) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 39 条 · 条件义务](条文补录401.lean#L1146) · [第 40 条 · 依规办理核对](条文补录3801.lean#L264) · [第 41 条 · 义务](行为规范001.lean#L1169) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L356) · [第 43 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 46 条 · 工作日数余量](条文补录001.lean#L2435) · [第 47 条 · 期限余量](数值规则.lean#L522) · [第 48 条 · 条件禁止](条文补录401.lean#L1159) · [第 49 条 · 组织实施主体](条文补录2201.lean#L519) · [第 50 条 · 规划方案核对](条文补录1401.lean#L494) · [第 51 条 · 编制文件](条文补录1601.lean#L701) · [第 52 条 · 向字限定与同案行为核对](条文补录8101.lean#L206) · [第 53 条 · 工作日数余量](条文补录001.lean#L2449) · [第 54 条 · 完整引文语境下的履行义务](条文补录17801.lean#L137) · [第 55 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 56 条 · 条件义务](条文补录401.lean#L1172) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 58 条 · 条件许可行为](条文补录901.lean#L649) · [第 59 条 · 分句条件禁止](条文补录601.lean#L976) · [第 60 条 · 条件义务](条文补录401.lean#L1185) · [第 61 条 · 数量上限](条文补录101.lean#L567) · [第 62 条 · 数量上限](条文补录101.lean#L580) · [第 63 条 · 数量上限](条文补录101.lean#L594) · [第 64 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 65 条 · 工作日数余量](条文补录001.lean#L2469) · [第 66 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 67 条 · 日数余量](条文补录001.lean#L2484) · [第 68 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 69 条 · 义务](行为规范001.lean#L1173) · [第 70 条 · 义务与禁止](条文补录601.lean#L989) · [第 71 条 · 条件许可行为](条文补录901.lean#L662) · [第 72 条 · 条件授权分支核对](条文补录3701.lean#L488) · [第 73 条 · 责令事项核对](条文补录2601.lean#L68) · [第 74 条 · 任一情形](条文补录001.lean#L2497) · [第 75 条 · 前件合读与选择办理](条文补录15301.lean#L1019) · [第 76 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L84) · [第 77 条 · 数量下限](条文补录101.lean#L608) · [第 78 条 · 罚款区间](条文补录001.lean#L2513) · [第 79 条 · 罚款区间](条文补录001.lean#L2526) · [第 80 条 · 罚款区间](条文补录001.lean#L2539) · [第 81 条 · 罚款区间](条文补录001.lean#L2553) · [第 82 条 · 责令事项核对](条文补录2601.lean#L82) · [第 83 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 84 条 · 条件禁止](条文补录401.lean#L1198) · [第 85 条 · 罚款区间](条文补录001.lean#L2566) · [第 86 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 87 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 88 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 89 条 · 何时开始施行](条文补录14204.lean#L902) |
| [天津市城市供水用水条例](原文/天津市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L641) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1190) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 8 条 · 义务](行为规范002.lean#L16) · [第 9 条 · 阶段义务](条文补录501.lean#L366) · [第 10 条 · 并列行为核对](条文补录2301.lean#L432) · [第 11 条 · 符合要求核对](条文补录3801.lean#L278) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 13 条 · 条件禁止](条文补录401.lean#L1211) · [第 14 条 · 分项义务](条文补录301.lean#L1295) · [第 15 条 · 义务](行为规范002.lean#L20) · [第 16 条 · 义务](行为规范002.lean#L24) · [第 17 条 · 义务](行为规范002.lean#L28) · [第 18 条 · 义务](行为规范002.lean#L32) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 20 条 · 条件义务](条文补录401.lean#L1224) · [第 21 条 · 条件义务](条文补录401.lean#L1237) · [第 22 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录14812.lean#L12) · [第 24 条 · 阶段义务](条文补录501.lean#L379) · [第 25 条 · 阶段义务](条文补录501.lean#L392) · [第 26 条 · 阶段义务](条文补录501.lean#L405) · [第 27 条 · 明示途径核对](条文补录2701.lean#L350) · [第 28 条 · 义务](行为规范002.lean#L36) · [第 29 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L25) · [第 30 条 · 义务](行为规范002.lean#L40) · [第 31 条 · 义务](行为规范002.lean#L44) · [第 32 条 · 并列行为核对](条文补录2301.lean#L446) · [第 33 条 · 并列行为核对](条文补录2301.lean#L460) · [第 34 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L1250) · [第 36 条 · 禁止](行为规范002.lean#L48) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 38 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [第 39 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 40 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 41 条 · 义务](行为规范002.lean#L52) · [第 42 条 · 阶段义务](条文补录501.lean#L418) · [第 43 条 · 义务](行为规范002.lean#L56) · [第 44 条 · 阶段义务](条文补录501.lean#L431) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 47 条 · 阶段义务](条文补录501.lean#L444) · [第 48 条 · 义务](行为规范002.lean#L60) · [第 49 条 · 分句条件义务](条文补录601.lean#L1015) · [第 50 条 · 标准规范核对](条文补录1401.lean#L507) · [第 51 条 · 义务](行为规范002.lean#L64) · [52](天津市城市供水用水条例.lean#L11) · [第 53 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 54 条 · 罚款区间](数值规则.lean#L535) · [第 55 条 · 罚款区间](条文补录002.lean#L14) · [第 56 条 · 任一情形](条文补录002.lean#L32) · [第 57 条 · 罚款区间](条文补录002.lean#L49) · [第 58 条 · 罚款区间](条文补录002.lean#L68) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 61 条 · 何时开始施行](条文补录14204.lean#L916) |
| [天津市城市道路管理条例](原文/天津市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 加强工作](条文补录1701.lean#L701) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 4 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L182) · [第 9 条 · 并列原则核对](条文补录1401.lean#L533) · [第 10 条 · 办理程度核对](条文补录2501.lean#L546) · [11](天津市城市道路管理条例.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L474) · [第 13 条 · 阶段义务](条文补录501.lean#L470) · [第 14 条 · 可选办理方式](条文补录3101.lean#L684) · [第 15 条 · 义务](行为规范002.lean#L94) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L374) · [第 17 条 · 标准规范核对](条文补录1401.lean#L546) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 19 条 · 办理管理主体](条文补录2201.lean#L532) · [第 20 条 · 阶段义务](条文补录501.lean#L483) · [21](天津市城市道路管理条例.lean#L25) · [第 22 条 · 禁止行为](条文补录002.lean#L99) · [第 23 条 · 立即办理](条文补录1201.lean#L832) · [第 24 条 · 条件义务](条文补录401.lean#L1302) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 26 条 · 数量上限](条文补录101.lean#L619) · [第 27 条 · 权利行使正反记录核对](条文补录9701.lean#L732) · [第 28 条 · 条件义务](条文补录401.lean#L1315) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 30 条 · 条件义务](条文补录401.lean#L1328) · [第 31 条 · 日数余量](条文补录002.lean#L123) · [第 32 条 · 并列行为核对](条文补录2301.lean#L488) · [第 33 条 · 数量上限](条文补录101.lean#L632) · [第 34 条 · 禁止行为](条文补录002.lean#L136) · [第 35 条 · 阶段义务](条文补录501.lean#L496) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L1028) · [第 37 条 · 办理场合下的义务记录](条文补录12301.lean#L30) · [第 38 条 · 罚款区间](条文补录002.lean#L157) · [第 39 条 · 罚款区间](条文补录002.lean#L170) · [第 40 条 · 罚款区间](条文补录002.lean#L183) · [第 41 条 · 罚款区间](数值规则.lean#L551) · [第 42 条 · 罚款区间](条文补录002.lean#L196) · [第 43 条 · 罚款区间](条文补录002.lean#L209) · [第 44 条 · 局部规范选项与范围](条文补录21701.lean#L9) · [第 45 条 · 条件许可行为](条文补录901.lean#L675) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 47 条 · 明列依据与可选行为核对](条文补录7401.lean#L326) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 50 条 · 制定编制主体](条文补录2201.lean#L545) · [第 51 条 · 何时开始施行](条文补录14204.lean#L930) |
| [天津市城镇企业职工养老保险条例](原文/天津市城镇企业职工养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 3 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 4 条 · 普遍禁止](条文补录701.lean#L625) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 6 条 · 适应关系核对](条文补录2701.lean#L389) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L199) · [第 9 条 · 可选决策程序](条文补录3101.lean#L698) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L199) · [12](天津市城镇企业职工养老保险条例.lean#L11) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 14 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [16](天津市城镇企业职工养老保险条例.lean#L48) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 19 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L267) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 27 条 · 逐项分工核对](条文补录4301.lean#L92) · [第 28 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 30 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 31 条 · 主体权利行使](条文补录901.lean#L688) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 36 条 · 条件许可行为](条文补录901.lean#L701) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 38 条 · 条件许可行为](条文补录901.lean#L714) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 41 条 · 许可条件与依据](条文补录2101.lean#L402) · [第 42 条 · 何时开始施行](条文补录14204.lean#L947) |
| [天津市基因和细胞产业促进条例](原文/天津市基因和细胞产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681) | 63 | [1](天津市基因和细胞产业促进条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1403) · [第 3 条 · 并列原则核对](条文补录1401.lean#L572) · [第 4 条 · 义务](行为规范002.lean#L160) · [5](天津市基因和细胞产业促进条例.lean#L26) · [6](天津市基因和细胞产业促进条例.lean#L42) · [7](天津市基因和细胞产业促进条例.lean#L57) · [8](天津市基因和细胞产业促进条例.lean#L73) · [9](天津市基因和细胞产业促进条例.lean#L88) · [第 10 条 · 条件义务](条文补录401.lean#L1367) · [11](天津市基因和细胞产业促进条例.lean#L103) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L845) · [13](天津市基因和细胞产业促进条例.lean#L119) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [15](天津市基因和细胞产业促进条例.lean#L135) · [第 16 条 · 义务](行为规范002.lean#L164) · [17](天津市基因和细胞产业促进条例.lean#L150) · [18](天津市基因和细胞产业促进条例.lean#L165) · [19](天津市基因和细胞产业促进条例.lean#L182) · [20](天津市基因和细胞产业促进条例.lean#L198) · [第 21 条 · 适用语境与履行义务](条文补录14210.lean#L11) · [22](天津市基因和细胞产业促进条例.lean#L213) · [23](天津市基因和细胞产业促进条例.lean#L228) · [24](天津市基因和细胞产业促进条例.lean#L243) · [25](天津市基因和细胞产业促进条例.lean#L258) · [26](天津市基因和细胞产业促进条例.lean#L273) · [27](天津市基因和细胞产业促进条例.lean#L288) · [第 28 条 · 阶段义务](条文补录501.lean#L561) · [29](天津市基因和细胞产业促进条例.lean#L303) · [第 30 条 · 适用语境与履行义务](条文补录14210.lean#L28) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1119) · [32](天津市基因和细胞产业促进条例.lean#L318) · [33](天津市基因和细胞产业促进条例.lean#L333) · [第 34 条 · 适用语境与履行义务](条文补录14210.lean#L45) · [第 35 条 · 加强工作](条文补录1701.lean#L714) · [第 36 条 · 规定要求核对](条文补录1401.lean#L585) · [第 37 条 · 义务](行为规范002.lean#L168) · [第 38 条 · 义务](行为规范002.lean#L172) · [39](天津市基因和细胞产业促进条例.lean#L348) · [40](天津市基因和细胞产业促进条例.lean#L363) · [41](天津市基因和细胞产业促进条例.lean#L378) · [第 42 条 · 义务](行为规范002.lean#L176) · [43](天津市基因和细胞产业促进条例.lean#L393) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 45 条 · 义务](行为规范002.lean#L180) · [第 46 条 · 支持事项](条文补录1501.lean#L1174) · [第 47 条 · 义务](行为规范002.lean#L184) · [第 48 条 · 义务](行为规范002.lean#L188) · [49](天津市基因和细胞产业促进条例.lean#L408) · [第 50 条 · 义务](行为规范002.lean#L192) · [第 51 条 · 义务](行为规范002.lean#L196) · [52](天津市基因和细胞产业促进条例.lean#L423) · [53](天津市基因和细胞产业促进条例.lean#L438) · [54](天津市基因和细胞产业促进条例.lean#L453) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 56 条 · 支持事项](条文补录1501.lean#L1188) · [57](天津市基因和细胞产业促进条例.lean#L470) · [58](天津市基因和细胞产业促进条例.lean#L485) · [59](天津市基因和细胞产业促进条例.lean#L501) · [60](天津市基因和细胞产业促进条例.lean#L516) · [第 61 条 · 义务](行为规范002.lean#L200) · [第 62 条 · 法律法规转致](条文补录1001.lean#L936) · [第 63 条 · 何时开始施行](条文补录002.lean#L385) |
| [天津市大气污染防治条例](原文/天津市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b) | 97 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L677) · [第 4 条 · 义务](行为规范002.lean#L265) · [第 5 条 · 指定主体实际经办的核对](条文补录14209.lean#L10) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1202) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L296) · [第 8 条 · 办理管理主体](条文补录2201.lean#L597) · [第 9 条 · 义务](行为规范002.lean#L269) · [第 10 条 · 义务](行为规范002.lean#L273) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 12 条 · 分句条件禁止](条文补录601.lean#L1171) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L76) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L205) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 19 条 · 日数余量](条文补录002.lean#L450) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L897) · [21](天津市大气污染防治条例.lean#L11) · [第 22 条 · 社会公开](条文补录1201.lean#L910) · [第 23 条 · 并列行为核对](条文补录2301.lean#L530) · [第 24 条 · 如实提供](条文补录1201.lean#L923) · [第 25 条 · 条件许可行为](条文补录901.lean#L766) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L1209) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 29 条 · 并列工作原则逐项记录](条文补录11101.lean#L46) · [第 30 条 · 制定编制主体](条文补录2201.lean#L610) · [第 31 条 · 并列行为核对](条文补录2301.lean#L544) · [第 32 条 · 义务](行为规范002.lean#L277) · [第 33 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [34](天津市大气污染防治条例.lean#L31) · [第 35 条 · 会同办理](条文补录1201.lean#L936) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 37 条 · 义务](行为规范002.lean#L281) · [第 38 条 · 义务](行为规范002.lean#L285) · [第 39 条 · 标准规范核对](条文补录1401.lean#L611) · [第 40 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 41 条 · 标准规范核对](条文补录1401.lean#L624) · [第 42 条 · 标准规范核对](条文补录1401.lean#L637) · [第 43 条 · 分句条件禁止](条文补录601.lean#L1184) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 45 条 · 主体许可行为](条文补录901.lean#L779) · [第 46 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 47 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 48 条 · 职责分工事项](条文补录801.lean#L716) · [第 49 条 · 标准规范核对](条文补录1401.lean#L650) · [第 50 条 · 义务](行为规范002.lean#L289) · [第 51 条 · 会同办理](条文补录1201.lean#L949) · [第 52 条 · 分句条件义务](条文补录601.lean#L1197) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 54 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 55 条 · 义务](行为规范002.lean#L293) · [第 56 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 58 条 · 明确要求的前件与履行记录](条文补录17201.lean#L85) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 60 条 · 明示的遵守事项与依据](条文补录25501.lean#L25) · [第 61 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 63 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 64 条 · 条件下的两项义务](条文补录601.lean#L1210) · [第 65 条 · 办理程度核对](条文补录2501.lean#L585) · [第 66 条 · 并列义务](条文补录401.lean#L1393) · [第 67 条 · 条件下的两项义务](条文补录601.lean#L1223) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 69 条 · 制度建设动作核对](条文补录7201.lean#L311) · [第 70 条 · 义务](行为规范002.lean#L297) · [第 71 条 · 义务](行为规范002.lean#L301) · [第 72 条 · 义务](行为规范002.lean#L305) · [第 73 条 · 义务](行为规范002.lean#L309) · [第 74 条 · 条件许可行为](条文补录901.lean#L792) · [第 75 条 · 处罚条件及认定核对](条文补录14203.lean#L11) · [第 76 条 · 处罚条件及认定核对](条文补录14203.lean#L29) · [第 77 条 · 罚款区间](条文补录002.lean#L464) · [第 78 条 · 罚款区间](条文补录002.lean#L479) · [第 79 条 · 罚款区间](条文补录002.lean#L492) · [第 80 条 · 罚款区间](条文补录002.lean#L507) · [第 81 条 · 罚款区间](条文补录002.lean#L520) · [第 82 条 · 责令事项及前提核对](条文补录14203.lean#L47) · [第 83 条 · 罚款区间](条文补录002.lean#L533) · [第 84 条 · 罚款区间](条文补录002.lean#L548) · [第 85 条 · 罚款区间](条文补录002.lean#L564) · [第 86 条 · 罚款区间](条文补录002.lean#L579) · [第 87 条 · 罚款区间](条文补录002.lean#L592) · [第 88 条 · 罚款区间](条文补录002.lean#L610) · [89](天津市大气污染防治条例.lean#L54) · [第 90 条 · 罚款区间](条文补录002.lean#L627) · [第 91 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 92 条 · 期限余量](数值规则.lean#L592) · [第 93 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 94 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 95 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 96 条 · 明确转引的办理依据及事项](条文补录21601.lean#L74) · [第 97 条 · 何时开始施行](条文补录14204.lean#L995) |
| [天津市妇女权益保障条例](原文/天津市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 3 条 · 各级职责](条文补录701.lean#L690) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L703) · [第 5 条 · 指定主体实际经办的核对](条文补录14209.lean#L27) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 12 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 13 条 · 主体权利行使](条文补录901.lean#L805) · [第 14 条 · 并列行为核对](条文补录2301.lean#L558) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L180) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L392) · [第 17 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [第 18 条 · 禁止行为](条文补录002.lean#L727) · [第 19 条 · 分项禁止](条文补录301.lean#L1472) · [第 20 条 · 分项禁止](条文补录301.lean#L1493) · [第 21 条 · 条件许可行为](条文补录901.lean#L818) · [第 22 条 · 普遍禁止](条文补录701.lean#L716) · [第 23 条 · 并列义务](条文补录401.lean#L1406) · [第 24 条 · 义务](行为规范002.lean#L406) · [第 25 条 · 清单义务适用](条文补录2001.lean#L181) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 28 条 · 义务](行为规范002.lean#L410) · [第 29 条 · 阶段义务](条文补录501.lean#L587) · [第 30 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L88) · [第 31 条 · 村居委员会职责](条文补录701.lean#L729) · [第 32 条 · 义务](行为规范002.lean#L414) · [第 33 条 · 各级职责](条文补录701.lean#L742) · [第 34 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L107) · [第 35 条 · 义务](行为规范002.lean#L418) · [36](天津市妇女权益保障条例.lean#L11) · [第 37 条 · 义务和选项分句分别核对](条文补录10301.lean#L124) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 39 条 · 规定要求核对](条文补录1401.lean#L689) · [第 40 条 · 禁止](行为规范002.lean#L422) · [第 41 条 · 义务](行为规范002.lean#L426) · [第 42 条 · 义务](行为规范002.lean#L430) · [第 43 条 · 各级职责](条文补录701.lean#L755) · [第 44 条 · 义务](行为规范002.lean#L434) · [第 45 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L126) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L598) · [47](天津市妇女权益保障条例.lean#L33) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 49 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [50](天津市妇女权益保障条例.lean#L51) · [第 51 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L145) · [第 52 条 · 义务](行为规范002.lean#L438) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 54 条 · 义务](行为规范002.lean#L442) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L1301) · [第 56 条 · 条件许可行为](条文补录901.lean#L831) · [第 57 条 · 分句条件义务](条文补录601.lean#L1314) · [第 58 条 · 条件许可行为](条文补录901.lean#L844) · [第 59 条 · 分句条件义务](条文补录601.lean#L1327) · [第 60 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 61 条 · 何时开始施行](条文补录002.lean#L743) |
| [天津市学校安全条例](原文/天津市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 7 条 · 普遍义务](条文补录701.lean#L794) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 11 条 · 周期办理](条文补录1201.lean#L1014) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L792) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L103) · [第 16 条 · 加强工作](条文补录1701.lean#L753) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1353) · [第 18 条 · 并列行为核对](条文补录2301.lean#L572) · [19](天津市学校安全条例.lean#L11) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L1027) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 24 条 · 及时办理](条文补录1201.lean#L1040) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 26 条 · 及时办理](条文补录1201.lean#L1053) · [第 27 条 · 分句条件义务](条文补录601.lean#L1366) · [第 28 条 · 分项义务](条文补录301.lean#L1529) · [第 29 条 · 分项义务](条文补录301.lean#L1550) · [第 30 条 · 分项义务](条文补录301.lean#L1570) · [第 31 条 · 分项义务](条文补录301.lean#L1588) · [第 32 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L69) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 34 条 · 加强工作](条文补录1701.lean#L766) · [第 35 条 · 义务接收对象核对](条文补录2901.lean#L194) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 37 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 41 条 · 同一记录可选事项核对](条文补录6701.lean#L523) · [第 42 条 · 两项禁止](条文补录601.lean#L1392) · [第 43 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L263) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L1066) · [第 47 条 · 可选办理方式](条文补录3101.lean#L740) · [第 48 条 · 及时办理](条文补录1201.lean#L1079) · [第 49 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 50 条 · 何时开始施行](条文补录14204.lean#L1037) |
| [天津市安全技术防范管理条例](原文/天津市安全技术防范管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3) | 22 | [1](天津市安全技术防范管理条例.lean#L11) · [2](天津市安全技术防范管理条例.lean#L26) · [3](天津市安全技术防范管理条例.lean#L43) · [4](天津市安全技术防范管理条例.lean#L59) · [第 5 条 · 义务](行为规范002.lean#L484) · [第 6 条 · 期限余量](数值规则.lean#L649) · [第 7 条 · 义务](行为规范002.lean#L488) · [第 8 条 · 符合要求核对](条文补录3801.lean#L306) · [9](天津市安全技术防范管理条例.lean#L76) · [第 10 条 · 禁止行为](条文补录002.lean#L756) · [第 11 条 · 义务](行为规范002.lean#L492) · [第 12 条 · 日数余量](条文补录002.lean#L773) · [13](天津市安全技术防范管理条例.lean#L92) · [第 14 条 · 禁止](行为规范002.lean#L496) · [第 15 条 · 罚款区间](条文补录002.lean#L786) · [第 16 条 · 罚款区间](条文补录002.lean#L799) · [第 17 条 · 罚款区间](条文补录002.lean#L812) · [第 18 条 · 罚款区间](条文补录002.lean#L825) · [第 19 条 · 罚款区间](条文补录002.lean#L838) · [20](天津市安全技术防范管理条例.lean#L107) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 22 条 · 何时开始施行](条文补录14401.lean#L73) |
| [天津市安全生产条例](原文/天津市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L249) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 5 条 · 义务](行为规范002.lean#L503) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 7 条 · 义务](行为规范002.lean#L507) · [第 8 条 · 阶段义务](条文补录501.lean#L600) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L341) · [第 10 条 · 义务](行为规范002.lean#L511) · [第 11 条 · 义务](行为规范002.lean#L515) · [第 12 条 · 义务](行为规范002.lean#L519) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 14 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L32) · [第 15 条 · 分句条件禁止](条文补录601.lean#L1405) · [第 16 条 · 逐年办理](条文补录1201.lean#L1092) · [第 17 条 · 义务](行为规范002.lean#L523) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 19 条 · 义务](行为规范002.lean#L527) · [第 20 条 · 条件义务](条文补录401.lean#L1419) · [第 21 条 · 义务](行为规范002.lean#L531) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L428) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 24 条 · 义务](行为规范002.lean#L535) · [第 25 条 · 义务](行为规范002.lean#L539) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 27 条 · 并列行为核对](条文补录2301.lean#L586) · [第 28 条 · 义务](行为规范002.lean#L543) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 30 条 · 禁止](行为规范002.lean#L547) · [31](天津市安全生产条例.lean#L11) · [第 32 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L84) · [第 33 条 · 分句条件义务](条文补录601.lean#L1418) · [第 34 条 · 义务](行为规范002.lean#L551) · [第 35 条 · 义务](行为规范002.lean#L555) · [第 36 条 · 分句条件义务](条文补录601.lean#L1431) · [第 37 条 · 义务](行为规范002.lean#L559) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1444) · [第 39 条 · 阶段义务](条文补录501.lean#L613) · [第 40 条 · 逐项分工核对](条文补录4301.lean#L108) · [第 41 条 · 分项义务](条文补录301.lean#L1606) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 44 条 · 义务](行为规范002.lean#L563) · [第 45 条 · 义务](行为规范002.lean#L567) · [第 46 条 · 义务](行为规范002.lean#L571) · [第 47 条 · 义务](行为规范002.lean#L575) · [第 48 条 · 义务](行为规范002.lean#L579) · [第 49 条 · 义务](行为规范002.lean#L583) · [第 50 条 · 义务](行为规范002.lean#L587) · [第 51 条 · 义务](行为规范002.lean#L591) · [第 52 条 · 支持事项](条文补录1501.lean#L1272) · [第 53 条 · 义务](行为规范002.lean#L595) · [第 54 条 · 义务](行为规范002.lean#L599) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 57 条 · 义务](行为规范002.lean#L603) · [第 58 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 59 条 · 阶段义务](条文补录501.lean#L626) · [第 60 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 61 条 · 可选委托、授权及邀请](条文补录3101.lean#L768) · [第 62 条 · 明确事项核对](条文补录3001.lean#L207) · [第 63 条 · 条件授权分支核对](条文补录3701.lean#L558) · [第 64 条 · 日数余量](条文补录002.lean#L851) · [第 65 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 66 条 · 罚款区间](条文补录002.lean#L866) · [第 67 条 · 罚款区间](条文补录002.lean#L879) · [第 68 条 · 罚款区间](数值规则.lean#L663) · [第 69 条 · 罚款区间](条文补录002.lean#L892) · [第 70 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 71 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 72 条 · 何时开始施行](条文补录002.lean#L905) |
| [天津市实施《中华人民共和国义务教育法》办法](原文/天津市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L356) · [第 3 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 6 条 · 配合办理义务核对](条文补录4401.lean#L92) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 9 条 · 主体权利行使](条文补录901.lean#L870) · [第 10 条 · 年满周岁](条文补录101.lean#L818) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L250) · [第 13 条 · 两项禁止](条文补录601.lean#L1496) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L376) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1105) · [17](天津市实施《中华人民共和国义务教育法》办法.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L1497) · [第 19 条 · 并列义务](条文补录401.lean#L1510) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 22 条 · 制度建立和完善分项核对](条文补录7201.lean#L371) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 24 条 · 各级职责](条文补录701.lean#L872) · [第 25 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L209) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 28 条 · 并列行为核对](条文补录2301.lean#L614) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L1285) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L1118) · [第 37 条 · 加强工作](条文补录1701.lean#L779) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L464) · [第 39 条 · 数量下限](条文补录101.lean#L830) · [第 40 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 41 条 · 按项核对明列禁止](条文补录9301.lean#L352) · [第 42 条 · 组织活动](条文补录1701.lean#L792) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L857) · [44](天津市实施《中华人民共和国义务教育法》办法.lean#L29) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 46 条 · 层级履行核对](条文补录4701.lean#L298) · [第 47 条 · 所据情况和办理记录](条文补录10901.lean#L267) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L482) · [第 49 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 52 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L120) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 54 条 · 何时开始施行](条文补录14204.lean#L1065) |
| [天津市实施《中华人民共和国人民防空法》办法](原文/天津市实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9) | 38 | [1](天津市实施《中华人民共和国人民防空法》办法.lean#L40) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L334) · [3](天津市实施《中华人民共和国人民防空法》办法.lean#L54) · [第 4 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L99) · [第 5 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L8) · [第 6 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L29) · [7](天津市实施《中华人民共和国人民防空法》办法.lean#L11) · [8](天津市实施《中华人民共和国人民防空法》办法.lean#L68) · [第 9 条 · 并列义务](条文补录401.lean#L1523) · [第 10 条 · 会同办理](条文补录1201.lean#L1131) · [第 11 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L114) · [12](天津市实施《中华人民共和国人民防空法》办法.lean#L83) · [第 13 条 · 如实提供](条文补录1201.lean#L1144) · [第 14 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L9) · [第 15 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L29) · [16](天津市实施《中华人民共和国人民防空法》办法.lean#L98) · [第 17 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L129) · [第 18 条 · 列举的两种以上主体身份](条文补录32001.lean#L23) · [第 19 条 · 地方分句所列主体与事项类别](条文补录32008.lean#L50) · [第 20 条 · 条件义务](条文补录401.lean#L1536) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L144) · [第 22 条 · 同一事项的多项并列要求](条文补录32009.lean#L8) · [第 23 条 · 地方程序中的时间与方式要求](条文补录32010.lean#L9) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 25 条 · 普遍禁止](条文补录701.lean#L885) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L159) · [第 27 条 · 并列行为核对](条文补录2301.lean#L628) · [第 28 条 · 决定审批主体](条文补录2201.lean#L649) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L50) · [第 30 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L174) · [第 31 条 · 数量下限](条文补录101.lean#L843) · [第 32 条 · 主体许可行为](条文补录901.lean#L883) · [第 33 条 · 罚款上限](条文补录101.lean#L855) · [第 34 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L189) · [第 35 条 · 罚款上限](条文补录101.lean#L866) · [36](天津市实施《中华人民共和国人民防空法》办法.lean#L118) · [37](天津市实施《中华人民共和国人民防空法》办法.lean#L136) · [第 38 条 · 何时开始施行](条文补录14204.lean#L1079) |
| [天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [2](天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L35) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 8 条 · 分项义务](条文补录301.lean#L1666) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 10 条 · 各级职责](条文补录701.lean#L898) · [第 11 条 · 条件义务](条文补录401.lean#L1549) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 13 条 · 文件送达要求](条文补录2401.lean#L284) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L208) · [第 15 条 · 主体权利行使](条文补录901.lean#L896) · [第 16 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 17 条 · 条件许可行为](条文补录901.lean#L909) · [第 18 条 · 明示记载内容核对](条文补录3001.lean#L220) · [第 19 条 · 决定审批主体](条文补录2201.lean#L662) · [第 20 条 · 联名路径比例下限](条文补录11001.lean#L30) · [第 21 条 · 完整引文语境下的选择办理](条文补录17801.lean#L227) · [第 22 条 · 主体权利行使](条文补录901.lean#L922) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 24 条 · 主体许可行为](条文补录901.lean#L935) · [第 25 条 · 数量下限](条文补录101.lean#L880) · [第 26 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L1271) · [第 28 条 · 可选行为记录](条文补录9901.lean#L392) · [第 29 条 · 及时办理](条文补录1201.lean#L1157) · [30](天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 31 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L48) · [第 32 条 · 主体许可行为](条文补录901.lean#L948) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 34 条 · 适用语境与行使权利](条文补录13801.lean#L368) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 36 条 · 代表发言表决范围](条文补录18601.lean#L43) · [第 37 条 · 立即办理](条文补录1201.lean#L1170) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 41 条 · 并列三项任务](条文补录1101.lean#L1326) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 43 条 · 及时办理](条文补录1201.lean#L1183) · [第 44 条 · 参加职责核对](条文补录2801.lean#L689) · [第 45 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 46 条 · 条件义务](条文补录401.lean#L1562) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L500) · [第 48 条 · 并列行为核对](条文补录2301.lean#L642) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 50 条 · 阶段义务](条文补录501.lean#L639) · [第 51 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 52 条 · 明示途径核对](条文补录2701.lean#L493) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 54 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 55 条 · 义务和禁令分句分别核对](条文补录10301.lean#L140) · [第 56 条 · 条件义务](条文补录401.lean#L1575) · [第 57 条 · 列举情形之一](条文补录301.lean#L1689) · [第 58 条 · 条件义务](条文补录401.lean#L1588) · [第 59 条 · 主体权利行使](条文补录901.lean#L961) · [第 60 条 · 列举情形之一](条文补录301.lean#L1708) · [第 61 条 · 何时开始施行](条文补录14204.lean#L1093) |
| [天津市实施《中华人民共和国农业技术推广法》办法](原文/天津市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 4 条 · 加强工作](条文补录1701.lean#L805) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L235) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 7 条 · 层级履行核对](条文补录4701.lean#L313) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1286) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L117) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 11 条 · 分项义务](条文补录301.lean#L1733) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1352) · [14](天津市实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 17 条 · 工作措施与目标分列核对](条文补录14820.lean#L31) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L117) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 24 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 25 条 · 条件义务](条文补录401.lean#L1601) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 28 条 · 主体许可行为](条文补录901.lean#L974) · [第 29 条 · 并列行为核对](条文补录2301.lean#L656) · [第 30 条 · 两项禁止](条文补录601.lean#L1509) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L518) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 34 条 · 主体许可行为](条文补录901.lean#L987) · [第 35 条 · 可选办理方式](条文补录3101.lean#L796) · [第 36 条 · 机构身份与应办事项记录](条文补录14816.lean#L28) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 40 条 · 按参照援引核对办理](条文补录9401.lean#L354) · [第 41 条 · 何时开始施行](条文补录14204.lean#L1110) |
| [天津市实施《中华人民共和国反不正当竞争法》办法](原文/天津市实施《中华人民共和国反不正当竞争法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [2](天津市实施《中华人民共和国反不正当竞争法》办法.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 4 条 · 义务](行为规范002.lean#L617) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 6 条 · 条件许可行为](条文补录901.lean#L1000) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L369) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L386) · [第 10 条 · 并列禁止记录核对](条文补录10101.lean#L172) · [第 11 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L403) · [第 12 条 · 禁止](行为规范002.lean#L621) · [第 13 条 · 并列禁止记录核对](条文补录10101.lean#L192) · [第 14 条 · 按项核对明列禁止](条文补录9301.lean#L386) · [第 15 条 · 禁止](行为规范002.lean#L625) · [第 16 条 · 按项核对明列禁止](条文补录9301.lean#L403) · [第 17 条 · 任一情形](条文补录002.lean#L1031) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 19 条 · 按项核对明列禁止](条文补录9301.lean#L420) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L437) · [第 21 条 · 同版引条前件](条文补录10201.lean#L84) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 23 条 · 倍数罚款](条文补录101.lean#L893) · [第 24 条 · 罚款区间](条文补录002.lean#L1049) · [第 25 条 · 倍数罚款](条文补录101.lean#L907) · [第 26 条 · 罚款区间](条文补录002.lean#L1063) · [第 27 条 · 罚款区间](条文补录002.lean#L1076) · [第 28 条 · 责令事项核对](条文补录2601.lean#L138) · [第 29 条 · 罚款区间](条文补录002.lean#L1089) · [第 30 条 · 罚款区间](条文补录002.lean#L1102) · [第 31 条 · 罚款区间](数值规则.lean#L689) · [第 32 条 · 倍数罚款](条文补录101.lean#L922) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 34 条 · 条件许可行为](条文补录901.lean#L1013) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 36 条 · 何时开始施行](条文补录14204.lean#L1124) |
| [天津市实施《中华人民共和国台湾同胞投资保护法》办法](原文/天津市实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 3 条 · 义务](行为规范002.lean#L632) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L301) · [第 5 条 · 可选委托、授权及邀请](条文补录3101.lean#L810) · [第 6 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 7 条 · 可选办理方式](条文补录3101.lean#L824) · [第 8 条 · 可选行为记录](条文补录9901.lean#L411) · [9](天津市实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11) · [第 10 条 · 可选行为记录](条文补录9901.lean#L430) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 12 条 · 完整引文语境下的行使权利](条文补录17801.lean#L245) · [第 13 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L838) · [第 15 条 · 条件许可行为](条文补录901.lean#L1026) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L222) · [第 18 条 · 条件授权分支核对](条文补录3701.lean#L586) · [第 19 条 · 期限余量](数值规则.lean#L702) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L1092) · [第 21 条 · 何时开始施行](条文补录14204.lean#L1141) |
| [天津市实施《中华人民共和国国防动员法》办法](原文/天津市实施《中华人民共和国国防动员法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff) | 46 | [1](天津市实施《中华人民共和国国防动员法》办法.lean#L11) · [2](天津市实施《中华人民共和国国防动员法》办法.lean#L26) · [3](天津市实施《中华人民共和国国防动员法》办法.lean#L41) · [第 4 条 · 义务](行为规范002.lean#L639) · [5](天津市实施《中华人民共和国国防动员法》办法.lean#L56) · [6](天津市实施《中华人民共和国国防动员法》办法.lean#L71) · [7](天津市实施《中华人民共和国国防动员法》办法.lean#L86) · [8](天津市实施《中华人民共和国国防动员法》办法.lean#L102) · [9](天津市实施《中华人民共和国国防动员法》办法.lean#L117) · [10](天津市实施《中华人民共和国国防动员法》办法.lean#L132) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1378) · [12](天津市实施《中华人民共和国国防动员法》办法.lean#L150) · [13](天津市实施《中华人民共和国国防动员法》办法.lean#L166) · [14](天津市实施《中华人民共和国国防动员法》办法.lean#L416) · [第 15 条 · 条件许可行为](条文补录901.lean#L1039) · [第 16 条 · 阶段义务](条文补录501.lean#L652) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 19 条 · 普遍禁止](条文补录701.lean#L911) · [20](天津市实施《中华人民共和国国防动员法》办法.lean#L181) · [第 21 条 · 办理管理主体](条文补录2201.lean#L675) · [22](天津市实施《中华人民共和国国防动员法》办法.lean#L197) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 25 条 · 依规办理核对](条文补录3801.lean#L348) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [27](天津市实施《中华人民共和国国防动员法》办法.lean#L213) · [第 28 条 · 义务](行为规范002.lean#L643) · [29](天津市实施《中华人民共和国国防动员法》办法.lean#L228) · [30](天津市实施《中华人民共和国国防动员法》办法.lean#L244) · [第 31 条 · 义务](行为规范002.lean#L647) · [32](天津市实施《中华人民共和国国防动员法》办法.lean#L433) · [33](天津市实施《中华人民共和国国防动员法》办法.lean#L259) · [34](天津市实施《中华人民共和国国防动员法》办法.lean#L274) · [35](天津市实施《中华人民共和国国防动员法》办法.lean#L447) · [36](天津市实施《中华人民共和国国防动员法》办法.lean#L290) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [38](天津市实施《中华人民共和国国防动员法》办法.lean#L305) · [第 39 条 · 义务](行为规范002.lean#L651) · [40](天津市实施《中华人民共和国国防动员法》办法.lean#L321) · [41](天津市实施《中华人民共和国国防动员法》办法.lean#L337) · [42](天津市实施《中华人民共和国国防动员法》办法.lean#L354) · [43](天津市实施《中华人民共和国国防动员法》办法.lean#L369) · [第 44 条 · 罚款区间](数值规则.lean#L716) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1105) · [46](天津市实施《中华人民共和国国防动员法》办法.lean#L384) |
| [天津市实施《中华人民共和国城市居民委员会组织法》办法](原文/天津市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451) | 28 | [第 1 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [第 2 条 · 分工和事项分别核对](条文补录6801.lean#L250) · [第 3 条 · 办理管理主体](条文补录2201.lean#L688) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 9 条 · 可选行为记录](条文补录9901.lean#L449) · [10](天津市实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 11 条 · 适用语境与选择办理](条文补录13801.lean#L402) · [第 12 条 · 指定办理主体与事项](条文补录19601.lean#L51) · [第 13 条 · 决定审批主体](条文补录2201.lean#L701) · [14](天津市实施《中华人民共和国城市居民委员会组织法》办法.lean#L30) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L236) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 22 条 · 适用语境与选择办理](条文补录13801.lean#L419) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 24 条 · 制定编制主体](条文补录2201.lean#L714) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L852) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 28 条 · 何时开始施行](条文补录14204.lean#L1158) |
| [天津市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/天津市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 职责分工事项](条文补录801.lean#L761) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [4](天津市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 5 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 9 条 · 条件许可行为](条文补录901.lean#L1104) · [第 10 条 · 各级职责](条文补录701.lean#L924) · [11](天津市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L28) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L121) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 14 条 · 依规办理核对](条文补录3801.lean#L362) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L1209) · [第 16 条 · 及时办理](条文补录1201.lean#L1222) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L582) · [第 20 条 · 阶段义务](条文补录501.lean#L678) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1235) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 25 条 · 可选参照与事项核对](条文补录8501.lean#L207) · [第 26 条 · 何时开始施行](条文补录14204.lean#L1175) |
| [天津市实施《中华人民共和国村民委员会组织法》办法](原文/天津市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac) | 26 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L83) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 3 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L318) · [第 7 条 · 分项义务](条文补录301.lean#L1758) · [第 8 条 · 并列行为核对](条文补录2301.lean#L670) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L335) · [第 10 条 · 提前量](条文补录101.lean#L971) · [第 11 条 · 比例下限](条文补录101.lean#L984) · [第 12 条 · 同一记录可选事项核对](条文补录6701.lean#L651) · [第 13 条 · 主体权利行使](条文补录901.lean#L1117) · [第 14 条 · 提前量](条文补录101.lean#L998) · [15](天津市实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 16 条 · 可选行为记录](条文补录9901.lean#L468) · [第 17 条 · 公示公开要求](条文补录2401.lean#L297) · [第 18 条 · 主体许可行为](条文补录901.lean#L1130) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L295) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1248) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 23 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 24 条 · 直接负责事项](条文补录801.lean#L776) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 26 条 · 何时开始施行](条文补录14204.lean#L1189) |
| [天津市实施《中华人民共和国森林法》办法](原文/天津市实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [2](天津市实施《中华人民共和国森林法》办法.lean#L11) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L310) · [第 4 条 · 义务](行为规范002.lean#L673) · [第 5 条 · 层级履行核对](条文补录4701.lean#L328) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L132) · [第 8 条 · 主体权利行使](条文补录901.lean#L1143) · [第 9 条 · 另有约定援引核对](条文补录8001.lean#L206) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 11 条 · 办理管理主体](条文补录2201.lean#L727) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 14 条 · 义务](行为规范002.lean#L677) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 16 条 · 条件义务](条文补录401.lean#L1627) · [第 17 条 · 标准规范核对](条文补录1401.lean#L741) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 19 条 · 组织职责核对](条文补录2801.lean#L715) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L597) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 22 条 · 数量上限](条文补录101.lean#L1009) · [第 23 条 · 义务和义务分句分别核对](条文补录10301.lean#L172) · [第 24 条 · 义务](行为规范002.lean#L681) · [第 25 条 · 义务](行为规范002.lean#L685) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [27](天津市实施《中华人民共和国森林法》办法.lean#L27) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L691) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L880) · [第 32 条 · 向字限定与同案行为核对](条文补录8101.lean#L251) · [第 33 条 · 禁止行为与对象同案核对](条文补录7601.lean#L780) · [第 34 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 35 条 · 期限余量](数值规则.lean#L734) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L796) · [第 37 条 · 直接负责事项](条文补录801.lean#L791) · [第 38 条 · 并列行为核对](条文补录2301.lean#L684) · [第 39 条 · 主体许可行为](条文补录901.lean#L1156) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 41 条 · 同案履行及禁止核对](条文补录6001.lean#L370) · [42](天津市实施《中华人民共和国森林法》办法.lean#L57) · [第 43 条 · 追责前提及认定核对](条文补录13701.lean#L317) · [第 44 条 · 倍数罚款](条文补录101.lean#L1024) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 46 条 · 条件许可行为](条文补录901.lean#L1169) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L628) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 49 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 51 条 · 何时开始施行](条文补录14204.lean#L1203) |
| [天津市实施《中华人民共和国母婴保健法》办法](原文/天津市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4) | 41 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L971) · [2](天津市实施《中华人民共和国母婴保健法》办法.lean#L11) · [第 3 条 · 义务](行为规范002.lean#L692) · [第 4 条 · 职责分工事项](条文补录801.lean#L806) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 9 条 · 条件义务](条文补录401.lean#L1640) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [13](天津市实施《中华人民共和国母婴保健法》办法.lean#L25) · [第 14 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 17 条 · 条件义务](条文补录401.lean#L1653) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L519) · [第 19 条 · 任一情形](条文补录002.lean#L1145) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 21 条 · 条件义务](条文补录401.lean#L1666) · [22](天津市实施《中华人民共和国母婴保健法》办法.lean#L41) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 24 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 26 条 · 义务](行为规范002.lean#L696) · [第 27 条 · 并列行为核对](条文补录2301.lean#L698) · [第 28 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 29 条 · 日数余量](条文补录002.lean#L1162) · [第 30 条 · 期限余量](数值规则.lean#L751) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 33 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [34](天津市实施《中华人民共和国母婴保健法》办法.lean#L65) · [第 35 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 36 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L79) · [第 37 条 · 罚款区间](条文补录002.lean#L1176) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 40 条 · 条件许可行为](条文补录14819.lean#L12) · [第 41 条 · 何时开始施行](条文补录14401.lean#L87) |
| [天津市实施《中华人民共和国水土保持法》办法](原文/天津市实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 义务](行为规范002.lean#L703) · [第 5 条 · 义务](行为规范002.lean#L707) · [第 6 条 · 直接负责事项](条文补录801.lean#L821) · [第 7 条 · 义务](行为规范002.lean#L711) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 10 条 · 义务](行为规范002.lean#L715) · [第 11 条 · 协调关系核对](条文补录2701.lean#L545) · [第 12 条 · 义务](行为规范002.lean#L719) · [第 13 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L385) · [第 16 条 · 编制文件](条文补录1601.lean#L896) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L373) · [第 20 条 · 分句条件义务](条文补录601.lean#L1574) · [第 21 条 · 条件义务](条文补录401.lean#L1679) · [22](天津市实施《中华人民共和国水土保持法》办法.lean#L11) · [第 23 条 · 义务](行为规范002.lean#L723) · [第 24 条 · 条件义务](条文补录401.lean#L1692) · [第 25 条 · 罚款区间](数值规则.lean#L765) · [第 26 条 · 罚款区间](条文补录002.lean#L1189) · [第 27 条 · 罚款区间](条文补录002.lean#L1202) · [第 28 条 · 何时开始施行](条文补录14204.lean#L1217) |
| [天津市实施《中华人民共和国种子法》办法](原文/天津市实施《中华人民共和国种子法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a) | 51 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 4 条 · 义务](行为规范002.lean#L761) · [第 5 条 · 义务](行为规范002.lean#L765) · [第 6 条 · 义务](行为规范002.lean#L769) · [第 7 条 · 周期办理](条文补录1201.lean#L1261) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 10 条 · 实际情况和需要核对](条文补录7401.lean#L446) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L922) · [12](天津市实施《中华人民共和国种子法》办法.lean#L11) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 14 条 · 并列四项任务](条文补录1101.lean#L1430) · [第 15 条 · 并列三项任务](条文补录1101.lean#L1443) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 17 条 · 完整引文语境下的选择办理](条文补录17801.lean#L263) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 21 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [22](天津市实施《中华人民共和国种子法》办法.lean#L30) · [第 23 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L96) · [第 24 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L164) · [第 25 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L51) · [第 26 条 · 主体许可行为](条文补录901.lean#L1182) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 29 条 · 义务](行为规范002.lean#L773) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1587) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 32 条 · 义务](行为规范002.lean#L777) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L1600) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L236) · [第 35 条 · 条件许可行为](条文补录901.lean#L1195) · [第 36 条 · 可选办理方式](条文补录3101.lean#L894) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L908) · [第 39 条 · 并列两项任务](条文补录1101.lean#L1469) · [40](天津市实施《中华人民共和国种子法》办法.lean#L44) · [第 41 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L1342) · [43](天津市实施《中华人民共和国种子法》办法.lean#L58) · [第 44 条 · 鼓励和支持措施的记录](条文补录21101.lean#L392) · [第 45 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 46 条 · 罚款区间](条文补录002.lean#L1362) · [第 47 条 · 罚款区间](数值规则.lean#L791) · [第 48 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 49 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 50 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 51 条 · 何时开始施行](条文补录14401.lean#L104) |
| [天津市实施《中华人民共和国老年人权益保障法》办法](原文/天津市实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59) | 21 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L119) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 5 条 · 分项义务](条文补录301.lean#L1806) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 7 条 · 两条可选路径核对](条文补录5301.lean#L109) · [第 8 条 · 制定编制主体](条文补录2201.lean#L779) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 10 条 · 阶段义务](条文补录501.lean#L704) · [第 11 条 · 依规办理核对](条文补录3801.lean#L404) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 14 条 · 各级职责](条文补录701.lean#L937) · [15](天津市实施《中华人民共和国老年人权益保障法》办法.lean#L11) · [第 16 条 · 制定编制主体](条文补录2201.lean#L792) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 18 条 · 各级职责](条文补录701.lean#L950) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L415) · [第 21 条 · 何时开始施行](条文补录14204.lean#L1245) |
| [天津市实施《中华人民共和国集会游行示威法》办法](原文/天津市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L418) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L352) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 6 条 · 禁止事项正反记录核对](条文补录9701.lean#L1092) · [7](天津市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [8](天津市实施《中华人民共和国集会游行示威法》办法.lean#L25) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L536) · [第 10 条 · 阶段义务](条文补录501.lean#L717) · [第 11 条 · 条件义务](条文补录401.lean#L1744) · [第 12 条 · 分句条件义务](条文补录601.lean#L1613) · [第 13 条 · 日数余量](条文补录002.lean#L1375) · [第 14 条 · 条件义务](条文补录401.lean#L1757) · [第 15 条 · 可选决策程序](条文补录3101.lean#L922) · [第 16 条 · 任一情形](条文补录002.lean#L1389) · [第 17 条 · 日数余量](条文补录002.lean#L1406) · [第 18 条 · 期限余量](数值规则.lean#L804) · [第 19 条 · 并列行为核对](条文补录2301.lean#L740) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L1523) · [22](天津市实施《中华人民共和国集会游行示威法》办法.lean#L39) · [第 23 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 24 条 · 批准或同意等前提](条文补录501.lean#L730) · [第 25 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L121) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 28 条 · 义务和义务分句分别核对](条文补录10301.lean#L188) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 30 条 · 条件权利行使](条文补录901.lean#L1208) · [第 31 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L266) · [第 32 条 · 须事先办理手续](条文补录1301.lean#L858) · [第 33 条 · 追责前提及认定核对](条文补录13701.lean#L353) · [第 34 条 · 何时开始施行](条文补录14401.lean#L118) |
| [天津市实施宪法宣誓制度办法](原文/天津市实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9) | 10 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L318) · [第 2 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 3 条 · 地方宣誓条款的承诺次序](条文补录32503.lean#L8) · [第 4 条 · 组织实施主体](条文补录2201.lean#L805) · [第 5 条 · 组织实施主体](条文补录2201.lean#L818) · [第 6 条 · 组织实施主体](条文补录2201.lean#L831) · [第 7 条 · 组织实施主体](条文补录2201.lean#L844) · [第 8 条 · 组织实施主体](条文补录2201.lean#L857) · [9](天津市实施宪法宣誓制度办法.lean#L11) · [第 10 条 · 何时开始施行](条文补录14204.lean#L1262) |
| [天津市审计监督条例](原文/天津市审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8) | 34 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L336) · [第 2 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 3 条 · 可选行为记录](条文补录9901.lean#L487) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [7](天津市审计监督条例.lean#L11) · [第 8 条 · 可选办理方式](条文补录3101.lean#L936) · [第 9 条 · 义务](行为规范002.lean#L784) · [第 10 条 · 可选行为记录](条文补录9901.lean#L506) · [第 11 条 · 行使条件与完整事项](条文补录2101.lean#L532) · [第 12 条 · 制定编制主体](条文补录2201.lean#L870) · [第 13 条 · 规定要求核对](条文补录1401.lean#L780) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L430) · [第 16 条 · 并列义务](条文补录401.lean#L1770) · [第 17 条 · 条件义务](条文补录401.lean#L1783) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 19 条 · 义务](行为规范002.lean#L788) · [第 20 条 · 条件许可行为](条文补录901.lean#L1221) · [第 21 条 · 阶段义务](条文补录501.lean#L743) · [第 22 条 · 工作日数余量](条文补录002.lean#L1419) · [第 23 条 · 分项义务](条文补录301.lean#L1829) · [第 24 条 · 日数余量](条文补录002.lean#L1433) · [第 25 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 27 条 · 期限余量](数值规则.lean#L817) · [第 28 条 · 工作日数余量](条文补录002.lean#L1446) · [第 29 条 · 日数余量](条文补录002.lean#L1460) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 32 条 · 条件许可行为](条文补录901.lean#L1234) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 34 条 · 何时开始施行](条文补录14204.lean#L1276) |
| [天津市家庭医生签约服务若干规定](原文/天津市家庭医生签约服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538) | 19 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 3 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 4 条 · 政策表述与资格](条文补录1901.lean#L1889) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [7](天津市家庭医生签约服务若干规定.lean#L11) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1361) · [第 9 条 · 完整引文语境下的履行义务](条文补录17801.lean#L281) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L1300) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 13 条 · 加强工作](条文补录1701.lean#L818) · [第 14 条 · 加强工作](条文补录1701.lean#L831) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L987) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L728) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L554) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 19 条 · 何时开始施行](条文补录14204.lean#L1318) |
| [天津市少数民族权益保障规定](原文/天津市少数民族权益保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 4 条 · 职责分工事项](条文补录801.lean#L896) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L1380) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1534) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1339) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L642) · [10](天津市少数民族权益保障规定.lean#L11) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L590) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L487) · [第 14 条 · 并列行为核对](条文补录2301.lean#L768) · [第 15 条 · 条件义务](条文补录402.lean#L28) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L657) · [第 19 条 · 条件义务](条文补录402.lean#L41) · [第 20 条 · 各级职责](条文补录701.lean#L963) · [第 21 条 · 各级职责](条文补录701.lean#L976) · [第 22 条 · 各级职责](条文补录701.lean#L989) · [第 23 条 · 各级职责](条文补录701.lean#L1002) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 25 条 · 各级职责](条文补录701.lean#L1015) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 27 条 · 各级职责](条文补录701.lean#L1028) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 29 条 · 何时开始施行](条文补录14204.lean#L1332) |
| [天津市市场主体登记管理若干规定](原文/天津市市场主体登记管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429) | 19 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L372) · [第 2 条 · 地域和事项](条文补录302.lean#L167) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 4 条 · 加强工作](条文补录1701.lean#L844) · [第 5 条 · 与字限定与同案行为核对](条文补录8101.lean#L296) · [第 6 条 · 前件合读与禁止行为](条文补录15301.lean#L1613) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 8 条 · 两条可选路径核对](条文补录5301.lean#L123) · [9](天津市市场主体登记管理若干规定.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L1665) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 12 条 · 登记备案要求](条文补录2401.lean#L336) · [第 13 条 · 办理程度核对](条文补录2501.lean#L689) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L702) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L181) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 17 条 · 支持事项](条文补录1501.lean#L1412) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 19 条 · 何时开始施行](条文补录14204.lean#L1360) |
| [天津市平安建设条例](原文/天津市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 地域和事项](条文补录302.lean#L199) · [第 3 条 · 并列原则核对](条文补录1401.lean#L871) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L419) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L702) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L1052) · [第 8 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L1065) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L449) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1573) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L1080) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 15 条 · 村居委员会职责](条文补录701.lean#L1093) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1586) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L1440) · [第 19 条 · 各级职责](条文补录701.lean#L1106) · [20](天津市平安建设条例.lean#L11) · [21](天津市平安建设条例.lean#L54) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [23](天津市平安建设条例.lean#L68) · [第 24 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 25 条 · 两项禁止](条文补录601.lean#L1691) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 27 条 · 普遍禁止](条文补录701.lean#L1119) · [第 28 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 29 条 · 制度建设动作核对](条文补录7201.lean#L431) · [第 30 条 · 分句条件义务](条文补录601.lean#L1704) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L715) · [第 33 条 · 会同办理](条文补录1201.lean#L1417) · [第 34 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 35 条 · 组织活动](条文补录1701.lean#L870) · [第 36 条 · 各级职责](条文补录701.lean#L1132) · [第 37 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L1078) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 40 条 · 及时办理](条文补录1201.lean#L1430) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L446) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 43 条 · 制度建设动作核对](条文补录7201.lean#L461) · [第 44 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 45 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 46 条 · 各级职责](条文补录701.lean#L1145) · [第 47 条 · 并列两项任务](条文补录1101.lean#L1599) · [第 48 条 · 分句条件义务](条文补录601.lean#L1717) · [第 49 条 · 加强工作](条文补录1701.lean#L883) · [第 50 条 · 加强工作](条文补录1701.lean#L896) · [第 51 条 · 并列三项任务](条文补录1101.lean#L1612) · [第 52 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 53 条 · 机构身份与应办事项记录](条文补录13401.lean#L82) · [第 54 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 55 条 · 职责分工事项](条文补录801.lean#L941) · [第 56 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 57 条 · 并列四项任务](条文补录1101.lean#L1638) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 59 条 · 工作措施与目标分列核对](条文补录15003.lean#L12) · [60](天津市平安建设条例.lean#L82) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 62 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 63 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 66 条 · 何时开始施行](条文补录14204.lean#L1391) |
| [天津市建筑节约能源条例](原文/天津市建筑节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 3 条 · 行动与明示依据核对](条文补录2501.lean#L728) · [第 4 条 · 加强工作](条文补录1701.lean#L909) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 8 条 · 义务](行为规范002.lean#L1028) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L964) · [第 11 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 12 条 · 义务](行为规范002.lean#L1032) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L488) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L754) · [第 15 条 · 义务](行为规范002.lean#L1036) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L741) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L754) · [第 18 条 · 义务](行为规范002.lean#L1040) · [第 19 条 · 义务](行为规范002.lean#L1044) · [第 20 条 · 标准规范核对](条文补录1401.lean#L897) · [第 21 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 23 条 · 并列行为核对](条文补录2301.lean#L796) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 26 条 · 制定编制主体](条文补录2201.lean#L948) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L767) · [第 28 条 · 标准规范核对](条文补录1401.lean#L910) · [第 29 条 · 标准规范核对](条文补录1401.lean#L923) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 31 条 · 事前履责分支核对](条文补录3701.lean#L782) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L796) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L732) · [第 34 条 · 直接负责事项](条文补录801.lean#L986) · [第 35 条 · 标准规范核对](条文补录1401.lean#L936) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L626) · [38](天津市建筑节约能源条例.lean#L11) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 40 条 · 直接负责事项](条文补录801.lean#L1001) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 43 条 · 分句条件义务](条文补录601.lean#L1782) · [第 44 条 · 义务](行为规范002.lean#L1048) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 46 条 · 义务](行为规范002.lean#L1052) · [第 47 条 · 分项义务](条文补录302.lean#L256) · [第 48 条 · 首项明确行为的行使权利](条文补录18401.lean#L130) · [第 49 条 · 会同办理](条文补录1201.lean#L1456) · [第 50 条 · 工作日数余量](条文补录002.lean#L2156) · [第 51 条 · 罚款区间](条文补录002.lean#L2169) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 53 条 · 罚款区间](条文补录002.lean#L2182) · [第 54 条 · 罚款区间](条文补录002.lean#L2199) · [第 55 条 · 罚款区间](条文补录002.lean#L2212) · [第 56 条 · 罚款区间](数值规则.lean#L912) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 58 条 · 何时开始施行](条文补录14204.lean#L1419) |
| [天津市建设工程施工安全管理条例](原文/天津市建设工程施工安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L446) · [第 3 条 · 直接负责事项](条文补录801.lean#L1016) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1104) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 8 条 · 禁止](行为规范002.lean#L1059) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 10 条 · 期限余量](数值规则.lean#L925) · [第 11 条 · 两项禁止](条文补录601.lean#L1795) · [第 12 条 · 义务](行为规范002.lean#L1063) · [第 13 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L101) · [第 14 条 · 义务](行为规范002.lean#L1067) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 16 条 · 必经手续要求](条文补录3501.lean#L69) · [第 17 条 · 数量下限](条文补录101.lean#L1098) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 20 条 · 义务](行为规范002.lean#L1071) · [第 21 条 · 义务](行为规范002.lean#L1075) · [第 22 条 · 分句条件义务](条文补录601.lean#L1808) · [第 23 条 · 义务](行为规范002.lean#L1079) · [第 24 条 · 义务](行为规范002.lean#L1083) · [第 25 条 · 义务](行为规范002.lean#L1087) · [第 26 条 · 并列行为核对](条文补录2301.lean#L810) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1821) · [第 28 条 · 义务](行为规范002.lean#L1091) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 30 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 31 条 · 义务](行为规范002.lean#L1095) · [32](天津市建设工程施工安全管理条例.lean#L11) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L14) · [第 34 条 · 并列行为核对](条文补录2301.lean#L824) · [第 35 条 · 义务](行为规范002.lean#L1099) · [第 36 条 · 阶段义务](条文补录501.lean#L808) · [第 37 条 · 任一情形](条文补录002.lean#L2225) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 39 条 · 事前手续条件分支](条文补录3501.lean#L83) · [第 40 条 · 阶段义务](条文补录501.lean#L821) · [第 41 条 · 义务](行为规范002.lean#L1103) · [第 42 条 · 分项义务](条文补录302.lean#L278) · [第 43 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 44 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 45 条 · 工作日数余量](条文补录002.lean#L2241) · [第 46 条 · 义务](行为规范002.lean#L1107) · [第 47 条 · 罚款区间](条文补录002.lean#L2254) · [第 48 条 · 罚款区间](条文补录002.lean#L2272) · [第 49 条 · 罚款区间](条文补录002.lean#L2289) · [第 50 条 · 罚款区间](条文补录002.lean#L2305) · [第 51 条 · 任一情形](条文补录002.lean#L2318) · [第 52 条 · 罚款区间](条文补录002.lean#L2334) · [第 53 条 · 罚款区间](条文补录002.lean#L2347) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 55 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 56 条 · 追责前提及认定核对](条文补录13701.lean#L407) · [第 57 条 · 条件许可行为](条文补录901.lean#L1325) · [第 58 条 · 列明范围的单向归入](条文补录19401.lean#L122) · [第 59 条 · 何时开始施行](条文补录14204.lean#L1433) |
| [天津市征兵工作若干规定](原文/天津市征兵工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [3](天津市征兵工作若干规定.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [5](天津市征兵工作若干规定.lean#L75) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 8 条 · 义务](行为规范002.lean#L1145) · [9](天津市征兵工作若干规定.lean#L26) · [第 10 条 · 义务](行为规范002.lean#L1149) · [11](天津市征兵工作若干规定.lean#L44) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 13 条 · 义务](行为规范002.lean#L1153) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 16 条 · 组织实施主体](条文补录2201.lean#L961) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 18 条 · 分句条件义务](条文补录602.lean#L53) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L283) · [第 20 条 · 明确转引的办理依据及事项](条文补录21601.lean#L106) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 22 条 · 数量下限](条文补录101.lean#L1109) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 24 条 · 阶段义务](条文补录501.lean#L847) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L299) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 27 条 · 分句条件义务](条文补录602.lean#L66) · [第 28 条 · 制定编制主体](条文补录2201.lean#L974) · [第 29 条 · 罚款区间](数值规则.lean#L964) · [第 30 条 · 罚款区间](条文补录003.lean#L28) · [第 31 条 · 罚款区间](条文补录003.lean#L42) · [第 32 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L130) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1352) · [第 35 条 · 何时开始施行](条文补录003.lean#L55) |
| [天津市志愿服务条例](原文/天津市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1130) · [第 6 条 · 直接负责事项](条文补录801.lean#L1031) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [9](天津市志愿服务条例.lean#L11) · [第 10 条 · 为字限定与同案行为核对](条文补录8101.lean#L326) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 12 条 · 分项义务](条文补录302.lean#L318) · [13](天津市志愿服务条例.lean#L28) · [第 14 条 · 并列行为核对](条文补录2301.lean#L838) · [第 15 条 · 清单义务适用](条文补录2001.lean#L223) · [第 16 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L597) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 19 条 · 规定要求核对](条文补录1401.lean#L962) · [20](天津市志愿服务条例.lean#L61) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L27) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L1006) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 24 条 · 可选办理方式](条文补录3101.lean#L1020) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 26 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L317) · [第 27 条 · 分句条件义务](条文补录602.lean#L79) · [第 28 条 · 当时履责分支核对](条文补录3701.lean#L838) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 30 条 · 义务与禁止](条文补录602.lean#L92) · [第 31 条 · 可选办理方式](条文补录3101.lean#L1034) · [第 32 条 · 普遍禁止](条文补录701.lean#L1158) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 34 条 · 及时办理](条文补录1201.lean#L1482) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 36 条 · 主体许可行为](条文补录901.lean#L1377) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L1418) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L491) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L41) · [第 43 条 · 明示途径核对](条文补录2701.lean#L571) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L443) · [第 45 条 · 何时开始施行](条文补录14204.lean#L1461) |
| [天津市房地产交易管理条例](原文/天津市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L390) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 原则适用核对](条文补录3801.lean#L474) · [第 4 条 · 职责分工事项](条文补录801.lean#L1046) · [第 5 条 · 义务](行为规范003.lean#L12) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L506) · [第 7 条 · 制定编制主体](条文补录2201.lean#L987) · [第 8 条 · 义务](行为规范003.lean#L16) · [第 9 条 · 按项核对可选方式](条文补录9301.lean#L505) · [10](天津市房地产交易管理条例.lean#L11) · [第 11 条 · 比例下限](条文补录101.lean#L1122) · [第 12 条 · 期限余量](数值规则.lean#L977) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 15 条 · 如实提供](条文补录1201.lean#L1495) · [第 16 条 · 阶段义务](条文补录501.lean#L860) · [第 17 条 · 义务](行为规范003.lean#L20) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L522) · [第 19 条 · 如实提供](条文补录1201.lean#L1508) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L371) · [第 22 条 · 分句条件义务](条文补录602.lean#L105) · [第 23 条 · 工作日数余量](条文补录003.lean#L68) · [第 24 条 · 义务](行为规范003.lean#L24) · [第 25 条 · 日数余量](条文补录003.lean#L83) · [第 26 条 · 日数余量](条文补录003.lean#L97) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 28 条 · 义务](行为规范003.lean#L28) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 31 条 · 义务](行为规范003.lean#L32) · [第 32 条 · 禁止行为](条文补录003.lean#L111) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 34 条 · 罚款区间](条文补录003.lean#L131) · [第 35 条 · 责令事项核对](条文补录2601.lean#L264) · [第 36 条 · 罚款区间](条文补录003.lean#L144) · [第 37 条 · 罚款区间](条文补录003.lean#L157) · [第 38 条 · 处罚条件及认定核对](条文补录13701.lean#L461) · [第 39 条 · 处罚条件及认定核对](条文补录13701.lean#L479) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 41 条 · 条件许可行为](条文补录901.lean#L1390) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 43 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 44 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 45 条 · 何时开始施行](条文补录14204.lean#L1475) |
| [天津市房屋安全使用管理条例](原文/天津市房屋安全使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [2](天津市房屋安全使用管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L488) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 5 条 · 禁止行为](条文补录003.lean#L174) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L852) · [第 7 条 · 向字限定与同案行为核对](条文补录8101.lean#L341) · [第 8 条 · 条件禁止](条文补录402.lean#L106) · [第 9 条 · 清单义务适用](条文补录2001.lean#L237) · [第 10 条 · 条件义务](条文补录402.lean#L119) · [第 11 条 · 阶段义务](条文补录501.lean#L873) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 13 条 · 分句条件义务](条文补录602.lean#L118) · [第 14 条 · 周期办理](条文补录1201.lean#L1521) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L131) · [第 16 条 · 阶段义务](条文补录501.lean#L886) · [第 17 条 · 条件义务](条文补录402.lean#L132) · [18](天津市房屋安全使用管理条例.lean#L24) · [第 19 条 · 明示必要前提与行为顺序](条文补录23301.lean#L40) · [第 20 条 · 条件义务](条文补录402.lean#L145) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 22 条 · 分句条件义务](条文补录602.lean#L131) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 24 条 · 义务](行为规范003.lean#L39) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L144) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L300) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L157) · [第 29 条 · 条件下的两项义务](条文补录602.lean#L170) · [第 30 条 · 罚款区间](条文补录003.lean#L193) · [第 31 条 · 罚款区间](数值规则.lean#L990) · [第 32 条 · 罚款区间](条文补录003.lean#L210) · [第 33 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L66) · [第 34 条 · 罚款区间](条文补录003.lean#L223) · [第 35 条 · 条件许可行为](条文补录901.lean#L1403) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 37 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 38 条 · 何时开始施行](条文补录14205.lean#L14) |
| [天津市招标投标条例](原文/天津市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L502) · [第 3 条 · 职责分工事项](条文补录801.lean#L1061) · [第 4 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 8 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L151) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 11 条 · 分句条件义务](条文补录602.lean#L183) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 14 条 · 两项禁止](条文补录602.lean#L196) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L142) · [第 17 条 · 全部条件](条文补录003.lean#L236) · [第 18 条 · 全部条件](条文补录003.lean#L254) · [第 19 条 · 周期办理](条文补录1201.lean#L1534) · [第 20 条 · 可选办理方式](条文补录3101.lean#L1048) · [第 21 条 · 分项义务](条文补录302.lean#L338) · [第 22 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L147) · [第 23 条 · 分项义务](条文补录302.lean#L358) · [第 24 条 · 条件义务](条文补录402.lean#L158) · [第 25 条 · 条件义务](条文补录402.lean#L171) · [第 26 条 · 同句分段核对权利与禁止](条文补录13001.lean#L84) · [第 27 条 · 按项核对明列禁止](条文补录9301.lean#L556) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L1292) · [第 29 条 · 条件权利行使](条文补录901.lean#L1416) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 31 条 · 任一情形](条文补录003.lean#L273) · [第 32 条 · 义务](行为规范003.lean#L46) · [第 33 条 · 条件义务](条文补录402.lean#L184) · [第 34 条 · 日数余量](条文补录003.lean#L290) · [第 35 条 · 日数余量](条文补录003.lean#L304) · [第 36 条 · 义务](行为规范003.lean#L50) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 39 条 · 期限余量](数值规则.lean#L1003) · [40](天津市招标投标条例.lean#L11) · [第 41 条 · 工作日数余量](条文补录003.lean#L324) · [第 42 条 · 日数余量](条文补录003.lean#L338) · [第 43 条 · 权利和义务分句分别核对](条文补录10301.lean#L220) · [第 44 条 · 罚款区间](条文补录003.lean#L354) · [第 45 条 · 罚款区间](条文补录003.lean#L373) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 48 条 · 何时开始施行](条文补录14205.lean#L28) |
| [天津市拥军优属条例](原文/天津市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03) | 36 | [1](天津市拥军优属条例.lean#L11) · [第 2 条 · 行动合法性核对](条文补录2501.lean#L793) · [3](天津市拥军优属条例.lean#L25) · [第 4 条 · 义务](行为规范003.lean#L57) · [第 5 条 · 办理管理主体](条文补录2201.lean#L1000) · [第 6 条 · 直接负责事项](条文补录801.lean#L1076) · [第 7 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 8 条 · 义务](行为规范003.lean#L61) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L207) · [第 10 条 · 义务](行为规范003.lean#L65) · [第 11 条 · 义务](行为规范003.lean#L69) · [第 12 条 · 义务](行为规范003.lean#L73) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L29) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 16 条 · 各级职责](条文补录701.lean#L1171) · [17](天津市拥军优属条例.lean#L39) · [第 18 条 · 义务](行为规范003.lean#L77) · [第 19 条 · 义务](行为规范003.lean#L81) · [20](天津市拥军优属条例.lean#L54) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L792) · [第 22 条 · 义务](行为规范003.lean#L85) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L880) · [第 24 条 · 义务](行为规范003.lean#L89) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 26 条 · 义务](行为规范003.lean#L93) · [第 27 条 · 分句条件义务](条文补录602.lean#L209) · [第 28 条 · 条件义务](条文补录402.lean#L197) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1524) · [30](天津市拥军优属条例.lean#L68) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L807) · [第 32 条 · 义务](行为规范003.lean#L97) · [第 33 条 · 条件下的义务与禁止](条文补录602.lean#L222) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1404) · [35](天津市拥军优属条例.lean#L111) · [第 36 条 · 何时开始施行](条文补录003.lean#L393) |
| [天津市控制吸烟条例](原文/天津市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 地域和事项](条文补录302.lean#L378) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 4 条 · 分项义务](条文补录302.lean#L395) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [第 6 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L522) · [第 7 条 · 正向行为及其限定核对](条文补录14823.lean#L12) · [第 8 条 · 行使选择权的主体范围](条文补录27201.lean#L51) · [9](天津市控制吸烟条例.lean#L11) · [第 10 条 · 前件合读与禁止行为](条文补录15302.lean#L47) · [第 11 条 · 分项义务](条文补录302.lean#L415) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L281) · [第 13 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [第 14 条 · 义务](行为规范003.lean#L104) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1538) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L1437) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L468) · [第 18 条 · 义务](行为规范003.lean#L108) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 20 条 · 义务](行为规范003.lean#L112) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 22 条 · 任一情形](条文补录003.lean#L406) · [第 23 条 · 限期指令核对](条文补录2601.lean#L278) · [第 24 条 · 罚款区间](数值规则.lean#L1017) · [第 25 条 · 任一情形](条文补录003.lean#L423) · [第 26 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L138) · [第 27 条 · 何时开始施行](条文补录14205.lean#L42) |
| [天津市推进京津冀社会保障卡一卡通规定](原文/天津市推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 5 条 · 加强工作](条文补录1701.lean#L922) · [第 6 条 · 直接负责事项](条文补录801.lean#L1091) · [第 7 条 · 公示公开要求](条文补录2401.lean#L362) · [8](天津市推进京津冀社会保障卡一卡通规定.lean#L11) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L296) · [第 10 条 · 前件合读与选择办理](条文补录15302.lean#L65) · [第 11 条 · 首项明确行为的选择办理](条文补录18401.lean#L181) · [第 12 条 · 可选行为记录](条文补录9901.lean#L544) · [13](天津市推进京津冀社会保障卡一卡通规定.lean#L27) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1456) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 18 条 · 阶段义务](条文补录501.lean#L899) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 21 条 · 并列五项任务](条文补录1101.lean#L1651) · [第 22 条 · 会同职责核对](条文补录2801.lean#L793) · [第 23 条 · 阶段义务](条文补录501.lean#L912) · [第 24 条 · 责令事项核对](条文补录2601.lean#L292) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 26 条 · 何时开始施行](条文补录14205.lean#L56) |
| [天津市推进北方国际航运枢纽建设条例](原文/天津市推进北方国际航运枢纽建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L173) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L981) · [第 4 条 · 直接负责事项](条文补录801.lean#L1106) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1664) · [第 6 条 · 明示预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 并列四项任务](条文补录1101.lean#L1677) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1475) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1000) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1332) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1690) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L806) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L69) · [第 17 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L1494) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L1513) · [24](天津市推进北方国际航运枢纽建设条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L1532) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1742) · [第 29 条 · 支持事项](条文补录1501.lean#L1552) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 31 条 · 会同办理](条文补录1201.lean#L1547) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L153) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L1551) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L1570) · [第 39 条 · 并列四项任务](条文补录1101.lean#L1755) · [第 40 条 · 配合职责核对](条文补录2801.lean#L819) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1019) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 43 条 · 地方治理明确措施的记录](条文补录21101.lean#L487) · [第 44 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 45 条 · 支持事项](条文补录1501.lean#L1594) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1768) · [第 47 条 · 何时开始施行](条文补录14205.lean#L73) |
| [天津市教育督导条例](原文/天津市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 3 条 · 加强工作](条文补录1701.lean#L948) · [第 4 条 · 分项义务](条文补录302.lean#L455) · [第 5 条 · 加强工作](条文补录1701.lean#L961) · [6](天津市教育督导条例.lean#L11) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 8 条 · 分句条件义务](条文补录602.lean#L248) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 11 条 · 数量下限](条文补录101.lean#L1143) · [第 12 条 · 及时办理](条文补录1201.lean#L1573) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1412) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L356) · [第 15 条 · 数量下限](条文补录101.lean#L1154) · [第 16 条 · 日数余量](条文补录003.lean#L508) · [第 17 条 · 期限余量](数值规则.lean#L1030) · [第 18 条 · 社会公开](条文补录1201.lean#L1586) · [第 19 条 · 将字限定与同案行为核对](条文补录8101.lean#L371) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 22 条 · 何时开始施行](条文补录14205.lean#L101) |
| [天津市文明行为促进条例](原文/天津市文明行为促进条例.md) | [法源](https://www.tjftz.gov.cn/contents/7221/383822.html) | 81 | [1](天津市文明行为促进条例.lean#L99) · [2](天津市文明行为促进条例.lean#L120) · [3](天津市文明行为促进条例.lean#L139) · [4](天津市文明行为促进条例.lean#L156) · [5](天津市文明行为促进条例.lean#L178) · [6](天津市文明行为促进条例.lean#L196) · [7](天津市文明行为促进条例.lean#L213) · [8](天津市文明行为促进条例.lean#L235) · [9](天津市文明行为促进条例.lean#L255) · [10](天津市文明行为促进条例.lean#L276) · [11](天津市文明行为促进条例.lean#L292) · [12](天津市文明行为促进条例.lean#L310) · [13](天津市文明行为促进条例.lean#L326) · [14](天津市文明行为促进条例.lean#L343) · [15](天津市文明行为促进条例.lean#L361) · [16](天津市文明行为促进条例.lean#L383) · [17](天津市文明行为促进条例.lean#L401) · [18](天津市文明行为促进条例.lean#L419) · [19](天津市文明行为促进条例.lean#L441) · [20](天津市文明行为促进条例.lean#L463) · [21](天津市文明行为促进条例.lean#L484) · [22](天津市文明行为促进条例.lean#L501) · [23](天津市文明行为促进条例.lean#L518) · [24](天津市文明行为促进条例.lean#L540) · [25](天津市文明行为促进条例.lean#L563) · [26](天津市文明行为促进条例.lean#L581) · [27](天津市文明行为促进条例.lean#L596) · [28](天津市文明行为促进条例.lean#L620) · [29](天津市文明行为促进条例.lean#L641) · [30](天津市文明行为促进条例.lean#L656) · [31](天津市文明行为促进条例.lean#L677) · [32](天津市文明行为促进条例.lean#L693) · [33](天津市文明行为促进条例.lean#L708) · [34](天津市文明行为促进条例.lean#L730) · [35](天津市文明行为促进条例.lean#L746) · [36](天津市文明行为促进条例.lean#L762) · [37](天津市文明行为促进条例.lean#L778) · [38](天津市文明行为促进条例.lean#L796) · [39](天津市文明行为促进条例.lean#L812) · [40](天津市文明行为促进条例.lean#L828) · [41](天津市文明行为促进条例.lean#L845) · [42](天津市文明行为促进条例.lean#L865) · [43](天津市文明行为促进条例.lean#L886) · [44](天津市文明行为促进条例.lean#L908) · [45](天津市文明行为促进条例.lean#L926) · [46](天津市文明行为促进条例.lean#L942) · [47](天津市文明行为促进条例.lean#L960) · [48](天津市文明行为促进条例.lean#L977) · [49](天津市文明行为促进条例.lean#L994) · [50](天津市文明行为促进条例.lean#L1011) · [51](天津市文明行为促进条例.lean#L1028) · [52](天津市文明行为促进条例.lean#L1045) · [53](天津市文明行为促进条例.lean#L1068) · [54](天津市文明行为促进条例.lean#L1083) · [55](天津市文明行为促进条例.lean#L1106) · [56](天津市文明行为促进条例.lean#L1122) · [57](天津市文明行为促进条例.lean#L1139) · [58](天津市文明行为促进条例.lean#L43) · [59](天津市文明行为促进条例.lean#L1162) · [60](天津市文明行为促进条例.lean#L1178) · [61](天津市文明行为促进条例.lean#L1196) · [62](天津市文明行为促进条例.lean#L1212) · [63](天津市文明行为促进条例.lean#L1228) · [64](天津市文明行为促进条例.lean#L1244) · [65](天津市文明行为促进条例.lean#L1259) · [66](天津市文明行为促进条例.lean#L1280) · [67](天津市文明行为促进条例.lean#L1303) · [68](天津市文明行为促进条例.lean#L1318) · [69](天津市文明行为促进条例.lean#L1339) · [70](天津市文明行为促进条例.lean#L1354) · [71](天津市文明行为促进条例.lean#L1377) · [72](天津市文明行为促进条例.lean#L1392) · [73](天津市文明行为促进条例.lean#L69) · [74](天津市文明行为促进条例.lean#L1414) · [75](天津市文明行为促进条例.lean#L1436) · [76](天津市文明行为促进条例.lean#L1451) · [77](天津市文明行为促进条例.lean#L1473) · [78](天津市文明行为促进条例.lean#L1489) · [79](天津市文明行为促进条例.lean#L1506) · [80](天津市文明行为促进条例.lean#L1522) · [81](天津市文明行为促进条例.lean#L1538) |
| [天津市旅游促进条例](原文/天津市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 4 条 · 职责分工事项](条文补录801.lean#L1196) · [第 5 条 · 直接负责事项](条文补录801.lean#L1211) · [第 6 条 · 并列五项任务](条文补录1101.lean#L1781) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L222) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L589) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1794) · [第 12 条 · 征求职责核对](条文补录2801.lean#L845) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L1182) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 15 条 · 两项政策用词核对](条文补录6401.lean#L181) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 17 条 · 政策表述与事项](条文补录1902.lean#L195) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L1608) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L223) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L237) · [第 22 条 · 规定要求核对](条文补录1401.lean#L1001) · [第 23 条 · 并列四项任务](条文补录1101.lean#L1807) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 25 条 · 所据情况和办理记录](条文补录10901.lean#L386) · [第 26 条 · 协同职责核对](条文补录2801.lean#L858) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1820) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 29 条 · 工作措施与目标分列核对](条文补录14820.lean#L50) · [第 30 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L1608) · [第 32 条 · 加强工作](条文补录1701.lean#L974) · [第 33 条 · 并列两项任务](条文补录1102.lean#L13) · [第 34 条 · 并列原则分项复核](条文补录5901.lean#L371) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L265) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L279) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1038) · [第 38 条 · 会同办理](条文补录1201.lean#L1612) · [第 39 条 · 两项政策用词核对](条文补录6401.lean#L200) · [第 40 条 · 会同办理义务核对](条文补录4401.lean#L108) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1622) · [42](天津市旅游促进条例.lean#L11) · [第 43 条 · 加强工作](条文补录1701.lean#L987) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 45 条 · 办理程度核对](条文补录2501.lean#L845) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 47 条 · 决定审批主体](条文补录2201.lean#L1013) · [第 48 条 · 并列行为核对](条文补录2301.lean#L894) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L293) · [第 50 条 · 会同办理](条文补录1201.lean#L1625) · [第 51 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 52 条 · 分工和事项分别核对](条文补录6801.lean#L340) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L497) · [第 55 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 56 条 · 何时开始施行](条文补录14205.lean#L129) |
| [天津市村民委员会选举办法](原文/天津市村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 条件与规范方向核对](条文补录7001.lean#L311) · [第 3 条 · 数量上限](条文补录101.lean#L1232) · [第 4 条 · 普遍禁止](条文补录701.lean#L1249) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L662) · [第 6 条 · 直接负责事项](条文补录801.lean#L1256) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L355) · [第 8 条 · 分项义务](条文补录302.lean#L561) · [第 9 条 · 阶段义务](条文补录501.lean#L1016) · [第 10 条 · 条件义务](条文补录402.lean#L379) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 12 条 · 分项义务](条文补录302.lean#L586) · [第 13 条 · 年满周岁](条文补录101.lean#L1244) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 15 条 · 条件义务](条文补录402.lean#L392) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 17 条 · 日数余量](条文补录003.lean#L705) · [第 18 条 · 两条可选路径核对](条文补录5301.lean#L165) · [第 19 条 · 公示公开要求](条文补录2401.lean#L427) · [第 20 条 · 分项义务](条文补录302.lean#L613) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L680) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 23 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L102) · [第 24 条 · 条件许可行为](条文补录901.lean#L1468) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L179) · [第 26 条 · 清单义务适用](条文补录2001.lean#L251) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L698) · [第 28 条 · 阶段义务](条文补录501.lean#L1029) · [第 29 条 · 数量上限](条文补录101.lean#L1255) · [第 30 条 · 可选事项正反记录核对](条文补录9701.lean#L1432) · [第 31 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L264) · [第 32 条 · 单独分句中的选择办理](条文补录16401.lean#L479) · [第 33 条 · 日数余量](条文补录003.lean#L719) · [第 34 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L156) · [第 35 条 · 办理管理主体](条文补录2201.lean#L1039) · [36](天津市村民委员会选举办法.lean#L11) · [第 37 条 · 日数余量](条文补录003.lean#L734) · [第 38 条 · 日数余量](条文补录003.lean#L750) · [第 39 条 · 并列行为核对](条文补录2301.lean#L908) · [第 40 条 · 条件禁止](条文补录402.lean#L405) · [41](天津市村民委员会选举办法.lean#L24) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 43 条 · 任一情形](条文补录003.lean#L765) · [第 44 条 · 当时授权分支核对](条文补录3701.lean#L936) · [第 45 条 · 期限余量](数值规则.lean#L1084) · [第 46 条 · 完整前件与行权分支](条文补录13201.lean#L215) · [第 47 条 · 任一情形](条文补录003.lean#L781) · [第 48 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L368) · [49](天津市村民委员会选举办法.lean#L37) · [第 50 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 51 条 · 何时开始施行](条文补录14205.lean#L143) |
| [天津市标准化条例](原文/天津市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L222) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 4 条 · 义务](行为规范003.lean#L306) · [第 5 条 · 义务](行为规范003.lean#L310) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L420) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L566) · [8](天津市标准化条例.lean#L11) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1722) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L566) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L1452) · [第 13 条 · 分句条件义务](条文补录602.lean#L326) · [第 14 条 · 义务](行为规范003.lean#L314) · [第 15 条 · 义务](行为规范003.lean#L318) · [第 16 条 · 日数余量](条文补录003.lean#L799) · [第 17 条 · 期限余量](数值规则.lean#L1097) · [第 18 条 · 任一情形](条文补录003.lean#L813) · [第 19 条 · 数量上限](条文补录101.lean#L1266) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L405) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 24 条 · 条件义务](条文补录402.lean#L418) · [第 25 条 · 政策表述与事项](条文补录1902.lean#L419) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L433) · [第 27 条 · 义务](行为规范003.lean#L322) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 29 条 · 义务](行为规范003.lean#L326) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1057) · [第 31 条 · 义务](行为规范003.lean#L330) · [第 32 条 · 会同办理义务核对](条文补录4401.lean#L124) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [第 34 条 · 义务](行为规范003.lean#L334) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 37 条 · 何时开始施行](条文补录14205.lean#L160) |
| [天津市档案条例](原文/天津市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域和事项](条文补录302.lean#L633) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 并列四项任务](条文补录1102.lean#L39) · [第 5 条 · 政策表述与事项](条文补录1902.lean#L447) · [第 6 条 · 加强工作](条文补录1701.lean#L1013) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L1692) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L581) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L237) · [第 10 条 · 分项义务](条文补录302.lean#L649) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L1262) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 13 条 · 分项义务](条文补录302.lean#L670) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1076) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L506) · [第 16 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 17 条 · 及时办理](条文补录1201.lean#L1677) · [第 18 条 · 并列行为核对](条文补录2301.lean#L922) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 21 条 · 会同职责核对](条文补录2801.lean#L910) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L1228) · [第 23 条 · 阶段义务](条文补录501.lean#L1042) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L339) · [第 26 条 · 两项禁止](条文补录602.lean#L352) · [第 27 条 · 并列四项任务](条文补录1102.lean#L52) · [第 28 条 · 分句条件义务](条文补录602.lean#L365) · [第 29 条 · 周期办理](条文补录1201.lean#L1690) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L505) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L923) · [33](天津市档案条例.lean#L11) · [第 34 条 · 可选办理方式](条文补录3101.lean#L1076) · [第 35 条 · 并列行为核对](条文补录2301.lean#L936) · [第 36 条 · 规定要求核对](条文补录1401.lean#L1027) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L936) · [第 38 条 · 单项政策用词核对](条文补录6401.lean#L219) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L1234) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 42 条 · 标准规范核对](条文补录1401.lean#L1040) · [第 43 条 · 并列行为核对](条文补录2301.lean#L950) · [第 44 条 · 对字限定与同案行为核对](条文补录8101.lean#L431) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L1720) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L1741) · [第 47 条 · 条件义务](条文补录402.lean#L431) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 49 条 · 会同办理](条文补录1201.lean#L1703) · [第 50 条 · 与字限定与同案行为核对](条文补录8101.lean#L446) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 52 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L176) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 54 条 · 何时开始施行](条文补录14205.lean#L174) |
| [天津市植物保护条例](原文/天津市植物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [2](天津市植物保护条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L544) · [第 4 条 · 原则适用核对](条文补录3801.lean#L558) · [第 5 条 · 义务](行为规范003.lean#L341) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 7 条 · 义务](行为规范003.lean#L345) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L640) · [第 9 条 · 完整引文语境下的履行义务](条文补录17801.lean#L353) · [第 10 条 · 及时办理](条文补录1201.lean#L1716) · [11](天津市植物保护条例.lean#L28) · [第 12 条 · 义务](行为规范003.lean#L349) · [第 13 条 · 义务](行为规范003.lean#L353) · [14](天津市植物保护条例.lean#L55) · [15](天津市植物保护条例.lean#L72) · [第 16 条 · 义务](行为规范003.lean#L357) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 18 条 · 义务](行为规范003.lean#L361) · [19](天津市植物保护条例.lean#L85) · [20](天津市植物保护条例.lean#L107) · [第 21 条 · 义务](行为规范003.lean#L365) · [第 22 条 · 同句分段核对义务与义务](条文补录15002.lean#L12) · [第 23 条 · 义务](行为规范003.lean#L369) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L236) · [第 25 条 · 并列主体禁令核对](条文补录5401.lean#L25) · [26](天津市植物保护条例.lean#L125) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1734) · [第 28 条 · 罚款区间](条文补录003.lean#L832) · [第 29 条 · 罚款区间](数值规则.lean#L1111) · [第 30 条 · 罚款区间](条文补录003.lean#L845) · [第 31 条 · 罚款区间](条文补录003.lean#L858) · [第 32 条 · 罚款区间](条文补录003.lean#L874) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1573) · [34](天津市植物保护条例.lean#L139) · [35](天津市植物保护条例.lean#L161) · [36](天津市植物保护条例.lean#L177) · [第 37 条 · 何时开始施行](条文补录14205.lean#L188) |
| [天津市残疾人保障条例](原文/天津市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L191) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L1760) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1247) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1260) · [第 5 条 · 加强工作](条文补录1701.lean#L1026) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L437) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L581) · [第 9 条 · 鼓励支持职责核对](条文补录2801.lean#L949) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L716) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 13 条 · 指定主体共同办理的核对](条文补录13901.lean#L588) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 15 条 · 各级职责](条文补录701.lean#L1275) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L461) · [第 17 条 · 层级履行核对](条文补录4701.lean#L358) · [第 18 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L137) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L1286) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L867) · [第 22 条 · 鼓励职责核对](条文补录2801.lean#L962) · [第 23 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L94) · [第 24 条 · 鼓励和支持措施的记录](条文补录21101.lean#L525) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L882) · [第 26 条 · 各级职责](条文补录701.lean#L1288) · [27](天津市残疾人保障条例.lean#L11) · [第 28 条 · 并列行为核对](条文补录2301.lean#L964) · [第 29 条 · 各级职责](条文补录701.lean#L1301) · [第 30 条 · 并列义务](条文补录402.lean#L444) · [第 31 条 · 各级职责](条文补录701.lean#L1314) · [32](天津市残疾人保障条例.lean#L32) · [第 33 条 · 条件义务](条文补录402.lean#L457) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 36 条 · 各级职责](条文补录701.lean#L1327) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 38 条 · 可选办理方式](条文补录3101.lean#L1090) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L1748) · [第 40 条 · 普遍禁止](条文补录701.lean#L1340) · [第 41 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 42 条 · 周期办理](条文补录1201.lean#L1729) · [第 43 条 · 何时开始施行](条文补录14205.lean#L202) |
| [天津市民办教育促进条例](原文/天津市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [3](天津市民办教育促进条例.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L285) · [第 5 条 · 并列两项任务](条文补录1102.lean#L65) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L370) · [第 7 条 · 义务](行为规范003.lean#L391) · [第 8 条 · 决定审批主体](条文补录2201.lean#L1078) · [第 9 条 · 义务](行为规范003.lean#L395) · [第 10 条 · 阶段义务](条文补录501.lean#L1055) · [第 11 条 · 分句条件义务](条文补录602.lean#L378) · [第 12 条 · 规定要求核对](条文补录1401.lean#L1053) · [第 13 条 · 条件许可行为](条文补录901.lean#L1507) · [第 14 条 · 分句条件义务](条文补录602.lean#L391) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L734) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L449) · [第 17 条 · 比例下限](条文补录101.lean#L1320) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L752) · [第 19 条 · 报批后单项程序核对](条文补录4501.lean#L155) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [23](天津市民办教育促进条例.lean#L35) · [第 24 条 · 义务](行为规范003.lean#L399) · [第 25 条 · 可选办理方式](条文补录3101.lean#L1104) · [第 26 条 · 可选事项正反记录核对](条文补录9701.lean#L1472) · [第 27 条 · 义务](行为规范003.lean#L403) · [第 28 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 30 条 · 制定编制主体](条文补录2201.lean#L1091) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L1299) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 33 条 · 义务](行为规范003.lean#L407) · [第 34 条 · 层级履行核对](条文补录4701.lean#L373) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 37 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L111) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L912) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L770) · [第 41 条 · 普遍禁止](条文补录701.lean#L1353) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 43 条 · 另有规定转致核对](条文补录3301.lean#L236) · [44](天津市民办教育促进条例.lean#L51) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 46 条 · 主体许可行为](条文补录901.lean#L1520) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1776) · [第 48 条 · 主体许可行为](条文补录901.lean#L1533) · [第 49 条 · 罚款区间](条文补录003.lean#L928) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 51 条 · 罚款区间](数值规则.lean#L1137) · [第 52 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L385) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L515) · [第 54 条 · 何时开始施行](条文补录14205.lean#L233) |
| [天津市气象灾害防御条例](原文/天津市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 地域和事项](条文补录302.lean#L769) · [3](天津市气象灾害防御条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L1078) · [第 5 条 · 直接负责事项](条文补录801.lean#L1301) · [第 6 条 · 并列四项任务](条文补录1102.lean#L143) · [第 7 条 · 义务](行为规范003.lean#L559) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L927) · [第 9 条 · 组织活动](条文补录1701.lean#L1091) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 11 条 · 并列时效核对](条文补录2301.lean#L1034) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 15 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 16 条 · 统筹职责核对](条文补录2801.lean#L1001) · [第 17 条 · 义务](行为规范003.lean#L563) · [第 18 条 · 层级履行核对](条文补录4701.lean#L433) · [第 19 条 · 义务](行为规范003.lean#L567) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 21 条 · 义务](行为规范003.lean#L571) · [第 22 条 · 及时办理](条文补录1201.lean#L1807) · [第 23 条 · 首项核对办理要求](条文补录17501.lean#L180) · [第 24 条 · 组织职责核对](条文补录2801.lean#L1014) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 26 条 · 履行双限定核对](条文补录6201.lean#L74) · [第 27 条 · 层级履行核对](条文补录4701.lean#L448) · [第 28 条 · 并列行为核对](条文补录2301.lean#L1048) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 30 条 · 罚款区间](数值规则.lean#L1178) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 32 条 · 何时开始施行](条文补录14205.lean#L261) |
| [天津市水污染防治条例](原文/天津市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391) | 99 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1492) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [第 5 条 · 义务](行为规范003.lean#L578) · [第 6 条 · 直接负责事项](条文补录801.lean#L1316) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1855) · [第 8 条 · 层级履行核对](条文补录4701.lean#L463) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1874) · [第 10 条 · 义务](行为规范003.lean#L582) · [第 11 条 · 义务](行为规范003.lean#L586) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L1132) · [第 13 条 · 条件义务](条文补录402.lean#L574) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 15 条 · 可选决策程序](条文补录3101.lean#L1146) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1512) · [第 17 条 · 分工和明示地域核对](条文补录6801.lean#L400) · [第 18 条 · 义务](行为规范003.lean#L590) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L520) · [第 20 条 · 条件禁止](条文补录402.lean#L587) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L341) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L443) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1820) · [第 24 条 · 并列行为核对](条文补录2301.lean#L1062) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L942) · [第 26 条 · 义务](行为规范003.lean#L594) · [第 27 条 · 义务](行为规范003.lean#L598) · [第 28 条 · 并列行为核对](条文补录2301.lean#L1076) · [第 29 条 · 禁止行为](条文补录003.lean#L1023) · [第 30 条 · 条件禁止](条文补录402.lean#L600) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L596) · [第 33 条 · 条件权利行使](条文补录901.lean#L1559) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [第 35 条 · 报批后单项程序核对](条文补录4501.lean#L168) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 37 条 · 分项禁止](条文补录302.lean#L787) · [第 38 条 · 分项禁止](条文补录302.lean#L811) · [第 39 条 · 禁止行为](条文补录003.lean#L1046) · [第 40 条 · 义务](行为规范003.lean#L602) · [第 41 条 · 会同办理义务核对](条文补录4401.lean#L140) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L611) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 45 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 46 条 · 义务](行为规范003.lean#L606) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 48 条 · 禁止](行为规范003.lean#L610) · [第 49 条 · 分句条件义务](条文补录602.lean#L456) · [第 50 条 · 义务](行为规范003.lean#L614) · [第 51 条 · 同案履行及禁止核对](条文补录6001.lean#L550) · [52](天津市水污染防治条例.lean#L11) · [第 53 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L124) · [第 54 条 · 义务](行为规范003.lean#L618) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L1532) · [第 56 条 · 义务](行为规范003.lean#L622) · [第 57 条 · 义务](行为规范003.lean#L626) · [58](天津市水污染防治条例.lean#L28) · [59](天津市水污染防治条例.lean#L42) · [第 60 条 · 并列两项任务](条文补录1102.lean#L156) · [第 61 条 · 条件义务](条文补录402.lean#L613) · [第 62 条 · 义务](行为规范003.lean#L630) · [第 63 条 · 依指定依据办理](条文补录1202.lean#L13) · [第 64 条 · 立即办理](条文补录1202.lean#L26) · [第 65 条 · 制度建设动作核对](条文补录7201.lean#L626) · [第 66 条 · 制度建设动作核对](条文补录7201.lean#L641) · [第 67 条 · 制度建设动作核对](条文补录7201.lean#L656) · [第 68 条 · 制度建设动作核对](条文补录7201.lean#L671) · [第 69 条 · 地方治理明确措施的记录](条文补录21101.lean#L563) · [第 70 条 · 罚款区间](条文补录003.lean#L1061) · [第 71 条 · 罚款区间](条文补录003.lean#L1075) · [第 72 条 · 同版引条前件](条文补录10201.lean#L102) · [第 73 条 · 同版引条前件](条文补录10201.lean#L120) · [第 74 条 · 任一情形](条文补录003.lean#L1088) · [第 75 条 · 罚款区间](条文补录003.lean#L1103) · [第 76 条 · 罚款区间](条文补录003.lean#L1119) · [第 77 条 · 罚款区间](条文补录003.lean#L1132) · [第 78 条 · 罚款区间](条文补录003.lean#L1146) · [第 79 条 · 罚款区间](条文补录003.lean#L1163) · [第 80 条 · 罚款区间](条文补录003.lean#L1178) · [第 81 条 · 罚款区间](条文补录003.lean#L1191) · [第 82 条 · 罚款区间](条文补录003.lean#L1204) · [第 83 条 · 罚款区间](条文补录003.lean#L1217) · [第 84 条 · 罚款区间](条文补录003.lean#L1237) · [第 85 条 · 同版引条前件](条文补录10201.lean#L138) · [第 86 条 · 罚款区间](条文补录003.lean#L1250) · [第 87 条 · 罚款区间](条文补录003.lean#L1263) · [第 88 条 · 同版引条前件](条文补录10201.lean#L156) · [第 89 条 · 罚款区间](条文补录003.lean#L1276) · [第 90 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L371) · [第 91 条 · 任一情形](条文补录003.lean#L1290) · [第 92 条 · 期限余量](数值规则.lean#L1194) · [第 93 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L590) · [第 94 条 · 追责前提及认定核对](条文补录13701.lean#L551) · [第 95 条 · 任一情形](条文补录003.lean#L1307) · [第 96 条 · 义务](行为规范003.lean#L634) · [第 97 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L192) · [第 98 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 99 条 · 何时开始施行](条文补录14205.lean#L275) |
| [天津市河道管理条例](原文/天津市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 4 条 · 义务](行为规范003.lean#L744) · [第 5 条 · 职责分工事项](条文补录801.lean#L1346) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 8 条 · 条件义务](条文补录402.lean#L626) · [第 9 条 · 标准规范核对](条文补录1401.lean#L1118) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L597) · [第 11 条 · 条件下的两项义务](条文补录602.lean#L482) · [第 12 条 · 办理管理主体](条文补录2201.lean#L1117) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L565) · [第 14 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L573) · [16](天津市河道管理条例.lean#L11) · [第 17 条 · 禁止行为](条文补录003.lean#L1337) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L590) · [第 20 条 · 特定区域内外与界线核定](条文补录31601.lean#L26) · [第 21 条 · 会同办理](条文补录1202.lean#L39) · [第 22 条 · 办理管理主体](条文补录2201.lean#L1143) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L580) · [第 24 条 · 分句条件义务](条文补录602.lean#L495) · [第 25 条 · 条件义务](条文补录402.lean#L639) · [第 26 条 · 义务](行为规范003.lean#L748) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 28 条 · 条件义务](条文补录402.lean#L652) · [第 29 条 · 义务](行为规范003.lean#L752) · [第 30 条 · 条件义务](条文补录402.lean#L665) · [第 31 条 · 阶段义务](条文补录501.lean#L1081) · [第 32 条 · 条件义务](条文补录402.lean#L678) · [第 33 条 · 条件义务](条文补录402.lean#L691) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1324) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L508) · [第 37 条 · 罚款区间](条文补录003.lean#L1360) · [第 38 条 · 罚款区间](条文补录003.lean#L1376) · [第 39 条 · 罚款区间](条文补录003.lean#L1393) · [第 40 条 · 任一情形](条文补录003.lean#L1406) · [第 41 条 · 罚款区间](条文补录003.lean#L1422) · [第 42 条 · 罚款区间](条文补录003.lean#L1440) · [第 43 条 · 罚款区间](条文补录003.lean#L1453) · [第 44 条 · 罚款区间](条文补录003.lean#L1466) · [第 45 条 · 罚款区间](条文补录003.lean#L1480) · [第 46 条 · 罚款区间](条文补录003.lean#L1493) · [第 47 条 · 罚款区间](数值规则.lean#L1207) · [第 48 条 · 罚款区间](条文补录003.lean#L1506) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L250) · [第 51 条 · 何时开始施行](条文补录14205.lean#L289) |
| [天津市沿海边防治安管理条例](原文/天津市沿海边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 义务](行为规范003.lean#L759) · [第 4 条 · 义务](行为规范003.lean#L763) · [第 5 条 · 分项义务](条文补录302.lean#L831) · [第 6 条 · 义务](行为规范003.lean#L767) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 10 条 · 任一情形](条文补录003.lean#L1521) · [第 11 条 · 日数余量](条文补录003.lean#L1539) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 13 条 · 期限余量](数值规则.lean#L1220) · [第 14 条 · 条件义务](条文补录402.lean#L704) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L538) · [16](天津市沿海边防治安管理条例.lean#L11) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 18 条 · 如实提供](条文补录1202.lean#L52) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L595) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 21 条 · 立即办理](条文补录1202.lean#L65) · [第 22 条 · 罚款区间](条文补录003.lean#L1553) · [第 23 条 · 罚款区间](条文补录003.lean#L1570) · [第 24 条 · 罚款区间](条文补录003.lean#L1583) · [第 25 条 · 罚款区间](条文补录003.lean#L1596) · [第 26 条 · 罚款区间](条文补录003.lean#L1609) · [第 27 条 · 任一情形](条文补录003.lean#L1622) · [第 28 条 · 罚款区间](条文补录003.lean#L1639) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 30 条 · 明示选择分句的行使与保留](条文补录30201.lean#L147) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 32 条 · 何时开始施行](条文补录14401.lean#L135) |
| [天津市法律援助若干规定](原文/天津市法律援助若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 地域和事项](条文补录302.lean#L853) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L446) · [第 4 条 · 义务](行为规范003.lean#L774) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1366) · [第 6 条 · 义务](行为规范003.lean#L778) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1338) · [第 8 条 · 义务](行为规范003.lean#L782) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L601) · [第 10 条 · 义务](行为规范003.lean#L786) · [11](天津市法律援助若干规定.lean#L11) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L626) · [第 13 条 · 逐项权限核对](条文补录4301.lean#L204) · [第 14 条 · 可选办理方式](条文补录3101.lean#L1174) · [第 15 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L402) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 17 条 · 清单义务适用](条文补录2001.lean#L265) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 19 条 · 任一情形](条文补录003.lean#L1652) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L356) · [第 21 条 · 会同分工核对](条文补录4401.lean#L156) · [第 22 条 · 办理管理主体](条文补录2201.lean#L1156) · [第 23 条 · 日数余量](条文补录003.lean#L1671) · [第 24 条 · 可选行为记录](条文补录14817.lean#L12) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 26 条 · 条件禁止](条文补录402.lean#L717) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L497) · [第 28 条 · 条件义务](条文补录402.lean#L730) · [第 29 条 · 条件义务](条文补录402.lean#L743) · [第 30 条 · 期限余量](数值规则.lean#L1233) · [第 31 条 · 义务](行为规范003.lean#L790) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 33 条 · 周期办理](条文补录1202.lean#L78) · [第 34 条 · 义务](行为规范003.lean#L794) · [第 35 条 · 条件义务](条文补录402.lean#L756) · [第 36 条 · 可选行为记录](条文补录9901.lean#L582) · [第 37 条 · 权利行使正反记录核对](条文补录9701.lean#L1592) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L347) · [第 39 条 · 罚款上限](条文补录101.lean#L1399) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L371) · [第 41 条 · 文内指定范围与参照适用](条文补录21301.lean#L11) · [第 42 条 · 何时开始施行](条文补录003.lean#L1686) |
| [天津市法治宣传教育条例](原文/天津市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [第 2 条 · 地域和事项](条文补录302.lean#L870) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 4 条 · 职责清单中适用项目的记录](条文补录12801.lean#L182) · [第 5 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L701) · [第 7 条 · 并列义务](条文补录402.lean#L769) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L601) · [9](天津市法治宣传教育条例.lean#L11) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1874) · [第 12 条 · 明示途径核对](条文补录2701.lean#L649) · [第 13 条 · 周期办理](条文补录1202.lean#L91) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 15 条 · 并列三项任务](条文补录1102.lean#L169) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L131) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1340) · [第 18 条 · 加强工作](条文补录1701.lean#L1104) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L623) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L615) · [第 22 条 · 明示途径核对](条文补录2701.lean#L662) · [第 23 条 · 阶段义务](条文补录501.lean#L1094) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L1351) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1888) · [第 26 条 · 可选行为记录](条文补录9901.lean#L601) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L636) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1209) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L620) · [第 30 条 · 层级履行核对](条文补录4701.lean#L478) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L1188) · [第 32 条 · 制度建设动作核对](条文补录7201.lean#L716) · [第 33 条 · 层级履行核对](条文补录4701.lean#L493) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 35 条 · 并列义务](条文补录402.lean#L782) · [第 36 条 · 何时开始施行](条文补录14205.lean#L303) |
| [天津市测绘条例](原文/天津市测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L600) · [第 3 条 · 加强工作](条文补录1701.lean#L1117) · [第 4 条 · 直接负责事项](条文补录801.lean#L1361) · [第 5 条 · 政策表述与事项](条文补录1902.lean#L629) · [第 6 条 · 并列四项任务](条文补录1102.lean#L182) · [第 7 条 · 各级职责](条文补录701.lean#L1379) · [第 8 条 · 条件义务](条文补录402.lean#L795) · [第 9 条 · 会同办理义务核对](条文补录4401.lean#L172) · [第 10 条 · 条件义务](条文补录402.lean#L808) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L1392) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L181) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 15 条 · 数量上限](条文补录101.lean#L1410) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L194) · [第 17 条 · 标准规范核对](条文补录1401.lean#L1131) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L1364) · [第 19 条 · 并列行为核对](条文补录2301.lean#L1090) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L104) · [第 21 条 · 阶段义务](条文补录501.lean#L1107) · [第 22 条 · 条件义务](条文补录402.lean#L821) · [第 23 条 · 分句条件义务](条文补录602.lean#L521) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 25 条 · 明确要求的前件与履行记录](条文补录17201.lean#L175) · [第 26 条 · 普遍禁止](条文补录701.lean#L1405) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L923) · [第 28 条 · 政策表述与事项](条文补录1902.lean#L643) · [第 29 条 · 条件义务](条文补录402.lean#L834) · [第 30 条 · 规定要求核对](条文补录1401.lean#L1144) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L117) · [32](天津市测绘条例.lean#L11) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L957) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L691) · [第 36 条 · 加强工作](条文补录1701.lean#L1130) · [第 37 条 · 会同办理义务核对](条文补录4401.lean#L188) · [第 38 条 · 对字限定与同案行为核对](条文补录8101.lean#L476) · [第 39 条 · 及时办理](条文补录1202.lean#L130) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L386) · [第 41 条 · 何时开始施行](条文补录14205.lean#L317) |
| [天津市消防条例](原文/天津市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1431) · [5](天津市消防条例.lean#L11) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 7 条 · 义务](行为规范003.lean#L835) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L195) · [第 9 条 · 阶段义务](条文补录501.lean#L1133) · [第 10 条 · 制定编制主体](条文补录2201.lean#L1169) · [第 11 条 · 义务](行为规范003.lean#L839) · [第 12 条 · 数量下限](条文补录101.lean#L1448) · [第 13 条 · 分项义务](条文补录302.lean#L886) · [第 14 条 · 义务](行为规范003.lean#L843) · [第 15 条 · 分项义务](条文补录302.lean#L907) · [第 16 条 · 分句条件义务](条文补录602.lean#L560) · [第 17 条 · 义务](行为规范003.lean#L847) · [第 18 条 · 义务](行为规范003.lean#L851) · [第 19 条 · 分句条件义务](条文补录602.lean#L573) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 21 条 · 义务](行为规范003.lean#L855) · [第 22 条 · 依指定依据办理](条文补录1202.lean#L208) · [第 23 条 · 禁令和禁令分句分别核对](条文补录14828.lean#L12) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 26 条 · 义务](行为规范003.lean#L859) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 28 条 · 前件合读与禁止行为](条文补录15302.lean#L551) · [第 29 条 · 条件义务](条文补录402.lean#L925) · [30](天津市消防条例.lean#L26) · [第 31 条 · 义务](行为规范003.lean#L863) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L1444) · [第 33 条 · 并列四项任务](条文补录1102.lean#L195) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L657) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1228) · [第 36 条 · 义务](行为规范003.lean#L867) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 38 条 · 办理管理主体](条文补录2201.lean#L1182) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 40 条 · 义务](行为规范003.lean#L871) · [第 41 条 · 条件义务](条文补录402.lean#L938) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L193) · [第 43 条 · 周期办理](条文补录1202.lean#L221) · [第 44 条 · 立即办理](条文补录1202.lean#L234) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1247) · [第 46 条 · 及时办理](条文补录1202.lean#L247) · [第 47 条 · 义务](行为规范003.lean#L875) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L1390) · [49](天津市消防条例.lean#L43) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1266) · [第 51 条 · 义务](行为规范003.lean#L879) · [第 52 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L407) · [第 53 条 · 限期指令核对](条文补录2601.lean#L348) · [54](天津市消防条例.lean#L57) · [第 55 条 · 罚款区间](条文补录003.lean#L1896) · [第 56 条 · 罚款区间](条文补录003.lean#L1909) · [第 57 条 · 罚款区间](数值规则.lean#L1274) · [58](天津市消防条例.lean#L71) · [第 59 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L425) · [第 60 条 · 何时开始施行](条文补录003.lean#L1922) |
| [天津市渔业管理条例](原文/天津市渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L642) · [第 3 条 · 直接负责事项](条文补录801.lean#L1391) · [第 4 条 · 明示途径核对](条文补录2701.lean#L675) · [第 5 条 · 义务](行为规范003.lean#L886) · [第 6 条 · 工作日数余量](条文补录003.lean#L1935) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 8 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [9](天津市渔业管理条例.lean#L11) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L1902) · [第 11 条 · 期限余量](数值规则.lean#L1287) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 13 条 · 向特定机关报告或申请](条文补录29201.lean#L80) · [第 14 条 · 义务](行为规范003.lean#L890) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1612) · [第 16 条 · 向字限定与同案行为核对](条文补录8101.lean#L491) · [第 17 条 · 决定审批主体](条文补录2201.lean#L1195) · [第 18 条 · 办理管理主体](条文补录2201.lean#L1208) · [第 19 条 · 并列原则核对](条文补录1401.lean#L1183) · [第 20 条 · 条件禁止](条文补录402.lean#L951) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L731) · [第 23 条 · 登记备案要求](条文补录2401.lean#L440) · [第 24 条 · 逐项履行和适用性核对](条文补录7901.lean#L141) · [第 25 条 · 事前手续条件分支](条文补录3501.lean#L97) · [第 26 条 · 义务](行为规范003.lean#L894) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L1020) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L1034) · [第 30 条 · 义务](行为规范003.lean#L898) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L515) · [第 32 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 33 条 · 义务](行为规范003.lean#L902) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 35 条 · 依指定依据办理](条文补录1202.lean#L260) · [第 36 条 · 罚款上限](条文补录101.lean#L1467) · [第 37 条 · 罚款上限](条文补录101.lean#L1478) · [第 38 条 · 罚款区间](条文补录003.lean#L1951) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1781) · [第 40 条 · 罚款上限](条文补录101.lean#L1489) · [41](天津市渔业管理条例.lean#L25) · [42](天津市渔业管理条例.lean#L39) · [第 43 条 · 罚款上限](条文补录101.lean#L1500) · [第 44 条 · 罚款区间](条文补录003.lean#L1964) · [第 45 条 · 罚款区间](条文补录003.lean#L1977) · [第 46 条 · 罚款区间](条文补录003.lean#L1990) · [第 47 条 · 罚款区间](条文补录003.lean#L2003) · [第 48 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 49 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1794) · [51](天津市渔业管理条例.lean#L53) · [第 52 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 53 条 · 何时开始施行](条文补录14205.lean#L359) |
| [天津市湿地保护条例](原文/天津市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880) | 50 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 数量上限](条文补录101.lean#L1511) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 4 条 · 义务](行为规范003.lean#L909) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L415) · [第 6 条 · 义务](行为规范003.lean#L913) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1916) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L53) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 10 条 · 义务](行为规范003.lean#L917) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L943) · [第 12 条 · 登记备案要求](条文补录2401.lean#L453) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 14 条 · 义务](行为规范003.lean#L921) · [第 15 条 · 义务](行为规范003.lean#L925) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L746) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 18 条 · 分句条件义务](条文补录602.lean#L586) · [第 19 条 · 数量上限](条文补录101.lean#L1524) · [第 20 条 · 完整前件与排除分支](条文补录14807.lean#L11) · [第 21 条 · 义务](行为规范003.lean#L929) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1285) · [第 23 条 · 所据情况和办理记录](条文补录10901.lean#L471) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L1202) · [第 25 条 · 义务](行为规范003.lean#L933) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L533) · [第 27 条 · 各级职责](条文补录701.lean#L1457) · [第 28 条 · 禁止行为](条文补录003.lean#L2016) · [第 29 条 · 义务](行为规范003.lean#L937) · [第 30 条 · 义务](行为规范003.lean#L941) · [第 31 条 · 义务](行为规范003.lean#L945) · [第 32 条 · 义务](行为规范003.lean#L949) · [第 33 条 · 行动与明示依据核对](条文补录2501.lean#L949) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1930) · [第 35 条 · 义务](行为规范003.lean#L953) · [第 36 条 · 办理程度核对](条文补录2501.lean#L962) · [第 37 条 · 编制文件](条文补录1601.lean#L1403) · [第 38 条 · 阶段义务](条文补录501.lean#L1146) · [第 39 条 · 阶段义务](条文补录501.lean#L1159) · [第 40 条 · 条件与规范方向核对](条文补录7001.lean#L386) · [第 41 条 · 同一义务下的连续要求记录](条文补录13301.lean#L79) · [第 42 条 · 义务](行为规范003.lean#L957) · [第 43 条 · 会同职责核对](条文补录2801.lean#L1040) · [44](天津市湿地保护条例.lean#L11) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 46 条 · 罚款区间](数值规则.lean#L1306) · [第 47 条 · 罚款区间](条文补录003.lean#L2034) · [第 48 条 · 同版引条前件](条文补录10201.lean#L192) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 50 条 · 何时开始施行](条文补录003.lean#L2047) |
| [天津市爱国卫生工作条例](原文/天津市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275) | 45 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 依规办理核对](条文补录3801.lean#L656) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [第 4 条 · 各级职责](条文补录701.lean#L1470) · [第 5 条 · 分项义务](条文补录302.lean#L955) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L975) · [第 7 条 · 义务](行为规范003.lean#L1023) · [第 8 条 · 并列两项任务](条文补录1102.lean#L221) · [第 9 条 · 分项义务](条文补录302.lean#L978) · [第 10 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 11 条 · 义务](行为规范003.lean#L1027) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1436) · [第 13 条 · 义务](行为规范003.lean#L1031) · [第 14 条 · 义务](行为规范003.lean#L1035) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 17 条 · 条件许可行为](条文补录901.lean#L1598) · [18](天津市爱国卫生工作条例.lean#L11) · [第 19 条 · 阶段义务](条文补录501.lean#L1185) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 22 条 · 同一办理主体的机构身份与禁止事项记录](条文补录17601.lean#L46) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L181) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 25 条 · 义务](行为规范003.lean#L1039) · [第 26 条 · 周期办理](条文补录1202.lean#L299) · [第 27 条 · 义务](行为规范003.lean#L1043) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1452) · [第 29 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 33 条 · 分句条件义务](条文补录602.lean#L664) · [第 34 条 · 制度运行与推行核对](条文补录7201.lean#L761) · [第 35 条 · 及时办理](条文补录1202.lean#L312) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 37 条 · 分项义务](条文补录302.lean#L999) · [第 38 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L252) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L162) · [第 40 条 · 罚款区间](数值规则.lean#L1333) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L443) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L419) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 44 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L174) · [第 45 条 · 何时开始施行](条文补录14205.lean#L387) |
| [天津市物业管理条例](原文/天津市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 地域和事项](条文补录302.lean#L1018) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1235) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 明确事项核对](条文补录3001.lean#L272) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L641) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L639) · [第 10 条 · 政策表述与事项](条文补录1902.lean#L685) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L220) · [第 12 条 · 分项义务](条文补录302.lean#L1034) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 14 条 · 任一情形](条文补录003.lean#L2281) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L199) · [第 16 条 · 数量下限](条文补录101.lean#L1548) · [第 17 条 · 条件义务](条文补录402.lean#L1016) · [第 18 条 · 分项义务](条文补录302.lean#L1056) · [第 19 条 · 按项核对审议与决定事项](条文补录9301.lean#L607) · [第 20 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L878) · [22](天津市物业管理条例.lean#L11) · [第 23 条 · 主体许可行为](条文补录901.lean#L1611) · [第 24 条 · 公示公开要求](条文补录2401.lean#L466) · [第 25 条 · 分项义务](条文补录302.lean#L1079) · [第 26 条 · 日数余量](条文补录003.lean#L2296) · [第 27 条 · 日数余量](条文补录003.lean#L2320) · [第 28 条 · 比例下限](条文补录101.lean#L1561) · [第 29 条 · 列举情形之一](条文补录302.lean#L1102) · [第 30 条 · 日数余量](条文补录003.lean#L2338) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 32 条 · 机构身份与可选事项记录](条文补录13401.lean#L100) · [第 33 条 · 工作措施与目标分列核对](条文补录14820.lean#L69) · [第 34 条 · 义务](行为规范003.lean#L1050) · [第 35 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 36 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L84) · [第 37 条 · 义务](行为规范003.lean#L1054) · [第 38 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 39 条 · 条件下的两项义务](条文补录602.lean#L677) · [第 40 条 · 明示途径核对](条文补录2701.lean#L701) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L690) · [第 42 条 · 日数余量](条文补录003.lean#L2352) · [第 43 条 · 普遍禁止](条文补录701.lean#L1483) · [第 44 条 · 期限余量](数值规则.lean#L1351) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L506) · [第 46 条 · 阶段义务](条文补录501.lean#L1198) · [第 47 条 · 规定要求核对](条文补录1401.lean#L1248) · [第 48 条 · 并列依据核对](条文补录2301.lean#L1146) · [第 49 条 · 可选程序对象核对](条文补录14824.lean#L12) · [第 50 条 · 并列行为核对](条文补录2301.lean#L1160) · [第 51 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1468) · [第 52 条 · 条件下的两项义务](条文补录602.lean#L703) · [第 53 条 · 行动与明示依据核对](条文补录2501.lean#L988) · [第 54 条 · 制定编制主体](条文补录2201.lean#L1221) · [第 55 条 · 日数余量](条文补录003.lean#L2367) · [第 56 条 · 清单义务适用](条文补录2001.lean#L279) · [第 57 条 · 义务](行为规范003.lean#L1058) · [第 58 条 · 提前量](条文补录101.lean#L1574) · [第 59 条 · 日数余量](条文补录003.lean#L2391) · [第 60 条 · 办理管理主体](条文补录2201.lean#L1234) · [第 61 条 · 阶段义务](条文补录501.lean#L1211) · [第 62 条 · 可选行为及其限定核对](条文补录7601.lean#L1484) · [63](天津市物业管理条例.lean#L26) · [第 64 条 · 办理管理主体](条文补录2201.lean#L1247) · [第 65 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 66 条 · 条件许可行为](条文补录901.lean#L1624) · [第 67 条 · 阶段义务](条文补录501.lean#L1224) · [第 68 条 · 罚款区间](条文补录003.lean#L2410) · [第 69 条 · 限期指令核对](条文补录2601.lean#L362) · [第 70 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L461) · [第 71 条 · 条件许可行为](条文补录901.lean#L1637) · [第 72 条 · 刑事责任分支](条文补录1002.lean#L39) · [第 73 条 · 制定编制主体](条文补录2201.lean#L1260) · [第 74 条 · 可选参照与事项核对](条文补录8501.lean#L333) · [第 75 条 · 何时开始施行](条文补录14205.lean#L401) |
| [天津市特种设备安全条例](原文/天津市特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1571) · [第 2 条 · 地域和事项](条文补录302.lean#L1122) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L658) · [第 4 条 · 义务](行为规范003.lean#L1065) · [第 5 条 · 直接负责事项](条文补录801.lean#L1421) · [第 6 条 · 义务](行为规范003.lean#L1069) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1944) · [第 8 条 · 明示途径核对](条文补录2701.lean#L714) · [第 9 条 · 并列两项任务](条文补录1102.lean#L234) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L1002) · [第 11 条 · 标准规范核对](条文补录1401.lean#L1261) · [第 12 条 · 依指定依据办理](条文补录1202.lean#L325) · [第 13 条 · 立即办理](条文补录1202.lean#L338) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 15 条 · 分项义务](条文补录302.lean#L1140) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 17 条 · 日数余量](条文补录003.lean#L2427) · [第 18 条 · 数量下限](条文补录101.lean#L1587) · [第 19 条 · 条件禁止](条文补录402.lean#L1029) · [第 20 条 · 条件禁止](条文补录402.lean#L1042) · [第 21 条 · 条件义务](条文补录402.lean#L1055) · [22](天津市特种设备安全条例.lean#L11) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L624) · [第 24 条 · 分项义务](条文补录302.lean#L1159) · [第 25 条 · 日数余量](条文补录003.lean#L2441) · [第 26 条 · 分句条件义务](条文补录602.lean#L716) · [第 27 条 · 完整引文语境下的行使权利](条文补录17801.lean#L389) · [第 28 条 · 分句条件义务](条文补录602.lean#L729) · [第 29 条 · 条件禁止](条文补录402.lean#L1068) · [第 30 条 · 义务](行为规范003.lean#L1073) · [第 31 条 · 义务](行为规范003.lean#L1077) · [第 32 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [第 33 条 · 日数余量](条文补录003.lean#L2455) · [第 34 条 · 条件下的两项义务](条文补录602.lean#L742) · [第 35 条 · 条件义务](条文补录402.lean#L1081) · [第 36 条 · 分项义务](条文补录302.lean#L1178) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L1500) · [第 38 条 · 义务](行为规范003.lean#L1081) · [第 39 条 · 条件义务](条文补录402.lean#L1094) · [第 40 条 · 分句条件义务](条文补录602.lean#L755) · [第 41 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L193) · [第 42 条 · 逐项履行和适用性核对](条文补录7901.lean#L174) · [第 43 条 · 期限余量](数值规则.lean#L1369) · [第 44 条 · 阶段义务](条文补录501.lean#L1237) · [第 45 条 · 工作日数余量](条文补录003.lean#L2472) · [第 46 条 · 制定文件](条文补录1601.lean#L1429) · [第 47 条 · 分句条件义务](条文补录602.lean#L768) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L670) · [第 49 条 · 义务](行为规范003.lean#L1085) · [第 50 条 · 义务](行为规范003.lean#L1089) · [第 51 条 · 及时办理](条文补录1202.lean#L351) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 53 条 · 条件下的两项义务](条文补录602.lean#L781) · [第 54 条 · 直接负责事项](条文补录801.lean#L1436) · [第 55 条 · 并列行为核对](条文补录2301.lean#L1174) · [第 56 条 · 条件授权分支核对](条文补录3701.lean#L1076) · [第 57 条 · 法律行政法规转致](条文补录1002.lean#L52) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 59 条 · 罚款区间](条文补录003.lean#L2488) · [第 60 条 · 罚款区间](条文补录003.lean#L2502) · [第 61 条 · 罚款区间](条文补录003.lean#L2515) · [第 62 条 · 罚款区间](条文补录003.lean#L2530) · [第 63 条 · 罚款区间](条文补录003.lean#L2543) · [第 64 条 · 责令事项及前提核对](条文补录13701.lean#L569) · [第 65 条 · 罚款区间](条文补录003.lean#L2556) · [第 66 条 · 罚款区间](条文补录003.lean#L2569) · [第 67 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 68 条 · 两类引用要求核对](条文补录5201.lean#L1017) · [第 69 条 · 何时开始施行](条文补录14205.lean#L415) |
| [天津市献血条例](原文/天津市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808) | 40 | [1](天津市献血条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L670) · [第 3 条 · 办理程度核对](条文补录2501.lean#L1001) · [第 4 条 · 义务](行为规范003.lean#L1096) · [第 5 条 · 表彰适用对象核对](条文补录4801.lean#L267) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L282) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 10 条 · 并列义务](条文补录402.lean#L1107) · [第 11 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L436) · [第 12 条 · 鼓励事项](条文补录1502.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L727) · [第 14 条 · 普遍禁止](条文补录701.lean#L1496) · [第 15 条 · 义务](行为规范003.lean#L1100) · [第 16 条 · 前件合读与禁止行为](条文补录15302.lean#L731) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 18 条 · 前件合读与禁止行为](条文补录15302.lean#L767) · [第 19 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 20 条 · 阶段义务](条文补录501.lean#L1250) · [第 21 条 · 禁止行为](条文补录004.lean#L14) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L776) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L742) · [第 24 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L138) · [第 25 条 · 条件许可行为](条文补录901.lean#L1650) · [第 26 条 · 义务](行为规范003.lean#L1104) · [第 27 条 · 分项义务](条文补录302.lean#L1196) · [28](天津市献血条例.lean#L87) · [第 29 条 · 阶段义务](条文补录501.lean#L1263) · [第 30 条 · 义务](行为规范003.lean#L1108) · [第 31 条 · 罚款区间](条文补录004.lean#L33) · [第 32 条 · 罚款区间](条文补录004.lean#L49) · [第 33 条 · 罚款区间](数值规则.lean#L1382) · [34](天津市献血条例.lean#L25) · [35](天津市献血条例.lean#L39) · [第 36 条 · 条件许可行为](条文补录901.lean#L1663) · [第 37 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L210) · [38](天津市献血条例.lean#L63) · [第 39 条 · 适用语境与选择办理](条文补录13801.lean#L759) · [第 40 条 · 何时开始施行](条文补录14205.lean#L429) |
| [天津市生态文明教育促进条例](原文/天津市生态文明教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1586) · [第 2 条 · 地域和事项](条文补录302.lean#L1219) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L896) · [第 5 条 · 办理程度核对](条文补录2501.lean#L1014) · [第 6 条 · 并列行为核对](条文补录2301.lean#L1188) · [第 7 条 · 直接负责事项](条文补录801.lean#L1451) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L430) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L649) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L1442) · [11](天津市生态文明教育促进条例.lean#L11) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1455) · [第 13 条 · 村居委员会职责](条文补录701.lean#L1509) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L662) · [第 15 条 · 两项措施逐项核对](条文补录10401.lean#L1931) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L699) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L146) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L713) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 21 条 · 阶段义务](条文补录501.lean#L1276) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L1032) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L161) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L677) · [第 25 条 · 何时开始施行](条文补录14205.lean#L446) |
| [天津市生态环境保护条例](原文/天津市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1601) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L962) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L656) · [第 5 条 · 义务](行为规范004.lean#L12) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1522) · [第 7 条 · 义务](行为规范004.lean#L16) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L1950) · [第 9 条 · 义务](行为规范004.lean#L20) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 11 条 · 义务](行为规范004.lean#L24) · [第 12 条 · 义务](行为规范004.lean#L28) · [第 13 条 · 义务](行为规范004.lean#L32) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L1216) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L521) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L401) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L740) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L1632) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L1047) · [第 22 条 · 依指定依据办理](条文补录1202.lean#L364) · [第 23 条 · 制度建设动作核对](条文补录7201.lean#L791) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L1468) · [第 25 条 · 逐年办理](条文补录1202.lean#L377) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 27 条 · 义务](行为规范004.lean#L36) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L1481) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L981) · [第 30 条 · 主体许可行为](条文补录901.lean#L1676) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1516) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L1062) · [第 33 条 · 协同原则与两端核对](条文补录7701.lean#L86) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 35 条 · 单项禁止记录核对](条文补录10101.lean#L232) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L1969) · [第 37 条 · 义务](行为规范004.lean#L40) · [第 38 条 · 义务](行为规范004.lean#L44) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L1532) · [第 40 条 · 义务](行为规范004.lean#L48) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L727) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1304) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1323) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1342) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1361) · [第 46 条 · 地方治理明确措施的记录](条文补录21101.lean#L696) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 48 条 · 义务](行为规范004.lean#L52) · [第 49 条 · 义务](行为规范004.lean#L56) · [第 50 条 · 依指定依据办理](条文补录1202.lean#L390) · [第 51 条 · 义务](行为规范004.lean#L60) · [第 52 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 53 条 · 期限余量](数值规则.lean#L1395) · [第 54 条 · 义务](行为规范004.lean#L64) · [第 55 条 · 并列行为核对](条文补录2301.lean#L1202) · [第 56 条 · 同案履行及禁止核对](条文补录6001.lean#L685) · [第 57 条 · 依指定依据办理](条文补录1202.lean#L403) · [第 58 条 · 数量上限](条文补录101.lean#L1601) · [第 59 条 · 层级权限核对](条文补录4701.lean#L508) · [第 60 条 · 义务](行为规范004.lean#L68) · [第 61 条 · 立即办理](条文补录1202.lean#L416) · [第 62 条 · 鼓励与支持事项](条文补录1502.lean#L26) · [第 63 条 · 义务](行为规范004.lean#L72) · [第 64 条 · 义务](行为规范004.lean#L76) · [第 65 条 · 条件权利行使](条文补录901.lean#L1689) · [第 66 条 · 鼓励与支持事项](条文补录1502.lean#L40) · [第 67 条 · 制度建设动作核对](条文补录7201.lean#L806) · [第 68 条 · 义务](行为规范004.lean#L80) · [69](天津市生态环境保护条例.lean#L11) · [第 70 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L252) · [第 71 条 · 政策表述与事项](条文补录1902.lean#L741) · [第 72 条 · 处罚转致核对](条文补录3301.lean#L264) · [第 73 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 74 条 · 罚款区间](条文补录004.lean#L64) · [第 75 条 · 罚款区间](条文补录004.lean#L77) · [第 76 条 · 罚款区间](条文补录004.lean#L90) · [第 77 条 · 罚款区间](条文补录004.lean#L103) · [第 78 条 · 罚款区间](条文补录004.lean#L121) · [第 79 条 · 责令事项核对](条文补录2601.lean#L376) · [第 80 条 · 罚款区间](条文补录004.lean#L134) · [第 81 条 · 罚款区间](条文补录004.lean#L147) · [第 82 条 · 列举情形之一](条文补录302.lean#L1236) · [第 83 条 · 列举情形之一](条文补录302.lean#L1256) · [第 84 条 · 何时开始施行](条文补录14205.lean#L460) |
| [天津市畜牧条例](原文/天津市畜牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L462) · [第 2 条 · 地域和事项](条文补录302.lean#L1413) · [3](天津市畜牧条例.lean#L11) · [第 4 条 · 义务](行为规范004.lean#L205) · [第 5 条 · 直接负责事项](条文补录801.lean#L1481) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1520) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L783) · [第 8 条 · 期限余量](数值规则.lean#L1435) · [第 9 条 · 明确适用的标准或规范](条文补录25501.lean#L73) · [第 10 条 · 条件义务](条文补录402.lean#L1146) · [第 11 条 · 条件下的两项义务](条文补录602.lean#L820) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L753) · [第 13 条 · 日数余量](条文补录004.lean#L317) · [第 14 条 · 分项义务](条文补录302.lean#L1431) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L658) · [第 16 条 · 标准规范核对](条文补录1401.lean#L1274) · [第 17 条 · 阶段禁止](条文补录501.lean#L1289) · [18](天津市畜牧条例.lean#L25) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L455) · [第 20 条 · 条件义务](条文补录402.lean#L1159) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 22 条 · 义务](行为规范004.lean#L209) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L285) · [第 24 条 · 鼓励事项](条文补录1502.lean#L68) · [第 25 条 · 条件禁止](条文补录402.lean#L1172) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 27 条 · 条件义务](条文补录402.lean#L1185) · [第 28 条 · 局部禁止事项与适用对象](条文补录21701.lean#L26) · [第 29 条 · 数量下限](条文补录101.lean#L1613) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 32 条 · 义务](行为规范004.lean#L213) · [第 33 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 34 条 · 及时办理](条文补录1202.lean#L468) · [第 35 条 · 条件义务](条文补录402.lean#L1198) · [第 36 条 · 义务](行为规范004.lean#L217) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 39 条 · 罚款区间](条文补录004.lean#L331) · [第 40 条 · 罚款区间](条文补录004.lean#L344) · [第 41 条 · 罚款区间](条文补录004.lean#L357) · [第 42 条 · 责令事项核对](条文补录2601.lean#L418) · [第 43 条 · 罚款上限](条文补录101.lean#L1625) · [第 44 条 · 罚款区间](条文补录004.lean#L370) · [第 45 条 · 倍数罚款](条文补录101.lean#L1636) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L587) · [第 48 条 · 何时开始施行](条文补录14205.lean#L502) |
| [天津市矛盾纠纷多元化解条例](原文/天津市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1646) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L715) · [第 4 条 · 分项义务](条文补录302.lean#L1451) · [第 5 条 · 直接负责事项](条文补录801.lean#L1496) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1533) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1548) · [第 8 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L114) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L1053) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1380) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 12 条 · 主体许可行为](条文补录901.lean#L1702) · [第 13 条 · 并列义务](条文补录402.lean#L1211) · [第 14 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L102) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 16 条 · 周期办理](条文补录1202.lean#L481) · [第 17 条 · 周期办理](条文补录1202.lean#L494) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1399) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 20 条 · 义务限定核对·原则要求](条文补录10001.lean#L327) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L1546) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L1559) · [第 24 条 · 村居委员会职责](条文补录701.lean#L1561) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L793) · [第 26 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1418) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L821) · [第 29 条 · 主体许可行为](条文补录901.lean#L1715) · [第 30 条 · 按项核对政策支持](条文补录9301.lean#L675) · [第 31 条 · 并列两项任务](条文补录1102.lean#L260) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L1572) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L1652) · [第 35 条 · 条件义务](条文补录402.lean#L1224) · [第 36 条 · 条件许可行为](条文补录901.lean#L1728) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L1585) · [第 39 条 · 并列三项任务](条文补录1102.lean#L273) · [40](天津市矛盾纠纷多元化解条例.lean#L11) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L1027) · [第 42 条 · 列明手段与对应事项核对](条文补录9001.lean#L191) · [第 43 条 · 政策表述与事项](条文补录1902.lean#L797) · [第 44 条 · 及时办理](条文补录1202.lean#L507) · [第 45 条 · 各级职责](条文补录701.lean#L1574) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L2007) · [第 47 条 · 并列三项任务](条文补录1102.lean#L286) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 51 条 · 何时开始施行](条文补录14205.lean#L516) |
| [天津市石油天然气管道保护条例](原文/天津市石油天然气管道保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1676) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L144) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 5 条 · 义务](行为规范004.lean#L287) · [第 6 条 · 机构身份与职责记录](条文补录14816.lean#L46) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [第 8 条 · 义务](行为规范004.lean#L291) · [第 9 条 · 禁止](行为规范004.lean#L295) · [第 10 条 · 义务](行为规范004.lean#L299) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L1104) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L1118) · [第 14 条 · 义务](行为规范004.lean#L303) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 16 条 · 义务](行为规范004.lean#L307) · [第 17 条 · 义务](行为规范004.lean#L311) · [第 18 条 · 周期办理](条文补录1202.lean#L520) · [第 19 条 · 禁止行为](条文补录004.lean#L456) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L569) · [第 21 条 · 禁止行为](条文补录004.lean#L474) · [第 22 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [23](天津市石油天然气管道保护条例.lean#L11) · [24](天津市石油天然气管道保护条例.lean#L25) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 26 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 27 条 · 立即办理](条文补录1202.lean#L533) · [第 28 条 · 义务](行为规范004.lean#L315) · [第 29 条 · 义务与禁止](条文补录602.lean#L846) · [第 30 条 · 分句条件禁止](条文补录602.lean#L859) · [第 31 条 · 限定方式与履行义务](条文补录13801.lean#L810) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L872) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 34 条 · 义务](行为规范004.lean#L319) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L2026) · [第 36 条 · 罚款区间](条文补录004.lean#L490) · [第 37 条 · 罚款区间](条文补录004.lean#L510) · [第 38 条 · 罚款区间](数值规则.lean#L1462) · [第 39 条 · 罚款区间](条文补录004.lean#L523) · [第 40 条 · 任一情形](条文补录004.lean#L541) · [第 41 条 · 明示责任条件和处理类别](条文补录32301.lean#L8) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L169) · [第 43 条 · 何时开始施行](条文补录14205.lean#L544) |
| [天津市碳达峰碳中和促进条例](原文/天津市碳达峰碳中和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1706) · [第 2 条 · 地域和事项](条文补录302.lean#L1496) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L965) · [第 4 条 · 逐年办理](条文补录1202.lean#L546) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L445) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L1066) · [第 7 条 · 义务](行为规范004.lean#L345) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1000) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L1598) · [10](天津市碳达峰碳中和促进条例.lean#L11) · [第 11 条 · 义务](行为规范004.lean#L349) · [第 12 条 · 明示途径核对](条文补录2701.lean#L766) · [第 13 条 · 职责分工事项](条文补录801.lean#L1541) · [第 14 条 · 义务](行为规范004.lean#L353) · [第 15 条 · 条件许可行为](条文补录901.lean#L1741) · [第 16 条 · 义务](行为规范004.lean#L357) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1437) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L1040) · [第 19 条 · 层级履行核对](条文补录4701.lean#L523) · [第 20 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L352) · [第 21 条 · 义务](行为规范004.lean#L361) · [第 22 条 · 义务](行为规范004.lean#L365) · [第 23 条 · 并列三项任务](条文补录1102.lean#L325) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L881) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1456) · [第 26 条 · 并列四项任务](条文补录1102.lean#L338) · [第 27 条 · 义务](行为规范004.lean#L369) · [第 28 条 · 并列三项任务](条文补录1102.lean#L351) · [29](天津市碳达峰碳中和促进条例.lean#L25) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L895) · [第 31 条 · 分句条件义务](条文补录602.lean#L885) · [32](天津市碳达峰碳中和促进条例.lean#L39) · [第 33 条 · 义务](行为规范004.lean#L373) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L2045) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L909) · [第 36 条 · 鼓励事项](条文补录1502.lean#L96) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L2064) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L1580) · [第 39 条 · 单项政策用词核对](条文补录6401.lean#L257) · [第 40 条 · 办理程度核对](条文补录2501.lean#L1053) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 42 条 · 义务](行为规范004.lean#L377) · [第 43 条 · 鼓励事项](条文补录1502.lean#L110) · [第 44 条 · 对应履行行为与禁止行为](条文补录9501.lean#L138) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 46 条 · 推动职责核对](条文补录2801.lean#L1079) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 48 条 · 鼓励事项](条文补录1502.lean#L124) · [第 49 条 · 分句条件义务](条文补录602.lean#L898) · [第 50 条 · 义务](行为规范004.lean#L381) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L1107) · [第 52 条 · 政策表述与事项](条文补录1902.lean#L923) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1475) · [第 54 条 · 两项禁止](条文补录602.lean#L911) · [第 55 条 · 周期办理](条文补录1202.lean#L559) · [第 56 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1494) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L2083) · [第 58 条 · 政策表述与事项](条文补录1902.lean#L937) · [第 59 条 · 义务](行为规范004.lean#L385) · [第 60 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1019) · [第 61 条 · 政策表述与事项](条文补录1902.lean#L951) · [第 62 条 · 支持事项](条文补录1502.lean#L138) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L2102) · [第 64 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [第 65 条 · 工作措施与目标分列核对](条文补录10401.lean#L2121) · [第 66 条 · 义务](行为规范004.lean#L389) · [第 67 条 · 明示办理依据和办理记录](条文补录10901.lean#L488) · [第 68 条 · 制度建立和完善分项核对](条文补录7201.lean#L866) · [第 69 条 · 鼓励事项](条文补录1502.lean#L152) · [第 70 条 · 义务](行为规范004.lean#L393) · [第 71 条 · 鼓励事项](条文补录1502.lean#L166) · [第 72 条 · 刑事责任分支](条文补录1002.lean#L182) · [第 73 条 · 罚款区间](条文补录004.lean#L574) · [第 74 条 · 罚款区间](条文补录004.lean#L587) · [第 75 条 · 倍数罚款](条文补录101.lean#L1719) · [第 76 条 · 罚款区间](条文补录004.lean#L604) · [第 77 条 · 罚款区间](条文补录004.lean#L618) · [第 78 条 · 罚款区间](条文补录004.lean#L634) · [第 79 条 · 罚款区间](数值规则.lean#L1488) · [第 80 条 · 机构身份与应办事项记录](条文补录13401.lean#L118) · [第 81 条 · 刑事责任分支](条文补录1002.lean#L195) · [第 82 条 · 何时开始施行](条文补录14205.lean#L572) |
| [天津市禁毒条例](原文/天津市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef) | 45 | [1](天津市禁毒条例.lean#L11) · [2](天津市禁毒条例.lean#L25) · [3](天津市禁毒条例.lean#L50) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1596) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1057) · [第 6 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L82) · [第 7 条 · 分项义务](条文补录302.lean#L1512) · [第 8 条 · 义务](行为规范004.lean#L447) · [9](天津市禁毒条例.lean#L64) · [第 10 条 · 并列义务](条文补录402.lean#L1302) · [11](天津市禁毒条例.lean#L78) · [第 12 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L312) · [第 13 条 · 义务](行为规范004.lean#L451) · [第 14 条 · 义务](行为规范004.lean#L455) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [第 16 条 · 免费办理](条文补录1202.lean#L585) · [第 17 条 · 义务](行为规范004.lean#L459) · [第 18 条 · 组织活动](条文补录1701.lean#L1156) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L714) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L211) · [21](天津市禁毒条例.lean#L184) · [22](天津市禁毒条例.lean#L92) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L232) · [第 25 条 · 义务](行为规范004.lean#L463) · [第 26 条 · 禁止](行为规范004.lean#L467) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1612) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L453) · [30](天津市禁毒条例.lean#L106) · [31](天津市禁毒条例.lean#L122) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1076) · [第 33 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L249) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L229) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1095) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 37 条 · 鼓励事项](条文补录1502.lean#L236) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L247) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L265) · [第 40 条 · 义务](行为规范004.lean#L471) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L164) · [第 42 条 · 罚款区间](数值规则.lean#L1516) · [43](天津市禁毒条例.lean#L136) · [44](天津市禁毒条例.lean#L150) · [第 45 条 · 何时开始施行](条文补录14401.lean#L149) |
| [天津市科学技术进步促进条例](原文/天津市科学技术进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1736) · [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L1628) · [3](天津市科学技术进步促进条例.lean#L11) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L1007) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1114) · [6](天津市科学技术进步促进条例.lean#L25) · [第 7 条 · 各级职责](条文补录701.lean#L1587) · [第 8 条 · 直接负责事项](条文补录801.lean#L1571) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1644) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1551) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L714) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1299) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L1021) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L1035) · [第 15 条 · 义务](行为规范004.lean#L478) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1570) · [第 17 条 · 并列三项任务](条文补录1102.lean#L364) · [18](天津市科学技术进步促进条例.lean#L39) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1589) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L2159) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L1049) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L1137) · [第 23 条 · 层级履行核对](条文补录4701.lean#L538) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L1152) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1608) · [第 26 条 · 鼓励事项](条文补录1502.lean#L250) · [第 27 条 · 规定要求核对](条文补录1401.lean#L1326) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 29 条 · 层级履行核对](条文补录4701.lean#L553) · [第 30 条 · 并列三项任务](条文补录1102.lean#L377) · [第 31 条 · 为字限定与同案行为核对](条文补录8101.lean#L536) · [第 32 条 · 支持事项](条文补录1502.lean#L264) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L2178) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L2197) · [第 36 条 · 可选办理方式](条文补录3101.lean#L1286) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 38 条 · 加强工作](条文补录1701.lean#L1169) · [第 39 条 · 鼓励事项](条文补录1502.lean#L278) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1627) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L1063) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L811) · [第 43 条 · 制度运行与推行核对](条文补录7201.lean#L896) · [第 44 条 · 义务](行为规范004.lean#L482) · [第 45 条 · 义务](行为规范004.lean#L486) · [第 46 条 · 并列五项任务](条文补录1102.lean#L390) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L2216) · [48](天津市科学技术进步促进条例.lean#L53) · [第 49 条 · 制度建设动作核对](条文补录7201.lean#L911) · [50](天津市科学技术进步促进条例.lean#L67) · [第 51 条 · 工作措施与目标分列核对](条文补录10401.lean#L2235) · [第 52 条 · 工作措施与目标分列核对](条文补录10401.lean#L2254) · [第 53 条 · 鼓励事项](条文补录1502.lean#L292) · [第 54 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1133) · [第 55 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1152) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L2273) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L2292) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L2311) · [第 59 条 · 按项核对办理要求](条文补录9301.lean#L726) · [第 60 条 · 义务](行为规范004.lean#L490) · [第 61 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L272) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L2330) · [63](天津市科学技术进步促进条例.lean#L81) · [第 64 条 · 多项原则分项复核](条文补录5901.lean#L521) · [第 65 条 · 两类引用要求核对](条文补录5201.lean#L1167) · [第 66 条 · 制度建设动作核对](条文补录7201.lean#L926) · [第 67 条 · 履职行为处分核对](条文补录3401.lean#L138) · [第 68 条 · 何时开始施行](条文补录004.lean#L687) |
| [天津市突发事件应对条例](原文/天津市突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3) | 76 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 地域和事项](条文补录302.lean#L1535) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L941) · [第 5 条 · 条件义务](条文补录402.lean#L1315) · [第 6 条 · 加强工作](条文补录1701.lean#L1182) · [7](天津市突发事件应对条例.lean#L39) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L1182) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1646) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1171) · [第 11 条 · 可选办理方式](条文补录3101.lean#L1300) · [第 12 条 · 并列义务](条文补录402.lean#L1328) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L1600) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 15 条 · 分句条件义务](条文补录602.lean#L950) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L1611) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L1197) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L1212) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1665) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L727) · [第 21 条 · 并列三项任务](条文补录1102.lean#L403) · [第 22 条 · 直接负责事项](条文补录801.lean#L1586) · [第 23 条 · 依指定依据办理](条文补录1202.lean#L598) · [第 24 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L266) · [第 25 条 · 鼓励与支持事项](条文补录1502.lean#L306) · [第 26 条 · 推动职责核对](条文补录2801.lean#L1092) · [第 27 条 · 并列义务](条文补录402.lean#L1341) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L1624) · [第 29 条 · 依指定依据办理](条文补录1202.lean#L611) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L1637) · [第 31 条 · 各级职责](条文补录701.lean#L1613) · [第 32 条 · 及时办理](条文补录1202.lean#L624) · [第 33 条 · 直接负责事项](条文补录801.lean#L1601) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 35 条 · 制度建立和完善分项核对](条文补录7201.lean#L956) · [第 36 条 · 并列义务](条文补录402.lean#L1354) · [第 37 条 · 明示公职主体的承办范围](条文补录23601.lean#L54) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L1073) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L1650) · [第 40 条 · 层级履行核对](条文补录4701.lean#L568) · [第 41 条 · 层级履行核对](条文补录4701.lean#L583) · [第 42 条 · 立即办理](条文补录1202.lean#L637) · [第 43 条 · 并列义务](条文补录402.lean#L1367) · [第 44 条 · 立即办理](条文补录1202.lean#L650) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L715) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L1227) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L1091) · [第 48 条 · 明列依据与办理记录核对](条文补录7401.lean#L701) · [第 49 条 · 立即办理](条文补录1202.lean#L663) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 52 条 · 可选组织及规划](条文补录3101.lean#L1314) · [第 53 条 · 分句条件义务](条文补录602.lean#L963) · [第 54 条 · 立即办理](条文补录1202.lean#L676) · [第 55 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L283) · [第 56 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 57 条 · 阶段义务](条文补录501.lean#L1315) · [第 58 条 · 及时办理](条文补录1202.lean#L689) · [第 59 条 · 并列两项任务](条文补录1102.lean#L416) · [第 60 条 · 单独分句中的履行义务](条文补录16401.lean#L587) · [第 61 条 · 前件合读与履行义务](条文补录15302.lean#L1109) · [62](天津市突发事件应对条例.lean#L11) · [第 63 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [64](天津市突发事件应对条例.lean#L53) · [第 65 条 · 立即办理](条文补录1202.lean#L702) · [第 66 条 · 前件合读与履行义务](条文补录15302.lean#L1145) · [第 67 条 · 遵照依据核对](条文补录2701.lean#L805) · [第 68 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 69 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L218) · [第 70 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L147) · [第 71 条 · 及时办理](条文补录1202.lean#L715) · [第 72 条 · 并列行为核对](条文补录2301.lean#L1244) · [第 73 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 74 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 75 条 · 明确要求的前件与履行记录](条文补录17201.lean#L283) · [第 76 条 · 何时开始施行](条文补录14205.lean#L586) |
| [天津市突发公共卫生事件应急管理办法](原文/天津市突发公共卫生事件应急管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1751) · [第 2 条 · 地域和事项](条文补录302.lean#L1553) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L605) · [第 4 条 · 村居委员会职责](条文补录701.lean#L1626) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1190) · [第 6 条 · 义务与禁止](条文补录602.lean#L976) · [第 7 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L57) · [第 8 条 · 阶段义务](条文补录501.lean#L1328) · [第 9 条 · 分项义务](条文补录302.lean#L1571) · [第 10 条 · 鼓励与支持事项](条文补录1502.lean#L320) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [12](天津市突发公共卫生事件应急管理办法.lean#L11) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L300) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L915) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L1163) · [第 16 条 · 结合特定情况办理](条文补录1801.lean#L740) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1199) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L317) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1684) · [第 21 条 · 并列三项任务](条文补录1102.lean#L429) · [第 22 条 · 阶段义务](条文补录501.lean#L1341) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [第 25 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 26 条 · 刑事责任分支](条文补录1002.lean#L234) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L470) · [第 28 条 · 何时开始施行](条文补录14401.lean#L163) |
| [天津市绿化条例](原文/天津市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1811) · [第 2 条 · 地域和事项](条文补录302.lean#L1649) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1228) · [第 4 条 · 义务](行为规范004.lean#L646) · [第 5 条 · 直接负责事项](条文补录801.lean#L1661) · [第 6 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1722) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L793) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 义务](行为规范004.lean#L650) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L1067) · [第 13 条 · 禁止](行为规范004.lean#L654) · [第 14 条 · 义务](行为规范004.lean#L658) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1672) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1741) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L743) · [第 18 条 · 比例下限](条文补录101.lean#L1785) · [第 19 条 · 义务](行为规范004.lean#L662) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L1175) · [第 21 条 · 规定要求核对](条文补录1401.lean#L1339) · [第 22 条 · 阶段义务](条文补录501.lean#L1380) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L969) · [第 24 条 · 日数余量](条文补录004.lean#L744) · [第 25 条 · 条件义务](条文补录402.lean#L1419) · [第 26 条 · 并列行为核对](条文补录2301.lean#L1300) · [27](天津市绿化条例.lean#L11) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L1105) · [第 29 条 · 制定文件](条文补录1601.lean#L1689) · [第 30 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1253) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L1189) · [第 33 条 · 组织活动](条文补录1701.lean#L1234) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L284) · [第 35 条 · 并列义务](条文补录402.lean#L1432) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 37 条 · 与字限定与同案行为核对](条文补录8101.lean#L551) · [第 38 条 · 禁止](行为规范004.lean#L666) · [第 39 条 · 数量上限](条文补录101.lean#L1806) · [第 40 条 · 数量下限](条文补录101.lean#L1818) · [第 41 条 · 禁止](行为规范004.lean#L670) · [第 42 条 · 按项核对办理规定](条文补录9301.lean#L760) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L730) · [第 44 条 · 阶段义务](条文补录501.lean#L1393) · [第 45 条 · 条件义务](条文补录402.lean#L1445) · [第 46 条 · 依指定依据办理](条文补录1202.lean#L806) · [第 47 条 · 禁止行为](条文补录004.lean#L758) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L1188) · [第 49 条 · 日数余量](条文补录004.lean#L780) · [第 50 条 · 周期办理](条文补录1202.lean#L819) · [第 51 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 52 条 · 禁止行为](条文补录004.lean#L793) · [第 53 条 · 义务](行为规范004.lean#L674) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L1118) · [第 55 条 · 同版引款前件](条文补录10201.lean#L210) · [第 56 条 · 同版引条前件](条文补录10201.lean#L228) · [第 57 条 · 罚款区间](数值规则.lean#L1557) · [第 58 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 59 条 · 罚款区间](条文补录004.lean#L813) · [第 60 条 · 倍数罚款](条文补录101.lean#L1829) · [第 61 条 · 倍数罚款](条文补录101.lean#L1843) · [第 62 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L479) · [第 63 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L497) · [第 64 条 · 罚款区间](条文补录004.lean#L826) · [第 65 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 66 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 67 条 · 完整前件与适用依据分支](条文补录13201.lean#L249) · [第 68 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 69 条 · 何时开始施行](条文补录14205.lean#L634) |
| [天津市网络安全和信息化条例](原文/天津市网络安全和信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb) | 53 | [第 1 条 · 所引规范类别与依据范围](条文补录32005.lean#L9) · [第 2 条 · 地域和事项](条文补录302.lean#L1665) · [3](天津市网络安全和信息化条例.lean#L66) · [4](天津市网络安全和信息化条例.lean#L80) · [第 5 条 · 直接负责事项](条文补录801.lean#L1676) · [第 6 条 · 地方机关的辖区与机构类别](条文补录32006.lean#L25) · [7](天津市网络安全和信息化条例.lean#L94) · [第 8 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L71) · [第 9 条 · 同一事项的多项并列要求](条文补录32009.lean#L23) · [10](天津市网络安全和信息化条例.lean#L108) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L26) · [第 12 条 · 立即办理](条文补录1202.lean#L832) · [第 13 条 · 鼓励事项](条文补录1502.lean#L362) · [第 14 条 · 指定主体共同办理的核对](条文补录13901.lean#L622) · [第 15 条 · 有关部门协作的角色与方向](条文补录32902.lean#L35) · [第 16 条 · 地方程序中的时间与方式要求](条文补录32010.lean#L30) · [第 17 条 · 有关部门协作的角色与方向](条文补录32902.lean#L48) · [第 18 条 · 并列五项任务](条文补录1102.lean#L468) · [19](天津市网络安全和信息化条例.lean#L122) · [20](天津市网络安全和信息化条例.lean#L136) · [第 21 条 · 两项禁止](条文补录602.lean#L1080) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L861) · [第 23 条 · 规定要求核对](条文补录1401.lean#L1365) · [24](天津市网络安全和信息化条例.lean#L11) · [第 25 条 · 立即办理](条文补录1202.lean#L845) · [第 26 条 · 同一事项的多项并列要求](条文补录32009.lean#L38) · [27](天津市网络安全和信息化条例.lean#L150) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L1144) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [30](天津市网络安全和信息化条例.lean#L164) · [第 31 条 · 阶段义务](条文补录501.lean#L1406) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L878) · [第 33 条 · 并列两项任务](条文补录1102.lean#L481) · [第 34 条 · 并列四项任务](条文补录1102.lean#L494) · [第 35 条 · 并列五项任务](条文补录1102.lean#L507) · [第 36 条 · 办理程度核对](条文补录2501.lean#L1157) · [第 37 条 · 并列四项任务](条文补录1102.lean#L520) · [第 38 条 · 层级履行核对](条文补录4701.lean#L643) · [第 39 条 · 明示途径核对](条文补录2701.lean#L857) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L2387) · [第 41 条 · 层级履行核对](条文补录4701.lean#L658) · [第 42 条 · 鼓励事项](条文补录1502.lean#L376) · [第 43 条 · 并列四项任务](条文补录1102.lean#L533) · [第 44 条 · 同一事项的多项并列要求](条文补录32009.lean#L53) · [第 45 条 · 并列两项任务](条文补录1102.lean#L546) · [46](天津市网络安全和信息化条例.lean#L178) · [第 47 条 · 并列两项任务](条文补录1102.lean#L559) · [48](天津市网络安全和信息化条例.lean#L192) · [49](天津市网络安全和信息化条例.lean#L40) · [第 50 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 51 条 · 刑事责任分支](条文补录1002.lean#L351) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L476) · [第 53 条 · 何时开始施行](条文补录32003.lean#L14) |
| [天津市老年人教育条例](原文/天津市老年人教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1826) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 3 条 · 办理程度核对](条文补录2501.lean#L1170) · [第 4 条 · 各级职责](条文补录701.lean#L1730) · [第 5 条 · 直接负责事项](条文补录801.lean#L1691) · [6](天津市老年人教育条例.lean#L11) · [第 7 条 · 鼓励事项](条文补录1502.lean#L390) · [第 8 条 · 各级职责](条文补录701.lean#L1743) · [第 9 条 · 按项核对权利行使](条文补录9301.lean#L777) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L332) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L342) · [第 12 条 · 何时开始施行](条文补录14205.lean#L665) |
| [天津市肥料管理条例](原文/天津市肥料管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1856) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L2539) · [第 4 条 · 职责分工事项](条文补录801.lean#L1751) · [第 5 条 · 并列行为核对](条文补录2301.lean#L1314) · [第 6 条 · 单独分句中的禁止行为](条文补录16401.lean#L623) · [第 7 条 · 前一环节结束后的事项时序](条文补录11201.lean#L120) · [第 8 条 · 首项核对办理要求](条文补录17501.lean#L264) · [第 9 条 · 清单义务适用](条文补录2001.lean#L321) · [第 10 条 · 工作日数余量](条文补录004.lean#L905) · [第 11 条 · 普遍禁止](条文补录701.lean#L1769) · [第 12 条 · 分句条件义务](条文补录602.lean#L1093) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L1216) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L1272) · [15](天津市肥料管理条例.lean#L11) · [第 16 条 · 义务](行为规范004.lean#L814) · [第 17 条 · 条件下的两项义务](条文补录602.lean#L1106) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 19 条 · 阶段义务](条文补录501.lean#L1419) · [第 20 条 · 分句条件义务](条文补录602.lean#L1119) · [第 21 条 · 登记备案要求](条文补录2401.lean#L531) · [第 22 条 · 条件义务](条文补录402.lean#L1471) · [第 23 条 · 义务](行为规范004.lean#L818) · [第 24 条 · 义务](行为规范004.lean#L822) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L768) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L1005) · [第 27 条 · 条件禁止](条文补录402.lean#L1484) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 29 条 · 义务](行为规范004.lean#L826) · [第 30 条 · 义务](行为规范004.lean#L830) · [第 31 条 · 义务](行为规范004.lean#L834) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 33 条 · 条件下的义务与禁止](条文补录602.lean#L1132) · [第 34 条 · 普遍禁止](条文补录701.lean#L1782) · [第 35 条 · 禁止](行为规范004.lean#L838) · [第 36 条 · 罚款区间](条文补录004.lean#L918) · [第 37 条 · 罚款区间](条文补录004.lean#L931) · [第 38 条 · 处罚条件及认定核对](条文补录13701.lean#L641) · [第 39 条 · 限期指令核对](条文补录2601.lean#L460) · [第 40 条 · 刑事责任分支](条文补录1002.lean#L390) · [第 41 条 · 罚款区间](数值规则.lean#L1583) · [第 42 条 · 罚款区间](条文补录004.lean#L944) · [第 43 条 · 罚款区间](条文补录004.lean#L957) · [第 44 条 · 倍数罚款](条文补录101.lean#L1881) · [第 45 条 · 倍数罚款](条文补录101.lean#L1895) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L403) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 48 条 · 何时开始施行](条文补录14205.lean#L679) |
| [天津市节约用水条例](原文/天津市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1871) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L566) · [第 3 条 · 义务](行为规范004.lean#L845) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L522) · [第 5 条 · 普遍义务](条文补录701.lean#L1795) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L1031) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 8 条 · 会同办理](条文补录1202.lean#L871) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L870) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L525) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L264) · [第 12 条 · 必经手续要求](条文补录14806.lean#L13) · [第 13 条 · 日数余量](条文补录004.lean#L970) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L216) · [第 15 条 · 义务](行为规范004.lean#L849) · [第 16 条 · 义务](行为规范004.lean#L853) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L1230) · [第 18 条 · 制定文件](条文补录1601.lean#L1741) · [第 19 条 · 义务](行为规范004.lean#L857) · [第 20 条 · 明示途径核对](条文补录2701.lean#L883) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [第 22 条 · 义务](行为规范004.lean#L861) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 25 条 · 阶段义务](条文补录501.lean#L1432) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L775) · [第 27 条 · 并列两项任务](条文补录1102.lean#L598) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L1209) · [第 29 条 · 义务](行为规范004.lean#L865) · [第 30 条 · 义务](行为规范004.lean#L869) · [第 31 条 · 分句条件义务](条文补录602.lean#L1145) · [第 32 条 · 义务](行为规范004.lean#L873) · [33](天津市节约用水条例.lean#L11) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L1329) · [第 35 条 · 制定编制主体](条文补录2201.lean#L1325) · [第 36 条 · 义务](行为规范004.lean#L877) · [第 37 条 · 义务](行为规范004.lean#L881) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L1023) · [第 39 条 · 制定编制主体](条文补录2201.lean#L1338) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L544) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L1183) · [第 42 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 43 条 · 开展活动](条文补录1701.lean#L1260) · [第 44 条 · 义务](行为规范004.lean#L885) · [第 45 条 · 义务](行为规范004.lean#L889) · [第 46 条 · 条件义务](条文补录402.lean#L1497) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1836) · [第 48 条 · 前件和对应事项之事前办理](条文补录19501.lean#L440) · [第 49 条 · 同案履行及禁止核对](条文补录6001.lean#L790) · [第 50 条 · 政策表述与资格](条文补录1902.lean#L1343) · [第 51 条 · 罚款区间](条文补录004.lean#L984) · [第 52 条 · 罚款区间](条文补录004.lean#L999) · [第 53 条 · 罚款区间](条文补录004.lean#L1012) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L659) · [第 55 条 · 罚款区间](数值规则.lean#L1596) · [第 56 条 · 罚款区间](条文补录004.lean#L1030) · [第 57 条 · 罚款区间](条文补录004.lean#L1043) · [第 58 条 · 罚款区间](条文补录004.lean#L1056) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L416) · [第 60 条 · 何时开始施行](条文补录14205.lean#L693) |
| [天津市蓄滞洪区管理条例](原文/天津市蓄滞洪区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1901) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L228) · [第 3 条 · 公告发布主体](条文补录2201.lean#L1351) · [第 4 条 · 直接负责事项](条文补录801.lean#L1781) · [第 5 条 · 必经手续要求](条文补录3501.lean#L111) · [第 6 条 · 协调关系核对](条文补录2701.lean#L896) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1712) · [第 8 条 · 符合要求核对](条文补录3801.lean#L698) · [第 9 条 · 条件义务](条文补录402.lean#L1536) · [第 10 条 · 分句条件禁止](条文补录602.lean#L1184) · [第 11 条 · 办理程度核对](条文补录2501.lean#L1235) · [第 12 条 · 组织职责核对](条文补录2801.lean#L1196) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1732) · [第 14 条 · 办理管理主体](条文补录2201.lean#L1364) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1573) · [16](天津市蓄滞洪区管理条例.lean#L37) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L1752) · [第 19 条 · 鼓励与支持事项](条文补录1502.lean#L544) · [第 20 条 · 制定编制主体](条文补录2201.lean#L1377) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 22 条 · 刑事责任分支](条文补录1002.lean#L455) · [第 23 条 · 罚款上限](条文补录101.lean#L1909) · [第 24 条 · 同版引款前件](条文补录10201.lean#L246) · [第 25 条 · 刑事责任分支](条文补录1002.lean#L468) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L533) · [27](天津市蓄滞洪区管理条例.lean#L11) · [第 28 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L228) · [第 29 条 · 何时开始施行](条文补录14205.lean#L721) |
| [天津市计量管理条例](原文/天津市计量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1931) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L712) · [第 3 条 · 直接负责事项](条文补录801.lean#L1811) · [第 4 条 · 义务](行为规范004.lean#L938) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L2615) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L402) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L844) · [9](天津市计量管理条例.lean#L11) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1676) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L521) · [第 12 条 · 义务](行为规范004.lean#L942) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L786) · [第 14 条 · 数量上限](条文补录101.lean#L1920) · [第 15 条 · 条件义务](条文补录402.lean#L1575) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L1347) · [第 17 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 18 条 · 条件义务](条文补录402.lean#L1588) · [第 19 条 · 完整前件与应办分支](条文补录13201.lean#L283) · [第 20 条 · 分项禁止](条文补录302.lean#L1714) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 22 条 · 按项核对明列禁止](条文补录9301.lean#L794) · [第 23 条 · 加强工作](条文补录1701.lean#L1286) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1692) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L1059) · [第 26 条 · 义务](行为规范004.lean#L946) · [第 27 条 · 分句条件禁止](条文补录602.lean#L1210) · [第 28 条 · 同句分段核对义务与义务](条文补录13001.lean#L156) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L1244) · [第 30 条 · 条件权利行使](条文补录901.lean#L1819) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1304) · [第 32 条 · 前件和对应事项之同时办理](条文补录19501.lean#L476) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L805) · [第 34 条 · 条件下的两项义务](条文补录602.lean#L1223) · [第 35 条 · 罚款上限](条文补录101.lean#L1931) · [第 36 条 · 罚款上限](条文补录101.lean#L1942) · [第 37 条 · 罚款上限](条文补录101.lean#L1953) · [第 38 条 · 罚款区间](条文补录004.lean#L1113) · [第 39 条 · 罚款上限](条文补录101.lean#L1965) · [第 40 条 · 罚款区间](数值规则.lean#L1622) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L494) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L507) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L520) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L504) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L533) · [第 46 条 · 何时开始施行](条文补录14205.lean#L752) |
| [天津市轨道交通运营安全条例](原文/天津市轨道交通运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1946) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L726) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L581) · [第 4 条 · 义务](行为规范004.lean#L953) · [第 5 条 · 义务](行为规范004.lean#L957) · [第 6 条 · 并列三项任务](条文补录1102.lean#L611) · [第 7 条 · 义务](行为规范004.lean#L961) · [第 8 条 · 标准规范核对](条文补录1401.lean#L1404) · [9](天津市轨道交通运营安全条例.lean#L11) · [第 10 条 · 明确适用的标准或规范](条文补录25501.lean#L105) · [第 11 条 · 数量下限](条文补录101.lean#L1976) · [第 12 条 · 并列行为核对](条文补录2301.lean#L1328) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L1248) · [第 14 条 · 分句条件义务](条文补录602.lean#L1236) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L811) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1325) · [第 18 条 · 条件义务](条文补录402.lean#L1601) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1343) · [第 20 条 · 禁止行为](条文补录004.lean#L1126) · [第 21 条 · 义务](行为规范004.lean#L965) · [第 22 条 · 义务](行为规范004.lean#L969) · [第 23 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 24 条 · 义务](行为规范004.lean#L973) · [第 25 条 · 义务](行为规范004.lean#L977) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1767) · [第 27 条 · 义务](行为规范004.lean#L981) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 29 条 · 义务](行为规范004.lean#L985) · [第 30 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [第 31 条 · 条件义务](条文补录402.lean#L1614) · [第 32 条 · 禁止行为](条文补录004.lean#L1145) · [第 33 条 · 义务](行为规范004.lean#L989) · [第 34 条 · 义务](行为规范004.lean#L993) · [第 35 条 · 义务](行为规范004.lean#L997) · [第 36 条 · 并列义务](条文补录402.lean#L1627) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 38 条 · 及时办理](条文补录1202.lean#L936) · [第 39 条 · 义务](行为规范004.lean#L1001) · [第 40 条 · 义务](行为规范004.lean#L1005) · [第 41 条 · 罚款区间](条文补录004.lean#L1170) · [第 42 条 · 罚款区间](数值规则.lean#L1635) · [第 43 条 · 罚款区间](条文补录004.lean#L1183) · [第 44 条 · 罚款区间](条文补录004.lean#L1196) · [第 45 条 · 罚款区间](条文补录004.lean#L1209) · [第 46 条 · 罚款区间](条文补录004.lean#L1233) · [第 47 条 · 罚款区间](条文补录004.lean#L1246) · [第 48 条 · 任一情形](条文补录004.lean#L1259) · [第 49 条 · 处理依据转引核对](条文补录13701.lean#L677) · [第 50 条 · 法律行政法规转致](条文补录1002.lean#L546) · [第 51 条 · 何时开始施行](条文补录14205.lean#L769) |
| [天津市院前医疗急救服务条例](原文/天津市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb) | 51 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 地域和事项](条文补录302.lean#L1912) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1495) · [第 4 条 · 直接负责事项](条文补录801.lean#L1871) · [第 5 条 · 政策表述与事项](条文补录1902.lean#L1441) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L1455) · [7](天津市院前医疗急救服务条例.lean#L42) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L370) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L1392) · [第 10 条 · 并列义务](条文补录402.lean#L1718) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L301) · [第 12 条 · 并列行为核对](条文补录2301.lean#L1356) · [第 13 条 · 标准规范核对](条文补录1401.lean#L1508) · [第 14 条 · 并列义务](条文补录402.lean#L1731) · [第 15 条 · 立即办理](条文补录1202.lean#L1014) · [第 16 条 · 条件许可行为](条文补录902.lean#L51) · [第 17 条 · 加强工作](条文补录1701.lean#L1338) · [第 18 条 · 条件义务](条文补录402.lean#L1744) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L319) · [第 20 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 21 条 · 主体许可行为](条文补录902.lean#L64) · [第 22 条 · 并列义务](条文补录402.lean#L1757) · [23](天津市院前医疗急救服务条例.lean#L11) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L337) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 26 条 · 并列三项任务](条文补录1102.lean#L663) · [第 27 条 · 加强工作](条文补录1701.lean#L1351) · [第 28 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L351) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L1780) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L355) · [第 31 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L183) · [第 32 条 · 条件许可行为](条文补录902.lean#L77) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L569) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 35 条 · 并列行为核对](条文补录2301.lean#L1370) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 37 条 · 阶段义务](条文补录501.lean#L1510) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1638) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L1287) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L1300) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L1195) · [第 42 条 · 组织职责核对](条文补录2801.lean#L1235) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L1313) · [第 44 条 · 条件许可行为](条文补录902.lean#L90) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L611) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L624) · [第 47 条 · 首项核对列明范围](条文补录17501.lean#L285) · [第 48 条 · 首项核对列明范围](条文补录17501.lean#L306) · [第 49 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 50 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L181) · [第 51 条 · 何时开始施行](条文补录14401.lean#L180) |
| [天津市预算审查监督条例](原文/天津市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L516) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 3 条 · 原则适用核对](条文补录3801.lean#L740) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L690) · [第 5 条 · 及时办理](条文补录1202.lean#L1027) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L581) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L707) · [第 8 条 · 阶段义务](条文补录501.lean#L1523) · [第 9 条 · 同句分段核对义务与义务](条文补录14818.lean#L30) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1792) · [第 11 条 · 阶段义务](条文补录501.lean#L1536) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L208) · [第 13 条 · 义务限定核对·所涉对象](条文补录10001.lean#L432) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L1211) · [第 15 条 · 按项核对审议与决定事项](条文补录9301.lean#L828) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L935) · [第 17 条 · 经指定机关办理的程序前提](条文补录29201.lean#L116) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L388) · [第 19 条 · 按项核对审议与决定事项](条文补录9301.lean#L845) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L804) · [第 21 条 · 层级履行核对](条文补录4701.lean#L778) · [第 22 条 · 并列义务](条文补录402.lean#L1783) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 25 条 · 并列义务](条文补录402.lean#L1796) · [第 26 条 · 机构身份与应办事项记录](条文补录14816.lean#L64) · [第 27 条 · 编制文件](条文补录1601.lean#L1793) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 29 条 · 按项核对审议与决定事项](条文补录9301.lean#L862) · [第 30 条 · 机关与会议行为对应](条文补录29201.lean#L134) · [第 31 条 · 及时办理](条文补录1202.lean#L1040) · [第 32 条 · 层级履行核对](条文补录4701.lean#L793) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L724) · [第 34 条 · 机关与会议行为对应](条文补录29201.lean#L152) · [第 35 条 · 并列义务](条文补录402.lean#L1809) · [第 36 条 · 机构身份与应办事项记录](条文补录14816.lean#L82) · [37](天津市预算审查监督条例.lean#L11) · [第 38 条 · 公示公开要求](条文补录2401.lean#L583) · [第 39 条 · 办理程度核对](条文补录2501.lean#L1326) · [40](天津市预算审查监督条例.lean#L50) · [第 41 条 · 何时开始施行](条文补录14205.lean#L825) |
| [天津市预防和治理校园欺凌若干规定](原文/天津市预防和治理校园欺凌若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2021) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L947) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L101) · [第 4 条 · 加强工作](条文补录1701.lean#L1364) · [第 5 条 · 主语或事项与履行记录](条文补录14809.lean#L30) · [第 6 条 · 清单职责适用](条文补录2001.lean#L405) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L406) · [8](天津市预防和治理校园欺凌若干规定.lean#L11) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L1451) · [第 10 条 · 授权范围和办理记录](条文补录10901.lean#L539) · [第 11 条 · 义务](行为规范005.lean#L283) · [第 12 条 · 义务](行为规范005.lean#L287) · [第 13 条 · 义务](行为规范005.lean#L291) · [第 14 条 · 义务](行为规范005.lean#L295) · [第 15 条 · 周期办理](条文补录1202.lean#L1053) · [第 16 条 · 义务](行为规范005.lean#L299) · [第 17 条 · 义务](行为规范005.lean#L303) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L822) · [第 19 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 20 条 · 及时办理](条文补录1202.lean#L1066) · [第 21 条 · 义务](行为规范005.lean#L307) · [第 22 条 · 义务](行为规范005.lean#L311) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L1248) · [第 24 条 · 配合职责核对](条文补录2801.lean#L1261) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1323) · [第 26 条 · 鼓励与支持事项](条文补录1502.lean#L656) · [第 27 条 · 同句分段核对禁止与禁止](条文补录14818.lean#L48) · [第 28 条 · 单独分句中的履行义务](条文补录16401.lean#L695) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1469) · [第 30 条 · 期限余量](数值规则.lean#L1713) · [第 31 条 · 日数余量](条文补录004.lean#L1564) · [第 32 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L572) · [第 33 条 · 阶段义务](条文补录501.lean#L1549) · [第 34 条 · 立即办理](条文补录1202.lean#L1079) · [第 35 条 · 未满周岁](条文补录101.lean#L2064) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L713) · [第 37 条 · 赔偿和致损归属核对](条文补录14808.lean#L47) · [38](天津市预防和治理校园欺凌若干规定.lean#L25) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L650) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L589) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L663) · [第 42 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L198) · [第 43 条 · 何时开始施行](条文补录14205.lean#L839) |
| [天津市食品安全条例](原文/天津市食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0) | 94 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2051) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L754) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1342) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1243) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L1392) · [第 6 条 · 直接负责事项](条文补录801.lean#L1901) · [第 7 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L27) · [第 8 条 · 义务](行为规范005.lean#L345) · [第 9 条 · 并列六项任务](条文补录1102.lean#L702) · [第 10 条 · 义务](行为规范005.lean#L349) · [第 11 条 · 条件义务](条文补录403.lean#L28) · [第 12 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L432) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L424) · [第 14 条 · 义务](行为规范005.lean#L353) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1483) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L961) · [第 17 条 · 禁止](行为规范005.lean#L357) · [第 18 条 · 义务](行为规范005.lean#L361) · [第 19 条 · 义务事项明示除外核对](条文补录8601.lean#L137) · [第 20 条 · 义务](行为规范005.lean#L365) · [第 21 条 · 标准规范核对](条文补录1401.lean#L1547) · [第 22 条 · 义务](行为规范005.lean#L369) · [第 23 条 · 并列行为核对](条文补录2301.lean#L1398) · [第 24 条 · 分项义务](条文补录302.lean#L1967) · [第 25 条 · 分项义务](条文补录302.lean#L1989) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L1525) · [第 27 条 · 条件禁止](条文补录403.lean#L41) · [第 28 条 · 义务](行为规范005.lean#L373) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L1339) · [第 30 条 · 义务](行为规范005.lean#L377) · [第 31 条 · 鼓励与支持事项](条文补录1502.lean#L684) · [第 32 条 · 分句条件义务](条文补录602.lean#L1496) · [第 33 条 · 禁止行为](条文补录004.lean#L1608) · [第 34 条 · 义务](行为规范005.lean#L381) · [第 35 条 · 数量下限](条文补录102.lean#L13) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L820) · [第 37 条 · 对应履行行为与禁止行为](条文补录9501.lean#L159) · [第 38 条 · 期限余量](数值规则.lean#L1727) · [第 39 条 · 配合职责核对](条文补录2801.lean#L1300) · [第 40 条 · 义务](行为规范005.lean#L385) · [第 41 条 · 分项义务](条文补录303.lean#L14) · [第 42 条 · 义务](行为规范005.lean#L389) · [第 43 条 · 加强工作](条文补录1701.lean#L1377) · [第 44 条 · 并列原则核对](条文补录1401.lean#L1560) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L1300) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L963) · [第 47 条 · 义务](行为规范005.lean#L393) · [第 48 条 · 条件义务](条文补录403.lean#L54) · [第 49 条 · 层级履行核对](条文补录4701.lean#L808) · [第 50 条 · 制度运行与推行核对](条文补录7201.lean#L1061) · [第 51 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 52 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L54) · [第 53 条 · 全部条件](条文补录004.lean#L1628) · [第 54 条 · 条件义务](条文补录403.lean#L67) · [第 55 条 · 全部条件](条文补录004.lean#L1645) · [第 56 条 · 条件义务](条文补录403.lean#L80) · [第 57 条 · 分句条件义务](条文补录602.lean#L1509) · [第 58 条 · 分项义务](条文补录303.lean#L35) · [第 59 条 · 数量下限](条文补录102.lean#L25) · [第 60 条 · 数量下限](条文补录102.lean#L45) · [第 61 条 · 单项禁止记录核对](条文补录10101.lean#L272) · [第 62 条 · 工作日数余量](条文补录004.lean#L1661) · [第 63 条 · 分句条件义务](条文补录602.lean#L1522) · [第 64 条 · 义务](行为规范005.lean#L397) · [第 65 条 · 义务](行为规范005.lean#L401) · [第 66 条 · 报批后单项程序核对](条文补录4501.lean#L259) · [第 67 条 · 义务](行为规范005.lean#L405) · [第 68 条 · 条件义务](条文补录403.lean#L93) · [第 69 条 · 义务](行为规范005.lean#L409) · [第 70 条 · 义务](行为规范005.lean#L413) · [第 71 条 · 立即办理](条文补录1202.lean#L1105) · [第 72 条 · 条件义务](条文补录403.lean#L106) · [第 73 条 · 可选行为及其限定核对](条文补录7601.lean#L1756) · [第 74 条 · 义务](行为规范005.lean#L417) · [第 75 条 · 工作措施与目标分列核对](条文补录14820.lean#L88) · [第 76 条 · 直接负责事项](条文补录801.lean#L1916) · [第 77 条 · 会同办理](条文补录1202.lean#L1118) · [第 78 条 · 加强工作](条文补录1701.lean#L1390) · [第 79 条 · 条件许可行为](条文补录902.lean#L142) · [第 80 条 · 立即办理](条文补录1202.lean#L1131) · [第 81 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 82 条 · 并列四项任务](条文补录1102.lean#L715) · [第 83 条 · 立即办理](条文补录1202.lean#L1144) · [第 84 条 · 须事先办理手续](条文补录1301.lean#L1651) · [第 85 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L587) · [第 86 条 · 罚款区间](条文补录004.lean#L1674) · [第 87 条 · 罚款区间](条文补录004.lean#L1688) · [第 88 条 · 罚款区间](条文补录004.lean#L1701) · [第 89 条 · 罚款区间](条文补录004.lean#L1715) · [第 90 条 · 罚款区间](条文补录004.lean#L1730) · [第 91 条 · 刑事责任分支](条文补录1002.lean#L676) · [第 92 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L373) · [93](天津市食品安全条例.lean#L11) · [第 94 条 · 何时开始施行](条文补录004.lean#L1744) |
| [天津新技术产业园区管理条例](原文/天津新技术产业园区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2066) · [2](天津新技术产业园区管理条例.lean#L44) · [第 3 条 · 职责清单中适用项目的记录](条文补录12801.lean#L250) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L964) · [第 5 条 · 鼓励事项](条文补录1502.lean#L698) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L1076) · [第 7 条 · 鼓励事项](条文补录1502.lean#L712) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L831) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L1313) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L1259) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1361) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L334) · [第 13 条 · 办理管理主体](条文补录2201.lean#L1455) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L741) · [第 15 条 · 明列经办方与办理记录](条文补录12401.lean#L177) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L1342) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L878) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L840) · [19](天津新技术产业园区管理条例.lean#L58) · [20](天津新技术产业园区管理条例.lean#L11) · [第 21 条 · 首项明确行为的选择办理](条文补录18401.lean#L504) · [第 22 条 · 周期办理](条文补录1202.lean#L1157) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1812) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L1832) · [第 25 条 · 并列行为核对](条文补录2301.lean#L1412) · [第 26 条 · 条件下的两项义务](条文补录602.lean#L1535) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L1091) · [第 28 条 · 并列义务](条文补录403.lean#L119) · [第 29 条 · 并列四项任务](条文补录1102.lean#L728) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L1407) · [31](天津新技术产业园区管理条例.lean#L72) · [32](天津新技术产业园区管理条例.lean#L85) · [33](天津新技术产业园区管理条例.lean#L107) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [35](天津新技术产业园区管理条例.lean#L120) · [第 36 条 · 许可条件与依据](条文补录2101.lean#L844) · [第 37 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L162) · [第 38 条 · 前件合读与选择办理](条文补录15302.lean#L1541) · [第 39 条 · 前件合读与选择办理](条文补录15302.lean#L1559) · [第 40 条 · 何时开始施行](条文补录14205.lean#L856) |
| [天津滨海新区条例](原文/天津滨海新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2096) · [2](天津滨海新区条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L1595) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L1095) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L980) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L1113) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L671) · [第 8 条 · 推进职责核对](条文补录2801.lean#L1352) · [第 9 条 · 义务](行为规范005.lean#L439) · [第 10 条 · 义务](行为规范005.lean#L443) · [第 11 条 · 分项义务](条文补录303.lean#L61) · [12](天津滨海新区条例.lean#L33) · [第 13 条 · 义务](行为规范005.lean#L447) · [第 14 条 · 义务](行为规范005.lean#L451) · [第 15 条 · 义务](行为规范005.lean#L455) · [第 16 条 · 义务](行为规范005.lean#L459) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L1806) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1613) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L1581) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15602.lean#L69) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 22 条 · 政策表述与事项](条文补录1902.lean#L1595) · [第 23 条 · 办理程度核对](条文补录2501.lean#L1352) · [第 24 条 · 支持职责核对](条文补录2801.lean#L1365) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1631) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L1609) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L1131) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L997) · [第 29 条 · 选项和选项分句分别核对](条文补录10301.lean#L348) · [第 30 条 · 工作措施与目标分列核对](条文补录10402.lean#L145) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L1150) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L886) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L1649) · [第 34 条 · 并列三项任务](条文补录1102.lean#L767) · [第 35 条 · 办理程度核对](条文补录2501.lean#L1365) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 37 条 · 支持职责核对](条文补录2801.lean#L1378) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L1623) · [第 39 条 · 支持职责核对](条文补录2801.lean#L1391) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L1404) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L1819) · [第 42 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L372) · [第 43 条 · 义务](行为规范005.lean#L463) · [第 44 条 · 加强工作力度核对](条文补录2801.lean#L1417) · [第 45 条 · 政策表述与事项](条文补录1902.lean#L1637) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L1667) · [第 47 条 · 健全或完善事项](条文补录1602.lean#L12) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L1168) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L1651) · [第 50 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L392) · [第 51 条 · 前件合读与履行义务](条文补录15302.lean#L1685) · [第 52 条 · 义务](行为规范005.lean#L467) · [第 53 条 · 文内指定范围与参照适用](条文补录21301.lean#L39) · [第 54 条 · 何时开始施行](条文补录004.lean#L1770) |
| [天津市专业技术人员和管理人员继续教育条例](原文/天津市专业技术人员和管理人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L23) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 10 条 · 数量下限](条文补录101.lean#L24) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 12 条 · 主体许可行为](条文补录901.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L27) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 期限余量](数值规则.lean#L25) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 19 条 · 登记备案要求](条文补录2401.lean#L37) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 任一情形](条文补录001.lean#L155) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 24 条 · 何时开始施行](条文补录14204.lean#L42) |
| [天津市产品质量监督条例](原文/天津市产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 3 条 · 义务](行为规范001.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 任一情形](条文补录001.lean#L173) · [第 7 条 · 任一情形](条文补录001.lean#L193) · [第 8 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 分项义务](条文补录301.lean#L199) · [第 11 条 · 制定编制主体](条文补录2201.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 16 条 · 日数余量](条文补录001.lean#L213) · [第 17 条 · 日数余量](条文补录001.lean#L229) · [第 18 条 · 罚款区间](数值规则.lean#L38) · [第 19 条 · 罚款区间](条文补录001.lean#L242) · [第 20 条 · 同版引条前件](条文补录10201.lean#L12) · [第 21 条 · 罚款区间](条文补录001.lean#L255) · [第 22 条 · 罚款区间](条文补录001.lean#L268) · [第 23 条 · 罚款区间](条文补录001.lean#L281) · [第 24 条 · 罚款区间](条文补录001.lean#L295) · [第 25 条 · 罚款区间](条文补录001.lean#L308) · [第 26 条 · 罚款区间](条文补录001.lean#L321) · [第 27 条 · 分句条件义务](条文补录601.lean#L118) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 何时开始施行](条文补录14204.lean#L118) |
| [天津市人民代表大会代表议案条例](原文/天津市人民代表大会代表议案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 并列两项任务](条文补录1101.lean#L494) · [第 4 条 · 全部条件](条文补录001.lean#L348) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 7 条 · 分句条件义务](条文补录601.lean#L157) · [第 8 条 · 义务](行为规范001.lean#L64) · [第 9 条 · 过半数](条文补录101.lean#L109) · [第 10 条 · 可选行为记录](条文补录9901.lean#L69) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 12 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 13 条 · 指定主体作出决定的核对](条文补录13901.lean#L61) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 16 条 · 期限余量](数值规则.lean#L65) · [第 17 条 · 明确事项核对](条文补录3001.lean#L38) · [第 18 条 · 条件许可行为](条文补录901.lean#L194) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L156) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L169) · [第 21 条 · 报告报送要求](条文补录2401.lean#L63) · [第 22 条 · 邀请职责核对](条文补录2801.lean#L182) · [第 23 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 25 条 · 何时开始施行](条文补录14204.lean#L202) |
| [天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法](原文/天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 3 条 · 主体许可行为](条文补录901.lean#L207) · [第 4 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 5 条 · 前件和对应事项之事后办理](条文补录19501.lean#L62) · [第 6 条 · 可选决策程序](条文补录3101.lean#L166) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 8 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 9 条 · 明确事项核对](条文补录3001.lean#L64) · [第 10 条 · 期限余量](数值规则.lean#L79) · [第 11 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 14 条 · 日数余量](条文补录001.lean#L364) · [第 15 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [第 16 条 · 可选决策程序](条文补录3101.lean#L194) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 18 条 · 条件许可行为](条文补录901.lean#L220) · [第 19 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 21 条 · 何时开始施行](条文补录14204.lean#L250) |
| [天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例](原文/天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 并列四项任务](条文补录1101.lean#L507) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L71) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 11 条 · 登记备案要求](条文补录2401.lean#L89) · [第 12 条 · 日数余量](条文补录001.lean#L378) · [第 13 条 · 日数余量](条文补录001.lean#L394) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 17 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 18 条 · 加强工作](条文补录1701.lean#L181) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 20 条 · 日数余量](条文补录001.lean#L409) · [第 21 条 · 任一情形](条文补录001.lean#L423) · [第 22 条 · 加强工作](条文补录1701.lean#L194) · [第 23 条 · 义务](行为规范001.lean#L75) · [第 24 条 · 日数余量](条文补录001.lean#L442) · [第 25 条 · 工作日数余量](条文补录001.lean#L456) · [第 26 条 · 日数余量](条文补录001.lean#L472) · [第 27 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 30 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 32 条 · 条件义务](条文补录401.lean#L223) · [第 33 条 · 明确事项核对](条文补录3001.lean#L77) · [第 34 条 · 期限余量](数值规则.lean#L92) · [第 35 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 37 条 · 日数余量](条文补录001.lean#L491) · [第 38 条 · 条件许可行为](条文补录901.lean#L233) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 条件义务](条文补录401.lean#L236) · [第 41 条 · 并列行为核对](条文补录2301.lean#L124) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 43 条 · 加强工作](条文补录1701.lean#L207) · [第 44 条 · 加强工作](条文补录1701.lean#L220) · [第 45 条 · 层级履行核对](条文补录4701.lean#L133) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 47 条 · 及时办理](条文补录1201.lean#L195) · [第 48 条 · 报告报送要求](条文补录2401.lean#L102) · [第 49 条 · 日数余量](条文补录001.lean#L505) · [第 50 条 · 义务](行为规范001.lean#L79) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 52 条 · 制度建立和完善分项核对](条文补录7201.lean#L116) · [第 53 条 · 并列两项任务](条文补录1101.lean#L520) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 55 条 · 何时开始施行](条文补录14204.lean#L264) |
| [天津市供热用热条例](原文/天津市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 条件义务](条文补录401.lean#L366) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L582) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L57) · [第 7 条 · 义务](行为规范001.lean#L120) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 9 条 · 条件义务](条文补录401.lean#L379) · [第 10 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 14 条 · 条件禁止](条文补录401.lean#L392) · [第 15 条 · 条件义务](条文补录401.lean#L405) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 20 条 · 制定编制主体](条文补录2201.lean#L168) · [第 21 条 · 任一情形](条文补录001.lean#L648) · [第 22 条 · 条件义务](条文补录401.lean#L418) · [第 23 条 · 义务](行为规范001.lean#L124) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 25 条 · 另有约定援引核对](条文补录8001.lean#L71) · [第 26 条 · 义务](行为规范001.lean#L128) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 28 条 · 办理管理主体](条文补录2201.lean#L181) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 30 条 · 依规办理核对](条文补录3801.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L132) · [第 32 条 · 阶段义务](条文补录501.lean#L80) · [第 33 条 · 分句条件义务](条文补录601.lean#L274) · [第 34 条 · 条件义务](条文补录401.lean#L431) · [第 35 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 38 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 39 条 · 罚款区间](条文补录001.lean#L665) · [第 40 条 · 罚款区间](条文补录001.lean#L680) · [第 41 条 · 罚款区间](数值规则.lean#L134) · [第 42 条 · 罚款区间](条文补录001.lean#L698) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 44 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 45 条 · 何时开始施行](条文补录14204.lean#L402) |
| [天津市供电用电条例](原文/天津市供电用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 直接负责事项](条文补录801.lean#L191) · [第 4 条 · 普遍禁止](条文补录701.lean#L300) · [第 5 条 · 义务](行为规范001.lean#L139) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 8 条 · 义务](行为规范001.lean#L143) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 加强工作](条文补录1701.lean#L311) · [第 11 条 · 分句条件义务](条文补录601.lean#L287) · [第 12 条 · 必经手续要求](条文补录3501.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 14 条 · 数量上限](条文补录101.lean#L185) · [第 15 条 · 义务](行为规范001.lean#L151) · [第 16 条 · 提前量](条文补录101.lean#L197) · [第 17 条 · 日数余量](条文补录001.lean#L711) · [第 18 条 · 禁止行为](条文补录001.lean#L725) · [第 19 条 · 数量下限](条文补录101.lean#L211) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 22 条 · 事后履责分支核对](条文补录3701.lean#L208) · [第 23 条 · 标准规范核对](条文补录1401.lean#L78) · [第 24 条 · 义务](行为规范001.lean#L155) · [第 25 条 · 办理管理主体](条文补录2201.lean#L194) · [第 26 条 · 可选手段及所属事项核对](条文补录9001.lean#L41) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 28 条 · 期限余量](数值规则.lean#L150) · [第 29 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L83) · [第 30 条 · 条件许可行为](条文补录901.lean#L350) · [第 31 条 · 条件义务](条文补录401.lean#L444) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 33 条 · 并列行为核对](条文补录2301.lean#L152) · [第 34 条 · 义务](行为规范001.lean#L159) · [第 35 条 · 义务](行为规范001.lean#L163) · [第 36 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 37 条 · 义务](行为规范001.lean#L167) · [第 38 条 · 制定编制主体](条文补录2201.lean#L207) · [第 39 条 · 义务](行为规范001.lean#L171) · [第 40 条 · 禁止行为](条文补录001.lean#L743) · [第 41 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 44 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 45 条 · 罚款区间](条文补录001.lean#L761) · [第 46 条 · 罚款区间](条文补录001.lean#L774) · [第 47 条 · 倍数罚款](条文补录101.lean#L223) · [第 48 条 · 罚款区间](条文补录001.lean#L787) · [第 49 条 · 条件许可行为](条文补录901.lean#L363) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 51 条 · 决定审批主体](条文补录2201.lean#L220) · [第 52 条 · 何时开始施行](条文补录14204.lean#L416) |
| [天津市促进会展业发展条例](原文/天津市促进会展业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L178) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 并列四项任务](条文补录1101.lean#L637) · [第 7 条 · 义务](行为规范001.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L186) · [第 9 条 · 义务](行为规范001.lean#L190) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 12 条 · 义务](行为规范001.lean#L198) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 15 条 · 义务](行为规范001.lean#L202) · [第 16 条 · 义务](行为规范001.lean#L206) · [第 17 条 · 义务](行为规范001.lean#L210) · [第 18 条 · 义务](行为规范001.lean#L214) · [第 19 条 · 加强工作](条文补录1701.lean#L363) · [第 20 条 · 义务](行为规范001.lean#L218) · [第 21 条 · 明示主体的整句履行义务](条文补录15004.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L222) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 25 条 · 支持职责核对](条文补录2801.lean#L338) · [第 26 条 · 义务](行为规范001.lean#L226) · [第 27 条 · 义务](行为规范001.lean#L230) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L639) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 31 条 · 义务](行为规范001.lean#L234) · [第 32 条 · 义务](行为规范001.lean#L238) · [第 33 条 · 义务](行为规范001.lean#L242) · [第 34 条 · 鼓励事项](条文补录1501.lean#L334) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L658) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 37 条 · 义务](行为规范001.lean#L246) · [第 38 条 · 义务](行为规范001.lean#L250) · [第 39 条 · 义务](行为规范001.lean#L254) · [第 40 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L800) |
| [天津市促进智能网联汽车发展条例](原文/天津市促进智能网联汽车发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L436) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 义务](行为规范001.lean#L340) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 10 条 · 鼓励事项](条文补录1501.lean#L586) · [第 11 条 · 并列三项任务](条文补录1101.lean#L871) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 14 条 · 义务](行为规范001.lean#L344) · [第 15 条 · 义务](行为规范001.lean#L348) · [第 16 条 · 义务](行为规范001.lean#L352) · [第 17 条 · 义务](行为规范001.lean#L356) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 19 条 · 义务](行为规范001.lean#L360) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 21 条 · 义务](行为规范001.lean#L364) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 25 条 · 义务](行为规范001.lean#L368) · [第 26 条 · 指定主体共同办理的核对](条文补录14815.lean#L27) · [第 27 条 · 条件许可行为](条文补录901.lean#L441) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 29 条 · 条件许可行为](条文补录901.lean#L454) · [第 30 条 · 分项义务](条文补录301.lean#L454) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 32 条 · 分项义务](条文补录301.lean#L477) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 35 条 · 义务](行为规范001.lean#L372) · [第 36 条 · 加强工作](条文补录1701.lean#L415) · [第 37 条 · 并列义务](条文补录401.lean#L483) · [第 38 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 39 条 · 立即办理](条文补录1201.lean#L312) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 43 条 · 何时开始施行](条文补录001.lean#L840) |
| [天津市全民阅读促进条例](原文/天津市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 4 条 · 义务](行为规范001.lean#L394) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 6 条 · 鼓励事项](条文补录1501.lean#L740) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L962) · [第 8 条 · 义务](行为规范001.lean#L398) · [第 9 条 · 义务](行为规范001.lean#L402) · [第 10 条 · 义务](行为规范001.lean#L406) · [第 11 条 · 义务](行为规范001.lean#L410) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 13 条 · 义务](行为规范001.lean#L414) · [第 14 条 · 鼓励事项](条文补录1501.lean#L754) · [第 15 条 · 义务](行为规范001.lean#L418) · [第 16 条 · 义务](行为规范001.lean#L422) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L768) · [第 19 条 · 鼓励事项](条文补录1501.lean#L782) · [第 20 条 · 鼓励事项](条文补录1501.lean#L796) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 25 条 · 条件义务](条文补录401.lean#L535) · [第 26 条 · 支持事项](条文补录1501.lean#L810) · [第 27 条 · 结合情形核对](条文补录2701.lean#L168) · [第 28 条 · 义务](行为规范001.lean#L426) · [第 29 条 · 义务](行为规范001.lean#L430) · [第 30 条 · 法律法规转致](条文补录1001.lean#L273) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 34 条 · 何时开始施行](条文补录001.lean#L891) |
| [天津市公共电信基础设施建设和保护条例](原文/天津市公共电信基础设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L584) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 义务](行为规范001.lean#L475) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 两项禁止](条文补录601.lean#L430) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 8 条 · 并列原则核对](条文补录1401.lean#L208) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L479) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 13 条 · 并列行为核对](条文补录2301.lean#L222) · [第 14 条 · 数量下限](条文补录101.lean#L272) · [第 15 条 · 条件义务](条文补录401.lean#L600) · [第 16 条 · 标准规范核对](条文补录1401.lean#L221) · [第 17 条 · 依规办理核对](条文补录3801.lean#L110) · [第 18 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 19 条 · 当时履责分支核对](条文补录3701.lean#L264) · [第 20 条 · 分句条件义务](条文补录601.lean#L443) · [第 21 条 · 分句条件义务](条文补录601.lean#L456) · [第 22 条 · 禁止行为](条文补录001.lean#L972) · [第 23 条 · 提前量](条文补录101.lean#L288) · [第 24 条 · 条件义务](条文补录401.lean#L613) · [第 25 条 · 罚款区间](条文补录001.lean#L990) · [第 26 条 · 罚款区间](条文补录001.lean#L1003) · [第 27 条 · 罚款区间](数值规则.lean#L208) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 29 条 · 何时开始施行](条文补录14204.lean#L545) |
| [天津市公园条例](原文/天津市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 义务](行为规范001.lean#L486) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 6 条 · 鼓励事项](条文补录1501.lean#L894) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L490) · [第 9 条 · 规划方案核对](条文补录1401.lean#L234) · [第 10 条 · 条件义务](条文补录401.lean#L626) · [第 11 条 · 分项义务](条文补录301.lean#L600) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 15 条 · 并列行为核对](条文补录2301.lean#L236) · [第 16 条 · 并列行为核对](条文补录2301.lean#L250) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 18 条 · 协调关系核对](条文补录2701.lean#L194) · [第 19 条 · 义务](行为规范001.lean#L494) · [第 20 条 · 清单义务适用](条文补录2001.lean#L97) · [第 21 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 22 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 23 条 · 必经手续要求](条文补录3501.lean#L55) · [第 24 条 · 清单义务适用](条文补录2001.lean#L111) · [第 25 条 · 清单义务适用](条文补录2001.lean#L125) · [第 26 条 · 阶段义务](条文补录501.lean#L106) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 28 条 · 分项义务](条文补录301.lean#L621) · [第 29 条 · 鼓励事项](条文补录1501.lean#L908) · [第 30 条 · 同版引款前件](条文补录10201.lean#L30) · [第 31 条 · 罚款区间](数值规则.lean#L221) · [第 32 条 · 罚款区间](条文补录001.lean#L1021) · [第 33 条 · 完整前件与可选分支](条文补录13201.lean#L62) · [第 34 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L119) · [第 35 条 · 条件许可行为](条文补录901.lean#L493) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 37 条 · 何时开始施行](条文补录14204.lean#L559) |
| [天津市公路管理条例](原文/天津市公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 义务](行为规范001.lean#L528) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 8 条 · 并列原则核对](条文补录1401.lean#L247) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 10 条 · 条件义务](条文补录401.lean#L639) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 12 条 · 办理管理主体](条文补录2201.lean#L259) · [第 13 条 · 分句条件义务](条文补录601.lean#L469) · [第 14 条 · 禁止](行为规范001.lean#L532) · [第 15 条 · 并列原则分项复核](条文补录5901.lean#L161) · [第 16 条 · 条件禁止](条文补录401.lean#L652) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L552) · [第 18 条 · 条件义务](条文补录401.lean#L665) · [第 19 条 · 按参照援引核对办理](条文补录9401.lean#L202) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 21 条 · 义务](行为规范001.lean#L536) · [第 22 条 · 义务](行为规范001.lean#L540) · [第 23 条 · 阶段义务](条文补录501.lean#L119) · [第 24 条 · 阶段义务](条文补录501.lean#L132) · [第 25 条 · 条件义务](条文补录401.lean#L678) · [第 26 条 · 义务](行为规范001.lean#L544) · [第 27 条 · 条件义务](条文补录401.lean#L691) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 29 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 30 条 · 期限余量](数值规则.lean#L234) · [第 31 条 · 分句条件义务](条文补录601.lean#L482) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 33 条 · 条件义务](条文补录401.lean#L704) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 及时办理](条文补录1201.lean#L403) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L145) · [第 38 条 · 依规办理核对](条文补录3801.lean#L152) · [第 39 条 · 条件下的两项禁止](条文补录601.lean#L508) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1118) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 43 条 · 规定要求核对](条文补录1401.lean#L260) · [第 44 条 · 分项禁止](条文补录301.lean#L662) · [第 45 条 · 规定要求核对](条文补录1401.lean#L273) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 47 条 · 义务](行为规范001.lean#L548) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 49 条 · 规定要求核对](条文补录1401.lean#L286) · [第 50 条 · 统筹职责核对](条文补录2801.lean#L429) · [第 51 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 53 条 · 义务](行为规范001.lean#L552) · [第 54 条 · 制度建设动作核对](条文补录7201.lean#L221) · [第 55 条 · 罚款上限](条文补录101.lean#L301) · [第 56 条 · 罚款区间](条文补录001.lean#L1091) · [第 57 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 58 条 · 条件许可行为](条文补录901.lean#L506) · [第 59 条 · 数量下限](条文补录101.lean#L312) · [第 60 条 · 何时开始施行](条文补录14204.lean#L573) |
| [天津市农业机械化促进条例](原文/天津市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L699) · [第 3 条 · 义务](行为规范001.lean#L610) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L236) · [第 6 条 · 鼓励事项](条文补录1501.lean#L978) · [第 7 条 · 义务](行为规范001.lean#L614) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 9 条 · 支持事项](条文补录1501.lean#L992) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 11 条 · 义务](行为规范001.lean#L618) · [第 12 条 · 义务](行为规范001.lean#L622) · [第 13 条 · 义务](行为规范001.lean#L626) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L1006) · [第 16 条 · 分句条件义务](条文补录601.lean#L534) · [第 17 条 · 标准规范核对](条文补录1401.lean#L299) · [第 18 条 · 义务](行为规范001.lean#L630) · [第 19 条 · 并列行为核对](条文补录2301.lean#L278) · [第 20 条 · 数量下限](条文补录101.lean#L326) · [第 21 条 · 分句条件义务](条文补录601.lean#L547) · [第 22 条 · 义务](行为规范001.lean#L634) · [第 23 条 · 加强工作](条文补录1701.lean#L558) · [第 24 条 · 义务](行为规范001.lean#L638) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 26 条 · 义务](行为规范001.lean#L642) · [第 27 条 · 义务](行为规范001.lean#L646) · [第 28 条 · 义务](行为规范001.lean#L650) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 31 条 · 支持事项](条文补录1501.lean#L1020) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 33 条 · 义务](行为规范001.lean#L654) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 35 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 38 条 · 义务](行为规范001.lean#L658) · [第 39 条 · 工作日数余量](条文补录001.lean#L1261) · [第 40 条 · 工作日数余量](条文补录001.lean#L1275) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 42 条 · 周期办理](条文补录1201.lean#L416) · [第 43 条 · 义务](行为规范001.lean#L662) · [第 44 条 · 义务](行为规范001.lean#L666) · [第 45 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 48 条 · 罚款区间](条文补录001.lean#L1288) · [第 49 条 · 罚款区间](数值规则.lean#L261) · [第 50 条 · 罚款区间](条文补录001.lean#L1302) · [第 51 条 · 罚款上限](条文补录101.lean#L339) · [第 52 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 54 条 · 何时开始施行](条文补录14204.lean#L604) |
| [天津市农民教育培训条例](原文/天津市农民教育培训条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 5 条 · 并列义务](条文补录401.lean#L730) · [第 6 条 · 直接负责事项](条文补录801.lean#L431) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 8 条 · 义务](行为规范001.lean#L696) · [第 9 条 · 并列行为核对](条文补录2301.lean#L306) · [第 10 条 · 阶段义务](条文补录501.lean#L184) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L558) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 13 条 · 义务](行为规范001.lean#L700) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L233) · [第 16 条 · 各级职责](条文补录701.lean#L547) · [第 17 条 · 并列行为核对](条文补录2301.lean#L320) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L234) · [第 19 条 · 义务](行为规范001.lean#L704) · [第 20 条 · 可选行为记录](条文补录9901.lean#L240) · [第 21 条 · 罚款区间](数值规则.lean#L287) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 23 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 24 条 · 何时开始施行](条文补录14204.lean#L649) |
| [天津市制定地方性法规听证办法](原文/天津市制定地方性法规听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 可选议事与提交程序](条文补录3101.lean#L418) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 任一情形](条文补录001.lean#L1444) · [第 5 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 7 条 · 按项核对列明范围](条文补录9301.lean#L250) · [第 8 条 · 决定审批主体](条文补录2201.lean#L272) · [第 9 条 · 阶段义务](条文补录501.lean#L210) · [第 10 条 · 义务](行为规范001.lean#L750) · [第 11 条 · 并列行为核对](条文补录2301.lean#L334) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L432) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 15 条 · 条件许可行为](条文补录901.lean#L545) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 17 条 · 可选行为记录](条文补录9901.lean#L259) · [第 18 条 · 义务](行为规范001.lean#L754) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 20 条 · 期限余量](数值规则.lean#L318) · [第 21 条 · 分句条件义务](条文补录601.lean#L599) · [第 22 条 · 及时办理](条文补录1201.lean#L494) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L446) · [第 24 条 · 何时开始施行](条文补录14204.lean#L663) |
| [天津市劳动和社会保障监察条例](原文/天津市劳动和社会保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L816) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 并列行为核对](条文补录2301.lean#L348) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 8 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 9 条 · 分项义务](条文补录301.lean#L832) · [第 10 条 · 逐项职权核对](条文补录4301.lean#L28) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 13 条 · 如实提供](条文补录1201.lean#L520) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 16 条 · 并列行为核对](条文补录2301.lean#L362) · [第 17 条 · 义务](行为规范001.lean#L816) · [第 18 条 · 日数余量](条文补录001.lean#L1592) · [第 19 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 20 条 · 期限余量](数值规则.lean#L349) · [第 21 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L320) · [第 23 条 · 阶段义务](条文补录501.lean#L249) · [第 24 条 · 罚款区间](条文补录001.lean#L1609) · [第 25 条 · 罚款区间](条文补录001.lean#L1622) · [第 26 条 · 罚款区间](条文补录001.lean#L1635) · [第 27 条 · 罚款区间](条文补录001.lean#L1651) · [第 28 条 · 限期指令核对](条文补录2601.lean#L40) · [第 29 条 · 罚款区间](条文补录001.lean#L1665) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 31 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 32 条 · 何时开始施行](条文补录14204.lean#L694) |
| [天津市华侨权益保护条例](原文/天津市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 5 条 · 义务](行为规范001.lean#L846) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1057) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 10 条 · 适用语境与选择办理](条文补录13801.lean#L232) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 12 条 · 条件义务](条文补录401.lean#L795) · [第 13 条 · 条件义务](条文补录401.lean#L808) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 15 条 · 支持事项](条文补录1501.lean#L1090) · [第 16 条 · 分句条件义务](条文补录601.lean#L638) · [第 17 条 · 条件义务](条文补录401.lean#L821) · [第 18 条 · 条件许可行为](条文补录901.lean#L584) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 20 条 · 分句条件义务](条文补录601.lean#L651) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L1104) · [第 22 条 · 普遍禁止](条文补录701.lean#L573) · [第 23 条 · 可选行为及其限定核对](条文补录7601.lean#L332) · [第 24 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L488) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L502) · [第 28 条 · 义务](行为规范001.lean#L850) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 30 条 · 分句条件义务](条文补录601.lean#L664) · [第 31 条 · 义务](行为规范001.lean#L854) · [第 32 条 · 逐项可选行为核对](条文补录7901.lean#L50) · [第 33 条 · 及时办理](条文补录1201.lean#L585) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 35 条 · 何时开始施行](条文补录001.lean#L1728) |
| [天津市历史文化名城保护条例](原文/天津市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L932) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 4 条 · 义务](行为规范001.lean#L861) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 8 条 · 义务](行为规范001.lean#L865) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L87) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L387) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 16 条 · 制定编制主体](条文补录2201.lean#L298) · [第 17 条 · 制定编制主体](条文补录2201.lean#L311) · [第 18 条 · 条件许可行为](条文补录901.lean#L597) · [第 19 条 · 前件与履行记录](条文补录10701.lean#L230) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L516) · [第 21 条 · 义务](行为规范001.lean#L869) · [第 22 条 · 分项义务](条文补录301.lean#L948) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 24 条 · 规划方案核对](条文补录1401.lean#L338) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 27 条 · 规定要求核对](条文补录1401.lean#L351) · [第 28 条 · 数量下限](条文补录101.lean#L405) · [第 29 条 · 义务](行为规范001.lean#L873) · [第 30 条 · 义务](行为规范001.lean#L877) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 33 条 · 分句条件禁止](条文补录601.lean#L677) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 35 条 · 义务](行为规范001.lean#L881) · [第 36 条 · 并列原则分项复核](条文补录5901.lean#L206) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L1076) · [第 38 条 · 层级履行核对](条文补录4701.lean#L283) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 40 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 41 条 · 义务](行为规范001.lean#L885) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 44 条 · 义务](行为规范001.lean#L889) · [第 45 条 · 义务](行为规范001.lean#L893) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1196) · [第 47 条 · 适用语境与行使权利](条文补录13801.lean#L249) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 50 条 · 何时开始施行](条文补录001.lean#L1741) |
| [天津市历史风貌建筑保护条例](原文/天津市历史风貌建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L970) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L364) · [第 5 条 · 义务](行为规范001.lean#L900) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 7 条 · 直接负责事项](条文补录801.lean#L506) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 10 条 · 权利和权利分句分别核对](条文补录10301.lean#L76) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L69) · [第 13 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 16 条 · 普遍禁止](条文补录701.lean#L586) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 20 条 · 清单义务适用](条文补录2001.lean#L153) · [第 21 条 · 分句条件义务](条文补录601.lean#L690) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 24 条 · 禁止行为](条文补录001.lean#L1754) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 28 条 · 及时办理](条文补录1201.lean#L598) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 30 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 31 条 · 义务](行为规范001.lean#L904) · [第 32 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 33 条 · 办理程度核对](条文补录2501.lean#L416) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 35 条 · 义务](行为规范001.lean#L908) · [第 36 条 · 义务](行为规范001.lean#L912) · [第 37 条 · 义务](行为规范001.lean#L916) · [第 38 条 · 两项措施逐项核对](条文补录10401.lean#L1095) · [第 39 条 · 罚款上限](条文补录101.lean#L418) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 41 条 · 罚款区间](条文补录001.lean#L1776) · [第 42 条 · 罚款区间](条文补录001.lean#L1791) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 44 条 · 罚款区间](数值规则.lean#L388) · [第 45 条 · 罚款区间](条文补录001.lean#L1804) · [第 46 条 · 完整前件与可选分支](条文补录13201.lean#L79) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 48 条 · 条件许可行为](条文补录901.lean#L610) · [第 49 条 · 何时开始施行](条文补录14204.lean#L739) |
| [天津市反食品浪费若干规定](原文/天津市反食品浪费若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录301.lean#L986) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 4 条 · 义务](行为规范001.lean#L923) · [第 5 条 · 加强工作](条文补录1701.lean#L597) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 7 条 · 义务](行为规范001.lean#L927) · [第 8 条 · 义务](行为规范001.lean#L931) · [第 9 条 · 村居委员会职责](条文补录701.lean#L599) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 11 条 · 办理程度核对](条文补录2501.lean#L429) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 14 条 · 义务](行为规范001.lean#L935) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 17 条 · 为字限定与同案行为核对](条文补录8101.lean#L161) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 19 条 · 义务](行为规范001.lean#L939) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 21 条 · 明示途径核对](条文补录2701.lean#L285) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L520) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 25 条 · 明示途径核对](条文补录2701.lean#L298) · [第 26 条 · 权利行使逐份记录核对](条文补录9101.lean#L318) · [第 27 条 · 加强工作](条文补录1701.lean#L610) · [第 28 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 29 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 30 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L48) · [第 31 条 · 罚款区间](条文补录001.lean#L1817) · [第 32 条 · 罚款区间](条文补录001.lean#L1831) · [第 33 条 · 罚款区间](数值规则.lean#L401) · [第 34 条 · 何时开始施行](条文补录14204.lean#L753) |
| [天津市商品房管理条例](原文/天津市商品房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 4 条 · 直接负责事项](条文补录801.lean#L521) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 6 条 · 阶段义务](条文补录501.lean#L288) · [第 7 条 · 分句条件义务](条文补录601.lean#L755) · [第 8 条 · 义务](行为规范001.lean#L965) · [第 9 条 · 期限余量](数值规则.lean#L427) · [第 10 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L9) · [第 11 条 · 工作日数余量](条文补录001.lean#L1936) · [第 12 条 · 分句条件义务](条文补录601.lean#L768) · [第 13 条 · 义务](行为规范001.lean#L969) · [第 14 条 · 日数余量](条文补录001.lean#L1955) · [第 15 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 16 条 · 条件禁止](条文补录401.lean#L847) · [第 17 条 · 工作日数余量](条文补录001.lean#L1970) · [第 18 条 · 并列行为核对](条文补录2301.lean#L376) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 20 条 · 分项义务](条文补录301.lean#L1087) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 22 条 · 日数余量](条文补录001.lean#L1991) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 24 条 · 明确事项核对](条文补录3001.lean#L155) · [第 25 条 · 前件和对应事项之同时办理](条文补录19501.lean#L260) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L947) · [第 27 条 · 义务限定核对·时间地点或场合](条文补录14822.lean#L12) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L266) · [第 30 条 · 条件义务](条文补录401.lean#L860) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L284) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L442) · [第 33 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 34 条 · 日数余量](条文补录001.lean#L2005) · [第 35 条 · 日数余量](条文补录001.lean#L2018) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L376) · [第 37 条 · 任一情形](条文补录001.lean#L2038) · [第 38 条 · 任一情形](条文补录001.lean#L2055) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 41 条 · 罚款区间](条文补录001.lean#L2073) · [第 42 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L209) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 44 条 · 何时开始施行](条文补录14204.lean#L784) |
| [天津市土地管理条例](原文/天津市土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1164) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 4 条 · 义务](行为规范001.lean#L983) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 办理管理主体](条文补录2201.lean#L324) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 8 条 · 组织实施主体](条文补录2201.lean#L337) · [第 9 条 · 完整前件与排除分支](条文补录13201.lean#L113) · [第 10 条 · 义务](行为规范001.lean#L987) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 13 条 · 义务](行为规范001.lean#L991) · [第 14 条 · 义务](行为规范001.lean#L995) · [第 15 条 · 明示办理机关与程序步骤](条文补录29201.lean#L62) · [第 16 条 · 日数余量](条文补录001.lean#L2163) · [第 17 条 · 条件义务](条文补录401.lean#L873) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 19 条 · 分句条件义务](条文补录601.lean#L807) · [第 20 条 · 义务](行为规范001.lean#L999) · [第 21 条 · 并列义务](条文补录401.lean#L886) · [第 22 条 · 条件义务](条文补录401.lean#L899) · [第 23 条 · 义务](行为规范001.lean#L1003) · [第 24 条 · 分句条件义务](条文补录601.lean#L820) · [第 25 条 · 组织活动](条文补录1701.lean#L636) · [第 26 条 · 义务](行为规范001.lean#L1007) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L637) · [第 28 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 29 条 · 规定要求核对](条文补录1401.lean#L390) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 31 条 · 数量上限](条文补录101.lean#L429) · [第 32 条 · 明确要求的前件与履行记录](条文补录17201.lean#L67) · [第 33 条 · 义务](行为规范001.lean#L1011) · [第 34 条 · 义务](行为规范001.lean#L1015) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 38 条 · 数量下限](条文补录101.lean#L443) · [第 39 条 · 义务](行为规范001.lean#L1019) · [第 40 条 · 期限余量](数值规则.lean#L456) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 43 条 · 日数余量](条文补录001.lean#L2177) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L1114) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 46 条 · 制定编制主体](条文补录2201.lean#L350) · [第 47 条 · 分句条件义务](条文补录601.lean#L833) · [第 48 条 · 分句条件义务](条文补录601.lean#L846) · [第 49 条 · 分句条件义务](条文补录601.lean#L859) · [第 50 条 · 条件许可行为](条文补录901.lean#L623) · [第 51 条 · 规划方案核对](条文补录1401.lean#L403) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 54 条 · 可选组织及规划](条文补录3101.lean#L530) · [第 55 条 · 分句条件义务](条文补录601.lean#L872) · [第 56 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 57 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 58 条 · 直接负责事项](条文补录801.lean#L551) · [第 59 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [第 60 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 61 条 · 会同办理](条文补录1201.lean#L650) · [第 62 条 · 编制文件](条文补录1601.lean#L649) · [第 63 条 · 规定要求核对](条文补录1401.lean#L416) · [第 64 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 65 条 · 逐项可选行为核对](条文补录7901.lean#L90) · [第 66 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 67 条 · 义务](行为规范001.lean#L1023) · [第 68 条 · 义务](行为规范001.lean#L1027) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 71 条 · 倍数罚款](条文补录101.lean#L457) · [第 72 条 · 倍数罚款](条文补录101.lean#L471) · [第 73 条 · 倍数罚款](条文补录101.lean#L485) · [第 74 条 · 罚款区间](条文补录001.lean#L2192) · [第 75 条 · 罚款区间](条文补录001.lean#L2206) · [第 76 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 77 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 78 条 · 日数余量](条文补录001.lean#L2219) · [第 79 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 81 条 · 何时开始施行](条文补录14204.lean#L815) |
| [天津市土壤污染防治条例](原文/天津市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1180) · [第 3 条 · 原则适用核对](条文补录3801.lean#L236) · [第 4 条 · 义务](行为规范001.lean#L1034) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L251) · [第 7 条 · 义务](行为规范001.lean#L1038) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L266) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L533) · [第 11 条 · 义务](行为规范001.lean#L1042) · [第 12 条 · 登记备案要求](条文补录2401.lean#L232) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 14 条 · 会同办理](条文补录1201.lean#L663) · [第 15 条 · 义务](行为规范001.lean#L1046) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 18 条 · 义务](行为规范001.lean#L1050) · [第 19 条 · 条件义务](条文补录401.lean#L912) · [第 20 条 · 分句条件义务](条文补录601.lean#L885) · [第 21 条 · 加强工作](条文补录1701.lean#L649) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 23 条 · 会同办理](条文补录1201.lean#L676) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 25 条 · 义务](行为规范001.lean#L1054) · [第 26 条 · 各级职责](条文补录701.lean#L612) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L544) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L337) · [第 31 条 · 条件义务](条文补录401.lean#L925) · [第 32 条 · 并列行为核对](条文补录2301.lean#L390) · [第 33 条 · 会同办理](条文补录1201.lean#L689) · [第 34 条 · 义务](行为规范001.lean#L1058) · [第 35 条 · 分句条件义务](条文补录601.lean#L898) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 37 条 · 会同职责核对](条文补录2801.lean#L546) · [第 38 条 · 会同办理](条文补录1201.lean#L702) · [第 39 条 · 编制文件](条文补录1601.lean#L662) · [第 40 条 · 会同办理](条文补录1201.lean#L715) · [第 41 条 · 任一情形](条文补录001.lean#L2232) · [第 42 条 · 阶段义务](条文补录501.lean#L301) · [第 43 条 · 办理管理主体](条文补录2201.lean#L363) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 45 条 · 分句条件义务](条文补录601.lean#L924) · [第 46 条 · 结合情形核对](条文补录2701.lean#L311) · [第 47 条 · 会同办理](条文补录1201.lean#L741) · [第 48 条 · 义务](行为规范001.lean#L1062) · [第 49 条 · 并列行为核对](条文补录2301.lean#L404) · [第 50 条 · 义务](行为规范001.lean#L1066) · [第 51 条 · 可选申请及提议](条文补录3101.lean#L558) · [第 52 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 53 条 · 并列义务](条文补录401.lean#L938) · [第 54 条 · 转引依据与办理记录](条文补录14813.lean#L10) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 56 条 · 罚款区间](条文补录001.lean#L2248) · [第 57 条 · 罚款区间](数值规则.lean#L470) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 59 条 · 何时开始施行](条文补录14204.lean#L829) |
| [天津市地方性法规制定条例](原文/天津市地方性法规制定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 11 条 · 邀请职责核对](条文补录2801.lean#L559) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L572) · [第 13 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 14 条 · 决定审批主体](条文补录2201.lean#L415) · [第 15 条 · 邀请职责核对](条文补录2801.lean#L572) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L586) · [第 18 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L600) · [第 20 条 · 过半数](条文补录101.lean#L499) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L138) · [第 23 条 · 条件义务](条文补录401.lean#L1055) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 25 条 · 阶段义务](条文补录501.lean#L327) · [第 26 条 · 决定审批主体](条文补录2201.lean#L428) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 28 条 · 派员职责核对](条文补录2801.lean#L585) · [第 29 条 · 决定审批主体](条文补录2201.lean#L441) · [第 30 条 · 条件义务](条文补录401.lean#L1068) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L614) · [第 32 条 · 阶段义务](条文补录501.lean#L340) · [第 33 条 · 报告报送要求](条文补录2401.lean#L245) · [第 34 条 · 数量下限](条文补录101.lean#L512) · [第 35 条 · 义务](行为规范001.lean#L1103) · [第 36 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 38 条 · 可选决策程序](条文补录3101.lean#L628) · [第 39 条 · 过半数](条文补录101.lean#L523) · [第 40 条 · 可选办理方式](条文补录3101.lean#L642) · [第 41 条 · 公告发布主体](条文补录2201.lean#L454) · [第 42 条 · 本地机关的归属和特定职务](条文补录31401.lean#L73) · [第 43 条 · 任一情形](条文补录001.lean#L2334) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 45 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 47 条 · 过半数](条文补录101.lean#L538) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L1133) · [第 50 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 51 条 · 办理程度核对](条文补录2501.lean#L481) · [第 52 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 53 条 · 行动时效性核对](条文补录2501.lean#L494) · [第 54 条 · 分项义务](条文补录301.lean#L1275) · [第 55 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 57 条 · 可选决策程序](条文补录3101.lean#L656) · [第 58 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L338) · [第 60 条 · 及时办理](条文补录1201.lean#L780) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 63 条 · 条件义务](条文补录401.lean#L1081) · [第 64 条 · 主体许可行为](条文补录901.lean#L636) · [第 65 条 · 义务](行为规范001.lean#L1107) · [第 66 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L165) · [第 68 条 · 工作措施与目标分列核对](条文补录10401.lean#L1152) · [第 69 条 · 何时开始施行](条文补录14204.lean#L871) |
| [天津市地方金融监督管理条例](原文/天津市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 义务](行为规范001.lean#L1114) · [第 5 条 · 职责分工事项](条文补录801.lean#L611) · [第 6 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1171) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 12 条 · 义务](行为规范001.lean#L1118) · [第 13 条 · 义务](行为规范001.lean#L1122) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 17 条 · 遵照依据核对](条文补录14805.lean#L12) · [第 18 条 · 两项禁止](条文补录601.lean#L950) · [第 19 条 · 义务](行为规范001.lean#L1126) · [第 20 条 · 并列原则分项复核](条文补录5901.lean#L251) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L507) · [第 22 条 · 义务](行为规范001.lean#L1130) · [第 23 条 · 义务](行为规范001.lean#L1134) · [第 24 条 · 数量下限](条文补录101.lean#L551) · [第 25 条 · 义务](行为规范001.lean#L1138) · [第 26 条 · 义务](行为规范001.lean#L1142) · [第 27 条 · 义务](行为规范001.lean#L1146) · [第 28 条 · 义务](行为规范001.lean#L1150) · [第 29 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L54) · [第 30 条 · 义务](行为规范001.lean#L1154) · [第 31 条 · 义务](行为规范001.lean#L1158) · [第 32 条 · 条件义务](条文补录401.lean#L1094) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 34 条 · 前件合读与禁止行为](条文补录15301.lean#L1001) · [第 35 条 · 及时办理](条文补录1201.lean#L806) · [第 36 条 · 罚款区间](数值规则.lean#L509) · [第 37 条 · 罚款区间](条文补录001.lean#L2349) · [第 38 条 · 罚款区间](条文补录001.lean#L2362) · [第 39 条 · 罚款区间](条文补录001.lean#L2375) · [第 40 条 · 罚款区间](条文补录001.lean#L2390) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 43 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 44 条 · 何时开始施行](条文补录14204.lean#L888) |
| [天津市城市更新条例](原文/天津市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 地域和事项](条文补录301.lean#L1321) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 5 条 · 义务](行为规范002.lean#L71) · [第 6 条 · 直接负责事项](条文补录801.lean#L656) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 9 条 · 鼓励和支持措施的记录](条文补录21101.lean#L278) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 12 条 · 加强工作](条文补录1701.lean#L662) · [第 13 条 · 义务](行为规范002.lean#L75) · [第 14 条 · 条件义务](条文补录401.lean#L1263) · [第 15 条 · 明确事项核对](条文补录3001.lean#L181) · [第 16 条 · 规划方案核对](条文补录1401.lean#L520) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 18 条 · 组织实施事项](条文补录1701.lean#L675) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 20 条 · 分项义务](条文补录301.lean#L1338) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L520) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 23 条 · 条件义务](条文补录401.lean#L1276) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L502) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1222) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L432) · [第 29 条 · 阶段义务](条文补录501.lean#L457) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 31 条 · 义务](行为规范002.lean#L79) · [第 32 条 · 义务](行为规范002.lean#L83) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 35 条 · 可选办理方式](条文补录3101.lean#L670) · [第 36 条 · 条件义务](条文补录401.lean#L1289) · [第 37 条 · 组织活动](条文补录1701.lean#L688) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 40 条 · 义务](行为规范002.lean#L87) · [第 41 条 · 同句分段核对权利与义务](条文补录13001.lean#L48) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 43 条 · 法律法规转致](条文补录1001.lean#L832) · [第 44 条 · 何时开始施行](条文补录002.lean#L86) |
| [天津市城镇排水和再生水利用管理条例](原文/天津市城镇排水和再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L1364) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 义务](行为规范002.lean#L101) · [第 5 条 · 职责分工事项](条文补录801.lean#L671) · [第 6 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 7 条 · 义务](行为规范002.lean#L105) · [第 8 条 · 清单义务适用](条文补录2001.lean#L167) · [第 9 条 · 明确事项核对](条文补录3001.lean#L194) · [第 10 条 · 分句条件义务](条文补录601.lean#L1054) · [第 11 条 · 义务](行为规范002.lean#L109) · [第 12 条 · 义务](行为规范002.lean#L113) · [第 13 条 · 规定要求核对](条文补录1401.lean#L559) · [第 14 条 · 分句条件禁止](条文补录601.lean#L1067) · [第 15 条 · 阶段义务](条文补录501.lean#L509) · [第 16 条 · 阶段义务](条文补录501.lean#L522) · [第 17 条 · 日数余量](条文补录002.lean#L222) · [第 18 条 · 义务](行为规范002.lean#L117) · [第 19 条 · 组织职责核对](条文补录2801.lean#L624) · [第 20 条 · 办理程度核对](条文补录2501.lean#L559) · [第 21 条 · 条件义务](条文补录401.lean#L1341) · [第 22 条 · 分项义务](条文补录301.lean#L1382) · [第 23 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L155) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 25 条 · 日数余量](条文补录002.lean#L236) · [第 26 条 · 义务](行为规范002.lean#L121) · [第 27 条 · 义务](行为规范002.lean#L125) · [第 28 条 · 义务](行为规范002.lean#L129) · [第 29 条 · 义务](行为规范002.lean#L133) · [第 30 条 · 义务与禁止](条文补录601.lean#L1080) · [第 31 条 · 阶段义务](条文补录501.lean#L535) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 34 条 · 义务](行为规范002.lean#L137) · [第 35 条 · 并列行为核对](条文补录2301.lean#L502) · [第 36 条 · 义务](行为规范002.lean#L141) · [第 37 条 · 制定编制主体](条文补录2201.lean#L558) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 40 条 · 义务](行为规范002.lean#L145) · [第 41 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 42 条 · 义务和禁令分句分别核对](条文补录10301.lean#L108) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 44 条 · 各级职责](条文补录701.lean#L638) · [第 45 条 · 按项核对办理规定](条文补录9301.lean#L284) · [第 46 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 47 条 · 义务](行为规范002.lean#L149) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 49 条 · 阶段义务](条文补录501.lean#L548) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 51 条 · 条件义务](条文补录401.lean#L1354) · [第 52 条 · 分句条件义务](条文补录601.lean#L1093) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 54 条 · 义务](行为规范002.lean#L153) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 57 条 · 罚款区间](条文补录002.lean#L250) · [第 58 条 · 罚款区间](条文补录002.lean#L263) · [第 59 条 · 罚款区间](条文补录002.lean#L277) · [第 60 条 · 罚款上限](条文补录101.lean#L644) · [第 61 条 · 罚款区间](条文补录002.lean#L290) · [第 62 条 · 罚款区间](条文补录002.lean#L303) · [第 63 条 · 倍数罚款](条文补录101.lean#L655) · [第 64 条 · 罚款区间](数值规则.lean#L564) · [第 65 条 · 罚款区间](条文补录002.lean#L317) · [第 66 条 · 罚款区间](条文补录002.lean#L330) · [第 67 条 · 罚款区间](条文补录002.lean#L343) · [第 68 条 · 罚款区间](条文补录002.lean#L356) · [第 69 条 · 罚款区间](条文补录002.lean#L369) · [第 70 条 · 法律行政法规转致](条文补录1001.lean#L923) · [第 71 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 72 条 · 何时开始施行](条文补录14204.lean#L964) |
| [天津市基本农田保护条例](原文/天津市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 地域和事项](条文补录301.lean#L1419) · [第 4 条 · 义务](行为规范002.lean#L207) · [第 5 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 6 条 · 义务](行为规范002.lean#L211) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 分句条件义务](条文补录601.lean#L1132) · [第 10 条 · 各级职责](条文补录701.lean#L651) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 12 条 · 会同分工核对](条文补录4401.lean#L60) · [第 13 条 · 普遍禁止](条文补录701.lean#L664) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L481) · [第 15 条 · 义务](行为规范002.lean#L215) · [第 16 条 · 如实提供](条文补录1201.lean#L858) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L1073) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1145) · [第 19 条 · 办理管理主体](条文补录2201.lean#L571) · [第 20 条 · 制定编制主体](条文补录2201.lean#L584) · [第 21 条 · 分句条件义务](条文补录601.lean#L1158) · [第 22 条 · 禁止行为](条文补录002.lean#L398) · [第 23 条 · 义务](行为规范002.lean#L219) · [第 24 条 · 义务](行为规范002.lean#L223) · [第 25 条 · 义务](行为规范002.lean#L227) · [第 26 条 · 标准规范核对](条文补录1401.lean#L598) · [第 27 条 · 立即办理](条文补录1201.lean#L871) · [第 28 条 · 条件义务](条文补录401.lean#L1380) · [第 29 条 · 任一情形](条文补录002.lean#L415) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 31 条 · 同版引项前件](条文补录10201.lean#L66) · [第 32 条 · 罚款上限](条文补录101.lean#L669) · [第 33 条 · 条件许可行为](条文补录901.lean#L727) · [第 34 条 · 可选参照与事项核对](条文补录8501.lean#L179) · [第 35 条 · 何时开始施行](条文补录14204.lean#L978) |
| [天津市基本医疗保险条例](原文/天津市基本医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8) | 52 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L1435) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 4 条 · 义务](行为规范002.lean#L234) · [第 5 条 · 直接负责事项](条文补录801.lean#L686) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 7 条 · 义务](行为规范002.lean#L238) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 9 条 · 参加职责核对](条文补录2801.lean#L637) · [第 10 条 · 期限余量](数值规则.lean#L577) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 12 条 · 条件许可行为](条文补录901.lean#L740) · [第 13 条 · 加强工作](条文补录1701.lean#L727) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L216) · [第 15 条 · 会同职责核对](条文补录2801.lean#L650) · [第 16 条 · 数量下限](条文补录101.lean#L680) · [第 17 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 21 条 · 条件许可行为](条文补录901.lean#L753) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 23 条 · 条款指定单位与人员的关系](条文补录32901.lean#L35) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 25 条 · 可选行为记录](条文补录9901.lean#L335) · [第 26 条 · 数量下限](条文补录101.lean#L693) · [第 27 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 28 条 · 义务](行为规范002.lean#L242) · [第 29 条 · 义务](行为规范002.lean#L246) · [第 30 条 · 并列行为核对](条文补录2301.lean#L516) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 32 条 · 义务](行为规范002.lean#L250) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 39 条 · 义务](行为规范002.lean#L254) · [第 40 条 · 办理程度核对](条文补录2501.lean#L572) · [第 41 条 · 周期办理](条文补录1201.lean#L884) · [第 42 条 · 职责分工事项](条文补录801.lean#L701) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 45 条 · 义务](行为规范002.lean#L258) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 48 条 · 倍数罚款](条文补录101.lean#L704) · [第 49 条 · 任一情形](条文补录002.lean#L432) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 52 条 · 何时开始施行](条文补录14401.lean#L59) |
| [天津市大运河文化遗产保护传承利用条例](原文/天津市大运河文化遗产保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和事项](条文补录301.lean#L1452) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 义务](行为规范002.lean#L316) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 7 条 · 加强工作](条文补录1701.lean#L740) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1228) · [第 10 条 · 义务](行为规范002.lean#L320) · [第 11 条 · 义务](行为规范002.lean#L324) · [第 12 条 · 义务](行为规范002.lean#L328) · [第 13 条 · 分句条件义务](条文补录601.lean#L1236) · [第 14 条 · 会同办理](条文补录1201.lean#L975) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L1249) · [第 16 条 · 规定要求核对](条文补录1401.lean#L663) · [第 17 条 · 期限余量](数值规则.lean#L605) · [第 18 条 · 义务](行为规范002.lean#L332) · [第 19 条 · 义务](行为规范002.lean#L336) · [第 20 条 · 义务](行为规范002.lean#L340) · [第 21 条 · 义务](行为规范002.lean#L344) · [第 22 条 · 及时办理](条文补录1201.lean#L988) · [第 23 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 24 条 · 并列原则核对](条文补录1401.lean#L676) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 26 条 · 义务](行为规范002.lean#L348) · [第 27 条 · 义务](行为规范002.lean#L352) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 30 条 · 义务](行为规范002.lean#L356) · [第 31 条 · 义务](行为规范002.lean#L360) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 33 条 · 义务](行为规范002.lean#L364) · [第 34 条 · 义务](行为规范002.lean#L368) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 36 条 · 义务](行为规范002.lean#L372) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 41 条 · 义务](行为规范002.lean#L376) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 44 条 · 义务](行为规范002.lean#L380) · [第 45 条 · 及时办理](条文补录1201.lean#L1001) · [第 46 条 · 分句条件义务](条文补录601.lean#L1262) · [第 47 条 · 义务](行为规范002.lean#L384) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 50 条 · 责令事项核对](条文补录2601.lean#L96) · [第 51 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 52 条 · 何时开始施行](条文补录002.lean#L640) |
| [天津市失业保险条例](原文/天津市失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 3 条 · 直接负责事项](条文补录801.lean#L731) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 5 条 · 可选决策程序](条文补录3101.lean#L726) · [第 6 条 · 日数余量](条文补录002.lean#L653) · [第 7 条 · 义务](行为规范002.lean#L391) · [第 8 条 · 义务](行为规范002.lean#L395) · [第 9 条 · 数量上限](条文补录101.lean#L724) · [第 10 条 · 阶段义务](条文补录501.lean#L574) · [第 11 条 · 义务](行为规范002.lean#L399) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 14 条 · 按项核对列明范围](条文补录9301.lean#L318) · [第 15 条 · 期限余量](数值规则.lean#L620) · [第 16 条 · 日数余量](条文补录002.lean#L668) · [第 17 条 · 工作日数余量](条文补录002.lean#L682) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 19 条 · 数量上限](条文补录101.lean#L737) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 21 条 · 任一情形](条文补录002.lean#L695) · [第 22 条 · 罚款区间](条文补录002.lean#L714) · [第 23 条 · 分句条件义务](条文补录601.lean#L1275) · [第 24 条 · 倍数罚款](条文补录101.lean#L754) · [第 25 条 · 分句条件义务](条文补录601.lean#L1288) · [第 26 条 · 倍数罚款](条文补录101.lean#L769) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 30 条 · 何时开始施行](条文补录14204.lean#L1009) |
| [天津市学前教育条例](原文/天津市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录301.lean#L1512) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L410) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 5 条 · 义务](行为规范002.lean#L449) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1247) · [第 8 条 · 普遍禁止](条文补录701.lean#L768) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 10 条 · 规定要求核对](条文补录1401.lean#L702) · [第 11 条 · 分句条件义务](条文补录601.lean#L1340) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L507) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L740) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 17 条 · 规定要求核对](条文补录1401.lean#L715) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L598) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L611) · [第 24 条 · 义务](行为规范002.lean#L453) · [第 25 条 · 义务](行为规范002.lean#L457) · [第 26 条 · 并列四项任务](条文补录1101.lean#L1261) · [第 27 条 · 义务](行为规范002.lean#L461) · [第 28 条 · 义务](行为规范002.lean#L465) · [第 29 条 · 义务](行为规范002.lean#L469) · [第 30 条 · 普遍禁止](条文补录701.lean#L781) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 32 条 · 按项核对办理规定](条文补录9301.lean#L335) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L1266) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L326) · [第 35 条 · 公示公开要求](条文补录2401.lean#L258) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 37 条 · 义务](行为规范002.lean#L473) · [第 38 条 · 义务](行为规范002.lean#L477) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 40 条 · 罚款区间](数值规则.lean#L633) · [第 41 条 · 限期指令核对](条文补录2601.lean#L110) · [第 42 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L117) · [第 43 条 · 责令改正主体](条文补录2201.lean#L623) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 46 条 · 何时开始施行](条文补录14204.lean#L1023) |
| [天津市宗教事务条例](原文/天津市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录301.lean#L1627) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 5 条 · 禁止行为与对象同案核对](条文补录7601.lean#L700) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L807) · [第 7 条 · 日数余量](条文补录002.lean#L918) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L131) · [第 9 条 · 期限余量](数值规则.lean#L676) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 11 条 · 制定编制主体](条文补录2201.lean#L636) · [第 12 条 · 征求职责核对](条文补录2801.lean#L663) · [第 13 条 · 日数余量](条文补录002.lean#L932) · [第 14 条 · 数量上限](条文补录101.lean#L783) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 16 条 · 日数余量](条文补录002.lean#L947) · [第 17 条 · 事后授权分支核对](条文补录3701.lean#L572) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 19 条 · 分项义务](条文补录301.lean#L1643) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1457) · [第 21 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 22 条 · 义务](行为规范002.lean#L610) · [第 23 条 · 条件义务](条文补录401.lean#L1432) · [第 24 条 · 并列行为核对](条文补录2301.lean#L600) · [第 25 条 · 村居委员会职责](条文补录701.lean#L820) · [第 26 条 · 数量上限](条文补录101.lean#L795) · [第 27 条 · 条件禁止](条文补录401.lean#L1445) · [第 28 条 · 任一情形](条文补录002.lean#L960) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 30 条 · 日数余量](条文补录002.lean#L976) · [第 31 条 · 登记备案要求](条文补录2401.lean#L271) · [第 32 条 · 可选行为记录](条文补录9901.lean#L354) · [第 33 条 · 日数余量](条文补录002.lean#L990) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L650) · [第 35 条 · 普遍禁止](条文补录701.lean#L833) · [第 36 条 · 规定要求核对](条文补录1401.lean#L728) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 39 条 · 明确转引的办理依据及事项](条文补录21601.lean#L90) · [第 40 条 · 普遍禁止](条文补录701.lean#L846) · [第 41 条 · 同案履行及禁止核对](条文补录6001.lean#L295) · [第 42 条 · 主体许可行为](条文补录901.lean#L857) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 44 条 · 条件义务](条文补录401.lean#L1458) · [第 45 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 46 条 · 可选办理方式](条文补录3101.lean#L782) · [第 47 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 48 条 · 普遍禁止](条文补录701.lean#L859) · [第 49 条 · 分句条件义务](条文补录601.lean#L1483) · [第 50 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 51 条 · 可选行为记录](条文补录9901.lean#L373) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L446) · [第 53 条 · 条件义务](条文补录401.lean#L1471) · [第 54 条 · 条件义务](条文补录401.lean#L1484) · [第 55 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 56 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 58 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 59 条 · 罚款区间](条文补录002.lean#L1005) · [第 60 条 · 罚款区间](条文补录002.lean#L1018) · [第 61 条 · 罚款上限](条文补录101.lean#L807) · [第 62 条 · 责令事项核对](条文补录2601.lean#L124) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 64 条 · 何时开始施行](条文补录14204.lean#L1051) |
| [天津市实施《中华人民共和国工会法》办法](原文/天津市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c) | 46 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L65) · [第 2 条 · 两项禁止](条文补录601.lean#L1522) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L386) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L1304) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L663) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1323) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L866) · [第 10 条 · 义务](行为规范002.lean#L658) · [第 11 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 12 条 · 主体权利行使](条文补录901.lean#L1052) · [第 13 条 · 分句条件义务](条文补录601.lean#L1535) · [第 14 条 · 条件许可行为](条文补录901.lean#L1065) · [第 15 条 · 数量上限](条文补录101.lean#L936) · [第 16 条 · 义务](行为规范002.lean#L662) · [第 17 条 · 条件许可行为](条文补录901.lean#L1078) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 19 条 · 阶段禁止](条文补录501.lean#L665) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L676) · [第 21 条 · 提前量](条文补录101.lean#L948) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L600) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 24 条 · 参加职责核对](条文补录2801.lean#L702) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 26 条 · 逐年办理](条文补录1201.lean#L1196) · [第 27 条 · 明列依据与可选行为核对](条文补录7401.lean#L431) · [第 28 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L105) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L506) · [第 30 条 · 直接负责事项](条文补录801.lean#L746) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L265) · [第 32 条 · 并列行动分别核对](条文补录6001.lean#L355) · [第 33 条 · 并列义务](条文补录401.lean#L1614) · [第 34 条 · 数量上限](条文补录101.lean#L960) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 37 条 · 分工和事项分别核对](条文补录6801.lean#L280) · [第 38 条 · 条件许可行为](条文补录901.lean#L1091) · [第 39 条 · 义务](行为规范002.lean#L666) · [第 40 条 · 分句条件义务](条文补录601.lean#L1548) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 43 条 · 任一情形](条文补录002.lean#L1115) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L299) · [第 45 条 · 分句条件义务](条文补录601.lean#L1561) · [第 46 条 · 何时开始施行](条文补录002.lean#L1132) |
| [天津市实施《中华人民共和国水法》办法](原文/天津市实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 4 条 · 义务](行为规范002.lean#L730) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 义务](行为规范002.lean#L734) · [第 7 条 · 义务](行为规范002.lean#L738) · [第 8 条 · 制定编制主体](条文补录2201.lean#L740) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 10 条 · 分项义务](条文补录301.lean#L1786) · [第 11 条 · 规划方案核对](条文补录1401.lean#L754) · [第 12 条 · 编制文件](条文补录1601.lean#L909) · [第 13 条 · 义务](行为规范002.lean#L742) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 15 条 · 并列义务](条文补录401.lean#L1705) · [第 16 条 · 义务](行为规范002.lean#L746) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 18 条 · 条件义务](条文补录401.lean#L1718) · [第 19 条 · 义务](行为规范002.lean#L750) · [第 20 条 · 报告报送要求](条文补录2401.lean#L310) · [第 21 条 · 义务](行为规范002.lean#L754) · [第 22 条 · 经准许或通过后的事项时序](条文补录11201.lean#L102) · [第 23 条 · 并列行为核对](条文补录2301.lean#L712) · [第 24 条 · 通知告知要求](条文补录2401.lean#L323) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 27 条 · 制定编制主体](条文补录2201.lean#L753) · [第 28 条 · 并列行为核对](条文补录2301.lean#L726) · [第 29 条 · 禁止行为](条文补录002.lean#L1215) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 31 条 · 规定要求核对](条文补录1401.lean#L767) · [第 32 条 · 全部条件](条文补录002.lean#L1234) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 34 条 · 条件义务](条文补录401.lean#L1731) · [第 35 条 · 罚款区间](条文补录002.lean#L1252) · [第 36 条 · 罚款区间](数值规则.lean#L778) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 38 条 · 罚款区间](条文补录002.lean#L1265) · [第 39 条 · 罚款区间](条文补录002.lean#L1279) · [第 40 条 · 罚款区间](条文补录002.lean#L1293) · [第 41 条 · 罚款区间](条文补录002.lean#L1307) · [第 42 条 · 罚款区间](条文补录002.lean#L1321) · [第 43 条 · 罚款区间](条文补录002.lean#L1335) · [第 44 条 · 罚款区间](条文补录002.lean#L1348) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 46 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 47 条 · 释义的正向归入](条文补录21201.lean#L78) · [第 48 条 · 公告发布主体](条文补录2201.lean#L766) · [第 49 条 · 何时开始施行](条文补录14204.lean#L1231) |
| [天津市客运公共交通管理条例](原文/天津市客运公共交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L793) · [第 4 条 · 义务](行为规范002.lean#L795) · [第 5 条 · 直接负责事项](条文补录801.lean#L851) · [第 6 条 · 义务](行为规范002.lean#L799) · [第 7 条 · 义务](行为规范002.lean#L803) · [第 8 条 · 义务](行为规范002.lean#L807) · [第 9 条 · 义务](行为规范002.lean#L811) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L656) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L684) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L974) · [第 16 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 17 条 · 义务](行为规范002.lean#L815) · [第 18 条 · 义务](行为规范002.lean#L819) · [第 19 条 · 条件义务](条文补录401.lean#L1796) · [第 20 条 · 阶段义务](条文补录501.lean#L756) · [第 21 条 · 全部条件](条文补录002.lean#L1473) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 23 条 · 阶段义务](条文补录501.lean#L769) · [第 24 条 · 数量上限](条文补录101.lean#L1039) · [第 25 条 · 期限余量](数值规则.lean#L830) · [第 26 条 · 分项义务](条文补录301.lean#L1852) · [第 27 条 · 分项义务](条文补录301.lean#L1874) · [第 28 条 · 分项义务](条文补录301.lean#L1896) · [第 29 条 · 并列行为核对](条文补录2301.lean#L754) · [第 30 条 · 义务](行为规范002.lean#L823) · [第 31 条 · 及时办理](条文补录1201.lean#L1274) · [第 32 条 · 制度建设动作核对](条文补录7201.lean#L401) · [第 33 条 · 分项义务](条文补录301.lean#L1918) · [第 34 条 · 禁止行为](条文补录002.lean#L1490) · [第 35 条 · 义务](行为规范002.lean#L827) · [第 36 条 · 义务](行为规范002.lean#L831) · [第 37 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 38 条 · 工作日数余量](条文补录002.lean#L1508) · [第 39 条 · 罚款区间](条文补录002.lean#L1522) · [第 40 条 · 罚款区间](条文补录002.lean#L1535) · [第 41 条 · 罚款区间](条文补录002.lean#L1549) · [第 42 条 · 罚款区间](条文补录002.lean#L1562) · [第 43 条 · 罚款区间](条文补录002.lean#L1575) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 46 条 · 何时开始施行](条文补录14204.lean#L1290) |
| [天津市客运出租汽车管理条例](原文/天津市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 地域和事项](条文补录301.lean#L1941) · [第 3 条 · 并列原则核对](条文补录1401.lean#L806) · [第 4 条 · 直接负责事项](条文补录801.lean#L866) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 6 条 · 直接负责事项](条文补录801.lean#L881) · [第 7 条 · 条件义务](条文补录401.lean#L1809) · [第 8 条 · 分项义务](条文补录301.lean#L1957) · [第 9 条 · 义务](行为规范002.lean#L838) · [第 10 条 · 条件义务](条文补录401.lean#L1822) · [第 11 条 · 条件义务](条文补录402.lean#L15) · [第 12 条 · 及时办理](条文补录1201.lean#L1287) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 14 条 · 分项义务](条文补录302.lean#L14) · [第 15 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L41) · [第 16 条 · 分项义务](条文补录302.lean#L38) · [第 17 条 · 分项义务](条文补录302.lean#L61) · [第 18 条 · 规定要求核对](条文补录1401.lean#L819) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 20 条 · 分项义务](条文补录302.lean#L85) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L445) · [第 22 条 · 列举情形之一](条文补录302.lean#L112) · [第 23 条 · 义务](行为规范002.lean#L842) · [第 24 条 · 条件许可行为](条文补录901.lean#L1247) · [第 25 条 · 日数余量](条文补录002.lean#L1588) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 27 条 · 条件许可行为](条文补录901.lean#L1260) · [第 28 条 · 限期指令核对](条文补录2601.lean#L152) · [第 29 条 · 责令事项及前提核对](条文补录13701.lean#L371) · [第 30 条 · 罚款区间](条文补录002.lean#L1603) · [第 31 条 · 罚款区间](条文补录002.lean#L1617) · [第 32 条 · 罚款区间](数值规则.lean#L844) · [第 33 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 34 条 · 当时授权分支核对](条文补录3701.lean#L698) · [第 35 条 · 明示选择分句的行使与保留](条文补录30201.lean#L78) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 37 条 · 列明范围的单向归入](条文补录19401.lean#L100) · [第 38 条 · 何时开始施行](条文补录14204.lean#L1304) |
| [天津市家庭教育促进条例](原文/天津市家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 地域和事项](条文补录302.lean#L133) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 4 条 · 清单义务适用](条文补录2001.lean#L195) · [第 5 条 · 并列原则核对](条文补录1401.lean#L832) · [第 6 条 · 层级职责核对](条文补录4701.lean#L343) · [第 7 条 · 清单义务适用](条文补录2001.lean#L209) · [第 8 条 · 阶段义务](条文补录501.lean#L782) · [第 9 条 · 义务](行为规范002.lean#L849) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L1342) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 15 条 · 直接禁止行为](条文补录14827.lean#L26) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L221) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L266) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L712) · [第 20 条 · 义务](行为规范002.lean#L853) · [第 21 条 · 义务](行为规范002.lean#L857) · [第 22 条 · 义务](行为规范002.lean#L861) · [第 23 条 · 义务](行为规范002.lean#L865) · [第 24 条 · 义务](行为规范002.lean#L869) · [第 25 条 · 义务](行为规范002.lean#L873) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 29 条 · 制定编制主体](条文补录2201.lean#L883) · [第 30 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 32 条 · 及时办理](条文补录1201.lean#L1313) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L572) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 38 条 · 机构身份与可选事项记录](条文补录13401.lean#L46) · [第 39 条 · 阶段义务](条文补录501.lean#L795) · [第 40 条 · 周期办理](条文补录1201.lean#L1326) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 42 条 · 并列四项任务](条文补录1101.lean#L1508) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 44 条 · 法律法规转致](条文补录1001.lean#L1248) · [第 45 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 46 条 · 前件合读与选择办理](条文补录15301.lean#L1577) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 48 条 · 限期指令核对](条文补录2601.lean#L166) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 50 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 51 条 · 何时开始施行](条文补录002.lean#L1631) |
| [天津市就业促进条例](原文/天津市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 并列工作原则逐项记录](条文补录11101.lean#L63) · [第 3 条 · 义务](行为规范002.lean#L880) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1399) · [第 5 条 · 职责分工事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L884) · [第 7 条 · 义务](行为规范002.lean#L888) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L687) · [第 10 条 · 条件许可行为](条文补录901.lean#L1273) · [第 11 条 · 数量上限](条文补录101.lean#L1051) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L1398) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 15 条 · 义务](行为规范002.lean#L892) · [第 16 条 · 义务](行为规范002.lean#L896) · [第 17 条 · 义务](行为规范002.lean#L900) · [第 18 条 · 义务](行为规范002.lean#L904) · [第 19 条 · 期限余量](数值规则.lean#L857) · [第 20 条 · 未满周岁](条文补录101.lean#L1064) · [第 21 条 · 分句条件义务](条文补录601.lean#L1639) · [第 22 条 · 日数余量](条文补录002.lean#L1644) · [第 23 条 · 义务](行为规范002.lean#L908) · [第 24 条 · 禁止行为](条文补录002.lean#L1658) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L369) · [第 26 条 · 义务](行为规范002.lean#L912) · [第 27 条 · 义务](行为规范002.lean#L916) · [第 28 条 · 主体许可行为](条文补录901.lean#L1286) · [第 29 条 · 义务](行为规范002.lean#L920) · [第 30 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L147) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 32 条 · 限期指令核对](条文补录2601.lean#L180) · [第 33 条 · 指定单位办理及其前提](条文补录23601.lean#L32) · [第 34 条 · 限期指令核对](条文补录2601.lean#L194) · [第 35 条 · 限期指令核对](条文补录2601.lean#L208) · [第 36 条 · 罚款区间](条文补录002.lean#L1680) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 38 条 · 何时开始施行](条文补录14204.lean#L1346) |
| [天津市工会劳动法律监督条例](原文/天津市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 地域和事项](条文补录302.lean#L150) · [第 3 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 4 条 · 原则适用核对](条文补录3801.lean#L432) · [第 5 条 · 义务](行为规范002.lean#L927) · [第 6 条 · 义务](行为规范002.lean#L931) · [第 7 条 · 义务](行为规范002.lean#L935) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 10 条 · 逐项分工核对](条文补录4301.lean#L156) · [第 11 条 · 可选事项正反记录核对](条文补录9701.lean#L1132) · [第 12 条 · 条件义务](条文补录402.lean#L54) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 14 条 · 工作日数余量](条文补录002.lean#L1696) · [第 15 条 · 日数余量](条文补录002.lean#L1710) · [第 16 条 · 条件义务](条文补录402.lean#L67) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 18 条 · 完整前件与应办分支](条文补录13201.lean#L147) · [第 19 条 · 期限余量](数值规则.lean#L872) · [第 20 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L113) · [第 21 条 · 日数余量](条文补录002.lean#L1723) · [第 22 条 · 义务](行为规范002.lean#L939) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 25 条 · 为字限定与同案行为核对](条文补录8101.lean#L281) · [第 26 条 · 义务](行为规范002.lean#L943) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L741) · [第 28 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L162) · [第 29 条 · 完整前件与指定办理分支](条文补录13201.lean#L164) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 31 条 · 分句条件义务](条文补录601.lean#L1652) · [第 32 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 33 条 · 何时开始施行](条文补录002.lean#L1737) |
| [天津市市容和环境卫生管理条例](原文/天津市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 地域和事项](条文补录302.lean#L183) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范002.lean#L950) · [第 5 条 · 职责分工事项](条文补录801.lean#L926) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 7 条 · 明确事项核对](条文补录3001.lean#L233) · [第 8 条 · 义务](行为规范002.lean#L954) · [第 9 条 · 义务](行为规范002.lean#L958) · [第 10 条 · 义务](行为规范002.lean#L962) · [第 11 条 · 奖励适用对象核对](条文补录4801.lean#L177) · [第 12 条 · 义务](行为规范002.lean#L966) · [第 13 条 · 罚款区间](条文补录002.lean#L1750) · [第 14 条 · 组织实施主体](条文补录2201.lean#L896) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L204) · [第 16 条 · 日数余量](条文补录002.lean#L1766) · [第 17 条 · 罚款区间](条文补录002.lean#L1781) · [第 18 条 · 罚款区间](条文补录002.lean#L1796) · [第 19 条 · 会同办理](条文补录1201.lean#L1352) · [第 20 条 · 立即办理](条文补录1201.lean#L1365) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L754) · [第 23 条 · 罚款区间](条文补录002.lean#L1810) · [第 24 条 · 征求职责核对](条文补录2801.lean#L767) · [第 25 条 · 罚款区间](条文补录002.lean#L1824) · [第 26 条 · 标准规范核对](条文补录1401.lean#L845) · [第 27 条 · 期限余量](数值规则.lean#L885) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 29 条 · 制定编制主体](条文补录2201.lean#L909) · [第 30 条 · 罚款区间](条文补录002.lean#L1839) · [第 31 条 · 罚款区间](条文补录002.lean#L1854) · [第 32 条 · 罚款区间](条文补录002.lean#L1870) · [第 33 条 · 加强工作](条文补录1701.lean#L857) · [第 34 条 · 罚款区间](条文补录002.lean#L1895) · [第 35 条 · 罚款区间](条文补录002.lean#L1913) · [第 36 条 · 罚款区间](条文补录002.lean#L1930) · [第 37 条 · 罚款上限](条文补录101.lean#L1083) · [第 38 条 · 罚款区间](条文补录002.lean#L1949) · [第 39 条 · 罚款区间](条文补录002.lean#L1965) · [第 40 条 · 罚款区间](条文补录002.lean#L1979) · [第 41 条 · 罚款区间](条文补录002.lean#L1993) · [第 42 条 · 规定要求核对](条文补录1401.lean#L858) · [第 43 条 · 制定编制主体](条文补录2201.lean#L922) · [第 44 条 · 罚款区间](条文补录002.lean#L2009) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L1378) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L1041) · [第 47 条 · 义务](行为规范002.lean#L970) · [第 48 条 · 征求职责核对](条文补录2801.lean#L780) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1547) · [第 50 条 · 及时办理](条文补录1201.lean#L1391) · [第 51 条 · 及时办理](条文补录1201.lean#L1404) · [第 52 条 · 罚款区间](条文补录002.lean#L2030) · [第 53 条 · 义务](行为规范002.lean#L974) · [第 54 条 · 义务](行为规范002.lean#L978) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 56 条 · 义务](行为规范002.lean#L982) · [第 57 条 · 乡镇和街道职责](条文补录701.lean#L1054) · [第 58 条 · 乡镇和街道职责](条文补录701.lean#L1067) · [第 59 条 · 义务](行为规范002.lean#L986) · [第 60 条 · 分句条件义务](条文补录601.lean#L1678) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 62 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 63 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 64 条 · 办理管理主体](条文补录2201.lean#L935) · [第 65 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 66 条 · 制度建立和完善分项核对](条文补录7201.lean#L416) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 68 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 69 条 · 鼓励与支持事项](条文补录1501.lean#L1426) · [第 70 条 · 义务](行为规范002.lean#L990) · [第 71 条 · 义务](行为规范002.lean#L994) · [第 72 条 · 义务](行为规范002.lean#L998) · [第 73 条 · 列举情形择一核对](条文补录4201.lean#L291) · [第 74 条 · 义务](行为规范002.lean#L1002) · [第 75 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 76 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 77 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 78 条 · 何时开始施行](条文补录14204.lean#L1374) |
| [天津市建筑市场管理条例](原文/天津市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L608) · [第 3 条 · 直接负责事项](条文补录801.lean#L956) · [第 4 条 · 并列原则核对](条文补录1401.lean#L884) · [第 5 条 · 制度建立和完善分项核对](条文补录7201.lean#L476) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 8 条 · 并列行为核对](条文补录2301.lean#L782) · [第 9 条 · 义务接收对象核对](条文补录2901.lean#L250) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L251) · [第 11 条 · 义务与禁止](条文补录601.lean#L1730) · [第 12 条 · 义务](行为规范002.lean#L1009) · [第 13 条 · 分句条件义务](条文补录601.lean#L1743) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L137) · [第 15 条 · 禁止行为](条文补录002.lean#L2043) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1756) · [第 17 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 18 条 · 期限余量](数值规则.lean#L899) · [第 19 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 20 条 · 可选行为记录](条文补录9901.lean#L525) · [第 21 条 · 为字限定与同案行为核对](条文补录8101.lean#L311) · [第 22 条 · 分项义务](条文补录302.lean#L215) · [第 23 条 · 分项义务](条文补录302.lean#L237) · [第 24 条 · 义务](行为规范002.lean#L1013) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L299) · [第 26 条 · 分句条件义务](条文补录601.lean#L1769) · [第 27 条 · 可选申请及提议](条文补录3101.lean#L950) · [第 28 条 · 义务](行为规范002.lean#L1017) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 31 条 · 及时办理](条文补录1201.lean#L1443) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L740) · [第 34 条 · 日数余量](条文补录002.lean#L2062) · [第 35 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 38 条 · 并列义务](条文补录402.lean#L80) · [第 39 条 · 直接负责事项](条文补录801.lean#L971) · [第 40 条 · 义务](行为规范002.lean#L1021) · [第 41 条 · 罚款区间](条文补录002.lean#L2077) · [第 42 条 · 责令事项核对](条文补录2601.lean#L222) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L389) · [第 44 条 · 罚款区间](条文补录002.lean#L2091) · [第 45 条 · 限期指令核对](条文补录2601.lean#L236) · [第 46 条 · 责令事项核对](条文补录2601.lean#L250) · [第 47 条 · 罚款区间](条文补录002.lean#L2104) · [第 48 条 · 罚款区间](条文补录002.lean#L2117) · [第 49 条 · 罚款区间](条文补录002.lean#L2130) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 51 条 · 罚款区间](条文补录002.lean#L2143) · [第 52 条 · 条件许可行为](条文补录901.lean#L1299) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 54 条 · 条件许可行为](条文补录901.lean#L1312) · [第 55 条 · 何时开始施行](条文补录14204.lean#L1405) |
| [天津市建设工程质量管理条例](原文/天津市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L460) · [第 3 条 · 可选委托、授权及邀请](条文补录3101.lean#L978) · [第 4 条 · 办理程度核对](条文补录2501.lean#L780) · [第 5 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L201) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 7 条 · 义务](行为规范002.lean#L1114) · [第 8 条 · 义务](行为规范002.lean#L1118) · [第 9 条 · 规定要求核对](条文补录1401.lean#L949) · [第 10 条 · 义务](行为规范002.lean#L1122) · [第 11 条 · 义务](行为规范002.lean#L1126) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1117) · [第 13 条 · 义务](行为规范002.lean#L1130) · [第 14 条 · 分句条件义务](条文补录602.lean#L27) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L40) · [第 16 条 · 义务](行为规范002.lean#L1134) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 18 条 · 义务](行为规范002.lean#L1138) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 20 条 · 阶段义务](条文补录501.lean#L834) · [第 21 条 · 期限余量](数值规则.lean#L944) · [第 22 条 · 日数余量](条文补录002.lean#L2360) · [第 23 条 · 事后履责分支核对](条文补录3701.lean#L810) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 26 条 · 通知告知要求](条文补录2401.lean#L349) · [第 27 条 · 立即办理](条文补录1201.lean#L1469) · [第 28 条 · 条件义务](条文补录402.lean#L93) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L824) · [第 30 条 · 条件权利行使](条文补录901.lean#L1338) · [第 31 条 · 分项义务](条文补录302.lean#L298) · [第 32 条 · 逐项可选行为核对](条文补录7901.lean#L107) · [第 33 条 · 可选组织及规划](条文补录3101.lean#L992) · [第 34 条 · 工作日数余量](条文补录002.lean#L2373) · [第 35 条 · 罚款区间](条文补录002.lean#L2386) · [第 36 条 · 任一情形](条文补录002.lean#L2404) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 38 条 · 罚款区间](条文补录002.lean#L2420) · [第 39 条 · 罚款区间](条文补录002.lean#L2433) · [第 40 条 · 罚款区间](条文补录002.lean#L2450) · [第 41 条 · 罚款区间](条文补录002.lean#L2464) · [第 42 条 · 罚款区间](条文补录002.lean#L2477) · [第 43 条 · 罚款区间](条文补录002.lean#L2490) · [第 44 条 · 罚款区间](条文补录003.lean#L14) · [第 45 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L29) · [第 46 条 · 条件许可行为](条文补录901.lean#L1351) · [第 47 条 · 追责前提及认定核对](条文补录13701.lean#L425) · [第 48 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L281) · [第 49 条 · 条件许可行为](条文补录901.lean#L1364) · [第 50 条 · 何时开始施行](条文补录14204.lean#L1447) |
| [天津市政府投资管理条例](原文/天津市政府投资管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1352) · [第 4 条 · 完整引文语境下的选择办理](条文补录17801.lean#L335) · [第 5 条 · 原则适用核对](条文补录3801.lean#L516) · [第 6 条 · 义务](行为规范003.lean#L119) · [第 7 条 · 职责分工事项](条文补录801.lean#L1121) · [第 8 条 · 义务](行为规范003.lean#L123) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 10 条 · 义务](行为规范003.lean#L127) · [第 11 条 · 直接负责事项](条文补录801.lean#L1136) · [第 12 条 · 义务](行为规范003.lean#L131) · [第 13 条 · 加强工作](条文补录1701.lean#L935) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 16 条 · 明确事项核对](条文补录3001.lean#L246) · [第 17 条 · 报告报送要求](条文补录2401.lean#L375) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [第 20 条 · 义务](行为规范003.lean#L135) · [第 21 条 · 报告报送要求](条文补录2401.lean#L388) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 24 条 · 义务](行为规范003.lean#L139) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 26 条 · 分项义务](条文补录302.lean#L435) · [第 27 条 · 全部条件](条文补录003.lean#L439) · [第 28 条 · 报告报送要求](条文补录2401.lean#L401) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L894) · [第 30 条 · 义务](行为规范003.lean#L143) · [第 31 条 · 并列原则核对](条文补录1401.lean#L975) · [第 32 条 · 分句条件义务](条文补录602.lean#L235) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 34 条 · 文书及材料核对](条文补录3001.lean#L259) · [第 35 条 · 并列行为核对](条文补录2301.lean#L852) · [第 36 条 · 条件义务](条文补录402.lean#L210) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 39 条 · 义务](行为规范003.lean#L147) · [第 40 条 · 义务](行为规范003.lean#L151) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 42 条 · 义务](行为规范003.lean#L155) · [第 43 条 · 分工和事项分别核对](条文补录6801.lean#L325) · [第 44 条 · 明示途径核对](条文补录2701.lean#L597) · [第 45 条 · 直接负责事项](条文补录801.lean#L1151) · [第 46 条 · 并列行为核对](条文补录2301.lean#L866) · [第 47 条 · 办理程度核对](条文补录2501.lean#L819) · [第 48 条 · 义务限定核对·依据或标准](条文补录10001.lean#L222) · [第 49 条 · 并列行为核对](条文补录2301.lean#L880) · [第 50 条 · 任一情形](条文补录003.lean#L455) · [第 51 条 · 任一情形](条文补录003.lean#L473) · [第 52 条 · 任一情形](条文补录003.lean#L489) · [第 53 条 · 两类引用要求核对](条文补录5201.lean#L822) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1417) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L291) · [第 56 条 · 何时开始施行](条文补录14205.lean#L87) |
| [天津市文物保护条例](原文/天津市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 直接负责事项](条文补录801.lean#L1166) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1169) · [第 5 条 · 义务](行为规范003.lean#L162) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L832) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1589) · [第 8 条 · 直接负责事项](条文补录801.lean#L1181) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 10 条 · 义务](行为规范003.lean#L166) · [第 11 条 · 阶段义务](条文补录501.lean#L925) · [第 12 条 · 条件义务](条文补录402.lean#L223) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1052) · [第 14 条 · 条件义务](条文补录402.lean#L236) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 16 条 · 登记备案要求](条文补录2401.lean#L414) · [第 17 条 · 义务](行为规范003.lean#L170) · [第 18 条 · 及时办理](条文补录1201.lean#L1599) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 20 条 · 条件义务](条文补录402.lean#L249) · [第 21 条 · 义务](行为规范003.lean#L174) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L837) · [第 23 条 · 办理程度核对](条文补录2501.lean#L832) · [第 24 条 · 主体许可行为](条文补录901.lean#L1429) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1084) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L644) · [第 28 条 · 条件义务](条文补录402.lean#L262) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 30 条 · 分句条件义务](条文补录602.lean#L261) · [第 31 条 · 罚款区间](条文补录003.lean#L524) · [第 32 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 33 条 · 任一情形](条文补录003.lean#L537) · [第 34 条 · 罚款区间](条文补录003.lean#L552) · [第 35 条 · 罚款区间](条文补录003.lean#L565) · [第 36 条 · 罚款区间](数值规则.lean#L1045) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 38 条 · 罚款区间](条文补录003.lean#L578) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 40 条 · 规定要求核对](条文补录1401.lean#L988) · [第 41 条 · 何时开始施行](条文补录14205.lean#L115) |
| [天津市无线电管理条例](原文/天津市无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 原则适用核对](条文补录3801.lean#L530) · [第 4 条 · 义务](行为规范003.lean#L181) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 6 条 · 义务](行为规范003.lean#L185) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1627) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L521) · [第 10 条 · 加强工作](条文补录1701.lean#L1000) · [第 11 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L1148) · [第 12 条 · 义务](行为规范003.lean#L189) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L1646) · [第 15 条 · 义务事项明示除外核对](条文补录8601.lean#L83) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L386) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 20 条 · 义务](行为规范003.lean#L193) · [第 21 条 · 义务](行为规范003.lean#L197) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 23 条 · 并列义务](条文补录402.lean#L275) · [第 24 条 · 阶段义务](条文补录501.lean#L938) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L908) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L296) · [第 28 条 · 普遍禁止](条文补录701.lean#L1184) · [第 29 条 · 普遍禁止](条文补录701.lean#L1197) · [第 30 条 · 义务](行为规范003.lean#L201) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L274) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1469) · [第 33 条 · 罚款区间](条文补录003.lean#L591) · [第 34 条 · 罚款区间](数值规则.lean#L1058) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1482) · [第 36 条 · 何时开始施行](条文补录003.lean#L604) |
| [天津市未成年人保护条例](原文/天津市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c) | 79 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L403) · [第 3 条 · 各级职责](条文补录701.lean#L1210) · [第 4 条 · 义务](行为规范003.lean#L208) · [第 5 条 · 办理管理主体](条文补录2201.lean#L1026) · [第 6 条 · 协助职责核对](条文补录2801.lean#L871) · [第 7 条 · 分项义务](条文补录302.lean#L479) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L606) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L852) · [第 10 条 · 政策表述与事项](条文补录1902.lean#L307) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L1164) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 13 条 · 分项禁止](条文补录302.lean#L500) · [第 14 条 · 为字限定与同案行为核对](条文补录8101.lean#L401) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 16 条 · 并列义务](条文补录402.lean#L288) · [第 17 条 · 未满周岁](条文补录101.lean#L1165) · [第 18 条 · 办理场合下的义务记录](条文补录12301.lean#L81) · [第 19 条 · 义务](行为规范003.lean#L212) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L1195) · [第 21 条 · 分句条件义务](条文补录602.lean#L287) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 24 条 · 义务](行为规范003.lean#L216) · [第 25 条 · 义务](行为规范003.lean#L220) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L1208) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L490) · [第 28 条 · 义务](行为规范003.lean#L224) · [第 29 条 · 及时办理](条文补录1201.lean#L1638) · [第 30 条 · 条件义务](条文补录402.lean#L301) · [第 31 条 · 义务](行为规范003.lean#L228) · [第 32 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L317) · [第 33 条 · 义务](行为规范003.lean#L232) · [第 34 条 · 阶段义务](条文补录501.lean#L951) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L243) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L321) · [第 37 条 · 村居委员会职责](条文补录701.lean#L1223) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L335) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L1651) · [第 40 条 · 阶段义务](条文补录501.lean#L964) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 42 条 · 阶段义务](条文补录501.lean#L977) · [第 43 条 · 条件义务](条文补录402.lean#L314) · [第 44 条 · 普遍禁止](条文补录701.lean#L1236) · [第 45 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 46 条 · 两项禁止](条文补录602.lean#L300) · [第 47 条 · 条件义务](条文补录402.lean#L327) · [第 48 条 · 对字限定与同案行为核对](条文补录8101.lean#L416) · [第 49 条 · 未满周岁](条文补录101.lean#L1177) · [第 50 条 · 加强工作力度核对](条文补录2801.lean#L884) · [第 51 条 · 职责分工事项](条文补录801.lean#L1226) · [第 52 条 · 协助职责核对](条文补录2801.lean#L897) · [第 53 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 54 条 · 并列三项任务](条文补录1102.lean#L26) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 56 条 · 阶段义务](条文补录501.lean#L990) · [第 57 条 · 周期办理](条文补录1201.lean#L1664) · [第 58 条 · 标准规范核对](条文补录1401.lean#L1014) · [第 59 条 · 未满周岁](条文补录101.lean#L1190) · [第 60 条 · 未满周岁](条文补录101.lean#L1203) · [第 61 条 · 主体权利行使](条文补录901.lean#L1442) · [第 62 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 63 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 64 条 · 义务](行为规范003.lean#L236) · [第 65 条 · 义务](行为规范003.lean#L240) · [第 66 条 · 义务](行为规范003.lean#L244) · [第 67 条 · 义务](行为规范003.lean#L248) · [第 68 条 · 义务](行为规范003.lean#L252) · [第 69 条 · 义务](行为规范003.lean#L256) · [第 70 条 · 义务](行为规范003.lean#L260) · [第 71 条 · 义务](行为规范003.lean#L264) · [第 72 条 · 义务](行为规范003.lean#L268) · [第 73 条 · 阶段义务](条文补录501.lean#L1003) · [第 74 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L93) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 76 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 77 条 · 分句条件义务](条文补录602.lean#L313) · [第 78 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 79 条 · 何时开始施行](条文补录003.lean#L617) |
| [天津市机动车和非道路移动机械排放污染防治条例](原文/天津市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 地域和事项](条文补录302.lean#L526) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L1665) · [第 4 条 · 义务](行为规范003.lean#L275) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 7 条 · 义务](行为规范003.lean#L279) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L623) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L349) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1684) · [第 11 条 · 可选办理方式](条文补录3101.lean#L1062) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L363) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L1703) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L377) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 17 条 · 条件义务](条文补录402.lean#L340) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 19 条 · 直接负责事项](条文补录801.lean#L1241) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L922) · [第 21 条 · 前件合读与禁止行为](条文补录15302.lean#L191) · [第 22 条 · 主体许可行为](条文补录901.lean#L1455) · [第 23 条 · 义务](行为规范003.lean#L283) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L139) · [第 25 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L334) · [第 26 条 · 条件义务](条文补录402.lean#L353) · [第 27 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1196) · [第 28 条 · 前件合读与禁止行为](条文补录15302.lean#L209) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L351) · [第 30 条 · 义务](行为规范003.lean#L287) · [第 31 条 · 分项义务](条文补录302.lean#L542) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L391) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L536) · [第 34 条 · 条件义务](条文补录402.lean#L366) · [第 35 条 · 义务](行为规范003.lean#L291) · [第 36 条 · 义务](行为规范003.lean#L295) · [第 37 条 · 可选行为记录](条文补录9901.lean#L563) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L551) · [第 39 条 · 义务](行为规范003.lean#L299) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 41 条 · 责令事项核对](条文补录2601.lean#L306) · [第 42 条 · 责令事项核对](条文补录2601.lean#L320) · [第 43 条 · 倍数罚款](条文补录101.lean#L1218) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 45 条 · 任一情形](条文补录003.lean#L630) · [第 46 条 · 任一情形](条文补录003.lean#L645) · [第 47 条 · 罚款区间](条文补录003.lean#L664) · [第 48 条 · 责令事项核对](条文补录2601.lean#L334) · [第 49 条 · 任一情形](条文补录003.lean#L677) · [第 50 条 · 罚款区间](数值规则.lean#L1071) · [第 51 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 53 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 54 条 · 何时开始施行](条文补录003.lean#L692) |
| [天津市殡葬管理条例](原文/天津市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [第 3 条 · 义务](行为规范003.lean#L376) · [第 4 条 · 直接负责事项](条文补录801.lean#L1271) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [第 6 条 · 条件与规范方向核对](条文补录7001.lean#L326) · [第 7 条 · 义务](行为规范003.lean#L380) · [第 8 条 · 条件义务](条文补录402.lean#L470) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 10 条 · 条件义务](条文补录402.lean#L483) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 13 条 · 并列行为核对](条文补录2301.lean#L978) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 18 条 · 所据情况和办理记录](条文补录10901.lean#L454) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L897) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 21 条 · 办理管理主体](条文补录2201.lean#L1052) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 23 条 · 办理管理主体](条文补录2201.lean#L1065) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 26 条 · 并列禁止记录核对](条文补录10101.lean#L212) · [第 27 条 · 义务](行为规范003.lean#L384) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L371) · [第 29 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L132) · [第 30 条 · 条件许可行为](条文补录901.lean#L1481) · [第 31 条 · 罚款区间](条文补录003.lean#L887) · [第 32 条 · 罚款区间](条文补录003.lean#L901) · [第 33 条 · 罚款区间](条文补录003.lean#L914) · [第 34 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L353) · [第 35 条 · 倍数罚款](条文补录101.lean#L1278) · [第 36 条 · 倍数罚款](条文补录101.lean#L1292) · [第 37 条 · 罚款区间](数值规则.lean#L1124) · [第 38 条 · 倍数罚款](条文补录101.lean#L1306) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 41 条 · 明列经办方与办理记录](条文补录12401.lean#L147) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 43 条 · 条件许可行为](条文补录901.lean#L1494) · [第 44 条 · 何时开始施行](条文补录14205.lean#L216) |
| [天津市民营经济促进条例](原文/天津市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 地域和事项](条文补录302.lean#L692) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 5 条 · 义务](行为规范003.lean#L414) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L385) · [第 7 条 · 义务](行为规范003.lean#L418) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L788) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [第 10 条 · 加强工作](条文补录1701.lean#L1039) · [第 11 条 · 层级履行核对](条文补录4701.lean#L388) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L1779) · [第 13 条 · 义务](行为规范003.lean#L422) · [第 14 条 · 条件禁止](条文补录402.lean#L496) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1798) · [第 16 条 · 义务](行为规范003.lean#L426) · [第 17 条 · 义务和选项分句分别核对](条文补录10301.lean#L252) · [第 18 条 · 义务](行为规范003.lean#L430) · [第 19 条 · 义务](行为规范003.lean#L434) · [第 20 条 · 义务](行为规范003.lean#L438) · [第 21 条 · 周期办理](条文补录1201.lean#L1742) · [第 22 条 · 并列三项任务](条文补录1102.lean#L78) · [第 23 条 · 政策表述与事项](条文补录1902.lean#L475) · [第 24 条 · 并列三项任务](条文补录1102.lean#L91) · [第 25 条 · 义务](行为规范003.lean#L442) · [第 26 条 · 组织开展活动](条文补录1701.lean#L1052) · [第 27 条 · 并列三项任务](条文补录1102.lean#L104) · [第 28 条 · 转引依据与办理记录](条文补录14813.lean#L26) · [第 29 条 · 义务](行为规范003.lean#L446) · [第 30 条 · 支持事项](条文补录1501.lean#L1790) · [第 31 条 · 明示途径核对](条文补录2701.lean#L610) · [第 32 条 · 义务](行为规范003.lean#L450) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L489) · [第 34 条 · 办理程度核对](条文补录2501.lean#L858) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1804) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L503) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1095) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L517) · [第 39 条 · 办理程度核对](条文补录2501.lean#L871) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L531) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1818) · [第 42 条 · 并列两项任务](条文补录1102.lean#L117) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1832) · [第 44 条 · 义务](行为规范003.lean#L454) · [第 45 条 · 制度建立和完善分项核对](条文补录7201.lean#L596) · [第 46 条 · 会同办理](条文补录1201.lean#L1755) · [第 47 条 · 政策表述与事项](条文补录1902.lean#L545) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1114) · [第 49 条 · 社会公开](条文补录1201.lean#L1768) · [第 50 条 · 义务](行为规范003.lean#L458) · [第 51 条 · 鼓励事项](条文补录1501.lean#L1846) · [第 52 条 · 支持事项](条文补录1501.lean#L1860) · [第 53 条 · 先义务后禁止分句核对](条文补录4901.lean#L148) · [第 54 条 · 制度建立和完善分项核对](条文补录7201.lean#L611) · [第 55 条 · 分项禁止](条文补录302.lean#L708) · [第 56 条 · 分项禁止](条文补录302.lean#L730) · [第 57 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 58 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 59 条 · 禁止事项明示除外核对](条文补录8601.lean#L101) · [第 60 条 · 适用语境与履行义务](条文补录13801.lean#L657) · [第 61 条 · 分句条件义务](条文补录602.lean#L404) · [第 62 条 · 条件义务](条文补录402.lean#L509) · [第 63 条 · 条件义务](条文补录402.lean#L522) · [第 64 条 · 另有规定例外核对](条文补录8001.lean#L311) · [第 65 条 · 义务和选项分句分别核对](条文补录10301.lean#L268) · [第 66 条 · 义务](行为规范003.lean#L462) · [第 67 条 · 并列行为核对](条文补录2301.lean#L992) · [第 68 条 · 义务](行为规范003.lean#L466) · [第 69 条 · 层级履行核对](条文补录4701.lean#L403) · [第 70 条 · 分句条件义务](条文补录602.lean#L417) · [第 71 条 · 条件义务](条文补录402.lean#L535) · [第 72 条 · 另有规定例外核对](条文补录8001.lean#L326) · [第 73 条 · 并列五项任务](条文补录1102.lean#L130) · [第 74 条 · 条件义务](条文补录402.lean#L548) · [第 75 条 · 条件许可行为](条文补录901.lean#L1546) · [第 76 条 · 工作措施与目标分列核对](条文补录10401.lean#L1817) · [第 77 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 78 条 · 任一情形](条文补录003.lean#L941) · [第 79 条 · 追责前提及认定核对](条文补录13701.lean#L533) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 82 条 · 何时开始施行](条文补录003.lean#L965) |
| [天津市气候资源保护和开发利用条例](原文/天津市气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 地域和事项](条文补录302.lean#L752) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L306) · [第 4 条 · 义务](行为规范003.lean#L473) · [第 5 条 · 职责分工事项](条文补录801.lean#L1286) · [第 6 条 · 义务](行为规范003.lean#L477) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L559) · [第 8 条 · 组织开展活动](条文补录1701.lean#L1065) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L544) · [第 10 条 · 义务](行为规范003.lean#L481) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L884) · [第 12 条 · 标准规范核对](条文补录1401.lean#L1079) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L1781) · [第 14 条 · 义务](行为规范003.lean#L485) · [第 15 条 · 义务](行为规范003.lean#L489) · [第 16 条 · 义务](行为规范003.lean#L493) · [第 17 条 · 义务](行为规范003.lean#L497) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L1836) · [第 19 条 · 义务](行为规范003.lean#L501) · [第 20 条 · 义务](行为规范003.lean#L505) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L806) · [第 22 条 · 义务](行为规范003.lean#L509) · [第 23 条 · 义务](行为规范003.lean#L513) · [第 24 条 · 统筹职责核对](条文补录2801.lean#L975) · [第 25 条 · 并列公开核对](条文补录2301.lean#L1006) · [第 26 条 · 义务](行为规范003.lean#L517) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L461) · [第 28 条 · 义务](行为规范003.lean#L521) · [第 29 条 · 义务](行为规范003.lean#L525) · [第 30 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 31 条 · 义务](行为规范003.lean#L529) · [第 32 条 · 义务](行为规范003.lean#L533) · [第 33 条 · 义务](行为规范003.lean#L537) · [第 34 条 · 义务](行为规范003.lean#L541) · [第 35 条 · 会同办理](条文补录1201.lean#L1794) · [第 36 条 · 义务](行为规范003.lean#L545) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 38 条 · 罚款区间](数值规则.lean#L1150) · [第 39 条 · 罚款上限](条文补录101.lean#L1333) · [第 40 条 · 任一情形](条文补录003.lean#L978) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L341) · [第 42 条 · 何时开始施行](条文补录003.lean#L995) |
| [天津市气象条例](原文/天津市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L444) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L572) · [第 3 条 · 办理管理主体](条文补录2201.lean#L1104) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L487) · [第 5 条 · 并列行为核对](条文补录2301.lean#L1020) · [第 6 条 · 层级履行核对](条文补录4701.lean#L418) · [第 7 条 · 并列义务](条文补录402.lean#L561) · [第 8 条 · 明示同意或批准门槛核对](条文补录6901.lean#L25) · [第 9 条 · 罚款上限](条文补录101.lean#L1344) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L157) · [第 11 条 · 分句条件禁止](条文补录602.lean#L430) · [第 12 条 · 罚款上限](条文补录101.lean#L1357) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L1118) · [第 14 条 · 义务](行为规范003.lean#L552) · [第 15 条 · 罚款上限](条文补录101.lean#L1370) · [第 16 条 · 明示的遵守事项与依据](条文补录25501.lean#L57) · [第 17 条 · 阶段义务](条文补录501.lean#L1068) · [第 18 条 · 期限余量](数值规则.lean#L1163) · [第 19 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L147) · [第 20 条 · 须事先取得同意](条文补录1301.lean#L1209) · [第 21 条 · 罚款上限](条文补录101.lean#L1386) · [第 22 条 · 罚款区间](条文补录003.lean#L1008) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 25 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L96) · [第 26 条 · 何时开始施行](条文补录14205.lean#L247) |
| [天津市永定河保护条例](原文/天津市永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1552) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L582) · [第 5 条 · 义务](行为规范003.lean#L641) · [第 6 条 · 直接负责事项](条文补录801.lean#L1331) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L573) · [第 8 条 · 义务](行为规范003.lean#L645) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1133) · [第 10 条 · 明示途径核对](条文补录2701.lean#L636) · [第 11 条 · 义务](行为规范003.lean#L649) · [第 12 条 · 义务](行为规范003.lean#L653) · [第 13 条 · 义务](行为规范003.lean#L657) · [第 14 条 · 义务](行为规范003.lean#L661) · [第 15 条 · 义务](行为规范003.lean#L665) · [第 16 条 · 义务](行为规范003.lean#L669) · [第 17 条 · 义务](行为规范003.lean#L673) · [第 18 条 · 标准规范核对](条文补录1401.lean#L1105) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1152) · [第 21 条 · 义务](行为规范003.lean#L677) · [第 22 条 · 编制文件](条文补录1601.lean#L1325) · [第 23 条 · 义务](行为规范003.lean#L681) · [第 24 条 · 分句条件义务](条文补录602.lean#L469) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 26 条 · 义务](行为规范003.lean#L685) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1171) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L897) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 31 条 · 义务](行为规范003.lean#L689) · [第 32 条 · 义务](行为规范003.lean#L693) · [第 33 条 · 义务](行为规范003.lean#L697) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L1893) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1190) · [第 36 条 · 行动合法性核对](条文补录2501.lean#L910) · [第 37 条 · 符合要求核对](条文补录3801.lean#L586) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L1308) · [第 39 条 · 义务](行为规范003.lean#L701) · [第 40 条 · 义务](行为规范003.lean#L705) · [第 41 条 · 义务](行为规范003.lean#L709) · [第 42 条 · 义务](行为规范003.lean#L713) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L686) · [第 45 条 · 义务](行为规范003.lean#L717) · [第 46 条 · 义务](行为规范003.lean#L721) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L587) · [第 49 条 · 义务](行为规范003.lean#L725) · [第 50 条 · 义务](行为规范003.lean#L729) · [第 51 条 · 义务](行为规范003.lean#L733) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L1572) · [第 53 条 · 当时履责分支核对](条文补录3701.lean#L964) · [第 54 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 55 条 · 配合职责核对](条文补录2801.lean#L1027) · [第 56 条 · 可选组织及规划](条文补录3101.lean#L1160) · [第 57 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 58 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L924) · [第 59 条 · 义务](行为规范003.lean#L737) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 62 条 · 另有规定援引核对](条文补录8001.lean#L356) · [第 63 条 · 何时开始施行](条文补录003.lean#L1324) |
| [天津市海域使用管理条例](原文/天津市海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L614) · [第 3 条 · 直接负责事项](条文补录801.lean#L1376) · [第 4 条 · 规划方案核对](条文补录1401.lean#L1157) · [第 5 条 · 条件义务](条文补录402.lean#L847) · [第 6 条 · 义务](行为规范003.lean#L801) · [第 7 条 · 义务](行为规范003.lean#L805) · [第 8 条 · 主体许可行为](条文补录901.lean#L1572) · [第 9 条 · 条件义务](条文补录402.lean#L860) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L972) · [第 12 条 · 并列行为核对](条文补录2301.lean#L1104) · [第 13 条 · 期限余量](数值规则.lean#L1248) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L936) · [第 15 条 · 任一情形](条文补录003.lean#L1699) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L207) · [第 17 条 · 日数余量](条文补录003.lean#L1718) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L119) · [第 19 条 · 条件义务](条文补录402.lean#L873) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L371) · [第 21 条 · 任一情形](条文补录003.lean#L1733) · [第 22 条 · 依指定依据办理](条文补录1202.lean#L143) · [第 23 条 · 禁止](行为规范003.lean#L809) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 25 条 · 阶段义务](条文补录501.lean#L1120) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L401) · [第 27 条 · 日数余量](条文补录003.lean#L1749) · [第 28 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 29 条 · 依指定依据办理](条文补录1202.lean#L156) · [第 30 条 · 可选行为记录](条文补录9901.lean#L620) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L992) · [第 32 条 · 适用语境与禁止行为](条文补录13801.lean#L708) · [第 33 条 · 条件义务](条文补录402.lean#L886) · [第 34 条 · 罚款区间](条文补录003.lean#L1762) · [第 35 条 · 倍数罚款](条文补录101.lean#L1423) · [第 36 条 · 同版引条前件](条文补录10201.lean#L174) · [第 37 条 · 罚款区间](条文补录003.lean#L1775) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 40 条 · 何时开始施行](条文补录14205.lean#L331) |
| [天津市消费者权益保护条例](原文/天津市消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L628) · [第 3 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L128) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L1356) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1372) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 8 条 · 并列行为核对](条文补录2301.lean#L1118) · [第 9 条 · 立即办理](条文补录1202.lean#L169) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L824) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L1388) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1404) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L284) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L610) · [第 16 条 · 规定要求核对](条文补录1401.lean#L1170) · [第 17 条 · 权利和禁令分句分别核对](条文补录10301.lean#L300) · [第 18 条 · 条件义务](条文补录402.lean#L899) · [第 19 条 · 限定方式与履行义务](条文补录13801.lean#L725) · [第 20 条 · 日数余量](条文补录003.lean#L1788) · [第 21 条 · 同句分段核对义务与义务](条文补录13001.lean#L120) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L625) · [第 23 条 · 日数余量](条文补录003.lean#L1801) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L640) · [第 25 条 · 条件禁止](条文补录402.lean#L912) · [第 26 条 · 分句条件义务](条文补录602.lean#L534) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L1420) · [第 28 条 · 如实提供](条文补录1202.lean#L182) · [第 29 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L675) · [第 30 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L125) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 32 条 · 义务](行为规范003.lean#L816) · [第 33 条 · 义务](行为规范003.lean#L820) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L842) · [第 36 条 · 普遍禁止](条文补录701.lean#L1418) · [第 37 条 · 义务](行为规范003.lean#L824) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 39 条 · 主体许可行为](条文补录901.lean#L1585) · [第 40 条 · 义务](行为规范003.lean#L828) · [第 41 条 · 日数余量](条文补录003.lean#L1815) · [第 42 条 · 工作日数余量](条文补录003.lean#L1828) · [第 43 条 · 两项禁止](条文补录602.lean#L547) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L193) · [第 45 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L174) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 47 条 · 同案履行及禁止核对](条文补录6001.lean#L655) · [第 48 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 49 条 · 条件履责分支核对](条文补录3701.lean#L1006) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 51 条 · 罚款区间](条文补录003.lean#L1844) · [第 52 条 · 罚款区间](条文补录003.lean#L1857) · [第 53 条 · 罚款区间](条文补录003.lean#L1870) · [第 54 条 · 罚款上限](条文补录101.lean#L1437) · [第 55 条 · 罚款区间](数值规则.lean#L1261) · [第 56 条 · 罚款区间](条文补录003.lean#L1883) · [第 57 条 · 另有规定援引核对](条文补录8001.lean#L416) · [第 58 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L389) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 60 条 · 参照执行与事项核对](条文补录8501.lean#L319) · [第 61 条 · 何时开始施行](条文补录14205.lean#L345) |
| [天津市燃气管理条例](原文/天津市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 义务](行为规范003.lean#L964) · [第 5 条 · 职责分工事项](条文补录801.lean#L1406) · [第 6 条 · 并列义务](条文补录402.lean#L964) · [第 7 条 · 义务](行为规范003.lean#L968) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L671) · [第 9 条 · 义务](行为规范003.lean#L972) · [第 10 条 · 义务](行为规范003.lean#L976) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L1048) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L1062) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L860) · [第 14 条 · 规定要求核对](条文补录1401.lean#L1196) · [第 15 条 · 期限余量](数值规则.lean#L1319) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 17 条 · 义务](行为规范003.lean#L980) · [第 18 条 · 明示途径核对](条文补录2701.lean#L688) · [第 19 条 · 工作日数余量](条文补录003.lean#L2060) · [第 20 条 · 义务](行为规范003.lean#L984) · [第 21 条 · 义务](行为规范003.lean#L988) · [第 22 条 · 义务](行为规范003.lean#L992) · [第 23 条 · 提前量](条文补录101.lean#L1536) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1209) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L157) · [第 27 条 · 并列时效核对](条文补录2301.lean#L1132) · [第 28 条 · 禁止行为](条文补录003.lean#L2081) · [第 29 条 · 义务](行为规范003.lean#L996) · [第 30 条 · 阶段义务](条文补录501.lean#L1172) · [第 31 条 · 分项义务](条文补录302.lean#L930) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L1416) · [第 33 条 · 工作日数余量](条文补录003.lean#L2101) · [第 34 条 · 禁止行为](条文补录003.lean#L2116) · [第 35 条 · 禁止行为](条文补录003.lean#L2138) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L599) · [第 37 条 · 并列义务](条文补录402.lean#L977) · [第 38 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L130) · [第 39 条 · 义务](行为规范003.lean#L1000) · [第 40 条 · 义务](行为规范003.lean#L1004) · [第 41 条 · 两项禁止](条文补录602.lean#L612) · [第 42 条 · 规划方案核对](条文补录1401.lean#L1222) · [第 43 条 · 分句条件义务](条文补录602.lean#L625) · [第 44 条 · 义务和义务分句分别核对](条文补录10301.lean#L316) · [第 45 条 · 条件义务](条文补录402.lean#L990) · [第 46 条 · 分句条件义务](条文补录602.lean#L638) · [第 47 条 · 条件下的两项义务](条文补录602.lean#L651) · [第 48 条 · 义务](行为规范003.lean#L1008) · [第 49 条 · 立即办理](条文补录1202.lean#L273) · [第 50 条 · 条件义务](条文补录402.lean#L1003) · [第 51 条 · 立即办理](条文补录1202.lean#L286) · [第 52 条 · 义务](行为规范003.lean#L1012) · [第 53 条 · 义务](行为规范003.lean#L1016) · [第 54 条 · 并列三项任务](条文补录1102.lean#L208) · [第 55 条 · 并列分句核对义务与义务](条文补录16501.lean#L48) · [第 56 条 · 两类引用要求核对](条文补录5201.lean#L987) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L1912) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 59 条 · 罚款区间](条文补录003.lean#L2154) · [第 60 条 · 罚款区间](条文补录003.lean#L2167) · [第 61 条 · 任一情形](条文补录003.lean#L2180) · [第 62 条 · 罚款区间](条文补录003.lean#L2198) · [第 63 条 · 任一情形](条文补录003.lean#L2211) · [第 64 条 · 罚款区间](条文补录003.lean#L2228) · [第 65 条 · 罚款区间](条文补录003.lean#L2242) · [第 66 条 · 罚款区间](条文补录003.lean#L2255) · [第 67 条 · 罚款区间](条文补录003.lean#L2268) · [第 68 条 · 刑事责任分支](条文补录1002.lean#L13) · [第 69 条 · 何时开始施行](条文补录14205.lean#L373) |
| [天津市生活垃圾管理条例](原文/天津市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1616) · [第 2 条 · 地域和事项](条文补录302.lean#L1275) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 义务](行为规范004.lean#L87) · [第 5 条 · 直接负责事项](条文补录801.lean#L1466) · [第 6 条 · 义务](行为规范004.lean#L91) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L755) · [第 8 条 · 并列五项任务](条文补录1102.lean#L247) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L297) · [第 10 条 · 义务](行为规范004.lean#L95) · [第 11 条 · 义务](行为规范004.lean#L99) · [第 12 条 · 义务](行为规范004.lean#L103) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 14 条 · 禁止](行为规范004.lean#L107) · [第 15 条 · 义务](行为规范004.lean#L111) · [第 16 条 · 义务](行为规范004.lean#L115) · [第 17 条 · 依指定依据办理](条文补录1202.lean#L429) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L238) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 20 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 22 条 · 义务](行为规范004.lean#L119) · [第 23 条 · 义务](行为规范004.lean#L123) · [第 24 条 · 先义务后禁止分句核对](条文补录4901.lean#L182) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L1988) · [第 26 条 · 分句条件义务](条文补录602.lean#L794) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 28 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L776) · [第 30 条 · 分项义务](条文补录302.lean#L1292) · [第 31 条 · 义务](行为规范004.lean#L127) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 34 条 · 分项义务](条文补录302.lean#L1314) · [第 35 条 · 条件义务](条文补录402.lean#L1120) · [第 36 条 · 义务](行为规范004.lean#L131) · [第 37 条 · 义务](行为规范004.lean#L135) · [第 38 条 · 鼓励事项](条文补录1502.lean#L54) · [第 39 条 · 报批后单项程序核对](条文补录4501.lean#L220) · [第 40 条 · 义务](行为规范004.lean#L139) · [第 41 条 · 义务](行为规范004.lean#L143) · [第 42 条 · 明示途径核对](条文补录2701.lean#L727) · [第 43 条 · 明示途径核对](条文补录2701.lean#L740) · [第 44 条 · 义务](行为规范004.lean#L147) · [第 45 条 · 义务](行为规范004.lean#L151) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L1494) · [第 47 条 · 村居委员会职责](条文补录701.lean#L1535) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [第 49 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [第 50 条 · 政策表述与方式](条文补录1902.lean#L769) · [第 51 条 · 及时办理](条文补录1202.lean#L442) · [第 52 条 · 义务](行为规范004.lean#L155) · [第 53 条 · 义务](行为规范004.lean#L159) · [第 54 条 · 义务](行为规范004.lean#L163) · [第 55 条 · 义务](行为规范004.lean#L167) · [第 56 条 · 纳入或列入事项](条文补录1601.lean#L1507) · [第 57 条 · 乡镇和街道职责](条文补录701.lean#L1548) · [第 58 条 · 义务](行为规范004.lean#L171) · [第 59 条 · 义务](行为规范004.lean#L175) · [第 60 条 · 任一情形](条文补录004.lean#L161) · [第 61 条 · 罚款区间](数值规则.lean#L1409) · [第 62 条 · 罚款区间](条文补录004.lean#L179) · [第 63 条 · 罚款区间](条文补录004.lean#L192) · [第 64 条 · 责令事项核对](条文补录2601.lean#L390) · [第 65 条 · 罚款区间](条文补录004.lean#L205) · [第 66 条 · 罚款区间](条文补录004.lean#L220) · [第 67 条 · 罚款区间](条文补录004.lean#L233) · [第 68 条 · 罚款区间](条文补录004.lean#L248) · [第 69 条 · 罚款区间](条文补录004.lean#L261) · [第 70 条 · 罚款区间](条文补录004.lean#L275) · [第 71 条 · 同一办理主体的机构身份与应办事项记录](条文补录17601.lean#L64) · [第 72 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 73 条 · 并列行为核对](条文补录2301.lean#L1216) · [第 74 条 · 何时开始施行](条文补录14205.lean#L474) |
| [天津市电力设施保护条例](原文/天津市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1631) · [第 2 条 · 地域和事项](条文补录302.lean#L1338) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 4 条 · 义务](行为规范004.lean#L182) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 6 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 8 条 · 报告报送要求](条文补录2401.lean#L479) · [第 9 条 · 单项禁止记录核对](条文补录14804.lean#L12) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L671) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 12 条 · 禁止](行为规范004.lean#L186) · [第 13 条 · 分项禁止](条文补录302.lean#L1355) · [第 14 条 · 行为限制对象与共同例外](条文补录27201.lean#L72) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 16 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L197) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L641) · [第 18 条 · 分项义务](条文补录302.lean#L1376) · [第 19 条 · 分项禁止](条文补录302.lean#L1394) · [第 20 条 · 义务](行为规范004.lean#L190) · [第 21 条 · 完整引文语境下的行使权利](条文补录17801.lean#L407) · [第 22 条 · 条件禁止](条文补录402.lean#L1133) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L686) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 25 条 · 日数余量](条文补录004.lean#L288) · [第 26 条 · 义务](行为规范004.lean#L194) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L176) · [第 28 条 · 义务](行为规范004.lean#L198) · [第 29 条 · 罚款区间](条文补录004.lean#L304) · [第 30 条 · 罚款区间](数值规则.lean#L1422) · [第 31 条 · 分句条件义务](条文补录602.lean#L807) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 33 条 · 责令事项核对](条文补录2601.lean#L404) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 35 条 · 何时开始施行](条文补录14205.lean#L488) |
| [天津市知识产权保护条例](原文/天津市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1661) · [第 2 条 · 地域和事项](条文补录302.lean#L1471) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1287) · [第 4 条 · 义务](行为规范004.lean#L224) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L1077) · [第 6 条 · 义务](行为规范004.lean#L228) · [第 7 条 · 并列主体的行为义务](条文补录13101.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L811) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L825) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L334) · [第 11 条 · 义务](行为规范004.lean#L232) · [第 12 条 · 义务](行为规范004.lean#L236) · [第 13 条 · 义务](行为规范004.lean#L240) · [第 14 条 · 义务](行为规范004.lean#L244) · [第 15 条 · 义务](行为规范004.lean#L248) · [第 16 条 · 义务](行为规范004.lean#L252) · [第 17 条 · 义务](行为规范004.lean#L256) · [第 18 条 · 并列两项任务](条文补录1102.lean#L299) · [第 19 条 · 义务](行为规范004.lean#L260) · [第 20 条 · 义务](行为规范004.lean#L264) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L1230) · [第 22 条 · 义务](行为规范004.lean#L268) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 24 条 · 工作措施与目标分列核对](条文补录15003.lean#L31) · [第 25 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L43) · [第 26 条 · 义务](行为规范004.lean#L272) · [第 27 条 · 义务](行为规范004.lean#L276) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L1302) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L839) · [第 31 条 · 禁止行为](条文补录004.lean#L384) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L853) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L867) · [第 34 条 · 制度建立和完善分项核对](条文补录7201.lean#L836) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L1090) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L1244) · [第 37 条 · 鼓励事项](条文补录1502.lean#L82) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 39 条 · 条件与规范方向核对](条文补录7001.lean#L416) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L1258) · [第 41 条 · 义务](行为规范004.lean#L280) · [第 42 条 · 并列两项任务](条文补录1102.lean#L312) · [第 43 条 · 分句条件义务](条文补录602.lean#L833) · [第 44 条 · 罚款区间](条文补录004.lean#L402) · [第 45 条 · 罚款区间](条文补录004.lean#L416) · [第 46 条 · 罚款区间](条文补录004.lean#L430) · [第 47 条 · 明示前提的承办核对](条文补录10601.lean#L267) · [第 48 条 · 责令改正主体](条文补录2201.lean#L1273) · [第 49 条 · 罚款区间](数值规则.lean#L1449) · [第 50 条 · 罚款区间](条文补录004.lean#L443) · [第 51 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L453) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L130) · [第 53 条 · 单独分句中的履行义务](条文补录16401.lean#L551) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L143) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 58 条 · 何时开始施行](条文补录14205.lean#L530) |
| [天津市矿产资源管理条例](原文/天津市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1691) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L684) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L1092) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1564) · [第 5 条 · 义务](行为规范004.lean#L326) · [第 6 条 · 直接负责事项](条文补录801.lean#L1511) · [第 7 条 · 直接负责事项](条文补录801.lean#L1526) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L827) · [第 9 条 · 规定要求核对](条文补录1401.lean#L1300) · [第 10 条 · 义务](行为规范004.lean#L330) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L692) · [第 12 条 · 义务](行为规范004.lean#L334) · [第 13 条 · 条件义务](条文补录402.lean#L1237) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L851) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 17 条 · 决定审批主体](条文补录2201.lean#L1286) · [第 18 条 · 完整引文语境下的选择办理](条文补录17801.lean#L425) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L1132) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L1146) · [第 21 条 · 数量上限](条文补录101.lean#L1650) · [第 22 条 · 清单义务适用](条文补录2001.lean#L293) · [第 23 条 · 日数余量](条文补录004.lean#L559) · [第 24 条 · 数量上限](条文补录101.lean#L1663) · [第 25 条 · 完整前件与适用依据分支](条文补录13201.lean#L232) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 27 条 · 义务](行为规范004.lean#L338) · [第 28 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L216) · [第 29 条 · 条件义务](条文补录402.lean#L1250) · [第 30 条 · 期限余量](数值规则.lean#L1475) · [第 31 条 · 条件禁止](条文补录402.lean#L1263) · [第 32 条 · 多项原则分项复核](条文补录5901.lean#L506) · [第 33 条 · 罚款上限](条文补录101.lean#L1674) · [第 34 条 · 罚款上限](条文补录101.lean#L1685) · [第 35 条 · 罚款上限](条文补录101.lean#L1696) · [第 36 条 · 责令事项核对](条文补录2601.lean#L432) · [第 37 条 · 罚款上限](条文补录101.lean#L1707) · [第 38 条 · 责令事项核对](条文补录2601.lean#L446) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 40 条 · 列举行为行政处分核对](条文补录3401.lean#L124) · [第 41 条 · 何时开始施行](条文补录14205.lean#L558) |
| [天津市社会信用条例](原文/天津市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1721) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L192) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1513) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1313) · [第 5 条 · 义务](行为规范004.lean#L400) · [第 6 条 · 职责分工事项](条文补录801.lean#L1556) · [第 7 条 · 加强工作](条文补录1701.lean#L1143) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1038) · [第 9 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 10 条 · 社会公开](条文补录1202.lean#L572) · [第 11 条 · 法律法规转致](条文补录1002.lean#L208) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L983) · [第 13 条 · 义务](行为规范004.lean#L404) · [第 14 条 · 分句条件义务](条文补录602.lean#L924) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L965) · [第 16 条 · 但书及除外情形与一般规则](条文补录23301.lean#L56) · [第 17 条 · 制度建设动作核对](条文补录7201.lean#L881) · [第 18 条 · 义务](行为规范004.lean#L408) · [第 19 条 · 清单许可适用](条文补录2001.lean#L307) · [第 20 条 · 鼓励事项](条文补录1502.lean#L180) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L742) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L759) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L1272) · [第 24 条 · 适应关系核对](条文补录2701.lean#L779) · [第 25 条 · 首项核对可选方式](条文补录17501.lean#L222) · [第 26 条 · 按项核对可选方式](条文补录9301.lean#L709) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 28 条 · 条件许可行为](条文补录901.lean#L1754) · [第 29 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L779) · [第 31 条 · 并列公开核对](条文补录2301.lean#L1230) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L700) · [第 33 条 · 义务](行为规范004.lean#L412) · [第 34 条 · 鼓励事项](条文补录1502.lean#L194) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L979) · [第 36 条 · 义务](行为规范004.lean#L416) · [第 37 条 · 前件合读与禁止行为](条文补录15302.lean#L1001) · [第 38 条 · 义务限定核对·接收方](条文补录10001.lean#L348) · [第 39 条 · 登记备案要求](条文补录2401.lean#L492) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L1160) · [第 41 条 · 期限余量](数值规则.lean#L1501) · [第 42 条 · 另有规定例外核对](条文补录8001.lean#L431) · [第 43 条 · 条件下的两项义务](条文补录602.lean#L937) · [第 44 条 · 单类引用要求核对](条文补录5201.lean#L1122) · [第 45 条 · 条件许可行为](条文补录901.lean#L1767) · [第 46 条 · 条件义务](条文补录402.lean#L1276) · [第 47 条 · 义务](行为规范004.lean#L420) · [第 48 条 · 鼓励事项](条文补录1502.lean#L208) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L993) · [第 50 条 · 义务](行为规范004.lean#L424) · [第 51 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L120) · [第 52 条 · 支持事项](条文补录1502.lean#L222) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L2140) · [第 54 条 · 义务](行为规范004.lean#L428) · [第 55 条 · 义务](行为规范004.lean#L432) · [第 56 条 · 义务](行为规范004.lean#L436) · [第 57 条 · 义务履行逐份记录核对](条文补录9101.lean#L696) · [第 58 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1532) · [第 59 条 · 义务](行为规范004.lean#L440) · [第 60 条 · 明示途径核对](条文补录2701.lean#L792) · [第 61 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 62 条 · 刑事责任分支](条文补录1002.lean#L221) · [第 63 条 · 罚款区间](条文补录004.lean#L648) · [第 64 条 · 罚款区间](条文补录004.lean#L661) · [第 65 条 · 条件义务](条文补录402.lean#L1289) · [第 66 条 · 何时开始施行](条文补录004.lean#L674) |
| [天津市粮食安全保障条例](原文/天津市粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1766) · [第 2 条 · 地域和事项](条文补录302.lean#L1590) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L933) · [第 4 条 · 层级履行核对](条文补录4701.lean#L598) · [第 5 条 · 直接负责事项](条文补录801.lean#L1616) · [第 6 条 · 义务](行为规范004.lean#L497) · [第 7 条 · 制度建立和完善分项核对](条文补录7201.lean#L971) · [第 8 条 · 办理程度核对](条文补录2501.lean#L1066) · [第 9 条 · 义务](行为规范004.lean#L501) · [第 10 条 · 各级职责](条文补录701.lean#L1639) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L734) · [第 12 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L327) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L292) · [第 14 条 · 并列义务](条文补录402.lean#L1380) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L446) · [第 16 条 · 条件义务](条文补录402.lean#L1393) · [第 17 条 · 并列两项任务](条文补录1102.lean#L442) · [第 18 条 · 义务](行为规范004.lean#L505) · [第 19 条 · 义务](行为规范004.lean#L509) · [第 20 条 · 义务](行为规范004.lean#L513) · [第 21 条 · 义务](行为规范004.lean#L517) · [第 22 条 · 义务](行为规范004.lean#L521) · [第 23 条 · 义务](行为规范004.lean#L525) · [第 24 条 · 义务](行为规范004.lean#L529) · [第 25 条 · 义务](行为规范004.lean#L533) · [第 26 条 · 义务](行为规范004.lean#L537) · [第 27 条 · 义务](行为规范004.lean#L541) · [第 28 条 · 义务](行为规范004.lean#L545) · [第 29 条 · 制度建设动作核对](条文补录7201.lean#L986) · [第 30 条 · 义务](行为规范004.lean#L549) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L753) · [第 32 条 · 并列行为核对](条文补录2301.lean#L1258) · [第 33 条 · 义务](行为规范004.lean#L553) · [第 34 条 · 先义务后禁止分句核对](条文补录4901.lean#L199) · [第 35 条 · 多项原则分项复核](条文补录5901.lean#L536) · [第 36 条 · 义务](行为规范004.lean#L557) · [第 37 条 · 义务](行为规范004.lean#L561) · [第 38 条 · 义务](行为规范004.lean#L565) · [第 39 条 · 义务](行为规范004.lean#L569) · [第 40 条 · 条件许可行为](条文补录901.lean#L1780) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L1077) · [第 42 条 · 分工和事项分别核对](条文补录6801.lean#L460) · [第 43 条 · 义务](行为规范004.lean#L573) · [第 44 条 · 及时办理](条文补录1202.lean#L728) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L844) · [第 46 条 · 政策表述与事项](条文补录1902.lean#L1091) · [第 47 条 · 义务](行为规范004.lean#L577) · [第 48 条 · 加强工作](条文补录1701.lean#L1195) · [第 49 条 · 数量下限](条文补录101.lean#L1735) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L766) · [第 51 条 · 条件下的两项义务](条文补录602.lean#L989) · [第 52 条 · 层级履行核对](条文补录4701.lean#L613) · [第 53 条 · 义务](行为规范004.lean#L581) · [第 54 条 · 加强工作](条文补录1701.lean#L1208) · [第 55 条 · 及时办理](条文补录1202.lean#L741) · [第 56 条 · 条件义务](条文补录402.lean#L1406) · [第 57 条 · 条件下的两项义务](条文补录602.lean#L1002) · [第 58 条 · 义务](行为规范004.lean#L585) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 60 条 · 政策表述与事项](条文补录1902.lean#L1105) · [第 61 条 · 有关部门协作的角色与方向](条文补录32902.lean#L22) · [第 62 条 · 行动与明示依据核对](条文补录2501.lean#L1079) · [第 63 条 · 行动与明示依据核对](条文补录2501.lean#L1092) · [第 64 条 · 义务](行为规范004.lean#L589) · [第 65 条 · 义务](行为规范004.lean#L593) · [第 66 条 · 并列行为核对](条文补录2301.lean#L1272) · [第 67 条 · 义务](行为规范004.lean#L597) · [第 68 条 · 义务](行为规范004.lean#L601) · [第 69 条 · 加强工作](条文补录1701.lean#L1221) · [第 70 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L138) · [第 71 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 72 条 · 另有规定援引核对](条文补录8001.lean#L461) · [第 73 条 · 文内指定范围与参照适用](条文补录21301.lean#L25) · [第 74 条 · 何时开始施行](条文补录004.lean#L700) |
| [天津市红色资源保护与传承条例](原文/天津市红色资源保护与传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1781) · [第 2 条 · 地域和事项](条文补录302.lean#L1606) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L551) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1663) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L475) · [第 6 条 · 直接负责事项](条文补录801.lean#L1631) · [第 7 条 · 并列两项任务](条文补录1102.lean#L455) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L334) · [第 9 条 · 普遍禁止](条文补录701.lean#L1652) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L1242) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1703) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L2349) · [第 13 条 · 周期办理](条文补录1202.lean#L754) · [第 14 条 · 数量下限](条文补录101.lean#L1747) · [第 15 条 · 登记备案要求](条文补录2401.lean#L505) · [第 16 条 · 并列行为核对](条文补录2301.lean#L1286) · [第 17 条 · 两项政策用词核对](条文补录6401.lean#L276) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L1660) · [第 19 条 · 阶段义务](条文补录501.lean#L1354) · [第 20 条 · 登记备案要求](条文补录2401.lean#L518) · [第 21 条 · 普遍禁止](条文补录701.lean#L1665) · [第 22 条 · 分项义务](条文补录302.lean#L1627) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1217) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L1174) · [第 25 条 · 分句条件义务](条文补录602.lean#L1015) · [第 26 条 · 及时办理](条文补录1202.lean#L767) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 28 条 · 义务](行为规范004.lean#L608) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L2368) · [第 30 条 · 义务](行为规范004.lean#L612) · [第 31 条 · 鼓励事项](条文补录1502.lean#L348) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L1119) · [第 33 条 · 依指定依据办理](条文补录1202.lean#L780) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L1133) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1209) · [第 36 条 · 义务](行为规范004.lean#L616) · [第 37 条 · 义务](行为规范004.lean#L620) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L1147) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L753) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L1161) · [第 41 条 · 两项禁止](条文补录602.lean#L1028) · [第 42 条 · 罚款上限](条文补录101.lean#L1759) · [第 43 条 · 罚款区间](数值规则.lean#L1529) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L260) · [第 46 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 47 条 · 已有规定转致核对](条文补录3301.lean#L292) · [第 48 条 · 何时开始施行](条文补录14205.lean#L600) |
| [天津市统计管理条例](原文/天津市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1796) · [第 2 条 · 特定人义务与承担记录](条文补录21401.lean#L145) · [第 3 条 · 义务](行为规范004.lean#L627) · [第 4 条 · 直接负责事项](条文补录801.lean#L1646) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L732) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 7 条 · 义务](行为规范004.lean#L631) · [第 8 条 · 各级职责](条文补录701.lean#L1678) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L1691) · [第 10 条 · 层级履行核对](条文补录4701.lean#L628) · [第 11 条 · 实际情况和需要核对](条文补录7401.lean#L716) · [第 12 条 · 义务](行为规范004.lean#L635) · [第 13 条 · 义务](行为规范004.lean#L639) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L818) · [第 15 条 · 期限余量](数值规则.lean#L1543) · [第 16 条 · 义务和权利分句分别核对](条文补录10301.lean#L332) · [第 17 条 · 两项禁止](条文补录602.lean#L1041) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L1676) · [第 19 条 · 普遍禁止](条文补录701.lean#L1704) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L951) · [第 21 条 · 各级职责](条文补录701.lean#L1717) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L1054) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L772) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L505) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 26 条 · 阶段义务](条文补录501.lean#L1367) · [第 27 条 · 刑事责任分支](条文补录1002.lean#L273) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L605) · [第 29 条 · 罚款区间](条文补录004.lean#L713) · [第 30 条 · 倍数罚款](条文补录101.lean#L1770) · [第 31 条 · 罚款区间](条文补录004.lean#L731) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 34 条 · 条件许可行为](条文补录901.lean#L1793) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L299) · [第 36 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 37 条 · 何时开始施行](条文补录14205.lean#L617) |
| [天津市绿色生态屏障管控地区管理若干规定](原文/天津市绿色生态屏障管控地区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L480) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L987) · [第 4 条 · 义务](行为规范004.lean#L681) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1247) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L1118) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L506) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L1131) · [第 9 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L190) · [第 10 条 · 办理程度核对](条文补录2501.lean#L1131) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L312) · [第 12 条 · 加强工作](条文补录1701.lean#L1247) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L1495) · [第 15 条 · 明示依据与义务适用事项](条文补录25501.lean#L89) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L745) · [第 17 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L828) · [第 18 条 · 义务](行为规范004.lean#L685) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L760) · [第 20 条 · 义务](行为规范004.lean#L689) · [第 21 条 · 义务](行为规范004.lean#L693) · [第 22 条 · 罚款区间](条文补录004.lean#L839) · [第 23 条 · 罚款区间](数值规则.lean#L1570) · [第 24 条 · 罚款上限](条文补录101.lean#L1857) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L623) · [第 26 条 · 罚款区间](条文补录004.lean#L852) · [第 27 条 · 罚款区间](条文补录004.lean#L866) · [第 28 条 · 刑事责任分支](条文补录1002.lean#L325) · [第 29 条 · 刑事责任分支](条文补录1002.lean#L338) · [第 30 条 · 何时开始施行](条文补录14205.lean#L648) |
| [天津市职业教育产教融合促进条例](原文/天津市职业教育产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1841) · [第 2 条 · 地域和事项](条文补录302.lean#L1681) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L369) · [第 4 条 · 直接负责事项](条文补录801.lean#L1706) · [第 5 条 · 直接负责事项](条文补录801.lean#L1721) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1760) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L357) · [第 8 条 · 义务](行为规范004.lean#L700) · [第 9 条 · 义务](行为规范004.lean#L704) · [第 10 条 · 引导职责核对](条文补录2801.lean#L1157) · [第 11 条 · 义务](行为规范004.lean#L708) · [第 12 条 · 义务](行为规范004.lean#L712) · [第 13 条 · 义务](行为规范004.lean#L716) · [第 14 条 · 义务](行为规范004.lean#L720) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L750) · [第 16 条 · 并列两项任务](条文补录1102.lean#L572) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L731) · [第 18 条 · 义务](行为规范004.lean#L724) · [第 19 条 · 义务](行为规范004.lean#L728) · [第 20 条 · 并列两项任务](条文补录1102.lean#L585) · [第 21 条 · 可选行为记录](条文补录9901.lean#L639) · [第 22 条 · 义务](行为规范004.lean#L732) · [第 23 条 · 义务](行为规范004.lean#L736) · [第 24 条 · 鼓励事项](条文补录1502.lean#L404) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1779) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L1001) · [第 27 条 · 会同职责核对](条文补录2801.lean#L1170) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L2406) · [第 29 条 · 义务](行为规范004.lean#L740) · [第 30 条 · 政策表述与方式](条文补录1902.lean#L1203) · [第 31 条 · 支持事项](条文补录1502.lean#L418) · [第 32 条 · 政策表述与事项](条文补录1902.lean#L1217) · [第 33 条 · 条件义务](条文补录402.lean#L1458) · [第 34 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 35 条 · 义务](行为规范004.lean#L744) · [第 36 条 · 义务](行为规范004.lean#L748) · [第 37 条 · 义务](行为规范004.lean#L752) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L2425) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1266) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L491) · [第 41 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L364) · [第 43 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L210) · [第 44 条 · 何时开始施行](条文补录004.lean#L879) |
| [天津市职业教育条例](原文/天津市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L498) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L177) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L2444) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L352) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 6 条 · 义务](行为规范004.lean#L759) · [第 7 条 · 直接负责事项](条文补录801.lean#L1736) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1702) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1692) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L372) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1798) · [第 12 条 · 组织实施主体](条文补录2201.lean#L1312) · [第 13 条 · 鼓励事项](条文补录1502.lean#L432) · [第 14 条 · 政策表述与资格](条文补录1902.lean#L1231) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L2463) · [第 16 条 · 前件合读与选择办理](条文补录15302.lean#L1271) · [第 17 条 · 支持事项](条文补录1502.lean#L446) · [第 18 条 · 义务](行为规范004.lean#L763) · [第 19 条 · 义务](行为规范004.lean#L767) · [第 20 条 · 义务](行为规范004.lean#L771) · [第 21 条 · 制定文件](条文补录1601.lean#L1715) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 23 条 · 政策表述与事项](条文补录1902.lean#L1245) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L845) · [第 25 条 · 义务](行为规范004.lean#L775) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L1259) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L2482) · [第 28 条 · 义务](行为规范004.lean#L779) · [第 29 条 · 义务](行为规范004.lean#L783) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L1273) · [第 31 条 · 制度建立和完善分项核对](条文补录7201.lean#L1016) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L792) · [第 33 条 · 义务](行为规范004.lean#L787) · [第 34 条 · 义务](行为规范004.lean#L791) · [第 35 条 · 主体许可行为](条文补录901.lean#L1806) · [第 36 条 · 义务](行为规范004.lean#L795) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L1728) · [第 38 条 · 周期办理](条文补录1202.lean#L858) · [第 39 条 · 数量下限](条文补录101.lean#L1868) · [第 40 条 · 义务](行为规范004.lean#L799) · [第 41 条 · 各级职责](条文补录701.lean#L1756) · [第 42 条 · 鼓励事项](条文补录1502.lean#L460) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L1202) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L2501) · [第 45 条 · 政策表述与事项](条文补录1902.lean#L1287) · [第 46 条 · 政策表述与事项](条文补录1902.lean#L1301) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1817) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L1315) · [第 49 条 · 地方治理明确措施的记录](条文补录21101.lean#L791) · [第 50 条 · 义务](行为规范004.lean#L803) · [第 51 条 · 可选行为记录](条文补录9901.lean#L658) · [第 52 条 · 两类引用要求核对](条文补录5201.lean#L1257) · [第 53 条 · 行动与明示依据核对](条文补录2501.lean#L1183) · [第 54 条 · 行动优先性核对](条文补录2501.lean#L1196) · [第 55 条 · 工作措施与目标分列核对](条文补录10401.lean#L2520) · [第 56 条 · 义务](行为规范004.lean#L807) · [第 57 条 · 另有规定援引核对](条文补录8001.lean#L506) · [第 58 条 · 完整前件与指定办理分支](条文补录13201.lean#L266) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L377) · [第 60 条 · 何时开始施行](条文补录004.lean#L892) |
| [天津市节约能源条例](原文/天津市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1886) · [第 2 条 · 地域和事项](条文补录302.lean#L1698) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1285) · [第 4 条 · 并列义务](条文补录402.lean#L1510) · [第 5 条 · 鼓励与支持事项](条文补录1502.lean#L474) · [第 6 条 · 逐年办理](条文补录1202.lean#L884) · [第 7 条 · 职责分工事项](条文补录801.lean#L1766) · [第 8 条 · 村居委员会职责](条文补录701.lean#L1808) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L488) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L1754) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L233) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L566) · [第 13 条 · 条件下的两项义务](条文补录602.lean#L1158) · [第 14 条 · 指定主体共同办理的核对](条文补录13901.lean#L656) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L2558) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L746) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L1046) · [第 18 条 · 并列义务](条文补录402.lean#L1523) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1378) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 21 条 · 层级职责核对](条文补录4701.lean#L673) · [第 22 条 · 层级职责核对](条文补录4701.lean#L688) · [第 23 条 · 层级职责核对](条文补录4701.lean#L703) · [第 24 条 · 层级职责核对](条文补录4701.lean#L718) · [第 25 条 · 机构身份与职责记录](条文补录13401.lean#L136) · [第 26 条 · 条件下的两项义务](条文补录602.lean#L1171) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L563) · [第 28 条 · 义务](行为规范004.lean#L896) · [第 29 条 · 加强工作](条文补录1701.lean#L1273) · [第 30 条 · 义务](行为规范004.lean#L900) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L300) · [第 32 条 · 义务](行为规范004.lean#L904) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L1357) · [第 34 条 · 鼓励和支持措施的记录](条文补录21101.lean#L810) · [第 35 条 · 鼓励事项](条文补录1502.lean#L502) · [第 36 条 · 标准规范核对](条文补录1401.lean#L1391) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1855) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L1287) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1874) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L2577) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L2596) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L1163) · [第 44 条 · 报告报送要求](条文补录2401.lean#L544) · [第 45 条 · 义务](行为规范004.lean#L908) · [第 46 条 · 义务](行为规范004.lean#L912) · [第 47 条 · 义务](行为规范004.lean#L916) · [第 48 条 · 义务](行为规范004.lean#L920) · [第 49 条 · 层级履行核对](条文补录4701.lean#L733) · [第 50 条 · 义务](行为规范004.lean#L924) · [第 51 条 · 层级履行核对](条文补录4701.lean#L748) · [第 52 条 · 鼓励事项](条文补录1502.lean#L516) · [第 53 条 · 单类引用要求核对](条文补录5201.lean#L1302) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 55 条 · 政策表述与事项](条文补录1902.lean#L1371) · [第 56 条 · 鼓励事项](条文补录1502.lean#L530) · [第 57 条 · 行动优先性核对](条文补录2501.lean#L1222) · [第 58 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L387) · [第 59 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L515) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 61 条 · 罚款区间](条文补录004.lean#L1069) · [第 62 条 · 罚款区间](数值规则.lean#L1609) · [第 63 条 · 罚款区间](条文补录004.lean#L1082) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L429) · [第 65 条 · 刑事责任分支](条文补录1002.lean#L442) · [第 66 条 · 何时开始施行](条文补录14205.lean#L707) |
| [天津市见义勇为人员奖励和保护条例](原文/天津市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1916) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L246) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 4 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 5 条 · 直接负责事项](条文补录801.lean#L1796) · [第 6 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L9) · [第 7 条 · 义务限定核对·时机与频次](条文补录10001.lean#L390) · [第 8 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L239) · [第 9 条 · 任一情形](条文补录004.lean#L1095) · [第 10 条 · 条件义务](条文补录402.lean#L1549) · [第 11 条 · 及时办理](条文补录1202.lean#L897) · [第 12 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L487) · [第 13 条 · 明示办理机关与程序步骤](条文补录29201.lean#L98) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L470) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L1317) · [第 17 条 · 及时办理](条文补录1202.lean#L910) · [第 18 条 · 分句条件义务](条文补录602.lean#L1197) · [第 19 条 · 组织实施主体](条文补录2201.lean#L1390) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L1332) · [第 21 条 · 义务](行为规范004.lean#L931) · [第 22 条 · 条件义务](条文补录402.lean#L1562) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1307) · [第 24 条 · 及时办理](条文补录1202.lean#L923) · [第 25 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L551) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L1821) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L862) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L317) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L879) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L1041) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 33 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L481) · [第 35 条 · 按参照援引核对办理](条文补录9401.lean#L582) · [第 36 条 · 何时开始施行](条文补录14205.lean#L738) |
| [天津市道路交通安全若干规定](原文/天津市道路交通安全若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1961) · [第 2 条 · 规定要求核对](条文补录1401.lean#L1417) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L596) · [第 4 条 · 义务](行为规范004.lean#L1012) · [第 5 条 · 组织实施事项](条文补录1701.lean#L1299) · [第 6 条 · 直接负责事项](条文补录801.lean#L1826) · [第 7 条 · 义务](行为规范004.lean#L1016) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L2634) · [第 9 条 · 义务](行为规范004.lean#L1020) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L2653) · [第 11 条 · 义务](行为规范004.lean#L1024) · [第 12 条 · 义务](行为规范004.lean#L1028) · [第 13 条 · 义务](行为规范004.lean#L1032) · [第 14 条 · 义务](行为规范004.lean#L1036) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L1379) · [第 16 条 · 加强工作](条文补录1701.lean#L1312) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L805) · [第 18 条 · 并列两项任务](条文补录1102.lean#L624) · [第 19 条 · 及时办理](条文补录1202.lean#L949) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L1385) · [第 21 条 · 条件许可行为](条文补录902.lean#L12) · [第 22 条 · 义务](行为规范004.lean#L1040) · [第 23 条 · 义务](行为规范004.lean#L1044) · [第 24 条 · 分句条件义务](条文补录602.lean#L1262) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L641) · [第 26 条 · 条件义务](条文补录402.lean#L1640) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L1258) · [第 28 条 · 另有规定转致核对](条文补录3301.lean#L306) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L895) · [第 30 条 · 义务](行为规范004.lean#L1048) · [第 31 条 · 两项禁止](条文补录602.lean#L1275) · [第 32 条 · 前件合读与选择办理](条文补录15302.lean#L1397) · [第 33 条 · 标准规范核对](条文补录1401.lean#L1430) · [第 34 条 · 鼓励事项](条文补录1502.lean#L558) · [第 35 条 · 制定编制主体](条文补录2201.lean#L1403) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 37 条 · 依指定依据办理](条文补录1202.lean#L962) · [第 38 条 · 办理程度核对](条文补录2501.lean#L1261) · [第 39 条 · 分句条件义务](条文补录602.lean#L1288) · [第 40 条 · 未满周岁](条文补录101.lean#L1988) · [第 41 条 · 分项义务](条文补录302.lean#L1736) · [第 42 条 · 办理场合下的禁令记录](条文补录12301.lean#L98) · [第 43 条 · 年满周岁](条文补录101.lean#L2014) · [第 44 条 · 分项义务](条文补录302.lean#L1754) · [第 45 条 · 分项义务](条文补录302.lean#L1775) · [第 46 条 · 阶段义务](条文补录501.lean#L1445) · [第 47 条 · 分句条件义务](条文补录602.lean#L1301) · [第 48 条 · 明示主体的整句履行义务](条文补录15004.lean#L45) · [第 49 条 · 并列原则核对](条文补录1401.lean#L1443) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L320) · [第 51 条 · 条件义务](条文补录402.lean#L1653) · [第 52 条 · 义务](行为规范004.lean#L1052) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 55 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L896) · [第 56 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L913) · [第 57 条 · 罚款区间](条文补录004.lean#L1274) · [第 58 条 · 任一情形](条文补录004.lean#L1292) · [第 59 条 · 任一情形](条文补录004.lean#L1307) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L512) · [第 61 条 · 倍数罚款](条文补录101.lean#L2036) · [第 62 条 · 罚款区间](数值规则.lean#L1648) · [第 63 条 · 罚款区间](条文补录004.lean#L1324) · [第 64 条 · 罚款区间](条文补录004.lean#L1338) · [第 65 条 · 罚款区间](条文补录004.lean#L1352) · [第 66 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L521) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L559) · [第 68 条 · 何时开始施行](条文补录14205.lean#L783) |
| [天津市道路运输条例](原文/天津市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1976) · [第 2 条 · 地域和事项](条文补录302.lean#L1795) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L611) · [第 4 条 · 义务](行为规范005.lean#L12) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 6 条 · 义务](行为规范005.lean#L16) · [第 7 条 · 工作措施与目标分列核对](条文补录10402.lean#L12) · [第 8 条 · 义务](行为规范005.lean#L20) · [第 9 条 · 条件义务](条文补录402.lean#L1666) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 11 条 · 分项义务](条文补录302.lean#L1812) · [第 12 条 · 义务](行为规范005.lean#L24) · [第 13 条 · 条件下的两项禁止](条文补录602.lean#L1314) · [第 14 条 · 并列分句核对义务与禁止](条文补录16501.lean#L66) · [第 15 条 · 鼓励事项](条文补录1502.lean#L572) · [第 16 条 · 义务](行为规范005.lean#L28) · [第 17 条 · 义务](行为规范005.lean#L32) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L1708) · [第 19 条 · 条件下的义务与禁止](条文补录602.lean#L1327) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L443) · [第 21 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L411) · [第 22 条 · 履行时间限定核对](条文补录6201.lean#L122) · [第 23 条 · 义务](行为规范005.lean#L36) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L262) · [第 25 条 · 阶段义务](条文补录501.lean#L1458) · [第 26 条 · 义务](行为规范005.lean#L40) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1415) · [第 28 条 · 鼓励事项](条文补录1502.lean#L586) · [第 29 条 · 规定要求核对](条文补录1401.lean#L1456) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 31 条 · 义务](行为规范005.lean#L44) · [第 32 条 · 义务](行为规范005.lean#L48) · [第 33 条 · 清单义务适用](条文补录2001.lean#L335) · [第 34 条 · 分项义务](条文补录302.lean#L1834) · [第 35 条 · 清单义务适用](条文补录2001.lean#L349) · [第 36 条 · 分项义务](条文补录302.lean#L1855) · [第 37 条 · 义务](行为规范005.lean#L52) · [第 38 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 39 条 · 义务](行为规范005.lean#L56) · [第 40 条 · 义务](行为规范005.lean#L60) · [第 41 条 · 并列行为核对](条文补录2301.lean#L1342) · [第 42 条 · 义务](行为规范005.lean#L64) · [第 43 条 · 义务](行为规范005.lean#L68) · [第 44 条 · 义务](行为规范005.lean#L72) · [第 45 条 · 统筹职责核对](条文补录2801.lean#L1209) · [第 46 条 · 义务](行为规范005.lean#L76) · [第 47 条 · 地方治理明确措施的记录](条文补录21101.lean#L829) · [第 48 条 · 先义务后禁止分句核对](条文补录4901.lean#L216) · [第 49 条 · 义务](行为规范005.lean#L80) · [第 50 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 51 条 · 日数余量](条文补录004.lean#L1366) · [第 52 条 · 并列三项任务](条文补录1102.lean#L637) · [第 53 条 · 义务](行为规范005.lean#L84) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 55 条 · 限期指令核对](条文补录2601.lean#L474) · [第 56 条 · 罚款区间](条文补录004.lean#L1379) · [第 57 条 · 罚款区间](条文补录004.lean#L1392) · [第 58 条 · 罚款区间](条文补录004.lean#L1405) · [第 59 条 · 罚款区间](数值规则.lean#L1661) · [第 60 条 · 罚款区间](条文补录004.lean#L1421) · [第 61 条 · 罚款区间](条文补录004.lean#L1434) · [第 62 条 · 刑事责任分支](条文补录1002.lean#L572) · [第 63 条 · 排除适用与事项核对](条文补录8501.lean#L375) · [第 64 条 · 何时开始施行](条文补录004.lean#L1450) |
| [天津市野生动物保护条例](原文/天津市野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L626) · [第 4 条 · 义务](行为规范005.lean#L91) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 6 条 · 并列两项任务](条文补录1102.lean#L650) · [第 7 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L538) · [第 8 条 · 义务](行为规范005.lean#L95) · [第 9 条 · 并列义务](条文补录402.lean#L1679) · [第 10 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L61) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L1362) · [第 12 条 · 组织实施主体](条文补录2201.lean#L1416) · [第 13 条 · 义务](行为规范005.lean#L99) · [第 14 条 · 可选办理方式](条文补录3101.lean#L1328) · [第 15 条 · 义务](行为规范005.lean#L103) · [第 16 条 · 禁止](行为规范005.lean#L107) · [第 17 条 · 义务](行为规范005.lean#L111) · [第 18 条 · 及时办理](条文补录1202.lean#L975) · [第 19 条 · 分句条件义务](条文补录602.lean#L1340) · [第 20 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 21 条 · 义务](行为规范005.lean#L115) · [第 22 条 · 义务](行为规范005.lean#L119) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L536) · [第 24 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L1353) · [第 26 条 · 阶段义务](条文补录501.lean#L1471) · [第 27 条 · 条件义务](条文补录402.lean#L1692) · [第 28 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L659) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L1377) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L677) · [第 32 条 · 义务](行为规范005.lean#L123) · [第 33 条 · 义务](行为规范005.lean#L127) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1893) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L1724) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L585) · [第 37 条 · 倍数罚款](条文补录101.lean#L2050) · [第 38 条 · 罚款区间](数值规则.lean#L1674) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L598) · [第 40 条 · 条内完整释义与用语一致性](条文补录19401.lean#L166) · [第 41 条 · 何时开始施行](条文补录004.lean#L1463) |
| [天津市长城保护条例](原文/天津市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1991) · [第 2 条 · 地域和事项](条文补录302.lean#L1878) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L641) · [第 4 条 · 义务](行为规范005.lean#L134) · [第 5 条 · 直接负责事项](条文补录801.lean#L1841) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L1399) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L848) · [第 8 条 · 工作措施与目标分列核对](条文补录10402.lean#L31) · [第 9 条 · 鼓励事项](条文补录1502.lean#L600) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L417) · [第 11 条 · 义务](行为规范005.lean#L138) · [第 12 条 · 义务](行为规范005.lean#L142) · [第 13 条 · 义务](行为规范005.lean#L146) · [第 14 条 · 义务](行为规范005.lean#L150) · [第 15 条 · 分句条件义务](条文补录602.lean#L1366) · [第 16 条 · 加强工作](条文补录1701.lean#L1325) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L236) · [第 18 条 · 义务](行为规范005.lean#L154) · [第 19 条 · 义务](行为规范005.lean#L158) · [第 20 条 · 条件下的义务与禁止](条文补录602.lean#L1379) · [第 21 条 · 听取职责核对](条文补录2801.lean#L1222) · [第 22 条 · 义务](行为规范005.lean#L162) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L334) · [第 24 条 · 阶段义务](条文补录501.lean#L1484) · [第 25 条 · 办理程度核对](条文补录2501.lean#L1274) · [第 26 条 · 义务](行为规范005.lean#L166) · [第 27 条 · 鼓励事项](条文补录1502.lean#L614) · [第 28 条 · 工作措施与目标分列核对](条文补录10402.lean#L50) · [第 29 条 · 政策表述与事项](条文补录1902.lean#L1413) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L1427) · [第 31 条 · 义务](行为规范005.lean#L170) · [第 32 条 · 义务](行为规范005.lean#L174) · [第 33 条 · 主体权利行使](条文补录902.lean#L25) · [第 34 条 · 义务](行为规范005.lean#L178) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L551) · [第 36 条 · 何时开始施行](条文补录004.lean#L1476) |
| [天津市防洪抗旱条例](原文/天津市防洪抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域和事项](条文补录302.lean#L1896) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L656) · [第 4 条 · 义务](行为规范005.lean#L185) · [第 5 条 · 职责分工事项](条文补录801.lean#L1856) · [第 6 条 · 层级履行核对](条文补录4701.lean#L763) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 8 条 · 规划方案核对](条文补录1401.lean#L1469) · [第 9 条 · 规划方案核对](条文补录1401.lean#L1482) · [第 10 条 · 明确事项核对](条文补录3001.lean#L298) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L988) · [第 12 条 · 义务](行为规范005.lean#L189) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L246) · [第 14 条 · 义务](行为规范005.lean#L193) · [第 15 条 · 鼓励事项](条文补录1502.lean#L628) · [第 16 条 · 义务](行为规范005.lean#L197) · [第 17 条 · 本地机关的归属和特定职务](条文补录31401.lean#L153) · [第 18 条 · 决定审批主体](条文补录2201.lean#L1429) · [第 19 条 · 条件许可行为](条文补录902.lean#L38) · [第 20 条 · 义务](行为规范005.lean#L201) · [第 21 条 · 义务](行为规范005.lean#L205) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1772) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L1272) · [第 24 条 · 义务](行为规范005.lean#L209) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 26 条 · 阶段义务](条文补录501.lean#L1497) · [第 27 条 · 通知告知要求](条文补录2401.lean#L557) · [第 28 条 · 条件义务](条文补录402.lean#L1705) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1740) · [第 30 条 · 义务](行为规范005.lean#L213) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L1179) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L930) · [第 33 条 · 制定编制主体](条文补录2201.lean#L1442) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L487) · [第 35 条 · 及时办理](条文补录1202.lean#L1001) · [第 36 条 · 各级职责](条文补录702.lean#L14) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L912) · [第 38 条 · 义务](行为规范005.lean#L217) · [第 39 条 · 义务](行为规范005.lean#L221) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L1433) · [第 41 条 · 义务](行为规范005.lean#L225) · [第 42 条 · 罚款区间](条文补录004.lean#L1489) · [第 43 条 · 罚款区间](数值规则.lean#L1687) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L861) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L695) · [第 46 条 · 何时开始施行](条文补录14205.lean#L797) |
| [天津市非物质文化遗产保护条例](原文/天津市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2006) · [第 2 条 · 地域和事项](条文补录302.lean#L1931) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L1077) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L1886) · [第 6 条 · 工作措施与目标分列核对](条文补录10402.lean#L69) · [第 7 条 · 主体许可行为](条文补录902.lean#L103) · [第 8 条 · 日数余量](条文补录004.lean#L1502) · [第 9 条 · 日数余量](条文补录004.lean#L1517) · [第 10 条 · 禁止行为](条文补录004.lean#L1531) · [第 11 条 · 分句条件义务](条文补录602.lean#L1405) · [第 12 条 · 工作措施与目标分列核对](条文补录10402.lean#L88) · [第 13 条 · 全部条件](条文补录004.lean#L1547) · [第 14 条 · 条件下的两项义务](条文补录602.lean#L1418) · [第 15 条 · 义务](行为规范005.lean#L232) · [第 16 条 · 并列原则核对](条文补录1401.lean#L1521) · [第 17 条 · 义务](行为规范005.lean#L236) · [第 18 条 · 期限余量](数值规则.lean#L1700) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L1431) · [第 20 条 · 清单义务适用](条文补录2001.lean#L363) · [第 21 条 · 清单义务适用](条文补录2001.lean#L377) · [第 22 条 · 公示公开要求](条文补录2401.lean#L570) · [第 23 条 · 清单义务适用](条文补录2001.lean#L391) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L233) · [第 25 条 · 义务](行为规范005.lean#L240) · [第 26 条 · 义务](行为规范005.lean#L244) · [第 27 条 · 条件义务](条文补录402.lean#L1770) · [第 28 条 · 政策表述与事项](条文补录1902.lean#L1469) · [第 29 条 · 并列两项任务](条文补录1102.lean#L676) · [第 30 条 · 义务](行为规范005.lean#L248) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L909) · [第 32 条 · 义务](行为规范005.lean#L252) · [第 33 条 · 明示途径核对](条文补录2701.lean#L922) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L1483) · [第 35 条 · 义务](行为规范005.lean#L256) · [第 36 条 · 工作措施与目标分列核对](条文补录10402.lean#L107) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L673) · [第 38 条 · 义务](行为规范005.lean#L260) · [第 39 条 · 义务](行为规范005.lean#L264) · [第 40 条 · 义务](行为规范005.lean#L268) · [第 41 条 · 义务](行为规范005.lean#L272) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L1497) · [第 43 条 · 鼓励事项](条文补录1502.lean#L642) · [第 44 条 · 义务](行为规范005.lean#L276) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L180) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L637) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 50 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L555) · [第 51 条 · 何时开始施行](条文补录14205.lean#L811) |
| [天津市预防未成年人犯罪条例](原文/天津市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2036) · [第 2 条 · 协同原则与两端核对](条文补录7701.lean#L116) · [第 3 条 · 普遍禁止](条文补录702.lean#L40) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L867) · [第 5 条 · 分项义务](条文补录302.lean#L1947) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L1227) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L929) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15602.lean#L12) · [第 9 条 · 规定要求核对](条文补录1401.lean#L1534) · [第 10 条 · 同一事项的两项地方行动记录](条文补录15602.lean#L31) · [第 11 条 · 明确转引的办理依据及事项](条文补录21601.lean#L122) · [第 12 条 · 结合情形核对](条文补录2701.lean#L948) · [第 13 条 · 直接禁止行为](条文补录14827.lean#L39) · [第 14 条 · 义务](行为规范005.lean#L318) · [第 15 条 · 并列两项任务](条文补录1102.lean#L689) · [第 16 条 · 义务](行为规范005.lean#L322) · [第 17 条 · 年满周岁](条文补录101.lean#L2075) · [第 18 条 · 并列行为核对](条文补录2301.lean#L1384) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L831) · [第 20 条 · 村居委员会职责](条文补录702.lean#L53) · [第 21 条 · 工作措施与目标分列核对](条文补录10402.lean#L126) · [第 22 条 · 政策表述与事项](条文补录1902.lean#L1511) · [第 23 条 · 义务](行为规范005.lean#L326) · [第 24 条 · 及时办理](条文补录1202.lean#L1092) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1487) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L1274) · [第 27 条 · 分句条件义务](条文补录602.lean#L1444) · [第 28 条 · 分句条件义务](条文补录602.lean#L1457) · [第 29 条 · 分句条件义务](条文补录602.lean#L1470) · [第 30 条 · 条件义务](条文补录402.lean#L1822) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L530) · [第 32 条 · 条件许可行为](条文补录902.lean#L116) · [第 33 条 · 义务](行为规范005.lean#L330) · [第 34 条 · 向字限定与同案行为核对](条文补录8101.lean#L596) · [第 35 条 · 任一情形](条文补录004.lean#L1578) · [第 36 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L606) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L1286) · [第 38 条 · 义务](行为规范005.lean#L334) · [第 39 条 · 义务](行为规范005.lean#L338) · [第 40 条 · 前件合读与禁止行为](条文补录15302.lean#L1505) · [第 41 条 · 条件许可行为](条文补录902.lean#L129) · [第 42 条 · 遵照依据核对](条文补录14805.lean#L25) · [第 43 条 · 适用语境与选择办理](条文补录13801.lean#L946) · [第 44 条 · 条件义务](条文补录403.lean#L15) · [第 45 条 · 义务中的两项关联记录](条文补录14811.lean#L12) · [第 46 条 · 年满周岁](条文补录101.lean#L2086) · [第 47 条 · 加强工作力度核对](条文补录2801.lean#L1287) · [第 48 条 · 单独分句中的履行义务](条文补录16401.lean#L731) · [第 49 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [第 50 条 · 鼓励事项](条文补录1502.lean#L670) · [第 51 条 · 前件合读与禁止行为](条文补录15302.lean#L1523) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L194) · [第 53 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L156) · [第 54 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 55 条 · 责令事项及前提核对](条文补录14808.lean#L65) · [第 56 条 · 何时开始施行](条文补录004.lean#L1595) |
| [天津港口条例](原文/天津港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2081) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L403) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1380) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L1539) · [第 5 条 · 义务](行为规范005.lean#L424) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L490) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L1664) · [第 8 条 · 条件义务](条文补录403.lean#L132) · [第 9 条 · 规划方案核对](条文补录1401.lean#L1573) · [第 10 条 · 明示途径核对](条文补录2701.lean#L974) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L300) · [第 12 条 · 并列六项任务](条文补录1102.lean#L741) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L1553) · [第 14 条 · 条件义务](条文补录403.lean#L145) · [第 15 条 · 规定要求核对](条文补录1401.lean#L1586) · [第 16 条 · 政策表述与事项](条文补录1902.lean#L1567) · [第 17 条 · 分句条件禁止](条文补录602.lean#L1548) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1677) · [第 19 条 · 组织实施主体](条文补录2201.lean#L1468) · [第 20 条 · 义务](行为规范005.lean#L428) · [第 21 条 · 统筹职责核对](条文补录2801.lean#L1326) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 23 条 · 并列三项任务](条文补录1102.lean#L754) · [第 24 条 · 明示途径核对](条文补录2701.lean#L987) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L857) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L858) · [第 27 条 · 配合职责核对](条文补录2801.lean#L1339) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L761) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L1275) · [第 30 条 · 义务](行为规范005.lean#L432) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15602.lean#L50) · [第 32 条 · 规划方案核对](条文补录1401.lean#L1599) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L1577) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L689) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L246) · [第 36 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L135) · [第 37 条 · 何时开始施行](条文补录004.lean#L1757) |
| [天津市人民代表大会关于农作物秸秆综合利用和露天禁烧的决定](原文/天津市人民代表大会关于农作物秸秆综合利用和露天禁烧的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec87f72c41) | 待核 | [原文第 26 行](原文/天津市人民代表大会关于农作物秸秆综合利用和露天禁烧的决定.md?plain=1#L26) · [节选 · 落入露天焚烧禁令](条文节选.lean#L8) |
| [天津市人民代表大会常务委员会关于促进和保障新时代滨海新区高质量发展的决定](原文/天津市人民代表大会常务委员会关于促进和保障新时代滨海新区高质量发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e4030af4e0247) | 待核 | [原文第 41 行](原文/天津市人民代表大会常务委员会关于促进和保障新时代滨海新区高质量发展的决定.md?plain=1#L41) · [节选 · 行为要求](条文节选.lean#L30) |
| [天津市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定](原文/天津市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c662bda7702ae) | 待核 | [原文第 37 行](原文/天津市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定.md?plain=1#L37) · [节选 · 行为要求](条文节选.lean#L55) |
| [天津市人民代表大会常务委员会关于天津市应税大气污染物和水污染物具体适用环境保护税税额的决定](原文/天津市人民代表大会常务委员会关于天津市应税大气污染物和水污染物具体适用环境保护税税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827201c69d0) | 待核 | [原文第 30 行](原文/天津市人民代表大会常务委员会关于天津市应税大气污染物和水污染物具体适用环境保护税税额的决定.md?plain=1#L30) · [节选 · 应税大气污染物单位税额](条文节选.lean#L80) |
| [天津市人民代表大会常务委员会关于天津市耕地占用税具体适用税额的决定](原文/天津市人民代表大会常务委员会关于天津市耕地占用税具体适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b7e951b6925ec) | 待核 | [原文第 32 行](原文/天津市人民代表大会常务委员会关于天津市耕地占用税具体适用税额的决定.md?plain=1#L32) · [节选 · 所列五区占用耕地单位税额](条文节选.lean#L99) |
| [天津市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/天津市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c6033c6d32fa) | 待核 | [原文第 29 行](原文/天津市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md?plain=1#L29) · [节选 · 原机关继续承担职责](条文节选.lean#L118) |
| [天津市人民代表大会常务委员会关于鼓励促进改革创新的决定](原文/天津市人民代表大会常务委员会关于鼓励促进改革创新的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9a0a197d) | 待核 | [原文第 43 行](原文/天津市人民代表大会常务委员会关于鼓励促进改革创新的决定.md?plain=1#L43) · [节选 · 自公布之日起算](条文节选.lean#L140) |
| [天津市地方粮食储备管理条例](原文/天津市地方粮食储备管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179e933f4e26356) | 待核 | [原文第 47 行](原文/天津市地方粮食储备管理条例.md?plain=1#L47) · [节选 · 适用范围](条文节选.lean#L160) |
| [天津市实施《中华人民共和国红十字会法》办法](原文/天津市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179e945114563ff) | 待核 | [原文第 40 行](原文/天津市实施《中华人民共和国红十字会法》办法.md?plain=1#L40) · [节选 · 行为要求](条文节选.lean#L180) |
| [天津市电子出版物管理条例](原文/天津市电子出版物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c64fb70720) | 待核 | [原文第 25 行](原文/天津市电子出版物管理条例.md?plain=1#L25) · [节选 · 禁止](条文节选.lean#L205) |
| [天津市科学技术普及条例](原文/天津市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e60444d197f) | 待核 | [原文第 191 行](原文/天津市科学技术普及条例.md?plain=1#L191) · [节选 · 行为要求](条文节选.lean#L230) |
| [天津市网络虚假信息治理若干规定](原文/天津市网络虚假信息治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c5df2fc56b3) | 待核 | [原文第 26 行](原文/天津市网络虚假信息治理若干规定.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L255) |
| [天津市街道办事处条例](原文/天津市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1d225402c9) | 待核 | [原文第 177 行](原文/天津市街道办事处条例.md?plain=1#L177) · [节选 · 行为要求](条文节选.lean#L275) |
| [天津市防震减灾条例](原文/天津市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017530a559fc08f6) | 待核 | [原文第 21 行](原文/天津市防震减灾条例.md?plain=1#L21) · [节选 · 适用范围](条文节选.lean#L300) |
| [天津港保税区条例](原文/天津港保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb12a99a75b34) | 待核 | [原文第 70 行](原文/天津港保税区条例.md?plain=1#L70) · [节选 · 行为要求](条文节选.lean#L320) |
| [天津经济技术开发区条例](原文/天津经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb135ceba5d3e) | 待核 | [原文第 48 行](原文/天津经济技术开发区条例.md?plain=1#L48) · [节选 · 开发区建设目标中的四项](条文节选.lean#L345) |
