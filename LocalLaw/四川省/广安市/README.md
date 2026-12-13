# 广安市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **491 条**，0 件条数待核。已开始 12 件，含 447 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [广安市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307)

按索引 2025-04-09 公布版本，2025-05-01 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表和市人民政府、市监察委员会、市中级人民法院、市人民检察院、各县（市、区）人民代表大会常务委员会、有关部门、组织、基层立法联系点、专家等征求意见。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](广安市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [广安市公共餐具饮具消毒管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385)

索引公布日 2020-10-13，施行日 2021-01-01。

> 第一条　为了规范公共餐具、饮具清洗消毒管理，保障食品安全和公众身体健康、安全，根据《中华人民共和国食品安全法》《中华人民共和国传染病防治法》《四川省食品小作坊、小经营店及摊贩管理条例》等法律法规，结合广安市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范管理、保障食品安全及公众健康安全作为并列目标。 -/
def art1 (standardizesManagement protectsFoodSafety protectsPublicHealthAndSafety : Bool) : Bool :=
  standardizesManagement && protectsFoodSafety && protectsPublicHealthAndSafety
theorem art1AllConditions : art1 true true true = true := by decide
example : art1 true true true = true := by decide
example : art1 false true true = false := by decide
```

</details>

> 第四条　市、县级人民政府统一领导、组织、协调本行政区域的公共餐具饮具清洗消毒监督管理工作及其突发公共卫生事件应对工作，建立健全监督管理协调机制和信息共享机制。
> 市、县级人民政府应当将餐具饮具集中消毒服务行业发展纳入国民经济和社会发展规划、健康产业专项规划，在选址、用地、入驻产业园区等方面给予支持，指导、协调、扶持其优先发展。

[第 4 条 · 监管协调 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管协调。市县统一协调工作应建立协调及信息共享机制。 -/
def art4 (municipalOrCountyCoordination mechanismsEstablished : Bool) : Bool :=
  !municipalOrCountyCoordination || mechanismsEstablished
theorem art4TriggeredDuty : art4 true false = false := by decide
example : art4 true true = true := by decide
example : art4 true false = false := by decide
```

</details>

> 第六条　本条例规定的本市行政区域内公共餐具、饮具清洗消毒管理工作及其突发公共卫生事件应对工作所需经费，由同级人民政府予以保障，依法列入同级预算。

[第 6 条 · 同级预算 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级预算。管理和应对经费由同级政府保障并依法列入同级预算。 -/
def art6 (coveredExpense sameLevelBudget : Bool) : Bool :=
  !coveredExpense || sameLevelBudget
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide
```

</details>

> 第二十三条　市、县级卫生行政、食品安全监督管理部门应当按照年度监督管理计划，制定实施方案，组织开展公共餐具、饮具清洗消毒监督检查工作，加强日常监督检查，对清洗、消毒卫生安全风险较高的餐具饮具集中消毒服务单位和餐饮服务提供者进行重点监督，依法查处违法行为。

[第 23 条 · 年度监督管理 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度监督管理。市县相关部门依年度计划制定实施方案并组织监督检查。 -/
def art23 (annualOversight planImplementedAndChecksOrganized : Bool) : Bool :=
  !annualOversight || planImplementedAndChecksOrganized
theorem art23TriggeredDuty : art23 true false = false := by decide
example : art23 true true = true := by decide
example : art23 true false = false := by decide
```

</details>

> 第二十八条　市、县级卫生行政、食品安全监督管理部门应当建立公共餐具饮具清洗消毒卫生安全信用档案，记录日常监督检查结果、违法行为查处等情况，依法向社会公布并实时更新；对有不良信用记录的餐具饮具集中消毒服务单位、餐饮服务提供者增加监督检查频次。

[第 28 条 · 信用档案 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用档案。不良信用记录触发增加监督检查频次。 -/
def art28 (adverseCreditRecord increasedChecks : Bool) : Bool :=
  !adverseCreditRecord || increasedChecks
theorem art28TriggeredDuty : art28 true false = false := by decide
example : art28 true true = true := by decide
example : art28 true false = false := by decide
```

</details>

> 第三十条　国家机关及其工作人员违反本条例规定，有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和其他直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任：
> （一）依法应当受理的指导、登记、投诉、举报不受理，或者不依法处理的；
> （二）未将公共餐具、饮具清洗消毒的监督管理纳入食品安全年度监督管理计划，或者未将公共餐具、饮具清洗消毒突发公共卫生事件应对纳入食品安全事故应急预案的；
> （三）未制定食品安全实施方案，或者未组织开展监督检查工作的；
> （四）未建立抽查考核制度，或者未开展随机抽查考核的；
> （五）未对监督检查有关技术资料进行保密，造成失密、泄密的；
> （六）未履行卫生安全教育和管理职责，或者对餐具、饮具集中消毒服务单位和餐饮服务提供者免检的；
> （七）未建立抽样检验制度，或者未组织开展抽样检验的；
> （八）未建立安全信用档案的；
> （九）未建立协调配合机制，或者未实现信息互通、共享的；
> （十）在开展指导工作、抽查考核、抽样检验中违规收取费用的；
> （十一）未按规定进行信息公开的；
> （十二）故意损坏、擅自处理或者侵占当事人财物的；
> （十三）其他滥用职权、玩忽职守或者徇私舞弊的。

[第 30 条 · 机关履职 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关履职。不依法受理依法应当受理的事项时由有权机关责令改正。 -/
def art30 (requiredIntakeUnlawfullyRefused orderedCorrection : Bool) : Bool :=
  !requiredIntakeUnlawfullyRefused || orderedCorrection
theorem art30TriggeredDuty : art30 true false = false := by decide
example : art30 true true = true := by decide
example : art30 true false = false := by decide
```

</details>

> 第三十五条　违反本条例规定，公共餐具饮具清洗消毒活动中餐厨垃圾处理、污水处理不符合规定的，对违法行为人依照《广安市市容环境卫生条例》《广安市城乡污水处理条例》有关规定处罚。

[第 35 条 · 处罚转介 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚转介。垃圾或污水处理违规适用所列市容环境卫生及城乡污水处理条例的有关规定。 -/
def art35 (wasteOrWastewaterViolation referredToRelevantOrdinances : Bool) : Bool :=
  !wasteOrWastewaterViolation || referredToRelevantOrdinances
theorem art35TriggeredDuty : art35 true false = false := by decide
example : art35 true true = true := by decide
example : art35 true false = false := by decide
```

</details>

> 第三十七条　本条例所称群体性聚餐的专业加工服务者，是指应举办者要求上门提供宴席加工服务活动以及承办者采取远程制作加工与现场加工相结合从事群体性聚餐加工服务活动的团队或者个人，如"坝坝宴一条龙"、"家宴服务队"、流动厨师等。

[第 37 条 · 服务者认定 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务者认定。上门加工与远程制作结合现场加工分别为条文列明的服务方式。 -/
def art37 (onSiteAtRequest remoteAndOnSite : Bool) : Bool :=
  onSiteAtRequest || remoteAndOnSite
theorem groupMealServiceModes : art37 false true = true := by decide
example : art37 true false = true := by decide
example : art37 false false = false := by decide
```

</details>

### [广安市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a)

索引公布日 2019-12-03，施行日 2020-01-01。

> 第三条　城市绿化坚持以人为本、生态优先、科学规划、适生适绿、严格保护、节约资源的原则，注重植物景观营造、生物多样性保护和乡土植物应用。

[第 3 条 · 原则 · 查看 Lean 形式化](广安市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原则。列明以人为本、生态优先、科学规划、适生适绿、严格保护及节约资源。 -/
def art3 (peopleCentered ecologyFirst scientificPlanning suitableGreening strictProtection resourceConservation : Bool) : Bool :=
  peopleCentered && ecologyFirst && scientificPlanning && suitableGreening && strictProtection && resourceConservation
theorem art3AllConditions : art3 true true true true true true = true := by decide
example : art3 true true true true true true = true := by decide
example : art3 false true true true true true = false := by decide
```

</details>

> 第六条　本市市树为香樟，市花为桂花。
> 支持、鼓励推广种植市树、市花，合理配置经济实用、四季美化的乔木、灌木、地被植物和花卉，增加观赏性，体现生态景观要求和地方特色。
> 限制种植易产生飞絮的林木、花草。引进外来植物时，城市绿化主管部门负责组织可行性论证，防止有害物种入侵。

[第 6 条 · 引进论证职责 · 查看 Lean 形式化](广安市城市绿化条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进论证职责。引进外来植物时由绿化主管部门组织可行性论证。 -/
def art6 (introducesNonNativePlant feasibilityReviewOrganized : Bool) : Bool :=
  !introducesNonNativePlant || feasibilityReviewOrganized
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide
```

</details>

> 第九条　市、县级城市绿化主管部门负责组织开展城市绿地绿化科学知识普及，增强全社会参与绿化活动、爱护绿化成果、维护绿化设施的意识。
> 鼓励单位和个人以捐资助绿、认建、认养、植树、建林等方式参与城市绿化活动。捐资助绿、认建、认养、种植纪念树、建设纪念林的单位或者个人，可以享有绿地、林木、设施冠名权，实施办法由市、县级人民政府制定。
> 鼓励本市机关、团体、企业、事业单位因地制宜，做好内部绿化，创建园林式单位。
> 市、县级人民政府对于城市绿化工作中做出显著成绩的单位和个人按照国家有关规定给予表彰、奖励。
> 第2章 绿地绿化指标

[第 9 条 · 奖励表彰 · 查看 Lean 形式化](广安市城市绿化条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励表彰。市县政府依国家规定对显著成绩给予表彰奖励。 -/
def art9 (outstandingAchievement recognitionUnderNationalRules : Bool) : Bool :=
  !outstandingAchievement || recognitionUnderNationalRules
theorem art9TriggeredDuty : art9 true false = false := by decide
example : art9 true true = true := by decide
example : art9 true false = false := by decide
```

</details>

> 第十八条　城市新建、改建、扩建工程配套绿地绿化执行下列指标：
> （一）工业、物流仓储单位，绿地率不低于百分之十，绿化覆盖率不低于百分之十五；
> （二）大中型商业、服务业设施，绿地率不低于百分之二十，绿化覆盖率不低于百分之二十五；
> （三）公共建筑、公共设施，绿地率不低于百分之三十，绿化覆盖率不低于百分之三十五，法律法规有特殊规定的，从其规定；
> （四）居住区，绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十；
> （五）医院、疗养院，绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十；
> （六）污染严重的企业、事业单位，绿地率不低于百分之四十，绿化覆盖率不低于百分之四十五。
> 前款各项规定之外的其它建设工程，地处城市建成区内的，绿地率不低于百分之二十五，绿化覆盖率不低于百分之三十；地处城市建成区外的，绿地率不低于百分之三十，绿化覆盖率不低于百分之三十五。
> 第3章 城市公园绿地绿化

[第 18 条 · 工业与物流仓储配套 · 查看 Lean 形式化](广安市城市绿化条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业与物流仓储配套。绿地率不得低于百分之十，绿化覆盖率不得低于百分之十五。 -/
def art18 (greenSpace coverage : Nat) : Bool :=
  decide (10 ≤ greenSpace ∧ 15 ≤ coverage)
theorem industryRequiresBothThresholds : art18 10 15 = true := by decide
example : art18 11 18 = true := by decide
example : art18 10 14 = false := by decide
```

</details>

> 第二十六条　任何单位和个人非经法定程序，不得改变公园用地性质，不得占用公园用地，不得开挖公园地下空间。
> 国家重点工程建设、城市重要基础设施建设、城市重大防灾减灾项目建设确需占用公园用地、改变公园用地性质的，由建设单位按行政程序报请同级人民政府审查批准。
> 第4章 其他绿地绿化

[第 26 条 · 公园用地 · 查看 Lean 形式化](广安市城市绿化条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园用地。改变用地性质、占用或开挖地下空间须经过法定程序。 -/
def art26 (parkLandInterference statutoryProcedure : Bool) : Bool :=
  !parkLandInterference || statutoryProcedure
theorem art26TriggeredDuty : art26 true false = false := by decide
example : art26 true true = true := by decide
example : art26 true false = false := by decide
```

</details>

> 第三十四条　禁止下列危害城市绿化及其设施的行为：
> （一）损坏、践踏、随意攀爬树木花草，采摘花、果，折损枝、叶；
> （二）剥损树皮、树根，在树皮上刻划、钉钉、捆绑铁丝或绳索等；
> （三）在树池或者绿地内停放车辆、倾倒垃圾、堆放杂物、挖坑取土、散养家犬、种植农作物、饲养家禽家畜等；
> （四）擅自拆除或损毁绿化带、绿篱、草坪、花坛、栏杆、树木支架、园林小品、冠名标识等；
> （五）擅自在树木上架设、缠绕电线、电缆、照明设施等；
> （六）擅自在绿地内搭建、修建建（构）筑物；
> （七）其他损坏城市绿化及其设施的行为。
> 第5章 名木古树大树特别保护

[第 34 条 · 禁止毁损 · 查看 Lean 形式化](广安市城市绿化条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止毁损。擅自拆除或损毁列明的绿化设施属于禁止行为。 -/
def art34 (unauthorizedRemovalOrDamage prohibited : Bool) : Bool :=
  !unauthorizedRemovalOrDamage || prohibited
theorem art34TriggeredDuty : art34 true false = false := by decide
example : art34 true true = true := by decide
example : art34 true false = false := by decide
```

</details>

> 第三十六条　古树实行分级保护：
> （一）树龄五百年以上的树木为一级古树，实行一级保护；
> （二）树龄三百年以上不满五百年的树木为二级古树，实行二级保护；
> （三）树龄一百年以上不满三百年的树木为三级古树，实行三级保护。
> 树龄在五十年以上一百年以下或者胸径大于五十厘米的树木为大树，参照三级古树实施保护。

[第 36 条 · 古树等级 · 查看 Lean 形式化](广安市城市绿化条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树等级。树龄满五百年为一级，满三百年未满五百年为二级，满一百年未满三百年为三级。 -/
def art36 (age : Nat) : Option Nat :=
  if age ≥ 500 then some 1 else if age ≥ 300 then some 2 else if age ≥ 100 then some 3 else none
theorem oldTreeGradeBoundaries : art36 500 = some 1 ∧ art36 300 = some 2 ∧ art36 100 = some 3 := by decide
example : art36 499 = some 2 := by decide
example : art36 99 = none := by decide
```

</details>

> 第四十九条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
> 第7章 附  则

[第 49 条 · 既有法律责任 · 查看 Lean 形式化](广安市城市绿化条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有法律责任。法律法规已有法律责任规定的，从其规定。 -/
def art49 (existingLegalLiability appliesExistingLiability : Bool) : Bool :=
  !existingLegalLiability || appliesExistingLiability
theorem art49TriggeredDuty : art49 true false = false := by decide
example : art49 true true = true := by decide
example : art49 true false = false := by decide
```

</details>

### [广安市集中式饮用水安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273)

索引公布日 2017-09-30，施行日 2018-01-01。

> 第二条　本条例所称集中式饮用水，是指从水源地集中取水，经供水企业统一净化和消毒后，进入输水管网送至用户且日供水规模达到一百立方米或者供水人口一千人以上的饮用水。
> 集中式饮用水安全包括水质安全和水量安全。水质安全是指集中式饮用水水源、出厂水和管网末梢水水质符合国家饮用水相关卫生标准；水量安全是指集中式饮用水水量能够持续、稳定满足居民生活用水需求。

[第 2 条 · 规模条件 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规模条件。集中式饮用水日供水量达一百立方米或者供水人口一千人以上。 -/
def art2 (dailyVolume population : Nat) : Bool :=
  decide (100 ≤ dailyVolume ∨ 1000 ≤ population)
theorem scaleMeetsEitherThreshold : art2 99 1000 = true := by decide
example : art2 100 999 = true := by decide
example : art2 99 999 = false := by decide
```

</details>

> 第十九条　市、县级环境保护和水行政主管部门应当会同供水企业，根据国家有关规定和监测规范的要求，对集中式饮用水水源地水质进行实时监测，发现水质不符合国家相关标准的，供水企业应当立即启动应急预案，并将实际情况及时上报当地人民政府及相关部门。

[第 19 条 · 异常报告 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异常报告。不达相关标准时，供水企业应及时向当地政府及相关部门报告。 -/
def art19 (belowNationalStandard timelyReport : Bool) : Bool :=
  !belowNationalStandard || timelyReport
theorem art19TriggeredDuty : art19 true false = false := by decide
example : art19 true true = true := by decide
example : art19 true false = false := by decide
```

</details>

> 第二十条　集中式饮用水水源的保护除遵守本条例规定外，法律、法规已有相应规定的，从其规定。

[第 20 条 · 规范适用 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规范适用。法律法规已有相应规定时从其规定。 -/
def art20 (otherLegalRuleExists appliesOtherLegalRule : Bool) : Bool :=
  !otherLegalRuleExists || appliesOtherLegalRule
theorem art20TriggeredDuty : art20 true false = false := by decide
example : art20 true true = true := by decide
example : art20 true false = false := by decide
```

</details>

> 第二十一条　从事集中式饮用水生产供应的企业，依法取得公共供水特许经营、取水许可和卫生许可证后，方可开展生产经营活动。

[第 21 条 · 生产经营许可 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营许可。开展生产经营前需依法取得公共供水特许经营、取水许可及卫生许可证。 -/
def art21 (publicSupplyFranchise withdrawalPermit healthPermit : Bool) : Bool :=
  publicSupplyFranchise && withdrawalPermit && healthPermit
theorem art21AllConditions : art21 true true true = true := by decide
example : art21 true true true = true := by decide
example : art21 false true true = false := by decide
```

</details>

> 第三十五条　违反本条例第二十七条第一款规定，城市供水企业未建立完整档案的，由城市管理行政执法部门给予警告，责令限期改正，并处五百元以上五千元以下的罚款；逾期不改的，处五千元以上一万元以下的罚款。
> 村镇供水企业未建立完整档案的，由水行政主管部门给予警告，责令限期改正，并处五百元以上五千元以下的罚款；逾期不改的，处五千元以上一万元以下的罚款。

[第 35 条 · 档案责任 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案责任。供水企业未建完整档案时触发警告和责令限期改正。 -/
def art35 (incompleteArchives warningAndCorrectionDeadline : Bool) : Bool :=
  !incompleteArchives || warningAndCorrectionDeadline
theorem art35TriggeredDuty : art35 true false = false := by decide
example : art35 true true = true := by decide
example : art35 true false = false := by decide
```

</details>

> 第三十八条　本市行政区域内有权机关、有关单位应当对于因集中式饮用水水源受到污染、众多消费者合法权益等社会公共利益受到损害而提起的诉讼，依法予以支持和配合。

[第 38 条 · 诉讼支持 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诉讼支持。因水源污染及公共利益受损提起诉讼时有权机关及有关单位依法支持配合。 -/
def art38 (coveredPublicInterestLawsuit lawfulSupportAndCooperation : Bool) : Bool :=
  !coveredPublicInterestLawsuit || lawfulSupportAndCooperation
theorem art38TriggeredDuty : art38 true false = false := by decide
example : art38 true true = true := by decide
example : art38 true false = false := by decide
```

</details>

> 第三十九条　本条例自2018年1月1日起施行。
> PAGE
> — 2 —

[第 39 条 · 施行起点 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。自2018年1月1日起施行。 -/
def art39 (date : Nat) : Bool := decide (20180101 ≤ date)
theorem commencementBoundary : art39 20180101 = true := by decide
example : art39 20180102 = true := by decide
example : art39 20171231 = false := by decide
```

</details>

### [邓小平故里历史文化遗存保护条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4)

索引公布日 2021-10-11，施行日 2022-01-01。

> 第一条　邓小平是中华人民共和国的开国元勋，中国社会主义改革开放和现代化建设的总设计师，中国特色社会主义道路的开创者，邓小平理论的主要创立者。邓小平的贡献，不仅改变了中国人民的历史命运，而且改变了世界的历史进程。为了加强邓小平故里历史文化遗存的保护，更好发挥爱国主义教育基地作用，传承弘扬社会主义核心价值观，根据
> 《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规，结合广安市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以保护文化遗存、发挥爱国主义教育基地作用和传承弘扬社会主义核心价值观为目的。 -/
def art1 (protectsHeritage supportsPatrioticEducation promotesCoreValues : Bool) : Bool :=
  protectsHeritage && supportsPatrioticEducation && promotesCoreValues
theorem art1AllConditions : art1 true true true = true := by decide
example : art1 true true true = true := by decide
example : art1 false true true = false := by decide
```

</details>

> 第六条　邓小平故里历史文化遗存保护管理，实行责任单位制度。保护管理责任单位按下列规定分类确定：
> （一）文物保护管理责任单位为文物所有人或者使用人；
> （二）遗址、纪念地有隶属单位或者单独设立单位的，该单位为保护管理责任单位；
> （三）遗址、纪念地跨行政区域的，由共同的上一级人民政府指定保护管理责任单位；
> （四）本款第二项、第三项以外的遗址、纪念地，保护管理责任单位为所在地的乡镇人民政府或者街道办事处；
> （五）其他不能确定保护管理责任单位的，由市人民政府指定责任单位。

[第 6 条 · 跨行政区域遗址和纪念地 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域遗址和纪念地。由共同的上一级人民政府指定责任单位。 -/
def art6 (crossBoundarySite commonHigherGovernmentDesignated : Bool) : Bool :=
  !crossBoundarySite || commonHigherGovernmentDesignated
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide
```

</details>

> 第七条　邓小平故里历史文化遗存保护、管理和传承、利用所需经费属于地方承担的，按照事权与财权相匹配的原则，纳入市、县级预算予以保障。

[第 7 条 · 地方承担经费 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方承担经费。地方承担的经费按事权财权匹配纳入市县级预算。 -/
def art7 (localExpense matchedMunicipalCountyBudget : Bool) : Bool :=
  !localExpense || matchedMunicipalCountyBudget
theorem art7TriggeredDuty : art7 true false = false := by decide
example : art7 true true = true := by decide
example : art7 true false = false := by decide
```

</details>

> 第十四条　邓小平故里历史文化遗存实行分类分级分区保护，分别制定保护标准、建立保护制度。

[第 14 条 · 保护制度 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护制度。分类分级分区保护分别制定标准及建立制度。 -/
def art14 (classification grading zoning standards systems : Bool) : Bool :=
  classification && grading && zoning && standards && systems
theorem art14AllConditions : art14 true true true true true = true := by decide
example : art14 true true true true true = true := by decide
example : art14 false true true true true = false := by decide
```

</details>

> 第二十二条　邓小平故里历史文化遗存，实行分区保护制度。按照保护规划分为核心保护区、建设控制区、风貌协调区。
> 列入保护名录、需要分区保护的保护对象，分区范围由市人民政府结合国土空间规划确定。

[第 22 条 · 划定范围 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定范围。列入名录且需分区保护的对象由市政府结合国土空间规划确定范围。 -/
def art22 (listed requiresZoning municipalDetermination integratesSpatialPlan : Bool) : Bool :=
  listed && requiresZoning && municipalDetermination && integratesSpatialPlan
theorem art22AllConditions : art22 true true true true = true := by decide
example : art22 true true true true = true := by decide
example : art22 false true true true = false := by decide
```

</details>

> 第三十一条　市人民政府统筹规划邓小平故里历史文化品牌建设，发挥其铸魂育人的社会功能，发展相关文化事业、文化产业、红色旅游业，建设具有影响力的驰名品牌和旅游目的地，弘扬社会主义核心价值观。

[第 31 条 · 品牌建设 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品牌建设。市政府统筹品牌建设，发展文化事业、文化产业和红色旅游业。 -/
def art31 (municipalPlanning culturalServices culturalIndustry redTourism : Bool) : Bool :=
  municipalPlanning && culturalServices && culturalIndustry && redTourism
theorem art31AllConditions : art31 true true true true = true := by decide
example : art31 true true true true = true := by decide
example : art31 false true true true = false := by decide
```

</details>

> 第五十三条　市人民政府派出机关参照执行本条例对县级人民政府的职责规定。

[第 53 条 · 参照执行 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行。市人民政府派出机关参照县级人民政府职责规定执行。 -/
def art53 (municipalDispatchedAgency followsCountyDutiesByReference : Bool) : Bool :=
  !municipalDispatchedAgency || followsCountyDutiesByReference
theorem art53TriggeredDuty : art53 true false = false := by decide
example : art53 true true = true := by decide
example : art53 true false = false := by decide
```

</details>

### [广安市城乡污水处理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c)

索引公布日 2025-10-10。

> 第四十六条　本条例自2026年1月1日起施行。

[第 46 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [广安市人民代表大会及其常务委员会立法条例](原文/广安市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 14 条 · 主体许可行为](条文补录901.lean#L12) · [第 15 条 · 办理程度核对](条文补录2501.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L14) · [第 17 条 · 组织活动](条文补录1701.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 任一情形](条文补录001.lean#L14) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 38 条 · 明确事项核对](条文补录3001.lean#L12) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 条件义务](条文补录401.lean#L54) · [第 42 条 · 阶段义务](条文补录501.lean#L15) · [第 43 条 · 报告报送要求](条文补录2401.lean#L11) · [44](广安市人民代表大会及其常务委员会立法条例.lean#L13) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 46 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 47 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 48 条 · 可选决策程序](条文补录3101.lean#L54) · [第 49 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 50 条 · 可选办理方式](条文补录3101.lean#L68) · [第 51 条 · 日数余量](条文补录001.lean#L31) · [第 52 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 53 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 54 条 · 日数余量](条文补录001.lean#L45) · [第 56 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 59 条 · 办理管理主体](条文补录2201.lean#L12) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 61 条 · 加强工作](条文补录1701.lean#L25) · [第 62 条 · 条件义务](条文补录401.lean#L67) · [第 63 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 64 条 · 条件许可行为](条文补录901.lean#L25) · [第 65 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 67 条 · 办理程度核对](条文补录2501.lean#L26) · [第 68 条 · 办理管理主体](条文补录2201.lean#L25) · [第 69 条 · 标准规范核对](条文补录1401.lean#L13) · [第 70 条 · 施行日](条文补录14201.lean#L14) |
| [广安市公共餐具饮具消毒管理条例](原文/广安市公共餐具饮具消毒管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385) | 38 | [1](广安市公共餐具饮具消毒管理条例.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 规定要求核对](条文补录1401.lean#L26) · [4](广安市公共餐具饮具消毒管理条例.lean#L22) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [6](广安市公共餐具饮具消毒管理条例.lean#L34) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 条件禁止](条文补录401.lean#L80) · [第 10 条 · 数量下限](条文补录101.lean#L26) · [第 11 条 · 分项义务](条文补录301.lean#L33) · [第 12 条 · 数量下限](条文补录101.lean#L43) · [第 14 条 · 鼓励事项](条文补录1501.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 分项义务](条文补录301.lean#L56) · [第 18 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 数量下限](条文补录101.lean#L62) · [第 21 条 · 列举情形之一](条文补录301.lean#L77) · [第 22 条 · 并列义务](条文补录401.lean#L106) · [23](广安市公共餐具饮具消毒管理条例.lean#L45) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 条件禁止](条文补录401.lean#L119) · [第 26 条 · 普遍禁止](条文补录701.lean#L14) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L13) · [28](广安市公共餐具饮具消毒管理条例.lean#L56) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L12) · [30](广安市公共餐具饮具消毒管理条例.lean#L67) · [第 31 条 · 罚款区间](条文补录001.lean#L58) · [第 32 条 · 罚款区间](条文补录001.lean#L81) · [第 33 条 · 罚款区间](条文补录001.lean#L104) · [35](广安市公共餐具饮具消毒管理条例.lean#L91) · [第 36 条 · 法律法规转致](条文补录1001.lean#L13) · [37](广安市公共餐具饮具消毒管理条例.lean#L102) · [第 38 条 · 施行日](条文补录001.lean#L117) |
| [广安市城市绿化条例](原文/广安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](广安市城市绿化条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L51) · [6](广安市城市绿化条例.lean#L22) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [9](广安市城市绿化条例.lean#L35) · [第 10 条 · 条件义务](条文补录401.lean#L145) · [第 11 条 · 条件义务](条文补录401.lean#L158) · [第 12 条 · 比例下限](条文补录101.lean#L74) · [第 13 条 · 比例下限](条文补录101.lean#L88) · [第 14 条 · 数量下限](条文补录101.lean#L106) · [第 15 条 · 数量下限](条文补录101.lean#L117) · [第 16 条 · 数量下限](条文补录101.lean#L132) · [第 17 条 · 比例下限](条文补录101.lean#L150) · [18](广安市城市绿化条例.lean#L50) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 22 条 · 明确事项核对](条文补录3001.lean#L25) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 两项禁止](条文补录601.lean#L14) · [第 25 条 · 条件义务](条文补录401.lean#L171) · [26](广安市城市绿化条例.lean#L69) · [第 27 条 · 规划方案核对](条文补录1401.lean#L65) · [第 28 条 · 比例下限](条文补录101.lean#L167) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 33 条 · 期限余量](数值规则.lean#L47) · [34](广安市城市绿化条例.lean#L82) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L27) · [36](广安市城市绿化条例.lean#L101) · [第 37 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 38 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 39 条 · 条件义务](条文补录401.lean#L184) · [第 40 条 · 禁止行为](条文补录001.lean#L229) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L73) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 44 条 · 分句条件义务](条文补录601.lean#L27) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [49](广安市城市绿化条例.lean#L116) · [第 50 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 51 条 · 施行日](条文补录14201.lean#L42) |
| [广安市集中式饮用水安全管理条例](原文/广安市集中式饮用水安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](广安市集中式饮用水安全管理条例.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L198) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 公示公开要求](条文补录2401.lean#L50) · [第 9 条 · 并列义务](条文补录401.lean#L249) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 12 条 · 并列行为核对](条文补录2301.lean#L82) · [第 13 条 · 制度运行与推行核对](条文补录15001.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 期限余量](数值规则.lean#L115) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 层级履行核对](条文补录4701.lean#L133) · [19](广安市集中式饮用水安全管理条例.lean#L23) · [20](广安市集中式饮用水安全管理条例.lean#L34) · [21](广安市集中式饮用水安全管理条例.lean#L45) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 23 条 · 规定要求核对](条文补录1401.lean#L143) · [第 24 条 · 规定要求核对](条文补录1401.lean#L156) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 26 条 · 阶段义务](条文补录501.lean#L54) · [第 27 条 · 义务](行为规范001.lean#L113) · [第 28 条 · 并列义务](条文补录401.lean#L262) · [第 29 条 · 周期办理](条文补录1201.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L117) · [第 31 条 · 阶段义务](条文补录501.lean#L67) · [第 32 条 · 法律法规转致](条文补录1001.lean#L104) · [第 33 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [35](广安市集中式饮用水安全管理条例.lean#L56) · [第 36 条 · 罚款上限](条文补录101.lean#L211) · [第 37 条 · 责令事项核对](条文补录2601.lean#L12) · [38](广安市集中式饮用水安全管理条例.lean#L68) · [39](广安市集中式饮用水安全管理条例.lean#L79) |
| [邓小平故里历史文化遗存保护条例](原文/邓小平故里历史文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4) | 54 | [1](邓小平故里历史文化遗存保护条例.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](邓小平故里历史文化遗存保护条例.lean#L23) · [7](邓小平故里历史文化遗存保护条例.lean#L39) · [第 8 条 · 层级履行核对](条文补录4701.lean#L148) · [第 9 条 · 组织及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 分句条件义务](条文补录601.lean#L105) · [第 11 条 · 分项义务](条文补录301.lean#L214) · [第 12 条 · 分句条件禁止](条文补录601.lean#L118) · [第 13 条 · 义务](行为规范001.lean#L124) · [14](邓小平故里历史文化遗存保护条例.lean#L50) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 21 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [22](邓小平故里历史文化遗存保护条例.lean#L61) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 24 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 25 条 · 协调关系核对](条文补录2701.lean#L129) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [第 27 条 · 并列行为核对](条文补录2301.lean#L96) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 29 条 · 禁止行为](条文补录001.lean#L394) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [31](邓小平故里历史文化遗存保护条例.lean#L73) · [第 32 条 · 办理程度核对](条文补录2501.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L128) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 40 条 · 义务](行为规范001.lean#L132) · [第 41 条 · 义务](行为规范001.lean#L136) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 43 条 · 可选行为记录](条文补录9901.lean#L31) · [第 44 条 · 义务](行为规范001.lean#L140) · [第 45 条 · 两项禁止](条文补录601.lean#L131) · [第 46 条 · 分项禁止](条文补录301.lean#L238) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 48 条 · 罚款区间](条文补录001.lean#L419) · [第 49 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 50 条 · 罚款区间](数值规则.lean#L130) · [第 51 条 · 法律法规转致](条文补录1001.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L144) · [53](邓小平故里历史文化遗存保护条例.lean#L84) · [第 54 条 · 施行日](条文补录14201.lean#L70) |
| [广安市城乡污水处理条例](原文/广安市城乡污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L60) · [第 10 条 · 义务](行为规范001.lean#L30) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 15 条 · 并列义务](条文补录401.lean#L132) · [第 16 条 · 义务](行为规范001.lean#L34) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 日数余量](条文补录001.lean#L130) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 义务](行为规范001.lean#L38) · [第 26 条 · 义务](行为规范001.lean#L42) · [第 27 条 · 立即办理](条文补录1201.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L46) · [第 29 条 · 逐年办理](条文补录1201.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L50) · [第 31 条 · 义务](行为规范001.lean#L54) · [第 32 条 · 义务](行为规范001.lean#L58) · [第 33 条 · 义务](行为规范001.lean#L62) · [第 34 条 · 义务](行为规范001.lean#L66) · [第 35 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 36 条 · 周期办理](条文补录1201.lean#L52) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 38 条 · 任一情形](条文补录001.lean#L143) · [第 39 条 · 罚款区间](条文补录001.lean#L164) · [第 40 条 · 罚款区间](条文补录001.lean#L177) · [第 41 条 · 罚款区间](条文补录001.lean#L190) · [第 43 条 · 罚款区间](条文补录001.lean#L203) · [第 44 条 · 罚款区间](条文补录001.lean#L216) · [第 45 条 · 层级履行核对](条文补录4701.lean#L13) · [46](施行日期.lean#L1) |
| [广安市城市公共汽车客运安全规定](原文/广安市城市公共汽车客运安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 6 条 · 主体许可行为](条文补录901.lean#L38) · [第 7 条 · 罚款区间](数值规则.lean#L26) · [第 8 条 · 并列四项任务](条文补录1101.lean#L52) · [第 9 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 10 条 · 施行日](条文补录14201.lean#L28) |
| [广安市市容环境卫生条例](原文/广安市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 指定主体实际经办的核对](条文补录14804.lean#L10) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 11 条 · 分项义务](条文补录301.lean#L98) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 分项义务](条文补录301.lean#L116) · [第 15 条 · 禁止行为](条文补录001.lean#L249) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L84) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 25 条 · 适应关系核对](条文补录2701.lean#L51) · [第 26 条 · 禁止行为](条文补录001.lean#L268) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 并列行为核对](条文补录2301.lean#L68) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 标准规范核对](条文补录1401.lean#L91) · [第 32 条 · 制定编制主体](条文补录2201.lean#L38) · [第 33 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 35 条 · 罚款区间](条文补录001.lean#L292) · [第 36 条 · 罚款区间](数值规则.lean#L68) · [第 37 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 38 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 39 条 · 同版引条前件](条文补录10201.lean#L12) · [第 40 条 · 处理依据转引核对](条文补录14802.lean#L11) · [第 42 条 · 施行日](条文补录14402.lean#L14) |
| [广安市文明行为促进条例](原文/广安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 符合关系核对](条文补录2701.lean#L64) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 周期办理](条文补录1201.lean#L65) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 28 条 · 加强工作](条文补录1701.lean#L51) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 30 条 · 主体许可行为](条文补录901.lean#L51) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 办理程度核对](条文补录2501.lean#L91) · [第 33 条 · 鼓励事项](条文补录1501.lean#L40) · [第 34 条 · 分句条件义务](条文补录601.lean#L53) · [第 35 条 · 适用语境与行使权利](条文补录14403.lean#L11) · [第 37 条 · 鼓励事项](条文补录1501.lean#L54) · [第 39 条 · 处罚条件及认定核对](条文补录14401.lean#L47) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 42 条 · 施行日](条文补录14402.lean#L28) |
| [广安市海绵城市建设管理条例](原文/广安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 统筹推进职责核对](条文补录2801.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [第 8 条 · 并列义务](条文补录401.lean#L197) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 10 条 · 规定要求核对](条文补录1401.lean#L104) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 层级履行核对](条文补录4701.lean#L28) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 18 条 · 决定审批主体](条文补录2201.lean#L51) · [第 19 条 · 分项义务](条文补录301.lean#L153) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 登记备案要求](条文补录2401.lean#L24) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 24 条 · 层级履行核对](条文补录4701.lean#L43) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 并列两项任务](条文补录1101.lean#L78) · [第 27 条 · 会同办理](条文补录1201.lean#L91) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L88) · [第 30 条 · 法律法规转致](条文补录1001.lean#L78) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 32 条 · 施行日](条文补录001.lean#L317) |
| [广安市红色资源保护传承条例](原文/广安市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 登记备案要求](条文补录2401.lean#L37) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 条件义务](条文补录401.lean#L223) · [第 11 条 · 数量下限](条文补录101.lean#L180) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 20 条 · 并列原则核对](条文补录1401.lean#L117) · [第 21 条 · 加强工作](条文补录1701.lean#L64) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 层级履行核对](条文补录4701.lean#L88) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 结合情形核对](条文补录2701.lean#L90) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 32 条 · 加强工作](条文补录1701.lean#L103) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 施行日](条文补录001.lean#L330) |
| [广安市西溪河岸线保护条例](原文/广安市西溪河岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 数量下限](条文补录101.lean#L196) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 层级职责核对](条文补录4701.lean#L103) · [第 6 条 · 分项义务](条文补录301.lean#L174) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 明示途径核对](条文补录2701.lean#L103) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L236) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 14 条 · 禁止行为](条文补录001.lean#L343) · [第 15 条 · 规划方案核对](条文补录1401.lean#L130) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 21 条 · 日数余量](条文补录001.lean#L366) · [第 22 条 · 层级职责核对](条文补录4701.lean#L118) · [第 23 条 · 义务与禁止](条文补录601.lean#L92) · [第 24 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L102) · [第 26 条 · 义务](行为规范001.lean#L106) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 30 条 · 罚款区间](条文补录001.lean#L379) · [第 31 条 · 罚款区间](数值规则.lean#L102) · [第 33 条 · 施行日](条文补录14201.lean#L56) |
