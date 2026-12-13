# 白山市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 652 / 652 个可计条号，其中 630 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [白山市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4)

索引公布日 2017-03-29，施行日 2017-03-29。

> 第三十七条　立法规划、年度立法计划外增加立法项目的，应当经常务委员会主任会议通过后，以常务委员会党组名义向同级党委请示，经批准后印发常务委员会会议，并向社会公布。

[第 37 条 · 立法规划和年度立法计划外新增项目的程序 · 查看 Lean 形式化](白山市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规划和年度立法计划外新增项目的程序。主任会议通过后由常委会党组名义向同级党委请示，获批后印发常委会会议，并向社会公布。 -/
def meetsExtraProjectProcedure (committee referral approval circulation : Nat)
    (properReferral publicAnnouncement : Bool) : Prop :=
  committee < referral ∧ referral < approval ∧ approval < circulation ∧
    properReferral = true ∧ publicAnnouncement = true

theorem approvalAfterCirculationFails (committee referral approval circulation : Nat)
    (properReferral publicAnnouncement : Bool) (h : circulation ≤ approval) :
    ¬ meetsExtraProjectProcedure committee referral approval circulation
      properReferral publicAnnouncement := by
  intro compliant
  exact (Nat.not_lt_of_ge h) compliant.2.2.1

example : meetsExtraProjectProcedure 1 2 3 4 true true := by
  unfold meetsExtraProjectProcedure
  decide
example : ¬ meetsExtraProjectProcedure 1 2 4 3 true true := by
  unfold meetsExtraProjectProcedure
  decide
```

</details>

> 第四十四条　地方性法规由市人民代表大会及其常务委员会通过后，由常务委员会于三十日内报省人民代表大会常务委员会批准。

[第 44 条 · 通过后的报批期限和报送机关 · 查看 Lean 形式化](白山市人民代表大会及其常务委员会立法条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通过后的报批期限和报送机关。市人大或者其常委会通过地方性法规后，由市人大常委会在三十日内报省人大常委会批准。 -/
def meetsProvincialSubmissionRule (elapsedDays : Nat)
    (byCityStandingCommittee toProvinceStandingCommittee : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ byCityStandingCommittee = true ∧ toProvinceStandingCommittee = true

theorem submissionOnThirtiethDay (elapsedDays : Nat)
    (byCityStandingCommittee toProvinceStandingCommittee : Bool)
    (hDays : elapsedDays = 30) (hSender : byCityStandingCommittee = true)
    (hRecipient : toProvinceStandingCommittee = true) :
    meetsProvincialSubmissionRule elapsedDays byCityStandingCommittee
      toProvinceStandingCommittee := by
  subst elapsedDays
  exact ⟨Nat.le_refl 30, hSender, hRecipient⟩

example : meetsProvincialSubmissionRule 30 true true := by
  unfold meetsProvincialSubmissionRule
  decide
example : ¬ meetsProvincialSubmissionRule 31 true true := by
  unfold meetsProvincialSubmissionRule
  decide
```

</details>

### [白山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577)

索引公布日 2020-03-24，施行日 2020-05-01。

> 第二十条　禁止携带犬只进入下列场所：
> （一）医院、药店、诊所、康养机构、老年人室内活动场所；
> （二）托幼机构、学校、少年宫以及青少年活动的其他场所；
> （三）体育健身场馆、博物馆、图书馆、影剧院等公共文化娱乐场所；
> （四）出租车以外的公共交通工具及其候车室；
> （五）文物保护单位；
> （六）餐饮场所、商场、宾馆、室内农贸市场；
> （七）法律法规规定的其他场所。

[第 20 条 · 列举场所的禁入规则 · 查看 Lean 形式化](白山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举场所的禁入规则。以场所类别和是否为出租车区分禁入范围。 -/
inductive DogEntryVenue where
  | healthOrElderCare | youth | cultureOrSport
  | publicVehicle (taxi : Bool) | nonTaxiWaitingRoom
  | protectedRelic | indoorCommerceOrDining | other (prohibitedByLaw : Bool)

def art20ListedProhibition : DogEntryVenue → Bool
  | .publicVehicle taxi => !taxi
  | .other prohibitedByLaw => prohibitedByLaw
  | _ => true

theorem art20_public_transport (taxi : Bool) :
    art20ListedProhibition (.publicVehicle taxi) = true ↔ taxi = false := by
  cases taxi <;> decide

example : art20ListedProhibition .nonTaxiWaitingRoom = true := by decide
example : art20ListedProhibition (.publicVehicle true) = false := by decide
```

</details>

> 第三十一条　违反本条例规定，单位饲养犬只或个人饲养烈性犬只、大型犬只的，由公安机关没收犬只。
> 违反本条例规定，个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期拒不改正的，没收超过限养数量的犬只。

[第 31 条 · 个人超额饲养的分段处理 · 查看 Lean 形式化](白山市养犬管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人超额饲养的分段处理。以个人饲养数量和限养数量的差额表示应改正的超额部分，逾期拒不改正时没收超额部分。 -/
def art31ExcessToCorrect (kept limit : Nat) : Nat := kept - limit

def art31ExcessToConfiscate (kept limit : Nat)
    (refusedAfterDeadline : Bool) : Nat :=
  if refusedAfterDeadline then art31ExcessToCorrect kept limit else 0

theorem art31_confiscates_excess_after_refusal (kept limit : Nat)
    (exceeds : limit < kept) (refusedAfterDeadline : Bool) :
    0 < art31ExcessToConfiscate kept limit refusedAfterDeadline ↔
      refusedAfterDeadline = true := by
  cases refusedAfterDeadline <;> simp [art31ExcessToConfiscate, art31ExcessToCorrect]
  omega

example : art31ExcessToConfiscate 4 2 true = 2 := by decide
example : art31ExcessToConfiscate 4 2 false = 0 := by decide
example : art31ExcessToConfiscate 2 2 true = 0 := by decide
```

</details>

> 第三十八条　本条例实施前饲养的犬只，养犬人应当于本条例实施之日起六十日内依法办理养犬登记。
> 本条例实施前饲养超过限养数量的犬只或者饲养的烈性犬只、大型犬只，养犬人应当于本条例实施之日起六十日内自行处理。

[第 38 条 · 实施前饲养犬只的自行处理期限 · 查看 Lean 形式化](白山市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施前饲养犬只的自行处理期限。对实施前饲养的超额犬只、烈性犬只或者大型犬只，自实施之日起六十日内自行处理。 -/
def art38TimelyDisposition (keptBefore excess fierce large : Bool) (day : Nat) : Bool :=
  keptBefore && (excess || fierce || large) && decide (1 ≤ day ∧ day ≤ 60)

theorem art38_sixtieth_day (keptBefore excess fierce large : Bool) :
    art38TimelyDisposition keptBefore excess fierce large 60 =
      (keptBefore && (excess || fierce || large)) := by
  simp [art38TimelyDisposition]

example : art38TimelyDisposition true false false true 60 = true := by decide
example : art38TimelyDisposition true true false false 61 = false := by decide
example : art38TimelyDisposition false true false false 60 = false := by decide
```

</details>

### [白山市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18)

索引公布日 2023-08-08，施行日 2023-10-01。

> 第三十条　任何单位和个人不得实施影响垃圾治理的下列行为：
> （一）将建筑装修垃圾、有毒有害垃圾混入生活垃圾中；
> （二）违法违规将城镇生活垃圾、建筑垃圾和工业固体废弃物等向农村转移；
> （三）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处理设施、场所或者改变其用途；
> （四）法律法规禁止的其他行为。

[第 30 条 · 第一项关于建筑装修垃圾混入生活垃圾的禁令 · 查看 Lean 形式化](白山市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项关于建筑装修垃圾混入生活垃圾的禁令。单位或个人把建筑装修垃圾混入生活垃圾时，触发该项禁令。 -/
def triggersRenovationWasteMixingBan
    (isRenovationWaste mixedIntoDomesticWaste : Bool) : Bool :=
  isRenovationWaste && mixedIntoDomesticWaste

theorem constructionWasteMixedWithDomesticWaste
    (isRenovationWaste mixedIntoDomesticWaste : Bool)
    (hRenovation : isRenovationWaste = true) (hMix : mixedIntoDomesticWaste = true) :
    triggersRenovationWasteMixingBan isRenovationWaste mixedIntoDomesticWaste = true := by
  simp [triggersRenovationWasteMixingBan, hRenovation, hMix]

example : triggersRenovationWasteMixingBan true true = true := by decide
example : triggersRenovationWasteMixingBan true false = false := by decide
```

</details>

### [白山市城市供水管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a)

索引公布日 2019-04-04，施行日 2019-05-01。

> 第七条　城市供水工程建设，应当按照城市供水发展规划及其年度建设计划进行，与城市发展进度相匹配。

[第 7 条 · 城市供水工程建设 · 查看 Lean 形式化](白山市城市供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水工程建设。城市供水工程建设应符合发展规划和年度建设计划，并与城市发展进度匹配 -/
def supplyConstructionCompliant (matchesPlan matchesAnnualPlan matchesCityProgress : Bool) : Bool :=
  matchesPlan && matchesAnnualPlan && matchesCityProgress

theorem supplyConstructionScheduleRequired (matchesPlan matchesAnnualPlan matchesCityProgress : Bool)
    (compliant : supplyConstructionCompliant matchesPlan matchesAnnualPlan matchesCityProgress = true) :
    matchesCityProgress = true := by
  simp [supplyConstructionCompliant] at compliant
  exact compliant.2

example : supplyConstructionCompliant true true true = true := by decide
example : supplyConstructionCompliant true true false = false := by decide
```

</details>

### [白山市城市建筑外立面管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e)

索引公布日 2018-04-08，施行日 2018-05-01。

> 第十条　在建筑外立面上安装防盗防护设施、排气排烟设施、管线设施、空调外机、太阳能设备和空气能设备等附属设施和附加设备的，应当保持安全、完好、整洁、有序，与周围环境相协调，符合城市建筑外立面风貌标准。

[第 10 条 · 第十条节选：建筑外立面上的一般附属设施和附加设备 · 查看 Lean 形式化](白山市城市建筑外立面管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条节选：建筑外立面上的一般附属设施和附加设备。在外立面上安装所列一般设备时，须满足安全、完好、整洁、有序、与周围环境协调及外立面风貌标准；不展开防盗防护设施 -/
def facadeCompliant (installedOnFacade safe intact clean orderly coordinated meetsStandard : Bool) : Bool :=
  !installedOnFacade || (safe && intact && clean && orderly && coordinated && meetsStandard)

theorem facadeStandardRequired (safe intact clean orderly coordinated : Bool) :
    facadeCompliant true safe intact clean orderly coordinated false = false := by
  simp [facadeCompliant]

example : facadeCompliant true true true true true true true = true := by decide
example : facadeCompliant true true false true true true true = false := by decide
example : facadeCompliant false false false false false false false = true := by decide
```

</details>

> 第十四条　禁止在建筑外立面上擅自刻画、涂写、喷涂、胶贴等行为。

[第 14 条 · 建筑外立面刻画、涂写、喷涂、胶贴 · 查看 Lean 形式化](白山市城市建筑外立面管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑外立面刻画、涂写、喷涂、胶贴。在建筑外立面实施列举行为且属擅自实施时，触发本条禁令。 -/
def facadeMarkingProhibited (onFacade listedAct authorized : Bool) : Bool :=
  onFacade && listedAct && !authorized

theorem unauthorizedFacadeMarkingProhibited (onFacade listedAct authorized : Bool)
    (hFacade : onFacade = true) (hAct : listedAct = true)
    (hAuth : authorized = false) :
    facadeMarkingProhibited onFacade listedAct authorized = true := by
  simp [facadeMarkingProhibited, hFacade, hAct, hAuth]

example : facadeMarkingProhibited true true false = true := by decide
example : facadeMarkingProhibited true true true = false := by decide
```

</details>

### [白山市城市户外广告和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5)

索引公布日 2018-10-08，施行日 2018-12-01。

> 第十二条　下列情形禁止设置户外广告：
> （一）利用交通安全设施、交通标志的；
> （二）影响市政设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
> （三）妨碍居民正常生活，损害城市容貌或者建筑物、构筑物形象的；
> （四）在国家机关、文物保护单位、名胜风景区等的建筑控制地带；
> （五）可能危及建筑物、构筑物安全的；
> （六）利用道路两侧的树木、绿化隔离带、绿篱的；
> （七）法律、法规规定的其它禁止情形。
> 除经批准的自设广告外,禁止采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传。
> 设置电子显示牌（屏）的，应当符合国家规定的噪声污染和光污染等相关标准。

[第 12 条 · 第二款 · 查看 Lean 形式化](白山市城市户外广告和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。禁止用难以清除的方式进行广告宣传，经批准的自设广告除外 -/
def Art12ProhibitedMethod (hardToRemove approved selfInstalled : Bool) : Bool :=
  hardToRemove && !(approved && selfInstalled)

theorem hardToRemoveAdvertisingProhibited (approved selfInstalled : Bool)
    (h : (approved && selfInstalled) = false) :
    Art12ProhibitedMethod true approved selfInstalled = true := by
  simp [Art12ProhibitedMethod, h]

example : Art12ProhibitedMethod true true false = true := by decide
example : Art12ProhibitedMethod true true true = false := by decide
```

</details>

> 第十五条　户外广告和招牌设置人是维护管理责任人，应当依照有关法律法规、技术规范、安全标准进行日常维护管理，负责户外广告和招牌的安全、牢固、整洁、美观。
> 设置人应当定期对户外广告和招牌进行安全检查。发现安全隐患的，设置人应当立即修复或者拆除。
> 设置人在设置、修复或者拆除户外广告和招牌期间，应当依照有关技术规范采取安全保障措施，并在施工现场的明显位置设置警示标志。

[第 15 条 · 第二款即时处置 · 查看 Lean 形式化](白山市城市户外广告和招牌设置管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款即时处置。发现安全隐患后，设置人应当立即修复或者拆除 -/
def Art15ImmediateResponse (hazardFound repairedImmediately removedImmediately : Bool) : Bool :=
  !hazardFound || repairedImmediately || removedImmediately

theorem removalRequiredAbsentRepair (repairedImmediately removedImmediately : Bool)
    (h : repairedImmediately = false)
    (compliant : Art15ImmediateResponse true repairedImmediately removedImmediately = true) :
    removedImmediately = true := by
  simpa [Art15ImmediateResponse, h] using compliant

example : Art15ImmediateResponse true false true = true := by decide
example : Art15ImmediateResponse true false false = false := by decide
```

</details>

### [白山市城市环境卫生责任区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88)

索引公布日 2017-12-14，施行日 2018-02-01。

> 第八条　实行物业管理的居民小区由物业服务企业负责或者其他管理者负责；未实行物业管理的居民小区由市、区人民政府依照有关规定协调解决，街道办事处或者社区居民委员会组织专人负责，确保小区环境卫生符合标准。

[第 8 条 · 居民小区环境卫生 · 查看 Lean 形式化](白山市城市环境卫生责任区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民小区环境卫生。未实行物业管理时，市、区政府依规定协调，街道办事处或社区居委会组织专人负责 -/
def sanitationCoordination (propertyManaged : Bool) : Bool := !propertyManaged
def sanitationStaffing (propertyManaged : Bool) : Bool := !propertyManaged

theorem unmanagedCommunityDuties (propertyManaged : Bool) (h : propertyManaged = false) :
    sanitationCoordination propertyManaged = true ∧ sanitationStaffing propertyManaged = true := by
  simp [sanitationCoordination, sanitationStaffing, h]

example : sanitationCoordination false = true ∧ sanitationStaffing false = true := by decide
example : sanitationCoordination true = false ∧ sanitationStaffing true = false := by decide
```

</details>

> 第十六条　建立市、区、镇（街）三级环境卫生管理工作责任制。
> 市人民政府对全市环境卫生工作负总责，市城市市容和环境卫生行政主管部门负责监督管理工作。
> 浑江区、江源区人民政府对本行政区域内的城市环境卫生工作负总责。
> 适用本条例的镇（街）配合城市市容和环境卫生行政主管部门做好相关工作。

[第 16 条 · 区政府环境卫生职责 · 查看 Lean 形式化](白山市城市环境卫生责任区管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区政府环境卫生职责。浑江区、江源区政府对各自行政区域的城市环境卫生工作负总责 -/
inductive District where
  | hunjiang | jiangyuan | other

def districtSanitationLead (district : District) (ownArea : Bool) : Bool :=
  match district with
  | .hunjiang | .jiangyuan => ownArea
  | .other => false

theorem districtSanitationResponsibility (district : District) (ownArea : Bool)
    (named : district = .hunjiang ∨ district = .jiangyuan) (localArea : ownArea = true) :
    districtSanitationLead district ownArea = true := by
  rcases named with h | h <;> simp [districtSanitationLead, h, localArea]

example : districtSanitationLead .jiangyuan true = true := by decide
example : districtSanitationLead .hunjiang false = false := by decide
```

</details>

### [白山市城市管理行政执法条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125)

索引公布日 2019-12-06，施行日 2020-02-01。

> 第七条　由城市管理行政执法部门依法行使的相对集中行政处罚权，相关行政主管部门不再行使。

[第 7 条 · 全文 · 查看 Lean 形式化](白山市城市管理行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。限制相关行政主管部门继续行使已经由城市管理行政执法部门依法相对集中行使的行政处罚权 -/
def Art7MustStop (lawfullyConcentrated relatedDepartment : Bool) : Bool :=
  lawfullyConcentrated && relatedDepartment

theorem relatedDepartmentMustStop (lawfullyConcentrated : Bool)
    (h : lawfullyConcentrated = true) : Art7MustStop lawfullyConcentrated true = true := by
  simp [Art7MustStop, h]

example : Art7MustStop true true = true := by decide
example : Art7MustStop false true = false := by decide
```

</details>

### [白山市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b)

索引公布日 2025-08-01，施行日 2025-09-01。

> 第十四条　城市绿地管理责任按下列规定划分：
> （一）公共绿地、道路绿化中的树木和绿地，由城市绿化主管部门的所属机构或者委托的相关单位负责；
> （二）居住区绿地，有物业服务企业的，由物业服务企业负责；没有物业服务企业的，由城市绿化主管部门确定的责任单位负责；
> （三）单位附属绿地，由该单位负责；
> （四）铁路、公路、河流、水库等用地范围内的绿地，由有关单位负责；
> （五）建设工程范围内保留的绿地，在建设期间由建设单位负责；
> （六）苗圃、草圃等生产绿地，由经营者负责；
> （七）管理责任不明的绿地和树木，由城市绿化主管部门确定的责任单位负责。

[第 14 条 · 第（二）项 · 查看 Lean 形式化](白山市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项。居住区绿地由物业服务企业管理；无物业服务企业时由城市绿化主管部门确定的责任单位管理 -/
inductive Art14ResidentialManager where
  | propertyServiceEnterprise
  | designatedUnit
  deriving DecidableEq

def Art14Manager (hasPropertyServiceEnterprise : Bool) : Art14ResidentialManager :=
  if hasPropertyServiceEnterprise then .propertyServiceEnterprise else .designatedUnit

theorem designatedUnitWhenNoPropertyManager (hasPropertyServiceEnterprise : Bool)
    (h : hasPropertyServiceEnterprise = false) :
    Art14Manager hasPropertyServiceEnterprise = .designatedUnit := by
  simp [Art14Manager, h]

example : Art14Manager false = .designatedUnit := by decide
example : Art14Manager true = .propertyServiceEnterprise := by decide
```

</details>

> 第二十二条　禁止使用未经检疫或者检疫不合格的植物进行城市绿化。
> 城市绿化主管部门和植物检疫机构应当依法做好绿化植物的检疫和有害生物防治工作，建立有害生物疫情监测预报网络，制定有害生物灾害事件应急预案，健全有害生物预警预防控制体系。

[第 22 条 · 第二十二条首句 · 查看 Lean 形式化](白山市城市绿化管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条首句。城市绿化禁止使用未经检疫或检疫不合格的植物 -/
inductive QuarantineStatus where
  | uninspected
  | failed
  | passed

def plantUseBarred (forUrbanGreening : Bool) (status : QuarantineStatus) : Bool :=
  forUrbanGreening &&
    match status with
    | .uninspected | .failed => true
    | .passed => false

theorem urbanGreeningRequiresPassedQuarantine (status : QuarantineStatus) :
    plantUseBarred true status = false ↔ status = .passed := by
  cases status <;> simp [plantUseBarred]

example : plantUseBarred true .uninspected = true := by decide
example : plantUseBarred true .failed = true := by decide
example : plantUseBarred true .passed = false := by decide
```

</details>

### [白山市室外公共体育设施管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0)

索引公布日 2025-09-25，施行日 2025-11-01。

> 第十四条　使用室外公共体育设施进行体育健身活动的，应当结合自身年龄和身体状况，合理选用适合自身的体育健身器材，注意安全防护，防止因使用不当造成自身伤害或者他人的人身财产损害。

[第 14 条 · 器材选择 · 查看 Lean 形式化](白山市室外公共体育设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 器材选择。使用者应结合自身年龄和身体状况选择器材。 -/
def equipmentChoiceConsidersUser (ageConsidered physicalConditionConsidered : Bool) : Bool :=
  ageConsidered && physicalConditionConsidered
theorem equipmentChoiceConsidersUserCheck (physicalConditionConsidered : Bool) : equipmentChoiceConsidersUser false physicalConditionConsidered = false := by rfl
example : equipmentChoiceConsidersUser true true = true := by decide
example : equipmentChoiceConsidersUser false false = false := by decide
```

</details>

> 第二十条　本条例自2025年11月1日起实施。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](白山市室外公共体育设施管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按原文规定的日期起算。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool := decide (20251101 ≤ date)
theorem commencesOnSourceDate : inCommencementPeriod 20251101 = true := by decide
example : inCommencementPeriod 20251101 = true := by decide
example : inCommencementPeriod 20251031 = false := by decide
```

</details>

### [白山市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a)

索引公布日 2026-10-08，施行日 2026-11-01。

> 第六条　村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下，开展下列工作：
> （一）确定消防安全管理人，建立消防档案，制定防火安全公约，开展防火宣传教育、防火安全检查巡查、消防演练等工作；
> （二）按照规定建立微型消防站，配备消防器材；
> （三）协助保护火灾现场，配合火灾事故调查处理；
> （四）对空巢老人和独居残疾人、瘫痪病人等特殊群体开展信息登记、消防安全提醒，协助排查整改火灾隐患，必要时提请有关部门和机构予以专业处置；
> （五）法律、法规规定的其他职责。

[第 6 条 · 基层管理工作 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层管理工作。村民委员会、居民委员会在指导下确定管理人并建立档案。 -/
def meetsCommitteeRecordsDuties (managerDesignated fileEstablished : Bool) : Bool :=
  managerDesignated && fileEstablished
theorem meetsCommitteeRecordsDutiesCheck (fileEstablished : Bool) : meetsCommitteeRecordsDuties false fileEstablished = false := by rfl
example : meetsCommitteeRecordsDuties true true = true := by decide
example : meetsCommitteeRecordsDuties false false = false := by decide
```

</details>

> 第七条　物业服务人应当履行下列消防安全责任：
> （一）制定消防安全制度，确定消防安全管理人，对物业服务人员进行消防安全培训；
> （二）按照规定开展防火巡查，及时劝阻制止消防安全违法行为并留存巡查记录，发现初起火灾立即组织扑救、疏散人员；
> （三）按照规定每月至少进行一次防火检查，及时发现和消除火灾隐患，并做好记录；
> （四）对共用消防设施、器材和消防安全标志进行定期检测、维护保养，确保其完好有效，并做好记录；
> （五）制定灭火和应急疏散预案，定期开展消防演练；
> （六）按照规定在物业管理区域显著位置定期公示消防安全管理相关信息，设置消防知识宣传设施，开展消防安全宣传教育，定期向业主委员会和业主、物业使用人通报消防安全情况、提示消防安全风险；
> （七）高层住宅建筑的物业服务人应当按照规定建立微型消防站，配备必要的消防器材；
> （八）督促业主、物业使用人履行消防安全义务，及时劝阻制止占用消防车通道、电动车不当充电或者其他妨碍居民住宅区消防安全的行为，劝阻制止无效的，应当及时向消防救援机构等有关行政管理部门或者乡镇人民政府、街道办事处报告；
> （九）法律、法规规定的其他责任。
> 未委托物业服务人，也未成立业主委员会的居民住宅区，村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下组织业主或者物业使用人做好消防安全管理工作。

[第 7 条 · 物业检查记录 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业检查记录。物业服务人每月至少检查一次并记录。 -/
def meetsMonthlyInspectionDocumentation (inspectedAtLeastOnce documented : Bool) : Bool :=
  inspectedAtLeastOnce && documented
theorem meetsMonthlyInspectionDocumentationCheck (documented : Bool) : meetsMonthlyInspectionDocumentation false documented = false := by rfl
example : meetsMonthlyInspectionDocumentation true true = true := by decide
example : meetsMonthlyInspectionDocumentation false false = false := by decide
```

</details>

> 第十条　物业服务人应当在消防救援机构指导下按照相关标准，在居民住宅区的消防车通道、消防车登高操作场地、出入口、电梯口、防火门等醒目位置，设置明显标志和警示标语；在疏散通道以及消火栓、灭火器、防火门、防火卷帘等消防设施器材附近，设置禁止占用、遮挡的明显标志；设有外墙保温的建筑，应当设立明显提示警示标志。

[第 10 条 · 标志设置程序 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标志设置程序。物业服务人在消防救援机构指导下按照相关标准设置标志。 -/
def meetsSignageProcedure (underAgencyGuidance followsApplicableStandards : Bool) : Bool :=
  underAgencyGuidance && followsApplicableStandards
theorem meetsSignageProcedureCheck (followsApplicableStandards : Bool) : meetsSignageProcedure false followsApplicableStandards = false := by rfl
example : meetsSignageProcedure true true = true := by decide
example : meetsSignageProcedure false false = false := by decide
```

</details>

> 第十二条　按照规定设置消防控制室的居民住宅区，其管理单位应当实行二十四小时专人值班制度，每班不应少于二名值班人员。
> 消防控制室值班操作人员应当依法取得相应等级的消防行业特有工种职业资格证书，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。

[第 12 条 · 人员规则 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员规则。每班至少两人，操作人员依法取得相应职业资格。 -/
def meetsStaffingAndQualification (atLeastTwoOnShift operatorsQualified : Bool) : Bool :=
  atLeastTwoOnShift && operatorsQualified
theorem meetsStaffingAndQualificationCheck (operatorsQualified : Bool) : meetsStaffingAndQualification false operatorsQualified = false := by rfl
example : meetsStaffingAndQualification true true = true := by decide
example : meetsStaffingAndQualification false false = false := by decide
```

</details>

> 第十四条　住宅局部改造或者内部装修，应当符合消防技术标准和消防安全管理规定，不得影响其他区域消防设施的使用，并事先告知物业服务人。

[第 14 条 · 装修告知和设施使用 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修告知和设施使用。事先告知物业服务人并维持其他区域消防设施可用。 -/
def satisfiesRenovationNoticeAndAccess (providerNotifiedBeforehand otherFacilitiesUsable : Bool) : Bool :=
  providerNotifiedBeforehand && otherFacilitiesUsable
theorem satisfiesRenovationNoticeAndAccessCheck (otherFacilitiesUsable : Bool) : satisfiesRenovationNoticeAndAccess false otherFacilitiesUsable = false := by rfl
example : satisfiesRenovationNoticeAndAccess true true = true := by decide
example : satisfiesRenovationNoticeAndAccess false false = false := by decide
```

</details>

> 第十五条　供水、供电、供气、供热、通信、有线电视等专业运营单位，应当保持由其管理的公共消防设施的完好有效，定期进行检查和维护，及时消除火灾隐患；因设备安装、线路敷设、维修作业，需临时占用、挖掘消防车通道、消防车登高操作场地等，有可能影响灭火救援的，有关单位必须事先通知当地消防救援机构、居民住宅区的物业服务人，并及时恢复原状。

[第 15 条 · 临时作业事前通知 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时作业事前通知。触发通知义务时须事先通知当地消防救援机构和物业服务人。 -/
def completesPriorNotice (rescueAgencyNotified propertyProviderNotified : Bool) : Bool :=
  rescueAgencyNotified && propertyProviderNotified
theorem completesPriorNoticeCheck (propertyProviderNotified : Bool) : completesPriorNotice false propertyProviderNotified = false := by rfl
example : completesPriorNotice true true = true := by decide
example : completesPriorNotice false false = false := by decide
```

</details>

> 第十六条　对存在影响居民住宅区消防安全的区域性火灾隐患，当地人民政府应当制定并组织实施整治工作规划，及时督促消除火灾隐患。对存在严重威胁公共消防安全隐患的单位和场所，当地人民政府统筹督促责任主体采取改造、搬迁等措施消除火灾隐患；依法责令停产、停用的，按照有关法律法规执行。火灾隐患短期内难以消除的，应当增设消防水源、增配消防器材、规范管线敷设、开辟消防疏散通道等防控措施，确保消防安全。对整改难度大、涉及面广的重大火灾隐患，应当实行挂牌督办。

[第 16 条 · 挂牌督办 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 挂牌督办。重大火灾隐患整改难度大且涉及面广时实行挂牌督办。 -/
def requiresListedSupervision (difficultToRemedy wideImpact : Bool) : Bool :=
  difficultToRemedy && wideImpact
theorem requiresListedSupervisionCheck (wideImpact : Bool) : requiresListedSupervision false wideImpact = false := by rfl
example : requiresListedSupervision true true = true := by decide
example : requiresListedSupervision false false = false := by decide
```

</details>

> 第十八条　任何单位和个人不得在居民住宅区实施下列行为：
> （一）遮挡、覆盖疏散指示标志，占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高操作场地，不得在消防车通道上方、登高作业面设置妨碍消防车作业的障碍物；
> （二）在建筑的公共门厅、疏散走道、楼梯间、安全出口等公共区域停放电动车、电动车畜电池，或者对其充电；擅自外接电线、插座为电动车、畜电池充电；携带电动车或者其畜电池进入电梯轿厢；
> （三）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓；
> （四）占用防火间距，妨碍防火门、防火卷帘正常启闭使用，擅自拆除防火门、防火卷帘；
> （五）损坏建筑内电缆井、管道井等竖向管井的防火分隔、防火封堵，或者在电缆井、管道井内堆放杂物；
> （六）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备用具，造成火灾隐患；
> （七）违反规定进行电焊、气焊、气割等具有火灾危险的作业；
> （八）违反消防安全管理规定，对建筑外立面进行装修、装饰，破坏建筑防火、防烟性能，妨碍灭火救援；
> （九）在居民住宅区窗户、阳台、外墙面安装影响逃生、灭火救援的防盗网、户外广告、大型显示屏等障碍物；
> （十）擅自改变住宅用途，用于餐饮、生产、加工、仓储、歌舞娱乐、经营性培训等经营活动；
> （十一）法律、法规规定的其他影响居民住宅区消防安全的行为。

[第 18 条 · 疏散通道与安全出口 · 查看 Lean 形式化](白山市居民住宅区消防安全管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疏散通道与安全出口。居民住宅区禁止占用疏散通道或安全出口。 -/
def prohibitsBlockedEgress (occupiesPassage occupiesExit : Bool) : Bool :=
  occupiesPassage || occupiesExit
theorem prohibitsBlockedEgressCheck (occupiesExit : Bool) : prohibitsBlockedEgress true occupiesExit = true := by rfl
example : prohibitsBlockedEgress true true = true := by decide
example : prohibitsBlockedEgress false false = false := by decide
```

</details>

> 第二十二条　本条例自2026年11月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [白山市市政设施管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9)

索引公布日 2018-12-06，施行日 2019-02-01。

> 第十条　市政设施建设工程的设计和施工，应当严格执行有关技术标准、规范和操作规程，由取得相应资质的单位进行设计和施工，接受市政设施行政主管部门的监督检查。

[第 10 条 · 市政设施建设工程设计和施工的义务 · 查看 Lean 形式化](白山市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施建设工程设计和施工的义务。设计、施工应遵循相关标准规范和操作规程，由有相应资质的单位承担，并接受行政主管部门监督检查。 -/
def art10ProjectCompliance (designQualified constructionQualified
    designFollowsRules constructionFollowsRules acceptsInspection : Bool) : Bool :=
  designQualified && constructionQualified && designFollowsRules &&
    constructionFollowsRules && acceptsInspection

theorem art10_design_and_construction (designFollowsRules constructionFollowsRules : Bool) :
    art10ProjectCompliance true true designFollowsRules constructionFollowsRules true =
      (designFollowsRules && constructionFollowsRules) := by
  simp [art10ProjectCompliance]

example : art10ProjectCompliance true true true true true = true := by decide
example : art10ProjectCompliance true false true true true = false := by decide
example : art10ProjectCompliance true true true false true = false := by decide
```

</details>

> 第二十条　城市道路自十一月一日至翌年四月十五日期间不得挖掘；新建、扩建、改建的城市道路交付使用五年内，大修的城市道路竣工后三年内不得挖掘。
> 前款规定的情形，因特殊情况需要挖掘的，按有关规定办理，并履行相关义务。

[第 20 条 · 道路禁挖期间及特殊办理条件 · 查看 Lean 形式化](白山市市政设施管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路禁挖期间及特殊办理条件。以有效日历日期的月日编码表示年度禁挖期，以是否仍在交付使用五年内或大修竣工三年内表示工程禁挖期。落入禁挖期的特殊挖掘须按规定办理并履行相关义务。 -/
def art20AnnualRestriction (monthDay : Nat) : Bool :=
  decide (1101 ≤ monthDay ∨ monthDay ≤ 415)

def art20ExcavationCondition (monthDay : Nat) (withinDeliveryFiveYears withinOverhaulThreeYears
    specialNeed requiredProcedure fulfilledDuties : Bool) : Bool :=
  !(art20AnnualRestriction monthDay || withinDeliveryFiveYears || withinOverhaulThreeYears) ||
    (specialNeed && requiredProcedure && fulfilledDuties)

theorem art20_winter_requires_exception (monthDay : Nat)
    (withinDeliveryFiveYears withinOverhaulThreeYears specialNeed requiredProcedure fulfilledDuties : Bool)
    (season : art20AnnualRestriction monthDay = true) :
    art20ExcavationCondition monthDay withinDeliveryFiveYears withinOverhaulThreeYears
      specialNeed requiredProcedure fulfilledDuties =
      (specialNeed && requiredProcedure && fulfilledDuties) := by
  simp [art20ExcavationCondition, season]

example : art20ExcavationCondition 415 false false true true true = true := by decide
example : art20ExcavationCondition 415 false false true false true = false := by decide
example : art20ExcavationCondition 416 false false false false false = true := by decide
example : art20ExcavationCondition 416 true false false false false = false := by decide
```

</details>

### [白山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461)

索引公布日 2023-04-13，施行日 2023-05-01。

> 第十二条　公民应当遵守下列乡村文明行为规范：
> （一）遵守村规民约，树立文明乡风，养成文明健康生活方式；
> （二）保持庭院以及房前屋后卫生、整洁，按照规定投放生活垃圾，不得随意堆放柴草、杂物等；
> （三）不得随意丢弃农药瓶、化肥包装物及废弃农用塑料薄膜等农业废弃物；
> （四）饲养家禽家畜，应当保持卫生清洁，不得影响周边生活环境；
> （五）禁止违反有关规定，露天焚烧秸秆、落叶等物质；
> （六）应当遵守的其他乡村文明行为规范。

[第 12 条 · 第二项规定的乡村庭院和房前屋后文明规范 · 查看 Lean 形式化](白山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项规定的乡村庭院和房前屋后文明规范。保持庭院和房前屋后整洁，按规定投放生活垃圾，且不得随意堆放柴草、杂物。 -/
def meetsVillageYardStandard (clean followsDisposalRules pilesAtWill : Bool) : Bool :=
  clean && followsDisposalRules && !pilesAtWill

theorem arbitraryPilingFailsVillageStandard
    (clean followsDisposalRules pilesAtWill : Bool) (h : pilesAtWill = true) :
    meetsVillageYardStandard clean followsDisposalRules pilesAtWill = false := by
  simp [meetsVillageYardStandard, h]

example : meetsVillageYardStandard true true false = true := by decide
example : meetsVillageYardStandard true true true = false := by decide
```

</details>

> 第二十条　鼓励无偿献血和自愿捐献造血干细胞、遗体、人体器官（组织），尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。

[第 20 条 · 第二十条节选：捐献人的意愿、行为和人格尊严 · 查看 Lean 形式化](白山市文明行为促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条节选：捐献人的意愿、行为和人格尊严。分别对捐献意愿、捐献行为和人格尊严建模，三者均须受到尊重和保护 -/
structure Treatment where
  respected : Bool
  safeguarded : Bool

def donorTreatmentCompliant (intention conduct dignity : Treatment) : Bool :=
  intention.respected && intention.safeguarded &&
    conduct.respected && conduct.safeguarded &&
    dignity.respected && dignity.safeguarded

theorem dignityMustAlsoBeRespected (intention conduct : Treatment) :
    donorTreatmentCompliant intention conduct ⟨false, true⟩ = false := by
  simp [donorTreatmentCompliant]

example : donorTreatmentCompliant ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ = true := by decide
example : donorTreatmentCompliant ⟨true, false⟩ ⟨true, true⟩ ⟨true, true⟩ = false := by decide
```

</details>

### [白山市杨靖宇将军殉国地保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6)

索引公布日 2020-08-07，施行日 2020-09-03。

> 第十条　杨靖宇将军殉国地保护范围内不得进行与保护、管理和利用无关的建设工程或者爆破、钻探、挖掘等作业。但是，保护性维修、恢复原有纪念性建筑以及因特殊情况需要进行的其他建设工程或者爆破、钻探、挖掘等作业的，应当依照相关法律法规以及有关规定报经批准。

[第 10 条 · 第十条节选：保护范围内的建设工程 · 查看 Lean 形式化](白山市杨靖宇将军殉国地保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条节选：保护范围内的建设工程。保护性维修、恢复原有纪念性建筑或因特殊情况需要进行的其他建设工程须报经批准；其他与保护、管理和利用无关的建设工程被禁止 -/
inductive ConstructionClass where
  | protectiveRepair
  | restoreOriginalMemorial
  | otherNeededInSpecialCircumstances
  | ordinaryRelated
  | ordinaryUnrelated

def constructionBarred (inProtectedArea : Bool) (kind : ConstructionClass) (approved : Bool) : Bool :=
  inProtectedArea &&
    match kind with
    | .protectiveRepair | .restoreOriginalMemorial | .otherNeededInSpecialCircumstances => !approved
    | .ordinaryRelated => false
    | .ordinaryUnrelated => true

theorem approvalRequiredInProtectedArea :
    constructionBarred true .protectiveRepair false = true ∧
    constructionBarred true .restoreOriginalMemorial false = true ∧
    constructionBarred true .otherNeededInSpecialCircumstances false = true := by decide

example : constructionBarred true .restoreOriginalMemorial true = false := by decide
example : constructionBarred true .ordinaryUnrelated true = true := by decide
example : constructionBarred false .ordinaryUnrelated false = false := by decide
```

</details>

> 第十四条　禁止歪曲、丑化、亵渎、否定杨靖宇将军的事迹和精神，从事有损烈士英名的演讲、集会、散发宣传品等行为。

[第 14 条 · 第十四条全文 · 查看 Lean 形式化](白山市杨靖宇将军殉国地保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条全文。禁止歪曲、丑化、亵渎、否定杨靖宇将军的事迹和精神，或者从事有损烈士英名的演讲、集会、散发宣传品等行为 -/
def prohibitedConduct (distorts vilifies desecrates denies harmsMartyrReputation : Bool) : Bool :=
  distorts || vilifies || desecrates || denies || harmsMartyrReputation

theorem distortionIndependentlyProhibited (vilifies desecrates denies : Bool) :
    prohibitedConduct true vilifies desecrates denies false = true := by rfl

example : prohibitedConduct false false false false true = true := by decide
example : prohibitedConduct false false false false false = false := by decide
```

</details>

> 第二十条　在保证杨靖宇将军等抗联遗址安全和不破坏历史风貌的前提下，可以依法有效整合东北抗联遗址资源，并利用遗址资源发展文化事业、红色旅游业。

[第 20 条 · 全文 · 查看 Lean 形式化](白山市杨靖宇将军殉国地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。遗址资源整合与利用须符合法律规定，并以保证遗址安全、不破坏历史风貌为前提 -/
def Art20ResourceUse (lawful siteSafe preservesAppearance : Bool) : Bool :=
  lawful && siteSafe && preservesAppearance

theorem resourceUseMeetsConditions (lawful siteSafe preservesAppearance : Bool)
    (hl : lawful = true) (hs : siteSafe = true) (hp : preservesAppearance = true) :
    Art20ResourceUse lawful siteSafe preservesAppearance = true := by
  simp [Art20ResourceUse, hl, hs, hp]

example : Art20ResourceUse true true true = true := by decide
example : Art20ResourceUse true true false = false := by decide
```

</details>

### [白山市浑江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee)

索引公布日 2021-05-31，施行日 2021-07-01。

> 第十四条　生态环境主管部门和其他承担水环境保护监督管理职责的部门，应当通过公共信息平台公开下列信息，为公众参与监督水环境状况提供便利：
> （一）重点排污单位名录；
> （二）水环境质量；
> （三）重点排污单位的自行监测情况和执法监督情况；
> （四）重点水污染物的种类、排放控制和削减情况；
> （五）突发水环境事件及应对情况；
> （六）水环境行政许可、行政处罚情况；
> （七）入河排污口位置信息；
> （八）其他依法应当公开的水环境信息。

[第 14 条 · 水环境信息公开 · 查看 Lean 形式化](白山市浑江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水环境信息公开。生态环境主管部门及其他承担水环境保护监督管理职责的部门通过公共信息平台公开重点排污单位名录和水环境质量 -/
structure WaterAuthority where
  ecologyDepartment : Bool
  otherWaterSupervisor : Bool

inductive WaterInformation where
  | keyDischargers | waterQuality

def platformPublication (office : WaterAuthority) (_item : WaterInformation) : Bool :=
  office.ecologyDepartment || office.otherWaterSupervisor

theorem listedWaterInformationDisclosure (office : WaterAuthority)
    (h : office.ecologyDepartment = true ∨ office.otherWaterSupervisor = true) :
    platformPublication office .keyDischargers = true ∧
    platformPublication office .waterQuality = true := by
  rcases h with h | h <;> simp [platformPublication, h]

example : platformPublication ⟨false, true⟩ .waterQuality = true := by decide
example : platformPublication ⟨false, false⟩ .keyDischargers = false := by decide
```

</details>

> 第三十三条　违反本条例规定的行为，法律法规已有规定的，从其规定。

[第 33 条 · 违反本条例行为的处理依据 · 查看 Lean 形式化](白山市浑江流域水环境保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例行为的处理依据。违反本条例的行为已有法律法规规定时，从其规定 -/
def applyExistingLaw (violatesOrdinance existingProvision : Bool) : Bool :=
  violatesOrdinance && existingProvision

theorem existingLawReferral (violatesOrdinance existingProvision : Bool)
    (violation : violatesOrdinance = true) (existing : existingProvision = true) :
    applyExistingLaw violatesOrdinance existingProvision = true := by
  simp [applyExistingLaw, violation, existing]

example : applyExistingLaw true true = true := by decide
example : applyExistingLaw true false = false := by decide
```

</details>

### [白山市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156)

索引公布日 2022-05-12，施行日 2022-05-12。

> 第一条　为了加强燃放烟花爆竹管理，减少大气、噪声和环境卫生等污染，保障公共安全和人身财产安全，根据国务院《烟花爆竹安全管理条例》等法律法规，结合实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。减少污染并保障公共安全。 -/
def servesPublicObjectives (reducesPollution protectsPublicSafety : Bool) : Bool :=
  reducesPollution && protectsPublicSafety
theorem servesPublicObjectivesCheck (protectsPublicSafety : Bool) : servesPublicObjectives false protectsPublicSafety = false := by rfl
example : servesPublicObjectives true true = true := by decide
example : servesPublicObjectives false false = false := by decide
```

</details>

> 第二条　浑江区、江源区城市中心区内燃放烟花爆竹及其相关管理活动，适用本条例。城市中心区具体范围由市人民政府确定并公布。
> 各县（市）可以参照本条例的规定执行。
> 依法应当由公安机关许可举办的焰火晚会、其他大型焰火燃放活动，不受本条例第七条、第八条限制。

[第 2 条 · 中心区范围公布 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心区范围公布。中心区范围由市人民政府确定并公布。 -/
def completesScopePublication (municipalityDetermined published : Bool) : Bool :=
  municipalityDetermined && published
theorem completesScopePublicationCheck (published : Bool) : completesScopePublication false published = false := by rfl
example : completesScopePublication true true = true := by decide
example : completesScopePublication false false = false := by decide
```

</details>

> 第三条　燃放烟花爆竹管理，应当坚持禁限结合、安全环保的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理坚持安全环保。 -/
def meetsManagementPrinciple (protectsSafety protectsEnvironment : Bool) : Bool :=
  protectsSafety && protectsEnvironment
theorem meetsManagementPrincipleCheck (protectsEnvironment : Bool) : meetsManagementPrinciple false protectsEnvironment = false := by rfl
example : meetsManagementPrinciple true true = true := by decide
example : meetsManagementPrinciple false false = false := by decide
```

</details>

> 第五条　国家机关、社会团体、企业事业单位、学校和其他组织，应当开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
> 广播电视、报刊、网络等信息传播媒体，应当做好燃放烟花爆竹安全管理的宣传教育工作。

[第 5 条 · 宣传教育 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育。组织开展依法和文明燃放宣传教育。 -/
def coversLawfulAndCivilConduct (coversLawfulness coversCivilConduct : Bool) : Bool :=
  coversLawfulness && coversCivilConduct
theorem coversLawfulAndCivilConductCheck (coversCivilConduct : Bool) : coversLawfulAndCivilConduct false coversCivilConduct = false := by rfl
example : coversLawfulAndCivilConduct true true = true := by decide
example : coversLawfulAndCivilConduct false false = false := by decide
```

</details>

> 第六条　下列区域和地点禁止燃放烟花爆竹：
> （一）文物保护单位（点）、历史建筑保护范围；
> （二）车站、机场等交通枢纽以及铁路线路安全保护区；
> （三）易燃易爆物品生产、经营、储存、运输单位；
> （四）输变电设施安全防护区；
> （五）医疗机构、幼儿园、学校、养老场所；
> （六）商场、市场、影院、广场等人员密集场所；
> （七）停车场、城市桥梁、地下空间；
> （八）山林、草原等重点防火区；
> （九）法律法规规定的其他区域和地点。

[第 6 条 · 文物及历史建筑保护范围 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物及历史建筑保护范围。文物保护单位（点）保护范围与历史建筑保护范围均属于禁止燃放地点。 -/
def heritageProhibition (relicSiteRange historicBuildingRange : Bool) : Bool :=
  relicSiteRange || historicBuildingRange
theorem heritageProhibitionCheck (historicBuildingRange : Bool) : heritageProhibition true historicBuildingRange = true := by rfl
example : heritageProhibition true true = true := by decide
example : heritageProhibition false false = false := by decide
```

</details>

> 第七条　在城市中心区内，除第六条规定禁止燃放烟花爆竹的区域和地点外，其他区域为限制燃放区。
> 在限制燃放区内，下列时间段可以燃放烟花爆竹，其他时间段不得燃放烟花爆竹：
> （一）除夕的八时至正月初一零时三十分；
> （二）正月初一至正月初六的八时至二十三时；
> （三）正月十五的八时至二十三时。

[第 7 条 · 认定限制燃放区 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认定限制燃放区。城市中心区内第六条禁止地点以外的区域为限制燃放区。 -/
def belongsToRestrictedArea (urbanCenter outsideProhibitedSites : Bool) : Bool :=
  urbanCenter && outsideProhibitedSites
theorem belongsToRestrictedAreaCheck (outsideProhibitedSites : Bool) : belongsToRestrictedArea false outsideProhibitedSites = false := by rfl
example : belongsToRestrictedArea true true = true := by decide
example : belongsToRestrictedArea false false = false := by decide
```

</details>

> 第八条　在限制燃放区内，允许燃放符合《烟花爆竹安全与质量》规定的C级、D级个人燃放类烟花爆竹制品。

[第 8 条 · 产品合规条件 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产品合规条件。限制区内个人燃放制品须符合所引质量标准和法定类别。 -/
def meetsRestrictedAreaProductCondition (compliesWithStandard eligiblePersonalCategory : Bool) : Bool :=
  compliesWithStandard && eligiblePersonalCategory

theorem failsProductConditionWithoutStandard (eligiblePersonalCategory : Bool) :
    meetsRestrictedAreaProductCondition false eligiblePersonalCategory = false := by rfl

example : meetsRestrictedAreaProductCondition true true = true := by decide
example : meetsRestrictedAreaProductCondition false true = false := by decide
```

</details>

> 第九条　城市居民委员会、村民委员会、物业服务企业可以依据本条例规定，通过文明公约，约定其管理区域内禁止燃放烟花爆竹的区域、地点，或者C级、D级个人燃放类中需要禁止燃放的烟花爆竹种类。

[第 9 条 · 文明公约地理范围 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明公约地理范围。依据条例以公约约定本管理区域的禁止地点。 -/
def siteCovenantWithinAuthority (inOwnManagementArea consistentWithOrdinance : Bool) : Bool :=
  inOwnManagementArea && consistentWithOrdinance
theorem siteCovenantWithinAuthorityCheck (consistentWithOrdinance : Bool) : siteCovenantWithinAuthority false consistentWithOrdinance = false := by rfl
example : siteCovenantWithinAuthority true true = true := by decide
example : siteCovenantWithinAuthority false false = false := by decide
```

</details>

> 第十条　六级以上大风、中度以上污染、重污染天气及其预警期间，禁止燃放烟花爆竹。

[第 10 条 · 污染天气 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染天气。中度以上污染或重污染天气预警期间禁止燃放。 -/
def pollutionProhibition (moderateOrWorse heavyPollutionWarning : Bool) : Bool :=
  moderateOrWorse || heavyPollutionWarning
theorem pollutionProhibitionCheck (heavyPollutionWarning : Bool) : pollutionProhibition true heavyPollutionWarning = true := by rfl
example : pollutionProhibition true true = true := by decide
example : pollutionProhibition false false = false := by decide
```

</details>

> 第十七条　本条例自2021年1月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](白山市燃放烟花爆竹管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按原文规定的日期起算。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool := decide (20210101 ≤ date)
theorem commencesOnSourceDate : inCommencementPeriod 20210101 = true := by decide
example : inCommencementPeriod 20210101 = true := by decide
example : inCommencementPeriod 20201231 = false := by decide
```

</details>

### [白山市生态文明建设促进条例](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747)

索引公布日 2019-08-19，施行日 2019-09-01。

> 第二十二条　市、县（市、区）人民政府应当持续推进植树造林、封山育林、退耕还林还草等措施，适时探索推行国家储备林建设，加强森林防火和病虫害防治，促进森林生态系统健康。

[第 22 条 · 森林恢复及国家储备林建设探索 · 查看 Lean 形式化](白山市生态文明建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林恢复及国家储备林建设探索。市、县（市、区）人民政府应持续推进植树造林、封山育林和退耕还林还草等措施，并适时探索推行国家储备林建设。是否适时由模型输入给定。 -/
def checksForestRestoration
    (afforestation hillsideClosure croplandRestoration timely exploredReserveForest : Bool) :
    Bool :=
  afforestation && hillsideClosure && croplandRestoration &&
    (!timely || exploredReserveForest)

theorem reserveForestExplorationWhenTimely
    (afforestation hillsideClosure croplandRestoration : Bool) :
    checksForestRestoration afforestation hillsideClosure croplandRestoration
      true false = false := by
  cases afforestation <;> cases hillsideClosure <;> cases croplandRestoration <;> rfl

example : checksForestRestoration true true true false false = true := rfl
example : checksForestRestoration true true true true false = false := rfl
example : checksForestRestoration true true true true true = true := rfl
```

</details>

> 第二十三条　市、县（市、区）人民政府应当依法加强野生动植物保护，维护长白山物种基因库和生物多样性，防治有害生物，保障生态安全。

[第 23 条 · 野生动植物保护及生物多样性维护 · 查看 Lean 形式化](白山市生态文明建设促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生动植物保护及生物多样性维护。市、县（市、区）人民政府应依法加强野生动物与野生植物保护，并维护长白山生物多样性。 -/
def checksWildlifeProtection
    (wildAnimals wildPlants changbaiBiodiversity : Bool) : Bool :=
  wildAnimals && wildPlants && changbaiBiodiversity

theorem wildlifeProtectionAndBiodiversity (wildAnimals wildPlants biodiversity : Bool) :
    checksWildlifeProtection wildAnimals wildPlants biodiversity = true ↔
      wildAnimals = true ∧ wildPlants = true ∧ biodiversity = true := by
  cases wildAnimals <;> cases wildPlants <;> cases biodiversity <;> decide

example : checksWildlifeProtection true true true = true := rfl
example : checksWildlifeProtection true false true = false := rfl
example : checksWildlifeProtection true true false = false := rfl
```

</details>

### [白山市石人血泪山保护条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20)

索引公布日 2024-04-07，施行日 2024-06-01。

> 第十条　石人血泪山保护范围内不得进行与保护、管理和利用无关的建设工程或者爆破、钻探、挖掘等作业。保护性维修、恢复原有纪念性建筑以及因特殊情况需要进行的其他建设工程或者爆破、钻探、挖掘等作业的，应当依照相关法律法规以及有关规定报经批准。

[第 10 条 · 保护性维修审批 · 查看 Lean 形式化](白山市石人血泪山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护性维修审批。保护范围内的保护性维修依法依规报经批准。 -/
def meetsConservationApprovalProcess (submittedUnderRules approved : Bool) : Bool :=
  submittedUnderRules && approved
theorem meetsConservationApprovalProcessCheck (approved : Bool) : meetsConservationApprovalProcess false approved = false := by rfl
example : meetsConservationApprovalProcess true true = true := by decide
example : meetsConservationApprovalProcess false false = false := by decide
```

</details>

### [白山市西北岔水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f)

索引公布日 2017-08-08，施行日 2017-10-01。

> 第十五条　本条例实施前，在水源一级保护区内经依法取得的承包经营权，合同期满后发包单位不得续签或重新发包；未经依法取得的承包经营权，由发包单位予以解除并清退，妥善解决后续相关问题。

[第 15 条 · 一级保护区承包合同 · 查看 Lean 形式化](白山市西北岔水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区承包合同。条例施行前依法取得的一级保护区承包经营权，合同期满后发包单位不得续签或者重新发包 -/
structure ProtectedContract where
  predatesOrdinance : Bool
  primaryZone : Bool
  lawfullyAcquired : Bool
  expired : Bool

def cannotRenewOrReaward (contract : ProtectedContract) : Bool :=
  contract.predatesOrdinance && contract.primaryZone &&
    contract.lawfullyAcquired && contract.expired

theorem expiredProtectedAreaContract (contract : ProtectedContract)
    (pre : contract.predatesOrdinance = true) (zone : contract.primaryZone = true)
    (lawful : contract.lawfullyAcquired = true) (expired : contract.expired = true) :
    cannotRenewOrReaward contract = true := by
  simp [cannotRenewOrReaward, pre, zone, lawful, expired]

example : cannotRenewOrReaward ⟨true, true, true, true⟩ = true := by decide
example : cannotRenewOrReaward ⟨true, true, true, false⟩ = false := by decide
```

</details>

> 第二十三条　市人民政府交通运输部门负责对通过水源保护区边界公路危险品运输车辆的监管；负责设立、维修本路段的标志及安全设施。

[第 23 条 · 全文 · 查看 Lean 形式化](白山市西北岔水库饮用水水源保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市交通运输部门监管通过保护区边界公路的危险品运输车，并负责该路段标志和安全设施设立维护。 -/
def waterBoundaryTransportDuty23 (cityTransportDepartment boundaryRoad dangerousGoodsVehicle : Bool) : Bool := cityTransportDepartment && boundaryRoad && dangerousGoodsVehicle
theorem waterBoundaryTransportDuty23Positive : waterBoundaryTransportDuty23 true true true = true := rfl
example : waterBoundaryTransportDuty23 true true true = true := rfl
example : waterBoundaryTransportDuty23 true false true = false := rfl
def boundaryRoadFacilities23 (cityTransportDepartment boundaryRoad : Bool) : Bool :=
  cityTransportDepartment && boundaryRoad
example : boundaryRoadFacilities23 true true = true := rfl
example : boundaryRoadFacilities23 false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [白山市人民代表大会及其常务委员会立法条例](原文/白山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录14205.lean#L11) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 4 条 · 可选行为记录](条文补录9901.lean#L12) · [第 5 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 8 条 · 派员职责核对](条文补录2801.lean#L13) · [第 9 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 11 条 · 过半数](条文补录101.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L14) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 报告报送要求](条文补录2401.lean#L11) · [第 22 条 · 数量下限](条文补录101.lean#L26) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 过半数](条文补录101.lean#L38) · [第 27 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 31 条 · 决定审批主体](条文补录2201.lean#L12) · [第 32 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 33 条 · 过半数](条文补录101.lean#L53) · [第 34 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 35 条 · 直接负责事项](条文补录801.lean#L11) · [第 36 条 · 阶段义务](条文补录501.lean#L28) · [37](白山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L12) · [第 39 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 40 条 · 报告报送要求](条文补录2401.lean#L24) · [第 41 条 · 主体许可行为](条文补录901.lean#L12) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 43 条 · 条件义务](条文补录401.lean#L41) · [44](白山市人民代表大会及其常务委员会立法条例.lean#L35) · [第 45 条 · 何时开始施行](条文补录14201.lean#L14) |
| [白山市养犬管理条例](原文/白山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14202.lean#L11) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 11 条 · 工作日数余量](条文补录001.lean#L27) · [第 12 条 · 全部条件](条文补录001.lean#L41) · [第 13 条 · 分项义务](条文补录301.lean#L14) · [第 14 条 · 工作日数余量](条文补录001.lean#L58) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 16 条 · 期限余量](数值规则.lean#L24) · [第 17 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 工作日数余量](条文补录001.lean#L72) · [第 19 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [20](白山市养犬管理条例.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 分项义务](条文补录301.lean#L34) · [第 24 条 · 条件义务](条文补录401.lean#L54) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 26 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 28 条 · 说明与告知内容核对](条文补录3001.lean#L12) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 30 条 · 层级履行核对](条文补录4701.lean#L13) · [31](白山市养犬管理条例.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L90) · [第 33 条 · 罚款区间](条文补录001.lean#L103) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 35 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 36 条 · 罚款区间](条文补录001.lean#L124) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L13) · [38](白山市养犬管理条例.lean#L63) · [第 39 条 · 何时开始施行](条文补录001.lean#L137) |
| [白山市农村人居环境治理条例](原文/白山市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L67) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L30) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L34) · [第 10 条 · 会同办理](条文补录1201.lean#L13) · [第 11 条 · 标准规范核对](条文补录1401.lean#L13) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 清单许可适用](条文补录2001.lean#L13) · [第 14 条 · 列举事项的分项归属](条文补录14203.lean#L12) · [第 15 条 · 并列义务](条文补录401.lean#L80) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 禁止行为](条文补录001.lean#L150) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 25 条 · 并列行为核对](条文补录2301.lean#L26) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 明示途径核对](条文补录2701.lean#L25) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 29 条 · 分项义务](条文补录301.lean#L74) · [30](白山市农村人居环境治理条例.lean#L11) · [第 31 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 32 条 · 统筹推进职责核对](条文补录2801.lean#L26) · [第 33 条 · 规定要求核对](条文补录1401.lean#L26) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 36 条 · 罚款区间](条文补录001.lean#L170) · [第 37 条 · 罚款区间](数值规则.lean#L37) · [第 38 条 · 罚款区间](条文补录001.lean#L183) · [第 39 条 · 罚款区间](条文补录001.lean#L196) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L209) |
| [白山市城市供水管理条例](原文/白山市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 组织职责核对](条文补录2801.lean#L39) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [7](白山市城市供水管理条例.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 分句条件禁止](条文补录601.lean#L14) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L45) · [第 14 条 · 义务](行为规范001.lean#L49) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 分句条件义务](条文补录601.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L53) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 22 条 · 办理场合与履行记录](条文补录10701.lean#L12) · [第 23 条 · 分项禁止](条文补录301.lean#L93) · [第 24 条 · 义务](行为规范001.lean#L57) · [第 25 条 · 立即办理](条文补录1201.lean#L26) · [第 26 条 · 制定编制主体](条文补录2201.lean#L25) · [第 27 条 · 罚款区间](条文补录001.lean#L222) · [第 28 条 · 罚款区间](数值规则.lean#L50) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 转引依据与办理记录](条文补录14204.lean#L10) · [第 32 条 · 何时开始施行](条文补录001.lean#L244) |
| [白山市城市建筑外立面管理条例](原文/白山市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 阶段义务](条文补录501.lean#L54) · [第 5 条 · 并列原则核对](条文补录1401.lean#L52) · [第 6 条 · 并列原则核对](条文补录1401.lean#L65) · [第 7 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 8 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [10](白山市城市建筑外立面管理条例.lean#L38) · [第 11 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [14](白山市城市建筑外立面管理条例.lean#L11) · [第 15 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 16 条 · 罚款区间](数值规则.lean#L67) · [第 17 条 · 同版引条前件](条文补录10201.lean#L12) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 19 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 20 条 · 何时开始施行](条文补录001.lean#L257) |
| [白山市城市户外广告和招牌设置管理条例](原文/白山市城市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 义务](行为规范001.lean#L64) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L68) · [第 8 条 · 义务](行为规范001.lean#L72) · [第 9 条 · 条件下的两项禁止](条文补录601.lean#L53) · [第 10 条 · 数量上限](条文补录101.lean#L66) · [第 11 条 · 数量上限](条文补录101.lean#L77) · [12](白山市城市户外广告和招牌设置管理条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L119) · [第 14 条 · 分项义务](条文补录301.lean#L114) · [15](白山市城市户外广告和招牌设置管理条例.lean#L36) · [第 16 条 · 立即办理](条文补录1201.lean#L39) · [第 17 条 · 及时办理](条文补录1201.lean#L52) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L76) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 21 条 · 协助职责核对](条文补录2801.lean#L52) · [第 22 条 · 罚款区间](条文补录001.lean#L270) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 罚款区间](数值规则.lean#L80) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L284) |
| [白山市城市环境卫生责任区管理条例](原文/白山市城市环境卫生责任区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L83) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 并列原则核对](条文补录1401.lean#L91) · [8](白山市城市环境卫生责任区管理条例.lean#L11) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L87) · [第 11 条 · 义务](行为规范001.lean#L91) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 及时办理](条文补录1201.lean#L78) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 逐项权利核对](条文补录4301.lean#L28) · [16](白山市城市环境卫生责任区管理条例.lean#L26) · [第 17 条 · 并列两项任务](条文补录1101.lean#L26) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 可选办理方式](条文补录3101.lean#L26) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 23 条 · 罚款区间](数值规则.lean#L93) · [第 24 条 · 赔偿和致损归属核对](条文补录13701.lean#L11) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L297) |
| [白山市城市管理行政执法条例](原文/白山市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125) | 33 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L133) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L98) · [第 6 条 · 分句条件义务](条文补录601.lean#L92) · [7](白山市城市管理行政执法条例.lean#L11) · [第 8 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 9 条 · 直接负责事项](条文补录801.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L102) · [第 11 条 · 义务](行为规范001.lean#L106) · [第 12 条 · 义务](行为规范001.lean#L110) · [第 13 条 · 义务](行为规范001.lean#L114) · [第 14 条 · 清单许可适用](条文补录2001.lean#L27) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [第 17 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 19 条 · 义务](行为规范001.lean#L118) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L122) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 24 条 · 义务](行为规范001.lean#L126) · [第 25 条 · 义务](行为规范001.lean#L130) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L134) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 29 条 · 义务](行为规范001.lean#L138) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 31 条 · 任一情形](条文补录001.lean#L310) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 33 条 · 何时开始施行](条文补录001.lean#L329) |
| [白山市城市绿化管理条例](原文/白山市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 社会公开](条文补录1201.lean#L104) · [第 9 条 · 组织活动](条文补录1701.lean#L38) · [第 10 条 · 规定要求核对](条文补录1401.lean#L104) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 鼓励事项](条文补录1501.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L145) · [14](白山市城市绿化管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L149) · [第 16 条 · 禁止](行为规范001.lean#L153) · [第 17 条 · 条件义务](条文补录401.lean#L132) · [第 18 条 · 分句条件义务](条文补录601.lean#L118) · [第 19 条 · 禁止](行为规范001.lean#L157) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 21 条 · 禁止行为](条文补录001.lean#L342) · [22](白山市城市绿化管理条例.lean#L49) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 24 条 · 倍数罚款](条文补录101.lean#L88) · [第 25 条 · 罚款区间](数值规则.lean#L107) · [第 26 条 · 罚款区间](条文补录001.lean#L363) · [第 27 条 · 罚款区间](条文补录001.lean#L376) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 何时开始施行](条文补录001.lean#L394) |
| [白山市室外公共体育设施管理条例](原文/白山市室外公共体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L151) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 并列义务](条文补录401.lean#L145) · [第 7 条 · 标准规范核对](条文补录1401.lean#L117) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 期限余量](数值规则.lean#L120) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 12 条 · 义务](行为规范001.lean#L164) · [第 13 条 · 义务](行为规范001.lean#L168) · [14](白山市室外公共体育设施管理条例.lean#L11) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L78) · [20](白山市室外公共体育设施管理条例.lean#L22) |
| [白山市居民住宅区消防安全管理条例](原文/白山市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L168) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 及时办理](条文补录1201.lean#L117) · [6](白山市居民住宅区消防安全管理条例.lean#L11) · [7](白山市居民住宅区消防安全管理条例.lean#L27) · [第 8 条 · 并列三项任务](条文补录1101.lean#L39) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [10](白山市居民住宅区消防安全管理条例.lean#L48) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [12](白山市居民住宅区消防安全管理条例.lean#L59) · [第 13 条 · 条件义务](条文补录401.lean#L184) · [14](白山市居民住宅区消防安全管理条例.lean#L71) · [15](白山市居民住宅区消防安全管理条例.lean#L82) · [16](白山市居民住宅区消防安全管理条例.lean#L93) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [18](白山市居民住宅区消防安全管理条例.lean#L104) · [第 19 条 · 罚款区间](条文补录001.lean#L407) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 21 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [22](施行日期.lean#L1) |
| [白山市市政设施管理条例](原文/白山市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L175) · [第 9 条 · 必经手续要求](条文补录3501.lean#L13) · [10](白山市市政设施管理条例.lean#L11) · [第 11 条 · 分句条件禁止](条文补录601.lean#L144) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L73) · [第 17 条 · 协调关系核对](条文补录2701.lean#L51) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 19 条 · 禁止行为](条文补录001.lean#L420) · [20](白山市市政设施管理条例.lean#L30) · [第 21 条 · 条件义务](条文补录401.lean#L210) · [第 22 条 · 分句条件义务](条文补录601.lean#L157) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L179) · [第 25 条 · 原则适用核对](条文补录3801.lean#L40) · [第 26 条 · 立即办理](条文补录1201.lean#L130) · [第 27 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 28 条 · 禁止行为](条文补录001.lean#L437) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 30 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 31 条 · 禁止行为](条文补录001.lean#L455) · [第 32 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 33 条 · 禁止行为](条文补录001.lean#L475) · [第 34 条 · 条件义务](条文补录401.lean#L223) · [第 35 条 · 罚款区间](条文补录001.lean#L493) · [第 36 条 · 罚款区间](数值规则.lean#L133) · [第 37 条 · 同版引条前件](条文补录10201.lean#L30) · [第 38 条 · 罚款区间](条文补录001.lean#L506) · [第 39 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 40 条 · 何时开始施行](条文补录001.lean#L519) |
| [白山市文明行为促进条例](原文/白山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L184) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 鼓励事项](条文补录1501.lean#L54) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [12](白山市文明行为促进条例.lean#L11) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 17 条 · 清单义务适用](条文补录2001.lean#L69) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [20](白山市文明行为促进条例.lean#L43) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [第 23 条 · 鼓励事项](条文补录1501.lean#L82) · [第 24 条 · 组织开展职责核对](条文补录2801.lean#L78) · [第 25 条 · 并列义务](条文补录401.lean#L236) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L51) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 33 条 · 何时开始施行](条文补录001.lean#L545) |
| [白山市杨靖宇将军殉国地保护条例](原文/白山市杨靖宇将军殉国地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 义务](行为规范001.lean#L197) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 9 条 · 义务](行为规范001.lean#L201) · [10](白山市杨靖宇将军殉国地保护条例.lean#L37) · [第 11 条 · 禁止行为](条文补录001.lean#L558) · [第 12 条 · 禁止行为](条文补录001.lean#L578) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [14](白山市杨靖宇将军殉国地保护条例.lean#L65) · [第 15 条 · 协调关系核对](条文补录2701.lean#L64) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 18 条 · 义务](行为规范001.lean#L205) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L91) · [20](白山市杨靖宇将军殉国地保护条例.lean#L11) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L209) · [第 23 条 · 办理程度核对](条文补录2501.lean#L52) · [第 24 条 · 罚款区间](数值规则.lean#L160) · [第 25 条 · 罚款区间](条文补录001.lean#L594) · [第 26 条 · 罚款区间](条文补录001.lean#L609) · [第 27 条 · 罚款区间](条文补录001.lean#L622) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 责任转致核对](条文补录3301.lean#L68) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 31 条 · 何时开始施行](条文补录001.lean#L635) |
| [白山市浑江流域水环境保护条例](原文/白山市浑江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 许可条件与方式](条文补录2101.lean#L116) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 条件权利行使](条文补录901.lean#L25) · [第 10 条 · 并列义务](条文补录401.lean#L249) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 及时办理](条文补录1201.lean#L143) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [14](白山市浑江流域水环境保护条例.lean#L11) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 16 条 · 公示公开要求](条文补录2401.lean#L37) · [第 17 条 · 层级履行核对](条文补录4701.lean#L88) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [第 21 条 · 并列义务](条文补录401.lean#L275) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L220) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L224) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 并列义务](条文补录401.lean#L288) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 31 条 · 编制文件](条文补录1601.lean#L129) · [第 32 条 · 层级履行核对](条文补录4701.lean#L118) · [33](白山市浑江流域水环境保护条例.lean#L43) · [第 34 条 · 罚款区间](条文补录001.lean#L648) · [第 35 条 · 罚款区间](条文补录001.lean#L661) · [第 36 条 · 罚款区间](条文补录001.lean#L675) · [第 37 条 · 罚款区间](数值规则.lean#L173) · [第 38 条 · 罚款区间](条文补录001.lean#L688) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 40 条 · 何时开始施行](条文补录001.lean#L701) |
| [白山市燃放烟花爆竹管理条例](原文/白山市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156) | 17 | [1](白山市燃放烟花爆竹管理条例.lean#L11) · [2](白山市燃放烟花爆竹管理条例.lean#L22) · [3](白山市燃放烟花爆竹管理条例.lean#L35) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [5](白山市燃放烟花爆竹管理条例.lean#L46) · [6](白山市燃放烟花爆竹管理条例.lean#L58) · [7](白山市燃放烟花爆竹管理条例.lean#L78) · [8](白山市燃放烟花爆竹管理条例.lean#L93) · [9](白山市燃放烟花爆竹管理条例.lean#L107) · [10](白山市燃放烟花爆竹管理条例.lean#L118) · [第 11 条 · 禁止行为](条文补录001.lean#L727) · [第 12 条 · 未满周岁](条文补录101.lean#L102) · [第 13 条 · 分句条件义务](条文补录601.lean#L183) · [第 14 条 · 罚款区间](数值规则.lean#L186) · [第 15 条 · 责任转致核对](条文补录3301.lean#L96) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L195) · [17](白山市燃放烟花爆竹管理条例.lean#L129) |
| [白山市生态文明建设促进条例](原文/白山市生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L242) · [第 6 条 · 并列三项任务](条文补录1101.lean#L91) · [第 7 条 · 编制文件](条文补录1601.lean#L142) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 组织实施事项](条文补录1701.lean#L77) · [第 10 条 · 办理程度核对](条文补录2501.lean#L104) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 各级职责](条文补录701.lean#L79) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 14 条 · 层级履行核对](条文补录4701.lean#L133) · [第 15 条 · 依规办理核对](条文补录3801.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L246) · [第 17 条 · 并列原则核对](条文补录1401.lean#L156) · [第 18 条 · 条件义务](条文补录401.lean#L314) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 21 条 · 并列两项任务](条文补录1101.lean#L104) · [22](白山市生态文明建设促进条例.lean#L11) · [23](白山市生态文明建设促进条例.lean#L32) · [第 24 条 · 并列三项任务](条文补录1101.lean#L117) · [第 25 条 · 并列五项任务](条文补录1101.lean#L130) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 27 条 · 层级履行核对](条文补录4701.lean#L148) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 32 条 · 并列三项任务](条文补录1101.lean#L143) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 34 条 · 义务](行为规范001.lean#L250) · [第 35 条 · 义务](行为规范001.lean#L254) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 37 条 · 逐年办理](条文补录1201.lean#L156) · [第 38 条 · 主体权利行使](条文补录901.lean#L38) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 41 条 · 何时开始施行](条文补录001.lean#L745) |
| [白山市石人血泪山保护条例](原文/白山市石人血泪山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 职责分工事项](条文补录801.lean#L176) · [第 5 条 · 协助职责核对](条文补录2801.lean#L130) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L261) · [10](白山市石人血泪山保护条例.lean#L11) · [第 11 条 · 禁止行为](条文补录001.lean#L758) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 13 条 · 立即办理](条文补录1201.lean#L182) · [第 14 条 · 禁止行为](条文补录001.lean#L777) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 18 条 · 义务](行为规范001.lean#L265) · [第 19 条 · 加强工作](条文补录1701.lean#L103) · [第 20 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L269) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 23 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 24 条 · 同版引条前件](条文补录10201.lean#L48) · [第 25 条 · 罚款区间](数值规则.lean#L202) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 27 条 · 何时开始施行](条文补录001.lean#L793) |
| [白山市西北岔水库饮用水水源保护条例](原文/白山市西北岔水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L276) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L280) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 9 条 · 普遍禁止](条文补录701.lean#L92) · [第 10 条 · 标准规范核对](条文补录1401.lean#L182) · [第 11 条 · 禁止行为](条文补录001.lean#L806) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 13 条 · 明示途径核对](条文补录2701.lean#L77) · [第 14 条 · 禁止行为](条文补录001.lean#L824) · [15](白山市西北岔水库饮用水水源保护条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L284) · [第 17 条 · 组织活动](条文补录1701.lean#L116) · [第 18 条 · 义务](行为规范001.lean#L288) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 20 条 · 条件义务](条文补录401.lean#L327) · [第 21 条 · 如实提供](条文补录1201.lean#L195) · [第 22 条 · 明示途径核对](条文补录2701.lean#L90) · [23](白山市西北岔水库饮用水水源保护条例.lean#L45) · [第 24 条 · 直接负责事项](条文补录801.lean#L206) · [第 25 条 · 罚款区间](条文补录001.lean#L841) · [第 26 条 · 罚款区间](条文补录001.lean#L854) · [第 27 条 · 责令事项核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L867) · [第 29 条 · 罚款区间](数值规则.lean#L215) · [第 30 条 · 罚款区间](条文补录001.lean#L882) · [第 31 条 · 罚款区间](条文补录001.lean#L895) · [第 32 条 · 列举情形之一](条文补录301.lean#L252) · [第 33 条 · 何时开始施行](条文补录14201.lean#L31) |
| [白山市文明祭祀条例](原文/白山市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475) | 12 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 5 条 · 义务](行为规范001.lean#L186) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L190) · [第 8 条 · 按项核对明列禁止](条文补录9301.lean#L63) · [第 9 条 · 罚款区间](数值规则.lean#L146) · [第 10 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 12 条 · 何时开始施行](条文补录001.lean#L532) |
| [白山市海绵城市建设管理条例](原文/白山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L200) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 并列三项任务](条文补录1101.lean#L65) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 6 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 组织活动](条文补录1701.lean#L64) · [第 9 条 · 依规办理核对](条文补录3801.lean#L82) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 12 条 · 办理程度核对](条文补录2501.lean#L91) · [第 13 条 · 分项义务](条文补录301.lean#L217) · [第 14 条 · 并列义务](条文补录401.lean#L301) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 16 条 · 义务](行为规范001.lean#L231) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 禁止](行为规范001.lean#L235) · [第 19 条 · 责任转致核对](条文补录3301.lean#L82) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 21 条 · 何时开始施行](条文补录001.lean#L714) |
| [白山市餐厨垃圾管理条例](原文/白山市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 普遍禁止](条文补录701.lean#L105) · [第 7 条 · 分项义务](条文补录301.lean#L274) · [第 8 条 · 清单义务适用](条文补录2001.lean#L83) · [第 9 条 · 清单义务适用](条文补录2001.lean#L97) · [第 10 条 · 主体许可行为](条文补录901.lean#L51) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 13 条 · 提前量](条文补录101.lean#L113) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 罚款区间](数值规则.lean#L228) · [第 17 条 · 罚款区间](条文补录001.lean#L909) · [第 18 条 · 罚款区间](条文补录001.lean#L926) · [第 19 条 · 罚款区间](条文补录001.lean#L943) · [第 20 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 22 条 · 何时开始施行](条文补录001.lean#L956) |
