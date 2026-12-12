# 石嘴山市地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 13 件合计 **467 条**，1 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [石嘴山市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf)

按索引 2025-06-03 公布版本，2025-06-03 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后向社会公布法规草案及其起草、修改的说明等，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](石嘴山市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [石嘴山市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b)

索引公布日 2026-08-04。

> 第十一条　本条例自2026年11月1日起施行。

[第 11 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [石嘴山市人民代表大会及其常务委员会立法程序规定](原文/石嘴山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf) | 58 | [34](石嘴山市人民代表大会及其常务委员会立法程序规定.lean#L13) |
| [石嘴山市停车管理条例](原文/石嘴山市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L11) |
| [石嘴山市养犬管理条例](原文/石嘴山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L24) |
| [石嘴山市城市公园管理条例](原文/石嘴山市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L39) |
| [石嘴山市城市餐厨垃圾管理条例](原文/石嘴山市城市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L52) |
| [石嘴山市工业企业大气污染防治条例](原文/石嘴山市工业企业大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L70) |
| [石嘴山市工业固体废物污染环境防治条例](原文/石嘴山市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L84) |
| [石嘴山市工业遗产保护与利用条例](原文/石嘴山市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L97) |
| [石嘴山市市容和环境卫生管理条例](原文/石嘴山市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059) | 53 | [第 48 条 · 罚款区间](数值规则.lean#L110) |
| [石嘴山市文明祭祀条例](原文/石嘴山市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b) | 11 | [11](施行日期.lean#L1) |
| [石嘴山市湿地保护条例](原文/石嘴山市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L123) |
| [石嘴山市物业管理条例](原文/石嘴山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827) | 62 | [第 25 条 · 期限余量](数值规则.lean#L138) |
| [石嘴山市饮用水水源保护条例](原文/石嘴山市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e) | 36 | [第 31 条 · 罚款区间](数值规则.lean#L152) |
| [石嘴山市文明行为促进条例](原文/石嘴山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d221556462) | 待核 | — |
