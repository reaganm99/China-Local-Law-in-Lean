# 通辽市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **20 件**。其中 20 件合计 **522 条**，0 件条数待核。已开始 17 件，含 33 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [通辽市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612)

按索引 2024-06-06 公布版本，2024-06-06 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](通辽市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [通辽市肉牛种源管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b)

索引公布日 2026-09-20。

> 第二十条　本条例自2026年11月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [通辽市人民代表大会及其常务委员会立法条例](原文/通辽市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612) | 70 | [39](通辽市人民代表大会及其常务委员会立法条例.lean#L13) · [第 48 条 · 日数余量](条文补录001.lean#L14) |
| [通辽市住宅小区公共休闲场地用电安全管理条例](原文/通辽市住宅小区公共休闲场地用电安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52) | 17 | [第 9 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 禁止行为](条文补录001.lean#L28) · [第 17 条 · 施行日](条文补录001.lean#L49) |
| [通辽市城市供水条例](原文/通辽市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526) | 28 | [第 8 条 · 日数余量](条文补录001.lean#L62) · [第 9 条 · 期限余量](数值规则.lean#L27) · [第 18 条 · 工作日数余量](条文补录001.lean#L76) · [第 28 条 · 施行日](条文补录001.lean#L90) |
| [通辽市城市市容和环境卫生管理条例](原文/通辽市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3) | 52 | [第 36 条 · 禁止行为](条文补录001.lean#L103) · [第 47 条 · 罚款区间](条文补录001.lean#L124) · [第 48 条 · 罚款区间](数值规则.lean#L40) · [第 49 条 · 罚款区间](条文补录001.lean#L139) · [第 50 条 · 罚款区间](条文补录001.lean#L156) |
| [通辽市城市排水条例](原文/通辽市城市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830) | 42 | [第 16 条 · 期限余量](数值规则.lean#L59) · [第 39 条 · 罚款区间](条文补录001.lean#L174) |
| [通辽市城市行道树管理条例](原文/通辽市城市行道树管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7) | 22 | [第 14 条 · 期限余量](数值规则.lean#L73) · [第 15 条 · 工作日数余量](条文补录001.lean#L187) · [第 16 条 · 禁止行为](条文补录001.lean#L201) · [第 20 条 · 罚款区间](条文补录001.lean#L222) · [第 22 条 · 施行日](条文补录001.lean#L235) |
| [通辽市大气污染防治条例](原文/通辽市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815) | 27 | [第 24 条 · 罚款区间](条文补录001.lean#L248) · [第 25 条 · 罚款区间](数值规则.lean#L91) |
| [通辽市政务服务便民热线条例](原文/通辽市政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3) | 26 | [第 19 条 · 任一情形](条文补录001.lean#L267) · [第 25 条 · 任一情形](条文补录001.lean#L285) · [第 26 条 · 施行日](条文补录001.lean#L303) |
| [通辽市早夜市管理条例](原文/通辽市早夜市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5) | 12 | [第 9 条 · 禁止行为](条文补录001.lean#L316) · [第 12 条 · 施行日](条文补录001.lean#L340) |
| [通辽市极端天气应对条例](原文/通辽市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0) | 24 | [第 20 条 · 任一情形](条文补录001.lean#L353) |
| [通辽市校外托管机构管理条例](原文/通辽市校外托管机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L104) · [第 26 条 · 施行日](条文补录001.lean#L369) |
| [通辽市沙化土地治理条例](原文/通辽市沙化土地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d) | 22 | [第 18 条 · 禁止行为](条文补录001.lean#L382) |
| [通辽市移风易俗条例](原文/通辽市移风易俗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d) | 27 | [第 27 条 · 施行日](条文补录001.lean#L407) |
| [通辽市罕山国家级自然保护区条例](原文/通辽市罕山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02) | 18 | [第 12 条 · 罚款区间](数值规则.lean#L117) · [第 13 条 · 任一情形](条文补录001.lean#L420) · [第 14 条 · 罚款区间](条文补录001.lean#L437) |
| [通辽市肉牛种源管理条例](原文/通辽市肉牛种源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b) | 20 | [第 15 条 · 禁止行为](条文补录001.lean#L454) · [20](施行日期.lean#L1) |
| [通辽市蒙医正骨保护条例](原文/通辽市蒙医正骨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975) | 16 | [第 9 条 · 全部条件](条文补录001.lean#L477) |
| [通辽市蒙古族音乐类非物质文化遗产保护条例](原文/通辽市蒙古族音乐类非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L130) · [第 19 条 · 罚款区间](条文补录001.lean#L494) |
| [通辽市农用地膜污染防治条例](原文/通辽市农用地膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9) | 16 | — |
| [通辽市蒙药保护发展条例](原文/通辽市蒙药保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34) | 17 | — |
| [通辽市饮用水水源保护条例](原文/通辽市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b) | 17 | — |
