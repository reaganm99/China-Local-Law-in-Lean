import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第六十条（节选）　本条例所称居家社区养老服务，是指以家庭为基础、城乡社区为依托、社会保障制度为支撑，由政府提供基本公共服务，企业、社会组织提供专业化服务，村民委员会、居民委员会和志愿者等提供公益互助服务组成的社会化养老活动。
同版术语与属类核对
-/
def check_2a31c16b0e0b_60 : Rule :=
  ⟨"2a31c16b0e0b_60", "居家社区养老服务", none, "以家庭为基础、城乡社区为依托、社会保障制度为支撑，由政府提供基本公共服务，企业、社会组织提供专业化服务，村民委员会、居民委员会和志愿者等提供公益互助服务组成", "社会化养老活动"⟩
theorem rule_2a31c16b0e0b_60 (e : Evidence) :
    review check_2a31c16b0e0b_60 e = .fits ↔ e.key = check_2a31c16b0e0b_60.key ∧ validName check_2a31c16b0e0b_60 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2a31c16b0e0b_60.category = .yes ∧
      e.testFact e.objectId check_2a31c16b0e0b_60.qualifier = .yes :=
  fits_iff check_2a31c16b0e0b_60 e
example : tests check_2a31c16b0e0b_60 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
