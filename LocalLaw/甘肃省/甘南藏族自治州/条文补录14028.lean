import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十七条（节选）　自治州、县（市）人民政府及其有关部门应当积极推广全民阅读，
办理程度核对
-/
def check_0d34c929c5ad_37 : Rule := ⟨"自治州、县（市）人民政府及其有关部门", .quality, "积极", "推广全民阅读"⟩
theorem rule_0d34c929c5ad_37 (e : Evidence) :
    review check_0d34c929c5ad_37 e = .met ↔ fulfilled check_0d34c929c5ad_37 e :=
  met_iff check_0d34c929c5ad_37 e
example : tests check_0d34c929c5ad_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
