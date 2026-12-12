# 三沙市地方性法规

[返回海南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **252 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [三沙市海洋环境保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a)

索引公布日 2024-11-10。

> 第三十六条　本规定自2024年11月10日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241110 day

theorem boundary : ¬ started 20241109 ∧ started 20241110 := by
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
| [三沙市海洋环境保护规定](原文/三沙市海洋环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a) | 36 | [36](施行日期.lean#L1) |
| [三沙市人民代表大会常务委员会人事任免规定](原文/三沙市人民代表大会常务委员会人事任免规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9) | 23 | — |
| [三沙市制定地方性法规条例](原文/三沙市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403) | 68 | — |
| [三沙市西沙群岛水资源节约与保护规定](原文/三沙市西沙群岛水资源节约与保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d) | 34 | — |
| [三沙市西沙群岛海龟保护规定](原文/三沙市西沙群岛海龟保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a) | 30 | — |
| [三沙市西沙群岛爱国卫生管理办法](原文/三沙市西沙群岛爱国卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980) | 30 | — |
| [三沙市西沙群岛生活垃圾分类管理办法](原文/三沙市西沙群岛生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53) | 31 | — |
