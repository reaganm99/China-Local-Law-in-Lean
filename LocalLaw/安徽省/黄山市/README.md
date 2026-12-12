# 黄山市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **493 条**，1 件条数待核。已开始 15 件，含 56 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [黄山市传统名茶保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f)

国家库镜像公布日 2024-10-14，施行日 2025-01-01。

> 第十九条　市农业农村管理部门应当会同相关部门，建设黄山传统名茶数字化管理平台，包括茶园管理、产量核定、专用标识申领和转换、产地溯源等功能，实现黄山传统名茶种植、采摘、加工、包装、销售等全流程数字化、可追溯管理。
> 黄山传统名茶专用标识实行统一标识、分类编码、数量管控，实现使用主体、年份、产地、茶树品种和鲜叶采摘、加工等过程可追溯管理。黄山传统名茶专用标识的印制、申领、发放、使用、保管以及监督检查等具体管理办法由市农业农村管理部门另行制定。
> 黄山传统名茶包装销售的，应当在包装显著位置加贴黄山传统名茶专用标识，禁止转让、赠与、借用、冒用黄山传统名茶专用标识，禁止伪造、擅自制造黄山传统名茶专用标识或者销售伪造、擅自制造的黄山传统名茶专用标识。

[第 19 条 · 第三款（包装标识义务） · 查看 Lean 形式化](黄山市传统名茶保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 输入已确认属于条例保护的黄山传统名茶，仅判断包装显著位置的标识义务。
def markingCompliant (packagedForSale specialMarkOnPackaging conspicuous : Bool) : Prop :=
  packagedForSale = true → specialMarkOnPackaging = true ∧ conspicuous = true

theorem visibleMarkRequired {specialMarkOnPackaging conspicuous : Bool} :
    markingCompliant true specialMarkOnPackaging conspicuous ↔
      (specialMarkOnPackaging = true ∧ conspicuous = true) := by
  simp [markingCompliant]

example : markingCompliant true true true := by unfold markingCompliant; decide
example : ¬ markingCompliant true true false := by unfold markingCompliant; decide
example : ¬ markingCompliant true false true := by unfold markingCompliant; decide
example : markingCompliant false false false := by unfold markingCompliant; decide
```

</details>

### [黄山市屯溪老街历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68)

索引公布日 2025-05-28。

> 第二十八条　本条例自2025年9月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250901 day

theorem boundary : ¬ started 20250831 ∧ started 20250901 := by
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
| [黄山市传统名茶保护条例](原文/黄山市传统名茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f) | 26 | [19](黄山市传统名茶保护条例.lean#L11) · [第 21 条 · 罚款区间](条文补录001.lean#L125) · [第 22 条 · 罚款区间](条文补录001.lean#L138) · [第 23 条 · 罚款区间](条文补录001.lean#L151) · [第 26 条 · 施行日](条文补录001.lean#L164) |
| [歙县徽州古城保护条例](原文/歙县徽州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb) | 42 | [第 27 条 · 禁止行为](条文补录001.lean#L14) · [第 37 条 · 罚款区间](条文补录001.lean#L31) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L44) · [第 40 条 · 罚款区间](条文补录001.lean#L57) · [第 42 条 · 施行日](条文补录001.lean#L70) |
| [黄山市人民代表大会及其常务委员会立法程序规定](原文/黄山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18) | 34 | [第 26 条 · 期限余量](数值规则.lean#L24) · [第 27 条 · 日数余量](条文补录001.lean#L83) |
| [黄山市优化营商环境条例](原文/黄山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182) | 36 | [第 12 条 · 工作日数余量](条文补录001.lean#L97) · [第 13 条 · 期限余量](数值规则.lean#L37) · [第 36 条 · 施行日](条文补录001.lean#L112) |
| [黄山市养犬管理条例](原文/黄山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1) | 38 | [第 10 条 · 全部条件](条文补录001.lean#L177) · [第 11 条 · 工作日数余量](条文补录001.lean#L194) · [第 12 条 · 日数余量](条文补录001.lean#L207) · [第 14 条 · 日数余量](条文补录001.lean#L223) · [第 24 条 · 工作日数余量](条文补录001.lean#L238) · [第 25 条 · 期限余量](数值规则.lean#L51) · [第 30 条 · 罚款区间](条文补录001.lean#L252) · [第 33 条 · 罚款区间](条文补录001.lean#L266) |
| [黄山市农药安全管理条例](原文/黄山市农药安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb) | 29 | [第 22 条 · 罚款区间](数值规则.lean#L64) · [第 23 条 · 罚款区间](条文补录001.lean#L279) · [第 24 条 · 罚款区间](条文补录001.lean#L292) · [第 25 条 · 罚款区间](条文补录001.lean#L305) · [第 26 条 · 罚款区间](条文补录001.lean#L318) |
| [黄山市太平湖风景名胜区条例](原文/黄山市太平湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123) | 30 | [第 21 条 · 罚款区间](数值规则.lean#L77) · [第 22 条 · 罚款区间](条文补录001.lean#L331) · [第 23 条 · 罚款区间](条文补录001.lean#L344) · [第 24 条 · 罚款区间](条文补录001.lean#L357) · [第 25 条 · 罚款区间](条文补录001.lean#L377) · [第 27 条 · 罚款区间](条文补录001.lean#L390) |
| [黄山市实施《中华人民共和国非物质文化遗产法》办法](原文/黄山市实施《中华人民共和国非物质文化遗产法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d) | 29 | [第 11 条 · 期限余量](数值规则.lean#L90) · [第 27 条 · 任一情形](条文补录001.lean#L403) · [第 29 条 · 施行日](条文补录001.lean#L421) |
| [黄山市屯溪老街历史文化街区保护条例](原文/黄山市屯溪老街历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68) | 28 | [第 24 条 · 罚款区间](条文补录001.lean#L434) · [第 25 条 · 罚款区间](条文补录001.lean#L447) · [28](施行日期.lean#L1) |
| [黄山市徽州古建筑保护条例](原文/黄山市徽州古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031) | 28 | [第 18 条 · 禁止行为](条文补录001.lean#L460) · [第 22 条 · 罚款区间](数值规则.lean#L104) · [第 24 条 · 罚款区间](条文补录001.lean#L481) · [第 25 条 · 罚款区间](条文补录001.lean#L494) |
| [黄山市徽州文书档案保护条例](原文/黄山市徽州文书档案保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L117) |
| [黄山市文明行为促进条例](原文/黄山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6) | 33 | [第 12 条 · 禁止行为](条文补录001.lean#L507) · [第 14 条 · 禁止行为](条文补录001.lean#L523) · [第 29 条 · 罚款区间](条文补录001.lean#L542) · [第 30 条 · 罚款区间](数值规则.lean#L130) |
| [黄山市松材线虫病防治条例](原文/黄山市松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L143) · [第 21 条 · 罚款区间](条文补录001.lean#L555) · [第 22 条 · 罚款区间](条文补录001.lean#L568) |
| [黄山市民宿促进和管理条例](原文/黄山市民宿促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129) | 32 | [第 31 条 · 任一情形](条文补录001.lean#L581) · [第 32 条 · 施行日](条文补录001.lean#L599) |
| [齐云山风景名胜区保护管理条例](原文/齐云山风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59) | 28 | [第 18 条 · 禁止行为](条文补录001.lean#L612) · [第 19 条 · 禁止行为](条文补录001.lean#L634) · [第 20 条 · 罚款区间](条文补录001.lean#L651) · [第 21 条 · 罚款区间](条文补录001.lean#L664) · [第 22 条 · 罚款区间](条文补录001.lean#L678) · [第 23 条 · 罚款区间](数值规则.lean#L156) · [第 24 条 · 罚款区间](条文补录001.lean#L691) |
| [黄山市住宅小区物业管理条例](原文/黄山市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe9a7667529) | 待核 | — |
| [黄山市制止餐饮浪费行为条例](原文/黄山市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5) | 26 | — |
