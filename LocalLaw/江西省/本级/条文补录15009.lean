import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第三条（节选）　重要湿地，是指列入国际重要湿地、国家重要湿地和省重要湿地名录的湿地。
同版术语与属类核对
-/
def check_017f367cf7cb_3 : Rule :=
  ⟨"017f367cf7cb_3", "重要湿地", none, "列入国际重要湿地、国家重要湿地和省重要湿地名录", "湿地"⟩
theorem rule_017f367cf7cb_3 (e : Evidence) :
    review check_017f367cf7cb_3 e = .fits ↔ e.key = check_017f367cf7cb_3.key ∧ validName check_017f367cf7cb_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_017f367cf7cb_3.category = .yes ∧
      e.testFact e.objectId check_017f367cf7cb_3.qualifier = .yes :=
  fits_iff check_017f367cf7cb_3 e
example : tests check_017f367cf7cb_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
