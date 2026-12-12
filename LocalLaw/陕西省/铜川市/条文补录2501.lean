import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第二十三条（节选）　市、县（区）城市管理执法部门应当按照规定做好城市建成区河道管理范围内的垃圾清理，
行动与明示依据核对
-/
def check_a8855950f0cf_23 : Rule := ⟨"市、县（区）城市管理执法部门", .reference, "按照规定", "做好城市建成区河道管理范围内的垃圾清理"⟩
theorem rule_a8855950f0cf_23 (e : Evidence) :
    review check_a8855950f0cf_23 e = .met ↔ fulfilled check_a8855950f0cf_23 e :=
  met_iff check_a8855950f0cf_23 e
example : tests check_a8855950f0cf_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十六条（节选）　保护修缮魏长城应当依法办理文物保护工程审批手续，
行动合法性核对
-/
def check_81a53972a5c9_16 : Rule := ⟨"保护修缮魏长城", .lawful, "依法", "办理文物保护工程审批手续"⟩
theorem rule_81a53972a5c9_16 (e : Evidence) :
    review check_81a53972a5c9_16 e = .met ↔ fulfilled check_81a53972a5c9_16 e :=
  met_iff check_81a53972a5c9_16 e
example : tests check_81a53972a5c9_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
