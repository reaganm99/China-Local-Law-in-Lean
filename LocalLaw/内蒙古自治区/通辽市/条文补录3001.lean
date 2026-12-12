import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第五十条（节选）　地方性法规标题的题注应当载明制定机关、批准机关和通过日期、批准日期。
明示记载内容核对
-/
def check_a8ecf7dec67f_50 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关", ["批准机关和通过日期", "批准日期"]⟩
theorem rule_a8ecf7dec67f_50 (e : Evidence) :
    review check_a8ecf7dec67f_50 e = .unmet ↔ deficient check_a8ecf7dec67f_50 e :=
  gap_iff check_a8ecf7dec67f_50 e
example : tests check_a8ecf7dec67f_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第六条（节选）　编制城市供水专项规划应当包含节约用水的内容，
明确事项核对
-/
def check_4b196dc35cd1_6 : Rule := ⟨"编制城市供水专项规划", .specify, none, "包含", "节约用水的内容", []⟩
theorem rule_4b196dc35cd1_6 (e : Evidence) :
    review check_4b196dc35cd1_6 e = .unmet ↔ deficient check_4b196dc35cd1_6 e :=
  gap_iff check_4b196dc35cd1_6 e
example : tests check_4b196dc35cd1_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
