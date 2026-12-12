# 铜陵市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **501 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [铜陵市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449)

国家库镜像公布日 2021-10-25，施行日 2021-10-25。

> 第二十条　维护保养单位应当遵守下列规定:
> （一）应当建立区域住宅电梯救援网络，实现快速专业救援；
> （二）维护保养现场作业人员应当至少有一人具有相应资格；
> （三）对住宅电梯应当至少每十五日进行一次清洁、润滑、调整和检查，建立每部住宅电梯的维护保养记录，维护保养记录应当经住宅电梯使用单位安全管理人员签字确认，并归入电梯技术档案，档案至少保存四年；
> （四）发现事故隐患的应当及时采取措施予以消除，难以消除的，应当及时书面通知住宅电梯使用单位暂停使用电梯；发现严重事故隐患的应当同时向特种设备安全监督管理部门报告；
> （五）不得转包、分包或者变相转包、分包维护保养业务；
> （六）接到乘客被困电梯报告后，电梯维护保养单位的作业人员应当迅速赶赴现场实施救援，城市建成区和枞阳县枞阳镇范围内抵达时间不得超过三十分钟；
> （七）法律、法规、安全技术规范的其他规定。

[第 20 条 · 维护保养人员到场时限 · 查看 Lean 形式化](铜陵市住宅电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def namedArea (builtUp zongyangTown : Bool) : Bool := builtUp || zongyangTown
example : namedArea false true = true ∧ namedArea false false = false := by decide
```

</details>

### [铜陵市机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315)

索引公布日 2026-04-14。

> 第二十九条　本条例自2026年8月15日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [铜陵市住宅电梯安全管理条例](原文/铜陵市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449) | 38 | [20](铜陵市住宅电梯安全管理条例.lean#L13) |
| [铜陵市人民代表大会及其常务委员会立法程序规定](原文/铜陵市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f) | 32 | [第 24 条 · 期限余量](数值规则.lean#L11) |
| [铜陵市养犬管理条例](原文/铜陵市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L24) |
| [铜陵市城市公共汽车客运管理规定](原文/铜陵市城市公共汽车客运管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3) | 26 | [第 23 条 · 期限余量](数值规则.lean#L37) |
| [铜陵市城市生活污水排放管理条例](原文/铜陵市城市生活污水排放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436) | 29 | [第 23 条 · 罚款区间](数值规则.lean#L51) |
| [铜陵市城市绿化条例](原文/铜陵市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L64) |
| [铜陵市工业遗产保护与利用条例](原文/铜陵市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba) | 36 | [第 31 条 · 罚款区间](数值规则.lean#L87) |
| [铜陵市扬尘污染防治管理办法](原文/铜陵市扬尘污染防治管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L100) |
| [铜陵市文明行为促进条例](原文/铜陵市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L113) |
| [铜陵市既有多层住宅加装电梯条例](原文/铜陵市既有多层住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L126) |
| [铜陵市机动车和非道路移动机械排气污染防治条例](原文/铜陵市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315) | 29 | [29](施行日期.lean#L1) |
| [铜陵市燃放经营烟花爆竹管理规定](原文/铜陵市燃放经营烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d) | 18 | [第 14 条 · 罚款区间](数值规则.lean#L139) |
| [铜陵市生活垃圾分类管理条例](原文/铜陵市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L152) |
| [铜陵市餐厨垃圾管理条例](原文/铜陵市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L165) |
| [铜陵市优化营商环境条例](原文/铜陵市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0) | 25 | — |
| [铜陵市非物质文化遗产保护条例](原文/铜陵市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5) | 23 | — |
