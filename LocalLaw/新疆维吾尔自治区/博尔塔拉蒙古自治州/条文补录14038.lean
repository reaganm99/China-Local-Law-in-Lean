import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十六条（节选）　从事农业、林业、牧业生产的单位和个人，应当合理利用土地，
办理程度核对
-/
def check_eb6ce32262eb_36 : Rule := ⟨"从事农业、林业、牧业生产的单位和个人，", .quality, "合理", "利用土地"⟩
theorem rule_eb6ce32262eb_36 (e : Evidence) :
    review check_eb6ce32262eb_36 e = .met ↔ fulfilled check_eb6ce32262eb_36 e :=
  met_iff check_eb6ce32262eb_36 e
example : tests check_eb6ce32262eb_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
