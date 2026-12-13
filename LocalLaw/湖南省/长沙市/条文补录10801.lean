import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十二条（节选）　历史文化风貌保护区是指不可移动文物、历史建筑等历史遗存相对集中，能够反映一定时期长沙历史文化风貌的城市区域。
同版术语与属类核对
-/
def check_8cd18d6a2722_12 : Rule :=
  ⟨"8cd18d6a2722_12", "历史文化风貌保护区", none, "不可移动文物、历史建筑等历史遗存相对集中，能够反映一定时期长沙历史文化风貌", "城市区域"⟩
theorem rule_8cd18d6a2722_12 (e : Evidence) :
    review check_8cd18d6a2722_12 e = .fits ↔ e.key = check_8cd18d6a2722_12.key ∧ validName check_8cd18d6a2722_12 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8cd18d6a2722_12.category = .yes ∧
      e.testFact e.objectId check_8cd18d6a2722_12.qualifier = .yes :=
  fits_iff check_8cd18d6a2722_12 e
example : tests check_8cd18d6a2722_12 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
