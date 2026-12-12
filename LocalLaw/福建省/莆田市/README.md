# 莆田市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 15 件合计 **559 条**，1 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [莆田市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1)

按索引 2025-03-28 公布版本，2025-03-28 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在莆田人大网或者本市的报纸等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](莆田市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [莆田市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977)

索引公布日 2025-12-02。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [莆田市人民代表大会及其常务委员会立法条例](原文/莆田市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1) | 65 | [34](莆田市人民代表大会及其常务委员会立法条例.lean#L13) |
| [莆田市东圳库区水环境保护条例](原文/莆田市东圳库区水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L11) |
| [莆田市历史文化名城保护条例](原文/莆田市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977) | 33 | [33](施行日期.lean#L1) |
| [莆田市城乡环境卫生管理条例](原文/莆田市城乡环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L24) |
| [莆田市城市园林绿化管理条例](原文/莆田市城市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L37) |
| [莆田市城市生态绿心保护条例](原文/莆田市城市生态绿心保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L50) |
| [莆田市山体保护条例](原文/莆田市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L63) |
| [莆田市文明行为促进条例](原文/莆田市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745) | 53 | [第 43 条 · 罚款区间](数值规则.lean#L76) |
| [莆田市木兰溪流域保护条例](原文/莆田市木兰溪流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f) | 52 | [第 48 条 · 罚款区间](数值规则.lean#L89) |
| [莆田市湄洲岛保护管理条例](原文/莆田市湄洲岛保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4) | 36 | [第 29 条 · 罚款区间](数值规则.lean#L102) |
| [莆田市莆仙戏保护传承条例](原文/莆田市莆仙戏保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L115) |
| [莆田市中小学校幼儿园规划建设条例](原文/莆田市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08) | 33 | — |
| [莆田市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/莆田市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e05adf54468) | 待核 | — |
| [莆田市分级诊疗促进条例](原文/莆田市分级诊疗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783) | 25 | — |
| [莆田市城市内河管理条例](原文/莆田市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb) | 22 | — |
| [莆田市河湖林田长制条例](原文/莆田市河湖林田长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787) | 20 | — |
