import Std

/- 《太原市养犬管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2019-09-30，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
-/

namespace LocalLaw.«山西省».«太原市».«太原市养犬管理条例»

/- 原文
第二十条　在重点管理区域内，携带犬只出户应当遵守下列规定：
（一）由完全民事行为能力人携带；
（二）为犬只束牵引带，牵引带长度不得超过1.2米；
（三）主动避让行人尤其是老年人、残疾人、孕妇和儿童;
（四）即时清除犬只排泄的粪便；
（五）制止犬只吠叫和攻击行为；
（六）携带犬只乘坐电梯的，应当避开乘坐电梯的高峰期；
（七）法律法规规定的其他情形。
-/

/- 重点管理区域内携犬出户的前两项要求。携带人须具有完全民事行为能力，犬只须束牵引带且带长不超过120厘米。 -/
def carrierAndLeash (fullCapacity leashed : Bool) (lengthCm : Nat) : Bool :=
  fullCapacity && leashed && decide (lengthCm ≤ 120)

theorem carrierAndLeashRequirements (capacity leashed : Bool) (cm : Nat) :
    carrierAndLeash capacity leashed cm = true ↔
      capacity = true ∧ leashed = true ∧ cm ≤ 120 := by
  simp [carrierAndLeash, Bool.and_eq_true, and_assoc]

example : carrierAndLeash true true 120 = true := by decide
example : carrierAndLeash true true 121 = false := by decide
example : carrierAndLeash true false 100 = false := by decide

/- 原文
第二十七条　重点管理区域内犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只转让他人饲养或者交由公安机关犬只留检机构收留。
-/

/- 重点管理区域内出生幼犬后超出限养数量的犬只。养犬人须在出生后三个月内转让超额犬只给他人饲养，或者送交公安机关犬只留检机构收留。 -/
def excessDogDisposition (withinThreeMonths transferred acceptedByHoldingFacility : Bool) : Bool :=
  withinThreeMonths && (transferred || acceptedByHoldingFacility)

theorem excessDogDispositionRequirements (timely transferred held : Bool) :
    excessDogDisposition timely transferred held = true ↔
      timely = true ∧ (transferred = true ∨ held = true) := by
  simp [excessDogDisposition, Bool.and_eq_true, Bool.or_eq_true]

example : excessDogDisposition true true false = true := by decide
example : excessDogDisposition true false true = true := by decide
example : excessDogDisposition false true false = false := by decide
example : excessDogDisposition true false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市养犬管理条例»


/- 《太原市养犬管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2019-09-30，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
-/

namespace LocalLaw.«山西省».«太原市».«太原市养犬管理条例».Extra10

/- 原文
第十条　犬只实行免疫制度。
养犬人应当将饲养的犬只送依法设立的动物诊疗机构进行狂犬病等疫病免疫，取得犬只免疫证明。
养犬人应当自犬只免疫有效期届满的三十日前，再次对犬只进行免疫。
-/

/- 行政证明与复免期限。犬只免疫由依法设立的机构实施并取得证明，须在有效期满三十日前再次免疫。 -/
def animalCertificate10 (lawfulInstitution proofObtained : Bool) : Bool := lawfulInstitution && proofObtained
def timelyRenewal10 (daysBeforeExpiry : Nat) : Bool := decide (30 ≤ daysBeforeExpiry)
theorem dogRenewalBoundary10 : timelyRenewal10 30 = true := by decide
example : timelyRenewal10 31 = true := by decide
example : timelyRenewal10 29 = false := by decide
example : animalCertificate10 true false = false := rfl

/- 原文
第十八条　在重点管理区域内养犬，每户限养一只。
-/

/- 全文。重点管理区每户最多一只。 -/
def householdDogLimit18 (keyArea : Bool) (count : Nat) : Bool := !keyArea || decide (count ≤ 1)
theorem dogCountBoundary18 : householdDogLimit18 true 1 = true := by decide
example : householdDogLimit18 false 2 = true := by decide
example : householdDogLimit18 true 2 = false := by decide

/- 原文
第三十五条　举办大型犬只展览、比赛、表演等活动的，犬只应当经农业农村部门检疫合格后，在活动举办的二十日前依法到举办地的公安机关办理安全许可手续。
-/

/- 全文。大型犬展等须检疫合格，并在举办二十日前向举办地公安机关办理许可。 -/
def permitFilingComplies35 (largeEvent quarantinePassed venuePolice : Bool) (daysAhead : Nat) : Bool :=
  largeEvent && quarantinePassed && venuePolice && decide (20 ≤ daysAhead)
theorem dogEventPermitBoundary35 : permitFilingComplies35 true true true 20 = true := by decide
example : permitFilingComplies35 true true true 21 = true := by decide
example : permitFilingComplies35 true true true 19 = false := by decide

/- 原文
第四十二条　农业农村部门负责犬只的免疫、诊疗、规模养殖等监督管理，做好疫情监测工作。
-/

/- 主管职责。农业农村部门承担犬只免疫、诊疗、规模养殖监管及疫情监测。 -/
def animalDepartmentOversight42 (agricultureDepartment dogImmunization animalDiagnosis scaledBreeding epidemicMonitoring : Bool) : Bool := agricultureDepartment && (dogImmunization || animalDiagnosis || scaledBreeding || epidemicMonitoring)
theorem animalDepartmentOversight42Positive : animalDepartmentOversight42 true false false false true = true := rfl
example : animalDepartmentOversight42 true false false false true = true := rfl
example : animalDepartmentOversight42 false false false false true = false := rfl

/- 原文
第四十三条　卫生健康部门负责人用狂犬疫苗的供应和防疫注射，预防狂犬病等疾病宣传教育，人患狂犬病诊治以及疫情监测等监督管理。
-/

/- 主管职责。卫生健康部门承担人用防疫相关监管、宣传教育及疫情监测。 -/
def healthDepartmentOversight43 (healthDepartment vaccineSupply diseaseEducation humanDiagnosisOversight monitoring : Bool) : Bool := healthDepartment && (vaccineSupply || diseaseEducation || humanDiagnosisOversight || monitoring)
theorem healthDepartmentOversight43Positive : healthDepartmentOversight43 true false true false false = true := rfl
example : healthDepartmentOversight43 true false true false false = true := rfl
example : healthDepartmentOversight43 false false true false false = false := rfl

/- 原文
第五十八条　违反本条例规定，未将犬只尸体送至指定的无害化处理场所处理或者进入市场交易的犬只未取得动物防疫合格证明的，由农业农村部门依照《中华人民共和国动物防疫法》的有关规定处罚。
-/

/- 执法职责。未送指定场所处置或无合格证明进入市场交易，由农业农村部门依法处罚。 -/
def dogEnforcement58 (agricultureDepartment missingDesignatedDelivery petMarketWithoutProof statutoryAnimalEpidemicBasis : Bool) : Bool := agricultureDepartment && (missingDesignatedDelivery || petMarketWithoutProof) && statutoryAnimalEpidemicBasis
theorem dogEnforcement58Positive : dogEnforcement58 true false true true = true := rfl
example : dogEnforcement58 true false true true = true := rfl
example : dogEnforcement58 false false true true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市养犬管理条例».Extra10
