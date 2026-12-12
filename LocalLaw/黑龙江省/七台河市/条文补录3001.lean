import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十条（节选）　单位提出立法建议项目，应当提供地方性法规草案初稿和立项论证报告。
文书及材料核对
-/
def check_d623301e6458_20 : Rule := ⟨"单位提出立法建议项目，", .submit, none, "提供", "地方性法规草案初稿和立项论证报告", []⟩
theorem rule_d623301e6458_20 (e : Evidence) :
    review check_d623301e6458_20 e = .unmet ↔ deficient check_d623301e6458_20 e :=
  gap_iff check_d623301e6458_20 e
example : tests check_d623301e6458_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十四条（节选）　立法计划应当明确责任单位、完成时限、送审和安排审议的时间。
明确事项核对
-/
def check_d623301e6458_24 : Rule := ⟨"立法计划", .specify, none, "明确", "责任单位、完成时限、送审和安排审议的时间", []⟩
theorem rule_d623301e6458_24 (e : Evidence) :
    review check_d623301e6458_24 e = .unmet ↔ deficient check_d623301e6458_24 e :=
  gap_iff check_d623301e6458_24 e
example : tests check_d623301e6458_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
