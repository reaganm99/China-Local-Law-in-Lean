# 朝阳市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 482 / 482 个可计条号，其中 469 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [朝阳市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1)

索引公布日 2023-12-05，施行日 2024-03-01。

> 第七条　村（居）民委员会负责具体实施本区域内乡村清洁工作，可以通过村规民约约定乡村清洁内容，制定乡村清洁管理制度，落实乡村清洁责任。
> 鼓励以“道德银行”“积分换购”等方式开展乡村清洁工作。

[第 7 条 · 第一款 · 查看 Lean 形式化](朝阳市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。村（居）民委员会负责本区域的乡村清洁具体实施，并可以通过村规民约约定清洁内容。 -/
def committeeCleaningRule (isCommittee inArea byVillageRules : Bool) : Bool × Bool :=
  let responsible := isCommittee && inArea
  (responsible, responsible && byVillageRules)

theorem committeeMaySetCleaningContents (isCommittee inArea byVillageRules : Bool)
    (hCommittee : isCommittee = true) (hArea : inArea = true)
    (hRules : byVillageRules = true) :
    committeeCleaningRule isCommittee inArea byVillageRules = (true, true) := by
  simp [committeeCleaningRule, hCommittee, hArea, hRules]

example : committeeCleaningRule true true true = (true, true) := by decide
example : committeeCleaningRule true true false = (true, false) := by decide
example : committeeCleaningRule true false true = (false, false) := by decide
```

</details>

### [朝阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd)

索引公布日 2019-03-30，施行日 2019-03-30。

> 第十五条　拟订年度立法计划的同时，确定一定数量的立法论证项目。立法论证项目应当是拟订下一年度立法计划的基础，未经论证的项目一般不得列入下一年度立法计划。

[第 15 条 · 下一年度立法计划的一般规则 · 查看 Lean 形式化](朝阳市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 下一年度立法计划的一般规则。以一般情形作为输入，核对未经论证即列入下一年度立法计划的情形。 -/
def legislativePlanRespectsReview (ordinary reviewed included : Bool) : Bool :=
  !(ordinary && !reviewed && included)

theorem ordinaryPlanBarsUndemonstratedProject :
    legislativePlanRespectsReview true false true = false := by decide

example : legislativePlanRespectsReview true true true = true := by decide
example : legislativePlanRespectsReview true false true = false := by decide
```

</details>

> 第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及起草、修改的说明向社会公布，征求意见，但是经主任会议决定不予公布的除外。公布征求意见的采纳情况以适当形式向社会反馈。

[第 50 条 · 会后公开征求意见及主任会议例外 · 查看 Lean 形式化](朝阳市人民代表大会及其常务委员会立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会后公开征求意见及主任会议例外。以列入议程、会议已结束且主任会议未决定不公布为公开义务的触发条件。 -/
def draftPublicationDue (onAgenda meetingEnded directorsWithhold : Bool) : Bool :=
  onAgenda && meetingEnded && !directorsWithhold

theorem directorsDecisionExceptsPublication (onAgenda meetingEnded : Bool) :
    draftPublicationDue onAgenda meetingEnded true = false := by
  simp [draftPublicationDue]

example : draftPublicationDue true true false = true := by decide
example : draftPublicationDue true false false = false := by decide
```

</details>

> 第六十八条　地方性法规的解释权属于市人民代表大会常务委员会。

[第 68 条 · 朝阳市地方性法规的解释权归属 · 查看 Lean 形式化](朝阳市人民代表大会及其常务委员会立法条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 朝阳市地方性法规的解释权归属。根据机关身份判断是否享有朝阳市地方性法规的解释权。 -/
inductive CityBody where
  | peoplesCongress
  | standingCommittee
  | peoplesGovernment
  | other
  deriving DecidableEq

def hasLocalRegulationInterpretationPower : CityBody → Bool
  | .standingCommittee => true
  | _ => false

theorem interpretationPowerIffStandingCommittee (body : CityBody) :
    hasLocalRegulationInterpretationPower body = true ↔ body = .standingCommittee := by
  cases body <;> simp [hasLocalRegulationInterpretationPower]

example : hasLocalRegulationInterpretationPower .standingCommittee = true := by decide

example : hasLocalRegulationInterpretationPower .peoplesCongress = false := by decide
```

</details>

### [朝阳市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48)

索引公布日 2025-04-14，施行日 2025-04-15。

> 第二十九条　在历史文化名城、历史文化名镇、历史文化名村保护范围内禁止进行下列活动：
> （一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
> （二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
> （三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
> （四）在历史建筑上刻划、涂污；
> （五）法律法规禁止的其他活动。

[第 29 条 · 保护范围内占用规划保留用地 · 查看 Lean 形式化](朝阳市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内占用规划保留用地。仅编码第二项。保护范围内且对象由保护规划确定保留时，占用触发该项禁止。 -/
def reservedOccupationForbidden (inside retained occupies : Bool) : Bool :=
  inside && retained && occupies

theorem reservedUseForbidden (inside retained occupies : Bool)
    (h : reservedOccupationForbidden inside retained occupies = true) :
    inside = true ∧ retained = true ∧ occupies = true := by
  cases inside <;> cases retained <;> cases occupies <;>
    simp_all [reservedOccupationForbidden]

example : reservedOccupationForbidden true true true = true := rfl
example : reservedOccupationForbidden true false true = false := rfl
```

</details>

> 第三十条　历史建筑的利用严禁下列行为：
> （一）擅自涂改、迁移、拆除；
> （二）损坏承重结构，危害建筑安全；
> （三）破坏历史特征、艺术特征、空间和风貌特色的修缮维护、设施添加或者结构改变；
> （四）在历史建筑内生产、储存、经营爆炸性、易燃性、毒害性、放射性、腐蚀性等危险品；
> （五）法律法规禁止的其他行为。

[第 30 条 · 历史建筑利用中的修缮、增设设施或改变结构 · 查看 Lean 形式化](朝阳市历史文化名城保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑利用中的修缮、增设设施或改变结构。仅编码第三项。相关作业破坏任一受保护特征即触发禁止。 -/
def alterationForbidden (relevantWork historical artistic spatial appearance : Bool) : Bool :=
  relevantWork && (historical || artistic || spatial || appearance)

theorem characterDamageForbidden (relevantWork historical artistic spatial : Bool)
    (h : relevantWork = true) :
    alterationForbidden relevantWork historical artistic spatial true = true := by
  simp [alterationForbidden, h]

example : alterationForbidden true false false true false = true := rfl
example : alterationForbidden true false false false false = false := rfl
```

</details>

### [朝阳市城市供热条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68)

索引公布日 2024-12-07，施行日 2024-12-07。

> 第十三条　供热单位依法取得供热经营许可证后，方可从事供热经营活动。
> 供热单位应当按照供热经营许可证规定的范围供热，不得擅自变更供热区域、供热范围，不得擅自转让供热经营许可证。

[第 13 条 · 供热经营的许可证限制 · 查看 Lean 形式化](朝阳市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热经营的许可证限制。核对许可证取得、按许可范围供热及未经授权转让许可证的限制。 -/
def heatingOperationComplies (licensed withinScope unauthorizedTransfer : Bool) : Bool :=
  licensed && withinScope && !unauthorizedTransfer

theorem heatingOperationNeedsLicense (withinScope unauthorizedTransfer : Bool) :
    heatingOperationComplies false withinScope unauthorizedTransfer = false := by
  simp [heatingOperationComplies]

example : heatingOperationComplies true true false = true := by decide
example : heatingOperationComplies true true true = false := by decide
```

</details>

> 第十七条　在供热期内，除不可抗力和热用户的原因外，供热单位应当保证住宅热用户的卧室、起居室（厅）温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。

[第 17 条 · 住宅供热期内室温及例外 · 查看 Lean 形式化](朝阳市城市供热条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅供热期内室温及例外。以供热期和法定例外决定住宅温度义务是否触发。温度以十分之一摄氏度记录，分别核对卧室、起居室和其他部位。 -/
def residentialTemperatureComplies
    (heatingSeason forceMajeure userCause : Bool)
    (bedroom livingRoom : Int) (otherAreasMeetDesign : Bool) : Bool :=
  !(heatingSeason && !forceMajeure && !userCause) ||
    (decide (180 ≤ bedroom) && decide (180 ≤ livingRoom) && otherAreasMeetDesign)

theorem heatingTemperatureAcceptsThreshold :
    residentialTemperatureComplies true false false 180 180 true = true := by decide

example : residentialTemperatureComplies true true false 179 179 false = true := by decide
example : residentialTemperatureComplies true false false 179 180 true = false := by decide
```

</details>

### [朝阳市城市房地产开发经营管理规定](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d)

索引公布日 2021-07-01，施行日 2021-07-01。

> 第十一条　房地产开发企业应当在申请施工许可前依法足额缴纳城市基础设施配套费；拒不缴纳的，由相关行政主管部门依法列入失信名单，通过“信用中国”公示系统向社会公示。

[第 11 条 · 申请施工许可前缴纳城市基础设施配套费 · 查看 Lean 形式化](朝阳市城市房地产开发经营管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请施工许可前缴纳城市基础设施配套费。仅编码前段缴费义务，以同一货币单位的自然数及可排序时间表示足额与先后。 -/
def feePaidBeforeApplication (owed paid paymentTime applicationTime : Nat) : Prop :=
  owed ≤ paid ∧ paymentTime < applicationTime

theorem sameTimePaymentInsufficient (owed paid time : Nat) :
    ¬ feePaidBeforeApplication owed paid time time := by
  intro h
  exact (Nat.lt_irrefl time) h.2

example : feePaidBeforeApplication 100 100 3 4 := by unfold feePaidBeforeApplication; decide
example : ¬ feePaidBeforeApplication 100 99 3 4 := by unfold feePaidBeforeApplication; decide
```

</details>

> 第十五条　实行房屋网签合同备案制度。住房和城乡建设行政主管部门应当完善网签备案系统，房屋交易当事人和房屋未经核验或者不具备交易条件的，不得网上录入交易合同。
> 开发建设项目涉及征收回迁或者代建保障性住房的，在办理房屋网签备案前，征收回迁安置等有关部门应当将回迁安置及代建保障性住房等具体情况书面通知住房和城乡建设行政主管部门。
> 房屋网签备案信息应当与法院、自然资源、金融、税务、公安、公积金等部门及银行业金融机构共享。

[第 15 条 · 房屋交易合同网上录入 · 查看 Lean 形式化](朝阳市城市房地产开发经营管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋交易合同网上录入。仅编码第一款录入门槛。交易当事人和房屋均经核验，并具备交易条件，才通过本款门槛。 -/
def onlineEntryGate (partiesVerified propertyVerified tradeEligible : Bool) : Bool :=
  partiesVerified && propertyVerified && tradeEligible

theorem propertyVerificationNecessary (partiesVerified tradeEligible : Bool) :
    onlineEntryGate partiesVerified false tradeEligible = false := by
  simp [onlineEntryGate]

example : onlineEntryGate true true true = true := rfl
example : onlineEntryGate true false true = false := rfl
```

</details>

### [朝阳市城市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972)

索引公布日 2022-05-13，施行日 2022-06-15。

> 第七条　市、县城市管理综合行政执法部门应当会同同级公安机关交通管理、住房与城乡建设管理、城乡规划、发展改革等部门，根据国土空间规划和城市综合交通体系规划，结合城市建设发展和城市道路交通发展需要，编制停车设施规划，经本级人民政府批准后，纳入控制性详细规划。
> 停车设施规划应当综合考虑人口规模、机动车保有量、停车供需矛盾等因素，内容应当包括停车管理政策导向和目标、停车设施的区域布局、设置规模、中长期建设计划、建设时序等。

[第 7 条 · 停车设施规划纳入控制性详细规划 · 查看 Lean 形式化](朝阳市城市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施规划纳入控制性详细规划。核对同级多部门会同编制、依据两类规划并经本级政府批准的程序要件。 -/
def parkingPlanProcedure (jointPreparation landPlan transitPlan approved : Bool) : Bool :=
  jointPreparation && landPlan && transitPlan && approved

theorem parkingPlanNeedsApproval (jointPreparation landPlan transitPlan : Bool) :
    parkingPlanProcedure jointPreparation landPlan transitPlan false = false := by
  simp [parkingPlanProcedure]

example : parkingPlanProcedure true true true true = true := by decide
example : parkingPlanProcedure true false true true = false := by decide
```

</details>

> 第八条　市、县住房和城乡建设管理部门应当会同同级公安机关交通管理、城市管理综合行政执法等部门，根据本地区停车设施规划，制定本行政区域的公共停车场年度建设计划，经本级人民政府批准后组织实施。
> 公共停车场年度建设计划应当包括老旧小区、学校、大型医院、重点商务地区等供需矛盾突出区域的停车综合改善方案。

[第 8 条 · 公共停车场年度建设计划 · 查看 Lean 形式化](朝阳市城市机动车停车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场年度建设计划。核对组织实施前的共同制定、规划依据、改善方案及政府批准。 -/
def annualParkingPlanReady (jointDraft basedOnPlan improvement approved : Bool) : Bool :=
  jointDraft && basedOnPlan && improvement && approved

theorem annualParkingPlanNeedsImprovement (jointDraft basedOnPlan approved : Bool) :
    annualParkingPlanReady jointDraft basedOnPlan false approved = false := by
  simp [annualParkingPlanReady]

example : annualParkingPlanReady true true true true = true := by decide
example : annualParkingPlanReady true true true false = false := by decide
```

</details>

> 第十二条　建设停车设施应当根据需要配套建设符合国家和省有关技术标准的照明、监控、通讯、排水、消防、安全技术防范等设施，并依法设置符合国家相关标准规范的标志、标线等交通安全设施，保障车辆安全出入。

[第 12 条 · 停车设施建设中照明、通讯、排水的按需配套义务 · 查看 Lean 形式化](朝阳市城市机动车停车管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施建设中照明、通讯、排水的按需配套义务。需要配套的设施须建设并符合国家和省有关技术标准，分别判断三类设施。 -/
structure FacilityStatus where
  needed : Bool
  built : Bool
  meetsNationalStandard : Bool
  meetsProvincialStandard : Bool

def FacilityStatus.complies (facility : FacilityStatus) : Bool :=
  !facility.needed ||
    (facility.built && facility.meetsNationalStandard && facility.meetsProvincialStandard)

def parkingUtilitiesComply (lighting communication drainage : FacilityStatus) : Bool :=
  lighting.complies && communication.complies && drainage.complies

theorem neededDrainageAlsoRequiresProvincialStandard
    (lighting communication : FacilityStatus) :
    parkingUtilitiesComply lighting communication ⟨true, true, true, false⟩ = false := by
  unfold parkingUtilitiesComply FacilityStatus.complies
  simp

example : parkingUtilitiesComply
    ⟨true, true, true, true⟩ ⟨false, false, false, false⟩ ⟨true, true, true, true⟩ =
    true := by decide

example : parkingUtilitiesComply
    ⟨true, true, true, true⟩ ⟨true, false, true, true⟩ ⟨false, false, false, false⟩ =
    false := by decide
```

</details>

### [朝阳市城市绿化管理规定](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3)

索引公布日 2019-11-28，施行日 2020-04-01。

> 第九条　城市绿化应当坚持因地制宜、建管并重的原则，充分利用本地自然和人文条件，合理配置植物类型，提高自然生态效应和景观效果，选用、引进节水耐旱、抗病性强、美化效果好、经济环保的优良植物品种。

[第 9 条 · 绿化规划原则 · 查看 Lean 形式化](朝阳市城市绿化管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化规划原则。仅编码因地制宜、建管并重及利用本地自然与人文条件的要求。 -/
def planningPrinciplesMet (siteSpecific constructionAndManagement localNatural localCultural : Bool) : Bool :=
  siteSpecific && constructionAndManagement && localNatural && localCultural

theorem localContextRequired (siteSpecific constructionAndManagement localNatural : Bool) :
    planningPrinciplesMet siteSpecific constructionAndManagement localNatural false = false := by
  simp [planningPrinciplesMet]

example : planningPrinciplesMet true true true true = true := rfl
example : planningPrinciplesMet true true true false = false := rfl
```

</details>

> 第十六条　确因抢险需要砍伐、迁移、修剪树木或者挖掘、占用绿地的，抢险单位可以先行处理，但应当在抢险后四十八小时内向审批行政主管部门及城市绿化行政主管部门通报，并依法补办有关手续。

[第 16 条 · 抢险先行处理后的通报及手续 · 查看 Lean 形式化](朝阳市城市绿化管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢险先行处理后的通报及手续。确因抢险需要先行处理时，须自抢险后四十八小时内通报两主管部门，并依法补办手续。通报用分钟计，补办单独记录。 -/
def emergencyFollowup (needed : Bool) (approvalMinutes greeningMinutes : Nat)
    (paperwork : Bool) : Prop :=
  needed = true ∧ approvalMinutes ≤ 48 * 60 ∧ greeningMinutes ≤ 48 * 60 ∧ paperwork = true

theorem emergencyFollowupIncludesPaperwork (needed paperwork : Bool)
    (approvalMinutes greeningMinutes : Nat)
    (h : emergencyFollowup needed approvalMinutes greeningMinutes paperwork) :
    paperwork = true := h.2.2.2

example : emergencyFollowup true 2880 2880 true := by unfold emergencyFollowup; decide
example : ¬ emergencyFollowup true 2880 2881 true := by unfold emergencyFollowup; decide
```

</details>

### [朝阳市户外广告和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3)

索引公布日 2021-12-15，施行日 2022-02-01。

> 第二十一条　户外广告和招牌的设置人是户外广告和招牌维护、管理的责任人，应当履行下列维护管理责任：
> （一）出现画面污损、褪色、字体残缺或者设施破损等影响市容市貌情形的，及时修缮、更新；
> （二）设置霓虹灯、电子显示装置等设施的，保持画面显示完整；
> （三）遇有大风、暴雨或者其他恶劣天气时，及时采取加固、断电等必要的安全防护措施；发现有安全隐患的，立即自行整改或者拆除；
> （四）及时对户外广告设施和招牌进行维护、检测、维修、更换，保持户外广告和招牌的安全牢固、整洁美观；
> （五）依法应当履行的其他责任。

[第 21 条 · 第一项和第二项 · 查看 Lean 形式化](朝阳市户外广告和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项和第二项。设置人为维护管理责任人。外观问题影响市容时须及时修缮更新，设置霓虹灯或电子显示装置等设施时须保持显示完整。 -/
def appearanceDuties (isInstaller affectsAppearance displayFacility : Bool) :
    Bool × Bool :=
  (isInstaller && affectsAppearance, isInstaller && displayFacility)

theorem displayDutyIndependentOfAppearance (isInstaller affectsAppearance displayFacility : Bool)
    (h : isInstaller = true) :
    appearanceDuties isInstaller affectsAppearance displayFacility =
      (affectsAppearance, displayFacility) := by
  simp [appearanceDuties, h]

example : appearanceDuties true true false = (true, false) := by decide
example : appearanceDuties true false true = (false, true) := by decide
example : appearanceDuties false true true = (false, false) := by decide
```

</details>

### [朝阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第二十三条　单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关单位及其工作人员履行职责情况进行监督。
> 市、县（市）区人民政府应当设立投诉举报平台，公开投诉举报方式，及时受理和查处不文明行为，并将处理结果向投诉、举报人反馈。
> 公安、城市管理行政执法等行政主管部门应当在住宅小区信息栏等显著位置公布投诉举报电话，及时受理查处违规养犬、乱涂写、乱刻画、噪音扰民等违法违规行为。

[第 23 条 · 市、县（市）区政府的不文明行为投诉举报平台 · 查看 Lean 形式化](朝阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）区政府的不文明行为投诉举报平台。仅编码第二款。设立平台和公开方式之外，还须及时受理查处并向投诉举报人反馈。 -/
def complaintProcedureComplete (platform published timely feedback : Bool) : Bool :=
  platform && published && timely && feedback

theorem feedbackRequired (platform published timely : Bool) :
    complaintProcedureComplete platform published timely false = false := by
  simp [complaintProcedureComplete]

example : complaintProcedureComplete true true true true = true := rfl
example : complaintProcedureComplete true true true false = false := rfl
```

</details>

> 第二十四条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，教育、公安、城市管理行政执法、生态环境等行政主管部门可以对可能产生噪声影响的活动，作出时间和区域的限制性规定，并提前向社会公告。
> 公共场所管理者应当合理规定娱乐、健身等活动的区域、时段、音量。
> 居民委员会指导业主委员会、物业服务企业、业主通过制定管理规约或者其他形式，约定本物业管理区域噪声污染防治要求，由业主共同遵守。

[第 24 条 · 特殊活动期间对可能产生噪声影响的活动作出限制 · 查看 Lean 形式化](朝阳市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊活动期间对可能产生噪声影响的活动作出限制。仅编码第一款主管部门的时间和区域限制，合规程序含提前向社会公告。 -/
def specialRestrictionCompliant (specialEvent potentialNoise limitsTime limitsArea announcedBefore : Bool) : Bool :=
  specialEvent && potentialNoise && limitsTime && limitsArea && announcedBefore

theorem advanceNoticeRequired (specialEvent potentialNoise limitsTime limitsArea : Bool) :
    specialRestrictionCompliant specialEvent potentialNoise limitsTime limitsArea false = false := by
  simp [specialRestrictionCompliant]

example : specialRestrictionCompliant true true true true true = true := rfl
example : specialRestrictionCompliant false true true true true = false := rfl
```

</details>

### [朝阳市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491)

国家库镜像公布日 2025-12-09，施行日 2026-02-01。

> 第十四条　本市建立气象灾害隐患定期排查制度。
> 市、县（市）区人民政府、有关部门应当结合本行政区域的气象灾害种类和特点，每年至少组织开展一次有针对性的气象灾害隐患专项排查，并采取科学有效措施进行隐患治理，避免和减轻气象灾害的影响。

[第 14 条 · 气象灾害专项排查 · 查看 Lean 形式化](朝阳市气象灾害防御条例.lean#L12)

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

### [朝阳市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8)

索引公布日 2026-08-12，施行日 2026-09-01。

> 第二十三条　已经分类投放的生活垃圾应当分类收集、分类运输、分类处理。

[第 23 条 · 已分类投放生活垃圾的后续管理 · 查看 Lean 形式化](朝阳市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已分类投放生活垃圾的后续管理。对已分类投放的生活垃圾分别核对收集、运输和处理环节。 -/
def sortedWasteChainComplies (sortedDisposal sortedCollection sortedTransport
    sortedTreatment : Bool) : Bool :=
  !sortedDisposal || (sortedCollection && sortedTransport && sortedTreatment)

theorem sortedWasteRequiresSortedTransport (sortedCollection sortedTreatment : Bool) :
    sortedWasteChainComplies true sortedCollection false sortedTreatment = false := by
  simp [sortedWasteChainComplies]

example : sortedWasteChainComplies true true true true = true := by decide
example : sortedWasteChainComplies true true true false = false := by decide
```

</details>

### [朝阳市矿山生态修复条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca)

索引公布日 2023-12-05，施行日 2024-03-01。

> 第十二条　矿山生态修复责任主体应当采取下列修复措施：
> （一）对植被破坏后裸露的山体、岩坑采取清除危岩、削坡减荷、边坡加固或者固体废弃物回填等措施，消除因开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患；
> （二）对可能被损毁的耕地、林地、草地等，进行表土剥离、集中存放，优先用于复垦土地客土，并进行植被恢复；
> （三）对矿区及其周边采取修建挡土墙、截水沟、排水沟等措施，减少水土流失和环境污染；
> （四）对已经塌陷的采空区，进行回填、复垦或者综合利用，对不能及时进行回填的采空区，采取安全防范措施；
> （五）对尾矿库采取防渗漏、防扬散、防溃坝等措施，防止造成环境污染，消除安全隐患，闭库销号后及时进行土地复垦或者生态复绿；
> （六）法律、法规规定的其他修复措施。

[第 12 条 · 第五项闭库后义务 · 查看 Lean 形式化](朝阳市矿山生态修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项闭库后义务。矿山生态修复责任主体在尾矿库闭库销号后须及时进行土地复垦或者生态复绿。 -/
def postClosureDutySatisfied (responsible closed deregistered timelyReclaimed timelyRevegetated : Bool) :
    Bool :=
  !(responsible && closed && deregistered) || timelyReclaimed || timelyRevegetated

theorem eitherRestorationAfterClosure (responsible closed deregistered reclaimed revegetated : Bool)
    (hResponsible : responsible = true) (hClosed : closed = true)
    (hDeregistered : deregistered = true) :
    postClosureDutySatisfied responsible closed deregistered reclaimed revegetated =
      (reclaimed || revegetated) := by
  simp [postClosureDutySatisfied, hResponsible, hClosed, hDeregistered]

example : postClosureDutySatisfied true true true false true = true := by decide
example : postClosureDutySatisfied true true true false false = false := by decide
example : postClosureDutySatisfied true true false false false = true := by decide
```

</details>

### [朝阳市社会信用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a)

索引公布日 2026-08-12，施行日 2026-09-01。

> 第十八条　采集、归集自然人公共信用信息，应当以公民身份号码作为关联匹配的标识；没有公民身份号码的，以其他有效身份证件号码作为关联匹配的标识。
> 法人和非法人组织公共信用信息的采集、归集，应当以统一社会信用代码作为关联匹配的唯一标识。

[第 18 条 · 公共信用信息匹配标识 · 查看 Lean 形式化](朝阳市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共信用信息匹配标识。自然人有公民身份号码时使用该号码，没有时使用其他有效身份证件号码。法人和非法人组织使用统一社会信用代码。 -/
inductive CreditSubject where
  | person (hasCitizenNumber : Bool)
  | legalPerson
  | unincorporatedOrganization

inductive CreditIdentifier where
  | citizenNumber
  | otherValidIdentityDocumentNumber
  | unifiedSocialCreditCode
  deriving DecidableEq

def matchingIdentifier : CreditSubject → CreditIdentifier
  | .person true => .citizenNumber
  | .person false => .otherValidIdentityDocumentNumber
  | .legalPerson | .unincorporatedOrganization => .unifiedSocialCreditCode

theorem naturalPersonWithoutCitizenNumber (hasNumber : Bool) (h : hasNumber = false) :
    matchingIdentifier (.person hasNumber) = .otherValidIdentityDocumentNumber := by
  simp [matchingIdentifier, h]

example : matchingIdentifier (.person false) = .otherValidIdentityDocumentNumber := by decide
example : matchingIdentifier (.person true) ≠ .otherValidIdentityDocumentNumber := by decide
example : matchingIdentifier .unincorporatedOrganization = .unifiedSocialCreditCode := by decide
```

</details>

> 第二十一条　有关部门和单位根据履行职责的需要，应当在下列事项中查询公共信用信息，使用信用服务：
> （一）实施行政许可、行政检查、监督抽验和行政处罚裁量；
> （二）政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理等；
> （三）国家工作人员招录、职务任用和晋升；
> （四）人大代表、政协委员候选人人选资格审查；
> （五）表彰奖励；
> （六）法律、法规和国家规定的其他事项。

[第 21 条 · 有关部门和单位履职 · 查看 Lean 形式化](朝阳市社会信用条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门和单位履职。在需要履行职责且事项属于规定范围时，应当查询公共信用信息并使用信用服务。 -/
def creditDuty (neededForDuty listedMatter : Bool) : Bool :=
  neededForDuty && listedMatter

theorem creditDutyUnderOfficialNeed (neededForDuty listedMatter : Bool)
    (h : neededForDuty = true) :
    creditDuty neededForDuty listedMatter = listedMatter := by
  simp [creditDuty, h]

example : creditDuty true true = true := by decide
example : creditDuty false true = false := by decide
example : creditDuty true false = false := by decide
```

</details>

> 第四十四条　本条例自2026年9月1日起施行。

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [朝阳市乡村清洁条例](原文/朝阳市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L35) · [7](朝阳市乡村清洁条例.lean#L11) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 11 条 · 组织实施主体](条文补录2201.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L19) · [第 13 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 及时办理](条文补录1201.lean#L13) · [第 15 条 · 禁止行为](条文补录001.lean#L14) · [第 16 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 17 条 · 何时开始施行](条文补录001.lean#L33) |
| [朝阳市人民代表大会及其常务委员会立法条例](原文/朝阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 法律转致](条文补录1001.lean#L13) · [第 4 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L15) · [第 7 条 · 条件义务](条文补录401.lean#L28) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L30) · [第 10 条 · 义务](行为规范001.lean#L34) · [第 11 条 · 报告报送要求](条文补录2401.lean#L11) · [第 12 条 · 主体许可行为](条文补录901.lean#L12) · [第 13 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L12) · [15](朝阳市人民代表大会及其常务委员会立法条例.lean#L11) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 20 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L26) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 31 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 条件义务](条文补录401.lean#L41) · [第 34 条 · 并列行为核对](条文补录2301.lean#L12) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 36 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 条件许可行为](条文补录901.lean#L38) · [第 39 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 40 条 · 派员职责核对](条文补录2801.lean#L39) · [第 41 条 · 明确事项核对](条文补录3001.lean#L12) · [第 42 条 · 条件义务](条文补录401.lean#L54) · [第 43 条 · 并列行为核对](条文补录2301.lean#L26) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 45 条 · 阶段义务](条文补录501.lean#L28) · [第 46 条 · 听取职责核对](条文补录2801.lean#L52) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 48 条 · 报告报送要求](条文补录2401.lean#L37) · [第 49 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [50](朝阳市人民代表大会及其常务委员会立法条例.lean#L25) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 52 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 53 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 54 条 · 过半数](条文补录101.lean#L26) · [第 55 条 · 可选决策程序](条文补录3101.lean#L82) · [第 56 条 · 可选办理方式](条文补录3101.lean#L96) · [第 57 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 58 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 59 条 · 期限余量](数值规则.lean#L11) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 61 条 · 决定审批主体](条文补录2201.lean#L25) · [第 62 条 · 报告报送要求](条文补录2401.lean#L50) · [第 63 条 · 任一情形](条文补录001.lean#L46) · [第 64 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 65 条 · 义务](行为规范001.lean#L38) · [第 66 条 · 日数余量](条文补录001.lean#L64) · [第 67 条 · 通知告知要求](条文补录2401.lean#L63) · [68](朝阳市人民代表大会及其常务委员会立法条例.lean#L50) · [第 69 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 70 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 71 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 73 条 · 条件许可行为](条文补录901.lean#L51) · [第 74 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 75 条 · 义务](行为规范001.lean#L42) · [第 76 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 77 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 78 条 · 何时开始施行](条文补录14202.lean#L14) |
| [朝阳市历史文化名城保护条例](原文/朝阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L49) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 期限余量](数值规则.lean#L26) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 17 条 · 及时办理](条文补录1201.lean#L39) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 及时办理](条文补录1201.lean#L52) · [第 21 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 22 条 · 清单义务适用](条文补录2001.lean#L13) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 26 条 · 并列义务](条文补录401.lean#L67) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 28 条 · 及时办理](条文补录1201.lean#L65) · [29](朝阳市历史文化名城保护条例.lean#L11) · [30](朝阳市历史文化名城保护条例.lean#L33) · [第 31 条 · 分句条件义务](条文补录601.lean#L40) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 33 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 36 条 · 责任转致核对](条文补录3301.lean#L40) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L78) |
| [朝阳市城市供热条例](原文/朝阳市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L55) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 制定文件](条文补录1601.lean#L51) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L65) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [13](朝阳市城市供热条例.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L41) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [17](朝阳市城市供热条例.lean#L27) · [第 18 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 条件许可行为](条文补录901.lean#L64) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 提前量](条文补录101.lean#L39) · [第 23 条 · 分项禁止](条文补录301.lean#L73) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 26 条 · 制定编制主体](条文补录2201.lean#L38) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 29 条 · 普遍禁止](条文补录701.lean#L27) · [第 30 条 · 首项明确行为的禁止行为](条文补录18401.lean#L11) · [第 31 条 · 触发事实下的义务记录](条文补录14203.lean#L13) · [第 32 条 · 条件义务](条文补录401.lean#L132) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 34 条 · 及时办理](条文补录1201.lean#L78) · [第 35 条 · 义务](行为规范001.lean#L56) · [第 36 条 · 义务](行为规范001.lean#L60) · [第 37 条 · 义务](行为规范001.lean#L64) · [第 38 条 · 义务](行为规范001.lean#L68) · [第 39 条 · 层级履行核对](条文补录4701.lean#L28) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 42 条 · 限期指令核对](条文补录2601.lean#L12) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 44 条 · 限期指令核对](条文补录2601.lean#L26) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 46 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 47 条 · 何时开始施行](条文补录001.lean#L91) |
| [朝阳市城市房地产开发经营管理规定](原文/朝阳市城市房地产开发经营管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 7 条 · 分句条件义务](条文补录601.lean#L66) · [第 8 条 · 条件禁止](条文补录401.lean#L145) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 制定编制主体](条文补录2201.lean#L51) · [11](朝阳市城市房地产开发经营管理规定.lean#L11) · [第 12 条 · 条件禁止](条文补录401.lean#L158) · [第 13 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 两项禁止](条文补录601.lean#L79) · [15](朝阳市城市房地产开发经营管理规定.lean#L27) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 加强工作](条文补录1701.lean#L25) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 19 条 · 列举情形之一](条文补录301.lean#L95) · [第 20 条 · 条件许可行为](条文补录901.lean#L77) · [第 21 条 · 责令事项核对](条文补录2601.lean#L40) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 26 条 · 何时开始施行](条文补录14202.lean#L31) |
| [朝阳市城市机动车停车管理条例](原文/朝阳市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L75) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [7](朝阳市城市机动车停车管理条例.lean#L11) · [8](朝阳市城市机动车停车管理条例.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L79) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [12](朝阳市城市机动车停车管理条例.lean#L53) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L104) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 19 条 · 组织职责核对](条文补录2801.lean#L78) · [第 20 条 · 日数余量](条文补录001.lean#L121) · [第 21 条 · 期限余量](数值规则.lean#L55) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 23 条 · 免费办理](条文补录1201.lean#L91) · [第 24 条 · 分项义务](条文补录301.lean#L115) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L83) · [第 27 条 · 提前量](条文补录101.lean#L58) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 29 条 · 条件义务](条文补录401.lean#L171) · [第 30 条 · 分项义务](条文补录301.lean#L136) · [第 31 条 · 清单义务适用](条文补录2001.lean#L41) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L184) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 39 条 · 何时开始施行](条文补录001.lean#L142) |
| [朝阳市城市绿化管理规定](原文/朝阳市城市绿化管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 并列义务](条文补录401.lean#L197) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 主体许可行为](条文补录901.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L90) · [9](朝阳市城市绿化管理规定.lean#L11) · [第 10 条 · 期限余量](数值规则.lean#L68) · [第 11 条 · 会同办理](条文补录1201.lean#L104) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 禁止](行为规范001.lean#L94) · [第 14 条 · 禁止](行为规范001.lean#L98) · [第 15 条 · 会同办理](条文补录1201.lean#L117) · [16](朝阳市城市绿化管理规定.lean#L26) · [第 17 条 · 普遍禁止](条文补录701.lean#L40) · [第 18 条 · 禁止行为](条文补录001.lean#L155) · [第 19 条 · 责任转致核对](条文补录3301.lean#L68) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 21 条 · 罚款区间](条文补录001.lean#L176) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 限期指令核对](条文补录2601.lean#L54) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 26 条 · 何时开始施行](条文补录001.lean#L197) |
| [朝阳市户外广告和招牌设置管理条例](原文/朝阳市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 标准规范核对](条文补录1401.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L105) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 9 条 · 符合要求核对](条文补录3801.lean#L12) · [第 10 条 · 任一情形](条文补录001.lean#L210) · [第 11 条 · 义务](行为规范001.lean#L113) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 分项义务](条文补录301.lean#L158) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 18 条 · 期限余量](数值规则.lean#L82) · [第 19 条 · 日数余量](条文补录001.lean#L230) · [第 20 条 · 日数余量](条文补录001.lean#L250) · [21](朝阳市户外广告和招牌设置管理条例.lean#L11) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 23 条 · 义务](行为规范001.lean#L117) · [第 24 条 · 罚款区间](条文补录001.lean#L269) · [第 25 条 · 罚款区间](条文补录001.lean#L282) · [第 26 条 · 罚款区间](条文补录001.lean#L295) · [第 27 条 · 罚款区间](条文补录001.lean#L308) · [第 28 条 · 何时开始施行](条文补录001.lean#L321) |
| [朝阳市文明行为促进条例](原文/朝阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L182) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L124) · [第 8 条 · 制定文件](条文补录1601.lean#L90) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 17 条 · 义务](行为规范001.lean#L128) · [第 18 条 · 义务](行为规范001.lean#L132) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 20 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 22 条 · 周期办理](条文补录1201.lean#L130) · [23](朝阳市文明行为促进条例.lean#L11) · [24](朝阳市文明行为促进条例.lean#L28) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 鼓励事项](条文补录1501.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L136) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 29 条 · 办理程度核对](条文补录2501.lean#L39) · [第 30 条 · 法律法规转致](条文补录1001.lean#L91) · [第 31 条 · 罚款区间](数值规则.lean#L97) · [第 32 条 · 任一情形](条文补录001.lean#L334) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 35 条 · 何时开始施行](条文补录001.lean#L350) |
| [朝阳市气象灾害防御条例](原文/朝阳市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L199) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列四项任务](条文补录1101.lean#L39) · [第 7 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 组织活动](条文补录1701.lean#L64) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 13 条 · 分项义务](条文补录301.lean#L216) · [14](朝阳市气象灾害防御条例.lean#L12) · [第 15 条 · 并列四项任务](条文补录1101.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L143) · [第 17 条 · 职责分工事项](条文补录801.lean#L116) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 19 条 · 并列义务](条文补录401.lean#L223) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 21 条 · 并列两项任务](条文补录1101.lean#L65) · [第 22 条 · 普遍禁止](条文补录701.lean#L79) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 层级履行核对](条文补录4701.lean#L43) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 及时办理](条文补录1201.lean#L143) · [第 27 条 · 并列义务](条文补录401.lean#L236) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 30 条 · 义务履行逐份记录核对](条文补录14803.lean#L12) · [第 31 条 · 义务与禁止](条文补录601.lean#L105) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L363) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 35 条 · 何时开始施行](条文补录001.lean#L376) |
| [朝阳市生活垃圾分类管理条例](原文/朝阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L239) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 8 条 · 并列五项任务](条文补录1101.lean#L78) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 会同职责核对](条文补录2801.lean#L91) · [第 11 条 · 并列义务](条文补录401.lean#L249) · [第 12 条 · 条件义务](条文补录401.lean#L262) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 14 条 · 主体许可行为](条文补录901.lean#L103) · [第 15 条 · 并列义务](条文补录401.lean#L275) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L150) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L154) · [第 20 条 · 禁令中的两个并列分支](条文补录14802.lean#L12) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L255) · [23](朝阳市生活垃圾分类管理条例.lean#L11) · [第 24 条 · 并列依据核对](条文补录2301.lean#L54) · [第 25 条 · 分项义务](条文补录301.lean#L277) · [第 26 条 · 分句条件义务](条文补录601.lean#L131) · [第 27 条 · 分项义务](条文补录301.lean#L300) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 29 条 · 并列义务](条文补录401.lean#L288) · [第 30 条 · 层级履行核对](条文补录4701.lean#L58) · [第 31 条 · 及时办理](条文补录1201.lean#L156) · [第 32 条 · 法律法规转致](条文补录1001.lean#L117) · [第 33 条 · 罚款区间](数值规则.lean#L113) · [第 34 条 · 罚款区间](条文补录001.lean#L389) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 何时开始施行](条文补录001.lean#L403) |
| [朝阳市矿山生态修复条例](原文/朝阳市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L321) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 办理管理主体](条文补录2201.lean#L64) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 8 条 · 加强工作](条文补录1701.lean#L77) · [第 9 条 · 义务](行为规范001.lean#L161) · [第 10 条 · 并列义务](条文补录401.lean#L301) · [第 11 条 · 阶段义务](条文补录501.lean#L80) · [12](朝阳市矿山生态修复条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L165) · [第 14 条 · 义务](行为规范001.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L173) · [第 16 条 · 义务](行为规范001.lean#L177) · [第 17 条 · 分句条件禁止](条文补录601.lean#L144) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 19 条 · 依规办理核对](条文补录3801.lean#L26) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 22 条 · 会同办理](条文补录1201.lean#L169) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 25 条 · 加强工作](条文补录1701.lean#L90) · [第 26 条 · 并列义务](条文补录401.lean#L314) · [第 27 条 · 法律法规转致](条文补录1001.lean#L143) · [第 28 条 · 罚款区间](条文补录001.lean#L416) · [第 29 条 · 罚款区间](数值规则.lean#L126) · [第 30 条 · 罚款上限](条文补录101.lean#L69) · [第 31 条 · 罚款区间](条文补录001.lean#L429) · [第 32 条 · 何时开始施行](条文补录18101.lean#L14) |
| [朝阳市社会信用条例](原文/朝阳市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 7 条 · 层级职责核对](条文补录4701.lean#L73) · [第 8 条 · 加强工作](条文补录1701.lean#L103) · [第 9 条 · 加强工作](条文补录1701.lean#L116) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 11 条 · 并列两项任务](条文补录1101.lean#L91) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 14 条 · 加强工作](条文补录1701.lean#L129) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 17 条 · 及时办理](条文补录1201.lean#L182) · [18](朝阳市社会信用条例.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 义务](行为规范001.lean#L184) · [21](朝阳市社会信用条例.lean#L41) · [第 22 条 · 并列两项任务](条文补录1101.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L188) · [第 24 条 · 清单许可适用](条文补录2001.lean#L69) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L192) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L196) · [第 29 条 · 鼓励事项](条文补录1501.lean#L40) · [第 30 条 · 义务](行为规范001.lean#L200) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 33 条 · 工作日数余量](条文补录001.lean#L443) · [第 34 条 · 通知告知要求](条文补录2401.lean#L76) · [第 35 条 · 分句条件义务](条文补录601.lean#L183) · [第 36 条 · 工作日数余量](条文补录001.lean#L457) · [第 37 条 · 并列四项任务](条文补录1101.lean#L117) · [第 38 条 · 并列两项任务](条文补录1101.lean#L130) · [第 39 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 41 条 · 法律法规转致](条文补录1001.lean#L156) · [第 42 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L67) · [44](施行日期.lean#L1) |
