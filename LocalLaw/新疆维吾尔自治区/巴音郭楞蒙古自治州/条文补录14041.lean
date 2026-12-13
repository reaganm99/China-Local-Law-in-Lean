import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二条（节选）　本条例所称开都河流域（以下简称流域），是指自治州行政区域内开都河干支流及其他汇入博斯腾湖的各河流水系流经的区域。
同版术语及简称与属类核对
-/
def check_573fad5025a7_2 : Rule :=
  ⟨"573fad5025a7_2", "开都河流域", some "流域", "自治州行政区域内开都河干支流及其他汇入博斯腾湖的各河流水系流经", "区域"⟩
theorem rule_573fad5025a7_2 (e : Evidence) :
    review check_573fad5025a7_2 e = .fits ↔ e.key = check_573fad5025a7_2.key ∧ validName check_573fad5025a7_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_573fad5025a7_2.category = .yes ∧
      e.testFact e.objectId check_573fad5025a7_2.qualifier = .yes :=
  fits_iff check_573fad5025a7_2 e
example : tests check_573fad5025a7_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
