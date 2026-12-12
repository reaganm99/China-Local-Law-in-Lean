import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第三条（节选）　山体保护应当遵循保护优先、科学规划、分级管控、公众参与、综合治理、合理利用的原则。
原则适用核对
-/
def check_aa4f062b9e25_3 : Rule := ⟨"山体保护", none, .principle, "保护优先、科学规划、分级管控、公众参与、综合治理、合理利用的原则",
    "保护优先、科学规划、分级管控、公众参与、综合治理、合理利用的原则", [], none⟩
theorem rule_aa4f062b9e25_3 (e : Evidence) :
    review check_aa4f062b9e25_3 e = .unmet ↔ gap check_aa4f062b9e25_3 e :=
  gap_iff check_aa4f062b9e25_3 e
example : tests check_aa4f062b9e25_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
