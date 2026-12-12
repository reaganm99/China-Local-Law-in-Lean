import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十四条（节选）　编制五年立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_33bf3bc0a0e0_14 : Rule := ⟨"编制五年立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_33bf3bc0a0e0_14 (e : Evidence) :
    review check_33bf3bc0a0e0_14 e = .met ↔ fulfilled check_33bf3bc0a0e0_14 e :=
  met_iff check_33bf3bc0a0e0_14 e
example : tests check_33bf3bc0a0e0_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十七条（节选）　自治州人民代表大会有关专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规案起草工作；
行动时效性核对
-/
def check_33bf3bc0a0e0_17 : Rule := ⟨"自治州人民代表大会有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规案起草工作"⟩
theorem rule_33bf3bc0a0e0_17 (e : Evidence) :
    review check_33bf3bc0a0e0_17 e = .met ↔ fulfilled check_33bf3bc0a0e0_17 e :=
  met_iff check_33bf3bc0a0e0_17 e
example : tests check_33bf3bc0a0e0_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
