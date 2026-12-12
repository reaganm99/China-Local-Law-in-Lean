import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第三条（节选）　小型农田水利设施建设与管护工作应当坚持政府主导、统筹规划、因地制宜、民办公助、节水高效、建管并重的原则。
原则适用核对
-/
def check_eb61a839c594_3 : Rule := ⟨"小型农田水利设施建设与管护工作", none, .principle, "政府主导、统筹规划、因地制宜、民办公助、节水高效、建管并重的原则",
    "政府主导、统筹规划、因地制宜、民办公助、节水高效、建管并重的原则", [], none⟩
theorem rule_eb61a839c594_3 (e : Evidence) :
    review check_eb61a839c594_3 e = .unmet ↔ gap check_eb61a839c594_3 e :=
  gap_iff check_eb61a839c594_3 e
example : tests check_eb61a839c594_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
