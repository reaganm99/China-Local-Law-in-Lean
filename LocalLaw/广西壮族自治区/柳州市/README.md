# 柳州市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **630 条**，0 件条数待核。已开始 16 件，含 55 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [柳州市立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11)

按索引 2025-06-18 公布版本，2025-06-18 施行。

> 第四十一条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 经一次常务委员会会议审议即交付表决的法规案，不适用前款的规定。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](柳州市立法条例.lean#L13)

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

### [柳州市职业教育产教融合促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68)

索引公布日 2026-03-31。

> 第三十四条　本条例自2026年5月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [柳州市立法条例](原文/柳州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11) | 75 | [第 29 条 · 日数余量](条文补录001.lean#L581) · [41](柳州市立法条例.lean#L13) · [第 48 条 · 日数余量](条文补录001.lean#L594) · [第 52 条 · 日数余量](条文补录001.lean#L607) · [第 54 条 · 日数余量](条文补录001.lean#L622) · [第 67 条 · 日数余量](条文补录001.lean#L636) |
| [柳州市传统村落保护条例](原文/柳州市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee) | 49 | [第 13 条 · 工作日数余量](条文补录001.lean#L14) · [第 19 条 · 期限余量](数值规则.lean#L11) · [第 28 条 · 禁止行为](条文补录001.lean#L31) · [第 45 条 · 罚款区间](条文补录001.lean#L50) · [第 46 条 · 罚款区间](条文补录001.lean#L63) · [第 47 条 · 罚款区间](条文补录001.lean#L76) · [第 49 条 · 施行日](条文补录001.lean#L90) |
| [柳州市公园广场条例](原文/柳州市公园广场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94) | 37 | [第 29 条 · 禁止行为](条文补录001.lean#L103) · [第 32 条 · 罚款区间](条文补录001.lean#L126) · [第 33 条 · 罚款区间](条文补录001.lean#L141) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 35 条 · 罚款区间](条文补录001.lean#L155) |
| [柳州市农贸市场管理条例](原文/柳州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c) | 39 | [第 17 条 · 全部条件](条文补录001.lean#L170) · [第 31 条 · 罚款区间](条文补录001.lean#L187) · [第 32 条 · 罚款区间](数值规则.lean#L37) · [第 33 条 · 罚款区间](条文补录001.lean#L201) · [第 34 条 · 罚款区间](条文补录001.lean#L216) · [第 35 条 · 罚款区间](条文补录001.lean#L229) · [第 36 条 · 罚款区间](条文补录001.lean#L243) · [第 39 条 · 施行日](条文补录001.lean#L256) |
| [柳州市历史文化名城保护条例](原文/柳州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69) | 56 | [第 22 条 · 期限余量](数值规则.lean#L50) · [第 26 条 · 日数余量](条文补录001.lean#L269) · [第 39 条 · 禁止行为](条文补录001.lean#L286) · [第 53 条 · 罚款区间](条文补录001.lean#L310) · [第 56 条 · 施行日](条文补录001.lean#L323) |
| [柳州市城市绿化条例](原文/柳州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4) | 46 | [第 9 条 · 工作日数余量](条文补录001.lean#L336) · [第 28 条 · 工作日数余量](条文补录001.lean#L351) · [第 37 条 · 期限余量](数值规则.lean#L65) · [第 39 条 · 工作日数余量](条文补录001.lean#L364) · [第 41 条 · 任一情形](条文补录001.lean#L379) · [第 42 条 · 罚款区间](条文补录001.lean#L398) |
| [柳州市天然水域垂钓管理规定](原文/柳州市天然水域垂钓管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440) | 17 | [第 5 条 · 禁止行为](条文补录001.lean#L413) · [第 12 条 · 罚款区间](条文补录001.lean#L431) · [第 13 条 · 罚款区间](数值规则.lean#L83) |
| [柳州市新能源汽车充电基础设施条例](原文/柳州市新能源汽车充电基础设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16) | 34 | [第 34 条 · 施行日](条文补录001.lean#L444) |
| [柳州市木结构房屋连片村寨消防条例](原文/柳州市木结构房屋连片村寨消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65) | 23 | [第 22 条 · 罚款区间](数值规则.lean#L96) · [第 23 条 · 施行日](条文补录001.lean#L457) |
| [柳州市机动车停车条例](原文/柳州市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L109) · [第 34 条 · 罚款区间](条文补录001.lean#L470) · [第 35 条 · 施行日](条文补录001.lean#L485) |
| [柳州市柳州螺蛳粉产业发展条例](原文/柳州市柳州螺蛳粉产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f) | 52 | [第 52 条 · 施行日](条文补录001.lean#L498) |
| [柳州市柳江流域生态环境保护条例](原文/柳州市柳江流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e) | 59 | [第 52 条 · 罚款区间](条文补录001.lean#L511) · [第 53 条 · 罚款区间](条文补录001.lean#L524) · [第 54 条 · 罚款区间](数值规则.lean#L124) · [第 55 条 · 罚款区间](条文补录001.lean#L537) |
| [柳州市电动车停放充电消防安全规定](原文/柳州市电动车停放充电消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c) | 11 | [第 7 条 · 禁止行为](条文补录001.lean#L550) · [第 9 条 · 罚款区间](数值规则.lean#L137) · [第 11 条 · 施行日](条文补录001.lean#L568) |
| [柳州市职业教育产教融合促进条例](原文/柳州市职业教育产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68) | 34 | [34](施行日期.lean#L1) |
| [柳州市莲花山保护条例](原文/柳州市莲花山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c) | 39 | [第 26 条 · 禁止行为](条文补录001.lean#L649) · [第 31 条 · 罚款区间](条文补录001.lean#L670) · [第 32 条 · 罚款区间](数值规则.lean#L150) · [第 33 条 · 罚款区间](条文补录001.lean#L686) · [第 34 条 · 罚款区间](条文补录001.lean#L699) · [第 35 条 · 罚款区间](条文补录001.lean#L714) |
| [柳州市餐厨垃圾管理规定](原文/柳州市餐厨垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f) | 24 | [第 14 条 · 禁止行为](条文补录001.lean#L727) · [第 20 条 · 罚款区间](条文补录001.lean#L746) · [第 21 条 · 罚款区间](数值规则.lean#L163) · [第 24 条 · 施行日](条文补录001.lean#L760) |
