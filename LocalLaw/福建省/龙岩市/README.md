# 龙岩市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 20 件合计 **846 条**，2 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [龙岩市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案在常务委员会门户网站或者本市范围内发行的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](龙岩市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [龙岩市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e)

索引公布日 2025-10-10。

> 第四十七条　本条例自2025年12月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [龙岩市人民代表大会及其常务委员会立法条例](原文/龙岩市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c) | 72 | [39](龙岩市人民代表大会及其常务委员会立法条例.lean#L13) |
| [龙岩市农村人居环境治理条例](原文/龙岩市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc) | 59 | [第 56 条 · 罚款区间](数值规则.lean#L11) |
| [龙岩市城市绿化条例](原文/龙岩市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e) | 49 | [第 39 条 · 罚款区间](数值规则.lean#L24) |
| [龙岩市奇和洞遗址保护条例](原文/龙岩市奇和洞遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L37) |
| [龙岩市客家文化保护条例](原文/龙岩市客家文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L50) |
| [龙岩市户外广告和招牌管理条例](原文/龙岩市户外广告和招牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51) | 37 | [第 16 条 · 期限余量](数值规则.lean#L63) |
| [龙岩市文明行为促进条例](原文/龙岩市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1) | 50 | [第 43 条 · 罚款区间](数值规则.lean#L78) |
| [龙岩市暴雨灾害预警与响应条例](原文/龙岩市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e) | 47 | [47](施行日期.lean#L1) |
| [龙岩市汀江保护条例](原文/龙岩市汀江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06) | 55 | [第 49 条 · 罚款区间](数值规则.lean#L92) |
| [龙岩市烟花爆竹燃放管理条例](原文/龙岩市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L106) |
| [龙岩市电动自行车管理条例](原文/龙岩市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859) | 37 | [第 15 条 · 期限余量](数值规则.lean#L119) |
| [龙岩市红色文化遗存保护条例](原文/龙岩市红色文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L133) |
| [龙岩市长汀历史文化名城保护条例](原文/龙岩市长汀历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077) | 48 | [第 15 条 · 期限余量](数值规则.lean#L146) |
| [龙岩市长汀水土流失区生态文明建设促进条例](原文/龙岩市长汀水土流失区生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L159) |
| [龙岩市饮用水水源保护条例](原文/龙岩市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L172) |
| [龙岩市中小学校幼儿园规划建设条例](原文/龙岩市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c) | 35 | — |
| [龙岩市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/龙岩市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e102f4544e2) | 待核 | — |
| [龙岩市公筷公勺使用规定](原文/龙岩市公筷公勺使用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b425db31203b9) | 待核 | — |
| [龙岩市实施林长制条例](原文/龙岩市实施林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb) | 26 | — |
| [龙岩市实施河长制条例](原文/龙岩市实施河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03) | 32 | — |
| [龙岩市扬尘污染防治条例](原文/龙岩市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff) | 37 | — |
| [龙岩市海绵城市条例](原文/龙岩市海绵城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9) | 34 | — |
