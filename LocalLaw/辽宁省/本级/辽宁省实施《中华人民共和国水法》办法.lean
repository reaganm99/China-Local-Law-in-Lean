import Std

/- 《辽宁省实施《中华人民共和国水法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-11-17
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国水法》办法»

/- 原文
第十二条　国家兴建的防洪、排涝、农田灌溉等工程所需资金，除国家安排部分投资外，按照“谁受益，谁负担”的原则，由受益单位和个人合理分担。
农村集体经济组织兴建的防洪、排涝、农田灌溉等工程所需资金，应当根据量力而行的原则，按照受益的大小，由受益单位和个人合理分担。
-/

/- 工程资金分担。国家兴建的工程由受益方合理分担国家安排投资之外的资金，农村集体经济组织兴建的工程由受益方量力并按受益大小合理分担。 -/
inductive ProjectBuilder where
  | state | ruralCollective
  deriving DecidableEq

def fundingShareApplies (covered benefits : Bool) (builder : ProjectBuilder)
    (withinStateInvestment : Bool) : Bool :=
  covered && benefits &&
    (match builder with
     | .state => !withinStateInvestment
     | .ruralCollective => true)

def collectiveFundingComplies
    (covered benefits reasonable withinMeans proportional : Bool) : Bool :=
  fundingShareApplies covered benefits .ruralCollective false &&
    reasonable && withinMeans && proportional

theorem collectiveFundingIff (covered benefits reasonable withinMeans proportional : Bool) :
    collectiveFundingComplies covered benefits reasonable withinMeans proportional = true ↔
    covered = true ∧ benefits = true ∧ reasonable = true ∧
      withinMeans = true ∧ proportional = true := by
  simp [collectiveFundingComplies, fundingShareApplies, Bool.and_eq_true, and_assoc]

example : fundingShareApplies true true .state false = true := by decide
example : fundingShareApplies true true .state true = false := by decide
example : collectiveFundingComplies true true true false true = false := by decide
example : collectiveFundingComplies true true true true true = true := by decide

/- 原文
第三十二条　在河道、水塘内或者水工程及设施管理和保护范围内弃置垃圾、煤灰、矿渣等，由水行政主管部门责令停止违法行为，限期清除障碍，可以并处每立方米5至10元罚款。
-/

/- 弃置废物的行政处置。在条款所列范围弃置所列废物时，水行政主管部门责令停止违法行为和限期清除障碍，并可按每立方米五至十元罚款。 -/
def disposalOrdersRequired (coveredLocation coveredDisposal : Bool) : Bool :=
  coveredLocation && coveredDisposal

def disposalFinePermitted (coveredLocation coveredDisposal : Bool)
    (volume rate total : Nat) : Prop :=
  disposalOrdersRequired coveredLocation coveredDisposal = true ∧
    5 ≤ rate ∧ rate ≤ 10 ∧ total = volume * rate

theorem disposalFineWithinRange {location disposal : Bool} {volume rate total : Nat}
    (h : disposalFinePermitted location disposal volume rate total) :
    volume * 5 ≤ total ∧ total ≤ volume * 10 := by
  obtain ⟨_, lower, upper, rfl⟩ := h
  exact ⟨Nat.mul_le_mul_left volume lower, Nat.mul_le_mul_left volume upper⟩

example : disposalFinePermitted true true 3 5 15 := by
  unfold disposalFinePermitted disposalOrdersRequired
  decide
example : ¬ disposalFinePermitted true true 3 11 33 := by
  unfold disposalFinePermitted disposalOrdersRequired
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国水法》办法»
