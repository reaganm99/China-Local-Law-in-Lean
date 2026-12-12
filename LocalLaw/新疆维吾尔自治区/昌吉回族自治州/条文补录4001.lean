import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第七条（节选）　任何单位和个人都有保护天山天池风景名胜区的义务，有权制止、检举破坏天山天池风景名胜区的行为。
单位及个人监督权核对
-/
def check_0ca042374963_7 : Rule := ⟨.unit, "任何单位和个人都有保护天山天池风景名胜区的义务，", "制止、检举破坏天山天池风景名胜区的行为",
    .stop, [.denounce], none⟩
theorem rule_0ca042374963_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_0ca042374963_7 e h a = .listed ↔ covered check_0ca042374963_7 e h a :=
  covered_iff check_0ca042374963_7 e h a
example : tests check_0ca042374963_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
