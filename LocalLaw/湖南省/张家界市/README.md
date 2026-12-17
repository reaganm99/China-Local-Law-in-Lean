# 张家界市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 495 / 495 个可计条号，其中 483 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [张家界市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589)

索引公布日 2020-04-28，施行日 2020-05-01。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。

[第 2 条 · 地方立法活动的适用范围 · 查看 Lean 形式化](张家界市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法活动的适用范围。适用本条例的活动须为市人民代表大会或其常委会开展的地方性法规制定、修改、废止、解释及相关活动。 -/
def localLegislationScopeRule (eligibleBody coveredActivity : Bool) : Bool :=
  eligibleBody && coveredActivity
theorem localLegislationScope (eligibleBody : Bool) : localLegislationScopeRule eligibleBody false = false := by
  cases eligibleBody <;> rfl
example : localLegislationScopeRule true true = true := by decide
example : localLegislationScopeRule true false = false := by decide
```

</details>

> 第四十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 44 条 · 未通过的地方性法规案重新提出 · 查看 Lean 形式化](张家界市人民代表大会及其常务委员会制定地方性法规条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过的地方性法规案重新提出。全体会议表决未通过且提案人认为必须制定的，可按规定程序重新提出；是否列入议程由主席团或主任会议决定。 -/
def renewFailedBillRule (failedPlenaryVote proposerDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary
theorem renewFailedBill (failedPlenaryVote : Bool) : renewFailedBillRule failedPlenaryVote false = false := by
  cases failedPlenaryVote <;> rfl
example : renewFailedBillRule true true = true := by decide
example : renewFailedBillRule true false = false := by decide
```

</details>

### [张家界市农村村民住房规划建设管理规定](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8)

索引公布日 2020-10-15，施行日 2021-01-01。

> 第十二条　农村村民建设住房用地面积使用耕地不超过一百三十平方米、使用荒山荒地不超过二百一十平方米、使用其他土地不超过一百八十平方米。

[第 12 条 · 农村村民建房用地面积 · 查看 Lean 形式化](张家界市农村村民住房规划建设管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村民建房用地面积。按耕地、荒山荒地、其他土地分别适用130、210、180平方米上限。 -/
inductive HousingLand
  | cultivated | barren | other

def areaLimit : HousingLand → Nat
  | .cultivated => 130
  | .barren => 210
  | .other => 180

def meetsAreaLimit (land : HousingLand) (area : Nat) : Prop :=
  area ≤ areaLimit land

theorem areaLimitsInclusive (land : HousingLand) :
    meetsAreaLimit land (areaLimit land) := Nat.le_refl _

example : meetsAreaLimit .cultivated 130 := by unfold meetsAreaLimit; decide
example : ¬ meetsAreaLimit .cultivated 131 := by unfold meetsAreaLimit; decide
example : meetsAreaLimit .barren 210 := by unfold meetsAreaLimit; decide
example : ¬ meetsAreaLimit .barren 211 := by unfold meetsAreaLimit; decide
example : meetsAreaLimit .other 180 := by unfold meetsAreaLimit; decide
example : ¬ meetsAreaLimit .other 181 := by unfold meetsAreaLimit; decide
```

</details>

### [张家界市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b)

索引公布日 2020-12-25，施行日 2021-03-01。

> 第三条　本条例保护对象为古树、名木、大树和古树后续资源（以下统称为古树名木）。古树是指树龄在100年以上的树木；名木是指稀有、珍贵树木或者具有重要历史、文化、观赏、科研价值以及重要纪念意义的树木；大树是指胸径在1米以上的树木；古树后续资源是指树龄在80年以上100年以下的树木。

[第 3 条 · 古树和古树后续资源的年龄条件 · 查看 Lean 形式化](张家界市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树和古树后续资源的年龄条件。以整年数衡量，古树须满100年，古树后续资源须满80年且不足100年。 -/
def reserveAgeBoundaryRule (age : Nat) : Bool :=
  decide (80 ≤ age ∧ age < 100)
theorem reserveAgeBoundary  : reserveAgeBoundaryRule 100 = false := by
  decide
example : reserveAgeBoundaryRule 80 = true := by decide
example : reserveAgeBoundaryRule 100 = false := by decide
```

</details>

> 第四条　古树名木的保护坚持政府主导、社会参与、属地管理、全面保护、科学管护的原则。

[第 4 条 · 保护工作的原则 · 查看 Lean 形式化](张家界市古树名木保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作的原则。保护工作坚持政府主导、社会参与、属地管理、全面保护和科学管护。本模型检查前两项。 -/
def treeProtectionParticipationRule (governmentLeadership publicParticipation : Bool) : Bool :=
  governmentLeadership && publicParticipation
theorem treeProtectionParticipation (governmentLeadership : Bool) : treeProtectionParticipationRule governmentLeadership false = false := by
  cases governmentLeadership <;> rfl
example : treeProtectionParticipationRule true true = true := by decide
example : treeProtectionParticipationRule true false = false := by decide
```

</details>

> 第十三条　古树名木实行养护责任制，市、县（区）林业主管部门应当按照下列规定确定古树名木的养护责任单位或者责任人:
> （一）在机关、部队、学校、团体、企业、事业单位和文物保护单位、寺庙等用地范围内的古树名木，由所在单位负责养护；
> （二）在机场、铁路、公路、江河、水库、沟渠等设施用地范围内的古树名木，由管理单位负责养护；
> （三）在现有和新建自然保护地（国家公园、自然保护区以及森林公园、湿地公园、地质公园、石漠公园、草原公园等自然公园、风景名胜区）和国有林范围内的古树名木，由管理单位负责养护；
> （四）在城市道路、街巷、广场、公园、绿地以及其他公共设施用地范围内的古树名木，由城市园林绿化管理单位负责养护；
> （五）在农村集体所有土地范围内和城乡居民房前屋后已明确权属的古树名木，由所有权人负责养护。所有权人无能力养护的，经其同意，由县（区）林业主管部门另行确定养护责任单位或者养护责任人；古树名木未明确权属的，由所在村（居）民委员会或者村民小组负责养护；
> （六）城镇居民小区范围内的古树名木，由所有权人负责养护；
> （七）被认养的古树名木，认养期间由认养单位或者认养人，同属地养护责任人共同负责养护；
> （八）建设项目范围内的古树名木，建设期间由建设单位负责养护；
> （九）其它权属不明的古树名木，由县（区）林业主管部门确定养护责任单位或者责任人。

[第 13 条 · 建设期间养护责任 · 查看 Lean 形式化](张家界市古树名木保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设期间养护责任。建设项目范围内的古树名木在建设期间由建设单位养护。 -/
def constructionTreeCareRule (withinProject duringConstruction : Bool) : Bool :=
  withinProject && duringConstruction
theorem constructionTreeCare (withinProject : Bool) : constructionTreeCareRule withinProject false = false := by
  cases withinProject <;> rfl
example : constructionTreeCareRule true true = true := by decide
example : constructionTreeCareRule true false = false := by decide
```

</details>

### [张家界市城乡建筑风貌管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed)

索引公布日 2026-10-23，施行日 2026-12-01。

> 第十四条　鼓励在建筑设计中运用土家族、白族、苗族等本土民族传统建筑元素：
> （一）土家族传统建筑元素为坡屋顶、小青瓦、穿斗枋、转角楼、七字挑、十字挑、木栏扶手、浅灰墙、花格窗、吊柱等；
> （二）白族传统建筑元素为坡屋顶、小青瓦、白粉墙、山花、门楼、照壁、彩绘等；
> （三）苗族传统建筑元素为坡屋顶、小青瓦、穿斗枋、檐柱、美人靠、花格窗、廊道等；
> （四）其他本土民族传统建筑装饰色彩、民族传统建筑元素。

[第 14 条 · 建筑设计中受到鼓励的本土传统建筑元素 · 查看 Lean 形式化](张家界市城乡建筑风貌管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑设计中受到鼓励的本土传统建筑元素。分别识别三类明列元素，并以独立条件接纳经确认属于其他本土民族传统的装饰色彩或建筑元素。 -/
inductive LocalTradition
  | tujia | bai | miao

def listedDesignElements : LocalTradition → List String
  | .tujia => ["坡屋顶", "小青瓦", "穿斗枋", "转角楼", "七字挑", "十字挑",
      "木栏扶手", "浅灰墙", "花格窗", "吊柱"]
  | .bai => ["坡屋顶", "小青瓦", "白粉墙", "山花", "门楼", "照壁", "彩绘"]
  | .miao => ["坡屋顶", "小青瓦", "穿斗枋", "檐柱", "美人靠", "花格窗", "廊道"]

def designElementEncouraged (tradition : LocalTradition) (element : String)
    (otherConfirmedLocalElement : Bool) : Bool :=
  (listedDesignElements tradition).contains element || otherConfirmedLocalElement

theorem sharedRoofElementsEncouraged (tradition : LocalTradition) :
    designElementEncouraged tradition "坡屋顶" false = true ∧
      designElementEncouraged tradition "小青瓦" false = true := by
  cases tradition <;> decide

example : designElementEncouraged .bai "照壁" false = true := by decide
example : designElementEncouraged .miao "照壁" false = false := by decide
example : designElementEncouraged .miao "其他传统装饰色彩" true = true := by decide
```

</details>

> 第二十三条　城镇既有居住建筑的窗户、阳台确需设置防盗防护安全设施的，不得超出建筑外墙（外沿）或者栏板（杆）设置，并根据逃生和灭火救援需要预留或者另行设置逃生窗口，鼓励配置辅助疏散逃生设施。

[第 23 条 · 城镇既有居住建筑窗户、阳台确需设置防盗防护安全设施时的适用范围 · 查看 Lean 形式化](张家界市城乡建筑风貌管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇既有居住建筑窗户、阳台确需设置防盗防护安全设施时的适用范围。结合城镇、既有、居住用途、设置位置和确需设置五项条件识别本条适用对象。 -/
inductive Article23Location where
  | window
  | balcony
  | other
  deriving DecidableEq

def article23Applies (urban existing residential necessary : Bool)
    (location : Article23Location) : Bool :=
  urban && existing && residential && necessary &&
    (location == .window || location == .balcony)

theorem article23_applies_to_existing_urban_residential_window :
    article23Applies true true true true .window = true := by decide

example : article23Applies true true true true .balcony = true := by decide
example : article23Applies true true true false .window = false := by decide
example : article23Applies true false true true .balcony = false := by decide
example : article23Applies true true true true .other = false := by decide
```

</details>

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [张家界市城镇绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70)

国家库快照版本 4028abcc612777930161281b52065c70。

> 第二十一条　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理综合行政执法部门行使的，从其规定。

[第 21 条 · 城镇绿化条例行政处罚的集中行使 · 查看 Lean 形式化](张家界市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿化条例行政处罚的集中行使。对本条例规定的行政处罚，若相关规定要求由城市管理综合行政执法部门行使，则按该规定确定行使部门。 -/
def followsConcentratedEnforcementRule
    (greeningOrdinancePenalty assignedToIntegratedEnforcement : Bool) : Bool :=
  greeningOrdinancePenalty && assignedToIntegratedEnforcement

theorem assignedGreeningPenaltyFollowsRule (greeningOrdinancePenalty : Bool) :
    followsConcentratedEnforcementRule greeningOrdinancePenalty true =
      greeningOrdinancePenalty := by
  cases greeningOrdinancePenalty <;> rfl

example : followsConcentratedEnforcementRule true true = true := by decide
example : followsConcentratedEnforcementRule true false = false := by decide
example : followsConcentratedEnforcementRule false true = false := by decide
```

</details>

### [张家界市户外广告和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e)

索引公布日 2022-01-25，施行日 2022-06-01。

> 第二十三条　非公共场地的使用权人和非公共设施的所有权人依法享有该场地或者设施的户外商业广告设施使用权。
> 鼓励非公共场地的使用权人、非公共设施的所有权人将该场地、设施的户外商业广告设施使用权委托统一经营。

[第 23 条 · 非公共场地与非公共设施的户外商业广告设施使用权 · 查看 Lean 形式化](张家界市户外广告和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非公共场地与非公共设施的户外商业广告设施使用权。非公共场地适用场地使用权人条件，非公共设施适用设施所有权人条件，并鼓励对应权利人将广告设施使用权委托统一经营。 -/
inductive AdvertisingLocation
  | site | facility

def hasAdvertisingFacilityUseRight (location : AdvertisingLocation)
    (isNonPublic holdsSiteUseRight ownsFacility : Bool) : Bool :=
  isNonPublic && match location with
  | .site => holdsSiteUseRight
  | .facility => ownsFacility

def unifiedOperationEntrustmentEncouraged (location : AdvertisingLocation)
    (isNonPublic holdsSiteUseRight ownsFacility : Bool) : Bool :=
  hasAdvertisingFacilityUseRight location isNonPublic holdsSiteUseRight ownsFacility

theorem privateFacilityRightsDependOnOwnership (holdsSiteUseRight ownsFacility : Bool) :
    hasAdvertisingFacilityUseRight .facility true holdsSiteUseRight ownsFacility =
      ownsFacility ∧
    unifiedOperationEntrustmentEncouraged .facility true holdsSiteUseRight ownsFacility =
      ownsFacility := by
  cases ownsFacility <;> exact ⟨rfl, rfl⟩

example : hasAdvertisingFacilityUseRight .site true true false = true := by decide
example : hasAdvertisingFacilityUseRight .site true false true = false := by decide
example : hasAdvertisingFacilityUseRight .facility false true true = false := by decide
example : unifiedOperationEntrustmentEncouraged .facility true false true = true := by decide
```

</details>

### [张家界市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa)

索引公布日 2019-12-03，施行日 2020-03-01。

> 第八条　公民应当遵守的公共秩序文明行为规范：
> （一）在公共场所衣着整洁，举止得体，语言文明，等候服务自觉排队，文明使用电梯、扶梯、楼梯;
> （二）乘坐公共交通工具应当文明等候，做到先下后上，主动为老、弱、病、残、孕、幼和携带婴儿的乘客让座，不妨碍驾驶员安全驾驶，不抢占座位，不妨碍他人乘坐，不在公交车内喧哗、打闹；
> （三）在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内保持安静，自觉将手机置于静音状态，轻声接打电话。

[第 8 条 · 第（二）项公共交通上下车礼让 · 查看 Lean 形式化](张家界市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项公共交通上下车礼让。乘坐公共交通工具时应文明等候，并遵守先下后上。 -/
def boardingConduct (waitsCivilly letsAlightFirst : Bool) : Bool :=
  waitsCivilly && letsAlightFirst

theorem boardingOrderRequired :
    boardingConduct true false = false := rfl

example : boardingConduct true true = true := rfl
example : boardingConduct false true = false := rfl
```

</details>

> 第二十六条　旅游购物场所应当遵守的文明行为规范:
> （一）不采购、销售假冒伪劣商品，所有商品明码标价，做到标签与实物相符，价格与质量相符，努力打造旅游商品品牌和服务质量品牌；
> （二）推进行业自律，履行行业公约，支持、推行科学、合理的旅游佣金收授机制；
> （三）提供行李寄存、货物打包和托运等配套服务，配备相适应的停车场地，设置公共休憩区域并配置相应的休憩和便民服务设施。

[第 26 条 · 第（一）项商品采购、销售及标价 · 查看 Lean 形式化](张家界市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项商品采购、销售及标价。旅游购物场所不得采购或销售假冒伪劣商品，商品均应标价，标签应与实物相符，价格应与质量相符。 -/
def tourismRetailConduct (procuresCounterfeits sellsCounterfeits pricesPosted
    labelsMatch priceMatchesQuality : Bool) : Bool :=
  !procuresCounterfeits && !sellsCounterfeits && pricesPosted &&
    labelsMatch && priceMatchesQuality

theorem priceDisplayRequired :
    tourismRetailConduct false false false true true = false := rfl

example : tourismRetailConduct false false true true true = true := rfl
example : tourismRetailConduct true false true true true = false := rfl
```

</details>

> 第四十八条　因违反本条例规定应当受到行政罚款处罚的，违法行为人自愿参加相关社会服务，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法从轻、减轻或者免除对违法行为人的处罚。

[第 48 条 · 安排自愿参加社会服务的条件 · 查看 Lean 形式化](张家界市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安排自愿参加社会服务的条件。因违反本条例应受行政罚款处罚且当事人自愿参加相关社会服务时，有关行政执法部门可以安排参加。 -/
def mayArrangeCommunityService (fineDue voluntary : Bool) : Bool :=
  fineDue && voluntary

theorem voluntaryServiceRequired (fineDue : Bool) :
    mayArrangeCommunityService fineDue false = false := by
  cases fineDue <;> rfl

example : mayArrangeCommunityService true true = true := rfl
example : mayArrangeCommunityService false true = false := rfl
```

</details>

### [张家界市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014)

索引公布日 2023-04-25，施行日 2023-10-01。

> 第七条　市、县（区）自然资源和规划部门应当会同住房城乡建设、公安机关交通管理、城市管理、交通运输、文化旅游广电体育等部门，依据国土空间总体规划，结合城市建设发展和道路交通安全管理的需要，组织编制机动车停车设施专项规划，报本级人民政府批准后公布实施。

[第 7 条 · 停车设施专项规划的批准及公布 · 查看 Lean 形式化](张家界市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施专项规划的批准及公布。专项规划报本级人民政府批准后公布实施。以步骤序号表示时间先后，序号相同不满足先后要求。 -/
def parkingPlanApprovalSequence (approval publication : Nat) : Bool :=
  decide (approval < publication)

theorem approvalMustPrecedePublication (step : Nat) :
    parkingPlanApprovalSequence step step = false := by
  simp [parkingPlanApprovalSequence]

example : parkingPlanApprovalSequence 3 4 = true := rfl
example : parkingPlanApprovalSequence 4 3 = false := rfl
```

</details>

> 第二十九条　节假日、双休日期间及旅游高峰时期，需要在旅游场所周边增设临时停车场或者临时停车泊位的，旅游场所管理机构可以向公安机关交通管理部门或者人民政府确定的停车场管理机构提出申请，公安机关交通管理部门或者停车场管理机构应当根据情况会同有关单位增设，并根据各自的职责对增设的临时停车场、临时停车位进行监管。

[第 29 条 · 旅游场所管理机构申请增设临时停车设施 · 查看 Lean 形式化](张家界市机动车停车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游场所管理机构申请增设临时停车设施。在节假日、双休日或旅游高峰时期，有在旅游场所周边增设临时停车场或临时停车泊位的需要时，管理机构可以提出申请。 -/
def mayApplyForTemporaryParking
    (holiday weekend touristPeak needsNearbyCapacity : Bool) : Bool :=
  (holiday || weekend || touristPeak) && needsNearbyCapacity

theorem temporaryParkingNeedRequired :
    mayApplyForTemporaryParking true false false false = false := rfl

example : mayApplyForTemporaryParking false true false true = true := rfl
example : mayApplyForTemporaryParking false false false true = false := rfl
```

</details>

### [张家界市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50)

索引公布日 2019-04-08，施行日 2019-05-01。

> 第三条　爱国卫生工作实行政府领导、部门负责、群众参与、科学治理、社会监督的原则。

[第 3 条 · 爱国卫生工作原则 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生工作原则。爱国卫生工作实行政府领导、部门负责、群众参与、科学治理、社会监督。本模型检查政府领导和部门负责。 -/
def healthGovernancePrinciplesRule (governmentLeadership departmentResponsibility : Bool) : Bool :=
  governmentLeadership && departmentResponsibility
theorem healthGovernancePrinciples (governmentLeadership : Bool) : healthGovernancePrinciplesRule governmentLeadership false = false := by
  cases governmentLeadership <;> rfl
example : healthGovernancePrinciplesRule true true = true := by decide
example : healthGovernancePrinciplesRule true false = false := by decide
```

</details>

> 第四条　市、县（区）人民政府统一领导本行政区域内的爱国卫生工作，设立爱国卫生运动委员会（以下简称爱卫会），将爱国卫生工作纳入国民经济和社会发展规划，加强卫生基础设施和爱国卫生工作队伍建设，提高公共卫生服务和管理水平。

[第 4 条 · 地方政府的组织和规划义务 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府的组织和规划义务。市、县（区）人民政府设立爱卫会并将爱国卫生工作纳入国民经济和社会发展规划。 -/
def healthPlanningDutiesRule (committeeEstablished includedInDevelopmentPlan : Bool) : Bool :=
  committeeEstablished && includedInDevelopmentPlan
theorem healthPlanningDuties (committeeEstablished : Bool) : healthPlanningDutiesRule committeeEstablished false = false := by
  cases committeeEstablished <;> rfl
example : healthPlanningDutiesRule true true = true := by decide
example : healthPlanningDutiesRule true false = false := by decide
```

</details>

> 第五条　市、县（区）人民政府应当对在爱国卫生工作中做出显著成绩的单位和个人，给予表彰和奖励。
> 鼓励和支持社会力量从事下列活动:
> （一）投资卫生基础设施、农村改水改厕、病媒生物预防控制、健康促进与教育等项目建设;
> （二）开展爱国卫生科学研究，推广先进适用技术;
> （三）组织志愿服务组织和志愿者参与爱国卫生工作。

[第 5 条 · 对显著成绩的表彰奖励 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对显著成绩的表彰奖励。市、县（区）人民政府应当对在爱国卫生工作中做出显著成绩的单位和个人予以表彰和奖励。 -/
def healthWorkRecognitionRule (unitOrIndividual notableAchievement : Bool) : Bool :=
  unitOrIndividual && notableAchievement
theorem healthWorkRecognition (unitOrIndividual : Bool) : healthWorkRecognitionRule unitOrIndividual false = false := by
  cases unitOrIndividual <;> rfl
example : healthWorkRecognitionRule true true = true := by decide
example : healthWorkRecognitionRule true false = false := by decide
```

</details>

> 第七条　公民有享受良好公共环境卫生、免于健康危害的权利，有参加爱国卫生活动、自觉维护公共环境卫生的义务。

[第 7 条 · 公民爱国卫生义务 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民爱国卫生义务。公民应参加爱国卫生活动并自觉维护公共环境卫生。 -/
def citizenSanitationDutiesRule (participates maintainsPublicSanitation : Bool) : Bool :=
  participates && maintainsPublicSanitation
theorem citizenSanitationDuties (participates : Bool) : citizenSanitationDutiesRule participates false = false := by
  cases participates <;> rfl
example : citizenSanitationDutiesRule true true = true := by decide
example : citizenSanitationDutiesRule true false = false := by decide
```

</details>

> 第十二条　爱卫会应当建立委员会会议、工作报告、重大事项协调、督查和社会监督等制度，健全爱国卫生工作机制，组织协调社会各方共同做好爱国卫生工作。
> 在发生传染病疫情、突发公共卫生事件和自然灾害时，爱卫会应当加强协调，动员公众参与爱国卫生工作，推动落实联防联控、群防群治的具体措施。

[第 12 条 · 爱卫会制度建设 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱卫会制度建设。爱卫会应建立委员会会议、工作报告等制度。本模型检查会议和报告制度。 -/
def committeeMeetingReportingRule (meetingSystem reportingSystem : Bool) : Bool :=
  meetingSystem && reportingSystem
theorem committeeMeetingReporting (meetingSystem : Bool) : committeeMeetingReportingRule meetingSystem false = false := by
  cases meetingSystem <;> rfl
example : committeeMeetingReportingRule true true = true := by decide
example : committeeMeetingReportingRule true false = false := by decide
```

</details>

> 第十四条　国家机关、社会组织、企业事业单位、村（居）民委员会应当按照国家和省健康促进与教育工作要求，采取多种形式开展健康促进与教育工作。
> 卫生健康主管部门应当加强对健康促进与教育的技术指导、培训和监测评价。
> 医疗卫生机构应当加强对传染病、慢性非传染性疾病、意外伤害等的防治知识和技能的培训、宣传。
> 企业应当对管理和作业人员进行有针对性的健康培训，控制职业伤害、职业病及相关疾病的发生。
> 学校、学前教育机构应当按照国家和省有关要求开展健康教育活动，加强健康心理辅导，培养学生健康的生活方式和行为习惯，提高学生自我保健能力和健康水平。

[第 14 条 · 健康促进与教育工作要求 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康促进与教育工作要求。国家机关、社会组织、企业事业单位和村（居）民委员会应按国家和省的要求以多种形式开展健康促进与教育。 -/
def healthEducationFormatsRule (followsNationalAndProvincialRequirements usesMultipleFormats : Bool) : Bool :=
  followsNationalAndProvincialRequirements && usesMultipleFormats
theorem healthEducationFormats (followsNationalAndProvincialRequirements : Bool) : healthEducationFormatsRule followsNationalAndProvincialRequirements false = false := by
  cases followsNationalAndProvincialRequirements <;> rfl
example : healthEducationFormatsRule true true = true := by decide
example : healthEducationFormatsRule true false = false := by decide
```

</details>

> 第十六条　报刊、广播、电视、网站等媒介应当积极开展卫生知识宣传和健康教育。在传染病流行或者突发公共卫生事件期间，开展卫生防疫的舆论引导和防病知识宣传活动，配合做好相关健康教育工作。
> 车站、机场、商场、广场、公园、酒店、影剧院、集贸市场等公共场所以及居民小区应当设置健康教育宣传栏，开展健康知识宣传。

[第 16 条 · 场所健康宣传 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所健康宣传。所列公共场所和居民小区应设置健康教育宣传栏并开展健康知识宣传。 -/
def healthEducationDisplayRule (displayInstalled knowledgePublicized : Bool) : Bool :=
  displayInstalled && knowledgePublicized
theorem healthEducationDisplay (displayInstalled : Bool) : healthEducationDisplayRule displayInstalled false = false := by
  cases displayInstalled <;> rfl
example : healthEducationDisplayRule true true = true := by decide
example : healthEducationDisplayRule true false = false := by decide
```

</details>

> 第二十条　市、县（区）人民政府应当加强城乡生活垃圾的收集、运输、处置设施建设，逐步实行生活垃圾分类收集和无害化处理。
> 乡镇人民政府、街道办事处、村（居）民委员会应当组织做好农村生活垃圾收集处置设施建设和管理工作，推行农村生活垃圾户集、村收、乡镇转运、县（区）处理，落实专门保洁人员。村民委员会应当通过制订村规民约，组织动员村民参与庭院卫生整治和公益卫生活动，保持庭院和村庄卫生整洁。
> 医疗卫生、电子、放射性等需要特殊处理的垃圾，按照有关法律法规规章的规定处理。

[第 20 条 · 农村生活垃圾转运和处理 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾转运和处理。农村生活垃圾推行户集、村收、乡镇转运和县（区）处理。本模型检查后两个环节。 -/
def ruralWasteTransferChainRule (townshipTransfer countyProcessing : Bool) : Bool :=
  townshipTransfer && countyProcessing
theorem ruralWasteTransferChain (townshipTransfer : Bool) : ruralWasteTransferChainRule townshipTransfer false = false := by
  cases townshipTransfer <;> rfl
example : ruralWasteTransferChainRule true true = true := by decide
example : ruralWasteTransferChainRule true false = false := by decide
```

</details>

> 第二十七条　集贸市场的开办者应当设置符合卫生要求的公厕、垃圾站和供排水等公共卫生设施，配备相适应的保洁人员，建立健全卫生、消毒、检验检疫、无害化处理制度。
> 在活禽经营区域应当配备与宰杀规模相适应的消毒、通风和无害化处理等设施、设备，规范活禽交易屠宰行为，逐步实现活禽集中宰杀、冷链配送、生鲜入市。

[第 27 条 · 集贸市场公共设施和保洁 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集贸市场公共设施和保洁。集贸市场开办者应设置符合卫生要求的公厕、垃圾站和供排水等设施，并配备相适应的保洁人员。 -/
def marketPublicSanitationRule (compliantPublicFacilities adequateCleaningStaff : Bool) : Bool :=
  compliantPublicFacilities && adequateCleaningStaff
theorem marketPublicSanitation (compliantPublicFacilities : Bool) : marketPublicSanitationRule compliantPublicFacilities false = false := by
  cases compliantPublicFacilities <;> rfl
example : marketPublicSanitationRule true true = true := by decide
example : marketPublicSanitationRule true false = false := by decide
```

</details>

> 第二十八条　食品小作坊、小餐饮和食品摊贩从事生产经营活动，应当诚信自律，配备防蝇、防鼠、防虫、防尘、防腐设施，保证生产经营的食品卫生、无毒、无害。严禁出售病死、毒死或来源不明的畜禽肉品和水产品，以及腐乱、霉变和受污染的食品。

[第 28 条 · 畜禽肉品和水产品的销售禁令 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽肉品和水产品的销售禁令。禁止出售来源不明的畜禽肉品和水产品。 -/
def unknownOriginSaleRule (meatOrAquaticProduct originUnknown : Bool) : Bool :=
  meatOrAquaticProduct && originUnknown
theorem unknownOriginSale (meatOrAquaticProduct : Bool) : unknownOriginSaleRule meatOrAquaticProduct false = false := by
  cases meatOrAquaticProduct <;> rfl
example : unknownOriginSaleRule true true = true := by decide
example : unknownOriginSaleRule true false = false := by decide
```

</details>

> 第三十一条　病媒生物预防控制工作实行单位责任制。国家机关、社会组织、企业事业单位、村（居）民委员会等应当落实病媒生物预防控制措施，清除病媒生物孳生地，将病媒生物密度控制在国家规定的标准范围内。
> 居民应当做好住宅内的病媒生物预防控制。

[第 31 条 · 病媒生物预防控制的单位责任 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物预防控制的单位责任。所列机关、社会组织、企业事业单位及村（居）委会等实行单位责任制，负责落实本单位预防控制措施。 -/
def vectorUnitAccountabilityRule (measuresImplemented coveredUnit : Bool) : Bool :=
  measuresImplemented && coveredUnit
theorem vectorUnitAccountability (measuresImplemented : Bool) : vectorUnitAccountabilityRule measuresImplemented false = false := by
  cases measuresImplemented <;> rfl
example : vectorUnitAccountabilityRule true true = true := by decide
example : vectorUnitAccountabilityRule true false = false := by decide
```

</details>

> 第三十二条　医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、集贸市场、食品生产经营场所、建筑工地、管道井、公共厕所、废品收购贮存点、垃圾中转站、垃圾处理场等易孳生病媒生物的场所，其经营管理者或者开办者应当建立健全病媒生物预防控制制度，确定专人负责病媒生物预防控制工作，并设置病媒生物预防控制设施。

[第 32 条 · 重点场所防控制度和责任人员 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点场所防控制度和责任人员。所列场所的经营管理者或开办者应建立健全防控制度，并确定专人负责。 -/
def venueControlAdministrationRule (managementSystem designatedPerson : Bool) : Bool :=
  managementSystem && designatedPerson
theorem venueControlAdministration (managementSystem : Bool) : venueControlAdministrationRule managementSystem false = false := by
  cases managementSystem <;> rfl
example : venueControlAdministrationRule true true = true := by decide
example : venueControlAdministrationRule true false = false := by decide
```

</details>

> 第三十六条　市、县（区）人民政府应当按照国家和省有关要求，完善传染病防控体系建设，合理布局基层医疗卫生服务机构，营造健康环境，优化健康服务，促进卫生服务模式从疾病管理向健康管理转变，提高人民群众健康水平。

[第 36 条 · 基层医疗卫生服务机构布局 · 查看 Lean 形式化](张家界市爱国卫生条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层医疗卫生服务机构布局。市、县（区）人民政府应按国家和省有关要求合理布局基层医疗卫生服务机构。 -/
def primaryCareLayoutRule (followsNationalAndProvincialRequirements reasonableFacilityDistribution : Bool) : Bool :=
  followsNationalAndProvincialRequirements && reasonableFacilityDistribution
theorem primaryCareLayout (followsNationalAndProvincialRequirements : Bool) : primaryCareLayoutRule followsNationalAndProvincialRequirements false = false := by
  cases followsNationalAndProvincialRequirements <;> rfl
example : primaryCareLayoutRule true true = true := by decide
example : primaryCareLayoutRule true false = false := by decide
```

</details>

### [张家界市野外用火管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77)

索引公布日 2024-12-26，施行日 2025-05-01。

> 第二条　市、县（区）人民政府负责组织、协调和指导本行政区域内野外用火的监督和管理工作，做好特殊时段、重点区域的精准管控，加强防火基础设施和监测预警体系建设，建立联防联控、群防群治和应急处置机制，健全责任追究和举报奖励制度，将野外用火管理工作经费纳入本级财政预算。
> 应急管理主管部门负责综合协调、值班值守、监测预警和应急处置工作。林业主管部门负责森林防火区野外用火的监督管理，指导防火巡护、火源管控和火情早期处理工作。农业农村主管部门负责农业生产区农事用火的安全管理，指导秸秆综合利用和涉及农业生产的野外用火安全。文化和旅游主管部门督促指导旅游景区、旅行社、导游对游客加强防火宣传、火源管控和野外用火安全。公安、消防、民政、生态环境、气象、电力等有关单位按照各自职责做好野外用火管理相关工作。
> 乡（镇）人民政府、街道办事处应当加强野外用火的日常监督管理，做好野外用火巡防检查、隐患整治、监督烧除和火情处置等工作，指导和督促村（居）民委员会做好用火安全管理，督促护林员做好巡林护林、火源管控和火情报告等工作。
> 村（居）民委员会应当加强宣传教育、防火巡护、火情处理等群众性防火工作，组织制定涉野外用火安全村规民约、居民公约。
> 自然保护地、国有林场等管理机构和景区、能源、通信、铁塔、风电、工矿、林地等经营主体，负责其管理区域或者经营范围内的野外用火安全管理工作，承担森林防火的主体责任。

[第 2 条 · 野外用火管理经费 · 查看 Lean 形式化](张家界市野外用火管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野外用火管理经费。市、县（区）人民政府须将野外用火管理经费纳入本级财政预算。 -/
def outdoorFireBudgetRule (cityOrCountyGovernment fundedInOwnBudget : Bool) : Bool :=
  cityOrCountyGovernment && fundedInOwnBudget
theorem outdoorFireBudget (cityOrCountyGovernment : Bool) : outdoorFireBudgetRule cityOrCountyGovernment false = false := by
  cases cityOrCountyGovernment <;> rfl
example : outdoorFireBudgetRule true true = true := by decide
example : outdoorFireBudgetRule true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [张家界市人民代表大会及其常务委员会制定地方性法规条例](原文/张家界市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](张家界市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [44](张家界市人民代表大会及其常务委员会制定地方性法规条例.lean#L23) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 主体许可行为](条文补录901.lean#L12) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 何时开始施行](条文补录001.lean#L42) |
| [张家界市农村村民住房规划建设管理规定](原文/张家界市农村村民住房规划建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 条件义务](条文补录401.lean#L80) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L45) · [第 9 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [12](张家界市农村村民住房规划建设管理规定.lean#L11) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 义务](行为规范001.lean#L49) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 20 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 21 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 23 条 · 何时开始施行](条文补录001.lean#L85) |
| [张家界市古树名木保护条例](原文/张家界市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](张家界市古树名木保护条例.lean#L11) · [4](张家界市古树名木保护条例.lean#L23) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 按项核对择一事由](条文补录9301.lean#L29) · [第 12 条 · 决定审批主体](条文补录2201.lean#L77) · [13](张家界市古树名木保护条例.lean#L35) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 16 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 17 条 · 普遍禁止](条文补录701.lean#L40) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 禁止](行为规范001.lean#L56) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 禁止行为](条文补录001.lean#L98) · [第 22 条 · 罚款区间](条文补录001.lean#L115) · [第 23 条 · 罚款区间](条文补录001.lean#L128) · [第 24 条 · 罚款区间](数值规则.lean#L37) · [第 25 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 28 条 · 义务](行为规范001.lean#L60) · [第 29 条 · 何时开始施行](条文补录001.lean#L141) |
| [张家界市城乡建筑风貌管理条例](原文/张家界市城乡建筑风貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 明确事项核对](条文补录3001.lean#L38) · [14](张家界市城乡建筑风貌管理条例.lean#L11) · [第 15 条 · 阶段禁止](条文补录501.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 义务](行为规范001.lean#L67) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 21 条 · 阶段禁止](条文补录501.lean#L67) · [第 22 条 · 规定要求核对](条文补录1401.lean#L39) · [23](张家界市城乡建筑风貌管理条例.lean#L52) · [第 24 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 25 条 · 适用语境与选择办理](条文补录14401.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L154) · [第 27 条 · 限期指令核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L167) · [第 29 条 · 罚款区间](条文补录001.lean#L181) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L39) · [32](施行日期.lean#L1) |
| [张家界市城镇绿化条例](原文/张家界市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 4 条 · 主体许可行为](条文补录901.lean#L38) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 7 条 · 明确事项核对](条文补录3001.lean#L51) · [第 8 条 · 禁止](行为规范001.lean#L74) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 比例下限](条文补录101.lean#L52) · [第 11 条 · 比例下限](条文补录101.lean#L66) · [第 12 条 · 并列义务](条文补录401.lean#L158) · [第 13 条 · 义务](行为规范001.lean#L78) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 可选办理方式](条文补录3101.lean#L40) · [第 16 条 · 及时办理](条文补录1201.lean#L39) · [第 17 条 · 禁止](行为规范001.lean#L82) · [第 18 条 · 必经手续要求](条文补录3501.lean#L13) · [第 19 条 · 禁止行为](条文补录001.lean#L194) · [第 20 条 · 罚款区间](数值规则.lean#L50) · [21](张家界市城镇绿化条例.lean#L11) · [第 22 条 · 会同办理](条文补录1201.lean#L52) · [第 23 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 25 条 · 指定事件之后的办理记录](条文补录14203.lean#L26) |
| [张家界市户外广告和招牌设置管理条例](原文/张家界市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L89) · [第 7 条 · 组织活动](条文补录1701.lean#L25) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L93) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 分项义务](条文补录301.lean#L50) · [第 12 条 · 分项义务](条文补录301.lean#L71) · [第 13 条 · 任一情形](条文补录001.lean#L214) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L93) · [第 15 条 · 分项义务](条文补录301.lean#L94) · [第 16 条 · 工作日数余量](条文补录001.lean#L236) · [第 17 条 · 工作日数余量](条文补录001.lean#L253) · [第 18 条 · 数量上限](条文补录101.lean#L85) · [第 19 条 · 日数余量](条文补录001.lean#L271) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 21 条 · 义务](行为规范001.lean#L97) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [23](张家界市户外广告和招牌设置管理条例.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L285) · [第 25 条 · 日数余量](条文补录001.lean#L301) · [第 26 条 · 期限余量](数值规则.lean#L69) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 义务](行为规范001.lean#L101) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 30 条 · 罚款区间](条文补录001.lean#L315) · [第 31 条 · 罚款区间](条文补录001.lean#L330) · [第 32 条 · 何时开始施行](条文补录001.lean#L343) |
| [张家界市文明行为促进条例](原文/张家界市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L131) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 分项义务](条文补录301.lean#L148) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 7 条 · 义务](行为规范001.lean#L123) · [8](张家界市文明行为促进条例.lean#L11) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L127) · [第 16 条 · 单项政策用词核对](条文补录14803.lean#L10) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L33) · [26](张家界市文明行为促进条例.lean#L28) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 28 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 并列两项任务](条文补录1101.lean#L91) · [第 33 条 · 层级履行核对](条文补录4701.lean#L43) · [第 34 条 · 层级权限核对](条文补录4701.lean#L58) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 36 条 · 并列两项任务](条文补录1101.lean#L104) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 38 条 · 义务](行为规范001.lean#L131) · [第 39 条 · 义务](行为规范001.lean#L135) · [第 40 条 · 义务](行为规范001.lean#L139) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 42 条 · 组织开展活动](条文补录1701.lean#L38) · [第 43 条 · 制定文件](条文补录1601.lean#L77) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 45 条 · 明示途径核对](条文补录2701.lean#L51) · [第 46 条 · 罚款区间](数值规则.lean#L95) · [第 47 条 · 罚款区间](条文补录001.lean#L418) · [48](张家界市文明行为促进条例.lean#L47) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 50 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 51 条 · 何时开始施行](条文补录001.lean#L432) |
| [张家界市机动车停车管理条例](原文/张家界市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [7](张家界市机动车停车管理条例.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L197) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 办理依据核对](条文补录3801.lean#L12) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 13 条 · 同句分段核对义务与禁止](条文补录14802.lean#L12) · [第 14 条 · 任一情形](条文补录001.lean#L554) · [第 15 条 · 可选行为记录](条文补录9901.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L186) · [第 17 条 · 义务](行为规范001.lean#L176) · [第 18 条 · 期限余量](数值规则.lean#L135) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 20 条 · 数量下限](条文补录101.lean#L110) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 22 条 · 任一情形](条文补录001.lean#L572) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 禁止行为](条文补录001.lean#L590) · [第 25 条 · 任一情形](条文补录001.lean#L607) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 加强工作](条文补录1701.lean#L64) · [29](张家界市机动车停车管理条例.lean#L26) · [第 30 条 · 数量下限](条文补录101.lean#L124) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 32 条 · 罚款区间](条文补录001.lean#L624) · [第 33 条 · 罚款区间](条文补录001.lean#L637) · [第 34 条 · 罚款区间](条文补录001.lean#L650) · [第 35 条 · 罚款区间](条文补录001.lean#L663) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 38 条 · 何时开始施行](条文补录001.lean#L678) |
| [张家界市爱国卫生条例](原文/张家界市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [3](张家界市爱国卫生条例.lean#L11) · [4](张家界市爱国卫生条例.lean#L23) · [5](张家界市爱国卫生条例.lean#L35) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [7](张家界市爱国卫生条例.lean#L51) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L38) · [12](张家界市爱国卫生条例.lean#L63) · [第 13 条 · 并列两项任务](条文补录1101.lean#L143) · [14](张家界市爱国卫生条例.lean#L76) · [第 15 条 · 禁止行为](条文补录001.lean#L691) · [16](张家界市爱国卫生条例.lean#L92) · [第 17 条 · 组织开展职责核对](条文补录2801.lean#L169) · [第 18 条 · 条件义务](条文补录401.lean#L236) · [第 19 条 · 并列四项任务](条文补录1101.lean#L156) · [20](张家界市爱国卫生条例.lean#L105) · [第 21 条 · 并列三项任务](条文补录1101.lean#L169) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 23 条 · 并列三项任务](条文补录1101.lean#L182) · [第 24 条 · 并列两项任务](条文补录1101.lean#L195) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 26 条 · 数量下限](条文补录101.lean#L135) · [27](张家界市爱国卫生条例.lean#L119) · [28](张家界市爱国卫生条例.lean#L132) · [第 29 条 · 义务](行为规范001.lean#L183) · [第 30 条 · 义务](行为规范001.lean#L187) · [31](张家界市爱国卫生条例.lean#L144) · [32](张家界市爱国卫生条例.lean#L157) · [第 33 条 · 义务](行为规范001.lean#L191) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 35 条 · 鼓励事项](条文补录1501.lean#L82) · [36](张家界市爱国卫生条例.lean#L169) · [第 37 条 · 并列两项任务](条文补录1101.lean#L208) · [第 38 条 · 阶段义务](条文补录501.lean#L106) · [第 39 条 · 日数余量](条文补录001.lean#L711) · [第 40 条 · 罚款区间](条文补录001.lean#L725) · [第 41 条 · 罚款区间](条文补录001.lean#L740) · [第 42 条 · 罚款区间](数值规则.lean#L150) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 法律法规转致](条文补录1001.lean#L104) · [第 45 条 · 何时开始施行](条文补录001.lean#L754) |
| [张家界市野外用火管理规定](原文/张家界市野外用火管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77) | 9 | [第 1 条 · 地域与主事项核对](条文补录5001.lean#L57) · [2](张家界市野外用火管理规定.lean#L11) · [第 3 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 5 条 · 禁止行为](条文补录001.lean#L781) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 7 条 · 罚款区间](数值规则.lean#L176) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 9 条 · 何时开始施行](条文补录001.lean#L796) |
| [张家界市全域旅游促进条例](原文/张家界市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 推进职责核对](条文补录2801.lean#L52) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L26) · [第 8 条 · 办理管理主体](条文补录2201.lean#L38) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 10 条 · 并列三项任务](条文补录1101.lean#L13) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 12 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 分句条件义务](条文补录601.lean#L14) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 推进职责核对](条文补录2801.lean#L78) · [第 17 条 · 引导职责核对](条文补录2801.lean#L91) · [第 18 条 · 并列四项任务](条文补录1101.lean#L26) · [第 19 条 · 明确事项核对](条文补录3001.lean#L12) · [第 20 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 22 条 · 决定审批主体](条文补录2201.lean#L51) · [第 23 条 · 规划方案核对](条文补录1401.lean#L13) · [第 24 条 · 分句条件义务](条文补录601.lean#L27) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 26 条 · 制定编制主体](条文补录2201.lean#L64) · [第 27 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 28 条 · 义务](行为规范001.lean#L30) · [第 29 条 · 义务](行为规范001.lean#L34) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 31 条 · 征求职责核对](条文补录2801.lean#L104) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 并列义务](条文补录401.lean#L67) · [第 34 条 · 鼓励职责核对](条文补录2801.lean#L117) · [第 35 条 · 会同办理](条文补录1201.lean#L13) · [第 36 条 · 并列四项任务](条文补录1101.lean#L39) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 39 条 · 推进职责核对](条文补录2801.lean#L130) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 41 条 · 办理程度核对](条文补录2501.lean#L52) · [第 42 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 43 条 · 并列两项任务](条文补录1101.lean#L52) · [第 44 条 · 义务](行为规范001.lean#L38) · [第 45 条 · 并列三项任务](条文补录1101.lean#L65) · [第 46 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 47 条 · 日数余量](条文补录001.lean#L55) · [第 48 条 · 罚款区间](数值规则.lean#L24) · [第 49 条 · 罚款区间](条文补录001.lean#L71) · [第 50 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 53 条 · 指定事件之后的办理记录](条文补录14203.lean#L10) |
| [张家界市扬尘污染防治条例](原文/张家界市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L115) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 明确事项核对](条文补录3001.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L108) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 清单义务适用](条文补录2001.lean#L83) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L112) · [第 20 条 · 清单义务适用](条文补录2001.lean#L97) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 及时办理](条文补录1201.lean#L65) · [第 26 条 · 并列三项任务](条文补录1101.lean#L78) · [第 27 条 · 日数余量](条文补录001.lean#L356) · [第 28 条 · 公示公开要求](条文补录2401.lean#L24) · [第 29 条 · 各级职责](条文补录701.lean#L53) · [第 30 条 · 义务](行为规范001.lean#L116) · [第 31 条 · 制定编制主体](条文补录2201.lean#L90) · [第 32 条 · 罚款区间](条文补录001.lean#L371) · [第 33 条 · 罚款区间](条文补录001.lean#L389) · [第 34 条 · 罚款区间](条文补录001.lean#L403) · [第 35 条 · 罚款区间](数值规则.lean#L82) · [第 36 条 · 责任转致核对](条文补录3301.lean#L54) · [第 37 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 38 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 39 条 · 指定事件之后的办理记录](条文补录14203.lean#L42) |
| [张家界市旅游市场秩序管理规定](原文/张家界市旅游市场秩序管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 并列两项任务](条文补录1101.lean#L117) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 5 条 · 义务](行为规范001.lean#L146) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 义务](行为规范001.lean#L150) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 10 条 · 禁止行为](条文补录001.lean#L445) · [第 11 条 · 禁止行为](条文补录001.lean#L465) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 禁止](行为规范001.lean#L154) · [第 15 条 · 期限余量](数值规则.lean#L108) · [第 16 条 · 数量下限](条文补录101.lean#L97) · [第 17 条 · 义务](行为规范001.lean#L158) · [第 18 条 · 义务](行为规范001.lean#L162) · [第 19 条 · 罚款区间](条文补录001.lean#L481) · [第 20 条 · 罚款区间](条文补录001.lean#L494) · [第 21 条 · 罚款区间](条文补录001.lean#L511) · [第 22 条 · 任一情形](条文补录001.lean#L524) · [第 23 条 · 法律法规转致](条文补录1001.lean#L65) · [第 24 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 25 条 · 何时开始施行](条文补录001.lean#L541) |
| [张家界市景区无障碍环境建设规定](原文/张家界市景区无障碍环境建设规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 可选办理方式](条文补录3101.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列两项任务](条文补录1101.lean#L130) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 6 条 · 征求职责核对](条文补录2801.lean#L156) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 明确事项核对](条文补录3001.lean#L77) · [第 9 条 · 并列行为核对](条文补录2301.lean#L54) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 12 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L169) · [第 14 条 · 罚款区间](数值规则.lean#L122) · [第 15 条 · 完整前件与适用依据分支](条文补录14201.lean#L11) |
| [张家界市溶洞天坑污染防治规定](原文/张家界市溶洞天坑污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67) | 10 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 2 条 · 立即办理](条文补录1201.lean#L78) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 条件义务](条文补录401.lean#L223) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 层级履行核对](条文补录4701.lean#L73) · [第 7 条 · 及时办理](条文补录1201.lean#L91) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 9 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 10 条 · 何时开始施行](条文补录14202.lean#L14) |
| [张家界市生活垃圾分类管理规定](原文/张家界市生活垃圾分类管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 分项义务](条文补录301.lean#L241) · [第 6 条 · 并列两项任务](条文补录1101.lean#L221) · [第 7 条 · 阶段义务](条文补录501.lean#L119) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L198) · [第 10 条 · 义务](行为规范001.lean#L202) · [第 11 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L262) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 14 条 · 分项义务](条文补录301.lean#L283) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 16 条 · 罚款区间](条文补录001.lean#L767) · [第 17 条 · 罚款区间](数值规则.lean#L163) · [第 18 条 · 何时开始施行](条文补录14202.lean#L28) |
| [张家界市八大公山国家级自然保护区条例](原文/张家界市八大公山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685feffcec12c3) | 待核 | [原文第 78 行](原文/张家界市八大公山国家级自然保护区条例.md?plain=1#L78) · [节选 · 禁止](条文节选.lean#L8) |
