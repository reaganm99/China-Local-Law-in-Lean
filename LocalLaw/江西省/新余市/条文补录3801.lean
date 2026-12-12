import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三条（节选）　孔目江水体保护应当遵循科学规划、生态优先、预防为主、系统治理、合理利用、依法监管、损害担责的原则。
原则适用核对
-/
def check_44f06a5d86ea_3 : Rule := ⟨"孔目江水体保护", none, .principle, "科学规划、生态优先、预防为主、系统治理、合理利用、依法监管、损害担责的原则",
    "科学规划、生态优先、预防为主、系统治理、合理利用、依法监管、损害担责的原则", [], none⟩
theorem rule_44f06a5d86ea_3 (e : Evidence) :
    review check_44f06a5d86ea_3 e = .unmet ↔ gap check_44f06a5d86ea_3 e :=
  gap_iff check_44f06a5d86ea_3 e
example : tests check_44f06a5d86ea_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
