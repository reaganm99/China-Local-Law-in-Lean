# 山南市地方性法规

[返回西藏自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **565 条**，0 件条数待核。已开始 15 件，含 32 条规则和 15 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [山南市立法条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a)

按索引 2019-03-27 公布版本，2019-05-01 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
> 常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](山南市立法条例.lean#L13)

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

### [山南市文化旅游融合发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d)

索引公布日 2025-09-26。

> 第四十条　本条例自2025年11月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [山南市立法条例](原文/山南市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a) | 80 | [39](山南市立法条例.lean#L13) · [第 56 条 · 任一情形](条文补录001.lean#L349) · [第 77 条 · 日数余量](条文补录001.lean#L365) · [第 80 条 · 施行日](条文补录001.lean#L379) |
| [山南市农牧区人居环境治理条例](原文/山南市农牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd) | 22 | [第 22 条 · 施行日](条文补录001.lean#L14) |
| [山南市发挥村规民约和居民公约基层治理作用若干规定](原文/山南市发挥村规民约和居民公约基层治理作用若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf) | 11 | [第 4 条 · 期限余量](数值规则.lean#L11) · [第 11 条 · 施行日](条文补录001.lean#L27) |
| [山南市城乡社区治理促进条例](原文/山南市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a) | 33 | [第 33 条 · 施行日](条文补录001.lean#L40) |
| [山南市城乡绿化条例](原文/山南市城乡绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88) | 48 | [第 28 条 · 禁止行为](条文补录001.lean#L53) · [第 41 条 · 罚款区间](数值规则.lean#L24) · [第 48 条 · 施行日](条文补录001.lean#L74) |
| [山南市城市建设管理条例](原文/山南市城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb) | 52 | [第 16 条 · 禁止行为](条文补录001.lean#L87) · [第 41 条 · 禁止行为](条文补录001.lean#L106) · [第 45 条 · 罚款区间](条文补录001.lean#L126) · [第 46 条 · 罚款区间](条文补录001.lean#L140) · [第 47 条 · 罚款区间](数值规则.lean#L43) · [第 48 条 · 罚款区间](条文补录001.lean#L153) · [第 52 条 · 施行日](条文补录001.lean#L166) |
| [山南市实施河长制湖长制条例](原文/山南市实施河长制湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339) | 28 | [第 26 条 · 任一情形](条文补录001.lean#L179) · [第 28 条 · 施行日](条文补录001.lean#L196) |
| [山南市文化旅游融合发展促进条例](原文/山南市文化旅游融合发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d) | 40 | [第 35 条 · 禁止行为](条文补录001.lean#L209) · [40](施行日期.lean#L1) |
| [山南市文明行为促进条例](原文/山南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652) | 35 | [第 35 条 · 施行日](条文补录001.lean#L230) |
| [山南市沙棘林保护条例](原文/山南市沙棘林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5) | 14 | [第 14 条 · 施行日](条文补录001.lean#L243) |
| [山南市砂石料开采管理条例](原文/山南市砂石料开采管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd) | 44 | [第 9 条 · 全部条件](条文补录001.lean#L256) · [第 10 条 · 全部条件](条文补录001.lean#L273) · [第 13 条 · 任一情形](条文补录001.lean#L289) · [第 19 条 · 期限余量](数值规则.lean#L56) · [第 24 条 · 日数余量](条文补录001.lean#L306) · [第 26 条 · 日数余量](条文补录001.lean#L321) · [第 44 条 · 施行日](条文补录001.lean#L336) |
| [山南市红色文化资源保护利用条例](原文/山南市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab) | 39 | [第 34 条 · 罚款区间](条文补录001.lean#L392) · [第 35 条 · 罚款区间](数值规则.lean#L71) · [第 39 条 · 施行日](条文补录001.lean#L409) |
| [山南市羊卓雍错保护条例](原文/山南市羊卓雍错保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e) | 39 | [第 10 条 · 禁止行为](条文补录001.lean#L422) · [第 19 条 · 禁止行为](条文补录001.lean#L441) · [第 23 条 · 禁止行为](条文补录001.lean#L459) · [第 30 条 · 罚款区间](条文补录001.lean#L475) · [第 31 条 · 罚款区间](条文补录001.lean#L488) · [第 32 条 · 罚款区间](条文补录001.lean#L501) · [第 33 条 · 罚款区间](条文补录001.lean#L514) · [第 34 条 · 罚款区间](数值规则.lean#L84) · [第 35 条 · 罚款区间](条文补录001.lean#L527) · [第 39 条 · 施行日](条文补录001.lean#L543) |
| [山南市雅鲁藏布江保护条例](原文/山南市雅鲁藏布江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3) | 50 | [第 50 条 · 施行日](条文补录001.lean#L556) |
| [山南市饮用水水源地保护条例](原文/山南市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb) | 30 | [第 14 条 · 禁止行为](条文补录001.lean#L569) · [第 30 条 · 施行日](条文补录001.lean#L585) |
