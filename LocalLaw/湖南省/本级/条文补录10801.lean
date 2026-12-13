import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第二条（节选）　本条例所称体育经营活动，是指以营利为目的、以体育项目为内容的经营活动。
同版术语与属类核对
-/
def check_673dbdadd69f_2 : Rule :=
  ⟨"673dbdadd69f_2", "体育经营活动", none, "以营利为目的、以体育项目为内容", "经营活动"⟩
theorem rule_673dbdadd69f_2 (e : Evidence) :
    review check_673dbdadd69f_2 e = .fits ↔ e.key = check_673dbdadd69f_2.key ∧ validName check_673dbdadd69f_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_673dbdadd69f_2.category = .yes ∧
      e.testFact e.objectId check_673dbdadd69f_2.qualifier = .yes :=
  fits_iff check_673dbdadd69f_2 e
example : tests check_673dbdadd69f_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_b1fc0502039e_2 : Rule :=
  ⟨"b1fc0502039e_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_b1fc0502039e_2 (e : Evidence) :
    review check_b1fc0502039e_2 e = .fits ↔ e.key = check_b1fc0502039e_2.key ∧ validName check_b1fc0502039e_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_b1fc0502039e_2.category = .yes ∧
      e.testFact e.objectId check_b1fc0502039e_2.qualifier = .yes :=
  fits_iff check_b1fc0502039e_2 e
example : tests check_b1fc0502039e_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第三十九条（节选）　本条例所称机场地区，是指根据城乡规划确定的机场专用区域。
同版术语与属类核对
-/
def check_98fe292538e0_39 : Rule :=
  ⟨"98fe292538e0_39", "机场地区", none, "根据城乡规划确定", "机场专用区域"⟩
theorem rule_98fe292538e0_39 (e : Evidence) :
    review check_98fe292538e0_39 e = .fits ↔ e.key = check_98fe292538e0_39.key ∧ validName check_98fe292538e0_39 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_98fe292538e0_39.category = .yes ∧
      e.testFact e.objectId check_98fe292538e0_39.qualifier = .yes :=
  fits_iff check_98fe292538e0_39 e
example : tests check_98fe292538e0_39 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第二条（节选）　本条例所称长株潭生态绿心（以下简称绿心），是指长沙市、株洲市、湘潭市三市之间的城际生态保护区域。
同版术语及简称与属类核对
-/
def check_a82c2c0dc2e1_2 : Rule :=
  ⟨"a82c2c0dc2e1_2", "长株潭生态绿心", some "绿心", "长沙市、株洲市、湘潭市三市之间", "城际生态保护区域"⟩
theorem rule_a82c2c0dc2e1_2 (e : Evidence) :
    review check_a82c2c0dc2e1_2 e = .fits ↔ e.key = check_a82c2c0dc2e1_2.key ∧ validName check_a82c2c0dc2e1_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a82c2c0dc2e1_2.category = .yes ∧
      e.testFact e.objectId check_a82c2c0dc2e1_2.qualifier = .yes :=
  fits_iff check_a82c2c0dc2e1_2 e
example : tests check_a82c2c0dc2e1_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
