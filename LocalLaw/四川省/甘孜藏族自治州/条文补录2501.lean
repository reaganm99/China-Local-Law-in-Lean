import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第六条（节选）　河道采砂的规划和实施应当严格执行生态环境保护和安全生产等有关法律法规。
办理程度核对
-/
def check_6a4b5f84a57c_6 : Rule := ⟨"河道采砂的规划和实施", .quality, "严格", "执行生态环境保护和安全生产等有关法律法规"⟩
theorem rule_6a4b5f84a57c_6 (e : Evidence) :
    review check_6a4b5f84a57c_6 e = .met ↔ fulfilled check_6a4b5f84a57c_6 e :=
  met_iff check_6a4b5f84a57c_6 e
example : tests check_6a4b5f84a57c_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
