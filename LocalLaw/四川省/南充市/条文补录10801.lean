import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三十六条（节选）　本条例所称绿线，是指各类绿地范围的控制线。
同版术语与属类核对
-/
def check_76e0923632b9_36 : Rule :=
  ⟨"76e0923632b9_36", "绿线", none, "各类绿地范围", "控制线"⟩
theorem rule_76e0923632b9_36 (e : Evidence) :
    review check_76e0923632b9_36 e = .fits ↔ e.key = check_76e0923632b9_36.key ∧ validName check_76e0923632b9_36 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_76e0923632b9_36.category = .yes ∧
      e.testFact e.objectId check_76e0923632b9_36.qualifier = .yes :=
  fits_iff check_76e0923632b9_36 e
example : tests check_76e0923632b9_36 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
