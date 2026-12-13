import Std

/- 《牡丹江市文明行为促进条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市文明行为促进条例»

/- 原文
第三十四条　公安机关、城市管理部门应当依法施划城市道路停车泊位。
互联网租赁车辆经营企业应当对其车辆加强养护、管理，采取有效措施防止用户乱停乱放。
-/

/- 第二款。互联网租赁车辆经营企业对其车辆应加强养护、管理，并采取防乱停乱放措施。 -/
def rentalVehicleDuty (maintenance management parkingMeasures : Bool) : Bool :=
  maintenance && management && parkingMeasures

theorem rentalVehicleDuty_iff (maintenance management parkingMeasures : Bool) :
    rentalVehicleDuty maintenance management parkingMeasures = true ↔
      maintenance = true ∧ management = true ∧ parkingMeasures = true := by
  cases maintenance <;> cases management <;> cases parkingMeasures <;> decide

example : rentalVehicleDuty true true true = true := by decide
example : rentalVehicleDuty true true false = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市文明行为促进条例»


/- 《牡丹江市文明行为促进条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市文明行为促进条例».Extra12

/- 原文
第十二条　对见义勇为人员依法奖励和保护。
-/

/- 见义勇为人员的奖励和保护。将见义勇为人员作为适用主体，奖励和保护均按法律办理。 -/
inductive Measure where
  | rewardUnderLaw | protectionUnderLaw

def measuresUnderArticle (isGoodSamaritan : Bool) : List Measure :=
  if isGoodSamaritan then [.rewardUnderLaw, .protectionUnderLaw] else []

theorem recognizedActorReceivesBothMeasuresByLaw :
    Measure.rewardUnderLaw ∈ measuresUnderArticle true ∧
    Measure.protectionUnderLaw ∈ measuresUnderArticle true := by
  simp [measuresUnderArticle]

example : measuresUnderArticle true = [.rewardUnderLaw, .protectionUnderLaw] := rfl
example : measuresUnderArticle false = [] := rfl

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市文明行为促进条例».Extra12
