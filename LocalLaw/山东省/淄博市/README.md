# 淄博市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **50 件**。其中 48 件合计 **1,937 条**，2 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [淄博市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f)

2024年12月20日通过，2025年1月18日山东省人大常委会批准，2025年1月21日公布。

> 第十三条　区县人民政府应当以镇、街道为单位，至少配置一处综合性养老服务设施，辐射带动周边村（社区）居家养老服务发展。

[第 13 条 · 全文 · 查看 Lean 形式化](淄博市居家养老服务条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMinimumFacilityCoverage (unitFacilityCounts : List Nat) : Prop :=
  ∀ count ∈ unitFacilityCounts, 1 ≤ count

theorem unserved_unit_precludes_minimum_coverage (unitFacilityCounts : List Nat)
    (unserved : 0 ∈ unitFacilityCounts) : ¬ meetsMinimumFacilityCoverage unitFacilityCounts := by
  intro meets
  exact (by decide : ¬ (1 ≤ 0)) (meets 0 unserved)

example : meetsMinimumFacilityCoverage [1, 2] := by
  intro count member
  simp at member
  rcases member with rfl | rfl <;> decide

example : ¬ meetsMinimumFacilityCoverage [5, 0, 2] := by
  apply unserved_unit_precludes_minimum_coverage
  simp
```

</details>

### [淄博市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d)

索引公布日 2026-09-29。

> 第四十七条　本条例自2026年12月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [淄博市居家养老服务条例](原文/淄博市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f) | 47 | [13](淄博市居家养老服务条例.lean#L16) |
| [淄博市矛盾纠纷预防化解条例](原文/淄博市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d) | 47 | [47](施行日期.lean#L1) |
| [淄博市专利管理若干规定](原文/淄博市专利管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a) | 35 | — |
| [淄博市人民防空工程建设管理条例](原文/淄博市人民防空工程建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321) | 39 | — |
| [淄博市企业民主管理条例](原文/淄博市企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37) | 68 | — |
| [淄博市信息化条例](原文/淄博市信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a) | 32 | — |
| [淄博市全域公园城市建设管理条例](原文/淄博市全域公园城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b) | 57 | — |
| [淄博市公共场所禁止吸烟的规定](原文/淄博市公共场所禁止吸烟的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7) | 13 | — |
| [淄博市公共汽车客运管理条例](原文/淄博市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5) | 44 | — |
| [淄博市养犬管理条例](原文/淄博市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727) | 54 | — |
| [淄博市农业综合开发项目管护办法](原文/淄博市农业综合开发项目管护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f) | 21 | — |
| [淄博市制定地方性法规条例](原文/淄博市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb61755c1e016178ac225d006c) | 待核 | — |
| [淄博市国土绿化条例](原文/淄博市国土绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40) | 37 | — |
| [淄博市地下管线管理条例](原文/淄博市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511) | 56 | — |
| [淄博市地方史志工作条例](原文/淄博市地方史志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8) | 23 | — |
| [淄博市城乡建设档案管理条例](原文/淄博市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf) | 45 | — |
| [淄博市城乡规划管理办法](原文/淄博市城乡规划管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475) | 38 | — |
| [淄博市城市绿化条例](原文/淄博市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304) | 39 | — |
| [淄博市基本农田保护办法](原文/淄博市基本农田保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7) | 32 | — |
| [淄博市太河水库饮用水源地保护管理条例](原文/淄博市太河水库饮用水源地保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2) | 33 | — |
| [淄博市市容和环境卫生管理办法](原文/淄博市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5) | 40 | — |
| [淄博市市政基础设施管理条例](原文/淄博市市政基础设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124) | 48 | — |
| [淄博市志愿服务条例](原文/淄博市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685) | 32 | — |
| [淄博市户外广告设置和建筑物外立面保持整洁管理条例](原文/淄博市户外广告设置和建筑物外立面保持整洁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454) | 43 | — |
| [淄博市房地产开发经营管理条例](原文/淄博市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2) | 50 | — |
| [淄博市招标投标条例](原文/淄博市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2) | 65 | — |
| [淄博市散装水泥管理办法](原文/淄博市散装水泥管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4) | 21 | — |
| [淄博市文明行为促进条例](原文/淄博市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1058447154de) | 待核 | — |
| [淄博市文物保护管理办法](原文/淄博市文物保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967) | 39 | — |
| [淄博市新型墙体材料发展应用与民用建筑节能条例](原文/淄博市新型墙体材料发展应用与民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621) | 51 | — |
| [淄博市林木保护管理规定](原文/淄博市林木保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b) | 33 | — |
| [淄博市殡葬管理条例](原文/淄博市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45) | 37 | — |
| [淄博市水土保持条例](原文/淄博市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff) | 28 | — |
| [淄博市水资源保护管理条例](原文/淄博市水资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f) | 60 | — |
| [淄博市油区管理若干规定](原文/淄博市油区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669) | 23 | — |
| [淄博市消防条例](原文/淄博市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591) | 65 | — |
| [淄博市烟草专卖管理办法](原文/淄博市烟草专卖管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9) | 24 | — |
| [淄博市燃气管理条例](原文/淄博市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9) | 63 | — |
| [淄博市物业管理条例](原文/淄博市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837) | 88 | — |
| [淄博市生活饮用水卫生监督管理办法](原文/淄博市生活饮用水卫生监督管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a) | 41 | — |
| [淄博市生猪屠宰管理办法](原文/淄博市生猪屠宰管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c) | 31 | — |
| [淄博市田庄水库保护管理条例](原文/淄博市田庄水库保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7) | 24 | — |
| [淄博市电梯安全条例](原文/淄博市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd) | 59 | — |
| [淄博市禁止燃放烟花爆竹规定](原文/淄博市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766) | 26 | — |
| [淄博市节约能源条例](原文/淄博市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e) | 53 | — |
| [淄博市荣誉市民称号授予办法](原文/淄博市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1) | 11 | — |
| [淄博市萌山水库保护管理条例](原文/淄博市萌山水库保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d) | 28 | — |
| [淄博市院前医疗急救管理条例](原文/淄博市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730) | 47 | — |
| [淄博市陶瓷琉璃产业发展促进条例](原文/淄博市陶瓷琉璃产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64) | 27 | — |
| [淄博市黄河水资源节约集约利用办法](原文/淄博市黄河水资源节约集约利用办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f) | 20 | — |
