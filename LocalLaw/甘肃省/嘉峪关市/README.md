# 嘉峪关市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 7 件**　共归档 7 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 320 / 320 个可计条号，其中 313 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [嘉峪关市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41)

索引公布日 2021-04-20，施行日 2021-07-01。

> 第二条　本市行政区域内犬只的饲养、登记、经营、免疫、检疫、收容及其他管理活动，适用本条例。
> 公安机关、应急管理部门以及动物园、专业表演团体、科研机构等单位因工作需要饲养犬只的，不适用本条例。

[第 2 条 · 地域与公务例外 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与公务例外。本市行政区域内犬只管理活动适用，指定单位因工作需要饲养的例外。 -/
def dogRulesApply (inCity outsideWorkDogException : Bool) : Bool := inCity && outsideWorkDogException
theorem dogRulesApplyBoundary (v : Bool) : dogRulesApply v true = v := by cases v <;> rfl
example : dogRulesApply true true = true := by decide
example : dogRulesApply false true = false := by decide
```

</details>

> 第五条　鼓励符合条件的犬只经营诊疗机构、动物保护组织参与养犬登记、犬只免疫和收治等工作；鼓励志愿者组织和志愿者参与养犬管理活动。
> 养犬管理职责

[第 5 条 · 志愿者参与 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿者参与。鼓励志愿者组织和志愿者参与养犬管理活动。 -/
def volunteerEncouraged (volunteerGroup individualVolunteer : Bool) : Bool := volunteerGroup || individualVolunteer
theorem volunteerEncouragedBoundary (v : Bool) : volunteerEncouraged v false = v := by cases v <;> rfl
example : volunteerEncouraged true false = true := by decide
example : volunteerEncouraged false false = false := by decide
```

</details>

> 第六条　公安机关是养犬管理工作的主管部门，负责犬只扰民伤人事件处置、禁养犬处置、犬牌、犬证和电子标识制作，公布举报、投诉电话并受理处理举报等工作。

[第 6 条 · 公安机关投诉职责 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关投诉职责。公安机关负责公布举报投诉电话并受理处理举报。 -/
def complaintDutiesMet (phonePublished reportsHandled : Bool) : Bool := phonePublished && reportsHandled
theorem complaintDutiesMetBoundary (v : Bool) : complaintDutiesMet v true = v := by cases v <;> rfl
example : complaintDutiesMet true true = true := by decide
example : complaintDutiesMet false true = false := by decide
```

</details>

> 第十一条　卫生健康部门负责人患狂犬病防治、健康教育等工作。

[第 11 条 · 健康教育 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康教育。卫生健康部门负责健康教育。 -/
def educationAssigned (healthDepartment healthEducation : Bool) : Bool := healthDepartment && healthEducation
theorem educationAssignedBoundary (v : Bool) : educationAssigned v true = v := by cases v <;> rfl
example : educationAssigned true true = true := by decide
example : educationAssigned false true = false := by decide
```

</details>

> 第十三条　居民委员会、村民委员会、业主委员会、物业服务企业协助做好养犬管理工作，制定养犬行为公约并监督实施，开展依法养犬、文明养犬宣传，引导、督促养犬人遵守养犬行为规范。

[第 13 条 · 养犬公约 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬公约。所列基层主体制定养犬行为公约并监督实施。 -/
def conventionDutiesMet (conventionMade implementationSupervised : Bool) : Bool := conventionMade && implementationSupervised
theorem conventionDutiesMetBoundary (v : Bool) : conventionDutiesMet v true = v := by cases v <;> rfl
example : conventionDutiesMet true true = true := by decide
example : conventionDutiesMet false true = false := by decide
```

</details>

> 第十四条　实行犬只狂犬病免疫制度。犬只出生满三个月或者免疫有效期满前三十日内，养犬人应当将饲养的犬只送农业农村部门确定的免疫接种点注射狂犬疫苗，取得犬只免疫证明。

[第 14 条 · 行政认定及凭证 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政认定及凭证。条文要求送指定接种点并取得免疫证明，仅核验行政认定及凭证。 -/
def dogCertificateCriteria (designatedSite certificateObtained : Bool) : Bool := designatedSite && certificateObtained
theorem dogCertificateCriteriaBoundary (v : Bool) : dogCertificateCriteria v true = v := by cases v <;> rfl
example : dogCertificateCriteria true true = true := by decide
example : dogCertificateCriteria false true = false := by decide
```

</details>

> 第二十二条　饲养犬只应当遵守有关法律、法规和规章，尊重社会公德，遵守公共秩序，不得伤害他人，不得干扰他人正常生活，不得破坏环境卫生和公共设施，不得占用住宅小区绿地、楼道、房顶等公用区域，不得虐待或者遗弃饲养的犬只。

[第 22 条 · 公用区域和正常生活 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公用区域和正常生活。不得占用小区公用区域，不得干扰他人正常生活。 -/
def commonAreaDutiesMet (noOccupation noDisruption : Bool) : Bool := noOccupation && noDisruption
theorem commonAreaDutiesMetBoundary (v : Bool) : commonAreaDutiesMet v true = v := by cases v <;> rfl
example : commonAreaDutiesMet true true = true := by decide
example : commonAreaDutiesMet false true = false := by decide
```

</details>

> 第三十一条　犬只收容场所应当建立犬只分类处置制度，对无主、弃养、收容的健康犬只,允许单位和个人进行领养、认养；对感染、疑似感染狂犬病或者其他传染病的犬只，依法进行处理；超过三十日无人认领、领养、认养的犬只，视为无主犬只，予以处置。

[第 31 条 · 无人认领领养认养的犬只 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无人认领领养认养的犬只。超过三十日无人认领、领养、认养的，视为无主。 -/
def ownerlessWaitingElapsed (n : Nat) := decide (30 < n)
theorem ownerlessWaitingElapsedBoundary : ownerlessWaitingElapsed 30 = false := by decide
example : ownerlessWaitingElapsed 31 = true := by decide
example : ownerlessWaitingElapsed 29 = false := by decide
```

</details>

> 第三十三条　养犬人、犬只经营诊疗机构发现犬只感染、疑似感染狂犬病或者其他传染病的，应当报告农业农村部门依法进行处理，不得擅自处置。

[第 33 条 · 报告及处置程序 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告及处置程序。发现条文规定情形时，应报告农业农村部门且不得擅自处置。 -/
def requiredReportCompliant (reportedToAgriculturalDepartment noSelfDisposal : Bool) : Bool := reportedToAgriculturalDepartment && noSelfDisposal
theorem requiredReportCompliantBoundary (v : Bool) : requiredReportCompliant v true = v := by cases v <;> rfl
example : requiredReportCompliant true true = true := by decide
example : requiredReportCompliant false true = false := by decide
```

</details>

> 第三十六条　违反本条例第十五条第二款规定，未经登记饲养犬只的，由公安机关责令限期办理登记，每只处二百元罚款；逾期未补办登记的，每只处五百元罚款，并收容犬只。
> 违反本条例第十五条第三款规定，饲养禁养犬的，由公安机关每只处一千元罚款，并收容犬只。

[第 36 条 · 未登记饲养罚款 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未登记饲养罚款。仅取第一款。外部确认未经登记饲养及逾期仍未补办的事实，分别核对初次处罚和逾期处罚的每只金额，不计算两次累计金额。 -/
def unregisteredFine (unregistered overdueAndStillUnregistered : Bool) : Option Nat :=
  if !unregistered then none else if overdueAndStillUnregistered then some 500 else some 200

theorem unregisteredFineBoundary : unregisteredFine true true = some 500 := rfl

example : unregisteredFine true false = some 200 := rfl
example : unregisteredFine false false = none := rfl
example : unregisteredFine true true ≠ some 200 := by decide
```

</details>

> 第三十七条　违反本条例第十六条第一款规定，饲养犬只超过限养数量的，由公安机关每只处二百元罚款，并收容超养的犬只。

[第 37 条 · 超养罚款 · 查看 Lean 形式化](嘉峪关市养犬管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超养罚款。按超养犬只每只二百元计算。 -/
def excessDogFine (n : Nat) := n * 200
theorem excessDogFineBoundary : excessDogFine 1 = 200 := by decide
example : excessDogFine 2 = 400 := by decide
example : excessDogFine 0 ≠ 200 := by decide
```

</details>

### [嘉峪关市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　市容和环境卫生管理工作实行统一领导、分级负责、条块结合、部门协同、公众参与和社会监督相结合的原则。

[第 3 条 · 公众参与和社会监督 · 查看 Lean 形式化](嘉峪关市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众参与和社会监督。管理原则结合公众参与和社会监督。 -/
def publicPrinciplesMet (publicParticipation socialOversight : Bool) : Bool := publicParticipation && socialOversight
theorem publicPrinciplesMetBoundary (v : Bool) : publicPrinciplesMet v true = v := by cases v <;> rfl
example : publicPrinciplesMet true true = true := by decide
example : publicPrinciplesMet false true = false := by decide
```

</details>

> 第十九条　道路路面和人行步道应当保持平整，路牙及无障碍设施应当保持完好，立交桥、过街天桥、地下过街通道应当保持整洁，城市道路和桥梁上设置的隔离、防护、隔音、照明、排水等设施应当整洁有效。

[第 19 条 · 路面和无障碍设施 · 查看 Lean 形式化](嘉峪关市市容和环境卫生管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 路面和无障碍设施。路面和人行步道应平整，路牙和无障碍设施应完好。 -/
def surfaceAndAccessCompliant (surfacesEven curbsAndAccessIntact : Bool) : Bool := surfacesEven && curbsAndAccessIntact
theorem surfaceAndAccessCompliantBoundary (v : Bool) : surfaceAndAccessCompliant v true = v := by cases v <;> rfl
example : surfaceAndAccessCompliant true true = true := by decide
example : surfaceAndAccessCompliant false true = false := by decide
```

</details>

> 第二十二条　道路两侧和景观区域临街建（构）筑物的隔离设施，应当按照城市容貌标准的要求，选用通透、透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，并保持整洁、美观。

[第 22 条 · 隔离设施 · 查看 Lean 形式化](嘉峪关市市容和环境卫生管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隔离设施。按城市容貌标准选用隔离设施并保持整洁美观。 -/
def dividerCompliant (selectionMeetsStandard cleanAndAttractive : Bool) : Bool := selectionMeetsStandard && cleanAndAttractive
theorem dividerCompliantBoundary (v : Bool) : dividerCompliant v true = v := by cases v <;> rfl
example : dividerCompliant true true = true := by decide
example : dividerCompliant false true = false := by decide
```

</details>

> 第三十九条　环境卫生设施应当由其使用者、管理者或者所有者负责维护、保养，使用者、管理者或者所有者应当保持设施的完好洁净，定期保养、维修、更新，保证正常使用。

[第 39 条 · 环境卫生设施维护 · 查看 Lean 形式化](嘉峪关市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生设施维护。设施应保持完好洁净并定期保养、维修、更新。 -/
def sanitationCareCompliant (intactAndClean periodicCareDone : Bool) : Bool := intactAndClean && periodicCareDone
theorem sanitationCareCompliantBoundary (v : Bool) : sanitationCareCompliant v true = v := by cases v <;> rfl
example : sanitationCareCompliant true true = true := by decide
example : sanitationCareCompliant false true = false := by decide
```

</details>

### [嘉峪关市物业服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6)

索引公布日 2024-06-19，施行日 2024-07-01。

> 第三条　物业服务管理纳入社区治理体系，坚持党委领导、政府主导、居民自治、多方参与、协商共建、科技支撑的工作格局。建立健全社区、村党组织领导下居民委员会、村民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的党建引领下的治理架构。

[第 3 条 · 社区治理 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区治理。物业服务管理纳入社区治理体系，并建立由社区、村党组织领导的共同参与治理架构。 -/
def propertyGovernanceCompliant (communityGovernanceInclusion partyLedJointGovernance : Bool) : Bool := communityGovernanceInclusion && partyLedJointGovernance
theorem propertyGovernanceCompliantBoundary (v : Bool) : propertyGovernanceCompliant v true = v := by cases v <;> rfl
example : propertyGovernanceCompliant true true = true := by decide
example : propertyGovernanceCompliant false true = false := by decide
```

</details>

> 第六条　市人民政府相关主管部门，按照各自职责负责物业服务管理活动相关监督管理工作：
> （一）发展和改革部门负责完善物业服务收费价格政策，会同相关部门制定普通住宅小区（含保障性住房）物业服务收费标准；
> （二）市场监督管理部门负责指导查处物业服务价格收费违法违规行为和特种设备安全监督管理工作；
> （三）公安机关负责监督检查治安管理等相关工作；
> （四）应急管理部门负责监督管理消防工作；消防救援机构负责指导和督促落实消防安全责任，依法开展消防监督检查；
> （五）城管执法部门负责查处违法搭建建筑物、构筑物和侵占、毁坏公共绿地、树木和绿化设施的行为；
> （六）环境卫生管理部门负责处置生活垃圾，查处违反环境卫生管理规定的行为；
> （七）其他主管部门按照各自职责，依法进行监督管理。

[第 6 条 · 发展和改革部门职责 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展和改革部门职责。发展和改革部门完善收费价格政策并会同相关部门制定普通住宅小区收费标准。 -/
def pricingDutiesMet (pricingPolicyImproved standardsJointlySet : Bool) : Bool := pricingPolicyImproved && standardsJointlySet
theorem pricingDutiesMetBoundary (v : Bool) : pricingDutiesMet v true = v := by cases v <;> rfl
example : pricingDutiesMet true true = true := by decide
example : pricingDutiesMet false true = false := by decide
```

</details>

> 第十条　有以下情形之一的，可以将其确定为一个物业服务管理区域，并由一个物业服务人实施物业服务管理：
> （一）属于独立封闭式小区的；
> （二）处于同一街区或者位置相邻的；
> （三）配套设施设备可以共享的；
> （四）商贸、办公、医院、学校、工厂、仓储等非住宅物业及单幢商住楼宇具有独立共用设施设备，并能够封闭管理的；
> （五）其他可以整合成一个物业服务管理区域的。
> 根据前款第二项、第三项和第五项确定的物业服务管理区域，建筑物规模一般不小于三万平方米。

[第 10 条 · 建筑规模一般标准 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑规模一般标准。对第二、三、五项确定的管理区域，一般不小于三万平方米。 -/
def ordinaryAreaThreshold (n : Nat) := decide (30000 ≤ n)
theorem ordinaryAreaThresholdBoundary : ordinaryAreaThreshold 30000 = true := by decide
example : ordinaryAreaThreshold 32000 = true := by decide
example : ordinaryAreaThreshold 29999 = false := by decide
```

</details>

> 第二十七条　业主委员会委员候选人通过下列方式产生：
> （一）社区、镇党组织推荐；
> （二）居民委员会、村民委员会推荐；
> （三）业主自荐或者联名推荐。
> 筹备组根据业主委员会委员候选人产生办法从推荐的人员中确定业主委员会委员候选人名单。

[第 27 条 · 候选名单 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选名单。筹备组按候选人产生办法，从推荐人员中确定候选名单。 -/
def nomineeSelectionCompliant (fromRecommendedPeople followsSelectionProcedure : Bool) : Bool := fromRecommendedPeople && followsSelectionProcedure
theorem nomineeSelectionCompliantBoundary (v : Bool) : nomineeSelectionCompliant v true = v := by cases v <;> rfl
example : nomineeSelectionCompliant true true = true := by decide
example : nomineeSelectionCompliant false true = false := by decide
```

</details>

> 第四十八条　物业服务人应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：
> （一）提供物业服务符合国家和省、市规定的标准、规范；
> （二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
> （三）定期听取业主大会、业主委员会、物业管理委员会、业主的意见和建议，接受监督，改进和完善服务；
> （四）对改变小区原景观面貌、违法建设、违规出租房屋、违规停放电动车及充电、占用消防通道等行为进行劝阻、制止，劝阻、制止无效的，及时报告有关部门；
> （五）制定服务管理区域的消防安全制度，落实消防安全责任，开展防火检查、巡查，消除火灾隐患，保障疏散通道、安全出口、消防车通道畅通，对消防车通道实行标志和标线标识管理，接入消防物联网，确保消防设施、器材以及消防安全标志完好有效，组织消防安全宣传，制定灭火和应急疏散预案并定期组织演练；
> （六）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告，配合供能运营单位开展入户排查工作，协调隐患排除工作；
> （七）对业主、物业使用人违反临时管理规约、管理规约的行为进行劝阻、制止，并及时报告业主委员会或者物业管理委员会；
> （八）不得泄露在物业服务活动中获取的业主信息；
> （九）引导业主正确使用生活垃圾分类设施，做好生活垃圾分类管理工作；
> （十）配合街道办事处、镇人民政府、行政执法机关和居民委员会、村民委员会做好物业服务管理相关工作；
> （十一）协调、落实业主大会、业主委员会、物业管理委员会做出的决定。

[第 48 条 · 服务标准和听取意见 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务标准和听取意见。物业服务应符合规定标准规范，物业服务人应定期听取意见和建议。 -/
def standardsAndConsultationMet (meetsServiceStandards regularlyHearsFeedback : Bool) : Bool := meetsServiceStandards && regularlyHearsFeedback
theorem standardsAndConsultationMetBoundary (v : Bool) : standardsAndConsultationMet v true = v := by cases v <;> rfl
example : standardsAndConsultationMet true true = true := by decide
example : standardsAndConsultationMet false true = false := by decide
```

</details>

> 第四十九条　物业服务人可以将物业服务合同中的专项服务事项委托给专业服务企业，但不得将物业服务合同约定的全部事项一并委托给他人。

[第 49 条 · 专项服务委托 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项服务委托。可委托专业企业提供专项服务，不得一并委托全部合同事项。 -/
def serviceDelegationAllowed (specializedToProfessional notAllMattersDelegated : Bool) : Bool := specializedToProfessional && notAllMattersDelegated
theorem serviceDelegationAllowedBoundary (v : Bool) : serviceDelegationAllowed v true = v := by cases v <;> rfl
example : serviceDelegationAllowed true true = true := by decide
example : serviceDelegationAllowed false true = false := by decide
```

</details>

> 第六十三条　业主、物业使用人应当遵守法律、法规和规章的规定以及临时管理规约、管理规约的约定，按照规划用途合理、安全使用物业，不得实施下列行为：
> （一）擅自变动房屋建筑主体和承重结构；
> （二）擅自改变物业服务管理区域内按照规划建设的公共建筑和共用设施用途；
> （三）擅自占用、挖掘物业服务管理区域内道路、场地，损害业主共同利益；
> （四）擅自利用共有部位、共用设施设备进行经营；
> （五）违法搭建建筑物、构筑物；
> （六）违反国家规定，制造、储存、使用、处置爆炸性、毒害性、放射性、腐蚀性物质或者传染病病原体等危险物质；
> （七）电动自行车、电动摩托车、电动平衡车及其蓄电池在室内公共区域、疏散走道、楼梯间、安全出口或者室内停放、充电；
> （八）擅自拆改供暖、燃气管道和设施；
> （九）从建筑物中抛掷物品；
> （十）制造、发出超标噪声；
> （十一）侵占绿地、毁坏绿化植物和绿化设施；
> （十二）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距，占用、堵塞、封闭疏散通道、安全出口、消防车通道；
> （十三）违反规定出租房屋；
> （十四）其他违反法律、法规的行为。
> 发生以上行为的，利害关系人有权投诉、举报；业主委员会或者物业管理委员会、物业服务人应当及时劝阻；劝阻无效的，应当向有关部门报告。

[第 63 条 · 劝阻无效后的报告 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻无效后的报告。对于所列行为，劝阻无效的应报告有关部门。 -/
def reportRequiredAfterDiscouragement (listedViolation discouragementIneffective : Bool) : Bool := listedViolation && discouragementIneffective
theorem reportRequiredAfterDiscouragementBoundary (v : Bool) : reportRequiredAfterDiscouragement v true = v := by cases v <;> rfl
example : reportRequiredAfterDiscouragement true true = true := by decide
example : reportRequiredAfterDiscouragement false true = false := by decide
```

</details>

> 第六十八条　物业服务人应当对物业服务管理区域内的电梯、消防设施等易于发生安全风险的设施设备和部位加强日常巡查和专业维保；采取必要的安全保障措施，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落。

[第 68 条 · 巡查与维保 · 查看 Lean 形式化](嘉峪关市物业服务管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡查与维保。物业服务人应加强易发生风险的设施设备和部位的日常巡查和专业维保。 -/
def facilityUpkeepDutiesMet (routineInspection professionalMaintenance : Bool) : Bool := routineInspection && professionalMaintenance
theorem facilityUpkeepDutiesMetBoundary (v : Bool) : facilityUpkeepDutiesMet v true = v := by cases v <;> rfl
example : facilityUpkeepDutiesMet true true = true := by decide
example : facilityUpkeepDutiesMet false true = false := by decide
```

</details>

### [嘉峪关市立法条例](https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa)

按索引 2025-06-23 公布版本，2025-07-01 施行。

> 第三十四条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见，听取意见可以采取座谈会、论证会、书面征询等多种形式。
> 常务委员会工作机构应当将法规草案发送有关机关、组织、基层立法联系点和相关领域的人大代表、专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](嘉峪关市立法条例.lean#L13)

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

### [嘉峪关市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第六条　鼓励和支持开展绿化科学研究，促进绿化科技成果的转化应用，采用先进节水技术，研究推广有害生物防治技术，提高本市绿化水平。

[第 6 条 · 绿化科研与科技成果转化 · 查看 Lean 形式化](嘉峪关市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化科研与科技成果转化。绿化科学研究和绿化科技成果转化应用属于鼓励支持的事项。 -/
inductive GreeningActivity where
  | scientificResearch | researchApplication | unrelated
  deriving DecidableEq

def withinResearchAndApplication (activity : GreeningActivity) : Bool :=
  match activity with
  | .scientificResearch | .researchApplication => true
  | .unrelated => false

theorem research_and_application_encouraged (activity : GreeningActivity) :
    withinResearchAndApplication activity = true ↔
      activity = .scientificResearch ∨ activity = .researchApplication := by
  cases activity <;> decide

example : withinResearchAndApplication .researchApplication = true := by decide
example : withinResearchAndApplication .unrelated = false := by decide
```

</details>

> 第九条　任何单位和个人都有享受良好绿化环境的权利，有保护绿化成果的义务。

[第 9 条 · 单位和个人的绿化环境权利与保护义务 · 查看 Lean 形式化](嘉峪关市绿化条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人的绿化环境权利与保护义务。单位和个人都享有良好绿化环境的权利，并负有保护绿化成果的义务。 -/
inductive GreeningSubject where
  | unit | individual | outsideScope
  deriving DecidableEq

def greeningRightAndDutyApply (subject : GreeningSubject) : Bool :=
  match subject with
  | .unit | .individual => true
  | .outsideScope => false

theorem right_and_duty_cover_units_and_individuals (subject : GreeningSubject) :
    greeningRightAndDutyApply subject = true ↔
      subject = .unit ∨ subject = .individual := by
  cases subject <;> decide

example : greeningRightAndDutyApply .individual = true := by decide
example : greeningRightAndDutyApply .outsideScope = false := by decide
```

</details>

> 第三十七条　因不可抗力致使树木倾斜危及管线安全时，管线管理单位可以先行扶正或者砍伐树木，但是，应当及时报告绿化行政主管部门和绿地管理单位。

[第 37 条 · 管线管理单位先行处置后的报告 · 查看 Lean 形式化](嘉峪关市绿化条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线管理单位先行处置后的报告。因不可抗力致使树木倾斜危及管线安全时，管线管理单位先行扶正或砍伐的，须及时报告绿化行政主管部门和绿地管理单位。 -/
def priorActionReportSatisfied
    (forceMajeureCausedTilt threatensPipeline priorAction reportedToAuthority
      reportedToManager : Bool) : Bool :=
  !(forceMajeureCausedTilt && threatensPipeline && priorAction) ||
    (reportedToAuthority && reportedToManager)

theorem both_reports_required_after_prior_action (authority manager : Bool) :
    priorActionReportSatisfied true true true authority manager = true ↔
      authority = true ∧ manager = true := by
  cases authority <;> cases manager <;> decide

example : priorActionReportSatisfied true true true true true = true := by decide
example : priorActionReportSatisfied true true true true false = false := by decide
```

</details>

### [嘉峪关市黑山岩画保护条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9)

索引公布日 2020-04-13，施行日 2020-05-01。

> 第四条　黑山岩画保护范围按照甘肃省人民政府公布的范围确定，建设控制地带按照甘肃省文物行政主管部门会同省住房和城乡建设部门公布的范围确定。

[第 4 条 · 两类范围的公布主体 · 查看 Lean 形式化](嘉峪关市黑山岩画保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类范围的公布主体。保护范围依省政府公布，建设控制地带依省文物主管部门会同省住建部门公布。 -/
def bothDesignationsSupported (protectionScopePublishedByProvince controlZoneJointlyPublished : Bool) : Bool := protectionScopePublishedByProvince && controlZoneJointlyPublished
theorem bothDesignationsSupportedBoundary (v : Bool) : bothDesignationsSupported v true = v := by cases v <;> rfl
example : bothDesignationsSupported true true = true := by decide
example : bothDesignationsSupported false true = false := by decide
```

</details>

> 第七条　市黑山岩画保护管理机构行使下列职责：
> （一）贯彻执行有关法律、法规、规章和政策；
> （二）组织实施黑山岩画保护规划，提出岩画保护利用的科学建议；
> （三）负责黑山岩画的传承保护、岩画病害研究、学术研究及展示利用、宣传推广、文创产品开发等，充分应用新技术、新材料提高文物保护水平和效率；
> （四）在黑山岩画保护区域边界设立保护标志、界桩、界碑、警示碑、标语及其他保护设施，并管理基础设施及其他公共设施建设；
> （五）制定黑山岩画保护管理应急预案，参与处置危及黑山岩画安全的突发事件；
> （六）对黑山岩画分布较为集中的区域，应当采取人防、技防和其他防控手段进行保护；对零星分布、不可移动且自然风化严重、濒临损毁的岩画，应当采取影像、摹绘和数字化等形式进行抢救性保护；对无法实施原址保护的，应当依法迁移至市文物行政主管部门指定的国有文物收藏单位收藏;
> （七）依法保护文物安全；
> （八）建立黑山岩画保护巡查制度，根据黑山岩画分布情况，聘请文物保护员依法实施巡查保护，开展调查、监测、巡查等日常管理工作；
> （九）建立黑山岩画保护档案，利用先进技术，实现档案数字化；
> （十）接到公民、法人和其他组织在黑山岩画保护规划范围以外发现岩画或者疑似岩画报告后，立即赶赴现场，采取临时保护措施，必要时可通知公安部门协助保护现场;
> （十一）行使市文物行政主管部门授予或委托的其他职责。

[第 7 条 · 岩画档案 · 查看 Lean 形式化](嘉峪关市黑山岩画保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岩画档案。市黑山岩画保护管理机构建立保护档案并实现档案数字化。 -/
def archiveDutiesMet (recordsEstablished archiveDigitized : Bool) : Bool := recordsEstablished && archiveDigitized
theorem archiveDutiesMetBoundary (v : Bool) : archiveDutiesMet v true = v := by cases v <;> rfl
example : archiveDutiesMet true true = true := by decide
example : archiveDutiesMet false true = false := by decide
```

</details>

> 第十二条　在黑山岩画保护范围内禁止下列行为：
> （一）移动、损害黑山岩画保护标志、界桩、界碑及其他保护设施的行为；
> （二）探矿、采矿等行为；
> （三）交通、电力、水利、农业等其他建设工程类的行为；
> （四）开垦植被、改变水系、存放易燃易爆物品和其他危险品等破坏生态环境的行为；
> （五）取土、取石等破坏地形地貌的行为；
> （六）祭祀、殡葬及驾驶机动车辆进行越野、探险等行为；
> （七）建设工程或者爆破、钻探、挖掘等作业。因特殊需要组织实施的，应依法征得国家文物局同意，省人民政府批准,在充分保证黑山岩画依存环境、文化景观安全的前提下组织实施；
> （八）其他可能损害黑山岩画及其所依附的岩石、崖壁的行为。

[第 12 条 · 损坏保护标志 · 查看 Lean 形式化](嘉峪关市黑山岩画保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏保护标志。在保护范围内损害保护标志、界桩、界碑及其他保护设施属于禁止行为。 -/
def markerDamageProhibited (withinProtectionArea damagesProtectionMarker : Bool) : Bool := withinProtectionArea && damagesProtectionMarker
theorem markerDamageProhibitedBoundary (v : Bool) : markerDamageProhibited v true = v := by cases v <;> rfl
example : markerDamageProhibited true true = true := by decide
example : markerDamageProhibited false true = false := by decide
```

</details>

> 第十七条　公安、市场监督管理、文物等部门对依法收缴的黑山岩画，应当在结案后无偿移交市文物行政主管部门。

[第 17 条 · 收缴岩画移交 · 查看 Lean 形式化](嘉峪关市黑山岩画保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收缴岩画移交。对依法收缴的岩画，结案后应无偿移交市文物行政主管部门。 -/
def handoverDutyTriggered (lawfullyConfiscated caseClosed : Bool) : Bool := lawfullyConfiscated && caseClosed
theorem handoverDutyTriggeredBoundary (v : Bool) : handoverDutyTriggered v true = v := by cases v <;> rfl
example : handoverDutyTriggered true true = true := by decide
example : handoverDutyTriggered false true = false := by decide
```

</details>

> 第二十一条　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。逾期既不申请行政复议、也不提起行政诉讼又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。

[第 21 条 · 强制执行申请 · 查看 Lean 形式化](嘉峪关市黑山岩画保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强制执行申请。期限届满未申请复议、未提起诉讼且未履行处罚决定时，由作出决定的机关申请法院强制执行。 -/
def courtEnforcementApplicationRequired (expired review litigation performed : Bool) : Bool :=
  expired && !review && !litigation && !performed
theorem reviewPreventsApplication (expired litigation performed : Bool) :
    courtEnforcementApplicationRequired expired true litigation performed = false := by
  cases expired <;> rfl
example : courtEnforcementApplicationRequired true false false false = true := by decide
example : courtEnforcementApplicationRequired true false false true = false := by decide
```

</details>

### [嘉峪关市制止餐饮浪费行为条例](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8)

索引公布日 2022-04-18。

> 第二十四条　本条例自2022年5月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20220501 day

theorem boundary : ¬ started 20220430 ∧ started 20220501 := by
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
| [嘉峪关市养犬管理条例](原文/嘉峪关市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](嘉峪关市养犬管理条例.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [5](嘉峪关市养犬管理条例.lean#L22) · [6](嘉峪关市养犬管理条例.lean#L33) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L26) · [第 9 条 · 直接负责事项](条文补录801.lean#L41) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [11](嘉峪关市养犬管理条例.lean#L43) · [第 12 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [13](嘉峪关市养犬管理条例.lean#L53) · [14](嘉峪关市养犬管理条例.lean#L63) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 并列义务](条文补录401.lean#L15) · [第 17 条 · 报告报送要求](条文补录2401.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 任一情形](条文补录001.lean#L14) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L16) · [22](嘉峪关市养犬管理条例.lean#L73) · [第 23 条 · 分项义务](条文补录301.lean#L14) · [第 24 条 · 同一记录办理事项核对](条文补录14801.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L20) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 直接禁止行为](条文补录14802.lean#L13) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 30 条 · 日数余量](条文补录001.lean#L30) · [31](嘉峪关市养犬管理条例.lean#L83) · [第 32 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [33](嘉峪关市养犬管理条例.lean#L93) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 罚款区间](条文补录001.lean#L45) · [36](嘉峪关市养犬管理条例.lean#L103) · [37](嘉峪关市养犬管理条例.lean#L118) · [第 38 条 · 罚款区间](条文补录001.lean#L58) · [第 39 条 · 责令事项核对](条文补录2601.lean#L12) · [第 40 条 · 罚款区间](条文补录001.lean#L71) · [第 41 条 · 罚款区间](条文补录001.lean#L84) · [第 42 条 · 罚款区间](条文补录001.lean#L97) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 46 条 · 何时开始施行](条文补录14201.lean#L14) |
| [嘉峪关市市容和环境卫生管理条例](原文/嘉峪关市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [3](嘉峪关市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 主体权利行使](条文补录901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 制定文件](条文补录1601.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 罚款区间](条文补录001.lean#L137) · [第 15 条 · 罚款区间](条文补录001.lean#L152) · [第 16 条 · 罚款区间](条文补录001.lean#L172) · [第 17 条 · 规划方案核对](条文补录1401.lean#L39) · [第 18 条 · 罚款区间](条文补录001.lean#L185) · [19](嘉峪关市市容和环境卫生管理条例.lean#L21) · [第 20 条 · 罚款区间](条文补录001.lean#L202) · [第 21 条 · 必经手续要求](条文补录3501.lean#L13) · [22](嘉峪关市市容和环境卫生管理条例.lean#L31) · [第 23 条 · 罚款区间](条文补录001.lean#L215) · [第 24 条 · 罚款区间](条文补录001.lean#L234) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 加强工作](条文补录1701.lean#L12) · [第 27 条 · 分项义务](条文补录301.lean#L67) · [第 28 条 · 条件义务](条文补录401.lean#L67) · [第 29 条 · 罚款区间](条文补录001.lean#L249) · [第 30 条 · 并列原则核对](条文补录1401.lean#L52) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 33 条 · 及时办理](条文补录1201.lean#L13) · [第 34 条 · 及时办理](条文补录1201.lean#L26) · [第 35 条 · 禁止](行为规范001.lean#L54) · [第 36 条 · 义务](行为规范001.lean#L58) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L267) · [39](嘉峪关市市容和环境卫生管理条例.lean#L41) · [第 40 条 · 罚款区间](条文补录001.lean#L280) · [第 41 条 · 罚款区间](条文补录001.lean#L293) · [第 42 条 · 义务](行为规范001.lean#L62) · [第 43 条 · 工作日数余量](条文补录001.lean#L309) · [第 44 条 · 义务](行为规范001.lean#L66) · [第 45 条 · 如实提供](条文补录1201.lean#L39) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 47 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 48 条 · 何时开始施行](条文补录14201.lean#L28) |
| [嘉峪关市物业服务管理条例](原文/嘉峪关市物业服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](嘉峪关市物业服务管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L73) · [第 5 条 · 分项义务](条文补录301.lean#L86) · [6](嘉峪关市物业服务管理条例.lean#L21) · [第 7 条 · 分项义务](条文补录301.lean#L110) · [第 8 条 · 义务](行为规范001.lean#L77) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [10](嘉峪关市物业服务管理条例.lean#L38) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 日数余量](条文补录001.lean#L323) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 办理管理主体](条文补录2201.lean#L25) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 按项核对权利行使](条文补录9301.lean#L12) · [第 19 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 20 条 · 主体许可行为](条文补录901.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L81) · [第 22 条 · 日数余量](条文补录001.lean#L336) · [第 23 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 24 条 · 条件许可行为](条文补录901.lean#L38) · [第 25 条 · 日数余量](条文补录001.lean#L358) · [第 26 条 · 全部条件](条文补录001.lean#L373) · [27](嘉峪关市物业服务管理条例.lean#L54) · [第 28 条 · 期限余量](数值规则.lean#L37) · [第 29 条 · 日数余量](条文补录001.lean#L392) · [第 30 条 · 分项义务](条文补录301.lean#L133) · [第 31 条 · 日数余量](条文补录001.lean#L411) · [第 32 条 · 分项禁止](条文补录301.lean#L160) · [第 33 条 · 任一情形](条文补录001.lean#L428) · [第 34 条 · 日数余量](条文补录001.lean#L444) · [第 35 条 · 日数余量](条文补录001.lean#L460) · [第 36 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 37 条 · 直接负责事项](条文补录801.lean#L86) · [第 38 条 · 列举情形之一](条文补录301.lean#L186) · [第 39 条 · 公示公开要求](条文补录2401.lean#L24) · [第 40 条 · 日数余量](条文补录001.lean#L475) · [第 41 条 · 日数余量](条文补录001.lean#L493) · [第 42 条 · 数量上限](条文补录101.lean#L13) · [第 43 条 · 日数余量](条文补录001.lean#L508) · [第 44 条 · 并列依据核对](条文补录2301.lean#L26) · [第 45 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 46 条 · 日数余量](条文补录001.lean#L521) · [第 47 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [48](嘉峪关市物业服务管理条例.lean#L68) · [49](嘉峪关市物业服务管理条例.lean#L89) · [第 50 条 · 数量下限](条文补录101.lean#L24) · [第 51 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 52 条 · 义务](行为规范001.lean#L85) · [第 53 条 · 并列两项任务](条文补录1101.lean#L13) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 55 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 56 条 · 提前量](条文补录101.lean#L44) · [第 57 条 · 日数余量](条文补录001.lean#L535) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 59 条 · 数量上限](条文补录101.lean#L58) · [第 60 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 61 条 · 义务](行为规范001.lean#L89) · [第 62 条 · 义务](行为规范001.lean#L93) · [63](嘉峪关市物业服务管理条例.lean#L99) · [第 64 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 65 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 67 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [68](嘉峪关市物业服务管理条例.lean#L124) · [第 69 条 · 及时办理](条文补录1201.lean#L52) · [第 70 条 · 罚款区间](条文补录001.lean#L555) · [第 71 条 · 罚款区间](条文补录001.lean#L570) · [第 72 条 · 罚款区间](条文补录001.lean#L587) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 74 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 75 条 · 何时开始施行](条文补录14201.lean#L45) |
| [嘉峪关市立法条例](原文/嘉峪关市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L206) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 6 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 7 条 · 阶段义务](条文补录501.lean#L28) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 主体许可行为](条文补录901.lean#L51) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 14 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 15 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 派员职责核对](条文补录2801.lean#L26) · [第 17 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L71) · [第 23 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 24 条 · 条件许可行为](条文补录901.lean#L64) · [第 25 条 · 条件义务](条文补录401.lean#L93) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 派员职责核对](条文补录2801.lean#L39) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [34](嘉峪关市立法条例.lean#L13) · [第 35 条 · 条件许可行为](条文补录901.lean#L77) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 38 条 · 可选决策程序](条文补录3101.lean#L54) · [第 39 条 · 过半数](条文补录101.lean#L84) · [第 40 条 · 可选决策程序](条文补录3101.lean#L68) · [第 41 条 · 条件许可行为](条文补录901.lean#L90) · [第 42 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 44 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 46 条 · 主体许可行为](条文补录901.lean#L103) · [第 47 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 过半数](条文补录101.lean#L97) · [第 50 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 51 条 · 并列行为核对](条文补录2301.lean#L40) · [第 52 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 53 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 54 条 · 并列行为核对](条文补录2301.lean#L54) · [第 55 条 · 条件义务](条文补录401.lean#L119) · [第 56 条 · 阶段义务](条文补录501.lean#L67) · [第 57 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 58 条 · 何时开始施行](条文补录14201.lean#L59) |
| [嘉峪关市绿化条例](原文/嘉峪关市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L100) · [第 5 条 · 主体许可行为](条文补录901.lean#L116) · [6](嘉峪关市绿化条例.lean#L11) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 可选办理方式](条文补录3101.lean#L82) · [9](嘉峪关市绿化条例.lean#L33) · [第 10 条 · 办理依据核对](条文补录3801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L104) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 14 条 · 规定要求核对](条文补录1401.lean#L65) · [第 15 条 · 义务](行为规范001.lean#L108) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 17 条 · 义务](行为规范001.lean#L112) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 19 条 · 义务](行为规范001.lean#L116) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 阶段义务](条文补录501.lean#L80) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L120) · [第 24 条 · 义务](行为规范001.lean#L124) · [第 25 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 26 条 · 结合因素核对](条文补录3801.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L128) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 30 条 · 义务](行为规范001.lean#L132) · [第 31 条 · 办理程度核对](条文补录2501.lean#L26) · [第 32 条 · 两项禁止](条文补录601.lean#L79) · [第 33 条 · 数量上限](条文补录101.lean#L110) · [第 34 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 35 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 36 条 · 分句条件义务](条文补录601.lean#L92) · [37](嘉峪关市绿化条例.lean#L55) · [第 38 条 · 并列行为核对](条文补录2301.lean#L68) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 40 条 · 罚款区间](条文补录001.lean#L603) · [第 41 条 · 罚款区间](条文补录001.lean#L616) · [第 42 条 · 罚款区间](条文补录001.lean#L629) · [第 43 条 · 罚款区间](数值规则.lean#L51) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 46 条 · 何时开始施行](条文补录14201.lean#L73) |
| [嘉峪关市黑山岩画保护条例](原文/嘉峪关市黑山岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [4](嘉峪关市黑山岩画保护条例.lean#L11) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [7](嘉峪关市黑山岩画保护条例.lean#L21) · [第 8 条 · 义务](行为规范001.lean#L139) · [第 9 条 · 义务](行为规范001.lean#L143) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 11 条 · 禁止行为](条文补录001.lean#L642) · [12](嘉峪关市黑山岩画保护条例.lean#L42) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [17](嘉峪关市黑山岩画保护条例.lean#L60) · [第 18 条 · 罚款区间](数值规则.lean#L64) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L78) · [21](嘉峪关市黑山岩画保护条例.lean#L70) · [第 22 条 · 法律法规转致](条文补录1001.lean#L91) · [第 23 条 · 何时开始施行](条文补录001.lean#L660) |
| [嘉峪关市制止餐饮浪费行为条例](原文/嘉峪关市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 村居委员会职责](条文补录701.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 规定要求核对](条文补录1401.lean#L26) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L39) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 19 条 · 罚款区间](条文补录001.lean#L110) · [第 20 条 · 责令事项核对](条文补录2601.lean#L26) · [第 21 条 · 罚款区间](条文补录001.lean#L124) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L26) · [24](施行日期.lean#L1) |
