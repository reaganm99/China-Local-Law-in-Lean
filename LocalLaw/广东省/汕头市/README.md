# 汕头市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **879 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [汕头市立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13)

按索引 2024-12-03 公布版本，2024-12-03 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等通过报纸、网络向社会公布，征求社会公众意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汕头市立法条例.lean#L13)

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

### [汕头市城市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e)

索引公布日 2026-10-08。

> 第四十条　本条例自2026年12月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [汕头市立法条例](原文/汕头市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13) | 69 | [34](汕头市立法条例.lean#L13) |
| [汕头市专利保护和促进条例](原文/汕头市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa) | 36 | [第 12 条 · 期限余量](数值规则.lean#L11) |
| [汕头市噪声污染防治条例](原文/汕头市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L29) |
| [汕头市城市供水用水条例](原文/汕头市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e) | 75 | [第 35 条 · 期限余量](数值规则.lean#L42) |
| [汕头市城市市容环境卫生管理条例](原文/汕头市城市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e) | 40 | [40](施行日期.lean#L1) |
| [汕头市市政设施管理条例](原文/汕头市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e) | 51 | [第 41 条 · 罚款区间](数值规则.lean#L55) |
| [汕头市殡葬管理条例](原文/汕头市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L68) |
| [汕头市电力设施建设与保护条例](原文/汕头市电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d) | 58 | [第 49 条 · 罚款区间](数值规则.lean#L81) |
| [汕头市禁止燃放烟花爆竹规定](原文/汕头市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5) | 8 | [第 7 条 · 罚款区间](数值规则.lean#L94) |
| [汕头市行政执法监督条例](原文/汕头市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384) | 40 | [第 36 条 · 期限余量](数值规则.lean#L110) |
| [汕头市防御雷电灾害条例](原文/汕头市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72) | 27 | [第 18 条 · 期限余量](数值规则.lean#L124) |
| [汕头市预防和查处窃电行为条例](原文/汕头市预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569) | 34 | [第 27 条 · 罚款区间](数值规则.lean#L138) |
| [汕头市人民代表大会常务委员会立法听证条例](原文/汕头市人民代表大会常务委员会立法听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb) | 35 | — |
| [汕头市人民代表大会常务委员会讨论决定重大事项规定](原文/汕头市人民代表大会常务委员会讨论决定重大事项规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca) | 15 | — |
| [汕头市人民代表大会常务委员会议事规则](原文/汕头市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a) | 55 | — |
| [汕头市基础教育投入保障条例](原文/汕头市基础教育投入保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302) | 29 | — |
| [汕头市旅游资源保护和开发条例](原文/汕头市旅游资源保护和开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3) | 27 | — |
| [汕头市河长制条例](原文/汕头市河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f) | 32 | — |
| [汕头市潮剧保护传承条例](原文/汕头市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d) | 26 | — |
| [汕头市潮汕菜特色品牌促进条例](原文/汕头市潮汕菜特色品牌促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3) | 23 | — |
| [汕头市爱国卫生条例](原文/汕头市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c) | 24 | — |
| [汕头市练江流域水污染防治条例](原文/汕头市练江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441) | 51 | — |
| [汕头市荣誉市民称号授予办法](原文/汕头市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd) | 11 | — |
| [汕头市青年志愿服务促进条例](原文/汕头市青年志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4) | 41 | — |
