# 克拉玛依市地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **496 条**，1 件条数待核。已开始 14 件，含 27 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [克拉玛依市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1)

按索引 2024-06-20 公布版本，2024-06-20 施行。

> 第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 28 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](克拉玛依市制定地方性法规条例.lean#L13)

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

### [克拉玛依市智慧城市促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054)

索引公布日 2026-04-09。

> 第三十五条　本条例自2026年6月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [克拉玛依市制定地方性法规条例](原文/克拉玛依市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1) | 53 | [28](克拉玛依市制定地方性法规条例.lean#L13) · [第 47 条 · 日数余量](条文补录001.lean#L102) |
| [克拉玛依市养犬管理条例](原文/克拉玛依市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d) | 32 | [第 13 条 · 日数余量](条文补录001.lean#L14) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 禁止行为](条文补录001.lean#L29) · [第 27 条 · 罚款区间](条文补录001.lean#L53) · [第 28 条 · 罚款区间](条文补录001.lean#L66) |
| [克拉玛依市农贸市场管理条例](原文/克拉玛依市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a) | 22 | [第 22 条 · 施行日](条文补录001.lean#L89) |
| [克拉玛依市城乡规划条例](原文/克拉玛依市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83) | 38 | [第 20 条 · 日数余量](条文补录001.lean#L116) · [第 21 条 · 期限余量](数值规则.lean#L26) · [第 28 条 · 工作日数余量](条文补录001.lean#L129) |
| [克拉玛依市城区蚊虫治理规定](原文/克拉玛依市城区蚊虫治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40) | 7 | [第 7 条 · 施行日](条文补录001.lean#L142) |
| [克拉玛依市城区路面防滑规定](原文/克拉玛依市城区路面防滑规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c) | 7 | [第 6 条 · 罚款区间](数值规则.lean#L41) |
| [克拉玛依市城市公园广场管理条例](原文/克拉玛依市城市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e) | 20 | [第 20 条 · 施行日](条文补录001.lean#L155) |
| [克拉玛依市城市绿化条例](原文/克拉玛依市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880) | 33 | [第 14 条 · 工作日数余量](条文补录001.lean#L168) · [第 23 条 · 任一情形](条文补录001.lean#L182) · [第 26 条 · 禁止行为](条文补录001.lean#L201) · [第 30 条 · 罚款区间](数值规则.lean#L58) · [第 33 条 · 施行日](条文补录001.lean#L223) |
| [克拉玛依市城市道路交通秩序管理条例](原文/克拉玛依市城市道路交通秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L71) · [第 28 条 · 施行日](条文补录001.lean#L236) |
| [克拉玛依市大气污染防治条例](原文/克拉玛依市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5) | 33 | [第 27 条 · 罚款区间](条文补录001.lean#L249) · [第 29 条 · 罚款区间](数值规则.lean#L84) · [第 30 条 · 罚款区间](条文补录001.lean#L262) · [第 33 条 · 施行日](条文补录001.lean#L275) |
| [克拉玛依市文明行为促进条例](原文/克拉玛依市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af) | 28 | [第 28 条 · 施行日](条文补录001.lean#L288) |
| [克拉玛依市智慧城市促进条例](原文/克拉玛依市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054) | 35 | [35](施行日期.lean#L1) |
| [克拉玛依市石油工业遗产保护条例](原文/克拉玛依市石油工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d) | 36 | [第 32 条 · 任一情形](条文补录001.lean#L301) · [第 33 条 · 罚款区间](条文补录001.lean#L319) · [第 34 条 · 罚款区间](条文补录001.lean#L333) · [第 35 条 · 罚款区间](数值规则.lean#L97) · [第 36 条 · 施行日](条文补录001.lean#L351) |
| [克拉玛依市社会信用条例](原文/克拉玛依市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff) | 40 | [第 31 条 · 禁止行为](条文补录001.lean#L364) · [第 32 条 · 禁止行为](条文补录001.lean#L387) · [第 34 条 · 工作日数余量](条文补录001.lean#L406) · [第 38 条 · 罚款区间](数值规则.lean#L110) · [第 40 条 · 施行日](条文补录001.lean#L427) |
| [克拉玛依市人民代表大会议事规则](原文/克拉玛依市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc) | 62 | — |
| [克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例](原文/克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6) | 22 | — |
| [克拉玛依市大风灾害防御条例](原文/克拉玛依市大风灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701678d2f1fc51ca4) | 待核 | — |
