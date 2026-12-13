# 东莞市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 20 件**　共归档 20 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 910 / 910 个可计条号，其中 890 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [东莞市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33)

索引公布日 2022-08-29，施行日 2022-08-29。

> 第十六条　养犬人饲养犬只，应当依法对犬只免疫接种狂犬病疫苗，并取得免疫证明。养犬人可以将其饲养的犬只送农业农村部门或者受委托的动物诊疗机构注射免费狂犬病疫苗。
> 初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每年免疫一次。
> 狂犬病疫苗实行政府财政补助。

[第 16 条 · 第一款免疫证明及免费服务，第三款财政补助 · 查看 Lean 形式化](东莞市养犬管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款免疫证明及免费服务，第三款财政补助。养犬人应取得免疫证明，可以向农业农村部门或受委托的动物诊疗机构获取免费服务，狂犬病疫苗实行政府财政补助 -/
inductive ServiceProvider where
  | agricultureDepartment
  | animalClinic (entrusted : Bool)
  | other

def offersFreeServiceUnderArticle16 (provider : ServiceProvider) : Bool :=
  match provider with
  | .agricultureDepartment => true
  | .animalClinic entrusted => entrusted
  | .other => false

def owesImmunizationCertificate (keepsDog : Bool) : Prop :=
  keepsDog = true

inductive SubsidyPayer where
  | governmentBudget
  | other
  deriving DecidableEq

def providesArticle16Subsidy (payer : SubsidyPayer) : Bool :=
  decide (payer = .governmentBudget)

theorem entrustedClinicIsFreeServiceProvider :
    offersFreeServiceUnderArticle16 (.animalClinic true) = true := by decide

example : offersFreeServiceUnderArticle16 .agricultureDepartment = true := by decide
example : offersFreeServiceUnderArticle16 (.animalClinic false) = false := by decide
example : owesImmunizationCertificate true := by rfl
example : ¬ owesImmunizationCertificate false := by unfold owesImmunizationCertificate; decide
example : providesArticle16Subsidy .governmentBudget = true := by decide
example : providesArticle16Subsidy .other = false := by decide
```

</details>

> 第二十七条　除残疾人携带导盲犬、扶助犬等工作犬外，村民委员会、居民委员会可以根据村规民约或者居民公约划定禁止携带犬只进入的公共区域和时间段；业主大会、业主委员会可以在物业管理区域内划定禁止携带犬只进入的公共区域和时间段；其他单位和个人可以在其管理的场所内划定禁止携带犬只进入的区域和时间段。

[第 27 条 · 村民委员会和居民委员会划定犬只禁入范围 · 查看 Lean 形式化](东莞市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会和居民委员会划定犬只禁入范围。依据村规民约或居民公约对公共区域及时间段划定禁入，残疾人携带工作犬适用例外 -/
def committeeBanApplies (underLocalConvention publicArea withinPeriod disabledWithWorkingDog : Bool) : Bool :=
  underLocalConvention && publicArea && withinPeriod && !disabledWithWorkingDog

theorem workingDogException (basis area period : Bool) :
    committeeBanApplies basis area period true = false := by
  simp [committeeBanApplies]

example : committeeBanApplies true true true false = true := by decide
example : committeeBanApplies true false true false = false := by decide
```

</details>

> 第二十八条　禁止携带犬只进入区域的管理机构应当在入口等位置设置明显的禁入标识；临时禁止携带犬只进入区域的禁入标识，由公安机关负责设置。禁入区域的禁入期限届满后，应当及时解禁，撤除犬只禁入标识。
> 禁入标识由公安机关确定统一样式。

[第 28 条 · 犬只禁入标识的设置和撤除 · 查看 Lean 形式化](东莞市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只禁入标识的设置和撤除。临时禁入由公安机关设置标识，期限届满后及时解除并撤标 -/
def signDuties (temporary expired : Bool) : Bool × Bool × Bool :=
  (temporary, expired, expired)

theorem expiryRequiresLiftingAndRemoval (temporary : Bool) :
    (signDuties temporary true).2 = (true, true) := rfl

example : signDuties true false = (true, false, false) := by decide
example : signDuties false true = (false, true, true) := by decide
```

</details>

> 第三十条　犬只伤人的，养犬人、携犬人应当将伤人犬只送受委托的动物诊疗机构、犬只收治场所等社会机构连续进行医学观察十日，以确认是否患有狂犬病。
> 医学观察确认犬只患有狂犬病的，应当立即采取隔离控制措施防止动物疫情扩散，并通知农业农村部门依法处置。

[第 30 条 · 第二款通知职责 · 查看 Lean 形式化](东莞市养犬管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款通知职责。医学观察确认伤人犬只患狂犬病的，应通知农业农村部门依法处置 -/
def notifyAgricultureDepartment (dogInjuredPerson confirmedByMedicalObservation : Bool) : Bool :=
  dogInjuredPerson && confirmedByMedicalObservation

theorem confirmedInjuringDogTriggersNotice
    (dogInjuredPerson : Bool) (h : dogInjuredPerson = true) :
    notifyAgricultureDepartment dogInjuredPerson true = true := by
  cases h
  decide

example : notifyAgricultureDepartment true true = true := by decide
example : notifyAgricultureDepartment true false = false := by decide
```

</details>

> 第三十六条　违反本条例第十六条第一款、第二款，未按规定进行犬只狂犬病免疫的，由农业农村部门按照《中华人民共和国动物防疫法》的有关规定处罚。

[第 36 条 · 处罚机关和依据 · 查看 Lean 形式化](东莞市养犬管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关和依据。违反第十六条第一款或第二款且未按规定进行犬只狂犬病免疫的，由农业农村部门依照动物防疫法有关规定处罚 -/
def agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw
    (violatesFirstParagraph violatesSecondParagraph missesRequiredImmunization : Bool) : Bool :=
  (violatesFirstParagraph || violatesSecondParagraph) && missesRequiredImmunization

theorem secondParagraphViolationTriggersEnforcement (violatesFirstParagraph : Bool) :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw
      violatesFirstParagraph true true = true := by
  cases violatesFirstParagraph <;> decide

example :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw true false true = true := by decide
example :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw true false false = false := by decide
example :
    agricultureDepartmentEnforcesUnderAnimalEpidemicPreventionLaw false false true = false := by decide
```

</details>

### [东莞市出租屋治安与消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a)

索引公布日 2023-10-19，施行日 2024-01-01。

> 第一条　为了加强出租屋治安与消防安全管理，根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举加强出租屋治安和消防安全管理两项立法目的。 -/
inductive RentalPurpose where
  | publicOrder | fireSafety | rentPriceControl

def rentalManagementPurposeDuty : RentalPurpose → Bool
  | .publicOrder => true
  | .fireSafety => true
  | _ => false
theorem rentalManagementPurpose : rentalManagementPurposeDuty .publicOrder = true := by decide
example : rentalManagementPurposeDuty .rentPriceControl = false := by decide
example : rentalManagementPurposeDuty .fireSafety = true := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内出租屋治安与消防安全管理活动。
> 本条例所称出租屋是指除公共租赁住房、旅馆业客房、民宿和免费提供给员工居住的单位宿舍以外，出租用于居住或者兼用于居住的房屋，包括集体土地上向非本集体成员出租用于居住的房屋。
> 本条例所称出租人，包括房屋所有权人、转租人以及受委托管理出租屋的机构、人员。

[第 2 条 · 适用地域与事项 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域与事项。本市行政区域内的出租屋治安与消防安全管理活动属于本条例适用范围。 -/
def territorialScopeRule (inCity rentalManagement : Bool) : Bool := inCity && rentalManagement
theorem territorialScope : territorialScopeRule true true = true := by decide
example : territorialScopeRule false true = false := by decide
example : territorialScopeRule true true = true := by decide
```

</details>

> 第五条　公安机关在出租屋治安监督管理工作中，具体履行以下职责：
> （一）完善出租屋治安管理信息系统，做好出租屋治安管理相关信息采集、登记、查核工作，督促出租人依法报送出租屋相关信息；
> （二）健全出租屋治安状况通报制度和涉出租屋违法犯罪行为举报奖励制度；
> （三）对出租屋进行日常巡查，定期走访并进行治安安全检查，组织开展治安宣传教育；
> （四）对出租人组织开展治安安全教育培训，指导、督促出租人、承租人和共同居住人采取和实施治安防范措施；
> （五）出租屋的其他治安管理工作。

[第 5 条 · 第一项行政信息工作 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项行政信息工作。公安机关开展出租屋管理相关信息采集、登记、查核。 -/
inductive RentalDataTask where
  | collect | register | verify | priceReview

def rentalDataManagementDuty : RentalDataTask → Bool
  | .collect => true
  | .register => true
  | .verify => true
  | _ => false
theorem rentalDataManagement : rentalDataManagementDuty .collect = true := by decide
example : rentalDataManagementDuty .priceReview = false := by decide
example : rentalDataManagementDuty .verify = true := by decide
```

</details>

> 第六条　消防救援机构在出租屋消防安全管理工作中，具体履行以下职责：
> （一）依法落实出租屋的消防救援、火灾预防、消防监督执法和火灾事故调查处理等工作；
> （二）健全消防安全状况通报制度和出租屋消防违法行为举报奖励制度；
> （三）加强对镇人民政府（街道办事处）、村民委员会、居民委员会开展出租屋消防安全排查整治工作的技术指导和业务培训；
> （四）指导村（社区）开展出租屋消防安全演练活动及消防宣传教育；
> （五）指导、督促出租人、承租人和共同居住人采取和实施消防安全防范措施；
> （六）出租屋的其他消防安全监督管理工作。

[第 6 条 · 第二项制度建设 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项制度建设。消防救援机构健全消防安全状况通报制度、出租屋消防违法行为举报奖励制度。 -/
inductive FireAdministrationSystem where
  | statusNotification | reportReward | rentSubsidy

def fireAdministrationSystemsDuty : FireAdministrationSystem → Bool
  | .statusNotification => true
  | .reportReward => true
  | _ => false
theorem fireAdministrationSystems : fireAdministrationSystemsDuty .statusNotification = true := by decide
example : fireAdministrationSystemsDuty .rentSubsidy = false := by decide
example : fireAdministrationSystemsDuty .reportReward = true := by decide
```

</details>

> 第七条　镇人民政府（街道办事处）在出租屋治安与消防安全管理工作中，具体履行以下职责：
> （一）在出租屋集中的区域，规划、建设、完善公共安全视频图像信息系统，完善公共消防基础设施建设；
> （二）健全消防安全状况通报制度和出租屋消防信息报送管理制度；
> （三）负责对出租屋开展消防安全检查，督促整改火灾隐患；依法受消防救援机构委托，对有关违反消防安全管理的行为依法实施行政处罚；
> （四）宣传和推广普及治安与消防安全知识，对出租人组织开展消防安全教育培训；
> （五）在出租屋集中的区域，根据需要合理规划设置符合规定的电动自行车集中停放及充电场所；
> （六）出租屋的其他治安与消防安全管理工作。
> 园区管理委员会按照规定的职责做好出租屋治安与消防安全管理的相关工作。

[第 7 条 · 第二项制度建设 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项制度建设。镇政府、街道办健全消防安全状况通报制度和出租屋消防信息报送管理制度。 -/
inductive TownReportingSystem where
  | statusNotification | informationSubmission | rentSubsidy

def townReportingSystemsDuty : TownReportingSystem → Bool
  | .statusNotification => true
  | .informationSubmission => true
  | _ => false
theorem townReportingSystems : townReportingSystemsDuty .statusNotification = true := by decide
example : townReportingSystemsDuty .rentSubsidy = false := by decide
example : townReportingSystemsDuty .informationSubmission = true := by decide
```

</details>

> 第八条　出租屋实行治安与消防安全网格化管理措施。镇（街道）负责网格化社会服务管理的机构按照入格事项明确的巡查范围和工作要求，协助做好出租屋信息采集工作和治安与消防安全隐患排查，发现存在安全问题的，应当立即指导、教育、督促出租人、承租人、共同居住人及时整改，并将问题分别通报公安机关、消防救援机构或者其他负有安全管理职责的部门。

[第 8 条 · 协助采集信息 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协助采集信息。承担网格化社会服务管理的机构，在入格事项明确的范围和要求内协助采集出租屋信息。 -/
def gridCollectionRule (gridAgency withinAssignedScope : Bool) : Bool := gridAgency && withinAssignedScope
theorem gridCollection : gridCollectionRule true true = true := by decide
example : gridCollectionRule true false = false := by decide
example : gridCollectionRule true true = true := by decide
```

</details>

> 第九条　村民委员会、居民委员会负责协助公安机关、消防救援机构和镇人民政府（街道办事处）做好出租屋治安与消防安全管理工作，具体履行以下职责：
> （一）开展本村（社区）出租屋基础信息核查采集工作；
> （二）开展出租屋巡查，及时报告安全隐患；
> （三）督促出租人、承租人及时做好治安与消防安全隐患的整改，定期组织开展安全管理培训，开展村（社区）治安与消防组织建设；
> （四）法律、法规规定的其他职责。
> 村民委员会、居民委员会可以结合当地实际，组织制定防火公约、村规民约或者居民公约，约定村民、居民对出租屋的治安与消防安全义务。

[第 9 条 · 第一项基础信息工作 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项基础信息工作。村民委员会和居民委员会开展本村、本社区出租屋基础信息核查采集。 -/
inductive CommitteeDataTask where
  | verifyBasicData | collectBasicData | setRentalPrices

def committeeDataWorkDuty : CommitteeDataTask → Bool
  | .verifyBasicData => true
  | .collectBasicData => true
  | _ => false
theorem committeeDataWork : committeeDataWorkDuty .verifyBasicData = true := by decide
example : committeeDataWorkDuty .setRentalPrices = false := by decide
example : committeeDataWorkDuty .collectBasicData = true := by decide
```

</details>

> 第十条　业主大会、业主委员会应当配合公安机关、消防救援机构及镇人民政府（街道办事处），与村民委员会、居民委员会相互协作，共同做好物业管理区域内出租屋治安与消防安全相关管理工作。

[第 10 条 · 协作范围 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协作范围。业主大会、业主委员会在其物业管理区域内承担出租屋有关协作职责。 -/
def propertyCooperationRule (ownersBody withinPropertyArea : Bool) : Bool := ownersBody && withinPropertyArea
theorem propertyCooperation : propertyCooperationRule true true = true := by decide
example : propertyCooperationRule true false = false := by decide
example : propertyCooperationRule true true = true := by decide
```

</details>

> 第十二条　鼓励出租屋租赁当事人购买安全责任保险，鼓励保险机构提供出租屋治安与消防安全责任方面的保险产品和服务。

[第 12 条 · 保险鼓励事项 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保险鼓励事项。鼓励租赁当事人购买安全责任保险，也鼓励保险机构提供相应产品和服务。 -/
inductive InsuranceActivity where
  | purchaseLiabilityPolicy | offerLiabilityProducts | setRentalPrices

def insuranceEncouragementDuty : InsuranceActivity → Bool
  | .purchaseLiabilityPolicy => true
  | .offerLiabilityProducts => true
  | _ => false
theorem insuranceEncouragement : insuranceEncouragementDuty .purchaseLiabilityPolicy = true := by decide
example : insuranceEncouragementDuty .setRentalPrices = false := by decide
example : insuranceEncouragementDuty .offerLiabilityProducts = true := by decide
```

</details>

> 第十三条　出租屋实行出租屋信息管理制度。出租人应当向公安机关报送以下信息：
> （一）出租人的姓名或者名称、身份证件的类别和号码、联系方式；
> （二）承租人和共同居住人的姓名或者名称、身份证件的类别和号码、联系方式；
> （三）出租屋地址及出租房间号；
> （四）出租用途和租期。
> 承租人和共同居住人应当向出租人出示有效身份证件和提供个人信息，不得提供虚假个人信息。

[第 13 条 · 第一款第三、四项 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三、四项。出租人报送出租屋地址、房间号、用途和租期。 -/
inductive RentalReportField where
  | address | roomNumber | use | term | rentAmount

def rentalReportFieldsDuty : RentalReportField → Bool
  | .address => true
  | .roomNumber => true
  | .use => true
  | .term => true
  | _ => false
theorem rentalReportFields : rentalReportFieldsDuty .address = true := by decide
example : rentalReportFieldsDuty .rentAmount = false := by decide
example : rentalReportFieldsDuty .term = true := by decide
```

</details>

> 第十五条　公安机关应当建立完善以下出租屋信息报送途径，并保持畅通：
> （一）公安机关提供的人口信息自助申报系统等网络系统；
> （二）出租屋所在地公安派出所或者社区警务室；
> （三）通讯软件或者短信、电话、传真等。
> 公安机关应当为信息报送提供便利，简化办事程序，在出租屋集中地区、办事窗口、网站公布报送出租屋信息的流程、途径、材料目录。

[第 15 条 · 第二款应公布事项 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款应公布事项。公安机关公布出租屋信息报送流程、途径及材料目录。 -/
inductive SubmissionDetail where
  | workflow | channels | documentList | rentalPrices

def publishSubmissionDetailsDuty : SubmissionDetail → Bool
  | .workflow => true
  | .channels => true
  | .documentList => true
  | _ => false
theorem publishSubmissionDetails : publishSubmissionDetailsDuty .workflow = true := by decide
example : publishSubmissionDetailsDuty .rentalPrices = false := by decide
example : publishSubmissionDetailsDuty .documentList = true := by decide
```

</details>

> 第十八条　出租人应当履行出租屋治安与消防安全责任，遵守以下规定：
> （一）不得向未提供有效身份证件或者证明的自然人、未提供营业执照或者其他有效证明的法人和其他组织出租房屋；
> （二）未经依法许可，不得擅自经营旅馆业；
> （三）按规定要求报送承租人和共同居住人信息，并确保信息真实准确；
> （四）承租人或者共同居住人为港澳台居民、外国人的，督促其办理临时住宿登记；
> （五）督促承租人和共同居住人遵守出租屋治安与消防安全管理规定，发现承租人和共同居住人涉嫌存在违反治安与消防安全管理规定等违法行为的，应当及时劝阻，报告公安机关或者消防救援机构，并配合查处；
> （六）以原始设计或者经有关部门批准改建的房间为最小出租单位，不得分隔搭建出租，不得按照床位出租；厨房、卫生间、阳台、贮藏室以及其他非居住空间不得单独出租用于居住；
> （七）按照消防安全技术标准，设置出租屋的疏散楼梯、疏散通道、疏散平台、安全出口、逃生窗口，配置消防设施、器材和消防安全标志等；在房屋出租前进行检查，及时消除消防安全隐患，并定期组织检查、维修，确保消防设施、器材和消防安全标志完好有效；
> （八）确保出租屋的建筑构件、建筑材料和室内装修、装饰材料的防火性能必须符合国家标准，没有国家标准的，必须符合行业标准；出租屋内电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测符合消防技术标准和管理规定；
> （九）收到承租人或者共同居住人反映的治安与消防安全隐患应当及时采取适当措施；
> （十）发现火灾时及时报警，并积极配合消防救援机构等有关部门做好火灾扑救、火灾事故调查工作；
> （十一）配合公安机关、消防救援机构、镇（街道）负责网格化社会服务管理的机构的工作人员开展工作；
> （十二）配合相关部门对出租屋的燃气灶具、燃气热水器等设施进行检查和对燃气使用安全进行宣传；
> （十三）法律、法规规定的其他治安与消防安全管理义务。

[第 18 条 · 第二项旅馆经营许可 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项旅馆经营许可。出租人未经依法许可擅自经营旅馆业，属于本项禁止情形。 -/
def unlicensedLodgingRule (operatesHotel licensed : Bool) : Bool := operatesHotel && !licensed
theorem unlicensedLodging : unlicensedLodgingRule true false = true := by decide
example : unlicensedLodgingRule true true = false := by decide
example : unlicensedLodgingRule true false = true := by decide
```

</details>

> 第二十二条　出租屋内禁止以下行为：
> （一）嫖娼、卖淫、吸毒、制作贩卖毒品、开设赌场、聚众赌博等违法行为；
> （二）占用、堵塞、封闭、锁闭疏散楼梯、疏散通道、疏散平台、安全出口；
> （三）损坏、挪用或者擅自拆除、停用消防设施和器材；
> （四）携带电动自行车、电动摩托车及其电池进入电梯轿厢；
> （五）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车，或者为电动自行车、电动摩托车及其电池充电；
> （六）危害供电、用电安全，扰乱供电、用电秩序；
> （七）危害燃气用气安全，使用直排式等国家明令禁止使用
> 的热水器；
> （八）高空抛物；
> （九）法律、法规禁止的其他情形。

[第 22 条 · 第八项高空抛物 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项高空抛物。出租屋内实施高空抛物，属于本条第八项禁止行为。 -/
def throwingFromHeightRule (inRental throwingFromHeight : Bool) : Bool := inRental && throwingFromHeight
theorem throwingFromHeight : throwingFromHeightRule true true = true := by decide
example : throwingFromHeightRule true false = false := by decide
example : throwingFromHeightRule true true = true := by decide
```

</details>

> 第三十条　违反本条例第十三条第二款规定，承租人和共同居住人向出租人提供虚假个人信息的，由公安机关责令改正，处五百元罚款。

[第 30 条 · 责令改正及罚款 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L250)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正及罚款。承租人或共同居住人向出租人提供虚假个人信息时，由公安机关责令改正并处五百元罚款。 -/
def falseDataResponse (coveredPerson falseDataToLandlord : Bool) : Bool × Nat :=
  if coveredPerson && falseDataToLandlord then (true, 500) else (false, 0)
theorem falseDataPenalty : falseDataResponse true true = (true, 500) := by decide
example : falseDataResponse true false = (false, 0) := by decide
example : falseDataResponse false true = (false, 0) := by decide
```

</details>

> 第三十一条　违反本条例第十六条第一款规定，未按规定签订出租屋治安与消防安全责任保证书的，由公安机关责令补签；拒不补签的，处二百元罚款。

[第 31 条 · 补签及拒不补签 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补签及拒不补签。未按规定签订责任保证书的责令补签，拒不补签的处二百元罚款。 -/
def signingResponse (missing refused : Bool) : Bool × Nat :=
  (missing, if missing && refused then 200 else 0)
theorem refusalPenalty : signingResponse true true = (true, 200) := by decide
example : signingResponse true false = (true, 0) := by decide
example : signingResponse false true = (false, 0) := by decide
```

</details>

> 第三十五条　出租屋不得与生产、储存、经营易燃、易爆、剧毒性、放射性、腐蚀性或者传染病病原体等危险物质的场所设置在同一建筑物内。
> 出租屋与生产、储存、经营除前款以外的其他物品的场所设置在同一建筑物内的，应当符合国家工程建设消防技术标准；其所属行业主管部门应当在法定职责范围内开展消防安全管理工作，及时督促整改火灾隐患。
> 出租屋中设置生产储存经营场所的，出租人、承租人应当在租赁合同中约定各自在生产储存经营场所的消防安全管理职责；未约定的，依照《中华人民共和国安全生产法》等有关法律法规的规定处罚。出租人应当定期对生产储存经营场所进行消防安全检查，发现消防安全问题的，及时督促承租人整改。

[第 35 条 · 第三款租赁合同约定 · 查看 Lean 形式化](东莞市出租屋治安与消防安全管理条例.lean#L272)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款租赁合同约定。出租屋中设置生产储存经营场所，双方须在租赁合同约定各自消防安全管理职责。 -/
def contractualAllocationRule (isRental hasBusinessPremises : Bool) : Bool := isRental && hasBusinessPremises
theorem contractualAllocation : contractualAllocationRule true true = true := by decide
example : contractualAllocationRule true false = false := by decide
example : contractualAllocationRule true true = true := by decide
```

</details>

### [东莞市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb)

按索引 2024-06-07 公布版本，2024-06-07 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关的工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 常务委员会有关的工作机构应当将法规草案发送相关领域的人民代表大会代表、镇人大主席团、人大街道工委以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](东莞市制定地方性法规条例.lean#L13)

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

> 第六十八条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。

[第 68 条 · 列入常委会会议议程后的说明和审议 · 查看 Lean 形式化](东莞市制定地方性法规条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入常委会会议议程后的说明和审议。常务委员会法制工作机构在会议上作法规解释草案说明，并由分组会议审议草案 -/
inductive InterpretationStep where
  | explanationByLegislativeAffairsOfficeAtMeeting
  | deliberationInGroupMeeting
  | plenaryVote
  deriving DecidableEq

def requiredInterpretationStep (onStandingCommitteeAgenda : Bool)
    (step : InterpretationStep) : Bool :=
  onStandingCommitteeAgenda &&
    (decide (step = .explanationByLegislativeAffairsOfficeAtMeeting) ||
      decide (step = .deliberationInGroupMeeting))

theorem agendaItemRequiresExplanationAndGroupDeliberation :
    requiredInterpretationStep true .explanationByLegislativeAffairsOfficeAtMeeting = true ∧
    requiredInterpretationStep true .deliberationInGroupMeeting = true := by decide

example : requiredInterpretationStep true .deliberationInGroupMeeting = true := by decide
example : requiredInterpretationStep false .deliberationInGroupMeeting = false := by decide
example : requiredInterpretationStep true .plenaryVote = false := by decide
```

</details>

### [东莞市城市管理综合执法条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4)

索引公布日 2019-08-13，施行日 2019-10-01。

> 第一条　为规范城市管理综合执法行为，提高城市管理综合执法效率和服务水平，促进依法行政，保障自然人、法人和非法人组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 执法规范与权益保障 · 查看 Lean 形式化](东莞市城市管理综合执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法规范与权益保障。条例旨在规范城市管理综合执法行为并保障自然人、法人和非法人组织合法权益。 -/
inductive EnforcementPurpose where
  | standardizeEnforcement | protectLegitimateRights | setCivilRent

def comprehensiveEnforcementPurposeDuty : EnforcementPurpose → Bool
  | .standardizeEnforcement => true
  | .protectLegitimateRights => true
  | _ => false
theorem comprehensiveEnforcementPurpose : comprehensiveEnforcementPurposeDuty .standardizeEnforcement = true := by decide
example : comprehensiveEnforcementPurposeDuty .setCivilRent = false := by decide
example : comprehensiveEnforcementPurposeDuty .protectLegitimateRights = true := by decide
```

</details>

> 第九条　城市管理综合执法的范围包括：
> （一）市容环境卫生管理方面法律、法规、规章规定的行政处罚权；
> （二）城市绿化管理方面法律、法规、规章规定的行政处罚权；
> （三）市政管理方面法律、法规、规章规定的行政处罚权，涉及城市桥梁和城市道路机动车道的除外；
> （四）城乡规划管理方面法律、法规、规章规定的对各类违法建设行为的行政处罚权；
> （五）市场监督管理方面法律、法规、规章规定的对无照商贩乱摆卖、乱张贴、悬挂广告和占道经营行为的行政处罚权；
> （六）生态环境方面法律、法规、规章规定的对社会生活噪声污染和建筑施工噪声污染、对在公共场所焚烧杂物行为的行政处罚权。
> 行使前款规定的行政处罚权的城市管理综合执法部门，可以依法实施法律、法规规定的与行政处罚权有关的行政强制措施。
> 市人民政府根据省人民政府的决定，适时对城市管理综合执法的范围进行调整，并向社会公布。

[第 9 条 · 第一款第三项市政管理范围 · 查看 Lean 形式化](东莞市城市管理综合执法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项市政管理范围。市政管理行政处罚范围排除涉及城市桥梁和城市道路机动车道的事项。 -/
inductive MunicipalMatter where
  | ordinaryMunicipalManagement | cityBridge | motorVehicleLane

def municipalPenaltyScopeDuty : MunicipalMatter → Bool
  | .ordinaryMunicipalManagement => true
  | _ => false
theorem municipalPenaltyScope : municipalPenaltyScopeDuty .ordinaryMunicipalManagement = true := by decide
example : municipalPenaltyScopeDuty .cityBridge = false := by decide
example : municipalPenaltyScopeDuty .ordinaryMunicipalManagement = true := by decide
```

</details>

> 第三十二条　对阻碍执法车辆通行或者破坏执法车辆，破坏查封现场或者扣押物品，对城市管理综合执法人员进行威胁、侮辱、殴打或者打击报复等阻碍城市管理综合执法人员依法执行职务的行为，公安机关应当及时制止,并依法处理。

[第 32 条 · 公安机关职责 · 查看 Lean 形式化](东莞市城市管理综合执法条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关职责。行为阻碍城市管理综合执法人员依法执行职务时，公安机关及时制止并依法处理。 -/
def policeInterventionDutyRule (lawfulPerformance obstructed : Bool) : Bool := lawfulPerformance && obstructed
theorem policeInterventionDuty : policeInterventionDutyRule true true = true := by decide
example : policeInterventionDutyRule false true = false := by decide
example : policeInterventionDutyRule true true = true := by decide
```

</details>

### [东莞市户外广告设施和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e)

索引公布日 2021-05-31，施行日 2022-01-01。

> 第五十二条　按照规定设立的园区管理委员会比照镇人民政府（街道办事处）职责负责辖区范围内户外广告设施和招牌设置管理活动。

[第 52 条 · 依法设立的园区管理委员会在本辖区承担户外广告设施和招牌设置管理职责。 · 查看 Lean 形式化](东莞市户外广告设施和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法设立的园区管理委员会在本辖区承担户外广告设施和招牌设置管理职责。。对户外广告设施和招牌两类设置管理活动，核对园区管理委员会是否按规定设立、活动是否在其辖区、事项是否属于镇人民政府或街道办事处的对应职责。 -/
inductive SettingKind where
  | outdoorAdvertisingFacility
  | sign
  | other
  deriving DecidableEq

def parkCommitteeManages (establishedAsPrescribed inJurisdiction townOrStreetDuty : Bool)
    (kind : SettingKind) : Bool :=
  establishedAsPrescribed && inJurisdiction && townOrStreetDuty &&
    (decide (kind = .outdoorAdvertisingFacility) || decide (kind = .sign))

theorem parkCommitteeFollowsTownDuties (townOrStreetDuty : Bool) :
    parkCommitteeManages true true townOrStreetDuty .outdoorAdvertisingFacility = townOrStreetDuty ∧
      parkCommitteeManages true true townOrStreetDuty .sign = townOrStreetDuty := by
  cases townOrStreetDuty <;> decide

example : parkCommitteeManages true true true .sign = true := by decide
example : parkCommitteeManages true false true .outdoorAdvertisingFacility = false := by decide
example : parkCommitteeManages false true true .sign = false := by decide
example : parkCommitteeManages true true true .other = false := by decide
```

</details>

### [东莞市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469)

索引公布日 2023-02-23，施行日 2023-05-01。

> 第七条　坚持弘扬"海纳百川、厚德务实"的东莞城市精神，传播"每天绽放新精彩"东莞城市宣传口号，通过教育引导、实践养成和制度保障，提升全体市民对东莞的认同感、归属感和荣誉感，共同推进文明友善之城建设。

[第 7 条 · 建设目标和途径 · 查看 Lean 形式化](东莞市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设目标和途径。弘扬东莞城市精神、传播城市宣传口号，并通过教育引导、实践养成和制度保障提升市民认同感、归属感和荣誉感，共同推进文明友善之城建设 -/
structure CivicApproach where
  promotesCitySpirit : Bool
  sharesCitySlogan : Bool
  providesEducation : Bool
  supportsPublicPractice : Bool
  providesInstitutionalSupport : Bool

def followsCivicApproach (action : CivicApproach) : Bool :=
  action.promotesCitySpirit && action.sharesCitySlogan &&
    action.providesEducation && action.supportsPublicPractice &&
    action.providesInstitutionalSupport

theorem civicApproachIncludesInstitutionalSupport (action : CivicApproach)
    (h : followsCivicApproach action = true) : action.providesInstitutionalSupport = true :=
  (Bool.and_eq_true_iff.mp h).2

example : followsCivicApproach ⟨true, true, true, true, true⟩ = true := by decide
example : followsCivicApproach ⟨true, true, true, true, false⟩ = false := by decide
```

</details>

> 第二十一条　经营者应当诚信经营，自觉遵守以下文明行为规范：
> （一）不得误导或者强制消费，不得销售假冒伪劣商品；
> （二）不得使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
> （三）不得违法收集、使用或者泄露消费者个人信息，不得侵害消费者合法权益；
> （四）不得违规摆摊设点或者占道经营；
> （五）严格落实"门前责任制"，保持门前整洁卫生；
> （六）应当遵守的其他商业经营文明规范。

[第 21 条 · 商业经营广告噪声限制 · 查看 Lean 形式化](东莞市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业经营广告噪声限制。广告宣传不得使用高音广播喇叭或其他持续反复发出高噪声的方法 -/
def advertisementNoiseProhibited (advertising loudspeaker repeatedHighNoise : Bool) : Bool :=
  advertising && (loudspeaker || repeatedHighNoise)

theorem loudspeakerAdvertisingProhibited (otherMethod : Bool) :
    advertisementNoiseProhibited true true otherMethod = true := rfl

example : advertisementNoiseProhibited true false true = true := by decide
example : advertisementNoiseProhibited true false false = false := by decide
```

</details>

> 第二十四条　加大开展爱国卫生运动力度，加强预防传染病的健康教育，倡导文明健康的生活方式，提高公众对传染病的防治意识和应对能力。
> 经呼吸道传播的严重或者突发原因不明的传染病暴发、流行时，除按照疫情控制方案规定应当佩戴口罩的场所和情形外，倡导公民在以下场所或者情形下自觉佩戴口罩：
> （一）商场、超市、电影院、会场、展馆、码头、农贸市场、体育馆和酒店公用区域等室内人员密集场所；
> （二）乘坐厢式电梯和火车、轮船、长途车、地铁、公交车等公共交通工具时；
> （三）人员密集的露天广场、剧场、公园、体育场、学校门口等室外场所；
> （四）在医院就诊、陪护时；
> （五）在餐厅、食堂处于非进食状态时。
> 公民在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩。
> 患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况。

[第 24 条 · 首款公共宣传教育、末款如实提供情况 · 查看 Lean 形式化](东莞市文明行为促进条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款公共宣传教育、末款如实提供情况。加大开展爱国卫生运动力度，加强健康教育并倡导文明健康生活方式；患有传染病或与传染病患者密切接触者须如实提供有关情况 -/
def followsPublicHealthOutreach (
    strengthensPatrioticHealthCampaign healthEducation advocatesHealthyLiving : Bool) : Bool :=
  strengthensPatrioticHealthCampaign && healthEducation && advocatesHealthyLiving

def mustProvideTruthfulInformation (hasInfectiousDisease closeContact : Bool) : Bool :=
  hasInfectiousDisease || closeContact

theorem closeContactMustProvideTruthfulInformation (hasInfectiousDisease : Bool) :
    mustProvideTruthfulInformation hasInfectiousDisease true = true := by
  cases hasInfectiousDisease <;> decide

example : followsPublicHealthOutreach true true true = true := by decide
example : followsPublicHealthOutreach true false true = false := by decide
example : mustProvideTruthfulInformation false true = true := by decide
example : mustProvideTruthfulInformation false false = false := by decide
```

</details>

> 第四十一条　未成年人违反本条例相关规定有不文明行为的，除因违反相关法律、法规由执法机关依法处理外，有关单位和个人可以以适当方式给予批评教育，也可以通知其监护人和所在学校，但不得在新闻报道、影视节目、公开出版物、网络中披露该未成年人的姓名、住所、照片、图像以及可能推断出该未成年人的信息。

[第 41 条 · 不文明行为中未成年人可识别信息的公开披露 · 查看 Lean 形式化](东莞市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为中未成年人可识别信息的公开披露。不得利用条文所列公开媒介披露该未成年人的身份信息或可推断其身份的信息 -/
def minorDisclosureProhibited (minorMisconduct listedMedium identifyingInformation : Bool) : Bool :=
  minorMisconduct && listedMedium && identifyingInformation

theorem identifyingDisclosureProhibited :
    minorDisclosureProhibited true true true = true := rfl

example : minorDisclosureProhibited true true true = true := by decide
example : minorDisclosureProhibited true true false = false := by decide
```

</details>

### [东莞市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520)

索引公布日 2022-06-14，施行日 2022-08-01。

> 第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》《中华人民共和国突发事件应对法》《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 防灾及保护目的 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防灾及保护目的。条例旨在加强气象灾害防御、减轻灾害损失并保障人民生命财产安全。 -/
inductive WeatherPurpose where
  | strengthenPrevention | reduceLoss | protectLifeAndProperty | setUtilityPrices

def weatherDisasterPurposeDuty : WeatherPurpose → Bool
  | .strengthenPrevention => true
  | .reduceLoss => true
  | .protectLifeAndProperty => true
  | _ => false
theorem weatherDisasterPurpose : weatherDisasterPurposeDuty .strengthenPrevention = true := by decide
example : weatherDisasterPurposeDuty .setUtilityPrices = false := by decide
example : weatherDisasterPurposeDuty .protectLifeAndProperty = true := by decide
```

</details>

> 第四条　市气象部门负责灾害性天气的监测、预报、预警以及气候可行性论证、气象灾害风险评估、人工影响天气等气象灾害防御的管理、服务和监督工作，指导有关部门和镇人民政府（街道办事处）做好气象次生、衍生灾害的监测、预报、预警和减灾等工作。
> 市应急管理部门负责统一组织、统一指挥、统一协调气象灾害突发事件应急救援，统筹综合防灾减灾救灾工作。
> 发展改革、教育、工业和信息化、公安、民政、财政、自然资源、住房城乡建设、交通运输、水务、农业农村、文化广电旅游体育、卫生健康、林业、城市管理综合执法、轨道交通、海事、供水、供电、通信等其他有关部门和单位应当按照各自职责共同做好气象灾害防御工作。

[第 4 条 · 市气象部门灾害性天气业务 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市气象部门灾害性天气业务。市气象部门负责灾害性天气监测、预报和预警。 -/
inductive MeteorologicalTask where
  | monitor | forecast | warn | coordinateEmergencyRescue

def meteorologicalAgencyTasksDuty : MeteorologicalTask → Bool
  | .monitor => true
  | .forecast => true
  | .warn => true
  | _ => false
theorem meteorologicalAgencyTasks : meteorologicalAgencyTasksDuty .monitor = true := by decide
example : meteorologicalAgencyTasksDuty .coordinateEmergencyRescue = false := by decide
example : meteorologicalAgencyTasksDuty .warn = true := by decide
```

</details>

> 第十三条　下列部门应当根据预防暴雨气象灾害的需要，在各自职责内，开展相关防御工作：
> （一）城市管理综合执法部门应当巡查易涝点、垃圾填埋场等重点防御区域，及时清理雨水篦子等排水设施，确保排水顺畅；
> （二）住房城乡建设、交通运输、水务等部门应当督促建设单位和施工单位对在建工地的简易工棚、地下空间、边坡、挡土墙等场所开展安全检查；
> （三）交通运输部门应当组织开展对灾害易发区、危险区内的主要道路及附属设施的监督检查；
> （四）轨道交通部门应当组织开展对地势低洼车站、通风口、过渡段、长大区间等重点区域排水设备设施的监督检查。
> 水务部门应当会同城市管理综合执法、公安机关交通管理等部门成立联合应急小组，在气象部门发布暴雨黄色及以上预警信号后，在严重易涝点现场开展值守。

[第 13 条 · 第二款联合应急小组值守 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款联合应急小组值守。气象部门发布暴雨黄色及以上预警后，联合应急小组在严重易涝点现场值守。 -/
inductive RainWarning where
  | none | blue | yellow | orange | red

def severeSiteDuty (atSevereSite : Bool) (warning : RainWarning) : Bool :=
  atSevereSite && (match warning with
    | .yellow | .orange | .red => true
    | _ => false)
theorem yellowWarningBoundary : severeSiteDuty true .yellow = true := by decide
example : severeSiteDuty true .blue = false := by decide
example : severeSiteDuty false .red = false := by decide
```

</details>

> 第十四条　地铁、地下商城、地下车库、地下通道、地下实验室等低洼易涝地点经营管理单位，应当做好排涝设施的完善和维护，配备沙袋、挡水板、排水泵等应急物资和设备，对低洼地段室外供用电设施做好安全防护，设置警示标志，并根据暴雨等级采取相应措施疏散群众。

[第 14 条 · 警示标志 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标志。低洼易涝地点的经营管理单位应设置警示标志。 -/
def warningSignDutyRule (operator lowLyingFloodProne : Bool) : Bool := operator && lowLyingFloodProne
theorem warningSignDuty : warningSignDutyRule true true = true := by decide
example : warningSignDutyRule true false = false := by decide
example : warningSignDutyRule true true = true := by decide
```

</details>

> 第十五条　雷电防护装置所有权人、管理人或者使用人应当做好雷电防护装置的日常维护。
> 镇人民政府（街道办事处）应当对建筑物、构筑物雷电防护装置的安装和维护开展安全检查，督促建筑物、构筑物所有权人、管理人或者使用人及时安装符合国家标准的雷电防护装置并进行维护。

[第 15 条 · 第一款日常维护主体 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款日常维护主体。雷电防护装置的所有权人、管理人或者使用人承担日常维护职责。 -/
inductive LightningDeviceRole where
  | owner | manager | user | visitor

def lightningMaintenanceDuty : LightningDeviceRole → Bool
  | .owner => true
  | .manager => true
  | .user => true
  | _ => false
theorem lightningMaintenance : lightningMaintenanceDuty .owner = true := by decide
example : lightningMaintenanceDuty .visitor = false := by decide
example : lightningMaintenanceDuty .user = true := by decide
```

</details>

> 第二十二条　市人民政府应当根据气象灾害的危害程度和应急预案，宣布采取停工、停产、停运、停业等一项或者多项应急处置措施，下列部门应当根据职责做好抢险救灾和保障社会基本运行相关工作：
> （一）应急管理部门应当启用应急救援物资储备，调用救灾设备和设施，组织协调开展人员转移和受灾群众救助工作，向受灾群众提供避难场所和生活必需品；
> （二）公安机关交通管理部门应当划定警戒区，标明和封闭危险区域，实行交通管制；
> （三）卫生健康部门应当及时救治受灾人员，对受灾人员提供医疗救护和卫生防疫等保障措施；
> （四）发展改革部门应当做好粮食和救灾物资的储备管理工作，依法报请省人民政府实施临时价格干预措施；
> （五）水务部门组织临时加固堤防和堵截缺口，及时采取河道分洪、开闸泄洪等紧急排水调度措施；
> （六）交通运输部门根据预警信息和有关指令，及时调度在港作业船舶至安全区域避险，督促港口码头等运输企业增设挡水设施等防御措施；
> （七）通信运营单位应当及时启用应急通信系统，保障抢险救灾工作通信畅通；
> （八）供水、供电企业应当优先保障应急指挥、抢险、救治、通信、庇护等单位和场所的用水用电需求。

[第 22 条 · 第四项发展改革部门工作 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项发展改革部门工作。发展改革部门负责粮食及救灾物资储备管理，并依法报请省政府实施临时价格干预措施。 -/
inductive DevelopmentReformTask where
  | manageReserves | requestPriceIntervention | dispatchPortVessels

def developmentReformTasksDuty : DevelopmentReformTask → Bool
  | .manageReserves => true
  | .requestPriceIntervention => true
  | _ => false
theorem developmentReformTasks : developmentReformTasksDuty .manageReserves = true := by decide
example : developmentReformTasksDuty .dispatchPortVessels = false := by decide
example : developmentReformTasksDuty .requestPriceIntervention = true := by decide
```

</details>

> 第二十五条　台风预警信号生效期间，农业农村部门应当协助当地政府做好渔业防台风避险工作，督促指导海上渔船、设施和人员撤离避险；商船应当按照海事部门的指令，避开受影响海域，驶离危险区域或者在指定的港区、锚地、停泊区避风;其他船舶应当执行主管部门的防御指令，及时采取驶离危险水域、回港避风、转港避风等避险措施。

[第 25 条 · 商船执行指令 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商船执行指令。台风预警信号生效期间，商船应按照海事部门指令避险。 -/
def merchantVesselDutyRule (warningActive merchantVessel : Bool) : Bool := warningActive && merchantVessel
theorem merchantVesselDuty : merchantVesselDutyRule true true = true := by decide
example : merchantVesselDutyRule false true = false := by decide
example : merchantVesselDutyRule true true = true := by decide
```

</details>

> 第二十八条　有下列行为之一的，由市气象、住房城乡建设、交通运输、水务等部门按照权限责令改正，并依照国家、省有关法律、法规和规章规定给予行政处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
> (一)按照有关防雷国家标准应当安装雷电防护装置而拒不安装的；
> (二)使用不符合有关防雷国家标准的雷电防护装置或者产品的；
> (三)违反本条例第十六条第一款的规定，未对雷电防护装置进行检测或者经检测不合格又拒不整改的。

[第 28 条 · 第三项未检测或拒不整改 · 查看 Lean 形式化](东莞市气象灾害防御条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项未检测或拒不整改。属规定检测义务范围内，未检测或经检测不合格后拒不整改，触发本条行政处理。 -/
def lightningTestEnforcement (covered tested failed refused : Bool) : Bool :=
  covered && (!tested || (failed && refused))
theorem failedTestRefusal : lightningTestEnforcement true true true true = true := by decide
example : lightningTestEnforcement true true true false = false := by decide
example : lightningTestEnforcement true false false false = true := by decide
```

</details>

### [东莞市水土保持条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb)

索引公布日 2020-05-01，施行日 2020-07-01。

> 第十条　城市建设应当遵循对城市生态影响最低的开发建设原则，在建设公园、广场、人行道等公共项目时，除必需的硬化措施外，应当种植林草，使用透水铺装、植被缓冲带、蓄水新技术等形式代替硬覆盖，增加雨水蓄渗和利用，拦截泥沙，减少水土流失，改善生态环境。

[第 10 条 · 公园、广场、人行道等城市公共建设项目 · 查看 Lean 形式化](东莞市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园、广场、人行道等城市公共建设项目。核对适用项目是否落实林草种植，并区分必要硬化与其余面积的透水等替代措施。 -/
def publicProjectGroundTreatment
    (isUrbanPublicProject hasPlanting necessaryHardening usesAlternative : Bool) : Bool :=
  !isUrbanPublicProject || (hasPlanting && (necessaryHardening || usesAlternative))

theorem requiredHardeningStillNeedsPlanting :
    publicProjectGroundTreatment true false true true = false := by decide

example : publicProjectGroundTreatment true true false true = true := by decide
example : publicProjectGroundTreatment true true false false = false := by decide
```

</details>

> 第三十三条　按照规定设立的松山湖高新技术产业开发区和滨海湾新区管理委员会比照镇人民政府（街道办事处）职责监督和管理辖区范围内水土保持活动。

[第 33 条 · 按规定设立的松山湖高新技术产业开发区和滨海湾新区管理委员会 · 查看 Lean 形式化](东莞市水土保持条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按规定设立的松山湖高新技术产业开发区和滨海湾新区管理委员会。两类指定管理委员会对本辖区水土保持活动比照镇街职责监管。 -/
def committeeSupervisionRule (songshan binhai inJurisdiction : Bool) : Bool :=
  (songshan || binhai) && inJurisdiction

theorem committeeSupervision : committeeSupervisionRule false true true = true := by decide

example : committeeSupervisionRule true false true = true := by decide
example : committeeSupervisionRule false true false = false := by decide
```

</details>

### [东莞市生态文明建设促进与保障条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十四条　以高污染、高能耗行业以及重点监管企业为重点，建立清洁生产信息通报机制，推进绿色清洁生产审核，推广先进适用的清洁生产技术、工艺和装备。

[第 14 条 · 清洁生产信息通报、审核与推广工作 · 查看 Lean 形式化](东莞市生态文明建设促进与保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清洁生产信息通报、审核与推广工作。高污染行业、高能耗行业和重点监管企业均纳入重点范围。 -/
def cleanProductionPriorityRule (highPollution highEnergy keyEnterprise : Bool) : Bool :=
  highPollution || highEnergy || keyEnterprise

theorem cleanProductionPriority : cleanProductionPriorityRule false false true = true := by
  decide

example : cleanProductionPriorityRule false true false = true := by decide
example : cleanProductionPriorityRule false false false = false := by decide
```

</details>

> 第二十一条　市生态环境主管部门应当在跨镇（街道、园区）河涌交界断面、重要河涌断面等设置河涌断面监测点，加强对断面水质的监测，发现水质异常的，应当通报有关镇人民政府（街道办事处、园区管理委员会）进行调查处理。
> 跨镇（街道、园区）河涌交界断面、重要河涌断面由其下游的镇人民政府（街道办事处、园区管理委员会）进行监测。

[第 21 条 · 跨镇河涌交界断面和重要河涌断面 · 查看 Lean 形式化](东莞市生态文明建设促进与保障条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨镇河涌交界断面和重要河涌断面。下游镇街园区负责相关断面监测。 -/
def downstreamMonitoringRule (boundary important downstream : Bool) : Bool :=
  (boundary || important) && downstream

theorem downstreamMonitoring : downstreamMonitoringRule true false true = true := by
  decide

example : downstreamMonitoringRule false true true = true := by decide
example : downstreamMonitoringRule true false false = false := by decide
```

</details>

> 第四十八条　单位或者个人违反法律、法规规定，有下列情形之一，造成大气、地表水、地下水、土壤、森林等环境要素和植物、动物、微生物等生物要素的不利改变，以及上述要素构成的生态系统功能退化，导致生态环境损害且应当依法赔偿的，市人民政府或者其指定的部门可以在运用司法途径维权之前，协商赔偿相关事宜。
> （一）发生较大及以上突发环境事件的；
> （二）在国家和省级主体功能区规划中划定的重点生态功能区、禁止开发区发生环境污染、生态破坏事件的；
> （三）发生其他严重影响生态环境后果的。

[第 48 条 · 生态环境损害赔偿的诉前协商 · 查看 Lean 形式化](东莞市生态文明建设促进与保障条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害赔偿的诉前协商。存在违法、依法应赔的生态损害、法定情形及适格主体时，可在司法维权前协商。 -/
def preLitigationConsultationRule (violation compensableDamage authorized beforeJudicialAction majorEvent plannedZoneEvent severeEffect : Bool) : Bool :=
  violation && compensableDamage && authorized && beforeJudicialAction && (majorEvent || plannedZoneEvent || severeEffect)

theorem preLitigationConsultation : preLitigationConsultationRule true true true true true false false = true := by
  decide

example : preLitigationConsultationRule true true true true false true false = true := by decide
example : preLitigationConsultationRule true true true false true false false = false := by decide
```

</details>

> 第五十条　市人民政府、镇人民政府（街道办事处、园区管理委员会）鼓励生产经营企业和个人购买环境污染责任保险。

[第 50 条 · 环境污染责任保险 · 查看 Lean 形式化](东莞市生态文明建设促进与保障条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境污染责任保险。市政府和镇街园区面向生产经营企业与个人开展投保鼓励。 -/
def insuranceEncouragementRule (city township operatingBusiness individual : Bool) : Bool :=
  (city || township) && (operatingBusiness || individual)

theorem insuranceEncouragement : insuranceEncouragementRule false true false true = true := by
  decide

example : insuranceEncouragementRule true false true false = true := by decide
example : insuranceEncouragementRule true false false false = false := by decide
```

</details>

> 第五十八条　年度评价和目标考核结果分为优秀、良好、合格与不合格。评价考核结果作为责任主体主要负责人、相关直接责任人综合评价及责任追究、离任审计的重要参考。

[第 58 条 · 年度评价和目标考核结果的运用 · 查看 Lean 形式化](东莞市生态文明建设促进与保障条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度评价和目标考核结果的运用。责任主体主要负责人和相关直接责任人的综合评价、责任追究、离任审计均可参考考核结果。 -/
def assessmentReferenceRule (principal directlyResponsible evaluation accountability departureAudit : Bool) : Bool :=
  (principal || directlyResponsible) && (evaluation || accountability || departureAudit)

theorem assessmentReference : assessmentReferenceRule false true false false true = true := by
  decide

example : assessmentReferenceRule true false true false false = true := by decide
example : assessmentReferenceRule false false false true false = false := by decide
```

</details>

### [东莞市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第二十一条　对本条例施行前购买的不符合现行国家标准的电动自行车，设置两年过渡期管理。由公安机关交通管理部门按照有关规定发放临时号牌，过渡期满后不得上道路行驶。
> 过渡期从本条例施行之日起计算。

[第 21 条 · 不符合现行国标的存量电动自行车过渡期 · 查看 Lean 形式化](东莞市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合现行国标的存量电动自行车过渡期。施行前购买且不符合现行国标的电动自行车在两年过渡期满后不得上道路行驶 -/
def transitionalRoadBan (boughtBeforeEffect noncompliant : Bool) (completedYears : Nat) : Bool :=
  boughtBeforeEffect && noncompliant && decide (2 ≤ completedYears)

theorem transitionEndsAfterTwoYears (years : Nat) (elapsed : 2 ≤ years) :
    transitionalRoadBan true true years = true := by
  simp [transitionalRoadBan, elapsed]

example : transitionalRoadBan true true 1 = false := by decide
example : transitionalRoadBan true true 2 = true := by decide
example : transitionalRoadBan false true 2 = false := by decide
```

</details>

> 第四十九条　公安机关交通管理部门可以采取协助维护交通秩序、观看视频课程等方式，对违反道路通行规定的电动自行车驾驶人进行交通安全教育。
> 电动自行车驾驶人有违反道路通行规定的行为，情节轻微，且自愿接受交通安全教育的，可以给予口头警告，免予罚款处罚。

[第 49 条 · 电动自行车驾驶人道路轻微违法的裁量 · 查看 Lean 形式化](东莞市电动自行车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车驾驶人道路轻微违法的裁量。违反道路通行规定、情节轻微且自愿接受交通安全教育时可以口头警告并免罚款 -/
def oralWarningWithFineWaiverAvailable
    (roadViolation minorSeverity voluntaryEducation : Bool) : Bool :=
  roadViolation && minorSeverity && voluntaryEducation

theorem voluntaryEducationRequired (violation minorSeverity : Bool) :
    oralWarningWithFineWaiverAvailable violation minorSeverity false = false := by
  simp [oralWarningWithFineWaiverAvailable]

example : oralWarningWithFineWaiverAvailable true true true = true := by decide
example : oralWarningWithFineWaiverAvailable true false true = false := by decide
```

</details>

> 第五十条　按照规定设立的园区管理委员会比照镇人民政府（街道办事处）职责负责辖区范围内电动自行车管理活动。

[第 50 条 · 园区管理委员会职责 · 查看 Lean 形式化](东莞市电动自行车管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区管理委员会职责。按规定设立的园区管理委员会，比照镇人民政府或街道办事处职责，管理本辖区内的电动自行车活动 -/
def parkCommitteeManagesByTownOrSubdistrictDuties
    (lawfullyEstablished withinJurisdiction isElectricBicycleActivity : Bool) : Bool :=
  lawfullyEstablished && withinJurisdiction && isElectricBicycleActivity

theorem parkCommitteeResponsibilityRequiresJurisdiction
    (lawfullyEstablished withinJurisdiction isElectricBicycleActivity : Bool)
    (h : parkCommitteeManagesByTownOrSubdistrictDuties
      lawfullyEstablished withinJurisdiction isElectricBicycleActivity = true) :
    withinJurisdiction = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).2

example : parkCommitteeManagesByTownOrSubdistrictDuties true true true = true := by decide
example : parkCommitteeManagesByTownOrSubdistrictDuties true false true = false := by decide
example : parkCommitteeManagesByTownOrSubdistrictDuties false true true = false := by decide
```

</details>

### [东莞市茅洲河流域协同保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018)

索引公布日 2025-10-23，施行日 2026-01-01。

> 第一条　为了加强东莞、深圳两市对茅洲河流域的协同保护，合理利用流域资源，改善流域生态环境，防治污染，推动流域高质量发展，根据有关法律、法规，结合本市实际制定本规定。

[第 1 条 · 流域协同保护目的 · 查看 Lean 形式化](东莞市茅洲河流域协同保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域协同保护目的。规定旨在加强莞深流域协同保护并合理利用资源、改善生态、防治污染、推动高质量发展。 -/
inductive BasinPurpose where
  | jointProtection | reasonableResourceUse | improveEcology | preventPollution | highQualityDevelopment | setHousingRent

def basinProtectionPurposeDuty : BasinPurpose → Bool
  | .jointProtection => true
  | .reasonableResourceUse => true
  | .improveEcology => true
  | .preventPollution => true
  | .highQualityDevelopment => true
  | _ => false
theorem basinProtectionPurpose : basinProtectionPurposeDuty .jointProtection = true := by decide
example : basinProtectionPurposeDuty .setHousingRent = false := by decide
example : basinProtectionPurposeDuty .highQualityDevelopment = true := by decide
```

</details>

### [东莞市零散工业废水管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十二条　依法应当纳入环境影响评价管理的零散工业废水产生单位应当安装工业用水水表、储存量计量设备、视频监控设备等设备，与生态环境部门监控设备联网，并对相关设备进行检查维护，保证其正常运行。

[第 12 条 · 依法纳入环境影响评价管理的零散工业废水产生单位 · 查看 Lean 形式化](东莞市零散工业废水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法纳入环境影响评价管理的零散工业废水产生单位。核对工业用水水表和储存量计量设备的安装。 -/
def industrialMeasurementRule (inEia hasWaterMeter hasStorageMeter : Bool) : Bool :=
  !inEia || (hasWaterMeter && hasStorageMeter)

theorem industrialMeasurement : industrialMeasurementRule true true false = false := by
  decide

example : industrialMeasurementRule true true true = true := by decide
example : industrialMeasurementRule true false true = false := by decide
```

</details>

### [东莞市饮用水源水质保护条例](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42)

索引公布日 2022-08-29，施行日 2022-08-29。

> 第十四条　饮用水源所在地镇人民政府（街道办事处）负责辖区内的水污染防治和饮用水源水质保护工作。

[第 14 条 · 饮用水源所在地镇人民政府和街道办事处 · 查看 Lean 形式化](东莞市饮用水源水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水源所在地镇人民政府和街道办事处。按水源所在地和事项是否在辖区内确定属地负责机关。 -/
def localSourceProtectionRule (town street sourceLocated matterInJurisdiction : Bool) : Bool :=
  (town || street) && sourceLocated && matterInJurisdiction

theorem localSourceProtection : localSourceProtectionRule true false true true = true := by
  decide

example : localSourceProtectionRule false true true true = true := by decide
example : localSourceProtectionRule true false true false = false := by decide
```

</details>

> 第十九条　饮用水源一级保护区内的水质，适用国家《地表水环境质量标准》Ⅱ类标准；饮用水源二级保护区内的水质，适用国家《地表水环境质量标准》Ⅲ类标准。

[第 19 条 · 饮用水源一级和二级保护区 · 查看 Lean 形式化](东莞市饮用水源水质保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水源一级和二级保护区。一级适用国家地表水环境质量Ⅱ类标准，二级适用Ⅲ类标准。 -/
def sourceZoneStandardRule (zone waterClass : Nat) : Bool :=
  (zone == 1 && waterClass == 2) || (zone == 2 && waterClass == 3)

theorem sourceZoneStandard : sourceZoneStandardRule 1 2 = true := by
  decide

example : sourceZoneStandardRule 2 3 = true := by decide
example : sourceZoneStandardRule 2 2 = false := by decide
```

</details>

> 第二十二条　饮用水源所在地镇人民政府（街道办事处）应当在辖区内的饮用水源保护区边界设置明确的地理界标、明显的警示标志，在饮用水源一级保护区人类活动频繁区域设置隔离防护措施，在取水口周围安装监控设备，防止人为活动对饮用水源水质造成影响。
> 禁止任何单位和个人拆除、覆盖、擅自移动、涂改和损坏饮用水源保护区地理界标、警示标志、隔离防护措施或者监控设备。

[第 22 条 · 饮用水源保护区边界的地理界标和警示标志 · 查看 Lean 形式化](东莞市饮用水源水质保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水源保护区边界的地理界标和警示标志。属地镇街须同时设置明确的地理界标和明显的警示标志。 -/
def sourceBoundarySignsRule (atProtectedBoundary clearMarker visibleWarning : Bool) : Bool :=
  !atProtectedBoundary || (clearMarker && visibleWarning)

theorem sourceBoundarySigns : sourceBoundarySignsRule true true false = false := by
  decide

example : sourceBoundarySignsRule true true true = true := by decide
example : sourceBoundarySignsRule true false true = false := by decide
```

</details>

### [东莞市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb)

索引公布日 2026-08-07。

> 第四十七条　本条例自2026年9月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [东莞市养犬管理条例](原文/东莞市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33) | 43 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 4 条 · 并列行为核对](条文补录2301.lean#L12) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 协助职责核对](条文补录2801.lean#L26) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 义务](行为规范001.lean#L155) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 工作日数余量](条文补录001.lean#L27) · [第 13 条 · 任一情形](条文补录001.lean#L41) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L159) · [16](东莞市养犬管理条例.lean#L51) · [第 17 条 · 义务](行为规范001.lean#L163) · [第 18 条 · 义务](行为规范001.lean#L167) · [第 19 条 · 日数余量](条文补录001.lean#L57) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [第 23 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L27) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [27](东莞市养犬管理条例.lean#L11) · [28](东莞市养犬管理条例.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L28) · [30](东莞市养犬管理条例.lean#L90) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 32 条 · 工作日数余量](条文补录001.lean#L73) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 34 条 · 罚款区间](条文补录001.lean#L88) · [第 35 条 · 罚款区间](条文补录001.lean#L101) · [36](东莞市养犬管理条例.lean#L108) · [第 37 条 · 罚款区间](条文补录001.lean#L116) · [第 38 条 · 罚款区间](条文补录001.lean#L129) · [第 39 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 40 条 · 罚款区间](条文补录001.lean#L142) · [第 41 条 · 罚款区间](条文补录001.lean#L155) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 43 条 · 何时开始施行](条文补录14402.lean#L14) |
| [东莞市出租屋治安与消防安全管理条例](原文/东莞市出租屋治安与消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a) | 36 | [1](东莞市出租屋治安与消防安全管理条例.lean#L11) · [2](东莞市出租屋治安与消防安全管理条例.lean#L27) · [第 3 条 · 义务](行为规范001.lean#L174) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L25) · [5](东莞市出租屋治安与消防安全管理条例.lean#L39) · [6](东莞市出租屋治安与消防安全管理条例.lean#L61) · [7](东莞市出租屋治安与消防安全管理条例.lean#L83) · [8](东莞市出租屋治安与消防安全管理条例.lean#L106) · [9](东莞市出租屋治安与消防安全管理条例.lean#L116) · [10](东莞市出租屋治安与消防安全管理条例.lean#L137) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [12](东莞市出租屋治安与消防安全管理条例.lean#L147) · [13](东莞市出租屋治安与消防安全管理条例.lean#L163) · [第 14 条 · 期限余量](数值规则.lean#L24) · [15](东莞市出租屋治安与消防安全管理条例.lean#L186) · [第 16 条 · 工作日数余量](条文补录001.lean#L168) · [第 17 条 · 工作日数余量](条文补录001.lean#L182) · [18](东莞市出租屋治安与消防安全管理条例.lean#L207) · [第 19 条 · 数量下限](条文补录101.lean#L13) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 分句条件义务](条文补录601.lean#L40) · [22](东莞市出租屋治安与消防安全管理条例.lean#L230) · [第 23 条 · 义务](行为规范001.lean#L178) · [第 24 条 · 义务](行为规范001.lean#L182) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 任一情形](条文补录001.lean#L196) · [第 29 条 · 罚款区间](条文补录001.lean#L214) · [30](东莞市出租屋治安与消防安全管理条例.lean#L250) · [31](东莞市出租屋治安与消防安全管理条例.lean#L261) · [第 32 条 · 罚款区间](条文补录001.lean#L227) · [第 33 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L39) · [35](东莞市出租屋治安与消防安全管理条例.lean#L272) · [第 36 条 · 何时开始施行](条文补录001.lean#L240) |
| [东莞市制定地方性法规条例](原文/东莞市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 15 条 · 阶段义务](条文补录501.lean#L15) · [第 16 条 · 义务](行为规范001.lean#L189) · [第 17 条 · 义务](行为规范001.lean#L193) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 职责分工事项](条文补录801.lean#L26) · [第 20 条 · 制定编制主体](条文补录2201.lean#L12) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 22 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 23 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 24 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 28 条 · 并列行为核对](条文补录2301.lean#L26) · [第 29 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 31 条 · 派员职责核对](条文补录2801.lean#L39) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 37 条 · 过半数](条文补录101.lean#L29) · [第 38 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 39 条 · 条件义务](条文补录401.lean#L67) · [第 40 条 · 阶段义务](条文补录501.lean#L28) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 42 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 43 条 · 阶段义务](条文补录501.lean#L41) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 46 条 · 条件义务](条文补录401.lean#L80) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 50 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 51 条 · 派员职责核对](条文补录2801.lean#L52) · [第 52 条 · 阶段义务](条文补录501.lean#L54) · [53](东莞市制定地方性法规条例.lean#L13) · [第 54 条 · 报告报送要求](条文补录2401.lean#L24) · [第 55 条 · 报告报送要求](条文补录2401.lean#L37) · [第 56 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 57 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 58 条 · 过半数](条文补录101.lean#L42) · [第 59 条 · 可选决策程序](条文补录3101.lean#L68) · [第 60 条 · 可选办理方式](条文补录3101.lean#L82) · [第 61 条 · 可选决策程序](条文补录3101.lean#L96) · [第 62 条 · 报告报送要求](条文补录2401.lean#L50) · [第 63 条 · 条件义务](条文补录401.lean#L93) · [第 64 条 · 日数余量](条文补录001.lean#L253) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 67 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [68](东莞市制定地方性法规条例.lean#L46) · [第 69 条 · 过半数](条文补录101.lean#L55) · [第 70 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 71 条 · 日数余量](条文补录001.lean#L266) · [第 72 条 · 条件义务](条文补录401.lean#L106) · [第 73 条 · 主体许可行为](条文补录901.lean#L12) · [第 74 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 75 条 · 报告报送要求](条文补录2401.lean#L63) · [第 76 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 77 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 78 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 79 条 · 可选决策程序](条文补录3101.lean#L124) · [第 80 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 81 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 82 条 · 义务](行为规范001.lean#L197) · [第 83 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 84 条 · 何时开始施行](条文补录14201.lean#L14) |
| [东莞市城市管理综合执法条例](原文/东莞市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4) | 41 | [1](东莞市城市管理综合执法条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L215) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 期限余量](数值规则.lean#L37) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [9](东莞市城市管理综合执法条例.lean#L27) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 12 条 · 义务](行为规范001.lean#L219) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 14 条 · 义务](行为规范001.lean#L223) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 17 条 · 数量下限](条文补录101.lean#L110) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 19 条 · 义务](行为规范001.lean#L227) · [第 20 条 · 义务](行为规范001.lean#L231) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 阶段义务](条文补录501.lean#L67) · [第 23 条 · 日数余量](条文补录001.lean#L292) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 25 条 · 通知告知要求](条文补录2401.lean#L76) · [第 26 条 · 条件许可行为](条文补录901.lean#L51) · [第 27 条 · 条件许可行为](条文补录901.lean#L64) · [第 28 条 · 义务](行为规范001.lean#L235) · [第 29 条 · 义务](行为规范001.lean#L239) · [第 30 条 · 工作日数余量](条文补录001.lean#L305) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L54) · [32](东莞市城市管理综合执法条例.lean#L50) · [第 33 条 · 工作日数余量](条文补录001.lean#L320) · [第 34 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 36 条 · 义务](行为规范001.lean#L243) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 38 条 · 限期指令核对](条文补录2601.lean#L12) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 41 条 · 何时开始施行](条文补录001.lean#L335) |
| [东莞市户外广告设施和招牌设置管理条例](原文/东莞市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L198) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 6 条 · 义务](行为规范001.lean#L328) · [第 7 条 · 办理管理主体](条文补录2201.lean#L51) · [第 8 条 · 列举情形之一](条文补录301.lean#L214) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 分句条件义务](条文补录601.lean#L105) · [第 11 条 · 规定要求核对](条文补录1401.lean#L52) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 14 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 工作日数余量](条文补录001.lean#L552) · [第 17 条 · 日数余量](条文补录001.lean#L566) · [第 18 条 · 分项义务](条文补录301.lean#L240) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 20 条 · 公示公开要求](条文补录2401.lean#L102) · [第 21 条 · 日数余量](条文补录001.lean#L582) · [第 22 条 · 工作日数余量](条文补录001.lean#L595) · [第 23 条 · 工作日数余量](条文补录001.lean#L610) · [第 24 条 · 期限余量](数值规则.lean#L65) · [第 25 条 · 分项义务](条文补录301.lean#L257) · [第 26 条 · 日数余量](条文补录001.lean#L625) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 日数余量](条文补录001.lean#L641) · [第 29 条 · 符合要求核对](条文补录3801.lean#L12) · [第 30 条 · 触发事实下的义务记录](条文补录14801.lean#L13) · [第 31 条 · 日数余量](条文补录001.lean#L655) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 33 条 · 加强工作](条文补录1701.lean#L38) · [第 34 条 · 清单义务适用](条文补录2001.lean#L69) · [第 35 条 · 义务](行为规范001.lean#L332) · [第 36 条 · 主体许可行为](条文补录901.lean#L77) · [第 37 条 · 罚款区间](条文补录001.lean#L669) · [第 38 条 · 罚款区间](条文补录001.lean#L683) · [第 39 条 · 罚款区间](条文补录001.lean#L696) · [第 40 条 · 罚款区间](条文补录001.lean#L709) · [第 41 条 · 罚款区间](条文补录001.lean#L722) · [第 42 条 · 罚款区间](条文补录001.lean#L735) · [第 43 条 · 罚款区间](条文补录001.lean#L748) · [第 44 条 · 罚款区间](条文补录001.lean#L763) · [第 45 条 · 罚款区间](条文补录001.lean#L776) · [第 46 条 · 列举情形之一](条文补录301.lean#L278) · [第 47 条 · 数量下限](条文补录101.lean#L122) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 49 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 50 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L104) · [52](东莞市户外广告设施和招牌设置管理条例.lean#L11) · [第 53 条 · 何时开始施行](条文补录001.lean#L790) |
| [东莞市文明行为促进条例](原文/东莞市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L315) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L354) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [7](东莞市文明行为促进条例.lean#L55) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L71) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [21](东莞市文明行为促进条例.lean#L11) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 23 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [24](东莞市文明行为促进条例.lean#L79) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 28 条 · 义务](行为规范001.lean#L358) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 制定文件](条文补录1601.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L362) · [第 32 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 33 条 · 阶段义务](条文补录501.lean#L119) · [第 34 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 36 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 37 条 · 义务](行为规范001.lean#L366) · [第 38 条 · 并列义务](条文补录401.lean#L236) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 40 条 · 适用语境与履行义务](条文补录14404.lean#L11) · [41](东莞市文明行为促进条例.lean#L31) · [第 42 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 43 条 · 罚款区间](数值规则.lean#L79) · [第 44 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 45 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 47 条 · 何时开始施行](条文补录001.lean#L816) |
| [东莞市气象灾害防御条例](原文/东莞市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520) | 29 | [1](东莞市气象灾害防御条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L373) · [4](东莞市气象灾害防御条例.lean#L28) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 义务](行为规范001.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L381) · [第 8 条 · 义务](行为规范001.lean#L385) · [第 9 条 · 制定文件](条文补录1601.lean#L90) · [第 10 条 · 办理管理主体](条文补录2201.lean#L64) · [第 11 条 · 周期办理](条文补录1201.lean#L117) · [第 12 条 · 义务](行为规范001.lean#L389) · [13](东莞市气象灾害防御条例.lean#L47) · [14](东莞市气象灾害防御条例.lean#L68) · [15](东莞市气象灾害防御条例.lean#L78) · [第 16 条 · 会同办理](条文补录1201.lean#L130) · [第 17 条 · 义务](行为规范001.lean#L393) · [第 18 条 · 将字限定与同案行为核对](条文补录8101.lean#L86) · [第 19 条 · 义务](行为规范001.lean#L397) · [第 20 条 · 阶段义务](条文补录501.lean#L132) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L25) · [22](东莞市气象灾害防御条例.lean#L96) · [第 23 条 · 分句条件义务](条文补录601.lean#L144) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [25](东莞市气象灾害防御条例.lean#L120) · [第 26 条 · 行动时效性核对](条文补录2501.lean#L91) · [第 27 条 · 组织职责核对](条文补录2801.lean#L130) · [28](东莞市气象灾害防御条例.lean#L130) · [第 29 条 · 何时开始施行](条文补录001.lean#L829) |
| [东莞市水土保持条例](原文/东莞市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L332) · [第 3 条 · 义务](行为规范001.lean#L404) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 6 条 · 义务](行为规范001.lean#L408) · [第 7 条 · 义务](行为规范001.lean#L412) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [10](东莞市水土保持条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L416) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 义务](行为规范001.lean#L420) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L131) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 19 条 · 及时办理](条文补录1201.lean#L143) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 21 条 · 普遍禁止](条文补录701.lean#L66) · [第 22 条 · 条件义务](条文补录401.lean#L249) · [第 23 条 · 分句条件义务](条文补录601.lean#L196) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 25 条 · 阶段义务](条文补录501.lean#L145) · [第 26 条 · 分句条件义务](条文补录601.lean#L222) · [第 27 条 · 义务](行为规范001.lean#L424) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 同版引条前件](条文补录10201.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L842) · [第 31 条 · 罚款区间](条文补录001.lean#L860) · [第 32 条 · 罚款区间](数值规则.lean#L92) · [33](东莞市水土保持条例.lean#L26) · [第 34 条 · 何时开始施行](条文补录001.lean#L880) |
| [东莞市生态文明建设促进与保障条例](原文/东莞市生态文明建设促进与保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L466) · [第 3 条 · 村居委员会职责](条文补录701.lean#L92) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 义务](行为规范001.lean#L450) · [第 7 条 · 普遍义务](条文补录701.lean#L105) · [第 8 条 · 义务](行为规范001.lean#L454) · [第 9 条 · 并列五项任务](条文补录1101.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L458) · [第 11 条 · 协助职责核对](条文补录2801.lean#L169) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [14](东莞市生态文明建设促进与保障条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 19 条 · 并列四项任务](条文补录1101.lean#L78) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [21](东莞市生态文明建设促进与保障条例.lean#L25) · [第 22 条 · 推进职责核对](条文补录2801.lean#L195) · [第 23 条 · 社会公开](条文补录1201.lean#L169) · [第 24 条 · 明确事项核对](条文补录3001.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 29 条 · 义务](行为规范001.lean#L462) · [第 30 条 · 义务](行为规范001.lean#L466) · [第 31 条 · 普遍义务](条文补录701.lean#L118) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 33 条 · 分句条件义务](条文补录601.lean#L274) · [第 34 条 · 直接负责事项](条文补录801.lean#L161) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 37 条 · 义务](行为规范001.lean#L470) · [第 38 条 · 并列三项任务](条文补录1101.lean#L91) · [第 39 条 · 义务](行为规范001.lean#L474) · [第 40 条 · 义务](行为规范001.lean#L478) · [第 41 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 44 条 · 义务](行为规范001.lean#L482) · [第 45 条 · 义务](行为规范001.lean#L486) · [第 46 条 · 义务](行为规范001.lean#L490) · [第 47 条 · 主体权利行使](条文补录901.lean#L129) · [48](东莞市生态文明建设促进与保障条例.lean#L40) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L234) · [50](东莞市生态文明建设促进与保障条例.lean#L57) · [第 51 条 · 义务](行为规范001.lean#L494) · [第 52 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 53 条 · 逐年办理](条文补录1201.lean#L182) · [第 54 条 · 义务](行为规范001.lean#L498) · [第 55 条 · 及时办理](条文补录1201.lean#L195) · [第 56 条 · 义务](行为规范001.lean#L502) · [第 57 条 · 义务](行为规范001.lean#L506) · [58](东莞市生态文明建设促进与保障条例.lean#L71) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 60 条 · 任一情形](条文补录001.lean#L1238) · [第 61 条 · 罚款区间](条文补录001.lean#L1260) · [第 62 条 · 同版引款前件](条文补录10201.lean#L48) · [第 63 条 · 罚款区间](数值规则.lean#L126) · [第 64 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 65 条 · 何时开始施行](条文补录14201.lean#L45) |
| [东莞市电动自行车管理条例](原文/东莞市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L482) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L513) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 8 条 · 义务](行为规范001.lean#L517) · [第 9 条 · 义务](行为规范001.lean#L521) · [第 10 条 · 标准规范核对](条文补录1401.lean#L91) · [第 11 条 · 适用语境与履行义务](条文补录14404.lean#L28) · [第 12 条 · 条件许可行为](条文补录901.lean#L142) · [第 13 条 · 鼓励事项](条文补录1501.lean#L124) · [第 14 条 · 分项禁止](条文补录301.lean#L498) · [第 15 条 · 鼓励事项](条文补录1501.lean#L138) · [第 16 条 · 义务与禁止](条文补录601.lean#L287) · [第 17 条 · 社会公开](条文补录1201.lean#L208) · [第 18 条 · 期限余量](数值规则.lean#L139) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 20 条 · 工作日数余量](条文补录001.lean#L1274) · [21](东莞市电动自行车管理条例.lean#L11) · [第 22 条 · 任一情形](条文补录001.lean#L1288) · [第 23 条 · 日数余量](条文补录001.lean#L1305) · [第 24 条 · 任一情形](条文补录001.lean#L1319) · [第 25 条 · 义务](行为规范001.lean#L525) · [第 26 条 · 义务](行为规范001.lean#L529) · [第 27 条 · 并列行为核对](条文补录2301.lean#L54) · [第 28 条 · 年满周岁](条文补录101.lean#L219) · [第 29 条 · 分项义务](条文补录301.lean#L519) · [第 30 条 · 禁止行为](条文补录001.lean#L1334) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 32 条 · 制定文件](条文补录1601.lean#L129) · [第 33 条 · 鼓励事项](条文补录1501.lean#L152) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 37 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 38 条 · 分项禁止](条文补录301.lean#L543) · [第 39 条 · 分句条件义务](条文补录601.lean#L300) · [第 40 条 · 义务](行为规范001.lean#L533) · [第 41 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L1357) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 44 条 · 罚款区间](条文补录001.lean#L1371) · [第 45 条 · 任一情形](条文补录001.lean#L1384) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 47 条 · 罚款区间](条文补录001.lean#L1406) · [第 48 条 · 罚款区间](条文补录001.lean#L1419) · [49](东莞市电动自行车管理条例.lean#L28) · [50](东莞市电动自行车管理条例.lean#L55) · [第 51 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 52 条 · 何时开始施行](条文补录001.lean#L1433) |
| [东莞市茅洲河流域协同保护规定](原文/东莞市茅洲河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018) | 20 | [1](东莞市茅洲河流域协同保护规定.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范001.lean#L540) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 8 条 · 义务](行为规范001.lean#L544) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L548) · [第 11 条 · 会同职责核对](条文补录2801.lean#L260) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L552) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 15 条 · 会同职责核对](条文补录2801.lean#L273) · [第 16 条 · 会同职责核对](条文补录2801.lean#L286) · [第 17 条 · 并列方式核对](条文补录2301.lean#L68) · [第 18 条 · 支持事项](条文补录1501.lean#L180) · [第 19 条 · 义务](行为规范001.lean#L556) · [第 20 条 · 何时开始施行](条文补录001.lean#L1446) |
| [东莞市零散工业废水管理条例](原文/东莞市零散工业废水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L566) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 及时办理](条文补录1201.lean#L221) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 会同办理](条文补录1201.lean#L234) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L563) · [第 9 条 · 清单义务适用](条文补录2001.lean#L97) · [第 10 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L567) · [12](东莞市零散工业废水管理条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L571) · [第 14 条 · 清单禁止适用](条文补录2001.lean#L111) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 清单义务适用](条文补录2001.lean#L125) · [第 17 条 · 义务](行为规范001.lean#L575) · [第 18 条 · 义务](行为规范001.lean#L579) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 20 条 · 阶段义务](条文补录501.lean#L171) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 23 条 · 义务](行为规范001.lean#L583) · [第 24 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 25 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 26 条 · 罚款区间](条文补录001.lean#L1459) · [第 27 条 · 罚款区间](数值规则.lean#L153) · [第 28 条 · 罚款区间](条文补录001.lean#L1472) · [第 29 条 · 罚款区间](条文补录001.lean#L1486) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 31 条 · 罚款区间](条文补录001.lean#L1499) · [第 32 条 · 罚款区间](条文补录001.lean#L1512) · [第 33 条 · 罚款区间](条文补录001.lean#L1526) · [第 34 条 · 同版引条前件](条文补录10201.lean#L66) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 39 条 · 何时开始施行](条文补录14201.lean#L59) |
| [东莞市饮用水源水质保护条例](原文/东莞市饮用水源水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 7 条 · 并列义务](条文补录401.lean#L288) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L117) · [第 11 条 · 清单职责适用](条文补录2001.lean#L139) · [第 12 条 · 清单职责适用](条文补录2001.lean#L153) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [14](东莞市饮用水源水质保护条例.lean#L11) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 16 条 · 义务](行为规范001.lean#L617) · [第 17 条 · 协同职责核对](条文补录2801.lean#L299) · [第 18 条 · 阶段义务](条文补录501.lean#L184) · [19](东莞市饮用水源水质保护条例.lean#L25) · [第 20 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [22](东莞市饮用水源水质保护条例.lean#L39) · [第 23 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 25 条 · 列举前两项禁止核对](条文补录6101.lean#L28) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 27 条 · 及时办理](条文补录1201.lean#L260) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 29 条 · 义务](行为规范001.lean#L621) · [第 30 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 义务](行为规范001.lean#L625) · [第 32 条 · 义务](行为规范001.lean#L629) · [第 33 条 · 义务](行为规范001.lean#L633) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 35 条 · 义务](行为规范001.lean#L637) · [第 36 条 · 可选办理方式](条文补录3101.lean#L138) · [第 37 条 · 义务](行为规范001.lean#L641) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 39 条 · 义务](行为规范001.lean#L645) · [第 40 条 · 义务](行为规范001.lean#L649) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 42 条 · 罚款区间](条文补录001.lean#L1555) · [第 43 条 · 罚款区间](数值规则.lean#L166) · [第 44 条 · 罚款区间](条文补录001.lean#L1568) · [第 45 条 · 罚款区间](条文补录001.lean#L1581) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 47 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 48 条 · 何时开始施行](条文补录14201.lean#L73) |
| [东莞市优化营商环境条例](原文/东莞市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 选项和禁令分句分别核对](条文补录10301.lean#L12) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L32) · [第 16 条 · 义务](行为规范001.lean#L36) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L44) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L48) · [第 22 条 · 义务](行为规范001.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L56) · [第 24 条 · 义务](行为规范001.lean#L60) · [第 25 条 · 义务](行为规范001.lean#L64) · [第 26 条 · 义务](行为规范001.lean#L68) · [第 27 条 · 加强工作](条文补录1701.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L72) · [第 29 条 · 义务](行为规范001.lean#L76) · [第 30 条 · 会同办理](条文补录1201.lean#L13) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L80) · [第 33 条 · 义务](行为规范001.lean#L84) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 35 条 · 义务](行为规范001.lean#L88) · [第 36 条 · 义务](行为规范001.lean#L92) · [第 37 条 · 义务](行为规范001.lean#L96) · [第 38 条 · 义务](行为规范001.lean#L100) · [第 39 条 · 义务](行为规范001.lean#L104) · [第 40 条 · 义务](行为规范001.lean#L108) · [第 41 条 · 义务](行为规范001.lean#L112) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 43 条 · 义务](行为规范001.lean#L116) · [第 44 条 · 义务](行为规范001.lean#L120) · [第 45 条 · 义务](行为规范001.lean#L124) · [第 46 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 47 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 49 条 · 义务](行为规范001.lean#L128) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 51 条 · 义务](行为规范001.lean#L132) · [第 52 条 · 鼓励事项](条文补录1501.lean#L26) · [第 53 条 · 义务](行为规范001.lean#L136) · [第 54 条 · 义务](行为规范001.lean#L140) · [第 55 条 · 义务](行为规范001.lean#L144) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 57 条 · 推进职责核对](条文补录2801.lean#L13) · [第 58 条 · 并列六项任务](条文补录1101.lean#L13) · [第 59 条 · 加强工作](条文补录1701.lean#L25) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 61 条 · 何时开始施行](条文补录001.lean#L14) |
| [东莞市城中村改造条例](原文/东莞市城中村改造条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [第 8 条 · 并列义务](条文补录401.lean#L119) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 会同办理](条文补录1201.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L204) · [第 14 条 · 比例下限](条文补录101.lean#L69) · [第 15 条 · 可选行为记录](条文补录9901.lean#L12) · [第 16 条 · 数量下限](条文补录101.lean#L82) · [第 17 条 · 主体许可行为](条文补录901.lean#L25) · [第 18 条 · 数量下限](条文补录101.lean#L96) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 24 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 25 条 · 分句条件义务](条文补录601.lean#L53) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 28 条 · 可选行为记录](条文补录9901.lean#L31) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 34 条 · 义务](行为规范001.lean#L208) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 37 条 · 何时开始施行](条文补录001.lean#L279) |
| [东莞市市容和环境卫生管理条例](原文/东莞市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L65) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L250) · [第 5 条 · 机构身份与职责记录](条文补录15001.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L254) · [第 7 条 · 义务](行为规范001.lean#L258) · [第 8 条 · 并列义务](条文补录401.lean#L171) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 周期办理](条文补录1201.lean#L78) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L25) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 14 条 · 义务](行为规范001.lean#L262) · [第 15 条 · 标准规范核对](条文补录1401.lean#L26) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 周期办理](条文补录1201.lean#L91) · [第 19 条 · 协调关系核对](条文补录2701.lean#L12) · [第 20 条 · 标准规范核对](条文补录1401.lean#L39) · [第 21 条 · 阶段义务](条文补录501.lean#L80) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L266) · [第 24 条 · 两项禁止](条文补录601.lean#L79) · [第 25 条 · 禁止](行为规范001.lean#L270) · [第 26 条 · 禁止](行为规范001.lean#L274) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 28 条 · 分项义务](条文补录301.lean#L81) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 30 条 · 阶段义务](条文补录501.lean#L93) · [第 31 条 · 同句分段核对义务与禁止](条文补录15002.lean#L12) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 并列义务](条文补录401.lean#L184) · [第 34 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 35 条 · 条件禁止](条文补录401.lean#L197) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L278) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 39 条 · 两项禁止](条文补录601.lean#L92) · [第 40 条 · 并列两项任务](条文补录1101.lean#L52) · [第 41 条 · 罚款区间](条文补录001.lean#L348) · [第 42 条 · 罚款区间](条文补录001.lean#L361) · [第 43 条 · 罚款区间](条文补录001.lean#L381) · [第 44 条 · 罚款区间](条文补录001.lean#L397) · [第 45 条 · 协同原则与两端核对](条文补录14802.lean#L11) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L78) · [47](施行日期.lean#L1) |
| [东莞市建筑垃圾管理条例](原文/东莞市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L99) · [第 3 条 · 义务](行为规范001.lean#L285) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 6 条 · 期限余量](数值规则.lean#L51) · [第 7 条 · 工作日数余量](条文补录001.lean#L410) · [第 8 条 · 条件义务](条文补录401.lean#L210) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 分项义务](条文补录301.lean#L116) · [第 14 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L136) · [第 16 条 · 义务](行为规范001.lean#L289) · [第 17 条 · 分项义务](条文补录301.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L293) · [第 19 条 · 督促职责核对](条文补录2801.lean#L91) · [第 20 条 · 登记备案要求](条文补录2401.lean#L89) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 22 条 · 义务](行为规范001.lean#L297) · [第 23 条 · 分项义务](条文补录301.lean#L176) · [第 24 条 · 禁止](行为规范001.lean#L301) · [第 25 条 · 义务](行为规范001.lean#L305) · [第 26 条 · 制定编制主体](条文补录2201.lean#L38) · [第 27 条 · 禁止](行为规范001.lean#L309) · [第 28 条 · 义务](行为规范001.lean#L313) · [第 29 条 · 义务](行为规范001.lean#L317) · [第 30 条 · 义务](行为规范001.lean#L321) · [第 31 条 · 清单义务适用](条文补录2001.lean#L41) · [第 32 条 · 任一情形](条文补录001.lean#L430) · [第 33 条 · 罚款区间](条文补录001.lean#L447) · [第 34 条 · 罚款区间](条文补录001.lean#L460) · [第 35 条 · 罚款区间](条文补录001.lean#L473) · [第 36 条 · 任一情形](条文补录001.lean#L489) · [第 37 条 · 任一情形](条文补录001.lean#L506) · [第 38 条 · 罚款区间](条文补录001.lean#L524) · [第 39 条 · 罚款区间](条文补录001.lean#L537) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 何时开始施行](条文补录14201.lean#L31) |
| [东莞市挥发性有机物污染防治条例](原文/东莞市挥发性有机物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L298) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L339) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 8 条 · 条件义务](条文补录401.lean#L223) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 11 条 · 标准规范核对](条文补录1401.lean#L65) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 13 条 · 义务](行为规范001.lean#L343) · [第 14 条 · 数量下限](条文补录101.lean#L133) · [第 15 条 · 数量下限](条文补录101.lean#L144) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 20 条 · 义务](行为规范001.lean#L347) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 规定要求核对](条文补录1401.lean#L78) · [第 25 条 · 主体许可行为](条文补录901.lean#L90) · [第 26 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 28 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 29 条 · 何时开始施行](条文补录001.lean#L803) |
| [东莞市物业管理条例](原文/东莞市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 分项义务](条文补录301.lean#L348) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 8 条 · 义务](行为规范001.lean#L431) · [第 9 条 · 义务](行为规范001.lean#L435) · [第 10 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L893) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 14 条 · 日数余量](条文补录001.lean#L909) · [第 15 条 · 任一情形](条文补录001.lean#L929) · [第 16 条 · 数量下限](条文补录101.lean#L157) · [第 17 条 · 分句条件义务](条文补录601.lean#L235) · [第 18 条 · 数量下限](条文补录101.lean#L170) · [第 19 条 · 条件许可行为](条文补录901.lean#L103) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 期限余量](数值规则.lean#L111) · [第 24 条 · 分项义务](条文补录301.lean#L369) · [第 25 条 · 日数余量](条文补录001.lean#L944) · [第 26 条 · 日数余量](条文补录001.lean#L970) · [第 27 条 · 禁止行为](条文补录001.lean#L986) · [第 28 条 · 协调职责核对](条文补录2801.lean#L156) · [第 29 条 · 任一情形](条文补录001.lean#L1006) · [第 30 条 · 日数余量](条文补录001.lean#L1026) · [第 31 条 · 数量上限](条文补录101.lean#L182) · [第 32 条 · 工作日数余量](条文补录001.lean#L1040) · [第 33 条 · 列举情形之一](条文补录301.lean#L395) · [第 34 条 · 日数余量](条文补录001.lean#L1054) · [第 35 条 · 主体许可行为](条文补录901.lean#L116) · [第 36 条 · 加强工作](条文补录1701.lean#L77) · [第 37 条 · 清单义务适用](条文补录2001.lean#L83) · [第 38 条 · 日数余量](条文补录001.lean#L1070) · [第 39 条 · 分句条件义务](条文补录601.lean#L248) · [第 40 条 · 日数余量](条文补录001.lean#L1083) · [第 41 条 · 分项义务](条文补录301.lean#L414) · [第 42 条 · 义务](行为规范001.lean#L439) · [第 43 条 · 日数余量](条文补录001.lean#L1099) · [第 44 条 · 及时办理](条文补录1201.lean#L156) · [第 45 条 · 日数余量](条文补录001.lean#L1122) · [第 46 条 · 义务](行为规范001.lean#L443) · [第 47 条 · 分项禁止](条文补录301.lean#L435) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 49 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 50 条 · 阶段义务](条文补录501.lean#L158) · [第 51 条 · 分句条件义务](条文补录601.lean#L261) · [第 52 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 53 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 54 条 · 普遍禁止](条文补录701.lean#L79) · [第 55 条 · 日数余量](条文补录001.lean#L1136) · [第 56 条 · 数量下限](条文补录101.lean#L195) · [第 57 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 58 条 · 罚款上限](条文补录101.lean#L208) · [第 59 条 · 同版引款前件](条文补录10201.lean#L30) · [第 60 条 · 任一情形](条文补录001.lean#L1152) · [第 61 条 · 任一情形](条文补录001.lean#L1168) · [第 62 条 · 罚款区间](条文补录001.lean#L1183) · [第 63 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 64 条 · 罚款区间](条文补录001.lean#L1199) · [第 65 条 · 罚款区间](条文补录001.lean#L1212) · [第 66 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 67 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 68 条 · 何时开始施行](条文补录001.lean#L1225) |
| [东莞市非物质文化遗产保护条例](原文/东莞市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 3 条 · 义务](行为规范001.lean#L590) · [第 4 条 · 分项义务](条文补录301.lean#L584) · [第 5 条 · 鼓励事项](条文补录1501.lean#L194) · [第 6 条 · 鼓励事项](条文补录1501.lean#L208) · [第 7 条 · 义务](行为规范001.lean#L594) · [第 8 条 · 条件义务](条文补录401.lean#L275) · [第 9 条 · 并列原则核对](条文补录1401.lean#L130) · [第 10 条 · 数量下限](条文补录101.lean#L236) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 12 条 · 登记备案要求](条文补录2401.lean#L115) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 16 条 · 可选行为及其限定核对](条文补录7601.lean#L220) · [第 17 条 · 分项义务](条文补录301.lean#L608) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 列举情形之一](条文补录301.lean#L627) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 21 条 · 并列行为核对](条文补录2301.lean#L82) · [第 22 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 23 条 · 周期办理](条文补录1201.lean#L247) · [第 24 条 · 制定编制主体](条文补录2201.lean#L77) · [第 25 条 · 并列四项任务](条文补录1101.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L598) · [第 27 条 · 义务](行为规范001.lean#L602) · [第 28 条 · 义务](行为规范001.lean#L606) · [第 29 条 · 鼓励事项](条文补录1501.lean#L222) · [第 30 条 · 义务](行为规范001.lean#L610) · [第 31 条 · 支持事项](条文补录1501.lean#L236) · [第 32 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 36 条 · 何时开始施行](条文补录001.lean#L1542) |
