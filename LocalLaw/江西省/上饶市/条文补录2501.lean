import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第二十三条（节选）　对历史文化名镇（村）、传统村落进行旅游和商业项目开发，应当科学评估环境承载能力，
办理程度核对
-/
def check_fb85eb19f931_23 : Rule := ⟨"对历史文化名镇（村）、传统村落进行旅游和商业项目开发，", .quality, "科学", "评估环境承载能力"⟩
theorem rule_fb85eb19f931_23 (e : Evidence) :
    review check_fb85eb19f931_23 e = .met ↔ fulfilled check_fb85eb19f931_23 e :=
  met_iff check_fb85eb19f931_23 e
example : tests check_fb85eb19f931_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
