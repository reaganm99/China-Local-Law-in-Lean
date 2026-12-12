# 乌鲁木齐市地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **42 件**。其中 41 件合计 **1,420 条**，1 件条数待核。已开始 31 件，含 30 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [乌鲁木齐市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94)

按索引 2025-06-19 公布版本，2025-06-19 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作机构应当将法规草案发送有关机关、组织、市人民代表大会代表和自治区人民代表大会常务委员会有关工作机构征求意见。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](乌鲁木齐市制定地方性法规条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [乌鲁木齐市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1)

索引公布日 2025-12-15。

> 第三十条　本条例自2026年1月1日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [乌鲁木齐市制定地方性法规条例](原文/乌鲁木齐市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94) | 66 | [38](乌鲁木齐市制定地方性法规条例.lean#L13) |
| [乌鲁木齐市公共场所禁止吸烟规定](原文/乌鲁木齐市公共场所禁止吸烟规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622) | 14 | [第 8 条 · 罚款区间](数值规则.lean#L11) |
| [乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定](原文/乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095) | 13 | [第 11 条 · 罚款区间](数值规则.lean#L24) |
| [乌鲁木齐市公共文明行为条例](原文/乌鲁木齐市公共文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab) | 22 | [第 17 条 · 罚款区间](数值规则.lean#L37) |
| [乌鲁木齐市养犬管理条例](原文/乌鲁木齐市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564) | 45 | [第 30 条 · 期限余量](数值规则.lean#L50) |
| [乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定](原文/乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131) | 41 | [第 25 条 · 期限余量](数值规则.lean#L63) |
| [乌鲁木齐市地下综合管廊管理条例](原文/乌鲁木齐市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L76) |
| [乌鲁木齐市城乡规划管理条例](原文/乌鲁木齐市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea) | 55 | [第 20 条 · 期限余量](数值规则.lean#L91) |
| [乌鲁木齐市城市供水用水条例](原文/乌鲁木齐市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb) | 57 | [第 27 条 · 期限余量](数值规则.lean#L106) |
| [乌鲁木齐市城市市容和环境卫生管理条例](原文/乌鲁木齐市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079) | 48 | [第 43 条 · 罚款区间](数值规则.lean#L119) |
| [乌鲁木齐市城市排水管理条例](原文/乌鲁木齐市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L132) |
| [乌鲁木齐市城市热力管理条例](原文/乌鲁木齐市城市热力管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136) | 59 | [第 23 条 · 期限余量](数值规则.lean#L145) |
| [乌鲁木齐市城市管理行政综合执法条例](原文/乌鲁木齐市城市管理行政综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9) | 33 | [第 18 条 · 期限余量](数值规则.lean#L159) |
| [乌鲁木齐市城市绿化条例](原文/乌鲁木齐市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L172) |
| [乌鲁木齐市城市节约用水管理条例](原文/乌鲁木齐市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L185) |
| [乌鲁木齐市城市道路管理条例](原文/乌鲁木齐市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110) | 27 | [第 20 条 · 罚款区间](数值规则.lean#L198) |
| [乌鲁木齐市客运出租汽车管理条例](原文/乌鲁木齐市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1) | 30 | [30](施行日期.lean#L1) |
| [乌鲁木齐市居家养老服务条例](原文/乌鲁木齐市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L215) |
| [乌鲁木齐市建筑节能管理条例](原文/乌鲁木齐市建筑节能管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f) | 43 | [第 10 条 · 期限余量](数值规则.lean#L228) |
| [乌鲁木齐市户外广告设施设置管理条例](原文/乌鲁木齐市户外广告设施设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L242) |
| [乌鲁木齐市投资环境保障条例](原文/乌鲁木齐市投资环境保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48) | 68 | [第 58 条 · 期限余量](数值规则.lean#L260) |
| [乌鲁木齐市机动车停车场管理条例](原文/乌鲁木齐市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7) | 39 | [第 18 条 · 期限余量](数值规则.lean#L273) |
| [乌鲁木齐市机动车和非道路移动机械排气污染防治条例](原文/乌鲁木齐市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1) | 36 | [第 28 条 · 罚款区间](数值规则.lean#L294) |
| [乌鲁木齐市水资源管理条例](原文/乌鲁木齐市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L307) |
| [乌鲁木齐市消防条例](原文/乌鲁木齐市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L320) |
| [乌鲁木齐市物业管理条例](原文/乌鲁木齐市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4) | 68 | [第 18 条 · 期限余量](数值规则.lean#L334) |
| [乌鲁木齐市节约用水管理条例](原文/乌鲁木齐市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06) | 45 | [第 12 条 · 期限余量](数值规则.lean#L347) |
| [乌鲁木齐市轨道交通管理条例](原文/乌鲁木齐市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d) | 36 | [第 21 条 · 期限余量](数值规则.lean#L361) |
| [乌鲁木齐市道路交通安全管理条例](原文/乌鲁木齐市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6) | 27 | [第 21 条 · 罚款区间](数值规则.lean#L375) |
| [乌鲁木齐市邮政管理条例](原文/乌鲁木齐市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef) | 30 | [第 23 条 · 期限余量](数值规则.lean#L388) |
| [乌鲁木齐市防雷减灾管理条例](原文/乌鲁木齐市防雷减灾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L402) |
| [乌鲁木齐市人大常委会讨论、决定重大事项](原文/乌鲁木齐市人大常委会讨论、决定重大事项.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f) | 14 | — |
| [乌鲁木齐市人民代表大会代表建议、批评、意见办理规则](原文/乌鲁木齐市人民代表大会代表建议、批评、意见办理规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd) | 25 | — |
| [乌鲁木齐市人民代表大会代表议案处理办法](原文/乌鲁木齐市人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b) | 19 | — |
| [乌鲁木齐市国防教育条例](原文/乌鲁木齐市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e) | 20 | — |
| [乌鲁木齐市城市道路照明设施管理条例](原文/乌鲁木齐市城市道路照明设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f) | 1 | — |
| [乌鲁木齐市查处违法建筑条例](原文/乌鲁木齐市查处违法建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f289f6091) | 待核 | — |
| [乌鲁木齐市突发公共卫生事件应急条例](原文/乌鲁木齐市突发公共卫生事件应急条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297) | 49 | — |
| [乌鲁木齐市高新技术产业开发区管理条例](原文/乌鲁木齐市高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a) | 32 | — |
| [乌鲁木齐甘泉堡经济技术开发区（工业区）条例](原文/乌鲁木齐甘泉堡经济技术开发区（工业区）条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b) | 26 | — |
| [乌鲁木齐经济技术开发区管理条例](原文/乌鲁木齐经济技术开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665) | 21 | — |
| [乌鲁木齐高新技术产业开发区管理条例](原文/乌鲁木齐高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d) | 23 | — |
