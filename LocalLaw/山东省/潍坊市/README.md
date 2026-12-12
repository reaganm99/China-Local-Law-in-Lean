# 潍坊市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **29 件**。其中 29 件合计 **1,094 条**，0 件条数待核。已开始 20 件，含 19 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [潍坊市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7)

按索引 2025-05-27 公布版本，2025-05-27 施行。

> 第三十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](潍坊市制定地方性法规条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [潍坊市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1)

索引公布日 2026-02-02。

> 第五十三条　本条例自2026年5月1日起施行。

[第 53 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [潍坊市制定地方性法规条例](原文/潍坊市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7) | 63 | [37](潍坊市制定地方性法规条例.lean#L13) |
| [潍坊市优化营商环境条例](原文/潍坊市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880) | 39 | [第 8 条 · 期限余量](数值规则.lean#L11) |
| [潍坊市供热条例](原文/潍坊市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794) | 46 | [第 9 条 · 期限余量](数值规则.lean#L25) |
| [潍坊市历史文化名城保护条例](原文/潍坊市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24) | 51 | [第 44 条 · 罚款区间](数值规则.lean#L39) |
| [潍坊市城市绿化条例](原文/潍坊市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L52) |
| [潍坊市大气污染防治条例](原文/潍坊市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L65) |
| [潍坊市居家和社区养老服务条例](原文/潍坊市居家和社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0) | 43 | [第 42 条 · 罚款区间](数值规则.lean#L78) |
| [潍坊市快递条例](原文/潍坊市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L91) |
| [潍坊市文明行为促进条例](原文/潍坊市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L104) |
| [潍坊市文物保护条例](原文/潍坊市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L120) |
| [潍坊市海洋牧场管理条例](原文/潍坊市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L133) |
| [潍坊市消防条例](原文/潍坊市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1) | 53 | [53](施行日期.lean#L1) |
| [潍坊市燃放烟花爆竹管理条例](原文/潍坊市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164) | 18 | [第 15 条 · 罚款区间](数值规则.lean#L146) |
| [潍坊市燃气管理规定](原文/潍坊市燃气管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L159) |
| [潍坊市物业管理条例](原文/潍坊市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2) | 79 | [第 66 条 · 期限余量](数值规则.lean#L172) |
| [潍坊市电梯安全条例](原文/潍坊市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097) | 53 | [第 34 条 · 期限余量](数值规则.lean#L187) |
| [潍坊市禁用限用剧毒高毒农药条例](原文/潍坊市禁用限用剧毒高毒农药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L200) |
| [潍坊市红色文化资源保护条例](原文/潍坊市红色文化资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6) | 39 | [第 32 条 · 罚款区间](数值规则.lean#L213) |
| [潍坊市道路交通安全条例](原文/潍坊市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d) | 67 | [第 60 条 · 罚款区间](数值规则.lean#L226) |
| [潍坊市青州古城保护条例](原文/潍坊市青州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140) | 41 | [第 10 条 · 期限余量](数值规则.lean#L239) |
| [潍坊市12345政务服务便民热线条例](原文/潍坊市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738) | 41 | — |
| [潍坊市会展业促进条例](原文/潍坊市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed) | 42 | — |
| [潍坊市出租汽车经营服务管理若干规定](原文/潍坊市出租汽车经营服务管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff) | 10 | — |
| [潍坊市古树后备资源保护规定](原文/潍坊市古树后备资源保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7) | 15 | — |
| [潍坊市志愿服务规定](原文/潍坊市志愿服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6) | 10 | — |
| [潍坊市海岸带保护条例](原文/潍坊市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee) | 39 | — |
| [潍坊市海绵城市建设条例](原文/潍坊市海绵城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5) | 30 | — |
| [潍坊市防汛抗旱规定](原文/潍坊市防汛抗旱规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd) | 10 | — |
| [潍坊市风筝文化产业促进条例](原文/潍坊市风筝文化产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f) | 32 | — |
