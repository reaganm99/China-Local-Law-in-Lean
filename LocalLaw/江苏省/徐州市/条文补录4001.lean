import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第四条（节选）　任何单位和个人都有保护风景名胜资源和风景区设施的义务，有权制止、举报破坏风景名胜资源和风景区设施的行为。
单位及个人监督权核对
-/
def check_1cd05361d3a9_4 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源和风景区设施的义务，", "制止、举报破坏风景名胜资源和风景区设施的行为",
    .stop, [.report], none⟩
theorem rule_1cd05361d3a9_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_1cd05361d3a9_4 e h a = .listed ↔ covered check_1cd05361d3a9_4 e h a :=
  covered_iff check_1cd05361d3a9_4 e h a
example : tests check_1cd05361d3a9_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第九条（节选）　任何单位和个人都有义务保护骆马湖水环境，有权对污染、损害骆马湖水环境的行为予以举报。
单位及个人监督权核对
-/
def check_1933e621584d_9 : Rule := ⟨.unit, "任何单位和个人都有义务保护骆马湖水环境，", "对污染、损害骆马湖水环境的行为予以举报",
    .report, [], none⟩
theorem rule_1933e621584d_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_1933e621584d_9 e h a = .listed ↔ covered check_1933e621584d_9 e h a :=
  covered_iff check_1933e621584d_9 e h a
example : tests check_1933e621584d_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
