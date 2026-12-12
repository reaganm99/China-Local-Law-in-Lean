# 扬州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 27 件合计 **1,175 条**，0 件条数待核。已开始 21 件，含 20 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [扬州市城市书房条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191660.shtml)

2022年8月30日通过，2022年9月29日江苏省人大常委会批准。

> 第二十六条　城市书房应当按照公示的开放时间免费开放。城市书房内人员数量达到额定人数时，应当采取合理的限流措施。
> 城市书房因故变更开放时间、暂停部分服务或者暂停开放的，应当经市、县（市）文化行政主管部门同意，并提前向社会公告。

[第 26 条 · 第二款 · 查看 Lean 形式化](扬州市城市书房条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Change where
  hours : Bool
  someServices : Bool
  closed : Bool

def affected (c : Change) : Prop :=
  c.hours = true ∨ c.someServices = true ∨ c.closed = true

def meets (c : Change) (consent notice : Bool) : Prop :=
  affected c → consent = true ∧ notice = true

theorem change_iff (c : Change) (consent notice : Bool) (h : affected c) :
    ¬ meets c consent notice ↔ consent = false ∨ notice = false := by
  cases consent <;> cases notice <;> simp [meets, h]

example : ¬ meets ⟨false, true, false⟩ true false := by
  simp [meets, affected]
example : ¬ meets ⟨true, false, false⟩ false true := by
  simp [meets, affected]
example : meets ⟨false, false, true⟩ true true := by
  simp [meets]
```

</details>

### [扬州市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3)

索引公布日 2026-01-28。

> 第四十九条　本条例自2026年5月1日起施行。

[第 49 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [扬州市城市书房条例](原文/扬州市城市书房条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191660.shtml) | 37 | [26](扬州市城市书房条例.lean#L16) |
| [扬州古城保护条例](原文/扬州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22) | 50 | [第 45 条 · 罚款区间](数值规则.lean#L11) |
| [扬州市优化营商环境条例](原文/扬州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8) | 64 | [第 37 条 · 期限余量](数值规则.lean#L24) |
| [扬州市住宅小区电动自行车充电安全管理规定](原文/扬州市住宅小区电动自行车充电安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a) | 12 | [第 10 条 · 罚款区间](数值规则.lean#L38) |
| [扬州市住宅物业管理条例](原文/扬州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a) | 68 | [第 30 条 · 期限余量](数值规则.lean#L53) |
| [扬州市住宅电梯安全管理条例](原文/扬州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c) | 54 | [第 27 条 · 期限余量](数值规则.lean#L68) |
| [扬州市公园条例](原文/扬州市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d) | 53 | [第 47 条 · 罚款区间](数值规则.lean#L82) |
| [扬州市农贸市场管理条例](原文/扬州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L95) |
| [扬州市制定地方性法规条例](原文/扬州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a) | 78 | [第 60 条 · 期限余量](数值规则.lean#L111) |
| [扬州市大运河文化遗产保护条例](原文/扬州市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0) | 48 | [第 16 条 · 期限余量](数值规则.lean#L124) |
| [扬州市居家养老服务条例](原文/扬州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L139) |
| [扬州市市区停车场建设和管理条例](原文/扬州市市区停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2) | 55 | [第 22 条 · 期限余量](数值规则.lean#L152) |
| [扬州市扬尘污染防治条例](原文/扬州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852) | 42 | [第 33 条 · 罚款区间](数值规则.lean#L173) |
| [扬州市文明行为促进条例](原文/扬州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L186) |
| [扬州市旅游促进条例](原文/扬州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e) | 52 | [第 50 条 · 罚款区间](数值规则.lean#L202) |
| [扬州市河道管理条例](原文/扬州市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349) | 41 | [第 30 条 · 罚款区间](数值规则.lean#L215) |
| [扬州市海绵城市建设管理条例](原文/扬州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L228) |
| [扬州市消防条例](原文/扬州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3) | 49 | [49](施行日期.lean#L1) |
| [扬州市生活垃圾分类管理条例](原文/扬州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507) | 51 | [第 45 条 · 罚款区间](数值规则.lean#L241) |
| [扬州市畜禽养殖污染防治条例](原文/扬州市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705) | 31 | [第 25 条 · 罚款区间](数值规则.lean#L255) |
| [扬州市蜀冈-瘦西湖风景名胜区保护条例](原文/扬州市蜀冈-瘦西湖风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L268) |
| [扬州市产业科创促进条例](原文/扬州市产业科创促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a) | 39 | — |
| [扬州市产教融合促进条例](原文/扬州市产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e) | 30 | — |
| [扬州市儿童友好城市建设促进条例](原文/扬州市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08) | 29 | — |
| [扬州市老年人优待条例](原文/扬州市老年人优待条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38) | 46 | — |
| [扬州市非物质文化遗产保护条例](原文/扬州市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff) | 22 | — |
| [扬州市高技能人才发展促进条例](原文/扬州市高技能人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7) | 24 | — |
