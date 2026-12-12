import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第九条（节选）　任何单位和个人都有享受整洁、优美市容环境的权利，同时负有维护市容整洁、保持环境卫生的义务，对破坏市容环境卫生和损坏环境卫生设施的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_9ac0f760eb03_9 : Rule := ⟨.unit, "任何单位和个人都有享受整洁、优美市容环境的权利，同时负有维护市容整洁、保持环境卫生的义务，对破坏市容环境卫生和损坏环境卫生设施的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_9ac0f760eb03_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9ac0f760eb03_9 e h a = .listed ↔ covered check_9ac0f760eb03_9 e h a :=
  covered_iff check_9ac0f760eb03_9 e h a
example : tests check_9ac0f760eb03_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
