# 岳阳市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **463 条**，0 件条数待核。已开始 16 件，含 86 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [岳阳市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792&fileId=&type=&title=%E5%B2%B3%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E6%9D%A1%E4%BE%8B)

2024-09-30公布，自2024-12-01施行。

> 第九条　重点管理区内的养犬人携犬只外出时，应当遵守下列规定：
> （三）不得携犬只乘坐大型公共交通工具，乘坐出租类汽车等小型公共交通工具时，应当经驾驶人、同乘人员同意；

[第 9 条 · 第三项（含条首） · 查看 Lean 形式化](岳阳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 前提是该犬只及携犬活动适用本项。此处只判断本项的乘车约束。
inductive Transit where
  | largePublic
  | smallPublic

def meetsTransitRule (vehicle : Transit) (driverConsents allOtherPassengersConsent : Bool) :
    Prop :=
  match vehicle with
  | .largePublic => False
  | .smallPublic => driverConsents = true ∧ allOtherPassengersConsent = true

theorem smallTransitRequiresConsent (driverConsents allOtherPassengersConsent : Bool) :
    meetsTransitRule .smallPublic driverConsents allOtherPassengersConsent ↔
      driverConsents = true ∧ allOtherPassengersConsent = true := by
  rfl

example : meetsTransitRule .smallPublic true true := ⟨rfl, rfl⟩
example : ¬ meetsTransitRule .smallPublic true false := by
  simp [meetsTransitRule]
example : ¬ meetsTransitRule .largePublic true true := by
  simp [meetsTransitRule]
```

</details>

### [岳阳市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc)

索引公布日 2026-02-03。

> 第三十四条　本条例自2026年5月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [岳阳市养犬管理条例](原文/岳阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792&fileId=&type=&title=%E5%B2%B3%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E6%9D%A1%E4%BE%8B) | 15 | [第 5 条 · 日数余量](条文补录001.lean#L121) · [第 7 条 · 日数余量](条文补录001.lean#L137) · [9](岳阳市养犬管理条例.lean#L11) · [第 13 条 · 罚款上限](条文补录101.lean#L74) · [第 15 条 · 施行日](条文补录001.lean#L153) |
| [岳阳历史文化名城保护条例](原文/岳阳历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2) | 37 | [第 20 条 · 数量上限](条文补录101.lean#L13) · [第 21 条 · 数量上限](条文补录101.lean#L24) |
| [岳阳市东洞庭湖国家级自然保护区条例](原文/岳阳市东洞庭湖国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c) | 41 | [第 19 条 · 义务](行为规范001.lean#L23) · [第 33 条 · 义务](行为规范001.lean#L27) · [第 36 条 · 罚款区间](条文补录001.lean#L14) · [第 37 条 · 罚款区间](条文补录001.lean#L30) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 41 条 · 施行日](条文补录001.lean#L50) |
| [岳阳市人民代表大会及其常务委员会制定地方性法规条例](原文/岳阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2) | 53 | [第 7 条 · 义务](行为规范001.lean#L34) · [第 17 条 · 过半数](条文补录101.lean#L35) · [第 29 条 · 数量下限](条文补录101.lean#L48) · [第 33 条 · 过半数](条文补录101.lean#L59) · [第 35 条 · 期限余量](数值规则.lean#L24) · [第 36 条 · 日数余量](条文补录001.lean#L63) · [第 39 条 · 日数余量](条文补录001.lean#L78) |
| [岳阳市住宅物业管理若干规定](原文/岳阳市住宅物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f) | 15 | [第 6 条 · 期限余量](数值规则.lean#L37) · [第 9 条 · 义务](行为规范001.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L45) · [第 12 条 · 义务](行为规范001.lean#L49) · [第 13 条 · 罚款区间](条文补录001.lean#L91) · [第 15 条 · 施行日](条文补录001.lean#L108) |
| [岳阳市农村村民住房建设管理条例](原文/岳阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb) | 33 | [第 7 条 · 义务](行为规范001.lean#L56) · [第 8 条 · 期限余量](数值规则.lean#L55) · [第 10 条 · 义务](行为规范001.lean#L60) · [第 15 条 · 任一情形](条文补录001.lean#L166) · [第 16 条 · 工作日数余量](条文补录001.lean#L186) · [第 18 条 · 工作日数余量](条文补录001.lean#L202) · [第 19 条 · 义务](行为规范001.lean#L64) · [第 21 条 · 工作日数余量](条文补录001.lean#L215) · [第 25 条 · 义务](行为规范001.lean#L68) · [第 28 条 · 任一情形](条文补录001.lean#L228) · [第 30 条 · 日数余量](条文补录001.lean#L246) |
| [岳阳市危险货物道路运输站场管理规定](原文/岳阳市危险货物道路运输站场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce) | 10 | [第 6 条 · 数量下限](条文补录101.lean#L91) |
| [岳阳市城市地下管线管理条例](原文/岳阳市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc) | 34 | [第 8 条 · 义务](行为规范001.lean#L75) · [第 9 条 · 义务](行为规范001.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L83) · [第 27 条 · 义务](行为规范001.lean#L87) · [第 28 条 · 义务](行为规范001.lean#L91) · [第 30 条 · 罚款区间](条文补录001.lean#L259) · [第 31 条 · 罚款区间](条文补录001.lean#L272) · [第 32 条 · 罚款区间](条文补录001.lean#L285) · [34](施行日期.lean#L1) |
| [岳阳市城市规划区山体水体保护条例](原文/岳阳市城市规划区山体水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd) | 28 | [第 9 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 期限余量](数值规则.lean#L69) · [第 13 条 · 义务](行为规范001.lean#L102) · [第 24 条 · 义务](行为规范001.lean#L106) |
| [岳阳市居家养老服务条例](原文/岳阳市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5) | 26 | [第 16 条 · 义务](行为规范001.lean#L113) · [第 18 条 · 义务](行为规范001.lean#L117) · [第 19 条 · 比例下限](条文补录101.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L121) · [第 23 条 · 义务](行为规范001.lean#L125) · [第 26 条 · 施行日](条文补录001.lean#L298) |
| [岳阳市扬尘污染防治条例](原文/岳阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8) | 38 | [第 12 条 · 义务](行为规范001.lean#L132) · [第 15 条 · 义务](行为规范001.lean#L136) · [第 16 条 · 义务](行为规范001.lean#L140) · [第 30 条 · 罚款区间](条文补录001.lean#L311) · [第 31 条 · 罚款区间](条文补录001.lean#L327) · [第 32 条 · 罚款区间](数值规则.lean#L85) · [第 33 条 · 罚款区间](条文补录001.lean#L343) · [第 34 条 · 任一情形](条文补录001.lean#L356) |
| [岳阳市政府投资建设领域反铺张浪费规定](原文/岳阳市政府投资建设领域反铺张浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931) | 12 | [第 3 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) |
| [岳阳市文明行为促进条例](原文/岳阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace) | 43 | [第 6 条 · 义务](行为规范001.lean#L147) · [第 27 条 · 罚款区间](条文补录001.lean#L372) · [第 28 条 · 罚款区间](条文补录001.lean#L386) · [第 29 条 · 罚款区间](条文补录001.lean#L399) · [第 30 条 · 罚款区间](条文补录001.lean#L412) · [第 33 条 · 罚款区间](条文补录001.lean#L429) · [第 34 条 · 罚款区间](数值规则.lean#L98) · [第 35 条 · 罚款区间](条文补录001.lean#L442) · [第 36 条 · 罚款区间](条文补录001.lean#L455) |
| [岳阳市机动车停车条例](原文/岳阳市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790) | 41 | [第 14 条 · 义务](行为规范001.lean#L154) · [第 36 条 · 罚款区间](数值规则.lean#L111) · [第 39 条 · 罚款区间](条文补录001.lean#L468) |
| [岳阳市樟树港辣椒保护条例](原文/岳阳市樟树港辣椒保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c) | 15 | [第 3 条 · 义务](行为规范001.lean#L161) · [第 4 条 · 义务](行为规范001.lean#L165) · [第 5 条 · 义务](行为规范001.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L173) · [第 10 条 · 义务](行为规范001.lean#L177) · [第 13 条 · 义务](行为规范001.lean#L181) · [第 14 条 · 罚款区间](数值规则.lean#L124) · [第 15 条 · 施行日](条文补录001.lean#L481) |
| [岳阳市铁山水库饮用水水源保护条例](原文/岳阳市铁山水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652) | 22 | [第 10 条 · 禁止行为](条文补录001.lean#L494) · [第 15 条 · 义务](行为规范001.lean#L188) · [第 17 条 · 罚款区间](条文补录001.lean#L513) · [第 18 条 · 罚款区间](条文补录001.lean#L526) · [第 19 条 · 罚款区间](数值规则.lean#L139) · [第 22 条 · 施行日](条文补录001.lean#L539) |
