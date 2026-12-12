import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第三十七条（节选）　任何单位和个人都有权对违法停车、违法从事停车经营、擅自设置障碍物等行为向有关部门举报。
单位及个人监督权核对
-/
def check_32af51031136_37 : Rule := ⟨.unit, "任何单位和个人都", "对违法停车、违法从事停车经营、擅自设置障碍物等行为向有关部门举报",
    .report, [], some "有关部门"⟩
theorem rule_32af51031136_37 (e : Evidence) (h : Holder) (a : Act) :
    review check_32af51031136_37 e h a = .listed ↔ covered check_32af51031136_37 e h a :=
  covered_iff check_32af51031136_37 e h a
example : tests check_32af51031136_37 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第八条（节选）　任何单位和个人都有保护饮用水水源地的义务，有权检举污染损害饮用水水源地的行为。
单位及个人监督权核对
-/
def check_a55d12502045_8 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源地的义务，", "检举污染损害饮用水水源地的行为",
    .denounce, [], none⟩
theorem rule_a55d12502045_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_a55d12502045_8 e h a = .listed ↔ covered check_a55d12502045_8 e h a :=
  covered_iff check_a55d12502045_8 e h a
example : tests check_a55d12502045_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
