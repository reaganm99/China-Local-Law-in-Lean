import Std

/- 《武汉市养犬管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-10-31，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市养犬管理条例»

/- 原文
第五条　机关办公区、医院、学校（含托育服务组织、幼儿园）教学区、学生宿舍区和单位集体宿舍区等区域，禁止养犬。
-/

/- 明列的禁止养犬区域。机关办公区、医院、学校教学区、学生宿舍区或单位集体宿舍区任一成立即触发禁养。 -/
def dogKeepingProhibitedInListedArea
    (governmentOffice hospital schoolTeaching studentDormitory employerDormitory : Bool) : Bool :=
  governmentOffice || hospital || schoolTeaching || studentDormitory || employerDormitory

theorem schoolTeachingAreaProhibitsDogKeeping (office hospital studentDorm employerDorm : Bool) :
    dogKeepingProhibitedInListedArea office hospital true studentDorm employerDorm = true := by
  cases office <;> cases hospital <;> rfl

example : dogKeepingProhibitedInListedArea false false false false true = true := by decide
example : dogKeepingProhibitedInListedArea false false false false false = false := by decide

/- 原文
第四十一条　违反本条例第七条第一款规定，超过规定数量养犬的，由公安机关责令限期改正；逾期不改正的，每超养一只处五百元罚款，并没收超养犬只。
-/

/- 超量养犬的逾期不改正后果。以超过法定数量的只数为输入，逾期不改正时每超养一只罚五百元并没收该只。 -/
def overdueExcessDogPenalty (excessDogs : Nat) (failedToCorrectByDeadline : Bool) :
    Nat × Nat :=
  if failedToCorrectByDeadline then (500 * excessDogs, excessDogs) else (0, 0)

theorem twoExcessDogsAfterDeadlinePenalty :
    overdueExcessDogPenalty 2 true = (1000, 2) := by decide

example : overdueExcessDogPenalty 3 true = (1500, 3) := by decide
example : overdueExcessDogPenalty 3 false = (0, 0) := by decide

/- 原文
第四十八条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收犬只，三年内不得养犬。
-/

/- 两年内违法养犬行政处罚的累计后果。输入两年内因违法养犬受到的行政处罚次数，满三次即触发没收和三年禁养。 -/
def repeatDogKeepingPenalty (penaltiesWithinTwoYears : Nat) : Bool × Nat :=
  if 3 ≤ penaltiesWithinTwoYears then (true, 3) else (false, 0)

theorem additionalPenaltyPreservesRepeatConsequences (count : Nat) (h : 3 ≤ count) :
    repeatDogKeepingPenalty (count + 1) = (true, 3) := by
  unfold repeatDogKeepingPenalty
  rw [if_pos (Nat.le_trans h (Nat.le_succ count))]

example : repeatDogKeepingPenalty 3 = (true, 3) := by decide
example : repeatDogKeepingPenalty 2 = (false, 0) := by decide

/- 原文
第四十九条　养犬人、动物诊疗机构和其他从事犬只经营活动的单位和个人违反本条例规定受到行政处罚的，有关部门应当按照国家、省有关规定将其纳入社会信用系统，依法实施信用监管。
-/

/- 受行政处罚后的社会信用监管。养犬人、动物诊疗机构及其他犬只经营主体因违反本条例受到行政处罚时，纳入社会信用系统并依法实施信用监管。 -/
def dogKeepingCreditSupervision
    (keeper animalClinic otherDogBusiness penalizedUnderOrdinance : Bool) : Bool :=
  (keeper || animalClinic || otherDogBusiness) && penalizedUnderOrdinance

theorem noOrdinancePenaltyMeansNoCreditTrigger (keeper clinic business : Bool) :
    dogKeepingCreditSupervision keeper clinic business false = false := by
  simp [dogKeepingCreditSupervision]

example : dogKeepingCreditSupervision false false true true = true := by decide
example : dogKeepingCreditSupervision false false false true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市养犬管理条例»


/- 《武汉市养犬管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-10-31，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市养犬管理条例».Extra33

/- 原文
第三十三条　犬只收容、留检场所应当建立健全卫生防疫制度、安全管理制度、犬只领养制度和犬只收容、留检档案，并配备相应设备，做好场所环境消毒和病死犬只无害化处理。
-/

/- 犬只收容留检行政卫生职责。场所建卫生防疫、安全、领养和收容留检档案制度，配备相应设备，落实环境及病死犬只处理职责。 -/
def animalShelterGovernance (sanitaryPreventionSystem safetyManagementSystem adoptionSystem shelterAndObservationRecords suitableEquipment lawfulEnvironmentalDisinfection lawfulHarmlessDisposal : Bool) : Bool :=
  sanitaryPreventionSystem && safetyManagementSystem && adoptionSystem && shelterAndObservationRecords && suitableEquipment && lawfulEnvironmentalDisinfection && lawfulHarmlessDisposal

theorem animalShelterGovernanceIff (sanitaryPreventionSystem safetyManagementSystem adoptionSystem shelterAndObservationRecords suitableEquipment lawfulEnvironmentalDisinfection lawfulHarmlessDisposal : Bool) :
    animalShelterGovernance sanitaryPreventionSystem safetyManagementSystem adoptionSystem shelterAndObservationRecords suitableEquipment lawfulEnvironmentalDisinfection lawfulHarmlessDisposal = true ↔ sanitaryPreventionSystem = true ∧ safetyManagementSystem = true ∧ adoptionSystem = true ∧ shelterAndObservationRecords = true ∧ suitableEquipment = true ∧ lawfulEnvironmentalDisinfection = true ∧ lawfulHarmlessDisposal = true := by
  simp [animalShelterGovernance, Bool.and_eq_true, and_assoc]

example : animalShelterGovernance true true true true true true true = true := by decide
example : animalShelterGovernance false true true true true true true = false := by decide
example : animalShelterGovernance true false true true true true true = false := by decide
example : animalShelterGovernance true true false true true true true = false := by decide
example : animalShelterGovernance true true true false true true true = false := by decide
example : animalShelterGovernance true true true true false true true = false := by decide
example : animalShelterGovernance true true true true true false true = false := by decide
example : animalShelterGovernance true true true true true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市养犬管理条例».Extra33
