import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第六条（节选）　任何组织和个人都有节约用水的义务，对浪费用水的行为有权予以劝阻、制止、投诉和举报。
组织及个人监督权核对
-/
def check_8e3948ef8961_6 : Rule := ⟨.organization, "任何组织和个人都有节约用水的义务，对浪费用水的行为", "予以劝阻、制止、投诉和举报",
    .dissuade, [.stop, .complain, .report], none⟩
theorem rule_8e3948ef8961_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8e3948ef8961_6 e h a = .listed ↔ covered check_8e3948ef8961_6 e h a :=
  covered_iff check_8e3948ef8961_6 e h a
example : tests check_8e3948ef8961_6 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
