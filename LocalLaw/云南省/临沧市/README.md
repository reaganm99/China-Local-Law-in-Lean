# 临沧市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 389 / 389 个可计条号，其中 380 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [临沧市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第二条　临沧市地方性法规的制定、修改和废止，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市地方性法规的制定、修改、废止适用本条例 -/
def legislativeCoverage : String → String
  | "制定" => "适用本条例"
  | "修改" => "适用本条例"
  | "废止" => "适用本条例"
  | _ => "不适用"

theorem legislativeCoverageFirstCase : legislativeCoverage "制定" = "适用本条例" := by decide

example : legislativeCoverage "废止" = "适用本条例" := by decide
example : legislativeCoverage "未列举情形" = "不适用" := by decide
```

</details>

> 第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。

[第 7 条 · 有关委员会职权 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会职权。市人大专门委员会和常委会工作委员会依法审议、研究法规案 -/
def legislativeCommitteePower : String → String
  | "市人大专门委员会" => "审议、研究法规案"
  | "常委会工作委员会" => "审议、研究法规案"
  | _ => "不适用"

theorem legislativeCommitteePowerFirstCase : legislativeCommitteePower "市人大专门委员会" = "审议、研究法规案" := by decide

example : legislativeCommitteePower "常委会工作委员会" = "审议、研究法规案" := by decide
example : legislativeCommitteePower "未列举情形" = "不适用" := by decide
```

</details>

> 第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 8 条 · 年度立法计划 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度立法计划。未列入年度立法计划的法规项目一般不列入常委会会议议程 -/
def annualPlanDefault : String → String
  | "未列入年度计划" => "一般不列入常委会会议议程"
  | _ => "本款默认规则未触发"

theorem annualPlanDefaultFirstCase : annualPlanDefault "未列入年度计划" = "一般不列入常委会会议议程" := by decide

example : annualPlanDefault "未列入年度计划" = "一般不列入常委会会议议程" := by decide
example : annualPlanDefault "未列举情形" = "本款默认规则未触发" := by decide
```

</details>

> 第三十一条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。

[第 31 条 · 分组审议意见记录与简报 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议意见记录与简报。会议工作人员记录，常委会工作机构整理形成简报并分送指定单位 -/
def deliberationBulletin : String → String
  | "记录" => "会议工作人员"
  | "整理形成简报" => "常委会工作机构"
  | "发送" => "常委会会议"
  | "分送" => "法制委员会、法制工作委员会和其他有关委员会"
  | _ => "不适用"

theorem deliberationBulletinFirstCase : deliberationBulletin "记录" = "会议工作人员" := by decide

example : deliberationBulletin "分送" = "法制委员会、法制工作委员会和其他有关委员会" := by decide
example : deliberationBulletin "未列举情形" = "不适用" := by decide
```

</details>

> 第四十一条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 41 条 · 第三次及后续审议 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及后续审议。第三次或多次审议包括法制委员会报告修改情况和分组审议修改稿 -/
def thirdReviewProcedure (thirdOrLater committeeReport groupReview : Bool) : Bool :=
  thirdOrLater && committeeReport && groupReview

theorem thirdReviewProcedureSatisfied : thirdReviewProcedure true true true = true := by decide

example : thirdReviewProcedure true true true = true := by decide
example : thirdReviewProcedure true false true = false := by decide
```

</details>

> 第四十四条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 44 条 · 重新报请批准 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新报请批准。按照省常委会修改意见审议修改并报告，经主任会议决定、市人大或常委会审议通过后重新报请批准 -/
def resubmitReturnedLegislation (returned revisedAndReported chairDecision cityAdoption : Bool) : Bool :=
  returned && revisedAndReported && chairDecision && cityAdoption

theorem resubmitReturnedLegislationSatisfied : resubmitReturnedLegislation true true true true = true := by decide

example : resubmitReturnedLegislation true true true true = true := by decide
example : resubmitReturnedLegislation true true true false = false := by decide
```

</details>

> 第四十七条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同法规具有同等效力。

[第 47 条 · 法规解释 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释。常委会拥有解释权，常委会解释与法规同等效力 -/
def localLegislationInterpretation : String → String
  | "解释权机关" => "市人大常委会"
  | "常委会解释效力" => "与法规同等效力"
  | _ => "不适用"

theorem localLegislationInterpretationFirstCase : localLegislationInterpretation "解释权机关" = "市人大常委会" := by decide

example : localLegislationInterpretation "常委会解释效力" = "与法规同等效力" := by decide
example : localLegislationInterpretation "未列举情形" = "不适用" := by decide
```

</details>

> 第五十八条　本条例自公布之日起施行。

[第 58 条 · 施行日期 · 查看 Lean 形式化](临沧市人民代表大会及其常务委员会立法条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。原文规定自公布之日起施行，以档案公布日为起点 -/
def reachedCommencement (dateCode : Nat) : Bool :=
  decide (20250328 ≤ dateCode)

theorem commencementBoundary :
    reachedCommencement 20250328 = true ∧ reachedCommencement 20250327 = false := by decide

example : reachedCommencement 20250328 = true := by decide
example : reachedCommencement 20250327 = false := by decide
```

</details>

### [临沧市南汀河保护管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e)

索引公布日 2020-10-10，施行日 2021-01-01。

> 第九条　南汀河流域保护管理实行目标责任制和市、县区、乡（镇、街道）、村（社区）四级河（湖）长制，各级河（湖）长负责协调相应的保护管理工作。

[第 9 条 · 南汀河流域保护管理 · 查看 Lean 形式化](临沧市南汀河保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南汀河流域保护管理。保护管理同时实行目标责任制和四级河（湖）长制，各级河（湖）长协调对应层级的工作。 -/
def article9Requirements (targets city county township village : Bool) : Bool :=
  targets && city && county && township && village

theorem missing_target_responsibility (city county township village : Bool) :
    article9Requirements false city county township village = false := by
  rfl

example : article9Requirements true true true true true = true := by decide
example : article9Requirements true true true true false = false := by decide
```

</details>

> 第二十七条　在南汀河保护管理范围内从事生产、经营、储存、运输危险化学品等可能发生水污染事故的单位和个人，应当制定水污染事故应急方案，并报所在县区行业行政部门备案。

[第 27 条 · 南汀河保护管理范围内可能发生水污染事故的单位和个人的方案备案 · 查看 Lean 形式化](临沧市南汀河保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南汀河保护管理范围内可能发生水污染事故的单位和个人的方案备案。在保护管理范围内开展可能发生水污染事故的活动时，须制定应急方案，并向所在县区行业行政部门备案。 -/
def article27Requirements (inScope pollutionRisk plan filedWithLocalSectorOffice : Bool) : Bool :=
  !(inScope && pollutionRisk) || (plan && filedWithLocalSectorOffice)

theorem plan_alone_insufficient :
    article27Requirements true true true false = false := by decide

example : article27Requirements true true true true = true := by decide
example : article27Requirements true true false true = false := by decide
example : article27Requirements false true false false = true := by decide
```

</details>

### [临沧市古茶树保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221)

国家库快照版本 4028abcc61277793016127d2e6591221。

> 第十一条　古茶树保护标识由市林业行政部门、茶叶管理机构设计，由县（区）人民政府统一制作和设立。

[第 11 条 · 古茶树保护标识的设计、制作和设立 · 查看 Lean 形式化](临沧市古茶树保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树保护标识的设计、制作和设立。设计由市林业行政部门、茶叶管理机构承担，制作和设立由县（区）人民政府统一承担。 -/
def article11Requirements (cityForestryDesign teaAgencyDesign countyProduction countyInstallation : Bool) : Bool :=
  cityForestryDesign && teaAgencyDesign && countyProduction && countyInstallation

theorem missing_unified_installation (forestry tea production : Bool) :
    article11Requirements forestry tea production false = false := by
  simp [article11Requirements]

example : article11Requirements true true true true = true := by decide
example : article11Requirements true false true true = false := by decide
```

</details>

### [临沧市城乡清洁条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b)

索引公布日 2018-12-12，施行日 2018-12-12。

> 第三条　城乡清洁坚持政府主导、社会参与、人人有责、多元投入、属地管理、依法治理的原则。

[第 3 条 · 城乡清洁原则 · 查看 Lean 形式化](临沧市城乡清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡清洁原则。城乡清洁坚持原文列举的六项原则 -/
def cleaningPrinciple : String → String
  | "政府主导" => "城乡清洁原则"
  | "社会参与" => "城乡清洁原则"
  | "人人有责" => "城乡清洁原则"
  | "多元投入" => "城乡清洁原则"
  | "属地管理" => "城乡清洁原则"
  | "依法治理" => "城乡清洁原则"
  | _ => "不适用"

theorem cleaningPrincipleFirstCase : cleaningPrinciple "政府主导" = "城乡清洁原则" := by decide

example : cleaningPrinciple "依法治理" = "城乡清洁原则" := by decide
example : cleaningPrinciple "未列举情形" = "不适用" := by decide
```

</details>

> 第三十条　乡村清洁责任区划分：
> （一）乡（镇）人民政府所在地集镇及乡（镇、街道）辖区农村集贸市场由乡（镇）人民政府、街道办事处负责；
> （二）农村村庄由村民委员会和村民小组负责；
> （三）国有林场、农场由其管理机构负责，农村集体土地和山林由产权人或者经营者、管理者负责；
> （四）旅游景区（景点）、自然保护区由管理机构负责，自然形成且没有管理机构的景区（景点）由所在地的乡（镇）人民政府负责；
> （五）乡（镇、街道）、农场的公园、广场、公厕、桥梁等公共区域，由乡（镇）人民政府、街道办事处、农场管理委员会负责；
> （六）行政村、自然村（寨）的公园、广场、公厕、桥梁等公共区域，由村民委员会、村民小组负责；
> （七）寺观、庙宇、教堂、公墓等场所，由管理者负责；
> （八）国道、省道、县道及其用地由公路管理、公路路政、交通运输等主管部门负责；
> （九）乡道及其用地由乡（镇）人民政府负责；
> （十）村道及其用地由村民委员会、村民小组负责；
> （十一）社会投资建设的道路由产权人或者受益者负责；
> （十二）高等级公路服务区、公路沿线加油站、铁路及火车站（点）、机场、汽车服务站（点）、码头及其附属设施，由产权人、经营者或者管理者负责；
> （十三）产权明晰的水域由产权人或者管理者负责；其他水域由所在地的乡（镇）人民政府、街道办事处、农场管理委员会、村（居）民委员会负责；
> （十四）航道由航道管理机构负责；
> （十五）农村集中式饮水水源地由受益人集体负责。

[第 30 条 · 乡村清洁责任区 · 查看 Lean 形式化](临沧市城乡清洁条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁责任区。按照场所类别对应清洁责任主体 -/
def ruralCleaningResponsibility : String → String
  | "乡镇政府所在地集镇及农村集贸市场" => "乡镇政府、街道办事处"
  | "农村村庄" => "村委会和村民小组"
  | "国有林场、农场" => "管理机构"
  | "农村集体土地和山林" => "产权人、经营者或者管理者"
  | "一般旅游景区及自然保护区" => "管理机构"
  | "自然形成且无管理机构的景区" => "所在地乡镇政府"
  | "乡镇街道农场公共区域" => "乡镇政府、街道办事处、农场管理委员会"
  | "行政村及自然村公共区域" => "村委会、村民小组"
  | "寺观庙宇教堂公墓" => "管理者"
  | "国道省道县道及用地" => "公路管理、公路路政、交通运输等主管部门"
  | "乡道及用地" => "乡镇政府"
  | "村道及用地" => "村委会、村民小组"
  | "社会投资建设道路" => "产权人或者受益者"
  | "高等级公路服务区等交通设施" => "产权人、经营者或者管理者"
  | "产权明晰的水域" => "产权人或者管理者"
  | "其他水域" => "所在地乡镇政府、街道办事处、农场管理委员会、村居民委员会"
  | "航道" => "航道管理机构"
  | "农村集中式饮水水源地" => "受益人集体"
  | _ => "不适用"

theorem ruralCleaningResponsibilityFirstCase : ruralCleaningResponsibility "乡镇政府所在地集镇及农村集贸市场" = "乡镇政府、街道办事处" := by decide

example : ruralCleaningResponsibility "农村集中式饮水水源地" = "受益人集体" := by decide
example : ruralCleaningResponsibility "未列举情形" = "不适用" := by decide
```

</details>

> 第三十四条　市、县（区）农业农村行政主管部门应当会同有关部门科学制定畜禽产业发展规划，鼓励发展人畜分离、集中圈养、种养结合的健康生态环保养殖业。
> 规模化畜禽养殖场（区）、畜禽屠宰场（户）选址应当符合防疫条件，粪便应当进行无害化处理，污水应当达标排放。

[第 34 条 · 畜禽产业规划及环境要求 · 查看 Lean 形式化](临沧市城乡清洁条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽产业规划及环境要求。市、县区农业农村行政主管部门会同有关部门制定规划；就规模化养殖和屠宰场所核验粪便无害化处理及污水达标排放 -/
def livestockWasteRequirements (manureTreatedHarmlessly dischargeMeetsStandards : Bool) : Bool :=
  manureTreatedHarmlessly && dischargeMeetsStandards

theorem livestockWasteRequirementsMet :
    livestockWasteRequirements true true = true := by decide

example : livestockWasteRequirements true true = true := by decide
example : livestockWasteRequirements false true = false := by decide
```

</details>

> 第四十三条　违反本条例第二十九条第四项、第三十七条规定的，由有关执法机构依照《中华人民共和国水污染防治法》等法律法规的规定予以处罚。

[第 43 条 · 处罚转致 · 查看 Lean 形式化](临沧市城乡清洁条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚转致。违反第二十九条第四项或第三十七条，由有关执法机构依水污染防治法等规定处罚 -/
def cleaningPenaltyReferrals : String → String
  | "第二十九条第四项" => "有关执法机构依法处罚"
  | "第三十七条" => "有关执法机构依法处罚"
  | _ => "不适用"

theorem cleaningPenaltyReferralsFirstCase : cleaningPenaltyReferrals "第二十九条第四项" = "有关执法机构依法处罚" := by decide

example : cleaningPenaltyReferrals "第三十七条" = "有关执法机构依法处罚" := by decide
example : cleaningPenaltyReferrals "未列举情形" = "不适用" := by decide
```

</details>

> 第四十五条　工业、建筑、医疗、屠宰、生物制品制造等单位产生的废弃物，按照有关法律法规处理。

[第 45 条 · 废弃物处理的法律适用 · 查看 Lean 形式化](临沧市城乡清洁条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃物处理的法律适用。就工业及建筑废弃物转致有关法律法规 -/
def wasteDisposalReferral : String → String
  | "工业单位废弃物" => "按照有关法律法规处理"
  | "建筑单位废弃物" => "按照有关法律法规处理"
  | _ => "不适用"

theorem wasteDisposalReferralFirstCase : wasteDisposalReferral "工业单位废弃物" = "按照有关法律法规处理" := by decide

example : wasteDisposalReferral "建筑单位废弃物" = "按照有关法律法规处理" := by decide
example : wasteDisposalReferral "未列举情形" = "不适用" := by decide
```

</details>

> 第四十七条　本条例自公布之日起施行。

[第 47 条 · 施行日期 · 查看 Lean 形式化](临沧市城乡清洁条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。原文规定自公布之日起施行，以档案公布日为起点 -/
def reachedCommencement (dateCode : Nat) : Bool :=
  decide (20181212 ≤ dateCode)

theorem commencementBoundary :
    reachedCommencement 20181212 = true ∧ reachedCommencement 20181211 = false := by decide

example : reachedCommencement 20181212 = true := by decide
example : reachedCommencement 20181211 = false := by decide
```

</details>

### [临沧市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c)

索引公布日 2019-10-21，施行日 2020-01-01。

> 第三条　城市绿化坚持生态优先、因地制宜、科学规划、建管并重、突出特色、公众参与的原则。

[第 3 条 · 城市绿化原则 · 查看 Lean 形式化](临沧市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化原则。城市绿化应同时遵循条文列明的六项原则。 -/
def followsGreeningPrinciples (ecology localConditions planning constructionAndMaintenance character publicParticipation : Bool) : Bool :=
  ecology && localConditions && planning && constructionAndMaintenance && character && publicParticipation

theorem greening_requires_public_participation (ecology localConditions planning constructionAndMaintenance character : Bool) :
    followsGreeningPrinciples ecology localConditions planning constructionAndMaintenance character false = false := by
  simp [followsGreeningPrinciples]

example : followsGreeningPrinciples true true true true true true = true := rfl
example : followsGreeningPrinciples true true true true false true = false := rfl
```

</details>

### [临沧市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766)

索引公布日 2025-09-28，施行日 2025-12-01。

> 第四条　市、县（区）精神文明建设工作机构统筹推进本行政区域内文明行为促进工作，具体负责本行政区域内文明行为促进工作的指导、组织、协调、督促检查等。

[第 4 条 · 文明行为促进工作的机构和属地 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的机构和属地。市级或县（区）级精神文明建设工作机构负责本行政区域内的指导、组织、协调及督促检查。 -/
def handlesCivilizationWork (municipalInstitution countyOrDistrictInstitution withinJurisdiction : Bool) : Bool :=
  (municipalInstitution || countyOrDistrictInstitution) && withinJurisdiction

theorem civilization_duties_require_local_jurisdiction (municipalInstitution countyOrDistrictInstitution : Bool) :
    handlesCivilizationWork municipalInstitution countyOrDistrictInstitution false = false := by
  simp [handlesCivilizationWork]

example : handlesCivilizationWork false true true = true := rfl
example : handlesCivilizationWork false false true = false := rfl
```

</details>

> 第十一条　倡导、遵守下列社区文明行为规范：
> （一）配合社区工作者、物业服务机构依法依规开展服务和管理工作，参与社区公益活动，共建文明社区；
> （二）不私搭乱建，不私拉电线、网线，不向建筑物外抛掷物品，不在建筑物的阳台外、窗外等公共空间吊挂物品，不在公共区域堆放杂物、晾晒衣物、饲养畜禽、种植花草和农作物；
> （三）规范停放车辆，不在绿地、他人依法拥有独立使用权的车位和车库门口停车，不设置车挡、地锁或者其他障碍物占用公共停车泊位，不占用消防车通道、疏散通道、安全出口、盲道，不妨碍道路通行；
> （四）电动车不进入电梯并在指定区域充电；
> （五）装修房屋或者进行娱乐、健身等活动不影响他人正常学习、生活。

[第 11 条 · 社区公益及服务管理配合 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区公益及服务管理配合。第一项并列倡导配合社区工作者及物业服务机构依法依规开展工作和参与社区公益活动。 -/
def followsCommunityParticipationStandard (cooperatesWithCommunityWorkers cooperatesWithLawfulPropertyServices joinsPublicWelfare : Bool) : Bool :=
  cooperatesWithCommunityWorkers && cooperatesWithLawfulPropertyServices && joinsPublicWelfare

theorem community_standard_requires_property_cooperation (cooperatesWithCommunityWorkers joinsPublicWelfare : Bool) :
    followsCommunityParticipationStandard cooperatesWithCommunityWorkers false joinsPublicWelfare = false := by
  simp [followsCommunityParticipationStandard]

example : followsCommunityParticipationStandard true true true = true := rfl
example : followsCommunityParticipationStandard true true false = false := rfl
```

</details>

> 第十四条　倡导、遵守下列维护医疗秩序行为规范：
> （一）尊重医务人员，遵守诊疗秩序，配合诊疗活动；
> （二）恪守医德，尊重患者，保障患者权益，保护患者隐私；
> （三）强化医患沟通，通过合法途径解决医患纠纷。

[第 14 条 · 医患纠纷的处理途径 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医患纠纷的处理途径。第三项倡导强化医患沟通，并通过合法途径解决医患纠纷。 -/
def followsDisputeResolutionStandard (improvesCommunication usesLawfulChannel : Bool) : Bool :=
  improvesCommunication && usesLawfulChannel

theorem dispute_standard_requires_lawful_channel (improvesCommunication : Bool) :
    followsDisputeResolutionStandard improvesCommunication false = false := by
  simp [followsDisputeResolutionStandard]

example : followsDisputeResolutionStandard true true = true := rfl
example : followsDisputeResolutionStandard false true = false := rfl
```

</details>

> 第十五条　倡导、遵守下列文明出行行为规范：
> （一）驾乘机动车礼让行人，文明使用车灯，不乱鸣喇叭和随意变更车道、调头，不向车窗外抛洒物品，通过积水、泥泞、易扬尘等路段减速慢行；
> （二）行人不随意横穿道路、翻越或者倚坐道路隔离设施，通过交叉路口或者人行横道时不使用移动电话、不浏览电子设备；
> （三）乘坐公共交通工具自觉排队，先下后上，主动为老、弱、病、残、孕、携带婴幼儿和其他有需要的乘客让座，不得霸座或者强迫他人让座；
> （四）骑乘摩托车、电动自行车佩戴安全头盔，不加装遮阳伞、雨棚等妨碍安全行车的装置；
> （五）规范使用共享交通工具，不损毁、污染，不乱停乱放；
> （六）公交车、出租车（含网约车）驾驶员应当规范停靠、文明待客，不甩客、欺客、宰客、拒载；
> （七）按照规定使用机动车音响器材、喇叭等声响装置，不以轰鸣、疾驶等方式驾驶。

[第 15 条 · 乘坐公共交通工具的排队和让座秩序 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乘坐公共交通工具的排队和让座秩序。第三项要求自觉排队、先下后上、主动向有需要的乘客让座，并且不霸座、不强迫他人让座。 -/
def followsTransitPassengerStandard (queues alightingFirst offersSeatWhenNeeded occupiesAnothersSeat coercesSeatYielding : Bool) : Bool :=
  queues && alightingFirst && offersSeatWhenNeeded && !occupiesAnothersSeat && !coercesSeatYielding

theorem transit_standard_excludes_coerced_seat_yielding (queues alightingFirst offersSeatWhenNeeded occupiesAnothersSeat : Bool) :
    followsTransitPassengerStandard queues alightingFirst offersSeatWhenNeeded occupiesAnothersSeat true = false := by
  simp [followsTransitPassengerStandard]

example : followsTransitPassengerStandard true true true false false = true := rfl
example : followsTransitPassengerStandard true false true false false = false := rfl
```

</details>

> 第十七条　倡导、遵守下列网络文明行为规范：
> （一）文明上网，抵制网络谣言和不良信息；
> （二）文明互动，理性表达，拒绝网络暴力；
> （三）传播正能量，弘扬真善美，共建清朗网络空间。

[第 17 条 · 网络互动规范 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络互动规范。第二项将文明互动、理性表达和拒绝网络暴力列为并列要求。 -/
def followsOnlineInteractionStandard (civilInteraction rationalExpression rejectsOnlineAbuse : Bool) : Bool :=
  civilInteraction && rationalExpression && rejectsOnlineAbuse

theorem online_interaction_requires_rejecting_abuse (civilInteraction rationalExpression : Bool) :
    followsOnlineInteractionStandard civilInteraction rationalExpression false = false := by
  simp [followsOnlineInteractionStandard]

example : followsOnlineInteractionStandard true true true = true := rfl
example : followsOnlineInteractionStandard true false true = false := rfl
```

</details>

> 第二十二条　倡导和鼓励下列社会互助文明行为：
> （一）见义勇为、救死扶伤、紧急救助、扶弱济困；
> （二）无偿献血，依法自愿捐献造血干细胞、遗体及人体组织器官；
> （三）参加扶老、助残、救孤、恤病、优抚、助学、赈灾等慈善公益活动；
> （四）参与社会治理、环境保护、社区建设等志愿服务活动。

[第 22 条 · 列举的社会互助志愿服务 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的社会互助志愿服务。第四项列举社会治理、环境保护和社区建设等志愿服务作为倡导和鼓励的社会互助行为。 -/
def isListedVolunteerService (socialGovernance environmentalProtection communityBuilding : Bool) : Bool :=
  socialGovernance || environmentalProtection || communityBuilding

theorem environmental_volunteering_is_listed (socialGovernance communityBuilding : Bool) :
    isListedVolunteerService socialGovernance true communityBuilding = true := by
  simp [isListedVolunteerService]

example : isListedVolunteerService false false true = true := rfl
example : isListedVolunteerService false false false = false := rfl
```

</details>

> 第二十九条　机场、车站、政务大厅、医疗机构、大型商场、旅游景区等公共场所应当按照规定配备母婴室，设置无障碍通道、无障碍厕位等便利设施。

[第 29 条 · 公共场所便利设施 · 查看 Lean 形式化](临沧市文明行为促进条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所便利设施。适用规定的公共场所应按规定配备母婴室，设置无障碍通道和无障碍厕位等设施。 -/
def meetsListedPublicFacilityRequirements (coveredPublicPlace nursingRoom accessibleRoute accessibleToilet : Bool) : Bool :=
  !coveredPublicPlace || (nursingRoom && accessibleRoute && accessibleToilet)

theorem public_facilities_require_accessible_toilet (nursingRoom accessibleRoute : Bool) :
    meetsListedPublicFacilityRequirements true nursingRoom accessibleRoute false = false := by
  simp [meetsListedPublicFacilityRequirements]

example : meetsListedPublicFacilityRequirements true true true true = true := rfl
example : meetsListedPublicFacilityRequirements true true false true = false := rfl
```

</details>

### [临沧市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421)

索引公布日 2023-12-05，施行日 2024-01-01。

> 第一条　为了加强生态文明建设，强化河道管理，规范河道采砂，保持河势稳定，保障防洪、供水、航运和基础设施安全，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](临沧市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举河道采砂管理的生态、河势和公共安全目标 -/
def riverSandPurpose : String → String
  | "加强生态文明建设" => "立法目的"
  | "强化河道管理" => "立法目的"
  | "规范河道采砂" => "立法目的"
  | "保持河势稳定" => "立法目的"
  | "保障防洪安全" => "立法目的"
  | "保障供水安全" => "立法目的"
  | "保障航运安全" => "立法目的"
  | "保障基础设施安全" => "立法目的"
  | _ => "不适用"

theorem riverSandPurposeFirstCase : riverSandPurpose "加强生态文明建设" = "立法目的" := by decide

example : riverSandPurpose "保障基础设施安全" = "立法目的" := by decide
example : riverSandPurpose "未列举情形" = "不适用" := by decide
```

</details>

> 第六条　县（区）人民政府全面统筹河道采砂管理联合执法检查工作，组织水务、公安、自然资源、生态环境、交通运输、农业农村、应急管理、市场监管、林业和草原、税务等部门，共同对河道采砂中开采、运输、销售等活动开展执法检查，查处违法违规采砂行为，维护河道采砂秩序。

[第 6 条 · 联合执法检查 · 查看 Lean 形式化](临沧市河道采砂管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合执法检查。县区政府统筹联合检查，检查涵盖开采、运输、销售 -/
def sandInspection : String → String
  | "开采" => "县区政府统筹联合检查"
  | "运输" => "县区政府统筹联合检查"
  | "销售" => "县区政府统筹联合检查"
  | _ => "不适用"

theorem sandInspectionFirstCase : sandInspection "开采" = "县区政府统筹联合检查" := by decide

example : sandInspection "销售" = "县区政府统筹联合检查" := by decide
example : sandInspection "未列举情形" = "不适用" := by decide
```

</details>

> 第十条　河道采砂规划确定的可采区或者可采期内出现影响河势稳定、防洪安全、通航安全、生态环境等重大事件，应当按照县（区）人民政府水行政主管部门的要求采取暂停采砂等应急管理措施。
> 前款规定的情形消除后，县（区）人民政府水行政主管部门应当及时解除应急管理措施。

[第 10 条 · 应急管理措施 · 查看 Lean 形式化](临沧市河道采砂管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急管理措施。可采区或可采期内发生影响所列事项的重大事件时，按水行政主管部门要求采取应急管理措施；前述情形消除后，主管部门及时解除措施 -/
def mustTakeSandEmergencyMeasures (inMiningZone inMiningPeriod majorImpact : Bool) : Bool :=
  (inMiningZone || inMiningPeriod) && majorImpact

theorem mustTakeSandEmergencyMeasuresSatisfied : mustTakeSandEmergencyMeasures false true true = true := by decide

example : mustTakeSandEmergencyMeasures false true true = true := by decide
example : mustTakeSandEmergencyMeasures true true false = false := by decide

def mustLiftSandEmergencyMeasures (measuresInPlace triggeringCircumstancesEnded : Bool) : Bool :=
  measuresInPlace && triggeringCircumstancesEnded

example : mustLiftSandEmergencyMeasures true true = true := by decide
example : mustLiftSandEmergencyMeasures true false = false := by decide
```

</details>

### [临沧市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第一条　为了加强爱国卫生工作，改善环境卫生，预防控制疾病，倡导文明健康绿色环保生活方式，提高人民群众健康素养和健康水平，推进健康临沧建设，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](临沧市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举爱国卫生工作的环境卫生、生活方式和健康素养等目标 -/
def publicHygienePurpose : String → String
  | "加强爱国卫生工作" => "立法目的"
  | "改善环境卫生" => "立法目的"
  | "倡导文明健康绿色环保生活方式" => "立法目的"
  | "提高人民群众健康素养" => "立法目的"
  | "提高人民群众健康水平" => "立法目的"
  | "推进健康临沧建设" => "立法目的"
  | _ => "不适用"

theorem publicHygienePurposeFirstCase : publicHygienePurpose "加强爱国卫生工作" = "立法目的" := by decide

example : publicHygienePurpose "推进健康临沧建设" = "立法目的" := by decide
example : publicHygienePurpose "未列举情形" = "不适用" := by decide
```

</details>

> 第九条　市、县（区）人民政府应当制定实施健康教育与健康促进工作规划，并做好以下工作：
> （一）健全健康教育工作网络，建设健康支持性环境，推进健康细胞建设；
> （二）建设全民健身场地设施，构建全民健身公共服务体系，推广普及群众性体育活动；
> （三）督促用人单位开展职工职业健康教育，组织职工定期体检和开展体育健身活动；
> （四）开展健康知识宣传教育，加强健康管理，提高健康素养，养成良好的个人卫生习惯；
> （五）组织开展吸烟危害科普和控制吸烟宣传教育，禁止吸烟的公共场所、区域按照国家和省有关规定执行。

[第 9 条 · 健康教育与健康促进规划 · 查看 Lean 形式化](临沧市爱国卫生工作条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康教育与健康促进规划。市县区政府制定实施规划，列举健康教育、健身公共服务及宣传职责 -/
def healthPromotionDuty : String → String
  | "健全健康教育工作网络" => "市县区政府工作事项"
  | "建设健康支持性环境" => "市县区政府工作事项"
  | "推进健康细胞建设" => "市县区政府工作事项"
  | "建设全民健身场地设施" => "市县区政府工作事项"
  | "构建全民健身公共服务体系" => "市县区政府工作事项"
  | "推广普及群众性体育活动" => "市县区政府工作事项"
  | "督促用人单位开展职工职业健康教育" => "市县区政府工作事项"
  | "督促用人单位组织职工定期体检" => "市县区政府工作事项"
  | "督促用人单位组织职工开展体育健身活动" => "市县区政府工作事项"
  | "开展健康知识宣传教育" => "市县区政府工作事项"
  | "加强健康管理" => "市县区政府工作事项"
  | "提高健康素养" => "市县区政府工作事项"
  | "养成良好的个人卫生习惯" => "市县区政府工作事项"
  | "开展吸烟危害科普" => "市县区政府工作事项"
  | "开展控制吸烟宣传教育" => "市县区政府工作事项"
  | _ => "不适用"

theorem healthPromotionDutyFirstCase : healthPromotionDuty "健全健康教育工作网络" = "市县区政府工作事项" := by decide

example : healthPromotionDuty "开展控制吸烟宣传教育" = "市县区政府工作事项" := by decide
example : healthPromotionDuty "未列举情形" = "不适用" := by decide
```

</details>

### [临沧市网络餐饮服务食品安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6)

索引公布日 2025-09-28，施行日 2026-01-01。

> 第六条　第三方平台提供者和入网餐饮服务提供者，应当在经营活动主页面显著位置持续公示餐饮服务提供者的营业执照、食品经营许可证等信息，信息发生变更的，应当及时更新。

[第 6 条 · 平台和入网餐饮服务提供者的信息公示 · 查看 Lean 形式化](临沧市网络餐饮服务食品安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台和入网餐饮服务提供者的信息公示。第三方平台提供者与入网餐饮服务提供者须在经营活动主页面显著位置持续公示营业执照和食品经营许可证等信息，变更时及时更新。 -/
def meetsLicenseDisclosureRequirements (onMainBusinessPage prominent continuous businessLicenseShown foodPermitShown changed timelyUpdate : Bool) : Bool :=
  onMainBusinessPage && prominent && continuous && businessLicenseShown && foodPermitShown && (!changed || timelyUpdate)

theorem changed_licenses_require_timely_update (onMainBusinessPage prominent continuous businessLicenseShown foodPermitShown : Bool) :
    meetsLicenseDisclosureRequirements onMainBusinessPage prominent continuous businessLicenseShown foodPermitShown true false = false := by
  simp [meetsLicenseDisclosureRequirements]

example : meetsLicenseDisclosureRequirements true true true true true true true = true := rfl
example : meetsLicenseDisclosureRequirements true false true true true false false = false := rfl
```

</details>

> 第十五条　本规定自2026年1月1日起施行。

[第 15 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [临沧市鲁史古镇保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第三条　鲁史古镇的保护范围由核心保护区、建设控制区和风貌协调区组成，具体范围由凤庆县人民政府（以下简称县人民政府）划定、公布，并设立统一标志牌。

[第 3 条 · 保护范围的划定与公布 · 查看 Lean 形式化](临沧市鲁史古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围的划定与公布。凤庆县人民政府划定并公布包含三区的保护范围，并设立统一标志牌。 -/
def boundaryProcedureComplete (byFengqingGovernment coreZone constructionControlZone characterCoordinationZone delineated published uniformSigns : Bool) : Bool :=
  byFengqingGovernment && coreZone && constructionControlZone && characterCoordinationZone && delineated && published && uniformSigns

theorem boundary_procedure_requires_publication
    (byFengqingGovernment coreZone constructionControlZone characterCoordinationZone delineated uniformSigns : Bool) :
    boundaryProcedureComplete byFengqingGovernment coreZone constructionControlZone characterCoordinationZone delineated false uniformSigns = false := by
  simp [boundaryProcedureComplete]

example : boundaryProcedureComplete true true true true true true true = true := rfl
example : boundaryProcedureComplete false true true true true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [临沧市人民代表大会及其常务委员会立法条例](原文/临沧市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](临沧市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [7](临沧市人民代表大会及其常务委员会立法条例.lean#L27) · [8](临沧市人民代表大会及其常务委员会立法条例.lean#L42) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 29 条 · 可选决策程序](条文补录3101.lean#L54) · [第 30 条 · 可选办理方式](条文补录3101.lean#L68) · [31](临沧市人民代表大会及其常务委员会立法条例.lean#L56) · [第 32 条 · 报告报送要求](条文补录2401.lean#L24) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 35 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 37 条 · 过半数](条文补录101.lean#L26) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [41](临沧市人民代表大会及其常务委员会立法条例.lean#L73) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 期限余量](数值规则.lean#L11) · [44](临沧市人民代表大会及其常务委员会立法条例.lean#L86) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [第 46 条 · 日数余量](条文补录001.lean#L28) · [47](临沧市人民代表大会及其常务委员会立法条例.lean#L99) · [第 48 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 49 条 · 条件义务](条文补录401.lean#L28) · [第 50 条 · 数量下限](条文补录101.lean#L39) · [第 51 条 · 义务](行为规范001.lean#L16) · [第 52 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 56 条 · 义务](行为规范001.lean#L20) · [第 57 条 · 义务](行为规范001.lean#L24) · [58](临沧市人民代表大会及其常务委员会立法条例.lean#L114) |
| [临沧市南汀河保护管理条例](原文/临沧市南汀河保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 协助职责核对](条文补录2801.lean#L39) · [9](临沧市南汀河保护管理条例.lean#L11) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 协调关系核对](条文补录2701.lean#L12) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L41) · [第 17 条 · 禁止行为](条文补录001.lean#L41) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 20 条 · 条件义务](条文补录401.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L39) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L43) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L13) · [27](临沧市南汀河保护管理条例.lean#L26) · [第 28 条 · 分项禁止](条文补录301.lean#L14) · [第 29 条 · 数量下限](条文补录101.lean#L51) · [第 30 条 · 条件义务](条文补录401.lean#L67) · [第 31 条 · 组织实施主体](条文补录2201.lean#L12) · [第 32 条 · 分句条件义务](条文补录601.lean#L27) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 34 条 · 编制文件](条文补录1601.lean#L25) · [第 35 条 · 禁止行为](条文补录001.lean#L59) · [第 36 条 · 制定编制主体](条文补录2201.lean#L25) · [第 37 条 · 义务](行为规范001.lean#L47) · [第 38 条 · 全部条件](条文补录001.lean#L80) · [第 39 条 · 数量上限](条文补录101.lean#L63) · [第 40 条 · 分项义务](条文补录301.lean#L42) · [第 41 条 · 禁止行为](条文补录001.lean#L98) · [第 42 条 · 罚款区间](数值规则.lean#L24) · [第 43 条 · 罚款区间](条文补录001.lean#L114) · [第 44 条 · 罚款区间](条文补录001.lean#L134) · [第 45 条 · 罚款区间](条文补录001.lean#L150) · [第 46 条 · 罚款区间](条文补录001.lean#L168) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L51) · [第 50 条 · 何时开始施行](条文补录001.lean#L185) |
| [临沧市古茶树保护条例](原文/临沧市古茶树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 组织实施主体](条文补录2201.lean#L38) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [11](临沧市古茶树保护条例.lean#L11) · [第 12 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L39) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 禁止行为](条文补录001.lean#L198) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 18 条 · 并列两项任务](条文补录1101.lean#L52) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 罚款区间](条文补录001.lean#L219) · [第 22 条 · 罚款区间](数值规则.lean#L38) · [第 23 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L236) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 30 条 · 何时开始施行](条文补录14402.lean#L14) |
| [临沧市城乡清洁条例](原文/临沧市城乡清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](临沧市城乡清洁条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 分项义务](条文补录301.lean#L60) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 7 条 · 分项义务](条文补录301.lean#L81) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L58) · [第 12 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 13 条 · 并列义务](条文补录401.lean#L80) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 禁止](行为规范001.lean#L62) · [第 20 条 · 办理管理主体](条文补录2201.lean#L51) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L66) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 分项禁止](条文补录301.lean#L102) · [第 29 条 · 禁止行为](条文补录001.lean#L249) · [30](临沧市城乡清洁条例.lean#L30) · [第 31 条 · 可选办理方式](条文补录3101.lean#L82) · [第 32 条 · 可选办理方式](条文补录3101.lean#L96) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [34](临沧市城乡清洁条例.lean#L76) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 36 条 · 禁止行为](条文补录001.lean#L271) · [第 37 条 · 禁止行为](条文补录001.lean#L290) · [第 38 条 · 罚款区间](条文补录001.lean#L307) · [第 39 条 · 罚款区间](条文补录001.lean#L320) · [第 40 条 · 罚款区间](条文补录001.lean#L335) · [第 41 条 · 罚款区间](条文补录001.lean#L351) · [第 42 条 · 罚款区间](数值规则.lean#L51) · [43](临沧市城乡清洁条例.lean#L91) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L52) · [45](临沧市城乡清洁条例.lean#L106) · [第 46 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [47](临沧市城乡清洁条例.lean#L121) |
| [临沧市城市绿化管理条例](原文/临沧市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [3](临沧市城市绿化管理条例.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主体权利行使](条文补录901.lean#L51) · [第 7 条 · 会同办理](条文补录1201.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 9 条 · 义务与禁止](条文补录601.lean#L53) · [第 10 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 会同办理](条文补录1201.lean#L39) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 日数余量](条文补录001.lean#L365) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 义务](行为规范001.lean#L73) · [第 19 条 · 分句条件义务](条文补录601.lean#L66) · [第 20 条 · 禁止](行为规范001.lean#L77) · [第 21 条 · 禁止](行为规范001.lean#L81) · [第 22 条 · 并列行为核对](条文补录2301.lean#L68) · [第 23 条 · 工作日数余量](条文补录001.lean#L380) · [第 24 条 · 禁止行为](条文补录001.lean#L396) · [第 25 条 · 须事先取得批准](条文补录1301.lean#L13) · [第 26 条 · 罚款区间](条文补录001.lean#L415) · [第 27 条 · 罚款区间](条文补录001.lean#L428) · [第 28 条 · 罚款区间](数值规则.lean#L66) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 30 条 · 限期指令核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L441) · [第 32 条 · 罚款区间](条文补录001.lean#L454) · [第 33 条 · 罚款区间](条文补录001.lean#L470) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 37 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 38 条 · 何时开始施行](条文补录001.lean#L485) |
| [临沧市文明行为促进条例](原文/临沧市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [4](临沧市文明行为促进条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [11](临沧市文明行为促进条例.lean#L26) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L63) · [14](临沧市文明行为促进条例.lean#L46) · [15](临沧市文明行为促进条例.lean#L64) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L80) · [17](临沧市文明行为促进条例.lean#L86) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L131) · [22](临沧市文明行为促进条例.lean#L104) · [第 23 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [29](临沧市文明行为促进条例.lean#L123) · [第 30 条 · 选项和义务分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 同句分段核对权利与义务](条文补录14801.lean#L12) · [第 33 条 · 法律法规转致](条文补录1001.lean#L91) · [第 34 条 · 罚款区间](数值规则.lean#L79) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 何时开始施行](条文补录001.lean#L498) |
| [临沧市河道采砂管理条例](原文/临沧市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421) | 25 | [1](临沧市河道采砂管理条例.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L88) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [6](临沧市河道采砂管理条例.lean#L32) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 并列义务](条文补录401.lean#L132) · [10](临沧市河道采砂管理条例.lean#L48) · [第 11 条 · 统筹协调职责核对](条文补录2801.lean#L65) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 并列依据核对](条文补录2301.lean#L82) · [第 14 条 · 分项义务](条文补录301.lean#L120) · [第 15 条 · 数量上限](条文补录101.lean#L74) · [第 16 条 · 编制文件](条文补录1601.lean#L129) · [第 17 条 · 义务](行为规范001.lean#L92) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 19 条 · 禁止行为](条文补录001.lean#L511) · [第 20 条 · 罚款区间](数值规则.lean#L92) · [第 21 条 · 罚款区间](条文补录001.lean#L532) · [第 22 条 · 罚款区间](条文补录001.lean#L547) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 24 条 · 法律法规转致](条文补录1001.lean#L143) · [第 25 条 · 何时开始施行](条文补录001.lean#L561) |
| [临沧市爱国卫生工作条例](原文/临沧市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a) | 33 | [1](临沧市爱国卫生工作条例.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 6 条 · 清单职责适用](条文补录2001.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L65) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [9](临沧市爱国卫生工作条例.lean#L30) · [第 10 条 · 义务](行为规范001.lean#L99) · [第 11 条 · 义务](行为规范001.lean#L103) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 职责分工事项](条文补录801.lean#L56) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L107) · [第 19 条 · 义务](行为规范001.lean#L111) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L115) · [第 22 条 · 义务](行为规范001.lean#L119) · [第 23 条 · 义务](行为规范001.lean#L123) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L127) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 29 条 · 罚款区间](数值规则.lean#L105) · [第 30 条 · 限期指令核对](条文补录2601.lean#L26) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 32 条 · 法律法规转致](条文补录1001.lean#L169) · [第 33 条 · 何时开始施行](条文补录001.lean#L574) |
| [临沧市网络餐饮服务食品安全管理规定](原文/临沧市网络餐饮服务食品安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6) | 15 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 工作日数余量](条文补录001.lean#L587) · [6](临沧市网络餐饮服务食品安全管理规定.lean#L11) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 及时办理](条文补录1201.lean#L52) · [第 9 条 · 分句条件义务](条文补录601.lean#L79) · [第 10 条 · 分项义务](条文补录301.lean#L158) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 12 条 · 主体许可行为](条文补录901.lean#L64) · [第 13 条 · 法律法规转致](条文补录1001.lean#L182) · [第 14 条 · 罚款区间](条文补录001.lean#L601) · [15](施行日期.lean#L1) |
| [临沧市鲁史古镇保护条例](原文/临沧市鲁史古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](临沧市鲁史古镇保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 组织活动](条文补录1701.lean#L38) · [第 11 条 · 规划方案核对](条文补录1401.lean#L52) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 13 条 · 协调关系核对](条文补录2701.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L134) · [第 15 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 17 条 · 禁止行为](条文补录001.lean#L677) · [第 18 条 · 禁止行为](条文补录001.lean#L699) · [第 19 条 · 分项禁止](条文补录301.lean#L192) · [第 20 条 · 罚款区间](条文补录001.lean#L716) · [第 21 条 · 罚款区间](数值规则.lean#L131) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 24 条 · 义务](行为规范001.lean#L138) · [第 25 条 · 何时开始施行](条文补录001.lean#L729) |
| [临沧市集中式饮用水水源地保护条例](原文/临沧市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L176) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 11 条 · 制定编制主体](条文补录2201.lean#L64) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 并列两项任务](条文补录1101.lean#L78) · [第 14 条 · 层级履行核对](条文补录4701.lean#L58) · [第 15 条 · 分句条件义务](条文补录601.lean#L105) · [第 16 条 · 普遍禁止](条文补录701.lean#L53) · [第 17 条 · 禁止行为](条文补录001.lean#L614) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 禁止行为](条文补录001.lean#L631) · [第 20 条 · 标准规范核对](条文补录1401.lean#L39) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 周期办理](条文补录1201.lean#L65) · [第 24 条 · 并列义务](条文补录401.lean#L145) · [第 25 条 · 制定文件](条文补录1601.lean#L181) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L195) · [第 27 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L647) · [第 29 条 · 罚款区间](数值规则.lean#L118) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 31 条 · 何时开始施行](条文补录001.lean#L664) |
