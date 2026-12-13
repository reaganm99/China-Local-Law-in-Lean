import Std

/- 《梧州市养犬管理条例》
梧州市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市养犬管理条例»

/- 原文
第二条　本市行政区域内养犬行为以及相关管理活动，适用本条例。
军用、警用、检疫、搜救、导盲犬只，教学科研机构、动物园、专业表演团体等饲养特定用途犬只的管理，不适用本条例。
-/

/- 适用范围。市域内的养犬及管理活动适用条例，特定用途犬只除外。 -/
def dogRulesApply (withinCity dogActivity specialPurposeExemption : Bool) : Bool :=
  withinCity && dogActivity && !specialPurposeExemption
theorem ordinaryLocalActivityCovered : dogRulesApply true true false = true := by decide
example : dogRulesApply true true true = false := by decide
example : dogRulesApply false true false = false := by decide

/- 原文
第六条　公安机关是养犬管理工作的行政主管部门，负责组织实施本条例，承担重点管理区养犬登记、犬只收容、建立养犬信息管理系统、管理犬只收容场所，做好禁止养犬区和重点管理区的狂犬、流浪犬控制和处置，查处违法违规养犬行为等工作。
农业农村主管部门负责犬只免疫、检疫、疫情监测，犬只经营市场、收容场所的防疫条件审查，犬只尸体无害化处理的监督管理等工作。
城市管理监督部门负责查处养犬影响市容环境卫生和违法占道行为等工作，配合查处违法携犬出户、无证养犬等行为。
市场监督管理部门负责从事犬只经营活动的市场主体进行登记和监督管理等工作。
卫生健康主管部门负责预防狂犬病的健康教育、人患狂犬病疫情监测、人用狂犬病疫苗注射、犬伤处置和狂犬病人救治等工作。
住房城乡建设主管部门负责监督物业服务企业、住宅小区管理单位做好本管理区域内养犬管理工作。
发展和改革、教育、财政、自然资源、生态环境、文化广电和旅游等有关行政主管部门在职责范围内协助做好养犬管理工作。
-/

/- 登记及市容职责。公安机关负责重点管理区养犬登记，城管负责市容环境卫生和违法占道查处。 -/
inductive DogAdministrationTask where
  | keyZoneRegistration | streetOccupation | citySanitation
inductive DogAdministrationAgency where
  | publicSecurity | cityManagement
  deriving DecidableEq
def dogAdministrationAgency : DogAdministrationTask → DogAdministrationAgency
  | .keyZoneRegistration => .publicSecurity
  | .streetOccupation | .citySanitation => .cityManagement
theorem registrationAndStreetsAssigned :
    dogAdministrationAgency .keyZoneRegistration = .publicSecurity ∧
    dogAdministrationAgency .streetOccupation = .cityManagement := by decide
example : dogAdministrationAgency .citySanitation = .cityManagement := by decide
example : dogAdministrationAgency .keyZoneRegistration ≠ .cityManagement := by decide

/- 原文
第十七条　养犬人申请办理养犬登记，应当向公安机关提交下列材料：
（一）养犬人身份证明；
（二）养犬场所证明；
（三）犬只免疫证明；
（四）犬只近期照片。
-/

/- 登记材料。向公安机关提交身份、场所、免疫证明和近期照片。 -/
def dogRegistrationSubmission (toPolice identity premises immunizationProof recentPhoto : Bool) : Bool :=
  toPolice && identity && premises && immunizationProof && recentPhoto
theorem completeRegistrationSubmission : dogRegistrationSubmission true true true true true = true := by decide
example : dogRegistrationSubmission true true true true false = false := by decide
example : dogRegistrationSubmission false true true true true = false := by decide

/- 原文
第二十二条　养犬人应当遵守下列养犬规定：
（一）禁止养犬区内，不得饲养、繁殖、经营任何犬只；
（二）重点管理区内，个人饲养的犬只应当在居住场所内饲养，单位饲养的犬只应当圈养或者拴养，不得放任犬只自行出户；
（三）一般管理区内，饲养危险犬只应当圈养或者拴养；
（四）不得占用楼道、楼顶、地下车库等公共区域饲养犬只；
（五）不得干扰他人正常生活，犬只吠叫时应当即时有效制止;
（六）不得放任犬只恐吓他人或者驱使犬只伤害他人；
（七）不得虐待、遗弃犬只。
-/

/- 分区饲养限制。禁养区不准饲养，重点区个人在居所内饲养、单位圈养或拴养，一般区危险犬圈养或拴养。 -/
inductive DogZone where
  | prohibited | key | general
def dogKeepingInZone (zone : DogZone) (personal dwelling dangerous penned leashed : Bool) : Bool :=
  match zone with
  | .prohibited => false
  | .key => if personal then dwelling else penned || leashed
  | .general => !dangerous || penned || leashed
theorem keyZoneUnitAlternatives :
    dogKeepingInZone .key false false false true false = true ∧
    dogKeepingInZone .key false false false false true = true := by decide
example : dogKeepingInZone .general true true true false false = false := by decide
example : dogKeepingInZone .prohibited true true false true true = false := by decide

/- 原文
第二十五条　下列场所或者区域禁止携犬进入，场所或者区域的所有者、管理者应当设置明显标识：
（一）禁止养犬区；
（二）影剧院、博物馆、图书馆、美术馆、文化馆、科技馆、体育馆、档案馆、展览馆等公共场所；
（三）除出租汽车外的公共交通工具；
（四）商场、超市、公园、广场中明确禁止携带犬只进入的区域。
前款规定以外的场所或者区域的所有者、管理者可以设置明显标识，禁止携犬进入。
-/

/- 携犬禁入与标识。法定禁入场所必须设明显标识，其他场所由所有者或管理者设明显标识后禁入。 -/
def statutoryDogEntryBan (prohibitedZone culturalVenue transit taxi designatedArea : Bool) : Bool :=
  prohibitedZone || culturalVenue || (transit && !taxi) || designatedArea
def dogEntryBanned (statutory ownerOrManagerMarkedBan : Bool) : Bool :=
  statutory || ownerOrManagerMarkedBan
theorem taxiExcludedFromTransitBan : statutoryDogEntryBan false false true true false = false := by decide
example : statutoryDogEntryBan false false true false false = true := by decide
example : dogEntryBanned false true = true := by decide

/- 原文
第三十一条　市、县（市、区）人民政府应当通过组织建设、购买服务或者其他方式，设立犬只收容场所，收容处理流浪犬、遗弃犬、弃养犬。
鼓励和支持有条件的单位和个人依法参与犬只收容救助活动，设立犬只收容场所。
犬只收容场所应当符合法律、法规规定的动物防疫条件，制定工作规范，建立犬只收容档案，配备犬只免疫、检疫、医疗、尸体无害化处理等设施。
-/

/- 设立收容场所。市及县级政府可以经组织建设、购买服务或其他方式设立场所收容指定犬只。 -/
def dogShelterEstablished (cityOrCountyGovernment built purchased otherMethod : Bool) : Bool :=
  cityOrCountyGovernment && (built || purchased || otherMethod)
theorem shelterEstablishmentMethods :
    dogShelterEstablished true true false false = true ∧
    dogShelterEstablished true false true false = true := by decide
example : dogShelterEstablished true false false true = true := by decide
example : dogShelterEstablished true false false false = false := by decide

/- 原文
第三十二条　单位和个人发现流浪犬的，重点管理区内可以报告公安机关进行处理，一般管理区内可以报告乡镇人民政府、街道办事处进行处理，也可以将其送至犬只收容场所。
养犬人放弃饲养或者无法自行处置的犬只，应当送至犬只收容场所。
收容场所接收犬只，应当出具接收证明。
-/

/- 报告与收容。发现流浪犬可直接送交收容场所，或按管理区向指定机关报告。 -/
inductive StrayDogReferral where
  | police | townshipOrSubdistrict | shelter
def strayDogReferralAllowed (zone : DogZone) (referral : StrayDogReferral) : Bool :=
  match zone, referral with
  | .key, .police | .general, .townshipOrSubdistrict | _, .shelter => true
  | _, _ => false
theorem reportingDependsOnZone :
    strayDogReferralAllowed .key .police = true ∧
    strayDogReferralAllowed .general .townshipOrSubdistrict = true := by decide
example : strayDogReferralAllowed .general .police = false := by decide
example : strayDogReferralAllowed .key .shelter = true := by decide

/- 原文
第三十三条　犬只收容场所处置收容的犬只，应当按照下列规定处置：
（一）对收容救助的流浪犬，查询到养犬人的，应当通知养犬人携带有效证件在五个工作日内认领；逾期不认领的，按照放弃饲养犬只处理。
（二）无养犬登记或者无法联系到养犬人的，应当在养犬信息管理系统等网络平台发布犬只招领公告，告知五个工作日内认领；逾期无人认领的，按照流浪犬处理。
-/

/- 认领期限及逾期处置。可联系养犬人的通知认领，其余公告认领，期限均为五个工作日。 -/
inductive UnclaimedDogDisposition where
  | claimPeriod | abandoned | stray
  deriving DecidableEq
def unclaimedDogDisposition (registered contactable : Bool) (elapsedWorkingDays : Nat) :
    UnclaimedDogDisposition :=
  if elapsedWorkingDays ≤ 5 then .claimPeriod
  else if registered && contactable then .abandoned else .stray
theorem lateClaimDisposition :
    unclaimedDogDisposition true true 6 = .abandoned ∧
    unclaimedDogDisposition true false 6 = .stray := by decide
example : unclaimedDogDisposition true true 5 = .claimPeriod := by decide
example : unclaimedDogDisposition false true 6 ≠ .abandoned := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市养犬管理条例»


/- 《梧州市养犬管理条例》
梧州市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市养犬管理条例».Extra27

/- 原文
第二十七条　对疑似患有狂犬病症状的犬只，养犬人、动物诊疗机构或者犬只收容场所应当采取隔离等控制措施，并立即向农业农村主管部门报告，农业农村主管部门应当按照规定立即进行处置，指导监督对确认患有狂犬病的犬只依法采取捕杀、无害化处理等措施。
犬只因病死亡或者死因不明的，养犬人、动物诊疗机构或者犬只收容场所应当按照动物防疫相关规定做好无害化处理。
-/

/- 第一款的报告义务。在第一款所列疑似情形已由外部认定时，核对养犬人、动物诊疗机构或犬只收容场所向农业农村主管部门立即报告的义务。仅涉及报告，其他处置及第二款另核。 -/
inductive LocalReporter where
  | dogKeeper | animalClinic | dogShelter | other
  deriving DecidableEq

def immediateReportRequired (suspected : Bool) (who : LocalReporter) : Bool :=
  suspected && decide (who ∈ [LocalReporter.dogKeeper, .animalClinic, .dogShelter])

def reportingBranchMet (suspected : Bool) (who : LocalReporter)
    (toAgricultureDept immediate : Bool) : Bool :=
  immediateReportRequired suspected who && toAgricultureDept && immediate

theorem reportRequiresSpecifiedRecipient (who : LocalReporter) (immediate : Bool) :
    reportingBranchMet true who false immediate = false := by simp [reportingBranchMet]
example : reportingBranchMet true .dogShelter true true = true := by decide
example : reportingBranchMet true .dogKeeper true false = false := by decide
example : immediateReportRequired false .animalClinic = false := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市养犬管理条例».Extra27
