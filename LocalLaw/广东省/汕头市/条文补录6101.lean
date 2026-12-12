import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十七条（节选）　法规草案起草过程中，设定行政许可、行政强制、行政收费或者涉及下列重大利益调整事项的，应当依法举行论证会、听证会或者以其他方式公开听取有关方面的意见和建议：（一）涉及自然人、法人和非法人组织间权利义务关系重大调整的；（二）涉及社会公众普遍关注的热点难点问题和经济社会发展遇到的突出矛盾的；
列举前两项分别核对
-/
def check_93fd6904b1ab_17 : Rule :=
  ⟨"法规草案起草过程中，设定行政许可、行政强制、行政收费或者涉及下列重大利益调整事项的，应当依法举行论证会、听证会或者以其他方式公开听取有关方面的意见和建议", .must, "涉及自然人、法人和非法人组织间权利义务关系重大调整的", "涉及社会公众普遍关注的热点难点问题和经济社会发展遇到的突出矛盾的"⟩
theorem rule_93fd6904b1ab_17 (e : Evidence) (i : Position) :
    review check_93fd6904b1ab_17 e i = .fulfilled ↔
    e.applies check_93fd6904b1ab_17 i (words check_93fd6904b1ab_17 i) = .yes ∧
    e.fact check_93fd6904b1ab_17 i (words check_93fd6904b1ab_17 i) = .yes :=
  positive_iff check_93fd6904b1ab_17 e i
example : tests check_93fd6904b1ab_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十八条（节选）　法规草案的说明，其内容包括：（一）立法目的和法律依据；（二）立法的必要性、可行性和起草过程；
列举前两项归类核对
-/
def check_93fd6904b1ab_28 : Rule :=
  ⟨"法规草案的说明，其内容包括", .member, "立法目的和法律依据", "立法的必要性、可行性和起草过程"⟩
theorem rule_93fd6904b1ab_28 (e : Evidence) (i : Position) :
    review check_93fd6904b1ab_28 e i = .listed ↔
    e.applies check_93fd6904b1ab_28 i (words check_93fd6904b1ab_28 i) = .yes ∧
    e.fact check_93fd6904b1ab_28 i (words check_93fd6904b1ab_28 i) = .yes :=
  positive_iff check_93fd6904b1ab_28 e i
example : tests check_93fd6904b1ab_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十九条（节选）　专项基金的来源主要包括：（一）政府资助；（二）社会捐赠；
列举前两项归类核对
-/
def check_5c67d4ab7ea2_29 : Rule :=
  ⟨"专项基金的来源主要包括", .member, "政府资助", "社会捐赠"⟩
theorem rule_5c67d4ab7ea2_29 (e : Evidence) (i : Position) :
    review check_5c67d4ab7ea2_29 e i = .listed ↔
    e.applies check_5c67d4ab7ea2_29 i (words check_5c67d4ab7ea2_29 i) = .yes ∧
    e.fact check_5c67d4ab7ea2_29 i (words check_5c67d4ab7ea2_29 i) = .yes :=
  positive_iff check_5c67d4ab7ea2_29 e i
example : tests check_5c67d4ab7ea2_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第三条（节选）　本条例所称窃电行为包括：（一）在供电企业或者其他人的供电、用电设施上擅自接线用电的；（二）绕越法定的用电计量装置用电的；
列举前两项归类核对
-/
def check_a2babab9d3f5_3 : Rule :=
  ⟨"本条例所称窃电行为包括", .member, "在供电企业或者其他人的供电、用电设施上擅自接线用电的", "绕越法定的用电计量装置用电的"⟩
theorem rule_a2babab9d3f5_3 (e : Evidence) (i : Position) :
    review check_a2babab9d3f5_3 e i = .listed ↔
    e.applies check_a2babab9d3f5_3 i (words check_a2babab9d3f5_3 i) = .yes ∧
    e.fact check_a2babab9d3f5_3 i (words check_a2babab9d3f5_3 i) = .yes :=
  positive_iff check_a2babab9d3f5_3 e i
example : tests check_a2babab9d3f5_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
