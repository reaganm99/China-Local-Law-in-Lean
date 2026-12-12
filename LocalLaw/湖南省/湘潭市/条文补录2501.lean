import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第三十八条（节选）　常务委员会法制工作委员会编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_465b776b4f52_38 : Rule := ⟨"常务委员会法制工作委员会编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_465b776b4f52_38 (e : Evidence) :
    review check_465b776b4f52_38 e = .met ↔ fulfilled check_465b776b4f52_38 e :=
  met_iff check_465b776b4f52_38 e
example : tests check_465b776b4f52_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第九条（节选）　城市绿化应当充分利用原有自然山体、水体、植被和历史文化遗址等自然、人文条件，
办理程度核对
-/
def check_5ac078019551_9 : Rule := ⟨"城市绿化", .quality, "充分", "利用原有自然山体、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_5ac078019551_9 (e : Evidence) :
    review check_5ac078019551_9 e = .met ↔ fulfilled check_5ac078019551_9 e :=
  met_iff check_5ac078019551_9 e
example : tests check_5ac078019551_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
