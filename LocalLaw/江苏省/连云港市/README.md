# 连云港市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,091 / 1,091 个可计条号，其中 1,067 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [连云港市东海水晶产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第十二条　市、东海县人民政府及其有关部门应当培育和支持水晶企业发展，支持有条件的水晶企业通过兼并重组、拓展新兴业务、上市等方式提升综合实力，培育东海水晶产业领军企业。
> 支持发展东海水晶产业总部经济，鼓励国内外水晶企业在东海县建立生产基地、研发中心等机构。

[第 12 条 · 第一款列举的企业提升方式 · 查看 Lean 形式化](连云港市东海水晶产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款列举的企业提升方式。市、东海县人民政府及有关部门支持有条件的水晶企业借助兼并重组、拓展新兴业务或上市提升综合实力 -/
def listedEnterpriseSupport (crystalEnterprise qualified merger newBusiness listing : Bool) : Bool :=
  crystalEnterprise && qualified && (merger || newBusiness || listing)

theorem allRoutesStillRequireConditions (qualified : Bool) :
    listedEnterpriseSupport true qualified true true true = qualified := by
  cases qualified <;> rfl

example : listedEnterpriseSupport true true false false true = true := by decide
example : listedEnterpriseSupport true false true true true = false := by decide
example : listedEnterpriseSupport false true false true false = false := by decide
```

</details>

> 第三十三条　市、东海县人民政府及其有关部门应当支持东海水晶产业研发设计、概念验证、孵化、中试服务、检验检测等共性技术平台建设，汇聚行业数据资源，推广共性应用场景。
> 鼓励境内外高等学校、科研机构、企业和个人在东海县设立水晶领域合作研发平台，建设重点实验室、工程（技术）研究中心、企业技术中心等科创平台，推进水晶产业技术创新以及应用转化平台融合发展。

[第 33 条 · 第二款列举主体设立合作研发平台 · 查看 Lean 形式化](连云港市东海水晶产业发展促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列举主体设立合作研发平台。境内外高等学校、科研机构、企业和个人在东海县设立水晶领域合作研发平台，属于该款列明的鼓励事项 -/
def encouragedResearchPlatform (school researchInstitution enterprise individual
    inDonghai crystalField collaborativeResearch : Bool) : Bool :=
  (school || researchInstitution || enterprise || individual) &&
    inDonghai && crystalField && collaborativeResearch

theorem enterprisePlatformRequiresCrystalResearch
    (school researchInstitution individual crystalField collaborativeResearch : Bool) :
    encouragedResearchPlatform school researchInstitution true individual true crystalField collaborativeResearch =
      (crystalField && collaborativeResearch) := by
  cases school <;> cases researchInstitution <;> rfl

example : encouragedResearchPlatform false true false false true true true = true := by decide
example : encouragedResearchPlatform false true false false false true true = false := by decide
example : encouragedResearchPlatform false false true false true true false = false := by decide
```

</details>

### [连云港市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c)

索引公布日 2019-12-10，施行日 2020-01-01。

> 第十六条　实行生活垃圾分类管理的区域，单位和个人应当按照分类管理的规定将生活垃圾投放在相应的垃圾收集设施内，不得乱倒、乱放。
> 废弃含汞荧光灯、铅酸蓄电池、含汞温度计、电子类产品等有毒有害垃圾应当单独收集，运送至相关废物处理中心或者按有关规定处理。

[第 16 条 · 有毒有害垃圾的收集处理 · 查看 Lean 形式化](连云港市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有毒有害垃圾的收集处理。要求单独收集，再运送至相关废物处理中心或者按有关规定处理 -/
def hazardousWasteRequirementsMet
    (separatelyCollected deliveredToCenter otherwiseHandledAsPrescribed : Bool) : Bool :=
  separatelyCollected && (deliveredToCenter || otherwiseHandledAsPrescribed)

theorem deliveryWithoutSeparateCollectionFails :
    hazardousWasteRequirementsMet false true false = false := by decide

example : hazardousWasteRequirementsMet true true false = true := by decide
example : hazardousWasteRequirementsMet true false true = true := by decide
example : hazardousWasteRequirementsMet true false false = false := by decide
```

</details>

> 第二十九条　涉农街道、开发园区的乡村清洁活动，参照本条例执行。

[第 29 条 · 涉农街道或开发园区内的乡村清洁活动 · 查看 Lean 形式化](连云港市乡村清洁条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉农街道或开发园区内的乡村清洁活动。活动属于乡村清洁且位于涉农街道或开发园区的，参照本条例执行 -/
def appliesByReference (ruralCleaning agriculturalSubdistrict developmentPark : Bool) : Bool :=
  ruralCleaning && (agriculturalSubdistrict || developmentPark)

theorem parkActivityMustBeRuralCleaning (agriculturalSubdistrict : Bool) :
    appliesByReference false agriculturalSubdistrict true = false := rfl

example : appliesByReference true false true = true := by decide
example : appliesByReference true true false = true := by decide
example : appliesByReference true false false = false := by decide
```

</details>

### [连云港市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e)

索引公布日 2025-03-28，施行日 2025-04-01。

> 第二十八条　推进电子证照、电子印章、电子签名、电子档案和“苏服码”在政务服务审批、行政执法、社会化服务等方面的应用。
> 市、县（区）人民政府及其有关部门核发的电子证照类资料应当向电子证照库实时全面归集，法律、法规另有规定的除外。
> 电子证照与纸质证照、电子档案与纸质档案具有同等法律效力，法律、行政法规另有规定的除外。
> 推进电子印章在政务服务等领域的应用，鼓励市场主体和社会组织在经济和社会活动中使用电子印章。

[第 28 条 · 电子证照实时全面归集 · 查看 Lean 形式化](连云港市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子证照实时全面归集。本市市、县（区）政府或其有关部门核发的电子证照类资料，原则上实时全面归集，法律、法规另有规定的除外。 -/
def CollectionRequired (cityIssuer districtOrCountyIssuer relatedDepartmentIssuer
    electronicCredentialMaterial legalException : Bool) : Bool :=
  (cityIssuer || districtOrCountyIssuer || relatedDepartmentIssuer) &&
    electronicCredentialMaterial && !legalException

theorem collection_iff_qualifying_issuer_without_exception
    (cityIssuer districtOrCountyIssuer relatedDepartmentIssuer
      electronicCredentialMaterial legalException : Bool) :
    CollectionRequired cityIssuer districtOrCountyIssuer relatedDepartmentIssuer
        electronicCredentialMaterial legalException = true ↔
      (cityIssuer = true ∨ districtOrCountyIssuer = true ∨ relatedDepartmentIssuer = true) ∧
        electronicCredentialMaterial = true ∧ legalException = false := by
  simp [CollectionRequired, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]

example : CollectionRequired false true false true false = true := by decide
example : CollectionRequired true false false true true = false := by decide
```

</details>

> 第三十二条　在中国（江苏）自由贸易试验区连云港片区、省级以上开发园区和其他有条件的区域，市、县（区）人民政府或者相关管理机构应当按照应评尽评的原则，开展土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全、气候可行性以及环境评价等区域评估并承担评估费用。已经完成区域评估的，不再对区域内的市场主体提出单独评估要求，法律、法规另有规定的除外。

[第 32 条 · 区域评估完成后的单独评估要求 · 查看 Lean 形式化](连云港市优化营商环境条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域评估完成后的单独评估要求。区域评估完成后，区域内市场主体免于被要求单独评估，法律、法规另有规定的除外。 -/
def IndividualAssessmentExempt (regionalAssessmentComplete subjectInArea
    legalException : Bool) : Bool :=
  regionalAssessmentComplete && subjectInArea && !legalException

theorem individual_assessment_exemption_iff
    (regionalAssessmentComplete subjectInArea legalException : Bool) :
    IndividualAssessmentExempt regionalAssessmentComplete subjectInArea legalException = true ↔
      regionalAssessmentComplete = true ∧ subjectInArea = true ∧ legalException = false := by
  simp [IndividualAssessmentExempt, Bool.and_eq_true, and_assoc]

example : IndividualAssessmentExempt true true false = true := by decide
example : IndividualAssessmentExempt true false false = false := by decide
```

</details>

### [连云港市住宅小区装饰装修管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202401/t20240130_1191769.shtml)

2023年12月29日通过，2024年1月12日江苏省人大常委会批准。

> 第十六条　禁止在十二时至十四时、十九时至次日八时以及法定休息日、节假日、中考日、高考日在住宅小区内进行产生噪声的装饰装修活动。法律、法规另有规定的除外。
> 在其他时间进行装饰装修活动的，应当采取有效措施，避免或者减轻对周围居民造成噪声污染。

[第 16 条 · 第一款 · 查看 Lean 形式化](连云港市住宅小区装饰装修管理条例.lean#L17)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def restricted (fullDay : Bool) (minute : Nat) : Prop :=
  fullDay = true ∨ (12 * 60 ≤ minute ∧ minute < 14 * 60) ∨
    19 * 60 ≤ minute ∨ minute < 8 * 60

theorem outside_iff (fullDay : Bool) (minute : Nat) :
    ¬ restricted fullDay minute ↔
      fullDay = false ∧ ((480 ≤ minute ∧ minute < 720) ∨ (840 ≤ minute ∧ minute < 1140)) := by
  cases fullDay <;> simp [restricted] <;> omega

example : restricted false 479 ∧ ¬ restricted false 480 := by unfold restricted; decide
example : restricted false 720 ∧ ¬ restricted false 840 := by unfold restricted; decide
example : restricted false 1140 ∧ restricted true 840 := by unfold restricted; decide
```

</details>

### [连云港市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b)

索引公布日 2024-10-08，施行日 2025-04-01。

> 第三十三条　从事犬只繁殖、销售、诊疗、美容、寄养、训练、展览等经营活动的，应当符合有关法律、法规规定的条件，依法办理市场主体注册登记、防疫、检疫等有关手续。
> 销售犬只的，应当如实记录犬只的品种、数量、来源和买受人信息，告知买受人本市养犬管理的相关规定。
> 任何单位和个人不得在住宅楼、办公楼内从事犬只经营活动。
> 从事犬只经营活动的，不得干扰他人正常生活，不得影响市容环境卫生。

[第 33 条 · 犬只销售的记录和告知义务 · 查看 Lean 形式化](连云港市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只销售的记录和告知义务。销售者应如实记录犬只品种、数量、来源和买受人信息，并告知本市养犬管理相关规定。 -/
def dogSaleRecordsAndNoticeMet (selling truthfulBreed truthfulCount truthfulSource
    truthfulBuyer notified : Bool) : Bool :=
  !selling || (truthfulBreed && truthfulCount && truthfulSource && truthfulBuyer && notified)

theorem dogSaleRequiresSourceRecord :
    dogSaleRecordsAndNoticeMet true true true false true true = false := rfl

example : dogSaleRecordsAndNoticeMet true true true true true true = true := rfl
example : dogSaleRecordsAndNoticeMet true true true true true false = false := rfl
```

</details>

> 第四十四条　违反本条例规定，养犬人一年内受到三次罚款以上行政处罚的，由公安机关吊销养犬登记证。

[第 44 条 · 一年内受到罚款以上行政处罚达到吊销门槛 · 查看 Lean 形式化](连云港市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一年内受到罚款以上行政处罚达到吊销门槛。在养犬人违反本条例的范围内，统计一年内罚款及更重的行政处罚次数，达到三次即满足公安机关吊销养犬登记证的条件。 -/
def dogRegistrationRevocationRequired (finesWithinYear higherPenaltiesWithinYear : Nat) : Bool :=
  decide (3 ≤ finesWithinYear + higherPenaltiesWithinYear)

theorem twoFinesAndOneHigherPenaltyReachThreshold :
    dogRegistrationRevocationRequired 2 1 = true := by decide

example : dogRegistrationRevocationRequired 3 0 = true := by decide
example : dogRegistrationRevocationRequired 1 1 = false := by decide
```

</details>

### [连云港市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279)

索引公布日 2020-12-10，施行日 2021-02-01。

> 第二十二条　对于重点独居老年人，所在社区或者政府购买服务的中标养老服务组织应当无偿提供下列服务：
> 采取上门探视、电话询问或者视频通话方式对其生活状况进行定期巡访；
> 上门或者通过视频协助老年人进行生存认证；
> 提供身体健康状况远程监测服务；
> 定期提供理发、助浴、家政保洁等上门服务。

[第 22 条 · 定期巡访和生存认证两项 · 查看 Lean 形式化](连云港市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期巡访和生存认证两项。对重点独居老年人提供的两项无偿服务中，定期巡访可以采取上门、电话或视频方式，生存认证协助可以采取上门或视频方式 -/
def freeVisitAndCertificationMet
    (free regular visitingInPerson visitingByPhone visitingByVideo
      certifyingInPerson certifyingByVideo : Bool) : Bool :=
  free && regular && (visitingInPerson || visitingByPhone || visitingByVideo) &&
    (certifyingInPerson || certifyingByVideo)

theorem phoneVisitStillRequiresCertificationSupport (inPerson video : Bool) :
    freeVisitAndCertificationMet true true false true false inPerson video =
      (inPerson || video) := rfl

example : freeVisitAndCertificationMet true true false true false false true = true :=
  by decide
example : freeVisitAndCertificationMet true true false true false false false = false :=
  by decide
```

</details>

> 第二十七条　市、县（区）人民政府确定的住宅小区配套养老服务用房接收单位或者其委托的基层管理单位，应当通过公开招标、竞争性谈判等方式，将住宅小区的部分配套养老服务用房提供给中央厨房、社区食堂等经营主体使用，免收租金。中央厨房、社区食堂等经营主体应当按照招标文件或者合同约定为老年人提供优质、低价的就餐、送餐、助餐服务。

[第 27 条 · 第一句 · 查看 Lean 形式化](连云港市养老服务促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句。配套养老服务用房接收单位或者受托基层管理单位应当通过公开招标、竞争性谈判等方式向中央厨房、社区食堂等经营主体提供住宅小区的部分配套用房，并免收租金 -/
def cateringSpaceOfferCompliant
    (publicTender competitiveNegotiation otherQualifyingProcedure rentFree : Bool) :
      Bool :=
  (publicTender || competitiveNegotiation || otherQualifyingProcedure) && rentFree

theorem selectionProcedureDoesNotExcuseRent
    (tender negotiation other : Bool) :
    cateringSpaceOfferCompliant tender negotiation other false = false := by
  cases tender <;> cases negotiation <;> cases other <;> decide

example : cateringSpaceOfferCompliant false true false true = true := by decide
example : cateringSpaceOfferCompliant true false false false = false := by decide
```

</details>

### [连云港市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca)

索引公布日 2021-06-03，施行日 2021-09-01。

> 第九条　农贸市场专项规划确定的农贸市场用地不得擅自调整。
> 确需调整的，市、县（区）人民政府商务部门应当会同自然资源和规划、市场监督管理等部门，对调整的必要性、可行性组织研究，并通过举行听证会、论证会或者其他方式，听取利害关系人的意见，按照原批准程序调整规划后，报本级人民政府批准。

[第 9 条 · 农贸市场专项规划所确定用地的必要调整 · 查看 Lean 形式化](连云港市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场专项规划所确定用地的必要调整。确需调整时，商务部门应会同有关部门组织必要性和可行性研究，以听证会、论证会或其他方式听取利害关系人意见，依原批准程序调整并报本级政府批准。 -/
def marketLandAdjustmentCompliant
    (necessary jointStudy hearing consultationMeeting otherConsultation
      originalApprovalProcess approvedBySameLevelGovernment : Bool) : Bool :=
  necessary && jointStudy && (hearing || consultationMeeting || otherConsultation) &&
    originalApprovalProcess && approvedBySameLevelGovernment

theorem market_land_adjustment_allows_other_consultation (otherConsultation : Bool) :
    marketLandAdjustmentCompliant true true false false otherConsultation true true =
      otherConsultation := by
  cases otherConsultation <;> decide

example : marketLandAdjustmentCompliant true true true false false true true = true := by decide
example : marketLandAdjustmentCompliant true true true false false true false = false := by decide
```

</details>

> 第十七条　农贸市场开办者应当划出适当的经营区域，用于本地农民临时销售自产食用农产品。
> 农民在自产农产品销售区销售自产食用农产品，可以不与农贸市场开办者订立合同，但应当向开办者登记姓名、联系方式、经营的农产品种类等信息，并服从农贸市场开办者管理。

[第 17 条 · 农民在自产农产品销售区销售自产食用农产品 · 查看 Lean 形式化](连云港市农贸市场管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农民在自产农产品销售区销售自产食用农产品。农民可以免于订立合同，仍应登记姓名、联系方式、农产品种类等信息并服从市场开办者管理。 -/
def contractlessProduceSaleCompliant
    (farmer inProducerArea ownEdibleProduce nameRegistered contactRegistered
      produceTypesRegistered otherRequiredInfoRegistered followsManagement : Bool) : Bool :=
  farmer && inProducerArea && ownEdibleProduce && nameRegistered && contactRegistered &&
    produceTypesRegistered && otherRequiredInfoRegistered && followsManagement

theorem contractless_produce_sale_requires_contact (contactRegistered : Bool) :
    contractlessProduceSaleCompliant true true true true contactRegistered true true true =
      contactRegistered := by
  cases contactRegistered <;> decide

example : contractlessProduceSaleCompliant true true true true true true true true = true := by decide
example : contractlessProduceSaleCompliant true false true true true true true true = false := by decide
```

</details>

> 第十九条　农贸市场所在地发生传染病疫情的，农贸市场开办者应当按照传染病防治的有关要求及时采取限制人员流动、关闭市场、封存被污染的食用农产品以及相关设施等措施，配合卫生健康等部门做好密切接触者追踪和流行病学调查等工作。

[第 19 条 · 市场开办者承担行政响应义务的触发条件 · 查看 Lean 形式化](连云港市农贸市场管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者承担行政响应义务的触发条件。建模市场所在地发生传染病疫情时，市场开办者应按照防治有关要求及时响应并配合主管部门。 -/
inductive MarketParty where
  | operator | other

def marketResponseDuty (localOutbreak : Bool) (party : MarketParty) : Bool :=
  match party with
  | .operator => localOutbreak
  | .other => false

theorem localOutbreakTriggersOperatorDuty {party : MarketParty}
    (h : marketResponseDuty true party = true) : party = .operator := by
  cases party <;> simp_all [marketResponseDuty]
example : marketResponseDuty true .operator = true := by decide
example : marketResponseDuty false .operator = false := by decide
```

</details>

### [连云港市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b)

索引公布日 2024-04-07，施行日 2024-04-15。

> 第二十三条　重要地方性法规起草前，常务委员会或者市人民政府应当成立起草工作领导小组，加强对法规起草工作的组织领导，及时研究解决起草过程中遇到的重大问题，保证年度立法计划的顺利实施。
> 市人民政府有关部门起草的法规案中涉及两个以上部门行政管理权限或者各方面意见存在较大分歧的，市人民政府在提出法规案前应当做好协调工作。

[第 23 条 · 市人民政府有关部门起草的地方性法规案 · 查看 Lean 形式化](连云港市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府有关部门起草的地方性法规案。涉及两个以上部门行政管理权限或者各方面意见存在较大分歧的，市人民政府应在提出法规案前做好协调。 -/
def requiresGovernmentCoordination (draftedByGovernmentDepartment : Bool)
    (departmentsWithAdministrativeAuthority : Nat) (substantialDisagreement : Bool) :
    Prop :=
  draftedByGovernmentDepartment = true ∧
    (2 ≤ departmentsWithAdministrativeAuthority ∨ substantialDisagreement = true)

theorem substantial_disagreement_requires_coordination
    (departmentsWithAdministrativeAuthority : Nat) :
    requiresGovernmentCoordination true departmentsWithAdministrativeAuthority true :=
  ⟨rfl, Or.inr rfl⟩

example : requiresGovernmentCoordination true 2 false := by
  unfold requiresGovernmentCoordination
  decide
example : ¬ requiresGovernmentCoordination true 1 false := by
  unfold requiresGovernmentCoordination
  decide
```

</details>

> 第二十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 26 条 · 市人民代表大会或者其常务委员会全体会议表决未获通过的地方性法规案 · 查看 Lean 形式化](连云港市地方立法条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会或者其常务委员会全体会议表决未获通过的地方性法规案。提案人认为必须制定时，可依规定重新提出；未获市人民代表大会通过的，应当提请市人民代表大会审议决定。 -/
inductive VotingBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def resubmissionAllowed (failedAtPlenary proposerConsidersNecessary : Bool) : Bool :=
  failedAtPlenary && proposerConsidersNecessary

def resubmissionRequiresAssembly (initialBody : VotingBody)
    (failedAtPlenary proposerConsidersNecessary : Bool) : Prop :=
  resubmissionAllowed failedAtPlenary proposerConsidersNecessary = true ∧
    initialBody = .assembly

theorem assembly_rejection_routes_back_to_assembly :
    resubmissionRequiresAssembly .assembly true true :=
  ⟨rfl, rfl⟩

example : ¬ resubmissionRequiresAssembly .standingCommittee true true := by
  unfold resubmissionRequiresAssembly resubmissionAllowed
  decide
example : resubmissionAllowed true false = false := by decide
example : resubmissionAllowed true true = true := by decide
```

</details>

> 第六十条　本市制定的地方性法规、规章在本市行政区域内具有法律效力。
> 本市地方性法规的效力高于本市人民政府规章。

[第 60 条 · 市地方性法规和政府规章的位阶及辖域 · 查看 Lean 形式化](连云港市地方立法条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市地方性法规和政府规章的位阶及辖域。市地方性法规和规章在市行政区内有效，市地方性法规高于市人民政府规章 -/
def municipalRegulationPrecedence (insideMunicipalTerritory municipalLocalLegislation municipalGovernmentRule : Bool) : Bool :=
  insideMunicipalTerritory && municipalLocalLegislation && municipalGovernmentRule

theorem municipalRegulationPrecedenceBoundary :
    municipalRegulationPrecedence true true true = true ∧ municipalRegulationPrecedence true true false = false := by decide

example : municipalRegulationPrecedence true true true = true := by decide
example : municipalRegulationPrecedence true true false = false := by decide
```

</details>

### [连云港市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十六条　主要街道两侧和重点地区的临街建筑物的屋顶、阳台和窗外不得堆放、吊挂、晾晒有碍市容的物品，平台、阳台内堆放的物品不得超出护栏的高度。

[第 16 条 · 平台、阳台内堆放物的高度限制 · 查看 Lean 形式化](连云港市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台、阳台内堆放物的高度限制。在条文适用的临街建筑范围内，平台、阳台内堆放的物品不得高出护栏。 -/
def stackWithinRailing (stackHeight railingHeight : Nat) : Prop :=
  stackHeight ≤ railingHeight

theorem stackHeightBoundary (stackHeight railingHeight : Nat) :
    ¬ stackWithinRailing stackHeight railingHeight ↔ railingHeight < stackHeight := by
  exact Nat.not_le

example : stackWithinRailing 90 90 := by unfold stackWithinRailing; decide
example : ¬ stackWithinRailing 91 90 := by unfold stackWithinRailing; decide
```

</details>

> 第四十一条　饲养宠物、信鸽，投喂犬、猫等动物，应当保持环境整洁，不得影响周围环境卫生。对宠物在道路和其他公共场地产生的粪便等垃圾，饲养人应当即时清除。

[第 41 条 · 饲养人即时清除宠物垃圾 · 查看 Lean 形式化](连云港市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲养人即时清除宠物垃圾。饲养人应即时清除宠物在道路和其他公共场地产生的粪便等垃圾。 -/
inductive PetWasteLocation where
  | road
  | otherPublicPlace
  | elsewhere
  deriving DecidableEq

def immediatePetWasteCleanup (location : PetWasteLocation) (petWaste : Bool) : Bool :=
  match location with
  | .road | .otherPublicPlace => petWaste
  | .elsewhere => false

theorem publicPetWasteTrigger (location : PetWasteLocation) (petWaste : Bool) :
    immediatePetWasteCleanup location petWaste = true ↔
      petWaste = true ∧
        (location = .road ∨ location = .otherPublicPlace) := by
  cases location <;> cases petWaste <;> decide

example : immediatePetWasteCleanup .road true = true := by decide
example : immediatePetWasteCleanup .otherPublicPlace true = true := by decide
example : immediatePetWasteCleanup .elsewhere true = false := by decide
example : immediatePetWasteCleanup .road false = false := by decide
```

</details>

### [连云港市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626)

索引公布日 2022-08-05，施行日 2022-08-05。

> 第九条　公民应当遵守公共环境文明行为规范：
> （一）在图书馆、博物馆、影剧院、机场等公共场所保持衣着整洁，礼貌用语，轻声接打电话，不大声喧哗；
> （二）不随地吐痰、便溺，不在公共场所乱扔烟蒂、纸屑、包装袋等杂物，不从建筑物、车辆内向外抛掷废弃物，不损坏公共设施；
> （三）不在禁止吸烟的场所和区域内吸烟。

[第 9 条 · 公共环境文明行为中的公共场所礼仪及禁烟 · 查看 Lean 形式化](连云港市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境文明行为中的公共场所礼仪及禁烟。在公共场所保持衣着整洁、礼貌用语、轻声接打电话且不大声喧哗，在禁烟场所或区域不吸烟。 -/
def publicEnvironmentEtiquette
    (publicPlace neat polite quietCalls loudNoise smokingProhibited smoking : Bool) : Bool :=
  !(smokingProhibited && smoking) && (!publicPlace || (neat && polite && quietCalls && !loudNoise))

theorem smokingInProhibitedAreaFails (publicPlace neat polite quietCalls loudNoise : Bool) :
    publicEnvironmentEtiquette publicPlace neat polite quietCalls loudNoise true true = false := rfl

example : publicEnvironmentEtiquette true true true true false true false = true := rfl
example : publicEnvironmentEtiquette true true true true true false false = false := rfl
```

</details>

> 第十条　公民应当遵守公共秩序文明行为规范：
> （一）等候服务时自觉排队，使用电梯时先下后上，上下楼梯时靠右侧行走；
> （二）进行营销宣传、装修作业、婚丧祝寿、广场舞、健身操、露天表演等活动时产生的噪音不得影响他人的生活、学习和工作；
> （三）文明上网，不编造、发布、转发含有虚假、低级媚俗内容的信息；
> （四）文明祭扫，绿色殡葬，不在城市建成区、林区、景区焚烧或者抛撒丧葬祭奠物品。

[第 10 条 · 公共秩序文明行为中的噪声及祭扫 · 查看 Lean 形式化](连云港市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共秩序文明行为中的噪声及祭扫。相关活动产生的噪声不得影响他人的生活、学习或工作，城市建成区、林区和景区不得焚烧或抛撒丧葬祭奠物品。 -/
def publicOrderNoiseAndMemorial
    (coveredActivity affectsLife affectsStudy affectsWork restrictedArea burning scattering : Bool) : Bool :=
  !(restrictedArea && (burning || scattering)) &&
    !(coveredActivity && (affectsLife || affectsStudy || affectsWork))

theorem burningFuneralItemsInRestrictedAreaFails
    (coveredActivity affectsLife affectsStudy affectsWork scattering : Bool) :
    publicOrderNoiseAndMemorial coveredActivity affectsLife affectsStudy affectsWork true true scattering = false := rfl

example : publicOrderNoiseAndMemorial true false false false true false false = true := rfl
example : publicOrderNoiseAndMemorial true false true false false false false = false := rfl
```

</details>

> 第十三条　公民应当遵守乡村文明行为规范：
> （一）自觉保护古村落、古民居和乡村自然风貌，不破坏乡村道路和河网水系；
> 自觉保持湖泊、水库、河道、涧沟等水体干净整洁，不违规洗涤、游泳、养殖和捕捞，不违规占用海堤、河岸、道路以及其他公共空间种植养殖、打谷晒粮、储存货物、堆放杂物、乱搭乱建；
> （三）自觉参加乡村环境整治义务劳动，保持房前屋后卫生、整洁，及时清理畜禽粪便，在规定地点投放垃圾；
> （四）倡导文明乡风，不参加非法宗教和赌博活动，举办婚礼、生日宴会和建造房屋等不盲目攀比、大操大办；
> （五）文明节俭举办葬礼，不违反规定占用耕地、林地建造坟墓。

[第 13 条 · 乡村文明行为规范 · 查看 Lean 形式化](连云港市文明行为促进条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村文明行为规范。以各类合规事实表示村落风貌保护、水域及公共空间使用、环境卫生、文明乡风和文明节俭办丧。 -/
structure RuralConduct where
  protectsRuralHeritageAndLandscape : Bool
  preservesRoadsAndWaterNetworks : Bool
  keepsWaterBodiesClean : Bool
  lawfulWaterAndPublicSpaceUse : Bool
  participatesInCleanUp : Bool
  maintainsHomeSurroundings : Bool
  promptlyClearsAnimalWaste : Bool
  usesDesignatedWasteSites : Bool
  avoidsIllegalActivities : Bool
  avoidsExtravagantEventsAndConstruction : Bool
  modestFuneral : Bool
  lawfulGraveOccupancy : Bool

def ruralConductCompliant (conduct : RuralConduct) : Bool :=
  conduct.protectsRuralHeritageAndLandscape && conduct.preservesRoadsAndWaterNetworks &&
    conduct.keepsWaterBodiesClean && conduct.lawfulWaterAndPublicSpaceUse &&
    conduct.participatesInCleanUp && conduct.maintainsHomeSurroundings &&
    conduct.promptlyClearsAnimalWaste && conduct.usesDesignatedWasteSites &&
    conduct.avoidsIllegalActivities && conduct.avoidsExtravagantEventsAndConstruction &&
    conduct.modestFuneral && conduct.lawfulGraveOccupancy

theorem unlawfulGraveOccupancyDefeatsCompliance {conduct : RuralConduct}
    (h : conduct.lawfulGraveOccupancy = false) : ruralConductCompliant conduct = false := by
  simp [ruralConductCompliant, h]
example : ruralConductCompliant ⟨true,true,true,true,true,true,true,true,true,true,true,true⟩ = true := by decide
example : ruralConductCompliant ⟨true,true,true,true,true,true,true,true,true,true,true,false⟩ = false := by decide
```

</details>

### [连云港市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8)

索引公布日 2020-10-09，施行日 2021-01-01。

> 第十三条　市、县（区）人民政府及其有关部门应当在通往景区的道路设置符合国家标准的旅游指示标识。

[第 13 条 · 市、县（区）人民政府及其有关部门在通往景区的道路设置旅游指示标识 · 查看 Lean 形式化](连云港市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府及其有关部门在通往景区的道路设置旅游指示标识。适用道路须设置旅游指示标识，所设标识须符合国家标准。 -/
def satisfiesScenicSignDuty (leadsToScenicArea signInstalled meetsNationalStandard : Bool) :
    Bool :=
  !leadsToScenicArea || (signInstalled && meetsNationalStandard)

theorem scenicAccessRoadRequiresStandardSign (installed standard : Bool) :
    satisfiesScenicSignDuty true installed standard = true ↔
      installed = true ∧ standard = true := by
  simp [satisfiesScenicSignDuty, Bool.and_eq_true]

example : satisfiesScenicSignDuty true true true = true := by decide
example : satisfiesScenicSignDuty true true false = false := by decide
example : satisfiesScenicSignDuty true false true = false := by decide
```

</details>

> 第二十四条　市、县（区）人民政府应当合理利用海州古城、板浦古镇以及新浦民主路、连云老街、南城东大街等历史文化街区的历史文化资源，有序发展明清市井、民国风情、航海、渔家、盐商等文化体验旅游项目。

[第 24 条 · 市、县（区）人民政府利用历史文化街区资源发展文化体验旅游项目 · 查看 Lean 形式化](连云港市旅游促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府利用历史文化街区资源发展文化体验旅游项目。本条要求合理利用历史文化街区的历史文化资源，并有序发展文化体验旅游项目。 -/
def satisfiesHeritageTourismDuty (usesDistrictHeritage developsExperience
    reasonableUse orderlyDevelopment : Bool) : Bool :=
  !(usesDistrictHeritage && developsExperience) || (reasonableUse && orderlyDevelopment)

theorem heritageTourismRequiresReasonableUseAndOrderlyDevelopment (reasonable orderly : Bool) :
    satisfiesHeritageTourismDuty true true reasonable orderly = true ↔
      reasonable = true ∧ orderly = true := by
  simp [satisfiesHeritageTourismDuty, Bool.and_eq_true]

example : satisfiesHeritageTourismDuty true true true true = true := by decide
example : satisfiesHeritageTourismDuty true true false true = false := by decide
example : satisfiesHeritageTourismDuty true true true false = false := by decide
```

</details>

### [连云港市残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7)

索引公布日 2025-10-10，施行日 2026-01-01。

> 第十八条　市、县（区）人民政府应当根据本区域残疾儿童的数量、分布状况和残疾类别积极开展多种形式的学前特殊教育。推动特殊教育学校和有条件的儿童福利机构、残疾儿童康复机构增设学前部或者附设幼儿园。
> 幼儿园应当创造条件，接收具有接受普通教育能力的学龄前残疾儿童入学，并为其提供融合教育。

[第 18 条 · 幼儿园接收及融合教育 · 查看 Lean 形式化](连云港市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 幼儿园接收及融合教育。幼儿园应创造条件接收具有接受普通教育能力的学龄前残疾儿童，并为其提供融合教育。 -/
def inclusivePreschoolDuty (preschoolAge hasDisability canReceiveOrdinaryEducation : Bool) : Bool :=
  preschoolAge && hasDisability && canReceiveOrdinaryEducation

theorem inclusivePreschoolForEligibleChild :
    inclusivePreschoolDuty true true true = true := rfl

example : inclusivePreschoolDuty true true true = true := by decide
example : inclusivePreschoolDuty false true true = false := by decide
```

</details>

> 第三十一条　残疾人参加国际性、全国性、省级、市级残疾人文化、体育活动的集训、演出和比赛期间，所在学校应当保留其学籍，所在单位应当保障其福利待遇不变。
> 体育、人力资源和社会保障、教育、财政等行政部门和残疾人联合会应当完善残疾人运动员补贴、就学、退役、安置、就业等方面的保障措施。

[第 31 条 · 参训、演出和比赛期间的保障 · 查看 Lean 形式化](连云港市残疾人保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参训、演出和比赛期间的保障。残疾人参加国际性、全国性、省级、市级残疾人文化或体育活动的集训、演出或比赛期间，学校保留学籍，单位保障福利待遇不变。 -/
inductive DisabilityActivityLevel where
  | international
  | national
  | provincial
  | municipal
  | other

inductive DisabilityActivityPhase where
  | intensiveTraining
  | performance
  | competition
  | other

def disabilityActivityProtection (participantHasDisability disabilityCultureOrSport : Bool)
    (level : DisabilityActivityLevel) (phase : DisabilityActivityPhase) : Bool :=
  participantHasDisability && disabilityCultureOrSport &&
    (match level with
     | .other => false
     | _ => true) &&
    (match phase with
     | .other => false
     | _ => true)

theorem cityCompetitionProtection :
    disabilityActivityProtection true true .municipal .competition = true := rfl

example : disabilityActivityProtection true true .national .intensiveTraining = true := by decide
example : disabilityActivityProtection true true .municipal .other = false := by decide
```

</details>

### [连云港市河长制工作条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十一条　对巡查、举报或者其他途径发现的问题，各级河长应当按照下列规定处理：
> （一）属于自身职责范围或者应当由本级河长制责任单位处理的，应当及时处理或者协调督促相关责任单位按照职责分工处理；
> （二）按照职责应当由上一级河长或者上一级河长制责任单位处理的，提请上一级河长协调处理；
> （三）按照职责应当由下一级河长或者下一级河长制责任单位处理的，移交并督促下一级河长协调处理。
> 对河湖管理保护问题的处理，同级河长之间有职责争议或者由本级河长协调处理有困难的，应当逐级报告，由上一级河长协调解决。

[第 21 条 · 问题按职责处理及逐级协调 · 查看 Lean 形式化](连云港市河长制工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 问题按职责处理及逐级协调。对各途径发现的问题，按本级、上级、下级职责确定处理措施。同级职责争议或本级协调困难时，逐级报告，由上一级河长协调解决 -/
inductive ResponsibleLevel where
  | current | higher | lower
  deriving DecidableEq

inductive IssueHandling where
  | handlePromptlyOrCoordinate
  | requestHigherCoordination
  | transferAndUrgeLowerCoordination
  | reportThroughLevelsForHigherResolution
  deriving DecidableEq

def issueHandling (level : ResponsibleLevel) (peerDispute localCoordinationDifficult : Bool) :
    IssueHandling :=
  if peerDispute || localCoordinationDifficult then .reportThroughLevelsForHigherResolution
  else
    match level with
    | .current => .handlePromptlyOrCoordinate
    | .higher => .requestHigherCoordination
    | .lower => .transferAndUrgeLowerCoordination

theorem coordinationDifficultyRequiresReporting (level : ResponsibleLevel) (peerDispute : Bool) :
    issueHandling level peerDispute true = .reportThroughLevelsForHigherResolution := by
  simp [issueHandling]

example : issueHandling .lower false false = .transferAndUrgeLowerCoordination := by decide
example : issueHandling .current true false ≠ .handlePromptlyOrCoordinate := by decide
```

</details>

> 第二十九条　推进河长制工作与河湖生态恢复性司法的衔接，建立健全河湖生态恢复性资金管理机制，支持司法机关对河湖生态恢复性司法的运用，依法责令破坏河湖水环境的行为人履行河湖生态恢复责任。

[第 29 条 · 河湖水环境破坏行为人的恢复责任 · 查看 Lean 形式化](连云港市河长制工作条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖水环境破坏行为人的恢复责任。依法责令破坏河湖水环境的行为人履行河湖生态恢复责任 -/
def riverEcologicalRestorationOrder (actorCausedDestruction riverOrLakeWaterEnvironment lawfulOrder : Bool) : Bool :=
  actorCausedDestruction && riverOrLakeWaterEnvironment && lawfulOrder

theorem riverEcologicalRestorationOrderBoundary :
    riverEcologicalRestorationOrder true true true = true ∧ riverEcologicalRestorationOrder true true false = false := by decide

example : riverEcologicalRestorationOrder true true true = true := by decide
example : riverEcologicalRestorationOrder true true false = false := by decide
```

</details>

> 第三十九条　各级河长有下列行为之一的，由上一级河长、本级总河长进行提醒、约谈、通报；需要追究责任的，按照有关规定处理：
> （一）未按照规定巡查责任河湖的；
> （二）对发现的问题处理不及时或者督促整改不到位的；
> （三）未按照要求落实本级总河长、上一级河长交办事项的；
> （四）对河湖管理突出问题、社会公众反映的问题处理不及时或者处理不当的；
> （五）目标任务落实不到位的；
> （六）其他未按照规定履行河长职责的行为。

[第 39 条 · 河长履职监督措施的启动 · 查看 Lean 形式化](连云港市河长制工作条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长履职监督措施的启动。未按规定巡查、发现问题处理迟延或督促整改不到位等列举情形任一成立，进入上一级河长、本级总河长提醒、约谈、通报的适用范围 -/
structure RiverChiefShortcomings where
  failureToPatrolAsRequired : Bool
  delayedIssueHandling : Bool
  inadequateRemediationFollowup : Bool
  assignedMattersNotImplemented : Bool
  delayedOrImproperHandlingOfProminentOrPublicIssues : Bool
  targetsNotMet : Bool
  otherFailureToPerformDuties : Bool

def triggersChiefOversight (s : RiverChiefShortcomings) : Bool :=
  s.failureToPatrolAsRequired || s.delayedIssueHandling || s.inadequateRemediationFollowup ||
  s.assignedMattersNotImplemented || s.delayedOrImproperHandlingOfProminentOrPublicIssues ||
  s.targetsNotMet || s.otherFailureToPerformDuties

theorem delayedHandlingTriggersOversight (s : RiverChiefShortcomings)
    (h : s.delayedIssueHandling = true) : triggersChiefOversight s = true := by
  simp [triggersChiefOversight, h]

example : triggersChiefOversight ⟨false, false, true, false, false, false, false⟩ = true := by decide
example : triggersChiefOversight ⟨false, false, false, false, false, false, false⟩ = false := by decide
```

</details>

### [连云港市海岛保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221)

索引公布日 2019-08-02，施行日 2019-10-01。

> 第十八条　未经批准利用的无居民海岛，应当维持现状；禁止采石、挖海砂、采伐林木以及进行生产、建设、旅游等活动。
> 严格限制在无居民海岛采集生物和非生物样本；因教学、科学研究确需采集的，应当报经海岛所在县级以上地方人民政府海洋行政主管部门批准。
> 开发利用主体在使用或者开发利用无居民海岛的过程中，未经批准不得严重改变海岛的自然地形、地貌。

[第 18 条 · 第一款所列活动的禁止条件 · 查看 Lean 形式化](连云港市海岛保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列活动的禁止条件。无居民且未经批准利用的海岛禁止开展第一款所列活动 -/
def listedActivityProhibited (uninhabited approvedForUse listedActivity : Bool) : Bool :=
  uninhabited && !approvedForUse && listedActivity

theorem unapprovedListedActivityProhibited (approvedForUse : Bool) :
    listedActivityProhibited true approvedForUse true = !approvedForUse := by
  cases approvedForUse <;> rfl

example : listedActivityProhibited true false true = true := rfl
example : listedActivityProhibited true true true = false := rfl
example : listedActivityProhibited false false true = false := rfl
```

</details>

> 第二十条　开发利用秦山岛、竹岛等全国海岛保护规划确定的可利用无居民海岛，应当遵守无居民海岛保护和利用规划，按照批准文件或者无居民海岛使用合同的规定进行开发建设。开发利用产生的污水、废水经处理排放后，周边海域水质不得低于国家规定的水质标准。
> 在竹岛蛇类的主要栖息地、繁殖地设立腹蛇保护区，定期对蝮蛇数量和生存状况进行监测，严格保护蝮蛇栖息环境。

[第 20 条 · 第一款所涉海岛开发建设条件 · 查看 Lean 形式化](连云港市海岛保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所涉海岛开发建设条件。开发建设须遵守保护利用规划，并符合批准文件或使用合同规定 -/
def developmentConstructionConforms
    (followsProtectionUsePlan followsApproval followsUseContract : Bool) : Bool :=
  followsProtectionUsePlan && (followsApproval || followsUseContract)

theorem developmentPlanRequired (followsProtectionUsePlan followsApproval : Bool) :
    developmentConstructionConforms followsProtectionUsePlan followsApproval true =
      followsProtectionUsePlan := by
  cases followsProtectionUsePlan <;> cases followsApproval <;> rfl

example : developmentConstructionConforms true false true = true := rfl
example : developmentConstructionConforms false false true = false := rfl
example : developmentConstructionConforms true false false = false := rfl
```

</details>

### [连云港市海洋牧场管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc)

索引公布日 2018-12-03，施行日 2018-12-03。

> 第六条　市、县（区）人民政府应当对在海洋牧场建设、管理、保护和科学技术研究等方面成绩显著的单位或者个人给予表彰和奖励。

[第 6 条 · 市、县（区）人民政府的表彰奖励职责 · 查看 Lean 形式化](连云港市海洋牧场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府的表彰奖励职责。对属于单位或者个人且在条文列举领域成绩显著的对象，市、县（区）人民政府负有表彰和奖励职责 -/
inductive RanchGovernmentLevel where
  | municipal | countyOrDistrict | other
  deriving DecidableEq

def ranchRecognitionAndRewardDuty (level : RanchGovernmentLevel)
    (unitOrIndividual listedField significantAchievement : Bool) : Bool :=
  (decide (level = .municipal) || decide (level = .countyOrDistrict)) &&
    unitOrIndividual && listedField && significantAchievement

theorem listedGovernmentsRecognizeSignificantAchievement :
    ranchRecognitionAndRewardDuty .municipal true true true = true ∧
      ranchRecognitionAndRewardDuty .countyOrDistrict true true true = true := by decide

example : ranchRecognitionAndRewardDuty .countyOrDistrict true true true = true := rfl
example : ranchRecognitionAndRewardDuty .municipal true true false = false := rfl
```

</details>

> 第二十九条　海洋与渔业行政主管部门依法对海洋牧场建设、经营活动实施监督管理。
> 旅游行政主管部门依法对海洋牧场海域内旅游经营活动实施监督管理。
> 安全生产、食品药品等相关部门和海警、边防、海事等单位，在各自的职责范围内依法做好海洋牧场监督管理工作。

[第 29 条 · 前两款所列海洋与渔业、旅游行政主管部门的监督管理职责 · 查看 Lean 形式化](连云港市海洋牧场管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款所列海洋与渔业、旅游行政主管部门的监督管理职责。海洋与渔业行政主管部门负责海洋牧场建设和经营活动的监督管理，旅游行政主管部门负责监督海洋牧场海域内旅游经营活动 -/
inductive RanchOversightDepartment where
  | marineAndFisheries | tourism

inductive RanchOversightActivity where
  | ranchConstruction | ranchOperation | tourismBusiness (inRanchWaters : Bool)

def ranchOversightDuty : RanchOversightDepartment → RanchOversightActivity → Bool
  | .marineAndFisheries, .ranchConstruction | .marineAndFisheries, .ranchOperation => true
  | .tourism, .tourismBusiness inRanchWaters => inRanchWaters
  | _, _ => false

theorem tourismOversightDependsOnRanchWaters (inRanchWaters : Bool) :
    ranchOversightDuty .tourism (.tourismBusiness inRanchWaters) = inRanchWaters := rfl

example : ranchOversightDuty .marineAndFisheries .ranchConstruction = true := rfl
example : ranchOversightDuty .tourism (.tourismBusiness true) = true := rfl
example : ranchOversightDuty .tourism (.tourismBusiness false) = false := rfl
```

</details>

### [连云港市消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874)

索引公布日 2024-12-09，施行日 2025-05-01。

> 第三条　市、县（区）人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展规划，由地方财政承担的消防经费纳入本级财政预算，保障消防工作与经济社会发展相适应。
> 乡（镇）人民政府、街道办事处除履行法律、法规、规章明确的消防职责外，还应当明确机构和人员负责消防工作，组织开展消防安全专项检查和专项治理，指导村、社区微型消防站建设。

[第 3 条 · 第一款消防规划与预算 · 查看 Lean 形式化](连云港市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款消防规划与预算。市和县区政府将消防工作纳入发展规划，将地方财政承担的经费纳入本级预算 -/
inductive FireAdministration where
  | city | countyOrDistrict | township | subdistrict
  deriving DecidableEq

def firePlanningAndBudget (level : FireAdministration)
    (localFiscalExpense : Bool) : Bool × Bool :=
  match level with
  | .city | .countyOrDistrict => (true, localFiscalExpense)
  | .township | .subdistrict => (false, false)

theorem countyPlanningAndBudgetDuties (localFiscalExpense : Bool) :
    firePlanningAndBudget .countyOrDistrict localFiscalExpense = (true, localFiscalExpense) :=
  rfl

example : firePlanningAndBudget .city true = (true, true) := by decide
example : firePlanningAndBudget .countyOrDistrict false = (true, false) := by decide
example : firePlanningAndBudget .township true = (false, false) := by decide
```

</details>

> 第九条　市、县（区）、乡（镇）人民政府和街道办事处应当运用大数据、物联网、云计算、人工智能等先进技术，将数字消防纳入数字城市统一建设，提升火灾防控、火灾扑救和应急救援水平。
> 鼓励社会力量共享与消防安全管理相关的监管和服务信息，依托大数据应用平台为消防救援提供技术支持。

[第 9 条 · 两款数字消防建设的主体及规范类型 · 查看 Lean 形式化](连云港市消防条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款数字消防建设的主体及规范类型。政府及街道办负有统一建设职责，社会力量的信息共享属于鼓励事项 -/
inductive DigitalFireActor where
  | administration (level : FireAdministration)
  | socialParticipants

inductive DigitalFireProvision where
  | unifiedConstructionDuty | informationSharingEncouraged
  deriving DecidableEq

def digitalFireProvision (actor : DigitalFireActor) : DigitalFireProvision :=
  match actor with
  | .administration _ => .unifiedConstructionDuty
  | .socialParticipants => .informationSharingEncouraged

theorem digitalFireAdministrationDuties (level : FireAdministration) :
    digitalFireProvision (.administration level) = .unifiedConstructionDuty ∧
    digitalFireProvision .socialParticipants = .informationSharingEncouraged :=
  ⟨rfl, rfl⟩

example : digitalFireProvision (.administration .subdistrict) = .unifiedConstructionDuty := by decide
example : digitalFireProvision .socialParticipants ≠ .unifiedConstructionDuty := by decide
```

</details>

> 第十一条　连云港石化产业基地等化工园区应当统筹考虑规划面积、产业结构和布局、产能规模、重大危险源和事故风险等因素，按照国家和省相关标准，科学规划建设化工消防救援站，确保人员、车辆、装备、器材满足化工园区危险化学品事故救援处置需要。

[第 11 条 · 化工园区消防站规划的行政考量 · 查看 Lean 形式化](连云港市消防条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 化工园区消防站规划的行政考量。园区规划建设化工消防救援站，应统筹考虑条文列明因素，并遵循国家和省相关标准。 -/
structure StationPlanningReview where
  siteArea : Bool
  industryStructureAndLayout : Bool
  capacity : Bool
  majorHazardsAndAccidentRisk : Bool
  nationalStandards : Bool
  provincialStandards : Bool

def planningReviewComplete (review : StationPlanningReview) : Bool :=
  review.siteArea && review.industryStructureAndLayout && review.capacity &&
    review.majorHazardsAndAccidentRisk && review.nationalStandards && review.provincialStandards

theorem bothPlanningStandardsAreRequired {review : StationPlanningReview}
    (h : planningReviewComplete review = true) :
    review.nationalStandards = true ∧ review.provincialStandards = true := by
  simp [planningReviewComplete] at h
  exact ⟨h.1.2, h.2⟩
example : planningReviewComplete ⟨true,true,true,true,true,true⟩ = true := by decide
example : planningReviewComplete ⟨true,true,true,true,true,false⟩ = false := by decide
```

</details>

### [连云港市滨海湿地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f)

索引公布日 2017-12-14，施行日 2018-03-01。

> 第十六条　列入名录的滨海湿地应当划定保护范围。省级以上重要滨海湿地保护范围的划定和调整，按照国家和省有关规定执行。市级重要滨海湿地和一般滨海湿地保护范围的划定和调整，分别由市人民政府林业主管部门或者县（区）人民政府林业主管部门会同同级海洋与渔业、水利、规划、交通运输、城乡建设等部门提出建议，报同级人民政府批准后公布。

[第 16 条 · 市级重要及一般滨海湿地保护范围 · 查看 Lean 形式化](连云港市滨海湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级重要及一般滨海湿地保护范围。市级重要和一般滨海湿地分别由市级或县（区）林业主管部门会同同级有关部门提出建议，报同级政府批准后公布。 -/
def wetlandBoundaryMayPublish (cityImportant cityJointProposal countyJointProposal cityApproval countyApproval : Bool) : Bool :=
  if cityImportant then cityJointProposal && cityApproval else countyJointProposal && countyApproval

theorem ordinaryWetlandNeedsCountyProcess (countyJointProposal countyApproval : Bool) :
    wetlandBoundaryMayPublish false true countyJointProposal true countyApproval =
      (countyJointProposal && countyApproval) := by
  rfl

example : wetlandBoundaryMayPublish false false true false true = true := by decide
example : wetlandBoundaryMayPublish false true true true false = false := by decide
example : wetlandBoundaryMayPublish true false true true true = false := by decide
```

</details>

> 第二十一条　在国际候鸟越冬地或者迁徙停歇地等滨海湿地区域应当划定核心区、缓冲区和外围区，维护其生态系统完整性。在核心区设置禁入警示标志和监控设施，实时记录进入人员及其活动信息。除开展保护、监测等必需的保护管理活动外，任何单位和个人不得擅自进入核心区。
> 每年10月1日至翌年5月31日为国际候鸟迁徙季节和越冬期，任何人不得进入缓冲区从事破坏候鸟栖息和觅食环境的活动。

[第 21 条 · 缓冲区候鸟栖息和觅食环境 · 查看 Lean 形式化](连云港市滨海湿地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缓冲区候鸟栖息和觅食环境。按有效日历月份建模，每年十月至翌年五月期间禁止进入缓冲区从事破坏候鸟栖息和觅食环境的活动。 -/
def bufferActivityProhibited (month : Nat) (inBuffer damagesHabitatOrForaging : Bool) : Bool :=
  inBuffer && damagesHabitatOrForaging &&
    (decide (1 ≤ month ∧ month ≤ 5) || decide (10 ≤ month ∧ month ≤ 12))

theorem bufferRestrictionSeasonBoundary :
    bufferActivityProhibited 5 true true = true ∧ bufferActivityProhibited 6 true true = false := by
  decide

example : bufferActivityProhibited 10 true true = true := by decide
example : bufferActivityProhibited 10 true false = false := by decide
example : bufferActivityProhibited 10 false true = false := by decide
```

</details>

### [连云港市献血条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847)

索引公布日 2024-12-09，施行日 2025-03-01。

> 第七条　本市加强与其他城市的献血工作合作，推动信息互联互通和血液互调互补，强化在献血宣传动员、血液质量管理、输血医学研究、血液应急保障等方面的协同。

[第 7 条 · 城市间宣传动员协作 · 查看 Lean 形式化](连云港市献血条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市间宣传动员协作。本市与其他城市合作时加强献血宣传动员方面的协同。 -/
def jointPublicity (intercityCooperation coordinatedPublicity : Bool) : Bool :=
  intercityCooperation && coordinatedPublicity

theorem jointPublicityRequiresCooperation {intercityCooperation coordinatedPublicity : Bool}
    (h : jointPublicity intercityCooperation coordinatedPublicity = true) :
    intercityCooperation = true ∧ coordinatedPublicity = true := by
  cases intercityCooperation <;> cases coordinatedPublicity <;> simp_all [jointPublicity]
example : jointPublicity true true = true := by decide
example : jointPublicity false true = false := by decide
```

</details>

> 第八条　市、县（区）人民政府应当根据本行政区域医疗水平、临床用血需求、人口数量和结构等情况，制定和下达年度献血计划，动员和组织公民献血，并加强监督考核，对年度献血计划完成情况进行通报。

[第 8 条 · 市、县（区）人民政府年度献血计划管理 · 查看 Lean 形式化](连云港市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府年度献血计划管理。市、县（区）人民政府既应制定和下达年度计划，又应动员组织献血、监督考核并通报计划完成情况。 -/
def annualPlanDutiesComplete (formulated issued mobilizedAndOrganized supervisedAndAssessed
    completionAnnounced : Bool) : Bool :=
  formulated && issued && mobilizedAndOrganized && supervisedAndAssessed && completionAnnounced

theorem omitting_notice_leaves_plan_duties_incomplete :
    annualPlanDutiesComplete true true true true false = false := rfl

example : annualPlanDutiesComplete true true true true true = true := rfl
example : annualPlanDutiesComplete true false true true true = false := rfl
```

</details>

> 第十条　公民直接到市红十字中心血站（以下简称血站）及其设置的采血点或者流动采血车献血，其献血量可以计入所在单位或者村（居）民委员年度献血计划的完成数内。

[第 10 条 · 年度计划计入资格 · 查看 Lean 形式化](连云港市献血条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划计入资格。公民直接在血站、血站设立的采血点或流动采血车献血，献血量可以计入所在单位或村居民委员会年度计划完成数。 -/
inductive DirectDonationSite where
  | bloodStation | stationCollectionPoint | stationMobileVehicle | other

inductive AnnualPlanOwner where
  | affiliatedEmployer | affiliatedVillageCommittee | affiliatedResidentsCommittee | other

def annualPlanCreditAvailable (site : DirectDonationSite) (owner : AnnualPlanOwner) : Bool :=
  match site, owner with
  | .other, _ | _, .other => false
  | _, _ => true

theorem mobileSiteCountsForAffiliatedBodies :
    annualPlanCreditAvailable .stationMobileVehicle .affiliatedEmployer = true ∧
    annualPlanCreditAvailable .stationMobileVehicle .affiliatedVillageCommittee = true ∧
    annualPlanCreditAvailable .stationMobileVehicle .affiliatedResidentsCommittee = true := by decide
example : annualPlanCreditAvailable .bloodStation .affiliatedEmployer = true := by decide
example : annualPlanCreditAvailable .other .affiliatedEmployer = false := by decide
```

</details>

> 第十一条　血站应当向献血者颁发国务院卫生健康部门制作的纸质或者电子《无偿献血证》，并可以发放献血纪念品或者给予适当补贴。

[第 11 条 · 证件颁发和可选纪念品或补贴 · 查看 Lean 形式化](连云港市献血条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件颁发和可选纪念品或补贴。血站应向献血者颁发国务院卫生健康部门制作的纸质或电子无偿献血证，可以另发纪念品或给予适当补贴。 -/
def certificateDutyMet (departmentPaper departmentElectronic : Bool) : Bool :=
  departmentPaper || departmentElectronic

def optionalRecognitionGiven (souvenir appropriateSubsidy : Bool) : Bool :=
  souvenir || appropriateSubsidy

theorem optionalRecognitionDoesNotReplaceCertificate {souvenir appropriateSubsidy : Bool}
    (_ : optionalRecognitionGiven souvenir appropriateSubsidy = true) :
    certificateDutyMet false false = false := by decide
example : certificateDutyMet false true = true := by decide
example : certificateDutyMet false false = false := by decide
```

</details>

> 第二十一条　血站应当向社会公开采血点服务时间、地址、联系方式、投诉举报受理方式及其程序，每月公布采血量、供血量、免交临床用血费用数额等信息。

[第 21 条 · 血站对社会的信息公开 · 查看 Lean 形式化](连云港市献血条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站对社会的信息公开。血站应公开采血点服务时间、地址、联系方式、投诉举报受理方式及程序，并且每月公布原文列出的三项统计。 -/
structure PublicDisclosures where
  hours : Bool
  address : Bool
  contact : Bool
  complaintChannel : Bool
  complaintProcedure : Bool
  monthlyCollectionTotal : Bool
  monthlySupplyTotal : Bool
  monthlyWaivedFees : Bool

def listedDisclosuresComplete (disclosures : PublicDisclosures) : Bool :=
  disclosures.hours && disclosures.address && disclosures.contact &&
    disclosures.complaintChannel && disclosures.complaintProcedure &&
    disclosures.monthlyCollectionTotal && disclosures.monthlySupplyTotal &&
    disclosures.monthlyWaivedFees

theorem requiredDisclosuresIncludeComplaintProcedure {disclosures : PublicDisclosures}
    (h : listedDisclosuresComplete disclosures = true) :
    disclosures.complaintProcedure = true ∧ disclosures.monthlyWaivedFees = true := by
  simp [listedDisclosuresComplete] at h
  exact ⟨h.1.1.1.2, h.2⟩
example : listedDisclosuresComplete ⟨true,true,true,true,true,true,true,true⟩ = true := by decide
example : listedDisclosuresComplete ⟨true,true,true,true,false,true,true,true⟩ = false := by decide
```

</details>

> 第二十六条　无偿献血的血液必须用于临床，不得买卖。血站、医疗机构不得将无偿献血的血液出售给单采血浆站或者血液制品生产单位。
> 医疗机构不得接受单采血浆站或者血液制品生产单位提供的血液及其成分。

[第 26 条 · 无偿献血血液不得买卖 · 查看 Lean 形式化](连云港市献血条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血血液不得买卖。无偿献血血液买卖受禁止，包括血站或医疗机构向两种明列机构出售。 -/
inductive BloodTransaction where
  | purchase | sale | other

def prohibitedBloodTransaction (unpaidDonation : Bool) (transaction : BloodTransaction) : Bool :=
  match transaction with
  | .purchase | .sale => unpaidDonation
  | .other => false

theorem unpaidBloodSalesAreProhibited :
    prohibitedBloodTransaction true .sale = true ∧
    prohibitedBloodTransaction true .purchase = true := by decide
example : prohibitedBloodTransaction true .purchase = true := by decide
example : prohibitedBloodTransaction true .other = false := by decide
```

</details>

> 第二十七条　医疗临床用血除按照国家统一制定的收费标准收取血液采集、储存、分离、检验等费用外，不得收取其他任何费用。

[第 27 条 · 医疗临床用血收费限制 · 查看 Lean 形式化](连云港市献血条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗临床用血收费限制。医疗临床用血仅可按国家统一收费标准收取规定的费用，其他费用不得收取。 -/
def clinicalBloodFeeCollectible (coveredByNationalSchedule compliesWithAmount : Bool) : Bool :=
  coveredByNationalSchedule && compliesWithAmount

theorem uncoveredFeeCannotBeCollected (compliesWithAmount : Bool) :
    clinicalBloodFeeCollectible false compliesWithAmount = false := by cases compliesWithAmount <;> decide
example : clinicalBloodFeeCollectible true true = true := by decide
example : clinicalBloodFeeCollectible true false = false := by decide
```

</details>

> 第二十九条　符合下列情形之一的，由市、县（区）人民政府和红十字会按照有关规定给予表彰、奖励：
> （一）无偿献血量累计一千毫升以上或者捐献造血干细胞的个人；
> （二）超额完成年度献血计划的单位；
> （三）在献血宣传、教育、组织、动员工作中成绩显著的单位和个人；
> （四）在采供血、医疗临床用血工作中成绩显著的单位和个人；
> （五）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
> （六）对献血事业捐赠或者做出特殊贡献的单位和个人；
> （七）其他对献血事业做出突出贡献的单位和个人。

[第 29 条 · 表彰奖励的部分行政和公益事由 · 查看 Lean 形式化](连云港市献血条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励的部分行政和公益事由。建模单位超额完成年度计划、宣传教育组织动员成绩显著、捐赠或特殊贡献和其他突出贡献。由有关市县区政府和红十字会按规定表彰奖励。 -/
def modeledAwardGround (organization aboveAnnualPlan outstandingOutreach donation
    specialContribution otherOutstandingContribution : Bool) : Bool :=
  (organization && aboveAnnualPlan) || outstandingOutreach || donation ||
    specialContribution || otherOutstandingContribution

theorem planGroundRequiresAnOrganization (organization : Bool) :
    modeledAwardGround organization true false false false false = organization := by
  cases organization <;> decide
example : modeledAwardGround true true false false false false = true := by decide
example : modeledAwardGround false true false false false false = false := by decide
```

</details>

> 第三十一条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，可以凭相关证件免费游览政府投资主办的公园、旅游风景区等场所，到政府举办的医疗机构就诊免交普通门诊诊察费，免费乘坐城市公共交通工具。
> 民政部门、红十字会和慈善总会应当根据相关规定，对在本市献血的献血者、造血干细胞的捐献者、无偿献血服务的志愿者因病致贫的，开展关爱和救助活动。

[第 31 条 · 获奖个人持证免费游览 · 查看 Lean 形式化](连云港市献血条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获奖个人持证免费游览。在本省获得本条列举奖项的个人，凭相关证件可以免费游览政府投资主办的公园、旅游风景区等场所。 -/
inductive RecognizedDonationAward where
  | nationalDonationContribution | stemCellDonation | lifetimeVolunteerService | other
  deriving DecidableEq

def eligibleForFreeAdmission (award : RecognizedDonationAward)
    (awardedInProvince hasCredential governmentInvestedAndRunVenue : Bool) : Bool :=
  decide (award ≠ .other) && awardedInProvince && hasCredential && governmentInvestedAndRunVenue

theorem out_of_province_award_does_not_qualify_for_free_admission
    (award : RecognizedDonationAward) :
    eligibleForFreeAdmission award false true true = false := by
  cases award <;> rfl

example : eligibleForFreeAdmission .nationalDonationContribution true true true = true := rfl
example : eligibleForFreeAdmission .stemCellDonation true false true = false := rfl
example : eligibleForFreeAdmission .lifetimeVolunteerService true true false = false := rfl
example : eligibleForFreeAdmission .other true true true = false := rfl
```

</details>

### [连云港市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第四条　本市生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收和可循环再利用的废弃物，包括废纸，废塑料，废金属，废玻璃，废旧纺织物，废弃电器电子产品，废纸塑铝复合包装等；
> （二）有害垃圾，是指生活垃圾中的有毒有害物质，包括废电池，废荧光灯管，废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等；
> （三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾之外的其他生活废弃物。
> 市人民政府应当研究制定生活垃圾分类指导目录和指南，明确和细化生活垃圾的具体分类，向全社会公布，指导居民正确分类投放生活垃圾。
> 市人民政府可以根据经济社会发展水平、生活垃圾特性和处理利用需要，对生活垃圾分类指导目录和指南进行调整。

[第 4 条 · 市政府分类指导文件的制定和公布 · 查看 Lean 形式化](连云港市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府分类指导文件的制定和公布。市人民政府应制定生活垃圾分类指导目录和指南，明确和细化分类并向全社会公布 -/
def fulfillsClassificationGuidanceDuty
    (catalogueMade guideMade classificationSpecified publiclyReleased : Bool) : Bool :=
  catalogueMade && guideMade && classificationSpecified && publiclyReleased

theorem classificationGuidanceRequiresPublication (publiclyReleased : Bool) :
    fulfillsClassificationGuidanceDuty true true true publiclyReleased = publiclyReleased := by
  rfl

example : fulfillsClassificationGuidanceDuty true true true true = true := by decide
example : fulfillsClassificationGuidanceDuty true true true false = false := by decide
```

</details>

> 第七条　市、县（区）人民政府应当利用图书馆、公园、广场等公共教育活动场所，建设生活垃圾科普教育培训基地和生活垃圾分类宣教体验中心，配置模拟垃圾分类投放教学设施，培养公民生活垃圾分类投放意识和投放习惯。

[第 7 条 · 市、县（区）政府生活垃圾分类教育设施职责 · 查看 Lean 形式化](连云港市生活垃圾分类管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政府生活垃圾分类教育设施职责。利用公共教育活动场所建设科普教育培训基地和宣教体验中心，并配置模拟分类投放教学设施 -/
def fulfillsWasteEducationFacilitiesDuty
    (usesPublicEducationVenues trainingBase experienceCenter teachingFacilities : Bool) : Bool :=
  usesPublicEducationVenues && trainingBase && experienceCenter && teachingFacilities

theorem wasteEducationRequiresTeachingFacilities (teachingFacilities : Bool) :
    fulfillsWasteEducationFacilitiesDuty true true true teachingFacilities = teachingFacilities := by
  rfl

example : fulfillsWasteEducationFacilitiesDuty true true true true = true := by decide
example : fulfillsWasteEducationFacilitiesDuty true true true false = false := by decide
```

</details>

### [连云港市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67)

索引公布日 2020-05-22，施行日 2020-08-01。

> 第十六条　电梯使用单位按照下列规定确定：
> （一）新安装电梯未移交的，项目建设单位为使用单位；
> （二）委托物业服务企业或者其他管理人管理的，受托人为使用单位；
> （三）电梯属于一个所有权人所有的，所有权人为使用单位；
> （四）电梯属于多个所有权人共有且自行管理的，由所有权人通过书面协议确定使用单位；
> （五）出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；未约定的，所有权人为使用单位；
> 电梯使用单位无法确定的，电梯所在地的乡（镇）人民政府、街道办事处、园区管委会应当督促所有权人确定使用单位，或者指定使用单位。

[第 16 条 · 含电梯场所使用权转移 · 查看 Lean 形式化](连云港市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 含电梯场所使用权转移。适用第五项时，已有约定指定使用人的，以使用人为使用单位，未约定的则以所有权人为使用单位 -/
inductive PremisesElevatorUnit where
  | user
  | owner
  deriving DecidableEq

def transferredPremisesUnit (agreedOnUser : Bool) : PremisesElevatorUnit :=
  if agreedOnUser then .user else .owner

theorem transferredPremisesUnit_default (agreedOnUser : Bool) :
    transferredPremisesUnit agreedOnUser = .owner ↔ agreedOnUser = false := by
  cases agreedOnUser <;> simp [transferredPremisesUnit]

example : transferredPremisesUnit true = .user := by decide
example : transferredPremisesUnit false ≠ .user := by decide
```

</details>

> 第二十七条　特种设备安全监督管理部门应当制订年度安全监督检查计划，按照有关规定对电梯生产、使用、维护保养单位和检验、检测机构实施监督检查。
> 特种设备安全监督管理部门应当对下列电梯使用单位实施重点监督检查：
> （一）公众聚集场所的电梯使用单位；
> （二）近两年发生过电梯安全事故的电梯使用单位；
> （三）超高层建筑的电梯使用单位；
> （四）使用年限超过十年的电梯使用单位；
> （五）故障频率高且投诉多的电梯使用单位。
> 特种设备安全监督管理部门每年至少对前款规定的电梯使用单位开展一次监督检查，一个使用单位至少抽查一台（套）在用电梯。

[第 27 条 · 重点监督检查对象 · 查看 Lean 形式化](连云港市电梯安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点监督检查对象。公众聚集场所、近两年发生事故、超高层建筑、使用超过十年或同时具备故障频率高和投诉多，其中任一情形触发重点检查 -/
def priorityInspection (publicPlace recentAccident superHighRise : Bool)
    (yearsInUse : Nat) (frequentFaults manyComplaints : Bool) : Bool :=
  publicPlace || recentAccident || superHighRise || decide (10 < yearsInUse) ||
    (frequentFaults && manyComplaints)

theorem priorityInspection_tenYearBoundary (frequentFaults manyComplaints : Bool) :
    priorityInspection false false false 10 frequentFaults manyComplaints =
      (frequentFaults && manyComplaints) := by rfl

example : priorityInspection false false false 11 false false = true := by decide
example : priorityInspection false false false 10 true false = false := by decide
```

</details>

### [连云港市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32)

索引公布日 2026-10-16，施行日 2026-11-01。

> 第十四条　负有知识产权管理职责的部门与人民法院、人民检察院、公安机关按照有关规定落实技术调查员制度，建立相应保障机制。
> 技术调查员负责为专业技术性较强的知识产权案件中技术事实和专业问题的调查、分析、判断提供技术协助。技术调查员应当保守知悉的涉案信息秘密，独立、客观、中立、公正出具技术调查意见，与案件有利害关系的，应当回避。

[第 14 条 · 知识产权案件技术调查员回避 · 查看 Lean 形式化](连云港市知识产权保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权案件技术调查员回避。技术调查员与案件有利害关系的，应当回避。 -/
def technicalInvestigatorMustRecuse (technicalInvestigator hasCaseInterest : Bool) : Bool :=
  technicalInvestigator && hasCaseInterest

theorem technicalInvestigatorConflictRequiresRecusal (technicalInvestigator : Bool)
    (assigned : technicalInvestigator = true) :
    technicalInvestigatorMustRecuse technicalInvestigator true = true := by
  simp [technicalInvestigatorMustRecuse, assigned]

example : technicalInvestigatorMustRecuse true true = true := by decide
example : technicalInvestigatorMustRecuse true false = false := by decide
```

</details>

> 第二十一条　市场监督管理（知识产权）部门会同有关部门，推进企业商业秘密保护的体系化建设，加强对技术密集型、创新型等企业的商业秘密保护指导，推动设立商业秘密维权联系点，培育标杆示范企业。
> 权利人认为其商业秘密受到侵害，向市场监督管理（知识产权）部门举报侵权行为时，依法提供初步证据，证明其已经对所主张的商业秘密采取保密措施，且合理表明其商业秘密被侵犯的，市场监督管理部门应当受理并依法核查。

[第 21 条 · 商业秘密侵权举报的受理和核查 · 查看 Lean 形式化](连云港市知识产权保护和促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业秘密侵权举报的受理和核查。权利人向市场监督管理（知识产权）部门举报其商业秘密侵权，并依法提供初步证据证明已采取保密措施且合理表明商业秘密受到侵犯的，市场监督管理部门应当受理并依法核查。 -/
def tradeSecretComplaintMustBeAcceptedAndChecked
    (holderFiledWithDepartment lawfulPreliminaryEvidence showsSecretMeasures plausiblyShowsInfringement : Bool) : Bool :=
  holderFiledWithDepartment && lawfulPreliminaryEvidence && showsSecretMeasures && plausiblyShowsInfringement

theorem tradeSecretComplaintNeedsPlausibleInfringement
    (holderFiledWithDepartment lawfulPreliminaryEvidence showsSecretMeasures : Bool) :
    tradeSecretComplaintMustBeAcceptedAndChecked holderFiledWithDepartment lawfulPreliminaryEvidence showsSecretMeasures false = false := by
  simp [tradeSecretComplaintMustBeAcceptedAndChecked]

example : tradeSecretComplaintMustBeAcceptedAndChecked true true true true = true := by decide
example : tradeSecretComplaintMustBeAcceptedAndChecked true true false true = false := by decide
example : tradeSecretComplaintMustBeAcceptedAndChecked true true true false = false := by decide
```

</details>

> 第四十七条　在推动知识产权保护和促进改革创新中出现失误，但符合国家确定的改革方向，决策程序符合法律、法规规定，未牟取不正当利益，未恶意串通损害国家利益、社会公共利益的，对有关单位和个人不作负面评价，免除相关责任或者从轻、减轻处理。

[第 47 条 · 知识产权改革创新失误的责任处理 · 查看 Lean 形式化](连云港市知识产权保护和促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权改革创新失误的责任处理。符合国家改革方向和法定程序且无不正当获利或恶意串通损害条列利益时，不作负面评价，并免除责任或从轻减轻处理 -/
def innovationErrorRelief (ipReformError nationalDirection lawfulDecisionProcedure improperGain maliciousCollusionHarmingProtectedInterest : Bool) : Bool :=
  ipReformError && nationalDirection && lawfulDecisionProcedure && !improperGain && !maliciousCollusionHarmingProtectedInterest

theorem innovationErrorReliefBoundary :
    innovationErrorRelief true true true false false = true ∧ innovationErrorRelief true true true true false = false := by decide

example : innovationErrorRelief true true true false false = true := by decide
example : innovationErrorRelief true true true true false = false := by decide
```

</details>

> 第四十八条　本条例自2026年11月1日起施行。

[第 48 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [连云港市石刻保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd)

索引公布日 2021-12-13，施行日 2022-03-01。

> 第十四条　列入全国重点文物保护单位和省级文物保护单位的石刻应当重点保护，市、县（区）文物行政主管部门应当按照公布的保护规划严格落实保护措施。

[第 14 条 · 重点保护范围 · 查看 Lean 形式化](连云港市石刻保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护范围。全国重点或省级文物保护单位的石刻受到重点保护，并由市、县（区）文物行政主管部门按公布规划落实保护措施 -/
def focusedProtection (stoneCarving nationalListing provincialListing : Bool) : Bool :=
  stoneCarving && (nationalListing || provincialListing)

theorem provincialListingTriggersFocusedProtection (nationalListing : Bool) :
    focusedProtection true nationalListing true = true := by
  cases nationalListing <;> rfl

example : focusedProtection true true false = true := by decide
example : focusedProtection true false false = false := by decide
example : focusedProtection false true true = false := by decide
```

</details>

> 第十九条　禁止对石刻实施下列损坏行为:
> （一）刻划、攀爬、打砸石刻；
> （二）在石刻上新刻造像、符号、文字；
> （三）复制、拓印石刻造成石刻损坏；
> （四）其他损坏石刻的行为。

[第 19 条 · 损坏行为的禁止 · 查看 Lean 形式化](连云港市石刻保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏行为的禁止。刻划、攀爬、打砸和新刻属于明列禁止行为，复制或拓印在造成损坏时属于禁止行为 -/
def prohibitedDamage (scratchClimbOrSmash newEngraving reproducingOrRubbing
    damageFromReproduction otherDamage : Bool) : Bool :=
  scratchClimbOrSmash || newEngraving || (reproducingOrRubbing && damageFromReproduction) ||
    otherDamage

theorem nondamagingReproductionAloneDoesNotTriggerProhibition :
    prohibitedDamage false false true false false = false := rfl

example : prohibitedDamage false false true true false = true := by decide
example : prohibitedDamage false false true false false = false := by decide
example : prohibitedDamage false true false false false = true := by decide
```

</details>

### [连云港市集中式饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac)

索引公布日 2018-12-03，施行日 2019-03-01。

> 第二条　本市行政区域内集中式饮用水水源的保护和监督管理工作，适用本条例。
> 地下水饮用水水源的保护和监督管理工作，按照有关法律、法规执行。
> 本条例所称集中式饮用水水源，是指日供水量一千吨以上或者服务人口一万人以上的河流、湖泊、水库、渠道等地表水水源。

[第 2 条 · 第三款的地表水水源口径 · 查看 Lean 形式化](连云港市集中式饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的地表水水源口径。日供水量至少一千吨或服务人口至少一万人，且须为地表水水源。 -/
def coveredSupplySource (surface : Bool) (tons residents : Nat) : Prop :=
  surface = true ∧ (1000 ≤ tons ∨ 10000 ≤ residents)

theorem surface_source_qualifies_at_either_threshold (tons residents : Nat)
    (h : 1000 ≤ tons ∨ 10000 ≤ residents) :
    coveredSupplySource true tons residents := ⟨rfl, h⟩

example : coveredSupplySource true 999 10000 := by unfold coveredSupplySource; decide
example : ¬ coveredSupplySource true 999 9999 := by unfold coveredSupplySource; decide
example : ¬ coveredSupplySource false 1000 10000 := by unfold coveredSupplySource; decide
```

</details>

> 第十九条　在集中式饮用水水源一级保护区内，除第十七、十八条禁止的行为外，禁止下列行为:
> （一）新建、改建、扩建与供水设施和保护水源无关的其他建设项目；
> （二）在滩地、堤坡种植农作物；
> （三）设置鱼罾、鱼簖或者以其他方式从事渔业捕捞；
> （四）停靠船舶、排筏；
> （五）旅游、游泳、垂钓；
> （六）其他可能污染饮用水水体的行为。

[第 19 条 · 第（一）项的建设项目禁令 · 查看 Lean 形式化](连云港市集中式饮用水水源保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项的建设项目禁令。一级保护区内新建、改建或扩建与供水设施和保护水源均无关的项目，适用本项禁令。 -/
def unrelatedProjectBan (firstZone construction supplyRelated protectionRelated : Bool) : Bool :=
  firstZone && construction && !supplyRelated && !protectionRelated

theorem water_supply_connection_excludes_project_ban (construction protectionRelated : Bool) :
    unrelatedProjectBan true construction true protectionRelated = false := by
  cases construction <;> cases protectionRelated <;> decide

example : unrelatedProjectBan true true false false = true := by decide
example : unrelatedProjectBan true true false true = false := by decide
example : unrelatedProjectBan false true false false = false := by decide
```

</details>

### [连云港石化产业基地高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616)

索引公布日 2022-12-01，施行日 2023-02-01。

> 第三十四条　市人民政府根据石化产业基地发展需要，按照应放尽放、权责一致的原则，将与石化产业基地高质量发展相关的经济管理、投资服务等权限依法赋予徐圩新区管理机构行使，并对承接工作进行指导、协调和监督。对于其他依法不能赋权且确有必要在徐圩新区办理的事项，有关部门和单位可以在徐圩政务服务中心设点办理。
> 徐圩新区管理机构应当按照规定向社会公布政务服务事项清单，及时动态调整，方便市场主体查询。

[第 34 条 · 第一款的设点办理分支 · 查看 Lean 形式化](连云港石化产业基地高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的设点办理分支。其他事项依法不能赋权且确需在徐圩新区办理时，有关部门和单位可以在徐圩政务服务中心设点办理 -/
def servicePointEligible (cannotDelegate necessaryInNewArea : Bool) : Bool :=
  cannotDelegate && necessaryInNewArea

theorem delegableMatterFailsServicePointRule (necessaryInNewArea : Bool) :
    servicePointEligible false necessaryInNewArea = false := rfl

example : servicePointEligible true true = true := by decide
example : servicePointEligible true false = false := by decide
```

</details>

> 第四十条　鼓励和支持徐圩新区管理机构在现行法治框架内积极探索石化产业基地高质量发展的改革措施，落实容错纠错机制，对探索中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的，对有关单位和个人可以予以免责或者减轻责任。

[第 40 条 · 改革探索的容错纠错 · 查看 Lean 形式化](连云港石化产业基地高质量发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革探索的容错纠错。在法治框架内的探索发生失误或偏差、符合规定条件、勤勉尽责且未牟取私利时，可以免责或减轻责任 -/
def reformReliefEligible (lawfulExploration mistake deviation prescribed diligent privateGain : Bool) :
    Bool :=
  lawfulExploration && (mistake || deviation) && prescribed && diligent && !privateGain

theorem privateGainPrecludesReformRelief
    (lawfulExploration mistake deviation prescribed diligent : Bool) :
    reformReliefEligible lawfulExploration mistake deviation prescribed diligent true = false := by
  simp [reformReliefEligible]

example : reformReliefEligible true false true true true false = true := by decide
example : reformReliefEligible true true false true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [连云港市东海水晶产业发展促进条例](原文/连云港市东海水晶产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 规定要求核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 推动职责核对](条文补录2801.lean#L13) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 11 条 · 加强工作](条文补录1701.lean#L12) · [12](连云港市东海水晶产业发展促进条例.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 14 条 · 并列四项任务](条文补录1101.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 支持职责核对](条文补录2801.lean#L26) · [第 17 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [第 19 条 · 并列四项任务](条文补录1101.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L35) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L39) · [第 24 条 · 并列两项任务](条文补录1101.lean#L52) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 义务](行为规范001.lean#L43) · [第 28 条 · 支持事项](条文补录1501.lean#L12) · [第 29 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 31 条 · 推动职责核对](条文补录2801.lean#L39) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L41) · [33](连云港市东海水晶产业发展促进条例.lean#L28) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 36 条 · 加强工作](条文补录1701.lean#L38) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 39 条 · 并列两项任务](条文补录1101.lean#L65) · [第 40 条 · 加强工作](条文补录1701.lean#L51) · [第 41 条 · 加强工作](条文补录1701.lean#L64) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 43 条 · 义务](行为规范001.lean#L47) · [第 44 条 · 义务](行为规范001.lean#L51) · [第 45 条 · 制定文件](条文补录1601.lean#L38) · [第 46 条 · 组织职责核对](条文补录2801.lean#L52) · [第 47 条 · 义务](行为规范001.lean#L55) · [第 48 条 · 逐年办理](条文补录1201.lean#L26) · [第 49 条 · 法律法规转致](条文补录1001.lean#L13) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 51 条 · 罚款区间](数值规则.lean#L11) · [第 52 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 54 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 55 条 · 何时开始施行](条文补录001.lean#L14) |
| [连云港市乡村清洁条例](原文/连云港市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L62) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L66) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 直接负责事项](条文补录801.lean#L41) · [第 13 条 · 直接负责事项](条文补录801.lean#L56) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L70) · [16](连云港市乡村清洁条例.lean#L11) · [第 17 条 · 及时办理](条文补录1201.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L74) · [第 19 条 · 义务](行为规范001.lean#L78) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 禁止行为](条文补录001.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L82) · [第 23 条 · 义务](行为规范001.lean#L86) · [第 24 条 · 并列两项任务](条文补录1101.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L90) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L46) · [第 28 条 · 罚款区间](数值规则.lean#L25) · [29](连云港市乡村清洁条例.lean#L28) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [连云港市优化营商环境条例](原文/连云港市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 并列四项任务](条文补录1101.lean#L104) · [第 6 条 · 义务](行为规范001.lean#L97) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L101) · [第 20 条 · 两项禁止](条文补录601.lean#L14) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 22 条 · 义务与禁止](条文补录601.lean#L40) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 27 条 · 义务](行为规范001.lean#L105) · [28](连云港市优化营商环境条例.lean#L11) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 30 条 · 数量上限](条文补录101.lean#L13) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [32](连云港市优化营商环境条例.lean#L36) · [第 33 条 · 义务](行为规范001.lean#L109) · [第 34 条 · 义务](行为规范001.lean#L113) · [第 35 条 · 义务](行为规范001.lean#L117) · [第 36 条 · 工作日数余量](条文补录001.lean#L60) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 41 条 · 并列行为核对](条文补录2301.lean#L26) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 44 条 · 支持事项](条文补录1501.lean#L40) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 46 条 · 层级履行核对](条文补录4701.lean#L13) · [第 47 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 49 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 51 条 · 层级履行核对](条文补录4701.lean#L28) · [第 52 条 · 义务](行为规范001.lean#L121) · [第 53 条 · 周期办理](条文补录1201.lean#L52) · [第 54 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 55 条 · 两项禁止](条文补录601.lean#L66) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 57 条 · 何时开始施行](条文补录14201.lean#L28) |
| [连云港市住宅小区装饰装修管理条例](原文/连云港市住宅小区装饰装修管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202401/t20240130_1191769.shtml) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录48101.lean#L33) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录48101.lean#L61) · [第 3 条 · 定义的属类与限定语核对](条文补录48101.lean#L85) · [第 4 条 · 政策表述与事项](条文补录48101.lean#L112) · [第 5 条 · 职责分工事项](条文补录48101.lean#L136) · [第 6 条 · 并列两项任务](条文补录48101.lean#L163) · [第 7 条 · 并列两项任务](条文补录48101.lean#L176) · [第 8 条 · 另有约定例外核对](条文补录48101.lean#L199) · [第 9 条 · 分项禁止](条文补录48101.lean#L227) · [第 10 条 · 条件义务](条文补录48101.lean#L266) · [第 11 条 · 条件授权分支核对](条文补录48101.lean#L290) · [第 12 条 · 义务限定核对·时间地点或场合](条文补录48101.lean#L315) · [第 13 条 · 禁止行为](条文补录48101.lean#L348) · [第 14 条 · 明示的遵守事项与依据](条文补录48101.lean#L373) · [第 15 条 · 同案履行及禁止核对](条文补录48101.lean#L398) · [16](连云港市住宅小区装饰装修管理条例.lean#L17) · [第 17 条 · 加强工作](条文补录48101.lean#L424) · [第 18 条 · 建立或设立事项](条文补录48101.lean#L448) · [第 19 条 · 乡镇和街道职责](条文补录48101.lean#L474) · [第 20 条 · 分句条件义务](条文补录48101.lean#L500) · [第 21 条 · 法律法规转致](条文补录48101.lean#L525) · [第 22 条 · 罚款区间](条文补录48101.lean#L550) · [第 23 条 · 罚款区间](条文补录48101.lean#L565) · [第 24 条 · 罚款区间](条文补录48101.lean#L578) · [第 25 条 · 罚款区间](条文补录48101.lean#L592) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录48101.lean#L615) · [第 27 条 · 刑事责任分支](条文补录48101.lean#L645) · [第 28 条 · 指定主体实际经办的核对](条文补录48101.lean#L667) · [第 29 条 · 何时开始施行](条文补录48101.lean#L696) |
| [连云港市养犬管理条例](原文/连云港市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b) | 47 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L27) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 10 条 · 并列义务](条文补录401.lean#L28) · [第 11 条 · 日数余量](条文补录001.lean#L75) · [第 12 条 · 期限余量](数值规则.lean#L53) · [第 13 条 · 日数余量](条文补录001.lean#L92) · [第 14 条 · 日数余量](条文补录001.lean#L107) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [第 16 条 · 清单义务适用](条文补录2001.lean#L27) · [第 17 条 · 工作日数余量](条文补录001.lean#L121) · [第 18 条 · 日数余量](条文补录001.lean#L135) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L128) · [第 21 条 · 义务](行为规范001.lean#L132) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 分项禁止](条文补录301.lean#L47) · [第 24 条 · 分项义务](条文补录301.lean#L71) · [第 25 条 · 适用语境与履行义务](条文补录14806.lean#L11) · [第 26 条 · 完整前件与应办分支](条文补录14802.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L54) · [第 28 条 · 条件义务](条文补录401.lean#L67) · [第 29 条 · 并列义务](条文补录401.lean#L80) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 日数余量](条文补录001.lean#L152) · [第 32 条 · 义务](行为规范001.lean#L136) · [33](连云港市养犬管理条例.lean#L11) · [第 34 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 罚款区间](条文补录001.lean#L167) · [第 36 条 · 罚款区间](条文补录001.lean#L180) · [第 37 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L194) · [第 39 条 · 罚款区间](条文补录001.lean#L207) · [第 40 条 · 罚款区间](条文补录001.lean#L224) · [第 41 条 · 罚款区间](条文补录001.lean#L239) · [第 42 条 · 罚款区间](条文补录001.lean#L252) · [第 43 条 · 罚款区间](条文补录001.lean#L266) · [44](连云港市养犬管理条例.lean#L29) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 46 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L279) |
| [连云港市养老服务促进条例](原文/连云港市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 义务](行为规范001.lean#L143) · [第 11 条 · 条件许可行为](条文补录901.lean#L12) · [第 12 条 · 日数余量](条文补录001.lean#L292) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 条件义务](条文补录401.lean#L93) · [第 18 条 · 两项禁止](条文补录601.lean#L79) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [22](连云港市养老服务促进条例.lean#L11) · [第 23 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L125) · [27](连云港市养老服务促进条例.lean#L35) · [第 28 条 · 并列三项任务](条文补录1101.lean#L117) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 30 条 · 义务](行为规范001.lean#L147) · [第 31 条 · 义务](行为规范001.lean#L151) · [第 32 条 · 义务](行为规范001.lean#L155) · [第 33 条 · 义务](行为规范001.lean#L159) · [第 34 条 · 数量下限](条文补录101.lean#L30) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 36 条 · 日数余量](条文补录001.lean#L307) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 39 条 · 支持职责核对](条文补录2801.lean#L104) · [第 40 条 · 并列两项任务](条文补录1101.lean#L130) · [第 41 条 · 制定文件](条文补录1601.lean#L77) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 44 条 · 并列两项任务](条文补录1101.lean#L143) · [第 45 条 · 推进职责核对](条文补录2801.lean#L117) · [第 46 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L11) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 鼓励事项](条文补录1501.lean#L96) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 53 条 · 并列三项任务](条文补录1101.lean#L156) · [第 54 条 · 鼓励事项](条文补录1501.lean#L110) · [第 55 条 · 义务](行为规范001.lean#L163) · [第 56 条 · 义务](行为规范001.lean#L167) · [第 57 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 58 条 · 罚款区间](条文补录001.lean#L321) · [第 59 条 · 罚款区间](数值规则.lean#L67) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 61 条 · 未满周岁](条文补录101.lean#L42) · [第 62 条 · 何时开始施行](条文补录14201.lean#L42) |
| [连云港市农贸市场管理条例](原文/连云港市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L110) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [9](连云港市农贸市场管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L174) · [第 11 条 · 条件义务](条文补录401.lean#L106) · [第 12 条 · 触发事实下的禁令记录](条文补录12301.lean#L13) · [第 13 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [17](连云港市农贸市场管理条例.lean#L31) · [第 18 条 · 数量下限](条文补录101.lean#L55) · [19](连云港市农贸市场管理条例.lean#L61) · [第 20 条 · 提前量](条文补录101.lean#L77) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 22 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 23 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L178) · [第 25 条 · 主体权利行使](条文补录901.lean#L25) · [第 26 条 · 法律法规转致](条文补录1001.lean#L104) · [第 27 条 · 罚款区间](条文补录001.lean#L337) · [第 28 条 · 罚款区间](数值规则.lean#L80) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 31 条 · 何时开始施行](条文补录14201.lean#L56) |
| [连云港市地方立法条例](原文/连云港市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L185) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 13 条 · 办理程度核对](条文补录2501.lean#L52) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L189) · [第 18 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 签署事项核对](条文补录3001.lean#L12) · [23](连云港市地方立法条例.lean#L11) · [第 24 条 · 阶段义务](条文补录501.lean#L41) · [第 25 条 · 同一记录办理事项核对](条文补录14801.lean#L11) · [26](连云港市地方立法条例.lean#L35) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 29 条 · 数量下限](条文补录101.lean#L89) · [第 30 条 · 听取职责核对](条文补录2801.lean#L143) · [第 31 条 · 派员职责核对](条文补录2801.lean#L156) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 35 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 37 条 · 过半数](条文补录101.lean#L102) · [第 38 条 · 条件许可行为](条文补录901.lean#L38) · [第 39 条 · 条件义务](条文补录401.lean#L132) · [第 40 条 · 决定审批主体](条文补录2201.lean#L12) · [第 41 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 42 条 · 阶段义务](条文补录501.lean#L54) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 制定编制主体](条文补录2201.lean#L25) · [第 45 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 46 条 · 派员职责核对](条文补录2801.lean#L169) · [第 47 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 48 条 · 条件义务](条文补录401.lean#L145) · [第 49 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 50 条 · 报告报送要求](条文补录2401.lean#L11) · [第 51 条 · 分句条件义务](条文补录601.lean#L131) · [第 52 条 · 数量下限](条文补录101.lean#L115) · [第 53 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 54 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 55 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 56 条 · 过半数](条文补录101.lean#L128) · [第 57 条 · 可选决策程序](条文补录3101.lean#L54) · [第 58 条 · 可选决策程序](条文补录3101.lean#L68) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [60](连云港市地方立法条例.lean#L73) · [第 61 条 · 日数余量](条文补录001.lean#L350) · [第 62 条 · 义务](行为规范001.lean#L193) · [第 63 条 · 明确事项核对](条文补录3001.lean#L25) · [第 64 条 · 期限余量](数值规则.lean#L93) · [第 65 条 · 条件义务](条文补录401.lean#L158) · [第 66 条 · 阶段义务](条文补录501.lean#L67) · [第 67 条 · 过半数](条文补录101.lean#L141) · [第 68 条 · 日数余量](条文补录001.lean#L363) · [第 69 条 · 条件义务](条文补录401.lean#L171) · [第 70 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 71 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 72 条 · 加强工作](条文补录1701.lean#L90) · [第 73 条 · 条件义务](条文补录401.lean#L184) · [第 74 条 · 主体许可行为](条文补录901.lean#L51) · [第 75 条 · 及时办理](条文补录1201.lean#L78) · [第 76 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 77 条 · 何时开始施行](条文补录14201.lean#L70) |
| [连云港市市容和环境卫生管理条例](原文/连云港市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 加强工作](条文补录1701.lean#L103) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 11 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 14 条 · 主体许可行为](条文补录901.lean#L64) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [16](连云港市市容和环境卫生管理条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 分项义务](条文补录301.lean#L126) · [第 19 条 · 禁止](行为规范001.lean#L200) · [第 20 条 · 禁止](行为规范001.lean#L204) · [第 21 条 · 标准规范核对](条文补录1401.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L210) · [第 23 条 · 两项禁止](条文补录601.lean#L157) · [第 24 条 · 规定要求核对](条文补录1401.lean#L39) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 26 条 · 禁止](行为规范001.lean#L208) · [第 27 条 · 条件禁止](条文补录401.lean#L223) · [第 28 条 · 标准规范核对](条文补录1401.lean#L52) · [第 29 条 · 及时办理](条文补录1201.lean#L91) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 31 条 · 规定要求核对](条文补录1401.lean#L65) · [第 32 条 · 义务](行为规范001.lean#L212) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 34 条 · 义务](行为规范001.lean#L216) · [第 35 条 · 及时办理](条文补录1201.lean#L104) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L220) · [第 38 条 · 义务](行为规范001.lean#L224) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 40 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [41](连云港市市容和环境卫生管理条例.lean#L26) · [第 42 条 · 义务](行为规范001.lean#L228) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 45 条 · 法律法规转致](条文补录1001.lean#L130) · [第 46 条 · 罚款区间](数值规则.lean#L106) · [第 47 条 · 罚款区间](条文补录001.lean#L376) · [第 48 条 · 罚款区间](条文补录001.lean#L389) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 51 条 · 何时开始施行](条文补录14201.lean#L84) |
| [连云港市文明行为促进条例](原文/连云港市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 分项义务](条文补录301.lean#L163) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 办理程度核对](条文补录2501.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L235) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [9](连云港市文明行为促进条例.lean#L11) · [10](连云港市文明行为促进条例.lean#L29) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [13](连云港市文明行为促进条例.lean#L60) · [第 14 条 · 数量上限](条文补录101.lean#L157) · [第 15 条 · 加强工作](条文补录1701.lean#L129) · [第 16 条 · 义务](行为规范001.lean#L239) · [第 17 条 · 推进职责核对](条文补录2801.lean#L182) · [第 18 条 · 鼓励事项](条文补录1501.lean#L138) · [第 19 条 · 鼓励事项](条文补录1501.lean#L152) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 21 条 · 单项政策用词核对](条文补录14805.lean#L10) · [第 22 条 · 鼓励事项](条文补录1501.lean#L166) · [第 23 条 · 条件义务](条文补录401.lean#L236) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 26 条 · 主体许可行为](条文补录901.lean#L77) · [第 27 条 · 推进职责核对](条文补录2801.lean#L195) · [第 28 条 · 义务](行为规范001.lean#L243) · [第 29 条 · 并列两项任务](条文补录1101.lean#L169) · [第 30 条 · 并列四项任务](条文补录1101.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L247) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 33 条 · 机构身份与应办事项记录](条文补录14804.lean#L10) · [第 34 条 · 责任转致核对](条文补录3301.lean#L54) · [第 35 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 罚款区间](数值规则.lean#L119) · [第 38 条 · 罚款区间](条文补录001.lean#L402) · [第 39 条 · 罚款区间](条文补录001.lean#L415) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 42 条 · 何时开始施行](条文补录14201.lean#L98) |
| [连云港市旅游促进条例](原文/连云港市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 4 条 · 义务](行为规范001.lean#L254) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L258) · [第 7 条 · 义务](行为规范001.lean#L262) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L208) · [第 10 条 · 义务](行为规范001.lean#L266) · [第 11 条 · 并列义务](条文补录401.lean#L249) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L116) · [13](连云港市旅游促进条例.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 条件义务](条文补录401.lean#L262) · [第 16 条 · 义务](行为规范001.lean#L270) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 18 条 · 义务](行为规范001.lean#L274) · [第 19 条 · 义务](行为规范001.lean#L278) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L282) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L251) · [24](连云港市旅游促进条例.lean#L29) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 义务](行为规范001.lean#L286) · [第 27 条 · 义务](行为规范001.lean#L290) · [第 28 条 · 义务](行为规范001.lean#L294) · [第 29 条 · 义务](行为规范001.lean#L298) · [第 30 条 · 义务](行为规范001.lean#L302) · [第 31 条 · 制定文件](条文补录1601.lean#L142) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 34 条 · 制定文件](条文补录1601.lean#L155) · [第 35 条 · 义务](行为规范001.lean#L306) · [第 36 条 · 禁止行为](条文补录001.lean#L429) · [第 37 条 · 禁止行为](条文补录001.lean#L448) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 39 条 · 条件下的两项禁止](条文补录601.lean#L183) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 41 条 · 制定文件](条文补录1601.lean#L168) · [第 42 条 · 并列义务](条文补录401.lean#L275) · [第 43 条 · 并列三项任务](条文补录1101.lean#L195) · [第 44 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 45 条 · 义务](行为规范001.lean#L310) · [第 46 条 · 义务](行为规范001.lean#L314) · [第 47 条 · 加强工作](条文补录1701.lean#L142) · [第 48 条 · 并列三项任务](条文补录1101.lean#L208) · [第 49 条 · 义务](行为规范001.lean#L318) · [第 50 条 · 法律法规转致](条文补录1001.lean#L195) · [第 51 条 · 罚款区间](数值规则.lean#L132) · [第 52 条 · 罚款区间](条文补录001.lean#L466) · [第 53 条 · 责令事项核对](条文补录2601.lean#L26) · [第 54 条 · 何时开始施行](条文补录14201.lean#L112) |
| [连云港市残疾人保障条例](原文/连云港市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 并列两项任务](条文补录1101.lean#L221) · [第 6 条 · 鼓励事项](条文补录1501.lean#L180) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 17 条 · 办理程度核对](条文补录2501.lean#L104) · [18](连云港市残疾人保障条例.lean#L11) · [第 19 条 · 并列义务](条文补录401.lean#L288) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 22 条 · 加强工作](条文补录1701.lean#L155) · [第 23 条 · 加强工作](条文补录1701.lean#L168) · [第 24 条 · 鼓励事项](条文补录1501.lean#L222) · [第 25 条 · 及时办理](条文补录1201.lean#L117) · [第 26 条 · 支持事项](条文补录1501.lean#L236) · [第 27 条 · 制定文件](条文补录1601.lean#L220) · [第 28 条 · 办理程度核对](条文补录2501.lean#L117) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L233) · [31](连云港市残疾人保障条例.lean#L26) · [第 32 条 · 支持事项](条文补录1501.lean#L250) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L196) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 35 条 · 比例下限](条文补录101.lean#L170) · [第 36 条 · 并列原则核对](条文补录1401.lean#L78) · [第 37 条 · 普遍禁止](条文补录701.lean#L105) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 40 条 · 鼓励事项](条文补录1501.lean#L264) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 42 条 · 法律法规转致](条文补录1001.lean#L208) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 责令事项核对](条文补录2601.lean#L40) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 46 条 · 何时开始施行](条文补录001.lean#L479) |
| [连云港市河长制工作条例](原文/连云港市河长制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 11 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 分项义务](条文补录301.lean#L201) · [第 13 条 · 分项义务](条文补录301.lean#L224) · [第 14 条 · 分项义务](条文补录301.lean#L247) · [第 15 条 · 分项义务](条文补录301.lean#L268) · [第 16 条 · 条件义务](条文补录401.lean#L301) · [第 17 条 · 明确事项核对](条文补录3001.lean#L51) · [第 18 条 · 周期办理](条文补录1201.lean#L130) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L42) · [21](连云港市河长制工作条例.lean#L11) · [第 22 条 · 分句条件义务](条文补录601.lean#L209) · [第 23 条 · 并列三项任务](条文补录1101.lean#L234) · [第 24 条 · 义务](行为规范001.lean#L325) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 27 条 · 并列两项任务](条文补录1101.lean#L247) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L48) · [29](连云港市河长制工作条例.lean#L89) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 33 条 · 义务](行为规范001.lean#L329) · [第 34 条 · 组织开展职责核对](条文补录2801.lean#L221) · [第 35 条 · 并列义务](条文补录401.lean#L314) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 37 条 · 逐年办理](条文补录1201.lean#L143) · [第 38 条 · 周期办理](条文补录1201.lean#L156) · [39](连云港市河长制工作条例.lean#L47) · [第 40 条 · 任一情形](条文补录001.lean#L492) · [第 41 条 · 何时开始施行](条文补录14201.lean#L126) |
| [连云港市海岛保护条例](原文/连云港市海岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L336) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 主体权利行使](条文补录901.lean#L90) · [第 8 条 · 并列义务](条文补录401.lean#L327) · [第 9 条 · 主体许可行为](条文补录901.lean#L103) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 分句条件义务](条文补录601.lean#L222) · [第 12 条 · 分项义务](条文补录301.lean#L291) · [第 13 条 · 并列两项任务](条文补录1101.lean#L260) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L93) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L12) · [18](连云港市海岛保护条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [20](连云港市海岛保护条例.lean#L29) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 22 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 23 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 26 条 · 并列两项任务](条文补录1101.lean#L273) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 期限余量](数值规则.lean#L146) · [第 29 条 · 法律法规转致](条文补录1001.lean#L234) · [第 30 条 · 罚款区间](条文补录001.lean#L509) · [第 31 条 · 倍数罚款](条文补录101.lean#L183) · [第 32 条 · 罚款区间](条文补录001.lean#L524) · [第 33 条 · 罚款区间](条文补录001.lean#L537) · [第 34 条 · 罚款上限](条文补录101.lean#L197) · [第 35 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 36 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 37 条 · 何时开始施行](条文补录14201.lean#L140) |
| [连云港市海洋牧场管理条例](原文/连云港市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [6](连云港市海洋牧场管理条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L366) · [第 8 条 · 并列原则核对](条文补录1401.lean#L117) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 10 条 · 并列两项任务](条文补录1101.lean#L286) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 12 条 · 并列原则核对](条文补录1401.lean#L130) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L343) · [第 16 条 · 条件义务](条文补录401.lean#L379) · [第 17 条 · 鼓励事项](条文补录1501.lean#L278) · [第 18 条 · 义务](行为规范001.lean#L347) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L351) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 22 条 · 直接负责事项](条文补录801.lean#L161) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 24 条 · 配合职责核对](条文补录2801.lean#L234) · [第 25 条 · 分项义务](条文补录301.lean#L311) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 27 条 · 禁止行为](条文补录001.lean#L550) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [29](连云港市海洋牧场管理条例.lean#L32) · [第 30 条 · 义务](行为规范001.lean#L355) · [第 31 条 · 义务](行为规范001.lean#L359) · [第 32 条 · 规定要求核对](条文补录1401.lean#L143) · [第 33 条 · 并列义务](条文补录401.lean#L392) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 35 条 · 罚款区间](条文补录001.lean#L568) · [第 36 条 · 罚款区间](条文补录001.lean#L582) · [第 37 条 · 罚款区间](条文补录001.lean#L595) · [第 38 条 · 罚款区间](数值规则.lean#L163) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 40 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 何时开始施行](条文补录14201.lean#L154) |
| [连云港市消防条例](原文/连云港市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](连云港市消防条例.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L330) · [第 5 条 · 分项义务](条文补录301.lean#L350) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 7 条 · 职责分工事项](条文补录801.lean#L176) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L363) · [9](连云港市消防条例.lean#L35) · [第 10 条 · 普遍义务](条文补录701.lean#L118) · [11](连云港市消防条例.lean#L72) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 15 条 · 及时办理](条文补录1201.lean#L182) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 17 条 · 条件义务](条文补录401.lean#L405) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 制定文件](条文补录1601.lean#L376) · [第 20 条 · 规定要求核对](条文补录1401.lean#L156) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 24 条 · 标准规范核对](条文补录1401.lean#L169) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 26 条 · 两项禁止](条文补录601.lean#L248) · [第 27 条 · 义务](行为规范001.lean#L366) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 30 条 · 标准规范核对](条文补录1401.lean#L182) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 32 条 · 义务](行为规范001.lean#L370) · [第 33 条 · 普遍禁止](条文补录701.lean#L131) · [第 34 条 · 并列义务](条文补录401.lean#L418) · [第 35 条 · 义务](行为规范001.lean#L374) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L415) · [第 37 条 · 当时授权分支核对](条文补录3701.lean#L82) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 39 条 · 制定编制主体](条文补录2201.lean#L38) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 41 条 · 义务](行为规范001.lean#L378) · [第 42 条 · 法律法规转致](条文补录1001.lean#L260) · [第 43 条 · 罚款区间](条文补录001.lean#L608) · [第 44 条 · 罚款区间](数值规则.lean#L176) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 47 条 · 何时开始施行](条文补录001.lean#L621) |
| [连云港市滨海湿地保护条例](原文/连云港市滨海湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f) | 45 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L371) · [第 3 条 · 数量上限](条文补录101.lean#L208) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 7 条 · 义务](行为规范001.lean#L385) · [第 8 条 · 层级职责核对](条文补录4701.lean#L58) · [第 9 条 · 并列义务](条文补录401.lean#L431) · [第 10 条 · 条件义务](条文补录401.lean#L444) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 13 条 · 明确事项核对](条文补录3001.lean#L64) · [第 14 条 · 转引依据与办理记录](条文补录15002.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L389) · [16](连云港市滨海湿地保护条例.lean#L11) · [第 17 条 · 两项禁止](条文补录601.lean#L261) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L181) · [第 19 条 · 禁止行为](条文补录001.lean#L634) · [第 20 条 · 义务](行为规范001.lean#L393) · [21](连云港市滨海湿地保护条例.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L397) · [第 23 条 · 制定文件](条文补录1601.lean#L441) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L274) · [第 25 条 · 阶段义务](条文补录501.lean#L119) · [第 26 条 · 阶段义务](条文补录501.lean#L132) · [第 27 条 · 数量上限](条文补录101.lean#L220) · [第 28 条 · 办理程度核对](条文补录2501.lean#L169) · [第 29 条 · 组织开展活动](条文补录1701.lean#L194) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 32 条 · 并列两项任务](条文补录1101.lean#L299) · [第 33 条 · 加强工作](条文补录1701.lean#L207) · [第 34 条 · 立即办理](条文补录1201.lean#L208) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 37 条 · 周期办理](条文补录1201.lean#L221) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 39 条 · 罚款区间](条文补录001.lean#L656) · [第 40 条 · 罚款区间](条文补录001.lean#L669) · [第 41 条 · 罚款区间](数值规则.lean#L189) · [第 42 条 · 罚款区间](条文补录001.lean#L684) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 44 条 · 决定审批主体](条文补录2201.lean#L51) · [第 45 条 · 何时开始施行](条文补录14201.lean#L168) |
| [连云港市献血条例](原文/连云港市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 制度运行与推行核对](条文补录15003.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 村居委员会职责](条文补录701.lean#L144) · [第 5 条 · 分项义务](条文补录301.lean#L387) · [第 6 条 · 并列两项任务](条文补录1101.lean#L312) · [7](连云港市献血条例.lean#L60) · [8](连云港市献血条例.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [10](连云港市献血条例.lean#L75) · [11](连云港市献血条例.lean#L98) · [第 12 条 · 限定方式与选择办理](条文补录13801.lean#L96) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 并列义务](条文补录401.lean#L470) · [第 15 条 · 鼓励事项](条文补录1501.lean#L292) · [第 16 条 · 鼓励事项](条文补录1501.lean#L306) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 19 条 · 分项义务](条文补录301.lean#L406) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [21](连云港市献血条例.lean#L115) · [第 22 条 · 分句条件义务](条文补录601.lean#L287) · [第 23 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 25 条 · 支持事项](条文补录1501.lean#L320) · [26](连云港市献血条例.lean#L144) · [27](连云港市献血条例.lean#L164) · [第 28 条 · 并列原则核对](条文补录1401.lean#L195) · [29](连云港市献血条例.lean#L177) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [31](连云港市献血条例.lean#L26) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 34 条 · 法律法规转致](条文补录1001.lean#L299) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 36 条 · 罚款区间](数值规则.lean#L202) · [第 37 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 40 条 · 何时开始施行](条文补录001.lean#L697) |
| [连云港市生活垃圾分类管理条例](原文/连云港市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L425) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [4](连云港市生活垃圾分类管理条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [7](连云港市生活垃圾分类管理条例.lean#L33) · [第 8 条 · 鼓励事项](条文补录1501.lean#L334) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 并列两项任务](条文补录1101.lean#L325) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 12 条 · 义务](行为规范001.lean#L404) · [第 13 条 · 分句条件义务](条文补录601.lean#L300) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 15 条 · 禁止](行为规范001.lean#L408) · [第 16 条 · 及时办理](条文补录1201.lean#L234) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 18 条 · 分项义务](条文补录301.lean#L442) · [第 19 条 · 普遍义务](条文补录701.lean#L157) · [第 20 条 · 禁止](行为规范001.lean#L412) · [第 21 条 · 条件义务](条文补录401.lean#L483) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 23 条 · 并列两项任务](条文补录1101.lean#L338) · [第 24 条 · 义务和禁令分句分别核对](条文补录14807.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 26 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 27 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 28 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 29 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 30 条 · 条件义务](条文补录401.lean#L496) · [第 31 条 · 并列三项任务](条文补录1101.lean#L351) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 34 条 · 义务](行为规范001.lean#L416) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 36 条 · 行动优先性核对](条文补录2501.lean#L182) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 38 条 · 并列义务](条文补录401.lean#L509) · [第 39 条 · 法律法规转致](条文补录1001.lean#L325) · [第 40 条 · 罚款区间](数值规则.lean#L218) · [第 41 条 · 责令事项核对](条文补录2601.lean#L54) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 44 条 · 何时开始施行](条文补录14201.lean#L182) |
| [连云港市电梯安全管理条例](原文/连云港市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L468) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L220) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 6 条 · 义务](行为规范001.lean#L423) · [第 7 条 · 并列两项任务](条文补录1101.lean#L364) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 9 条 · 义务](行为规范001.lean#L427) · [第 10 条 · 标准规范核对](条文补录1401.lean#L208) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L431) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L247) · [16](连云港市电梯安全管理条例.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L710) · [第 19 条 · 条件义务](条文补录401.lean#L522) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 21 条 · 适用语境与履行义务](条文补录14806.lean#L28) · [第 22 条 · 工作日数余量](条文补录001.lean#L726) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 25 条 · 期限余量](数值规则.lean#L233) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L493) · [27](连云港市电梯安全管理条例.lean#L37) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 29 条 · 义务](行为规范001.lean#L435) · [第 30 条 · 义务](行为规范001.lean#L439) · [第 31 条 · 数量上限](条文补录101.lean#L234) · [第 32 条 · 义务](行为规范001.lean#L443) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 34 条 · 义务](行为规范001.lean#L447) · [第 35 条 · 法律法规转致](条文补录1001.lean#L351) · [第 36 条 · 罚款区间](条文补录001.lean#L746) · [第 37 条 · 罚款区间](条文补录001.lean#L759) · [第 38 条 · 罚款区间](条文补录001.lean#L772) · [第 39 条 · 罚款区间](条文补录001.lean#L785) · [第 40 条 · 罚款区间](条文补录001.lean#L798) · [第 41 条 · 罚款区间](条文补录001.lean#L812) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 43 条 · 何时开始施行](条文补录14201.lean#L196) |
| [连云港市知识产权保护和促进条例](原文/连云港市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L486) · [第 3 条 · 规定要求核对](条文补录1401.lean#L221) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 7 条 · 鼓励事项](条文补录1501.lean#L362) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 并列两项任务](条文补录1101.lean#L377) · [第 10 条 · 主体许可行为](条文补录901.lean#L116) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L506) · [第 13 条 · 义务](行为规范001.lean#L454) · [14](连云港市知识产权保护和促进条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 16 条 · 条件许可行为](条文补录901.lean#L129) · [第 17 条 · 并列两项任务](条文补录1101.lean#L390) · [第 18 条 · 并列两项任务](条文补录1101.lean#L403) · [第 19 条 · 义务](行为规范001.lean#L458) · [第 20 条 · 义务](行为规范001.lean#L462) · [21](连云港市知识产权保护和促进条例.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L466) · [第 23 条 · 加强工作](条文补录1701.lean#L246) · [第 24 条 · 分句条件义务](条文补录601.lean#L339) · [第 25 条 · 义务](行为规范001.lean#L470) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 27 条 · 义务](行为规范001.lean#L474) · [第 28 条 · 并列三项任务](条文补录1101.lean#L416) · [第 29 条 · 支持事项](条文补录1501.lean#L376) · [第 30 条 · 并列三项任务](条文补录1101.lean#L429) · [第 31 条 · 加强工作](条文补录1701.lean#L259) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 33 条 · 并列三项任务](条文补录1101.lean#L442) · [第 34 条 · 义务](行为规范001.lean#L478) · [第 35 条 · 并列三项任务](条文补录1101.lean#L455) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 38 条 · 并列三项任务](条文补录1101.lean#L468) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 41 条 · 并列三项任务](条文补录1101.lean#L481) · [第 42 条 · 并列两项任务](条文补录1101.lean#L494) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 44 条 · 并列行为核对](条文补录2301.lean#L82) · [第 45 条 · 法律法规转致](条文补录1001.lean#L377) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L390) · [47](连云港市知识产权保护和促进条例.lean#L57) · [48](施行日期.lean#L1) |
| [连云港市石刻保护条例](原文/连云港市石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 并列三项任务](条文补录1101.lean#L507) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 10 条 · 并列三项任务](条文补录1101.lean#L520) · [第 11 条 · 普遍禁止](条文补录701.lean#L196) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 义务](行为规范001.lean#L485) · [14](连云港市石刻保护条例.lean#L11) · [第 15 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 17 条 · 加强工作](条文补录1701.lean#L272) · [第 18 条 · 协调关系核对](条文补录2701.lean#L77) · [19](连云港市石刻保护条例.lean#L27) · [第 20 条 · 禁止行为](条文补录001.lean#L825) · [第 21 条 · 加强工作](条文补录1701.lean#L285) · [第 22 条 · 罚款上限](条文补录101.lean#L247) · [第 23 条 · 罚款区间](数值规则.lean#L248) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 25 条 · 何时开始施行](条文补录14201.lean#L210) |
| [连云港市集中式饮用水水源保护条例](原文/连云港市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [2](连云港市集中式饮用水水源保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L234) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 7 条 · 并列两项任务](条文补录1101.lean#L533) · [第 8 条 · 并列两项任务](条文补录1101.lean#L546) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 加强工作](条文补录1701.lean#L298) · [第 11 条 · 组织活动](条文补录1701.lean#L311) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L172) · [第 13 条 · 立即办理](条文补录1201.lean#L247) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 15 条 · 普遍禁止](条文补录701.lean#L209) · [第 16 条 · 规定要求核对](条文补录1401.lean#L247) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 18 条 · 完整前件与应办分支](条文补录15001.lean#L11) · [19](连云港市集中式饮用水水源保护条例.lean#L29) · [第 20 条 · 任一情形](条文补录001.lean#L843) · [第 21 条 · 实际情况和需要核对](条文补录7401.lean#L56) · [第 22 条 · 禁止行为](条文补录001.lean#L859) · [第 23 条 · 义务](行为规范001.lean#L492) · [第 24 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 25 条 · 并列三项任务](条文补录1101.lean#L559) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 27 条 · 并列五项任务](条文补录1101.lean#L572) · [第 28 条 · 加强工作](条文补录1701.lean#L324) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 31 条 · 义务](行为规范001.lean#L496) · [第 32 条 · 立即办理](条文补录1201.lean#L260) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 35 条 · 组织开展活动](条文补录1701.lean#L337) · [第 36 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 38 条 · 加强工作](条文补录1701.lean#L350) · [第 39 条 · 并列两项任务](条文补录1101.lean#L585) · [第 40 条 · 并列两项任务](条文补录1101.lean#L598) · [第 41 条 · 如实提供](条文补录1201.lean#L273) · [第 42 条 · 条件禁止](条文补录401.lean#L535) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 44 条 · 法律法规转致](条文补录1001.lean#L416) · [第 45 条 · 罚款区间](条文补录001.lean#L880) · [第 46 条 · 罚款区间](条文补录001.lean#L893) · [第 47 条 · 罚款区间](条文补录001.lean#L910) · [第 48 条 · 罚款区间](数值规则.lean#L264) · [第 49 条 · 罚款区间](条文补录001.lean#L923) · [第 50 条 · 罚款区间](条文补录001.lean#L937) · [第 51 条 · 罚款区间](条文补录001.lean#L950) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 54 条 · 何时开始施行](条文补录18101.lean#L14) |
| [连云港石化产业基地高质量发展条例](原文/连云港石化产业基地高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 8 条 · 规划方案核对](条文补录1401.lean#L260) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 11 条 · 条件义务](条文补录401.lean#L548) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 13 条 · 支持事项](条文补录1501.lean#L404) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 19 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 23 条 · 支持事项](条文补录1501.lean#L432) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 29 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L240) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 32 条 · 支持事项](条文补录1501.lean#L446) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L571) · [34](连云港石化产业基地高质量发展条例.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L20) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L24) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [40](连云港石化产业基地高质量发展条例.lean#L26) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 44 条 · 何时开始施行](条文补录14201.lean#L224) |
