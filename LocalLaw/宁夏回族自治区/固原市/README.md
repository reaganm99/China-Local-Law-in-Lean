# 固原市地方性法规

[返回宁夏回族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 359 / 359 个可计条号，其中 347 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [固原市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407)

按索引 2017-04-01 公布版本，2017-04-01 施行。

> 第三十二条　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，分组会议进行初步审议。

[第 32 条 · 一次审议的全体与分组会议程序 · 查看 Lean 形式化](固原市人民代表大会及其常务委员会立法程序规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次审议的全体与分组会议程序。常委会首次审议时全体会议听取提案人说明，分组初审 -/
def firstStandingCommitteeReading (firstReading plenaryHearsProponent groupPreliminaryReview : Bool) : Bool :=
  firstReading && plenaryHearsProponent && groupPreliminaryReview

theorem firstStandingCommitteeReadingBoundary :
    firstStandingCommitteeReading true true true = true ∧ firstStandingCommitteeReading true true false = false := by decide

example : firstStandingCommitteeReading true true true = true := by decide
example : firstStandingCommitteeReading true true false = false := by decide
```

</details>

> 第三十三条　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，分组会议对法规草案修改稿进行审议。

[第 33 条 · 二次审议的全体与分组会议程序 · 查看 Lean 形式化](固原市人民代表大会及其常务委员会立法程序规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次审议的全体与分组会议程序。常委会二次审议时全体会议听取法制委员会结果报告，分组审议修改稿 -/
def secondStandingCommitteeReading (secondReading plenaryHearsLegalCommitteeReport groupReviewsRevisedDraft : Bool) : Bool :=
  secondReading && plenaryHearsLegalCommitteeReport && groupReviewsRevisedDraft

theorem secondStandingCommitteeReadingBoundary :
    secondStandingCommitteeReading true true true = true ∧ secondStandingCommitteeReading true true false = false := by decide

example : secondStandingCommitteeReading true true true = true := by decide
example : secondStandingCommitteeReading true true false = false := by decide
```

</details>

> 第四十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要，印发给常务委员会会议，作为审议参阅资料。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](固原市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [固原市城市市容管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6)

索引公布日 2022-11-16，施行日 2023-01-01。

> 第三条　城市市容管理工作实行分级负责、专业管理、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](固原市城市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。四项明示原则依次是分级负责、专业管理、公众参与及社会监督。 -/
def appearancePrincipleRule (principle : Nat) : Bool :=
  principle == 1 || principle == 2 || principle == 3 || principle == 4

theorem AppearancePrinciple : appearancePrincipleRule 3 && appearancePrincipleRule 4 = true := by decide

example : appearancePrincipleRule 1 = true := by decide
example : appearancePrincipleRule 5 = false := by decide
```

</details>

> 第十条　建（构）筑物外立面或者顶部安装空调室外机、排气扇（管）、防盗窗(网)、遮阳（雨）篷、太阳能热水器等设施，应当规范设置、保证安全、保持整洁。

[第 10 条 · 设施设置要求 · 查看 Lean 形式化](固原市城市市容管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施设置要求。外立面和顶部适用设施应规范设置且安全整洁。 -/
def appearanceInstallationRequirementsRule (regular safe clean : Bool) : Bool :=
  regular && safe && clean

theorem AppearanceInstallationRequirements : appearanceInstallationRequirementsRule true true false = false := by decide

example : appearanceInstallationRequirementsRule true true true = true := by decide
example : appearanceInstallationRequirementsRule false true true = false := by decide
```

</details>

> 第二十七条　违反本条例规定，有下列情形之一的，由市、县（区）人民政府确定的市容管理部门依据职权责令限期改正，给予警告；逾期拒不改正的，处以罚款：
> 1.  在临街建（构）筑物外立面或者顶部安装空调室外机、排气扇（管）、防盗窗(网)、遮阳（雨）篷、太阳能热水器等设施不符合城市管理规定的，处以二十元至二百元的罚款；
> 2.  在临街建（构）筑物的阳台外、门窗外堆放、吊挂有碍城市容貌物品的，处以二十元至五十元的罚款；
> 3.  在建（构）筑物及其他设施以及树木上张贴、涂写、刻画的，处以一百元至一千元的罚款；情节严重的，处以五百元至二千元的罚款。

[第 27 条 · 逾期拒不改正时的罚款 · 查看 Lean 形式化](固原市城市市容管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期拒不改正时的罚款。第二项罚款区间为二十至五十元。 -/
def appearanceHangingFineRule (refusesAfterDeadline : Bool) (yuan : Nat) : Bool :=
  refusesAfterDeadline && decide (20 ≤ yuan ∧ yuan ≤ 50)

theorem AppearanceHangingFine : appearanceHangingFineRule true 50 = true ∧ appearanceHangingFineRule true 51 = false := by decide

example : appearanceHangingFineRule true 20 = true := by decide
example : appearanceHangingFineRule false 50 = false := by decide
```

</details>

### [固原市城市环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第六条　环境卫生管理实行责任区和责任人制度。责任区由城市管理部门划定。责任人在划定责任区域内负责做好环境卫生工作。
> （一）城市主次干道路、隧道、人行天桥等区域的环境卫生，由城市管理部门或者相关部门负责；
> （二）国家机关、团体、部队、企事业单位的管理区域，由本单位负责；
> （三）居民住宅区由物业服务企业负责；未实行物业管理的居民住宅区由所在地乡（镇）人民政府、街道办事处负责；
> （四）湖泊、流经城市的渠、沟、河等水域及沿岸的管理范围，由管理单位负责；
> （五）未纳入城市清扫保洁的街巷按照属地管理原则，由所在地乡（镇）人民政府、街道办事处负责；
> （六）商品交易市场、会展场所、便民摊点，由开办单位或者经营管理单位负责；
> （七）临街门店按照门前三包范围由物业管理者或者经营者负责；
> （八）机场、车站、停车场、公园、广场、景区、文化体育娱乐场所、公共绿地、绿化带等公共场所，由管理单位或者经营者负责；
> （九）建筑工地由施工单位负责；
> （十）公共厕所、垃圾中转站及其他环境卫生设施，由环境卫生专业管理单位或者产权人负责。
> 责任人或者管理人应当定期对易生蚊蝇、鼠害、病媒生物孳生的场所及设施进行消毒防疫。
> 除第一款规定区域外，其他建（构）筑物或者设施、场所的使用人为环境卫生责任区的责任人，但所有权人、管理人或者使用人之间约定管理责任的，由约定的责任人负责。

[第 6 条 · 居民住宅区责任归属 · 查看 Lean 形式化](固原市城市环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区责任归属。实行物业管理的住宅区由物业服务企业负责，未实行的由所在地乡镇人民政府或街道办事处负责。 -/
def localResidentialDuty (residential managedByPropertyService : Bool) : Bool :=
  residential && !managedByPropertyService

theorem localResidentialDutyCase  : localResidentialDuty true false = true := by
  simp [localResidentialDuty]

example : localResidentialDuty true false = true := by decide
example : localResidentialDuty true true = false := by decide
```

</details>

> 第九条　城市公共区域内的环境卫生实行机械化保洁作业。

[第 9 条 · 城市公共区域保洁 · 查看 Lean 形式化](固原市城市环境卫生管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共区域保洁。城市公共区域实行机械化保洁作业。 -/
def cleaningModeCompliant (publicUrbanArea mechanized : Bool) : Bool :=
  !publicUrbanArea || mechanized

theorem cleaningModeCompliantCase  : cleaningModeCompliant true true = true := by
  simp [cleaningModeCompliant]

example : cleaningModeCompliant true true = true := by decide
example : cleaningModeCompliant true false = false := by decide
```

</details>

> 第十五条　单位和个人应当按照规定的时间、地点、方式，分类倾倒、投放废弃物，不得随意倾倒、抛撒、堆放。
> 生活垃圾由产生垃圾的单位或者个人按照城市管理部门指定的地点分类投放。
> 处置建筑垃圾的单位，应当向城市管理部门提出申请，获得城市建筑垃圾处置核准后方可处置；单位和个人应当将装饰装修房屋产生的建筑垃圾单独运送、投放到指定场所，不得随意倾倒、抛撒、堆放或者混入生活垃圾。
> 住宿、餐饮以及机关、院校等单位产生的餐厨垃圾，应当单独收集和处置，或者委托有关单位收集和处置，不得直接将餐厨垃圾倒入排水管网；餐饮业经营者应当配备使用地面防护及油烟净化设施，避免对地面和空气造成污染。
> 医疗单位、生物制品生产单位、屠宰场等产生的带有病毒、病菌和其他有毒有害物质等特种垃圾，应当按照有关规定单独收集、运输，并集中进行无害化处理，不得混入生活垃圾。
> 清运垃圾采用分类、封闭方式，并按照规定的时间进行清运。做到日产日清、车走地净、容器整洁。

[第 15 条 · 第三款建筑垃圾处置核准 · 查看 Lean 形式化](固原市城市环境卫生管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款建筑垃圾处置核准。处置建筑垃圾的单位须向城市管理部门申请并取得核准后方可处置。 -/
def constructionWasteEligible (appliedToCityManagement approved : Bool) : Bool :=
  appliedToCityManagement && approved

theorem constructionWasteEligibleCase  : constructionWasteEligible true false = false := by
  simp [constructionWasteEligible]

example : constructionWasteEligible true true = true := by decide
example : constructionWasteEligible true false = false := by decide
```

</details>

### [固原市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a)

索引公布日 2023-08-07，施行日 2023-10-01。

> 第六条　单位和组织应当支持和参与文明行为促进工作：
> （一）开展群众性精神文明创建活动，选树道德模范等精神文明先进典型；
> （二）根据本行业、本单位特点，制定文明公约、道德守则和行业规范等；
> （三）将文明行为规范纳入学校教育、入职培训、岗位培训内容，开展文明行为教育；
> （四）用人单位在同等条件下可以优先录用和聘用各类先进人物；
> （五）承担文明行为促进工作职责的主管部门，可以在公民中聘请文明行为义务监督员，协助做好文明行为宣传教育工作，制止和纠正不文明行为；
> （六）有条件的场所和单位设立爱心服务点，设置独立的母婴室，配备自动体外除颤仪等急救设备，为需要帮助的公民提供便利服务；
> （七）其他相关文明行为促进工作。

[第 6 条 · 第四项优先录用和聘用 · 查看 Lean 形式化](固原市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项优先录用和聘用。同等条件下，用人单位可以优先录用和聘用先进人物。 -/
def preferredHiringAllowed (equalConditions advancedPerson : Bool) : Bool :=
  equalConditions && advancedPerson

theorem preferredHiringAllowedCase (advancedPerson : Bool) : preferredHiringAllowed false advancedPerson = false := by
  simp [preferredHiringAllowed]

example : preferredHiringAllowed true true = true := by decide
example : preferredHiringAllowed false true = false := by decide
```

</details>

> 第九条　市、县（区）人民政府及其有关部门（单位）应当科学规划、合理布局、建设完善下列公共基础设施、服务设施：
> （一）道路、桥梁、公共交通工具、非机动车道、交通标志标线、电子监控等交通设施；
> （二）人行横道、过街天桥、绿化照明和机动车、非机动车、电动自行车停车泊位、充电桩等市政设施；
> （三）盲道、缘石坡道、残疾人专用停车位等无障碍设施；
> （四）公共厕所、生活垃圾分类处置、污水收集处理等环卫设施；
> （五）新时代文明实践中心（所、站）、规划馆、体育场（馆）、图书馆、文化馆、博物馆、美术馆、音乐馆、科技馆、影剧院等公共文化服务设施；
> （六）社会主义核心价值观、创建文明城市等公益广告宣传设施；
> （七）窗口单位和公共场所设置母婴室、无障碍卫生间、志愿服务站等便民设施设备；
> （八）其他与文明行为促进工作有关的设施。

[第 9 条 · 第三项无障碍设施 · 查看 Lean 形式化](固原市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项无障碍设施。市县区人民政府及其有关部门单位负有规划、合理布局及建设完善无障碍设施的职责。 -/
def accessibilityDutyMet (coveredBody planned properlyLocated builtAndImproved : Bool) : Bool :=
  !coveredBody || (planned && properlyLocated && builtAndImproved)

theorem accessibilityDutyMetCase  : accessibilityDutyMet true true true false = false := by
  simp [accessibilityDutyMet]

example : accessibilityDutyMet true true true true = true := by decide
example : accessibilityDutyMet true true true false = false := by decide
```

</details>

> 第十条　公民应当遵守下列文明行为：
> （一）爱国守法，明礼诚信，团结友善，勤俭自强，敬业奉献；
> （二）邻里和睦，相互尊重，互帮互助，和谐相处，家庭和美，尊老爱幼，夫妻和睦，传承家风；
> （三）移风易俗，文明节庆，文明嫁娶，文明祭祀，绿色殡葬；
> （四）文明上网，理性表达，传播先进文化，抵制网络暴力、网络谣言、不良信息；
> （五）文明用餐，拒食野味，节约粮食，使用公筷公勺，践行“光盘行动”；
> （六）文明旅游，爱护旅游设施，尊重当地风俗，遵守景区景点秩序和旅游行为规范，服从引导管理；
> （七）文明营运，保持车身内外整洁，车厢干净无异味，营运车辆驾驶人用语文明、服务规范，杜绝甩客、欺客和拒载等行为；
> （八）文明服务，诚信经营，自觉履约，遵守商业道德，拒绝参与和包庇、纵容违规售卖等不文明商业活动；
> （九）健康卫生，从事食品加工制作、接触直接入口食品工作的餐饮服务从业人员按规定佩戴口罩和工作衣帽；
> （十）垃圾分类，单位或者个人在指定地点分类投放生活垃圾，生活垃圾收集、运输单位分类收集、运输生活垃圾。

[第 10 条 · 第十项生活垃圾投放 · 查看 Lean 形式化](固原市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十项生活垃圾投放。单位或者个人应当在指定地点分类投放生活垃圾。 -/
def householdWasteDeposit (designatedPlace sorted : Bool) : Bool :=
  designatedPlace && sorted

theorem householdWasteDepositCase (sorted : Bool) : householdWasteDeposit false sorted = false := by
  simp [householdWasteDeposit]

example : householdWasteDeposit true true = true := by decide
example : householdWasteDeposit false true = false := by decide
```

</details>

> 第十一条　在全社会倡导下列文明行为：
> （一）绿色生活，参与全民阅读、全民健身、爱国卫生运动等活动，践行文明健康绿色环保生活方式；
> （二）低碳出行，优先选择步行、骑行、乘坐公共交通工具，爱护和合理使用共享交通工具；
> （三）理性消费，优先使用可循环利用的产品，拒绝过度包装，减少使用一次性消费品；
> （四）传承文脉，保护历史文化遗址遗迹和传统村落、古村落、古树名木，保护城乡特色风貌；
> （五）志愿服务，参与邻里互助、扶贫济困、扶老救孤、恤病助残、助医助学、生态保护、乡村振兴、社区治理、法律服务、赛会服务等志愿服务活动；
> （六）匡扶正义，拾金不昧，救死扶伤，助人为乐，弘扬正气；
> （七）无偿献血，捐献造血干细胞、人体器官（组织）、遗体；
> （八）其他有益于社会文明进步的行为。

[第 11 条 · 第二项低碳出行倡导 · 查看 Lean 形式化](固原市文明行为促进条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项低碳出行倡导。步行、骑行、公共交通均为倡导优先选择的出行方式。 -/
def preferredTravelMode (walking cycling publicTransport : Bool) : Bool :=
  walking || cycling || publicTransport

theorem preferredTravelModeCase  : preferredTravelMode false false true = true := by
  simp [preferredTravelMode]

example : preferredTravelMode false true false = true := by decide
example : preferredTravelMode false false false = false := by decide
```

</details>

> 第二十一条　违反本条例第十三条第一项、第二项、第三项规定，行人未走人行道或者未按照规定靠路边行走、横过机动车道的，由公安交通管理部门处警告或者十元罚款，未按交通信号指示通行，跨越、倚坐道路隔离设施的，由公安交通管理部门处警告或者三十元罚款；驾驶非机动车违反规定停放的，由公安交通管理部门处二十元罚款，未依法登记、悬挂号牌上道路行驶的，由公安交通管理部门处三十元罚款；驾驶机动车违反规定停车或者临时停车，妨碍其他车辆、行人通行的，行经人行横道，不按规定减速、停车、避让行人的，由公安交通管理部门处一百元罚款。

[第 21 条 · 行人违反交通信号的处罚 · 查看 Lean 形式化](固原市文明行为促进条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行人违反交通信号的处罚。公安交通管理部门对未按交通信号指示通行的行人处警告或三十元罚款。 -/
def pedestrianSignalFineValid (trafficPolice : Bool) (yuan : Nat) : Bool :=
  trafficPolice && decide (yuan = 30)

theorem pedestrianSignalFineValidCase  : pedestrianSignalFineValid true 30 = true := by
  simp [pedestrianSignalFineValid]

example : pedestrianSignalFineValid true 30 = true := by decide
example : pedestrianSignalFineValid true 10 = false := by decide
```

</details>

> 第二十四条　有关部门（单位）及其工作人员在文明行为促进工作中，玩忽职守、滥用职权、徇私舞弊的，由相关主管机关按照规定给予处分，构成犯罪的，依法追究刑事责任。

[第 24 条 · 主管机关处分 · 查看 Lean 形式化](固原市文明行为促进条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关处分。有关部门单位及其工作人员在文明行为促进工作中有玩忽职守、滥用职权或徇私舞弊行为的，由相关主管机关依规处分。 -/
def disciplineRequired (inPromotionWork neglect abuse favoritism : Bool) : Bool :=
  inPromotionWork && (neglect || abuse || favoritism)

theorem disciplineRequiredCase  : disciplineRequired true false true false = true := by
  simp [disciplineRequired]

example : disciplineRequired true false true false = true := by decide
example : disciplineRequired false true true true = false := by decide
```

</details>

### [固原市河道管理保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa)

索引公布日 2024-10-10，施行日 2025-01-01。

> 第一条　为了加强河道管理保护，发挥河道综合功能，推动高质量发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》、《中华人民共和国河道管理条例》等有关法律法规，结合固原市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](固原市河道管理保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举三项目的。 -/
def riverPurposeRule (purpose : Nat) : Bool :=
  purpose == 1 || purpose == 2 || purpose == 3

theorem RiverPurpose : riverPurposeRule 1 && riverPurposeRule 2 = true := by decide

example : riverPurposeRule 3 = true := by decide
example : riverPurposeRule 4 = false := by decide
```

</details>

> 第十一条　全面推行河长湖长制。市、县（区）设立总河长，总河长是本行政区域全面推行河长湖长制工作第一责任人，负责组织领导本行政区域内河道管理保护工作。市、县（区）、乡（镇）设立河长湖长，对辖区内相应河道的管理保护负直接责任，明晰跨行政区域河道管理职责，协调上下游、左右岸实行联防联控，督导下一级河长湖长履职工作。

[第 11 条 · 总河长设置 · 查看 Lean 形式化](固原市河道管理保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总河长设置。市及县区设立总河长。层级一至三依次为市、县区及乡镇。 -/
def chiefRiverOfficerRule (level : Nat) : Bool :=
  level == 1 || level == 2

theorem ChiefRiverOfficer : chiefRiverOfficerRule 2 = true := by decide

example : chiefRiverOfficerRule 1 = true := by decide
example : chiefRiverOfficerRule 3 = false := by decide
```

</details>

> 第十四条　推行河长湖长、警长、检察长联动工作机制，建立信息共享、联合巡查、协同办案等工作制度，促进行政执法、刑事执法、检察监督有效衔接，依法打击涉河湖违法犯罪行为，提高河道管理保护行政执法质量。

[第 14 条 · 联动工作制度 · 查看 Lean 形式化](固原市河道管理保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联动工作制度。信息共享、联合巡查和协同办案为明列制度。 -/
def riverJointProceduresRule (procedure : Nat) : Bool :=
  procedure == 1 || procedure == 2 || procedure == 3

theorem RiverJointProcedures : riverJointProceduresRule 1 && riverJointProceduresRule 2 = true := by decide

example : riverJointProceduresRule 3 = true := by decide
example : riverJointProceduresRule 4 = false := by decide
```

</details>

> 第十八条　在河道管理范围内，禁止下列行为：
> （一）建设妨碍行洪、排涝、过水的围堤、阻水渠道、阻水道路和建筑物等；
> （二）种植阻碍行洪的林木、高秆作物（堤防防护林除外）；
> （三）设置拦河渔具、养鱼网箱，在开放水域养殖、投放外来物种和其他非本地物种种质资源；
> （四）弃置、倾倒或者填埋石渣、煤灰、泥土、垃圾等固体废弃物，丢弃动物尸体，清洗装贮过油类或者有毒有害物品的车辆、容器，擅自设置排污口，排放未达标的污水、废水；
> （五）侵占和毁坏河道堤防、护岸、涵闸、泵站等水工程建筑物及防汛、水文、水质、地质、工程监测等配套设施设备；
> （六）围垦河道、开垦荒地，侵占自然湿地等水源涵养空间，擅自砍伐河道两岸的林木；
> （七）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
> （八）法律、法规禁止的其他行为。

[第 18 条 · 妨碍行洪的种植 · 查看 Lean 形式化](固原市河道管理保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍行洪的种植。管理范围内禁止阻碍行洪的种植，堤防防护林除外。 -/
def riverPlantingBanRule (inside obstructs protectionForest : Bool) : Bool :=
  inside && obstructs && !protectionForest

theorem RiverPlantingBan : riverPlantingBanRule true true true = false := by decide

example : riverPlantingBanRule true true false = true := by decide
example : riverPlantingBanRule false true false = false := by decide
```

</details>

### [固原市清水河流域协同保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150)

索引公布日 2025-10-09，施行日 2025-11-01。

> 第七条　清水河流域保护坚持山水林田湖草沙一体化保护和修复，统筹上下游、干支流、左右岸生态保护，推进水土保持和污染防治综合治理，实施退耕还林（草）、水源涵养、林木抚育等生态治理措施，维护清水河流域生态功能稳定，改善生态环境质量。

[第 7 条 · 统筹生态保护原则 · 查看 Lean 形式化](固原市清水河流域协同保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统筹生态保护原则。保护清水河流域时，应统筹上下游、干支流和左右岸的生态保护。 -/
def coordinationComplete (upperLower mainTributaries leftRight : Bool) : Bool :=
  upperLower && mainTributaries && leftRight

theorem coordinationCompleteCase (upperLower mainTributaries : Bool) : coordinationComplete upperLower mainTributaries false = false := by
  simp [coordinationComplete]

example : coordinationComplete true true true = true := by decide
example : coordinationComplete true true false = false := by decide
```

</details>

> 第二十条　市人民政府和清水河流域县（区）人民政府应当与吴忠市、中卫市同级人民政府建立清水河流域水环境突发事件预警和协同处置机制，发生暴雨、洪水、严重或者持续干旱等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。

[第 20 条 · 突发事件协同应急 · 查看 Lean 形式化](固原市清水河流域协同保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件协同应急。有关市县区政府在流域发生自然灾害、水污染事件等突发情况时，应协同采取应急预防和处置措施。 -/
def jointEmergencyRequired (inBasin naturalDisaster waterPollutionIncident otherEmergency : Bool) : Bool :=
  inBasin && (naturalDisaster || waterPollutionIncident || otherEmergency)

theorem jointEmergencyRequiredCase  : jointEmergencyRequired true false true false = true := by
  simp [jointEmergencyRequired]

example : jointEmergencyRequired true false true false = true := by decide
example : jointEmergencyRequired false false true false = false := by decide
```

</details>

### [固原市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc)

索引公布日 2018-09-28，施行日 2018-11-01。

> 第一条　为了加强烟花爆竹燃放管理，减少环境污染，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》和《宁夏回族自治区烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强燃放管理和减少环境污染。 -/
def fireworksPurposeRule (purpose : Nat) : Bool :=
  purpose == 1 || purpose == 2

theorem FireworksPurpose : fireworksPurposeRule 1 && fireworksPurposeRule 2 = true := by decide

example : fireworksPurposeRule 2 = true := by decide
example : fireworksPurposeRule 3 = false := by decide
```

</details>

> 第二条　本市行政区域内烟花爆竹的燃放及其管理适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。市内燃放及其管理属于条例适用范围。 -/
def fireworksLocalScopeRule (inCity discharge management : Bool) : Bool :=
  inCity && (discharge || management)

theorem FireworksLocalScope : fireworksLocalScopeRule false false true = false := by decide

example : fireworksLocalScopeRule true false true = true := by decide
example : fireworksLocalScopeRule true false false = false := by decide
```

</details>

> 第三条　市、县（区）人民政府应当加强对烟花爆竹燃放管理，建立烟花爆竹燃放管理联席会议制度，综合协调烟花爆竹燃放管理工作中的重大事项，完善烟花爆竹燃放管理工作责任制及考核问责机制，将烟花爆竹燃放管理作为文明创建和社会治安综合治理的重要内容。
> 乡（镇）人民政府、街道办事处负责本辖区内烟花爆竹燃放管理，将烟花爆竹管理纳入社会治安综合治理，加强组织协调、指导监督、宣传教育和引导劝阻等工作。

[第 3 条 · 联席会议 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议。市及县区政府建立联席会议制度。 -/
def fireworksJointMeetingRule (level : Nat) : Bool :=
  level == 1 || level == 2

theorem FireworksJointMeeting : fireworksJointMeetingRule 1 && fireworksJointMeetingRule 2 = true := by decide

example : fireworksJointMeetingRule 2 = true := by decide
example : fireworksJointMeetingRule 3 = false := by decide
```

</details>

> 第五条　本市行政区域内, 烟花爆竹实行限制燃放。
> 固原市城市建成区为限制燃放烟花爆竹区域，具体限制燃放的时间、种类由市人民政府确定并公布。
> 县（区）限制燃放烟花爆竹的时间、地点和种类，由县（区）人民政府确定并公布。

[第 5 条 · 限制事项的公布 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制事项的公布。县区政府确定并公布时间、地点及种类。 -/
def countyFireworksPublicationRule (time place category : Bool) : Bool :=
  time && place && category

theorem CountyFireworksPublication : countyFireworksPublicationRule true false true = false := by decide

example : countyFireworksPublicationRule true true true = true := by decide
example : countyFireworksPublicationRule false true true = false := by decide
```

</details>

> 第六条　下列地点禁止燃放烟花爆竹：
> （一）车站、机场等交通枢纽以及城市主干道、铁路线路安全保护区以及周边100米以内；
> （二）加油（气）站、液化气供应站（点）、油库、仓库、机动车停车场、输油（气）管道等禁火区或者其他生产、经营、储存易燃、易爆危险物品的场所以及周边100米以内；
> （三）输变电设施安全保护区；
> （四）学校、幼儿园、医疗机构、养老机构以及周边100米以内；
> （五）图书馆、博物馆、文物保护区等公共文化场所以及周边200米以内；
> （六）林区、草原、公园、绿地、风景名胜区等重点防火区以及周边500米以内；
> （七）商场、集贸市场、文化娱乐场所等人员密集场所；
> （八）县级以上地方人民政府规定并公布的其他场所。
> 禁止燃放地点及其周边具体范围，上述各单位应当设置明显的禁止燃放烟花爆竹警示标识。

[第 6 条 · 警示标识义务 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识义务。适用单位须设置标识且标识须明显。 -/
def fireworksWarningSignRule (setUp conspicuous : Bool) : Bool :=
  setUp && conspicuous

theorem FireworksWarningSign : fireworksWarningSignRule true false = false := by decide

example : fireworksWarningSignRule true true = true := by decide
example : fireworksWarningSignRule false true = false := by decide
```

</details>

> 第七条　限制、禁止燃放烟花爆竹区域，禁止设置烟花爆竹批发和零售点。

[第 7 条 · 批发零售设点管理 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发零售设点管理。限制区或禁止区禁止设批发或零售点。 -/
def fireworksSalesPointBanRule (restricted prohibited wholesale retail : Bool) : Bool :=
  (restricted || prohibited) && (wholesale || retail)

theorem FireworksSalesPointBan : fireworksSalesPointBanRule true false false true = true := by decide

example : fireworksSalesPointBanRule false true true false = true := by decide
example : fireworksSalesPointBanRule false false true true = false := by decide
```

</details>

> 第八条　重污染天气黄色以上预警信息发布期间，本市行政区域预警范围内禁止燃放烟花爆竹。
> 高考、中考等期间，本市行政区域内禁止燃放烟花爆竹。

[第 8 条 · 污染预警期间的行政限制 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染预警期间的行政限制。发布黄色以上预警期间，对本市行政区域内预警范围适用限制。 -/
def fireworksAlertRestrictionRule (issued inCity inAlertArea yellowOrHigher : Bool) : Bool :=
  issued && inCity && inAlertArea && yellowOrHigher

theorem FireworksAlertRestriction : fireworksAlertRestrictionRule true true true true = true := by decide

example : fireworksAlertRestrictionRule true true true true = true := by decide
example : fireworksAlertRestrictionRule true true false true = false := by decide
```

</details>

> 第九条　重大庆典活动需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照安全分级管理的规定，向公安部门提出申请，取得《焰火燃放许可证》，在指定的时间和地点燃放。

[第 9 条 · 申请及许可行政程序 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请及许可行政程序。适用的大型活动主办单位向公安部门申请并取得许可证。 -/
def fireworksPermitProcedureRule (appliedToPolice obtainedPermit : Bool) : Bool :=
  appliedToPolice && obtainedPermit

theorem FireworksPermitProcedure : fireworksPermitProcedureRule true false = false := by decide

example : fireworksPermitProcedureRule true true = true := by decide
example : fireworksPermitProcedureRule false true = false := by decide
```

</details>

> 第十条　燃放烟花爆竹应当遵守下列规定：
> （一）不得将点燃的烟花爆竹向行人、车辆、建筑物、构筑物、窨井投射、抛掷；
> （二）不得将点燃的烟花爆竹对准和指向容易引起燃烧、爆炸的物品;
> （三）不得妨碍行人、车辆安全通行和影响交通秩序；
> （四）不得在房屋公共走廊、楼道、屋顶、阳台、窗户燃放烟花爆竹；
> （五）不得采用其他危害公共安全和人身、财产安全的燃放方式。

[第 10 条 · 通行和交通秩序限制 · 查看 Lean 形式化](固原市烟花爆竹燃放管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通行和交通秩序限制。燃放不得妨碍行人或车辆安全通行，也不得影响交通秩序。 -/
def fireworksTrafficRestrictionRule (blocksPedestrians blocksVehicles disruptsOrder : Bool) : Bool :=
  blocksPedestrians || blocksVehicles || disruptsOrder

theorem FireworksTrafficRestriction : fireworksTrafficRestrictionRule false false true = true := by decide

example : fireworksTrafficRestrictionRule false true false = true := by decide
example : fireworksTrafficRestrictionRule false false false = false := by decide
```

</details>

### [固原市移风易俗促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81)

索引公布日 2025-08-11，施行日 2025-10-01。

> 第三条　移风易俗促进工作应当坚持中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持法治、德治、自治相结合，坚持倡导与规范、教育与治理、激励与处罚相结合。

[第 3 条 · 治理方式原则 · 查看 Lean 形式化](固原市移风易俗促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理方式原则。法治、德治、自治相结合。 -/
def customsGovernancePrincipleRule (law virtue autonomy : Bool) : Bool :=
  law && virtue && autonomy

theorem CustomsGovernancePrinciple : customsGovernancePrincipleRule true true false = false := by decide

example : customsGovernancePrincipleRule true true true = true := by decide
example : customsGovernancePrincipleRule false true true = false := by decide
```

</details>

> 第十二条　禁止实施下列丧葬行为：
> （一）占用公共道路、场所、设施搭设灵堂等妨碍公共秩序和安全；
> （二）正常休息时间播放哀乐、鸣放鞭炮等干扰居民正常生活；
> （三）散埋乱葬、骨灰盒装棺材埋葬；
> （四）修建豪华墓、活人墓、骨灰房、家族墓、宗族墓等；
> （五）在陵园、公墓和森林草原防火区域内的墓地祭扫活动中焚香烧纸引火、燃放烟花爆竹；
> （六）法律、法规禁止的其他行为。

[第 12 条 · 占用公共空间的丧葬活动 · 查看 Lean 形式化](固原市移风易俗促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用公共空间的丧葬活动。占用公共道路等搭设灵堂并妨碍公共秩序或安全的行为被禁止。 -/
def funeralPublicSpaceBanRule (occupiesPublicSpace setsUpMemorial disruptsOrderOrSafety : Bool) : Bool :=
  occupiesPublicSpace && setsUpMemorial && disruptsOrderOrSafety

theorem FuneralPublicSpaceBan : funeralPublicSpaceBanRule true true true = true := by decide

example : funeralPublicSpaceBanRule true true true = true := by decide
example : funeralPublicSpaceBanRule true true false = false := by decide
```

</details>

> 第十九条　对违反本条例规定的行为，任何单位和个人有劝阻并向有关部门投诉、举报的权利。
> 以暴力抗拒监督检查、打击报复监督人和举报人的，依据相关法律、法规处理。

[第 19 条 · 投诉举报权 · 查看 Lean 形式化](固原市移风易俗促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报权。单位和个人均可就违反条例行为向有关部门投诉举报。 -/
def customsReportingRightRule (violation organization individual : Bool) : Bool :=
  violation && (organization || individual)

theorem CustomsReportingRight : customsReportingRightRule true true false && customsReportingRightRule true false true = true := by decide

example : customsReportingRightRule true false true = true := by decide
example : customsReportingRightRule false true false = false := by decide
```

</details>

### [固原市红色文化遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3)

索引公布日 2019-12-02，施行日 2020-01-01。

> 第三条　本条例所称红色文化遗址是指新民主主义革命时期，中国共产党领导各族人民进行革命活动所遗留的具有纪念教育意义或者史料价值的重要历史活动场所、遗址、遗迹、实物及其纪念设施。包括：
> （一）具有纪念意义、教育意义或者史料价值的场所、史迹、文献资料、实物和代表性建筑等；
> （二）重要人物故居、旧居、住宿地、活动地；
> （三）重大战役战斗遗址、遗迹和具有重要影响的烈士事迹发生地或者烈士纪念设施；
> （四）重要机构旧址；
> （五）红色纪念馆、纪念碑、纪念亭、纪念园等；
> （六）其他与红色文化相关的具有代表性的遗址、遗迹、文献资料和实物。

[第 3 条 · 定义总括条件 · 查看 Lean 形式化](固原市红色文化遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义总括条件。革命时期和领导下革命活动遗留条件均须具备，纪念教育意义与史料价值至少具备一项。 -/
def siteCriteria (inPeriod revolutionaryRelic commemorativeEducational historical : Bool) : Bool :=
  inPeriod && revolutionaryRelic && (commemorativeEducational || historical)

theorem siteCriteriaCase  : siteCriteria true true false true = true := by
  simp [siteCriteria]

example : siteCriteria true true false true = true := by decide
example : siteCriteria true false true true = false := by decide
```

</details>

> 第十七条　红色文化遗址及其保护范围内不得从事下列活动：
> （一）擅自改建、迁移、拆除红色文化遗址的；
> （二）在红色文化遗址及其附属设施上刻划、涂污或者张贴广告的；
> （三）污损、损坏或者擅自移动、拆除保护标志的；
> （四）未经批准建设与红色文化遗址保护无关的建筑物、构筑物的；
> （五）堆放易燃、易爆、易腐蚀性等危险品或者排放污染物的；
> （六）倾倒、焚烧垃圾或者其他废弃物的；
> （七）采石、采矿、取土、毁林、开荒、射击、狩猎、圈养、建墓、爆破、钻探、挖掘的；
> （八）其他对红色文化遗址造成破坏性影响的。

[第 17 条 · 第四项建设限制 · 查看 Lean 形式化](固原市红色文化遗址保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项建设限制。在遗址或其保护范围内，建设与保护无关的建筑物或构筑物须取得批准。 -/
def unauthorizedConstruction (inProtectedArea unrelated approved : Bool) : Bool :=
  inProtectedArea && unrelated && !approved

theorem unauthorizedConstructionCase (inProtectedArea unrelated : Bool) : unauthorizedConstruction inProtectedArea unrelated true = false := by
  simp [unauthorizedConstruction]

example : unauthorizedConstruction true true false = true := by decide
example : unauthorizedConstruction true true true = false := by decide
```

</details>

### [固原市须弥山石窟保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第十一条　须弥山石窟保护范围内和建设控制地带内，禁止从事下列活动：
> （一）爆破、钻探、挖掘等；
> （二）采沙、采石、采矿、取土、修坟、开荒、伐木等；
> （三）在文物和保护设施、标志、界碑上张贴、涂写、刻划和攀登；
> （四）在禁止拍摄区域内进行拍摄活动；
> （五）乱倒垃圾，排放废水、废气、废渣和其他污染物；
> （六）运输、遗弃或者存放易燃、易爆、有毒和放射性、腐蚀性危险物品；
> （七）射击、狩猎、放牧、攀岩、野炊烧烤；
> （八）擅自进行测绘文物、建筑物、构筑物；
> （九）其他可能影响文物及其建筑物、构筑物安全以及环境风貌的活动。

[第 11 条 · 第（三）、（四）、（五）、（八）项 · 查看 Lean 形式化](固原市须弥山石窟保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）、（四）、（五）、（八）项。在保护范围或建设控制地带内，禁止在文物等指定对象上张贴、涂写、刻划和攀登，在禁拍区域拍摄，乱倒垃圾或排放污染物，以及擅自测绘指定对象。 -/
def selectedActivityProhibited
    (inProtectedArea inConstructionControlZone targetsProtectedObject postingMarkingCarvingOrClimbing
      inNoPhotographyArea photographing dumpingGarbage dischargingPollutants
      surveysDesignatedObject authorizedSurvey : Bool) : Bool :=
  (inProtectedArea || inConstructionControlZone) &&
    ((targetsProtectedObject && postingMarkingCarvingOrClimbing) ||
      (inNoPhotographyArea && photographing) || dumpingGarbage || dischargingPollutants ||
      (surveysDesignatedObject && !authorizedSurvey))

theorem selectedProhibitionWithinEitherZone
    (inProtectedArea inConstructionControlZone : Bool)
    (inZone : inProtectedArea = true ∨ inConstructionControlZone = true) :
    selectedActivityProhibited inProtectedArea inConstructionControlZone
      false false false false true false false false = true := by
  rcases inZone with h | h <;> simp [selectedActivityProhibited, h]

example : selectedActivityProhibited false true false false true true false false false false = true := by
  decide

example : selectedActivityProhibited true false false false false false false false true true = false := by
  decide

example : selectedActivityProhibited false false false false false false true false false false = false := by
  decide
```

</details>

### [固原古城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb)

索引公布日 2026-08-03。

> 第二十四条　本条例自2026年10月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [固原市人民代表大会及其常务委员会立法程序规定](原文/固原市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 8 条 · 义务](行为规范001.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 义务](行为规范001.lean#L73) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L28) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 并列行为核对](条文补录2301.lean#L26) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L12) · [32](固原市人民代表大会及其常务委员会立法程序规定.lean#L44) · [33](固原市人民代表大会及其常务委员会立法程序规定.lean#L58) · [第 34 条 · 条件义务](条文补录401.lean#L54) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [40](固原市人民代表大会及其常务委员会立法程序规定.lean#L13) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L40) · [第 46 条 · 可选办理方式](条文补录3101.lean#L54) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 48 条 · 阶段义务](条文补录501.lean#L28) · [第 49 条 · 直接负责事项](条文补录801.lean#L26) · [第 50 条 · 主体许可行为](条文补录901.lean#L25) · [第 51 条 · 决定审批主体](条文补录2201.lean#L12) · [第 52 条 · 过半数](条文补录101.lean#L39) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 55 条 · 义务](行为规范001.lean#L81) · [第 56 条 · 条件义务](条文补录401.lean#L67) · [第 57 条 · 条件义务](条文补录401.lean#L80) · [第 58 条 · 报告报送要求](条文补录2401.lean#L24) · [第 59 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 60 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 61 条 · 必经手续要求](条文补录3501.lean#L13) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [固原市城市市容管理条例](原文/固原市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](固原市城市市容管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 组织活动](条文补录1701.lean#L25) · [第 6 条 · 配合职责核对](条文补录2801.lean#L52) · [第 7 条 · 办理管理主体](条文补录2201.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L103) · [第 9 条 · 条件义务](条文补录401.lean#L119) · [10](固原市城市市容管理条例.lean#L24) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 禁止行为](条文补录001.lean#L58) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 条件义务](条文补录401.lean#L145) · [第 15 条 · 条件义务](条文补录401.lean#L158) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 禁止行为](条文补录001.lean#L74) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 条件义务](条文补录401.lean#L210) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 24 条 · 及时办理](条文补录1201.lean#L26) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 法律法规转致](条文补录1001.lean#L52) · [27](固原市城市市容管理条例.lean#L37) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 30 条 · 何时开始施行](条文补录001.lean#L90) |
| [固原市城市环境卫生管理条例](原文/固原市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [6](固原市城市环境卫生管理条例.lean#L11) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L53) · [9](固原市城市环境卫生管理条例.lean#L37) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 及时办理](条文补录1201.lean#L39) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 并列措施记录核对](条文补录14801.lean#L12) · [15](固原市城市环境卫生管理条例.lean#L51) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 18 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 19 条 · 分项义务](条文补录301.lean#L47) · [第 20 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 21 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L12) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 禁止](行为规范001.lean#L16) · [第 26 条 · 禁止](行为规范001.lean#L20) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 责令事项核对](条文补录2601.lean#L12) · [第 29 条 · 限期指令核对](条文补录2601.lean#L26) · [第 30 条 · 限期指令核对](条文补录2601.lean#L40) · [第 31 条 · 责令事项核对](条文补录2601.lean#L54) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 34 条 · 何时开始施行](条文补录14201.lean#L31) |
| [固原市文明行为促进条例](原文/固原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L69) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L223) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [6](固原市文明行为促进条例.lean#L11) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [9](固原市文明行为促进条例.lean#L32) · [10](固原市文明行为促进条例.lean#L54) · [11](固原市文明行为促进条例.lean#L78) · [第 12 条 · 禁止行为](条文补录001.lean#L103) · [第 13 条 · 禁止行为](条文补录001.lean#L121) · [第 14 条 · 禁止行为](条文补录001.lean#L138) · [第 15 条 · 禁止行为](条文补录001.lean#L155) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 18 条 · 周期办理](条文补录1201.lean#L52) · [第 19 条 · 罚款区间](数值规则.lean#L24) · [第 20 条 · 罚款区间](条文补录001.lean#L171) · [21](固原市文明行为促进条例.lean#L100) · [第 22 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 23 条 · 法律法规转致](条文补录1001.lean#L117) · [24](固原市文明行为促进条例.lean#L114) · [第 25 条 · 何时开始施行](条文补录001.lean#L184) |
| [固原市河道管理保护条例](原文/固原市河道管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa) | 25 | [1](固原市河道管理保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L86) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 会同办理](条文补录1201.lean#L65) · [11](固原市河道管理保护条例.lean#L24) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 13 条 · 办理管理主体](条文补录2201.lean#L38) · [14](固原市河道管理保护条例.lean#L37) · [第 15 条 · 标准规范核对](条文补录1401.lean#L52) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [18](固原市河道管理保护条例.lean#L50) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 并列四项任务](条文补录1101.lean#L52) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 24 条 · 法律法规转致](条文补录1001.lean#L130) · [第 25 条 · 何时开始施行](条文补录001.lean#L197) |
| [固原市清水河流域协同保护条例](原文/固原市清水河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L110) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [7](固原市清水河流域协同保护条例.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L114) · [第 10 条 · 义务](行为规范001.lean#L118) · [第 11 条 · 义务](行为规范001.lean#L122) · [第 12 条 · 义务](行为规范001.lean#L126) · [第 13 条 · 义务](行为规范001.lean#L130) · [第 14 条 · 义务](行为规范001.lean#L134) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 义务](行为规范001.lean#L142) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L146) · [20](固原市清水河流域协同保护条例.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L150) · [第 22 条 · 义务](行为规范001.lean#L154) · [第 23 条 · 义务](行为规范001.lean#L158) · [第 24 条 · 法律法规转致](条文补录1001.lean#L143) · [第 25 条 · 何时开始施行](条文补录001.lean#L210) |
| [固原市烟花爆竹燃放管理条例](原文/固原市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc) | 17 | [1](固原市烟花爆竹燃放管理条例.lean#L11) · [2](固原市烟花爆竹燃放管理条例.lean#L24) · [3](固原市烟花爆竹燃放管理条例.lean#L37) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [5](固原市烟花爆竹燃放管理条例.lean#L51) · [6](固原市烟花爆竹燃放管理条例.lean#L66) · [7](固原市烟花爆竹燃放管理条例.lean#L88) · [8](固原市烟花爆竹燃放管理条例.lean#L101) · [9](固原市烟花爆竹燃放管理条例.lean#L115) · [10](固原市烟花爆竹燃放管理条例.lean#L128) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 12 条 · 及时办理](条文补录1201.lean#L78) · [第 13 条 · 罚款区间](条文补录001.lean#L223) · [第 14 条 · 罚款区间](数值规则.lean#L37) · [第 15 条 · 法律法规转致](条文补录1001.lean#L156) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 17 条 · 何时开始施行](条文补录001.lean#L236) |
| [固原市移风易俗促进条例](原文/固原市移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](固原市移风易俗促进条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L165) · [第 9 条 · 法律行政法规转致](条文补录1001.lean#L182) · [第 10 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L41) · [12](固原市移风易俗促进条例.lean#L24) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 14 条 · 义务](行为规范001.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L173) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 17 条 · 并列两项任务](条文补录1101.lean#L65) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L91) · [19](固原市移风易俗促进条例.lean#L43) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 21 条 · 法律法规转致](条文补录1001.lean#L208) · [第 22 条 · 何时开始施行](条文补录001.lean#L249) |
| [固原市红色文化遗址保护条例](原文/固原市红色文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [3](固原市红色文化遗址保护条例.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 鼓励事项](条文补录1501.lean#L54) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 主体权利行使](条文补录901.lean#L38) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L180) · [第 11 条 · 数量下限](条文补录101.lean#L64) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 义务](行为规范001.lean#L184) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [17](固原市红色文化遗址保护条例.lean#L31) · [第 18 条 · 并列两项任务](条文补录1101.lean#L78) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L188) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 22 条 · 义务](行为规范001.lean#L192) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 必经手续要求](条文补录3501.lean#L27) · [第 27 条 · 阶段义务](条文补录501.lean#L41) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 义务](行为规范001.lean#L196) · [第 30 条 · 并列三项任务](条文补录1101.lean#L91) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 32 条 · 鼓励事项](条文补录1501.lean#L68) · [第 33 条 · 组织活动](条文补录1701.lean#L77) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 35 条 · 加强工作](条文补录1701.lean#L90) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 37 条 · 法律法规转致](条文补录1001.lean#L221) · [第 38 条 · 罚款区间](数值规则.lean#L50) · [第 39 条 · 罚款区间](条文补录001.lean#L262) · [第 40 条 · 罚款区间](条文补录001.lean#L279) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 42 条 · 何时开始施行](条文补录001.lean#L296) |
| [固原市须弥山石窟保护条例](原文/固原市须弥山石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 义务](行为规范001.lean#L31) · [第 10 条 · 义务](行为规范001.lean#L35) · [11](固原市须弥山石窟保护条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [第 14 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L39) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L43) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 法律法规转致](条文补录1001.lean#L247) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 22 条 · 何时开始施行](条文补录14201.lean#L45) |
| [固原古城遗址保护条例](原文/固原古城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 并列义务](条文补录401.lean#L15) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L54) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 禁止](行为规范001.lean#L58) · [第 13 条 · 禁止行为](条文补录001.lean#L14) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 立即办理](条文补录1201.lean#L13) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 办理程度核对](条文补录2501.lean#L13) · [第 18 条 · 加强工作](条文补录1701.lean#L12) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 20 条 · 并列四项任务](条文补录1101.lean#L26) · [第 21 条 · 并列三项任务](条文补录1101.lean#L39) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L13) · [24](施行日期.lean#L1) |
| [固原市北朝隋唐墓地保护条例](原文/固原市北朝隋唐墓地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 义务](行为规范001.lean#L88) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 职责分工事项](条文补录801.lean#L41) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 13 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L93) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 16 条 · 规划方案核对](条文补录1401.lean#L13) · [第 17 条 · 协调关系核对](条文补录2701.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 20 条 · 义务](行为规范001.lean#L92) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 义务](行为规范001.lean#L96) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 可选行为记录](条文补录9901.lean#L12) · [第 26 条 · 法律法规转致](条文补录1001.lean#L26) · [第 27 条 · 罚款上限](条文补录101.lean#L53) · [第 28 条 · 罚款区间](条文补录001.lean#L32) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 何时开始施行](条文补录001.lean#L45) |
