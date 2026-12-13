import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第三条（节选）　临时停车泊位，是指依法在城市道路范围内统一施划、为公众提供机动车临时停放服务的场所。
同版术语与属类核对
-/
def check_91f42dcfaf89_3 : Rule :=
  ⟨"91f42dcfaf89_3", "临时停车泊位", none, "依法在城市道路范围内统一施划、为公众提供机动车临时停放服务", "场所"⟩
theorem rule_91f42dcfaf89_3 (e : Evidence) :
    review check_91f42dcfaf89_3 e = .fits ↔ e.key = check_91f42dcfaf89_3.key ∧ validName check_91f42dcfaf89_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_91f42dcfaf89_3.category = .yes ∧
      e.testFact e.objectId check_91f42dcfaf89_3.qualifier = .yes :=
  fits_iff check_91f42dcfaf89_3 e
example : tests check_91f42dcfaf89_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
