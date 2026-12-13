# 常德市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 307 / 307 个可计条号，其中 294 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [常德市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208)

按索引 2025-10-15 公布版本，2025-10-15 施行。

> 第二十七条　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等通过常德人大网向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 27 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](常德市人民代表大会及其常务委员会制定地方性法规条例.lean#L13)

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

> 第四十六条　市人民代表大会及其常务委员会制定的地方性法规的修改和废止程序，适用本条例第二、三、四章的有关规定。

[第 46 条 · 市级地方性法规修改、废止程序的章节指向 · 查看 Lean 形式化](常德市人民代表大会及其常务委员会制定地方性法规条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级地方性法规修改、废止程序的章节指向。市人大及其常委会所制定的地方性法规，在修改或废止时适用本条例第二、三、四章的有关规定。 -/
inductive EnactingBody where
  | municipalCongress | standingCommittee | other
deriving DecidableEq

inductive Procedure where
  | amend | repeal | other
deriving DecidableEq

def referredChapters (body : EnactingBody) (isLocalRegulation : Bool)
    (procedure : Procedure) : List Nat :=
  match body, isLocalRegulation, procedure with
  | .municipalCongress, true, .amend
  | .municipalCongress, true, .repeal
  | .standingCommittee, true, .amend
  | .standingCommittee, true, .repeal => [2, 3, 4]
  | _, _, _ => []

theorem amendmentOrRepealRefersToChaptersTwoThroughFour
    (body : EnactingBody) (isLocalRegulation : Bool) (procedure : Procedure) :
    referredChapters body isLocalRegulation procedure = [2, 3, 4] ↔
      (body = .municipalCongress ∨ body = .standingCommittee) ∧
      isLocalRegulation = true ∧ (procedure = .amend ∨ procedure = .repeal) := by
  cases body <;> cases isLocalRegulation <;> cases procedure <;> decide

example : referredChapters .standingCommittee true .repeal = [2, 3, 4] := by decide
example : referredChapters .municipalCongress true .other = [] := by decide
example : referredChapters .other true .amend = [] := by decide
```

</details>

### [常德市住宅小区物业服务监督若干规定](https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a)

索引公布日 2025-04-23，施行日 2025-06-01。

> 第十条　违反本规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分。构成犯罪的，依法追究其刑事责任：
> （一）未在规定时限内组织成立物业管理委员会、首次业主大会会议筹备组、业主委员会换届选举筹备组，造成严重后果的；
> （二）发现住宅小区内的违法行为，或者接到违法行为报告、投诉，未依法作出处理，造成严重后果的；
> （三）利用参与住宅小区物业服务监督管理的便利获取不正当利益的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 10 条 · 住宅小区物业服务监督的责任条件 · 查看 Lean 形式化](常德市住宅小区物业服务监督若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区物业服务监督的责任条件。逾期组织成立或未依法处理违法行为须造成严重后果才触发该款处分。不当获利及其他滥用职权、玩忽职守、徇私舞弊行为单独触发。处分适用于负有责任的领导人员和直接责任人员，构成犯罪的依法追究刑事责任。 -/
def disciplinaryGround (lateOrganization seriousFromDelay
    awareOfViolation failedLawfulHandling seriousFromHandling
    improperGainFromSupervision otherAbuseNeglectOrFavoritism : Bool) : Bool :=
  (lateOrganization && seriousFromDelay) ||
    (awareOfViolation && failedLawfulHandling && seriousFromHandling) ||
    improperGainFromSupervision || otherAbuseNeglectOrFavoritism

def disciplineRequired (responsibleLeader directlyResponsible ground : Bool) : Bool :=
  (responsibleLeader || directlyResponsible) && ground

theorem seriousFailureToHandleTriggersDiscipline
    (lateOrganization seriousFromDelay improperGain otherMisconduct : Bool) :
    disciplineRequired false true
      (disciplinaryGround lateOrganization seriousFromDelay true true true
        improperGain otherMisconduct) = true := by
  cases lateOrganization <;> cases seriousFromDelay <;> rfl

example : disciplineRequired true false
    (disciplinaryGround false false false false false true false) = true := by decide
example : disciplineRequired false true
    (disciplinaryGround true false true true false false false) = false := by decide
```

</details>

> 第十二条　本规定自2025年6月1日起施行。

[第 12 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250601 day

theorem boundary : ¬ started 20250531 ∧ started 20250601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [常德市住宅小区电动车充电安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc)

索引公布日 2022-08-23，施行日 2022-10-01。

> 第五条　本规定所称电动车，包括电动自行车、电动摩托车、电动三轮汽车、四轮低速电动汽车。
> 本规定自2022年10月1日起施行。

[第 5 条 · 何时开始施行 · 查看 Lean 形式化](常德市住宅小区电动车充电安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文以2022年10月1日为本规定施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20221001 ≤ date)

theorem effectiveDateBoundary : effectiveFrom 20221001 = true ∧ effectiveFrom 20220930 = false := by decide

example : effectiveFrom 20221001 = true := by decide
example : effectiveFrom 20220930 = false := by decide
```

</details>

### [常德市促进合成生物制造产业发展若干规定](https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f)

索引公布日 2025-08-20，施行日 2025-08-20。

> 第一条　为了促进本市合成生物制造产业高质量发展，建设国家级产业集群，打造常德经济发展新引擎，根据有关法律、行政法规，结合本市实际，制定本规定。

[第 1 条 · 制定目的中的经济目标 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的中的经济目标。建设国家级产业集群和打造常德经济发展新引擎均属本条列举目的。 -/
inductive EconomicGoal where
  | nationalCluster | localGrowthEngine | householdSubsidy

def statedEconomicGoal : EconomicGoal → Bool
  | .nationalCluster | .localGrowthEngine => true
  | .householdSubsidy => false

theorem nationalClusterIsStatedGoal : statedEconomicGoal .nationalCluster = true := rfl

example : statedEconomicGoal .localGrowthEngine = true := rfl
example : statedEconomicGoal .householdSubsidy = false := rfl
```

</details>

> 第二条　本规定适用于本市以生物基材料代替化石基材料，以生物技术代替传统化工技术改造或者创造新的生物元件、组件和生物系统，在生物医药、生物化工和材料、生物农业和新食品、生物能源和环保以及相关领域进行的研发、生产、服务等活动。

[第 2 条 · 地域条件 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域条件。适用范围中的本市条件与活动类型同时满足。 -/
def withinScope (inCity coveredActivity : Bool) : Bool :=
  inCity && coveredActivity

theorem outsideCityFailsScope (coveredActivity : Bool) :
    withinScope false coveredActivity = false := rfl

example : withinScope true true = true := rfl
example : withinScope false true = false := rfl
```

</details>

> 第四条　市人民政府和有关县（市、区）人民政府应当通过产业链招商、资本招商、科技招商、应用场景招商等方式引进合成生物制造产业项目，重点引进国内外合成生物制造领域头部企业、高端研发机构和重大产业项目。
> 鼓励院士专家、企业家、创投机构、商会、协会开展合成生物制造产业招商引资工作，贡献突出的，由市人民政府和有关县（市、区）人民政府给予奖励。

[第 4 条 · 奖励机关 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励机关。市人民政府与有关县（市、区）人民政府为本条所列奖励机关。 -/
inductive Government where
  | city | relevantCounty | unrelatedCounty

def listedAwardAuthority : Government → Bool
  | .city | .relevantCounty => true
  | .unrelatedCounty => false

theorem unrelatedCountyNotAwardAuthority :
    listedAwardAuthority .unrelatedCounty = false := rfl

example : listedAwardAuthority .city = true := rfl
example : listedAwardAuthority .unrelatedCounty = false := rfl
```

</details>

> 第七条　推动外地科创主体在本市设立成果转化基地，支持合成生物制造产业中试转化基地建设，对省级以上中试转化基地，给予财政支持。
> 支持校企联合开展订单式研发转化，支持企业通过购买、转让、许可、作价入股等方式转化实施高质量发明专利，成效显著的，给予财政支持。

[第 7 条 · 发明专利实施财政支持条件 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发明专利实施财政支持条件。对企业转化实施高质量发明专利的情形，本款把成效显著作为给予财政支持的条件。 -/
def meetsPatentSupportConditions
    (implementedHighQualityPatent significantResults : Bool) : Bool :=
  implementedHighQualityPatent && significantResults

theorem noSignificantResultsFailsPatentSupport (implemented : Bool) :
    meetsPatentSupportConditions implemented false = false := by
  cases implemented <;> rfl

example : meetsPatentSupportConditions true true = true := rfl
example : meetsPatentSupportConditions true false = false := rfl
```

</details>

> 第八条　支持合成生物制造龙头企业发展壮大，鼓励龙头企业带动产业链上下游研发设计、中试验证、生产制造等环节互联互通。
> 支持合成生物制造企业专注酶制剂、医药中间体及制药原料、动植保药物及制剂、新食品及保健品、医美原料及制剂、生物基材料、天然产物及衍生物等细分领域，培育一批制造业单项冠军企业、专精特新企业、独角兽企业。
> 支持合成生物制造企业上市，建立上市挂牌后备企业资源库，做好企业上市梯度培育和分类指导。
> 支持合成生物制造企业智能化改造、数字化转型、绿色化发展，鼓励化工、医药、食品等传统制造企业向合成生物制造转型。

[第 8 条 · 上市支持 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上市支持。上市挂牌后备企业资源库、上市梯度培育和分类指导为本款列举措施。 -/
inductive ListingMeasure where
  | reserveDatabase | stagedDevelopment | classifiedGuidance | guaranteedListing

def listedMeasure : ListingMeasure → Bool
  | .reserveDatabase | .stagedDevelopment | .classifiedGuidance => true
  | .guaranteedListing => false

theorem classifiedGuidanceListed : listedMeasure .classifiedGuidance = true := rfl

example : listedMeasure .reserveDatabase = true := rfl
example : listedMeasure .guaranteedListing = false := rfl
```

</details>

> 第九条　支持检验检测机构的引进和建设，鼓励检验检测机构开展技术研发、提升检验检测能力、创新服务模式、申请国际国内实验室认证等专项资质，成效显著的，给予财政支持。
> 财政出资设立的检验检测机构应当对合成生物制造企业委托的产品检验检测相关费用给予优惠。鼓励有条件的检验检测机构对合成生物制造企业适当减免检验检测相关费用。

[第 9 条 · 委托检验检测费用优惠 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托检验检测费用优惠。财政出资设立的检验检测机构应当对本条所指企业委托的产品检验检测相关费用给予优惠。 -/
def mandatoryFeePreference (publiclyEstablished qualifyingCommission : Bool) : Bool :=
  publiclyEstablished && qualifyingCommission

theorem noPublicFundingFailsMandatoryPreference (commission : Bool) :
    mandatoryFeePreference false commission = false := rfl

example : mandatoryFeePreference true true = true := rfl
example : mandatoryFeePreference false true = false := rfl
```

</details>

> 第十五条　市人民政府、有关县（市、区）人民政府及其有关部门应当建立环境智慧监管平台，健全生物安全风险监测预警体系，提升生物安全防控能力。支持合成生物制造企业和工业园区配套建设危险废物收集、贮存、利用、处置中心等基础设施。从事合成生物制造领域研发、生产、服务等活动，不得危害公众健康、国家安全和社会公共利益。

[第 15 条 · 公共利益限制 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共利益限制。本条禁止相关活动危害公众健康、国家安全和社会公共利益。 -/
def prohibitedHarm (publicHealth nationalSecurity publicInterest : Bool) : Bool :=
  publicHealth || nationalSecurity || publicInterest

theorem publicInterestHarmTriggersProhibition (health security : Bool) :
    prohibitedHarm health security true = true := by
  cases health <;> cases security <;> rfl

example : prohibitedHarm false false true = true := rfl
example : prohibitedHarm false false false = false := rfl
```

</details>

> 第十六条　优化合成生物制造企业营商环境，禁止选择性执法、趋利性执法，禁止巧立名目收取检验、检测、认证等费用，禁止强制企业接受指定服务，禁止以调研考察名义干扰企业正常运营。
> 合成生物制造企业在生产经营活动中实施轻微违法行为并及时改正，没有造成危害后果的，不予行政处罚。初次违法且危害后果轻微并及时改正的，可以不予行政处罚。

[第 16 条 · 应当不予行政处罚 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当不予行政处罚。违法行为轻微、及时改正且没有造成危害后果时不予行政处罚。 -/
def mandatoryExemption (minor correctedInTime harmed : Bool) : Bool :=
  minor && correctedInTime && !harmed

theorem untimelyCorrectionFailsMandatoryExemption (minor harmed : Bool) :
    mandatoryExemption minor false harmed = false := by
  cases minor <;> rfl

example : mandatoryExemption true true false = true := rfl
example : mandatoryExemption true false false = false := rfl
```

</details>

> 第十九条　本规定自公布之日起施行。市人民政府应当组织有关部门对本规定中财政支持、人才支持、奖励表彰等需要进一步明确的事项在本规定施行之日起一年内作出具体规定。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](常德市促进合成生物制造产业发展若干规定.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文以公布日为施行起点，档案登记公布日为2025年8月20日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20250820 ≤ date)

theorem effectiveDateBoundary : effectiveFrom 20250820 = true ∧ effectiveFrom 20250819 = false := by decide

example : effectiveFrom 20250820 = true := by decide
example : effectiveFrom 20250819 = false := by decide
```

</details>

### [常德市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第二条　养犬按照严格管理区和一般管理区实行分区域管理制度。严格管理区包括城市和县城的建成区，以及县级以上人民政府划定的其他区域。严格管理区以外为一般管理区。

[第 2 条 · 养犬分区 · 查看 Lean 形式化](常德市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬分区。城市或县城建成区及县级以上政府另行划定区域，均属严格管理区 -/
def strictDogZone (urbanOrCountyBuiltUp designatedByCountyOrAbove : Bool) : Bool :=
  urbanOrCountyBuiltUp || designatedByCountyOrAbove

def generalDogZone (urbanOrCountyBuiltUp designatedByCountyOrAbove : Bool) : Bool :=
  !(strictDogZone urbanOrCountyBuiltUp designatedByCountyOrAbove)

theorem generalZone_of_noStrictBasis :
    generalDogZone false false = true := by decide

example : generalDogZone true false = false := by decide
example : generalDogZone false true = false := by decide
```

</details>

> 第十二条　除残疾人携带扶助犬外，禁止携带犬只进入以下公共区域：
> （一）机关和事业单位办公区、学校教学区、学生宿舍区和食堂、幼儿园、托儿所、未成年人校外教育培训场所、医院（动物诊疗机构除外）等公共区域；
> （二）博物馆、展览馆、青少年宫、音乐厅、图书馆、影剧院等公共文化娱乐场所；
> （三）举办重大活动的管控区域；
> （四）公共汽车、火车、客船等客运公共交通工具和候车室、候机室、候船室等候客场所；
> （五）法律、法规、规章规定禁止进入的其他场所。
> 前款规定以外的其他场所，场所管理人可以设置明显标识，禁止携犬进入。

[第 12 条 · 第一款列举区域的携犬限制 · 查看 Lean 形式化](常德市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款列举区域的携犬限制。法定禁入区域禁止携犬进入，残疾人携带扶助犬除外 -/
def listedVenueDogEntryProhibited
    (listedVenue handlerHasDisability dogIsAssistanceDog : Bool) : Bool :=
  listedVenue && !(handlerHasDisability && dogIsAssistanceDog)

theorem listedVenue_assistanceDogException :
    listedVenueDogEntryProhibited true true true = false := by decide

example : listedVenueDogEntryProhibited true true false = true := by decide
example : listedVenueDogEntryProhibited false false false = false := by decide
```

</details>

> 第二十一条　军事机关、公安机关、应急管理部门以及动物园、专业表演团体、科研机构等单位因特定用途饲养犬只的，不适用本条例。

[第 21 条 · 单位因特定用途养犬的适用例外 · 查看 Lean 形式化](常德市养犬管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位因特定用途养犬的适用例外。条文列举的单位因特定用途养犬时排除本条例适用。未列名单位是否属于条文的等单位由外部认定。 -/
inductive Keeper where
  | militaryOrgan | publicSecurityOrgan | emergencyManagementDepartment
  | zoo | professionalPerformanceGroup | researchInstitution
  | otherUnit (recognizedUnderArticle : Bool)
  | individual

def coveredUnit (keeper : Keeper) : Bool :=
  match keeper with
  | .militaryOrgan | .publicSecurityOrgan | .emergencyManagementDepartment
  | .zoo | .professionalPerformanceGroup | .researchInstitution => true
  | .otherUnit recognized => recognized
  | .individual => false

def exemptUnderArticle (keeper : Keeper) (specificPurpose : Bool) : Bool :=
  coveredUnit keeper && specificPurpose

theorem exemptionRequiresCoveredUnitAndSpecificPurpose
    (keeper : Keeper) (specificPurpose : Bool) :
    exemptUnderArticle keeper specificPurpose = true ↔
      coveredUnit keeper = true ∧ specificPurpose = true := by
  simp [exemptUnderArticle]

example : exemptUnderArticle .zoo true = true := by decide
example : exemptUnderArticle .zoo false = false := by decide
example : exemptUnderArticle .individual true = false := by decide
```

</details>

### [常德市大气污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十二条　禁止在城市、县城、集镇燃放烟花爆竹。市、县（市、区）人民政府可以根据本行政区域的实际情况，制定在其他区域禁止或者限制燃放烟花爆竹的时间、种类、地点的具体规定。

[第 12 条 · 烟花爆竹燃放的法定区域禁令与政府制定规则的权限 · 查看 Lean 形式化](常德市大气污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹燃放的法定区域禁令与政府制定规则的权限。城市、县城和集镇适用条文本身的燃放禁令。市、县（市、区）人民政府可结合辖区实际，对其他区域制定涉及时间、种类、地点的禁止或限制规定。 -/
inductive Area where
  | city | countySeat | marketTown | other
  deriving DecidableEq

inductive RuleMaker where
  | municipalGovernment | countyLevelGovernment | otherBody
  deriving DecidableEq

def directBan (area : Area) : Bool :=
  area != .other

def authorizedToSetLocalRestrictions (maker : RuleMaker) (area : Area) : Bool :=
  maker != .otherBody && area == .other

theorem marketTownIsCoveredByDirectBan (maker : RuleMaker) :
    directBan .marketTown = true &&
      authorizedToSetLocalRestrictions maker .marketTown = false := by
  cases maker <;> decide

example : authorizedToSetLocalRestrictions .countyLevelGovernment .other = true := by decide
example : authorizedToSetLocalRestrictions .otherBody .other = false := by decide
```

</details>

### [常德市平安建设网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814)

索引公布日 2023-10-11，施行日 2023-11-01。

> 第五条　平安建设网格化服务管理工作主要包括下列事项：
> （一）宣传平安建设有关法律法规和国家方针政策，弘扬社会主义核心价值观；
> （二）依法采集、登记、核实平安建设网格内的实有人口、房屋、单位和标准地址等基础数据、动态信息；
> （三）依法排查、上报平安建设网格内社会治安问题和交通安全等公共安全隐患；
> （四）依法排查、化解、上报平安建设网格内的矛盾纠纷；
> （五）组织动员群众参与基层平安创建和群防群治；
> （六）组织动员群众开展志愿服务活动，为老弱病残、留守儿童等弱势群体以及特殊人群提供服务。
> 前款规定以外需要纳入平安建设网格化服务管理的事项，报平安建设网格化服务管理组织协调机构同意后，及时向社会公布，有关业务主管部门应当提供业务指导和经费支持。

[第 5 条 · 新增事项公布程序 · 查看 Lean 形式化](常德市平安建设网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增事项公布程序。追加纳入网格服务管理的事项经组织协调机构同意后应及时向社会公布。 -/
def requiresPromptPublication (additionalMatter coordinationApproval : Bool) : Bool :=
  additionalMatter && coordinationApproval

theorem additionalMatterNeedsApproval :
    requiresPromptPublication true false = false := rfl

example : requiresPromptPublication true true = true := rfl
example : requiresPromptPublication true false = false := rfl
```

</details>

### [常德市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第二条　文明行为促进工作坚持党委领导、政府推动、公众参与，遵循法治与德治、规范与倡导相结合的原则。

[第 2 条 · 工作组织原则 · 查看 Lean 形式化](常德市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作组织原则。党委领导、政府推动和公众参与均为规定列举的组织原则。 -/
def hasOrganizationPrinciples (partyLeadership governmentPromotion publicParticipation : Bool) : Bool :=
  partyLeadership && governmentPromotion && publicParticipation

theorem participationRequiredForAllThree (leadership promotion : Bool) :
    hasOrganizationPrinciples leadership promotion false = false := by
  cases leadership <;> cases promotion <;> rfl

example : hasOrganizationPrinciples true true true = true := rfl
example : hasOrganizationPrinciples true true false = false := rfl
```

</details>

### [常德市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce)

索引公布日 2022-08-23，施行日 2022-10-01。

> 第十六条　实行生活垃圾投放管理责任人制度。投放管理责任人按照下列规定确定：
> （一）城镇居住区由物业服务企业管理的，物业服务企业为投放管理责任人；业主自行管理物业的，业主委员会为投放管理责任人。
> （二）公共场所、公共建筑（设施）及其管理范围，经营管理单位为投放管理责任人；无经营管理单位的，村民委员会、居民委员会为投放管理责任人。
> （三）机关和企事业单位院落，委托物业服务企业实施物业管理的，物业服务企业为投放管理责任人；未委托物业服务企业实施物业管理的，单位为投放管理责任人。
> （四）住宅范围内，房屋所有人或者使用人为投放管理责任人。
> （五）河流、水库、城市河道、明渠水面及其沿岸地带，管理单位为投放管理责任人。
> 按照前款规定不能确定投放管理责任人的，由所在地乡镇人民政府、街道办事处确定。

[第 16 条 · 城镇居住区生活垃圾投放管理 · 查看 Lean 形式化](常德市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇居住区生活垃圾投放管理。物业服务企业管理时由该企业负责，业主自行管理时由业主委员会负责 -/
inductive UrbanPropertyManagement where
  | propertyServiceCompany
  | ownersSelfManage
  deriving DecidableEq

inductive UrbanDisposalManager where
  | propertyServiceCompany
  | ownersCommittee
  deriving DecidableEq

def urbanDisposalManager : UrbanPropertyManagement → UrbanDisposalManager
  | .propertyServiceCompany => .propertyServiceCompany
  | .ownersSelfManage => .ownersCommittee

theorem urbanSelfManaged_ownersCommittee :
    urbanDisposalManager .ownersSelfManage = .ownersCommittee := rfl

example : urbanDisposalManager .propertyServiceCompany = .propertyServiceCompany := rfl
example : urbanDisposalManager .propertyServiceCompany ≠ .ownersCommittee := by decide
```

</details>

> 第三十二条　城市管理部门未派驻执法机构或者执法人员的乡镇辖区内，由城市管理部门依法实施的违反生活垃圾管理的行政处罚，由乡镇人民政府实施。

[第 32 条 · 乡镇生活垃圾行政处罚权 · 查看 Lean 形式化](常德市生活垃圾管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇生活垃圾行政处罚权。对依法由城管部门实施的生活垃圾管理行政处罚，乡镇辖区没有派驻城管执法机构或人员时，由乡镇政府实施 -/
def townshipImplementsWastePenalty
    (withinTownship ordinarilyCityManagementPenalty postedAgency postedOfficer : Bool) : Bool :=
  withinTownship && ordinarilyCityManagementPenalty && !(postedAgency || postedOfficer)

theorem townshipActs_withoutCityManagementPosting :
    townshipImplementsWastePenalty true true false false = true := by decide

example : townshipImplementsWastePenalty true true false true = false := by decide
example : townshipImplementsWastePenalty true false false false = false := by decide
```

</details>

### [常德市西洞庭湖国际重要湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第六条　西洞庭湖国际重要湿地范围内的下列行政处罚权，由湿地保护管理机构行使：
> （一）涉及湿地保护、野生动植物保护、林业、渔业、旅游等法律、法规、规章规定的全部行政处罚权；
> （二）《中华人民共和国生态环境法典》关于船舶使用不符合标准或者要求的燃油的行政处罚权，关于餐饮服务中未采取适当污染治理措施的行政处罚权，关于非法排放水污染物的行政处罚权，关于船舶污染的行政处罚权，关于在自然保护区建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场的行政处罚权，关于违反生活垃圾污染环境防治规定的行政处罚权；
> （三）《中华人民共和国土地管理法》关于擅自将农用地改为建设用地的行政处罚权，关于占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件的，或者因开发土地造成土地荒漠化、盐渍化的行政处罚权；
> （四）《中华人民共和国矿产资源法》关于未取得采矿许可证擅自采矿、超越批准的矿区范围采矿的行政处罚权；
> （五）《中华人民共和国河道管理条例》关于在河道管理范围内弃置、堆放阻碍行洪物体，种植阻碍行洪的林木或者高秆植物，修建围堤、阻水渠道、阻水道路的行政处罚权，关于在河道管理范围内采砂、取土、淘金、弃置砂石或者淤泥、爆破、钻探、挖筑鱼塘的行政处罚权，关于未经批准在河道滩地存放物料、修建厂房或者其他建筑设施以及开采地下资源或者进行考古发掘的行政处罚权；
> （六）《中华人民共和国内河交通安全管理条例》关于船舶、浮动设施未持有合格的检验证书、登记证书或者船舶未持有必要的航行资料，擅自航行或者作业的行政处罚权。

[第 6 条 · 湿地范围内的生活垃圾行政处罚权 · 查看 Lean 形式化](常德市西洞庭湖国际重要湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地范围内的生活垃圾行政处罚权。对生态环境法典规定的违反生活垃圾污染环境防治规定的行政处罚，湿地范围内由湿地保护管理机构行使 -/
def wetlandAgencyExercisesWastePenalty
    (withinDesignatedWetland ecologicalCodeWastePollutionPenalty : Bool) : Bool :=
  withinDesignatedWetland && ecologicalCodeWastePollutionPenalty

theorem wetlandAgency_exercisesWastePenalty :
    wetlandAgencyExercisesWastePenalty true true = true := by decide

example : wetlandAgencyExercisesWastePenalty false true = false := by decide
example : wetlandAgencyExercisesWastePenalty true false = false := by decide
```

</details>

> 第十一条　核心保护区、一般控制区禁止和允许的活动，按照《中华人民共和国自然保护区条例》有关规定执行。

[第 11 条 · 核心保护区与一般控制区活动规则的规范指向 · 查看 Lean 形式化](常德市西洞庭湖国际重要湿地保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区与一般控制区活动规则的规范指向。两类保护区的活动禁止和允许依《中华人民共和国自然保护区条例》有关规定执行。 -/
inductive Zone where
  | coreProtection | generalControl | other
deriving DecidableEq

inductive ActivityRuleSource where
  | nationalNatureReserveRegulation
deriving DecidableEq

def activityRuleSource (zone : Zone) : Option ActivityRuleSource :=
  match zone with
  | .coreProtection | .generalControl => some .nationalNatureReserveRegulation
  | .other => none

theorem coveredZonesReferToNationalRegulation (zone : Zone) :
    activityRuleSource zone = some .nationalNatureReserveRegulation ↔
      zone = .coreProtection ∨ zone = .generalControl := by
  cases zone <;> simp [activityRuleSource]

example : activityRuleSource .generalControl = some .nationalNatureReserveRegulation := by decide
example : activityRuleSource .other ≠ some .nationalNatureReserveRegulation := by decide
```

</details>

### [常德市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee)

索引公布日 2022-10-24，施行日 2022-11-01。

> 第八条　依据法律、法规规定可以在饮用水水源保护区和饮用水水源保护范围内建设的项目，自然资源规划部门在核准选址前，应当征求生态环境、水行政和林业部门的意见。

[第 8 条 · 准予建设项目的选址核准程序 · 查看 Lean 形式化](常德市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准予建设项目的选址核准程序。保护区或保护范围内依法可以建设的项目，由自然资源规划部门在选址核准前征求三个部门意见。 -/
def consultationRequired (lawful inZone inProtectedExtent : Bool) : Bool :=
  lawful && (inZone || inProtectedExtent)

def satisfiesConsultationRule (lawful inZone inProtectedExtent
    environmentBefore waterBefore forestryBefore : Bool) : Bool :=
  !consultationRequired lawful inZone inProtectedExtent ||
    (environmentBefore && waterBefore && forestryBefore)

theorem protectedZoneRequiresAllPriorConsultations
    (inProtectedExtent environmentBefore waterBefore forestryBefore : Bool) :
    satisfiesConsultationRule true true inProtectedExtent
      environmentBefore waterBefore forestryBefore =
      (environmentBefore && waterBefore && forestryBefore) := by
  rfl

example : satisfiesConsultationRule true false true true true true = true := by decide
example : satisfiesConsultationRule true false true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [常德市人民代表大会及其常务委员会制定地方性法规条例](原文/常德市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 4 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 20 条 · 条件与规范方向核对](条文补录14801.lean#L11) · [第 21 条 · 派员职责核对](条文补录2801.lean#L26) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [27](常德市人民代表大会及其常务委员会制定地方性法规条例.lean#L13) · [第 28 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 31 条 · 过半数](条文补录101.lean#L26) · [第 32 条 · 可选决策程序](条文补录3101.lean#L40) · [第 33 条 · 日数余量](条文补录001.lean#L14) · [第 34 条 · 日数余量](条文补录001.lean#L27) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 38 条 · 日数余量](条文补录001.lean#L42) · [第 39 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 40 条 · 编制文件](条文补录1601.lean#L12) · [第 41 条 · 条件许可行为](条文补录901.lean#L12) · [第 42 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 43 条 · 并列行为核对](条文补录2301.lean#L12) · [第 44 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 45 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [46](常德市人民代表大会及其常务委员会制定地方性法规条例.lean#L43) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 50 条 · 日数余量](条文补录001.lean#L55) · [第 51 条 · 何时开始施行](条文补录14201.lean#L14) |
| [常德市住宅小区物业服务监督若干规定](原文/常德市住宅小区物业服务监督若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a) | 12 | [第 1 条 · 加强工作](条文补录1701.lean#L12) · [第 2 条 · 列举情形之一](条文补录301.lean#L14) · [第 3 条 · 日数余量](条文补录001.lean#L70) · [第 4 条 · 条件义务](条文补录401.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L35) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L54) · [第 9 条 · 可选承办与办理环节](条文补录6501.lean#L10) · [10](常德市住宅小区物业服务监督若干规定.lean#L11) · [第 11 条 · 罚款区间](条文补录001.lean#L86) · [12](施行日期.lean#L1) |
| [常德市住宅小区电动车充电安全管理规定](原文/常德市住宅小区电动车充电安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc) | 5 | [第 1 条 · 村居委员会职责](条文补录701.lean#L14) · [第 2 条 · 条件禁止](条文补录401.lean#L67) · [第 3 条 · 条件义务](条文补录401.lean#L80) · [第 4 条 · 罚款区间](数值规则.lean#L11) · [5](常德市住宅小区电动车充电安全管理规定.lean#L11) |
| [常德市促进合成生物制造产业发展若干规定](原文/常德市促进合成生物制造产业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f) | 19 | [1](常德市促进合成生物制造产业发展若干规定.lean#L11) · [2](常德市促进合成生物制造产业发展若干规定.lean#L28) · [第 3 条 · 义务](行为规范001.lean#L12) · [4](常德市促进合成生物制造产业发展若干规定.lean#L42) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [7](常德市促进合成生物制造产业发展若干规定.lean#L61) · [8](常德市促进合成生物制造产业发展若干规定.lean#L78) · [9](常德市促进合成生物制造产业发展若干规定.lean#L98) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L24) · [第 13 条 · 支持事项](条文补录1501.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L28) · [15](常德市促进合成生物制造产业发展若干规定.lean#L113) · [16](常德市促进合成生物制造产业发展若干规定.lean#L128) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L13) · [19](常德市促进合成生物制造产业发展若干规定.lean#L144) |
| [常德市养犬管理条例](原文/常德市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](常德市养犬管理条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 日数余量](条文补录001.lean#L104) · [第 7 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 8 条 · 全部条件](条文补录001.lean#L118) · [第 9 条 · 日数余量](条文补录001.lean#L136) · [第 10 条 · 条件义务](条文补录401.lean#L93) · [第 11 条 · 禁止行为](条文补录001.lean#L152) · [12](常德市养犬管理条例.lean#L28) · [第 13 条 · 分项义务](条文补录301.lean#L32) · [第 14 条 · 立即办理](条文补录1201.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L26) · [第 16 条 · 罚款区间](条文补录001.lean#L170) · [第 17 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 18 条 · 罚款上限](条文补录101.lean#L41) · [第 19 条 · 罚款上限](条文补录101.lean#L58) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [21](常德市养犬管理条例.lean#L59) · [第 22 条 · 何时开始施行](条文补录001.lean#L183) |
| [常德市大气污染防治若干规定](原文/常德市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L84) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 6 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L88) · [第 8 条 · 期限余量](数值规则.lean#L66) · [第 9 条 · 义务](行为规范001.lean#L92) · [第 10 条 · 义务](行为规范001.lean#L96) · [第 11 条 · 制定编制主体](条文补录2201.lean#L12) · [12](常德市大气污染防治若干规定.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L100) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L104) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 主体许可行为](条文补录901.lean#L51) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 21 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 22 条 · 责任转致核对](条文补录3301.lean#L12) · [第 23 条 · 何时开始施行](条文补录14201.lean#L42) |
| [常德市平安建设网格化服务管理条例](原文/常德市平安建设网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 并列义务](条文补录401.lean#L145) · [第 3 条 · 条件义务](条文补录401.lean#L158) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [5](常德市平安建设网格化服务管理条例.lean#L11) · [第 6 条 · 并列义务](条文补录401.lean#L171) · [第 7 条 · 义务](行为规范001.lean#L111) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 10 条 · 何时开始施行](条文补录001.lean#L282) |
| [常德市文明行为促进条例](原文/常德市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](常德市文明行为促进条例.lean#L11) · [第 3 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 普遍义务](条文补录701.lean#L40) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 分项义务](条文补录301.lean#L98) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 及时办理](条文补录1201.lean#L52) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 16 条 · 明确事项核对](条文补录3001.lean#L38) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 任一情形](条文补录001.lean#L295) · [第 19 条 · 罚款区间](条文补录001.lean#L312) · [第 20 条 · 罚款上限](条文补录101.lean#L91) · [第 21 条 · 罚款区间](数值规则.lean#L81) · [第 22 条 · 责任转致核对](条文补录3301.lean#L26) · [第 23 条 · 条件许可行为](条文补录901.lean#L64) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 25 条 · 何时开始施行](条文补录001.lean#L325) |
| [常德市生活垃圾管理条例](原文/常德市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 主体许可行为](条文补录901.lean#L77) · [第 5 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 6 条 · 分项义务](条文补录301.lean#L136) · [第 7 条 · 分项义务](条文补录301.lean#L158) · [第 8 条 · 村居委员会职责](条文补录701.lean#L53) · [第 9 条 · 义务](行为规范001.lean#L118) · [第 10 条 · 县级以上职责](条文补录701.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L122) · [第 12 条 · 义务](行为规范001.lean#L126) · [第 13 条 · 加强工作](条文补录1701.lean#L38) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [16](常德市生活垃圾管理条例.lean#L11) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 19 条 · 并列三项任务](条文补录1101.lean#L39) · [第 20 条 · 层级履行核对](条文补录4701.lean#L13) · [第 21 条 · 分项义务](条文补录301.lean#L178) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L90) · [第 24 条 · 并列义务](条文补录401.lean#L184) · [第 25 条 · 义务](行为规范001.lean#L130) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 28 条 · 义务](行为规范001.lean#L138) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 30 条 · 罚款区间](条文补录001.lean#L338) · [第 31 条 · 罚款区间](数值规则.lean#L94) · [32](常德市生活垃圾管理条例.lean#L42) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 35 条 · 何时开始施行](条文补录14401.lean#L14) |
| [常德市西洞庭湖国际重要湿地保护条例](原文/常德市西洞庭湖国际重要湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f) | 23 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L145) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 5 条 · 分项义务](条文补录301.lean#L199) · [6](常德市西洞庭湖国际重要湿地保护条例.lean#L11) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L149) · [11](常德市西洞庭湖国际重要湿地保护条例.lean#L42) · [第 12 条 · 义务](行为规范001.lean#L153) · [第 13 条 · 义务](行为规范001.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L161) · [第 15 条 · 义务](行为规范001.lean#L165) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L169) · [第 18 条 · 义务](行为规范001.lean#L173) · [第 19 条 · 任一情形](条文补录001.lean#L351) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 21 条 · 责任转致核对](条文补录3301.lean#L40) · [第 22 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 23 条 · 何时开始施行](条文补录14401.lean#L28) |
| [常德市饮用水水源保护条例](原文/常德市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 禁止行为](条文补录001.lean#L369) · [第 6 条 · 禁止行为](条文补录001.lean#L385) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L26) · [8](常德市饮用水水源保护条例.lean#L11) · [第 9 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 罚款区间](数值规则.lean#L107) · [第 12 条 · 何时开始施行](条文补录14201.lean#L56) |
| [常德市农村村民住房建设管理条例](原文/常德市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 工作日数余量](条文补录001.lean#L196) · [第 10 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L106) · [第 12 条 · 义务](行为规范001.lean#L46) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 任一情形](条文补录001.lean#L210) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 期限余量](数值规则.lean#L40) · [第 19 条 · 条件义务](条文补录401.lean#L119) · [第 20 条 · 数量上限](条文补录101.lean#L69) · [第 21 条 · 义务](行为规范001.lean#L50) · [第 22 条 · 工作日数余量](条文补录001.lean#L228) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 支持事项](条文补录1501.lean#L54) · [第 25 条 · 义务](行为规范001.lean#L58) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 28 条 · 条件义务](条文补录401.lean#L132) · [第 29 条 · 义务](行为规范001.lean#L62) · [第 30 条 · 分句条件义务](条文补录601.lean#L27) · [第 31 条 · 列举情形之一](条文补录301.lean#L52) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 34 条 · 分句条件义务](条文补录601.lean#L40) · [第 35 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 37 条 · 何时开始施行](条文补录001.lean#L242) |
| [常德市城市河湖环境保护条例](原文/常德市城市河湖环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 数量下限](条文补录101.lean#L80) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 分项禁止](条文补录301.lean#L72) · [第 14 条 · 及时办理](条文补录1201.lean#L26) · [第 15 条 · 鼓励事项](条文补录1501.lean#L68) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 规划方案核对](条文补录1401.lean#L39) · [第 20 条 · 明确事项核对](条文补录3001.lean#L25) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L73) · [第 23 条 · 义务](行为规范001.lean#L77) · [第 24 条 · 及时办理](条文补录1201.lean#L39) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 27 条 · 罚款区间](条文补录001.lean#L255) · [第 28 条 · 罚款区间](条文补录001.lean#L268) · [第 29 条 · 责令事项核对](条文补录2601.lean#L12) · [第 30 条 · 罚款区间](数值规则.lean#L53) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L28) |
