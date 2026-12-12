# 林芝市地方性法规

[返回西藏自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **434 条**，0 件条数待核。已开始 4 件，含 3 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [林芝市民宿发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869)

索引公布日 2025-12-02。

> 第二十九条　本条例自2026年2月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [林芝市出租房安全管理条例](原文/林芝市出租房安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c) | 38 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [林芝市地方立法条例](原文/林芝市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b) | 62 | [第 47 条 · 期限余量](数值规则.lean#L25) |
| [林芝市市容和环境卫生管理条例](原文/林芝市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03) | 59 | [第 53 条 · 罚款区间](数值规则.lean#L38) |
| [林芝市民宿发展促进条例](原文/林芝市民宿发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869) | 29 | [29](施行日期.lean#L1) |
| [林芝市人民代表大会常务委员会议事规则](原文/林芝市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756) | 48 | — |
| [林芝市人民代表大会议事规则](原文/林芝市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000) | 67 | — |
| [林芝市生态公益林保护条例](原文/林芝市生态公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e) | 39 | — |
| [林芝市红色文化资源保护利用条例](原文/林芝市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258) | 39 | — |
| [林芝市雅鲁藏布江保护条例](原文/林芝市雅鲁藏布江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea) | 53 | — |
