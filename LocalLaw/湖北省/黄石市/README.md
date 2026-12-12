# 黄石市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **623 条**，0 件条数待核。已开始 15 件，含 56 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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
| [黄石市养犬管理条例](原文/黄石市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9) | 38 | [第 10 条 · 日数余量](条文补录001.lean#L169) · [第 11 条 · 日数余量](条文补录001.lean#L187) · [第 12 条 · 全部条件](条文补录001.lean#L202) · [第 13 条 · 全部条件](条文补录001.lean#L220) · [第 14 条 · 工作日数余量](条文补录001.lean#L239) · [第 15 条 · 日数余量](条文补录001.lean#L253) · [21](黄石市养犬管理条例.lean#L9) · [第 26 条 · 工作日数余量](条文补录001.lean#L268) · [第 31 条 · 罚款区间](条文补录001.lean#L281) · [第 34 条 · 罚款区间](条文补录001.lean#L295) · [第 38 条 · 施行日](条文补录001.lean#L309) |
| [黄石市人民代表大会及其常务委员会立法条例](原文/黄石市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384) | 65 | [第 26 条 · 日数余量](条文补录001.lean#L14) · [第 47 条 · 日数余量](条文补录001.lean#L27) · [第 51 条 · 日数余量](条文补录001.lean#L40) · [第 61 条 · 期限余量](数值规则.lean#L11) |
| [黄石市停车场建设管理条例](原文/黄石市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b) | 36 | [第 22 条 · 日数余量](条文补录001.lean#L53) · [第 24 条 · 任一情形](条文补录001.lean#L68) · [36](施行日期.lean#L1) |
| [黄石市公共交通条例](原文/黄石市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd) | 43 | [第 19 条 · 全部条件](条文补录001.lean#L85) · [第 35 条 · 期限余量](数值规则.lean#L24) · [第 38 条 · 罚款区间](条文补录001.lean#L104) · [第 39 条 · 罚款区间](条文补录001.lean#L117) · [第 40 条 · 罚款区间](条文补录001.lean#L130) · [第 41 条 · 罚款区间](条文补录001.lean#L143) · [第 43 条 · 施行日](条文补录001.lean#L156) |
| [黄石市商业网点规划建设管理条例](原文/黄石市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L38) · [第 29 条 · 罚款区间](条文补录001.lean#L322) · [第 31 条 · 施行日](条文补录001.lean#L336) |
| [黄石市城镇排水与污水处理条例](原文/黄石市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c) | 47 | [第 19 条 · 期限余量](数值规则.lean#L51) · [第 39 条 · 禁止行为](条文补录001.lean#L349) · [第 41 条 · 罚款区间](条文补录001.lean#L369) · [第 42 条 · 罚款区间](条文补录001.lean#L382) · [第 44 条 · 罚款区间](条文补录001.lean#L395) |
| [黄石市工业遗产保护条例](原文/黄石市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe) | 39 | [第 20 条 · 禁止行为](条文补录001.lean#L408) · [第 30 条 · 罚款区间](条文补录001.lean#L430) · [第 31 条 · 罚款区间](条文补录001.lean#L444) · [第 32 条 · 罚款区间](数值规则.lean#L65) |
| [黄石市市容和环境卫生管理条例](原文/黄石市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d) | 47 | [第 14 条 · 日数余量](条文补录001.lean#L459) · [第 42 条 · 罚款区间](数值规则.lean#L78) |
| [黄石市房屋安全管理条例](原文/黄石市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374) | 53 | [第 42 条 · 罚款区间](条文补录001.lean#L473) · [第 43 条 · 罚款区间](条文补录001.lean#L486) · [第 44 条 · 罚款区间](条文补录001.lean#L499) · [第 45 条 · 罚款区间](条文补录001.lean#L513) · [第 46 条 · 罚款区间](条文补录001.lean#L526) · [第 47 条 · 罚款区间](数值规则.lean#L100) · [第 49 条 · 罚款区间](条文补录001.lean#L539) |
| [黄石市文明行为促进条例](原文/黄石市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L113) · [第 40 条 · 罚款区间](条文补录001.lean#L552) |
| [黄石市既有住宅加装电梯条例](原文/黄石市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0) | 35 | [第 10 条 · 期限余量](数值规则.lean#L126) · [第 15 条 · 工作日数余量](条文补录001.lean#L566) · [第 35 条 · 施行日](条文补录001.lean#L580) |
| [黄石市海绵城市建设管理条例](原文/黄石市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L140) · [第 36 条 · 罚款区间](条文补录001.lean#L593) · [第 38 条 · 施行日](条文补录001.lean#L606) |
| [黄石市电动自行车管理条例](原文/黄石市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1) | 39 | [第 13 条 · 期限余量](数值规则.lean#L153) · [第 34 条 · 罚款区间](条文补录001.lean#L619) · [第 39 条 · 施行日](条文补录001.lean#L632) |
| [黄石市矿山生态修复条例](原文/黄石市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953) | 32 | [第 29 条 · 罚款区间](条文补录001.lean#L645) · [第 30 条 · 罚款区间](数值规则.lean#L167) |
| [黄石市饮用水水源地保护条例](原文/黄石市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L180) · [第 33 条 · 罚款区间](条文补录001.lean#L658) · [第 34 条 · 罚款区间](条文补录001.lean#L674) · [第 35 条 · 罚款区间](条文补录001.lean#L692) |
