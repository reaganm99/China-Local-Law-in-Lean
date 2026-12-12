import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第二十二条（节选）　任何单位和个人都有权对违反本条例规定的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_6e7b49deac7d_22 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例规定的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_6e7b49deac7d_22 (e : Evidence) (h : Holder) (a : Act) :
    review check_6e7b49deac7d_22 e h a = .listed ↔ covered check_6e7b49deac7d_22 e h a :=
  covered_iff check_6e7b49deac7d_22 e h a
example : tests check_6e7b49deac7d_22 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
