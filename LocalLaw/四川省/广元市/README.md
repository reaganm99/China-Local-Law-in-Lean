# 广元市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 471 / 471 个可计条号，其中 461 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [广元市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52)

索引公布日 2025-04-07，施行日 2025-04-07。

> 第四十九条　市人民代表大会及其常务委员会制定、修改、废止地方性法规，应当在市人民代表大会或者常务委员会审议表决两个月前，将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作委员会征询意见。

[第 49 条 · 地方性法规草案在审议表决前的送询 · 查看 Lean 形式化](广元市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规草案在审议表决前的送询。制定、修改或废止地方性法规时，以审议表决日的两个月前为截止日，草案须按期分别送省人大法制委员会和省人大常委会法制工作委员会征询意见。日期以同一日序表示，截止日由审议表决日按历月确定后输入。 -/
def draftSentBy (deadline : Nat) (sentOn : Option Nat) : Bool :=
  match sentOn with
  | none => false
  | some date => date <= deadline

def draftConsultationTimely
    (twoMonthCutoff : Nat) (legalCommitteeSent legislativeAffairsSent : Option Nat) : Bool :=
  draftSentBy twoMonthCutoff legalCommitteeSent &&
    draftSentBy twoMonthCutoff legislativeAffairsSent

theorem consultation_requires_both_timely_submissions
    (cutoff first second : Nat)
    (timely : draftConsultationTimely cutoff (some first) (some second) = true) :
    first ≤ cutoff ∧ second ≤ cutoff := by
  simpa [draftConsultationTimely, draftSentBy, Bool.and_eq_true] using timely

example : draftConsultationTimely 100 (some 99) (some 100) = true := by decide
example : draftConsultationTimely 100 (some 99) (some 101) = false := by decide
example : draftConsultationTimely 100 none (some 100) = false := by decide
```

</details>

### [广元市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第六条　加强与省内外其他城市优化营商环境工作合作交流，推动市场规则衔接、政务服务协作、资质互认和执法协同，促进市场要素自由流动，提升区域整体营商环境水平。

[第 6 条 · 跨城市营商环境合作 · 查看 Lean 形式化](广元市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨城市营商环境合作。推动规则衔接、政务服务协作、资质互认和执法协同 -/
def cityCooperation (rules services recognition enforcement : Bool) : Bool := rules && services && recognition && enforcement

theorem cityCooperationConditions (rules services recognition enforcement : Bool) :
    cityCooperation rules services recognition enforcement = (rules && services && recognition && enforcement) := rfl

example : cityCooperation true true true true = true := by decide
example : cityCooperation true true false true = false := by decide
```

</details>

> 第十六条　加强知识产权全链条保护，开展专利、商标、著作权、地理标志等知识产权培育和运用，健全知识产权公共服务体系，畅通知识产权保护的举报、投诉、维权渠道，依法打击侵犯知识产权的违法行为。

[第 16 条 · 知识产权保护渠道 · 查看 Lean 形式化](广元市优化营商环境条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权保护渠道。畅通举报、投诉和维权渠道 -/
def ipChannels (report complaint rights : Bool) : Bool := report && complaint && rights

theorem ipChannelsConditions (report complaint rights : Bool) :
    ipChannels report complaint rights = (report && complaint && rights) := rfl

example : ipChannels true true true = true := by decide
example : ipChannels true false true = false := by decide
```

</details>

> 第四十五条　发挥政协委员、民主党派、工商联、无党派人士、新闻媒体、行业协会商会、市场主体和群众监督作用，对营商环境进行社会监督。

[第 45 条 · 社会监督参与者类别 · 查看 Lean 形式化](广元市优化营商环境条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会监督参与者类别。政协委员、民主党派、工商联、无党派人士、新闻媒体、行业协会商会、市场主体和群众参与社会监督 -/
def listedSupervisor (adviser party federation independent media association business resident : Bool) : Bool := adviser || party || federation || independent || media || association || business || resident

theorem listedSupervisorConditions (adviser party federation independent media association business resident : Bool) :
    listedSupervisor adviser party federation independent media association business resident = (adviser || party || federation || independent || media || association || business || resident) := rfl

example : listedSupervisor false false false false false false false true = true := by decide
example : listedSupervisor false false false false false false false false = false := by decide
```

</details>

> 第四十九条　市、县（区）人民政府及其有关部门在优化营商环境中探索创新出现偏差失误或者未能实现预期目标，但未违反法律、法规的强制性规定，符合国家、省、市确定的发展改革方向，且勤勉尽责、未谋取私利的，可以予以免除责任或者减轻责任。

[第 49 条 · 市、县（区）政府及有关部门的创新容错 · 查看 Lean 形式化](广元市优化营商环境条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政府及有关部门的创新容错。创新出现偏差失误或未达到预期目标，符合强制规定及改革方向，且勤勉无私利时，可以免责或减责 -/
def reliefEligible (deviation missedGoal lawful aligned diligent noPrivateGain : Bool) : Bool := (deviation || missedGoal) && lawful && aligned && diligent && noPrivateGain

theorem reliefEligibleConditions (deviation missedGoal lawful aligned diligent noPrivateGain : Bool) :
    reliefEligible deviation missedGoal lawful aligned diligent noPrivateGain = ((deviation || missedGoal) && lawful && aligned && diligent && noPrivateGain) := rfl

example : reliefEligible false true true true true true = true := by decide
example : reliefEligible true false true true true false = false := by decide
```

</details>

### [广元市剑门蜀道保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3)

国家库索引 2021-10-08 公布，2022-01-01 施行。

> 第十八条　对剑门蜀道遗存的修复修缮应遵循不改变原状、最小干预的原则，禁止任何组织和个人擅自对剑门蜀道遗存进行修复或修缮。

[第 18 条 · 全条 · 查看 Lean 形式化](广元市剑门蜀道保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于剑门蜀道遗存的修复或修缮。由事实认定是否擅自进行及是否遵循两项原则。 -/
def meetsArticle18 (unauthorized preservesOriginal minimalIntervention : Bool) : Bool :=
  !unauthorized && preservesOriginal && minimalIntervention

theorem unauthorized_fails (preservesOriginal minimalIntervention : Bool) :
    meetsArticle18 true preservesOriginal minimalIntervention = false := by
  simp [meetsArticle18]

example : meetsArticle18 true true true = false := by decide
example : meetsArticle18 false true false = false := by decide
example : meetsArticle18 false false true = false := by decide
example : meetsArticle18 false true true = true := by decide
```

</details>

### [广元市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第三条　本条例所称城市园林绿地包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地，其含义分别为：
> （一）公园绿地，是指城市中向公众开放的，以游憩为主要功能，有一定的游憩设施和服务设施，同时兼有健全生态、美化景观、科普教育、应急避险等综合作用的绿化用地；
> （二）防护绿地，是指具有生态、卫生、隔离、安全防护功能的绿化用地，包括城市卫生隔离带、道路防护绿地、城市高压走廊绿带、防风林、城市组团隔离带等；
> （三）广场用地，是指以游憩、纪念、集会和避险等功能为主的城市公共活动场地中的规划绿地；
> （四）附属绿地，是指附属于各类城市建设用地的绿化用地，广场用地除外，包括道路附属绿地、单位附属绿地、居住区附属绿地等；
> （五）区域绿地，是指城镇开发边界内、城市建设用地之外，对于保障城乡生态和景观格局完整、居民休闲游憩、设施安全与防护隔离等具有重要作用的各类绿地，包括风景游憩绿地、生态保育绿地、区域设施防护绿地、生产绿地等。

[第 3 条 · 城市园林绿地分类中的附属绿地 · 查看 Lean 形式化](广元市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市园林绿地分类中的附属绿地。附属绿地须附属于城市建设用地，并排除广场用地 -/
def attachedGreenSpace (greenUse attachedToUrbanConstruction squareLand : Bool) : Bool :=
  greenUse && attachedToUrbanConstruction && !squareLand

theorem squareLandExcludedFromAttachedGreens (greenUse attached : Bool) :
    attachedGreenSpace greenUse attached true = false := by
  cases greenUse <;> cases attached <;> rfl

example : attachedGreenSpace true true false = true := rfl
example : attachedGreenSpace true false false = false := rfl
```

</details>

> 第二十三条　实行城市园林绿地养护管理责任人制度，城市园林绿地养护管理责任人按照下列规定确定：
> （一）公园绿地、防护绿地、道路附属绿地和广场用地，由管理单位负责；
> （二）单位附属绿地，由该单位负责；
> （三）居住区附属绿地，实行自主管理的，由业主共同负责；实行委托管理的，由受托人负责；
> （四）区域绿地中的风景游憩绿地、生态保育绿地、区域设施防护绿地由管理单位或者主管部门负责，生产绿地由其经营单位负责。
> 城市园林绿地养护管理责任人应当按照相关标准和技术规范养护管理城市园林绿地，做好植物检疫和有害生物防治，及时补种、更换、修复受损的绿化植物及附属设施。

[第 23 条 · 养护管理责任人 · 查看 Lean 形式化](广元市城市园林绿化条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护管理责任人。根据绿地类别及居住区管理方式确定责任人；部分区域绿地由管理单位或主管部门负责 -/
inductive GreenSpaceForMaintenance where
  | park | protective | roadAttached | square | institutionAttached
  | residentialSelfManaged | residentialEntrusted
  | scenicRecreation | ecologicalConservation | regionalFacilityProtection | production

inductive MaintenanceResponsibility where
  | managementUnit | attachedInstitution | ownersJointly | entrustedManager
  | managementUnitOrCompetentDepartment | operatingUnit
  deriving DecidableEq

def greenMaintenanceResponsibility : GreenSpaceForMaintenance → MaintenanceResponsibility
  | .park | .protective | .roadAttached | .square => .managementUnit
  | .institutionAttached => .attachedInstitution
  | .residentialSelfManaged => .ownersJointly
  | .residentialEntrusted => .entrustedManager
  | .scenicRecreation | .ecologicalConservation | .regionalFacilityProtection =>
      .managementUnitOrCompetentDepartment
  | .production => .operatingUnit

theorem residentialManagementDeterminesResponsibleParty :
    greenMaintenanceResponsibility .residentialSelfManaged = .ownersJointly ∧
    greenMaintenanceResponsibility .residentialEntrusted = .entrustedManager := ⟨rfl, rfl⟩

example : greenMaintenanceResponsibility .production = .operatingUnit := rfl
example : greenMaintenanceResponsibility .park ≠ .ownersJointly := by decide
```

</details>

### [广元市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第三条　城市市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](广元市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。同时列明统一领导、分级负责、属地管理、公众参与、社会监督 -/
structure SanitationPrinciples where
  unifiedLeadership : Bool
  tieredResponsibilities : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool

def coversSanitationPrinciples (p : SanitationPrinciples) : Bool :=
  p.unifiedLeadership && p.tieredResponsibilities && p.territorialManagement &&
    p.publicParticipation && p.socialOversight

theorem managementPrinciplesIncludePublicParticipation :
    coversSanitationPrinciples ⟨true, true, true, false, true⟩ = false := rfl

example : coversSanitationPrinciples ⟨true, true, true, true, true⟩ = true := rfl
example : coversSanitationPrinciples ⟨true, true, false, true, true⟩ = false := rfl
```

</details>

> 第八条　市、县（区）人民政府市容环境卫生主管部门和文化广电旅游、教育、卫生健康等有关部门，广播、电视、报刊、网络等媒体，以及车站、机场、旅游景点等公共场所的经营管理者，应当加强城市市容和环境卫生宣传，增强市民维护城市市容和环境卫生意识。

[第 8 条 · 市容环境卫生宣传 · 查看 Lean 形式化](广元市城市市容和环境卫生管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生宣传。相关行政部门、媒体及公共场所经营管理者均须加强宣传 -/
inductive OutreachRole where
  | sanitationAuthority | otherRelevantDepartment | medium | publicPlaceOperator | other

def sanitationOutreachRequired : OutreachRole → Bool
  | .other => false
  | _ => true

theorem publicPlaceOperatorsPromoteSanitation :
    sanitationOutreachRequired .publicPlaceOperator = true := rfl

example : sanitationOutreachRequired .medium = true := rfl
example : sanitationOutreachRequired .other = false := rfl
```

</details>

> 第三十条　任何单位和个人不得有下列影响公共场所环境卫生的行为：
> （一）随地吐痰、吐口香糖、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、玻璃瓶（渣）、包装袋（盒）等废弃物；
> （二）从建（构）筑物或车内向外抛掷杂物、废弃物；
> （三）在非指定地点倾倒生活污水、废弃油脂、粪便、丢弃动物尸体等废弃物或将废弃物扫入、排入城市排水沟、地下管道、河道；
> （四）临街经营场所在经营活动中污损街面道路；
> （五）在市、县（区）人民政府禁止的时段和区域内燃放烟花爆竹；
> （六）在禁止的区域露天烧烤食品或者为露天烧烤食品提供场地；
> （七）在城市道路、广场、绿地等非指定祭祀场所抛撒、焚烧冥器及冥钞等祭祀用品；
> （八）法律法规禁止的其他影响城市环境卫生的行为。

[第 30 条 · 公共场所卫生中的抛掷和临街经营 · 查看 Lean 形式化](广元市城市市容和环境卫生管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所卫生中的抛掷和临街经营。禁止从建构筑物或车内向外抛掷杂物废弃物，以及临街经营污损街面道路 -/
inductive ThrowOrigin where
  | structure | vehicle | other

def publicSanitationViolation (origin : ThrowOrigin) (throwsWasteOutside streetTradeSoiling : Bool) : Bool :=
  (throwsWasteOutside && (match origin with
    | .other => false
    | _ => true)) || streetTradeSoiling

theorem vehicleThrowingIsCovered (soiling : Bool) :
    publicSanitationViolation .vehicle true soiling = true := rfl

example : publicSanitationViolation .other false true = true := rfl
example : publicSanitationViolation .vehicle false false = false := rfl
```

</details>

> 第四十二条　垃圾运输应当采取全密闭方式，不得混装混运，不得污染城市道路和环境，不得随意倾倒、丢弃、遗撒、堆放，运输车辆应当及时清洗、消毒，保持整洁卫生。
> 建筑垃圾运输车辆应当保持清洁，放大号牌，加装数字化监控设备，随车携带车辆运输、处置证明。

[第 42 条 · 建筑垃圾运输车辆随车证明 · 查看 Lean 形式化](广元市城市市容和环境卫生管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾运输车辆随车证明。建筑垃圾运输车辆应携带车辆运输、处置证明 -/
def carriesRequiredWasteProof (constructionWaste transportProof disposalProof : Bool) : Bool :=
  !constructionWaste || (transportProof && disposalProof)

theorem constructionWasteRequiresDisposalProof (transportProof : Bool) :
    carriesRequiredWasteProof true transportProof false = false := by
  cases transportProof <;> rfl

example : carriesRequiredWasteProof true true true = true := rfl
example : carriesRequiredWasteProof true false true = false := rfl
```

</details>

> 第五十五条　市、县（区）人民政府市容环境卫生主管部门或者其他依照本条例规定行使监督管理职权的部门，未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处理。

[第 55 条 · 监督管理部门失履职责 · 查看 Lean 形式化](广元市城市市容和环境卫生管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理部门失履职责。有监督管理职权的部门未依规定履职时，对直接责任人员依法处理 -/
inductive SanitationStaffRole where
  | supervisor (directlyResponsible : Bool)
  | otherStaff (directlyResponsible : Bool)

def sanitationHandling (supervisoryDepartment dutyFailure : Bool) (staff : SanitationStaffRole) : Bool :=
  supervisoryDepartment && dutyFailure && (match staff with
    | .supervisor direct | .otherStaff direct => direct)

theorem supervisorTitleAloneDoesNotTriggerHandling (dept failure : Bool) :
    sanitationHandling dept failure (.supervisor false) = false := by
  cases dept <;> cases failure <;> rfl

example : sanitationHandling true true (.otherStaff true) = true := rfl
example : sanitationHandling true false (.supervisor true) = false := rfl
```

</details>

### [广元市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十二条　遵守下列公共场所文明行为规范：
> （一）衣着整洁得体，言行举止文明；
> （二）等候服务依次排队，有序礼让，乘坐电梯先下后上；
> （三）开展娱乐、健身和商业营销推广活动，应当采取适当措施避免噪音影响他人正常生活、工作；
> （四）不高声喧哗，使用电子设备控制音量，不影响他人；
> （五）爱护公共设施设备，不损坏，不乱刻画；
> （六）不攀摘花草树木，不践踏绿地；
> （七）不违规摆摊设点、占道经营；
> （八）观看文艺演出、体育比赛以及参加其他大型群众性活动，自觉遵守现场秩序管理规定；
> （九）携犬只出户应当束链、佩戴嘴罩，主动避让行人，及时清除粪便，不携犬只（导盲犬及工作犬除外）进入室内公共场所、公共交通工具和其他禁止进入的区域；
> （十）其他应当遵守的公共场所秩序。

[第 12 条 · 公共场所等候服务与乘梯 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所等候服务与乘梯。等候服务依次排队、有序礼让；乘坐电梯先下后上 -/
def publicOrder (waiting queued courteous elevator exitFirst : Bool) : Bool := (!waiting || (queued && courteous)) && (!elevator || exitFirst)

theorem publicOrderConditions (waiting queued courteous elevator exitFirst : Bool) :
    publicOrder waiting queued courteous elevator exitFirst = ((!waiting || (queued && courteous)) && (!elevator || exitFirst)) := rfl

example : publicOrder true true true true true = true := by decide
example : publicOrder false false false true false = false := by decide
```

</details>

> 第十三条　遵守下列交通文明行为规范：
> （一）通过路口或道路应当走人行横道或者过街天桥等，不闯红灯，不翻越道路隔离设施和护栏；
> （二）驾驶机动车、非机动车在规定车道内行驶，礼让行人，主动避让警车、消防车、救护车和工程抢险车等执行紧急任务的车辆；
> （三）驾驶机动车应当规范使用灯光和喇叭，低速通过积水路段，不违规变道加塞、逆向行驶；
> （四）停放交通工具时，应当在划定的停车场地有序停放，不违规占用机动车道、人行道、消防通道、应急车道等道路交通设施；
> （五）乘坐公共交通工具应当先下后上，不抢座、不霸座，主动为老、弱、病、残和携带婴幼儿的乘客让座，不向车外抛物、吐痰，不干扰安全驾驶；
> （六）出租车、网约车驾驶员应当文明待客、规范服务，保持车辆干净整洁，不拒载、不甩客欺客；
> （七）文明使用共享交通工具；
> （八）其他应当遵守的交通文明行为规范。

[第 13 条 · 交通工具停放 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通工具停放。在划定场地有序停放且不违规占用道路交通设施 -/
def civilizedParking (designated orderly unlawfulOccupation : Bool) : Bool := designated && orderly && !unlawfulOccupation

theorem civilizedParkingConditions (designated orderly unlawfulOccupation : Bool) :
    civilizedParking designated orderly unlawfulOccupation = (designated && orderly && !unlawfulOccupation) := rfl

example : civilizedParking true true false = true := by decide
example : civilizedParking true true true = false := by decide
```

</details>

> 第十四条　遵守下列公共环境卫生文明行为规范：
> （一）自觉维护公共场所干净整洁，不随地吐痰、便溺，不乱扔果皮、纸屑、烟头等废弃物；
> （二）不随意排放、倾倒、泼洒污水；
> （三）爱护公厕设施，保持公厕卫生，不占用残障人士等群体专用卫生设施；
> （四）不在禁止吸烟的场所吸烟；
> （五）公共场所咳嗽、打喷嚏时自觉遮掩口鼻，避让他人；
> （六）履行传染病防治相关义务，如实提供有关情况，依法配合相关检验、隔离、治疗等措施；
> （七）其他应当遵守的公共环境卫生文明行为规范。

[第 14 条 · 禁烟场所的行为规范 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所的行为规范。不在禁止吸烟的场所吸烟 -/
def smokingCompliant (smokeFree smoking : Bool) : Bool := !smokeFree || !smoking

theorem smokingCompliantConditions (smokeFree smoking : Bool) :
    smokingCompliant smokeFree smoking = (!smokeFree || !smoking) := rfl

example : smokingCompliant true false = true := by decide
example : smokingCompliant true true = false := by decide
```

</details>

> 第十七条　遵守下列互联网文明行为规范：
> （一）传播健康信息，维护网络安全，遵守网络秩序；
> （二）文明互动，友好交流，理性表达；
> （三）拒绝网络暴力，不造谣，不信谣，不传谣；
> （四）保守国家秘密、工作秘密、商业秘密，不泄露他人信息和隐私；
> （五）其他应当遵守的互联网文明行为规范。

[第 17 条 · 互联网互动行为 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网互动行为。文明互动、友好交流、理性表达 -/
def onlineInteraction (civil friendly rational : Bool) : Bool := civil && friendly && rational

theorem onlineInteractionConditions (civil friendly rational : Bool) :
    onlineInteraction civil friendly rational = (civil && friendly && rational) := rfl

example : onlineInteraction true true true = true := by decide
example : onlineInteraction true false true = false := by decide
```

</details>

> 第十九条　遵守下列社区文明行为规范：
> （一）不堵塞、占用消防通道；
> （二）不私拉乱接电线、插座、通信管线等，不在楼道、楼梯间泊车充电；
> （三）装修装饰按照规定时间和规范要求作业，不私搭乱建，不损坏或者擅自变动房屋承重结构、主体结构；
> （四）室内娱乐、健身等活动不影响干扰他人正常工作休息；
> （五）其他应当遵守的社区文明行为规范。

[第 19 条 · 社区室内活动 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区室内活动。室内娱乐、健身等活动不得干扰他人正常工作休息 -/
def indoorCompliant (activity disruptsWork disruptsRest : Bool) : Bool := !activity || (!disruptsWork && !disruptsRest)

theorem indoorCompliantConditions (activity disruptsWork disruptsRest : Bool) :
    indoorCompliant activity disruptsWork disruptsRest = (!activity || (!disruptsWork && !disruptsRest)) := rfl

example : indoorCompliant true false false = true := by decide
example : indoorCompliant true false true = false := by decide
```

</details>

> 第二十条　遵守下列乡风文明行为规范：
> （一）遵守村规民约，培育乡村文明新风尚；
> （二）保持乡村环境整洁卫生，不随意堆放垃圾、土石、杂草等杂物；
> （三）规范处理禽畜粪便，保持圈舍卫生；
> （四）节俭文明操办婚事；
> （五）树立厚养薄葬观念，文明殡葬，文明祭祀；
> （六）不在法律法规禁止和县级以上人民政府划定的禁止区域内燃放烟花爆竹；
> （七）其他应当遵守的乡风文明行为规范。

[第 20 条 · 乡村环境整洁 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村环境整洁。保持乡村环境整洁卫生，不随意堆放杂物 -/
def ruralCleanliness (clean arbitraryDumping : Bool) : Bool := clean && !arbitraryDumping

theorem ruralCleanlinessConditions (clean arbitraryDumping : Bool) :
    ruralCleanliness clean arbitraryDumping = (clean && !arbitraryDumping) := rfl

example : ruralCleanliness true false = true := by decide
example : ruralCleanliness true true = false := by decide
```

</details>

> 第二十二条　遵守下列家庭文明行为规范：
> （一）培育、传承和弘扬良好家风、家训；
> （二）关爱老人，履行赡养义务；
> （三）关心未成年人身心健康，培养文明行为习惯；
> （四）家庭成员之间和睦相处、互相扶持，杜绝家庭暴力和性别、疾病方面的歧视，约束家庭成员不良行为；
> （五）邻里之间友善相待，守望相助，相互尊重。
> （六）其他应当遵守的家庭文明规范。

[第 22 条 · 家庭文明中关爱老人事项 · 查看 Lean 形式化](广元市文明行为促进条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭文明中关爱老人事项。关爱老人并履行赡养义务 -/
def elderCare (care fulfillsSupport : Bool) : Bool := care && fulfillsSupport

theorem elderCareConditions (care fulfillsSupport : Bool) :
    elderCare care fulfillsSupport = (care && fulfillsSupport) := rfl

example : elderCare true true = true := by decide
example : elderCare true false = false := by decide
```

</details>

### [广元市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f)

索引公布日 2023-10-07，施行日 2023-12-01。

> 第六条　市、县（区）人民政府住房城乡建设主管部门是海绵城市建设管理的实施主体，负责综合协调、指导监督等工作。
> 发展改革、自然资源、生态环境、财政、公安、水利、城管执法、交通运输等主管部门按照各自职责和本条例规定，负责海绵城市规划建设管理相关工作。
> 乡镇人民政府、街道办事处协助做好辖区内相关海绵城市建设管理工作。

[第 6 条 · 海绵城市建设管理实施主体 · 查看 Lean 形式化](广元市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市建设管理实施主体。市、县（区）住房城乡建设主管部门作为实施主体，负责综合协调、指导监督等工作 -/
def spongeImplementer (cityHousing countyHousing : Bool) : Bool := cityHousing || countyHousing

theorem spongeImplementerConditions (cityHousing countyHousing : Bool) :
    spongeImplementer cityHousing countyHousing = (cityHousing || countyHousing) := rfl

example : spongeImplementer false true = true := by decide
example : spongeImplementer false false = false := by decide
```

</details>

> 第二十条　海绵城市设施运营维护责任人应当建立运营维
> 护管理制度和操作规程，明确管理人员，加强日常巡查、维修和养护，保证海绵城市设施正常运行。

[第 20 条 · 海绵城市设施运营维护制度和人员 · 查看 Lean 形式化](广元市海绵城市建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施运营维护制度和人员。运营维护责任人应建立运营维护制度、操作规程并明确管理人员 -/
def facilityManagement (system procedure assignedManagers : Bool) : Bool := system && procedure && assignedManagers

theorem facilityManagementConditions (system procedure assignedManagers : Bool) :
    facilityManagement system procedure assignedManagers = (system && procedure && assignedManagers) := rfl

example : facilityManagement true true true = true := by decide
example : facilityManagement true true false = false := by decide
```

</details>

### [广元市白龙湖亭子湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第三条　按照功能和保护要求，湖区保护范围划分为一般保护区和核心保护区。
> 白龙湖的保护范围是指白龙湖风景名胜区总体规划范围，核心保护区是指白龙湖风景名胜区总体规划划定的核心景区，一般保护区是指白龙湖风景名胜区总体规划划定的除核心景区外的区域。
> 亭子湖一般保护区和核心保护区由亭子湖总体规划划定。
> 湖区保护范围由管理机构在湖区显著位置设置界桩、标识标牌。

[第 3 条 · 湖区保护区划 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖区保护区划。白龙湖按风景名胜区总体规划区分核心景区及其余保护范围，亭子湖按其总体规划划定两区 -/
inductive LakeProtectionZone where
  | core | general
  deriving DecidableEq

inductive LakePlanningStatus where
  | bailong (inPlan coreScenic : Bool)
  | tingzi (designation : Option LakeProtectionZone)

def lakeProtectionZone : LakePlanningStatus → Option LakeProtectionZone
  | .bailong inPlan coreScenic =>
      if inPlan then some (if coreScenic then .core else .general) else none
  | .tingzi designation => designation

theorem bailongOutsideCoreWithinPlanIsGeneral :
    lakeProtectionZone (.bailong true false) = some .general := rfl

example : lakeProtectionZone (.bailong false false) = none := rfl
example : lakeProtectionZone (.tingzi (some .core)) = some .core := rfl
```

</details>

> 第七条　建立跨湖区行政区域联动协调机制和联席会议制度，协调解决湖区规划、建设、保护、利用和管理中的重大事项。

[第 7 条 · 跨湖区行政协调 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨湖区行政协调。以联动协调机制和联席会议制度协调处理湖区重大规划、建设、保护、利用和管理事项 -/
inductive LakeCoordinationMatter where
  | planning | construction | protection | use | management | other

def lakeJointCoordination (matter : LakeCoordinationMatter) (major : Bool) : Bool :=
  major && (match matter with
    | .other => false
    | _ => true)

theorem majorLakeUseFallsWithinCoordination : lakeJointCoordination .use true = true := rfl
example : lakeJointCoordination .planning true = true := rfl
example : lakeJointCoordination .planning false = false := rfl
```

</details>

> 第二十三条　在湖区水域从事渔业捕捞的，应当依法申请办理渔业捕捞许可证，缴纳渔业资源增殖保护费，按照核准的作业类型、场所、时限和渔具规格、数量进行捕捞作业。
> 湖区渔业增殖放流应当经市渔业主管部门批准，放流苗种应当依法检验检疫合格。

[第 23 条 · 捕捞许可证和保护费 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捕捞许可证和保护费。在湖区水域捕捞同时适用渔业捕捞许可与缴纳渔业资源增殖保护费的要求 -/
def lakeFishingDocumentsSatisfied (lakeWaters hasLicense feePaid : Bool) : Bool :=
  !lakeWaters || (hasLicense && feePaid)

theorem fishingLicenseDoesNotReplaceFee :
    lakeFishingDocumentsSatisfied true true false = false := rfl

example : lakeFishingDocumentsSatisfied true true true = true := rfl
example : lakeFishingDocumentsSatisfied true false true = false := rfl
```

</details>

> 第三十条　湖区内禁止修建储存或者输送爆炸性、易燃性、放射性、毒害性、腐蚀性危险物品的设施，或者其他破坏景观、污染环境、妨碍游览和危害生态、公共安全的建筑物、构筑物。
> 湖区核心保护区范围内，不得建设宾馆、招待所、培训中心、疗养院以及与湖区生态环境、资源保护无关的其他建筑物、构筑物。

[第 30 条 · 核心保护区建设限制 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区建设限制。核心保护区禁止建设宾馆、招待所、培训中心、疗养院及其他与湖区生态环境、资源保护无关的建筑物和构筑物 -/
inductive LakeBuildingUse where
  | hotel | guesthouse | trainingCenter | sanatorium | other (relatedToProtection : Bool)

def coreLakeBuildingBarred (inCore : Bool) (building : LakeBuildingUse) : Bool :=
  inCore && (match building with
    | .other related => !related
    | _ => true)

theorem trainingCenterBarredInCoreZone : coreLakeBuildingBarred true .trainingCenter = true := rfl
example : coreLakeBuildingBarred true (.other false) = true := rfl
example : coreLakeBuildingBarred false .hotel = false := rfl
```

</details>

> 第三十三条　湖区禁止从事下列破坏资源的行为：
> （一）设置矿业权，在白龙湖湖区设置河道采砂权；
> （二）填湖、围湖造田、造地等缩小水面的行为；
> （三）开山、采石、开荒、开矿等；
> （四）修坟立碑；
> （五）采伐、毁坏古树名木，无证采伐林木；
> （六）在禁火区域内吸烟、生火、焚香、燃放烟花爆竹；
> （七）在森林防火期内携带火种、易燃易爆物品进入森林防火区；
> （八）猎捕、伤害各类野生动物；
> （九）无证捕捞，炸鱼、毒鱼、电鱼、使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具捕捞鱼类及其他水生动物；
> （十）向水体放生不符合生态要求的杂交种、选育种、外来种及其他水生生物物种；
> （十一）在湖面采用网箱高密度养殖和投放饲料、肥料、药物等肥水养殖方式养殖鱼类及其他水生生物；
> （十二）破坏文物等文化遗产资源；
> （十三）法律法规规定的其他破坏生态环境和资源的行为。

[第 33 条 · 湖区文化遗产及矿业水面限制 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖区文化遗产及矿业水面限制。湖区禁止破坏文化遗产、设置矿业权及缩小湖面，白龙湖另列设置河道采砂权 -/
inductive LakeName where
  | bailong | tingzi

inductive LakeResourceAct where
  | establishMiningRight | establishRiverSandRight | shrinkWaterSurface | damageCulturalHeritage

def lakeResourceActBarred (lake : LakeName) : LakeResourceAct → Bool
  | .establishRiverSandRight =>
      match lake with
      | .bailong => true
      | .tingzi => false
  | _ => true

theorem culturalHeritageBanCoversTingzi : lakeResourceActBarred .tingzi .damageCulturalHeritage = true := rfl
example : lakeResourceActBarred .bailong .establishRiverSandRight = true := rfl
example : lakeResourceActBarred .tingzi .establishRiverSandRight = false := rfl
```

</details>

> 第三十六条　履行生态环境和资源保护监督管理职责的工作人员滥用职权、玩忽职守、徇私舞弊的，依法予以处理。

[第 36 条 · 湖区保护监督管理人员责任 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖区保护监督管理人员责任。履行生态环境和资源保护监督管理职责的人员滥用职权、玩忽职守或徇私舞弊的依法处理 -/
def lakeStaffHandling (hasOversightDuty abuse neglect misconduct : Bool) : Bool :=
  hasOversightDuty && (abuse || neglect || misconduct)

theorem neglectSufficesForHandling (abuse misconduct : Bool) :
    lakeStaffHandling true abuse true misconduct = true := by
  cases abuse <;> rfl

example : lakeStaffHandling true false false true = true := rfl
example : lakeStaffHandling false true false false = false := rfl
```

</details>

> 第四十一条　在亭子湖湖区违反本条例其他规定的，由湖区（风景名胜区）管理机构参照《四川省风景名胜区条例》的规定处罚。

[第 41 条 · 亭子湖其他违规的处罚机关 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 亭子湖其他违规的处罚机关。亭子湖湖区违反条例其他规定，由湖区或风景名胜区管理机构参照省风景名胜区条例处罚 -/
inductive LakePenaltyAuthority where
  | lakeScenicAreaManagement
  deriving DecidableEq

def tingziResidualPenaltyAuthority (inTingziLake otherProvisionViolated : Bool) :
    Option LakePenaltyAuthority :=
  if inTingziLake && otherProvisionViolated then some .lakeScenicAreaManagement else none

theorem tingziResidualViolationsGoToLakeManagement :
    tingziResidualPenaltyAuthority true true = some .lakeScenicAreaManagement := rfl

example : tingziResidualPenaltyAuthority true false = none := rfl
example : tingziResidualPenaltyAuthority false true = none := rfl
```

</details>

> 第四十三条　本条例自2018年9月1日起施行。

[第 43 条 · 原文施行日 · 查看 Lean 形式化](广元市白龙湖亭子湖保护条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文施行日。本条书载施行起点为2018年9月1日，日期以年月日顺序编码比较 -/
def reachesOriginalCommencement (calendarDate : Nat) : Bool :=
  decide (20180901 ≤ calendarDate)

theorem originalCommencementBoundary :
    reachesOriginalCommencement 20180901 = true ∧ reachesOriginalCommencement 20180831 = false := by
  decide

example : reachesOriginalCommencement 20180902 = true := rfl
example : reachesOriginalCommencement 20180831 = false := rfl
```

</details>

### [广元市红色革命遗址遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e)

索引公布日 2020-12-07，施行日 2021-01-01。

> 第一条　为了加强红色革命遗址遗迹的保护利用，传承红色基因，弘扬社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法实施条例》《四川省\<中华人民共和国文物保护法\>实施办法》等法律法规的规定，结合广元市实际制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广元市红色革命遗址遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明保护利用、传承红色基因、弘扬社会主义核心价值观三项目的 -/
structure HeritageAims where
  preserveAndUse : Bool
  transmitRedHeritage : Bool
  promoteCoreValues : Bool

def coversHeritageAims (a : HeritageAims) : Bool :=
  a.preserveAndUse && a.transmitRedHeritage && a.promoteCoreValues

theorem protectionAloneIsIncomplete : coversHeritageAims ⟨true, false, false⟩ = false := rfl
example : coversHeritageAims ⟨true, true, true⟩ = true := rfl
example : coversHeritageAims ⟨true, true, false⟩ = false := rfl
```

</details>

> 第三条　本条例所称红色革命遗址遗迹，是指新民主主义革命时期，中国共产党团结带领各族人民在本行政区域内进行革命活动所形成的遗址遗迹。包括：
> （一）重要机构、重要会议旧址；
> （二）重要人物和英雄烈士故居、旧居、活动地或者墓地；
> （三）重要事件和重大战役、战斗发生地；
> （四）反映革命历史、革命精神的重要文献资料和代表性实物；
> （五）其他需要保护的红色革命遗址遗迹。

[第 3 条 · 遗址遗迹认定 · 查看 Lean 形式化](广元市红色革命遗址遗迹保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址遗迹认定。列举类别须同时满足革命时期、本行政区域及所述革命活动来源条件 -/
inductive HeritageCategory where
  | institutionOrMeeting | personResidenceActivitySiteOrGrave
  | eventOrBattleSite | importantDocumentOrRepresentativeObject | otherNeedingProtection

def qualifiesAsHeritage (_category : HeritageCategory) (inPeriod withinArea ledRevolutionaryActivity : Bool) : Bool :=
  inPeriod && withinArea && ledRevolutionaryActivity

theorem territoryIsRequired (category : HeritageCategory) (period activity : Bool) :
    qualifiesAsHeritage category period false activity = false := by
  cases period <;> rfl

example : qualifiesAsHeritage .institutionOrMeeting true true true = true := rfl
example : qualifiesAsHeritage .eventOrBattleSite false true true = false := rfl
```

</details>

> 第二十三条　不可移动红色革命遗址遗迹的保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证红色革命遗址遗迹的安全，并报红色革命遗址遗迹保护名录同级人民政府批准。

[第 23 条 · 第二十三条，保护范围内进行其他建设工程的规则节选 · 查看 Lean 形式化](广元市红色革命遗址遗迹保护条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条，保护范围内进行其他建设工程的规则节选。不可移动红色革命遗址遗迹保护范围内原则上禁止其他建设工程。特殊情况确需施工时，须保证遗址遗迹安全并取得保护名录同级人民政府批准。 -/
def otherConstructionException (specialCircumstancesRequireWork siteSafetyEnsured
    approvedByGovernmentAtRegisterLevel : Bool) : Bool :=
  specialCircumstancesRequireWork && siteSafetyEnsured && approvedByGovernmentAtRegisterLevel

theorem otherConstructionExceptionRequiresAllConditions
    (specialCircumstancesRequireWork siteSafetyEnsured approvedByGovernmentAtRegisterLevel : Bool) :
    otherConstructionException specialCircumstancesRequireWork siteSafetyEnsured
      approvedByGovernmentAtRegisterLevel = true ↔
      specialCircumstancesRequireWork = true ∧ siteSafetyEnsured = true ∧
        approvedByGovernmentAtRegisterLevel = true := by
  simp [otherConstructionException, Bool.and_eq_true, and_assoc]

example : otherConstructionException true true true = true := by decide
example : otherConstructionException false true true = false := by decide
example : otherConstructionException true false true = false := by decide
example : otherConstructionException true true false = false := by decide
```

</details>

> 第三十三条　市、县区人民政府公安、民政、自然资源、住房和城乡建设、交通运输、文化旅游等部门及其他单位和个人面向公众制作辖区地图及提供互联网地图服务、命名道路、开发公众服务平台、建设公共交通站台、设置旅游交通标识时，应当包含不可移动红色革命遗址遗迹标识内容。

[第 33 条 · 公共服务标识 · 查看 Lean 形式化](广元市红色革命遗址遗迹保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务标识。列举的面向公众制作或服务事项须包含不可移动遗址遗迹标识 -/
inductive HeritagePublicService where
  | map | internetMap | roadNaming | publicPlatform | transitStop | touristTrafficSign | other

def heritageMarkerRequired (service : HeritagePublicService) (publicFacing : Bool) : Bool :=
  publicFacing && (match service with
    | .other => false
    | _ => true)

theorem publicInternetMapsNeedMarkers : heritageMarkerRequired .internetMap true = true := rfl
example : heritageMarkerRequired .roadNaming true = true := rfl
example : heritageMarkerRequired .other true = false := rfl
```

</details>

> 第三十八条　违反本条例第二十一条第七项规定，在红色革命遗址遗迹保护范围内，建设污染红色革命遗址遗迹及其环境的设施，由市生态环境主管部门依照有关法律法规的规定给予处罚。

[第 38 条 · 生态环境处罚机关 · 查看 Lean 形式化](广元市红色革命遗址遗迹保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境处罚机关。保护范围内建设污染遗址遗迹及其环境的设施，由市生态环境主管部门依相关法律法规处罚 -/
inductive HeritagePenaltyOffice where
  | cityEcologyEnvironment
  deriving DecidableEq

def heritagePenaltyOffice (inProtectionArea buildsPollutingFacility : Bool) : Option HeritagePenaltyOffice :=
  if inProtectionArea && buildsPollutingFacility then some .cityEcologyEnvironment else none

theorem penaltyAssignmentRequiresProtectionArea (builds : Bool) :
    heritagePenaltyOffice false builds = none := rfl

example : heritagePenaltyOffice true true = some .cityEcologyEnvironment := rfl
example : heritagePenaltyOffice true false = none := rfl
```

</details>

> 第四十条　市、县区人民政府负责红色革命遗址遗迹保护的主管部门或者其他有关部门、机构，不依法履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法追究责任。

[第 40 条 · 保护职责失履责任 · 查看 Lean 形式化](广元市红色革命遗址遗迹保护条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护职责失履责任。有关部门或机构不依法履职时，直接负责的主管人员及其他直接责任人员依法被追责 -/
inductive HeritageStaffRole where
  | directlyResponsibleSupervisor | otherDirectlyResponsible | other

def heritageAccountability (role : HeritageStaffRole) (coveredOffice failedDuty : Bool) : Bool :=
  coveredOffice && failedDuty && (match role with
    | .other => false
    | _ => true)

theorem onlyDirectRolesCovered (coveredOffice failedDuty : Bool) :
    heritageAccountability .other coveredOffice failedDuty = false := by
  cases coveredOffice <;> cases failedDuty <;> rfl

example : heritageAccountability .otherDirectlyResponsible true true = true := rfl
example : heritageAccountability .directlyResponsibleSupervisor true false = false := rfl
```

</details>

### [广元市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十五条　地表水型饮用水水源一级保护区水质，适用国家《地表水环境质量标准》Ⅱ类标准；二级保护区和准保护区水质，适用国家《地表水环境质量标准》Ⅲ类水质标准。
> 地下水型饮用水水源一级保护区、二级保护区和准保护区水质，适用国家《地下水质量标准》Ⅲ类水质标准。

[第 15 条 · 各类水源保护区适用的水质标准 · 查看 Lean 形式化](广元市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各类水源保护区适用的水质标准。地表水型一级适用地表水Ⅱ类，二级和准保护区适用地表水Ⅲ类，地下水型各区划适用地下水Ⅲ类 -/
inductive ProtectionZone where
  | primary | secondary | buffer

inductive QualityStandard where
  | surfaceII | surfaceIII | groundwaterIII
  deriving DecidableEq

def applicableQualityStandard (groundwater : Bool) (zone : ProtectionZone) : QualityStandard :=
  if groundwater then .groundwaterIII
  else match zone with
    | .primary => .surfaceII
    | .secondary | .buffer => .surfaceIII

theorem groundwaterQualityStandard (zone : ProtectionZone) :
    applicableQualityStandard true zone = .groundwaterIII := rfl

example : applicableQualityStandard false .primary = .surfaceII := by decide
example : applicableQualityStandard false .buffer ≠ .surfaceII := by decide
```

</details>

> 第十九条　地表水饮用水水源准保护区内，应当遵守下列规定：
> （一）禁止新建和扩建对水体污染严重的建设项目，改建建设项目不得增加排污量；
> （二）禁止破坏湿地、毁林开荒以及非更新性、非抚育性砍伐和破坏饮用水水源涵养林、护岸林和其他植被；
> （三）禁止使用动植物、畜禽粪便等窝料诱饵进行垂钓活动；
> （四）禁止使用炸药、毒药、电具等捕杀各种水生动物；
> （五）禁止使用农药；
> （六）禁止丢弃农药、农药包装物或者清洗施药器械；
> （七）禁止建设规模化畜禽养殖场（小区）；
> （八）法律、法规禁止的其他行为。

[第 19 条 · 地表水饮用水水源准保护区的建设项目 · 查看 Lean 形式化](广元市饮用水水源地保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地表水饮用水水源准保护区的建设项目。禁止新建、扩建严重污染水体的项目，改建项目不得增加排污量 -/
def bufferProjectProhibited (newOrExpanded seriousPollution reconstructed moreDischarge : Bool) : Bool := (newOrExpanded && seriousPollution) || (reconstructed && moreDischarge)

theorem bufferProjectProhibitedConditions (newOrExpanded seriousPollution reconstructed moreDischarge : Bool) :
    bufferProjectProhibited newOrExpanded seriousPollution reconstructed moreDischarge = ((newOrExpanded && seriousPollution) || (reconstructed && moreDischarge)) := rfl

example : bufferProjectProhibited false false true true = true := by decide
example : bufferProjectProhibited true false false false = false := by decide
```

</details>

> 第四十四条　负责饮用水水源地保护的部门或者机构以及其他有关部门不依法履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法予以处理。

[第 44 条 · 保护水源地相关部门不依法履职的处理 · 查看 Lean 形式化](广元市饮用水水源地保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护水源地相关部门不依法履职的处理。相关部门不依法履职时，依法处理直接负责的主管人员及其他直接责任人员 -/
def protectionAccountability (coveredUnit failedDuty directSupervisor otherDirectlyResponsible : Bool) : Bool := coveredUnit && failedDuty && (directSupervisor || otherDirectlyResponsible)

theorem protectionAccountabilityConditions (coveredUnit failedDuty directSupervisor otherDirectlyResponsible : Bool) :
    protectionAccountability coveredUnit failedDuty directSupervisor otherDirectlyResponsible = (coveredUnit && failedDuty && (directSupervisor || otherDirectlyResponsible)) := rfl

example : protectionAccountability true true false true = true := by decide
example : protectionAccountability true true false false = false := by decide
```

</details>

### [广元市皇泽寺和千佛崖摩崖造像保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2)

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
| [广元市人民代表大会及其常务委员会立法条例](原文/广元市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 直接负责事项](条文补录801.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L12) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 16 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 并列行为核对](条文补录2301.lean#L54) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 25 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L13) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 31 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 33 条 · 条件义务](条文补录401.lean#L41) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [第 35 条 · 分项义务](条文补录301.lean#L14) · [第 36 条 · 清单义务适用](条文补录2001.lean#L13) · [第 37 条 · 条件许可行为](条文补录901.lean#L12) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 39 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 40 条 · 数量下限](条文补录101.lean#L26) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 42 条 · 条件义务](条文补录401.lean#L54) · [第 43 条 · 阶段义务](条文补录501.lean#L15) · [第 44 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 45 条 · 决定审批主体](条文补录2201.lean#L12) · [第 46 条 · 可选决策程序](条文补录3101.lean#L54) · [第 47 条 · 可选决策程序](条文补录3101.lean#L68) · [第 48 条 · 可选办理方式](条文补录3101.lean#L82) · [49](广元市人民代表大会及其常务委员会立法条例.lean#L11) · [第 50 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 51 条 · 及时办理](条文补录1201.lean#L13) · [第 52 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 53 条 · 条件义务](条文补录401.lean#L67) · [第 54 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 55 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 56 条 · 报告报送要求](条文补录2401.lean#L37) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 59 条 · 直接负责事项](条文补录801.lean#L26) · [第 60 条 · 加强工作](条文补录1701.lean#L12) · [第 61 条 · 何时开始施行](条文补录14201.lean#L14) |
| [广元市优化营商环境条例](原文/广元市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [6](广元市优化营商环境条例.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 可选行为记录](条文补录9901.lean#L12) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 12 条 · 并列三项任务](条文补录1101.lean#L13) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [16](广元市优化营商环境条例.lean#L24) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 义务与禁止](条文补录601.lean#L14) · [第 20 条 · 鼓励事项](条文补录1501.lean#L12) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L13) · [第 23 条 · 加强工作](条文补录1701.lean#L38) · [第 24 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L30) · [第 30 条 · 禁止事项正反记录核对](条文补录9701.lean#L32) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 32 条 · 并列两项任务](条文补录1101.lean#L52) · [第 33 条 · 层级履行核对](条文补录4701.lean#L28) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 36 条 · 并列义务](条文补录401.lean#L80) · [第 37 条 · 加强工作](条文补录1701.lean#L51) · [第 38 条 · 分句条件禁止](条文补录601.lean#L27) · [第 39 条 · 鼓励事项](条文补录1501.lean#L26) · [第 40 条 · 层级履行核对](条文补录4701.lean#L43) · [第 41 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 42 条 · 明示途径核对](条文补录2701.lean#L25) · [第 43 条 · 明示途径核对](条文补录2701.lean#L38) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [45](广元市优化营商环境条例.lean#L37) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 47 条 · 法律法规转致](条文补录1001.lean#L13) · [第 48 条 · 限期指令核对](条文补录2601.lean#L12) · [49](广元市优化营商环境条例.lean#L50) · [第 50 条 · 何时开始施行](条文补录14402.lean#L14) |
| [广元市剑门蜀道保护条例](原文/广元市剑门蜀道保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 主体权利行使](条文补录901.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L37) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L45) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 15 条 · 可选行为记录](条文补录14801.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L14) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [18](广元市剑门蜀道保护条例.lean#L12) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 分项义务](条文补录301.lean#L38) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 23 条 · 并列原则核对](条文补录1401.lean#L13) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 26 条 · 制定文件](条文补录1601.lean#L25) · [第 27 条 · 层级履行核对](条文补录4701.lean#L58) · [第 28 条 · 鼓励事项](条文补录1501.lean#L40) · [第 29 条 · 责任转致核对](条文补录3301.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L34) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L47) · [第 33 条 · 任一情形](条文补录001.lean#L60) · [第 34 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 36 条 · 何时开始施行](条文补录001.lean#L76) |
| [广元市城市园林绿化条例](原文/广元市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](广元市城市园林绿化条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [第 9 条 · 会同办理](条文补录1201.lean#L39) · [第 10 条 · 会同办理](条文补录1201.lean#L52) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 12 条 · 征求职责核对](条文补录2801.lean#L65) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 17 条 · 提前量](条文补录101.lean#L44) · [第 18 条 · 义务与禁止](条文补录601.lean#L53) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 阶段义务](条文补录501.lean#L54) · [第 21 条 · 两项禁止](条文补录601.lean#L66) · [第 22 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [23](广元市城市园林绿化条例.lean#L31) · [第 24 条 · 期限余量](数值规则.lean#L25) · [第 25 条 · 会同办理](条文补录1201.lean#L65) · [第 26 条 · 列举情形之一](条文补录301.lean#L60) · [第 27 条 · 禁止](行为规范001.lean#L52) · [第 28 条 · 任一情形](条文补录001.lean#L89) · [第 29 条 · 列举情形之一](条文补录301.lean#L80) · [第 30 条 · 分项义务](条文补录301.lean#L101) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 33 条 · 加强工作](条文补录1701.lean#L90) · [第 34 条 · 义务](行为规范001.lean#L56) · [第 35 条 · 义务](行为规范001.lean#L60) · [第 36 条 · 法律法规转致](条文补录1001.lean#L26) · [第 37 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L105) |
| [广元市城市市容和环境卫生管理条例](原文/广元市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L122) · [3](广元市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列行为核对](条文补录2301.lean#L68) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [8](广元市城市市容和环境卫生管理条例.lean#L33) · [第 9 条 · 主体许可行为](条文补录901.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L67) · [第 11 条 · 义务](行为规范001.lean#L71) · [第 12 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 13 条 · 普遍禁止](条文补录701.lean#L14) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 禁止行为](条文补录001.lean#L118) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 分句条件义务](条文补录601.lean#L79) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 符合要求核对](条文补录3801.lean#L12) · [第 20 条 · 层级履行核对](条文补录4701.lean#L88) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 任一情形](条文补录001.lean#L138) · [第 23 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L75) · [第 25 条 · 前件与履行记录](条文补录10701.lean#L30) · [第 26 条 · 义务](行为规范001.lean#L79) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 29 条 · 分项义务](条文补录301.lean#L138) · [30](广元市城市市容和环境卫生管理条例.lean#L51) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 33 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 34 条 · 分项义务](条文补录301.lean#L156) · [第 35 条 · 义务](行为规范001.lean#L83) · [第 36 条 · 主体许可行为](条文补录901.lean#L51) · [第 37 条 · 并列两项任务](条文补录1101.lean#L78) · [第 38 条 · 并列行为核对](条文补录2301.lean#L82) · [第 39 条 · 并列两项任务](条文补录1101.lean#L91) · [第 40 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [42](广元市城市市容和环境卫生管理条例.lean#L78) · [第 43 条 · 标准规范核对](条文补录1401.lean#L39) · [第 44 条 · 并列三项任务](条文补录1101.lean#L104) · [第 45 条 · 清单义务适用](条文补录2001.lean#L41) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 48 条 · 义务](行为规范001.lean#L87) · [第 49 条 · 责任转致核对](条文补录3301.lean#L26) · [第 50 条 · 罚款区间](条文补录001.lean#L156) · [第 51 条 · 罚款区间](数值规则.lean#L39) · [第 52 条 · 罚款区间](条文补录001.lean#L169) · [第 53 条 · 罚款区间](条文补录001.lean#L182) · [第 54 条 · 罚款区间](条文补录001.lean#L195) · [55](广元市城市市容和环境卫生管理条例.lean#L94) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 57 条 · 何时开始施行](条文补录14201.lean#L31) |
| [广元市文明行为促进条例](原文/广元市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L174) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L46) · [12](广元市文明行为促进条例.lean#L11) · [13](广元市文明行为促进条例.lean#L34) · [14](广元市文明行为促进条例.lean#L55) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [17](广元市文明行为促进条例.lean#L75) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [19](广元市文明行为促进条例.lean#L93) · [20](广元市文明行为促进条例.lean#L111) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [22](广元市文明行为促进条例.lean#L131) · [第 23 条 · 并列三项任务](条文补录1101.lean#L117) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 25 条 · 周期办理](条文补录1201.lean#L78) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 责任转致核对](条文补录3301.lean#L40) · [第 31 条 · 追责前提及认定核对](条文补录14401.lean#L11) · [第 32 条 · 何时开始施行](条文补录14402.lean#L28) |
| [广元市海绵城市建设管理条例](原文/广元市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [6](广元市海绵城市建设管理条例.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 9 条 · 会同办理](条文补录1201.lean#L104) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 清单义务适用](条文补录2001.lean#L55) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 14 条 · 明确事项核对](条文补录3001.lean#L12) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 16 条 · 义务与禁止](条文补录601.lean#L118) · [第 17 条 · 分句条件禁止](条文补录601.lean#L131) · [第 18 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [20](广元市海绵城市建设管理条例.lean#L26) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 禁止](行为规范001.lean#L94) · [第 23 条 · 并列两项任务](条文补录1101.lean#L130) · [第 24 条 · 层级履行核对](条文补录4701.lean#L103) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 26 条 · 并列两项任务](条文补录1101.lean#L143) · [第 27 条 · 加强工作](条文补录1701.lean#L103) · [第 28 条 · 督促职责核对](条文补录2801.lean#L117) · [第 29 条 · 责任转致核对](条文补录3301.lean#L54) · [第 30 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 31 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 34 条 · 何时开始施行](条文补录001.lean#L208) |
| [广元市白龙湖亭子湖保护条例](原文/广元市白龙湖亭子湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [3](广元市白龙湖亭子湖保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L101) · [7](广元市白龙湖亭子湖保护条例.lean#L38) · [第 8 条 · 主体许可行为](条文补录901.lean#L64) · [第 9 条 · 职责分工事项](条文补录801.lean#L101) · [第 10 条 · 分项义务](条文补录301.lean#L191) · [第 11 条 · 规划方案核对](条文补录1401.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L105) · [第 13 条 · 义务](行为规范001.lean#L109) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L113) · [第 16 条 · 义务](行为规范001.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L121) · [第 18 条 · 义务](行为规范001.lean#L125) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 20 条 · 义务](行为规范001.lean#L129) · [第 21 条 · 义务](行为规范001.lean#L133) · [第 22 条 · 义务](行为规范001.lean#L137) · [23](广元市白龙湖亭子湖保护条例.lean#L55) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 27 条 · 阶段义务](条文补录501.lean#L80) · [第 28 条 · 协调关系核对](条文补录2701.lean#L51) · [第 29 条 · 及时办理](条文补录1201.lean#L117) · [30](广元市白龙湖亭子湖保护条例.lean#L70) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 32 条 · 禁止行为](条文补录001.lean#L221) · [33](广元市白龙湖亭子湖保护条例.lean#L88) · [第 34 条 · 适应关系核对](条文补录2701.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L141) · [36](广元市白龙湖亭子湖保护条例.lean#L123) · [第 37 条 · 罚款区间](条文补录001.lean#L244) · [第 38 条 · 罚款区间](数值规则.lean#L52) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 40 条 · 罚款上限](条文补录101.lean#L58) · [41](广元市白龙湖亭子湖保护条例.lean#L138) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L68) · [43](广元市白龙湖亭子湖保护条例.lean#L157) |
| [广元市红色革命遗址遗迹保护条例](原文/广元市红色革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e) | 41 | [1](广元市红色革命遗址遗迹保护条例.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L82) · [3](广元市红色革命遗址遗迹保护条例.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 制定编制主体](条文补录2201.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 周期办理](条文补录1201.lean#L130) · [第 12 条 · 数量下限](条文补录101.lean#L71) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L293) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 19 条 · 分项义务](条文补录301.lean#L217) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 21 条 · 禁止行为](条文补录001.lean#L306) · [第 22 条 · 分句条件禁止](条文补录601.lean#L157) · [23](广元市红色革命遗址遗迹保护条例.lean#L117) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 25 条 · 并列义务](条文补录401.lean#L106) · [第 26 条 · 书面方式](条文补录1201.lean#L143) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 工作日数余量](条文补录001.lean#L328) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 31 条 · 免费办理](条文补录1201.lean#L156) · [第 32 条 · 鼓励事项](条文补录1501.lean#L82) · [33](广元市红色革命遗址遗迹保护条例.lean#L52) · [第 34 条 · 责任转致核对](条文补录3301.lean#L96) · [第 35 条 · 罚款上限](条文补录101.lean#L84) · [第 36 条 · 罚款上限](条文补录101.lean#L95) · [第 37 条 · 罚款区间](数值规则.lean#L65) · [38](广元市红色革命遗址遗迹保护条例.lean#L69) · [第 39 条 · 任一情形](条文补录001.lean#L341) · [40](广元市红色革命遗址遗迹保护条例.lean#L87) · [第 41 条 · 何时开始施行](条文补录001.lean#L357) |
| [广元市饮用水水源地保护条例](原文/广元市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 9 条 · 并列三项任务](条文补录1101.lean#L156) · [第 10 条 · 并列义务](条文补录401.lean#L132) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 13 条 · 公示公开要求](条文补录2401.lean#L50) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [15](广元市饮用水水源地保护条例.lean#L11) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [19](广元市饮用水水源地保护条例.lean#L36) · [第 20 条 · 分项义务](条文补录301.lean#L253) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 分项义务](条文补录301.lean#L271) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 25 条 · 条件义务](条文补录401.lean#L158) · [第 26 条 · 分项义务](条文补录301.lean#L289) · [第 27 条 · 分项义务](条文补录301.lean#L312) · [第 28 条 · 分项义务](条文补录301.lean#L333) · [第 29 条 · 分项义务](条文补录301.lean#L353) · [第 30 条 · 分项义务](条文补录301.lean#L372) · [第 31 条 · 分项义务](条文补录301.lean#L392) · [第 32 条 · 分项义务](条文补录301.lean#L410) · [第 33 条 · 分项义务](条文补录301.lean#L428) · [第 34 条 · 分项义务](条文补录301.lean#L447) · [第 35 条 · 分项义务](条文补录301.lean#L466) · [第 36 条 · 分项义务](条文补录301.lean#L485) · [第 37 条 · 分项义务](条文补录301.lean#L508) · [第 38 条 · 立即办理](条文补录1201.lean#L182) · [第 39 条 · 法律法规转致](条文补录1001.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L370) · [第 41 条 · 罚款区间](条文补录001.lean#L383) · [第 42 条 · 罚款区间](条文补录001.lean#L396) · [第 43 条 · 罚款区间](数值规则.lean#L78) · [44](广元市饮用水水源地保护条例.lean#L57) · [第 45 条 · 何时开始施行](条文补录14201.lean#L45) |
| [广元市皇泽寺和千佛崖摩崖造像保护条例](原文/广元市皇泽寺和千佛崖摩崖造像保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 并列依据核对](条文补录2301.lean#L96) · [第 7 条 · 义务](行为规范001.lean#L148) · [第 8 条 · 义务](行为规范001.lean#L152) · [第 9 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 10 条 · 义务](行为规范001.lean#L156) · [第 11 条 · 分句条件义务](条文补录601.lean#L144) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L160) · [第 14 条 · 义务](行为规范001.lean#L164) · [第 15 条 · 义务](行为规范001.lean#L168) · [第 16 条 · 义务](行为规范001.lean#L172) · [第 17 条 · 义务](行为规范001.lean#L176) · [第 18 条 · 义务](行为规范001.lean#L180) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L184) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 22 条 · 规定要求核对](条文补录1401.lean#L78) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 24 条 · 禁止行为](条文补录001.lean#L257) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L188) · [第 27 条 · 罚款区间](条文补录001.lean#L280) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 31 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [32](施行日期.lean#L1) |
