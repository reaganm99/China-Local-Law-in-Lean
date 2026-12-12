import Std

/- 《天津新技术产业园区管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2016-03-30，施行日 2016-03-30
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
-/

namespace LocalLaw.«天津市».«天津新技术产业园区管理条例»

/- 原文
第二十条　初审合格的高新技术企业经营期满一年的，应当向园区管委会提出认定申请。经园区管委会审核，符合本条例第十七条规定的，即认定为高新技术企业，发给高新技术企业认定证书，并批准其正式享受本条例规定的优惠待遇。经审核不合格的企业，不得享受本条例规定的优惠待遇，并由税务部门追缴该企业已被减免的税款。
-/

/- 初审合格企业的认定申请时点。初审合格的高新技术企业经营期满一年后，应向园区管委会提出认定申请。 -/
def recognitionApplicationRequired (passedPreliminaryReview : Bool)
    (completedOperatingYears : Nat) : Prop :=
  passedPreliminaryReview = true ∧ 1 ≤ completedOperatingYears

theorem recognitionApplicationAtCompletedYear (years : Nat) :
    recognitionApplicationRequired true years ↔ 1 ≤ years := by
  simp [recognitionApplicationRequired]

example : recognitionApplicationRequired true 1 := by
  unfold recognitionApplicationRequired
  decide
example : ¬ recognitionApplicationRequired true 0 := by
  unfold recognitionApplicationRequired
  decide
example : ¬ recognitionApplicationRequired false 2 := by
  unfold recognitionApplicationRequired
  decide

end LocalLaw.«天津市».«天津新技术产业园区管理条例»
