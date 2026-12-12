# 铁岭市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 11 件合计 **431 条**，1 件条数待核。已开始 9 件，含 33 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [铁岭市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35)

国家库镜像公布日 2024-06-12，施行日 2024-07-01。

> 第三十八条　业主委员会会议由主任召集和主持，主任因故不能履行职责，可以委托副主任召集。
> 三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。业主委员会会议每年至少召开一次。
> 召开业主委员会会议，应当有过半数委员出席。业主委员会作出决定应当经全体委员半数以上同意。
> 业主委员会的决定应当自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
> 业主委员会委员不能委托代理人参加会议。

[第 38 条 · 业主委员会会议 · 查看 Lean 形式化](铁岭市物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [铁岭市新能源发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4)

索引公布日 2026-02-03。

> 第四十条　本条例自2026年3月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [铁岭市物业管理条例](原文/铁岭市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35) | 84 | [第 14 条 · 日数余量](条文补录001.lean#L264) · [第 20 条 · 日数余量](条文补录001.lean#L277) · [第 29 条 · 日数余量](条文补录001.lean#L299) · [第 32 条 · 日数余量](条文补录001.lean#L313) · [第 36 条 · 日数余量](条文补录001.lean#L328) · [38](铁岭市物业管理条例.lean#L12) · [第 39 条 · 日数余量](条文补录001.lean#L350) · [第 43 条 · 日数余量](条文补录001.lean#L371) · [第 44 条 · 任一情形](条文补录001.lean#L386) · [第 45 条 · 日数余量](条文补录001.lean#L403) · [第 46 条 · 日数余量](条文补录001.lean#L419) · [第 58 条 · 日数余量](条文补录001.lean#L434) · [第 75 条 · 罚款区间](条文补录001.lean#L449) · [第 76 条 · 罚款区间](条文补录001.lean#L466) · [第 77 条 · 罚款区间](条文补录001.lean#L483) · [第 78 条 · 罚款区间](条文补录001.lean#L500) · [第 84 条 · 施行日](条文补录001.lean#L517) |
| [铁岭市人民代表大会及其常务委员会立法条例](原文/铁岭市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a) | 76 | [第 16 条 · 任一情形](条文补录001.lean#L14) |
| [铁岭市城市市容和环境卫生管理条例](原文/铁岭市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0) | 41 | [第 8 条 · 罚款区间](条文补录001.lean#L31) · [第 9 条 · 罚款区间](条文补录001.lean#L57) · [第 15 条 · 罚款区间](条文补录001.lean#L73) · [第 17 条 · 罚款区间](条文补录001.lean#L95) · [第 21 条 · 罚款区间](条文补录001.lean#L110) · [第 23 条 · 罚款区间](条文补录001.lean#L130) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L147) · [第 30 条 · 罚款区间](条文补录001.lean#L163) · [第 32 条 · 罚款区间](条文补录001.lean#L178) · [第 34 条 · 罚款区间](条文补录001.lean#L200) · [第 37 条 · 罚款区间](条文补录001.lean#L224) |
| [铁岭市城市机动车停车管理条例](原文/铁岭市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973) | 33 | [第 17 条 · 期限余量](数值规则.lean#L26) · [第 33 条 · 施行日](条文补录001.lean#L238) |
| [铁岭市新能源发展促进条例](原文/铁岭市新能源发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4) | 40 | [40](施行日期.lean#L1) |
| [铁岭市气象灾害防御条例](原文/铁岭市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a) | 31 | [第 31 条 · 施行日](条文补录001.lean#L251) |
| [铁岭市电动车管理条例](原文/铁岭市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683) | 31 | [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 31 条 · 施行日](条文补录001.lean#L530) |
| [铁岭市畜禽养殖污染防治条例](原文/铁岭市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd) | 18 | [第 15 条 · 罚款区间](数值规则.lean#L67) |
| [铁岭莲花湖国家湿地公园保护管理条例](原文/铁岭莲花湖国家湿地公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L81) |
| [铁岭市农村生活垃圾分类及资源化利用管理条例](原文/铁岭市农村生活垃圾分类及资源化利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5) | 20 | — |
| [铁岭市城乡规划条例](原文/铁岭市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806609c4813) | 待核 | — |
| [铁岭市文明行为促进条例](原文/铁岭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4) | 33 | — |
