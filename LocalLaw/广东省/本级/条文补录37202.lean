import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第二十七条（节选）　封山育林期满，封山育林成果归属林地经营使用权人所有，法律另有规定或者当事人另有约定的除外。
封山育林成果的默认归属
-/
-- 核对封山育林期满后的一般归属。两类例外的具体权属另定。
def forestResult_5507fd7bc510_27 (termEnded legalException agreedException : Bool) (rightHolder claimant : Nat) : Bool :=
  termEnded && !legalException && !agreedException && rightHolder == claimant
theorem rule_5507fd7bc510_27 : forestResult_5507fd7bc510_27 true false false 7 7 = true ∧ forestResult_5507fd7bc510_27 true true false 7 7 = false := by decide
example : forestResult_5507fd7bc510_27 true false false 7 7 = true := by decide
example : forestResult_5507fd7bc510_27 true true false 7 7 = false := by decide
example : forestResult_5507fd7bc510_27 true false true 7 7 = false := by decide
example : forestResult_5507fd7bc510_27 true false false 7 8 = false := by decide
example : forestResult_5507fd7bc510_27 false false false 7 7 = false := by decide

end LocalLaw.Supplement
