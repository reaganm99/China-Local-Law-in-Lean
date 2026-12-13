# 巴音郭楞蒙古自治州地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 530 / 530 个可计条号，其中 517 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd)

按索引 2025-04-16 公布版本，2025-04-16 施行。

> 第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [巴音郭楞蒙古自治州人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4)

索引公布日 2024-06-12，施行日 2024-06-12。

> 第三条　自治州人民代表大会行使职权，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，贯彻落实习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一。
> 自治州人民代表大会议事活动，坚持以人民为中心，坚持和发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权。

[第 3 条 · 第三条第二款 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条第二款。议事活动实行民主集中制，充分发扬民主，集体行使职权。 -/
def deliberationPrinciplesRule (democraticCentralism fullDemocracy collectiveExercise : Bool) : Bool :=
  democraticCentralism && fullDemocracy && collectiveExercise

theorem deliberationPrinciples : deliberationPrinciplesRule true true false = false := by
  decide

example : deliberationPrinciplesRule true true true = true := by decide
example : deliberationPrinciplesRule false true true = false := by decide
```

</details>

> 第二十二条　自治州人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。

[第 22 条 · 第二十二条 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条。会议运用现代信息技术推进资料电子化，以网络视频等方式服务代表履职。 -/
def meetingTechnologyRule (digitization video otherTechnologyService : Bool) : Bool :=
  digitization && (video || otherTechnologyService)

theorem meetingTechnology : meetingTechnologyRule true false true = true := by
  decide

example : meetingTechnologyRule true true false = true := by decide
example : meetingTechnologyRule true false false = false := by decide
```

</details>

> 第三十七条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，自治州人民政府应当将调整方案提请自治州人民代表大会常务委员会审查和批准。

[第 37 条 · 第三十七条 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条。经大会批准的计划或预算在执行中必须部分调整时，州人民政府应将调整方案提请常委会审查和批准。 -/
def adjustmentSubmissionRule (plan budget approved inExecution partialAdjustmentRequired : Bool) : Bool :=
  (plan || budget) && approved && inExecution && partialAdjustmentRequired

theorem adjustmentSubmission : adjustmentSubmissionRule true false true true true = true ∧ adjustmentSubmissionRule false true true true true = true := by
  decide

example : adjustmentSubmissionRule true false true true true = true := by decide
example : adjustmentSubmissionRule true false true true false = false := by decide
```

</details>

> 第四十七条　自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。

[第 47 条 · 第四十七条 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十七条。代表辞职请求获接受时，其担任的常委会或专门委员会组成人员职务相应终止。 -/
def committeeOfficeTerminationRule (resignationAccepted standingCommittee specialCommittee : Bool) : Bool :=
  resignationAccepted && (standingCommittee || specialCommittee)

theorem committeeOfficeTermination : committeeOfficeTerminationRule true true false = true ∧ committeeOfficeTerminationRule true false true = true := by
  decide

example : committeeOfficeTerminationRule true false true = true := by decide
example : committeeOfficeTerminationRule false true true = false := by decide
```

</details>

> 第六十条　自治州人民代表大会会议使用国家通用语言文字和蒙古、维吾尔语言文字。

[第 60 条 · 第六十条 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十条。大会会议使用国家通用语言文字、蒙古语言文字和维吾尔语言文字。 -/
def meetingLanguagesRule (nationalCommon mongolian uyghur : Bool) : Bool :=
  nationalCommon && mongolian && uyghur

theorem meetingLanguages : meetingLanguagesRule true true false = false := by
  decide

example : meetingLanguagesRule true true true = true := by decide
example : meetingLanguagesRule true false true = false := by decide
```

</details>

### [巴音郭楞蒙古自治州农田防护林建设保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5)

索引公布日 2023-04-19，施行日 2023-04-19。

> 第五条　自治州林业和草原部门、县（市）人民政府确定的主管部门（以下统称林业和草原部门）负责农田防护林的建设保护指导和管理监督；农业农村、水利、自然资源、交通运输、财政、生态环境、气象、电力等部门依照各自职责做好农田防护林建设保护工作。

[第 5 条 · 农田防护林部门的主管权限 · 查看 Lean 形式化](巴音郭楞蒙古自治州农田防护林建设保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田防护林部门的主管权限。州林草部门与县市政府确定的主管部门指导并监督防护林建设保护 -/
def farmlandShelterbeltDepartmentDuties (prefectureForestryDepartment countyDesignatedDepartment farmlandShelterbelt developmentGuidance conservationSupervision : Bool) : Bool :=
  (prefectureForestryDepartment || countyDesignatedDepartment) && farmlandShelterbelt && (developmentGuidance || conservationSupervision)

theorem farmlandShelterbeltDepartmentDutiesBoundary :
    farmlandShelterbeltDepartmentDuties true true true true true = true ∧ farmlandShelterbeltDepartmentDuties true true false true true = false := by decide

example : farmlandShelterbeltDepartmentDuties true true true true true = true := by decide
example : farmlandShelterbeltDepartmentDuties true true false true true = false := by decide
```

</details>

> 第七条　林业和草原部门负责制定本行政区域内农田防护林建设专项规划。农田防护林建设专项规划应当与国土空间规划、生态环境保护规划、高标准农田建设规划、用水总量控制方案等相衔接。

[第 7 条 · 农田防护林专项规划衔接 · 查看 Lean 形式化](巴音郭楞蒙古自治州农田防护林建设保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田防护林专项规划衔接。专项规划须与国土空间规划、生态环境保护规划、高标准农田建设规划和用水总量控制方案等相衔接。 -/
def listedPlanAlignment (landSpace ecology highStandardFarmland waterControl : Bool) : Bool :=
  landSpace && ecology && highStandardFarmland && waterControl

theorem listedPlanAlignmentRequiresWaterControl :
    listedPlanAlignment true true true false = false := by decide

example : listedPlanAlignment true true true true = true := by decide
example : listedPlanAlignment true false true true = false := by decide
```

</details>

> 第八条　对依法取得土地使用权的农田，在规划划定的农田防护林用地范围内营造的防护林，由县（市）人民政府不动产登记机构予以登记造册，核发证书，确认林木所有权。
> 国有土地上的农田防护林，土地使用者应当按照农田防护林专项规划的时间、地点、面积、林种、标准完成营造、更新和管护。
> 集体土地上的农田防护林，土地承包经营者应当与集体经济组织签订农田防护林建设管护合同，完成农田防护林的营造、更新和管护。

[第 8 条 · 农田防护林林木所有权登记 · 查看 Lean 形式化](巴音郭楞蒙古自治州农田防护林建设保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田防护林林木所有权登记。对依法取得土地使用权的农田，在规划划定的用地范围内营造的防护林，由县（市）人民政府不动产登记机构登记造册并核证确认林木所有权。 -/
def treeRegistrationApplies (lawfulFarmlandUse withinDesignatedArea forestEstablished : Bool) : Bool :=
  lawfulFarmlandUse && withinDesignatedArea && forestEstablished

theorem treeRegistrationRequiresEstablishedForest :
    treeRegistrationApplies true true false = false := by decide

example : treeRegistrationApplies true true true = true := by decide
example : treeRegistrationApplies true false true = false := by decide
```

</details>

### [巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11)

索引公布日 2020-12-14，施行日 2021-01-01。

> 第三条　在博斯腾湖周边县及焉耆垦区团（镇）区域（以下简称博斯腾湖周边区域）内从事开发建设、生产经营的单位和个人应当遵守本条例。

[第 3 条 · 第三条适用范围 · 查看 Lean 形式化](巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条适用范围。在博斯腾湖周边县及焉耆垦区团（镇）内从事开发建设或生产经营的单位和个人应遵守条例。 -/
def lakeOrdinanceApplicabilityRule (surroundingCounty yanqiRegimentTown construction business : Bool) : Bool :=
  (surroundingCounty || yanqiRegimentTown) && (construction || business)

theorem lakeOrdinanceApplicability : lakeOrdinanceApplicabilityRule true false true false = true ∧ lakeOrdinanceApplicabilityRule false true false true = true := by
  decide

example : lakeOrdinanceApplicabilityRule false true false true = true := by decide
example : lakeOrdinanceApplicabilityRule false false true true = false := by decide
```

</details>

> 第二十二条　机动船舶应当采取防止污染物渗漏、溢流或者散落的措施，及时回收残油、废油，防止油类或者其他有害物质造成水污染。

[第 22 条 · 第二十二条污染防治义务 · 查看 Lean 形式化](巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条污染防治义务。机动船舶须采取措施防止污染物渗漏、溢流、散落，及时回收残油和废油。 -/
def vesselPollutionDutyRule (preventLeaks preventOverflow preventSpillage collectResidualOil collectWasteOil : Bool) : Bool :=
  preventLeaks && preventOverflow && preventSpillage && collectResidualOil && collectWasteOil

theorem vesselPollutionDuty : vesselPollutionDutyRule true true true true false = false := by
  decide

example : vesselPollutionDutyRule true true true true true = true := by decide
example : vesselPollutionDutyRule true true true false true = false := by decide
```

</details>

### [巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8)

索引公布日 2024-10-17，施行日 2024-11-01。

> 第四条　居民住宅区应当保持消防车通道畅通，停车位不能满足停车需求的，可以依法采取改建、扩建等方式增加停车位。因客观条件无法增加停车位的，县（市）人民政府应当就近组织建设公共停车场，公安机关会同住房和城乡建设等部门可以根据道路条件设置道路潮汐停车位。

[第 4 条 · 停车位增设及公共停车场建设部分 · 查看 Lean 形式化](巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车位增设及公共停车场建设部分。停车位不足时依据能否增设确定适用路径 -/
def mustOrganizeNearbyPublicParking (shortage objectivelyBlocked : Bool) : Bool :=
  shortage && objectivelyBlocked

theorem publicParkingDutyIfExpansionImpossible (shortage objectivelyBlocked : Bool) :
    mustOrganizeNearbyPublicParking shortage objectivelyBlocked = true ↔
      shortage = true ∧ objectivelyBlocked = true := by
  cases shortage <;> cases objectivelyBlocked <;> simp [mustOrganizeNearbyPublicParking]

example : mustOrganizeNearbyPublicParking true true = true := by decide
example : mustOrganizeNearbyPublicParking true false = false := by decide
```

</details>

> 第六条　依法需要应急使用住宅专项维修资金对共用消防设施进行维修、更新、改造的，业主大会、业主委员会、物业服务人或者居（村）民委员会应当自收到消防救援机构出具的整改通知书后三个工作日内，向县（市）住房和城乡建设部门提出使用申请。
> 县（市）住房和城乡建设部门应当简化住宅专项维修资金应急使用程序，自收到申请后五个工作日内予以审核处理。

[第 6 条 · 住宅专项维修资金申请及审核时限 · 查看 Lean 形式化](巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅专项维修资金申请及审核时限。申请方自收到整改通知书后3个工作日内申请，审核部门自收到申请后5个工作日内处理 -/
def fundingDeadlinesMet (applicationWorkdays reviewWorkdays : Nat) : Prop :=
  applicationWorkdays ≤ 3 ∧ reviewWorkdays ≤ 5

theorem fundingDeadlinesIncludeThirdAndFifthWorkdays (applicationWorkdays reviewWorkdays : Nat) :
    fundingDeadlinesMet applicationWorkdays reviewWorkdays ↔
      applicationWorkdays < 4 ∧ reviewWorkdays < 6 := by
  unfold fundingDeadlinesMet
  omega

example : fundingDeadlinesMet 3 5 := by unfold fundingDeadlinesMet; decide
example : ¬ fundingDeadlinesMet 4 5 := by unfold fundingDeadlinesMet; decide
example : ¬ fundingDeadlinesMet 3 6 := by unfold fundingDeadlinesMet; decide
```

</details>

### [巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246)

索引公布日 2019-07-15，施行日 2019-07-15。

> 第二条　保护区位于自治州尉犁县、轮台县行政区域内。保护区内的森林、林木和林地为国家所有。

[第 2 条 · 第二条首句 · 查看 Lean 形式化](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条首句。将尉犁县、轮台县列为保护区所在的行政区域。 -/
def reserveCountyRule (county : String) : Bool :=
  county == "尉犁县" || county == "轮台县"

theorem reserveCounty  : reserveCountyRule "尉犁县" = true ∧ reserveCountyRule "轮台县" = true := by
  decide

example : reserveCountyRule "轮台县" = true := by decide
example : reserveCountyRule "和静县" = false := by decide
```

</details>

> 第六条　保护区管理机构的主要职责:
> （一）宣传、贯彻执行国家有关保护区法律、法规和方针政策；
> （二）编制保护区总体规划、建设发展规划以及各项管理制度，并组织实施；
> （三）开展保护区森林防火及森林病虫害防治工作；
> （四）依法管理保护区内自然生态环境、自然资源，拯救、繁殖珍稀、濒危生物物种，建立自然资源档案；
> （五）依法办理进入保护区手续，负责对进入保护区人员的管理；
> （六）建立科普示范基地，组织开展教育、科学研究、生态环境监测等活动；
> （七）依法查处破坏保护区自然生态环境和自然资源的违法行为；
> （八）有关法律、法规规定及自治州人民政府赋予的其他职责。

[第 6 条 · 第六条第二项 · 查看 Lean 形式化](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第二项。管理机构应编制总体规划、建设发展规划及管理制度，并组织实施。 -/
def planningDutyRule (generalPlan developmentPlan managementRules implementation : Bool) : Bool :=
  generalPlan && developmentPlan && managementRules && implementation

theorem planningDuty : planningDutyRule true true true false = false := by
  decide

example : planningDutyRule true true true true = true := by decide
example : planningDutyRule true false true true = false := by decide
```

</details>

> 第九条　保护区实行以下保护措施:
> （一）未经依法批准任何单位和个人不得进入核心区及缓冲区；
> （二）禁止在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动。但是，法律、法规另有规定的除外；
> （三）在保护区建立机构、修筑设施、占用林地的，必须征得保护区管理机构同意后，按国家有关规定报批。重大建设项目应在编制环境影响评价报告的同时，编制保护区主要保护对象生态影响评价报告，并制订恢复补救方案和经济补偿措施；
> （四）禁止向保护区内及对保护区有影响的外围违法排放废水、倾倒废弃物,禁止将任何外来有害物种引入到保护区。

[第 9 条 · 第九条第三项 · 查看 Lean 形式化](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第三项。在保护区建立机构、修筑设施或占用林地时，须取得管理机构同意后依国家规定报批。 -/
def constructionFilingRule (consent obtainedBeforeFiling filedUnderNationalRules : Bool) : Bool :=
  consent && obtainedBeforeFiling && filedUnderNationalRules

theorem constructionFiling : constructionFilingRule true false true = false := by
  decide

example : constructionFilingRule true true true = true := by decide
example : constructionFilingRule true true false = false := by decide
```

</details>

> 第十四条　根据国家有关规定和需要，可以在保护区设置公安派出机构或者配备公安特派员，依法查处破坏保护区资源的各类案件，维护保护区内的治安秩序。

[第 14 条 · 第十四条设置条件 · 查看 Lean 形式化](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条设置条件。依据国家规定和实际需要，可设置公安派出机构或配备公安特派员。 -/
def administrativeOptionRule (underNationalRules needed station envoy : Bool) : Bool :=
  underNationalRules && needed && (station || envoy)

theorem administrativeOption : administrativeOptionRule true true true false = true ∧ administrativeOptionRule true true false true = true := by
  decide

example : administrativeOptionRule true true false true = true := by decide
example : administrativeOptionRule true false true false = false := by decide
```

</details>

> 第十五条　对拒绝、阻碍行政执法人员依法执行公务的，依照《中华人民共和国治安管理处罚法》的有关规定给予处罚；情节严重构成犯罪的，依法追究刑事责任。

[第 15 条 · 第十五条后半句 · 查看 Lean 形式化](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条后半句。拒绝、阻碍依法执行公务，情节严重构成犯罪时，依法追究刑事责任。 -/
def criminalReferralRule (obstructedLawfulDuties serious constitutesCrime : Bool) : Bool :=
  obstructedLawfulDuties && serious && constitutesCrime

theorem criminalReferral : criminalReferralRule true true false = false := by
  decide

example : criminalReferralRule true true true = true := by decide
example : criminalReferralRule false true true = false := by decide
```

</details>

> 第十七条　违反本条例规定应当给予处罚的行为,依照有关法律、法规的规定予以处罚。

[第 17 条 · 第十七条处罚依据 · 查看 Lean 形式化](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条处罚依据。违反本条例且依法应受处罚的，依照有关法律法规予以处罚。 -/
def penaltyReferenceRule (violated punishable : Bool) : Bool :=
  violated && punishable

theorem penaltyReference : penaltyReferenceRule true false = false := by
  decide

example : penaltyReferenceRule true true = true := by decide
example : penaltyReferenceRule false true = false := by decide
```

</details>

### [巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2)

索引公布日 2026-08-20，施行日 2026-10-01。

> 第三条　本条例所称巴音布鲁克羊，是指列入《国家级畜禽遗传资源保护名录》，主产于巴音郭楞蒙古自治州和静县巴音布鲁克草原，具有遗传性能稳定、耐高寒、抗病力强、耐粗饲等特点的地方品种羊。

[第 3 条 · 地方品种的法律范围 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方品种的法律范围。名录所列且主产于和静县巴音布鲁克草原、具有条示品种特性的地方羊纳入条例定义 -/
def registeredBayinbulukeSheepDefinition (domesticSheepBreed listedInNationalRegistry principalOriginBayinbulukeGrassland legallyDescribedBreedTraits : Bool) : Bool :=
  domesticSheepBreed && listedInNationalRegistry && principalOriginBayinbulukeGrassland && legallyDescribedBreedTraits

theorem registeredBayinbulukeSheepDefinitionBoundary :
    registeredBayinbulukeSheepDefinition true true true true = true ∧ registeredBayinbulukeSheepDefinition true true true false = false := by decide

example : registeredBayinbulukeSheepDefinition true true true true = true := by decide
example : registeredBayinbulukeSheepDefinition true true true false = false := by decide
```

</details>

> 第四条　巴音布鲁克羊遗传资源保护与产业发展工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持政府主导、社会参与、保护优先、高效利用、科技支撑、绿色发展的原则，实现经济效益、社会效益和生态效益的有机统一。

[第 4 条 · 保护和产业发展原则 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护和产业发展原则。坚持党的领导、政府主导社会参与、保护优先高效利用及科技支撑绿色发展 -/
def bayinbulukeConservationGovernance (partyLeadership governmentLed societalParticipation conservationPriority efficientUse scienceSupport greenDevelopment : Bool) : Bool :=
  partyLeadership && governmentLed && societalParticipation && conservationPriority && efficientUse && scienceSupport && greenDevelopment

theorem bayinbulukeConservationGovernanceBoundary :
    bayinbulukeConservationGovernance true true true true true true true = true ∧ bayinbulukeConservationGovernance true true true true true true false = false := by decide

example : bayinbulukeConservationGovernance true true true true true true true = true := by decide
example : bayinbulukeConservationGovernance true true true true true true false = false := by decide
```

</details>

> 第八条　巴音布鲁克羊生产经营者可以依法成立巴音布鲁克羊遗传资源保护与产业发展商会、协会等行业组织，为成员提供信息、技术、营销、培训等服务，规范行业自律管理，维护行业公平竞争，开展交流合作。

[第 8 条 · 行业组织成立条件 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业组织成立条件。生产经营者可以依法成立商会、协会等行业组织 -/
def mayFormTradeOrganization (operator compliesWithLaw : Bool) : Bool :=
  operator && compliesWithLaw

theorem formationRequiresBothConditions (operator compliesWithLaw : Bool)
    (h : mayFormTradeOrganization operator compliesWithLaw = true) :
    operator = true ∧ compliesWithLaw = true := by
  simpa [mayFormTradeOrganization] using h

example : mayFormTradeOrganization true true = true := by decide
example : mayFormTradeOrganization true false = false := by decide
```

</details>

> 第九条　巴音布鲁克羊遗传资源保护范围包括活体、卵子、精液、胚胎、基因物质等遗传材料。

[第 9 条 · 遗传资源的管理类别 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗传资源的管理类别。巴音布鲁克羊活体与本条列明的遗传材料纳入保护范围 -/
def protectedBayinbulukeMaterialCategory (derivedFromBayinbulukeSheep liveAnimal listedGeneticMaterial : Bool) : Bool :=
  derivedFromBayinbulukeSheep && (liveAnimal || listedGeneticMaterial)

theorem protectedBayinbulukeMaterialCategoryBoundary :
    protectedBayinbulukeMaterialCategory true true true = true ∧ protectedBayinbulukeMaterialCategory false true true = false := by decide

example : protectedBayinbulukeMaterialCategory true true true = true := by decide
example : protectedBayinbulukeMaterialCategory false true true = false := by decide
```

</details>

> 第十三条　巴音布鲁克羊遗传资源保护区、保种场内不得引进其他品种种羊与巴音布鲁克羊杂交，依法进行科学研究的除外。

[第 13 条 · 保种场与保护区的禁令和科研例外 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保种场与保护区的禁令和科研例外。保护区和保种场禁止以他种种羊实施本条禁止行为，依法开展科研除外 -/
def breedingRestrictionInPreservationAreas (preservationArea breedingConservationFarm interbreedCrossing lawfulScientificResearch : Bool) : Bool :=
  (preservationArea || breedingConservationFarm) && interbreedCrossing && !lawfulScientificResearch

theorem breedingRestrictionInPreservationAreasBoundary :
    breedingRestrictionInPreservationAreas true true true false = true ∧ breedingRestrictionInPreservationAreas true true true true = false := by decide

example : breedingRestrictionInPreservationAreas true true true false = true := by decide
example : breedingRestrictionInPreservationAreas true true true true = false := by decide
```

</details>

> 第十四条　享受中央和自治区财政资金支持的巴音布鲁克羊遗传资源保护区、保种场，未经国务院农业农村主管部门或者自治区农业农村主管部门批准不得擅自处理受保护的巴音布鲁克羊遗传资源。

[第 14 条 · 财政支持单位处理受保护资源的审批 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政支持单位处理受保护资源的审批。享受中央和自治区财政支持的保护区保种场处理受保护资源须经国务院或自治区农业农村主管部门批准 -/
def subsidizedResourceDisposalApproval (coveredConservationEntity supportedByCentralAndRegionalFunds protectedResourceDisposal nationalAgricultureApproval regionalAgricultureApproval : Bool) : Bool :=
  coveredConservationEntity && supportedByCentralAndRegionalFunds && protectedResourceDisposal && (nationalAgricultureApproval || regionalAgricultureApproval)

theorem subsidizedResourceDisposalApprovalBoundary :
    subsidizedResourceDisposalApproval true true true true true = true ∧ subsidizedResourceDisposalApproval true true false true true = false := by decide

example : subsidizedResourceDisposalApproval true true true true true = true := by decide
example : subsidizedResourceDisposalApproval true true false true true = false := by decide
```

</details>

> 第二十五条　自治州、有关县（市）人民政府应当积极争取国家、自治区项目和资金支持，研究制定畜牧良种、饲草料、圈舍改造、农机购置等农牧业政策补贴，提升生产经营积极性。
> 巴音布鲁克羊生产经营者用地符合规定的，享受设施农业用地政策。

[第 25 条 · 第二款 · 查看 Lean 形式化](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。巴音布鲁克羊生产经营者用地符合规定的享受设施农业用地政策 -/
def eligibleForFacilityLandPolicy (operator landUseCompliant : Bool) : Bool :=
  operator && landUseCompliant

theorem noncompliantLandFailsEligibility (operator : Bool) :
    eligibleForFacilityLandPolicy operator false = false := by
  simp [eligibleForFacilityLandPolicy]

example : eligibleForFacilityLandPolicy true true = true := by decide
example : eligibleForFacilityLandPolicy true false = false := by decide
```

</details>

> 第三十五条　本条例自2026年10月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015)

索引公布日 2023-08-18，施行日 2023-08-18。

> 第六条　自治州人民政府应当编制自治州库尔勒香梨产业高质量发展规划，库尔勒香梨产区县（市）人民政府应当根据自治州库尔勒香梨产业高质量发展规划，结合实际编制本县（市）库尔勒香梨产业高质量发展规划并组织实施。
> 库尔勒香梨产业高质量发展规划应当包括发展目标、规模布局、建设任务、保障措施等内容，并与国土空间规划、生态环境保护规划、用水总量控制方案等相衔接。

[第 6 条 · 第二款，产业发展规划列举的内容及衔接要求 · 查看 Lean 形式化](巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，产业发展规划列举的内容及衔接要求。规划包含发展目标、规模布局、建设任务、保障措施，并衔接国土空间规划、生态环境保护规划和用水总量控制方案。 -/
def listedPlanRequirements
    (goals layout tasks safeguards spatial environmental water : Bool) : Prop :=
  goals = true ∧ layout = true ∧ tasks = true ∧ safeguards = true ∧
    spatial = true ∧ environmental = true ∧ water = true

theorem listed_plan_requires_water_alignment {goals layout tasks safeguards spatial environmental water : Bool}
    (h : listedPlanRequirements goals layout tasks safeguards spatial environmental water) :
    water = true :=
  h.2.2.2.2.2.2

example : listedPlanRequirements true true true true true true true := by
  unfold listedPlanRequirements
  decide
example : ¬ listedPlanRequirements true true true true true true false := by
  unfold listedPlanRequirements
  decide
```

</details>

> 第二十一条　库尔勒香梨种植者应当采取下列措施提升果品质量：
> （一）建立健全防护林网；
> （二）改造低产低效果园，推行先进栽培模式；
> （三）科学配置授粉树；
> （四）加强树体管理，合理疏果；
> （五）果园生草、深施肥、增施有机肥、化肥减量增效等；
> （六）农业防控、物理防控、理化诱控、生态调控和科学用药相结合的绿色有害生物防控；
> （七）根据果品成熟度，确定采收期。

[第 21 条 · 香梨种植者的果品质量责任 · 查看 Lean 形式化](巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 香梨种植者的果品质量责任。库尔勒香梨种植者须履行所列质量措施，其中包括改造低产低效果园并依成熟度确定采收期 -/
def pearGrowerQualityResponsibility (korlaPearGrower lowYieldOrEfficiencyOrchard orchardRenovation harvestPeriodBasedOnMaturity : Bool) : Bool :=
  korlaPearGrower && (!lowYieldOrEfficiencyOrchard || orchardRenovation) && harvestPeriodBasedOnMaturity

theorem pearGrowerQualityResponsibilityBoundary :
    pearGrowerQualityResponsibility true true true true = true ∧ pearGrowerQualityResponsibility true true true false = false := by decide

example : pearGrowerQualityResponsibility true true true true = true := by decide
example : pearGrowerQualityResponsibility true true true false = false := by decide
```

</details>

> 第二十九条　鼓励库尔勒香梨生产经营主体依法申请使用地理标志证明商标、地理标志保护产品专用标志、农产品地理标志。
> 获准使用地理标志证明商标、地理标志保护产品专用标志、农产品地理标志的库尔勒香梨生产经营主体，应当在其种植、生产的库尔勒香梨产品的标识、标签、说明书或者广告上标注地理标志证明商标、地理标志保护产品专用标志、农产品地理标志。

[第 29 条 · 第二款，获准使用的生产经营主体标注义务 · 查看 Lean 形式化](巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，获准使用的生产经营主体标注义务。对获准使用的主体及其种植、生产的产品，标注可载于标识、标签、说明书或者广告。 -/
def markingOnListedMedium (identifier label instructions advertisement : Bool) : Bool :=
  identifier || label || instructions || advertisement

def approvedOperatorMarking (approved ownProduct identifier label instructions advertisement : Bool) : Prop :=
  approved = true → ownProduct = true →
    markingOnListedMedium identifier label instructions advertisement = true

theorem advertisement_suffices_for_marking :
    approvedOperatorMarking true true false false false true := by
  intro _ _
  rfl

example : approvedOperatorMarking true true false true false false := by
  intro _ _
  rfl
example : ¬ approvedOperatorMarking true true false false false false := by
  intro h
  cases h rfl rfl
```

</details>

### [巴音郭楞蒙古自治州文化旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e)

索引公布日 2025-12-18，施行日 2026-01-01。

> 第八条　自治州、县（市）人民政府应当按照国民经济和社会发展规划，依法科学组织编制本行政区域文化旅游发展规划，并与国土空间规划等相衔接；自治州、县（市）人民政府文化和旅游部门可以根据文化旅游发展规划，依法编制康养旅游、冰雪旅游、自驾旅游、特种旅游等专项规划。
> 自治州、县（市）人民政府应当建立促进文化旅游发展的评估机制，定期开展文化旅游发展政策、规划实施情况的评估，并依据评估结果适时调整完善，评估结果按照有关规定向社会公布。

[第 8 条 · 文化旅游发展规划和评估 · 查看 Lean 形式化](巴音郭楞蒙古自治州文化旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化旅游发展规划和评估。规划编制应遵循国民经济和社会发展规划并与国土空间规划等衔接。评估机制包括定期评估、依据结果适时调整和依规公开评估结果。 -/
def meetsPlanningRequirements (followsDevelopmentPlan alignedWithSpatialPlans : Bool) : Prop :=
  followsDevelopmentPlan = true ∧ alignedWithSpatialPlans = true

def meetsEvaluationRequirements (periodicEvaluation timelyAdjustment publicResults : Bool) : Prop :=
  periodicEvaluation = true ∧ timelyAdjustment = true ∧ publicResults = true

theorem evaluationRequiresPublicResults (periodic adjustment publicResults : Bool)
    (compliant : meetsEvaluationRequirements periodic adjustment publicResults) :
    publicResults = true :=
  compliant.2.2

example : meetsPlanningRequirements true true := by unfold meetsPlanningRequirements; decide
example : ¬ meetsPlanningRequirements true false := by unfold meetsPlanningRequirements; decide
example : meetsEvaluationRequirements true true true := by unfold meetsEvaluationRequirements; decide
example : ¬ meetsEvaluationRequirements true true false := by unfold meetsEvaluationRequirements; decide
```

</details>

> 第十四条　自治州、县（市）人民政府应当根据财政状况合理安排文化旅游发展专项资金，列入年度财政预算，用于文化旅游发展规划编制、资源开发、基础设施建设维护、品牌培育和奖励、宣传推广、人才培养等。
> 鼓励社会资本通过股权合作、股权融资、发行债券、上市等多种形式和途径，筹集资金投资文化旅游产业项目。
> 鼓励金融机构开发符合文化旅游产业特点的金融产品，加大金融支持力度。

[第 14 条 · 文化旅游发展专项资金的安排、预算和用途 · 查看 Lean 形式化](巴音郭楞蒙古自治州文化旅游促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化旅游发展专项资金的安排、预算和用途。自治州、县（市）政府应当根据财政状况合理安排专项资金，列入年度财政预算并用于文化旅游发展用途。 -/
def meetsTourismFundingRequirements
    (fitsFiscalSituation includedInAnnualBudget tourismDevelopmentUse : Bool) : Prop :=
  fitsFiscalSituation = true ∧ includedInAnnualBudget = true ∧ tourismDevelopmentUse = true

theorem tourismFundsIncludedInAnnualBudget (fiscal budget relevantUse : Bool)
    (compliant : meetsTourismFundingRequirements fiscal budget relevantUse) :
    budget = true :=
  compliant.2.1

example : meetsTourismFundingRequirements true true true := by
  unfold meetsTourismFundingRequirements
  decide

example : ¬ meetsTourismFundingRequirements true false true := by
  unfold meetsTourismFundingRequirements
  decide
```

</details>

### [巴音郭楞蒙古自治州燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03)

索引公布日 2024-08-12，施行日 2024-08-12。

> 第九条　燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划等，编制本行政区域的燃气发展规划，报本级人民政府批准后实施，并报上一级燃气管理部门备案。

[第 9 条 · 燃气发展规划的批准、实施及备案 · 查看 Lean 形式化](巴音郭楞蒙古自治州燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气发展规划的批准、实施及备案。规划报本级人民政府批准后实施，并报上一级燃气管理部门备案。 -/
def implementationComplies (governmentApprovedFirst filedWithHigherDepartment : Bool) : Prop :=
  governmentApprovedFirst = true ∧ filedWithHigherDepartment = true

theorem implementation_requires_prior_approval (filedWithHigherDepartment : Bool) :
    ¬ implementationComplies false filedWithHigherDepartment := by
  intro compliance
  cases compliance.1

example : implementationComplies true true := by unfold implementationComplies; decide
example : ¬ implementationComplies true false := by unfold implementationComplies; decide
example : ¬ implementationComplies false true := by unfold implementationComplies; decide
```

</details>

> 第三十三条　燃气用户有权就燃气收费、服务等事项向燃气经营者查询，燃气经营者应当自收到查询申请之日起五个工作日内予以答复。
> 燃气用户有权就燃气收费、服务等事项向市场监督管理部门、燃气管理部门以及其他有关部门投诉举报。有关部门应当建立投诉举报制度，设置网络投诉平台，公开投诉举报电话、电子邮箱等，受理燃气用户有关投诉举报，并自收到投诉举报之日起十五个工作日内予以处理；涉及燃气安全的，应当立即处理，处理结果应当反馈投诉举报人。

[第 33 条 · 第一款燃气用户收费及服务查询的答复期限 · 查看 Lean 形式化](巴音郭楞蒙古自治州燃气管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款燃气用户收费及服务查询的答复期限。燃气经营者收到用户就燃气收费、服务等事项提出的查询申请后，应在五个工作日内答复。 -/
def timelyInquiryReply (coveredInquiry : Bool) (workdaysSinceReceipt : Nat) : Prop :=
  coveredInquiry = true ∧ workdaysSinceReceipt ≤ 5

theorem reply_after_five_workdays_is_late (workdaysSinceReceipt : Nat)
    (late : 5 < workdaysSinceReceipt) :
    ¬ timelyInquiryReply true workdaysSinceReceipt := by
  intro timely
  exact (Nat.not_le_of_lt late) timely.2

example : timelyInquiryReply true 5 := by unfold timelyInquiryReply; decide
example : ¬ timelyInquiryReply true 6 := by unfold timelyInquiryReply; decide
```

</details>

### [巴音郭楞蒙古自治州物业管理办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008)

索引公布日 2019-02-15，施行日 2019-03-01。

> 第二十一条　解除或者终止物业服务合同，应当依据合同履行必要的通知义务；合同未约定通知期限的，应当提前九十日通知。
> 合同履行期限届满，业主委员会应当召开业主大会决定是否续签物业服务合同。决定续签的，应当与物业服务企业重新签订物业服务合同；决定不续签的，应当以书面形式通知该物业服务企业；未召开业主大会或者未作出续签决定，物业服务企业按照原合同继续提供物业服务的，原合同权利义务仍对双方具有约束力。

[第 21 条 · 第一款通知期限 · 查看 Lean 形式化](巴音郭楞蒙古自治州物业管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款通知期限。解除或者终止合同按合同通知期限办理，未约定时提前九十日通知。 -/
def meetsNoticeDays (agreed : Option Nat) (advance : Nat) : Prop :=
  agreed.getD 90 ≤ advance

theorem meetsNoticeDays_withoutAgreement (advance : Nat) :
    meetsNoticeDays none advance ↔ 90 ≤ advance := by
  rfl

example : meetsNoticeDays none 90 := by
  unfold meetsNoticeDays
  decide

example : ¬ meetsNoticeDays none 89 := by
  unfold meetsNoticeDays
  decide
```

</details>

> 第三十条　需要使用专项维修资金的，应当经维修和更新、改造共用部位、共用设施设备最小使用单元三分之二以上且专有部分占建筑物总面积三分之二以上的业主同意。

[第 30 条 · 专项维修资金使用表决 · 查看 Lean 形式化](巴音郭楞蒙古自治州物业管理办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项维修资金使用表决。同意业主人数和同意业主专有部分面积均须达到条文规定的三分之二门槛。 -/
def meetsMaintenanceVote (ownerCount consentingOwners totalArea consentingArea : Nat) : Prop :=
  2 * ownerCount ≤ 3 * consentingOwners ∧ 2 * totalArea ≤ 3 * consentingArea

theorem failsMaintenanceVote_of_areaShortfall
    (ownerCount consentingOwners totalArea consentingArea : Nat)
    (shortfall : 3 * consentingArea < 2 * totalArea) :
    ¬ meetsMaintenanceVote ownerCount consentingOwners totalArea consentingArea :=
  fun vote => (Nat.not_le_of_gt shortfall) vote.2

example : meetsMaintenanceVote 9 6 900 600 := by
  unfold meetsMaintenanceVote
  decide

example : ¬ meetsMaintenanceVote 9 6 900 599 := by
  unfold meetsMaintenanceVote
  decide
```

</details>

### [巴音郭楞蒙古自治州红枣产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4)

索引公布日 2023-08-18，施行日 2023-08-18。

> 第四条　若羌、且末区域是自治州优势红枣产区，红枣树是防风治沙的优质树种，自治州人民政府和优势红枣产区县级人民政府应当将红枣产业发展纳入本行政区域国民经济和社会发展规划，所需经费列入本级预算。

[第 4 条 · 规划与财政预算 · 查看 Lean 形式化](巴音郭楞蒙古自治州红枣产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与财政预算。自治州和优势红枣产区县政府均须纳入发展规划并列入本级预算 -/
def industryPlanningCompliant (autonomousPrefecture mainAreaCounty inPlan inBudget : Bool) : Bool :=
  !(autonomousPrefecture || mainAreaCounty) || (inPlan && inBudget)

theorem planningWithoutBudgetInsufficient (autonomousPrefecture mainAreaCounty : Bool)
    (h : (autonomousPrefecture || mainAreaCounty) = true) :
    industryPlanningCompliant autonomousPrefecture mainAreaCounty true false = false := by
  simp [industryPlanningCompliant, h]

example : industryPlanningCompliant false true true true = true := by decide
example : industryPlanningCompliant true false true false = false := by decide
```

</details>

> 第三十五条　红枣交易不得有下列行为：
> （一）侵犯注册商标专用权、违反地理标志保护产品有关规定的行为；
> （二）在标注地理标志保护产品专用标志或者证明商标的红枣中掺杂非本产区红枣；
> （三）法律法规禁止的其他行为。

[第 35 条 · 红枣交易中的商标与产地规则 · 查看 Lean 形式化](巴音郭楞蒙古自治州红枣产业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红枣交易中的商标与产地规则。禁止侵犯注册商标专用权以及在标注指定地理标志或证明商标的红枣中掺入非本产区红枣等行为 -/
def dateTradeProhibited (trademarkInfringement indicationViolation protectedMark certificationMark
    outsideOriginMixed otherProhibited : Bool) : Bool :=
  trademarkInfringement || indicationViolation ||
    ((protectedMark || certificationMark) && outsideOriginMixed) || otherProhibited

theorem certificationMarkBarsOutsideOriginMixing
    (trademarkInfringement indicationViolation protectedMark otherProhibited : Bool) :
    dateTradeProhibited trademarkInfringement indicationViolation protectedMark true true
      otherProhibited = true := by
  simp [dateTradeProhibited]

example : dateTradeProhibited false false true false true false = true := by decide
example : dateTradeProhibited false false false true false false = false := by decide
```

</details>

### [库尔勒市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc)

索引公布日 2026-06-18，施行日 2026-06-18。

> 第八条　任何单位和个人对违法养犬行为有权进行劝阻、举报和投诉。
> 负有犬只监督管理职责的部门应当公布举报、投诉电话、信箱、电子邮箱，接到举报、投诉后应当及时登记、处理，并在十个工作日内将处理情况告知举报人、投诉人。

[第 8 条 · 举报投诉办理 · 查看 Lean 形式化](库尔勒市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉办理。有关部门应公布电话、信箱和电子邮箱，收到举报投诉后及时登记、处理，并在十个工作日内告知处理情况。 -/
def complaintHandled (registeredPromptly handledPromptly : Bool) (noticeWorkdays : Nat) : Bool :=
  registeredPromptly && handledPromptly && decide (noticeWorkdays ≤ 10)

theorem reportNoticeDeadline (noticeWorkdays : Nat) :
    complaintHandled true true noticeWorkdays = true ↔ noticeWorkdays ≤ 10 := by
  simp [complaintHandled]

example : complaintHandled true true 10 = true := by decide
example : complaintHandled true true 11 = false := by decide
```

</details>

> 第十二条　个人养犬应当符合下列条件：
> （一）具有库尔勒市的常住户口或者居住库尔勒市的合法证明；
> （二）具有完全民事行为能力；
> （三）具有房产证明或者房屋租赁证明；
> （四）每户限养一只。

[第 12 条 · 个人养犬条件 · 查看 Lean 形式化](库尔勒市城区养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人养犬条件。个人须具有库尔勒常住户口或合法居住证明、完全民事行为能力、房产证明或房屋租赁证明，每户限养一只。 -/
def individualEligibility (localHukou residenceProof fullCapacity ownershipProof leaseProof : Bool)
    (householdDogs : Nat) : Bool :=
  (localHukou || residenceProof) && fullCapacity && (ownershipProof || leaseProof) &&
    decide (householdDogs ≤ 1)

theorem residentTenantEligibility (residenceProof leaseProof : Bool) (householdDogs : Nat) :
    individualEligibility false residenceProof true false leaseProof householdDogs =
      (residenceProof && leaseProof && decide (householdDogs ≤ 1)) := by
  cases residenceProof <;> rfl

example : individualEligibility false true true false true 1 = true := by decide
example : individualEligibility true false true true false 2 = false := by decide
```

</details>

### [开都河流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61)

索引公布日 2019-04-26，施行日 2019-06-01。

> 第八条　流域内各级人民政府和兵团第二师各团镇应当将流域生态环境保护工作经费纳入同级政府财政预算。

[第 8 条 · 流域生态环保工作经费 · 查看 Lean 形式化](开都河流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域生态环保工作经费。流域内各级人民政府或兵团第二师团镇须将流域生态环境保护工作经费纳入同级政府财政预算。 -/
def fundingDuty (inBasin peopleGovernment secondDivisionTown protectionExpense : Bool) : Bool :=
  inBasin && (peopleGovernment || secondDivisionTown) && protectionExpense

def budgetDutySatisfied (duty included sameLevel : Bool) : Bool :=
  !duty || (included && sameLevel)

theorem otherBudgetLevelDoesNotSatisfy :
    budgetDutySatisfied true true false = false := by decide

example : budgetDutySatisfied (fundingDuty true false true true) true true = true := by decide
example : budgetDutySatisfied (fundingDuty true true false true) false true = false := by decide
```

</details>

> 第九条　任何单位和个人有保护流域生态环境的义务，有权对破坏流域生态环境的行为进行监督和举报。
> 流域内各级人民政府和兵团第二师各团镇应当对流域生态环境保护做出突出贡献的单位和个人给予表彰和奖励，鼓励投资、捐资或者以其他方式参与保护流域生态环境。

[第 9 条 · 突出贡献表彰和奖励 · 查看 Lean 形式化](开都河流域生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献表彰和奖励。流域内各级人民政府与兵团第二师团镇应当对为流域生态环境保护作出突出贡献的单位和个人给予表彰及奖励。 -/
def recognitionAndRewardRequired (inBasin peopleGovernment secondDivisionTown
    organization individual outstandingContribution : Bool) : Bool :=
  inBasin && (peopleGovernment || secondDivisionTown) &&
    (organization || individual) && outstandingContribution

theorem ordinaryContributionDoesNotTriggerReward (a b c d e : Bool) :
    recognitionAndRewardRequired a b c d e false = false := by
  simp [recognitionAndRewardRequired]

example : recognitionAndRewardRequired true false true false true true = true := by decide
example : recognitionAndRewardRequired false true false true false true = false := by decide
```

</details>

> 第十七条　禁止向流域内水体倾倒矿渣、有毒有害物质、垃圾、农业投入品废弃物以及其他污染水体的废弃物，禁止向水体丢弃禽畜动物尸体和排放油类或者含病原体的污水及残液。

[第 17 条 · 开都河流域水体污染禁令 · 查看 Lean 形式化](开都河流域生态环境保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开都河流域水体污染禁令。禁止向流域水体倾倒条示污染废弃物、丢弃禽畜尸体或排放油类和所列污水 -/
def kaiduWaterDisposalProhibition (basinWaterBody dumping listedPollutingWaste discardsLivestockCarcass discharge listedPollutingLiquid : Bool) : Bool :=
  basinWaterBody && ((dumping && listedPollutingWaste) || discardsLivestockCarcass || (discharge && listedPollutingLiquid))

theorem kaiduWaterDisposalProhibitionBoundary :
    kaiduWaterDisposalProhibition true true true true true true = true ∧ kaiduWaterDisposalProhibition false true true true true true = false := by decide

example : kaiduWaterDisposalProhibition true true true true true true = true := by decide
example : kaiduWaterDisposalProhibition false true true true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例](原文/巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 13 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 16 条 · 明示途径核对](条文补录2701.lean#L12) · [第 17 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 听取职责核对](条文补录2801.lean#L26) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 35 条 · 决定审批主体](条文补录2201.lean#L12) · [第 36 条 · 决定审批主体](条文补录2201.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L38) · [第 38 条 · 派员职责核对](条文补录2801.lean#L39) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 40 条 · 条件义务](条文补录401.lean#L15) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [第 42 条 · 并列行为核对](条文补录2301.lean#L26) · [第 43 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [44](巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 46 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 47 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 48 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 50 条 · 过半数](条文补录101.lean#L26) · [第 51 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 52 条 · 可选办理方式](条文补录3101.lean#L68) · [第 53 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 54 条 · 日数余量](条文补录001.lean#L27) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 56 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 57 条 · 决定审批主体](条文补录2201.lean#L51) · [第 58 条 · 日数余量](条文补录001.lean#L40) · [第 59 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 60 条 · 并列行为核对](条文补录2301.lean#L40) · [第 61 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 62 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 63 条 · 登记备案要求](条文补录2401.lean#L24) · [第 64 条 · 日数余量](条文补录001.lean#L54) · [第 65 条 · 条件义务](条文补录401.lean#L28) · [第 66 条 · 条件义务](条文补录401.lean#L41) · [第 67 条 · 可选办理方式](条文补录3101.lean#L82) · [第 68 条 · 条件义务](条文补录401.lean#L54) · [第 69 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 70 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 71 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 72 条 · 何时开始施行](条文补录001.lean#L67) |
| [巴音郭楞蒙古自治州人民代表大会议事规则](原文/巴音郭楞蒙古自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [3](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L11) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 比例下限](条文补录101.lean#L40) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 10 条 · 组织职责核对](条文补录2801.lean#L52) · [第 11 条 · 过半数](条文补录101.lean#L53) · [第 12 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 13 条 · 过半数](条文补录101.lean#L67) · [第 14 条 · 报告报送要求](条文补录2401.lean#L37) · [第 15 条 · 决定审批主体](条文补录2201.lean#L64) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 条件义务](条文补录401.lean#L67) · [第 19 条 · 条件许可行为](条文补录901.lean#L12) · [第 20 条 · 决定审批主体](条文补录2201.lean#L77) · [第 21 条 · 办理程度核对](条文补录2501.lean#L26) · [22](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L26) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 27 条 · 期间授权分支核对](条文补录3701.lean#L12) · [第 28 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L110) · [第 32 条 · 并列行为核对](条文补录2301.lean#L54) · [第 33 条 · 数量上限](条文补录101.lean#L82) · [第 34 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 35 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L40) · [37](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L40) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 40 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 42 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 43 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 44 条 · 登记备案要求](条文补录2401.lean#L50) · [第 45 条 · 条件义务](条文补录401.lean#L80) · [第 46 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [47](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L54) · [第 48 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 50 条 · 条件义务](条文补录401.lean#L93) · [第 51 条 · 可选行为记录](条文补录9901.lean#L31) · [第 52 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 条件义务](条文补录401.lean#L106) · [第 54 条 · 义务](行为规范001.lean#L12) · [第 55 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 56 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 57 条 · 可选行为记录](条文补录9901.lean#L50) · [第 58 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 59 条 · 过半数](条文补录101.lean#L93) · [60](巴音郭楞蒙古自治州人民代表大会议事规则.lean#L68) · [第 61 条 · 行使条件与完整事项](条文补录2101.lean#L90) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [巴音郭楞蒙古自治州农田防护林建设保护条例](原文/巴音郭楞蒙古自治州农田防护林建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5) | 17 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [5](巴音郭楞蒙古自治州农田防护林建设保护条例.lean#L51) · [第 6 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [7](巴音郭楞蒙古自治州农田防护林建设保护条例.lean#L11) · [8](巴音郭楞蒙古自治州农田防护林建设保护条例.lean#L25) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 15 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 16 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 17 条 · 何时开始施行](条文补录14402.lean#L14) |
| [巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例](原文/巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [3](巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 7 条 · 义务](行为规范001.lean#L26) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L30) · [第 10 条 · 加强工作](条文补录1701.lean#L12) · [第 11 条 · 明示途径核对](条文补录2701.lean#L25) · [第 12 条 · 并列五项任务](条文补录1101.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L34) · [第 14 条 · 义务](行为规范001.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [22](巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例.lean#L25) · [第 23 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 26 条 · 何时开始施行](条文补录14201.lean#L31) |
| [巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定](原文/巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8) | 10 | [第 1 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [4](巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14404.lean#L10) · [6](巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定.lean#L27) · [第 7 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 8 条 · 直接禁止行为](条文补录14405.lean#L13) · [第 9 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 10 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L39) |
| [巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例](原文/巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 办理管理主体](条文补录2201.lean#L90) · [6](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L25) · [第 7 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [9](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L47) · [第 10 条 · 依规办理核对](条文补录3801.lean#L26) · [第 11 条 · 义务与禁止](条文补录601.lean#L27) · [第 12 条 · 并列依据核对](条文补录2301.lean#L68) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L110) · [14](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L65) · [15](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L79) · [第 16 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [17](巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.lean#L93) · [第 18 条 · 条件许可行为](条文补录901.lean#L38) · [第 19 条 · 何时开始施行](条文补录14201.lean#L45) |
| [巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例](原文/巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [3](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L53) · [4](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L67) · [第 5 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 6 条 · 指定主体实际经办的核对](条文补录14027.lean#L10) · [第 7 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [8](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L11) · [9](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L81) · [第 10 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 11 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 12 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [13](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L95) · [14](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L109) · [第 15 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 16 条 · 指定主体实际经办的核对](条文补录14027.lean#L27) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 19 条 · 政策表述与事项](条文补录14032.lean#L13) · [第 20 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 21 条 · 指定主体实际经办的核对](条文补录14027.lean#L44) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L32) · [第 24 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [25](巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.lean#L27) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 28 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 30 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 31 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 32 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 33 条 · 单位和所属人员的关联身份](条文补录31801.lean#L8) · [第 34 条 · 转引依据与办理记录](条文补录14024.lean#L10) · [35](施行日期.lean#L1) |
| [巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例](原文/巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14004.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 4 条 · 机构身份与应办事项记录](条文补录14028.lean#L10) · [第 5 条 · 适用语境与履行义务](条文补录14040.lean#L11) · [6](巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.lean#L11) · [第 7 条 · 会同办理](条文补录14034.lean#L13) · [第 8 条 · 适用语境与履行义务](条文补录14040.lean#L28) · [第 9 条 · 适用语境与履行义务](条文补录14040.lean#L45) · [第 10 条 · 适用语境与履行义务](条文补录14040.lean#L62) · [第 11 条 · 两项措施逐项核对](条文补录14031.lean#L12) · [第 12 条 · 两项措施逐项核对](条文补录14031.lean#L31) · [第 13 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 14 条 · 列举的两种以上主体身份](条文补录31801.lean#L22) · [第 15 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 16 条 · 建立与健全事项](条文补录14026.lean#L12) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 18 条 · 加强工作](条文补录14003.lean#L12) · [第 19 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 20 条 · 正向行为及其限定核对](条文补录14036.lean#L12) · [21](巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.lean#L69) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 23 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 24 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 25 条 · 适用语境与履行义务](条文补录14040.lean#L79) · [第 26 条 · 适用语境与履行义务](条文补录14040.lean#L96) · [第 27 条 · 适用语境与履行义务](条文补录14040.lean#L113) · [第 28 条 · 适用语境与履行义务](条文补录14040.lean#L130) · [29](巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.lean#L34) · [第 30 条 · 适用语境与履行义务](条文补录14040.lean#L147) · [第 31 条 · 同一义务下的连续要求记录](条文补录14002.lean#L147) · [第 32 条 · 机构身份与可选事项记录](条文补录14028.lean#L28) · [第 33 条 · 正向行为及其限定核对](条文补录14036.lean#L28) · [第 34 条 · 工作措施与目标分列核对](条文补录14031.lean#L50) · [第 35 条 · 工作措施与目标分列核对](条文补录14031.lean#L69) · [第 36 条 · 指定主体共同办理的核对](条文补录14027.lean#L61) · [第 37 条 · 两项政策用词核对](条文补录14033.lean#L10) · [第 38 条 · 同一义务下的连续要求记录](条文补录14002.lean#L164) · [第 39 条 · 同一义务下的连续要求记录](条文补录14002.lean#L181) · [第 40 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 41 条 · 适用语境与履行义务](条文补录14040.lean#L164) · [第 42 条 · 处分对象及认定核对](条文补录14010.lean#L11) · [第 43 条 · 处罚条件及认定核对](条文补录14010.lean#L29) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录14023.lean#L12) · [第 45 条 · 何时开始施行](条文补录14201.lean#L59) |
| [巴音郭楞蒙古自治州文化旅游促进条例](原文/巴音郭楞蒙古自治州文化旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14039.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14040.lean#L181) · [第 4 条 · 机构身份与应办事项记录](条文补录14028.lean#L46) · [第 5 条 · 指定主体实际经办的核对](条文补录14027.lean#L78) · [第 6 条 · 完整前件与可选分支](条文补录14009.lean#L11) · [第 7 条 · 主语或事项与履行记录](条文补录14014.lean#L12) · [8](巴音郭楞蒙古自治州文化旅游促进条例.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录14040.lean#L198) · [第 10 条 · 同一义务下的连续要求记录](条文补录14002.lean#L198) · [第 11 条 · 健全或完善事项](条文补录14026.lean#L25) · [第 12 条 · 同一义务下的连续要求记录](条文补录14002.lean#L215) · [第 13 条 · 适用语境与履行义务](条文补录14040.lean#L215) · [14](巴音郭楞蒙古自治州文化旅游促进条例.lean#L33) · [第 15 条 · 同一义务下的连续要求记录](条文补录14002.lean#L232) · [第 16 条 · 同一义务下的连续要求记录](条文补录14002.lean#L249) · [第 17 条 · 工作措施与目标分列核对](条文补录14031.lean#L88) · [第 18 条 · 适用语境与履行义务](条文补录14040.lean#L232) · [第 19 条 · 列明手段与对应事项核对](条文补录14022.lean#L11) · [第 20 条 · 适用语境与履行义务](条文补录14040.lean#L249) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 22 条 · 主语或事项与履行记录](条文补录14014.lean#L30) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 24 条 · 同一义务下的连续要求记录](条文补录14002.lean#L266) · [第 25 条 · 工作措施与目标分列核对](条文补录14031.lean#L107) · [第 26 条 · 列举事项的分项归属](条文补录14016.lean#L12) · [第 27 条 · 适用语境与履行义务](条文补录14040.lean#L266) · [第 28 条 · 限定方式与履行义务](条文补录14040.lean#L283) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 30 条 · 适用语境与履行义务](条文补录14040.lean#L300) · [第 31 条 · 处分对象及认定核对](条文补录14010.lean#L47) · [第 32 条 · 处罚条件及认定核对](条文补录14010.lean#L65) · [第 33 条 · 何时开始施行](条文补录14201.lean#L73) |
| [巴音郭楞蒙古自治州燃气管理条例](原文/巴音郭楞蒙古自治州燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 适用语境与履行义务](条文补录14040.lean#L317) · [第 4 条 · 同一义务下的连续要求记录](条文补录14002.lean#L283) · [第 5 条 · 适用语境与履行义务](条文补录14040.lean#L334) · [第 6 条 · 适用语境与履行义务](条文补录14040.lean#L351) · [第 7 条 · 适用语境与履行义务](条文补录14040.lean#L368) · [第 8 条 · 机构身份与应办事项记录](条文补录14028.lean#L64) · [9](巴音郭楞蒙古自治州燃气管理条例.lean#L11) · [第 10 条 · 事项发生阶段核对](条文补录14017.lean#L11) · [第 11 条 · 适用语境与履行义务](条文补录14040.lean#L385) · [第 12 条 · 转引依据与办理记录](条文补录14024.lean#L26) · [第 13 条 · 义务限定核对·依据或标准](条文补录14035.lean#L12) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 16 条 · 完整前件与应办分支](条文补录14009.lean#L28) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 18 条 · 逐项要求的履行记录](条文补录14016.lean#L29) · [第 19 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 21 条 · 机构身份与应办事项记录](条文补录14028.lean#L82) · [第 22 条 · 主语或事项与履行记录](条文补录14014.lean#L48) · [第 23 条 · 机构身份与应办事项记录](条文补录14028.lean#L100) · [第 24 条 · 指定主体实际经办的核对](条文补录14027.lean#L95) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 26 条 · 事项发生阶段核对](条文补录14017.lean#L26) · [第 27 条 · 正向行为及其限定核对](条文补录14036.lean#L44) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 29 条 · 同一义务下的连续要求记录](条文补录14002.lean#L300) · [第 30 条 · 转引依据与办理记录](条文补录14024.lean#L42) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14008.lean#L12) · [第 32 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [33](巴音郭楞蒙古自治州燃气管理条例.lean#L28) · [第 34 条 · 机构身份与应办事项记录](条文补录14028.lean#L118) · [第 35 条 · 机构身份与应办事项记录](条文补录14028.lean#L136) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 37 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 40 条 · 工作措施与目标分列核对](条文补录14031.lean#L126) · [第 41 条 · 适用语境与履行义务](条文补录14040.lean#L402) · [第 42 条 · 同一义务下的连续要求记录](条文补录14002.lean#L317) · [第 43 条 · 分工和事项分别核对](条文补录14013.lean#L10) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 45 条 · 刑事责任分支](条文补录14037.lean#L13) · [第 46 条 · 刑事责任分支](条文补录14037.lean#L26) · [第 47 条 · 处罚条件及认定核对](条文补录14010.lean#L83) · [第 48 条 · 何时开始施行](条文补录14201.lean#L87) |
| [巴音郭楞蒙古自治州物业管理办法](原文/巴音郭楞蒙古自治州物业管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14039.lean#L26) · [第 3 条 · 机构身份与应办事项记录](条文补录14028.lean#L154) · [第 4 条 · 适用语境与履行义务](条文补录14040.lean#L419) · [第 5 条 · 机构身份与可选事项记录](条文补录14028.lean#L172) · [第 6 条 · 指定主体实际经办的核对](条文补录14027.lean#L112) · [第 7 条 · 机构身份与应办事项记录](条文补录14028.lean#L190) · [第 8 条 · 机构身份与应办事项记录](条文补录14028.lean#L208) · [第 9 条 · 指定主体实际经办的核对](条文补录14027.lean#L129) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 11 条 · 列举事项的分项归属](条文补录14016.lean#L46) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 13 条 · 适用语境与履行义务](条文补录14040.lean#L436) · [第 14 条 · 同句分段核对义务与义务](条文补录14030.lean#L12) · [第 15 条 · 限定方式与履行义务](条文补录14040.lean#L453) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 17 条 · 适用语境与禁止行为](条文补录14040.lean#L470) · [第 18 条 · 完整前件与应办分支](条文补录14009.lean#L45) · [第 19 条 · 指定事件之后的办理记录](条文补录14018.lean#L10) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [21](巴音郭楞蒙古自治州物业管理办法.lean#L11) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 23 条 · 完整前件与应办分支](条文补录14009.lean#L62) · [第 24 条 · 指定主体作出决定的核对](条文补录14027.lean#L146) · [第 25 条 · 单项禁止记录核对](条文补录14005.lean#L12) · [第 26 条 · 完整前件与应办分支](条文补录14009.lean#L79) · [第 27 条 · 适用语境与履行义务](条文补录14040.lean#L487) · [第 28 条 · 机构身份与应办事项记录](条文补录14028.lean#L226) · [第 29 条 · 按项核对办理规定](条文补录14020.lean#L12) · [30](巴音郭楞蒙古自治州物业管理办法.lean#L32) · [第 31 条 · 转引依据与办理记录](条文补录14024.lean#L58) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 35 条 · 完整前件与应办分支](条文补录14009.lean#L96) · [第 36 条 · 及时办理](条文补录14034.lean#L26) · [第 37 条 · 责令事项及前提核对](条文补录14010.lean#L101) · [第 38 条 · 何时开始施行](条文补录14201.lean#L101) |
| [巴音郭楞蒙古自治州红枣产业促进条例](原文/巴音郭楞蒙古自治州红枣产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14039.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L334) · [4](巴音郭楞蒙古自治州红枣产业促进条例.lean#L11) · [第 5 条 · 同一义务下的连续要求记录](条文补录14002.lean#L351) · [第 6 条 · 机构身份与应办事项记录](条文补录14028.lean#L244) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L368) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L385) · [第 9 条 · 正向行为及其限定核对](条文补录14036.lean#L60) · [第 10 条 · 同一义务下的连续要求记录](条文补录14002.lean#L402) · [第 11 条 · 同一义务下的连续要求记录](条文补录14002.lean#L419) · [第 12 条 · 适用语境与履行义务](条文补录14040.lean#L504) · [第 13 条 · 正向行为及其限定核对](条文补录14036.lean#L76) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 15 条 · 工作措施与目标分列核对](条文补录14031.lean#L145) · [第 16 条 · 机构身份与应办事项记录](条文补录14028.lean#L262) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L245) · [第 21 条 · 两项措施逐项核对](条文补录14031.lean#L164) · [第 22 条 · 指定主体实际经办的核对](条文补录14027.lean#L163) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 24 条 · 直接禁止行为](条文补录14038.lean#L13) · [第 25 条 · 适用语境与履行义务](条文补录14040.lean#L521) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 27 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 28 条 · 适用语境与履行义务](条文补录14040.lean#L538) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 30 条 · 机构身份与应办事项记录](条文补录14028.lean#L280) · [第 31 条 · 指定主体实际经办的核对](条文补录14027.lean#L180) · [第 32 条 · 适用语境与履行义务](条文补录14040.lean#L555) · [第 33 条 · 限定方式与履行义务](条文补录14040.lean#L572) · [第 34 条 · 机构身份与应办事项记录](条文补录14028.lean#L298) · [35](巴音郭楞蒙古自治州红枣产业促进条例.lean#L27) · [第 36 条 · 处分对象及认定核对](条文补录14010.lean#L119) · [第 37 条 · 处罚条件及认定核对](条文补录14010.lean#L137) · [第 38 条 · 何时开始施行](条文补录14201.lean#L115) |
| [库尔勒市城区养犬管理条例](原文/库尔勒市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14039.lean#L56) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 适用语境与履行义务](条文补录14040.lean#L589) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 机构身份与应办事项记录](条文补录14028.lean#L316) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L436) · [8](库尔勒市城区养犬管理条例.lean#L11) · [第 9 条 · 明示义务主体与共同条件](条文补录27201.lean#L198) · [第 10 条 · 制度运行与推行核对](条文补录14025.lean#L11) · [第 11 条 · 并列原则分项复核](条文补录14019.lean#L11) · [12](库尔勒市城区养犬管理条例.lean#L27) · [第 13 条 · 逐项要求的履行记录](条文补录14016.lean#L63) · [第 14 条 · 两处明示条件及对应事项核对](条文补录14008.lean#L30) · [第 15 条 · 择一事由的触发](条文补录14016.lean#L80) · [第 16 条 · 完整前件与应办分支](条文补录14009.lean#L113) · [第 17 条 · 建立或设立事项](条文补录14026.lean#L38) · [第 18 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 19 条 · 适用语境与履行义务](条文补录14040.lean#L606) · [第 20 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 21 条 · 列举的两种以上主体身份](条文补录31801.lean#L37) · [第 22 条 · 禁止行为与对象同案核对](条文补录14036.lean#L92) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 25 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 26 条 · 适用语境与行使权利](条文补录14040.lean#L623) · [第 27 条 · 完整前件与应办分支](条文补录14009.lean#L130) · [第 28 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 29 条 · 指定主体实际经办的核对](条文补录14027.lean#L197) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 31 条 · 指定主体实际经办的核对](条文补录14027.lean#L214) · [第 32 条 · 两处明示条件及对应事项核对](条文补录14008.lean#L48) · [第 33 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 34 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 35 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 36 条 · 同句分段核对义务与义务](条文补录14030.lean#L30) · [第 37 条 · 同版引条前件](条文补录14007.lean#L12) · [第 38 条 · 责令改正事项核对](条文补录14011.lean#L11) · [第 39 条 · 责令改正事项核对](条文补录14011.lean#L26) · [第 40 条 · 同版引款前件](条文补录14007.lean#L30) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 42 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 43 条 · 责令改正事项核对](条文补录14011.lean#L41) · [第 44 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 45 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 46 条 · 可选行为记录](条文补录14029.lean#L12) · [第 47 条 · 何时开始施行](条文补录14201.lean#L129) |
| [开都河流域生态环境保护条例](原文/开都河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L119) · [第 2 条 · 同版术语及简称与属类核对](条文补录14041.lean#L12) · [第 3 条 · 转引依据与办理记录](条文补录14024.lean#L74) · [第 4 条 · 主语或事项与履行记录](条文补录14014.lean#L66) · [第 5 条 · 机构身份与应办事项记录](条文补录14028.lean#L334) · [第 6 条 · 指定主体实际经办的核对](条文补录14027.lean#L231) · [第 7 条 · 适用语境与履行义务](条文补录14040.lean#L640) · [8](开都河流域生态环境保护条例.lean#L11) · [9](开都河流域生态环境保护条例.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录14040.lean#L657) · [第 11 条 · 适用语境与履行义务](条文补录14040.lean#L674) · [第 12 条 · 主语或事项与履行记录](条文补录14014.lean#L84) · [第 13 条 · 机构身份与应办事项记录](条文补录14028.lean#L352) · [第 14 条 · 同一义务下的连续要求记录](条文补录14002.lean#L453) · [第 15 条 · 适用语境与履行义务](条文补录14040.lean#L691) · [第 16 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [17](开都河流域生态环境保护条例.lean#L56) · [第 18 条 · 明示途径核对](条文补录14006.lean#L12) · [第 19 条 · 同一义务下的连续要求记录](条文补录14002.lean#L470) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 22 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 23 条 · 适用语境与履行义务](条文补录14040.lean#L708) · [第 24 条 · 适用语境与履行义务](条文补录14040.lean#L725) · [第 25 条 · 机构身份与应办事项记录](条文补录14028.lean#L370) · [第 26 条 · 适用语境与履行义务](条文补录14040.lean#L742) · [第 27 条 · 适用语境与履行义务](条文补录14040.lean#L759) · [第 28 条 · 转引依据与办理记录](条文补录14024.lean#L90) · [第 29 条 · 同一义务下的连续要求记录](条文补录14002.lean#L487) · [第 30 条 · 适用语境与履行义务](条文补录14040.lean#L776) · [第 31 条 · 义务中的两项关联记录](条文补录14021.lean#L12) · [第 32 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 33 条 · 义务限定核对·依据或标准](条文补录15001.lean#L12) · [第 34 条 · 适用语境与履行义务](条文补录14040.lean#L793) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 36 条 · 责令事项及前提核对](条文补录14010.lean#L155) · [第 37 条 · 刑事责任分支](条文补录14037.lean#L39) · [第 38 条 · 处分对象与直接责任核对](条文补录14012.lean#L11) · [第 39 条 · 两项措施逐项核对](条文补录14031.lean#L183) · [第 40 条 · 何时开始施行](条文补录14201.lean#L143) |
