import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十条（节选）　常务委员会作出的地方性法规、自治条例和单行条例解释同地方性法规、自治条例和单行条例具有同等效力。
解释与相应法规同等效力
-/
-- 以原条指定主体作出的同一法规解释为前提，比较效力类别的编号，不把解释和原文内容等同。
def interpretationParity_da16ed88b4cb_70 (authorized : Bool) (instrument : String) (interpretationRank originalRank : Nat) : Bool :=
  authorized && (instrument == "地方性法规" || instrument == "自治条例" || instrument == "单行条例") && interpretationRank == originalRank
theorem rule_da16ed88b4cb_70 : interpretationParity_da16ed88b4cb_70 true "地方性法规" 2 2 = true ∧ interpretationParity_da16ed88b4cb_70 true "单行条例" 3 4 = false := by decide
example : interpretationParity_da16ed88b4cb_70 true "地方性法规" 2 2 = true := by decide
example : interpretationParity_da16ed88b4cb_70 true "自治条例" 3 3 = true := by decide
example : interpretationParity_da16ed88b4cb_70 true "单行条例" 3 4 = false := by decide
example : interpretationParity_da16ed88b4cb_70 false "自治条例" 3 3 = false := by decide
example : interpretationParity_da16ed88b4cb_70 true "其他" 2 2 = false := by decide

end LocalLaw.Supplement
