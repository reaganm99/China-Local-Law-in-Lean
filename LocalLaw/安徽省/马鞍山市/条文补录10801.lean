import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第三条（节选）　专用停车场，是指为本单位或者本居住区业主提供停放机动车的场所。
同版术语与属类核对
-/
def check_c77c1758e643_3 : Rule :=
  ⟨"c77c1758e643_3", "专用停车场", none, "为本单位或者本居住区业主提供停放机动车", "场所"⟩
theorem rule_c77c1758e643_3 (e : Evidence) :
    review check_c77c1758e643_3 e = .fits ↔ e.key = check_c77c1758e643_3.key ∧ validName check_c77c1758e643_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c77c1758e643_3.category = .yes ∧
      e.testFact e.objectId check_c77c1758e643_3.qualifier = .yes :=
  fits_iff check_c77c1758e643_3 e
example : tests check_c77c1758e643_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
