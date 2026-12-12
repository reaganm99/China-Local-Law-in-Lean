# 南平市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 15 件合计 **566 条**，1 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [南平市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439)

按索引 2024-12-01 公布版本，2024-12-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在常务委员会门户网站或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](南平市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [南平市廊桥保护管理办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde)

索引公布日 2026-05-27。

> 第二十四条　本办法自2026年10月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [南平市人民代表大会及其常务委员会立法条例](原文/南平市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439) | 70 | [38](南平市人民代表大会及其常务委员会立法条例.lean#L13) |
| [南平市停车场建设和管理办法](原文/南平市停车场建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398) | 41 | [第 24 条 · 期限余量](数值规则.lean#L11) |
| [南平市城市绿地管理办法](原文/南平市城市绿地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L26) |
| [南平市城市防洪排涝管理办法](原文/南平市城市防洪排涝管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L39) |
| [南平市市容和环境卫生管理办法](原文/南平市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L52) |
| [南平市廊桥保护管理办法](原文/南平市廊桥保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde) | 24 | [24](施行日期.lean#L1) |
| [南平市建瓯历史文化名城保护条例](原文/南平市建瓯历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0) | 48 | [第 14 条 · 期限余量](数值规则.lean#L65) |
| [南平市户外广告设施和招牌设置管理办法](原文/南平市户外广告设施和招牌设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1) | 38 | [第 18 条 · 期限余量](数值规则.lean#L80) |
| [南平市文明行为促进条例](原文/南平市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L100) |
| [南平市朱子文化遗存保护条例](原文/南平市朱子文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc) | 37 | [第 13 条 · 期限余量](数值规则.lean#L113) |
| [南平市河岸生态地保护规定](原文/南平市河岸生态地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7) | 20 | [第 18 条 · 罚款区间](数值规则.lean#L127) |
| [南平市革命旧址保护利用条例](原文/南平市革命旧址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L140) |
| [南平市饮用水水源保护办法](原文/南平市饮用水水源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L153) |
| [南平市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/南平市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e09fd3c448d) | 待核 | — |
| [南平市促进科技特派员工作条例](原文/南平市促进科技特派员工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03) | 38 | — |
| [南平市海绵城市建设管理条例](原文/南平市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2) | 34 | — |
