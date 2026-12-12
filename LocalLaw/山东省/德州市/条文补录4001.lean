import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第十七条（节选）　任何单位和个人都有保护引黄干渠及其附属设施的义务，对损害引黄干渠工程设施和危及工程安全的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_84f50167c1c4_17 : Rule := ⟨.unit, "任何单位和个人都有保护引黄干渠及其附属设施的义务，对损害引黄干渠工程设施和危及工程安全的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_84f50167c1c4_17 (e : Evidence) (h : Holder) (a : Act) :
    review check_84f50167c1c4_17 e h a = .listed ↔ covered check_84f50167c1c4_17 e h a :=
  covered_iff check_84f50167c1c4_17 e h a
example : tests check_84f50167c1c4_17 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十六条（节选）　任何单位和个人都有依法保护文物的义务，并有权制止、检举破坏文物的行为。
单位及个人监督权核对
-/
def check_493a620375db_36 : Rule := ⟨.unit, "任何单位和个人都有依法保护文物的义务，并", "制止、检举破坏文物的行为",
    .stop, [.denounce], none⟩
theorem rule_493a620375db_36 (e : Evidence) (h : Holder) (a : Act) :
    review check_493a620375db_36 e h a = .listed ↔ covered check_493a620375db_36 e h a :=
  covered_iff check_493a620375db_36 e h a
example : tests check_493a620375db_36 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
