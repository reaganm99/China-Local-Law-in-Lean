# 泰安市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **20 件**。其中 20 件合计 **794 条**，0 件条数待核。已开始 18 件，含 43 条规则和 15 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [泰安市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538)

按索引 2024-06-05 公布版本，2024-06-05 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](泰安市制定地方性法规条例.lean#L13)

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

### [泰安市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91)

索引公布日 2026-07-27。

> 第三十五条　本条例自2026年10月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [泰安市制定地方性法规条例](原文/泰安市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538) | 63 | [43](泰安市制定地方性法规条例.lean#L13) · [第 59 条 · 日数余量](条文补录001.lean#L201) |
| [泰安市供热条例](原文/泰安市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0) | 53 | [第 32 条 · 期限余量](数值规则.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L14) · [第 48 条 · 罚款区间](条文补录001.lean#L27) · [第 49 条 · 罚款区间](条文补录001.lean#L40) · [第 50 条 · 罚款区间](条文补录001.lean#L53) · [第 53 条 · 施行日](条文补录001.lean#L66) |
| [泰安市停车管理条例](原文/泰安市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e) | 40 | [第 40 条 · 施行日](条文补录001.lean#L79) |
| [泰安市养犬管理条例](原文/泰安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3) | 40 | [第 9 条 · 期限余量](数值规则.lean#L26) · [第 14 条 · 日数余量](条文补录001.lean#L92) · [第 16 条 · 日数余量](条文补录001.lean#L107) · [第 17 条 · 日数余量](条文补录001.lean#L122) · [第 33 条 · 日数余量](条文补录001.lean#L136) · [第 35 条 · 罚款区间](条文补录001.lean#L151) · [第 36 条 · 罚款区间](条文补录001.lean#L172) · [第 40 条 · 施行日](条文补录001.lean#L188) |
| [泰安市城市绿化条例](原文/泰安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d) | 44 | [第 32 条 · 禁止行为](条文补录001.lean#L215) · [第 37 条 · 罚款区间](数值规则.lean#L42) · [第 38 条 · 罚款区间](条文补录001.lean#L236) · [第 39 条 · 罚款区间](条文补录001.lean#L249) · [第 40 条 · 罚款区间](条文补录001.lean#L262) |
| [泰安市大气污染防治条例](原文/泰安市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L55) |
| [泰安市大汶口文化遗址保护条例](原文/泰安市大汶口文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8) | 32 | [第 15 条 · 禁止行为](条文补录001.lean#L279) · [第 20 条 · 期限余量](数值规则.lean#L68) · [第 32 条 · 施行日](条文补录001.lean#L299) |
| [泰安市大运河文化遗产保护条例](原文/泰安市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91) | 35 | [第 20 条 · 禁止行为](条文补录001.lean#L312) · [35](施行日期.lean#L1) |
| [泰安市居家和社区养老服务条例](原文/泰安市居家和社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678) | 49 | [第 44 条 · 罚款区间](条文补录001.lean#L330) · [第 45 条 · 罚款区间](数值规则.lean#L82) · [第 49 条 · 施行日](条文补录001.lean#L343) |
| [泰安市志愿服务促进条例](原文/泰安市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82) | 34 | [第 17 条 · 禁止行为](条文补录001.lean#L356) · [第 34 条 · 施行日](条文补录001.lean#L375) |
| [泰安市户外广告设施和招牌设置管理条例](原文/泰安市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9) | 41 | [第 11 条 · 任一情形](条文补录001.lean#L388) · [第 16 条 · 工作日数余量](条文补录001.lean#L410) · [第 21 条 · 工作日数余量](条文补录001.lean#L424) · [第 29 条 · 期限余量](数值规则.lean#L95) · [第 32 条 · 罚款区间](条文补录001.lean#L440) · [第 34 条 · 罚款区间](条文补录001.lean#L453) · [第 35 条 · 罚款区间](条文补录001.lean#L466) · [第 36 条 · 罚款区间](条文补录001.lean#L479) · [第 37 条 · 罚款区间](条文补录001.lean#L493) · [第 41 条 · 施行日](条文补录001.lean#L506) |
| [泰安市新型工业化促进条例](原文/泰安市新型工业化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331) | 38 | [第 38 条 · 施行日](条文补录001.lean#L519) |
| [泰安市暴雨灾害预警与响应条例](原文/泰安市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120) | 36 | [第 36 条 · 施行日](条文补录001.lean#L532) |
| [泰安市水资源保护管理条例](原文/泰安市水资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L109) · [第 29 条 · 罚款区间](条文补录001.lean#L545) · [第 31 条 · 施行日](条文补录001.lean#L558) |
| [泰安市汶阳田保护条例](原文/泰安市汶阳田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b) | 27 | [第 27 条 · 施行日](条文补录001.lean#L571) |
| [泰安市烟花爆竹燃放管理条例](原文/泰安市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee) | 23 | [第 17 条 · 罚款区间](数值规则.lean#L122) · [第 18 条 · 罚款区间](条文补录001.lean#L584) · [第 23 条 · 施行日](条文补录001.lean#L597) |
| [泰安市献血条例](原文/泰安市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38) | 28 | [第 28 条 · 施行日](条文补录001.lean#L610) |
| [泰山风景名胜区生态保护条例](原文/泰山风景名胜区生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad) | 45 | [第 36 条 · 罚款区间](条文补录001.lean#L623) · [第 37 条 · 罚款区间](条文补录001.lean#L636) · [第 38 条 · 罚款区间](条文补录001.lean#L649) · [第 40 条 · 罚款区间](数值规则.lean#L135) · [第 45 条 · 施行日](条文补录001.lean#L662) |
| [泰安市文明行为促进条例](原文/泰安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b) | 48 | — |
| [泰安市生活垃圾分类管理条例](原文/泰安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4) | 48 | — |
