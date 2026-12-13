# 九江市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 498 / 498 个可计条号，其中 485 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [九江市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3)

2019年5月28日通过，2019年7月26日江西省人大常委会批准，2019年8月15日公布。

> 第十三条  市、县（市）人民政府应当及时向社会公布历史建筑名录，并自公布之日起三十个工作日内，在历史建筑显著位置设置保护标志，建立档案。

[第 13 条 · 全文 · 查看 Lean 形式化](九江市历史建筑保护条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsPublicationAndProtectionRequirements (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) : Prop :=
  publishedPromptly = true ∧ markerVisible = true ∧ markerWorkdays ≤ 30 ∧ archiveWorkdays ≤ 30

theorem marker_after_thirty_workdays_precludes_compliance (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) (late : 30 < markerWorkdays) :
    ¬ meetsPublicationAndProtectionRequirements publishedPromptly markerVisible markerWorkdays
      archiveWorkdays := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2.1 late

example : meetsPublicationAndProtectionRequirements true true 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 31 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 30 31 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true false 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide
```

</details>

### [九江市固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309)

索引公布日 2025-12-10，施行日 2026-05-01。

> 第二条　本市行政区域内固体废物污染环境的防治，适用本条例。
> 本条例所称固体废物，包括工业固体废物、生活垃圾、建筑垃圾、农业固体废物、危险废物等固体废物。放射性固体废物污染环境的防治不适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](九江市固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内固体废物污染防治纳入，放射性固体废物污染防治除外。 -/
def solidWastePreventionApplies (inCity : Bool) (solidWaste : Bool) (radioactive : Bool) := inCity && solidWaste && !radioactive

theorem solidWastePreventionAppliesCondition (inCity : Bool) (solidWaste : Bool) (radioactive : Bool) (h₁ : inCity = true) (h₂ : solidWaste = true) (h₃ : radioactive = false) :
    solidWastePreventionApplies inCity solidWaste radioactive = true := by
  simp [solidWastePreventionApplies, *]

example : solidWastePreventionApplies true true false = true := by decide
example : solidWastePreventionApplies true true true = false := by decide
```

</details>

> 第二十五条　本条例自2026年5月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [九江市城区烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906)

索引公布日 2018-12-01，施行日 2018-12-01。

> 第一条　为了加强烟花爆竹燃放管理，保护城市环境，保障公共安全和公民人身、财产安全，维护社会秩序，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和其他有关法律、行政法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条文列明保护城市环境及维护社会秩序。 -/
def listsCivicPurposes (urbanEnvironment : Bool) (socialOrder : Bool) := urbanEnvironment && socialOrder

theorem listsCivicPurposesCondition (urbanEnvironment : Bool) (socialOrder : Bool) (h₁ : urbanEnvironment = true) (h₂ : socialOrder = true) :
    listsCivicPurposes urbanEnvironment socialOrder = true := by
  simp [listsCivicPurposes, *]

example : listsCivicPurposes true true = true := by decide
example : listsCivicPurposes true false = false := by decide
```

</details>

> 第二条　本市城区范围内烟花爆竹燃放管理适用本条例。
> 本条例所称城区是指市辖区、县（市）实行城市管理的区域。具体实施范围由市、县（市）人民政府决定并向社会公布。
> 市、县（市）人民政府可以根据本行政区域的实际情况，确定城区限制或者禁止燃放烟花爆竹的时间、范围和种类，向社会公布并报本级人民代表大会常务委员会备案。

[第 2 条 · 政府决定的公布备案 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府决定的公布备案。政府确定限制措施后应公布并报同级人大常委会备案。 -/
def restrictionPublicationFiled (published : Bool) (filedWithStandingCommittee : Bool) := published && filedWithStandingCommittee

theorem restrictionPublicationFiledCondition (published : Bool) (filedWithStandingCommittee : Bool) (h₁ : published = true) (h₂ : filedWithStandingCommittee = true) :
    restrictionPublicationFiled published filedWithStandingCommittee = true := by
  simp [restrictionPublicationFiled, *]

example : restrictionPublicationFiled true true = true := by decide
example : restrictionPublicationFiled true false = false := by decide
```

</details>

> 第三条　下列场所或者区域任何时段禁止燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头等交通枢纽，铁路线路安全保护区；
> （三）易燃、易爆危险物品的生产、经营、储存单位；
> （四）电气设施安全保护区；
> （五）国家机关办公区、医疗机构、幼儿园、大中专院校及中小学校教学区；
> （六）山林、绿地等重点防火区；
> （七）城市桥梁、地下空间；
> （八）公园、商场、集贸市场、公共娱乐场所等人员密集的场所；
> （九）市、县（市）人民政府划定并公布的其他场所、区域。
> 禁止燃放烟花爆竹的场所或者区域内，由市、县（市）人民政府统一设置明显的禁放警示标志，任何单位和个人不得擅自移动、损毁。

[第 3 条 · 警示标志管理 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标志管理。对已经设置的警示标志，禁止擅自移动或损毁。 -/
def unauthorizedSignInterference (authorized : Bool) (moved : Bool) (damaged : Bool) := !authorized && (moved || damaged)

theorem unauthorizedSignInterferenceCondition (authorized : Bool) (moved : Bool) (damaged : Bool) (h₁ : authorized = false) (h₂ : damaged = true) :
    unauthorizedSignInterference authorized moved damaged = true := by
  simp [unauthorizedSignInterference, *]

example : unauthorizedSignInterference false false true = true := by decide
example : unauthorizedSignInterference true true false = false := by decide
```

</details>

> 第四条　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当依法向公安机关提出申请，取得《焰火燃放许可证》，并由符合行业标准规定条件的燃放作业单位燃放。
> 公安机关应当严格审查焰火晚会或者其他大型焰火燃放活动燃放作业单位资质、作业人员资格，监督、检查、指导主办单位做好安全保卫、消防救援和警戒工作。

[第 4 条 · 申请主体 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请主体。大型活动的申请义务由主办单位承担。 -/
def organizerApplicationRequired (largeEvent : Bool) (organizer : Bool) := largeEvent && organizer

theorem organizerApplicationRequiredCondition (largeEvent : Bool) (organizer : Bool) (h₁ : largeEvent = true) (h₂ : organizer = true) :
    organizerApplicationRequired largeEvent organizer = true := by
  simp [organizerApplicationRequired, *]

example : organizerApplicationRequired true true = true := by decide
example : organizerApplicationRequired true false = false := by decide
```

</details>

> 第七条　机关、团体、企事业单位，应当在本单位开展禁止燃放烟花爆竹的宣传、教育活动。
> 广播、电视、报刊、互联网等媒体应当做好烟花爆竹燃放管理的宣传工作。
> 学校应当对学生进行依法、文明、安全燃放烟花爆竹的教育。
> 监护人对被监护人遵守本条例负有教育和管理的责任。

[第 7 条 · 监护责任 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护责任。监护人对被监护人承担教育与管理两项责任。 -/
def guardianshipDutiesMet (educated : Bool) (supervised : Bool) := educated && supervised

theorem guardianshipDutiesMetCondition (educated : Bool) (supervised : Bool) (h₁ : educated = true) (h₂ : supervised = true) :
    guardianshipDutiesMet educated supervised = true := by
  simp [guardianshipDutiesMet, *]

example : guardianshipDutiesMet true true = true := by decide
example : guardianshipDutiesMet false true = false := by decide
```

</details>

> 第八条　城区烟花爆竹零售网点，应当按照严格控制的原则合理布设，依法取得烟花爆竹经营许可证和营业执照，并以实名方式从合法设立的批发场所批发烟花爆竹。
> 公安机关、安全生产监督、工商行政管理、市场监督管理、质量技术监督等部门，应当建立联动执法机制，依法查处非法经营烟花爆竹的行为。

[第 8 条 · 零售证照 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售证照。城区零售网点须依法同时取得经营许可证与营业执照。 -/
def hasRetailDocuments (sectorPermit : Bool) (businessLicense : Bool) := sectorPermit && businessLicense

theorem hasRetailDocumentsCondition (sectorPermit : Bool) (businessLicense : Bool) (h₁ : sectorPermit = true) (h₂ : businessLicense = true) :
    hasRetailDocuments sectorPermit businessLicense = true := by
  simp [hasRetailDocuments, *]

example : hasRetailDocuments true true = true := by decide
example : hasRetailDocuments false true = false := by decide
```

</details>

> 第九条　提供婚庆、宴席、殡仪服务的经营者，应当履行管理区域内的消防安全责任，提前向举办方书面告知禁止燃放烟花爆竹的规定，不得为违法燃放烟花爆竹提供服务，并对违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安机关报告。

[第 9 条 · 服务经营者报告 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务经营者报告。经营者劝阻违法行为无效时触发及时报告义务。 -/
def serviceOperatorMustReport (violation : Bool) (dissuasionFailed : Bool) := violation && dissuasionFailed

theorem serviceOperatorMustReportCondition (violation : Bool) (dissuasionFailed : Bool) (h₁ : violation = true) (h₂ : dissuasionFailed = true) :
    serviceOperatorMustReport violation dissuasionFailed = true := by
  simp [serviceOperatorMustReport, *]

example : serviceOperatorMustReport true true = true := by decide
example : serviceOperatorMustReport true false = false := by decide
```

</details>

> 第十条　物业服务企业应当履行管理区域内的消防安全责任，提供消防安全防范服务，提前在业主入伙协议或者装修告知书中向业主书面告知禁止燃放烟花爆竹的规定，并对管理区域内违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安机关报告。

[第 10 条 · 物业书面告知 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业书面告知。物业可以在业主入伙协议或装修告知书中提前书面告知。 -/
def propertyNoticeDocumented (advanceWrittenNotice : Bool) (inMoveInAgreement : Bool) (inRenovationNotice : Bool) := advanceWrittenNotice && (inMoveInAgreement || inRenovationNotice)

theorem propertyNoticeDocumentedCondition (advanceWrittenNotice : Bool) (inMoveInAgreement : Bool) (inRenovationNotice : Bool) (h₁ : advanceWrittenNotice = true) (h₂ : inRenovationNotice = true) :
    propertyNoticeDocumented advanceWrittenNotice inMoveInAgreement inRenovationNotice = true := by
  simp [propertyNoticeDocumented, *]

example : propertyNoticeDocumented true false true = true := by decide
example : propertyNoticeDocumented false true true = false := by decide
```

</details>

> 第十三条　提供婚庆、宴席、殡仪服务的经营者以及物业服务企业违反本条例规定未履行消防安全责任的，依照《江西省消防条例》的有关规定给予处罚。

[第 13 条 · 责任转致 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任转致。指定经营者或物业服务企业未履行消防安全责任时适用省条例处罚规定。 -/
def provincialPenaltyReferenceApplies (coveredOperator : Bool) (fireDutyUnfulfilled : Bool) := coveredOperator && fireDutyUnfulfilled

theorem provincialPenaltyReferenceAppliesCondition (coveredOperator : Bool) (fireDutyUnfulfilled : Bool) (h₁ : coveredOperator = true) (h₂ : fireDutyUnfulfilled = true) :
    provincialPenaltyReferenceApplies coveredOperator fireDutyUnfulfilled = true := by
  simp [provincialPenaltyReferenceApplies, *]

example : provincialPenaltyReferenceApplies true true = true := by decide
example : provincialPenaltyReferenceApplies true false = false := by decide
```

</details>

> 第十六条　对违反本条例规定燃放烟花爆竹的，实施行政处罚的机关及其他相关部门应当依法公开行政处罚决定，及时向社会公示行政处罚的信息。

[第 16 条 · 处罚公开 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚公开。处罚决定依法公开且处罚信息及时向社会公示。 -/
def penaltyDisclosureComplete (decisionPublished : Bool) (informationPromptlyPublicized : Bool) := decisionPublished && informationPromptlyPublicized

theorem penaltyDisclosureCompleteCondition (decisionPublished : Bool) (informationPromptlyPublicized : Bool) (h₁ : decisionPublished = true) (h₂ : informationPromptlyPublicized = true) :
    penaltyDisclosureComplete decisionPublished informationPromptlyPublicized = true := by
  simp [penaltyDisclosureComplete, *]

example : penaltyDisclosureComplete true true = true := by decide
example : penaltyDisclosureComplete true false = false := by decide
```

</details>

> 第十七条　行政管理部门及其工作人员违反本条例规定，有下列情形之一的，由上级主管部门或者有关部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：
> （一）对非法经营和违法燃放烟花爆竹的行为不依法查处的;
> （二）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
> （三）对举报人的举报不受理、不及时调查处理的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 17 条 · 举报处理失职 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L168)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理失职。不受理举报或不及时调查处理任一情形触发责令改正。 -/
def complaintHandlingCorrection (accepted : Bool) (promptlyInvestigated : Bool) := !accepted || !promptlyInvestigated

theorem complaintHandlingCorrectionCondition (accepted : Bool) (promptlyInvestigated : Bool) (h : promptlyInvestigated = false) :
    complaintHandlingCorrection accepted promptlyInvestigated = true := by
  simp [complaintHandlingCorrection, *]

example : complaintHandlingCorrection true false = true := by decide
example : complaintHandlingCorrection true true = false := by decide
```

</details>

> 第十八条　本条例自2017年5月1日起施行。
> PAGE
> - 1 -

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](九江市城区烟花爆竹燃放管理条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以原文所列起点为准，整数日期以 YYYYMMDD 编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (date : Nat) : Bool := 20170501 ≤ date
theorem commencementBoundary : hasCommenced 20170501 = true ∧ hasCommenced 20170430 = false := by decide
example : hasCommenced 20170501 = true := by decide
example : hasCommenced 20170430 = false := by decide
```

</details>

### [九江市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae)

索引公布日 2024-12-12，施行日 2025-03-01。

> 第一条　为了加强城市养犬管理，规范城市养犬行为，提升城市文明程度，根据《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》《江西省动物防疫条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条文列明规范城市养犬行为并提升城市文明程度。 -/
def listsUrbanDogPurposes (regulatesKeeping : Bool) (improvesCivility : Bool) := regulatesKeeping && improvesCivility

theorem listsUrbanDogPurposesCondition (regulatesKeeping : Bool) (improvesCivility : Bool) (h₁ : regulatesKeeping = true) (h₂ : improvesCivility = true) :
    listsUrbanDogPurposes regulatesKeeping improvesCivility = true := by
  simp [listsUrbanDogPurposes, *]

example : listsUrbanDogPurposes true true = true := by decide
example : listsUrbanDogPurposes true false = false := by decide
```

</details>

> 第二条　本市城市管理区内的养犬行为及相关管理活动，适用本条例。
> 本条例所称城市管理区，包括市辖区、县（市）中心城区、实行城市化管理的乡（镇）等区域，具体范围由市、县（市）人民政府决定并向社会公布。
> 军用、警用、搜救等工作犬，导盲、扶助等服务犬，以及动物园、专业表演团体、教学科研机构等单位饲养的特定用途犬只的管理，不适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。城市管理区内的普通养犬适用条例，列明的特定用途犬只管理除外。 -/
def dogManagementApplies (inUrbanArea : Bool) (exemptDog : Bool) := inUrbanArea && !exemptDog

theorem dogManagementAppliesCondition (inUrbanArea : Bool) (exemptDog : Bool) (h₁ : inUrbanArea = true) (h₂ : exemptDog = false) :
    dogManagementApplies inUrbanArea exemptDog = true := by
  simp [dogManagementApplies, *]

example : dogManagementApplies true false = true := by decide
example : dogManagementApplies true true = false := by decide
```

</details>

> 第三条　市、县（市、区）人民政府应当建立养犬管理工作协调机制，保障养犬管理工作经费。
> 公安机关是城市养犬管理的主管部门，负责养犬登记管理以及流浪犬捕捉、犬只收容救助和依法查处相关违法养犬行为等工作。
> 农业农村主管部门负责犬只检疫和疫情监测，实施犬只防疫监督管理，指导犬只免疫、诊疗和病死犬只无害化处理等工作。
> 城市管理部门负责监督管理养犬影响城市环境卫生的行为。
> 卫生健康主管部门负责犬伤病人救治、人用狂犬病疫苗注射、人类狂犬病疫情监测及卫生宣传教育等工作。
> 市场监督管理、财政、住房和城乡建设、民政等部门按照各自职责做好养犬管理相关工作。
> 乡（镇）人民政府、街道办事处应当组织群众做好本辖区内的犬只疫病预防与控制工作。居（村）民委员会协助做好养犬管理相关工作。

[第 3 条 · 政府协调保障 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府协调保障。市和县级政府须建立协调机制并保障工作经费。 -/
def governmentSupportComplete (coordinationEstablished : Bool) (budgetSecured : Bool) := coordinationEstablished && budgetSecured

theorem governmentSupportCompleteCondition (coordinationEstablished : Bool) (budgetSecured : Bool) (h₁ : coordinationEstablished = true) (h₂ : budgetSecured = true) :
    governmentSupportComplete coordinationEstablished budgetSecured = true := by
  simp [governmentSupportComplete, *]

example : governmentSupportComplete true true = true := by decide
example : governmentSupportComplete true false = false := by decide
```

</details>

> 第六条　城市养犬实行限养管理。个人饲养犬只的，每户不得超过两只。
> 禁止饲养、携带危险犬只，法律、法规另有规定的除外。危险犬只标准、名录由市人民政府公安机关会同同级农业农村主管部门确定或者调整，并向社会公布。

[第 6 条 · 个人限养数量 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人限养数量。个人每户饲养不得超过两只。 -/
def householdWithinLimit (dogs : Nat) := decide (dogs ≤ 2)

theorem householdWithinLimitCondition (dogs : Nat) (h : dogs ≤ 2) :
    householdWithinLimit dogs = true := by
  simp [householdWithinLimit, *]

example : householdWithinLimit 2 = true := by decide
example : householdWithinLimit 3 = false := by decide
```

</details>

> 第十六条　违反本条例第六条第一款规定，个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，每超养一只处二千元罚款，并没收超过限养数量的犬只。
> 违反本条例第六条第二款规定，饲养危险犬只的，由公安机关责令改正；拒不改正的，没收犬只，并对单位处每只一万元罚款，对个人处每只五千元罚款。

[第 16 条 · 个人超养逾期罚款 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人超养逾期罚款。逾期不改正时，按超过两只的数量每只二千元计算罚款。 -/
def excessDogFine (dogs : Nat) (pastDeadlineUncorrected : Bool) := if pastDeadlineUncorrected then (dogs - 2) * 2000 else 0

theorem excessDogFineCondition (dogs : Nat) (pastDeadlineUncorrected : Bool) (h : pastDeadlineUncorrected = true) :
    excessDogFine dogs pastDeadlineUncorrected = (dogs - 2) * 2000 := by
  simp [excessDogFine, *]

example : excessDogFine 4 true = 4000 := by decide
example : excessDogFine 4 false = 0 := by decide
```

</details>

> 第十七条　违反本条例第十三条第二款规定，遗弃犬只的，由公安机关责令限期改正；逾期未改正的，处三千元罚款；情节严重的，处五千元罚款。

[第 17 条 · 遗弃罚款 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗弃罚款。逾期未改正的罚款通常为三千元，情节严重为五千元。 -/
def abandonmentFine (pastDeadlineUncorrected : Bool) (serious : Bool) := if pastDeadlineUncorrected then (if serious then 5000 else 3000) else 0

theorem abandonmentFineCondition (pastDeadlineUncorrected : Bool) (serious : Bool) (h₁ : pastDeadlineUncorrected = true) (h₂ : serious = true) :
    abandonmentFine pastDeadlineUncorrected serious = 5000 := by
  simp [abandonmentFine, *]

example : abandonmentFine true true = 5000 := by decide
example : abandonmentFine true false = 3000 := by decide
```

</details>

> 第十九条　违反本条例第十五条第一款规定，养犬人隐匿、转移肇事犬只的，由公安机关责令改正；拒不改正的，没收肇事犬只，吊销养犬登记。

[第 19 条 · 拒不改正后果 · 查看 Lean 形式化](九江市城市养犬管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后果。隐匿或转移肇事犬只且拒不改正的，触发吊销登记。 -/
def incidentDogRegistrationRevoked (concealed : Bool) (transferred : Bool) (refusesCorrection : Bool) := (concealed || transferred) && refusesCorrection

theorem incidentDogRegistrationRevokedCondition (concealed : Bool) (transferred : Bool) (refusesCorrection : Bool) (h₁ : transferred = true) (h₂ : refusesCorrection = true) :
    incidentDogRegistrationRevoked concealed transferred refusesCorrection = true := by
  simp [incidentDogRegistrationRevoked, *]

example : incidentDogRegistrationRevoked false true true = true := by decide
example : incidentDogRegistrationRevoked false true false = false := by decide
```

</details>

### [九江市城市市容管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5)

索引公布日 2017-12-07，施行日 2018-05-01。

> 第十九条　大型户外广告应当按批准的时间、地点、形式、规格设置，到期后设置人应当拆除。
> 大型户外广告设施逾期不发布内容的，由广告的经营者登设公益广告，登设公益广告的费用由经营者承担。

[第 19 条 · 大型户外广告设施逾期未发布内容 · 查看 Lean 形式化](九江市城市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型户外广告设施逾期未发布内容。逾期未发布内容时，广告经营者登设公益广告并承担费用。 -/
def publicAdRequired (overdue published : Bool) : Bool :=
  overdue && !published

theorem operatorPublishesAndFundsPublicAd (overdue published : Bool)
    (late : overdue = true) (empty : published = false) :
    publicAdRequired overdue published = true := by
  simp [publicAdRequired, late, empty]

example : publicAdRequired true false = true := by decide
example : publicAdRequired true true = false := by decide
```

</details>

> 第二十一条　生产、经营单位在其生产、经营场所或者建筑物法定控制范围内，设置与其注册登记名称相符的标牌、匾额、指示牌等招牌广告的，每个临街面只能设置一块。

[第 21 条 · 全条 · 查看 Lean 形式化](九江市城市市容管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。生产、经营单位在生产、经营场所或建筑物法定控制范围内设置与注册登记名称相符的招牌广告，按每个临街面最多一块判断。 -/
def signLimitBreached (producerOrOperator inPremisesOrControlArea matchesRegisteredName :
    Bool) (signsOnFrontage : Nat) : Bool :=
  producerOrOperator && inPremisesOrControlArea && matchesRegisteredName &&
    decide (signsOnFrontage > 1)

theorem twoSignsPassOnlyOnDifferentFrontages (sameFrontage : Bool) :
    signLimitBreached true true true (if sameFrontage then 2 else 1) =
      sameFrontage := by
  cases sameFrontage <;> decide

example : signLimitBreached true true true 2 = true := by decide
example : signLimitBreached true true true 1 = false := by decide
example : signLimitBreached true false true 2 = false := by decide
```

</details>

> 第二十七条　城市主次干道两侧建筑物前需要设置分界设施的，应当选用通透、美观的栅栏、绿篱、花坛、草坪等，出现损毁、污染的，应当及时修复、清理。闲置用地、预留地或者其他待建用地，其临街一侧应当设置临时围挡。
> 城市主次干道两侧已设的实体围墙应当予以改造，因安全、保密等特定需要的除外。

[第 27 条 · 城市主次干道两侧已设实体围墙改造 · 查看 Lean 形式化](九江市城市市容管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市主次干道两侧已设实体围墙改造。已设实体围墙应改造，因安全、保密等特定需要的除外。 -/
def wallAlterationRequired (arterialFront existingSolidWall specialNeed : Bool) : Bool :=
  arterialFront && existingSolidWall && !specialNeed

theorem existingWallWithoutExceptionNeedsAlteration
    (arterialFront existingSolidWall specialNeed : Bool)
    (front : arterialFront = true) (wall : existingSolidWall = true)
    (ordinary : specialNeed = false) :
    wallAlterationRequired arterialFront existingSolidWall specialNeed = true := by
  simp [wallAlterationRequired, front, wall, ordinary]

example : wallAlterationRequired true true false = true := by decide
example : wallAlterationRequired true true true = false := by decide
```

</details>

> 第四十四条　设置灯光照明应当符合防水、防火、防风、防漏电、防爆、节能等要求，保证设置牢固和使用安全，不得影响交通、公共安全，损坏建（构）筑物、文物、绿化、公共设施等。

[第 44 条 · 全条 · 查看 Lean 形式化](九江市城市市容管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。设置灯光照明须同时满足明示及其他适用技术要求、牢固和使用安全要求，并避免对交通、公共安全及条文列举的对象造成影响或损坏。 -/
structure LightingInstallation where
  waterResistant : Bool
  fireSafe : Bool
  windResistant : Bool
  protectedFromElectricalLeakage : Bool
  explosionSafe : Bool
  energyEfficient : Bool
  otherApplicableRequirementsMet : Bool
  securelyInstalled : Bool
  safeToUse : Bool
  affectsTraffic : Bool
  affectsPublicSafety : Bool
  damagesBuildingsOrStructures : Bool
  damagesCulturalRelics : Bool
  damagesGreenery : Bool
  damagesPublicFacilities : Bool
  damagesOtherCoveredProperty : Bool

def lightingComplies (site : LightingInstallation) : Bool :=
  site.waterResistant && site.fireSafe && site.windResistant &&
    site.protectedFromElectricalLeakage && site.explosionSafe && site.energyEfficient &&
    site.otherApplicableRequirementsMet && site.securelyInstalled && site.safeToUse &&
    !site.affectsTraffic && !site.affectsPublicSafety && !site.damagesBuildingsOrStructures &&
    !site.damagesCulturalRelics && !site.damagesGreenery &&
    !site.damagesPublicFacilities && !site.damagesOtherCoveredProperty

theorem heritageDamageFailsLightingStandard (site : LightingInstallation)
    (damage : site.damagesCulturalRelics = true) : lightingComplies site = false := by
  simp [lightingComplies, damage]

example : lightingComplies
    ⟨true, true, true, true, true, true, true, true, true,
      false, false, false, false, false, false, false⟩ = true := by decide
example : lightingComplies
    ⟨true, true, true, true, true, true, true, true, true,
      true, false, false, false, false, false, false⟩ = false := by decide
```

</details>

### [九江市城市湖泊保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4)

索引公布日 2018-12-01，施行日 2019-05-01。

> 第十七条　城市湖泊临湖建筑物、构筑物应当科学规划，布局、高度、密度、造型和色彩等应当与城市湖泊环境相协调，严格控制天际线，严格控制与环湖绿化范围的距离，预留出城市湖泊的公共进出通道和视线通廊。

[第 17 条 · 城市湖泊临湖建筑物及构筑物 · 查看 Lean 形式化](九江市城市湖泊保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市湖泊临湖建筑物及构筑物。科学规划并协调布局、高度、密度、造型、色彩，控制天际线和与环湖绿化范围的距离，预留公共进出通道和视线通廊。 -/
structure LakesidePlan where
  scientificallyPlanned : Bool
  layoutCompatible : Bool
  heightCompatible : Bool
  densityCompatible : Bool
  formCompatible : Bool
  colorCompatible : Bool
  skylineControlled : Bool
  greenbeltDistanceControlled : Bool
  publicAccessReserved : Bool
  viewCorridorReserved : Bool

def lakesidePlanComplies (p : LakesidePlan) : Bool :=
  p.scientificallyPlanned && p.layoutCompatible && p.heightCompatible &&
  p.densityCompatible && p.formCompatible && p.colorCompatible &&
  p.skylineControlled && p.greenbeltDistanceControlled &&
  p.publicAccessReserved && p.viewCorridorReserved

theorem missingViewCorridorFails (p : LakesidePlan) (h : p.viewCorridorReserved = false) :
    lakesidePlanComplies p = false := by simp [lakesidePlanComplies, h]

example : lakesidePlanComplies ⟨true, true, true, true, true, true, true, true, true, true⟩ = true := rfl
example : lakesidePlanComplies ⟨true, true, true, true, true, true, true, true, false, true⟩ = false := rfl
```

</details>

### [九江市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf)

索引公布日 2024-10-14，施行日 2025-01-01。

> 第二条　本市国土空间总体规划确定的市、县（市）中心城区城镇开发边界范围内的城市绿化适用本条例。
> 本条例所称城市绿化，是指在前款规定的区域内进行植树、种草、栽花、育苗及城市绿地的规划、建设、保护和管理等活动。
> 本条例所称城市绿地包括城市中的公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等。
> 法律、法规对自然保护区、风景名胜区、森林公园、水源保护区、湿地公园等绿化另有规定的，从其规定。
> 古树名木的保护和管理，依照有关法律、法规和国家、省有关规定执行。

[第 2 条 · 城镇开发边界内的城市绿化 · 查看 Lean 形式化](九江市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇开发边界内的城市绿化。依总体规划、活动性质、特别规定及古树名木属性识别普通城市绿化适用场景。 -/
def ordinaryUrbanGreening (inDevelopmentBoundary greeningActivity specialRule oldOrNotableTree : Bool) : Bool :=
  inDevelopmentBoundary && greeningActivity && !specialRule && !oldOrNotableTree

theorem specialRulesTakePrecedence (inBoundary activity oldTree : Bool) :
    ordinaryUrbanGreening inBoundary activity true oldTree = false := by
  cases inBoundary <;> cases activity <;> cases oldTree <;> rfl

example : ordinaryUrbanGreening true true false false = true := by decide
example : ordinaryUrbanGreening false true false false = false := by decide
```

</details>

> 第十五条　城市绿化工程竣工验收合格后，建设单位负责城市绿化工程保修养护期内的养护管理，在保修养护期满后一个月内，向养护管理责任人办理移交手续。

[第 15 条 · 已验收合格的城市绿化工程 · 查看 Lean 形式化](九江市城市绿化管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已验收合格的城市绿化工程。保修养护期内由建设单位养护。期满后一个月内由建设单位向养护管理责任人办理移交。 -/
inductive WarrantyStage where
  | ongoing | endedWithinOneMonth | endedLater

def constructionUnitDuty (accepted : Bool) (stage : WarrantyStage) : Option String :=
  match accepted, stage with
  | true, .ongoing => some "maintenance"
  | true, .endedWithinOneMonth => some "handover to maintenance custodian"
  | _, _ => none

theorem handoverDuringStatutoryWindow :
    constructionUnitDuty true .endedWithinOneMonth = some "handover to maintenance custodian" := rfl

example : constructionUnitDuty true .ongoing = some "maintenance" := rfl
example : constructionUnitDuty false .endedWithinOneMonth = none := rfl
```

</details>

### [九江市城市道路通行管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae)

索引公布日 2019-12-18，施行日 2020-05-01。

> 第八条　市、县（市、区）人民政府应当组织住房和城乡建设、自然资源、公安机关交通管理、应急管理等部门，对下列城市建设项目进行交通影响评价。对交通环境可能造成重大不利影响，且无法消除的，不得立项和批准建设。
> （一）实施旧城改造、新区建设；
> （二）新建、改建、扩建学校、医院和文化、体育场（馆）等大、中型公共建筑以及商业街区、居住区、旅游区；
> （三）可能影响交通环境的其他建设项目。

[第 8 条 · 应当进行交通影响评价的城市建设项目 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当进行交通影响评价的城市建设项目。交通环境可能遭受重大不利影响且无法消除时，不得立项和批准建设。 -/
def projectApprovalBarred (covered majorPossible removable : Bool) : Bool :=
  covered && majorPossible && !removable

theorem unavoidableMajorImpactBarsApproval (covered majorPossible removable : Bool)
    (scope : covered = true) (impact : majorPossible = true)
    (unavoidable : removable = false) :
    projectApprovalBarred covered majorPossible removable = true := by
  simp [projectApprovalBarred, scope, impact, unavoidable]

example : projectApprovalBarred true true false = true := by decide
example : projectApprovalBarred true true true = false := by decide
```

</details>

> 第十四条　交通信号灯、交通标志、交通标线、交通监控等交通安全设施建成后，由公安机关交通管理部门管理和维护。
> 城市道路两侧及隔离带上种植的植物，设置的广告牌、指示牌、管线等，遮挡交通信号灯、交通标志、交通监控设施，妨碍交通安全视距，或者影响道路通行的，由公安机关交通管理部门通知有关产权、养护单位限期修复、改正。

[第 14 条 · 全条 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。交通安全设施建成后由公安机关交通管理部门管理维护。道路两侧或隔离带上的所列物件造成遮挡、妨碍安全视距或影响通行时，该部门通知有关产权、养护单位限期修复、改正。 -/
inductive TrafficAuthority where
  | publicSecurityTrafficManagement
  deriving DecidableEq

def trafficFacilityManager (coveredFacility completed : Bool) : Option TrafficAuthority :=
  if coveredFacility && completed then some .publicSecurityTrafficManagement else none

inductive NoticeRecipient where
  | relevantOwnerOrMaintenanceUnit
  deriving DecidableEq

inductive NoticeDirection where
  | repairAndCorrectWithinTimeLimit
  deriving DecidableEq

def correctionNotice
    (onRoadsideOrMedian coveredObject blocksSignalsSignsOrMonitoring
      obstructsSafeSightDistance affectsPassage : Bool) :
    Option (TrafficAuthority × NoticeRecipient × NoticeDirection) :=
  if onRoadsideOrMedian && coveredObject &&
      (blocksSignalsSignsOrMonitoring || obstructsSafeSightDistance || affectsPassage)
  then some (.publicSecurityTrafficManagement, .relevantOwnerOrMaintenanceUnit,
    .repairAndCorrectWithinTimeLimit) else none

theorem anyRoadsideInterferenceTriggersNotice (blocked sight passage : Bool)
    (interference : (blocked || sight || passage) = true) :
    correctionNotice true true blocked sight passage =
      some (.publicSecurityTrafficManagement, .relevantOwnerOrMaintenanceUnit,
        .repairAndCorrectWithinTimeLimit) := by
  simp [correctionNotice, interference]

example : trafficFacilityManager true true = some .publicSecurityTrafficManagement := by decide
example : trafficFacilityManager true false = none := by decide
example : correctionNotice true true false true false =
    some (.publicSecurityTrafficManagement, .relevantOwnerOrMaintenanceUnit,
      .repairAndCorrectWithinTimeLimit) := by decide
example : correctionNotice false true true true true = none := by decide
```

</details>

> 第十五条　因工程建设需要挖掘城市道路的，应当持自然资源部门批准签发的文件和有关设计文件，到城市管理部门和公安机关交通管理部门办理审批手续，方可按照规定挖掘。
> 新建、改建、扩建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，应当经市、县（市、区）人民政府批准。

[第 15 条 · 城市道路工程挖掘的一般手续及保护期 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路工程挖掘的一般手续及保护期。挖掘须具备规定文件并经两部门审批。保护期内因特殊情况挖掘，还须经属地政府批准。 -/
def roadExcavationMeetsRequirements
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool) : Bool :=
  resourceDocument && designDocument && cityApproval && trafficApproval &&
    (!protectedPeriod || (specialNeed && governmentApproval))

theorem protectedRoadRequiresGovernmentApproval
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool)
    (inPeriod : protectedPeriod = true) (missing : governmentApproval = false) :
    roadExcavationMeetsRequirements resourceDocument designDocument cityApproval
      trafficApproval protectedPeriod specialNeed governmentApproval = false := by
  simp [roadExcavationMeetsRequirements, inPeriod, missing]

example : roadExcavationMeetsRequirements true true true true true true true = true := by decide
example : roadExcavationMeetsRequirements true true true true true true false = false := by decide
```

</details>

> 第三十七条　本市禁止生产和销售燃油助力车，燃油助力车不得上城市道路行驶。

[第 37 条 · 全条 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。本市禁止生产、销售燃油助力车，并禁止燃油助力车在城市道路行驶。 -/
inductive VehicleActivity where
  | production
  | sale
  | travel
  | other

def fuelAssistedVehicleBan (fuelAssisted inCity onUrbanRoad : Bool) :
    VehicleActivity → Bool
  | .production | .sale => fuelAssisted && inCity
  | .travel => fuelAssisted && onUrbanRoad
  | .other => false

theorem fuelAssistedVehicleBarredOnUrbanRoad (inCity : Bool) :
    fuelAssistedVehicleBan true inCity true .travel = true := by
  rfl

example : fuelAssistedVehicleBan true true false .sale = true := by decide
example : fuelAssistedVehicleBan true true false .travel = false := by decide
example : fuelAssistedVehicleBan false true true .production = false := by decide
```

</details>

> 第四十一条　公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为人，应当指出违法行为，给予口头警告后放行。

[第 41 条 · 轻微且未影响道路通行的道路交通安全违法 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微且未影响道路通行的道路交通安全违法。对该类违法应指出违法行为并给予口头警告后放行。 -/
def warningAndReleaseRequired (minor affectsTraffic : Bool) : Bool :=
  minor && !affectsTraffic

theorem minorViolationWithoutObstructionRequiresWarning (minor affectsTraffic : Bool)
    (slight : minor = true) (clear : affectsTraffic = false) :
    warningAndReleaseRequired minor affectsTraffic = true := by
  simp [warningAndReleaseRequired, slight, clear]

example : warningAndReleaseRequired true false = true := by decide
example : warningAndReleaseRequired true true = false := by decide
```

</details>

### [九江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694)

索引公布日 2020-08-06，施行日 2020-10-01。

> 第二十一条　城市管理区内饲养犬只的单位应当配备犬笼、犬舍、围墙等封闭安全防护设施，树立明显的养犬标志，安排专人饲养和管理犬只，并到所在县（市、区）公安机关指定地点办理养犬登记，同时提交下列材料：
> （一）养犬必要性用途说明；
> （二）养犬安全管理制度；
> （三）饲养犬只专门场所和设施的证明；
> （四）犬只狂犬病免疫证明。

[第 21 条 · 全条 · 查看 Lean 形式化](九江市文明行为促进条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。城市管理区内养犬单位须配备封闭安全防护设施、设置明显标志、安排专人管理和饲养，在属地县（市、区）公安机关指定地点登记，并提交条文所列四项材料。 -/
structure InstitutionalDogKeeping where
  enclosedProtection : Bool
  visibleDogKeepingSign : Bool
  assignedCaretaker : Bool
  registeredAtLocalDesignatedLocation : Bool
  necessityAndPurposeStatement : Bool
  safetyManagementRules : Bool
  dedicatedSiteAndFacilitiesProof : Bool
  rabiesImmunityCertificate : Bool

def institutionalDogKeepingBreach (inUrbanManagementArea keepsDogsAsUnit : Bool)
    (record : InstitutionalDogKeeping) : Bool :=
  inUrbanManagementArea && keepsDogsAsUnit &&
    !(record.enclosedProtection && record.visibleDogKeepingSign &&
      record.assignedCaretaker && record.registeredAtLocalDesignatedLocation &&
      record.necessityAndPurposeStatement && record.safetyManagementRules &&
      record.dedicatedSiteAndFacilitiesProof && record.rabiesImmunityCertificate)

theorem missingDedicatedSiteProofFailsRegistrationRequirements
    (record : InstitutionalDogKeeping) (missing : record.dedicatedSiteAndFacilitiesProof = false) :
    institutionalDogKeepingBreach true true record = true := by
  simp [institutionalDogKeepingBreach, missing]

example : institutionalDogKeepingBreach true true
    ⟨true, true, true, true, true, true, true, false⟩ = true := by decide
example : institutionalDogKeepingBreach true true
    ⟨true, true, true, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第二十八条　窗口服务行业、单位应当制定并公示行业规范和服务标准，发挥文明服务示范作用，提供便捷高效、文明礼貌的服务，树立窗口文明形象；设立优待、禁烟、噪音控制等文明宣传告示牌；保障军人等特殊人群依法享有公共服务优先权。

[第 28 条 · 窗口服务行业及单位的规范、标准制定与公示 · 查看 Lean 形式化](九江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 窗口服务行业及单位的规范、标准制定与公示。窗口服务行业、单位应制定并公示行业规范和服务标准。 -/
def windowPublicationDutiesMet
    (rulesMade rulesPublic standardsMade standardsPublic : Bool) : Bool :=
  rulesMade && rulesPublic && standardsMade && standardsPublic

theorem unpublishedRulesLeaveWindowDutiesUnmet
    (rulesMade rulesPublic standardsMade standardsPublic : Bool)
    (missing : rulesPublic = false) :
    windowPublicationDutiesMet rulesMade rulesPublic standardsMade standardsPublic = false := by
  simp [windowPublicationDutiesMet, missing]

example : windowPublicationDutiesMet true true true true = true := by decide
example : windowPublicationDutiesMet true false true true = false := by decide
```

</details>

> 第三十六条　违反本条例第十八条第三项规定，在有火灾、爆炸危险的场所吸烟的，依照《中华人民共和国消防法》的相关规定予以处罚。

[第 36 条 · 全条 · 查看 Lean 形式化](九江市文明行为促进条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。在有火灾、爆炸危险的场所吸烟并违反本条例第十八条第三项的，依照消防法相关规定处罚。 -/
def referredToFireProtectionLaw (violatesArticle18Item3 smoking
    fireRisk explosionRisk : Bool) : Bool :=
  violatesArticle18Item3 && smoking && (fireRisk || explosionRisk)

theorem smokingWithExplosionRiskRefersToFireLaw (fireRisk : Bool) :
    referredToFireProtectionLaw true true fireRisk true = true := by
  simp [referredToFireProtectionLaw]

example : referredToFireProtectionLaw true true true false = true := by decide
example : referredToFireProtectionLaw true false true true = false := by decide
example : referredToFireProtectionLaw false true true false = false := by decide
```

</details>

> 第三十九条　违反本条例第十八条第六项规定，从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害的，公安等机关应当依法及时调查，查清责任人，由侵权人依法承担侵权责任；经调查难以确定具体侵权人的，除能够证明自己不是侵权人的外，由可能加害的建筑物使用人给予补偿。可能加害的建筑物使用人补偿后，有权向侵权人追偿。

[第 39 条 · 建筑物抛掷物或坠落物致损后的补偿 · 查看 Lean 形式化](九江市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑物抛掷物或坠落物致损后的补偿。经调查难以确定侵权人时，由可能加害的建筑物使用人补偿，但证明自己不是侵权人的除外。 -/
def buildingUserCompensationRequired
    (damageFromObject unknownAfterInvestigation possibleUser provesNonInvolvement : Bool) : Bool :=
  damageFromObject && unknownAfterInvestigation && possibleUser && !provesNonInvolvement

theorem proofOfNonInvolvementExcludesCompensation
    (damageFromObject unknownAfterInvestigation possibleUser provesNonInvolvement : Bool)
    (proof : provesNonInvolvement = true) :
    buildingUserCompensationRequired damageFromObject unknownAfterInvestigation possibleUser
      provesNonInvolvement = false := by
  simp [buildingUserCompensationRequired, proof]

example : buildingUserCompensationRequired true true true false = true := by decide
example : buildingUserCompensationRequired true true true true = false := by decide
```

</details>

### [九江市水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3)

索引公布日 2021-08-17，施行日 2022-01-01。

> 第二十三条　在水利工程管理范围内，禁止任何单位和个人从事下列活动：
> （一）在行洪、排涝的河道和渠道内设置影响行洪和输水的障碍物或者种植林木和高秆作物；
> （二）损毁、破坏水利工程设施；
> （三）在水库内筑坝拦汊或者填占水库；
> （四）倾倒、堆放建筑垃圾、渣土等影响水利工程安全或者正常运行的废弃物；
> （五）开渠、挖塘、打井、爆破、葬坟、采石、取土、开采地下资源；
> （六）擅自移动、破坏水利工程标志；
> （七）其他影响水利工程安全或者正常运行的行为。
> 在水利工程保护范围内，任何单位和个人不得从事影响水利工程运行和危害水利工程安全的爆破、打井、采石、取土等活动。

[第 23 条 · 水利工程管理范围和保护范围内的非敏感行为 · 查看 Lean 形式化](九江市水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程管理范围和保护范围内的非敏感行为。区分管理范围列举禁令与保护范围内作业的运行及安全条件。 -/
inductive WaterworksArea where
  | management | protection | elsewhere

inductive WaterworksActivity where
  | riverObstruction | riverTreeOrTallCropPlanting | facilityDamage
  | reservoirEmbankment | reservoirFilling | wasteDumping | canalOrPondDigging
  | wellDrilling | burial | quarrying | soilRemoval | undergroundExtraction
  | unauthorizedMarkerRelocation | markerDamage | other

def waterworksProhibited (area : WaterworksArea) (activity : WaterworksActivity)
    (floodOrDrainageChannel impedesFloodOrConveyance affectsOperation endangersWorks : Bool) : Bool :=
  match area with
  | .management =>
    match activity with
    | .riverObstruction => floodOrDrainageChannel && impedesFloodOrConveyance
    | .riverTreeOrTallCropPlanting => floodOrDrainageChannel
    | .wasteDumping | .other => affectsOperation || endangersWorks
    | _ => true
  | .protection =>
    match activity with
    | .wellDrilling | .quarrying | .soilRemoval | .other => affectsOperation && endangersWorks
    | _ => false
  | .elsewhere => false

theorem reservoirFillingProhibited (channel impedes operation danger : Bool) :
    waterworksProhibited .management .reservoirFilling channel impedes operation danger = true := rfl

example : waterworksProhibited .protection .wellDrilling false false true true = true := rfl
example : waterworksProhibited .management .wasteDumping false false false false = false := rfl
```

</details>

### [九江市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94)

索引公布日 2026-04-03，施行日 2026-04-03。

> 第二十六条　物业服务人应当依照有关法律、法规和物业服务合同约定提供下列基本服务项目：
> （一）公共场所的清洁卫生、垃圾清运以及其他保洁服务，公共排水管网的清淤疏通；
> （二）公共区域的安全防范；
> （三）公共绿地的日常养护；
> （四）物业共用部位和共用设施设备的日常维修养护。

[第 26 条 · 物业服务人的保洁、排水清疏、绿地养护与共用部位设施维修养护 · 查看 Lean 形式化](九江市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人的保洁、排水清疏、绿地养护与共用部位设施维修养护。物业服务人依有关法律、法规和合同约定提供这些基本服务。 -/
structure PropertyServices where
  publicCleaning : Bool
  wasteCollection : Bool
  otherCleaning : Bool
  publicDrainageClearing : Bool
  publicGreenspaceMaintenance : Bool
  sharedAreasMaintenance : Bool
  sharedEquipmentMaintenance : Bool

def propertyServicesCovered (s : PropertyServices) : Bool :=
  s.publicCleaning && s.wasteCollection && s.otherCleaning &&
  s.publicDrainageClearing && s.publicGreenspaceMaintenance &&
  s.sharedAreasMaintenance && s.sharedEquipmentMaintenance

theorem missingDrainageServiceFails (s : PropertyServices) (h : s.publicDrainageClearing = false) :
    propertyServicesCovered s = false := by simp [propertyServicesCovered, h]

example : propertyServicesCovered ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : propertyServicesCovered ⟨true, true, true, false, true, true, true⟩ = false := rfl
```

</details>

### [九江市立法条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc)

索引公布日 2018-04-13，施行日 2018-04-13。

> 第一条　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治九江，根据《中华人民共和国[立法法](javascript:SLC(245693,0))》《[江西省立法条例](javascript:SLC(16798488,0))》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](九江市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条文列明规范立法活动与提高立法质量。 -/
def listsLegislativePurposes (regulatesLawmaking : Bool) (improvesQuality : Bool) := regulatesLawmaking && improvesQuality

theorem listsLegislativePurposesCondition (regulatesLawmaking : Bool) (improvesQuality : Bool) (h₁ : regulatesLawmaking = true) (h₂ : improvesQuality = true) :
    listsLegislativePurposes regulatesLawmaking improvesQuality = true := by
  simp [listsLegislativePurposes, *]

example : listsLegislativePurposes true true = true := by decide
example : listsLegislativePurposes true false = false := by decide
```

</details>

> 第十四条　市人民政府向市人民代表大会或者其常务委员会提出的地方性法规案，应当经市人民政府全体会议或者常务会议讨论通过，并由市长签署。

[第 14 条 · 政府提案签署 · 查看 Lean 形式化](九江市立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府提案签署。市政府全体会议或常务会议通过，并经市长签署。 -/
def governmentBillReady (plenaryApproved : Bool) (executiveApproved : Bool) (mayorSigned : Bool) := (plenaryApproved || executiveApproved) && mayorSigned

theorem governmentBillReadyCondition (plenaryApproved : Bool) (executiveApproved : Bool) (mayorSigned : Bool) (h₁ : executiveApproved = true) (h₂ : mayorSigned = true) :
    governmentBillReady plenaryApproved executiveApproved mayorSigned = true := by
  simp [governmentBillReady, *]

example : governmentBillReady false true true = true := by decide
example : governmentBillReady true false false = false := by decide
```

</details>

> 第二十条　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。\

[第 20 条 · 专门委员会审议 · 查看 Lean 形式化](九江市立法条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会审议。列入议程的法规案由专门委员会审议，向主席团提出意见并印发会议。 -/
def committeeReviewComplete (reviewed : Bool) (submittedToPresidium : Bool) (circulated : Bool) := reviewed && submittedToPresidium && circulated

theorem committeeReviewCompleteCondition (reviewed : Bool) (submittedToPresidium : Bool) (circulated : Bool) (h₁ : reviewed = true) (h₂ : submittedToPresidium = true) (h₃ : circulated = true) :
    committeeReviewComplete reviewed submittedToPresidium circulated = true := by
  simp [committeeReviewComplete, *]

example : committeeReviewComplete true true true = true := by decide
example : committeeReviewComplete true true false = false := by decide
```

</details>

> 第五十二条　地方性法规一般称为条例、规定、办法、实施办法、规则。

[第 52 条 · 通常名称 · 查看 Lean 形式化](九江市立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常名称。判断是否为列举的五种常用法规名称。 -/
def usualInstrumentTitle (title : String) := title == "条例" || title == "规定" || title == "办法" || title == "实施办法" || title == "规则"

theorem usualInstrumentTitleCondition (title : String) (h : title = "规则") :
    usualInstrumentTitle title = true := by
  simp [usualInstrumentTitle, *]

example : usualInstrumentTitle "实施办法" = true := by decide
example : usualInstrumentTitle "通知" = false := by decide
```

</details>

> 第五十三条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案或者未获得省人民代表大会常务委员会批准的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。

[第 53 条 · 重新提出 · 查看 Lean 形式化](九江市立法条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新提出。全体会议未通过或省人大常委会未批准的法规案，提案人认为确须制定且遵循法定程序时可以再提。 -/
def mayResubmitBill (localRejection : Bool) (provincialNonapproval : Bool) (proposerDeemsNecessary : Bool) (followsProcedure : Bool) := (localRejection || provincialNonapproval) && proposerDeemsNecessary && followsProcedure

theorem mayResubmitBillCondition (localRejection : Bool) (provincialNonapproval : Bool) (proposerDeemsNecessary : Bool) (followsProcedure : Bool) (h₁ : provincialNonapproval = true) (h₂ : proposerDeemsNecessary = true) (h₃ : followsProcedure = true) :
    mayResubmitBill localRejection provincialNonapproval proposerDeemsNecessary followsProcedure = true := by
  simp [mayResubmitBill, *]

example : mayResubmitBill false true true true = true := by decide
example : mayResubmitBill true false false true = false := by decide
```

</details>

> 第五十九条　本条例自公布之日起施行。

[第 59 条 · 何时开始施行 · 查看 Lean 形式化](九江市立法条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以公布当日为起点，公布日作为参数。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveOn (publicationDay day : Int) : Bool := decide (publicationDay ≤ day)
theorem publicationDayBoundary (publicationDay : Int) :
    effectiveOn publicationDay publicationDay = true ∧
    effectiveOn publicationDay (publicationDay - 1) = false := by
  simp only [effectiveOn, Int.le_refl, decide_true, true_and, decide_eq_false_iff_not]
  omega
example : effectiveOn 10 10 = true := by decide
example : effectiveOn 10 9 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [九江市历史建筑保护条例](原文/九江市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L12) · [13](九江市历史建筑保护条例.lean#L16) · [第 14 条 · 并列义务](条文补录401.lean#L15) · [第 15 条 · 符合要求核对](条文补录3801.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 及时办理](条文补录1201.lean#L13) · [第 18 条 · 数量上限](条文补录101.lean#L13) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 及时办理](条文补录1201.lean#L26) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 禁止行为](条文补录001.lean#L14) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 27 条 · 罚款区间](条文补录001.lean#L33) · [第 28 条 · 罚款区间](条文补录001.lean#L46) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 30 条 · 何时开始施行](条文补录14202.lean#L14) |
| [九江市固体废物污染环境防治条例](原文/九江市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](九江市固体废物污染环境防治条例.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 5 条 · 分句条件义务](条文补录601.lean#L27) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 20 条 · 及时办理](条文补录1201.lean#L78) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L11) · [25](施行日期.lean#L1) |
| [九江市城区烟花爆竹燃放管理条例](原文/九江市城区烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906) | 18 | [1](九江市城区烟花爆竹燃放管理条例.lean#L11) · [2](九江市城区烟花爆竹燃放管理条例.lean#L25) · [3](九江市城区烟花爆竹燃放管理条例.lean#L41) · [4](九江市城区烟花爆竹燃放管理条例.lean#L65) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [7](九江市城区烟花爆竹燃放管理条例.lean#L80) · [8](九江市城区烟花爆竹燃放管理条例.lean#L97) · [9](九江市城区烟花爆竹燃放管理条例.lean#L112) · [10](九江市城区烟花爆竹燃放管理条例.lean#L126) · [第 11 条 · 主体权利行使](条文补录901.lean#L12) · [第 12 条 · 罚款区间](条文补录001.lean#L61) · [13](九江市城区烟花爆竹燃放管理条例.lean#L140) · [第 14 条 · 罚款区间](数值规则.lean#L11) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L13) · [16](九江市城区烟花爆竹燃放管理条例.lean#L154) · [17](九江市城区烟花爆竹燃放管理条例.lean#L168) · [18](九江市城区烟花爆竹燃放管理条例.lean#L186) |
| [九江市城市养犬管理条例](原文/九江市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae) | 21 | [1](九江市城市养犬管理条例.lean#L11) · [2](九江市城市养犬管理条例.lean#L25) · [3](九江市城市养犬管理条例.lean#L41) · [第 4 条 · 主体许可行为](条文补录901.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L27) · [6](九江市城市养犬管理条例.lean#L61) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 日数余量](条文补录001.lean#L74) · [第 9 条 · 任一情形](条文补录001.lean#L106) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 14 条 · 分项义务](条文补录301.lean#L51) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [16](九江市城市养犬管理条例.lean#L76) · [17](九江市城市养犬管理条例.lean#L91) · [第 18 条 · 罚款区间](条文补录001.lean#L122) · [19](九江市城市养犬管理条例.lean#L105) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 21 条 · 何时开始施行](条文补录001.lean#L135) |
| [九江市城市市容管理条例](原文/九江市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5) | 66 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 标准规范核对](条文补录1401.lean#L52) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 协调关系核对](条文补录2701.lean#L51) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L49) · [19](九江市城市市容管理条例.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [21](九江市城市市容管理条例.lean#L57) · [第 22 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 26 条 · 会同办理](条文补录1201.lean#L91) · [27](九江市城市市容管理条例.lean#L28) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 禁止行为](条文补录001.lean#L187) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 31 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 34 条 · 禁止行为](条文补录001.lean#L207) · [第 35 条 · 数量下限](条文补录101.lean#L25) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 37 条 · 并列行为核对](条文补录2301.lean#L54) · [第 38 条 · 及时办理](条文补录1201.lean#L117) · [第 39 条 · 协调关系核对](条文补录2701.lean#L64) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 42 条 · 禁止行为](条文补录001.lean#L224) · [第 43 条 · 普遍禁止](条文补录701.lean#L53) · [44](九江市城市市容管理条例.lean#L76) · [第 45 条 · 条件许可行为](条文补录901.lean#L51) · [第 46 条 · 罚款区间](条文补录001.lean#L243) · [第 47 条 · 限期指令核对](条文补录2601.lean#L12) · [第 48 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 49 条 · 罚款区间](数值规则.lean#L50) · [第 50 条 · 罚款区间](条文补录001.lean#L257) · [第 51 条 · 责令事项核对](条文补录2601.lean#L26) · [第 52 条 · 罚款区间](条文补录001.lean#L272) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 54 条 · 罚款区间](条文补录001.lean#L285) · [第 55 条 · 罚款区间](条文补录001.lean#L298) · [第 56 条 · 罚款区间](条文补录001.lean#L311) · [第 57 条 · 罚款区间](条文补录001.lean#L326) · [第 58 条 · 罚款区间](条文补录001.lean#L344) · [第 59 条 · 罚款区间](条文补录001.lean#L358) · [第 60 条 · 罚款区间](条文补录001.lean#L372) · [第 61 条 · 罚款区间](条文补录001.lean#L387) · [第 62 条 · 罚款区间](条文补录001.lean#L400) · [第 63 条 · 罚款区间](条文补录001.lean#L414) · [第 64 条 · 罚款区间](条文补录001.lean#L429) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 66 条 · 何时开始施行](条文补录001.lean#L446) |
| [九江市城市湖泊保护条例](原文/九江市城市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 制定编制主体](条文补录2201.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 11 条 · 直接禁止行为](条文补录14805.lean#L13) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 13 条 · 规划方案核对](条文补录1401.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 及时办理](条文补录1201.lean#L130) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [17](九江市城市湖泊保护条例.lean#L11) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 正向行为及其限定核对](条文补录14804.lean#L12) · [第 25 条 · 罚款上限](条文补录101.lean#L37) · [第 26 条 · 罚款区间](条文补录001.lean#L459) · [第 27 条 · 罚款区间](数值规则.lean#L63) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 处理依据转引核对](条文补录14802.lean#L11) · [第 31 条 · 何时开始施行](条文补录14401.lean#L14) |
| [九江市城市绿化管理条例](原文/九江市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](九江市城市绿化管理条例.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L63) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 义务](行为规范001.lean#L71) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 分句条件义务](条文补录601.lean#L79) · [第 12 条 · 义务](行为规范001.lean#L75) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [15](九江市城市绿化管理条例.lean#L30) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 禁止](行为规范001.lean#L79) · [第 19 条 · 禁止](行为规范001.lean#L83) · [第 20 条 · 办理管理主体](条文补录2201.lean#L25) · [第 21 条 · 会同办理](条文补录1201.lean#L169) · [第 22 条 · 禁止行为](条文补录001.lean#L474) · [第 23 条 · 罚款区间](条文补录001.lean#L491) · [第 24 条 · 罚款区间](条文补录001.lean#L504) · [第 25 条 · 罚款区间](条文补录001.lean#L517) · [第 26 条 · 罚款区间](数值规则.lean#L76) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 28 条 · 何时开始施行](条文补录001.lean#L530) |
| [九江市城市道路通行管理条例](原文/九江市城市道路通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 及时办理](条文补录1201.lean#L182) · [第 6 条 · 单项政策用词核对](条文补录14803.lean#L10) · [第 7 条 · 正向行为及其限定核对](条文补录14804.lean#L28) · [8](九江市城市道路通行管理条例.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 任一情形](条文补录001.lean#L543) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [14](九江市城市道路通行管理条例.lean#L80) · [15](九江市城市道路通行管理条例.lean#L31) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 数量上限](条文补录101.lean#L49) · [第 19 条 · 义务](行为规范001.lean#L90) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 21 条 · 分项义务](条文补录301.lean#L75) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14801.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 27 条 · 并列义务](条文补录401.lean#L171) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 31 条 · 适用语境与禁止行为](条文补录14806.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L94) · [第 34 条 · 标准规范核对](条文补录1401.lean#L78) · [第 35 条 · 同一记录可选事项核对](条文补录6701.lean#L91) · [第 36 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L12) · [37](九江市城市道路通行管理条例.lean#L124) · [第 38 条 · 并列分句核对禁止与义务](条文补录16501.lean#L12) · [第 39 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L130) · [41](九江市城市道路通行管理条例.lean#L54) · [第 42 条 · 罚款上限](条文补录101.lean#L66) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 50 条 · 义务](行为规范001.lean#L98) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 52 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 53 条 · 何时开始施行](条文补录14202.lean#L28) |
| [九江市文明行为促进条例](原文/九江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 3 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 17 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 19 条 · 期限余量](数值规则.lean#L89) · [第 20 条 · 义务](行为规范001.lean#L105) · [21](九江市文明行为促进条例.lean#L58) · [第 22 条 · 分项义务](条文补录301.lean#L112) · [第 23 条 · 分项义务](条文补录301.lean#L134) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 25 条 · 并列两项任务](条文补录1101.lean#L91) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L90) · [28](九江市文明行为促进条例.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 31 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 32 条 · 层级履行核对](条文补录4701.lean#L58) · [第 33 条 · 加强工作](条文补录1701.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L561) · [第 35 条 · 罚款区间](条文补录001.lean#L574) · [36](九江市文明行为促进条例.lean#L95) · [第 37 条 · 罚款区间](条文补录001.lean#L587) · [第 38 条 · 罚款区间](条文补录001.lean#L600) · [39](九江市文明行为促进条例.lean#L29) · [第 40 条 · 倍数罚款](条文补录101.lean#L78) · [第 41 条 · 罚款区间](条文补录001.lean#L613) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 罚款区间](条文补录001.lean#L628) · [第 45 条 · 罚款上限](条文补录101.lean#L93) · [第 46 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 47 条 · 罚款区间](条文补录001.lean#L641) · [第 48 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 51 条 · 何时开始施行](条文补录001.lean#L658) |
| [九江市水利工程管理条例](原文/九江市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列义务](条文补录401.lean#L184) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 制定文件](条文补录1601.lean#L116) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 组织活动](条文补录1701.lean#L25) · [第 16 条 · 阶段义务](条文补录501.lean#L93) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 阶段义务](条文补录501.lean#L106) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 21 条 · 主体权利行使](条文补录901.lean#L64) · [第 22 条 · 清单许可适用](条文补录2001.lean#L13) · [23](九江市水利工程管理条例.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L102) · [第 25 条 · 罚款区间](条文补录001.lean#L671) · [第 26 条 · 同版引款前件](条文补录10201.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L685) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 法律法规转致](条文补录1001.lean#L91) · [第 30 条 · 何时开始施行](条文补录001.lean#L700) |
| [九江市物业管理条例](原文/九江市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 村居委员会职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 条件禁止](条文补录401.lean#L223) · [第 9 条 · 义务](行为规范001.lean#L116) · [第 10 条 · 日数余量](条文补录001.lean#L713) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 分项义务](条文补录301.lean#L153) · [第 18 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 分项禁止](条文补录301.lean#L180) · [第 21 条 · 日数余量](条文补录001.lean#L729) · [第 22 条 · 数量下限](条文补录101.lean#L105) · [第 23 条 · 日数余量](条文补录001.lean#L743) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 期限余量](数值规则.lean#L115) · [26](九江市物业管理条例.lean#L11) · [第 27 条 · 清单义务适用](条文补录2001.lean#L27) · [第 28 条 · 禁止行为](条文补录001.lean#L757) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 提前量](条文补录101.lean#L117) · [第 32 条 · 日数余量](条文补录001.lean#L781) · [第 33 条 · 数量下限](条文补录101.lean#L130) · [第 34 条 · 分项禁止](条文补录301.lean#L204) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 36 条 · 数量上限](条文补录101.lean#L150) · [第 37 条 · 义务](行为规范001.lean#L124) · [第 38 条 · 并列行为核对](条文补录2301.lean#L68) · [第 39 条 · 分项义务](条文补录301.lean#L230) · [第 40 条 · 分项义务](条文补录301.lean#L253) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 42 条 · 数量上限](条文补录101.lean#L163) · [第 43 条 · 并列两项任务](条文补录1101.lean#L104) · [第 44 条 · 义务](行为规范001.lean#L128) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 46 条 · 罚款区间](条文补录001.lean#L801) · [第 47 条 · 罚款区间](条文补录001.lean#L817) · [第 48 条 · 罚款区间](条文补录001.lean#L833) · [第 49 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 50 条 · 罚款区间](条文补录001.lean#L846) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 53 条 · 何时开始施行](条文补录14202.lean#L42) |
| [九江市立法条例](原文/九江市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc) | 59 | [1](九江市立法条例.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L97) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 主体许可行为](条文补录901.lean#L77) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 13 条 · 征求职责核对](条文补录2801.lean#L26) · [14](九江市立法条例.lean#L25) · [第 15 条 · 报告报送要求](条文补录2401.lean#L37) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L12) · [20](九江市立法条例.lean#L39) · [第 21 条 · 派员职责核对](条文补录2801.lean#L39) · [第 22 条 · 可选行为记录](条文补录9901.lean#L31) · [第 23 条 · 并列行为核对](条文补录2301.lean#L82) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 过半数](条文补录101.lean#L175) · [第 26 条 · 条件许可行为](条文补录901.lean#L90) · [第 27 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 31 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 可选办理方式](条文补录3101.lean#L40) · [第 35 条 · 阶段义务](条文补录501.lean#L119) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 37 条 · 条件义务](条文补录401.lean#L262) · [第 38 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 40 条 · 数量下限](条文补录101.lean#L188) · [第 41 条 · 任一情形](条文补录001.lean#L862) · [第 42 条 · 过半数](条文补录101.lean#L199) · [第 43 条 · 期限余量](数值规则.lean#L130) · [第 44 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 45 条 · 阶段义务](条文补录501.lean#L132) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 47 条 · 择一事由和适用性核对](条文补录7901.lean#L31) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 49 条 · 决定审批主体](条文补录2201.lean#L38) · [第 50 条 · 过半数](条文补录101.lean#L215) · [第 51 条 · 义务](行为规范001.lean#L135) · [52](九江市立法条例.lean#L53) · [53](九江市立法条例.lean#L67) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 55 条 · 条件义务](条文补录401.lean#L275) · [第 56 条 · 主体许可行为](条文补录901.lean#L103) · [第 57 条 · 义务](行为规范001.lean#L139) · [第 58 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [59](九江市立法条例.lean#L81) |
| [九江市城市居住区配套设施管理条例](原文/九江市城市居住区配套设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 规划方案核对](条文补录1401.lean#L13) · [第 4 条 · 并列三项任务](条文补录1101.lean#L65) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 标准规范核对](条文补录1401.lean#L26) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 结合情形核对](条文补录2701.lean#L25) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 并列义务](条文补录401.lean#L80) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 规定要求核对](条文补录1401.lean#L39) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 条件禁止](条文补录401.lean#L93) · [第 19 条 · 义务](行为规范001.lean#L38) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 可选办理方式](条文补录3101.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L42) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 罚款区间](条文补录001.lean#L148) · [第 30 条 · 罚款区间](条文补录001.lean#L161) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 33 条 · 何时开始施行](条文补录001.lean#L174) |
