# 湛江市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 532 / 532 个可计条号，其中 520 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [湛江市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f)

索引公布日 2022-04-02，施行日 2022-05-01。

> 第五条　加快融入粤港澳大湾区、深圳中国特色社会主义先行示范区和海南自由贸易港的建设，深入推进都市圈城市共赢发展，支持湛江综合保税区建设，推动建立统一的市场准入和监管规则，构建要素自由流动的统一开放市场，促进湛江全方位开放发展。

[第 5 条 · 开放市场建设目标 · 查看 Lean 形式化](湛江市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开放市场建设目标。推动统一的市场准入规则、监管规则和要素自由流动。 -/
def openMarket (unifiedAccess unifiedSupervision freeFactorMovement : Bool) : Bool :=
  unifiedAccess && unifiedSupervision && freeFactorMovement

theorem openMarket_requires_freeFactorMovement (unifiedAccess unifiedSupervision freeFactorMovement : Bool)
    (h : openMarket unifiedAccess unifiedSupervision freeFactorMovement = true) : freeFactorMovement = true := by
  cases freeFactorMovement <;> simp_all [openMarket]

example : openMarket true true true = true := by decide
example : openMarket true true false = false := by decide
```

</details>

> 第十八条　税务部门应当持续优化税务服务，推动相关税费合并申报及缴纳，精简办税资料和流程，压缩办税时限；拓宽办税渠道，推广使用电子发票，逐步实现全程网上办税；为纳税人、缴费人提供税费信息和政策网上查询、咨询服务，提高税务服务便利化。

[第 18 条 · 税务服务优化 · 查看 Lean 形式化](湛江市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 税务服务优化。税务部门推进合并申报与缴纳、精简资料流程、缩时、网上办理及网上查询咨询。 -/
def taxService (combinedFiling combinedPayment simplerMaterials simplerWorkflow shorterTiming broaderChannels eInvoices onlineProcessingProgress onlineQueries onlineConsultations : Bool) : Bool :=
  combinedFiling && combinedPayment && simplerMaterials && simplerWorkflow && shorterTiming && broaderChannels && eInvoices && onlineProcessingProgress && onlineQueries && onlineConsultations

theorem taxService_requires_onlineConsultations (combinedFiling combinedPayment simplerMaterials simplerWorkflow shorterTiming broaderChannels eInvoices onlineProcessingProgress onlineQueries onlineConsultations : Bool)
    (h : taxService combinedFiling combinedPayment simplerMaterials simplerWorkflow shorterTiming broaderChannels eInvoices onlineProcessingProgress onlineQueries onlineConsultations = true) : onlineConsultations = true := by
  cases onlineConsultations <;> simp_all [taxService]

example : taxService true true true true true true true true true true = true := by decide
example : taxService true true true true true true true true true false = false := by decide
```

</details>

> 第三十四条　市、县（市、区）人民政府及其有关部门应当培育数字经济新产业、新业态和新模式，支持构建农业、工业、交通、教育、卫生、文化旅游、安防、基层社会治理、公共资源交易、城市管理等领域规范化数据开发利用场景，引导数字经济和实体经济深度融合，构建数字经济生态系统。
> 鼓励企业建设各类工业互联网平台和供应链数字化平台，加强与产业供应链上下游的协同合作。
> 推进新技术、新产品应用场景的开放与建设。全部或者部分使用财政性资金的建设项目，具备条件的，应当开放应用场景。

[第 34 条 · 应用场景开放 · 查看 Lean 形式化](湛江市优化营商环境条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应用场景开放。全部或部分使用财政性资金的建设项目具备条件时，应当开放应用场景。 -/
def scenarioOpening (fullyPubliclyFunded partlyPubliclyFunded eligible : Bool) : Bool :=
  (fullyPubliclyFunded || partlyPubliclyFunded) && eligible

theorem scenarioOpening_requires_readiness (fullyPubliclyFunded partlyPubliclyFunded eligible : Bool)
    (h : scenarioOpening fullyPubliclyFunded partlyPubliclyFunded eligible = true) : eligible = true := by
  cases eligible <;> simp_all [scenarioOpening]

example : scenarioOpening false true true = true := by decide
example : scenarioOpening true false false = false := by decide
```

</details>

> 第五十一条　行政执法部门、人民法院、人民检察院、公安机关应当依法保障市场主体人身安全和财产安全，惩治侵害市场主体人身安全、财产安全的违法行为；办理涉及市场主体及其主管人员的案件时应当依法审慎适用查封、扣押、冻结以及限制人身自由等强制措施，尽可能减少对市场主体正常生产经营活动的影响。

[第 51 条 · 办案措施适用 · 查看 Lean 形式化](湛江市优化营商环境条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办案措施适用。办理所涉案件时依法审慎适用强制措施，并尽可能减少对正常生产经营的影响。 -/
def caseHandling (lawfulMeasures cautiousMeasures minimizedDisruption : Bool) : Bool :=
  lawfulMeasures && cautiousMeasures && minimizedDisruption

theorem caseHandling_requires_minimizedDisruption (lawfulMeasures cautiousMeasures minimizedDisruption : Bool)
    (h : caseHandling lawfulMeasures cautiousMeasures minimizedDisruption = true) : minimizedDisruption = true := by
  cases minimizedDisruption <;> simp_all [caseHandling]

example : caseHandling true true true = true := by decide
example : caseHandling true true false = false := by decide
```

</details>

> 第五十八条　公用企事业单位和行业商会协会破坏营商环境的，除依照有关法律、法规规定承担相应责任外，有关主管部门应当依法将其违法情况纳入本市公共信用信息管理系统。

[第 58 条 · 违法情况纳入公共信用系统 · 查看 Lean 形式化](湛江市优化营商环境条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法情况纳入公共信用系统。公用企事业单位或行业商会协会破坏营商环境时，有关主管部门应依法纳入信用系统。 -/
def creditEntry (utilityOrganization tradeAssociation businessEnvironmentViolation : Bool) : Bool :=
  (utilityOrganization || tradeAssociation) && businessEnvironmentViolation

theorem creditEntry_requires_violation (utilityOrganization tradeAssociation businessEnvironmentViolation : Bool)
    (h : creditEntry utilityOrganization tradeAssociation businessEnvironmentViolation = true) : businessEnvironmentViolation = true := by
  cases businessEnvironmentViolation <;> simp_all [creditEntry]

example : creditEntry false true true = true := by decide
example : creditEntry true false false = false := by decide
```

</details>

### [湛江市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a)

按索引 2024-10-09 公布版本，2024-10-09 施行。

> 第二十条　立法规划和立法计划由市人民代表大会常务委员会主任会议（以下简称主任会议）通过。

[第 20 条 · 立法规划及立法计划 · 查看 Lean 形式化](湛江市制定地方性法规条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规划及立法计划。两者均由市人大常委会主任会议通过。 -/
inductive LegislativeAgenda where
  | program
  | plan

inductive AgendaReviewBody where
  | municipalStandingCommitteeDirectors
  | other
  deriving DecidableEq

def approvesAgenda (item : LegislativeAgenda)
    (approval : LegislativeAgenda → Option AgendaReviewBody) : Bool :=
  decide (approval item = some .municipalStandingCommitteeDirectors)

theorem directorsApproveBoth (approval : LegislativeAgenda → Option AgendaReviewBody) :
    (approvesAgenda .program approval && approvesAgenda .plan approval) = true ↔
      approval .program = some .municipalStandingCommitteeDirectors ∧
      approval .plan = some .municipalStandingCommitteeDirectors := by
  simp [approvesAgenda]

example : approvesAgenda .plan (fun _ => some .municipalStandingCommitteeDirectors) = true := by decide
example : approvesAgenda .program (fun | .program => some .other | .plan => some .municipalStandingCommitteeDirectors) = false := by decide
example : approvesAgenda .plan (fun _ => none) = false := by decide
```

</details>

> 第五十条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议报告或者常务委员会有关工作机构的初步审查报告；常务委员会分组会议就法规草案的必要性、可行性、合法性、法规案主要问题等进行初步审议。

[第 50 条 · 地方性法规案的常委会第一次审议 · 查看 Lean 形式化](湛江市制定地方性法规条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案的常委会第一次审议。全体会议听取提案说明，并听取专门委员会审议报告或常委会工作机构初步审查报告。分组会议初审必要性、可行性、合法性和主要问题等。 -/
def firstReading
    (sponsorExplanation committeeReport staffReport reviewNecessity reviewFeasibility
      reviewLegality reviewMainIssues : Bool) : Bool :=
  sponsorExplanation && (committeeReport || staffReport) &&
    reviewNecessity && reviewFeasibility && reviewLegality && reviewMainIssues

theorem eitherReportWithRequiredReview (committeeReport staffReport : Bool) :
    firstReading true committeeReport staffReport true true true true =
      (committeeReport || staffReport) := by
  cases committeeReport <;> cases staffReport <;> decide

example : firstReading true false true true true true true = true := by decide
example : firstReading true true false true true false true = false := by decide
```

</details>

> 第六十二条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 62 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](湛江市制定地方性法规条例.lean#L13)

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

> 第七十七条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释说明，由分组会议对法规解释草案进行审议。

[第 77 条 · 列入常委会会议议程的地方性法规解释案 · 查看 Lean 形式化](湛江市制定地方性法规条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入常委会会议议程的地方性法规解释案。常委会法制工作机构在会议上作说明，分组会议审议解释草案。 -/
def meetsInterpretationProcedure
    (onAgenda legalAffairsExplanation groupDeliberation : Bool) : Bool :=
  !onAgenda || (legalAffairsExplanation && groupDeliberation)

theorem scheduledInterpretationRequiresBoth
    (legalAffairsExplanation groupDeliberation : Bool) :
    meetsInterpretationProcedure true legalAffairsExplanation groupDeliberation =
      (legalAffairsExplanation && groupDeliberation) := by
  cases legalAffairsExplanation <;> cases groupDeliberation <;> decide

example : meetsInterpretationProcedure true true true = true := by decide
example : meetsInterpretationProcedure true true false = false := by decide
```

</details>

### [湛江市城区市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62)

索引公布日 2021-12-08，施行日 2021-12-08。

> 第三条　市容和环境卫生管理工作实行统一领导、分区负责、专业服务、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](湛江市城区市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。统一领导、分区负责、专业服务、公众参与和社会监督同时具备。 -/
def article3Applies (unified divided professional participation oversight : Bool) : Bool :=
  unified && divided && professional && participation && oversight

theorem a3_managementPrinciples (unified divided professional participation oversight : Bool) (h_unified : unified = true) (h_divided : divided = true) (h_professional : professional = true) (h_participation : participation = true) (h_oversight : oversight = true) :
    article3Applies unified divided professional participation oversight = true := by
  simp [article3Applies, h_unified, h_divided, h_professional, h_participation, h_oversight]

example : article3Applies true true true true true = true := by decide
example : article3Applies true true true true false = false := by decide
```

</details>

> 第二十四条　霓虹灯、标语、招牌、电子显示牌、灯箱、广告栏等户外广告设施，应当按照规定设置，符合城市容貌标准。
> 设置单位或者个人应当对户外广告设施进行日常维护保养，加强安全检查，对图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损等影响市容市貌及存在安全隐患的，应当及时维修或者更换。

[第 24 条 · 广告设施的维修或更换 · 查看 Lean 形式化](湛江市城区市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广告设施的维修或更换。设施缺陷影响市容或构成安全隐患时，设置者须及时维修或更换。 -/
def article24Applies (defect affectsAppearance hazard : Bool) : Bool :=
  defect && (affectsAppearance || hazard)

theorem a24_repairDuty (defect affectsAppearance hazard : Bool) (h_defect : defect = true) (h_affectsAppearance : affectsAppearance = true) :
    article24Applies defect affectsAppearance hazard = true := by
  simp [article24Applies, h_defect, h_affectsAppearance]

example : article24Applies true true false = true := by decide
example : article24Applies true false false = false := by decide
```

</details>

> 第三十八条　收集、运输生活垃圾的单位和个人不得混合收运已分类的生活垃圾，应当合理安排时间、地点、方式，做到日产日清，降低对道路交通和市民休息的影响，减少对环境的二次污染。

[第 38 条 · 分类收集运输 · 查看 Lean 形式化](湛江市城区市容和环境卫生管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类收集运输。已分类的生活垃圾不得混合收运。 -/
def article38Applies (sorted mixedTransport : Bool) : Bool :=
  sorted && mixedTransport

theorem a38_mixedTransportProhibited (sorted mixedTransport : Bool) (h_sorted : sorted = true) (h_mixedTransport : mixedTransport = true) :
    article38Applies sorted mixedTransport = true := by
  simp [article38Applies, h_sorted, h_mixedTransport]

example : article38Applies true true = true := by decide
example : article38Applies false true = false := by decide
```

</details>

### [湛江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第六条　公民应当热爱祖国，弘扬中华民族传统美德，不违背公序良俗，并遵守下列文明行为规范：
> （一）弘扬家庭美德，家庭成员互相关爱、互相扶持，履行赡养、抚养、扶养义务；
> （二）尊老爱幼，关爱残疾人；
> （三）邻里之间互相尊重，守望相助，和睦相处；
> （四）遵守市民公约、居民公约、村规民约，树立文明新风；
> （五）维护网络安全，遵守网络秩序，不编造、发布、传播虚假信息或者违法信息，自觉抵制网络谣言、色情、暴力等有害信息；
> （六）遵守道路交通秩序，安全文明出行；
> （七）遵守劳动纪律和工作制度，恪守职业道德；
> （八）拥军优属，尊敬道德模范；
> （九）尊师重教，关爱学生；
> （十）文明就医，尊重和理解医护人员，遵守医疗机构管理制度，通过合法途径解决医疗纠纷；
> （十一）遵守公共秩序，注重公共礼仪，维护公共卫生，爱护公共设施；
> （十二）强化公共卫生安全意识，遵守有关疫情防控的法律法规，患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况；
> （十三）植树造林，保护森林；
> （十四）遵守旅游文明行为规范，尊重当地风俗习惯、文化传统和宗教信仰；
> （十五）爱护文物古迹，传承和弘扬优秀传统文化；
> （十六）尊崇英雄烈士，保护烈士陵园、烈士故居等革命遗址，弘扬革命精神，赓续红色血脉；
> （十七）爱护野生动物，保护珊瑚礁、红树林等自然资源，维护生物多样性；
> （十八）遇到突发事件时，服从指挥，配合应急处置，有序疏散；
> （十九）进行装修装饰作业、文化娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理等有关规定；
> （二十）依法分类投放生活垃圾，按规定处理体积较大的废弃物品；
> （二十一）文明饲养宠物，避免干扰他人正常生活；依法为所养宠物接种疫苗；携带犬只或者其他具有攻击性、恐吓性的宠物外出，由成年人用牵引带牵领或者装入笼内，主动避让行人，即时清理动物粪便等排泄物；
> （二十二）法律、法规确定的其他文明行为规范。

[第 6 条 · 垃圾投放文明行为 · 查看 Lean 形式化](湛江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾投放文明行为。生活垃圾依法分类投放，大件废弃物依规处理。 -/
def wasteConduct (sortedLawfully bulkyWasteHandledByRules : Bool) : Bool :=
  sortedLawfully && bulkyWasteHandledByRules

theorem wasteConduct_requires_bulkyWasteHandledByRules (sortedLawfully bulkyWasteHandledByRules : Bool)
    (h : wasteConduct sortedLawfully bulkyWasteHandledByRules = true) : bulkyWasteHandledByRules = true := by
  cases bulkyWasteHandledByRules <;> simp_all [wasteConduct]

example : wasteConduct true true = true := by decide
example : wasteConduct true false = false := by decide
```

</details>

> 第七条　提倡下列文明行为：
> （一）着装整洁得体，言行文明有礼；
> （二）文明用餐，适量点餐，节俭就餐，践行"光盘行动"，拒绝餐饮浪费，聚餐使用公筷公勺，讲究公共卫生；
> （三）低碳、环保、绿色生活，自觉节约水、电、油、气等资源，主动选用绿色、节能产品，使用可降解制品，循环利用水资源；
> （四）倡导绿色出行，优先选择步行或者公交车、共享交通工具等公共交通方式；
> （五）移风易俗，文明节庆，婚丧嫁娶、年例等活动不大操大办、不铺张浪费，文明祭扫、厚养薄葬，实行节地生态安葬；
> （六）保护乡村自然风貌，保持房前屋后卫生整洁，优化人居环境；
> （七）行人遇机动车礼让时安全、快速通过；
> （八）等候服务依次排队，有序礼让；
> （九）文明乘坐公共交通工具，主动为老、弱、病、残、孕和怀抱婴儿的乘客让座；
> （十）在室内公共场所、公共交通工具收看、收听视听资料时，佩戴耳机；
> （十一）在非禁止吸烟场所内吸烟时注意避开他人；
> （十二）其他有益于自然、社会、家庭和谐发展的行为。

[第 7 条 · 公共场所耳机倡导 · 查看 Lean 形式化](湛江市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所耳机倡导。在室内公共场所或者公共交通工具上收看收听视听资料时，提倡佩戴耳机。 -/
def headphoneAdvice (indoorPublicPlace publicTransport playingMedia : Bool) : Bool :=
  (indoorPublicPlace || publicTransport) && playingMedia

theorem headphoneAdvice_requires_media (indoorPublicPlace publicTransport playingMedia : Bool)
    (h : headphoneAdvice indoorPublicPlace publicTransport playingMedia = true) : playingMedia = true := by
  cases playingMedia <;> simp_all [headphoneAdvice]

example : headphoneAdvice false true true = true := by decide
example : headphoneAdvice true false false = false := by decide
```

</details>

> 第八条　鼓励下列文明行为：
> （一）采取适当的、与自身能力相适应的方式实施见义勇为；
> （二）紧急救助；
> （三）无偿献血和依法捐献人体细胞、人体组织、人体器官、遗体；
> （四）扶老、救孤、助残、济困、赈灾、优抚、助学、医疗救助和关爱特殊群体等慈善公益活动；
> （五）参与社区服务、赛会服务、文化教育、社会治理、生态环境保护等志愿服务活动；
> （六）其他有益于社会文明和进步的行为。

[第 8 条 · 鼓励志愿服务和公益活动 · 查看 Lean 形式化](湛江市文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励志愿服务和公益活动。鼓励参与社区等志愿服务及所列慈善公益活动。 -/
def civicEncouragement (listedVolunteerService listedCharity : Bool) : Bool :=
  listedVolunteerService || listedCharity

theorem civicEncouragement_identifies_category (listedVolunteerService listedCharity : Bool)
    (h : civicEncouragement listedVolunteerService listedCharity = true) : listedVolunteerService = true ∨ listedCharity = true := by
  unfold civicEncouragement at h
  cases listedCharity <;> simp_all

example : civicEncouragement false true = true := by decide
example : civicEncouragement false false = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府及相关部门应当科学规划、合理布局，逐步完善下列公共设施的建设和管理：
> （一）公共交通场站、航道、道路、桥梁、交通标志标线、交通信号灯、电子监控等交通设施；
> （二）非机动车道、人行横道、过街天桥、绿化照明、停车泊位、充电桩、紧急避难场所、市政消火栓等市政设施；
> （三）盲道、无障碍坡道、电梯等设施以及公共聚集场所的急救设施；
> （四）公园、广场、社区、居民区等场所的休闲健身娱乐设施；
> （五）公共厕所、垃圾分类投放箱，垃圾分类存放清运、雨污分流和污水收集处理系统等环卫设施；
> （六）图书馆、博物馆、文化馆、美术馆、体育馆、影剧院、阅报栏等公共文化设施；
> （七）居住小区、街道、楼宇、门牌等地名标识设施；
> （八）社会主义核心价值观主题景观、文明行为引导标识和公益广告宣传设施；
> （九）其他与文明行为促进工作相关的设施。
> 机场、车站、码头、高速公路服务区、政务大厅、医疗机构、大型商场、旅游景区、公园等公共场所的经营管理者，应当按照有关规定设置无障碍通道及"一米线"等文明引导标识；合理规划母婴室、第三卫生间以及卫生间男女厕位比例；配备公共饮水设备、爱心座椅、轮椅、自动体外除颤仪、急救药品等物品。

[第 10 条 · 公共场所经营管理职责 · 查看 Lean 形式化](湛江市文明行为促进条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所经营管理职责。相关经营管理者依规设无障碍通道和文明引导标识，并合理规划母婴室、第三卫生间和厕位比例。 -/
def publicPlacePlanning (accessiblePassages guidanceSigns nurseryPlanning accessibleFamilyToilet toiletRatioPlanned : Bool) : Bool :=
  accessiblePassages && guidanceSigns && nurseryPlanning && accessibleFamilyToilet && toiletRatioPlanned

theorem publicPlacePlanning_requires_toiletRatioPlanned (accessiblePassages guidanceSigns nurseryPlanning accessibleFamilyToilet toiletRatioPlanned : Bool)
    (h : publicPlacePlanning accessiblePassages guidanceSigns nurseryPlanning accessibleFamilyToilet toiletRatioPlanned = true) : toiletRatioPlanned = true := by
  cases toiletRatioPlanned <;> simp_all [publicPlacePlanning]

example : publicPlacePlanning true true true true true = true := by decide
example : publicPlacePlanning true false true true true = false := by decide
```

</details>

> 第十五条　本市对突出的不文明行为实行重点治理清单制度。市精神文明建设委员会办事机构应当根据本市文明行为促进工作的现状和目标，组织制定不文明行为重点治理清单并定期调整重点治理清单内容。清单的制定和调整应当经过征求公众意见等程序，报市精神文明建设委员会批准后向社会公布。
> 可以将下列行为列入不文明行为重点治理清单：
> （一）行人闯红灯，跨越、倚坐道路隔离设施；
> （二）非机动车闯红灯、逆向行驶，不按规定车道通行；
> （三）驾驶机动车拨打接听手持电话、观看电视等妨碍安全驾驶的行为，违规鸣喇叭、使用灯光；
> （四）向车外抛洒物品；
> （五）车辆或者其他物品占用、堵塞、封闭疏散通道、安全出口、消防通道、无障碍通道；
> （六）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车，或者为电动自行车、电动摩托车及其电池充电；携带电动自行车、电动摩托车及其电池进入电梯轿厢；
> （七）从建筑物、构筑物内向外抛掷物品；
> （八）违法搭建建筑物、构筑物，在城市市区内违规饲养家禽家畜；
> （九）在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品等；
> （十）在禁止吸烟场所吸烟；
> （十一）在公共场所随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物；
> （十二）在禁止露天焚烧的区域焚烧秸秆、落叶、杂草、垃圾等产生烟尘污染的物质；
> （十三）在禁止燃放烟花爆竹的区域、场所和时段燃放烟花爆竹；
> （十四）非法猎捕、交易、运输和食用野生动物。
> 市、县（市、区）人民政府应当对列入重点治理清单的不文明行为建立健全综合整治工作机制和协调联动机制，组织有关部门开展重点监管、联合检查、联合执法，并定期向社会公开检查和治理情况。

[第 15 条 · 重点治理清单公布程序 · 查看 Lean 形式化](湛江市文明行为促进条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点治理清单公布程序。制定和调整重点治理清单须征求公众意见等，报市精神文明建设委员会批准后公布。 -/
def priorityListPublication (publicConsultation relevantProcedures committeeApproved publishedAfterApproval : Bool) : Bool :=
  publicConsultation && relevantProcedures && committeeApproved && publishedAfterApproval

theorem priorityListPublication_requires_publishedAfterApproval (publicConsultation relevantProcedures committeeApproved publishedAfterApproval : Bool)
    (h : priorityListPublication publicConsultation relevantProcedures committeeApproved publishedAfterApproval = true) : publishedAfterApproval = true := by
  cases publishedAfterApproval <;> simp_all [priorityListPublication]

example : priorityListPublication true true true true = true := by decide
example : priorityListPublication true true false true = false := by decide
```

</details>

### [湛江市湖光岩景区保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0)

索引公布日 2019-03-28，施行日 2019-03-28。

> 第十二条　根据湖光岩景区总体规划，按照资源价值等级大小以及保护利用程度，湖光岩景区划分为一级保护区、二级保护区、三级保护区。

[第 12 条 · 景区保护分级 · 查看 Lean 形式化](湛江市湖光岩景区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区保护分级。依总体规划设一级、二级和三级保护区。 -/
inductive Article12ProtectionLevel where
  | first | second | third
  deriving DecidableEq

theorem a12_firstAndThirdDistinct :
    Article12ProtectionLevel.first ≠ Article12ProtectionLevel.third := by decide

example : Article12ProtectionLevel.first = Article12ProtectionLevel.first := by decide
example : Article12ProtectionLevel.second ≠ Article12ProtectionLevel.third := by decide
```

</details>

> 第十五条　三级保护区是除一级、二级保护区以外的区域，是湖光岩景区重要的环境背景区。
> 三级保护区内禁止下列行为：
> （一）开山、采石、开矿;
> （二）开荒、围垦；
> （三）新建、维修加固坟墓和立碑；
> （四）在景物或者设施上刻划、涂污；\
> （五）乱扔垃圾；\
> （六）捕捉、伤害野生动物；
> （七）其他破坏、影响生态和景观的活动。

[第 15 条 · 三级保护区禁止乱扔垃圾 · 查看 Lean 形式化](湛江市湖光岩景区保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三级保护区禁止乱扔垃圾。三级保护区内乱扔垃圾属于禁止行为。 -/
def article15Applies (thirdZone littering : Bool) : Bool :=
  thirdZone && littering

theorem a15_litteringProhibited (thirdZone littering : Bool) (h_thirdZone : thirdZone = true) (h_littering : littering = true) :
    article15Applies thirdZone littering = true := by
  simp [article15Applies, h_thirdZone, h_littering]

example : article15Applies true true = true := by decide
example : article15Applies false true = false := by decide
```

</details>

> 第十七条　在湖光岩景区内从事本条例禁止范围以外的建设活动，应当经景区管理机构审核后，依照有关法律、法规的规定办理审批手续。

[第 17 条 · 非禁止建设的审批程序 · 查看 Lean 形式化](湛江市湖光岩景区保护管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非禁止建设的审批程序。景区内非禁止建设活动须经管理机构审核并依法办结审批。 -/
def article17Applies (reviewed legallyApproved : Bool) : Bool :=
  reviewed && legallyApproved

theorem a17_constructionApproval (reviewed legallyApproved : Bool) (h_reviewed : reviewed = true) (h_legallyApproved : legallyApproved = true) :
    article17Applies reviewed legallyApproved = true := by
  simp [article17Applies, h_reviewed, h_legallyApproved]

example : article17Applies true true = true := by decide
example : article17Applies false true = false := by decide
```

</details>

> 第四十三条　本条例规定由有关行政主管部门实施的行政处罚，有关行政主管部门可以依法委托景区管理机构实施。

[第 43 条 · 行政处罚委托 · 查看 Lean 形式化](湛江市湖光岩景区保护管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚委托。由行政主管部门实施的行政处罚可以依法委托景区管理机构实施。 -/
def article43Applies (assignedToAdministration delegatedLawfully toScenicAuthority : Bool) : Bool :=
  assignedToAdministration && delegatedLawfully && toScenicAuthority

theorem a43_penaltyDelegation (assignedToAdministration delegatedLawfully toScenicAuthority : Bool) (h_assignedToAdministration : assignedToAdministration = true) (h_delegatedLawfully : delegatedLawfully = true) (h_toScenicAuthority : toScenicAuthority = true) :
    article43Applies assignedToAdministration delegatedLawfully toScenicAuthority = true := by
  simp [article43Applies, h_assignedToAdministration, h_delegatedLawfully, h_toScenicAuthority]

example : article43Applies true true true = true := by decide
example : article43Applies true false true = false := by decide
```

</details>

### [湛江市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第十六条　从事生活垃圾分类收集、分类运输的单位应当执行相关技术规范和操作规程，并遵守下列规定：
> （一）按照相关主管部门规定的时间、地点以及相关要求，实施分类收集、分类运输作业，完成作业后及时将垃圾收集容器复位并清理作业场地；
> （二）配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得丢弃、遗撒垃圾以及滴漏污水；
> （三）生活垃圾运输线路应当避开饮用水水源一级保护区；
> （四）需经转运站转运的生活垃圾密闭存放；
> （五）不得混合收集、运输已分类的生活垃圾，不得将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾；
> （六）不得擅自跨省、跨地级以上市转移生活垃圾；
> （七）建立管理台账，设置运输车辆定位系统，如实记录生活垃圾来源、类别、数量、去向等，并定期向城市管理和综合执法部门报告。

[第 16 条 · 分类收运管理台账与报告 · 查看 Lean 形式化](湛江市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类收运管理台账与报告。分类收运单位应建立台账、如实记录来源类别数量去向并定期向主管部门报告。 -/
def article16Applies (ledger sourceAccurate categoryAccurate quantityAccurate destinationAccurate reportsPeriodically : Bool) : Bool :=
  ledger && sourceAccurate && categoryAccurate && quantityAccurate && destinationAccurate && reportsPeriodically

theorem a16_collectionRecords (ledger sourceAccurate categoryAccurate quantityAccurate destinationAccurate reportsPeriodically : Bool) (h_ledger : ledger = true) (h_sourceAccurate : sourceAccurate = true) (h_categoryAccurate : categoryAccurate = true) (h_quantityAccurate : quantityAccurate = true) (h_destinationAccurate : destinationAccurate = true) (h_reportsPeriodically : reportsPeriodically = true) :
    article16Applies ledger sourceAccurate categoryAccurate quantityAccurate destinationAccurate reportsPeriodically = true := by
  simp [article16Applies, h_ledger, h_sourceAccurate, h_categoryAccurate, h_quantityAccurate, h_destinationAccurate, h_reportsPeriodically]

example : article16Applies true true true true true true = true := by decide
example : article16Applies true true true true false true = false := by decide
```

</details>

> 第十七条　生活垃圾应当按照下列规定分类处理：
> （一）可回收物交由资源化利用企业进行回收利用；
> （二）有害垃圾中属于危险废物的交由具有相应处理资质的单位按照国家危险废物管理等有关规定进行无害化处理；
> （三）厨余垃圾交由厨余垃圾处理单位集中或者就地就近采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理；
> （四）其他垃圾交由符合规定的生活垃圾终端处理单位采用焚烧发电、卫生填埋等方式进行无害化处理。
> 体积较大的废弃物品应当先拆分，再按照前款要求处理。

[第 17 条 · 可回收物交接与大件拆分 · 查看 Lean 形式化](湛江市生活垃圾分类管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可回收物交接与大件拆分。可回收物交资源化利用企业回收利用。体积较大的废弃物须先拆分。 -/
def a17RecyclableHandoff (large splitBefore deliveredToRecycler : Bool) : Bool :=
  deliveredToRecycler && (!large || splitBefore)

theorem a17_largeRecyclable (splitBefore deliveredToRecycler : Bool)
    (hsplit : splitBefore = true) (hdelivery : deliveredToRecycler = true) :
    a17RecyclableHandoff true splitBefore deliveredToRecycler = true := by
  simp [a17RecyclableHandoff, hsplit, hdelivery]

example : a17RecyclableHandoff false false true = true := by decide
example : a17RecyclableHandoff true false true = false := by decide
```

</details>

> 第十八条　生活垃圾处理单位作业应当严格按照工程技术规范、操作规程、污染控制标准进行，并遵守下列规定：
> （一）按照规定配置处理设施以及管理、操作人员；
> （二）保持生活垃圾处理设施、设备正常运行，对接收的生活垃圾及时进行处理，防止或者减少对周边环境造成污染；
> （三）按照技术标准分类接收、处理生活垃圾，不得将已分类的生活垃圾混合处理；
> （四）对生活垃圾处理过程中产生的废水、废气、废渣、噪声、土壤采取污染防治措施，造成周边环境污染的，按照规定进行修复；
> （五）建立管理台账，定期向市、县（市、区）城市管理和综合执法部门报送接收、处理生活垃圾的来源、数量、类别等信息；
> （六）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
> （七）国家和省有关生活垃圾处理的其他规定。
> 鼓励生活垃圾处理单位投保环境污染责任保险。

[第 18 条 · 处理台账与定期报送 · 查看 Lean 形式化](湛江市生活垃圾分类管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理台账与定期报送。处理单位建立台账，并定期报送生活垃圾来源、数量及类别。 -/
def article18Applies (ledger reportedSource reportedQuantity reportedCategory periodic : Bool) : Bool :=
  ledger && reportedSource && reportedQuantity && reportedCategory && periodic

theorem a18_processingReports (ledger reportedSource reportedQuantity reportedCategory periodic : Bool) (h_ledger : ledger = true) (h_reportedSource : reportedSource = true) (h_reportedQuantity : reportedQuantity = true) (h_reportedCategory : reportedCategory = true) (h_periodic : periodic = true) :
    article18Applies ledger reportedSource reportedQuantity reportedCategory periodic = true := by
  simp [article18Applies, h_ledger, h_reportedSource, h_reportedQuantity, h_reportedCategory, h_periodic]

example : article18Applies true true true true true = true := by decide
example : article18Applies true true false true true = false := by decide
```

</details>

### [湛江市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e)

索引公布日 2020-05-12，施行日 2020-08-01。

> 第十五条　本条例施行前购买的不符合国家标准的电动自行车，设置三年过渡期管理，由公安机关交通管理部门按照有关规定发放临时号牌，过渡期满后不得上道路行驶。
> 三年过渡期从本条例施行之日起计算。

[第 15 条 · 临时号牌适用 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时号牌适用。施行前购置的不达标车辆仅在三年过渡期内适用临时号牌。 -/
def temporaryPlate (boughtBeforeCommencement belowStandard withinThreeYears : Bool) : Bool :=
  boughtBeforeCommencement && belowStandard && withinThreeYears

theorem temporaryPlate_requires_withinThreeYears (boughtBeforeCommencement belowStandard withinThreeYears : Bool)
    (h : temporaryPlate boughtBeforeCommencement belowStandard withinThreeYears = true) : withinThreeYears = true := by
  cases withinThreeYears <;> simp_all [temporaryPlate]

example : temporaryPlate true true true = true := by decide
example : temporaryPlate true true false = false := by decide
```

</details>

> 第二十三条　公安机关交通管理部门应当对电动自行车驾驶人的道路交通安全违法行为、处罚的执行和发生交通事故的情况等信息予以记录，对违反有关道路通行规定的驾驶人进行安全教育，督促其自觉遵法守规、文明出行。

[第 23 条 · 交通管理职责 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通管理职责。交通管理部门记录违法、处罚执行和事故，并对违反通行规定的驾驶人开展教育督促。 -/
def driverOversight (violationsRecorded enforcementRecorded crashesRecorded violatorsEducated violatorsUrged : Bool) : Bool :=
  violationsRecorded && enforcementRecorded && crashesRecorded && violatorsEducated && violatorsUrged

theorem driverOversight_requires_violatorsUrged (violationsRecorded enforcementRecorded crashesRecorded violatorsEducated violatorsUrged : Bool)
    (h : driverOversight violationsRecorded enforcementRecorded crashesRecorded violatorsEducated violatorsUrged = true) : violatorsUrged = true := by
  cases violatorsUrged <;> simp_all [driverOversight]

example : driverOversight true true true true true = true := by decide
example : driverOversight true true false true true = false := by decide
```

</details>

> 第二十六条　机关、企业事业单位、社会团体应当做好本单位内电动自行车消防安全管理工作，根据实际情况设置电动自行车停放和充电的安全及禁止标志标识，及时制止在楼梯间、楼道、疏散通道、安全出口等区域停放电动自行车及充电行为。

[第 26 条 · 单位停放充电管理 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位停放充电管理。有关单位依实际情况设置标志并及时制止在所列区域停放或充电。 -/
def parkingOversight (internalSafetyManaged suitableSigns prohibitedConductStopped : Bool) : Bool :=
  internalSafetyManaged && suitableSigns && prohibitedConductStopped

theorem parkingOversight_requires_prohibitedConductStopped (internalSafetyManaged suitableSigns prohibitedConductStopped : Bool)
    (h : parkingOversight internalSafetyManaged suitableSigns prohibitedConductStopped = true) : prohibitedConductStopped = true := by
  cases prohibitedConductStopped <;> simp_all [parkingOversight]

example : parkingOversight true true true = true := by decide
example : parkingOversight true true false = false := by decide
```

</details>

> 第二十八条　拟建、在建的居民区（楼）建设项目，应当同步规划建设电动自行车库（棚），并配备充电设施。
> 电动自行车库（棚）应当远离楼梯口，使用不燃材料搭建，具有定时充电、自动断电等功能的充电设施，并配备消防设施器材。

[第 28 条 · 项目同步配置 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目同步配置。拟建、在建住宅项目须同步规划建设车库棚并配备充电设施。 -/
def residentialProject (synchronizedPlanning synchronizedConstruction chargingProvided : Bool) : Bool :=
  synchronizedPlanning && synchronizedConstruction && chargingProvided

theorem residentialProject_requires_chargingProvided (synchronizedPlanning synchronizedConstruction chargingProvided : Bool)
    (h : residentialProject synchronizedPlanning synchronizedConstruction chargingProvided = true) : chargingProvided = true := by
  cases chargingProvided <;> simp_all [residentialProject]

example : residentialProject true true true = true := by decide
example : residentialProject true true false = false := by decide
```

</details>

> 第三十一条　电动自行车、电动自行车蓄电池销售者应当与持有危险废物经营资质的单位签订废铅蓄电池回收处置协议。
> 电动自行车、电动自行车蓄电池销售者应当在其销售处设立回收设施，回收所销售产品的废铅蓄电池，做好台账登记，并按照回收处置协议将回收的废铅蓄电池交由有危险废物经营资质的单位依法处置。

[第 31 条 · 销售处回收及交付 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售处回收及交付。销售者须签订资质单位协议、设点回收并登记，依协议交由有资质单位处理。 -/
def sellerRecycling (qualifiedAgreement dropOffAtSale returnedOwnProducts ledger lawfulHandover : Bool) : Bool :=
  qualifiedAgreement && dropOffAtSale && returnedOwnProducts && ledger && lawfulHandover

theorem sellerRecycling_requires_lawfulHandover (qualifiedAgreement dropOffAtSale returnedOwnProducts ledger lawfulHandover : Bool)
    (h : sellerRecycling qualifiedAgreement dropOffAtSale returnedOwnProducts ledger lawfulHandover = true) : lawfulHandover = true := by
  cases lawfulHandover <;> simp_all [sellerRecycling]

example : sellerRecycling true true true true true = true := by decide
example : sellerRecycling true false true true true = false := by decide
```

</details>

> 第三十四条　违反本条例第十五条第一款规定，过渡期满后驾驶不符合国家标准的电动自行车上道路行驶的，由公安机关交通管理部门处一千元罚款。

[第 34 条 · 千元罚款触发条件 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 千元罚款触发条件。过渡期满且不达标车辆上道路行驶时，触发公安交管部门一千元罚款。 -/
def roadFineApplies (expired belowStandard drivenOnRoad : Bool) : Bool :=
  expired && belowStandard && drivenOnRoad

theorem roadFineApplies_requires_drivenOnRoad (expired belowStandard drivenOnRoad : Bool)
    (h : roadFineApplies expired belowStandard drivenOnRoad = true) : drivenOnRoad = true := by
  cases drivenOnRoad <;> simp_all [roadFineApplies]

example : roadFineApplies true true true = true := by decide
example : roadFineApplies true true false = false := by decide
```

</details>

> 第三十五条　违反本条例第二十条规定，从事经营性拼装、加装、改装电动自行车或者销售拼装、加装、改装电动自行车的，由市场监管部门处销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下罚款;有违法所得的，并处没收违法所得;情节严重的，依法吊销营业执照;构成犯罪的，依法追究刑事责任。

[第 35 条 · 市场监管处罚 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管处罚。违法经营性拼装等或销售改装车辆触发货值罚款，有违法所得才并处没收。 -/
def forfeiture (commercialModification modifiedSale proceeds : Bool) : Bool :=
  (commercialModification || modifiedSale) && proceeds

theorem forfeiture_requires_proceeds (commercialModification modifiedSale proceeds : Bool)
    (h : forfeiture commercialModification modifiedSale proceeds = true) : proceeds = true := by
  cases proceeds <;> simp_all [forfeiture]

example : forfeiture false true true = true := by decide
example : forfeiture true false false = false := by decide
```

</details>

> 第三十八条　违反本条例第二十二条规定，电动自行车没有停放在划定的停车泊位内，或者车辆停放影响道路通行和市容环境的，由公安机关交通管理部门、城市管理和综合执法部门责令改正；拒不改正的，处五十元罚款。

[第 38 条 · 拒不改正后罚款 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后罚款。停车不入泊位，或停放影响道路通行和市容环境，经责令拒不改正时罚五十元。 -/
def parkingFine (outsideBay affectsTrafficAndAppearance refusal : Bool) : Bool :=
  (outsideBay || affectsTrafficAndAppearance) && refusal

theorem parkingFine_requires_refusal (outsideBay affectsTrafficAndAppearance refusal : Bool)
    (h : parkingFine outsideBay affectsTrafficAndAppearance refusal = true) : refusal = true := by
  cases refusal <;> simp_all [parkingFine]

example : parkingFine false true true = true := by decide
example : parkingFine true false false = false := by decide
```

</details>

> 第四十一条　违反本条例第三十条、第三十一条、第三十二条关于废铅蓄电池等危险废物回收规定的，由生态环境部门依照《中华人民共和国固体废物污染环境防治法》等法律法规规定处罚。

[第 41 条 · 危险废物回收违法处罚 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险废物回收违法处罚。违反三十至三十二条任一所涉回收规定时，由生态环境部门依法处罚。 -/
def environmentalPenalty (breach30 breach31 breach32 : Bool) : Bool :=
  breach30 || breach31 || breach32

theorem environmentalPenalty_requires_violation (breach30 breach31 breach32 : Bool)
    (h : environmentalPenalty breach30 breach31 breach32 = true) : (breach30 || breach31) = true ∨ breach32 = true := by
  unfold environmentalPenalty at h
  cases breach32 <;> simp_all

example : environmentalPenalty false true false = true := by decide
example : environmentalPenalty false false false = false := by decide
```

</details>

> 第四十三条　本条例所称国家标准是指《电动自行车安全技术规范》（GB17761-2018），主要指标包括具有脚踏骑行能力，具有电助动或者电驱动功能，最高设计车速不超过25km/h，整车质量小于或者等于55kg，蓄电池标称电压小于或者等于48V，电动机额定连续输出功率小于或者等于400W等要求。
> 国家标准如有修改，执行修改后的标准。

[第 43 条 · 所指标准的版本 · 查看 Lean 形式化](湛江市电动自行车管理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所指标准的版本。标准更新后执行更新版，旧版的所列主要指标适用于尚未更新的情形。 -/
def oldStandard (pedals powered speedCompliant massCompliant voltageCompliant outputCompliant revised : Bool) : Bool :=
  pedals && powered && speedCompliant && massCompliant && voltageCompliant && outputCompliant && !revised

theorem oldStandard_requires_no_update (pedals powered speedCompliant massCompliant voltageCompliant outputCompliant revised : Bool)
    (h : oldStandard pedals powered speedCompliant massCompliant voltageCompliant outputCompliant revised = true) : revised = false := by
  cases revised <;> simp_all [oldStandard]

example : oldStandard true true true true true true false = true := by decide
example : oldStandard true true true true true true true = false := by decide
```

</details>

### [湛江市红树林湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35)

索引公布日 2024-01-05，施行日 2024-01-10。

> 第十条　红树林自然保护区划分为核心区、缓冲区和实验区三个功能区，依法分别采取相应的保护和管理措施。各功能区的具体范围、面积及界线由批准建立自然保护区的人民政府确定，予以公告。

[第 10 条 · 功能区范围公告 · 查看 Lean 形式化](湛江市红树林湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 功能区范围公告。由批准建立保护区的人民政府确定功能区范围、面积和界线并公告。 -/
def article10Applies (approvalAuthority scopeFixed areaFixed boundaryFixed published : Bool) : Bool :=
  approvalAuthority && scopeFixed && areaFixed && boundaryFixed && published

theorem a10_zoneAnnouncement (approvalAuthority scopeFixed areaFixed boundaryFixed published : Bool) (h_approvalAuthority : approvalAuthority = true) (h_scopeFixed : scopeFixed = true) (h_areaFixed : areaFixed = true) (h_boundaryFixed : boundaryFixed = true) (h_published : published = true) :
    article10Applies approvalAuthority scopeFixed areaFixed boundaryFixed published = true := by
  simp [article10Applies, h_approvalAuthority, h_scopeFixed, h_areaFixed, h_boundaryFixed, h_published]

example : article10Applies true true true true true = true := by decide
example : article10Applies false true true true true = false := by decide
```

</details>

> 第十六条　人民检察院在履行职责中发现破坏红树林湿地行为损害国家利益或者社会公共利益的，依法提出检察建议、支持起诉或者提起公益诉讼。

[第 16 条 · 检察机关公益保护程序 · 查看 Lean 形式化](湛江市红树林湿地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察机关公益保护程序。履职发现破坏湿地损害国家利益或社会公共利益，进入依法履行检察职责程序。 -/
def article16Applies (discoveredInDuty wetlandDamage stateInterestHarm publicInterestHarm : Bool) : Bool :=
  discoveredInDuty && wetlandDamage && (stateInterestHarm || publicInterestHarm)

theorem a16_publicInterestAction (discoveredInDuty wetlandDamage stateInterestHarm publicInterestHarm : Bool) (h_discoveredInDuty : discoveredInDuty = true) (h_wetlandDamage : wetlandDamage = true) (h_publicInterestHarm : publicInterestHarm = true) :
    article16Applies discoveredInDuty wetlandDamage stateInterestHarm publicInterestHarm = true := by
  simp [article16Applies, h_discoveredInDuty, h_wetlandDamage, h_publicInterestHarm]

example : article16Applies true true false true = true := by decide
example : article16Applies true true false false = false := by decide
```

</details>

> 第十八条　违反本条例其他规定，法律、行政法规已经设定处罚规定的，生态环境、自然资源、农业农村、水务、公安、海洋综合执法等有关部门应当按照相关法律法规的规定对其进行处罚。

[第 18 条 · 援引上位法处罚 · 查看 Lean 形式化](湛江市红树林湿地保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 援引上位法处罚。违反条例其他规定且法律或行政法规已有处罚规定时，相关部门依该规定处罚。 -/
def article18Applies (otherViolation statutoryPenalty regulatoryPenalty : Bool) : Bool :=
  otherViolation && (statutoryPenalty || regulatoryPenalty)

theorem a18_existingPenaltyRule (otherViolation statutoryPenalty regulatoryPenalty : Bool) (h_otherViolation : otherViolation = true) (h_regulatoryPenalty : regulatoryPenalty = true) :
    article18Applies otherViolation statutoryPenalty regulatoryPenalty = true := by
  simp [article18Applies, h_otherViolation, h_regulatoryPenalty]

example : article18Applies true false true = true := by decide
example : article18Applies true false false = false := by decide
```

</details>

### [湛江市鹤地水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270)

索引公布日 2021-03-26，施行日 2021-05-01。

> 第九条　鹤地水库饮用水水源保护区的范围，包括经省人民政府批准的鹤地水库饮用水水源一级保护区、二级保护区和准保护区。
> 一级保护区的范围，包括南起雷州青年运河供水渠首，北至东风坡–红湖农场八队断面，东起良塘大队专业队与大马岭间高压线下断面，西至水库西岸所包含的水域，以及水库湖心亭湖水域和一级保护区水域42.87米校核水位线向陆纵深200米内不超过集雨区范围的陆域。
> 二级保护区的范围，包括从雷州青年运河供水渠首起，向北至九州江石角桥下除一级保护区外的水域，以及二级保护区水域42.87米校核水位线向陆纵深2000米内不超过集雨区范围的除一级保护区外的陆域。
> 准保护区的范围，包括从石角桥下，向北至文官大坝之全部水域和文官大坝以南，二级保护区外沿至库区流域分水线之间广东省属的不超过集雨区范围的陆域。

[第 9 条 · 一级保护区陆域 · 查看 Lean 形式化](湛江市鹤地水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区陆域。一级水域校核水位线向陆二百米以内的陆域还须位于集雨区，保护区范围经省政府批准。 -/
def primaryLand (provinciallyApproved withinTwoHundredMetres withinCatchment : Bool) : Bool :=
  provinciallyApproved && withinTwoHundredMetres && withinCatchment

theorem primaryLand_requires_withinCatchment (provinciallyApproved withinTwoHundredMetres withinCatchment : Bool)
    (h : primaryLand provinciallyApproved withinTwoHundredMetres withinCatchment = true) : withinCatchment = true := by
  cases withinCatchment <;> simp_all [primaryLand]

example : primaryLand true true true = true := by decide
example : primaryLand true true false = false := by decide
```

</details>

> 第十六条　开发利用鹤地水库饮用水水源保护区的自然资源，应当保护生物多样性，保障生态安全，依法制定有关生态保护和恢复治理方案并予以实施。

[第 16 条 · 自然资源开发利用 · 查看 Lean 形式化](湛江市鹤地水库饮用水水源保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然资源开发利用。须保护生物多样性并保障生态安全，依法制定并实施生态保护和恢复治理方案。 -/
def resourceDevelopment (biodiversityProtected ecologicalSafety planLawfullyMade planImplemented : Bool) : Bool :=
  biodiversityProtected && ecologicalSafety && planLawfullyMade && planImplemented

theorem resourceDevelopment_requires_planImplemented (biodiversityProtected ecologicalSafety planLawfullyMade planImplemented : Bool)
    (h : resourceDevelopment biodiversityProtected ecologicalSafety planLawfullyMade planImplemented = true) : planImplemented = true := by
  cases planImplemented <;> simp_all [resourceDevelopment]

example : resourceDevelopment true true true true = true := by decide
example : resourceDevelopment true true true false = false := by decide
```

</details>

> 第十八条　鹤地水库饮用水水源一级保护区内禁止下列活动：
> 新建、改建、扩建与供水设施和保护水源无关的建设项目；
> 停泊与保护水源无关的船舶、木排、竹排；
> 从事旅游、游泳、垂钓、放养畜禽活动；
> 其他可能污染饮用水水体的活动。

[第 18 条 · 一级保护区活动禁止 · 查看 Lean 形式化](湛江市鹤地水库饮用水水源保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区活动禁止。一级保护区禁止与供水设施和水源保护无关的建设、与水源保护无关的停泊，及所列可能污染活动。 -/
def primaryBan (unrelatedConstruction unrelatedMooring listedActivity otherPollutingActivity primaryZone : Bool) : Bool :=
  (unrelatedConstruction || unrelatedMooring || listedActivity || otherPollutingActivity) && primaryZone

theorem primaryBan_requires_zone (unrelatedConstruction unrelatedMooring listedActivity otherPollutingActivity primaryZone : Bool)
    (h : primaryBan unrelatedConstruction unrelatedMooring listedActivity otherPollutingActivity primaryZone = true) : primaryZone = true := by
  cases primaryZone <;> simp_all [primaryBan]

example : primaryBan false true false false true = true := by decide
example : primaryBan true false false false false = false := by decide
```

</details>

> 第二十条　鹤地水库饮用水水源准保护区内禁止下列活动：
> 设置排污口；
> 新建、扩建化工、印染、化学制浆、农药、化肥、电镀等对水体污染严重的建设项目；改建建设项目，增加排污量；
> 设置油类及其他有毒有害物品的储存罐、仓库、堆栈和废弃物回收场、加工场；
> 排放、倾倒、堆放、处置剧毒物品、放射性物质以及油类、酸碱类物质、工业废渣、生活垃圾、医疗废物及其他废弃物；
> 从事船舶制造、修理、拆解作业；
> 利用码头等设施或者船舶装卸油类、垃圾、粪便、煤、有毒有害物品；
> 利用船舶运输剧毒物品、危险废物以及国家规定禁止运输的其他危险化学品；
> 运输剧毒物品的车辆通行；
> （九）建设畜禽养殖场、养殖小区；
> （十）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
> （十一）使用小于最小网目尺寸的网具进行捕捞；
> （十二）使用农药；
> （十三）其他污染饮用水水源的活动。
> 鹤地水库饮用水水源准保护区内禁止的活动，在鹤地水库饮用水水源一、二级保护区内同时禁止。

[第 20 条 · 三区共通禁止活动 · 查看 Lean 形式化](湛江市鹤地水库饮用水水源保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三区共通禁止活动。排污口设置禁令同时适用于准保护区、一级保护区和二级保护区。 -/
def outletBan (primaryZone secondaryZone quasiZone outletSet : Bool) : Bool :=
  (primaryZone || secondaryZone || quasiZone) && outletSet

theorem outletBan_requires_outlet (primaryZone secondaryZone quasiZone outletSet : Bool)
    (h : outletBan primaryZone secondaryZone quasiZone outletSet = true) : outletSet = true := by
  cases outletSet <;> simp_all [outletBan]

example : outletBan true false false true = true := by decide
example : outletBan false false false true = false := by decide
```

</details>

> 第二十二条　在鹤地水库饮用水水源保护区内使用化肥，应当遵守国家和省的有关规定，符合保护区内的使用标准。鼓励使用生物肥料、有机肥料，减少化肥的施用量。
> 农业农村主管部门负责指导化肥、农膜等的使用，推广农作物病虫害绿色防控等先进农业生产技术，推广建设生态沟渠、污水净化塘、地表径流集蓄池等设施，引导农民施用有机肥料，减少种植业水污染物排放。
> 生态环境主管部门应当会同农业农村、自然资源等主管部门定期监测土壤中的重金属含量，监测化肥等农用化学物质的使用量，并根据监测数据提出治理意见和措施，报本级人民政府同意后组织实施。

[第 22 条 · 监测治理措施实施 · 查看 Lean 形式化](湛江市鹤地水库饮用水水源保护条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测治理措施实施。生态环境主管部门会同有关部门定期监测，依据数据提出处理措施，报同级政府同意后实施。 -/
def monitoredTreatment (jointPeriodicMonitoring proposalsBasedOnData sameLevelGovernmentConsent : Bool) : Bool :=
  jointPeriodicMonitoring && proposalsBasedOnData && sameLevelGovernmentConsent

theorem monitoredTreatment_requires_sameLevelGovernmentConsent (jointPeriodicMonitoring proposalsBasedOnData sameLevelGovernmentConsent : Bool)
    (h : monitoredTreatment jointPeriodicMonitoring proposalsBasedOnData sameLevelGovernmentConsent = true) : sameLevelGovernmentConsent = true := by
  cases sameLevelGovernmentConsent <;> simp_all [monitoredTreatment]

example : monitoredTreatment true true true = true := by decide
example : monitoredTreatment true true false = false := by decide
```

</details>

> 第三十五条　本条例规定由有关主管部门实施的行政处罚，有关主管部门可以依法委托鹤地水库管理机构实施。

[第 35 条 · 行政处罚委托 · 查看 Lean 形式化](湛江市鹤地水库饮用水水源保护条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚委托。有关主管部门对本条例规定由其实施的处罚，可以依法委托鹤地水库管理机构实施。 -/
def penaltyDelegation (assignedToDepartment reservoirManagementRecipient lawfulDelegation : Bool) : Bool :=
  assignedToDepartment && reservoirManagementRecipient && lawfulDelegation

theorem penaltyDelegation_requires_lawfulDelegation (assignedToDepartment reservoirManagementRecipient lawfulDelegation : Bool)
    (h : penaltyDelegation assignedToDepartment reservoirManagementRecipient lawfulDelegation = true) : lawfulDelegation = true := by
  cases lawfulDelegation <;> simp_all [penaltyDelegation]

example : penaltyDelegation true true true = true := by decide
example : penaltyDelegation true false true = false := by decide
```

</details>

### [湛江市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6)

索引公布日 2025-10-17。

> 第四十八条　本条例自2025年12月1日起施行。

[第 48 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [湛江市优化营商环境条例](原文/湛江市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 4 条 · 条件授权分支核对](条文补录3701.lean#L12) · [5](湛江市优化营商环境条例.lean#L11) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 并列义务](条文补录401.lean#L15) · [第 14 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 工作日数余量](条文补录001.lean#L14) · [第 17 条 · 数量上限](条文补录101.lean#L13) · [18](湛江市优化营商环境条例.lean#L26) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 23 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 义务](行为规范001.lean#L20) · [第 29 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 30 条 · 鼓励事项](条文补录1501.lean#L12) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 32 条 · 义务](行为规范001.lean#L24) · [第 33 条 · 条件义务](条文补录401.lean#L28) · [34](湛江市优化营商环境条例.lean#L41) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 36 条 · 会同职责核对](条文补录2801.lean#L13) · [第 37 条 · 分句条件义务](条文补录601.lean#L14) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 39 条 · 义务](行为规范001.lean#L28) · [第 40 条 · 明示途径核对](条文补录2701.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L32) · [第 42 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 43 条 · 数量下限](条文补录101.lean#L24) · [第 44 条 · 及时办理](条文补录1201.lean#L13) · [第 45 条 · 加强工作](条文补录1701.lean#L25) · [第 46 条 · 义务](行为规范001.lean#L36) · [第 47 条 · 并列两项任务](条文补录1101.lean#L26) · [第 48 条 · 编制文件](条文补录1601.lean#L64) · [第 49 条 · 各级职责](条文补录701.lean#L14) · [第 50 条 · 义务](行为规范001.lean#L40) · [51](湛江市优化营商环境条例.lean#L58) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 53 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 54 条 · 并列两项任务](条文补录1101.lean#L39) · [第 55 条 · 并列五项任务](条文补录1101.lean#L52) · [第 56 条 · 义务](行为规范001.lean#L44) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L90) · [58](湛江市优化营商环境条例.lean#L73) · [第 59 条 · 责令事项核对](条文补录2601.lean#L12) · [第 60 条 · 何时开始施行](条文补录001.lean#L28) |
| [湛江市制定地方性法规条例](原文/湛江市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 10 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 数量下限](条文补录101.lean#L36) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 15 条 · 阶段义务](条文补录501.lean#L15) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 18 条 · 数量下限](条文补录101.lean#L47) · [第 19 条 · 义务](行为规范001.lean#L86) · [20](湛江市制定地方性法规条例.lean#L45) · [第 21 条 · 职责分工事项](条文补录801.lean#L41) · [第 22 条 · 制定编制主体](条文补录2201.lean#L12) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L90) · [第 26 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 28 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 32 条 · 并列行为核对](条文补录2301.lean#L40) · [第 33 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 34 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 38 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 41 条 · 过半数](条文补录101.lean#L59) · [第 42 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 43 条 · 公告发布主体](条文补录2201.lean#L25) · [第 44 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 45 条 · 条件义务](条文补录401.lean#L54) · [第 46 条 · 并列行为核对](条文补录2301.lean#L54) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 48 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 49 条 · 条件授权分支核对](条文补录3701.lean#L40) · [50](湛江市制定地方性法规条例.lean#L73) · [第 51 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 52 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 53 条 · 条件义务](条文补录401.lean#L67) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 55 条 · 派员职责核对](条文补录2801.lean#L39) · [第 56 条 · 阶段义务](条文补录501.lean#L28) · [第 57 条 · 阶段义务](条文补录501.lean#L41) · [第 58 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 59 条 · 听取职责核对](条文补录2801.lean#L52) · [第 60 条 · 报告报送要求](条文补录2401.lean#L11) · [第 61 条 · 报告报送要求](条文补录2401.lean#L24) · [62](湛江市制定地方性法规条例.lean#L13) · [第 63 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 64 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 65 条 · 过半数](条文补录101.lean#L72) · [第 66 条 · 可选决策程序](条文补录3101.lean#L68) · [第 67 条 · 可选办理方式](条文补录3101.lean#L82) · [第 68 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 71 条 · 日数余量](条文补录001.lean#L121) · [第 72 条 · 及时办理](条文补录1201.lean#L26) · [第 73 条 · 日数余量](条文补录001.lean#L135) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 75 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 76 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [77](湛江市制定地方性法规条例.lean#L92) · [第 78 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 79 条 · 过半数](条文补录101.lean#L85) · [第 80 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 81 条 · 日数余量](条文补录001.lean#L148) · [第 82 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 83 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 84 条 · 条件义务](条文补录401.lean#L80) · [第 85 条 · 报告报送要求](条文补录2401.lean#L37) · [第 86 条 · 分句条件义务](条文补录601.lean#L53) · [第 87 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 88 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 89 条 · 何时开始施行](条文补录14201.lean#L14) |
| [湛江市城区市容和环境卫生管理条例](原文/湛江市城区市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](湛江市城区市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 8 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L116) · [第 10 条 · 并列义务](条文补录401.lean#L119) · [第 11 条 · 决定审批主体](条文补录2201.lean#L77) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 分项义务](条文补录301.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L120) · [第 15 条 · 义务](行为规范001.lean#L124) · [第 16 条 · 标准规范核对](条文补录1401.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 明示途径核对](条文补录2701.lean#L25) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L128) · [第 23 条 · 禁止行为](条文补录001.lean#L205) · [24](湛江市城区市容和环境卫生管理条例.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 28 条 · 禁止](行为规范001.lean#L132) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 30 条 · 标准规范核对](条文补录1401.lean#L91) · [第 31 条 · 义务](行为规范001.lean#L136) · [第 32 条 · 义务](行为规范001.lean#L140) · [第 33 条 · 分句条件义务](条文补录601.lean#L79) · [第 34 条 · 普遍禁止](条文补录701.lean#L53) · [第 35 条 · 禁止行为](条文补录001.lean#L222) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L143) · [38](湛江市城区市容和环境卫生管理条例.lean#L42) · [第 39 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 40 条 · 分项义务](条文补录301.lean#L110) · [第 41 条 · 普遍禁止](条文补录701.lean#L66) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 43 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 46 条 · 阶段义务](条文补录501.lean#L54) · [第 47 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 49 条 · 罚款区间](条文补录001.lean#L242) · [第 50 条 · 罚款区间](条文补录001.lean#L262) · [第 51 条 · 罚款区间](数值规则.lean#L50) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L42) |
| [湛江市文明行为促进条例](原文/湛江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf) | 22 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L129) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 村居委员会职责](条文补录701.lean#L92) · [6](湛江市文明行为促进条例.lean#L11) · [7](湛江市文明行为促进条例.lean#L48) · [8](湛江市文明行为促进条例.lean#L75) · [第 9 条 · 并列四项任务](条文补录1101.lean#L65) · [10](湛江市文明行为促进条例.lean#L97) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 12 条 · 义务](行为规范001.lean#L147) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L142) · [15](湛江市文明行为促进条例.lean#L122) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 17 条 · 义务](行为规范001.lean#L151) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 22 条 · 何时开始施行](条文补录001.lean#L281) |
| [湛江市湖光岩景区保护管理条例](原文/湛江市湖光岩景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范001.lean#L158) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 义务](行为规范001.lean#L162) · [第 10 条 · 义务](行为规范001.lean#L166) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [12](湛江市湖光岩景区保护管理条例.lean#L11) · [第 13 条 · 禁止行为](条文补录001.lean#L294) · [第 14 条 · 禁止行为](条文补录001.lean#L311) · [15](湛江市湖光岩景区保护管理条例.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [17](湛江市湖光岩景区保护管理条例.lean#L49) · [第 18 条 · 规划方案核对](条文补录1401.lean#L117) · [第 19 条 · 条件义务](条文补录401.lean#L145) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 义务](行为规范001.lean#L170) · [第 22 条 · 义务](行为规范001.lean#L174) · [第 23 条 · 义务](行为规范001.lean#L178) · [第 24 条 · 周期办理](条文补录1201.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L182) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 27 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 28 条 · 义务](行为规范001.lean#L186) · [第 29 条 · 规定要求核对](条文补录1401.lean#L130) · [第 30 条 · 义务](行为规范001.lean#L190) · [第 31 条 · 义务](行为规范001.lean#L194) · [第 32 条 · 义务](行为规范001.lean#L198) · [第 33 条 · 工作日数余量](条文补录001.lean#L329) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 36 条 · 罚款区间](条文补录001.lean#L344) · [第 37 条 · 罚款区间](条文补录001.lean#L357) · [第 38 条 · 罚款区间](条文补录001.lean#L373) · [第 39 条 · 罚款区间](条文补录001.lean#L386) · [第 40 条 · 罚款区间](数值规则.lean#L63) · [第 41 条 · 罚款区间](条文补录001.lean#L399) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [43](湛江市湖光岩景区保护管理条例.lean#L64) · [第 44 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 45 条 · 何时开始施行](条文补录14201.lean#L56) |
| [湛江市生活垃圾分类管理条例](原文/湛江市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L187) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 8 条 · 会同办理](条文补录1201.lean#L65) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 10 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L220) · [第 12 条 · 义务](行为规范001.lean#L224) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [16](湛江市生活垃圾分类管理条例.lean#L11) · [17](湛江市生活垃圾分类管理条例.lean#L33) · [18](湛江市生活垃圾分类管理条例.lean#L54) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 会同办理](条文补录1201.lean#L78) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 办理程度核对](条文补录2501.lean#L26) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 29 条 · 义务](行为规范001.lean#L228) · [第 30 条 · 义务](行为规范001.lean#L232) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 32 条 · 主体许可行为](条文补录901.lean#L25) · [第 33 条 · 主体权利行使](条文补录901.lean#L38) · [第 34 条 · 罚款区间](条文补录001.lean#L578) · [第 35 条 · 罚款区间](数值规则.lean#L76) · [第 36 条 · 任一情形](条文补录001.lean#L591) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 39 条 · 何时开始施行](条文补录001.lean#L608) |
| [湛江市电动自行车管理条例](原文/湛江市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L204) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L239) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 8 条 · 义务](行为规范001.lean#L243) · [第 9 条 · 标准规范核对](条文补录1401.lean#L143) · [第 10 条 · 制定文件](条文补录1601.lean#L246) · [第 11 条 · 义务](行为规范001.lean#L247) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [第 13 条 · 期限余量](数值规则.lean#L89) · [第 14 条 · 工作日数余量](条文补录001.lean#L621) · [15](湛江市电动自行车管理条例.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 禁止行为](条文补录001.lean#L634) · [第 21 条 · 年满周岁](条文补录101.lean#L159) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L169) · [23](湛江市电动自行车管理条例.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L251) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L182) · [26](湛江市电动自行车管理条例.lean#L42) · [第 27 条 · 并列两项任务](条文补录1101.lean#L130) · [28](湛江市电动自行车管理条例.lean#L57) · [第 29 条 · 分句条件义务](条文补录601.lean#L170) · [第 30 条 · 条件义务](条文补录401.lean#L171) · [31](湛江市电动自行车管理条例.lean#L73) · [第 32 条 · 义务与禁止](条文补录601.lean#L183) · [第 33 条 · 同版引条前件](条文补录10201.lean#L12) · [34](湛江市电动自行车管理条例.lean#L89) · [35](湛江市电动自行车管理条例.lean#L104) · [第 36 条 · 罚款区间](条文补录001.lean#L651) · [第 37 条 · 罚款上限](条文补录101.lean#L183) · [38](湛江市电动自行车管理条例.lean#L119) · [第 39 条 · 罚款区间](条文补录001.lean#L666) · [第 40 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [41](湛江市电动自行车管理条例.lean#L134) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L65) · [43](湛江市电动自行车管理条例.lean#L150) · [第 44 条 · 何时开始施行](条文补录001.lean#L680) |
| [湛江市红树林湿地保护条例](原文/湛江市红树林湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 3 条 · 职责分工事项](条文补录801.lean#L116) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 5 条 · 鼓励事项](条文补录1501.lean#L68) · [第 6 条 · 义务](行为规范001.lean#L258) · [第 7 条 · 明确事项核对](条文补录3001.lean#L38) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L196) · [10](湛江市红树林湿地保护条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L262) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 义务](行为规范001.lean#L266) · [16](湛江市红树林湿地保护条例.lean#L26) · [第 17 条 · 罚款区间](数值规则.lean#L103) · [18](湛江市红树林湿地保护条例.lean#L41) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 20 条 · 何时开始施行](条文补录001.lean#L693) |
| [湛江市鹤地水库饮用水水源保护条例](原文/湛江市鹤地水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 义务](行为规范001.lean#L273) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L277) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [9](湛江市鹤地水库饮用水水源保护条例.lean#L11) · [第 10 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L281) · [第 12 条 · 并列三项任务](条文补录1101.lean#L156) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 鼓励事项](条文补录1501.lean#L82) · [16](湛江市鹤地水库饮用水水源保护条例.lean#L29) · [第 17 条 · 义务](行为规范001.lean#L285) · [18](湛江市鹤地水库饮用水水源保护条例.lean#L44) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L27) · [20](湛江市鹤地水库饮用水水源保护条例.lean#L63) · [第 21 条 · 分句条件义务](条文补录601.lean#L222) · [22](湛江市鹤地水库饮用水水源保护条例.lean#L92) · [第 23 条 · 并列两项任务](条文补录1101.lean#L169) · [第 24 条 · 义务](行为规范001.lean#L289) · [第 25 条 · 并列行为核对](条文补录2301.lean#L110) · [第 26 条 · 义务](行为规范001.lean#L293) · [第 27 条 · 直接负责事项](条文补录801.lean#L161) · [第 28 条 · 会同职责核对](条文补录2801.lean#L117) · [第 29 条 · 义务](行为规范001.lean#L297) · [第 30 条 · 义务](行为规范001.lean#L301) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 32 条 · 罚款区间](条文补录001.lean#L706) · [第 33 条 · 罚款区间](数值规则.lean#L116) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L91) · [35](湛江市鹤地水库饮用水水源保护条例.lean#L109) · [第 36 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 37 条 · 何时开始施行](条文补录001.lean#L725) |
| [湛江市公园条例](原文/湛江市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L51) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L55) · [第 9 条 · 禁止](行为规范001.lean#L59) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 规定要求核对](条文补录1401.lean#L13) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 禁止](行为规范001.lean#L63) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L67) · [第 17 条 · 分项义务](条文补录301.lean#L30) · [第 18 条 · 标准规范核对](条文补录1401.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L71) · [第 20 条 · 规定要求核对](条文补录1401.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L75) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 禁止](行为规范001.lean#L79) · [第 25 条 · 规定要求核对](条文补录1401.lean#L52) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 31 条 · 禁止行为](条文补录001.lean#L41) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 33 条 · 罚款区间](条文补录001.lean#L64) · [第 34 条 · 罚款区间](条文补录001.lean#L77) · [第 35 条 · 罚款区间](数值规则.lean#L24) · [第 36 条 · 罚款区间](条文补录001.lean#L90) · [第 37 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L108) |
| [湛江市历史建筑保护条例](原文/湛江市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 3 条 · 层级职责核对](条文补录4701.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 制定编制主体](条文补录2201.lean#L38) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 前置时点下的义务记录](条文补录12301.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L97) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 数量上限](条文补录101.lean#L98) · [第 14 条 · 分项义务](条文补录301.lean#L69) · [第 15 条 · 义务](行为规范001.lean#L101) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 19 条 · 禁止](行为规范001.lean#L105) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L109) · [第 26 条 · 条件义务](条文补录401.lean#L93) · [第 27 条 · 并列义务](条文补录401.lean#L106) · [第 28 条 · 规划方案核对](条文补录1401.lean#L65) · [第 29 条 · 任一情形](条文补录001.lean#L161) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 31 条 · 罚款区间](条文补录001.lean#L179) · [第 32 条 · 罚款区间](条文补录001.lean#L192) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 34 条 · 组织实施主体](条文补录2201.lean#L51) · [第 35 条 · 何时开始施行](条文补录14201.lean#L28) |
| [湛江市物业管理条例](原文/湛江市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 分项义务](条文补录301.lean#L146) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 条件许可行为](条文补录901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 12 条 · 日数余量](条文补录001.lean#L412) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L427) · [第 15 条 · 过半数](条文补录101.lean#L110) · [第 16 条 · 日数余量](条文补录001.lean#L442) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 18 条 · 日数余量](条文补录001.lean#L457) · [第 19 条 · 分项义务](条文补录301.lean#L167) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 21 条 · 日数余量](条文补录001.lean#L472) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 23 条 · 日数余量](条文补录001.lean#L486) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 25 条 · 日数余量](条文补录001.lean#L503) · [第 26 条 · 并列依据核对](条文补录2301.lean#L82) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 28 条 · 禁止行为](条文补录001.lean#L516) · [第 29 条 · 义务](行为规范001.lean#L205) · [第 30 条 · 日数余量](条文补录001.lean#L535) · [第 31 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 32 条 · 数量下限](条文补录101.lean#L125) · [第 33 条 · 并列四项任务](条文补录1101.lean#L104) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 35 条 · 日数余量](条文补录001.lean#L550) · [第 36 条 · 义务](行为规范001.lean#L209) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 38 条 · 阶段义务](条文补录501.lean#L67) · [第 39 条 · 阶段义务](条文补录501.lean#L80) · [第 40 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 41 条 · 义务](行为规范001.lean#L213) · [第 42 条 · 公示公开要求](条文补录2401.lean#L50) · [第 43 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 44 条 · 并列时效核对](条文补录2301.lean#L96) · [第 45 条 · 罚款上限](条文补录101.lean#L148) · [第 46 条 · 限期指令核对](条文补录2601.lean#L26) · [第 47 条 · 罚款区间](条文补录001.lean#L565) · [48](施行日期.lean#L1) |
