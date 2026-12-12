import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第十条（节选）　任何单位和个人都有保护明中都城和明皇陵遗址的义务，有权劝阻和举报损害明中都城和明皇陵遗址的行为。
单位及个人监督权核对
-/
def check_71b5291fa827_10 : Rule := ⟨.unit, "任何单位和个人都有保护明中都城和明皇陵遗址的义务，", "劝阻和举报损害明中都城和明皇陵遗址的行为",
    .dissuade, [.report], none⟩
theorem rule_71b5291fa827_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_71b5291fa827_10 e h a = .listed ↔ covered check_71b5291fa827_10 e h a :=
  covered_iff check_71b5291fa827_10 e h a
example : tests check_71b5291fa827_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第六条（节选）　任何单位和个人均有保护饮用水水源的义务，有权对污染饮用水水源和破坏饮用水水源保护设施的行为进行检举。
单位及个人监督权核对
-/
def check_ce9b5e1b2b82_6 : Rule := ⟨.unit, "任何单位和个人均有保护饮用水水源的义务，", "对污染饮用水水源和破坏饮用水水源保护设施的行为进行检举",
    .denounce, [], none⟩
theorem rule_ce9b5e1b2b82_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_ce9b5e1b2b82_6 e h a = .listed ↔ covered check_ce9b5e1b2b82_6 e h a :=
  covered_iff check_ce9b5e1b2b82_6 e h a
example : tests check_ce9b5e1b2b82_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十条（节选）　任何单位和个人都有保护风景名胜资源和设施的义务，有权制止、举报破坏风景名胜资源和设施的行为。
单位及个人监督权核对
-/
def check_a247c38206bb_10 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源和设施的义务，", "制止、举报破坏风景名胜资源和设施的行为",
    .stop, [.report], none⟩
theorem rule_a247c38206bb_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a247c38206bb_10 e h a = .listed ↔ covered check_a247c38206bb_10 e h a :=
  covered_iff check_a247c38206bb_10 e h a
example : tests check_a247c38206bb_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
