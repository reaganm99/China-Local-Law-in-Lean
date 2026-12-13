import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十八条（节选）　本条例所称热源单位，是指为供热单位提供热能的单位。
同版术语与属类核对
-/
def check_f0c5a083d1f8_48 : Rule :=
  ⟨"f0c5a083d1f8_48", "热源单位", none, "为供热单位提供热能", "单位"⟩
theorem rule_f0c5a083d1f8_48 (e : Evidence) :
    review check_f0c5a083d1f8_48 e = .fits ↔ e.key = check_f0c5a083d1f8_48.key ∧ validName check_f0c5a083d1f8_48 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f0c5a083d1f8_48.category = .yes ∧
      e.testFact e.objectId check_f0c5a083d1f8_48.qualifier = .yes :=
  fits_iff check_f0c5a083d1f8_48 e
example : tests check_f0c5a083d1f8_48 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十八条（节选）　本条例所称中等规模以上学校是指幼儿园学生人数100人以上、其他学校在校生人数500人以上规模的学校。
同版术语与属类核对
-/
def check_a968ed3179a0_48 : Rule :=
  ⟨"a968ed3179a0_48", "中等规模以上学校", none, "幼儿园学生人数100人以上、其他学校在校生人数500人以上规模", "学校"⟩
theorem rule_a968ed3179a0_48 (e : Evidence) :
    review check_a968ed3179a0_48 e = .fits ↔ e.key = check_a968ed3179a0_48.key ∧ validName check_a968ed3179a0_48 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a968ed3179a0_48.category = .yes ∧
      e.testFact e.objectId check_a968ed3179a0_48.qualifier = .yes :=
  fits_iff check_a968ed3179a0_48 e
example : tests check_a968ed3179a0_48 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
