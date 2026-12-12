# 泸州市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **661 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [泸州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d)

按索引 2025-04-04 公布版本，2025-04-04 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](泸州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [泸州市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38)

索引公布日 2026-10-09。

> 第四十五条　本条例自2026年12月3日起施行。

[第 45 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261203 day

theorem boundary : ¬ started 20261202 ∧ started 20261203 := by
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
| [泸州市人民代表大会及其常务委员会立法条例](原文/泸州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d) | 86 | [53](泸州市人民代表大会及其常务委员会立法条例.lean#L13) |
| [泸州市历史风貌建筑保护条例](原文/泸州市历史风貌建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8) | 60 | [第 31 条 · 期限余量](数值规则.lean#L11) |
| [泸州市城区农贸市场管理条例](原文/泸州市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L25) |
| [泸州市市容和环境卫生管理条例](原文/泸州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c) | 76 | [第 59 条 · 罚款区间](数值规则.lean#L38) |
| [泸州市文明行为促进条例](原文/泸州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L51) |
| [泸州市海绵城市建设管理条例](原文/泸州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L68) |
| [泸州市物业管理条例](原文/泸州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb) | 40 | [第 11 条 · 期限余量](数值规则.lean#L83) |
| [泸州市生活垃圾分类管理条例](原文/泸州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L97) |
| [泸州市白酒历史文化遗产保护和发展条例](原文/泸州市白酒历史文化遗产保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37) | 54 | [第 46 条 · 罚款区间](数值规则.lean#L110) |
| [泸州市红色资源保护传承条例](原文/泸州市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38) | 45 | [45](施行日期.lean#L1) |
| [泸州市违法建设治理条例](原文/泸州市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5) | 42 | [第 22 条 · 期限余量](数值规则.lean#L123) |
| [泸州市中心城区山体保护条例](原文/泸州市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d) | 42 | — |
| [泸州市加强基层社会治理网格化服务管理条例](原文/泸州市加强基层社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64) | 26 | — |
| [泸州市文化旅游发展促进条例](原文/泸州市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47) | 33 | — |
