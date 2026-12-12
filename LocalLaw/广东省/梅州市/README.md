# 梅州市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **574 条**，0 件条数待核。已开始 12 件，含 16 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [梅州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336)

按索引 2024-08-06 公布版本，2024-08-06 施行。

> 第五十五条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 55 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](梅州市制定地方性法规条例.lean#L13)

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

### [梅州市优化要素配置促进创新创业条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509)

索引公布日 2026-02-06。

> 第四十七条　本条例自2026年3月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [梅州市制定地方性法规条例](原文/梅州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336) | 75 | [55](梅州市制定地方性法规条例.lean#L13) · [第 65 条 · 日数余量](条文补录001.lean#L27) · [第 72 条 · 日数余量](条文补录001.lean#L40) |
| [梅州市优化要素配置促进创新创业条例](原文/梅州市优化要素配置促进创新创业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509) | 47 | [47](施行日期.lean#L1) |
| [梅州市农村生活垃圾管理条例](原文/梅州市农村生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d) | 40 | [第 36 条 · 罚款区间](条文补录001.lean#L14) · [第 37 条 · 罚款区间](数值规则.lean#L11) |
| [梅州市城市市容和环境卫生管理条例](原文/梅州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f) | 61 | [第 30 条 · 禁止行为](条文补录001.lean#L53) · [第 32 条 · 禁止行为](条文补录001.lean#L72) · [第 37 条 · 禁止行为](条文补录001.lean#L89) · [第 59 条 · 罚款区间](数值规则.lean#L24) |
| [梅州市客家菜传承发展促进条例](原文/梅州市客家菜传承发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c) | 21 | [第 21 条 · 施行日](条文补录001.lean#L110) |
| [梅州市文明行为促进条例](原文/梅州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3) | 34 | [第 34 条 · 施行日](条文补录001.lean#L123) |
| [梅州市暴雨灾害预警与响应条例](原文/梅州市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d) | 43 | [第 39 条 · 任一情形](条文补录001.lean#L136) |
| [梅州市森林火源管理条例](原文/梅州市森林火源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b) | 29 | [第 15 条 · 禁止行为](条文补录001.lean#L155) · [第 25 条 · 罚款区间](条文补录001.lean#L175) · [第 26 条 · 罚款区间](数值规则.lean#L47) |
| [梅州市河道采砂管理条例](原文/梅州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e) | 27 | [第 15 条 · 日数余量](条文补录001.lean#L191) · [第 19 条 · 期限余量](数值规则.lean#L60) · [第 27 条 · 施行日](条文补录001.lean#L206) |
| [梅州市海绵城市建设管理条例](原文/梅州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75) | 31 | [第 31 条 · 施行日](条文补录001.lean#L219) |
| [梅州市红色资源保护条例](原文/梅州市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef) | 44 | [第 14 条 · 期限余量](数值规则.lean#L73) · [第 44 条 · 施行日](条文补录001.lean#L232) |
| [梅州市青少年足球发展促进条例](原文/梅州市青少年足球发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69) | 45 | [第 45 条 · 施行日](条文补录001.lean#L245) |
| [梅州市优化营商环境条例](原文/梅州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f) | 33 | — |
| [梅州市客家围龙屋保护条例](原文/梅州市客家围龙屋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a) | 44 | — |
