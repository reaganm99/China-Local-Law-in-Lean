# 榆林市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 524 / 524 个可计条号，其中 511 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [榆林市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743)

按索引 2024-06-04 公布版本，2024-06-04 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](榆林市地方立法条例.lean#L13)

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

### [榆林市城镇环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第三条　城镇环境卫生工作实行统一领导、分区负责、专业管理、绿色发展、公众参与、社会监督、损害担责的原则。

[第 3 条 · 工作组织原则 · 查看 Lean 形式化](榆林市城镇环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作组织原则。城镇环境卫生工作实行统一领导与分区负责。 -/
def sanitationOrganizationRule (unifiedLeadership regionalResponsibility : Bool) : Bool :=
  unifiedLeadership && regionalResponsibility
theorem sanitationOrganization : sanitationOrganizationRule true false = false := rfl
example : sanitationOrganizationRule true true = true := by decide
example : sanitationOrganizationRule false true = false := by decide
```

</details>

> 第二十七条　禁止在市区内饲养鸡、羊、猪、牛、兔等家禽家畜。违反规定的，责令限期处理；逾期不处理的，予以没收，并处五十元的罚款。因教学、科研以及其他特殊需要饲养的除外。
> 城镇居民饲养宠物不得影响环境卫生，对宠物在公共场所排放的粪便，饲养人应当即时清除。违反规定的，处五十元的罚款。

[第 27 条 · 市区违规饲养家禽家畜的逾期处置 · 查看 Lean 形式化](榆林市城镇环境卫生管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区违规饲养家禽家畜的逾期处置。市区违规饲养且逾期不处理的，予以没收并处五十元罚款，法定特殊需要除外。 -/
def livestockLateDispositionRule (urban keepsLivestock specialNeed overdue : Bool) : Bool × Nat :=
  if urban && keepsLivestock && !specialNeed && overdue then (true, 50) else (false, 0)
theorem livestockLateDisposition : livestockLateDispositionRule true true false true = (true, 50) := rfl
example : livestockLateDispositionRule true true false true = (true, 50) := by decide
example : livestockLateDispositionRule true true true true = (false, 0) := by decide
```

</details>

### [榆林市城镇生活饮用水二次供水管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303)

索引公布日 2023-11-06，施行日 2024-01-01。

> 第三条　本条例所称城镇居民住宅生活饮用水二次供水（以下简称二次供水）是指将城镇公共集中式供水的管道水通过储存、加压等设施提供给居民家庭的供水方式。
> 本条例所称二次供水设施是指为二次供水设置的泵房、水池（箱）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。

[第 3 条 · 二次供水方式的定义 · 查看 Lean 形式化](榆林市城镇生活饮用水二次供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水方式的定义。通过储存、加压等设施将城镇公共集中式供水的管道水提供给居民家庭的，为二次供水。 -/
def secondarySupplyRule (centralPiped usesSecondaryFacilities servesHouseholds : Bool) : Bool :=
  centralPiped && usesSecondaryFacilities && servesHouseholds
theorem secondarySupply : secondarySupplyRule false true true = false := rfl
example : secondarySupplyRule true true true = true := by decide
example : secondarySupplyRule true false true = false := by decide
```

</details>

> 第十二条　二次供水设施的设计和施工应当执行国家和地方有关技术标准和规范，并符合下列要求：
> （一）二次供水设施应当独立设置，不得与消防、非饮用水等设施混用，并采取防倒流措施；
> （二）设置余氯（总氯）、浊度、pH等水质在线监测仪表，并具有数据传输功能；
> （三）涉及饮用水卫生安全的产品应当按照有关规定进行安全性评价，符合国家卫生标准和卫生规范。禁止使用国家明令禁止和淘汰的管材、配件及设备；
> （四）储水设施应当密封，符合结实牢固、内壁光洁，不渗漏、耐腐蚀，加盖加锁、防冻保暖等要求；
> （五）储水设施和泵房周围10米范围内不得设置化粪池、渗水井和其他污染源，不得堆放有毒、有害、易腐蚀物质；周围2米范围内不得有污水管线和污染物；
> （六）设置门禁、视频监控、入侵警报系统等物防、技防安全防范措施；
> （七）泵房及水泵应采取减震防噪措施，并应符合现行国家标准的规定；
> （八）水表出户、一户一表、计量到户；
> （九）法律、法规和规章规定的其他要求。

[第 12 条 · 水表设置与计量要求 · 查看 Lean 形式化](榆林市城镇生活饮用水二次供水管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水表设置与计量要求。二次供水设施设计施工须落实水表出户、一户一表、计量到户。 -/
def meteringRequirementsRule (outsideResidence onePerHousehold perHouseholdBilling : Bool) : Bool :=
  outsideResidence && onePerHousehold && perHouseholdBilling
theorem meteringRequirements : meteringRequirementsRule true false true = false := rfl
example : meteringRequirementsRule true true true = true := by decide
example : meteringRequirementsRule true false true = false := by decide
```

</details>

> 第二十六条　违反本条例第二十条第三款规定，二次供水设施管理单位隐瞒、缓报、谎报水质突发事件或者水质信息的，由供水行政主管部门给予警告，并处三万元的罚款。

[第 26 条 · 管理单位违规报告的处罚 · 查看 Lean 形式化](榆林市城镇生活饮用水二次供水管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理单位违规报告的处罚。管理单位隐瞒、缓报或谎报所涉事件或信息的，由供水主管部门警告并处三万元罚款。 -/
def waterReportSanctionRule (managementUnit conceal delay falsify : Bool) : Bool × Nat :=
  if managementUnit && (conceal || delay || falsify) then (true, 30000) else (false, 0)
theorem waterReportSanction : waterReportSanctionRule true false true false = (true, 30000) := rfl
example : waterReportSanctionRule true false false true = (true, 30000) := by decide
example : waterReportSanctionRule true false false false = (false, 0) := by decide
```

</details>

### [榆林市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9)

索引公布日 2021-11-08，施行日 2021-12-01。

> 第十四条　 道路和管线敷设施工应当符合下列扬尘污染防治要求：
> 1.  实施路面切割、挖掘、破碎、清扫等作业时，采取洒水、喷淋等抑尘措施；
> （二）采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖、洒水等抑尘措施；
> （三）道路或者绿地内各类管线敷设工程完工后，及时恢复路面或者绿化。

[第 14 条 · 道路和管线敷设施工 · 查看 Lean 形式化](榆林市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路和管线敷设施工。按作业、分段施工和回填、完工恢复三个环节分别核对。各环节适用时须满足相应要求。 -/
def complies (dustWork dustSuppression segmentedExcavation segmentedBackfill
    trenchBackfilled trenchDustSuppression completedInRoadOrGreenSpace
    timelyRestoration : Bool) : Bool :=
  (!dustWork || dustSuppression) && segmentedExcavation && segmentedBackfill &&
    (!trenchBackfilled || trenchDustSuppression) &&
    (!completedInRoadOrGreenSpace || timelyRestoration)

theorem missingRestorationFails (work suppression excavation backfill trench trenchProtected : Bool) :
    complies work suppression excavation backfill trench trenchProtected true false = false := by
  simp [complies]

example : complies true true true true true true true true = true := by decide
example : complies true false true true true true true true = false := by decide
example : complies false false true false false false false false = false := by decide
example : complies true true true true true false true true = false := by decide
```

</details>

> 第二十三条　鼓励农民和农业生产经营组织通过农田防护林的栽植、冬小麦及其它越冬作物的生物覆盖和留茬、秸秆覆盖等方式，防止农田扬尘污染。

[第 23 条 · 农田扬尘污染防治 · 查看 Lean 形式化](榆林市扬尘污染防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田扬尘污染防治。以农民和农业生产经营组织为鼓励对象，列出原文明确列举的防护林、越冬作物覆盖、留茬和秸秆覆盖方式。 -/
inductive Actor where
  | farmer | agriculturalOrganization | other

inductive Method where
  | shelterbelt | overwinteringCropCover | stubble | strawCover | other

def expresslyEncouraged (actor : Actor) (method : Method)
    (preventsFarmlandDust : Bool) : Bool :=
  preventsFarmlandDust &&
    (match actor with
    | .farmer | .agriculturalOrganization => true
    | .other => false) &&
    (match method with
    | .shelterbelt | .overwinteringCropCover | .stubble | .strawCover => true
    | .other => false)

theorem organizationStrawCoverEncouraged :
    expresslyEncouraged .agriculturalOrganization .strawCover true = true := by decide

example : expresslyEncouraged .farmer .stubble true = true := by decide
example : expresslyEncouraged .other .shelterbelt true = false := by decide
example : expresslyEncouraged .farmer .overwinteringCropCover false = false := by decide
```

</details>

### [榆林市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7)

索引公布日 2022-04-26，施行日 2022-06-01。

> 第九条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
> （一）着装整洁得体，言行举止文明有礼，不大声喧哗，不使用低俗语言，不争吵谩骂。
> （二）等候服务依次排队，有序礼让；乘坐公共交通工具和升降电梯时先下后上，使用楼梯、扶手电梯或者天桥、地下通道等过街设施时靠右侧通行。
> （三）爱护公共设施，不得侵占、损毁或者以不恰当的方式使用公共设施。
> （四）在公共场所组织或者开展娱乐、健身等活动，应当遵守公共场所管理者有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染；不得违反规定使用音响器材产生过大音量。乘坐公共交通工具尽量避免产生噪声对周围人员造成干扰。
> （五）在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范。
> （六）观看文艺演出、体育比赛等活动，应当注重礼仪，有序出入，文明喝彩，服从管理，随身带走垃圾。
> （七）不得违反规定销售、燃放烟花爆竹。
> （八）其他维护公共场所秩序的文明行为规范。

[第 9 条 · 第九条第四项公共场所活动 · 查看 Lean 形式化](榆林市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第四项公共场所活动。娱乐健身活动须遵守区域、时段和音量规定，并采取有效防噪措施。 -/
def activityCompliant (area time volume prevention : Bool) : Bool :=
  area && time && volume && prevention
theorem noise_prevention_required (a t v : Bool) :
    activityCompliant a t v false = false := by
  simp [activityCompliant]
example : activityCompliant true true true true = true := rfl
example : activityCompliant true false true true = false := rfl
```

</details>

> 第十条　在维护公共环境卫生方面，应当遵守下列文明行为规范：
> （一）维护公共场所干净整洁，不得随地吐痰、便溺，不得乱扔果皮、纸屑、烟头、口香糖、饮料瓶、包装袋等废弃物，不得随意张贴（喷涂）广告、散发传单。
> （二）文明如厕，保持公厕卫生。
> （三）自觉遵守有关禁止吸烟的规定，不得在室内工作场所、室内公共场所、公共交通工具等禁止吸烟的场所内吸烟；在非禁止吸烟场所吸烟时合理避开他人。
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等呼吸道传染性疾病时佩戴口罩。
> （五）履行传染病防治有关义务，主动配合执行预防、控制以及应急措施，如实提供有关情况。
> （六）不得非法猎捕、交易、运输和食用野生动物。
> （七）参与垃圾减量，减少垃圾生成，做到分类投放。
> （八）其他维护公共环境卫生的文明行为规范。

[第 10 条 · 第十条第七项垃圾减量 · 查看 Lean 形式化](榆林市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第七项垃圾减量。参与垃圾减量、减少垃圾生成并分类投放。 -/
def wasteConduct (participates reduces sorts : Bool) : Bool :=
  participates && reduces && sorts
theorem sorting_required (p r : Bool) : wasteConduct p r false = false := by
  simp [wasteConduct]
example : wasteConduct true true true = true := rfl
example : wasteConduct true true false = false := rfl
```

</details>

> 第十六条　在餐桌文明方面，应当遵守下列文明行为规范：
> （一）厉行节约，反对浪费。在家庭生活中，按照日常生活实际需要采购、储存和制作食品；外出就餐时，合理点餐、取餐；操办婚丧嫁娶等活动时，按照人数适度安排餐饮。
> （二）培养卫生健康的用餐习惯，推行分餐制，使用公筷公勺。
> （三）文明饮酒，不劝酒、不拼酒，不酗酒闹事。
> 餐饮服务经营者主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐。

[第 16 条 · 第十六条餐饮经营者提示方式 · 查看 Lean 形式化](榆林市文明行为促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条餐饮经营者提示方式。经营者可在醒目位置张贴或摆放标识，或者由服务人员提示说明。 -/
def usesReminderMethod (posted displayed prominent staff : Bool) : Bool :=
  ((posted || displayed) && prominent) || staff
theorem staff_reminder_suffices (p d v : Bool) :
    usesReminderMethod p d v true = true := by
  simp [usesReminderMethod]
example : usesReminderMethod true false true false = true := rfl
example : usesReminderMethod true false false false = false := rfl
```

</details>

> 第十八条　公民应当文明就医，尊重和配合医疗卫生人员工作，遵守诊疗制度和医疗卫生服务秩序，不得侮辱、诽谤、威胁、殴打医疗卫生人员，通过合法途径解决医疗纠纷，不得在医疗场所聚众闹事。
> 医疗卫生人员应当遵守行业规范，恪守医德，关心爱护并平等对待患者，尊重患者人格尊严，保护患者隐私。

[第 18 条 · 第十八条医疗纠纷处理秩序 · 查看 Lean 形式化](榆林市文明行为促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条医疗纠纷处理秩序。医疗纠纷通过合法途径解决，且不得在医疗场所聚众闹事。 -/
def disputeConductCompliant (lawfulRoute groupDisruption : Bool) : Bool :=
  lawfulRoute && !groupDisruption
theorem disruption_precludes_compliance (lawful : Bool) :
    disputeConductCompliant lawful true = false := by
  simp [disputeConductCompliant]
example : disputeConductCompliant true false = true := rfl
example : disputeConductCompliant true true = false := rfl
```

</details>

> 第二十一条　在践行社会主义核心价值观，弘扬社会正气方面，倡导下列文明行为：
> （一）积极参与文化教育、生态环保、赛会服务、社会治理等志愿服务活动；
> （二）积极参与扶贫、济困、扶老、助残、救孤、助学、赈灾、医疗救助等公益活动；
> （三）无偿献血，捐献造血干细胞、人体组织、人体器官、遗体；
> （四）其他弘扬社会正气的文明行为。

[第 21 条 · 第二十一条第一项所列志愿服务 · 查看 Lean 形式化](榆林市文明行为促进条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第一项所列志愿服务。倡导参与文化教育、生态环保、赛会服务和社会治理志愿服务。 -/
def listedVolunteerService (education environment events governance : Bool) : Bool :=
  education || environment || events || governance
theorem environmental_volunteering_encouraged (e s g : Bool) :
    listedVolunteerService e true s g = true := by
  simp [listedVolunteerService]
example : listedVolunteerService false true false false = true := rfl
example : listedVolunteerService false false false false = false := rfl
```

</details>

> 第二十七条　市、县（市、区）人民政府及其有关部门应当加强与文明行为促进工作有关的公共服务设施的规划、建设和管理：
> （一）道路、桥梁、公共交通工具、公交站牌、电子监控、标志标线等交通设施；
> （二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
> （三）盲道、坡道、电梯等无障碍设施；
> （四）公共厕所、垃圾分类投放箱及其指示、标识牌等公共环卫设施；
> （五）图书馆、博物馆、科技馆、爱国主义教育基地等公共文化设施；
> （六）公园、广场、居民区等场所的休闲健身娱乐设施；
> （七）居住小区、街道、楼宇、门牌等地名标志、标识；
> （八）社会主义核心价值观主题景观、文明行为引导标识、法治宣传栏和公益广告宣传等设施；
> （九）其他与文明行为促进工作有关的公共服务设施。

[第 27 条 · 第二十七条第三至五项公共服务设施 · 查看 Lean 形式化](榆林市文明行为促进条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第三至五项公共服务设施。政府及有关部门加强无障碍、公共环卫及公共文化设施的规划、建设和管理。 -/
inductive FacilityWork where
  | planning | construction | management | sale
def coveredFacilityWork (accessibility sanitation culture : Bool) (work : FacilityWork) : Bool :=
  (accessibility || sanitation || culture) &&
    (match work with | .sale => false | _ => true)
theorem accessibility_planning_covered (s c : Bool) :
    coveredFacilityWork true s c .planning = true := rfl
example : coveredFacilityWork false true false .management = true := rfl
example : coveredFacilityWork true false false .sale = false := rfl
```

</details>

### [榆林市无定河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第三条　无定河流域水污染防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。

[第 3 条 · 第三条公众参与和损害担责 · 查看 Lean 形式化](榆林市无定河流域水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条公众参与和损害担责。防治工作遵循公众参与和损害担责原则。 -/
def meetsParticipationAndResponsibility (participation responsibility : Bool) : Bool :=
  participation && responsibility
theorem participation_required (p r : Bool)
    (h : meetsParticipationAndResponsibility p r = true) : p = true := by
  cases p <;> cases r <;> simp_all [meetsParticipationAndResponsibility]
example : meetsParticipationAndResponsibility true true = true := rfl
example : meetsParticipationAndResponsibility false true = false := rfl
```

</details>

> 第四条　本条例所称水污染，是指水体因某种物质的介入，而导致其化学、物理、生物或者放射性等方面特性的改变，从而影响水的有效利用，危害公众健康或者破坏生态环境，造成水质恶化的现象。

[第 4 条 · 第四条水污染定义 · 查看 Lean 形式化](榆林市无定河流域水污染防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条水污染定义。以物质介入引起特性改变、影响有效利用、危害健康或破坏生态环境及水质恶化为条件。 -/
def waterPollution (change impaired health ecology deterioration : Bool) : Bool :=
  change && impaired && (health || ecology) && deterioration
theorem deterioration_required (c i h e : Bool) :
    waterPollution c i h e false = false := by
  simp [waterPollution]
example : waterPollution true true false true true = true := rfl
example : waterPollution true true false false true = false := rfl
```

</details>

> 第七条　无定河流域实行河湖长制，市、县（市、区）、乡（镇）分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。

[第 7 条 · 第七条河湖长制分级职责 · 查看 Lean 形式化](榆林市无定河流域水污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条河湖长制分级职责。市、县级和乡镇按级按段负责本行政区域内河湖工作。 -/
inductive RiverChiefLevel where
  | city | county | township
def assignedRiverDuties (_ : RiverChiefLevel) (inArea assignedSection : Bool) : Bool :=
  inArea && assignedSection
theorem outside_jurisdiction_excluded (level : RiverChiefLevel) (sectionAssigned : Bool) :
    assignedRiverDuties level false sectionAssigned = false := rfl
example : assignedRiverDuties .township true true = true := rfl
example : assignedRiverDuties .county true false = false := rfl
```

</details>

> 第二十二条　市、县（市、区）人民政府及其有关部门应当通过政府网站、新闻媒体和其他便于公众知晓的方式，公开以下无定河流域水环境信息：
> （一）省人民政府划定的水功能区划中的保护区；
> （二）集中式饮用水源、供水单位供水和用户水龙头出水水质等饮用水安全状况；
> （三）县（市、区）限期达标计划；
> （四）纳入国家重点监控的城镇污水集中处理设施、涉水排放的工业企业的污染物实时排放情况，包括检测时间、监测点位、污染物种类、标准限值、达标情况、排放方式及排放去向等；
> （五）约谈情况；
> （六）其他应当依法公开的信息。

[第 22 条 · 第二十二条前三类公开事项及约谈情况 · 查看 Lean 形式化](榆林市无定河流域水污染防治条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条前三类公开事项及约谈情况。政府及有关部门应公开保护区、饮用水安全状况、限期达标计划及约谈情况。 -/
def disclosureComplete (protectedAreas drinkingWater plans interviews : Bool) : Bool :=
  protectedAreas && drinkingWater && plans && interviews
theorem interview_disclosure_required (a w p : Bool) :
    disclosureComplete a w p false = false := by
  simp [disclosureComplete]
example : disclosureComplete true true true true = true := rfl
example : disclosureComplete true true true false = false := rfl
```

</details>

> 第二十四条　禁止向无定河流域水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水。
> 向无定河流域水体排放含低放射性物质的废水，应当符合国家有关放射性污染防治的规定和标准。

[第 24 条 · 行政规范 · 查看 Lean 形式化](榆林市无定河流域水污染防治条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政规范。无定河流域水体禁止排放倾倒放射性固废及含高中放射性物质废水，低放射性废水排放须符合国标。 -/
def radioactiveWasteDischargeBan24 (wudingWater bodyDischargeOrDump radioactiveSolid highWastewater mediumWastewater : Bool) : Bool := wudingWater && bodyDischargeOrDump && (radioactiveSolid || highWastewater || mediumWastewater)
theorem radioactiveWasteDischargeBan24Positive : radioactiveWasteDischargeBan24 true true false false true = true := rfl
example : radioactiveWasteDischargeBan24 true true false false true = true := rfl
example : radioactiveWasteDischargeBan24 false true true true true = false := rfl
def lowWastewaterCompliance24 (wudingWater lowWastewater compliesNationalRules compliesNationalStandards : Bool) : Bool :=
  wudingWater && lowWastewater && compliesNationalRules && compliesNationalStandards
example : lowWastewaterCompliance24 true true true true = true := rfl
example : lowWastewaterCompliance24 true true true false = false := rfl
```

</details>

### [榆林市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e)

索引公布日 2023-05-04，施行日 2023-06-01。

> 第一条　为了加强机动车停车治理，合理引导停车需求，规范停车秩序，促进城市交通可持续发展，根据《中华人民共和国道路交通安全法》《陕西省实施<中华人民共和国道路交通安全法>办法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的停车需求及秩序 · 查看 Lean 形式化](榆林市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的停车需求及秩序。合理引导停车需求并规范停车秩序是条例所列目的。 -/
def parkingPurposeRule (guidesDemand regulatesOrder : Bool) : Bool :=
  guidesDemand && regulatesOrder
theorem parkingPurpose : parkingPurposeRule true true = true := rfl
example : parkingPurposeRule true true = true := by decide
example : parkingPurposeRule true false = false := by decide
```

</details>

> 第二条　市、县（市、区）人民政府所在地城市建成区机动车停车场规划、建设、使用以及停车管理、服务适用本条例。
> 公共交通、道路客货运输车辆和危险化学品运输车辆等专用停车场的规划、建设、管理，适用国家和本省、市其他有关规定。

[第 2 条 · 普通停车的地域和事项适用范围 · 查看 Lean 形式化](榆林市机动车停车管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通停车的地域和事项适用范围。市县政府所在地城市建成区内的普通机动车停车事项纳入本条例。 -/
def parkingCoverageRule (builtUp seat ordinary : Bool) : Bool :=
  builtUp && seat && ordinary
theorem parkingCoverage : parkingCoverageRule true true false = false := rfl
example : parkingCoverageRule true true true = true := by decide
example : parkingCoverageRule true true false = false := by decide
```

</details>

> 第十五条　既有住宅小区配建的停车场不能满足业主停车需求的，在不影响消防安全、道路通行等情况下，经业主依法共同决定，可以统筹利用业主共有道路、场地划定业主共有的停车泊位。

[第 15 条 · 小区规划共有泊位的条件 · 查看 Lean 形式化](榆林市机动车停车管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小区规划共有泊位的条件。停车需求未满足且道路通行、消防安全等条件无不利影响时，还须业主依法共同决定。 -/
def sharedParkingRule (shortage noAdverseImpact jointDecision : Bool) : Bool :=
  shortage && noAdverseImpact && jointDecision
theorem sharedParking : sharedParkingRule true true false = false := rfl
example : sharedParkingRule true true true = true := by decide
example : sharedParkingRule true false true = false := by decide
```

</details>

> 第二十条　任何单位和个人不得擅自在道路停车泊位上设置地桩、地锁等障碍，或者以其他方式阻碍、影响道路停车泊位的使用，但因市政公用设施日常维护或者大修改造等需要影响泊位使用的除外。

[第 20 条 · 擅自影响道路停车泊位使用 · 查看 Lean 形式化](榆林市机动车停车管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自影响道路停车泊位使用。因市政设施维护或改造等需要影响使用的，适用例外。 -/
def roadParkingObstructionRule (unauthorized interference maintenanceException : Bool) : Bool :=
  unauthorized && interference && !maintenanceException
theorem roadParkingObstruction : roadParkingObstructionRule true true true = false := rfl
example : roadParkingObstructionRule true true false = true := by decide
example : roadParkingObstructionRule true true true = false := by decide
```

</details>

### [榆林市气象灾害防御重点单位气象安全管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935)

索引公布日 2025-08-04，施行日 2025-10-01。

> 第七条　下列单位可以确定为重点单位：
> （一）学校、医院、大型商场、体育场馆、火车站、客运车站、客运码头、民用机场、旅游景区等人员密集场所的单位或者运行管理单位；
> （二）易燃易爆物品、危险化学品、放射性物品等危险物品的生产、经营、运输、储存、使用单位；
> （三）重大基础设施、大型工程、公共工程等工程的建设单位；
> （四）公路（含高速公路）、铁路、水路、城市公共交通、航空等运行、管理单位；
> （五）电力、燃气、供水、通信、广电等对国计民生有重大影响的企业事业单位；
> （六）全国和省级重点文物保护单位以及博物馆、档案馆，古树名木责任单位；
> （七）大型生产、制造企业，矿山企业或者劳动密集型企业；
> （八）其他受气象灾害影响可能造成较大人员伤亡、经济损失或者发生较严重安全事故的单位。

[第 7 条 · 第七条第三、四、六项单位认定 · 查看 Lean 形式化](榆林市气象灾害防御重点单位气象安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第三、四、六项单位认定。工程建设单位、交通运行管理单位及所列文物保护等单位可确定为重点单位。 -/
def eligibleOnSelectedGrounds (construction transport heritage : Bool) : Bool :=
  construction || transport || heritage
theorem transport_operator_eligible (c h : Bool) :
    eligibleOnSelectedGrounds c true h = true := by
  simp [eligibleOnSelectedGrounds]
example : eligibleOnSelectedGrounds false true false = true := rfl
example : eligibleOnSelectedGrounds false false false = false := rfl
```

</details>

### [榆林市生活垃圾分类管理办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e)

索引公布日 2025-12-03，施行日 2026-01-01。

> 第三条　生活垃圾分为以下四类：
> （一）可回收物，指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）有害垃圾，指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品和电池等；
> （三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾；
> （四）其他垃圾，指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。

[第 3 条 · 第三条四类生活垃圾 · 查看 Lean 形式化](榆林市生活垃圾分类管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条四类生活垃圾。其他垃圾是前三类以外的生活垃圾。 -/
def isOtherWaste (recyclable hazardous kitchen : Bool) : Bool :=
  !(recyclable || hazardous || kitchen)
theorem recyclable_not_other (h k : Bool) : isOtherWaste true h k = false := rfl
example : isOtherWaste false false false = true := rfl
example : isOtherWaste false true false = false := rfl
```

</details>

### [榆林市红碱淖国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5)

索引公布日 2025-04-08，施行日 2025-07-01。

> 第一条　为了加强红碱淖国家级自然保护区（以下简称红碱淖保护区）的保护和管理，维护其生态功能和生物多样性，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》、《中华人民共和国自然保护区条例》等有关法律法规，结合实际，制定本条例。

[第 1 条 · 立法目的中的保护区保护与管理 · 查看 Lean 形式化](榆林市红碱淖国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的保护区保护与管理。加强红碱淖保护区的保护和管理是条文列明的目的。 -/
def reservePurposeRule (protect manage : Bool) : Bool :=
  protect && manage
theorem reservePurpose : reservePurposeRule true false = false := rfl
example : reservePurposeRule true true = true := by decide
example : reservePurposeRule false true = false := by decide
```

</details>

> 第十五条　红碱淖保护区内禁止下列行为，但法律、行政法规另有规定的除外：
> （一）非法野外用火；
> （二）非法采集野生植物或者破坏其生长环境；
> （三）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；
> （四）违法运输、交易野生动物，破坏野生动物栖息地；
> （五）从事捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的；
> （六）法律法规禁止的其他行为。

[第 15 条 · 保护区开矿及上位法例外 · 查看 Lean 形式化](榆林市红碱淖国家级自然保护区条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区开矿及上位法例外。保护区内禁止开矿，法律或行政法规另有规定的除外。 -/
def reserveMiningRule (inside mining legalException : Bool) : Bool :=
  inside && mining && !legalException
theorem reserveMining : reserveMiningRule true true true = false := rfl
example : reserveMiningRule true true false = true := by decide
example : reserveMiningRule false true false = false := by decide
```

</details>

> 第二十条　红碱淖保护区管理机构应当逐步恢复红碱淖保护区内植被，适当进行人工促进更新、补植，宜林则林、宜草则草，修复水生植物群落，对靠近湖泊的区域可以选择耐寒、耐旱、耐盐碱的本地多年生植物；加强水生生物资源养护，开展增殖放流，提升红碱淖保护区生态功能。

[第 20 条 · 管理机构逐步恢复植被的职责 · 查看 Lean 形式化](榆林市红碱淖国家级自然保护区条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机构逐步恢复植被的职责。保护区管理机构负有逐步恢复区内植被的职责。 -/
def vegetationDutyRule (managementAgency withinReserve gradualRestoration : Bool) : Bool :=
  !(managementAgency && withinReserve) || gradualRestoration
theorem vegetationDuty : vegetationDutyRule true true false = false := rfl
example : vegetationDutyRule true true true = true := by decide
example : vegetationDutyRule true true false = false := by decide
```

</details>

> 第二十三条　红碱淖保护区内船舶应当在科学划定的航行区域内航行，严格执行限速、降噪、限定通航时间等相关要求，减少对水生生物、候鸟栖息繁殖空间的挤占和干扰。

[第 23 条 · 船舶航区和通航时间 · 查看 Lean 形式化](榆林市红碱淖国家级自然保护区条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶航区和通航时间。保护区内船舶须符合航行区域及通航时间要求。 -/
def navigationComplianceRule (inside designatedArea allowedTime : Bool) : Bool :=
  !inside || (designatedArea && allowedTime)
theorem navigationCompliance : navigationComplianceRule true true false = false := rfl
example : navigationComplianceRule true true true = true := by decide
example : navigationComplianceRule true false true = false := by decide
```

</details>

### [榆林市统万城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990)

索引公布日 2025-08-04，施行日 2025-10-01。

> 第十四条　在统万城遗址保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法报经批准，并保证统万城遗址的安全。

[第 14 条 · 统万城遗址保护范围内的建设工程 · 查看 Lean 形式化](榆林市统万城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统万城遗址保护范围内的建设工程。文物保护工程以外的建设工程原则上禁止。特殊情况确需进行的，必须依法获批并保证遗址安全。 -/
def passesConstructionRestriction (insideProtectedArea heritageConservation
    exceptionalNeed lawfulApproval siteSafetyGuaranteed : Bool) : Bool :=
  !insideProtectedArea || heritageConservation ||
    (exceptionalNeed && lawfulApproval && siteSafetyGuaranteed)

theorem approvalRequiredForOtherConstruction (exceptionalNeed safety : Bool) :
    passesConstructionRestriction true false exceptionalNeed false safety = false := by
  simp [passesConstructionRestriction]

example : passesConstructionRestriction true false true true true = true := by decide
example : passesConstructionRestriction true false true true false = false := by decide
example : passesConstructionRestriction true true false false false = true := by decide
example : passesConstructionRestriction true false false true true = false := by decide
```

</details>

### [榆林市陕北民歌保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d)

索引公布日 2025-12-02。

> 第三十二条　本条例自2026年1月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [榆林市地方立法条例](原文/榆林市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 可选决策程序](条文补录3101.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L26) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 25 条 · 可选行为记录](条文补录9901.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L39) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 报告报送要求](条文补录2401.lean#L11) · [32](榆林市地方立法条例.lean#L13) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 过半数](条文补录101.lean#L26) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选办理方式](条文补录3101.lean#L68) · [第 39 条 · 条件义务](条文补录401.lean#L41) · [第 40 条 · 及时办理](条文补录1201.lean#L13) · [第 41 条 · 及时办理](条文补录1201.lean#L26) · [第 42 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 43 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 44 条 · 决定审批主体](条文补录2201.lean#L12) · [第 45 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 46 条 · 过半数](条文补录101.lean#L41) · [第 47 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 48 条 · 办理程度核对](条文补录2501.lean#L13) · [第 49 条 · 督促职责核对](条文补录2801.lean#L52) · [第 50 条 · 义务](行为规范001.lean#L12) · [第 51 条 · 阶段义务](条文补录501.lean#L28) · [第 52 条 · 清单义务适用](条文补录2001.lean#L13) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 54 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 55 条 · 数量下限](条文补录101.lean#L54) · [第 56 条 · 阶段义务](条文补录501.lean#L41) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 59 条 · 条件义务](条文补录401.lean#L54) · [第 60 条 · 义务](行为规范001.lean#L16) · [第 61 条 · 阶段义务](条文补录501.lean#L54) · [第 62 条 · 义务](行为规范001.lean#L20) · [第 63 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 65 条 · 主体许可行为](条文补录901.lean#L12) · [第 66 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 67 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 68 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 69 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 70 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 71 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 72 条 · 过半数](条文补录101.lean#L66) · [第 73 条 · 任一情形](条文补录001.lean#L14) · [第 74 条 · 日数余量](条文补录001.lean#L31) · [第 75 条 · 日数余量](条文补录001.lean#L44) · [第 76 条 · 条件与行为同案核对](条文补录14802.lean#L11) · [第 77 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 78 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 79 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 80 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 81 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 82 条 · 何时开始施行](条文补录14201.lean#L14) |
| [榆林市城镇环境卫生管理条例](原文/榆林市城镇环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](榆林市城镇环境卫生管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列四项任务](条文补录1101.lean#L26) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 并列三项任务](条文补录1101.lean#L39) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 义务与禁止](条文补录601.lean#L14) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 罚款区间](条文补录001.lean#L57) · [第 16 条 · 分句条件义务](条文补录601.lean#L27) · [第 17 条 · 罚款区间](条文补录001.lean#L71) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 决定审批主体](条文补录2201.lean#L25) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L31) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 禁止行为](条文补录001.lean#L84) · [27](榆林市城镇环境卫生管理条例.lean#L22) · [第 28 条 · 明示途径核对](条文补录2701.lean#L51) · [第 29 条 · 普遍义务](条文补录701.lean#L14) · [第 30 条 · 义务](行为规范001.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L105) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 33 条 · 罚款区间](数值规则.lean#L11) · [第 34 条 · 组织实施主体](条文补录2201.lean#L38) · [第 35 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 36 条 · 司法机关追究分支](条文补录1001.lean#L13) · [第 37 条 · 分句条件义务](条文补录601.lean#L40) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 41 条 · 何时开始施行](条文补录14201.lean#L31) |
| [榆林市城镇生活饮用水二次供水管理条例](原文/榆林市城镇生活饮用水二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](榆林市城镇生活饮用水二次供水管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [12](榆林市城镇生活饮用水二次供水管理条例.lean#L23) · [第 13 条 · 条件禁止](条文补录401.lean#L80) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 数量下限](条文补录101.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 义务](行为规范001.lean#L54) · [第 19 条 · 标准规范核对](条文补录1401.lean#L26) · [第 20 条 · 提前量](条文补录101.lean#L97) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 22 条 · 罚款区间](条文补录001.lean#L118) · [第 23 条 · 罚款区间](条文补录001.lean#L131) · [第 24 条 · 罚款区间](条文补录001.lean#L145) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [26](榆林市城镇生活饮用水二次供水管理条例.lean#L43) · [第 27 条 · 罚款区间](条文补录001.lean#L158) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 何时开始施行](条文补录001.lean#L172) |
| [榆林市扬尘污染防治条例](原文/榆林市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列三项任务](条文补录1101.lean#L52) · [第 7 条 · 分句条件义务](条文补录601.lean#L53) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L61) · [第 10 条 · 如实提供](条文补录1201.lean#L39) · [第 11 条 · 并列两项任务](条文补录1101.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L65) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [14](榆林市扬尘污染防治条例.lean#L11) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 19 条 · 分句条件义务](条文补录601.lean#L79) · [第 20 条 · 清单义务适用](条文补录2001.lean#L69) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [23](榆林市扬尘污染防治条例.lean#L35) · [第 24 条 · 罚款区间](条文补录001.lean#L185) · [第 25 条 · 罚款区间](条文补录001.lean#L198) · [第 26 条 · 罚款区间](条文补录001.lean#L211) · [第 27 条 · 罚款区间](条文补录001.lean#L224) · [第 28 条 · 罚款区间](条文补录001.lean#L240) · [第 29 条 · 罚款区间](条文补录001.lean#L253) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录001.lean#L270) |
| [榆林市文明行为促进条例](原文/榆林市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L47) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 并列两项任务](条文补录1101.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L72) · [第 8 条 · 义务](行为规范001.lean#L76) · [9](榆林市文明行为促进条例.lean#L11) · [10](榆林市文明行为促进条例.lean#L32) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 分项义务](条文补录301.lean#L64) · [第 13 条 · 分项义务](条文补录301.lean#L84) · [第 14 条 · 分项义务](条文补录301.lean#L105) · [第 15 条 · 分项义务](条文补录301.lean#L126) · [16](榆林市文明行为促进条例.lean#L52) · [第 17 条 · 分项义务](条文补录301.lean#L147) · [18](榆林市文明行为促进条例.lean#L69) · [第 19 条 · 义务](行为规范001.lean#L80) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L12) · [21](榆林市文明行为促进条例.lean#L83) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 24 条 · 并列两项任务](条文补录1101.lean#L91) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L10) · [27](榆林市文明行为促进条例.lean#L100) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 并列六项任务](条文补录1101.lean#L104) · [第 30 条 · 并列五项任务](条文补录1101.lean#L117) · [第 31 条 · 义务](行为规范001.lean#L84) · [第 32 条 · 加强工作](条文补录1701.lean#L12) · [第 33 条 · 并列三项任务](条文补录1101.lean#L130) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 37 条 · 何时开始施行](条文补录001.lean#L283) |
| [榆林市无定河流域水污染防治条例](原文/榆林市无定河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L167) · [3](榆林市无定河流域水污染防治条例.lean#L11) · [4](榆林市无定河流域水污染防治条例.lean#L24) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [7](榆林市无定河流域水污染防治条例.lean#L37) · [第 8 条 · 公示公开要求](条文补录2401.lean#L24) · [第 9 条 · 协调职责核对](条文补录2801.lean#L65) · [第 10 条 · 制定编制主体](条文补录2201.lean#L51) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 登记备案要求](条文补录2401.lean#L37) · [第 15 条 · 公示公开要求](条文补录2401.lean#L50) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L95) · [第 18 条 · 数量下限](条文补录101.lean#L110) · [第 19 条 · 分项义务](条文补录301.lean#L184) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 21 条 · 并列三项任务](条文补录1101.lean#L143) · [22](榆林市无定河流域水污染防治条例.lean#L51) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [24](榆林市无定河流域水污染防治条例.lean#L80) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 26 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 31 条 · 组织开展活动](条文补录1701.lean#L38) · [第 32 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 33 条 · 鼓励支持职责核对](条文补录2801.lean#L78) · [第 34 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 36 条 · 加强工作](条文补录1701.lean#L51) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 38 条 · 普遍禁止](条文补录701.lean#L53) · [第 39 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 40 条 · 并列义务](条文补录401.lean#L93) · [第 41 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 45 条 · 条件义务](条文补录401.lean#L106) · [第 46 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 47 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [第 52 条 · 分句条件禁止](条文补录601.lean#L131) · [第 53 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 54 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 55 条 · 组织开展活动](条文补录1701.lean#L64) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L296) · [第 58 条 · 罚款区间](条文补录001.lean#L312) · [第 59 条 · 罚款区间](条文补录001.lean#L325) · [第 60 条 · 罚款区间](条文补录001.lean#L338) · [第 61 条 · 罚款区间](条文补录001.lean#L351) · [第 62 条 · 罚款区间](条文补录001.lean#L374) · [第 63 条 · 罚款区间](数值规则.lean#L50) · [第 64 条 · 罚款区间](条文补录001.lean#L387) · [第 65 条 · 罚款区间](条文补录001.lean#L401) · [第 66 条 · 罚款区间](条文补录001.lean#L414) · [第 67 条 · 罚款区间](条文补录001.lean#L427) · [第 68 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 69 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 70 条 · 何时开始施行](条文补录14201.lean#L45) |
| [榆林市机动车停车管理条例](原文/榆林市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e) | 40 | [1](榆林市机动车停车管理条例.lean#L11) · [2](榆林市机动车停车管理条例.lean#L22) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 8 条 · 层级履行核对](条文补录4701.lean#L43) · [第 9 条 · 社会公开](条文补录1201.lean#L65) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 13 条 · 条件义务](条文补录401.lean#L119) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [15](榆林市机动车停车管理条例.lean#L34) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 18 条 · 分项义务](条文补录301.lean#L206) · [第 19 条 · 条件许可行为](条文补录901.lean#L25) · [20](榆林市机动车停车管理条例.lean#L45) · [第 21 条 · 任一情形](条文补录001.lean#L444) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L102) · [第 24 条 · 义务](行为规范001.lean#L106) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 26 条 · 鼓励事项](条文补录1501.lean#L82) · [第 27 条 · 分项义务](条文补录301.lean#L227) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 分项义务](条文补录301.lean#L248) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 32 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 33 条 · 办理场合下的禁令记录](条文补录14801.lean#L13) · [第 34 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 35 条 · 条件许可行为](条文补录901.lean#L38) · [第 36 条 · 罚款区间](数值规则.lean#L63) · [第 37 条 · 条件义务](条文补录401.lean#L132) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 何时开始施行](条文补录001.lean#L463) |
| [榆林市气象灾害防御重点单位气象安全管理规定](原文/榆林市气象灾害防御重点单位气象安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L271) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [7](榆林市气象灾害防御重点单位气象安全管理规定.lean#L11) · [第 8 条 · 条件许可行为](条文补录901.lean#L51) · [第 9 条 · 会同办理](条文补录1201.lean#L78) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 11 条 · 义务](行为规范001.lean#L113) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 15 条 · 会同办理](条文补录1201.lean#L91) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 鼓励事项](条文补录1501.lean#L110) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 22 条 · 何时开始施行](条文补录001.lean#L476) |
| [榆林市生活垃圾分类管理办法](原文/榆林市生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](榆林市生活垃圾分类管理办法.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 分项义务](条文补录301.lean#L288) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 加强工作](条文补录1701.lean#L103) · [第 8 条 · 并列三项任务](条文补录1101.lean#L156) · [第 9 条 · 义务](行为规范001.lean#L120) · [第 10 条 · 并列公开核对](条文补录2301.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L145) · [第 12 条 · 加强工作](条文补录1701.lean#L116) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 14 条 · 禁令中的两个并列分支](条文补录14803.lean#L12) · [第 15 条 · 办理管理主体](条文补录2201.lean#L64) · [第 16 条 · 分项义务](条文补录301.lean#L311) · [第 17 条 · 办理管理主体](条文补录2201.lean#L77) · [第 18 条 · 会同办理](条文补录1201.lean#L104) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 20 条 · 鼓励事项](条文补录1501.lean#L124) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 制定编制主体](条文补录2201.lean#L90) · [第 23 条 · 义务](行为规范001.lean#L124) · [第 24 条 · 义务](行为规范001.lean#L128) · [第 25 条 · 义务](行为规范001.lean#L132) · [第 26 条 · 罚款区间](数值规则.lean#L80) · [第 27 条 · 罚款区间](条文补录001.lean#L489) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 29 条 · 法律法规转致](条文补录1001.lean#L143) · [第 30 条 · 何时开始施行](条文补录001.lean#L509) |
| [榆林市红碱淖国家级自然保护区条例](原文/榆林市红碱淖国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5) | 28 | [1](榆林市红碱淖国家级自然保护区条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 9 条 · 鼓励事项](条文补录1501.lean#L138) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 普遍禁止](条文补录701.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L139) · [第 14 条 · 义务](行为规范001.lean#L143) · [15](榆林市红碱淖国家级自然保护区条例.lean#L22) · [第 16 条 · 义务](行为规范001.lean#L147) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 18 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L151) · [20](榆林市红碱淖国家级自然保护区条例.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L155) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L26) · [23](榆林市红碱淖国家级自然保护区条例.lean#L50) · [第 24 条 · 义务](行为规范001.lean#L159) · [第 25 条 · 规定要求核对](条文补录1401.lean#L52) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 28 条 · 何时开始施行](条文补录001.lean#L522) |
| [榆林市统万城遗址保护条例](原文/榆林市统万城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 清单义务适用](条文补录2001.lean#L83) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 9 条 · 并列两项任务](条文补录1101.lean#L169) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L170) · [第 12 条 · 普遍禁止](条文补录701.lean#L105) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [14](榆林市统万城遗址保护条例.lean#L11) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L93) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 组织职责核对](条文补录2801.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L166) · [第 21 条 · 义务](行为规范001.lean#L170) · [第 22 条 · 义务](行为规范001.lean#L174) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 24 条 · 阶段义务](条文补录501.lean#L119) · [第 25 条 · 组织活动](条文补录1701.lean#L142) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 义务](行为规范001.lean#L178) · [第 29 条 · 义务](行为规范001.lean#L182) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 34 条 · 责任转致核对](条文补录3301.lean#L40) · [第 35 条 · 何时开始施行](条文补录001.lean#L535) |
| [榆林市节约用水条例](原文/榆林市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L333) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 分项义务](条文补录301.lean#L349) · [第 6 条 · 并列三项任务](条文补录1101.lean#L182) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L104) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 15 条 · 日数余量](条文补录001.lean#L548) · [第 16 条 · 期限余量](数值规则.lean#L93) · [第 17 条 · 列举情形之一](条文补录301.lean#L370) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 制定文件](条文补录1601.lean#L129) · [第 20 条 · 义务](行为规范001.lean#L189) · [第 21 条 · 条件义务](条文补录401.lean#L171) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 24 条 · 开展活动](条文补录1701.lean#L155) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 28 条 · 义务](行为规范001.lean#L193) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 31 条 · 义务](行为规范001.lean#L197) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 34 条 · 编制文件](条文补录1601.lean#L155) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 36 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 37 条 · 阶段义务](条文补录501.lean#L132) · [第 38 条 · 鼓励事项](条文补录1501.lean#L152) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 40 条 · 罚款区间](条文补录001.lean#L563) · [第 41 条 · 限期指令核对](条文补录2601.lean#L12) · [第 42 条 · 条件义务](条文补录401.lean#L197) · [第 43 条 · 法律法规转致](条文补录1001.lean#L195) · [第 44 条 · 何时开始施行](条文补录14201.lean#L59) |
| [榆林市陕北民歌保护传承发展条例](原文/榆林市陕北民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L391) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L204) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 按项核对列明范围](条文补录9301.lean#L29) · [第 10 条 · 义务](行为规范001.lean#L208) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 12 条 · 义务](行为规范001.lean#L212) · [第 13 条 · 鼓励事项](条文补录1501.lean#L166) · [第 14 条 · 义务](行为规范001.lean#L216) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 16 条 · 加强工作](条文补录1701.lean#L168) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 义务](行为规范001.lean#L220) · [第 19 条 · 义务](行为规范001.lean#L224) · [第 20 条 · 加强工作](条文补录1701.lean#L181) · [第 21 条 · 鼓励事项](条文补录1501.lean#L180) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 并列两项任务](条文补录1101.lean#L195) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 28 条 · 并列两项任务](条文补录1101.lean#L208) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 31 条 · 责任转致核对](条文补录3301.lean#L54) · [32](施行日期.lean#L1) |
