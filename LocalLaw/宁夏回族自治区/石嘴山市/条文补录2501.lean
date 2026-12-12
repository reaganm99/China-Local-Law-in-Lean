import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第三十条（节选）　公共停车场服务收费应当充分听取利益相关方和公众的意见。
办理程度核对
-/
def check_7678dc79ca7b_30 : Rule := ⟨"公共停车场服务收费", .quality, "充分", "听取利益相关方和公众的意见"⟩
theorem rule_7678dc79ca7b_30 (e : Evidence) :
    review check_7678dc79ca7b_30 e = .met ↔ fulfilled check_7678dc79ca7b_30 e :=
  met_iff check_7678dc79ca7b_30 e
example : tests check_7678dc79ca7b_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
