# 衢州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 27 件合计 **970 条**，0 件条数待核。已开始 27 件，含 304 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [衢州市人大代表联络站工作条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第十一条　下列信息应当在人大代表联络站公示：
> （一）编入本站的人大代表基本信息；
> （二）人大代表联络站工作人员的基本信息和工作职责；
> （三）主要工作制度、年度工作计划；
> （四）群众意见建议受理、交办、反馈、上报等流程；
> （五）人大代表联络站有关应用场景的使用方式；
> （六）其他应当公开的信息。

[第 11 条 · 联络站公示 · 查看 Lean 形式化](衢州市人大代表联络站工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联络站公示。前五项必须公示，第六项按是否属于其他应当公开的信息处理。 -/
def stationDisclosureComplete
    (representatives staff systemsAndPlan handlingProcess applicationGuide otherRequired otherPosted : Bool) : Bool :=
  representatives && staff && systemsAndPlan && handlingProcess && applicationGuide &&
    (!otherRequired || otherPosted)

theorem stationDisclosureRequirements (required posted : Bool) :
    stationDisclosureComplete true true true true true required posted = (!required || posted) := by
  rfl

example : stationDisclosureComplete true true true true true true true = true := by decide
example : stationDisclosureComplete true true true true true true false = false := by decide
example : stationDisclosureComplete true true true true true false false = true := by decide
example : stationDisclosureComplete true false true true true false false = false := by decide
```

</details>

> 第十二条　市、县（市、区）人大常委会和乡（镇）人大主席团应当将人大代表编入人大代表联络站依法开展履职活动，并根据省人大常委会要求，将全国人大代表和省人大代表编入人大代表联络站。
> 全国人大代表和省人大代表按照国家和省有关规定进站（点）联系人民群众；市人大代表每年进站（点）联系人民群众不少于两次；县（市、区）、乡（镇）人大代表每年进站（点）联系人民群众不少于三次。

[第 12 条 · 市、县乡人大代表年度进站联系次数 · 查看 Lean 形式化](衢州市人大代表联络站工作条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县乡人大代表年度进站联系次数。市人大代表每年不少于两次；县级和乡镇人大代表每年不少于三次。 -/
inductive LocalRepresentativeLevel where
  | city
  | county
  | township

def meetsAnnualContactVisits (level : LocalRepresentativeLevel) (visits : Nat) : Bool :=
  match level with
  | .city => decide (2 ≤ visits)
  | .county | .township => decide (3 ≤ visits)

theorem annualContactVisitThresholds (visits : Nat) :
    meetsAnnualContactVisits .city visits = decide (2 ≤ visits) ∧
    meetsAnnualContactVisits .county visits = decide (3 ≤ visits) ∧
    meetsAnnualContactVisits .township visits = decide (3 ≤ visits) := by
  exact ⟨rfl, rfl, rfl⟩

example : meetsAnnualContactVisits .city 2 = true := by decide
example : meetsAnnualContactVisits .city 1 = false := by decide
example : meetsAnnualContactVisits .county 2 = false := by decide
example : meetsAnnualContactVisits .township 3 = true := by decide
```

</details>

> 第二十一条　人大代表联络总站、人大代表联络中心站的建设和工作经费，应当列入市、县（市、区）财政预算予以保障。
> 乡（镇）、街道的人大代表联络站建设和工作经费，应当列入当地财政预算予以保障。

[第 21 条 · 联络站经费的预算保障 · 查看 Lean 形式化](衢州市人大代表联络站工作条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联络站经费的预算保障。市总站对应市财政预算，县中心站对应县级财政预算，乡镇及街道站对应当地财政预算。 -/
inductive ContactStationKind where
  | cityHub
  | countyCenter
  | townshipOrStreet

structure ContactStationBudget where
  construction : Bool
  operations : Bool

def stationBudgetCovered (kind : ContactStationKind)
    (city county localBudget : ContactStationBudget) : Bool :=
  let budget := match kind with
    | .cityHub => city
    | .countyCenter => county
    | .townshipOrStreet => localBudget
  budget.construction && budget.operations

theorem stationBudgetFundsBothItems (city county localBudget : ContactStationBudget) :
    stationBudgetCovered .cityHub city county localBudget = (city.construction && city.operations) ∧
    stationBudgetCovered .countyCenter city county localBudget = (county.construction && county.operations) ∧
    stationBudgetCovered .townshipOrStreet city county localBudget = (localBudget.construction && localBudget.operations) := by
  exact ⟨rfl, rfl, rfl⟩

example : stationBudgetCovered .countyCenter ⟨false, false⟩ ⟨true, true⟩ ⟨false, true⟩ = true := by decide
example : stationBudgetCovered .countyCenter ⟨true, true⟩ ⟨true, false⟩ ⟨true, true⟩ = false := by decide
```

</details>

### [衢州市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5)

2018年9月29日市人大常委会通过，11月30日省人大常委会批准，2019年5月1日起施行。

> 第十九条　电梯维护保养单位应当遵守下列规定：
> （一）定期对电梯进行维护保养，在电梯的显著位置载明近期电梯维护保养记录；
> （二）实施维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
> （三）不得设置技术障碍或者变相设置技术障碍，影响电梯的正常使用和维护保养；
> （四）不得转包、分包，或者变相转包、分包电梯维护保养业务；
> （五）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度；接到电梯困人故障报告后，城市建成区范围内应当在三十分钟内到达现场并实施救援，其他地区一般不得超过一小时；
> （六）法律、法规、规章、安全技术规范规定的其他要求。
> 鼓励维护保养单位采用信息管理技术对电梯维护保养质量和维护保养行为实施监控。
> 违反本条第一款第二项、第三项、第四项规定的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
> 违反本条第一款第一项、第五项，未定期对电梯进行维护保养，未制定应急救援预案、公布应急救援电话或者实行二十四小时值班制度的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。

[第 19 条 · 第一款第五项后段 · 查看 Lean 形式化](衢州市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第一款第五项。按接到困人故障报告起至到场并着手救援的整数秒数比较，
不将“其他地区一般不得超过一小时”绝对化，不判断特殊情形、救援是否完成或处罚。
原文对照 https://lawtext.github.io/regulations/%E6%B5%99%E6%B1%9F/2c90e5b9681cdbbd01683bef7f0809a5/ -/
def ordinaryWindow (builtUp : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if builtUp then 30 else 60) * 60

theorem distinctWindows (seconds : Nat) :
    (¬ ordinaryWindow true seconds ∧ ordinaryWindow false seconds) ↔
      1800 < seconds ∧ seconds ≤ 3600 := by
  simp [ordinaryWindow]

example : ordinaryWindow true 1800 := by simp [ordinaryWindow]
example : ¬ ordinaryWindow true 1801 ∧ ordinaryWindow false 1801 := by simp [ordinaryWindow]
```

</details>

### [衢州市碳账户建设和应用条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f)

索引公布日 2025-12-31。

> 第三十八条　本条例自2026年5月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [衢州市人大代表联络站工作条例](原文/衢州市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [11](衢州市人大代表联络站工作条例.lean#L11) · [12](衢州市人大代表联络站工作条例.lean#L36) · [21](衢州市人大代表联络站工作条例.lean#L63) |
| [衢州市电梯安全条例](原文/衢州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5) | 27 | [第 5 条 · 义务](行为规范001.lean#L340) · [第 6 条 · 义务](行为规范001.lean#L344) · [第 10 条 · 罚款区间](条文补录001.lean#L1058) · [第 11 条 · 数量下限](条文补录101.lean#L194) · [第 14 条 · 列举情形之一](条文补录301.lean#L680) · [第 16 条 · 日数余量](条文补录001.lean#L1076) · [第 17 条 · 条件义务](条文补录401.lean#L470) · [第 18 条 · 分项禁止](条文补录301.lean#L699) · [19](衢州市电梯安全条例.lean#L11) · [第 20 条 · 日数余量](条文补录001.lean#L1103) · [第 21 条 · 列举情形之一](条文补录301.lean#L725) · [第 23 条 · 条件义务](条文补录401.lean#L483) |
| [衢州市优化涉企服务若干规定](原文/衢州市优化涉企服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e) | 35 | [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 义务](行为规范001.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L32) · [第 23 条 · 数量上限](条文补录101.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L36) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 35 条 · 施行日](条文补录001.lean#L14) |
| [衢州市信安湖保护条例](原文/衢州市信安湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da) | 29 | [第 5 条 · 分项义务](条文补录301.lean#L32) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L43) · [第 10 条 · 分项义务](条文补录301.lean#L55) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L47) · [第 19 条 · 并列义务](条文补录401.lean#L41) · [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L43) |
| [衢州市养犬管理条例](原文/衢州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b) | 32 | [第 8 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 分项义务](条文补录301.lean#L77) · [第 14 条 · 分项义务](条文补录301.lean#L98) · [第 15 条 · 期限余量](数值规则.lean#L24) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 分项义务](条文补录301.lean#L120) · [第 21 条 · 分项义务](条文补录301.lean#L142) · [第 22 条 · 全部条件](条文补录001.lean#L56) · [第 23 条 · 分项义务](条文补录301.lean#L163) · [第 24 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 罚款区间](条文补录001.lean#L73) · [第 31 条 · 罚款区间](条文补录001.lean#L96) · [第 32 条 · 施行日](条文补录001.lean#L114) |
| [衢州市农村住房建设管理条例](原文/衢州市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed) | 44 | [第 6 条 · 义务](行为规范001.lean#L61) · [第 10 条 · 日数余量](条文补录001.lean#L127) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 任一情形](条文补录001.lean#L143) · [第 21 条 · 数量下限](条文补录101.lean#L25) · [第 22 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L69) · [第 33 条 · 工作日数余量](条文补录001.lean#L162) · [第 37 条 · 义务](行为规范001.lean#L73) |
| [衢州市制定地方性法规条例](原文/衢州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009) | 58 | [第 5 条 · 义务](行为规范001.lean#L80) · [第 6 条 · 条件义务](条文补录401.lean#L106) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 过半数](条文补录101.lean#L39) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 34 条 · 数量下限](条文补录101.lean#L52) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [第 39 条 · 过半数](条文补录101.lean#L65) · [第 44 条 · 阶段义务](条文补录501.lean#L54) · [第 48 条 · 期限余量](数值规则.lean#L51) · [第 51 条 · 条件义务](条文补录401.lean#L171) · [第 55 条 · 义务](行为规范001.lean#L84) · [第 57 条 · 过半数](条文补录101.lean#L80) |
| [衢州市南孔文化传承发展条例](原文/衢州市南孔文化传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67) | 45 | [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 数量下限](条文补录101.lean#L97) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L95) · [第 21 条 · 义务](行为规范001.lean#L99) · [第 23 条 · 义务](行为规范001.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L107) · [第 27 条 · 义务](行为规范001.lean#L111) · [第 30 条 · 义务](行为规范001.lean#L115) · [第 31 条 · 义务](行为规范001.lean#L119) · [第 34 条 · 义务](行为规范001.lean#L123) · [第 40 条 · 义务](行为规范001.lean#L127) · [第 42 条 · 罚款区间](数值规则.lean#L64) · [第 45 条 · 施行日](条文补录001.lean#L178) |
| [衢州市历史文化街区保护条例](原文/衢州市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L181) · [第 3 条 · 条件义务](条文补录401.lean#L197) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 12 条 · 分项义务](条文补录301.lean#L199) · [第 13 条 · 并列义务](条文补录401.lean#L210) · [第 14 条 · 数量下限](条文补录101.lean#L109) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L138) · [第 17 条 · 期限余量](数值规则.lean#L77) · [第 18 条 · 列举情形之一](条文补录301.lean#L222) · [第 20 条 · 义务](行为规范001.lean#L142) · [第 24 条 · 日数余量](条文补录001.lean#L191) · [第 25 条 · 分项义务](条文补录301.lean#L243) · [第 27 条 · 条件义务](条文补录401.lean#L223) · [第 34 条 · 义务](行为规范001.lean#L146) · [第 41 条 · 罚款区间](条文补录001.lean#L209) · [第 42 条 · 罚款区间](条文补录001.lean#L222) · [第 43 条 · 罚款区间](条文补录001.lean#L235) · [第 44 条 · 施行日](条文补录001.lean#L248) |
| [衢州市围棋发展振兴条例](原文/衢州市围棋发展振兴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 4 条 · 分项义务](条文补录301.lean#L277) · [第 13 条 · 义务](行为规范001.lean#L153) · [第 16 条 · 并列义务](条文补录401.lean#L236) · [第 24 条 · 义务](行为规范001.lean#L157) · [第 42 条 · 罚款区间](条文补录001.lean#L261) · [第 44 条 · 罚款区间](数值规则.lean#L91) · [第 45 条 · 施行日](条文补录001.lean#L274) |
| [衢州市国际花园城市促进条例](原文/衢州市国际花园城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b) | 55 | [第 10 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 义务](行为规范001.lean#L164) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 32 条 · 义务](行为规范001.lean#L168) · [第 38 条 · 义务](行为规范001.lean#L172) · [第 39 条 · 义务](行为规范001.lean#L176) · [第 40 条 · 义务](行为规范001.lean#L180) · [第 41 条 · 并列义务](条文补录401.lean#L275) · [第 51 条 · 罚款区间](数值规则.lean#L104) · [第 52 条 · 罚款区间](条文补录001.lean#L287) · [第 55 条 · 施行日](条文补录001.lean#L300) |
| [衢州市城乡网格化服务管理条例](原文/衢州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L297) · [第 5 条 · 分项义务](条文补录301.lean#L315) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 义务](行为规范001.lean#L191) · [第 25 条 · 任一情形](条文补录001.lean#L313) |
| [衢州市城市市容和环境卫生管理条例](原文/衢州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 7 条 · 罚款区间](条文补录001.lean#L329) · [第 8 条 · 罚款区间](条文补录001.lean#L344) · [第 9 条 · 罚款区间](条文补录001.lean#L358) · [第 10 条 · 罚款区间](条文补录001.lean#L373) · [第 11 条 · 罚款区间](条文补录001.lean#L388) · [第 12 条 · 罚款区间](条文补录001.lean#L403) · [第 13 条 · 罚款区间](条文补录001.lean#L417) · [第 14 条 · 罚款区间](条文补录001.lean#L432) · [第 15 条 · 罚款区间](条文补录001.lean#L446) · [第 17 条 · 罚款区间](条文补录001.lean#L462) · [第 18 条 · 罚款区间](条文补录001.lean#L478) · [第 19 条 · 罚款区间](条文补录001.lean#L496) · [第 20 条 · 罚款区间](数值规则.lean#L117) · [第 21 条 · 禁止行为](条文补录001.lean#L510) · [第 23 条 · 义务](行为规范001.lean#L198) · [第 24 条 · 罚款区间](条文补录001.lean#L527) · [第 26 条 · 罚款上限](条文补录101.lean#L122) · [第 28 条 · 罚款区间](条文补录001.lean#L544) · [第 29 条 · 罚款区间](条文补录001.lean#L564) · [第 30 条 · 罚款区间](条文补录001.lean#L580) · [第 31 条 · 罚款区间](条文补录001.lean#L595) |
| [衢州市城市绿化条例](原文/衢州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b) | 20 | [第 8 条 · 条件义务](条文补录401.lean#L288) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 罚款区间](数值规则.lean#L131) · [第 16 条 · 列举情形之一](条文补录301.lean#L353) · [第 17 条 · 义务](行为规范001.lean#L205) · [第 20 条 · 施行日](条文补录001.lean#L611) |
| [衢州市居家养老服务条例](原文/衢州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L378) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 18 条 · 阶段义务](条文补录501.lean#L119) · [第 20 条 · 数量下限](条文补录101.lean#L134) · [第 21 条 · 并列义务](条文补录401.lean#L314) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [第 27 条 · 义务](行为规范001.lean#L212) · [第 29 条 · 义务](行为规范001.lean#L216) · [第 30 条 · 条件义务](条文补录401.lean#L340) · [第 36 条 · 义务](行为规范001.lean#L220) · [第 37 条 · 义务](行为规范001.lean#L224) · [第 38 条 · 义务](行为规范001.lean#L228) · [第 41 条 · 罚款区间](条文补录001.lean#L624) · [第 42 条 · 罚款区间](数值规则.lean#L155) · [第 43 条 · 罚款区间](条文补录001.lean#L637) · [第 44 条 · 倍数罚款](条文补录101.lean#L152) |
| [衢州市工业固体废物管理若干规定](原文/衢州市工业固体废物管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58) | 17 | [第 10 条 · 义务](行为规范001.lean#L235) · [第 11 条 · 罚款区间](数值规则.lean#L168) · [第 14 条 · 罚款区间](条文补录001.lean#L650) |
| [衢州市市区电动自行车管理规定](原文/衢州市市区电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e) | 36 | [第 5 条 · 分项义务](条文补录301.lean#L395) · [第 7 条 · 义务](行为规范001.lean#L242) · [第 8 条 · 阶段义务](条文补录501.lean#L132) · [第 9 条 · 义务](行为规范001.lean#L246) · [第 13 条 · 期限余量](数值规则.lean#L182) · [第 18 条 · 条件义务](条文补录401.lean#L353) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 年满周岁](条文补录101.lean#L166) · [第 21 条 · 分项义务](条文补录301.lean#L417) · [第 22 条 · 义务](行为规范001.lean#L250) · [第 24 条 · 禁止行为](条文补录001.lean#L665) · [第 29 条 · 任一情形](条文补录001.lean#L684) · [第 30 条 · 任一情形](条文补录001.lean#L700) · [第 31 条 · 罚款区间](条文补录001.lean#L716) |
| [衢州市文明行为促进条例](原文/衢州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L442) · [第 8 条 · 义务](行为规范001.lean#L257) · [第 9 条 · 分项义务](条文补录301.lean#L458) · [第 10 条 · 分项义务](条文补录301.lean#L484) · [第 11 条 · 分项义务](条文补录301.lean#L506) · [第 12 条 · 分项义务](条文补录301.lean#L528) · [第 13 条 · 分项义务](条文补录301.lean#L547) · [第 28 条 · 义务](行为规范001.lean#L261) · [第 32 条 · 义务](行为规范001.lean#L265) · [第 39 条 · 罚款区间](条文补录001.lean#L729) · [第 41 条 · 罚款区间](条文补录001.lean#L742) · [第 42 条 · 罚款区间](数值规则.lean#L198) · [第 43 条 · 罚款区间](条文补录001.lean#L756) · [第 44 条 · 罚款区间](条文补录001.lean#L769) · [第 45 条 · 罚款区间](条文补录001.lean#L783) · [第 46 条 · 罚款区间](条文补录001.lean#L796) · [第 47 条 · 罚款区间](条文补录001.lean#L809) |
| [衢州市残疾人社会服务条例](原文/衢州市残疾人社会服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L566) · [第 6 条 · 义务](行为规范001.lean#L272) · [第 27 条 · 义务](行为规范001.lean#L276) · [第 28 条 · 罚款区间](数值规则.lean#L211) · [第 29 条 · 施行日](条文补录001.lean#L822) |
| [衢州市海绵城市建设管理条例](原文/衢州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L583) · [第 8 条 · 阶段义务](条文补录501.lean#L145) · [第 9 条 · 义务](行为规范001.lean#L283) · [第 10 条 · 义务](行为规范001.lean#L287) · [第 11 条 · 分项义务](条文补录301.lean#L601) · [第 18 条 · 义务](行为规范001.lean#L291) · [第 19 条 · 阶段义务](条文补录501.lean#L158) · [第 20 条 · 条件义务](条文补录401.lean#L379) · [第 21 条 · 阶段禁止](条文补录501.lean#L171) · [第 26 条 · 义务](行为规范001.lean#L295) · [第 28 条 · 义务](行为规范001.lean#L299) · [第 33 条 · 施行日](条文补录001.lean#L835) |
| [衢州市烟花爆竹经营燃放管理规定](原文/衢州市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8) | 24 | [第 8 条 · 义务](行为规范001.lean#L306) · [第 9 条 · 义务](行为规范001.lean#L310) · [第 15 条 · 罚款区间](条文补录001.lean#L848) · [第 16 条 · 罚款区间](条文补录001.lean#L861) · [第 17 条 · 罚款区间](数值规则.lean#L224) · [第 18 条 · 罚款区间](条文补录001.lean#L876) · [第 19 条 · 罚款区间](条文补录001.lean#L889) · [第 20 条 · 罚款区间](条文补录001.lean#L902) |
| [衢州市物业管理条例](原文/衢州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b) | 59 | [第 8 条 · 义务](行为规范001.lean#L317) · [第 10 条 · 日数余量](条文补录001.lean#L916) · [第 11 条 · 日数余量](条文补录001.lean#L932) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 16 条 · 期限余量](数值规则.lean#L237) · [第 18 条 · 分项义务](条文补录301.lean#L621) · [第 19 条 · 禁止行为](条文补录001.lean#L953) · [第 20 条 · 日数余量](条文补录001.lean#L975) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 23 条 · 数量上限](条文补录101.lean#L177) · [第 24 条 · 条件义务](条文补录401.lean#L418) · [第 25 条 · 义务](行为规范001.lean#L321) · [第 26 条 · 阶段禁止](条文补录501.lean#L184) · [第 28 条 · 义务](行为规范001.lean#L325) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [第 34 条 · 日数余量](条文补录001.lean#L991) · [第 36 条 · 义务](行为规范001.lean#L329) · [第 38 条 · 条件义务](条文补录401.lean#L444) · [第 40 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 43 条 · 业主参与及过半同意](条文补录201.lean#L29) · [第 44 条 · 条件禁止](条文补录401.lean#L457) · [第 48 条 · 分项禁止](条文补录301.lean#L647) · [第 53 条 · 罚款区间](条文补录001.lean#L1004) · [第 54 条 · 罚款区间](条文补录001.lean#L1017) · [第 55 条 · 罚款区间](条文补录001.lean#L1030) · [第 56 条 · 罚款区间](条文补录001.lean#L1045) · [第 58 条 · 义务](行为规范001.lean#L333) |
| [衢州市矛盾纠纷预防和多元化解条例](原文/衢州市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L747) · [第 6 条 · 义务](行为规范001.lean#L351) · [第 14 条 · 义务](行为规范001.lean#L355) · [第 15 条 · 义务](行为规范001.lean#L359) · [第 16 条 · 条件义务](条文补录401.lean#L496) · [第 29 条 · 期限余量](数值规则.lean#L253) · [第 31 条 · 义务](行为规范001.lean#L363) · [第 33 条 · 义务](行为规范001.lean#L367) · [第 35 条 · 义务](行为规范001.lean#L371) · [第 36 条 · 任一情形](条文补录001.lean#L1116) · [第 39 条 · 施行日](条文补录001.lean#L1133) |
| [衢州市碳账户建设和应用条例](原文/衢州市碳账户建设和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L764) · [第 12 条 · 义务](行为规范001.lean#L378) · [第 18 条 · 义务](行为规范001.lean#L382) · [第 20 条 · 义务](行为规范001.lean#L386) · [第 21 条 · 义务](行为规范001.lean#L390) · [第 29 条 · 义务](行为规范001.lean#L394) · [第 36 条 · 罚款区间](条文补录001.lean#L1146) · [第 37 条 · 罚款区间](条文补录001.lean#L1159) · [38](施行日期.lean#L1) |
| [衢州市科创平台高质量发展条例](原文/衢州市科创平台高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L781) · [第 7 条 · 义务](行为规范001.lean#L401) · [第 8 条 · 义务](行为规范001.lean#L405) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L409) · [第 18 条 · 数量下限](条文补录101.lean#L206) · [第 20 条 · 比例下限](条文补录101.lean#L218) · [第 29 条 · 条件义务](条文补录401.lean#L509) · [第 31 条 · 义务](行为规范001.lean#L413) · [第 33 条 · 义务](行为规范001.lean#L417) · [第 36 条 · 施行日](条文补录001.lean#L1172) |
| [衢州市职业教育校企合作促进条例](原文/衢州市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L798) · [第 4 条 · 分项义务](条文补录301.lean#L815) · [第 7 条 · 义务](行为规范001.lean#L424) · [第 10 条 · 义务](行为规范001.lean#L428) · [第 11 条 · 义务](行为规范001.lean#L432) · [第 12 条 · 义务](行为规范001.lean#L436) · [第 13 条 · 并列义务](条文补录401.lean#L522) · [第 14 条 · 义务](行为规范001.lean#L440) · [第 22 条 · 施行日](条文补录001.lean#L1185) |
| [衢州市餐厨垃圾管理条例](原文/衢州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f) | 21 | [第 6 条 · 义务](行为规范001.lean#L447) · [第 7 条 · 义务](行为规范001.lean#L451) · [第 8 条 · 义务](行为规范001.lean#L455) · [第 9 条 · 义务](行为规范001.lean#L459) · [第 11 条 · 罚款区间](条文补录001.lean#L1198) · [第 12 条 · 提前量](条文补录101.lean#L235) · [第 13 条 · 罚款区间](条文补录001.lean#L1212) · [第 14 条 · 罚款区间](条文补录001.lean#L1231) · [第 15 条 · 罚款区间](条文补录001.lean#L1254) · [第 16 条 · 罚款区间](条文补录001.lean#L1275) · [第 17 条 · 罚款区间](条文补录001.lean#L1294) · [第 18 条 · 罚款区间](数值规则.lean#L267) |
