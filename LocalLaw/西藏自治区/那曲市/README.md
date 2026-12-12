# 那曲市地方性法规

[返回西藏自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **6 件**。其中 6 件合计 **296 条**，0 件条数待核。已开始 6 件，含 41 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [那曲市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8)

按索引 2026-06-01 公布版本，2026-06-01 施行。

> 第四十六条　列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后，将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](那曲市制定地方性法规条例.lean#L13)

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

### [那曲市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084)

索引公布日 2026-09-25。

> 第三十五条　本条例自2026年9月25日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260925 day

theorem boundary : ¬ started 20260924 ∧ started 20260925 := by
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
| [那曲市制定地方性法规条例](原文/那曲市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8) | 78 | [第 33 条 · 过半数](条文补录101.lean#L43) · [46](那曲市制定地方性法规条例.lean#L13) · [第 49 条 · 过半数](条文补录101.lean#L57) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 64 条 · 过半数](条文补录101.lean#L70) · [第 69 条 · 列举情形之一](条文补录301.lean#L31) · [第 73 条 · 日数余量](条文补录001.lean#L27) · [第 75 条 · 义务](行为规范001.lean#L19) |
| [那曲市人民代表大会常务委员会议事规则](原文/那曲市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3) | 46 | [第 8 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L29) |
| [那曲市市容和环境卫生管理条例](原文/那曲市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d) | 62 | [第 11 条 · 分项义务](条文补录301.lean#L51) · [第 20 条 · 分项禁止](条文补录301.lean#L71) · [第 22 条 · 禁止](行为规范001.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L30) · [第 35 条 · 义务](行为规范001.lean#L34) · [第 39 条 · 禁止行为](条文补录001.lean#L41) · [第 43 条 · 义务](行为规范001.lean#L38) · [第 49 条 · 工作日数余量](条文补录001.lean#L61) · [第 52 条 · 罚款上限](条文补录101.lean#L83) · [第 53 条 · 罚款区间](条文补录001.lean#L75) · [第 54 条 · 罚款上限](条文补录101.lean#L102) · [第 55 条 · 罚款上限](条文补录101.lean#L113) · [第 56 条 · 罚款区间](数值规则.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L88) · [第 62 条 · 施行日](条文补录001.lean#L101) |
| [那曲市文明行为促进条例](原文/那曲市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L14) |
| [那曲市那曲冬虫夏草保护管理条例](原文/那曲市那曲冬虫夏草保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 7 条 · 义务](行为规范001.lean#L45) · [第 11 条 · 义务](行为规范001.lean#L49) · [第 12 条 · 义务](行为规范001.lean#L53) · [第 16 条 · 义务](行为规范001.lean#L57) · [第 24 条 · 分项禁止](条文补录301.lean#L110) · [第 33 条 · 罚款上限](条文补录101.lean#L128) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 38 条 · 施行日](条文补录001.lean#L114) |
| [那曲市饮用水水源地保护条例](原文/那曲市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L129) · [第 16 条 · 禁止](行为规范001.lean#L64) · [第 18 条 · 禁止行为](条文补录001.lean#L127) · [第 19 条 · 分项禁止](条文补录301.lean#L145) · [第 20 条 · 分项禁止](条文补录301.lean#L169) · [第 22 条 · 分项义务](条文补录301.lean#L188) · [第 33 条 · 罚款区间](条文补录001.lean#L143) · [35](施行日期.lean#L1) |
