# 宁德市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 15 件合计 **513 条**，3 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宁德市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd)

按索引 2025-03-28 公布版本，2025-03-28 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在宁德人大网或者闽东日报上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](宁德市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [宁德市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54)

索引公布日 2026-09-29。

> 第三十七条　本条例自2026年12月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宁德市人民代表大会及其常务委员会立法条例](原文/宁德市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd) | 57 | [34](宁德市人民代表大会及其常务委员会立法条例.lean#L13) |
| [宁德市三都澳海域环境保护条例](原文/宁德市三都澳海域环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L11) |
| [宁德市公筷公勺使用规定](原文/宁德市公筷公勺使用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a) | 6 | [第 5 条 · 罚款区间](数值规则.lean#L24) |
| [宁德市噪声污染防治条例](原文/宁德市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54) | 37 | [37](施行日期.lean#L1) |
| [宁德市城市停车场建设管理条例](原文/宁德市城市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a) | 40 | [第 34 条 · 罚款区间](数值规则.lean#L37) |
| [宁德市城市市容和环境卫生管理条例](原文/宁德市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9) | 59 | [第 44 条 · 罚款区间](数值规则.lean#L53) |
| [宁德市幼儿园规划建设条例](原文/宁德市幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L66) |
| [宁德市户外广告和招牌设置管理条例](原文/宁德市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029) | 41 | [第 20 条 · 期限余量](数值规则.lean#L80) |
| [宁德市木拱廊桥保护管理条例](原文/宁德市木拱廊桥保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L99) |
| [宁德市电动自行车管理条例](原文/宁德市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L117) |
| [宁德市红色文化遗存保护条例](原文/宁德市红色文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L130) |
| [宁德市霍童溪流域保护条例](原文/宁德市霍童溪流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L143) |
| [宁德市饮用水水源地保护条例](原文/宁德市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L156) |
| [宁德市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/宁德市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e1853c04528) | 待核 | — |
| [宁德市城市内河管理条例](原文/宁德市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19bad38554f31) | 待核 | — |
| [宁德市扬尘污染防治条例](原文/宁德市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bac582c0cc7) | 待核 | — |
| [宁德市畲族文化保护条例](原文/宁德市畲族文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c) | 28 | — |
| [宁德市矛盾纠纷多元化解条例](原文/宁德市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47) | 29 | — |
