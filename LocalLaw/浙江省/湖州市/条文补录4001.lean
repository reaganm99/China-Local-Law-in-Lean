import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第七条（节选）　任何单位和个人有义务维护美丽乡村建设成果，有权对破坏美丽乡村建设的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_bc287a6484ac_7 : Rule := ⟨.unit, "任何单位和个人有义务维护美丽乡村建设成果，", "对破坏美丽乡村建设的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_bc287a6484ac_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_bc287a6484ac_7 e h a = .listed ↔ covered check_bc287a6484ac_7 e h a :=
  covered_iff check_bc287a6484ac_7 e h a
example : tests check_bc287a6484ac_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第六条（节选）　任何组织和个人对违反车辆停放管理相关法律、法规的行为，有权进行劝阻、举报。
组织及个人监督权核对
-/
def check_613df14624c2_6 : Rule := ⟨.organization, "任何组织和个人对违反车辆停放管理相关法律、法规的行为，", "进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_613df14624c2_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_613df14624c2_6 e h a = .listed ↔ covered check_613df14624c2_6 e h a :=
  covered_iff check_613df14624c2_6 e h a
example : tests check_613df14624c2_6 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
