import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第四条（节选）　暗夜保护核心区是指以冷湖天文观测基地总体发展规划选址用地几何闭合区域边界向外50公里内的区域。
同版术语与属类核对
-/
def check_96408371ba92_4 : Rule :=
  ⟨"96408371ba92_4", "暗夜保护核心区", none, "以冷湖天文观测基地总体发展规划选址用地几何闭合区域边界向外50公里内", "区域"⟩
theorem rule_96408371ba92_4 (e : Evidence) :
    review check_96408371ba92_4 e = .fits ↔ e.key = check_96408371ba92_4.key ∧ validName check_96408371ba92_4 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_96408371ba92_4.category = .yes ∧
      e.testFact e.objectId check_96408371ba92_4.qualifier = .yes :=
  fits_iff check_96408371ba92_4 e
example : tests check_96408371ba92_4 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
