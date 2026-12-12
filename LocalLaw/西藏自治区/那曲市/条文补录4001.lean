import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第七条（节选）　任何单位和个人都有享受整洁优美市容和环境卫生的权利，负有维护市容和环境卫生、爱护环境卫生设施的义务，对破坏市容和环境卫生的行为有权劝阻、制止和举报。
单位及个人监督权核对
-/
def check_758078a36296_7 : Rule := ⟨.unit, "任何单位和个人都有享受整洁优美市容和环境卫生的权利，负有维护市容和环境卫生、爱护环境卫生设施的义务，对破坏市容和环境卫生的行为", "劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_758078a36296_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_758078a36296_7 e h a = .listed ↔ covered check_758078a36296_7 e h a :=
  covered_iff check_758078a36296_7 e h a
example : tests check_758078a36296_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
