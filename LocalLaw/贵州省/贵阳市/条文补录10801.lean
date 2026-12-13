import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第二条（节选）　专用停车场，是指为特定对象提供停车服务的场所。
同版术语与属类核对
-/
def check_c803c10c221d_2 : Rule :=
  ⟨"c803c10c221d_2", "专用停车场", none, "为特定对象提供停车服务", "场所"⟩
theorem rule_c803c10c221d_2 (e : Evidence) :
    review check_c803c10c221d_2 e = .fits ↔ e.key = check_c803c10c221d_2.key ∧ validName check_c803c10c221d_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c803c10c221d_2.category = .yes ∧
      e.testFact e.objectId check_c803c10c221d_2.qualifier = .yes :=
  fits_iff check_c803c10c221d_2 e
example : tests check_c803c10c221d_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
