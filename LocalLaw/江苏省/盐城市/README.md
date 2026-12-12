# 盐城市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **1,228 条**，0 件条数待核。已开始 20 件，含 19 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [盐城市绿化条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202408/t20240806_1191826.shtml)

2024年6月24日通过修改决定，2024年7月31日江苏省人大常委会批准修正。

> 第二十一条　重点防护林和特种用途林的面积，不得低于森林总面积的百分之三十。沿海滩涂新围垦土地用于生态防护林建设的土地面积，不得低于总面积的百分之二十。
> 城市新建区的规划绿地面积不得低于总用地面积的百分之三十五，旧城改造区的规划绿地面积不得低于总用地面积的百分之三十。

[第 21 条 · 第二款 · 查看 Lean 形式化](盐城市绿化条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Zone where
  | newArea | renewal

def meets (zone : Zone) (land green : Nat) : Prop :=
  0 < land ∧ green ≤ land ∧
    (match zone with | .newArea => 35 | .renewal => 30) * land ≤ 100 * green

theorem old_only_iff (land green : Nat) :
    (meets .renewal land green ∧ ¬ meets .newArea land green) ↔
      30 * land ≤ 100 * green ∧ 100 * green < 35 * land := by
  simp [meets]
  omega

example : meets .renewal 100 30 ∧ ¬ meets .newArea 100 30 := by
  unfold meets
  decide
example : meets .newArea 100 35 := by unfold meets; decide
```

</details>

### [盐城市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f)

索引公布日 2026-01-28。

> 第四十八条　本条例自2026年4月1日起施行。

[第 48 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260401 day

theorem boundary : ¬ started 20260331 ∧ started 20260401 := by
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
| [盐城市绿化条例](原文/盐城市绿化条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202408/t20240806_1191826.shtml) | 44 | [21](盐城市绿化条例.lean#L16) |
| [盐城市优化营商环境条例](原文/盐城市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e) | 71 | [第 9 条 · 期限余量](数值规则.lean#L11) |
| [盐城市停车管理条例](原文/盐城市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L26) |
| [盐城市养犬管理条例](原文/盐城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de) | 47 | [第 16 条 · 期限余量](数值规则.lean#L39) |
| [盐城市养老服务条例](原文/盐城市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e) | 77 | [第 74 条 · 罚款区间](数值规则.lean#L53) |
| [盐城市农作物秸秆综合利用条例](原文/盐城市农作物秸秆综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L66) |
| [盐城市制定地方性法规条例](原文/盐城市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77) | 70 | [第 56 条 · 期限余量](数值规则.lean#L79) |
| [盐城市城乡规划条例](原文/盐城市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb) | 55 | [第 37 条 · 期限余量](数值规则.lean#L94) |
| [盐城市安全生产条例](原文/盐城市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7) | 70 | [第 63 条 · 罚款区间](数值规则.lean#L108) |
| [盐城市扬尘污染防治条例](原文/盐城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L121) |
| [盐城市排水管理条例](原文/盐城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc) | 43 | [第 18 条 · 期限余量](数值规则.lean#L134) |
| [盐城市文明行为促进条例](原文/盐城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d) | 52 | [第 48 条 · 罚款区间](数值规则.lean#L147) |
| [盐城市旅游业促进条例](原文/盐城市旅游业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b) | 53 | [第 50 条 · 罚款区间](数值规则.lean#L160) |
| [盐城市消防条例](原文/盐城市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f) | 48 | [48](施行日期.lean#L1) |
| [盐城市物业管理条例](原文/盐城市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2) | 65 | [第 18 条 · 期限余量](数值规则.lean#L176) |
| [盐城市电梯安全条例](原文/盐城市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4) | 61 | [第 20 条 · 期限余量](数值规则.lean#L190) |
| [盐城市畜禽养殖污染防治条例](原文/盐城市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5) | 40 | [第 32 条 · 罚款区间](数值规则.lean#L203) |
| [盐城市革命遗址和纪念设施保护条例](原文/盐城市革命遗址和纪念设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L216) |
| [盐城市饮用水安全保护条例](原文/盐城市饮用水安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee) | 54 | [第 45 条 · 罚款区间](数值规则.lean#L229) |
| [盐城市黄海湿地保护条例](原文/盐城市黄海湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c) | 44 | [第 38 条 · 罚款区间](数值规则.lean#L242) |
| [盐城市反食品浪费规定](原文/盐城市反食品浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4) | 21 | — |
| [盐城市残疾人保障条例](原文/盐城市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9) | 57 | — |
| [盐城市海洋经济促进条例](原文/盐城市海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd) | 46 | — |
| [盐城市淮剧保护条例](原文/盐城市淮剧保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5) | 46 | — |
