import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第十七条（节选）　任何单位和个人都有义务维护乡村清洁，有权制止和举报破坏乡村清洁的行为。
单位及个人监督权核对
-/
def check_7f8750089561_17 : Rule := ⟨.unit, "任何单位和个人都有义务维护乡村清洁，", "制止和举报破坏乡村清洁的行为",
    .stop, [.report], none⟩
theorem rule_7f8750089561_17 (e : Evidence) (h : Holder) (a : Act) :
    review check_7f8750089561_17 e h a = .listed ↔ covered check_7f8750089561_17 e h a :=
  covered_iff check_7f8750089561_17 e h a
example : tests check_7f8750089561_17 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第七条（节选）　任何单位和个人都有保护饮用水水源的义务，有权对污染饮用水水源、破坏饮用水水源保护设施的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_c3ea6ddcb00c_7 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源的义务，", "对污染饮用水水源、破坏饮用水水源保护设施的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_c3ea6ddcb00c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_c3ea6ddcb00c_7 e h a = .listed ↔ covered check_c3ea6ddcb00c_7 e h a :=
  covered_iff check_c3ea6ddcb00c_7 e h a
example : tests check_c3ea6ddcb00c_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
