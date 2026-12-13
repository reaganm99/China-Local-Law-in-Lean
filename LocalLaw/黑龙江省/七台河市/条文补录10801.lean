import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第三十八条（节选）　本条例所称古树名木，是指树龄在一百年以上的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义的树木。
同版术语与属类核对
-/
def check_3394170469fc_38 : Rule :=
  ⟨"3394170469fc_38", "古树名木", none, "树龄在一百年以上的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义", "树木"⟩
theorem rule_3394170469fc_38 (e : Evidence) :
    review check_3394170469fc_38 e = .fits ↔ e.key = check_3394170469fc_38.key ∧ validName check_3394170469fc_38 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3394170469fc_38.category = .yes ∧
      e.testFact e.objectId check_3394170469fc_38.qualifier = .yes :=
  fits_iff check_3394170469fc_38 e
example : tests check_3394170469fc_38 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
