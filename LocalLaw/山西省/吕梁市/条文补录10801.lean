import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第十一条（节选）　核心保护区是指古镇黄河岸线以东，锦荣店以南，卧虎山山腰以西，湫水河入黄河口段以北之间的区域。
同版术语与属类核对
-/
def check_f835dac31e6c_11 : Rule :=
  ⟨"f835dac31e6c_11", "核心保护区", none, "古镇黄河岸线以东，锦荣店以南，卧虎山山腰以西，湫水河入黄河口段以北之间", "区域"⟩
theorem rule_f835dac31e6c_11 (e : Evidence) :
    review check_f835dac31e6c_11 e = .fits ↔ e.key = check_f835dac31e6c_11.key ∧ validName check_f835dac31e6c_11 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f835dac31e6c_11.category = .yes ∧
      e.testFact e.objectId check_f835dac31e6c_11.qualifier = .yes :=
  fits_iff check_f835dac31e6c_11 e
example : tests check_f835dac31e6c_11 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
