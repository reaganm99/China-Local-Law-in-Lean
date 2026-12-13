# 内江市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 375 / 375 个可计条号，其中 364 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [内江市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c)

按索引 2025-04-03 公布版本，2025-04-03 施行。

> 第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](内江市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [内江市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9)

索引公布日 2024-12-11，施行日 2025-03-01。

> 第十一条　市场开办者抽检发现食用农产品不符合食品安全标准的应当要求经营者立即停止销售，及时销毁或者无害化处理不合格食用农产品，如实记录不合格食用农产品数量、产地、供货者、销毁方式等信息，留存不合格食用农产品销毁或者无害化处理影像信息，并向所在地县（市、区）市场监督管理部门报告。

[第 11 条 · 抽检发现不合格后的市场开办者记录及报告义务 · 查看 Lean 形式化](内江市城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抽检发现不合格后的市场开办者记录及报告义务。市场开办者抽检发现食用农产品不符合食品安全标准后，须如实记录并向所在地县（市、区）市场监督管理部门报告。 -/
def article11RecordsAndReportsSatisfied
    (samplingFoundNoncompliance truthfulRecord reportedToLocalRegulator : Bool) : Bool :=
  !samplingFoundNoncompliance || (truthfulRecord && reportedToLocalRegulator)

theorem article11_reporting_required_after_failed_sampling :
    article11RecordsAndReportsSatisfied true true false = false := rfl

example : article11RecordsAndReportsSatisfied true true true = true := rfl
example : article11RecordsAndReportsSatisfied true false true = false := rfl
```

</details>

> 第十六条　市场开办者应当落实传染病疫情防控等管理工作，发生疑似传染病疫情等公共卫生事件时，在有关部门指导下及时采取关闭市场等控制措施，并配合开展防控工作。经营者和其他入场人员应当配合和服从市场开办者采取的卫生防疫措施。

[第 16 条 · 公共卫生事件发生时市场开办者采取控制措施的行政程序 · 查看 Lean 形式化](内江市城区农贸市场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共卫生事件发生时市场开办者采取控制措施的行政程序。发生本条所指公共卫生事件时，核对措施是否在有关部门指导下及时采取。 -/
def article16ResponseProcedureSatisfied
    (publicHealthIncident departmentGuidance timelyMeasures : Bool) : Bool :=
  !publicHealthIncident || (departmentGuidance && timelyMeasures)

theorem article16_requires_department_guidance (timelyMeasures : Bool) :
    article16ResponseProcedureSatisfied true false timelyMeasures = false := rfl

example : article16ResponseProcedureSatisfied true true true = true := rfl
example : article16ResponseProcedureSatisfied true true false = false := rfl
```

</details>

### [内江市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1)

索引公布日 2019-09-29，施行日 2020-01-01。

> 第九条　临街建（构）筑物的防盗窗、防护网等设施和外立面的空调外机、遮阳（雨）棚等各类吊装物及其附属设施，应当规范设置，符合公共安全规定，保持美观、整洁、完好。

[第 9 条 · 临街建（构）筑物相关设施的外观和维护 · 查看 Lean 形式化](内江市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街建（构）筑物相关设施的外观和维护。适用设施须兼具美观、整洁与完好三项状态。 -/
def article9AppearanceCompliant (attractive clean intact : Bool) : Bool :=
  attractive && clean && intact

theorem article9_requires_intact_condition (attractive clean : Bool) :
    article9AppearanceCompliant attractive clean false = false := by
  cases attractive <;> cases clean <;> rfl

example : article9AppearanceCompliant true true true = true := rfl
example : article9AppearanceCompliant true false true = false := rfl
```

</details>

### [内江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000)

索引公布日 2021-10-12，施行日 2021-11-01。

> 第四条　市、县（市、区）精神文明建设指导机构统筹推进本区域内文明行为促进工作，负责文明行为促进工作的规划实施、指导协调、检查督促和评估通报。

[第 4 条 · 指导机构工作环节 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指导机构工作环节。统筹推进并负责规划实施、指导协调、检查督促和评估通报 -/
def civicCoordination (plan coordinate inspect report : Bool) : Bool := plan && coordinate && inspect && report

theorem civicCoordinationRule (plan coordinate inspect report : Bool) (h : civicCoordination plan coordinate inspect report = true) : plan = true := by
  simp [civicCoordination, Bool.and_eq_true] at h
  exact h.1.1.1

example : civicCoordination true true true true = true := by decide
example : civicCoordination false true true true = false := by decide
```

</details>

> 第六条　弘扬优秀文化：
> （一）弘扬革命文化，传承红色基因，发挥毛泽东主席视察隆昌气矿纪念馆、罗世文烈士史料陈列馆、范长江纪念馆、成渝铁路筑路民工纪念碑等红色资源的作用；
> （二）传播和普及中华优秀传统文化，弘扬大千书画艺术、糖业历史文化、牌坊文化，保护和传承资中中型杖头木偶戏、盘破门武术、石坪山歌、牛灯舞等优秀传统地域文化。

[第 6 条 · 文化弘扬的主要工作 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化弘扬的主要工作。传承革命文化并传播优秀传统文化，保护传承地域文化 -/
def culturalPromotion (revolutionary traditional regional : Bool) : Bool := revolutionary && traditional && regional

theorem culturalPromotionRule (revolutionary traditional regional : Bool) (h : culturalPromotion revolutionary traditional regional = true) : revolutionary = true := by
  simp [culturalPromotion, Bool.and_eq_true] at h
  exact h.1.1

example : culturalPromotion true true true = true := by decide
example : culturalPromotion false true true = false := by decide
```

</details>

> 第七条　弘扬传统美德：
> （一）尊老爱幼，勤俭持家，培塑优良家风；
> （二）尊师重教，涵养师德，注重学生美德教育；
> （三）恪守医德，关爱患者，尊重和配合医务人员；
> （四）见义勇为，助人为乐，诚实守信，树立社会正气。

[第 7 条 · 家庭、教育与社会上的美德倡导 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭、教育与社会上的美德倡导。提倡良好家风、尊师重教、诚实守信与助人 -/
def virtuePromotion (family respectForEducation socialIntegrity : Bool) : Bool := family && respectForEducation && socialIntegrity

theorem virtuePromotionRule (family respectForEducation socialIntegrity : Bool) (h : virtuePromotion family respectForEducation socialIntegrity = true) : family = true := by
  simp [virtuePromotion, Bool.and_eq_true] at h
  exact h.1.1

example : virtuePromotion true true true = true := by decide
example : virtuePromotion false true true = false := by decide
```

</details>

> 第八条　培育文明乡风：
> （一）美化、净化乡村，保持房前屋后卫生整洁；
> （二）文明祭祀，文明节俭操办婚丧喜庆等事宜；
> （三）遵守村规民约，移风易俗，抵制陈规陋习；
> （四）崇尚科学，反对封建迷信；
> （五）邻里之间守望相助、和谐相处。

[第 8 条 · 村风培育 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村风培育。包括环境卫生、文明节俭办事、村规民约、崇尚科学及邻里互助 -/
def villageCulture (cleanliness frugality communityRules science mutualAid : Bool) : Bool := cleanliness && frugality && communityRules && science && mutualAid

theorem villageCultureRule (cleanliness frugality communityRules science mutualAid : Bool) (h : villageCulture cleanliness frugality communityRules science mutualAid = true) : cleanliness = true := by
  simp [villageCulture, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : villageCulture true true true true true = true := by decide
example : villageCulture false true true true true = false := by decide
```

</details>

> 第九条　参加公益慈善活动：
> （一）为户外劳动者及其他需要帮助的人员提供便利服务；
> （二）参与文化教育、公共卫生、生态环保、赛会服务等志愿服务活动；
> （三）参与扶贫、济困、扶老、助残、救孤、助学、赈灾、医疗救助等公益活动；
> （四）无偿献血，依法捐献人体细胞、人体组织、人体器官、遗体。

[第 9 条 · 便利服务和非医疗志愿服务 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 便利服务和非医疗志愿服务。可以服务户外劳动者或其他需要帮助者，也可以参与文化教育、生态环保或赛会志愿服务 -/
def civicVolunteering (outdoorWorkers otherPeople cultural environmental event : Bool) : Bool := outdoorWorkers || otherPeople || cultural || environmental || event

theorem civicVolunteeringRule (a b c d : Bool) : civicVolunteering a true b c d = true := by simp [civicVolunteering]

example : civicVolunteering false false true false false = true := by decide
example : civicVolunteering false false false false false = false := by decide
```

</details>

> 第十条　崇尚绿色健康生活：
> （一）节约资源，优先使用节能和可循环利用的产品，推行"光盘行动"，分类投放生活垃圾；
> （二）讲究卫生，科学佩戴口罩、勤洗手、常通风、保持社交距离、使用公筷公勺；
> （三）全民阅读，全民健身，培育乐观向上良好心态。

[第 10 条 · 节约资源行为 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节约资源行为。优先选节能和可循环利用产品，倡导光盘并分类投放垃圾 -/
def greenPractice (energySaving recyclable noFoodWaste sortedWaste : Bool) : Bool := energySaving && recyclable && noFoodWaste && sortedWaste

theorem greenPracticeRule (energySaving recyclable noFoodWaste sortedWaste : Bool) (h : greenPractice energySaving recyclable noFoodWaste sortedWaste = true) : energySaving = true := by
  simp [greenPractice, Bool.and_eq_true] at h
  exact h.1.1.1

example : greenPractice true true true true = true := by decide
example : greenPractice false true true true = false := by decide
```

</details>

> 第十四条　公民应当维护公共环境，遵守下列行为规范：
> （一）保护生态环境，爱护森林绿地，不得攀折花草树木、损毁草坪、污染水体，不得在禁止区域垂钓、游泳、露天烧烤等；
> （二）净化网络环境，安全、合理使用网络，理性表达、文明互动，拒绝网络暴力，抵制不良信息，不信谣、不传谣、不造谣；
> （三）保护环境卫生，不得丢弃、堆放、焚烧垃圾，不得随意倾倒污水污物，不得随地吐痰、便溺，文明如厕；
> （四）做好卫生防疫，公共场所咳嗽、打喷嚏时遮掩口鼻，提高防疫意识、落实防疫措施，配合做好检验、隔离、治疗等；
> （五）其他应当保护公共环境卫生的行为规范。

[第 14 条 · 公共环境中的生态与卫生规范 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境中的生态与卫生规范。损毁草坪、污染水体或者随意倾倒污水污物均触发禁止规范 -/
def environmentViolation (damagedLawn waterPollution arbitraryDumping : Bool) : Bool := damagedLawn || waterPollution || arbitraryDumping

theorem environmentViolationRule (a b : Bool) : environmentViolation true a b = true := by simp [environmentViolation]

example : environmentViolation false true false = true := by decide
example : environmentViolation false false false = false := by decide
```

</details>

> 第十六条　公民应当维护公共安全，遵守下列行为规范：
> （一）不得从建（构）筑物内向外抛掷物品，维护窗台、阳台等设施及物品的安全，防止高空坠物；
> （二）不得在公共场所、公共区域堆放杂物、私搭乱建；
> （三）不得在建筑物内的公共门厅、疏散走道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车或者为其充电；
> （四）不得在禁止区域、禁止时段燃放烟花爆竹；
> （五）其他涉及公共安全的行为规范。

[第 16 条 · 公共区域电动自行车管理 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共区域电动自行车管理。禁止在建筑物内公共区域停放电动自行车或为其充电 -/
def ebikeViolation (indoorPublic parked charged : Bool) : Bool := indoorPublic && (parked || charged)

theorem ebikeViolationRule (p : Bool) : ebikeViolation true p true = true := by simp [ebikeViolation]

example : ebikeViolation true false true = true := by decide
example : ebikeViolation false true true = false := by decide
```

</details>

> 第十七条　重点治理下列不文明行为：
> （一）摩托车、非机动车逆行、闯红灯、越过停止线等待交通信号；
> （二）摩托车、非机动车在机动车道、绿地、绿道、隔离带、无障碍设施及其他禁止停放区域停放；
> （三）行人闯红灯，跨越道路隔离设施，在人行横道上等待交通信号；
> （四）损毁公益广告牌、路名牌、公共座椅、道路隔离设施等；
> （五）占用、堵塞、封闭疏散通道、安全出口、消防通道等；
> （六）在禁止吸烟区域吸烟，在公共场所乱扔烟头；
> （七）在非张贴区张贴、刻画、悬挂等；
> （八）携带犬只等宠物到禁入场所或者在公共场所不牵绳索、不清理粪便；
> （九）其他需要重点治理的不文明行为。

[第 17 条 · 重点治理的行人交通行为 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点治理的行人交通行为。行人闯红灯、跨越道路隔离设施或在人行横道上等候信号均列为重点 -/
def pedestrianPriority (redLight crossedBarrier waitingOnCrosswalk : Bool) : Bool := redLight || crossedBarrier || waitingOnCrosswalk

theorem pedestrianPriorityRule (a b : Bool) : pedestrianPriority a b true = true := by simp [pedestrianPriority]

example : pedestrianPriority false true false = true := by decide
example : pedestrianPriority false false false = false := by decide
```

</details>

> 第十八条　市、县（市、区）人民政府及有关部门应当按照文明城市标准，科学规划，建设完善，重点维护好下列公共设施：
> （一）交通信号灯、道路标识标线、隔离设施等交通设施；
> （二）停车场（位）、绿地照明等便民服务设施；
> （三）盲道、坡道、厕位、残疾人专用停车泊位和电梯等无障碍设施；
> （四）商场、超市、农贸市场和集市市场的卫生、生活等设施；
> （五）公厕、垃圾存放清运和污水收集处理等环卫设施，以及环卫工作者临时休息设施；
> （六）公园、广场、体育场（馆）、图书馆、文化馆、博物馆、影剧院等公共场所的座椅、卫生、健身等公共服务设施；
> （七）防灭火、应急避难等安防应急设施；
> （八）其他与文明行为促进有关的公共设施。

[第 18 条 · 公共设施维护工作要求 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施维护工作要求。按文明城市标准开展规划、建设完善并重点维护条文所列普通公共设施 -/
def facilityUpkeep (standard planning construction priorityMaintenance : Bool) : Bool := standard && planning && construction && priorityMaintenance

theorem facilityUpkeepRule (standard planning construction priorityMaintenance : Bool) (h : facilityUpkeep standard planning construction priorityMaintenance = true) : standard = true := by
  simp [facilityUpkeep, Bool.and_eq_true] at h
  exact h.1.1.1

example : facilityUpkeep true true true true = true := by decide
example : facilityUpkeep false true true true = false := by decide
```

</details>

> 第十九条　国家机关、企事业单位、社会团体开展社会公益宣传；公民、法人和其他组织参与文明教育实践活动；新闻媒体、大众传播媒介发布公益广告。

[第 19 条 · 公益宣传、文明实践及公益广告 · 查看 Lean 形式化](内江市文明行为促进条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益宣传、文明实践及公益广告。机关等开展公益宣传，公民、法人及其他组织参与文明教育实践，传播媒介发布公益广告 -/
def civicRole (actor : Nat) : Option Nat := match actor with | 0 => some 0 | 1 => some 1 | 2 => some 2 | _ => none

theorem civicRoleRule : civicRole 2 = some 2 := rfl

example : civicRole 0 = some 0 := by decide
example : civicRole 3 ≠ some 1 := by decide
```

</details>

### [内江市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42)

索引公布日 2023-06-02，施行日 2023-07-01。

> 第五条　市、县（市、区）人民政府是全面推进海绵城市建设的责任主体，统筹海绵城市建设与运行管理，将海绵城市建设纳入国民经济和社会发展规划、国土空间规划，制定海绵城市建设管理的评价考核办法。

[第 5 条 · 推进建设的政府职责 · 查看 Lean 形式化](内江市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推进建设的政府职责。统筹建设和运行，纳入经济社会发展规划、国土空间规划，并制定评价考核办法 -/
def spongeCityGovernance (coordinate socioeconomicPlan spatialPlan evaluation : Bool) : Bool := coordinate && socioeconomicPlan && spatialPlan && evaluation

theorem spongeCityGovernanceRule (coordinate socioeconomicPlan spatialPlan evaluation : Bool) (h : spongeCityGovernance coordinate socioeconomicPlan spatialPlan evaluation = true) : coordinate = true := by
  simp [spongeCityGovernance, Bool.and_eq_true] at h
  exact h.1.1.1

example : spongeCityGovernance true true true true = true := by decide
example : spongeCityGovernance false true true true = false := by decide
```

</details>

> 第十四条　建设项目相关责任单位应当按照下列要求落实海绵城市建设责任：
> （一）建设单位编制项目建议书、可行性研究报告和设计招标文件应当明确海绵城市建设要求和内容；按照海绵城市建设专项规划、海绵城市技术规范和标准、建设项目设计文件要求，科学合理统筹建设；组织对建设项目中海绵城市建设内容进行专项验收；
> （二）设计单位开展项目方案设计、初步设计和施工图设计时，按照海绵城市技术规范和标准，同步编制海绵城市建设设计专篇；
> （三）施工图审查机构依法对海绵城市设计内容进行审查；审查不合格的，将施工图退回建设单位并出具审查意见告知书，说明不合格原因；
> （四）施工单位按照海绵城市技术规范和标准、建设项目设计文件进行施工，对工程质量负责；
> （五）监理单位按照海绵城市技术规范和标准、建设项目设计文件等实施工程监理，代表建设单位对施工质量实施监理；
> （六）法律法规规定的其他责任。

[第 14 条 · 施工图审查不合格处理 · 查看 Lean 形式化](内江市海绵城市建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工图审查不合格处理。审查不合格须退回施工图并书面告知原因 -/
def reviewResponse (passed returned writtenNotice explainsReason : Bool) : Bool := passed || (returned && writtenNotice && explainsReason)

theorem reviewResponseRule (r e : Bool) : reviewResponse false r false e = false := by simp [reviewResponse]

example : reviewResponse false true true true = true := by decide
example : reviewResponse false true true false = false := by decide
```

</details>

> 第十九条　城市道路广场、公园绿地、排水防涝设施、城市水系等市政基础设施项目的海绵城市设施由相关主管部门或者其委托的单位运行维护。
> 公共建筑、住宅小区、工业项目等其他项目的海绵城市设施由所有权人、使用人或者其委托的单位运行维护。

[第 19 条 · 海绵城市设施运行维护主体 · 查看 Lean 形式化](内江市海绵城市建设管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施运行维护主体。市政基础设施由主管部门或受托单位负责，其他项目由所有权人、使用人或其受托单位负责 -/
def maintenanceAuthorized (municipal authority authorityDelegate owner user ownerOrUserDelegate : Bool) : Bool := if municipal then authority || authorityDelegate else owner || user || ownerOrUserDelegate

theorem maintenanceAuthorizedRule (a b c d : Bool) : maintenanceAuthorized true a true b c d = true := by simp [maintenanceAuthorized]

example : maintenanceAuthorized false false false false true false = true := by decide
example : maintenanceAuthorized true false false true false false = false := by decide
```

</details>

> 第二十一条　城市雨水行泄通道、易发生内涝路段、下穿隧道、下凹式绿地、雨水花园等设置海绵城市设施的区域，由负有管理责任的单位设置警示标识，制定应急处理措施。

[第 21 条 · 警示标识和应急安排管理职责 · 查看 Lean 形式化](内江市海绵城市建设管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识和应急安排管理职责。设施设置区域内由负有管理责任的单位设置警示标识并制定应急处理措施 -/
def siteSafeguards (facilityArea manager signs emergencyPlan : Bool) : Bool := !(facilityArea && manager) || (signs && emergencyPlan)

theorem siteSafeguardsRule (s : Bool) : siteSafeguards true true s false = false := by simp [siteSafeguards]

example : siteSafeguards true true true true = true := by decide
example : siteSafeguards true true false true = false := by decide
```

</details>

> 第二十四条　建设、设计、施工、监理、工程质量检测、施工图审查、运行维护等单位违反本条例规定的行为，依照国家规定记入建筑市场信用监管系统。

[第 24 条 · 建筑市场信用监管记录 · 查看 Lean 形式化](内江市海绵城市建设管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用监管记录。列明单位有违反条例行为的，依国家规定纳入信用监管系统 -/
def creditRecordingRequired (covered violated : Bool) : Bool := covered && violated

theorem creditRecordingRequiredRule (c : Bool) : creditRecordingRequired c false = false := by simp [creditRecordingRequired]

example : creditRecordingRequired true true = true := by decide
example : creditRecordingRequired false true = false := by decide
```

</details>

> 第二十八条　本条例下列用语的含义：
> （一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
> （二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
> 1.透水铺装、绿地屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
> 2.湿塘、蓄水池、雨水罐等集蓄利用设施；
> 3.调节塘、调节池等调节设施；
> 4.植草沟、渗管、渗渠等转输设施；
> 5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施；
> 6.监测设备。

[第 28 条 · 年径流总量控制率 · 查看 Lean 形式化](内江市海绵城市建设管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年径流总量控制率。以得到控制的年均降雨量为分子、年均降雨总量为分母，零分母时比值不定义 -/
def annualRunoffControlRatio (controlled total : Nat) : Option (Nat × Nat) := if total = 0 then none else some (controlled, total)

theorem annualRunoffControlRatioRule (c : Nat) : annualRunoffControlRatio c 0 = none := rfl

example : annualRunoffControlRatio 100 200 = some (100, 200) := by decide
example : annualRunoffControlRatio 100 0 ≠ some (100, 0) := by decide
```

</details>

### [内江市甜城湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第九条　甜城湖保护的规划与建设坚持绿色发展理念，与内江市国土空间规划以及沱江流域综合规划和四川省沱江干流岸线保护与利用规划相协调。

[第 9 条 · 甜城湖保护规划与建设的规划协调 · 查看 Lean 形式化](内江市甜城湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 甜城湖保护规划与建设的规划协调。同时核对市国土空间规划、沱江流域综合规划和四川省沱江干流岸线保护与利用规划。 -/
def article9PlansAligned (citySpatial basinComprehensive provincialShoreline : Bool) : Bool :=
  citySpatial && basinComprehensive && provincialShoreline

theorem article9_requires_shoreline_plan_alignment :
    article9PlansAligned true true false = false := rfl

example : article9PlansAligned true true true = true := rfl
example : article9PlansAligned true false true = false := rfl
```

</details>

> 第二十一条　甜城湖保护范围内依法严格控制排放水污染物。

[第 21 条 · 水污染物排放严格控制的空间适用范围 · 查看 Lean 形式化](内江市甜城湖保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水污染物排放严格控制的空间适用范围。排放事件发生在甜城湖保护范围内且排放对象为水污染物时，触发本条规定的依法严格控制。 -/
def article21StrictControlApplies (withinProtectedArea dischargesWaterPollutants : Bool) : Bool :=
  withinProtectedArea && dischargesWaterPollutants

theorem article21_control_requires_protected_area (dischargesWaterPollutants : Bool) :
    article21StrictControlApplies false dischargesWaterPollutants = false := rfl

example : article21StrictControlApplies true true = true := rfl
example : article21StrictControlApplies true false = false := rfl
```

</details>

> 第二十五条　甜城湖保护范围内有害生物防控提倡使用生物防治、物理防治和先进实用技术，严控农药使用。

[第 25 条 · 严控农药使用的适用范围 · 查看 Lean 形式化](内江市甜城湖保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严控农药使用的适用范围。仅翻译严控要求的触发范围。甜城湖保护范围内的有害生物防控涉及农药使用时，适用本条的严控要求。严控的落实情况及其他要求另核。 -/
def lakeControlDutyApplies (insideLakeArea pestControlMatter pesticideUse : Bool) : Bool :=
  insideLakeArea && pestControlMatter && pesticideUse

theorem lakeControlScope (inside matter : Bool) :
    lakeControlDutyApplies inside matter true = true ↔ inside = true ∧ matter = true := by
  cases inside <;> cases matter <;> decide

example : lakeControlDutyApplies true true true = true := rfl
example : lakeControlDutyApplies false true true = false := rfl
example : lakeControlDutyApplies true false true = false := rfl
```

</details>

### [内江市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第三条　生活垃圾管理工作遵循政府推动、全民参与、因地制宜、科学管理的原则，逐步提高生活垃圾减量化、资源化、无害化水平。

[第 3 条 · 工作原则 · 查看 Lean 形式化](内江市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。以政府推动、全民参与、因地制宜和科学管理为原则 -/
def wastePrinciples (government participation localConditions science : Bool) : Bool := government && participation && localConditions && science

theorem wastePrinciplesRule (government participation localConditions science : Bool) (h : wastePrinciples government participation localConditions science = true) : government = true := by
  simp [wastePrinciples, Bool.and_eq_true] at h
  exact h.1.1.1

example : wastePrinciples true true true true = true := by decide
example : wastePrinciples false true true true = false := by decide
```

</details>

> 第六条　农村地区的生活垃圾实行户投放、村收集、镇转运、县处理的方式，纳入城镇生活垃圾管理系统。
> 农村家庭产生的厨余垃圾，因地制宜采用生物处理等方式就地或者集中处理。

[第 6 条 · 农村生活垃圾一般管理链条 · 查看 Lean 形式化](内江市生活垃圾管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾一般管理链条。户投放、村收集、镇转运、县处理并纳入城镇管理系统 -/
def ruralWasteChain (household village town county integrated : Bool) : Bool := household && village && town && county && integrated

theorem ruralWasteChainRule (household village town county integrated : Bool) (h : ruralWasteChain household village town county integrated = true) : household = true := by
  simp [ruralWasteChain, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : ruralWasteChain true true true true true = true := by decide
example : ruralWasteChain false true true true true = false := by decide
```

</details>

> 第二十二条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）法人和非法人组织委托物业服务人负责办公和生产经营场所环境卫生管理的，受委托的物业服务人为管理责任人；自行负责办公和生产经营场所环境卫生管理的，自行管理的单位为管理责任人；
> （二）住宅小区委托物业服务人负责环境卫生管理的，受委托的物业服务人为管理责任人；业主自行管理环境卫生的，业主委员会为管理责任人，未成立业主委员会的，村（居）民委员会为管理责任人；
> （三）风景名胜区、旅游景点、客运站、火车站、码头、影剧院、博物馆、体育场馆、公园、广场等公共场所，管理单位为管理责任人；
> （四）宾馆、饭店、商场、超市、农贸市场、农产品批发市场、商用写字楼、食品加工场所及商铺等生产经营场所，经营管理单位为管理责任人；
> （五）公路、城市道路、地下通道、公共水域等公共区域的管理单位为管理责任人；
> （六）在建工程的施工单位、待建地块的管理单位为管理责任人。
> 按照前款规定不能确定管理责任人的，由所在地县（市、区）城市管理行政主管部门会同镇人民政府、街道办事处确定。

[第 22 条 · 住宅小区管理责任人 · 查看 Lean 形式化](内江市生活垃圾管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区管理责任人。委托物业时由物业负责，自行管理时依是否成立业委会确定 -/
def residentialManager (entrusted committee : Bool) : Nat := if entrusted then 1 else if committee then 2 else 3

theorem residentialManagerRule : residentialManager false false = 3 := rfl

example : residentialManager true false = 1 := by decide
example : residentialManager false true ≠ 3 := by decide
```

</details>

> 第二十八条　生活垃圾应当按照下列规定分类处理：
> （一）可回收物由再生资源回收经营者进行资源化利用；
> （二）有害垃圾采用无害化方式处理，其中，属于危险废物的，交由具有危险废物处置经营许可证的单位进行无害化处理；
> （三）厨余垃圾采用生化处理等方式进行资源化利用、无害化处理；
> （四）其他垃圾采用焚烧发电等方式进行无害化处理；
> （五）大件生活垃圾应当进行分拣、拆解，不能资源化利用的，应当进行无害化处理。

[第 28 条 · 可回收物和大件垃圾处理 · 查看 Lean 形式化](内江市生活垃圾管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可回收物和大件垃圾处理。可回收物由回收经营者利用，大件垃圾分拣拆解且不能利用的须无害化处理 -/
def ordinaryWasteTreatment (recycled sorted dismantled remainderSafelyTreated : Bool) : Bool := recycled && sorted && dismantled && remainderSafelyTreated

theorem ordinaryWasteTreatmentRule (recycled sorted dismantled remainderSafelyTreated : Bool) (h : ordinaryWasteTreatment recycled sorted dismantled remainderSafelyTreated = true) : recycled = true := by
  simp [ordinaryWasteTreatment, Bool.and_eq_true] at h
  exact h.1.1.1

example : ordinaryWasteTreatment true true true true = true := by decide
example : ordinaryWasteTreatment false true true true = false := by decide
```

</details>

> 第三十四条　本条例中下列用语的含义：
> （一）生活垃圾收集设施，包括收集站点、场地、收集亭、垃圾房等设施。
> （二）生活垃圾收集容器，包括废物箱、垃圾桶、垃圾箱等。
> （三）大件生活垃圾是指在日常生活中或者为日常生活提供服务的活动中产生的，重量超过5公斤或者体积超过0.2立方米或者长度超过1米，且整体性强、需要拆解处理的废旧家具及其他生活废弃物。

[第 34 条 · 大件生活垃圾定义 · 查看 Lean 形式化](内江市生活垃圾管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大件生活垃圾定义。在生活或生活服务中产生，同时满足整体性、拆解需要及至少一个规格门槛 -/
def bulkyWaste (domestic integral needsDisassembly : Bool) (grams liters centimeters : Nat) : Prop := domestic = true ∧ integral = true ∧ needsDisassembly = true ∧ (5000 < grams ∨ 200 < liters ∨ 100 < centimeters)

theorem bulkyWasteRule (g l c : Nat) (h : 100 < c) : bulkyWaste true true true g l c := ⟨rfl, rfl, rfl, Or.inr (Or.inr h)⟩

example : bulkyWaste true true true 0 0 101 := by unfold bulkyWaste; decide
example : ¬ bulkyWaste true true true 5000 200 100 := by unfold bulkyWaste; decide
```

</details>

### [内江市违法建设治理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209)

索引公布日 2020-12-14，施行日 2021-01-01。

> 第三条　本条例所称违法建设，是指违反城乡规划有关法律、法规规定的行为和建筑物、构筑物，包括下列情形：
> （一）未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
> （二）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
> （三）未经依法批准进行临时建设或者未按照批准内容进行临时建设的；
> （四）临时建（构）筑物超过批准期限不拆除的；
> （五）其他违反城乡规划法律、法规规定的。
> 违反土地管理、消防、水利、交通运输、林业、人民防空等领域法律、法规进行建设的，由有关部门依照相关法律、法规依法查处。

[第 3 条 · 城乡规划违法建设定义 · 查看 Lean 形式化](内江市违法建设治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划违法建设定义。依建设类型核对规划许可或临时批准，另计逾期未拆和其他城乡规划违法 -/
def unlawfulConstruction (requiredPermission permissionObtained followsPermission overdueRemaining otherPlanningViolation : Bool) : Bool := (requiredPermission && (!permissionObtained || !followsPermission)) || overdueRemaining || otherPlanningViolation

theorem unlawfulConstructionRule (a b c d : Bool) : unlawfulConstruction a b c true d = true := by simp [unlawfulConstruction]

example : unlawfulConstruction true false true false false = true := by decide
example : unlawfulConstruction true true true false false = false := by decide
```

</details>

> 第十四条　市、县（市、区）人民政府应当建立违法建设防控、查处联动机制。
> 下列部门和单位，应当依法履行以下违法建设防控和查处的联动职责：
> （一）城市管理行政执法主管部门集中行使依法确定的规划领域行政处罚权，对违法建设依法进行查处；
> （二）城乡规划主管部门负责依法审查规划设计方案，核发建设工程规划许可证、乡村建设规划许可证，加强规划实施情况的监督检查，严格建设工程放线核验和规划条件核实，依法认定违法建设；
> （三）城市管理行政执法主管部门、镇人民政府应当将依法认定的违法建设及时书面告知相关主管部门和公共服务单位；
> 不动产登记机构不得对违法建设办理产权手续；房屋交易管理机构不得对违法建设办理交易手续；
> 以违法建设作为住所或者生产经营场所申请办理相关证照、登记或者备案手续的，教育、卫生健康、市场监管、文化、应急、人民防空等行政主管部门应当将违法建设情形告知申请人，及时进行风险提示，并按照有关法律、法规的规定处理；
> （四）住房和城乡建设行政主管部门负责加强房地产开发、建设工程管理，对未取得建设工程规划许可证的建设项目，不予核发施工许可证，对违法建设不得进行建设工程竣工验收备案，对物业服务企业履行违法建设治理协助义务情况进行监督管理；
> （五）公安机关负责及时制止、查处以暴力、威胁或者其他方式阻碍违法建设治理的违法行为，对违反治安管理行为人给予处罚；
> （六）其他部门应当按照联动机制的要求，依法配合违法建设治理工作。

[第 14 条 · 工程施工许可 · 查看 Lean 形式化](内江市违法建设治理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程施工许可。没有建设工程规划许可证，不得核发施工许可证 -/
def permitBlocked (constructionProject planningPermit : Bool) : Bool := constructionProject && !planningPermit

theorem permitBlockedRule (p : Bool) : permitBlocked p true = false := by simp [permitBlocked]

example : permitBlocked true false = true := by decide
example : permitBlocked false false = false := by decide
```

</details>

> 第十七条　违法建设除本条例第十六条规定的情形以外，均属于无法采取改正措施消除对规划实施影响的情形。

[第 17 条 · 改正措施的第十六条例外 · 查看 Lean 形式化](内江市违法建设治理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改正措施的第十六条例外。违法建设不符合第十六条例外的，归为无法以改正措施消除规划影响 -/
def cannotCorrect (unlawful article16 : Bool) : Bool := unlawful && !article16

theorem cannotCorrectRule (u : Bool) : cannotCorrect u true = false := by simp [cannotCorrect]

example : cannotCorrect true false = true := by decide
example : cannotCorrect false false = false := by decide
```

</details>

> 第十八条　违法建设有下列情形之一的，属于不能拆除:
> （一）拆除将影响合法建（构）筑物主体结构安全或相邻建（构）筑物主体结构安全，且无法采取结构安全措施的；
> （二）拆除将对公共利益造成重大损害或者将损害无过错利害关系人合法权益的；
> （三）现有拆除技术条件和地理环境限制无法实施拆除的；
> （四）其他法律、法规规定不能拆除的。
> 不能拆除的违法建设，由市、县（市、区）人民政府组织有关部门、专家或第三方机构进行论证，论证的结果和理由应当公开、公示。
> 不能拆除的违法建设，由城市管理行政主管部门没收实物或者违法收入。没收的实物或者违法收入由城市管理行政主管部门会同同级财政等部门依法处置。

[第 18 条 · 不能拆除的分类 · 查看 Lean 形式化](内江市违法建设治理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不能拆除的分类。结构风险不能化解、公共利益重大损害、侵害无过错人权益、客观不可实施或其他法定事由均可触发 -/
def removalBarred (structuralRisk safeguardsPossible publicHarm innocentPartyHarm infeasible otherLaw : Bool) : Bool := (structuralRisk && !safeguardsPossible) || publicHarm || innocentPartyHarm || infeasible || otherLaw

theorem removalBarredRule (a b c d e : Bool) : removalBarred a b c true d e = true := by simp [removalBarred]

example : removalBarred true false false false false false = true := by decide
example : removalBarred true true false false false false = false := by decide
```

</details>

> 第二十六条　违反本条例规定，城市管理行政执法主管部门、镇人民政府及其工作人员滥用职权、徇私舞弊、玩忽职守的，由所在单位或者有关机关对直接责任人员依法给予处理。
> 住房和城乡建设、自然资源规划、市场监管、教育、卫生健康、文化、应急、人民防空等部门、公安机关和不动产登记机构、房屋交易管理机构及其工作人员违反本条例规定的，由所在单位或者有关机关对直接负责的主要人员和其他直接责任人依法给予处理。

[第 26 条 · 城管执法和镇政府失职等情形的责任 · 查看 Lean 形式化](内江市违法建设治理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城管执法和镇政府失职等情形的责任。城管执法主管部门或镇政府及其工作人员有列明滥权、舞弊或失职行为的，依法处理直接责任人员 -/
def disciplineTriggered (covered misuse favoritism neglect directlyResponsible : Bool) : Bool := covered && (misuse || favoritism || neglect) && directlyResponsible

theorem disciplineTriggeredRule (a b : Bool) : disciplineTriggered true a b true true = true := by simp [disciplineTriggered]

example : disciplineTriggered true false true false true = true := by decide
example : disciplineTriggered true false true false false = false := by decide
```

</details>

> 第二十九条　市人民政府根据实际情况制定本条例的实施办法。

[第 29 条 · 实施办法制定 · 查看 Lean 形式化](内江市违法建设治理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施办法制定。实施办法由市政府根据实际情况制定 -/
def implementationMeasures (municipalGovernment basedOnLocalFacts : Bool) : Bool := municipalGovernment && basedOnLocalFacts

theorem implementationMeasuresRule (g : Bool) : implementationMeasures g false = false := by simp [implementationMeasures]

example : implementationMeasures true true = true := by decide
example : implementationMeasures true false = false := by decide
```

</details>

### [内江市石窟石刻保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47)

索引公布日 2026-07-30。

> 第二十八条　本条例自2026年10月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [内江市人民代表大会及其常务委员会立法条例](原文/内江市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 直接负责事项](条文补录801.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 听取职责核对](条文补录2801.lean#L13) · [第 14 条 · 公示公开要求](条文补录2401.lean#L11) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 18 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 并列义务](条文补录401.lean#L15) · [第 21 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 并列行为核对](条文补录2301.lean#L68) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 32 条 · 过半数](条文补录101.lean#L13) · [第 33 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L41) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 39 条 · 明确事项核对](条文补录3001.lean#L12) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 42 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 44 条 · 条件义务](条文补录401.lean#L54) · [第 45 条 · 阶段义务](条文补录501.lean#L15) · [第 46 条 · 报告报送要求](条文补录2401.lean#L37) · [47](内江市人民代表大会及其常务委员会立法条例.lean#L13) · [第 48 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 50 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 51 条 · 过半数](条文补录101.lean#L26) · [第 52 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 53 条 · 可选决策程序](条文补录3101.lean#L68) · [第 54 条 · 可选办理方式](条文补录3101.lean#L82) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 56 条 · 日数余量](条文补录001.lean#L14) · [第 57 条 · 明确事项核对](条文补录3001.lean#L25) · [第 58 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 59 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 60 条 · 日数余量](条文补录001.lean#L27) · [第 61 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 63 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L30) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 65 条 · 办理管理主体](条文补录2201.lean#L12) · [第 66 条 · 及时办理](条文补录1201.lean#L13) · [第 67 条 · 标准规范核对](条文补录1401.lean#L13) · [第 68 条 · 条件义务](条文补录401.lean#L67) · [第 69 条 · 主体许可行为](条文补录901.lean#L25) · [第 70 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 72 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 73 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 74 条 · 何时开始施行](条文补录14201.lean#L14) |
| [内江市城区农贸市场管理条例](原文/内江市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 层级职责核对](条文补录4701.lean#L43) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 标准规范核对](条文补录1401.lean#L26) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 10 条 · 数量下限](条文补录101.lean#L39) · [11](内江市城区农贸市场管理条例.lean#L11) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [16](内江市城区农贸市场管理条例.lean#L26) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 义务](行为规范001.lean#L23) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 21 条 · 及时办理](条文补录1201.lean#L26) · [第 22 条 · 法律法规转致](条文补录1001.lean#L26) · [第 23 条 · 罚款区间](条文补录001.lean#L53) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 何时开始施行](条文补录001.lean#L68) |
| [内江市城市市容和环境卫生管理条例](原文/内江市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 办理程度核对](条文补录2501.lean#L26) · [第 5 条 · 条件权利行使](条文补录901.lean#L38) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 7 条 · 制定编制主体](条文补录2201.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L41) · [9](内江市城市市容和环境卫生管理条例.lean#L11) · [第 10 条 · 标准规范核对](条文补录1401.lean#L39) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 12 条 · 禁令中的两个并列分支](条文补录14801.lean#L12) · [第 13 条 · 普遍禁止](条文补录701.lean#L40) · [第 14 条 · 条件许可行为](条文补录901.lean#L51) · [第 15 条 · 义务](行为规范001.lean#L45) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 19 条 · 鼓励事项](条文补录1501.lean#L40) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 明示途径核对](条文补录2701.lean#L38) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 23 条 · 阶段义务](条文补录501.lean#L28) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 罚款区间](条文补录001.lean#L108) · [第 27 条 · 罚款区间](条文补录001.lean#L121) · [第 28 条 · 罚款区间](数值规则.lean#L41) · [第 29 条 · 责令事项核对](条文补录2601.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L134) · [第 31 条 · 罚款区间](条文补录001.lean#L147) · [第 32 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 33 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 34 条 · 何时开始施行](条文补录001.lean#L160) |
| [内江市文明行为促进条例](原文/内江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [4](内江市文明行为促进条例.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [6](内江市文明行为促进条例.lean#L25) · [7](内江市文明行为促进条例.lean#L41) · [8](内江市文明行为促进条例.lean#L59) · [9](内江市文明行为促进条例.lean#L78) · [10](内江市文明行为促进条例.lean#L94) · [第 11 条 · 义务](行为规范001.lean#L52) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [14](内江市文明行为促进条例.lean#L111) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L44) · [16](内江市文明行为促进条例.lean#L128) · [17](内江市文明行为促进条例.lean#L145) · [18](内江市文明行为促进条例.lean#L166) · [19](内江市文明行为促进条例.lean#L188) · [第 20 条 · 制定文件](条文补录1601.lean#L51) · [第 21 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 22 条 · 鼓励事项](条文补录1501.lean#L54) · [第 23 条 · 制定文件](条文补录1601.lean#L64) · [第 24 条 · 并列义务](条文补录401.lean#L145) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L173) |
| [内江市海绵城市建设管理条例](原文/内江市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [5](内江市海绵城市建设管理条例.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 明确事项核对](条文补录3001.lean#L38) · [第 10 条 · 办理场合与履行记录](条文补录10701.lean#L12) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [14](内江市海绵城市建设管理条例.lean#L25) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 登记备案要求](条文补录2401.lean#L50) · [第 18 条 · 义务](行为规范001.lean#L59) · [19](内江市海绵城市建设管理条例.lean#L43) · [第 20 条 · 分项义务](条文补录301.lean#L55) · [21](内江市海绵城市建设管理条例.lean#L56) · [第 22 条 · 分项禁止](条文补录301.lean#L73) · [第 23 条 · 责任转致核对](条文补录3301.lean#L40) · [24](内江市海绵城市建设管理条例.lean#L68) · [第 25 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 26 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [28](内江市海绵城市建设管理条例.lean#L80) · [第 29 条 · 何时开始施行](条文补录001.lean#L186) |
| [内江市甜城湖保护条例](原文/内江市甜城湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [9](内江市甜城湖保护条例.lean#L11) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 层级履行核对](条文补录4701.lean#L73) · [第 14 条 · 协调关系核对](条文补录2701.lean#L51) · [第 15 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 16 条 · 规划方案核对](条文补录1401.lean#L52) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 18 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 19 条 · 直接负责事项](条文补录801.lean#L101) · [第 20 条 · 加强工作](条文补录1701.lean#L51) · [21](内江市甜城湖保护条例.lean#L25) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [25](内江市甜城湖保护条例.lean#L39) · [第 26 条 · 规定要求核对](条文补录1401.lean#L65) · [第 27 条 · 分项禁止](条文补录301.lean#L14) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 31 条 · 何时开始施行](条文补录14401.lean#L14) |
| [内江市生活垃圾管理条例](原文/内江市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [3](内江市生活垃圾管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [6](内江市生活垃圾管理条例.lean#L25) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 组织开展活动](条文补录1701.lean#L77) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 义务](行为规范001.lean#L66) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 13 条 · 义务](行为规范001.lean#L70) · [第 14 条 · 禁止](行为规范001.lean#L74) · [第 15 条 · 制定文件](条文补录1601.lean#L116) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L110) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [22](内江市生活垃圾管理条例.lean#L40) · [第 23 条 · 分项义务](条文补录301.lean#L111) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [第 26 条 · 分项义务](条文补录301.lean#L133) · [第 27 条 · 分项义务](条文补录301.lean#L156) · [28](内江市生活垃圾管理条例.lean#L59) · [第 29 条 · 法律法规转致](条文补录1001.lean#L78) · [第 30 条 · 罚款区间](条文补录001.lean#L199) · [第 31 条 · 罚款区间](数值规则.lean#L54) · [第 32 条 · 任一情形](条文补录001.lean#L214) · [第 33 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [34](内江市生活垃圾管理条例.lean#L78) · [第 35 条 · 何时开始施行](条文补录14201.lean#L31) |
| [内江市违法建设治理条例](原文/内江市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](内江市违法建设治理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 禁止](行为规范001.lean#L81) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 9 条 · 社会公开](条文补录1201.lean#L65) · [第 10 条 · 并列三项任务](条文补录1101.lean#L169) · [第 11 条 · 义务](行为规范001.lean#L85) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L142) · [14](内江市违法建设治理条例.lean#L29) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L25) · [17](内江市违法建设治理条例.lean#L50) · [18](内江市违法建设治理条例.lean#L62) · [第 19 条 · 两项禁止](条文补录601.lean#L66) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 条件许可行为](条文补录901.lean#L77) · [第 23 条 · 可选行为记录](条文补录9901.lean#L31) · [第 24 条 · 数量下限](条文补录101.lean#L104) · [第 25 条 · 法律法规转致](条文补录1001.lean#L104) · [26](内江市违法建设治理条例.lean#L80) · [第 27 条 · 罚款区间](数值规则.lean#L67) · [第 28 条 · 条件许可行为](条文补录901.lean#L90) · [29](内江市违法建设治理条例.lean#L93) · [第 30 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 31 条 · 何时开始施行](条文补录001.lean#L268) |
| [内江市优化营商环境条例](原文/内江市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 8 条 · 推动职责核对](条文补录2801.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 12 条 · 义务与禁止](条文补录601.lean#L14) · [第 13 条 · 两项禁止](条文补录601.lean#L27) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 15 条 · 并列四项任务](条文补录1101.lean#L26) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 18 条 · 并列三项任务](条文补录1101.lean#L52) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 20 条 · 加强工作](条文补录1701.lean#L38) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 22 条 · 鼓励事项](条文补录1501.lean#L12) · [第 23 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 27 条 · 并列两项任务](条文补录1101.lean#L78) · [第 28 条 · 并列两项任务](条文补录1101.lean#L91) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 32 条 · 禁止行为与对象同案核对](条文补录14802.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L93) · [第 34 条 · 层级履行核对](条文补录4701.lean#L28) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 何时开始施行](条文补录001.lean#L40) |
| [内江市城市园林绿化条例](原文/内江市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 工作日数余量](条文补录001.lean#L81) · [第 5 条 · 并列义务](条文补录401.lean#L106) · [第 6 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 7 条 · 比例下限](条文补录101.lean#L59) · [第 8 条 · 并列行为核对](条文补录2301.lean#L82) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 比例下限](条文补录101.lean#L79) · [第 15 条 · 制定编制主体](条文补录2201.lean#L25) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 义务](行为规范001.lean#L30) · [第 18 条 · 义务](行为规范001.lean#L34) · [第 19 条 · 当时授权分支核对](条文补录3701.lean#L40) · [第 20 条 · 罚款区间](数值规则.lean#L24) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 22 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 23 条 · 何时开始施行](条文补录001.lean#L95) |
| [内江市石窟石刻保护条例](原文/内江市石窟石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L177) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 4 条 · 层级职责核对](条文补录4701.lean#L88) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 主体许可行为](条文补录901.lean#L64) · [第 7 条 · 开展活动](条文补录1701.lean#L90) · [第 8 条 · 并列两项任务](条文补录1101.lean#L130) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 层级履行核对](条文补录4701.lean#L103) · [第 12 条 · 普遍禁止](条文补录701.lean#L66) · [第 13 条 · 并列义务](条文补录401.lean#L158) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 15 条 · 办理管理主体](条文补录2201.lean#L64) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 17 条 · 协调关系核对](条文补录2701.lean#L64) · [第 18 条 · 禁止行为](条文补录001.lean#L230) · [第 19 条 · 禁止行为](条文补录001.lean#L248) · [第 20 条 · 并列两项任务](条文补录1101.lean#L143) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 加强工作](条文补录1701.lean#L103) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 24 条 · 并列两项任务](条文补录1101.lean#L156) · [第 25 条 · 法律法规转致](条文补录1001.lean#L91) · [第 26 条 · 罚款上限](条文补录101.lean#L93) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L26) · [28](施行日期.lean#L1) |
