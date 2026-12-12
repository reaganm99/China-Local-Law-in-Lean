import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第二十八条（节选）　提案人确不能按照年度立法计划确定的时间提出法规案的，应当作出书面说明，
文书及材料核对
-/
def check_a74a7de74706_28 : Rule := ⟨"提案人确不能按照年度立法计划确定的时间提出法规案的，", .submit, none, "作出", "书面说明", []⟩
theorem rule_a74a7de74706_28 (e : Evidence) :
    review check_a74a7de74706_28 e = .unmet ↔ deficient check_a74a7de74706_28 e :=
  gap_iff check_a74a7de74706_28 e
example : tests check_a74a7de74706_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第三十条（节选）　有关的专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_a74a7de74706_30 : Rule := ⟨"有关的专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_a74a7de74706_30 (e : Evidence) :
    review check_a74a7de74706_30 e = .unmet ↔ deficient check_a74a7de74706_30 e :=
  gap_iff check_a74a7de74706_30 e
example : tests check_a74a7de74706_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
