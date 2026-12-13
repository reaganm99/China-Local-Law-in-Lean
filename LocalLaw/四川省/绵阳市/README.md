# 绵阳市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 569 / 569 个可计条号，其中 558 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [绵阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第四十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据实际需要，印发常务委员会会议。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](绵阳市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [绵阳市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80)

索引公布日 2022-06-15，施行日 2022-12-01。

> 第三条　本市养犬管理遵循政府监管、养犬人自律、基层组织参与、公众监督相结合的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](绵阳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。政府监管、养犬人自律、基层参与和公众监督相结合 -/
def dogGovernancePrinciples (government owner grassroots publicOversight : Bool) : Bool :=
  government && owner && grassroots && publicOversight

theorem publicOversightRequired (a b c : Bool) :
    dogGovernancePrinciples a b c false = false := by
  cases a <;> cases b <;> cases c <;> decide

example : dogGovernancePrinciples true true true true = true := by decide
example : dogGovernancePrinciples true false true true = false := by decide
```

</details>

> 第七条　市人民政府设立统一的养犬管理服务综合信息平台，具体工作由市人民政府公安机关负责。
> 公安、城市管理、农业农村等主管部门应当将犬只管理信息及时录入养犬管理服务综合信息平台，实现信息共享。

[第 7 条 · 综合信息平台 · 查看 Lean 形式化](绵阳市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合信息平台。市政府设立统一平台，市公安机关负责具体工作，主管部门及时录入信息 -/
def dogPlatformArrangement (unifiedCityPlatform cityPoliceResponsible timelyRecords : Bool) : Bool :=
  unifiedCityPlatform && cityPoliceResponsible && timelyRecords

theorem unifiedPlatformRequired (a b : Bool) :
    dogPlatformArrangement false a b = false := by
  cases a <;> cases b <;> decide

example : dogPlatformArrangement true true true = true := by decide
example : dogPlatformArrangement true true false = false := by decide
```

</details>

> 第八条　公安机关是养犬管理工作的主管部门，负责组织对重点管理区内犬只进行登记，捕捉无主犬、遗弃犬、遗失犬、狂犬、疑似狂犬、伤人犬，管理犬只收容留检场所，查处违反本条例规定的相关违法行为。
> 城市管理主管部门负责查处在重点管理区携带犬只出户未为犬只佩戴犬牌、不束犬绳、犬绳超过规定长度，不即时清理犬只粪便、违规携带犬只进入禁入区域、随意丢弃犬只尸体等影响城市市容环境卫生的相关违法行为。
> 农业农村主管部门负责狂犬病免疫疫苗组织，指导做好狂犬病疫苗接种工作，负责检疫、疫情监测，对一般管理区内的犬只进行免疫登记，对犬只诊疗、死亡犬只无害化处理等情况实施监督管理。
> 市场监督管理主管部门负责对犬只经营和诊疗的市场主体进行登记和实施监督管理。
> 卫生健康主管部门负责对人患狂犬病疫情进行监测和应急防控，对狂犬病病毒暴露者进行检测、预防接种和诊疗，对人用狂犬病疫苗的储存和使用进行管理。
> 住房和城乡建设、发展和改革、财政、自然资源、民政等部门应当按照各自职责，依法做好养犬管理相关工作。

[第 8 条 · 市场主体登记和监管 · 查看 Lean 形式化](绵阳市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场主体登记和监管。市场监督管理主管部门负责犬只经营和诊疗市场主体的登记与监管 -/
def dogMarketAuthorityCoverage (subjectRegistered subjectSupervised : Bool) : Bool :=
  subjectRegistered && subjectSupervised

theorem marketOversightNeedsBothDuties (a b : Bool) :
    dogMarketAuthorityCoverage a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

example : dogMarketAuthorityCoverage true true = true := by decide
example : dogMarketAuthorityCoverage true false = false := by decide
```

</details>

> 第十七条　各县（市、区）人民政府公安机关应当会同农业农村主管部门按照就近、便民、快捷的原则设立服务点，方便养犬人为犬只免疫接种狂犬病疫苗和申请办理养犬登记。

[第 17 条 · 便民登记服务点 · 查看 Lean 形式化](绵阳市养犬管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 便民登记服务点。县级公安机关会同农业农村主管部门设点，便于就近快捷申请登记 -/
def dogRegistrationPoint (countyPolice agricultureAuthority nearby convenient fast : Bool) :
    Bool :=
  countyPolice && agricultureAuthority && nearby && convenient && fast

theorem registrationPointNeedsJointSetup :
    dogRegistrationPoint true false true true true = false := by decide

example : dogRegistrationPoint true true true true true = true := by decide
example : dogRegistrationPoint true true false true true = false := by decide
```

</details>

> 第四十三条　违反本条例第十三条和第三十条规定，未定期为犬只进行狂犬病免疫接种和未依法对死亡犬只进行无害化处理的，由农业农村主管部门依照《中华人民共和国动物防疫法》进行处理。

[第 43 条 · 违反规定时的主管部门和处理依据 · 查看 Lean 形式化](绵阳市养犬管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反规定时的主管部门和处理依据。农业农村主管部门依动物防疫法处理条列免疫接种义务及死亡犬只无害化处理义务的违反行为 -/
def dogPreventionEnforcementAgency (agriculturalRuralAuthority appliesAnimalEpidemicPreventionLaw missedRequiredPeriodicImmunization unlawfulDeadDogDisposal : Bool) : Bool :=
  agriculturalRuralAuthority && appliesAnimalEpidemicPreventionLaw && (missedRequiredPeriodicImmunization || unlawfulDeadDogDisposal)

theorem dogPreventionEnforcementAgencyBoundary :
    dogPreventionEnforcementAgency true true true true = true ∧ dogPreventionEnforcementAgency true false true true = false := by decide

example : dogPreventionEnforcementAgency true true true true = true := by decide
example : dogPreventionEnforcementAgency true false true true = false := by decide
```

</details>

### [绵阳市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　农村人居环境治理应当坚持因地制宜，突出分类施策；坚持规划先行，突出统筹推进；坚持立足农村，突出乡土特色；坚持问需于民，突出农民主体；坚持持续推进，突出健全机制。

[第 3 条 · 治理原则 · 查看 Lean 形式化](绵阳市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。农村人居环境治理同时坚持分类施策、规划统筹、乡土特色、农民主体和长效机制 -/
def ruralGovernancePrinciples (localMeasures planning ruralCharacter farmerRole
    ongoingMechanism : Bool) : Bool :=
  localMeasures && planning && ruralCharacter && farmerRole && ongoingMechanism

theorem ruralGovernanceNeedsFarmerParticipation :
    ruralGovernancePrinciples true true true false true = false := by decide

example : ruralGovernancePrinciples true true true true true = true := by decide
example : ruralGovernancePrinciples false true true true true = false := by decide
```

</details>

> 第三十一条　本条例所称农业废弃物，是指在畜禽养殖、农作物种植中所产生的废弃物总称，包括农资包装废弃物、病死畜禽、畜禽粪污、农作物秸秆等。
> 本条例所称农资包装废弃物，是指农药包装废弃物、肥料包装废弃物、废旧农用薄膜废弃物等。

[第 31 条 · 农资包装废弃物 · 查看 Lean 形式化](绵阳市农村人居环境治理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农资包装废弃物。列明的废弃物涵盖农药包装、肥料包装和废旧农用薄膜 -/
inductive RuralWasteItem where
  | pesticidePackaging | fertilizerPackaging | usedFarmFilm | cropStraw

def explicitlyListedFarmPackaging : RuralWasteItem → Bool
  | .pesticidePackaging | .fertilizerPackaging | .usedFarmFilm => true
  | .cropStraw => false

theorem usedFarmFilmListed : explicitlyListedFarmPackaging .usedFarmFilm = true := by decide

example : explicitlyListedFarmPackaging .fertilizerPackaging = true := by decide
example : explicitlyListedFarmPackaging .cropStraw = false := by decide
```

</details>

> 第四十条　乡（镇）人民政府、街道办事处应当对存在安全隐患和残破、倒塌的房屋依法进行排查，督促、引导所有权人及时进行整治，消除房屋安全隐患，保持环境美观。

[第 40 条 · 房屋排查整治 · 查看 Lean 形式化](绵阳市农村人居环境治理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋排查整治。乡镇政府、街道办排查有安全隐患或者残破、倒塌的房屋，并督促引导所有权人整治 -/
def needsRuralHousingReview (hasHazard damaged collapsed : Bool) : Bool :=
  hasHazard || damaged || collapsed

theorem collapseTriggersHousingReview (a b : Bool) :
    needsRuralHousingReview a b true = true := by
  cases a <;> cases b <;> decide

example : needsRuralHousingReview true false false = true := by decide
example : needsRuralHousingReview false false false = false := by decide
```

</details>

### [绵阳市历史文化遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2)

索引公布日 2024-06-05，施行日 2024-07-01。

> 第十二条　县（市、区）人民政府文物主管部门应当将下列具备一定规模和范围的遗存或景观，作为历史文化遗址调查的重点：
> （一）体现李白文化、蜀道文化、文昌文化、三国蜀汉文化、大禹文化、嫘祖文化、字库文化等地方历史文化特色和羌族、白马藏族等各民族文化特色的人类早期活动场所、城址、宫殿衙署遗址、军事设施遗址、古蜀道遗址、古墓葬、石窟寺及石刻、古树名木；
> （二）见证红军长征、川陕苏区、抗日救亡、绵阳解放等重大历史事件的重大战斗遗址、重要机构旧址、重要人物和英雄烈士的旧居或者墓地；
> （三）承载三线精神、两弹一星精神的生产、科研、生活旧址、遗址；
> （四）承载抗震救灾精神，具有地震、抗震研究等价值的地震遗址；
> （五）其他具有重要历史文化价值的遗存或景观。

[第 12 条 · 遗址调查重点 · 查看 Lean 形式化](绵阳市历史文化遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址调查重点。县级文物主管部门对具备一定规模和范围且属于列举类别的遗存或景观列作调查重点。 -/
def surveyPriority (scale extent listedCategory : Bool) : Bool :=
  scale && extent && listedCategory

theorem listedSiteNeedsScaleAndExtent (scale extent : Bool) :
    surveyPriority scale extent true = true ↔ scale = true ∧ extent = true := by
  cases scale <;> cases extent <;> decide

example : surveyPriority true true true = true := by decide
example : surveyPriority true false true = false := by decide
```

</details>

### [绵阳市城区停车管理条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93)

索引公布日 2023-05-31，施行日 2023-07-01。

> 第二条　绵阳市行政区域内城市建成区停车设施的规划、建设、管理和停车行为的规范等，适用本条例。
> 公共交通、道路客运、道路货运、危险物品运输、工程运输等车辆的停车设施规划、建设和管理，按照国家、省、市有关规定执行。

[第 2 条 · 适用范围 · 查看 Lean 形式化](绵阳市城区停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。城市建成区内一般停车事项适用本条例，所列专业运输车辆设施依有关规定执行 -/
def parkingOrdinanceApplies (builtUp parkingMatter specialVehicleFacility : Bool) : Bool :=
  builtUp && parkingMatter && !specialVehicleFacility

theorem specialTransportFacilityExcluded (a b : Bool) :
    parkingOrdinanceApplies a b true = false := by
  cases a <;> cases b <;> decide

example : parkingOrdinanceApplies true true false = true := by decide
example : parkingOrdinanceApplies false true false = false := by decide
```

</details>

> 第六条　市人民政府统筹推进停车管理和服务的智能化、信息化工作，提升停车管理和服务的科技化水平。

[第 6 条 · 市政府统筹 · 查看 Lean 形式化](绵阳市城区停车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府统筹。停车管理和服务的智能化、信息化均纳入市政府统筹 -/
def parkingTechnologyCoordination (managementSmart managementDigital
    serviceSmart serviceDigital : Bool) : Bool :=
  managementSmart && managementDigital && serviceSmart && serviceDigital

theorem managementAloneInsufficient :
    parkingTechnologyCoordination true true false false = false := by decide

example : parkingTechnologyCoordination true true true true = true := by decide
example : parkingTechnologyCoordination true true true false = false := by decide
```

</details>

> 第十四条　在停车泊位供需矛盾突出的区域，城市管理主管部门在征求公安机关交通管理、住房和城乡建设、消防救援等主管部门意见后，可以利用城市公共场地设置临时停车场（泊位）。
> 经住宅小区业主依法共同决定，利用城市道路规划红线外与建筑物外缘之间的业主共有的开放式场地设置临时停车场（泊位）的，或者土地使用权人利用待建土地、空闲场地等设置临时停车场（泊位）的，应当在设置前向城市管理主管部门书面报告。对符合规划要求的，城市管理主管部门应当在收到报告十日内，会同自然资源和规划、公安机关交通管理、住房和城乡建设、消防救援等主管部门进行现场查勘，并给予指导。
> 临时停车场（泊位）的设置，应当保障行人、非机动车的通行和安全，不得占用城市道路人行道及规划绿地，不得借用城市道路人行道设置出入口，不得妨碍消防设施和市政基础设施的正常使用。
> 临时停车场（泊位）设置的程序、标准和监督管理等具体办法由市、县（市）人民政府制定。

[第 14 条 · 临时停车场报告后办理 · 查看 Lean 形式化](绵阳市城区停车管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时停车场报告后办理。符合规划的书面报告触发十日内联合现场查勘和指导 -/
def temporaryParkingResponse (reportReceived planningConforms jointVisit guidance : Bool)
    (daysSinceReceipt : Nat) : Bool :=
  reportReceived && planningConforms && jointVisit && guidance && decide (daysSinceReceipt ≤ 10)

theorem inspectionDeadlineBoundary :
    temporaryParkingResponse true true true true 10 = true ∧
    temporaryParkingResponse true true true true 11 = false := by decide

example : temporaryParkingResponse true true true true 3 = true := by decide
example : temporaryParkingResponse true true false true 3 = false := by decide
```

</details>

> 第十九条　下列区域不得设置道路临时停车泊位：
> （一）消防通道、大型公共建筑附近的疏散通道；
> （二）燃气管道、光缆线路等地下管线密集区域；
> （三）已建成能够提供充足车位的公共停车场所服务半径三百米内的区域；
> （四）道路交叉口和学校出入口、公共交通站点附近三十米范围内的区域；
> （五）其他不得设置的区域。

[第 19 条 · 道路临时泊位选址距离 · 查看 Lean 形式化](绵阳市城区停车管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路临时泊位选址距离。已能提供充足车位的公共停车场服务半径三百米内不得设置道路临时泊位 -/
def barredByPublicParkingSupply (sufficientExistingSupply : Bool) (distanceMeters : Nat) : Bool :=
  sufficientExistingSupply && decide (distanceMeters ≤ 300)

theorem publicParkingRadiusBoundary :
    barredByPublicParkingSupply true 300 = true ∧
    barredByPublicParkingSupply true 301 = false := by decide

example : barredByPublicParkingSupply true 100 = true := by decide
example : barredByPublicParkingSupply false 100 = false := by decide
```

</details>

### [绵阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第六条　本条例规定的行政处罚以及与行政处罚相关的行政强制等职权，除本条例有特别规定的以外，由市容环卫行政主管部门实施。

[第 6 条 · 职权默认归属 · 查看 Lean 形式化](绵阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职权默认归属。对条例规定的处罚及其相关强制等职权，特别规定优先。 -/
def citySanitationDefault (covered special : Bool) : Bool :=
  covered && !special

theorem defaultAuthorityAppliesIff (covered special : Bool) :
    citySanitationDefault covered special = true ↔ covered = true ∧ special = false := by
  cases covered <;> cases special <;> decide

example : citySanitationDefault true false = true := by decide
example : citySanitationDefault true true = false := by decide
```

</details>

### [绵阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　本市文明行为促进工作实行党委统一领导、政府组织实施、社会协同推进、公众共同参与的工作机制，坚持德治、法治、自治相结合，形成共建、共治、共享的工作格局。

[第 3 条 · 工作机制 · 查看 Lean 形式化](绵阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制。党委统一领导、政府组织实施、社会协同推进、公众共同参与构成工作机制 -/
def civicWorkMechanism (partyLeadership governmentImplementation
    societalCoordination publicParticipation : Bool) : Bool :=
  partyLeadership && governmentImplementation && societalCoordination && publicParticipation

theorem civicMechanismNeedsPublicParticipation :
    civicWorkMechanism true true true false = false := by decide

example : civicWorkMechanism true true true true = true := by decide
example : civicWorkMechanism false true true true = false := by decide
```

</details>

> 第四条　市、县（市、区）精神文明建设委员会统筹推进本行政区域内的文明行为促进工作。
> 市、县（市、区）精神文明建设办事机构具体负责本行政区域内文明行为促进工作的规划实施、指导协调、督促检查等。

[第 4 条 · 委员会与办事机构分工 · 查看 Lean 形式化](绵阳市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会与办事机构分工。委员会统筹推进，办事机构负责规划实施、指导协调、督促检查 -/
inductive CivicFunction where
  | overallCoordination | planningAndImplementation | guidance | inspection

def assignedToCivicOffice : CivicFunction → Bool
  | .overallCoordination => false
  | .planningAndImplementation | .guidance | .inspection => true

theorem inspectionAssignedToCivicOffice :
    assignedToCivicOffice .inspection = true := by decide

example : assignedToCivicOffice .guidance = true := by decide
example : assignedToCivicOffice .overallCoordination = false := by decide
```

</details>

> 第九条　参加社会公益活动，倡导和鼓励下列行为：
> （一）尊崇英烈，拥军优属；
> （二）见义勇为，抢险救灾；
> （三）乐于助人，为他人提供力所能及的帮助；
> （四）无偿献血；
> （五）扶贫济困、服务社区、保护环境等学雷锋志愿服务活动；
> （六）关爱失独家庭、留守儿童、空巢老人和残障人士等特殊群体；
> （七）普及科学知识，传播科学思想和科学方法；
> （八）其他公益行为。

[第 9 条 · 社会公益倡导 · 查看 Lean 形式化](绵阳市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会公益倡导。倡导志愿服务中的扶贫济困、服务社区和环境保护 -/
inductive CivicActivity where
  | povertyRelief | communityService | environmentProtection | scienceOutreach

def listedVolunteerExample : CivicActivity → Bool
  | .povertyRelief | .communityService | .environmentProtection => true
  | .scienceOutreach => false

theorem communityServiceListed : listedVolunteerExample .communityService = true := by decide

example : listedVolunteerExample .environmentProtection = true := by decide
example : listedVolunteerExample .scienceOutreach = false := by decide
```

</details>

> 第十三条　维护公共卫生，遵守下列规范：
> （一）维护公共场所干净、整洁，爱护和合理使用环境卫生设施；
> （二）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有传染性呼吸道疾病时佩戴口罩；
> （三）依法配合相关单位开展检验检测、隔离治疗等措施和流行病学调查，如实提供有关情况；
> （四）文明如厕，保持公厕卫生；
> （五）其他维护公共卫生的文明行为规范。

[第 13 条 · 公共场所环境卫生 · 查看 Lean 形式化](绵阳市文明行为促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所环境卫生。维护公共场所整洁，爱护并合理使用环卫设施，保持公厕卫生 -/
def civicPublicSanitation (spaceClean facilitiesProtected properUse toiletsClean : Bool) :
    Bool :=
  spaceClean && facilitiesProtected && properUse && toiletsClean

theorem facilitiesMustBeCaredFor :
    civicPublicSanitation true false true true = false := by decide

example : civicPublicSanitation true true true true = true := by decide
example : civicPublicSanitation true true true false = false := by decide
```

</details>

> 第四十七条　本条例自2021年6月1日起施行。

[第 47 条 · 施行日期 · 查看 Lean 形式化](绵阳市文明行为促进条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。按末条原文从2021年6月1日起施行，以有效日历日期为输入 -/
def civicCommencementReached (year month day : Nat) : Bool :=
  decide (20210601 ≤ year * 10000 + month * 100 + day)

theorem civicCommencementBoundary :
    civicCommencementReached 2021 6 1 = true ∧
    civicCommencementReached 2021 5 31 = false := by decide

example : civicCommencementReached 2021 7 1 = true := by decide
example : civicCommencementReached 2020 12 31 = false := by decide
```

</details>

### [绵阳市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3)

索引公布日 2024-07-30，施行日 2024-09-01。

> 第三十二条　本条例中下列用语的含义：
> （一）合流制排水系统，是指将生活污水、工业废水和雨水混合在同渠内排出的排水系统。该系统又可分为直排式合流制排水系统和截流式排水系统。
> （二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
> 1.透水铺装、屋顶绿化、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
> 2.湿塘、蓄水池、雨水罐、雨水塘等集蓄利用设施；
> 3.调节塘、调节池等调节设施；
> 4.植草沟、渗管、渗渠等转输设施；
> 5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地、人工湿地、生态堤岸等净化设施；
> 6.具有渗、滞、蓄、净、用、排等功能的其他设施。
> （三）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
> （四）非常规水资源，是指除地表水、地下水资源以外，雨水、再生水等经过处理后可以再生利用的水源。

[第 32 条 · 合流制排水系统定义 · 查看 Lean 形式化](绵阳市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合流制排水系统定义。生活污水、工业废水和雨水须混合在同渠排出。 -/
def combinedDrainage (domestic industrial rain mixedInSameChannel : Bool) : Bool :=
  domestic && industrial && rain && mixedInSameChannel

theorem combinedDrainageNeedsAllThree (domestic industrial rain : Bool) :
    combinedDrainage domestic industrial rain true = true ↔
      domestic = true ∧ industrial = true ∧ rain = true := by
  cases domestic <;> cases industrial <;> cases rain <;> decide

example : combinedDrainage true true true true = true := by decide
example : combinedDrainage true false true true = false := by decide
```

</details>

### [绵阳市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79)

索引公布日 2023-04-03，施行日 2023-05-01。

> 第三十八条　街道办事处（乡镇人民政府）组织、指导老旧小区业主设立业主大会、选举产生业主委员会，依法选聘物业服务人或者决定自行管理。

[第 38 条 · 老旧小区业主组织与物业管理 · 查看 Lean 形式化](绵阳市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老旧小区业主组织与物业管理。街道办事处或乡镇人民政府组织、指导设立业主大会、选举业主委员会，依法选聘物业服务人或决定自行管理。 -/
def oldCommunityProcedure (assembly committee lawfulSelection selfManagementDecision : Bool) : Bool :=
  assembly && committee && (lawfulSelection || selfManagementDecision)

theorem managementChoiceAfterOwnerOrganization (lawfulSelection selfManagementDecision : Bool) :
    oldCommunityProcedure true true lawfulSelection selfManagementDecision = true ↔
      lawfulSelection = true ∨ selfManagementDecision = true := by
  cases lawfulSelection <;> cases selfManagementDecision <;> decide

example : oldCommunityProcedure true true false true = true := by decide
example : oldCommunityProcedure true true false false = false := by decide
```

</details>

### [绵阳市社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1)

索引公布日 2026-04-03。

> 第二十八条　本条例自2026年5月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [绵阳市人民代表大会及其常务委员会立法条例](原文/绵阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 主体许可行为](条文补录901.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 主体许可行为](条文补录901.lean#L25) · [第 13 条 · 直接负责事项](条文补录801.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 公示公开要求](条文补录2401.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 报告报送要求](条文补录2401.lean#L24) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 25 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 29 条 · 并列行为核对](条文补录2301.lean#L40) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 31 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L54) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 36 条 · 阶段义务](条文补录501.lean#L15) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 40 条 · 派员职责核对](条文补录2801.lean#L13) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 42 条 · 条件义务](条文补录401.lean#L67) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 报告报送要求](条文补录2401.lean#L37) · [46](绵阳市人民代表大会及其常务委员会立法条例.lean#L13) · [第 47 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 49 条 · 可选决策程序](条文补录3101.lean#L82) · [第 50 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 52 条 · 可选办理方式](条文补录3101.lean#L96) · [第 53 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 54 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 55 条 · 条件义务](条文补录401.lean#L80) · [第 56 条 · 及时办理](条文补录1201.lean#L13) · [第 57 条 · 标准规范核对](条文补录1401.lean#L13) · [第 58 条 · 条件义务](条文补录401.lean#L93) · [第 59 条 · 主体许可行为](条文补录901.lean#L38) · [第 60 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 61 条 · 主体许可行为](条文补录901.lean#L51) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 63 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 64 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 65 条 · 何时开始施行](条文补录14201.lean#L14) |
| [绵阳市养犬管理条例](原文/绵阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [3](绵阳市养犬管理条例.lean#L11) · [第 4 条 · 及时办理](条文补录1201.lean#L26) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [7](绵阳市养犬管理条例.lean#L26) · [8](绵阳市养犬管理条例.lean#L42) · [第 9 条 · 组织协调职责核对](条文补录2801.lean#L26) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 主体权利行使](条文补录901.lean#L64) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 全部条件](条文补录001.lean#L14) · [第 15 条 · 全部条件](条文补录001.lean#L30) · [第 16 条 · 日数余量](条文补录001.lean#L47) · [17](绵阳市养犬管理条例.lean#L62) · [第 18 条 · 及时办理](条文补录1201.lean#L39) · [第 19 条 · 日数余量](条文补录001.lean#L65) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L106) · [第 24 条 · 分项义务](条文补录301.lean#L14) · [第 25 条 · 数量上限](条文补录101.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L119) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 29 条 · 条件义务](条文补录401.lean#L132) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 并列行为核对](条文补录2301.lean#L54) · [第 32 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 33 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 37 条 · 条件许可行为](条文补录901.lean#L77) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 40 条 · 主体许可行为](条文补录901.lean#L90) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 罚款区间](条文补录001.lean#L86) · [43](绵阳市养犬管理条例.lean#L87) · [第 44 条 · 罚款区间](条文补录001.lean#L99) · [第 45 条 · 罚款区间](条文补录001.lean#L112) · [第 46 条 · 罚款区间](条文补录001.lean#L125) · [第 47 条 · 罚款区间](条文补录001.lean#L138) · [第 48 条 · 罚款区间](条文补录001.lean#L151) · [第 49 条 · 任一情形](条文补录001.lean#L164) · [第 50 条 · 任一情形](条文补录001.lean#L180) · [第 51 条 · 完整前件与指定办理分支](条文补录15001.lean#L11) · [第 52 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L196) · [第 54 条 · 罚款区间](条文补录001.lean#L209) · [第 55 条 · 日数余量](条文补录001.lean#L222) · [第 56 条 · 何时开始施行](条文补录001.lean#L236) |
| [绵阳市农村人居环境治理条例](原文/绵阳市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [3](绵阳市农村人居环境治理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 会同办理](条文补录1201.lean#L52) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 14 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 16 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 17 条 · 加强工作](条文补录1701.lean#L12) · [第 18 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L27) · [第 21 条 · 禁止行为](条文补录001.lean#L249) · [第 22 条 · 层级履行核对](条文补录4701.lean#L13) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 24 条 · 分项义务](条文补录301.lean#L34) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 分项禁止](条文补录301.lean#L54) · [第 27 条 · 层级履行核对](条文补录4701.lean#L28) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 29 条 · 禁止行为](条文补录001.lean#L270) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L40) · [31](绵阳市农村人居环境治理条例.lean#L26) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [第 33 条 · 规定要求核对](条文补录1401.lean#L26) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 35 条 · 制定编制主体](条文补录2201.lean#L12) · [第 36 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 37 条 · 禁止行为](条文补录001.lean#L288) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 39 条 · 层级履行核对](条文补录4701.lean#L43) · [40](绵阳市农村人居环境治理条例.lean#L44) · [第 41 条 · 组织职责核对](条文补录2801.lean#L65) · [第 42 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 43 条 · 及时办理](条文补录1201.lean#L65) · [第 44 条 · 会同办理](条文补录1201.lean#L78) · [第 45 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 47 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 48 条 · 鼓励事项](条文补录1501.lean#L40) · [第 49 条 · 禁止行为](条文补录001.lean#L307) · [第 50 条 · 法律法规转致](条文补录1001.lean#L13) · [第 51 条 · 罚款区间](数值规则.lean#L26) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 53 条 · 何时开始施行](条文补录14201.lean#L31) |
| [绵阳市历史文化遗址保护条例](原文/绵阳市历史文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 层级职责核对](条文补录4701.lean#L58) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 制定编制主体](条文补录2201.lean#L38) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 公示公开要求](条文补录2401.lean#L76) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L41) · [第 11 条 · 会同办理](条文补录1201.lean#L104) · [12](绵阳市历史文化遗址保护条例.lean#L11) · [第 13 条 · 登记备案要求](条文补录2401.lean#L89) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 15 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 加强工作](条文补录1701.lean#L38) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 20 条 · 普遍禁止](条文补录701.lean#L157) · [第 21 条 · 分项义务](条文补录301.lean#L112) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 23 条 · 并列义务](条文补录401.lean#L210) · [第 24 条 · 会同办理](条文补录1201.lean#L117) · [第 25 条 · 并列义务](条文补录401.lean#L223) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 并列两项任务](条文补录1101.lean#L26) · [第 30 条 · 法律法规转致](条文补录1001.lean#L52) · [第 31 条 · 罚款区间](数值规则.lean#L52) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录001.lean#L369) |
| [绵阳市城区停车管理条例](原文/绵阳市城区停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [2](绵阳市城区停车管理条例.lean#L11) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [6](绵阳市城区停车管理条例.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L48) · [第 8 条 · 义务](行为规范001.lean#L52) · [第 9 条 · 标准规范核对](条文补录1401.lean#L52) · [第 10 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L56) · [第 12 条 · 义务](行为规范001.lean#L60) · [第 13 条 · 制定编制主体](条文补录2201.lean#L51) · [14](绵阳市城区停车管理条例.lean#L42) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 义务](行为规范001.lean#L64) · [第 18 条 · 条件义务](条文补录401.lean#L249) · [19](绵阳市城区停车管理条例.lean#L61) · [第 20 条 · 列举情形之一](条文补录301.lean#L132) · [第 21 条 · 禁止行为](条文补录001.lean#L382) · [第 22 条 · 明示主体的整句履行义务](条文补录15002.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L68) · [第 24 条 · 分项义务](条文补录301.lean#L153) · [第 25 条 · 分项禁止](条文补录301.lean#L176) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 27 条 · 直接负责事项](条文补录801.lean#L101) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 普遍禁止](条文补录701.lean#L170) · [第 30 条 · 分项义务](条文补录301.lean#L195) · [第 31 条 · 条件下的两项禁止](条文补录601.lean#L53) · [第 32 条 · 条件许可行为](条文补录901.lean#L116) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 34 条 · 法律法规转致](条文补录1001.lean#L78) · [第 35 条 · 罚款区间](条文补录001.lean#L398) · [第 36 条 · 罚款区间](数值规则.lean#L65) · [第 37 条 · 罚款区间](条文补录001.lean#L413) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 39 条 · 何时开始施行](条文补录001.lean#L429) |
| [绵阳市城市市容和环境卫生管理条例](原文/绵阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [6](绵阳市城市市容和环境卫生管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L75) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L79) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 11 条 · 鼓励事项](条文补录1501.lean#L96) · [第 12 条 · 依规办理核对](条文补录3801.lean#L26) · [第 13 条 · 办理管理主体](条文补录2201.lean#L64) · [第 14 条 · 罚款区间](条文补录001.lean#L442) · [第 15 条 · 条件义务](条文补录401.lean#L262) · [第 16 条 · 罚款区间](条文补录001.lean#L464) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 分项义务](条文补录301.lean#L215) · [第 19 条 · 罚款区间](条文补录001.lean#L479) · [第 20 条 · 罚款区间](条文补录001.lean#L494) · [第 21 条 · 罚款区间](条文补录001.lean#L509) · [第 22 条 · 罚款区间](条文补录001.lean#L525) · [第 23 条 · 罚款区间](条文补录001.lean#L539) · [第 24 条 · 罚款上限](条文补录101.lean#L45) · [第 25 条 · 罚款区间](条文补录001.lean#L555) · [第 26 条 · 条件义务](条文补录401.lean#L275) · [第 27 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 28 条 · 任一情形](条文补录001.lean#L569) · [第 29 条 · 罚款区间](条文补录001.lean#L589) · [第 30 条 · 罚款区间](条文补录001.lean#L604) · [第 31 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 32 条 · 分项义务](条文补录301.lean#L235) · [第 33 条 · 罚款区间](条文补录001.lean#L618) · [第 34 条 · 规定要求核对](条文补录1401.lean#L65) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 37 条 · 倍数罚款](条文补录101.lean#L58) · [第 38 条 · 办理管理主体](条文补录2201.lean#L77) · [第 39 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 40 条 · 罚款区间](条文补录001.lean#L632) · [第 41 条 · 标准规范核对](条文补录1401.lean#L78) · [第 42 条 · 罚款区间](条文补录001.lean#L652) · [第 43 条 · 罚款区间](条文补录001.lean#L672) · [第 44 条 · 罚款区间](条文补录001.lean#L686) · [第 45 条 · 罚款区间](数值规则.lean#L78) · [第 46 条 · 罚款区间](条文补录001.lean#L702) · [第 47 条 · 罚款区间](条文补录001.lean#L716) · [第 48 条 · 罚款区间](条文补录001.lean#L733) · [第 49 条 · 制定编制主体](条文补录2201.lean#L90) · [第 50 条 · 罚款区间](条文补录001.lean#L751) · [第 51 条 · 罚款区间](条文补录001.lean#L766) · [第 52 条 · 罚款区间](条文补录001.lean#L780) · [第 53 条 · 加强工作](条文补录1701.lean#L64) · [第 54 条 · 罚款区间](条文补录001.lean#L794) · [第 55 条 · 罚款区间](条文补录001.lean#L808) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 58 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 59 条 · 罚款区间](条文补录001.lean#L825) · [第 60 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 61 条 · 罚款区间](条文补录001.lean#L843) · [第 62 条 · 条件义务](条文补录401.lean#L288) · [第 63 条 · 阶段义务](条文补录501.lean#L67) · [第 64 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 65 条 · 清单许可适用](条文补录2001.lean#L13) · [第 66 条 · 义务](行为规范001.lean#L83) · [第 67 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 69 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 70 条 · 何时开始施行](条文补录14201.lean#L45) |
| [绵阳市文明行为促进条例](原文/绵阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L259) · [3](绵阳市文明行为促进条例.lean#L11) · [4](绵阳市文明行为促进条例.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 村居委员会职责](条文补录701.lean#L183) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [9](绵阳市文明行为促进条例.lean#L45) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L46) · [13](绵阳市文明行为促进条例.lean#L70) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 17 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 18 条 · 首项核对办理规定](条文补录17501.lean#L33) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 23 条 · 首项核对办理规定](条文补录17501.lean#L54) · [第 24 条 · 层级履行核对](条文补录4701.lean#L88) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 32 条 · 条件许可行为](条文补录901.lean#L129) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 38 条 · 推进职责核对](条文补录2801.lean#L78) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 43 条 · 法律法规转致](条文补录1001.lean#L117) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 45 条 · 罚款区间](数值规则.lean#L92) · [第 46 条 · 罚款区间](条文补录001.lean#L857) · [47](绵阳市文明行为促进条例.lean#L90) |
| [绵阳市海绵城市建设管理条例](原文/绵阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 6 条 · 办理程度核对](条文补录2501.lean#L78) · [第 7 条 · 会同办理](条文补录1201.lean#L169) · [第 8 条 · 并列义务](条文补录401.lean#L314) · [第 9 条 · 义务](行为规范001.lean#L121) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 14 条 · 任一情形](条文补录001.lean#L884) · [第 15 条 · 义务](行为规范001.lean#L125) · [第 16 条 · 分句条件义务](条文补录601.lean#L131) · [第 17 条 · 义务](行为规范001.lean#L129) · [第 18 条 · 义务](行为规范001.lean#L133) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 20 条 · 任一情形](条文补录001.lean#L901) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 23 条 · 普遍禁止](条文补录701.lean#L196) · [第 24 条 · 禁止](行为规范001.lean#L137) · [第 25 条 · 鼓励事项](条文补录1501.lean#L124) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 28 条 · 并列两项任务](条文补录1101.lean#L78) · [第 29 条 · 责任转致核对](条文补录3301.lean#L26) · [第 30 条 · 罚款区间](数值规则.lean#L118) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L156) · [32](绵阳市海绵城市建设管理条例.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L919) |
| [绵阳市物业管理条例](原文/绵阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 鼓励事项](条文补录1501.lean#L138) · [第 6 条 · 清单职责适用](条文补录2001.lean#L27) · [第 7 条 · 分项义务](条文补录301.lean#L276) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L144) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L144) · [第 11 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 14 条 · 条件许可行为](条文补录901.lean#L142) · [第 15 条 · 义务](行为规范001.lean#L148) · [第 16 条 · 义务](行为规范001.lean#L152) · [第 17 条 · 日数余量](条文补录001.lean#L932) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 19 条 · 数量下限](条文补录101.lean#L74) · [第 20 条 · 期限余量](数值规则.lean#L131) · [第 21 条 · 并列义务](条文补录401.lean#L327) · [第 22 条 · 层级履行核对](条文补录4701.lean#L103) · [第 23 条 · 数量下限](条文补录101.lean#L89) · [第 24 条 · 条件许可行为](条文补录901.lean#L155) · [第 25 条 · 条件义务](条文补录401.lean#L340) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L353) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 31 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 32 条 · 日数余量](条文补录001.lean#L950) · [第 33 条 · 规定要求核对](条文补录1401.lean#L117) · [第 34 条 · 标准规范核对](条文补录1401.lean#L130) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 36 条 · 公示公开要求](条文补录2401.lean#L102) · [第 37 条 · 征求职责核对](条文补录2801.lean#L104) · [38](绵阳市物业管理条例.lean#L11) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 40 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 41 条 · 制定编制主体](条文补录2201.lean#L116) · [第 42 条 · 指导职责核对](条文补录2801.lean#L117) · [第 43 条 · 条件义务](条文补录401.lean#L379) · [第 44 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 45 条 · 法律法规转致](条文补录1001.lean#L169) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 47 条 · 何时开始施行](条文补录14201.lean#L73) |
| [绵阳市历史建筑和历史文化街区保护条例](原文/绵阳市历史建筑和历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L73) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 各级职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 制定编制主体](条文补录2201.lean#L25) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 公示公开要求](条文补录2401.lean#L50) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 13 条 · 登记备案要求](条文补录2401.lean#L63) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 16 条 · 普遍禁止](条文补录701.lean#L131) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 18 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 19 条 · 工作日数余量](条文补录001.lean#L325) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L34) · [第 22 条 · 直接负责事项](条文补录801.lean#L56) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 25 条 · 办理依据核对](条文补录3801.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L171) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 28 条 · 立即办理](条文补录1201.lean#L91) · [第 29 条 · 条件许可行为](条文补录901.lean#L103) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 31 条 · 普遍禁止](条文补录701.lean#L144) · [第 32 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 33 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 34 条 · 阶段义务](条文补录501.lean#L54) · [第 35 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 36 条 · 分项义务](条文补录301.lean#L91) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 38 条 · 条件义务](条文补录401.lean#L184) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 40 条 · 条件义务](条文补录401.lean#L197) · [第 41 条 · 法律法规转致](条文补录1001.lean#L39) · [第 42 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 43 条 · 罚款区间](数值规则.lean#L39) · [第 44 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L343) · [第 46 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 47 条 · 何时开始施行](条文补录001.lean#L356) |
| [绵阳市水污染防治条例](原文/绵阳市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 并列义务](条文补录401.lean#L301) · [第 5 条 · 并列三项任务](条文补录1101.lean#L52) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 9 条 · 义务](行为规范001.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L94) · [第 11 条 · 义务](行为规范001.lean#L98) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 规划方案核对](条文补录1401.lean#L91) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 16 条 · 阶段义务](条文补录501.lean#L80) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 制定编制主体](条文补录2201.lean#L103) · [第 21 条 · 办理程度核对](条文补录2501.lean#L52) · [第 22 条 · 规划方案核对](条文补录1401.lean#L104) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L102) · [第 31 条 · 义务](行为规范001.lean#L106) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 33 条 · 鼓励事项](条文补录1501.lean#L110) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 35 条 · 及时办理](条文补录1201.lean#L156) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 39 条 · 并列五项任务](条文补录1101.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L110) · [第 41 条 · 加强工作](条文补录1701.lean#L77) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L114) · [第 44 条 · 并列时效核对](条文补录2301.lean#L68) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 47 条 · 法律法规转致](条文补录1001.lean#L130) · [第 48 条 · 罚款区间](数值规则.lean#L105) · [第 49 条 · 罚款区间](条文补录001.lean#L871) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 51 条 · 何时开始施行](条文补录14201.lean#L59) |
| [绵阳市社区治理促进条例](原文/绵阳市社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 7 条 · 义务](行为规范001.lean#L159) · [第 8 条 · 层级履行核对](条文补录4701.lean#L118) · [第 9 条 · 标准规范核对](条文补录1401.lean#L143) · [第 10 条 · 并列四项任务](条文补录1101.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L163) · [第 12 条 · 并列三项任务](条文补录1101.lean#L130) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 15 条 · 并列三项任务](条文补录1101.lean#L143) · [第 16 条 · 组织职责核对](条文补录2801.lean#L130) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 22 条 · 加强工作](条文补录1701.lean#L90) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 24 条 · 条件义务](条文补录401.lean#L392) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 26 条 · 并列行为核对](条文补录2301.lean#L82) · [第 27 条 · 法律法规转致](条文补录1001.lean#L195) · [28](施行日期.lean#L1) |
