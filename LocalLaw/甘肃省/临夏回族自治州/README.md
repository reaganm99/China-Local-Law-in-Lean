# 临夏回族自治州地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 7 件**　共归档 7 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 327 / 327 个可计条号，其中 320 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [临夏回族自治州供热用热条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34)

索引公布日 2024-04-19，施行日 2024-05-01。

> 第十条　供热工程竣工验收时，建设单位应当事先七日内告知供热单位，供热单位全程参与。验收合格的，建设单位应当在验收合格之日起十五日内到县（市）人民政府住房和城乡建设行政主管部门备案并提供供热工程档案资料。
> 未经验收或者验收不合格的供热用热工程和设施，不得投入使用。

[第 10 条 · 竣工验收合格后的备案 · 查看 Lean 形式化](临夏回族自治州供热用热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收合格后的备案。以验收合格后经过的天数表示备案时限，且备案时提供工程档案资料。 -/
def acceptedProjectFilingCompliant (daysSinceAcceptance : Nat)
    (filedWithCountyHousingAuthority suppliedProjectArchives : Bool) : Bool :=
  decide (daysSinceAcceptance ≤ 15) &&
    filedWithCountyHousingAuthority && suppliedProjectArchives

theorem acceptedProjectFilingRequirements (days : Nat) (filed archives : Bool) :
    acceptedProjectFilingCompliant days filed archives = true ↔
      days ≤ 15 ∧ filed = true ∧ archives = true := by
  simp [acceptedProjectFilingCompliant, Bool.and_eq_true, and_assoc]

example : acceptedProjectFilingCompliant 15 true true = true := by decide
example : acceptedProjectFilingCompliant 16 true true = false := by decide
example : acceptedProjectFilingCompliant 15 true false = false := by decide
```

</details>

> 第十九条　热用户变更用热面积及其他用热事项的，应当到供热单位办理变更手续并签订变更合同。
> 在不影响其他热用户正常采暖和共用供热设施安全运行的前提下，热用户要求暂停供热的，应当在当年的10月1日前向供热单位提出申请，供热单位不得拒绝申请。分户控制的热用户，由供热单位关闭入户阀门。未分户控制的，在采取有效拆装措施后，供热单位予以办理手续。
> 办理停热的热用户应当在供热期开始前向供热单位交纳用热费用百分之二十的供热设施基础热用费。

[第 19 条 · 暂停供热申请 · 查看 Lean 形式化](临夏回族自治州供热用热条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂停供热申请。将申请日期与当年十月一日比较，并分别核对其他用户正常采暖和共用设施安全运行。 -/
def heatingSuspensionMandatoryAcceptance
    (beforeOctoberFirst otherUsersHeatingUnaffected sharedFacilitiesSafe : Bool) : Bool :=
  beforeOctoberFirst && otherUsersHeatingUnaffected && sharedFacilitiesSafe

theorem heatingSuspensionCannotBeRefused (early unaffected safe : Bool) :
    heatingSuspensionMandatoryAcceptance early unaffected safe = true ↔
      early = true ∧ unaffected = true ∧ safe = true := by
  simp [heatingSuspensionMandatoryAcceptance, Bool.and_eq_true, and_assoc]

example : heatingSuspensionMandatoryAcceptance true true true = true := by decide
example : heatingSuspensionMandatoryAcceptance false true true = false := by decide
example : heatingSuspensionMandatoryAcceptance true true false = false := by decide
```

</details>

### [临夏回族自治州养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140)

索引公布日 2021-01-19，施行日 2021-01-19。

> 第八条　农业农村部门应当履行下列职责:
> （一）负责合理设置犬只免疫点，定期对犬只实施免疫，建立犬只免疫档案，对实施免疫的犬只核发《动物免疫证》。对出售或者运输的犬只，养犬人应当提前向当地动物卫生监督机构申报检疫，动物卫生监督机构接到检疫申报后，应当及时指派兽医对犬只实施现场检疫，经检疫合格的犬只，出具动物检疫合格证明；
> （二）负责犬只电子标识（电子芯片）的植入，协助公安部门建立养犬管理服务电子信息系统；
> （三）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预防和控制；
> （四）监督管理犬只集中养殖、诊疗等活动；
> （五）其他依法应当履行的职责。

[第 8 条 · 出售运输申报职责 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出售运输申报职责。出售或运输犬只前，养犬人应向当地动物卫生监督机构申报检疫 -/
def dogTradeQuarantineDeclaration (keeper selling transporting : Bool) : Bool :=
  keeper && (selling || transporting)

theorem dogTradeQuarantineDeclarationBoundary :
    dogTradeQuarantineDeclaration true true false = true ∧ dogTradeQuarantineDeclaration true false false = false := by decide

example : dogTradeQuarantineDeclaration true true false = true := by decide
example : dogTradeQuarantineDeclaration true false false = false := by decide
```

</details>

> 第十五条　严格管理区内饲养普通犬只的，每户限养一只。导盲犬和肢体重度残疾人扶助犬除外。

[第 15 条 · 严格管理区普通犬户数上限 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格管理区普通犬户数上限。每户普通犬限一只，导盲犬和肢体重残扶助犬不计入所建模的普通犬数 -/
def strictAreaDogLimitBroken (strictArea : Bool) (ordinaryDogs : Nat) : Bool :=
  strictArea && decide (1 < ordinaryDogs)

theorem strictAreaDogLimitBrokenBoundary :
    strictAreaDogLimitBroken true 2 = true ∧ strictAreaDogLimitBroken true 1 = false := by decide

example : strictAreaDogLimitBroken true 2 = true := by decide
example : strictAreaDogLimitBroken true 1 = false := by decide
```

</details>

> 第十六条　养犬人应当在犬只出生后携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得《动物免疫证》、植入电子标识。
> 犬只免疫费用由养犬人承担。

[第 16 条 · 免疫费用承担 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫费用承担。犬只免疫费用由养犬人承担 -/
def dogImmunityCostsLiability (keeper dogImmunityExpense : Bool) : Bool :=
  keeper && dogImmunityExpense

theorem dogImmunityCostsLiabilityBoundary :
    dogImmunityCostsLiability true true = true ∧ dogImmunityCostsLiability false true = false := by decide

example : dogImmunityCostsLiability true true = true := by decide
example : dogImmunityCostsLiability false true = false := by decide
```

</details>

> 第十七条　严格管理区内未登记的犬只，自取得《动物免疫证》之日起十五日内，养犬人应当携带犬只到犬只登记部门办理养犬登记。

[第 17 条 · 凭证后办理登记期限 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 凭证后办理登记期限。严格管理区未登记犬只取得免疫证之日起十五日内办理登记 -/
def strictAreaDogRegistrationTimely (strictArea unregistered hasCertificate : Bool) (days : Nat) : Bool :=
  strictArea && unregistered && hasCertificate && decide (days ≤ 15)

theorem strictAreaDogRegistrationTimelyBoundary :
    strictAreaDogRegistrationTimely true true true 15 = true ∧ strictAreaDogRegistrationTimely true true true 16 = false := by decide

example : strictAreaDogRegistrationTimely true true true 15 = true := by decide
example : strictAreaDogRegistrationTimely true true true 16 = false := by decide
```

</details>

> 第二十条　公安部门收到单位、个人养犬申请，经审查符合条件的应当在两个工作日内予以办理。需要进一步核实或者有其他特殊情况的，可以延长至五个工作日内办理登记手续，并向养犬人说明理由。
> 公安部门应当准予登记的，发放养犬登记证；对不予登记的，书面说明理由，并告知申请人十日内将犬只依法自行处置或者送到犬只收容留检场所。申请人应当在十日内，将处置结果反馈至公安部门。

[第 20 条 · 公安部门审查符合条件的养犬申请 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安部门审查符合条件的养犬申请。通常两个工作日内办理，需核实或其他特殊情况可延至五个工作日并说明理由 -/
def timelyProcessing
    (workingDays : Nat) (needsVerification specialCase explanationGiven : Bool) : Bool :=
  decide (workingDays ≤ 2) ||
    ((needsVerification || specialCase) && explanationGiven && decide (workingDays ≤ 5))

theorem explainedExtensionAllowsFifthDay (specialCase : Bool) :
    timelyProcessing 5 true specialCase true = true := by cases specialCase <;> decide

example : timelyProcessing 2 false false false = true := by decide
example : timelyProcessing 5 true false false = false := by decide
example : timelyProcessing 6 true false true = false := by decide
```

</details>

> 第二十四条　一般管理区的养犬人携带犬只进入严格管理区，养犬人应当持有《动物免疫证》；未持有或者未办理《动物免疫证》的，滞留九十天以上应当到相关部门进行登记和接种。

[第 24 条 · 未持证进入严格区的滞留期限 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未持证进入严格区的滞留期限。一般管理区养犬人携犬进入严格区且未持有效证明，滞留九十天以上应到相关部门登记 -/
def dogStayRegistrationRequired (generalToStrict hasCertificate : Bool) (days : Nat) : Bool :=
  generalToStrict && !hasCertificate && decide (90 ≤ days)

theorem dogStayRegistrationRequiredBoundary :
    dogStayRegistrationRequired true false 90 = true ∧ dogStayRegistrationRequired true false 89 = false := by decide

example : dogStayRegistrationRequired true false 90 = true := by decide
example : dogStayRegistrationRequired true false 89 = false := by decide
```

</details>

> 第三十五条　犬只死亡的，养犬人或者犬只诊疗机构应当将犬只尸体送往犬只收容留检场所，由犬只收容留检场所进行无害化处理。

[第 35 条 · 死亡犬只送交责任 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 死亡犬只送交责任。犬只死亡时养犬人或诊疗机构应送犬只收容留检场所 -/
def deadDogDeliveryRequired (dead keeper veterinaryInstitution : Bool) : Bool :=
  dead && (keeper || veterinaryInstitution)

theorem deadDogDeliveryRequiredBoundary :
    deadDogDeliveryRequired true false true = true ∧ deadDogDeliveryRequired false false true = false := by decide

example : deadDogDeliveryRequired true false true = true := by decide
example : deadDogDeliveryRequired false false true = false := by decide
```

</details>

> 第四十一条　进入市场交易的犬只，应当具备有效的犬只免疫、检疫合格证明。

[第 41 条 · 交易所需有效凭证 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交易所需有效凭证。进入市场交易的犬只须备有效免疫和检疫合格证明 -/
def dogMarketDocumentation (marketTrade immunizationCertificate quarantineCertificate : Bool) : Bool :=
  marketTrade && immunizationCertificate && quarantineCertificate

theorem dogMarketDocumentationBoundary :
    dogMarketDocumentation true true true = true ∧ dogMarketDocumentation true true false = false := by decide

example : dogMarketDocumentation true true true = true := by decide
example : dogMarketDocumentation true true false = false := by decide
```

</details>

> 第四十五条　对违反本条例规定，被处罚三次以上仍不改正的，收容犬只。

[第 45 条 · 违反条例且已受处罚的养犬人 · 查看 Lean 形式化](临夏回族自治州养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例且已受处罚的养犬人。受处罚三次以上仍不改正的收容犬只 -/
def shelterRequired (penalties : Nat) (corrected : Bool) : Bool :=
  decide (3 ≤ penalties) && !corrected

theorem thirdPenaltyTriggersShelter : shelterRequired 3 false = true := by decide

example : shelterRequired 3 false = true := by decide
example : shelterRequired 2 false = false := by decide
example : shelterRequired 4 true = false := by decide
```

</details>

### [临夏回族自治州古树名木保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1)

索引公布日 2021-07-09，施行日 2021-08-01。

> 第十七条　古树名木认定公布后，应当划定保护范围。古树名木保护范围，由县（市）古树名木行政主管部门按照下列规定划定：
> （一）古树：一级古树和名木，保护范围不小于树冠垂直投影外五米；二级古树，保护范围不小于树冠垂直投影外三米；三级古树和后续资源，保护范围不小于树冠垂直投影外两米。
> （二）在城市建成区和其他特殊区域内的古树名木，保护范围根据实际情况划定。

[第 17 条 · 古树名木认定公布后的保护范围划定 · 查看 Lean 形式化](临夏回族自治州古树名木保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木认定公布后的保护范围划定。通常按类别设树冠垂直投影外最低距离，城市建成区或其他特殊区域依实际情况划定。 -/
inductive ProtectionClass where
  | firstOrFamous
  | second
  | thirdOrReserve

def protectionMargin (category : ProtectionClass) (special : Bool) (meters : Nat)
    (fitsLocalConditions : Prop) : Prop :=
  if special then fitsLocalConditions
  else
    match category with
    | .firstOrFamous => 5 ≤ meters
    | .second => 3 ≤ meters
    | .thirdOrReserve => 2 ≤ meters

theorem standard_first_class_requires_five (meters : Nat)
    (h : protectionMargin .firstOrFamous false meters True) : 5 ≤ meters :=
  h

example : protectionMargin .second false 3 False := by simp [protectionMargin]
example : ¬ protectionMargin .firstOrFamous false 4 True := by simp [protectionMargin]
example : protectionMargin .firstOrFamous true 4 True := by simp [protectionMargin]
```

</details>

> 第二十三条　古树名木经济果树，在同级古树名木行政主管部门技术人员指导下采摘果实种子。

[第 23 条 · 经济果树采摘的主管部门指导 · 查看 Lean 形式化](临夏回族自治州古树名木保护管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济果树采摘的主管部门指导。古树名木中的经济果树采摘果实或种子，应经同级主管部门技术人员指导 -/
def heritageFruitHarvestSupervision (heritageEconomicFruitTree harvestingFruit harvestingSeed sameLevelAuthorityGuidance : Bool) : Bool :=
  heritageEconomicFruitTree && (harvestingFruit || harvestingSeed) && sameLevelAuthorityGuidance

theorem heritageFruitHarvestSupervisionBoundary :
    heritageFruitHarvestSupervision true true true true = true ∧ heritageFruitHarvestSupervision true true true false = false := by decide

example : heritageFruitHarvestSupervision true true true true = true := by decide
example : heritageFruitHarvestSupervision true true true false = false := by decide
```

</details>

> 第二十八条　违反本条例第十六条规定的，由县（市）古树名木行政主管部门责令停止违法行为，限期恢复原状，并处以每个标牌或者保护设施一百元以上五百元以下罚款；造成损失的，依法赔偿。

[第 28 条 · 擅自移动、破坏古树名木标牌或保护设施的按件罚款 · 查看 Lean 形式化](临夏回族自治州古树名木保护管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自移动、破坏古树名木标牌或保护设施的按件罚款。违反第十六条时并处每个标牌或者保护设施一百元以上、五百元以下罚款。 -/
def signFine (violatesArticle16 : Bool) (yuanPerItem : Nat) : Prop :=
  violatesArticle16 = true ∧ 100 ≤ yuanPerItem ∧ yuanPerItem ≤ 500

theorem signFine_at_most_five_hundred (violation : Bool) (yuanPerItem : Nat)
    (h : signFine violation yuanPerItem) : yuanPerItem ≤ 500 :=
  h.2.2

example : signFine true 100 := by
  unfold signFine
  decide
example : signFine true 500 := by
  unfold signFine
  decide
example : ¬ signFine true 501 := by
  unfold signFine
  decide
example : ¬ signFine false 100 := by
  unfold signFine
  decide
```

</details>

### [临夏回族自治州城市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea)

索引公布日 2024-08-06，施行日 2024-08-06。

> 第十四条　新建、改建、扩建的公共建筑、商业街区、住宅小区、大中型建筑等项目，应当按照标准配套建设停车场（库）。配套建设的停车场（库）应当与主体工程同步设计、同步施工、同时验收、同时交付使用。建筑物改变功能的，应当按照改变功能后的标准配建停车场（库）。
> 县（市）人民政府应当组织自然资源、住房和城乡建设、城市管理等主管部门对擅自改变用途的停车场（库）进行清理整顿，恢复停车功能。

[第 14 条 · 依法应按标准配套建设停车场库的新建、改建、扩建项目 · 查看 Lean 形式化](临夏回族自治州城市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法应按标准配套建设停车场库的新建、改建、扩建项目。按标准配建，并与主体工程同步设计、同步施工、同时验收及同时交付使用 -/
def parkingConstructionConditionsMet
    (meetsStandard designTogether constructionTogether acceptanceTogether deliveryTogether : Bool) : Bool :=
  meetsStandard && designTogether && constructionTogether && acceptanceTogether && deliveryTogether

theorem synchronizedAcceptanceRequired (acceptanceTogether : Bool) :
    parkingConstructionConditionsMet true true true acceptanceTogether true = acceptanceTogether := by
  cases acceptanceTogether <;> rfl

example : parkingConstructionConditionsMet true true true true true = true := rfl
example : parkingConstructionConditionsMet true true true true false = false := rfl
example : parkingConstructionConditionsMet true true true false true = false := rfl
```

</details>

> 第三十七条　违反本条例第二十六条规定，将投入使用的停车设施擅自停止使用或者改作他用的，由县（市）人民政府住房和城乡建设主管部门责令限期改正，并处五千元以上一万元以下罚款。

[第 37 条 · 已投入使用停车设施被擅自停用或者改作他用 · 查看 Lean 形式化](临夏回族自治州城市机动车停车管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已投入使用停车设施被擅自停用或者改作他用。县市住房城乡建设主管部门责令限期改正，并处五千元以上一万元以下罚款 -/
def parkingMisuseFineApplies
    (inUse unauthorized stopped repurposed : Bool) (amount : Nat) : Prop :=
  (inUse && unauthorized && (stopped || repurposed)) = true ∧ 5000 ≤ amount ∧ amount ≤ 10000

theorem fineHasStatutoryBounds {inUse unauthorized stopped repurposed : Bool} {amount : Nat}
    (h : parkingMisuseFineApplies inUse unauthorized stopped repurposed amount) :
    5000 ≤ amount ∧ amount ≤ 10000 := h.2

example : parkingMisuseFineApplies true true true false 5000 := by
  unfold parkingMisuseFineApplies
  decide
example : parkingMisuseFineApplies true true false true 10000 := by
  unfold parkingMisuseFineApplies
  decide
example : ¬ parkingMisuseFineApplies true true true false 10001 := by
  unfold parkingMisuseFineApplies
  decide
example : ¬ parkingMisuseFineApplies true false true false 5000 := by
  unfold parkingMisuseFineApplies
  decide
```

</details>

### [临夏回族自治州黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0)

索引公布日 2026-10-14，施行日 2026-12-01。

> 第二十一条　自治州、县（市）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，应当组织有关部门依法采取抢救性保护措施。

[第 21 条 · 目录内存续受威胁且濒临消失的黄河文化资源 · 查看 Lean 形式化](临夏回族自治州黄河文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录内存续受威胁且濒临消失的黄河文化资源。自治州、县（市）人民政府对符合所列条件的资源，应组织有关部门依法采取抢救性保护措施。 -/
def rescueProtectionDuty (listed threatened nearDisappearance : Bool) : Bool :=
  listed && threatened && nearDisappearance

theorem rescueDutyRequiresListing (threatened nearDisappearance : Bool) :
    rescueProtectionDuty false threatened nearDisappearance = false := by
  cases threatened <;> cases nearDisappearance <;> decide

example : rescueProtectionDuty true true true = true := by decide
example : rescueProtectionDuty true true false = false := by decide
```

</details>

> 第四十九条　公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其有关部门捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。捐赠人对捐赠的黄河文化设施可以依法留名纪念。

[第 49 条 · 黄河文化保护传承弘扬财产捐赠 · 查看 Lean 形式化](临夏回族自治州黄河文化保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄河文化保护传承弘扬财产捐赠。通过公益性社会团体或县级以上人民政府及其有关部门捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。 -/
inductive DonationChannel where
  | publicInterestSocialOrganization | countyOrHigherGovernmentOrDepartment | other

def coveredDonation (channel : DonationChannel) (forCulturalProtection : Bool) : Bool :=
  match channel with
  | .publicInterestSocialOrganization
  | .countyOrHigherGovernmentOrDepartment => forCulturalProtection
  | .other => false

theorem donationChannelsHaveSamePurposeRequirement (forCulturalProtection : Bool) :
    coveredDonation .publicInterestSocialOrganization forCulturalProtection =
    coveredDonation .countyOrHigherGovernmentOrDepartment forCulturalProtection := by
  rfl

example : coveredDonation .countyOrHigherGovernmentOrDepartment true = true := by decide
example : coveredDonation .other true = false := by decide
example : coveredDonation .publicInterestSocialOrganization false = false := by decide
```

</details>

> 第五十五条　本条例自2026年12月1日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e)

索引公布日 2024-04-19，施行日 2024-05-01。

> 第一条　为了健全完善立法工作机制，发挥立法的引领和推动作用，推进依法立法、科学立法、民主立法，规范立法活动，提高立法质量。根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关法律法规规定，结合自治州实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将规范立法活动与提高立法质量建模为两个并列目的。 -/
def selectedPurposes (regulatesActivity improvesQuality : Bool) : Bool :=
  regulatesActivity && improvesQuality

theorem selected_purposes_covered : selectedPurposes true true = true := rfl

example : selectedPurposes true true = true := rfl
example : selectedPurposes false true = false := rfl
```

</details>

> 第二条　本条例适用自治州人民代表大会及其常务委员会制定、修改或者废止自治条例、单行条例和地方性法规及其相关的立法活动。

[第 2 条 · 法规活动适用范围 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规活动适用范围。自治州人大或常委会修改自治条例、单行条例或地方性法规时适用。 -/
inductive AmendmentActor where
  | congress | standingCommittee | other

inductive RegulationKind where
  | autonomy | separate | local | other

def coversAmendment : AmendmentActor → RegulationKind → Bool
  | .congress, .autonomy | .congress, .separate | .congress, .local => true
  | .standingCommittee, .autonomy | .standingCommittee, .separate
  | .standingCommittee, .local => true
  | _, _ => false

theorem standing_committee_amends_separate_regulation :
    coversAmendment .standingCommittee .separate = true := rfl

example : coversAmendment .congress .local = true := rfl
example : coversAmendment .other .local = false := rfl
```

</details>

> 第六条　自治州人民代表大会及其常务委员会通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，促进科学立法、民主立法。

[第 6 条 · 促进科学立法、民主立法的明列措施 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 促进科学立法、民主立法的明列措施。识别聘请立法顾问、建立基层立法联系点和设立立法研究咨询基地三项明列措施。 -/
inductive LegislativeMeasure where
  | adviser | grassrootsContact | researchBase | other

def expresslyListed : LegislativeMeasure → Bool
  | .adviser | .grassrootsContact | .researchBase => true
  | .other => false

theorem grassroots_contact_point_is_listed :
    expresslyListed .grassrootsContact = true := rfl

example : expresslyListed .researchBase = true := rfl
example : expresslyListed .other = false := rfl
```

</details>

> 第八条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本自治州或者有关区域内实施。

[第 8 条 · 区域协同立法中的合作机关和区域协调需要 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法中的合作机关和区域协调需要。以区域协调发展需要及合作方为有关设区的市或自治州的人大或常委会为条件。 -/
inductive RegionalPartner where
  | districtCityCongress | districtCityCommittee | prefectureCongress | prefectureCommittee | other

def canFormRegionalMechanism (coordinationNeeded : Bool) : RegionalPartner → Bool
  | .districtCityCongress | .districtCityCommittee
  | .prefectureCongress | .prefectureCommittee => coordinationNeeded
  | .other => false

theorem regional_mechanism_with_city_committee :
    canFormRegionalMechanism true .districtCityCommittee = true := rfl

example : canFormRegionalMechanism true .prefectureCongress = true := rfl
example : canFormRegionalMechanism false .prefectureCongress = false := rfl
```

</details>

> 第十条　自治州内各级国家机关、政党、团体、组织以及公民均可以向人民代表大会常务委员会（以下简称常务委员会）提出立法建议项目。

[第 10 条 · 立法建议项目的提出主体和受理机关 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法建议项目的提出主体和受理机关。自治州内的国家机关、政党、团体、组织和公民均可向常委会提出。 -/
inductive ProposalSource where
  | stateOrgan | politicalParty | group | organization | citizen | other

def maySubmitToStandingCommittee (withinPrefecture : Bool) : ProposalSource → Bool
  | .stateOrgan | .politicalParty | .group | .organization | .citizen => withinPrefecture
  | .other => false

theorem local_citizen_may_submit_project :
    maySubmitToStandingCommittee true .citizen = true := rfl

example : maySubmitToStandingCommittee true .organization = true := rfl
example : maySubmitToStandingCommittee false .citizen = false := rfl
```

</details>

> 第二十三条　自治州人民代表大会闭会期间，拟提请自治州人民代表大会审议的法规案，先向常务委员会提出，经常务委员会会议依照本条例第六章的有关程序审议通过后，再提请自治州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。

[第 23 条 · 闭会期间法规案提交大会前的审议程序 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间法规案提交大会前的审议程序。先向常委会提出，常委会依第六章程序审议通过后再提请大会。 -/
def followsRecessReferral (recess submittedToCommittee approvedUnderChapterSix : Bool) :
    Bool :=
  recess && submittedToCommittee && approvedUnderChapterSix

theorem recess_referral_requires_committee_approval (submitted : Bool) :
    followsRecessReferral true submitted false = false := by
  cases submitted <;> rfl

example : followsRecessReferral true true true = true := rfl
example : followsRecessReferral true false true = false := rfl
```

</details>

> 第四十五条　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议。

[第 45 条 · 第二次审议后暂不付表决的条件 · 查看 Lean 形式化](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二次审议后暂不付表决的条件。常委会已经第二次审议，仍有重大问题需进一步研究，并经主任会议同意时可暂不表决。 -/
def mayDeferVote (secondReview majorIssueNeedsStudy chairsConsent : Bool) : Bool :=
  secondReview && majorIssueNeedsStudy && chairsConsent

theorem deferral_requires_chairs_consent (secondReview needsStudy : Bool) :
    mayDeferVote secondReview needsStudy false = false := by
  cases secondReview <;> cases needsStudy <;> rfl

example : mayDeferVote true true true = true := rfl
example : mayDeferVote true false true = false := rfl
```

</details>

### [甘肃省临夏回族自治州物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c)

国家库镜像公布日 2025-04-10，施行日 2025-05-01。

> 第二十五条　物业管理区域划定后，建设单位在销售房屋时，向买受人明示物业管理区域、前期物业服务合同、临时管理规约。

[第 25 条 · 划区后的销售明示义务 · 查看 Lean 形式化](甘肃省临夏回族自治州物业管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划区后的销售明示义务。建设单位销售时向买受人明示划定区域、前期物业服务合同和临时管理规约 -/
def propertySalesDisclosureDuty (zoneDesignated developerSelling zoneDisclosed preliminaryServiceContractDisclosed temporaryRulesDisclosed : Bool) : Bool :=
  zoneDesignated && developerSelling && zoneDisclosed && preliminaryServiceContractDisclosed && temporaryRulesDisclosed

theorem propertySalesDisclosureDutyBoundary :
    propertySalesDisclosureDuty true true true true true = true ∧ propertySalesDisclosureDuty true true true true false = false := by decide

example : propertySalesDisclosureDuty true true true true true = true := by decide
example : propertySalesDisclosureDuty true true true true false = false := by decide
```

</details>

> 第三十五条　建设单位或者物业服务人利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。
> 利用物业共用部位、共用设施设备进行经营的，应当在征得相关业主、业主大会、物业服务人的同意后，按照规定办理有关手续。业主所得收益应当主要用于补充专项维修资金，也可以按照业主大会的决定使用。
> 利用业主共有部分产生的收入，应当向业主公开，且每年不得少于一次。
> 任何单位和个人不得挪用、侵占利用业主共有部分产生的收入。利用业主共有部分产生的收入由建设单位或者物业服务人代管的，应当单独列账，接受业主、业主委员会的监督。由业主委员会自行管理的，应当接受业主、居（村）民委员会的监督。

[第 35 条 · 共有收入公开 · 查看 Lean 形式化](甘肃省临夏回族自治州物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [临夏回族自治州供热用热条例](原文/临夏回族自治州供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14801.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14025.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14026.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14017.lean#L10) · [第 5 条 · 指定主体实际经办的核对](条文补录14015.lean#L10) · [第 6 条 · 机构身份与职责记录](条文补录14017.lean#L28) · [第 7 条 · 限定方式与履行义务](条文补录14026.lean#L28) · [第 8 条 · 适用语境与履行义务](条文补录14026.lean#L45) · [第 9 条 · 完整前件与应办分支](条文补录14004.lean#L11) · [10](临夏回族自治州供热用热条例.lean#L11) · [第 11 条 · 同句分段核对义务与义务](条文补录14018.lean#L12) · [第 12 条 · 逐项要求的履行记录](条文补录14009.lean#L12) · [第 13 条 · 指定主体共同办理的核对](条文补录14015.lean#L27) · [第 14 条 · 逐项履行和适用性核对](条文补录14016.lean#L12) · [第 15 条 · 明列事项的承办核对](条文补录14011.lean#L12) · [第 16 条 · 机构身份与应办事项记录](条文补录14017.lean#L46) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [19](临夏回族自治州供热用热条例.lean#L31) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 22 条 · 转引依据与办理记录](条文补录14013.lean#L10) · [第 23 条 · 列举禁令的行为命中](条文补录14009.lean#L29) · [第 24 条 · 主语或事项与履行记录](条文补录14007.lean#L12) · [第 25 条 · 指定主体实际经办的核对](条文补录14015.lean#L44) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 27 条 · 指定主体实际经办的核对](条文补录14015.lean#L61) · [第 28 条 · 列举禁令的行为命中](条文补录14009.lean#L46) · [第 29 条 · 正向行为及其限定核对](条文补录14022.lean#L12) · [第 30 条 · 处罚条件及认定核对](条文补录14005.lean#L11) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 32 条 · 处分对象及认定核对](条文补录14005.lean#L29) · [第 33 条 · 处理依据转引核对](条文补录14005.lean#L47) · [第 34 条 · 指定主体实际经办的核对](条文补录14015.lean#L78) · [第 35 条 · 何时开始施行](条文补录14201.lean#L14) |
| [临夏回族自治州养犬管理条例](原文/临夏回族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录15001.lean#L11) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 7 条 · 职责清单中适用项目的记录](条文补录14009.lean#L63) · [8](临夏回族自治州养犬管理条例.lean#L53) · [第 9 条 · 机构身份与职责记录](条文补录14017.lean#L64) · [第 10 条 · 首项核对明列职责](条文补录17501.lean#L12) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 适用语境与行使权利](条文补录14026.lean#L62) · [第 14 条 · 指定主体实际经办的核对](条文补录14015.lean#L95) · [15](临夏回族自治州养犬管理条例.lean#L72) · [16](临夏回族自治州养犬管理条例.lean#L86) · [17](临夏回族自治州养犬管理条例.lean#L101) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [20](临夏回族自治州养犬管理条例.lean#L11) · [第 21 条 · 制度运行与推行核对](条文补录14014.lean#L11) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 23 条 · 完整前件与应办分支](条文补录14004.lean#L28) · [24](临夏回族自治州养犬管理条例.lean#L115) · [第 25 条 · 适用语境与履行义务](条文补录14026.lean#L79) · [第 26 条 · 义务和禁令分句分别核对](条文补录14027.lean#L12) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 28 条 · 完整前件与应办分支](条文补录14004.lean#L45) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 30 条 · 禁令和义务分句分别核对](条文补录14027.lean#L28) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 33 条 · 正向行为及其限定核对](条文补录14802.lean#L12) · [第 34 条 · 应为事项正反记录核对](条文补录14003.lean#L12) · [35](临夏回族自治州养犬管理条例.lean#L129) · [第 36 条 · 两项措施逐项核对](条文补录14019.lean#L12) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 38 条 · 适用语境与履行义务](条文补录14026.lean#L96) · [第 39 条 · 直接禁止行为](条文补录14024.lean#L13) · [第 40 条 · 并列主体的禁止行为](条文补录14021.lean#L11) · [41](临夏回族自治州养犬管理条例.lean#L143) · [第 42 条 · 责令事项及前提核对](条文补录14005.lean#L65) · [第 43 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 44 条 · 责令事项及前提核对](条文补录14005.lean#L83) · [45](临夏回族自治州养犬管理条例.lean#L29) · [第 46 条 · 完整前件与适用依据分支](条文补录14004.lean#L62) · [第 47 条 · 处分对象及认定核对](条文补录14005.lean#L101) · [第 48 条 · 本法规术语与完整定义的双向比对](条文补录14012.lean#L12) · [第 49 条 · 何时开始施行](条文补录14201.lean#L28) |
| [临夏回族自治州古树名木保护管理条例](原文/临夏回族自治州古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L29) · [第 2 条 · 转引依据与办理记录](条文补录14013.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14012.lean#L30) · [第 4 条 · 本法规术语与完整定义的双向比对](条文补录14012.lean#L48) · [第 5 条 · 本法规术语与完整定义的双向比对](条文补录14012.lean#L66) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14026.lean#L113) · [第 9 条 · 适用语境与行使权利](条文补录14026.lean#L130) · [第 10 条 · 机构身份与应办事项记录](条文补录14017.lean#L82) · [第 11 条 · 适用语境与选择办理](条文补录14026.lean#L147) · [第 12 条 · 适用语境与履行义务](条文补录14026.lean#L164) · [第 13 条 · 指定事件之后的办理记录](条文补录14010.lean#L10) · [第 14 条 · 机构身份与应办事项记录](条文补录14017.lean#L100) · [第 15 条 · 指定主体实际经办的核对](条文补录14015.lean#L112) · [第 16 条 · 并列主体的禁止行为](条文补录14021.lean#L26) · [17](临夏回族自治州古树名木保护管理条例.lean#L11) · [第 18 条 · 适用语境与履行义务](条文补录14026.lean#L181) · [第 19 条 · 适用语境与履行义务](条文补录14026.lean#L198) · [第 20 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 22 条 · 指定主体实际经办的核对](条文补录14015.lean#L129) · [23](临夏回族自治州古树名木保护管理条例.lean#L75) · [第 24 条 · 明列经办方与办理记录](条文补录14001.lean#L27) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 26 条 · 机构身份与应办事项记录](条文补录14017.lean#L118) · [第 27 条 · 适用语境与履行义务](条文补录14026.lean#L215) · [28](临夏回族自治州古树名木保护管理条例.lean#L40) · [第 29 条 · 责令事项及前提核对](条文补录14005.lean#L119) · [第 30 条 · 处罚条件及认定核对](条文补录14005.lean#L137) · [第 31 条 · 处罚条件及认定核对](条文补录14005.lean#L155) · [第 32 条 · 责令事项及前提核对](条文补录14005.lean#L173) · [第 33 条 · 责令事项及前提核对](条文补录14005.lean#L191) · [第 34 条 · 处理依据转引核对](条文补录14005.lean#L209) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 36 条 · 处罚条件及认定核对](条文补录14005.lean#L227) · [第 37 条 · 处分对象及认定核对](条文补录14005.lean#L245) · [第 38 条 · 完整前件与适用依据分支](条文补录14004.lean#L79) · [第 39 条 · 转引依据与办理记录](条文补录14013.lean#L42) · [第 40 条 · 何时开始施行](条文补录14201.lean#L45) |
| [临夏回族自治州城市机动车停车管理条例](原文/临夏回族自治州城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L47) · [第 2 条 · 转引依据与办理记录](条文补录14013.lean#L58) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14012.lean#L84) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 机构身份与应办事项记录](条文补录14017.lean#L136) · [第 6 条 · 指定主体实际经办的核对](条文补录14015.lean#L146) · [第 7 条 · 并列主体的权利行使](条文补录14021.lean#L41) · [第 8 条 · 适用语境与履行义务](条文补录14026.lean#L232) · [第 9 条 · 适用语境与履行义务](条文补录14026.lean#L249) · [第 10 条 · 机构身份与应办事项记录](条文补录14017.lean#L154) · [第 11 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 12 条 · 适用语境与履行义务](条文补录14026.lean#L266) · [第 13 条 · 适用语境与履行义务](条文补录14026.lean#L283) · [14](临夏回族自治州城市机动车停车管理条例.lean#L11) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 16 条 · 完整前件与应办分支](条文补录14004.lean#L96) · [第 17 条 · 完整前件与可选分支](条文补录14004.lean#L113) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 20 条 · 适用语境与履行义务](条文补录14026.lean#L300) · [第 21 条 · 适用语境与履行义务](条文补录14026.lean#L317) · [第 22 条 · 指定主体实际经办的核对](条文补录14015.lean#L163) · [第 23 条 · 转引依据与办理记录](条文补录14013.lean#L74) · [第 24 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 25 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 26 条 · 适用语境与禁止行为](条文补录14026.lean#L334) · [第 27 条 · 同句分段核对禁止与禁止](条文补录14018.lean#L30) · [第 28 条 · 报请批准或通过与结果记录](条文补录14023.lean#L13) · [第 29 条 · 完整前件与行权分支](条文补录14004.lean#L130) · [第 30 条 · 工作措施与目标分列核对](条文补录14019.lean#L31) · [第 31 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 34 条 · 责令事项及前提核对](条文补录14005.lean#L263) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 36 条 · 责令事项及前提核对](条文补录14005.lean#L281) · [37](临夏回族自治州城市机动车停车管理条例.lean#L29) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 39 条 · 处分对象及认定核对](条文补录14005.lean#L299) · [第 40 条 · 处理依据转引核对](条文补录14005.lean#L317) · [第 41 条 · 何时开始施行](条文补录14201.lean#L59) |
| [临夏回族自治州黄河文化保护条例](原文/临夏回族自治州黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录14006.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录14015.lean#L180) · [第 4 条 · 机构身份与应办事项记录](条文补录14017.lean#L172) · [第 5 条 · 指定主体实际经办的核对](条文补录14015.lean#L197) · [第 6 条 · 机构身份与应办事项记录](条文补录14017.lean#L190) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 9 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 10 条 · 可选行为及其限定核对](条文补录14022.lean#L28) · [第 11 条 · 适用语境与履行义务](条文补录14026.lean#L351) · [第 12 条 · 并列主体的禁止行为](条文补录14021.lean#L56) · [第 13 条 · 适用语境与履行义务](条文补录14026.lean#L368) · [第 14 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 15 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 16 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 17 条 · 适用语境与履行义务](条文补录14026.lean#L385) · [第 18 条 · 适用语境与履行义务](条文补录14026.lean#L402) · [第 19 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 20 条 · 指定主体实际经办的核对](条文补录14015.lean#L214) · [21](临夏回族自治州黄河文化保护条例.lean#L11) · [第 22 条 · 适用语境与履行义务](条文补录14026.lean#L419) · [第 23 条 · 两项措施逐项核对](条文补录14019.lean#L50) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 25 条 · 适用语境与选择办理](条文补录14026.lean#L436) · [第 26 条 · 两项措施逐项核对](条文补录14019.lean#L69) · [第 27 条 · 适用语境与履行义务](条文补录14026.lean#L453) · [第 28 条 · 转引依据与办理记录](条文补录14013.lean#L90) · [第 29 条 · 指定主体实际经办的核对](条文补录14015.lean#L231) · [第 30 条 · 适用语境与履行义务](条文补录14026.lean#L470) · [第 31 条 · 指定主体实际经办的核对](条文补录14015.lean#L248) · [第 32 条 · 适用语境与履行义务](条文补录14026.lean#L487) · [第 33 条 · 同一义务下的连续要求记录](条文补录14002.lean#L147) · [第 34 条 · 同一义务下的连续要求记录](条文补录14002.lean#L164) · [第 35 条 · 指定主体共同办理的核对](条文补录14015.lean#L265) · [第 36 条 · 转引依据与办理记录](条文补录14013.lean#L106) · [第 37 条 · 指定主体共同办理的核对](条文补录14015.lean#L282) · [第 38 条 · 指定主体共同办理的核对](条文补录14015.lean#L299) · [第 39 条 · 指定主体共同办理的核对](条文补录14015.lean#L316) · [第 40 条 · 指定主体共同办理的核对](条文补录14015.lean#L333) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 42 条 · 同一义务下的连续要求记录](条文补录14002.lean#L181) · [第 43 条 · 适用语境与履行义务](条文补录14026.lean#L504) · [第 44 条 · 同一义务下的连续要求记录](条文补录14002.lean#L198) · [第 45 条 · 转引依据与办理记录](条文补录14013.lean#L122) · [第 46 条 · 适用语境与禁止行为](条文补录14026.lean#L521) · [第 47 条 · 同一义务下的连续要求记录](条文补录14002.lean#L215) · [第 48 条 · 两项政策用词核对](条文补录14020.lean#L10) · [49](临夏回族自治州黄河文化保护条例.lean#L26) · [第 50 条 · 同一义务下的连续要求记录](条文补录14002.lean#L232) · [第 51 条 · 适用语境与行使权利](条文补录14026.lean#L538) · [第 52 条 · 同句分段核对义务与义务](条文补录14018.lean#L48) · [第 53 条 · 处理依据转引核对](条文补录14005.lean#L335) · [第 54 条 · 处分对象及认定核对](条文补录14005.lean#L353) · [55](施行日期.lean#L1) |
| [甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例](原文/甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e) | 49 | [1](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [2](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L24) · [第 3 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [6](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L47) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [8](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L65) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [10](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L84) · [第 11 条 · 社会公开](条文补录1201.lean#L13) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 办理程度核对](条文补录2501.lean#L13) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 16 条 · 决定审批主体](条文补录2201.lean#L12) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 18 条 · 可选行为记录](条文补录9901.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 条件义务](条文补录401.lean#L15) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [23](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L102) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L13) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 30 条 · 听取职责核对](条文补录2801.lean#L26) · [第 31 条 · 派员职责核对](条文补录2801.lean#L39) · [第 32 条 · 过半数](条文补录101.lean#L13) · [第 33 条 · 期限余量](数值规则.lean#L11) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 37 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 报告报送要求](条文补录2401.lean#L24) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L110) · [45](甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.lean#L118) · [第 46 条 · 日数余量](条文补录001.lean#L14) · [第 47 条 · 条件义务](条文补录401.lean#L41) · [第 48 条 · 直接负责事项](条文补录801.lean#L11) · [第 49 条 · 何时开始施行](条文补录14201.lean#L73) |
| [甘肃省临夏回族自治州物业管理条例](原文/甘肃省临夏回族自治州物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 并列六项任务](条文补录1101.lean#L13) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 8 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 9 条 · 日数余量](条文补录001.lean#L28) · [第 10 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 11 条 · 数量上限](条文补录101.lean#L26) · [第 12 条 · 全部条件](条文补录001.lean#L49) · [第 13 条 · 任一情形](条文补录001.lean#L65) · [第 14 条 · 数量下限](条文补录101.lean#L39) · [第 15 条 · 日数余量](条文补录001.lean#L84) · [第 16 条 · 义务](行为规范001.lean#L23) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 日数余量](条文补录001.lean#L101) · [第 19 条 · 并列义务](条文补录401.lean#L67) · [第 20 条 · 禁止行为](条文补录001.lean#L114) · [第 21 条 · 任一情形](条文补录001.lean#L132) · [第 22 条 · 日数余量](条文补录001.lean#L150) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 24 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [25](甘肃省临夏回族自治州物业管理条例.lean#L44) · [第 26 条 · 任一情形](条文补录001.lean#L172) · [第 27 条 · 分项义务](条文补录301.lean#L52) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 29 条 · 清单义务适用](条文补录2001.lean#L13) · [第 30 条 · 并列义务](条文补录401.lean#L80) · [第 31 条 · 条件义务](条文补录401.lean#L93) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L27) · [第 34 条 · 分项义务](条文补录301.lean#L75) · [35](甘肃省临夏回族自治州物业管理条例.lean#L12) · [第 36 条 · 提前量](条文补录101.lean#L50) · [第 37 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 39 条 · 两项禁止](条文补录601.lean#L14) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 42 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 43 条 · 两项禁止](条文补录601.lean#L27) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 45 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 47 条 · 办理管理主体](条文补录2201.lean#L25) · [第 48 条 · 及时办理](条文补录1201.lean#L26) · [第 49 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 50 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 53 条 · 罚款区间](条文补录001.lean#L191) · [第 54 条 · 罚款区间](条文补录001.lean#L204) · [第 55 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 56 条 · 任一情形](条文补录001.lean#L217) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 58 条 · 何时开始施行](条文补录14201.lean#L90) |
