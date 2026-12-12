import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第十三条（节选）　代表团团长主要职责：（一）召集并主持代表团全体会议；（二）组织本代表团审议会议议案和有关报告；
列举前两项归类核对
-/
def check_6c7a4130b23d_13 : Rule :=
  ⟨"代表团团长主要职责", .member, "召集并主持代表团全体会议", "组织本代表团审议会议议案和有关报告"⟩
theorem rule_6c7a4130b23d_13 (e : Evidence) (i : Position) :
    review check_6c7a4130b23d_13 e i = .listed ↔
    e.applies check_6c7a4130b23d_13 i (words check_6c7a4130b23d_13 i) = .yes ∧
    e.fact check_6c7a4130b23d_13 i (words check_6c7a4130b23d_13 i) = .yes :=
  positive_iff check_6c7a4130b23d_13 e i
example : tests check_6c7a4130b23d_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十六条（节选）　公益活动服务协议主要包括下列内容：（一）公益活动服务的时间、地点和内容；（二）公益活动参加者的权利、义务；
列举前两项归类核对
-/
def check_503b1aa3c4d5_16 : Rule :=
  ⟨"公益活动服务协议主要包括下列内容", .member, "公益活动服务的时间、地点和内容", "公益活动参加者的权利、义务"⟩
theorem rule_503b1aa3c4d5_16 (e : Evidence) (i : Position) :
    review check_503b1aa3c4d5_16 e i = .listed ↔
    e.applies check_503b1aa3c4d5_16 i (words check_503b1aa3c4d5_16 i) = .yes ∧
    e.fact check_503b1aa3c4d5_16 i (words check_503b1aa3c4d5_16 i) = .yes :=
  positive_iff check_503b1aa3c4d5_16 e i
example : tests check_503b1aa3c4d5_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
