import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第二十四条（节选）　关联企业，是指与其他企业之间存在直接或间接控制关系或者重大影响关系的企业。
同版术语与属类核对
-/
def check_a99f6600d799_24 : Rule :=
  ⟨"a99f6600d799_24", "关联企业", none, "与其他企业之间存在直接或间接控制关系或者重大影响关系", "企业"⟩
theorem rule_a99f6600d799_24 (e : Evidence) :
    review check_a99f6600d799_24 e = .fits ↔ e.key = check_a99f6600d799_24.key ∧ validName check_a99f6600d799_24 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a99f6600d799_24.category = .yes ∧
      e.testFact e.objectId check_a99f6600d799_24.qualifier = .yes :=
  fits_iff check_a99f6600d799_24 e
example : tests check_a99f6600d799_24 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
