import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三条（节选）　道路临时停车泊位是指依法在城市道路范围内统一施划、供社会公众机动车临时停放的场所。
同版术语与属类核对
-/
def check_7ffe1730425c_3 : Rule :=
  ⟨"7ffe1730425c_3", "道路临时停车泊位", none, "依法在城市道路范围内统一施划、供社会公众机动车临时停放", "场所"⟩
theorem rule_7ffe1730425c_3 (e : Evidence) :
    review check_7ffe1730425c_3 e = .fits ↔ e.key = check_7ffe1730425c_3.key ∧ validName check_7ffe1730425c_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_7ffe1730425c_3.category = .yes ∧
      e.testFact e.objectId check_7ffe1730425c_3.qualifier = .yes :=
  fits_iff check_7ffe1730425c_3 e
example : tests check_7ffe1730425c_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
