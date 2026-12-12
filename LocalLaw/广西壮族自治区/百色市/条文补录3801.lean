import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第四条（节选）　旧石器时代遗址保护应当遵循保护为主、属地管理、科学规划、合理利用的原则。
原则适用核对
-/
def check_751e73347d25_4 : Rule := ⟨"旧石器时代遗址保护", none, .principle, "保护为主、属地管理、科学规划、合理利用的原则",
    "保护为主、属地管理、科学规划、合理利用的原则", [], none⟩
theorem rule_751e73347d25_4 (e : Evidence) :
    review check_751e73347d25_4 e = .unmet ↔ gap check_751e73347d25_4 e :=
  gap_iff check_751e73347d25_4 e
example : tests check_751e73347d25_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
