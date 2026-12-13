import Std

/- 《西宁市养犬管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2019-12-20，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市养犬管理条例»

/- 原文
第一条　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据《中华人民共和国治安管理处罚法》《中华人民共和国动物防疫法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 养犬管理的公共秩序和市容环境卫生目的。养犬管理的公共秩序和市容环境卫生目的以原文明示的两项条件合取判定。 -/
def dogKeepingPublicAims (publicOrder urbanSanitation : Bool) : Bool :=
  publicOrder && urbanSanitation

theorem dogKeepingPublicAimsCharacterization (publicOrder urbanSanitation : Bool) :
    dogKeepingPublicAims publicOrder urbanSanitation = true ↔ publicOrder = true ∧ urbanSanitation = true := by
  cases publicOrder <;> cases urbanSanitation <;> decide

example : dogKeepingPublicAims true true = true := by decide
example : dogKeepingPublicAims true false = false := by decide

/- 原文
第八条　任何单位和个人对于违法养犬行为，有权进行监督，可以通过12345、110电话和在线政务服务平台进行举报或者投诉，相关部门接到举报或者投诉后应当及时登记并处理，并将处理情况告知举报人、投诉人，接到举报的部门应当对举报人的相关信息予以保密。
2.  管理与监督
-/

/- 有关部门收到违法养犬举报或投诉后的登记处理与告知。有关部门收到违法养犬举报或投诉后的登记处理与告知以原文明示的两项条件合取判定。 -/
def reportHandlingComplete (registeredAndHandledPromptly notifiedSubmitter : Bool) : Bool :=
  registeredAndHandledPromptly && notifiedSubmitter

theorem reportHandlingCompleteCharacterization (registeredAndHandledPromptly notifiedSubmitter : Bool) :
    reportHandlingComplete registeredAndHandledPromptly notifiedSubmitter = true ↔ registeredAndHandledPromptly = true ∧ notifiedSubmitter = true := by
  cases registeredAndHandledPromptly <;> cases notifiedSubmitter <;> decide

example : reportHandlingComplete true true = true := by decide
example : reportHandlingComplete true false = false := by decide

/- 原文
第十二条　卫生健康主管部门应当履行下列职责：
（一）负责狂犬病等疾病的预防知识宣传；
（二）监测人患狂犬病等疫情；
（三）做好狂犬病病毒暴露者的预防接种及诊治工作；
（四）法律、法规规定的其他职责。
-/

/- 第（一）项及第（四）项的行政职责：预防知识宣传与其他法定职责。第（一）项及第（四）项的行政职责：预防知识宣传与其他法定职责以原文明示的两项条件合取判定。 -/
def healthAuthorityAdministrativeDuties (preventionEducationProvided otherStatutoryDutiesFulfilled : Bool) : Bool :=
  preventionEducationProvided && otherStatutoryDutiesFulfilled

theorem healthAuthorityAdministrativeDutiesCharacterization (preventionEducationProvided otherStatutoryDutiesFulfilled : Bool) :
    healthAuthorityAdministrativeDuties preventionEducationProvided otherStatutoryDutiesFulfilled = true ↔ preventionEducationProvided = true ∧ otherStatutoryDutiesFulfilled = true := by
  cases preventionEducationProvided <;> cases otherStatutoryDutiesFulfilled <;> decide

example : healthAuthorityAdministrativeDuties true true = true := by decide
example : healthAuthorityAdministrativeDuties true false = false := by decide

/- 原文
第十六条　犬只出生满三个月或者狂犬病免疫有效期届满前，养犬人应当将犬只送农业农村主管部门设置或者委托的犬只免疫点、动物诊疗机构进行狂犬病疫苗免疫接种，取得犬只免疫证明。
-/

/- 免疫证明所涉行政凭据：指定或受托机构与取得免疫证明。免疫证明所涉行政凭据：指定或受托机构与取得免疫证明以原文明示的两项条件合取判定。 -/
def dogCertificateDocumented (officialOrEntrustedLocation certificateObtained : Bool) : Bool :=
  officialOrEntrustedLocation && certificateObtained

theorem dogCertificateDocumentedCharacterization (officialOrEntrustedLocation certificateObtained : Bool) :
    dogCertificateDocumented officialOrEntrustedLocation certificateObtained = true ↔ officialOrEntrustedLocation = true ∧ certificateObtained = true := by
  cases officialOrEntrustedLocation <;> cases certificateObtained <;> decide

example : dogCertificateDocumented true true = true := by decide
example : dogCertificateDocumented true false = false := by decide

/- 原文
第二十条　公安机关在收到养犬登记申办材料后，当场作出决定，对符合条件的，予以登记，核发犬牌、犬证;不符合条件的，不予登记，并说明理由。
推行电子芯片与二维码犬牌管理。
-/

/- 公安机关符合条件时的登记发证与现场决定。公安机关符合条件时的登记发证与现场决定以原文明示的两项条件合取判定。 -/
def eligibleRegistrationCompleted (decisionOnReceipt registeredAndBothDocumentsIssued : Bool) : Bool :=
  decisionOnReceipt && registeredAndBothDocumentsIssued

theorem eligibleRegistrationCompletedCharacterization (decisionOnReceipt registeredAndBothDocumentsIssued : Bool) :
    eligibleRegistrationCompleted decisionOnReceipt registeredAndBothDocumentsIssued = true ↔ decisionOnReceipt = true ∧ registeredAndBothDocumentsIssued = true := by
  cases decisionOnReceipt <;> cases registeredAndBothDocumentsIssued <;> decide

example : eligibleRegistrationCompleted true true = true := by decide
example : eligibleRegistrationCompleted true false = false := by decide

/- 原文
第二十四条　除盲人携带导盲犬和肢体重残人携带扶助犬外，下列单位和场所禁止携带犬只进入：
（一）机关、公共服务场所、医疗机构、学校、幼儿园、少年儿童活动场所；
（二）商场、超市、餐饮场所、候车（机）室等人员密集区域；
（三）封闭式旅游景区、公园、广场、公共水域等区域；
（四）影剧院、博物馆、图书馆、展览馆、体育场（馆）、歌舞厅、游乐场等公共文化娱乐场所；
（五）文物保护单位、宗教活动场所；
（六）公共交通工具。
养犬人将犬只装入犬袋（笼），并征得驾驶员同意搭乘出租汽车的，不受前款第六项规定的限制。前款规定以外的单位和场所经营者或者管理者可以根据需要决定是否禁止携带犬只进入其管理场所。
禁止犬只进入的单位和场所，其经营者或者管理者应当在入口处设置明显的禁入标识，并对养犬人携带犬只进入的行为履行劝阻责任，对不听劝阻拒不离开的，向公安机关举报。
-/

/- 出租汽车例外必须同时装袋或入笼及征得驾驶员同意。出租汽车例外必须同时装袋或入笼及征得驾驶员同意以原文明示的两项条件合取判定。 -/
def taxiCarriageException (baggedOrCaged driverConsents : Bool) : Bool :=
  baggedOrCaged && driverConsents

theorem taxiCarriageExceptionCharacterization (baggedOrCaged driverConsents : Bool) :
    taxiCarriageException baggedOrCaged driverConsents = true ↔ baggedOrCaged = true ∧ driverConsents = true := by
  cases baggedOrCaged <;> cases driverConsents <;> decide

example : taxiCarriageException true true = true := by decide
example : taxiCarriageException true false = false := by decide

/- 原文
第二十五条　市、县（区）人民政府在举办重大活动期间，可以临时划定禁止携带犬只进入的区域。
-/

/- 市县区人民政府重大活动期间临时划定禁入区域的权限条件。市县区人民政府重大活动期间临时划定禁入区域的权限条件以原文明示的两项条件合取判定。 -/
def temporaryDogExclusionAuthorized (cityCountyOrDistrictGovernment duringMajorEvent : Bool) : Bool :=
  cityCountyOrDistrictGovernment && duringMajorEvent

theorem temporaryDogExclusionAuthorizedCharacterization (cityCountyOrDistrictGovernment duringMajorEvent : Bool) :
    temporaryDogExclusionAuthorized cityCountyOrDistrictGovernment duringMajorEvent = true ↔ cityCountyOrDistrictGovernment = true ∧ duringMajorEvent = true := by
  cases cityCountyOrDistrictGovernment <;> cases duringMajorEvent <;> decide

example : temporaryDogExclusionAuthorized true true = true := by decide
example : temporaryDogExclusionAuthorized true false = false := by decide

/- 原文
第二十九条　从事犬只饲养、经营、运输、诊疗等活动的单位和个人发现犬只染疫或者疑似染疫的，应当立即向当地农业农村主管部门和公安机关报告，不得转移、出售和屠宰犬只。
-/

/- 向主管部门和公安机关同时报告的行政流转。向主管部门和公安机关同时报告的行政流转以原文明示的两项条件合取判定。 -/
def dogIncidentReportDelivered (reportedToAgricultureAuthority reportedToPolice : Bool) : Bool :=
  reportedToAgricultureAuthority && reportedToPolice

theorem dogIncidentReportDeliveredCharacterization (reportedToAgricultureAuthority reportedToPolice : Bool) :
    dogIncidentReportDelivered reportedToAgricultureAuthority reportedToPolice = true ↔ reportedToAgricultureAuthority = true ∧ reportedToPolice = true := by
  cases reportedToAgricultureAuthority <;> cases reportedToPolice <;> decide

example : dogIncidentReportDelivered true true = true := by decide
example : dogIncidentReportDelivered true false = false := by decide

/- 原文
第三十条　市、县人民政府应当统筹规划动物和动物产品无害化处理场所。
犬只在饲养、收容过程中死亡的，养犬人、犬只收容场所应当按照动物防疫相关规定，将犬尸送至无害化处理场所进行处理，不得自行掩埋或者抛弃。
-/

/- 市县政府统筹规划的场所覆盖动物和动物产品。市县政府统筹规划的场所覆盖动物和动物产品以原文明示的两项条件合取判定。 -/
def disposalPlanningCoverage (coversAnimals coversAnimalProducts : Bool) : Bool :=
  coversAnimals && coversAnimalProducts

theorem disposalPlanningCoverageCharacterization (coversAnimals coversAnimalProducts : Bool) :
    disposalPlanningCoverage coversAnimals coversAnimalProducts = true ↔ coversAnimals = true ∧ coversAnimalProducts = true := by
  cases coversAnimals <;> cases coversAnimalProducts <;> decide

example : disposalPlanningCoverage true true = true := by decide
example : disposalPlanningCoverage true false = false := by decide

/- 原文
第三十一条　市、县（区）人民政府应当设立犬只收容所，支持和鼓励社会组织和个人依法设立犬只收容所，犬只收容所应当符合动物防疫的条件。
犬只收容所收容下列犬只：
（一）走失犬只；
（二）无主犬只；
（三）养犬人送交的犬只；
（四）没收的犬只。
犬只收容所可以进行犬只的收留、领养工作，不得开展犬只经营活动。
农业农村主管部门应当对收容的犬只进行疫苗接种、疫病防治和检疫。
-/

/- 市县区政府设立收容所与支持社会主体依法设立。市县区政府设立收容所与支持社会主体依法设立以原文明示的两项条件合取判定。 -/
def shelterAdministrationComplete (governmentSheltersEstablished lawfulCommunityEstablishmentSupported : Bool) : Bool :=
  governmentSheltersEstablished && lawfulCommunityEstablishmentSupported

theorem shelterAdministrationCompleteCharacterization (governmentSheltersEstablished lawfulCommunityEstablishmentSupported : Bool) :
    shelterAdministrationComplete governmentSheltersEstablished lawfulCommunityEstablishmentSupported = true ↔ governmentSheltersEstablished = true ∧ lawfulCommunityEstablishmentSupported = true := by
  cases governmentSheltersEstablished <;> cases lawfulCommunityEstablishmentSupported <;> decide

example : shelterAdministrationComplete true true = true := by decide
example : shelterAdministrationComplete true false = false := by decide

/- 原文
第三十六条　违反本条例规定，养犬人未经登记擅自养犬的，由公安机关责令限期改正;逾期不改正的，没收犬只，处以每只一千元罚款。
-/

/- 未经登记养犬逾期不改正的按只罚款。未经登记养犬逾期不改正的按只罚款按原文规定的数值、条件或责任类型判定。 -/
def unregisteredDogFine (overdue : Bool) (count : Nat) : Nat :=
  if overdue then count * 1000 else 0

theorem unregisteredDogFineRule (count : Nat) : unregisteredDogFine true count = count * 1000 := by
  rfl

example : unregisteredDogFine true 3 = 3000 := by decide
example : unregisteredDogFine false 3 = 0 := by decide

/- 原文
第三十七条　违反本条例规定，个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收超养犬只，每超养一只并处以一千元罚款。
-/

/- 个人逾期不改正超养时仅按超养犬只计罚。个人逾期不改正超养时仅按超养犬只计罚按原文规定的数值、条件或责任类型判定。 -/
def excessDogFine (overdue : Bool) (kept limit : Nat) : Nat :=
  if overdue then (kept - limit) * 1000 else 0

theorem excessDogFineRule (kept limit : Nat) : excessDogFine true kept limit = (kept - limit) * 1000 := by
  rfl

example : excessDogFine true 3 1 = 2000 := by decide
example : excessDogFine true 1 3 = 0 := by decide

/- 原文
第三十八条　违反本条例规定，个人饲养烈性犬只、大型犬只的，由公安机关处以每只一千元罚款，责令限期改正；逾期不改正的，没收犬只。
违反本条例规定，个人携带烈性犬只、大型犬只进入城市市区和县人民政府所在城镇内的，由公安机关处以每只一千元罚款，责令改正；拒不改正的，没收犬只。
-/

/- 第（一）款对违法饲养烈性犬或大型犬责令限期改正后逾期没收。第（一）款对违法饲养烈性犬或大型犬责令限期改正后逾期没收以原文明示的两项条件合取判定。 -/
def prohibitedKeepingConfiscation (prohibitedKeeping correctionDeadlineMissed : Bool) : Bool :=
  prohibitedKeeping && correctionDeadlineMissed

theorem prohibitedKeepingConfiscationCharacterization (prohibitedKeeping correctionDeadlineMissed : Bool) :
    prohibitedKeepingConfiscation prohibitedKeeping correctionDeadlineMissed = true ↔ prohibitedKeeping = true ∧ correctionDeadlineMissed = true := by
  cases prohibitedKeeping <;> cases correctionDeadlineMissed <;> decide

example : prohibitedKeepingConfiscation true true = true := by decide
example : prohibitedKeepingConfiscation true false = false := by decide

/- 原文
第三十九条　违反本条例规定，养犬人未按期办理延续登记、补证、注销手续的，由公安机关责令限期办理;逾期未办理的，由公安机关没收犬只，并处以二百元罚款。
-/

/- 经责令限期办理延续登记、补证或注销手续而逾期的罚款。经责令限期办理延续登记、补证或注销手续而逾期的罚款按原文规定的数值、条件或责任类型判定。 -/
def lateDogProcedureFine (requiredProcedureOutstanding deadlineMissed : Bool) : Nat :=
  if requiredProcedureOutstanding && deadlineMissed then 200 else 0

theorem lateDogProcedureFineRule : lateDogProcedureFine true true = 200 := by
  rfl

example : lateDogProcedureFine true true = 200 := by decide
example : lateDogProcedureFine true false = 0 := by decide

/- 原文
第四十条　违反本条例规定，养犬人虐待犬只的，由公安机关责令改正；拒不改正的，处以五百元以上二千元以下罚款，没收犬只；造成严重社会影响的，对养犬人终生不予办理养犬登记。
违反本条例规定，遗弃犬只的，由公安机关责令养犬人领回犬只或者将犬只送到犬只收容所;拒不领回犬只或者拒不将犬只送到犬只收容所的，处以五百元以上二千元以下罚款，对养犬人终生不予办理养犬登记。
-/

/- 第（二）款遗弃犬只后拒不完成责令事项的终生登记限制。第（二）款遗弃犬只后拒不完成责令事项的终生登记限制以原文明示的两项条件合取判定。 -/
def abandonmentRegistrationBar (abandonedDog refusedOrderedRecoveryOrShelterTransfer : Bool) : Bool :=
  abandonedDog && refusedOrderedRecoveryOrShelterTransfer

theorem abandonmentRegistrationBarCharacterization (abandonedDog refusedOrderedRecoveryOrShelterTransfer : Bool) :
    abandonmentRegistrationBar abandonedDog refusedOrderedRecoveryOrShelterTransfer = true ↔ abandonedDog = true ∧ refusedOrderedRecoveryOrShelterTransfer = true := by
  cases abandonedDog <;> cases refusedOrderedRecoveryOrShelterTransfer <;> decide

example : abandonmentRegistrationBar true true = true := by decide
example : abandonmentRegistrationBar true false = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市养犬管理条例»
