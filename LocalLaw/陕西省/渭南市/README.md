# 渭南市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 576 / 576 个可计条号，其中 561 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [渭南市全民健身促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4)

索引公布日 2024-09-29，施行日 2024-11-01。

> 第三条　全民健身坚持以人民为中心，遵循政府主导、部门协同、全民参与、共建共享、融合发展、科学文明的原则。

[第 3 条 · 全民健身工作 · 查看 Lean 形式化](渭南市全民健身促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民健身工作。政府主导、部门协同及全民参与均为条例列举的原则。 -/
def governancePrinciples (governmentLed coordination publicParticipation : Bool) : Bool :=
  governmentLed && coordination && publicParticipation

theorem publicParticipationRequired (governmentLed coordination : Bool) :
    governancePrinciples governmentLed coordination false = false := by
  cases governmentLed <;> cases coordination <;> decide

example : governancePrinciples true true true = true := by decide
example : governancePrinciples true true false = false := by decide
```

</details>

> 第十四条　事业单位和国有企业带头开放可用于健身的空间，做到能开尽开。

[第 14 条 · 事业单位和国有企业的健身空间 · 查看 Lean 形式化](渭南市全民健身促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事业单位和国有企业的健身空间。在空间可用于健身且具备开放条件时承担率先开放义务。 -/
def openingDuty (publicInstitution stateEnterprise fitnessUsable canOpen : Bool) : Bool :=
  (publicInstitution || stateEnterprise) && fitnessUsable && canOpen

theorem eligibleStateEnterpriseOpens (publicInstitution : Bool) :
    openingDuty publicInstitution true true true = true := by
  cases publicInstitution <;> decide

example : openingDuty true false true true = true := by decide
example : openingDuty false true true false = false := by decide
```

</details>

### [渭南市北部山区生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9)

索引公布日 2023-12-04，施行日 2024-05-01。

> 第三条　北部山区生态环境保护遵循保护优先、节约优先、自然恢复为主的方针，坚持统筹规划、科学利用、综合治理、严格监管、公众参与、损害担责的原则。

[第 3 条 · 北部山区生态环境保护 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北部山区生态环境保护。将保护优先、节约优先、自然恢复为主作为并行要求。 -/
def protectionPolicy (protectionFirst conservationFirst naturalRecoveryPrimary : Bool) : Bool :=
  protectionFirst && conservationFirst && naturalRecoveryPrimary

theorem naturalRecoveryIsPrimary (protectionFirst conservationFirst : Bool) :
    protectionPolicy protectionFirst conservationFirst false = false := by
  cases protectionFirst <;> cases conservationFirst <;> decide

example : protectionPolicy true true true = true := by decide
example : protectionPolicy true false true = false := by decide
```

</details>

> 第六条　市、县（市）人民政府发展改革、民族宗教、公安、民政、财政、自然资源、生态环境、住房城乡建设、交通运输、水务、农业农村、文化旅游、应急管理、市场监督管理、林业、行政审批、气象等行政主管部门，依法履行各自职责，共同做好北部山区生态环境保护工作。
> 北部山区范围内的自然保护区、森林公园、野生植物原生境保护区（点）、野生动物重要栖息地以及饮用水水源保护区、国有林场、文物保护单位等的管理机构，按照其职责做好管理范围内的生态环境保护工作。

[第 6 条 · 主管部门及保护对象管理机构 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门及保护对象管理机构。市、县（市）主管部门按各自法定职责承担工作，管理机构按职责及管理范围承担工作。 -/
def environmentalDuty (competentDepartment managementBody assignedDuty withinManagedArea : Bool) :
    Bool :=
  assignedDuty && (competentDepartment || (managementBody && withinManagedArea))

theorem managementScopeLimitsDuty (assignedDuty : Bool) :
    environmentalDuty false true assignedDuty false = false := by
  cases assignedDuty <;> decide

example : environmentalDuty false true true true = true := by decide
example : environmentalDuty true false false true = false := by decide
```

</details>

> 第十六条　北部山区范围下列区域，除核心保护区、国土空间规划确定的城镇开发边界范围外，应当划为重点保护区：
> （一）自然保护区的一般控制区，饮用水水源二级保护区；
> （二）国家级和省级森林公园、湿地公园等自然公园的重要功能区，水利风景区；
> （三）水产种质资源保护区、野生植物原生境保护区（点）、野生动物重要栖息地，国有天然林分布区，生态公益林，重要湿地，重要的大中型水库、天然湖泊；
> （四）全国重点文物保护单位、省级文物保护单位。

[第 16 条 · 北部山区重点保护区划定 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北部山区重点保护区划定。法定列举区域应划为重点保护区，但核心保护区和规划城镇开发边界范围除外。 -/
def mustClassifyKey (inNorthernMountains listed core urbanBoundary : Bool) : Bool :=
  inNorthernMountains && listed && !core && !urbanBoundary

theorem coreExcludesKeyClassification (inNorthernMountains listed urbanBoundary : Bool) :
    mustClassifyKey inNorthernMountains listed true urbanBoundary = false := by
  cases inNorthernMountains <;> cases listed <;> cases urbanBoundary <;> decide

example : mustClassifyKey true true false false = true := by decide
example : mustClassifyKey true true false true = false := by decide
```

</details>

> 第十七条　北部山区范围内除核心保护区、重点保护区以外的区域，为一般保护区。

[第 17 条 · 北部山区一般保护区划定 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北部山区一般保护区划定。北部山区内剔除核心保护区及重点保护区后的区域划为一般保护区。 -/
def generalZone (inNorthernMountains core key : Bool) : Bool :=
  inNorthernMountains && !core && !key

theorem remainingMountainAreaIsGeneral :
    generalZone true false false = true := by decide

example : generalZone true true false = false := by decide
example : generalZone false false false = false := by decide
```

</details>

> 第十八条　核心保护区内，实施生态功能全方位保护，除法律、法规另有规定外，不得进行与生态保护、科学研究无关的活动。

[第 18 条 · 核心保护区活动限制 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区活动限制。与生态保护和科学研究均无关的活动原则上禁止，法律法规另有规定除外。 -/
def prohibitedCoreActivity (core ecologicalProtection scientificResearch statutoryException : Bool) :
    Bool :=
  core && !ecologicalProtection && !scientificResearch && !statutoryException

theorem unrelatedCoreActivityProhibited :
    prohibitedCoreActivity true false false false = true := by decide

example : prohibitedCoreActivity true false true false = false := by decide
example : prohibitedCoreActivity true false false true = false := by decide
```

</details>

> 第十九条　重点保护区内，应当以植被、水资源和生物多样性保护为主，除法律、法规另有规定外，不得进行与其保护功能不相符的开发建设活动。

[第 19 条 · 重点保护区开发建设限制 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区开发建设限制。与保护功能不相符的开发建设活动原则上禁止，法律法规另有规定除外。 -/
def prohibitedKeyDevelopment (key development compatible statutoryException : Bool) : Bool :=
  key && development && !compatible && !statutoryException

theorem exceptionRemovesKeyZoneBan (key development compatible : Bool) :
    prohibitedKeyDevelopment key development compatible true = false := by
  cases key <;> cases development <;> cases compatible <;> decide

example : prohibitedKeyDevelopment true true false false = true := by decide
example : prohibitedKeyDevelopment true true true false = false := by decide
```

</details>

> 第二十八条　农业农村、林业主管部门应当加强对北部山区范围内动物疫病疫情和有害生物、植物病虫害的调查、监测、预报、通报，及时提出防治方案。
> 发生动物疫病疫情、植物病虫害，市、县（市）人民政府及其农业农村、林业主管部门和有关单位、个人，应当按照有关规定采取综合治理措施，及时除治。

[第 28 条 · 主管部门的监测信息程序 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门的监测信息程序。农业农村、林业主管部门承担北部山区内条例所列事项的调查、监测、预报和通报职责。 -/
def monitoringDuty (agricultureDepartment forestryDepartment inNorthernMountains listedMatter : Bool) :
    Bool :=
  (agricultureDepartment || forestryDepartment) && inNorthernMountains && listedMatter

theorem forestryHasMonitoringDuty (agricultureDepartment : Bool) :
    monitoringDuty agricultureDepartment true true true = true := by
  cases agricultureDepartment <;> decide

example : monitoringDuty true false true true = true := by decide
example : monitoringDuty false true false true = false := by decide
```

</details>

> 第四十八条　山体修复治理应当与建设项目主体建设同步规划、同步设计、同步实施、同步验收，未验收或者验收不合格的，相关部门不得办理建设项目竣工验收备案手续。

[第 48 条 · 山体修复治理验收与竣工备案 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 山体修复治理验收与竣工备案。修复治理未验收或者验收不合格时，相关部门不得办理建设项目竣工验收备案。 -/
def restorationBlocksFiling (inspected passed : Bool) : Bool :=
  !(inspected && passed)

theorem missingAcceptanceBlocksFiling (passed : Bool) :
    restorationBlocksFiling false passed = true := by
  cases passed <;> decide

example : restorationBlocksFiling true false = true := by decide
example : restorationBlocksFiling true true = false := by decide
```

</details>

> 第六十一条　依照本条例第五十六条、第五十八条、第五十九条规定，对单位作出一百万元以上、对个人作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
> 依照本条例其他规定对单位作出五万元以上、对个人作出三万元以上的罚款处罚决定前，应当告知当事人有要求举行听证的权利。

[第 61 条 · 罚款处罚前的听证权告知 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款处罚前的听证权告知。依五十六、五十八、五十九条处罚采用单位一百万元、个人十万元的含本数门槛，依据本条例其他规定分别采用五万元、三万元。 -/
def hearingNotice (usesSpecifiedArticles organization : Bool) (yuan : Nat) : Bool :=
  let threshold :=
    if usesSpecifiedArticles then
      if organization then 1000000 else 100000
    else
      if organization then 50000 else 30000
  decide (threshold ≤ yuan)

theorem individualOtherThresholdIncluded :
    hearingNotice false false 30000 = true := by decide

example : hearingNotice true true 1000000 = true := by decide
example : hearingNotice true false 99999 = false := by decide
example : hearingNotice false true 49999 = false := by decide
example : hearingNotice false false 29999 = false := by decide
```

</details>

> 第六十二条　违反本条例规定，造成北部山区生态环境损害的单位或者个人，应当依法承担生态环境损害赔偿责任。
> 行为人因同一生态环境损害行为违反法律、法规规定，需要承担行政责任或者刑事责任的，不影响其依法承担生态损害赔偿责任。

[第 62 条 · 北部山区生态环境损害赔偿 · 查看 Lean 形式化](渭南市北部山区生态环境保护条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北部山区生态环境损害赔偿。违法造成生态环境损害的单位或个人依法负赔偿责任，同行为的行政或刑事责任不解除赔偿。 -/
def compensationDuty (organization individual violation environmentalDamage : Bool) : Bool :=
  (organization || individual) && violation && environmentalDamage

theorem otherLiabilityPreservesCompensation (organization individual : Bool)
    (_administrativeOrCriminalLiability : Bool) (covered : (organization || individual) = true) :
    compensationDuty organization individual true true = true := by
  simp only [compensationDuty, covered, Bool.true_and]

example : compensationDuty true false true true = true := by decide
example : compensationDuty false true true false = false := by decide
```

</details>

### [渭南市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3)

按索引 2024-03-27 公布版本，2024-03-27 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](渭南市地方立法条例.lean#L13)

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

### [渭南市城海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f)

索引公布日 2023-11-06，施行日 2023-12-01。

> 第二条　本市行政区域内海绵城市规划、建设、维护、管理等活动适用于本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](渭南市城海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内的海绵城市规划、建设、维护、管理等活动纳入适用范围。 -/
def spongeCityOrdinanceApplies (insideCity spongeCityActivity : Bool) : Bool := insideCity && spongeCityActivity

theorem spongeCityOrdinanceAppliesRule (spongeCityActivity : Bool) : spongeCityOrdinanceApplies true spongeCityActivity = spongeCityActivity := rfl

example : spongeCityOrdinanceApplies true true = true := rfl
example : spongeCityOrdinanceApplies false true = false := rfl
```

</details>

> 第二十九条　本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，以及建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
> （一）绿色屋顶、透水铺装、下沉式绿地、雨水花园、生物滞留池、渗透塘、渗井等滞蓄渗透设施；
> （二）湿塘、蓄水池、雨水罐等集蓄利用设施；
> （三）调节塘、调节池等调节设施；
> （四）植草沟、渗管、渗渠等转输设施；
> （五）植被缓冲带、人工土壤渗滤、雨水湿地、初期雨水弃流等净化设施；
> （六）具有控制城市雨水径流功能的其他设施。

[第 29 条 · 海绵城市设施的功能与方式 · 查看 Lean 形式化](渭南市城海绵城市建设管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施的功能与方式。本条例所称海绵城市设施采用自然生态系统或人工模拟自然生态系统控制城市雨水径流。 -/
def qualifiesAsRunoffFacility (usesEcologicalSystem controlsUrbanRunoff : Bool) : Bool := usesEcologicalSystem && controlsUrbanRunoff

theorem qualifiesAsRunoffFacilityRule (usesEcologicalSystem : Bool) : qualifiesAsRunoffFacility usesEcologicalSystem true = usesEcologicalSystem := by cases usesEcologicalSystem <;> rfl

example : qualifiesAsRunoffFacility true true = true := rfl
example : qualifiesAsRunoffFacility true false = false := rfl
```

</details>

### [渭南市城镇居民二次供水条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df)

索引公布日 2023-01-03，施行日 2023-01-01。

> 第二条　本条例所称城镇居民二次供水（以下简称二次供水），是指通过二次供水设施将城镇公共供水进行存储、加压后，提供给居民家庭使用的供水方式。
> 本条例所称二次供水设施，是指为二次供水设置的泵房、水池（箱）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。

[第 2 条 · 城镇居民二次供水定义 · 查看 Lean 形式化](渭南市城镇居民二次供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇居民二次供水定义。城镇公共供水经二次供水设施存储、加压后供居民家庭使用，属于二次供水。 -/
def residentialSecondarySupply (publicSupply storedThroughFacility pressurizedThroughFacility householdUse : Bool) : Bool := publicSupply && storedThroughFacility && pressurizedThroughFacility && householdUse

theorem residentialSecondarySupplyRule (householdUse : Bool) : residentialSecondarySupply true true true householdUse = householdUse := rfl

example : residentialSecondarySupply true true true true = true := rfl
example : residentialSecondarySupply true true false true = false := rfl
```

</details>

> 第八条　供水行政主管部门推行二次供水信息化平台建设，加强对二次供水设施集中监控、统一调度。

[第 8 条 · 信息化平台推行主体 · 查看 Lean 形式化](渭南市城镇居民二次供水条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息化平台推行主体。供水行政主管部门推行二次供水信息化平台建设。 -/
inductive PlatformActor where
  | waterSupplyAuthority
  | residentialHousehold

def chargedWithPromotingPlatform : PlatformActor → Bool
  | .waterSupplyAuthority => true
  | .residentialHousehold => false

theorem waterAuthorityPromotesPlatform :
    chargedWithPromotingPlatform .waterSupplyAuthority = true := rfl

example : chargedWithPromotingPlatform .waterSupplyAuthority = true := rfl
example : chargedWithPromotingPlatform .residentialHousehold = false := rfl
```

</details>

> 第十一条　二次供水设施的设计、施工，应当执行国家和省、市有关规范和标准，并符合下列要求：
> （一）水表出户、一户一表、计量到户；
> （二）储水设施的容积、加压设施、管道口径符合与城镇公共供水管网连接的条件和要求；
> （三）储水设施应当独立设置，生活用水、消防用水不得合用储水设施；
> （四）储水设施应当密封，防鼠、防尘、防渗漏、耐腐蚀；
> （五）涉水材料应当符合国家和省相关质量标准和饮用水卫生标准，不得使用国家和省明令禁止或者淘汰的管材、配件、设备以及其他非环保储水设施；
> （六）储水设施和泵房周围2米范围内不得有污水管线，10米范围内不得设置化粪池、渗水井和其他有污染的设施，不得堆放有毒、有害、易腐蚀物质；
> （七）二次供水设施周边应当设置入侵报警、远程监控等必要的安防设施；
> （八）法律、法规规定的其他要求。

[第 11 条 · 居民水表配置 · 查看 Lean 形式化](渭南市城镇居民二次供水条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民水表配置。水表出户，每户配置一表，计量到户。 -/
def meetsMeteringRequirement (outsideHome oneMeterPerHousehold measuredByHousehold : Bool) : Bool := outsideHome && oneMeterPerHousehold && measuredByHousehold

theorem meetsMeteringRequirementRule (measuredByHousehold : Bool) : meetsMeteringRequirement true true measuredByHousehold = measuredByHousehold := rfl

example : meetsMeteringRequirement true true true = true := rfl
example : meetsMeteringRequirement true false true = false := rfl
```

</details>

> 第十三条　二次供水设施完工后，建设单位应当按照有关技术规范，进行冲洗、试压、消毒等，经具有法定资质的水质检测机构检测合格并出具《水质检测报告》。

[第 13 条 · 完工后水质检测报告 · 查看 Lean 形式化](渭南市城镇居民二次供水条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完工后水质检测报告。设施完工后的检测须由具备法定资质的机构完成，检测应当合格并出具水质检测报告。 -/
def hasCompliantWaterQualityReport (legallyQualified passingTest reportIssued : Bool) : Bool := legallyQualified && passingTest && reportIssued

theorem hasCompliantWaterQualityReportRule (reportIssued : Bool) : hasCompliantWaterQualityReport true true reportIssued = reportIssued := rfl

example : hasCompliantWaterQualityReport true true true = true := rfl
example : hasCompliantWaterQualityReport true true false = false := rfl
```

</details>

> 第十七条　二次供水设施运行管理单位应当建立健全运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
> （一）配备专人进行管理；
> （二）定期巡检，及时修复或者更新锈蚀、损坏、老化的二次供水设施及部件；
> （三）建立运行维护管理档案，对安全运行、故障处理、清洗、消毒、检测、更新改造等情况记录归档；
> （四）水泵机组运行噪声不得高于国家规定的环境噪声标准；
> （五）落实治安防范责任和突发事件应急管理措施；
> （六）法律、法规规定的其他要求。

[第 17 条 · 管理人员与档案 · 查看 Lean 形式化](渭南市城镇居民二次供水条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理人员与档案。运行管理单位应配备专人并建立运行维护管理档案。 -/
def meetsStaffingAndRecordsDuties (assignedPersonnel maintenanceArchive : Bool) : Bool := assignedPersonnel && maintenanceArchive

theorem meetsStaffingAndRecordsDutiesRule (maintenanceArchive : Bool) : meetsStaffingAndRecordsDuties true maintenanceArchive = maintenanceArchive := rfl

example : meetsStaffingAndRecordsDuties true true = true := rfl
example : meetsStaffingAndRecordsDuties true false = false := rfl
```

</details>

### [渭南市大荔沙苑保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0)

索引公布日 2024-11-28，施行日 2025-03-01。

> 第一条　为了保护大荔沙苑（以下简称沙苑）生态环境安全，根据《中华人民共和国土地管理法》、《中华人民共和国防沙治沙法》、《陕西省实施〈中华人民共和国防沙治沙法〉办法》等有关法律法规，结合实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](渭南市大荔沙苑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。本条列明保护大荔沙苑生态环境安全的立法目的。 -/
inductive ProposedPurpose where
  | sandLandEcologicalSafety
  | housingAllocation

def servesStatedPurpose : ProposedPurpose → Bool
  | .sandLandEcologicalSafety => true
  | .housingAllocation => false

theorem sandLandPurpose : servesStatedPurpose .sandLandEcologicalSafety = true := rfl

example : servesStatedPurpose .sandLandEcologicalSafety = true := rfl
example : servesStatedPurpose .housingAllocation = false := rfl
```

</details>

> 第二十条　违反本条例第九条第二项规定，砍挖灌木、药材及其他固沙植物的，由大荔县林业行政主管部门责令其停止违法行为，限期恢复植被，有违法所得的，没收其违法所得。

[第 20 条 · 违法所得没收 · 查看 Lean 形式化](渭南市大荔沙苑保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法所得没收。违反第九条第二项砍挖固沙植物且有违法所得的，由县林业行政主管部门没收违法所得。 -/
def forestryConfiscatesProceeds (coveredViolation hasProceeds : Bool) : Bool := coveredViolation && hasProceeds

theorem forestryConfiscatesProceedsRule (hasProceeds : Bool) : forestryConfiscatesProceeds true hasProceeds = hasProceeds := rfl

example : forestryConfiscatesProceeds true true = true := rfl
example : forestryConfiscatesProceeds true false = false := rfl
```

</details>

### [渭南市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第一条　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》、《陕西省湿地保护条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](渭南市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。从本条列明的立法目的中选取维护湿地生态功能。 -/
inductive ProposedPurpose where
  | wetlandEcologicalFunction
  | roadTollCollection

def statedPurpose : ProposedPurpose → Bool
  | .wetlandEcologicalFunction => true
  | .roadTollCollection => false

theorem wetlandEcologicalPurpose : statedPurpose .wetlandEcologicalFunction = true := rfl

example : statedPurpose .wetlandEcologicalFunction = true := rfl
example : statedPurpose .roadTollCollection = false := rfl
```

</details>

> 第二条　在本市行政区域内从事湿地保护、利用、修复及相关管理等活动，适用本条例。
> 本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
> 河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》、《中华人民共和国渔业法》等有关法律的规定。

[第 2 条 · 地域与活动范围 · 查看 Lean 形式化](渭南市湿地保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与活动范围。在本市行政区域内从事湿地保护、利用、修复或相关管理活动的，适用本条例。 -/
def wetlandActivityCovered (inCity relevantActivity : Bool) : Bool := inCity && relevantActivity

theorem wetlandActivityCoveredRule (relevantActivity : Bool) : wetlandActivityCovered true relevantActivity = relevantActivity := rfl

example : wetlandActivityCovered true true = true := rfl
example : wetlandActivityCovered false true = false := rfl
```

</details>

> 第三条　湿地保护坚持保护优先、严格管理、系统治理、科学修复、合理利用，完善湿地生态系统保护制度，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一。

[第 3 条 · 保护优先原则 · 查看 Lean 形式化](渭南市湿地保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护优先原则。湿地保护坚持保护优先，本模型表达保护与利用发生取舍时的优先序。 -/
inductive WetlandObjective where
  | protection
  | use

def priorityRank : WetlandObjective → Nat
  | .protection => 0
  | .use => 1

theorem protectionBeforeUse : priorityRank .protection < priorityRank .use := by decide

example : priorityRank .protection < priorityRank .use := by decide
example : ¬ (priorityRank .use < priorityRank .protection) := by decide
```

</details>

> 第十条　湿地实行分级分类管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，重要湿地以外的湿地为一般湿地。重要湿地依法划入生态保护红线。
> 具备条件的一般湿地申报重要湿地的，按照国家和省有关规定执行。
> 国家重要湿地和省级重要湿地的确定和管理，按照《中华人民共和国湿地保护法》、《陕西省湿地保护条例》等有关规定执行。

[第 10 条 · 湿地分级 · 查看 Lean 形式化](渭南市湿地保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地分级。国家重要湿地和省级重要湿地纳入重要湿地管理，重要湿地依法划入生态保护红线。 -/
inductive WetlandGrade where
  | nationalImportant
  | provincialImportant
  | general

def requiresEcologicalRedLine : WetlandGrade → Bool
  | .nationalImportant => true
  | .provincialImportant => true
  | .general => false

theorem provincialWetlandRedLine : requiresEcologicalRedLine .provincialImportant = true := rfl

example : requiresEcologicalRedLine .nationalImportant = true := rfl
example : requiresEcologicalRedLine .general = false := rfl
```

</details>

> 第十二条　一般湿地按照“市名+县（市、区）名+湿地名+一般湿地”的规则命名。

[第 12 条 · 一般湿地命名 · 查看 Lean 形式化](渭南市湿地保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般湿地命名。一般湿地按市名、县级行政区名、湿地名、一般湿地后缀依次连接。 -/
def generalWetlandName (city county wetland : String) : String :=
  city ++ county ++ wetland ++ "一般湿地"

theorem generalWetlandNameOrder (county wetland : String) :
    generalWetlandName "渭南市" county wetland =
      ((("渭南市" ++ county) ++ wetland) ++ "一般湿地") := rfl

example : generalWetlandName "渭南市" "大荔县" "示例" = "渭南市大荔县示例一般湿地" := by decide
example : generalWetlandName "渭南市" "大荔县" "示例" ≠ "大荔县渭南市示例一般湿地" := by decide
```

</details>

> 第二十条　禁止下列破坏湿地及其生态功能的行为：
> （一）开（围）垦、烧荒；
> （二）排干自然湿地，永久性截断自然湿地水源；
> （三）擅自填埋自然湿地，擅自采砂、采石、采矿、取土、挖塘；
> （四）在泥炭沼泽湿地开采泥炭或者擅自开采地下水；
> （五）将泥炭沼泽湿地蓄水向外排放，因防灾减灾需要的除外；
> （六）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，排放有毒有害气体，倾倒、堆放、丢弃、抛撒、遗撒固体废物，投放可能危害水体、水生生物的化学物品；
> （七）过度放牧或者滥采野生植物，捕猎、杀害野生鸟类或者捡拾鸟卵、破坏鸟巢等，过度捕捞或者采用投毒、撒网、电击等灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；
> （八）破坏鱼类等水生生物洄游通道或者野生动物栖息地；
> （九）放生外来物种；
> （十）破坏湿地保护监测设施设备；
> （十一）其他破坏湿地及其生态功能的行为。
> 不得擅自采伐湿地上生长的林木，确需采伐的应当依法办理采伐许可证。

[第 20 条 · 湿地林木采伐许可 · 查看 Lean 形式化](渭南市湿地保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地林木采伐许可。确需采伐湿地上生长的林木时，应依法办理采伐许可证。 -/
def permitRequiredForWetlandFelling (treesGrowOnWetland fellingNecessary : Bool) : Bool := treesGrowOnWetland && fellingNecessary

theorem permitRequiredForWetlandFellingRule (fellingNecessary : Bool) : permitRequiredForWetlandFelling true fellingNecessary = fellingNecessary := rfl

example : permitRequiredForWetlandFelling true true = true := rfl
example : permitRequiredForWetlandFelling false true = false := rfl
```

</details>

### [渭南市韩城古城保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24)

索引公布日 2025-09-25，施行日 2025-12-01。

> 第六条　古城保护相关部门职责：
> （一）韩城市住房和城乡建设主管部门负责组织编制、报批和实施古城基础设施建设、改造规划，组织编制古城保护相关规划，组织认定和保护历史建筑等工作；
> （二）韩城市自然资源和规划主管部门负责古城建设项目的规划审批及土地利用监管等工作，确保保护规划与国土空间规划、韩城历史文化名城保护规划相衔接，将古城保护相关规划纳入国土空间规划监管系统；
> （三）韩城市文物主管部门负责组织编制和实施古城保护范围内文物保护规划，提出文物保护单位保护范围和建设控制地带划定方案并按照程序报批，依法做好保护范围和建设控制地带内工程建设的报批等工作；
> （四）韩城市城市管理执法部门负责查处古城保护范围内未取得建设工程规划许可证或者未按照建设工程规划许可进行建设等违法行为；
> （五）韩城市发改、公安、民政、财政、应急管理、行政审批、交通运输、文旅、档案、市场监督管理等主管部门和金城街道办按照职责做好古城保护相关工作。

[第 6 条 · 韩城古城建设违法行为查处 · 查看 Lean 形式化](渭南市韩城古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 韩城古城建设违法行为查处。古城保护范围内无规划许可或不按规划许可建设，属于韩城市城市管理执法部门查处职责。 -/
def cityEnforcement (protectedArea construction holdsPermit followsPermit : Bool) : Bool :=
  protectedArea && construction && !(holdsPermit && followsPermit)

theorem departingFromPermitTriggersEnforcement :
    cityEnforcement true true true false = true := by decide

example : cityEnforcement true true false false = true := by decide
example : cityEnforcement true true true true = false := by decide
```

</details>

> 第三十条　禁止对韩城古城范围内的历史建筑进行下列破坏行为：
> （一）在历史建筑上刻划、涂污；
> （二）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
> （三）拆卸、转让、损毁历史建筑的构件；
> （四）擅自对历史建筑进行外部修缮，改变历史建筑原有的高度、体量、外观形象及色彩，对历史建筑添加设施以及改变历史建筑的结构或者使用性质；
> （五）擅自迁移、拆除、重建历史建筑；
> （六）其他损害历史建筑的行为。

[第 30 条 · 韩城古城范围内历史建筑保护 · 查看 Lean 形式化](渭南市韩城古城保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 韩城古城范围内历史建筑保护。禁止在历史建筑上刻划、涂污，以及擅自迁移、拆除、重建等。 -/
def prohibitedBuildingDamage
    (inOldCity historicBuilding scoring staining unauthorizedRelocationDemolitionOrRebuild : Bool) :
    Bool :=
  inOldCity && historicBuilding && (scoring || staining || unauthorizedRelocationDemolitionOrRebuild)

theorem scoringHistoricBuildingProhibited :
    prohibitedBuildingDamage true true true false false = true := by decide

example : prohibitedBuildingDamage true true false false true = true := by decide
example : prohibitedBuildingDamage true false true false false = false := by decide
```

</details>

> 第三十二条　历史文化街区核心保护范围内倡导以步行为主的慢行交通，韩城市公安机关交通管理部门根据道路和交通流量的具体情况，可以依法对机动车、非机动车采取疏导、限制通行、禁止通行等措施。

[第 32 条 · 历史文化街区核心保护范围交通管理 · 查看 Lean 形式化](渭南市韩城古城保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化街区核心保护范围交通管理。韩城市公安机关交通管理部门可根据道路和交通流量情况依法对机动车、非机动车采取通行管理措施。 -/
def trafficMeasuresAuthorized
    (core trafficAuthority roadAndFlowConditions lawful motorVehicle nonMotorVehicle : Bool) : Bool :=
  core && trafficAuthority && roadAndFlowConditions && lawful && (motorVehicle || nonMotorVehicle)

theorem bothVehicleTypesCovered :
    trafficMeasuresAuthorized true true true true true false = true ∧
    trafficMeasuresAuthorized true true true true false true = true := by decide

example : trafficMeasuresAuthorized true true true true false true = true := by decide
example : trafficMeasuresAuthorized false true true true true false = false := by decide
```

</details>

> 第四十一条　韩城古城的整体保护以保留利用提升为主，鼓励小规模、渐进式有机更新和微改造等方式促进古城历史文化的传承利用，改善整体风貌，增加公共开放空间，补足配套基础设施和公共服务设施，完善城市功能，提升城市活力。

[第 41 条 · 韩城古城整体保护 · 查看 Lean 形式化](渭南市韩城古城保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 韩城古城整体保护。整体保护以保留利用提升为主，鼓励小规模渐进式有机更新和微改造等方式。 -/
def listedEncouragedMethod (overallProtection gradualSmallScaleRenewal microRenovation : Bool) :
    Bool :=
  overallProtection && (gradualSmallScaleRenewal || microRenovation)

theorem microRenovationListed (gradualSmallScaleRenewal : Bool) :
    listedEncouragedMethod true gradualSmallScaleRenewal true = true := by
  cases gradualSmallScaleRenewal <;> decide

example : listedEncouragedMethod true true false = true := by decide
example : listedEncouragedMethod true false false = false := by decide
```

</details>

### [渭南市魏长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659)

索引公布日 2026-09-30，施行日 2026-12-01。

> 第十一条　在魏长城保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；因特殊情况需要进行的，依法报请批准，并必须保证魏长城的安全。

[第 11 条 · 魏长城保护范围内非文物保护建设工程的审批 · 查看 Lean 形式化](渭南市魏长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 魏长城保护范围内非文物保护建设工程的审批。特殊情况确需开展非文物保护建设工程的，依法报批且须保证魏长城安全。 -/
def constructionException
    (withinProtectedArea nonHeritageConstruction specialNeed statutoryApproval wallSafety : Bool) :
    Bool :=
  withinProtectedArea && nonHeritageConstruction && specialNeed && statutoryApproval && wallSafety

theorem approvalAloneInsufficient :
    constructionException true true true true false = false := by decide

example : constructionException true true true true true = true := by decide
example : constructionException true true true false true = false := by decide
```

</details>

> 第二十八条　本条例自2026年12月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [渭南市全民健身促进条例](原文/渭南市全民健身促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L74) · [3](渭南市全民健身促进条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L91) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 办理管理主体](条文补录2201.lean#L25) · [第 13 条 · 分项义务](条文补录301.lean#L110) · [14](渭南市全民健身促进条例.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 19 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 20 条 · 并列四项任务](条文补录1101.lean#L65) · [第 21 条 · 并列两项任务](条文补录1101.lean#L78) · [第 22 条 · 并列四项任务](条文补录1101.lean#L91) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 并列两项任务](条文补录1101.lean#L104) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 规定要求核对](条文补录1401.lean#L39) · [第 27 条 · 开展活动](条文补录1701.lean#L38) · [第 28 条 · 并列义务](条文补录401.lean#L41) · [第 29 条 · 法律法规转致](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录001.lean#L46) |
| [渭南市北部山区生态环境保护条例](原文/渭南市北部山区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [3](渭南市北部山区生态环境保护条例.lean#L11) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 分项义务](条文补录301.lean#L130) · [6](渭南市北部山区生态环境保护条例.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 规划方案核对](条文补录1401.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [16](渭南市北部山区生态环境保护条例.lean#L43) · [17](渭南市北部山区生态环境保护条例.lean#L62) · [18](渭南市北部山区生态环境保护条例.lean#L76) · [19](渭南市北部山区生态环境保护条例.lean#L91) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 21 条 · 义务](行为规范001.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L31) · [第 23 条 · 并列四项任务](条文补录1101.lean#L117) · [第 24 条 · 并列四项任务](条文补录1101.lean#L130) · [第 25 条 · 明示途径核对](条文补录2701.lean#L12) · [第 26 条 · 并列三项任务](条文补录1101.lean#L143) · [第 27 条 · 义务](行为规范001.lean#L35) · [28](渭南市北部山区生态环境保护条例.lean#L106) · [第 29 条 · 并列四项任务](条文补录1101.lean#L156) · [第 30 条 · 规划方案核对](条文补录1401.lean#L65) · [第 31 条 · 并列原则核对](条文补录1401.lean#L78) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 办理程度核对](条文补录2501.lean#L26) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 37 条 · 并列行为核对](条文补录2301.lean#L12) · [第 38 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 39 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 40 条 · 规定要求核对](条文补录1401.lean#L91) · [第 41 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 42 条 · 制定文件](条文补录1601.lean#L38) · [第 43 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 44 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 47 条 · 依法履行事项核对](条文补录5501.lean#L12) · [48](渭南市北部山区生态环境保护条例.lean#L123) · [第 49 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 50 条 · 义务](行为规范001.lean#L39) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 52 条 · 公示公开要求](条文补录2401.lean#L11) · [第 53 条 · 义务](行为规范001.lean#L43) · [第 54 条 · 及时办理](条文补录1201.lean#L26) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 56 条 · 罚款区间](条文补录001.lean#L59) · [第 57 条 · 罚款区间](条文补录001.lean#L72) · [第 58 条 · 罚款区间](条文补录001.lean#L85) · [第 59 条 · 罚款区间](数值规则.lean#L24) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [61](渭南市北部山区生态环境保护条例.lean#L138) · [62](渭南市北部山区生态环境保护条例.lean#L160) · [第 63 条 · 法律法规转致](条文补录1001.lean#L39) · [第 64 条 · 何时开始施行](条文补录001.lean#L98) |
| [渭南市地方立法条例](原文/渭南市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L169) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 13 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L65) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 20 条 · 过半数](条文补录101.lean#L25) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 25 条 · 可选行为记录](条文补录9901.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L78) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 28 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L26) · [32](渭南市地方立法条例.lean#L13) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 过半数](条文补录101.lean#L38) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选办理方式](条文补录3101.lean#L54) · [第 39 条 · 办理管理主体](条文补录2201.lean#L38) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 41 条 · 及时办理](条文补录1201.lean#L39) · [第 42 条 · 登记备案要求](条文补录2401.lean#L24) · [第 43 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 44 条 · 决定审批主体](条文补录2201.lean#L51) · [第 45 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 46 条 · 过半数](条文补录101.lean#L53) · [第 47 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 48 条 · 制定编制主体](条文补录2201.lean#L64) · [第 49 条 · 督促职责核对](条文补录2801.lean#L104) · [第 50 条 · 义务](行为规范001.lean#L50) · [第 51 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 52 条 · 义务](行为规范001.lean#L54) · [第 53 条 · 清单义务适用](条文补录2001.lean#L27) · [第 54 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 55 条 · 数量下限](条文补录101.lean#L66) · [第 56 条 · 阶段义务](条文补录501.lean#L28) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 59 条 · 条件义务](条文补录401.lean#L80) · [第 60 条 · 义务](行为规范001.lean#L58) · [第 61 条 · 阶段义务](条文补录501.lean#L41) · [第 62 条 · 义务](行为规范001.lean#L62) · [第 63 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 65 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 66 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 67 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 68 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 69 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 70 条 · 日数余量](条文补录001.lean#L111) · [第 71 条 · 日数余量](条文补录001.lean#L124) · [第 72 条 · 任一情形](条文补录001.lean#L137) · [第 73 条 · 条件与行为同案核对](条文补录14803.lean#L11) · [第 74 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 75 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 76 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 77 条 · 何时开始施行](条文补录14201.lean#L14) |
| [渭南市城海绵城市建设管理条例](原文/渭南市城海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](渭南市城海绵城市建设管理条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 层级履行核对](条文补录4701.lean#L43) · [第 9 条 · 义务](行为规范001.lean#L88) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 并列义务](条文补录401.lean#L132) · [第 16 条 · 义务](行为规范001.lean#L92) · [第 17 条 · 组织职责核对](条文补录2801.lean#L143) · [第 18 条 · 条件禁止](条文补录401.lean#L145) · [第 19 条 · 条件义务](条文补录401.lean#L158) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 21 条 · 义务](行为规范001.lean#L96) · [第 22 条 · 义务](行为规范001.lean#L100) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L171) · [第 25 条 · 禁止行为](条文补录001.lean#L285) · [第 26 条 · 义务](行为规范001.lean#L104) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [29](渭南市城海绵城市建设管理条例.lean#L23) · [第 30 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L302) |
| [渭南市城镇居民二次供水条例](原文/渭南市城镇居民二次供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](渭南市城镇居民二次供水条例.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L169) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 社会公开](条文补录1201.lean#L52) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [8](渭南市城镇居民二次供水条例.lean#L24) · [第 9 条 · 条件义务](条文补录401.lean#L184) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [11](渭南市城镇居民二次供水条例.lean#L43) · [第 12 条 · 条件禁止](条文补录401.lean#L197) · [13](渭南市城镇居民二次供水条例.lean#L63) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [17](渭南市城镇居民二次供水条例.lean#L75) · [第 18 条 · 提前量](条文补录101.lean#L78) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 20 条 · 工作日数余量](条文补录001.lean#L315) · [第 21 条 · 条件义务](条文补录401.lean#L223) · [第 22 条 · 义务](行为规范001.lean#L111) · [第 23 条 · 并列义务](条文补录401.lean#L236) · [第 24 条 · 罚款区间](条文补录001.lean#L329) · [第 25 条 · 罚款区间](条文补录001.lean#L342) · [第 26 条 · 罚款区间](数值规则.lean#L50) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 30 条 · 何时开始施行](条文补录001.lean#L356) |
| [渭南市大荔沙苑保护条例](原文/渭南市大荔沙苑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0) | 26 | [1](渭南市大荔沙苑保护条例.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L133) · [第 7 条 · 义务](行为规范001.lean#L137) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 9 条 · 禁止行为](条文补录001.lean#L422) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L141) · [第 13 条 · 规划方案核对](条文补录1401.lean#L130) · [第 14 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 义务](行为规范001.lean#L145) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 17 条 · 并列四项任务](条文补录1101.lean#L208) · [第 18 条 · 义务](行为规范001.lean#L149) · [第 19 条 · 责令事项核对](条文补录2601.lean#L12) · [20](渭南市大荔沙苑保护条例.lean#L29) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 22 条 · 倍数罚款](条文补录101.lean#L89) · [第 23 条 · 罚款区间](数值规则.lean#L76) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 25 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 26 条 · 何时开始施行](条文补录001.lean#L445) |
| [渭南市湿地保护条例](原文/渭南市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554) | 32 | [1](渭南市湿地保护条例.lean#L11) · [2](渭南市湿地保护条例.lean#L29) · [3](渭南市湿地保护条例.lean#L43) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 加强工作](条文补录1701.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L171) · [第 8 条 · 义务](行为规范001.lean#L175) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L92) · [10](渭南市湿地保护条例.lean#L61) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [12](渭南市湿地保护条例.lean#L83) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 办理程度核对](条文补录2501.lean#L65) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 数量上限](条文补录101.lean#L103) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 19 条 · 规划方案核对](条文补录1401.lean#L143) · [20](渭南市湿地保护条例.lean#L98) · [第 21 条 · 条件义务](条文补录401.lean#L262) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 24 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 并列义务](条文补录401.lean#L275) · [第 26 条 · 并列两项任务](条文补录1101.lean#L221) · [第 27 条 · 义务](行为规范001.lean#L179) · [第 28 条 · 加强工作](条文补录1701.lean#L116) · [第 29 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 补充转引与本地空缺记录](条文补录13501.lean#L10) · [第 32 条 · 何时开始施行](条文补录001.lean#L471) |
| [渭南市韩城古城保护条例](原文/渭南市韩城古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 5 条 · 分项义务](条文补录301.lean#L263) · [6](渭南市韩城古城保护条例.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 义务](行为规范001.lean#L281) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L285) · [第 11 条 · 周期办理](条文补录1201.lean#L65) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L289) · [第 14 条 · 数量下限](条文补录101.lean#L116) · [第 15 条 · 期限余量](数值规则.lean#L102) · [第 16 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 20 条 · 协调关系核对](条文补录2701.lean#L77) · [第 21 条 · 规定要求核对](条文补录1401.lean#L182) · [第 22 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 23 条 · 数量下限](条文补录101.lean#L127) · [第 24 条 · 义务](行为规范001.lean#L293) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 27 条 · 分句条件义务](条文补录601.lean#L118) · [第 28 条 · 普遍禁止](条文补录701.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L297) · [30](渭南市韩城古城保护条例.lean#L30) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L46) · [32](渭南市韩城古城保护条例.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L301) · [第 34 条 · 义务](行为规范001.lean#L305) · [第 35 条 · 义务](行为规范001.lean#L309) · [第 36 条 · 义务](行为规范001.lean#L313) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 38 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L317) · [第 40 条 · 义务](行为规范001.lean#L321) · [41](渭南市韩城古城保护条例.lean#L68) · [第 42 条 · 逐年办理](条文补录1201.lean#L78) · [第 43 条 · 义务](行为规范001.lean#L325) · [第 44 条 · 义务](行为规范001.lean#L329) · [第 45 条 · 义务](行为规范001.lean#L333) · [第 46 条 · 罚款区间](条文补录001.lean#L497) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 48 条 · 罚款区间](条文补录001.lean#L510) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 51 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 52 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 53 条 · 何时开始施行](条文补录001.lean#L523) |
| [渭南市魏长城保护条例](原文/渭南市魏长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L303) · [第 3 条 · 配合职责核对](条文补录2801.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [11](渭南市魏长城保护条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L340) · [第 14 条 · 普遍禁止](条文补录701.lean#L66) · [第 15 条 · 及时办理](条文补录1201.lean#L91) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 17 条 · 推进职责核对](条文补录2801.lean#L195) · [第 18 条 · 组织开展活动](条文补录1701.lean#L129) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 26 条 · 责任转致核对](条文补录3301.lean#L96) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [28](施行日期.lean#L1) |
| [渭南市传统村落保护条例](原文/渭南市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 决定审批主体](条文补录2201.lean#L12) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 规划方案核对](条文补录1401.lean#L13) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 数量下限](条文补录101.lean#L13) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 列举情形之一](条文补录301.lean#L53) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 20 条 · 规划方案核对](条文补录1401.lean#L26) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 23 条 · 并列两项任务](条文补录1101.lean#L26) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 禁止行为](条文补录001.lean#L14) · [第 26 条 · 并列两项任务](条文补录1101.lean#L39) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 条件义务](条文补录401.lean#L28) · [第 31 条 · 加强工作](条文补录1701.lean#L12) · [第 32 条 · 支持事项](条文补录1501.lean#L12) · [第 33 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 34 条 · 并列两项任务](条文补录1101.lean#L52) · [第 35 条 · 会同办理](条文补录1201.lean#L13) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 38 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L33) |
| [渭南市城市市容和环境卫生条例](原文/渭南市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L153) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 并列三项任务](条文补录1101.lean#L182) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 12 条 · 条件义务](条文补录401.lean#L93) · [第 13 条 · 罚款区间](条文补录001.lean#L154) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 16 条 · 罚款区间](条文补录001.lean#L168) · [第 17 条 · 层级履行核对](条文补录4701.lean#L28) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 19 条 · 禁止](行为规范001.lean#L73) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 22 条 · 罚款区间](条文补录001.lean#L181) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 24 条 · 罚款区间](数值规则.lean#L37) · [第 25 条 · 罚款区间](条文补录001.lean#L194) · [第 26 条 · 罚款区间](条文补录001.lean#L207) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 28 条 · 罚款区间](条文补录001.lean#L222) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 31 条 · 禁止行为](条文补录001.lean#L238) · [第 32 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 36 条 · 办理程度核对](条文补录2501.lean#L52) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 39 条 · 工作日数余量](条文补录001.lean#L258) · [第 40 条 · 义务](行为规范001.lean#L77) · [第 41 条 · 义务](行为规范001.lean#L81) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 44 条 · 何时开始施行](条文补录001.lean#L272) |
| [渭南市大气污染防治条例](原文/渭南市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L122) · [第 12 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 13 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 24 条 · 加强工作](条文补录1701.lean#L64) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 26 条 · 义务](行为规范001.lean#L126) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 29 条 · 并列行为核对](条文补录2301.lean#L40) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 31 条 · 制定文件](条文补录1601.lean#L142) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 35 条 · 并列两项任务](条文补录1101.lean#L195) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 37 条 · 两项措施逐项核对](条文补录14804.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L369) · [第 39 条 · 罚款区间](条文补录001.lean#L382) · [第 40 条 · 罚款区间](条文补录001.lean#L396) · [第 41 条 · 罚款区间](数值规则.lean#L63) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L409) |
| [渭南市建筑工地扬尘污染防治条例](原文/渭南市建筑工地扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 义务](行为规范001.lean#L156) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 分项义务](条文补录301.lean#L201) · [第 11 条 · 清单义务适用](条文补录2001.lean#L55) · [第 12 条 · 清单义务适用](条文补录2001.lean#L69) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 义务](行为规范001.lean#L160) · [第 16 条 · 义务](行为规范001.lean#L164) · [第 17 条 · 罚款区间](数值规则.lean#L89) · [第 18 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 21 条 · 何时开始施行](条文补录001.lean#L458) |
| [渭南市潼关肉夹馍产业发展条例](原文/渭南市潼关肉夹馍产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 义务](行为规范001.lean#L186) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L190) · [第 7 条 · 义务](行为规范001.lean#L194) · [第 8 条 · 义务](行为规范001.lean#L198) · [第 9 条 · 义务](行为规范001.lean#L202) · [第 10 条 · 义务](行为规范001.lean#L206) · [第 11 条 · 义务](行为规范001.lean#L210) · [第 12 条 · 义务](行为规范001.lean#L214) · [第 13 条 · 义务](行为规范001.lean#L218) · [第 14 条 · 义务](行为规范001.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L226) · [第 16 条 · 义务](行为规范001.lean#L230) · [第 17 条 · 义务](行为规范001.lean#L234) · [第 18 条 · 分项义务](条文补录301.lean#L239) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L238) · [第 21 条 · 可选申请及提议](条文补录14801.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L242) · [第 23 条 · 义务](行为规范001.lean#L246) · [第 24 条 · 义务](行为规范001.lean#L250) · [第 25 条 · 义务](行为规范001.lean#L254) · [第 26 条 · 义务](行为规范001.lean#L258) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 义务](行为规范001.lean#L262) · [第 29 条 · 义务](行为规范001.lean#L266) · [第 30 条 · 义务](行为规范001.lean#L270) · [第 31 条 · 义务](行为规范001.lean#L274) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 36 条 · 何时开始施行](条文补录001.lean#L484) |
| [渭南市饮用水水源地保护条例](原文/渭南市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L286) · [第 3 条 · 层级履行核对](条文补录4701.lean#L88) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 9 条 · 禁止行为](条文补录001.lean#L536) · [第 10 条 · 层级履行核对](条文补录4701.lean#L118) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 13 条 · 并列义务](条文补录401.lean#L288) · [第 14 条 · 层级履行核对](条文补录4701.lean#L133) · [第 15 条 · 义务和义务分句分别核对](条文补录14805.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L301) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 20 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 21 条 · 何时开始施行](条文补录001.lean#L558) |
