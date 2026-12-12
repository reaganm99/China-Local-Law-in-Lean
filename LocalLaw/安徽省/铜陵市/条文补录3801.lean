import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第四条（节选）　养犬管理应当遵循政府监管、养犬人自律、社会参与和公众监督相结合的原则。
原则适用核对
-/
def check_50f446337642_4 : Rule := ⟨"养犬管理", none, .principle, "政府监管、养犬人自律、社会参与和公众监督相结合的原则",
    "政府监管、养犬人自律、社会参与和公众监督相结合的原则", [], none⟩
theorem rule_50f446337642_4 (e : Evidence) :
    review check_50f446337642_4 e = .unmet ↔ gap check_50f446337642_4 e :=
  gap_iff check_50f446337642_4 e
example : tests check_50f446337642_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第四条（节选）　生活垃圾分类管理工作应当遵循政府推动、全民参与、城乡统筹、因地制宜的原则。
原则适用核对
-/
def check_31ab88d00845_4 : Rule := ⟨"生活垃圾分类管理工作", none, .principle, "政府推动、全民参与、城乡统筹、因地制宜的原则",
    "政府推动、全民参与、城乡统筹、因地制宜的原则", [], none⟩
theorem rule_31ab88d00845_4 (e : Evidence) :
    review check_31ab88d00845_4 e = .unmet ↔ gap check_31ab88d00845_4 e :=
  gap_iff check_31ab88d00845_4 e
example : tests check_31ab88d00845_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
