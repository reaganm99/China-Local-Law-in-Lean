import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十四条（节选）　公共停车场，是指在城市道路外，供社会公众停放车辆的场所。
同版术语与属类核对
-/
def check_945a181b61ed_34 : Rule :=
  ⟨"945a181b61ed_34", "公共停车场", none, "在城市道路外，供社会公众停放车辆", "场所"⟩
theorem rule_945a181b61ed_34 (e : Evidence) :
    review check_945a181b61ed_34 e = .fits ↔ e.key = check_945a181b61ed_34.key ∧ validName check_945a181b61ed_34 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_945a181b61ed_34.category = .yes ∧
      e.testFact e.objectId check_945a181b61ed_34.qualifier = .yes :=
  fits_iff check_945a181b61ed_34 e
example : tests check_945a181b61ed_34 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
