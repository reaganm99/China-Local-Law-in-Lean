# 河池市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **390 条**，0 件条数待核。已开始 12 件，含 53 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [河池市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2)

按索引 2026-04-02 公布版本，2026-04-02 施行。

> 第四十五条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 各部门、组织和公民提出的意见，由常务委员会法制工作机构研究处理。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](河池市立法条例.lean#L13)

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

### [河池市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08)

索引公布日 2026-06-06。

> 第二十二条　本条例自2026年7月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [河池市立法条例](原文/河池市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2) | 75 | [第 36 条 · 日数余量](条文补录001.lean#L513) · [45](河池市立法条例.lean#L13) · [第 54 条 · 日数余量](条文补录001.lean#L527) · [第 56 条 · 日数余量](条文补录001.lean#L541) · [第 61 条 · 日数余量](条文补录001.lean#L555) · [第 67 条 · 日数余量](条文补录001.lean#L569) |
| [河池市城市养犬管理条例](原文/河池市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af) | 18 | [第 6 条 · 日数余量](条文补录001.lean#L14) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 日数余量](条文补录001.lean#L32) · [第 16 条 · 任一情形](条文补录001.lean#L48) · [第 17 条 · 任一情形](条文补录001.lean#L65) · [第 18 条 · 施行日](条文补录001.lean#L81) |
| [河池市城市市容和环境卫生管理条例](原文/河池市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d) | 51 | [第 33 条 · 禁止行为](条文补录001.lean#L94) · [第 35 条 · 罚款区间](条文补录001.lean#L112) · [第 36 条 · 罚款区间](条文补录001.lean#L127) · [第 37 条 · 罚款区间](条文补录001.lean#L140) · [第 38 条 · 罚款区间](条文补录001.lean#L153) · [第 40 条 · 罚款区间](条文补录001.lean#L166) · [第 42 条 · 罚款区间](条文补录001.lean#L179) · [第 43 条 · 罚款区间](条文补录001.lean#L192) · [第 44 条 · 罚款区间](数值规则.lean#L26) · [第 45 条 · 罚款区间](条文补录001.lean#L205) · [第 46 条 · 罚款区间](条文补录001.lean#L218) · [第 47 条 · 罚款区间](条文补录001.lean#L231) · [第 48 条 · 罚款区间](条文补录001.lean#L244) · [第 49 条 · 罚款区间](条文补录001.lean#L257) |
| [河池市城市建筑垃圾管理条例](原文/河池市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db) | 46 | [第 8 条 · 工作日数余量](条文补录001.lean#L270) · [第 16 条 · 期限余量](数值规则.lean#L39) · [第 23 条 · 工作日数余量](条文补录001.lean#L284) · [第 24 条 · 工作日数余量](条文补录001.lean#L298) · [第 36 条 · 罚款区间](条文补录001.lean#L312) · [第 37 条 · 罚款区间](条文补录001.lean#L325) · [第 38 条 · 罚款区间](条文补录001.lean#L338) · [第 39 条 · 罚款区间](条文补录001.lean#L352) · [第 41 条 · 罚款区间](条文补录001.lean#L369) · [第 42 条 · 罚款区间](条文补录001.lean#L382) |
| [河池市天然优质饮用水资源保护条例](原文/河池市天然优质饮用水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f) | 23 | [第 12 条 · 禁止行为](条文补录001.lean#L395) · [第 18 条 · 罚款区间](条文补录001.lean#L413) · [第 19 条 · 罚款区间](条文补录001.lean#L426) · [第 21 条 · 罚款区间](数值规则.lean#L57) |
| [河池市文明行为促进规定](原文/河池市文明行为促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01) | 9 | [第 9 条 · 施行日](条文补录001.lean#L440) |
| [河池市机动车停车条例](原文/河池市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08) | 22 | [第 12 条 · 任一情形](条文补录001.lean#L453) · [第 21 条 · 罚款区间](条文补录001.lean#L470) · [22](施行日期.lean#L1) |
| [河池市民间传世铜鼓保护条例](原文/河池市民间传世铜鼓保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L70) · [第 42 条 · 施行日](条文补录001.lean#L487) |
| [河池市秸秆露天焚烧管理和综合利用规定](原文/河池市秸秆露天焚烧管理和综合利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd) | 19 | [第 19 条 · 施行日](条文补录001.lean#L500) |
| [河池市红色文化遗址保护条例](原文/河池市红色文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec) | 22 | [第 17 条 · 禁止行为](条文补录001.lean#L582) · [第 20 条 · 罚款区间](数值规则.lean#L83) · [第 22 条 · 施行日](条文补录001.lean#L604) |
| [河池市违法建设防控和查处条例](原文/河池市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14) | 36 | [第 14 条 · 工作日数余量](条文补录001.lean#L617) · [第 18 条 · 工作日数余量](条文补录001.lean#L630) · [第 19 条 · 工作日数余量](条文补录001.lean#L643) · [第 21 条 · 任一情形](条文补录001.lean#L658) · [第 22 条 · 任一情形](条文补录001.lean#L674) · [第 33 条 · 罚款区间](数值规则.lean#L99) · [第 34 条 · 罚款区间](条文补录001.lean#L692) |
| [河池市非物质文化遗产保护条例](原文/河池市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10) | 27 | [第 11 条 · 全部条件](条文补录001.lean#L705) · [第 25 条 · 任一情形](条文补录001.lean#L724) |
