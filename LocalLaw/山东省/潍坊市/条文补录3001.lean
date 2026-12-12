import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当明确市政消火栓维护管理的主管部门。
明确事项核对
-/
def check_7e65bc0b89c6_25 : Rule := ⟨"市、县（市、区）人民政府", .specify, none, "明确", "市政消火栓维护管理的主管部门", []⟩
theorem rule_7e65bc0b89c6_25 (e : Evidence) :
    review check_7e65bc0b89c6_25 e = .unmet ↔ deficient check_7e65bc0b89c6_25 e :=
  gap_iff check_7e65bc0b89c6_25 e
example : tests check_7e65bc0b89c6_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
