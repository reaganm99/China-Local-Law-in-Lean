# 襄阳市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 540 / 540 个可计条号，其中 525 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [襄阳古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第十三条　襄阳古城保护范围内现存建筑物、构筑物及其他设施不符合襄阳古城保护与利用规划要求的，经部门认定、专家评审以及市人民政府决定，依法予以改造或者拆除。

[第 13 条 · 古城内不合规划既有设施依法改造或拆除的程序条件 · 查看 Lean 形式化](襄阳古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城内不合规划既有设施依法改造或拆除的程序条件。部门认定、专家评审和市人民政府决定均为本条列明的程序条件 -/
def measureConditions (existingInArea violatesPlan departmentFinding expertReview cityDecision : Bool) : Bool :=
  existingInArea && violatesPlan && departmentFinding && expertReview && cityDecision

theorem missingExpertReviewBlocksMeasure (inArea nonconforming finding decision : Bool) :
    measureConditions inArea nonconforming finding false decision = false := by
  simp [measureConditions]

example : measureConditions true true true true true = true := by decide
example : measureConditions true true true false true = false := by decide
example : measureConditions true false true true true = false := by decide
```

</details>

### [襄阳古城墙保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33)

索引公布日 2016-12-19，施行日 2017-05-01。

> 第二条　本条例所称襄阳古城墙（以下简称城墙）是指襄城区行政区域内，以明清城墙为主体的城墙，包括城墙本体、城墙遗迹、城墙遗址、护城河、临近城墙的古码头以及城墙附属建（构）筑物。

[第 2 条 · 定义的属地与保护对象 · 查看 Lean 形式化](襄阳古城墙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义的属地与保护对象。核对襄城区和法定组成部分。 -/
inductive WallComponent where
  | wall | relic | site | moat | adjoiningAncientPier | accessory | unrelated
  deriving DecidableEq
def wallCovered (inDistrict mingQingCore : Bool) (component : WallComponent) : Bool :=
  inDistrict && mingQingCore && component != .unrelated
theorem moatOutsideExcluded (core : Bool) : wallCovered false core .moat = false := rfl
example : wallCovered true true .accessory = true := rfl
example : wallCovered true true .unrelated = false := rfl
```

</details>

> 第七条　襄城区人民政府和市人民政府公安、财政、国土资源、环保、建设、城管、水利、旅游、规划、工商等行政主管部门，按照各自职责做好城墙保护相关工作。

[第 7 条 · 主管机关的职责范围 · 查看 Lean 形式化](襄阳古城墙保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关的职责范围。列明机关按各自职责参与保护。 -/
inductive WallOffice where
  | district | police | finance | land | environment | construction
  | cityManagement | water | tourism | planning | commerce | other
  deriving DecidableEq
def wallDuty (office : WallOffice) (withinRemit : Bool) : Bool :=
  withinRemit && office != .other
theorem noDutyOutsideRemit (office : WallOffice) : wallDuty office false = false := rfl
example : wallDuty .water true = true := rfl
example : wallDuty .other true = false := rfl
```

</details>

> 第九条　城墙保护范围以城墙内侧基础和护城河外边界为基线向外延伸。城墙内侧向内延伸25米；护城河东侧、西侧和南门西侧向外各延伸15米，南门东侧向外延伸115米，东北角部分包括襄阳动物园、襄阳日报社印刷厂生活区、襄阳公园和长门遗址公园所在区域，城墙北侧至汉江南岸。

[第 9 条 · 以米数规定的保护地带 · 查看 Lean 形式化](襄阳古城墙保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以米数规定的保护地带。内侧以内侧基础为基线，其他所列段以护城河外边界为基线。 -/
inductive DistanceSector where
  | inner | eastMoat | westMoat | southGateWest | southGateEast
def protectionMetres : DistanceSector → Nat
  | .inner => 25
  | .southGateEast => 115
  | .eastMoat | .westMoat | .southGateWest => 15
def withinProtection (sector : DistanceSector) (metres : Nat) : Bool :=
  decide (metres ≤ protectionMetres sector)
theorem southGateLimits : protectionMetres .southGateEast = 115 ∧
    protectionMetres .southGateWest = 15 := ⟨rfl, rfl⟩
example : withinProtection .southGateEast 115 = true := by decide
example : withinProtection .southGateEast 116 = false := by decide
```

</details>

### [襄阳市农村生活垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第二条　本条例适用于本市实行城市化管理区域以外的村（社区）生活垃圾的清扫、分类、投放、收集、运输、处置及监督管理等活动。
> 本条例所称农村生活垃圾，是指村（居）民、驻在农村的单位与个人（以下统一简称为“驻村单位与个人”），日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、法规规定视为生活垃圾的固体废物。
> 法律、法规对危险废物、医疗废物、建筑垃圾等固体废物的管理已有规定的，从其规定。

[第 2 条 · 农村生活垃圾治理的地域与活动 · 查看 Lean 形式化](襄阳市农村生活垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾治理的地域与活动。村或社区在城市化管理区域以外时，覆盖列举的活动。 -/
inductive WasteActivity where
  | sweep | sort | deposit | collect | transport | dispose | supervise | unrelated
  deriving DecidableEq
def ruralScope (villageOrCommunity urbanized : Bool) (activity : WasteActivity) : Bool :=
  villageOrCommunity && !urbanized && activity != .unrelated
theorem urbanizedVillageExcluded (village : Bool) (act : WasteActivity) :
    ruralScope village true act = false := by cases village <;> rfl
example : ruralScope true false .supervise = true := rfl
example : ruralScope false false .collect = false := rfl
```

</details>

> 第三条　农村生活垃圾治理遵循政府主导、社会参与、城乡统筹、属地管理、源头治理、分类处理的原则，促进农村生活垃圾的减量化、资源化、无害化。

[第 3 条 · 农村生活垃圾治理原则 · 查看 Lean 形式化](襄阳市农村生活垃圾治理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾治理原则。核对治理方案是否同时具备六项原则。 -/
def ruralPrinciples (led participation coordination localControl sourceControl sorting : Bool) : Bool :=
  led && participation && coordination && localControl && sourceControl && sorting
theorem sortingRequired (a b c d e : Bool) : ruralPrinciples a b c d e false = false := by
  simp [ruralPrinciples]
example : ruralPrinciples true true true true true true = true := rfl
example : ruralPrinciples true false true true true true = false := rfl
```

</details>

> 第十四条　本市农村生活垃圾应当分类收集、运输、处置，由村（居）民、驻村单位与个人初步分类，村（社区）保洁员进行二次分类，具体按照以下方式进行：
> （一）可回收物，如废弃纸类、塑料、金属、玻璃、织物等，由村（居）民、驻村单位与个人自行售卖，或者投放至对应垃圾收集容器，由村（社区）保洁员收集、集中暂存，交相关企业回收利用；
> （二）有机可堆肥垃圾，如厨余垃圾、植物枝叶、散养畜禽粪便等，由村（居）民、驻村单位与个人以堆肥、还田等方式自行处理，或者投放至对应垃圾收集容器，由村（社区）保洁员收集、清运至有机垃圾集中堆肥点，进行资源化利用；
> （三）有害垃圾，如废弃农药包装物等，由村（居）民、驻村单位与个人自行或者交村（社区）保洁员投放至对应垃圾收集容器，由所在乡镇分别转运至县（市、区）人民政府农业农村主管部门指定的专用场所，由县（市、区）人民政府农业农村主管部门交由具有相应资质的企业处理；
> （四）其他垃圾，如已污染、细碎、难分类的纸类、塑料、玻璃、织物等，由村（居）民、驻村单位与个人直接投放至生活垃圾收集转运房（点），或者投放至对应垃圾收集容器，由村（社区）保洁员收集、清运至生活垃圾收集转运房（点）。
> 市人民政府可以根据前款规定制定公布农村生活垃圾分类细化目录，并根据情势变化适时予以调整。

[第 14 条 · 初步分类与二次分类 · 查看 Lean 形式化](襄阳市农村生活垃圾治理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初步分类与二次分类。初分由村居民和驻村单位与个人承担，二次分类由保洁员承担。 -/
inductive RuralActor where
  | resident | stationedUnit | stationedPerson | cleaner
inductive SortingStage where
  | initial | secondary
  deriving DecidableEq
def prescribedStage : RuralActor → SortingStage
  | .cleaner => .secondary
  | .resident | .stationedUnit | .stationedPerson => .initial
theorem sortingStagesAssigned : prescribedStage .cleaner = .secondary ∧
    prescribedStage .stationedPerson = .initial := ⟨rfl, rfl⟩
example : prescribedStage .stationedUnit = .initial := rfl
example : prescribedStage .resident ≠ .secondary := by decide
```

</details>

### [襄阳市古山寨保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51)

索引公布日 2023-12-20，施行日 2024-03-01。

> 第三条　本条例所称古山寨，是指本市行政区域内历史上形成的，依山而建，具有居住、屯兵、防守、避难等民用、军事功能，能够反映历史风貌和地方特色，具有历史进步意义和保护价值的古建筑、古遗址及其附属建（构）筑物，包括寨墙、寨房、寨门、碉楼、碉堡、巡道、关隘、哨卡、烽火台、牌匾、碑刻、题记、图腾标志、古井、古道等。
> 古山寨的认定标准和办法由市人民政府文化和旅游主管部门制定，报市人民政府批准。

[第 3 条 · 古山寨认定标准与办法的制定审批 · 查看 Lean 形式化](襄阳市古山寨保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古山寨认定标准与办法的制定审批。市文化旅游主管部门制定，报市政府批准。 -/
def recognitionProcedure (draftedByCityCulture approvedByCityGovernment : Bool) : Bool :=
  draftedByCityCulture && approvedByCityGovernment
theorem approvalNeeded (drafted : Bool) : recognitionProcedure drafted false = false := by
  simp [recognitionProcedure]
example : recognitionProcedure true true = true := rfl
example : recognitionProcedure false true = false := rfl
```

</details>

> 第十四条　古山寨实行分类保护：
> （一）纳入保护名录符合不可移动文物认定标准的，应当依照程序分别申请核定公布为全国重点文物保护单位，省级文物保护单位，市、县级文物保护单位或者登记公布为一般不可移动文物，并按照文物保护的相关规定予以重点保护；
> （二）纳入保护名录未核定公布为不可移动文物的，自保护名录公布之日起一年内，由县（市、区）人民政府文化和旅游主管部门建立记录档案，设置保护标志，明确保护责任主体，制定具体保护措施，并公布施行。

[第 14 条 · 已入保护名录但未核定公布为不可移动文物 · 查看 Lean 形式化](襄阳市古山寨保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已入保护名录但未核定公布为不可移动文物。县级文旅主管部门须在保护名录公布起一年内完成建档、设标、明确责任和制定公布措施。 -/
def countyProtectionDue (listed recognizedAndPublished : Bool) : Bool :=
  listed && !recognizedAndPublished
def countyProtectionComplete (withinYear archived marked responsibilitySet measuresPublished : Bool) : Bool :=
  withinYear && archived && marked && responsibilitySet && measuresPublished
theorem listedUnrecognizedTriggers : countyProtectionDue true false = true := rfl
example : countyProtectionComplete true true true true true = true := rfl
example : countyProtectionComplete true true false true true = false := rfl
example : countyProtectionDue true true = false := rfl
```

</details>

### [襄阳市城市建筑垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第十六条　市、县（市、区）人民政府及开发区管委会，应当依法保障建筑垃圾固定消纳场的用地需求。经规划确定的建筑垃圾消纳场（回填除外）建设用地应依法办理用地手续，未经法定程序，不得改变用途。

[第 16 条 · 规划确定的建筑垃圾消纳场建设用地 · 查看 Lean 形式化](襄阳市城市建筑垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划确定的建筑垃圾消纳场建设用地。经规划确定且并非用于回填的消纳场建设用地应依法办理手续，未经法定程序不得改变用途。 -/
def landUseChangeProhibited (planned backfill legalProcess : Bool) : Bool :=
  planned && !backfill && !legalProcess

theorem plannedSiteChangeNeedsLegalProcess :
    landUseChangeProhibited true false false = true := by decide

example : landUseChangeProhibited true false true = false := by decide
example : landUseChangeProhibited true true false = false := by decide
```

</details>

> 第二十二条　建设单位、拆除工程组织实施单位，应当在编制建设工程概算、预算时，专项列支建筑垃圾的运输处置费用；在工程招标文件和建设工程合同中，明确施工现场建筑垃圾管理责任和措施。

[第 22 条 · 建筑垃圾费用及施工现场管理事项 · 查看 Lean 形式化](襄阳市城市建筑垃圾治理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾费用及施工现场管理事项。建设单位和拆除工程组织实施单位应在工程概算、预算专项列支运输处置费，在招标文件和工程合同明确管理责任与措施。 -/
def documentationComplies (builder demolitionOrganizer estimateItem budgetItem
    tenderTerms contractTerms : Bool) : Bool :=
  !(builder || demolitionOrganizer) || (estimateItem && budgetItem && tenderTerms && contractTerms)

theorem demolitionOrganizerMissingAllRequirements :
    documentationComplies false true false false false false = false := by decide

example : documentationComplies true false true true true true = true := by decide
example : documentationComplies true false true true false true = false := by decide
```

</details>

> 第二十六条　因抢险、救灾等应急施工及建筑垃圾日产生量不足五立方米的房屋装饰装修和户外零星施工，不适用本条例第二十三条、第二十五条的规定，但业主或者施工单位应当采取必要的围蔽降尘等污染防治措施，并在施工结束后四十八小时内将建筑垃圾处置完毕。

[第 26 条 · 应急施工及少量建筑垃圾施工 · 查看 Lean 形式化](襄阳市城市建筑垃圾治理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急施工及少量建筑垃圾施工。应急施工或日产生量不足五立方米的指定施工不适用第二十三条、第二十五条，仍应采取必要防污措施并于结束后四十八小时内处置完毕。 -/
def exemptFromArticles23And25 (emergency renovationOrMinorOutdoor : Bool)
    (dailyCubicMetres : Rat) : Bool :=
  emergency || (renovationOrMinorOutdoor && decide (dailyCubicMetres < 5))

def remainingDutiesMet (pollutionMeasures : Bool) (elapsedHours : Nat) : Bool :=
  pollutionMeasures && decide (elapsedHours ≤ 48)

theorem fiveCubicMetresIsOutsideSmallWorkExemption :
    exemptFromArticles23And25 false true 5 = false := by decide

example : exemptFromArticles23And25 false true 4 = true := by decide
example : exemptFromArticles23And25 true false 9 = true := by decide
example : remainingDutiesMet true 48 = true := by decide
example : remainingDutiesMet true 49 = false := by decide
```

</details>

> 第三十二条　建筑垃圾消纳场达到原设计容量或者因其他原因无法继续受纳建筑垃圾的，应当在停止受纳三十日前向所在县（市、区）、开发区管委会城市管理部门提出申请，经依法批准后向社会公告，并采取生态修复措施，防止污染环境。

[第 32 条 · 消纳场停止受纳建筑垃圾 · 查看 Lean 形式化](襄阳市城市建筑垃圾治理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消纳场停止受纳建筑垃圾。达到原设计容量或因其他原因不能继续受纳时，应提前三十日申请，经批准后公告并采取生态修复措施。 -/
def closureRequirementsMet (atCapacity otherwiseUnable approved announcedAfterApproval
    ecologicalRestoration : Bool) (applicationLeadDays : Nat) : Bool :=
  !(atCapacity || otherwiseUnable) ||
    (decide (30 ≤ applicationLeadDays) && approved && announcedAfterApproval &&
      ecologicalRestoration)

theorem twentyNineDaysFailsAdvanceNotice :
    closureRequirementsMet true false true true true 29 = false := by decide

example : closureRequirementsMet false true true true true 30 = true := by decide
example : closureRequirementsMet true false false true true 30 = false := by decide
```

</details>

### [襄阳市城市生活垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第三条　本条例所称城市生活垃圾（以下简称生活垃圾），是指单位和个人在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、法规规定视为生活垃圾的固体废物。

[第 3 条 · 城市生活垃圾定义 · 查看 Lean 形式化](襄阳市城市生活垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市生活垃圾定义。固体废物符合生活来源、生活服务来源或法定视同任一项即可。 -/
def urbanWaste (solid daily service deemed : Bool) : Bool :=
  solid && (daily || service || deemed)
theorem deemedSolidWasteIncluded (daily service : Bool) : urbanWaste true daily service true = true := by
  simp [urbanWaste]
example : urbanWaste true false true false = true := rfl
example : urbanWaste false false false true = false := rfl
```

</details>

> 第十四条　生活垃圾分为以下四类：
> （一）可回收物，是指废弃的纸张、塑料、金属、玻璃、纺织物、电器电子产品等适宜回收和再生利用的物质；
> （二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾；
> （三）有害垃圾，是指废弃的充电电池、扣式电池、荧光灯管、药品、杀虫剂等生活垃圾中，对人体健康、自然环境造成直接或者潜在危害的物质；
> （四）其他垃圾，是指除可回收物、厨余垃圾和有害垃圾之外的生活垃圾。
> 市人民政府可以根据前款规定制定公布生活垃圾分类细化目录，并根据情势变化适时予以调整。

[第 14 条 · 四类垃圾的兜底类别 · 查看 Lean 形式化](襄阳市城市生活垃圾治理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类垃圾的兜底类别。以已经确定为生活垃圾为前提，在排除其他三个类别后适用其他垃圾。 -/
def residualUrbanWaste (recyclable kitchen harmful : Bool) : Bool :=
  !(recyclable || kitchen || harmful)
theorem recyclableExcludedFromResidual (kitchen harmful : Bool) :
    residualUrbanWaste true kitchen harmful = false := rfl
example : residualUrbanWaste false false false = true := rfl
example : residualUrbanWaste false true false = false := rfl
```

</details>

> 第二十七条　从事生活垃圾经营性收运处置服务的单位，依法应当取得行政许可的，未取得许可不得从事生活垃圾经营性收集、运输和处理活动。

[第 27 条 · 经营性生活垃圾收运处置的许可限制 · 查看 Lean 形式化](襄阳市城市生活垃圾治理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性生活垃圾收运处置的许可限制。依法应当取得许可的单位未取得许可时禁止开展相关活动。 -/
def commercialServiceBarred (legallyRequired permitObtained : Bool) : Bool :=
  legallyRequired && !permitObtained
theorem requiredPermitMissingBarsService : commercialServiceBarred true false = true := rfl
example : commercialServiceBarred true true = false := rfl
example : commercialServiceBarred false false = false := rfl
```

</details>

### [襄阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第六条　发展改革、财政、教育、公安、卫生健康、民政、城市管理、交通运输、农业农村、商务、文化和旅游、市场监督管理等部门，工会、共青团、妇联等群团组织，按照各自职责做好文明行为促进相关工作。

[第 6 条 · 文明行为促进的部门及群团组织职责 · 查看 Lean 形式化](襄阳市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进的部门及群团组织职责。列举主体依法按各自职责做好文明行为促进相关工作；未枚举主体由外部确认是否属于该条部门或群团组织。 -/
inductive PromotionBody where
  | developmentReform | finance | education | publicSecurity | health | civilAffairs
  | urbanManagement | transport | agriculture | commerce | cultureTourism
  | marketRegulation | tradeUnion | youthLeague | womensFederation
  | otherDepartment | otherMassOrganization | unrelated

def coveredPromotionBody : PromotionBody → Bool → Bool
  | .otherDepartment, recognized | .otherMassOrganization, recognized => recognized
  | .unrelated, _ => false
  | _, _ => true

def owesPromotionWork (body : PromotionBody) (recognized withinRemit : Bool) : Bool :=
  coveredPromotionBody body recognized && withinRemit

theorem listed_body_duty_within_remit (body : PromotionBody) (recognized : Bool)
    (covered : coveredPromotionBody body recognized = true) :
    owesPromotionWork body recognized true = true := by
  simp [owesPromotionWork, covered]

example : owesPromotionWork .tradeUnion false true = true := by decide
example : owesPromotionWork .education false false = false := by decide
example : owesPromotionWork .otherMassOrganization false true = false := by decide
```

</details>

> 第十七条　鼓励无偿献血和捐献造血干细胞、遗体、人体器官（组织）的行为。献血者、捐献者及其配偶和直系血亲等亲属在临床用血、造血干细胞移植、人体器官（组织）移植等方面有权依法获得优先或者优惠待遇，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。

[第 17 条 · 捐献人的意愿、行为和人格尊严的保护要求 · 查看 Lean 形式化](襄阳市文明行为促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献人的意愿、行为和人格尊严的保护要求。对已确认适用本条的保护事项，分别核查捐献人的意愿、行为、人格尊严是否受到尊重和保护。 -/
structure DonorSafeguards where
  wishesRespected : Bool
  wishesProtected : Bool
  conductRespected : Bool
  conductProtected : Bool
  dignityRespected : Bool
  dignityProtected : Bool

def meetsDonorSafeguards (s : DonorSafeguards) : Bool :=
  s.wishesRespected && s.wishesProtected && s.conductRespected &&
  s.conductProtected && s.dignityRespected && s.dignityProtected

theorem dignity_protection_required (s : DonorSafeguards)
    (missing : s.dignityProtected = false) : meetsDonorSafeguards s = false := by
  simp [meetsDonorSafeguards, missing]

example : meetsDonorSafeguards ⟨true, true, true, true, true, true⟩ = true := by decide
example : meetsDonorSafeguards ⟨true, true, true, true, true, false⟩ = false := by decide
```

</details>

> 第四十条　因违反本条例规定应当受到行政罚款处罚，违法行为人自愿参加相关社会服务的，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法减轻或者免除对违法行为人的罚款处罚。

[第 40 条 · 违反文明行为促进条例的罚款 · 查看 Lean 形式化](襄阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反文明行为促进条例的罚款。应受罚款且自愿参加相关社会服务时，执法部门可安排服务，并按完成情况依法减免罚款。 -/
def mayArrangeService (fineDue voluntary : Bool) : Bool :=
  fineDue && voluntary

theorem noArrangementWithoutConsent : mayArrangeService true false = false := by decide

example : mayArrangeService true true = true := by decide
example : mayArrangeService false true = false := by decide
```

</details>

### [襄阳市汉江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d)

索引公布日 2016-12-19，施行日 2017-05-01。

> 第十三条　重点保护区以外的汉江干流洲滩实行原生态保护，除执行本条例第十二条规定外,不得从事畜禽养殖、放牧、餐饮经营等可能污染水环境的活动。
> 本条例实施前,前款规定区域内已经存在的养殖、餐饮场所，由所在地县（市、区）人民政府依法限期拆除。

[第 13 条 · 重点保护区以外的汉江干流洲滩 · 查看 Lean 形式化](襄阳市汉江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区以外的汉江干流洲滩。该区域禁止可能污染水环境的活动，条例施行前已存在的养殖、餐饮场所由所在地县级人民政府依法限期拆除。 -/
def pollutingActivityProhibited (coveredMainstreamShoal potentiallyPolluting : Bool) :
    Bool :=
  coveredMainstreamShoal && potentiallyPolluting

def deadlineRemovalRequired (coveredMainstreamShoal preexisting farming catering : Bool) :
    Bool :=
  coveredMainstreamShoal && preexisting && (farming || catering)

theorem preexistingCateringSiteSubjectToRemoval :
    deadlineRemovalRequired true true false true = true := by decide

example : deadlineRemovalRequired true false false true = false := by decide
example : pollutingActivityProhibited true true = true := by decide
example : pollutingActivityProhibited false true = false := by decide
```

</details>

> 第二十四条　在汉江流域饮用水水源一级、二级保护区的外围划定准保护区，并设立明确的地理界标、护栏围网和明显的警示标志、宣传标语。
> 饮用水水源准保护区内，不得从事堆放、倾倒、处置工业废渣、城市垃圾、医疗废弃物等固体废物以及法律、法规禁止的其他行为。

[第 24 条 · 汉江流域饮用水水源准保护区的划定、标识与区内禁行 · 查看 Lean 形式化](襄阳市汉江流域水环境保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汉江流域饮用水水源准保护区的划定、标识与区内禁行。已划定的准保护区应在一级、二级保护区外围，并具备规定的界标、护栏围网、警示标志及宣传标语。区内禁止堆放、倾倒、处置固体废物及法律、法规禁止的其他行为。 -/
def meetsQuasiZoneRequirements (outerPerimeter clearBoundaryMarkers fencing
    conspicuousWarnings publicitySlogans : Bool) : Bool :=
  outerPerimeter && clearBoundaryMarkers && fencing && conspicuousWarnings && publicitySlogans

inductive WasteActivity where
  | stockpile | dump | dispose | other

def handlesSolidWaste : WasteActivity → Bool
  | .stockpile | .dump | .dispose => true
  | .other => false

def prohibitedInQuasiZone (inZone solidWaste otherwiseProhibited : Bool)
    (activity : WasteActivity) : Bool :=
  inZone && ((solidWaste && handlesSolidWaste activity) || otherwiseProhibited)

theorem dumping_solid_waste_in_zone_prohibited (otherwiseProhibited : Bool) :
    prohibitedInQuasiZone true true otherwiseProhibited .dump = true := by
  simp [prohibitedInQuasiZone, handlesSolidWaste]

example : meetsQuasiZoneRequirements true true true true true = true := by decide
example : meetsQuasiZoneRequirements true true true false true = false := by decide
example : prohibitedInQuasiZone true true false .dispose = true := by decide
example : prohibitedInQuasiZone false true false .stockpile = false := by decide
example : prohibitedInQuasiZone true false true .other = true := by decide
```

</details>

### [襄阳市沮漳河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第二十六条　县级以上人民政府农业农村主管部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。

[第 26 条 · 县级以上农业农村主管部门的废旧农用薄膜处置职责 · 查看 Lean 形式化](襄阳市沮漳河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上农业农村主管部门的废旧农用薄膜处置职责。本条列举的两项处置工作为回收和无害化处理 -/
def filmHandlingCompliant (countyOrAbove agricultureAuthority recovered treatedHarmlessly : Bool) : Bool :=
  !(countyOrAbove && agricultureAuthority) || (recovered && treatedHarmlessly)

theorem recoveryAloneInsufficient :
    filmHandlingCompliant true true true false = false := by decide

example : filmHandlingCompliant true true true true = true := by decide
example : filmHandlingCompliant true true false true = false := by decide
```

</details>

> 第四十一条　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河流域水生态等损害社会公共利益的行为，依法提起环境公益诉讼。

[第 41 条 · 沮漳河流域环境公益诉讼的主体与行为范围 · 查看 Lean 形式化](襄阳市沮漳河流域保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沮漳河流域环境公益诉讼的主体与行为范围。人民检察院或者法律规定的社会组织对流域内损害社会公共利益的相关行为依法起诉 -/
inductive EnvironmentalPlaintiff where
  | procuratorate
  | statutorySocialOrganization
  | other

def listedLawsuitConditions (plaintiff : EnvironmentalPlaintiff)
    (basinEnvironmentalHarm publicInterestHarm : Bool) : Bool :=
  let listedPlaintiff := match plaintiff with
    | .procuratorate | .statutorySocialOrganization => true
    | .other => false
  listedPlaintiff && basinEnvironmentalHarm && publicInterestHarm

theorem publicInterestHarmRequired (plaintiff : EnvironmentalPlaintiff) (inBasin : Bool) :
    listedLawsuitConditions plaintiff inBasin false = false := by
  simp [listedLawsuitConditions]

example : listedLawsuitConditions .statutorySocialOrganization true true = true := by decide
example : listedLawsuitConditions .other true true = false := by decide
```

</details>

> 第五十四条　本条例自2025年1月1日施行。

[第 54 条 · 何时开始施行 · 查看 Lean 形式化](襄阳市沮漳河流域保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以条文载明的2025年1月1日为施行起点，输入为有效公历日期的年月日整数编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def meetsCommencementDate (calendarDateCode : Nat) : Bool :=
  decide (20250101 ≤ calendarDateCode)

theorem commencementBoundary :
    meetsCommencementDate 20250101 = true ∧ meetsCommencementDate 20241231 = false := by decide

example : meetsCommencementDate 20250102 = true := by decide
example : meetsCommencementDate 20241230 = false := by decide
```

</details>

### [襄阳市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026)

索引公布日 2020-12-30，施行日 2021-06-01。

> 第十条　本条例施行前购买的符合强制性国家标准的电动自行车，应当自本条例施行之日起六个月内按照本条例第九条第二款规定申请登记。
> 本条例施行前购买的不符合强制性国家标准的电动自行车，应当自本条例施行之日起六个月内向公安机关申请过渡期登记，由公安机关参照本条例第九条第二款的规定登记，并发放登记证书、过渡期号牌和行驶证。过渡期限为三年，自本条例施行之日起算，期满后不得上道路行驶。

[第 10 条 · 条例施行前购买的电动自行车 · 查看 Lean 形式化](襄阳市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例施行前购买的电动自行车。施行前购买的合标车辆应在六个月内申请普通登记，不合标车辆应在同一期限内申请过渡期登记。 -/
inductive RegistrationRoute where
  | standard | transitional
  deriving DecidableEq

def registrationRoute (purchasedBefore effectiveStandard : Bool) :
    Option (RegistrationRoute × Nat) :=
  if purchasedBefore then
    some (if effectiveStandard then .standard else .transitional, 6)
  else none

def roadUseBarredByExpiredTransition (purchasedBefore meetsStandard : Bool)
    (elapsedYears : Nat) : Bool :=
  purchasedBefore && !meetsStandard && decide (3 ≤ elapsedYears)

theorem expiredTransitionBarsRoadUse (years : Nat) (h : 3 ≤ years) :
    roadUseBarredByExpiredTransition true false years = true := by
  simp [roadUseBarredByExpiredTransition, h]

example : registrationRoute true true = some (.standard, 6) := by decide
example : registrationRoute true false = some (.transitional, 6) := by decide
example : registrationRoute false false = none := by decide
example : roadUseBarredByExpiredTransition true false 2 = false := by decide
```

</details>

> 第十二条　已经登记的电动自行车的所有权发生转移的，当事人应当向公安机关申请办理转移登记。

[第 12 条 · 登记后的电动自行车所有权转移 · 查看 Lean 形式化](襄阳市电动自行车管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记后的电动自行车所有权转移。已登记且所有权发生转移时，当事人应向公安机关申请转移登记。 -/
def transferApplicationRequired (registered ownershipTransferred : Bool) : Bool :=
  registered && ownershipTransferred

theorem registeredOwnershipTransferRequiresApplication :
    transferApplicationRequired true true = true := by decide

example : transferApplicationRequired true false = false := by decide
example : transferApplicationRequired false true = false := by decide
```

</details>

> 第十三条　电动自行车号牌或者行驶证遗失、损毁的，车辆所有人应当携带身份证明，向公安机关申请补领或者换领。

[第 13 条 · 号牌或行驶证的补领换领 · 查看 Lean 形式化](襄阳市电动自行车管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 号牌或行驶证的补领换领。号牌或行驶证遗失或损毁时，车辆所有人应携带身份证明向公安机关申请补领或换领。 -/
def credentialApplicationRequired (plateLost plateDamaged permitLost permitDamaged : Bool) :
    Bool :=
  plateLost || plateDamaged || permitLost || permitDamaged

theorem lostPermitRequiresApplication :
    credentialApplicationRequired false false true false = true := by decide

example : credentialApplicationRequired false true false false = true := by decide
example : credentialApplicationRequired false false false false = false := by decide
```

</details>

> 第三十四条　电动自行车驾驶人违反本条例规定，自愿接受交通安全学习教育或者协助维护交通秩序的，可以减轻或者免除罚款处罚。

[第 34 条 · 电动自行车驾驶人的罚款减免 · 查看 Lean 形式化](襄阳市电动自行车管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车驾驶人的罚款减免。驾驶人违反条例且自愿接受交通安全学习教育或协助维护交通秩序的，可以减轻或者免除罚款处罚。 -/
def mayReduceOrWaiveFine (violation voluntaryStudy voluntaryOrderAssistance : Bool) :
    Bool :=
  violation && (voluntaryStudy || voluntaryOrderAssistance)

theorem voluntaryOrderAssistanceAllowsRelief :
    mayReduceOrWaiveFine true false true = true := by decide

example : mayReduceOrWaiveFine true true false = true := by decide
example : mayReduceOrWaiveFine true false false = false := by decide
```

</details>

### [襄阳市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca)

2021年10月21日襄阳市人大常委会通过，2021年11月26日湖北省人大常委会批准，2021年12月20日公布，2022年5月1日施行。

> 第九条　对列入国家、省、市、县级非物质文化遗产代表性项目名录的项目，制定并落实项目保护专项规划，实行分级保护：
> （一）对国家级、省级非物质文化遗产代表性项目实行重点保护，设立专题展示场所或者博物馆，为代表性传承人设立工作室，并对其授徒传艺给予补贴。
> （二）对市级、县级非物质文化遗产代表性项目，设立综合性或专题类展示场馆，为代表性传承人开展传承、展示活动提供便利条件。

[第 9 条 · 全条 · 查看 Lean 形式化](襄阳市非物质文化遗产保护条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«襄阳市».«非物质文化遗产保护»

/- 输入为已经列入代表性项目名录的项目级别。展示场所、博物馆与场馆
   分别按条文第（一）项和第（二）项的要求表示。 -/
inductive Level where
  | national | provincial | municipal | county

structure Measures where
  formulateAndImplementProjectPlan : Bool
  provideSpecialVenueOrMuseum : Bool
  establishStudio : Bool
  subsidizeApprenticeTraining : Bool
  provideGeneralOrSpecialVenue : Bool
  facilitateTransmissionAndDisplay : Bool

def requiredMeasures : Level → Measures
  | .national | .provincial => ⟨true, true, true, true, false, false⟩
  | .municipal | .county => ⟨true, false, false, false, true, true⟩

theorem protectionByLevel (level : Level) :
    (requiredMeasures level).formulateAndImplementProjectPlan = true ∧
      (match level with
      | .national | .provincial =>
        (requiredMeasures level).provideSpecialVenueOrMuseum = true ∧
        (requiredMeasures level).establishStudio = true ∧
        (requiredMeasures level).subsidizeApprenticeTraining = true
      | .municipal | .county =>
        (requiredMeasures level).provideGeneralOrSpecialVenue = true ∧
        (requiredMeasures level).facilitateTransmissionAndDisplay = true) := by
  cases level <;> decide

example : (requiredMeasures .provincial).establishStudio = true := by decide
example : (requiredMeasures .municipal).establishStudio = false := by decide
example : (requiredMeasures .county).facilitateTransmissionAndDisplay = true := by decide
```

</details>

### [襄阳市长渠世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc)

索引公布日 2026-06-11。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [襄阳古城保护条例](原文/襄阳古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 组织开展活动](条文补录1701.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 规定要求核对](条文补录1401.lean#L13) · [13](襄阳古城保护条例.lean#L11) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L24) · [第 22 条 · 义务](行为规范001.lean#L28) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L32) · [第 26 条 · 明示途径核对](条文补录2701.lean#L12) · [第 27 条 · 制定编制主体](条文补录2201.lean#L12) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 29 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L36) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 32 条 · 禁止行为](条文补录001.lean#L14) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L37) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 何时开始施行](条文补录14201.lean#L14) |
| [襄阳古城墙保护条例](原文/襄阳古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](襄阳古城墙保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L43) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 逐项分工核对](条文补录4301.lean#L12) · [7](襄阳古城墙保护条例.lean#L25) · [第 8 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [9](襄阳古城墙保护条例.lean#L40) · [第 10 条 · 禁止行为](条文补录001.lean#L50) · [第 11 条 · 分项禁止](条文补录301.lean#L35) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L47) · [第 14 条 · 规划方案核对](条文补录1401.lean#L39) · [第 15 条 · 义务](行为规范001.lean#L51) · [第 16 条 · 协调关系核对](条文补录2701.lean#L25) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L55) · [第 19 条 · 罚款区间](条文补录001.lean#L71) · [第 20 条 · 罚款区间](数值规则.lean#L26) · [第 21 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 何时开始施行](条文补录001.lean#L90) |
| [襄阳市农村生活垃圾治理条例](原文/襄阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](襄阳市农村生活垃圾治理条例.lean#L11) · [3](襄阳市农村生活垃圾治理条例.lean#L28) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L73) · [第 7 条 · 分项义务](条文补录301.lean#L56) · [第 8 条 · 分项义务](条文补录301.lean#L78) · [第 9 条 · 分项义务](条文补录301.lean#L98) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 各级职责](条文补录701.lean#L14) · [第 13 条 · 村居委员会职责](条文补录701.lean#L27) · [14](襄阳市农村生活垃圾治理条例.lean#L40) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 分项义务](条文补录301.lean#L121) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 分句条件义务](条文补录601.lean#L66) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 23 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 25 条 · 罚款区间](条文补录001.lean#L142) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 何时开始施行](条文补录14201.lean#L45) |
| [襄阳市古山寨保护条例](原文/襄阳市古山寨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](襄阳市古山寨保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L80) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 11 条 · 义务](行为规范001.lean#L84) · [第 12 条 · 周期办理](条文补录1201.lean#L26) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L25) · [14](襄阳市古山寨保护条例.lean#L24) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 16 条 · 制定文件](条文补录1601.lean#L38) · [第 17 条 · 禁止行为](条文补录001.lean#L156) · [第 18 条 · 规划方案核对](条文补录1401.lean#L52) · [第 19 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 21 条 · 法律法规转致](条文补录1001.lean#L91) · [第 22 条 · 罚款区间](数值规则.lean#L65) · [第 23 条 · 罚款区间](条文补录001.lean#L175) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 25 条 · 何时开始施行](条文补录001.lean#L193) |
| [襄阳市城市建筑垃圾治理条例](原文/襄阳市城市建筑垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 8 条 · 制定编制主体](条文补录2201.lean#L38) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 办理程度核对](条文补录2501.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L91) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 两项禁止](条文补录601.lean#L79) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [16](襄阳市城市建筑垃圾治理条例.lean#L11) · [第 17 条 · 并列义务](条文补录401.lean#L93) · [第 18 条 · 鼓励事项](条文补录1501.lean#L40) · [第 19 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [22](襄阳市城市建筑垃圾治理条例.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L95) · [第 24 条 · 工作日数余量](条文补录001.lean#L206) · [第 25 条 · 日数余量](条文补录001.lean#L221) · [26](襄阳市城市建筑垃圾治理条例.lean#L40) · [第 27 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 分项义务](条文补录301.lean#L141) · [第 30 条 · 分项义务](条文补录301.lean#L165) · [第 31 条 · 分项义务](条文补录301.lean#L186) · [32](襄阳市城市建筑垃圾治理条例.lean#L60) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 34 条 · 罚款区间](条文补录001.lean#L242) · [第 35 条 · 罚款区间](条文补录001.lean#L256) · [第 36 条 · 罚款区间](数值规则.lean#L78) · [第 37 条 · 任一情形](条文补录001.lean#L273) · [第 38 条 · 罚款区间](条文补录001.lean#L290) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 40 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 41 条 · 何时开始施行](条文补录14401.lean#L14) |
| [襄阳市城市生活垃圾治理条例](原文/襄阳市城市生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [3](襄阳市城市生活垃圾治理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L102) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 分项义务](条文补录301.lean#L208) · [第 8 条 · 分项义务](条文补录301.lean#L231) · [第 9 条 · 义务](行为规范001.lean#L106) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 12 条 · 制定编制主体](条文补录2201.lean#L51) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L64) · [14](襄阳市城市生活垃圾治理条例.lean#L23) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 17 条 · 分项义务](条文补录301.lean#L252) · [第 18 条 · 并列两项任务](条文补录1101.lean#L39) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L110) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 22 条 · 分项义务](条文补录301.lean#L273) · [第 23 条 · 分项义务](条文补录301.lean#L296) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [27](襄阳市城市生活垃圾治理条例.lean#L40) · [第 28 条 · 制定文件](条文补录1601.lean#L77) · [第 29 条 · 鼓励事项](条文补录1501.lean#L54) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 32 条 · 报告报送要求](条文补录2401.lean#L63) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 34 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 35 条 · 罚款上限](条文补录101.lean#L79) · [第 36 条 · 罚款区间](条文补录001.lean#L308) · [第 37 条 · 罚款区间](条文补录001.lean#L323) · [第 38 条 · 罚款区间](数值规则.lean#L93) · [第 39 条 · 罚款区间](条文补录001.lean#L336) · [第 40 条 · 罚款区间](条文补录001.lean#L353) · [第 41 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 43 条 · 何时开始施行](条文补录14201.lean#L59) |
| [襄阳市文明行为促进条例](原文/襄阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [6](襄阳市文明行为促进条例.lean#L34) · [第 7 条 · 义务](行为规范001.lean#L117) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 14 条 · 同句分段核对义务与禁止](条文补录15001.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L121) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [17](襄阳市文明行为促进条例.lean#L62) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [第 21 条 · 推动职责核对](条文补录2801.lean#L78) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 26 条 · 义务](行为规范001.lean#L125) · [第 27 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 28 条 · 及时办理](条文补录1201.lean#L52) · [第 29 条 · 义务](行为规范001.lean#L129) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 31 条 · 社会公开](条文补录1201.lean#L65) · [第 32 条 · 及时办理](条文补录1201.lean#L78) · [第 33 条 · 可选办理方式](条文补录3101.lean#L82) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 36 条 · 罚款区间](数值规则.lean#L106) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L371) · [第 39 条 · 罚款区间](条文补录001.lean#L386) · [40](襄阳市文明行为促进条例.lean#L11) · [第 41 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 依规办理核对](条文补录3801.lean#L40) · [第 44 条 · 何时开始施行](条文补录14401.lean#L28) |
| [襄阳市汉江流域水环境保护条例](原文/襄阳市汉江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 6 条 · 层级职责核对](条文补录4701.lean#L13) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L63) · [第 8 条 · 分项义务](条文补录301.lean#L351) · [第 9 条 · 职责分工事项](条文补录801.lean#L56) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [13](襄阳市汉江流域水环境保护条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L136) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 17 条 · 标准规范核对](条文补录1401.lean#L65) · [第 18 条 · 分句条件义务](条文补录601.lean#L92) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 21 条 · 加强工作](条文补录1701.lean#L25) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [24](襄阳市汉江流域水环境保护条例.lean#L42) · [第 25 条 · 禁止行为](条文补录001.lean#L403) · [第 26 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 27 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 28 条 · 并列三项任务](条文补录1101.lean#L52) · [第 29 条 · 规定要求核对](条文补录1401.lean#L78) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 31 条 · 明示途径核对](条文补录2701.lean#L77) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 33 条 · 分句条件义务](条文补录601.lean#L105) · [第 34 条 · 分句条件义务](条文补录601.lean#L118) · [第 35 条 · 任一情形](条文补录001.lean#L421) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 37 条 · 罚款区间](条文补录001.lean#L437) · [第 38 条 · 罚款区间](条文补录001.lean#L450) · [第 39 条 · 罚款区间](条文补录001.lean#L463) · [第 40 条 · 罚款区间](数值规则.lean#L120) · [第 41 条 · 罚款区间](条文补录001.lean#L476) · [第 42 条 · 罚款区间](条文补录001.lean#L490) · [第 43 条 · 罚款区间](条文补录001.lean#L506) · [第 44 条 · 罚款区间](条文补录001.lean#L523) · [第 45 条 · 罚款区间](条文补录001.lean#L541) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 47 条 · 何时开始施行](条文补录001.lean#L555) |
| [襄阳市沮漳河流域保护条例](原文/襄阳市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 义务](行为规范001.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 县级以上职责](条文补录701.lean#L53) · [第 7 条 · 义务](行为规范001.lean#L147) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 10 条 · 条件禁止](条文补录401.lean#L106) · [第 11 条 · 义务](行为规范001.lean#L155) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L163) · [第 17 条 · 义务](行为规范001.lean#L167) · [第 18 条 · 义务](行为规范001.lean#L171) · [第 19 条 · 义务](行为规范001.lean#L175) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L179) · [第 22 条 · 会同办理](条文补录1201.lean#L91) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L183) · [第 25 条 · 义务](行为规范001.lean#L187) · [26](襄阳市沮漳河流域保护条例.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L38) · [第 28 条 · 义务](行为规范001.lean#L191) · [第 29 条 · 义务](行为规范001.lean#L195) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 31 条 · 义务](行为规范001.lean#L199) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 33 条 · 义务](行为规范001.lean#L203) · [第 34 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 义务](行为规范001.lean#L207) · [第 36 条 · 义务](行为规范001.lean#L211) · [第 37 条 · 义务](行为规范001.lean#L215) · [第 38 条 · 并列两项任务](条文补录1101.lean#L65) · [第 39 条 · 并列两项任务](条文补录1101.lean#L78) · [第 40 条 · 义务](行为规范001.lean#L219) · [41](襄阳市沮漳河流域保护条例.lean#L25) · [第 42 条 · 周期办理](条文补录1201.lean#L104) · [第 43 条 · 义务](行为规范001.lean#L223) · [第 44 条 · 义务](行为规范001.lean#L227) · [第 45 条 · 分句条件义务](条文补录601.lean#L144) · [第 46 条 · 义务](行为规范001.lean#L231) · [第 47 条 · 义务](行为规范001.lean#L235) · [第 48 条 · 义务](行为规范001.lean#L239) · [第 49 条 · 法律法规转致](条文补录1001.lean#L169) · [第 50 条 · 罚款区间](条文补录001.lean#L568) · [第 51 条 · 罚款区间](数值规则.lean#L133) · [第 52 条 · 罚款区间](条文补录001.lean#L581) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L182) · [54](襄阳市沮漳河流域保护条例.lean#L49) |
| [襄阳市电动自行车管理条例](原文/襄阳市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L392) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L277) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 社会公开](条文补录1201.lean#L117) · [第 8 条 · 条件许可行为](条文补录901.lean#L38) · [第 9 条 · 期限余量](数值规则.lean#L159) · [10](襄阳市电动自行车管理条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L281) · [12](襄阳市电动自行车管理条例.lean#L40) · [13](襄阳市电动自行车管理条例.lean#L54) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 15 条 · 义务](行为规范001.lean#L285) · [第 16 条 · 鼓励事项](条文补录1501.lean#L82) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 19 条 · 年满周岁](条文补录101.lean#L90) · [第 20 条 · 义务](行为规范001.lean#L289) · [第 21 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L145) · [第 23 条 · 义务](行为规范001.lean#L293) · [第 24 条 · 决定审批主体](条文补录2201.lean#L64) · [第 25 条 · 义务](行为规范001.lean#L297) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 27 条 · 罚款区间](条文补录001.lean#L620) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 29 条 · 罚款区间](条文补录001.lean#L633) · [第 30 条 · 条件许可行为](条文补录901.lean#L51) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [34](襄阳市电动自行车管理条例.lean#L69) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 37 条 · 何时开始施行](条文补录001.lean#L647) |
| [襄阳市非物质文化遗产保护条例](原文/襄阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L430) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 并列两项任务](条文补录1101.lean#L143) · [第 8 条 · 会同办理](条文补录1201.lean#L143) · [9](襄阳市非物质文化遗产保护条例.lean#L9) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L351) · [第 12 条 · 条件许可行为](条文补录901.lean#L64) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 法律法规转致](条文补录1001.lean#L247) · [第 17 条 · 罚款区间](条文补录001.lean#L689) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 19 条 · 何时开始施行](条文补录001.lean#L702) |
| [襄阳市人民代表大会及其常务委员会立法条例](原文/襄阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L62) · [第 6 条 · 义务](行为规范001.lean#L66) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 日数余量](条文补录001.lean#L103) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 25 条 · 提前量](条文补录101.lean#L26) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 27 条 · 派员职责核对](条文补录2801.lean#L26) · [第 28 条 · 主体许可行为](条文补录901.lean#L25) · [第 29 条 · 分句条件义务](条文补录601.lean#L53) · [第 30 条 · 条件义务](条文补录401.lean#L28) · [第 31 条 · 阶段义务](条文补录501.lean#L28) · [第 32 条 · 报告报送要求](条文补录2401.lean#L37) · [第 33 条 · 数量下限](条文补录101.lean#L38) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 过半数](条文补录101.lean#L51) · [第 41 条 · 可选决策程序](条文补录3101.lean#L54) · [第 42 条 · 期限余量](数值规则.lean#L39) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 45 条 · 决定审批主体](条文补录2201.lean#L25) · [第 46 条 · 日数余量](条文补录001.lean#L116) · [第 47 条 · 并列行为核对](条文补录2301.lean#L26) · [第 48 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 49 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 50 条 · 数量下限](条文补录101.lean#L65) · [第 51 条 · 条件义务](条文补录401.lean#L41) · [第 52 条 · 条件义务](条文补录401.lean#L54) · [第 53 条 · 报告报送要求](条文补录2401.lean#L50) · [第 54 条 · 条件义务](条文补录401.lean#L67) · [第 55 条 · 日数余量](条文补录001.lean#L129) · [第 56 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 57 条 · 何时开始施行](条文补录14201.lean#L28) |
| [襄阳市海绵城市建设管理条例](原文/襄阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L375) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 并列三项任务](条文补录1101.lean#L91) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L246) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 义务](行为规范001.lean#L250) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L254) · [第 16 条 · 义务](行为规范001.lean#L258) · [第 17 条 · 条件禁止](条文补录401.lean#L119) · [第 18 条 · 义务](行为规范001.lean#L262) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 普遍禁止](条文补录701.lean#L66) · [第 22 条 · 义务限定核对·依据或标准](条文补录14802.lean#L12) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L266) · [第 26 条 · 义务](行为规范001.lean#L270) · [第 27 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 28 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 30 条 · 罚款区间](数值规则.lean#L146) · [第 31 条 · 罚款区间](条文补录001.lean#L594) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 33 条 · 何时开始施行](条文补录001.lean#L607) |
| [襄阳市长渠世界灌溉工程遗产保护条例](原文/襄阳市长渠世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L409) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范001.lean#L304) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 清单义务适用](条文补录2001.lean#L41) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L308) · [第 9 条 · 义务](行为规范001.lean#L312) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L316) · [第 14 条 · 义务](行为规范001.lean#L320) · [第 15 条 · 义务](行为规范001.lean#L324) · [第 16 条 · 并列两项任务](条文补录1101.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L328) · [第 18 条 · 义务](行为规范001.lean#L332) · [第 19 条 · 会同办理](条文补录1201.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L336) · [第 21 条 · 义务](行为规范001.lean#L340) · [第 22 条 · 义务](行为规范001.lean#L344) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 并列两项任务](条文补录1101.lean#L117) · [第 25 条 · 并列两项任务](条文补录1101.lean#L130) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 28 条 · 法律法规转致](条文补录1001.lean#L221) · [第 29 条 · 罚款区间](条文补录001.lean#L660) · [第 30 条 · 罚款区间](条文补录001.lean#L673) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L234) · [32](施行日期.lean#L1) |
| [襄阳市鱼梁洲生态保护条例](原文/襄阳市鱼梁洲生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 义务](行为规范001.lean#L358) · [第 5 条 · 条件义务](条文补录401.lean#L158) · [第 6 条 · 义务](行为规范001.lean#L362) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L366) · [第 10 条 · 义务](行为规范001.lean#L370) · [第 11 条 · 义务](行为规范001.lean#L374) · [第 12 条 · 义务](行为规范001.lean#L378) · [第 13 条 · 分项禁止](条文补录301.lean#L454) · [第 14 条 · 义务](行为规范001.lean#L382) · [第 15 条 · 义务](行为规范001.lean#L386) · [第 16 条 · 罚款区间](数值规则.lean#L179) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 19 条 · 何时开始施行](条文补录14201.lean#L73) |
