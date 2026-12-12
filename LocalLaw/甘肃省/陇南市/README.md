# 陇南市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **440 条**，0 件条数待核。已开始 9 件，含 24 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [陇南市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f)

按索引 2025-04-18 公布版本，2025-04-19 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或者电子邮件等方式向常务委员会工作机构提出，由常务委员会法制工作机构负责收集、整理。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](陇南市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [陇南市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0)

索引公布日 2026-10-15。

> 第五十一条　本条例自2026年12月1日起施行。

[第 51 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [陇南市人民代表大会及其常务委员会立法程序规则](原文/陇南市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f) | 70 | [39](陇南市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 62 条 · 日数余量](条文补录001.lean#L14) |
| [陇南市养犬管理条例](原文/陇南市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d) | 48 | [第 18 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 日数余量](条文补录001.lean#L27) · [第 31 条 · 日数余量](条文补录001.lean#L41) · [第 43 条 · 罚款区间](条文补录001.lean#L54) · [第 45 条 · 罚款区间](条文补录001.lean#L74) · [第 48 条 · 施行日](条文补录001.lean#L87) |
| [陇南市和美乡村建设条例](原文/陇南市和美乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba) | 47 | [第 47 条 · 施行日](条文补录001.lean#L100) |
| [陇南市哈达铺红军长征旧址保护条例](原文/陇南市哈达铺红军长征旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a) | 38 | [第 23 条 · 禁止行为](条文补录001.lean#L113) · [第 34 条 · 罚款区间](数值规则.lean#L25) · [第 38 条 · 施行日](条文补录001.lean#L131) |
| [陇南市城乡环境卫生综合治理条例](原文/陇南市城乡环境卫生综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2) | 40 | [第 23 条 · 禁止行为](条文补录001.lean#L144) · [第 37 条 · 罚款区间](条文补录001.lean#L160) · [第 38 条 · 罚款区间](数值规则.lean#L38) · [第 40 条 · 施行日](条文补录001.lean#L173) |
| [陇南市机动车停车场管理条例](原文/陇南市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698) | 44 | [第 23 条 · 期限余量](数值规则.lean#L51) · [第 38 条 · 罚款区间](条文补录001.lean#L186) · [第 39 条 · 罚款区间](条文补录001.lean#L199) · [第 40 条 · 罚款区间](条文补录001.lean#L212) · [第 44 条 · 施行日](条文补录001.lean#L225) |
| [陇南市武都城区南北两山绿化条例](原文/陇南市武都城区南北两山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89) | 24 | [第 17 条 · 禁止行为](条文补录001.lean#L238) · [第 24 条 · 施行日](条文补录001.lean#L254) |
| [陇南市物业管理条例](原文/陇南市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0) | 51 | [第 12 条 · 日数余量](条文补录001.lean#L267) · [第 13 条 · 日数余量](条文补录001.lean#L281) · [第 14 条 · 禁止行为](条文补录001.lean#L299) · [第 17 条 · 任一情形](条文补录001.lean#L317) · [第 47 条 · 罚款区间](条文补录001.lean#L336) · [第 48 条 · 罚款区间](条文补录001.lean#L353) · [51](施行日期.lean#L1) |
| [陇南市饮用水水源地保护条例](原文/陇南市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769) | 39 | [第 24 条 · 禁止行为](条文补录001.lean#L366) · [第 39 条 · 施行日](条文补录001.lean#L387) |
| [陇南市农村留守儿童关爱保护条例](原文/陇南市农村留守儿童关爱保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663) | 39 | — |
