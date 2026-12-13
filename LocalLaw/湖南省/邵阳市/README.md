# 邵阳市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 426 / 426 个可计条号，其中 409 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [邵阳市乡村公路管理养护规定](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c)

索引公布日 2023-08-31，施行日 2023-10-01。

> 第七条　乡（镇）人民政府、街道办事处，村（居）委会应当就其管理养护的乡村公路制定相应的管理养护制度，并将公路名称、编号、起止位置、公路用地或者公路保护用地、建筑控制区范围以及禁止行为等重要事项在公路两侧予以公示。

[第 7 条 · 乡村公路的管理养护单位 · 查看 Lean 形式化](邵阳市乡村公路管理养护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村公路的管理养护单位。负责管理养护的乡镇政府、街道办事处和村居委会须制定制度，并在公路两侧公示条文列举的重要事项。 -/
def roadDisclosureComplete
    (bothSides namePosted numberPosted endpointsPosted landOrProtectionLandPosted
      buildingControlPosted prohibitedActsPosted otherImportantItemsPosted : Bool) : Bool :=
  bothSides && namePosted && numberPosted && endpointsPosted &&
    landOrProtectionLandPosted && buildingControlPosted && prohibitedActsPosted &&
    otherImportantItemsPosted

def roadManagementComplies (systemEstablished disclosureComplete : Bool) : Bool :=
  systemEstablished && disclosureComplete

theorem maintenanceSystemRequired (disclosureComplete : Bool) :
    roadManagementComplies false disclosureComplete = false := by
  rfl

example :
    roadManagementComplies true
      (roadDisclosureComplete true true true true true true true true) = true := by rfl
example :
    roadManagementComplies true
      (roadDisclosureComplete false true true true true true true true) = false := by rfl
```

</details>

### [邵阳市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454)

索引公布日 2025-01-24，施行日 2025-01-24。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。

[第 2 条 · 适用范围中的立法主体及事项 · 查看 Lean 形式化](邵阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围中的立法主体及事项。市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及相关活动适用本条例。 -/
def activityWithinScope (cityCongressOrStandingCommittee localLegislationActivity : Bool) : Bool :=
  cityCongressOrStandingCommittee && localLegislationActivity

theorem activityWithinScopeNeedsLocalLegislationActivity (cityCongressOrStandingCommittee : Bool) :
    activityWithinScope cityCongressOrStandingCommittee false = false := by
  cases cityCongressOrStandingCommittee <;> rfl

example : activityWithinScope true true = true := by decide
example : activityWithinScope true false = false := by decide
```

</details>

> 第四十七条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 47 条 · 未通过法规案重新提出的条件 · 查看 Lean 形式化](邵阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过法规案重新提出的条件。经全体会议表决未通过的法规案，提案人认为必须制定的，可以按条例规定程序重新提出。 -/
def mayReintroduceUnderProcedure (failedPlenaryVote sponsorDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && sponsorDeemsNecessary

theorem mayReintroduceUnderProcedureNeedsSponsorDeemsNecessary (failedPlenaryVote : Bool) :
    mayReintroduceUnderProcedure failedPlenaryVote false = false := by
  cases failedPlenaryVote <;> rfl

example : mayReintroduceUnderProcedure true true = true := by decide
example : mayReintroduceUnderProcedure true false = false := by decide
```

</details>

### [邵阳市传统村落保护规定](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686)

索引公布日 2023-12-21，施行日 2024-02-01。

> 第三条　市、县（市、区）人民政府应当将传统村落保护纳入国民经济和社会发展规划，建立健全传统村落保护工作协调机制，根据实际情况安排保护经费，并纳入财政预算。
> 市、县（市、区）人民政府住房和城乡建设主管部门负责传统村落保护的指导、协调和监督管理工作。市、县（市、区）人民政府财政、自然资源、农业农村、文旅广体、应急管理等相关部门应当按照各自职责，做好传统村落保护和发展工作。
> 传统村落所在地乡（镇）人民政府、街道办事处应当在上级主管部门的指导下，配合编制和组织实施传统村落保护发展规划，完善传统村落基础和公共服务设施，落实消防安全和白蚁病虫害防治，指导督促村（居）民委员会做好传统村落保护。
> 传统村落所在地村（居）民委员会应当向村（居）民宣传传统村落保护的相关法律法规，组织村（居）民代表会议将保护事项纳入村规民约，督促村（居）民按照保护要求合理使用传统建筑，组织指导村（居）民开展民俗文化活动，并安排专人负责传统村落保护工作。

[第 3 条 · 传统村落保护经费安排 · 查看 Lean 形式化](邵阳市传统村落保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落保护经费安排。市、县级人民政府根据实际情况安排经费并纳入财政预算。 -/
def villageProtectionFunding (fundsArrangedAsNeeded includedInBudget : Bool) : Bool :=
  fundsArrangedAsNeeded && includedInBudget

theorem villageProtectionFundingNeedsIncludedInBudget (fundsArrangedAsNeeded : Bool) :
    villageProtectionFunding fundsArrangedAsNeeded false = false := by
  cases fundsArrangedAsNeeded <;> rfl

example : villageProtectionFunding true true = true := by decide
example : villageProtectionFunding true false = false := by decide
```

</details>

### [邵阳市农村集中式饮用水安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca)

索引公布日 2023-04-18，施行日 2023-06-01。

> 第一条　为了保障农村集中式饮用水安全，根据有关法律法规，结合本市实际，制定本规定。
> 本规定所称农村集中式饮用水是指从水源地集中取水，经统一净化和消毒后，由输水管网送至用户的生活饮用水。

[第 1 条 · 农村集中式饮用水的定义 · 查看 Lean 形式化](邵阳市农村集中式饮用水安全管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集中式饮用水的定义。集中取水、统一净化并消毒、经管网送至用户、供生活饮用。 -/
def centralSupply (source purification disinfection pipes domestic : Bool) : Bool :=
  source && purification && disinfection && pipes && domestic

theorem centralSupplyNeedsPipes (source purification disinfection domestic : Bool) :
    centralSupply source purification disinfection false domestic = false := by
  cases source <;> cases purification <;> cases disinfection <;> rfl

example : centralSupply true true true true true = true := by decide
example : centralSupply true true true false true = false := by decide
```

</details>

> 第七条　农村集中式饮用水供水单位应当采取下列安全供水措施：
> （一）供水水量、水质和水压符合规定标准，并保证安全稳定供水；
> （二）保持供水设施和周围环境清洁；
> （三）使用符合国家卫生标准的设备、管网和消毒剂，并加强维护管理；
> （四）自备水源供水设施、非饮用水供水设施不得与农村集中式饮用水供水设施、管网相连接；
> （五）法律法规规定的其他要求。

[第 7 条 · 供水单位保持清洁的义务 · 查看 Lean 形式化](邵阳市农村集中式饮用水安全管理若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水单位保持清洁的义务。供水设施与周围环境均须保持清洁。 -/
def cleanSupplyPremises (facilitiesClean surroundingsClean : Bool) : Bool :=
  facilitiesClean && surroundingsClean

theorem cleanSupplyPremisesNeedsSurroundingsClean (facilitiesClean : Bool) :
    cleanSupplyPremises facilitiesClean false = false := by
  cases facilitiesClean <;> rfl

example : cleanSupplyPremises true true = true := by decide
example : cleanSupplyPremises true false = false := by decide
```

</details>

### [邵阳市城市公园广场管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920)

索引公布日 2026-11-01，施行日 2026-11-01。

> 第十四条　禁止在城市公园、广场内焚烧杂物及产生有毒有害气体的物质，禁止向城市公园、广场内倾倒、抛洒废弃物或者排放污水、废水、废气、烟尘。

[第 14 条 · 城市公园、广场内的焚烧、废弃物处置与排放 · 查看 Lean 形式化](邵阳市城市公园广场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公园、广场内的焚烧、废弃物处置与排放。禁止在园内焚烧杂物或产生有毒有害气体的物质，以及向园内倾倒、抛洒废弃物或排放条文列举的污染物。 -/
def pollutingConductProhibited
    (targetsPark burnsMisc burnsHarmful dumpsWaste scattersWaste
      emitsSewage emitsWastewater emitsWasteGas emitsSmokeDust : Bool) : Bool :=
  targetsPark && (burnsMisc || burnsHarmful || dumpsWaste || scattersWaste ||
    emitsSewage || emitsWastewater || emitsWasteGas || emitsSmokeDust)

theorem harmfulBurningProhibited :
    pollutingConductProhibited true false true false false false false false false = true := by
  rfl

example : pollutingConductProhibited true false false false false false false false true = true := by
  rfl
example : pollutingConductProhibited false true true true true true true true true = false := by
  rfl
```

</details>

> 第十六条　禁止电动自行车和机动车进入城市公园、广场停车场以外的区域，但下列车辆除外：
> （一）老、幼、病、残者专用的非机动车；
> （二）正在执行任务的警车、消防车、救护车、工程救险车，以及电力、水务及通信等作业车辆；
> （三）驻园单位公务车辆，执行环卫、养护等园内管理任务车辆，公园观光车辆。
> 允许进入城市公园、广场的车辆，应当按照管理机构的要求行驶和停放。

[第 16 条 · 公园广场停车场之外的车辆进入限制与获准车辆管理 · 查看 Lean 形式化](邵阳市城市公园广场管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园广场停车场之外的车辆进入限制与获准车辆管理。停车场以外禁止电动自行车和机动车进入，法定例外车辆除外。获准进入的车辆按管理机构要求行驶和停放。 -/
def vehicleEntryProhibited
    (outsideParking electricBicycle motorVehicle listedException : Bool) : Bool :=
  outsideParking && (electricBicycle || motorVehicle) && !listedException

def admittedVehicleComplies (admitted followsDriving followsParking : Bool) : Bool :=
  !admitted || (followsDriving && followsParking)

theorem listedVehicleException (outsideParking electricBicycle motorVehicle : Bool) :
    vehicleEntryProhibited outsideParking electricBicycle motorVehicle true = false := by
  cases outsideParking <;> cases electricBicycle <;> cases motorVehicle <;> rfl

example : vehicleEntryProhibited true true false false = true := by rfl
example : vehicleEntryProhibited false true false false = false := by rfl
example : admittedVehicleComplies true true false = false := by rfl
example : admittedVehicleComplies true true true = true := by rfl
```

</details>

> 第十七条　禁止携带犬类或者其他具有攻击性的宠物进入城市综合公园和管理机构禁止进入的其他城市公园、广场。
> 携带宠物进入准入的城市公园、广场时，应当以牵引等方式有效管护，不得妨碍和危害他人，并及时清理排泄物。
> 管理机构应当在城市公园、广场设置告示牌，告知宠物入园的禁止事项或者相关注意事项。

[第 17 条 · 公园广场的宠物准入与携带人义务 · 查看 Lean 形式化](邵阳市城市公园广场管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园广场的宠物准入与携带人义务。城市综合公园或管理机构禁止进入的其他城市公园、广场禁止携带犬类或其他攻击性宠物。携带宠物进入准入地点须有效管护，不得妨碍或危害他人，并及时清理排泄物。 -/
def petEntryProhibited
    (comprehensivePark otherParkWithBan dog otherAggressivePet : Bool) : Bool :=
  (comprehensivePark || otherParkWithBan) && (dog || otherAggressivePet)

def petKeeperComplies
    (effectiveControl obstructs harms timelyCleanup : Bool) : Bool :=
  effectiveControl && !obstructs && !harms && timelyCleanup

theorem harmDefeatsPetCompliance (effectiveControl obstructs timelyCleanup : Bool) :
    petKeeperComplies effectiveControl obstructs true timelyCleanup = false := by
  cases effectiveControl <;> cases obstructs <;> cases timelyCleanup <;> rfl

example : petEntryProhibited false true false true = true := by rfl
example : petEntryProhibited false false true false = false := by rfl
example : petKeeperComplies true false false true = true := by rfl
example : petKeeperComplies true true false true = false := by rfl
```

</details>

### [邵阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c)

索引公布日 2020-12-24，施行日 2021-04-01。

> 第十八条　鼓励和支持个人无偿献血和自愿捐献造血干细胞、人体（遗体）组织和器官等行为。
> 鼓励和支持公民参加应急救护、逃生避险知识技能培训，提高自救、互救能力。

[第 18 条 · 第二款公民参加知识技能培训的鼓励与支持 · 查看 Lean 形式化](邵阳市文明行为促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公民参加知识技能培训的鼓励与支持。公民参加应急救护或逃生避险知识技能培训属于鼓励与支持的范围。 -/
inductive TrainingTopic where
  | emergencyFirstAid
  | escapeAndRiskAvoidance
  | other
  deriving DecidableEq

def citizenTrainingSupported (isCitizen attends : Bool) (topic : TrainingTopic) : Bool :=
  isCitizen && attends &&
    (decide (topic = .emergencyFirstAid) || decide (topic = .escapeAndRiskAvoidance))

theorem eligibleCitizenTrainingIsSupported (topic : TrainingTopic)
    (eligible : topic = .emergencyFirstAid ∨ topic = .escapeAndRiskAvoidance) :
    citizenTrainingSupported true true topic = true := by
  rcases eligible with h | h <;> subst topic <;> decide

example : citizenTrainingSupported true true .escapeAndRiskAvoidance = true := by decide
example : citizenTrainingSupported true true .other = false := by decide
example : citizenTrainingSupported true false .emergencyFirstAid = false := by decide
```

</details>

> 第三十条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的行政处罚幅度范围内从重处罚。

[第 30 条 · 有关行政执法部门适用从重处罚 · 查看 Lean 形式化](邵阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关行政执法部门适用从重处罚。实施条例规定的不文明行为，拒不改正或者多次违反的，得在法定行政处罚幅度内从重处罚。 -/
def heavierPenaltyEligible (covered refused repeated withinRange : Bool) : Bool :=
  covered && (refused || repeated) && withinRange

theorem heavierPenaltyGrounds (refused repeated : Bool) :
    heavierPenaltyEligible true refused repeated true = (refused || repeated) := by
  cases refused <;> cases repeated <;> rfl

example : heavierPenaltyEligible true false true true = true := by rfl
example : heavierPenaltyEligible true true true false = false := by rfl
```

</details>

### [邵阳市社区戒毒社区康复条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6)

索引公布日 2025-12-21，施行日 2026-01-01。

> 第一条　为了规范社区戒毒和社区康复工作，帮助社区戒毒社区康复人员戒除毒瘾、恢复健康、融入社会，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的两项规范对象 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的两项规范对象。本条例旨在规范社区戒毒和社区康复工作。 -/
def coversBothPrograms (communityDetox communityRehabilitation : Bool) : Bool :=
  communityDetox && communityRehabilitation

theorem coversBothProgramsNeedsCommunityRehabilitation (communityDetox : Bool) :
    coversBothPrograms communityDetox false = false := by
  cases communityDetox <;> rfl

example : coversBothPrograms true true = true := by decide
example : coversBothPrograms true false = false := by decide
```

</details>

> 第三条　市、县（市、区）人民政府负责组织、协调、指导和督促辖区内的社区戒毒社区康复工作，将社区戒毒社区康复工作纳入国民经济和社会发展规划，根据实际需要安排工作经费，并列入本级财政预算予以保障。
> 市、县（市、区）人民政府应当围绕社区戒毒社区康复工作的组织保障、戒毒治疗、康复指导、救助服务等建立工作综合评估体系，促进社区戒毒社区康复工作健康发展。
> 公安机关应当按照自身职责，依法责令社区戒毒、社区康复；对社区戒毒社区康复人员进行登记、管控和吸毒检测；配合相关部门监督管理辖区内的戒毒医疗机构、戒毒药物维持治疗机构和社会力量依法开办的公益性戒毒康复场所；指导和支持辖区内的社区戒毒社区康复工作。
> 教育、民政、司法、财政、人力资源和社会保障、住房和城乡建设、农业农村、卫生健康、市场监督管理、医疗保障等主管部门应当按照各自职责，将社区戒毒社区康复相关工作纳入本单位整体工作规划，依法落实社区戒毒社区康复人员戒毒治疗、康复指导、就业安置、救助服务等工作。
> 工会、共青团、妇联、残联、红十字会等群团组织，应当结合各自职责，协助开展社区戒毒社区康复相关工作。

[第 3 条 · 市、县级政府工作经费保障 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级政府工作经费保障。根据实际需要安排工作经费，并列入本级财政预算。 -/
def workFundingSecured (fundsArrangedAsNeeded includedInBudget : Bool) : Bool :=
  fundsArrangedAsNeeded && includedInBudget

theorem workFundingSecuredNeedsIncludedInBudget (fundsArrangedAsNeeded : Bool) :
    workFundingSecured fundsArrangedAsNeeded false = false := by
  cases fundsArrangedAsNeeded <;> rfl

example : workFundingSecured true true = true := by decide
example : workFundingSecured true false = false := by decide
```

</details>

> 第七条　社区戒毒社区康复人员在执行期间因户籍地、居住地发生变化需要变更执行地的，本人可以向原执行地公安机关提出书面申请。对符合变更条件的，由原执行地公安机关作出变更执行地决定，并将变更社区戒毒社区康复执行地决定通知社区戒毒社区康复人员、原执行地乡（镇）人民政府、街道办事处。原执行地乡（镇）人民政府、街道办事处应当函告变更后执行地乡（镇）人民政府、街道办事处，变更后执行地乡（镇）人民政府、街道办事处应当予以接收，并落实管控措施。

[第 7 条 · 向原执行地公安机关提出申请 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向原执行地公安机关提出申请。执行期间因户籍地或居住地变化需要变更执行地的，由本人书面申请。 -/
def changeApplicationMeetsForm (relocationRequiresChange writtenByApplicant : Bool) : Bool :=
  relocationRequiresChange && writtenByApplicant

theorem changeApplicationMeetsFormNeedsWrittenByApplicant (relocationRequiresChange : Bool) :
    changeApplicationMeetsForm relocationRequiresChange false = false := by
  cases relocationRequiresChange <;> rfl

example : changeApplicationMeetsForm true true = true := by decide
example : changeApplicationMeetsForm true false = false := by decide
```

</details>

> 第八条　社区戒毒社区康复人员需要临时离开执行地所在县级行政区域不满三日的，应当口头向执行地社区戒毒社区康复工作小组报告。
> 社区戒毒社区康复人员需要临时离开执行地所在县级行政区域三日以上不满三个月，且不需要变更执行地的，须向执行地乡（镇）人民政府、街道办事处书面报告。经同意离开的，由执行地公安机关委托临时外出居住地公安机关负责落实临时管控措施。
> 社区戒毒社区康复人员需要离开执行地所在县级行政区域三个月以上，但不符合变更执行地条件的，须向执行地乡（镇）人民政府、街道办事处书面报告。经同意离开的，执行地乡（镇）人民政府、街道办事处可以委托外出居住地乡（镇）人民政府、街道办事处代为执行社区戒毒社区康复服务管理各项措施。

[第 8 条 · 临时外出不足三日的口头报告 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时外出不足三日的口头报告。临时离开执行地所在县级行政区域不足三日，应向工作小组口头报告。 -/
def oralReportRequired (leavesCounty : Bool) (days : Nat) : Bool :=
  leavesCounty && decide (days < 3)

theorem oralReportExcludesThreeDays (leavesCounty : Bool) :
    oralReportRequired leavesCounty 3 = false := by
  cases leavesCounty <;> rfl

example : oralReportRequired true 2 = true := by decide
example : oralReportRequired true 3 = false := by decide
```

</details>

> 第九条　对离开执行地需要定期接受吸毒检测的社区戒毒社区康复人员，执行地乡（镇）人民政府、街道办事处可以委托外出地公安机关或者具备检测条件的乡（镇）人民政府、街道办事处进行检测。
> 社区戒毒社区康复人员在外出地公安机关或者乡（镇）人民政府、街道办事处不能进行吸毒检测的，可以在具有资质的检测机构进行吸毒检测，并由检测机构将检测资质、检测现场录音录像，检测人员签字、检测机构盖章的检测报告传回执行地公安机关或者乡（镇）人民政府、街道办事处。

[第 9 条 · 外出地检测结果报告的行政凭证 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外出地检测结果报告的行政凭证。资质机构传回的检测报告须有检测人员签字和检测机构盖章。 -/
def reportHasBothAuthentications (personnelSigned institutionStamped : Bool) : Bool :=
  personnelSigned && institutionStamped

theorem reportHasBothAuthenticationsNeedsInstitutionStamped (personnelSigned : Bool) :
    reportHasBothAuthentications personnelSigned false = false := by
  cases personnelSigned <;> rfl

example : reportHasBothAuthentications true true = true := by decide
example : reportHasBothAuthentications true false = false := by decide
```

</details>

> 第十三条　用人单位招用工作人员的，除法律、法规和国务院决定规定社区戒毒社区康复人员不得从事的岗位外，不得歧视社区戒毒社区康复人员。
> 用人单位招用社区戒毒社区康复人员，签订一年以上劳动合同并按规定缴纳社会保险费的，按照有关规定依法享受社会保险补贴。
> 用人单位招用社区戒毒社区康复人员或者向社区戒毒社区康复工作机构进行捐赠的，经税务部门核准后，按照有关规定依法享受税收优惠政策。
> 用人单位依托所属培训机构或者县级以上人民政府认定的培训机构对社区戒毒社区康复人员进行培训，社区戒毒社区康复人员通过职业技能考核或鉴定取得职业资格证书的，根据培训后继续履行劳动合同情况，用人单位按照有关规定依法享受定额职业培训补贴。

[第 13 条 · 社会保险补贴的合同期限和缴费门槛 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会保险补贴的合同期限和缴费门槛。招用社区戒毒社区康复人员的用人单位须签订一年以上合同并按规定缴纳社会保险费。 -/
def meetsInsuranceSubsidyConditions (contractMonths : Nat) (contributed : Bool) : Bool :=
  decide (12 ≤ contractMonths) && contributed

theorem subsidyNeedsContribution (contractMonths : Nat) :
    meetsInsuranceSubsidyConditions contractMonths false = false := by
  unfold meetsInsuranceSubsidyConditions
  simp

example : meetsInsuranceSubsidyConditions 12 true = true := by decide
example : meetsInsuranceSubsidyConditions 11 true = false := by decide
example : meetsInsuranceSubsidyConditions 12 false = false := by decide
```

</details>

> 第十四条　社区戒毒社区康复人员在社区戒毒社区康复期间，逃避或者拒绝接受吸毒检测、擅自离开执行地所在县（市、区）的，第一次和第二次均由执行地社区戒毒社区康复工作小组予以告诫，并制作告诫书交社区戒毒社区康复人员签字后装入其个人管理档案。
> 社区康复人员有拒绝接受社区康复、在社区康复期间逃避或者拒绝接受吸毒检测三次以上、擅自离开社区康复执行地所在县（市、区）三次以上或者累计超过三十日情形之一的，公安机关可以依法责令其接受社区戒毒。社区康复人员在社区康复期间吸食或者注射毒品的，除法律规定不适用强制隔离戒毒的人员外，由公安机关依法作出责令强制隔离戒毒的决定。
> 社区戒毒人员有拒绝接受社区戒毒、在社区戒毒期间吸食或者注射毒品、逃避或者拒绝接受检测三次以上、擅自离开社区戒毒执行地所在县（市、区）三次以上或者累计超过三十日、经社区戒毒后再次吸食或者注射毒品情形之一的，除法律规定不适用强制隔离戒毒的人员外，由公安机关依法作出责令强制隔离戒毒的决定。

[第 14 条 · 擅自离开执行地所在县级行政区域的书面告诫程序 · 查看 Lean 形式化](邵阳市社区戒毒社区康复条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自离开执行地所在县级行政区域的书面告诫程序。第一次和第二次由工作小组告诫，告诫书由本人签字后归入个人管理档案。 -/
def writtenWarningProcedure (unauthorizedDeparture : Bool) (occurrence : Nat) : Bool :=
  unauthorizedDeparture && decide (occurrence = 1 ∨ occurrence = 2)

theorem warningProcedureExcludesThird (unauthorizedDeparture : Bool) :
    writtenWarningProcedure unauthorizedDeparture 3 = false := by
  cases unauthorizedDeparture <;> rfl

example : writtenWarningProcedure true 2 = true := by decide
example : writtenWarningProcedure true 3 = false := by decide
```

</details>

> 第十五条　本条例自2026年1月1日起施行。

[第 15 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [邵阳市乡村公路管理养护规定](原文/邵阳市乡村公路管理养护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 普遍禁止](条文补录701.lean#L14) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [7](邵阳市乡村公路管理养护规定.lean#L11) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 9 条 · 同句分段核对义务与义务](条文补录14805.lean#L12) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 并列义务](条文补录401.lean#L15) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L14) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 16 条 · 罚款区间](数值规则.lean#L11) · [第 17 条 · 何时开始施行](条文补录001.lean#L14) |
| [邵阳市人民代表大会及其常务委员会制定地方性法规条例](原文/邵阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](邵阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 12 条 · 派员职责核对](条文补录2801.lean#L39) · [第 13 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 14 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 16 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 决定审批主体](条文补录2201.lean#L12) · [第 22 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L52) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 30 条 · 数量下限](条文补录101.lean#L39) · [第 31 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 32 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 过半数](条文补录101.lean#L50) · [第 35 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 36 条 · 期限余量](数值规则.lean#L27) · [第 37 条 · 日数余量](条文补录001.lean#L46) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 决定审批主体](条文补录2201.lean#L25) · [第 40 条 · 日数余量](条文补录001.lean#L61) · [第 41 条 · 编制文件](条文补录1601.lean#L25) · [第 42 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 43 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 44 条 · 义务](行为规范001.lean#L23) · [第 45 条 · 并列行为核对](条文补录2301.lean#L12) · [第 46 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [47](邵阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L26) · [第 48 条 · 报告报送要求](条文补录2401.lean#L11) · [第 49 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 50 条 · 条件义务](条文补录401.lean#L54) · [第 51 条 · 条件义务](条文补录401.lean#L67) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L28) |
| [邵阳市传统村落保护规定](原文/邵阳市传统村落保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [3](邵阳市传统村落保护规定.lean#L11) · [第 4 条 · 并列行为核对](条文补录2301.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L30) · [第 6 条 · 规划方案核对](条文补录1401.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 会同办理](条文补录1201.lean#L13) · [第 12 条 · 鼓励事项](条文补录1501.lean#L54) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 何时开始施行](条文补录001.lean#L74) |
| [邵阳市农村集中式饮用水安全管理若干规定](原文/邵阳市农村集中式饮用水安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca) | 10 | [1](邵阳市农村集中式饮用水安全管理若干规定.lean#L11) · [第 2 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 数量下限](条文补录101.lean#L65) · [第 5 条 · 办理管理主体](条文补录2201.lean#L38) · [第 6 条 · 并列三项任务](条文补录1101.lean#L13) · [7](邵阳市农村集中式饮用水安全管理若干规定.lean#L27) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 9 条 · 制定文件](条文补录1601.lean#L51) · [第 10 条 · 何时开始施行](条文补录001.lean#L87) |
| [邵阳市城市公园广场管理条例](原文/邵阳市城市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920) | 31 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L86) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 并列义务](条文补录401.lean#L93) · [第 6 条 · 分项义务](条文补录301.lean#L48) · [第 7 条 · 分项义务](条文补录301.lean#L71) · [第 8 条 · 分项义务](条文补录301.lean#L91) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L48) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 13 条 · 禁止](行为规范001.lean#L52) · [14](邵阳市城市公园广场管理条例.lean#L11) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [16](邵阳市城市公园广场管理条例.lean#L31) · [17](邵阳市城市公园广场管理条例.lean#L56) · [第 18 条 · 禁止行为](条文补录001.lean#L113) · [第 19 条 · 义务](行为规范001.lean#L56) · [第 20 条 · 义务](行为规范001.lean#L60) · [第 21 条 · 罚款区间](数值规则.lean#L40) · [第 22 条 · 罚款区间](条文补录001.lean#L134) · [第 23 条 · 罚款区间](条文补录001.lean#L147) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L160) · [第 26 条 · 罚款区间](条文补录001.lean#L174) · [第 27 条 · 任一情形](条文补录001.lean#L190) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 31 条 · 何时开始施行](条文补录14401.lean#L14) |
| [邵阳市文明行为促进条例](原文/邵阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L145) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 11 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 义务](行为规范001.lean#L128) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L138) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [18](邵阳市文明行为促进条例.lean#L36) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 20 条 · 周期办理](条文补录1201.lean#L78) · [第 21 条 · 开展活动](条文补录1701.lean#L64) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 26 条 · 办理程度核对](条文补录2501.lean#L39) · [第 27 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 28 条 · 罚款区间](条文补录001.lean#L349) · [第 29 条 · 罚款区间](数值规则.lean#L94) · [30](邵阳市文明行为促进条例.lean#L11) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L362) |
| [邵阳市社区戒毒社区康复条例](原文/邵阳市社区戒毒社区康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6) | 15 | [1](邵阳市社区戒毒社区康复条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L162) · [3](邵阳市社区戒毒社区康复条例.lean#L26) · [第 4 条 · 分项义务](条文补录301.lean#L180) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 6 条 · 条件义务](条文补录401.lean#L223) · [7](邵阳市社区戒毒社区康复条例.lean#L45) · [8](邵阳市社区戒毒社区康复条例.lean#L60) · [9](邵阳市社区戒毒社区康复条例.lean#L77) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 鼓励事项](条文补录1501.lean#L180) · [第 12 条 · 组织活动](条文补录1701.lean#L90) · [13](邵阳市社区戒毒社区康复条例.lean#L93) · [14](邵阳市社区戒毒社区康复条例.lean#L113) · [15](施行日期.lean#L1) |
| [邵阳市乡村清洁条例](原文/邵阳市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 制定文件](条文补录1601.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 明示途径核对](条文补录2701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 村居委员会职责](条文补录701.lean#L27) · [第 9 条 · 主体权利行使](条文补录901.lean#L12) · [第 10 条 · 两项禁止](条文补录601.lean#L27) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 主体许可行为](条文补录901.lean#L25) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 鼓励事项](条文补录1501.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L27) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 20 条 · 何时开始施行](条文补录14201.lean#L14) |
| [邵阳市地方特色食品传承与发展条例](原文/邵阳市地方特色食品传承与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 4 条 · 义务](行为规范001.lean#L41) · [第 5 条 · 并列义务](条文补录401.lean#L80) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 7 条 · 分句条件义务](条文补录601.lean#L53) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 14 条 · 并列两项任务](条文补录1101.lean#L39) · [第 15 条 · 并列两项任务](条文补录1101.lean#L52) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 何时开始施行](条文补录001.lean#L100) |
| [邵阳市城市绿化条例](原文/邵阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 鼓励事项](条文补录1501.lean#L124) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 工作日数余量](条文补录001.lean#L208) · [第 7 条 · 并列义务](条文补录401.lean#L106) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L71) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 转引依据与办理记录](条文补录14804.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L75) · [第 17 条 · 并列义务](条文补录401.lean#L119) · [第 18 条 · 禁止](行为规范001.lean#L79) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 会同办理](条文补录1201.lean#L26) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 义务](行为规范001.lean#L83) · [第 25 条 · 义务](行为规范001.lean#L87) · [第 26 条 · 禁止行为](条文补录001.lean#L224) · [第 27 条 · 义务](行为规范001.lean#L91) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L53) · [第 30 条 · 责令事项核对](条文补录2601.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L244) · [第 32 条 · 罚款区间](条文补录001.lean#L257) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录14803.lean#L12) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 36 条 · 何时开始施行](条文补录001.lean#L270) |
| [邵阳市大气颗粒物污染防治条例](原文/邵阳市大气颗粒物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L111) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 社会公开](条文补录1201.lean#L39) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 8 条 · 清单义务适用](条文补录2001.lean#L13) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 明示途径核对](条文补录2701.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L98) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 职责分工事项](条文补录801.lean#L101) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L102) · [第 24 条 · 义务](行为规范001.lean#L106) · [第 25 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 罚款区间](条文补录001.lean#L283) · [第 28 条 · 罚款区间](数值规则.lean#L66) · [第 29 条 · 罚款区间](条文补录001.lean#L296) · [第 30 条 · 罚款区间](条文补录001.lean#L310) · [第 31 条 · 组织实施主体](条文补录2201.lean#L51) · [第 32 条 · 何时开始施行](条文补录14201.lean#L42) |
| [邵阳市小广告发布管理若干规定](原文/邵阳市小广告发布管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732) | 11 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L128) · [第 3 条 · 职责分工事项](条文补录801.lean#L116) · [第 4 条 · 条件义务](条文补录401.lean#L158) · [第 5 条 · 期限余量](数值规则.lean#L79) · [第 6 条 · 办理管理主体](条文补录2201.lean#L64) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14801.lean#L12) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [第 10 条 · 条件义务](条文补录401.lean#L171) · [第 11 条 · 何时开始施行](条文补录001.lean#L323) |
| [邵阳市崀山脐橙产业促进条例](原文/邵阳市崀山脐橙产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe) | 10 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 2 条 · 直接负责事项](条文补录801.lean#L131) · [第 3 条 · 义务](行为规范001.lean#L113) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L117) · [第 6 条 · 义务](行为规范001.lean#L121) · [第 7 条 · 并列四项任务](条文补录1101.lean#L78) · [第 8 条 · 社会公开](条文补录1201.lean#L65) · [第 9 条 · 并列两项任务](条文补录1101.lean#L91) · [第 10 条 · 何时开始施行](条文补录001.lean#L336) |
| [邵阳市村庄规划和村民建房管理条例](原文/邵阳市村庄规划和村民建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 并列义务](条文补录401.lean#L184) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 可选办理方式](条文补录3101.lean#L40) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 比例上限](条文补录101.lean#L80) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 层级权限核对](条文补录4701.lean#L58) · [第 14 条 · 数量下限](条文补录101.lean#L93) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 鼓励事项](条文补录1501.lean#L166) · [第 20 条 · 任一情形](条文补录001.lean#L375) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 义务](行为规范001.lean#L135) · [第 24 条 · 层级履行核对](条文补录4701.lean#L73) · [第 25 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 27 条 · 条件义务](条文补录401.lean#L210) · [第 28 条 · 层级履行核对](条文补录4701.lean#L88) · [第 29 条 · 分句条件义务](条文补录601.lean#L144) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 31 条 · 并列行为核对](条文补录2301.lean#L54) · [第 32 条 · 责令事项核对](条文补录2601.lean#L40) · [第 33 条 · 任一情形](条文补录001.lean#L394) · [第 34 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 35 条 · 何时开始施行](条文补录001.lean#L413) |
| [邵阳市武冈历史文化名城保护条例](原文/邵阳市武冈历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 义务](行为规范001.lean#L142) · [第 5 条 · 阶段义务](条文补录501.lean#L54) · [第 6 条 · 阶段义务](条文补录501.lean#L67) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 普遍禁止](条文补录701.lean#L79) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 10 条 · 义务](行为规范001.lean#L146) · [第 11 条 · 义务](行为规范001.lean#L150) · [第 12 条 · 义务](行为规范001.lean#L154) · [第 13 条 · 义务](行为规范001.lean#L158) · [第 14 条 · 义务](行为规范001.lean#L162) · [第 15 条 · 罚款区间](数值规则.lean#L107) · [第 16 条 · 何时开始施行](条文补录14201.lean#L56) |
| [邵阳市资江保护条例](原文/邵阳市资江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 义务与禁止](条文补录601.lean#L170) · [第 10 条 · 分句条件禁止](条文补录601.lean#L183) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 13 条 · 并列三项任务](条文补录1101.lean#L117) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 17 条 · 办理管理主体](条文补录2201.lean#L77) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 21 条 · 加强工作](条文补录1701.lean#L116) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 23 条 · 加强工作](条文补录1701.lean#L129) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L65) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 29 条 · 并列两项任务](条文补录1101.lean#L130) · [第 30 条 · 分项义务](条文补录301.lean#L204) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 32 条 · 并列两项任务](条文补录1101.lean#L143) · [第 33 条 · 协同职责核对](条文补录2801.lean#L65) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 35 条 · 明示途径核对](条文补录2701.lean#L64) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 38 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 39 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 41 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 44 条 · 责令事项核对](条文补录2601.lean#L54) · [第 45 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 46 条 · 何时开始施行](条文补录001.lean#L426) |
| [邵阳市邵水保护条例](原文/邵阳市邵水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 协助职责核对](条文补录2801.lean#L78) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 7 条 · 工作日数余量](条文补录001.lean#L439) · [第 8 条 · 分句条件义务](条文补录601.lean#L209) · [第 9 条 · 公示公开要求](条文补录2401.lean#L24) · [第 10 条 · 分句条件禁止](条文补录601.lean#L222) · [第 11 条 · 义务](行为规范001.lean#L169) · [第 12 条 · 义务与禁止](条文补录601.lean#L235) · [第 13 条 · 义务](行为规范001.lean#L173) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 15 条 · 义务](行为规范001.lean#L177) · [第 16 条 · 义务](行为规范001.lean#L181) · [第 17 条 · 加强工作](条文补录1701.lean#L142) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 19 条 · 提前量](条文补录101.lean#L105) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 22 条 · 禁止行为](条文补录001.lean#L454) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 26 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 27 条 · 罚款区间](数值规则.lean#L122) · [第 28 条 · 罚款区间](条文补录001.lean#L474) · [第 29 条 · 法律法规转致](条文补录1001.lean#L78) · [第 30 条 · 何时开始施行](条文补录14201.lean#L70) |
