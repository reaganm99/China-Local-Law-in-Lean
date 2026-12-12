# 桂林市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **644 条**，0 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [桂林市政务服务条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6)

2026年2月28日通过，2026年5月28日广西壮族自治区人大常委会批准，2026年6月10日公布。

> 第十三条　政务服务部门对不属于本部门主管的行业规划、技术标准规范、工作规程等相关政策规定或者审批监管信息存在疑问的，可以采取函告方式与有关部门进行沟通。有关部门应当自收到函告之日起三个工作日内作出明确书面回复。

[第 13 条 · 全文 · 查看 Lean 形式化](桂林市政务服务条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsResponseRequirement (elapsedWorkingDays : Nat) (clear written : Bool) : Prop :=
  elapsedWorkingDays ≤ 3 ∧ clear = true ∧ written = true

theorem fourth_working_day_exceeds_response_deadline (elapsedWorkingDays : Nat)
    (clear written : Bool) (h : 4 ≤ elapsedWorkingDays) :
    ¬ meetsResponseRequirement elapsedWorkingDays clear written := by
  intro response
  exact Nat.not_succ_le_self 3 (Nat.le_trans h response.1)

example : meetsResponseRequirement 3 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 4 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 false true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 true false := by unfold meetsResponseRequirement; decide
```

</details>

### [桂林市桂林米粉产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146)

索引公布日 2026-10-10。

> 第二十八条　本条例自2026年11月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [桂林市政务服务条例](原文/桂林市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6) | 28 | [13](桂林市政务服务条例.lean#L15) |
| [桂林市会仙喀斯特国家湿地公园保护管理规定](原文/桂林市会仙喀斯特国家湿地公园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a) | 14 | [第 11 条 · 罚款区间](数值规则.lean#L11) |
| [桂林市养犬管理条例](原文/桂林市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e) | 35 | [第 10 条 · 期限余量](数值规则.lean#L24) |
| [桂林市喀斯特景观资源可持续利用条例](原文/桂林市喀斯特景观资源可持续利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L38) |
| [桂林市地方性法规制定条例](原文/桂林市地方性法规制定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502) | 69 | [第 48 条 · 期限余量](数值规则.lean#L51) |
| [桂林市城乡规划管理条例](原文/桂林市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L65) |
| [桂林市城市市容和环境卫生管理条例](原文/桂林市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde) | 58 | [第 52 条 · 罚款区间](数值规则.lean#L78) |
| [桂林市城市绿化条例](原文/桂林市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L91) |
| [桂林市旅游市场秩序管理条例](原文/桂林市旅游市场秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17) | 42 | [第 41 条 · 罚款区间](数值规则.lean#L104) |
| [桂林市机动车船和非道路移动机械排气污染防治条例](原文/桂林市机动车船和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1) | 33 | [第 11 条 · 期限余量](数值规则.lean#L117) |
| [桂林市桂林米粉产业发展条例](原文/桂林市桂林米粉产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146) | 28 | [28](施行日期.lean#L1) |
| [桂林市漓江洲岛滩涂保护规定](原文/桂林市漓江洲岛滩涂保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d) | 11 | [第 10 条 · 罚款区间](数值规则.lean#L130) |
| [桂林市漓江风景名胜区管理条例](原文/桂林市漓江风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b) | 34 | [第 29 条 · 罚款区间](数值规则.lean#L144) |
| [桂林市灵渠保护条例](原文/桂林市灵渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L157) |
| [桂林市石刻保护条例](原文/桂林市石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c) | 45 | [第 39 条 · 罚款区间](数值规则.lean#L170) |
| [桂林市违法建设防控和查处条例](原文/桂林市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L185) |
| [桂林市销售燃放烟花爆竹管理条例](原文/桂林市销售燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L198) |
| [桂林市青狮潭水库饮用水水源保护管理规定](原文/桂林市青狮潭水库饮用水水源保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L211) |
| [桂林市海绵城市建设管理条例](原文/桂林市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76) | 18 | — |
| [桂林市禁止乱挖滥采砂石土矿产资源规定](原文/桂林市禁止乱挖滥采砂石土矿产资源规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3) | 8 | — |
| [桂林市红军长征湘江战役红色资源保护传承规定](原文/桂林市红军长征湘江战役红色资源保护传承规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3) | 20 | — |
