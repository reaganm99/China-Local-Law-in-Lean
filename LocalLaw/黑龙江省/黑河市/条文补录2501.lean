import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十八条（节选）　常务委员会法制工作机构编制立法规划草案和年度立法计划草案，应当认真研究立法项目建议和代表议案建议，
办理程度核对
-/
def check_d1e809aaf680_18 : Rule := ⟨"常务委员会法制工作机构编制立法规划草案和年度立法计划草案，", .quality, "认真", "研究立法项目建议和代表议案建议"⟩
theorem rule_d1e809aaf680_18 (e : Evidence) :
    review check_d1e809aaf680_18 e = .met ↔ fulfilled check_d1e809aaf680_18 e :=
  met_iff check_d1e809aaf680_18 e
example : tests check_d1e809aaf680_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_b1cd00625b3f_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_b1cd00625b3f_5 (e : Evidence) :
    review check_b1cd00625b3f_5 e = .met ↔ fulfilled check_b1cd00625b3f_5 e :=
  met_iff check_b1cd00625b3f_5 e
example : tests check_b1cd00625b3f_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十条（节选）　设立试车服务机构，应当依法办理登记。
行动合法性核对
-/
def check_886aef6abb1e_10 : Rule := ⟨"设立试车服务机构，", .lawful, "依法", "办理登记"⟩
theorem rule_886aef6abb1e_10 (e : Evidence) :
    review check_886aef6abb1e_10 e = .met ↔ fulfilled check_886aef6abb1e_10 e :=
  met_iff check_886aef6abb1e_10 e
example : tests check_886aef6abb1e_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
