# 河源市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **442 条**，0 件条数待核。已开始 10 件，含 19 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [河源市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34)

按索引 2025-08-20 公布版本，2025-08-20 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](河源市制定地方性法规条例.lean#L13)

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

### [河源市电网建设和供电服务条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7)

索引公布日 2026-08-12。

> 第三十二条　本条例自2026年9月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [河源市制定地方性法规条例](原文/河源市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34) | 79 | [53](河源市制定地方性法规条例.lean#L13) · [第 61 条 · 日数余量](条文补录001.lean#L40) · [第 67 条 · 日数余量](条文补录001.lean#L53) |
| [河源市人才发展促进条例](原文/河源市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163) | 47 | [第 47 条 · 施行日](条文补录001.lean#L14) |
| [河源市农业气候资源保护和开发利用条例](原文/河源市农业气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370) | 27 | [第 27 条 · 施行日](条文补录001.lean#L27) |
| [河源市恐龙地质遗迹保护条例](原文/河源市恐龙地质遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d) | 37 | [第 15 条 · 日数余量](条文补录001.lean#L66) · [第 16 条 · 日数余量](条文补录001.lean#L80) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L93) · [第 34 条 · 罚款区间](条文补录001.lean#L106) · [第 37 条 · 施行日](条文补录001.lean#L119) |
| [河源市扬尘污染防治条例](原文/河源市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b) | 33 | [第 28 条 · 罚款区间](条文补录001.lean#L132) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [第 30 条 · 罚款区间](条文补录001.lean#L155) |
| [河源市文明行为促进条例](原文/河源市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L37) |
| [河源市新丰江水库水质保护条例](原文/河源市新丰江水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L50) · [第 36 条 · 罚款区间](条文补录001.lean#L168) |
| [河源市暴雨灾害预警与响应条例](原文/河源市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3) | 37 | [第 37 条 · 施行日](条文补录001.lean#L183) |
| [河源市电网建设和供电服务条例](原文/河源市电网建设和供电服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7) | 32 | [第 18 条 · 日数余量](条文补录001.lean#L196) · [第 20 条 · 日数余量](条文补录001.lean#L215) · [32](施行日期.lean#L1) |
| [河源市革命旧址保护条例](原文/河源市革命旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325) | 47 | [第 20 条 · 日数余量](条文补录001.lean#L230) · [第 21 条 · 期限余量](数值规则.lean#L63) · [第 33 条 · 禁止行为](条文补录001.lean#L244) · [第 47 条 · 施行日](条文补录001.lean#L265) |
| [河源市农村生活垃圾治理条例](原文/河源市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574) | 34 | — |
