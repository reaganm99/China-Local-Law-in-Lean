import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三十二条（节选）　任何单位和个人对损害钧瓷文化保护发展的行为，有权向市、县（市）、区文化广电和旅游主管部门或者其他有关部门投诉、举报。
单位及个人监督权核对
-/
def check_947351cf4aa2_32 : Rule := ⟨.unit, "任何单位和个人对损害钧瓷文化保护发展的行为，", "向市、县（市）、区文化广电和旅游主管部门或者其他有关部门投诉、举报",
    .complain, [.report], some "市、县（市）、区文化广电和旅游主管部门或者其他有关部门"⟩
theorem rule_947351cf4aa2_32 (e : Evidence) (h : Holder) (a : Act) :
    review check_947351cf4aa2_32 e h a = .listed ↔ covered check_947351cf4aa2_32 e h a :=
  covered_iff check_947351cf4aa2_32 e h a
example : tests check_947351cf4aa2_32 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
