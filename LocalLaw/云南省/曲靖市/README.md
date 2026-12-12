# 曲靖市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **516 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [曲靖市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a)

按索引 2025-03-31 公布版本，2025-03-31 施行。

> 第四十六条　列入市人大常委会会议议程的地方性法规案，应当由法制工作委员会或者有关委员会通过多种形式征求市人民代表大会代表，各县（市、区）人民代表大会常务委员会，基层立法联系点，有关部门、组织和专家的意见。
> 法制工作委员会或者有关委员会应当通过曲靖人大网、市级主要媒体将地方性法规草案及起草、修改的说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于30日。征求意见的情况，由法制工作委员会或者有关委员会向主任会议报告后，向社会通报。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](曲靖市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [曲靖市红色资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f)

索引公布日 2026-09-20。

> 第三十四条　本条例自2026年11月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [曲靖市人民代表大会及其常务委员会立法条例](原文/曲靖市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a) | 83 | [46](曲靖市人民代表大会及其常务委员会立法条例.lean#L13) |
| [曲靖市万峰湖保护条例](原文/曲靖市万峰湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L11) |
| [曲靖市乡村清洁条例](原文/曲靖市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae) | 18 | [第 15 条 · 罚款区间](数值规则.lean#L24) |
| [曲靖市会泽历史文化名城保护条例](原文/曲靖市会泽历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L39) |
| [曲靖市养老服务促进条例](原文/曲靖市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587) | 52 | [第 50 条 · 罚款区间](数值规则.lean#L52) |
| [曲靖市城市管理综合行政执法条例](原文/曲靖市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505) | 46 | [第 19 条 · 期限余量](数值规则.lean#L66) |
| [曲靖市建设工程施工现场管理条例](原文/曲靖市建设工程施工现场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L79) |
| [曲靖市文明行为促进条例](原文/曲靖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L95) |
| [曲靖市河湖岸线保护管理条例](原文/曲靖市河湖岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L108) |
| [曲靖市红色资源保护利用条例](原文/曲靖市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f) | 34 | [34](施行日期.lean#L1) |
| [曲靖市集中式饮用水水源地保护条例](原文/曲靖市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L121) |
| [曲靖市严重精神障碍患者救助保障条例](原文/曲靖市严重精神障碍患者救助保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2) | 19 | — |
| [曲靖市城乡网格化服务管理条例](原文/曲靖市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e) | 10 | — |
| [曲靖市多元化解纠纷促进条例](原文/曲靖市多元化解纠纷促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96) | 54 | — |
