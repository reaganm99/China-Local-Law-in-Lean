# 黄石市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **623 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [黄石市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9)

2022年10月26日黄石市人大常委会通过，2022年11月25日湖北省人大常委会批准，2022年12月28日公布，2023年3月1日施行。

> 第二十一条　携犬出户，应当遵守下列规定：
> （一）由完全民事行为能力人牵领，为犬只佩戴犬只识别牌，束长度不超过1.5米的犬链（绳）；遇到行人、车辆，提前收紧犬链（绳），主动避让；

[第 21 条 · 第一款第（一）项（节选） · 查看 Lean 形式化](黄石市养犬管理条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«黄石市».«养犬管理»

/- 假定属于条例适用范围的一般携犬出户。以毫米表示犬链（绳）长度，
   输入为实际使用的犬链（绳）。本模型只检验第二十一条第一款第（一）项。 -/
def meetsFirstItem (lengthMillimeters : Nat)
    (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) : Bool :=
  handlerHasFullCivilCapacity && wearingTag && decide (lengthMillimeters ≤ 1500) &&
    meetsEncounterDuties

/- meetsEncounterDuties 表示未遇行人、车辆，或已提前收紧犬链（绳）并主动避让。 -/
theorem leashAtLimit (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) :
    meetsFirstItem 1500 handlerHasFullCivilCapacity wearingTag meetsEncounterDuties =
      (handlerHasFullCivilCapacity && wearingTag && meetsEncounterDuties) := by
  simp [meetsFirstItem]

example : meetsFirstItem 1501 true true true = false := by decide
example : meetsFirstItem 1500 true true true = true := by decide
example : meetsFirstItem 1500 true true false = false := by decide
```

</details>

### [黄石市停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b)

索引公布日 2026-08-18。

> 第三十六条　本条例自2026年11月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [黄石市养犬管理条例](原文/黄石市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9) | 38 | [21](黄石市养犬管理条例.lean#L9) |
| [黄石市停车场建设管理条例](原文/黄石市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b) | 36 | [36](施行日期.lean#L1) |
| [黄石市人民代表大会及其常务委员会立法条例](原文/黄石市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384) | 65 | — |
| [黄石市公共交通条例](原文/黄石市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd) | 43 | — |
| [黄石市商业网点规划建设管理条例](原文/黄石市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c) | 31 | — |
| [黄石市城镇排水与污水处理条例](原文/黄石市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c) | 47 | — |
| [黄石市工业遗产保护条例](原文/黄石市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe) | 39 | — |
| [黄石市市容和环境卫生管理条例](原文/黄石市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d) | 47 | — |
| [黄石市房屋安全管理条例](原文/黄石市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374) | 53 | — |
| [黄石市文明行为促进条例](原文/黄石市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f) | 43 | — |
| [黄石市既有住宅加装电梯条例](原文/黄石市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0) | 35 | — |
| [黄石市海绵城市建设管理条例](原文/黄石市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f) | 38 | — |
| [黄石市电动自行车管理条例](原文/黄石市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1) | 39 | — |
| [黄石市矿山生态修复条例](原文/黄石市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953) | 32 | — |
| [黄石市饮用水水源地保护条例](原文/黄石市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12) | 37 | — |
