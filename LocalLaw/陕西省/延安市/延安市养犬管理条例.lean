import Std

/- 《延安市养犬管理条例》
延安市人民代表大会常务委员会 · 索引公布日 2024-03-29，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
-/

namespace LocalLaw.«陕西省».«延安市».«延安市养犬管理条例»

/- 原文
第五条　公安机关是养犬管理工作的行政主管部门，负责养犬管理登记，养犬证的核发、年检，查处涉犬引发违反治安管理的行为，配合有关部门开展相关执法、应急处置及依法捕杀狂犬等工作。
城市管理行政执法部门负责查处养犬影响市容市貌和环境卫生的违法行为，配合做好流浪犬的控制、处置工作。
农业农村部门负责犬只的防疫和检疫、狂犬病等犬类疫情监测和处置，犬只无害化处理、犬只诊疗和收容留检场所动物防疫的监督管理工作，查处饲养犬只未按照规定定期进行狂犬病免疫接种行为。
卫生健康部门负责人患狂犬病疫情监测、健康教育和犬伤规范化处置，做好人用狂犬病疫苗接种及狂犬病人救治工作。
财政、市场监督管理、住房和城乡建设等有关部门按照各自职责共同做好养犬管理工作。
-/

/- 登记职责。公安机关负责养犬登记、养犬证核发和年检 -/
inductive DogOffice where
  | police | urbanManagement | agriculture | health | other

inductive DogRegistrationTask where
  | register | issueCertificate | annualInspection

def handlesDogRegistration (office : DogOffice) (task : DogRegistrationTask) : Bool :=
  match office, task with
  | .police, .register | .police, .issueCertificate | .police, .annualInspection => true
  | _, _ => false

theorem policeHandleRegistrationMatters (task : DogRegistrationTask) :
    handlesDogRegistration .police task = true := by cases task <;> decide

example : handlesDogRegistration .police .annualInspection = true := by decide
example : handlesDogRegistration .urbanManagement .issueCertificate = false := by decide

/- 原文
第十七条　除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携带犬只进入下列区域：
（一）国家机关、企业事业单位办公区域；
（二）学校、幼儿园、托育机构、医院；
（三）革命旧址、烈士陵园、纪念馆、文物保护单位；
（四）影剧院、图书馆、宾馆、商场、餐饮场所、娱乐场所；
（五）其他明示禁止携带犬只进入的区域。
-/

/- 携犬进入区域。列举场所和明示禁止区域原则上禁止携犬进入，专门犬只服务场所或区域除外 -/
inductive DogEntryZone where
  | office | educationOrCare | historicSite | publicVenue | other

def dogEntryProhibited (zone : DogEntryZone) (postedBan dedicatedDogService : Bool) : Bool :=
  !dedicatedDogService && (match zone with
    | .other => postedBan
    | _ => true)

theorem serviceAreaException (zone : DogEntryZone) (postedBan : Bool) :
    dogEntryProhibited zone postedBan true = false := by rfl

example : dogEntryProhibited .office false false = true := by decide
example : dogEntryProhibited .other false false = false := by decide

/- 原文
第十八条　犬只伤害他人的，养犬人、养犬单位应当立即将受害人送至医疗机构诊治，并依法承担相应的责任。养犬人、养犬单位应当在二十四小时内将伤人犬只送至依法设立的动物防疫机构或动物诊疗机构进行狂犬病抗体检测，不得隐匿、转移犬只。
遗弃、逃逸的犬只在遗弃、逃逸期间造成他人损害的，由养犬人、养犬单位依法承担侵权责任。
鼓励养犬人投保犬只责任保险。
-/

/- 遗弃或逃逸期间的侵权责任。遗弃或逃逸期间犬只造成他人损害的，由养犬人或养犬单位依法承担侵权责任 -/
inductive DogCustody where
  | inCustody | abandoned | escaped

def strayPeriodLiabilityRule (custody : DogCustody) (harmsAnother : Bool) : Bool :=
  harmsAnother && (match custody with
    | .abandoned | .escaped => true
    | .inCustody => false)

theorem escapeLiabilityRequiresHarm (harmsAnother : Bool) :
    strayPeriodLiabilityRule .escaped harmsAnother = harmsAnother := by
  cases harmsAnother <;> decide

example : strayPeriodLiabilityRule .abandoned true = true := by decide
example : strayPeriodLiabilityRule .escaped false = false := by decide

/- 原文
第二十条　市、县（市、区）人民政府根据需要，可以通过购买服务、委托、设置等方式提供犬只收容留检场所。
鼓励、支持有条件的动物保护组织或者个人设立犬只收容留检场所。设立的收容留检场所应当符合动物防疫条件，接受相关部门监督。
-/

/- 政府提供场所的方式。市、县级人民政府根据需要可购买服务、委托或者设置场所 -/
inductive GovernmentLevel where
  | city | countyLevel | other

inductive FacilityProvision where
  | purchaseService | commission | establish | other

def listedFacilityProvision (level : GovernmentLevel) (needed : Bool)
    (method : FacilityProvision) : Bool :=
  needed && (match level with
    | .city | .countyLevel => true
    | .other => false) && (match method with
    | .purchaseService | .commission | .establish => true
    | .other => false)

theorem countyMayCommissionFacility :
    listedFacilityProvision .countyLevel true .commission = true := by decide

example : listedFacilityProvision .city true .purchaseService = true := by decide
example : listedFacilityProvision .city false .establish = false := by decide

/- 原文
第三十条　违反本条例规定，养犬人、养犬单位一年内受到三次以上行政处罚的，公安机关吊销养犬登记证，自吊销之日起两年内不予办理养犬登记。
-/

/- 重复处罚和登记限制。一年内因违反本条例受三次以上行政处罚触发吊销，吊销之日起两年内不予登记 -/
def mustRevokeDogCertificate (violationsPunishedWithinYear : Nat) : Bool :=
  decide (3 ≤ violationsPunishedWithinYear)

def registrationBlockedAfterRevocation (revoked : Bool) (completedYears : Nat) : Bool :=
  revoked && decide (completedYears < 2)

theorem revocationAndYearBoundary :
    mustRevokeDogCertificate 3 = true ∧ registrationBlockedAfterRevocation true 2 = false := by
  decide

example : mustRevokeDogCertificate 2 = false := by decide
example : registrationBlockedAfterRevocation true 1 = true := by decide
example : registrationBlockedAfterRevocation false 0 = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市养犬管理条例»
