# 六盘水市地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 12 件合计 **446 条**，1 件条数待核。已开始 12 件，含 46 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [六盘水市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5)

按索引 2025-03-31 公布版本，2025-04-01 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](六盘水市地方立法条例.lean#L13)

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

### [六盘水市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf)

索引公布日 2025-10-13。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [六盘水市地方立法条例](原文/六盘水市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5) | 66 | [34](六盘水市地方立法条例.lean#L13) · [第 60 条 · 日数余量](条文补录001.lean#L56) |
| [六盘水市乌蒙大草原景区保护条例](原文/六盘水市乌蒙大草原景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L11) · [第 23 条 · 施行日](条文补录001.lean#L14) |
| [六盘水市六枝河保护条例](原文/六盘水市六枝河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d) | 26 | [第 21 条 · 罚款区间](条文补录001.lean#L27) · [第 22 条 · 罚款区间](数值规则.lean#L29) · [第 23 条 · 罚款区间](条文补录001.lean#L40) |
| [六盘水市城市地下综合管廊管理条例](原文/六盘水市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7) | 36 | [第 21 条 · 日数余量](条文补录001.lean#L69) · [第 31 条 · 罚款区间](数值规则.lean#L42) · [第 32 条 · 罚款区间](条文补录001.lean#L83) · [第 33 条 · 罚款区间](条文补录001.lean#L96) · [第 34 条 · 任一情形](条文补录001.lean#L110) · [第 36 条 · 施行日](条文补录001.lean#L126) |
| [六盘水市城市山体保护条例](原文/六盘水市城市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72) | 23 | [第 15 条 · 禁止行为](条文补录001.lean#L139) · [第 20 条 · 罚款区间](数值规则.lean#L55) · [第 21 条 · 任一情形](条文补录001.lean#L159) |
| [六盘水市城镇生活垃圾分类管理条例](原文/六盘水市城镇生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc) | 48 | [第 39 条 · 罚款区间](条文补录001.lean#L176) · [第 40 条 · 罚款区间](条文补录001.lean#L189) · [第 41 条 · 罚款区间](条文补录001.lean#L203) · [第 42 条 · 罚款区间](数值规则.lean#L69) · [第 43 条 · 罚款区间](条文补录001.lean#L217) · [第 44 条 · 罚款区间](条文补录001.lean#L233) |
| [六盘水市机动车和非道路移动机械排气污染防治条例](原文/六盘水市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67) | 32 | [第 20 条 · 日数余量](条文补录001.lean#L247) · [第 26 条 · 罚款区间](数值规则.lean#L82) |
| [六盘水市村寨规划条例](原文/六盘水市村寨规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093) | 46 | [第 12 条 · 日数余量](条文补录001.lean#L261) · [第 15 条 · 期限余量](数值规则.lean#L95) · [第 46 条 · 施行日](条文补录001.lean#L275) |
| [六盘水市水城河保护条例](原文/六盘水市水城河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5) | 45 | [第 18 条 · 禁止行为](条文补录001.lean#L288) · [第 30 条 · 禁止行为](条文补录001.lean#L308) · [第 37 条 · 禁止行为](条文补录001.lean#L330) · [第 38 条 · 罚款区间](条文补录001.lean#L350) · [第 39 条 · 罚款区间](条文补录001.lean#L368) · [第 40 条 · 罚款区间](数值规则.lean#L108) · [第 41 条 · 罚款区间](条文补录001.lean#L385) · [第 42 条 · 罚款区间](条文补录001.lean#L403) · [第 43 条 · 任一情形](条文补录001.lean#L416) |
| [六盘水市海绵城市建设管理条例](原文/六盘水市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf) | 33 | [第 28 条 · 罚款区间](条文补录001.lean#L433) · [第 29 条 · 罚款区间](条文补录001.lean#L447) · [33](施行日期.lean#L1) |
| [六盘水市集中式饮用水水源保护条例](原文/六盘水市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50) | 39 | [第 15 条 · 禁止行为](条文补录001.lean#L460) · [第 16 条 · 禁止行为](条文补录001.lean#L484) · [第 17 条 · 禁止行为](条文补录001.lean#L505) · [第 29 条 · 日数余量](条文补录001.lean#L521) · [第 30 条 · 罚款区间](条文补录001.lean#L534) · [第 31 条 · 罚款区间](条文补录001.lean#L547) · [第 32 条 · 罚款区间](条文补录001.lean#L567) · [第 33 条 · 罚款区间](条文补录001.lean#L584) · [第 34 条 · 罚款区间](数值规则.lean#L121) |
| [六盘水市韭菜坪景区保护条例](原文/六盘水市韭菜坪景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426) | 29 | [第 19 条 · 禁止行为](条文补录001.lean#L598) · [第 26 条 · 罚款区间](数值规则.lean#L134) |
| [六盘水市文明行为促进条例](原文/六盘水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eeea4a8f238d2) | 待核 | — |
