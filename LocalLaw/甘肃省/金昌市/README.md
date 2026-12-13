# 金昌市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 8 件**　共归档 8 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 395 / 395 个可计条号，其中 387 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [金昌市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第三条　乡村清洁工作遵循政府主导、村民主体、社会参与、多元投入、因地制宜的原则。

[第 3 条 · 乡村清洁工作的原则 · 查看 Lean 形式化](金昌市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁工作的原则。将政府主导、村民主体、社会参与、多元投入、因地制宜作为共同原则。 -/
def followsRuralCleaningPrinciples (governmentLed villagerCentered publicParticipation diversifiedFunding locallyAdapted : Bool) : Bool :=
  governmentLed && villagerCentered && publicParticipation && diversifiedFunding && locallyAdapted

theorem followsRuralCleaningPrinciples_rule (governmentLed villagerCentered publicParticipation diversifiedFunding locallyAdapted : Bool) : followsRuralCleaningPrinciples governmentLed villagerCentered publicParticipation diversifiedFunding locallyAdapted = (governmentLed && villagerCentered && publicParticipation && diversifiedFunding && locallyAdapted) := by rfl

example : followsRuralCleaningPrinciples true true true true true = true := by decide
example : followsRuralCleaningPrinciples true false true true true = false := by decide
```

</details>

> 第十九条　乡村畜禽养殖场应当按照国家有关规定配套建设粪污收集处置设施，并正常运转。
> 畜禽养殖户应当及时对畜禽粪污、畜禽尸体等进行收集、贮存、清运，不得污染环境。
> 畜禽散养密集区所在地县（区）、乡（镇）人民政府应当组织对畜禽粪污进行分户收集、集中处理利用。县（区）人民政府组织确定本行政区域的畜禽散养密集区。
> 染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当依照有关规定进行无害化处理。
> 鼓励采取粪肥还田、种养结合等方式消纳利用畜禽养殖废弃物，促进畜禽粪污等废弃物就地就近资源化利用。
> 鼓励乡村畜禽养殖实行圈养，做到人畜禽分离。
> 鼓励社会经济组织建设病死畜禽无害化处理中心。

[第 19 条 · 畜禽散养密集区的行政组织职责 · 查看 Lean 形式化](金昌市乡村清洁条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽散养密集区的行政组织职责。县区政府确定本行政区域的畜禽散养密集区。 -/
def determinesLocalConcentratedArea (countyGovernment withinJurisdiction : Bool) : Bool :=
  countyGovernment && withinJurisdiction

theorem determinesLocalConcentratedArea_rule (countyGovernment withinJurisdiction : Bool) : determinesLocalConcentratedArea countyGovernment withinJurisdiction = (countyGovernment && withinJurisdiction) := by rfl

example : determinesLocalConcentratedArea true true = true := by decide
example : determinesLocalConcentratedArea true false = false := by decide
```

</details>

### [金昌市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1)

索引公布日 2025-06-05，施行日 2025-06-05。

> 第三十二条　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，并听取有关专门委员会的审议意见或者常务委员会有关工作机构的审查意见，再由分组会议或者全体会议就法规案的必要性、可行性和有关专门性问题以及法规案中的主要问题进行审议。

[第 32 条 · 常委会会议首次审议 · 查看 Lean 形式化](金昌市人民代表大会及其常务委员会立法程序规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议首次审议。先由全体会议听说明及审议或审查意见，再由分组或全体会议审议。 -/
def firstReviewProcedure (plenaryHearsExplanation specialCommitteeOpinion workingBodyOpinion groupReview plenaryReview hearingPrecedesReview : Bool) : Bool :=
  plenaryHearsExplanation && (specialCommitteeOpinion || workingBodyOpinion) && (groupReview || plenaryReview) && hearingPrecedesReview

theorem firstReviewProcedureBoundary (plenaryHearsExplanation specialCommitteeOpinion workingBodyOpinion groupReview plenaryReview hearingPrecedesReview : Bool) :
    firstReviewProcedure plenaryHearsExplanation specialCommitteeOpinion workingBodyOpinion groupReview plenaryReview hearingPrecedesReview = (plenaryHearsExplanation && (specialCommitteeOpinion || workingBodyOpinion) && (groupReview || plenaryReview) && hearingPrecedesReview) := by
  rfl

example : firstReviewProcedure true false true true false true = true := by decide
example : firstReviewProcedure true true false false true false = false := by decide
```

</details>

> 第五十一条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 51 条 · 法规解释效力 · 查看 Lean 形式化](金昌市人民代表大会及其常务委员会立法程序规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释效力。市人大常委会作出的地方性法规解释与地方性法规同等效力。 -/
def interpretationEqualForce (cityStandingCommittee interpretsLocalRegulation : Bool) : Bool :=
  cityStandingCommittee && interpretsLocalRegulation

theorem interpretationEqualForceBoundary (cityStandingCommittee interpretsLocalRegulation : Bool) :
    interpretationEqualForce cityStandingCommittee interpretsLocalRegulation = (cityStandingCommittee && interpretsLocalRegulation) := by
  rfl

example : interpretationEqualForce true true = true := by decide
example : interpretationEqualForce true false = false := by decide
```

</details>

### [金昌市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d)

索引公布日 2024-10-28，施行日 2024-11-01。

> 第三条　本市养犬管理按照严格管理区和一般管理区实行分区管理。
> 金川区城市规划区（包括金昌经济技术开发区）、永昌县城市规划区、河西堡镇城镇规划区为严格管理区，其他区域为一般管理区。

[第 3 条 · 养犬严格管理区划分 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬严格管理区划分。金川区城市规划区及金昌经济技术开发区、永昌县城市规划区、河西堡镇城镇规划区适用严格管理。 -/
def isStrictDogManagementArea (jinchuanUrban developmentZone yongchangUrban hexibaoUrban : Bool) : Bool :=
  jinchuanUrban || developmentZone || yongchangUrban || hexibaoUrban

theorem isStrictDogManagementArea_rule (jinchuanUrban developmentZone yongchangUrban hexibaoUrban : Bool) : isStrictDogManagementArea jinchuanUrban developmentZone yongchangUrban hexibaoUrban = (jinchuanUrban || developmentZone || yongchangUrban || hexibaoUrban) := by rfl

example : isStrictDogManagementArea false true false false = true := by decide
example : isStrictDogManagementArea false false false false = false := by decide
```

</details>

> 第四条　严格管理区实行犬只免疫、登记制度，一般管理区实行免疫制度。

[第 4 条 · 犬只登记制度的地区适用 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只登记制度的地区适用。严格管理区实行犬只登记制度。 -/
inductive DogManagementDistrict where
  | strict
  | general

def dogRegistrationApplies : DogManagementDistrict → Bool
  | .strict => true
  | .general => false

theorem dogRegistrationApplies_rule :
    dogRegistrationApplies .strict = true ∧ dogRegistrationApplies .general = false :=
  ⟨rfl, rfl⟩

example : dogRegistrationApplies .strict = true := by decide
example : dogRegistrationApplies .general = false := by decide
```

</details>

> 第十一条　卫生健康部门负责狂犬病等疾病的预防宣传教育，人患狂犬病等疫情的监测，人用狂犬病等疫苗的供应、运输、保存、使用和狂犬病患者的诊治工作。

[第 11 条 · 卫生健康部门宣传教育职责 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康部门宣传教育职责。卫生健康部门负责该条规定的疾病预防宣传教育。 -/
def hasDogDiseaseEducationDuty (healthDepartment preventionEducation : Bool) : Bool :=
  healthDepartment && preventionEducation

theorem hasDogDiseaseEducationDuty_rule (healthDepartment preventionEducation : Bool) : hasDogDiseaseEducationDuty healthDepartment preventionEducation = (healthDepartment && preventionEducation) := by rfl

example : hasDogDiseaseEducationDuty true true = true := by decide
example : hasDogDiseaseEducationDuty false true = false := by decide
```

</details>

> 第十六条　犬只饲养人、管理人应当在犬只出生满三个月或者免疫间隔期满时，携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得《动物免疫证》。

[第 16 条 · 动物免疫证的行政办理时点 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动物免疫证的行政办理时点。犬只达到三个月或免疫间隔期届满时，饲养人、管理人应按条文要求取得动物免疫证。 -/
def animalCertificateProcedureDue (ageMonths : Nat) (intervalExpired : Bool) : Bool :=
  decide (3 ≤ ageMonths) || intervalExpired

theorem animalCertificateProcedureDue_rule (ageMonths : Nat) (intervalExpired : Bool) : animalCertificateProcedureDue ageMonths intervalExpired = (decide (3 ≤ ageMonths) || intervalExpired) := by rfl

example : animalCertificateProcedureDue 3 false = true := by decide
example : animalCertificateProcedureDue 2 false = false := by decide
```

</details>

> 第三十条　犬只死亡的，犬只饲养人、管理人或者犬只诊疗机构应当将犬只尸体送往犬只收容留检场所，由犬只收容留检场所对犬只尸体进行无害化处理。

[第 30 条 · 犬只死亡后的送交责任 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只死亡后的送交责任。犬只死亡时，饲养人、管理人或者犬只诊疗机构承担送交指定收容留检场所的责任。 -/
def dogRemainsTransferDue (died keeper manager veterinaryClinic : Bool) : Bool :=
  died && (keeper || manager || veterinaryClinic)

theorem dogRemainsTransferDue_rule (died keeper manager veterinaryClinic : Bool) : dogRemainsTransferDue died keeper manager veterinaryClinic = (died && (keeper || manager || veterinaryClinic)) := by rfl

example : dogRemainsTransferDue true false false true = true := by decide
example : dogRemainsTransferDue false true false false = false := by decide
```

</details>

> 第三十一条　从事犬只经营活动的，应当具备国家规定的动物防疫条件和经营条件，依法办理相关许可、登记、证明，并接受市场监管和农业农村部门的监督检查。
> 从事犬只诊疗活动的，还应当依法取得农业农村部门发放的动物诊疗许可证，诊疗人员应当具有相应的兽医执业资格。
> 犬只救助机构不得从事犬只繁殖、经营活动。

[第 31 条 · 救助机构繁殖和经营限制 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助机构繁殖和经营限制。犬只救助机构不得从事犬只繁殖或经营。 -/
def rescueActivityForbidden (rescueOrganization breeding commercialOperation : Bool) : Bool :=
  rescueOrganization && (breeding || commercialOperation)

theorem rescueActivityForbidden_rule (rescueOrganization breeding commercialOperation : Bool) : rescueActivityForbidden rescueOrganization breeding commercialOperation = (rescueOrganization && (breeding || commercialOperation)) := by rfl

example : rescueActivityForbidden true false true = true := by decide
example : rescueActivityForbidden true false false = false := by decide
```

</details>

> 第三十五条　进入市场交易犬龄三个月以上的犬只，应当具备有效的犬只免疫、检疫证明。
> 未按照规定对适龄犬只进行狂犬病免疫的，禁止销售。

[第 35 条 · 进入市场交易的犬只证明要求 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入市场交易的犬只证明要求。进入市场交易且犬龄满三个月的犬只应具备有效的犬只免疫、检疫证明。 -/
def marketDogCertificatesRequired (inMarketTrade : Bool) (ageMonths : Nat) : Bool :=
  inMarketTrade && decide (3 ≤ ageMonths)

theorem marketDogCertificatesRequired_rule (inMarketTrade : Bool) (ageMonths : Nat) : marketDogCertificatesRequired inMarketTrade ageMonths = (inMarketTrade && decide (3 ≤ ageMonths)) := by rfl

example : marketDogCertificatesRequired true 3 = true := by decide
example : marketDogCertificatesRequired true 2 = false := by decide
```

</details>

> 第三十六条　犬只交易市场应当实行定期消毒制度。

[第 36 条 · 犬只交易市场制度要求 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只交易市场制度要求。犬只交易市场应当实行定期消毒制度。 -/
def marketDisinfectionRuleViolated (dogMarket periodicDisinfectionSystem : Bool) : Bool :=
  dogMarket && !periodicDisinfectionSystem

theorem marketDisinfectionRuleViolated_rule (dogMarket periodicDisinfectionSystem : Bool) : marketDisinfectionRuleViolated dogMarket periodicDisinfectionSystem = (dogMarket && !periodicDisinfectionSystem) := by rfl

example : marketDisinfectionRuleViolated true false = true := by decide
example : marketDisinfectionRuleViolated true true = false := by decide
```

</details>

> 第四十条　本条例中的犬只饲养人、管理人是指饲养、管理犬只的单位或者个人。

[第 40 条 · 饲养人及管理人的定义 · 查看 Lean 形式化](金昌市养犬管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲养人及管理人的定义。饲养或管理犬只的单位或者个人属于本条例规定的主体。 -/
def isDogKeeperOrManager (organization individual keepsDog managesDog : Bool) : Bool :=
  (organization || individual) && (keepsDog || managesDog)

theorem isDogKeeperOrManager_rule (organization individual keepsDog managesDog : Bool) : isDogKeeperOrManager organization individual keepsDog managesDog = ((organization || individual) && (keepsDog || managesDog)) := by rfl

example : isDogKeeperOrManager true false false true = true := by decide
example : isDogKeeperOrManager false true false false = false := by decide
```

</details>

### [金昌市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c)

索引公布日 2022-04-12，施行日 2022-05-01。

> 第二十四条　城市雕塑和街景小品等由所有权人或者管理单位负责管护，保持整洁、美观、安全、完好。

[第 24 条 · 雕塑和街景小品 · 查看 Lean 形式化](金昌市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 雕塑和街景小品。所有权人或者管理单位负责管护。 -/
def streetscapeCaretaker (owner managementUnit : Bool) : Bool :=
  owner || managementUnit

theorem streetscapeCaretakerBoundary (owner managementUnit : Bool) :
    streetscapeCaretaker owner managementUnit = (owner || managementUnit) := by
  rfl

example : streetscapeCaretaker false true = true := by decide
example : streetscapeCaretaker false false = false := by decide
```

</details>

> 第四十二条　公共厕所应当有明显、规范的标志，设置无障碍设施，免费对外开放，定期消毒，保持内外整洁。

[第 42 条 · 公厕开放和可达性 · 查看 Lean 形式化](金昌市城市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公厕开放和可达性。公厕须有明显规范标志、无障碍设施及免费对外开放。 -/
def publicToiletAccess (properSigns accessible freePublicOpening : Bool) : Bool :=
  properSigns && accessible && freePublicOpening

theorem publicToiletAccessBoundary (properSigns accessible freePublicOpening : Bool) :
    publicToiletAccess properSigns accessible freePublicOpening = (properSigns && accessible && freePublicOpening) := by
  rfl

example : publicToiletAccess true true true = true := by decide
example : publicToiletAccess true true false = false := by decide
```

</details>

### [金昌市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第三条　本条例所称的生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
> 城市工业固体废物、危险废物、建筑垃圾、园林绿化垃圾、病死动物等，不属于生活垃圾，依照法律法规和其他有关规定进行管理。

[第 3 条 · 生活垃圾的定义 · 查看 Lean 形式化](金昌市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾的定义。日常生活或其服务活动产生的固体废物以及法定视同固体废物适用该定义，并排除条文列举的另行管理废物。 -/
def isHouseholdWaste (solid dailyLife dailyService deemed excluded : Bool) : Bool :=
  solid && (dailyLife || dailyService || deemed) && !excluded

theorem isHouseholdWaste_rule (solid dailyLife dailyService deemed excluded : Bool) : isHouseholdWaste solid dailyLife dailyService deemed excluded = (solid && (dailyLife || dailyService || deemed) && !excluded) := by rfl

example : isHouseholdWaste true false true false false = true := by decide
example : isHouseholdWaste true false true false true = false := by decide
```

</details>

> 第十四条　生活垃圾分类投放实行管理责任人制度，管理责任人按照下列规定确定：
> （一）机关、社会团体、企业事业单位、部队及其他组织的办公或者生产场所，本单位为管理责任人。
> （二）住宅小区实行物业管理的，物业服务人为管理责任人；业主自行管理的，业主委员会或者业主约定的实际管理人为管理责任人；尚未实行物业管理和业主委员会管理的小区，村（居）民委员会为管理责任人。
> （三）宾馆、娱乐、商场、商铺、餐饮、集（农）贸市场、展览展销等经营场所，经营单位为管理责任人。
> （四）车站、机场、图书馆、展览馆、公园广场、旅游景区、体育馆等公共场所，管理单位为管理责任人。
> （五）公路、城市道路、过街天桥、地下通道等，管理单位为管理责任人。
> （六）建设工程的施工场所，施工单位为管理责任人。
> 按照前款规定无法确定管理责任人的，由县（区）人民政府城市市容和环境卫生主管部门确定。

[第 14 条 · 分类投放管理责任人无法确定时的指定程序 · 查看 Lean 形式化](金昌市城市生活垃圾分类管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类投放管理责任人无法确定时的指定程序。按场所规则无法确定责任人的，由县区市容和环境卫生主管部门确定。 -/
def designatesWasteSortingManager (countySanitationAuthority managerDetermined : Bool) : Bool :=
  countySanitationAuthority && !managerDetermined

theorem designatesWasteSortingManager_rule (countySanitationAuthority managerDetermined : Bool) : designatesWasteSortingManager countySanitationAuthority managerDetermined = (countySanitationAuthority && !managerDetermined) := by rfl

example : designatesWasteSortingManager true false = true := by decide
example : designatesWasteSortingManager true true = false := by decide
```

</details>

> 第二十条　从事生活垃圾分类处理的单位应当具备相应的资质条件，并遵守下列规定：
> （一）配备城市生活垃圾处置设备、设施和相应的管理人员及操作人员；
> （二）健全安全管理制度，配备安全设施，制定安全应急预案，确保处理设施安全稳定运行；
> （三）按照规定处理作业过程中产生的污水、废气、残渣、粉尘等，防止二次污染；
> （四）按照规定的时间和要求接收生活垃圾，建立生活垃圾处理台帐，真实、完整记录所处理生活垃圾的时间、来源、数量以及加工产品的种类、数量、流向等情况；
> （五）按照要求定期进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价；
> （六）法律、法规的其他规定。

[第 20 条 · 分类处理台账 · 查看 Lean 形式化](金昌市城市生活垃圾分类管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类处理台账。分类处理单位应当建立台账，真实、完整记录条文列举的处理情况。 -/
def wasteLedgerBreach (treatmentOperator ledger truthful complete : Bool) : Bool :=
  treatmentOperator && !(ledger && truthful && complete)

theorem wasteLedgerBreach_rule (treatmentOperator ledger truthful complete : Bool) : wasteLedgerBreach treatmentOperator ledger truthful complete = (treatmentOperator && !(ledger && truthful && complete)) := by rfl

example : wasteLedgerBreach true true false true = true := by decide
example : wasteLedgerBreach true true true true = false := by decide
```

</details>

> 第二十八条　单位和个人应当遵守下列生活垃圾源头减量规定：
> （一）机关、企业事业单位、社会团体和其他组织推行绿色办公，节约使用和重复利用办公用品，减少使用一次性办公用品；
> （二）生产经营者减少包装材料的过度使用和包装废弃物的产生；
> （三）旅游、住宿等行业应当按照国家有关规定推行不主动提供一次性用品；
> （四）餐饮经营者应当在明显位置设置提示牌，指导消费者理性、适量点餐，不主动向消费者提供一次性餐具；
> （五）商场、超市、农贸市场、药店、书店等场所应当推行使用菜篮子、环保布袋、纸袋等环保产品，不得提供不符合国家标准的塑料购物袋。

[第 28 条 · 餐饮一次性餐具的源头减量 · 查看 Lean 形式化](金昌市城市生活垃圾分类管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮一次性餐具的源头减量。餐饮经营者不主动向消费者提供一次性餐具。 -/
def cateringUtensilBreach (catering proactivelyOffersDisposableUtensils : Bool) : Bool :=
  catering && proactivelyOffersDisposableUtensils

theorem cateringUtensilBreach_rule (catering proactivelyOffersDisposableUtensils : Bool) : cateringUtensilBreach catering proactivelyOffersDisposableUtensils = (catering && proactivelyOffersDisposableUtensils) := by rfl

example : cateringUtensilBreach true true = true := by decide
example : cateringUtensilBreach true false = false := by decide
```

</details>

### [金昌市市政公用设施管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf)

索引公布日 2018-08-15，施行日 2018-10-01。

> 第四条　市政公用设施管理坚持政府主导、公众参与、统筹规划、合理布局、配套建设、科学保护、安全便民的原则。

[第 4 条 · 市政设施管理原则 · 查看 Lean 形式化](金昌市市政公用设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施管理原则。政府主导与公众参与均属管理原则。 -/
def governanceParticipation (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem governanceParticipationBoundary (governmentLed publicParticipation : Bool) :
    governanceParticipation governmentLed publicParticipation = (governmentLed && publicParticipation) := by
  rfl

example : governanceParticipation true true = true := by decide
example : governanceParticipation true false = false := by decide
```

</details>

> 第十四条　鼓励和吸引社会资本采取独资、合资、合作等方式在本市投资建设、经营市政公用设施，其合法权益受法律保护。

[第 14 条 · 社会资本投资方式 · 查看 Lean 形式化](金昌市市政公用设施管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会资本投资方式。独资、合资、合作均为鼓励采用的投资经营方式。 -/
def listedInvestmentMode (sole joint cooperative : Bool) : Bool :=
  sole || joint || cooperative

theorem listedInvestmentModeBoundary (sole joint cooperative : Bool) :
    listedInvestmentMode sole joint cooperative = (sole || joint || cooperative) := by
  rfl

example : listedInvestmentMode false false true = true := by decide
example : listedInvestmentMode false false false = false := by decide
```

</details>

> 第二十八条　确需在市政排水、防洪设施保护范围内临时进行施工作业的，须到设施管理单位办理手续，并按排水、防洪设施保护的要求进行。

[第 28 条 · 保护范围内确需临时作业 · 查看 Lean 形式化](金昌市市政公用设施管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内确需临时作业。到设施管理单位办理手续且按保护要求作业。 -/
def temporaryWorkProcedure (filedWithManager followsProtection : Bool) : Bool :=
  filedWithManager && followsProtection

theorem temporaryWorkProcedureBoundary (filedWithManager followsProtection : Bool) :
    temporaryWorkProcedure filedWithManager followsProtection = (filedWithManager && followsProtection) := by
  rfl

example : temporaryWorkProcedure true true = true := by decide
example : temporaryWorkProcedure true false = false := by decide
```

</details>

> 第二十九条　从事工业、建筑、餐饮、医疗等活动的企事业单位和个体工商户、新建居民小区向城市排水设施排放污水的，须经市政公用设施行政主管部门批准并发给污水排入排水管网许可证后，方可排放。

[第 29 条 · 列举主体向城市排水设施排放污水 · 查看 Lean 形式化](金昌市市政公用设施管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举主体向城市排水设施排放污水。须经主管部门批准且发给许可证。 -/
def sewageDischargePermission (approved licenseIssued : Bool) : Bool :=
  approved && licenseIssued

theorem sewageDischargePermissionBoundary (approved licenseIssued : Bool) :
    sewageDischargePermission approved licenseIssued = (approved && licenseIssued) := by
  rfl

example : sewageDischargePermission true true = true := by decide
example : sewageDischargePermission true false = false := by decide
```

</details>

> 第五十一条　本条例所称下列用语是指：
> （一）市政道路设施：机动车和非机动车道、人行道、隔车带、路肩、广场、街头空地、代征道路用地、退让道路用地及其附属设施；
> （二）市政桥涵设施：桥梁、涵洞、立交桥、高架桥、人行天桥、地下通道、隧道及其附属设施；
> （三）市政道路照明设施：道路、桥梁、隧道、地下通道、广场和公共绿地等处的路灯配电室（箱）、地上地下输电线、变压器、检查井、灯具、灯杆及其附属设施；
> （四）市政供水设施：净水厂、配水站、输配水管网、阀门阀件、消火栓、检查井、专用输配电、通讯、自控设备及其附属设施；
> （五）市政排水设施：雨水管道、污水管道、检查井、明渠、暗渠、泵站、中水管道、污水处理厂及其附属设施；
> （六）市政防洪设施：防洪道、堤防、护岸、防洪墙、排洪渠、涵闸及其附属设施。
> （七）市政供热设施：换热站、管道、泵站、机房、检查井、阀门井、阀门室、计量表具及其附属设施；

[第 51 条 · 道路设施定义 · 查看 Lean 形式化](金昌市市政公用设施管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路设施定义。机动车道、非机动车道和人行道是市政道路设施的明列项目。 -/
def listedRoadLane (motorLane nonMotorLane sidewalk : Bool) : Bool :=
  motorLane || nonMotorLane || sidewalk

theorem listedRoadLaneBoundary (motorLane nonMotorLane sidewalk : Bool) :
    listedRoadLane motorLane nonMotorLane sidewalk = (motorLane || nonMotorLane || sidewalk) := by
  rfl

example : listedRoadLane false false true = true := by decide
example : listedRoadLane false false false = false := by decide
```

</details>

> 第五十二条　本条例所称市政公用设施以外的其他市政公用设施的管理，依照国家有关法律、法规的规定执行；没有相关规定的，可参照本条例执行。

[第 52 条 · 其他市政公用设施 · 查看 Lean 形式化](金昌市市政公用设施管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他市政公用设施。先依照有关国家法律法规，缺少相关规定时可参照本条例。 -/
def referenceLocalRegulation (otherFacility nationalRuleExists : Bool) : Bool :=
  otherFacility && !nationalRuleExists

theorem referenceLocalRegulationBoundary (otherFacility nationalRuleExists : Bool) :
    referenceLocalRegulation otherFacility nationalRuleExists = (otherFacility && !nationalRuleExists) := by
  rfl

example : referenceLocalRegulation true false = true := by decide
example : referenceLocalRegulation true true = false := by decide
```

</details>

### [金昌市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十条　禁止下列不文明行为：
> （一）在禁烟场所（区域）吸烟；
> （二）乱扔果皮、烟头、纸屑、口香糖、塑料袋等废弃物；
> （三）随地吐痰、便溺；
> （四）乱倒垃圾、污水、其他污秽物；
> （五）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
> （六）在禁止的时段和区域内露天烧烤；
> （七）在住宅小区公共场地或者屋顶乱堆、乱放杂物；
> （八）高空抛物；
> （九）在建（构）筑物的外墙、楼道、楼梯和树木、电线杆及其他户外设施上违规张贴、涂写、刻划及挂置物品；
> （十）侵占、损坏公共设施设备及附属设施；
> （十一）乱搭、乱建建（构）筑物，侵占公共空间；
> （十二）违反有关规定燃放烟花爆竹；
> （十三）其他违反法律、法规的不文明行为。

[第 10 条 · 露天烧烤 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 露天烧烤。露天烧烤在禁止时段及禁止区域内属于本款禁止行为。 -/
def barbecueProhibition (inProhibitedTime inProhibitedArea : Bool) : Bool :=
  inProhibitedTime && inProhibitedArea

theorem barbecueProhibitionBoundary (inProhibitedTime inProhibitedArea : Bool) :
    barbecueProhibition inProhibitedTime inProhibitedArea = (inProhibitedTime && inProhibitedArea) := by
  rfl

example : barbecueProhibition true true = true := by decide
example : barbecueProhibition true false = false := by decide
```

</details>

> 第十一条　在维护公共环境方面，自觉践行下列行为：
> （一）参加义务植树、护林防火、养绿护绿等活动，保护野生动植物；
> （二）不损毁花草树木，不侵占公共绿地；
> （三）选购绿色产品和简易包装的商品，减少使用塑料包装品，少用或者不用一次性制品；
> （四）生活垃圾分类投放，爱护公共卫生；
> （五）绿色出行，优先选择公交车、自行车或者步行；
> （六）不在城市建成区内使用小煤炉；
> （七）节约水、电、燃油、天然气等资源，合理使用公共资源；
> （八）饲养家畜家禽遵守有关规定，不干扰他人生活，不影响环境卫生；
> （九）其他维护公共环境的行为。

[第 11 条 · 建成区小煤炉 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成区小煤炉。维护公共环境的列举行为包括不在城市建成区内使用小煤炉。 -/
def smallCoalStoveConflict (builtUpArea usesSmallCoalStove : Bool) : Bool :=
  builtUpArea && usesSmallCoalStove

theorem smallCoalStoveConflictBoundary (builtUpArea usesSmallCoalStove : Bool) :
    smallCoalStoveConflict builtUpArea usesSmallCoalStove = (builtUpArea && usesSmallCoalStove) := by
  rfl

example : smallCoalStoveConflict true true = true := by decide
example : smallCoalStoveConflict false true = false := by decide
```

</details>

> 第十三条　在文明生活方面，自觉践行下列行为：
> （一）家庭成员应当平等相待、互敬互爱，关注未成年人的教育和引导，关心老年人和其他特殊成员的生活，给予他们精神陪伴；
> （二）邻里之间应当和睦相处，互相谅解，尊重习俗，礼让为先；
> （三）弘扬文明新风，从简操办婚丧嫁娶等事宜，自觉抵制高价彩礼；
> （四）抵制封建迷信及其他低俗活动；
> （五）勤俭节约，开展“光盘行动”，制止餐饮浪费，文明用餐，使用公筷（夹）、公勺；
> （六）不非法食用、买卖野生动物及其制品；
> （七）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
> （八）在室内进行装修装饰作业，使用家用电器、乐器或者进行其他家庭室内娱乐活动时，应当采取有效措施，减轻、避免对周围居民造成环境噪声污染；
> （九）不在建筑物的窗外、阳台外、屋顶等空间吊挂、晾晒、堆放有碍市容的物品，防止高空坠物；
> （十）不在楼道内停放电动自行车；
> （十一）文明如厕，爱护公厕设施、环境卫生；
> （十二）其他文明健康生活、维护社区和谐的行为。

[第 13 条 · 楼道停放电动自行车 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 楼道停放电动自行车。文明生活包括不在楼道内停放电动自行车。 -/
def corridorBikeParking (electricBicycle parkedInCorridor : Bool) : Bool :=
  electricBicycle && parkedInCorridor

theorem corridorBikeParkingBoundary (electricBicycle parkedInCorridor : Bool) :
    corridorBikeParking electricBicycle parkedInCorridor = (electricBicycle && parkedInCorridor) := by
  rfl

example : corridorBikeParking true true = true := by decide
example : corridorBikeParking true false = false := by decide
```

</details>

> 第十四条　在文明出行方面，自觉践行下列行为：
> （一）车辆、行人应当按照交通信号指示通行，主动让行警车、消防车、救护车、工程救险车等执行紧急任务的车辆；
> （二）驾驶机动车时应当规范使用灯光和喇叭，不随意变道、超车，不使用手持电话，行经人行横道时减速行驶，礼让行人；
> （三）车辆低速通过积水路段，防止积水溅起妨碍他人；
> （四）驾驶非机动车应当遵守有关交通安全的规定，不逆向行驶、超速行驶，不在机动车道、人行道上和公园、广场内行驶；
> （五）驾驶或者乘坐机动车时，不向车外抛洒物品；
> （六）驾驶机动车辆，不扰民，不危险驾驶；
> （七）电动自行车驾乘人员要戴头盔；
> （八）行人应当在人行道内行走，没有人行道的靠道路右侧行走，车辆礼让时应当快速通过；
> （九）行人通过路口或者横过道路时，走人行横道或者过街设施，不跨越、倚坐道路隔离设施，不逗留，不嬉戏打闹，不浏览手持电子设备；
> （十）爱护互联网租赁车辆，安全行驶、规范停放；
> （十一）车辆在划定区域按指示方向停放，不占用人行道、盲道、消防通道、应急车道，不妨碍其他车辆出入；
> （十二）乘坐公共交通工具有序上下，主动为老、幼、病、残、孕及怀抱婴儿的乘客让座，自觉维护车内环境卫生，不影响驾驶人员安全驾驶，不抢占座位或者强迫他人让座，不饮食有异味的食品；
> （十三）其他维护交通安全秩序的行为。

[第 14 条 · 行人通行位置 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行人通行位置。有则走人行道，无则靠道路右侧。 -/
def pedestrianLocation (hasSidewalk onSidewalk onRight : Bool) : Bool :=
  if hasSidewalk then onSidewalk else onRight

theorem pedestrianLocationBoundary (hasSidewalk onSidewalk onRight : Bool) :
    pedestrianLocation hasSidewalk onSidewalk onRight = (if hasSidewalk then onSidewalk else onRight) := by
  rfl

example : pedestrianLocation false false true = true := by decide
example : pedestrianLocation true false true = false := by decide
```

</details>

> 第十六条　文明就医，遵守秩序，保持安静，服从指导管理，尊重医学规律。依法处理医疗纠纷，不得侮辱、谩骂、威胁、殴打、挟持医务人员，不得损坏公共财产，不得聚众滋事。

[第 16 条 · 医疗纠纷处理 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗纠纷处理。文明就医遵守秩序，医疗纠纷依法处理。 -/
def civilVisitAndDispute (keepsOrder usesLawfulDisputeHandling : Bool) : Bool :=
  keepsOrder && usesLawfulDisputeHandling

theorem civilVisitAndDisputeBoundary (keepsOrder usesLawfulDisputeHandling : Bool) :
    civilVisitAndDispute keepsOrder usesLawfulDisputeHandling = (keepsOrder && usesLawfulDisputeHandling) := by
  rfl

example : civilVisitAndDispute true true = true := by decide
example : civilVisitAndDispute true false = false := by decide
```

</details>

> 第十八条　文明上网，自觉维护网络安全和网络秩序，不编造、发布和传播虚假信息、低俗淫秽信息以及危害国家安全、损害他人合法权益的信息。

[第 18 条 · 虚假信息行为 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 虚假信息行为。网上不得编造、发布和传播虚假信息。 -/
def falseInformationConduct (falseInformation fabricated published spread : Bool) : Bool :=
  falseInformation && (fabricated || published || spread)

theorem falseInformationConductBoundary (falseInformation fabricated published spread : Bool) :
    falseInformationConduct falseInformation fabricated published spread = (falseInformation && (fabricated || published || spread)) := by
  rfl

example : falseInformationConduct true false false true = true := by decide
example : falseInformationConduct false true true true = false := by decide
```

</details>

> 第十九条　从事社会服务的组织和个人，应当践行下列行为：
> （一）提供教育、医疗等社会公共服务的，应当遵守行业规范，履行法定职责，恪守职业道德；
> （二）供水、供电、供热、供气、金融、通信、交通、旅游、物业等经营者应当遵守行业规范，诚信经营，文明服务，保障消费者合法权益；
> （三）公共交通工具驾驶人员应当遵守职业规范，按照规定班次、线路行驶，不追逐竞驶、串线运营，不拒载、甩客宰客，不损害乘客合法权益、危害乘车安全；
> （四）互联网租赁车运营单位应当按照行业管理规定，加强车辆停放管理，及时修复、清理损坏和废弃车辆；
> （五）邮政、快递、外卖等物流配送企业应当建立企业内部交通安全管理制度，邮政、快递、外卖等物流配送从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为；
> （六）机场、车站等处应当规范设置购票区、等候区、出入通道，设置醒目导向标志，保持环境整洁卫生，加强引导管理，维护正常公共秩序；
> （七）机场、车站、政务大厅、医院、景区景点、大型商场，应当设置无障碍卫生间和母婴室，配备饮水设施、轮椅等便民用品以及必要的急救药物、设备设施；
> （八）旅游景区景点经营者或者管理者应当完善旅游设施设备，科学合理设置游览导向、服务规范、注意事项等标志，加强巡查管理，做好客流调控，维护正常旅游秩序，及时劝阻、制止游客不文明行为，保障游客安全有序参观游览；
> （九）旅游从业人员不强迫游客购物并私自安排旅游项目，不得对游客有侮辱、谩骂、威胁、殴打等损害其合法权益的行为；
> （十）法律、法规的其他规定。

[第 19 条 · 公共交通驾驶人员 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通驾驶人员。按规定班次、线路行驶。 -/
def transitScheduleAndRoute (scheduledRun prescribedRoute : Bool) : Bool :=
  scheduledRun && prescribedRoute

theorem transitScheduleAndRouteBoundary (scheduledRun prescribedRoute : Bool) :
    transitScheduleAndRoute scheduledRun prescribedRoute = (scheduledRun && prescribedRoute) := by
  rfl

example : transitScheduleAndRoute true true = true := by decide
example : transitScheduleAndRoute true false = false := by decide
```

</details>

> 第二十七条　鼓励支持无偿献血、捐献人体细胞、人体组织、人体器官、遗体，保障无偿献血、捐献者本人及其亲属依法享受优待和礼遇。

[第 27 条 · 捐献者及亲属的依法优待 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献者及亲属的依法优待。无偿献血或其他所列捐献的本人及亲属依法享受优待和礼遇 -/
def bloodAndOtherDonorPreference (unpaidBloodDonation listedNonBloodDonation donor donorRelative statutoryConditionsMet : Bool) : Bool :=
  (unpaidBloodDonation || listedNonBloodDonation) && (donor || donorRelative) && statutoryConditionsMet

theorem bloodAndOtherDonorPreferenceBoundary :
    bloodAndOtherDonorPreference true true true true true = true ∧ bloodAndOtherDonorPreference true true true true false = false := by decide

example : bloodAndOtherDonorPreference true true true true true = true := by decide
example : bloodAndOtherDonorPreference true true true true false = false := by decide
```

</details>

> 第三十二条　市、县（区）人民政府相关职能部门履行以下职责：
> （一）网信部门应当加强网络空间治理，净化网络环境，倡导文明上网，监测网络不文明行为，协助公安机关查处网络违法行为，推动网络文明建设；
> （二）发展改革、市场监管等主管部门应当加强社会信用体系建设，建立完善信用信息共享平台，建立健全守信联合激励和失信联合惩戒机制，规范信用信息的归集、存储和使用，提高全社会诚信意识和信用水平；
> （三）公安机关在依法打击违法犯罪、开展治安防范和矛盾纠纷排查化解过程中，应当加强法治教育和道德教育，维护社会和谐稳定；
> （四）交通运输主管部门应当加强对公共汽车、出租车等公共交通工具运营单位的监督管理，督促其开展从业者职业道德教育，提升文明服务水平；
> （五）邮政管理部门应当会同公安部门，依法规范快递服务车辆的管理和使用，监督其落实内部交通安全管理制度；
> （六）民政主管部门应当加强社会组织管理，充分发挥社会组织在文明行为促进工作中的作用，加强教育引导，推进婚俗、殡葬改革；
> （七）教育主管部门和各类教育机构，应当将文明行为养成教育纳入教育、教学内容，开展文明校园创建和文明教育实践活动，教育引导学生养成文明习惯，防止校园欺凌，保障校园安全；
> （八）宣传、新闻出版、文化广电和旅游、工信、城市管理等主管部门，应当加强对所属行业、文艺团体的管理，督促报刊杂志、广播电视、网络媒体、户外广告设施等媒介，通过开办文明行为宣传栏目、专题节目，刊登、播出公益广告等形式，宣传文明行为规范，传播文明行为先进事迹，批评和谴责不文明行为，引导各类文艺团体通过创作、演出等形式倡导文明行为、弘扬文明新风。

[第 32 条 · 交通运输主管部门 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通运输主管部门。监督公共交通运营单位并督促其进行从业者职业道德教育。 -/
def transportDepartmentDuties (supervisesOperators urgesEthicsEducation : Bool) : Bool :=
  supervisesOperators && urgesEthicsEducation

theorem transportDepartmentDutiesBoundary (supervisesOperators urgesEthicsEducation : Bool) :
    transportDepartmentDuties supervisesOperators urgesEthicsEducation = (supervisesOperators && urgesEthicsEducation) := by
  rfl

example : transportDepartmentDuties true true = true := by decide
example : transportDepartmentDuties true false = false := by decide
```

</details>

> 第三十九条　不文明行为实施人阻碍行政执法人员依法执行职务的，由公安机关依法处理。

[第 39 条 · 阻碍行政执法 · 查看 Lean 形式化](金昌市文明行为促进条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍行政执法。不文明行为实施人阻碍行政执法人员依法执行职务的由公安机关依法处理。 -/
def policeHandlingOfObstruction (uncivilActorObstructs officerActingLawfully : Bool) : Bool :=
  uncivilActorObstructs && officerActingLawfully

theorem policeHandlingOfObstructionBoundary (uncivilActorObstructs officerActingLawfully : Bool) :
    policeHandlingOfObstruction uncivilActorObstructs officerActingLawfully = (uncivilActorObstructs && officerActingLawfully) := by
  rfl

example : policeHandlingOfObstruction true true = true := by decide
example : policeHandlingOfObstruction true false = false := by decide
```

</details>

### [金昌市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf)

索引公布日 2025-10-16，施行日 2026-01-01。

> 第三条　本市物业管理纳入基层治理体系，坚持党委领导、政府主导、居民自治、多方参与、协商共建、科技支撑的工作格局。建立健全基层党组织领导下村（居）民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的治理架构。

[第 3 条 · 基层物业治理架构 · 查看 Lean 形式化](金昌市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层物业治理架构。基层党组织领导下，村居委会、业主委员会或物业管理委员会、业主及物业服务人共同参与。 -/
def hasJointPropertyGovernance (partyLeadership residentsCommittee ownersCommittee propertyCommittee owners serviceProvider : Bool) : Bool :=
  partyLeadership && residentsCommittee && (ownersCommittee || propertyCommittee) && owners && serviceProvider

theorem hasJointPropertyGovernance_rule (partyLeadership residentsCommittee ownersCommittee propertyCommittee owners serviceProvider : Bool) : hasJointPropertyGovernance partyLeadership residentsCommittee ownersCommittee propertyCommittee owners serviceProvider = (partyLeadership && residentsCommittee && (ownersCommittee || propertyCommittee) && owners && serviceProvider) := by rfl

example : hasJointPropertyGovernance true true false true true true = true := by decide
example : hasJointPropertyGovernance true true false false true true = false := by decide
```

</details>

> 第四条　市住房和城乡建设主管部门履行下列职责：
> （一）制定物业管理相关政策；
> （二）组织物业管理培训；
> （三）指导监督建筑物及其附属设施的维修资金的交存、使用和管理；
> （四）建立普通住宅物业服务等级评价、物业服务人信用评价制度；
> （五）指导监督物业服务管理行业协会制定和实施自律性规范；
> （六）法律、法规等规定的其他监督管理职责。
> 县（区）住房和城乡建设主管部门履行下列职责：
> （一）组织相关部门划分物业管理区域；
> （二）监督指导成立业主大会、选举业主委员会；
> （三）组织开展对业主委员会、物业管理委员会委员的培训；
> （四）监督管理前期物业招标投标；
> （五）监督物业承接查验、交接退出；
> （六）监督物业服务企业日常管理；
> （七）监督建筑物及其附属设施的维修资金的交存、使用和管理；
> （八）组织开展普通住宅物业服务等级评价、物业服务人信用评价工作；
> （九）处理物业服务矛盾纠纷投诉；
> （十）法律、法规等规定的其他监督管理职责。
> 市、县（区）人民政府发展改革、公安、应急、市场监管、城管执法等有关主管部门，在各自职责范围内，做好相关监督管理工作。

[第 4 条 · 物业服务矛盾纠纷投诉职责 · 查看 Lean 形式化](金昌市物业管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务矛盾纠纷投诉职责。县区住房和城乡建设主管部门处理物业服务矛盾纠纷投诉。 -/
def handlesPropertyDisputeComplaint (countyHousingAuthority propertyServiceComplaint : Bool) : Bool :=
  countyHousingAuthority && propertyServiceComplaint

theorem handlesPropertyDisputeComplaint_rule (countyHousingAuthority propertyServiceComplaint : Bool) : handlesPropertyDisputeComplaint countyHousingAuthority propertyServiceComplaint = (countyHousingAuthority && propertyServiceComplaint) := by rfl

example : handlesPropertyDisputeComplaint true true = true := by decide
example : handlesPropertyDisputeComplaint false true = false := by decide
```

</details>

> 第十一条　房屋的所有权人为业主。
> 本条例所称业主还包括，尚未依法办理所有权登记，但因买卖、赠与、遗赠、继承、合法建造、人民法院及仲裁机构的法律文书或者人民政府的征收决定等旨在转移所有权的法律行为已经合法占有该房屋的单位或者个人。

[第 11 条 · 业主的认定 · 查看 Lean 形式化](金昌市物业管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主的认定。房屋所有权人为业主，尚未依法登记但因条文所列法律事由合法占有的单位或个人也属于业主。 -/
def isPropertyOwnerUnderRegulation (owner registered lawfulPossession qualifyingLegalBasis : Bool) : Bool :=
  owner || (!registered && lawfulPossession && qualifyingLegalBasis)

theorem isPropertyOwnerUnderRegulation_rule (owner registered lawfulPossession qualifyingLegalBasis : Bool) : isPropertyOwnerUnderRegulation owner registered lawfulPossession qualifyingLegalBasis = (owner || (!registered && lawfulPossession && qualifyingLegalBasis)) := by rfl

example : isPropertyOwnerUnderRegulation false false true true = true := by decide
example : isPropertyOwnerUnderRegulation false false true false = false := by decide
```

</details>

> 第十二条　物业管理区域内的以下部分属于业主共有：
> （一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于私人所有的除外；
> （二）占用业主共有的道路或者其他场地用于停放汽车的车位；
> （三）建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，消防、公共照明等附属设施、设备，避难层、架空层、设备层或者设备间等；
> （四）物业服务用房和其他公共场所、共用设施；
> （五）法律法规规定或者房屋买卖合同依法约定的其他共有部分。
> 业主对其建筑物专有部分享有占有、使用、收益和处分的权利；对专有部分以外的共有部分享有共有和共同管理的权利，并承担相应的义务，不得以放弃权利为由不履行义务。

[第 12 条 · 物业区域内道路与绿地的共有归属 · 查看 Lean 形式化](金昌市物业管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业区域内道路与绿地的共有归属。物业区域内的道路及绿地归业主共有，城镇公共道路绿地或明示私人所有除外。 -/
def roadOrGreenSpaceIsCommon (inPropertyArea roadOrGreenSpace urbanPublic explicitlyPrivate : Bool) : Bool :=
  inPropertyArea && roadOrGreenSpace && !(urbanPublic || explicitlyPrivate)

theorem roadOrGreenSpaceIsCommon_rule (inPropertyArea roadOrGreenSpace urbanPublic explicitlyPrivate : Bool) : roadOrGreenSpaceIsCommon inPropertyArea roadOrGreenSpace urbanPublic explicitlyPrivate = (inPropertyArea && roadOrGreenSpace && !(urbanPublic || explicitlyPrivate)) := by rfl

example : roadOrGreenSpaceIsCommon true true false false = true := by decide
example : roadOrGreenSpaceIsCommon true true true false = false := by decide
```

</details>

> 第十四条　业主在物业服务管理活动中，履行下列义务：
> （一）遵守管理规约和业主大会议事规则；
> （二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的要求；
> （三）执行业主大会、业主大会授权业主委员会或者物业管理委员会作出的决定；
> （四）配合物业服务人实施物业服务管理；
> （五）按照国家有关规定交纳建筑物及其附属设施的维修资金；
> （六）按时交纳物业服务费；
> （七）履行房屋安全使用责任；
> （八）按照规定分类投放生活垃圾和危险废物；
> （九）法律、法规规定的其他义务。

[第 14 条 · 物业服务费义务 · 查看 Lean 形式化](金昌市物业管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务费义务。业主应按时交纳物业服务费。 -/
def propertyFeeDutyBreached (owner payable paidOnTime : Bool) : Bool :=
  owner && payable && !paidOnTime

theorem propertyFeeDutyBreached_rule (owner payable paidOnTime : Bool) : propertyFeeDutyBreached owner payable paidOnTime = (owner && payable && !paidOnTime) := by rfl

example : propertyFeeDutyBreached true true false = true := by decide
example : propertyFeeDutyBreached true false false = false := by decide
```

</details>

> 第三十三条　前期物业服务合同可以约定期限，期限届满，由业主共同决定是否继续使用前期物业服务人；期限未满或者未约定前期物业服务期限，业主与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。

[第 33 条 · 前期物业合同提前终止 · 查看 Lean 形式化](金昌市物业管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前期物业合同提前终止。期限未满或未约定期限且与新服务人签订的合同生效，前期物业服务合同终止。 -/
def preliminaryContractEnds (termSpecified termExpired newContractEffective : Bool) : Bool :=
  (!termSpecified || !termExpired) && newContractEffective

theorem preliminaryContractEnds_rule (termSpecified termExpired newContractEffective : Bool) : preliminaryContractEnds termSpecified termExpired newContractEffective = ((!termSpecified || !termExpired) && newContractEffective) := by rfl

example : preliminaryContractEnds false false true = true := by decide
example : preliminaryContractEnds true false false = false := by decide
```

</details>

> 第四十三条　物业服务人应当按照物业服务合同的约定提供物业服务，并遵守下列规定：
> （一）提供的物业服务符合国家和省、市规定的标准、规范；
> （二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
> （三）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
> （四）对违法建设、违规出租房屋、违规停放电动车及充电、占用消防通道等行为进行劝阻、制止，并及时报告有关部门；
> （五）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
> （六）对业主、物业使用人违反管理规约的行为进行劝阻、制止，并及时报告业主委员会或者物业管理委员会；
> （七）履行生活垃圾分类管理责任人责任，指导、监督业主和物业使用人分类投放生活垃圾；
> （八）配合乡（镇）人民政府或者街道办事处、行政执法部门等做好物业服务管理相关工作。

[第 43 条 · 定期听取业主意见的服务要求 · 查看 Lean 形式化](金昌市物业管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期听取业主意见的服务要求。物业服务人应定期听取业主的意见和建议。 -/
def ownerConsultationDutyBreached (serviceProvider regularlyHearsOwners : Bool) : Bool :=
  serviceProvider && !regularlyHearsOwners

theorem ownerConsultationDutyBreached_rule (serviceProvider regularlyHearsOwners : Bool) : ownerConsultationDutyBreached serviceProvider regularlyHearsOwners = (serviceProvider && !regularlyHearsOwners) := by rfl

example : ownerConsultationDutyBreached true false = true := by decide
example : ownerConsultationDutyBreached true true = false := by decide
```

</details>

> 第四十七条　物业管理区域内，供水、供电、供气、供热、通信、有线电视等单位应当向最终用户收取有关费用：
> （一）业主专有部分以单个业主作为最终用户；
> （二）业主共有部分以共有业主作为最终用户。
> 物业服务人接受委托代收前款费用的，不得向业主收取手续费、服务费等额外费用。

[第 47 条 · 代收公用服务费用的额外收费限制 · 查看 Lean 形式化](金昌市物业管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代收公用服务费用的额外收费限制。物业服务人受托代收公用服务费用时不得向业主收取手续费、服务费等额外费用。 -/
def utilityCollectionSurchargeForbidden (entrustedCollection extraChargeToOwners : Bool) : Bool :=
  entrustedCollection && extraChargeToOwners

theorem utilityCollectionSurchargeForbidden_rule (entrustedCollection extraChargeToOwners : Bool) : utilityCollectionSurchargeForbidden entrustedCollection extraChargeToOwners = (entrustedCollection && extraChargeToOwners) := by rfl

example : utilityCollectionSurchargeForbidden true true = true := by decide
example : utilityCollectionSurchargeForbidden true false = false := by decide
```

</details>

> 第四十九条　原物业服务人退出时，应当向业主委员会或者物业管理委员会移交下列资料：
> （一）物业承接查验资料；
> （二）物业服务期间形成的物业及电梯、消防、监控等设施设备运行、保养、维修、改造、更新的有关资料和物业服务档案；
> （三）物业服务用房、物业共用部位、共用设施设备；
> （四）预收、代收有关费用的相关账册、票据，业主共有资金结余，以及利用共有物业经营的相关资料、公共水电分摊费用交纳记录等资料；
> （五）法律、法规规定和物业服务合同约定的其他资料。

[第 49 条 · 退出物业服务时移交承接查验资料 · 查看 Lean 形式化](金昌市物业管理条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退出物业服务时移交承接查验资料。原物业服务人退出时应向业主委员会或物业管理委员会移交物业承接查验资料。 -/
def inspectionRecordsTransferBreached (exiting transferredToOwnersCommittee transferredToPropertyCommittee : Bool) : Bool :=
  exiting && !(transferredToOwnersCommittee || transferredToPropertyCommittee)

theorem inspectionRecordsTransferBreached_rule (exiting transferredToOwnersCommittee transferredToPropertyCommittee : Bool) : inspectionRecordsTransferBreached exiting transferredToOwnersCommittee transferredToPropertyCommittee = (exiting && !(transferredToOwnersCommittee || transferredToPropertyCommittee)) := by rfl

example : inspectionRecordsTransferBreached true false false = true := by decide
example : inspectionRecordsTransferBreached true false true = false := by decide
```

</details>

> 第五十五条　物业管理区域内，供水、供电、供气、供热等专业经营单位，在接收物业管理区域内专业设施设备后，应当按照国家和省有关规定承担物业管理区域内相关设施设备（业主自行增加的设施设备除外）的维修、养护和更新等责任及费用。

[第 55 条 · 专业经营单位接收设施后的责任 · 查看 Lean 形式化](金昌市物业管理条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业经营单位接收设施后的责任。专业经营单位接收专业设施后承担服务区域内设施的维修、养护、更新责任和费用，业主自行增加的设施除外。 -/
def utilityMaintenanceResponsibility (professionalOperator acceptedEquipment ownerAdded : Bool) : Bool :=
  professionalOperator && acceptedEquipment && !ownerAdded

theorem utilityMaintenanceResponsibility_rule (professionalOperator acceptedEquipment ownerAdded : Bool) : utilityMaintenanceResponsibility professionalOperator acceptedEquipment ownerAdded = (professionalOperator && acceptedEquipment && !ownerAdded) := by rfl

example : utilityMaintenanceResponsibility true true false = true := by decide
example : utilityMaintenanceResponsibility true true true = false := by decide
```

</details>

> 第六十二条　物业管理区域内规划用于停放车辆的车位、车库，应当首先满足业主的需要，其归属由当事人通过出售、附赠、出租等方式约定。

[第 62 条 · 规划车位与车库的业主优先 · 查看 Lean 形式化](金昌市物业管理条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划车位与车库的业主优先。物业管理区域内规划停车的车位与车库应当首先满足业主需要。 -/
def ownerParkingPriorityApplies (inPropertyArea plannedParkingSpace plannedParkingGarage : Bool) : Bool :=
  inPropertyArea && (plannedParkingSpace || plannedParkingGarage)

theorem ownerParkingPriorityApplies_rule (inPropertyArea plannedParkingSpace plannedParkingGarage : Bool) : ownerParkingPriorityApplies inPropertyArea plannedParkingSpace plannedParkingGarage = (inPropertyArea && (plannedParkingSpace || plannedParkingGarage)) := by rfl

example : ownerParkingPriorityApplies true false true = true := by decide
example : ownerParkingPriorityApplies false true false = false := by decide
```

</details>

> 第六十四条　发生下列紧急情形需要维修建筑物及其附属设施的，业主大会或者业主委员会可以依法申请使用建筑物及其附属设施的维修资金：
> （一）楼顶屋面防水严重损坏造成渗漏的；
> （二）电梯故障危及人身安全的；
> （三）楼体单侧外立面有脱落危险的；
> （四）高层住宅水泵损坏导致供水中断的；
> （五）管道设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身财产安全的；
> （六）消防系统出现功能障碍，消防设施设备需要维修、更新、改造的；
> （七）其他危及人身和房屋使用安全的情况。
> 前款第四项和第五项情形中已经按照相关规定移交专业经营单位维护管理的除外。

[第 64 条 · 紧急维修资金申请及供水和管道例外 · 查看 Lean 形式化](金昌市物业管理条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急维修资金申请及供水和管道例外。需紧急维修时业主大会或业委会可依法申请使用维修资金，第四项及第五项设施已移交专业经营单位维护管理的除外。 -/
def emergencyRepairFundApplicationAllowed (ownersAssembly ownersCommittee listedEmergency needsRepair pumpOrPipeCase alreadyTransferred : Bool) : Bool :=
  (ownersAssembly || ownersCommittee) && listedEmergency && needsRepair && !(pumpOrPipeCase && alreadyTransferred)

theorem emergencyRepairFundApplicationAllowed_rule (ownersAssembly ownersCommittee listedEmergency needsRepair pumpOrPipeCase alreadyTransferred : Bool) : emergencyRepairFundApplicationAllowed ownersAssembly ownersCommittee listedEmergency needsRepair pumpOrPipeCase alreadyTransferred = ((ownersAssembly || ownersCommittee) && listedEmergency && needsRepair && !(pumpOrPipeCase && alreadyTransferred)) := by rfl

example : emergencyRepairFundApplicationAllowed true false true true false true = true := by decide
example : emergencyRepairFundApplicationAllowed false true true true true true = false := by decide
```

</details>

> 第七十条　违反本条例第五十八条规定，乱搭乱建、违规饲养动物、任意弃置垃圾、排放污染物、毁坏（侵占）绿地的，由相关行政执法部门依照养犬管理、文明行为促进、城市市容和环境卫生管理等相关法律法规予以处罚。

[第 70 条 · 任意弃置垃圾的行政处罚转介 · 查看 Lean 形式化](金昌市物业管理条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任意弃置垃圾的行政处罚转介。违反第五十八条任意弃置垃圾的，由相关行政执法部门依据相关法律法规处罚。 -/
def litteringEnforcementApplies (violatesArticle58 dumpedWasteIndiscriminately : Bool) : Bool :=
  violatesArticle58 && dumpedWasteIndiscriminately

theorem litteringEnforcementApplies_rule (violatesArticle58 dumpedWasteIndiscriminately : Bool) : litteringEnforcementApplies violatesArticle58 dumpedWasteIndiscriminately = (violatesArticle58 && dumpedWasteIndiscriminately) := by rfl

example : litteringEnforcementApplies true true = true := by decide
example : litteringEnforcementApplies false true = false := by decide
```

</details>

> 第七十三条　本条例自2026年1月1日起施行。

[第 73 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [金昌市乡村清洁条例](原文/金昌市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](金昌市乡村清洁条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 鼓励事项](条文补录1501.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 16 条 · 主体许可行为](条文补录901.lean#L12) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [19](金昌市乡村清洁条例.lean#L24) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 直接负责事项](条文补录801.lean#L26) · [第 22 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 并列三项任务](条文补录1101.lean#L39) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 禁止行为](条文补录001.lean#L14) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 28 条 · 罚款区间](数值规则.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 31 条 · 何时开始施行](条文补录14201.lean#L14) |
| [金昌市人民代表大会及其常务委员会立法程序规则](原文/金昌市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L32) · [第 4 条 · 可选行为记录](条文补录9901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L35) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L39) · [第 12 条 · 直接负责事项](条文补录801.lean#L41) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 义务](行为规范001.lean#L43) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 分项义务](条文补录301.lean#L55) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L41) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L13) · [第 27 条 · 会议议程入口核对](条文补录14801.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L12) · [32](金昌市人民代表大会及其常务委员会立法程序规则.lean#L11) · [第 33 条 · 日数余量](条文补录001.lean#L34) · [第 34 条 · 分句条件义务](条文补录601.lean#L14) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 39 条 · 过半数](条文补录101.lean#L13) · [第 40 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 可选决策程序](条文补录3101.lean#L40) · [第 42 条 · 可选办理方式](条文补录3101.lean#L54) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 44 条 · 期限余量](数值规则.lean#L24) · [第 45 条 · 及时办理](条文补录1201.lean#L13) · [第 46 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 47 条 · 义务](行为规范001.lean#L47) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 49 条 · 日数余量](条文补录001.lean#L48) · [第 50 条 · 可选程序对象核对](条文补录2901.lean#L26) · [51](金昌市人民代表大会及其常务委员会立法程序规则.lean#L26) · [第 52 条 · 条件许可行为](条文补录901.lean#L25) · [第 53 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 54 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 55 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 56 条 · 直接负责事项](条文补录801.lean#L56) · [第 57 条 · 列举情形之一](条文补录301.lean#L77) · [第 58 条 · 可选办理方式](条文补录3101.lean#L68) · [第 59 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 60 条 · 何时开始施行](条文补录14201.lean#L28) |
| [金昌市养犬管理条例](原文/金昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [3](金昌市养犬管理条例.lean#L11) · [4](金昌市养犬管理条例.lean#L25) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 分项义务](条文补录301.lean#L100) · [第 8 条 · 分项义务](条文补录301.lean#L123) · [第 9 条 · 分项义务](条文补录301.lean#L142) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [11](金昌市养犬管理条例.lean#L45) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 15 条 · 工作日数余量](条文补录001.lean#L61) · [16](金昌市养犬管理条例.lean#L58) · [第 17 条 · 期限余量](数值规则.lean#L37) · [第 18 条 · 分项义务](条文补录301.lean#L163) · [第 19 条 · 分项义务](条文补录301.lean#L183) · [第 20 条 · 可选决策程序](条文补录3101.lean#L82) · [第 21 条 · 日数余量](条文补录001.lean#L76) · [第 22 条 · 日数余量](条文补录001.lean#L89) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 24 条 · 分项义务](条文补录301.lean#L201) · [第 25 条 · 数量上限](条文补录101.lean#L39) · [第 26 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L54) · [第 28 条 · 通知告知要求](条文补录2401.lean#L11) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L12) · [30](金昌市养犬管理条例.lean#L71) · [31](金昌市养犬管理条例.lean#L84) · [第 32 条 · 登记备案要求](条文补录2401.lean#L24) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [35](金昌市养犬管理条例.lean#L99) · [36](金昌市养犬管理条例.lean#L113) · [第 37 条 · 罚款区间](条文补录001.lean#L102) · [第 38 条 · 法律法规转致](条文补录1001.lean#L26) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) · [40](金昌市养犬管理条例.lean#L126) · [第 41 条 · 何时开始施行](条文补录14201.lean#L45) |
| [金昌市城市市容和环境卫生管理条例](原文/金昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L61) · [第 8 条 · 义务](行为规范001.lean#L65) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 22 条 · 禁止](行为规范001.lean#L73) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [24](金昌市城市市容和环境卫生管理条例.lean#L11) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 26 条 · 标准规范核对](条文补录1401.lean#L13) · [第 27 条 · 普遍禁止](条文补录701.lean#L27) · [第 28 条 · 义务与禁止](条文补录601.lean#L27) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 禁止](行为规范001.lean#L77) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 33 条 · 标准规范核对](条文补录1401.lean#L26) · [第 34 条 · 办理管理主体](条文补录2201.lean#L12) · [第 35 条 · 两项禁止](条文补录601.lean#L53) · [第 36 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 38 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 39 条 · 禁令和义务分句分别核对](条文补录10301.lean#L44) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L68) · [42](金昌市城市市容和环境卫生管理条例.lean#L26) · [第 43 条 · 及时办理](条文补录1201.lean#L26) · [第 44 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 45 条 · 罚款区间](条文补录001.lean#L121) · [第 46 条 · 罚款区间](数值规则.lean#L50) · [第 47 条 · 罚款上限](条文补录101.lean#L58) · [第 48 条 · 罚款区间](条文补录001.lean#L134) · [第 49 条 · 罚款区间](条文补录001.lean#L147) · [第 50 条 · 罚款区间](条文补录001.lean#L161) · [第 51 条 · 罚款区间](条文补录001.lean#L174) · [第 52 条 · 罚款区间](条文补录001.lean#L188) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 54 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 55 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 56 条 · 何时开始施行](条文补录001.lean#L201) |
| [金昌市城市生活垃圾分类管理条例](原文/金昌市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [3](金昌市城市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L84) · [第 10 条 · 标准规范核对](条文补录1401.lean#L39) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 禁止](行为规范001.lean#L88) · [第 13 条 · 适用语境与选择办理](条文补录14803.lean#L11) · [14](金昌市城市生活垃圾分类管理条例.lean#L25) · [第 15 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 16 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 17 条 · 周期办理](条文补录1201.lean#L39) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 19 条 · 鼓励事项](条文补录1501.lean#L40) · [20](金昌市城市生活垃圾分类管理条例.lean#L45) · [第 21 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 23 条 · 并列三项任务](条文补录1101.lean#L52) · [第 24 条 · 会同办理](条文补录1201.lean#L52) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 27 条 · 并列两项任务](条文补录1101.lean#L65) · [28](金昌市城市生活垃圾分类管理条例.lean#L64) · [第 29 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 并列义务](条文补录401.lean#L93) · [第 32 条 · 主体权利行使](条文补录901.lean#L38) · [第 33 条 · 罚款区间](条文补录001.lean#L214) · [第 34 条 · 罚款区间](条文补录001.lean#L227) · [第 35 条 · 罚款区间](数值规则.lean#L63) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 39 条 · 何时开始施行](条文补录14201.lean#L59) |
| [金昌市市政公用设施管理条例](原文/金昌市市政公用设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [4](金昌市市政公用设施管理条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 会同办理](条文补录1201.lean#L65) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 鼓励事项](条文补录1501.lean#L54) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [14](金昌市市政公用设施管理条例.lean#L26) · [第 15 条 · 禁止行为](条文补录001.lean#L240) · [第 16 条 · 禁止行为](条文补录001.lean#L259) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 必经手续要求](条文补录3501.lean#L27) · [第 20 条 · 禁止行为](条文补录001.lean#L277) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 禁止行为](条文补录001.lean#L295) · [第 24 条 · 禁止行为](条文补录001.lean#L312) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 26 条 · 禁止行为](条文补录001.lean#L330) · [第 27 条 · 办理管理主体](条文补录2201.lean#L25) · [28](金昌市市政公用设施管理条例.lean#L41) · [29](金昌市市政公用设施管理条例.lean#L56) · [第 30 条 · 禁止行为](条文补录001.lean#L350) · [第 31 条 · 禁止行为](条文补录001.lean#L368) · [第 32 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 33 条 · 所列节点之后的承办核对](条文补录10601.lean#L80) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 办理程度核对](条文补录2501.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L95) · [第 37 条 · 及时办理](条文补录1201.lean#L78) · [第 38 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 40 条 · 立即办理](条文补录1201.lean#L91) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 42 条 · 罚款区间](条文补录001.lean#L387) · [第 43 条 · 罚款区间](条文补录001.lean#L400) · [第 44 条 · 罚款区间](条文补录001.lean#L413) · [第 45 条 · 罚款区间](条文补录001.lean#L426) · [第 46 条 · 罚款区间](条文补录001.lean#L439) · [第 47 条 · 罚款区间](条文补录001.lean#L452) · [第 48 条 · 罚款区间](数值规则.lean#L76) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 50 条 · 法律法规转致](条文补录1001.lean#L104) · [51](金昌市市政公用设施管理条例.lean#L71) · [52](金昌市市政公用设施管理条例.lean#L93) · [第 53 条 · 何时开始施行](条文补录001.lean#L465) |
| [金昌市文明行为促进条例](原文/金昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 办理程度核对](条文补录2501.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L102) · [10](金昌市文明行为促进条例.lean#L11) · [11](金昌市文明行为促进条例.lean#L39) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [13](金昌市文明行为促进条例.lean#L63) · [14](金昌市文明行为促进条例.lean#L90) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [16](金昌市文明行为促进条例.lean#L118) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [18](金昌市文明行为促进条例.lean#L133) · [19](金昌市文明行为促进条例.lean#L148) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 义务](行为规范001.lean#L106) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [27](金昌市文明行为促进条例.lean#L221) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 29 条 · 鼓励事项](条文补录1501.lean#L82) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L77) · [32](金昌市文明行为促进条例.lean#L173) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 37 条 · 罚款区间](数值规则.lean#L89) · [第 38 条 · 条件许可行为](条文补录901.lean#L51) · [39](金昌市文明行为促进条例.lean#L196) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 42 条 · 何时开始施行](条文补录14201.lean#L73) |
| [金昌市物业管理条例](原文/金昌市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L256) · [3](金昌市物业管理条例.lean#L11) · [4](金昌市物业管理条例.lean#L24) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 义务](行为规范001.lean#L113) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 并列原则核对](条文补录1401.lean#L52) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [11](金昌市物业管理条例.lean#L55) · [12](金昌市物业管理条例.lean#L69) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L12) · [14](金昌市物业管理条例.lean#L88) · [第 15 条 · 主体许可行为](条文补录901.lean#L64) · [第 16 条 · 日数余量](条文补录001.lean#L478) · [第 17 条 · 日数余量](条文补录001.lean#L491) · [第 18 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 19 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L274) · [第 22 条 · 分项义务](条文补录301.lean#L295) · [第 23 条 · 日数余量](条文补录001.lean#L506) · [第 24 条 · 条件许可行为](条文补录901.lean#L77) · [第 25 条 · 分项禁止](条文补录301.lean#L317) · [第 26 条 · 列举情形之一](条文补录301.lean#L342) · [第 27 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 28 条 · 数量下限](条文补录101.lean#L69) · [第 29 条 · 数量上限](条文补录101.lean#L81) · [第 30 条 · 日数余量](条文补录001.lean#L524) · [第 31 条 · 义务](行为规范001.lean#L117) · [第 32 条 · 并列义务](条文补录401.lean#L145) · [33](金昌市物业管理条例.lean#L110) · [第 34 条 · 义务](行为规范001.lean#L121) · [第 35 条 · 日数余量](条文补录001.lean#L537) · [第 36 条 · 及时办理](条文补录1201.lean#L104) · [第 37 条 · 义务](行为规范001.lean#L125) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 39 条 · 义务](行为规范001.lean#L129) · [第 40 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 42 条 · 并列义务](条文补录401.lean#L158) · [43](金昌市物业管理条例.lean#L123) · [第 44 条 · 条件义务](条文补录401.lean#L171) · [第 45 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L133) · [47](金昌市物业管理条例.lean#L144) · [第 48 条 · 提前量](条文补录101.lean#L92) · [49](金昌市物业管理条例.lean#L160) · [第 50 条 · 条件义务](条文补录401.lean#L184) · [第 51 条 · 数量上限](条文补录101.lean#L106) · [第 52 条 · 条件义务](条文补录401.lean#L197) · [第 53 条 · 义务](行为规范001.lean#L137) · [第 54 条 · 条件权利行使](条文补录901.lean#L90) · [55](金昌市物业管理条例.lean#L178) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 57 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 58 条 · 分项禁止](条文补录301.lean#L362) · [第 59 条 · 分句条件义务](条文补录601.lean#L92) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 61 条 · 适用语境与禁止行为](条文补录14803.lean#L28) · [62](金昌市物业管理条例.lean#L191) · [第 63 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [64](金昌市物业管理条例.lean#L204) · [第 65 条 · 条件义务](条文补录401.lean#L210) · [第 66 条 · 罚款区间](条文补录001.lean#L557) · [第 67 条 · 罚款区间](条文补录001.lean#L570) · [第 68 条 · 罚款区间](条文补录001.lean#L583) · [第 69 条 · 罚款区间](条文补录001.lean#L596) · [70](金昌市物业管理条例.lean#L225) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 72 条 · 另有规定援引核对](条文补录8001.lean#L71) · [73](施行日期.lean#L1) |
