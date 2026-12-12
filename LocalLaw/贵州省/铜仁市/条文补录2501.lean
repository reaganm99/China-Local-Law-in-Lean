import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第七条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_dfa8fd5d6c45_7 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_dfa8fd5d6c45_7 (e : Evidence) :
    review check_dfa8fd5d6c45_7 e = .met ↔ fulfilled check_dfa8fd5d6c45_7 e :=
  met_iff check_dfa8fd5d6c45_7 e
example : tests check_dfa8fd5d6c45_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十二条（节选）　有关专门委员会、法工委应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_dfa8fd5d6c45_12 : Rule := ⟨"有关专门委员会、法工委", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_dfa8fd5d6c45_12 (e : Evidence) :
    review check_dfa8fd5d6c45_12 e = .met ↔ fulfilled check_dfa8fd5d6c45_12 e :=
  met_iff check_dfa8fd5d6c45_12 e
example : tests check_dfa8fd5d6c45_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第三十七条（节选）　在梵净山举办文化、体育、民俗、节庆等大型活动以及大型演出、影视拍摄活动的单位和个人，应当依法办理审批手续；
行动合法性核对
-/
def check_8ecb6571db9f_37 : Rule := ⟨"在梵净山举办文化、体育、民俗、节庆等大型活动以及大型演出、影视拍摄活动的单位和个人，", .lawful, "依法", "办理审批手续"⟩
theorem rule_8ecb6571db9f_37 (e : Evidence) :
    review check_8ecb6571db9f_37 e = .met ↔ fulfilled check_8ecb6571db9f_37 e :=
  met_iff check_8ecb6571db9f_37 e
example : tests check_8ecb6571db9f_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
