import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第五十五条（节选）　有关专门委员会、法工委应当提前参与有关单位和组织对自治条例、单行条例、地方性法规草案文本的起草、调查研究、论证等活动。
行动时效性核对
-/
def check_07667c5b673a_55 : Rule := ⟨"有关专门委员会、法工委", .timing, "提前", "参与有关单位和组织对自治条例、单行条例、地方性法规草案文本的起草、调查研究、论证等活动"⟩
theorem rule_07667c5b673a_55 (e : Evidence) :
    review check_07667c5b673a_55 e = .met ↔ fulfilled check_07667c5b673a_55 e :=
  met_iff check_07667c5b673a_55 e
example : tests check_07667c5b673a_55 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
