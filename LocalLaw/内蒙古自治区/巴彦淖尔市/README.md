# 巴彦淖尔市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 408 / 408 个可计条号，其中 399 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [巴彦淖尔市乌梁素海流域生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第三条　流域生态保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，遵循生态优先、绿色发展，统筹谋划、协同推进，量水而行、节水为重，因地制宜、分类施策的原则。

[第 3 条 · 生态保护规划原则 · 查看 Lean 形式化](巴彦淖尔市乌梁素海流域生态保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护规划原则。流域规划兼顾生态优先、协同、节水和因地制宜 -/
def basinPlanningPrinciples (ecologyPriority coordinated waterConservation tailored : Bool) : Bool :=
  ecologyPriority && coordinated && waterConservation && tailored

theorem fails_without_water_conservation (ecologyPriority coordinated tailored : Bool) :
    basinPlanningPrinciples ecologyPriority coordinated false tailored = false := by
  cases ecologyPriority <;> cases coordinated <;> rfl

example : basinPlanningPrinciples true true true true = true := rfl
example : basinPlanningPrinciples true false true true = false := rfl
```

</details>

> 第三十八条　流域内实行重点污染物排放总量控制制度。除国家确定的重点污染物外，对自治区人民政府确定的其他重点污染物排放实行总量控制。

[第 38 条 · 重点污染物排放总量控制 · 查看 Lean 形式化](巴彦淖尔市乌梁素海流域生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点污染物排放总量控制。流域内国家或自治区人民政府确定的重点污染物排放纳入总量控制 -/
def subjectToTotalControl (inBasin nationalDesignation regionalDesignation : Bool) : Bool :=
  inBasin && (nationalDesignation || regionalDesignation)

theorem regionalDesignation_sufficesInBasin :
    subjectToTotalControl true false true = true := by decide

example : subjectToTotalControl true true false = true := by decide
example : subjectToTotalControl true false false = false := by decide
example : subjectToTotalControl false true true = false := by decide
```

</details>

> 第五十四条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 54 条 · 既有处罚规定适用 · 查看 Lean 形式化](巴彦淖尔市乌梁素海流域生态保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有处罚规定适用。违反条例的行为已有法律法规具体处罚规定时，从该规定 -/
def usesExistingPenalty (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem usesExistingPenalty_iff (violatesOrdinance hasSpecificPenalty : Bool) :
    usesExistingPenalty violatesOrdinance hasSpecificPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificPenalty <;> decide

example : usesExistingPenalty true true = true := by decide
example : usesExistingPenalty true false = false := by decide
example : usesExistingPenalty false true = false := by decide
```

</details>

### [巴彦淖尔市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](巴彦淖尔市人民代表大会及其常务委员会立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [巴彦淖尔市农田灌溉用水管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59)

索引公布日 2025-08-07，施行日 2026-01-01。

> 第十一条　市、旗县区人民政府应当在保障粮食安全的前提下，综合考虑本地区水资源承载能力，引导种植主体科学合理优化农作物种植结构和规模，推广区域化种植和集中连片种植，选育推广低耗水、高耐旱、增收益的农作物，降低农田灌溉耗水量。

[第 11 条 · 市、旗县区人民政府引导优化农作物种植结构和规模 · 查看 Lean 形式化](巴彦淖尔市农田灌溉用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗县区人民政府引导优化农作物种植结构和规模。把粮食安全前提和对本地区水资源承载能力的综合考虑作为两项独立核对事项。 -/
def cropAdjustmentChecks (foodSecurity regionalWaterCapacityConsidered : Bool) : Bool :=
  foodSecurity && regionalWaterCapacityConsidered

theorem cropAdjustmentFailsWithoutWaterAssessment (foodSecurity : Bool) :
    cropAdjustmentChecks foodSecurity false = false := by
  cases foodSecurity <;> decide

example : cropAdjustmentChecks true true = true := by decide
example : cropAdjustmentChecks true false = false := by decide
example : cropAdjustmentChecks false true = false := by decide
```

</details>

> 第十二条　市、旗县区人民政府及其水行政、农牧主管部门和灌区管理单位应当科学有序推进不同类型水源工程建设，加大对农田灌溉设施的资金投入，根据农田灌溉用水规划、计划，加快推进灌区现代化改造，完善灌溉工程的改造配套和渠系防渗处理，强化田间工程与水源工程、骨干水利工程配套项目建设，提高灌溉水的利用效率。

[第 12 条 · 依据农田灌溉用水规划、计划推进灌区现代化改造 · 查看 Lean 形式化](巴彦淖尔市农田灌溉用水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依据农田灌溉用水规划、计划推进灌区现代化改造。分别核对改造工作是否依据农田灌溉用水规划和农田灌溉用水计划。 -/
def irrigationModernizationBasis (followsWaterUsePlanning followsWaterUsePlan : Bool) : Bool :=
  followsWaterUsePlanning && followsWaterUsePlan

theorem irrigationModernizationNeedsPlan (followsWaterUsePlan : Bool)
    (checked : irrigationModernizationBasis true followsWaterUsePlan = true) :
    followsWaterUsePlan = true := by
  simpa [irrigationModernizationBasis] using checked

example : irrigationModernizationBasis true true = true := by decide
example : irrigationModernizationBasis true false = false := by decide
example : irrigationModernizationBasis false true = false := by decide
```

</details>

> 第二十八条　本条例自2026年1月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [巴彦淖尔市农药污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第六条　为了做到农药污染源可追溯，农药经营依法实行许可制度，但经营卫生用农药的除外。

[第 6 条 · 经营许可适用范围 · 查看 Lean 形式化](巴彦淖尔市农药污染防治条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可适用范围。经营农药适用许可要求，经营卫生用农药除外 -/
def pesticideBusinessLicenseRequired (sellingPesticides publicHealthUse : Bool) : Bool :=
  sellingPesticides && !publicHealthUse

theorem public_health_products_exempt :
    pesticideBusinessLicenseRequired true true = false := rfl

example : pesticideBusinessLicenseRequired true false = true := rfl
example : pesticideBusinessLicenseRequired false false = false := rfl
```

</details>

> 第九条　农药经营者应当向农药使用者询问病虫害发生情况并科学推荐农药，必要时应当实地查看病虫害发生情况，并正确说明农药的使用范围、使用方法、剂量、中毒急救措施、可能造成的污染和其他注意事项，不得误导农药使用者。

[第 9 条 · 经营者咨询与说明义务 · 查看 Lean 形式化](巴彦淖尔市农药污染防治条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者咨询与说明义务。经营者须询问、科学推荐、在必要时实地查看、正确说明且不得误导 -/
def pesticideAdviceCompliant
    (asked recommended visitRequired visited correctlyExplained misled : Bool) : Bool :=
  asked && recommended && (!visitRequired || visited) && correctlyExplained && !misled

theorem required_visit_cannot_be_omitted (asked recommended explained misled : Bool) :
    pesticideAdviceCompliant asked recommended true false explained misled = false := by
  cases asked <;> cases recommended <;> rfl

example : pesticideAdviceCompliant true true false false true false = true := rfl
example : pesticideAdviceCompliant true true true true true true = false := rfl
```

</details>

> 第十二条　市、旗县区人民政府农牧、林业草原主管部门及所属的技术推广机构应当指导农药使用者按照有关规定使用农药，防止环境污染、农药中毒和药害事故发生。

[第 12 条 · 主管部门和技术推广机构的指导职责 · 查看 Lean 形式化](巴彦淖尔市农药污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门和技术推广机构的指导职责。市、旗县区农牧和林业草原主管部门及其所属的技术推广机构承担合规指导职责。 -/
inductive GuidanceOffice where
  | agriculture | forestryGrassland | other
  deriving DecidableEq

inductive GuidanceActor where
  | department (office : GuidanceOffice)
  | affiliatedExtensionBody (office : GuidanceOffice)
  | unaffiliatedBody

def mustProvideComplianceGuidance : GuidanceActor → Bool
  | .department office | .affiliatedExtensionBody office => office != .other
  | .unaffiliatedBody => false

theorem extension_guidance_depends_on_affiliation (office : GuidanceOffice) :
    mustProvideComplianceGuidance (.affiliatedExtensionBody office) =
      mustProvideComplianceGuidance (.department office) := rfl

example : mustProvideComplianceGuidance (.affiliatedExtensionBody .forestryGrassland) = true := by decide
example : mustProvideComplianceGuidance (.affiliatedExtensionBody .other) = false := by decide
```

</details>

> 第十七条　专业化病虫害防治服务组织开展农作物病虫害预防控制航空作业应当采取下列措施，避免环境污染和药害事故发生：
> （一）优先使用绿色防控技术和先进施药机械以及安全、高效、低毒、低残留农药。
> （二）在作业前充分查看施药地块周边敏感作物。
> （三）按照国家有关规定，在作业三日前向相邻地块种植者通知或者公告作业范围、时间、施药种类以及注意事项。突发性、爆发性病虫害防治应当及时通知或者公告上述事项。

[第 17 条 · 相邻种植者的通知或公告 · 查看 Lean 形式化](巴彦淖尔市农药污染防治条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相邻种植者的通知或公告。常规情形须提前至少三日告知，突发或暴发情形须及时告知 -/
def aerialOperationNoticeCompliant
    (emergency notifiedOrAnnounced complete timely : Bool) (leadDays : Nat) : Bool :=
  notifiedOrAnnounced && complete && (if emergency then timely else decide (3 ≤ leadDays))

theorem two_days_insufficient_for_ordinary_notice (timely : Bool) :
    aerialOperationNoticeCompliant false true true timely 2 = false := rfl

example : aerialOperationNoticeCompliant false true true false 3 = true := rfl
example : aerialOperationNoticeCompliant true true true true 0 = true := rfl
example : aerialOperationNoticeCompliant true true false true 0 = false := rfl
```

</details>

> 第二十一条　专业化病虫害防治服务组织、从事农产品生产的农民专业合作社或者个人等农药使用者应当妥善收集农药包装废弃物，及时交回农药经营者或者回收服务机构。
> 农药使用者在配制农药过程中应当通过反复清洗等方式减少、清除农药包装废弃物内的残留农药。

[第 21 条 · 包装废弃物收集和交回 · 查看 Lean 形式化](巴彦淖尔市农药污染防治条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 包装废弃物收集和交回。农药使用者应妥善收集并及时交回经营者或回收服务机构 -/
def pesticidePackagingReturnCompliant
    (properlyCollected timely returnedToDealer returnedToCollectionService : Bool) : Bool :=
  properlyCollected && timely && (returnedToDealer || returnedToCollectionService)

theorem dealer_is_valid_return_recipient (returnedToCollectionService : Bool) :
    pesticidePackagingReturnCompliant true true true returnedToCollectionService = true := rfl

example : pesticidePackagingReturnCompliant true true false true = true := rfl
example : pesticidePackagingReturnCompliant true false true false = false := rfl
```

</details>

> 第三十二条　市、旗县区人民政府农牧主管部门对辖区内农药的生产、经营、使用及其包装废弃物回收进行定期和不定期监督、检查，必要时按照规定抽取样品和索取有关资料，有关单位和个人不得拒绝和隐瞒。

[第 32 条 · 农牧主管部门对辖区活动的监督检查权责 · 查看 Lean 形式化](巴彦淖尔市农药污染防治条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农牧主管部门对辖区活动的监督检查权责。市、旗县区农牧主管部门对辖区内法定活动实施定期和不定期检查，必要时依规索取资料。 -/
inductive RegulatedMatter where
  | production | business | use | packagingRecovery | other
  deriving DecidableEq

def withinInspectionRemit (inJurisdiction : Bool) (matter : RegulatedMatter) : Bool :=
  inJurisdiction && (matter != .other)

def mayRequestRecords (inJurisdiction : Bool) (matter : RegulatedMatter)
    (necessary followsRules : Bool) : Bool :=
  withinInspectionRemit inJurisdiction matter && necessary && followsRules

theorem request_records_requires_local_matter_and_necessity
    (inJurisdiction : Bool) (matter : RegulatedMatter) (necessary followsRules : Bool)
    (h : mayRequestRecords inJurisdiction matter necessary followsRules = true) :
    inJurisdiction = true ∧ matter ≠ .other ∧ necessary = true ∧ followsRules = true := by
  cases inJurisdiction <;> cases matter <;> cases necessary <;> cases followsRules <;>
    simp_all [mayRequestRecords, withinInspectionRemit]

example : mayRequestRecords true .packagingRecovery true true = true := by decide
example : mayRequestRecords true .packagingRecovery false true = false := by decide
example : mayRequestRecords false .production true true = false := by decide
```

</details>

### [巴彦淖尔市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9)

索引公布日 2022-12-08，施行日 2023-01-01。

> 第六条　犬只收容中心负责对遗弃犬、遗失犬、流浪犬、没收犬和疑似患有传染病的犬只的收容管理；对患有狂犬病等其它严重传染疾病的犬只立即捕杀，并由农牧部门对犬尸进行无害化处理。

[第 6 条 · 犬只收容中心职责 · 查看 Lean 形式化](巴彦淖尔市城市养犬管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只收容中心职责。犬只收容中心负责所列类别犬只的收容管理 -/
def dogCenterResponsible (abandoned lost stray confiscated suspectedInfectious : Bool) : Bool :=
  abandoned || lost || stray || confiscated || suspectedInfectious

theorem confiscated_dogs_within_center_responsibility
    (abandoned lost stray suspectedInfectious : Bool) :
    dogCenterResponsible abandoned lost stray true suspectedInfectious = true := by
  cases abandoned <;> cases lost <;> cases stray <;> rfl

example : dogCenterResponsible false true false false false = true := rfl
example : dogCenterResponsible false false false false false = false := rfl
```

</details>

> 第十七条　发现疑似患有狂犬病等人犬共患传染病的犬只，监管责任人应当立即采取隔离等控制措施，并向当地农牧部门报告；农牧部门接到报告后，应当及时采取必要的控制处理措施，对确认患有狂犬病的犬只，按照有关规定进行捕杀和无害化处理，养犬人及其他相关部门应当予以配合。

[第 17 条 · 向当地农牧部门报告 · 查看 Lean 形式化](巴彦淖尔市城市养犬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向当地农牧部门报告。发现疑似人犬共患传染病犬只即触发监管责任人的报告义务 -/
def suspectedDogReportingCompliant (foundSuspectedCase reportedToLocalDepartment : Bool) : Bool :=
  !foundSuspectedCase || reportedToLocalDepartment

theorem missing_report_violates_duty_after_discovery :
    suspectedDogReportingCompliant true false = false := rfl

example : suspectedDogReportingCompliant true true = true := rfl
example : suspectedDogReportingCompliant false false = true := rfl
```

</details>

> 第二十二条　违反本条例第十一条规定，饲养禁养犬的，由公安机关责令在十日内依法处置，逾期不处置的，没收其犬只，并对单位处以3000元罚款，对个人处以1000元罚款。

[第 22 条 · 公安机关对违反第十一条饲养禁养犬的处置权限 · 查看 Lean 形式化](巴彦淖尔市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关对违反第十一条饲养禁养犬的处置权限。饲养禁养犬时，公安机关责令在十日内依法处置。逾期未处置的，没收犬只并按单位或个人分别罚款三千元或一千元。 -/
def bannedDogDisposalDeadline (keptInViolation : Bool) : Option Nat :=
  if keptInViolation then some 10 else none

def bannedDogSanction (keptInViolation overdueAndUndisposed keeperIsUnit : Bool) :
    Option (Bool × Nat) :=
  if keptInViolation && overdueAndUndisposed then
    some (true, if keeperIsUnit then 3000 else 1000)
  else none

theorem overdueBannedDogPenalty (keeperIsUnit : Bool) :
    bannedDogDisposalDeadline true = some 10 ∧
    bannedDogSanction true true keeperIsUnit =
      some (true, if keeperIsUnit then 3000 else 1000) := by
  cases keeperIsUnit <;> decide

example : bannedDogSanction true true true = some (true, 3000) := by decide
example : bannedDogSanction true true false = some (true, 1000) := by decide
example : bannedDogSanction true false true = none := by decide
```

</details>

> 第二十三条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收其犬只，五年内不予审核通过其登记申请。

[第 23 条 · 公安机关对两年内多次因违法养犬受罚的养犬人的处理权限 · 查看 Lean 形式化](巴彦淖尔市城市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关对两年内多次因违法养犬受罚的养犬人的处理权限。两年内累计因违法养犬受到三次以上行政处罚的，由公安机关没收犬只，五年内不予审核通过其登记申请。 -/
def repeatedDogKeepingSanction (qualifyingPenaltiesInTwoYears : Nat) :
    Option (Bool × Nat) :=
  if 3 ≤ qualifyingPenaltiesInTwoYears then some (true, 5) else none

theorem repeatedDogKeepingSanctionAtThreshold (count : Nat) (threshold : 3 ≤ count) :
    repeatedDogKeepingSanction count = some (true, 5) := by
  simp [repeatedDogKeepingSanction, threshold]

example : repeatedDogKeepingSanction 3 = some (true, 5) := by decide
example : repeatedDogKeepingSanction 2 = none := by decide
```

</details>

### [巴彦淖尔市城市客运交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第二十一条　巡游出租汽车经营权实行无偿配置、有期限使用，使用期限为八年。

[第 21 条 · 巡游出租汽车经营权配置方式及期限 · 查看 Lean 形式化](巴彦淖尔市城市客运交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡游出租汽车经营权配置方式及期限。配置应当无偿，使用期限为八年 -/
def cruisingTaxiAllocationFits (fee wholeYears : Nat) : Prop :=
  fee = 0 ∧ wholeYears = 8
theorem chargedAllocationFails (fee wholeYears : Nat) (charged : 0 < fee) :
    ¬ cruisingTaxiAllocationFits fee wholeYears := by
  intro fits
  exact (Nat.ne_of_gt charged) fits.1
example : cruisingTaxiAllocationFits 0 8 := by unfold cruisingTaxiAllocationFits; decide
example : ¬ cruisingTaxiAllocationFits 0 9 := by unfold cruisingTaxiAllocationFits; decide
```

</details>

> 第三十二条　网约出租汽车经营者除第三十一条规定外，应当同时遵守下列规定：
> （一）对车辆运行和服务过程进行实时动态监控，保证线上提供的驾驶员、车辆与线下实际提供服务的驾驶员、车辆一致；
> （二）建立对运营车辆、驾驶员的审查制度，不得向未取得经营许可的车辆或者驾驶员提供网约出租汽车运营服务信息对接；
> （三）如实记录车辆、驾驶员服务信息，并将相关信息及运营数据实时准确完整传输至网络预约出租汽车监管信息交互平台；
> （四）车辆不得喷涂、张贴、安装巡游出租汽车运营标志；
> （五）对经营过程中采集的驾驶员、约车人和乘客信息严格保密、不得篡改，除法律、法规规定外，不得向第三方提供；
> （六）依法配合相关部门开展调取查阅数据信息等工作；
> （七）法律、法规的其他规定。

[第 32 条 · 第二项信息对接经营许可限制 · 查看 Lean 形式化](巴彦淖尔市城市客运交通管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项信息对接经营许可限制。提供运营服务信息对接时，车辆和驾驶员均须取得经营许可 -/
def informationConnectionFits (connected vehicleLicensed driverLicensed : Bool) : Bool :=
  !connected || (vehicleLicensed && driverLicensed)
theorem driverPermitRequiredForConnectedService (vehicleLicensed driverLicensed : Bool)
    (fits : informationConnectionFits true vehicleLicensed driverLicensed = true) :
    driverLicensed = true := by
  cases vehicleLicensed <;> cases driverLicensed <;> simp_all [informationConnectionFits]
example : informationConnectionFits true true true = true := by decide
example : informationConnectionFits true true false = false := by decide
```

</details>

### [巴彦淖尔市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a)

索引公布日 2019-01-02，施行日 2019-03-01。

> 第二十五条　携带宠物出户时，应当将宠物放入宠物笼或者束牵引带，主动避让老年人、残疾人、孕妇和儿童，并及时清理排泄的粪便。
> 禁止携带宠物进入国家机关办公场所、医疗机构诊疗场所、教育机构办学场所、图书馆、体育馆、餐饮店等封闭的公共场所，但是动物医疗机构除外。

[第 25 条 · 携带宠物进入封闭公共场所的禁止规则及例外 · 查看 Lean 形式化](巴彦淖尔市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带宠物进入封闭公共场所的禁止规则及例外。适用列举等封闭公共场所，动物医疗机构除外。 -/
def petEntryProhibited (coveredEnclosedPublicPlace animalMedicalFacility : Bool) : Bool :=
  coveredEnclosedPublicPlace && !animalMedicalFacility

theorem animal_medical_facilities_are_exempt (covered : Bool) :
    petEntryProhibited covered true = false := by
  cases covered <;> decide

example : petEntryProhibited true false = true := by decide
example : petEntryProhibited true true = false := by decide
```

</details>

> 第二十七条　工业、医疗、屠宰、生物制品等产生的垃圾不得混入生活垃圾排放。

[第 27 条 · 生活垃圾混排禁令 · 查看 Lean 形式化](巴彦淖尔市城市市容和环境卫生管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾混排禁令。工业、医疗、屠宰、生物制品等来源的垃圾不得混入生活垃圾排放 -/
def householdWasteMixingProhibited
    (industrial medical slaughter biologicalProducts otherCovered mixedDischarge : Bool) : Bool :=
  (industrial || medical || slaughter || biologicalProducts || otherCovered) && mixedDischarge

theorem industrial_waste_mixing_prohibited (medical slaughter biologicalProducts otherCovered : Bool) :
    householdWasteMixingProhibited true medical slaughter biologicalProducts otherCovered true = true :=
  rfl

example : householdWasteMixingProhibited false true false false false true = true := rfl
example : householdWasteMixingProhibited true false false false false false = false := rfl
```

</details>

> 第三十二条　建设工程的施工现场应当按照规定设置车辆清洗设施和摄像头等监控设备，进出口的路面实行硬化处理，防止车辆带泥或者污物上路污染城市道路。

[第 32 条 · 施工现场的车辆清洗设施和进出口路面硬化 · 查看 Lean 形式化](巴彦淖尔市城市市容和环境卫生管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场的车辆清洗设施和进出口路面硬化。仅检验依规定设置车辆清洗设施与硬化进出口路面两项。 -/
def siteWashingAndPaving (washingInstalledAsRequired entrancesPaved : Bool) : Bool :=
  washingInstalledAsRequired && entrancesPaved

theorem vehicle_washing_does_not_suffice :
    siteWashingAndPaving true false = false := by decide

example : siteWashingAndPaving true true = true := by decide
example : siteWashingAndPaving false true = false := by decide
```

</details>

### [巴彦淖尔市河套灌区水利工程保护条例](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9)

索引公布日 2023-04-10，施行日 2023-04-10。

> 第十条　灌区水利工程管理单位和农民用水合作组织，应当按照操作规程及规范对所管理的水闸、扬水站等调（提）水建筑物进行操作；负责所管渠道的调水、配水、防汛、灌溉管理和水费收缴工作；为水行政、农牧主管部门提供相关基础统计数据。

[第 10 条 · 管理单位和农民用水合作组织的基础统计数据职责 · 查看 Lean 形式化](巴彦淖尔市河套灌区水利工程保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理单位和农民用水合作组织的基础统计数据职责。分别检查是否向水行政和农牧主管部门提供相关基础统计数据 -/
def statisticsProvided (toWaterAuthority toAgricultureAuthority : Bool) : Bool :=
  toWaterAuthority && toAgricultureAuthority

theorem both_statistics_recipients_required :
    statisticsProvided true false = false := rfl

example : statisticsProvided true true = true := rfl
example : statisticsProvided false true = false := rfl
```

</details>

> 第十六条　灌区水利工程依法实行维修养护，并加强规范化管理，保证其完整、安全。
> 政府投资建设的大中型灌区水利工程，按照工程管理权限确定的单位负责运行维护，鼓励通过多种方式引进社会力量参与运行维护。
> 政府投资建设或者财政补助建设的小型灌区水利工程，按照规定交由农民用水合作组织、个人使用和管理的，由受益者或者受委托单位、个人负责运行维护。

[第 16 条 · 小型灌区水利工程运行维护 · 查看 Lean 形式化](巴彦淖尔市河套灌区水利工程保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型灌区水利工程运行维护。检查政府投资或财政补助建设的小型工程是否依规交由合作组织或个人使用和管理 -/
def beneficiaryOrDelegateMaintains
    (small governmentInvestment fiscalSubsidy dulyAssigned : Bool) : Bool :=
  small && (governmentInvestment || fiscalSubsidy) && dulyAssigned

theorem small_project_requires_assignment :
    beneficiaryOrDelegateMaintains true false true false = false := rfl

example : beneficiaryOrDelegateMaintains true false true true = true := rfl
example : beneficiaryOrDelegateMaintains true true false true = true := rfl
example : beneficiaryOrDelegateMaintains true false false true = false := rfl
example : beneficiaryOrDelegateMaintains false true false true = false := rfl
```

</details>

### [巴彦淖尔市阴山岩画保护条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105)

索引公布日 2022-01-17，施行日 2022-03-01。

> 第十一条　在阴山岩画的保护范围和建设控制地带内，不得进行下列活动：
> （一）存放爆炸性、易燃性、放射性、毒害性、腐蚀性等危害阴山岩画安全的物品；
> （二）从事爆破、射击、开山、掘土、移土、采砂、采石、挖塘、烧砖等活动；
> （三）占用或者破坏划定保留的绿地、河流水系、道路；
> （四）擅自摆摊设点；
> （五）排放污染物，随意倾倒废弃物；
> （六）修建墓地；
> （七）种植危害阴山岩画的植物；
> （八）法律法规禁止的其他活动。
> 因特殊情况，需要在阴山岩画的保护范围和建设控制地带内，从事前款第二项所列活动的，应当按照有关法律法规的规定办理。

[第 11 条 · 第一款第三、四项 · 查看 Lean 形式化](巴彦淖尔市阴山岩画保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三、四项。在保护范围或建设控制地带内，不得占用或破坏划定保留的绿地、河流水系或道路，也不得擅自摆摊设点 -/
def prohibitedRockArtSiteUse
    (inProtectionArea inConstructionControlZone occupiesReserved damagesReserved
      stall authorized : Prop) : Prop :=
  (inProtectionArea ∨ inConstructionControlZone) ∧
    (occupiesReserved ∨ damagesReserved ∨ (stall ∧ ¬ authorized))

theorem eitherZoneCoversUnauthorizedStalls :
    prohibitedRockArtSiteUse True False False False True False ∧
    prohibitedRockArtSiteUse False True False False True False := by
  simp [prohibitedRockArtSiteUse]

example : prohibitedRockArtSiteUse False True True False True True := by
  simp [prohibitedRockArtSiteUse]
example : ¬ prohibitedRockArtSiteUse True False False False True True := by
  simp [prohibitedRockArtSiteUse]
```

</details>

> 第十六条　违反本条例第十二条的规定，擅自在阴山岩画保护范围和建设控制地带内拍摄电影、电视节目或者广告的，由市、旗县区人民政府文物主管部门责令停止；对阴山岩画造成损失的，予以赔偿。

[第 16 条 · 违反第十二条擅自拍摄情形 · 查看 Lean 形式化](巴彦淖尔市阴山岩画保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十二条擅自拍摄情形。保护范围或建设控制地带内擅自拍摄电影、电视节目或广告时，主管部门责令停止；造成岩画损失时还须赔偿 -/
def stopRockArtFilming
    (inProtectedZone film television advertisement authorized : Prop) : Prop :=
  inProtectedZone ∧ (film ∨ television ∨ advertisement) ∧ ¬ authorized

def compensateRockArtFilmingDamage
    (inProtectedZone film television advertisement authorized damageToRockArt : Prop) : Prop :=
  stopRockArtFilming inProtectedZone film television advertisement authorized ∧ damageToRockArt

theorem damageAddsCompensationToStopOrder :
    stopRockArtFilming True False True False False ∧
    ¬ compensateRockArtFilmingDamage True False True False False False ∧
    compensateRockArtFilmingDamage True False True False False True := by
  simp [compensateRockArtFilmingDamage, stopRockArtFilming]

example : compensateRockArtFilmingDamage True False False True False True := by
  simp [compensateRockArtFilmingDamage, stopRockArtFilming]
example : ¬ stopRockArtFilming True True False False True := by
  simp [stopRockArtFilming]
```

</details>

### [巴彦淖尔市集中式饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第八条　饮用水水源的确定，应当避开污染或者可能污染水体的建设项目和工程设施，与水功能区划、水环境功能区划、饮用水水源保护区划定及管理相衔接，符合国家和自治区有关标准。

[第 8 条 · 饮用水水源的确定 · 查看 Lean 形式化](巴彦淖尔市集中式饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源的确定。避开污染及可能污染水体的项目和设施，衔接各项区划与管理，符合国家和自治区标准 -/
def sourceSelection (avoidsPollution waterFunction environmentalFunction
    protectionDelineation protectionManagement national regional : Bool) : Bool :=
  avoidsPollution && waterFunction && environmentalFunction &&
    protectionDelineation && protectionManagement && national && regional

theorem bothStandardsRequired (avoid wf ef delineation management national regional : Bool)
    (h : sourceSelection avoid wf ef delineation management national regional = true) :
    national = true ∧ regional = true := by
  cases national <;> cases regional <;> simp_all [sourceSelection]

example : sourceSelection true true true true true true true = true := rfl
example : sourceSelection true true false true true true true = false := rfl
```

</details>

> 第十七条　饮用水水源保护区内禁止使用农药。
> 饮用水水源流域范围内的农业生产者应当采用测土配方施肥、病虫害绿色防控等新技术，严格控制并安全、合理使用化肥、农药，降低农业面源污染。

[第 17 条 · 保护区用药与流域农业生产 · 查看 Lean 形式化](巴彦淖尔市集中式饮用水水源保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区用药与流域农业生产。保护区禁止使用农药，流域农业生产者须采用新技术并严格控制、安全合理使用化肥农药 -/
def agriculturalCompliance (inProtectionZone inWatershed usesPesticide
    newTech strictControl safeUse reasonableUse : Bool) : Bool :=
  !(inProtectionZone && usesPesticide) &&
    (!inWatershed || (newTech && strictControl && safeUse && reasonableUse))

theorem watershedPracticesDoNotLiftBan (inWatershed : Bool) :
    agriculturalCompliance true inWatershed true true true true true = false := rfl

example : agriculturalCompliance false true true true true true true = true := rfl
example : agriculturalCompliance false true true false true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [巴彦淖尔市乌梁素海流域生态保护条例](原文/巴彦淖尔市乌梁素海流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [3](巴彦淖尔市乌梁素海流域生态保护条例.lean#L53) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 并列四项任务](条文补录1101.lean#L39) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L24) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 22 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 25 条 · 组织开展活动](条文补录1701.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L32) · [第 27 条 · 义务](行为规范001.lean#L36) · [第 28 条 · 编制文件](条文补录1601.lean#L25) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 30 条 · 明示途径核对](条文补录2701.lean#L12) · [第 31 条 · 符合要求核对](条文补录3801.lean#L12) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 33 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 34 条 · 并列五项任务](条文补录1101.lean#L52) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 36 条 · 组织实施事项](条文补录1701.lean#L38) · [第 37 条 · 义务](行为规范001.lean#L40) · [38](巴彦淖尔市乌梁素海流域生态保护条例.lean#L11) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 40 条 · 符合要求核对](条文补录3801.lean#L26) · [第 41 条 · 义务](行为规范001.lean#L44) · [第 42 条 · 义务](行为规范001.lean#L48) · [第 43 条 · 义务](行为规范001.lean#L52) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 45 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 46 条 · 并列四项任务](条文补录1101.lean#L65) · [第 47 条 · 加强工作](条文补录1701.lean#L51) · [第 48 条 · 分项禁止](条文补录301.lean#L14) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 50 条 · 并列两项任务](条文补录1101.lean#L78) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 53 条 · 逐年办理](条文补录1201.lean#L13) · [54](巴彦淖尔市乌梁素海流域生态保护条例.lean#L26) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 56 条 · 何时开始施行](条文补录14201.lean#L14) |
| [巴彦淖尔市人民代表大会及其常务委员会立法条例](原文/巴彦淖尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 主体许可行为](条文补录901.lean#L12) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L59) · [第 6 条 · 义务](行为规范001.lean#L63) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L27) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 可选行为记录](条文补录9901.lean#L12) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 派员职责核对](条文补录2801.lean#L39) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](巴彦淖尔市人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L54) · [第 46 条 · 可选办理方式](条文补录3101.lean#L68) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 48 条 · 日数余量](条文补录001.lean#L14) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 54 条 · 过半数](条文补录101.lean#L42) · [第 55 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 56 条 · 并列行为核对](条文补录2301.lean#L12) · [第 57 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 58 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 59 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 60 条 · 义务](行为规范001.lean#L67) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 63 条 · 条件义务](条文补录401.lean#L28) · [第 64 条 · 主体许可行为](条文补录901.lean#L25) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 68 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 69 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 70 条 · 何时开始施行](条文补录14201.lean#L28) |
| [巴彦淖尔市农田灌溉用水管理条例](原文/巴彦淖尔市农田灌溉用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L44) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L74) · [第 8 条 · 并列行为核对](条文补录2301.lean#L26) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 办理程度核对](条文补录2501.lean#L52) · [11](巴彦淖尔市农田灌溉用水管理条例.lean#L11) · [12](巴彦淖尔市农田灌溉用水管理条例.lean#L27) · [第 13 条 · 并列五项任务](条文补录1101.lean#L91) · [第 14 条 · 并列四项任务](条文补录1101.lean#L104) · [第 15 条 · 可选办理方式](条文补录3101.lean#L82) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 17 条 · 加强工作](条文补录1701.lean#L77) · [第 18 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 并列义务](条文补录401.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L78) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L39) · [第 25 条 · 加强工作](条文补录1701.lean#L103) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L26) · [28](施行日期.lean#L1) |
| [巴彦淖尔市农药污染防治条例](原文/巴彦淖尔市农药污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf) | 43 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L61) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [6](巴彦淖尔市农药污染防治条例.lean#L73) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L85) · [9](巴彦淖尔市农药污染防治条例.lean#L87) · [第 10 条 · 两项禁止](条文补录601.lean#L40) · [第 11 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [12](巴彦淖尔市农药污染防治条例.lean#L11) · [第 13 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [17](巴彦淖尔市农药污染防治条例.lean#L103) · [第 18 条 · 义务](行为规范001.lean#L89) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 20 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [21](巴彦淖尔市农药污染防治条例.lean#L122) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 26 条 · 职责分工事项](条文补录801.lean#L56) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 28 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 29 条 · 各级职责](条文补录701.lean#L14) · [第 30 条 · 义务](行为规范001.lean#L93) · [第 31 条 · 并列两项任务](条文补录1101.lean#L117) · [32](巴彦淖尔市农药污染防治条例.lean#L36) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 35 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L28) · [第 37 条 · 罚款区间](条文补录001.lean#L41) · [第 38 条 · 罚款区间](条文补录001.lean#L56) · [第 39 条 · 罚款区间](条文补录001.lean#L69) · [第 40 条 · 罚款区间](条文补录001.lean#L82) · [第 41 条 · 分句条件义务](条文补录601.lean#L53) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 何时开始施行](条文补录14401.lean#L14) |
| [巴彦淖尔市城市养犬管理条例](原文/巴彦淖尔市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [6](巴彦淖尔市城市养犬管理条例.lean#L61) · [第 7 条 · 义务](行为规范001.lean#L100) · [第 8 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L95) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 日数余量](条文补录001.lean#L112) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 13 条 · 分项义务](条文补录301.lean#L77) · [第 14 条 · 分项义务](条文补录301.lean#L97) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [17](巴彦淖尔市城市养犬管理条例.lean#L77) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 20 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 21 条 · 罚款区间](数值规则.lean#L24) · [22](巴彦淖尔市城市养犬管理条例.lean#L11) · [23](巴彦淖尔市城市养犬管理条例.lean#L35) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 25 条 · 何时开始施行](条文补录001.lean#L126) |
| [巴彦淖尔市城市客运交通管理条例](原文/巴彦淖尔市城市客运交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L116) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 9 条 · 全部条件](条文补录001.lean#L139) · [第 10 条 · 分项义务](条文补录301.lean#L132) · [第 11 条 · 提前量](条文补录101.lean#L55) · [第 12 条 · 并列依据核对](条文补录2301.lean#L40) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 15 条 · 禁止](行为规范001.lean#L107) · [第 16 条 · 分项义务](条文补录301.lean#L152) · [第 17 条 · 分项义务](条文补录301.lean#L175) · [第 18 条 · 分项义务](条文补录301.lean#L196) · [第 19 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L111) · [21](巴彦淖尔市城市客运交通管理条例.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L217) · [第 23 条 · 全部条件](条文补录001.lean#L158) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 25 条 · 全部条件](条文补录001.lean#L177) · [第 26 条 · 清单义务适用](条文补录2001.lean#L41) · [第 27 条 · 全部条件](条文补录001.lean#L196) · [第 28 条 · 日数余量](条文补录001.lean#L212) · [第 29 条 · 提前量](条文补录101.lean#L66) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 31 条 · 分项义务](条文补录301.lean#L239) · [32](巴彦淖尔市城市客运交通管理条例.lean#L25) · [第 33 条 · 分项义务](条文补录301.lean#L263) · [第 34 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 35 条 · 任一情形](条文补录001.lean#L226) · [第 36 条 · 任一情形](条文补录001.lean#L244) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 38 条 · 列举情形之一](条文补录301.lean#L287) · [第 39 条 · 义务](行为规范001.lean#L115) · [第 40 条 · 工作日数余量](条文补录001.lean#L263) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 43 条 · 任一情形](条文补录001.lean#L278) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 45 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 46 条 · 罚款区间](数值规则.lean#L37) · [第 47 条 · 罚款区间](条文补录001.lean#L295) · [第 48 条 · 任一情形](条文补录001.lean#L308) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 50 条 · 参照依据与可比性记录](条文补录14202.lean#L10) |
| [巴彦淖尔市城市市容和环境卫生管理条例](原文/巴彦淖尔市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L122) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 9 条 · 决定审批主体](条文补录2201.lean#L25) · [第 10 条 · 分项义务](条文补录301.lean#L308) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 13 条 · 分项义务](条文补录301.lean#L327) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 15 条 · 禁止](行为规范001.lean#L126) · [第 16 条 · 鼓励事项](条文补录1501.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L130) · [第 18 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 21 条 · 禁止行为](条文补录001.lean#L325) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [25](巴彦淖尔市城市市容和环境卫生管理条例.lean#L11) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [27](巴彦淖尔市城市市容和环境卫生管理条例.lean#L51) · [第 28 条 · 并列义务](条文补录401.lean#L80) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 31 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [32](巴彦淖尔市城市市容和环境卫生管理条例.lean#L27) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 35 条 · 罚款区间](条文补录001.lean#L344) · [第 36 条 · 罚款区间](条文补录001.lean#L357) · [第 37 条 · 罚款区间](条文补录001.lean#L373) · [第 38 条 · 罚款区间](条文补录001.lean#L388) · [第 39 条 · 罚款区间](条文补录001.lean#L402) · [第 40 条 · 任一情形](条文补录001.lean#L416) · [第 41 条 · 罚款区间](条文补录001.lean#L437) · [第 42 条 · 任一情形](条文补录001.lean#L455) · [第 43 条 · 罚款区间](条文补录001.lean#L470) · [第 44 条 · 罚款区间](条文补录001.lean#L484) · [第 45 条 · 罚款区间](数值规则.lean#L50) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 48 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 49 条 · 何时开始施行](条文补录14201.lean#L42) |
| [巴彦淖尔市河套灌区水利工程保护条例](原文/巴彦淖尔市河套灌区水利工程保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L145) · [第 4 条 · 义务](行为规范001.lean#L149) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L153) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L157) · [10](巴彦淖尔市河套灌区水利工程保护条例.lean#L11) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 14 条 · 禁止](行为规范001.lean#L161) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [16](巴彦淖尔市河套灌区水利工程保护条例.lean#L25) · [第 17 条 · 办理程度核对](条文补录2501.lean#L104) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 20 条 · 义务](行为规范001.lean#L165) · [第 21 条 · 义务](行为规范001.lean#L169) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 23 条 · 禁止行为](条文补录001.lean#L498) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 25 条 · 禁止](行为规范001.lean#L173) · [第 26 条 · 办理管理主体](条文补录2201.lean#L38) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 28 条 · 罚款区间](数值规则.lean#L63) · [第 29 条 · 罚款上限](条文补录101.lean#L77) · [第 30 条 · 罚款区间](条文补录001.lean#L514) · [第 31 条 · 罚款上限](条文补录101.lean#L88) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 何时开始施行](条文补录14201.lean#L56) |
| [巴彦淖尔市阴山岩画保护条例](原文/巴彦淖尔市阴山岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 职责分工事项](条文补录801.lean#L101) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 10 条 · 禁止行为](条文补录001.lean#L527) · [11](巴彦淖尔市阴山岩画保护条例.lean#L11) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 罚款上限](条文补录101.lean#L99) · [第 15 条 · 处理依据转引核对](条文补录13701.lean#L47) · [16](巴彦淖尔市阴山岩画保护条例.lean#L41) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 18 条 · 何时开始施行](条文补录14201.lean#L70) |
| [巴彦淖尔市集中式饮用水水源保护条例](原文/巴彦淖尔市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L349) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [8](巴彦淖尔市集中式饮用水水源保护条例.lean#L11) · [第 9 条 · 决定审批主体](条文补录2201.lean#L51) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 配合职责核对](条文补录2801.lean#L65) · [第 13 条 · 义务](行为规范001.lean#L180) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 15 条 · 分项禁止](条文补录301.lean#L366) · [第 16 条 · 分项禁止](条文补录301.lean#L386) · [17](巴彦淖尔市集中式饮用水水源保护条例.lean#L29) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L117) · [第 21 条 · 及时办理](条文补录1201.lean#L65) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 24 条 · 并列两项任务](条文补录1101.lean#L143) · [第 25 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 27 条 · 并列行为核对](条文补录2301.lean#L68) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 29 条 · 义务](行为规范001.lean#L184) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 31 条 · 分句条件义务](条文补录601.lean#L118) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 33 条 · 罚款区间](数值规则.lean#L76) · [第 34 条 · 罚款区间](条文补录001.lean#L546) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 何时开始施行](条文补录14201.lean#L84) |
