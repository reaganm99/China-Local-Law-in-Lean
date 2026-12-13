import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第三条（节选）　本条例所称山体保护，是指采取综合措施，避免或者减轻人为活动对山体以及山体资源的破坏，维护山体的地质地貌、自然景观、人文景观，恢复自然生态的行为。
同版术语与属类核对
-/
def check_d1635d5953e7_3 : Rule :=
  ⟨"d1635d5953e7_3", "山体保护", none, "采取综合措施，避免或者减轻人为活动对山体以及山体资源的破坏，维护山体的地质地貌、自然景观、人文景观，恢复自然生态", "行为"⟩
theorem rule_d1635d5953e7_3 (e : Evidence) :
    review check_d1635d5953e7_3 e = .fits ↔ e.key = check_d1635d5953e7_3.key ∧ validName check_d1635d5953e7_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d1635d5953e7_3.category = .yes ∧
      e.testFact e.objectId check_d1635d5953e7_3.qualifier = .yes :=
  fits_iff check_d1635d5953e7_3 e
example : tests check_d1635d5953e7_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
