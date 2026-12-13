import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第二条（节选）　本规定所称古树后备资源是指树龄在五十年以上不满一百年的树木。
同版术语与属类核对
-/
def check_a93356ec1a65_2 : Rule :=
  ⟨"a93356ec1a65_2", "古树后备资源", none, "树龄在五十年以上不满一百年", "树木"⟩
theorem rule_a93356ec1a65_2 (e : Evidence) :
    review check_a93356ec1a65_2 e = .fits ↔ e.key = check_a93356ec1a65_2.key ∧ validName check_a93356ec1a65_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a93356ec1a65_2.category = .yes ∧
      e.testFact e.objectId check_a93356ec1a65_2.qualifier = .yes :=
  fits_iff check_a93356ec1a65_2 e
example : tests check_a93356ec1a65_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三条（节选）　本条例所称居家和社区养老服务，是指以家庭为基础、社区和村为依托、社会保障制度为支撑，为老年人提供的由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织互助服务和志愿者公益服务共同组成的养老服务。
同版术语与属类核对
-/
def check_00a3dc253861_3 : Rule :=
  ⟨"00a3dc253861_3", "居家和社区养老服务", none, "以家庭为基础、社区和村为依托、社会保障制度为支撑，为老年人提供的由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织互助服务和志愿者公益服务共同组成", "养老服务"⟩
theorem rule_00a3dc253861_3 (e : Evidence) :
    review check_00a3dc253861_3 e = .fits ↔ e.key = check_00a3dc253861_3.key ∧ validName check_00a3dc253861_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_00a3dc253861_3.category = .yes ∧
      e.testFact e.objectId check_00a3dc253861_3.qualifier = .yes :=
  fits_iff check_00a3dc253861_3 e
example : tests check_00a3dc253861_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
