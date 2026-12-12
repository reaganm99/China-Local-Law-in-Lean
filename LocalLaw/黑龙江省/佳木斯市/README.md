# 佳木斯市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **407 条**，0 件条数待核。已开始 8 件，含 8 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [佳木斯市城市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73)

国家库镜像公布日 2024-11-06，施行日 2025-01-01。

> 第十九条　道路停车泊位位置和数量的设置规划应当由公安机关交通管理部门和城市管理综合执法部门依照各自管理权限，根据城市道路状况、区域停车需求、车辆通行条件和道路承载能力进行编制，依法履行相关法定程序后公布实施。
> 公安机关交通管理部门和城市管理综合执法部门应当对道路停车泊位每年开展至少一次的评估工作，根据道路交通条件和道路停车需求变化等情况及时对道路停车泊位进行调整，并向社会公示。
> 有下列情形之一的，应当撤除或者调整道路停车泊位：
> （一）道路交通状况发生变化，已影响车辆、行人正常通行的；
> （二）道路周边的公共停车场已能满足机动车停车需要的；
> （三）道路状态发生变化不适合停放车辆的；
> （四）应当撤除或者调整道路停车泊位的其他情形。

[第 19 条 · 道路停车泊位评估 · 查看 Lean 形式化](佳木斯市城市机动车停车条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

> 第三十六条　本条例自2025年1月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250101 day

theorem boundary : ¬ started 20241231 ∧ started 20250101 := by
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
| [佳木斯市城市机动车停车条例](原文/佳木斯市城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73) | 36 | [19](佳木斯市城市机动车停车条例.lean#L12) · [36](施行日期.lean#L1) |
| [佳木斯市人民代表大会及其常务委员会立法条例](原文/佳木斯市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d) | 78 | [第 55 条 · 期限余量](数值规则.lean#L11) |
| [佳木斯市城市绿化条例](原文/佳木斯市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L24) |
| [佳木斯市文明祭祀条例](原文/佳木斯市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6) | 19 | [第 13 条 · 罚款区间](数值规则.lean#L37) |
| [佳木斯市文明行为促进条例](原文/佳木斯市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01) | 35 | [第 28 条 · 罚款区间](数值规则.lean#L51) |
| [佳木斯市物业管理条例](原文/佳木斯市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f) | 72 | [第 29 条 · 期限余量](数值规则.lean#L64) |
| [佳木斯市电梯安全条例](原文/佳木斯市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c) | 35 | [第 21 条 · 期限余量](数值规则.lean#L77) |
| [佳木斯市红色文化资源保护利用条例](原文/佳木斯市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L92) |
| [佳木斯市嘟噜河湿地保护条例](原文/佳木斯市嘟噜河湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284) | 18 | — |
| [佳木斯市城市市容和环境卫生管理条例](原文/佳木斯市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288) | 40 | — |
