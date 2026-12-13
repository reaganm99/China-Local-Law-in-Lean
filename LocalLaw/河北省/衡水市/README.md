# 衡水市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 729 / 729 个可计条号，其中 711 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [衡水市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1)

索引公布日 2021-12-03，施行日 2021-12-03。

> 第九条　任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
> 养犬管理相关部门应当公布举报、投诉电话，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。

[第 9 条 · 违法养犬举报、投诉保密 · 查看 Lean 形式化](衡水市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬举报、投诉保密。养犬管理相关部门应为举报人和投诉人保密 -/
def confidentialityRequired (unlawfulDogKeeping report complaint : Bool) : Bool :=
  unlawfulDogKeeping && (report || complaint)

theorem reportOrComplaintRequiresConfidentiality (report complaint : Bool) :
    confidentialityRequired true report complaint = (report || complaint) := rfl

example : confidentialityRequired true true false = true := rfl
example : confidentialityRequired true false true = true := rfl
example : confidentialityRequired true false false = false := rfl
```

</details>

> 第四十一条　违反本条例规定，养犬人受到三次以上行政处罚或者具有违法饲养大型犬、烈性犬并伤害他人情形的，对违法行为人五年内不予办理养犬登记。

[第 41 条 · 五年内养犬登记限制 · 查看 Lean 形式化](衡水市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五年内养犬登记限制。条例所涉行政处罚达到三次，或违法饲养大型犬、烈性犬并伤害他人，触发五年内不予登记 -/
def registrationBar (penalties elapsedYears : Nat)
    (unlawfullyKeptLargeOrFierceDog harmedAnother : Bool) : Prop :=
  elapsedYears < 5 ∧
    (3 ≤ penalties ∨ (unlawfullyKeptLargeOrFierceDog = true ∧ harmedAnother = true))

theorem injuryGroundIndependentOfPenaltyCount (penalties elapsedYears : Nat)
    (withinPeriod : elapsedYears < 5) :
    registrationBar penalties elapsedYears true true :=
  ⟨withinPeriod, Or.inr ⟨rfl, rfl⟩⟩

example : registrationBar 3 4 false false := by
  unfold registrationBar
  decide

example : ¬ registrationBar 2 4 true false := by
  unfold registrationBar
  decide

example : ¬ registrationBar 3 5 true true := by
  unfold registrationBar
  decide
```

</details>

### [衡水市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a)

索引公布日 2026-08-04，施行日 2026-09-01。

> 第十三条　居家社区养老服务应当以家庭为基础，以社区为依托，以信息化为手段，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供互助和公益服务，以满足老年人居家社区养老服务需求。

[第 13 条 · 居家社区养老服务的供给分工 · 查看 Lean 形式化](衡水市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家社区养老服务的供给分工。以家庭和社区为基础并以信息化为手段，分别由政府、企业及社会组织、基层群众性自治组织及志愿者提供三类服务 -/
def homeCareModel (familyBased communityBased usesIT governmentBasic businessAndSocialProfessional communityAndVolunteerSupport : Bool) : Bool :=
  familyBased && communityBased && usesIT && governmentBasic &&
    businessAndSocialProfessional && communityAndVolunteerSupport

theorem homeCareRequiresAllProviderRoles (basic professional support : Bool) :
    homeCareModel true true true basic professional support = true ↔
      basic = true ∧ professional = true ∧ support = true := by
  cases basic <;> cases professional <;> cases support <;> decide

example : homeCareModel true true true true true true = true := rfl
example : homeCareModel true true true true true false = false := rfl
example : homeCareModel true true false true true true = false := rfl
```

</details>

> 第三十条　鼓励和支持有条件的集体经济组织、村民委员会，通过法定程序将集体收益按照一定比例用于为老年人提供养老服务，支持建设农村互助幸福院、邻里互助点等互助养老服务设施。

[第 30 条 · 使用集体收益提供养老服务的鼓励条件 · 查看 Lean 形式化](衡水市养老服务条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用集体收益提供养老服务的鼓励条件。鼓励支持有条件的集体经济组织或村民委员会经法定程序按一定比例使用集体收益为老年人提供养老服务 -/
inductive RuralElderCareProvider where
  | collectiveEconomicOrganization
  | villageCommittee
  | other

def supportedCollectiveElderCare (provider : RuralElderCareProvider)
    (hasConditions legalProcedure proportionalUse : Bool) : Bool :=
  match provider with
  | .collectiveEconomicOrganization | .villageCommittee =>
    hasConditions && legalProcedure && proportionalUse
  | .other => false

theorem collectiveElderCareRequiresLegalProcedure (provider : RuralElderCareProvider)
    (hasConditions proportionalUse : Bool) :
    supportedCollectiveElderCare provider hasConditions false proportionalUse = false := by
  cases provider <;> cases hasConditions <;> rfl

example : supportedCollectiveElderCare .villageCommittee true true true = true := rfl
example : supportedCollectiveElderCare .collectiveEconomicOrganization true true true = true := rfl
example : supportedCollectiveElderCare .villageCommittee true false true = false := rfl
example : supportedCollectiveElderCare .other true true true = false := rfl
```

</details>

> 第五十一条　本条例自2026年9月1日起施行。

[第 51 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [衡水市地下水管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f)

索引公布日 2025-04-09，施行日 2025-07-01。

> 第十九条　工业生产应当推广应用国家鼓励的工业节水技术、工艺和设备，依法淘汰相关落后产能，优化调整工业产业布局。
> 除酿酒、食品、制药等对水质有特殊要求的企业外，工业生产应当优先使用符合要求的再生水。

[第 19 条 · 再生水优先使用义务 · 查看 Lean 形式化](衡水市地下水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生水优先使用义务。工业生产且企业对水质无特殊要求时，对符合要求的再生水适用优先使用义务 -/
def reclaimedWaterPriority (industrial specialQuality meetsRequirements : Bool) : Bool :=
  industrial && !specialQuality && meetsRequirements

theorem specialWaterQualityExcludesPriority (industrial meetsRequirements : Bool) :
    reclaimedWaterPriority industrial true meetsRequirements = false := by
  cases industrial <;> rfl

example : reclaimedWaterPriority true false true = true := by decide
example : reclaimedWaterPriority true false false = false := by decide
```

</details>

> 第四十二条　违反本条例第十七条规定，地下水取水工程未安装计量设施、计量设施不合格或者运行不正常的，依照《地下水管理条例》第五十六条的规定予以处罚。

[第 42 条 · 取水工程计量违规的处罚依据 · 查看 Lean 形式化](衡水市地下水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水工程计量违规的处罚依据。取水工程违反第十七条的三类计量情形之一时，适用所引第五十六条 -/
def meterSanctionReferral (groundwaterProject violatesArt17 installed qualified normal : Bool) :
    Bool :=
  groundwaterProject && violatesArt17 && (!installed || !qualified || !normal)

theorem abnormalMeterTriggersSanctionReferral :
    meterSanctionReferral true true true true false = true := by decide

example : meterSanctionReferral true true false false false = true := by decide
example : meterSanctionReferral true false true true false = false := by decide
```

</details>

### [衡水市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf)

索引公布日 2022-12-12，施行日 2023-01-01。

> 第五条　市、县（市、区）人民政府确定的城市供水行政主管部门负责本行政区域内城市供水用水管理工作。
> 发展改革、自然资源和规划、财政、城市管理、住房和城乡建设、卫生健康、生态环境、水行政、公安、行政审批、应急管理、市场监督管理等部门在各自的职责范围内共同做好城市供水用水管理工作。

[第 5 条 · 城市供水用水管理职责 · 查看 Lean 形式化](衡水市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水用水管理职责。政府确定的供水主管部门负责本行政区域管理，其他所列部门在各自职责范围内共同参与。 -/
def managesUrbanWater (designated inArea : Bool) : Bool :=
  designated && inArea

def cooperatesOnUrbanWater (listed withinRemit : Bool) : Bool :=
  listed && withinRemit

theorem cooperationDoesNotConferLeadRole (inArea : Bool) :
    cooperatesOnUrbanWater true true = true ∧ managesUrbanWater false inArea = false := by
  cases inArea <;> decide

example : managesUrbanWater true true = true := by decide
example : managesUrbanWater true false = false := by decide
example : cooperatesOnUrbanWater true false = false := by decide
```

</details>

> 第三十六条　  城市供水依法实行政府定价，按照用水性质分类定价。城市供水价格应当遵循“覆盖成本、合理收益、节约用水、公平负担”的原则制定。
> 本市实行居民生活用水阶梯价格制度、非居民用水及特种用水超定额累进加价制度。
> 发展和改革行政主管部门应当根据经济社会发展状况，依照法定程序制定或者调整城市供水价格，报同级人民政府批准后，向社会公布。

[第 36 条 · 水价分类制度及公布程序 · 查看 Lean 形式化](衡水市城市供水用水管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水价分类制度及公布程序。居民生活用水实行阶梯价格，非居民用水和特种用水实行超定额累进加价。发展改革主管部门依程序制定或调整水价，经同级政府批准后公布。 -/
inductive UrbanWaterUse
  | residential | nonResidential | special

inductive WaterPriceScheme
  | tiered | progressiveOverQuota
  deriving DecidableEq

def waterPriceScheme : UrbanWaterUse → WaterPriceScheme
  | .residential => .tiered
  | .nonResidential | .special => .progressiveOverQuota

def readyForPricePublication (setByDevelopmentReformUnderProcedure
    approvedBySameLevelGovernment : Bool) : Bool :=
  setByDevelopmentReformUnderProcedure && approvedBySameLevelGovernment

theorem publicationRequiresApproval (underProcedure approved : Bool)
    (ready : readyForPricePublication underProcedure approved = true) :
    approved = true := by
  exact (Bool.and_eq_true_iff.mp ready).2

example : waterPriceScheme .residential = .tiered := by decide
example : waterPriceScheme .special = .progressiveOverQuota := by decide
example : readyForPricePublication true true = true := by decide
example : readyForPricePublication true false = false := by decide
```

</details>

### [衡水市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3)

索引公布日 2019-09-28，施行日 2019-12-01。

> 第三条　城市市容和环境卫生管理实行统一领导、分级负责、属地管理、公众参与、社会监督、以人为本相结合的原则。

[第 3 条 · 城市市容和环境卫生管理原则 · 查看 Lean 形式化](衡水市城市市容和环境卫生管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市市容和环境卫生管理原则。六项原则共同适用。 -/
def combinedPrinciples (unified tiered territorial participation social people : Bool) : Bool :=
  unified && tiered && territorial && participation && social && people

theorem missingPublicParticipation (unified tiered territorial social people : Bool) :
    combinedPrinciples unified tiered territorial false social people = false := by
  simp [combinedPrinciples]

example : combinedPrinciples true true true true true true = true := by decide
example : combinedPrinciples true false true true true true = false := by decide
```

</details>

> 第三十一条　餐饮业和食堂产生的餐厨废弃物，应当分类存放、专业收集、密闭运输，统一处置，并由依法设立并取得许可证书的单位收集、运输和处置，不得随意出售、倒运或者擅自处理。

[第 31 条 · 餐饮业和食堂产生的餐厨废弃物的分类与交付 · 查看 Lean 形式化](衡水市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮业和食堂产生的餐厨废弃物的分类与交付。合规模式要求分类存放、专业收集、密闭运输和统一处置，承担收运处置的单位依法设立且持有许可证书。 -/
def foodWasteHandlingCompliant
    (sorted professionalCollection closedTransport unifiedDisposal lawfulOperator licensed : Bool) : Bool :=
  sorted && professionalCollection && closedTransport && unifiedDisposal && lawfulOperator && licensed

theorem foodWasteHandlingRequiresLicense
    (sorted professionalCollection closedTransport unifiedDisposal lawfulOperator : Bool) :
    foodWasteHandlingCompliant sorted professionalCollection closedTransport unifiedDisposal lawfulOperator false = false := by
  simp [foodWasteHandlingCompliant]

example : foodWasteHandlingCompliant true true true true true true = true := by decide
example : foodWasteHandlingCompliant true true false true true true = false := by decide
```

</details>

> 第三十五条　垃圾收集站（点）、处理场和垃圾箱（桶）的管理者和使用者应当对其定期灭害消毒，垃圾箱（桶）应当加盖（罩），防止污染环境。

[第 35 条 · 垃圾箱（桶）的加盖（罩）要求 · 查看 Lean 形式化](衡水市城市市容和环境卫生管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾箱（桶）的加盖（罩）要求。将对象区分为收集站点、处理场和垃圾箱桶，并仅对垃圾箱桶建模加盖（罩）要求。 -/
inductive WasteFacility where
  | collectionStation
  | treatmentSite
  | container

def meetsCoverRequirement (facility : WasteFacility) (covered : Bool) : Bool :=
  match facility with
  | .container => covered
  | .collectionStation | .treatmentSite => true

theorem uncoveredWasteContainerFails : meetsCoverRequirement .container false = false := rfl

example : meetsCoverRequirement .container true = true := by decide
example : meetsCoverRequirement .container false = false := by decide
example : meetsCoverRequirement .treatmentSite false = true := by decide
```

</details>

### [衡水市大气污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十二条　从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位，应当按照施工现场作业规范操作，防止扬尘污染。

[第 12 条 · 列举的施工单位 · 查看 Lean 形式化](衡水市大气污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的施工单位。房屋建筑、市政基础设施建设、河道整治及建筑物拆除施工单位的现场作业应遵守规范并防止扬尘污染 -/
inductive ConstructionKind where
  | housing | municipalInfrastructure | riverWorks | demolition | unlisted

def listedConstruction : ConstructionKind → Bool
  | .housing | .municipalInfrastructure | .riverWorks | .demolition => true
  | .unlisted => false

def meetsListedDustRequirements (kind : ConstructionKind)
    (followsSiteStandards preventsDustPollution : Bool) : Bool :=
  !listedConstruction kind || (followsSiteStandards && preventsDustPollution)

theorem listedWorkNeedsSiteStandards (kind : ConstructionKind)
    (h : listedConstruction kind = true) :
    meetsListedDustRequirements kind false true = false := by
  simp [meetsListedDustRequirements, h]

example : meetsListedDustRequirements .riverWorks true true = true := by decide
example : meetsListedDustRequirements .housing true false = false := by decide
```

</details>

> 第十六条　违反国家规定造成生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人赔偿下列损失和费用：
> （一）生态环境受到损害至修复完成期间服务功能丧失导致的损失；
> （二）生态环境功能永久性损害造成的损失；
> （三）生态环境损害调查、鉴定评估等费用；
> （四）清除污染、修复生态环境费用；
> （五）防止损害的发生和扩大所支出的合理费用。

[第 16 条 · 生态环境损害赔偿请求 · 查看 Lean 形式化](衡水市大气污染防治若干规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害赔偿请求。违反国家规定并造成生态环境损害时，国家规定的机关或者法律规定的组织可请求侵权人赔偿列举损失和费用 -/
def canSeekEcologicalCompensation (violatesNationalRules causesEcologicalDamage
    designatedAgency legallyDesignatedOrganization : Bool) : Bool :=
  (violatesNationalRules && causesEcologicalDamage) &&
    (designatedAgency || legallyDesignatedOrganization)

theorem eligibleClaimRequiresViolationAndDamage
    (violatesNationalRules causesEcologicalDamage agency organization : Bool)
    (eligible : (agency || organization) = true) :
    canSeekEcologicalCompensation violatesNationalRules causesEcologicalDamage
        agency organization = true ↔
      violatesNationalRules = true ∧ causesEcologicalDamage = true := by
  simp [canSeekEcologicalCompensation, eligible]

example : canSeekEcologicalCompensation true true false true = true := by decide
example : canSeekEcologicalCompensation false true true false = false := by decide
example : canSeekEcologicalCompensation true true false false = false := by decide
```

</details>

### [衡水市快递条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1)

索引公布日 2022-12-12，施行日 2023-01-01。

> 第七条　鼓励快递经营企业和寄件人使用可降解、可重复利用的环保包装材料，鼓励快递经营企业采取措施回收快件包装材料，实现包装材料的减量化利用和再利用。

[第 7 条 · 环保包装与包装回收 · 查看 Lean 形式化](衡水市快递条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环保包装与包装回收。区分快递经营企业与寄件人，建模可降解且可重复利用的环保包装材料使用及快件包装回收两类倡导。 -/
inductive PackagingActor where
  | courier | sender | other

def encouragesPackagingUse (actor : PackagingActor)
    (environmental degradable reusable : Bool) : Bool :=
  match actor with
  | .courier | .sender => environmental && degradable && reusable
  | .other => false

def encouragesPackagingRecovery : PackagingActor → Bool
  | .courier => true
  | _ => false

theorem sender_packaging_scope :
    encouragesPackagingUse .sender true true true = true ∧
    encouragesPackagingRecovery .sender = false := by decide

example : encouragesPackagingRecovery .courier = true := by decide
example : encouragesPackagingUse .courier true true false = false := by decide
```

</details>

> 第二十八条　本条例关于县（市、区）人民政府的规定，适用于衡水高新区管委会和滨湖新区管委会。

[第 28 条 · 县级人民政府规定的适用 · 查看 Lean 形式化](衡水市快递条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级人民政府规定的适用。本条例关于县（市、区）人民政府的规定同时适用于衡水高新区管委会及滨湖新区管委会。 -/
inductive LocalBody where
  | countyGovernment | hengshuiHighTechCommittee | binhuCommittee | other

def countyRuleApplies (aboutCountyGovernment : Bool) (body : LocalBody) : Bool :=
  aboutCountyGovernment && (match body with
  | .countyGovernment | .hengshuiHighTechCommittee | .binhuCommittee => true
  | .other => false)

theorem named_committees_covered :
    countyRuleApplies true .hengshuiHighTechCommittee = true ∧
    countyRuleApplies true .binhuCommittee = true := by decide

example : countyRuleApplies true .countyGovernment = true := by decide
example : countyRuleApplies true .other = false := by decide
example : countyRuleApplies false .binhuCommittee = false := by decide
```

</details>

### [衡水市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f)

索引公布日 2023-06-08，施行日 2023-09-01。

> 第七条　文明行为促进是全社会的共同责任。
> 国家机关应当在文明行为促进工作中发挥示范作用。
> 企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、制止、投诉和举报。
> 国家工作人员、人大代表、政协委员、先进模范人物以及其他社会公众人物应当在文明行为促进工作中发挥表率作用。

[第 7 条 · 文明行为促进参与和意见建议 · 查看 Lean 形式化](衡水市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进参与和意见建议。列举的组织和个人有权提出意见和建议。 -/
inductive Participant where
  | enterpriseOrInstitution | socialGroup | otherOrganization | individual | stateOrgan
  deriving DecidableEq

def listedForSuggestions : Participant → Bool
  | .stateOrgan => false
  | _ => true

theorem listedParticipantsMayOfferSuggestions (p : Participant) (h : p ≠ .stateOrgan) :
    listedForSuggestions p = true := by
  cases p <;> simp_all [listedForSuggestions]

example : listedForSuggestions .socialGroup = true := rfl
example : listedForSuggestions .stateOrgan = false := rfl
```

</details>

> 第十四条　村民应当遵守村规民约，培育文明乡风，传承优秀乡土文化，养成文明健康生活方式，自觉遵守下列文明行为规范：
> （一）勤俭持家，反对铺张浪费，革除陈规陋习；
> （二）保持街道和庭院干净整洁，不随意堆放杂物；
> （三）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；
> （四）遵守道路安全规定，不在公路打场晒粮；
> （五）不乱丢弃农药、化肥、兽药等包装物及农用塑料薄膜等农业生产废弃物；
> （六）其他文明乡村建设行为规范。

[第 14 条 · 村民文明乡风规范 · 查看 Lean 形式化](衡水市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民文明乡风规范。列举的村民行为规范涵盖街道和庭院清洁、堆放杂物以及家禽家畜圈养卫生。 -/
def villageCleanlinessAndKeeping (cleanStreet cleanYard noArbitraryPiles penned
    cleanPens surroundingsUnaffected : Bool) : Bool :=
  cleanStreet && cleanYard && noArbitraryPiles && penned && cleanPens && surroundingsUnaffected

theorem cleanlinessAndAnimalKeepingRequireEveryCondition
    (street yard piles penned pens surroundings : Bool)
    (h : villageCleanlinessAndKeeping street yard piles penned pens surroundings = true) :
    street = true ∧ yard = true ∧ piles = true ∧ penned = true ∧ pens = true ∧
      surroundings = true := by
  simpa [villageCleanlinessAndKeeping, Bool.and_eq_true, and_assoc] using h

example : villageCleanlinessAndKeeping true true true true true true = true := rfl
example : villageCleanlinessAndKeeping true false true true true true = false := rfl
```

</details>

> 第二十三条　鼓励和支持公民无偿献血和自愿捐献造血干细胞、人体器官（组织）、遗体，依法保障捐献者本人及其配偶和直系亲属的合法权益。

[第 23 条 · 捐献者及其亲属权益保障 · 查看 Lean 形式化](衡水市文明行为促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献者及其亲属权益保障。依法保障捐献者本人、配偶及直系亲属的合法权益。 -/
inductive Relationship where
  | donor | spouse | linealRelative | other
  deriving DecidableEq

def protectedRight (relationship : Relationship) (lawful : Bool) : Bool :=
  lawful && match relationship with
    | .donor | .spouse | .linealRelative => true
    | .other => false

theorem spouseInProtectedScope :
    protectedRight .spouse true = true := by decide

example : protectedRight .linealRelative true = true := by decide
example : protectedRight .other true = false := by decide
example : protectedRight .donor false = false := by decide
```

</details>

### [衡水市文物保护条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a)

索引公布日 2021-10-19，施行日 2022-01-01。

> 第十三条　市、县（市、区）人民政府及其有关部门履行下列职责时，涉及不可移动文物的，应当征询同级人民政府文物行政主管部门的意见：
> （一）组织编制国土空间规划；
> （二）确定旧城区、棚户区改造范围；
> （三）征收国有土地上的房屋；
> （四）进行土地储备、出让；
> （五）法律、法规规定的其他情况。

[第 13 条 · 涉及不可移动文物的行政职责 · 查看 Lean 形式化](衡水市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及不可移动文物的行政职责。履行列举或依法规定的职责时，涉及不可移动文物的，应征询同级文物行政主管部门意见 -/
inductive AdministrativeDuty where
  | spatialPlanning | renovationBoundary | stateLandHouseExpropriation
  | landReserveOrTransfer | other

def consultHeritageAuthority (duty : AdministrativeDuty)
    (otherStatutoryCase involvesImmovableRelic : Bool) : Bool :=
  involvesImmovableRelic && (match duty with
    | .other => otherStatutoryCase
    | _ => true)

theorem consultation_of_covered_duty_with_relic (duty : AdministrativeDuty) :
    consultHeritageAuthority duty true true = true := by
  cases duty <;> rfl

example : consultHeritageAuthority .renovationBoundary false true = true := rfl
example : consultHeritageAuthority .spatialPlanning false false = false := rfl
example : consultHeritageAuthority .other false true = false := rfl
```

</details>

> 第十八条　不可移动文物已经全部毁坏的，应当实施遗址保护，不得在原址重建。但是，因特殊情况需要在原址重建的，由省人民政府文物行政主管部门报省人民政府批准；全国重点文物保护单位需要在原址重建的，由省人民政府报国务院批准。

[第 18 条 · 全部毁坏的不可移动文物原址重建 · 查看 Lean 形式化](衡水市文物保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全部毁坏的不可移动文物原址重建。全部毁坏的不可移动文物应实施遗址保护；特殊情况需要原址重建时，按是否为全国重点文物保护单位区分审批机关 -/
inductive ReconstructionRoute where
  | outsideArticle | prohibited | provincialGovernment | stateCouncil
  deriving DecidableEq

def reconstructionRoute
    (destroyedEntirely exceptionalNeed nationallyProtected : Bool) : ReconstructionRoute :=
  if !destroyedEntirely then .outsideArticle
  else if !exceptionalNeed then .prohibited
  else if nationallyProtected then .stateCouncil else .provincialGovernment

theorem national_reconstruction_requires_state_council (exceptionalNeed : Bool) :
    reconstructionRoute true exceptionalNeed true = .stateCouncil ↔
      exceptionalNeed = true := by
  cases exceptionalNeed <;> decide

example : reconstructionRoute true true false = .provincialGovernment := rfl
example : reconstructionRoute true false true = .prohibited := rfl
example : reconstructionRoute false true true = .outsideArticle := rfl
```

</details>

### [衡水市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c)

索引公布日 2025-06-03，施行日 2025-07-01。

> 第十八条　建设单位应当将海绵城市设施纳入工程竣工验收，工程竣工验收报告应当写明海绵城市设施建设情况。
> 海绵城市设施专项验收应当纳入工程建设项目竣工阶段联合验收环节，验收合格后，建设项目方可交付使用。
> 建设单位应当在竣工验收合格之日起三个月内，将包含海绵城市建设资料在内的工程档案资料报送城建档案管理机构。

[第 18 条 · 第三款档案报送 · 查看 Lean 形式化](衡水市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款档案报送。以竣工验收合格之日为起点，三个月内向城建档案管理机构报送含海绵城市建设资料的工程档案 -/
def archiveSubmissionComplies (withinThreeMonths toCityArchive includesSpongeRecords : Bool) : Bool :=
  withinThreeMonths && toCityArchive && includesSpongeRecords

theorem incompleteArchiveFailsSubmission :
    archiveSubmissionComplies true true false = false := by
  decide

example : archiveSubmissionComplies true true true = true := by decide
example : archiveSubmissionComplies false true true = false := by decide
example : archiveSubmissionComplies true false true = false := by decide
```

</details>

> 第二十八条　本市对建设项目的建设、勘察、设计、施工、监理、施工图审查、运行维护管理等单位实施信用管理。有关单位有违反本条例规定行为被行政处罚的，依法记入住房城乡建设行业信用信息管理系统。

[第 28 条 · 第二句的信用信息记载 · 查看 Lean 形式化](衡水市海绵城市建设管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句的信用信息记载。有关建设项目单位因违反本条例受到行政处罚时，应依法记入指定行业信用信息系统 -/
def creditEntryRequired (coveredUnit penalizedForOrdinanceViolation : Bool) : Bool :=
  coveredUnit && penalizedForOrdinanceViolation

theorem violationWithoutPenaltyDoesNotTriggerCreditEntry :
    creditEntryRequired true false = false := by
  decide

example : creditEntryRequired true true = true := by decide
example : creditEntryRequired false true = false := by decide
```

</details>

### [衡水市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58)

索引公布日 2024-04-12，施行日 2024-05-01。

> 第十三条　城市人居环境治理应当符合以下标准：
> （一）主次干道和街巷路面平整干净、照明设施完善，临街建筑物、构筑物外立面保持外形完好、整洁，沿街门店无店外经营、作业、展示商品或者堆放、吊挂、晾晒物品；
> （二）生活垃圾分类和收集容器配置齐全，收集运输体系完善，做到生活垃圾日产日清、分类处理；
> （三）公共厕所设置满足需要、布局合理、设施完好、管理规范；
> （四）城市水面、绿地保持整洁美观，无垃圾杂物；
> （五）商业综合体、大中型超市、农贸市场卫生管理制度健全规范，环卫设施齐全，配备卫生管理和保洁人员，清洗、消毒、保洁工作符合有关卫生标准和要求；
> （六）建筑工地符合国家卫生和环保标准，围墙、围栏保持整洁、完好，待建工地按照相关规定规范管理；
> （七）单位、居民小区的庭院、楼道等公共区域保持干净整洁，无乱堆乱放杂物，无宠物粪便，无违法违规饲养畜禽；
> （八）集中式供水的水质符合国家生活饮用水卫生标准；
> （九）法律、法规规定的其他城市人居环境治理标准。

[第 13 条 · 第二项生活垃圾治理 · 查看 Lean 形式化](衡水市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项生活垃圾治理。分类和收集容器、收集运输体系、日产日清、分类处理均须满足 -/
def wasteStandard (containersComplete transportComplete dailyClearance sortedTreatment : Bool) : Prop :=
  containersComplete = true ∧ transportComplete = true ∧ dailyClearance = true ∧
    sortedTreatment = true

theorem wasteStandardRequiresDailyClearanceAndSorting (c t d s : Bool)
    (h : wasteStandard c t d s) : d = true ∧ s = true :=
  h.2.2

example : wasteStandard true true true true := by unfold wasteStandard; decide
example : ¬ wasteStandard true true true false := by unfold wasteStandard; decide
```

</details>

> 第二十八条　餐饮、食品、旅馆、美容美发、洗浴、文化娱乐等行业应当取得食品经营许可证或者卫生许可证，从业人员取得健康合格证明，卫生设施符合相关标准要求。

[第 28 条 · 所列行业的行政卫生要求 · 查看 Lean 形式化](衡水市爱国卫生条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行业的行政卫生要求。须取得两类许可证之一，并满足人员健康证明和设施标准要求 -/
def sectorStandard (foodLicense sanitationLicense staffCertificates facilityStandard : Bool) : Prop :=
  (foodLicense = true ∨ sanitationLicense = true) ∧ staffCertificates = true ∧
    facilityStandard = true

theorem sanitationLicenseRequiredWithoutFoodLicense (s h f : Bool)
    (compliant : sectorStandard false s h f) : s = true := by
  simpa using compliant.1

example : sectorStandard false true true true := by unfold sectorStandard; decide
example : ¬ sectorStandard true false false true := by unfold sectorStandard; decide
```

</details>

> 第三十三条　本条例所称病媒生物，是指能直接或者间接传播人类疾病，危害、威胁人类健康的生物，包括鼠、蚊、蝇、蟑螂等有害生物。

[第 33 条 · 病媒生物定义 · 查看 Lean 形式化](衡水市爱国卫生条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物定义。直接或间接传播人类疾病，并危害或威胁健康者，属于本条例所称病媒生物。 -/
def diseaseVectorScope (direct indirect harms threatens : Bool) : Bool :=
  (direct || indirect) && (harms || threatens)

theorem diseaseVectorScopeIff (direct indirect harms threatens : Bool) :
    diseaseVectorScope direct indirect harms threatens = true ↔
    (direct = true ∨ indirect = true) ∧ (harms = true ∨ threatens = true) := by
  simp [diseaseVectorScope, Bool.and_eq_true, Bool.or_eq_true]

example : diseaseVectorScope false true false true = true := by decide
example : diseaseVectorScope false false true true = false := by decide
```

</details>

> 第三十四条　本条例关于县级人民政府的有关规定，适用于衡水高新技术产业开发区管委会和滨湖新区管委会。

[第 34 条 · 管委会条款适用 · 查看 Lean 形式化](衡水市爱国卫生条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会条款适用。有关县级政府规定适用于衡水高新区管委会和滨湖新区管委会。 -/
inductive ManagementCommittee where
  | highTechDevelopmentZone | binhuNewDistrict | other
  deriving DecidableEq

def countyGovernmentRulesApply (committee : ManagementCommittee) : Bool :=
  committee != .other

theorem countyGovernmentRulesForCommittees (committee : ManagementCommittee) :
    countyGovernmentRulesApply committee = true ↔
    committee = .highTechDevelopmentZone ∨ committee = .binhuNewDistrict := by
  cases committee <;> decide

example : countyGovernmentRulesApply .binhuNewDistrict = true := by decide
example : countyGovernmentRulesApply .other = false := by decide
```

</details>

### [衡水市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5)

索引公布日 2025-08-01，施行日 2025-08-01。

> 第十四条　房屋所有权人为业主。尚未依法办理房屋所有权登记，但基于买卖、赠与、继承或者征收补偿等法律行为已经合法占有该房屋的人，视为物业管理关系中的业主。
> 业主依法享有业主权利，承担业主义务。业主不得以放弃权利为由拒不履行业主义务。

[第 14 条 · 物业管理关系中的业主认定 · 查看 Lean 形式化](衡水市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理关系中的业主认定。房屋所有权人属于业主；未依法登记者须基于法律行为已合法占有房屋，方适用本条的视同业主规则。 -/
def article14IsOwner (hasOwnership registered lawfulAct lawfulPossession : Bool) : Bool :=
  hasOwnership || (!registered && lawfulAct && lawfulPossession)

theorem article14_unregisteredLawfulPossessor :
    article14IsOwner false false true true = true := by decide

example : article14IsOwner true true false false = true := by decide
example : article14IsOwner false false false true = false := by decide
example : article14IsOwner false false true false = false := by decide
```

</details>

> 第四十一条　物业服务具体收费标准在物业服务合同中约定。业主大会授权的业主委员会可以与物业服务人共同委托物业服务第三方评估机构测算物业服务价格，测算结果作为物业服务费用标准的参考依据。
> 物业服务人不得违反物业服务合同约定，擅自扩大收费范围、提高收费标准或者重复收费。

[第 41 条 · 物业服务收费测算委托 · 查看 Lean 形式化](衡水市物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务收费测算委托。业主大会授权后，业主委员会可与物业服务人共同委托物业服务第三方评估机构测算价格。 -/
def article41JointCommission (assemblyAuthorization jointlyCommissioned thirdPartyAssessor : Bool) : Bool :=
  assemblyAuthorization && jointlyCommissioned && thirdPartyAssessor

theorem article41_conditionsForJointCommission (authorized joint assessor : Bool)
    (h : article41JointCommission authorized joint assessor = true) :
    authorized = true ∧ joint = true ∧ assessor = true := by
  cases authorized <;> cases joint <;> cases assessor <;> simp_all [article41JointCommission]

example : article41JointCommission true true true = true := by decide
example : article41JointCommission false true true = false := by decide
example : article41JointCommission true false true = false := by decide
```

</details>

### [衡水市生态环境保护若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7)

索引公布日 2025-04-09，施行日 2025-07-01。

> 第十七条　有管理机构的工业园区，其管理机构应当做好本区域生态环境基础设施规划，建立健全突发环境事件应急预案体系，配套建设相应的大气环境监测、污水集中收集处理、突发环境事件应急应对和处置等生态环境基础设施，建立生态环境基础设施运行、维护制度，保障其正常运行。
> 鼓励工业园区管理机构建立生态环境保护技术服务平台或者组织技术服务团队，为企业提供生态环境保护相关的技术支持。

[第 17 条 · 工业园区基础设施运行管理 · 查看 Lean 形式化](衡水市生态环境保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业园区基础设施运行管理。有管理机构的园区须建立生态环境基础设施运行、维护制度并保障正常运行 -/
def parkOperationRequirements (hasManagement operationSystem maintenanceSystem normalOperation : Bool) : Bool :=
  !hasManagement || (operationSystem && maintenanceSystem && normalOperation)

theorem missingMaintenanceFails (normalOperation : Bool) :
    parkOperationRequirements true true false normalOperation = false := by
  cases normalOperation <;> decide

example : parkOperationRequirements true true true true = true := by decide
example : parkOperationRequirements true true true false = false := by decide
```

</details>

> 第十八条　违反国家规定造成生态环境损害的单位或者个人作为赔偿义务人，应当依法承担生态环境损害修复和赔偿责任。
> 市人民政府作为本行政区域内生态环境损害赔偿权利人，可以根据职责分工指定有关部门或者机构负责生态环境损害赔偿具体工作。
> 生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当与检察机关共同建立信息共享、线索移送、专业咨询、支持起诉等协同合作机制。

[第 18 条 · 生态环境损害责任 · 查看 Lean 形式化](衡水市生态环境保护若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害责任。违反国家规定并造成生态环境损害的单位或者个人应承担修复及赔偿责任 -/
def damageResponsibilityMet (violatesNationalRules causesDamage repairs compensates : Bool) : Bool :=
  !(violatesNationalRules && causesDamage) || (repairs && compensates)

theorem bothResponsibilitiesRequired (repairs compensates : Bool) :
    damageResponsibilityMet true true repairs compensates = true ↔
      repairs = true ∧ compensates = true := by
  cases repairs <;> cases compensates <;> decide

example : damageResponsibilityMet true true true true = true := by decide
example : damageResponsibilityMet true true true false = false := by decide
```

</details>

### [衡水市生态环境教育促进条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f)

索引公布日 2019-12-09，施行日 2020-01-01。

> 第二十三条　排放污染物单位的负责人、环境保护管理人员以及防治污染设施运行管理部门的责任人，每年应当接受由生态环境主管部门组织的生态环境教育培训。其中重点排污单位的负责人、环境保护管理人员以及防治污染设施运行管理部门责任人接受生态环境教育培训每年不得少于8学时。

[第 23 条 · 重点排污单位年度教育最低学时 · 查看 Lean 形式化](衡水市生态环境教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点排污单位年度教育最低学时。对条文所列人员计算生态环境主管部门组织的培训学时 -/
def AnnualHoursSatisfied (keyUnit listedRole : Bool) (hours : Nat) : Prop :=
  (keyUnit = true ∧ listedRole = true) ∧ 8 ≤ hours

theorem annualHoursAtLeastEight (hours : Nat) :
    AnnualHoursSatisfied true true hours ↔ 8 ≤ hours := by
  simp [AnnualHoursSatisfied]

example : AnnualHoursSatisfied true true 8 := by unfold AnnualHoursSatisfied; decide
example : ¬ AnnualHoursSatisfied true true 7 := by unfold AnnualHoursSatisfied; decide
```

</details>

> 第二十六条　县（市、区）人民政府应当在本行政区域内确定一个以上生态环境教育基地，定期向公众免费开放。
> 国家机关、社会团体、企业事业单位、其他组织和个人可以依托衡水湖生态环境教育基地，组织开展生物多样性、生态平衡等生态环境教育活动。
> 鼓励、引导、支持在下列单位或者场所创建生态环境教育基地：
> （一）植物园、科技馆、文化馆、图书馆、博物馆；
> （二）自然保护区、风景名胜区；
> （三）生态农业示范项目园区；
> （四）清洁生产、循环经济、工业污染防治示范工程或者单位；
> （五）具有生态环境保护示范作用的科研院所以及实验室；
> （六）其他适于开展生态环境教育的单位或者场所。

[第 26 条 · 第一款政府教育基地公共开放 · 查看 Lean 形式化](衡水市生态环境教育促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府教育基地公共开放。县市区应在本行政区域内确定至少一个教育基地并定期向公众免费开放 -/
def PublicBaseRequirement (localBaseCount : Nat) (regularFreePublicAccess : Bool) : Prop :=
  1 ≤ localBaseCount ∧ regularFreePublicAccess = true

theorem regularFreeAccessRequired (localBaseCount : Nat) :
    ¬ PublicBaseRequirement localBaseCount false := by
  simp [PublicBaseRequirement]

example : PublicBaseRequirement 1 true := by unfold PublicBaseRequirement; decide
example : ¬ PublicBaseRequirement 0 true := by unfold PublicBaseRequirement; decide
```

</details>

### [衡水市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd)

国家库镜像公布日 2024-06-11，施行日 2024-09-01。

> 第二十六条　电梯维护保养单位应当对其维护保养的电梯安全性能负责。
> 电梯维护保养单位履行下列电梯安全义务：
> （一）制定并执行电梯维护保养安全管理制度、维护保养计划和方案；
> （二）建立二十四小时维护保养值班制度，设立值班电话并保持畅通；接到乘客被困通知后，三十分钟内赶到现场实施救援；
> （三）维护保养期间应当采取围蔽、警示等必要的安全防护措施；
> （四）建立电梯维护保养档案，真实记录维护保养情况，档案保存期限不少于四年；
> （五）发现电梯不符合安全技术规范要求、存在事故隐患的，及时排除故障并书面告知电梯使用单位；故障暂时难以排除的，立即通知电梯使用单位停止使用电梯；
> （六）使用本单位人员开展维护保养作业，维护保养作业现场具有相应资质的维护保养人员不得少于二人，每名维护保养人员负责维护保养的电梯不得超过三十部；
> （七）每年至少组织一次对维护保养人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于二年；
> （八）在电梯轿厢内或者出入口的显著位置张贴本单位名称及应急救援电话、维护保养信息；
> （九）不得将国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件用于电梯维护保养；
> （十）不得在电梯控制系统中设置技术障碍；
> （十一）法律、法规和安全技术规范规定的其他义务。

[第 26 条 · 维护保养人员到场时限 · 查看 Lean 形式化](衡水市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide
```

</details>

### [衡水市节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1)

索引公布日 2025-08-01，施行日 2025-08-01。

> 第二十七条　市、县级人民政府在农业种植上大力推广节水灌溉、水肥一体化、集雨蓄水、覆盖保墒、抗旱抗逆等旱作节水技术；在农业养殖上大力推广使用节水型养殖技术和尾水处理再利用技术，提高水资源循环利用率。

[第 27 条 · 市、县级人民政府农业节水推广职责 · 查看 Lean 形式化](衡水市节约用水管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级人民政府农业节水推广职责。市、县级人民政府在农业种植与养殖领域推广条文所列节水措施，以提高水资源循环利用率。 -/
inductive GovernmentLevel where
  | city | county | other

inductive AgriculturalMeasure where
  | irrigation | waterFertilizerIntegration | rainwaterStorage
  | soilMoistureCover | droughtAndStressResistance
  | waterSavingFarming | tailwaterReuse | unlisted

def expresslyListedPromotion (level : GovernmentLevel) (measure : AgriculturalMeasure) : Bool :=
  match level with
  | .other => false
  | .city | .county =>
    match measure with
    | .unlisted => false
    | _ => true

theorem countyPromotesTailwaterReuse :
    expresslyListedPromotion .county .tailwaterReuse = true := by decide

example : expresslyListedPromotion .city .rainwaterStorage = true := by decide
example : expresslyListedPromotion .other .irrigation = false := by decide
example : expresslyListedPromotion .county .unlisted = false := by decide
```

</details>

> 第三十五条　宾馆、饭店、医院、学校等用水量较大的单位，应当采用节水型器具和设备设施，逐步淘汰耗水量高的用水器具和设备设施；洗浴、洗车、游泳馆等高耗水用水行业，应当采用低耗水和循环用水等节水技术和设备设施。

[第 35 条 · 高耗水用水行业 · 查看 Lean 形式化](衡水市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高耗水用水行业。以洗车行业为例，检查是否采用节水技术和设备设施 -/
def meetsIndustryWaterSavingRequirement
    (highConsumptionIndustry savingTechnology savingEquipment : Bool) : Bool :=
  !highConsumptionIndustry || (savingTechnology && savingEquipment)

theorem carWash_requiresSavingEquipment (savingTechnology : Bool) :
    meetsIndustryWaterSavingRequirement true savingTechnology false = false := by
  cases savingTechnology <;> decide

example : meetsIndustryWaterSavingRequirement true true true = true := by decide
example : meetsIndustryWaterSavingRequirement true false true = false := by decide
```

</details>

> 第四十一条　城市建设应当结合城市雨水、污水管网等排水设施改造，采用下凹式绿地、渗透铺装、绿色屋顶、植草沟、雨水花园等措施，加强雨水收集利用。
> 新建城市基础设施、居住小区等建设项目，应当同步规划建设雨水收集利用设施，实行雨污分流，提高雨水利用率。

[第 41 条 · 新建城市基础设施和居住小区等建设项目 · 查看 Lean 形式化](衡水市节约用水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建城市基础设施和居住小区等建设项目。检查雨水收集利用设施的同步规划、同步建设及雨污分流 -/
def meetsRainwaterRequirements
    (coveredNewProject plannedTogether builtTogether separatedDrainage : Bool) : Bool :=
  !coveredNewProject || (plannedTogether && builtTogether && separatedDrainage)

theorem newProject_requiresPlanningConstructionAndSeparation
    (plannedTogether builtTogether separatedDrainage : Bool) :
    meetsRainwaterRequirements true plannedTogether builtTogether separatedDrainage = true ↔
      plannedTogether = true ∧ builtTogether = true ∧ separatedDrainage = true := by
  cases plannedTogether <;> cases builtTogether <;> cases separatedDrainage <;> decide

example : meetsRainwaterRequirements true true true true = true := by decide
example : meetsRainwaterRequirements true true true false = false := by decide
```

</details>

### [衡水市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990)

索引公布日 2023-06-08，施行日 2023-09-01。

> 第十六条　市、县（市、区）人民政府对列入国家、省、市、县级非物质文化遗产代表性项目名录的项目，实行分级保护：
> （一）对国家级、省级非物质文化遗产代表性项目实行重点保护，设立专题展示场馆，为代表性传承人提供必要的传习场所；
> （二）对市级、县级非物质文化遗产代表性项目，设立综合性或专题类展示场馆，为代表性传承人开展传承、展示活动提供便利条件。

[第 16 条 · 代表性项目名录分级保护 · 查看 Lean 形式化](衡水市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性项目名录分级保护。国家级和省级项目实行重点保护，并设专题展示场馆 -/
inductive ProjectLevel where
  | national | provincial | city | county

def thematicVenueRequired : ProjectLevel → Bool
  | .national | .provincial => true
  | .city | .county => false

theorem higherLevelsRequireThematicVenue :
    thematicVenueRequired .national = true ∧ thematicVenueRequired .provincial = true := by
  decide

example : thematicVenueRequired .provincial = true := by decide
example : thematicVenueRequired .county = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府及其有关部门，根据非物质文化遗产代表性项目的属性、特点以及存续状况，对其实行分类保护：
> （一）对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，应当建立记忆性保护名录，组织开展调查，收集文字、图片、音频、视频等相关资料和实物，建立档案库，实行记忆性保护；
> （二）对濒临消失、活态传承较为困难的代表性项目，应当通过制定抢救保护方案，对代表性传承人给予重点扶持、安排或者招募人员学艺、提供和改善传承条件、记录并保存代表性传承人技艺和项目技艺流程，实行抢救性保护；
> （三）对受众较为广泛、活态传承基础较好的代表性项目，应当通过培养后继人才、提供必要场所和资金、开展项目保护优秀实践案例和创新案例遴选、加强宣传推广等方式，实行传承性保护；
> （四）对具有生产性技艺和社会需求，能够转化为文化产品或者文化服务的代表性项目，应当通过培育和开发市场、完善和创新产品或者服务、建立生产性保护示范基地、引导金融机构提供金融支持等方式，实行生产性保护。

[第 17 条 · 生产性保护分类 · 查看 Lean 形式化](衡水市非物质文化遗产保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产性保护分类。项目须具有生产性技艺和社会需求，并能转化为文化产品或者文化服务 -/
def qualifiesForProductiveProtection
    (productiveSkill socialDemand culturalProduct culturalService : Bool) : Bool :=
  productiveSkill && socialDemand && (culturalProduct || culturalService)

theorem productiveProtectionNeedsDemand (skill product service : Bool) :
    qualifiesForProductiveProtection skill false product service = false := by
  cases skill <;> rfl

example : qualifiesForProductiveProtection true true false true = true := by decide
example : qualifiesForProductiveProtection true true false false = false := by decide
```

</details>

### [衡水湖水质保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854)

索引公布日 2018-09-20，施行日 2019-03-01。

> 第十五条　市、县、乡、村建立河长制、湖长制,分级分段分区组织领导本行政区域内衡水湖、入湖引水河道的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
> 乡级及以上河长、湖长负责组织对相应河湖下一级河长、湖长实施考核。

[第 15 条 · 第二款 · 查看 Lean 形式化](衡水湖水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。乡级及以上的河长、湖长组织考核相应河湖的下一级河长、湖长 -/
def organizesLowerLevelAssessment
    (level : Nat) (sameRiverOrLake nextLowerLevel : Bool) : Bool :=
  decide (1 ≤ level) && sameRiverOrLake && nextLowerLevel

theorem assessmentRequiresTownshipOrAbove
    (level : Nat) (sameRiverOrLake nextLowerLevel : Bool)
    (h : organizesLowerLevelAssessment level sameRiverOrLake nextLowerLevel = true) :
    1 ≤ level ∧ sameRiverOrLake = true ∧ nextLowerLevel = true := by
  simpa [organizesLowerLevelAssessment, Bool.and_eq_true, and_assoc] using h

-- 以 0 表示村级，1 表示乡级。
example : organizesLowerLevelAssessment 1 true true = true := by decide
example : organizesLowerLevelAssessment 0 true true = false := by decide
example : organizesLowerLevelAssessment 2 false true = false := by decide
```

</details>

> 第二十三条　市、有关县和乡镇人民政府应当加强农村人居环境整治，因地制宜开展农村生活垃圾污染治理，推进垃圾处理设施建设，推行户分类、村收集、乡转运、县处理的方式，规范垃圾收运设施运营，提高垃圾无害化处理水平，确保水体不受污染。

[第 23 条 · 农村生活垃圾治理分工 · 查看 Lean 形式化](衡水湖水质保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾治理分工。条文推行户分类、村收集、乡转运、县处理的方式 -/
def ruralWasteChain
    (householdSorting villageCollection townshipTransfer countyTreatment : Bool) : Bool :=
  householdSorting && villageCollection && townshipTransfer && countyTreatment

theorem completeWasteChainIncludesTransferAndTreatment
    (householdSorting villageCollection townshipTransfer countyTreatment : Bool)
    (h : ruralWasteChain householdSorting villageCollection townshipTransfer countyTreatment = true) :
    townshipTransfer = true ∧ countyTreatment = true := by
  simp [ruralWasteChain, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : ruralWasteChain true true true true = true := by decide
example : ruralWasteChain true true false true = false := by decide
```

</details>

> 第二十九条　除治安、海事、渔政、抢险、工程等工作船只外，禁止非清洁能源的机动船只进入衡水湖。

[第 29 条 · 衡水湖机动船只准入限制 · 查看 Lean 形式化](衡水湖水质保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 衡水湖机动船只准入限制。非清洁能源机动船只进入衡水湖受禁止，条文所指工作船只除外。 -/
def entryProhibited (entering motorized cleanEnergy exemptWorkVessel : Bool) : Bool :=
  entering && motorized && !cleanEnergy && !exemptWorkVessel

theorem ordinaryNonCleanMotorboatEntryProhibited :
    entryProhibited true true false false = true := by decide

example : entryProhibited true true true false = false := by decide
example : entryProhibited true true false true = false := by decide
example : entryProhibited true false false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [衡水市养犬管理条例](原文/衡水市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1) | 43 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [9](衡水市养犬管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L14) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 17 条 · 日数余量](条文补录001.lean#L36) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 并列公开核对](条文补录2301.lean#L12) · [第 20 条 · 及时办理](条文补录1201.lean#L13) · [第 21 条 · 分项义务](条文补录301.lean#L14) · [第 22 条 · 层级权限核对](条文补录4701.lean#L13) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 24 条 · 立即办理](条文补录1201.lean#L26) · [第 25 条 · 立即办理](条文补录1201.lean#L39) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 32 条 · 罚款上限](条文补录101.lean#L13) · [第 33 条 · 罚款区间](条文补录001.lean#L52) · [第 34 条 · 罚款区间](条文补录001.lean#L65) · [第 35 条 · 罚款区间](条文补录001.lean#L78) · [第 36 条 · 罚款区间](条文补录001.lean#L91) · [第 37 条 · 罚款上限](条文补录101.lean#L24) · [第 38 条 · 列举情形之一](条文补录301.lean#L36) · [第 39 条 · 罚款区间](条文补录001.lean#L104) · [第 40 条 · 责令事项核对](条文补录2601.lean#L12) · [41](衡水市养犬管理条例.lean#L27) · [第 42 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L14) |
| [衡水市养老服务条例](原文/衡水市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 适应关系核对](条文补录2701.lean#L12) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 村居委员会职责](条文补录701.lean#L14) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 12 条 · 条件禁令分支核对](条文补录3701.lean#L12) · [13](衡水市养老服务条例.lean#L11) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L13) · [第 16 条 · 协助职责核对](条文补录2801.lean#L13) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 支持事项](条文补录1501.lean#L26) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [第 20 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 工作日数余量](条文补录001.lean#L117) · [第 24 条 · 义务](行为规范001.lean#L31) · [第 25 条 · 公示公开要求](条文补录2401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L35) · [第 27 条 · 义务](行为规范001.lean#L39) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L40) · [30](衡水市养老服务条例.lean#L29) · [第 31 条 · 鼓励事项](条文补录1501.lean#L68) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 33 条 · 义务](行为规范001.lean#L43) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 并列三项任务](条文补录1101.lean#L26) · [第 36 条 · 并列两项任务](条文补录1101.lean#L39) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 38 条 · 层级履行核对](条文补录4701.lean#L28) · [第 39 条 · 义务](行为规范001.lean#L47) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 41 条 · 并列三项任务](条文补录1101.lean#L52) · [第 42 条 · 并列义务](条文补录401.lean#L28) · [第 43 条 · 并列两项任务](条文补录1101.lean#L65) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 45 条 · 义务](行为规范001.lean#L51) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 法律法规转致](条文补录1001.lean#L26) · [第 49 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 50 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [51](施行日期.lean#L1) |
| [衡水市地下水管理条例](原文/衡水市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L72) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 8 条 · 组织活动](条文补录1701.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L58) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 禁止](行为规范001.lean#L62) · [19](衡水市地下水管理条例.lean#L11) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 22 条 · 并列四项任务](条文补录1101.lean#L78) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 加强工作](条文补录1701.lean#L64) · [第 25 条 · 禁止行为](条文补录001.lean#L132) · [第 26 条 · 义务](行为规范001.lean#L66) · [第 27 条 · 组织活动](条文补录1701.lean#L77) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 29 条 · 周期办理](条文补录1201.lean#L65) · [第 30 条 · 层级履行核对](条文补录4701.lean#L43) · [第 31 条 · 组织职责核对](条文补录2801.lean#L26) · [第 32 条 · 条件许可行为](条文补录901.lean#L12) · [第 33 条 · 并列三项任务](条文补录1101.lean#L91) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 36 条 · 会同办理](条文补录1201.lean#L78) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 39 条 · 义务](行为规范001.lean#L70) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [42](衡水市地下水管理条例.lean#L27) · [第 43 条 · 罚款区间](数值规则.lean#L25) · [第 44 条 · 法律法规转致](条文补录1001.lean#L52) · [第 45 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 46 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L39) · [第 47 条 · 何时开始施行](条文补录001.lean#L149) |
| [衡水市城市供水用水管理条例](原文/衡水市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [5](衡水市城市供水用水管理条例.lean#L11) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 义务](行为规范001.lean#L77) · [第 11 条 · 并列义务](条文补录401.lean#L54) · [第 12 条 · 义务](行为规范001.lean#L81) · [第 13 条 · 立即办理](条文补录1201.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 征求职责核对](条文补录2801.lean#L52) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L85) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 须事先取得批准](条文补录1301.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L89) · [第 24 条 · 义务](行为规范001.lean#L93) · [第 25 条 · 义务](行为规范001.lean#L97) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 29 条 · 条件义务](条文补录401.lean#L93) · [第 30 条 · 义务](行为规范001.lean#L101) · [第 31 条 · 义务](行为规范001.lean#L105) · [第 32 条 · 义务](行为规范001.lean#L109) · [第 33 条 · 义务](行为规范001.lean#L113) · [第 34 条 · 义务与禁止](条文补录601.lean#L40) · [第 35 条 · 义务](行为规范001.lean#L117) · [36](衡水市城市供水用水管理条例.lean#L31) · [第 37 条 · 义务](行为规范001.lean#L121) · [第 38 条 · 工作日数余量](条文补录001.lean#L162) · [第 39 条 · 义务](行为规范001.lean#L125) · [第 40 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 41 条 · 条件义务](条文补录401.lean#L106) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 43 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 44 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 46 条 · 罚款区间](条文补录001.lean#L176) · [第 47 条 · 罚款区间](数值规则.lean#L38) · [第 48 条 · 罚款区间](条文补录001.lean#L189) · [第 49 条 · 罚款区间](条文补录001.lean#L202) · [第 50 条 · 罚款区间](条文补录001.lean#L220) · [第 51 条 · 罚款区间](条文补录001.lean#L233) · [第 52 条 · 法律法规转致](条文补录1001.lean#L78) · [第 53 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 54 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L53) · [第 55 条 · 何时开始施行](条文补录001.lean#L251) |
| [衡水市城市市容和环境卫生管理条例](原文/衡水市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](衡水市城市市容和环境卫生管理条例.lean#L59) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L132) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 办理管理主体](条文补录2201.lean#L12) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 及时办理](条文补录1201.lean#L104) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 14 条 · 禁止](行为规范001.lean#L136) · [第 15 条 · 禁止行为](条文补录001.lean#L264) · [第 16 条 · 协调关系核对](条文补录2701.lean#L25) · [第 17 条 · 禁止](行为规范001.lean#L140) · [第 18 条 · 禁止](行为规范001.lean#L144) · [第 19 条 · 两项禁止](条文补录601.lean#L53) · [第 20 条 · 须事先取得批准](条文补录1301.lean#L104) · [第 21 条 · 鼓励事项](条文补录1501.lean#L110) · [第 22 条 · 加强工作](条文补录1701.lean#L103) · [第 23 条 · 两项禁止](条文补录601.lean#L66) · [第 24 条 · 鼓励事项](条文补录1501.lean#L124) · [第 25 条 · 分句条件义务](条文补录601.lean#L79) · [第 26 条 · 义务](行为规范001.lean#L148) · [第 27 条 · 义务](行为规范001.lean#L152) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 29 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L117) · [31](衡水市城市市容和环境卫生管理条例.lean#L11) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 33 条 · 义务](行为规范001.lean#L156) · [第 34 条 · 两项禁止](条文补录601.lean#L92) · [35](衡水市城市市容和环境卫生管理条例.lean#L28) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 37 条 · 罚款区间](条文补录001.lean#L282) · [第 38 条 · 罚款区间](条文补录001.lean#L296) · [第 39 条 · 罚款区间](条文补录001.lean#L309) · [第 40 条 · 罚款区间](条文补录001.lean#L323) · [第 41 条 · 罚款区间](条文补录001.lean#L336) · [第 42 条 · 罚款区间](数值规则.lean#L51) · [第 43 条 · 罚款区间](条文补录001.lean#L350) · [第 44 条 · 罚款区间](条文补录001.lean#L363) · [第 45 条 · 罚款区间](条文补录001.lean#L376) · [第 46 条 · 罚款区间](条文补录001.lean#L389) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 48 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L160) · [第 50 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L67) · [第 51 条 · 何时开始施行](条文补录14201.lean#L28) |
| [衡水市大气污染防治若干规定](原文/衡水市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 8 条 · 明示途径核对](条文补录2701.lean#L38) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 10 条 · 直接负责事项](条文补录801.lean#L26) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L64) · [12](衡水市大气污染防治若干规定.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 15 条 · 办理程度核对](条文补录2501.lean#L65) · [16](衡水市大气污染防治若干规定.lean#L35) · [第 17 条 · 罚款区间](条文补录001.lean#L403) · [第 18 条 · 罚款区间](数值规则.lean#L64) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 20 条 · 法律法规转致](条文补录1001.lean#L117) · [第 21 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L81) · [第 22 条 · 何时开始施行](条文补录14201.lean#L42) |
| [衡水市快递条例](原文/衡水市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L167) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [7](衡水市快递条例.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L138) · [第 9 条 · 阶段义务](条文补录501.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L171) · [第 11 条 · 期限余量](数值规则.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L175) · [第 13 条 · 分句条件义务](条文补录601.lean#L105) · [第 14 条 · 数量下限](条文补录101.lean#L35) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L179) · [第 17 条 · 义务](行为规范001.lean#L183) · [第 18 条 · 正向行为及其限定核对](条文补录14202.lean#L12) · [第 19 条 · 日数余量](条文补录001.lean#L416) · [第 20 条 · 义务与禁止](条文补录601.lean#L118) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 22 条 · 罚款区间](条文补录001.lean#L431) · [第 23 条 · 罚款区间](条文补录001.lean#L444) · [第 24 条 · 罚款区间](条文补录001.lean#L457) · [第 25 条 · 罚款区间](条文补录001.lean#L470) · [第 26 条 · 罚款区间](条文补录001.lean#L483) · [第 27 条 · 法律法规转致](条文补录1001.lean#L143) · [28](衡水市快递条例.lean#L36) · [第 29 条 · 何时开始施行](条文补录001.lean#L496) |
| [衡水市文明行为促进条例](原文/衡水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [7](衡水市文明行为促进条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L190) · [第 9 条 · 义务](行为规范001.lean#L194) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 13 条 · 正向行为及其限定核对](条文补录14202.lean#L28) · [14](衡水市文明行为促进条例.lean#L34) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L117) · [23](衡水市文明行为促进条例.lean#L69) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 30 条 · 义务](行为规范001.lean#L198) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 33 条 · 罚款上限](条文补录101.lean#L48) · [第 34 条 · 法律法规转致](条文补录1001.lean#L169) · [第 35 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L95) · [第 36 条 · 何时开始施行](条文补录001.lean#L509) |
| [衡水市文物保护条例](原文/衡水市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a) | 36 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 并列两项任务](条文补录1101.lean#L104) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 12 条 · 直接负责事项](条文补录801.lean#L86) · [13](衡水市文物保护条例.lean#L11) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 15 条 · 协调关系核对](条文补录2701.lean#L77) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [第 17 条 · 条件义务](条文补录401.lean#L132) · [18](衡水市文物保护条例.lean#L39) · [第 19 条 · 并列义务](条文补录401.lean#L145) · [第 20 条 · 加强工作](条文补录1701.lean#L116) · [第 21 条 · 适应关系核对](条文补录2701.lean#L90) · [第 22 条 · 鼓励事项](条文补录1501.lean#L180) · [第 23 条 · 报告报送要求](条文补录2401.lean#L24) · [第 24 条 · 日数余量](条文补录001.lean#L522) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L205) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L209) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 31 条 · 法律法规转致](条文补录1001.lean#L182) · [第 32 条 · 罚款上限](条文补录101.lean#L60) · [第 33 条 · 罚款区间](数值规则.lean#L92) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L109) · [第 36 条 · 何时开始施行](条文补录001.lean#L536) |
| [衡水市海绵城市建设管理条例](原文/衡水市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L172) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 6 条 · 并列三项任务](条文补录1101.lean#L117) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L216) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 17 条 · 标准规范核对](条文补录1401.lean#L13) · [18](衡水市海绵城市建设管理条例.lean#L11) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 21 条 · 普遍禁止](条文补录701.lean#L79) · [第 22 条 · 禁止](行为规范001.lean#L220) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 26 条 · 义务](行为规范001.lean#L224) · [第 27 条 · 权利行使逐份记录核对](条文补录9101.lean#L30) · [28](衡水市海绵城市建设管理条例.lean#L29) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 31 条 · 罚款上限](条文补录101.lean#L71) · [第 32 条 · 法律法规转致](条文补录1001.lean#L221) · [第 33 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 34 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L123) · [第 35 条 · 何时开始施行](条文补录001.lean#L549) |
| [衡水市爱国卫生条例](原文/衡水市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L189) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 分项义务](条文补录301.lean#L206) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 9 条 · 义务](行为规范001.lean#L231) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L235) · [13](衡水市爱国卫生条例.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 并列两项任务](条文补录1101.lean#L130) · [第 16 条 · 义务](行为规范001.lean#L239) · [第 17 条 · 义务](行为规范001.lean#L243) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 21 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 22 条 · 义务](行为规范001.lean#L247) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 24 条 · 义务](行为规范001.lean#L251) · [第 25 条 · 义务](行为规范001.lean#L255) · [第 26 条 · 并列四项任务](条文补录1101.lean#L143) · [第 27 条 · 明示途径核对](条文补录2701.lean#L103) · [28](衡水市爱国卫生条例.lean#L36) · [第 29 条 · 组织开展职责核对](条文补录2801.lean#L91) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 31 条 · 罚款区间](数值规则.lean#L105) · [第 32 条 · 法律法规转致](条文补录1001.lean#L247) · [33](衡水市爱国卫生条例.lean#L62) · [34](衡水市爱国卫生条例.lean#L78) · [第 35 条 · 何时开始施行](条文补录001.lean#L562) |
| [衡水市物业管理条例](原文/衡水市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L230) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 5 条 · 分项义务](条文补录301.lean#L247) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 7 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L262) · [第 10 条 · 义务](行为规范001.lean#L266) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 条件许可行为](条文补录901.lean#L38) · [14](衡水市物业管理条例.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L575) · [第 16 条 · 日数余量](条文补录001.lean#L596) · [第 17 条 · 日数余量](条文补录001.lean#L610) · [第 18 条 · 日数余量](条文补录001.lean#L625) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L158) · [第 21 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 22 条 · 数量下限](条文补录101.lean#L83) · [第 23 条 · 数量上限](条文补录101.lean#L95) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 25 条 · 日数余量](条文补录001.lean#L640) · [第 26 条 · 分项禁止](条文补录301.lean#L269) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 28 条 · 日数余量](条文补录001.lean#L662) · [第 29 条 · 阶段禁止](条文补录501.lean#L80) · [第 30 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 日数余量](条文补录001.lean#L676) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 33 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 34 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 35 条 · 并列行为核对](条文补录2301.lean#L26) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 37 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 38 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 39 条 · 条件义务](条文补录401.lean#L171) · [第 40 条 · 期限余量](数值规则.lean#L118) · [41](衡水市物业管理条例.lean#L27) · [第 42 条 · 义务](行为规范001.lean#L270) · [第 43 条 · 条件义务](条文补录401.lean#L184) · [第 44 条 · 日数余量](条文补录001.lean#L691) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 46 条 · 会同办理](条文补录1201.lean#L130) · [第 47 条 · 列举情形之一](条文补录301.lean#L291) · [第 48 条 · 组织实施主体](条文补录2201.lean#L25) · [第 49 条 · 并列义务](条文补录401.lean#L197) · [第 50 条 · 义务](行为规范001.lean#L274) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 53 条 · 及时办理](条文补录1201.lean#L143) · [第 54 条 · 条件许可行为](条文补录901.lean#L51) · [第 55 条 · 条件义务](条文补录401.lean#L210) · [第 56 条 · 分句条件义务](条文补录601.lean#L170) · [第 57 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 58 条 · 任一情形](条文补录001.lean#L705) · [第 59 条 · 罚款区间](条文补录001.lean#L722) · [第 60 条 · 任一情形](条文补录001.lean#L738) · [第 61 条 · 罚款区间](条文补录001.lean#L753) · [第 62 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 64 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L137) · [第 65 条 · 何时开始施行](条文补录14201.lean#L56) |
| [衡水市生态环境保护若干规定](原文/衡水市生态环境保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L313) · [第 3 条 · 义务](行为规范001.lean#L281) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 义务](行为规范001.lean#L285) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 9 条 · 分句条件禁止](条文补录601.lean#L183) · [第 10 条 · 列举情形之一](条文补录301.lean#L329) · [第 11 条 · 并列义务](条文补录401.lean#L223) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 13 条 · 层级履行核对](条文补录4701.lean#L73) · [第 14 条 · 罚款区间](数值规则.lean#L132) · [第 15 条 · 义务](行为规范001.lean#L289) · [第 16 条 · 条件义务](条文补录401.lean#L236) · [17](衡水市生态环境保护若干规定.lean#L11) · [18](衡水市生态环境保护若干规定.lean#L27) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 21 条 · 责任转致核对](条文补录3301.lean#L40) · [第 22 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L151) · [第 23 条 · 何时开始施行](条文补录001.lean#L766) |
| [衡水市生态环境教育促进条例](原文/衡水市生态环境教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L348) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 并列义务](条文补录401.lean#L262) · [第 6 条 · 并列三项任务](条文补录1101.lean#L156) · [第 7 条 · 义务](行为规范001.lean#L296) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 9 条 · 义务](行为规范001.lean#L300) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L304) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 13 条 · 义务](行为规范001.lean#L308) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 15 条 · 并列三项任务](条文补录1101.lean#L169) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 19 条 · 并列两项任务](条文补录1101.lean#L182) · [第 20 条 · 鼓励事项](条文补录1501.lean#L194) · [第 21 条 · 义务](行为规范001.lean#L312) · [第 22 条 · 数量下限](条文补录101.lean#L106) · [23](衡水市生态环境教育促进条例.lean#L11) · [第 24 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 25 条 · 开展活动](条文补录1701.lean#L142) · [26](衡水市生态环境教育促进条例.lean#L26) · [第 27 条 · 周期办理](条文补录1201.lean#L156) · [第 28 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L146) · [第 30 条 · 罚款区间](条文补录001.lean#L779) · [第 31 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L165) · [第 32 条 · 何时开始施行](条文补录001.lean#L792) |
| [衡水市电梯安全管理条例](原文/衡水市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列两项任务](条文补录1101.lean#L195) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 数量下限](条文补录101.lean#L118) · [第 9 条 · 普遍禁止](条文补录701.lean#L118) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 鼓励事项](条文补录1501.lean#L222) · [第 12 条 · 并列原则核对](条文补录1401.lean#L26) · [第 13 条 · 数量下限](条文补录101.lean#L132) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 16 条 · 日数余量](条文补录001.lean#L805) · [第 17 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L11) · [第 18 条 · 禁止](行为规范001.lean#L319) · [第 19 条 · 禁止](行为规范001.lean#L323) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 21 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 22 条 · 日数余量](条文补录001.lean#L821) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 24 条 · 日数余量](条文补录001.lean#L836) · [第 25 条 · 分项禁止](条文补录301.lean#L365) · [26](衡水市电梯安全管理条例.lean#L13) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 29 条 · 义务](行为规范001.lean#L327) · [第 30 条 · 数量下限](条文补录101.lean#L144) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 32 条 · 任一情形](条文补录001.lean#L850) · [第 33 条 · 日数余量](条文补录001.lean#L869) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 35 条 · 义务](行为规范001.lean#L331) · [第 36 条 · 条件义务](条文补录401.lean#L275) · [第 37 条 · 义务](行为规范001.lean#L335) · [第 38 条 · 罚款区间](条文补录001.lean#L884) · [第 39 条 · 罚款区间](条文补录001.lean#L900) · [第 40 条 · 罚款上限](条文补录101.lean#L155) · [第 41 条 · 罚款上限](条文补录101.lean#L166) · [第 42 条 · 任一情形](条文补录001.lean#L913) · [第 43 条 · 任一情形](条文补录001.lean#L929) · [第 44 条 · 罚款区间](条文补录001.lean#L945) · [第 45 条 · 责令事项核对](条文补录2601.lean#L26) · [第 46 条 · 罚款区间](条文补录001.lean#L958) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 49 条 · 法律法规转致](条文补录1001.lean#L325) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L179) · [第 52 条 · 何时开始施行](条文补录001.lean#L971) |
| [衡水市节约用水管理条例](原文/衡水市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L392) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 会同职责核对](条文补录2801.lean#L104) · [第 7 条 · 并列六项任务](条文补录1101.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L342) · [第 9 条 · 义务](行为规范001.lean#L346) · [第 10 条 · 办理管理主体](条文补录2201.lean#L38) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 14 条 · 层级履行核对](条文补录4701.lean#L88) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 层级履行核对](条文补录4701.lean#L103) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 20 条 · 义务](行为规范001.lean#L350) · [第 21 条 · 支持事项](条文补录1501.lean#L236) · [第 22 条 · 明示途径核对](条文补录2701.lean#L129) · [第 23 条 · 层级履行核对](条文补录4701.lean#L118) · [第 24 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L354) · [27](衡水市节约用水管理条例.lean#L56) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 29 条 · 办理程度核对](条文补录2501.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L358) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 33 条 · 加强工作](条文补录1701.lean#L155) · [第 34 条 · 义务](行为规范001.lean#L362) · [35](衡水市节约用水管理条例.lean#L11) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 37 条 · 并列五项任务](条文补录1101.lean#L221) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 39 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 40 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [41](衡水市节约用水管理条例.lean#L27) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 44 条 · 行动优先性核对](条文补录2501.lean#L117) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 46 条 · 罚款区间](条文补录001.lean#L984) · [第 47 条 · 罚款区间](数值规则.lean#L159) · [第 48 条 · 罚款区间](条文补录001.lean#L998) · [第 49 条 · 罚款区间](条文补录001.lean#L1011) · [第 50 条 · 义务与禁止](条文补录601.lean#L209) · [第 51 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 52 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L193) · [第 53 条 · 何时开始施行](条文补录14201.lean#L70) |
| [衡水市非物质文化遗产保护条例](原文/衡水市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L408) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 8 条 · 并列两项任务](条文补录1101.lean#L234) · [第 9 条 · 并列行为核对](条文补录2301.lean#L54) · [第 10 条 · 主体许可行为](条文补录901.lean#L64) · [第 11 条 · 并列义务](条文补录401.lean#L288) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 15 条 · 可选办理依据核对](条文补录6301.lean#L26) · [16](衡水市非物质文化遗产保护条例.lean#L11) · [17](衡水市非物质文化遗产保护条例.lean#L32) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 19 条 · 加强工作](条文补录1701.lean#L181) · [第 20 条 · 支持事项](条文补录1501.lean#L250) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 23 条 · 鼓励事项](条文补录1501.lean#L264) · [第 24 条 · 义务](行为规范001.lean#L369) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 27 条 · 法律法规转致](条文补录1001.lean#L364) · [第 28 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L207) · [第 29 条 · 何时开始施行](条文补录001.lean#L1024) |
| [衡水湖水质保护条例](原文/衡水湖水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 5 条 · 主体许可行为](条文补录901.lean#L77) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 8 条 · 义务](行为规范001.lean#L376) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L380) · [第 11 条 · 义务](行为规范001.lean#L384) · [第 12 条 · 义务](行为规范001.lean#L388) · [第 13 条 · 义务](行为规范001.lean#L392) · [第 14 条 · 制定文件](条文补录1601.lean#L298) · [15](衡水湖水质保护条例.lean#L11) · [第 16 条 · 并列五项任务](条文补录1101.lean#L247) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 19 条 · 并列两项任务](条文补录1101.lean#L260) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 21 条 · 并列三项任务](条文补录1101.lean#L273) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L247) · [23](衡水湖水质保护条例.lean#L32) · [第 24 条 · 义务](行为规范001.lean#L396) · [第 25 条 · 并列义务](条文补录401.lean#L314) · [第 26 条 · 规定要求核对](条文补录1401.lean#L65) · [第 27 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 28 条 · 分项义务](条文补录301.lean#L424) · [29](衡水湖水质保护条例.lean#L61) · [第 30 条 · 分项禁止](条文补录301.lean#L444) · [第 31 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 33 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L172) · [第 35 条 · 何时开始施行](条文补录001.lean#L1037) |
