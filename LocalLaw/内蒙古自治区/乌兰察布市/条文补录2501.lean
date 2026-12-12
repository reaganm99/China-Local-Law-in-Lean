import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第九条（节选）　编制立法规划和立法计划时，应当认真研究代表议案和建议，
办理程度核对
-/
def check_0250b44c6cf1_9 : Rule := ⟨"编制立法规划和立法计划时，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_0250b44c6cf1_9 (e : Evidence) :
    review check_0250b44c6cf1_9 e = .met ↔ fulfilled check_0250b44c6cf1_9 e :=
  met_iff check_0250b44c6cf1_9 e
example : tests check_0250b44c6cf1_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第八条（节选）　产生生活垃圾的单位、家庭和个人应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_233a3a071395_8 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_233a3a071395_8 (e : Evidence) :
    review check_233a3a071395_8 e = .met ↔ fulfilled check_233a3a071395_8 e :=
  met_iff check_233a3a071395_8 e
example : tests check_233a3a071395_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
