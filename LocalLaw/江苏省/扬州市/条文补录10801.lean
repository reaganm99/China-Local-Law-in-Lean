import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十八条（节选）　本条例所称产教融合型企业，是指深度参与产教融合、校企合作，在职业学校、高等学校办学和深化改革中发挥重要主体作用，行为规范、成效显著，创造较大社会价值，对提升技术技能人才培养质量，增强吸引力和竞争力，具有较强带动引领示范效应的企业。
同版术语与属类核对
-/
def check_ff80da77009e_28 : Rule :=
  ⟨"ff80da77009e_28", "产教融合型企业", none, "深度参与产教融合、校企合作，在职业学校、高等学校办学和深化改革中发挥重要主体作用，行为规范、成效显著，创造较大社会价值，对提升技术技能人才培养质量，增强吸引力和竞争力，具有较强带动引领示范效应", "企业"⟩
theorem rule_ff80da77009e_28 (e : Evidence) :
    review check_ff80da77009e_28 e = .fits ↔ e.key = check_ff80da77009e_28.key ∧ validName check_ff80da77009e_28 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_ff80da77009e_28.category = .yes ∧
      e.testFact e.objectId check_ff80da77009e_28.qualifier = .yes :=
  fits_iff check_ff80da77009e_28 e
example : tests check_ff80da77009e_28 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第三条（节选）　公共停车场，是指面向社会开放，供社会公众机动车停放的场所。
同版术语与属类核对
-/
def check_0512061ac914_3 : Rule :=
  ⟨"0512061ac914_3", "公共停车场", none, "面向社会开放，供社会公众机动车停放", "场所"⟩
theorem rule_0512061ac914_3 (e : Evidence) :
    review check_0512061ac914_3 e = .fits ↔ e.key = check_0512061ac914_3.key ∧ validName check_0512061ac914_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_0512061ac914_3.category = .yes ∧
      e.testFact e.objectId check_0512061ac914_3.qualifier = .yes :=
  fits_iff check_0512061ac914_3 e
example : tests check_0512061ac914_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
