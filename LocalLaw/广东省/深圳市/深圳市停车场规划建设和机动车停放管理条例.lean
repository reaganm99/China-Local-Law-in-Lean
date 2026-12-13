import Std

/- 《深圳市停车场规划建设和机动车停放管理条例》
国家库镜像公布日 2019-08-22，施行日 2019-08-22
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
市公安交管部门对临时停放路段每年至少评估一次。
-/

namespace LocalLaw.«广东省».«深圳市».«临时停放路段评估»

/- 原文 · 第三十条（全文）
第三十条　市公安交管部门应当根据道路临时停放方案，设置机动车道路临时停放路段。
为保障道路机动车正常行驶，市公安交管部门应当对临时停放路段每年至少评估一次，并根据道路交通状况、周边停车场增设情况，减少已有的道路临时停车位或者提出增加道路临时停车位的建议。
道路临时停放路段在交通繁忙时应当禁止停放机动车。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«广东省».«深圳市».«临时停放路段评估»


/- 《深圳市停车场规划建设和机动车停放管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2019-08-22，施行日 2019-08-22
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市停车场规划建设和机动车停放管理条例».Extra36

/- 原文
第三十六条　查处机动车道路临时停放的违法行为由市公安交管部门的交通警察负责执行。
-/

/- 道路临时停车违法查处。市公安交管部门交通警察负责机动车道路临时停放违法行为的查处 -/
def roadTemporaryParkingEnforcement (municipalTrafficPolice motorVehicle temporaryRoadParkingViolation : Bool) : Bool :=
  municipalTrafficPolice && motorVehicle && temporaryRoadParkingViolation

theorem roadTemporaryParkingEnforcementBoundary :
    roadTemporaryParkingEnforcement true true true = true ∧ roadTemporaryParkingEnforcement true true false = false := by decide

example : roadTemporaryParkingEnforcement true true true = true := by decide
example : roadTemporaryParkingEnforcement true true false = false := by decide

/- 原文
第四十二条　对住宅区停车场及其管理单位的管理和机动车的停放管理，除本章另有规定之外，按照本条例第三章、第四章的有关规定执行。
-/

/- 住宅区停车场的章际适用。住宅区停车场及管理单位、机动车停放管理原则上按第三四章，本章另有规定从其规定 -/
def residentialParkingRulesReferral (residentialParkingManagement chapterSpecificProvision : Bool) : Bool :=
  residentialParkingManagement && !chapterSpecificProvision

theorem residentialParkingRulesReferralBoundary :
    residentialParkingRulesReferral true false = true ∧ residentialParkingRulesReferral true true = false := by decide

example : residentialParkingRulesReferral true false = true := by decide
example : residentialParkingRulesReferral true true = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市停车场规划建设和机动车停放管理条例».Extra36
