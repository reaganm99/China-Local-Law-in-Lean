import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十二条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_d7aad9c26b2b_12 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_d7aad9c26b2b_12 (e : Evidence) :
    review check_d7aad9c26b2b_12 e = .met ↔ fulfilled check_d7aad9c26b2b_12 e :=
  met_iff check_d7aad9c26b2b_12 e
example : tests check_d7aad9c26b2b_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第四条（节选）　报刊、广播、电视、网络等新闻媒体应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_a14bdb803209_4 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_a14bdb803209_4 (e : Evidence) :
    review check_a14bdb803209_4 e = .met ↔ fulfilled check_a14bdb803209_4 e :=
  met_iff check_a14bdb803209_4 e
example : tests check_a14bdb803209_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第三十八条（节选）　细河流域污水处理单位应当合理设置与抗风险能力相匹配的环境应急措施，
办理程度核对
-/
def check_99b2301e1739_38 : Rule := ⟨"细河流域污水处理单位", .quality, "合理", "设置与抗风险能力相匹配的环境应急措施"⟩
theorem rule_99b2301e1739_38 (e : Evidence) :
    review check_99b2301e1739_38 e = .met ↔ fulfilled check_99b2301e1739_38 e :=
  met_iff check_99b2301e1739_38 e
example : tests check_99b2301e1739_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
