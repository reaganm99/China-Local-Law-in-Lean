# 鄂尔多斯市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 26 件**　共归档 26 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,180 / 1,180 个可计条号，其中 1,154 条涉及具体规则，另有 26 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鄂尔多斯市不可移动文物保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第三条　不可移动文物保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，培育和践行社会主义核心价值观，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，遵循政府主导、社会参与、属地管理、分级负责的原则。

[第 3 条 · 保护工作四项治理原则 · 查看 Lean 形式化](鄂尔多斯市不可移动文物保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作四项治理原则。不可移动文物保护依政府主导、社会参与、属地管理和分级负责开展。 -/
def followsProtectionGovernance (governmentLed publicParticipation territorialManagement tieredResponsibility : Bool) : Bool :=
  governmentLed && publicParticipation && territorialManagement && tieredResponsibility

theorem followsProtectionGovernance_requires_governmentLed (publicParticipation territorialManagement tieredResponsibility : Bool) : followsProtectionGovernance false publicParticipation territorialManagement tieredResponsibility = false := by
  rfl

example : followsProtectionGovernance true true true true = true := by decide
example : followsProtectionGovernance false true true true = false := by decide
```

</details>

> 第十四条　在文物保护单位保护范围内禁止下列行为：
> （一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
> （二）采石、采矿、开荒、采土、采砂、采伐；
> （三）攀爬、踩踏、刻划、涂污、损坏文物；
> （四）擅自迁移、拆除、修缮、改（扩）建不可移动文物；
> （五）损毁或者擅自移动文物保护单位标志；
> （六）损坏文物保护设施；
> （七）储存易燃易爆、放射性、腐蚀性等危害文物保护单位安全的物品；
> （八）擅自设置广告设施、修建人造景点；
> （九）排放污染物，随意倾倒、焚烧垃圾或者其他废物；
> （十）法律、法规规定的其他情形。
> 因特殊情况需要在文物保护单位的保护范围和建设控制地带进行建设工程或者爆破、钻探、挖掘等作业的，应当依法履行审批程序，并且保证文物保护单位的安全。

[第 14 条 · 保护范围内损害文物、标志或者保护设施 · 查看 Lean 形式化](鄂尔多斯市不可移动文物保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内损害文物、标志或者保护设施。保护范围内攀爬、踩踏、刻划、涂污或损坏文物，损毁或擅自移动保护单位标志，损坏保护设施，属于禁止行为。 -/
def prohibitedHeritageConduct (inProtectedArea harmsRelic destroysMarker movesMarkerWithoutPermission damagesFacility : Bool) : Bool :=
  inProtectedArea && (harmsRelic || destroysMarker || movesMarkerWithoutPermission || damagesFacility)

theorem prohibitedHeritageConduct_on_satisfied_conditions : prohibitedHeritageConduct true false false true false = true := by decide

example : prohibitedHeritageConduct true false false true false = true := by decide
example : prohibitedHeritageConduct false true true true true = false := by decide
```

</details>

> 第二十三条　自然人、法人和非法人组织可以通过以下方式参与不可移动文物保护：
> （一）成立志愿组织，开展志愿服务；
> （二）参与不可移动文物保养维护、监控监测、检查巡查、安全保卫等；
> （三）设立社会公益基金、捐赠合法财物；
> （四）提供技术支持；
> （五）其他有利于不可移动文物保护的方式。

[第 23 条 · 第三项捐赠财物和第四项提供技术支持 · 查看 Lean 形式化](鄂尔多斯市不可移动文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项捐赠财物和第四项提供技术支持。第三项的捐赠途径要求财物合法；具备第四项的技术支持途径时，可以独立于捐赠途径参与。此处仅核对这两种途径。 -/
def selectedParticipationRoute (donatesProperty lawfulProperty providesTechnicalSupport : Bool) : Bool :=
  (donatesProperty && lawfulProperty) || providesTechnicalSupport

theorem technicalSupportIndependentOfDonation (donatesProperty : Bool) :
    selectedParticipationRoute donatesProperty false true = true := by
  cases donatesProperty <;> decide

example : selectedParticipationRoute true true false = true := by decide
example : selectedParticipationRoute true false false = false := by decide
example : selectedParticipationRoute false true false = false := by decide
```

</details>

> 第二十八条　市、旗区人民政府文物行政部门应当建立健全不可移动文物监督管理制度，开展日常检查和巡查，建立保护工作沟通协调、监管联动机制，会同公安、自然资源、生态环境、住房和城乡建设、水行政、农牧、林业和草原、城市管理、消防救援等相关部门和机构，开展联合行政执法，查处违法行为。

[第 28 条 · 市、旗区人民政府文物行政部门的文物监督管理工作 · 查看 Lean 形式化](鄂尔多斯市不可移动文物保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗区人民政府文物行政部门的文物监督管理工作。按条文列举的工作核对监督管理制度、日常检查和巡查、沟通协调和监管联动、联合行政执法以及违法行为查处。 -/
def oversightChecklist (system routineInspection routinePatrol communication
    coordinatedOversight jointEnforcement investigatesViolations : Bool) : Bool :=
  system && routineInspection && routinePatrol && communication &&
    coordinatedOversight && jointEnforcement && investigatesViolations

theorem inspectionDoesNotReplacePatrol (system communication coordinatedOversight
    jointEnforcement investigatesViolations : Bool) :
    oversightChecklist system true false communication coordinatedOversight
      jointEnforcement investigatesViolations = false := by
  simp [oversightChecklist]

example : oversightChecklist true true true true true true true = true := by decide
example : oversightChecklist true true true true true false true = false := by decide
```

</details>

### [鄂尔多斯市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第十二条　对规划预留的中小学校、幼儿园建设用地，任何组织和个人不得擅自变更用地性质或者改变用途。
> 因国家重点工程建设、公共利益等原因确需调整建设用地性质或者用途的，应当征求教育主管部门同意，并按照不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换。置换的中小学校、幼儿园建设用地应当符合国家和自治区的相关规定。

[第 12 条 · 预留建设用地调整 · 查看 Lean 形式化](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预留建设用地调整。确需因公共利益等原因调整的，须取得教育主管部门同意，并以符合相关规定且有效面积不少于原规划面积的土地置换 -/
def article12AdjustmentConditions
    (necessaryForPublicReasons educationConsent replacementMeetsRules : Bool)
    (originalEffectiveArea replacementEffectiveArea : Nat) : Bool :=
  necessaryForPublicReasons && educationConsent && replacementMeetsRules &&
    decide (originalEffectiveArea ≤ replacementEffectiveArea)

theorem article12_insufficientReplacementArea
    (needed consent meetsRules : Bool) (original replacement : Nat)
    (h : replacement < original) :
    article12AdjustmentConditions needed consent meetsRules original replacement = false := by
  have hArea : ¬ original ≤ replacement := Nat.not_le_of_gt h
  simp [article12AdjustmentConditions, hArea]

example : article12AdjustmentConditions true true true 100 100 = true := by decide
example : article12AdjustmentConditions true false true 100 110 = false := by decide
example : article12AdjustmentConditions true true true 100 99 = false := by decide
```

</details>

> 第二十一条　新建居民住宅区规划建设的中小学校、幼儿园应当与居民住宅区同步规划、同步设计、同步建设、同步验收、同步交付使用。
> 分期开发建设的居民住宅区规划建设的中小学校、幼儿园应当与首期开发建设的居民住宅区同步规划、同步设计、同步建设、同步验收、同步交付使用。

[第 21 条 · 新建居民住宅区配套学校和幼儿园建设 · 查看 Lean 形式化](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居民住宅区配套学校和幼儿园建设。规划、设计、建设、验收和交付使用五个环节均须同步，分期开发以首期为准 -/
structure Article21Stages where
  planning : Bool
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def article21AllStagesSynchronous (stages : Article21Stages) : Bool :=
  stages.planning && stages.design && stages.construction && stages.acceptance && stages.delivery

def article21Synchronous (phased : Bool) (whole firstPhase : Article21Stages) : Bool :=
  article21AllStagesSynchronous (if phased then firstPhase else whole)

theorem article21_phasedUsesFirstPhase (whole firstPhase : Article21Stages) :
    article21Synchronous true whole firstPhase = article21AllStagesSynchronous firstPhase := by
  rfl

example : article21Synchronous true ⟨true, true, true, true, false⟩
    ⟨true, true, true, true, true⟩ = true := by decide
example : article21Synchronous true ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, false⟩ = false := by decide
```

</details>

> 第二十五条　配套建设的中小学校竣工备案后，合同约定移交教育主管部门管理使用的，应当及时移交。
> 配套建设的幼儿园竣工备案后，应当及时移交教育主管部门管理使用。

[第 25 条 · 配套学校和幼儿园竣工备案后的移交 · 查看 Lean 形式化](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套学校和幼儿园竣工备案后的移交。幼儿园备案后须及时移交教育主管部门，学校备案后有合同约定移交时须及时移交 -/
inductive Article25Facility where
  | school
  | kindergarten

def article25TransferRequired (facility : Article25Facility)
    (completionFiled contractRequiresTransfer : Bool) : Bool :=
  completionFiled && (match facility with
    | .school => contractRequiresTransfer
    | .kindergarten => true)

theorem article25_filedKindergartenRequiresTransfer (contractRequiresTransfer : Bool) :
    article25TransferRequired .kindergarten true contractRequiresTransfer = true := by
  rfl

example : article25TransferRequired .school true true = true := by decide
example : article25TransferRequired .school true false = false := by decide
example : article25TransferRequired .kindergarten false true = false := by decide
```

</details>

### [鄂尔多斯市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556)

按索引 2024-06-12 公布版本，2024-06-12 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](鄂尔多斯市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [鄂尔多斯市停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333)

索引公布日 2024-12-11，施行日 2025-03-01。

> 第八条　市人民政府住房和城乡建设部门应当会同自然资源、公安机关交通管理等部门每五年进行一次以城市集中建设区为重点的全市性停车普查，可以根据需要每年进行局部地区专项调查，为编制停车场专项规划提供依据，并将普查结果向社会公布。

[第 8 条 · 全市性停车普查 · 查看 Lean 形式化](鄂尔多斯市停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全市性停车普查。以城市集中建设区为重点，每五年普查一次并公布结果。 -/
def censusRequirementsMet (intervalYears : Nat) (focusesOnUrbanConstructionArea published : Bool) : Prop :=
  intervalYears = 5 ∧ focusesOnUrbanConstructionArea = true ∧ published = true

theorem publication_required_at_five_year_interval :
    ∀ published, censusRequirementsMet 5 true published ↔ published = true := by
  intro published
  simp [censusRequirementsMet]

example : censusRequirementsMet 5 true true := by
  unfold censusRequirementsMet
  decide

example : ¬ censusRequirementsMet 5 true false := by
  unfold censusRequirementsMet
  decide

example : ¬ censusRequirementsMet 6 true true := by
  unfold censusRequirementsMet
  decide
```

</details>

> 第十八条　老旧小区、商业街区等停车供需矛盾突出的区域，其周边道路具备节假日、夜间等时段临时性停车条件的，公安机关交通管理部门可以设置时段道路临时停车泊位，并在现场公示停放区域、停放时段等信息。
> 交通客运换乘场站、学校、医院以及其他客流集中的公共场所周边道路，公安机关交通管理部门根据道路安全通行条件，可以设置临停快走区域，用于机动车临时停靠上下乘客。

[第 18 条 · 周边道路的时段临时停车泊位 · 查看 Lean 形式化](鄂尔多斯市停车场建设管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 周边道路的时段临时停车泊位。停车供需矛盾突出且周边道路具备分时段停车条件时，可以设置泊位。设置后须在现场公示停放区域和时段。 -/
def timedBaySettingMeetsConditions
    (parkingConflict roadsSuitable areaPosted periodPosted : Bool) : Prop :=
  parkingConflict = true ∧ roadsSuitable = true ∧ areaPosted = true ∧ periodPosted = true

theorem parking_period_required_in_onsite_notice :
    ∀ periodPosted, timedBaySettingMeetsConditions true true true periodPosted ↔ periodPosted = true := by
  intro periodPosted
  simp [timedBaySettingMeetsConditions]

example : timedBaySettingMeetsConditions true true true true := by
  unfold timedBaySettingMeetsConditions
  decide

example : ¬ timedBaySettingMeetsConditions true true true false := by
  unfold timedBaySettingMeetsConditions
  decide

example : ¬ timedBaySettingMeetsConditions true false true true := by
  unfold timedBaySettingMeetsConditions
  decide
```

</details>

### [鄂尔多斯市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df)

索引公布日 2023-06-13，施行日 2023-09-01。

> 第十三条　本市养犬实行狂犬病免疫制度。单位和个人饲养犬只，应当按照规定定期免疫接种狂犬病疫苗。
> 未经免疫或者免疫有效期届满的犬只，不得饲养。
> 外地养犬人携带犬只进入本市的，应当持有犬只免疫证明或者动物检疫合格证明。

[第 13 条 · 第二、三款行政合规 · 查看 Lean 形式化](鄂尔多斯市养犬管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款行政合规。外地养犬人携犬入市须持犬只免疫证明或动物检疫合格证明。 -/
def incomingDogDocuments13 (nonlocalKeeper entersCity dog validImmunizationProof quarantineProof : Bool) : Bool := nonlocalKeeper && entersCity && dog && (validImmunizationProof || quarantineProof)
theorem incomingDogDocuments13Positive : incomingDogDocuments13 true true true false true = true := rfl
example : incomingDogDocuments13 true true true false true = true := rfl
example : incomingDogDocuments13 true true true false false = false := rfl
def dogMayBeKept13 (immunized immunizationExpired : Bool) : Bool := immunized && !immunizationExpired
example : dogMayBeKept13 true false = true := rfl
example : dogMayBeKept13 true true = false := rfl
```

</details>

> 第十八条　公安机关应当建立养犬登记电子档案，记载下列内容：
> （一）养犬人姓名或者名称、地址、联系方式；
> （二）犬只的品种、出生时间、主要体貌特征和照片；
> （三）养犬登记证号、发放时间，犬牌的换发、补发等情况；
> （四）养犬登记、年检、变更、注销等情况；
> （五）犬只免疫接种情况；
> （六）养犬人因违反养犬管理规定受到的行政处罚记录；
> （七）其他相关内容。

[第 18 条 · 养犬登记电子档案的非防疫必载事项 · 查看 Lean 形式化](鄂尔多斯市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记电子档案的非防疫必载事项。公安机关建立的电子档案须记载犬主识别和联络信息、犬只识别信息、证牌信息、登记历程和行政处罚记录。 -/
structure AdministrativeRecord where
  ownerIdentityAddressContact : Bool
  dogIdentityAndPhoto : Bool
  certificateAndTagDetails : Bool
  registrationHistory : Bool
  administrativePenaltyHistory : Bool

def recordsAdministrativeFields (record : AdministrativeRecord) : Bool :=
  record.ownerIdentityAddressContact && record.dogIdentityAndPhoto &&
    record.certificateAndTagDetails && record.registrationHistory &&
    record.administrativePenaltyHistory

theorem missingRegistrationHistoryFails (record : AdministrativeRecord)
    (missing : record.registrationHistory = false) :
    recordsAdministrativeFields record = false := by
  simp [recordsAdministrativeFields, missing]

example : recordsAdministrativeFields ⟨true, true, true, true, true⟩ = true := by decide
example : recordsAdministrativeFields ⟨true, true, false, true, true⟩ = false := by decide
```

</details>

> 第十九条　养犬登记证实行一犬一证，每年年检一次。养犬人应当在养犬登记期限届满前三十日内，凭犬只免疫接种证明向公安机关申请办理年检。

[第 19 条 · 登记证数量、年检频次及申请日期 · 查看 Lean 形式化](鄂尔多斯市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记证数量、年检频次及申请日期。登记证一犬一证，每年年检一次，申请窗口为届满前三十日。模型只检查单犬证数、年度年检次数与申请日期。 -/
def annualReviewWithinAdministrativeLimits
    (certificates reviews filingDay expiryDay : Nat) : Bool :=
  (certificates == 1) && (reviews == 1) &&
    decide (filingDay < expiryDay ∧ expiryDay ≤ filingDay + 30)

theorem annualReviewImpliesFilingWindow (certificates reviews filingDay expiryDay : Nat)
    (valid : annualReviewWithinAdministrativeLimits certificates reviews filingDay expiryDay = true) :
    filingDay < expiryDay ∧ expiryDay ≤ filingDay + 30 := by
  simp [annualReviewWithinAdministrativeLimits] at valid
  exact valid.2

example : annualReviewWithinAdministrativeLimits 1 1 70 100 = true := by decide
example : annualReviewWithinAdministrativeLimits 1 1 69 100 = false := by decide
example : annualReviewWithinAdministrativeLimits 2 1 70 100 = false := by decide
example : annualReviewWithinAdministrativeLimits 1 1 100 100 = false := by decide
```

</details>

> 第二十八条　犬只死亡的，养犬人、犬只收容场所、动物诊疗机构、犬只经营机构等应当按照动物防疫相关规定，将犬只尸体送至指定的无害化处理场所进行处理。

[第 28 条 · 送交义务 · 查看 Lean 形式化](鄂尔多斯市养犬管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 送交义务。所列责任主体应依法将死亡犬只送交指定无害化处理场所。 -/
def dogRemainsDelivery28 (coveredCustodian dogDied designatedFacility : Bool) : Bool := coveredCustodian && dogDied && designatedFacility
theorem dogRemainsDelivery28Positive : dogRemainsDelivery28 true true true = true := rfl
example : dogRemainsDelivery28 true true true = true := rfl
example : dogRemainsDelivery28 true true false = false := rfl
```

</details>

> 第三十四条　违反本条例规定的行为，《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 34 条 · 全文 · 查看 Lean 形式化](鄂尔多斯市养犬管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。有关法律法规已有具体处罚规定时依其规定。 -/
def existingPenaltyControls34 (ordinanceViolation otherLawOrRegulation specificPenalty : Bool) : Bool := ordinanceViolation && otherLawOrRegulation && specificPenalty
theorem existingPenaltyControls34Positive : existingPenaltyControls34 true true true = true := rfl
example : existingPenaltyControls34 true true true = true := rfl
example : existingPenaltyControls34 true true false = false := rfl
```

</details>

### [鄂尔多斯市养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第三十四条　养老机构暂停或者终止服务的，应当于暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案，书面告知老年人及其代理人，并向社会公告。

[第 34 条 · 养老机构暂停、终止服务 · 查看 Lean 形式化](鄂尔多斯市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构暂停、终止服务。暂停或终止服务时，须至少提前六十日提交安置方案、书面告知并公告。 -/
def serviceChangeComplies (changesService : Bool) (daysBefore : Nat)
    (filedPlan notifiedSenior notifiedRepresentative announced : Bool) : Bool :=
  !changesService || (decide (60 ≤ daysBefore) && filedPlan && notifiedSenior && notifiedRepresentative && announced)

theorem noticeTooLate (daysBefore : Nat) (late : daysBefore < 60)
    (filedPlan notifiedSenior notifiedRepresentative announced : Bool) :
    serviceChangeComplies true daysBefore filedPlan notifiedSenior notifiedRepresentative announced = false := by
  simp [serviceChangeComplies, Nat.not_le_of_lt late]

example : serviceChangeComplies true 60 true true true true = true := by decide
example : serviceChangeComplies true 60 true true false true = false := by decide
```

</details>

> 第五十五条　市、旗区人民政府有关部门应当监测和分析养老服务领域非法集资、诈骗、非法泄露老年人信息等违法行为的有关情况，加强风险提示。

[第 55 条 · 养老服务领域违法风险 · 查看 Lean 形式化](鄂尔多斯市养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务领域违法风险。有关部门对相关违法情况进行监测、分析，并加强风险提示。 -/
def riskDutiesMet (monitored analyzed warned : Bool) : Bool :=
  monitored && analyzed && warned

theorem analysisRequired (monitored warned : Bool) :
    riskDutiesMet monitored false warned = false := by
  simp [riskDutiesMet]

example : riskDutiesMet true true true = true := by decide
example : riskDutiesMet true true false = false := by decide
```

</details>

### [鄂尔多斯市农村牧区人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十四条　农村牧区人居环境治理基础设施的所有权人应当维护人居环境治理基础设施。所有权人可以自行管理或者委托有管理能力的其他机构和自然人管理。

[第 14 条 · 农村牧区人居环境治理基础设施所有权人的管理方式 · 查看 Lean 形式化](鄂尔多斯市农村牧区人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村牧区人居环境治理基础设施所有权人的管理方式。可以自行管理，也可以委托具备管理能力的机构或自然人。 -/
inductive ManagementMode where
  | selfManaged
  | entrusted (hasCapacity : Bool)

def managementAllowed : ManagementMode → Bool
  | .selfManaged => true
  | .entrusted hasCapacity => hasCapacity

theorem entrustedManagementRequiresCapacity (capacity : Bool) :
    managementAllowed (.entrusted capacity) = true ↔ capacity = true := Iff.rfl

example : managementAllowed .selfManaged = true := rfl
example : managementAllowed (.entrusted true) = true := rfl
example : managementAllowed (.entrusted false) = false := rfl
```

</details>

> 第二十二条　建筑垃圾、医疗卫生垃圾、危险废弃物及放射性污染物等应当按照国家规定的标准分类处置，不得混入生活垃圾收集站、收集容器和垃圾消纳处置场。

[第 22 条 · 禁止混入范围 · 查看 Lean 形式化](鄂尔多斯市农村牧区人居环境治理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止混入范围。特定废物应分类处置，不得混入生活垃圾收集站、容器和消纳处置场。 -/
def prohibitedWasteMixing22 (specialWaste householdStation householdContainer householdDisposalSite : Bool) : Bool := specialWaste && (householdStation || householdContainer || householdDisposalSite)
theorem prohibitedWasteMixing22Positive : prohibitedWasteMixing22 true false true false = true := rfl
example : prohibitedWasteMixing22 true false true false = true := rfl
example : prohibitedWasteMixing22 false true false true = false := rfl
```

</details>

> 第二十五条　任何组织和个人不得有影响垃圾治理的下列行为：
> （一）在非指定地点堆放、弃置、倾倒垃圾；
> （二）城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村牧区转移、倾倒、填埋或者跨行政区域倾倒、填埋；
> （三）擅自拆除、迁移、改建、停用农村牧区生活垃圾收集、转运、处置设施、场所或者改变其用途；
> （四）其他影响垃圾治理的行为。

[第 25 条 · 第一项所列垃圾行为和第三项所列农村牧区生活垃圾设施行为 · 查看 Lean 形式化](鄂尔多斯市农村牧区人居环境治理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项所列垃圾行为和第三项所列农村牧区生活垃圾设施行为。在非指定地点堆放、弃置或者倾倒垃圾，或者擅自实施第三项所列设施变动，均属于禁止行为。 -/
def listedWasteActionProhibited
    (wastePlacement designatedSite listedFacilityChange authorized : Bool) : Bool :=
  (wastePlacement && !designatedSite) || (listedFacilityChange && !authorized)

theorem listedWasteProhibition (a b c d : Bool) :
    listedWasteActionProhibited a b c d = true ↔
      (a = true ∧ b = false) ∨ (c = true ∧ d = false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : listedWasteActionProhibited true false false true = true := rfl
example : listedWasteActionProhibited false true true false = true := rfl
example : listedWasteActionProhibited true true true true = false := rfl
```

</details>

### [鄂尔多斯市危险化学品安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81)

索引公布日 2024-12-11，施行日 2025-03-01。

> 第一条　为了加强危险化学品安全管理，预防和减少危险化学品事故，保障危险化学品领域安全发展，保护人民群众生命财产安全，保护环境，依照《中华人民共和国安全生产法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 制定目的中的保护目标 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的中的保护目标。立法目的包括保护人民群众生命财产安全及保护环境。 -/
def protectivePurposes (protectsLifeAndProperty protectsEnvironment : Bool) : Bool :=
  protectsLifeAndProperty && protectsEnvironment

theorem protectivePurposes_iff (protectsLifeAndProperty protectsEnvironment : Bool) :
    protectivePurposes protectsLifeAndProperty protectsEnvironment = true ↔ protectsLifeAndProperty = true ∧ protectsEnvironment = true := by
  simp [protectivePurposes, Bool.and_eq_true]

example : protectivePurposes true true = true := by decide
example : protectivePurposes true false = false := by decide
```

</details>

> 第三条　危险化学品安全管理工作应当以人为本，坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
> 危险化学品安全管理工作坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全，强化危险化学品生产、储存、使用、经营、运输和废弃处置单位（以下统称危险化学品单位）的安全生产主体责任与政府监督管理责任。

[第 3 条 · 工作原则 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。管理工作坚持人民至上、生命至上。 -/
def peopleAndLifePrinciples (prioritizesPeople prioritizesLife : Bool) : Bool :=
  prioritizesPeople && prioritizesLife

theorem peopleAndLifePrinciples_iff (prioritizesPeople prioritizesLife : Bool) :
    peopleAndLifePrinciples prioritizesPeople prioritizesLife = true ↔ prioritizesPeople = true ∧ prioritizesLife = true := by
  simp [peopleAndLifePrinciples, Bool.and_eq_true]

example : peopleAndLifePrinciples true true = true := by decide
example : peopleAndLifePrinciples true false = false := by decide
```

</details>

> 第四条　市、旗区人民政府应当加强对危险化学品安全管理工作的领导，协调解决重大问题，将危险化学品安全管理所需经费列入本级财政预算。
> 经济技术开发区（园区）管理机构负责园区内危险化学品安全监督管理工作。
> 苏木乡镇人民政府、街道办事处应当按照职责，加强对本辖区内危险化学品安全生产的监督检查，协助市、旗区人民政府及其有关部门依法履行安全监督管理职责。

[第 4 条 · 市、旗区人民政府职责 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗区人民政府职责。依法落实领导、重大问题协调和本级财政预算安排。 -/
def localGovernmentDuties (leads coordinatesMajorIssues fundsFromOwnBudget : Bool) : Bool :=
  leads && coordinatesMajorIssues && fundsFromOwnBudget

theorem localGovernmentDuties_iff (leads coordinatesMajorIssues fundsFromOwnBudget : Bool) :
    localGovernmentDuties leads coordinatesMajorIssues fundsFromOwnBudget = true ↔ leads = true ∧ coordinatesMajorIssues = true ∧ fundsFromOwnBudget = true := by
  simp [localGovernmentDuties, Bool.and_eq_true, and_assoc]

example : localGovernmentDuties true true true = true := by decide
example : localGovernmentDuties true true false = false := by decide
```

</details>

> 第五条　市、旗区人民政府应急管理部门负责危险化学品安全监督管理的综合工作，履行下列职责：
> （一）负责化工、化学制药生产经营单位安全监督管理；
> （二）对新建、改建、扩建生产、储存危险化学品（包括危险化学品长输管道）的建设项目进行安全条件审查；
> （三）核发危险化学品安全生产许可证、危险化学品安全使用许可证和危险化学品经营许可证；
> （四）负责危险化学品登记工作；
> （五）指导非药品类易制毒化学品生产经营监督管理工作；
> （六）建立危险化学品安全生产应急管理机制，规划建设危险化学品专业救援力量；
> （七）法律、法规规定的其他职责。

[第 5 条 · 登记职责 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记职责。市、旗区人民政府应急管理部门承担登记职责。 -/
def handlesRegistration (isCityOrBannerDistrict isEmergencyManagement : Bool) : Bool :=
  isCityOrBannerDistrict && isEmergencyManagement

theorem handlesRegistration_requires_isCityOrBannerDistrict (isEmergencyManagement : Bool) : handlesRegistration false isEmergencyManagement = false := by
  rfl

example : handlesRegistration true true = true := by decide
example : handlesRegistration false true = false := by decide
```

</details>

> 第六条　市、旗区人民政府相关部门在危险化学品安全监督管理工作中应当履行下列职责：
> （一）公安机关负责危险化学品的公共安全管理，管控剧毒、易制爆危险化学品的流向，核发剧毒化学品购买许可证、剧毒化学品道路运输通行证，并负责危险化学品运输车辆的道路交通安全管理；
> （二）市场监督管理部门负责危险化学品特种设备的安全监督管理，负责危险化学品及其包装物、容器（不包括储存危险化学品的固定式大型储罐）生产企业的工业产品生产许可证监督管理；
> （三）生态环境主管部门负责废弃危险化学品处置的监督管理。依照职责分工调查危险化学品环境污染事故和生态破坏事件，负责危险化学品事故现场的应急环境监测；
> （四）交通运输主管部门负责危险化学品道路运输活动安全监督管理，负责危险化学品道路运输许可以及运输工具的安全监督管理，负责危险化学品道路运输企业驾驶人员、押运人员的资格认定。铁路主管部门负责危险化学品铁路运输及其运输工具的安全监督管理。民用航空主管部门负责危险化学品航空运输以及航空运输企业及其运输工具的安全监督管理；
> （五）卫生健康主管部门负责危险化学品单位从业人员的职业健康监督管理，负责医疗卫生机构危险化学品使用、储存的安全监督管理，负责组织、协调危险化学品事故受伤人员的医疗救援工作；
> （六）自然资源主管部门负责将危险化学品建设项目以及化工园区、储存危险化学品的专门区域和周边安全控制距离等有关内容纳入国土空间规划；
> （七）工业和信息化主管部门负责落实危险化学品生产、储存的行业规划、布局，绿色氢氨醇产业园区规划布局，指导重点区域、重点产业、重点企业的运行和协调，负责化工园区认定相关工作，推动落后工艺、产能退出；
> （八）住房和城乡建设主管部门负责新建、改建、扩建和拆除生产、储存危险化学品的建设项目土木工程、建筑工程、线路管道、设备安装和装修工程的安全生产监督管理，负责危险化学品建设项目消防设计审查、消防验收工作；
> （九）能源主管部门负责石油天然气长输管道（不包含城镇燃气管道和油气田集输管网、炼油、化工企业厂区内管道）安全生产监督管理，监督管道企业落实安全生产责任制，负责制定和实施绿氢产业发展规划和产业政策措施，负责可再生能源制氢、绿氢长输管道、绿氢加氢站建设项目核准或者备案，负责绿氢长输管道保护工作；
> （十）发展改革部门按照权限负责危险化学品生产、储存建设项目的审批、核准和备案；
> （十一）人力资源和社会保障主管部门负责职业培训机构化学实验室等涉及危险化学品使用的安全监督管理；
> （十二）邮政管理部门负责寄递危险化学品的邮政、快递企业的监督管理；
> （十三）海关负责危险化学品进出境监督管理工作，依法对进出境危险化学品及其包装实施合格评定。
> 教育体育、科学技术、农牧、商务、文化和旅游、林业和草原、水行政等部门应当按照各自职责做好危险化学品的安全监督管理工作。
> 相关安全监督管理职责未明确部门时，由市、旗区人民政府安全生产委员会提出意见，报本级人民政府批准后确定监督管理部门。

[第 6 条 · 职责未明确部门的确定程序 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责未明确部门的确定程序。职责未明确时，由本级安全生产委员会提出意见，经本级人民政府批准确定部门。 -/
def mayDesignateRegulator (responsibilityUnassigned committeeProposed governmentApproved : Bool) : Bool :=
  responsibilityUnassigned && committeeProposed && governmentApproved

theorem mayDesignateRegulator_requires_responsibilityUnassigned (committeeProposed governmentApproved : Bool) : mayDesignateRegulator false committeeProposed governmentApproved = false := by
  rfl

example : mayDesignateRegulator true true true = true := by decide
example : mayDesignateRegulator false true true = false := by decide
```

</details>

> 第七条　负有危险化学品安全监督管理职责的部门，应当把本部门负责监督管理的危险化学品单位其他配套和附属设施纳入安全监管范围。其他有关部门应当把本部门主管行业领域的生产经营单位涉及危险化学品的配套和附属设施等纳入安全监管范围。

[第 7 条 · 配套和附属设施监管管辖 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套和附属设施监管管辖。负有专门监督管理职责的部门负责其监管单位的配套和附属设施，其他有关部门负责主管行业领域内涉及条例监管事项的配套和附属设施。 -/
def associatedFacilitiesWithinScope
    (specializedDepartment assignedUnit sectorUnit relevantFacility : Bool) : Bool :=
  if specializedDepartment then assignedUnit else sectorUnit && relevantFacility

theorem associatedFacilitiesWithinScope_iff
    (specializedDepartment assignedUnit sectorUnit relevantFacility : Bool) :
    associatedFacilitiesWithinScope specializedDepartment assignedUnit sectorUnit relevantFacility = true ↔
      (specializedDepartment = true ∧ assignedUnit = true) ∨
        (specializedDepartment = false ∧ sectorUnit = true ∧ relevantFacility = true) := by
  cases specializedDepartment <;> simp [associatedFacilitiesWithinScope, Bool.and_eq_true]

example : associatedFacilitiesWithinScope true true false false = true := by decide
example : associatedFacilitiesWithinScope false false true true = true := by decide
example : associatedFacilitiesWithinScope false true true false = false := by decide
```

</details>

> 第八条　危险化学品单位是危险化学品安全生产的责任主体。
> 危险化学品单位的主要负责人是本单位危险化学品安全生产第一责任人，对危险化学品安全生产工作负全面领导责任；分管安全生产的负责人对危险化学品安全生产工作负综合管理领导责任；其他负责人对分管范围内的危险化学品安全生产工作负直接领导责任。

[第 8 条 · 领导职责 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领导职责。主要负责人负全面领导责任，分管安全生产的负责人负综合管理领导责任，其他负责人负分管范围内的直接领导责任。 -/
def leadershipResponsibilities (headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility : Bool) : Bool :=
  headHasOverallResponsibility && safetyLeadHasManagementResponsibility && otherLeadsHaveDirectResponsibility

theorem leadershipResponsibilities_iff (headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility : Bool) :
    leadershipResponsibilities headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility = true ↔ headHasOverallResponsibility = true ∧ safetyLeadHasManagementResponsibility = true ∧ otherLeadsHaveDirectResponsibility = true := by
  simp [leadershipResponsibilities, Bool.and_eq_true, and_assoc]

example : leadershipResponsibilities true true true = true := by decide
example : leadershipResponsibilities true true false = false := by decide
```

</details>

> 第九条　鼓励危险化学品单位按照新的国家标准或者行业标准更新、改造涉及危险化学品的工艺、技术、设备、设施。
> 对在危险化学品安全管理工作中取得显著成绩的单位和个人给予奖励。

[第 9 条 · 安全管理奖励 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L246)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全管理奖励。安全管理工作中成绩显著的单位或个人获得奖励。 -/
def earnsManagementAward (unitOrIndividual notableSafetyManagementAchievement : Bool) : Bool :=
  unitOrIndividual && notableSafetyManagementAchievement

theorem earnsManagementAward_requires_unitOrIndividual (notableSafetyManagementAchievement : Bool) : earnsManagementAward false notableSafetyManagementAchievement = false := by
  rfl

example : earnsManagementAward true true = true := by decide
example : earnsManagementAward false true = false := by decide
```

</details>

> 第十条　新闻、出版、广播、电视、报刊、网络等单位应当开展危险化学品安全生产公益性宣传教育。

[第 10 条 · 公益性宣传教育 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性宣传教育。新闻、出版、广播、电视、报刊、网络等单位应当开展公益性宣传教育。 -/
def publicInterestEducation (educates servesPublicInterest : Bool) : Bool :=
  educates && servesPublicInterest

theorem publicInterestEducation_iff (educates servesPublicInterest : Bool) :
    publicInterestEducation educates servesPublicInterest = true ↔ educates = true ∧ servesPublicInterest = true := by
  simp [publicInterestEducation, Bool.and_eq_true]

example : publicInterestEducation true true = true := by decide
example : publicInterestEducation true false = false := by decide
```

</details>

> 第十二条　新建、扩建危险化学品生产建设项目应当进入化工园区，电解制氢等可再生能源类和为其他行业配套的危险化学品建设项目除外。

[第 12 条 · 园区准入及法定例外 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区准入及法定例外。新建或扩建生产建设项目原则上入园，本条列明的例外排除该要求。 -/
def mustEnterIndustrialPark (newOrExpandedProductionProject outsideStatutoryExceptions : Bool) : Bool :=
  newOrExpandedProductionProject && outsideStatutoryExceptions

theorem mustEnterIndustrialPark_requires_newOrExpandedProductionProject (outsideStatutoryExceptions : Bool) : mustEnterIndustrialPark false outsideStatutoryExceptions = false := by
  rfl

example : mustEnterIndustrialPark true true = true := by decide
example : mustEnterIndustrialPark false true = false := by decide
```

</details>

> 第十三条　市人民政府应急管理部门会同工业和信息化、发展改革、自然资源、交通运输、生态环境、市场监督管理等有关部门和公安机关编制本行政区域内危险化学品禁止、限制和控制目录，经市人民政府批准后向社会公布。
> 化工园区应当制定符合园区产业定位，适应区域特点、地方实际的危险化学品禁止、限制和控制目录。

[第 13 条 · 市级目录公布程序 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L275)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级目录公布程序。市应急管理部门会同有关部门编制目录，市政府批准后向社会公布。 -/
def mayPublishCityDirectory (jointlyPreparedByCityDepartments approvedByCityGovernment : Bool) : Bool :=
  jointlyPreparedByCityDepartments && approvedByCityGovernment

theorem mayPublishCityDirectory_requires_jointlyPreparedByCityDepartments (approvedByCityGovernment : Bool) : mayPublishCityDirectory false approvedByCityGovernment = false := by
  rfl

example : mayPublishCityDirectory true true = true := by decide
example : mayPublishCityDirectory false true = false := by decide
```

</details>

> 第十六条　危险化学品单位应当将安全风险分级管控和隐患排查治理双重预防机制融入安全生产标准化机制，定期评估管理体系运行情况：
> （一）落实全过程安全风险管理制度，对装置工艺开发、规划设计、装置开车与停车、生产运行、检修与维修、变更、废弃处置、应急管理等全生命周期和作业过程实施安全风险管理；
> （二）落实安全风险分级管控制度，选择适用的危害辨识和风险评估方法，对辨识出的危害进行风险分级，制定管控措施；
> （三）落实安全风险隐患排查治理制度，定期检查安全风险管控情况，排查治理生产安全事故隐患；
> （四）落实生产安全事故隐患治理报送制度，对排查出的重大事故隐患应当立即向负有危险化学品安全监督管理职责的部门报告，并按要求报送重大事故隐患产生原因、危害程度、风险评估结果和治理方案。

[第 16 条 · 重大事故隐患报告 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L290)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事故隐患报告。排查出重大事故隐患时立即向主管部门报告。 -/
def requiresImmediateHazardReporting (isRegulatedEntity identifiedMajorIncidentHazard : Bool) : Bool :=
  isRegulatedEntity && identifiedMajorIncidentHazard

theorem requiresImmediateHazardReporting_requires_isRegulatedEntity (identifiedMajorIncidentHazard : Bool) : requiresImmediateHazardReporting false identifiedMajorIncidentHazard = false := by
  rfl

example : requiresImmediateHazardReporting true true = true := by decide
example : requiresImmediateHazardReporting false true = false := by decide
```

</details>

> 第二十条　危险化学品生产、储存单位应当设置符合国家标准、行业标准规定的自动化仪表系统，实现自动控制和安全控制。

[第 20 条 · 自动化仪表制度适用主体 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L308)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自动化仪表制度适用主体。生产或储存单位负有符合国家标准、行业标准的仪表系统设置义务。 -/
def owesStandardsCompliantSystem (isProducer isStorageEntity : Bool) : Bool :=
  isProducer || isStorageEntity

theorem owesStandardsCompliantSystem_follows_from_isProducer (isStorageEntity : Bool) : owesStandardsCompliantSystem true isStorageEntity = true := by
  rfl

example : owesStandardsCompliantSystem true false = true := by decide
example : owesStandardsCompliantSystem false false = false := by decide
```

</details>

> 第二十三条　危险化学品单位应当制定生产运行阶段的装置开停车、非计划检维修、操作参数异常、非正常操作或者设备设施故障以及其他存在能量意外释放风险情况等异常工况的处置程序，岗位操作人员应当经过异常工况识别与处置能力培训、异常工况处置演练，建立完善岗位操作人员紧急停车、人员撤离等授权机制。

[第 23 条 · 岗位培训和演练义务 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L322)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岗位培训和演练义务。相关单位的岗位操作人员应接受异常工况能力培训和处置演练。 -/
def requiresOperatorTrainingAndDrill (isRegulatedEntity isPostOperator : Bool) : Bool :=
  isRegulatedEntity && isPostOperator

theorem requiresOperatorTrainingAndDrill_requires_isRegulatedEntity (isPostOperator : Bool) : requiresOperatorTrainingAndDrill false isPostOperator = false := by
  rfl

example : requiresOperatorTrainingAndDrill true true = true := by decide
example : requiresOperatorTrainingAndDrill false true = false := by decide
```

</details>

> 第二十四条　危险化学品单位应当加强设备设施管理：
> （一）建立设备完好性管理制度，明确设备设计、采购、安装、运行维护、检验和测试、预防性维护、缺陷管理、泄漏管理、数据库管理等要求；
> （二）建立设备设施检修维修规程、巡回检查制度和预防性维护管理程序，对设备设施缺陷的辨识、分析、报告、处理进行管理，对泄漏检测、报告、处理、消除实施管理；
> （三）建立设备设施数据库，将设备全生命周期管理的相关文件、档案、信息、数据等纳入数据库集中管理。

[第 24 条 · 设备档案集中管理 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L336)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设备档案集中管理。相关单位应建立设备设施数据库并集中管理全生命周期相关档案。 -/
def satisfiesEquipmentRecordsDuty (hasEquipmentDatabase centralizesLifecycleRecords : Bool) : Bool :=
  hasEquipmentDatabase && centralizesLifecycleRecords

theorem satisfiesEquipmentRecordsDuty_requires_hasEquipmentDatabase (centralizesLifecycleRecords : Bool) : satisfiesEquipmentRecordsDuty false centralizesLifecycleRecords = false := by
  rfl

example : satisfiesEquipmentRecordsDuty true true = true := by decide
example : satisfiesEquipmentRecordsDuty false true = false := by decide
```

</details>

> 第二十五条　危险化学品生产、储存单位应当采取下列措施，防止危险化学品泄漏：
> （一）定期对生产、储存危险化学品的易泄漏部位进行检测，岗位操作人员巡检、排查，及时维修或者更换存在安全隐患的设备；
> （二）对维修或者更换后的设备进行防泄漏检验；
> （三）可能发生严重泄漏的设备应当安装能及时切断泄漏源的防护装置；
> （四）不得在毒性程度极度危害介质的设备、管线上带压作业；
> （五）不得在易燃易爆、高压蒸汽等管线上进行带压密封和带压开孔作业。

[第 25 条 · 检验义务触发条件 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L353)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验义务触发条件。生产、储存单位维修或更换设备后须进行防泄漏检验。 -/
def requiresPostWorkInspection (isProducerOrStorageEntity equipmentRepairedOrReplaced : Bool) : Bool :=
  isProducerOrStorageEntity && equipmentRepairedOrReplaced

theorem requiresPostWorkInspection_requires_isProducerOrStorageEntity (equipmentRepairedOrReplaced : Bool) : requiresPostWorkInspection false equipmentRepairedOrReplaced = false := by
  rfl

example : requiresPostWorkInspection true true = true := by decide
example : requiresPostWorkInspection false true = false := by decide
```

</details>

> 第二十六条　涉及重点监管的危险化学品、重点监管的危险化工工艺、危险化学品重大危险源的危险化学品单位应当设置控制、报警、联锁安全仪表系统：
> （一）根据安全仪表系统功能性和完整性要求，按照安全技术文件设计和实现安全仪表功能，制定安装调试和联合确认计划、维护计划和规程；
> （二）制定过程报警管理制度，加强基本过程控制系统的维护和管理，保证自动控制的投用率，设计和设置有毒有害与可燃气体检测报警系统。

[第 26 条 · 安全仪表设置义务适用类别 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L372)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全仪表设置义务适用类别。涉及三类重点监管对象中任一类的单位承担设置义务。 -/
def subjectToSystemRequirement (priorityRegulatedSubstance priorityRegulatedProcess majorHazardSource : Bool) : Bool :=
  priorityRegulatedSubstance || priorityRegulatedProcess || majorHazardSource

theorem subjectToSystemRequirement_follows_from_priorityRegulatedSubstance (priorityRegulatedProcess majorHazardSource : Bool) : subjectToSystemRequirement true priorityRegulatedProcess majorHazardSource = true := by
  rfl

example : subjectToSystemRequirement true false false = true := by decide
example : subjectToSystemRequirement false false false = false := by decide
```

</details>

> 第二十八条　危险化学品单位应当建立承包商安全管理制度：
> （一）实施承包商资质管理，明确承包商安全管理部门、承包商管理流程、承包商选择、安全协议、入厂（场）管理、教育培训、开工准备、施工安全、考核评价等要求；
> （二）将承包商纳入本单位安全管理，强化作业现场和作业活动安全监督检查；
> （三）未对检维修人员进行安全告知、技术交底，未经培训或者培训不合格的，禁止检维修作业；
> （四）建立危险化学品单位负责人对承包商的包保责任制，签订责任状，考核包保责任落实情况并强化履职考核。

[第 28 条 · 承包检维修准入 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L388)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包检维修准入。安全告知、技术交底和培训合格均为本条准入条件。 -/
def meetsContractorEntryConditions (safetyNotice technicalBriefing trained passed : Bool) : Bool :=
  safetyNotice && technicalBriefing && trained && passed

theorem meetsContractorEntryConditions_requires_safetyNotice (technicalBriefing trained passed : Bool) : meetsContractorEntryConditions false technicalBriefing trained passed = false := by
  rfl

example : meetsContractorEntryConditions true true true true = true := by decide
example : meetsContractorEntryConditions true true true false = false := by decide
```

</details>

> 第三十条　危险化学品单位生产、采购的危险特性尚未确定的化学品，应当将其样品送至有关鉴定机构进行物理危险性、毒性和环境危害性鉴定。经鉴定属于危险化学品的，应当采取以下措施：
> （一）将鉴定结果报送危险化学品登记机构和属地负有危险化学品安全监督管理职责的部门；
> （二）按照危险化学品安全管理的法律、法规和国家标准、行业标准的规定管理该化学品。

[第 30 条 · 鉴定结果双重报送 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L406)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定结果双重报送。鉴定属于危险化学品的，结果报送登记机构和属地主管部门。 -/
def completesDeterminationReporting (reportedToRegistry reportedToLocalRegulator : Bool) : Bool :=
  reportedToRegistry && reportedToLocalRegulator

theorem completesDeterminationReporting_requires_reportedToRegistry (reportedToLocalRegulator : Bool) : completesDeterminationReporting false reportedToLocalRegulator = false := by
  rfl

example : completesDeterminationReporting true true = true := by decide
example : completesDeterminationReporting false true = false := by decide
```

</details>

> 第三十一条　危险化学品应当储存在专用仓库、专用场地或者专用储存室，并按照国家标准、行业标准规定的储存方法、储存数量和安全距离，实行分类、分隔储存。
> 危险化学品专用仓库、专用场地或者专用储存室应当符合法律、法规和国家标准、行业标准的安全、消防要求，设置明显标志，专人管理。危险化学品出入库应当核查登记，并定期检查核对。
> 剧毒化学品应当在专用仓库、专用场地或者专用储存室内单独存放，严格执行双人领取、双人使用、双人双锁、双人保管、双账本管理制度。
> 大型油气存储基地应当配备气体检测、紧急切断、视频监控、雷电预警等系统和安全风险智能化管控平台。中小油气储存单位应当配备气体检测、紧急切断和视频监控系统。

[第 31 条 · 出入库登记及定期核对 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L422)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出入库登记及定期核对。出入库应核查登记并定期检查核对。 -/
def satisfiesInventoryRecordDuty (checksAndRegistersMovements reconcilesPeriodically : Bool) : Bool :=
  checksAndRegistersMovements && reconcilesPeriodically

theorem satisfiesInventoryRecordDuty_requires_checksAndRegistersMovements (reconcilesPeriodically : Bool) : satisfiesInventoryRecordDuty false reconcilesPeriodically = false := by
  rfl

example : satisfiesInventoryRecordDuty true true = true := by decide
example : satisfiesInventoryRecordDuty false true = false := by decide
```

</details>

> 第三十二条　任何单位和个人不得向未经依法许可从事危险化学品生产、经营活动的企业采购危险化学品，不得经营无化学品安全技术说明书和化学品安全标签的危险化学品，不得擅自更改化学品安全技术说明书和化学品安全标签。

[第 32 条 · 许可采购及经营文件 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L439)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可采购及经营文件。采购须从依法获许可的生产经营企业进行，经营须具安全技术说明书和安全标签，禁止擅改该等文件。 -/
def meetsSourcingAndDocumentRules (licensedSupplier safetyDataSheet safetyLabel unauthorizedEdit : Bool) : Bool :=
  licensedSupplier && safetyDataSheet && safetyLabel && !unauthorizedEdit

theorem meetsSourcingAndDocumentRules_on_satisfied_conditions : meetsSourcingAndDocumentRules true true true false = true := by decide

example : meetsSourcingAndDocumentRules true true true false = true := by decide
example : meetsSourcingAndDocumentRules true true true true = false := by decide
```

</details>

> 第三十三条　危险化学品运输应当执行法律、法规有关危险货物运输的规定和国家标准、行业标准。
> 危险化学品运输单位应当依法取得危险货物运输许可资质，驾驶人员、装卸管理人员和押运人员应当经交通运输主管部门考试合格，并取得从业资格。

[第 33 条 · 运输单位和指定人员资质 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L452)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输单位和指定人员资质。运输单位取得运输资质，驾驶、装卸管理和押运人员经考试合格并取得从业资格。 -/
def meetsTransportQualificationRules (licensedCarrier designatedPersonnelPassedExam designatedPersonnelQualified : Bool) : Bool :=
  licensedCarrier && designatedPersonnelPassedExam && designatedPersonnelQualified

theorem meetsTransportQualificationRules_requires_licensedCarrier (designatedPersonnelPassedExam designatedPersonnelQualified : Bool) : meetsTransportQualificationRules false designatedPersonnelPassedExam designatedPersonnelQualified = false := by
  rfl

example : meetsTransportQualificationRules true true true = true := by decide
example : meetsTransportQualificationRules false true true = false := by decide
```

</details>

> 第三十五条　危险化学品生产、储存单位转产、停产、停业的，应当制定处置方案，妥善处置生产装置、储存设施以及库存的危险化学品，不得倾倒、丢弃和随意堆放。处置方案应当报所在地旗区人民政府应急管理、工业和信息化、生态环境等有关部门和公安机关备案。
> 危险化学品生产装置、储存设施的拆除，应当由具有相应资质的施工单位承担。

[第 35 条 · 处置方案备案与拆除资质 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L467)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处置方案备案与拆除资质。转产、停产、停业单位制定处置方案并向列明属地机关备案，拆除由有资质者承担。 -/
def meetsClosureAdministrationRules (preparedDisposalPlan filedWithLocalAuthorities qualifiedDemolitionProviderWhereApplicable : Bool) : Bool :=
  preparedDisposalPlan && filedWithLocalAuthorities && qualifiedDemolitionProviderWhereApplicable

theorem meetsClosureAdministrationRules_requires_preparedDisposalPlan (filedWithLocalAuthorities qualifiedDemolitionProviderWhereApplicable : Bool) : meetsClosureAdministrationRules false filedWithLocalAuthorities qualifiedDemolitionProviderWhereApplicable = false := by
  rfl

example : meetsClosureAdministrationRules true true true = true := by decide
example : meetsClosureAdministrationRules false true true = false := by decide
```

</details>

> 第三十六条　废弃危险化学品的处置，依照有关环境保护的法律、行政法规和国家有关规定执行，依法进行无害化处理或者交由具有相关资质的危险废物利用处置单位处置，不得擅自倾倒、丢弃和随意堆放。
> 从事废弃危险化学品收集、储存、利用、处置活动的单位应当建立安全管理规章制度，设置安全管理机构并配备专职安全管理人员，采取可靠的安全措施。

[第 36 条 · 从业单位的组织管理 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L482)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业单位的组织管理。相关从业单位建立安全管理规章制度、设置安全管理机构并配备专职人员。 -/
def meetsWasteEntityGovernance (hasSafetyRules hasSafetyManagementBody hasFullTimeSafetyStaff : Bool) : Bool :=
  hasSafetyRules && hasSafetyManagementBody && hasFullTimeSafetyStaff

theorem meetsWasteEntityGovernance_requires_hasSafetyRules (hasSafetyManagementBody hasFullTimeSafetyStaff : Bool) : meetsWasteEntityGovernance false hasSafetyManagementBody hasFullTimeSafetyStaff = false := by
  rfl

example : meetsWasteEntityGovernance true true true = true := by decide
example : meetsWasteEntityGovernance false true true = false := by decide
```

</details>

> 第三十九条　危险化学品单位应当开展安全风险评估和应急资源普查，针对可能发生的事故特点和危害，制定危险化学品事故应急救援预案、处置方案和应急处置卡，应急救援预案应当与所在地人民政府、所在化工园区的应急救援预案相衔接。
> 危险化学品单位应当制定应急救援预案演练计划，每年至少组织一次综合应急救援预案演练或者危险化学品专项应急救援预案演练，每半年至少组织一次现场处置方案演练。危险化学品单位应当开展应急演练评估。

[第 39 条 · 演练周期和评估 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L497)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 演练周期和评估。每年至少一次综合或专项演练，每半年至少一次现场处置方案演练并开展评估。 -/
def meetsDrillIntervals (general special firstHalf secondHalf : Nat) (evaluated : Bool) : Bool :=
  decide (1 ≤ general + special ∧ 1 ≤ firstHalf ∧ 1 ≤ secondHalf) && evaluated

theorem annual_comprehensive_drill_suffices_with_other_requirements :
    meetsDrillIntervals 1 0 1 1 true = true := by decide

example : meetsDrillIntervals 0 1 1 1 true = true := by decide
example : meetsDrillIntervals 1 0 2 0 true = false := by decide
```

</details>

> 第四十三条　市、旗区人民政府应当支持并督促负有危险化学品安全监督管理职责的部门依法履行职责，建立危险化学品安全管理部门联席会议制度，及时协调、解决危险化学品安全管理的重大问题。

[第 43 条 · 政府协调和督促 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府协调和督促。市、旗区人民政府支持并督促有关部门依法履职，建立部门联席会议制度，及时协调解决重大问题。 -/
def oversightCoordination (supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly : Bool) : Bool :=
  supportsDepartments && urgesLawfulPerformance && establishesJointMeetings && coordinatesMajorIssuesPromptly

theorem oversightCoordination_iff (supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly : Bool) :
    oversightCoordination supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly = true ↔ supportsDepartments = true ∧ urgesLawfulPerformance = true ∧ establishesJointMeetings = true ∧ coordinatesMajorIssuesPromptly = true := by
  simp [oversightCoordination, Bool.and_eq_true, and_assoc]

example : oversightCoordination true true true true = true := by decide
example : oversightCoordination true true true false = false := by decide
```

</details>

> 第四十四条　市、旗区人民政府应当完善安全生产约谈制度，对本行政区域内发生较大以上危险化学品生产安全事故或者危险化学品安全生产工作不力的本级人民政府有关部门、下级人民政府以及有关生产经营单位主要负责人进行约谈。

[第 44 条 · 约谈触发条件 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 约谈触发条件。本行政区域内发生较大以上事故或相关安全生产工作不力时，市、旗区人民政府应对规定范围内的主要负责人进行约谈。 -/
def administrativeInterview (withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance : Bool) : Bool :=
  withinJurisdiction && coveredPrincipal && (qualifyingIncident || weakPerformance)

theorem administrativeInterview_iff (withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance : Bool) :
    administrativeInterview withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance = true ↔
      withinJurisdiction = true ∧ coveredPrincipal = true ∧
        (qualifyingIncident = true ∨ weakPerformance = true) := by
  simp [administrativeInterview, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : administrativeInterview true true false true = true := by decide
example : administrativeInterview true true true false = true := by decide
example : administrativeInterview false true true true = false := by decide
example : administrativeInterview true true false false = false := by decide
```

</details>

> 第四十五条　市、旗区人民政府及其负有危险化学品监督管理职责的部门应当加强危险化学品信息监管，对生产、储存、使用、经营、运输、废弃处置等环节进行全过程信息化管理和监控，实现互联互通、信息共享。
> 危险化学品单位、化工园区所在经济技术开发区（园区）应当加强危险化学品信息化建设，建立重大危险源安全监测预警系统，实现信息化安全监测、监控和预警，并与有关部门实现互联互通。

[第 45 条 · 监管主体信息互通 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L512)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管主体信息互通。市、旗区政府及主管部门实施各环节信息化管理，实现互联互通和信息共享。 -/
def meetsAuthorityInformationDuty (lifecycleInformationManagement interconnected informationShared : Bool) : Bool :=
  lifecycleInformationManagement && interconnected && informationShared

theorem meetsAuthorityInformationDuty_requires_lifecycleInformationManagement (interconnected informationShared : Bool) : meetsAuthorityInformationDuty false interconnected informationShared = false := by
  rfl

example : meetsAuthorityInformationDuty true true true = true := by decide
example : meetsAuthorityInformationDuty false true true = false := by decide
```

</details>

> 第四十六条　有关负有危险化学品安全监督管理职责的部门依照职责分工实施监督管理：
> （一）危险化学品生产、储存企业厂区内装卸危险化学品的安全管理由应急管理部门监督管理；运输企业装卸危险化学品的安全管理由交通运输部门监督管理；
> （二）按照国家、自治区有关规定，本市行政区域内合建的加油加气站建设项目的安全条件审查、安全设施设计审查、经营许可证颁发及其监督管理的具体办法，由市应急管理部门会同住房和城乡建设主管部门制定，报市人民政府批准后实施；
> （三）电解制氢等可再生能源项目由能源主管部门会同有关部门负责安全监管；
> （四）危险化学品生产、储存、经营和运输单位以外的其他单位储存危险化学品构成重大危险源的安全管理，由负有危险化学品监督管理职责的部门依据重大危险源管理有关规定实施监督管理；
> （五）涉及危险化学品生产、储存、使用的中试项目，由科研机构、技术研发机构的主管部门依据国家、自治区的有关规定实施监督管理。

[第 46 条 · 合建加油加气站具体办法审批程序 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L527)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合建加油加气站具体办法审批程序。市应急管理部门会同住建主管部门制定，报市人民政府批准后实施。 -/
def mayImplementJointStationRules (jointlyDraftedByEmergencyAndHousing approvedByCityGovernment : Bool) : Bool :=
  jointlyDraftedByEmergencyAndHousing && approvedByCityGovernment

theorem mayImplementJointStationRules_requires_jointlyDraftedByEmergencyAndHousing (approvedByCityGovernment : Bool) : mayImplementJointStationRules false approvedByCityGovernment = false := by
  rfl

example : mayImplementJointStationRules true true = true := by decide
example : mayImplementJointStationRules false true = false := by decide
```

</details>

> 第五十条　市人民政府应急管理、教育体育、工业和信息化、人力资源和社会保障等部门应当建立满足本市危险化学品安全生产需要的人才培养机制。

[第 50 条 · 人才培养部门 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才培养部门。市人民政府应急管理、教育体育、工业和信息化、人力资源和社会保障等部门应当建立人才培养机制。 -/
inductive TrainingDepartment where
  | emergencyManagement | educationAndSports | industryAndIT | humanResourcesAndSocialSecurity | other
  deriving DecidableEq

def explicitlyNamedForTraining : TrainingDepartment → Bool
  | .emergencyManagement | .educationAndSports | .industryAndIT | .humanResourcesAndSocialSecurity => true
  | .other => false

theorem namedTrainingDepartments (department : TrainingDepartment) :
    explicitlyNamedForTraining department = true ↔ department ≠ .other := by
  cases department <;> decide

example : explicitlyNamedForTraining .educationAndSports = true := by decide
example : explicitlyNamedForTraining .other = false := by decide
```

</details>

> 第五十一条　负有危险化学品安全监督管理职责的部门应当建立危险化学品违法行为举报奖励制度，公开举报电话、通信地址或者电子邮箱，接受社会公众的举报和监督，举报属实的应当给予奖励。
> 任何单位或者个人发现违法行为，有权向负有危险化学品安全监督管理职责的部门举报。

[第 51 条 · 举报渠道公开与属实举报奖励 · 查看 Lean 形式化](鄂尔多斯市危险化学品安全管理条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报渠道公开与属实举报奖励。负有监督管理职责的部门公开至少一种列明的联系渠道，并奖励属实的举报。 -/
def publicReportChannel (phone address email : Bool) : Bool :=
  phone || address || email

def reportRewardRequired (responsibleDepartment substantiatedReport : Bool) : Bool :=
  responsibleDepartment && substantiatedReport

theorem reportReward_iff (responsibleDepartment substantiatedReport : Bool) :
    reportRewardRequired responsibleDepartment substantiatedReport = true ↔
      responsibleDepartment = true ∧ substantiatedReport = true := by
  simp [reportRewardRequired, Bool.and_eq_true]

example : publicReportChannel false false true = true := by decide
example : publicReportChannel false false false = false := by decide
example : reportRewardRequired true true = true := by decide
example : reportRewardRequired true false = false := by decide
```

</details>

### [鄂尔多斯市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6)

索引公布日 2025-10-17，施行日 2025-10-17。

> 第十七条　规划区内生产绿地总面积应当不低于建成区总面积的百分之二。

[第 17 条 · 规划区生产绿地 · 查看 Lean 形式化](鄂尔多斯市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区生产绿地。生产绿地总面积至少为建成区总面积的百分之二。 -/
def productionGreenAreaComplies (green built : Nat) : Prop :=
  2 * built ≤ 100 * green

theorem productionGreenAreaMonotone {small large built : Nat}
    (h : productionGreenAreaComplies small built) (hArea : small ≤ large) :
    productionGreenAreaComplies large built :=
  Nat.le_trans h (Nat.mul_le_mul_left 100 hArea)

example : productionGreenAreaComplies 2 100 := by
  unfold productionGreenAreaComplies
  decide

example : ¬ productionGreenAreaComplies 1 100 := by
  unfold productionGreenAreaComplies
  decide
```

</details>

> 第三十五条　违反本条例第二十条第三款规定，城市园林绿化工程未在主体工程竣工后的第一个绿化季节内完成的，责令限期改正，处绿化工程造价百分之五以上百分之十以下的罚款。

[第 35 条 · 逾期完成的绿化工程 · 查看 Lean 形式化](鄂尔多斯市城市园林绿化条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期完成的绿化工程。违反所引条款且逾期的，责令限期改正并处工程造价百分之五至百分之十的罚款。 -/
def landscapingRemedyComplies
    (violation late correctionOrdered : Bool) (cost fine : Nat) : Prop :=
  violation = true ∧ late = true ∧ correctionOrdered = true ∧
    5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost

theorem landscapingFineBounds {violation late correctionOrdered : Bool} {cost fine : Nat}
    (h : landscapingRemedyComplies violation late correctionOrdered cost fine) :
    5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost :=
  h.2.2.2

example : landscapingRemedyComplies true true true 100 10 := by
  unfold landscapingRemedyComplies
  decide

example : ¬ landscapingRemedyComplies true true true 100 11 := by
  unfold landscapingRemedyComplies
  decide
```

</details>

### [鄂尔多斯市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十二条　对未完成年度大气污染物排放总量控制指标或者未完成生态环境质量目标的旗区，依法暂停审批该旗区新增重点大气污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。

[第 12 条 · 环评审批暂停 · 查看 Lean 形式化](鄂尔多斯市大气污染防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环评审批暂停。旗区未完成年度控排指标或生态环境质量目标时，依法暂停审批该旗区新增重点排放总量项目的环评书或表。 -/
def suspendsImpactAssessmentApproval (missedAnnualCap missedQualityTarget inAffectedDistrict addsKeyEmissions isImpactReportOrForm : Bool) : Bool :=
  (missedAnnualCap || missedQualityTarget) && inAffectedDistrict && addsKeyEmissions && isImpactReportOrForm

theorem suspendsImpactAssessmentApproval_on_satisfied_conditions : suspendsImpactAssessmentApproval false true true true true = true := by decide

example : suspendsImpactAssessmentApproval false true true true true = true := by decide
example : suspendsImpactAssessmentApproval true false true false true = false := by decide
```

</details>

> 第十三条　市人民政府生态环境主管部门在收到建设项目生态环境影响报告书后，除国家规定不予公开的情形外，应当全文公开；发现建设项目未充分征求公众意见的，应当责成建设单位征求公众意见。

[第 13 条 · 报告书公开与公众意见 · 查看 Lean 形式化](鄂尔多斯市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告书公开与公众意见。收到报告书后分别判断公开例外和征求意见是否充分 -/
def discloseReport (received withheld : Bool) : Bool :=
  received && !withheld

def orderConsultation (received foundInsufficient : Bool) : Bool :=
  received && foundInsufficient

theorem exceptionDoesNotRemoveConsultationOrder (withheld : Bool) :
    orderConsultation true true = true ∧ discloseReport true withheld = !withheld := by
  cases withheld <;> decide

example : discloseReport true false = true := by decide
example : discloseReport true true = false := by decide
example : orderConsultation true false = false := by decide
example : orderConsultation true true = true := by decide
```

</details>

> 第四十六条　市、旗区人民政府应当采取下列措施加强散煤污染治理：
> （一）推广使用太阳能、风能、电能、生物能、天然气等清洁能源；
> （二）推广使用洁净型煤、优质煤炭，限制销售、使用高灰分、高硫分散煤；
> （三）推广使用清洁燃烧炉具，淘汰低效直燃式高污染炉具；
> （四）法律、法规规定的其他措施。

[第 46 条 · 散煤销售和使用限制 · 查看 Lean 形式化](鄂尔多斯市大气污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散煤销售和使用限制。市、旗区人民政府对高灰分或高硫分散煤限制销售和使用 -/
def restrictSaleAndUse (looseCoal highAsh highSulfur : Bool) : Bool :=
  looseCoal && (highAsh || highSulfur)

theorem eitherPollutionAttributeRequiresRestriction (ash sulfur : Bool) :
    restrictSaleAndUse true ash sulfur = true ↔ ash = true ∨ sulfur = true := by
  cases ash <;> cases sulfur <;> decide

example : restrictSaleAndUse true false true = true := by decide
example : restrictSaleAndUse true false false = false := by decide
example : restrictSaleAndUse false true true = false := by decide
```

</details>

> 第五十一条　本市与呼和浩特市、包头市、乌兰察布市共同推动呼包鄂乌区域大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动大气污染防治技术成果共享，加强技术交流和联合培训，提高区域大气污染防治水平。

[第 51 条 · 区域科研协作 · 查看 Lean 形式化](鄂尔多斯市大气污染防治条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域科研协作。鄂尔多斯与呼和浩特、包头、乌兰察布推动联合研究、成果共享、技术交流和联合培训。 -/
def meetsRegionalResearchCooperation (jointResearch resultsSharing technicalExchange jointTraining : Bool) : Bool :=
  jointResearch && resultsSharing && technicalExchange && jointTraining

theorem meetsRegionalResearchCooperation_requires_jointResearch (resultsSharing technicalExchange jointTraining : Bool) : meetsRegionalResearchCooperation false resultsSharing technicalExchange jointTraining = false := by
  rfl

example : meetsRegionalResearchCooperation true true true true = true := by decide
example : meetsRegionalResearchCooperation false true true true = false := by decide
```

</details>

### [鄂尔多斯市天然气开发生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十一条　天然气井测试放喷、井场选点应当综合考虑气候、风向、安全、噪声影响等因素，远离住户。

[第 11 条 · 测试放喷和井场选点的环境考量 · 查看 Lean 形式化](鄂尔多斯市天然气开发生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 测试放喷和井场选点的环境考量。记录条文明确列举的四项考量和远离住户要求。 -/
def passesListedSitingChecks (climate wind safety noise awayFromHouseholds : Bool) : Bool :=
  climate && wind && safety && noise && awayFromHouseholds

theorem fails_when_not_away_from_households (climate wind safety noise : Bool) :
    passesListedSitingChecks climate wind safety noise false = false := by
  simp [passesListedSitingChecks]

example : passesListedSitingChecks true true true true true = true := by decide
example : passesListedSitingChecks true false true true true = false := by decide
```

</details>

### [鄂尔多斯市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa)

索引公布日 2025-08-11，施行日 2025-10-01。

> 第五条　市、旗区人民政府应急管理部门对本行政区域内的居民住宅区消防安全工作实施监督管理，并由本级人民政府消防救援机构负责实施。
> 公安、住房和城乡建设、自然资源、教育体育、市场监督管理、城市综合执法、民政等部门应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，依据各自职责做好居民住宅区消防安全管理工作。

[第 5 条 · 市、旗区居民住宅区消防安全行政监督 · 查看 Lean 形式化](鄂尔多斯市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗区居民住宅区消防安全行政监督。本行政区域由本级应急管理部门实施监督管理，由本级消防救援机构负责实施。 -/
def administrativeRoles (withinJurisdiction : Bool) : Option (String × String) :=
  if withinJurisdiction then some ("应急管理部门", "本级消防救援机构")
  else none

theorem jurisdictionRequired (withinJurisdiction : Bool) :
    administrativeRoles withinJurisdiction = none ↔ withinJurisdiction = false := by
  cases withinJurisdiction <;> simp [administrativeRoles]

example : administrativeRoles true = some ("应急管理部门", "本级消防救援机构") := rfl
example : administrativeRoles false = none := rfl
```

</details>

> 第十六条　业主大会、业主委员会应当履行下列消防安全职责：
> （一）引导、督促业主、物业使用人履行消防安全义务；
> （二）监督物业服务人履行消防安全职责；
> （三）配合嘎查、村（居）民委员会开展消防安全工作；
> （四）依法使用业主共有部分的经营收益、申请专项维修资金以及筹集维修资金，用于共用消防设施、器材的维修、更新和改造；
> （五）法律、法规规定的其他消防安全职责。

[第 16 条 · 业主大会、业主委员会的资金管理职责 · 查看 Lean 形式化](鄂尔多斯市居民住宅区消防安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会、业主委员会的资金管理职责。依法使用共有部分经营收益、申请专项维修资金以及筹集维修资金，资金用途限于本项所列的共用设施器材维修、更新或改造。 -/
inductive FundingPurpose where
  | repair | renewal | renovation | other
  deriving DecidableEq

def specifiedFundingPurpose (common : Bool) (purpose : FundingPurpose) : Bool :=
  common && (decide (purpose = .repair) || decide (purpose = .renewal) ||
    decide (purpose = .renovation))

theorem commonFacilitiesRequired (purpose : FundingPurpose) :
    specifiedFundingPurpose false purpose = false := rfl

example : specifiedFundingPurpose true .renewal = true := rfl
example : specifiedFundingPurpose true .other = false := rfl
```

</details>

### [鄂尔多斯市平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877)

索引公布日 2024-10-10，施行日 2024-12-01。

> 第十八条　本市推进政治安全体系和能力建设，维护国家政权安全、制度安全和意识形态安全，防范、制止和依法惩治各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害国家安全的违法犯罪行为，开展意识形态领域斗争，防范化解政治安全风险。

[第 18 条 · 行政目的和职责 · 查看 Lean 形式化](鄂尔多斯市平安建设条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政目的和职责。本市推进相关治理体系和能力建设，目的包括维护政权、制度、意识形态安全并防范化解风险。 -/
def politicalSafetyAdministration18 (municipalAction systemCapacity publicAuthoritySafety institutionalSafety ideologySafety riskPrevention : Bool) : Bool := municipalAction && systemCapacity && publicAuthoritySafety && institutionalSafety && ideologySafety && riskPrevention
theorem politicalSafetyAdministration18Positive : politicalSafetyAdministration18 true true true true true true = true := rfl
example : politicalSafetyAdministration18 true true true true true true = true := rfl
example : politicalSafetyAdministration18 true true true true true false = false := rfl
```

</details>

> 第十九条　学校、幼儿园、养老和儿童福利机构、医院、公园、文化娱乐场所、大型商业中心、工业园区、机场、车站、加油站、公交、铁路沿线等重点区域、重要场所的管理或者运营单位，应当按照有关法律、法规和技术标准配备安防人员和设施设备，制定突发事件应急预案，定期组织应急演练，提高风险防控能力。

[第 19 条 · 预案与定期演练义务 · 查看 Lean 形式化](鄂尔多斯市平安建设条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案与定期演练义务。重点场所的管理或运营单位应制定应急预案并定期开展演练。 -/
def venueEmergencyDuty19 (keyPlace managementUnit operatorUnit emergencyPlan regularDrill : Bool) : Bool := keyPlace && (managementUnit || operatorUnit) && emergencyPlan && regularDrill
theorem venueEmergencyDuty19Positive : venueEmergencyDuty19 true false true true true = true := rfl
example : venueEmergencyDuty19 true false true true true = true := rfl
example : venueEmergencyDuty19 true false true true false = false := rfl
```

</details>

> 第二十二条　国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、学校、家庭应当各负其责、相互配合，依法做好未成年人保护工作，建立健全家庭保护、学校保护、社会保护、网络保护、政府保护、司法保护相结合的综合保护体系，对未成年人的不良行为和严重不良行为及时进行分级预防、干预和矫治。

[第 22 条 · 保护主体及协作 · 查看 Lean 形式化](鄂尔多斯市平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护主体及协作。列举主体共同承担依法配合的未成年人保护工作 -/
inductive Participant where
  | stateOrgan | peoplesOrganization | enterpriseOrInstitution | socialOrganization
  | grassrootsAutonomousOrganization | school | family | other
  deriving DecidableEq

def listedParticipant : Participant → Bool
  | .other => false
  | _ => true

def coordinationApplies (first second : Participant) (minorProtectionWork : Bool) : Bool :=
  listedParticipant first && listedParticipant second && minorProtectionWork

theorem coordination_applies_to_listed_participants
    (first second : Participant)
    (hFirst : listedParticipant first = true)
    (hSecond : listedParticipant second = true) :
    coordinationApplies first second true = true := by
  simp [coordinationApplies, hFirst, hSecond]

example : coordinationApplies .school .family true = true := by decide
example : coordinationApplies .school .family false = false := by decide
```

</details>

> 第二十六条　市、旗区人民政府公安机关、应急管理、生态环境、市场监督管理、交通运输、工业和信息化等部门，应当依法加强对枪支弹药、民用爆炸物品、烟花爆竹、管制器具、剧毒、易制爆化学品等危险物品安全管理的监督检查工作，对相关违法行为依法及时处理。

[第 26 条 · 执法职责 · 查看 Lean 形式化](鄂尔多斯市平安建设条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法职责。市或旗区所列部门依法监督检查危险物品管理，并及时依法处理违法行为。 -/
def hazardOversightDuty26 (cityOrBannerDistrict listedDepartment coveredDangerousGoods unlawfulConduct : Bool) : Bool := cityOrBannerDistrict && listedDepartment && coveredDangerousGoods && unlawfulConduct
theorem hazardOversightDuty26Positive : hazardOversightDuty26 true true true true = true := rfl
example : hazardOversightDuty26 true true true true = true := rfl
example : hazardOversightDuty26 true false true true = false := rfl
def requiresHazardOversight26 (cityOrBannerDistrict listedDepartment coveredDangerousGoods : Bool) : Bool :=
  cityOrBannerDistrict && listedDepartment && coveredDangerousGoods
example : requiresHazardOversight26 true true true = true := rfl
example : requiresHazardOversight26 false true true = false := rfl
```

</details>

> 第四十五条　行政复议机关、监察委员会、人民法院、人民检察院、公安机关发现有关部门和单位在平安建设工作中存在突出问题或者重大风险隐患的，应当依法提出行政复议建议书、监察建议、司法建议、检察建议、公安提示函，有关部门和单位应当及时研究处理并反馈处理情况。

[第 45 条 · 接到意见后的处理及反馈 · 查看 Lean 形式化](鄂尔多斯市平安建设条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接到意见后的处理及反馈。收到依法提出的所列文书后，有关部门和单位应当及时研究处理并反馈处理情况 -/
def recommendationFollowup (issuedToRelevantBody : Bool)
    (timelyConsideredAndHandled feedbackProvided : Bool) : Bool :=
  !issuedToRelevantBody || (timelyConsideredAndHandled && feedbackProvided)

theorem written_recommendation_requires_handling_and_feedback
    (timelyConsideredAndHandled feedbackProvided : Bool) :
    recommendationFollowup true timelyConsideredAndHandled feedbackProvided = true ↔
      timelyConsideredAndHandled = true ∧ feedbackProvided = true := by
  cases timelyConsideredAndHandled <;> cases feedbackProvided <;>
    decide

example : recommendationFollowup true true true = true := by decide
example : recommendationFollowup true true false = false := by decide
```

</details>

### [鄂尔多斯市库布其沙漠毛乌素沙地治理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26)

索引公布日 2026-06-01，施行日 2026-08-01。

> 第十九条　农牧民在其承包经营的土地上进行沙漠沙地治理，可以自愿向所在旗区人民政府林业草原行政主管部门提出申请纳入国家林草生态建设项目范围，经审核符合条件的，按照有关技术要求自主建设治理项目。完成治理任务后验收合格的，纳入国家林草生态建设项目，兑付项目建设资金。

[第 19 条 · 项目纳入及资金兑付 · 查看 Lean 形式化](鄂尔多斯市库布其沙漠毛乌素沙地治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目纳入及资金兑付。在本人承包经营土地上，农牧民自愿向所在旗区申请，经审核符合条件、完成任务并验收合格后，纳入项目并兑付资金。 -/
def fundingRoute (ownContract voluntaryLocalApplication eligible completed accepted : Bool) : Bool :=
  ownContract && voluntaryLocalApplication && eligible && completed && accepted

theorem funding_requires_completion_and_acceptance (a b c completed accepted : Bool)
    (h : fundingRoute a b c completed accepted = true) :
    completed = true ∧ accepted = true := by
  cases completed <;> cases accepted <;> simp_all [fundingRoute]

example : fundingRoute true true true true true = true := by decide
example : fundingRoute true true true true false = false := by decide
```

</details>

> 第三十九条　本条例自2026年8月1日起施行。

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [鄂尔多斯市政务服务条例](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0)

索引公布日 2021-11-27，施行日 2022-03-01。

> 第二十九条　政务服务大厅应当结合实际，为申请人提供以下便利服务：
> （一）为军人、老年人、残疾人、孕妇等群体优先提供绿色通道服务；
> （二）对确实行动不便的群众或者需现场检验的审批事项，提供上门服务；
> （三）通过预约、轮休等办法，合理提供错时、延时、节假日等服务。

[第 29 条 · 第二项的上门服务 · 查看 Lean 形式化](鄂尔多斯市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的上门服务。行动不便或审批需现场检验均触发上门服务 -/
def requiresDoorstepService (limitedMobility onsiteInspection : Bool) : Bool :=
  limitedMobility || onsiteInspection

theorem onsiteInspectionTriggersVisit (limitedMobility : Bool) :
    requiresDoorstepService limitedMobility true = true := by
  cases limitedMobility <;> rfl

example : requiresDoorstepService true false = true := by decide
example : requiresDoorstepService false false = false := by decide
```

</details>

> 第三十一条　政务服务部门按照国家标准和技术规范制作的电子证照与纸质证照具有同等法律效力，使用符合国家规定的电子印章与实物印章具有同等法律效力，按照有关规范形成的电子档案与纸质档案具有同等法律效力。
> 申请人符合法定条件的电子签名与手写签名或者盖章具有同等法律效力。

[第 31 条 · 第一款的电子证照 · 查看 Lean 形式化](鄂尔多斯市政务服务条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的电子证照。政务服务部门制作的电子证照须同时符合国家标准和技术规范才满足本款规定的同等效力条件 -/
def electronicCertificateEquivalence (nationalStandards technicalSpecifications : Bool) : Bool :=
  nationalStandards && technicalSpecifications

theorem technicalSpecificationsStillRequired (technicalSpecifications : Bool) :
    electronicCertificateEquivalence true technicalSpecifications = technicalSpecifications := rfl

example : electronicCertificateEquivalence true true = true := by decide
example : electronicCertificateEquivalence true false = false := by decide
```

</details>

### [鄂尔多斯市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第十一条　维护交通秩序，文明安全出行，遵守下列规定：
> （一）驾驶机动车行经人行横道时，应当减速行驶，遇行人正在通行时，应当停车避让；
> （二）驾驶和乘坐机动车时，不得向车外抛洒物品；
> （三）行人通过路口或者横过道路不得嬉戏、低头看手机，遇礼让车辆应当快速安全通过；
> （四）机动车在医院、学校、居住（办公）区等噪声敏感区域和敏感时段不鸣喇叭；
> （五）机动车和非机动车不得占用盲道、人行道、健走道和消防、医疗急救等公共通道；
> （六）停放机动车和非机动车规范有序，服从管理，不得妨碍其他车辆、行人通行；
> （七）驾驶机动车通过积水路段时，应当减速慢行，防止积水溅起、妨碍他人；
> （八）驾驶非机动车时，应当按照交通信号灯指示通行，不违反规定进入机动车道、人行道行驶，不双手离把或者手中持物，不违反规定载人、载物，不逆向、超速行驶；
> （九）不在车道内实施兜售、发送物品等妨碍交通安全的行为；
> （十）乘坐公共交通工具，不干扰驾驶员安全行车和抢占座位，主动为老、幼、病、残、孕乘客让座；
> （十一）公交车、出租车和网约车驾驶人应当文明待客、规范服务，保持车辆干净整洁，上下客时依规有序停靠，不甩客、欺客和拒载。

[第 11 条 · 第三项路口及横过道路的行人义务 · 查看 Lean 形式化](鄂尔多斯市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项路口及横过道路的行人义务。通过路口或者横过道路的行人不得嬉戏或者低头看手机 -/
def pedestrianConductProhibited (atIntersection crossingRoad playing lookingAtPhone : Bool) : Bool :=
  (atIntersection || crossingRoad) && (playing || lookingAtPhone)

theorem crossingPhoneIsProhibited (atIntersection playing : Bool) :
    pedestrianConductProhibited atIntersection true playing true = true := by
  cases atIntersection <;> cases playing <;> decide

example : pedestrianConductProhibited true false true false = true := by decide
example : pedestrianConductProhibited false false true true = false := by decide
```

</details>

> 第四十一条　违反本条例第十一条第三项规定，行人通过路口或者横过道路嬉戏、低头看手机的，由公安交通管理部门处警告或者50元罚款。
> 违反本条例第十一条第五项规定，机动车和非机动车占用盲道、人行道、健走道等公共通道的，由城市管理综合执法部门责令改正，并处50元罚款。
> 违反本条例第十一条第九项规定，在车道内实施兜售、发送物品等妨碍交通安全行为的，由公安交通管理部门处警告或者50元罚款。

[第 41 条 · 第一款行人违规罚款 · 查看 Lean 形式化](鄂尔多斯市文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款行人违规罚款。公安交通管理部门可以警告或处五十元罚款 -/
def pedestrianFineAuthorized (trafficPolice violation : Bool) (amount : Nat) : Prop :=
  trafficPolice = true ∧ violation = true ∧ amount = 50

theorem pedestrianFineAmount (trafficPolice violation : Bool) (amount : Nat)
    (authorized : pedestrianFineAuthorized trafficPolice violation amount) :
    amount = 50 :=
  authorized.2.2

example : pedestrianFineAuthorized true true 50 := by
  unfold pedestrianFineAuthorized
  decide
example : ¬ pedestrianFineAuthorized true true 49 := by
  unfold pedestrianFineAuthorized
  decide
```

</details>

### [鄂尔多斯市智能网联汽车发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第三十一条　智能网联汽车以及功能型无人车的应用主体申请增加应用车辆符合以下条件的，由工业和信息化主管部门对安全性自我声明进行确认：
> （一）拟增加车辆的车型、自动驾驶系统以及系统配置与已经在本市应用的车辆完全一致；
> （二）在本市已经应用的车辆未发生交通违法行为和因车辆原因造成安全事故。

[第 31 条 · 增加应用车辆 · 查看 Lean 形式化](鄂尔多斯市智能网联汽车发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增加应用车辆。车型、系统及配置须与本市已应用车辆完全一致，已应用车辆须无交通违法和车辆原因安全事故。 -/
def confirmationEligible (sameModel sameSystem sameConfiguration trafficViolation vehicleCausedAccident : Bool) : Bool :=
  sameModel && sameSystem && sameConfiguration && !trafficViolation && !vehicleCausedAccident

theorem vehicleAccidentBlocksConfirmation (model system configuration violation : Bool) :
    confirmationEligible model system configuration violation true = false := by
  simp [confirmationEligible]

example : confirmationEligible true true true false false = true := by decide
example : confirmationEligible true true false false false = false := by decide
```

</details>

> 第四十六条　智能网联汽车以及功能型无人车的车载设备、路侧设备、监管平台等记录的车辆运行状态和周边环境的客观信息，可以作为认定交通事故责任的依据。

[第 46 条 · 交通事故责任认定 · 查看 Lean 形式化](鄂尔多斯市智能网联汽车发展促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通事故责任认定。对车载设备、路侧设备、监管平台所记录的客观车辆运行状态和周边环境信息，建模其作为认定依据的资格。 -/
inductive RecordingSource where
  | onboard | roadside | platform | other
  deriving DecidableEq

inductive RecordedSubject where
  | operation | surroundings | other
  deriving DecidableEq

def coveredAccidentEvidence (source : RecordingSource) (subject : RecordedSubject)
    (objective : Bool) : Bool :=
  (source != .other) && (subject != .other) && objective

theorem platformEnvironmentRequiresObjectivity (objective : Bool) :
    coveredAccidentEvidence .platform .surroundings objective = objective := by
  cases objective <;> decide

example : coveredAccidentEvidence .roadside .operation true = true := by decide
example : coveredAccidentEvidence .platform .surroundings false = false := by decide
```

</details>

### [鄂尔多斯市民营经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea)

索引公布日 2021-10-15，施行日 2022-01-01。

> 第二十八条　市、旗区人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。

[第 28 条 · 创新领域监管要求 · 查看 Lean 形式化](鄂尔多斯市民营经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新领域监管要求。分别记载分类制定和实行监管规则标准、发展空间、质量安全和两项禁止 -/
def innovationOversight (classifiedRulesApplied roomForDevelopment qualityAndSafety blanketBan noOversight : Bool) : Bool :=
  classifiedRulesApplied && roomForDevelopment && qualityAndSafety && !blanketBan && !noOversight

theorem noOversightFails (classifiedRulesApplied roomForDevelopment qualityAndSafety blanketBan : Bool) :
    innovationOversight classifiedRulesApplied roomForDevelopment qualityAndSafety blanketBan true = false := by
  simp [innovationOversight]

example : innovationOversight true true true false false = true := by decide
example : innovationOversight true true true true false = false := by decide
```

</details>

### [鄂尔多斯市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f)

索引公布日 2023-10-09，施行日 2024-01-01。

> 第十六条　实行地下水取水总量控制和水位控制制度。
> 地下水取水总量应当控制在可开采量内，地下水位应当符合水位控制指标。

[第 16 条 · 地下水取用控制 · 查看 Lean 形式化](鄂尔多斯市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水取用控制。取水总量不超过可开采量，水位须符合控制指标。 -/
def groundwaterControl (withdrawal available : Nat) (levelMeetsIndex : Bool) : Bool :=
  decide (withdrawal ≤ available) && levelMeetsIndex

theorem groundwaterControlOfBoth (withdrawal available : Nat) (levelMeetsIndex : Bool) :
    groundwaterControl withdrawal available levelMeetsIndex = true ↔
      withdrawal ≤ available ∧ levelMeetsIndex = true := by
  simp [groundwaterControl]

example : groundwaterControl 100 100 true = true := by decide
example : groundwaterControl 101 100 true = false := by decide
example : groundwaterControl 99 100 false = false := by decide
```

</details>

> 第二十七条　回收的闲置水指标进行再配置的，相关费用按照现行价格收取。同等条件下，可以优先配置给原使用权人取用水项目。

[第 27 条 · 回收闲置水指标再配置 · 查看 Lean 形式化](鄂尔多斯市水资源管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回收闲置水指标再配置。再配置相关费用按现行价格收取；同等条件下原使用权人的取用水项目可以优先获配。 -/
def reallocationPriority (recoveredIdle equivalentConditions formerHolderProject : Bool) : Bool :=
  recoveredIdle && equivalentConditions && formerHolderProject

theorem reallocationPriorityRequiresEqualConditions
    (recoveredIdle equivalentConditions formerHolderProject : Bool)
    (eligible : reallocationPriority recoveredIdle equivalentConditions formerHolderProject = true) :
    equivalentConditions = true := by
  cases equivalentConditions <;> simp_all [reallocationPriority]

example : reallocationPriority true true true = true := by decide
example : reallocationPriority true false true = false := by decide
example : reallocationPriority true true false = false := by decide
```

</details>

### [鄂尔多斯市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563)

索引公布日 2023-12-05，施行日 2024-03-01。

> 第五条　市、旗区人民政府住房和城乡建设部门是海绵城市建设管理工作的主管部门，负责海绵城市建设的监督管理、技术指导、考核验收等工作。
> 市、旗区人民政府发展改革、财政、自然资源、生态环境、水行政、交通运输、林业和草原、应急管理、市场监督管理、气象、城市管理综合执法、行政审批和政务服务等有关部门，应当在各自职责范围内加强协调配合，做好海绵城市建设管理工作。

[第 5 条 · 第一款与第二款的市、旗区部门分工 · 查看 Lean 形式化](鄂尔多斯市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款与第二款的市、旗区部门分工。住房和城乡建设部门承担主管职责，其他有关部门在本部门职责范围内协调配合 -/
inductive SpongeDepartment where
  | housingAndUrbanRuralDevelopment
  | otherRelevant
  | unrelated

def spongeAdministration
    (cityOrBannerDistrict withinRemit : Bool) (department : SpongeDepartment) : Bool × Bool :=
  match department with
  | .housingAndUrbanRuralDevelopment => (cityOrBannerDistrict, false)
  | .otherRelevant => (false, cityOrBannerDistrict && withinRemit)
  | .unrelated => (false, false)

theorem relevantDepartmentCoordinates (cityOrBannerDistrict withinRemit : Bool) :
    (spongeAdministration cityOrBannerDistrict withinRemit .otherRelevant).2 = true ↔
      cityOrBannerDistrict = true ∧ withinRemit = true := by
  cases cityOrBannerDistrict <;> cases withinRemit <;> decide

example : spongeAdministration true true .housingAndUrbanRuralDevelopment = (true, false) := by decide
example : spongeAdministration true false .otherRelevant = (false, false) := by decide
```

</details>

> 第二十六条　违反本条例规定的行为，《中华人民共和国城乡规划法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 26 条 · 外部法律法规已有具体处罚规定时的适用依据 · 查看 Lean 形式化](鄂尔多斯市海绵城市建设管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外部法律法规已有具体处罚规定时的适用依据。违反本条例且有关法律法规已有具体处罚规定的，依有关规定 -/
def appliesExistingPenalty (violatesOrdinance hasSpecificLegalPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificLegalPenalty

theorem externalPenaltyRequiresBoth (violation specificPenalty : Bool) :
    appliesExistingPenalty violation specificPenalty = true ↔
      violation = true ∧ specificPenalty = true := by
  cases violation <;> cases specificPenalty <;> decide

example : appliesExistingPenalty true true = true := by decide
example : appliesExistingPenalty true false = false := by decide
```

</details>

### [鄂尔多斯市生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三十四条　农村牧区生态环境保护坚持政府主导、分级负责、社会参与、群众自主的原则。

[第 34 条 · 全文 · 查看 Lean 形式化](鄂尔多斯市生态环境保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农村牧区生态保护坚持政府主导分级负责、社会参与及群众自主。 -/
def ruralEcologyPrinciples34 (governmentLead tieredResponsibility publicParticipation residentsAutonomy : Bool) : Bool := governmentLead && tieredResponsibility && publicParticipation && residentsAutonomy
theorem ruralEcologyPrinciples34Positive : ruralEcologyPrinciples34 true true true true = true := rfl
example : ruralEcologyPrinciples34 true true true true = true := rfl
example : ruralEcologyPrinciples34 true true true false = false := rfl
```

</details>

> 第四十二条　各级人民政府要妥善处理好自然生态保护和保障群众利益的关系，引导、鼓励和支持干旱硬梁地区、缺水草牧场、水土流失严重的丘陵沟壑区、工矿采掘区等区域的居民进行生态移民，减轻自然生态承载压力。

[第 42 条 · 全文 · 查看 Lean 形式化](鄂尔多斯市生态环境保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。政府兼顾生态和群众利益，引导鼓励支持列举区域居民开展生态移民。 -/
def ecologicalRelocationPolicies42 (government residentsInListedAreas protectsResidentInterests supportsVoluntaryRelocation : Bool) : Bool := government && residentsInListedAreas && protectsResidentInterests && supportsVoluntaryRelocation
theorem ecologicalRelocationPolicies42Positive : ecologicalRelocationPolicies42 true true true true = true := rfl
example : ecologicalRelocationPolicies42 true true true true = true := rfl
example : ecologicalRelocationPolicies42 true true false true = false := rfl
```

</details>

> 第四十六条　实施沙漠治理工程，因地制宜植树种草，逐步提高沙地林草植被覆盖率。

[第 46 条 · 全文 · 查看 Lean 形式化](鄂尔多斯市生态环境保护条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。实施沙漠治理，因地恢复植被并提高覆盖。 -/
def desertRestorationGoals46 (desertControlProject localConditions vegetationRestoration improvesCoverage : Bool) : Bool := desertControlProject && localConditions && vegetationRestoration && improvesCoverage
theorem desertRestorationGoals46Positive : desertRestorationGoals46 true true true true = true := rfl
example : desertRestorationGoals46 true true true true = true := rfl
example : desertRestorationGoals46 true true false true = false := rfl
```

</details>

> 第四十九条　生产、运输、装卸、贮存、使用能够散发有毒有害气体或者粉尘的物质，必须采取有效防护措施，防止泄漏，污染大气和环境。

[第 49 条 · 环境义务 · 查看 Lean 形式化](鄂尔多斯市生态环境保护条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境义务。生产运输装卸贮存使用可释放有害气体粉尘的物质，须落实泄漏和空气污染防范。 -/
def hazardousEmissionsDuty49 (coveredHandling emitsHarmfulGas emitsDust requiresLeakagePrevention : Bool) : Bool := coveredHandling && (emitsHarmfulGas || emitsDust) && requiresLeakagePrevention
theorem hazardousEmissionsDuty49Positive : hazardousEmissionsDuty49 true false true true = true := rfl
example : hazardousEmissionsDuty49 true false true true = true := rfl
example : hazardousEmissionsDuty49 true false false true = false := rfl
```

</details>

> 第五十二条　对危险特性不明确的固体废物，产生单位应当委托有资质机构对其危险特性进行鉴定，暂未确定危险特性的，应当妥善管理，防止污染环境。

[第 52 条 · 固体废物鉴定与管理义务 · 查看 Lean 形式化](鄂尔多斯市生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固体废物鉴定与管理义务。固体废物危险特性不明确时，产生单位应委托有资质机构鉴定，待定期间应妥善管理。 -/
def wasteAssessmentRequired (solidWaste characteristicsInitiallyUnclear : Bool) : Bool :=
  solidWaste && characteristicsInitiallyUnclear

def pendingWasteManagementRequired (solidWaste characteristicsStillUndetermined : Bool) : Bool :=
  solidWaste && characteristicsStillUndetermined

theorem pendingAssessmentStillRequiresManagement (qualifiedAgencyCommissioned : Bool) :
    (qualifiedAgencyCommissioned && pendingWasteManagementRequired true true) =
      qualifiedAgencyCommissioned := by
  cases qualifiedAgencyCommissioned <;> rfl

example : wasteAssessmentRequired true true = true := rfl
example : pendingWasteManagementRequired true false = false := rfl
```

</details>

> 第五十七条　实行排污许可管理的企业事业单位和其他生产经营者拒不履行生态环境主管部门依法作出的责令限制生产、停产整治决定，继续违法生产的，由生态环境主管部门报经有批准权的人民政府批准，责令停业、关闭。

[第 57 条 · 违规继续生产的停业关闭程序 · 查看 Lean 形式化](鄂尔多斯市生态环境保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规继续生产的停业关闭程序。排污许可管理对象拒不履行依法作出的限制生产或停产整治决定并继续违法生产时，由生态环境主管部门报经有批准权的政府批准后责令停业、关闭。 -/
def closureReferralRequired (permitManaged refusedLawfulDecision continuedUnlawfulProduction : Bool) :
    Bool :=
  permitManaged && refusedLawfulDecision && continuedUnlawfulProduction

def closureOrderConditions (permitManaged refusedLawfulDecision continuedUnlawfulProduction
    competentGovernmentApproved : Bool) : Bool :=
  closureReferralRequired permitManaged refusedLawfulDecision continuedUnlawfulProduction &&
    competentGovernmentApproved

theorem approvalRequiredForClosure (permitManaged refusal continuation : Bool) :
    closureOrderConditions permitManaged refusal continuation false = false := by
  simp [closureOrderConditions]

example : closureOrderConditions true true true true = true := rfl
example : closureOrderConditions true true false true = false := rfl
```

</details>

### [鄂尔多斯市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9)

索引公布日 2022-04-06，施行日 2022-05-01。

> 第七条　市、旗区人民政府市场监督管理部门和有关部门应当加强特种设备法律、法规和电梯安全知识宣传普及工作，倡导文明乘梯，增强社会公众的安全意识。
> 电梯生产、经营、使用、维护保养单位应当加强电梯安全使用和应急救援知识宣传，引导社会公众正确使用电梯。
> 新闻媒体、学校、社会团体、基层群众性自治组织等应当开展电梯安全知识的宣传教育。
> 生产和经营

[第 7 条 · 第一款及第三款 · 查看 Lean 形式化](鄂尔多斯市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第三款。两类主体均负有宣传职责，第一款另要求有关行政部门宣传特种设备法律法规。 -/
inductive OutreachActor where
  | administration | school

def meetsOutreachDuty (actor : OutreachActor) (knowledge regulations : Bool) : Bool :=
  match actor with
  | .administration => knowledge && regulations
  | .school => knowledge

theorem schoolMeetsEducationDuty (regulations : Bool) :
    meetsOutreachDuty .school true regulations = true := rfl

example : meetsOutreachDuty .school true false = true := by decide
example : meetsOutreachDuty .administration true false = false := by decide
```

</details>

> 第十六条　电梯使用管理单位是电梯使用管理的首负责任人，应当履行下列安全管理职责：
> （一）按照规定设置电梯安全管理机构或者配备电梯安全管理人员；有多个独立管理区域的，每个区域应当单独配备电梯安全管理人员；
> （二）建立电梯安全运行管理制度和完整、真实的电梯安全技术档案，安全技术档案可以采用电子化方式；
> （三）保持应急救援通道畅通，保证远程监测系统、紧急报警装置和通话装置有效使用，安排值班人员在电梯运行期间在岗值守；
> （四）在电梯显著位置张贴使用安全注意事项、警示标志、本单位应急救援电话、使用标志；
> （五）对电梯轿厢内、自动扶梯和自动人行道出入口实施实时监控，监控数据至少保存一个月；
> （六）对维护保养进行现场监督和确认，配合做好现场安全工作，并将确认资料纳入电梯安全技术档案；
> （七）在电梯轿厢内安装电子广告设施的，不得影响电梯使用安全；
> （八）引导和监督乘用人正确使用电梯，发现非正常使用电梯的，予以劝阻；
> （九）选装具有明确质量保证期限且符合安全技术规范、标准规定的电梯零部件和安全保护装置，并形成追溯记录;
> （十）制定本单位电梯事故应急专项预案，每年至少组织一次应急演练;
> （十一）电梯发生故障或者存在事故隐患的，应当立即停止使用，在电梯口的显著位置设置停用标志，并及时通知电梯维护保养单位检修；
> （十二）法律、法规规定的其他安全管理职责。

[第 16 条 · 第二项档案要求 · 查看 Lean 形式化](鄂尔多斯市电梯安全管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项档案要求。档案须完整、真实，可以采用电子形式。 -/
inductive ArchiveFormat where
  | paper | electronic

def meetsArchiveRequirement (complete authentic : Bool) (_format : ArchiveFormat) : Bool :=
  complete && authentic

theorem archiveFormatNeutral (complete authentic : Bool) :
    meetsArchiveRequirement complete authentic .electronic =
      meetsArchiveRequirement complete authentic .paper := rfl

example : meetsArchiveRequirement true true .electronic = true := by decide
example : meetsArchiveRequirement true false .electronic = false := by decide
```

</details>

### [鄂尔多斯市绿色矿山建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十条　露天煤矿采煤作业、排土场占地、矿坑水疏排等应当符合相关设计要求，废渣、矸石、尾矿等处置应当符合安全、环保等相关规定。
> 露天煤矿应当建设规范完备的水循环处理设施和矿区排水系统，循环使用矿坑水。采掘场有旧巷火区或者开采容易自燃的煤层，应当采取灭火措施并设置煤层消防设施。

[第 10 条 · 仅核对第二款首句所列水循环、排水与矿坑水利用，露天煤矿主体和适用范围由外部核实。 · 查看 Lean 形式化](鄂尔多斯市绿色矿山建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅核对第二款首句所列水循环、排水与矿坑水利用，露天煤矿主体和适用范围由外部核实。两类设施均须规范完备，并核实循环使用矿坑水。 -/
def waterDuties (cycleFacility drainageSystem waterReused : Bool) : Bool :=
  cycleFacility && drainageSystem && waterReused

theorem recycling_needed (cycleFacility drainageSystem : Bool) :
    waterDuties cycleFacility drainageSystem false = false := by
  simp [waterDuties]

example : waterDuties true true true = true := by rfl
example : waterDuties false true true = false := by rfl
example : waterDuties true false true = false := by rfl
example : waterDuties true true false = false := by rfl
```

</details>

### [鄂尔多斯市阿尔巴斯绒山羊保护条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128)

索引公布日 2024-04-10，施行日 2024-06-01。

> 第三条　阿尔巴斯绒山羊遗传资源保护和产业发展应当坚持党委领导、政府主导、多元参与、保护优先、高效利用、科技支撑、绿色发展的原则，实现经济效益、社会效益和生态效益的统一。

[第 3 条 · 治理主体原则 · 查看 Lean 形式化](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理主体原则。本条关于党委领导、政府主导和多元参与的原则共同适用。 -/
def followsResourceGovernance (partyLeadership governmentDirection diverseParticipation : Bool) : Bool :=
  partyLeadership && governmentDirection && diverseParticipation

theorem followsResourceGovernance_requires_partyLeadership (governmentDirection diverseParticipation : Bool) : followsResourceGovernance false governmentDirection diverseParticipation = false := by
  rfl

example : followsResourceGovernance true true true = true := by decide
example : followsResourceGovernance false true true = false := by decide
```

</details>

> 第四条　市、有关旗区人民政府应当将阿尔巴斯绒山羊遗传资源保护和产业发展纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，用于养殖基础设施建设、良种和优质羊绒补贴、品种选育、实验研究、品牌创建、市场培育等遗传资源保护、利用和产业发展。

[第 4 条 · 市及有关旗区政府的规划与预算义务 · 查看 Lean 形式化](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及有关旗区政府的规划与预算义务。本级规划纳入与本级预算列支均须满足 -/
def planningBudgetComplete (includedInPlan fundsInBudget : Bool) : Bool :=
  includedInPlan && fundsInBudget

theorem planningBudgetIncludesFunds (includedInPlan fundsInBudget : Bool)
    (h : planningBudgetComplete includedInPlan fundsInBudget = true) :
    fundsInBudget = true := by
  cases includedInPlan <;> cases fundsInBudget <;> simp_all [planningBudgetComplete]

example : planningBudgetComplete true true = true := by decide
example : planningBudgetComplete true false = false := by decide
```

</details>

> 第六条　市、有关旗区人民政府对在阿尔巴斯绒山羊遗传资源保护、利用中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。

[第 6 条 · 表彰奖励 · 查看 Lean 形式化](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。市及有关旗区人民政府按有关规定对保护或利用中成绩显著的单位和个人给予表彰和奖励。 -/
def qualifiesForRecognition (responsibleGovernment eligibleEntity protectsOrUtilizes notableAchievement meetsRules : Bool) : Bool :=
  responsibleGovernment && eligibleEntity && protectsOrUtilizes && notableAchievement && meetsRules

theorem qualifiesForRecognition_requires_responsibleGovernment (eligibleEntity protectsOrUtilizes notableAchievement meetsRules : Bool) : qualifiesForRecognition false eligibleEntity protectsOrUtilizes notableAchievement meetsRules = false := by
  rfl

example : qualifiesForRecognition true true true true true = true := by decide
example : qualifiesForRecognition true true true false true = false := by decide
```

</details>

> 第十条　市、有关旗区人民政府应当支持符合要求的单位和个人，依法申报国家级阿尔巴斯绒山羊遗传资源保种场、保护区和基因库。国家级保种场、保护区和基因库的管理按照国家有关规定执行。

[第 10 条 · 首句的行政申报支持义务 · 查看 Lean 形式化](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的行政申报支持义务。符合要求且依法申报规定类别的单位或个人纳入支持范围 -/
def applicationSupportRequired
    (eligible lawfulApplication coveredCategory : Bool) : Bool :=
  eligible && lawfulApplication && coveredCategory

theorem ineligibleApplicantOutsideSupportDuty (lawfulApplication coveredCategory : Bool) :
    applicationSupportRequired false lawfulApplication coveredCategory = false := by
  rfl

example : applicationSupportRequired true true true = true := by decide
example : applicationSupportRequired true true false = false := by decide
```

</details>

### [鄂尔多斯市集中式饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第二十七条　市人民政府生态环境、住房城乡建设、卫生健康、水行政等主管部门与水源所在地旗区人民政府以及有关部门、单位建立信息通报、定期联系、联合执法等协作机制，共同做好集中式饮用水水源保护工作。

[第 27 条 · 集中式饮用水水源保护的部门协作 · 查看 Lean 形式化](鄂尔多斯市集中式饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源保护的部门协作。市有关主管部门与水源所在地旗区政府及有关部门、单位建立协作机制。模型核对条文明列的信息通报、定期联系、联合执法三项内容 -/
def listedCoordination (informationSharing regularContact jointEnforcement : Bool) : Bool :=
  informationSharing && regularContact && jointEnforcement

theorem coordinationIncludesContactAndJointEnforcement (sharing contact enforcement : Bool)
    (h : listedCoordination sharing contact enforcement = true) :
    contact = true ∧ enforcement = true := by
  cases sharing <;> cases contact <;> cases enforcement <;> simp_all [listedCoordination]

example : listedCoordination true true true = true := by decide
example : listedCoordination true false true = false := by decide
```

</details>

### [鄂尔多斯市黄河河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第五条　黄河河道管理实行流域管理与行政区域管理相结合的管理体制。市、旗区人民政府水行政主管部门，按照管理权限负责本行政区域内黄河河道的监督管理，配合流域管理机构做好本行政区域内黄河河道其他相关管理工作。
> 市、旗区人民政府发展改革、财政、公安、生态环境、自然资源、农牧、林业草原、住房城乡建设、交通运输、应急管理等有关部门，应当在各自职责范围内做好黄河河道管理工作。

[第 5 条 · 市、旗区水行政监督管理 · 查看 Lean 形式化](鄂尔多斯市黄河河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗区水行政监督管理。按权限监督本行政区域河道 -/
def waterSupervision (inJurisdiction withinAuthority : Bool) : Bool :=
  inJurisdiction && withinAuthority

theorem supervision_requires_local_authority (localArea authority : Bool) :
    waterSupervision localArea authority = true ↔
      localArea = true ∧ authority = true := by
  cases localArea <;> cases authority <;> decide

example : waterSupervision true true = true := by decide
example : waterSupervision true false = false := by decide
```

</details>

> 第三十一条　河长落实河道管理属地责任，负责组织领导相应河道的管理、保护、利用工作，对相关部门和下一级河长履职情况进行督导和考核。

[第 31 条 · 督导考核职责 · 查看 Lean 形式化](鄂尔多斯市黄河河道管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督导考核职责。河长领导相应河道管理保护利用，并督导、考核相关部门及下一级河长。 -/
def riverChiefOversight31 (riverChief relevantDepartment lowerLevelRiverChief performanceAssessment : Bool) : Bool := riverChief && (relevantDepartment || lowerLevelRiverChief) && performanceAssessment
theorem riverChiefOversight31Positive : riverChiefOversight31 true false true true = true := rfl
example : riverChiefOversight31 true false true true = true := rfl
example : riverChiefOversight31 false true true true = false := rfl
```

</details>

> 第三十五条　市、旗区人民政府应当建立由水行政、公安、生态环境、自然资源、农牧、林业草原、住房城乡建设、交通运输等部门共同参与、协同配合、信息共享的联合执法机制，定期组织开展联合巡查，按照各自职责协同查处影响堤防护岸安全、阻碍行洪排涝畅通、损害河道生态环境等违法行为。

[第 35 条 · 政府层级及定期联合巡查 · 查看 Lean 形式化](鄂尔多斯市黄河河道管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府层级及定期联合巡查。市、旗区政府应定期组织联合巡查 -/
inductive OrganizingBody where
  | cityGovernment | bannerOrDistrictGovernment | other
  deriving DecidableEq

def mustOrganizePeriodicJointInspections : OrganizingBody → Bool
  | .cityGovernment | .bannerOrDistrictGovernment => true
  | .other => false

theorem city_and_banner_joint_inspections (body : OrganizingBody) :
    mustOrganizePeriodicJointInspections body = true ↔
      body = .cityGovernment ∨ body = .bannerOrDistrictGovernment := by
  cases body <;> decide

example : mustOrganizePeriodicJointInspections .bannerOrDistrictGovernment = true := by decide
example : mustOrganizePeriodicJointInspections .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [鄂尔多斯市不可移动文物保护条例](原文/鄂尔多斯市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](鄂尔多斯市不可移动文物保护条例.lean#L61) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 按项核对明列职责](条文补录9301.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 12 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 13 条 · 分项义务](条文补录301.lean#L36) · [14](鄂尔多斯市不可移动文物保护条例.lean#L75) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 标准规范核对](条文补录1401.lean#L13) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L13) · [23](鄂尔多斯市不可移动文物保护条例.lean#L11) · [第 24 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 并列两项任务](条文补录1101.lean#L13) · [第 27 条 · 加强工作](条文补录1701.lean#L25) · [28](鄂尔多斯市不可移动文物保护条例.lean#L32) · [第 29 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 30 条 · 清单许可适用](条文补录2001.lean#L13) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 何时开始施行](条文补录14201.lean#L14) |
| [鄂尔多斯市中小学校幼儿园规划建设条例](原文/鄂尔多斯市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 11 条 · 文书及材料核对](条文补录3001.lean#L12) · [12](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L11) · [第 13 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 17 条 · 并列义务](条文补录401.lean#L41) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L12) · [21](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L34) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [25](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L62) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 责令事项核对](条文补录2601.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [鄂尔多斯市人民代表大会及其常务委员会立法条例](原文/鄂尔多斯市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 4 条 · 制定编制主体](条文补录2201.lean#L12) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L98) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 按时办理](条文补录1201.lean#L13) · [第 13 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 18 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 协调职责核对](条文补录2801.lean#L26) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 33 条 · 分句条件义务](条文补录601.lean#L27) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 可选行为记录](条文补录9901.lean#L12) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L93) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 39 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 40 条 · 派员职责核对](条文补录2801.lean#L52) · [第 41 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 42 条 · 报告报送要求](条文补录2401.lean#L11) · [43](鄂尔多斯市人民代表大会及其常务委员会立法条例.lean#L13) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 46 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 47 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 48 条 · 可选决策程序](条文补录3101.lean#L68) · [第 49 条 · 过半数](条文补录101.lean#L26) · [第 50 条 · 可选办理方式](条文补录3101.lean#L82) · [第 51 条 · 前件和对应事项之事前办理](条文补录19501.lean#L26) · [第 52 条 · 日数余量](条文补录001.lean#L14) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 54 条 · 登记备案要求](条文补录2401.lean#L24) · [第 55 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 56 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 58 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 59 条 · 过半数](条文补录101.lean#L42) · [第 60 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 61 条 · 并列行为核对](条文补录2301.lean#L54) · [第 62 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 63 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 64 条 · 义务](行为规范001.lean#L102) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 66 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 67 条 · 条件义务](条文补录401.lean#L106) · [第 68 条 · 主体许可行为](条文补录901.lean#L12) · [第 69 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 70 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 71 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 72 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 73 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 74 条 · 何时开始施行](条文补录14201.lean#L42) |
| [鄂尔多斯市停车场建设管理条例](原文/鄂尔多斯市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 主体权利行使](条文补录901.lean#L25) · [8](鄂尔多斯市停车场建设管理条例.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 11 条 · 组织活动](条文补录1701.lean#L38) · [第 12 条 · 标准规范核对](条文补录1401.lean#L26) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 15 条 · 可选行为记录](条文补录9901.lean#L50) · [第 16 条 · 鼓励事项](条文补录1501.lean#L26) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [18](鄂尔多斯市停车场建设管理条例.lean#L36) · [第 19 条 · 条件义务](条文补录401.lean#L119) · [第 20 条 · 制定编制主体](条文补录2201.lean#L38) · [第 21 条 · 加强工作](条文补录1701.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L109) · [第 23 条 · 期限余量](数值规则.lean#L26) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 28 条 · 分项义务](条文补录301.lean#L56) · [第 29 条 · 禁止行为](条文补录001.lean#L28) · [第 30 条 · 禁止](行为规范001.lean#L113) · [第 31 条 · 鼓励事项](条文补录1501.lean#L40) · [第 32 条 · 义务](行为规范001.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L121) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 35 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 36 条 · 罚款区间](条文补录001.lean#L49) · [第 37 条 · 罚款区间](条文补录001.lean#L62) · [第 38 条 · 罚款区间](条文补录001.lean#L80) · [第 39 条 · 罚款区间](条文补录001.lean#L97) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 41 条 · 何时开始施行](条文补录001.lean#L111) |
| [鄂尔多斯市养犬管理条例](原文/鄂尔多斯市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 社会公开](条文补录1201.lean#L26) · [第 6 条 · 明示途径核对](条文补录2701.lean#L64) · [第 7 条 · 条件许可行为](条文补录901.lean#L38) · [第 8 条 · 分项义务](条文补录301.lean#L77) · [第 9 条 · 分项义务](条文补录301.lean#L97) · [第 10 条 · 分项义务](条文补录301.lean#L117) · [第 11 条 · 分项义务](条文补录301.lean#L138) · [第 12 条 · 协助职责核对](条文补录2801.lean#L65) · [13](鄂尔多斯市养犬管理条例.lean#L74) · [第 14 条 · 日数余量](条文补录001.lean#L124) · [第 15 条 · 日数余量](条文补录001.lean#L140) · [第 16 条 · 日数余量](条文补录001.lean#L157) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [18](鄂尔多斯市养犬管理条例.lean#L11) · [19](鄂尔多斯市养犬管理条例.lean#L43) · [第 20 条 · 期限余量](数值规则.lean#L40) · [第 21 条 · 日数余量](条文补录001.lean#L173) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 分项义务](条文补录301.lean#L157) · [第 24 条 · 分项义务](条文补录301.lean#L181) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 立即办理](条文补录1201.lean#L39) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [28](鄂尔多斯市养犬管理条例.lean#L89) · [第 29 条 · 义务](行为规范001.lean#L128) · [第 30 条 · 日数余量](条文补录001.lean#L189) · [第 31 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L132) · [第 33 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [34](鄂尔多斯市养犬管理条例.lean#L99) · [第 35 条 · 罚款区间](条文补录001.lean#L203) · [第 36 条 · 罚款区间](条文补录001.lean#L216) · [第 37 条 · 罚款区间](条文补录001.lean#L229) · [第 38 条 · 罚款区间](条文补录001.lean#L242) · [第 39 条 · 罚款区间](条文补录001.lean#L255) · [第 40 条 · 罚款区间](条文补录001.lean#L269) · [第 41 条 · 罚款区间](条文补录001.lean#L282) · [第 42 条 · 罚款区间](条文补录001.lean#L295) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 44 条 · 何时开始施行](条文补录001.lean#L308) |
| [鄂尔多斯市养老服务条例](原文/鄂尔多斯市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7) | 63 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L203) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 分句条件义务](条文补录601.lean#L40) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 11 条 · 支持事项](条文补录1501.lean#L54) · [第 12 条 · 禁止](行为规范001.lean#L12) · [第 13 条 · 并列四项任务](条文补录1101.lean#L52) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 鼓励事项](条文补录1501.lean#L68) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 各级职责](条文补录701.lean#L14) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 27 条 · 义务](行为规范001.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L32) · [第 29 条 · 义务](行为规范001.lean#L36) · [第 30 条 · 义务](行为规范001.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L44) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L55) · [34](鄂尔多斯市养老服务条例.lean#L11) · [第 35 条 · 并列两项任务](条文补录1101.lean#L65) · [第 36 条 · 分句条件义务](条文补录601.lean#L53) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 38 条 · 义务](行为规范001.lean#L48) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 41 条 · 比例下限](条文补录101.lean#L55) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 44 条 · 并列行为核对](条文补录2301.lean#L82) · [第 45 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 46 条 · 并列两项任务](条文补录1101.lean#L78) · [第 47 条 · 义务](行为规范001.lean#L52) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 50 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 51 条 · 阶段义务](条文补录501.lean#L80) · [第 52 条 · 并列三项任务](条文补录1101.lean#L91) · [第 53 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 54 条 · 并列两项任务](条文补录1101.lean#L104) · [55](鄂尔多斯市养老服务条例.lean#L28) · [第 56 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 57 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 58 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 59 条 · 责令事项核对](条文补录2601.lean#L26) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 61 条 · 同版引款前件](条文补录10201.lean#L12) · [第 62 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 63 条 · 何时开始施行](条文补录14201.lean#L56) |
| [鄂尔多斯市农村牧区人居环境治理条例](原文/鄂尔多斯市农村牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L139) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 8 条 · 义务](行为规范001.lean#L143) · [第 9 条 · 协调关系核对](条文补录2701.lean#L77) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 标准规范核对](条文补录1401.lean#L39) · [第 12 条 · 可选行为记录](条文补录9901.lean#L69) · [第 13 条 · 义务](行为规范001.lean#L147) · [14](鄂尔多斯市农村牧区人居环境治理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L151) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 18 条 · 办理程度核对](条文补录2501.lean#L65) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 20 条 · 义务](行为规范001.lean#L155) · [第 21 条 · 分项义务](条文补录301.lean#L220) · [22](鄂尔多斯市农村牧区人居环境治理条例.lean#L63) · [第 23 条 · 义务](行为规范001.lean#L159) · [第 24 条 · 义务](行为规范001.lean#L163) · [25](鄂尔多斯市农村牧区人居环境治理条例.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L167) · [第 27 条 · 义务](行为规范001.lean#L171) · [第 28 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 29 条 · 并列两项任务](条文补录1101.lean#L117) · [第 30 条 · 义务](行为规范001.lean#L175) · [第 31 条 · 列举前两项禁止核对](条文补录6101.lean#L28) · [第 32 条 · 义务](行为规范001.lean#L179) · [第 33 条 · 鼓励事项](条文补录1501.lean#L124) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 35 条 · 义务](行为规范001.lean#L183) · [第 36 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 38 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 39 条 · 清单义务适用](条文补录2001.lean#L55) · [第 40 条 · 组织职责核对](条文补录2801.lean#L91) · [第 41 条 · 义务](行为规范001.lean#L187) · [第 42 条 · 标准规范核对](条文补录1401.lean#L52) · [第 43 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 44 条 · 周期办理](条文补录1201.lean#L65) · [第 45 条 · 列举前两项禁止核对](条文补录6101.lean#L45) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 47 条 · 罚款区间](数值规则.lean#L53) · [第 48 条 · 罚款区间](条文补录001.lean#L321) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 50 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 51 条 · 何时开始施行](条文补录14201.lean#L70) |
| [鄂尔多斯市危险化学品安全管理条例](原文/鄂尔多斯市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81) | 59 | [1](鄂尔多斯市危险化学品安全管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [3](鄂尔多斯市危险化学品安全管理条例.lean#L26) · [4](鄂尔多斯市危险化学品安全管理条例.lean#L42) · [5](鄂尔多斯市危险化学品安全管理条例.lean#L196) · [6](鄂尔多斯市危险化学品安全管理条例.lean#L217) · [7](鄂尔多斯市危险化学品安全管理条例.lean#L59) · [8](鄂尔多斯市危险化学品安全管理条例.lean#L79) · [9](鄂尔多斯市危险化学品安全管理条例.lean#L246) · [10](鄂尔多斯市危险化学品安全管理条例.lean#L95) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [12](鄂尔多斯市危险化学品安全管理条例.lean#L261) · [13](鄂尔多斯市危险化学品安全管理条例.lean#L275) · [第 14 条 · 制定文件](条文补录1601.lean#L155) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [16](鄂尔多斯市危险化学品安全管理条例.lean#L290) · [第 17 条 · 义务](行为规范001.lean#L194) · [第 18 条 · 并列两项任务](条文补录1101.lean#L130) · [第 19 条 · 义务](行为规范001.lean#L198) · [20](鄂尔多斯市危险化学品安全管理条例.lean#L308) · [第 21 条 · 义务](行为规范001.lean#L202) · [第 22 条 · 义务](行为规范001.lean#L206) · [23](鄂尔多斯市危险化学品安全管理条例.lean#L322) · [24](鄂尔多斯市危险化学品安全管理条例.lean#L336) · [25](鄂尔多斯市危险化学品安全管理条例.lean#L353) · [26](鄂尔多斯市危险化学品安全管理条例.lean#L372) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [28](鄂尔多斯市危险化学品安全管理条例.lean#L388) · [第 29 条 · 并列三项任务](条文补录1101.lean#L143) · [30](鄂尔多斯市危险化学品安全管理条例.lean#L406) · [31](鄂尔多斯市危险化学品安全管理条例.lean#L422) · [32](鄂尔多斯市危险化学品安全管理条例.lean#L439) · [33](鄂尔多斯市危险化学品安全管理条例.lean#L452) · [第 34 条 · 义务](行为规范001.lean#L210) · [35](鄂尔多斯市危险化学品安全管理条例.lean#L467) · [36](鄂尔多斯市危险化学品安全管理条例.lean#L482) · [第 37 条 · 义务](行为规范001.lean#L214) · [第 38 条 · 义务](行为规范001.lean#L218) · [39](鄂尔多斯市危险化学品安全管理条例.lean#L497) · [第 40 条 · 并列三项任务](条文补录1101.lean#L156) · [第 41 条 · 并列义务](条文补录401.lean#L158) · [第 42 条 · 立即办理](条文补录1201.lean#L78) · [43](鄂尔多斯市危险化学品安全管理条例.lean#L110) · [44](鄂尔多斯市危险化学品安全管理条例.lean#L125) · [45](鄂尔多斯市危险化学品安全管理条例.lean#L512) · [46](鄂尔多斯市危险化学品安全管理条例.lean#L527) · [第 47 条 · 数量下限](条文补录101.lean#L70) · [第 48 条 · 条件义务](条文补录401.lean#L171) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L39) · [50](鄂尔多斯市危险化学品安全管理条例.lean#L144) · [51](鄂尔多斯市危险化学品安全管理条例.lean#L164) · [第 52 条 · 义务](行为规范001.lean#L222) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 54 条 · 罚款区间](条文补录001.lean#L337) · [第 55 条 · 罚款区间](数值规则.lean#L66) · [第 56 条 · 罚款区间](条文补录001.lean#L350) · [第 57 条 · 罚款区间](条文补录001.lean#L363) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 59 条 · 何时开始施行](条文补录001.lean#L376) |
| [鄂尔多斯市城市园林绿化条例](原文/鄂尔多斯市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列三项任务](条文补录1101.lean#L169) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 10 条 · 会同办理](条文补录1201.lean#L104) · [第 11 条 · 会同办理](条文补录1201.lean#L117) · [第 12 条 · 禁止](行为规范001.lean#L229) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 比例下限](条文补录101.lean#L89) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [17](鄂尔多斯市城市园林绿化条例.lean#L11) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 19 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 20 条 · 义务](行为规范001.lean#L233) · [第 21 条 · 日数余量](条文补录001.lean#L389) · [第 22 条 · 义务](行为规范001.lean#L237) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 24 条 · 分句条件义务](条文补录601.lean#L79) · [第 25 条 · 阶段义务](条文补录501.lean#L93) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 28 条 · 提前量](条文补录101.lean#L106) · [第 29 条 · 禁止](行为规范001.lean#L241) · [第 30 条 · 禁止](行为规范001.lean#L245) · [第 31 条 · 禁止行为](条文补录001.lean#L402) · [第 32 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 33 条 · 加强工作](条文补录1701.lean#L64) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L68) · [35](鄂尔多斯市城市园林绿化条例.lean#L32) · [第 36 条 · 罚款区间](数值规则.lean#L79) · [第 37 条 · 任一情形](条文补录001.lean#L425) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 41 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 42 条 · 何时开始施行](条文补录14201.lean#L84) |
| [鄂尔多斯市大气污染防治条例](原文/鄂尔多斯市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L258) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 7 条 · 义务](行为规范001.lean#L252) · [第 8 条 · 主体权利行使](条文补录901.lean#L51) · [第 9 条 · 引导职责核对](条文补录2801.lean#L104) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 11 条 · 制定文件](条文补录1601.lean#L194) · [12](鄂尔多斯市大气污染防治条例.lean#L61) · [13](鄂尔多斯市大气污染防治条例.lean#L11) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L256) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 17 条 · 数量下限](条文补录101.lean#L120) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 会同办理](条文补录1201.lean#L130) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 23 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L143) · [第 25 条 · 鼓励事项](条文补录1501.lean#L152) · [第 26 条 · 明示途径核对](条文补录2701.lean#L103) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 28 条 · 职责分工事项](条文补录801.lean#L116) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 30 条 · 义务](行为规范001.lean#L260) · [第 31 条 · 条件义务](条文补录401.lean#L197) · [第 32 条 · 办理程度核对](条文补录2501.lean#L91) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 34 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 35 条 · 并列两项任务](条文补录1101.lean#L182) · [第 36 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 38 条 · 并列三项任务](条文补录1101.lean#L195) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 40 条 · 义务](行为规范001.lean#L264) · [第 41 条 · 义务](行为规范001.lean#L268) · [第 42 条 · 并列行为核对](条文补录2301.lean#L124) · [第 43 条 · 鼓励事项](条文补录1501.lean#L166) · [第 44 条 · 清单义务适用](条文补录2001.lean#L69) · [第 45 条 · 义务](行为规范001.lean#L272) · [46](鄂尔多斯市大气污染防治条例.lean#L31) · [第 47 条 · 并列两项任务](条文补录1101.lean#L208) · [第 48 条 · 义务](行为规范001.lean#L276) · [第 49 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 50 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [51](鄂尔多斯市大气污染防治条例.lean#L74) · [第 52 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 53 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 54 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 55 条 · 罚款区间](数值规则.lean#L92) · [第 56 条 · 罚款区间](条文补录001.lean#L445) · [第 57 条 · 罚款区间](条文补录001.lean#L458) · [第 58 条 · 罚款区间](条文补录001.lean#L471) · [第 59 条 · 罚款区间](条文补录001.lean#L484) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 61 条 · 何时开始施行](条文补录14201.lean#L98) |
| [鄂尔多斯市天然气开发生态环境保护条例](原文/鄂尔多斯市天然气开发生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L274) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L287) · [第 7 条 · 主体权利行使](条文补录901.lean#L64) · [第 8 条 · 条件禁止](条文补录401.lean#L210) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 并列行为核对](条文补录2301.lean#L138) · [11](鄂尔多斯市天然气开发生态环境保护条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L291) · [第 13 条 · 报告报送要求](条文补录2401.lean#L37) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 义务](行为规范001.lean#L295) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 19 条 · 任一情形](条文补录001.lean#L497) · [第 20 条 · 义务](行为规范001.lean#L299) · [第 21 条 · 义务](行为规范001.lean#L303) · [第 22 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L307) · [第 26 条 · 条件义务](条文补录401.lean#L236) · [第 27 条 · 并列三项任务](条文补录1101.lean#L221) · [第 28 条 · 义务](行为规范001.lean#L311) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 何时开始施行](条文补录14201.lean#L112) |
| [鄂尔多斯市居民住宅区消防安全管理条例](原文/鄂尔多斯市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [5](鄂尔多斯市居民住宅区消防安全管理条例.lean#L11) · [第 6 条 · 并列义务](条文补录401.lean#L249) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 9 条 · 分项义务](条文补录301.lean#L291) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L318) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [16](鄂尔多斯市居民住宅区消防安全管理条例.lean#L28) · [第 17 条 · 清单义务适用](条文补录2001.lean#L83) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [第 20 条 · 鼓励事项](条文补录1501.lean#L180) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 标准规范核对](条文补录1401.lean#L65) · [第 23 条 · 周期办理](条文补录1201.lean#L169) · [第 24 条 · 数量下限](条文补录101.lean#L131) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 26 条 · 条件义务](条文补录401.lean#L275) · [第 27 条 · 条件禁止](条文补录401.lean#L288) · [第 28 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 29 条 · 并列四项任务](条文补录1101.lean#L234) · [第 30 条 · 及时办理](条文补录1201.lean#L182) · [第 31 条 · 及时办理](条文补录1201.lean#L195) · [第 32 条 · 推进职责核对](条文补录2801.lean#L117) · [第 33 条 · 加强工作](条文补录1701.lean#L77) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L515) · [第 36 条 · 罚款区间](数值规则.lean#L105) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 38 条 · 何时开始施行](条文补录001.lean#L530) |
| [鄂尔多斯市平安建设条例](原文/鄂尔多斯市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L314) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 5 条 · 分项义务](条文补录301.lean#L330) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 9 条 · 办理程度核对](条文补录2501.lean#L117) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 11 条 · 义务](行为规范001.lean#L325) · [第 12 条 · 并列四项任务](条文补录1101.lean#L247) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L329) · [第 15 条 · 义务](行为规范001.lean#L333) · [第 16 条 · 并列三项任务](条文补录1101.lean#L260) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [18](鄂尔多斯市平安建设条例.lean#L67) · [19](鄂尔多斯市平安建设条例.lean#L77) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 21 条 · 并列两项任务](条文补录1101.lean#L273) · [22](鄂尔多斯市平安建设条例.lean#L11) · [第 23 条 · 并列两项任务](条文补录1101.lean#L286) · [第 24 条 · 会同办理](条文补录1201.lean#L208) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [26](鄂尔多斯市平安建设条例.lean#L87) · [第 27 条 · 加强工作](条文补录1701.lean#L90) · [第 28 条 · 并列两项任务](条文补录1101.lean#L299) · [第 29 条 · 并列两项任务](条文补录1101.lean#L312) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 31 条 · 并列两项任务](条文补录1101.lean#L325) · [第 32 条 · 并列两项任务](条文补录1101.lean#L338) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 34 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 35 条 · 办理程度核对](条文补录2501.lean#L130) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 37 条 · 并列三项任务](条文补录1101.lean#L351) · [第 38 条 · 推进职责核对](条文补录2801.lean#L130) · [第 39 条 · 义务](行为规范001.lean#L337) · [第 40 条 · 办理程度核对](条文补录2501.lean#L143) · [第 41 条 · 并列两项任务](条文补录1101.lean#L364) · [第 42 条 · 条件许可行为](条文补录901.lean#L77) · [第 43 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [45](鄂尔多斯市平安建设条例.lean#L38) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 48 条 · 何时开始施行](条文补录001.lean#L543) |
| [鄂尔多斯市库布其沙漠毛乌素沙地治理条例](原文/鄂尔多斯市库布其沙漠毛乌素沙地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26) | 39 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L351) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 并列四项任务](条文补录1101.lean#L377) · [第 7 条 · 组织职责核对](条文补录2801.lean#L143) · [第 8 条 · 分句条件禁止](条文补录601.lean#L118) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 13 条 · 分句条件义务](条文补录601.lean#L131) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 15 条 · 加强工作](条文补录1701.lean#L103) · [第 16 条 · 条件许可行为](条文补录901.lean#L90) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 18 条 · 并列行为核对](条文补录2301.lean#L152) · [19](鄂尔多斯市库布其沙漠毛乌素沙地治理条例.lean#L11) · [第 20 条 · 并列四项任务](条文补录1101.lean#L390) · [第 21 条 · 加强工作](条文补录1701.lean#L116) · [第 22 条 · 并列三项任务](条文补录1101.lean#L403) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 28 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 30 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 33 条 · 并列两项任务](条文补录1101.lean#L416) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 35 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L156) · [39](施行日期.lean#L1) |
| [鄂尔多斯市政务服务条例](原文/鄂尔多斯市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 7 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L59) · [第 9 条 · 条件义务](条文补录401.lean#L301) · [第 10 条 · 公示公开要求](条文补录2401.lean#L50) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 办理程度核对](条文补录2501.lean#L156) · [第 13 条 · 义务](行为规范001.lean#L63) · [第 14 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L67) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 18 条 · 义务](行为规范001.lean#L71) · [第 19 条 · 分句条件义务](条文补录601.lean#L144) · [第 20 条 · 义务](行为规范001.lean#L75) · [第 21 条 · 会同分工核对](条文补录4401.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L79) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 24 条 · 公示公开要求](条文补录2401.lean#L63) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L83) · [第 27 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 28 条 · 可选办理方式](条文补录3101.lean#L96) · [29](鄂尔多斯市政务服务条例.lean#L11) · [第 30 条 · 条件禁止](条文补录401.lean#L314) · [31](鄂尔多斯市政务服务条例.lean#L29) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 34 条 · 义务](行为规范001.lean#L87) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 37 条 · 分句条件义务](条文补录601.lean#L157) · [第 38 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 40 条 · 分项义务](条文补录301.lean#L367) · [第 41 条 · 分项义务](条文补录301.lean#L388) · [第 42 条 · 义务](行为规范001.lean#L91) · [第 43 条 · 及时办理](条文补录1201.lean#L247) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 45 条 · 何时开始施行](条文补录14201.lean#L126) |
| [鄂尔多斯市文明行为促进条例](原文/鄂尔多斯市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L408) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 5 条 · 并列两项任务](条文补录1101.lean#L429) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 7 条 · 办理程度核对](条文补录2501.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L344) · [第 9 条 · 义务](行为规范001.lean#L348) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L80) · [11](鄂尔多斯市文明行为促进条例.lean#L11) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 鼓励事项](条文补录1501.lean#L194) · [第 22 条 · 鼓励事项](条文补录1501.lean#L208) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 24 条 · 鼓励事项](条文补录1501.lean#L222) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 27 条 · 义务](行为规范001.lean#L352) · [第 28 条 · 并列行为核对](条文补录2301.lean#L166) · [第 29 条 · 清单职责适用](条文补录2001.lean#L97) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 31 条 · 义务](行为规范001.lean#L356) · [第 32 条 · 义务](行为规范001.lean#L360) · [第 33 条 · 加强工作](条文补录1701.lean#L142) · [第 34 条 · 并列五项任务](条文补录1101.lean#L442) · [第 35 条 · 并列三项任务](条文补录1101.lean#L455) · [第 36 条 · 各级职责](条文补录701.lean#L27) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 38 条 · 主体权利行使](条文补录901.lean#L103) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 40 条 · 罚款区间](数值规则.lean#L121) · [41](鄂尔多斯市文明行为促进条例.lean#L37) · [第 42 条 · 责令事项核对](条文补录2601.lean#L40) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 何时开始施行](条文补录14201.lean#L140) |
| [鄂尔多斯市智能网联汽车发展促进条例](原文/鄂尔多斯市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L367) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L371) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 11 条 · 并列四项任务](条文补录1101.lean#L468) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 13 条 · 推进职责核对](条文补录2801.lean#L156) · [第 14 条 · 并列两项任务](条文补录1101.lean#L481) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 17 条 · 并列四项任务](条文补录1101.lean#L494) · [第 18 条 · 并列两项任务](条文补录1101.lean#L507) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 21 条 · 义务](行为规范001.lean#L375) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 24 条 · 支持事项](条文补录1501.lean#L236) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 26 条 · 数量上限](条文补录101.lean#L143) · [第 27 条 · 适用语境与选择办理](条文补录13801.lean#L147) · [第 28 条 · 清单义务适用](条文补录2001.lean#L111) · [第 29 条 · 登记备案要求](条文补录2401.lean#L76) · [第 30 条 · 清单义务适用](条文补录2001.lean#L125) · [31](鄂尔多斯市智能网联汽车发展促进条例.lean#L11) · [第 32 条 · 并列两项任务](条文补录1101.lean#L520) · [第 33 条 · 规定要求核对](条文补录1401.lean#L104) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 35 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 36 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 38 条 · 并列原则核对](条文补录1401.lean#L117) · [第 39 条 · 并列行为核对](条文补录2301.lean#L180) · [第 40 条 · 并列行为核对](条文补录2301.lean#L194) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 42 条 · 鼓励事项](条文补录1501.lean#L250) · [第 43 条 · 条件义务](条文补录401.lean#L327) · [第 44 条 · 分句条件义务](条文补录601.lean#L170) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L181) · [46](鄂尔多斯市智能网联汽车发展促进条例.lean#L28) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 50 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 53 条 · 何时开始施行](条文补录001.lean#L556) |
| [鄂尔多斯市民营经济促进条例](原文/鄂尔多斯市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L425) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L382) · [第 9 条 · 实际情况和需要核对](条文补录7401.lean#L56) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 加强工作](条文补录1701.lean#L168) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 14 条 · 并列两项任务](条文补录1101.lean#L533) · [第 15 条 · 义务](行为规范001.lean#L386) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 18 条 · 并列三项任务](条文补录1101.lean#L546) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 20 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 23 条 · 分句条件禁止](条文补录601.lean#L196) · [第 24 条 · 明示途径核对](条文补录2701.lean#L194) · [第 25 条 · 周期办理](条文补录1201.lean#L273) · [第 26 条 · 并列两项任务](条文补录1101.lean#L559) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L104) · [28](鄂尔多斯市民营经济促进条例.lean#L11) · [第 29 条 · 并列三项任务](条文补录1101.lean#L572) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 32 条 · 任一情形](条文补录001.lean#L569) · [第 33 条 · 罚款区间](数值规则.lean#L138) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 何时开始施行](条文补录14201.lean#L154) |
| [鄂尔多斯市水资源管理条例](原文/鄂尔多斯市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L441) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 加强工作](条文补录1701.lean#L181) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 并列两项任务](条文补录1101.lean#L585) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 10 条 · 义务](行为规范001.lean#L393) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 12 条 · 条件禁止](条文补录401.lean#L340) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 14 条 · 普遍禁止](条文补录701.lean#L40) · [第 15 条 · 加强工作](条文补录1701.lean#L194) · [16](鄂尔多斯市水资源管理条例.lean#L11) · [第 17 条 · 组织活动](条文补录1701.lean#L207) · [第 18 条 · 禁令和义务分句分别核对](条文补录10301.lean#L44) · [第 19 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 20 条 · 明列事项的承办核对](条文补录14202.lean#L12) · [第 21 条 · 两项禁止](条文补录601.lean#L209) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 23 条 · 条件禁止](条文补录401.lean#L353) · [第 24 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 25 条 · 直接负责事项](条文补录801.lean#L206) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [27](鄂尔多斯市水资源管理条例.lean#L29) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 29 条 · 条件义务](条文补录401.lean#L366) · [第 30 条 · 及时办理](条文补录1201.lean#L286) · [第 31 条 · 并列四项任务](条文补录1101.lean#L598) · [第 32 条 · 编制文件](条文补录1601.lean#L376) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 34 条 · 条件禁止](条文补录401.lean#L379) · [第 35 条 · 条件许可行为](条文补录901.lean#L116) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 37 条 · 义务](行为规范001.lean#L397) · [第 38 条 · 并列三项任务](条文补录1101.lean#L611) · [第 39 条 · 推进职责核对](条文补录2801.lean#L182) · [第 40 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 41 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 42 条 · 义务](行为规范001.lean#L401) · [第 43 条 · 行动优先性核对](条文补录2501.lean#L182) · [第 44 条 · 义务](行为规范001.lean#L405) · [第 45 条 · 办理程度核对](条文补录2501.lean#L195) · [第 46 条 · 分句条件义务](条文补录601.lean#L235) · [第 47 条 · 办理程度核对](条文补录2501.lean#L208) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 49 条 · 任一情形](条文补录001.lean#L588) · [第 50 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 51 条 · 罚款区间](数值规则.lean#L151) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 53 条 · 何时开始施行](条文补录001.lean#L608) |
| [鄂尔多斯市海绵城市建设管理条例](原文/鄂尔多斯市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L458) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 加强工作](条文补录1701.lean#L220) · [5](鄂尔多斯市海绵城市建设管理条例.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L624) · [第 7 条 · 会同办理](条文补录1201.lean#L299) · [第 8 条 · 义务](行为规范001.lean#L412) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 11 条 · 办理程度核对](条文补录2501.lean#L221) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 13 条 · 分句条件义务](条文补录601.lean#L248) · [第 14 条 · 标准规范核对](条文补录1401.lean#L156) · [第 15 条 · 条件禁止](条文补录401.lean#L392) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L216) · [第 18 条 · 分项义务](条文补录301.lean#L475) · [第 19 条 · 禁止行为](条文补录001.lean#L621) · [第 20 条 · 并列行为核对](条文补录2301.lean#L222) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 24 条 · 义务](行为规范001.lean#L416) · [第 25 条 · 办理程度核对](条文补录2501.lean#L234) · [26](鄂尔多斯市海绵城市建设管理条例.lean#L37) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 28 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 29 条 · 何时开始施行](条文补录001.lean#L639) |
| [鄂尔多斯市生态环境保护条例](原文/鄂尔多斯市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L494) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 4 条 · 鼓励事项](条文补录1501.lean#L278) · [第 5 条 · 义务](行为规范001.lean#L423) · [第 6 条 · 并列两项任务](条文补录1101.lean#L637) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 8 条 · 义务](行为规范001.lean#L427) · [第 9 条 · 条件义务](条文补录401.lean#L405) · [第 10 条 · 逐年办理](条文补录1201.lean#L325) · [第 11 条 · 义务](行为规范001.lean#L431) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 13 条 · 义务](行为规范001.lean#L435) · [第 14 条 · 衔接关系核对](条文补录2701.lean#L207) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 16 条 · 义务](行为规范001.lean#L439) · [第 17 条 · 义务](行为规范001.lean#L443) · [第 18 条 · 义务](行为规范001.lean#L447) · [第 19 条 · 并列四项任务](条文补录1101.lean#L650) · [第 20 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 24 条 · 义务](行为规范001.lean#L451) · [第 25 条 · 明示途径核对](条文补录2701.lean#L233) · [第 26 条 · 周期办理](条文补录1201.lean#L338) · [第 27 条 · 分句条件义务](条文补录601.lean#L261) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 31 条 · 阶段义务](条文补录501.lean#L119) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 33 条 · 义务](行为规范001.lean#L455) · [34](鄂尔多斯市生态环境保护条例.lean#L61) · [第 35 条 · 义务](行为规范001.lean#L459) · [第 36 条 · 义务](行为规范001.lean#L463) · [第 37 条 · 义务](行为规范001.lean#L467) · [第 38 条 · 规定要求核对](条文补录1401.lean#L169) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [42](鄂尔多斯市生态环境保护条例.lean#L71) · [第 43 条 · 加强工作](条文补录1701.lean#L233) · [第 44 条 · 义务](行为规范001.lean#L471) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [46](鄂尔多斯市生态环境保护条例.lean#L81) · [第 47 条 · 条件下的义务与禁止](条文补录601.lean#L274) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L143) · [49](鄂尔多斯市生态环境保护条例.lean#L91) · [第 50 条 · 加强工作](条文补录1701.lean#L246) · [第 51 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [52](鄂尔多斯市生态环境保护条例.lean#L11) · [第 53 条 · 加强工作](条文补录1701.lean#L259) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 55 条 · 罚款区间](数值规则.lean#L164) · [第 56 条 · 罚款区间](条文补录001.lean#L652) · [57](鄂尔多斯市生态环境保护条例.lean#L30) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 59 条 · 何时开始施行](条文补录14201.lean#L168) |
| [鄂尔多斯市电梯安全管理条例](原文/鄂尔多斯市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L510) · [第 3 条 · 加强工作](条文补录1701.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 义务](行为规范001.lean#L478) · [第 6 条 · 鼓励事项](条文补录1501.lean#L292) · [7](鄂尔多斯市电梯安全管理条例.lean#L11) · [第 8 条 · 规定要求核对](条文补录1401.lean#L182) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L252) · [第 12 条 · 分句条件义务](条文补录601.lean#L287) · [第 13 条 · 义务](行为规范001.lean#L482) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 15 条 · 阶段义务](条文补录501.lean#L132) · [16](鄂尔多斯市电梯安全管理条例.lean#L33) · [第 17 条 · 清单义务适用](条文补录2001.lean#L139) · [第 18 条 · 鼓励事项](条文补录1501.lean#L306) · [第 19 条 · 任一情形](条文补录001.lean#L665) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 21 条 · 书面方式](条文补录1201.lean#L351) · [第 22 条 · 列举情形之一](条文补录301.lean#L527) · [第 23 条 · 期限余量](数值规则.lean#L177) · [第 24 条 · 工作日数余量](条文补录001.lean#L682) · [第 25 条 · 直接负责事项](条文补录801.lean#L236) · [第 26 条 · 制定编制主体](条文补录2201.lean#L51) · [第 27 条 · 规定要求核对](条文补录1401.lean#L195) · [第 28 条 · 条件许可行为](条文补录901.lean#L129) · [第 29 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 30 条 · 鼓励事项](条文补录1501.lean#L320) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 加强工作](条文补录1701.lean#L285) · [第 33 条 · 并列义务](条文补录401.lean#L418) · [第 34 条 · 任一情形](条文补录001.lean#L701) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 38 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 39 条 · 立即办理](条文补录1201.lean#L364) · [第 40 条 · 阶段义务](条文补录501.lean#L145) · [第 41 条 · 阶段义务](条文补录501.lean#L158) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L166) · [第 43 条 · 罚款区间](条文补录001.lean#L718) · [第 44 条 · 罚款区间](条文补录001.lean#L731) · [第 45 条 · 罚款区间](条文补录001.lean#L744) · [第 46 条 · 罚款区间](条文补录001.lean#L757) · [第 47 条 · 罚款区间](条文补录001.lean#L777) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 49 条 · 罚款区间](条文补录001.lean#L793) · [第 50 条 · 责令事项核对](条文补录2601.lean#L54) · [第 51 条 · 罚款区间](条文补录001.lean#L810) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 53 条 · 何时开始施行](条文补录14201.lean#L182) |
| [鄂尔多斯市绿色矿山建设管理条例](原文/鄂尔多斯市绿色矿山建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 标准规范核对](条文补录1401.lean#L208) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 8 条 · 协调关系核对](条文补录2701.lean#L259) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L441) · [10](鄂尔多斯市绿色矿山建设管理条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 条件义务](条文补录401.lean#L444) · [第 13 条 · 义务](行为规范001.lean#L489) · [第 14 条 · 义务](行为规范001.lean#L493) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 17 条 · 义务](行为规范001.lean#L497) · [第 18 条 · 义务](行为规范001.lean#L501) · [第 19 条 · 义务](行为规范001.lean#L505) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 清单义务适用](条文补录2001.lean#L153) · [第 22 条 · 分句条件义务](条文补录601.lean#L313) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 24 条 · 义务](行为规范001.lean#L509) · [第 25 条 · 及时办理](条文补录1201.lean#L377) · [第 26 条 · 义务](行为规范001.lean#L513) · [第 27 条 · 并列行为核对](条文补录2301.lean#L236) · [第 28 条 · 义务](行为规范001.lean#L517) · [第 29 条 · 义务](行为规范001.lean#L521) · [第 30 条 · 义务](行为规范001.lean#L525) · [第 31 条 · 义务](行为规范001.lean#L529) · [第 32 条 · 义务](行为规范001.lean#L533) · [第 33 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 36 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 38 条 · 义务](行为规范001.lean#L537) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 40 条 · 义务](行为规范001.lean#L541) · [第 41 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 43 条 · 罚款区间](数值规则.lean#L190) · [第 44 条 · 限期指令核对](条文补录2601.lean#L68) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 46 条 · 何时开始施行](条文补录14201.lean#L196) |
| [鄂尔多斯市阿尔巴斯绒山羊保护条例](原文/鄂尔多斯市阿尔巴斯绒山羊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L548) · [3](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L53) · [4](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [6](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L67) · [第 7 条 · 并列两项任务](条文补录1101.lean#L663) · [第 8 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [10](鄂尔多斯市阿尔巴斯绒山羊保护条例.lean#L27) · [第 11 条 · 并列义务](条文补录401.lean#L457) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 13 条 · 并列四项任务](条文补录1101.lean#L676) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 17 条 · 加强工作](条文补录1701.lean#L298) · [第 18 条 · 并列四项任务](条文补录1101.lean#L689) · [第 19 条 · 并列义务](条文补录401.lean#L470) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 22 条 · 并列两项任务](条文补录1101.lean#L702) · [第 23 条 · 并列四项任务](条文补录1101.lean#L715) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 25 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 28 条 · 加强工作](条文补录1701.lean#L311) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 30 条 · 罚款区间](数值规则.lean#L203) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 32 条 · 何时开始施行](条文补录001.lean#L826) |
| [鄂尔多斯市集中式饮用水水源保护条例](原文/鄂尔多斯市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L566) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 并列两项任务](条文补录1101.lean#L728) · [第 7 条 · 并列义务](条文补录401.lean#L483) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 9 条 · 规定要求核对](条文补录1401.lean#L221) · [第 10 条 · 制定编制主体](条文补录2201.lean#L64) · [第 11 条 · 条件义务](条文补录401.lean#L496) · [第 12 条 · 义务](行为规范001.lean#L548) · [第 13 条 · 公示公开要求](条文补录2401.lean#L89) · [第 14 条 · 标准规范核对](条文补录1401.lean#L234) · [第 15 条 · 制定编制主体](条文补录2201.lean#L77) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 禁止行为](条文补录001.lean#L839) · [第 19 条 · 分项禁止](条文补录301.lean#L583) · [第 20 条 · 分项禁止](条文补录301.lean#L605) · [第 21 条 · 明示途径核对](条文补录2701.lean#L298) · [第 22 条 · 规划方案核对](条文补录1401.lean#L247) · [第 23 条 · 并列两项任务](条文补录1101.lean#L741) · [第 24 条 · 公示公开要求](条文补录2401.lean#L102) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 26 条 · 义务](行为规范001.lean#L552) · [27](鄂尔多斯市集中式饮用水水源保护条例.lean#L11) · [第 28 条 · 分项义务](条文补录301.lean#L626) · [第 29 条 · 分项义务](条文补录301.lean#L648) · [第 30 条 · 分项义务](条文补录301.lean#L669) · [第 31 条 · 义务](行为规范001.lean#L556) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L194) · [第 33 条 · 罚款区间](数值规则.lean#L216) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 35 条 · 何时开始施行](条文补录14201.lean#L210) |
| [鄂尔多斯市黄河河道管理条例](原文/鄂尔多斯市黄河河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L324) · [5](鄂尔多斯市黄河河道管理条例.lean#L11) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 7 条 · 标准规范核对](条文补录1401.lean#L260) · [第 8 条 · 并列行为核对](条文补录2301.lean#L250) · [第 9 条 · 阶段义务](条文补录501.lean#L171) · [第 10 条 · 条件禁止](条文补录401.lean#L522) · [第 11 条 · 条件禁止](条文补录401.lean#L535) · [第 12 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 13 条 · 条件义务](条文补录401.lean#L548) · [第 14 条 · 组织职责核对](条文补录2801.lean#L221) · [第 15 条 · 加强工作](条文补录1701.lean#L337) · [第 16 条 · 义务](行为规范001.lean#L563) · [第 17 条 · 分项禁止](条文补录301.lean#L692) · [第 18 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 20 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 22 条 · 义务](行为规范001.lean#L567) · [第 23 条 · 义务](行为规范001.lean#L571) · [第 24 条 · 数量上限](条文补录101.lean#L154) · [第 25 条 · 分项义务](条文补录301.lean#L715) · [第 26 条 · 并列两项任务](条文补录1101.lean#L754) · [第 27 条 · 规定要求核对](条文补录1401.lean#L273) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 29 条 · 加强工作](条文补录1701.lean#L350) · [第 30 条 · 制度建设动作核对](条文补录7201.lean#L71) · [31](鄂尔多斯市黄河河道管理条例.lean#L59) · [第 32 条 · 条件义务](条文补录401.lean#L561) · [第 33 条 · 公示公开要求](条文补录2401.lean#L115) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L493) · [35](鄂尔多斯市黄河河道管理条例.lean#L28) · [第 36 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 37 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 38 条 · 罚款区间](数值规则.lean#L229) · [第 39 条 · 罚款区间](条文补录001.lean#L858) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 41 条 · 何时开始施行](条文补录14201.lean#L224) |
