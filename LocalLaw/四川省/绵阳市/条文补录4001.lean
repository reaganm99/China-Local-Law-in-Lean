import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十四条（节选）　任何单位和个人都有依法维护农村人居环境治理成果的义务，并有权对损害农村人居环境的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_6b618fdf92f3_14 : Rule := ⟨.unit, "任何单位和个人都有依法维护农村人居环境治理成果的义务，并", "对损害农村人居环境的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_6b618fdf92f3_14 (e : Evidence) (h : Holder) (a : Act) :
    review check_6b618fdf92f3_14 e h a = .listed ↔ covered check_6b618fdf92f3_14 e h a :=
  covered_iff check_6b618fdf92f3_14 e h a
example : tests check_6b618fdf92f3_14 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
