# 咸阳市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **578 条**，0 件条数待核。已开始 13 件，含 37 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [咸阳市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0)

按索引 2024-08-07 公布版本，2024-08-07 施行。

> 第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](咸阳市地方立法条例.lean#L13)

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

### [咸阳市彬州大佛寺石窟保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1)

索引公布日 2026-01-22。

> 第三十二条　本条例自2026年6月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [咸阳市地方立法条例](原文/咸阳市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0) | 85 | [33](咸阳市地方立法条例.lean#L13) · [第 76 条 · 任一情形](条文补录001.lean#L129) · [第 77 条 · 日数余量](条文补录001.lean#L147) · [第 78 条 · 日数余量](条文补录001.lean#L160) |
| [咸阳市东庄水库库区周边管理条例](原文/咸阳市东庄水库库区周边管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e) | 34 | [第 34 条 · 施行日](条文补录001.lean#L14) |
| [咸阳市中小学校幼儿园周边交通安全治理规定](原文/咸阳市中小学校幼儿园周边交通安全治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14) | 26 | [第 26 条 · 施行日](条文补录001.lean#L27) |
| [咸阳市人民代表大会常务委员会规范性文件备案审查规定](原文/咸阳市人民代表大会常务委员会规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8) | 32 | [第 7 条 · 期限余量](数值规则.lean#L11) · [第 9 条 · 工作日数余量](条文补录001.lean#L40) · [第 14 条 · 任一情形](条文补录001.lean#L53) · [第 15 条 · 任一情形](条文补录001.lean#L71) |
| [咸阳市优化营商环境条例](原文/咸阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f) | 58 | [第 58 条 · 施行日](条文补录001.lean#L90) |
| [咸阳市促进中医药发展若干规定](原文/咸阳市促进中医药发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12) | 25 | [第 25 条 · 施行日](条文补录001.lean#L103) |
| [咸阳市促进科技成果转化条例](原文/咸阳市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726) | 54 | [第 54 条 · 施行日](条文补录001.lean#L116) |
| [咸阳市城区养犬管理条例](原文/咸阳市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361) | 55 | [第 14 条 · 工作日数余量](条文补录001.lean#L173) · [第 18 条 · 日数余量](条文补录001.lean#L189) · [第 42 条 · 罚款区间](条文补录001.lean#L205) · [第 43 条 · 罚款区间](条文补录001.lean#L218) · [第 44 条 · 罚款区间](条文补录001.lean#L231) · [第 45 条 · 罚款区间](条文补录001.lean#L244) · [第 46 条 · 罚款区间](条文补录001.lean#L257) · [第 47 条 · 罚款区间](条文补录001.lean#L270) · [第 48 条 · 罚款区间](条文补录001.lean#L283) · [第 49 条 · 罚款区间](条文补录001.lean#L297) · [第 54 条 · 期限余量](数值规则.lean#L31) · [第 55 条 · 施行日](条文补录001.lean#L310) |
| [咸阳市大气污染防治条例](原文/咸阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da) | 58 | [第 33 条 · 期限余量](数值规则.lean#L44) · [第 50 条 · 罚款区间](条文补录001.lean#L323) · [第 51 条 · 罚款区间](条文补录001.lean#L336) · [第 52 条 · 罚款区间](条文补录001.lean#L351) · [第 54 条 · 罚款区间](条文补录001.lean#L367) · [第 55 条 · 罚款区间](条文补录001.lean#L382) · [第 58 条 · 施行日](条文补录001.lean#L395) |
| [咸阳市彬州大佛寺石窟保护条例](原文/咸阳市彬州大佛寺石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1) | 32 | [第 24 条 · 工作日数余量](条文补录001.lean#L408) · [32](施行日期.lean#L1) |
| [咸阳市生活垃圾分类管理条例](原文/咸阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b) | 72 | [第 58 条 · 罚款区间](条文补录001.lean#L422) · [第 59 条 · 罚款区间](条文补录001.lean#L435) · [第 60 条 · 罚款区间](条文补录001.lean#L448) · [第 61 条 · 罚款区间](条文补录001.lean#L461) · [第 62 条 · 罚款区间](条文补录001.lean#L476) · [第 63 条 · 罚款区间](数值规则.lean#L57) · [第 64 条 · 罚款区间](条文补录001.lean#L496) · [第 65 条 · 罚款区间](条文补录001.lean#L513) · [第 66 条 · 罚款区间](条文补录001.lean#L530) · [第 72 条 · 施行日](条文补录001.lean#L543) |
| [咸阳市秸秆露天焚烧管理和综合利用条例](原文/咸阳市秸秆露天焚烧管理和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c) | 24 | [第 18 条 · 罚款区间](数值规则.lean#L70) |
| [咸阳市非物质文化遗产条例](原文/咸阳市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9) | 23 | [第 21 条 · 任一情形](条文补录001.lean#L556) · [第 23 条 · 施行日](条文补录001.lean#L573) |
