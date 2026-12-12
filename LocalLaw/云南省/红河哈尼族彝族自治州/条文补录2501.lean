import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第十三条（节选）　有关委员会应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_9610556b394a_13 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_9610556b394a_13 (e : Evidence) :
    review check_9610556b394a_13 e = .met ↔ fulfilled check_9610556b394a_13 e :=
  met_iff check_9610556b394a_13 e
example : tests check_9610556b394a_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
