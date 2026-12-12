import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第八条（节选）　任何单位和个人都有依法保护红色资源的义务，有权对破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源的行为进行劝阻、制止、检举。
单位及个人监督权核对
-/
def check_c4f8dae6f95c_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护红色资源的义务，", "对破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源的行为进行劝阻、制止、检举",
    .dissuade, [.stop, .denounce], none⟩
theorem rule_c4f8dae6f95c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c4f8dae6f95c_8 e h a = .listed ↔ covered check_c4f8dae6f95c_8 e h a :=
  covered_iff check_c4f8dae6f95c_8 e h a
example : tests check_c4f8dae6f95c_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
