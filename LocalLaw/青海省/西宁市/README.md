# 西宁市地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 38 件**　共归档 38 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,446 / 1,446 个可计条号，其中 1,409 条涉及具体规则，另有 37 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [西宁市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f)

索引公布日 2024-04-02，施行日 2024-04-02。

> 第四十条　地方性法规的修改和废止程序，适用第三章、第四章的有关规定。

[第 40 条 · 全文 · 查看 Lean 形式化](西宁市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地方性法规修改和废止程序适用第三、四章的有关规定。 -/
def amendmentProcedureApplies40 (localRegulation amendment repeal relevantChapterThreeAndFour : Bool) : Bool := localRegulation && (amendment || repeal) && relevantChapterThreeAndFour
theorem amendmentProcedureApplies40Positive : amendmentProcedureApplies40 true true false true = true := rfl
example : amendmentProcedureApplies40 true true false true = true := rfl
example : amendmentProcedureApplies40 true false false true = false := rfl
```

</details>

### [西宁市全民义务植树条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e)

索引公布日 2021-08-18，施行日 2021-09-01。

> 第十四条　单位义务植树工作纳入年度目标责任制考核内容。

[第 14 条 · 单位义务植树工作的考核归属 · 查看 Lean 形式化](西宁市全民义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位义务植树工作的考核归属。单位义务植树工作纳入年度目标责任制考核。 -/
inductive AssessmentItem where
  | unitObligatoryTreePlanting | other
  deriving DecidableEq

def includesUnitTreePlanting (items : List AssessmentItem) : Bool :=
  items.contains .unitObligatoryTreePlanting

theorem omittedPlantingFailsAssessmentRequirement
    (items : List AssessmentItem) (omitted : AssessmentItem.unitObligatoryTreePlanting ∉ items) :
    includesUnitTreePlanting items = false := by
  simpa [includesUnitTreePlanting] using omitted

example : includesUnitTreePlanting [.other, .unitObligatoryTreePlanting] = true := by decide
example : includesUnitTreePlanting [.other] = false := by decide
```

</details>

### [西宁市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f)

索引公布日 2019-12-20，施行日 2020-03-01。

> 第一条　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据《中华人民共和国治安管理处罚法》《中华人民共和国动物防疫法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 养犬管理的公共秩序和市容环境卫生目的 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理的公共秩序和市容环境卫生目的。养犬管理的公共秩序和市容环境卫生目的以原文明示的两项条件合取判定。 -/
def dogKeepingPublicAims (publicOrder urbanSanitation : Bool) : Bool :=
  publicOrder && urbanSanitation

theorem dogKeepingPublicAimsCharacterization (publicOrder urbanSanitation : Bool) :
    dogKeepingPublicAims publicOrder urbanSanitation = true ↔ publicOrder = true ∧ urbanSanitation = true := by
  cases publicOrder <;> cases urbanSanitation <;> decide

example : dogKeepingPublicAims true true = true := by decide
example : dogKeepingPublicAims true false = false := by decide
```

</details>

> 第八条　任何单位和个人对于违法养犬行为，有权进行监督，可以通过12345、110电话和在线政务服务平台进行举报或者投诉，相关部门接到举报或者投诉后应当及时登记并处理，并将处理情况告知举报人、投诉人，接到举报的部门应当对举报人的相关信息予以保密。
> 2.  管理与监督

[第 8 条 · 有关部门收到违法养犬举报或投诉后的登记处理与告知 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门收到违法养犬举报或投诉后的登记处理与告知。有关部门收到违法养犬举报或投诉后的登记处理与告知以原文明示的两项条件合取判定。 -/
def reportHandlingComplete (registeredAndHandledPromptly notifiedSubmitter : Bool) : Bool :=
  registeredAndHandledPromptly && notifiedSubmitter

theorem reportHandlingCompleteCharacterization (registeredAndHandledPromptly notifiedSubmitter : Bool) :
    reportHandlingComplete registeredAndHandledPromptly notifiedSubmitter = true ↔ registeredAndHandledPromptly = true ∧ notifiedSubmitter = true := by
  cases registeredAndHandledPromptly <;> cases notifiedSubmitter <;> decide

example : reportHandlingComplete true true = true := by decide
example : reportHandlingComplete true false = false := by decide
```

</details>

> 第十二条　卫生健康主管部门应当履行下列职责：
> （一）负责狂犬病等疾病的预防知识宣传；
> （二）监测人患狂犬病等疫情；
> （三）做好狂犬病病毒暴露者的预防接种及诊治工作；
> （四）法律、法规规定的其他职责。

[第 12 条 · 第（一）项及第（四）项的行政职责：预防知识宣传与其他法定职责 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项及第（四）项的行政职责：预防知识宣传与其他法定职责。第（一）项及第（四）项的行政职责：预防知识宣传与其他法定职责以原文明示的两项条件合取判定。 -/
def healthAuthorityAdministrativeDuties (preventionEducationProvided otherStatutoryDutiesFulfilled : Bool) : Bool :=
  preventionEducationProvided && otherStatutoryDutiesFulfilled

theorem healthAuthorityAdministrativeDutiesCharacterization (preventionEducationProvided otherStatutoryDutiesFulfilled : Bool) :
    healthAuthorityAdministrativeDuties preventionEducationProvided otherStatutoryDutiesFulfilled = true ↔ preventionEducationProvided = true ∧ otherStatutoryDutiesFulfilled = true := by
  cases preventionEducationProvided <;> cases otherStatutoryDutiesFulfilled <;> decide

example : healthAuthorityAdministrativeDuties true true = true := by decide
example : healthAuthorityAdministrativeDuties true false = false := by decide
```

</details>

> 第十六条　犬只出生满三个月或者狂犬病免疫有效期届满前，养犬人应当将犬只送农业农村主管部门设置或者委托的犬只免疫点、动物诊疗机构进行狂犬病疫苗免疫接种，取得犬只免疫证明。

[第 16 条 · 免疫证明所涉行政凭据：指定或受托机构与取得免疫证明 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明所涉行政凭据：指定或受托机构与取得免疫证明。免疫证明所涉行政凭据：指定或受托机构与取得免疫证明以原文明示的两项条件合取判定。 -/
def dogCertificateDocumented (officialOrEntrustedLocation certificateObtained : Bool) : Bool :=
  officialOrEntrustedLocation && certificateObtained

theorem dogCertificateDocumentedCharacterization (officialOrEntrustedLocation certificateObtained : Bool) :
    dogCertificateDocumented officialOrEntrustedLocation certificateObtained = true ↔ officialOrEntrustedLocation = true ∧ certificateObtained = true := by
  cases officialOrEntrustedLocation <;> cases certificateObtained <;> decide

example : dogCertificateDocumented true true = true := by decide
example : dogCertificateDocumented true false = false := by decide
```

</details>

> 第二十条　公安机关在收到养犬登记申办材料后，当场作出决定，对符合条件的，予以登记，核发犬牌、犬证;不符合条件的，不予登记，并说明理由。
> 推行电子芯片与二维码犬牌管理。

[第 20 条 · 公安机关符合条件时的登记发证与现场决定 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关符合条件时的登记发证与现场决定。公安机关符合条件时的登记发证与现场决定以原文明示的两项条件合取判定。 -/
def eligibleRegistrationCompleted (decisionOnReceipt registeredAndBothDocumentsIssued : Bool) : Bool :=
  decisionOnReceipt && registeredAndBothDocumentsIssued

theorem eligibleRegistrationCompletedCharacterization (decisionOnReceipt registeredAndBothDocumentsIssued : Bool) :
    eligibleRegistrationCompleted decisionOnReceipt registeredAndBothDocumentsIssued = true ↔ decisionOnReceipt = true ∧ registeredAndBothDocumentsIssued = true := by
  cases decisionOnReceipt <;> cases registeredAndBothDocumentsIssued <;> decide

example : eligibleRegistrationCompleted true true = true := by decide
example : eligibleRegistrationCompleted true false = false := by decide
```

</details>

> 第二十四条　除盲人携带导盲犬和肢体重残人携带扶助犬外，下列单位和场所禁止携带犬只进入：
> （一）机关、公共服务场所、医疗机构、学校、幼儿园、少年儿童活动场所；
> （二）商场、超市、餐饮场所、候车（机）室等人员密集区域；
> （三）封闭式旅游景区、公园、广场、公共水域等区域；
> （四）影剧院、博物馆、图书馆、展览馆、体育场（馆）、歌舞厅、游乐场等公共文化娱乐场所；
> （五）文物保护单位、宗教活动场所；
> （六）公共交通工具。
> 养犬人将犬只装入犬袋（笼），并征得驾驶员同意搭乘出租汽车的，不受前款第六项规定的限制。前款规定以外的单位和场所经营者或者管理者可以根据需要决定是否禁止携带犬只进入其管理场所。
> 禁止犬只进入的单位和场所，其经营者或者管理者应当在入口处设置明显的禁入标识，并对养犬人携带犬只进入的行为履行劝阻责任，对不听劝阻拒不离开的，向公安机关举报。

[第 24 条 · 出租汽车例外必须同时装袋或入笼及征得驾驶员同意 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租汽车例外必须同时装袋或入笼及征得驾驶员同意。出租汽车例外必须同时装袋或入笼及征得驾驶员同意以原文明示的两项条件合取判定。 -/
def taxiCarriageException (baggedOrCaged driverConsents : Bool) : Bool :=
  baggedOrCaged && driverConsents

theorem taxiCarriageExceptionCharacterization (baggedOrCaged driverConsents : Bool) :
    taxiCarriageException baggedOrCaged driverConsents = true ↔ baggedOrCaged = true ∧ driverConsents = true := by
  cases baggedOrCaged <;> cases driverConsents <;> decide

example : taxiCarriageException true true = true := by decide
example : taxiCarriageException true false = false := by decide
```

</details>

> 第二十五条　市、县（区）人民政府在举办重大活动期间，可以临时划定禁止携带犬只进入的区域。

[第 25 条 · 市县区人民政府重大活动期间临时划定禁入区域的权限条件 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县区人民政府重大活动期间临时划定禁入区域的权限条件。市县区人民政府重大活动期间临时划定禁入区域的权限条件以原文明示的两项条件合取判定。 -/
def temporaryDogExclusionAuthorized (cityCountyOrDistrictGovernment duringMajorEvent : Bool) : Bool :=
  cityCountyOrDistrictGovernment && duringMajorEvent

theorem temporaryDogExclusionAuthorizedCharacterization (cityCountyOrDistrictGovernment duringMajorEvent : Bool) :
    temporaryDogExclusionAuthorized cityCountyOrDistrictGovernment duringMajorEvent = true ↔ cityCountyOrDistrictGovernment = true ∧ duringMajorEvent = true := by
  cases cityCountyOrDistrictGovernment <;> cases duringMajorEvent <;> decide

example : temporaryDogExclusionAuthorized true true = true := by decide
example : temporaryDogExclusionAuthorized true false = false := by decide
```

</details>

> 第二十九条　从事犬只饲养、经营、运输、诊疗等活动的单位和个人发现犬只染疫或者疑似染疫的，应当立即向当地农业农村主管部门和公安机关报告，不得转移、出售和屠宰犬只。

[第 29 条 · 向主管部门和公安机关同时报告的行政流转 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向主管部门和公安机关同时报告的行政流转。向主管部门和公安机关同时报告的行政流转以原文明示的两项条件合取判定。 -/
def dogIncidentReportDelivered (reportedToAgricultureAuthority reportedToPolice : Bool) : Bool :=
  reportedToAgricultureAuthority && reportedToPolice

theorem dogIncidentReportDeliveredCharacterization (reportedToAgricultureAuthority reportedToPolice : Bool) :
    dogIncidentReportDelivered reportedToAgricultureAuthority reportedToPolice = true ↔ reportedToAgricultureAuthority = true ∧ reportedToPolice = true := by
  cases reportedToAgricultureAuthority <;> cases reportedToPolice <;> decide

example : dogIncidentReportDelivered true true = true := by decide
example : dogIncidentReportDelivered true false = false := by decide
```

</details>

> 第三十条　市、县人民政府应当统筹规划动物和动物产品无害化处理场所。
> 犬只在饲养、收容过程中死亡的，养犬人、犬只收容场所应当按照动物防疫相关规定，将犬尸送至无害化处理场所进行处理，不得自行掩埋或者抛弃。

[第 30 条 · 市县政府统筹规划的场所覆盖动物和动物产品 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府统筹规划的场所覆盖动物和动物产品。市县政府统筹规划的场所覆盖动物和动物产品以原文明示的两项条件合取判定。 -/
def disposalPlanningCoverage (coversAnimals coversAnimalProducts : Bool) : Bool :=
  coversAnimals && coversAnimalProducts

theorem disposalPlanningCoverageCharacterization (coversAnimals coversAnimalProducts : Bool) :
    disposalPlanningCoverage coversAnimals coversAnimalProducts = true ↔ coversAnimals = true ∧ coversAnimalProducts = true := by
  cases coversAnimals <;> cases coversAnimalProducts <;> decide

example : disposalPlanningCoverage true true = true := by decide
example : disposalPlanningCoverage true false = false := by decide
```

</details>

> 第三十一条　市、县（区）人民政府应当设立犬只收容所，支持和鼓励社会组织和个人依法设立犬只收容所，犬只收容所应当符合动物防疫的条件。
> 犬只收容所收容下列犬只：
> （一）走失犬只；
> （二）无主犬只；
> （三）养犬人送交的犬只；
> （四）没收的犬只。
> 犬只收容所可以进行犬只的收留、领养工作，不得开展犬只经营活动。
> 农业农村主管部门应当对收容的犬只进行疫苗接种、疫病防治和检疫。

[第 31 条 · 市县区政府设立收容所与支持社会主体依法设立 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县区政府设立收容所与支持社会主体依法设立。市县区政府设立收容所与支持社会主体依法设立以原文明示的两项条件合取判定。 -/
def shelterAdministrationComplete (governmentSheltersEstablished lawfulCommunityEstablishmentSupported : Bool) : Bool :=
  governmentSheltersEstablished && lawfulCommunityEstablishmentSupported

theorem shelterAdministrationCompleteCharacterization (governmentSheltersEstablished lawfulCommunityEstablishmentSupported : Bool) :
    shelterAdministrationComplete governmentSheltersEstablished lawfulCommunityEstablishmentSupported = true ↔ governmentSheltersEstablished = true ∧ lawfulCommunityEstablishmentSupported = true := by
  cases governmentSheltersEstablished <;> cases lawfulCommunityEstablishmentSupported <;> decide

example : shelterAdministrationComplete true true = true := by decide
example : shelterAdministrationComplete true false = false := by decide
```

</details>

> 第三十六条　违反本条例规定，养犬人未经登记擅自养犬的，由公安机关责令限期改正;逾期不改正的，没收犬只，处以每只一千元罚款。

[第 36 条 · 未经登记养犬逾期不改正的按只罚款 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经登记养犬逾期不改正的按只罚款。未经登记养犬逾期不改正的按只罚款按原文规定的数值、条件或责任类型判定。 -/
def unregisteredDogFine (overdue : Bool) (count : Nat) : Nat :=
  if overdue then count * 1000 else 0

theorem unregisteredDogFineRule (count : Nat) : unregisteredDogFine true count = count * 1000 := by
  rfl

example : unregisteredDogFine true 3 = 3000 := by decide
example : unregisteredDogFine false 3 = 0 := by decide
```

</details>

> 第三十七条　违反本条例规定，个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收超养犬只，每超养一只并处以一千元罚款。

[第 37 条 · 个人逾期不改正超养时仅按超养犬只计罚 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人逾期不改正超养时仅按超养犬只计罚。个人逾期不改正超养时仅按超养犬只计罚按原文规定的数值、条件或责任类型判定。 -/
def excessDogFine (overdue : Bool) (kept limit : Nat) : Nat :=
  if overdue then (kept - limit) * 1000 else 0

theorem excessDogFineRule (kept limit : Nat) : excessDogFine true kept limit = (kept - limit) * 1000 := by
  rfl

example : excessDogFine true 3 1 = 2000 := by decide
example : excessDogFine true 1 3 = 0 := by decide
```

</details>

> 第三十八条　违反本条例规定，个人饲养烈性犬只、大型犬只的，由公安机关处以每只一千元罚款，责令限期改正；逾期不改正的，没收犬只。
> 违反本条例规定，个人携带烈性犬只、大型犬只进入城市市区和县人民政府所在城镇内的，由公安机关处以每只一千元罚款，责令改正；拒不改正的，没收犬只。

[第 38 条 · 第（一）款对违法饲养烈性犬或大型犬责令限期改正后逾期没收 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L211)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）款对违法饲养烈性犬或大型犬责令限期改正后逾期没收。第（一）款对违法饲养烈性犬或大型犬责令限期改正后逾期没收以原文明示的两项条件合取判定。 -/
def prohibitedKeepingConfiscation (prohibitedKeeping correctionDeadlineMissed : Bool) : Bool :=
  prohibitedKeeping && correctionDeadlineMissed

theorem prohibitedKeepingConfiscationCharacterization (prohibitedKeeping correctionDeadlineMissed : Bool) :
    prohibitedKeepingConfiscation prohibitedKeeping correctionDeadlineMissed = true ↔ prohibitedKeeping = true ∧ correctionDeadlineMissed = true := by
  cases prohibitedKeeping <;> cases correctionDeadlineMissed <;> decide

example : prohibitedKeepingConfiscation true true = true := by decide
example : prohibitedKeepingConfiscation true false = false := by decide
```

</details>

> 第三十九条　违反本条例规定，养犬人未按期办理延续登记、补证、注销手续的，由公安机关责令限期办理;逾期未办理的，由公安机关没收犬只，并处以二百元罚款。

[第 39 条 · 经责令限期办理延续登记、补证或注销手续而逾期的罚款 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经责令限期办理延续登记、补证或注销手续而逾期的罚款。经责令限期办理延续登记、补证或注销手续而逾期的罚款按原文规定的数值、条件或责任类型判定。 -/
def lateDogProcedureFine (requiredProcedureOutstanding deadlineMissed : Bool) : Nat :=
  if requiredProcedureOutstanding && deadlineMissed then 200 else 0

theorem lateDogProcedureFineRule : lateDogProcedureFine true true = 200 := by
  rfl

example : lateDogProcedureFine true true = 200 := by decide
example : lateDogProcedureFine true false = 0 := by decide
```

</details>

> 第四十条　违反本条例规定，养犬人虐待犬只的，由公安机关责令改正；拒不改正的，处以五百元以上二千元以下罚款，没收犬只；造成严重社会影响的，对养犬人终生不予办理养犬登记。
> 违反本条例规定，遗弃犬只的，由公安机关责令养犬人领回犬只或者将犬只送到犬只收容所;拒不领回犬只或者拒不将犬只送到犬只收容所的，处以五百元以上二千元以下罚款，对养犬人终生不予办理养犬登记。

[第 40 条 · 第（二）款遗弃犬只后拒不完成责令事项的终生登记限制 · 查看 Lean 形式化](西宁市养犬管理条例.lean#L241)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）款遗弃犬只后拒不完成责令事项的终生登记限制。第（二）款遗弃犬只后拒不完成责令事项的终生登记限制以原文明示的两项条件合取判定。 -/
def abandonmentRegistrationBar (abandonedDog refusedOrderedRecoveryOrShelterTransfer : Bool) : Bool :=
  abandonedDog && refusedOrderedRecoveryOrShelterTransfer

theorem abandonmentRegistrationBarCharacterization (abandonedDog refusedOrderedRecoveryOrShelterTransfer : Bool) :
    abandonmentRegistrationBar abandonedDog refusedOrderedRecoveryOrShelterTransfer = true ↔ abandonedDog = true ∧ refusedOrderedRecoveryOrShelterTransfer = true := by
  cases abandonedDog <;> cases refusedOrderedRecoveryOrShelterTransfer <;> decide

example : abandonmentRegistrationBar true true = true := by decide
example : abandonmentRegistrationBar true false = false := by decide
```

</details>

### [西宁市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1)

索引公布日 2021-05-12，施行日 2021-05-12。

> 第十四条　城市总体规划、镇总体规划、乡规划、村庄规划的修改，应当符合《中华人民共和国城乡规划法》和《青海省实施<中华人民共和国城乡规划法>办法》的有关规定，并按照规定的审批程序报批。

[第 14 条 · 四类规划修改的合规和报批 · 查看 Lean 形式化](西宁市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类规划修改的合规和报批。修改须同时符合国家法、省实施办法并按规定审批程序报批 -/
def article14RevisionRequirements (nationalCompliance provincialCompliance submittedInProcedure : Bool) : Bool :=
  nationalCompliance && provincialCompliance && submittedInProcedure

theorem article14_missing_provincial_compliance (nationalCompliance submittedInProcedure : Bool) :
    article14RevisionRequirements nationalCompliance false submittedInProcedure = false := by
  cases nationalCompliance <;> rfl

example : article14RevisionRequirements true true true = true := rfl
example : article14RevisionRequirements true true false = false := rfl
```

</details>

### [西宁市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61)

索引公布日 2020-10-27，施行日 2021-01-01。

> 第二十条　园林绿化企业纳入本市诚信管理体系。

[第 20 条 · 园林绿化企业的诚信管理归属 · 查看 Lean 形式化](西宁市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园林绿化企业的诚信管理归属。园林绿化企业应纳入本市诚信管理体系 -/
def article20InclusionSatisfied (landscapingEnterprise includedInCityIntegritySystem : Bool) : Bool :=
  !landscapingEnterprise || includedInCityIntegritySystem

theorem article20_landscaping_enterprise_must_be_included (includedInCityIntegritySystem : Bool) :
    article20InclusionSatisfied true includedInCityIntegritySystem = true ↔
      includedInCityIntegritySystem = true := by
  rfl

example : article20InclusionSatisfied true true = true := rfl
example : article20InclusionSatisfied true false = false := rfl
```

</details>

### [西宁市城市地下综合管廊管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde)

索引公布日 2024-12-16，施行日 2025-01-01。

> 第二十七条　在管廊安全控制区内从事深基坑开挖、降水、爆破、桩基施工、地下挖掘、顶进及灌浆作业或者其他可能影响管廊安全活动的，建设单位或者管理单位应当事先向市城乡建设部门报告，进行事前安全评估，对涉及的管廊及可能影响的管线应当进行监测，并采取安全保护措施。

[第 27 条 · 事先报告义务的适用范围 · 查看 Lean 形式化](西宁市城市地下综合管廊管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事先报告义务的适用范围。在管廊安全控制区内从事本条所涉活动时，建设单位或管理单位须事先向市城乡建设部门报告 -/
inductive Article27Actor where
  | constructionUnit
  | managementUnit
  | other

def article27PriorReportRequired (actor : Article27Actor)
    (inControlZone coveredActivity : Bool) : Bool :=
  match actor with
  | .constructionUnit | .managementUnit => inControlZone && coveredActivity
  | .other => false

theorem article27_management_unit_must_report :
    article27PriorReportRequired .managementUnit true true = true := rfl

example : article27PriorReportRequired .constructionUnit true true = true := rfl
example : article27PriorReportRequired .managementUnit false true = false := rfl
```

</details>

### [西宁市城市建设档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf)

国家库快照版本 4028abcc61277793016127fe940a3fbf。

> 第九条　城建档案移交的范围：
> （一）各类城市建设工程档案：
> １、工业、民用建筑工程档案；
> ２、市政公用基础设施建设工程档案；
> ３、公共交通基础设施建设工程档案；
> ４、园林建设、风景名胜建设工程档案；
> ５、市容环境卫生设施建设工程档案；
> ６、城市防洪、抗震、人防工程档案；
> ７、军事工程档案资料中，除军事禁区和军事管理区以外的穿越市区的地下管线走向和有关隐蔽工程的位置图。
> （二）城建专业管理部门所形成的业务管理和业务技术档案。
> （三）有关城市规划、建设及其管理的方针、政策、法规、计划方面的文件、科学研究成果和城市历史、自然、经济等方面的基础资料。

[第 9 条 · 民用工程档案、专业部门档案和基础资料的移交范围 · 查看 Lean 形式化](西宁市城市建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用工程档案、专业部门档案和基础资料的移交范围。列明的民用城建工程档案、城建专业管理部门形成的业务档案，以及有关城市建设管理的文件、研究成果和基础资料纳入移交范围。 -/
inductive CivilArchiveCategory where
  | industrialConstruction | civilBuilding | municipalUtilities | publicTransit
  | landscape | scenicArea | cityAppearance | sanitation | floodControl
  | earthquakeResistance | departmentAdministration | departmentTechnical
  | planningAndManagementDocuments | relatedResearch | localBackground | unclassified
  deriving DecidableEq

def civilArchiveTransferRequired : CivilArchiveCategory → Bool
  | .unclassified => false
  | _ => true

theorem classifiedCivilRecordsAreTransferred (category : CivilArchiveCategory) :
    civilArchiveTransferRequired category = true ↔ category ≠ .unclassified := by
  cases category <;> decide

example : civilArchiveTransferRequired .departmentTechnical = true := by decide
example : civilArchiveTransferRequired .unclassified = false := by decide
```

</details>

> 第二十七条　本条例自2001年11月1日施行。
> - 6 -
> - 7 -

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](西宁市城市建设档案管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条例自2001年11月1日起施行。以八位数表示有效公历日期并按年月日排序。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedCommencement (yyyymmdd : Nat) : Bool :=
  decide (20011101 ≤ yyyymmdd)

theorem commencementBoundary :
    reachedCommencement 20011101 = true ∧ reachedCommencement 20011031 = false := by decide

example : reachedCommencement 20011101 = true := by decide
example : reachedCommencement 20011031 = false := by decide
```

</details>

### [西宁市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883)

索引公布日 2025-04-27，施行日 2025-04-27。

> 第三条　大气污染防治坚持规划先行、预防为主、防治结合、区域联动、公众参与、损害担责的原则。

[第 3 条 · 防治工作原则 · 查看 Lean 形式化](西宁市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治工作原则。该条列举六项防治原则。 -/
inductive Approach where
  | planningFirst | preventionFirst | preventionAndControl | regionalCoordination
  | publicParticipation | liabilityForHarm | other
def statutoryApproach : Approach → Bool
  | .other => false
  | _ => true
theorem planningAndParticipationListed :
    statutoryApproach .planningFirst = true ∧ statutoryApproach .publicParticipation = true := by decide
example : statutoryApproach .regionalCoordination = true := by decide
example : statutoryApproach .other = false := by decide
```

</details>

> 第三十一条　在用机动车应当按照机动车安全技术检验周期，接受安全技术检测和排气污染定期检测。经检测合格的，方可上路行驶。在用机动车未经机动车排气污染定期检测，或者经检测排放的污染物超过规定的排放标准，公安机关交通管理部门不得核发安全技术检验合格标志。

[第 31 条 · 在用机动车路检与标志核发 · 查看 Lean 形式化](西宁市大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用机动车路检与标志核发。两项检测均合格才满足本条上路条件。缺排气定检或排放超标均阻却核发标志。 -/
def satisfiesRoadInspection (safetyPassed emissionsTested emissionsOverLimit : Bool) : Bool :=
  safetyPassed && emissionsTested && !emissionsOverLimit
def mustWithholdInspectionMark (emissionsTested emissionsOverLimit : Bool) : Bool :=
  !emissionsTested || emissionsOverLimit
theorem missingEmissionTestBlocks (safetyPassed emissionsOverLimit : Bool) :
    satisfiesRoadInspection safetyPassed false emissionsOverLimit = false ∧
    mustWithholdInspectionMark false emissionsOverLimit = true := by
  cases safetyPassed <;> cases emissionsOverLimit <;> decide
example : satisfiesRoadInspection true true false = true := by decide
example : mustWithholdInspectionMark true true = true := by decide
example : mustWithholdInspectionMark true false = false := by decide
```

</details>

> 第三十三条　市人民政府对未取得安全技术检验合格标志或者被标识为高污染的机动车，可以采取限制行驶的管理措施。

[第 33 条 · 市政府限制行驶权限 · 查看 Lean 形式化](西宁市大气污染防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府限制行驶权限。无安全技术检验合格标志或被标识为高污染时，市人民政府可以限制行驶。 -/
def mayRestrictDriving (hasMark designatedHighPollution : Bool) : Bool :=
  !hasMark || designatedHighPollution
theorem highPollutionPermitsRestriction (hasMark : Bool) :
    mayRestrictDriving hasMark true = true := by cases hasMark <;> decide
example : mayRestrictDriving false false = true := by decide
example : mayRestrictDriving true false = false := by decide
```

</details>

> 第四十七条　堆存、装卸煤炭、水泥、石灰、石膏、渣土、砂石、垃圾等易产生扬尘的作业，作业单位或者个人应当采取密闭方式，不能密闭的，应当采取遮盖、喷淋、围挡等有效措施，防止抛洒、扬尘。

[第 47 条 · 易扬尘堆存装卸作业 · 查看 Lean 形式化](西宁市大气污染防治条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易扬尘堆存装卸作业。可以密闭时采用密闭方式，否则应当采取有效的替代措施。 -/
def dustControlComplies (canEnclose enclosed effectiveAlternative : Bool) : Bool :=
  if canEnclose then enclosed else effectiveAlternative
theorem alternativeInsufficientWhenEnclosurePossible :
    dustControlComplies true false true = false := by decide
example : dustControlComplies false false true = true := by decide
example : dustControlComplies false false false = false := by decide
```

</details>

### [西宁市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa)

索引公布日 2018-06-22，施行日 2018-06-22。

> 第三条　本市市容环境卫生工作坚持统一领导、属地为主、专业管理、公众参与、社会监督的原则，实行科学化、规范化、便民化的管理。

[第 3 条 · 市容环境卫生管理原则 · 查看 Lean 形式化](西宁市市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生管理原则。本条列明统一领导、属地为主、专业管理、公众参与和社会监督五项工作原则。 -/
inductive Governance where
  | unifiedLeadership | localPriority | professionalManagement | publicParticipation
  | socialSupervision | other
def listedGovernancePrinciple : Governance → Bool
  | .other => false
  | _ => true
theorem localAndProfessionalPrinciples :
    listedGovernancePrinciple .localPriority = true ∧
    listedGovernancePrinciple .professionalManagement = true := by decide
example : listedGovernancePrinciple .socialSupervision = true := by decide
example : listedGovernancePrinciple .other = false := by decide
```

</details>

> 第十三条　临街的单位、个体工商户经营门店实行市容环境卫生“门前三包”责任制。
> 市容管理

[第 13 条 · 门前三包责任制 · 查看 Lean 形式化](西宁市市容环境卫生管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门前三包责任制。临街单位或临街个体工商户经营门店适用门前三包责任制。 -/
inductive Occupant where
  | unit | individualBusinessShop | other
def frontageResponsibilityApplies (streetFacing : Bool) (occupant : Occupant) : Bool :=
  streetFacing && (match occupant with
    | .unit | .individualBusinessShop => true
    | .other => false)
theorem streetFacingIndividualShopCovered :
    frontageResponsibilityApplies true .individualBusinessShop = true := by decide
example : frontageResponsibilityApplies true .unit = true := by decide
example : frontageResponsibilityApplies false .unit = false := by decide
```

</details>

> 第五十七条　市容环境卫生行政主管部门及相关职能单位的工作人员有下列情形之一的，由所在单位或者上级主管机关给予行政处分，构成犯罪的，依法追究刑事责任。
> （一）对违反市容环境卫生管理的行为，不依法进行调查处理的；
> （二）违法批准或者同意市容环境卫生管理事项的；
> （三）违法实施行政处罚，或者以行政处罚代替纠正违法行为的；
> （四）在市容环境卫生管理中违反规定收取费用或者侵占、私分公私财物的；
> （五）其他违反法律法规的行为。

[第 57 条 · 市容环境卫生管理人员处分 · 查看 Lean 形式化](西宁市市容环境卫生管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生管理人员处分。适格工作人员存在所列违法情形之一即应由所在单位或上级主管机关给予行政处分。 -/
def administrativeDisciplineRequired
    (coveredStaff failureToInvestigate unlawfulApproval unlawfulPenalty
      unlawfulFeesOrMisappropriation otherViolation : Bool) : Bool :=
  coveredStaff && (failureToInvestigate || unlawfulApproval || unlawfulPenalty ||
    unlawfulFeesOrMisappropriation || otherViolation)
theorem unlawfulFeesTriggerDiscipline :
    administrativeDisciplineRequired true false false false true false = true := by decide
example : administrativeDisciplineRequired true true false false false false = true := by decide
example : administrativeDisciplineRequired false true false false false false = false := by decide
```

</details>

### [西宁市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252)

索引公布日 2025-10-01，施行日 2026-01-01。

> 第三条　本条例所称市政设施，包括：
> （一）城市道路：机动车道、非机动车道、人行道（含缘石坡道、盲道等无障碍设施）、道路分隔带等及其附属设施；
> （二）城市桥涵：桥梁（含立交桥、跨河桥、高架桥、人行天桥、地下通道等）、隧道、涵洞等及其附属设施；
> （三）城市排水设施：雨水管道、污水管道、中水管道、排水泵站、检查井具、污水处理设施等及其附属设施（含依附于城市道路建设的截流管、溢流管、溢流口等设施）；
> （四）城市道路照明设施：城市道路、桥涵等处的照明器具和配电、监控、节能系统等及其附属设施。

[第 3 条 · 市政设施类别 · 查看 Lean 形式化](西宁市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施类别。市政设施包括所列道路、桥涵、城市排水、道路照明及其附属设施。 -/
inductive FacilityClass where
  | road | bridgeOrCulvert | drainage | roadLighting | other
def isMunicipalFacility (facility : FacilityClass) (mainOrAccessory : Bool) : Bool :=
  mainOrAccessory && (match facility with
    | .other => false
    | _ => true)
theorem drainageAccessoriesCovered : isMunicipalFacility .drainage true = true := by decide
example : isMunicipalFacility .roadLighting true = true := by decide
example : isMunicipalFacility .other true = false := by decide
```

</details>

> 第三十七条　禁止实施下列危及城市排水设施安全的行为：
> （一）损毁、盗窃城市排水设施；
> （二）穿凿、堵塞城市排水设施；
> （三）向城市排水设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
> （四）向城市排水设施倾倒垃圾、渣土、施工泥浆、油脂、污泥等废弃物、易堵塞物；
> （五）向城市排水设施排放有害气体和烹饪油烟；
> （六）擅自拆卸、移动、接入城市排水设施；
> （七）建设占压城市排水设施的建筑物、构筑物或者其他设施；
> （八）其他危害城市排水设施的行为。

[第 37 条 · 第六项擅自拆卸、移动或接入城市排水设施 · 查看 Lean 形式化](西宁市市政设施管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项擅自拆卸、移动或接入城市排水设施。城市排水设施的拆卸、移动、接入未经许可时落入第六项禁止。 -/
inductive DrainageChange where
  | dismantle | move | connect | other
def prohibitedAsUnauthorizedChange
    (urbanDrainage authorized : Bool) (change : DrainageChange) : Bool :=
  urbanDrainage && !authorized && (match change with
    | .dismantle | .move | .connect => true
    | .other => false)
theorem unauthorizedConnectionProhibited :
    prohibitedAsUnauthorizedChange true false .connect = true := by decide
example : prohibitedAsUnauthorizedChange true false .move = true := by decide
example : prohibitedAsUnauthorizedChange true true .move = false := by decide
```

</details>

### [西宁市建设工程抗震设防要求和地震安全性评价管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49)

索引公布日 2021-05-12，施行日 2021-05-12。

> 第一条　为了加强对建设工程抗震设防要求和地震安全性评价的监督管理，防御和减轻地震灾害，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 建设工程抗震设防要求和地震安全性评价的监督管理目的 · 查看 Lean 形式化](西宁市建设工程抗震设防要求和地震安全性评价管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程抗震设防要求和地震安全性评价的监督管理目的。建设工程抗震设防要求和地震安全性评价的监督管理目的以原文明示的两项条件合取判定。 -/
def seismicOversightCoverage (fortificationRequirements safetyEvaluation : Bool) : Bool :=
  fortificationRequirements && safetyEvaluation

theorem seismicOversightCoverageCharacterization (fortificationRequirements safetyEvaluation : Bool) :
    seismicOversightCoverage fortificationRequirements safetyEvaluation = true ↔ fortificationRequirements = true ∧ safetyEvaluation = true := by
  cases fortificationRequirements <;> cases safetyEvaluation <;> decide

example : seismicOversightCoverage true true = true := by decide
example : seismicOversightCoverage true false = false := by decide
```

</details>

> 第五条　建设工程的抗震设防要求，由市、县地震工作主管部门按照下列规定确认：
> （一）进行地震安全性评价建设工程的抗震设防要求，按照第三方技术审查机构审定的地震安全性评价结果确认；
> （二）除本条例规定以外的一般建设工程按照经审定的地震小区划图确认抗震设防要求；未制定地震小区划图的，按照国家颁布的地震动参数区划图确认抗震设防要求；
> （三）没有纳入地震安全性评价范围的学校、医院等人员密集场所的建设工程，应当在地震动参数区划图的基础上提高一档确定抗震设防要求。

[第 5 条 · 未纳入地震安全性评价的人员密集场所项目以地震动参数区划图提高一档 · 查看 Lean 形式化](西宁市建设工程抗震设防要求和地震安全性评价管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未纳入地震安全性评价的人员密集场所项目以地震动参数区划图提高一档。未纳入地震安全性评价的人员密集场所项目以地震动参数区划图提高一档按原文规定的数值、条件或责任类型判定。 -/
def crowdedSiteGrade (crowdedOutsideEvaluation : Bool) (mappedGrade : Nat) : Nat :=
  if crowdedOutsideEvaluation then mappedGrade + 1 else mappedGrade

theorem crowdedSiteGradeRule (grade : Nat) : crowdedSiteGrade true grade = grade + 1 := by
  rfl

example : crowdedSiteGrade true 6 = 7 := by decide
example : crowdedSiteGrade false 6 = 6 := by decide
```

</details>

### [西宁市建设绿色发展样板城市促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e)

索引公布日 2018-12-14，施行日 2019-01-01。

> 第九条　绿色发展总体规划应当突出本市发展特色和优势，优化空间布局结构，构建绿色产业体系，改善生态环境，提升城市品质，体现历史文化和时代风貌，并构建下列格局：
> （一）"一核两极、三大功能区、八个重点特色镇"的城镇发展空间格局；
> （二）"一芯双城，环状组团发展"的生态山水城市格局；
> （三）"一芯两屏三廊道"的城市生态屏障格局。

[第 9 条 · 绿色发展总体规划的内容要求 · 查看 Lean 形式化](西宁市建设绿色发展样板城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色发展总体规划的内容要求。规划同时涵盖六项内容要求与三种空间格局。 -/
structure GreenDevelopmentPlan where
  emphasizesLocalStrengths : Bool
  optimizesSpatialLayout : Bool
  buildsGreenIndustries : Bool
  improvesEcology : Bool
  improvesUrbanQuality : Bool
  reflectsHistoryAndContemporaryCharacter : Bool
  buildsUrbanDevelopmentLayout : Bool
  buildsEcologicalCityLayout : Bool
  buildsEcologicalBarrierLayout : Bool

def meetsPlanContentRequirements (plan : GreenDevelopmentPlan) : Bool :=
  plan.emphasizesLocalStrengths && plan.optimizesSpatialLayout &&
    plan.buildsGreenIndustries && plan.improvesEcology &&
    plan.improvesUrbanQuality && plan.reflectsHistoryAndContemporaryCharacter &&
    plan.buildsUrbanDevelopmentLayout && plan.buildsEcologicalCityLayout &&
    plan.buildsEcologicalBarrierLayout

theorem missingEcologicalBarrierFails (plan : GreenDevelopmentPlan)
    (missing : plan.buildsEcologicalBarrierLayout = false) :
    meetsPlanContentRequirements plan = false := by
  simp [meetsPlanContentRequirements, missing]

example : meetsPlanContentRequirements
    ⟨true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : meetsPlanContentRequirements
    ⟨true, true, true, true, true, true, true, false, true⟩ = false := by decide
```

</details>

> 第五十条　本条例所称"一核两极、三大功能区、八个重点特色镇"，是指以西宁主城、鲁沙尔、甘河、多巴新城为环状发展核心，大通县桥头镇、湟源县城关镇为两个发展极，外围生态涵养保障圈、中部特色农牧业发展带、核心都市功能聚集区为三大功能区，大通城关、塔尔、东峡和湟中上新庄、拦隆口及湟源和平、巴燕、日月八个重点特色镇为节点。
> 本条例所称"一芯双城，环状组团发展"，是指以城市绿芯森林公园为一芯，西宁主城和多巴新城为双城，东川、西川、南川、北川、甘河、鲁沙尔、长宁为环状片区。
> 本条例所称"一芯两屏三廊道"，是指以西堡生态森林公园为一芯，西宁近郊南北两山生态屏障为内屏，远郊日月山、达坂山、拉脊山生态屏障为外屏，湟水河、南川河、北川河为廊道。

[第 50 条 · 三种规划格局的组成 · 查看 Lean 形式化](西宁市建设绿色发展样板城市促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三种规划格局的组成。分别列举城镇发展核心、发展极、功能区和重点镇，生态山水城市的绿芯、双城和环状片区，以及生态屏障的绿芯、内外屏和廊道。 -/
inductive LayoutComponent where
  | urbanCore | developmentPoles | functionalAreas | characteristicTowns
  | ecologicalCityCore | twinCities | ringDistricts
  | barrierCore | innerBarrier | outerBarrier | ecologicalCorridors

def layoutMembers : LayoutComponent → List String
  | .urbanCore => ["西宁主城", "鲁沙尔", "甘河", "多巴新城"]
  | .developmentPoles => ["大通县桥头镇", "湟源县城关镇"]
  | .functionalAreas => ["外围生态涵养保障圈", "中部特色农牧业发展带", "核心都市功能聚集区"]
  | .characteristicTowns =>
      ["大通城关", "大通塔尔", "大通东峡", "湟中上新庄", "湟中拦隆口", "湟源和平", "湟源巴燕", "湟源日月"]
  | .ecologicalCityCore => ["城市绿芯森林公园"]
  | .twinCities => ["西宁主城", "多巴新城"]
  | .ringDistricts => ["东川", "西川", "南川", "北川", "甘河", "鲁沙尔", "长宁"]
  | .barrierCore => ["西堡生态森林公园"]
  | .innerBarrier => ["西宁近郊南北两山生态屏障"]
  | .outerBarrier => ["日月山", "达坂山", "拉脊山"]
  | .ecologicalCorridors => ["湟水河", "南川河", "北川河"]

def belongsToLayoutComponent (name : String) (component : LayoutComponent) : Bool :=
  (layoutMembers component).contains name

theorem duobaIsCoreAndTwinCity :
    belongsToLayoutComponent "多巴新城" .urbanCore = true ∧
    belongsToLayoutComponent "多巴新城" .twinCities = true := by decide

example : belongsToLayoutComponent "大通县桥头镇" .developmentPoles = true := by decide
example : belongsToLayoutComponent "西堡生态森林公园" .ecologicalCityCore = false := by decide
example : belongsToLayoutComponent "北川河" .ecologicalCorridors = true := by decide
```

</details>

### [西宁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de)

索引公布日 2019-08-26，施行日 2019-10-01。

> 第十九条　鼓励支持无偿献血和自愿捐献造血干细胞、人体器官(组织)及遗体。
> 对无偿献血者及其配偶和直系亲属可以在临床用血方面，按照有关规定获得优先、优惠待遇。

[第 19 条 · 第二款待遇对象和规则条件 · 查看 Lean 形式化](西宁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款待遇对象和规则条件。无偿献血者及其配偶或直系亲属按有关规定可获得优先、优惠待遇 -/
inductive Article19Relationship where
  | unpaidDonor
  | spouseOfUnpaidDonor
  | directRelativeOfUnpaidDonor
  | other

def article19PreferentialEligibility (relationship : Article19Relationship) (applicableRulesMet : Bool) : Bool :=
  match relationship with
  | .unpaidDonor | .spouseOfUnpaidDonor | .directRelativeOfUnpaidDonor => applicableRulesMet
  | .other => false

theorem article19_unlisted_relationship_excluded (applicableRulesMet : Bool) :
    article19PreferentialEligibility .other applicableRulesMet = false := rfl

example : article19PreferentialEligibility .spouseOfUnpaidDonor true = true := rfl
example : article19PreferentialEligibility .directRelativeOfUnpaidDonor false = false := rfl
```

</details>

### [西宁市有诉必应马上办工作条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4)

索引公布日 2026-08-15，施行日 2026-09-01。

> 第四条　有诉必应马上办工作通过电话、来信、网络平台等多种渠道受理诉求事项，实行集中受理、归口办理、分级负责、协调联动、限时办结、监督评价的工作机制。

[第 4 条 · 受理渠道与工作机制 · 查看 Lean 形式化](西宁市有诉必应马上办工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理渠道与工作机制。以电话、来信、网络平台等渠道受理诉求，并实行六项工作机制。 -/
inductive RequestChannel where
  | telephone | letter | onlinePlatform | other (accepted : Bool)

def acceptsRequest : RequestChannel → Bool
  | .telephone | .letter | .onlinePlatform => true
  | .other accepted => accepted

def completeRequestMechanism (centralIntake routedHandling tieredResponsibility
    coordination timelyClosure supervisedEvaluation : Bool) : Bool :=
  centralIntake && routedHandling && tieredResponsibility &&
    coordination && timelyClosure && supervisedEvaluation

theorem listedChannelsAndRequiredMechanism (a b c d e f : Bool) :
    acceptsRequest .telephone = true ∧ acceptsRequest .letter = true ∧
    acceptsRequest .onlinePlatform = true ∧
    (completeRequestMechanism a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true) := by
  simp [completeRequestMechanism, acceptsRequest, Bool.and_eq_true, and_assoc]

example : completeRequestMechanism true true true true true true = true := by decide
example : completeRequestMechanism true true true true false true = false := by decide
```

</details>

### [西宁市服务行业环境保护管理条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4)

索引公布日 2021-05-12，施行日 2021-05-12。

> 第二条　凡在本市市区内从事服务行业的有固定经营场所的单位和个体经营者及政府相关部门，均须遵守本条例。

[第 2 条 · 城区内经营单位或个体经营者适用范围中的服务行业及固定经营场所条件 · 查看 Lean 形式化](西宁市服务行业环境保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区内经营单位或个体经营者适用范围中的服务行业及固定经营场所条件。城区内经营单位或个体经营者适用范围中的服务行业及固定经营场所条件以原文明示的两项条件合取判定。 -/
def serviceOperatorInScope (urbanServiceOperator hasFixedPremises : Bool) : Bool :=
  urbanServiceOperator && hasFixedPremises

theorem serviceOperatorInScopeCharacterization (urbanServiceOperator hasFixedPremises : Bool) :
    serviceOperatorInScope urbanServiceOperator hasFixedPremises = true ↔ urbanServiceOperator = true ∧ hasFixedPremises = true := by
  cases urbanServiceOperator <;> cases hasFixedPremises <;> decide

example : serviceOperatorInScope true true = true := by decide
example : serviceOperatorInScope true false = false := by decide
```

</details>

> 第十三条　严格控制在距离居民住宅楼、医院、学校、机关等建筑物集中区域十五米范围内新设产生油烟、噪声、恶臭、异味、振动的服务项目。
> 在前款规定的区域内，确需设立产生油烟、噪声、恶臭、异味、振动的服务项目的，建设单位应当采取公告、召开听证会等形式征求项目所在地周边有关单位和公众的意见，在办理环境影响评价审批手续时，应当同时附上对周边有关单位和公众的意见采纳或者不采纳的说明。

[第 13 条 · 在十五米范围内确需新设列明扰民项目的建设单位应征求周边意见 · 查看 Lean 形式化](西宁市服务行业环境保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在十五米范围内确需新设列明扰民项目的建设单位应征求周边意见。在十五米范围内确需新设列明扰民项目的建设单位应征求周边意见按原文规定的数值、条件或责任类型判定。 -/
def neighborConsultationRequired (distance : Nat) (necessaryListedProject : Bool) : Bool :=
  decide (distance ≤ 15) && necessaryListedProject

theorem neighborConsultationRequiredRule (distance : Nat) : neighborConsultationRequired distance true = decide (distance ≤ 15) := by
  simp [neighborConsultationRequired]

example : neighborConsultationRequired 15 true = true := by decide
example : neighborConsultationRequired 16 true = false := by decide
```

</details>

> 第二十条　生态环境主管部门依照本条例的规定，组织对污染源的监测，做好环境整治规划，查处污染事故，处理污染投诉，并协调有关部门对服务行业的环境保护实施监督管理。

[第 20 条 · 生态环境主管部门在本条下处理污染事故和投诉 · 查看 Lean 形式化](西宁市服务行业环境保护管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境主管部门在本条下处理污染事故和投诉。生态环境主管部门在本条下处理污染事故和投诉以原文明示的两项条件合取判定。 -/
def environmentalResponseDuties (pollutionIncidentsInvestigated pollutionComplaintsHandled : Bool) : Bool :=
  pollutionIncidentsInvestigated && pollutionComplaintsHandled

theorem environmentalResponseDutiesCharacterization (pollutionIncidentsInvestigated pollutionComplaintsHandled : Bool) :
    environmentalResponseDuties pollutionIncidentsInvestigated pollutionComplaintsHandled = true ↔ pollutionIncidentsInvestigated = true ∧ pollutionComplaintsHandled = true := by
  cases pollutionIncidentsInvestigated <;> cases pollutionComplaintsHandled <;> decide

example : environmentalResponseDuties true true = true := by decide
example : environmentalResponseDuties true false = false := by decide
```

</details>

### [西宁市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe)

索引公布日 2021-05-12，施行日 2021-05-12。

> 第十一条　公墓墓穴占地面积：埋葬骨灰的单人墓、双人合葬墓占地面积不得超过一平方米，埋葬遗体的单人墓占地面积不得超过四平方米，双人合葬墓不得超过六平方米。

[第 11 条 · 公墓墓穴面积上限 · 查看 Lean 形式化](西宁市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓墓穴面积上限。骨灰单人墓及双人合葬墓均以一平方米为上限，遗体单人墓和双人合葬墓分别以四和六平方米为上限。面积以平方厘米计。 -/
inductive BurialKind where
  | ashes | remains

inductive GraveOccupancy where
  | single | double

def graveAreaLimitCm2 : BurialKind → GraveOccupancy → Nat
  | .ashes, _ => 10000
  | .remains, .single => 40000
  | .remains, .double => 60000

def meetsGraveAreaLimit (kind : BurialKind) (occupancy : GraveOccupancy)
    (areaCm2 : Nat) : Bool :=
  decide (areaCm2 ≤ graveAreaLimitCm2 kind occupancy)

theorem ashesOccupancyDoesNotChangeLimit (areaCm2 : Nat) :
    meetsGraveAreaLimit .ashes .single areaCm2 =
      meetsGraveAreaLimit .ashes .double areaCm2 := rfl

example : meetsGraveAreaLimit .remains .double 60000 = true := by decide
example : meetsGraveAreaLimit .remains .single 40001 = false := by decide
```

</details>

### [西宁市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60)

索引公布日 2024-06-24，施行日 2024-06-24。

> 第三条　水资源属于国家所有。农村牧区集体经济组织修建的涝池和管理的水库等水工程中的水，归集体经济组织使用。农牧民在自家庭院和承包地上自挖水井的水，归个人使用。

[第 3 条 · 水资源所有权及两类用水归属 · 查看 Lean 形式化](西宁市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水资源所有权及两类用水归属。水资源国家所有。农村牧区集体经济组织修建的涝池和管理的水库等水工程中的水归其使用；农牧民在自家庭院或承包地自挖的水井归个人使用。 -/
inductive WaterSource where
  | collectivePond (builtByRuralCollective : Bool)
  | waterProject (managedByRuralCollective : Bool)
  | privateWell (dugByFarmerOrHerder ownCourtyard contractedLand : Bool)
  | other

inductive WaterUseAllocation where
  | collective | individual | unspecified
  deriving DecidableEq

def waterResourceOwnershipIsState (_ : WaterSource) : Bool := true

def waterUseAllocation : WaterSource → WaterUseAllocation
  | .collectivePond built => if built then .collective else .unspecified
  | .waterProject managed => if managed then .collective else .unspecified
  | .privateWell dug courtyard land =>
      if dug && (courtyard || land) then .individual else .unspecified
  | .other => .unspecified

theorem useAllocationPreservesStateOwnership :
    waterUseAllocation (.collectivePond true) = .collective ∧
    waterUseAllocation (.waterProject true) = .collective ∧
    waterUseAllocation (.privateWell true true false) = .individual ∧
    waterUseAllocation (.privateWell true false true) = .individual ∧
    (∀ source, waterResourceOwnershipIsState source = true) := by
  simp [waterUseAllocation, waterResourceOwnershipIsState]

example : waterUseAllocation (.privateWell true true false) = .individual := by decide
example : waterUseAllocation (.privateWell true false false) = .unspecified := by decide
```

</details>

### [西宁市消防条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4)

索引公布日 2023-10-25，施行日 2023-12-01。

> 第六条　市、县（区）人民政府推动智慧消防建设，将消防物联网建设应用纳入数字基础设施建设，为火灾防控、风险监测、预警评估、火灾扑救和应急救援提供技术支持。

[第 6 条 · 智慧消防建设的政府职责 · 查看 Lean 形式化](西宁市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧消防建设的政府职责。市和县（区）人民政府推动智慧消防建设，并把条例所涉建设应用纳入数字基础设施建设。 -/
inductive GovernmentLevel where
  | city | countyOrDistrict | other

def directsSmartFireProgram : GovernmentLevel → Bool
  | .city | .countyOrDistrict => true
  | .other => false

def digitalInfrastructurePlanningComplete
    (level : GovernmentLevel) (promotesProgram includesProject : Bool) : Bool :=
  !directsSmartFireProgram level || (promotesProgram && includesProject)

theorem cityAndCountyIncludeProject (promotesProgram : Bool) :
    digitalInfrastructurePlanningComplete .city promotesProgram false = false ∧
    digitalInfrastructurePlanningComplete .countyOrDistrict promotesProgram false = false := by
  cases promotesProgram <;> decide

example : digitalInfrastructurePlanningComplete .city true true = true := by decide
example : digitalInfrastructurePlanningComplete .countyOrDistrict false true = false := by decide
```

</details>

> 第七条　消防站、消防供水、消防通信、消防车通道等公共消防设施应当与城乡基础设施同步规划、设计、建设，经验收合格后投入使用，并由城乡建设主管部门告知消防救援机构，共享图纸等资料。
> 对已经批准的城乡消防规划中确定的消防站等消防设施用地，应当予以控制预留，任何单位和个人不得改变用途或者占用。
> 消防救援机构发现公共消防设施损坏的，及时通知管理单位修复。

[第 7 条 · 公共消防设施损坏的行政通知职责 · 查看 Lean 形式化](西宁市消防条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共消防设施损坏的行政通知职责。消防救援机构发现公共消防设施损坏时，应及时通知管理单位修复。 -/
def repairNoticeRequired (publicFacility damageDiscovered : Bool) : Bool :=
  publicFacility && damageDiscovered

def repairNoticeDutySatisfied (publicFacility damageDiscovered timelyNoticeToManager : Bool) :
    Bool :=
  !repairNoticeRequired publicFacility damageDiscovered || timelyNoticeToManager

theorem discoveredDamageRequiresTimelyNotice (timelyNoticeToManager : Bool) :
    repairNoticeDutySatisfied true true timelyNoticeToManager = true ↔
      timelyNoticeToManager = true := by rfl

example : repairNoticeDutySatisfied true true true = true := by decide
example : repairNoticeDutySatisfied true true false = false := by decide
```

</details>

### [西宁市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3)

索引公布日 2023-01-10，施行日 2023-07-01。

> 第五十七条　工业固体废物、危险废物、医疗废物、建筑垃圾、市政污泥、农业固体废物等废弃物的管理，按照法律法规和其他有关规定执行。

[第 57 条 · 全文 · 查看 Lean 形式化](西宁市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列废弃物的管理依法律法规及其他有关规定。 -/
def specialWasteManagement57 (industrialSolid hazardous medical construction municipalSludge agriculturalSolid : Bool) : Bool := industrialSolid || hazardous || medical || construction || municipalSludge || agriculturalSolid
theorem specialWasteManagement57Positive : specialWasteManagement57 false false false false true false = true := rfl
example : specialWasteManagement57 false false false false true false = true := rfl
example : specialWasteManagement57 false false false false false false = false := rfl
```

</details>

### [西宁市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db)

国家库快照版本 4028abcc6127779301612864f23e23db。

> 第二条　本市行政区域内的机关、团体、企事业单位、社区居民委员会和村（牧）民委员会及其他组织和公民均应遵守本条例。

[第 2 条 · 本市行政区域内列举主体应遵守条例 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内列举主体应遵守条例。本市行政区域内列举主体应遵守条例以原文明示的两项条件合取判定。 -/
def governanceApplies (withinCityTerritory listedSubject : Bool) : Bool :=
  withinCityTerritory && listedSubject

theorem governanceAppliesCharacterization (withinCityTerritory listedSubject : Bool) :
    governanceApplies withinCityTerritory listedSubject = true ↔ withinCityTerritory = true ∧ listedSubject = true := by
  cases withinCityTerritory <;> cases listedSubject <;> decide

example : governanceApplies true true = true := by decide
example : governanceApplies true false = false := by decide
```

</details>

> 第三条　社会治安综合治理的根本任务是动员和组织全社会的力量，运用政治、经济、行政、法律、文化、教育等手段进行综合治理，预防和惩治违法犯罪，维护社会治安秩序，保障社会稳定。

[第 3 条 · 综合治理通过动员组织社会力量及运用多类治理手段实施 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合治理通过动员组织社会力量及运用多类治理手段实施。综合治理通过动员组织社会力量及运用多类治理手段实施以原文明示的两项条件合取判定。 -/
def governanceMobilization (socialParticipationOrganized multiSectorMethodsUsed : Bool) : Bool :=
  socialParticipationOrganized && multiSectorMethodsUsed

theorem governanceMobilizationCharacterization (socialParticipationOrganized multiSectorMethodsUsed : Bool) :
    governanceMobilization socialParticipationOrganized multiSectorMethodsUsed = true ↔ socialParticipationOrganized = true ∧ multiSectorMethodsUsed = true := by
  cases socialParticipationOrganized <;> cases multiSectorMethodsUsed <;> decide

example : governanceMobilization true true = true := by decide
example : governanceMobilization true false = false := by decide
```

</details>

> 第四条　社会治安综合治理必须遵循打防结合，预防为主的方针。坚持打击与防范并举，治标与治本兼顾，重在防范，重在治本，坚持专门工作与群众路线相结合及“谁主管，谁负责”的原则和“条块结合、以块为主”的属地管理原则，实行目标管理、领导责任查究和一票否决权制度。

[第 4 条 · 综合治理实行目标管理及领导责任查究 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合治理实行目标管理及领导责任查究。综合治理实行目标管理及领导责任查究以原文明示的两项条件合取判定。 -/
def governanceAccountability (objectiveManagementImplemented leadershipAccountabilityImplemented : Bool) : Bool :=
  objectiveManagementImplemented && leadershipAccountabilityImplemented

theorem governanceAccountabilityCharacterization (objectiveManagementImplemented leadershipAccountabilityImplemented : Bool) :
    governanceAccountability objectiveManagementImplemented leadershipAccountabilityImplemented = true ↔ objectiveManagementImplemented = true ∧ leadershipAccountabilityImplemented = true := by
  cases objectiveManagementImplemented <;> cases leadershipAccountabilityImplemented <;> decide

example : governanceAccountability true true = true := by decide
example : governanceAccountability true false = false := by decide
```

</details>

> 第五条　社会治安综合治理工作包括打击、防范、教育、管理、建设、改造工作。社会治安综合治理的主要工作是：
> （一）打击各种危害社会的违法犯罪活动，依法严惩严重危害社会治安的刑事犯罪分子；
> （二）采取各种措施，严格管理制度，加强治安防范工作，堵塞违法犯罪活动的漏洞；
> （三）加强对公民特别是青少年的思想政治教育和法制教育，提高文化、道德素质，增强法制观念，预防和减少违法犯罪；
> （四）鼓励群众自觉维护社会秩序，同违法犯罪行为作斗争；
> （五）积极排查调处、疏导民间各类矛盾纠纷，消除不安定因素；
> （六）加强对违法犯罪人员的教育、挽救、改造工作，妥善安置刑满释放和解除劳教的人员，减少重新违法犯罪；
> （七）加强铁路护路联防工作，保障铁路运输的安全畅通；
> （八）加强对流动人口、暂住人口、租赁房屋的治安管理，并使其治安管理工作规范化；
> （九）法律、法规规定的其他社会治安综合治理工作。

[第 5 条 · 第（三）项公民教育工作涵盖思想政治教育和法制教育 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项公民教育工作涵盖思想政治教育和法制教育。第（三）项公民教育工作涵盖思想政治教育和法制教育以原文明示的两项条件合取判定。 -/
def civicEducationCoverage (civicPoliticalInstruction legalInstruction : Bool) : Bool :=
  civicPoliticalInstruction && legalInstruction

theorem civicEducationCoverageCharacterization (civicPoliticalInstruction legalInstruction : Bool) :
    civicEducationCoverage civicPoliticalInstruction legalInstruction = true ↔ civicPoliticalInstruction = true ∧ legalInstruction = true := by
  cases civicPoliticalInstruction <;> cases legalInstruction <;> decide

example : civicEducationCoverage true true = true := by decide
example : civicEducationCoverage true false = false := by decide
```

</details>

> 第六条　各级人民政府要把社会治安综合治理工作纳入本地区经济社会发展总体规划和年度计划。

[第 6 条 · 各级政府将综合治理同时纳入经济社会发展总体规划和年度计划 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府将综合治理同时纳入经济社会发展总体规划和年度计划。各级政府将综合治理同时纳入经济社会发展总体规划和年度计划以原文明示的两项条件合取判定。 -/
def governancePlanningIncluded (includedInOverallPlan includedInAnnualPlan : Bool) : Bool :=
  includedInOverallPlan && includedInAnnualPlan

theorem governancePlanningIncludedCharacterization (includedInOverallPlan includedInAnnualPlan : Bool) :
    governancePlanningIncluded includedInOverallPlan includedInAnnualPlan = true ↔ includedInOverallPlan = true ∧ includedInAnnualPlan = true := by
  cases includedInOverallPlan <;> cases includedInAnnualPlan <;> decide

example : governancePlanningIncluded true true = true := by decide
example : governancePlanningIncluded true false = false := by decide
```

</details>

> 第七条　社会治安综合治理工作由各级人民政府统一组织实施。
> 公安机关是社会治安工作的主管部门，在社会治安综合治理工作中应当发挥职能作用。

[第 7 条 · 各级政府统一组织实施与公安机关主管职责 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府统一组织实施与公安机关主管职责。各级政府统一组织实施与公安机关主管职责以原文明示的两项条件合取判定。 -/
def governanceRolesAssigned (governmentOrganizesImplementation policeActsAsCompetentAuthority : Bool) : Bool :=
  governmentOrganizesImplementation && policeActsAsCompetentAuthority

theorem governanceRolesAssignedCharacterization (governmentOrganizesImplementation policeActsAsCompetentAuthority : Bool) :
    governanceRolesAssigned governmentOrganizesImplementation policeActsAsCompetentAuthority = true ↔ governmentOrganizesImplementation = true ∧ policeActsAsCompetentAuthority = true := by
  cases governmentOrganizesImplementation <;> cases policeActsAsCompetentAuthority <;> decide

example : governanceRolesAssigned true true = true := by decide
example : governanceRolesAssigned true false = false := by decide
```

</details>

> 第九条　各级社会治安综合治理机构的主要职责：
> （一）贯彻执行社会治安综合治理方针、政策和法律、法规；
> （二）贯彻执行上级有关社会治安综合治理工作计划并组织实施；
> （三）组织、指导、协调各部门、各单位落实综合治理措施；
> （四）监督、检查本行政区域社会治安综合治理领导责任制、目标管理责任制的落实；
> （五）定期分析社会治安形势，研究制定对策，总结推广社会治安综合治理工作经验；
> （六）办理社会治安综合治理的其他事项。

[第 9 条 · 第（二）项贯彻上级计划并组织实施 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项贯彻上级计划并组织实施。第（二）项贯彻上级计划并组织实施以原文明示的两项条件合取判定。 -/
def superiorPlanDutyMet (superiorPlanFollowed implementationOrganized : Bool) : Bool :=
  superiorPlanFollowed && implementationOrganized

theorem superiorPlanDutyMetCharacterization (superiorPlanFollowed implementationOrganized : Bool) :
    superiorPlanDutyMet superiorPlanFollowed implementationOrganized = true ↔ superiorPlanFollowed = true ∧ implementationOrganized = true := by
  cases superiorPlanFollowed <;> cases implementationOrganized <;> decide

example : superiorPlanDutyMet true true = true := by decide
example : superiorPlanDutyMet true false = false := by decide
```

</details>

> 第十一条　各级公安机关、人民检察院、人民法院、司法行政机关和人民武装警察部队应当严格依法履行职责，充分发挥在社会治安综合治理中的职能作用。
> （一）公安机关应当依法打击刑事犯罪，及时查处侦破各种危害社会治安的违法犯罪案件，妥善处置各种突发事件，做好治安防范工作，制定、落实各项治安管理制度，加强对特种行业及流动、暂住人口和租赁房屋的治安管理，疏导、调处各种民间纠纷，检查、指导各单位内部的安全防范和群防群治工作，做好对刑满释放、解除劳动教养人员的回访、帮教工作；
> （二）人民检察院应当通过依法行使检察职能，加强法律监督，提出检察建议，做好对监外执行人员改造的监督工作；
> （三）人民法院应当做好刑事案件的审判工作，及时处理行政、民事案件，防止矛盾激化；
> （四）司法行政机关应当加强对公民的法制宣传教育，做好对刑满释放和解除劳动教养人员的安置帮教工作，加强对人民调解组织的指导；
> （五）人民武装警察部队要积极开展警民联防，加强治安巡逻，做好内部保卫和执勤工作。

[第 11 条 · 第（四）项司法行政机关的法制宣传教育和人民调解组织指导职责 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项司法行政机关的法制宣传教育和人民调解组织指导职责。第（四）项司法行政机关的法制宣传教育和人民调解组织指导职责以原文明示的两项条件合取判定。 -/
def justiceAdministrationDuties (civicLegalEducationPromoted mediationOrganizationsGuided : Bool) : Bool :=
  civicLegalEducationPromoted && mediationOrganizationsGuided

theorem justiceAdministrationDutiesCharacterization (civicLegalEducationPromoted mediationOrganizationsGuided : Bool) :
    justiceAdministrationDuties civicLegalEducationPromoted mediationOrganizationsGuided = true ↔ civicLegalEducationPromoted = true ∧ mediationOrganizationsGuided = true := by
  cases civicLegalEducationPromoted <;> cases mediationOrganizationsGuided <;> decide

example : justiceAdministrationDuties true true = true := by decide
example : justiceAdministrationDuties true false = false := by decide
```

</details>

> 第十二条　各级教育行政部门和各类学校要注重学生的思想品德和法制教育，开展创建安全文明校园活动，健全学校治安保卫组织，建立和完善学校及其周边地区治安管理长效机制，落实社会治安防范措施。

[第 12 条 · 教育行政部门和学校的思想品德及法制教育 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育行政部门和学校的思想品德及法制教育。教育行政部门和学校的思想品德及法制教育以原文明示的两项条件合取判定。 -/
def studentEducationCoverage (moralEducation legalEducation : Bool) : Bool :=
  moralEducation && legalEducation

theorem studentEducationCoverageCharacterization (moralEducation legalEducation : Bool) :
    studentEducationCoverage moralEducation legalEducation = true ↔ moralEducation = true ∧ legalEducation = true := by
  cases moralEducation <;> cases legalEducation <;> decide

example : studentEducationCoverage true true = true := by decide
example : studentEducationCoverage true false = false := by decide
```

</details>

> 第十五条　劳动保障部门要做好促进就业和再就业工作，建立健全劳动关系协调机制，加强社会保障工作，维护社会稳定。

[第 15 条 · 劳动保障部门促进就业和再就业 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动保障部门促进就业和再就业。劳动保障部门促进就业和再就业以原文明示的两项条件合取判定。 -/
def employmentPromotionCoverage (employmentPromoted reemploymentPromoted : Bool) : Bool :=
  employmentPromoted && reemploymentPromoted

theorem employmentPromotionCoverageCharacterization (employmentPromoted reemploymentPromoted : Bool) :
    employmentPromotionCoverage employmentPromoted reemploymentPromoted = true ↔ employmentPromoted = true ∧ reemploymentPromoted = true := by
  cases employmentPromoted <;> cases reemploymentPromoted <;> decide

example : employmentPromotionCoverage true true = true := by decide
example : employmentPromotionCoverage true false = false := by decide
```

</details>

> 第十六条　民政部门要加强基层政权和群众性自治组织的建设，加强社区建设，强化对各种社会团体的管理，做好社会救助工作，保障困难群众的基本生活，维护社会稳定。

[第 16 条 · 民政部门的社区建设和社会救助职责 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政部门的社区建设和社会救助职责。民政部门的社区建设和社会救助职责以原文明示的两项条件合取判定。 -/
def civilAffairsCommunityDuties (communityDevelopmentSupported socialAssistanceProvided : Bool) : Bool :=
  communityDevelopmentSupported && socialAssistanceProvided

theorem civilAffairsCommunityDutiesCharacterization (communityDevelopmentSupported socialAssistanceProvided : Bool) :
    civilAffairsCommunityDuties communityDevelopmentSupported socialAssistanceProvided = true ↔ communityDevelopmentSupported = true ∧ socialAssistanceProvided = true := by
  cases communityDevelopmentSupported <;> cases socialAssistanceProvided <;> decide

example : civilAffairsCommunityDuties true true = true := by decide
example : civilAffairsCommunityDuties true false = false := by decide
```

</details>

> 第十七条　卫生和药监部门要加大公共卫生监督管理力度，保障人民群众的健康和生命安全。

[第 17 条 · 卫生和药监部门承担加强公共卫生监督管理的行政职责 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生和药监部门承担加强公共卫生监督管理的行政职责。卫生和药监部门承担加强公共卫生监督管理的行政职责以原文明示的两项条件合取判定。 -/
def publicHealthOversightDuty (healthOrDrugAuthority publicHealthOversightStrengthened : Bool) : Bool :=
  healthOrDrugAuthority && publicHealthOversightStrengthened

theorem publicHealthOversightDutyCharacterization (healthOrDrugAuthority publicHealthOversightStrengthened : Bool) :
    publicHealthOversightDuty healthOrDrugAuthority publicHealthOversightStrengthened = true ↔ healthOrDrugAuthority = true ∧ publicHealthOversightStrengthened = true := by
  cases healthOrDrugAuthority <;> cases publicHealthOversightStrengthened <;> decide

example : publicHealthOversightDuty true true = true := by decide
example : publicHealthOversightDuty true false = false := by decide
```

</details>

> 第十八条　铁道、交通、民航等部门要维护铁路、公路、车站、机场的运输秩序和治安秩序，配合公安机关打击破坏交通运输安全和利用交通运输工具进行的违法犯罪活动，打击车匪路霸，预防和减少交通运输事故。

[第 18 条 · 铁道交通民航等部门维护运输秩序并预防减少运输事故 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 铁道交通民航等部门维护运输秩序并预防减少运输事故。铁道交通民航等部门维护运输秩序并预防减少运输事故以原文明示的两项条件合取判定。 -/
def transportAdministrationDuties (transportOrderMaintained accidentPreventionSupported : Bool) : Bool :=
  transportOrderMaintained && accidentPreventionSupported

theorem transportAdministrationDutiesCharacterization (transportOrderMaintained accidentPreventionSupported : Bool) :
    transportAdministrationDuties transportOrderMaintained accidentPreventionSupported = true ↔ transportOrderMaintained = true ∧ accidentPreventionSupported = true := by
  cases transportOrderMaintained <;> cases accidentPreventionSupported <;> decide

example : transportAdministrationDuties true true = true := by decide
example : transportAdministrationDuties true false = false := by decide
```

</details>

> 第十九条　城建部门要结合城市总体规划的制定和实施，推进社会治安防范设施建设，指导物业管理公司参与社区治安防范工作。

[第 19 条 · 城建部门结合总体规划的制定与实施履行职责 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城建部门结合总体规划的制定与实施履行职责。城建部门结合总体规划的制定与实施履行职责以原文明示的两项条件合取判定。 -/
def planningStagesCovered (planFormulationConsidered planImplementationConsidered : Bool) : Bool :=
  planFormulationConsidered && planImplementationConsidered

theorem planningStagesCoveredCharacterization (planFormulationConsidered planImplementationConsidered : Bool) :
    planningStagesCovered planFormulationConsidered planImplementationConsidered = true ↔ planFormulationConsidered = true ∧ planImplementationConsidered = true := by
  cases planFormulationConsidered <;> cases planImplementationConsidered <;> decide

example : planningStagesCovered true true = true := by decide
example : planningStagesCovered true false = false := by decide
```

</details>

> 第二十条　经济贸易管理部门要指导和督促企业搞好安全保卫，减少和防止安全隐患与事故。

[第 20 条 · 经济贸易管理部门对企业履行安全保卫工作的指导及督促职责 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L242)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济贸易管理部门对企业履行安全保卫工作的指导及督促职责。经济贸易管理部门对企业履行安全保卫工作的指导及督促职责以原文明示的两项条件合取判定。 -/
def enterpriseGuidanceDuty (enterpriseGuided enterpriseSupervised : Bool) : Bool :=
  enterpriseGuided && enterpriseSupervised

theorem enterpriseGuidanceDutyCharacterization (enterpriseGuided enterpriseSupervised : Bool) :
    enterpriseGuidanceDuty enterpriseGuided enterpriseSupervised = true ↔ enterpriseGuided = true ∧ enterpriseSupervised = true := by
  cases enterpriseGuided <;> cases enterpriseSupervised <;> decide

example : enterpriseGuidanceDuty true true = true := by decide
example : enterpriseGuidanceDuty true false = false := by decide
```

</details>

> 第二十二条　工会、共青团、妇联应当在各自的工作范围内加强法制、道德、思想、纪律等方面的宣传教育；组织各种健康的群众性文化、体育、娱乐活动，抵御各种腐朽思想文化的侵蚀；配合有关部门做好保障妇女儿童、老年人和未成年人合法权益的工作。

[第 22 条 · 群团在各自工作范围内组织群众性文化和体育活动 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L257)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群团在各自工作范围内组织群众性文化和体育活动。群团在各自工作范围内组织群众性文化和体育活动以原文明示的两项条件合取判定。 -/
def massActivitiesCoverage (communityCulturalActivities communitySportsActivities : Bool) : Bool :=
  communityCulturalActivities && communitySportsActivities

theorem massActivitiesCoverageCharacterization (communityCulturalActivities communitySportsActivities : Bool) :
    massActivitiesCoverage communityCulturalActivities communitySportsActivities = true ↔ communityCulturalActivities = true ∧ communitySportsActivities = true := by
  cases communityCulturalActivities <;> cases communitySportsActivities <;> decide

example : massActivitiesCoverage true true = true := by decide
example : massActivitiesCoverage true false = false := by decide
```

</details>

> 第二十三条　社区居民委员会、村（牧）民委员会在社会治安综合治理中的主要责任：
> （一）对居（村、牧）民进行社会主义法制教育和道德教育；
> （二）制订和完善居民公约、村民公约，开展各种形式的精神文明创建活动；
> （三）建立健全群众性治安保卫组织和人民调解组织，做好治安防范工作，及时调解各种民间纠纷；
> （四）落实防盗、防火、防破坏和其他治安灾害事故的具体措施；
> （五）及时报告本辖区和涉及本辖区的群体性纠纷或者苗头，积极采取排解措施或者协助有关部门妥善处置；
> （六）做好本辖区违法人员、刑满释放和解除劳动教养等人员的安置帮教工作；
> （七）协助当地有关部门做好本村、本社区外来人员暂住、寄住和租赁房屋的管理工作；
> （八）参加乡、镇人民政府、街道办事处组织的社会治安综合治理活动；
> （九）组织居（村、牧）民参加治安联防，协助司法机关查处各类违法犯罪案件，做好禁赌、禁毒工作，反对邪教，制止封建迷信活动；
> （十）经常开展安全、文明社区创建活动；
> （十一）法律、法规规定的其他责任。

[第 23 条 · 第（二）项制定完善居民或村民公约并开展精神文明创建 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L272)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项制定完善居民或村民公约并开展精神文明创建。第（二）项制定完善居民或村民公约并开展精神文明创建以原文明示的两项条件合取判定。 -/
def communityConventionDuties (communityCovenantMaintained civicDevelopmentActivitiesHeld : Bool) : Bool :=
  communityCovenantMaintained && civicDevelopmentActivitiesHeld

theorem communityConventionDutiesCharacterization (communityCovenantMaintained civicDevelopmentActivitiesHeld : Bool) :
    communityConventionDuties communityCovenantMaintained civicDevelopmentActivitiesHeld = true ↔ communityCovenantMaintained = true ∧ civicDevelopmentActivitiesHeld = true := by
  cases communityCovenantMaintained <;> cases civicDevelopmentActivitiesHeld <;> decide

example : communityConventionDuties true true = true := by decide
example : communityConventionDuties true false = false := by decide
```

</details>

> 第二十五条　公民为维护社会治安，保护国家、集体财物和人民生命安全，同违法犯罪分子英勇斗争光荣牺牲的，依照国家有关规定，逐级报请省人民政府批准授予革命烈士称号，并根据国家有关规定，对其家属给予抚恤，不够烈士条件的，按照因公牺牲的规定办理。

[第 25 条 · 符合国家规定的烈士称号逐级报请省级政府批准 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L298)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合国家规定的烈士称号逐级报请省级政府批准。符合国家规定的烈士称号逐级报请省级政府批准以原文明示的两项条件合取判定。 -/
def martyrApprovalProcedure (submittedThroughAdministrativeLevels provincialGovernmentApproval : Bool) : Bool :=
  submittedThroughAdministrativeLevels && provincialGovernmentApproval

theorem martyrApprovalProcedureCharacterization (submittedThroughAdministrativeLevels provincialGovernmentApproval : Bool) :
    martyrApprovalProcedure submittedThroughAdministrativeLevels provincialGovernmentApproval = true ↔ submittedThroughAdministrativeLevels = true ∧ provincialGovernmentApproval = true := by
  cases submittedThroughAdministrativeLevels <;> cases provincialGovernmentApproval <;> decide

example : martyrApprovalProcedure true true = true := by decide
example : martyrApprovalProcedure true false = false := by decide
```

</details>

> 第二十七条　同违法犯罪分子作斗争致伤致残但有劳动能力的无业人员，劳动和社会保障、民政等部门应当优先推荐安置其就业。

[第 27 条 · 已符合因斗争致伤致残前提者的优先就业安置以无业且有劳动能力为条件 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L313)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已符合因斗争致伤致残前提者的优先就业安置以无业且有劳动能力为条件。已符合因斗争致伤致残前提者的优先就业安置以无业且有劳动能力为条件以原文明示的两项条件合取判定。 -/
def employmentPlacementPriority (unemployed ableToWork : Bool) : Bool :=
  unemployed && ableToWork

theorem employmentPlacementPriorityCharacterization (unemployed ableToWork : Bool) :
    employmentPlacementPriority unemployed ableToWork = true ↔ unemployed = true ∧ ableToWork = true := by
  cases unemployed <;> cases ableToWork <;> decide

example : employmentPlacementPriority true true = true := by decide
example : employmentPlacementPriority true false = false := by decide
```

</details>

> 第三十条　各地区、各部门、各单位对社会治安综合治理工作定期或者不定期进行检查；全市的社会治安综合治理工作每两年检查评比一次。

[第 30 条 · 全市综合治理检查评比周期为两年 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L328)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全市综合治理检查评比周期为两年。全市综合治理检查评比周期为两年按原文规定的数值、条件或责任类型判定。 -/
def cityReviewInterval (elapsedYears : Nat) : Bool :=
  decide (elapsedYears = 2)

theorem cityReviewIntervalRule : cityReviewInterval 2 = true := by
  rfl

example : cityReviewInterval 2 = true := by decide
example : cityReviewInterval 1 = false := by decide
```

</details>

> 第三十一条　符合下列条件之一的单位或者个人，由社会治安综合治理委员会提出建议，报请人民政府和有关部门批准，给予表彰、奖励：
> （一）落实社会治安综合治理领导责任和目标管理责任制成绩显著的；
> （二）检举、揭发违法犯罪行为，或者见义勇为，同违法犯罪分子作斗争事迹突出的；
> （三）协助公安、司法机关侦破重、特大案件的；
> （四）在治安防范、法制教育和社会帮教等各项工作中，做出显著成绩的；
> （五）积极排查调处各类矛盾纠纷，避免矛盾激化有突出功绩的；
> （六）为社会治安综合治理献计献策，经有关主管部门采纳实施后，取得显著社会效益的；
> （七）单位领导人和治安责任人尽职尽责，在社会治安综合治理中做出优异成绩的；
> （八）在社会治安综合治理工作中有其他突出贡献的。

[第 31 条 · 符合表彰条件者由综合治理委员会建议并报有权机关批准 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L342)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合表彰条件者由综合治理委员会建议并报有权机关批准。符合表彰条件者由综合治理委员会建议并报有权机关批准以原文明示的两项条件合取判定。 -/
def commendationProcedure (committeeRecommendation governmentAndRelevantDepartmentApproval : Bool) : Bool :=
  committeeRecommendation && governmentAndRelevantDepartmentApproval

theorem commendationProcedureCharacterization (committeeRecommendation governmentAndRelevantDepartmentApproval : Bool) :
    commendationProcedure committeeRecommendation governmentAndRelevantDepartmentApproval = true ↔ committeeRecommendation = true ∧ governmentAndRelevantDepartmentApproval = true := by
  cases committeeRecommendation <;> cases governmentAndRelevantDepartmentApproval <;> decide

example : commendationProcedure true true = true := by decide
example : commendationProcedure true false = false := by decide
```

</details>

> 第三十二条　经社会治安综合治理委员会考核，没有达到社会治安综合治理规定目标或者有下列情形之一的地区或者单位，给予通报批评、黄牌警告、直至实行“一票否决”，同时建议主管部门给予第一责任人、主要责任人和直接责任人适当的纪律处分；构成犯罪的，依法追究刑事责任。
> （一）因领导不重视，社会治安综合治理机构不健全，造成本地区或者本机关、团体、企事业单位治安秩序严重混乱的；
> （二）对不安定因素或者内部矛盾不及时化解，处置不力，造成严重后果，危害社会治安的；
> （三）存在重大治安隐患，经有关部门或者社会治安综合治理委员会提出警告、司法建议、检察建议、整改建议，拒不整改或者整改不力的；
> （四）因教育管理不力，本单位职工中违法犯罪情况严重的；
> （五）因本地区或者本单位领导工作不负责任，发生重大案件或者恶性事故，造成严重损失或者恶劣影响的；
> （六）因防范措施不落实，发生刑事案件或者治安灾害事故，使国家、集体财产遭受损失而不认真查处和改进工作的；
> 违反前款规定，被实行“一票否决”的，在规定期限内不得评选为文明、先进单位，其第一责任人、主要责任人和直接责任人，不得评选先进、模范，不得晋职、晋级。

[第 32 条 · 受到一票否决的单位在规定期限内失去文明和先进单位评选资格 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L365)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受到一票否决的单位在规定期限内失去文明和先进单位评选资格。受到一票否决的单位在规定期限内失去文明和先进单位评选资格以原文明示的两项条件合取判定。 -/
def awardSelectionBar (vetoApplied withinPrescribedPeriod : Bool) : Bool :=
  vetoApplied && withinPrescribedPeriod

theorem awardSelectionBarCharacterization (vetoApplied withinPrescribedPeriod : Bool) :
    awardSelectionBar vetoApplied withinPrescribedPeriod = true ↔ vetoApplied = true ∧ withinPrescribedPeriod = true := by
  cases vetoApplied <;> cases withinPrescribedPeriod <;> decide

example : awardSelectionBar true true = true := by decide
example : awardSelectionBar true false = false := by decide
```

</details>

> 第三十四条　司法、行政机关及其工作人员对公民、法人或者其他组织的举报不依法及时受理的，或者对公民、法人或者其他组织申请人身、财产合法权益的保护拒绝履行法定职责，造成损害的，负责赔偿，并由其单位或者上级主管部门依法给予主要负责人和直接责任人行政处分；情节严重构成犯罪的，依法追究刑事责任。

[第 34 条 · 有关机关或人员不依法及时受理举报并造成损害时承担赔偿责任 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L387)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关机关或人员不依法及时受理举报并造成损害时承担赔偿责任。有关机关或人员不依法及时受理举报并造成损害时承担赔偿责任以原文明示的两项条件合取判定。 -/
def reportHandlingCompensation (reportNotTimelyAcceptedAsRequired harmCaused : Bool) : Bool :=
  reportNotTimelyAcceptedAsRequired && harmCaused

theorem reportHandlingCompensationCharacterization (reportNotTimelyAcceptedAsRequired harmCaused : Bool) :
    reportHandlingCompensation reportNotTimelyAcceptedAsRequired harmCaused = true ↔ reportNotTimelyAcceptedAsRequired = true ∧ harmCaused = true := by
  cases reportNotTimelyAcceptedAsRequired <;> cases harmCaused <;> decide

example : reportHandlingCompensation true true = true := by decide
example : reportHandlingCompensation true false = false := by decide
```

</details>

> 第三十五条　群防群治组织在当地公安派出所的指导下进行工作，严格依法办事，接受社会监督，切实维护公民的合法权益。
> 群防群治组织成员徇私舞弊、敲诈勒索、侵害公民、法人或者其他组织合法权益的，由有关部门依法查处；情节严重构成犯罪的，依法追究刑事责任。

[第 35 条 · 群防群治组织依法办事并接受社会监督 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L402)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群防群治组织依法办事并接受社会监督。群防群治组织依法办事并接受社会监督以原文明示的两项条件合取判定。 -/
def communityOrganizationOversight (actsAccordingToLaw acceptsPublicOversight : Bool) : Bool :=
  actsAccordingToLaw && acceptsPublicOversight

theorem communityOrganizationOversightCharacterization (actsAccordingToLaw acceptsPublicOversight : Bool) :
    communityOrganizationOversight actsAccordingToLaw acceptsPublicOversight = true ↔ actsAccordingToLaw = true ∧ acceptsPublicOversight = true := by
  cases actsAccordingToLaw <;> cases acceptsPublicOversight <;> decide

example : communityOrganizationOversight true true = true := by decide
example : communityOrganizationOversight true false = false := by decide
```

</details>

> 第三十六条　对控告、检举、扭送违法犯罪嫌疑人员的公民进行打击报复的，由其所在单位或者有关部门依法给予行政处分或者治安处罚，情节严重构成犯罪的，依法追究刑事责任。

[第 36 条 · 对符合条文条件而受到打击报复的公民，行政处分由所在单位或有关部门依法办理 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L418)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对符合条文条件而受到打击报复的公民，行政处分由所在单位或有关部门依法办理。对符合条文条件而受到打击报复的公民，行政处分由所在单位或有关部门依法办理以原文明示的两项条件合取判定。 -/
def retaliationDisciplineRoute (retaliatedAgainstProtectedCitizen unitOrRelevantDepartmentActs : Bool) : Bool :=
  retaliatedAgainstProtectedCitizen && unitOrRelevantDepartmentActs

theorem retaliationDisciplineRouteCharacterization (retaliatedAgainstProtectedCitizen unitOrRelevantDepartmentActs : Bool) :
    retaliationDisciplineRoute retaliatedAgainstProtectedCitizen unitOrRelevantDepartmentActs = true ↔ retaliatedAgainstProtectedCitizen = true ∧ unitOrRelevantDepartmentActs = true := by
  cases retaliatedAgainstProtectedCitizen <;> cases unitOrRelevantDepartmentActs <;> decide

example : retaliationDisciplineRoute true true = true := by decide
example : retaliationDisciplineRoute true false = false := by decide
```

</details>

> 第三十七条　弄虚作假骗取荣誉的，由其所在单位或者主管部门或者当地社会治安综合治理委员会给予通报批评，并由当地县级以上地方社会治安综合治理委员会建议批准机关撤销其荣誉称号。

[第 37 条 · 骗取荣誉后撤销称号的建议由当地县级以上地方综合治理委员会提交批准机关 · 查看 Lean 形式化](西宁市社会治安综合治理条例.lean#L433)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骗取荣誉后撤销称号的建议由当地县级以上地方综合治理委员会提交批准机关。骗取荣誉后撤销称号的建议由当地县级以上地方综合治理委员会提交批准机关以原文明示的两项条件合取判定。 -/
def fraudulentHonorWithdrawalReferral (localCommitteeAtLeastCountyLevel referredToApprovingAuthority : Bool) : Bool :=
  localCommitteeAtLeastCountyLevel && referredToApprovingAuthority

theorem fraudulentHonorWithdrawalReferralCharacterization (localCommitteeAtLeastCountyLevel referredToApprovingAuthority : Bool) :
    fraudulentHonorWithdrawalReferral localCommitteeAtLeastCountyLevel referredToApprovingAuthority = true ↔ localCommitteeAtLeastCountyLevel = true ∧ referredToApprovingAuthority = true := by
  cases localCommitteeAtLeastCountyLevel <;> cases referredToApprovingAuthority <;> decide

example : fraudulentHonorWithdrawalReferral true true = true := by decide
example : fraudulentHonorWithdrawalReferral true false = false := by decide
```

</details>

### [西宁市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c)

2023年1月10日修订，2023年6月2日批准，国家库索引公布日2023年6月15日。

> 第十五条　列入国家、省、市级重点监控用水单位名录的取水量达到取水规模以上的用水单位应当按照国家有关规定和监测计量规范，安装用水计量在线监测设备，保存原始监测记录，并保证监测设备正常运行。

[第 15 条 · 全文 · 查看 Lean 形式化](西宁市节约用水条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMonitoringRequirement (listed scaleReached installed recordsRetained operating : Bool) : Prop :=
  (listed = true ∧ scaleReached = true) →
    installed = true ∧ recordsRetained = true ∧ operating = true

theorem missing_records_preclude_compliance (installed operating : Bool) :
    ¬ meetsMonitoringRequirement true true installed false operating := by
  intro meets
  cases (meets ⟨rfl, rfl⟩).2.1

example : meetsMonitoringRequirement true true true true true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true false true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true true false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement false true false false false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement true false false false false := by unfold meetsMonitoringRequirement; decide
```

</details>

### [西宁市防御雷电灾害条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7)

索引公布日 2021-05-12，施行日 2021-05-12。

> 第十三条　发（变）电设施和电力线路及相关辅助设施的雷电防护装置的检测工作，由具备资质和资格的检测机构的技术人员进行检测。

[第 13 条 · 发变电设施及电力线路相关防雷装置的检测人员条件 · 查看 Lean 形式化](西宁市防御雷电灾害条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发变电设施及电力线路相关防雷装置的检测人员条件。条文所列防雷装置由符合资质资格要求的检测机构技术人员检测。 -/
def meetsElectricalLightningInspectionRequirements
    (institutionMeetsQualifications isItsTechnician : Bool) : Bool :=
  institutionMeetsQualifications && isItsTechnician

theorem qualifiedInstitutionAloneIsInsufficient :
    meetsElectricalLightningInspectionRequirements true false = false := rfl

example : meetsElectricalLightningInspectionRequirements true true = true := by decide
example : meetsElectricalLightningInspectionRequirements false true = false := by decide
```

</details>

### [西宁市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750)

索引公布日 2021-05-12，施行日 2021-05-12。

> 第二条　本条例所称餐厨垃圾，是指从事餐饮业、单位供餐、食品加工、屠宰加工等单位和个人（以下简称餐厨垃圾产生单位）在生产和经营过程中产生的食物残余、食品加工废料、屠宰加工废料和废弃食用油脂。
> 前款所称的废弃食用油脂，包括不可再食用的动植物油脂和各类油水混合物。

[第 2 条 · 餐厨垃圾定义 · 查看 Lean 形式化](西宁市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾定义。餐厨垃圾须来自规定类型单位或个人的生产经营，并属于列举的废弃物。 -/
inductive Waste where
  | leftovers | foodScraps | slaughterScraps | inedibleOil | oilWater | other
def kitchenWaste (coveredProducer inBusiness : Bool) (waste : Waste) : Bool :=
  coveredProducer && inBusiness && (match waste with
    | .other => false
    | _ => true)
theorem businessOilWaterWaste : kitchenWaste true true .oilWater = true := by decide
example : kitchenWaste true true .foodScraps = true := by decide
example : kitchenWaste true false .leftovers = false := by decide
```

</details>

### [西宁市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729)

索引公布日 2026-10-13。

> 第二十五条　本条例自2026年12月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [西宁市人民代表大会及其常务委员会立法程序规定](原文/西宁市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 报告报送要求](条文补录2401.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 报告报送要求](条文补录2401.lean#L24) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 25 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 28 条 · 过半数](条文补录101.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 条件义务](条文补录401.lean#L15) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 报告报送要求](条文补录2401.lean#L37) · [第 34 条 · 数量下限](条文补录101.lean#L39) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 并列行为核对](条文补录2301.lean#L26) · [第 37 条 · 可选决策程序](条文补录3101.lean#L40) · [第 38 条 · 可选决策程序](条文补录3101.lean#L54) · [第 39 条 · 可选办理方式](条文补录3101.lean#L68) · [40](西宁市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 过半数](条文补录101.lean#L51) · [第 43 条 · 办理管理主体](条文补录2201.lean#L12) · [第 44 条 · 并列行为核对](条文补录2301.lean#L40) · [第 45 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 46 条 · 前件与履行记录](条文补录10701.lean#L30) · [第 47 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 48 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 49 条 · 期限余量](数值规则.lean#L11) · [第 50 条 · 公告发布主体](条文补录2201.lean#L25) · [第 51 条 · 条件义务](条文补录401.lean#L28) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 54 条 · 主体许可行为](条文补录901.lean#L12) · [第 55 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 56 条 · 何时开始施行](条文补录14201.lean#L14) |
| [西宁市全民义务植树条例](原文/西宁市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 5 条 · 未满周岁](条文补录101.lean#L65) · [第 6 条 · 条件许可行为](条文补录901.lean#L25) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L12) · [14](西宁市全民义务植树条例.lean#L11) · [第 15 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 16 条 · 处分对象及实施权限核对](条文补录8701.lean#L11) · [第 17 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 20 条 · 何时开始施行](条文补录14201.lean#L31) |
| [西宁市养犬管理条例](原文/西宁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f) | 45 | [1](西宁市养犬管理条例.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 开展活动](条文补录1701.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [8](西宁市养犬管理条例.lean#L26) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 分项义务](条文补录301.lean#L50) · [第 11 条 · 分项义务](条文补录301.lean#L70) · [12](西宁市养犬管理条例.lean#L42) · [第 13 条 · 分项义务](条文补录301.lean#L91) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [16](西宁市养犬管理条例.lean#L61) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L53) · [第 19 条 · 义务](行为规范001.lean#L57) · [20](西宁市养犬管理条例.lean#L76) · [第 21 条 · 日数余量](条文补录001.lean#L14) · [第 22 条 · 分项义务](条文补录301.lean#L111) · [第 23 条 · 未满周岁](条文补录101.lean#L79) · [24](西宁市养犬管理条例.lean#L92) · [25](西宁市养犬管理条例.lean#L115) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 立即办理](条文补录1201.lean#L13) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [29](西宁市养犬管理条例.lean#L130) · [30](西宁市养犬管理条例.lean#L145) · [31](西宁市养犬管理条例.lean#L161) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 期限余量](数值规则.lean#L24) · [第 34 条 · 条件义务](条文补录401.lean#L41) · [第 35 条 · 责任转致核对](条文补录3301.lean#L54) · [36](西宁市养犬管理条例.lean#L183) · [37](西宁市养犬管理条例.lean#L197) · [38](西宁市养犬管理条例.lean#L211) · [39](西宁市养犬管理条例.lean#L227) · [40](西宁市养犬管理条例.lean#L241) · [第 41 条 · 罚款区间](条文补录001.lean#L30) · [第 42 条 · 罚款区间](条文补录001.lean#L46) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 45 条 · 何时开始施行](条文补录001.lean#L60) |
| [西宁市城乡规划管理条例](原文/西宁市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 组织实施主体](条文补录2201.lean#L77) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L105) · [第 13 条 · 组织职责核对](条文补录2801.lean#L52) · [14](西宁市城乡规划管理条例.lean#L11) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 禁止](行为规范001.lean#L109) · [第 18 条 · 前置时点下的义务记录](条文补录12301.lean#L13) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L113) · [第 22 条 · 规划方案核对](条文补录1401.lean#L52) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 26 条 · 规划方案核对](条文补录1401.lean#L65) · [第 27 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 28 条 · 条件禁止](条文补录401.lean#L80) · [第 29 条 · 期间履责分支核对](条文补录3701.lean#L54) · [第 30 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 32 条 · 决定审批主体](条文补录2201.lean#L90) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 36 条 · 期限余量](数值规则.lean#L66) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 38 条 · 义务](行为规范001.lean#L117) · [第 39 条 · 及时办理](条文补录1201.lean#L78) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 41 条 · 直接负责事项](条文补录801.lean#L71) · [第 42 条 · 法律法规转致](条文补录1001.lean#L52) · [第 43 条 · 任一情形](条文补录001.lean#L235) · [第 44 条 · 责令事项核对](条文补录2601.lean#L26) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 46 条 · 罚款区间](条文补录001.lean#L252) · [第 47 条 · 罚款区间](条文补录001.lean#L270) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 49 条 · 何时开始施行](条文补录14201.lean#L59) |
| [西宁市城市园林绿化条例](原文/西宁市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14814.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L66) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L79) · [第 12 条 · 义务](行为规范001.lean#L143) · [第 13 条 · 数量下限](条文补录101.lean#L135) · [第 14 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L352) · [第 19 条 · 阶段义务](条文补录501.lean#L80) · [20](西宁市城市园林绿化条例.lean#L11) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 22 条 · 阶段义务](条文补录501.lean#L93) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 24 条 · 鼓励支持职责核对](条文补录2801.lean#L65) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 26 条 · 鼓励事项](条文补录1501.lean#L68) · [第 27 条 · 禁止](行为规范001.lean#L147) · [第 28 条 · 数量上限](条文补录101.lean#L154) · [第 29 条 · 工作日数余量](条文补录001.lean#L366) · [第 30 条 · 阶段义务](条文补录501.lean#L106) · [第 31 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 32 条 · 义务](行为规范001.lean#L151) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 35 条 · 禁止行为](条文补录001.lean#L379) · [第 36 条 · 义务](行为规范001.lean#L155) · [第 37 条 · 并列两项任务](条文补录1101.lean#L26) · [第 38 条 · 法律法规转致](条文补录1001.lean#L91) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 40 条 · 罚款区间](条文补录001.lean#L398) · [第 41 条 · 罚款区间](条文补录001.lean#L411) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 44 条 · 罚款区间](条文补录001.lean#L424) · [第 45 条 · 倍数罚款](条文补录101.lean#L166) · [第 46 条 · 罚款区间](数值规则.lean#L99) · [第 47 条 · 罚款区间](条文补录001.lean#L437) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 50 条 · 何时开始施行](条文补录14201.lean#L73) |
| [西宁市城市地下综合管廊管理条例](原文/西宁市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L332) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 6 条 · 主体权利行使](条文补录901.lean#L77) · [第 7 条 · 义务](行为规范001.lean#L162) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 13 条 · 期限余量](数值规则.lean#L112) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 15 条 · 规定要求核对](条文补录1401.lean#L91) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 18 条 · 条件许可行为](条文补录901.lean#L90) · [第 19 条 · 鼓励事项](条文补录1501.lean#L82) · [第 20 条 · 义务](行为规范001.lean#L166) · [第 21 条 · 分项义务](条文补录301.lean#L350) · [第 22 条 · 分项义务](条文补录301.lean#L370) · [第 23 条 · 义务](行为规范001.lean#L170) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [27](西宁市城市地下综合管廊管理条例.lean#L11) · [第 28 条 · 责任转致核对](条文补录3301.lean#L124) · [第 29 条 · 罚款区间](条文补录001.lean#L454) · [第 30 条 · 罚款区间](条文补录001.lean#L467) · [第 31 条 · 罚款区间](条文补录001.lean#L480) · [第 32 条 · 罚款区间](条文补录001.lean#L499) · [第 33 条 · 何时开始施行](条文补录001.lean#L512) |
| [西宁市城市建设档案管理条例](原文/西宁市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [9](西宁市城市建设档案管理条例.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 分项义务](条文补录301.lean#L30) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 17 条 · 制定文件](条文补录1601.lean#L77) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 规定要求核对](条文补录1401.lean#L104) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 21 条 · 规定要求核对](条文补录1401.lean#L117) · [第 22 条 · 责令事项核对](条文补录2601.lean#L40) · [第 23 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 24 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 25 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [27](西宁市城市建设档案管理条例.lean#L44) |
| [西宁市大气污染防治条例](原文/西宁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L391) · [3](西宁市大气污染防治条例.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L192) · [第 6 条 · 并列公开核对](条文补录2301.lean#L110) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [第 8 条 · 阶段义务](条文补录501.lean#L119) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L196) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 分句条件禁止](条文补录601.lean#L131) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L132) · [第 18 条 · 义务](行为规范001.lean#L200) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 20 条 · 禁令中的两个并列分支](条文补录11801.lean#L12) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 22 条 · 任一情形](条文补录001.lean#L567) · [第 23 条 · 并列三项任务](条文补录1101.lean#L65) · [第 24 条 · 会同办理](条文补录1201.lean#L130) · [第 25 条 · 规定要求核对](条文补录1401.lean#L143) · [第 26 条 · 义务](行为规范001.lean#L204) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 30 条 · 禁止](行为规范001.lean#L208) · [31](西宁市大气污染防治条例.lean#L27) · [第 32 条 · 及时办理](条文补录1201.lean#L143) · [33](西宁市大气污染防治条例.lean#L44) · [第 34 条 · 同句分段核对义务与禁止](条文补录14810.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L212) · [第 36 条 · 义务](行为规范001.lean#L216) · [第 37 条 · 鼓励事项](条文补录1501.lean#L96) · [第 38 条 · 鼓励事项](条文补录1501.lean#L110) · [第 39 条 · 加强工作](条文补录1701.lean#L38) · [第 40 条 · 制定文件](条文补录1601.lean#L116) · [第 41 条 · 分句条件义务](条文补录601.lean#L144) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 44 条 · 义务](行为规范001.lean#L220) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 46 条 · 分句条件义务](条文补录601.lean#L157) · [47](西宁市大气污染防治条例.lean#L56) · [第 48 条 · 条件义务](条文补录401.lean#L184) · [第 49 条 · 义务与禁止](条文补录601.lean#L170) · [第 50 条 · 标准规范核对](条文补录1401.lean#L156) · [第 51 条 · 前件和对应事项之事实前提](条文补录23001.lean#L8) · [第 52 条 · 直接禁止行为](条文补录14812.lean#L13) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 54 条 · 责任转致核对](条文补录3301.lean#L152) · [第 55 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 56 条 · 责令事项核对](条文补录2601.lean#L54) · [第 57 条 · 责令事项核对](条文补录2601.lean#L68) · [第 58 条 · 罚款区间](数值规则.lean#L142) · [第 59 条 · 任一情形](条文补录001.lean#L585) · [第 60 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 61 条 · 何时开始施行](条文补录14201.lean#L101) |
| [西宁市市容环境卫生管理条例](原文/西宁市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](西宁市市容环境卫生管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L258) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 9 条 · 鼓励事项](条文补录1501.lean#L124) · [第 10 条 · 表彰适用对象核对](条文补录14802.lean#L12) · [第 11 条 · 并列两项任务](条文补录1101.lean#L78) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [13](西宁市市容环境卫生管理条例.lean#L28) · [第 14 条 · 及时办理](条文补录1201.lean#L169) · [第 15 条 · 并列时效核对](条文补录2301.lean#L124) · [第 16 条 · 禁止](行为规范001.lean#L262) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 并列行为核对](条文补录2301.lean#L138) · [第 21 条 · 标准规范核对](条文补录1401.lean#L169) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 25 条 · 分句条件义务](条文补录601.lean#L183) · [第 26 条 · 禁止行为](条文补录001.lean#L655) · [第 27 条 · 标准规范核对](条文补录1401.lean#L182) · [第 28 条 · 条件下的义务与禁止](条文补录601.lean#L196) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 30 条 · 义务](行为规范001.lean#L266) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 32 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 33 条 · 规定要求核对](条文补录1401.lean#L195) · [第 34 条 · 主语或事项与履行记录](条文补录14805.lean#L12) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 36 条 · 限期指令核对](条文补录2601.lean#L82) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 39 条 · 义务](行为规范001.lean#L270) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 41 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [第 42 条 · 法律法规转致](条文补录1001.lean#L169) · [第 43 条 · 罚款区间](条文补录001.lean#L677) · [第 44 条 · 罚款区间](条文补录001.lean#L690) · [第 45 条 · 罚款区间](条文补录001.lean#L703) · [第 46 条 · 罚款区间](条文补录001.lean#L716) · [第 47 条 · 罚款区间](条文补录001.lean#L729) · [第 48 条 · 罚款区间](条文补录001.lean#L742) · [第 49 条 · 罚款区间](数值规则.lean#L168) · [第 50 条 · 罚款区间](条文补录001.lean#L755) · [第 51 条 · 罚款区间](条文补录001.lean#L768) · [第 52 条 · 罚款区间](条文补录001.lean#L781) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 54 条 · 罚款区间](条文补录001.lean#L794) · [第 55 条 · 罚款区间](条文补录001.lean#L807) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L182) · [57](西宁市市容环境卫生管理条例.lean#L45) · [第 58 条 · 完整前件与可选分支](条文补录14803.lean#L28) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 60 条 · 何时开始施行](条文补录14201.lean#L115) |
| [西宁市市政设施管理条例](原文/西宁市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [3](西宁市市政设施管理条例.lean#L11) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 并列三项任务](条文补录1101.lean#L91) · [第 10 条 · 义务](行为规范001.lean#L277) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 14 条 · 标准规范核对](条文补录1401.lean#L208) · [第 15 条 · 阶段义务](条文补录501.lean#L145) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 19 条 · 条件义务](条文补录401.lean#L223) · [第 20 条 · 条件义务](条文补录401.lean#L236) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L281) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 并列三项任务](条文补录1101.lean#L104) · [第 25 条 · 义务](行为规范001.lean#L285) · [第 26 条 · 鼓励事项](条文补录1501.lean#L152) · [第 27 条 · 禁止行为](条文补录001.lean#L820) · [第 28 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 29 条 · 并列行为核对](条文补录2301.lean#L152) · [第 30 条 · 分句条件义务](条文补录601.lean#L209) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 32 条 · 分句条件义务](条文补录601.lean#L222) · [第 33 条 · 条件义务](条文补录401.lean#L249) · [第 34 条 · 禁止行为](条文补录001.lean#L838) · [第 35 条 · 并列两项任务](条文补录1101.lean#L117) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [37](西宁市市政设施管理条例.lean#L30) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 39 条 · 条件义务](条文补录401.lean#L262) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 42 条 · 禁止行为](条文补录001.lean#L858) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 44 条 · 条件义务](条文补录401.lean#L275) · [第 45 条 · 责任转致核对](条文补录3301.lean#L180) · [第 46 条 · 限期指令核对](条文补录2601.lean#L96) · [第 47 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 48 条 · 罚款区间](条文补录001.lean#L877) · [第 49 条 · 罚款区间](数值规则.lean#L181) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 51 条 · 何时开始施行](条文补录001.lean#L890) |
| [西宁市建设工程抗震设防要求和地震安全性评价管理条例](原文/西宁市建设工程抗震设防要求和地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49) | 23 | [1](西宁市建设工程抗震设防要求和地震安全性评价管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L423) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [5](西宁市建设工程抗震设防要求和地震安全性评价管理条例.lean#L26) · [第 6 条 · 条件禁止](条文补录401.lean#L288) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 8 条 · 义务](行为规范001.lean#L292) · [第 9 条 · 并列两项任务](条文补录1101.lean#L130) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 11 条 · 办理程度核对](条文补录2501.lean#L52) · [第 12 条 · 全部条件](条文补录001.lean#L903) · [第 13 条 · 禁止](行为规范001.lean#L296) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 15 条 · 普遍禁止](条文补录701.lean#L40) · [第 16 条 · 分句条件义务](条文补录601.lean#L248) · [第 17 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 18 条 · 罚款区间](数值规则.lean#L194) · [第 19 条 · 任一情形](条文补录001.lean#L918) · [第 20 条 · 罚款区间](条文补录001.lean#L933) · [第 21 条 · 罚款区间](条文补录001.lean#L948) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 23 条 · 何时开始施行](条文补录14201.lean#L129) |
| [西宁市建设绿色发展样板城市促进条例](原文/西宁市建设绿色发展样板城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L234) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 并列三项任务](条文补录1101.lean#L247) · [第 7 条 · 表彰适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [9](西宁市建设绿色发展样板城市促进条例.lean#L11) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 14 条 · 推动职责核对](条文补录2801.lean#L91) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 16 条 · 并列两项任务](条文补录1101.lean#L260) · [第 17 条 · 义务](行为规范001.lean#L326) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 22 条 · 开展活动](条文补录1701.lean#L103) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 25 条 · 推进职责核对](条文补录2801.lean#L117) · [第 26 条 · 标准规范核对](条文补录1401.lean#L247) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 29 条 · 加强工作](条文补录1701.lean#L116) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 31 条 · 加强工作](条文补录1701.lean#L129) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 35 条 · 义务](行为规范001.lean#L330) · [第 36 条 · 逐年办理](条文补录1201.lean#L221) · [第 37 条 · 义务](行为规范001.lean#L334) · [第 38 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 43 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 44 条 · 同版引条前件](条文补录10201.lean#L12) · [第 45 条 · 罚款区间](数值规则.lean#L207) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 48 条 · 任一情形](条文补录001.lean#L976) · [第 49 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [50](西宁市建设绿色发展样板城市促进条例.lean#L47) · [第 51 条 · 何时开始施行](条文补录001.lean#L994) |
| [西宁市文明行为促进条例](原文/西宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L476) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 8 条 · 义务](行为规范001.lean#L359) · [第 9 条 · 规定要求核对](条文补录1401.lean#L260) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 12 条 · 分句条件义务](条文补录601.lean#L287) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 14 条 · 义务与禁止](条文补录601.lean#L300) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [19](西宁市文明行为促进条例.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L301) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 22 条 · 义务](行为规范001.lean#L363) · [第 23 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 24 条 · 机构身份与应办事项记录](条文补录14808.lean#L10) · [第 25 条 · 并列两项任务](条文补录1101.lean#L299) · [第 26 条 · 义务](行为规范001.lean#L367) · [第 27 条 · 义务](行为规范001.lean#L371) · [第 28 条 · 义务](行为规范001.lean#L375) · [第 29 条 · 义务](行为规范001.lean#L379) · [第 30 条 · 义务](行为规范001.lean#L383) · [第 31 条 · 义务](行为规范001.lean#L387) · [第 32 条 · 并列两项任务](条文补录1101.lean#L312) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 34 条 · 并列三项任务](条文补录1101.lean#L325) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 36 条 · 结合情形核对](条文补录2701.lean#L90) · [第 37 条 · 层级履行核对](条文补录4701.lean#L118) · [第 38 条 · 社会公开](条文补录1201.lean#L234) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 41 条 · 义务](行为规范001.lean#L391) · [第 42 条 · 罚款区间](条文补录001.lean#L1052) · [第 43 条 · 罚款区间](条文补录001.lean#L1065) · [第 44 条 · 罚款区间](条文补录001.lean#L1078) · [第 45 条 · 罚款区间](条文补录001.lean#L1091) · [第 46 条 · 罚款区间](条文补录001.lean#L1104) · [第 47 条 · 罚款区间](条文补录001.lean#L1117) · [第 48 条 · 罚款区间](条文补录001.lean#L1130) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 50 条 · 罚款区间](数值规则.lean#L248) · [第 51 条 · 罚款区间](条文补录001.lean#L1143) · [第 52 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 53 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 54 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 55 条 · 罚款区间](条文补录001.lean#L1156) · [第 56 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 57 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 58 条 · 条件义务](条文补录401.lean#L314) · [第 59 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 60 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 61 条 · 处理依据转引核对](条文补录14804.lean#L11) · [第 62 条 · 何时开始施行](条文补录001.lean#L1169) |
| [西宁市有诉必应马上办工作条例](原文/西宁市有诉必应马上办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [4](西宁市有诉必应马上办工作条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L417) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 7 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 8 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 11 条 · 并列四项任务](条文补录1101.lean#L351) · [第 12 条 · 义务](行为规范001.lean#L421) · [第 13 条 · 期限余量](数值规则.lean#L274) · [第 14 条 · 通知告知要求](条文补录2401.lean#L50) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 16 条 · 及时办理](条文补录1201.lean#L260) · [第 17 条 · 及时办理](条文补录1201.lean#L273) · [第 18 条 · 任一情形](条文补录001.lean#L1281) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L82) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L233) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 23 条 · 及时办理](条文补录1201.lean#L286) · [第 24 条 · 义务](行为规范001.lean#L425) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 27 条 · 层级履行核对](条文补录4701.lean#L133) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 29 条 · 周期办理](条文补录1201.lean#L299) · [第 30 条 · 明示途径核对](条文补录2701.lean#L103) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 33 条 · 责任转致核对](条文补录3301.lean#L236) · [第 34 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 35 条 · 何时开始施行](条文补录001.lean#L1298) |
| [西宁市服务行业环境保护管理条例](原文/西宁市服务行业环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [2](西宁市服务行业环境保护管理条例.lean#L11) · [第 3 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L251) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 6 条 · 义务](行为规范001.lean#L432) · [第 7 条 · 规定要求核对](条文补录1401.lean#L299) · [第 8 条 · 分项义务](条文补录301.lean#L699) · [第 9 条 · 符合要求核对](条文补录3801.lean#L124) · [第 10 条 · 社会公开](条文补录1201.lean#L312) · [第 11 条 · 义务](行为规范001.lean#L436) · [第 12 条 · 期限余量](数值规则.lean#L293) · [13](西宁市服务行业环境保护管理条例.lean#L26) · [第 14 条 · 任一情形](条文补录001.lean#L1311) · [第 15 条 · 适用语境与履行义务](条文补录14813.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 17 条 · 分项义务](条文补录301.lean#L717) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L325) · [20](西宁市服务行业环境保护管理条例.lean#L41) · [第 21 条 · 禁令中的两个并列分支](条文补录11801.lean#L30) · [第 22 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 23 条 · 法律法规转致](条文补录1001.lean#L312) · [第 24 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 25 条 · 何时开始施行](条文补录14201.lean#L171) |
| [西宁市殡葬管理条例](原文/西宁市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L738) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 职责分工事项](条文补录801.lean#L266) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 9 条 · 制定编制主体](条文补录2201.lean#L129) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L221) · [11](西宁市殡葬管理条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 13 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 16 条 · 配合职责核对](条文补录2801.lean#L182) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 18 条 · 明示严禁分句的触发与排除](条文补录30201.lean#L32) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 20 条 · 及时办理](条文补录1201.lean#L338) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 23 条 · 数量上限](条文补录101.lean#L211) · [第 24 条 · 指定主体实际经办的核对](条文补录14807.lean#L10) · [第 25 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 26 条 · 主体权利行使](条文补录901.lean#L129) · [第 27 条 · 分项禁止](条文补录301.lean#L754) · [第 28 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 30 条 · 倍数罚款](条文补录101.lean#L224) · [第 31 条 · 倍数罚款](条文补录101.lean#L238) · [第 32 条 · 限期指令核对](条文补录2601.lean#L110) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 36 条 · 何时开始施行](条文补录14201.lean#L185) |
| [西宁市水资源管理条例](原文/西宁市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L775) · [3](西宁市水资源管理条例.lean#L11) · [第 4 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 7 条 · 明示途径核对](条文补录2701.lean#L116) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L130) · [第 9 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L327) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 14 条 · 期限余量](数值规则.lean#L307) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 16 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 17 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 18 条 · 阶段义务](条文补录501.lean#L171) · [第 19 条 · 义务](行为规范001.lean#L443) · [第 20 条 · 层级履行核对](条文补录4701.lean#L148) · [第 21 条 · 制定文件](条文补录1601.lean#L324) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L250) · [第 24 条 · 罚款区间](条文补录001.lean#L1326) · [第 25 条 · 罚款区间](条文补录001.lean#L1339) · [第 26 条 · 何时开始施行](条文补录14201.lean#L199) |
| [西宁市消防条例](原文/西宁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L792) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 职责分工事项](条文补录801.lean#L281) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [6](西宁市消防条例.lean#L11) · [7](西宁市消防条例.lean#L35) · [第 8 条 · 普遍禁止](条文补录701.lean#L92) · [第 9 条 · 逐年办理](条文补录1201.lean#L351) · [第 10 条 · 规定要求核对](条文补录1401.lean#L312) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 标准规范核对](条文补录1401.lean#L325) · [第 14 条 · 分项禁止](条文补录301.lean#L808) · [第 15 条 · 直接负责事项](条文补录801.lean#L296) · [第 16 条 · 条件义务](条文补录401.lean#L340) · [第 17 条 · 义务](行为规范001.lean#L450) · [第 18 条 · 并列两项任务](条文补录1101.lean#L364) · [第 19 条 · 罚款区间](数值规则.lean#L321) · [第 20 条 · 处罚转致核对](条文补录3301.lean#L264) · [第 21 条 · 何时开始施行](条文补录001.lean#L1352) |
| [西宁市生活垃圾分类管理条例](原文/西宁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L1009) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 机构身份与可选事项记录](条文补录14808.lean#L28) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 6 条 · 村居委员会职责](条文补录701.lean#L118) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 8 条 · 直接负责事项](条文补录801.lean#L326) · [第 9 条 · 并列四项任务](条文补录1101.lean#L494) · [第 10 条 · 并列三项任务](条文补录1101.lean#L507) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 12 条 · 鼓励事项](条文补录1501.lean#L236) · [第 13 条 · 义务](行为规范001.lean#L479) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L483) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 18 条 · 制定文件](条文补录1601.lean#L402) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 20 条 · 并列两项任务](条文补录1101.lean#L520) · [第 21 条 · 义务](行为规范001.lean#L487) · [第 22 条 · 规定要求核对](条文补录1401.lean#L351) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 24 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 26 条 · 义务](行为规范001.lean#L491) · [第 27 条 · 条件义务](条文补录401.lean#L418) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 30 条 · 办理管理主体](条文补录2201.lean#L142) · [第 31 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L114) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 33 条 · 及时办理](条文补录1201.lean#L377) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 35 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 36 条 · 数量上限](条文补录101.lean#L307) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 39 条 · 条件许可行为](条文补录901.lean#L194) · [第 40 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L45) · [第 41 条 · 提前量](条文补录101.lean#L322) · [第 42 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 44 条 · 义务](行为规范001.lean#L495) · [第 45 条 · 立即办理](条文补录1201.lean#L390) · [第 46 条 · 社会公开](条文补录1201.lean#L403) · [第 47 条 · 并列义务](条文补录401.lean#L431) · [第 48 条 · 义务](行为规范001.lean#L499) · [第 49 条 · 责任转致核对](条文补录3301.lean#L320) · [第 50 条 · 罚款区间](条文补录001.lean#L1622) · [第 51 条 · 罚款区间](条文补录001.lean#L1635) · [第 52 条 · 罚款区间](条文补录001.lean#L1649) · [第 53 条 · 罚款区间](条文补录001.lean#L1662) · [第 54 条 · 罚款区间](条文补录001.lean#L1675) · [第 55 条 · 罚款区间](数值规则.lean#L364) · [第 56 条 · 处分对象及认定核对](条文补录14804.lean#L29) · [57](西宁市生活垃圾分类管理条例.lean#L11) · [第 58 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 59 条 · 何时开始施行](条文补录001.lean#L1688) |
| [西宁市社会治安综合治理条例](原文/西宁市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db) | 39 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](西宁市社会治安综合治理条例.lean#L11) · [3](西宁市社会治安综合治理条例.lean#L26) · [4](西宁市社会治安综合治理条例.lean#L41) · [5](西宁市社会治安综合治理条例.lean#L56) · [6](西宁市社会治安综合治理条例.lean#L80) · [7](西宁市社会治安综合治理条例.lean#L95) · [第 8 条 · 直接负责事项](条文补录801.lean#L356) · [9](西宁市社会治安综合治理条例.lean#L111) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [11](西宁市社会治安综合治理条例.lean#L132) · [12](西宁市社会治安综合治理条例.lean#L152) · [第 13 条 · 加强工作](条文补录1701.lean#L207) · [第 14 条 · 义务](行为规范001.lean#L545) · [15](西宁市社会治安综合治理条例.lean#L167) · [16](西宁市社会治安综合治理条例.lean#L182) · [17](西宁市社会治安综合治理条例.lean#L197) · [18](西宁市社会治安综合治理条例.lean#L212) · [19](西宁市社会治安综合治理条例.lean#L227) · [20](西宁市社会治安综合治理条例.lean#L242) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [22](西宁市社会治安综合治理条例.lean#L257) · [23](西宁市社会治安综合治理条例.lean#L272) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [25](西宁市社会治安综合治理条例.lean#L298) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L391) · [27](西宁市社会治安综合治理条例.lean#L313) · [第 28 条 · 可选行为记录](条文补录14809.lean#L12) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L441) · [30](西宁市社会治安综合治理条例.lean#L328) · [31](西宁市社会治安综合治理条例.lean#L342) · [32](西宁市社会治安综合治理条例.lean#L365) · [第 33 条 · 期限余量](数值规则.lean#L391) · [34](西宁市社会治安综合治理条例.lean#L387) · [35](西宁市社会治安综合治理条例.lean#L402) · [36](西宁市社会治安综合治理条例.lean#L418) · [37](西宁市社会治安综合治理条例.lean#L433) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 39 条 · 何时开始施行](条文补录14401.lean#L14) |
| [西宁市节约用水条例](原文/西宁市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L1083) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 层级职责核对](条文补录4701.lean#L163) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 7 条 · 并列两项任务](条文补录1101.lean#L546) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 12 条 · 并列两项任务](条文补录1101.lean#L559) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 14 条 · 义务](行为规范001.lean#L552) · [15](西宁市节约用水条例.lean#L15) · [第 16 条 · 义务](行为规范001.lean#L556) · [第 17 条 · 并列两项任务](条文补录1101.lean#L572) · [第 18 条 · 并列四项任务](条文补录1101.lean#L585) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L237) · [第 21 条 · 并列两项任务](条文补录1101.lean#L598) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 23 条 · 责任转致核对](条文补录3301.lean#L348) · [第 24 条 · 罚款区间](条文补录001.lean#L1823) · [第 25 条 · 罚款区间](条文补录001.lean#L1837) · [第 26 条 · 何时开始施行](条文补录001.lean#L1850) |
| [西宁市防御雷电灾害条例](原文/西宁市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 4 条 · 义务](行为规范001.lean#L563) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 6 条 · 阶段义务](条文补录501.lean#L223) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 8 条 · 工作日数余量](条文补录001.lean#L1863) · [第 9 条 · 义务](行为规范001.lean#L567) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 11 条 · 期限余量](数值规则.lean#L404) · [第 12 条 · 义务](行为规范001.lean#L571) · [13](西宁市防御雷电灾害条例.lean#L11) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 16 条 · 直接负责事项](条文补录801.lean#L371) · [第 17 条 · 及时办理](条文补录1201.lean#L429) · [第 18 条 · 及时办理](条文补录1201.lean#L442) · [第 19 条 · 普遍禁止](条文补录701.lean#L144) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 21 条 · 责任转致核对](条文补录3301.lean#L362) · [第 22 条 · 何时开始施行](条文补录14201.lean#L255) |
| [西宁市餐厨垃圾管理条例](原文/西宁市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [2](西宁市餐厨垃圾管理条例.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 4 条 · 政策表述与方式](条文补录1901.lean#L251) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 9 条 · 义务](行为规范001.lean#L578) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 11 条 · 标准规范核对](条文补录1401.lean#L390) · [第 12 条 · 义务](行为规范001.lean#L582) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 禁止行为](条文补录001.lean#L1878) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 16 条 · 义务](行为规范001.lean#L586) · [第 17 条 · 清单义务适用](条文补录2001.lean#L69) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 19 条 · 禁止行为](条文补录001.lean#L1896) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 21 条 · 标准规范核对](条文补录1401.lean#L403) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L229) · [第 23 条 · 义务](行为规范001.lean#L590) · [第 24 条 · 数量下限](条文补录101.lean#L334) · [第 25 条 · 清单义务适用](条文补录2001.lean#L83) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 27 条 · 义务与禁止](条文补录601.lean#L417) · [第 28 条 · 义务](行为规范001.lean#L594) · [第 29 条 · 条件义务](条文补录401.lean#L470) · [第 30 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L598) · [第 32 条 · 倍数罚款](条文补录101.lean#L353) · [第 33 条 · 罚款区间](条文补录001.lean#L1912) · [第 34 条 · 罚款区间](条文补录001.lean#L1926) · [第 35 条 · 罚款区间](条文补录001.lean#L1939) · [第 36 条 · 罚款区间](数值规则.lean#L417) · [第 37 条 · 罚款区间](条文补录001.lean#L1953) · [第 38 条 · 罚款区间](条文补录001.lean#L1966) · [第 39 条 · 罚款区间](条文补录001.lean#L1979) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 41 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 42 条 · 何时开始施行](条文补录14201.lean#L269) |
| [西宁市出租汽车客运管理条例](原文/西宁市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 3 条 · 鼓励事项](条文补录1501.lean#L54) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 并列原则核对](条文补录1401.lean#L26) · [第 6 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 7 条 · 全部条件](条文补录001.lean#L73) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 分项义务](条文补录301.lean#L133) · [第 10 条 · 期限余量](数值规则.lean#L38) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 14 条 · 提前量](条文补录101.lean#L99) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L155) · [第 17 条 · 分项义务](条文补录301.lean#L179) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 20 条 · 禁止](行为规范001.lean#L64) · [第 21 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 22 条 · 任一情形](条文补录001.lean#L92) · [第 23 条 · 责任转致核对](条文补录3301.lean#L68) · [第 24 条 · 罚款区间](条文补录001.lean#L110) · [第 25 条 · 罚款区间](条文补录001.lean#L123) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L140) |
| [西宁市南北山绿化管理条例](原文/西宁市南北山绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L208) · [第 6 条 · 主体权利行使](条文补录901.lean#L51) · [第 7 条 · 条件义务](条文补录401.lean#L54) · [第 8 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 9 条 · 分项义务](条文补录301.lean#L229) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 征求职责核对](条文补录2801.lean#L26) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 事后授权分支核对](条文补录3701.lean#L40) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 19 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 20 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L11) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 22 条 · 义务](行为规范001.lean#L71) · [第 23 条 · 义务](行为规范001.lean#L75) · [第 24 条 · 义务](行为规范001.lean#L79) · [第 25 条 · 义务](行为规范001.lean#L83) · [第 26 条 · 义务](行为规范001.lean#L87) · [第 27 条 · 义务](行为规范001.lean#L91) · [第 28 条 · 禁止行为](条文补录001.lean#L153) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 33 条 · 责任转致核对](条文补录3301.lean#L82) · [第 34 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 35 条 · 罚款区间](数值规则.lean#L53) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 37 条 · 何时开始施行](条文补录14201.lean#L45) |
| [西宁市噪声污染防治条例](原文/西宁市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L250) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 6 条 · 及时办理](条文补录1201.lean#L26) · [第 7 条 · 会同办理](条文补录1201.lean#L39) · [第 8 条 · 提前量](条文补录101.lean#L110) · [第 9 条 · 并列依据核对](条文补录2301.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 12 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 13 条 · 规定要求核对](条文补录1401.lean#L39) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 办理管理主体](条文补录2201.lean#L64) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 责任转致核对](条文补录3301.lean#L96) · [第 20 条 · 罚款区间](条文补录001.lean#L173) · [第 21 条 · 罚款区间](条文补录001.lean#L189) · [第 22 条 · 罚款区间](条文补录001.lean#L202) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 罚款区间](条文补录001.lean#L218) · [25](施行日期.lean#L1) |
| [西宁市城市供水用水条例](原文/西宁市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L30) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 规划方案核对](条文补录1401.lean#L78) · [第 9 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 11 条 · 配合办理义务核对](条文补录4401.lean#L12) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L93) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 19 条 · 禁止行为](条文补录001.lean#L283) · [第 20 条 · 及时办理](条文补录1201.lean#L91) · [第 21 条 · 分项义务](条文补录301.lean#L283) · [第 22 条 · 义务](行为规范001.lean#L124) · [第 23 条 · 义务](行为规范001.lean#L128) · [第 24 条 · 立即办理](条文补录1201.lean#L104) · [第 25 条 · 义务](行为规范001.lean#L132) · [第 26 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 27 条 · 并列义务](条文补录401.lean#L119) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 32 条 · 条件义务](条文补录401.lean#L132) · [第 33 条 · 条件义务](条文补录401.lean#L145) · [第 34 条 · 分项禁止](条文补录301.lean#L310) · [第 35 条 · 义务](行为规范001.lean#L136) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 37 条 · 罚款区间](数值规则.lean#L81) · [第 38 条 · 倍数罚款](条文补录101.lean#L121) · [第 39 条 · 罚款区间](条文补录001.lean#L300) · [第 40 条 · 罚款区间](条文补录001.lean#L313) · [第 41 条 · 罚款区间](条文补录001.lean#L326) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 43 条 · 何时开始施行](条文补录001.lean#L339) |
| [西宁市城市房地产开发经营管理条例](原文/西宁市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 并列行为核对](条文补录2301.lean#L96) · [第 6 条 · 期限余量](数值规则.lean#L126) · [第 7 条 · 并列三项任务](条文补录1101.lean#L39) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L177) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 13 条 · 并列义务](条文补录401.lean#L158) · [第 14 条 · 符合要求核对](条文补录3801.lean#L68) · [第 15 条 · 日数余量](条文补录001.lean#L525) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 17 条 · 制定编制主体](条文补录2201.lean#L103) · [第 18 条 · 日数余量](条文补录001.lean#L539) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 条件义务](条文补录401.lean#L171) · [第 22 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 23 条 · 禁止](行为规范001.lean#L181) · [第 24 条 · 标准规范核对](条文补录1401.lean#L130) · [第 25 条 · 制定编制主体](条文补录2201.lean#L116) · [第 26 条 · 签署事项核对](条文补录3001.lean#L25) · [第 27 条 · 另有约定援引核对](条文补录8001.lean#L11) · [第 28 条 · 日数余量](条文补录001.lean#L553) · [第 29 条 · 义务](行为规范001.lean#L185) · [第 30 条 · 责任转致核对](条文补录3301.lean#L138) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L87) |
| [西宁市安全生产条例](原文/西宁市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L407) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 9 条 · 义务](行为规范001.lean#L227) · [第 10 条 · 义务](行为规范001.lean#L231) · [第 11 条 · 义务](行为规范001.lean#L235) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 13 条 · 禁止](行为规范001.lean#L239) · [第 14 条 · 义务](行为规范001.lean#L243) · [第 15 条 · 义务](行为规范001.lean#L247) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 任一情形](条文补录001.lean#L604) · [第 18 条 · 义务](行为规范001.lean#L251) · [第 19 条 · 责任转致核对](条文补录3301.lean#L166) · [第 20 条 · 任一情形](条文补录001.lean#L622) · [第 21 条 · 罚款区间](数值规则.lean#L155) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 24 条 · 何时开始施行](条文补录001.lean#L642) |
| [西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例](原文/西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L439) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 并列三项任务](条文补录1101.lean#L143) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 义务](行为规范001.lean#L303) · [第 10 条 · 结合情形核对](条文补录2701.lean#L38) · [第 11 条 · 规划方案核对](条文补录1401.lean#L221) · [第 12 条 · 会同办理](条文补录1201.lean#L195) · [第 13 条 · 加强工作](条文补录1701.lean#L90) · [第 14 条 · 义务](行为规范001.lean#L307) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L311) · [第 19 条 · 并列四项任务](条文补录1101.lean#L156) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L315) · [第 23 条 · 并列三项任务](条文补录1101.lean#L182) · [第 24 条 · 并列三项任务](条文补录1101.lean#L195) · [第 25 条 · 并列六项任务](条文补录1101.lean#L208) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 27 条 · 并列三项任务](条文补录1101.lean#L221) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 会同办理](条文补录1201.lean#L208) · [第 30 条 · 义务](行为规范001.lean#L319) · [第 31 条 · 推进职责核对](条文补录2801.lean#L78) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 35 条 · 鼓励事项](条文补录1501.lean#L180) · [第 36 条 · 并列四项任务](条文补录1101.lean#L234) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 38 条 · 何时开始施行](条文补录001.lean#L963) |
| [西宁市技术市场条例](原文/西宁市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L273) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务](行为规范001.lean#L341) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 10 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 11 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 12 条 · 禁止行为](条文补录001.lean#L1007) · [第 13 条 · 条件许可行为](条文补录901.lean#L103) · [第 14 条 · 并列三项任务](条文补录1101.lean#L286) · [第 15 条 · 层级履行核对](条文补录4701.lean#L88) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 17 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 20 条 · 备选经办方的同案记录](条文补录12401.lean#L42) · [第 21 条 · 鼓励事项](条文补录1501.lean#L194) · [第 22 条 · 期限余量](数值规则.lean#L221) · [第 23 条 · 首项明确行为的选择办理](条文补录18401.lean#L113) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L345) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 27 条 · 倍数罚款](条文补录101.lean#L180) · [第 28 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 29 条 · 条件许可行为](条文补录901.lean#L116) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 31 条 · 何时开始施行](条文补录14201.lean#L143) |
| [西宁市控制吸烟条例](原文/西宁市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 9 条 · 分项义务](条文补录301.lean#L456) · [第 10 条 · 分句条件禁止](条文补录601.lean#L261) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 12 条 · 分句条件禁止](条文补录601.lean#L274) · [第 13 条 · 期限余量](数值规则.lean#L235) · [第 14 条 · 分句前提与独立行权核查](条文补录19701.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L352) · [第 16 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 17 条 · 罚款区间](条文补录001.lean#L1026) · [第 18 条 · 倍数罚款](条文补录101.lean#L197) · [第 19 条 · 罚款区间](条文补录001.lean#L1039) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 22 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 23 条 · 何时开始施行](条文补录14201.lean#L157) |
| [西宁市旅游市场管理条例](原文/西宁市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L492) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 并列五项任务](条文补录1101.lean#L338) · [第 5 条 · 推进职责核对](条文补录2801.lean#L169) · [第 6 条 · 义务](行为规范001.lean#L398) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 8 条 · 分项义务](条文补录301.lean#L508) · [第 9 条 · 分项义务](条文补录301.lean#L530) · [第 10 条 · 分项义务](条文补录301.lean#L549) · [第 11 条 · 分项义务](条文补录301.lean#L568) · [第 12 条 · 分项义务](条文补录301.lean#L586) · [第 13 条 · 分项义务](条文补录301.lean#L605) · [第 14 条 · 分项义务](条文补录301.lean#L624) · [第 15 条 · 分项义务](条文补录301.lean#L645) · [第 16 条 · 分项义务](条文补录301.lean#L663) · [第 17 条 · 分项义务](条文补录301.lean#L681) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L402) · [第 20 条 · 并列依据核对](条文补录2301.lean#L166) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 22 条 · 禁止行为](条文补录001.lean#L1182) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 24 条 · 禁止行为](条文补录001.lean#L1205) · [第 25 条 · 禁止行为](条文补录001.lean#L1222) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 27 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 28 条 · 前件合读与禁止行为](条文补录15301.lean#L245) · [第 29 条 · 禁止](行为规范001.lean#L406) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 32 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 33 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 34 条 · 义务](行为规范001.lean#L410) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 36 条 · 规定要求核对](条文补录1401.lean#L273) · [第 37 条 · 规定要求核对](条文补录1401.lean#L286) · [第 38 条 · 并列依据核对](条文补录2301.lean#L180) · [第 39 条 · 及时办理](条文补录1201.lean#L247) · [第 40 条 · 日数余量](条文补录001.lean#L1242) · [第 41 条 · 责任转致核对](条文补录3301.lean#L222) · [第 42 条 · 罚款区间](条文补录001.lean#L1255) · [第 43 条 · 罚款区间](数值规则.lean#L261) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 45 条 · 何时开始施行](条文补录001.lean#L1268) |
| [西宁市湟水流域水生态环境保护条例](原文/西宁市湟水流域水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L828) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L457) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 10 条 · 分句条件义务](条文补录601.lean#L326) · [第 11 条 · 并列两项任务](条文补录1101.lean#L377) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 14 条 · 并列四项任务](条文补录1101.lean#L390) · [第 15 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 16 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 17 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 18 条 · 并列两项任务](条文补录1101.lean#L403) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 加强工作](条文补录1701.lean#L155) · [第 21 条 · 加强工作](条文补录1701.lean#L168) · [第 22 条 · 加强工作](条文补录1701.lean#L181) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 工作措施与目标分列核对](条文补录14811.lean#L12) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 27 条 · 罚款区间](条文补录001.lean#L1365) · [第 28 条 · 罚款区间](数值规则.lean#L334) · [第 29 条 · 责任转致核对](条文补录3301.lean#L278) · [第 30 条 · 何时开始施行](条文补录14201.lean#L213) |
| [西宁市物业管理条例](原文/西宁市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L845) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 并列依据核对](条文补录2301.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L464) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 14 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 15 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 16 条 · 分项义务](条文补录301.lean#L862) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 22 条 · 按项核对审议与决定事项](条文补录9301.lean#L97) · [第 23 条 · 条件义务](条文补录401.lean#L353) · [第 24 条 · 日数余量](条文补录001.lean#L1381) · [第 25 条 · 比例下限](条文补录101.lean#L252) · [第 26 条 · 期限余量](数值规则.lean#L349) · [第 27 条 · 分项义务](条文补录301.lean#L888) · [第 28 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 29 条 · 分项禁止](条文补录301.lean#L918) · [第 30 条 · 列举情形之一](条文补录301.lean#L944) · [第 31 条 · 日数余量](条文补录001.lean#L1398) · [第 32 条 · 日数余量](条文补录001.lean#L1412) · [第 33 条 · 分句条件义务](条文补录601.lean#L352) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 36 条 · 条件许可行为](条文补录901.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L468) · [第 38 条 · 数量上限](条文补录101.lean#L270) · [第 39 条 · 公示公开要求](条文补录2401.lean#L63) · [第 40 条 · 日数余量](条文补录001.lean#L1426) · [第 41 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 42 条 · 日数余量](条文补录001.lean#L1442) · [第 43 条 · 签署事项核对](条文补录3001.lean#L51) · [第 44 条 · 义务](行为规范001.lean#L472) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 46 条 · 并列两项任务](条文补录1101.lean#L416) · [第 47 条 · 禁止行为](条文补录001.lean#L1457) · [第 48 条 · 数量上限](条文补录101.lean#L283) · [第 49 条 · 条件义务](条文补录401.lean#L366) · [第 50 条 · 条件义务](条文补录401.lean#L379) · [第 51 条 · 义务中的两项关联记录](条文补录14806.lean#L12) · [第 52 条 · 禁止行为](条文补录001.lean#L1478) · [第 53 条 · 及时办理](条文补录1201.lean#L364) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 55 条 · 条件义务](条文补录401.lean#L392) · [第 56 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 58 条 · 制定文件](条文补录1601.lean#L350) · [第 59 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 60 条 · 组织开展活动](条文补录1701.lean#L194) · [第 61 条 · 清单职责适用](条文补录2001.lean#L41) · [第 62 条 · 分项义务](条文补录301.lean#L967) · [第 63 条 · 条件权利行使](条文补录901.lean#L155) · [第 64 条 · 责任转致核对](条文补录3301.lean#L292) · [第 65 条 · 罚款区间](条文补录001.lean#L1496) · [第 66 条 · 罚款区间](条文补录001.lean#L1515) · [第 67 条 · 任一情形](条文补录001.lean#L1528) · [第 68 条 · 任一情形](条文补录001.lean#L1543) · [第 69 条 · 任一情形](条文补录001.lean#L1559) · [第 70 条 · 罚款区间](条文补录001.lean#L1577) · [第 71 条 · 罚款区间](条文补录001.lean#L1593) · [第 72 条 · 罚款区间](条文补录001.lean#L1609) · [第 73 条 · 何时开始施行](条文补录14201.lean#L227) |
| [西宁市生态环境保护条例](原文/西宁市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L993) · [第 3 条 · 并列行为核对](条文补录2301.lean#L208) · [第 4 条 · 并列三项任务](条文补录1101.lean#L429) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 6 条 · 明示途径核对](条文补录2701.lean#L129) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 并列五项任务](条文补录1101.lean#L442) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 13 条 · 公示公开要求](条文补录2401.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L30) · [第 15 条 · 义务](行为规范001.lean#L34) · [第 16 条 · 义务](行为规范001.lean#L38) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 18 条 · 并列两项任务](条文补录1101.lean#L455) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 21 条 · 主体许可行为](条文补录901.lean#L168) · [第 22 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 24 条 · 明示途径核对](条文补录2701.lean#L142) · [第 25 条 · 并列两项任务](条文补录1101.lean#L468) · [第 26 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 27 条 · 并列三项任务](条文补录1101.lean#L481) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 29 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 32 条 · 义务](行为规范001.lean#L42) · [第 33 条 · 主体许可行为](条文补录901.lean#L181) · [第 34 条 · 提前量](条文补录101.lean#L296) · [第 35 条 · 阶段义务](条文补录501.lean#L184) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 37 条 · 并列义务](条文补录401.lean#L405) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 39 条 · 标准规范核对](条文补录1401.lean#L338) · [第 40 条 · 义务](行为规范001.lean#L46) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 42 条 · 公示公开要求](条文补录2401.lean#L89) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 45 条 · 责任转致核对](条文补录3301.lean#L306) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 48 条 · 何时开始施行](条文补录14201.lean#L241) |
| [西宁市电梯安全条例](原文/西宁市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L1025) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 并列四项任务](条文补录1101.lean#L533) · [第 5 条 · 义务](行为规范001.lean#L506) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 义务](行为规范001.lean#L510) · [第 8 条 · 鼓励事项](条文补录1501.lean#L250) · [第 9 条 · 义务](行为规范001.lean#L514) · [第 10 条 · 主体权利行使](条文补录901.lean#L207) · [第 11 条 · 标准规范核对](条文补录1401.lean#L364) · [第 12 条 · 阶段义务](条文补录501.lean#L197) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 15 条 · 完整前件与可选分支](条文补录13201.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L518) · [第 17 条 · 并列原则核对](条文补录1401.lean#L377) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 21 条 · 义务](行为规范001.lean#L522) · [第 22 条 · 条件义务](条文补录401.lean#L444) · [第 23 条 · 条件义务](条文补录401.lean#L457) · [第 24 条 · 义务](行为规范001.lean#L526) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 26 条 · 分项义务](条文补录301.lean#L1042) · [第 27 条 · 期限余量](数值规则.lean#L377) · [第 28 条 · 禁止](行为规范001.lean#L530) · [第 29 条 · 日数余量](条文补录001.lean#L1701) · [第 30 条 · 阶段义务](条文补录501.lean#L210) · [第 31 条 · 义务](行为规范001.lean#L534) · [第 32 条 · 任一情形](条文补录001.lean#L1722) · [第 33 条 · 分项义务](条文补录301.lean#L1065) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 35 条 · 逐年办理](条文补录1201.lean#L416) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 38 条 · 计量要求的包含式上限](条文补录11701.lean#L11) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 40 条 · 擅自行为限制](条文补录1301.lean#L351) · [第 41 条 · 义务](行为规范001.lean#L538) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 43 条 · 责任转致核对](条文补录3301.lean#L334) · [第 44 条 · 任一情形](条文补录001.lean#L1739) · [第 45 条 · 罚款区间](条文补录001.lean#L1756) · [第 46 条 · 罚款区间](条文补录001.lean#L1769) · [第 47 条 · 任一情形](条文补录001.lean#L1782) · [第 48 条 · 罚款区间](条文补录001.lean#L1797) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 50 条 · 何时开始施行](条文补录001.lean#L1810) |
| [西宁市爱国卫生管理条例](原文/西宁市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d35f0cc5c3197) | 待核 | [原文第 49 行](原文/西宁市爱国卫生管理条例.md?plain=1#L49) · [节选 · 适用范围](条文节选.lean#L8) |
