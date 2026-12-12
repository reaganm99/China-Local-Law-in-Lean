# 防城港市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **512 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [防城港市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7)

按索引 2026-06-11 公布版本，2026-08-01 施行。

> 第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。
> 向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](防城港市立法条例.lean#L13)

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

### [防城港市海域污染防治规定](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf)

索引公布日 2025-10-13。

> 第十七条　本规定自2025年12月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [防城港市立法条例](原文/防城港市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7) | 72 | [47](防城港市立法条例.lean#L13) |
| [防城港市京族文化保护条例](原文/防城港市京族文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L11) |
| [防城港市人民代表大会常务委员会关于查处非法开采海砂的规定](原文/防城港市人民代表大会常务委员会关于查处非法开采海砂的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967) | 15 | [第 12 条 · 罚款区间](数值规则.lean#L24) |
| [防城港市公共汽车客运管理条例](原文/防城港市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064) | 49 | [第 21 条 · 期限余量](数值规则.lean#L37) |
| [防城港市养犬管理规定](原文/防城港市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286) | 27 | [第 11 条 · 期限余量](数值规则.lean#L52) |
| [防城港市农贸市场管理条例](原文/防城港市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L66) |
| [防城港市城市市容和环境卫生管理条例](原文/防城港市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76) | 67 | [第 49 条 · 罚款区间](数值规则.lean#L79) |
| [防城港市城市建筑垃圾管理条例](原文/防城港市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72) | 42 | [第 33 条 · 罚款区间](数值规则.lean#L92) |
| [防城港市小广告发布管理条例](原文/防城港市小广告发布管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399) | 20 | [第 14 条 · 罚款区间](数值规则.lean#L105) |
| [防城港市机动车停车管理条例](原文/防城港市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L119) |
| [防城港市海域污染防治规定](原文/防城港市海域污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf) | 17 | [17](施行日期.lean#L1) |
| [防城港市海岸带保护条例](原文/防城港市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107) | 41 | [第 36 条 · 期限余量](数值规则.lean#L132) |
| [防城港市防城江流域水环境保护条例](原文/防城港市防城江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L145) |
| [防城港市优化营商环境规定](原文/防城港市优化营商环境规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8) | 20 | — |
