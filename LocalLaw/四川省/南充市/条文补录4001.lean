import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十一条（节选）　对破坏城市景观风貌的行为，任何单位和个人都有权劝阻和举报。
单位及个人监督权核对
-/
def check_cff42ec3936d_11 : Rule := ⟨.unit, "对破坏城市景观风貌的行为，任何单位和个人都", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_cff42ec3936d_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_cff42ec3936d_11 e h a = .listed ↔ covered check_cff42ec3936d_11 e h a :=
  covered_iff check_cff42ec3936d_11 e h a
example : tests check_cff42ec3936d_11 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第八条（节选）　任何单位和个人都有保护朱德纪念地的义务，对破坏、损害朱德纪念地的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_2e0867b974c7_8 : Rule := ⟨.unit, "任何单位和个人都有保护朱德纪念地的义务，对破坏、损害朱德纪念地的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_2e0867b974c7_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_2e0867b974c7_8 e h a = .listed ↔ covered check_2e0867b974c7_8 e h a :=
  covered_iff check_2e0867b974c7_8 e h a
example : tests check_2e0867b974c7_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
