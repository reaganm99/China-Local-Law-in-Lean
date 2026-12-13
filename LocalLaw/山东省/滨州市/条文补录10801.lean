import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第三条（节选）　本条例所称网格员，是指在网格中从事服务管理的工作人员。
同版术语与属类核对
-/
def check_bdce0a67b747_3 : Rule :=
  ⟨"bdce0a67b747_3", "网格员", none, "在网格中从事服务管理", "工作人员"⟩
theorem rule_bdce0a67b747_3 (e : Evidence) :
    review check_bdce0a67b747_3 e = .fits ↔ e.key = check_bdce0a67b747_3.key ∧ validName check_bdce0a67b747_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_bdce0a67b747_3.category = .yes ∧
      e.testFact e.objectId check_bdce0a67b747_3.qualifier = .yes :=
  fits_iff check_bdce0a67b747_3 e
example : tests check_bdce0a67b747_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
