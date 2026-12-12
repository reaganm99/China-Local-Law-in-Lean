import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十二条（节选）　编制立法规划和年度立法计划，应当认真研究吸纳代表议案和建议，
办理程度核对
-/
def check_1d541eeecafa_12 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究吸纳代表议案和建议"⟩
theorem rule_1d541eeecafa_12 (e : Evidence) :
    review check_1d541eeecafa_12 e = .met ↔ fulfilled check_1d541eeecafa_12 e :=
  met_iff check_1d541eeecafa_12 e
example : tests check_1d541eeecafa_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十四条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_1d541eeecafa_14 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_1d541eeecafa_14 (e : Evidence) :
    review check_1d541eeecafa_14 e = .met ↔ fulfilled check_1d541eeecafa_14 e :=
  met_iff check_1d541eeecafa_14 e
example : tests check_1d541eeecafa_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
