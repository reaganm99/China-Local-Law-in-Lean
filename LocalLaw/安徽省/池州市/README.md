# 池州市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **619 条**，0 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [池州市古建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459)

国家库镜像公布日 2021-10-20，施行日 2022-01-01。

> 第二十四条　古建筑应当原址保护。禁止任何单位或者个人擅自迁移、拆除古建筑。
> 古建筑确需迁移保护或者拆除的，由所有权人提出申请，文化旅游主管部门提出迁移或者拆除方案，经县、区人民政府审核后，报市人民政府批准。
> 经批准实施迁移保护的古建筑，实施单位应当做好测绘、文字、影像等建档工作。

[第 24 条 · 第三款 · 查看 Lean 形式化](池州市古建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 两个事实分别表示迁移保护经批准和迁移保护已实施。
def recordsRequired (approved relocatedForProtection : Bool) : Prop :=
  approved = true ∧ relocatedForProtection = true

def listedRecordsComplete (survey written images : Bool) : Prop :=
  survey = true ∧ written = true ∧ images = true

theorem approvedRelocationRequiresRecords {survey written images : Bool} :
    (recordsRequired true true → listedRecordsComplete survey written images) ↔
      (survey = true ∧ written = true ∧ images = true) := by
  simp [recordsRequired, listedRecordsComplete]

example : recordsRequired true true := by unfold recordsRequired; decide
example : ¬ recordsRequired true false := by unfold recordsRequired; decide
example : listedRecordsComplete true true true := by unfold listedRecordsComplete; decide
example : ¬ listedRecordsComplete true true false := by unfold listedRecordsComplete; decide
```

</details>

### [池州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024)

索引公布日 2026-04-10。

> 第三十九条　本条例自2026年6月1日起施行。

[第 39 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [池州市古建筑保护条例](原文/池州市古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459) | 41 | [24](池州市古建筑保护条例.lean#L11) |
| [池州市人民代表大会及其常务委员会立法程序规定](原文/池州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4) | 28 | [第 21 条 · 期限余量](数值规则.lean#L11) |
| [池州市优化营商环境条例](原文/池州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987) | 30 | [第 6 条 · 期限余量](数值规则.lean#L24) |
| [池州市住宅小区物业管理条例](原文/池州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff) | 57 | [第 12 条 · 期限余量](数值规则.lean#L38) |
| [池州市住宅电梯安全管理条例](原文/池州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L52) |
| [池州市养犬管理条例](原文/池州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1) | 45 | [第 28 条 · 期限余量](数值规则.lean#L65) |
| [池州市农村供水条例](原文/池州市农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957) | 28 | [第 22 条 · 罚款区间](数值规则.lean#L80) |
| [池州市农村村民住房建设管理条例](原文/池州市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf) | 42 | [第 27 条 · 期限余量](数值规则.lean#L93) |
| [池州市城市管理条例](原文/池州市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19) | 64 | [第 60 条 · 罚款区间](数值规则.lean#L106) |
| [池州市居家养老服务条例](原文/池州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024) | 39 | [39](施行日期.lean#L1) |
| [池州市文明行为促进条例](原文/池州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L119) |
| [池州市旅游垃圾管理办法](原文/池州市旅游垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L132) |
| [池州市松材线虫病防治条例](原文/池州市松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L146) |
| [池州市河道采砂管理条例](原文/池州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L159) |
| [池州市海绵城市建设和管理条例](原文/池州市海绵城市建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L172) |
| [池州市燃放经营烟花爆竹管理条例](原文/池州市燃放经营烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369) | 22 | [第 19 条 · 罚款区间](数值规则.lean#L185) |
| [池州市九华黄精产业发展条例](原文/池州市九华黄精产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8) | 23 | — |
| [池州市爱国卫生条例](原文/池州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167) | 24 | — |
