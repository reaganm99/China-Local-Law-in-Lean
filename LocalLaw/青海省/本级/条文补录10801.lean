import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_34be0b939556_2 : Rule :=
  ⟨"34be0b939556_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_34be0b939556_2 (e : Evidence) :
    review check_34be0b939556_2 e = .fits ↔ e.key = check_34be0b939556_2.key ∧ validName check_34be0b939556_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_34be0b939556_2.category = .yes ∧
      e.testFact e.objectId check_34be0b939556_2.qualifier = .yes :=
  fits_iff check_34be0b939556_2 e
example : tests check_34be0b939556_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
