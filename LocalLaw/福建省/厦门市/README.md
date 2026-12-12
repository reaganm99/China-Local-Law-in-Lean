# 厦门市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 22 件合计 **926 条**，0 件条数待核。已开始 19 件，含 18 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [厦门市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40)

按索引 2025-06-03 公布版本，2025-06-03 施行。

> 第四十二条　列入常务委员会会议议程的法规案，应当将法规草案在报纸或者网络上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](厦门市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [厦门市海洋生态环境保护规定](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1)

索引公布日 2026-10-09。

> 第三十八条　本规定自2026年11月1日起施行。2009年11月26日厦门市第十三届人民代表大会常务委员会第十九次会议通过，2010年3月26日福建省第十一届人民代表大会常务委员会第十四次会议批准；根据2016年2月26日厦门市第十四届人民代表大会常务委员会第三十三次会议《关于修改〈厦门市消防管理若干规定〉等三部法规的决定》第一次修正，2016年4月1日福建省第十二届人民代表大会常务委员会第二十二次会议批准；根据2018年6月29日厦门市第十五届人民代表大会常务委员会第十四次会议《关于修改〈厦门市海域使用管理规定〉等五部法规的决定》第二次修正，2018年9月30日福建省第十三届人民代表大会常务委员会第六次会议批准的《厦门市海洋环境保护若干规定》同时废止。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [厦门市人民代表大会及其常务委员会立法条例](原文/厦门市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40) | 72 | [42](厦门市人民代表大会及其常务委员会立法条例.lean#L13) |
| [厦门市人民代表大会代表建议、批评和意见办理办法](原文/厦门市人民代表大会代表建议、批评和意见办理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350) | 40 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [厦门市企业工资支付条例](原文/厦门市企业工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L25) |
| [厦门市农村集体财务审计条例](原文/厦门市农村集体财务审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80) | 29 | [第 17 条 · 期限余量](数值规则.lean#L40) |
| [厦门市华侨捐赠兴办公益事业管理条例](原文/厦门市华侨捐赠兴办公益事业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490) | 34 | [第 8 条 · 期限余量](数值规则.lean#L53) |
| [厦门市城乡规划条例](原文/厦门市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07) | 64 | [第 30 条 · 期限余量](数值规则.lean#L67) |
| [厦门市市容环境卫生管理条例](原文/厦门市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3) | 60 | [第 52 条 · 罚款区间](数值规则.lean#L80) |
| [厦门市无居民海岛保护与利用管理办法](原文/厦门市无居民海岛保护与利用管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L93) |
| [厦门市最低生活保障办法](原文/厦门市最低生活保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc) | 32 | [第 22 条 · 期限余量](数值规则.lean#L110) |
| [厦门市海上交通安全条例](原文/厦门市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6) | 61 | [第 56 条 · 罚款区间](数值规则.lean#L125) |
| [厦门市海域使用管理规定](原文/厦门市海域使用管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db) | 29 | [第 10 条 · 期限余量](数值规则.lean#L138) |
| [厦门市海洋生态环境保护规定](原文/厦门市海洋生态环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1) | 38 | [38](施行日期.lean#L1) |
| [厦门市物业管理若干规定](原文/厦门市物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61) | 53 | [第 22 条 · 期限余量](数值规则.lean#L154) |
| [厦门市生态环境保护条例](原文/厦门市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be) | 62 | [第 61 条 · 罚款区间](数值规则.lean#L167) |
| [厦门市砂、石、土资源管理规定](原文/厦门市砂、石、土资源管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e) | 25 | [第 16 条 · 罚款区间](数值规则.lean#L180) |
| [厦门市社会保障性住房管理条例](原文/厦门市社会保障性住房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f) | 53 | [第 41 条 · 罚款区间](数值规则.lean#L199) |
| [厦门市节约能源条例](原文/厦门市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L212) |
| [厦门市风景名胜资源保护管理条例](原文/厦门市风景名胜资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L225) |
| [厦门老字号保护发展办法](原文/厦门老字号保护发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L245) |
| [厦门市市政工程设施管理条例](原文/厦门市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc) | 58 | — |
| [厦门市归侨侨眷权益保障条例](原文/厦门市归侨侨眷权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5) | 29 | — |
| [厦门市教育督导条例](原文/厦门市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465) | 20 | — |
