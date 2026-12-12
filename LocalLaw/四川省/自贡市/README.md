# 自贡市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 14 件合计 **541 条**，1 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [自贡市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](自贡市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [自贡市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7)

索引公布日 2026-09-29。

> 第二十七条　本条例自2026年11月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [自贡市人民代表大会及其常务委员会立法条例](原文/自贡市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80) | 69 | [45](自贡市人民代表大会及其常务委员会立法条例.lean#L13) |
| [自贡历史文化名城保护条例](原文/自贡历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6) | 54 | [第 48 条 · 罚款区间](数值规则.lean#L11) |
| [自贡市井盐历史文化保护条例](原文/自贡市井盐历史文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c) | 36 | [第 35 条 · 罚款区间](数值规则.lean#L24) |
| [自贡市优化营商环境条例](原文/自贡市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7) | 27 | [27](施行日期.lean#L1) |
| [自贡市建设施工现场管理条例](原文/自贡市建设施工现场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc) | 54 | [第 29 条 · 期限余量](数值规则.lean#L42) |
| [自贡市彩灯文化保护条例](原文/自贡市彩灯文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L56) |
| [自贡市恐龙地质遗迹保护条例](原文/自贡市恐龙地质遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L69) |
| [自贡市户外广告和招牌设置管理条例](原文/自贡市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8) | 35 | [第 22 条 · 期限余量](数值规则.lean#L82) |
| [自贡市文明行为促进条例](原文/自贡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L98) |
| [自贡市机动车公共停车场管理条例](原文/自贡市机动车公共停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220) | 29 | [第 18 条 · 期限余量](数值规则.lean#L113) |
| [自贡市物业管理条例](原文/自贡市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a) | 49 | [第 21 条 · 期限余量](数值规则.lean#L127) |
| [自贡市畜禽养殖污染防治条例](原文/自贡市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L143) |
| [自贡市集中式饮用水水源地保护条例](原文/自贡市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L156) |
| [自贡市中心城区山体保护条例](原文/自贡市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db) | 25 | — |
| [自贡市村规划管理条例](原文/自贡市村规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181c861d1665c9a) | 待核 | — |
