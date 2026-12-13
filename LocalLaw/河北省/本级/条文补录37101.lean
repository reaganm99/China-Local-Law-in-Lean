import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十九条（节选）　地方性法规、自治条例、单行条例的解释同地方性法规、自治条例、单行条例具有同等效力。
解释与相应法规同等效力
-/
-- 以原条指定主体作出的同一法规解释为前提，比较效力类别的编号，不把解释和原文内容等同。
def interpretationParity_acb76ce5812d_69 (authorized : Bool) (instrument : String) (interpretationRank originalRank : Nat) : Bool :=
  authorized && (instrument == "地方性法规" || instrument == "自治条例" || instrument == "单行条例") && interpretationRank == originalRank
theorem rule_acb76ce5812d_69 : interpretationParity_acb76ce5812d_69 true "地方性法规" 2 2 = true ∧ interpretationParity_acb76ce5812d_69 true "单行条例" 3 4 = false := by decide
example : interpretationParity_acb76ce5812d_69 true "地方性法规" 2 2 = true := by decide
example : interpretationParity_acb76ce5812d_69 true "自治条例" 3 3 = true := by decide
example : interpretationParity_acb76ce5812d_69 true "单行条例" 3 4 = false := by decide
example : interpretationParity_acb76ce5812d_69 false "自治条例" 3 3 = false := by decide
example : interpretationParity_acb76ce5812d_69 true "其他" 2 2 = false := by decide

end LocalLaw.Supplement
