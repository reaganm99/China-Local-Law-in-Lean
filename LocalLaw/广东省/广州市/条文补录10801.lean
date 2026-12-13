import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第二条（节选）　本条例所称森林公园，是指以森林资源为基础，以森林生态环境为主体，自然景观集中，可供游览、科普教育等活动的场所。
同版术语与属类核对
-/
def check_0b64f3448075_2 : Rule :=
  ⟨"0b64f3448075_2", "森林公园", none, "以森林资源为基础，以森林生态环境为主体，自然景观集中，可供游览、科普教育等活动", "场所"⟩
theorem rule_0b64f3448075_2 (e : Evidence) :
    review check_0b64f3448075_2 e = .fits ↔ e.key = check_0b64f3448075_2.key ∧ validName check_0b64f3448075_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_0b64f3448075_2.category = .yes ∧
      e.testFact e.objectId check_0b64f3448075_2.qualifier = .yes :=
  fits_iff check_0b64f3448075_2 e
example : tests check_0b64f3448075_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
