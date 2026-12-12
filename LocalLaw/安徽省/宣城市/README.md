# 宣城市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **481 条**，0 件条数待核。已开始 10 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宣城市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed)

国家库镜像公布日 2025-12-10，施行日 2026-03-01。

> 第十五条　电梯维护保养单位应当履行下列义务：
> （一）按照安全技术规范以及电梯产品安装使用维护说明书的要求编制电梯维护保养方案；
> （二）按照安全技术规范的要求，指派具有相应资格的人员定期对电梯进行维护保养，落实安全防护措施，保证作业安全；
> （三）制定应急措施和救援预案，每半年至少针对本单位维保的不同类别（类型）电梯进行一次应急演练；
> （四）定期组织对电梯维护保养人员进行安全教育和技能培训，培训记录存档备查；
> （五）对电梯故障等情况及时详细记录；
> （六）及时排除故障，暂时难以排除的，告知电梯使用单位在故障排除前停用电梯，将解决方案书面告知电梯使用单位；
> （七）建立二十四小时应急救援制度，保证应急救援电话畅通，接到电梯困人故障或者事故通知后，维护保养人员应当立即赶赴现场实施救援，城市建成区抵达时间不超过三十分钟，其他区域一般不超过一小时；
> （八）依托统一的电梯应急救援平台，将维护保养记录实时录入电梯安全信息化监管系统；
> （九）法律法规和安全技术规范规定的其他义务。
> 电梯维护保养单位不得通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行、修理、维护保养、检验、检测。

[第 15 条 · 维护保养人员到场时限 · 查看 Lean 形式化](宣城市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide
```

</details>

> 第二十三条　本条例自2026年3月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宣城市电梯安全管理条例](原文/宣城市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed) | 23 | [15](宣城市电梯安全管理条例.lean#L13) · [23](施行日期.lean#L1) |
| [宣城市人民代表大会及其常务委员会立法程序规定](原文/宣城市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112) | 32 | [第 24 条 · 期限余量](数值规则.lean#L11) |
| [宣城市传统村落保护条例](原文/宣城市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef) | 38 | [第 12 条 · 期限余量](数值规则.lean#L24) |
| [宣城市住宅小区物业管理条例](原文/宣城市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151) | 63 | [第 18 条 · 期限余量](数值规则.lean#L41) |
| [宣城市养犬管理条例](原文/宣城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7) | 23 | [第 14 条 · 期限余量](数值规则.lean#L61) |
| [宣城市城市管理条例](原文/宣城市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6) | 68 | [第 47 条 · 期限余量](数值规则.lean#L75) |
| [宣城市敬亭山风景名胜区条例](原文/宣城市敬亭山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L91) |
| [宣城市文明行为促进条例](原文/宣城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2) | 46 | [第 40 条 · 罚款区间](数值规则.lean#L104) |
| [宣城市青弋江灌区管理条例](原文/宣城市青弋江灌区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347) | 33 | [第 26 条 · 罚款区间](数值规则.lean#L117) |
| [宣纸保护和发展条例](原文/宣纸保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L130) |
| [宣城市居家养老服务条例](原文/宣城市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61) | 30 | — |
| [宣城市民宿促进条例](原文/宣城市民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0) | 22 | — |
| [宣城市燃放烟花爆竹管理条例](原文/宣城市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93) | 19 | — |
