import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第四条（节选）　海绵城市建设管理应当遵循生态优先、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_6807aac419f3_4 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态优先、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则",
    "生态优先、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_6807aac419f3_4 (e : Evidence) :
    review check_6807aac419f3_4 e = .unmet ↔ gap check_6807aac419f3_4 e :=
  gap_iff check_6807aac419f3_4 e
example : tests check_6807aac419f3_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
