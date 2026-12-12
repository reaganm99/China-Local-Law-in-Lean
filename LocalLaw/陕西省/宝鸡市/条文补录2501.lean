import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第三十三条（节选）　市、县（区）财政主管部门应当优先保障饮用水水源地环境治理经费，
行动优先性核对
-/
def check_5fac70c1f092_33 : Rule := ⟨"市、县（区）财政主管部门", .priority, "优先", "保障饮用水水源地环境治理经费"⟩
theorem rule_5fac70c1f092_33 (e : Evidence) :
    review check_5fac70c1f092_33 e = .met ↔ fulfilled check_5fac70c1f092_33 e :=
  met_iff check_5fac70c1f092_33 e
example : tests check_5fac70c1f092_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
