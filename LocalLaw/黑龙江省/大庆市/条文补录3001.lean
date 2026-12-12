import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第二十三条（节选）　单位提出立法建议项目，应当提供立项论证报告和法规草案初稿。
文书及材料核对
-/
def check_11d725c005da_23 : Rule := ⟨"单位提出立法建议项目，", .submit, none, "提供", "立项论证报告和法规草案初稿", []⟩
theorem rule_11d725c005da_23 (e : Evidence) :
    review check_11d725c005da_23 e = .unmet ↔ deficient check_11d725c005da_23 e :=
  gap_iff check_11d725c005da_23 e
example : tests check_11d725c005da_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第二十七条（节选）　年度立法计划应当明确责任单位、完成时限、送审和安排审议的时间，
明确事项核对
-/
def check_11d725c005da_27 : Rule := ⟨"年度立法计划", .specify, none, "明确", "责任单位、完成时限、送审和安排审议的时间", []⟩
theorem rule_11d725c005da_27 (e : Evidence) :
    review check_11d725c005da_27 e = .unmet ↔ deficient check_11d725c005da_27 e :=
  gap_iff check_11d725c005da_27 e
example : tests check_11d725c005da_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
