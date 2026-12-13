import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二条（节选）　本条例所称捐赠人，是指提供捐赠兴办公益事业的华侨。
同版术语与属类核对
-/
def check_0d49b7259674_2 : Rule :=
  ⟨"0d49b7259674_2", "捐赠人", none, "提供捐赠兴办公益事业", "华侨"⟩
theorem rule_0d49b7259674_2 (e : Evidence) :
    review check_0d49b7259674_2 e = .fits ↔ e.key = check_0d49b7259674_2.key ∧ validName check_0d49b7259674_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_0d49b7259674_2.category = .yes ∧
      e.testFact e.objectId check_0d49b7259674_2.qualifier = .yes :=
  fits_iff check_0d49b7259674_2 e
example : tests check_0d49b7259674_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
