import Std

/- 《河北省价格监督检查条例》
河北省人民代表大会常务委员会 · 索引公布日 2015-05-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
-/

namespace LocalLaw.«河北省».«本级».«河北省价格监督检查条例»

/- 原文
第六条　经营者有权自主制定属于市场调节的价格和政府指导价规定幅度内的价格。
-/

/- 经营者自主定价事项。市场调节价和落在政府指导价规定幅度内的价格分两类核对 -/
inductive PricingRegime where
  | marketAdjusted
  | governmentGuided (lower upper : Nat)
  | other

def maySetPrice (regime : PricingRegime) (price : Nat) : Prop :=
  match regime with
  | .marketAdjusted => True
  | .governmentGuided lower upper => lower ≤ price ∧ price ≤ upper
  | .other => False

theorem guidedPriceInRange (lower upper price : Nat) :
    maySetPrice (.governmentGuided lower upper) price ↔
      lower ≤ price ∧ price ≤ upper := by
  rfl

example : maySetPrice (.governmentGuided 100 120) 120 := by
  unfold maySetPrice
  decide

example : ¬ maySetPrice (.governmentGuided 100 120) 121 := by
  unfold maySetPrice
  decide

example : maySetPrice .marketAdjusted 121 := by
  unfold maySetPrice
  decide

/- 原文
第十九条　被检查单位或者个人应当配合价格监督检查，就检查事项涉及的问题作出说明，如实反映情况，提供有关资料，不得拒绝、阻挠、拖延。
-/

/- 被检查单位或个人的配合行为。同时核对作出说明、如实反映情况、提供有关资料以及拒绝、阻挠、拖延三项禁止 -/
def cooperationRequirementsMet (explained truthful supplied refused obstructed delayed : Bool) :
    Bool :=
  explained && truthful && supplied && !refused && !obstructed && !delayed

theorem obstructionPrecludesCooperation (explained truthful supplied refused delayed : Bool) :
    cooperationRequirementsMet explained truthful supplied refused true delayed = false := by
  simp [cooperationRequirementsMet]

example : cooperationRequirementsMet true true true false false false = true := by decide
example : cooperationRequirementsMet true true true false true false = false := by decide
example : cooperationRequirementsMet true true false false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省价格监督检查条例»
