import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第十条（节选）　任何单位和个人都有保护万峰湖的义务，有权对污染水体、损害生态环境和保护设施等破坏万峰湖的行为进行举报。
单位及个人监督权核对
-/
def check_ab2bef1e2114_10 : Rule := ⟨.unit, "任何单位和个人都有保护万峰湖的义务，", "对污染水体、损害生态环境和保护设施等破坏万峰湖的行为进行举报",
    .report, [], none⟩
theorem rule_ab2bef1e2114_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_ab2bef1e2114_10 e h a = .listed ↔ covered check_ab2bef1e2114_10 e h a :=
  covered_iff check_ab2bef1e2114_10 e h a
example : tests check_ab2bef1e2114_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
