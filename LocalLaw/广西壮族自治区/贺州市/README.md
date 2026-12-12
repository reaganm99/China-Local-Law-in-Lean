# 贺州市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **509 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [贺州市城市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd)

索引公布日 2026-04-07。

> 第二十六条　本规定自2026年8月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [贺州市停车场建设和管理条例](原文/贺州市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a) | 52 | [第 48 条 · 罚款区间](数值规则.lean#L11) |
| [贺州市农贸市场管理条例](原文/贺州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L24) |
| [贺州市历史文化街区和历史建筑保护条例](原文/贺州市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L37) |
| [贺州市城市养犬管理规定](原文/贺州市城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd) | 26 | [26](施行日期.lean#L1) |
| [贺州市城市地下管线管理条例](原文/贺州市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000) | 51 | [第 33 条 · 期限余量](数值规则.lean#L50) |
| [贺州市城市绿化条例](原文/贺州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L64) |
| [贺州市户外广告设置管理条例](原文/贺州市户外广告设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437) | 19 | [第 12 条 · 期限余量](数值规则.lean#L77) |
| [贺州市立法条例](原文/贺州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba) | 71 | [第 53 条 · 期限余量](数值规则.lean#L92) |
| [贺州市违法建设防控和查处条例](原文/贺州市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6) | 24 | [第 13 条 · 期限余量](数值规则.lean#L106) |
| [贺州市销售燃放烟花爆竹管理条例](原文/贺州市销售燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L119) |
| [贺州市黄姚古镇保护条例](原文/贺州市黄姚古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L132) |
| [贺州市龟石水库饮用水水源保护规定](原文/贺州市龟石水库饮用水水源保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f) | 19 | [第 18 条 · 罚款区间](数值规则.lean#L145) |
| [贺州市碳酸钙产业发展促进条例](原文/贺州市碳酸钙产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b) | 25 | — |
| [贺州市秸秆露天禁烧和综合利用条例](原文/贺州市秸秆露天禁烧和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d) | 26 | — |
