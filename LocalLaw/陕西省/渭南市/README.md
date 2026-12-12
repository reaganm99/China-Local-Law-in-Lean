# 渭南市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **576 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [渭南市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3)

按索引 2024-03-27 公布版本，2024-03-27 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](渭南市地方立法条例.lean#L13)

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

### [渭南市魏长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659)

索引公布日 2026-09-30。

> 第二十八条　本条例自2026年12月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [渭南市地方立法条例](原文/渭南市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3) | 77 | [32](渭南市地方立法条例.lean#L13) |
| [渭南市传统村落保护条例](原文/渭南市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b) | 39 | [第 14 条 · 期限余量](数值规则.lean#L11) |
| [渭南市北部山区生态环境保护条例](原文/渭南市北部山区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9) | 64 | [第 59 条 · 罚款区间](数值规则.lean#L24) |
| [渭南市城市市容和环境卫生条例](原文/渭南市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559) | 44 | [第 24 条 · 罚款区间](数值规则.lean#L37) |
| [渭南市城镇居民二次供水条例](原文/渭南市城镇居民二次供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L50) |
| [渭南市大气污染防治条例](原文/渭南市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L63) |
| [渭南市大荔沙苑保护条例](原文/渭南市大荔沙苑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L76) |
| [渭南市建筑工地扬尘污染防治条例](原文/渭南市建筑工地扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce) | 21 | [第 17 条 · 罚款区间](数值规则.lean#L89) |
| [渭南市韩城古城保护条例](原文/渭南市韩城古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24) | 53 | [第 15 条 · 期限余量](数值规则.lean#L102) |
| [渭南市魏长城保护条例](原文/渭南市魏长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659) | 28 | [28](施行日期.lean#L1) |
| [渭南市全民健身促进条例](原文/渭南市全民健身促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4) | 30 | — |
| [渭南市城海绵城市建设管理条例](原文/渭南市城海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f) | 31 | — |
| [渭南市湿地保护条例](原文/渭南市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554) | 32 | — |
| [渭南市潼关肉夹馍产业发展条例](原文/渭南市潼关肉夹馍产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc) | 36 | — |
| [渭南市饮用水水源地保护条例](原文/渭南市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5) | 21 | — |
