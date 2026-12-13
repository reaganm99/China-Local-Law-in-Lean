import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第四十八条（节选）　公园绿地是指向公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿化用地。
同版术语与属类核对
-/
def check_6bf7c35e6774_48 : Rule :=
  ⟨"6bf7c35e6774_48", "公园绿地", none, "向公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用", "绿化用地"⟩
theorem rule_6bf7c35e6774_48 (e : Evidence) :
    review check_6bf7c35e6774_48 e = .fits ↔ e.key = check_6bf7c35e6774_48.key ∧ validName check_6bf7c35e6774_48 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_6bf7c35e6774_48.category = .yes ∧
      e.testFact e.objectId check_6bf7c35e6774_48.qualifier = .yes :=
  fits_iff check_6bf7c35e6774_48 e
example : tests check_6bf7c35e6774_48 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
