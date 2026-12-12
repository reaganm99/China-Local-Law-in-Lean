# 鄂尔多斯市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **26 件**。其中 26 件合计 **1,180 条**，0 件条数待核。已开始 19 件，含 18 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [鄂尔多斯市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556)

按索引 2024-06-12 公布版本，2024-06-12 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](鄂尔多斯市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [鄂尔多斯市库布其沙漠毛乌素沙地治理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26)

索引公布日 2026-06-01。

> 第三十九条　本条例自2026年8月1日起施行。

[第 39 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [鄂尔多斯市人民代表大会及其常务委员会立法条例](原文/鄂尔多斯市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556) | 74 | [43](鄂尔多斯市人民代表大会及其常务委员会立法条例.lean#L13) |
| [鄂尔多斯市不可移动文物保护条例](原文/鄂尔多斯市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [鄂尔多斯市停车场建设管理条例](原文/鄂尔多斯市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333) | 41 | [第 23 条 · 期限余量](数值规则.lean#L26) |
| [鄂尔多斯市养犬管理条例](原文/鄂尔多斯市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df) | 44 | [第 20 条 · 期限余量](数值规则.lean#L40) |
| [鄂尔多斯市农村牧区人居环境治理条例](原文/鄂尔多斯市农村牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L53) |
| [鄂尔多斯市危险化学品安全管理条例](原文/鄂尔多斯市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81) | 59 | [第 55 条 · 罚款区间](数值规则.lean#L66) |
| [鄂尔多斯市城市园林绿化条例](原文/鄂尔多斯市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L79) |
| [鄂尔多斯市大气污染防治条例](原文/鄂尔多斯市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f) | 61 | [第 55 条 · 罚款区间](数值规则.lean#L92) |
| [鄂尔多斯市居民住宅区消防安全管理条例](原文/鄂尔多斯市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L105) |
| [鄂尔多斯市库布其沙漠毛乌素沙地治理条例](原文/鄂尔多斯市库布其沙漠毛乌素沙地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26) | 39 | [39](施行日期.lean#L1) |
| [鄂尔多斯市文明行为促进条例](原文/鄂尔多斯市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L121) |
| [鄂尔多斯市民营经济促进条例](原文/鄂尔多斯市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L138) |
| [鄂尔多斯市水资源管理条例](原文/鄂尔多斯市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f) | 53 | [第 51 条 · 罚款区间](数值规则.lean#L151) |
| [鄂尔多斯市生态环境保护条例](原文/鄂尔多斯市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa) | 59 | [第 55 条 · 罚款区间](数值规则.lean#L164) |
| [鄂尔多斯市电梯安全管理条例](原文/鄂尔多斯市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9) | 53 | [第 23 条 · 期限余量](数值规则.lean#L177) |
| [鄂尔多斯市绿色矿山建设管理条例](原文/鄂尔多斯市绿色矿山建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L190) |
| [鄂尔多斯市阿尔巴斯绒山羊保护条例](原文/鄂尔多斯市阿尔巴斯绒山羊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L203) |
| [鄂尔多斯市集中式饮用水水源保护条例](原文/鄂尔多斯市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L216) |
| [鄂尔多斯市黄河河道管理条例](原文/鄂尔多斯市黄河河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L229) |
| [鄂尔多斯市中小学校幼儿园规划建设条例](原文/鄂尔多斯市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3) | 30 | — |
| [鄂尔多斯市养老服务条例](原文/鄂尔多斯市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7) | 63 | — |
| [鄂尔多斯市天然气开发生态环境保护条例](原文/鄂尔多斯市天然气开发生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b) | 31 | — |
| [鄂尔多斯市平安建设条例](原文/鄂尔多斯市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877) | 48 | — |
| [鄂尔多斯市政务服务条例](原文/鄂尔多斯市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0) | 45 | — |
| [鄂尔多斯市智能网联汽车发展促进条例](原文/鄂尔多斯市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047) | 53 | — |
| [鄂尔多斯市海绵城市建设管理条例](原文/鄂尔多斯市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563) | 29 | — |
