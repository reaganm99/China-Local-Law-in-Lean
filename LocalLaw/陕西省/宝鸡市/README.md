# 宝鸡市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **469 条**，0 件条数待核。已开始 10 件，含 57 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [宝鸡市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c)

按索引 2024-09-29 公布版本，2024-09-29 施行。

> 第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](宝鸡市地方立法条例.lean#L13)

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

### [宝鸡市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab)

索引公布日 2025-12-01。

> 第二十七条　本条例自2026年3月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宝鸡市地方立法条例](原文/宝鸡市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c) | 86 | [33](宝鸡市地方立法条例.lean#L13) · [第 77 条 · 任一情形](条文补录001.lean#L295) · [第 79 条 · 日数余量](条文补录001.lean#L312) · [第 80 条 · 日数余量](条文补录001.lean#L325) |
| [宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法](原文/宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade) | 29 | [第 6 条 · 期限余量](数值规则.lean#L11) · [第 9 条 · 工作日数余量](条文补录001.lean#L14) |
| [宝鸡市养犬管理条例](原文/宝鸡市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713) | 53 | [第 12 条 · 日数余量](条文补录001.lean#L29) · [第 14 条 · 期限余量](数值规则.lean#L31) · [第 15 条 · 任一情形](条文补录001.lean#L44) · [第 35 条 · 罚款区间](条文补录001.lean#L61) · [第 36 条 · 罚款区间](条文补录001.lean#L74) · [第 37 条 · 罚款区间](条文补录001.lean#L87) · [第 38 条 · 罚款区间](条文补录001.lean#L100) · [第 39 条 · 罚款区间](条文补录001.lean#L113) · [第 40 条 · 罚款区间](条文补录001.lean#L126) · [第 41 条 · 罚款区间](条文补录001.lean#L139) · [第 42 条 · 罚款区间](条文补录001.lean#L152) · [第 43 条 · 罚款区间](条文补录001.lean#L165) · [第 44 条 · 罚款区间](条文补录001.lean#L178) · [第 45 条 · 罚款区间](条文补录001.lean#L191) · [第 46 条 · 罚款区间](条文补录001.lean#L204) · [第 47 条 · 罚款区间](条文补录001.lean#L217) |
| [宝鸡市周原遗址保护条例](原文/宝鸡市周原遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6) | 35 | [第 21 条 · 禁止行为](条文补录001.lean#L230) · [第 22 条 · 禁止行为](条文补录001.lean#L249) · [第 28 条 · 工作日数余量](条文补录001.lean#L267) · [第 31 条 · 罚款区间](数值规则.lean#L44) · [第 35 条 · 施行日](条文补录001.lean#L282) |
| [宝鸡市城市公共交通条例](原文/宝鸡市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20) | 50 | [第 18 条 · 禁止行为](条文补录001.lean#L338) · [第 45 条 · 罚款区间](数值规则.lean#L60) · [第 46 条 · 罚款区间](条文补录001.lean#L356) · [第 50 条 · 施行日](条文补录001.lean#L371) |
| [宝鸡市城市市容和环境卫生管理条例](原文/宝鸡市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34) | 44 | [第 35 条 · 罚款区间](条文补录001.lean#L384) · [第 36 条 · 罚款区间](条文补录001.lean#L398) · [第 37 条 · 罚款区间](数值规则.lean#L73) · [第 38 条 · 罚款区间](条文补录001.lean#L412) · [第 40 条 · 罚款区间](条文补录001.lean#L425) · [第 41 条 · 罚款区间](条文补录001.lean#L438) · [第 44 条 · 施行日](条文补录001.lean#L451) |
| [宝鸡市大气污染防治条例](原文/宝鸡市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe) | 71 | [第 52 条 · 罚款区间](条文补录001.lean#L464) · [第 53 条 · 罚款区间](条文补录001.lean#L481) · [第 54 条 · 罚款区间](条文补录001.lean#L496) · [第 55 条 · 任一情形](条文补录001.lean#L512) · [第 57 条 · 罚款区间](条文补录001.lean#L525) · [第 59 条 · 罚款区间](条文补录001.lean#L540) · [第 60 条 · 罚款区间](条文补录001.lean#L556) · [第 61 条 · 罚款区间](条文补录001.lean#L569) · [第 62 条 · 罚款区间](条文补录001.lean#L586) · [第 63 条 · 罚款区间](条文补录001.lean#L600) · [第 64 条 · 罚款区间](条文补录001.lean#L613) · [第 65 条 · 罚款区间](条文补录001.lean#L626) · [第 67 条 · 罚款区间](数值规则.lean#L86) · [第 68 条 · 罚款区间](条文补录001.lean#L639) |
| [宝鸡市市区餐厨废弃物管理条例](原文/宝鸡市市区餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66) | 33 | [第 17 条 · 禁止行为](条文补录001.lean#L654) · [第 21 条 · 禁止行为](条文补录001.lean#L671) · [第 27 条 · 罚款区间](数值规则.lean#L99) · [第 30 条 · 任一情形](条文补录001.lean#L690) |
| [宝鸡市非物质文化遗产条例](原文/宝鸡市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab) | 27 | [27](施行日期.lean#L1) |
| [宝鸡市饮用水水源地保护条例](原文/宝鸡市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502) | 41 | [第 34 条 · 罚款区间](条文补录001.lean#L708) · [第 35 条 · 罚款区间](条文补录001.lean#L727) · [第 36 条 · 罚款区间](条文补录001.lean#L741) · [第 37 条 · 罚款区间](数值规则.lean#L114) |
