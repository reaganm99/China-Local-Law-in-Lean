# 邢台市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 21 件合计 **868 条**，1 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [邢台市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc)

按索引 2025-06-11 公布版本，2025-07-01 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](邢台市地方立法条例.lean#L13)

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

### [邢台市住宅小区消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba)

索引公布日 2026-10-15。

> 第二十五条　本规定自2026年11月9日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261109 day

theorem boundary : ¬ started 20261108 ∧ started 20261109 := by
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
| [邢台市地方立法条例](原文/邢台市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc) | 74 | [37](邢台市地方立法条例.lean#L13) |
| [邢台市传统村落保护条例](原文/邢台市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73) | 32 | [第 31 条 · 罚款区间](数值规则.lean#L11) |
| [邢台市住宅小区消防安全管理规定](原文/邢台市住宅小区消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba) | 25 | [25](施行日期.lean#L1) |
| [邢台市养犬管理条例](原文/邢台市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023) | 47 | [第 30 条 · 期限余量](数值规则.lean#L24) |
| [邢台市历史文化名城保护条例](原文/邢台市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L38) |
| [邢台市古树名木保护规定](原文/邢台市古树名木保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98) | 31 | [第 18 条 · 期限余量](数值规则.lean#L51) |
| [邢台市城乡生活垃圾处理一体化管理条例](原文/邢台市城乡生活垃圾处理一体化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L65) |
| [邢台市城市供热条例](原文/邢台市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f) | 41 | [第 16 条 · 期限余量](数值规则.lean#L78) |
| [邢台市城市市容和环境卫生管理条例](原文/邢台市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548) | 62 | [第 59 条 · 罚款区间](数值规则.lean#L91) |
| [邢台市城镇供水用水条例](原文/邢台市城镇供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a) | 50 | [第 47 条 · 罚款区间](数值规则.lean#L104) |
| [邢台市工业企业大气污染防治条例](原文/邢台市工业企业大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L123) |
| [邢台市工业遗产保护与利用条例](原文/邢台市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L136) |
| [邢台市快递业发展促进条例](原文/邢台市快递业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85) | 33 | [第 17 条 · 期限余量](数值规则.lean#L149) |
| [邢台市政务服务条例](原文/邢台市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5) | 59 | [第 43 条 · 期限余量](数值规则.lean#L163) |
| [邢台市河道采砂管理条例](原文/邢台市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab) | 32 | [第 15 条 · 期限余量](数值规则.lean#L176) |
| [邢台市百泉泉域水资源保护条例](原文/邢台市百泉泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L190) |
| [邢台市社会信用促进条例](原文/邢台市社会信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041) | 49 | [第 47 条 · 罚款区间](数值规则.lean#L203) |
| [邢台市禁止燃放烟花爆竹规定](原文/邢台市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L219) |
| [邢台市家庭教育促进条例](原文/邢台市家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70) | 48 | — |
| [邢台市文明行为促进条例](原文/邢台市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48) | 36 | — |
| [邢台市物业管理条例](原文/邢台市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e696b72292f) | 待核 | — |
| [邢台市邢窑文化保护传承利用条例](原文/邢台市邢窑文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef) | 36 | — |
