# 安庆市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **569 条**，1 件条数待核。已开始 16 件，含 481 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [安庆市乡村民宿促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36)

索引公布日 2024-01-09，施行日 2024-05-01。

> 第二十一条　乡村民宿经营者应当严格落实污水处理措施，未经处理或者处理不达标的污水不得直排水体环境。

[第 21 条 · 污水直排限制 · 查看 Lean 形式化](安庆市乡村民宿促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污水直排限制。未经处理或处理不达标的污水不得直排水体环境 -/
def homestayDischargeRestrictionMet (directDischarge treated meetsStandards : Bool) : Bool :=
  !directDischarge || (treated && meetsStandards)

theorem directDischargeRequiresTreatmentAndCompliance
    (treated meetsStandards : Bool)
    (compliant : homestayDischargeRestrictionMet true treated meetsStandards = true) :
    treated = true ∧ meetsStandards = true := by
  simpa [homestayDischargeRestrictionMet] using compliant

example : homestayDischargeRestrictionMet true true true = true := by decide
example : homestayDischargeRestrictionMet true true false = false := by decide
```

</details>

### [安庆市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce)

索引公布日 2024-12-13，施行日 2024-12-13。

> 第二十条　推行工程建设项目联合审批、多图一审、联合验收。完善工程建设项目审批管理系统，实现信息一次填报、材料一次上传、相关评审意见和审批结果即时推送。
> 在依法设立的开发区、新区和其他有条件的区域，按照国家和省有关规定推行区域评估，组织对一定区域内压覆重要矿产资源、地质灾害危险性评估、地震安全性评价等事项进行统一评估。已实行区域统一评估的，不再对区域内的市场主体单独提出评估要求，区域评估费用不得由市场主体承担。

[第 20 条 · 第二款 · 查看 Lean 形式化](安庆市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。已实行区域统一评估的事项，不得要求区域内市场主体单独评估，也不得令其承担区域评估费用。 -/
def regionalAssessmentViolation (uniformAssessment inRegionMarketActor individualAssessment chargesRegionalCost : Bool) : Bool :=
  uniformAssessment && inRegionMarketActor && (individualAssessment || chargesRegionalCost)

theorem uniformAssessmentRulesOutIndividualBurden (individualAssessment chargesRegionalCost : Bool)
    (compliant : regionalAssessmentViolation true true individualAssessment chargesRegionalCost = false) :
    individualAssessment = false ∧ chargesRegionalCost = false := by
  cases individualAssessment <;> cases chargesRegionalCost <;>
    simp_all [regionalAssessmentViolation]

example : regionalAssessmentViolation true true false true = true := by decide
example : regionalAssessmentViolation false true true false = false := by decide
```

</details>

> 第二十七条　全面推行证明事项和涉企经营许可事项告知承诺制度。未纳入证明事项清单以及已经录入政务共享信息系统的证明事项，不得要求市场主体提供。
> 建立政务服务事项容缺受理制度，制定实行容缺受理的事项清单，明确政务服务事项的主要申报材料和次要申报材料，并向社会公布。

[第 27 条 · 第一款 · 查看 Lean 形式化](安庆市优化营商环境条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。未纳入证明事项清单或已录入政务共享信息系统的证明事项，不得要求市场主体提供。 -/
def proofRequestViolation (requested listed shared : Bool) : Bool :=
  requested && (!listed || shared)

theorem requestedProofMustBeListedAndUnshared (listed shared : Bool)
    (compliant : proofRequestViolation true listed shared = false) :
    listed = true ∧ shared = false := by
  cases listed <;> cases shared <;> simp_all [proofRequestViolation]

example : proofRequestViolation true true true = true := by decide
example : proofRequestViolation true true false = false := by decide
```

</details>

### [安庆市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7)

国家库镜像公布日 2024-01-09，施行日 2024-05-01。

> 第二十三条　物业服务企业应当在物业管理区域内显著位置公开并及时更新下列事项：
> （一）物业服务企业的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
> （二）物业服务内容和标准、收费标准和方式等；
> （三）物业管理区域内车位、车库的出售和出租情况；
> （四）电梯、消防等设施设备技术服务机构名称、资质、联系方式、维护方案和应急处置方案等；
> （五）法律、法规规定应当公开的其他事项。
> 物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。业主对公示内容有异议的，物业服务企业应当及时答复，经核查确认有误的，应当及时纠正。

[第 23 条 · 物业收支公示 · 查看 Lean 形式化](安庆市住宅小区物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [安庆市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205)

索引公布日 2021-12-24，施行日 2022-06-01。

> 第九条　限养区内每户限养一只犬，盲人饲养导盲犬和肢体重残人饲养扶助犬的除外。
> 限养区内禁止个人饲养烈性犬。禁养犬的品种名录，由市公安机关会同农业农村部门确定，报市人民政府批准后向社会公布。

[第 9 条 · 第一款普通家庭限额 · 查看 Lean 形式化](安庆市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款普通家庭限额。限养区内非导盲犬或扶助犬例外情形的家庭限养一只犬 -/
def householdLimitMet
    (restrictedArea blindPersonKeepsGuideDog severelyDisabledPersonKeepsAssistanceDog : Bool)
    (dogCount : Nat) : Prop :=
  restrictedArea = true →
    blindPersonKeepsGuideDog = false →
    severelyDisabledPersonKeepsAssistanceDog = false →
    dogCount ≤ 1

theorem nonExemptHouseholdHasAtMostOneDog
    (dogCount : Nat) (compliant : householdLimitMet true false false dogCount) :
    dogCount ≤ 1 :=
  compliant rfl rfl rfl

example : householdLimitMet true false false 1 := by unfold householdLimitMet; decide
example : ¬ householdLimitMet true false false 2 := by unfold householdLimitMet; decide
```

</details>

### [安庆市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第六条　市、县级人民政府城市管理主管部门依法履行城市管理综合执法职责，集中行使城市管理行政处罚权。
> 依法已由城市管理主管部门相对集中行使行政处罚权的，有关城市管理部门应当继续行使监督管理权，协助和配合城市管理主管部门行使相对集中行政处罚权。

[第 6 条 · 第二款 · 查看 Lean 形式化](安庆市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。行政处罚权依法相对集中后，有关城市管理部门应继续监管并协助配合执法 -/
def departmentDutiesMet (lawfullyConcentrated continuesSupervision aidsEnforcement : Bool) : Bool :=
  !lawfullyConcentrated || (continuesSupervision && aidsEnforcement)

theorem concentratedPenaltyPreservesDepartmentDuties
    (continuesSupervision aidsEnforcement : Bool)
    (compliant : departmentDutiesMet true continuesSupervision aidsEnforcement = true) :
    continuesSupervision = true ∧ aidsEnforcement = true := by
  simpa [departmentDutiesMet] using compliant

example : departmentDutiesMet true true true = true := by decide
example : departmentDutiesMet true false true = false := by decide
```

</details>

### [安庆市天柱山风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第八条　经依法批准，风景名胜区管理机构可以设立综合执法机构，相对集中行使行政处罚权。
> 设在风景名胜区内的单位，除业务受上级主管部门领导外，应当服从管理机构的统一管理。

[第 8 条 · 第二款 · 查看 Lean 形式化](安庆市天柱山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。设在景区内的单位，除受上级主管部门领导的业务外，应服从管理机构统一管理 -/
def unifiedManagementSatisfied (locatedInScenicArea businessUnderSuperior followsManagement : Bool) :
    Bool :=
  !locatedInScenicArea || businessUnderSuperior || followsManagement

theorem unitMustFollowUnifiedManagement (followsManagement : Bool)
    (compliant : unifiedManagementSatisfied true false followsManagement = true) :
    followsManagement = true := by
  simpa [unifiedManagementSatisfied] using compliant

example : unifiedManagementSatisfied true true false = true := by decide
example : unifiedManagementSatisfied true false false = false := by decide
```

</details>

> 第三十条　在风景名胜区内从事经营活动的单位和个人，应当在指定地点、区域和规定的经营范围内依法经营、文明经营，接受管理机构和有关部门的管理、监督和检查，不得擅自摆摊设点、扩面经营、店外经营，不得帮助游客逃票，不得以强行拦车、驾车尾随、拉客等方式强制游客消费，不得以虚假宣传等方式误导游客消费。

[第 30 条 · 经营地点、区域和范围 · 查看 Lean 形式化](安庆市天柱山风景名胜区条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营地点、区域和范围。景区内经营应符合指定地点、区域与规定经营范围 -/
def scenicOperatingLimitsMet
    (operatesInScenicArea atDesignatedSite inDesignatedZone withinBusinessScope : Bool) : Bool :=
  !operatesInScenicArea || (atDesignatedSite && inDesignatedZone && withinBusinessScope)

theorem scenicOperatorMustRespectBusinessScope
    (atDesignatedSite inDesignatedZone withinBusinessScope : Bool)
    (compliant :
      scenicOperatingLimitsMet true atDesignatedSite inDesignatedZone withinBusinessScope = true) :
    withinBusinessScope = true := by
  cases atDesignatedSite <;> cases inDesignatedZone <;>
    simp [scenicOperatingLimitsMet] at compliant <;> assumption

example : scenicOperatingLimitsMet true true true true = true := by decide
example : scenicOperatingLimitsMet true true true false = false := by decide
```

</details>

### [安庆市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294)

索引公布日 2022-10-14，施行日 2023-01-01。

> 第二十四条　市、县（市、区）人民政府有关部门应当公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报，并将处理结果及时反馈投诉人、举报人并为投诉人、举报人保密。

[第 24 条 · 收到投诉或举报后的义务 · 查看 Lean 形式化](安庆市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到投诉或举报后的义务。有关部门应当依法及时处理不文明行为投诉、举报，及时反馈处理结果并为投诉人、举报人保密。 -/
def complaintHandlingCompliant (received timelyLawfulHandling timelyFeedback confidential : Bool) : Bool :=
  !received || (timelyLawfulHandling && timelyFeedback && confidential)

theorem handledReportRequiresFeedbackAndConfidentiality
    (timelyLawfulHandling timelyFeedback confidential : Bool)
    (compliant : complaintHandlingCompliant true timelyLawfulHandling timelyFeedback confidential = true) :
    timelyFeedback = true ∧ confidential = true := by
  cases timelyLawfulHandling <;> cases timelyFeedback <;> cases confidential <;>
    simp_all [complaintHandlingCompliant]

example : complaintHandlingCompliant true true false true = false := by decide
example : complaintHandlingCompliant true true true true = true := by decide
```

</details>

> 第三十九条　市、县（市、区）人民政府及有关部门制定文明行为促进工作相关的就业、就学、住房、医疗、社会保障等经济社会公共政策，应当符合社会文明进步要求。

[第 39 条 · 相关经济社会公共政策 · 查看 Lean 形式化](安庆市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关经济社会公共政策。适用主体制定与文明行为促进工作相关的经济社会公共政策时，政策应当符合社会文明进步要求。 -/
def policyViolation (coveredAuthority socioeconomicPolicy relatedToPromotion meetsProgressRequirements : Bool) : Bool :=
  coveredAuthority && socioeconomicPolicy && relatedToPromotion && !meetsProgressRequirements

theorem coveredInconsistentPolicyViolatesArticle (coveredAuthority socioeconomicPolicy relatedToPromotion : Bool) :
    policyViolation coveredAuthority socioeconomicPolicy relatedToPromotion false = true ↔
      coveredAuthority = true ∧ socioeconomicPolicy = true ∧ relatedToPromotion = true := by
  cases coveredAuthority <;> cases socioeconomicPolicy <;> cases relatedToPromotion <;>
    simp_all [policyViolation]

example : policyViolation true true true false = true := by decide
example : policyViolation true true false false = false := by decide
```

</details>

### [安庆市机动车船和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05)

索引公布日 2025-12-12。

> 第三十条　本条例自2026年6月5日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260605 day

theorem boundary : ¬ started 20260604 ∧ started 20260605 := by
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
| [安庆市乡村民宿促进条例](原文/安庆市乡村民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 分项义务](条文补录301.lean#L30) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 并列三项任务](条文补录1101.lean#L13) · [第 11 条 · 推动职责核对](条文补录2801.lean#L13) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 机构身份与应办事项记录](条文补录14202.lean#L10) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 支持职责核对](条文补录2801.lean#L26) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 20 条 · 义务](行为规范001.lean#L31) · [21](安庆市乡村民宿促进条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L35) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 法律法规转致](条文补录1001.lean#L13) · [第 27 条 · 任一情形](条文补录001.lean#L14) · [第 28 条 · 施行日](条文补录001.lean#L31) |
| [安庆市优化营商环境条例](原文/安庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [第 3 条 · 义务](行为规范001.lean#L42) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 15 条 · 办理程度核对](条文补录2501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L46) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [20](安庆市优化营商环境条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 25 条 · 义务](行为规范001.lean#L54) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L11) · [27](安庆市优化营商环境条例.lean#L29) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 29 条 · 推进职责核对](条文补录2801.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L58) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 33 条 · 数量下限](条文补录101.lean#L13) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 40 条 · 义务](行为规范001.lean#L62) · [第 41 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 42 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 44 条 · 法律法规转致](条文补录1001.lean#L26) · [第 45 条 · 施行日](条文补录14201.lean#L14) |
| [安庆市住宅小区物业管理条例](原文/安庆市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L84) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 清单义务适用](条文补录2001.lean#L41) · [第 8 条 · 村居委员会职责](条文补录701.lean#L40) · [第 9 条 · 清单权利适用](条文补录2001.lean#L55) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 13 条 · 分项禁止](条文补录301.lean#L100) · [第 14 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 主体许可行为](条文补录901.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 数量上限](条文补录101.lean#L24) · [第 18 条 · 日数余量](条文补录001.lean#L78) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 22 条 · 分项禁止](条文补录301.lean#L125) · [23](安庆市住宅小区物业管理条例.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L69) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 33 条 · 法律法规转致](条文补录1001.lean#L52) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 罚款区间](条文补录001.lean#L93) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 施行日](条文补录001.lean#L107) |
| [安庆市养犬管理条例](原文/安庆市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 清单义务适用](条文补录2001.lean#L83) · [第 7 条 · 明示途径核对](条文补录2701.lean#L25) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L12) · [9](安庆市养犬管理条例.lean#L11) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 12 条 · 义务](行为规范001.lean#L76) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 16 条 · 立即办理](条文补录1201.lean#L26) · [第 17 条 · 立即办理](条文补录1201.lean#L39) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L62) · [第 19 条 · 组织活动](条文补录1701.lean#L25) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 21 条 · 罚款区间](数值规则.lean#L25) · [第 22 条 · 罚款区间](条文补录001.lean#L120) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 施行日](条文补录14201.lean#L28) |
| [安庆市城市管理条例](原文/安庆市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [6](安庆市城市管理条例.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 分句条件义务](条文补录601.lean#L144) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [第 12 条 · 分句条件禁止](条文补录601.lean#L157) · [第 13 条 · 分项义务](条文补录301.lean#L149) · [第 14 条 · 分项义务](条文补录301.lean#L168) · [第 15 条 · 并列原则核对](条文补录1401.lean#L52) · [第 16 条 · 分项义务](条文补录301.lean#L190) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L210) · [第 19 条 · 分项义务](条文补录301.lean#L229) · [第 20 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 禁止](行为规范001.lean#L106) · [第 22 条 · 分项义务](条文补录301.lean#L247) · [第 23 条 · 分项义务](条文补录301.lean#L267) · [第 24 条 · 分项义务](条文补录301.lean#L287) · [第 25 条 · 分项义务](条文补录301.lean#L311) · [第 27 条 · 分项义务](条文补录301.lean#L329) · [第 28 条 · 分项禁止](条文补录301.lean#L350) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 适用语境与履行义务](条文补录14203.lean#L11) · [第 32 条 · 主体许可行为](条文补录901.lean#L25) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 义务](行为规范001.lean#L110) · [第 36 条 · 工作日数余量](条文补录001.lean#L194) · [第 37 条 · 工作日数余量](条文补录001.lean#L207) · [第 38 条 · 及时办理](条文补录1201.lean#L78) · [第 39 条 · 条件义务](条文补录401.lean#L80) · [第 40 条 · 条件许可行为](条文补录901.lean#L38) · [第 41 条 · 期限余量](数值规则.lean#L54) · [第 42 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 43 条 · 任一情形](条文补录001.lean#L224) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L241) · [第 47 条 · 罚款区间](条文补录001.lean#L254) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 49 条 · 责令事项核对](条文补录2601.lean#L12) · [第 50 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 51 条 · 罚款区间](条文补录001.lean#L268) · [第 52 条 · 罚款区间](条文补录001.lean#L281) · [第 53 条 · 罚款区间](条文补录001.lean#L295) · [第 54 条 · 罚款区间](条文补录001.lean#L308) · [第 55 条 · 罚款区间](条文补录001.lean#L321) · [第 56 条 · 罚款区间](条文补录001.lean#L335) · [第 57 条 · 罚款区间](条文补录001.lean#L348) · [第 58 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 59 条 · 施行日](条文补录14201.lean#L42) |
| [安庆市天柱山风景名胜区条例](原文/安庆市天柱山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 3 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L117) · [8](安庆市天柱山风景名胜区条例.lean#L11) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L183) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 书面方式](条文补录1201.lean#L91) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 21 条 · 禁止行为](条文补录001.lean#L362) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 规划方案核对](条文补录1401.lean#L65) · [第 24 条 · 分句条件义务](条文补录601.lean#L196) · [第 25 条 · 及时办理](条文补录1201.lean#L104) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 29 条 · 义务](行为规范001.lean#L129) · [30](安庆市天柱山风景名胜区条例.lean#L29) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 33 条 · 条件义务](条文补录401.lean#L93) · [第 34 条 · 义务](行为规范001.lean#L133) · [第 35 条 · 义务](行为规范001.lean#L137) · [第 36 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 37 条 · 规定要求核对](条文补录1401.lean#L78) · [第 38 条 · 罚款区间](条文补录001.lean#L386) · [第 39 条 · 罚款区间](数值规则.lean#L69) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 41 条 · 罚款区间](条文补录001.lean#L404) · [第 42 条 · 任一情形](条文补录001.lean#L417) · [第 43 条 · 法律法规转致](条文补录1001.lean#L117) · [第 44 条 · 施行日](条文补录14201.lean#L56) |
| [安庆市文明行为促进条例](原文/安庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L379) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 结合情形核对](条文补录2701.lean#L38) · [第 8 条 · 办理程度核对](条文补录2501.lean#L65) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L144) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 两项禁止](条文补录601.lean#L222) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 20 条 · 并列义务](条文补录401.lean#L106) · [第 21 条 · 清单义务适用](条文补录2001.lean#L111) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [24](安庆市文明行为促进条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L148) · [第 27 条 · 义务](行为规范001.lean#L152) · [第 28 条 · 义务](行为规范001.lean#L156) · [第 29 条 · 义务](行为规范001.lean#L160) · [第 30 条 · 义务](行为规范001.lean#L164) · [第 31 条 · 并列两项任务](条文补录1101.lean#L78) · [第 32 条 · 鼓励事项](条文补录1501.lean#L82) · [第 33 条 · 公示公开要求](条文补录2401.lean#L11) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 36 条 · 并列两项任务](条文补录1101.lean#L91) · [第 37 条 · 加强工作](条文补录1701.lean#L51) · [第 38 条 · 加强工作](条文补录1701.lean#L64) · [39](安庆市文明行为促进条例.lean#L29) · [第 40 条 · 任一情形](条文补录001.lean#L437) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 施行日](条文补录001.lean#L454) |
| [安庆市传统村落保护条例](原文/安庆市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L66) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 清单职责适用](条文补录2001.lean#L13) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 禁止行为](条文补录001.lean#L44) · [第 14 条 · 规划方案核对](条文补录1401.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 18 条 · 并列义务](条文补录401.lean#L28) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 27 条 · 法律法规转致](条文补录1001.lean#L39) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 29 条 · 施行日](条文补录001.lean#L65) |
| [安庆市危险化学品安全管理条例](原文/安庆市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02) | 51 | [第 5 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 8 条 · 职责分工事项](条文补录801.lean#L41) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 19 条 · 义务](行为规范001.lean#L83) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L87) · [第 25 条 · 义务](行为规范001.lean#L91) · [第 26 条 · 职责分工事项](条文补录801.lean#L56) · [第 27 条 · 禁止](行为规范001.lean#L95) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 会同办理](条文补录1201.lean#L65) · [第 32 条 · 规定要求核对](条文补录1401.lean#L39) · [第 33 条 · 两项禁止](条文补录601.lean#L118) · [第 35 条 · 分句条件义务](条文补录601.lean#L131) · [第 37 条 · 义务](行为规范001.lean#L99) · [第 40 条 · 并列义务](条文补录401.lean#L67) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 罚款区间](数值规则.lean#L41) · [第 45 条 · 罚款区间](条文补录001.lean#L137) · [第 46 条 · 罚款区间](条文补录001.lean#L150) · [第 47 条 · 罚款区间](条文补录001.lean#L165) · [第 48 条 · 罚款区间](条文补录001.lean#L181) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [安庆市无废城市建设条例](原文/安庆市无废城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 办理程度核对](条文补录2501.lean#L78) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 会同办理](条文补录1201.lean#L117) · [第 7 条 · 明示途径核对](条文补录2701.lean#L51) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 9 条 · 加强工作](条文补录1701.lean#L77) · [第 10 条 · 支持事项](条文补录1501.lean#L96) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 12 条 · 义务](行为规范001.lean#L171) · [第 13 条 · 义务](行为规范001.lean#L175) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 16 条 · 职责分工事项](条文补录801.lean#L86) · [第 17 条 · 普遍义务](条文补录701.lean#L105) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 19 条 · 义务](行为规范001.lean#L179) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 21 条 · 鼓励事项](条文补录1501.lean#L110) · [第 22 条 · 义务](行为规范001.lean#L183) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 普遍禁止](条文补录701.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L187) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 30 条 · 会同办理](条文补录1201.lean#L130) · [第 31 条 · 层级履行核对](条文补录4701.lean#L43) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 34 条 · 法律法规转致](条文补录1001.lean#L143) · [第 36 条 · 施行日](条文补录001.lean#L467) |
| [安庆市机动车船和非道路移动机械排气污染防治条例](原文/安庆市机动车船和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L411) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 7 条 · 标准规范核对](条文补录1401.lean#L91) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 层级权限核对](条文补录4701.lean#L73) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 义务](行为规范001.lean#L198) · [第 12 条 · 义务与禁止](条文补录601.lean#L235) · [第 13 条 · 并列义务](条文补录401.lean#L132) · [第 14 条 · 分项义务](条文补录301.lean#L427) · [第 15 条 · 义务](行为规范001.lean#L202) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 17 条 · 义务](行为规范001.lean#L206) · [第 18 条 · 并列义务](条文补录401.lean#L145) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 责令事项核对](条文补录2601.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L480) · [第 25 条 · 罚款区间](条文补录001.lean#L496) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 27 条 · 罚款区间](条文补录001.lean#L509) · [第 28 条 · 法律行政法规转致](条文补录1001.lean#L156) · [30](施行日期.lean#L1) |
| [安庆市燃放烟花爆竹管理条例](原文/安庆市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L445) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 指定主体作出决定的核对](条文补录13901.lean#L27) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 罚款区间](条文补录001.lean#L524) · [第 15 条 · 罚款区间](数值规则.lean#L82) · [第 16 条 · 罚款区间](条文补录001.lean#L537) · [第 17 条 · 罚款区间](条文补录001.lean#L551) · [第 21 条 · 法律法规转致](条文补录1001.lean#L169) |
| [安庆市花亭湖风景名胜区条例](原文/安庆市花亭湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 9 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L248) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 13 条 · 分句条件义务](条文补录601.lean#L261) · [第 14 条 · 义务](行为规范001.lean#L217) · [第 15 条 · 协调关系核对](条文补录2701.lean#L64) · [第 16 条 · 规定要求核对](条文补录1401.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L221) · [第 18 条 · 义务](行为规范001.lean#L225) · [第 19 条 · 及时办理](条文补录1201.lean#L156) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 24 条 · 义务](行为规范001.lean#L229) · [第 25 条 · 义务](行为规范001.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L237) · [第 27 条 · 义务](行为规范001.lean#L241) · [第 28 条 · 制定编制主体](条文补录2201.lean#L25) · [第 29 条 · 义务](行为规范001.lean#L245) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 31 条 · 义务](行为规范001.lean#L249) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 33 条 · 禁止行为](条文补录001.lean#L564) · [第 34 条 · 办理管理主体](条文补录2201.lean#L38) · [第 35 条 · 规定要求核对](条文补录1401.lean#L117) · [第 36 条 · 罚款区间](条文补录001.lean#L580) · [第 37 条 · 罚款区间](数值规则.lean#L95) · [第 38 条 · 罚款区间](条文补录001.lean#L600) · [第 39 条 · 罚款区间](条文补录001.lean#L613) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 41 条 · 日数余量](条文补录001.lean#L626) · [第 42 条 · 法律法规转致](条文补录1001.lean#L182) · [第 43 条 · 施行日](条文补录14401.lean#L14) |
| [安庆市菱湖风景区条例](原文/安庆市菱湖风景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 7 条 · 条件义务](条文补录401.lean#L158) · [第 8 条 · 义务](行为规范001.lean#L256) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L260) · [第 12 条 · 禁止行为](条文补录001.lean#L639) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 14 条 · 协调关系核对](条文补录2701.lean#L77) · [第 15 条 · 规定要求核对](条文补录1401.lean#L130) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 18 条 · 义务](行为规范001.lean#L264) · [第 19 条 · 义务](行为规范001.lean#L268) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 并列时效核对](条文补录2301.lean#L40) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 24 条 · 义务](行为规范001.lean#L272) · [第 25 条 · 义务](行为规范001.lean#L276) · [第 27 条 · 罚款区间](数值规则.lean#L108) · [第 28 条 · 罚款区间](条文补录001.lean#L661) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 31 条 · 法律法规转致](条文补录1001.lean#L208) · [第 32 条 · 施行日](条文补录14201.lean#L70) |
| [安庆市长江江豚保护条例](原文/安庆市长江江豚保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L461) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 8 条 · 义务](行为规范001.lean#L287) · [第 9 条 · 清单义务适用](条文补录2001.lean#L125) · [第 10 条 · 义务](行为规范001.lean#L291) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 21 条 · 任一情形](条文补录001.lean#L675) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) |
| [安庆市黄梅戏保护传承条例](原文/安庆市黄梅戏保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L477) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 12 条 · 支持事项](条文补录1501.lean#L166) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 19 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 20 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L24) · [第 22 条 · 施行日](条文补录14401.lean#L28) |
| [安庆市实施林长制条例](原文/安庆市实施林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4113b51b15a5) | 待核 | — |
