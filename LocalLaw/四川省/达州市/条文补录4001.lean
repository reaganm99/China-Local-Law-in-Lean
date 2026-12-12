import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第五条（节选）　任何单位和个人都有依法保护巴遗址遗迹的义务，有权对盗掘、破坏巴遗址遗迹等行为进行劝阻、制止和举报。
单位及个人监督权核对
-/
def check_0938bb995836_5 : Rule := ⟨.unit, "任何单位和个人都有依法保护巴遗址遗迹的义务，", "对盗掘、破坏巴遗址遗迹等行为进行劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_0938bb995836_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_0938bb995836_5 e h a = .listed ↔ covered check_0938bb995836_5 e h a :=
  covered_iff check_0938bb995836_5 e h a
example : tests check_0938bb995836_5 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十七条（节选）　任何单位和个人都有权对违法建设进行投诉和举报。
单位及个人监督权核对
-/
def check_6ac9d1651f08_17 : Rule := ⟨.unit, "任何单位和个人都", "对违法建设进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_6ac9d1651f08_17 (e : Evidence) (h : Holder) (a : Act) :
    review check_6ac9d1651f08_17 e h a = .listed ↔ covered check_6ac9d1651f08_17 e h a :=
  covered_iff check_6ac9d1651f08_17 e h a
example : tests check_6ac9d1651f08_17 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
