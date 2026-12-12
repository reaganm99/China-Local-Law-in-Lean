import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_946b43d36635_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_946b43d36635_3 (e : Evidence) :
    review check_946b43d36635_3 e = .unmet ↔ gap check_946b43d36635_3 e :=
  gap_iff check_946b43d36635_3 e
example : tests check_946b43d36635_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
