import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第三条（节选）　公共停车场，是指在城市道路外，供社会公众停放车辆的场所。
同版术语与属类核对
-/
def check_a19eb95e29a2_3 : Rule :=
  ⟨"a19eb95e29a2_3", "公共停车场", none, "在城市道路外，供社会公众停放车辆", "场所"⟩
theorem rule_a19eb95e29a2_3 (e : Evidence) :
    review check_a19eb95e29a2_3 e = .fits ↔ e.key = check_a19eb95e29a2_3.key ∧ validName check_a19eb95e29a2_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a19eb95e29a2_3.category = .yes ∧
      e.testFact e.objectId check_a19eb95e29a2_3.qualifier = .yes :=
  fits_iff check_a19eb95e29a2_3 e
example : tests check_a19eb95e29a2_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
