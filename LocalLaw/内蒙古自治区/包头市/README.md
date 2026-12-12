# 包头市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **47 件**。其中 47 件合计 **1,927 条**，0 件条数待核。已开始 31 件，含 30 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [包头市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c)

按索引 2024-06-06 公布版本，2024-06-06 施行。

> 第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 地方性法规案在常务委员会第一次会议审议前，由市人民代表大会有关专门委员会或者常务委员会有关工作机构书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。在拟审议通过一个月前，由市人民代表大会法制委员会书面征求自治区人民代表大会常务委员会法制工作机构的意见。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](包头市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [包头市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b)

索引公布日 2026-09-20。

> 第三十八条　本条例自2026年11月1日起施行。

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
| [包头市人民代表大会及其常务委员会立法条例](原文/包头市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c) | 72 | [41](包头市人民代表大会及其常务委员会立法条例.lean#L13) |
| [包头市专业技术人员继续教育条例](原文/包头市专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce) | 21 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [包头市专利促进与保护条例](原文/包头市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304) | 39 | [第 26 条 · 期限余量](数值规则.lean#L24) |
| [包头市五当召保护管理条例](原文/包头市五当召保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L37) |
| [包头市人力资源市场管理条例](原文/包头市人力资源市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L50) |
| [包头市供水条例](原文/包头市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf) | 70 | [第 64 条 · 罚款区间](数值规则.lean#L63) |
| [包头市供热条例](原文/包头市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L76) |
| [包头市养犬管理条例](原文/包头市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f) | 32 | [第 13 条 · 期限余量](数值规则.lean#L89) |
| [包头市再生水管理条例](原文/包头市再生水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L102) |
| [包头市劳动者工资保障条例](原文/包头市劳动者工资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f) | 46 | [第 13 条 · 期限余量](数值规则.lean#L115) |
| [包头市商业网点规划建设管理条例](原文/包头市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L129) |
| [包头市地名管理条例](原文/包头市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff) | 29 | [第 24 条 · 期限余量](数值规则.lean#L142) |
| [包头市城乡规划条例](原文/包头市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f) | 85 | [第 57 条 · 期限余量](数值规则.lean#L156) |
| [包头市城市公共汽车客运条例](原文/包头市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb) | 56 | [第 49 条 · 罚款区间](数值规则.lean#L170) |
| [包头市城市房地产开发经营管理条例](原文/包头市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513) | 45 | [第 8 条 · 期限余量](数值规则.lean#L183) |
| [包头市城市绿化条例](原文/包头市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100) | 45 | [第 37 条 · 罚款区间](数值规则.lean#L196) |
| [包头市妇女权益保障条例](原文/包头市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626) | 59 | [第 49 条 · 期限余量](数值规则.lean#L209) |
| [包头市市政设施管理条例](原文/包头市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f) | 70 | [第 50 条 · 期限余量](数值规则.lean#L222) |
| [包头市建筑垃圾管理条例](原文/包头市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L235) |
| [包头市未成年人保护条例](原文/包头市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617) | 60 | [第 56 条 · 期限余量](数值规则.lean#L248) |
| [包头市气象灾害防御条例](原文/包头市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b) | 38 | [38](施行日期.lean#L1) |
| [包头市水土保持条例](原文/包头市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9) | 37 | [第 17 条 · 期限余量](数值规则.lean#L261) |
| [包头市水资源管理条例](原文/包头市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L274) |
| [包头市河道管理条例](原文/包头市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L287) |
| [包头市治理货物运输超限超载条例](原文/包头市治理货物运输超限超载条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350) | 38 | [第 26 条 · 期限余量](数值规则.lean#L300) |
| [包头市湿地保护条例](原文/包头市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170) | 34 | [第 28 条 · 罚款区间](数值规则.lean#L315) |
| [包头市燃气管理条例](原文/包头市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6) | 54 | [第 15 条 · 期限余量](数值规则.lean#L328) |
| [包头市爱国卫生工作条例](原文/包头市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475) | 37 | [第 25 条 · 期限余量](数值规则.lean#L342) |
| [包头市物业管理条例](原文/包头市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad) | 38 | [第 32 条 · 期限余量](数值规则.lean#L357) |
| [包头市赛汗塔拉城中草原保护条例](原文/包头市赛汗塔拉城中草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L371) |
| [包头市饮用水水源保护条例](原文/包头市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4) | 30 | [第 27 条 · 期限余量](数值规则.lean#L384) |
| [包头市义务植树条例](原文/包头市义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12) | 23 | — |
| [包头市人民代表大会议事规则](原文/包头市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9) | 82 | — |
| [包头市优化营商环境条例](原文/包头市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b) | 56 | — |
| [包头市南海子湿地自然保护区条例](原文/包头市南海子湿地自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc) | 23 | — |
| [包头市城市更新条例](原文/包头市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d) | 56 | — |
| [包头市城镇开发边界管理条例](原文/包头市城镇开发边界管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4) | 19 | — |
| [包头市大气污染防治条例](原文/包头市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df) | 44 | — |
| [包头市实施《内蒙古自治区文明行为促进条例》办法](原文/包头市实施《内蒙古自治区文明行为促进条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af) | 27 | — |
| [包头市志愿服务条例](原文/包头市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6) | 40 | — |
| [包头市残疾人保障条例](原文/包头市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704) | 30 | — |
| [包头市永久基本农田保护条例](原文/包头市永久基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097) | 25 | — |
| [包头市禁牧休牧条例](原文/包头市禁牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1) | 19 | — |
| [包头市科学技术普及条例](原文/包头市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61) | 31 | — |
| [包头市稀土高新技术产业开发区条例](原文/包头市稀土高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a) | 29 | — |
| [包头市老年人权益保障条例](原文/包头市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360) | 52 | — |
| [包头市长城保护条例](原文/包头市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245) | 28 | — |
