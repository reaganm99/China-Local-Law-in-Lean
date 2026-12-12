import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十五条（节选）　公告应当载明制定机关、通过时间、批准机关、批准时间和施行日期。
明示记载内容核对
-/
def check_578ea3df8164_55 : Rule := ⟨"公告", .record, none, "载明", "制定机关、通过时间、批准机关、批准时间和施行日期", []⟩
theorem rule_578ea3df8164_55 (e : Evidence) :
    review check_578ea3df8164_55 e = .unmet ↔ deficient check_578ea3df8164_55 e :=
  gap_iff check_578ea3df8164_55 e
example : tests check_578ea3df8164_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十条（节选）　村庄规划编制应当明确村庄分类，
明确事项核对
-/
def check_77217e2e99d3_10 : Rule := ⟨"村庄规划编制", .specify, none, "明确", "村庄分类", []⟩
theorem rule_77217e2e99d3_10 (e : Evidence) :
    review check_77217e2e99d3_10 e = .unmet ↔ deficient check_77217e2e99d3_10 e :=
  gap_iff check_77217e2e99d3_10 e
example : tests check_77217e2e99d3_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
