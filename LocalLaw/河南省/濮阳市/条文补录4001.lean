import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十六条（节选）　任何单位和个人有权对违反本条例规定的行为进行举报。
单位及个人监督权核对
-/
def check_d798d109d404_16 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例规定的行为进行举报",
    .report, [], none⟩
theorem rule_d798d109d404_16 (e : Evidence) (h : Holder) (a : Act) :
    review check_d798d109d404_16 e h a = .listed ↔ covered check_d798d109d404_16 e h a :=
  covered_iff check_d798d109d404_16 e h a
example : tests check_d798d109d404_16 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第八条（节选）　任何单位和个人都有权对破坏历史建筑的行为进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_453af2a7422d_8 : Rule := ⟨.unit, "任何单位和个人都", "对破坏历史建筑的行为进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_453af2a7422d_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_453af2a7422d_8 e h a = .listed ↔ covered check_453af2a7422d_8 e h a :=
  covered_iff check_453af2a7422d_8 e h a
example : tests check_453af2a7422d_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
