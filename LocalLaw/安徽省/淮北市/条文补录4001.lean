import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第八条（节选）　任何单位和个人都有依法保护淮海战役红色资源的义务，有权对破坏、损毁、侵占或者歪曲、丑化、亵渎、否定淮海战役红色资源的行为进行劝阻、投诉、举报。
单位及个人监督权核对
-/
def check_d47625cdd606_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护淮海战役红色资源的义务，", "对破坏、损毁、侵占或者歪曲、丑化、亵渎、否定淮海战役红色资源的行为进行劝阻、投诉、举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_d47625cdd606_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_d47625cdd606_8 e h a = .listed ↔ covered check_d47625cdd606_8 e h a :=
  covered_iff check_d47625cdd606_8 e h a
example : tests check_d47625cdd606_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
