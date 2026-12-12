import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第十四条（节选）　新建、改建、扩建居民住宅区，应当按照有关规定配建体育场地设施。
依规办理核对
-/
def check_01a8c92a13f5_14 : Rule := ⟨"新建、改建、扩建居民住宅区，", none, .applyRule, "有关规定",
    "有关规定", [], some "配建体育场地设施"⟩
theorem rule_01a8c92a13f5_14 (e : Evidence) :
    review check_01a8c92a13f5_14 e = .unmet ↔ gap check_01a8c92a13f5_14 e :=
  gap_iff check_01a8c92a13f5_14 e
example : tests check_01a8c92a13f5_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
