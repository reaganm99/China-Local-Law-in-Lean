# 韶关市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **502 条**，0 件条数待核。已开始 14 件，含 44 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [韶关市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37)

按索引 2024-09-30 公布版本，2024-09-30 施行。

> 第四十八条　常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人大常委会以及有关机关、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](韶关市制定地方性法规条例.lean#L13)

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

### [韶关市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01)

索引公布日 2026-10-12。

> 第二十九条　本条例自2026年11月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [韶关市制定地方性法规条例](原文/韶关市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37) | 72 | [48](韶关市制定地方性法规条例.lean#L13) · [第 56 条 · 日数余量](条文补录001.lean#L203) · [第 59 条 · 日数余量](条文补录001.lean#L217) · [第 65 条 · 日数余量](条文补录001.lean#L230) |
| [韶关市传统村落保护条例](原文/韶关市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01) | 29 | [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 25 条 · 罚款区间](条文补录001.lean#L29) · [第 26 条 · 罚款区间](条文补录001.lean#L42) · [29](施行日期.lean#L1) |
| [韶关市农村住房建设管理条例](原文/韶关市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265) | 40 | [第 21 条 · 任一情形](条文补录001.lean#L55) · [第 27 条 · 任一情形](条文补录001.lean#L76) · [第 40 条 · 施行日](条文补录001.lean#L93) |
| [韶关市农村消防条例](原文/韶关市农村消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808) | 26 | [第 21 条 · 禁止行为](条文补录001.lean#L106) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L124) · [第 26 条 · 施行日](条文补录001.lean#L138) |
| [韶关市农村饮用水水源保护条例](原文/韶关市农村饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605) | 32 | [第 16 条 · 禁止行为](条文补录001.lean#L151) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L173) · [第 32 条 · 施行日](条文补录001.lean#L190) |
| [韶关市城市绿地管理条例](原文/韶关市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1) | 29 | [第 19 条 · 日数余量](条文补录001.lean#L243) · [第 25 条 · 禁止行为](条文补录001.lean#L259) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 施行日](条文补录001.lean#L280) |
| [韶关市建筑垃圾管理条例](原文/韶关市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a) | 41 | [第 33 条 · 罚款区间](条文补录001.lean#L293) · [第 34 条 · 罚款区间](数值规则.lean#L52) · [第 35 条 · 罚款区间](条文补录001.lean#L307) · [第 37 条 · 罚款区间](条文补录001.lean#L321) · [第 38 条 · 罚款区间](条文补录001.lean#L335) · [第 41 条 · 施行日](条文补录001.lean#L349) |
| [韶关市文明行为促进条例](原文/韶关市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10) | 44 | [第 44 条 · 施行日](条文补录001.lean#L362) |
| [韶关市烟花爆竹燃放安全管理条例](原文/韶关市烟花爆竹燃放安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8) | 28 | [第 24 条 · 罚款区间](条文补录001.lean#L375) · [第 26 条 · 罚款区间](数值规则.lean#L65) |
| [韶关市燃气管理条例](原文/韶关市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b) | 38 | [第 18 条 · 全部条件](条文补录001.lean#L388) · [第 20 条 · 期限余量](数值规则.lean#L78) · [第 23 条 · 禁止行为](条文补录001.lean#L406) · [第 24 条 · 禁止行为](条文补录001.lean#L431) · [第 32 条 · 罚款区间](条文补录001.lean#L451) · [第 33 条 · 罚款区间](条文补录001.lean#L464) · [第 34 条 · 罚款区间](条文补录001.lean#L479) · [第 35 条 · 罚款区间](条文补录001.lean#L492) · [第 36 条 · 罚款区间](条文补录001.lean#L505) · [第 38 条 · 施行日](条文补录001.lean#L522) |
| [韶关市珠玑古巷保护条例](原文/韶关市珠玑古巷保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5) | 31 | [第 23 条 · 禁止行为](条文补录001.lean#L535) · [第 30 条 · 罚款区间](数值规则.lean#L91) · [第 31 条 · 施行日](条文补录001.lean#L555) |
| [韶关市皇岗山芙蓉山莲花山保护条例](原文/韶关市皇岗山芙蓉山莲花山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2) | 30 | [第 22 条 · 禁止行为](条文补录001.lean#L568) · [第 24 条 · 罚款区间](数值规则.lean#L109) · [第 25 条 · 罚款区间](条文补录001.lean#L587) · [第 26 条 · 罚款区间](条文补录001.lean#L600) |
| [韶关市红色资源保护条例](原文/韶关市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd) | 40 | [第 40 条 · 施行日](条文补录001.lean#L614) |
| [韶关市野外用火管理条例](原文/韶关市野外用火管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955) | 22 | [第 9 条 · 禁止行为](条文补录001.lean#L627) · [第 18 条 · 罚款区间](条文补录001.lean#L647) · [第 19 条 · 罚款区间](数值规则.lean#L122) · [第 20 条 · 罚款区间](条文补录001.lean#L660) · [第 22 条 · 施行日](条文补录001.lean#L674) |
