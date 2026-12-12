import Std

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2011-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第十条　符合申请购买经济适用住房条件的归侨、侨眷，因住房困难申请购买经济适用住房的，有关单位应当予以优先解决。
-/

/- 经济适用住房优先安排。归侨、侨眷具备购房资格且因住房困难提出申请，触发优先安排。 -/
def priorityHousing (returnedOrFamily eligible appliedDueToHousingDifficulty : Bool) : Prop :=
  returnedOrFamily = true ∧ eligible = true ∧ appliedDueToHousingDifficulty = true

theorem housingPriorityRequiresEligibility {returnedOrFamily eligible applied : Bool}
    (priority : priorityHousing returnedOrFamily eligible applied) : eligible = true :=
  priority.2.1

example : priorityHousing true true true := by unfold priorityHousing; decide
example : ¬ priorityHousing true false true := by unfold priorityHousing; decide
example : ¬ priorityHousing true true false := by unfold priorityHousing; decide

/- 原文
第十一条　依法征用、征收归侨、侨眷的城市私有房屋及其附属物的，应当依法合理补偿，妥善安置，同等条件下给予照顾。
因村庄和集镇统一规划建设征收归侨、侨眷的私有房屋及其附属物，应当按照不低于原建筑面积给予安排住房或者按照市场价给予合理补偿。
-/

/- 村庄、集镇统一规划建设征收的安置或补偿。征收归侨、侨眷私房及其附属物时，可依面积下限安排住房，或依市场价给予合理补偿。 -/
def ruralTakingRemedy (originalArea : Nat) (replacementArea : Option Nat)
    (reasonableMarketCompensation : Bool) : Prop :=
  (∃ area, replacementArea = some area ∧ originalArea ≤ area) ∨
    reasonableMarketCompensation = true

theorem undersizedHousingRequiresCompensation {original area : Nat} {compensated : Bool}
    (smaller : area < original)
    (compliant : ruralTakingRemedy original (some area) compensated) : compensated = true := by
  rcases compliant with ⟨replacement, matching, sufficient⟩ | payment
  · have equal : area = replacement := Option.some.inj matching
    exact False.elim (Nat.not_lt_of_ge (equal.symm ▸ sufficient) smaller)
  · exact payment

example : ruralTakingRemedy 80 (some 80) false := Or.inl ⟨80, rfl, by decide⟩
example : ruralTakingRemedy 80 none true := Or.inr rfl
example : ¬ ruralTakingRemedy 80 (some 79) false := by
  intro compliant
  have impossible := undersizedHousingRequiresCompensation (by decide) compliant
  contradiction

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法»
