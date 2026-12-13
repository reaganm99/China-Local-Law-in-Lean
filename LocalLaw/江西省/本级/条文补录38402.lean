import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十五条（节选）　本条例施行前登记成立的股份合作企业不具备本条例规定条件的，可继续保留，但应当在自本条例施行之日起两年内达到本条例规定的条件。
先期成立股份合作企业的过渡期
-/
-- 先期成立股份合作企业的过渡期。自条例施行起按核实的整月计，核对两年内达到规定条件。
def transition_05dc7d1961b0_55 (formedEarlier initiallyUnqualified : Bool) (monthsToMeet : Nat) : Bool :=
  formedEarlier && initiallyUnqualified && decide (monthsToMeet ≤ 24)
theorem rule_05dc7d1961b0_55 : transition_05dc7d1961b0_55 true true 24 = true ∧ transition_05dc7d1961b0_55 true true 25 = false := by decide
example : transition_05dc7d1961b0_55 true true 24 = true := by decide
example : transition_05dc7d1961b0_55 true true 25 = false := by decide
example : transition_05dc7d1961b0_55 false true 23 = false := by decide
example : transition_05dc7d1961b0_55 true false 24 = false := by decide

end LocalLaw.Supplement
