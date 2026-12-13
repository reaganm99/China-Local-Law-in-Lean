import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第十八条（节选）　经营性人力资源服务机构是指依法设立的从事人力资源服务经营活动的机构。
同版术语与属类核对
-/
def check_be873c80843f_18 : Rule :=
  ⟨"be873c80843f_18", "经营性人力资源服务机构", none, "依法设立的从事人力资源服务经营活动", "机构"⟩
theorem rule_be873c80843f_18 (e : Evidence) :
    review check_be873c80843f_18 e = .fits ↔ e.key = check_be873c80843f_18.key ∧ validName check_be873c80843f_18 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_be873c80843f_18.category = .yes ∧
      e.testFact e.objectId check_be873c80843f_18.qualifier = .yes :=
  fits_iff check_be873c80843f_18 e
example : tests check_be873c80843f_18 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第二条（节选）　本条例所称流动人口，是指离开户籍所在地进入本自治区和在本自治区行政区域内跨县（区）行政区域居住的公民。
同版术语与属类核对
-/
def check_485bb695aa8b_2 : Rule :=
  ⟨"485bb695aa8b_2", "流动人口", none, "离开户籍所在地进入本自治区和在本自治区行政区域内跨县（区）行政区域居住", "公民"⟩
theorem rule_485bb695aa8b_2 (e : Evidence) :
    review check_485bb695aa8b_2 e = .fits ↔ e.key = check_485bb695aa8b_2.key ∧ validName check_485bb695aa8b_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_485bb695aa8b_2.category = .yes ∧
      e.testFact e.objectId check_485bb695aa8b_2.qualifier = .yes :=
  fits_iff check_485bb695aa8b_2 e
example : tests check_485bb695aa8b_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
