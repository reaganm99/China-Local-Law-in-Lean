import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第六条（节选）　任何单位和个人均有权对妨害孙水河保护的行为进行检举和控告。
单位及个人监督权核对
-/
def check_eda45f650239_6 : Rule := ⟨.unit, "任何单位和个人均", "对妨害孙水河保护的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_eda45f650239_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_eda45f650239_6 e h a = .listed ↔ covered check_eda45f650239_6 e h a :=
  covered_iff check_eda45f650239_6 e h a
example : tests check_eda45f650239_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十条（节选）　任何单位和个人都有保护湄江风景名胜资源的义务，并有权劝阻、检举破坏湄江风景名胜资源的行为。
单位及个人监督权核对
-/
def check_b65071f4cc50_10 : Rule := ⟨.unit, "任何单位和个人都有保护湄江风景名胜资源的义务，并", "劝阻、检举破坏湄江风景名胜资源的行为",
    .dissuade, [.denounce], none⟩
theorem rule_b65071f4cc50_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_b65071f4cc50_10 e h a = .listed ↔ covered check_b65071f4cc50_10 e h a :=
  covered_iff check_b65071f4cc50_10 e h a
example : tests check_b65071f4cc50_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第九条（节选）　任何单位和个人对违反资江流域保护规定的行为都有权投诉、举报。
单位及个人监督权核对
-/
def check_38abec50d712_9 : Rule := ⟨.unit, "任何单位和个人对违反资江流域保护规定的行为都", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_38abec50d712_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_38abec50d712_9 e h a = .listed ↔ covered check_38abec50d712_9 e h a :=
  covered_iff check_38abec50d712_9 e h a
example : tests check_38abec50d712_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
