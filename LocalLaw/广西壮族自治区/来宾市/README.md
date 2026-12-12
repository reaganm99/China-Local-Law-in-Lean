# 来宾市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **406 条**，0 件条数待核。已开始 10 件，含 34 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [来宾市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306)

按索引 2025-09-30 公布版本，2025-09-30 施行。

> 第四十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。收集到的意见由常务委员会法制工作机构研究处理。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](来宾市立法条例.lean#L13)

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

### [来宾市公共消防设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55)

索引公布日 2026-06-09。

> 第三十条　本条例自2026年9月1日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [来宾市立法条例](原文/来宾市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306) | 77 | [47](来宾市立法条例.lean#L13) · [第 54 条 · 日数余量](条文补录001.lean#L327) · [第 56 条 · 日数余量](条文补录001.lean#L341) · [第 61 条 · 日数余量](条文补录001.lean#L356) · [第 66 条 · 日数余量](条文补录001.lean#L369) |
| [来宾市停车场管理条例](原文/来宾市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109) | 47 | [第 40 条 · 罚款区间](数值规则.lean#L11) · [第 42 条 · 任一情形](条文补录001.lean#L14) · [第 47 条 · 施行日](条文补录001.lean#L30) |
| [来宾市公共文化体育设施管理条例](原文/来宾市公共文化体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706) | 29 | [第 13 条 · 日数余量](条文补录001.lean#L43) · [第 23 条 · 禁止行为](条文补录001.lean#L56) · [第 27 条 · 罚款区间](数值规则.lean#L27) · [第 29 条 · 施行日](条文补录001.lean#L72) |
| [来宾市公共消防设施管理条例](原文/来宾市公共消防设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55) | 30 | [第 29 条 · 罚款区间](条文补录001.lean#L85) · [30](施行日期.lean#L1) |
| [来宾市农贸市场管理条例](原文/来宾市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b) | 35 | [第 29 条 · 罚款区间](条文补录001.lean#L101) · [第 30 条 · 罚款区间](条文补录001.lean#L115) · [第 31 条 · 罚款区间](数值规则.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L131) · [第 33 条 · 罚款区间](条文补录001.lean#L147) · [第 35 条 · 施行日](条文补录001.lean#L161) |
| [来宾市北之江流域水资源保护条例](原文/来宾市北之江流域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef) | 48 | [第 25 条 · 禁止行为](条文补录001.lean#L174) · [第 34 条 · 禁止行为](条文补录001.lean#L191) · [第 45 条 · 罚款区间](条文补录001.lean#L208) · [第 46 条 · 罚款区间](数值规则.lean#L53) |
| [来宾市城市二次供水管理条例（试行）](原文/来宾市城市二次供水管理条例（试行）.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3) | 30 | [第 25 条 · 任一情形](条文补录001.lean#L222) · [第 27 条 · 罚款区间](数值规则.lean#L66) · [第 28 条 · 罚款区间](条文补录001.lean#L237) · [第 30 条 · 施行日](条文补录001.lean#L250) |
| [来宾市忻城土司文化遗产保护条例](原文/来宾市忻城土司文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433) | 39 | [第 28 条 · 禁止行为](条文补录001.lean#L263) · [第 36 条 · 罚款区间](条文补录001.lean#L279) · [第 37 条 · 罚款区间](数值规则.lean#L79) · [第 39 条 · 施行日](条文补录001.lean#L295) |
| [来宾市秸秆露天禁烧和综合利用管理条例](原文/来宾市秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43) | 35 | [第 32 条 · 任一情形](条文补录001.lean#L308) · [第 33 条 · 罚款区间](数值规则.lean#L93) |
| [来宾市高层建筑消防安全管理条例](原文/来宾市高层建筑消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L106) · [第 31 条 · 罚款区间](条文补录001.lean#L383) · [第 32 条 · 罚款区间](条文补录001.lean#L396) · [第 33 条 · 罚款区间](条文补录001.lean#L409) · [第 34 条 · 任一情形](条文补录001.lean#L422) · [第 35 条 · 罚款区间](条文补录001.lean#L437) · [第 36 条 · 施行日](条文补录001.lean#L450) |
