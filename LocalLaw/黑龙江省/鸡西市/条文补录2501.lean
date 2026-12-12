import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第十四条（节选）　本市行政区域内的少数民族和宗教人士应当依据国家有关规定开展祭祀活动。
行动与明示依据核对
-/
def check_9d5192c0df9d_14 : Rule := ⟨"本市行政区域内的少数民族和宗教人士", .reference, "依据国家有关规定", "开展祭祀活动"⟩
theorem rule_9d5192c0df9d_14 (e : Evidence) :
    review check_9d5192c0df9d_14 e = .met ↔ fulfilled check_9d5192c0df9d_14 e :=
  met_iff check_9d5192c0df9d_14 e
example : tests check_9d5192c0df9d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
