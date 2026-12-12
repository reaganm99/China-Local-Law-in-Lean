import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第六条（节选）　任何单位和个人都有保护水利工程的义务，有权制止、检举破坏水利工程的行为。
单位及个人监督权核对
-/
def check_39f3af7ad3ce_6 : Rule := ⟨.unit, "任何单位和个人都有保护水利工程的义务，", "制止、检举破坏水利工程的行为",
    .stop, [.denounce], none⟩
theorem rule_39f3af7ad3ce_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_39f3af7ad3ce_6 e h a = .listed ↔ covered check_39f3af7ad3ce_6 e h a :=
  covered_iff check_39f3af7ad3ce_6 e h a
example : tests check_39f3af7ad3ce_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第七条（节选）　任何单位和个人有依法保护风景名胜资源、设施和环境的义务，有权检举、制止破坏风景名胜资源、设施和环境的行为。
单位及个人监督权核对
-/
def check_a3db6795d574_7 : Rule := ⟨.unit, "任何单位和个人有依法保护风景名胜资源、设施和环境的义务，", "检举、制止破坏风景名胜资源、设施和环境的行为",
    .denounce, [.stop], none⟩
theorem rule_a3db6795d574_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_a3db6795d574_7 e h a = .listed ↔ covered check_a3db6795d574_7 e h a :=
  covered_iff check_a3db6795d574_7 e h a
example : tests check_a3db6795d574_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第七条（节选）　任何单位和个人有保护森林公园资源、设施和环境的义务，有权制止、检举破坏森林公园资源、设施和环境的行为。
单位及个人监督权核对
-/
def check_8ff9306daebf_7 : Rule := ⟨.unit, "任何单位和个人有保护森林公园资源、设施和环境的义务，", "制止、检举破坏森林公园资源、设施和环境的行为",
    .stop, [.denounce], none⟩
theorem rule_8ff9306daebf_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8ff9306daebf_7 e h a = .listed ↔ covered check_8ff9306daebf_7 e h a :=
  covered_iff check_8ff9306daebf_7 e h a
example : tests check_8ff9306daebf_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
