import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第二条（节选）　燃气工作应当坚持规划引领、保障安全、稳定供应、规范服务、节能环保、智慧高效和建管并重的原则。
原则适用核对
-/
def check_bffdb70d1a41_2 : Rule := ⟨"燃气工作", none, .principle, "规划引领、保障安全、稳定供应、规范服务、节能环保、智慧高效和建管并重的原则",
    "规划引领、保障安全、稳定供应、规范服务、节能环保、智慧高效和建管并重的原则", [], none⟩
theorem rule_bffdb70d1a41_2 (e : Evidence) :
    review check_bffdb70d1a41_2 e = .unmet ↔ gap check_bffdb70d1a41_2 e :=
  gap_iff check_bffdb70d1a41_2 e
example : tests check_bffdb70d1a41_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
