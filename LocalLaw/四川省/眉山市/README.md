# 眉山市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 614 / 614 个可计条号，其中 604 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [眉山市三苏遗址遗迹保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5)

索引公布日 2019-07-26，施行日 2019-09-01。

> 第八条　已核定公布为各级文物保护单位的三苏遗址遗迹保护区域，按照依法划定并公布的保护范围、建设控制地带和风貌协调区，实行分层次保护。

[第 8 条 · 分层保护 · 查看 Lean 形式化](眉山市三苏遗址遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分层保护。已核定公布的保护单位区域按照依法划定并公布的分区实行分层保护。 -/
def layeredProtection (listed zoningPublished : Bool) : Bool :=
  listed && zoningPublished
theorem a8_publishedProtectionZones : layeredProtection true true = true := by decide
example : layeredProtection false true = false := by decide
example : layeredProtection true false = false := by decide
```

</details>

> 第十六条　在三苏遗址遗迹保护范围内不得进行与遗址遗迹保护无关的工程建设或者爆破、钻探、挖掘等作业。
> 因特殊情况需要进行下列建设工程或者爆破、钻探、挖掘等作业的，应当事先征求三苏遗址遗迹保护管理机构的意见，并根据文物保护单位的级别，按照法定程序报请批准：
> （一）新建、改建、扩建文物保护设施的建设工程；
> （二）新设通信、供水、供电、供气、排污等管线；
> （三）其他建设工程或者作业。

[第 16 条 · 特殊建设工程报批 · 查看 Lean 形式化](眉山市三苏遗址遗迹保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊建设工程报批。保护范围内特殊情况需要实施所列工程或作业的，应事先征求管理机构意见，并按保护单位级别依法报批。 -/
def specialWorksProcedure (consultedBefore approvalRequestedByLevel : Bool) : Bool :=
  consultedBefore && approvalRequestedByLevel
theorem a16_consultationAloneInsufficient : specialWorksProcedure true false = false := by decide
example : specialWorksProcedure true true = true := by decide
example : specialWorksProcedure false true = false := by decide
```

</details>

### [眉山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260)

国家库索引 2024-07-31 公布，2024-10-01 施行。

> 第十六条　市、县（区）人民政府及其有关部门，应当严格执行涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单。清单之外的前述收费和保证金一律不得收取，市场主体有权拒绝缴纳。

[第 16 条 · 第一款 · 查看 Lean 形式化](眉山市优化营商环境条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于第一款所列收费或保证金。清单状态由当时适用的目录确定。返回两项
规则是否触发。清单内的项目仍须符合其他收费要求。 -/
def collectionProhibited (listed : Bool) : Bool := !listed

def mayRefuseUnderArticle16 (listed : Bool) : Bool := !listed

theorem unlisted_collection (listed : Bool) :
    (collectionProhibited listed = true ∧ mayRefuseUnderArticle16 listed = true) ↔
      listed = false := by
  cases listed <;> decide

example : collectionProhibited false = true ∧ mayRefuseUnderArticle16 false = true := by decide
example : collectionProhibited true = false ∧ mayRefuseUnderArticle16 true = false := by decide
```

</details>

> 第四十七条　依托“互联网+监管”系统，推进各部门监管业务协同开展，推行远程监管、移动监管、预警防控等非现场监管，加强监管信息的归集、共享和应用，为开展“双随机、一公开”监管、重点监管、信用监管、协同监管等提供支撑，实现事前、事中、事后监管相结合，防范化解苗头性和跨行业、跨区域风险。

[第 47 条 · 综合监管 · 查看 Lean 形式化](眉山市优化营商环境条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合监管。依托互联网监管系统协调部门业务，实施非现场监管，归集共享应用信息，支撑各种监管形式，衔接前中后监管，应对苗头及跨行业跨区域风险。 -/
def integratedMarketOversight (usesInternetOversightSystem coordinatesDepartments remoteMobileAndEarlyWarningOversight collectsInformation sharesInformation usesInformation supportsRandomPublicKeyCreditAndJointOversight coordinatesBeforeDuringAndAfter addressesEmergingAndCrossIndustryAndRegionalRisks : Bool) : Bool :=
  usesInternetOversightSystem && coordinatesDepartments && remoteMobileAndEarlyWarningOversight && collectsInformation && sharesInformation && usesInformation && supportsRandomPublicKeyCreditAndJointOversight && coordinatesBeforeDuringAndAfter && addressesEmergingAndCrossIndustryAndRegionalRisks

theorem integratedMarketOversightIff (usesInternetOversightSystem coordinatesDepartments remoteMobileAndEarlyWarningOversight collectsInformation sharesInformation usesInformation supportsRandomPublicKeyCreditAndJointOversight coordinatesBeforeDuringAndAfter addressesEmergingAndCrossIndustryAndRegionalRisks : Bool) :
    integratedMarketOversight usesInternetOversightSystem coordinatesDepartments remoteMobileAndEarlyWarningOversight collectsInformation sharesInformation usesInformation supportsRandomPublicKeyCreditAndJointOversight coordinatesBeforeDuringAndAfter addressesEmergingAndCrossIndustryAndRegionalRisks = true ↔ usesInternetOversightSystem = true ∧ coordinatesDepartments = true ∧ remoteMobileAndEarlyWarningOversight = true ∧ collectsInformation = true ∧ sharesInformation = true ∧ usesInformation = true ∧ supportsRandomPublicKeyCreditAndJointOversight = true ∧ coordinatesBeforeDuringAndAfter = true ∧ addressesEmergingAndCrossIndustryAndRegionalRisks = true := by
  simp [integratedMarketOversight, Bool.and_eq_true, and_assoc]

example : integratedMarketOversight true true true true true true true true true = true := by decide
example : integratedMarketOversight false true true true true true true true true = false := by decide
example : integratedMarketOversight true false true true true true true true true = false := by decide
example : integratedMarketOversight true true false true true true true true true = false := by decide
example : integratedMarketOversight true true true false true true true true true = false := by decide
example : integratedMarketOversight true true true true false true true true true = false := by decide
example : integratedMarketOversight true true true true true false true true true = false := by decide
example : integratedMarketOversight true true true true true true false true true = false := by decide
example : integratedMarketOversight true true true true true true true false true = false := by decide
example : integratedMarketOversight true true true true true true true true false = false := by decide
```

</details>

> 第五十八条　本条例自2024年10月1日起施行。

[第 58 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241001 day

theorem boundary : ¬ started 20240930 ∧ started 20241001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [眉山市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　农村人居环境治理坚持政府引导、村（居）民主体、多元投入、因地制宜、建管并重的原则。

[第 3 条 · 治理原则 · 查看 Lean 形式化](眉山市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。将五项原则作为治理安排的共同要求 -/
def followsRuralPrinciples (guidance residents multipleFunding locallyAdapted buildAndManage : Bool) :
    Bool := guidance && residents && multipleFunding && locallyAdapted && buildAndManage

theorem residentsRequired (guidance funding adapted both : Bool) :
    followsRuralPrinciples guidance false funding adapted both = false := by
  cases guidance <;> rfl

example : followsRuralPrinciples true true true true true = true := by decide
example : followsRuralPrinciples true true true true false = false := by decide
```

</details>

> 第三十四条　农村生活垃圾分为以下四类：
> （一）可回收物，指可以循环使用或者再生利用的废弃物；
> （二）有害垃圾，指列入《国家危险废物名录》的对人体健康、生态环境造成直接危害或者潜在危害的生活废弃物；
> （三）厨余垃圾，指家庭生活和生活性服务业等产生的可以生物降解的有机废弃物，包括家庭生活产生的餐厨垃圾、集中供餐单位产生的餐厨垃圾、农产品经营场所产生的有机垃圾；
> （四）其他垃圾，除前三项规定以外的生活废弃物。
> 市人民政府环境卫生主管部门应当结合生活垃圾的种类特点，按照前款规定公布农村生活垃圾分类目录和指南。

[第 34 条 · 生活垃圾分类与目录 · 查看 Lean 形式化](眉山市农村人居环境治理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类与目录。以已核实的类别事实判别前三项以外的其他垃圾，并检查主管部门依法公布目录和指南 -/
def otherRuralHouseholdWaste (recyclable hazardous kitchen : Bool) : Bool :=
  !(recyclable || hazardous || kitchen)

def ruralGuidancePublished (catalog guide followsStatutoryClassification : Bool) : Bool :=
  catalog && guide && followsStatutoryClassification

theorem guidePublicationRequired (catalog classification : Bool) :
    ruralGuidancePublished catalog false classification = false := by cases catalog <;> rfl

example : ruralGuidancePublished true true true = true := by decide
example : ruralGuidancePublished true false true = false := by decide
example : otherRuralHouseholdWaste false false false = true := by decide
example : otherRuralHouseholdWaste true false false = false := by decide
```

</details>

> 第三十六条　工业固体废物、医疗废物、危险废物及放射性污染物等应当按照国家规定分类处置。
> 村（居）民应当将需要拆分再处理的家具、电器等大件垃圾投放至指定的垃圾堆放站点。清运员应当定期将堆放站点的大件垃圾清运至拆解中心，未经拆解的大件垃圾不得进入生活垃圾收运处置系统。

[第 36 条 · 大件生活垃圾收运 · 查看 Lean 形式化](眉山市农村人居环境治理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大件生活垃圾收运。仅建模指定堆放、定期运至拆解中心与进入生活垃圾收运处置系统的条件 -/
def bulkyWasteRouting (designatedDeposit periodicTransportToDismantling : Bool) : Bool :=
  designatedDeposit && periodicTransportToDismantling

def bulkyWasteEntryAllowed (requiresDismantling dismantled : Bool) : Bool :=
  !requiresDismantling || dismantled

theorem undismantledBulkyWasteBarred : bulkyWasteEntryAllowed true false = false := by decide

example : bulkyWasteEntryAllowed true true = true := by decide
example : bulkyWasteEntryAllowed true false = false := by decide
example : bulkyWasteRouting true true = true := by decide
example : bulkyWasteRouting true false = false := by decide
```

</details>

> 第六十四条　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。

[第 64 条 · 处罚实施主体 · 查看 Lean 形式化](眉山市农村人居环境治理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚实施主体。相对集中行政处罚权规则指定其他实施主体时从其规定 -/
def ruralEnforcer (ordinary : Nat) (concentrated : Option Nat) : Nat :=
  match concentrated with
  | some designated => designated
  | none => ordinary

theorem designatedRuralEnforcerControls (ordinary designated : Nat) :
    ruralEnforcer ordinary (some designated) = designated := by rfl

example : ruralEnforcer 1 (some 3) = 3 := by decide
example : ruralEnforcer 1 none ≠ 3 := by decide
```

</details>

### [眉山市地方立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c)

索引公布日 2016-04-08。

> 第六十条　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据第五十九条规定，向制定机关提出审查意见、研究意见，制定机关按照所提意见对其发布的规章进行修改或者废止的，审查终止。

[第 60 条 · 审查终止 · 查看 Lean 形式化](眉山市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查终止。制定机关依审查或研究意见修改或废止规章时终止审查 -/
def reviewEnds (opinionIssued amendmentFollows repealFollows : Bool) : Bool :=
  opinionIssued && (amendmentFollows || repealFollows)

theorem opinionBasedRepealEndsReview (amended : Bool) :
    reviewEnds true amended true = true := by cases amended <;> decide

example : reviewEnds true true false = true := by decide
example : reviewEnds true false false = false := by decide
```

</details>

> 第六十一条　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查、研究认为市人民政府发布的规章同宪法、法律、法规相抵触而制定机关不予修改的，应当提出予以撤销的议案或建议，由主任会议决定提请常务委员会会议审议。

[第 61 条 · 撤销议案或建议 · 查看 Lean 形式化](眉山市地方立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤销议案或建议。审查认定抵触且制定机关不予修改时应提出撤销议案或建议，由主任会议决定是否提请审议 -/
def mustProposeRevocation (conflictFound issuerAmends : Bool) : Bool :=
  conflictFound && !issuerAmends

def revocationReferred (proposalSubmitted directorsDecideToRefer : Bool) : Bool :=
  proposalSubmitted && directorsDecideToRefer

theorem conflictRequiredForRevocationProposal (amends : Bool) :
    mustProposeRevocation false amends = false := by cases amends <;> decide

example : mustProposeRevocation true false = true := by decide
example : mustProposeRevocation true true = false := by decide
example : revocationReferred true true = true := by decide
example : revocationReferred true false = false := by decide
```

</details>

> 第六十二条　市人民代表大会有关的专门委员会和常务委员会工作机构应当按照规定要求，将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，并可以向社会公开。
> 7.  附 则

[第 62 条 · 审查反馈与公开 · 查看 Lean 形式化](眉山市地方立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查反馈与公开。依规定向审查建议提出者反馈，公开可选 -/
def feedbackSatisfied (submittedSuggestion receivedFeedback : Bool) : Bool :=
  !submittedSuggestion || receivedFeedback

def reviewDisclosure (submittedSuggestion receivedFeedback choosePublicDisclosure : Bool) :
    Bool × Bool :=
  (feedbackSatisfied submittedSuggestion receivedFeedback, choosePublicDisclosure)

theorem feedbackIndependentOfPublication (disclose : Bool) :
    (reviewDisclosure true true disclose).1 = true := by rfl

example : reviewDisclosure true true false = (true, false) := by decide
example : reviewDisclosure true false true = (false, true) := by decide
```

</details>

> 第六十五条　本条例自公布之日起施行。

[第 65 条 · 施行起点 · 查看 Lean 形式化](眉山市地方立法条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。按本地档案所记2016年4月8日公布，采用年月日数值编码核验施行起点 -/
def reachedCommencement (day : Nat) : Bool := decide (20160408 ≤ day)

theorem publicationBoundary :
    reachedCommencement 20160407 = false ∧ reachedCommencement 20160408 = true := by decide

example : reachedCommencement 20160408 = true := by decide
example : reachedCommencement 20160407 = false := by decide
```

</details>

### [眉山市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158)

索引公布日 2016-12-15，施行日 2017-01-01。

> 第六十三条　建设项目未按照依法批准的设计方案实施绿地建设的，市、县人民政府城乡规划主管部门责令限期改正，经改正符合要求的，市、县人民政府城乡规划主管部门方可办理建设工程规划核实合格证。

[第 63 条 · 偏离依法批准设计方案的绿地建设 · 查看 Lean 形式化](眉山市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 偏离依法批准设计方案的绿地建设。城乡规划主管部门责令限期改正，办理规划核实合格证须以改正符合要求为前提 -/
def greenSpacePlanningResponse (followedApprovedPlan correctedToStandard : Bool) : Bool × Bool :=
  (!followedApprovedPlan, followedApprovedPlan || correctedToStandard)

theorem noncompliantGreenSpaceBlocksCertificate :
    greenSpacePlanningResponse false false = (true, false) := by decide

example : greenSpacePlanningResponse false true = (true, true) := by decide
example : greenSpacePlanningResponse true false = (false, true) := by decide
```

</details>

> 第六十七条　市、县（区）人民政府公安机关应当按照法定职责，及时制止查处以暴力、威胁或者其他方式阻碍城乡规划行政执法的违法行为。

[第 67 条 · 城乡规划行政执法受阻时的职责主体 · 查看 Lean 形式化](眉山市城乡规划条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划行政执法受阻时的职责主体。市、县（区）人民政府公安机关对违法阻碍城乡规划行政执法的行为，在法定职责范围内承担及时处置职责 -/
def planningObstructionPoliceDuty
    (withinStatutoryDuty unlawful obstructsPlanningEnforcement : Bool) : Bool :=
  withinStatutoryDuty && unlawful && obstructsPlanningEnforcement

theorem planningEnforcementObstructionRequiresStatutoryDuty
    (unlawful obstructsPlanningEnforcement : Bool) :
    planningObstructionPoliceDuty false unlawful obstructsPlanningEnforcement = false := by
  simp [planningObstructionPoliceDuty]

example : planningObstructionPoliceDuty true true true = true := by decide
example : planningObstructionPoliceDuty true false true = false := by decide
```

</details>

### [眉山市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十二条　经济和信息化、公安、规划和自然资源、生态环境、住房城乡建设、交通运输、水行政、城市管理等主管部门对各自职责范围内的扬尘污染防治实施监督管理，具体办法由市人民政府另行制定。

[第 12 条 · 扬尘监督管理 · 查看 Lean 形式化](眉山市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘监督管理。有关主管部门在各自职责范围内监督管理扬尘污染防治。 -/
def dustOversight (concernsDustControl withinMandate : Bool) : Bool :=
  concernsDustControl && withinMandate
theorem a12_dustWithinMandate : dustOversight true true = true := by decide
example : dustOversight true false = false := by decide
example : dustOversight false true = false := by decide
```

</details>

> 第十九条　在用机动车应当按照规定定期进行排放检验，排放检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。

[第 19 条 · 机动车检验标志 · 查看 Lean 形式化](眉山市大气污染防治条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车检验标志。在用机动车排放检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。 -/
def inspectionMarkBar (vehicleInUse failedEmissionsTest : Bool) : Bool :=
  vehicleInUse && failedEmissionsTest
theorem a19_failedEmissionTestBarsMark : inspectionMarkBar true true = true := by decide
example : inspectionMarkBar true false = false := by decide
example : inspectionMarkBar false true = false := by decide
```

</details>

> 第三十一条　本市建筑装饰装修、工业涂装行业推广使用符合环境标志产品技术要求的涂料及产品，减少挥发性有机物排放。
> 民用建筑的内墙、外墙涂料推广使用水性涂料，家庭装修倡导使用水性涂料。

[第 31 条 · 水性涂料推广 · 查看 Lean 形式化](眉山市大气污染防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水性涂料推广。民用建筑内墙、外墙涂料属于水性涂料推广范围。 -/
def waterBasedPaintPromotion (civilBuilding interiorWall exteriorWall : Bool) : Bool :=
  civilBuilding && (interiorWall || exteriorWall)
theorem a31_exteriorWallInPromotionScope : waterBasedPaintPromotion true false true = true := by decide
example : waterBasedPaintPromotion true true false = true := by decide
example : waterBasedPaintPromotion true false false = false := by decide
```

</details>

> 第四十条　推动建立成德眉资区域重大项目规划环评、区域空气质量监测、污染源监管、重污染天气预报预警、重（特）大污染事故应急处置以及大气污染防治经验做法等专项信息平台，推动区域内信息共享，持续改善成德眉资区域大气环境质量。

[第 40 条 · 区域信息共享 · 查看 Lean 形式化](眉山市大气污染防治条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域信息共享。成德眉资区域推动设立专项信息平台，包含空气质量监测、污染源监管等事项。 -/
inductive PlatformTopic where
  | planningAssessment | airMonitoring | pollutionSourceOversight | severeWeatherWarning
  | majorAccidentResponse | preventionPractices | unrelated
def listedPlatformTopic : PlatformTopic → Bool
  | .unrelated => false
  | _ => true
theorem a40_airMonitoringPlatformTopic : listedPlatformTopic .airMonitoring = true := by decide
example : listedPlatformTopic .pollutionSourceOversight = true := by decide
example : listedPlatformTopic .unrelated = false := by decide
```

</details>

### [眉山市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98)

索引公布日 2018-12-12，施行日 2019-01-01。

> 第三十八条　市、区县人民政府应当依法划定禁止露天烧烤食品的区域和时段并向社会公布。

[第 38 条 · 市、区县人民政府划定与公布职责 · 查看 Lean 形式化](眉山市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区县人民政府划定与公布职责。禁露天烧烤决定须依法划定区域和时段，并向社会公布 -/
def barbecueDesignationComplete (lawful areaSet hoursSet published : Bool) : Bool :=
  lawful && areaSet && hoursSet && published

theorem barbecueDesignationRequiresPublication (lawful areaSet hoursSet : Bool) :
    barbecueDesignationComplete lawful areaSet hoursSet false = false := by
  simp [barbecueDesignationComplete]

example : barbecueDesignationComplete true true true true = true := by decide
example : barbecueDesignationComplete true true false true = false := by decide
```

</details>

> 第六十六条　负有市容和环境卫生管理职责的部门及其工作人员在执行公务中有违法违纪行为的，由有权机关进行调查，对负有责任的主管人员和直接责任人依法给予处理，构成犯罪的依法追究刑事责任。

[第 66 条 · 履行市容环卫管理职责时的违法违纪处理 · 查看 Lean 形式化](眉山市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履行市容环卫管理职责时的违法违纪处理。由有权机关调查，依法处理负有责任的主管人员与直接责任人，构成犯罪时依法追究刑事责任 -/
def officialMisconductDuties
    (onOfficialDuty misconduct responsibleSupervisor directResponsibility crime : Bool) :
    Bool × Bool × Bool × Bool :=
  let applies := onOfficialDuty && misconduct
  (applies, applies && responsibleSupervisor, applies && directResponsibility, applies && crime)

theorem officialMisconductNoncriminalDuties
    (responsibleSupervisor directResponsibility : Bool) :
    officialMisconductDuties true true responsibleSupervisor directResponsibility false =
      (true, responsibleSupervisor, directResponsibility, false) := by
  simp [officialMisconductDuties]

example : officialMisconductDuties true true true true true = (true, true, true, true) := by decide
example : officialMisconductDuties false true true true true = (false, false, false, false) := by decide
```

</details>

### [眉山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea)

索引公布日 2020-08-07，施行日 2020-08-07。

> 第三条　文明行为促进工作坚持党委领导、政府负责、社会参与，法治与德治相结合，倡导与规范相结合，奖励与惩戒相结合的原则。

[第 3 条 · 文明行为促进原则 · 查看 Lean 形式化](眉山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进原则。以三方分工和三项结合共同检验原则要素 -/
def meetsCivicPrinciples (party government society lawAndEthics guidanceAndRules rewardsAndDiscipline : Bool) :
    Bool := party && government && society && lawAndEthics && guidanceAndRules && rewardsAndDiscipline

theorem publicParticipationRequired (p g l n r : Bool) :
    meetsCivicPrinciples p g false l n r = false := by cases p <;> cases g <;> rfl

example : meetsCivicPrinciples true true true true true true = true := by decide
example : meetsCivicPrinciples true true false true true true = false := by decide
```

</details>

> 第五条　市、区县精神文明建设工作机构具体负责本区域内文明行为促进工作的指导、协调、监督、评估等工作。

[第 5 条 · 精神文明建设工作机构职责 · 查看 Lean 形式化](眉山市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精神文明建设工作机构职责。按行政区域匹配市或区县精神文明建设工作机构的职责 -/
inductive CivicOffice where
  | city
  | district (districtId : Nat)

inductive CivicDuty where
  | guidance | coordination | supervision | evaluation

def civicDuties (office : CivicOffice) (districtId : Nat) : List CivicDuty :=
  let duties := [.guidance, .coordination, .supervision, .evaluation]
  match office with
  | .city => duties
  | .district id => if id = districtId then duties else []

theorem districtMandateStaysLocal (id target : Nat) (different : id ≠ target) :
    civicDuties (.district id) target = [] := by simp [civicDuties, different]

example : (civicDuties (.district 2) 2).length = 4 := by decide
example : (civicDuties (.district 2) 3).isEmpty = true := by decide
```

</details>

> 第九条　鼓励下列行为：
> （一）为东坡文化节等重大节庆活动以及本市承办的国际国内会议、赛事提供志愿服务，为开放发展的城市形象增光添彩。
> （二）参加文明创建、社区共治共享、环境保护、社会治理等各类志愿服务活动。
> （三）参加慈善捐赠、扶贫、助残、救孤、济困以及扶老、助学、助医等公益活动。
> （四）实施与自身能力相符的见义勇为行为。
> （五）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害。
> （六）参加无偿献血，依法捐献造血干细胞、人体器官（组织）、遗体等活动。

[第 9 条 · 节庆会议赛事和社区志愿服务 · 查看 Lean 形式化](眉山市文明行为促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节庆会议赛事和社区志愿服务。建模前两项的志愿服务鼓励规则 -/
inductive CivicVolunteerActivity where
  | majorFestival | meeting (cityHosted : Bool) | competition (cityHosted : Bool)
  | civicDevelopment | community | environment | socialGovernance

def listedVolunteeringEncouraged : CivicVolunteerActivity → Bool
  | .meeting cityHosted | .competition cityHosted => cityHosted
  | .majorFestival | .civicDevelopment | .community | .environment | .socialGovernance => true

theorem hostedMeetingVolunteeringEncouraged :
    listedVolunteeringEncouraged (.meeting true) = true := by decide

example : listedVolunteeringEncouraged .environment = true := by decide
example : listedVolunteeringEncouraged (.competition false) = false := by decide
```

</details>

> 第十一条　公民应当遵守下列行为规范：
> （一）在城市、集镇建成区开展广场舞、打陀螺等健身娱乐活动应当遵守相关管理规定，不得发出超出国家标准的噪声，不得影响正常公共秩序。
> （二）遵守学校、医院、图书馆等噪音敏感建筑物相关环境秩序规定，控制音量、保持安静。
> （三）商铺、摊贩等商业活动经营者应当遵守市容和环境卫生管理规定，保持经营场所、摊点卫生、整洁，不得使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客。
> （四）使用家用电器、乐器或者进行其他家庭室内娱乐活动时，应当控制音量或者采取其他有效措施，避免干扰周边居民正常生活。
> （五）遵守物业管理规定及业主大会的决定，规范车辆停放，不得在绿地、楼道、走廊等公共区域堆放物品。
> （六）遵守消防安全规定，在小区内使用电动车充电装置，应当配合物业服务企业做好安全防范，避免火灾事故。
> （七）保持房前屋后卫生、整洁，按照规定分类投放生活垃圾，及时消除苍蝇、蚊子、老鼠、蟑螂等病媒生物，防止传染病发生。
> （八）按照规定圈养家禽家畜，及时清理畜禽粪便并进行无害化处理。
> （九）遵守森林防火规定，积极参加植树造林活动，保护森林资源。
> （十）遵守禁止吸烟的规定。
> （十一）农村居民应当传承和发扬农村优秀传统文化，遵守村规民约，树立文明乡风，建设美丽宜居乡村。

[第 11 条 · 公共健身娱乐活动 · 查看 Lean 形式化](眉山市文明行为促进条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共健身娱乐活动。仅建模城市和集镇建成区健身娱乐活动的管理、噪声与公共秩序要求 -/
def publicFitnessComplies (builtUpArea followsManagement withinNoiseStandard orderUndisturbed : Bool) :
    Bool := !builtUpArea || (followsManagement && withinNoiseStandard && orderUndisturbed)

theorem excessNoiseFailsPublicFitnessRule (management order : Bool) :
    publicFitnessComplies true management false order = false := by cases management <;> rfl

example : publicFitnessComplies true true true true = true := by decide
example : publicFitnessComplies true true true false = false := by decide
```

</details>

### [眉山市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第六条　充分发挥中国共产党基层组织作用，建立由街道办事处（乡、镇人民政府）召集，政府相关职能部门、居民（村民）委员会、物业服务行业协会、业主委员会、业主、物业服务人、建设单位、专业经营单位等各方代表参与的物业管理工作联席会议制度，协调处理物业管理和社区管理之间的相关问题，化解物业服务矛盾纠纷，形成社区治理合力。

[第 6 条 · 物业管理工作联席会议 · 查看 Lean 形式化](眉山市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理工作联席会议。街道办事处或乡镇政府召集并有相关方面代表参与，会议协调物业与社区管理和化解纠纷 -/
inductive PropertyConvener where
  | subdistrict | township | other

def jointPropertyMeeting (convener : PropertyConvener) (representativesParticipate : Bool) : Bool :=
  match convener with
  | .subdistrict | .township => representativesParticipate
  | .other => false

theorem unauthorizedConvenerFails (participate : Bool) :
    jointPropertyMeeting .other participate = false := by rfl

example : jointPropertyMeeting .township true = true := by decide
example : jointPropertyMeeting .subdistrict false = false := by decide
```

</details>

> 第二十条　管理规约应当弘扬社会主义核心价值观，不得违反法律、法规或者损害社会公共利益，不得违背公序良俗。
> 管理规约应当对下列事项作出规定：
> （一）建筑物及其附属设施设备的使用、维护、管理；
> （二）共有部分及共用设施设备经营收益的使用、分配；
> （三）业主和物业使用人在植物种植、动物饲养等环境卫生、秩序维护、安全管理方面的权利与义务；
> （四）住宅专项维修资金应急使用的情形；
> （五）违反管理规约应当承担的责任。
> 经业主大会会议表决通过的管理规约对全体业主及物业使用人均具有法律约束力。

[第 20 条 · 管理规约内容及约束对象 · 查看 Lean 形式化](眉山市物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理规约内容及约束对象。建模五项必备内容和业主大会会议表决通过后的适用对象 -/
def covenantTopicsComplete (facilities commonRevenue rightsAndDuties emergencyFunds liability : Bool) :
    Bool := facilities && commonRevenue && rightsAndDuties && emergencyFunds && liability

def covenantBinds (adoptedByOwnersAssembly owner propertyUser : Bool) : Bool :=
  adoptedByOwnersAssembly && (owner || propertyUser)

theorem adoptedCovenantBindsUsers (owner : Bool) :
    covenantBinds true owner true = true := by cases owner <;> decide

example : covenantBinds true true false = true := by decide
example : covenantBinds false true true = false := by decide
example : covenantTopicsComplete true true true true true = true := by decide
example : covenantTopicsComplete true true true false true = false := by decide
```

</details>

> 第七十三条　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。

[第 73 条 · 行政处罚实施主体 · 查看 Lean 形式化](眉山市物业管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚实施主体。相对集中行政处罚权规则指定其他执法主体时依该规则执行 -/
def propertyEnforcer (ordinary : Nat) (concentrated : Option Nat) : Nat :=
  match concentrated with
  | some designated => designated
  | none => ordinary

theorem designatedPropertyEnforcerControls (ordinary designated : Nat) :
    propertyEnforcer ordinary (some designated) = designated := by rfl

example : propertyEnforcer 2 (some 4) = 4 := by decide
example : propertyEnforcer 2 none ≠ 4 := by decide
```

</details>

### [眉山市集中式饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十六条　市人民政府应当依法加强备用水源或者应急水源建设，有条件的地区可以开展区域联网供水。

[第 16 条 · 备用水源和联网供水 · 查看 Lean 形式化](眉山市集中式饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备用水源和联网供水。有条件地区可以开展区域联网供水。 -/
def regionalSupplyPermission (conditionsMet regionalNetworkSupply : Bool) : Bool :=
  conditionsMet && regionalNetworkSupply
theorem a16_eligibleRegionalSupply : regionalSupplyPermission true true = true := by decide
example : regionalSupplyPermission false true = false := by decide
example : regionalSupplyPermission true false = false := by decide
```

</details>

> 第二十六条　市、区县人民政府应当合理控制集中式饮用水水源保护区和准保护区内的种植规模，支持发展绿色生态农业，推广测土配方施肥和农作物病虫害综合防治技术。

[第 26 条 · 水源地种植规模 · 查看 Lean 形式化](眉山市集中式饮用水水源地保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源地种植规模。水源保护区和准保护区内的种植规模应当合理控制。 -/
def plantingScaleControl (planting protectionZone quasiProtectionZone : Bool) : Bool :=
  planting && (protectionZone || quasiProtectionZone)
theorem a26_quasiProtectionZoneCrops : plantingScaleControl true false true = true := by decide
example : plantingScaleControl true true false = true := by decide
example : plantingScaleControl true false false = false := by decide
```

</details>

> 第五十四条　本条例自2018年4月1日施行。

[第 54 条 · 何时开始施行 · 查看 Lean 形式化](眉山市集中式饮用水水源地保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文规定施行日期为2018年4月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (dateYYYYMMDD : Nat) : Bool := 20180401 ≤ dateYYYYMMDD
theorem a54_effectiveDateBoundary : onOrAfterCommencement 20180401 = true := by decide
example : onOrAfterCommencement 20180402 = true := by decide
example : onOrAfterCommencement 20180331 = false := by decide
```

</details>

### [眉山市黑龙滩水库保护条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd)

索引公布日 2023-05-29，施行日 2023-09-01。

> 第七条　黑龙滩水库实行河湖长制。市、县、乡三级河湖长协调推进黑龙滩水库水污染防治、水环境治理、水生态修复和相关保护管理等工作。

[第 7 条 · 河湖长制 · 查看 Lean 形式化](眉山市黑龙滩水库保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长制。市、县、乡三级河湖长协调推进保护管理工作。 -/
def reservoirCoordination (municipal county township : Bool) : Bool :=
  municipal && county && township

theorem a7_countyCoordinates (m c t : Bool) (h : reservoirCoordination m c t = true) :
    c = true := by
  cases m <;> cases c <;> cases t <;> revert h <;> decide

example : reservoirCoordination true true true = true := rfl
example : reservoirCoordination true false true = false := rfl
example : reservoirCoordination true true false = false := rfl
```

</details>

> 第二十一条　在黑龙滩水库内行驶的船舶应当使用清洁能源动力，但执行应急抢险救援任务的除外。未使用清洁能源动力的船舶应当进行清洁能源改造，不能实现改造的，市人民政府应当组织退出并给予补偿。

[第 21 条 · 水库船舶退出 · 查看 Lean 形式化](眉山市黑龙滩水库保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库船舶退出。在水库内行驶且未使用清洁能源的船舶不能改造时，由市政府组织退出并补偿。 -/
def boatExitAndCompensation (inReservoir cleanPower convertible : Bool) : Bool :=
  inReservoir && !cleanPower && !convertible
theorem a21_nonconvertibleBoat : boatExitAndCompensation true false false = true := by decide
example : boatExitAndCompensation true false true = false := by decide
example : boatExitAndCompensation true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [眉山市三苏遗址遗迹保护条例](原文/眉山市三苏遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 征求职责核对](条文补录2801.lean#L13) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [8](眉山市三苏遗址遗迹保护条例.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 登记备案要求](条文补录2401.lean#L11) · [第 13 条 · 并列义务](条文补录401.lean#L15) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [16](眉山市三苏遗址遗迹保护条例.lean#L22) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 20 条 · 分项义务](条文补录301.lean#L14) · [第 21 条 · 禁止行为](条文补录001.lean#L14) · [第 22 条 · 并列两项任务](条文补录1101.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L12) · [第 24 条 · 组织职责核对](条文补录2801.lean#L26) · [第 25 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 27 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 28 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 29 条 · 加强工作](条文补录1701.lean#L12) · [第 30 条 · 主体许可行为](条文补录901.lean#L12) · [第 31 条 · 工作日数余量](条文补录001.lean#L33) · [第 32 条 · 义务](行为规范001.lean#L16) · [第 33 条 · 并列两项任务](条文补录1101.lean#L39) · [第 34 条 · 鼓励事项](条文补录1501.lean#L26) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 罚款上限](条文补录101.lean#L13) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L47) |
| [眉山市优化营商环境条例](原文/眉山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 办理程度核对](条文补录2501.lean#L13) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 8 条 · 推动职责核对](条文补录2801.lean#L65) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 11 条 · 可选行为记录](条文补录9901.lean#L31) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 15 条 · 规定要求核对](条文补录1401.lean#L26) · [16](眉山市优化营商环境条例.lean#L12) · [第 17 条 · 并列五项任务](条文补录1101.lean#L52) · [第 18 条 · 及时办理](条文补录1201.lean#L13) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 20 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 加强工作](条文补录1701.lean#L38) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 26 条 · 并列两项任务](条文补录1101.lean#L78) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 28 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 29 条 · 并列义务](条文补录401.lean#L28) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 32 条 · 分句条件义务](条文补录601.lean#L14) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 34 条 · 并列义务](条文补录401.lean#L41) · [第 35 条 · 并列义务](条文补录401.lean#L54) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 37 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 38 条 · 层级履行核对](条文补录4701.lean#L28) · [第 39 条 · 义务](行为规范001.lean#L23) · [第 40 条 · 条件权利行使](条文补录901.lean#L25) · [第 41 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 43 条 · 条件禁止](条文补录401.lean#L67) · [第 44 条 · 组织实施主体](条文补录2201.lean#L12) · [第 45 条 · 义务](行为规范001.lean#L27) · [第 46 条 · 另有规定例外核对](条文补录8001.lean#L41) · [47](眉山市优化营商环境条例.lean#L40) · [第 48 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 50 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 54 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 55 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 56 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [58](施行日期.lean#L1) |
| [眉山市农村人居环境治理条例](原文/眉山市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [3](眉山市农村人居环境治理条例.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L34) · [第 11 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 12 条 · 会同办理](条文补录1201.lean#L26) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 并列义务](条文补录401.lean#L80) · [第 15 条 · 义务](行为规范001.lean#L38) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 17 条 · 清单许可适用](条文补录2001.lean#L13) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 21 条 · 主体许可行为](条文补录901.lean#L38) · [第 22 条 · 并列依据核对](条文补录2301.lean#L12) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L42) · [第 27 条 · 周期办理](条文补录1201.lean#L39) · [第 28 条 · 鼓励事项](条文补录1501.lean#L54) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 31 条 · 禁止行为](条文补录001.lean#L60) · [第 32 条 · 义务](行为规范001.lean#L46) · [第 33 条 · 鼓励事项](条文补录1501.lean#L68) · [34](眉山市农村人居环境治理条例.lean#L26) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [36](眉山市农村人居环境治理条例.lean#L50) · [第 37 条 · 责令改正主体](条文补录2201.lean#L25) · [第 38 条 · 并列义务](条文补录401.lean#L93) · [第 39 条 · 禁止行为](条文补录001.lean#L79) · [第 40 条 · 依规办理核对](条文补录3801.lean#L12) · [第 41 条 · 并列行为核对](条文补录2301.lean#L26) · [第 42 条 · 办理程度核对](条文补录2501.lean#L39) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 44 条 · 禁止行为](条文补录001.lean#L98) · [第 45 条 · 义务](行为规范001.lean#L50) · [第 46 条 · 义务](行为规范001.lean#L54) · [第 47 条 · 鼓励事项](条文补录1501.lean#L82) · [第 48 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 49 条 · 禁止行为](条文补录001.lean#L114) · [第 50 条 · 办理依据核对](条文补录3801.lean#L26) · [第 51 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 52 条 · 并列两项任务](条文补录1101.lean#L104) · [第 53 条 · 禁止行为](条文补录001.lean#L132) · [第 54 条 · 各级职责](条文补录701.lean#L92) · [第 55 条 · 鼓励事项](条文补录1501.lean#L96) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 57 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 59 条 · 推进职责核对](条文补录2801.lean#L91) · [第 60 条 · 引导职责核对](条文补录2801.lean#L104) · [第 61 条 · 鼓励职责核对](条文补录2801.lean#L117) · [第 62 条 · 禁止行为](条文补录001.lean#L150) · [第 63 条 · 法律法规转致](条文补录1001.lean#L39) · [64](眉山市农村人居环境治理条例.lean#L69) · [第 65 条 · 条件许可行为](条文补录901.lean#L51) · [第 66 条 · 罚款区间](条文补录001.lean#L169) · [第 67 条 · 罚款区间](数值规则.lean#L27) · [第 68 条 · 罚款区间](条文补录001.lean#L182) · [第 69 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 70 条 · 本法规术语与完整定义的双向比对](条文补录15003.lean#L12) · [第 71 条 · 何时开始施行](条文补录14201.lean#L14) |
| [眉山市地方立法条例](原文/眉山市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 6 条 · 义务](行为规范001.lean#L61) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 直接负责事项](条文补录801.lean#L26) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L130) · [第 13 条 · 公示公开要求](条文补录2401.lean#L24) · [第 14 条 · 完整前件与指定办理分支](条文补录15002.lean#L11) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 16 条 · 列举情形之一](条文补录301.lean#L35) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 适用语境与履行义务](条文补录15005.lean#L11) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 并列行为核对](条文补录2301.lean#L40) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 全体过半数核对](条文补录15004.lean#L12) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 报告报送要求](条文补录2401.lean#L37) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 37 条 · 派员职责核对](条文补录2801.lean#L143) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 条件义务](条文补录401.lean#L145) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 42 条 · 报告报送要求](条文补录2401.lean#L50) · [第 43 条 · 数量下限](条文补录101.lean#L24) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 46 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 47 条 · 过半数](条文补录101.lean#L35) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 49 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 50 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 51 条 · 日数余量](条文补录001.lean#L195) · [第 52 条 · 公告发布主体](条文补录2201.lean#L38) · [第 53 条 · 登记备案要求](条文补录2401.lean#L63) · [第 54 条 · 完整前件与应办分支](条文补录15002.lean#L28) · [第 55 条 · 期限余量](数值规则.lean#L40) · [第 56 条 · 明确事项核对](条文补录3001.lean#L12) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 58 条 · 主体许可行为](条文补录901.lean#L90) · [第 59 条 · 条件许可行为](条文补录901.lean#L103) · [60](眉山市地方立法条例.lean#L11) · [61](眉山市地方立法条例.lean#L25) · [62](眉山市地方立法条例.lean#L44) · [第 63 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 64 条 · 主体许可行为](条文补录901.lean#L116) · [65](眉山市地方立法条例.lean#L63) |
| [眉山市城乡规划条例](原文/眉山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 制定文件](条文补录1601.lean#L64) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 行使条件与依据](条文补录2101.lean#L38) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 清单义务适用](条文补录2001.lean#L27) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 19 条 · 会同办理](条文补录1201.lean#L52) · [第 20 条 · 数量下限](条文补录101.lean#L48) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 阶段义务](条文补录501.lean#L106) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 24 条 · 层级履行核对](条文补录4701.lean#L43) · [第 25 条 · 层级履行核对](条文补录4701.lean#L58) · [第 26 条 · 规划方案核对](条文补录1401.lean#L39) · [第 27 条 · 规划方案核对](条文补录1401.lean#L52) · [第 28 条 · 规划方案核对](条文补录1401.lean#L65) · [第 29 条 · 规划方案核对](条文补录1401.lean#L78) · [第 30 条 · 条件禁令分支核对](条文补录3701.lean#L68) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 符合要求核对](条文补录3801.lean#L54) · [第 34 条 · 阶段义务](条文补录501.lean#L119) · [第 35 条 · 期限余量](数值规则.lean#L53) · [第 36 条 · 并列行为核对](条文补录2301.lean#L54) · [第 37 条 · 分句条件义务](条文补录601.lean#L40) · [第 38 条 · 原则适用核对](条文补录3801.lean#L68) · [第 39 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 40 条 · 数量上限](条文补录101.lean#L60) · [第 41 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 42 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 43 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 44 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 46 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 47 条 · 分句条件义务](条文补录601.lean#L66) · [第 48 条 · 加强工作](条文补录1701.lean#L64) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 50 条 · 并列两项任务](条文补录1101.lean#L117) · [第 51 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 52 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L12) · [第 53 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 55 条 · 直接负责事项](条文补录801.lean#L71) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 59 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 60 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 61 条 · 及时办理](条文补录1201.lean#L65) · [第 62 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [63](眉山市城乡规划条例.lean#L11) · [第 64 条 · 条件许可行为](条文补录901.lean#L129) · [第 65 条 · 条件与规范方向核对](条文补录14802.lean#L11) · [第 66 条 · 及时办理](条文补录1201.lean#L78) · [67](眉山市城乡规划条例.lean#L25) · [第 68 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 69 条 · 何时开始施行](条文补录001.lean#L209) |
| [眉山市大气污染防治条例](原文/眉山市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 条件义务](条文补录401.lean#L158) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L68) · [第 7 条 · 制定编制主体](条文补录2201.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L72) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 10 条 · 办理程度核对](条文补录2501.lean#L78) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L12) · [12](眉山市大气污染防治条例.lean#L11) · [第 13 条 · 层级职责核对](条文补录4701.lean#L73) · [第 14 条 · 直接负责事项](条文补录801.lean#L86) · [第 15 条 · 登记备案要求](条文补录2401.lean#L76) · [第 16 条 · 加强工作](条文补录1701.lean#L77) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 条件义务](条文补录401.lean#L171) · [19](眉山市大气污染防治条例.lean#L22) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 层级权限核对](条文补录4701.lean#L88) · [第 23 条 · 义务](行为规范001.lean#L76) · [第 24 条 · 标准规范核对](条文补录1401.lean#L91) · [第 25 条 · 并列行为核对](条文补录2301.lean#L68) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 27 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 28 条 · 条件义务](条文补录401.lean#L197) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [31](眉山市大气污染防治条例.lean#L33) · [第 32 条 · 周期办理](条文补录1201.lean#L91) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 34 条 · 条件义务](条文补录401.lean#L210) · [第 35 条 · 层级履行核对](条文补录4701.lean#L103) · [第 36 条 · 及时办理](条文补录1201.lean#L104) · [第 37 条 · 清单许可适用](条文补录2001.lean#L41) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 39 条 · 活动期间的办理记录](条文补录14402.lean#L10) · [40](眉山市大气污染防治条例.lean#L45) · [第 41 条 · 责任转致核对](条文补录3301.lean#L26) · [第 42 条 · 罚款区间](数值规则.lean#L66) · [第 43 条 · 罚款区间](条文补录001.lean#L222) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 45 条 · 何时开始施行](条文补录14401.lean#L14) |
| [眉山市市容和环境卫生管理条例](原文/眉山市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L83) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 条件义务](条文补录401.lean#L223) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 依规办理核对](条文补录3801.lean#L82) · [第 11 条 · 办理管理主体](条文补录2201.lean#L64) · [第 12 条 · 分项义务](条文补录301.lean#L73) · [第 13 条 · 义务](行为规范001.lean#L87) · [第 14 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 15 条 · 周期办理](条文补录1201.lean#L117) · [第 16 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 18 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 并列行为核对](条文补录2301.lean#L82) · [第 22 条 · 并列行为核对](条文补录2301.lean#L96) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 25 条 · 制定编制主体](条文补录2201.lean#L77) · [第 26 条 · 任一情形](条文补录001.lean#L238) · [第 27 条 · 必经手续要求](条文补录3501.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L91) · [第 29 条 · 义务](行为规范001.lean#L95) · [第 30 条 · 规划方案核对](条文补录1401.lean#L104) · [第 31 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 33 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 34 条 · 制定编制主体](条文补录2201.lean#L90) · [第 35 条 · 规定要求核对](条文补录1401.lean#L117) · [第 36 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [38](眉山市市容和环境卫生管理条例.lean#L11) · [第 39 条 · 禁止行为](条文补录001.lean#L256) · [第 40 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 41 条 · 条件义务](条文补录401.lean#L236) · [第 42 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 43 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 44 条 · 普遍义务](条文补录701.lean#L131) · [第 45 条 · 正向行为及其限定核对](条文补录14804.lean#L12) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 47 条 · 加强工作](条文补录1701.lean#L103) · [第 48 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 51 条 · 标准规范核对](条文补录1401.lean#L130) · [第 52 条 · 主体许可行为](条文补录901.lean#L142) · [第 53 条 · 义务](行为规范001.lean#L99) · [第 54 条 · 首项明确行为的行使权利](条文补录18401.lean#L28) · [第 55 条 · 条件许可行为](条文补录901.lean#L155) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 57 条 · 法律法规转致](条文补录1001.lean#L65) · [第 58 条 · 罚款上限](条文补录101.lean#L74) · [第 59 条 · 罚款区间](条文补录001.lean#L274) · [第 60 条 · 罚款区间](条文补录001.lean#L287) · [第 61 条 · 罚款区间](数值规则.lean#L79) · [第 62 条 · 罚款区间](条文补录001.lean#L300) · [第 63 条 · 罚款区间](条文补录001.lean#L313) · [第 64 条 · 罚款区间](条文补录001.lean#L326) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L78) · [66](眉山市市容和环境卫生管理条例.lean#L26) · [第 67 条 · 何时开始施行](条文补录001.lean#L339) |
| [眉山市文明行为促进条例](原文/眉山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](眉山市文明行为促进条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [5](眉山市文明行为促进条例.lean#L25) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 7 条 · 办理程度核对](条文补录2501.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L106) · [9](眉山市文明行为促进条例.lean#L49) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [11](眉山市文明行为促进条例.lean#L74) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L110) · [第 14 条 · 明列依据与办理记录核对](条文补录15001.lean#L11) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 16 条 · 义务](行为规范001.lean#L114) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 并列义务](条文补录401.lean#L249) · [第 21 条 · 鼓励事项](条文补录1501.lean#L138) · [第 22 条 · 义务](行为规范001.lean#L118) · [第 23 条 · 组织开展活动](条文补录1701.lean#L129) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 25 条 · 义务](行为规范001.lean#L122) · [第 26 条 · 鼓励事项](条文补录1501.lean#L152) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 28 条 · 法律法规转致](条文补录1001.lean#L91) · [第 29 条 · 罚款区间](数值规则.lean#L92) · [第 30 条 · 罚款区间](条文补录001.lean#L352) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 33 条 · 何时开始施行](条文补录14201.lean#L28) |
| [眉山市物业管理条例](原文/眉山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [6](眉山市物业管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 清单权利适用](条文补录2001.lean#L69) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 12 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 并列行为核对](条文补录2301.lean#L110) · [第 16 条 · 日数余量](条文补录001.lean#L365) · [第 17 条 · 日数余量](条文补录001.lean#L380) · [第 18 条 · 如实提供](条文补录1201.lean#L130) · [第 19 条 · 分项义务](条文补录301.lean#L110) · [20](眉山市物业管理条例.lean#L30) · [第 21 条 · 数量下限](条文补录101.lean#L85) · [第 22 条 · 日数余量](条文补录001.lean#L396) · [第 23 条 · 数量下限](条文补录101.lean#L98) · [第 24 条 · 日数余量](条文补录001.lean#L411) · [第 25 条 · 分项义务](条文补录301.lean#L136) · [第 26 条 · 期限余量](数值规则.lean#L105) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 28 条 · 分项禁止](条文补录301.lean#L161) · [第 29 条 · 日数余量](条文补录001.lean#L426) · [第 30 条 · 日数余量](条文补录001.lean#L441) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 32 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 33 条 · 义务](行为规范001.lean#L133) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 35 条 · 并列义务](条文补录401.lean#L262) · [第 36 条 · 日数余量](条文补录001.lean#L455) · [第 37 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L76) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 39 条 · 分项义务](条文补录301.lean#L187) · [第 40 条 · 日数余量](条文补录001.lean#L470) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 42 条 · 提前量](条文补录101.lean#L113) · [第 43 条 · 条件禁止](条文补录401.lean#L275) · [第 44 条 · 会同办理](条文补录1201.lean#L143) · [第 45 条 · 及时办理](条文补录1201.lean#L156) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 47 条 · 条件许可行为](条文补录901.lean#L168) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 49 条 · 阶段义务](条文补录501.lean#L132) · [第 50 条 · 禁止行为](条文补录001.lean#L497) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 53 条 · 分项禁止](条文补录301.lean#L209) · [第 54 条 · 条件下的两项禁止](条文补录601.lean#L131) · [第 55 条 · 义务](行为规范001.lean#L137) · [第 56 条 · 并列义务](条文补录401.lean#L288) · [第 57 条 · 并列行为核对](条文补录2301.lean#L124) · [第 58 条 · 义务](行为规范001.lean#L141) · [第 59 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 60 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 61 条 · 条件义务](条文补录401.lean#L301) · [第 62 条 · 并列义务](条文补录401.lean#L314) · [第 63 条 · 工作日数余量](条文补录001.lean#L521) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 65 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 66 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 67 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 68 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 69 条 · 分项义务](条文补录301.lean#L240) · [第 70 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 71 条 · 分项义务](条文补录301.lean#L269) · [第 72 条 · 分项义务](条文补录301.lean#L294) · [73](眉山市物业管理条例.lean#L56) · [第 74 条 · 法律法规转致](条文补录1001.lean#L117) · [第 75 条 · 罚款区间](条文补录001.lean#L542) · [第 76 条 · 罚款区间](条文补录001.lean#L560) · [第 77 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 78 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 79 条 · 何时开始施行](条文补录14201.lean#L45) |
| [眉山市集中式饮用水水源地保护条例](原文/眉山市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 5 条 · 会同办理](条文补录1201.lean#L169) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 7 条 · 制定编制主体](条文补录2201.lean#L103) · [第 8 条 · 办理程度核对](条文补录2501.lean#L117) · [第 9 条 · 并列三项任务](条文补录1101.lean#L130) · [第 10 条 · 会同办理](条文补录1201.lean#L182) · [第 11 条 · 依规办理核对](条文补录3801.lean#L96) · [第 12 条 · 公示公开要求](条文补录2401.lean#L89) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 15 条 · 并列义务](条文补录401.lean#L327) · [16](眉山市集中式饮用水水源地保护条例.lean#L11) · [第 17 条 · 并列义务](条文补录401.lean#L340) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 20 条 · 分项义务](条文补录301.lean#L315) · [第 21 条 · 分项义务](条文补录301.lean#L337) · [第 22 条 · 分项义务](条文补录301.lean#L357) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 24 条 · 明示途径核对](条文补录2701.lean#L64) · [第 25 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [26](眉山市集中式饮用水水源地保护条例.lean#L22) · [第 27 条 · 条件义务](条文补录401.lean#L353) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 29 条 · 并列三项任务](条文补录1101.lean#L143) · [第 30 条 · 清单职责适用](条文补录2001.lean#L83) · [第 31 条 · 分项义务](条文补录301.lean#L374) · [第 32 条 · 分项义务](条文补录301.lean#L394) · [第 33 条 · 分项义务](条文补录301.lean#L413) · [第 34 条 · 分项义务](条文补录301.lean#L433) · [第 35 条 · 分项义务](条文补录301.lean#L451) · [第 36 条 · 分项义务](条文补录301.lean#L471) · [第 37 条 · 分项义务](条文补录301.lean#L491) · [第 38 条 · 职责分工事项](条文补录801.lean#L131) · [第 39 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 41 条 · 分项义务](条文补录301.lean#L511) · [第 42 条 · 立即办理](条文补录1201.lean#L195) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 44 条 · 可选行为及其限定核对](条文补录7601.lean#L108) · [第 45 条 · 法律法规转致](条文补录1001.lean#L130) · [第 46 条 · 罚款区间](条文补录001.lean#L580) · [第 47 条 · 罚款区间](条文补录001.lean#L593) · [第 48 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 49 条 · 罚款区间](数值规则.lean#L119) · [第 50 条 · 罚款区间](条文补录001.lean#L608) · [第 51 条 · 罚款区间](条文补录001.lean#L621) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 53 条 · 任一情形](条文补录001.lean#L634) · [54](眉山市集中式饮用水水源地保护条例.lean#L33) |
| [眉山市黑龙滩水库保护条例](原文/眉山市黑龙滩水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L148) · [7](眉山市黑龙滩水库保护条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L152) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 10 条 · 并列原则核对](条文补录1401.lean#L169) · [第 11 条 · 并列义务](条文补录401.lean#L366) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 13 条 · 并列行为核对](条文补录2301.lean#L138) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 15 条 · 并列义务](条文补录401.lean#L379) · [第 16 条 · 并列行为核对](条文补录2301.lean#L152) · [第 17 条 · 义务](行为规范001.lean#L156) · [第 18 条 · 并列行为核对](条文补录2301.lean#L166) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L160) · [21](眉山市黑龙滩水库保护条例.lean#L27) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 24 条 · 普遍禁止](条文补录701.lean#L170) · [第 25 条 · 职责分工事项](条文补录801.lean#L161) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 义务](行为规范001.lean#L164) · [第 28 条 · 义务](行为规范001.lean#L168) · [第 29 条 · 义务](行为规范001.lean#L172) · [第 30 条 · 鼓励事项](条文补录1501.lean#L166) · [第 31 条 · 法律法规转致](条文补录1001.lean#L143) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 何时开始施行](条文补录001.lean#L658) |
