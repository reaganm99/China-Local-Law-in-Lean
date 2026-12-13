import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第二十六条（节选）　本条例所称河道采砂行为是指在河道（含水库库区、湖泊）管理范围内采挖砂、石、土等的行为。
同版术语与属类核对
-/
def check_bb723ed03acb_26 : Rule :=
  ⟨"bb723ed03acb_26", "河道采砂行为", none, "在河道（含水库库区、湖泊）管理范围内采挖砂、石、土等", "行为"⟩
theorem rule_bb723ed03acb_26 (e : Evidence) :
    review check_bb723ed03acb_26 e = .fits ↔ e.key = check_bb723ed03acb_26.key ∧ validName check_bb723ed03acb_26 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_bb723ed03acb_26.category = .yes ∧
      e.testFact e.objectId check_bb723ed03acb_26.qualifier = .yes :=
  fits_iff check_bb723ed03acb_26 e
example : tests check_bb723ed03acb_26 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
