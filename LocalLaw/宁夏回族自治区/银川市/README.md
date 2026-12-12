# 银川市地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **59 件**。其中 57 件合计 **1,992 条**，2 件条数待核。已开始 42 件，含 41 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [银川市电梯使用安全条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1)

2018年6月27日通过，2018年9月14日宁夏回族自治区人大常委会批准。

> 第二十四条  市场监督管理部门应当建立电梯使用安全投诉举报制度，公布投诉举报电话、信箱或者电子邮件地址，受理投诉举报，并在二十四小时内予以处理，在四十八小时内将处理结果告知投诉举报人。

[第 24 条 · 处理及告知时限 · 查看 Lean 形式化](银川市电梯使用安全条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsDeadlines (handlingHours noticeHours : Nat) : Prop :=
  handlingHours ≤ 24 ∧ noticeHours ≤ 48

theorem notice_at_deadline_iff (handlingHours : Nat) :
    meetsDeadlines handlingHours 48 ↔ handlingHours ≤ 24 := by
  simp [meetsDeadlines]

example : meetsDeadlines 24 48 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 24 49 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 25 48 := by unfold meetsDeadlines; decide
```

</details>

### [银川市志愿服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc)

索引公布日 2026-09-28。

> 第二十二条　本条例自2026年12月5日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261205 day

theorem boundary : ¬ started 20261204 ∧ started 20261205 := by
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
| [银川市电梯使用安全条例](原文/银川市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1) | 38 | [24](银川市电梯使用安全条例.lean#L15) |
| [银川市人民代表大会常务委员会讨论决定重大事项条例](原文/银川市人民代表大会常务委员会讨论决定重大事项条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804) | 18 | [第 10 条 · 期限余量](数值规则.lean#L11) |
| [银川市人民防空警报通信管理条例](原文/银川市人民防空警报通信管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L24) |
| [银川市促进非公有制经济发展条例](原文/银川市促进非公有制经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5) | 41 | [第 16 条 · 期限余量](数值规则.lean#L40) |
| [银川市停车场规划建设和车辆停放管理条例](原文/银川市停车场规划建设和车辆停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18) | 52 | [第 22 条 · 期限余量](数值规则.lean#L55) |
| [银川市全民健身条例](原文/银川市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb) | 47 | [第 25 条 · 期限余量](数值规则.lean#L70) |
| [银川市公共场所控制吸烟条例](原文/银川市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846) | 15 | [第 13 条 · 罚款区间](数值规则.lean#L83) |
| [银川市公共安全监控报警系统管理条例](原文/银川市公共安全监控报警系统管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150) | 32 | [第 16 条 · 期限余量](数值规则.lean#L98) |
| [银川市公共消火栓建设维护管理条例](原文/银川市公共消火栓建设维护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L112) |
| [银川市公园管理条例](原文/银川市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L129) |
| [银川市养犬管理条例](原文/银川市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d) | 44 | [第 14 条 · 期限余量](数值规则.lean#L142) |
| [银川市劳动保障监察条例](原文/银川市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89) | 37 | [第 23 条 · 期限余量](数值规则.lean#L158) |
| [银川市历史文化名城保护条例](原文/银川市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d) | 38 | [第 15 条 · 期限余量](数值规则.lean#L171) |
| [银川市古树名木保护管理条例](原文/银川市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7) | 27 | [第 20 条 · 罚款区间](数值规则.lean#L184) |
| [银川市噪声污染防治条例](原文/银川市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a) | 55 | [第 27 条 · 期限余量](数值规则.lean#L197) |
| [银川市地下管线管理条例](原文/银川市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5) | 35 | [第 13 条 · 期限余量](数值规则.lean#L212) |
| [银川市城乡规划条例](原文/银川市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c) | 49 | [第 18 条 · 期限余量](数值规则.lean#L225) |
| [银川市城市供水节水条例](原文/银川市城市供水节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c) | 58 | [第 37 条 · 期限余量](数值规则.lean#L239) |
| [银川市城市供热条例](原文/银川市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L252) |
| [银川市城市客运出租汽车管理条例](原文/银川市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36) | 30 | [第 8 条 · 期限余量](数值规则.lean#L265) |
| [银川市城市房地产开发经营管理条例](原文/银川市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be) | 46 | [第 36 条 · 期限余量](数值规则.lean#L278) |
| [银川市城市绿化管理条例](原文/银川市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L291) |
| [银川市市政设施管理条例](原文/银川市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6) | 52 | [第 47 条 · 罚款区间](数值规则.lean#L304) |
| [银川市建筑垃圾管理条例](原文/银川市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L318) |
| [银川市建筑节能管理条例](原文/银川市建筑节能管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L331) |
| [银川市志愿服务促进条例](原文/银川市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc) | 22 | [22](施行日期.lean#L1) |
| [银川市户外广告设施设置管理条例](原文/银川市户外广告设施设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be) | 43 | [第 11 条 · 期限余量](数值规则.lean#L344) |
| [银川市房地产经纪管理条例](原文/银川市房地产经纪管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c) | 24 | [第 5 条 · 期限余量](数值规则.lean#L357) |
| [银川市房屋租赁管理条例](原文/银川市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3) | 35 | [第 28 条 · 罚款区间](数值规则.lean#L370) |
| [银川市旅游促进条例](原文/银川市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L383) |
| [银川市智慧城市建设促进条例](原文/银川市智慧城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L396) |
| [银川市机动车排气污染防治条例](原文/银川市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L410) |
| [银川市水资源管理条例](原文/银川市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3) | 52 | [第 45 条 · 罚款区间](数值规则.lean#L423) |
| [银川市治理乱涂写乱刻画乱张贴办法](原文/银川市治理乱涂写乱刻画乱张贴办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc) | 11 | [第 9 条 · 罚款区间](数值规则.lean#L436) |
| [银川市海绵城市建设管理条例](原文/银川市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L449) |
| [银川市燃气管理条例](原文/银川市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781) | 53 | [第 14 条 · 期限余量](数值规则.lean#L462) |
| [银川市牌匾标识管理条例](原文/银川市牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4) | 15 | [第 13 条 · 罚款区间](数值规则.lean#L476) |
| [银川市物业管理条例](原文/银川市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a) | 76 | [第 21 条 · 期限余量](数值规则.lean#L492) |
| [银川市生活垃圾分类管理条例](原文/银川市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984) | 53 | [第 48 条 · 罚款区间](数值规则.lean#L506) |
| [银川市西夏陵世界文化遗产保护条例](原文/银川市西夏陵世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L519) |
| [银川市防空地下室建设和管理办法](原文/银川市防空地下室建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36) | 27 | [第 15 条 · 期限余量](数值规则.lean#L532) |
| [银川市餐厨垃圾管理条例](原文/银川市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434) | 38 | [第 28 条 · 罚款区间](数值规则.lean#L545) |
| [银川市中小学校幼儿园用地规划和保护条例](原文/银川市中小学校幼儿园用地规划和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc) | 28 | — |
| [银川市中小学生人身伤害事故防范与处理条例](原文/银川市中小学生人身伤害事故防范与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6) | 36 | — |
| [银川市人民代表大会及其常务委员会立法程序规定](原文/银川市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e) | 40 | — |
| [银川市全民义务植树条例](原文/银川市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be) | 21 | — |
| [银川市城市市容和环境卫生管理条例](原文/银川市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9) | 43 | — |
| [银川市城市更新条例](原文/银川市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062) | 37 | — |
| [银川市学生校外就餐休息场所卫生管理条例](原文/银川市学生校外就餐休息场所卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512) | 18 | — |
| [银川市政公用事业特许经营管理条例](原文/银川市政公用事业特许经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825e1946852) | 待核 | — |
| [银川市文明行为促进条例](原文/银川市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f) | 37 | — |
| [银川市流动人口服务管理条例](原文/银川市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e279992166) | 待核 | — |
| [银川市荣誉市民称号授予办法](原文/银川市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d) | 9 | — |
| [银川市行政执法责任制条例](原文/银川市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028) | 31 | — |
| [银川市贺兰山岩画保护条例](原文/银川市贺兰山岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02) | 29 | — |
| [银川市院前医疗急救服务条例](原文/银川市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6) | 34 | — |
| [银川市青年志愿服务条例](原文/银川市青年志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839) | 30 | — |
| [银川市预防和制止家庭暴力条例](原文/银川市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed) | 20 | — |
| [银川经济技术开发区条例](原文/银川经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9) | 21 | — |
