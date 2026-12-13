# 辽源市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 628 / 628 个可计条号，其中 611 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [辽源市养犬条例](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772)

索引公布日 2019-08-12，施行日 2019-11-01。

> 第十一条　犬只定期接受疫病免疫，养犬人应当领取犬只免疫证明。

[第 11 条 · 第二分句，免疫证明领取 · 查看 Lean 形式化](辽源市养犬条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二分句，免疫证明领取。养犬人应领取犬只免疫证明。 -/
inductive CertificateActor where
  | dogKeeper | otherPerson

def mustCollectDogCertificate : CertificateActor → Bool
  | .dogKeeper => true
  | .otherPerson => false

theorem dogKeeperMustCollectCertificate :
    mustCollectDogCertificate .dogKeeper = true := rfl

example : mustCollectDogCertificate .dogKeeper = true := rfl
example : mustCollectDogCertificate .otherPerson = false := rfl
```

</details>

> 第十八条　犬只繁殖幼犬的，养犬人应当自幼犬出生之日起三个月内，将超过限养数量的犬只转让他人或者送交犬只留检场所。

[第 18 条 · 幼犬出生后的超限处置 · 查看 Lean 形式化](辽源市养犬条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 幼犬出生后的超限处置。有超限犬只时，自幼犬出生起三个月内转让或者送交。 -/
def excessPuppiesPlaced (birthOccurred excess : Bool) (months : Nat)
    (transferred delivered : Bool) : Prop :=
  birthOccurred = true ∧ excess = true ∧ months ≤ 3 ∧
    (transferred = true ∨ delivered = true)
theorem excessPuppiesPlacedIff (months : Nat) (transferred delivered : Bool) :
    excessPuppiesPlaced true true months transferred delivered ↔
      (months ≤ 3 ∧ transferred = true) ∨ (months ≤ 3 ∧ delivered = true) := by
  simp [excessPuppiesPlaced, and_or_left]
example : excessPuppiesPlaced true true 3 false true := by
  unfold excessPuppiesPlaced
  decide
example : ¬ excessPuppiesPlaced true true 4 true false := by
  unfold excessPuppiesPlaced
  decide
```

</details>

> 第三十二条　违反本条例规定，养犬超过限定数量的，由公安机关责令限期改正；逾期未改正的，没收超过限定数量的犬只。

[第 32 条 · 养犬超限的分阶段处置 · 查看 Lean 形式化](辽源市养犬条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬超限的分阶段处置。公安机关先责令限期改正，逾期未改正才没收超限犬只。 -/
def excessDogConfiscation (exceeds ordered expired corrected : Bool) : Prop :=
  exceeds = true ∧ ordered = true ∧ expired = true ∧ corrected = false
theorem excessDogConfiscationIff (expired corrected : Bool) :
    excessDogConfiscation true true expired corrected ↔
      expired = true ∧ corrected = false := by
  simp [excessDogConfiscation]
example : excessDogConfiscation true true true false := by
  unfold excessDogConfiscation
  decide
example : ¬ excessDogConfiscation true true true true := by
  unfold excessDogConfiscation
  decide
```

</details>

> 第四十条　逾期未领回的走失犬只和被扣押的犬只，由犬只留检场所按照无主犬处理。
> 走失犬只和被扣押犬只在犬只留检场所期间产生的必需费用由走失犬只和被扣押犬只的养犬人承担。

[第 40 条 · 逾期未领回犬只的处理与留检必需费用 · 查看 Lean 形式化](辽源市养犬条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未领回犬只的处理与留检必需费用。逾期未领回的走失或扣押犬只，由犬只留检场所按无主犬处理。留检期间产生的必需费用由该犬的养犬人承担。 -/
inductive DogHoldingStatus where
  | lost | impounded | other

inductive DogHandlingActor where
  | holdingFacility

def coveredHeldDog : DogHoldingStatus → Bool
  | .lost | .impounded => true
  | .other => false

def ownerlessDogHandler (status : DogHoldingStatus) (unclaimedPastDeadline : Bool) :
    Option DogHandlingActor :=
  if coveredHeldDog status && unclaimedPastDeadline then some .holdingFacility else none

def keeperBearsHoldingCost (status : DogHoldingStatus)
    (incurredDuringHolding necessary : Bool) : Bool :=
  coveredHeldDog status && incurredDuringHolding && necessary

theorem unclaimedEligibleDogHandledByHoldingFacility (status : DogHoldingStatus)
    (h : coveredHeldDog status = true) :
    ownerlessDogHandler status true = some .holdingFacility := by
  simp [ownerlessDogHandler, h]

example : ownerlessDogHandler .impounded true = some .holdingFacility := rfl
example : ownerlessDogHandler .lost false = none := rfl
example : keeperBearsHoldingCost .lost true true = true := rfl
example : keeperBearsHoldingCost .impounded true false = false := rfl
example : keeperBearsHoldingCost .lost false true = false := rfl
```

</details>

### [辽源市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第十六条　村民委员会、村民广场、乡村集市、村卫生医疗机构等人群密集场所和三百户以上的村庄应当改造或者新建卫生公共厕所。
> A级乡村旅游经营单位和集中连片发展乡村旅游的村（屯）应当建设旅游厕所。

[第 16 条 · 第一款村庄户数及人群密集场所 · 查看 Lean 形式化](辽源市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款村庄户数及人群密集场所。人群密集场所或达到三百户的村庄应改造或新建卫生公共厕所。户数条件仅适用于村庄。 -/
def publicToiletRequired (crowded village : Prop) (households : Nat) : Prop :=
  crowded ∨ (village ∧ 300 ≤ households)

theorem publicToiletRequiredForVillage {crowded village : Prop} {households : Nat}
    (isVillage : village) (threshold : 300 ≤ households) :
    publicToiletRequired crowded village households :=
  Or.inr ⟨isVillage, threshold⟩

example : publicToiletRequired False True 300 := by
  unfold publicToiletRequired
  decide

example : ¬ publicToiletRequired False True 299 := by
  unfold publicToiletRequired
  decide

example : ¬ publicToiletRequired False False 300 := by
  unfold publicToiletRequired
  decide
```

</details>

### [辽源市冰雪产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5)

索引公布日 2025-04-14，施行日 2025-05-01。

> 第九条　市、县（区）体育主管部门和具备条件的学校，可以利用现有体育场馆、场地浇建符合标准的滑冰场，冰场面积、冰层厚度、防护设施、照明设备等应当达到规定标准。

[第 9 条 · 利用现有体育场馆和场地浇建滑冰场 · 查看 Lean 形式化](辽源市冰雪产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用现有体育场馆和场地浇建滑冰场。相关体育主管部门或具备条件的学校可以利用现有场地浇建符合规定标准的滑冰场。 -/
def existingRinkConstruction (sportsAuthority eligibleSchool existingVenue
    meetsStandards : Bool) : Prop :=
  (sportsAuthority = true ∨ eligibleSchool = true) ∧
    existingVenue = true ∧ meetsStandards = true
theorem existingRinkConstructionIff (sportsAuthority eligibleSchool meetsStandards : Bool) :
    existingRinkConstruction sportsAuthority eligibleSchool true meetsStandards ↔
      (sportsAuthority = true ∨ eligibleSchool = true) ∧ meetsStandards = true := by
  simp [existingRinkConstruction]
example : existingRinkConstruction false true true true := by
  unfold existingRinkConstruction
  decide
example : ¬ existingRinkConstruction true false true false := by
  unfold existingRinkConstruction
  decide
```

</details>

> 第二十五条　围绕全省冰雪产业发展的指导方针、战略定位和发展目标，建设集研发、生产、销售、服务于一体的冰雪装备制造产业基地。

[第 25 条 · 产业基地建设内容 · 查看 Lean 形式化](辽源市冰雪产业发展条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业基地建设内容。围绕省产业指导方针、战略定位与发展目标，建设集研发、生产、销售、服务于一体的基地。 -/
def winterEquipmentIndustrialBase (followsProvincialGuidelines matchesProvincialStrategy advancesProvincialGoals integratesResearch integratesProduction integratesSales integratesServices : Bool) : Bool :=
  followsProvincialGuidelines && matchesProvincialStrategy && advancesProvincialGoals && integratesResearch && integratesProduction && integratesSales && integratesServices

theorem winterEquipmentIndustrialBaseIff (followsProvincialGuidelines matchesProvincialStrategy advancesProvincialGoals integratesResearch integratesProduction integratesSales integratesServices : Bool) :
    winterEquipmentIndustrialBase followsProvincialGuidelines matchesProvincialStrategy advancesProvincialGoals integratesResearch integratesProduction integratesSales integratesServices = true ↔ followsProvincialGuidelines = true ∧ matchesProvincialStrategy = true ∧ advancesProvincialGoals = true ∧ integratesResearch = true ∧ integratesProduction = true ∧ integratesSales = true ∧ integratesServices = true := by
  simp [winterEquipmentIndustrialBase, Bool.and_eq_true, and_assoc]

example : winterEquipmentIndustrialBase true true true true true true true = true := by decide
example : winterEquipmentIndustrialBase false true true true true true true = false := by decide
example : winterEquipmentIndustrialBase true false true true true true true = false := by decide
example : winterEquipmentIndustrialBase true true false true true true true = false := by decide
example : winterEquipmentIndustrialBase true true true false true true true = false := by decide
example : winterEquipmentIndustrialBase true true true true false true true = false := by decide
example : winterEquipmentIndustrialBase true true true true true false true = false := by decide
example : winterEquipmentIndustrialBase true true true true true true false = false := by decide
```

</details>

> 第三十三条　发展多业态旅游住宿服务，开设关东民俗、生态休闲、冰雪运动等主题酒店，提高酒店现代化管理和服务水平。

[第 33 条 · 住宿服务发展 · 查看 Lean 形式化](辽源市冰雪产业发展条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宿服务发展。发展多业态旅游住宿、开设关东民俗等主题酒店，提高现代化管理和服务水平。 -/
def winterTourismAccommodation (developsMultipleLodgingFormats opensThemedHotels improvesModernHotelManagement improvesServiceStandards : Bool) : Bool :=
  developsMultipleLodgingFormats && opensThemedHotels && improvesModernHotelManagement && improvesServiceStandards

theorem winterTourismAccommodationIff (developsMultipleLodgingFormats opensThemedHotels improvesModernHotelManagement improvesServiceStandards : Bool) :
    winterTourismAccommodation developsMultipleLodgingFormats opensThemedHotels improvesModernHotelManagement improvesServiceStandards = true ↔ developsMultipleLodgingFormats = true ∧ opensThemedHotels = true ∧ improvesModernHotelManagement = true ∧ improvesServiceStandards = true := by
  simp [winterTourismAccommodation, Bool.and_eq_true, and_assoc]

example : winterTourismAccommodation true true true true = true := by decide
example : winterTourismAccommodation false true true true = false := by decide
example : winterTourismAccommodation true false true true = false := by decide
example : winterTourismAccommodation true true false true = false := by decide
example : winterTourismAccommodation true true true false = false := by decide
```

</details>

> 第四十七条　本条例自2025年5月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [辽源市城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第十二条　健全社区网格员队伍，开展社区网格日常工作。社区网格配备一名网格长和若干专兼职网格员，城市网格建立网格长、楼栋长和单元长的组织体系，农村网格建立网格长和村民代表的组织体系。

[第 12 条 · 城乡社区网格配置 · 查看 Lean 形式化](辽源市城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡社区网格配置。网格配备一名网格长和专兼职网格员，城市网格设楼栋长、单元长，农村网格有村民代表 -/
def gridStaffing (urban : Bool) (heads staff : Nat)
    (buildingHead unitHead villageRepresentative : Bool) : Prop :=
  heads = 1 ∧ 0 < staff ∧
    (if urban then buildingHead = true ∧ unitHead = true
     else villageRepresentative = true)

theorem urbanGridRequiresBothLevels {heads staff : Nat}
    {buildingHead unitHead villageRepresentative : Bool}
    (h : gridStaffing true heads staff buildingHead unitHead villageRepresentative) :
    heads = 1 ∧ buildingHead = true ∧ unitHead = true :=
  ⟨h.1, h.2.2⟩

example : gridStaffing false 1 2 false false true := by
  unfold gridStaffing
  decide

example : ¬ gridStaffing true 1 2 true false true := by
  unfold gridStaffing
  decide
```

</details>

> 第三十三条　居（村）民委员会可以依托社区综合服务设施建立志愿者服务站点，建立志愿者、服务对象和服务项目对接平台，开展家政、文体、心理疏导、医疗保健、法律咨询、安全防范等社区志愿服务活动。

[第 33 条 · 志愿服务站点及对接平台 · 查看 Lean 形式化](辽源市城乡社区治理促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务站点及对接平台。核查居村民委员会依托综合服务设施设点且平台覆盖志愿者、服务对象及服务项目的组织安排 -/
def volunteerSetup (committee facility station volunteers recipients projects : Bool) : Prop :=
  committee = true ∧ facility = true ∧ station = true ∧
  volunteers = true ∧ recipients = true ∧ projects = true

theorem matchingPlatformIncludesRecipientsAndProjects
    {committee facility station volunteers recipients projects : Bool}
    (h : volunteerSetup committee facility station volunteers recipients projects) :
    recipients = true ∧ projects = true :=
  h.2.2.2.2

example : volunteerSetup true true true true true true := by
  unfold volunteerSetup
  decide

example : ¬ volunteerSetup true true true true false true := by
  unfold volunteerSetup
  decide
```

</details>

### [辽源市城市供热管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd)

索引公布日 2022-08-08，施行日 2022-08-08。

> 第三十八条　因下列情形之一，热用户室内温度达不到规定标准或者合同约定温度的，供热经营企业不承担相应责任：
> （一）铺设、安装室内供热设施不符合技术规程或者设计标准的；
> （二）室内装修或者其他设施严重遮挡散热器，影响供热效果的。

[第 38 条 · 低温责任例外 · 查看 Lean 形式化](辽源市城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低温责任例外。室温低于适用标准或约定且由列举情形所致时免除相应责任，严重遮挡须影响供热效果 -/
def temperatureExemption
    (belowTarget defectiveInstallationCausedShortfall severelyBlocked
      affectedHeating obstructionCausedShortfall : Bool) : Bool :=
  belowTarget && (defectiveInstallationCausedShortfall ||
    (severelyBlocked && affectedHeating && obstructionCausedShortfall))

theorem unaffectedObstructionDoesNotTriggerExemption (belowTarget blocked caused : Bool) :
    temperatureExemption belowTarget false blocked false caused = false := by
  cases belowTarget <;> cases blocked <;> rfl

example : temperatureExemption true false true true true = true := by decide
example : temperatureExemption true false true false true = false := by decide
```

</details>

> 第五十六条　应急接管期间，接管企业应当采取有效措施，向热用户提供安全稳定的供热服务，对接管项目收取的热费及支出情况单独记账，独立核算，接受有关部门的监督，发现问题及时整改。接管企业为保障基本供热服务所产生的改造、运行等费用，被接管企业应及时足额偿还。

[第 56 条 · 应急接管项目记账及整改 · 查看 Lean 形式化](辽源市城市供热管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急接管项目记账及整改。应急接管期间要求安全稳定供热、热费及支出分别实行项目单独记账、独立核算并接受监督，发现问题须及时整改 -/
def takeoverChecklist
    (safeStableHeating separateFeeLedger separateExpenseLedger independentAccounting
      supervised issueFound timelyCorrection : Bool) : Bool :=
  safeStableHeating && separateFeeLedger && separateExpenseLedger &&
    independentAccounting && supervised && (!issueFound || timelyCorrection)

theorem unresolvedFindingFailsTakeoverChecklist (heating fees expenses accounting oversight : Bool) :
    takeoverChecklist heating fees expenses accounting oversight true false = false := by
  simp [takeoverChecklist]

example : takeoverChecklist true true true true true false false = true := by decide
example : takeoverChecklist true true true true true true false = false := by decide
```

</details>

> 第六十二条　违反本条例规定，建设单位未对新建建筑配套供热设施进行验收或者验收不合格交付使用的，依据《建设工程质量管理条例》规定处罚。

[第 62 条 · 新建建筑配套供热设施验收 · 查看 Lean 形式化](辽源市城市供热管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建建筑配套供热设施验收。建设单位未验收，或者验收不合格且交付使用，触发按建设工程质量管理条例处罚的转引 -/
inductive HeatingAcceptance where
  | missing | failed | passed

def acceptancePenaltyReferral
    (newBuildingSupportingHeating : Bool) (acceptance : HeatingAcceptance)
    (delivered : Bool) : Bool :=
  newBuildingSupportingHeating &&
    match acceptance with
    | .missing => true
    | .failed => delivered
    | .passed => false

theorem passingAcceptancePrecludesReferral (covered delivered : Bool) :
    acceptancePenaltyReferral covered .passed delivered = false := by
  simp [acceptancePenaltyReferral]

example : acceptancePenaltyReferral true .failed true = true := by decide
example : acceptancePenaltyReferral true .failed false = false := by decide
```

</details>

### [辽源市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第二十二条　生活垃圾应当按照下列要求进行分类处理：
> （一）有害垃圾应当进行无害化处理，其中属于危险废物的，应当交由有资质的危险废物处理企业进行处理；
> （二）可回收物应当进行再生资源利用处理，无法回收利用的可以通过焚烧发电等方式进行无害化处理；
> （三）厨余垃圾应当交由具备相应资质的单位，通过生化处理、制沼、堆肥技术或者其他无害化方式处理和利用；
> （四）其他垃圾采取焚烧发电等方式进行无害化处理。

[第 22 条 · 第二项可回收物处理 · 查看 Lean 形式化](辽源市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项可回收物处理。在可回收物范围内，能够回收利用时适用再生资源利用要求；无法回收利用时可以进行无害化处理。 -/
def recyclableTreatmentComplies (canRecover recoveredAsResource harmlessTreatment : Prop) : Prop :=
  (canRecover ∧ recoveredAsResource) ∨ (¬ canRecover ∧ harmlessTreatment)

theorem recyclableMaterialNeedsResourceRecovery
    {canRecover recoveredAsResource harmlessTreatment : Prop}
    (recoverable : canRecover)
    (complies : recyclableTreatmentComplies canRecover recoveredAsResource harmlessTreatment) :
    recoveredAsResource := by
  rcases complies with recovered | fallback
  · exact recovered.2
  · exact False.elim (fallback.1 recoverable)

example : recyclableTreatmentComplies False False True := by
  unfold recyclableTreatmentComplies
  decide

example : ¬ recyclableTreatmentComplies True False True := by
  unfold recyclableTreatmentComplies
  decide
```

</details>

### [辽源市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8)

索引公布日 2023-06-12，施行日 2023-08-01。

> 第七条　鼓励和加强城市绿化的科学研究和科技成果转化应用，推广城市绿化先进技术；提倡社会捐助、绿地认养等多元化绿化方式。

[第 7 条 · 社会参与方式 · 查看 Lean 形式化](辽源市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会参与方式。列示社会捐助、绿地认养两种提倡的方式。 -/
def namedParticipation (donation adoption : Bool) : Bool := donation || adoption

theorem namedParticipationRule (d : Bool) : namedParticipation d true = true := by simp [namedParticipation]

example : namedParticipation false true = true := by decide
example : namedParticipation false false = false := by decide
```

</details>

> 第三十一条　在进行城市绿化植物病虫害防治时，不得使用国家禁止使用的农药，防止环境污染，保证人畜安全，减少杀伤有益生物。

[第 31 条 · 国家禁用农药的禁止适用条件 · 查看 Lean 形式化](辽源市城市绿化条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家禁用农药的禁止适用条件。在城市绿化植物病虫害防治中，国家禁用农药触发禁止规定。 -/
def pesticideBan (urbanPlantControl nationallyBanned : Bool) : Bool := urbanPlantControl && nationallyBanned

theorem pesticideBanRule (u : Bool) : pesticideBan u false = false := by simp [pesticideBan]

example : pesticideBan true true = true := by decide
example : pesticideBan true false = false := by decide
```

</details>

### [辽源市室外公共体育设施管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe)

索引公布日 2023-04-10，施行日 2023-06-01。

> 第十三条　公园、广场、景观绿地等城市市政场所的管理单位是该场所室外公共体育设施的管理单位；乡镇人民政府、街道办事处、村民委员会是自建、体育行政主管部门配建的室外公共体育设施的管理单位；物业服务企业或者其他管理人是住宅小区范围内室外公共体育设施的管理单位。

[第 13 条 · 室外公共体育设施的管理单位 · 查看 Lean 形式化](辽源市室外公共体育设施管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室外公共体育设施的管理单位。城市市政场所由该场所管理单位管理。乡镇人民政府、街道办事处、村民委员会管理其自建或由体育行政主管部门配建的设施。住宅小区由物业服务企业或其他管理人管理。 -/
inductive LocalSportsBody where
  | townshipGovernment | subdistrictOffice | villageCommittee

inductive SportsInstallation where
  | selfBuilt | allocatedBySportsAuthority | other

inductive SportsFacilityContext where
  | municipalVenue
  | localBody (body : LocalSportsBody) (installation : SportsInstallation)
  | residentialCommunity

inductive SportsManager where
  | venueManager
  | localBody (body : LocalSportsBody)
  | propertyServiceEnterpriseOrOtherManager

def outdoorSportsManager : SportsFacilityContext → Option SportsManager
  | .municipalVenue => some .venueManager
  | .localBody body .selfBuilt | .localBody body .allocatedBySportsAuthority =>
    some (.localBody body)
  | .localBody _ .other => none
  | .residentialCommunity => some .propertyServiceEnterpriseOrOtherManager

theorem localBodiesManageBothConstructionSources (body : LocalSportsBody) :
    outdoorSportsManager (.localBody body .selfBuilt) = some (.localBody body) ∧
    outdoorSportsManager (.localBody body .allocatedBySportsAuthority) =
      some (.localBody body) := ⟨rfl, rfl⟩

example : outdoorSportsManager .municipalVenue = some .venueManager := rfl
example : outdoorSportsManager .residentialCommunity =
    some .propertyServiceEnterpriseOrOtherManager := rfl
example : outdoorSportsManager (.localBody .villageCommittee .other) = none := rfl
```

</details>

> 第二十一条　违反本条例规定，擅自改变室外公共体育设施的功能和用途，侵占体育场地、拆除或者损坏体育器材、设施，妨碍体育设施正常使用的，由体育行政主管部门予以制止，责令改正；侵占、破坏室外公共体育设施的，并可处实际损失五倍以下的罚款。

[第 21 条 · 侵占、破坏室外公共体育设施时可并处的罚款上限 · 查看 Lean 形式化](辽源市室外公共体育设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侵占、破坏室外公共体育设施时可并处的罚款上限。仅刻画侵占或者破坏时并处罚款的适用情形与法定数额上限。 -/
def concurrentFineWithinLimit (occupied damaged : Bool) (loss fine : Nat) : Prop :=
  (occupied = true ∨ damaged = true) ∧ fine ≤ 5 * loss

theorem fine_above_fivefold_loss_exceeds_authorization
    (occupied damaged : Bool) (loss fine : Nat) (h : 5 * loss < fine) :
    ¬ concurrentFineWithinLimit occupied damaged loss fine := by
  intro allowed
  exact Nat.not_lt_of_ge allowed.2 h

example : concurrentFineWithinLimit true false 100 500 := by
  unfold concurrentFineWithinLimit
  decide

example : ¬ concurrentFineWithinLimit false true 100 501 := by
  unfold concurrentFineWithinLimit
  decide

example : ¬ concurrentFineWithinLimit false false 100 500 := by
  unfold concurrentFineWithinLimit
  decide
```

</details>

### [辽源市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436)

索引公布日 2020-12-07，施行日 2021-01-01。

> 第十八条　鼓励无偿献血及捐献造血干细胞、遗体、人体器官的行为。

[第 18 条 · 捐献鼓励范围 · 查看 Lean 形式化](辽源市文明行为促进条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献鼓励范围。鼓励无偿献血及捐献造血干细胞、遗体或人体器官。 -/
inductive DonationKind where
  | blood | hematopoieticStemCells | body | humanOrgan | other
def liaoyuanEncouragesDonation (kind : DonationKind) (unpaidBlood : Bool) : Bool :=
  match kind with
  | .blood => unpaidBlood
  | .hematopoieticStemCells | .body | .humanOrgan => true
  | .other => false
theorem liaoyuanBloodDonationEncouragementIff (unpaidBlood : Bool) :
    liaoyuanEncouragesDonation .blood unpaidBlood = true ↔ unpaidBlood = true := by rfl
example : liaoyuanEncouragesDonation .body true = true := by decide
example : liaoyuanEncouragesDonation .blood false = false := by decide
```

</details>

> 第二十八条　国家机关、企事业单位、社会团体和基层群众性自治组织对于其工作场所、营业场所或服务区域内的不文明行为，应当予以劝阻；属于违法行为的，及时报告有关行政执法部门并协助取证。

[第 28 条 · 单位对其场所内不文明行为的处理 · 查看 Lean 形式化](辽源市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位对其场所内不文明行为的处理。有关单位应当劝阻，属于违法行为的还应及时报告并协助取证。 -/
def conductResponse (coveredEntity ownArea unlawful dissuaded reported assisted : Bool) : Prop :=
  coveredEntity = true ∧ ownArea = true ∧ dissuaded = true ∧
    (unlawful = true → reported = true ∧ assisted = true)
theorem unlawfulConductResponseIff (dissuaded reported assisted : Bool) :
    conductResponse true true true dissuaded reported assisted ↔
      dissuaded = true ∧ reported = true ∧ assisted = true := by
  simp [conductResponse]
example : conductResponse true true false true false false := by
  unfold conductResponse
  decide
example : ¬ conductResponse true true true true true false := by
  unfold conductResponse
  decide
```

</details>

> 第三十二条　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作提出意见和建议，对违反本条例的不文明行为和相关部门、单位不履行文明行为促进工作职责予以投诉、举报。负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。

[第 32 条 · 投诉举报处理职责 · 查看 Lean 形式化](辽源市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理职责。负责部门依法及时处理和答复，并为投诉举报人保密。 -/
def complaintHandling (responsible lawfulTimelyHandling lawfulTimelyReply
    keptConfidential : Bool) : Prop :=
  responsible = true ∧ lawfulTimelyHandling = true ∧ lawfulTimelyReply = true ∧
    keptConfidential = true
theorem complaintHandlingWithPrivacyIff (handling reply confidentiality : Bool) :
    complaintHandling true handling reply confidentiality ↔
      handling = true ∧ reply = true ∧ confidentiality = true := by
  simp [complaintHandling]
example : complaintHandling true true true true := by
  unfold complaintHandling
  decide
example : ¬ complaintHandling true true true false := by
  unfold complaintHandling
  decide
```

</details>

> 第三十六条　违反本条例文明行为规定，情节恶劣、社会影响较大的，行政执法部门可以依法将单位或者个人不文明行为纳入信用记录，必要时可以向其上级主管部门或者所在单位通报。

[第 36 条 · 严重不文明行为的信用记录和通报 · 查看 Lean 形式化](辽源市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重不文明行为的信用记录和通报。违法且情节恶劣、社会影响较大时可依法纳入信用记录，必要时可向指定对象通报。 -/
def creditConductCase (violated egregious broadImpact : Bool) : Prop :=
  violated = true ∧ egregious = true ∧ broadImpact = true
def creditConductNotice (violated egregious broadImpact necessary eligibleRecipient : Bool) : Prop :=
  creditConductCase violated egregious broadImpact ∧ necessary = true ∧
    eligibleRecipient = true
theorem creditConductNoticeIff (necessary eligibleRecipient : Bool) :
    creditConductNotice true true true necessary eligibleRecipient ↔
      necessary = true ∧ eligibleRecipient = true := by
  simp [creditConductNotice, creditConductCase]
example : creditConductNotice true true true true true := by
  unfold creditConductNotice creditConductCase
  decide
example : ¬ creditConductNotice true true true false true := by
  unfold creditConductNotice creditConductCase
  decide
```

</details>

### [辽源市杨木水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第四条　辽源市、东辽县、龙山区（以下分别简称市、县、区）人民政府，负责本行政区域水源的水环境质量，对下级人民政府以及本级人民政府有关部门及其负责人，在水源保护方面的工作情况，进行考核评价和绩效评估。

[第 4 条 · 水源保护考核评价和绩效评估 · 查看 Lean 形式化](辽源市杨木水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源保护考核评价和绩效评估。市、县、区人民政府考核下级人民政府及本级政府有关部门和其负责人在水源保护方面的工作。 -/
def waterProtectionReview (lowerGovernment relevantDepartment departmentHead
    evaluated assessed : Bool) : Prop :=
  (lowerGovernment = true ∨ relevantDepartment = true ∨ departmentHead = true) ∧
    evaluated = true ∧ assessed = true
theorem waterProtectionReviewIff (evaluated assessed : Bool) :
    waterProtectionReview false true false evaluated assessed ↔
      evaluated = true ∧ assessed = true := by
  simp [waterProtectionReview]
example : waterProtectionReview true false false true true := by
  unfold waterProtectionReview
  decide
example : ¬ waterProtectionReview false false true true false := by
  unfold waterProtectionReview
  decide
```

</details>

> 第二十二条　一级保护区内25度以上的坡耕地应当按照省有关规定退耕还林，由村民委员会上报县级人民政府林业主管部门，申报列入省级退耕还林补贴计划，享受退耕还林补贴待遇。

[第 22 条 · 一级保护区坡耕地退耕还林补贴申报 · 查看 Lean 形式化](辽源市杨木水库饮用水水源保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区坡耕地退耕还林补贴申报。一级保护区内二十五度以上的坡耕地按省有关规定退耕还林，由村民委员会向县级林业主管部门上报申报。 -/
def slopeSubsidySubmission (primaryZone cropland : Bool) (degrees : Nat)
    (byVillageCommittee toCountyForestry : Bool) : Prop :=
  primaryZone = true ∧ cropland = true ∧ 25 ≤ degrees ∧
    byVillageCommittee = true ∧ toCountyForestry = true
theorem slopeSubsidySubmissionIff (degrees : Nat) :
    slopeSubsidySubmission true true degrees true true ↔ 25 ≤ degrees := by
  simp [slopeSubsidySubmission]
example : slopeSubsidySubmission true true 25 true true := by
  unfold slopeSubsidySubmission
  decide
example : ¬ slopeSubsidySubmission true true 24 true true := by
  unfold slopeSubsidySubmission
  decide
```

</details>

### [辽源市柞蚕产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa)

索引公布日 2022-08-08，施行日 2022-10-01。

> 第十八条　任何单位和个人不得在蚕场内进行下列破坏蚕场的行为：
> （一）开垦、采石、挖沙、取土、建坟、放牧、砍柴、搂草、刨柞树根等；
> （二）侵占、毁坏蚕场及蚕场基础设施；
> （三）排放废水、废气，倾倒、堆放固体废物及其他有毒有害物质；
> （四）蚕期内喷洒非利蚕类农药；
> （五）非生产用机动车进入蚕场；
> （六）餐饮、烧烤、露营等损害蚕场环境的活动；
> （七）法律、法规禁止的其他行为。

[第 18 条 · 蚕场破坏行为禁令的部分列举 · 查看 Lean 形式化](辽源市柞蚕产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蚕场破坏行为禁令的部分列举。对任何主体，在蚕场内开采石料、挖沙、侵占设施或驾驶非生产机动车进入触发禁令。 -/
def groundProtectionBan (inGround quarry sand occupy nonProductionVehicle : Bool) : Bool := inGround && (quarry || sand || occupy || nonProductionVehicle)

theorem groundProtectionBanRule (q s o v : Bool) : groundProtectionBan false q s o v = false := rfl

example : groundProtectionBan true false true false false = true := by decide
example : groundProtectionBan false true true true true = false := by decide
```

</details>

> 第二十五条　蚕场可以因地制宜，结合土壤、气候、生态环境等自然因素，林下间作药材、山野菜、食用菌等经济作物，实行多种经营增产增收。

[第 25 条 · 林下间作的列举作物 · 查看 Lean 形式化](辽源市柞蚕产业发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林下间作的列举作物。结合当地自然条件，列示药材、山野菜及食用菌三种间作对象。 -/
def listedIntercrop (localConditions herbs wildVegetables edibleFungi : Bool) : Bool := localConditions && (herbs || wildVegetables || edibleFungi)

theorem listedIntercropRule (h w e : Bool) : listedIntercrop false h w e = false := rfl

example : listedIntercrop true false true false = true := by decide
example : listedIntercrop false true true true = false := by decide
```

</details>

> 第二十七条　完善柞蚕产品存储设施建设，研究推广适合柞蚕产品存储的新方法、新技术，延长柞蚕产品的供应期。

[第 27 条 · 存储安排 · 查看 Lean 形式化](辽源市柞蚕产业发展条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 存储安排。将完善存储设施、研究并推广适合的存储技术作为本条列举安排。 -/
def storageMeasures (facilities research promote : Bool) : Bool := facilities && research && promote

theorem storageMeasuresRule (f r : Bool) : storageMeasures f r false = false := by simp [storageMeasures]

example : storageMeasures true true true = true := by decide
example : storageMeasures true false true = false := by decide
```

</details>

### [辽源市梅花鹿产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140)

索引公布日 2024-06-18，施行日 2024-08-01。

> 第三条　本条例所称东丰梅花鹿，是指收录在《国家畜禽遗传资源品种名录》中，具备特有生理遗传特征的东丰梅花鹿培育品种。

[第 3 条 · 品种名录及特征条件 · 查看 Lean 形式化](辽源市梅花鹿产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品种名录及特征条件。将名录收录和特有特征作为并列条件。 -/
def dongfengDeerCriteria (listed distinctive : Bool) : Bool := listed && distinctive

theorem dongfengDeerCriteriaRule : dongfengDeerCriteria false true = false := rfl

example : dongfengDeerCriteria true true = true := by decide
example : dongfengDeerCriteria false true = false := by decide
```

</details>

> 第八条　支持建立东丰梅花鹿种质资源保护基地。支持梅花鹿基因库、种公鹿站、遗传资源保种场、核心育种场和净化场建设，提高梅花鹿良种纯度及种用生产性能。

[第 8 条 · 支持对象 · 查看 Lean 形式化](辽源市梅花鹿产业发展促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持对象。本条支持建立东丰保护基地并支持五类明列设施建设；模型核对支持范围。 -/
inductive DeerProject where
  | dongfengProtectionBase | geneticResourceBank | studStation | conservationFarm
  | coreBreedingFarm | purificationFarm | other
  deriving DecidableEq
def deerFacilityEligibleForSupport (project : DeerProject) : Bool := project != .other
theorem deerResourceFacilitySupportIff (project : DeerProject) :
    deerFacilityEligibleForSupport project = true ↔ project ≠ .other := by
  cases project <;> decide
example : deerFacilityEligibleForSupport .dongfengProtectionBase = true := by decide
example : deerFacilityEligibleForSupport .other = false := by decide
```

</details>

> 第十一条　在主要生态功能区、幼龄林地、未成林造林地以及封山禁牧区以外，可以利用林下土地资源适度开展梅花鹿养殖，但不得改变地表形态、林地用途，不得影响林木正常生长。

[第 11 条 · 林下养殖的区位和林地保护 · 查看 Lean 形式化](辽源市梅花鹿产业发展促进条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林下养殖的区位和林地保护。林下适度养殖须位于排除区外且保持地表形态、林地用途及林木正常生长。 -/
def forestUseConditions (outside moderate surface use trees : Bool) : Bool := outside && moderate && surface && use && trees

theorem forestUseConditionsRule (a b c d : Bool) : forestUseConditions a b c false d = false := by cases d <;> simp [forestUseConditions]

example : forestUseConditions true true true true true = true := by decide
example : forestUseConditions true true true false true = false := by decide
```

</details>

> 第十七条　未经检验、检疫或者经检验、检疫不合格的梅花鹿产品不得销售。

[第 17 条 · 销售前检验检疫要求 · 查看 Lean 形式化](辽源市梅花鹿产业发展促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售前检验检疫要求。以检验合格、检疫合格表示相应手续和结果均满足。 -/
def marketGate (inspectionPassed quarantinePassed : Bool) : Bool := inspectionPassed && quarantinePassed

theorem marketGateRule (i : Bool) : marketGate i false = false := by simp [marketGate]

example : marketGate true true = true := by decide
example : marketGate true false = false := by decide
```

</details>

> 第二十八条　加强资源整合，突出东丰梅花鹿特色文化，开发东丰梅花鹿标志文化旅游纪念品、精装梅花鹿产品、精品文化旅游线路。

[第 28 条 · 地方特色旅游开发事项 · 查看 Lean 形式化](辽源市梅花鹿产业发展促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方特色旅游开发事项。列示原文点名的三类开发对象。 -/
def namedTourismItem (souvenir packagedProduct route : Bool) : Bool := souvenir || packagedProduct || route

theorem namedTourismItemRule (s p : Bool) : namedTourismItem s p true = true := by simp [namedTourismItem]

example : namedTourismItem false false true = true := by decide
example : namedTourismItem false false false = false := by decide
```

</details>

### [辽源市河道垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第二十三条　违反本条例规定，造成水污染或者环境污染的，由县级以上人民政府生态环境主管部门根据有关法律、法规予以处罚。

[第 23 条 · 违反条例并造成污染时的生态环境主管部门处罚管辖 · 查看 Lean 形式化](辽源市河道垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例并造成污染时的生态环境主管部门处罚管辖。仅刻画本条对违反条例并造成水污染或环境污染的案件指定的部门、层级及对有关法律法规的引用。 -/
def environmentalPenaltyReferral
    (violated causedWaterPollution causedEnvironmentalPollution
      countyOrAbove environmentalAuthority underRelevantLaws : Bool) : Prop :=
  violated = true ∧
    (causedWaterPollution = true ∨ causedEnvironmentalPollution = true) ∧
    countyOrAbove = true ∧ environmentalAuthority = true ∧ underRelevantLaws = true

theorem violation_causing_pollution_triggers_environmental_penalty_referral
    (violated causedWaterPollution causedEnvironmentalPollution : Bool)
    (violation : violated = true)
    (pollution : causedWaterPollution = true ∨ causedEnvironmentalPollution = true) :
    environmentalPenaltyReferral violated causedWaterPollution
      causedEnvironmentalPollution true true true :=
  ⟨violation, pollution, rfl, rfl, rfl⟩

example : environmentalPenaltyReferral true false true true true true := by
  unfold environmentalPenaltyReferral
  decide

example : ¬ environmentalPenaltyReferral true true false false true true := by
  unfold environmentalPenaltyReferral
  decide

example : ¬ environmentalPenaltyReferral false true false true true true := by
  unfold environmentalPenaltyReferral
  decide
```

</details>

### [辽源市煤矿文化遗产保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692)

索引公布日 2018-04-08，施行日 2018-05-01。

> 第二十五条　未经市人民政府文化主管部门批准，煤矿文化遗产的保护责任人，不得拆除、改建、添建煤矿文化遗产建筑物、构筑物的内外结构或者改变其色彩色调。

[第 25 条 · 保护责任人未经批准改变建筑物或构筑物 · 查看 Lean 形式化](辽源市煤矿文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护责任人未经批准改变建筑物或构筑物。保护责任人进行指定结构变动或改变色彩色调时，适用未经市人民政府文化主管部门批准的禁止规则。 -/
def heritageAlterationProhibited (responsible structuralChange colorChange approved : Prop) : Prop :=
  responsible ∧ (structuralChange ∨ colorChange) ∧ ¬ approved

theorem unapprovedColorChangeProhibited {responsible structuralChange colorChange approved : Prop}
    (isResponsible : responsible) (changesColor : colorChange) (noApproval : ¬ approved) :
    heritageAlterationProhibited responsible structuralChange colorChange approved :=
  ⟨isResponsible, Or.inr changesColor, noApproval⟩

example : heritageAlterationProhibited True False True False := by
  unfold heritageAlterationProhibited
  decide

example : ¬ heritageAlterationProhibited True True False True := by
  unfold heritageAlterationProhibited
  decide
```

</details>

> 第二十九条　保护责任人拒不履行修缮义务的，市人民政府可以对煤矿文化遗产实施抢救修缮，所需费用由保护责任人负担。

[第 29 条 · 拒不履行修缮义务后的费用承担 · 查看 Lean 形式化](辽源市煤矿文化遗产保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不履行修缮义务后的费用承担。发生拒不履行修缮义务且市人民政府实施抢救修缮时，保护责任人承担该次所需费用。 -/
def rescueRepairCostTrigger (refusesDuty cityPerformsRescueRepair : Prop) : Prop :=
  refusesDuty ∧ cityPerformsRescueRepair

theorem rescueRepairCostApplies {refusesDuty cityPerformsRescueRepair : Prop}
    (refusal : refusesDuty) (repair : cityPerformsRescueRepair) :
    rescueRepairCostTrigger refusesDuty cityPerformsRescueRepair :=
  ⟨refusal, repair⟩

example : rescueRepairCostTrigger True True := by
  unfold rescueRepairCostTrigger
  decide

example : ¬ rescueRepairCostTrigger True False := by
  unfold rescueRepairCostTrigger
  decide
```

</details>

### [辽源市电动车停放充电消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a)

索引公布日 2024-12-02，施行日 2025-01-01。

> 第三条　本规定所称电动车，是指以车载蓄电池为能源，实现电助力或者电驱动的电动自行车、电动轻便摩托车、电动摩托车、电动三轮车、低速电动四轮车等。

[第 3 条 · 列举车型的能源和驱动条件 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举车型的能源和驱动条件。已列举车型须使用车载蓄电池并具备电助力或电驱动。 -/
def listedVehicle (category onboard assisted driven : Bool) : Bool := category && onboard && (assisted || driven)

theorem listedVehicleRule (c a d : Bool) : listedVehicle c false a d = false := by simp [listedVehicle]

example : listedVehicle true true false true = true := by decide
example : listedVehicle true false true false = false := by decide
```

</details>

> 第四条　电动车停放充电消防安全管理工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。

[第 4 条 · 管理原则 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。记录政府统一领导、部门依法监管、单位全面负责和公民积极参与四项。 -/
def governancePrinciples (government department organization citizens : Bool) : Bool := government && department && organization && citizens

theorem governancePrinciplesRule (g d o : Bool) : governancePrinciples g d o false = false := by simp [governancePrinciples]

example : governancePrinciples true true true true = true := by decide
example : governancePrinciples true true false true = false := by decide
```

</details>

> 第六条　乡（镇）人民政府、街道办事处应当落实消防安全网格化管理措施，指导、支持和帮助村（居）民委员会开展电动车停放充电消防安全检查等工作；指导督促物业服务人对其服务管理区域内电动车停放场所和充电设施等涉及消防安全的管理工作。

[第 6 条 · 基层政府履职要素 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层政府履职要素。乡镇政府或街道办落实网格管理、协助村居委并指导督促物业服务人。 -/
def localGovernmentDuties (grid support supervise : Bool) : Bool := grid && support && supervise

theorem localGovernmentDutiesRule (g s : Bool) : localGovernmentDuties g s false = false := by simp [localGovernmentDuties]

example : localGovernmentDuties true true true = true := by decide
example : localGovernmentDuties true false true = false := by decide
```

</details>

> 第八条　住宅小区的电动车停放场所和充电设施的消防安全由物业服务人负责管理；无物业服务人的，由依法确定的管理人负责管理。

[第 8 条 · 住宅小区责任主体 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区责任主体。有物业服务人时由其管理，否则由依法确定的管理人管理。 -/
inductive ParkingManager where
  | propertyService
  | legallyDesignated
  deriving DecidableEq

def residentialManager (hasService : Bool) : ParkingManager :=
  if hasService then .propertyService else .legallyDesignated

theorem noServiceUsesDesignated : residentialManager false = .legallyDesignated := rfl

example : residentialManager true = .propertyService := by decide
example : residentialManager false ≠ .propertyService := by decide
```

</details>

> 第九条　机关、团体、企业、事业等单位以及住宅小区以外居住人员较为集中的集体宿舍、公寓等场所的管理责任人对管理区域内的电动车停放场所和充电设施的消防安全进行管理。

[第 9 条 · 管理责任适用范围 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理责任适用范围。机关等单位或小区外人员较集中场所的管理责任人负责管理区域内的设施。 -/
def venueDuty (organization concentratedOutside inArea : Bool) : Bool := (organization || concentratedOutside) && inArea

theorem venueDutyRule (o c : Bool) : venueDuty o c false = false := by simp [venueDuty]

example : venueDuty false true true = true := by decide
example : venueDuty true false false = false := by decide
```

</details>

> 第十一条　电动车停放场所和充电设施应当符合有关技术标准和下列要求：
> （一）应当与其他建筑、疏散通道、安全出口保持有效的安全距离，并按照消防技术标准配备消防设施、器材，不得占用防火间距、消防车通道和消防车登高操作场地；
> （二）确需毗邻其他建筑、疏散通道、安全出口或者设置在建筑内停车场中的，应当符合相关消防安全要求；
> （三）充电设施线路敷设应当符合技术标准和消防安全管理规定，设置专用充电配电箱；充电设施应当具备过充断开、过流保护、短路保护等功能，按照规范配备监控、报警、灭火等设备；在室内场所设置的，还应当采取防火防烟分隔措施；
> （四）设置充电柜、换电柜等充电设施应当符合国家标准；
> （五）其他有关电动车停放场所和充电设施的消防安全要求。

[第 11 条 · 国标适用范围 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国标适用范围。将第四项中的充电柜和换电柜作为应符合国家标准的列举对象。 -/
def nationalStandardApplies (chargingCabinet swappingCabinet : Bool) : Bool := chargingCabinet || swappingCabinet

theorem nationalStandardAppliesRule (c : Bool) : nationalStandardApplies c true = true := by simp [nationalStandardApplies]

example : nationalStandardApplies false true = true := by decide
example : nationalStandardApplies false false = false := by decide
```

</details>

> 第十五条　电动车和电动车蓄电池集中充电设施所有人、管理人，应当履行下列职责：
> （一）投入运营的充电设施以及运营场所设置应当符合国家、省、市有关规范标准和要求，同时与居民住宅保持安全距离；
> （二）集中充电设施应当符合本规定第十一条第三项的有关安全要求；
> （三）建立消防安全管理制度，全面落实消防安全管理主体责任，加强检查巡查，建立健全应急预案，定期开展应急疏散演练；
> （四）加强充电设施日常安全检查，确保运营、维护的充电设施、电池符合安全要求，其中电池还应当符合电动车电池出厂核定电压要求。
> （五）其他依法应当履行的消防安全职责。

[第 15 条 · 集中充电运营管理制度 · 查看 Lean 形式化](辽源市电动车停放充电消防安全管理规定.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中充电运营管理制度。第三项明示管理制度、主体责任、巡查、应急预案及定期疏散演练。 -/
def managementDuties (system responsibility patrol plan drills : Bool) : Bool := system && responsibility && patrol && plan && drills

theorem managementDutiesRule (s r p e : Bool) : managementDuties s r p e false = false := by simp [managementDuties]

example : managementDuties true true true true true = true := by decide
example : managementDuties true true true false true = false := by decide
```

</details>

### [辽源市辽河流域协同保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d)

索引公布日 2023-12-15，施行日 2024-01-01。

> 第五条　市人民政府应当按照下列规定与长春市、四平市（以下简称毗邻市）建立健全辽河流域水环境保护联动和协商机制：
> （一）建立健全联席会议制度；
> （二）加强联防联控机制建设；
> （三）健全联合执法检查机制；
> （四）完善信息互通共享机制。

[第 5 条 · 辽源与毗邻市联动和协商机制 · 查看 Lean 形式化](辽源市辽河流域协同保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辽源与毗邻市联动和协商机制。把联席会议、联防联控、联合执法检查和信息互通共享作为对规定机制的四项独立要求。 -/
def coordinationComplete (jointMeetings jointPrevention jointInspections informationSharing : Prop) : Prop :=
  jointMeetings ∧ jointPrevention ∧ jointInspections ∧ informationSharing

theorem coordinationRequiresInformationSharing
    {jointMeetings jointPrevention jointInspections informationSharing : Prop}
    (missing : ¬ informationSharing) :
    ¬ coordinationComplete jointMeetings jointPrevention jointInspections informationSharing :=
  fun complete => missing complete.2.2.2

example : coordinationComplete True True True True := by
  unfold coordinationComplete
  decide

example : ¬ coordinationComplete True True True False := by
  unfold coordinationComplete
  decide
```

</details>

> 第十六条　本条例未规定的辽河流域水环境保护措施、保护责任、禁止情形和法律责任等，适用有关法律法规的规定。

[第 16 条 · 辽河流域水环境事项的补充适用 · 查看 Lean 形式化](辽源市辽河流域协同保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辽河流域水环境事项的补充适用。本条例未规定的辽河流域水环境事项适用有关法律法规。所列事项包括保护措施、保护责任、禁止情形及法律责任。 -/
def appliesRelevantLawsAsFallback (isLiaoBasinWaterMatter providedByOrdinance : Bool) :
    Bool :=
  isLiaoBasinWaterMatter && !providedByOrdinance

theorem unaddressedRiverBasinWaterMatterUsesFallback :
    appliesRelevantLawsAsFallback true false = true := rfl

example : appliesRelevantLawsAsFallback true false = true := rfl
example : appliesRelevantLawsAsFallback true true = false := rfl
example : appliesRelevantLawsAsFallback false false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [辽源市养犬条例](原文/辽源市养犬条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 5 条 · 授权范围和办理记录](条文补录14801.lean#L12) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [11](辽源市养犬条例.lean#L59) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 全部条件](条文补录001.lean#L14) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 15 条 · 工作日数余量](条文补录001.lean#L31) · [第 16 条 · 义务](行为规范001.lean#L38) · [第 17 条 · 日数余量](条文补录001.lean#L45) · [18](辽源市养犬条例.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L63) · [第 20 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L14) · [第 23 条 · 条件义务](条文补录401.lean#L15) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 25 条 · 工作日数余量](条文补录001.lean#L76) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 29 条 · 立即办理](条文补录1201.lean#L13) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [32](辽源市养犬条例.lean#L31) · [第 33 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 34 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 35 条 · 罚款区间](条文补录001.lean#L89) · [第 36 条 · 罚款上限](条文补录101.lean#L13) · [第 37 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L110) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [40](辽源市养犬条例.lean#L77) · [第 41 条 · 期限余量](数值规则.lean#L11) · [第 42 条 · 何时开始施行](条文补录14201.lean#L14) |
| [辽源市农村人居环境治理条例](原文/辽源市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 层级职责核对](条文补录4701.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 条件义务](条文补录401.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L45) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 分句条件义务](条文补录601.lean#L14) · [第 9 条 · 义务履行逐份记录核对](条文补录14802.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L49) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L13) · [第 13 条 · 分项义务](条文补录301.lean#L52) · [第 14 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 15 条 · 办理程度核对](条文补录2501.lean#L26) · [16](辽源市农村人居环境治理条例.lean#L11) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 规定要求核对](条文补录1401.lean#L13) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 24 条 · 分项禁止](条文补录301.lean#L72) · [第 25 条 · 推进职责核对](条文补录2801.lean#L13) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L53) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 30 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 32 条 · 罚款区间](数值规则.lean#L25) · [第 33 条 · 罚款区间](条文补录001.lean#L123) · [第 34 条 · 罚款区间](条文补录001.lean#L136) · [第 35 条 · 罚款区间](条文补录001.lean#L149) · [第 36 条 · 罚款区间](条文补录001.lean#L162) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 何时开始施行](条文补录14201.lean#L28) |
| [辽源市冰雪产业发展条例](原文/辽源市冰雪产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 层级履行核对](条文补录4701.lean#L43) · [9](辽源市冰雪产业发展条例.lean#L11) · [第 10 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 11 条 · 层级履行核对](条文补录4701.lean#L58) · [第 12 条 · 并列三项任务](条文补录1101.lean#L39) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L60) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 层级履行核对](条文补录4701.lean#L88) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [25](辽源市冰雪产业发展条例.lean#L41) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 30 条 · 并列两项任务](条文补录1101.lean#L65) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [33](辽源市冰雪产业发展条例.lean#L62) · [第 34 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 36 条 · 并列三项任务](条文补录1101.lean#L78) · [第 37 条 · 并列三项任务](条文补录1101.lean#L91) · [第 38 条 · 并列三项任务](条文补录1101.lean#L104) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 41 条 · 并列四项任务](条文补录1101.lean#L117) · [第 42 条 · 并列两项任务](条文补录1101.lean#L130) · [第 43 条 · 制定文件](条文补录1601.lean#L12) · [第 44 条 · 层级履行核对](条文补录4701.lean#L103) · [第 45 条 · 并列三项任务](条文补录1101.lean#L143) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [47](施行日期.lean#L1) |
| [辽源市城乡社区治理促进条例](原文/辽源市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 分项义务](条文补录301.lean#L123) · [第 4 条 · 组织活动](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L67) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L71) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L12) · [12](辽源市城乡社区治理促进条例.lean#L11) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L118) · [第 17 条 · 义务](行为规范001.lean#L75) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 20 条 · 并列义务](条文补录401.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L79) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 24 条 · 义务](行为规范001.lean#L83) · [第 25 条 · 义务](行为规范001.lean#L87) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 27 条 · 层级履行核对](条文补录4701.lean#L133) · [第 28 条 · 两项禁止](条文补录601.lean#L27) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 支持职责核对](条文补录2801.lean#L39) · [第 32 条 · 鼓励事项](条文补录1501.lean#L54) · [33](辽源市城乡社区治理促进条例.lean#L36) · [第 34 条 · 制定文件](条文补录1601.lean#L38) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 38 条 · 加强工作](条文补录1701.lean#L38) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 40 条 · 主体许可行为](条文补录901.lean#L12) · [第 41 条 · 法律法规转致](条文补录1001.lean#L26) · [第 42 条 · 任一情形](条文补录001.lean#L175) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 44 条 · 何时开始施行](条文补录001.lean#L190) |
| [辽源市城市供热管理条例](原文/辽源市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L94) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L98) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L102) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 11 条 · 义务](行为规范001.lean#L106) · [第 12 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 义务](行为规范001.lean#L110) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 条件禁止](条文补录401.lean#L67) · [第 21 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 义务与禁止](条文补录601.lean#L53) · [第 26 条 · 阶段禁止](条文补录501.lean#L28) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 义务](行为规范001.lean#L114) · [第 29 条 · 分句条件义务](条文补录601.lean#L66) · [第 30 条 · 禁止行为](条文补录001.lean#L203) · [第 31 条 · 义务](行为规范001.lean#L118) · [第 32 条 · 条件义务](条文补录401.lean#L93) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 34 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 35 条 · 阶段义务](条文补录501.lean#L41) · [第 36 条 · 条件义务](条文补录401.lean#L106) · [第 37 条 · 条件义务](条文补录401.lean#L119) · [38](辽源市城市供热管理条例.lean#L11) · [第 39 条 · 条件义务](条文补录401.lean#L132) · [第 40 条 · 任一情形](条文补录001.lean#L222) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 42 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 44 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 45 条 · 条件义务](条文补录401.lean#L145) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 47 条 · 及时办理](条文补录1201.lean#L26) · [第 48 条 · 义务](行为规范001.lean#L122) · [第 49 条 · 阶段义务](条文补录501.lean#L54) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 51 条 · 义务](行为规范001.lean#L126) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 53 条 · 任一情形](条文补录001.lean#L239) · [第 54 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 55 条 · 义务](行为规范001.lean#L130) · [56](辽源市城市供热管理条例.lean#L31) · [第 57 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 58 条 · 义务](行为规范001.lean#L134) · [第 59 条 · 组织活动](条文补录1701.lean#L51) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 61 条 · 罚款区间](条文补录001.lean#L260) · [62](辽源市城市供热管理条例.lean#L49) · [第 63 条 · 罚款区间](条文补录001.lean#L273) · [第 64 条 · 罚款区间](条文补录001.lean#L286) · [第 65 条 · 倍数罚款](条文补录101.lean#L26) · [第 66 条 · 罚款区间](条文补录001.lean#L299) · [第 67 条 · 任一情形](条文补录001.lean#L312) · [第 68 条 · 罚款区间](条文补录001.lean#L330) · [第 69 条 · 罚款区间](条文补录001.lean#L343) · [第 70 条 · 何时开始施行](条文补录14201.lean#L42) |
| [辽源市城市生活垃圾分类管理条例](原文/辽源市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列三项任务](条文补录1101.lean#L169) · [第 7 条 · 并列两项任务](条文补录1101.lean#L182) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 会同办理](条文补录1201.lean#L39) · [第 10 条 · 并列义务](条文补录401.lean#L171) · [第 11 条 · 依规办理核对](条文补录3801.lean#L40) · [第 12 条 · 禁止](行为规范001.lean#L141) · [第 13 条 · 义务](行为规范001.lean#L145) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 17 条 · 层级履行核对](条文补录4701.lean#L148) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 分项义务](条文补录301.lean#L144) · [第 21 条 · 分项义务](条文补录301.lean#L167) · [22](辽源市城市生活垃圾分类管理条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L149) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 25 条 · 社会公开](条文补录1201.lean#L65) · [第 26 条 · 并列义务](条文补录401.lean#L184) · [第 27 条 · 并列两项任务](条文补录1101.lean#L195) · [第 28 条 · 罚款区间](条文补录001.lean#L398) · [第 29 条 · 罚款区间](数值规则.lean#L65) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 31 条 · 何时开始施行](条文补录14201.lean#L56) |
| [辽源市城市绿化条例](原文/辽源市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L156) · [7](辽源市城市绿化条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L160) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 符合要求核对](条文补录3801.lean#L68) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 14 条 · 工作日数余量](条文补录001.lean#L411) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 鼓励事项](条文补录1501.lean#L96) · [第 18 条 · 条件义务](条文补录401.lean#L197) · [第 19 条 · 制定文件](条文补录1601.lean#L77) · [第 20 条 · 并列义务](条文补录401.lean#L210) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 22 条 · 并列三项任务](条文补录1101.lean#L208) · [第 23 条 · 义务](行为规范001.lean#L164) · [第 24 条 · 禁止](行为规范001.lean#L168) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 29 条 · 任一情形](条文补录001.lean#L425) · [第 30 条 · 禁止行为](条文补录001.lean#L442) · [31](辽源市城市绿化条例.lean#L23) · [第 32 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L464) · [第 35 条 · 罚款区间](条文补录001.lean#L478) · [第 36 条 · 罚款区间](条文补录001.lean#L491) · [第 37 条 · 罚款区间](数值规则.lean#L78) · [第 38 条 · 罚款区间](条文补录001.lean#L504) · [第 39 条 · 倍数罚款](条文补录101.lean#L40) · [第 40 条 · 罚款区间](条文补录001.lean#L517) · [第 41 条 · 何时开始施行](条文补录001.lean#L534) |
| [辽源市室外公共体育设施管理条例](原文/辽源市室外公共体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 依规办理核对](条文补录3801.lean#L96) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 8 条 · 征求职责核对](条文补录2801.lean#L52) · [第 9 条 · 规定要求核对](条文补录1401.lean#L52) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [13](辽源市室外公共体育设施管理条例.lean#L47) · [第 14 条 · 义务](行为规范001.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 两项禁止](条文补录601.lean#L157) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L27) · [21](辽源市室外公共体育设施管理条例.lean#L11) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 何时开始施行](条文补录14201.lean#L70) |
| [辽源市文明行为促进条例](原文/辽源市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L206) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [18](辽源市文明行为促进条例.lean#L81) · [第 19 条 · 并列两项任务](条文补录1101.lean#L221) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 23 条 · 推进职责核对](条文补录2801.lean#L65) · [第 24 条 · 加强工作](条文补录1701.lean#L90) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 26 条 · 推进职责核对](条文补录2801.lean#L78) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L90) · [28](辽源市文明行为促进条例.lean#L11) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 30 条 · 鼓励事项](条文补录1501.lean#L124) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L42) · [32](辽源市文明行为促进条例.lean#L30) · [第 33 条 · 同句分段核对权利与义务](条文补录13001.lean#L12) · [第 34 条 · 并列三项任务](条文补录1101.lean#L234) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [36](辽源市文明行为促进条例.lean#L50) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 38 条 · 何时开始施行](条文补录14201.lean#L84) |
| [辽源市杨木水库饮用水水源保护条例](原文/辽源市杨木水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [4](辽源市杨木水库饮用水水源保护条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 层级履行核对](条文补录4701.lean#L163) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 并列两项任务](条文补录1101.lean#L247) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 10 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 层级履行核对](条文补录4701.lean#L178) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L547) · [第 17 条 · 标准规范核对](条文补录1401.lean#L65) · [第 18 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 19 条 · 办理管理主体](条文补录2201.lean#L12) · [第 20 条 · 禁止行为](条文补录001.lean#L564) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [22](辽源市杨木水库饮用水水源保护条例.lean#L31) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 禁止行为](条文补录001.lean#L580) · [第 25 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 26 条 · 层级履行核对](条文补录4701.lean#L193) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 28 条 · 并列行为核对](条文补录2301.lean#L26) · [第 29 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 31 条 · 层级履行核对](条文补录4701.lean#L208) · [第 32 条 · 制定文件](条文补录1601.lean#L116) · [第 33 条 · 立即办理](条文补录1201.lean#L91) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 35 条 · 立即办理](条文补录1201.lean#L104) · [第 36 条 · 条件义务](条文补录401.lean#L249) · [第 37 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 38 条 · 罚款区间](条文补录001.lean#L596) · [第 39 条 · 罚款区间](条文补录001.lean#L609) · [第 40 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 41 条 · 同版引款前件](条文补录10201.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L622) · [第 43 条 · 罚款区间](数值规则.lean#L91) · [第 44 条 · 罚款区间](条文补录001.lean#L635) · [第 45 条 · 罚款区间](条文补录001.lean#L649) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 47 条 · 任一情形](条文补录001.lean#L662) · [第 48 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 49 条 · 何时开始施行](条文补录14201.lean#L98) |
| [辽源市柞蚕产业发展条例](原文/辽源市柞蚕产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L175) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 6 条 · 义务](行为规范001.lean#L179) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 义务](行为规范001.lean#L183) · [第 10 条 · 义务](行为规范001.lean#L187) · [第 11 条 · 义务](行为规范001.lean#L191) · [第 12 条 · 义务](行为规范001.lean#L195) · [第 13 条 · 义务](行为规范001.lean#L199) · [第 14 条 · 数量上限](条文补录101.lean#L54) · [第 15 条 · 义务](行为规范001.lean#L203) · [第 16 条 · 义务](行为规范001.lean#L207) · [第 17 条 · 禁止](行为规范001.lean#L211) · [18](辽源市柞蚕产业发展条例.lean#L11) · [第 19 条 · 可选办理方式](条文补录3101.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L215) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 22 条 · 制定编制主体](条文补录2201.lean#L25) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 24 条 · 条件禁止](条文补录401.lean#L262) · [25](辽源市柞蚕产业发展条例.lean#L30) · [第 26 条 · 义务](行为规范001.lean#L219) · [27](辽源市柞蚕产业发展条例.lean#L42) · [第 28 条 · 支持事项](条文补录1501.lean#L138) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 义务](行为规范001.lean#L223) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L227) · [第 33 条 · 义务](行为规范001.lean#L231) · [第 34 条 · 义务](行为规范001.lean#L235) · [第 35 条 · 义务](行为规范001.lean#L239) · [第 36 条 · 义务](行为规范001.lean#L243) · [第 37 条 · 义务](行为规范001.lean#L247) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 39 条 · 罚款区间](条文补录001.lean#L678) · [第 40 条 · 罚款区间](条文补录001.lean#L692) · [第 41 条 · 罚款区间](条文补录001.lean#L705) · [第 42 条 · 罚款区间](数值规则.lean#L104) · [第 43 条 · 同版引款前件](条文补录10201.lean#L30) · [第 44 条 · 罚款区间](条文补录001.lean#L718) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 46 条 · 何时开始施行](条文补录14201.lean#L112) |
| [辽源市梅花鹿产业发展促进条例](原文/辽源市梅花鹿产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [3](辽源市梅花鹿产业发展促进条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L181) · [8](辽源市梅花鹿产业发展促进条例.lean#L69) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 10 条 · 办理程度核对](条文补录2501.lean#L91) · [11](辽源市梅花鹿产业发展促进条例.lean#L23) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 禁止行为](条文补录001.lean#L731) · [第 15 条 · 义务](行为规范001.lean#L254) · [第 16 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [17](辽源市梅花鹿产业发展促进条例.lean#L35) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 21 条 · 地方行动与政策成效分开记录](条文补录16701.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L258) · [第 23 条 · 义务](行为规范001.lean#L262) · [第 24 条 · 义务](行为规范001.lean#L266) · [第 25 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [28](辽源市梅花鹿产业发展促进条例.lean#L47) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 30 条 · 组织开展职责核对](条文补录2801.lean#L104) · [第 31 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 33 条 · 何时开始施行](条文补录001.lean#L749) |
| [辽源市河道垃圾治理条例](原文/辽源市河道垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 办理管理主体](条文补录2201.lean#L38) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 9 条 · 禁止行为](条文补录001.lean#L762) · [第 10 条 · 义务](行为规范001.lean#L273) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L277) · [第 15 条 · 义务](行为规范001.lean#L281) · [第 16 条 · 义务](行为规范001.lean#L285) · [第 17 条 · 加强工作](条文补录1701.lean#L116) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 同版引条前件](条文补录10201.lean#L48) · [第 22 条 · 罚款区间](数值规则.lean#L117) · [23](辽源市河道垃圾治理条例.lean#L11) · [第 24 条 · 何时开始施行](条文补录14201.lean#L126) |
| [辽源市煤矿文化遗产保护条例](原文/辽源市煤矿文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L292) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 禁止事项正反记录核对](条文补录9701.lean#L112) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L296) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L104) · [第 13 条 · 日数余量](条文补录001.lean#L780) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 16 条 · 条件义务](条文补录401.lean#L275) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 分句条件义务](条文补录601.lean#L183) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 21 条 · 制定编制主体](条文补录2201.lean#L51) · [第 22 条 · 分句条件义务](条文补录601.lean#L196) · [第 23 条 · 决定审批主体](条文补录2201.lean#L64) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [25](辽源市煤矿文化遗产保护条例.lean#L11) · [第 26 条 · 提前量](条文补录101.lean#L71) · [第 27 条 · 条件义务](条文补录401.lean#L288) · [第 28 条 · 及时办理](条文补录1201.lean#L117) · [29](辽源市煤矿文化遗产保护条例.lean#L32) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 32 条 · 可选行为记录](条文补录9901.lean#L12) · [第 33 条 · 逐项权限核对](条文补录4301.lean#L60) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 36 条 · 罚款区间](条文补录001.lean#L793) · [第 37 条 · 罚款区间](条文补录001.lean#L813) · [第 38 条 · 罚款区间](数值规则.lean#L131) · [第 39 条 · 何时开始施行](条文补录001.lean#L826) |
| [辽源市电动车停放充电消防安全管理规定](原文/辽源市电动车停放充电消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L238) · [3](辽源市电动车停放充电消防安全管理规定.lean#L11) · [4](辽源市电动车停放充电消防安全管理规定.lean#L23) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [6](辽源市电动车停放充电消防安全管理规定.lean#L35) · [第 7 条 · 义务](行为规范001.lean#L303) · [8](辽源市电动车停放充电消防安全管理规定.lean#L47) · [9](辽源市电动车停放充电消防安全管理规定.lean#L65) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [11](辽源市电动车停放充电消防安全管理规定.lean#L77) · [第 12 条 · 禁止行为](条文补录001.lean#L839) · [第 13 条 · 分项义务](条文补录301.lean#L254) · [第 14 条 · 分项义务](条文补录301.lean#L273) · [15](辽源市电动车停放充电消防安全管理规定.lean#L94) · [第 16 条 · 主体权利行使](条文补录901.lean#L25) · [第 17 条 · 义务](行为规范001.lean#L307) · [第 18 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 19 条 · 何时开始施行](条文补录001.lean#L859) |
| [辽源市辽河流域协同保护条例](原文/辽源市辽河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d) | 17 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 义务](行为规范001.lean#L314) · [5](辽源市辽河流域协同保护条例.lean#L11) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 义务](行为规范001.lean#L318) · [第 13 条 · 办理程度核对](条文补录2501.lean#L117) · [第 14 条 · 罚款区间](数值规则.lean#L144) · [第 15 条 · 处理依据转引核对](条文补录13701.lean#L83) · [16](辽源市辽河流域协同保护条例.lean#L47) · [第 17 条 · 何时开始施行](条文补录001.lean#L872) |
| [辽源市城市建筑外立面管理条例](原文/辽源市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 标准规范核对](条文补录1401.lean#L39) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 阶段禁止](条文补录501.lean#L67) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 12 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 17 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 23 条 · 罚款区间](条文补录001.lean#L359) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 25 条 · 罚款区间](条文补录001.lean#L372) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L385) |
