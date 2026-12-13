import Std

/- 《开封市城市绿化条例》
开封市人民代表大会常务委员会 · 索引公布日 2019-01-21，施行日 2019-01-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
-/

namespace LocalLaw.«河南省».«开封市».«开封市城市绿化条例»

/- 原文
第二十条　在城市规划区内，凡应当绿化而没有绿化的裸露空地，由所在地县（区）人民政府明确责任，限期绿化。
-/

/- 城市规划区内应绿化而未绿化的裸露空地。三个范围条件同时成立时，所在地县或区人民政府须明确责任并限定绿化期限。 -/
def greeningDutyApplies (inPlanningArea bareVacantLand greeningRequiredButAbsent : Bool) : Bool :=
  inPlanningArea && bareVacantLand && greeningRequiredButAbsent

def meetsCountyOrDistrictGreeningDuty
    (inPlanningArea bareVacantLand greeningRequiredButAbsent responsibilityAssigned deadlineSet : Bool) :
    Bool :=
  !greeningDutyApplies inPlanningArea bareVacantLand greeningRequiredButAbsent ||
    (responsibilityAssigned && deadlineSet)

theorem qualifyingParcelRequiresBothMeasures (responsibilityAssigned deadlineSet : Bool) :
    meetsCountyOrDistrictGreeningDuty true true true responsibilityAssigned deadlineSet =
      (responsibilityAssigned && deadlineSet) := by rfl

example : meetsCountyOrDistrictGreeningDuty true true true true true = true := by decide
example : meetsCountyOrDistrictGreeningDuty true true true true false = false := by decide
example : meetsCountyOrDistrictGreeningDuty false true true false false = true := by decide

end LocalLaw.«河南省».«开封市».«开封市城市绿化条例»
