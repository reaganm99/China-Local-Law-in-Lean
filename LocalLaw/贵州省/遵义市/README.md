# 遵义市地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **624 条**，0 件条数待核。已开始 15 件，含 45 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [遵义市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04)

按索引 2025-03-31 公布版本，2025-04-01 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](遵义市地方立法条例.lean#L13)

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

### [遵义市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260)

索引公布日 2026-10-08。

> 第三十二条　本条例自2026年11月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [遵义市地方立法条例](原文/遵义市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04) | 67 | [34](遵义市地方立法条例.lean#L13) · [第 49 条 · 日数余量](条文补录001.lean#L230) · [第 53 条 · 日数余量](条文补录001.lean#L244) · [第 61 条 · 日数余量](条文补录001.lean#L258) · [第 64 条 · 任一情形](条文补录001.lean#L271) · [第 67 条 · 施行日](条文补录001.lean#L290) |
| [遵义历史文化名城保护条例](原文/遵义历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197) | 53 | [第 13 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 禁止行为](条文补录001.lean#L14) · [第 48 条 · 罚款区间](条文补录001.lean#L34) · [第 49 条 · 罚款区间](条文补录001.lean#L47) · [第 50 条 · 任一情形](条文补录001.lean#L63) |
| [遵义市农村公路管理养护条例](原文/遵义市农村公路管理养护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0) | 37 | [第 15 条 · 禁止行为](条文补录001.lean#L81) · [第 37 条 · 施行日](条文补录001.lean#L103) |
| [遵义市凤凰山国家森林公园保护条例](原文/遵义市凤凰山国家森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de) | 51 | [第 20 条 · 禁止行为](条文补录001.lean#L116) · [第 29 条 · 禁止行为](条文补录001.lean#L136) · [第 37 条 · 禁止行为](条文补录001.lean#L156) · [第 45 条 · 罚款区间](条文补录001.lean#L178) · [第 46 条 · 罚款区间](数值规则.lean#L25) · [第 47 条 · 罚款区间](条文补录001.lean#L191) · [第 51 条 · 施行日](条文补录001.lean#L204) |
| [遵义市制止餐饮浪费行为办法](原文/遵义市制止餐饮浪费行为办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84) | 23 | [第 23 条 · 施行日](条文补录001.lean#L217) |
| [遵义市城市绿化条例](原文/遵义市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52) | 44 | [第 10 条 · 日数余量](条文补录001.lean#L303) · [第 31 条 · 禁止行为](条文补录001.lean#L317) · [第 35 条 · 禁止行为](条文补录001.lean#L334) · [第 36 条 · 罚款区间](数值规则.lean#L38) · [第 37 条 · 罚款区间](条文补录001.lean#L354) · [第 38 条 · 罚款区间](条文补录001.lean#L369) · [第 39 条 · 罚款区间](条文补录001.lean#L382) · [第 44 条 · 施行日](条文补录001.lean#L395) |
| [遵义市城镇燃气安全管理条例](原文/遵义市城镇燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb) | 37 | [第 12 条 · 期限余量](数值规则.lean#L51) · [第 30 条 · 禁止行为](条文补录001.lean#L408) · [第 34 条 · 罚款区间](条文补录001.lean#L428) · [第 37 条 · 施行日](条文补录001.lean#L442) |
| [遵义市居家养老服务条例](原文/遵义市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260) | 32 | [32](施行日期.lean#L1) |
| [遵义市市辖区集中式饮用水水源保护条例](原文/遵义市市辖区集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L64) · [第 34 条 · 罚款区间](条文补录001.lean#L455) · [第 35 条 · 任一情形](条文补录001.lean#L468) |
| [遵义市海龙屯保护条例](原文/遵义市海龙屯保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12) | 42 | [第 42 条 · 施行日](条文补录001.lean#L490) |
| [遵义市湘江保护条例](原文/遵义市湘江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167) | 60 | [第 55 条 · 罚款区间](条文补录001.lean#L503) · [第 56 条 · 罚款区间](条文补录001.lean#L516) · [第 57 条 · 罚款区间](数值规则.lean#L77) · [第 58 条 · 罚款区间](条文补录001.lean#L529) |
| [遵义市现代山地特色高效农业促进条例](原文/遵义市现代山地特色高效农业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841) | 32 | [第 32 条 · 施行日](条文补录001.lean#L542) |
| [遵义市红色文化遗存保护利用条例](原文/遵义市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730) | 28 | [第 15 条 · 禁止行为](条文补录001.lean#L555) · [第 28 条 · 施行日](条文补录001.lean#L577) |
| [遵义市红高粱生产环境保护规定](原文/遵义市红高粱生产环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65) | 23 | [第 17 条 · 禁止行为](条文补录001.lean#L590) · [第 18 条 · 禁止行为](条文补录001.lean#L609) · [第 19 条 · 罚款区间](数值规则.lean#L90) · [第 20 条 · 罚款区间](条文补录001.lean#L627) · [第 23 条 · 施行日](条文补录001.lean#L642) |
| [遵义市违法建设治理条例](原文/遵义市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65) | 40 | [第 14 条 · 工作日数余量](条文补录001.lean#L655) · [第 17 条 · 工作日数余量](条文补录001.lean#L669) · [第 33 条 · 工作日数余量](条文补录001.lean#L684) · [第 35 条 · 罚款区间](条文补录001.lean#L702) · [第 36 条 · 罚款区间](数值规则.lean#L104) · [第 38 条 · 任一情形](条文补录001.lean#L715) |
| [遵义市城市文明建设若干规定](原文/遵义市城市文明建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177) | 16 | — |
