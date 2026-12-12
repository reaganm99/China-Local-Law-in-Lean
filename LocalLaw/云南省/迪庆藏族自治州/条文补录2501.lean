import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_301026d082de_10 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_301026d082de_10 (e : Evidence) :
    review check_301026d082de_10 e = .met ↔ fulfilled check_301026d082de_10 e :=
  met_iff check_301026d082de_10 e
example : tests check_301026d082de_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十二条（节选）　有关委员会应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_301026d082de_12 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_301026d082de_12 (e : Evidence) :
    review check_301026d082de_12 e = .met ↔ fulfilled check_301026d082de_12 e :=
  met_iff check_301026d082de_12 e
example : tests check_301026d082de_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
