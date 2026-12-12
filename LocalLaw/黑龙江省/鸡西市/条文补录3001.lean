import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十五条（节选）　单位提出立法建议项目，应当同时提供法规草案初稿和立项论证报告。
文书及材料核对
-/
def check_e95efa563557_15 : Rule := ⟨"单位提出立法建议项目，", .submit, some "同时", "提供", "法规草案初稿和立项论证报告", []⟩
theorem rule_e95efa563557_15 (e : Evidence) :
    review check_e95efa563557_15 e = .unmet ↔ deficient check_e95efa563557_15 e :=
  gap_iff check_e95efa563557_15 e
example : tests check_e95efa563557_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
