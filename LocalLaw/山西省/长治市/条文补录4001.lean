import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第七条（节选）　任何单位和个人都有保护国家湿地公园的义务，对破坏国家湿地公园的行为有权举报或者控告。
单位及个人监督权核对
-/
def check_812771473c87_7 : Rule := ⟨.unit, "任何单位和个人都有保护国家湿地公园的义务，对破坏国家湿地公园的行为", "举报或者控告",
    .report, [.accuse], none⟩
theorem rule_812771473c87_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_812771473c87_7 e h a = .listed ↔ covered check_812771473c87_7 e h a :=
  covered_iff check_812771473c87_7 e h a
example : tests check_812771473c87_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第六条（节选）　任何单位和个人都有保护流域生态环境的义务，有权对破坏流域生态环境的行为进行举报。
单位及个人监督权核对
-/
def check_c4f8107887d8_6 : Rule := ⟨.unit, "任何单位和个人都有保护流域生态环境的义务，", "对破坏流域生态环境的行为进行举报",
    .report, [], none⟩
theorem rule_c4f8107887d8_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_c4f8107887d8_6 e h a = .listed ↔ covered check_c4f8107887d8_6 e h a :=
  covered_iff check_c4f8107887d8_6 e h a
example : tests check_c4f8107887d8_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
