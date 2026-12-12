import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第四条（节选）　城市公园和广场的规划、建设与管理应当遵循政府主导、因地制宜、建管并重、开放共享、便民利民的原则。
原则适用核对
-/
def check_04dc8b47d38f_4 : Rule := ⟨"城市公园和广场的规划、建设与管理", none, .principle, "政府主导、因地制宜、建管并重、开放共享、便民利民的原则",
    "政府主导、因地制宜、建管并重、开放共享、便民利民的原则", [], none⟩
theorem rule_04dc8b47d38f_4 (e : Evidence) :
    review check_04dc8b47d38f_4 e = .unmet ↔ gap check_04dc8b47d38f_4 e :=
  gap_iff check_04dc8b47d38f_4 e
example : tests check_04dc8b47d38f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
