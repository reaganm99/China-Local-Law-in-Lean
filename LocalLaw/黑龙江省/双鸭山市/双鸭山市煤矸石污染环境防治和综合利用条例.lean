import Std

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市煤矸石污染环境防治和综合利用条例»

/- 原文
第七条　关停矿井煤矸石或者废弃煤矸石的防治管理，由产生煤矸石的单位负责；产生煤矸石的单位发生变更的，由变更后的单位负责；所有权转移的，由转移后的单位或者个人负责；无法确认所有权人的，由煤矸石所在地县（区）人民政府负责，但是不得免除所有权人的污染防治义务。
-/

/- 所有权人无法确认时的防治管理。关停矿井煤矸石或废弃煤矸石无法确认所有权人时，由所在地县（区）人民政府负责防治管理，同时保留所有权人的污染防治义务 -/
inductive GangueStatus where
  | closedMine
  | abandoned
  | other
  deriving DecidableEq

structure UnknownOwnerEffect where
  localCountyOrDistrictGovernmentManages : Bool
  ownerPollutionPreventionDutyRetained : Bool
  deriving DecidableEq

def unknownOwnerEffect (status : GangueStatus) (ownerIdentifiable : Bool) :
    Option UnknownOwnerEffect :=
  if (status = .closedMine ∨ status = .abandoned) ∧ ownerIdentifiable = false
  then some ⟨true, true⟩
  else none

theorem unknownOwnerRuleCoversBothCategories (status : GangueStatus)
    (ownerIdentifiable : Bool) (hCategory : status = .closedMine ∨ status = .abandoned)
    (hUnconfirmed : ownerIdentifiable = false) :
    unknownOwnerEffect status ownerIdentifiable = some ⟨true, true⟩ := by
  unfold unknownOwnerEffect
  rw [if_pos ⟨hCategory, hUnconfirmed⟩]

example : unknownOwnerEffect .abandoned false = some ⟨true, true⟩ :=
  unknownOwnerRuleCoversBothCategories .abandoned false (Or.inr rfl) rfl

example : unknownOwnerEffect .closedMine true = none := by decide

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市煤矸石污染环境防治和综合利用条例»
