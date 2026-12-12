# 宜昌市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **508 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宜昌市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e)

2022年10月28日通过，2022年11月25日湖北省人大常委会批准。

> 第十一条  本市依法实行犬只狂犬病强制免疫制度。养犬人应当在犬只出生满九十日起十五日内到农业农村部门确定的动物狂犬病免疫接种点接种狂犬病疫苗，并领取免疫证明。已经取得免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只接种疫苗。
> 农业农村部门应当合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息。
> 禁止饲养未经狂犬病免疫的犬只。

[第 11 条 · 第一款 · 查看 Lean 形式化](宜昌市养犬管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def renewalTimely (vaccinationTime expiryTime : Nat) : Prop :=
  vaccinationTime < expiryTime

theorem renewal_at_expiry_is_late (expiryTime : Nat) :
    ¬ renewalTimely expiryTime expiryTime := by
  simp [renewalTimely]

example : renewalTimely 99 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 100 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 101 100 := by unfold renewalTimely; decide
```

</details>

### [宜昌市城区滨江风貌管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8)

索引公布日 2025-10-17。

> 第四十五条　本条例自2026年3月1日起施行。

[第 45 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宜昌市养犬管理条例](原文/宜昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e) | 41 | [11](宜昌市养犬管理条例.lean#L15) |
| [宜昌市人民代表大会及其常务委员会立法条例](原文/宜昌市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38) | 57 | [第 42 条 · 期限余量](数值规则.lean#L11) |
| [宜昌市住宅小区物业管理条例](原文/宜昌市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10) | 56 | [第 13 条 · 期限余量](数值规则.lean#L24) |
| [宜昌市城区建筑物外立面管理条例](原文/宜昌市城区建筑物外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5) | 20 | [第 16 条 · 罚款区间](数值规则.lean#L37) |
| [宜昌市城区滨江风貌管理条例](原文/宜昌市城区滨江风貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8) | 45 | [45](施行日期.lean#L1) |
| [宜昌市城区重点绿地保护条例](原文/宜昌市城区重点绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596) | 21 | [第 16 条 · 罚款区间](数值规则.lean#L56) |
| [宜昌市扬尘污染防治条例](原文/宜昌市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L69) |
| [宜昌市文明行为促进条例](原文/宜昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L82) |
| [宜昌市沮漳河流域保护条例](原文/宜昌市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L95) |
| [宜昌市海绵城市建设管理条例](原文/宜昌市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L108) |
| [宜昌市电动自行车管理条例](原文/宜昌市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173) | 31 | [第 10 条 · 期限余量](数值规则.lean#L121) |
| [宜昌市非物质文化遗产保护条例](原文/宜昌市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L136) |
| [宜昌市黄柏河流域保护条例](原文/宜昌市黄柏河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L149) |
