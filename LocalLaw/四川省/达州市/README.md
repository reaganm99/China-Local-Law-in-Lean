# 达州市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **616 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [达州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79)

按索引 2025-04-03 公布版本，2025-04-03 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](达州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [达州市违法建设治理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7)

索引公布日 2026-09-29。

> 第四十条　本条例自2026年12月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [达州市人民代表大会及其常务委员会立法条例](原文/达州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79) | 68 | [50](达州市人民代表大会及其常务委员会立法条例.lean#L13) |
| [达州市优化营商环境条例](原文/达州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce) | 35 | [第 7 条 · 期限余量](数值规则.lean#L11) |
| [达州市传统村落保护与利用条例](原文/达州市传统村落保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f) | 40 | [第 20 条 · 期限余量](数值规则.lean#L24) |
| [达州市农贸市场管理条例](原文/达州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L37) |
| [达州市城区机动车停车场管理条例](原文/达州市城区机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d) | 40 | [第 26 条 · 期限余量](数值规则.lean#L50) |
| [达州市城市公共汽车客运条例](原文/达州市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112) | 49 | [第 44 条 · 罚款区间](数值规则.lean#L73) |
| [达州市巴遗址遗迹保护条例](原文/达州市巴遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L86) |
| [达州市市容和环境卫生管理条例](原文/达州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681) | 62 | [第 60 条 · 罚款区间](数值规则.lean#L102) |
| [达州市物业管理条例](原文/达州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L115) |
| [达州市红色文化遗存保护利用条例](原文/达州市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L128) |
| [达州市莲花湖湿地保护条例](原文/达州市莲花湖湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L145) |
| [达州市违法建设治理条例](原文/达州市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7) | 40 | [40](施行日期.lean#L1) |
| [达州市野生药用植物保护与利用条例](原文/达州市野生药用植物保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L158) |
| [达州市集中式饮用水水源保护管理条例](原文/达州市集中式饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L171) |
| [达州市文明行为促进条例](原文/达州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1) | 38 | — |
