import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第八条（节选）　任何单位和个人有权对违反本条例的行为进行举报。
单位及个人监督权核对
-/
def check_b2664fadfd5f_8 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行举报",
    .report, [], none⟩
theorem rule_b2664fadfd5f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_b2664fadfd5f_8 e h a = .listed ↔ covered check_b2664fadfd5f_8 e h a :=
  covered_iff check_b2664fadfd5f_8 e h a
example : tests check_b2664fadfd5f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第七条（节选）　任何单位和个人都有享受整洁、优美城镇容貌和环境卫生的权利，负有保持城镇容貌整洁及环境卫生的义务，并有权对破坏城镇容貌和环境卫生的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_3d281de1720f_7 : Rule := ⟨.unit, "任何单位和个人都有享受整洁、优美城镇容貌和环境卫生的权利，负有保持城镇容貌整洁及环境卫生的义务，并", "对破坏城镇容貌和环境卫生的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_3d281de1720f_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_3d281de1720f_7 e h a = .listed ↔ covered check_3d281de1720f_7 e h a :=
  covered_iff check_3d281de1720f_7 e h a
example : tests check_3d281de1720f_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
