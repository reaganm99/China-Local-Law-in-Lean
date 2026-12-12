# 九江市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **498 条**，0 件条数待核。已开始 13 件，含 138 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [九江市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3)

2019年5月28日通过，2019年7月26日江西省人大常委会批准，2019年8月15日公布。

> 第十三条  市、县（市）人民政府应当及时向社会公布历史建筑名录，并自公布之日起三十个工作日内，在历史建筑显著位置设置保护标志，建立档案。

[第 13 条 · 全文 · 查看 Lean 形式化](九江市历史建筑保护条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsPublicationAndProtectionRequirements (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) : Prop :=
  publishedPromptly = true ∧ markerVisible = true ∧ markerWorkdays ≤ 30 ∧ archiveWorkdays ≤ 30

theorem marker_after_thirty_workdays_precludes_compliance (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) (late : 30 < markerWorkdays) :
    ¬ meetsPublicationAndProtectionRequirements publishedPromptly markerVisible markerWorkdays
      archiveWorkdays := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2.1 late

example : meetsPublicationAndProtectionRequirements true true 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 31 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 30 31 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true false 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide
```

</details>

### [九江市固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309)

索引公布日 2025-12-10。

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
| [九江市历史建筑保护条例](原文/九江市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [13](九江市历史建筑保护条例.lean#L16) · [第 14 条 · 并列义务](条文补录401.lean#L15) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 数量上限](条文补录101.lean#L13) · [第 24 条 · 禁止行为](条文补录001.lean#L14) · [第 27 条 · 罚款区间](条文补录001.lean#L33) · [第 28 条 · 罚款区间](条文补录001.lean#L46) |
| [九江市固体废物污染环境防治条例](原文/九江市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309) | 25 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L20) · [25](施行日期.lean#L1) |
| [九江市城区烟花爆竹燃放管理条例](原文/九江市城区烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906) | 18 | [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 12 条 · 罚款区间](条文补录001.lean#L61) · [第 14 条 · 罚款区间](数值规则.lean#L11) |
| [九江市城市养犬管理条例](原文/九江市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae) | 21 | [第 5 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 日数余量](条文补录001.lean#L74) · [第 9 条 · 任一情形](条文补录001.lean#L106) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 14 条 · 分项义务](条文补录301.lean#L51) · [第 18 条 · 罚款区间](条文补录001.lean#L122) · [第 21 条 · 施行日](条文补录001.lean#L135) |
| [九江市城市居住区配套设施管理条例](原文/九江市城市居住区配套设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118) | 33 | [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 并列义务](条文补录401.lean#L80) · [第 18 条 · 条件禁止](条文补录401.lean#L93) · [第 19 条 · 义务](行为规范001.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L42) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 罚款区间](条文补录001.lean#L148) · [第 30 条 · 罚款区间](条文补录001.lean#L161) · [第 33 条 · 施行日](条文补录001.lean#L174) |
| [九江市城市市容管理条例](原文/九江市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5) | 66 | [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 义务](行为规范001.lean#L49) · [第 29 条 · 禁止行为](条文补录001.lean#L187) · [第 34 条 · 禁止行为](条文补录001.lean#L207) · [第 35 条 · 数量下限](条文补录101.lean#L25) · [第 42 条 · 禁止行为](条文补录001.lean#L224) · [第 46 条 · 罚款区间](条文补录001.lean#L243) · [第 49 条 · 罚款区间](数值规则.lean#L50) · [第 50 条 · 罚款区间](条文补录001.lean#L257) · [第 52 条 · 罚款区间](条文补录001.lean#L272) · [第 54 条 · 罚款区间](条文补录001.lean#L285) · [第 55 条 · 罚款区间](条文补录001.lean#L298) · [第 56 条 · 罚款区间](条文补录001.lean#L311) · [第 57 条 · 罚款区间](条文补录001.lean#L326) · [第 58 条 · 罚款区间](条文补录001.lean#L344) · [第 59 条 · 罚款区间](条文补录001.lean#L358) · [第 60 条 · 罚款区间](条文补录001.lean#L372) · [第 61 条 · 罚款区间](条文补录001.lean#L387) · [第 62 条 · 罚款区间](条文补录001.lean#L400) · [第 63 条 · 罚款区间](条文补录001.lean#L414) · [第 64 条 · 罚款区间](条文补录001.lean#L429) · [第 66 条 · 施行日](条文补录001.lean#L446) |
| [九江市城市湖泊保护条例](原文/九江市城市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4) | 31 | [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 25 条 · 罚款上限](条文补录101.lean#L37) · [第 26 条 · 罚款区间](条文补录001.lean#L459) · [第 27 条 · 罚款区间](数值规则.lean#L63) |
| [九江市城市绿化管理条例](原文/九江市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf) | 28 | [第 5 条 · 义务](行为规范001.lean#L63) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 义务](行为规范001.lean#L71) · [第 12 条 · 义务](行为规范001.lean#L75) · [第 18 条 · 禁止](行为规范001.lean#L79) · [第 19 条 · 禁止](行为规范001.lean#L83) · [第 22 条 · 禁止行为](条文补录001.lean#L474) · [第 23 条 · 罚款区间](条文补录001.lean#L491) · [第 24 条 · 罚款区间](条文补录001.lean#L504) · [第 25 条 · 罚款区间](条文补录001.lean#L517) · [第 26 条 · 罚款区间](数值规则.lean#L76) · [第 28 条 · 施行日](条文补录001.lean#L530) |
| [九江市城市道路通行管理条例](原文/九江市城市道路通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae) | 53 | [第 10 条 · 任一情形](条文补录001.lean#L543) · [第 18 条 · 数量上限](条文补录101.lean#L49) · [第 19 条 · 义务](行为规范001.lean#L90) · [第 21 条 · 分项义务](条文补录301.lean#L75) · [第 27 条 · 并列义务](条文补录401.lean#L171) · [第 33 条 · 义务](行为规范001.lean#L94) · [第 42 条 · 罚款上限](条文补录101.lean#L66) · [第 50 条 · 义务](行为规范001.lean#L98) |
| [九江市文明行为促进条例](原文/九江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 19 条 · 期限余量](数值规则.lean#L89) · [第 20 条 · 义务](行为规范001.lean#L105) · [第 22 条 · 分项义务](条文补录301.lean#L112) · [第 23 条 · 分项义务](条文补录301.lean#L134) · [第 34 条 · 罚款区间](条文补录001.lean#L561) · [第 35 条 · 罚款区间](条文补录001.lean#L574) · [第 37 条 · 罚款区间](条文补录001.lean#L587) · [第 38 条 · 罚款区间](条文补录001.lean#L600) · [第 40 条 · 倍数罚款](条文补录101.lean#L78) · [第 41 条 · 罚款区间](条文补录001.lean#L613) · [第 44 条 · 罚款区间](条文补录001.lean#L628) · [第 45 条 · 罚款上限](条文补录101.lean#L93) · [第 47 条 · 罚款区间](条文补录001.lean#L641) · [第 51 条 · 施行日](条文补录001.lean#L658) |
| [九江市水利工程管理条例](原文/九江市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3) | 30 | [第 3 条 · 并列义务](条文补录401.lean#L184) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 罚款区间](数值规则.lean#L102) · [第 25 条 · 罚款区间](条文补录001.lean#L671) · [第 27 条 · 罚款区间](条文补录001.lean#L685) · [第 30 条 · 施行日](条文补录001.lean#L700) |
| [九江市物业管理条例](原文/九江市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94) | 53 | [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 条件禁止](条文补录401.lean#L223) · [第 9 条 · 义务](行为规范001.lean#L116) · [第 10 条 · 日数余量](条文补录001.lean#L713) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 17 条 · 分项义务](条文补录301.lean#L153) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 分项禁止](条文补录301.lean#L180) · [第 21 条 · 日数余量](条文补录001.lean#L729) · [第 22 条 · 数量下限](条文补录101.lean#L105) · [第 23 条 · 日数余量](条文补录001.lean#L743) · [第 25 条 · 期限余量](数值规则.lean#L115) · [第 28 条 · 禁止行为](条文补录001.lean#L757) · [第 31 条 · 提前量](条文补录101.lean#L117) · [第 32 条 · 日数余量](条文补录001.lean#L781) · [第 33 条 · 数量下限](条文补录101.lean#L130) · [第 34 条 · 分项禁止](条文补录301.lean#L204) · [第 36 条 · 数量上限](条文补录101.lean#L150) · [第 37 条 · 义务](行为规范001.lean#L124) · [第 39 条 · 分项义务](条文补录301.lean#L230) · [第 40 条 · 分项义务](条文补录301.lean#L253) · [第 42 条 · 数量上限](条文补录101.lean#L163) · [第 44 条 · 义务](行为规范001.lean#L128) · [第 46 条 · 罚款区间](条文补录001.lean#L801) · [第 47 条 · 罚款区间](条文补录001.lean#L817) · [第 48 条 · 罚款区间](条文补录001.lean#L833) · [第 50 条 · 罚款区间](条文补录001.lean#L846) |
| [九江市立法条例](原文/九江市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc) | 59 | [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 25 条 · 过半数](条文补录101.lean#L175) · [第 37 条 · 条件义务](条文补录401.lean#L262) · [第 40 条 · 数量下限](条文补录101.lean#L188) · [第 41 条 · 任一情形](条文补录001.lean#L862) · [第 42 条 · 过半数](条文补录101.lean#L199) · [第 43 条 · 期限余量](数值规则.lean#L130) · [第 50 条 · 过半数](条文补录101.lean#L215) · [第 51 条 · 义务](行为规范001.lean#L135) · [第 55 条 · 条件义务](条文补录401.lean#L275) · [第 57 条 · 义务](行为规范001.lean#L139) |
