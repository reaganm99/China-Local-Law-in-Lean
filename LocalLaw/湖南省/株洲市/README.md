# 株洲市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **379 条**，0 件条数待核。已开始 9 件，含 8 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [株洲市城市养犬管理条例](https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D)

2020-12-08公布，自2021-05-01施行。

> 第七条 养犬人或者犬只管理人携犬出户后应当遵守下列规范：
> （一）用两米以下的犬绳牵领犬只。不得以犬只不咬人等为由放任犬只近距离接触他人。在楼道、电梯以及其他拥挤场合收紧犬绳贴身携犬或者怀抱犬只。

[第 7 条 · 第一项（含条首） · 查看 Lean 形式化](株洲市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 按毫米计量。仅形式化第一项的犬绳长度要求，“以下”含本数。
def meetsLeashLength (lengthMm : Nat) : Prop := lengthMm ≤ 2000

theorem leashOverLimit (lengthMm : Nat) (h : 2000 < lengthMm) :
    ¬ meetsLeashLength lengthMm := by
  exact Nat.not_le_of_gt h

example : meetsLeashLength 1999 := by
  unfold meetsLeashLength
  decide
example : meetsLeashLength 2000 := by
  unfold meetsLeashLength
  decide
example : ¬ meetsLeashLength 2001 := by
  exact leashOverLimit 2001 (by decide)
```

</details>

### [株洲市电力设施保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e)

索引公布日 2026-02-03。

> 第十九条　本规定自2026年3月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [株洲市城市养犬管理条例](原文/株洲市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D) | 27 | [7](株洲市城市养犬管理条例.lean#L11) |
| [株洲市人民代表大会及其常务委员会立法条例](原文/株洲市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b) | 48 | [第 43 条 · 期限余量](数值规则.lean#L11) |
| [株洲市公共安全视频图像信息系统管理条例](原文/株洲市公共安全视频图像信息系统管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1) | 19 | [第 17 条 · 罚款区间](数值规则.lean#L24) |
| [株洲市农村村庄规划建设管理条例](原文/株洲市农村村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L37) |
| [株洲市城市综合管理条例](原文/株洲市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7) | 76 | [第 72 条 · 罚款区间](数值规则.lean#L51) |
| [株洲市工业遗产保护条例](原文/株洲市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118) | 38 | [第 37 条 · 罚款区间](数值规则.lean#L64) |
| [株洲市烟花爆竹安全生产与产业引导条例](原文/株洲市烟花爆竹安全生产与产业引导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L77) |
| [株洲市电力设施保护若干规定](原文/株洲市电力设施保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e) | 19 | [19](施行日期.lean#L1) |
| [株洲市畜禽养殖污染防治条例](原文/株洲市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L90) |
| [株洲市大气污染协同防治条例](原文/株洲市大气污染协同防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997) | 20 | — |
| [株洲市文明行为促进条例](原文/株洲市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f) | 15 | — |
| [株洲市海绵城市建设管理条例](原文/株洲市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678) | 19 | — |
| [株洲市萍水河—渌水流域协同保护条例](原文/株洲市萍水河—渌水流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d) | 16 | — |
