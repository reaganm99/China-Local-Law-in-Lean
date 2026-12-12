# 绍兴市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 22 件合计 **819 条**，0 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [绍兴市道路交通安全管理若干规定](https://sxrd.sx.gov.cn/art/2020/10/9/art_1488387_58869199.html)

2020年7月30日市人大常委会通过，2020年9月24日省人大常委会批准。

> 第十三条　驾驶机动车不得有下列行为：
> （一）在车身放置、粘贴凸出车身外廓，影响道路交通安全的物品；
> （二）有吸烟、饮食、以手持方式使用电子设备等妨碍安全行驶的行为；
> （三）在有方向指示信号灯并设置待行区的交叉路口，未按照提示信号依次进入待行区；
> （四）非准许的车辆在公交专用时段内驶入公交专用车道。
> 驾驶家庭乘用车搭乘四周岁以下或者身高低于1米的儿童，应当使用儿童安全座椅。
> 违反本条第一款第一项规定的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
> 违反本条第一款第二项规定的，由公安机关交通管理部门处五十元罚款。
> 违反本条第一款第三项规定的，由公安机关交通管理部门处一百五十元罚款。
> 违反本条第一款第四项规定的，由公安机关交通管理部门处一百元罚款。

[第 13 条 · 第二款 · 查看 Lean 形式化](绍兴市道路交通安全管理若干规定.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def seatRequired (ageCondition : Prop) (heightMm : Nat) : Prop :=
  ageCondition ∨ heightMm < 1000

theorem heightBoundary (ageCondition : Prop) (heightMm : Nat) :
    (seatRequired ageCondition 1000 ↔ ageCondition) ∧
    (heightMm < 1000 → seatRequired ageCondition heightMm) := by
  constructor
  · simp [seatRequired]
  · exact Or.inr

example : seatRequired False 999 := Or.inr (by decide)
example : seatRequired True 1000 := Or.inl trivial
example : ¬ seatRequired False 1000 := by simp [seatRequired]
```

</details>

### [绍兴市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388)

索引公布日 2025-12-02。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [绍兴市道路交通安全管理若干规定](原文/绍兴市道路交通安全管理若干规定.md) | [法源](https://sxrd.sx.gov.cn/art/2020/10/9/art_1488387_58869199.html) | 20 | [13](绍兴市道路交通安全管理若干规定.lean#L14) |
| [绍兴会稽山古香榧群保护规定](原文/绍兴会稽山古香榧群保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91) | 25 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [绍兴古城保护利用条例](原文/绍兴古城保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea) | 48 | [第 45 条 · 罚款区间](数值规则.lean#L25) |
| [绍兴市制定地方性法规条例](原文/绍兴市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2) | 57 | [第 47 条 · 期限余量](数值规则.lean#L38) |
| [绍兴市名人文化资源保护利用条例](原文/绍兴市名人文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d) | 33 | [第 32 条 · 罚款区间](数值规则.lean#L51) |
| [绍兴市城市轨道交通管理条例](原文/绍兴市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51) | 53 | [第 47 条 · 罚款区间](数值规则.lean#L64) |
| [绍兴市大气污染防治条例](原文/绍兴市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L77) |
| [绍兴市大运河世界文化遗产保护条例](原文/绍兴市大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L90) |
| [绍兴市居家养老服务条例](原文/绍兴市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L103) |
| [绍兴市市容和环境卫生管理规定](原文/绍兴市市容和环境卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90) | 29 | [第 16 条 · 罚款区间](数值规则.lean#L116) |
| [绍兴市文明行为促进条例](原文/绍兴市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L130) |
| [绍兴市村庄规划建设条例](原文/绍兴市村庄规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce) | 41 | [第 34 条 · 期限余量](数值规则.lean#L143) |
| [绍兴市水资源保护条例](原文/绍兴市水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91) | 40 | [第 33 条 · 罚款区间](数值规则.lean#L158) |
| [绍兴市浙东唐诗之路文化资源保护和利用条例](原文/绍兴市浙东唐诗之路文化资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L171) |
| [绍兴市物业管理条例](原文/绍兴市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa) | 58 | [第 16 条 · 期限余量](数值规则.lean#L184) |
| [绍兴市电梯安全管理规定](原文/绍兴市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L198) |
| [绍兴市知识产权保护和促进条例](原文/绍兴市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388) | 33 | [33](施行日期.lean#L1) |
| [绍兴老字号保护与发展条例](原文/绍兴老字号保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3) | 35 | [第 29 条 · 期限余量](数值规则.lean#L211) |
| [绍兴市“枫桥经验”传承发展条例](原文/绍兴市“枫桥经验”传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5) | 26 | — |
| [绍兴市人才发展促进条例](原文/绍兴市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001) | 48 | — |
| [绍兴市越剧保护传承发展条例](原文/绍兴市越剧保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353) | 32 | — |
| [绍兴黄酒保护和发展条例](原文/绍兴黄酒保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd) | 32 | — |
