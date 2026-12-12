import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第四条（节选）　餐饮业油烟污染防治应当坚持源头控制、综合防治、公众参与、损害担责的原则。
原则适用核对
-/
def check_314e030b4cd6_4 : Rule := ⟨"餐饮业油烟污染防治", none, .principle, "源头控制、综合防治、公众参与、损害担责的原则",
    "源头控制、综合防治、公众参与、损害担责的原则", [], none⟩
theorem rule_314e030b4cd6_4 (e : Evidence) :
    review check_314e030b4cd6_4 e = .unmet ↔ gap check_314e030b4cd6_4 e :=
  gap_iff check_314e030b4cd6_4 e
example : tests check_314e030b4cd6_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
