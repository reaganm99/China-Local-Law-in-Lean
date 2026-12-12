# 漳州市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **520 条**，0 件条数待核。已开始 17 件，含 56 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [漳州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在漳州人大网或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](漳州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [漳州市城市文明养犬若干规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2)

索引公布日 2025-06-04。

> 第十五条　本规定自2025年10月1日起施行。

[第 15 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [漳州市人民代表大会及其常务委员会立法条例](原文/漳州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a) | 74 | [38](漳州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 48 条 · 日数余量](条文补录001.lean#L78) · [第 53 条 · 日数余量](条文补录001.lean#L91) · [第 57 条 · 日数余量](条文补录001.lean#L106) · [第 59 条 · 任一情形](条文补录001.lean#L120) · [第 62 条 · 日数余量](条文补录001.lean#L137) · [第 64 条 · 日数余量](条文补录001.lean#L152) · [第 70 条 · 日数余量](条文补录001.lean#L166) |
| [“漳州110”发展促进条例](原文/“漳州110”发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4) | 18 | [第 18 条 · 施行日](条文补录001.lean#L14) |
| [漳州古城保护条例](原文/漳州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d) | 33 | [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 23 条 · 禁止行为](条文补录001.lean#L47) · [第 28 条 · 罚款区间](条文补录001.lean#L65) · [第 29 条 · 罚款区间](数值规则.lean#L11) |
| [漳州市农用地土壤污染防治办法](原文/漳州市农用地土壤污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58) | 28 | [第 21 条 · 罚款区间](条文补录001.lean#L180) · [第 22 条 · 罚款区间](数值规则.lean#L24) · [第 23 条 · 罚款区间](条文补录001.lean#L194) |
| [漳州市城市公共停车管理规定](原文/漳州市城市公共停车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f) | 20 | [第 20 条 · 施行日](条文补录001.lean#L209) |
| [漳州市城市文明养犬若干规定](原文/漳州市城市文明养犬若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2) | 15 | [第 7 条 · 日数余量](条文补录001.lean#L222) · [第 8 条 · 日数余量](条文补录001.lean#L238) · [第 11 条 · 任一情形](条文补录001.lean#L253) · [第 12 条 · 任一情形](条文补录001.lean#L271) · [15](施行日期.lean#L1) |
| [漳州市大气污染防治条例](原文/漳州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226) | 40 | [第 32 条 · 罚款区间](条文补录001.lean#L287) · [第 33 条 · 罚款区间](条文补录001.lean#L300) · [第 35 条 · 罚款区间](条文补录001.lean#L313) · [第 36 条 · 罚款区间](数值规则.lean#L38) |
| [漳州市市区内河管理规定](原文/漳州市市区内河管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22) | 26 | [第 20 条 · 禁止行为](条文补录001.lean#L326) · [第 21 条 · 罚款区间](数值规则.lean#L51) |
| [漳州市市容和环境卫生“门前三包”责任区管理若干规定](原文/漳州市市容和环境卫生“门前三包”责任区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b) | 24 | [第 18 条 · 罚款区间](数值规则.lean#L66) |
| [漳州市建筑垃圾管理办法](原文/漳州市建筑垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f) | 38 | [第 9 条 · 日数余量](条文补录001.lean#L345) · [第 27 条 · 罚款区间](条文补录001.lean#L360) · [第 28 条 · 罚款区间](条文补录001.lean#L373) · [第 29 条 · 罚款区间](数值规则.lean#L85) · [第 30 条 · 罚款区间](条文补录001.lean#L386) · [第 32 条 · 罚款区间](条文补录001.lean#L401) · [第 33 条 · 罚款区间](条文补录001.lean#L414) |
| [漳州市户外广告和招牌设置管理办法](原文/漳州市户外广告和招牌设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236) | 38 | [第 10 条 · 任一情形](条文补录001.lean#L427) · [第 14 条 · 工作日数余量](条文补录001.lean#L449) · [第 15 条 · 工作日数余量](条文补录001.lean#L465) · [第 26 条 · 罚款区间](条文补录001.lean#L483) · [第 27 条 · 罚款区间](条文补录001.lean#L496) · [第 28 条 · 罚款区间](条文补录001.lean#L509) · [第 29 条 · 罚款区间](条文补录001.lean#L522) · [第 30 条 · 罚款区间](条文补录001.lean#L535) · [第 31 条 · 罚款区间](数值规则.lean#L98) · [第 32 条 · 罚款区间](条文补录001.lean#L548) · [第 33 条 · 罚款区间](条文补录001.lean#L561) · [第 34 条 · 罚款区间](条文补录001.lean#L574) |
| [漳州市政务服务条例](原文/漳州市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a) | 22 | [第 22 条 · 施行日](条文补录001.lean#L587) |
| [漳州市海域养殖污染防治办法](原文/漳州市海域养殖污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L111) |
| [漳州市海绵城市建设管理条例](原文/漳州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L124) · [第 30 条 · 施行日](条文补录001.lean#L600) |
| [漳州市生活垃圾管理办法](原文/漳州市生活垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b) | 38 | [第 30 条 · 罚款区间](条文补录001.lean#L613) · [第 31 条 · 罚款区间](条文补录001.lean#L628) · [第 32 条 · 罚款区间](数值规则.lean#L137) |
| [漳州市饮用水水源保护办法](原文/漳州市饮用水水源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af) | 25 | [第 16 条 · 罚款区间](条文补录001.lean#L641) · [第 17 条 · 罚款区间](条文补录001.lean#L654) · [第 18 条 · 罚款区间](条文补录001.lean#L667) · [第 20 条 · 罚款区间](条文补录001.lean#L680) · [第 21 条 · 罚款区间](数值规则.lean#L150) · [第 23 条 · 任一情形](条文补录001.lean#L693) |
| [漳州水仙花保护管理办法](原文/漳州水仙花保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef) | 24 | [第 24 条 · 施行日](条文补录001.lean#L710) |
