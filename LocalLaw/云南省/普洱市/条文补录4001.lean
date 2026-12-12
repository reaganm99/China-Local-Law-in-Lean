import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第六条（节选）　任何单位和个人都有依法保护茶马古道文化遗产的义务，有权对危害、破坏茶马古道文化遗产的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_a6f9c0e63912_6 : Rule := ⟨.unit, "任何单位和个人都有依法保护茶马古道文化遗产的义务，", "对危害、破坏茶马古道文化遗产的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_a6f9c0e63912_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_a6f9c0e63912_6 e h a = .listed ↔ covered check_a6f9c0e63912_6 e h a :=
  covered_iff check_a6f9c0e63912_6 e h a
example : tests check_a6f9c0e63912_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
