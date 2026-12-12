import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十六条（节选）　社会公共场所、公共交通工具、建筑工地围挡等显著位置和户外广告电子屏、公交候车亭、电梯间广告屏等设施平台，应当按照有关规定发布、展示公益广告。
依规办理核对
-/
def check_1b3c8297760d_26 : Rule := ⟨"社会公共场所、公共交通工具、建筑工地围挡等显著位置和户外广告电子屏、公交候车亭、电梯间广告屏等设施平台，", none, .applyRule, "有关规定",
    "有关规定", [], some "发布、展示公益广告"⟩
theorem rule_1b3c8297760d_26 (e : Evidence) :
    review check_1b3c8297760d_26 e = .unmet ↔ gap check_1b3c8297760d_26 e :=
  gap_iff check_1b3c8297760d_26 e
example : tests check_1b3c8297760d_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
