import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第三条（节选）　道路临时停车泊位，是指在机动车道、非机动车道及人行道沿线区域等地设置的机动车临时停放场所。
同版术语与属类核对
-/
def check_e7e4a3396f0b_3 : Rule :=
  ⟨"e7e4a3396f0b_3", "道路临时停车泊位", none, "在机动车道、非机动车道及人行道沿线区域等地设置", "机动车临时停放场所"⟩
theorem rule_e7e4a3396f0b_3 (e : Evidence) :
    review check_e7e4a3396f0b_3 e = .fits ↔ e.key = check_e7e4a3396f0b_3.key ∧ validName check_e7e4a3396f0b_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e7e4a3396f0b_3.category = .yes ∧
      e.testFact e.objectId check_e7e4a3396f0b_3.qualifier = .yes :=
  fits_iff check_e7e4a3396f0b_3 e
example : tests check_e7e4a3396f0b_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
