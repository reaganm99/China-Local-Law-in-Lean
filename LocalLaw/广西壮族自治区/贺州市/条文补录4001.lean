import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第七条（节选）　任何单位和个人对违反本条例规定的行为有权劝阻、检举、控告。
单位及个人监督权核对
-/
def check_ce885d2d1320_7 : Rule := ⟨.unit, "任何单位和个人对违反本条例规定的行为", "劝阻、检举、控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_ce885d2d1320_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ce885d2d1320_7 e h a = .listed ↔ covered check_ce885d2d1320_7 e h a :=
  covered_iff check_ce885d2d1320_7 e h a
example : tests check_ce885d2d1320_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
