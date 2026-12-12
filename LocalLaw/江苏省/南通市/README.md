# 南通市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **1,032 条**，0 件条数待核。已开始 20 件，含 19 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [南通市义务教育优质均衡发展条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202012/t20201209_1191565.shtml)

2020年9月18日通过，2020年11月27日江苏省人大常委会批准。

> 第九条　县级教育主管部门应当将本行政区域内优质普通高中不低于百分之七十的招生计划数作为推荐指标，按照各初中学校应届毕业生总数进行等比例分配，逐步提高农村学校和薄弱学校学生升入优质普通高中的比例。推荐办法由县级教育主管部门制定。

[第 9 条 · 第一句（推荐指标下限） · 查看 Lean 形式化](南通市义务教育优质均衡发展条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def satisfies (seats quota : Nat) : Prop :=
  quota ≤ seats ∧ 70 * seats ≤ 100 * quota

def minimum (seats : Nat) : Nat := (7 * seats + 9) / 10

theorem least_quota (seats : Nat) :
    satisfies seats (minimum seats) ∧
      ∀ quota, satisfies seats quota → minimum seats ≤ quota := by
  unfold minimum satisfies
  constructor
  · omega
  · intro quota h
    omega

example : minimum 100 = 70 ∧ minimum 101 = 71 := by decide
example : ¬ satisfies 101 70 := by unfold satisfies; decide
```

</details>

### [南通市全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939)

索引公布日 2026-04-14。

> 第五十五条　本条例自2026年5月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [南通市义务教育优质均衡发展条例](原文/南通市义务教育优质均衡发展条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202012/t20201209_1191565.shtml) | 40 | [9](南通市义务教育优质均衡发展条例.lean#L16) |
| [南通市优化营商环境条例](原文/南通市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88) | 68 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [南通市住宅物业管理条例](原文/南通市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9) | 61 | [第 40 条 · 期限余量](数值规则.lean#L25) |
| [南通市全域旅游促进条例](原文/南通市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939) | 55 | [55](施行日期.lean#L1) |
| [南通市养老服务条例](原文/南通市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c) | 55 | [第 30 条 · 期限余量](数值规则.lean#L39) |
| [南通市制定地方性法规条例](原文/南通市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5) | 69 | [第 53 条 · 期限余量](数值规则.lean#L54) |
| [南通市建筑垃圾管理条例](原文/南通市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L69) |
| [南通市房屋安全管理条例](原文/南通市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211) | 31 | [第 25 条 · 罚款区间](数值规则.lean#L82) |
| [南通市文明行为促进条例](原文/南通市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L95) |
| [南通市机动车停车条例](原文/南通市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd) | 68 | [第 34 条 · 期限余量](数值规则.lean#L108) |
| [南通市水利工程管理条例](原文/南通市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L129) |
| [南通市消防条例](原文/南通市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L142) |
| [南通市濠河风景名胜区条例](原文/南通市濠河风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02) | 48 | [第 39 条 · 罚款区间](数值规则.lean#L155) |
| [南通市烟花爆竹燃放管理条例](原文/南通市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L168) |
| [南通市生态环境损害赔偿程序规定](原文/南通市生态环境损害赔偿程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4) | 18 | [第 8 条 · 期限余量](数值规则.lean#L181) |
| [南通市畜禽养殖污染防治条例](原文/南通市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L196) |
| [南通市知识产权促进和保护条例](原文/南通市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa) | 52 | [第 50 条 · 罚款区间](数值规则.lean#L209) |
| [南通市网络餐饮服务食品安全监督管理条例](原文/南通市网络餐饮服务食品安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8) | 17 | [第 16 条 · 罚款区间](数值规则.lean#L227) |
| [南通市轨道交通条例](原文/南通市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a) | 61 | [第 53 条 · 罚款区间](数值规则.lean#L240) |
| [江苏南通狼山国家森林公园管理条例](原文/江苏南通狼山国家森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L256) |
| [南通市人才发展促进条例](原文/南通市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0) | 42 | — |
| [南通市人民代表大会代表议案处理办法](原文/南通市人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964) | 24 | — |
| [南通市科技创新促进条例](原文/南通市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47) | 58 | — |
| [南通市质量促进条例](原文/南通市质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603) | 39 | — |
