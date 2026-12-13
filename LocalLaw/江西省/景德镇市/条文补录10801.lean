import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二条（节选）　本条例所称城市山体保护，是指依照相关法律法规，采取规划、管理、修复等综合措施，防止或者减轻人为活动和自然因素对城市山体及其生态的破坏，保持城市山体自然景观和生态功能的活动。
同版术语与属类核对
-/
def check_01a0ac92ed24_2 : Rule :=
  ⟨"01a0ac92ed24_2", "城市山体保护", none, "依照相关法律法规，采取规划、管理、修复等综合措施，防止或者减轻人为活动和自然因素对城市山体及其生态的破坏，保持城市山体自然景观和生态功能", "活动"⟩
theorem rule_01a0ac92ed24_2 (e : Evidence) :
    review check_01a0ac92ed24_2 e = .fits ↔ e.key = check_01a0ac92ed24_2.key ∧ validName check_01a0ac92ed24_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_01a0ac92ed24_2.category = .yes ∧
      e.testFact e.objectId check_01a0ac92ed24_2.qualifier = .yes :=
  fits_iff check_01a0ac92ed24_2 e
example : tests check_01a0ac92ed24_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
