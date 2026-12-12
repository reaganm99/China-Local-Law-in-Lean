import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第五十条（节选）　州人民代表大会有关专门委员会、常务委员会法制工作委员会应当提前参与自治条例、单行条例、地方性法规草案的起草工作，
行动时效性核对
-/
def check_79f67560119f_50 : Rule := ⟨"州人民代表大会有关专门委员会、常务委员会法制工作委员会", .timing, "提前", "参与自治条例、单行条例、地方性法规草案的起草工作"⟩
theorem rule_79f67560119f_50 (e : Evidence) :
    review check_79f67560119f_50 e = .met ↔ fulfilled check_79f67560119f_50 e :=
  met_iff check_79f67560119f_50 e
example : tests check_79f67560119f_50 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
