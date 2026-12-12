import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第七条（节选）　对勘察设计活动中的违法行为，任何单位和个人都有权向住房和城乡建设主管部门或者其他有关部门检举、控告。
单位及个人监督权核对
-/
def check_3a45e4edce13_7 : Rule := ⟨.unit, "对勘察设计活动中的违法行为，任何单位和个人都", "向住房和城乡建设主管部门或者其他有关部门检举、控告",
    .denounce, [.accuse], some "住房和城乡建设主管部门或者其他有关部门"⟩
theorem rule_3a45e4edce13_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_3a45e4edce13_7 e h a = .listed ↔ covered check_3a45e4edce13_7 e h a :=
  covered_iff check_3a45e4edce13_7 e h a
example : tests check_3a45e4edce13_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第七条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_5c502569772d_7 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_5c502569772d_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_5c502569772d_7 e h a = .listed ↔ covered check_5c502569772d_7 e h a :=
  covered_iff check_5c502569772d_7 e h a
example : tests check_5c502569772d_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
