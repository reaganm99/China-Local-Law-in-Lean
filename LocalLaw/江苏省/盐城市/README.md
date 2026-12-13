# 盐城市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,228 / 1,228 个可计条号，其中 1,204 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [盐城市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第十条　市、县（市、区）人民政府及其有关部门应当按照国家和省相关规定，落实“证照分离”改革措施；除法律、法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件。

[第 10 条 · 涉企经营许可作为企业登记前置条件的禁止及例外 · 查看 Lean 形式化](盐城市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉企经营许可作为企业登记前置条件的禁止及例外。涉企经营许可事项不得作为企业登记的前置条件，法律、法规另有规定的除外。 -/
def licencePrerequisiteProhibited
    (enterpriseOperatingLicence usedForRegistrationPrerequisite statutoryException : Bool) : Bool :=
  enterpriseOperatingLicence && usedForRegistrationPrerequisite && !statutoryException

theorem licencePrerequisiteProhibitedWithoutException (statutoryException : Bool) :
    licencePrerequisiteProhibited true true statutoryException = !statutoryException := by
  cases statutoryException <;> rfl

example : licencePrerequisiteProhibited true true false = true := rfl
example : licencePrerequisiteProhibited true true true = false := rfl
```

</details>

> 第二十八条　政务服务事项应当按照国家和省有关规定纳入一体化政务服务平台办理，实行“一网通办”，法律、法规另有规定的除外。
> 有多个办理渠道的政务服务事项，经营主体有权自主选择办理渠道，除法律、法规另有规定外，不得限定办理渠道。

[第 28 条 · 第二款多个办理渠道时限制渠道的禁止 · 查看 Lean 形式化](盐城市优化营商环境条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款多个办理渠道时限制渠道的禁止。同一政务服务事项有多个办理渠道时，经营主体有权自主选择；法律、法规没有另作规定的，不得限定办理渠道。 -/
def channelRestrictionProhibited (multipleChannels statutoryException : Bool) : Bool :=
  multipleChannels && !statutoryException

theorem channelRestrictionProhibitedForMultipleChannels (statutoryException : Bool) :
    channelRestrictionProhibited true statutoryException = !statutoryException := by
  cases statutoryException <;> rfl

example : channelRestrictionProhibited true false = true := rfl
example : channelRestrictionProhibited true true = false := rfl
```

</details>

> 第四十二条　传承盐商文化，践行盐商理念，拓展“盐商服务卡”功能，激发和弘扬新时代企业家精神，营造鼓励创新创业和亲商安商的社会氛围。

[第 42 条 · 盐商文化与企业服务政策 · 查看 Lean 形式化](盐城市优化营商环境条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盐商文化与企业服务政策。传承盐商文化、拓展盐商服务卡功能、营造鼓励创新创业的环境 -/
def saltMerchantServicesPolicy (preservesSaltMerchantCulture expandsBusinessServiceCard supportsInnovationAndEntrepreneurship : Bool) : Bool :=
  preservesSaltMerchantCulture && expandsBusinessServiceCard && supportsInnovationAndEntrepreneurship

theorem saltMerchantServicesPolicyBoundary :
    saltMerchantServicesPolicy true true true = true ∧ saltMerchantServicesPolicy true true false = false := by decide

example : saltMerchantServicesPolicy true true true = true := by decide
example : saltMerchantServicesPolicy true true false = false := by decide
```

</details>

### [盐城市停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第二十六条　住宅小区物业管理区域内规划用于停放机动车的车位、车库，应当首先满足业主的停车需求。用于出售或者出租的，应当优先出售或者出租给业主。规划用于机动车停放的车位、车库尚未出售的，业主要求承租车位、车库的，建设单位不得只售不租。
> 禁止在住宅小区业主共有的停车泊位、道路或者其他场地擅自设置地桩、地锁等障碍物，但是依法取得专属使用权的除外。

[第 26 条 · 第二款 · 查看 Lean 形式化](盐城市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。住宅小区业主共有的泊位、道路或其他场地，禁止擅自设置地桩、地锁等障碍物，依法取得专属使用权的除外。 -/
def obstacleProhibited (commonArea unauthorizedObstacle lawfulExclusiveUse : Bool) : Bool :=
  commonArea && unauthorizedObstacle && !lawfulExclusiveUse

theorem exclusive_use_exception (commonArea unauthorizedObstacle : Bool) :
    obstacleProhibited commonArea unauthorizedObstacle true = false := by
  simp [obstacleProhibited]

example : obstacleProhibited true true false = true := by decide
example : obstacleProhibited false true false = false := by decide
```

</details>

> 第二十八条　因紧急情况或者举办大型活动，公共停车场不能满足社会停车需求时，公安机关交通管理部门可以要求公共建筑物配建的停车场向社会开放。

[第 28 条 · 全条 · 查看 Lean 形式化](盐城市停车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。因紧急情况或者举办大型活动，且公共停车场无法满足社会停车需求时，公安机关交通管理部门可以要求公共建筑物配建停车场向社会开放。 -/
def mayRequirePublicOpening (emergency largeEvent publicParkingInsufficient
    accessoryToPublicBuilding : Bool) : Bool :=
  (emergency || largeEvent) && publicParkingInsufficient && accessoryToPublicBuilding

theorem parking_shortfall_required (emergency largeEvent accessoryToPublicBuilding : Bool) :
    mayRequirePublicOpening emergency largeEvent false accessoryToPublicBuilding = false := by
  simp [mayRequirePublicOpening]

example : mayRequirePublicOpening false true true true = true := by decide
example : mayRequirePublicOpening false false true true = false := by decide
```

</details>

### [盐城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de)

索引公布日 2022-10-10，施行日 2023-03-01。

> 第四条　市、县（市、区）人民政府应当加强对养犬管理工作的领导，将其纳入社会治理工作体系，建立养犬管理联席会议制度，协调解决养犬管理工作中的问题，并将所需经费列入本级财政预算。
> 镇人民政府、街道办事处应当将养犬管理工作纳入城乡网格化管理，组织协调村民委员会、居民委员会做好本辖区内流浪犬只的控制和处置工作，组织养犬人做好犬只防疫工作，协助有关部门做好犬只登记管理等工作。

[第 4 条 · 市、县（市、区）人民政府的统筹职责 · 查看 Lean 形式化](盐城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府的统筹职责。市、县（市、区）人民政府均须将养犬管理纳入社会治理工作体系、建立联席会议制度，并将所需经费列入本级财政预算。本模型取这三项要求。 -/
def dogGovernanceArrangementsMet (includedInGovernance jointConference budgeted : Bool) : Bool :=
  includedInGovernance && jointConference && budgeted

theorem dogGovernanceNeedsAllThreeArrangements (included conference budget : Bool) :
    dogGovernanceArrangementsMet included conference budget = true ↔
      included = true ∧ conference = true ∧ budget = true := by
  cases included <;> cases conference <;> cases budget <;> decide

example : dogGovernanceArrangementsMet true true true = true := by decide
example : dogGovernanceArrangementsMet true true false = false := by decide
```

</details>

> 第十九条　公安机关、农业农村部门应当为犬只登记、免疫等提供便民服务，向社会公布养犬登记办理地点、狂犬病疫苗接种定点机构，逐步实现在同一场所办理狂犬病疫苗接种和养犬登记等业务。

[第 19 条 · 公布办理地点 · 查看 Lean 形式化](盐城市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公布办理地点。核查登记地点及指定机构是否均向社会公布。 -/
def publishedDogServiceLocations (registrationLocationPublished designatedInstitutionPublished : Bool) : Bool :=
  registrationLocationPublished && designatedInstitutionPublished

theorem publishedDogServiceLocationsCriterion (registrationLocationPublished designatedInstitutionPublished : Bool) : publishedDogServiceLocations registrationLocationPublished designatedInstitutionPublished = true ↔ registrationLocationPublished = true ∧ designatedInstitutionPublished = true := by
  simp [publishedDogServiceLocations, Bool.and_eq_true]

example : publishedDogServiceLocations true true = true := by decide
example : publishedDogServiceLocations true false = false := by decide
```

</details>

> 第二十八条　养犬人发现饲养的犬只染疫或者疑似染疫的，应当立即向所在地农业农村部门或者动物疫病预防控制机构报告，并采取隔离等控制措施，协助有关部门和机构依法处置。

[第 28 条 · 立即报告 · 查看 Lean 形式化](盐城市养犬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立即报告。养犬人发现染疫或疑似染疫均触发立即报告义务。 -/
def owesImmediateDogReport (keeper foundInfection foundSuspectedInfection : Bool) : Bool :=
  keeper && (foundInfection || foundSuspectedInfection)

theorem owesImmediateDogReportCriterion (keeper foundInfection foundSuspectedInfection : Bool) : owesImmediateDogReport keeper foundInfection foundSuspectedInfection = true ↔ keeper = true ∧ (foundInfection = true ∨ foundSuspectedInfection = true) := by
  simp [owesImmediateDogReport, Bool.and_eq_true, Bool.or_eq_true]

example : owesImmediateDogReport true false true = true := by decide
example : owesImmediateDogReport false true true = false := by decide
```

</details>

> 第四十五条　本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的，依照其规定执行。
> 本条例规定由公安机关实施的行政处罚中，警告、五百元以下罚款的行政处罚可以由公安派出所决定。

[第 45 条 · 公安派出所决定警告或小额罚款的权限 · 查看 Lean 形式化](盐城市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安派出所决定警告或小额罚款的权限。本条例由公安机关实施的处罚中，警告及五百元以下罚款可以由公安派出所决定。依相对集中行政处罚权规定由其他执法主体实施的，依该规定办理。 -/
inductive DogManagementPenalty where
  | warning
  | fine (yuan : Nat)
  | other

def policeStationMayDecideDogPenalty (implementedByPublicSecurity : Bool)
    (penalty : DogManagementPenalty) : Bool :=
  implementedByPublicSecurity && (match penalty with
    | .warning => true
    | .fine yuan => decide (yuan ≤ 500)
    | .other => false)

theorem dogPenaltyFineIncludesFiveHundred :
    policeStationMayDecideDogPenalty true (.fine 500) = true := by decide

example : policeStationMayDecideDogPenalty true (.fine 501) = false := by decide
example : policeStationMayDecideDogPenalty true .warning = true := by decide
example : policeStationMayDecideDogPenalty false .warning = false := by decide
```

</details>

### [盐城市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第十九条　未达到规划要求和建设标准或者拒不移交养老服务设施的，由自然资源和规划、住房和城乡建设、民政等部门按照职责责令限期整改，未按照要求整改的，建设单位不得组织竣工验收。

[第 19 条 · 养老服务设施整改与竣工验收 · 查看 Lean 形式化](盐城市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施整改与竣工验收。设施不符合规划或建设标准或拒不移交的，按职责责令限期整改。被责令整改后未按要求整改的，建设单位不得组织竣工验收。 -/
def rectificationTrigger (planningOk standardsOk refusedTransfer : Bool) : Prop :=
  planningOk = false ∨ standardsOk = false ∨ refusedTransfer = true

def acceptanceBar (ordered corrected : Bool) : Prop :=
  ordered = true ∧ corrected = false

theorem refusedTransferTriggersRectification (planningOk standardsOk : Bool) :
    rectificationTrigger planningOk standardsOk true := Or.inr (Or.inr rfl)

example : rectificationTrigger true false false := Or.inr (Or.inl rfl)
example : ¬ rectificationTrigger true true false := by
  unfold rectificationTrigger
  decide
example : acceptanceBar true false := ⟨rfl, rfl⟩
example : ¬ acceptanceBar true true := by
  intro h
  cases h.2
```

</details>

> 第六十条　推动人工智能、物联网、云计算、大数据等信息技术在养老服务领域的应用，重点扶持安全防护、照料护理、健康促进、精神慰藉等领域的智能产品、服务及支持平台，提升老年人生活品质。

[第 60 条 · 智慧养老重点扶持范围 · 查看 Lean 形式化](盐城市养老服务条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧养老重点扶持范围。养老领域重点扶持安全防护、照料护理、健康促进、精神慰藉等智慧产品服务平台 -/
def smartElderCareSupport (digitalElderCare safetyProtection careServices healthPromotion emotionalSupport smartProduct service supportingPlatform : Bool) : Bool :=
  digitalElderCare && (safetyProtection || careServices || healthPromotion || emotionalSupport) && (smartProduct || service || supportingPlatform)

theorem smartElderCareSupportBoundary :
    smartElderCareSupport true true true true true true true true = true ∧ smartElderCareSupport false true true true true true true true = false := by decide

example : smartElderCareSupport true true true true true true true true = true := by decide
example : smartElderCareSupport false true true true true true true true = false := by decide
```

</details>

> 第六十五条　市、县（市、区）人民政府应当为本市户籍老年人提供意外伤害保险，向本市户籍八十周岁以上老年人发放尊老金。
> 支持养老机构投保养老机构综合责任保险，提升运营风险保障水平，政府予以适当补贴。

[第 65 条 · 本市户籍老年人的意外险和尊老金 · 查看 Lean 形式化](盐城市养老服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市户籍老年人的意外险和尊老金。本市户籍老年人享有政府提供的意外伤害保险，其中年满八十周岁的发放尊老金。 -/
def accidentInsurance (localRegistration elderly : Bool) : Prop :=
  localRegistration = true ∧ elderly = true

def seniorAllowance (localRegistration : Bool) (age : Nat) : Prop :=
  localRegistration = true ∧ 80 ≤ age

theorem localElderAtEightyQualifies : seniorAllowance true 80 :=
  ⟨rfl, Nat.le_refl 80⟩

example : seniorAllowance true 81 := by
  unfold seniorAllowance
  decide
example : ¬ seniorAllowance true 79 := by
  unfold seniorAllowance
  decide
example : ¬ seniorAllowance false 90 := by
  unfold seniorAllowance
  decide
```

</details>

### [盐城市农作物秸秆综合利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第七条　镇人民政府和街道办事处负责组织实施本行政区域内秸秆综合利用、禁止露天焚烧和随意弃置秸秆工作，指导村民委员会、居民委员会开展工作，协助上级人民政府有关部门依法履行监督管理职责。

[第 7 条 · 镇政府和街道办事处的属地工作 · 查看 Lean 形式化](盐城市农作物秸秆综合利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇政府和街道办事处的属地工作。镇人民政府和街道办事处负责组织实施本行政区域内的秸秆综合利用、禁止露天焚烧和随意弃置工作 -/
inductive LocalOffice where
  | townGovernment | subdistrictOffice | other

def strawWorkOrganizationRequired (office : LocalOffice) (withinJurisdiction : Bool) : Bool :=
  match office with
  | .townGovernment | .subdistrictOffice => withinJurisdiction
  | .other => false

theorem organizingDutiesFollowTerritory (withinJurisdiction : Bool) :
    strawWorkOrganizationRequired .townGovernment withinJurisdiction = withinJurisdiction ∧
    strawWorkOrganizationRequired .subdistrictOffice withinJurisdiction = withinJurisdiction :=
  ⟨rfl, rfl⟩

example : strawWorkOrganizationRequired .townGovernment true = true := rfl
example : strawWorkOrganizationRequired .subdistrictOffice false = false := rfl
example : strawWorkOrganizationRequired .other true = false := rfl
```

</details>

> 第十九条　市、县（市、区）人民政府生态环境部门会同农业农村、城市管理等部门加强对禁止露天焚烧和随意弃置秸秆的监督管理，加大实时监测和执法力度。

[第 19 条 · 行政监督主体和事项 · 查看 Lean 形式化](盐城市农作物秸秆综合利用条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政监督主体和事项。市、县级生态环境部门牵头协同有关部门，监督禁止露天焚烧和随意弃置秸秆。 -/
def withinStrawOversight (environmentDepartment outdoorBurning arbitraryDisposal : Bool) : Bool :=
  environmentDepartment && (outdoorBurning || arbitraryDisposal)

theorem withinStrawOversightCriterion (environmentDepartment outdoorBurning arbitraryDisposal : Bool) : withinStrawOversight environmentDepartment outdoorBurning arbitraryDisposal = true ↔ environmentDepartment = true ∧ (outdoorBurning = true ∨ arbitraryDisposal = true) := by
  simp [withinStrawOversight, Bool.and_eq_true, Bool.or_eq_true]

example : withinStrawOversight true false true = true := by decide
example : withinStrawOversight false true true = false := by decide
```

</details>

> 第二十七条　市、县（市、区）人民政府应当将下列秸秆综合利用项目纳入政策优惠和资金补助范围：
> （一）购置秸秆综合利用设备；
> （二）建设秸秆收贮中心（站）；
> （三）研发和推广秸秆综合利用技术和设备；
> （四）利用秸秆作为肥料、燃料、饲料、基料和工业原料。

[第 27 条 · 政策优惠和资金补助范围 · 查看 Lean 形式化](盐城市农作物秸秆综合利用条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策优惠和资金补助范围。市、县（市、区）人民政府应当将条文列举的四类项目纳入政策优惠和资金补助范围 -/
inductive SupportGovernment where
  | municipality | countyLevel | other

inductive StrawProject where
  | equipmentPurchase | collectionStorageCenter | technologyOrEquipmentPromotion
  | designatedUses | other

def strawProjectCoverageRequired (government : SupportGovernment) (project : StrawProject) : Bool :=
  match government, project with
  | .other, _ | _, .other => false
  | _, _ => true

theorem listedProjectsRequireCoverage (project : StrawProject) (listed : project ≠ .other) :
    strawProjectCoverageRequired .municipality project = true ∧
    strawProjectCoverageRequired .countyLevel project = true := by
  cases project <;> simp_all [strawProjectCoverageRequired]

example : strawProjectCoverageRequired .countyLevel .collectionStorageCenter = true := rfl
example : strawProjectCoverageRequired .municipality .other = false := rfl
example : strawProjectCoverageRequired .other .equipmentPurchase = false := rfl
```

</details>

> 第二十八条　对在秸秆综合利用、禁止露天焚烧和随意弃置秸秆工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。

[第 28 条 · 表彰奖励对象 · 查看 Lean 形式化](盐城市农作物秸秆综合利用条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励对象。单位或个人在规定工作中做出突出贡献的，按国家和省有关规定给予表彰奖励。 -/
def withinStrawRecognition (unit person outstandingContribution : Bool) : Bool :=
  (unit || person) && outstandingContribution

theorem withinStrawRecognitionCriterion (unit person outstandingContribution : Bool) : withinStrawRecognition unit person outstandingContribution = true ↔ (unit = true ∨ person = true) ∧ outstandingContribution = true := by
  simp [withinStrawRecognition, Bool.and_eq_true, Bool.or_eq_true]

example : withinStrawRecognition false true true = true := by decide
example : withinStrawRecognition true false false = false := by decide
```

</details>

### [盐城市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77)

索引公布日 2024-04-07，施行日 2024-04-15。

> 第三十三条　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。

[第 33 条 · 交付表决前撤回法规案 · 查看 Lean 形式化](盐城市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决前撤回法规案。已列入市人民代表大会会议议程的法规案，在交付表决前由提案人要求撤回，书面说明理由、经主席团同意并向大会报告后终止审议。 -/
def endsDeliberationByWithdrawal
    (onAgenda beforeVote requested writtenReasons presidiumConsent reported : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && presidiumConsent && reported

theorem withdrawalRequiresPresidiumConsent :
    endsDeliberationByWithdrawal true true true true false true = false := by decide

example : endsDeliberationByWithdrawal true true true true true true = true := by decide
example : endsDeliberationByWithdrawal true true true false true true = false := by decide
```

</details>

> 第五十七条　市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释；作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见：
> （一）地方性法规的规定需要进一步明确具体含义的；
> （二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
> 常务委员会对地方性法规的解释，同地方性法规具有同等效力。

[第 57 条 · 地方性法规解释的触发条件 · 查看 Lean 形式化](盐城市制定地方性法规条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释的触发条件。市人民代表大会及其常务委员会制定的法规，规定的具体含义需要进一步明确，或者制定后出现新情况且需明确适用依据时，由常务委员会解释，作出解释前应征求省人大常委会法制工作委员会意见。 -/
def needsStandingCommitteeInterpretation
    (cityEnactment meaningNeedsClarification newCircumstance basisNeedsClarification : Bool) :
    Bool :=
  cityEnactment && (meaningNeedsClarification || (newCircumstance && basisNeedsClarification))

theorem newCircumstanceAloneInsufficient (cityEnactment : Bool) :
    needsStandingCommitteeInterpretation cityEnactment false true false = false := by
  cases cityEnactment <;> decide

example : needsStandingCommitteeInterpretation true true false false = true := by decide
example : needsStandingCommitteeInterpretation true false true true = true := by decide
example : needsStandingCommitteeInterpretation true false false true = false := by decide
```

</details>

### [盐城市反食品浪费规定](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4)

索引公布日 2025-10-17，施行日 2025-12-01。

> 第三条　反食品浪费工作应当坚持政府主导、部门协同、行业推进、公众参与、社会监督的原则。

[第 3 条 · 反食品浪费工作的原则 · 查看 Lean 形式化](盐城市反食品浪费规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 反食品浪费工作的原则。政府主导、部门协同、行业推进、公众参与、社会监督须同时满足 -/
def observesWastePreventionPrinciples (governmentLeadership departmentalCoordination
    industryPromotion publicParticipation socialOversight : Bool) : Bool :=
  governmentLeadership && departmentalCoordination && industryPromotion &&
    publicParticipation && socialOversight

theorem principlesStillRequireSocialOversight (socialOversight : Bool) :
    observesWastePreventionPrinciples true true true true socialOversight = socialOversight := by
  rfl

example : observesWastePreventionPrinciples true true true true true = true := by decide
example : observesWastePreventionPrinciples true true true true false = false := by decide
```

</details>

### [盐城市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb)

索引公布日 2021-06-09，施行日 2021-07-01。

> 第二十四条　因城市总体规划、控制性详细规划调整，或者因重大基础设施、公共服务设施建设需要调整用地的，建设单位或者个人应当向市或者县（市）人民政府城乡规划主管部门申请变更规划条件。

[第 24 条 · 规划条件变更申请 · 查看 Lean 形式化](盐城市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划条件变更申请。用地需因城市总体规划调整、控制性详细规划调整、重大基础设施建设或公共服务设施建设而调整时，建设单位或者个人应申请变更规划条件。 -/
def planningChangeApplication (landAdjustment cityPlanChanged detailedPlanChanged
    majorInfrastructure publicServiceFacilities : Bool) : Bool :=
  landAdjustment && (cityPlanChanged || detailedPlanChanged || majorInfrastructure ||
    publicServiceFacilities)

theorem planningChangeApplicationRequired (landAdjustment cityPlanChanged detailedPlanChanged
    majorInfrastructure publicServiceFacilities : Bool) :
    planningChangeApplication landAdjustment cityPlanChanged detailedPlanChanged
      majorInfrastructure publicServiceFacilities = true ↔
      landAdjustment = true ∧ (cityPlanChanged = true ∨ detailedPlanChanged = true ∨
        majorInfrastructure = true ∨ publicServiceFacilities = true) := by
  cases landAdjustment <;> cases cityPlanChanged <;> cases detailedPlanChanged <;>
    cases majorInfrastructure <;> cases publicServiceFacilities <;> decide

example : planningChangeApplication true false true false false = true := by decide
example : planningChangeApplication false true false false false = false := by decide
```

</details>

> 第三十五条　农村村民在村庄规划区范围内的农村集体土地上自建住房的，应当向镇人民政府或者街道办事处提交宅基地使用证明或者房屋权属证明、村民委员会意见、新建住房相关图件等有效证明文件，由市或者县（市）人民政府城乡规划主管部门核发乡村建设规划许可证。
> 农村村民在城市、镇规划区内的农村集体土地上自建住房的，应当由市或者县（市）人民政府城乡规划主管部门核发建设工程规划许可证，其需要提供的材料和办理程序，按照前款的规定执行。

[第 35 条 · 两款自建住房申请材料 · 查看 Lean 形式化](盐城市城乡规划条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款自建住房申请材料。两款所涉农村集体土地自建住房适用共同的提交材料规则，其中宅基地使用证明与房屋权属证明二选一，并提交村民委员会意见及新建住房相关图件等有效证明文件。 -/
def listedHousingDocuments (homesteadProof ownershipProof villageOpinion housingDrawings : Bool) :
    Bool :=
  (homesteadProof || ownershipProof) && villageOpinion && housingDrawings

theorem listedHousingDocumentsPresent (homesteadProof ownershipProof villageOpinion
    housingDrawings : Bool) :
    listedHousingDocuments homesteadProof ownershipProof villageOpinion housingDrawings = true ↔
      (homesteadProof = true ∨ ownershipProof = true) ∧ villageOpinion = true ∧
        housingDrawings = true := by
  cases homesteadProof <;> cases ownershipProof <;> cases villageOpinion <;>
    cases housingDrawings <;> decide

example : listedHousingDocuments false true true true = true := by decide
example : listedHousingDocuments true false false true = false := by decide
```

</details>

### [盐城市安全生产条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7)

索引公布日 2020-10-09，施行日 2020-12-01。

> 第九条　市、县（市、区）人民政府及其有关部门对在改善安全生产条件、防止和减少生产安全事故、参加抢险救护、报告重大事故隐患、举报安全生产违法行为、研究和推广安全生产科学技术和先进管理经验等方面取得显著成绩的单位和个人，应当给予奖励。

[第 9 条 · 市、县（市、区）人民政府及其有关部门的奖励职责 · 查看 Lean 形式化](盐城市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府及其有关部门的奖励职责。单位或者个人须在条文所列等领域取得显著成绩。 -/
inductive SafetyRecognitionRecipient where
  | organization | individual | other

def safetyRecognitionRequired (recipient : SafetyRecognitionRecipient)
    (coveredAchievementField significantAchievement : Bool) : Bool :=
  match recipient with
  | .organization | .individual => coveredAchievementField && significantAchievement
  | .other => false

theorem safetyRecognitionRequiresAllConditions (recipient : SafetyRecognitionRecipient)
    (covered significant : Bool) :
    safetyRecognitionRequired recipient covered significant = true ↔
    (recipient = .organization ∨ recipient = .individual) ∧
      (covered = true ∧ significant = true) := by
  cases recipient <;> simp [safetyRecognitionRequired]

example : safetyRecognitionRequired .organization true true = true := rfl
example : safetyRecognitionRequired .individual true false = false := rfl
```

</details>

> 第十条　生产经营单位应当具备下列安全生产条件：
> （一）生产经营场所和设施、设备符合安全技术标准以及国家、省相关规定，生产经营布局满足安全防护距离的要求，功能分区布置合理，公共配套设施和安全保障设施配备完善；
> （二）落实全员安全生产责任制，建立全体职工参与的安全生产工作机制，健全安全生产规章制度、安全生产操作规程和应急救援预案；
> （三）保证安全生产所必需的资金投入；
> （四）设置安全生产管理机构，或者配备专、兼职安全生产管理人员；
> （五）主要负责人和安全生产管理人员等具备相应的安全生产知识和管理能力；
> （六）配备符合规定的劳动防护用品；
> （七）法律、法规以及国家标准、行业标准规定的其他条件。

[第 10 条 · 第三、四项 · 查看 Lean 形式化](盐城市安全生产条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三、四项。同时核查资金投入和管理机构或人员配备。 -/
def meetsFundingAndStaffing (funded institution dedicated partTime : Bool) : Bool :=
  funded && (institution || dedicated || partTime)

theorem meetsFundingAndStaffingCriterion (funded institution dedicated partTime : Bool) : meetsFundingAndStaffing funded institution dedicated partTime = true ↔ funded = true ∧ ((institution = true ∨ dedicated = true) ∨ partTime = true) := by
  simp [meetsFundingAndStaffing, Bool.and_eq_true, Bool.or_eq_true]

example : meetsFundingAndStaffing true false false true = true := by decide
example : meetsFundingAndStaffing true false false false = false := by decide
```

</details>

> 第十三条　生产经营单位的技术机构和技术人员应当履行下列安全生产职责：
> （一）参与制定并实施本单位的安全操作规程、安全技术标准，保障产品或者工艺设计符合安全生产要求；
> （二）组织制定并实施本单位安全生产技术措施、隐患整改技术措施、事故应急救援技术措施；
> （三）检查本单位生产经营中存在的事故隐患和安全技术问题并及时组织处理；
> （四）开展安全生产科学技术研究；
> （五）法律、法规规定的其他安全生产职责。

[第 13 条 · 第四项 · 查看 Lean 形式化](盐城市安全生产条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。核查生产经营单位的技术机构或技术人员是否承担安全生产科研职责。 -/
def owesSafetyResearch (unit institution technician : Bool) : Bool :=
  unit && (institution || technician)

theorem owesSafetyResearchCriterion (unit institution technician : Bool) : owesSafetyResearch unit institution technician = true ↔ unit = true ∧ (institution = true ∨ technician = true) := by
  simp [owesSafetyResearch, Bool.and_eq_true, Bool.or_eq_true]

example : owesSafetyResearch true false true = true := by decide
example : owesSafetyResearch false true true = false := by decide
```

</details>

> 第十四条　生产经营单位班组长和现场带班人员应当履行下列安全生产职责：
> （一）布置当班安全生产工作，组织检查确认作业场所、设施、设备、工具以及防护用品等符合要求；
> （二）巡回检查作业环境、安全设施以及生产系统，及时排查并按照规定处理生产安全事故隐患；
> （三）模范遵守安全操作规程，制止和纠正不安全行为。

[第 14 条 · 第一项布置当班工作 · 查看 Lean 形式化](盐城市安全生产条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项布置当班工作。班组长和现场带班人员各须布置当班安全生产工作。 -/
def owesShiftPlanning (unit teamLeader shiftSupervisor : Bool) : Bool :=
  unit && (teamLeader || shiftSupervisor)

theorem owesShiftPlanningCriterion (unit teamLeader shiftSupervisor : Bool) : owesShiftPlanning unit teamLeader shiftSupervisor = true ↔ unit = true ∧ (teamLeader = true ∨ shiftSupervisor = true) := by
  simp [owesShiftPlanning, Bool.and_eq_true, Bool.or_eq_true]

example : owesShiftPlanning true false true = true := by decide
example : owesShiftPlanning true false false = false := by decide
```

</details>

> 第二十八条　危险化学品生产经营单位在设备检修中进行动火作业、动土作业、受限空间作业、盲板抽堵作业、高处作业、吊装作业、临时用电作业、断路作业等，应当遵守有关规定，不得委托不具备相应资质的单位或者个人进行相关作业。
> 鼓励危险化学品生产经营单位对动火作业实施第三方监督。

[第 28 条 · 第一款受托方资质 · 查看 Lean 形式化](盐城市安全生产条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款受托方资质。条款所列检修委托中，受托单位或个人不具备相应资质时触发禁止。 -/
def prohibitedMaintenanceCommission (coveredCommission qualified : Bool) : Bool :=
  coveredCommission && !qualified

theorem prohibitedMaintenanceCommissionCriterion (coveredCommission qualified : Bool) : prohibitedMaintenanceCommission coveredCommission qualified = true ↔ coveredCommission = true ∧ qualified = false := by
  simp [prohibitedMaintenanceCommission, Bool.and_eq_true]

example : prohibitedMaintenanceCommission true false = true := by decide
example : prohibitedMaintenanceCommission true true = false := by decide
```

</details>

> 第二十九条　鼓励和支持危险化学品生产企业的主要负责人、分管安全生产的负责人通过教育培训取得化工类专业大专及以上学历。
> 鼓励危险化学品生产企业优先录用具备中级及以上化工专业技术职称或者化工安全类注册安全工程师资格的人员担任专职安全管理人员；优先录用具备化工职业教育背景或者普通高中及以上学历的人员从事生产性岗位工作，组织其参加危险化学品安全培训并通过专业考核。

[第 29 条 · 第二款专职安全管理人员优先录用 · 查看 Lean 形式化](盐城市安全生产条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专职安全管理人员优先录用。中级及以上化工专业技术职称或相关注册资格是专职岗位优先录用的两条鼓励路径。 -/
def encouragedSafetyHire (coveredEmployer dedicatedRole technicalTitle engineerCredential : Bool) : Bool :=
  coveredEmployer && dedicatedRole && (technicalTitle || engineerCredential)

theorem encouragedSafetyHireCriterion (coveredEmployer dedicatedRole technicalTitle engineerCredential : Bool) : encouragedSafetyHire coveredEmployer dedicatedRole technicalTitle engineerCredential = true ↔ coveredEmployer = true ∧ dedicatedRole = true ∧ (technicalTitle = true ∨ engineerCredential = true) := by
  simp [encouragedSafetyHire, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : encouragedSafetyHire true true false true = true := by decide
example : encouragedSafetyHire true false true true = false := by decide
```

</details>

> 第三十条　任何单位使用危险化学品，应当符合法律、法规的规定和国家标准、行业标准的要求，并根据所使用的危险化学品的种类、危险特性以及使用量和使用方式，建立、健全使用危险化学品的安全管理规章制度和安全操作规程。

[第 30 条 · 使用单位行政合规 · 查看 Lean 形式化](盐城市安全生产条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用单位行政合规。相关法律法规、国家和行业标准的符合性与建立健全两类内部规范是并行要求。 -/
def meetsUseGovernance (laws standards managementRules procedures : Bool) : Bool :=
  laws && standards && managementRules && procedures

theorem meetsUseGovernanceCriterion (laws standards managementRules procedures : Bool) : meetsUseGovernance laws standards managementRules procedures = true ↔ laws = true ∧ standards = true ∧ managementRules = true ∧ procedures = true := by
  simp [meetsUseGovernance, Bool.and_eq_true, and_assoc]

example : meetsUseGovernance true true true true = true := by decide
example : meetsUseGovernance true true false true = false := by decide
```

</details>

> 第五十五条　市、县（市、区）人民政府及其负有安全生产监督管理职责的部门，镇人民政府、街道办事处以及开发区、工业园区、港区等功能区的管理机构应当针对可能发生的生产安全事故的特点和危害，进行风险辨识和评估，制定相应的生产安全事故应急救援预案，每年至少组织一次生产安全事故应急救援演练，并对本行政区域内重点生产经营单位生产安全事故应急救援演练进行抽查。

[第 55 条 · 政府及有关监管部门等机构的年度应急救援管理职责 · 查看 Lean 形式化](盐城市安全生产条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及有关监管部门等机构的年度应急救援管理职责。用风险辨识及评估、制定相应预案、每年至少一次演练和重点生产经营单位演练抽查表示履职状态。 -/
def annualEmergencyDutiesMet (riskIdentifiedAndAssessed planAdopted : Bool)
    (annualDrills : Nat) (keyUnitDrillsSpotChecked : Bool) : Bool :=
  riskIdentifiedAndAssessed && planAdopted &&
    decide (1 ≤ annualDrills) && keyUnitDrillsSpotChecked

theorem annualEmergencyDutiesRequireSpotChecks
    (risk plan : Bool) (drills : Nat) :
    annualEmergencyDutiesMet risk plan drills false = false := by
  simp [annualEmergencyDutiesMet]

example : annualEmergencyDutiesMet true true 1 true = true := rfl
example : annualEmergencyDutiesMet true true 0 true = false := rfl
```

</details>

> 第五十六条　易燃易爆物品、危险化学品等危险物品的生产、经营、储存、运输单位，金属冶炼、建筑施工单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集的经营单位，应当至少每半年组织一次生产安全事故应急救援演练，并将演练情况报送市或者县（市、区）人民政府负有安全生产监督管理职责的部门。
> 规模较大、危险性较高的易燃易爆物品、危险化学品等危险物品的生产、经营、储存、运输单位应当成立应急处置技术组，应急处置技术组实行每天二十四小时应急值班。

[第 56 条 · 第一款演练频次及报送 · 查看 Lean 形式化](盐城市安全生产条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款演练频次及报送。本款所列单位按半年核查演练频次，情况报送市或县级政府有监督管理职责的部门。 -/
def meetsDrillAdministration (drilledThisHalfYear cityReport countyReport : Bool) : Bool :=
  drilledThisHalfYear && (cityReport || countyReport)

theorem meetsDrillAdministrationCriterion (drilledThisHalfYear cityReport countyReport : Bool) : meetsDrillAdministration drilledThisHalfYear cityReport countyReport = true ↔ drilledThisHalfYear = true ∧ (cityReport = true ∨ countyReport = true) := by
  simp [meetsDrillAdministration, Bool.and_eq_true, Bool.or_eq_true]

example : meetsDrillAdministration true false true = true := by decide
example : meetsDrillAdministration false true true = false := by decide
```

</details>

### [盐城市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十三条　城市建成区内的裸露地面，应当组织实施绿化或者覆盖。责任主体按照下列方式确定：
> （一）单位用地范围内的，由所在单位负责；
> （二）居住区内的，由业主共同负责或者委托物业服务企业负责；
> （三）市政道路、公共绿地、河道范围内的，由管理维护单位负责；
> （四）其他裸露地面的，由土地使用权人负责。

[第 13 条 · 城市建成区裸露地面的处置和责任主体 · 查看 Lean 形式化](盐城市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区裸露地面的处置和责任主体。按地面位置识别责任主体，住宅区可由业主共同负责或委托物业服务企业负责；处置须采用绿化或覆盖 -/
inductive BareGroundLocation where
  | organizationLand | residential | maintainedPublicLand | other

inductive BareGroundResponsibleParty where
  | occupyingOrganization | ownersCollectively | propertyManager | maintenanceBody | landUseRightHolder

def bareGroundDutyUnderArt13 (location : BareGroundLocation)
    (party : BareGroundResponsibleParty) (delegatedByOwners greened covered : Bool) : Bool :=
  let responsible :=
    match location, party with
    | .organizationLand, .occupyingOrganization
    | .residential, .ownersCollectively
    | .maintainedPublicLand, .maintenanceBody
    | .other, .landUseRightHolder => true
    | .residential, .propertyManager => delegatedByOwners
    | _, _ => false
  responsible && (greened || covered)

theorem residentialPropertyManagerRequiresDelegation (greened covered : Bool) :
    bareGroundDutyUnderArt13 .residential .propertyManager false greened covered = false := rfl

example : bareGroundDutyUnderArt13 .residential .propertyManager true false true = true := by decide
example : bareGroundDutyUnderArt13 .residential .ownersCollectively false false false = false := by decide
```

</details>

> 第十七条　装饰装修施工应当符合下列扬尘污染防治要求：
> （一）装饰装修材料应当采取覆盖措施，粉末状材料应当密封存放。
> （二）机械剔凿作业时应当采取局部覆盖、喷淋等防尘措施。
> （三）高层或者多层建筑清理装饰装修垃圾应当密封清运，不得高空抛撒。
> （四）居民区应当设置方便居民投放装饰装修垃圾的投放点；作业中产生的装饰装修垃圾应当及时清运，投放到指定地点，不能及时清运的应当妥善堆放，采取有效防尘措施。

[第 17 条 · 装修施工材料防尘措施 · 查看 Lean 形式化](盐城市扬尘污染防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修施工材料防尘措施。装修材料应当覆盖，粉末状材料还须密封存放 -/
def decorationMaterialUnderArt17 (covered powdered sealed : Bool) : Bool :=
  covered && (!powdered || sealed)

theorem powderedDecorationMaterialRequiresSealing (covered : Bool) :
    decorationMaterialUnderArt17 covered true false = false := by
  cases covered <;> rfl

example : decorationMaterialUnderArt17 true true true = true := by decide
example : decorationMaterialUnderArt17 false false false = false := by decide
example : decorationMaterialUnderArt17 true false false = true := by decide
```

</details>

> 第二十四条　气象部门发布五级以上大风天气时，不得进行建（构）筑物拆除、爆破作业。

[第 24 条 · 天气公告和建构筑物拆除 · 查看 Lean 形式化](盐城市扬尘污染防治条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天气公告和建构筑物拆除。气象部门发布五级以上大风天气时，禁止拆除建构筑物。 -/
def demolitionProhibited24 (weatherAuthorityAnnouncement demolition : Bool) (windLevel : Nat) : Bool :=
  weatherAuthorityAnnouncement && demolition && decide (5 ≤ windLevel)
theorem fiveLevelDemolitionBan24 : demolitionProhibited24 true true 5 = true := by decide
example : demolitionProhibited24 true true 6 = true := by decide
example : demolitionProhibited24 true true 4 = false := by decide
example : demolitionProhibited24 false true 6 = false := by decide
```

</details>

### [盐城市排水管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十六条　新建、改建住宅的阳台（平台）应当单独设置污水管道，并接入统一的污水收集系统。
> 已建成住宅的阳台（平台）未单独设置污水管道的，市、县（市、区）人民政府应当制定改造或者整治计划，增设污水管道。

[第 16 条 · 住宅阳台（平台）污水管道 · 查看 Lean 形式化](盐城市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅阳台（平台）污水管道。新建、改建住宅的阳台（平台）应单独设置污水管道，并接入统一的污水收集系统。 -/
def newOrAlteredBalconyDrainageMeetsRequirements (separateSewagePipe connectedToCollection : Bool) :
    Bool :=
  separateSewagePipe && connectedToCollection

def existingBalconyRetrofitPlanDue (separateSewagePipe : Bool) : Bool :=
  !separateSewagePipe

theorem separatePipeAloneDoesNotSatisfyBalconyRequirements :
    newOrAlteredBalconyDrainageMeetsRequirements true false = false := rfl

example : newOrAlteredBalconyDrainageMeetsRequirements true true = true := rfl
example : newOrAlteredBalconyDrainageMeetsRequirements false true = false := rfl
example : existingBalconyRetrofitPlanDue false = true := rfl
example : existingBalconyRetrofitPlanDue true = false := rfl
```

</details>

> 第二十一条　公共排水设施覆盖范围内从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）应当按照国家有关规定，将污水排入公共排水设施。排水户向公共排水设施排放污水，应当向排水主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）。
> 未取得排水许可证，排水户不得向公共排水设施排放污水。城镇居民排放生活污水不需要申请领取排水许可证。

[第 21 条 · 向公共排水设施排放污水的许可 · 查看 Lean 形式化](盐城市排水管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向公共排水设施排放污水的许可。排水户向公共排水设施排放污水，应申请排水许可证，未取得许可证不得排放；城镇居民排放生活污水免于申请。 -/
inductive SewageDischargeCategory where
  | regulatedEntity
  | urbanResidentDomestic

def drainagePermitApplicationRequired (category : SewageDischargeCategory)
    (dischargeToPublicFacilities : Bool) : Bool :=
  match category with
  | .regulatedEntity => dischargeToPublicFacilities
  | .urbanResidentDomestic => false

def drainageDischargeProhibitedForMissingPermit (category : SewageDischargeCategory)
    (dischargeToPublicFacilities hasPermit : Bool) : Bool :=
  drainagePermitApplicationRequired category dischargeToPublicFacilities && !hasPermit

theorem unlicensedDischargingEntityIsProhibited :
    drainageDischargeProhibitedForMissingPermit .regulatedEntity true false = true := rfl

example : drainagePermitApplicationRequired .regulatedEntity true = true := rfl
example : drainagePermitApplicationRequired .urbanResidentDomestic true = false := rfl
example : drainageDischargeProhibitedForMissingPermit .regulatedEntity true true = false := rfl
example : drainageDischargeProhibitedForMissingPermit .regulatedEntity false false = false := rfl
```

</details>

### [盐城市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d)

索引公布日 2019-06-17，施行日 2019-07-01。

> 第三十二条　市、县（市、区）精神文明建设工作机构应当会同有关部门，开展社会主义核心价值观教育和公民道德教育，引导公民养成文明行为习惯。

[第 32 条 · 精神文明建设工作机构教育职责 · 查看 Lean 形式化](盐城市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精神文明建设工作机构教育职责。市、县（市、区）精神文明建设工作机构应会同有关部门开展社会主义核心价值观教育和公民道德教育，并引导公民养成文明行为习惯。 -/
def article32Education (jointWork coreValues publicMorality guidance : Bool) : Bool :=
  jointWork && coreValues && publicMorality && guidance

theorem article32_joint_education (coreValues publicMorality guidance : Bool) :
    article32Education false coreValues publicMorality guidance = false := by
  cases coreValues <;> cases publicMorality <;> cases guidance <;> decide

example : article32Education true true true true = true := by decide
example : article32Education true true false true = false := by decide
```

</details>

> 第四十一条　市、县（市、区）人民政府应当建立不文明行为综合整治工作机制，对不文明行为进行协调查处、联合执法。

[第 41 条 · 市、县（市、区）人民政府综合整治职责 · 查看 Lean 形式化](盐城市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府综合整治职责。市、县（市、区）人民政府应当建立不文明行为综合整治工作机制，并进行协调查处和联合执法。 -/
def article41Work (mechanism coordinatedHandling jointEnforcement : Bool) : Bool :=
  mechanism && coordinatedHandling && jointEnforcement

theorem article41_joint_enforcement (mechanism coordinatedHandling : Bool) :
    article41Work mechanism coordinatedHandling false = false := by
  simp [article41Work]

example : article41Work true true true = true := by decide
example : article41Work false true true = false := by decide
```

</details>

### [盐城市旅游业促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b)

索引公布日 2019-01-19，施行日 2019-03-01。

> 第二十五条　市、县（市、区）人民政府应当在财政预算中安排专项资金，重点用于旅游规划编制、旅游基础设施建设、旅游公共服务体系建设、旅游形象推广、旅游品牌创建奖补、旅游人才引进和培养、旅游特色纪念品开发。

[第 25 条 · 旅游专项资金的重点用途 · 查看 Lean 形式化](盐城市旅游业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游专项资金的重点用途。市、县（市、区）人民政府应在财政预算中安排旅游专项资金，本条列举七类重点用途。 -/
inductive Article25Use where
  | planning | infrastructure | publicServices | promotion | brandAwards | talent | souvenirs | other

def article25ListedPriority : Article25Use → Bool
  | .planning | .infrastructure | .publicServices | .promotion | .brandAwards | .talent | .souvenirs => true
  | .other => false

theorem article25PlanningAndSouvenirsArePriorities :
    article25ListedPriority .planning = true ∧ article25ListedPriority .souvenirs = true := by
  exact ⟨rfl, rfl⟩

example : article25ListedPriority .talent = true := by decide
example : article25ListedPriority .other = false := by decide
```

</details>

> 第二十九条　市、县（市、区）人民政府及其有关部门应当鼓励和支持农村集体经济组织依法使用建设用地自办或者以土地使用权入股、联营等方式参与旅游经营活动。鼓励和扶持城乡居民利用住宅等依法从事民宿、农家乐等旅游经营。

[第 29 条 · 农村集体经济组织参与旅游经营 · 查看 Lean 形式化](盐城市旅游业促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织参与旅游经营。市、县（市、区）人民政府及其有关部门应鼓励和支持农村集体经济组织依法使用建设用地，以自办、土地使用权入股、联营等方式参与旅游经营。模型覆盖所列三种方式。 -/
def article29CollectiveSupport (collective lawfulConstructionLand selfRun shares jointOperation : Bool) : Bool :=
  collective && lawfulConstructionLand && (selfRun || shares || jointOperation)

theorem article29AnyListedOperationMethod (selfRun shares jointOperation : Bool) :
    article29CollectiveSupport true true selfRun shares jointOperation =
      (selfRun || shares || jointOperation) := by
  rfl

example : article29CollectiveSupport true true false true false = true := by decide
example : article29CollectiveSupport true false true false false = false := by decide
```

</details>

### [盐城市残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9)

索引公布日 2024-12-09，施行日 2025-03-01。

> 第三十一条　市、县（市、区）人民政府以及镇人民政府、街道办事处应当举办、鼓励社会兴办残疾人福利企业，集中安排残疾人就业。
> 在同等条件下，政府采购应当优先购买残疾人福利性单位的产品和服务。

[第 31 条 · 第二款的政府采购优先规则 · 查看 Lean 形式化](盐城市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的政府采购优先规则。同等采购条件下，残疾人福利性单位的产品或服务触发优先购买义务。 -/
def welfareProcurementPriority (equalTerms welfareProvider offersProduct offersService : Bool) : Bool :=
  equalTerms && welfareProvider && (offersProduct || offersService)

theorem preferWelfareServiceOnEqualTerms :
    welfareProcurementPriority true true false true = true := rfl

example : welfareProcurementPriority true true true false = true := rfl
example : welfareProcurementPriority false true true false = false := rfl
example : welfareProcurementPriority true false false true = false := rfl
```

</details>

> 第三十九条　文化广电和旅游、体育等部门和残疾人联合会应当重视残疾人文艺、体育人才的培养，为残疾人文艺、体育训练提供支持和帮助。残疾人在参加市级以上集训、演出和比赛期间，所在学校应当保留其学籍，所在单位应当保障其工资福利待遇不变。
> 教育、财政、人力资源和社会保障、文化广电和旅游、体育等部门和残疾人联合会应当完善残疾人运动员补贴、就学、退役、安置、就业等方面的保障措施。

[第 39 条 · 第一款的集训、演出和比赛期间的学校与单位保障 · 查看 Lean 形式化](盐城市残疾人保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的集训、演出和比赛期间的学校与单位保障。残疾人参加市级以上集训、演出或比赛期间，所在学校应保留学籍，所在单位应保障工资福利待遇。 -/
inductive SupportedEvent where
  | training | performance | competition | other

def eventProtection (disabled cityLevelOrAbove attending hasSchool hasEmployer : Bool)
    (event : SupportedEvent) : Bool × Bool :=
  let covered := match event with
    | .training | .performance | .competition => true
    | .other => false
  let eligible := disabled && cityLevelOrAbove && attending && covered
  (eligible && hasSchool, eligible && hasEmployer)

theorem competitionPreservesSchoolEnrollment :
    eventProtection true true true true false .competition = (true, false) := rfl

example : eventProtection true true true false true .performance = (false, true) := rfl
example : eventProtection true false true true true .training = (false, false) := rfl
```

</details>

### [盐城市海洋经济促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd)

索引公布日 2024-12-09，施行日 2025-01-01。

> 第六条　建立海洋经济发展情况报告制度，市、沿海县（市、区）人民代表大会常务委员会每届任期内至少听取和审议一次同级人民政府关于海洋经济发展情况的报告。

[第 6 条 · 每届任期内听取和审议海洋经济发展情况报告 · 查看 Lean 形式化](盐城市海洋经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每届任期内听取和审议海洋经济发展情况报告。按一届任期计数，只计同级政府报告且已听取和审议的次数。 -/
def marineReportDutyMet (heardAndReviewedSameLevelReports : Nat) : Prop :=
  1 ≤ heardAndReviewedSameLevelReports

theorem marineReportMinimum (count : Nat) :
    marineReportDutyMet count ↔ 0 < count := by
  rfl

example : marineReportDutyMet 1 := by unfold marineReportDutyMet; decide
example : ¬ marineReportDutyMet 0 := by unfold marineReportDutyMet; decide
```

</details>

> 第十六条　加强海洋牧场、渔港经济区建设，发展种苗繁育、设施渔业和水产品精深加工，扶持远洋渔业发展，支持建设水产品电商交易和服务平台、水产品冷链物流体系，打造高端水产品集散交易中心。

[第 16 条 · 水产品流通 · 查看 Lean 形式化](盐城市海洋经济促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产品流通。核查方案是否符合本条列出的电商交易服务平台或冷链物流体系建设支持方向。 -/
def supportsSeafoodDistribution (seafoodProject commercePlatform coldChain : Bool) : Bool :=
  seafoodProject && (commercePlatform || coldChain)

theorem supportsSeafoodDistributionCriterion (seafoodProject commercePlatform coldChain : Bool) : supportsSeafoodDistribution seafoodProject commercePlatform coldChain = true ↔ seafoodProject = true ∧ (commercePlatform = true ∨ coldChain = true) := by
  simp [supportsSeafoodDistribution, Bool.and_eq_true, Bool.or_eq_true]

example : supportsSeafoodDistribution true false true = true := by decide
example : supportsSeafoodDistribution false true true = false := by decide
```

</details>

> 第二十二条　市、县（市、区）人民政府应当坚持科技创新驱动，推动构建企业为主体、市场为导向、产学研深度融合的海洋产业协同创新体系。

[第 22 条 · 海洋产业协同创新体系的建设方向 · 查看 Lean 形式化](盐城市海洋经济促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋产业协同创新体系的建设方向。市和县级政府推动构建的体系应以企业为主体、以市场为导向，并深度融合产学研。 -/
def marineInnovationAligned
    (enterpriseLed marketOriented integratedResearch : Bool) : Bool :=
  enterpriseLed && marketOriented && integratedResearch

theorem marineInnovationDirections (enterprise market integration : Bool) :
    marineInnovationAligned enterprise market integration = true ↔
      enterprise = true ∧ market = true ∧ integration = true := by
  cases enterprise <;> cases market <;> cases integration <;> decide

example : marineInnovationAligned true true true = true := by decide
example : marineInnovationAligned true true false = false := by decide
```

</details>

### [盐城市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f)

索引公布日 2026-01-28，施行日 2026-04-01。

> 第二十六条　锂电池生产、储存单位以及电化学储能单位、易燃易爆企业，应当建立健全消防安全风险分级管控、隐患排查治理、事故应急处置等消防安全管理体系，定期进行防火检查、防火巡查和消防设施检测。鼓励配置具有降温、洗消、防护等多功能的先进、高效的灭火器材。

[第 26 条 · 所列单位日常消防管理职责 · 查看 Lean 形式化](盐城市消防条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列单位日常消防管理职责。条列企业应建立分级风险管理及隐患排查应急处置体系，并定期检查巡查和检测 -/
def businessFireRiskManagement (listedEnterprise tieredRiskControl hazardManagement emergencySystem periodicReviews : Bool) : Bool :=
  listedEnterprise && tieredRiskControl && hazardManagement && emergencySystem && periodicReviews

theorem businessFireRiskManagementBoundary :
    businessFireRiskManagement true true true true true = true ∧ businessFireRiskManagement true true true true false = false := by decide

example : businessFireRiskManagement true true true true true = true := by decide
example : businessFireRiskManagement true true true true false = false := by decide
```

</details>

> 第二十八条　县（市、区）人民政府应当将住宅专项维修资金不足的老旧小区消防安全纳入城乡建设、城市更新、民生实事等工作统筹推进。

[第 28 条 · 老旧小区消防安全统筹 · 查看 Lean 形式化](盐城市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老旧小区消防安全统筹。县（市、区）人民政府须统筹推进住宅专项维修资金不足的老旧小区消防安全，将其纳入城乡建设、城市更新、民生实事等工作。 -/
def oldCommunityDutyMet (countyGovernment oldCommunity insufficientSpecialFunds integratedWork : Bool) : Bool :=
  !(countyGovernment && oldCommunity && insufficientSpecialFunds) || integratedWork

theorem oldCommunityRequiresIntegratedWork :
    oldCommunityDutyMet true true true false = false := by
  decide

example : oldCommunityDutyMet true true true true = true := by decide
example : oldCommunityDutyMet true true false false = true := by decide
```

</details>

> 第三十五条　在执行火灾扑救任务或者应急救援任务的过程中，对占用、堵塞疏散通道、消防车通道、消防车登高操作场地以及妨碍消防设施使用的车辆和其他的障碍物，当事人不能及时清除的，消防救援部门可以依法予以清理。

[第 35 条 · 应急任务中清障权限 · 查看 Lean 形式化](盐城市消防条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急任务中清障权限。执行扑救或者应急救援且当事人不能及时清除条列妨碍物时，消防救援部门可以依法清理 -/
def emergencyObstructionRemovalAuthority (fireRescueAgency suppressionTask emergencyRescueTask statutoryObstruction partyCanClearInTime : Bool) : Bool :=
  fireRescueAgency && (suppressionTask || emergencyRescueTask) && statutoryObstruction && !partyCanClearInTime

theorem emergencyObstructionRemovalAuthorityBoundary :
    emergencyObstructionRemovalAuthority true true true true false = true ∧ emergencyObstructionRemovalAuthority true true true true true = false := by decide

example : emergencyObstructionRemovalAuthority true true true true false = true := by decide
example : emergencyObstructionRemovalAuthority true true true true true = false := by decide
```

</details>

> 第四十条　市、县（市、区）人民政府及其有关部门应当结合重大节日、大型群众性活动等消防安全需要，按照规定组织消防监督检查。
> 消防救援部门应当根据本地区产业类型、集聚规模等，明确重点监管对象、重点监管区域，推广使用先进技术，加强消防安全指导和消防监督检查。

[第 40 条 · 消防监督检查的政府组织义务 · 查看 Lean 形式化](盐城市消防条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防监督检查的政府组织义务。市、县（市、区）人民政府及其有关部门应当结合重大节日、大型群众性活动等消防安全需要，按照规定组织消防监督检查。模型限于第一款。 -/
def governmentInspectionDutyMet
    (responsibleAuthority holidayNeed massEventNeed otherSafetyNeed organized followedRules : Bool) : Bool :=
  !(responsibleAuthority && (holidayNeed || massEventNeed || otherSafetyNeed)) ||
    (organized && followedRules)

theorem massEventRequiresPrescribedInspection :
    governmentInspectionDutyMet true false true false true false = false := by
  decide

example : governmentInspectionDutyMet true true false false true true = true := by decide
example : governmentInspectionDutyMet true false false true false true = false := by decide
```

</details>

> 第四十八条　本条例自2026年4月1日起施行。

[第 48 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260401 day

theorem boundary : ¬ started 20260331 ∧ started 20260401 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [盐城市淮剧保护条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5)

索引公布日 2021-10-13，施行日 2021-12-01。

> 第十四条　淮剧项目的保护单位享有下列权利：
> （一）开展知识和技艺传授、生产、展示、讲学、学术研究等活动；
> （二）依法向他人提供产品和服务；
> （三）参加非公益性活动并获取相应的报酬；
> （四）开展保护工作有经济困难的，可以向市或者县（市、区）人民政府及其文化主管部门申请资助；
> （五）其他与淮剧保护相关的权利。

[第 14 条 · 第四项资助申请 · 查看 Lean 形式化](盐城市淮剧保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项资助申请。淮剧项目保护单位开展保护工作有经济困难时，可以向市或者县（市、区）人民政府及其文化主管部门申请资助 -/
inductive ProtectionFundingRecipient where
  | cityGovernment | countyGovernment | cityCultureDepartment | countyCultureDepartment | other

def mayApplyForProtectionFunding (isProtectionUnit hasProtectionFinancialDifficulty : Bool)
    (recipient : ProtectionFundingRecipient) : Bool :=
  isProtectionUnit && hasProtectionFinancialDifficulty &&
    match recipient with
    | .cityGovernment | .countyGovernment | .cityCultureDepartment | .countyCultureDepartment => true
    | .other => false

theorem mayApplyToCityCulture_iff (unit difficulty : Bool) :
    mayApplyForProtectionFunding unit difficulty .cityCultureDepartment = true ↔
      unit = true ∧ difficulty = true := by
  cases unit <;> cases difficulty <;> decide

example : mayApplyForProtectionFunding true true .countyGovernment = true := rfl
example : mayApplyForProtectionFunding true false .cityCultureDepartment = false := rfl
example : mayApplyForProtectionFunding true true .other = false := rfl
```

</details>

> 第二十一条　鼓励、支持和保障民营表演团体艺术专业人员、民间艺人等淮剧从业人员参与研修研习培训、申报评审职称。

[第 21 条 · 全文 · 查看 Lean 形式化](盐城市淮剧保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。淮剧从业人员参加研修研习培训或申报职称评审属于鼓励、支持和保障范围。 -/
def supportedActivity21 (huaiOperaWorker training titleReview : Bool) : Bool :=
  huaiOperaWorker && (training || titleReview)
theorem folkArtistTitle21 : supportedActivity21 true false true = true := rfl
example : supportedActivity21 true true false = true := rfl
example : supportedActivity21 false true true = false := rfl
```

</details>

> 第三十六条　市、县（市、区）人民政府应当落实大中专淮剧职业教育生均拨款制度，对中等职业教育淮剧专业学生免收学费。

[第 36 条 · 中等职业教育免学费 · 查看 Lean 形式化](盐城市淮剧保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中等职业教育免学费。对中等职业教育淮剧专业学生免收学费 -/
def huaiOperaTuitionWaiver (inSecondaryVocationalEducation majorsInHuaiOpera : Bool) : Bool :=
  inSecondaryVocationalEducation && majorsInHuaiOpera

theorem huaiOperaTuitionWaiver_iff (secondaryVocational huaiOpera : Bool) :
    huaiOperaTuitionWaiver secondaryVocational huaiOpera = true ↔
      secondaryVocational = true ∧ huaiOpera = true := by
  cases secondaryVocational <;> cases huaiOpera <;> decide

example : huaiOperaTuitionWaiver true true = true := rfl
example : huaiOperaTuitionWaiver true false = false := rfl
example : huaiOperaTuitionWaiver false true = false := rfl
```

</details>

### [盐城市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2)

索引公布日 2022-12-01，施行日 2023-02-01。

> 第二十三条　业主或者其他利害关系人认为业主大会作出的决定违反法定程序的，可以向物业所在地的街道办事处（镇人民政府）提出异议，街道办事处（镇人民政府）应当及时核查。经核查确实违反法定程序并且可能影响表决结果的，应当责令限期改正或者撤销决定，并通告全体业主。

[第 23 条 · 业主大会决定的程序异议 · 查看 Lean 形式化](盐城市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会决定的程序异议。经核查确实违反法定程序并可能影响表决结果时，应责令限期改正或者撤销决定，并通告全体业主 -/
def correctiveOrderAndNotice (confirmedProcedureViolation possibleVoteEffect : Bool) : Bool :=
  confirmedProcedureViolation && possibleVoteEffect

theorem noCorrectiveTriggerWithoutPossibleEffect (violation : Bool) :
    correctiveOrderAndNotice violation false = false := by
  cases violation <;> rfl

example : correctiveOrderAndNotice true true = true := rfl
example : correctiveOrderAndNotice true false = false := rfl
```

</details>

> 第四十六条　业主大会设立前，需要利用共有部分进行经营的，应当在前期物业服务合同约定下列事项：
> （一）同意物业服务人用于经营的业主共有部分以及场地范围；
> （二）不同类型、不同场地经营项目的利用要求和收费标准；
> （三）公共收益的财务管理要求、审计、公示以及查询办法。
> 未按照前款要求作出约定的，物业服务人不得将相关共有部分用于经营。
> 业主大会设立后，业主大会或者经授权的业主委员会应当与物业服务人对本条第一款所列事项重新约定。

[第 46 条 · 业主大会设立前经营共有部分 · 查看 Lean 形式化](盐城市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会设立前经营共有部分。前期物业服务合同须约定共有部分及范围、项目利用要求及收费标准、公共收益财务管理及相关办法，缺少规定约定时不得经营 -/
def preAssemblyOperatingBar (scopeTerms projectTerms revenueTerms : Bool) : Bool :=
  !(scopeTerms && projectTerms && revenueTerms)

theorem operatingBarWhenRevenueTermsMissing (scopeTerms projectTerms : Bool) :
    preAssemblyOperatingBar scopeTerms projectTerms false = true := by
  cases scopeTerms <;> cases projectTerms <;> rfl

example : preAssemblyOperatingBar true true true = false := rfl
example : preAssemblyOperatingBar true true false = true := rfl
```

</details>

### [盐城市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4)

索引公布日 2023-12-11，施行日 2024-02-01。

> 第十九条　电梯使用单位对电梯使用安全负责。
> 电梯使用单位按照下列规定确定：
> （一）新安装电梯未移交所有权人的，项目建设单位为使用单位。
> （二）电梯属于一个所有权人所有的，所有权人为使用单位。
> （三）电梯属于多个所有权人共有，共有人自行管理的，所有权人应当通过书面协议确定使用单位。
> （四）出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；没有约定的，电梯所有权人为使用单位。
> （五）委托物业服务企业或者其他管理人管理的，受托人为使用单位。
> 电梯使用单位无法确定的，电梯所在地的镇人民政府、街道办事处、园区管理机构应当督促所有权人确定使用单位，或者指定使用单位。
> 未确定使用单位的电梯不得投入使用。

[第 19 条 · 第三款属地机构职责 · 查看 Lean 形式化](盐城市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款属地机构职责。无法按通常规则确定电梯使用单位时，属地机关或机构应督促所有权人确定使用单位，或指定使用单位 -/
def handlesUndeterminedUser (localAuthority undetermined urged designated : Bool) : Bool :=
  !(localAuthority && undetermined) || urged || designated

theorem localAuthorityMustUrgeOrDesignate (urged designated : Bool)
    (h : handlesUndeterminedUser true true urged designated = true) :
    urged = true ∨ designated = true := by
  cases urged <;> cases designated <;> simp_all [handlesUndeterminedUser]

example : handlesUndeterminedUser true true false true = true := by decide
example : handlesUndeterminedUser true true true false = true := by decide
example : handlesUndeterminedUser true true false false = false := by decide
example : handlesUndeterminedUser false true false false = true := by decide
```

</details>

> 第四十五条　特种设备安全监督管理部门应当对下列电梯实施重点安全监督检查：
> （一）人员密集场所使用的；
> （二）位于超高层建筑内的；
> （三）近二年内曾经发生事故的；
> （四）涉及安全投诉较多的；
> （五）其他需要实施重点安全监督检查的。

[第 45 条 · 重点安全监督检查职责 · 查看 Lean 形式化](盐城市电梯安全条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点安全监督检查职责。各列举事由独立触发特种设备安全监督管理部门的重点检查职责，事故条件按是否发生于近二年输入 -/
def requiresPriorityInspection
    (crowdedPlace superTallBuilding recentAccident manyComplaints otherNeed : Bool) : Bool :=
  crowdedPlace || superTallBuilding || recentAccident || manyComplaints || otherNeed

theorem recentAccidentRequiresPriorityInspection
    (crowdedPlace superTallBuilding manyComplaints otherNeed : Bool) :
    requiresPriorityInspection crowdedPlace superTallBuilding true manyComplaints otherNeed
      = true := by
  simp [requiresPriorityInspection]

example : requiresPriorityInspection false false false true false = true := by decide
example : requiresPriorityInspection false false false false false = false := by decide
```

</details>

### [盐城市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十一条　任何单位和个人有权向生态环境部门和其他负有监督管理职责的部门举报畜禽养殖污染行为，接受举报的部门应当及时受理、查处并向举报人反馈有关情况。

[第 11 条 · 畜禽养殖污染举报处理 · 查看 Lean 形式化](盐城市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽养殖污染举报处理。接受举报的部门应当及时受理、查处，并向举报人反馈有关情况。 -/
def reportHandlingCompliant (received timelyAccepted investigated feedback : Bool) : Bool :=
  !received || (timelyAccepted && investigated && feedback)

theorem missingFeedbackFails (timelyAccepted investigated : Bool) :
    reportHandlingCompliant true timelyAccepted investigated false = false := by
  cases timelyAccepted <;> cases investigated <;> decide

example : reportHandlingCompliant true true true true = true := by decide
example : reportHandlingCompliant true true false true = false := by decide
```

</details>

> 第十四条　农业农村部门编制畜禽养殖业发展规划，报本级人民政府批准实施。畜禽养殖业发展规划应当坚持生态优先，统筹考虑环境承载能力以及畜禽养殖污染防治要求，科学确定畜禽养殖的品种、规模、总量。

[第 14 条 · 畜禽养殖业发展规划 · 查看 Lean 形式化](盐城市畜禽养殖污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽养殖业发展规划。农业农村部门编制的规划报本级人民政府批准实施，规划坚持生态优先，统筹考虑环境承载能力和污染防治要求，并科学确定品种、规模和总量。 -/
def livestockPlanCompliant
    (approved ecologyFirst capacityConsidered pollutionConsidered
     varietiesDetermined scaleDetermined totalDetermined : Bool) : Bool :=
  approved && ecologyFirst && capacityConsidered && pollutionConsidered &&
    varietiesDetermined && scaleDetermined && totalDetermined

theorem implementationNeedsLocalApproval
    (ecologyFirst capacityConsidered pollutionConsidered
     varietiesDetermined scaleDetermined totalDetermined : Bool) :
    livestockPlanCompliant false ecologyFirst capacityConsidered pollutionConsidered
      varietiesDetermined scaleDetermined totalDetermined = false := by
  rfl

example : livestockPlanCompliant true true true true true true true = true := by decide
example : livestockPlanCompliant true true false true true true true = false := by decide
```

</details>

> 第二十四条　对染疫畜禽以及染疫畜禽粪污、尸体等废弃物，应当按照有关法律、法规以及国家和省有关规定进行无害化处理，不得随意处理。

[第 24 条 · 适用范围与义务 · 查看 Lean 形式化](盐城市畜禽养殖污染防治条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围与义务。染疫畜禽及其粪污或尸体等废弃物须依规定处理，不得随意处理。 -/
def disposalBreach24 (infectedAnimal infectedAnimalWaste lawfulTreatment arbitraryDisposal : Bool) : Bool :=
  (infectedAnimal || infectedAnimalWaste) && (!lawfulTreatment || arbitraryDisposal)
theorem arbitraryDisposalBreach24 : disposalBreach24 false true false true = true := rfl
example : disposalBreach24 true false false false = true := rfl
example : disposalBreach24 false true true false = false := rfl
```

</details>

### [盐城市绿化条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202408/t20240806_1191826.shtml)

2024年6月24日通过修改决定，2024年7月31日江苏省人大常委会批准修正。

> 第二十一条　重点防护林和特种用途林的面积，不得低于森林总面积的百分之三十。沿海滩涂新围垦土地用于生态防护林建设的土地面积，不得低于总面积的百分之二十。
> 城市新建区的规划绿地面积不得低于总用地面积的百分之三十五，旧城改造区的规划绿地面积不得低于总用地面积的百分之三十。

[第 21 条 · 第二款 · 查看 Lean 形式化](盐城市绿化条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Zone where
  | newArea | renewal

def meets (zone : Zone) (land green : Nat) : Prop :=
  0 < land ∧ green ≤ land ∧
    (match zone with | .newArea => 35 | .renewal => 30) * land ≤ 100 * green

theorem old_only_iff (land green : Nat) :
    (meets .renewal land green ∧ ¬ meets .newArea land green) ↔
      30 * land ≤ 100 * green ∧ 100 * green < 35 * land := by
  simp [meets]
  omega

example : meets .renewal 100 30 ∧ ¬ meets .newArea 100 30 := by
  unfold meets
  decide
example : meets .newArea 100 35 := by unfold meets; decide
```

</details>

### [盐城市革命遗址和纪念设施保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd)

索引公布日 2018-09-30，施行日 2018-12-01。

> 第二十一条　革命遗址和纪念设施的保护范围外，可以划出一定的建设控制地带。建设控制地带由市、县（市、区）人民政府文物主管部门、烈士褒扬主管部门会同城乡规划主管部门划定并公布。
> 在建设控制地带内进行工程建设，工程设计方案应当经相应的文物主管部门或者烈士褒扬主管部门同意后，报城乡规划主管部门批准。

[第 21 条 · 第二款控制地带内工程建设 · 查看 Lean 形式化](盐城市革命遗址和纪念设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款控制地带内工程建设。工程设计方案须先经相应文物主管部门或烈士褒扬主管部门同意，再由城乡规划主管部门批准 -/
def controlZoneProcedure (heritageConsentBeforeApproval memorialConsentBeforeApproval planningApproval : Bool) : Bool :=
  (heritageConsentBeforeApproval || memorialConsentBeforeApproval) && planningApproval

theorem controlZoneRequiresPriorConsent (planningApproval : Bool) :
    controlZoneProcedure false false planningApproval = false := by
  cases planningApproval <;> decide

example : controlZoneProcedure false true true = true := by decide
example : controlZoneProcedure true false false = false := by decide
```

</details>

> 第二十九条　革命遗址和纪念设施的修缮工程方案应当报相应的文物主管部门或者烈士褒扬主管部门批准。核定公布为文物保护单位的革命遗址和纪念设施的修缮，应当由取得文物保护工程资质证书的单位承担。

[第 29 条 · 修缮方案审批与承担单位资质 · 查看 Lean 形式化](盐城市革命遗址和纪念设施保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修缮方案审批与承担单位资质。修缮方案须由相应主管部门批准，核定公布为文物保护单位的还须由取得文物保护工程资质证书的单位承担 -/
def repairRequirements (listedProtectionUnit planApproved contractorCertified : Bool) : Bool :=
  planApproved && (!listedProtectionUnit || contractorCertified)

theorem listedRepairRequiresApprovalAndCertificate (planApproved contractorCertified : Bool) :
    repairRequirements true planApproved contractorCertified =
      (planApproved && contractorCertified) := by
  rfl

example : repairRequirements true true false = false := by decide
example : repairRequirements true true true = true := by decide
example : repairRequirements false true false = true := by decide
```

</details>

### [盐城市饮用水安全保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee)

索引公布日 2020-12-10，施行日 2021-03-01。

> 第九条　市、县（市、区）人民政府供水主管部门应当根据上一级城乡供水专项规划、本级国民经济和社会发展规划、国土空间总体规划以及水资源综合规划，会同有关部门编制城乡供水专项规划。城乡供水专项规划经上一级供水主管部门技术论证，报本级人民政府批准后组织实施。

[第 9 条 · 城乡供水专项规划组织实施的程序条件 · 查看 Lean 形式化](盐城市饮用水安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡供水专项规划组织实施的程序条件。组织实施前须经上一级供水主管部门技术论证，并由本级人民政府批准 -/
def waterPlanImplementationProcedure (higherTechnicalReview localGovernmentApproval : Bool) :
    Bool :=
  higherTechnicalReview && localGovernmentApproval

theorem implementation_requires_local_approval (review : Bool) :
    waterPlanImplementationProcedure review false = false := by
  cases review <;> rfl

example : waterPlanImplementationProcedure true true = true := rfl
example : waterPlanImplementationProcedure false true = false := rfl
```

</details>

> 第十二条　新建居民住宅供水设施应当按照一户一表、水表出户的要求进行设计和建设。
> 已建居民住宅供水设施不符合前款要求的，供水主管部门应当编制改造计划，改造计划报本级人民政府批准后组织实施。

[第 12 条 · 已建居民住宅供水设施的改造计划义务 · 查看 Lean 形式化](盐城市饮用水安全保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建居民住宅供水设施的改造计划义务。已建设施未满足一户一表或水表出户要求时，供水主管部门应编制改造计划 -/
def retrofitPlanRequired (existingFacility oneMeterPerHousehold metersOutside : Bool) :
    Bool :=
  existingFacility && !(oneMeterPerHousehold && metersOutside)

theorem indoor_meter_triggers_retrofit_plan :
    ∀ oneMeterPerHousehold, retrofitPlanRequired true oneMeterPerHousehold false = true := by
  intro oneMeterPerHousehold
  cases oneMeterPerHousehold <;> rfl

example : retrofitPlanRequired true false true = true := rfl
example : retrofitPlanRequired true true true = false := rfl
```

</details>

> 第二十二条　新建、改造的饮用水设备、管网应当经清洗、消毒，由具备法定资质的水质检测机构检验合格后，方可投入使用。

[第 22 条 · 全文 · 查看 Lean 形式化](盐城市饮用水安全保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。新建或改造后的饮用水设备和管网须完成清洗与消毒，经法定资质机构检验合格后才可使用。 -/
def meetsUsePrerequisites22
    (newOrAltered cleaned disinfected institutionQualified passedInspection : Bool) : Bool :=
  newOrAltered && cleaned && disinfected && institutionQualified && passedInspection
theorem qualifiedTestAllowsUse22 : meetsUsePrerequisites22 true true true true true = true := rfl
example : meetsUsePrerequisites22 true true true true true = true := rfl
example : meetsUsePrerequisites22 true true true false true = false := rfl
```

</details>

### [盐城市黄海湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第三十条　市、县（市、区）人民政府应当建立生态保护补偿机制，对因黄海湿地保护致使合法权益受到损害的相关权利人，市或者县（市、区）人民政府应当依法给予补偿。

[第 30 条 · 黄海湿地生态保护补偿 · 查看 Lean 形式化](盐城市黄海湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄海湿地生态保护补偿。市、县（市、区）人民政府应当建立生态保护补偿机制。市或者县（市、区）人民政府依法给予补偿的情形包括保护黄海湿地致使有关权利人的合法权益受损。 -/
def wetlandCompensationDue (lawfulInterestHarmed causedByWetlandProtection : Bool) : Bool :=
  lawfulInterestHarmed && causedByWetlandProtection

theorem wetlandCompensationDue_iff (harmed caused : Bool) :
    wetlandCompensationDue harmed caused = true ↔ harmed = true ∧ caused = true := by
  cases harmed <;> cases caused <;> decide

example : wetlandCompensationDue true true = true := rfl
example : wetlandCompensationDue true false = false := rfl
example : wetlandCompensationDue false true = false := rfl
```

</details>

> 第三十六条　市、县（市、区）人民政府不动产登记机构登记含有黄海湿地的不动产，应当在不动产权证书上注明湿地面积、界址、保护级别等。

[第 36 条 · 黄海湿地不动产权证书记载 · 查看 Lean 形式化](盐城市黄海湿地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄海湿地不动产权证书记载。市、县（市、区）人民政府不动产登记机构登记含有黄海湿地的不动产时，证书应当注明湿地面积、界址、保护级别等。定义检验条文列明的三项。 -/
def wetlandCertificateRequiredFields
    (containsWetland areaRecorded boundaryRecorded protectionLevelRecorded : Bool) : Bool :=
  !containsWetland || (areaRecorded && boundaryRecorded && protectionLevelRecorded)

theorem wetlandCertificateRequiredFields_iff (area boundary level : Bool) :
    wetlandCertificateRequiredFields true area boundary level = true ↔
      area = true ∧ boundary = true ∧ level = true := by
  cases area <;> cases boundary <;> cases level <;> decide

example : wetlandCertificateRequiredFields true true true true = true := rfl
example : wetlandCertificateRequiredFields true true false true = false := rfl
example : wetlandCertificateRequiredFields false false false false = true := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [盐城市优化营商环境条例](原文/盐城市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e) | 71 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 8 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 9 条 · 期限余量](数值规则.lean#L11) · [10](盐城市优化营商环境条例.lean#L11) · [第 11 条 · 支持事项](条文补录1501.lean#L12) · [第 12 条 · 分项禁止](条文补录301.lean#L30) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 19 条 · 机构身份与应办事项记录](条文补录14805.lean#L10) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 21 条 · 办理程度核对](条文补录2501.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L27) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 27 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [28](盐城市优化营商环境条例.lean#L27) · [第 29 条 · 并列义务](条文补录401.lean#L15) · [第 30 条 · 并列两项任务](条文补录1101.lean#L13) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 33 条 · 工作日数余量](条文补录001.lean#L14) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 35 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 36 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 39 条 · 义务](行为规范001.lean#L31) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 41 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [42](盐城市优化营商环境条例.lean#L53) · [第 43 条 · 加强工作](条文补录1701.lean#L12) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 45 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 46 条 · 并列四项任务](条文补录1101.lean#L26) · [第 47 条 · 鼓励事项](条文补录1501.lean#L26) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 50 条 · 分项禁止](条文补录301.lean#L52) · [第 51 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L35) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 54 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 55 条 · 及时办理](条文补录1201.lean#L13) · [第 56 条 · 两类引用要求核对](条文补录14801.lean#L12) · [第 57 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 58 条 · 条件义务](条文补录401.lean#L28) · [第 59 条 · 分句条件禁止](条文补录601.lean#L27) · [第 60 条 · 并列两项任务](条文补录1101.lean#L39) · [第 61 条 · 加强工作](条文补录1701.lean#L25) · [第 62 条 · 并列三项任务](条文补录1101.lean#L52) · [第 63 条 · 并列四项任务](条文补录1101.lean#L65) · [第 64 条 · 并列四项任务](条文补录1101.lean#L78) · [第 65 条 · 条件义务](条文补录401.lean#L41) · [第 66 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 67 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 68 条 · 义务](行为规范001.lean#L39) · [第 69 条 · 追责前提及认定核对](条文补录14802.lean#L11) · [第 70 条 · 职责分工事项](条文补录801.lean#L26) · [第 71 条 · 何时开始施行](条文补录001.lean#L29) |
| [盐城市停车管理条例](原文/盐城市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 条件许可行为](条文补录901.lean#L12) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 12 条 · 可选办理方式](条文补录3101.lean#L12) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 任一情形](条文补录001.lean#L42) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 18 条 · 义务](行为规范001.lean#L50) · [第 19 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 20 条 · 限定方式与履行义务](条文补录13801.lean#L28) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 23 条 · 义务与禁止](条文补录601.lean#L53) · [第 24 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [26](盐城市停车管理条例.lean#L11) · [第 27 条 · 及时办理](条文补录1201.lean#L26) · [28](盐城市停车管理条例.lean#L27) · [第 29 条 · 数量上限](条文补录101.lean#L13) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L66) · [第 32 条 · 办理场合下的禁令记录](条文补录14803.lean#L13) · [第 33 条 · 禁止](行为规范001.lean#L54) · [第 34 条 · 同句分段核对义务与权利](条文补录14806.lean#L12) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L58) · [第 37 条 · 义务](行为规范001.lean#L62) · [第 38 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 39 条 · 法律法规转致](条文补录1001.lean#L13) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 42 条 · 罚款区间](数值规则.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L60) · [第 44 条 · 罚款区间](条文补录001.lean#L74) · [第 45 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 47 条 · 何时开始施行](条文补录001.lean#L89) |
| [盐城市养犬管理条例](原文/盐城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [4](盐城市养犬管理条例.lean#L11) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 分句条件义务](条文补录601.lean#L79) · [第 7 条 · 开展活动](条文补录1701.lean#L51) · [第 8 条 · 义务与禁止](条文补录601.lean#L92) · [第 9 条 · 日数余量](条文补录001.lean#L102) · [第 10 条 · 日数余量](条文补录001.lean#L119) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 分项义务](条文补录301.lean#L72) · [第 16 条 · 期限余量](数值规则.lean#L39) · [第 17 条 · 日数余量](条文补录001.lean#L132) · [第 18 条 · 条件义务](条文补录401.lean#L67) · [19](盐城市养犬管理条例.lean#L63) · [第 20 条 · 义务](行为规范001.lean#L69) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L97) · [第 23 条 · 分项义务](条文补录301.lean#L121) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 25 条 · 明示途径核对](条文补录2701.lean#L12) · [第 26 条 · 数量上限](条文补录101.lean#L34) · [第 27 条 · 立即办理](条文补录1201.lean#L39) · [28](盐城市养犬管理条例.lean#L77) · [第 29 条 · 并列义务](条文补录401.lean#L80) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 日数余量](条文补录001.lean#L147) · [第 32 条 · 义务](行为规范001.lean#L73) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 35 条 · 罚款区间](条文补录001.lean#L161) · [第 36 条 · 罚款区间](条文补录001.lean#L174) · [第 37 条 · 罚款区间](条文补录001.lean#L188) · [第 38 条 · 罚款区间](条文补录001.lean#L201) · [第 39 条 · 罚款区间](条文补录001.lean#L214) · [第 40 条 · 罚款区间](条文补录001.lean#L229) · [第 41 条 · 罚款区间](条文补录001.lean#L246) · [第 42 条 · 罚款区间](条文补录001.lean#L259) · [第 43 条 · 罚款区间](条文补录001.lean#L272) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L39) · [45](盐城市养犬管理条例.lean#L28) · [第 46 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 47 条 · 何时开始施行](条文补录14201.lean#L14) |
| [盐城市养老服务条例](原文/盐城市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e) | 77 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L142) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 7 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 8 条 · 并列五项任务](条文补录1101.lean#L104) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 规划方案核对](条文补录1401.lean#L26) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [19](盐城市养老服务条例.lean#L11) · [第 20 条 · 并列两项任务](条文补录1101.lean#L117) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 22 条 · 村居委员会职责](条文补录701.lean#L14) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 27 条 · 分句条件义务](条文补录601.lean#L118) · [第 28 条 · 工作日数余量](条文补录001.lean#L287) · [第 29 条 · 义务](行为规范001.lean#L80) · [第 30 条 · 数量下限](条文补录101.lean#L46) · [第 31 条 · 义务](行为规范001.lean#L84) · [第 32 条 · 义务](行为规范001.lean#L88) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L92) · [第 35 条 · 条件义务](条文补录401.lean#L93) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 38 条 · 支持事项](条文补录1501.lean#L68) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 43 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 44 条 · 支持事项](条文补录1501.lean#L82) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 46 条 · 义务](行为规范001.lean#L96) · [第 47 条 · 推动职责核对](条文补录2801.lean#L26) · [第 48 条 · 鼓励事项](条文补录1501.lean#L96) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 50 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 54 条 · 层级履行核对](条文补录4701.lean#L13) · [第 55 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 56 条 · 鼓励事项](条文补录1501.lean#L110) · [第 57 条 · 并列三项任务](条文补录1101.lean#L130) · [第 58 条 · 办理程度核对](条文补录2501.lean#L39) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L195) · [60](盐城市养老服务条例.lean#L69) · [第 61 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 62 条 · 鼓励事项](条文补录1501.lean#L124) · [第 63 条 · 并列三项任务](条文补录1101.lean#L143) · [第 64 条 · 鼓励事项](条文补录1501.lean#L138) · [65](盐城市养老服务条例.lean#L34) · [第 66 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 67 条 · 并列三项任务](条文补录1101.lean#L156) · [第 68 条 · 并列两项任务](条文补录1101.lean#L169) · [第 69 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 70 条 · 日数余量](条文补录001.lean#L301) · [第 71 条 · 义务](行为规范001.lean#L100) · [第 72 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 73 条 · 罚款区间](条文补录001.lean#L314) · [第 74 条 · 罚款区间](数值规则.lean#L53) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 76 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 77 条 · 何时开始施行](条文补录14201.lean#L28) |
| [盐城市农作物秸秆综合利用条例](原文/盐城市农作物秸秆综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L159) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L26) · [7](盐城市农作物秸秆综合利用条例.lean#L11) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 及时办理](条文补录1201.lean#L65) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 13 条 · 鼓励事项](条文补录1501.lean#L152) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [19](盐城市农作物秸秆综合利用条例.lean#L73) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 主体权利行使](条文补录901.lean#L25) · [第 22 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 25 条 · 村居委员会职责](条文补录701.lean#L27) · [第 26 条 · 并列三项任务](条文补录1101.lean#L182) · [27](盐城市农作物秸秆综合利用条例.lean#L33) · [28](盐城市农作物秸秆综合利用条例.lean#L87) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 罚款区间](数值规则.lean#L66) · [第 31 条 · 罚款区间](条文补录001.lean#L330) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 何时开始施行](条文补录14201.lean#L42) |
| [盐城市制定地方性法规条例](原文/盐城市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 13 条 · 办理程度核对](条文补录2501.lean#L52) · [第 14 条 · 决定审批主体](条文补录2201.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 数量下限](条文补录101.lean#L60) · [第 23 条 · 条件许可行为](条文补录901.lean#L38) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 决定审批主体](条文补录2201.lean#L25) · [第 26 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L65) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [33](盐城市制定地方性法规条例.lean#L11) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 过半数](条文补录101.lean#L73) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 38 条 · 制定编制主体](条文补录2201.lean#L38) · [第 39 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 40 条 · 派员职责核对](条文补录2801.lean#L78) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 42 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 43 条 · 条件义务](条文补录401.lean#L132) · [第 44 条 · 报告报送要求](条文补录2401.lean#L11) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [第 46 条 · 数量下限](条文补录101.lean#L86) · [第 47 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 48 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 49 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 50 条 · 过半数](条文补录101.lean#L99) · [第 51 条 · 可选决策程序](条文补录3101.lean#L54) · [第 52 条 · 可选办理方式](条文补录3101.lean#L68) · [第 53 条 · 可选决策程序](条文补录3101.lean#L82) · [第 54 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 55 条 · 日数余量](条文补录001.lean#L343) · [第 56 条 · 期限余量](数值规则.lean#L79) · [57](盐城市制定地方性法规条例.lean#L26) · [第 58 条 · 日数余量](条文补录001.lean#L356) · [第 59 条 · 数量下限](条文补录101.lean#L112) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 61 条 · 阶段义务](条文补录501.lean#L41) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 64 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 65 条 · 加强工作](条文补录1701.lean#L64) · [第 66 条 · 义务](行为规范001.lean#L107) · [第 67 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 68 条 · 主体许可行为](条文补录901.lean#L51) · [第 69 条 · 及时办理](条文补录1201.lean#L78) · [第 70 条 · 何时开始施行](条文补录14201.lean#L56) |
| [盐城市反食品浪费规定](原文/盐城市反食品浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L175) · [3](盐城市反食品浪费规定.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 义务](行为规范001.lean#L114) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 义务](行为规范001.lean#L122) · [第 10 条 · 义务](行为规范001.lean#L126) · [第 11 条 · 村居委员会职责](条文补录701.lean#L40) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 13 条 · 义务](行为规范001.lean#L130) · [第 14 条 · 并列三项任务](条文补录1101.lean#L195) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 18 条 · 及时办理](条文补录1201.lean#L91) · [第 19 条 · 法律法规转致](条文补录1001.lean#L104) · [第 20 条 · 罚款上限](条文补录101.lean#L124) · [第 21 条 · 何时开始施行](条文补录001.lean#L372) |
| [盐城市城乡规划条例](原文/盐城市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L191) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 决定审批主体](条文补录2201.lean#L51) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 10 条 · 组织实施主体](条文补录2201.lean#L64) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 16 条 · 编制文件](条文补录1601.lean#L168) · [第 17 条 · 分句条件义务](条文补录601.lean#L157) · [第 18 条 · 工作日数余量](条文补录001.lean#L385) · [第 19 条 · 标准规范核对](条文补录1401.lean#L39) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 规划方案核对](条文补录1401.lean#L52) · [第 23 条 · 数量下限](条文补录101.lean#L135) · [24](盐城市城乡规划条例.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L207) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 分句条件禁止](条文补录601.lean#L183) · [第 28 条 · 数量下限](条文补录101.lean#L148) · [第 29 条 · 条件义务](条文补录401.lean#L158) · [第 30 条 · 分句条件义务](条文补录601.lean#L196) · [第 31 条 · 分项义务](条文补录301.lean#L228) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 34 条 · 可选申请及提议](条文补录3101.lean#L110) · [35](盐城市城乡规划条例.lean#L33) · [第 36 条 · 清单义务适用](条文补录2001.lean#L27) · [第 37 条 · 期限余量](数值规则.lean#L94) · [第 38 条 · 数量上限](条文补录101.lean#L161) · [第 39 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 40 条 · 数量上限](条文补录101.lean#L172) · [第 41 条 · 工作日数余量](条文补录001.lean#L400) · [第 42 条 · 阶段义务](条文补录501.lean#L80) · [第 43 条 · 加强工作](条文补录1701.lean#L116) · [第 44 条 · 周期办理](条文补录1201.lean#L104) · [第 45 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 46 条 · 并列三项任务](条文补录1101.lean#L208) · [第 47 条 · 及时办理](条文补录1201.lean#L117) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 49 条 · 罚款区间](条文补录001.lean#L413) · [第 50 条 · 限期指令核对](条文补录2601.lean#L26) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 52 条 · 数量下限](条文补录101.lean#L186) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 55 条 · 何时开始施行](条文补录14201.lean#L70) |
| [盐城市安全生产条例](原文/盐城市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L279) · [9](盐城市安全生产条例.lean#L11) · [10](盐城市安全生产条例.lean#L63) · [第 11 条 · 报告报送要求](条文补录2401.lean#L37) · [第 12 条 · 分项义务](条文补录301.lean#L248) · [13](盐城市安全生产条例.lean#L84) · [14](盐城市安全生产条例.lean#L103) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L137) · [第 18 条 · 义务](行为规范001.lean#L141) · [第 19 条 · 义务](行为规范001.lean#L145) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L149) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L153) · [第 25 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L157) · [第 27 条 · 义务](行为规范001.lean#L161) · [28](盐城市安全生产条例.lean#L120) · [29](盐城市安全生产条例.lean#L135) · [30](盐城市安全生产条例.lean#L150) · [第 31 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 32 条 · 加强工作](条文补录1701.lean#L142) · [第 33 条 · 并列行为核对](条文补录2301.lean#L12) · [第 34 条 · 并列两项任务](条文补录1101.lean#L221) · [第 35 条 · 义务](行为规范001.lean#L165) · [第 36 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 39 条 · 并列三项任务](条文补录1101.lean#L234) · [第 40 条 · 分项义务](条文补录301.lean#L272) · [第 41 条 · 村居委员会职责](条文补录701.lean#L66) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 44 条 · 并列三项任务](条文补录1101.lean#L247) · [第 45 条 · 办理程度核对](条文补录2501.lean#L65) · [第 46 条 · 周期办理](条文补录1201.lean#L130) · [第 47 条 · 加强工作](条文补录1701.lean#L155) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 49 条 · 并列行为核对](条文补录2301.lean#L26) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 51 条 · 并列两项任务](条文补录1101.lean#L260) · [第 52 条 · 逐年办理](条文补录1201.lean#L143) · [第 53 条 · 职责分工事项](条文补录801.lean#L116) · [第 54 条 · 并列三项任务](条文补录1101.lean#L273) · [55](盐城市安全生产条例.lean#L35) · [56](盐城市安全生产条例.lean#L164) · [第 57 条 · 义务](行为规范001.lean#L169) · [第 58 条 · 阶段义务](条文补录501.lean#L93) · [第 59 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 60 条 · 义务](行为规范001.lean#L173) · [第 61 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 62 条 · 罚款区间](条文补录001.lean#L426) · [第 63 条 · 罚款区间](数值规则.lean#L108) · [第 64 条 · 罚款区间](条文补录001.lean#L441) · [第 65 条 · 罚款区间](条文补录001.lean#L454) · [第 66 条 · 罚款区间](条文补录001.lean#L467) · [第 67 条 · 罚款区间](条文补录001.lean#L480) · [第 68 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 69 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 70 条 · 何时开始施行](条文补录14201.lean#L84) |
| [盐城市扬尘污染防治条例](原文/盐城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L292) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 分项义务](条文补录301.lean#L308) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 并列四项任务](条文补录1101.lean#L286) · [第 8 条 · 鼓励支持职责核对](条文补录2801.lean#L104) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 10 条 · 分项义务](条文补录301.lean#L326) · [第 11 条 · 并列两项任务](条文补录1101.lean#L299) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L259) · [13](盐城市扬尘污染防治条例.lean#L11) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 15 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [17](盐城市扬尘污染防治条例.lean#L44) · [第 18 条 · 分句条件义务](条文补录601.lean#L209) · [第 19 条 · 清单义务适用](条文补录2001.lean#L55) · [第 20 条 · 清单义务适用](条文补录2001.lean#L69) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 22 条 · 清单义务适用](条文补录2001.lean#L83) · [第 23 条 · 层级履行核对](条文补录4701.lean#L58) · [24](盐城市扬尘污染防治条例.lean#L74) · [第 25 条 · 及时办理](条文补录1201.lean#L156) · [第 26 条 · 义务](行为规范001.lean#L180) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 28 条 · 义务](行为规范001.lean#L184) · [第 29 条 · 义务](行为规范001.lean#L188) · [第 30 条 · 义务](行为规范001.lean#L192) · [第 31 条 · 法律法规转致](条文补录1001.lean#L143) · [第 32 条 · 罚款区间](条文补录001.lean#L493) · [第 33 条 · 罚款区间](条文补录001.lean#L510) · [第 34 条 · 罚款区间](条文补录001.lean#L523) · [第 35 条 · 罚款区间](条文补录001.lean#L536) · [第 36 条 · 罚款区间](条文补录001.lean#L549) · [第 37 条 · 罚款区间](条文补录001.lean#L562) · [第 38 条 · 罚款区间](数值规则.lean#L121) · [第 39 条 · 罚款区间](条文补录001.lean#L575) · [第 40 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 42 条 · 何时开始施行](条文补录14201.lean#L98) |
| [盐城市排水管理条例](原文/盐城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 条件义务](条文补录401.lean#L171) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 8 条 · 并列三项任务](条文补录1101.lean#L312) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 11 条 · 并列义务](条文补录401.lean#L184) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 14 条 · 征求职责核对](条文补录2801.lean#L117) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [16](盐城市排水管理条例.lean#L11) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 18 条 · 期限余量](数值规则.lean#L134) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 义务](行为规范001.lean#L199) · [21](盐城市排水管理条例.lean#L32) · [第 22 条 · 义务](行为规范001.lean#L203) · [第 23 条 · 立即办理](条文补录1201.lean#L169) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 26 条 · 经准许或通过后的事项时序](条文补录14807.lean#L12) · [第 27 条 · 数量下限](条文补录101.lean#L197) · [第 28 条 · 义务](行为规范001.lean#L207) · [第 29 条 · 义务](行为规范001.lean#L211) · [第 30 条 · 义务](行为规范001.lean#L215) · [第 31 条 · 普遍禁止](条文补录701.lean#L79) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 33 条 · 职责分工事项](条文补录801.lean#L161) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 35 条 · 全部条件](条文补录001.lean#L588) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 39 条 · 义务](行为规范001.lean#L219) · [第 40 条 · 法律法规转致](条文补录1001.lean#L169) · [第 41 条 · 罚款区间](条文补录001.lean#L608) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 43 条 · 何时开始施行](条文补录14201.lean#L112) |
| [盐城市文明行为促进条例](原文/盐城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L345) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 5 条 · 分项义务](条文补录301.lean#L362) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L226) · [第 8 条 · 义务](行为规范001.lean#L230) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L235) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 19 条 · 组织开展职责核对](条文补录2801.lean#L130) · [第 20 条 · 并列义务](条文补录401.lean#L210) · [第 21 条 · 鼓励事项](条文补录1501.lean#L180) · [第 22 条 · 并列义务](条文补录401.lean#L223) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 26 条 · 鼓励事项](条文补录1501.lean#L194) · [第 27 条 · 推进职责核对](条文补录2801.lean#L143) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 30 条 · 并列两项任务](条文补录1101.lean#L325) · [第 31 条 · 义务](行为规范001.lean#L234) · [32](盐城市文明行为促进条例.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L238) · [第 34 条 · 推进职责核对](条文补录2801.lean#L156) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 36 条 · 会同办理](条文补录1201.lean#L221) · [第 37 条 · 义务](行为规范001.lean#L242) · [第 38 条 · 义务](行为规范001.lean#L246) · [第 39 条 · 加强工作](条文补录1701.lean#L181) · [第 40 条 · 义务](行为规范001.lean#L250) · [41](盐城市文明行为促进条例.lean#L26) · [第 42 条 · 推进职责核对](条文补录2801.lean#L169) · [第 43 条 · 分句条件义务](条文补录601.lean#L248) · [第 44 条 · 主体权利行使](条文补录901.lean#L64) · [第 45 条 · 条件权利行使](条文补录901.lean#L77) · [第 46 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 48 条 · 罚款区间](数值规则.lean#L147) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 50 条 · 条件许可行为](条文补录901.lean#L90) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 何时开始施行](条文补录14201.lean#L126) |
| [盐城市旅游业促进条例](原文/盐城市旅游业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 并列三项任务](条文补录1101.lean#L338) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 配合职责核对](条文补录2801.lean#L182) · [第 7 条 · 加强工作](条文补录1701.lean#L194) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 规划方案核对](条文补录1401.lean#L65) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 12 条 · 并列原则核对](条文补录1401.lean#L78) · [第 13 条 · 层级职责核对](条文补录4701.lean#L88) · [第 14 条 · 规划方案核对](条文补录1401.lean#L91) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 两项禁止](条文补录601.lean#L261) · [第 17 条 · 层级履行核对](条文补录4701.lean#L103) · [第 18 条 · 加强工作](条文补录1701.lean#L207) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 21 条 · 层级履行核对](条文补录4701.lean#L118) · [第 22 条 · 层级履行核对](条文补录4701.lean#L133) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 24 条 · 层级履行核对](条文补录4701.lean#L148) · [25](盐城市旅游业促进条例.lean#L11) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [第 27 条 · 鼓励事项](条文补录1501.lean#L222) · [第 28 条 · 层级履行核对](条文补录4701.lean#L163) · [29](盐城市旅游业促进条例.lean#L30) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 32 条 · 并列两项任务](条文补录1101.lean#L351) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 34 条 · 并列两项任务](条文补录1101.lean#L364) · [第 35 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 37 条 · 并列两项任务](条文补录1101.lean#L377) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 41 条 · 阶段义务](条文补录501.lean#L119) · [第 42 条 · 并列义务](条文补录401.lean#L249) · [第 43 条 · 会同办理](条文补录1201.lean#L234) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 45 条 · 禁止行为](条文补录001.lean#L621) · [第 46 条 · 禁止行为](条文补录001.lean#L639) · [第 47 条 · 工作日数余量](条文补录001.lean#L657) · [第 48 条 · 会同办理](条文补录1201.lean#L247) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 50 条 · 罚款区间](数值规则.lean#L160) · [第 51 条 · 同版引条前件](条文补录10201.lean#L12) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 53 条 · 何时开始施行](条文补录14201.lean#L140) |
| [盐城市残疾人保障条例](原文/盐城市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 3 条 · 两项禁止](条文补录601.lean#L274) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 9 条 · 会同职责核对](条文补录2801.lean#L195) · [第 10 条 · 层级履行核对](条文补录4701.lean#L178) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 12 条 · 明示主体的整句履行义务](条文补录15002.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 15 条 · 加强工作](条文补录1701.lean#L220) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 17 条 · 并列两项任务](条文补录1101.lean#L390) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L415) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L142) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 25 条 · 可选办理方式](条文补录3101.lean#L138) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 27 条 · 义务](行为规范001.lean#L257) · [第 28 条 · 条件义务](条文补录401.lean#L262) · [第 29 条 · 条件义务](条文补录401.lean#L275) · [第 30 条 · 会同办理](条文补录1201.lean#L260) · [31](盐城市残疾人保障条例.lean#L11) · [第 32 条 · 可选行为记录](条文补录9901.lean#L31) · [第 33 条 · 鼓励事项](条文补录1501.lean#L264) · [第 34 条 · 义务](行为规范001.lean#L261) · [第 35 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 38 条 · 办理程度核对](条文补录2501.lean#L130) · [39](盐城市残疾人保障条例.lean#L27) · [第 40 条 · 并列两项任务](条文补录1101.lean#L403) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 43 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 44 条 · 鼓励事项](条文补录1501.lean#L292) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 46 条 · 比例下限](条文补录101.lean#L209) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 48 条 · 并列义务](条文补录401.lean#L288) · [第 49 条 · 层级履行核对](条文补录4701.lean#L193) · [第 50 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 53 条 · 鼓励事项](条文补录1501.lean#L306) · [第 54 条 · 法律法规转致](条文补录1001.lean#L208) · [第 55 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 57 条 · 何时开始施行](条文补录001.lean#L671) |
| [盐城市海洋经济促进条例](原文/盐城市海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [6](盐城市海洋经济促进条例.lean#L11) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 9 条 · 加强工作](条文补录1701.lean#L233) · [第 10 条 · 义务](行为规范001.lean#L268) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 12 条 · 并列三项任务](条文补录1101.lean#L416) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [16](盐城市海洋经济促进条例.lean#L53) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 20 条 · 并列三项任务](条文补录1101.lean#L429) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [22](盐城市海洋经济促进条例.lean#L26) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 25 条 · 并列三项任务](条文补录1101.lean#L442) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 28 条 · 层级履行核对](条文补录4701.lean#L208) · [第 29 条 · 义务](行为规范001.lean#L272) · [第 30 条 · 义务](行为规范001.lean#L276) · [第 31 条 · 加强工作](条文补录1701.lean#L246) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 34 条 · 鼓励支持职责核对](条文补录2801.lean#L221) · [第 35 条 · 并列五项任务](条文补录1101.lean#L455) · [第 36 条 · 并列两项任务](条文补录1101.lean#L468) · [第 37 条 · 鼓励职责核对](条文补录2801.lean#L234) · [第 38 条 · 层级履行核对](条文补录4701.lean#L223) · [第 39 条 · 制定文件](条文补录1601.lean#L493) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 41 条 · 并列四项任务](条文补录1101.lean#L481) · [第 42 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 43 条 · 并列三项任务](条文补录1101.lean#L494) · [第 44 条 · 支持职责核对](条文补录2801.lean#L260) · [第 45 条 · 并列五项任务](条文补录1101.lean#L507) · [第 46 条 · 何时开始施行](条文补录001.lean#L684) |
| [盐城市消防条例](原文/盐城市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 村居委员会职责](条文补录701.lean#L118) · [第 4 条 · 普遍义务](条文补录701.lean#L131) · [第 5 条 · 层级履行核对](条文补录4701.lean#L238) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 8 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L520) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 14 条 · 标准规范核对](条文补录1401.lean#L104) · [第 15 条 · 并列三项任务](条文补录1101.lean#L533) · [第 16 条 · 阶段义务](条文补录501.lean#L132) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 18 条 · 分句条件义务](条文补录601.lean#L287) · [第 19 条 · 禁止行为](条文补录001.lean#L697) · [第 20 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 22 条 · 分句条件义务](条文补录601.lean#L300) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L67) · [第 25 条 · 分项禁止](条文补录301.lean#L401) · [26](盐城市消防条例.lean#L54) · [第 27 条 · 两项禁止](条文补录601.lean#L313) · [28](盐城市消防条例.lean#L11) · [第 29 条 · 数量下限](条文补录101.lean#L223) · [第 30 条 · 鼓励事项](条文补录1501.lean#L334) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 32 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 33 条 · 并列两项任务](条文补录1101.lean#L546) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L519) · [35](盐城市消防条例.lean#L68) · [第 36 条 · 行使条件与完整事项](条文补录2101.lean#L129) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 38 条 · 制定编制主体](条文补录2201.lean#L77) · [第 39 条 · 社会公开](条文补录1201.lean#L312) · [40](盐城市消防条例.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L301) · [第 42 条 · 法律法规转致](条文补录1001.lean#L234) · [第 43 条 · 罚款区间](条文补录001.lean#L715) · [第 44 条 · 罚款区间](条文补录001.lean#L732) · [第 45 条 · 罚款区间](条文补录001.lean#L745) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 47 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [48](施行日期.lean#L1) |
| [盐城市淮剧保护条例](原文/盐城市淮剧保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L422) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 4 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L348) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 并列两项任务](条文补录1101.lean#L559) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [14](盐城市淮剧保护条例.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L438) · [第 16 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L45) · [第 17 条 · 分项义务](条文补录301.lean#L462) · [第 18 条 · 并列两项任务](条文补录1101.lean#L572) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L419) · [21](盐城市淮剧保护条例.lean#L67) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 23 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 25 条 · 禁止](行为规范001.lean#L20) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 29 条 · 支持事项](条文补录1501.lean#L404) · [第 30 条 · 明示途径核对](条文补录2701.lean#L51) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 35 条 · 并列两项任务](条文补录1101.lean#L585) · [36](盐城市淮剧保护条例.lean#L40) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 38 条 · 支持职责核对](条文补录2801.lean#L273) · [第 39 条 · 并列两项任务](条文补录1101.lean#L598) · [第 40 条 · 并列四项任务](条文补录1101.lean#L611) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 43 条 · 责令事项核对](条文补录2601.lean#L40) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 46 条 · 何时开始施行](条文补录14201.lean#L154) |
| [盐城市物业管理条例](原文/盐城市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L483) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 5 条 · 分项义务](条文补录301.lean#L502) · [第 6 条 · 首项核对明列职责](条文补录17501.lean#L33) · [第 7 条 · 分项义务](条文补录301.lean#L529) · [第 8 条 · 义务](行为规范001.lean#L283) · [第 9 条 · 义务](行为规范001.lean#L287) · [第 10 条 · 主体许可行为](条文补录901.lean#L103) · [第 11 条 · 分句条件义务](条文补录601.lean#L326) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 13 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 15 条 · 分项义务](条文补录301.lean#L550) · [第 16 条 · 业主参与及分类表决](条文补录201.lean#L29) · [第 17 条 · 日数余量](条文补录001.lean#L758) · [第 18 条 · 期限余量](数值规则.lean#L176) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 20 条 · 主体许可行为](条文补录901.lean#L116) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 22 条 · 分句条件义务](条文补录601.lean#L352) · [23](盐城市物业管理条例.lean#L11) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 25 条 · 条件义务](条文补录401.lean#L314) · [第 26 条 · 分项义务](条文补录301.lean#L572) · [第 27 条 · 日数余量](条文补录001.lean#L772) · [第 28 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 29 条 · 阶段义务](条文补录501.lean#L145) · [第 30 条 · 主体许可行为](条文补录901.lean#L129) · [第 31 条 · 组织职责核对](条文补录2801.lean#L286) · [第 32 条 · 分项禁止](条文补录301.lean#L597) · [第 33 条 · 条件义务](条文补录401.lean#L327) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 阶段义务](条文补录501.lean#L158) · [第 37 条 · 明确事项核对](条文补录3001.lean#L12) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 39 条 · 并列义务](条文补录401.lean#L340) · [第 40 条 · 义务](行为规范001.lean#L291) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 42 条 · 期间履责分支核对](条文补录3701.lean#L12) · [第 43 条 · 禁止行为](条文补录001.lean#L790) · [第 44 条 · 提前量](条文补录101.lean#L236) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L299) · [46](盐城市物业管理条例.lean#L26) · [第 47 条 · 可选决策程序](条文补录3101.lean#L166) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 49 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 51 条 · 两项禁止](条文补录601.lean#L365) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 53 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 54 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 55 条 · 法律法规转致](条文补录1001.lean#L273) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 57 条 · 罚款区间](条文补录001.lean#L813) · [第 58 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 59 条 · 罚款区间](条文补录001.lean#L828) · [第 60 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L47) · [第 61 条 · 罚款区间](条文补录001.lean#L841) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 63 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 64 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 65 条 · 何时开始施行](条文补录14201.lean#L168) |
| [盐城市电梯安全条例](原文/盐城市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 6 条 · 义务](行为规范001.lean#L298) · [第 7 条 · 义务](行为规范001.lean#L302) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 9 条 · 适应关系核对](条文补录2701.lean#L64) · [第 10 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 11 条 · 分项义务](条文补录301.lean#L620) · [第 12 条 · 标准规范核对](条文补录1401.lean#L117) · [第 13 条 · 数量下限](条文补录101.lean#L248) · [第 14 条 · 支持事项](条文补录1501.lean#L432) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 17 条 · 日数余量](条文补录001.lean#L854) · [第 18 条 · 数量下限](条文补录101.lean#L260) · [19](盐城市电梯安全条例.lean#L11) · [第 20 条 · 期限余量](数值规则.lean#L190) · [第 21 条 · 数量下限](条文补录101.lean#L271) · [第 22 条 · 日数余量](条文补录001.lean#L868) · [第 23 条 · 分项禁止](条文补录301.lean#L642) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 27 条 · 工作日数余量](条文补录001.lean#L887) · [第 28 条 · 日数余量](条文补录001.lean#L901) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L171) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 31 条 · 数量下限](条文补录101.lean#L295) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 33 条 · 日数余量](条文补录001.lean#L915) · [第 34 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 36 条 · 工作日数余量](条文补录001.lean#L929) · [第 37 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 38 条 · 工作日数余量](条文补录001.lean#L944) · [第 39 条 · 两项禁止](条文补录601.lean#L378) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 41 条 · 义务](行为规范001.lean#L306) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 43 条 · 义务](行为规范001.lean#L310) · [第 44 条 · 义务](行为规范001.lean#L314) · [45](盐城市电梯安全条例.lean#L37) · [第 46 条 · 条件许可行为](条文补录901.lean#L142) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 48 条 · 义务](行为规范001.lean#L318) · [第 49 条 · 法律法规转致](条文补录1001.lean#L312) · [第 50 条 · 罚款区间](条文补录001.lean#L964) · [第 51 条 · 罚款区间](条文补录001.lean#L979) · [第 52 条 · 罚款区间](条文补录001.lean#L992) · [第 53 条 · 罚款区间](条文补录001.lean#L1005) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 55 条 · 罚款区间](条文补录001.lean#L1019) · [第 56 条 · 罚款区间](条文补录001.lean#L1032) · [第 57 条 · 罚款区间](条文补录001.lean#L1045) · [第 58 条 · 罚款区间](条文补录001.lean#L1059) · [第 59 条 · 罚款区间](条文补录001.lean#L1072) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 61 条 · 何时开始施行](条文补录001.lean#L1085) |
| [盐城市畜禽养殖污染防治条例](原文/盐城市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L670) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 5 条 · 层级职责核对](条文补录4701.lean#L253) · [第 6 条 · 并列两项任务](条文补录1101.lean#L624) · [第 7 条 · 直接负责事项](条文补录801.lean#L236) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 9 条 · 村居委员会职责](条文补录701.lean#L144) · [第 10 条 · 加强工作](条文补录1701.lean#L285) · [11](盐城市畜禽养殖污染防治条例.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 13 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [14](盐城市畜禽养殖污染防治条例.lean#L26) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 规划方案核对](条文补录1401.lean#L130) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [24](盐城市畜禽养殖污染防治条例.lean#L57) · [第 25 条 · 义务](行为规范001.lean#L325) · [第 26 条 · 加强工作](条文补录1701.lean#L298) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 28 条 · 层级履行核对](条文补录4701.lean#L268) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 30 条 · 层级履行核对](条文补录4701.lean#L283) · [第 31 条 · 法律法规转致](条文补录1001.lean#L351) · [第 32 条 · 罚款区间](数值规则.lean#L203) · [第 33 条 · 罚款上限](条文补录101.lean#L314) · [第 34 条 · 罚款区间](条文补录001.lean#L1098) · [第 35 条 · 罚款上限](条文补录101.lean#L325) · [第 36 条 · 罚款区间](条文补录001.lean#L1111) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 40 条 · 何时开始施行](条文补录14201.lean#L182) |
| [盐城市绿化条例](原文/盐城市绿化条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202408/t20240806_1191826.shtml) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L42) · [第 2 条 · 地域和事项](条文补录48101.lean#L70) · [第 3 条 · 适用语境与履行义务](条文补录48101.lean#L96) · [第 4 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L124) · [第 5 条 · 指定主体实际经办的核对](条文补录48101.lean#L152) · [第 6 条 · 单位及个人监督权核对](条文补录48101.lean#L179) · [第 7 条 · 表彰、奖励适用对象核对](条文补录48101.lean#L205) · [第 8 条 · 直接负责事项](条文补录48101.lean#L230) · [第 9 条 · 直接负责事项](条文补录48101.lean#L245) · [第 10 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L284) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录48101.lean#L313) · [第 12 条 · 政策表述与事项](条文补录48101.lean#L342) · [第 13 条 · 直接负责事项](条文补录48101.lean#L260) · [第 14 条 · 同一记录办理事项核对](条文补录48101.lean#L366) · [第 15 条 · 主体许可行为](条文补录48101.lean#L393) · [第 16 条 · 规划方案核对](条文补录48101.lean#L418) · [第 17 条 · 条件义务](条文补录48101.lean#L445) · [第 18 条 · 前一环节结束后的事项时序](条文补录48101.lean#L469) · [第 19 条 · 擅自行为限制](条文补录48101.lean#L499) · [第 20 条 · 正向行为及其限定核对](条文补录48101.lean#L523) · [21](盐城市绿化条例.lean#L16) · [第 22 条 · 标准规范核对](条文补录48101.lean#L551) · [第 23 条 · 条款中的公民权益与法定事项](条文补录48101.lean#L570) · [第 24 条 · 加强工作](条文补录48101.lean#L598) · [第 25 条 · 按明文援引核对办理](条文补录48101.lean#L622) · [第 26 条 · 直接禁止行为](条文补录48101.lean#L653) · [第 27 条 · 必经手续要求](条文补录48101.lean#L678) · [第 28 条 · 必经手续要求](条文补录48101.lean#L692) · [第 29 条 · 单项禁止记录核对](条文补录48101.lean#L717) · [第 30 条 · 分工和事项分别核对](条文补录48101.lean#L746) · [第 31 条 · 数量上限](条文补录48101.lean#L773) · [第 32 条 · 遵照依据核对](条文补录48101.lean#L797) · [第 33 条 · 建立或设立事项](条文补录48101.lean#L821) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录48101.lean#L858) · [第 35 条 · 建立或设立事项](条文补录48101.lean#L834) · [第 36 条 · 完整引文语境下的选择办理](条文补录48101.lean#L887) · [第 37 条 · 法律法规转致](条文补录48101.lean#L917) · [第 38 条 · 同版引款前件](条文补录48101.lean#L941) · [第 39 条 · 倍数罚款](条文补录48101.lean#L971) · [第 40 条 · 罚款区间](条文补录48101.lean#L997) · [第 41 条 · 按条内指引核对完整前件与适用依据分支](条文补录48101.lean#L1020) · [第 42 条 · 刑事责任分支](条文补录48101.lean#L1049) · [第 43 条 · 分项核对（古树定义）](条文补录48101.lean#L1068) · [第 44 条 · 何时开始施行](条文补录48101.lean#L1097) |
| [盐城市革命遗址和纪念设施保护条例](原文/盐城市革命遗址和纪念设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L686) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L637) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L332) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 层级履行核对](条文补录4701.lean#L298) · [第 11 条 · 并列义务](条文补录401.lean#L353) · [第 12 条 · 日数余量](条文补录001.lean#L1125) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 编制文件](条文补录1601.lean#L597) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 层级履行核对](条文补录4701.lean#L313) · [第 19 条 · 分项禁止](条文补录301.lean#L702) · [第 20 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [21](盐城市革命遗址和纪念设施保护条例.lean#L11) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 分句条件禁止](条文补录601.lean#L417) · [第 25 条 · 条件义务](条文补录401.lean#L366) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 27 条 · 分项义务](条文补录301.lean#L721) · [第 28 条 · 及时办理](条文补录1201.lean#L338) · [29](盐城市革命遗址和纪念设施保护条例.lean#L27) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 31 条 · 办理程度核对](条文补录2501.lean#L169) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 35 条 · 罚款区间](数值规则.lean#L216) · [第 36 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 37 条 · 罚款区间](条文补录001.lean#L1139) · [第 38 条 · 罚款区间](条文补录001.lean#L1152) · [第 39 条 · 罚款区间](条文补录001.lean#L1165) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 41 条 · 何时开始施行](条文补录14201.lean#L196) |
| [盐城市饮用水安全保护条例](原文/盐城市饮用水安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L742) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 6 条 · 直接负责事项](条文补录801.lean#L266) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 8 条 · 层级履行核对](条文补录4701.lean#L328) · [9](盐城市饮用水安全保护条例.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 规划方案核对](条文补录1401.lean#L143) · [12](盐城市饮用水安全保护条例.lean#L27) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L339) · [第 16 条 · 条件禁止](条文补录401.lean#L379) · [第 17 条 · 鼓励事项](条文补录1501.lean#L446) · [第 18 条 · 标准规范核对](条文补录1401.lean#L156) · [第 19 条 · 并列两项任务](条文补录1101.lean#L650) · [第 20 条 · 并列义务](条文补录401.lean#L392) · [第 21 条 · 义务](行为规范001.lean#L343) · [22](盐城市饮用水安全保护条例.lean#L55) · [第 23 条 · 数量下限](条文补录101.lean#L336) · [第 24 条 · 层级履行核对](条文补录4701.lean#L343) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L182) · [第 26 条 · 义务](行为规范001.lean#L347) · [第 27 条 · 条件义务](条文补录401.lean#L405) · [第 28 条 · 鼓励事项](条文补录1501.lean#L460) · [第 29 条 · 并列义务](条文补录401.lean#L418) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 33 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 34 条 · 禁止](行为规范001.lean#L351) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 36 条 · 分句条件禁止](条文补录601.lean#L430) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 38 条 · 义务](行为规范001.lean#L355) · [第 39 条 · 普遍禁止](条文补录701.lean#L157) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 41 条 · 禁止行为](条文补录001.lean#L1178) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 43 条 · 罚款区间](条文补录001.lean#L1196) · [第 44 条 · 任一情形](条文补录001.lean#L1209) · [第 45 条 · 罚款区间](数值规则.lean#L229) · [第 46 条 · 罚款区间](条文补录001.lean#L1227) · [第 47 条 · 分句条件义务](条文补录601.lean#L443) · [第 48 条 · 罚款区间](条文补录001.lean#L1240) · [第 49 条 · 罚款区间](条文补录001.lean#L1253) · [第 50 条 · 罚款区间](条文补录001.lean#L1266) · [第 51 条 · 罚款区间](条文补录001.lean#L1279) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 53 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 54 条 · 何时开始施行](条文补录14201.lean#L210) |
| [盐城市黄海湿地保护条例](原文/盐城市黄海湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L758) · [第 3 条 · 数量上限](条文补录101.lean#L348) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 6 条 · 层级职责核对](条文补录4701.lean#L358) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L312) · [第 9 条 · 并列两项任务](条文补录1101.lean#L663) · [第 10 条 · 列明手段与对应事项核对](条文补录14804.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L362) · [第 12 条 · 条件义务](条文补录401.lean#L431) · [第 13 条 · 并列公开核对](条文补录2301.lean#L68) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 16 条 · 普遍禁止](条文补录701.lean#L170) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 18 条 · 擅自行为禁止核对](条文补录15001.lean#L10) · [第 19 条 · 会同办理](条文补录1201.lean#L351) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 21 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 22 条 · 规划方案核对](条文补录1401.lean#L169) · [第 23 条 · 统筹职责核对](条文补录2801.lean#L325) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 25 条 · 阶段义务](条文补录501.lean#L184) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 27 条 · 数量上限](条文补录101.lean#L360) · [第 28 条 · 义务](行为规范001.lean#L366) · [第 29 条 · 义务](行为规范001.lean#L370) · [30](盐城市黄海湿地保护条例.lean#L11) · [第 31 条 · 并列两项任务](条文补录1101.lean#L676) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 33 条 · 阶段义务](条文补录501.lean#L197) · [第 34 条 · 条件义务](条文补录401.lean#L444) · [第 35 条 · 会同办理](条文补录1201.lean#L364) · [36](盐城市黄海湿地保护条例.lean#L27) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L161) · [第 38 条 · 罚款区间](数值规则.lean#L242) · [第 39 条 · 罚款区间](条文补录001.lean#L1297) · [第 40 条 · 同版引条前件](条文补录10201.lean#L30) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 42 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 43 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 44 条 · 何时开始施行](条文补录14201.lean#L224) |
