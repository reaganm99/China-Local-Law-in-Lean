# 安康市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **25 件**。其中 25 件合计 **1,031 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [安康市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b)

按索引 2024-03-26 公布版本，2024-03-26 施行。

> 第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](安康市地方立法条例.lean#L13)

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

### [安康市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa)

索引公布日 2026-08-01。

> 第五十二条　本条例自2026年10月1日起施行。

[第 52 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [安康市地方立法条例](原文/安康市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b) | 82 | [33](安康市地方立法条例.lean#L13) |
| [安康市化龙山国家级自然保护区条例](原文/安康市化龙山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L11) |
| [安康市历史文化街区保护条例](原文/安康市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L24) |
| [安康市反餐饮浪费办法](原文/安康市反餐饮浪费办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L37) |
| [安康市城市排水与污水处理管理条例](原文/安康市城市排水与污水处理管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06) | 47 | [第 15 条 · 期限余量](数值规则.lean#L53) |
| [安康市城市文明养犬管理条例](原文/安康市城市文明养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281) | 42 | [第 10 条 · 期限余量](数值规则.lean#L66) |
| [安康市居家养老服务条例](原文/安康市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L80) |
| [安康市户外广告设施和牌匾标识管理条例](原文/安康市户外广告设施和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a) | 31 | [第 20 条 · 期限余量](数值规则.lean#L102) |
| [安康市机动车停车管理条例](原文/安康市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa) | 52 | [52](施行日期.lean#L1) |
| [安康市汉江水质保护条例](原文/安康市汉江水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041) | 55 | [第 46 条 · 罚款区间](数值规则.lean#L115) |
| [安康市汉阴凤堰梯田保护与利用条例](原文/安康市汉阴凤堰梯田保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e) | 38 | [第 33 条 · 罚款区间](数值规则.lean#L128) |
| [安康市烟花爆竹燃放管理条例](原文/安康市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1) | 25 | [第 20 条 · 罚款区间](数值规则.lean#L141) |
| [安康市物业服务与管理条例](原文/安康市物业服务与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825) | 97 | [第 39 条 · 期限余量](数值规则.lean#L154) |
| [安康市硒资源保护与利用条例](原文/安康市硒资源保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L168) |
| [安康市12345政务服务便民热线条例](原文/安康市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a) | 39 | — |
| [安康市中小学劳动教育促进条例](原文/安康市中小学劳动教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9) | 40 | — |
| [安康市文明行为促进条例](原文/安康市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f) | 40 | — |
| [安康市暴雨灾害预警与响应规定](原文/安康市暴雨灾害预警与响应规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426) | 23 | — |
| [安康市汉调二黄艺术保护传承发展条例](原文/安康市汉调二黄艺术保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6) | 21 | — |
| [安康市河道管理条例](原文/安康市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a) | 38 | — |
| [安康市生态文明建设促进条例](原文/安康市生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c) | 56 | — |
| [安康市生态旅游促进条例](原文/安康市生态旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a) | 38 | — |
| [安康市红色文化遗存保护利用条例](原文/安康市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c) | 37 | — |
| [安康市街道居民议事工作规定](原文/安康市街道居民议事工作规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36) | 24 | — |
| [安康市陕南民歌保护传承发展条例](原文/安康市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30) | 28 | — |
