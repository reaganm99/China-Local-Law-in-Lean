import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第四条（节选）　机动车停车管理应当遵循政府主导、科学规划、社会参与、依法管理、规范经营、便民利民的原则。
原则适用核对
-/
def check_834900aadf97_4 : Rule := ⟨"机动车停车管理", none, .principle, "政府主导、科学规划、社会参与、依法管理、规范经营、便民利民的原则",
    "政府主导、科学规划、社会参与、依法管理、规范经营、便民利民的原则", [], none⟩
theorem rule_834900aadf97_4 (e : Evidence) :
    review check_834900aadf97_4 e = .unmet ↔ gap check_834900aadf97_4 e :=
  gap_iff check_834900aadf97_4 e
example : tests check_834900aadf97_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第三条（节选）　防城江流域水环境保护应当坚持保护优先、预防为主、综合治理、合理利用、公众参与、损害担责的原则。
原则适用核对
-/
def check_dd01acd33b9b_3 : Rule := ⟨"防城江流域水环境保护", none, .principle, "保护优先、预防为主、综合治理、合理利用、公众参与、损害担责的原则",
    "保护优先、预防为主、综合治理、合理利用、公众参与、损害担责的原则", [], none⟩
theorem rule_dd01acd33b9b_3 (e : Evidence) :
    review check_dd01acd33b9b_3 e = .unmet ↔ gap check_dd01acd33b9b_3 e :=
  gap_iff check_dd01acd33b9b_3 e
example : tests check_dd01acd33b9b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
