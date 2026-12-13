import Std

/- 《日喀则市犬只管理条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市犬只管理条例»

/- 原文
第一条　为了加强犬只管理，规范养犬行为，维护市容环境和社会公共秩序，保障公民健康和人身安全，根据《中华人民共和国动物防疫法》等有关法律法规，结合实际，制定本条例。
-/

/- 立法目的。以原文所列目的识别立法目的事项。 -/
def dogPurpose (item : String) : Bool :=
  (["加强犬只管理", "规范养犬行为", "维护市容环境和社会公共秩序", "保障公民健康和人身安全"] : List String).contains item

theorem dogPurposeRule  : dogPurpose "加强犬只管理" = true := by
  simp [dogPurpose]

example : dogPurpose "保障公民健康和人身安全" = true := by decide
example : dogPurpose "与本条无关的事项" = false := by decide

/- 原文
第二条　本市行政区域内犬只的免疫、检疫、登记、饲养、经营、收容以及相关管理活动，适用本条例。
军用犬、警用犬、导盲犬以及动物园、科研机构等因特定工作需要饲养的犬只，按照国家相关规定执行。
-/

/- 一般适用范围。市域内法列犬只及相关管理活动适用；特定工作犬按国家规定。 -/
def ordinaryDogScope (inCity : Bool) (coveredActivity : Bool) (specialWorkDog : Bool) : Bool :=
  inCity && coveredActivity && !specialWorkDog

theorem ordinaryDogScopeRule (inCity : Bool) (activity : Bool) : ordinaryDogScope inCity activity true = false := by
  simp [ordinaryDogScope]

example : ordinaryDogScope true true false = true := by decide
example : ordinaryDogScope true true true = false := by decide

/- 原文
第六条　市、县（区）人民政府农业农村（畜牧兽医）部门负责犬类免疫检疫、疫病防治和疫情监测，发放犬类免疫证，监督管理集中饲养场所、无害化处理场所以及犬只诊疗机构。
市、县(区)人民政府市场监管、农业农村（畜牧兽医）部门负责涉及犬只经营单位的依法登记和监督管理，查处违法经营行为。
市、县(区)人民政府卫生健康部门负责，人用狂犬病疫苗注射、犬伤处置、狂犬病人抢救、包虫病人治疗、人类狂犬病和包虫病疫情监测以及卫生宣传教育工作。
市、县(区)人民政府城市管理部门负责查处犬只破坏公共场所市容环境卫生的行为，对流浪犬收容场所进行日常管理，协助公安机关抓捕流浪犬。
-/

/- 经营行政管理。市场监管与农业农村部门对经营单位办理依法登记、监督管理并查处违法经营。 -/
def dogBusinessOversight (isMarketOrAgriculture : Bool) (dogBusiness : Bool) : Bool :=
  isMarketOrAgriculture && dogBusiness

theorem dogBusinessOversightRule (business : Bool) : dogBusinessOversight false business = false := by
  simp [dogBusinessOversight]

example : dogBusinessOversight true true = true := by decide
example : dogBusinessOversight false true = false := by decide

/- 原文
第七条　村(居)民委员会应当协助相关部门做好养犬登记、犬只防疫，向有关部门举报、投诉违法养犬行为，将养犬管理纳入村（居）规民约，教育引导村（居）民依法文明养犬，及时调解养犬纠纷。
业主委员会、物业服务企业应当将养犬管理纳入物业管理制度，劝阻、举报业主、住户中出现的违法养犬行为，协助居民委员会做好养犬管理。
-/

/- 村居和物业协作。业委会、物业服务企业将养犬管理纳入物业制度，劝阻和举报违法养犬并协助居委会。 -/
def propertyDogDuties (included : Bool) (discourages : Bool) (reports : Bool) (assists : Bool) : Bool :=
  included && discourages && reports && assists

theorem propertyDogDutiesRule (a : Bool) (b : Bool) (c : Bool) : propertyDogDuties a b c false = false := by
  simp [propertyDogDuties]

example : propertyDogDuties true true true true = true := by decide
example : propertyDogDuties true true false true = false := by decide

/- 原文
第十六条　单位养犬应当符合下列条件:
（一）护卫工作需要；
（二）有犬笼、犬舍或者围墙等圈养设施以及养犬标志；
（三）有管护人员；
（四）有养犬管理制度；
（五）在禁止养犬区域之外；
（六）其他法定条件。
除免疫、检疫、诊疗等需要，犬只不得离开护卫场所。
-/

/- 单位养犬条件。护卫需要、圈养设施和标志、管理人员、制度、非禁养区和其他法定条件均须满足。 -/
def organizationMayKeepDog (guardNeed : Bool) (enclosure : Bool) (sign : Bool) (caretaker : Bool) (policy : Bool) (outsideBan : Bool) (otherConditions : Bool) : Bool :=
  guardNeed && enclosure && sign && caretaker && policy && outsideBan && otherConditions

theorem organizationMayKeepDogRule (a : Bool) (b : Bool) (c : Bool) (d : Bool) (e : Bool) (f : Bool) : organizationMayKeepDog a b c d e false f = false := by
  simp [organizationMayKeepDog]

example : organizationMayKeepDog true true true true true true true = true := by decide
example : organizationMayKeepDog true true true true true false true = false := by decide

/- 原文
第十七条　对犬类狂犬病实施强制免疫，对包虫病实施强制驱虫及其检疫。
市、县（区）人民政府农业农村（畜牧兽医）部门应当按照合理布局、方便免疫检疫的原则，设置犬只免疫检疫服务站点，也可以委托具有资质的第三方开展免疫检疫工作，并向社会公布。
免疫检疫服务站点或者认定的第三方应当在其场所的显著位置悬挂农业农村（畜牧兽医）部门认定的标识。
犬龄满三个月或者免疫间隔期满的犬只，养犬人应当及时将犬只送至免疫检疫服务站点或者认定的第三方进行免疫，并取得农业农村（畜牧兽医）部门统一印制的免疫、驱虫证明。
对检疫出的携带狂犬病、包虫病犬只，免疫检疫服务站点或者认定的第三方应当立即向所在地人民政府农业农村（畜牧兽医）部门报告，由农业农村（畜牧兽医）部门处理。
-/

/- 服务点公开标识。服务站点或认定的第三方应将主管部门认定的标识悬挂在场所显著位置。 -/
def serviceSignCompliance (recognizedSign prominentlyDisplayed : Bool) : Bool :=
  recognizedSign && prominentlyDisplayed

theorem recognizedServiceSignRequired (displayed : Bool) :
    serviceSignCompliance false displayed = false := by
  simp [serviceSignCompliance]

example : serviceSignCompliance true true = true := by decide
example : serviceSignCompliance true false = false := by decide

/- 原文
第十八条　养犬实行登记和年检制度。
养犬人应当向居住地公安机关申请养犬登记。
未经登记，任何单位和个人不得养犬。
-/

/- 登记和年检。养犬登记向居住地公安机关申请，并实行登记和年检。 -/
def dogRegistrationCompliance (registered : Bool) (passesAnnualCheck : Bool) (registeredAtResidencePolice : Bool) : Bool :=
  registered && passesAnnualCheck && registeredAtResidencePolice

theorem dogRegistrationComplianceRule (a : Bool) (b : Bool) : dogRegistrationCompliance false a b = false := by
  simp [dogRegistrationCompliance]

example : dogRegistrationCompliance true true true = true := by decide
example : dogRegistrationCompliance false true true = false := by decide

/- 原文
第十九条　申请养犬登记的,应当提供下列材料:
(一)养犬人身份证件;
(二)犬只免疫、驱虫证明;
(三)犬只的基本信息。
-/

/- 登记材料。申请时须提交身份证件、法定证明和犬只基本信息。 -/
def dogRegistrationComplete (identity : Bool) (certificates : Bool) (dogInfo : Bool) : Bool :=
  identity && certificates && dogInfo

theorem dogRegistrationCompleteRule (id : Bool) (certificates : Bool) : dogRegistrationComplete id certificates false = false := by
  simp [dogRegistrationComplete]

example : dogRegistrationComplete true true true = true := by decide
example : dogRegistrationComplete true false true = false := by decide

/- 原文
第二十三条　养犬应当遵守有关法律法规，尊重社会公德，不得损坏公共设施，不得扰乱公共秩序和破坏环境卫生，不得妨害他人正常生活，不得驱使或者放任犬只恐吓、伤害他人，做到依法、文明、科学养犬，并遵守下列规定：
（一）犬只佩戴标识牌，损毁、丢失犬只标识牌的，及时补办；
（二）因犬吠等影响他人正常生活的，应当采取有效措施予以处理；
（三）不得虐待、遗弃犬只；
（四）犬只死亡的,将犬尸及时送至无害化处理场所，不得自行掩埋或者丢弃。
-/

/- 文明养犬。选取标牌、扰民处理与不得虐待遗弃三项义务。 -/
def civilDogKeeping (tagOrPromptReplacement : Bool) (noUnresolvedDisturbance : Bool) (abuse : Bool) (abandonment : Bool) : Bool :=
  tagOrPromptReplacement && noUnresolvedDisturbance && !abuse && !abandonment

theorem civilDogKeepingRule (a : Bool) (b : Bool) (c : Bool) : civilDogKeeping a b c true = false := by
  simp [civilDogKeeping]

example : civilDogKeeping true true false false = true := by decide
example : civilDogKeeping true true false true = false := by decide

/- 原文
第二十八条　养殖、销售犬只的单位或者个人,应当具备下列条件:
（一）依法登记注册并取得营业执照;
（二）具备冲洗、消毒和污水、污物无害化处理等设施；
（三）销售的犬只经检疫、免疫;
（四）法律法规规定的其他条件。
-/

/- 经营主体登记。养殖、销售犬只的单位和个人均须依法登记注册并取得营业执照。 -/
def registeredDogVendor (registered : Bool) (license : Bool) : Bool :=
  registered && license

theorem registeredDogVendorRule (registered : Bool) : registeredDogVendor registered false = false := by
  simp [registeredDogVendor]

example : registeredDogVendor true true = true := by decide
example : registeredDogVendor true false = false := by decide

/- 原文
第二十九条　开办犬只医疗机构的，应当具备下列条件:
（一）依法登记注册并取得营业执照和动物诊疗许可证;
（二）从业人员具有兽医执业资格证书;
（三）相应的场所和设施;
（四）健全的兽医卫生管理、疫情报告制度；
（五）法律法规规定的其他条件。
-/

/- 机构设立资质。开办犬只医疗机构应具备登记、营业执照、动物诊疗许可证及执业人员资格。 -/
def dogClinicCredentials (registered : Bool) (businessLicense : Bool) (clinicLicense : Bool) (staffQualified : Bool) : Bool :=
  registered && businessLicense && clinicLicense && staffQualified

theorem dogClinicCredentialsRule (a : Bool) (b : Bool) (c : Bool) : dogClinicCredentials a b false c = false := by
  simp [dogClinicCredentials]

example : dogClinicCredentials true true true true = true := by decide
example : dogClinicCredentials true true false true = false := by decide

/- 原文
第三十条　从事经营性犬只寄养、美容、护理等活动的，应当具备下列条件:
（一）有兽医专业技术人员；
（二）有相应的消毒废物处理或者暂存设施设备；
（三）有与其服务规模相适应的隔离饲养器具和犬只活动空间；
（四）有完善的犬只防疫管理制度。
经营者应当采取有效措施，防止犬只扰民，影响环境卫生。
-/

/- 经营服务防扰民义务。经营者应有效防止犬只扰民和影响环境卫生。 -/
def dogServicePublicDuties (preventsNuisance : Bool) (protectsSanitation : Bool) : Bool :=
  preventsNuisance && protectsSanitation

theorem dogServicePublicDutiesRule (preventsNuisance : Bool) : dogServicePublicDuties preventsNuisance false = false := by
  simp [dogServicePublicDuties]

example : dogServicePublicDuties true true = true := by decide
example : dogServicePublicDuties true false = false := by decide

/- 原文
第三十一条　参加展览、演出的犬只, 应当取得农业农村(畜牧兽医)部门出具的检疫证明。
举办犬只展览、演出活动的，组织者应当在活动开始前的七个工作日内向活动所在地的农业农村(畜牧兽医)部门备案，并由农业农村(畜牧兽医)部门向同级城市管理部门通报。
-/

/- 展演备案。活动开始前七个工作日内向所在地农业农村部门备案。 -/
def dogShowFiling (workdaysBefore : Nat) (localAgricultureOffice : Bool) : Bool :=
  decide (1 ≤ workdaysBefore ∧ workdaysBefore ≤ 7) && localAgricultureOffice

theorem dogShowFilingRule (office : Bool) : dogShowFiling 0 office = false := by
  simp [dogShowFiling]

example : dogShowFiling 7 true = true := by decide
example : dogShowFiling 8 true = false := by decide

/- 原文
第三十四条　犬只收容中心的职责:
（一）对犬只进行登记建档；
（二）实施犬只节育、公母分栏；
（三）定时定量喂养；
（四）定期清扫、消毒场地；
（五）定期检疫免疫，对携带包虫病、狂犬病等疫病的,进行隔离治疗;
（六）对治疗无效或者自然死亡的，建立死亡档案，进行无害化处理；
（七）其他职责。
-/

/- 收容中心建档。犬只收容中心须对收容犬只登记建档。 -/
def dogShelterRecordDuty (isShelterCenter : Bool) (hasAdmittedDog : Bool) : Bool :=
  isShelterCenter && hasAdmittedDog

theorem dogShelterRecordDutyRule (admission : Bool) : dogShelterRecordDuty false admission = false := by
  simp [dogShelterRecordDuty]

example : dogShelterRecordDuty true true = true := by decide
example : dogShelterRecordDuty true false = false := by decide

/- 原文
第三十六条　专业捕犬队捕捉流浪犬时，公安机关应当到场监督，对捕捉数量、收容等信息进行登记。
-/

/- 现场监督登记。专业队捕捉流浪犬时，公安机关到场监督并登记捕捉数量、收容等信息。 -/
def strayCaptureOversight (policePresent : Bool) (recordsCount : Bool) (recordsAdmission : Bool) : Bool :=
  policePresent && recordsCount && recordsAdmission

theorem strayCaptureOversightRule (a : Bool) (b : Bool) : strayCaptureOversight false a b = false := by
  simp [strayCaptureOversight]

example : strayCaptureOversight true true true = true := by decide
example : strayCaptureOversight true false true = false := by decide

/- 原文
第三十七条　任何单位和个人发现流浪犬，应当向公安机关或者城市管理部门报告。
-/

/- 发现流浪犬报告。单位和个人发现流浪犬，应向公安机关或城市管理部门报告。 -/
def strayDogReport (foundStray : Bool) (reportedPolice : Bool) (reportedCityManagement : Bool) : Bool :=
  !foundStray || reportedPolice || reportedCityManagement

theorem strayDogReportRule (found : Bool) : strayDogReport found true false = true := by
  simp [strayDogReport]

example : strayDogReport true false true = true := by decide
example : strayDogReport true false false = false := by decide

/- 原文
第四十九条　本条例下列用语含义：
大型犬是指体高（身高）达到60厘米（站立时从地面到肩部最高点的距离）且体长达到100厘米（自两耳连线中点沿背线到尾根处的距离）的犬只。
烈性犬包括藏獒、纽波利顿犬、法国波尔多犬、阿根廷杜高犬、马士提夫犬、拳狮犬、杜宾犬、卡斯罗犬、高加索犬、纽芬兰犬、可蒙多犬、罗威纳犬、灵缇犬、德国牧羊犬、阿富汗猎犬、苏俄牧羊犬、沙皮犬、猎鹿犬、威玛猎犬、波音达猎犬、弗兰德牧羊犬、俄罗斯黑梗、比利时牧羊犬、比利时猎犬、牛头梗、美国斯塔福郡梗、比特犬、英国斗牛犬、土佐犬、秋田犬、日本狼青犬、加纳利犬、马犬、巴西非勒犬、中亚犬、大丹犬、阿拉斯加犬、雪达犬、蒙古细犬、法国狼犬、大白熊犬、川东猎犬、中国细狗、昆明犬、中华田园犬（土狗）及上述血统的杂交犬。
-/

/- 大型犬定义。体高达到60厘米且体长达到100厘米。 -/
def largeDog (heightCm : Nat) (lengthCm : Nat) : Bool :=
  decide (60 ≤ heightCm ∧ 100 ≤ lengthCm)

theorem largeDogRule (width : Nat) : largeDog 59 width = false := by
  simp [largeDog]

example : largeDog 60 100 = true := by decide
example : largeDog 60 99 = false := by decide

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市犬只管理条例»
