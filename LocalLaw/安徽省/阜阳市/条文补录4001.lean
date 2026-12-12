import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第七条（节选）　任何单位和个人都有保护、节约地下水的义务，有权对违法开发、违法利用、破坏和污染地下水的行为进行投诉、举报。
单位及个人监督权核对
-/
def check_399ec06182be_7 : Rule := ⟨.unit, "任何单位和个人都有保护、节约地下水的义务，", "对违法开发、违法利用、破坏和污染地下水的行为进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_399ec06182be_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_399ec06182be_7 e h a = .listed ↔ covered check_399ec06182be_7 e h a :=
  covered_iff check_399ec06182be_7 e h a
example : tests check_399ec06182be_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第六条（节选）　任何单位和个人都有享受良好绿化环境的权利，对损坏绿化和绿化设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_a46551985046_6 : Rule := ⟨.unit, "任何单位和个人都有享受良好绿化环境的权利，对损坏绿化和绿化设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_a46551985046_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_a46551985046_6 e h a = .listed ↔ covered check_a46551985046_6 e h a :=
  covered_iff check_a46551985046_6 e h a
example : tests check_a46551985046_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第十条（节选）　任何单位和个人均有保护饮用水水源的义务，有权对污染、破坏饮用水水源环境的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_52420e97313a_10 : Rule := ⟨.unit, "任何单位和个人均有保护饮用水水源的义务，", "对污染、破坏饮用水水源环境的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_52420e97313a_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_52420e97313a_10 e h a = .listed ↔ covered check_52420e97313a_10 e h a :=
  covered_iff check_52420e97313a_10 e h a
example : tests check_52420e97313a_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
