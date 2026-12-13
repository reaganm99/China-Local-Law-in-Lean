import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第三条（节选）　本条例所称招牌设置，是指商品经营者或者商业服务提供者在经营（办公）地建（构）筑物及其附属设施上，设置用于表示名称、字号、商号的标牌、标志、灯箱、霓虹灯、字体符号等的行为。
同版术语与属类核对
-/
def check_4cf09c1a358b_3 : Rule :=
  ⟨"4cf09c1a358b_3", "招牌设置", none, "商品经营者或者商业服务提供者在经营（办公）地建（构）筑物及其附属设施上，设置用于表示名称、字号、商号的标牌、标志、灯箱、霓虹灯、字体符号等", "行为"⟩
theorem rule_4cf09c1a358b_3 (e : Evidence) :
    review check_4cf09c1a358b_3 e = .fits ↔ e.key = check_4cf09c1a358b_3.key ∧ validName check_4cf09c1a358b_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4cf09c1a358b_3.category = .yes ∧
      e.testFact e.objectId check_4cf09c1a358b_3.qualifier = .yes :=
  fits_iff check_4cf09c1a358b_3 e
example : tests check_4cf09c1a358b_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
