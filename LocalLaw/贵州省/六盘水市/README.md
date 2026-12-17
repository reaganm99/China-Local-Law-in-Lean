# 六盘水市地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 446 / 446 个可计条号，其中 435 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [六盘水市六枝河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十条　六枝河实施综合调水，保障基本生态用水，提升水体自净能力，促进水质改善，维护水体的生态功能。

[第 10 条 · 六枝河综合调水 · 查看 Lean 形式化](六盘水市六枝河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 六枝河综合调水。综合调水方案应保障基本生态用水。 -/
def meetsDiversionGoals (basicUse selfPurification waterQuality ecologicalFunction : Bool) : Bool :=
  basicUse && selfPurification && waterQuality && ecologicalFunction

theorem basicUseOfDiversion (b s q e : Bool) (h : meetsDiversionGoals b s q e = true) :
    b = true := by
  cases b <;> simp [meetsDiversionGoals] at *

example : meetsDiversionGoals true true true true = true := by decide
example : meetsDiversionGoals false true true true = false := by decide
```

</details>

### [六盘水市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5)

按索引 2025-03-31 公布版本，2025-04-01 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](六盘水市地方立法条例.lean#L13)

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

### [六盘水市城市地下综合管廊管理条例](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7)

索引公布日 2019-10-25，施行日 2020-01-01。

> 第三条　本条例所称城市地下综合管廊（以下简称管廊），是指在城市地下用于集中敷设市政管线的公共隧道。
> 本条例所称市政管线（以下简称管线），是指城市范围内为满足单位和个人生活、生产需要的给水、排水、再生水、燃气、热力、供冷、电力、通信、照明、广播电视、交通信号等市政公用设施管线。

[第 3 条 · 管廊定义 · 查看 Lean 形式化](六盘水市城市地下综合管廊管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管廊定义。城市地下用于集中敷设市政管线的公共隧道属于管廊。 -/
def municipalTunnel (urban underground publicTunnel centralizedMunicipalLines : Bool) : Bool :=
  urban && underground && publicTunnel && centralizedMunicipalLines

theorem municipal_tunnel_qualifies : municipalTunnel true true true true = true := by decide

example : municipalTunnel true true true true = true := by decide
example : municipalTunnel true true false true = false := by decide
```

</details>

> 第十条　管廊专项规划应当符合城市总体规划，并按照因地制宜、远近兼顾、全面规划、统一实施的原则，与地下管线、地下空间开发利用、道路交通、海绵城市、城市排水防涝、人民防空等专项规划相衔接。

[第 10 条 · 专项规划编制 · 查看 Lean 形式化](六盘水市城市地下综合管廊管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划编制。管廊专项规划须符合总体规划并与相关专项规划衔接。 -/
def planningRequirements (generalPlan principles relatedPlans : Bool) : Bool :=
  generalPlan && principles && relatedPlans

theorem coordination_alone_insufficient (principles : Bool) :
    planningRequirements false principles true = false := by
  cases principles <;> decide

example : planningRequirements true true true = true := by decide
example : planningRequirements true true false = false := by decide
```

</details>

> 第十六条　按照管廊专项规划的要求，对于已建设管廊的城市道路，相关行政主管部门不得批准任何单位挖掘道路敷设管线，但下列情形除外：
> （一）根据国家标准或者规范无法纳入管廊的管线；
> （二）管廊与外部用户的连接管线；
> （三）管廊已经满载；
> （四）城市人民政府批准的其他情形。
> 其中第（四）项在批准前应当由建设行政主管部门组织论证。

[第 16 条 · 已建设管廊道路的挖掘审批 · 查看 Lean 形式化](六盘水市城市地下综合管廊管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建设管廊道路的挖掘审批。原则上不得批准挖掘道路敷设管线，法定情形除外。第四项在批准前须组织论证。 -/
def excavationProhibited (corridorBuilt excludedByStandards connection full cityApproval priorReview : Bool) : Bool :=
  corridorBuilt && !(excludedByStandards || connection || full || (cityApproval && priorReview))

theorem other_case_needs_prior_review :
    excavationProhibited true false false false true false = true := by decide

example : excavationProhibited true false false false false false = true := by decide
example : excavationProhibited true false true false false false = false := by decide
```

</details>

### [六盘水市城镇生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二十一条　依法禁止和限制生产、销售、使用不可降解塑料袋等一次性塑料制品，鼓励、引导减少使用和积极回收一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品。

[第 21 条 · 一次性塑料制品的替代产品推广 · 查看 Lean 形式化](六盘水市城镇生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次性塑料制品的替代产品推广。推广应用的替代品具备可循环、易回收、可降解且无害四项特性。 -/
def eligibleForPromotion (circulable easyToRecycle degradable harmless : Bool) : Bool :=
  circulable && easyToRecycle && degradable && harmless

theorem harmlessnessOfPromotedAlternative (c r d h : Bool)
    (eligible : eligibleForPromotion c r d h = true) : h = true := by
  simp [eligibleForPromotion, Bool.and_eq_true] at eligible
  exact eligible.2

example : eligibleForPromotion true true true true = true := by decide
example : eligibleForPromotion true true true false = false := by decide
```

</details>

> 第二十四条　机关、企业事业单位、社会团体和其他组织应当推行绿色办公，推广无纸化办公，优先采购节能、节水、可以循环利用和资源化利用的办公用品。

[第 24 条 · 机关、企事业单位、社会团体和其他组织的办公用品采购 · 查看 Lean 形式化](六盘水市城镇生活垃圾分类管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关、企事业单位、社会团体和其他组织的办公用品采购。按条文所列节能、节水、可以循环利用和资源化利用特性判断优先采购条件。 -/
def preferredOfficeSupplies (energySaving waterSaving reusable recoverableAsResource : Bool) : Bool :=
  energySaving && waterSaving && reusable && recoverableAsResource

theorem conservationOfPreferredSupplies (e w u r : Bool)
    (h : preferredOfficeSupplies e w u r = true) : e = true ∧ w = true := by
  simp [preferredOfficeSupplies, Bool.and_eq_true] at h
  exact h.1.1

example : preferredOfficeSupplies true true true true = true := by decide
example : preferredOfficeSupplies true false true true = false := by decide
```

</details>

### [六盘水市机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　机动车和非道路移动机械排气污染防治工作坚持预防为主、防治结合、公众参与、损害担责的原则。

[第 3 条 · 排气污染防治原则 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排气污染防治原则。预防为主、防治结合、公众参与、损害担责共同适用。 -/
def preventionPrinciples (prevention jointControl participation liability : Bool) : Bool :=
  prevention && jointControl && participation && liability

theorem participation_required (prevention jointControl liability : Bool) :
    preventionPrinciples prevention jointControl false liability = false := by
  cases prevention <;> cases jointControl <;> cases liability <;> decide

example : preventionPrinciples true true true true = true := by decide
example : preventionPrinciples true true true false = false := by decide
```

</details>

> 第十八条　生态环境主管部门可以在机动车集中停放地、维修地，对在用机动车大气污染物排放状况进行监督抽测。
> 生态环境主管部门可以会同公安机关交通管理部门采用现场检测、电子监控、摄像拍照、遥感监测、车载诊断系统检查等技术手段，在不影响正常通行的情况下，对在道路上行驶的机动车大气污染物排放状况进行监督抽测。
> 监督抽测使用的仪器设备应当按照有关规定检定合格，并符合公安机关交通管理部门图像、视频取证技术规范要求。

[第 18 条 · 监督抽测的行政条件 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督抽测的行政条件。生态环境主管部门可在集中停放地或维修地抽测。道路抽测须不影响正常通行。设备须检定合格并符合取证规范。 -/
inductive SamplingPlace where
  | parking | repair | road | other

def samplingConditions (place : SamplingPlace) (environmentAuthority jointTrafficAuthority
    normalTraffic verifiedEquipment evidenceStandards : Bool) : Bool :=
  environmentAuthority && verifiedEquipment && evidenceStandards &&
    (match place with
      | .parking | .repair => true
      | .road => jointTrafficAuthority && normalTraffic
      | .other => false)

theorem road_testing_requires_normal_traffic :
    samplingConditions .road true true false true true = false := by decide

example : samplingConditions .repair true false false true true = true := by decide
example : samplingConditions .parking true true true false true = false := by decide
```

</details>

> 第二十四条　生态环境主管部门可以会同自然资源、住房城乡建设、交通运输、水务等部门，对非道路移动机械的大气污染物排放状况进行监督检查，排放不合格的，不得使用。

[第 24 条 · 非道路移动机械监督检查 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非道路移动机械监督检查。生态环境主管部门可会同相关部门进行监督检查，排放不合格的机械不得使用。 -/
def machineryUseProhibited (nonRoad emissionsQualified : Bool) : Bool :=
  nonRoad && !emissionsQualified

theorem failed_inspection_prohibits_use : machineryUseProhibited true false = true := by decide

example : machineryUseProhibited true false = true := by decide
example : machineryUseProhibited true true = false := by decide
```

</details>

> 第二十五条　违反本条例第十一条第一款规定，驾驶超过标准排放大气污染物或者排放黑烟等明显可见污染物的机动车上道路行驶的，由公安机关交通管理部门处以警告或者二百元罚款。
> 违反本条例第十一条第二款规定，使用超过标准排放大气污染物的非道路移动机械的，由生态环境主管部门责令改正，处每辆五千元的罚款。

[第 25 条 · 排气违法行政处理 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排气违法行政处理。违法驾驶上道路的机动车处警告或者二百元罚款。使用超标非道路移动机械责令改正并每辆罚五千元。 -/
inductive EmissionsResponse where
  | warningOrFine (yuan : Nat)
  | correctionAndFine (yuan : Nat)
  deriving DecidableEq

def motorVehicleResponse (drivenOnRoad excessive visiblyPolluting : Bool) : Option EmissionsResponse :=
  if drivenOnRoad && (excessive || visiblyPolluting) then some (.warningOrFine 200) else none

def machineryResponse (used excessive : Bool) (units : Nat) : Option EmissionsResponse :=
  if used && excessive then some (.correctionAndFine (units * 5000)) else none

theorem three_nonroad_units : machineryResponse true true 3 = some (.correctionAndFine 15000) := by decide

example : motorVehicleResponse true false true = some (.warningOrFine 200) := by decide
example : motorVehicleResponse false true true = none := by decide
```

</details>

> 第二十八条　国家机关及其工作人员在机动车和非道路移动机械排气污染防治工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。

[第 28 条 · 未构成犯罪的失职行为 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未构成犯罪的失职行为。对有列明行为尚不构成犯罪的直接负责人员和其他直接责任人依法处分。 -/
def disciplineUnderArticle (workRelated misconduct crime supervisor directlyResponsible : Bool) : Bool :=
  workRelated && misconduct && !crime && (supervisor || directlyResponsible)

theorem discipline_branch_requires_noncrime :
    disciplineUnderArticle true true true true true = false := by decide

example : disciplineUnderArticle true true false false true = true := by decide
example : disciplineUnderArticle true true false false false = false := by decide
```

</details>

> 第三十一条　农业机械以及因国防、安全生产、应急救援等公共利益需要使用的机动车和非道路移动机械不适用本条例。

[第 31 条 · 排除适用的情形 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排除适用的情形。农业机械，以及因相关公共利益需要使用的机动车和非道路移动机械，排除适用。 -/
def excludedFromRegulation (agricultural coveredVehicleOrMachine publicInterestUse : Bool) : Bool :=
  agricultural || (coveredVehicleOrMachine && publicInterestUse)

theorem agricultural_machinery_excluded (covered publicInterest : Bool) :
    excludedFromRegulation true covered publicInterest = true := by
  cases covered <;> cases publicInterest <;> decide

example : excludedFromRegulation false true true = true := by decide
example : excludedFromRegulation false true false = false := by decide
```

</details>

> 第三十二条　本条例自2024年1月1日起施行。

[第 32 条 · 条文所载施行日 · 查看 Lean 形式化](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所载施行日。条文所载起点为2024年1月1日。日期参数为有效公历日期的年月日编码。 -/
def fromTextualStart (calendarDate : Nat) : Bool :=
  decide (20240101 ≤ calendarDate)

theorem textual_start_boundary :
    fromTextualStart 20240101 = true ∧ fromTextualStart 20231231 = false := by decide

example : fromTextualStart 20240101 = true := by decide
example : fromTextualStart 20231231 = false := by decide
```

</details>

### [六盘水市村寨规划条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093)

索引公布日 2018-12-11，施行日 2019-03-01。

> 第三条　村寨规划坚持以人为本、因地制宜，政府引导、村民主体，合理布局、生态优先，建管并重、功能完善的原则，突出地方特点、民族特色和传统风貌，并向中心村及铁路、公路等交通沿线集中，改善农村人居环境。

[第 3 条 · 村寨规划原则 · 查看 Lean 形式化](六盘水市村寨规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村寨规划原则。村寨规划兼顾所列原则，体现地方民族特色及传统风貌，按条文要求集中布局并改善人居环境。 -/
def villagePlanningRequirements (peopleLocal governmentVillagers layoutEcology constructionManagement
    localEthnic traditional concentration livingEnvironment : Bool) : Bool :=
  peopleLocal && governmentVillagers && layoutEcology && constructionManagement &&
    localEthnic && traditional && concentration && livingEnvironment

theorem traditional_character_required :
    villagePlanningRequirements true true true true true false true true = false := by decide

example : villagePlanningRequirements true true true true true true true true = true := by decide
example : villagePlanningRequirements true true true true true true false true = false := by decide
```

</details>

> 第二十条　村民在村寨规划区内自建房的，按照以下程序办理：
> （一）村民向村民委员会提交书面申请；
> （二）村民委员会应当自接到申请后10个工作日内指导申请人完善相关材料，并报乡、镇人民政府；
> （三）乡、镇人民政府接到村民自建房申请后，应当提出审核意见，并于10个工作日内将申请材料报县级人民政府城乡规划主管部门；
> （四）县级人民政府城乡规划主管部门应当依据村寨规划和村土地利用总体规划等进行审查，对符合法定条件及标准的，应予核发乡村建设规划许可证；对不符合法定条件及标准的，书面告知并说明理由。

[第 20 条 · 村民自建房办理程序 · 查看 Lean 形式化](六盘水市村寨规划条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民自建房办理程序。书面申请经村委会指导完善并报乡镇政府。乡镇审核后报县级规划主管部门，两级各以接到申请起算十个工作日。县级部门依法核发或书面说明理由。 -/
def referralConditions (writtenApplication committeeGuidance committeeReferral townshipOpinion
    townshipReferral : Bool) (committeeDays townshipDays : Nat) : Bool :=
  writtenApplication && committeeGuidance && committeeReferral && townshipOpinion && townshipReferral &&
    decide (committeeDays ≤ 10) && decide (townshipDays ≤ 10)

inductive CountyDisposition where
  | issuePermit | writtenNoticeWithReasons
  deriving DecidableEq

def countyDisposition (statutoryConditions standards : Bool) : CountyDisposition :=
  if statutoryConditions && standards then .issuePermit else .writtenNoticeWithReasons

theorem both_deadlines_include_day_ten :
    referralConditions true true true true true 10 10 = true := by decide

example : referralConditions true true true true true 10 11 = false := by decide
example : countyDisposition true true = .issuePermit := by decide
example : countyDisposition true false = .writtenNoticeWithReasons := by decide
```

</details>

### [六盘水市水城河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第九条　水城河有堤防的河道，其管理范围为两岸堤防之间的水域、滩涂（含可耕地）、行洪区，两岸堤防及护堤地。
> 无堤防的河道，其管理范围为历史最高洪水位或者设计洪水位内水域。

[第 9 条 · 河道管理范围 · 查看 Lean 形式化](六盘水市水城河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围。有堤防时覆盖堤间水域、滩涂、行洪区及堤防、护堤地。无堤防时按历史最高洪水位或设计洪水位内水域确定。 -/
def withinRiverManagement (embanked waterBetween banksMudflat floodway embankment protectedBank
    belowHistoricFlood belowDesignFlood : Bool) : Bool :=
  if embanked then waterBetween || banksMudflat || floodway || embankment || protectedBank
  else belowHistoricFlood || belowDesignFlood

theorem design_flood_area_included :
    withinRiverManagement false false false false false false false true = true := by decide

example : withinRiverManagement true false true false false false false false = true := by decide
example : withinRiverManagement false false false false false false false false = false := by decide
```

</details>

> 第二十六条　直接或者间接向水体排放工业废水和医疗污水的企业事业单位和其他生产经营者，应当取得排污许可证，按照规定实现达标排放。城镇污水集中处理设施的运营单位，也应当取得排污许可证。
> 禁止企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放前款规定的废水、污水。

[第 26 条 · 排污许可的行政义务 · 查看 Lean 形式化](六盘水市水城河保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可的行政义务。列明排放主体和城镇集中处理设施运营单位须取得排污许可证。列明废水、污水排放须达标，不得无证排放或违反许可规定。 -/
def permitRequired (coveredDischarger treatmentOperator : Bool) : Bool :=
  coveredDischarger || treatmentOperator

def dischargeMeetsConditions (coveredDischarge permitted followsPermit meetsStandards : Bool) : Bool :=
  !coveredDischarge || (permitted && followsPermit && meetsStandards)

theorem compliance_does_not_replace_permit :
    dischargeMeetsConditions true false false true = false := by decide

example : permitRequired false true = true := by decide
example : dischargeMeetsConditions true true true true = true := by decide
example : dischargeMeetsConditions true true false true = false := by decide
```

</details>

### [六盘水市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf)

索引公布日 2025-10-13，施行日 2026-01-01。

> 第十一条　城镇开发边界内新建、改建、扩建建设项目应当按照下列要求建设海绵城市设施：
> （一）新建建筑与小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；老旧小区改造项目结合内部排水管网整治、小区道路改扩建、绿地改造等工程因地制宜建设海绵城市设施；
> （二）道路、广场和停车场建设透水铺装等海绵城市设施，或者利用人行道、绿化隔离带以及相邻绿地对雨水进行下渗、滞蓄、净化；
> （三）公园和绿地建设生物滞留设施、下沉式绿地等海绵城市设施；
> （四）城市排水防涝系统因地制宜实施雨污分流改造，科学布局雨水调蓄利用设施；
> （五）城市坑塘、河湖、湿地因地制宜恢复和水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；
> （六）公共服务设施减少硬质铺装面积，根据需要配套建设雨水收集利用设施；
> （七）工矿企业和工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施；
> （八）法律、法规规定的其他建设要求。

[第 11 条 · 城镇开发边界内新建、改建、扩建道路、广场和停车场 · 查看 Lean 形式化](六盘水市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇开发边界内新建、改建、扩建道路、广场和停车场。第二项允许建设透水铺装等海绵设施，或者利用人行道、绿化隔离带及相邻绿地完成雨水下渗、滞蓄和净化。 -/
def meetsRoadRequirement (inScope spongeFacilities usesListedSpaces infiltration retention purification : Bool) : Bool :=
  !inScope || spongeFacilities || (usesListedSpaces && infiltration && retention && purification)

theorem rainwaterFunctionsOfAlternative (spaces infiltration retention purification : Bool)
    (h : meetsRoadRequirement true false spaces infiltration retention purification = true) :
    infiltration = true ∧ retention = true ∧ purification = true := by
  simp [meetsRoadRequirement, Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

example : meetsRoadRequirement true false true true true true = true := by decide
example : meetsRoadRequirement true false true true false true = false := by decide
```

</details>

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [六盘水市集中式饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十八条　集中式饮用水水源保护区内的建设项目、设施、场所、建（构）筑物和排污口等，依法应当搬迁、拆除或者关闭的，由属地人民政府组织有关部门实施，对生态安全造成影响的，应当实施生态修复。

[第 18 条 · 集中式饮用水水源保护区内依法应搬迁、拆除或关闭的对象 · 查看 Lean 形式化](六盘水市集中式饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源保护区内依法应搬迁、拆除或关闭的对象。属地人民政府负责组织有关部门实施，造成生态安全影响时还应实施生态修复。 -/
def localGovernmentOrganizes (inProtectionZone actionRequiredByLaw : Bool) : Bool :=
  inProtectionZone && actionRequiredByLaw

def restorationRequired (inProtectionZone actionRequiredByLaw ecologicalImpact : Bool) : Bool :=
  localGovernmentOrganizes inProtectionZone actionRequiredByLaw && ecologicalImpact

theorem restorationRequiresCoveredAction (zone action impact : Bool)
    (h : restorationRequired zone action impact = true) : localGovernmentOrganizes zone action = true := by
  simp [restorationRequired, Bool.and_eq_true] at h
  exact h.1

example : restorationRequired true true true = true := by decide
example : restorationRequired true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [六盘水市六枝河保护条例](原文/六盘水市六枝河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 义务](行为规范001.lean#L35) · [第 7 条 · 义务](行为规范001.lean#L39) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L43) · [10](六盘水市六枝河保护条例.lean#L11) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 义务](行为规范001.lean#L47) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L51) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L55) · [第 19 条 · 禁止](行为规范001.lean#L59) · [第 20 条 · 分项禁止](条文补录301.lean#L41) · [第 21 条 · 罚款区间](条文补录001.lean#L27) · [第 22 条 · 罚款区间](数值规则.lean#L29) · [第 23 条 · 罚款区间](条文补录001.lean#L40) · [第 24 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 25 条 · 法律法规转致](条文补录1001.lean#L26) · [第 26 条 · 何时开始施行](条文补录14201.lean#L14) |
| [六盘水市地方立法条例](原文/六盘水市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 6 条 · 制定编制主体](条文补录2201.lean#L25) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [第 8 条 · 制定编制主体](条文补录2201.lean#L38) · [第 9 条 · 组织实施主体](条文补录2201.lean#L51) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 决定审批主体](条文补录2201.lean#L64) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 并列行为核对](条文补录2301.lean#L26) · [第 28 条 · 按条内指引核对完整前件与排除分支](条文补录18501.lean#L11) · [第 29 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 33 条 · 条件许可行为](条文补录901.lean#L25) · [34](六盘水市地方立法条例.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 分句条件义务](条文补录601.lean#L27) · [第 37 条 · 条件义务](条文补录401.lean#L54) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 40 条 · 可选办理方式](条文补录3101.lean#L54) · [第 41 条 · 过半数](条文补录101.lean#L26) · [第 42 条 · 并列行为核对](条文补录2301.lean#L40) · [第 43 条 · 可选决策程序](条文补录3101.lean#L68) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 46 条 · 过半数](条文补录101.lean#L42) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 49 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 50 条 · 主体许可行为](条文补录901.lean#L38) · [第 51 条 · 并列行为核对](条文补录2301.lean#L54) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 53 条 · 条件义务](条文补录401.lean#L67) · [第 54 条 · 主体许可行为](条文补录901.lean#L51) · [第 55 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 56 条 · 会同分工核对](条文补录4401.lean#L12) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 59 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 60 条 · 日数余量](条文补录001.lean#L56) · [第 61 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 62 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 63 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 64 条 · 通知告知要求](条文补录2401.lean#L24) · [第 65 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 66 条 · 何时开始施行](条文补录14201.lean#L28) |
| [六盘水市城市地下综合管廊管理条例](原文/六盘水市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](六盘水市城市地下综合管廊管理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 6 条 · 义务](行为规范001.lean#L66) · [第 7 条 · 职责分工事项](条文补录801.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L25) · [10](六盘水市城市地下综合管廊管理条例.lean#L25) · [第 11 条 · 分项义务](条文补录301.lean#L69) · [第 12 条 · 结合情形核对](条文补录2701.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L26) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [16](六盘水市城市地下综合管廊管理条例.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L70) · [第 18 条 · 标准规范核对](条文补录1401.lean#L39) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L80) · [第 21 条 · 日数余量](条文补录001.lean#L69) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 清单义务适用](条文补录2001.lean#L55) · [第 25 条 · 及时办理](条文补录1201.lean#L13) · [第 26 条 · 阶段禁止](条文补录501.lean#L28) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 28 条 · 义务](行为规范001.lean#L74) · [第 29 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 30 条 · 限期指令核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](数值规则.lean#L42) · [第 32 条 · 罚款区间](条文补录001.lean#L83) · [第 33 条 · 罚款区间](条文补录001.lean#L96) · [第 34 条 · 任一情形](条文补录001.lean#L110) · [第 35 条 · 法律法规转致](条文补录1001.lean#L39) · [第 36 条 · 何时开始施行](条文补录001.lean#L126) |
| [六盘水市城镇生活垃圾分类管理条例](原文/六盘水市城镇生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 4 条 · 义务](行为规范001.lean#L88) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L106) · [第 11 条 · 职责分工事项](条文补录801.lean#L56) · [第 12 条 · 义务](行为规范001.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L96) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 15 条 · 主体权利行使](条文补录901.lean#L77) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 条件禁止](条文补录401.lean#L119) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 19 条 · 义务](行为规范001.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L108) · [21](六盘水市城镇生活垃圾分类管理条例.lean#L11) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L112) · [24](六盘水市城镇生活垃圾分类管理条例.lean#L27) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 27 条 · 普遍义务](条文补录701.lean#L14) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L89) · [第 30 条 · 义务](行为规范001.lean#L116) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 32 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 33 条 · 分项义务](条文补录301.lean#L110) · [第 34 条 · 义务](行为规范001.lean#L120) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 37 条 · 分项义务](条文补录301.lean#L133) · [第 38 条 · 条件义务](条文补录401.lean#L132) · [第 39 条 · 罚款区间](条文补录001.lean#L176) · [第 40 条 · 罚款区间](条文补录001.lean#L189) · [第 41 条 · 罚款区间](条文补录001.lean#L203) · [第 42 条 · 罚款区间](数值规则.lean#L69) · [第 43 条 · 罚款区间](条文补录001.lean#L217) · [第 44 条 · 罚款区间](条文补录001.lean#L233) · [第 45 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 46 条 · 法律法规转致](条文补录1001.lean#L52) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 48 条 · 何时开始施行](条文补录14402.lean#L14) |
| [六盘水市机动车和非道路移动机械排气污染防治条例](原文/六盘水市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [3](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L127) · [第 7 条 · 并列义务](条文补录401.lean#L145) · [第 8 条 · 义务](行为规范001.lean#L131) · [第 9 条 · 义务](行为规范001.lean#L135) · [第 10 条 · 标准规范核对](条文补录1401.lean#L65) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 12 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 15 条 · 可选办理方式](条文补录3101.lean#L110) · [第 16 条 · 条件禁止](条文补录401.lean#L158) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [18](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 日数余量](条文补录001.lean#L247) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 22 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 23 条 · 主体许可行为](条文补录901.lean#L90) · [24](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L50) · [25](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L63) · [第 26 条 · 罚款区间](数值规则.lean#L82) · [第 27 条 · 责令事项核对](条文补录2601.lean#L26) · [28](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L85) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [31](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L99) · [32](六盘水市机动车和非道路移动机械排气污染防治条例.lean#L114) |
| [六盘水市村寨规划条例](原文/六盘水市村寨规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](六盘水市村寨规划条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L142) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 编制文件](条文补录1601.lean#L38) · [第 8 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 11 条 · 数量下限](条文补录101.lean#L57) · [第 12 条 · 日数余量](条文补录001.lean#L261) · [第 13 条 · 规划方案核对](条文补录1401.lean#L91) · [第 14 条 · 明确事项核对](条文补录3001.lean#L12) · [第 15 条 · 期限余量](数值规则.lean#L95) · [第 16 条 · 数量上限](条文补录101.lean#L68) · [第 17 条 · 义务](行为规范001.lean#L146) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 并列原则分项复核](条文补录5901.lean#L11) · [20](六盘水市村寨规划条例.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L150) · [第 22 条 · 各级职责](条文补录701.lean#L27) · [第 23 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L154) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 26 条 · 并列义务](条文补录401.lean#L171) · [第 27 条 · 义务](行为规范001.lean#L158) · [第 28 条 · 义务](行为规范001.lean#L162) · [第 29 条 · 义务](行为规范001.lean#L166) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 31 条 · 义务](行为规范001.lean#L170) · [第 32 条 · 鼓励事项](条文补录1501.lean#L54) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 同版引款前件](条文补录10201.lean#L12) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 同版引条前件](条文补录10201.lean#L30) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 39 条 · 责令事项核对](条文补录2601.lean#L40) · [第 40 条 · 限期指令核对](条文补录2601.lean#L54) · [第 41 条 · 同版引款前件](条文补录10201.lean#L48) · [第 42 条 · 法律法规转致](条文补录1001.lean#L78) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 45 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 46 条 · 何时开始施行](条文补录001.lean#L275) |
| [六盘水市水城河保护条例](原文/六盘水市水城河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 协调关系核对](条文补录2701.lean#L77) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L39) · [9](六盘水市水城河保护条例.lean#L11) · [第 10 条 · 制定文件](条文补录1601.lean#L64) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 禁止](行为规范001.lean#L177) · [第 17 条 · 义务](行为规范001.lean#L181) · [第 18 条 · 禁止行为](条文补录001.lean#L288) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L185) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 义务](行为规范001.lean#L189) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [26](六盘水市水城河保护条例.lean#L28) · [第 27 条 · 符合要求核对](条文补录3801.lean#L54) · [第 28 条 · 义务](行为规范001.lean#L193) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 禁止行为](条文补录001.lean#L308) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 32 条 · 条件义务](条文补录401.lean#L197) · [第 33 条 · 组织实施主体](条文补录2201.lean#L90) · [第 34 条 · 条件义务](条文补录401.lean#L210) · [第 35 条 · 禁止](行为规范001.lean#L197) · [第 36 条 · 条件义务](条文补录401.lean#L223) · [第 37 条 · 禁止行为](条文补录001.lean#L330) · [第 38 条 · 罚款区间](条文补录001.lean#L350) · [第 39 条 · 罚款区间](条文补录001.lean#L368) · [第 40 条 · 罚款区间](数值规则.lean#L108) · [第 41 条 · 罚款区间](条文补录001.lean#L385) · [第 42 条 · 罚款区间](条文补录001.lean#L403) · [第 43 条 · 任一情形](条文补录001.lean#L416) · [第 44 条 · 法律法规转致](条文补录1001.lean#L91) · [第 45 条 · 何时开始施行](条文补录14201.lean#L59) |
| [六盘水市海绵城市建设管理条例](原文/六盘水市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L172) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 义务](行为规范001.lean#L204) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L208) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 义务](行为规范001.lean#L212) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [11](六盘水市海绵城市建设管理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L216) · [第 13 条 · 义务](行为规范001.lean#L220) · [第 14 条 · 条件义务](条文补录401.lean#L236) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L224) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 义务](行为规范001.lean#L228) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 普遍禁止](条文补录701.lean#L40) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 24 条 · 县级以上职责](条文补录701.lean#L53) · [第 25 条 · 禁止](行为规范001.lean#L232) · [第 26 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 27 条 · 行使条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 罚款区间](条文补录001.lean#L433) · [第 29 条 · 罚款区间](条文补录001.lean#L447) · [第 30 条 · 处分对象及认定核对](条文补录14401.lean#L29) · [第 31 条 · 法律法规转致](条文补录1001.lean#L104) · [第 32 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [33](施行日期.lean#L1) |
| [六盘水市集中式饮用水水源保护条例](原文/六盘水市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L189) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 阶段义务](条文补录501.lean#L106) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L239) · [第 7 条 · 义务](行为规范001.lean#L243) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 公示公开要求](条文补录2401.lean#L37) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L247) · [第 15 条 · 禁止行为](条文补录001.lean#L460) · [第 16 条 · 禁止行为](条文补录001.lean#L484) · [第 17 条 · 禁止行为](条文补录001.lean#L505) · [18](六盘水市集中式饮用水水源保护条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 编制文件](条文补录1601.lean#L77) · [第 21 条 · 条件义务](条文补录401.lean#L262) · [第 22 条 · 义务](行为规范001.lean#L251) · [第 23 条 · 义务](行为规范001.lean#L255) · [第 24 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 25 条 · 分项义务](条文补录301.lean#L206) · [第 26 条 · 分项义务](条文补录301.lean#L226) · [第 27 条 · 义务](行为规范001.lean#L259) · [第 28 条 · 义务](行为规范001.lean#L263) · [第 29 条 · 日数余量](条文补录001.lean#L521) · [第 30 条 · 罚款区间](条文补录001.lean#L534) · [第 31 条 · 罚款区间](条文补录001.lean#L547) · [第 32 条 · 罚款区间](条文补录001.lean#L567) · [第 33 条 · 罚款区间](条文补录001.lean#L584) · [第 34 条 · 罚款区间](数值规则.lean#L121) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 36 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 37 条 · 法律法规转致](条文补录1001.lean#L117) · [第 38 条 · 义务](行为规范001.lean#L267) · [第 39 条 · 何时开始施行](条文补录14201.lean#L73) |
| [六盘水市乌蒙大草原景区保护条例](原文/六盘水市乌蒙大草原景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 制定文件](条文补录1601.lean#L12) · [第 11 条 · 分项禁止](条文补录301.lean#L14) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 17 条 · 须事先取得批准](条文补录1301.lean#L13) · [第 18 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 19 条 · 办理管理主体](条文补录2201.lean#L12) · [第 20 条 · 罚款区间](数值规则.lean#L11) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 22 条 · 法律法规转致](条文补录1001.lean#L13) · [第 23 条 · 何时开始施行](条文补录001.lean#L14) |
| [六盘水市城市山体保护条例](原文/六盘水市城市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主体权利行使](条文补录901.lean#L64) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 标准规范核对](条文补录1401.lean#L52) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 禁止行为](条文补录001.lean#L139) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 18 条 · 办理管理主体](条文补录2201.lean#L77) · [第 19 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 罚款区间](数值规则.lean#L55) · [第 21 条 · 任一情形](条文补录001.lean#L159) · [第 22 条 · 义务](行为规范001.lean#L81) · [第 23 条 · 何时开始施行](条文补录14201.lean#L45) |
| [六盘水市韭菜坪景区保护条例](原文/六盘水市韭菜坪景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L274) · [第 6 条 · 主体权利行使](条文补录901.lean#L103) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 9 条 · 规划方案核对](条文补录1401.lean#L130) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L275) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 15 条 · 须事先取得批准](条文补录1301.lean#L78) · [第 16 条 · 义务](行为规范001.lean#L278) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 18 条 · 义务](行为规范001.lean#L282) · [第 19 条 · 禁止行为](条文补录001.lean#L598) · [第 20 条 · 义务](行为规范001.lean#L286) · [第 21 条 · 义务](行为规范001.lean#L290) · [第 22 条 · 义务](行为规范001.lean#L294) · [第 23 条 · 义务](行为规范001.lean#L298) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L302) · [第 26 条 · 罚款区间](数值规则.lean#L134) · [第 27 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 28 条 · 法律法规转致](条文补录1001.lean#L130) · [第 29 条 · 何时开始施行](条文补录14201.lean#L87) |
| [六盘水市文明行为促进条例](原文/六盘水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eeea4a8f238d2) | 待核 | [原文第 41 行](原文/六盘水市文明行为促进条例.md?plain=1#L41) · [节选 · 适用范围](条文节选.lean#L8) |
