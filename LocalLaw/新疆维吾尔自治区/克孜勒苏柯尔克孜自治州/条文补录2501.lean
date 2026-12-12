import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十条（节选）　编制立法规划和年度立法计划草案，应当认真研究自治州人民代表大会代表议案和建议，
办理程度核对
-/
def check_f8464127ec6a_50 : Rule := ⟨"编制立法规划和年度立法计划草案，", .quality, "认真", "研究自治州人民代表大会代表议案和建议"⟩
theorem rule_f8464127ec6a_50 (e : Evidence) :
    review check_f8464127ec6a_50 e = .met ↔ fulfilled check_f8464127ec6a_50 e :=
  met_iff check_f8464127ec6a_50 e
example : tests check_f8464127ec6a_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十二条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草、调研、座谈、论证、听证等工作，
行动时效性核对
-/
def check_f8464127ec6a_52 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草、调研、座谈、论证、听证等工作"⟩
theorem rule_f8464127ec6a_52 (e : Evidence) :
    review check_f8464127ec6a_52 e = .met ↔ fulfilled check_f8464127ec6a_52 e :=
  met_iff check_f8464127ec6a_52 e
example : tests check_f8464127ec6a_52 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十二条（节选）　自治州人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_073362df1073_22 : Rule := ⟨"自治州人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_073362df1073_22 (e : Evidence) :
    review check_073362df1073_22 e = .met ↔ fulfilled check_073362df1073_22 e :=
  met_iff check_073362df1073_22 e
example : tests check_073362df1073_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
