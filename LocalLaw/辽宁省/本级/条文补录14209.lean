import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第八十三条（节选）　特困老年人，是指无劳动能力、无生活来源且无法定赡养、扶养义务人，或者其法定赡养、扶养义务人无赡养、扶养能力的老年人。
同版术语与属类核对
-/
def check_a83ad8cdf931_83 : Rule :=
  ⟨"a83ad8cdf931_83", "特困老年人", none, "无劳动能力、无生活来源且无法定赡养、扶养义务人，或者其法定赡养、扶养义务人无赡养、扶养能力", "老年人"⟩
theorem rule_a83ad8cdf931_83 (e : Evidence) :
    review check_a83ad8cdf931_83 e = .fits ↔ e.key = check_a83ad8cdf931_83.key ∧ validName check_a83ad8cdf931_83 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a83ad8cdf931_83.category = .yes ∧
      e.testFact e.objectId check_a83ad8cdf931_83.qualifier = .yes :=
  fits_iff check_a83ad8cdf931_83 e
example : tests check_a83ad8cdf931_83 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
