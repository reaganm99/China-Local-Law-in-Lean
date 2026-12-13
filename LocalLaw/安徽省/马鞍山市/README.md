# 马鞍山市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 583 / 583 个可计条号，其中 565 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [马鞍山市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd)

索引公布日 2017-04-21，施行日 2017-05-01。

> 第三十条　法规部分条文的修改和废止程序，适用本规定。
> 法规部分条文被修改的，应当公布修改的决定和新的法规文本；法规被废止的，除已被其他法规规定废止该法规的情形以外，应当公布废止的决定。

[第 30 条 · 法规部分条文修改和法规废止时的公布义务 · 查看 Lean 形式化](马鞍山市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规部分条文修改和法规废止时的公布义务。部分条文修改后，应公布修改决定和新法规文本。法规被废止时应公布废止决定，但由其他法规规定废止的情形除外。 -/
def Art30PublicationCompliant (partAmended amendmentPublished textPublished repealed repealedByAnother repealPublished : Bool) : Bool :=
  (!partAmended || (amendmentPublished && textPublished)) &&
    (!repealed || repealedByAnother || repealPublished)

theorem repealByAnotherRegulationPublicationException
    (partAmended amendmentPublished textPublished repealPublished : Bool) :
    Art30PublicationCompliant partAmended amendmentPublished textPublished true true repealPublished =
      (!partAmended || (amendmentPublished && textPublished)) := by
  simp [Art30PublicationCompliant]

example : Art30PublicationCompliant true true true false false false = true := by decide
example : Art30PublicationCompliant true true false false false false = false := by decide
example : Art30PublicationCompliant false false false true false false = false := by decide
example : Art30PublicationCompliant false false false true true false = true := by decide
```

</details>

### [马鞍山市健康影响评估条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3)

索引公布日 2026-08-05，施行日 2026-10-01。

> 第一条　为了落实健康优先发展战略，防范重大健康安全风险，提高公民健康水平，促进经济社会高质量发展，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的健康优先与风险防范 · 查看 Lean 形式化](马鞍山市健康影响评估条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的健康优先与风险防范。落实健康优先发展战略，并防范重大健康安全风险。 -/
def coversHealthPriorityAndPrevention (prioritizesHealth addressesMajorHealthRisks : Bool) : Bool :=
  prioritizesHealth && addressesMajorHealthRisks

theorem coversHealthPriorityAndPreventionPositive : coversHealthPriorityAndPrevention true true = true := by decide

example : coversHealthPriorityAndPrevention true true = true := by decide
example : coversHealthPriorityAndPrevention true false = false := by decide
```

</details>

> 第八条　健康影响评估应当重点评估下列内容：
> （一）公共卫生安全。可能导致人群传染病和感染性疾病的发生发展；可能加剧人群心脑血管疾病、癌症、慢性呼吸系统疾病、糖尿病等重大慢性病的发生发展；可能增加职业病危害、人群中毒和伤害发生的风险；可能增加其他突发公共卫生事件的风险。
> （二）健康环境和生活。可能对人口高质量发展造成不利影响；可能对空气、饮用水、土壤、环境卫生等健康环境和食品安全造成不利影响；可能对人群健康生活方式、社会心理健康等造成不利影响。
> （三）健康服务和保障。可能对卫生健康投入保障和医疗保险造成不利影响；可能对医疗卫生资源合理配置造成不利影响；可能对医疗卫生服务质量安全、公平性和可及性造成不利影响。
> （四）法律、法规规定的其他内容。

[第 8 条 · 健康环境评估中的空气项目 · 查看 Lean 形式化](马鞍山市健康影响评估条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康环境评估中的空气项目。关注可能对空气环境造成的不利影响。 -/
def airImpactIsAssessmentPriority (concernsAirQuality mayAdverselyAffectAir : Bool) : Bool :=
  concernsAirQuality && mayAdverselyAffectAir

theorem airImpactIsAssessmentPriorityPositive : airImpactIsAssessmentPriority true true = true := by decide

example : airImpactIsAssessmentPriority true true = true := by decide
example : airImpactIsAssessmentPriority true false = false := by decide
```

</details>

> 第十七条　有关部门和单位、个人对健康影响评估过程中知悉的国家秘密、商业秘密、个人隐私和个人信息，应当依法予以保密。

[第 17 条 · 评估过程中的个人信息保密 · 查看 Lean 形式化](马鞍山市健康影响评估条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评估过程中的个人信息保密。有关部门、单位和个人依法保密评估过程中知悉的个人信息。 -/
def requiresPersonalInformationConfidentiality (learnedDuringAssessment isPersonalInformation : Bool) : Bool :=
  learnedDuringAssessment && isPersonalInformation

theorem requiresPersonalInformationConfidentialityPositive : requiresPersonalInformationConfidentiality true true = true := by decide

example : requiresPersonalInformationConfidentiality true true = true := by decide
example : requiresPersonalInformationConfidentiality true false = false := by decide
```

</details>

> 第二十二条　本条例自2026年10月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [马鞍山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6)

索引公布日 2022-10-08，施行日 2022-10-08。

> 第八条　任何单位和个人对于违法养犬行为有权进行制止和劝阻，并可以通过12345、110电话和数字城管投诉和举报。

[第 8 条 · 单位和个人对违法养犬行为的投诉举报渠道 · 查看 Lean 形式化](马鞍山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人对违法养犬行为的投诉举报渠道。单位和个人可通过12345电话、110电话或数字城管投诉举报违法养犬行为。 -/
inductive DogKeepingReportChannel
  | hotline12345
  | hotline110
  | digitalUrbanManagement
  | other
  deriving DecidableEq

def listedDogKeepingReportChannel : DogKeepingReportChannel → Bool
  | .hotline12345 | .hotline110 | .digitalUrbanManagement => true
  | .other => false

def listedDogKeepingReportAllowed
    (unlawfulDogKeeping : Bool) (channel : DogKeepingReportChannel) : Bool :=
  unlawfulDogKeeping && listedDogKeepingReportChannel channel

theorem listedChannelAvailableForUnlawfulDogKeepingReport
    (unlawfulDogKeeping : Bool) (channel : DogKeepingReportChannel)
    (hConduct : unlawfulDogKeeping = true)
    (hChannel : channel = .hotline12345 ∨ channel = .hotline110 ∨
      channel = .digitalUrbanManagement) :
    listedDogKeepingReportAllowed unlawfulDogKeeping channel = true := by
  rcases hChannel with h | h | h <;>
    simp [listedDogKeepingReportAllowed, listedDogKeepingReportChannel, hConduct, h]

example : listedDogKeepingReportAllowed true .hotline12345 = true := by decide
example : listedDogKeepingReportAllowed true .other = false := by decide
example : listedDogKeepingReportAllowed false .digitalUrbanManagement = false := by decide
```

</details>

> 第九条　本市行政区域内，对犬只依法实行狂犬病免疫制度。犬只犬龄满三个月或者免疫间隔期满前，养犬人应当携带犬只到犬只免疫点进行狂犬病疫苗免疫接种，取得犬只狂犬病免疫证明。

[第 9 条 · 本市行政区域内犬只的养犬人 · 查看 Lean 形式化](马鞍山市养犬管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内犬只的养犬人。犬龄满三个月或免疫间隔即将届满时，养犬人须取得犬只狂犬病免疫证明。仅建模证明义务。 -/
def «犬只免疫证明应取得» («在本市» : Bool) («犬龄月数» : Nat)
    («免疫间隔即将届满» : Bool) : Prop :=
  «在本市» = true ∧ (3 ≤ «犬龄月数» ∨ «免疫间隔即将届满» = true)

theorem certificate_due_at_three_months :
    «犬只免疫证明应取得» true 3 false := by
  unfold «犬只免疫证明应取得»
  decide

example : «犬只免疫证明应取得» true 2 true := by
  unfold «犬只免疫证明应取得»
  decide

example : ¬ «犬只免疫证明应取得» true 2 false := by
  unfold «犬只免疫证明应取得»
  decide

example : ¬ «犬只免疫证明应取得» false 3 true := by
  unfold «犬只免疫证明应取得»
  decide
```

</details>

> 第二十四条　从事犬只养殖、销售、诊疗、美容等经营活动的，应当符合有关法律、法规规定的条件，依法办理工商登记、防疫、检疫等有关手续，不得影响公共秩序、市容环境卫生和他人正常生活，并如实记录犬只的品种、数量和流向，接受管理部门的监督检查。
> 禁止在重点管理区从事犬只经营性养殖活动。

[第 24 条 · 第二款规定的重点管理区犬只经营性养殖活动 · 查看 Lean 形式化](马鞍山市养犬管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的重点管理区犬只经营性养殖活动。重点管理区禁止从事犬只经营性养殖活动。 -/
def dogBreedingProhibitedBySecondParagraph
    (inKeyManagementArea dogBreeding forBusiness : Bool) : Bool :=
  inKeyManagementArea && dogBreeding && forBusiness

theorem keyManagementAreaProhibitsCommercialDogBreeding
    (inKeyManagementArea dogBreeding forBusiness : Bool)
    (hArea : inKeyManagementArea = true) (hBreeding : dogBreeding = true)
    (hBusiness : forBusiness = true) :
    dogBreedingProhibitedBySecondParagraph inKeyManagementArea dogBreeding forBusiness = true := by
  simp [dogBreedingProhibitedBySecondParagraph, hArea, hBreeding, hBusiness]

example : dogBreedingProhibitedBySecondParagraph true true true = true := by decide
example : dogBreedingProhibitedBySecondParagraph false true true = false := by decide
example : dogBreedingProhibitedBySecondParagraph true true false = false := by decide
```

</details>

### [马鞍山市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e)

索引公布日 2021-12-27，施行日 2022-05-01。

> 第二十七条　政府投资举办的养老机构应当坚持公益属性，在保障特困人员集中供养需求的前提下，优先为经济困难的失能老年人、计划生育特殊家庭老年人等政府养老扶助对象提供免费或者低收费托养服务，剩余床位可以向社会开放，收益全部用于公益性养老服务。

[第 27 条 · 政府投资举办的养老机构开放剩余床位后的收益用途 · 查看 Lean 形式化](马鞍山市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资举办的养老机构开放剩余床位后的收益用途。在保障特困人员集中供养需求的前提下，优先提供免费或者低收费托养服务后剩余的床位可以向社会开放。模型仅检查已经开放这类剩余床位时的公益用途要求。 -/
def Art27RevenueCompliant (governmentRun surplusBedsOpened allRevenueForPublicWelfare : Bool) : Bool :=
  !(governmentRun && surplusBedsOpened) || allRevenueForPublicWelfare

theorem publicBedRevenueForPublicWelfare (useForPublicWelfare : Bool)
    (h : Art27RevenueCompliant true true useForPublicWelfare = true) :
    useForPublicWelfare = true := by
  simpa [Art27RevenueCompliant] using h

example : Art27RevenueCompliant true true true = true := by decide
example : Art27RevenueCompliant true true false = false := by decide
example : Art27RevenueCompliant true false false = true := by decide
```

</details>

> 第四十九条　养老服务组织聘用的执业医师、注册护士和医技人员等专业技术人员，在职业等级评定、注册考核、职称评定以及职业技能水平评价等方面享受与其他医疗机构内执业的同类专业技术人员同等待遇。

[第 49 条 · 养老服务组织聘用的执业医师、注册护士、医技人员及其他专业技术人员 · 查看 Lean 形式化](马鞍山市养老服务促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务组织聘用的执业医师、注册护士、医技人员及其他专业技术人员。相关人员在职业等级评定、注册考核、职称评定、职业技能水平评价等方面，享有与其他医疗机构内执业的同类人员同等待遇。 -/
inductive «人员类别» where
  | «执业医师» | «注册护士» | «医技人员» | «其他专业技术人员» | «非专业技术人员»
  deriving DecidableEq

inductive «待遇事项» where
  | «职业等级评定» | «注册考核» | «职称评定» | «职业技能水平评价»
  | «其他同类事项» | «无关事项»
  deriving DecidableEq

def «应享同等待遇» («养老服务组织聘用» : Bool) («人员» : «人员类别»)
    («对照者在其他医疗机构执业» «对照者同类» : Bool) («事项» : «待遇事项») : Prop :=
  «养老服务组织聘用» = true ∧ «人员» ≠ .«非专业技术人员» ∧
  «对照者在其他医疗机构执业» = true ∧ «对照者同类» = true ∧ «事项» ≠ .«无关事项»

theorem nurse_skill_evaluation_parity :
    «应享同等待遇» true .«注册护士» true true .«职业技能水平评价» := by
  unfold «应享同等待遇»
  decide

example : «应享同等待遇» true .«执业医师» true true .«职称评定» := by
  unfold «应享同等待遇»
  decide

example : ¬ «应享同等待遇» true .«医技人员» true false .«注册考核» := by
  unfold «应享同等待遇»
  decide
```

</details>

### [马鞍山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073)

索引公布日 2019-10-16，施行日 2020-01-01。

> 第十一条　鼓励和支持无偿献血，捐献造血干细胞、遗体、人体器官（组织）的行为。
> 尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。

[第 11 条 · 本条所列捐献的捐献人 · 查看 Lean 形式化](马鞍山市文明行为促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条所列捐献的捐献人。对捐献人的捐献意愿、捐献行为和人格尊严均予尊重和保护。仅建模第二款。 -/
structure «捐献人保障» where
  «尊重意愿» : Bool
  «保护意愿» : Bool
  «尊重行为» : Bool
  «保护行为» : Bool
  «尊重人格尊严» : Bool
  «保护人格尊严» : Bool

def «满足捐献人保障» («保障» : «捐献人保障») : Prop :=
  «保障».«尊重意愿» = true ∧ «保障».«保护意愿» = true ∧
  «保障».«尊重行为» = true ∧ «保障».«保护行为» = true ∧
  «保障».«尊重人格尊严» = true ∧ «保障».«保护人格尊严» = true

theorem donor_dignity_is_required («保障» : «捐献人保障»)
    (h : «满足捐献人保障» «保障») :
    «保障».«尊重人格尊严» = true ∧ «保障».«保护人格尊严» = true :=
  h.2.2.2.2

example : «满足捐献人保障» ⟨true, true, true, true, true, true⟩ := by
  unfold «满足捐献人保障»
  decide

example : ¬ «满足捐献人保障» ⟨true, true, true, true, true, false⟩ := by
  unfold «满足捐献人保障»
  decide
```

</details>

> 第三十三条　物业服务企业应当对物业管理区域内禁止的不文明行为，及时予以劝阻、制止，劝阻、制止无效的，应当及时向有关行政主管部门报告。

[第 33 条 · 物业管理区域内禁止的不文明行为 · 查看 Lean 形式化](马鞍山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内禁止的不文明行为。物业服务企业应当及时劝阻、制止，措施无效时应当及时向有关行政主管部门报告。 -/
def propertyInterventionRequired (insideManagedArea prohibitedConduct : Bool) : Bool :=
  insideManagedArea && prohibitedConduct

def propertyReportRequired
    (insideManagedArea prohibitedConduct interventionUnsuccessful : Bool) : Bool :=
  propertyInterventionRequired insideManagedArea prohibitedConduct && interventionUnsuccessful

theorem propertyCompanyMustReportAfterUnsuccessfulIntervention
    (insideManagedArea prohibitedConduct interventionUnsuccessful : Bool)
    (hArea : insideManagedArea = true) (hConduct : prohibitedConduct = true)
    (hIntervention : interventionUnsuccessful = true) :
    propertyReportRequired insideManagedArea prohibitedConduct interventionUnsuccessful = true := by
  simp [propertyReportRequired, propertyInterventionRequired, hArea, hConduct, hIntervention]

example : propertyReportRequired true true true = true := by decide
example : propertyReportRequired true true false = false := by decide
example : propertyReportRequired false true true = false := by decide
```

</details>

> 第三十四条　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报。
> 市、县（区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密。

[第 34 条 · 市、县（区）人民政府对不文明行为的投诉举报 · 查看 Lean 形式化](马鞍山市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府对不文明行为的投诉举报。市、县（区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，及时查处、反馈结果，并为投诉人、举报人保密。 -/
def confidentialityRequired (uncivilConduct complaintReceived reportReceived : Bool) : Bool :=
  uncivilConduct && (complaintReceived || reportReceived)

theorem complaintOrReportTriggersConfidentiality
    (uncivilConduct complaintReceived reportReceived : Bool)
    (hConduct : uncivilConduct = true)
    (hSubmission : complaintReceived = true ∨ reportReceived = true) :
    confidentialityRequired uncivilConduct complaintReceived reportReceived = true := by
  rcases hSubmission with hComplaint | hReport
  · simp [confidentialityRequired, hConduct, hComplaint]
  · simp [confidentialityRequired, hConduct, hReport]

example : confidentialityRequired true true false = true := by decide
example : confidentialityRequired true false true = true := by decide
example : confidentialityRequired true false false = false := by decide
example : confidentialityRequired false true true = false := by decide
```

</details>

### [马鞍山市文物保护条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f)

索引公布日 2022-06-01，施行日 2022-10-01。

> 第十八条　国有不可移动文物由使用人负责修缮、保养；非国有不可移动文物由所有人负责修缮、保养。不可移动文物所有权不明确、国有不可移动文物无使用人或者使用人不明确的，所在地县级人民政府负责修缮、保养。

[第 18 条 · 不可移动文物修缮和保养责任 · 查看 Lean 形式化](马鞍山市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动文物修缮和保养责任。权属不明或国有文物无明确使用人时，由所在地县级人民政府负责 -/
inductive RelicOwnership where
  | state | nonState | unclear
  deriving DecidableEq

inductive RelicUser where
  | identified | absent | unclear
  deriving DecidableEq

inductive RelicMaintainer where
  | user | owner | countyGovernment
  deriving DecidableEq

def relicMaintainer : RelicOwnership → RelicUser → RelicMaintainer
  | .state, .identified => .user
  | .state, _ => .countyGovernment
  | .nonState, _ => .owner
  | .unclear, _ => .countyGovernment

theorem stateRelicWithoutIdentifiedUserUsesCounty (user : RelicUser)
    (h : user ≠ .identified) : relicMaintainer .state user = .countyGovernment := by
  cases user with
  | identified => exact False.elim (h rfl)
  | absent => rfl
  | unclear => rfl

example : relicMaintainer .unclear .identified = .countyGovernment := rfl
example : relicMaintainer .nonState .absent ≠ .countyGovernment := by decide
```

</details>

### [马鞍山市机动车停车管理规定](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8)

索引公布日 2025-09-30，施行日 2026-05-01。

> 第二条　本规定适用于本市行政区域内的停车设施规划、建设和停车行为管理活动。
> 公共交通车辆、道路客货运输车辆、危险品运输车辆、工程运输车辆等专用车辆的停车管理，按照国家和省、市有关规定执行。

[第 2 条 · 本市停车管理活动与专用车辆例外 · 查看 Lean 形式化](马鞍山市机动车停车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市停车管理活动与专用车辆例外。本市停车设施规划、建设和停车行为纳入本规定，专用车辆停车管理依有关规定执行 -/
inductive ParkingActivity where
  | planning | construction | parking
  deriving DecidableEq

inductive ParkingRule where
  | thisProvision | relevantRules | outsideScope
  deriving DecidableEq

def parkingRule (inCity specialVehicle : Bool) (activity : ParkingActivity) : ParkingRule :=
  if !inCity then .outsideScope
  else if activity == .parking && specialVehicle then .relevantRules
  else .thisProvision

theorem specialParkingUsesApplicableRules :
    parkingRule true true .parking = .relevantRules := rfl

example : parkingRule true false .parking = .thisProvision := rfl
example : parkingRule false false .construction ≠ .thisProvision := by decide
```

</details>

### [马鞍山市气象灾害防御规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8)

索引公布日 2024-12-03，施行日 2025-05-01。

> 第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》和有关法律、行政法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的减灾与生命财产保障 · 查看 Lean 形式化](马鞍山市气象灾害防御规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的减灾与生命财产保障。加强气象灾害防御以减轻灾害损失、保障生命财产安全。 -/
def coversWeatherProtectionPurposes (reducesDisasterLoss protectsLivesAndProperty : Bool) : Bool :=
  reducesDisasterLoss && protectsLivesAndProperty

theorem coversWeatherProtectionPurposesPositive : coversWeatherProtectionPurposes true true = true := by decide

example : coversWeatherProtectionPurposes true true = true := by decide
example : coversWeatherProtectionPurposes true false = false := by decide
```

</details>

> 第四条　市、县气象主管机构负责本行政区域内气象灾害的监测、预报、预警，以及人工影响天气作业、气候可行性论证、雷电灾害防御等管理、服务和监督工作，协同有关部门依法做好气象衍生、次生灾害的防御工作。
> 未设立气象主管机构的区人民政府、开发区（园区）管委会应当指定有关部门或者安排有关人员配合市气象主管机构做好气象灾害防御工作。
> 应急管理部门负责指导气象灾害引发的安全生产类、自然灾害类应急救援，依法核查和统一发布灾情。
> 教育、公安、民政、住房和城乡建设、交通运输、农业农村、水利、自然资源和规划、通信、电力等部门和单位按照职责分工做好气象灾害防御工作。

[第 4 条 · 无气象主管机构的区政府和园区管委会 · 查看 Lean 形式化](马鞍山市气象灾害防御规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无气象主管机构的区政府和园区管委会。相关机关无气象主管机构的，应指定部门或安排人员配合。 -/
def requiresWeatherLiaisonAssignment (isDistrictOrParkAuthority lacksMeteorologicalAuthority : Bool) : Bool :=
  isDistrictOrParkAuthority && lacksMeteorologicalAuthority

theorem requiresWeatherLiaisonAssignmentPositive : requiresWeatherLiaisonAssignment true true = true := by decide

example : requiresWeatherLiaisonAssignment true true = true := by decide
example : requiresWeatherLiaisonAssignment true false = false := by decide
```

</details>

> 第十五条　各级人民政府及其有关部门应当根据气象灾害的危害程度，依法采取下列应急处置措施：
> （一）标明危险区域，划定警戒区，实行交通管制；
> （二）组织人员撤离、疏散，转移重要财产；
> （三）关闭或者限制使用易受气象灾害危害的场所；
> （四）决定停工、停业、停课；
> （五）启用应急救援物资储备和避难场所，实施医疗救护和卫生防疫等；
> （六）开展气象因素引发的衍生、次生灾害监测；
> （七）法律、法规规定的其他措施。

[第 15 条 · 灾害应急处置中的关闭或限用场所 · 查看 Lean 形式化](马鞍山市气象灾害防御规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灾害应急处置中的关闭或限用场所。政府和有关部门根据危害程度依法关闭或限用易受危害场所。 -/
def siteClosureOrRestrictionApplies (isVulnerableSite hazardSeverityWarrantsAction : Bool) : Bool :=
  isVulnerableSite && hazardSeverityWarrantsAction

theorem siteClosureOrRestrictionAppliesPositive : siteClosureOrRestrictionApplies true true = true := by decide

example : siteClosureOrRestrictionApplies true true = true := by decide
example : siteClosureOrRestrictionApplies true false = false := by decide
```

</details>

### [马鞍山市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第二十二条　城市道路广场、公园绿地、排水防涝设施、城市水系等市政基础设施项目的海绵设施由有关主管部门或者其委托的单位运行维护。
> 公共建筑、住宅小区、工业项目等其他项目的海绵设施由所有权人或者其委托的单位运行维护。

[第 22 条 · 海绵设施运行维护 · 查看 Lean 形式化](马鞍山市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵设施运行维护。市政基础设施由有关主管部门或受托单位负责，其他项目由所有权人或受托单位负责 -/
inductive SpongeProject where
  | municipal | other
  deriving DecidableEq

inductive SpongeMaintainer where
  | competentDepartment | owner | departmentDelegate | ownerDelegate
  deriving DecidableEq

def mayMaintainSpongeFacility : SpongeProject → SpongeMaintainer → Bool
  | .municipal, .competentDepartment | .municipal, .departmentDelegate => true
  | .other, .owner | .other, .ownerDelegate => true
  | _, _ => false

theorem municipalFacilitiesMayUseDelegate :
    mayMaintainSpongeFacility .municipal .departmentDelegate = true := rfl

example : mayMaintainSpongeFacility .other .ownerDelegate = true := rfl
example : mayMaintainSpongeFacility .other .departmentDelegate = false := rfl
```

</details>

### [马鞍山市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277)

索引公布日 2019-01-03，施行日 2019-02-01。

> 第一条　为了保障公共安全和人身、财产安全，维护社会秩序，减少环境污染，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的社会秩序与环境保护 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的社会秩序与环境保护。维护社会秩序并减少环境污染。 -/
def coversOrderAndPollutionPurposes (maintainsPublicOrder reducesPollution : Bool) : Bool :=
  maintainsPublicOrder && reducesPollution

theorem coversOrderAndPollutionPurposesPositive : coversOrderAndPollutionPurposes true true = true := by decide

example : coversOrderAndPollutionPurposes true true = true := by decide
example : coversOrderAndPollutionPurposes true false = false := by decide
```

</details>

> 第三条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火药等物品。

[第 3 条 · 定义中成品的明示纳入 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中成品的明示纳入。烟花爆竹制品是本条例明示纳入的类别之一。 -/
def finishedProductClassification (isFinishedFireworksProduct : Bool) : Option Bool :=
  if isFinishedFireworksProduct then some true else none

theorem finishedProductIncluded : finishedProductClassification true = some true := by decide

example : finishedProductClassification true = some true := by decide
example : finishedProductClassification false = none := by decide
```

</details>

> 第四条　本市花山区、雨山区行政区域内禁止燃放烟花爆竹。
> 含山县、和县、当涂县、博望区人民政府在本行政区域内，依法确定禁止燃放烟花爆竹的时段、场所、区域。

[第 4 条 · 花山区、雨山区内的行政禁放 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 花山区、雨山区内的行政禁放。在花山区或雨山区行政区域内禁止燃放。 -/
def fixedDistrictProhibition (inHuashan inYushan : Bool) : Bool :=
  inHuashan || inYushan

theorem fixedDistrictProhibitionPositive : fixedDistrictProhibition true false = true := by decide

example : fixedDistrictProhibition true false = true := by decide
example : fixedDistrictProhibition false false = false := by decide
```

</details>

> 第五条　黄色及以上等级重污染天气预警期间，本市行政区域全面禁止燃放烟花爆竹。重污染天气预警信息由市人民政府按照规定程序向社会公布。

[第 5 条 · 重污染预警期间的行政禁放 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染预警期间的行政禁放。在本市范围内，黄色及以上重污染预警期间全面禁放。 -/
def citywideAlertProhibition (inCity yellowOrHigherAlertActive : Bool) : Bool :=
  inCity && yellowOrHigherAlertActive

theorem citywideAlertProhibitionPositive : citywideAlertProhibition true true = true := by decide

example : citywideAlertProhibition true true = true := by decide
example : citywideAlertProhibition true false = false := by decide
```

</details>

> 第六条　在禁止燃放烟花爆竹区域和场所，禁止销售烟花爆竹。

[第 6 条 · 禁放地点的销售禁令 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放地点的销售禁令。禁放区域和场所禁止销售烟花爆竹。 -/
def saleProhibitedAtRestrictedLocation (isFireworksSale isRestrictedLocation : Bool) : Bool :=
  isFireworksSale && isRestrictedLocation

theorem saleProhibitedAtRestrictedLocationPositive : saleProhibitedAtRestrictedLocation true true = true := by decide

example : saleProhibitedAtRestrictedLocation true true = true := by decide
example : saleProhibitedAtRestrictedLocation true false = false := by decide
```

</details>

> 第七条　禁止携带烟花爆竹搭乘公共交通工具。
> 禁止邮寄烟花爆竹，禁止在托运的行李、包裹、邮件中夹带烟花爆竹。

[第 7 条 · 公共交通的行政禁令 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通的行政禁令。禁止携带烟花爆竹搭乘公共交通工具。 -/
def carriageOnPublicTransportProhibited (carriesFireworks usesPublicTransport : Bool) : Bool :=
  carriesFireworks && usesPublicTransport

theorem carriageOnPublicTransportProhibitedPositive : carriageOnPublicTransportProhibited true true = true := by decide

example : carriageOnPublicTransportProhibited true true = true := by decide
example : carriageOnPublicTransportProhibited true false = false := by decide
```

</details>

> 第十条　各级人民政府及其有关部门、街道办事处、村（居）民委员会，以及企事业单位、社会团体、学校应当开展禁止燃放烟花爆竹的宣传教育活动。
> 广播、电视、报刊、互联网等媒体，应当开展禁止燃放烟花爆竹的公益性宣传工作。
> 未成年人的监护人应当对未成年人进行禁止燃放烟花爆竹的教育和监管。

[第 10 条 · 媒体的公益宣传义务 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体的公益宣传义务。广播、电视、报刊、互联网等媒体应当开展禁放公益性宣传。 -/
def mediaSatisfiesPublicityDuty (isMediaOutlet publicizesProhibition : Bool) : Bool :=
  isMediaOutlet && publicizesProhibition

theorem mediaSatisfiesPublicityDutyPositive : mediaSatisfiesPublicityDuty true true = true := by decide

example : mediaSatisfiesPublicityDuty true true = true := by decide
example : mediaSatisfiesPublicityDuty true false = false := by decide
```

</details>

> 第十一条　村（居）民委员会，从事物业服务、婚丧喜庆服务以及宾馆、酒店的经营者，对服务对象或者服务区域违法燃放烟花爆竹的行为，应当及时予以劝阻，劝阻无效的应当及时向公安部门举报。

[第 11 条 · 违法燃放劝阻无效后的举报 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法燃放劝阻无效后的举报。规定主体对相关违法行为劝阻无效后应及时举报。 -/
def mustReportAfterFailedIntervention (isCoveredPartyAndIncident interventionFailed : Bool) : Bool :=
  isCoveredPartyAndIncident && interventionFailed

theorem mustReportAfterFailedInterventionPositive : mustReportAfterFailedIntervention true true = true := by decide

example : mustReportAfterFailedIntervention true true = true := by decide
example : mustReportAfterFailedIntervention true false = false := by decide
```

</details>

> 第十三条　逢重大公共活动，确需在花山区、雨山区行政区域内举办焰火晚会或者其他大型焰火燃放活动的，应当经市人民政府同意后，由主办单位依照法律、法规的规定申请许可；属于县（区）人民政府确定的禁止燃放烟花爆竹区域、场所、时段的，应当经县（区）人民政府同意后，由主办单位依照法律、法规的规定申请许可。

[第 13 条 · 花山、雨山重大公共活动的许可程序 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 花山、雨山重大公共活动的许可程序。确需在两区举办大型焰火活动的，主办方须在市政府同意后依法申请。 -/
def cityConsentThenPermitApplication (priorCityConsent organizerAppliesForPermit : Bool) : Bool :=
  priorCityConsent && organizerAppliesForPermit

theorem cityConsentThenPermitApplicationPositive : cityConsentThenPermitApplication true true = true := by decide

example : cityConsentThenPermitApplication true true = true := by decide
example : cityConsentThenPermitApplication true false = false := by decide
```

</details>

> 第十九条　在禁止燃放烟花爆竹管理工作中负有责任的单位及其工作人员，有下列行为之一的，由有关部门对主要负责人、直接责任人，依法给予处分。
> （一）不履行禁止燃放烟花爆竹管理职责的；
> （二）对举报人的举报不受理、不及时调查处理的；
> （三）对不符合法定条件的许可申请予以许可的；
> （四）对违反本条例规定应予处罚的违法行为不处罚的；
> （五）违法实施行政处罚的；
> （六）其他违法行为。

[第 19 条 · 举报处理失职的行政处分 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理失职的行政处分。负有责任的单位及其人员不受理举报或未及时调查处理，触发依法处分。 -/
def complaintMishandlingTriggersDiscipline (hasManagementResponsibility mishandledReport : Bool) : Bool :=
  hasManagementResponsibility && mishandledReport

theorem complaintMishandlingTriggersDisciplinePositive : complaintMishandlingTriggersDiscipline true true = true := by decide

example : complaintMishandlingTriggersDiscipline true true = true := by decide
example : complaintMishandlingTriggersDiscipline true false = false := by decide
```

</details>

> 第二十一条　在禁止燃放烟花爆竹的区域、场所、时段内，施放电子礼炮等烟花爆竹替代物品，造成环境污染的，依照有关法律、法规的规定处罚。

[第 21 条 · 禁放限制内的替代物污染处罚 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放限制内的替代物污染处罚。禁放区域、场所、时段内施放替代物并造成污染的，依相关规定处罚。 -/
def pollutingSubstituteTriggersPenalty (withinDischargeRestriction substituteDischargeCausedPollution : Bool) : Bool :=
  withinDischargeRestriction && substituteDischargeCausedPollution

theorem pollutingSubstituteTriggersPenaltyPositive : pollutingSubstituteTriggersPenalty true true = true := by decide

example : pollutingSubstituteTriggersPenalty true true = true := by decide
example : pollutingSubstituteTriggersPenalty true false = false := by decide
```

</details>

> 第二十二条　本条例自2019年2月1日起施行。
> — 1 —

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](马鞍山市燃放烟花爆竹管理条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按条文明定日期起算。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (day : Nat) : Bool :=
  20190201 ≤ day

theorem commencementDay : onOrAfterCommencement 20190201 = true := by decide

example : onOrAfterCommencement 20190201 = true := by decide
example : onOrAfterCommencement 20190131 = false := by decide
```

</details>

### [马鞍山市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二十五条　从事生活垃圾经营性收集、运输和处理的企业，应当依法取得生活垃圾经营性收集、运输和处置服务许可证，签订收集、运输、处理经营协议，并遵守国家和省市有关规定。从事有害垃圾贮存、处理的单位还应当取得危险废物经营许可证。

[第 25 条 · 从事生活垃圾经营性收集、运输和处理的企业 · 查看 Lean 形式化](马鞍山市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从事生活垃圾经营性收集、运输和处理的企业。企业须取得生活垃圾经营性收集、运输和处置服务许可证，签订经营协议并遵守相关规定。从事有害垃圾贮存、处理的，还须取得危险废物经营许可证。 -/
def Art25EnterpriseCompliant (serviceLicense agreement followsRules hazardousWaste hazardousLicense : Bool) : Bool :=
  serviceLicense && agreement && followsRules && (!hazardousWaste || hazardousLicense)

theorem hazardousWasteRequiresAdditionalLicense (hazardousLicense : Bool) :
    Art25EnterpriseCompliant true true true true hazardousLicense = hazardousLicense := by
  simp [Art25EnterpriseCompliant]

example : Art25EnterpriseCompliant true true true true true = true := by decide
example : Art25EnterpriseCompliant true true true true false = false := by decide
example : Art25EnterpriseCompliant true true true false false = true := by decide
```

</details>

> 第二十九条　生活垃圾处理单位应当遵守下列规定：
> （一）按照规定配置生活垃圾处理设施设备以及管理人员和操作人员，保持设施设备正常运行。
> （二）建立处理台帐，记录每日生活垃圾的运输单位、种类、数量，并按照规定报送数据、报表等。
> （三）制定生活垃圾分类处理应急方案，并报市、县城市管理行政主管部门备案。
> （四）配套建设相应的参观、宣传设施，接待社会公众参观、访问。
> （五）不得擅自停业、歇业。
> （六）法律、法规的其他规定。

[第 29 条 · 生活垃圾处理单位的台账与报送义务 · 查看 Lean 形式化](马鞍山市生活垃圾分类管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾处理单位的台账与报送义务。模型涵盖第二项。单位应建立处理台账，记录每日生活垃圾的运输单位、种类和数量，并按规定报送数据和报表等。 -/
def Art29LedgerCompliant (ledger transporters categories quantities reports : Bool) : Bool :=
  ledger && transporters && categories && quantities && reports

theorem processingLedgerRequiresAllDailyFields (transporters categories quantities : Bool) :
    Art29LedgerCompliant true transporters categories quantities true =
      (transporters && categories && quantities) := by
  simp [Art29LedgerCompliant]

example : Art29LedgerCompliant true true true true true = true := by decide
example : Art29LedgerCompliant true true true false true = false := by decide
```

</details>

### [马鞍山市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640)

国家库镜像公布日 2023-04-12，施行日 2023-06-01。

> 第二十八条　电梯维护保养单位接到电梯困人报告应当及时到达现场实施救援，城区范围内到达时间不得超过三十分钟，其他区域不得超过一小时。

[第 28 条 · 维护保养人员到场时限 · 查看 Lean 形式化](马鞍山市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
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

### [马鞍山市采石风景名胜区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d)

索引公布日 2019-04-18，施行日 2019-07-01。

> 第十三条　风景名胜区内的建设活动，应当符合规划要求，体现地方特色。建设项目的布局、高度、体量、造型、风格和色调等，应当与周围景观和环境相协调。
> 建设项目施工过程中，建设单位、施工单位应当采取有效措施，保护好周围景物、水体、林草植被、野生动植物资源和地形地貌；施工结束后，应当及时清理场地，恢复环境原貌。

[第 13 条 · 风景名胜区内建设活动的规划和景观协调要求 · 查看 Lean 形式化](马鞍山市采石风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区内建设活动的规划和景观协调要求。模型涵盖第一款。建设活动应符合规划、体现地方特色，建设项目的布局等应与周围景观和环境协调。 -/
def Art13DesignCompliant (inScenicArea meetsPlan localCharacter harmonious : Bool) : Bool :=
  !inScenicArea || (meetsPlan && localCharacter && harmonious)

theorem planningCompliancePreservesDesignDuties (localCharacter harmonious : Bool) :
    Art13DesignCompliant true true localCharacter harmonious = (localCharacter && harmonious) := by
  simp [Art13DesignCompliant]

example : Art13DesignCompliant true true true true = true := by decide
example : Art13DesignCompliant true true true false = false := by decide
```

</details>

### [马鞍山市院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第一条　为了加强院前医疗急救体系建设，规范院前医疗急救行为，提高院前医疗急救水平，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 体系建设和行为规范的立法目的 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体系建设和行为规范的立法目的。加强院前医疗急救体系建设并规范相关行为。 -/
def coversEmergencySystemPurposes (buildsEmergencySystem standardizesEmergencyConduct : Bool) : Bool :=
  buildsEmergencySystem && standardizesEmergencyConduct

theorem coversEmergencySystemPurposesPositive : coversEmergencySystemPurposes true true = true := by decide

example : coversEmergencySystemPurposes true true = true := by decide
example : coversEmergencySystemPurposes true false = false := by decide
```

</details>

> 第四条　卫生健康管理部门为院前医疗急救工作的主管部门，负责本行政区域内院前医疗急救的组织协调和监督管理等工作。

[第 4 条 · 主管部门的组织协调和监督管理 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门的组织协调和监督管理。卫生健康管理部门承担本行政区域内相关组织协调和监督管理。 -/
def fallsUnderHealthAuthority (withinJurisdiction isCoordinationOrOversight : Bool) : Bool :=
  withinJurisdiction && isCoordinationOrOversight

theorem fallsUnderHealthAuthorityPositive : fallsUnderHealthAuthority true true = true := by decide

example : fallsUnderHealthAuthority true true = true := by decide
example : fallsUnderHealthAuthority true false = false := by decide
```

</details>

> 第五条　鼓励单位和个人通过公益捐赠、志愿服务等方式，支持院前医疗急救事业发展，参与院前医疗急救服务。
> 对在院前医疗急救工作中做出显著成绩的单位和个人，按照规定给予表彰和奖励。

[第 5 条 · 突出贡献的表彰奖励 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献的表彰奖励。对做出显著成绩的单位和个人按照规定给予表彰和奖励。 -/
def eligibleForEmergencyRecognition (isOrganizationOrPerson madeSignificantContribution : Bool) : Bool :=
  isOrganizationOrPerson && madeSignificantContribution

theorem eligibleForEmergencyRecognitionPositive : eligibleForEmergencyRecognition true true = true := by decide

example : eligibleForEmergencyRecognition true true = true := by decide
example : eligibleForEmergencyRecognition true false = false := by decide
```

</details>

> 第七条　本市院前医疗急救体系包括：
> （一）市紧急救援中心；
> （二）急救网络医院；
> （三）急救站；
> （四）接诊医疗机构。
> 急救网络医院，是指接受市紧急救援中心指令，承担院前医疗急救任务的医疗机构，由卫生健康管理部门在本行政区域内二级以上医院、具有医疗急救服务能力的其他医疗机构中确定并向社会公布。
> 急救站，是指根据相关规划分别由市紧急救援中心、急救网络医院设置，具体开展院前医疗急救服务的单位。
> 接诊医疗机构，是指设置急诊科室并实行二十四小时接诊的医疗机构。
> 积极推动陆地、水面、空中等多方位、立体化救护网络体系建设。

[第 7 条 · 急救网络医院的确定及公布 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救网络医院的确定及公布。卫生健康管理部门确定急救网络医院并向社会公布。 -/
def networkHospitalDesignationPublicized (designatedByHealthAuthority publiclyAnnounced : Bool) : Bool :=
  designatedByHealthAuthority && publiclyAnnounced

theorem networkHospitalDesignationPublicizedPositive : networkHospitalDesignationPublicized true true = true := by decide

example : networkHospitalDesignationPublicized true true = true := by decide
example : networkHospitalDesignationPublicized true false = false := by decide
```

</details>

> 第九条　急救网络医院做好下列工作：
> （一）根据国家、省、市院前医疗急救机构设置标准和院前医疗急救服务协议设立急救站；
> （二）服从市紧急救援中心的指挥调度，承担指定的院前医疗急救任务；
> （三）按照相关规定做好院前医疗急救资料和信息的登记、保管、上报工作；
> （四）定期开展急救医师、护士和驾驶员的急救知识、技能培训和演练；
> （五）法律、法规规定的其他职责。

[第 9 条 · 急救网络医院的资料管理职责 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救网络医院的资料管理职责。急救网络医院按照规定完成资料和信息登记、保管和上报。 -/
def hospitalSatisfiesRecordsDuty (isNetworkHospital registersRetainsAndReportsRecords : Bool) : Bool :=
  isNetworkHospital && registersRetainsAndReportsRecords

theorem hospitalSatisfiesRecordsDutyPositive : hospitalSatisfiesRecordsDuty true true = true := by decide

example : hospitalSatisfiesRecordsDuty true true = true := by decide
example : hospitalSatisfiesRecordsDuty true false = false := by decide
```

</details>

> 第十五条　市紧急救援中心应当设置与院前医疗急救呼叫量相适应的“120”呼叫线路和调度席位，配备急救调度人员，实行二十四小时值班制度，及时接听呼救电话，发出调度指令，不得拒绝或者拖延受理呼救。
> 急救调度人员应当经过专业知识和技能培训考核，掌握地理信息、医疗资源分布等基本情况，具备专业的指挥调度能力。

[第 15 条 · 市紧急救援中心的值班制度 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市紧急救援中心的值班制度。市紧急救援中心实行二十四小时值班。 -/
def centerSatisfiesDutyCoverage (isCityRescueCenter providesRoundTheClockCoverage : Bool) : Bool :=
  isCityRescueCenter && providesRoundTheClockCoverage

theorem centerSatisfiesDutyCoveragePositive : centerSatisfiesDutyCoverage true true = true := by decide

example : centerSatisfiesDutyCoverage true true = true := by decide
example : centerSatisfiesDutyCoverage true false = false := by decide
```

</details>

> 第十六条　急救调度人员接听“120”急救电话时，应当询问患者所处位置、病情和联系方式等基本信息。
> 任何人不得实施恶意拨打“120”急救电话、谎报呼救信息等非法占用“120”线路资源的行为。

[第 16 条 · 非法占用呼叫资源的禁止性规定 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法占用呼叫资源的禁止性规定。禁止通过恶意拨打或谎报呼救信息非法占用呼叫资源。 -/
def maliciousEmergencyCallProhibited (usesEmergencyCallLine isMaliciousOrFalseCall : Bool) : Bool :=
  usesEmergencyCallLine && isMaliciousOrFalseCall

theorem maliciousEmergencyCallProhibitedPositive : maliciousEmergencyCallProhibited true true = true := by decide

example : maliciousEmergencyCallProhibited true true = true := by decide
example : maliciousEmergencyCallProhibited true false = false := by decide
```

</details>

> 第二十条　救护车执行院前医疗急救任务时，享有下列权利：
> （一）使用警报器、标志灯具；
> （二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
> （三）在禁停区域、路段临时停放；
> （四）使用公交专用车道、消防车通道、应急车道；
> （五）免交停车费；
> （六）法律、法规规定的其他权利。
> 救护车执行急救任务时，其他车辆和行人应当让行，不得阻碍救护车通行。因让行救护车或者主动参与救护患者导致违反交通规则的，经公安机关交通管理部门核实后，不予行政处罚。
> 急救站内不具备停车条件的，公安机关交通管理部门可以在附近道路上施划专用停车泊位。

[第 20 条 · 让行导致交通违规的行政处理 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 让行导致交通违规的行政处理。因让行救护车导致交通违规，经公安交管部门核实后不予行政处罚。 -/
def verifiedYieldingExemptsPenalty (violationCausedByYielding verifiedByTrafficPolice : Bool) : Bool :=
  violationCausedByYielding && verifiedByTrafficPolice

theorem verifiedYieldingExemptsPenaltyPositive : verifiedYieldingExemptsPenalty true true = true := by decide

example : verifiedYieldingExemptsPenalty true true = true := by decide
example : verifiedYieldingExemptsPenalty true false = false := by decide
```

</details>

> 第二十四条　发生较大以上突发事件时，市紧急救援中心应当根据现场情况统一指挥医疗救援，组织分流患者至医疗机构进行救治。参与现场医疗救援的车辆和人员应当服从指挥调度。

[第 24 条 · 较大以上突发事件的统一指挥 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 较大以上突发事件的统一指挥。达到较大以上突发事件等级时，市紧急救援中心承担统一指挥职责。 -/
def requiresUnifiedRescueCommand (majorOrHigherEmergency concernsOnSceneRescueCommand : Bool) : Bool :=
  majorOrHigherEmergency && concernsOnSceneRescueCommand

theorem requiresUnifiedRescueCommandPositive : requiresUnifiedRescueCommand true true = true := by decide

example : requiresUnifiedRescueCommand true true = true := by decide
example : requiresUnifiedRescueCommand true false = false := by decide
```

</details>

> 第二十五条　院前医疗急救人员在急救过程中发现患者存在危害他人、自身身体以及财产安全情形的，应当及时报警，由公安机关依法处置并协助运送。

[第 25 条 · 急救人员发现危险情形的报告义务 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救人员发现危险情形的报告义务。急救人员在过程中发现危及人身或财产安全的情形，应及时报警。 -/
def requiresEmergencyPoliceReport (isResponderDuringEmergencyWork detectedSafetyRisk : Bool) : Bool :=
  isResponderDuringEmergencyWork && detectedSafetyRisk

theorem requiresEmergencyPoliceReportPositive : requiresEmergencyPoliceReport true true = true := by decide

example : requiresEmergencyPoliceReport true true = true := by decide
example : requiresEmergencyPoliceReport true false = false := by decide
```

</details>

> 第二十七条　市、县（区）人民政府应当将院前医疗急救下列事项所需经费列入本级财政预算：
> （一）市紧急救援中心、急救站的建设和运行；
> （二）购置、更新和维护救护车、医疗急救设备和器械、通讯设备，储备应急药品和其他急救物资；
> （三）重大活动和突发事件的医疗急救保障处置；
> （四）院前医疗急救人员培训和演练，群众性自救、互救知识的宣传教育和公益培训；
> （五）购买院前医疗急救服务，对急救网络医院进行财政补贴；
> （六）其他应当由政府保障的与院前医疗急救相关的事项。
> 市、县（区）人民政府依照规定对承担院前医疗急救任务的医疗机构给予补助。

[第 27 条 · 急救站建设和运行经费的预算义务 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救站建设和运行经费的预算义务。市、县（区）人民政府将急救站建设和运行经费列入本级预算。 -/
def stationCostBelongsInBudget (isCityOrCountyDistrictGovernment isStationConstructionOrOperatingCost : Bool) : Bool :=
  isCityOrCountyDistrictGovernment && isStationConstructionOrOperatingCost

theorem stationCostBelongsInBudgetPositive : stationCostBelongsInBudget true true = true := by decide

example : stationCostBelongsInBudget true true = true := by decide
example : stationCostBelongsInBudget true false = false := by decide
```

</details>

> 第二十八条　相关部门应当为院前医疗急救工作提供下列保障：
> （一）教育部门应当将急救知识和急救基本技能纳入学校教育内容，在专业组织的指导下，开展适合学校实际和学生特点的针对性培训，提高学生的安全意识和自救、互救能力；
> （二）经济和信息化部门应当协调通讯运营企业保障“120”通信网络畅通，提供呼救定位等信息支持；
> （三）公安机关应当依法处理扰乱院前医疗急救秩序的违法行为，协助核查患者信息；公安机关交通管理部门应当向市紧急救援中心提供道路交通实况信息，保障执行急救任务的救护车优先通行和停靠；
> （四）民政部门应当对急救患者中社会救助服务对象进行分类认定，协调落实相关救助资金；
> （五）人力资源和社会保障部门应当会同财政、卫生健康管理部门等，健全完善院前医疗急救人员的招聘录用、薪酬待遇、职称评定、晋升等方面的激励保障机制；
> （六）交通运输部门应当会同卫生健康管理部门，制定保障执行院前医疗急救转运任务的救护车优先通行等政策；
> （七）审计部门应当对院前医疗急救工作公共资金的投入、使用管理和绩效情况依法进行审计；
> （八）医疗保障部门应当统筹完善院前医疗急救服务价格和医保支付政策，按照规定为参保人员提供院前医疗急救费用结算服务。

[第 28 条 · 院前急救公共资金审计 · 查看 Lean 形式化](马鞍山市院前医疗急救条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前急救公共资金审计。审计部门依法审计院前医疗急救公共资金的投入、使用管理和绩效。 -/
def publicFundsFallUnderAudit (isPublicEmergencyCareFunding concernsInvestmentManagementOrPerformance : Bool) : Bool :=
  isPublicEmergencyCareFunding && concernsInvestmentManagementOrPerformance

theorem publicFundsFallUnderAuditPositive : publicFundsFallUnderAudit true true = true := by decide

example : publicFundsFallUnderAudit true true = true := by decide
example : publicFundsFallUnderAudit true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [马鞍山市人民代表大会及其常务委员会立法程序规定](原文/马鞍山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L25) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L38) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 20 条 · 分句条件义务](条文补录601.lean#L27) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L27) · [第 25 条 · 日数余量](条文补录001.lean#L40) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L54) · [30](马鞍山市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [马鞍山市健康影响评估条例](原文/马鞍山市健康影响评估条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3) | 22 | [1](马鞍山市健康影响评估条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 组织实施主体](条文补录2201.lean#L38) · [8](马鞍山市健康影响评估条例.lean#L24) · [第 9 条 · 义务](行为规范001.lean#L145) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 数量上限](条文补录101.lean#L67) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [17](马鞍山市健康影响评估条例.lean#L41) · [第 18 条 · 日数余量](条文补录001.lean#L54) · [第 19 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 21 条 · 法律法规转致](条文补录1001.lean#L39) · [22](施行日期.lean#L1) |
| [马鞍山市养犬管理条例](原文/马鞍山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [8](马鞍山市养犬管理条例.lean#L11) · [9](马鞍山市养犬管理条例.lean#L75) · [第 10 条 · 日数余量](条文补录001.lean#L67) · [第 11 条 · 全部条件](条文补录001.lean#L83) · [第 12 条 · 全部条件](条文补录001.lean#L99) · [第 13 条 · 期限余量](数值规则.lean#L40) · [第 14 条 · 日数余量](条文补录001.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L152) · [第 16 条 · 分项义务](条文补录301.lean#L62) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 18 条 · 及时办理](条文补录1201.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 分项义务](条文补录301.lean#L83) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 22 条 · 日数余量](条文补录001.lean#L132) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [24](马鞍山市养犬管理条例.lean#L44) · [第 25 条 · 罚款区间](条文补录001.lean#L146) · [第 26 条 · 罚款区间](条文补录001.lean#L168) · [第 27 条 · 罚款区间](条文补录001.lean#L185) · [第 28 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 法律法规转致](条文补录1001.lean#L52) · [第 31 条 · 日数余量](条文补录001.lean#L198) · [第 32 条 · 何时开始施行](条文补录14201.lean#L28) |
| [马鞍山市养老服务促进条例](原文/马鞍山市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 8 条 · 依规办理核对](条文补录3801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 14 条 · 条件许可行为](条文补录901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 19 条 · 并列两项任务](条文补录1101.lean#L52) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 层级履行核对](条文补录4701.lean#L43) · [第 24 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [27](马鞍山市养老服务促进条例.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L16) · [第 29 条 · 义务](行为规范001.lean#L20) · [第 30 条 · 义务](行为规范001.lean#L24) · [第 31 条 · 义务](行为规范001.lean#L28) · [第 32 条 · 社会公开](条文补录1201.lean#L39) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 34 条 · 督促职责核对](条文补录2801.lean#L13) · [第 35 条 · 并列四项任务](条文补录1101.lean#L65) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 38 条 · 办理程度核对](条文补录2501.lean#L26) · [第 39 条 · 比例下限](条文补录101.lean#L79) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 42 条 · 支持事项](条文补录1501.lean#L54) · [第 43 条 · 层级履行核对](条文补录4701.lean#L58) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 46 条 · 条件许可行为](条文补录901.lean#L25) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 48 条 · 并列两项任务](条文补录1101.lean#L78) · [49](马鞍山市养老服务促进条例.lean#L38) · [第 50 条 · 鼓励事项](条文补录1501.lean#L68) · [第 51 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 52 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 54 条 · 义务](行为规范001.lean#L32) · [第 55 条 · 义务](行为规范001.lean#L36) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 59 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 60 条 · 何时开始施行](条文补录14201.lean#L42) |
| [马鞍山市文明行为促进条例](原文/马鞍山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 办理程度核对](条文补录2501.lean#L78) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [11](马鞍山市文明行为促进条例.lean#L67) · [第 12 条 · 鼓励事项](条文补录1501.lean#L124) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 14 条 · 鼓励事项](条文补录1501.lean#L138) · [第 15 条 · 及时办理](条文补录1201.lean#L78) · [第 16 条 · 分句条件禁止](条文补录601.lean#L53) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 分项禁止](条文补录301.lean#L187) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 21 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 禁止](行为规范001.lean#L170) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 25 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 26 条 · 层级履行核对](条文补录4701.lean#L88) · [第 27 条 · 单项政策用词核对](条文补录14803.lean#L10) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L174) · [第 32 条 · 职责分工事项](条文补录801.lean#L71) · [33](马鞍山市文明行为促进条例.lean#L11) · [34](马鞍山市文明行为促进条例.lean#L34) · [第 35 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 36 条 · 并列两项任务](条文补录1101.lean#L117) · [第 37 条 · 罚款区间](条文补录001.lean#L224) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 39 条 · 罚款区间](条文补录001.lean#L238) · [第 40 条 · 罚款区间](数值规则.lean#L53) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 43 条 · 法律法规转致](条文补录1001.lean#L91) · [第 44 条 · 何时开始施行](条文补录14201.lean#L56) |
| [马鞍山市文物保护条例](原文/马鞍山市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L209) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 层级履行核对](条文补录4701.lean#L103) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 并列义务](条文补录401.lean#L54) · [第 14 条 · 禁止行为](条文补录001.lean#L251) · [第 15 条 · 禁止行为](条文补录001.lean#L269) · [第 16 条 · 协调关系核对](条文补录2701.lean#L12) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L29) · [18](马鞍山市文物保护条例.lean#L11) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 日数余量](条文补录001.lean#L287) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L181) · [第 24 条 · 周期办理](条文补录1201.lean#L91) · [第 25 条 · 层级履行核对](条文补录4701.lean#L118) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 28 条 · 义务](行为规范001.lean#L185) · [第 29 条 · 并列两项任务](条文补录1101.lean#L130) · [第 30 条 · 法律法规转致](条文补录1001.lean#L104) · [第 31 条 · 罚款区间](数值规则.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L303) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 34 条 · 可选行为记录](条文补录9901.lean#L31) · [第 35 条 · 何时开始施行](条文补录14201.lean#L70) |
| [马鞍山市机动车停车管理规定](原文/马鞍山市机动车停车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](马鞍山市机动车停车管理规定.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 普遍禁止](条文补录701.lean#L118) · [第 7 条 · 条件许可行为](条文补录901.lean#L51) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 13 条 · 义务](行为规范001.lean#L192) · [第 14 条 · 并列两项任务](条文补录1101.lean#L143) · [第 15 条 · 禁止](行为规范001.lean#L196) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 17 条 · 罚款区间](数值规则.lean#L79) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 19 条 · 法律法规转致](条文补录1001.lean#L117) · [第 20 条 · 何时开始施行](条文补录001.lean#L319) |
| [马鞍山市气象灾害防御规定](原文/马鞍山市气象灾害防御规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8) | 17 | [1](马鞍山市气象灾害防御规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [4](马鞍山市气象灾害防御规定.lean#L24) · [第 5 条 · 并列两项任务](条文补录1101.lean#L156) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 并列义务](条文补录401.lean#L67) · [第 8 条 · 分项义务](条文补录301.lean#L241) · [第 9 条 · 层级履行核对](条文补录4701.lean#L133) · [第 10 条 · 及时办理](条文补录1201.lean#L117) · [第 11 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 12 条 · 及时办理](条文补录1201.lean#L130) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [15](马鞍山市气象灾害防御规定.lean#L40) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 何时开始施行](条文补录001.lean#L332) |
| [马鞍山市海绵城市建设管理条例](原文/马鞍山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 层级职责核对](条文补录4701.lean#L148) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L203) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 13 条 · 义务](行为规范001.lean#L207) · [第 14 条 · 义务](行为规范001.lean#L211) · [第 15 条 · 义务](行为规范001.lean#L215) · [第 16 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 17 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L219) · [第 19 条 · 明确事项核对](条文补录3001.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L223) · [第 21 条 · 分句条件义务](条文补录601.lean#L105) · [22](马鞍山市海绵城市建设管理条例.lean#L11) · [第 23 条 · 依规办理核对](条文补录3801.lean#L40) · [第 24 条 · 禁止](行为规范001.lean#L227) · [第 25 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 28 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 29 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 30 条 · 何时开始施行](条文补录001.lean#L345) |
| [马鞍山市燃放烟花爆竹管理条例](原文/马鞍山市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277) | 22 | [1](马鞍山市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [3](马鞍山市燃放烟花爆竹管理条例.lean#L24) · [4](马鞍山市燃放烟花爆竹管理条例.lean#L37) · [5](马鞍山市燃放烟花爆竹管理条例.lean#L51) · [6](马鞍山市燃放烟花爆竹管理条例.lean#L64) · [7](马鞍山市燃放烟花爆竹管理条例.lean#L77) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 直接负责事项](条文补录801.lean#L116) · [10](马鞍山市燃放烟花爆竹管理条例.lean#L91) · [11](马鞍山市燃放烟花爆竹管理条例.lean#L106) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [13](马鞍山市燃放烟花爆竹管理条例.lean#L119) · [第 14 条 · 罚款区间](数值规则.lean#L92) · [第 15 条 · 罚款区间](条文补录001.lean#L358) · [第 16 条 · 罚款区间](条文补录001.lean#L371) · [第 17 条 · 罚款区间](条文补录001.lean#L384) · [第 18 条 · 罚款区间](条文补录001.lean#L397) · [19](马鞍山市燃放烟花爆竹管理条例.lean#L132) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L130) · [21](马鞍山市燃放烟花爆竹管理条例.lean#L151) · [22](马鞍山市燃放烟花爆竹管理条例.lean#L164) |
| [马鞍山市生活垃圾分类管理条例](原文/马鞍山市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 可选行为记录](条文补录14802.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L234) · [第 8 条 · 协助职责核对](条文补录2801.lean#L39) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 11 条 · 层级履行核对](条文补录4701.lean#L163) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 义务](行为规范001.lean#L242) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 办理程度核对](条文补录2501.lean#L104) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 20 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 21 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 层级履行核对](条文补录4701.lean#L178) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [25](马鞍山市生活垃圾分类管理条例.lean#L11) · [第 26 条 · 义务限定核对·时机与频次](条文补录10001.lean#L12) · [第 27 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [29](马鞍山市生活垃圾分类管理条例.lean#L27) · [第 30 条 · 层级履行核对](条文补录4701.lean#L193) · [第 31 条 · 社会公开](条文补录1201.lean#L143) · [第 32 条 · 义务](行为规范001.lean#L246) · [第 33 条 · 义务](行为规范001.lean#L250) · [第 34 条 · 及时办理](条文补录1201.lean#L156) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L410) · [第 37 条 · 罚款区间](数值规则.lean#L105) · [第 38 条 · 罚款区间](条文补录001.lean#L423) · [第 39 条 · 罚款区间](条文补录001.lean#L439) · [第 40 条 · 法律法规转致](条文补录1001.lean#L143) · [第 41 条 · 何时开始施行](条文补录14201.lean#L84) |
| [马鞍山市电梯安全管理条例](原文/马鞍山市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L257) · [第 7 条 · 义务](行为规范001.lean#L261) · [第 8 条 · 鼓励事项](条文补录1501.lean#L166) · [第 9 条 · 标准规范核对](条文补录1401.lean#L52) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 义务](行为规范001.lean#L265) · [第 12 条 · 数量下限](条文补录101.lean#L92) · [第 13 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 15 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [第 17 条 · 分项义务](条文补录301.lean#L293) · [第 18 条 · 分项禁止](条文补录301.lean#L310) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 21 条 · 日数余量](条文补录001.lean#L454) · [第 22 条 · 数量下限](条文补录101.lean#L104) · [第 23 条 · 工作日数余量](条文补录001.lean#L467) · [第 24 条 · 数量下限](条文补录101.lean#L122) · [第 25 条 · 工作日数余量](条文补录001.lean#L482) · [第 26 条 · 并列义务](条文补录401.lean#L80) · [第 27 条 · 立即办理](条文补录1201.lean#L169) · [28](马鞍山市电梯安全管理条例.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L269) · [第 30 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 31 条 · 义务](行为规范001.lean#L273) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 义务](行为规范001.lean#L277) · [第 34 条 · 法律法规转致](条文补录1001.lean#L156) · [第 35 条 · 罚款区间](条文补录001.lean#L496) · [第 36 条 · 任一情形](条文补录001.lean#L509) · [第 37 条 · 任一情形](条文补录001.lean#L524) · [第 38 条 · 罚款区间](条文补录001.lean#L540) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 40 条 · 何时开始施行](条文补录14201.lean#L98) |
| [马鞍山市采石风景名胜区条例](原文/马鞍山市采石风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列两项任务](条文补录1101.lean#L182) · [第 5 条 · 决定审批主体](条文补录2201.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L284) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 及时办理](条文补录1201.lean#L182) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 书面方式](条文补录1201.lean#L195) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 12 条 · 书面方式](条文补录1201.lean#L208) · [13](马鞍山市采石风景名胜区条例.lean#L11) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L288) · [第 18 条 · 禁止行为](条文补录001.lean#L553) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 20 条 · 可选行为记录](条文补录9901.lean#L50) · [第 21 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L292) · [第 23 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L296) · [第 27 条 · 两项禁止](条文补录601.lean#L118) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 29 条 · 规定要求核对](条文补录1401.lean#L78) · [第 30 条 · 罚款区间](条文补录001.lean#L578) · [第 31 条 · 罚款区间](数值规则.lean#L118) · [第 32 条 · 罚款区间](条文补录001.lean#L596) · [第 33 条 · 罚款区间](条文补录001.lean#L609) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 36 条 · 何时开始施行](条文补录14201.lean#L112) |
| [马鞍山市院前医疗急救条例](原文/马鞍山市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9) | 35 | [1](马鞍山市院前医疗急救条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [4](马鞍山市院前医疗急救条例.lean#L24) · [5](马鞍山市院前医疗急救条例.lean#L37) · [第 6 条 · 义务](行为规范001.lean#L303) · [7](马鞍山市院前医疗急救条例.lean#L51) · [第 8 条 · 分项义务](条文补录301.lean#L352) · [9](马鞍山市院前医疗急救条例.lean#L72) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 并列义务](条文补录401.lean#L106) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L307) · [第 14 条 · 加强工作](条文补录1701.lean#L103) · [15](马鞍山市院前医疗急救条例.lean#L90) · [16](马鞍山市院前医疗急救条例.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L311) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 19 条 · 周期办理](条文补录1201.lean#L221) · [20](马鞍山市院前医疗急救条例.lean#L118) · [第 21 条 · 义务](行为规范001.lean#L315) · [第 22 条 · 任一情形](条文补录001.lean#L622) · [第 23 条 · 禁止](行为规范001.lean#L319) · [24](马鞍山市院前医疗急救条例.lean#L139) · [25](马鞍山市院前医疗急救条例.lean#L152) · [第 26 条 · 并列两项任务](条文补录1101.lean#L195) · [27](马鞍山市院前医疗急救条例.lean#L165) · [28](马鞍山市院前医疗急救条例.lean#L185) · [第 29 条 · 法律法规转致](条文补录1001.lean#L169) · [第 30 条 · 罚款区间](条文补录001.lean#L642) · [第 31 条 · 倍数罚款](条文补录101.lean#L139) · [第 32 条 · 罚款区间](条文补录001.lean#L655) · [第 33 条 · 罚款区间](条文补录001.lean#L668) · [第 34 条 · 罚款区间](数值规则.lean#L131) · [第 35 条 · 何时开始施行](条文补录001.lean#L681) |
| [马鞍山优化营商环境条例](原文/马鞍山优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L43) · [第 8 条 · 义务与禁止](条文补录601.lean#L14) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L47) · [第 12 条 · 义务](行为规范001.lean#L51) · [第 13 条 · 义务](行为规范001.lean#L55) · [第 14 条 · 义务](行为规范001.lean#L59) · [第 15 条 · 义务](行为规范001.lean#L63) · [第 16 条 · 义务](行为规范001.lean#L67) · [第 17 条 · 义务](行为规范001.lean#L71) · [第 18 条 · 义务](行为规范001.lean#L75) · [第 19 条 · 义务](行为规范001.lean#L79) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L83) · [第 22 条 · 义务](行为规范001.lean#L87) · [第 23 条 · 义务](行为规范001.lean#L91) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 并列公开核对](条文补录2301.lean#L12) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L95) · [第 29 条 · 义务](行为规范001.lean#L99) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 31 条 · 义务](行为规范001.lean#L103) · [第 32 条 · 义务](行为规范001.lean#L107) · [第 33 条 · 并列时效核对](条文补录2301.lean#L26) · [第 34 条 · 及时办理](条文补录1201.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L111) · [第 36 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 37 条 · 办理程度核对](条文补录2501.lean#L13) · [第 38 条 · 数量下限](条文补录101.lean#L13) · [第 39 条 · 义务](行为规范001.lean#L115) · [第 40 条 · 义务](行为规范001.lean#L119) · [第 41 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L14) |
| [马鞍山市乡村旅游促进条例](原文/马鞍山市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L126) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L130) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L134) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 并列四项任务](条文补录1101.lean#L13) · [第 16 条 · 加强工作](条文补录1701.lean#L25) · [第 17 条 · 并列三项任务](条文补录1101.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L138) · [第 19 条 · 法律法规转致](条文补录1001.lean#L13) · [第 20 条 · 何时开始施行](条文补录001.lean#L27) |
| [马鞍山市城市更新条例](原文/马鞍山市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L146) · [第 5 条 · 并列四项任务](条文补录1101.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L163) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 14 条 · 并列两项任务](条文补录1101.lean#L104) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 16 条 · 加强工作](条文补录1701.lean#L51) · [第 17 条 · 可选办理方式](条文补录3101.lean#L54) · [第 18 条 · 支持事项](条文补录1501.lean#L96) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 21 条 · 法律法规转致](条文补录1001.lean#L78) · [第 22 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 23 条 · 何时开始施行](条文补录001.lean#L211) |
| [马鞍山市非物质文化遗产条例](原文/马鞍山市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 8 条 · 主体许可行为](条文补录901.lean#L64) · [第 9 条 · 条件义务](条文补录401.lean#L119) · [第 10 条 · 期限余量](数值规则.lean#L144) · [第 11 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 13 条 · 分项义务](条文补录301.lean#L390) · [第 14 条 · 义务](行为规范001.lean#L326) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 可选办理方式](条文补录3101.lean#L68) · [第 17 条 · 会同办理](条文补录1201.lean#L234) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 22 条 · 并列两项任务](条文补录1101.lean#L208) · [第 23 条 · 层级履行核对](条文补录4701.lean#L208) · [第 24 条 · 并列两项任务](条文补录1101.lean#L221) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 28 条 · 罚款区间](条文补录001.lean#L694) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 32 条 · 何时开始施行](条文补录14401.lean#L14) |
