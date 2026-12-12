# 苏州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **71 件**。其中 70 件合计 **2,856 条**，1 件条数待核。已开始 49 件，含 49 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [苏州市供水条例](https://www.suzhou.gov.cn/szsrmzf/gbdfxfg/202101/beb8ccb375834edf8729e9df73e0b140.shtml)

2020年10月28日市人大常委会通过，11月27日省人大常委会批准，2021年3月22日起施行。

> 第二十四条　供水设施的保护范围为：
> （一）直径一千毫米以上的供水管（含原水管）中心线两侧各五米；
> （二）直径五百毫米以上不足一千毫米的供水管中心线两侧各二米；
> （三）直径一百毫米以上不足五百毫米的供水管中心线两侧各一米；
> （四）直径一百毫米以下的供水管中心线两侧各五百毫米；
> （五）窨井、阀门、消火栓、伸缩器、计量仪表（箱）外一米；
> （六）结算水表、排水阀、排气阀等其他管线附属设施四周五百毫米。
> 公共管廊（管井）内供水设施的保护范围另有规定的，从其规定。
> 在保护范围内，任何单位和个人不得从事法律、法规禁止的危害供水设施安全的活动。

[第 24 条 · 第一款第三、四项 · 查看 Lean 形式化](苏州市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第一款第三、四项。只看普通供水管，假定没有适用第二款的
公共管廊（管井）特别规定。直径、到中心线的距离均用精确整毫米表示。
将“以上”“以下”及保护距离的边界按包含端点处理，未选择哪一项优先。 -/
def third (diameter : Nat) : Prop := 100 ≤ diameter ∧ diameter < 500
def fourth (diameter : Nat) : Prop := diameter ≤ 100

theorem sharedDiameter (diameter : Nat) :
    (third diameter ∧ fourth diameter) ↔ diameter = 100 := by
  unfold third fourth
  omega

/-- 两个管径条件同时满足，但两种保护距离得出不同判断。 -/
def different (diameter distance : Nat) : Prop :=
  third diameter ∧ fourth diameter ∧ ¬ (distance ≤ 1000 ↔ distance ≤ 500)

theorem differentCoverage (d r : Nat) :
    different d r ↔ d = 100 ∧ 500 < r ∧ r ≤ 1000 := by
  unfold different third fourth
  omega

example : different 100 750 := by simp [different, third, fourth]
example : ¬ different 100 500 := by simp [different]
```

</details>

> 第三十二条　用户或者供水企业对结算水表计量有异议，提出由计量部门进行检定的，另一方应当予以配合。送检期间，供水企业应当提供替换水表。
> 送检水表经计量部门检定，符合国家标准的，检验和更换费用由提出异议方承担；不符合国家标准的，由供水企业承担并负责更换水表。对发生异议前最近一个抄表周期的用水量，由供水企业根据检定结果计算用水量后追收或者退还水费。
> 插卡式水表、远传表的读数与其机械表不一致的，以机械表读数为准核定水量并结算水费。

[第 32 条 · 第二款前半段 · 查看 Lean 形式化](苏州市供水条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第二款。异议方为用户或供水企业之一，水表已经计量部门检定。
仅分配检验和更换费用，未涉及检定后追收或退还的水费。 -/
inductive Party where
  | customer
  | supplier
  deriving DecidableEq

def costs (objector : Party) (meetsStandard : Bool) : Party :=
  if meetsStandard then objector else .supplier

theorem supplierAlwaysPays (objector : Party) :
    (∀ result, costs objector result = .supplier) ↔ objector = .supplier := by
  constructor
  · intro h
    exact h true
  · rintro rfl result
    cases result <;> rfl

example : costs .customer false = .supplier := rfl
```

</details>

### [苏州市阳澄湖水源水质保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95)

索引公布日 2026-10-16。

> 第三十六条　本条例自2026年12月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [苏州市供水条例](原文/苏州市供水条例.md) | [法源](https://www.suzhou.gov.cn/szsrmzf/gbdfxfg/202101/beb8ccb375834edf8729e9df73e0b140.shtml) | 44 | [24](苏州市供水条例.lean#L11) · [32](苏州市供水条例.lean#L46) |
| [苏州园林保护和管理条例](原文/苏州园林保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L11) |
| [苏州国家历史文化名城保护条例](原文/苏州国家历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312) | 49 | [第 16 条 · 期限余量](数值规则.lean#L24) |
| [苏州市中小学生人身伤害事故预防与处理条例](原文/苏州市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17) | 38 | [第 24 条 · 期限余量](数值规则.lean#L37) |
| [苏州市乡村建设条例](原文/苏州市乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0) | 62 | [第 45 条 · 期限余量](数值规则.lean#L52) |
| [苏州市人民代表大会代表议案工作条例](原文/苏州市人民代表大会代表议案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4) | 27 | [第 20 条 · 期限余量](数值规则.lean#L66) |
| [苏州市优化营商环境条例](原文/苏州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03) | 63 | [第 14 条 · 期限余量](数值规则.lean#L79) |
| [苏州市住宅区物业管理条例](原文/苏州市住宅区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d) | 86 | [第 47 条 · 期限余量](数值规则.lean#L94) |
| [苏州市公共汽车客运管理条例](原文/苏州市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b) | 57 | [第 54 条 · 罚款区间](数值规则.lean#L107) |
| [苏州市公路条例](原文/苏州市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4) | 43 | [第 40 条 · 罚款区间](数值规则.lean#L120) |
| [苏州市养犬管理条例](原文/苏州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634) | 42 | [第 16 条 · 期限余量](数值规则.lean#L133) |
| [苏州市内河交通安全管理条例](原文/苏州市内河交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L146) |
| [苏州市出租房屋居住安全管理条例](原文/苏州市出租房屋居住安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L161) |
| [苏州市制定地方性法规条例](原文/苏州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5) | 72 | [第 52 条 · 期限余量](数值规则.lean#L174) |
| [苏州市古城墙保护条例](原文/苏州市古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L187) |
| [苏州市古建筑保护条例](原文/苏州市古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L201) |
| [苏州市古村落保护条例](原文/苏州市古村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b) | 34 | [第 14 条 · 期限余量](数值规则.lean#L218) |
| [苏州市古树名木保护管理条例](原文/苏州市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54) | 20 | [第 8 条 · 期限余量](数值规则.lean#L231) |
| [苏州市地名管理条例](原文/苏州市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac) | 39 | [第 14 条 · 期限余量](数值规则.lean#L246) |
| [苏州市城市市容和环境卫生管理条例](原文/苏州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682) | 53 | [第 47 条 · 罚款区间](数值规则.lean#L259) |
| [苏州市城市绿化条例](原文/苏州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L272) |
| [苏州市大运河文化保护传承利用条例](原文/苏州市大运河文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff) | 42 | [第 20 条 · 期限余量](数值规则.lean#L285) |
| [苏州市安全生产条例](原文/苏州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524) | 50 | [第 47 条 · 罚款区间](数值规则.lean#L300) |
| [苏州市实施《中华人民共和国文物保护法》办法](原文/苏州市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60) | 28 | [第 9 条 · 期限余量](数值规则.lean#L313) |
| [苏州市客运出租汽车管理条例](原文/苏州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L330) |
| [苏州市居家养老服务条例](原文/苏州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L343) |
| [苏州市市政设施管理条例](原文/苏州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d) | 56 | [第 52 条 · 罚款区间](数值规则.lean#L356) |
| [苏州市房屋使用安全管理条例](原文/苏州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90) | 48 | [第 35 条 · 期限余量](数值规则.lean#L369) |
| [苏州市排水管理条例](原文/苏州市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728) | 29 | [第 13 条 · 期限余量](数值规则.lean#L383) |
| [苏州市教育督导条例](原文/苏州市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b) | 24 | [第 19 条 · 期限余量](数值规则.lean#L397) |
| [苏州市文明行为促进条例](原文/苏州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L411) |
| [苏州市旅游条例](原文/苏州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L424) |
| [苏州市河道管理条例](原文/苏州市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L437) |
| [苏州市洞庭山碧螺春茶保护条例](原文/苏州市洞庭山碧螺春茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L454) |
| [苏州市消防条例](原文/苏州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef) | 49 | [第 19 条 · 期限余量](数值规则.lean#L468) |
| [苏州市湿地保护条例](原文/苏州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L483) |
| [苏州市生态补偿条例](原文/苏州市生态补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c) | 24 | [第 14 条 · 期限余量](数值规则.lean#L496) |
| [苏州市生活垃圾分类管理条例](原文/苏州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6) | 55 | [第 52 条 · 罚款区间](数值规则.lean#L512) |
| [苏州市电梯安全条例](原文/苏州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0) | 46 | [第 29 条 · 期限余量](数值规则.lean#L525) |
| [苏州市禁止开山采石条例](原文/苏州市禁止开山采石条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786) | 14 | [第 11 条 · 罚款区间](数值规则.lean#L540) |
| [苏州市禁止燃放烟花爆竹条例](原文/苏州市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L553) |
| [苏州市禁止猎捕陆生野生动物条例](原文/苏州市禁止猎捕陆生野生动物条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5) | 12 | [第 11 条 · 罚款区间](数值规则.lean#L566) |
| [苏州市节约用水条例](原文/苏州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L579) |
| [苏州市轨道交通条例](原文/苏州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907) | 59 | [第 33 条 · 期限余量](数值规则.lean#L592) |
| [苏州市道路交通安全条例](原文/苏州市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604) | 57 | [第 24 条 · 期限余量](数值规则.lean#L607) |
| [苏州市道路运输条例](原文/苏州市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L626) |
| [苏州市长江防洪工程管理条例](原文/苏州市长江防洪工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L639) |
| [苏州市阳澄湖水源水质保护条例](原文/苏州市阳澄湖水源水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95) | 36 | [36](施行日期.lean#L1) |
| [苏州市非物质文化遗产保护条例](原文/苏州市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L652) |
| [苏州市专业技术人员继续教育条例](原文/苏州市专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597) | 19 | — |
| [苏州市中小学生心理健康促进条例](原文/苏州市中小学生心理健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853) | 45 | — |
| [苏州市人工智能产业发展和应用促进条例](原文/苏州市人工智能产业发展和应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40) | 61 | — |
| [苏州市人民代表大会常务委员会关于执法检查的规定](原文/苏州市人民代表大会常务委员会关于执法检查的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778) | 18 | — |
| [苏州市低空经济促进条例](原文/苏州市低空经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f) | 56 | — |
| [苏州市城乡规划条例](原文/苏州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf1c8b390fff) | 待核 | — |
| [苏州市城市更新条例](原文/苏州市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c) | 49 | — |
| [苏州市基层法治建设条例](原文/苏州市基层法治建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75) | 42 | — |
| [苏州市太湖生态岛条例](原文/苏州市太湖生态岛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6) | 35 | — |
| [苏州市妇女权益保障条例](原文/苏州市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150) | 43 | — |
| [苏州市市民体育健身条例](原文/苏州市市民体育健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0) | 25 | — |
| [苏州市平安建设条例](原文/苏州市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4) | 51 | — |
| [苏州市慈善促进条例](原文/苏州市慈善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f) | 31 | — |
| [苏州市数据条例](原文/苏州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b) | 70 | — |
| [苏州市昆曲保护条例](原文/苏州市昆曲保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba) | 16 | — |
| [苏州市智能车联网发展促进条例](原文/苏州市智能车联网发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef) | 44 | — |
| [苏州市档案条例](原文/苏州市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff) | 44 | — |
| [苏州市献血条例](原文/苏州市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060) | 38 | — |
| [苏州市知识产权保护与促进条例](原文/苏州市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a) | 38 | — |
| [苏州市科技创新促进条例](原文/苏州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7) | 70 | — |
| [苏州市精神卫生条例](原文/苏州市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f) | 47 | — |
| [苏州市终身学习促进条例](原文/苏州市终身学习促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8) | 43 | — |
