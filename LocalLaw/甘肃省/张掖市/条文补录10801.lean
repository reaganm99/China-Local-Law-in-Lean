import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十七条（节选）　电动车是指以电力装置驱动的二轮、三轮、四轮及以上车轮的车辆。
同版术语与属类核对
-/
def check_36941edfa4e5_37 : Rule :=
  ⟨"36941edfa4e5_37", "电动车", none, "以电力装置驱动的二轮、三轮、四轮及以上车轮", "车辆"⟩
theorem rule_36941edfa4e5_37 (e : Evidence) :
    review check_36941edfa4e5_37 e = .fits ↔ e.key = check_36941edfa4e5_37.key ∧ validName check_36941edfa4e5_37 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_36941edfa4e5_37.category = .yes ∧
      e.testFact e.objectId check_36941edfa4e5_37.qualifier = .yes :=
  fits_iff check_36941edfa4e5_37 e
example : tests check_36941edfa4e5_37 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
