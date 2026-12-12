import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四条（节选）　机动车停车治理，应当坚持科学规划、分类施策、政府引导、市场运作、建管并重、方便群众的原则。
原则适用核对
-/
def check_ce0b4a0c23b1_4 : Rule := ⟨"机动车停车治理，", none, .principle, "科学规划、分类施策、政府引导、市场运作、建管并重、方便群众的原则",
    "科学规划、分类施策、政府引导、市场运作、建管并重、方便群众的原则", [], none⟩
theorem rule_ce0b4a0c23b1_4 (e : Evidence) :
    review check_ce0b4a0c23b1_4 e = .unmet ↔ gap check_ce0b4a0c23b1_4 e :=
  gap_iff check_ce0b4a0c23b1_4 e
example : tests check_ce0b4a0c23b1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
