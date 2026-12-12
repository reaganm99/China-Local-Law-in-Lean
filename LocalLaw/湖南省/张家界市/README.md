# 张家界市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **495 条**，1 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [张家界市城乡建筑风貌管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed)

索引公布日 2026-10-23。

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [张家界市人民代表大会及其常务委员会制定地方性法规条例](原文/张家界市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589) | 51 | [第 34 条 · 期限余量](数值规则.lean#L11) |
| [张家界市全域旅游促进条例](原文/张家界市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b) | 53 | [第 48 条 · 罚款区间](数值规则.lean#L24) |
| [张家界市古树名木保护条例](原文/张家界市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L37) |
| [张家界市城乡建筑风貌管理条例](原文/张家界市城乡建筑风貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed) | 32 | [32](施行日期.lean#L1) |
| [张家界市城镇绿化条例](原文/张家界市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70) | 25 | [第 20 条 · 罚款区间](数值规则.lean#L50) |
| [张家界市户外广告和招牌设置管理条例](原文/张家界市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e) | 32 | [第 26 条 · 期限余量](数值规则.lean#L69) |
| [张家界市扬尘污染防治条例](原文/张家界市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L82) |
| [张家界市文明行为促进条例](原文/张家界市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa) | 51 | [第 46 条 · 罚款区间](数值规则.lean#L95) |
| [张家界市旅游市场秩序管理规定](原文/张家界市旅游市场秩序管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c) | 25 | [第 15 条 · 期限余量](数值规则.lean#L108) |
| [张家界市景区无障碍环境建设规定](原文/张家界市景区无障碍环境建设规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da) | 15 | [第 14 条 · 罚款区间](数值规则.lean#L122) |
| [张家界市机动车停车管理条例](原文/张家界市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014) | 38 | [第 18 条 · 期限余量](数值规则.lean#L135) |
| [张家界市爱国卫生条例](原文/张家界市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L150) |
| [张家界市生活垃圾分类管理规定](原文/张家界市生活垃圾分类管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60) | 18 | [第 17 条 · 罚款区间](数值规则.lean#L163) |
| [张家界市野外用火管理规定](原文/张家界市野外用火管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77) | 9 | [第 7 条 · 罚款区间](数值规则.lean#L176) |
| [张家界市八大公山国家级自然保护区条例](原文/张家界市八大公山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685feffcec12c3) | 待核 | — |
| [张家界市农村村民住房规划建设管理规定](原文/张家界市农村村民住房规划建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8) | 23 | — |
| [张家界市溶洞天坑污染防治规定](原文/张家界市溶洞天坑污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67) | 10 | — |
