# 荆州市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **451 条**，0 件条数待核。已开始 11 件，含 44 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [荆州市中心城区机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614)

2021年10月27日荆州市人大常委会通过，2021年11月26日湖北省人大常委会批准，2022年1月1日公布，2022年3月1日施行。

> 第二十五条　有下列情形之一的，应当免收机动车停车服务费：
> （一）停车时间不足三十分钟的车辆；
> （二）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
> （三）在市人民政府批准的免费时段和场所停放的车辆；
> （四）根据有关法律、法规规定，应当免收停车服务费的车辆。

[第 25 条 · 全条 · 查看 Lean 形式化](荆州市中心城区机动车停车条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«荆州市».«机动车停车»

/- 假定停车位于中心城区且属于本条例适用范围。时长按秒比较，
   避免将不足三十分钟与恰满三十分钟混同。其余免收事由由事实输入给出。 -/
def mustWaiveFee (durationSeconds : Nat) (qualifyingVehicleOnDuty
    governmentApprovedFreeTimeAndPlace otherwiseExemptByLaw : Bool) : Bool :=
  decide (durationSeconds < 30 * 60) || qualifyingVehicleOnDuty ||
    governmentApprovedFreeTimeAndPlace || otherwiseExemptByLaw

theorem exemptionWithoutOtherGrounds (durationSeconds : Nat) :
    mustWaiveFee durationSeconds false false false = true ↔
      durationSeconds < 30 * 60 := by
  simp [mustWaiveFee]

example : mustWaiveFee 1799 false false false = true := by decide
example : mustWaiveFee 1800 false false false = false := by decide
example : mustWaiveFee 1800 true false false = true := by decide
```

</details>

### [荆州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216)

索引公布日 2022-12-20。

> 第三十六条　本条例自2023年3月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230301 day

theorem boundary : ¬ started 20230228 ∧ started 20230301 := by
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
| [荆州市中心城区机动车停车条例](原文/荆州市中心城区机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614) | 41 | [25](荆州市中心城区机动车停车条例.lean#L9) · [第 33 条 · 罚款区间](条文补录001.lean#L47) · [第 34 条 · 罚款区间](条文补录001.lean#L60) · [第 35 条 · 罚款区间](条文补录001.lean#L73) · [第 36 条 · 罚款区间](条文补录001.lean#L86) · [第 38 条 · 罚款区间](条文补录001.lean#L102) · [第 41 条 · 施行日](条文补录001.lean#L119) |
| [荆州古城保护条例](原文/荆州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d) | 39 | [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 36 条 · 罚款区间](条文补录001.lean#L33) · [第 37 条 · 罚款区间](数值规则.lean#L11) |
| [荆州市人民代表大会及其常务委员会立法条例](原文/荆州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2) | 66 | [第 28 条 · 日数余量](条文补录001.lean#L132) · [第 48 条 · 日数余量](条文补录001.lean#L145) · [第 52 条 · 日数余量](条文补录001.lean#L158) · [第 58 条 · 日数余量](条文补录001.lean#L171) · [第 62 条 · 期限余量](数值规则.lean#L24) |
| [荆州市养犬管理条例](原文/荆州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378) | 35 | [第 10 条 · 日数余量](条文补录001.lean#L186) · [第 11 条 · 日数余量](条文补录001.lean#L199) · [第 12 条 · 日数余量](条文补录001.lean#L214) · [第 14 条 · 期限余量](数值规则.lean#L37) · [第 16 条 · 工作日数余量](条文补录001.lean#L232) · [第 24 条 · 日数余量](条文补录001.lean#L247) · [第 29 条 · 罚款区间](条文补录001.lean#L261) · [第 30 条 · 罚款区间](条文补录001.lean#L282) · [第 31 条 · 罚款区间](条文补录001.lean#L295) |
| [荆州市扬尘污染防治条例](原文/荆州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c) | 33 | [第 29 条 · 罚款区间](条文补录001.lean#L308) · [第 30 条 · 罚款区间](条文补录001.lean#L325) · [第 31 条 · 罚款区间](数值规则.lean#L50) |
| [荆州市文明行为促进条例](原文/荆州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540) | 42 | [第 37 条 · 任一情形](条文补录001.lean#L338) · [第 38 条 · 任一情形](条文补录001.lean#L356) |
| [荆州市沮漳河流域保护条例](原文/荆州市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350) | 53 | [第 49 条 · 罚款区间](条文补录001.lean#L374) · [第 50 条 · 罚款区间](数值规则.lean#L63) · [第 51 条 · 罚款区间](条文补录001.lean#L387) |
| [荆州市湘鄂西苏区革命遗存保护条例](原文/荆州市湘鄂西苏区革命遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048) | 36 | [第 13 条 · 期限余量](数值规则.lean#L76) · [第 18 条 · 禁止行为](条文补录001.lean#L400) · [第 31 条 · 罚款区间](条文补录001.lean#L418) · [第 32 条 · 罚款区间](条文补录001.lean#L431) · [第 33 条 · 罚款区间](条文补录001.lean#L444) · [第 36 条 · 施行日](条文补录001.lean#L460) |
| [荆州市电动自行车管理条例](原文/荆州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216) | 36 | [第 15 条 · 日数余量](条文补录001.lean#L473) · [第 30 条 · 罚款区间](条文补录001.lean#L487) · [36](施行日期.lean#L1) |
| [荆州市长湖保护条例](原文/荆州市长湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557) | 46 | [第 29 条 · 禁止行为](条文补录001.lean#L500) · [第 43 条 · 罚款区间](数值规则.lean#L91) · [第 44 条 · 罚款区间](条文补录001.lean#L519) |
| [荆州市餐饮服务业油烟污染防治条例](原文/荆州市餐饮服务业油烟污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346) | 24 | [第 19 条 · 罚款区间](条文补录001.lean#L534) · [第 20 条 · 罚款区间](数值规则.lean#L106) · [第 21 条 · 罚款区间](条文补录001.lean#L547) |
