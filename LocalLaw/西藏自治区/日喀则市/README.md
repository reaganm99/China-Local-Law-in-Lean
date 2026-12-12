# 日喀则市地方性法规

[返回西藏自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **656 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [日喀则市城市公园管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987)

索引公布日 2025-11-30。

> 第十六条　本规定自2026年1月1日起施行。

[第 16 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [日喀则市“门前三包”责任制管理条例](原文/日喀则市“门前三包”责任制管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L11) |
| [日喀则市城乡规划条例](原文/日喀则市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e) | 65 | [第 61 条 · 期限余量](数值规则.lean#L24) |
| [日喀则市城市公园管理若干规定](原文/日喀则市城市公园管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987) | 16 | [16](施行日期.lean#L1) |
| [日喀则市城市管理条例](原文/日喀则市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8) | 63 | [第 49 条 · 期限余量](数值规则.lean#L37) |
| [日喀则市城镇排水与污水处理条例](原文/日喀则市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a) | 36 | [第 17 条 · 期限余量](数值规则.lean#L53) |
| [日喀则市河道采砂管理条例](原文/日喀则市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L66) |
| [日喀则市犬只管理条例](原文/日喀则市犬只管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31) | 50 | [第 21 条 · 期限余量](数值规则.lean#L79) |
| [日喀则市非物质文化遗产条例](原文/日喀则市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e) | 38 | [第 10 条 · 期限余量](数值规则.lean#L93) |
| [日喀则市人民代表大会常务委员会执法检查办法](原文/日喀则市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb) | 32 | — |
| [日喀则市人民代表大会常务委员会议事规则](原文/日喀则市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f) | 46 | — |
| [日喀则市人民代表大会议事规则](原文/日喀则市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053) | 62 | — |
| [日喀则市城镇供水用水条例](原文/日喀则市城镇供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be) | 37 | — |
| [日喀则市文明行为促进条例](原文/日喀则市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc) | 29 | — |
| [日喀则市物业管理条例](原文/日喀则市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf) | 43 | — |
| [日喀则市租赁住房管理条例](原文/日喀则市租赁住房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3) | 20 | — |
| [日喀则市雅鲁藏布江保护条例](原文/日喀则市雅鲁藏布江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385) | 53 | — |
