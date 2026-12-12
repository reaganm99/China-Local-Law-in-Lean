# 葫芦岛市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **512 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [葫芦岛市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c)

索引公布日 2024-12-10。

> 第三十二条　本条例自2025年1月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250101 day

theorem boundary : ¬ started 20241231 ∧ started 20250101 := by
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
| [葫芦岛市海绵城市建设管理条例](原文/葫芦岛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c) | 32 | [32](施行日期.lean#L1) |
| [葫芦岛市人民代表大会及其常务委员会立法条例](原文/葫芦岛市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b) | 86 | — |
| [葫芦岛市城市供热条例](原文/葫芦岛市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870) | 49 | — |
| [葫芦岛市城市市容和环境卫生管理条例](原文/葫芦岛市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248) | 46 | — |
| [葫芦岛市文明行为促进条例](原文/葫芦岛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b) | 44 | — |
| [葫芦岛市机动车停车管理条例](原文/葫芦岛市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0) | 37 | — |
| [葫芦岛市殡葬管理条例](原文/葫芦岛市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a) | 38 | — |
| [葫芦岛市渔港和海洋渔业船舶管理条例](原文/葫芦岛市渔港和海洋渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370) | 36 | — |
| [葫芦岛市生活垃圾分类管理条例](原文/葫芦岛市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534) | 48 | — |
| [葫芦岛市电动自行车管理条例](原文/葫芦岛市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a) | 46 | — |
| [葫芦岛市畜禽养殖污染防治条例](原文/葫芦岛市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7) | 37 | — |
| [葫芦岛市饮用水水源保护条例](原文/葫芦岛市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb) | 13 | — |
