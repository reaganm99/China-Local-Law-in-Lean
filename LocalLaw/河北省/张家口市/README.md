# 张家口市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **663 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [张家口市快递业条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128)

索引公布日 2025-10-10。

> 第四十一条　本条例自2025年11月1日起施行。

[第 41 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [张家口市快递业条例](原文/张家口市快递业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128) | 41 | [41](施行日期.lean#L1) |
| [张家口堡保护利用条例](原文/张家口堡保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf) | 35 | — |
| [张家口市公共场所控制吸烟条例](原文/张家口市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7) | 21 | — |
| [张家口市地下水管理条例](原文/张家口市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f) | 33 | — |
| [张家口市城市市容和环境卫生管理条例](原文/张家口市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0) | 48 | — |
| [张家口市城市绿化条例](原文/张家口市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e) | 39 | — |
| [张家口市安全生产条例](原文/张家口市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4) | 46 | — |
| [张家口市官厅水库湿地保护条例](原文/张家口市官厅水库湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e) | 24 | — |
| [张家口市文明行为促进条例](原文/张家口市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a) | 30 | — |
| [张家口市无障碍设施建设管理条例](原文/张家口市无障碍设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104) | 25 | — |
| [张家口市机动车停车场管理条例](原文/张家口市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a) | 43 | — |
| [张家口市气候资源保护和开发利用条例](原文/张家口市气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a) | 26 | — |
| [张家口市河道和水库管理条例](原文/张家口市河道和水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f) | 47 | — |
| [张家口市烟花爆竹安全管理条例](原文/张家口市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3) | 32 | — |
| [张家口市物业管理条例](原文/张家口市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4) | 75 | — |
| [张家口市生活垃圾分类管理条例](原文/张家口市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd) | 37 | — |
| [张家口市禁牧条例](原文/张家口市禁牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6) | 20 | — |
| [张家口市蔚县历史文化名城保护管理条例](原文/张家口市蔚县历史文化名城保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0) | 41 | — |
