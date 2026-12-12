# 宜宾市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **659 条**，0 件条数待核。已开始 14 件，含 51 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [宜宾市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040)

按索引 2025-04-01 公布版本，2025-05-01 施行。

> 第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 49 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](宜宾市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [宜宾市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e)

索引公布日 2026-07-30。

> 第三十三条　本条例自2026年10月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [宜宾市人民代表大会及其常务委员会立法条例](原文/宜宾市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040) | 75 | [第 23 条 · 任一情形](条文补录001.lean#L14) · [49](宜宾市人民代表大会及其常务委员会立法条例.lean#L13) · [第 57 条 · 日数余量](条文补录001.lean#L31) · [第 60 条 · 日数余量](条文补录001.lean#L45) |
| [宜宾市农村生活环境保护管理条例](原文/宜宾市农村生活环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd) | 51 | [第 24 条 · 禁止行为](条文补录001.lean#L58) · [第 29 条 · 禁止行为](条文补录001.lean#L76) · [第 46 条 · 罚款区间](条文补录001.lean#L97) · [第 47 条 · 罚款区间](条文补录001.lean#L110) · [第 48 条 · 罚款区间](条文补录001.lean#L123) · [第 49 条 · 罚款区间](数值规则.lean#L11) |
| [宜宾市南广河流域生态环境保护条例](原文/宜宾市南广河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b) | 56 | [第 51 条 · 罚款区间](数值规则.lean#L24) · [第 52 条 · 罚款区间](条文补录001.lean#L136) · [第 53 条 · 罚款区间](条文补录001.lean#L150) |
| [宜宾市城市地下管线管理条例](原文/宜宾市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7) | 50 | [第 31 条 · 禁止行为](条文补录001.lean#L163) · [第 35 条 · 日数余量](条文补录001.lean#L182) · [第 41 条 · 罚款区间](数值规则.lean#L37) · [第 42 条 · 罚款区间](条文补录001.lean#L197) · [第 43 条 · 罚款区间](条文补录001.lean#L210) · [第 44 条 · 罚款区间](条文补录001.lean#L223) · [第 46 条 · 罚款区间](条文补录001.lean#L236) · [第 47 条 · 罚款区间](条文补录001.lean#L249) · [第 48 条 · 罚款区间](条文补录001.lean#L262) |
| [宜宾市城镇绿化条例](原文/宜宾市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e) | 47 | [第 17 条 · 期限余量](数值规则.lean#L50) · [第 27 条 · 工作日数余量](条文补录001.lean#L275) · [第 28 条 · 工作日数余量](条文补录001.lean#L295) · [第 34 条 · 禁止行为](条文补录001.lean#L313) · [第 44 条 · 罚款区间](条文补录001.lean#L332) · [第 47 条 · 施行日](条文补录001.lean#L350) |
| [宜宾市文明行为促进条例](原文/宜宾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L64) |
| [宜宾市机动车停车条例](原文/宜宾市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8) | 32 | [第 18 条 · 任一情形](条文补录001.lean#L363) · [第 29 条 · 罚款区间](数值规则.lean#L78) |
| [宜宾市李庄古镇保护条例](原文/宜宾市李庄古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca) | 46 | [第 31 条 · 禁止行为](条文补录001.lean#L380) · [第 41 条 · 罚款区间](条文补录001.lean#L401) · [第 42 条 · 罚款区间](条文补录001.lean#L414) · [第 43 条 · 罚款区间](条文补录001.lean#L427) · [第 44 条 · 罚款区间](数值规则.lean#L91) |
| [宜宾市海绵城市建设管理条例](原文/宜宾市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L104) · [第 25 条 · 罚款区间](条文补录001.lean#L440) · [第 28 条 · 施行日](条文补录001.lean#L453) |
| [宜宾市电动自行车管理条例](原文/宜宾市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e) | 33 | [第 15 条 · 日数余量](条文补录001.lean#L466) · [第 18 条 · 禁止行为](条文补录001.lean#L482) · [第 24 条 · 禁止行为](条文补录001.lean#L500) · [第 28 条 · 罚款区间](条文补录001.lean#L517) · [第 29 条 · 罚款区间](条文补录001.lean#L530) · [第 31 条 · 罚款区间](条文补录001.lean#L543) · [第 32 条 · 罚款区间](条文补录001.lean#L556) · [33](施行日期.lean#L1) |
| [宜宾市翠屏山保护条例](原文/宜宾市翠屏山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2) | 38 | [第 32 条 · 罚款区间](条文补录001.lean#L571) · [第 34 条 · 罚款区间](数值规则.lean#L117) · [第 35 条 · 罚款区间](条文补录001.lean#L590) |
| [宜宾市茶文化保护条例](原文/宜宾市茶文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95) | 27 | [第 27 条 · 施行日](条文补录001.lean#L603) |
| [宜宾市蜀南竹海风景名胜区保护条例](原文/宜宾市蜀南竹海风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f) | 50 | [第 34 条 · 禁止行为](条文补录001.lean#L616) · [第 46 条 · 罚款区间](数值规则.lean#L130) |
| [宜宾市违法建设治理条例](原文/宜宾市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L143) · [第 30 条 · 任一情形](条文补录001.lean#L632) · [第 33 条 · 施行日](条文补录001.lean#L650) |
| [宜宾市白酒历史文化保护条例](原文/宜宾市白酒历史文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5) | 47 | — |
