# 石家庄市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **42 件**。其中 42 件合计 **1,939 条**，0 件条数待核。已开始 32 件，含 31 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [石家庄市供热用热条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7)

2022年8月24日修订，2022年9月28日河北省人大常委会批准。

> 第四十条　因供热单位原因导致热用户室内温度不达标或者停止供热超过二十四小时的，供热单位应当按照规定或者合同约定退还不达标天数的热费到热用户指定账户。
> 具体退费办法由市人民政府制定。

[第 40 条 · 第一款 · 查看 Lean 形式化](石家庄市供热用热条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def refundRequired (providerCaused belowStandard : Bool) (outageMinutes : Nat) : Prop :=
  providerCaused = true ∧ (belowStandard = true ∨ 1440 < outageMinutes)

theorem refund_at_24_iff (belowStandard : Bool) :
    refundRequired true belowStandard 1440 ↔ belowStandard = true := by
  simp [refundRequired]

example : ¬ refundRequired true false 1440 := by
  unfold refundRequired
  decide

example : refundRequired true false 1441 := by
  unfold refundRequired
  decide

example : ¬ refundRequired false true 1441 := by
  unfold refundRequired
  decide
```

</details>

### [石家庄市窨井盖安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59)

索引公布日 2026-07-28。

> 第十九条　本规定自2026年9月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [石家庄市供热用热条例](原文/石家庄市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7) | 63 | [40](石家庄市供热用热条例.lean#L15) |
| [石家庄市优化营商环境条例](原文/石家庄市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112) | 66 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [石家庄市停车管理条例](原文/石家庄市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209) | 42 | [第 31 条 · 期限余量](数值规则.lean#L27) |
| [石家庄市公共场所禁止吸烟的规定](原文/石家庄市公共场所禁止吸烟的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801) | 14 | [第 8 条 · 罚款区间](数值规则.lean#L43) |
| [石家庄市公共文明行为条例](原文/石家庄市公共文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034) | 30 | [第 22 条 · 罚款区间](数值规则.lean#L56) |
| [石家庄市公园管理条例](原文/石家庄市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L71) |
| [石家庄市养犬管理条例](原文/石家庄市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee) | 51 | [第 17 条 · 期限余量](数值规则.lean#L86) |
| [石家庄市再生资源回收利用管理条例](原文/石家庄市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L102) |
| [石家庄市出租汽车管理条例](原文/石家庄市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a) | 59 | [第 44 条 · 期限余量](数值规则.lean#L115) |
| [石家庄市制定地方性法规条例](原文/石家庄市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5) | 76 | [第 68 条 · 期限余量](数值规则.lean#L130) |
| [石家庄市各级人民代表大会常务委员会规范性文件备案审查条例](原文/石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b) | 24 | [第 10 条 · 期限余量](数值规则.lean#L143) |
| [石家庄市城乡规划条例](原文/石家庄市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e) | 74 | [第 32 条 · 期限余量](数值规则.lean#L158) |
| [石家庄市城市供水用水管理条例](原文/石家庄市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511) | 63 | [第 19 条 · 期限余量](数值规则.lean#L172) |
| [石家庄市城市园林绿化管理条例](原文/石家庄市城市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298) | 66 | [第 59 条 · 罚款区间](数值规则.lean#L187) |
| [石家庄市城市市容和环境卫生管理条例](原文/石家庄市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8) | 63 | [第 20 条 · 罚款区间](数值规则.lean#L204) |
| [石家庄市城市市政工程设施管理条例](原文/石家庄市城市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb) | 45 | [第 36 条 · 罚款区间](数值规则.lean#L218) |
| [石家庄市城市排水管理条例](原文/石家庄市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32) | 49 | [第 16 条 · 期限余量](数值规则.lean#L231) |
| [石家庄市城市管理综合执法条例](原文/石家庄市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2) | 48 | [第 18 条 · 期限余量](数值规则.lean#L245) |
| [石家庄市大气污染防治条例](原文/石家庄市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6) | 87 | [第 79 条 · 罚款区间](数值规则.lean#L260) |
| [石家庄市实施《中华人民共和国工会法》办法](原文/石家庄市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560) | 41 | [第 23 条 · 期限余量](数值规则.lean#L273) |
| [石家庄市岗南黄壁庄水库饮用水水源污染防治条例](原文/石家庄市岗南黄壁庄水库饮用水水源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L288) |
| [石家庄市正定古城保护条例](原文/石家庄市正定古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L301) |
| [石家庄市殡葬管理条例](原文/石家庄市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805) | 36 | [第 9 条 · 期限余量](数值规则.lean#L314) |
| [石家庄市水资源管理条例](原文/石家庄市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf) | 47 | [第 33 条 · 期限余量](数值规则.lean#L329) |
| [石家庄市河道管理条例](原文/石家庄市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874) | 51 | [第 43 条 · 罚款区间](数值规则.lean#L342) |
| [石家庄市滹沱河保护条例](原文/石家庄市滹沱河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee) | 52 | [第 48 条 · 罚款区间](数值规则.lean#L355) |
| [石家庄市爱国卫生条例](原文/石家庄市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L368) |
| [石家庄市生活垃圾分类管理条例](原文/石家庄市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66) | 60 | [第 51 条 · 罚款区间](数值规则.lean#L381) |
| [石家庄市窨井盖安全管理规定](原文/石家庄市窨井盖安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59) | 19 | [19](施行日期.lean#L1) |
| [石家庄市绿色建筑发展条例](原文/石家庄市绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L394) |
| [石家庄市西柏坡红色旅游区保护与管理条例](原文/石家庄市西柏坡红色旅游区保护与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L407) |
| [石家庄市轨道交通管理条例](原文/石家庄市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185) | 59 | [第 38 条 · 期限余量](数值规则.lean#L423) |
| [石家庄市人才发展促进条例](原文/石家庄市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb) | 51 | — |
| [石家庄市全民健身条例](原文/石家庄市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31) | 47 | — |
| [石家庄市医疗卫生设施规划建设管理条例](原文/石家庄市医疗卫生设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293) | 23 | — |
| [石家庄市城市更新条例](原文/石家庄市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c) | 45 | — |
| [石家庄市市花管理规定](原文/石家庄市市花管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211) | 16 | — |
| [石家庄市教育设施规划建设管理条例](原文/石家庄市教育设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a) | 38 | — |
| [石家庄市数字经济促进条例](原文/石家庄市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32) | 61 | — |
| [石家庄市知识产权保护与促进条例](原文/石家庄市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140) | 41 | — |
| [石家庄市肉品管理条例](原文/石家庄市肉品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f) | 37 | — |
| [石家庄高新技术产业开发区管理条例](原文/石家庄高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc) | 20 | — |
