# 朔州市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **872 条**，0 件条数待核。已开始 21 件，含 134 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [朔州市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042)

索引公布日 2017-05-22，施行日 2017-05-22。

> 第四条　市人民代表大会会议每年至少举行一次。一般在省人民代表大会会议之后召开。
> 市人民代表大会常务委员会（以下简称常务委员会）认为必要，或者有五分之一以上市人大代表提议，可以临时召开代表大会会议。

[第 4 条 · 临时会议 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时会议。常委会认为必要或者五分之一以上市人大代表提议，可以临时召开。 -/
def temporaryMeeting (necessary : Bool) (proposers total : Nat) : Prop :=
  necessary = true ∨ (0 < total ∧ total ≤ 5 * proposers)

theorem temporaryMeetingWithoutCommitteeDecision (proposers total : Nat) :
    temporaryMeeting false proposers total ↔ 0 < total ∧ total ≤ 5 * proposers := by
  simp [temporaryMeeting]

example : temporaryMeeting false 20 100 := by unfold temporaryMeeting; decide
example : ¬ temporaryMeeting false 19 100 := by unfold temporaryMeeting; decide
```

</details>

> 第十条　市人民代表大会会议举行前，市人大代表按照县（区）组成代表团，驻本市的部队代表编入所在县（区）代表团。
> 各代表团应当做好市人大代表和列席人员的报到工作。
> 各代表团全体会议推选代表团团长一人、副团长一至二人。代表团推选代表团团长、副团长会议，由主任会议确定的临时召集人主持。
> 各代表团可以分设若干代表小组，小组召集人由代表小组会议推选。

[第 10 条 · 代表团团长及副团长 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表团团长及副团长。代表团全体会议推选一名团长和一至两名副团长。 -/
def delegationLeadership (heads deputies : Nat) : Prop :=
  heads = 1 ∧ 1 ≤ deputies ∧ deputies ≤ 2

theorem deputyCountWithOneHead (deputies : Nat) :
    delegationLeadership 1 deputies ↔ deputies = 1 ∨ deputies = 2 := by
  unfold delegationLeadership
  omega

example : delegationLeadership 1 2 := by unfold delegationLeadership; decide
example : ¬ delegationLeadership 1 3 := by unfold delegationLeadership; decide
```

</details>

> 第十八条　主席团会议应当有三分之二以上的主席团成员出席，方可举行。
> 主席团的决定，采用电子表决器表决或者举手表决的方式进行，以主席团全体成员的过半数通过。

[第 18 条 · 主席团会议和决定 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议和决定。出席人数至少达到全体成员的三分之二，决定以电子表决或举手表决获得全体成员过半数同意。 -/
def presidiumDecision (electronic showOfHands : Bool) (present votes total : Nat) : Prop :=
  0 < total ∧ 2 * total ≤ 3 * present ∧
    (electronic = true ∨ showOfHands = true) ∧ total < 2 * votes

theorem exactHalfDoesNotPass (electronic showOfHands : Bool) (present votes : Nat) :
    ¬ presidiumDecision electronic showOfHands present votes (2 * votes) := by
  simp [presidiumDecision]

example : presidiumDecision false true 8 7 12 := by unfold presidiumDecision; decide
example : ¬ presidiumDecision true false 7 7 12 := by unfold presidiumDecision; decide
```

</details>

### [朔州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115)

索引公布日 2026-04-20。

> 第二十五条　本条例自2026年5月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [朔州市人民代表大会议事规则](原文/朔州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042) | 79 | [4](朔州市人民代表大会议事规则.lean#L11) · [10](朔州市人民代表大会议事规则.lean#L27) · [18](朔州市人民代表大会议事规则.lean#L46) |
| [朔州市人民代表大会代表建议、批评和意见的提出和处理办法](原文/朔州市人民代表大会代表建议、批评和意见的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db) | 33 | [第 5 条 · 义务](行为规范001.lean#L53) · [第 8 条 · 比例下限](条文补录101.lean#L13) · [第 12 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 义务](行为规范001.lean#L61) · [第 18 条 · 义务](行为规范001.lean#L65) · [第 23 条 · 数量上限](条文补录101.lean#L27) · [第 33 条 · 施行日](条文补录001.lean#L28) |
| [朔州市人民代表大会代表议案的提出和处理办法](原文/朔州市人民代表大会代表议案的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4) | 24 | [第 8 条 · 义务](行为规范001.lean#L72) · [第 10 条 · 过半数](条文补录101.lean#L44) · [第 14 条 · 过半数](条文补录101.lean#L57) · [第 24 条 · 施行日](条文补录001.lean#L41) |
| [朔州市人民代表大会常务委员会议事规则](原文/朔州市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04) | 47 | [第 6 条 · 过半数](条文补录101.lean#L71) · [第 12 条 · 义务](行为规范001.lean#L79) · [第 27 条 · 期限余量](数值规则.lean#L26) · [第 44 条 · 过半数](条文补录101.lean#L87) · [第 46 条 · 数量上限](条文补录101.lean#L102) |
| [朔州市住宅小区物业管理条例](原文/朔州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa) | 68 | [第 6 条 · 义务](行为规范001.lean#L86) · [第 8 条 · 工作日数余量](条文补录001.lean#L54) · [第 13 条 · 日数余量](条文补录001.lean#L69) · [第 16 条 · 日数余量](条文补录001.lean#L85) · [第 20 条 · 日数余量](条文补录001.lean#L99) · [第 26 条 · 数量上限](条文补录101.lean#L114) · [第 27 条 · 期限余量](数值规则.lean#L41) · [第 28 条 · 日数余量](条文补录001.lean#L114) · [第 36 条 · 日数余量](条文补录001.lean#L130) · [第 39 条 · 日数余量](条文补录001.lean#L145) · [第 40 条 · 日数余量](条文补录001.lean#L160) · [第 46 条 · 禁止行为](条文补录001.lean#L175) · [第 61 条 · 任一情形](条文补录001.lean#L194) · [第 68 条 · 施行日](条文补录001.lean#L210) |
| [朔州市养犬管理条例](原文/朔州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001) | 55 | [第 10 条 · 日数余量](条文补录001.lean#L223) · [第 14 条 · 工作日数余量](条文补录001.lean#L237) · [第 16 条 · 日数余量](条文补录001.lean#L250) · [第 17 条 · 期限余量](数值规则.lean#L55) · [第 18 条 · 义务](行为规范001.lean#L93) · [第 31 条 · 日数余量](条文补录001.lean#L264) · [第 40 条 · 罚款上限](条文补录101.lean#L127) · [第 41 条 · 罚款区间](条文补录001.lean#L280) · [第 42 条 · 罚款上限](条文补录101.lean#L141) · [第 43 条 · 罚款上限](条文补录101.lean#L152) · [第 44 条 · 罚款上限](条文补录101.lean#L163) · [第 45 条 · 任一情形](条文补录001.lean#L293) · [第 46 条 · 罚款上限](条文补录101.lean#L174) · [第 48 条 · 罚款上限](条文补录101.lean#L188) · [第 49 条 · 罚款区间](条文补录001.lean#L308) · [第 50 条 · 任一情形](条文补录001.lean#L321) · [第 53 条 · 罚款上限](条文补录101.lean#L199) |
| [朔州市农村自建房管理条例](原文/朔州市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e) | 28 | [第 6 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L16) |
| [朔州市固体废物污染环境防治条例](原文/朔州市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594) | 35 | [第 7 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 32 条 · 倍数罚款](条文补录101.lean#L210) |
| [朔州市地方立法条例](原文/朔州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810) | 75 | [第 9 条 · 义务](行为规范001.lean#L100) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 31 条 · 过半数](条文补录101.lean#L224) · [第 37 条 · 日数余量](条文补录001.lean#L336) · [第 47 条 · 数量下限](条文补录101.lean#L238) · [第 51 条 · 过半数](条文补录101.lean#L250) · [第 61 条 · 日数余量](条文补录001.lean#L350) · [第 63 条 · 期限余量](数值规则.lean#L68) · [第 66 条 · 数量下限](条文补录101.lean#L263) · [第 71 条 · 日数余量](条文补录001.lean#L365) · [第 73 条 · 义务](行为规范001.lean#L108) |
| [朔州市城市垃圾管理条例](原文/朔州市城市垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9) | 26 | [第 9 条 · 义务](行为规范001.lean#L115) · [第 15 条 · 义务](行为规范001.lean#L119) · [第 16 条 · 义务](行为规范001.lean#L123) · [第 26 条 · 施行日](条文补录001.lean#L381) |
| [朔州市大气污染防治条例](原文/朔州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278) | 43 | [第 8 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 义务](行为规范001.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L142) · [第 18 条 · 义务](行为规范001.lean#L146) · [第 23 条 · 义务](行为规范001.lean#L150) · [第 32 条 · 义务](行为规范001.lean#L154) · [第 38 条 · 罚款区间](条文补录001.lean#L394) · [第 39 条 · 罚款区间](条文补录001.lean#L407) · [第 40 条 · 罚款区间](条文补录001.lean#L420) · [第 41 条 · 罚款区间](数值规则.lean#L81) · [第 43 条 · 施行日](条文补录001.lean#L433) |
| [朔州市应县佛宫寺释迦塔保护条例](原文/朔州市应县佛宫寺释迦塔保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c) | 27 | [第 5 条 · 义务](行为规范001.lean#L161) · [第 14 条 · 禁止行为](条文补录001.lean#L446) · [第 17 条 · 义务](行为规范001.lean#L165) · [第 18 条 · 义务](行为规范001.lean#L169) · [第 20 条 · 义务](行为规范001.lean#L173) · [第 23 条 · 罚款区间](数值规则.lean#L94) |
| [朔州市扬尘污染防治条例](原文/朔州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115) | 25 | [第 9 条 · 义务](行为规范001.lean#L180) · [25](施行日期.lean#L1) |
| [朔州市文明行为促进条例](原文/朔州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50) | 34 | [第 17 条 · 禁止行为](条文补录001.lean#L463) · [第 18 条 · 禁止行为](条文补录001.lean#L481) · [第 19 条 · 禁止行为](条文补录001.lean#L497) · [第 20 条 · 禁止行为](条文补录001.lean#L514) · [第 30 条 · 罚款区间](数值规则.lean#L110) |
| [朔州市桑干河流域生态修复与保护条例](原文/朔州市桑干河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5) | 52 | [第 11 条 · 义务](行为规范001.lean#L187) · [第 15 条 · 义务](行为规范001.lean#L191) · [第 16 条 · 义务](行为规范001.lean#L195) · [第 17 条 · 义务](行为规范001.lean#L199) · [第 19 条 · 义务](行为规范001.lean#L203) · [第 35 条 · 义务](行为规范001.lean#L207) · [第 44 条 · 义务](行为规范001.lean#L211) · [第 49 条 · 罚款区间](数值规则.lean#L124) · [第 50 条 · 罚款区间](条文补录001.lean#L530) |
| [朔州市森林资源管理条例](原文/朔州市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e) | 44 | [第 15 条 · 数量上限](条文补录101.lean#L274) · [第 25 条 · 义务](行为规范001.lean#L218) · [第 35 条 · 任一情形](条文补录001.lean#L543) · [第 36 条 · 期限余量](数值规则.lean#L139) · [第 37 条 · 义务](行为规范001.lean#L222) · [第 41 条 · 倍数罚款](条文补录101.lean#L286) · [第 44 条 · 施行日](条文补录001.lean#L560) |
| [朔州市湿地公园保护条例](原文/朔州市湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4) | 32 | [第 16 条 · 义务](行为规范001.lean#L46) |
| [朔州市电动自行车管理条例](原文/朔州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf) | 41 | [第 8 条 · 义务](行为规范001.lean#L229) · [第 14 条 · 期限余量](数值规则.lean#L153) · [第 17 条 · 日数余量](条文补录001.lean#L573) · [第 19 条 · 任一情形](条文补录001.lean#L586) · [第 22 条 · 义务](行为规范001.lean#L233) · [第 25 条 · 禁止行为](条文补录001.lean#L602) · [第 30 条 · 义务](行为规范001.lean#L237) · [第 31 条 · 义务](行为规范001.lean#L241) · [第 32 条 · 禁止行为](条文补录001.lean#L626) · [第 35 条 · 任一情形](条文补录001.lean#L646) · [第 36 条 · 任一情形](条文补录001.lean#L665) |
| [朔州市神头泉域水资源保护条例](原文/朔州市神头泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e) | 39 | [第 7 条 · 义务](行为规范001.lean#L248) · [第 13 条 · 义务](行为规范001.lean#L252) · [第 26 条 · 任一情形](条文补录001.lean#L683) · [第 36 条 · 罚款区间](数值规则.lean#L169) |
| [朔州市长城及古堡保护条例](原文/朔州市长城及古堡保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55) | 28 | [第 28 条 · 施行日](条文补录001.lean#L701) |
| [朔州市饮用水水源地保护条例](原文/朔州市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d) | 37 | [第 10 条 · 义务](行为规范001.lean#L259) · [第 14 条 · 禁止行为](条文补录001.lean#L714) · [第 21 条 · 义务](行为规范001.lean#L263) · [第 25 条 · 义务](行为规范001.lean#L267) · [第 29 条 · 罚款区间](数值规则.lean#L186) · [第 30 条 · 罚款区间](条文补录001.lean#L737) · [第 31 条 · 罚款区间](条文补录001.lean#L753) · [第 32 条 · 罚款区间](条文补录001.lean#L766) · [第 33 条 · 罚款区间](条文补录001.lean#L780) · [第 37 条 · 施行日](条文补录001.lean#L793) |
