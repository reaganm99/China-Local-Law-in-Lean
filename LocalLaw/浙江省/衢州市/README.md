# 衢州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 27 件合计 **970 条**，0 件条数待核。已开始 21 件，含 20 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [衢州市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5)

2018年9月29日市人大常委会通过，11月30日省人大常委会批准，2019年5月1日起施行。

> 第十九条　电梯维护保养单位应当遵守下列规定：
> （一）定期对电梯进行维护保养，在电梯的显著位置载明近期电梯维护保养记录；
> （二）实施维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
> （三）不得设置技术障碍或者变相设置技术障碍，影响电梯的正常使用和维护保养；
> （四）不得转包、分包，或者变相转包、分包电梯维护保养业务；
> （五）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度；接到电梯困人故障报告后，城市建成区范围内应当在三十分钟内到达现场并实施救援，其他地区一般不得超过一小时；
> （六）法律、法规、规章、安全技术规范规定的其他要求。
> 鼓励维护保养单位采用信息管理技术对电梯维护保养质量和维护保养行为实施监控。
> 违反本条第一款第二项、第三项、第四项规定的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
> 违反本条第一款第一项、第五项，未定期对电梯进行维护保养，未制定应急救援预案、公布应急救援电话或者实行二十四小时值班制度的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。

[第 19 条 · 第一款第五项后段 · 查看 Lean 形式化](衢州市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第一款第五项。按接到困人故障报告起至到场并着手救援的整数秒数比较，
不将“其他地区一般不得超过一小时”绝对化，不判断特殊情形、救援是否完成或处罚。
原文对照 https://lawtext.github.io/regulations/%E6%B5%99%E6%B1%9F/2c90e5b9681cdbbd01683bef7f0809a5/ -/
def ordinaryWindow (builtUp : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if builtUp then 30 else 60) * 60

theorem distinctWindows (seconds : Nat) :
    (¬ ordinaryWindow true seconds ∧ ordinaryWindow false seconds) ↔
      1800 < seconds ∧ seconds ≤ 3600 := by
  simp [ordinaryWindow]

example : ordinaryWindow true 1800 := by simp [ordinaryWindow]
example : ¬ ordinaryWindow true 1801 ∧ ordinaryWindow false 1801 := by simp [ordinaryWindow]
```

</details>

### [衢州市碳账户建设和应用条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f)

索引公布日 2025-12-31。

> 第三十八条　本条例自2026年5月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [衢州市电梯安全条例](原文/衢州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5) | 27 | [19](衢州市电梯安全条例.lean#L11) |
| [衢州市信安湖保护条例](原文/衢州市信安湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L11) |
| [衢州市养犬管理条例](原文/衢州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b) | 32 | [第 15 条 · 期限余量](数值规则.lean#L24) |
| [衢州市农村住房建设管理条例](原文/衢州市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed) | 44 | [第 24 条 · 期限余量](数值规则.lean#L38) |
| [衢州市制定地方性法规条例](原文/衢州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009) | 58 | [第 48 条 · 期限余量](数值规则.lean#L51) |
| [衢州市南孔文化传承发展条例](原文/衢州市南孔文化传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L64) |
| [衢州市历史文化街区保护条例](原文/衢州市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722) | 44 | [第 17 条 · 期限余量](数值规则.lean#L77) |
| [衢州市围棋发展振兴条例](原文/衢州市围棋发展振兴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439) | 45 | [第 44 条 · 罚款区间](数值规则.lean#L91) |
| [衢州市国际花园城市促进条例](原文/衢州市国际花园城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b) | 55 | [第 51 条 · 罚款区间](数值规则.lean#L104) |
| [衢州市城市市容和环境卫生管理条例](原文/衢州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe) | 34 | [第 20 条 · 罚款区间](数值规则.lean#L117) |
| [衢州市城市绿化条例](原文/衢州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b) | 20 | [第 13 条 · 罚款区间](数值规则.lean#L131) |
| [衢州市居家养老服务条例](原文/衢州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L155) |
| [衢州市工业固体废物管理若干规定](原文/衢州市工业固体废物管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58) | 17 | [第 11 条 · 罚款区间](数值规则.lean#L168) |
| [衢州市市区电动自行车管理规定](原文/衢州市市区电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e) | 36 | [第 13 条 · 期限余量](数值规则.lean#L182) |
| [衢州市文明行为促进条例](原文/衢州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0) | 50 | [第 42 条 · 罚款区间](数值规则.lean#L198) |
| [衢州市残疾人社会服务条例](原文/衢州市残疾人社会服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e) | 29 | [第 28 条 · 罚款区间](数值规则.lean#L211) |
| [衢州市烟花爆竹经营燃放管理规定](原文/衢州市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8) | 24 | [第 17 条 · 罚款区间](数值规则.lean#L224) |
| [衢州市物业管理条例](原文/衢州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b) | 59 | [第 16 条 · 期限余量](数值规则.lean#L237) |
| [衢州市矛盾纠纷预防和多元化解条例](原文/衢州市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e) | 39 | [第 29 条 · 期限余量](数值规则.lean#L253) |
| [衢州市碳账户建设和应用条例](原文/衢州市碳账户建设和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f) | 38 | [38](施行日期.lean#L1) |
| [衢州市餐厨垃圾管理条例](原文/衢州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L267) |
| [衢州市人大代表联络站工作条例](原文/衢州市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9) | 26 | — |
| [衢州市优化涉企服务若干规定](原文/衢州市优化涉企服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e) | 35 | — |
| [衢州市城乡网格化服务管理条例](原文/衢州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b) | 26 | — |
| [衢州市海绵城市建设管理条例](原文/衢州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958) | 33 | — |
| [衢州市科创平台高质量发展条例](原文/衢州市科创平台高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e) | 36 | — |
| [衢州市职业教育校企合作促进条例](原文/衢州市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049) | 22 | — |
