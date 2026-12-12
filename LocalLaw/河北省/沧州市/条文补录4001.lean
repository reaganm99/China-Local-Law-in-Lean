import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第六条（节选）　任何单位和个人都有保护、节约地下水的义务，有权对违法利用、破坏和污染地下水的行为进行监督、检举。
单位及个人监督权核对
-/
def check_f5e44d2c5062_6 : Rule := ⟨.unit, "任何单位和个人都有保护、节约地下水的义务，", "对违法利用、破坏和污染地下水的行为进行监督、检举",
    .oversee, [.denounce], none⟩
theorem rule_f5e44d2c5062_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_f5e44d2c5062_6 e h a = .listed ↔ covered check_f5e44d2c5062_6 e h a :=
  covered_iff check_f5e44d2c5062_6 e h a
example : tests check_f5e44d2c5062_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第九条（节选）　任何单位和个人都有保护大运河文化遗产的义务，有权举报、劝阻和制止破坏大运河文化遗产的行为。
单位及个人监督权核对
-/
def check_123e0dc55969_9 : Rule := ⟨.unit, "任何单位和个人都有保护大运河文化遗产的义务，", "举报、劝阻和制止破坏大运河文化遗产的行为",
    .report, [.dissuade, .stop], none⟩
theorem rule_123e0dc55969_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_123e0dc55969_9 e h a = .listed ↔ covered check_123e0dc55969_9 e h a :=
  covered_iff check_123e0dc55969_9 e h a
example : tests check_123e0dc55969_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
