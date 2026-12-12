# 白山市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 22 件合计 **652 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [白山市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a)

索引公布日 2026-10-08。

> 第二十二条　本条例自2026年11月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [白山市居民住宅区消防安全管理条例](原文/白山市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a) | 22 | [22](施行日期.lean#L1) |
| [白山市人民代表大会及其常务委员会立法条例](原文/白山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4) | 45 | — |
| [白山市养犬管理条例](原文/白山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577) | 39 | — |
| [白山市农村人居环境治理条例](原文/白山市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18) | 41 | — |
| [白山市城市供水管理条例](原文/白山市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a) | 32 | — |
| [白山市城市建筑外立面管理条例](原文/白山市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e) | 20 | — |
| [白山市城市户外广告和招牌设置管理条例](原文/白山市城市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5) | 27 | — |
| [白山市城市环境卫生责任区管理条例](原文/白山市城市环境卫生责任区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88) | 27 | — |
| [白山市城市管理行政执法条例](原文/白山市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125) | 33 | — |
| [白山市城市绿化管理条例](原文/白山市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b) | 29 | — |
| [白山市室外公共体育设施管理条例](原文/白山市室外公共体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0) | 20 | — |
| [白山市市政设施管理条例](原文/白山市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9) | 40 | — |
| [白山市文明祭祀条例](原文/白山市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475) | 12 | — |
| [白山市文明行为促进条例](原文/白山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461) | 33 | — |
| [白山市杨靖宇将军殉国地保护条例](原文/白山市杨靖宇将军殉国地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6) | 31 | — |
| [白山市浑江流域水环境保护条例](原文/白山市浑江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee) | 40 | — |
| [白山市海绵城市建设管理条例](原文/白山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d) | 21 | — |
| [白山市燃放烟花爆竹管理条例](原文/白山市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156) | 17 | — |
| [白山市生态文明建设促进条例](原文/白山市生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747) | 41 | — |
| [白山市石人血泪山保护条例](原文/白山市石人血泪山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20) | 27 | — |
| [白山市西北岔水库饮用水水源保护条例](原文/白山市西北岔水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f) | 33 | — |
| [白山市餐厨垃圾管理条例](原文/白山市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816) | 22 | — |
