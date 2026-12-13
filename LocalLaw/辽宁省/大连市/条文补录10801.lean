import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二条（节选）　本条例所称大连高新技术产业园区（简称高新区），是指由大连市人民政府根据国务院批复以及大连市城市总体规划和高新技术产业发展规划划定的区域。
同版术语及简称与属类核对
-/
def check_6a15cea3ea74_2 : Rule :=
  ⟨"6a15cea3ea74_2", "大连高新技术产业园区", some "高新区", "由大连市人民政府根据国务院批复以及大连市城市总体规划和高新技术产业发展规划划定", "区域"⟩
theorem rule_6a15cea3ea74_2 (e : Evidence) :
    review check_6a15cea3ea74_2 e = .fits ↔ e.key = check_6a15cea3ea74_2.key ∧ validName check_6a15cea3ea74_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_6a15cea3ea74_2.category = .yes ∧
      e.testFact e.objectId check_6a15cea3ea74_2.qualifier = .yes :=
  fits_iff check_6a15cea3ea74_2 e
example : tests check_6a15cea3ea74_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
