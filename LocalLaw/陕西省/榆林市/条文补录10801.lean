import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三条（节选）　临时停车场，是指利用闲置空地设置或者为举办大型群众性活动设置的临时停放机动车的场所。
同版术语与属类核对
-/
def check_1e93dbdc540a_3 : Rule :=
  ⟨"1e93dbdc540a_3", "临时停车场", none, "利用闲置空地设置或者为举办大型群众性活动设置的临时停放机动车", "场所"⟩
theorem rule_1e93dbdc540a_3 (e : Evidence) :
    review check_1e93dbdc540a_3 e = .fits ↔ e.key = check_1e93dbdc540a_3.key ∧ validName check_1e93dbdc540a_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1e93dbdc540a_3.category = .yes ∧
      e.testFact e.objectId check_1e93dbdc540a_3.qualifier = .yes :=
  fits_iff check_1e93dbdc540a_3 e
example : tests check_1e93dbdc540a_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
