# 汕尾市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 22 件合计 **868 条**，2 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [汕尾市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c)

按索引 2024-06-07 公布版本，2024-06-07 施行。

> 第四十条　列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汕尾市制定地方性法规条例.lean#L13)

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

### [汕尾市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7)

索引公布日 2026-06-01。

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [汕尾市制定地方性法规条例](原文/汕尾市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c) | 61 | [40](汕尾市制定地方性法规条例.lean#L13) |
| [汕尾市企业信用促进条例](原文/汕尾市企业信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6) | 33 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [汕尾市品清湖环境保护条例](原文/汕尾市品清湖环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338) | 34 | [第 33 条 · 罚款区间](数值规则.lean#L26) |
| [汕尾市城乡生活垃圾分类管理条例](原文/汕尾市城乡生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L39) |
| [汕尾市城市市容和环境卫生管理条例](原文/汕尾市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0) | 52 | [第 50 条 · 罚款区间](数值规则.lean#L52) |
| [汕尾市城市管理条例](原文/汕尾市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5) | 43 | [第 36 条 · 期限余量](数值规则.lean#L73) |
| [汕尾市居住出租房屋安全管理条例](原文/汕尾市居住出租房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84) | 44 | [第 21 条 · 期限余量](数值规则.lean#L92) |
| [汕尾市山体保护条例](原文/汕尾市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237) | 31 | [第 27 条 · 罚款区间](数值规则.lean#L106) |
| [汕尾市扬尘污染防治条例](原文/汕尾市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a) | 51 | [第 48 条 · 罚款区间](数值规则.lean#L119) |
| [汕尾市水环境保护条例](原文/汕尾市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b) | 39 | [第 30 条 · 罚款区间](数值规则.lean#L132) |
| [汕尾市海砂资源保护条例](原文/汕尾市海砂资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df) | 38 | [第 29 条 · 罚款区间](数值规则.lean#L145) |
| [汕尾市电力设施保护和供用电秩序保护条例](原文/汕尾市电力设施保护和供用电秩序保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b) | 48 | [第 34 条 · 期限余量](数值规则.lean#L159) |
| [汕尾市矛盾纠纷预防化解条例](原文/汕尾市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7) | 38 | [38](施行日期.lean#L1) |
| [汕尾市革命老区红色资源保护条例](原文/汕尾市革命老区红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e) | 36 | [第 13 条 · 期限余量](数值规则.lean#L175) |
| [汕尾市乡村振兴示范带条例](原文/汕尾市乡村振兴示范带条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28) | 31 | — |
| [汕尾市乡村绿美条例](原文/汕尾市乡村绿美条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec) | 31 | — |
| [汕尾市人才发展促进条例](原文/汕尾市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef1c6c9c7192) | 待核 | — |
| [汕尾市优化营商环境条例](原文/汕尾市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953) | 36 | — |
| [汕尾市农村建房条例](原文/汕尾市农村建房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533ce57bd7d55) | 待核 | — |
| [汕尾市城乡电力线通信线广播电视线管理条例](原文/汕尾市城乡电力线通信线广播电视线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75) | 40 | — |
| [汕尾市基层公共卫生服务条例](原文/汕尾市基层公共卫生服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050) | 39 | — |
| [汕尾市文化旅游发展促进条例](原文/汕尾市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b) | 45 | — |
| [汕尾市文明行为促进条例](原文/汕尾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5) | 39 | — |
| [汕尾市现代化海洋牧场发展促进条例](原文/汕尾市现代化海洋牧场发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e) | 26 | — |
