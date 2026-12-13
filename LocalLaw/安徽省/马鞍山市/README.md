# 马鞍山市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **583 条**，0 件条数待核。已开始 18 件，含 518 条规则和 17 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [马鞍山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073)

索引公布日 2019-10-16，施行日 2020-01-01。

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

### [马鞍山市健康影响评估条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3)

索引公布日 2026-08-05。

> 第二十二条　本条例自2026年10月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [马鞍山市人民代表大会及其常务委员会立法程序规定](原文/马鞍山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd) | 32 | [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L25) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L38) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 20 条 · 分句条件义务](条文补录601.lean#L27) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L27) · [第 25 条 · 日数余量](条文补录001.lean#L40) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L54) · [30](马鞍山市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 施行日](条文补录14201.lean#L14) |
| [马鞍山市养犬管理条例](原文/马鞍山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [8](马鞍山市养犬管理条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L67) · [第 11 条 · 全部条件](条文补录001.lean#L83) · [第 12 条 · 全部条件](条文补录001.lean#L99) · [第 13 条 · 期限余量](数值规则.lean#L40) · [第 14 条 · 日数余量](条文补录001.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L152) · [第 16 条 · 分项义务](条文补录301.lean#L62) · [第 18 条 · 及时办理](条文补录1201.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 分项义务](条文补录301.lean#L83) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 22 条 · 日数余量](条文补录001.lean#L132) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [24](马鞍山市养犬管理条例.lean#L44) · [第 25 条 · 罚款区间](条文补录001.lean#L146) · [第 26 条 · 罚款区间](条文补录001.lean#L168) · [第 27 条 · 罚款区间](条文补录001.lean#L185) · [第 28 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 法律法规转致](条文补录1001.lean#L52) · [第 31 条 · 日数余量](条文补录001.lean#L198) · [第 32 条 · 施行日](条文补录14201.lean#L28) |
| [马鞍山市养老服务促进条例](原文/马鞍山市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 8 条 · 依规办理核对](条文补录3801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 14 条 · 条件许可行为](条文补录901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 19 条 · 并列两项任务](条文补录1101.lean#L52) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 层级履行核对](条文补录4701.lean#L43) · [第 24 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [27](马鞍山市养老服务促进条例.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L16) · [第 29 条 · 义务](行为规范001.lean#L20) · [第 30 条 · 义务](行为规范001.lean#L24) · [第 31 条 · 义务](行为规范001.lean#L28) · [第 32 条 · 社会公开](条文补录1201.lean#L39) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 34 条 · 督促职责核对](条文补录2801.lean#L13) · [第 35 条 · 并列四项任务](条文补录1101.lean#L65) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 38 条 · 办理程度核对](条文补录2501.lean#L26) · [第 39 条 · 比例下限](条文补录101.lean#L79) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 42 条 · 支持事项](条文补录1501.lean#L54) · [第 43 条 · 层级履行核对](条文补录4701.lean#L58) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 46 条 · 条件许可行为](条文补录901.lean#L25) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 48 条 · 并列两项任务](条文补录1101.lean#L78) · [第 50 条 · 鼓励事项](条文补录1501.lean#L68) · [第 51 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 52 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 54 条 · 义务](行为规范001.lean#L32) · [第 55 条 · 义务](行为规范001.lean#L36) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 59 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 60 条 · 施行日](条文补录14201.lean#L42) |
| [马鞍山市文明行为促进条例](原文/马鞍山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 鼓励事项](条文补录1501.lean#L124) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 14 条 · 鼓励事项](条文补录1501.lean#L138) · [第 15 条 · 及时办理](条文补录1201.lean#L78) · [第 16 条 · 分句条件禁止](条文补录601.lean#L53) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 分项禁止](条文补录301.lean#L187) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 21 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 禁止](行为规范001.lean#L170) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 25 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 26 条 · 层级履行核对](条文补录4701.lean#L88) · [第 27 条 · 单项政策用词核对](条文补录14803.lean#L10) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L174) · [第 32 条 · 职责分工事项](条文补录801.lean#L71) · [33](马鞍山市文明行为促进条例.lean#L11) · [34](马鞍山市文明行为促进条例.lean#L34) · [第 35 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 36 条 · 并列两项任务](条文补录1101.lean#L117) · [第 37 条 · 罚款区间](条文补录001.lean#L224) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 39 条 · 罚款区间](条文补录001.lean#L238) · [第 40 条 · 罚款区间](数值规则.lean#L53) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 43 条 · 法律法规转致](条文补录1001.lean#L91) · [第 44 条 · 施行日](条文补录14201.lean#L56) |
| [马鞍山市生活垃圾分类管理条例](原文/马鞍山市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 可选行为记录](条文补录14802.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L234) · [第 8 条 · 协助职责核对](条文补录2801.lean#L39) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 11 条 · 层级履行核对](条文补录4701.lean#L163) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 义务](行为规范001.lean#L242) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 办理程度核对](条文补录2501.lean#L104) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 21 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 层级履行核对](条文补录4701.lean#L178) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [25](马鞍山市生活垃圾分类管理条例.lean#L11) · [第 26 条 · 义务限定核对·时机与频次](条文补录10001.lean#L12) · [第 27 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [29](马鞍山市生活垃圾分类管理条例.lean#L27) · [第 30 条 · 层级履行核对](条文补录4701.lean#L193) · [第 31 条 · 社会公开](条文补录1201.lean#L143) · [第 32 条 · 义务](行为规范001.lean#L246) · [第 33 条 · 义务](行为规范001.lean#L250) · [第 34 条 · 及时办理](条文补录1201.lean#L156) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L410) · [第 37 条 · 罚款区间](数值规则.lean#L105) · [第 38 条 · 罚款区间](条文补录001.lean#L423) · [第 39 条 · 罚款区间](条文补录001.lean#L439) · [第 40 条 · 法律法规转致](条文补录1001.lean#L143) · [第 41 条 · 施行日](条文补录14201.lean#L84) |
| [马鞍山市电梯安全管理条例](原文/马鞍山市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L257) · [第 7 条 · 义务](行为规范001.lean#L261) · [第 8 条 · 鼓励事项](条文补录1501.lean#L166) · [第 9 条 · 标准规范核对](条文补录1401.lean#L52) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 义务](行为规范001.lean#L265) · [第 12 条 · 数量下限](条文补录101.lean#L92) · [第 13 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 15 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [第 17 条 · 分项义务](条文补录301.lean#L293) · [第 18 条 · 分项禁止](条文补录301.lean#L310) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 21 条 · 日数余量](条文补录001.lean#L454) · [第 22 条 · 数量下限](条文补录101.lean#L104) · [第 23 条 · 工作日数余量](条文补录001.lean#L467) · [第 24 条 · 数量下限](条文补录101.lean#L122) · [第 25 条 · 工作日数余量](条文补录001.lean#L482) · [第 26 条 · 并列义务](条文补录401.lean#L80) · [第 27 条 · 立即办理](条文补录1201.lean#L169) · [28](马鞍山市电梯安全管理条例.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L269) · [第 30 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 31 条 · 义务](行为规范001.lean#L273) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 义务](行为规范001.lean#L277) · [第 34 条 · 法律法规转致](条文补录1001.lean#L156) · [第 35 条 · 罚款区间](条文补录001.lean#L496) · [第 36 条 · 任一情形](条文补录001.lean#L509) · [第 37 条 · 任一情形](条文补录001.lean#L524) · [第 38 条 · 罚款区间](条文补录001.lean#L540) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 40 条 · 施行日](条文补录14201.lean#L98) |
| [马鞍山市采石风景名胜区条例](原文/马鞍山市采石风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列两项任务](条文补录1101.lean#L182) · [第 5 条 · 决定审批主体](条文补录2201.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L284) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 及时办理](条文补录1201.lean#L182) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 书面方式](条文补录1201.lean#L195) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 12 条 · 书面方式](条文补录1201.lean#L208) · [13](马鞍山市采石风景名胜区条例.lean#L11) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L288) · [第 18 条 · 禁止行为](条文补录001.lean#L553) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 20 条 · 可选行为记录](条文补录9901.lean#L50) · [第 21 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L292) · [第 23 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 26 条 · 义务](行为规范001.lean#L296) · [第 27 条 · 两项禁止](条文补录601.lean#L118) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 29 条 · 规定要求核对](条文补录1401.lean#L78) · [第 30 条 · 罚款区间](条文补录001.lean#L578) · [第 31 条 · 罚款区间](数值规则.lean#L118) · [第 32 条 · 罚款区间](条文补录001.lean#L596) · [第 33 条 · 罚款区间](条文补录001.lean#L609) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 36 条 · 施行日](条文补录14201.lean#L112) |
| [马鞍山优化营商环境条例](原文/马鞍山优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L43) · [第 8 条 · 义务与禁止](条文补录601.lean#L14) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L47) · [第 12 条 · 义务](行为规范001.lean#L51) · [第 13 条 · 义务](行为规范001.lean#L55) · [第 14 条 · 义务](行为规范001.lean#L59) · [第 15 条 · 义务](行为规范001.lean#L63) · [第 16 条 · 义务](行为规范001.lean#L67) · [第 17 条 · 义务](行为规范001.lean#L71) · [第 18 条 · 义务](行为规范001.lean#L75) · [第 19 条 · 义务](行为规范001.lean#L79) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L83) · [第 22 条 · 义务](行为规范001.lean#L87) · [第 23 条 · 义务](行为规范001.lean#L91) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 并列公开核对](条文补录2301.lean#L12) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L95) · [第 29 条 · 义务](行为规范001.lean#L99) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 31 条 · 义务](行为规范001.lean#L103) · [第 32 条 · 义务](行为规范001.lean#L107) · [第 33 条 · 并列时效核对](条文补录2301.lean#L26) · [第 34 条 · 及时办理](条文补录1201.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L111) · [第 36 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 37 条 · 办理程度核对](条文补录2501.lean#L13) · [第 38 条 · 数量下限](条文补录101.lean#L13) · [第 39 条 · 义务](行为规范001.lean#L115) · [第 40 条 · 义务](行为规范001.lean#L119) · [第 41 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 42 条 · 施行日](条文补录001.lean#L14) |
| [马鞍山市乡村旅游促进条例](原文/马鞍山市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L126) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L130) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L134) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 并列四项任务](条文补录1101.lean#L13) · [第 16 条 · 加强工作](条文补录1701.lean#L25) · [第 17 条 · 并列三项任务](条文补录1101.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L138) · [第 19 条 · 法律法规转致](条文补录1001.lean#L13) · [第 20 条 · 施行日](条文补录001.lean#L27) |
| [马鞍山市健康影响评估条例](原文/马鞍山市健康影响评估条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 组织实施主体](条文补录2201.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L145) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 数量上限](条文补录101.lean#L67) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 日数余量](条文补录001.lean#L54) · [第 19 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 21 条 · 法律法规转致](条文补录1001.lean#L39) · [22](施行日期.lean#L1) |
| [马鞍山市城市更新条例](原文/马鞍山市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L146) · [第 5 条 · 并列四项任务](条文补录1101.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L163) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 14 条 · 并列两项任务](条文补录1101.lean#L104) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 16 条 · 加强工作](条文补录1701.lean#L51) · [第 17 条 · 可选办理方式](条文补录3101.lean#L54) · [第 18 条 · 支持事项](条文补录1501.lean#L96) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 21 条 · 法律法规转致](条文补录1001.lean#L78) · [第 22 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 23 条 · 施行日](条文补录001.lean#L211) |
| [马鞍山市文物保护条例](原文/马鞍山市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L209) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 层级履行核对](条文补录4701.lean#L103) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 并列义务](条文补录401.lean#L54) · [第 14 条 · 禁止行为](条文补录001.lean#L251) · [第 15 条 · 禁止行为](条文补录001.lean#L269) · [第 16 条 · 协调关系核对](条文补录2701.lean#L12) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 日数余量](条文补录001.lean#L287) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L181) · [第 24 条 · 周期办理](条文补录1201.lean#L91) · [第 25 条 · 层级履行核对](条文补录4701.lean#L118) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 28 条 · 义务](行为规范001.lean#L185) · [第 29 条 · 并列两项任务](条文补录1101.lean#L130) · [第 30 条 · 法律法规转致](条文补录1001.lean#L104) · [第 31 条 · 罚款区间](数值规则.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L303) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 34 条 · 可选行为记录](条文补录9901.lean#L31) · [第 35 条 · 施行日](条文补录14201.lean#L70) |
| [马鞍山市机动车停车管理规定](原文/马鞍山市机动车停车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 普遍禁止](条文补录701.lean#L118) · [第 7 条 · 条件许可行为](条文补录901.lean#L51) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 13 条 · 义务](行为规范001.lean#L192) · [第 14 条 · 并列两项任务](条文补录1101.lean#L143) · [第 15 条 · 禁止](行为规范001.lean#L196) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 17 条 · 罚款区间](数值规则.lean#L79) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 19 条 · 法律法规转致](条文补录1001.lean#L117) · [第 20 条 · 施行日](条文补录001.lean#L319) |
| [马鞍山市气象灾害防御规定](原文/马鞍山市气象灾害防御规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8) | 17 | [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 并列两项任务](条文补录1101.lean#L156) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 并列义务](条文补录401.lean#L67) · [第 8 条 · 分项义务](条文补录301.lean#L241) · [第 9 条 · 层级履行核对](条文补录4701.lean#L133) · [第 10 条 · 及时办理](条文补录1201.lean#L117) · [第 11 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 12 条 · 及时办理](条文补录1201.lean#L130) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 施行日](条文补录001.lean#L332) |
| [马鞍山市海绵城市建设管理条例](原文/马鞍山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 层级职责核对](条文补录4701.lean#L148) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L203) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 13 条 · 义务](行为规范001.lean#L207) · [第 14 条 · 义务](行为规范001.lean#L211) · [第 15 条 · 义务](行为规范001.lean#L215) · [第 16 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 17 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L219) · [第 19 条 · 明确事项核对](条文补录3001.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L223) · [第 21 条 · 分句条件义务](条文补录601.lean#L105) · [第 23 条 · 依规办理核对](条文补录3801.lean#L40) · [第 24 条 · 禁止](行为规范001.lean#L227) · [第 25 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 28 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 29 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 30 条 · 施行日](条文补录001.lean#L345) |
| [马鞍山市燃放烟花爆竹管理条例](原文/马鞍山市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 罚款区间](数值规则.lean#L92) · [第 15 条 · 罚款区间](条文补录001.lean#L358) · [第 16 条 · 罚款区间](条文补录001.lean#L371) · [第 17 条 · 罚款区间](条文补录001.lean#L384) · [第 18 条 · 罚款区间](条文补录001.lean#L397) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L130) |
| [马鞍山市院前医疗急救条例](原文/马鞍山市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L303) · [第 8 条 · 分项义务](条文补录301.lean#L352) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 并列义务](条文补录401.lean#L106) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L307) · [第 14 条 · 加强工作](条文补录1701.lean#L103) · [第 17 条 · 义务](行为规范001.lean#L311) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 19 条 · 周期办理](条文补录1201.lean#L221) · [第 21 条 · 义务](行为规范001.lean#L315) · [第 22 条 · 任一情形](条文补录001.lean#L622) · [第 23 条 · 禁止](行为规范001.lean#L319) · [第 26 条 · 并列两项任务](条文补录1101.lean#L195) · [第 29 条 · 法律法规转致](条文补录1001.lean#L169) · [第 30 条 · 罚款区间](条文补录001.lean#L642) · [第 31 条 · 倍数罚款](条文补录101.lean#L139) · [第 32 条 · 罚款区间](条文补录001.lean#L655) · [第 33 条 · 罚款区间](条文补录001.lean#L668) · [第 34 条 · 罚款区间](数值规则.lean#L131) · [第 35 条 · 施行日](条文补录001.lean#L681) |
| [马鞍山市非物质文化遗产条例](原文/马鞍山市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 8 条 · 主体许可行为](条文补录901.lean#L64) · [第 9 条 · 条件义务](条文补录401.lean#L119) · [第 10 条 · 期限余量](数值规则.lean#L144) · [第 11 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 13 条 · 分项义务](条文补录301.lean#L390) · [第 14 条 · 义务](行为规范001.lean#L326) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 可选办理方式](条文补录3101.lean#L68) · [第 17 条 · 会同办理](条文补录1201.lean#L234) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 22 条 · 并列两项任务](条文补录1101.lean#L208) · [第 23 条 · 层级履行核对](条文补录4701.lean#L208) · [第 24 条 · 并列两项任务](条文补录1101.lean#L221) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 28 条 · 罚款区间](条文补录001.lean#L694) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 32 条 · 施行日](条文补录14401.lean#L14) |
