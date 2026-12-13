import Std

/- 《深圳市养犬管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2018-10-29，施行日 2018-10-29
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市养犬管理条例»

/- 原文
第三十三条　违反本条例第八条规定，未经登记擅自养犬的，由区主管部门责令限期办理登记，每只处以五百元罚款；逾期未补办登记的，每只处以二千元罚款，并可没收犬只。
-/

/- 未经登记养犬的分阶段处分。按每只犬计算罚款，逾期未补办时提高罚款并可没收。 -/
def unregisteredDogFine (dogs : Nat) (pastDeadlineWithoutRegistration : Bool) : Nat :=
  dogs * (if pastDeadlineWithoutRegistration then 2000 else 500)

def confiscationPermitted (pastDeadlineWithoutRegistration : Bool) : Bool :=
  pastDeadlineWithoutRegistration

theorem lateFineFourfold (dogs : Nat) :
    unregisteredDogFine dogs true = unregisteredDogFine dogs false * 4 := by
  simp [unregisteredDogFine, Nat.mul_assoc]

example : unregisteredDogFine 2 false = 1000 := by decide
example : unregisteredDogFine 2 true ≠ 1000 ∧ confiscationPermitted true = true := by decide

/- 原文
第三十四条　违反本条例第九条规定，饲养烈性犬的，由区主管部门处以五千元罚款，并没收犬只。
-/

/- 违反第九条饲养烈性犬。区主管部门处五千元罚款并没收。 -/
def prohibitedDogSanction (articleNineViolation : Bool) : Option (Nat × Bool) :=
  if articleNineViolation then some (5000, true) else none

theorem fineAndConfiscationTogether :
    prohibitedDogSanction true = some (5000, true) := by decide

example : (prohibitedDogSanction true).map Prod.fst = some 5000 := by decide
example : prohibitedDogSanction false = none := by decide

/- 原文
第三十五条　违反本条例第十三条、第十四条、第十五条规定，逾期未办理变更、转让登记或者补办登记的，由区主管部门限期改正，并处以二百元罚款；逾期未改正的，处以五百元罚款。
-/

/- 逾期办理变更、转让或补办登记。首次责令限期改正并处二百元罚款，逾期未改正处五百元罚款。 -/
def overdueRegistrationFine (overdueRegistration missedCorrectionDeadline : Bool) :
    Option Nat :=
  if overdueRegistration then
    some (if missedCorrectionDeadline then 500 else 200)
  else none

theorem missedCorrectionFineHigher :
    (overdueRegistrationFine true false).getD 0 <
      (overdueRegistrationFine true true).getD 0 := by decide

example : overdueRegistrationFine true true = some 500 := by decide
example : overdueRegistrationFine false false = none := by decide

end LocalLaw.«广东省».«深圳市».«深圳市养犬管理条例»


/- 《深圳市养犬管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2018-10-29，施行日 2018-10-29
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市养犬管理条例».Extra2

/- 原文
第二条　本市行政区域内养犬登记、免疫检疫、户外活动及其他管理，适用本条例。
军用、警用犬只以及动物园、专业表演团体、科研机构等单位因工作需要饲养犬只的管理不适用本条例。
-/

/- 管理的地域范围及犬只例外。本市行政区域内养犬管理适用条例，军警用犬及列明单位因工作需要饲养的犬只除外 -/
def shenzhenDogRegulatoryScope (withinShenzhen dogManagement militaryOrPoliceDog listedInstitution workRelatedKeeping : Bool) : Bool :=
  withinShenzhen && dogManagement && !militaryOrPoliceDog && !(listedInstitution && workRelatedKeeping)

theorem shenzhenDogRegulatoryScopeBoundary :
    shenzhenDogRegulatoryScope true true false true false = true ∧ shenzhenDogRegulatoryScope true true true true false = false := by decide

example : shenzhenDogRegulatoryScope true true false true false = true := by decide
example : shenzhenDogRegulatoryScope true true true true false = false := by decide

/- 原文
第二十二条　发生狂犬病疫情的，市、区人民政府应当根据疫情划定疫点、疫区，并依法采取紧急灭犬等防治措施，养犬人应当予以配合。
4.  户外活动及其他管理
-/

/- 疫情发生时的属地政府责任与配合。疫情发生时市区政府依法作出疫点疫区划定，养犬人须配合依法采取的措施 -/
def rabiesOutbreakGovernmentDuty (rabiesOutbreak municipalOrDistrictGovernment keeperSubjectToLawfulMeasure : Bool) : Bool :=
  rabiesOutbreak && (municipalOrDistrictGovernment || keeperSubjectToLawfulMeasure)

theorem rabiesOutbreakGovernmentDutyBoundary :
    rabiesOutbreakGovernmentDuty true true true = true ∧ rabiesOutbreakGovernmentDuty false true true = false := by decide

example : rabiesOutbreakGovernmentDuty true true true = true := by decide
example : rabiesOutbreakGovernmentDuty false true true = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市养犬管理条例».Extra2
