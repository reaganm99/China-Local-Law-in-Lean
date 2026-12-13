import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第三条（节选）　公共停车场是指在城市道路外，为不特定对象提供停车服务的场所。
同版术语与属类核对
-/
def check_a13915b9f595_3 : Rule :=
  ⟨"a13915b9f595_3", "公共停车场", none, "在城市道路外，为不特定对象提供停车服务", "场所"⟩
theorem rule_a13915b9f595_3 (e : Evidence) :
    review check_a13915b9f595_3 e = .fits ↔ e.key = check_a13915b9f595_3.key ∧ validName check_a13915b9f595_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a13915b9f595_3.category = .yes ∧
      e.testFact e.objectId check_a13915b9f595_3.qualifier = .yes :=
  fits_iff check_a13915b9f595_3 e
example : tests check_a13915b9f595_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三条（节选）　本条例所称生活垃圾分类，是指按照生活垃圾的成分、属性、利用价值、处理方式及对环境的影响，将生活垃圾划分成若干种类，实行分类投放、分类收集、分类运输和分类处置的行为。
同版术语与属类核对
-/
def check_37a5d2476fb6_3 : Rule :=
  ⟨"37a5d2476fb6_3", "生活垃圾分类", none, "按照生活垃圾的成分、属性、利用价值、处理方式及对环境的影响，将生活垃圾划分成若干种类，实行分类投放、分类收集、分类运输和分类处置", "行为"⟩
theorem rule_37a5d2476fb6_3 (e : Evidence) :
    review check_37a5d2476fb6_3 e = .fits ↔ e.key = check_37a5d2476fb6_3.key ∧ validName check_37a5d2476fb6_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_37a5d2476fb6_3.category = .yes ∧
      e.testFact e.objectId check_37a5d2476fb6_3.qualifier = .yes :=
  fits_iff check_37a5d2476fb6_3 e
example : tests check_37a5d2476fb6_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第三条（节选）　本条例所称肉品管理，是指对畜禽屠宰，畜禽肉品生产、加工、贮存、运输、销售等经营活动的管理。
同版术语与属类核对
-/
def check_d77b6c85b624_3 : Rule :=
  ⟨"d77b6c85b624_3", "肉品管理", none, "对畜禽屠宰，畜禽肉品生产、加工、贮存、运输、销售等经营活动", "管理"⟩
theorem rule_d77b6c85b624_3 (e : Evidence) :
    review check_d77b6c85b624_3 e = .fits ↔ e.key = check_d77b6c85b624_3.key ∧ validName check_d77b6c85b624_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d77b6c85b624_3.category = .yes ∧
      e.testFact e.objectId check_d77b6c85b624_3.qualifier = .yes :=
  fits_iff check_d77b6c85b624_3 e
example : tests check_d77b6c85b624_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
