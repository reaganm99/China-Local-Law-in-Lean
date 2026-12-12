# 菏泽市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **824 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [菏泽市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee)

按索引 2024-09-29 公布版本，2024-09-29 施行。

> 第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](菏泽市制定地方性法规条例.lean#L13)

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

### [菏泽市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a)

索引公布日 2026-01-26。

> 第四十二条　本条例自2026年3月1日起施行。

[第 42 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [菏泽市制定地方性法规条例](原文/菏泽市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee) | 68 | [45](菏泽市制定地方性法规条例.lean#L13) |
| [菏泽市供热条例](原文/菏泽市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068) | 59 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [菏泽市养犬管理条例](原文/菏泽市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3) | 27 | [第 13 条 · 期限余量](数值规则.lean#L24) |
| [菏泽市地下管线管理条例](原文/菏泽市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c) | 43 | [第 40 条 · 罚款区间](数值规则.lean#L40) |
| [菏泽市城乡规划条例](原文/菏泽市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e) | 58 | [第 39 条 · 期限余量](数值规则.lean#L53) |
| [菏泽市城市绿化条例](原文/菏泽市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a) | 42 | [42](施行日期.lean#L1) |
| [菏泽市城镇容貌和环境卫生管理条例](原文/菏泽市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L68) |
| [菏泽市大气污染防治条例](原文/菏泽市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67) | 56 | [第 55 条 · 罚款区间](数值规则.lean#L81) |
| [菏泽市水污染防治条例](原文/菏泽市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L94) |
| [菏泽市烟花爆竹燃放管理条例](原文/菏泽市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d) | 20 | [第 15 条 · 罚款区间](数值规则.lean#L111) |
| [菏泽市物业管理条例](原文/菏泽市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6) | 41 | [第 7 条 · 期限余量](数值规则.lean#L124) |
| [菏泽市非物质文化遗产条例](原文/菏泽市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L141) |
| [菏泽市餐厨废弃物管理条例](原文/菏泽市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L154) |
| [菏泽市12345政务服务便民热线条例](原文/菏泽市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502) | 35 | — |
| [菏泽市优化营商环境条例](原文/菏泽市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f) | 50 | — |
| [菏泽市儿童友好城市建设促进条例](原文/菏泽市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8) | 33 | — |
| [菏泽市土壤污染防治条例](原文/菏泽市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a) | 30 | — |
| [菏泽市文明行为促进条例](原文/菏泽市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12) | 22 | — |
| [菏泽市旅游促进条例](原文/菏泽市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae) | 30 | — |
| [菏泽市牡丹产业发展促进条例](原文/菏泽市牡丹产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c) | 48 | — |
| [菏泽市黄河水资源节约集约利用促进条例](原文/菏泽市黄河水资源节约集约利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5) | 20 | — |
