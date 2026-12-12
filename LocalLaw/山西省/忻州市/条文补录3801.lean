import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第三条（节选）　有机旱作农业发展应当坚持绿色发展与生态和谐、传统旱作与现代农业、科学研究与生产推广、示范引领与整体推进、政府引导与市场运作相结合的原则。
原则适用核对
-/
def check_f9ee8a9e03da_3 : Rule := ⟨"有机旱作农业发展", none, .principle, "绿色发展与生态和谐、传统旱作与现代农业、科学研究与生产推广、示范引领与整体推进、政府引导与市场运作相结合的原则",
    "绿色发展与生态和谐、传统旱作与现代农业、科学研究与生产推广、示范引领与整体推进、政府引导与市场运作相结合的原则", [], none⟩
theorem rule_f9ee8a9e03da_3 (e : Evidence) :
    review check_f9ee8a9e03da_3 e = .unmet ↔ gap check_f9ee8a9e03da_3 e :=
  gap_iff check_f9ee8a9e03da_3 e
example : tests check_f9ee8a9e03da_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
