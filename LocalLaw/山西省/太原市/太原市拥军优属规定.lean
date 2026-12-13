import Std

/- 《太原市拥军优属规定》
太原市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-08-09
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
-/

namespace LocalLaw.«山西省».«太原市».«太原市拥军优属规定»

/- 原文
第三条　本规定所称优抚对象，是指现役军人、残疾军人、复员退伍军人、革命烈士家属、因公牺牲军人家属、病故军人家属、现役军人家属。
本规定所称家属，是指军人的父母、配偶、子女和依靠军人生活的18周岁以下的弟妹，以及军人自幼曾依靠其抚养长大现在又必须依靠军人生活的其他亲属。
-/

/- 军人家属定义。父母、配偶、子女直接纳入，弟妹须未满十八周岁且依靠军人生活，其他亲属须曾抚养军人且现在必须依靠军人生活。 -/
inductive ServiceRelative where
  | parent | spouse | child | youngerSibling | otherRelative | unrelated

def isServiceFamily (relation : ServiceRelative) (age : Nat)
    (dependent raisedFromChildhood necessarilyDependent : Bool) : Bool :=
  match relation with
  | .parent | .spouse | .child => true
  | .youngerSibling => decide (age < 18) && dependent
  | .otherRelative => raisedFromChildhood && necessarilyDependent
  | .unrelated => false

theorem eighteenFailsSiblingCondition :
    isServiceFamily .youngerSibling 18 true false false = false := by decide

example : isServiceFamily .youngerSibling 17 true false false = true := by decide
example : isServiceFamily .otherRelative 60 true true false = false := by decide

/- 原文
第十三条　现役军人、残疾军人持证乘坐市内公共汽车、电车和轨道交通工具免费；持证游览公园、动物园、旅游景点，参观纪念馆、博物馆免购门票。
公共汽车、电车内，游览、参观场所和公共停车场的收费处，应当设置军人或者军车免费标志。
-/

/- 公共交通和场所门票减免。持证现役军人和残疾军人乘坐列举的市内公共交通免费，游览参观列举场所免购门票。 -/
inductive FeeWaiverPerson where
  | activeService | disabledService | other
  deriving DecidableEq

inductive FeeWaiverService where
  | cityBus | cityTrolley | cityRail | park | zoo | attraction | memorial | museum | other
  deriving DecidableEq

def feeWaived (person : FeeWaiverPerson) (holdsCertificate : Bool)
    (service : FeeWaiverService) : Bool :=
  (person != .other) && holdsCertificate && (service != .other)

theorem certifiedDisabledServiceMemberMuseumAdmission :
    feeWaived .disabledService true .museum = true := by decide

example : feeWaived .activeService true .cityRail = true := by decide
example : feeWaived .activeService false .cityBus = false := by decide
example : feeWaived .other true .park = false := by decide

/- 原文
第十六条　义务兵荣获三等功以上奖励的，由其家属户籍所在地优待金发放单位给其家属发放奖励金。
-/

/- 向义务兵家属发放奖励金。义务兵荣获三等功或更高奖励时，由家属户籍所在地优待金发放单位向其家属发放奖励金。 -/
inductive MeritClass where
  | first | second | third | other
  deriving DecidableEq

def familyAwardDue (conscript : Bool) (merit : MeritClass) : Bool :=
  conscript && (merit != .other)

theorem thirdClassMeritMeetsFamilyAwardThreshold :
    familyAwardDue true .third = true := by decide

example : familyAwardDue true .first = true := by decide
example : familyAwardDue true .other = false := by decide
example : familyAwardDue false .third = false := by decide

end LocalLaw.«山西省».«太原市».«太原市拥军优属规定»


/- 《太原市拥军优属规定》
太原市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-08-09
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
-/

namespace LocalLaw.«山西省».«太原市».«太原市拥军优属规定».Extra2

/- 原文
第二条　凡在本市行政区域内的中国人民解放军、武装警察部队和优抚对象，依照本规定享受优待。
-/

/- 优待适用范围。本市行政区域内中国人民解放军、武警部队和优抚对象依本规定享受优待。 -/
inductive Beneficiary where
  | liberationArmy | armedPolice | preferentialCareRecipient | other
  deriving DecidableEq

def preferentialTreatmentScope (withinCity : Bool) (beneficiary : Beneficiary) : Bool :=
  withinCity && (beneficiary != .other)
theorem preferentialTreatmentScopeIff (withinCity : Bool) (beneficiary : Beneficiary) :
    preferentialTreatmentScope withinCity beneficiary = true ↔ withinCity = true ∧ beneficiary ≠ .other := by
  cases withinCity <;> cases beneficiary <;> decide
example : preferentialTreatmentScope true .armedPolice = true := by decide
example : preferentialTreatmentScope false .armedPolice = false := by decide

/- 原文
第十条　飞机场、火车站、汽车客运站应当对军人实行优先售票，有条件的应当设立军人售票窗口和军人候车（机）室。
-/

/- 交通站点优先售票。机场、火车站、汽车客运站须优先售票；具备条件的须设立军人售票窗口和候车机室。 -/
def militaryStationService (coveredStation hasFacilities prioritySales dedicatedWindow waitingRoom : Bool) : Bool :=
  !coveredStation || (prioritySales && (!hasFacilities || (dedicatedWindow && waitingRoom)))
theorem stationPriorityFacilities (prioritySales dedicatedWindow waitingRoom : Bool) :
    militaryStationService true true prioritySales dedicatedWindow waitingRoom = true ↔
    prioritySales = true ∧ dedicatedWindow = true ∧ waitingRoom = true := by
  simp [militaryStationService, Bool.and_eq_true]
example : militaryStationService true true true true true = true := by decide
example : militaryStationService true true true false true = false := by decide
example : militaryStationService true false true false false = true := by decide

/- 原文
第十四条　现役军人子女、革命烈士子女报考市属中等、高等学校，同等条件下优先录取，优先享受学生贷款。
-/

/- 报考市属学校优先待遇。现役军人、革命烈士子女报考市属中高等学校同等条件下优先录取、优先享受学生贷款。 -/
def studentAdmissionPreference (activeServiceChild martyrChild municipalSchool equalConditions : Bool) : Bool :=
  (activeServiceChild || martyrChild) && municipalSchool && equalConditions
theorem studentAdmissionPreferenceIff (activeServiceChild martyrChild municipalSchool equalConditions : Bool) :
    studentAdmissionPreference activeServiceChild martyrChild municipalSchool equalConditions = true ↔
    (activeServiceChild = true ∨ martyrChild = true) ∧ municipalSchool = true ∧ equalConditions = true := by
  simp [studentAdmissionPreference, Bool.and_eq_true, Bool.or_eq_true, and_assoc]
example : studentAdmissionPreference false true true true = true := by decide
example : studentAdmissionPreference true false true false = false := by decide

/- 原文
第十五条　在乡老复员军人、七至十级残疾军人，在当地县（市、区）卫生系统所属医院住院期间，药品减免20%，手术费减免40%，床位费减免60%。
在乡老复员军人、七至十级残疾军人、带病回乡退伍军人在当地卫生系统所属医院看病免收挂号费、诊疗费、注射费。
-/

/- 当地卫生系统医院费用优待。在乡老复员军人和七至十级残疾军人住院享有三项不同减免；两类和带病回乡退伍军人在当地卫生系统医院看病免收指定三项费用。用整数表示法定减免百分率。 -/
inductive PatientStatus where
  | ruralDemobilizedVeteran | disabledVeteran (grade : Nat) | returnedIllVeteran | other

inductive FeeKind where
  | medication | surgery | bed | registration | consultation | injection

def coveredInpatientVeteran : PatientStatus → Bool
  | .ruralDemobilizedVeteran => true
  | .disabledVeteran grade => decide (7 ≤ grade ∧ grade ≤ 10)
  | _ => false

def coveredOutpatientVeteran : PatientStatus → Bool
  | .returnedIllVeteran => true
  | status => coveredInpatientVeteran status

def hospitalFeeDiscount (status : PatientStatus) (localHealthSystemHospital inpatient : Bool)
    (kind : FeeKind) : Nat :=
  if !localHealthSystemHospital then 0 else
  match kind with
  | .medication => if inpatient && coveredInpatientVeteran status then 20 else 0
  | .surgery => if inpatient && coveredInpatientVeteran status then 40 else 0
  | .bed => if inpatient && coveredInpatientVeteran status then 60 else 0
  | .registration | .consultation | .injection =>
    if coveredOutpatientVeteran status then 100 else 0

theorem returnedIllVeteranFees :
    hospitalFeeDiscount .returnedIllVeteran true true .medication = 0 ∧
    hospitalFeeDiscount .returnedIllVeteran true false .registration = 100 := by decide

example : hospitalFeeDiscount (.disabledVeteran 10) true true .bed = 60 := by decide
example : hospitalFeeDiscount (.disabledVeteran 6) true true .bed = 0 := by decide
example : hospitalFeeDiscount .ruralDemobilizedVeteran false true .surgery = 0 := by decide

/- 原文
第二十条　现役军人随军家属、转业军人和随迁家属、军队离退休干部和随迁家属、复员退伍军人的户籍，符合规定的，公安部门应当及时办理落户手续。
-/

/- 户籍办理。符合规定的所列军人和随军随迁家属由公安部门及时办理落户。 -/
inductive MilitaryHouseholdApplicant where
  | accompanyingActiveFamily | transferredVeteran | accompanyingTransferredFamily
  | retiredCadre | accompanyingRetiredCadreFamily | demobilizedVeteran | other
  deriving DecidableEq
def timelyPoliceRegistrationRequired (applicant : MilitaryHouseholdApplicant) (qualifies : Bool) : Bool :=
  (applicant != .other) && qualifies
theorem militaryHouseholdRegistrationIff (applicant : MilitaryHouseholdApplicant) (qualifies : Bool) :
    timelyPoliceRegistrationRequired applicant qualifies = true ↔ applicant ≠ .other ∧ qualifies = true := by
  cases applicant <;> cases qualifies <;> decide
example : timelyPoliceRegistrationRequired .retiredCadre true = true := by decide
example : timelyPoliceRegistrationRequired .retiredCadre false = false := by decide

/- 原文
第二十六条　退役军人的军龄连同待分配时间一并计算为所在单位的连续工龄和养老保险投保年限，并在工资、住房和其他方面享受同工龄、同工种职工的待遇。
-/

/- 工龄与投保年限。军龄与待分配时间一并计入连续工龄及养老保险投保年限，享受同工龄同工种职工待遇。 -/
def veteranCredit (service awaitingPlacement : Nat) : Nat × Nat :=
  (service + awaitingPlacement, service + awaitingPlacement)
def sameWorkerBenefitsRequired (sameSeniority sameJobType : Bool) : Bool :=
  sameSeniority && sameJobType
theorem veteranCreditUsesBothPeriods (service awaitingPlacement : Nat) :
    (veteranCredit service awaitingPlacement).1 = service + awaitingPlacement ∧
    (veteranCredit service awaitingPlacement).2 = service + awaitingPlacement := by
  simp [veteranCredit]
example : veteranCredit 20 2 = (22, 22) := by decide
example : veteranCredit 20 2 ≠ (20, 20) := by decide
example : sameWorkerBenefitsRequired true false = false := by decide

/- 原文
第二十七条　地方和军队发生矛盾和纠纷时，涉及到的地方单位应当立即向所在地县（市、区）退役军人工作主管部门反映情况，县（市、区）退役军人工作主管部门应当协调处理。
-/

/- 军地纠纷行政程序。发生军地矛盾纠纷时，涉及的地方单位须立即向所在地县级退役军人工作主管部门反映，该部门协调处理。 -/
def militaryCivilDisputeProcedure (involvedLocalUnitReportsImmediately reportsToLocalCountyVeteransAuthority authorityCoordinates : Bool) : Bool :=
  involvedLocalUnitReportsImmediately && reportsToLocalCountyVeteransAuthority && authorityCoordinates

theorem militaryCivilDisputeProcedureIff (involvedLocalUnitReportsImmediately reportsToLocalCountyVeteransAuthority authorityCoordinates : Bool) :
    militaryCivilDisputeProcedure involvedLocalUnitReportsImmediately reportsToLocalCountyVeteransAuthority authorityCoordinates = true ↔ involvedLocalUnitReportsImmediately = true ∧ reportsToLocalCountyVeteransAuthority = true ∧ authorityCoordinates = true := by
  simp [militaryCivilDisputeProcedure, Bool.and_eq_true, and_assoc]

example : militaryCivilDisputeProcedure true true true = true := by decide
example : militaryCivilDisputeProcedure false true true = false := by decide
example : militaryCivilDisputeProcedure true false true = false := by decide
example : militaryCivilDisputeProcedure true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市拥军优属规定».Extra2
