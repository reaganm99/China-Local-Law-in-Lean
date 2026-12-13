# 呼伦贝尔市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 597 / 597 个可计条号，其中 582 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [内蒙古大兴安岭汗马国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883)

索引公布日 2018-10-29，施行日 2019-01-01。

> 第二条　保护区位于内蒙古自治区根河市境内,属于大型森林生态系统类型自然保护区。保护区面积、界线以国务院批准的面积、界线为准。

[第 2 条 · 保护区面积与界线 · 查看 Lean 形式化](内蒙古大兴安岭汗马国家级自然保护区条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区面积与界线。面积与界线均以国务院批准为准 -/
def approvedExtent (areaMatches boundaryMatches : Bool) : Bool :=
  areaMatches && boundaryMatches

theorem approvedExtent_requires_both (areaMatches boundaryMatches : Bool) :
    approvedExtent areaMatches boundaryMatches = true ↔
      areaMatches = true ∧ boundaryMatches = true := by
  cases areaMatches <;> cases boundaryMatches <;> decide

example : approvedExtent true true = true := by decide
example : approvedExtent true false = false := by decide
```

</details>

> 第十三条　进入保护区内从事相关活动的单位和个人，应当事先向保护区管理机构提交申请，经批准由保护区管理机构发放入区证件，凭入区证件进入保护区。

[第 13 条 · 进入保护区从事相关活动的入区手续 · 查看 Lean 形式化](内蒙古大兴安岭汗马国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入保护区从事相关活动的入区手续。事先向管理机构申请、获准、由管理机构发证并凭该证入区 -/
def entryProcedure (priorApplication approved issuedByAuthority entersWithCredential : Bool) : Bool :=
  priorApplication && approved && issuedByAuthority && entersWithCredential

theorem approvalAndIssueDoNotReplaceCredential (priorApplication : Bool) :
    entryProcedure priorApplication true true false = false := by
  simp [entryProcedure]

example : entryProcedure true true true true = true := by decide
example : entryProcedure true true true false = false := by decide
```

</details>

> 第十五条　除法律、法规另有规定以外，保护区内禁止从事下列活动：
> （一）砍伐、放牧、狩猎、捕捞、放生、采药、开垦、烧荒、葬坟、开矿、采石、挖沙、取土、打拉烧柴、采集林副产品等活动；
> （二）在保护区的核心区和缓冲区内建设生产设施，在实验区内建设污染环境、破坏资源或者景观的生产设施；
> （三）擅自移动、破坏保护区界标、标牌及其他设施、设备；
> （四）法律、法规禁止的其他行为。

[第 15 条 · 第二项生产设施建设禁令 · 查看 Lean 形式化](内蒙古大兴安岭汗马国家级自然保护区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项生产设施建设禁令。法律法规另有规定时适用例外；核心区、缓冲区禁止建设生产设施，实验区以污染环境、破坏资源或景观之一为触发条件 -/
inductive ReserveZone where
  | core
  | buffer
  | experimental

def productionFacilityProhibited (zone : ReserveZone)
    (legalException construction pollution resourceDamage landscapeDamage : Bool) : Bool :=
  !legalException && construction &&
    match zone with
    | .core | .buffer => true
    | .experimental => pollution || resourceDamage || landscapeDamage

theorem experimentalResourceDamageProhibited (pollution landscapeDamage : Bool) :
    productionFacilityProhibited .experimental false true pollution true landscapeDamage = true := by
  simp [productionFacilityProhibited]

example : productionFacilityProhibited .experimental false true false true false = true := by decide
example : productionFacilityProhibited .experimental false true false false false = false := by decide
example : productionFacilityProhibited .experimental true true false true false = false := by decide
```

</details>

### [呼伦贝尔市乡村人居环境建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e)

索引公布日 2023-01-03，施行日 2023-05-01。

> 第十五条　乡村人居环境基础设施的所有权人负责维护人居环境基础设施，确保基础设施良性运转。

[第 15 条 · 基础设施所有权人的维护责任 · 查看 Lean 形式化](呼伦贝尔市乡村人居环境建设管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础设施所有权人的维护责任。乡村人居环境基础设施的所有权人承担维护责任并确保设施良性运转 -/
def requiredAction (ruralFacility owner maintenanceOrOperation : Bool) : Bool :=
  ruralFacility && owner && maintenanceOrOperation

theorem owners_have_both_duties (ruralFacility owner : Bool) :
    requiredAction ruralFacility owner true = true ↔
      ruralFacility = true ∧ owner = true := by
  cases ruralFacility <;> cases owner <;> decide

example : requiredAction true true true = true := by decide
example : requiredAction true false true = false := by decide
```

</details>

> 第三十一条　苏木乡镇、嘎查村域内工业企业生产过程中产生的废水、废气、固体废物等污染物应当达标排放，防止、控制噪声污染。

[第 31 条 · 工业企业生产污染防治 · 查看 Lean 形式化](呼伦贝尔市乡村人居环境建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业企业生产污染防治。对适用企业结合污染物达标排放以及噪声污染防止、控制判断条款落实情况。 -/
def satisfiesIndustrialPollutionClause
    (localIndustrialOperation emissionsMeetStandards noisePreventedAndControlled : Bool) : Bool :=
  !localIndustrialOperation || (emissionsMeetStandards && noisePreventedAndControlled)

theorem industrialPollutionRequiresBothControls (emissionsMeetStandards noisePreventedAndControlled : Bool) :
    satisfiesIndustrialPollutionClause true emissionsMeetStandards noisePreventedAndControlled = true ↔
      emissionsMeetStandards = true ∧ noisePreventedAndControlled = true := by
  simp [satisfiesIndustrialPollutionClause]

example : satisfiesIndustrialPollutionClause true true true = true := rfl
example : satisfiesIndustrialPollutionClause true true false = false := rfl
```

</details>

> 第三十六条　旗（市、区）、苏木乡镇建筑垃圾、医疗垃圾、危险废弃物以及放射性污染物等应当按照国家规定的标准分类处置，不得混入生活垃圾收集站、收集容器和垃圾消纳处置场。

[第 36 条 · 建筑垃圾分类与生活垃圾设施禁混 · 查看 Lean 形式化](呼伦贝尔市乡村人居环境建设管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾分类与生活垃圾设施禁混。适用辖区的建筑垃圾须按国家标准分类处置，禁止混入生活垃圾收集站、收集容器和垃圾消纳处置场 -/
def constructionWasteComplies (classifiedAtNationalStandard mixedAtStation
    mixedInContainer mixedAtDisposalSite : Bool) : Bool :=
  classifiedAtNationalStandard &&
    !(mixedAtStation || mixedInContainer || mixedAtDisposalSite)

theorem constructionWaste_mixing_violates (classified station container disposal : Bool)
    (mixed : (station || container || disposal) = true) :
    constructionWasteComplies classified station container disposal = false := by
  unfold constructionWasteComplies
  rw [mixed]
  cases classified <;> decide

example : constructionWasteComplies true false false false = true := by decide
example : constructionWasteComplies true false true false = false := by decide
```

</details>

> 第四十二条　旗（市、区）人民政府及其有关部门应当根据本地区地理环境、气候特点、环境保护和经济社会发展水平，选择简易适用、成本适中、技术成熟、群众接受的厕所改造模式，推广户用卫生厕所。乡村新建住房应当同步配套建设户用卫生厕所。

[第 42 条 · 末句新建住房配套户用卫生厕所 · 查看 Lean 形式化](呼伦贝尔市乡村人居环境建设管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末句新建住房配套户用卫生厕所。乡村新建住房应同步配套建设户用卫生厕所。 -/
def satisfiesRuralToiletClause (rural newHousing sanitaryToiletBuiltTogether : Bool) : Bool :=
  !(rural && newHousing) || sanitaryToiletBuiltTogether

theorem newRuralHousingRequiresSynchronousToilet (sanitaryToiletBuiltTogether : Bool) :
    satisfiesRuralToiletClause true true sanitaryToiletBuiltTogether =
      sanitaryToiletBuiltTogether := rfl

example : satisfiesRuralToiletClause true true true = true := rfl
example : satisfiesRuralToiletClause true true false = false := rfl
example : satisfiesRuralToiletClause true false false = true := rfl
```

</details>

### [呼伦贝尔市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844)

按索引 2024-06-05 公布版本，2024-06-05 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其修改的说明向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](呼伦贝尔市人民代表大会及其常务委员会立法条例.lean#L13)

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

> 第五十一条　市人民代表大会及其常务委员会通过的地方性法规的解释权属于常务委员会。

[第 51 条 · 全文 · 查看 Lean 形式化](呼伦贝尔市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市人大或其常委会通过的地方性法规解释权属于市人大常委会。 -/
def standingCommitteeInterpretation51 (localRegulation passedByCityCongress passedByStandingCommittee interpretingStandingCommittee : Bool) : Bool := localRegulation && (passedByCityCongress || passedByStandingCommittee) && interpretingStandingCommittee
theorem standingCommitteeInterpretation51Positive : standingCommitteeInterpretation51 true true false true = true := rfl
example : standingCommitteeInterpretation51 true true false true = true := rfl
example : standingCommitteeInterpretation51 true true false false = false := rfl
```

</details>

### [呼伦贝尔市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378)

索引公布日 2024-12-11，施行日 2025-03-01。

> 第十四条　符合历史建筑确定条件的建筑物、构筑物所有权人可以向市、旗（市、区）人民政府住房和城乡建设主管部门申报历史建筑；未进行申报的，市、旗（市、区）人民政府住房和城乡建设主管部门可以向建筑物、构筑物所有权人提出申报建议；所有权人不明确的，由所在地的苏木乡镇人民政府、街道办事处负责申报。

[第 14 条 · 历史建筑申报主体和建议条件 · 查看 Lean 形式化](呼伦贝尔市历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑申报主体和建议条件。符合确定条件时，明确的所有权人可以申报；尚未申报时住建主管部门可向明确的所有权人提出建议。所有权人不明确时由属地苏木乡镇政府或街道办事处负责申报。 -/
def ownerMayApply (qualifies ownerIdentified : Bool) : Bool :=
  qualifies && ownerIdentified

def housingMaySuggest (qualifies ownerIdentified alreadyApplied : Bool) : Bool :=
  ownerMayApply qualifies ownerIdentified && !alreadyApplied

def localOfficeMustApply (qualifies ownerIdentified : Bool) : Bool :=
  qualifies && !ownerIdentified

theorem unclearOwnerLocalFiling (alreadyApplied : Bool) :
    localOfficeMustApply true false = true ∧
      housingMaySuggest true false alreadyApplied = false := by
  cases alreadyApplied <;> exact ⟨rfl, rfl⟩

example : housingMaySuggest true true false = true := by decide
example : housingMaySuggest true true true = false := by decide
example : localOfficeMustApply false false = false := by decide
```

</details>

> 第十九条　历史建筑应当实施整体性保护，除保护建筑单体外，还应当保护建筑周边的自然环境和历史风貌。
> 在历史文化名城、名镇、名村、街区保护范围外依法确定的历史建筑，市、旗（市、区）人民政府住房和城乡建设主管部门应当会同同级文物主管部门根据保护需要划定保护范围和建设控制地带，并纳入有关规划。

[第 19 条 · 历史建筑保护范围和建设控制地带 · 查看 Lean 形式化](呼伦贝尔市历史建筑保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑保护范围和建设控制地带。对依法确定且处于条文所列保护范围外的历史建筑，住建主管部门须会同同级文物主管部门划定保护范围、建设控制地带，并纳入有关规划。 -/
def protectionPlanningConforms (lawfullyDesignated outsideListedAreas
    coordinated protectionBoundary controlZone incorporatedInPlans : Bool) : Bool :=
  !(lawfullyDesignated && outsideListedAreas) ||
    (coordinated && protectionBoundary && controlZone && incorporatedInPlans)

theorem outsideProtectionNeedsPlanning (coordinated boundary zone : Bool)
    (complies : protectionPlanningConforms true true coordinated boundary zone true = true) :
    protectionPlanningConforms true true coordinated boundary zone false = false := by
  cases coordinated <;> cases boundary <;> cases zone <;> rfl

example : protectionPlanningConforms true true true true true true = true := by decide
example : protectionPlanningConforms true true true true false true = false := by decide
example : protectionPlanningConforms true false false false false false = true := by decide
```

</details>

### [呼伦贝尔市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331)

索引公布日 2020-04-24，施行日 2020-10-01。

> 第十七条　犬只出生满三个月或者免疫间隔期满的，养犬人应当携犬只到农牧部门确定的狂犬病定点免疫单位接种狂犬病疫苗。
> 狂犬病定点免疫单位应当对达到免疫条件的犬只注射狂犬病疫苗，并发放免疫证明材料。
> 狂犬病疫苗和免疫接种费用由养犬人承担。

[第 17 条 · 养犬人费用承担 · 查看 Lean 形式化](呼伦贝尔市城市养犬管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人费用承担。疫苗及接种费用由养犬人承担 -/
def ownerPays (ownerPaysVaccine ownerPaysService : Bool) : Bool :=
  ownerPaysVaccine && ownerPaysService

theorem ownerPays_requires_both (vaccine service : Bool) :
    ownerPays vaccine service = true ↔ vaccine = true ∧ service = true := by
  cases vaccine <;> cases service <;> decide

example : ownerPays true true = true := by decide
example : ownerPays false true = false := by decide
```

</details>

> 第十九条　除导盲犬和扶助犬外，禁止携犬进入下列场所：
> （一）从事公务活动的机关、医院、学校、幼儿园等场所；
> （二）候车厅、候机室、图书馆、博物馆、纪念馆、体育场馆、广场、饭店、商店、游乐场、影剧院、洗浴等公共场所；
> （三）除出租车以外的公共交通工具；携犬乘坐出租车的，应当征得出租车驾驶员的同意，并将犬只装入犬袋、犬笼或者怀抱。

[第 19 条 · 携犬乘坐出租车 · 查看 Lean 形式化](呼伦贝尔市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬乘坐出租车。对导盲犬和扶助犬以外的犬只，核对驾驶员同意及犬袋、犬笼或怀抱的携带方式。 -/
def taxiDogRuleMet
    (guideDog assistanceDog driverConsent inBag inCrate carried : Bool) : Bool :=
  (guideDog || assistanceDog) || (driverConsent && (inBag || inCrate || carried))

theorem ordinaryDogTaxiRideRequiresDriverConsent (inBag inCrate carried : Bool) :
    taxiDogRuleMet false false false inBag inCrate carried = false := by
  simp [taxiDogRuleMet]

example : taxiDogRuleMet false false true false true false = true := by decide
example : taxiDogRuleMet false false true false false false = false := by decide
example : taxiDogRuleMet false true false false false false = true := by decide
```

</details>

> 第二十五条　用于经营销售的犬只应当依法取得动物检疫合格证明，未按照规定对适龄犬只进行狂犬病免疫的，禁止经营销售。

[第 25 条 · 经营销售的检疫凭证 · 查看 Lean 形式化](呼伦贝尔市城市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营销售的检疫凭证。用于经营销售的犬只须依法取得动物检疫合格证明 -/
def missingCertificate (forCommercialSale hasCertificate : Bool) : Bool :=
  forCommercialSale && !hasCertificate

theorem missingCertificate_requires_sale (forCommercialSale hasCertificate : Bool) :
    missingCertificate forCommercialSale hasCertificate = true ↔
      forCommercialSale = true ∧ hasCertificate = false := by
  cases forCommercialSale <;> cases hasCertificate <;> decide

example : missingCertificate true false = true := by decide
example : missingCertificate true true = false := by decide
```

</details>

### [呼伦贝尔市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十七条　户外广告、牌匾标识、霓虹灯、电子显示屏（牌）、灯箱等应当按照规划的要求设置，并遵守以下规定：
> （一）内容健康，外型美观，用字规范；
> （二）牌匾标识应当按照规范标准制作、书写、悬挂；
> （三）安装牢固并保持完好整洁，无闲置、无破损、无污迹和褪色；
> （四）使用低碳、环保、节能材料；
> （五）不存在影响城市交通和安全驾驶的隐患；
> （六）霓虹灯、电子显示屏（牌）、灯箱等保持显示完整，不断亮、不残损；
> （七）符合法律法规其他规定。

[第 17 条 · 第六项显示完整、不断亮、不残损 · 查看 Lean 形式化](呼伦贝尔市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项显示完整、不断亮、不残损。对第六项所列设施分别核验显示完整、持续亮灯和无残损三项要求。 -/
def meetsDisplayRequirements (complete continuouslyLit undamaged : Bool) : Bool :=
  complete && continuouslyLit && undamaged

theorem missingDisplayConditionFails (complete continuouslyLit undamaged : Bool) :
    meetsDisplayRequirements complete continuouslyLit undamaged = false ↔
      complete = false ∨ continuouslyLit = false ∨ undamaged = false := by
  cases complete <;> cases continuouslyLit <;> cases undamaged <;> decide

example : meetsDisplayRequirements true true true = true := rfl
example : meetsDisplayRequirements true false true = false := rfl
```

</details>

> 第三十三条　任何组织和个人不得实施下列影响城市环境卫生的行为：
> （一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、包装物或者其他废弃物；
> （二）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者建筑垃圾；
> （三）在街道和公共场所（地）散发商业广告影响环境卫生；
> （四）在城市建成区范围内饲养猪、羊、牛、马、兔、鸡、鸭、鹅、食用鸽等家畜家禽，因教学、科研以及其他特殊需要的除外；
> （五）法律、法规规定的其他影响城市环境卫生的行为。

[第 33 条 · 第四项建成区内饲养家畜家禽及其例外 · 查看 Lean 形式化](呼伦贝尔市城市市容和环境卫生管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项建成区内饲养家畜家禽及其例外。对饲养所列家畜家禽的行为，按建成区范围和教学、科研、其他特殊需要判断这一禁项。 -/
def coveredByKeepingBan
    (withinBuiltUpArea teaching research otherSpecialNeed : Bool) : Bool :=
  withinBuiltUpArea && !(teaching || research || otherSpecialNeed)

theorem builtUpAreaKeepingAndExceptions (teaching research otherSpecialNeed : Bool) :
    coveredByKeepingBan true teaching research otherSpecialNeed = true ↔
      teaching = false ∧ research = false ∧ otherSpecialNeed = false := by
  cases teaching <;> cases research <;> cases otherSpecialNeed <;> decide

example : coveredByKeepingBan true false false false = true := rfl
example : coveredByKeepingBan true false true false = false := rfl
example : coveredByKeepingBan false false false false = false := rfl
```

</details>

### [呼伦贝尔市城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed)

索引公布日 2025-12-10，施行日 2025-12-10。

> 第十六条　建设工程项目的附属绿化工程，应当与建设项目主体工程同时设计、同时施工、同时验收。因季节原因不能与主体工程同步竣工的，竣工时间不得迟于主体工程建成后的第一个绿化季节。

[第 16 条 · 同步要求及季节例外的竣工期限 · 查看 Lean 形式化](呼伦贝尔市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同步要求及季节例外的竣工期限。同步设计、施工、验收分别判断；不能因季节原因同步竣工时，须在首个绿化季节内或更早竣工 -/
def meetsGreeningSchedule
    (simultaneousDesign simultaneousConstruction simultaneousAcceptance completedTogether
      seasonalPrevention withinFirstSeason : Bool) : Bool :=
  simultaneousDesign && simultaneousConstruction && simultaneousAcceptance &&
    (completedTogether || (seasonalPrevention && withinFirstSeason))

theorem designRequiredWithSeasonalDelay (construction acceptance onTime : Bool) :
    meetsGreeningSchedule false construction acceptance false true onTime = false := by
  simp [meetsGreeningSchedule]

example : meetsGreeningSchedule true true true false true true = true := by decide
example : meetsGreeningSchedule true true true false true false = false := by decide
example : meetsGreeningSchedule true true true false false true = false := by decide
```

</details>

> 第二十三条　城镇绿地的保护和管理，按照下列规定分工负责：
> （一）政府投资的公园绿地、防护绿地、广场绿地、道路附属绿地等，由城镇绿化主管部门负责；
> （二）单位附属绿地和单位自建的公园、防护绿地由该单位负责；
> （三）居住区内依法属于业主共同所有的绿地，委托物业管理的，由物业服务企业负责；未委托物业管理的，由其所在地的镇人民政府或者街道办事处负责；
> （四）铁路、公路、机场、河道、水库等用地范围内的防护绿地，由有关主管部门负责；
> （五）建设工程范围内保留的树木，在建设期间由建设单位负责；
> （六）生产绿地由生产经营者负责。
> 前款规定以外的城镇绿地，以及养护责任不清或者有争议的城镇绿地，由旗（市、区）人民政府依法确定保护和管理单位。

[第 23 条 · 第三项及末款的责任分工 · 查看 Lean 形式化](呼伦贝尔市城镇绿化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项及末款的责任分工。明确无争议的业主共有绿地按是否委托物业管理分工；责任不清或有争议时由旗（市、区）人民政府依法确定 -/
inductive SharedGreenManagement where
  | propertyServiceEnterprise
  | townGovernmentOrSubdistrictOffice
  | designationByBannerCityOrDistrict
  deriving DecidableEq

def sharedGreenManagement (entrusted unclear disputed : Bool) : SharedGreenManagement :=
  if unclear || disputed then .designationByBannerCityOrDistrict
  else if entrusted then .propertyServiceEnterprise
  else .townGovernmentOrSubdistrictOffice

theorem disputedMaintenanceNeedsDetermination (entrusted unclear : Bool) :
    sharedGreenManagement entrusted unclear true = .designationByBannerCityOrDistrict := by
  simp [sharedGreenManagement]

example : sharedGreenManagement true false false = .propertyServiceEnterprise := by decide
example : sharedGreenManagement false false false = .townGovernmentOrSubdistrictOffice := by decide
example : sharedGreenManagement true false true = .designationByBannerCityOrDistrict := by decide
```

</details>

### [呼伦贝尔市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十一条　市、旗（市、区）人民政府应当严格控制新建、改建、扩建排放工业废气或者有毒有害大气污染物的工业类建设项目。

[第 11 条 · 严格控制的工业类建设项目 · 查看 Lean 形式化](呼伦贝尔市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格控制的工业类建设项目。严格控制新建、改建或扩建且排放工业废气或有毒有害大气污染物的工业类建设项目。 -/
inductive ConstructionActivity where
  | newBuild | renovation | expansion | other
  deriving DecidableEq

def isNewRenovatedOrExpanded : ConstructionActivity → Bool
  | .newBuild | .renovation | .expansion => true
  | .other => false

def fallsUnderStrictControl (industrial : Bool) (activity : ConstructionActivity)
    (emitsIndustrialExhaust emitsToxicPollutants : Bool) : Bool :=
  industrial && isNewRenovatedOrExpanded activity &&
    (emitsIndustrialExhaust || emitsToxicPollutants)

theorem toxicEmissionTriggersStrictControl (activity : ConstructionActivity) (exhaust : Bool)
    (h : isNewRenovatedOrExpanded activity = true) :
    fallsUnderStrictControl true activity exhaust true = true := by
  simp [fallsUnderStrictControl, h]

example : fallsUnderStrictControl true .renovation true false = true := by decide
example : fallsUnderStrictControl true .other true true = false := by decide
```

</details>

> 第二十九条　城市道路清扫保洁推行机械化作业方式，新增和更新的环卫车辆使用新能源或者清洁能源汽车，合理配备人机作业比例，规范清扫保洁作业程序，综合使用冲、刷、吸、扫等手段，提高城市道路保洁质量和效率，有效控制道路扬尘污染。

[第 29 条 · 新增和更新环卫车辆 · 查看 Lean 形式化](呼伦贝尔市大气污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增和更新环卫车辆。城市道路清扫保洁的新增和更新环卫车辆使用新能源或者清洁能源汽车。 -/
inductive SanitationFleetChange where
  | addition | replacement | retained
  deriving DecidableEq

def meetsFleetEnergyRequirement (change : SanitationFleetChange) (newEnergy cleanEnergy : Bool) : Bool :=
  match change with
  | .addition | .replacement => newEnergy || cleanEnergy
  | .retained => true

theorem fleetChangeNeedsOneQualifyingEnergySource (change : SanitationFleetChange)
    (changed : change = .addition ∨ change = .replacement) :
    meetsFleetEnergyRequirement change false false = false := by
  rcases changed with rfl | rfl <;> rfl

example : meetsFleetEnergyRequirement .replacement false true = true := by decide
example : meetsFleetEnergyRequirement .addition false false = false := by decide
```

</details>

### [呼伦贝尔市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d)

索引公布日 2024-08-05，施行日 2024-12-01。

> 第十条　国家公职人员、社会公众人物等应当带头文明、绿色、低碳祭祀，加强对亲属、朋友和周围群众的教育引导，及时劝阻不文明祭祀行为。

[第 10 条 · 带头祭祀与教育劝阻义务 · 查看 Lean 形式化](呼伦贝尔市文明祭祀条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 带头祭祀与教育劝阻义务。国家公职人员、社会公众人物等应当带头文明、绿色、低碳祭祀，教育引导亲属、朋友和周围群众，及时劝阻不文明祭祀行为。 -/
def fulfillsCeremonyDuties
    (leadsByExample educatesOthers encountersUncivilConduct timelyDiscouragement : Bool) : Bool :=
  leadsByExample && (educatesOthers && (!encountersUncivilConduct || timelyDiscouragement))

theorem uncivilConductRequiresTimelyDiscouragement (leads educates discourages : Bool) :
    fulfillsCeremonyDuties leads educates true discourages = true ↔
      leads = true ∧ educates = true ∧ discourages = true := by
  simp [fulfillsCeremonyDuties, Bool.and_eq_true]

example : fulfillsCeremonyDuties true true true true = true := rfl
example : fulfillsCeremonyDuties true true true false = false := rfl
example : fulfillsCeremonyDuties true true false false = true := rfl
```

</details>

### [呼伦贝尔市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2)

索引公布日 2020-12-14，施行日 2021-03-01。

> 第十三条　维护交通秩序，文明安全出行，应当自觉遵守下列规定：
> 驾驶机动车行经人行横道时，应当减速行驶，遇行人正在通行时，应当停车避让；
> 驾驶机动车和非机动车时，不拨打、接听手持电话，不浏览电子设备，不向车外抛洒物品；
> 机动车应当按照规定使用灯光和喇叭，在医院、学校、居住（办公）区等噪声敏感区域和敏感时段不鸣笛；
> 驾驶机动车应当主动避让执行紧急任务的救护车、警车、消防车、工程抢险车等特殊车辆；
> 驾驶机动车通过积水路段时，应当减速慢行，防止积水溅起，妨碍他人通行；
> 驾驶非机动车时，应当按照交通信号灯指示通行，不违反规定进入机动车道、人行道行驶，不双手离把或者手中持物，不违反规定载人、载物，不逆向、超速行驶；
> 乘坐公共交通工具，不干扰驾驶员安全行车和抢占座位，主动为老、幼、病、残、孕等需要帮助的乘客让座；
> 公交车、出租车和网约车驾驶人应当文明待客、规范服务，保持车辆干净整洁，上下客时依规有序停靠，不得甩客、欺客和拒载；
> 其他维护交通秩序、文明安全出行的规定。

[第 13 条 · 机动车通过人行横道 · 查看 Lean 形式化](呼伦贝尔市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车通过人行横道。行经人行横道须减速，有行人正在通行时还须停车避让。 -/
def crosswalkCompliance (atCrosswalk pedestrianCrossing slowed stoppedToYield : Prop) : Prop :=
  atCrosswalk → slowed ∧ (pedestrianCrossing → stoppedToYield)

theorem pedestrianCrossingRequiresBoth (slowed stoppedToYield : Prop) :
    crosswalkCompliance True True slowed stoppedToYield ↔ slowed ∧ stoppedToYield := by
  simp [crosswalkCompliance]

example : crosswalkCompliance True False True False := by unfold crosswalkCompliance; decide
example : ¬ crosswalkCompliance True True True False := by unfold crosswalkCompliance; decide
```

</details>

> 第二十条　下列不文明行为列入重点治理范围：
> 组织广场舞、露天表演及其他文体娱乐活动时，使用音响器材产生超过规定排放标准的噪声，干扰他人工作、学习、生活的；
> 在禁止吸烟场所（区域）吸烟，在非禁止吸烟场所（区域）吸烟时不合理避开他人的；
> 在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线及其他户外设施上违法张贴、涂写、刻画的；
> 在城市道路、公园、广场、住宅小区等场所散发商业广告的；
> 从建筑物、构筑物等高空场所向外抛掷物品，影响环境卫生和公共安全的；
> 擅自设置停车障碍，私占公共停车位的；
> 大声喧哗、争吵谩骂、使用低俗语言的；
> 随地吐痰、便溺，乱扔果皮、包装物、纸屑、烟蒂、口香糖等废弃物的；
> 不爱护花草树木，践踏草坪、采摘花果、攀折树枝的；
> 行人通过路口时嬉戏、低头看手机，遇礼让车辆故意拖延时间扰乱交通秩序，横过道路不走人行横道，翻越道路隔离设施的；
> 停放机动车和非机动车不服从管理，妨碍其他车辆、行人通行，占用盲人通道、无障碍坡道、人行道、健走道和消防、医疗急救等公共通道和应急通道的；
> 在车道内乞讨、兜售、发送物品等妨碍交通安全的行为的；
> 在住宅小区物业管理区域停放车辆，堵塞他人车库，占用他人停车位的；
> 在室外摆放悬挂有碍观瞻或者危害公共安全的物品的；
> 在建筑内的公用走廊、楼梯间、安全出口非指定区域停放自行车、电动车和为电动车充电等妨碍消防安全、妨碍居民正常出行或者生活的；
> 其他应当重点治理的不文明行为。

[第 20 条 · 文体娱乐活动音响扰民项 · 查看 Lean 形式化](呼伦贝尔市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文体娱乐活动音响扰民项。组织文体娱乐活动时使用音响产生超标噪声并干扰他人工作、学习或生活的，列入重点治理。 -/
def priorityEntertainmentNoise
    (organizedEntertainment usedAudio exceededStandard disruptedWork disruptedStudy disruptedLife : Bool) : Bool :=
  organizedEntertainment && usedAudio && exceededStandard &&
    (disruptedWork || disruptedStudy || disruptedLife)

theorem disruptedStudyTriggersPriority (work life : Bool) :
    priorityEntertainmentNoise true true true work true life = true := by
  simp [priorityEntertainmentNoise]

example : priorityEntertainmentNoise true true true false false true = true := by decide
example : priorityEntertainmentNoise true true false true true true = false := by decide
```

</details>

> 第二十五条　倡导无偿献血和自愿捐献造血干细胞、人体组织、器官、遗体等行为。

[第 25 条 · 公益倡导的无偿和自愿条件 · 查看 Lean 形式化](呼伦贝尔市文明行为促进条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益倡导的无偿和自愿条件。条文倡导无偿献血及自愿进行列举的捐献 -/
inductive DonationCategory where
  | blood
  | otherListedDonation

def donationEncouraged (category : DonationCategory) (unpaid voluntary : Bool) : Bool :=
  match category with
  | .blood => unpaid
  | .otherListedDonation => voluntary

theorem donationEncouraged_depends_on_category (unpaid voluntary : Bool) :
    donationEncouraged .blood unpaid voluntary = unpaid ∧
      donationEncouraged .otherListedDonation unpaid voluntary = voluntary := by
  exact ⟨rfl, rfl⟩

example : donationEncouraged .blood true true = true := by decide
example : donationEncouraged .otherListedDonation true false = false := by decide
```

</details>

### [呼伦贝尔市海拉尔国家森林公园樟子松保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773)

索引公布日 2023-08-07，施行日 2023-09-01。

> 第十四条　樟子松古树保护措施与文物保护单位的保护措施相关时，由市人民政府林业和草原主管部门与文物保护主管部门协商，共同制定保护措施。

[第 14 条 · 古树保护与文物保护衔接 · 查看 Lean 形式化](呼伦贝尔市海拉尔国家森林公园樟子松保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树保护与文物保护衔接。两类保护措施相关时，由市林草主管部门与文物保护主管部门协商并共同制定 -/
def protectionCoordinationSatisfied
    (related consulted jointlyAdopted : Bool) : Bool :=
  !related || (consulted && jointlyAdopted)

theorem jointMeasuresSatisfyCoordination :
    protectionCoordinationSatisfied true true true = true := by decide

example : protectionCoordinationSatisfied false false false = true := by decide
example : protectionCoordinationSatisfied true true false = false := by decide
example : protectionCoordinationSatisfied true false true = false := by decide
```

</details>

> 第二十条　违反本条例规定，擅自移动或者毁坏樟子松古树保护设施和标志的，由市人民政府林业和草原主管部门处恢复费用三倍的罚款。

[第 20 条 · 古树保护设施或标志的罚款 · 查看 Lean 形式化](呼伦贝尔市海拉尔国家森林公园樟子松保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树保护设施或标志的罚款。擅自移动或毁坏保护设施或标志的，罚款为恢复费用三倍，并保留第十九条规定的处罚优先适用规则 -/
def localFacilityFine (otherSpecificPenalty unauthorized moved damaged : Bool)
    (restorationCost : Nat) : Option Nat :=
  if !otherSpecificPenalty && unauthorized && (moved || damaged) then
    some (3 * restorationCost)
  else none

theorem unauthorizedDamageTriplesRestorationCost (cost : Nat) :
    localFacilityFine false true false true cost = some (3 * cost) := rfl

example : localFacilityFine false true true false 500 = some 1500 := by decide
example : localFacilityFine false false true false 500 = none := by decide
example : localFacilityFine true true false true 500 = none := by decide
```

</details>

### [呼伦贝尔市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2)

索引公布日 2025-08-08，施行日 2025-11-01。

> 第九条　电梯生产单位应当依法取得特种设备生产许可，电梯生产应当符合安全技术规范及相关标准的要求。

[第 9 条 · 生产单位许可与生产合规的分别核对 · 查看 Lean 形式化](呼伦贝尔市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产单位许可与生产合规的分别核对。以适用第九条的生产单位及其生产事项为前提，分别核对特种设备生产许可、安全技术规范及相关标准的外部核验结果。 -/
def productionRecords (licensed meetsNorms meetsStandards : Bool) : Bool :=
  licensed && meetsNorms && meetsStandards

theorem licenceAndConformity (norms standards : Bool) :
    productionRecords true norms standards = true ↔ norms = true ∧ standards = true := by
  simp [productionRecords]

example : productionRecords true true true = true := rfl
example : productionRecords false true true = false := rfl
example : productionRecords true false true = false := rfl
example : productionRecords true true false = false := rfl
```

</details>

> 第四十四条　本条例自2025年11月1日起施行。

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [呼伦贝尔市绿色矿山建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1)

索引公布日 2024-04-09，施行日 2024-07-01。

> 第三条　本条例所称矿山，是指固态、液态、气态矿产资源开采场所的总称。
> 绿色矿山是指在矿产资源开发全过程中，实施科学有序开采，对矿区及周边生态环境扰动控制在可控范围内，实现矿区环境生态化、开采方式科学化、生产工艺环保化、资源利用高效化、企业管理规范化和矿区社区和谐化的矿山。

[第 3 条 · 绿色矿山认定要素 · 查看 Lean 形式化](呼伦贝尔市绿色矿山建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色矿山认定要素。资源开发全过程须满足有序开采、生态扰动可控及六项成效 -/
def meetsGreenMineDefinition
    (isMine orderlyExtraction disturbanceControlled ecologicalSite scientificMethod
      cleanProcess efficientUse standardizedManagement harmoniousCommunity : Bool) : Bool :=
  isMine && orderlyExtraction && disturbanceControlled && ecologicalSite &&
    scientificMethod && cleanProcess && efficientUse && standardizedManagement &&
    harmoniousCommunity

theorem uncontrolledDisturbancePreventsGreenMine
    (isMine orderlyExtraction ecologicalSite scientificMethod cleanProcess
      efficientUse standardizedManagement harmoniousCommunity : Bool) :
    meetsGreenMineDefinition isMine orderlyExtraction false ecologicalSite scientificMethod
      cleanProcess efficientUse standardizedManagement harmoniousCommunity = false := by
  cases isMine <;> cases orderlyExtraction <;> rfl

example : meetsGreenMineDefinition true true true true true true true true true = true := by decide
example : meetsGreenMineDefinition true true true true true true true true false = false := by decide
```

</details>

> 第二十六条　矿区应当按照生产区、管理区、生活区和生态区进行功能分区，各功能分区应当布局合理、运行有序、管理规范。
> 矿区生产、生活、标牌等配套基础设施应当齐全、完善、整洁，设备、物资等材料应当管理规范。

[第 26 条 · 矿区功能分区 · 查看 Lean 形式化](呼伦贝尔市绿色矿山建设管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿区功能分区。矿区须有生产、管理、生活和生态分区，各区均须满足布局、运行及管理要求 -/
inductive MineZone where
  | production
  | management
  | living
  | ecological

structure ZoneConditions where
  rationalLayout : Bool
  orderlyOperation : Bool
  standardizedManagement : Bool

def zoneMeetsRequirements (conditions : Option ZoneConditions) : Bool :=
  match conditions with
  | none => false
  | some zone =>
    zone.rationalLayout && zone.orderlyOperation && zone.standardizedManagement

def functionalZoningCompliant (zones : MineZone → Option ZoneConditions) : Bool :=
  zoneMeetsRequirements (zones .production) && zoneMeetsRequirements (zones .management) &&
    zoneMeetsRequirements (zones .living) && zoneMeetsRequirements (zones .ecological)

theorem missingEcologicalZoneFails (zones : MineZone → Option ZoneConditions)
    (missing : zones .ecological = none) : functionalZoningCompliant zones = false := by
  simp [functionalZoningCompliant, missing, zoneMeetsRequirements]

example : functionalZoningCompliant (fun _ => some ⟨true, true, true⟩) = true := by decide
example : functionalZoningCompliant (fun
    | .ecological => none
    | _ => some ⟨true, true, true⟩) = false := by decide
```

</details>

### [呼伦贝尔市集中式饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第二十八条　市、旗（市、区）人民政府其他有关部门应当按照各自职责做好集中式饮用水水源保护和管理相关工作：
> （一）住房城乡建设主管部门负责本行政区域内城镇供水工作，负责供水设施建设以及监督管理；
> （二）自然资源主管部门将集中式饮用水水源保护和相关建设项目纳入国土空间规划和矿产资源总体规划，依法查处集中式饮用水水源保护区内违法用地和矿产勘查、开采行为；
> （三）农牧主管部门负责集中式饮用水水源保护区内种养殖业监督管理，指导农药、化肥使用、畜禽粪污等种养殖业废弃物的综合利用；
> （四）应急管理主管部门协调指导集中式饮用水水源各类突发事件的应急救援工作；
> （五）卫生健康主管部门负责集中式饮用水水质监测工作，并定期向社会公布出厂水和末梢水水质监测结果；
> （六）交通运输主管部门建设并维护穿越集中式饮用水水源保护区新建、改建、扩建道路和桥梁的防护以及应急设施；
> （七）公安机关加强对穿越集中式饮用水水源保护区危险化学品运输车辆的道路交通安全管理，依法查处故意损毁、盗窃集中式饮用水水源相关设施设备的行为。
> 上述主管部门应当履行法律、法规规定的集中式饮用水水源其他监督管理职责。

[第 28 条 · 第六项交通运输主管部门职责 · 查看 Lean 形式化](呼伦贝尔市集中式饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项交通运输主管部门职责。穿越水源保护区的新建、改建或扩建道路和桥梁须由交通运输主管部门建设并维护防护和应急设施 -/
inductive TransportProject where
  | road | bridge | other
  deriving DecidableEq

inductive TransportWork where
  | newConstruction | reconstruction | expansion | routineMaintenance
  deriving DecidableEq

def transportFacilitiesDuty (project : TransportProject) (work : TransportWork)
    (crossesProtectionZone : Bool) : Bool :=
  crossesProtectionZone &&
    (project == .road || project == .bridge) &&
    (work == .newConstruction || work == .reconstruction || work == .expansion)

theorem bridgeExpansionDutyRequiresCrossing (crossesProtectionZone : Bool) :
    transportFacilitiesDuty .bridge .expansion crossesProtectionZone = crossesProtectionZone := by
  cases crossesProtectionZone <;> rfl

example : transportFacilitiesDuty .road .reconstruction true = true := rfl
example : transportFacilitiesDuty .bridge .expansion false = false := rfl
example : transportFacilitiesDuty .road .routineMaintenance true = false := rfl
```

</details>

> 第三十条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 30 条 · 违法行为的处罚依据 · 查看 Lean 形式化](呼伦贝尔市集中式饮用水水源保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为的处罚依据。违反本条例且有关法律、法规已有具体处罚规定的，依已有规定 -/
def refersToExistingPenalty (violatesOrdinance specificPenaltyAlreadyProvided : Bool) : Bool :=
  violatesOrdinance && specificPenaltyAlreadyProvided

theorem specificPenaltyRequiredForReferral (specificPenaltyAlreadyProvided : Bool) :
    refersToExistingPenalty true specificPenaltyAlreadyProvided = true ↔
      specificPenaltyAlreadyProvided = true := by
  cases specificPenaltyAlreadyProvided <;> decide

example : refersToExistingPenalty true true = true := rfl
example : refersToExistingPenalty true false = false := rfl
example : refersToExistingPenalty false true = false := rfl
```

</details>

### [呼伦贝尔市非物质文化遗产代表性传承人保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8)

索引公布日 2021-11-26，施行日 2022-01-01。

> 第三条　非物质文化遗产代表性传承人的保护管理工作，坚持党委领导、政府负责、部门协同、社会参与、保护为主、传承发展的原则。

[第 3 条 · 第三条保护管理工作的原则 · 查看 Lean 形式化](呼伦贝尔市非物质文化遗产代表性传承人保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条保护管理工作的原则。用六项条件共同描述对工作原则的满足。 -/
def followsManagementPrinciples (partyLeadership governmentResponsibility
    departmentCoordination publicParticipation protectionPriority transmissionDevelopment : Bool) :
    Bool :=
  partyLeadership && governmentResponsibility && departmentCoordination &&
    publicParticipation && protectionPriority && transmissionDevelopment

theorem coordinationRequired (leadership responsibility participation priority development : Bool) :
    followsManagementPrinciples leadership responsibility false participation priority development =
      false := by
  simp [followsManagementPrinciples]

example : followsManagementPrinciples true true true true true true = true := by decide
example : followsManagementPrinciples true true true false true true = false := by decide
```

</details>

> 第二十四条　因身体健康状况等客观原因丧失传承、传播实践能力，本人提出申请终止传承活动的，经市、旗（市、区）人民政府文化主管部门核实后，保留其市级、旗（市、区）级非物质文化遗产代表性传承人称号，传习补助经费自核实年度次年起终止支付。

[第 24 条 · 第二十四条终止传承活动后的称号及补助 · 查看 Lean 形式化](呼伦贝尔市非物质文化遗产代表性传承人保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条终止传承活动后的称号及补助。客观原因导致丧失传承、传播实践能力、本人申请和主管部门核实均满足时，保留称号并于核实次年起停付补助。 -/
def retainsTitle (lostCapacity applied verified : Bool) : Bool :=
  lostCapacity && applied && verified

def subsidyStops (lostCapacity applied verified : Bool) (verificationYear year : Nat) : Bool :=
  retainsTitle lostCapacity applied verified && decide (verificationYear + 1 ≤ year)

theorem stopsFromFollowingYear (verificationYear year : Nat)
    (h : verificationYear + 1 ≤ year) :
    subsidyStops true true true verificationYear year = true := by
  simp [subsidyStops, retainsTitle, h]

example : subsidyStops true true true 2025 2026 = true := by decide
example : subsidyStops true true true 2025 2025 = false := by decide
example : subsidyStops true false true 2025 2026 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [内蒙古大兴安岭汗马国家级自然保护区条例](原文/内蒙古大兴安岭汗马国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](内蒙古大兴安岭汗马国家级自然保护区条例.lean#L65) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [13](内蒙古大兴安岭汗马国家级自然保护区条例.lean#L11) · [第 14 条 · 及时办理](条文补录1201.lean#L13) · [15](内蒙古大兴安岭汗马国家级自然保护区条例.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 罚款区间](条文补录001.lean#L14) · [第 18 条 · 罚款区间](数值规则.lean#L11) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 21 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 22 条 · 何时开始施行](条文补录14201.lean#L14) |
| [呼伦贝尔市乡村人居环境建设管理条例](原文/呼伦贝尔市乡村人居环境建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列三项任务](条文补录1101.lean#L13) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 11 条 · 编制文件](条文补录1601.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [15](呼伦贝尔市乡村人居环境建设管理条例.lean#L54) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L14) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 分句条件义务](条文补录601.lean#L27) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L42) · [第 26 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 27 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 29 条 · 加强工作](条文补录1701.lean#L12) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [31](呼伦贝尔市乡村人居环境建设管理条例.lean#L11) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 35 条 · 分项义务](条文补录301.lean#L40) · [36](呼伦贝尔市乡村人居环境建设管理条例.lean#L70) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 38 条 · 并列行为核对](条文补录2301.lean#L12) · [第 39 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 40 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 41 条 · 逐项禁令核对](条文补录4301.lean#L44) · [42](呼伦贝尔市乡村人居环境建设管理条例.lean#L28) · [第 43 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 45 条 · 推进职责核对](条文补录2801.lean#L26) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 47 条 · 鼓励职责核对](条文补录2801.lean#L39) · [第 48 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 50 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 51 条 · 组织职责核对](条文补录2801.lean#L65) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 53 条 · 并列三项任务](条文补录1101.lean#L26) · [第 54 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 55 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 57 条 · 组织开展活动](条文补录1701.lean#L25) · [第 58 条 · 办理程度核对](条文补录2501.lean#L13) · [第 59 条 · 并列行为核对](条文补录2301.lean#L26) · [第 60 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 61 条 · 鼓励事项](条文补录1501.lean#L12) · [第 62 条 · 明示途径核对](条文补录2701.lean#L51) · [第 63 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 64 条 · 鼓励事项](条文补录1501.lean#L26) · [第 65 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 66 条 · 罚款区间](条文补录001.lean#L34) · [第 67 条 · 罚款区间](数值规则.lean#L25) · [第 68 条 · 罚款区间](条文补录001.lean#L51) · [第 69 条 · 罚款区间](条文补录001.lean#L64) · [第 70 条 · 罚款区间](条文补录001.lean#L77) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 72 条 · 何时开始施行](条文补录001.lean#L90) |
| [呼伦贝尔市人民代表大会及其常务委员会立法条例](原文/呼伦贝尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L12) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 义务](行为规范001.lean#L53) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L78) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 派员职责核对](条文补录2801.lean#L91) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](呼伦贝尔市人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 47 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 48 条 · 日数余量](条文补录001.lean#L103) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 50 条 · 明示记载内容核对](条文补录3001.lean#L12) · [51](呼伦贝尔市人民代表大会及其常务委员会立法条例.lean#L43) · [第 52 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 过半数](条文补录101.lean#L42) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 57 条 · 并列行为核对](条文补录2301.lean#L40) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 60 条 · 义务](行为规范001.lean#L57) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 63 条 · 条件义务](条文补录401.lean#L41) · [第 64 条 · 报告报送要求](条文补录2401.lean#L24) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 68 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 69 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 70 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 71 条 · 何时开始施行](条文补录14201.lean#L28) |
| [呼伦贝尔市历史建筑保护条例](原文/呼伦贝尔市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L60) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [14](呼伦贝尔市历史建筑保护条例.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L117) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 17 条 · 日数余量](条文补录001.lean#L131) · [第 18 条 · 期限余量](数值规则.lean#L38) · [19](呼伦贝尔市历史建筑保护条例.lean#L34) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 明确事项核对](条文补录3001.lean#L25) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 并列公开核对](条文补录2301.lean#L54) · [第 28 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 禁止行为](条文补录001.lean#L145) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L164) · [第 35 条 · 罚款区间](条文补录001.lean#L177) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 37 条 · 何时开始施行](条文补录001.lean#L190) |
| [呼伦贝尔市城市养犬管理条例](原文/呼伦贝尔市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 协助职责核对](条文补录2801.lean#L104) · [第 7 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 8 条 · 分项义务](条文补录301.lean#L77) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L203) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 16 条 · 期限余量](数值规则.lean#L51) · [17](呼伦贝尔市城市养犬管理条例.lean#L41) · [第 18 条 · 分项义务](条文补录301.lean#L98) · [19](呼伦贝尔市城市养犬管理条例.lean#L11) · [第 20 条 · 立即办理](条文补录1201.lean#L39) · [第 21 条 · 立即办理](条文补录1201.lean#L52) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 23 条 · 日数余量](条文补录001.lean#L218) · [第 24 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [25](呼伦贝尔市城市养犬管理条例.lean#L58) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 罚款区间](条文补录001.lean#L234) · [第 28 条 · 罚款区间](条文补录001.lean#L247) · [第 29 条 · 罚款区间](条文补录001.lean#L263) · [第 30 条 · 罚款区间](条文补录001.lean#L276) · [第 31 条 · 任一情形](条文补录001.lean#L295) · [第 32 条 · 罚款区间](条文补录001.lean#L310) · [第 33 条 · 罚款区间](条文补录001.lean#L323) · [第 34 条 · 罚款区间](条文补录001.lean#L339) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 37 条 · 何时开始施行](条文补录14201.lean#L42) |
| [呼伦贝尔市城市市容和环境卫生管理条例](原文/呼伦贝尔市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L39) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 并列两项任务](条文补录1101.lean#L52) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 办理管理主体](条文补录2201.lean#L25) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L64) · [第 13 条 · 标准规范核对](条文补录1401.lean#L26) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 15 条 · 周期办理](条文补录1201.lean#L65) · [第 16 条 · 清单禁止适用](条文补录2001.lean#L41) · [17](呼伦贝尔市城市市容和环境卫生管理条例.lean#L11) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 19 条 · 标准规范核对](条文补录1401.lean#L39) · [第 20 条 · 周期办理](条文补录1201.lean#L78) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 并列行为核对](条文补录2301.lean#L68) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 24 条 · 并列行为核对](条文补录2301.lean#L82) · [第 25 条 · 清单义务适用](条文补录2001.lean#L55) · [第 26 条 · 义务](行为规范001.lean#L68) · [第 27 条 · 禁止](行为规范001.lean#L72) · [第 28 条 · 义务](行为规范001.lean#L76) · [第 29 条 · 义务](行为规范001.lean#L80) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [33](呼伦贝尔市城市市容和环境卫生管理条例.lean#L34) · [第 34 条 · 义务](行为规范001.lean#L84) · [第 35 条 · 直接负责事项](条文补录801.lean#L56) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 39 条 · 条件义务](条文补录401.lean#L67) · [第 40 条 · 义务](行为规范001.lean#L88) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 42 条 · 罚款区间](数值规则.lean#L66) · [第 43 条 · 任一情形](条文补录001.lean#L352) · [第 44 条 · 罚款区间](条文补录001.lean#L367) · [第 45 条 · 罚款区间](条文补录001.lean#L385) · [第 46 条 · 罚款区间](条文补录001.lean#L398) · [第 47 条 · 任一情形](条文补录001.lean#L411) · [第 48 条 · 罚款区间](条文补录001.lean#L430) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 50 条 · 何时开始施行](条文补录14201.lean#L56) |
| [呼伦贝尔市城镇绿化条例](原文/呼伦贝尔市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L12) · [第 8 条 · 会同办理](条文补录1201.lean#L91) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 并列行为核对](条文补录2301.lean#L110) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 义务](行为规范001.lean#L95) · [第 14 条 · 义务](行为规范001.lean#L99) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [16](呼伦贝尔市城镇绿化条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L103) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 并列四项任务](条文补录1101.lean#L65) · [第 20 条 · 阶段禁止](条文补录501.lean#L41) · [第 21 条 · 禁止](行为规范001.lean#L107) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [23](呼伦贝尔市城镇绿化条例.lean#L30) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 25 条 · 并列公开核对](条文补录2301.lean#L124) · [第 26 条 · 禁止](行为规范001.lean#L111) · [第 27 条 · 禁止](行为规范001.lean#L115) · [第 28 条 · 禁止](行为规范001.lean#L119) · [第 29 条 · 期限余量](数值规则.lean#L79) · [第 30 条 · 条件许可行为](条文补录901.lean#L12) · [第 31 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 32 条 · 禁止行为](条文补录001.lean#L448) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 34 条 · 倍数罚款](条文补录101.lean#L55) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 37 条 · 何时开始施行](条文补录14201.lean#L70) |
| [呼伦贝尔市大气污染防治条例](原文/呼伦贝尔市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L118) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 主体权利行使](条文补录901.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L126) · [第 8 条 · 并列行为核对](条文补录2301.lean#L138) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [11](呼伦贝尔市大气污染防治条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L134) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L130) · [第 15 条 · 制定文件](条文补录1601.lean#L77) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 20 条 · 职责分工事项](条文补录801.lean#L86) · [第 21 条 · 并列四项任务](条文补录1101.lean#L78) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 25 条 · 期限余量](数值规则.lean#L92) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L138) · [29](呼伦贝尔市大气污染防治条例.lean#L37) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 31 条 · 明示途径核对](条文补录2701.lean#L129) · [第 32 条 · 义务](行为规范001.lean#L142) · [第 33 条 · 义务](行为规范001.lean#L146) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 39 条 · 何时开始施行](条文补录14201.lean#L84) |
| [呼伦贝尔市文明祭祀条例](原文/呼伦贝尔市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d) | 18 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 8 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 9 条 · 义务](行为规范001.lean#L153) · [10](呼伦贝尔市文明祭祀条例.lean#L11) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 13 条 · 分项禁止](条文补录301.lean#L152) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 16 条 · 罚款上限](条文补录101.lean#L72) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 18 条 · 何时开始施行](条文补录001.lean#L472) |
| [呼伦贝尔市文明行为促进条例](原文/呼伦贝尔市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L104) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 12 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L30) · [13](呼伦贝尔市文明行为促进条例.lean#L11) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 17 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [20](呼伦贝尔市文明行为促进条例.lean#L35) · [第 21 条 · 鼓励事项](条文补录1501.lean#L68) · [第 22 条 · 鼓励事项](条文补录1501.lean#L82) · [第 23 条 · 鼓励事项](条文补录1501.lean#L96) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [25](呼伦贝尔市文明行为促进条例.lean#L78) · [第 26 条 · 并列两项任务](条文补录1101.lean#L117) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 32 条 · 并列三项任务](条文补录1101.lean#L130) · [第 33 条 · 并列行为核对](条文补录2301.lean#L152) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 35 条 · 义务](行为规范001.lean#L20) · [第 36 条 · 义务](行为规范001.lean#L24) · [第 37 条 · 加强工作](条文补录1701.lean#L77) · [第 38 条 · 并列五项任务](条文补录1101.lean#L143) · [第 39 条 · 并列三项任务](条文补录1101.lean#L156) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 42 条 · 权利和权利分句分别核对](条文补录10301.lean#L12) · [第 43 条 · 何时开始施行](条文补录14201.lean#L98) |
| [呼伦贝尔市海拉尔国家森林公园樟子松保护条例](原文/呼伦贝尔市海拉尔国家森林公园樟子松保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L160) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L164) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 10 条 · 同句分段核对义务与禁止](条文补录15001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L168) · [第 12 条 · 数量下限](条文补录101.lean#L83) · [第 13 条 · 义务](行为规范001.lean#L172) · [14](呼伦贝尔市海拉尔国家森林公园樟子松保护条例.lean#L11) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 16 条 · 列举情形之一](条文补录301.lean#L170) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 18 条 · 禁止行为](条文补录001.lean#L485) · [第 19 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [20](呼伦贝尔市海拉尔国家森林公园樟子松保护条例.lean#L27) · [第 21 条 · 罚款区间](数值规则.lean#L106) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 23 条 · 何时开始施行](条文补录001.lean#L506) |
| [呼伦贝尔市电梯安全管理条例](原文/呼伦贝尔市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 并列五项任务](条文补录1101.lean#L169) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L179) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [9](呼伦贝尔市电梯安全管理条例.lean#L11) · [第 10 条 · 标准规范核对](条文补录1401.lean#L52) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 13 条 · 日数余量](条文补录001.lean#L519) · [第 14 条 · 义务](行为规范001.lean#L183) · [第 15 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 16 条 · 日数余量](条文补录001.lean#L533) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 分项禁止](条文补录301.lean#L189) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 20 条 · 规定要求核对](条文补录1401.lean#L65) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 22 条 · 日数余量](条文补录001.lean#L559) · [第 23 条 · 数量下限](条文补录101.lean#L94) · [第 24 条 · 列举情形之一](条文补录301.lean#L215) · [第 25 条 · 数量下限](条文补录101.lean#L117) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 27 条 · 日数余量](条文补录001.lean#L573) · [第 28 条 · 工作日数余量](条文补录001.lean#L587) · [第 29 条 · 逐年办理](条文补录1201.lean#L143) · [第 30 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 32 条 · 职责分工事项](条文补录801.lean#L131) · [第 33 条 · 办理程度核对](条文补录2501.lean#L65) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 35 条 · 并列义务](条文补录401.lean#L93) · [第 36 条 · 及时办理](条文补录1201.lean#L156) · [第 37 条 · 数量上限](条文补录101.lean#L132) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 40 条 · 罚款区间](条文补录001.lean#L601) · [第 41 条 · 罚款区间](条文补录001.lean#L614) · [第 42 条 · 罚款区间](条文补录001.lean#L627) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L117) · [44](施行日期.lean#L1) |
| [呼伦贝尔市绿色矿山建设管理条例](原文/呼伦贝尔市绿色矿山建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L235) · [3](呼伦贝尔市绿色矿山建设管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 标准规范核对](条文补录1401.lean#L78) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 职责分工事项](条文补录801.lean#L146) · [第 9 条 · 加强工作](条文补录1701.lean#L90) · [第 10 条 · 并列两项任务](条文补录1101.lean#L182) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 13 条 · 义务](行为规范001.lean#L190) · [第 14 条 · 义务](行为规范001.lean#L194) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 16 条 · 义务](行为规范001.lean#L198) · [第 17 条 · 义务](行为规范001.lean#L202) · [第 18 条 · 义务](行为规范001.lean#L206) · [第 19 条 · 义务](行为规范001.lean#L210) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 21 条 · 义务](行为规范001.lean#L214) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 24 条 · 义务](行为规范001.lean#L218) · [第 25 条 · 义务](行为规范001.lean#L222) · [26](呼伦贝尔市绿色矿山建设管理条例.lean#L34) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 28 条 · 义务](行为规范001.lean#L226) · [第 29 条 · 义务](行为规范001.lean#L230) · [第 30 条 · 义务](行为规范001.lean#L234) · [第 31 条 · 义务](行为规范001.lean#L238) · [第 32 条 · 编制文件](条文补录1601.lean#L155) · [第 33 条 · 并列义务](条文补录401.lean#L106) · [第 34 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 35 条 · 分项义务](条文补录301.lean#L251) · [第 36 条 · 加强工作](条文补录1701.lean#L103) · [第 37 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 39 条 · 罚款区间](数值规则.lean#L121) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 41 条 · 何时开始施行](条文补录001.lean#L640) |
| [呼伦贝尔市集中式饮用水水源保护条例](原文/呼伦贝尔市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L274) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L245) · [第 7 条 · 组织开展活动](条文补录1701.lean#L116) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 制定编制主体](条文补录2201.lean#L38) · [第 12 条 · 加强工作](条文补录1701.lean#L129) · [第 13 条 · 禁止行为](条文补录001.lean#L653) · [第 14 条 · 分项禁止](条文补录301.lean#L291) · [第 15 条 · 分项禁止](条文补录301.lean#L313) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 分项义务](条文补录301.lean#L332) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 20 条 · 立即办理](条文补录1201.lean#L182) · [第 21 条 · 并列两项任务](条文补录1101.lean#L195) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 23 条 · 清单义务适用](条文补录2001.lean#L83) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 26 条 · 分项义务](条文补录301.lean#L349) · [第 27 条 · 分项义务](条文补录301.lean#L368) · [28](呼伦贝尔市集中式饮用水水源保护条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L249) · [30](呼伦贝尔市集中式饮用水水源保护条例.lean#L46) · [第 31 条 · 罚款区间](条文补录001.lean#L671) · [第 32 条 · 罚款区间](数值规则.lean#L134) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 34 条 · 何时开始施行](条文补录14201.lean#L112) |
| [呼伦贝尔市非物质文化遗产代表性传承人保护管理条例](原文/呼伦贝尔市非物质文化遗产代表性传承人保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L386) · [3](呼伦贝尔市非物质文化遗产代表性传承人保护管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 7 条 · 并列原则核对](条文补录1401.lean#L91) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 10 条 · 分项义务](条文补录301.lean#L403) · [第 11 条 · 分项义务](条文补录301.lean#L424) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 组织活动](条文补录1701.lean#L142) · [第 14 条 · 期限余量](数值规则.lean#L147) · [第 15 条 · 并列义务](条文补录401.lean#L119) · [第 16 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 17 条 · 分项义务](条文补录301.lean#L448) · [第 18 条 · 义务与禁止](条文补录601.lean#L157) · [第 19 条 · 鼓励支持职责核对](条文补录2801.lean#L143) · [第 20 条 · 实际情况和需要核对](条文补录7401.lean#L71) · [第 21 条 · 支持职责核对](条文补录2801.lean#L156) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 23 条 · 逐年办理](条文补录1201.lean#L208) · [24](呼伦贝尔市非物质文化遗产代表性传承人保护管理条例.lean#L30) · [第 25 条 · 任一情形](条文补录001.lean#L685) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 何时开始施行](条文补录14201.lean#L126) |
