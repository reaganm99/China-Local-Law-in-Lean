import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第五十九条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与指导有关方面的法规草案起草、调研、座谈、论证等工作；
行动时效性核对
-/
def check_995ca5643240_59 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与指导有关方面的法规草案起草、调研、座谈、论证等工作"⟩
theorem rule_995ca5643240_59 (e : Evidence) :
    review check_995ca5643240_59 e = .met ↔ fulfilled check_995ca5643240_59 e :=
  met_iff check_995ca5643240_59 e
example : tests check_995ca5643240_59 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十一条（节选）　自治州人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_ff1f610a09ca_21 : Rule := ⟨"自治州人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_ff1f610a09ca_21 (e : Evidence) :
    review check_ff1f610a09ca_21 e = .met ↔ fulfilled check_ff1f610a09ca_21 e :=
  met_iff check_ff1f610a09ca_21 e
example : tests check_ff1f610a09ca_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
