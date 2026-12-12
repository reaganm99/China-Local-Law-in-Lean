# 阜新市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **454 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [阜新市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47)

索引公布日 2026-08-14。

> 第二十三条　本条例自2026年10月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [阜新市文明行为促进条例](原文/阜新市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47) | 23 | [23](施行日期.lean#L1) |
| [阜新市互联网租赁自行车投放停放管理规定](原文/阜新市互联网租赁自行车投放停放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5) | 7 | — |
| [阜新市人民代表大会及其常务委员会立法条例](原文/阜新市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900) | 77 | — |
| [阜新市优化营商环境条例](原文/阜新市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1) | 30 | — |
| [阜新市农村垃圾治理条例](原文/阜新市农村垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499) | 31 | — |
| [阜新市城市市容和环境卫生管理条例](原文/阜新市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3) | 25 | — |
| [阜新市城市机动车停车条例](原文/阜新市城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3) | 29 | — |
| [阜新市工业遗产保护条例](原文/阜新市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5) | 30 | — |
| [阜新市查海文化遗址保护条例](原文/阜新市查海文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0) | 24 | — |
| [阜新市气象灾害防御与气候资源利用条例](原文/阜新市气象灾害防御与气候资源利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241) | 25 | — |
| [阜新市清洁取暖促进条例](原文/阜新市清洁取暖促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497) | 17 | — |
| [阜新市温泉水资源保护条例](原文/阜新市温泉水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927) | 17 | — |
| [阜新市细河保护条例](原文/阜新市细河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e) | 47 | — |
| [阜新市草原保护条例](原文/阜新市草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f) | 19 | — |
| [阜新市辽代城址塔墓葬保护条例](原文/阜新市辽代城址塔墓葬保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439) | 22 | — |
| [阜新市防沙治沙条例](原文/阜新市防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0) | 31 | — |
