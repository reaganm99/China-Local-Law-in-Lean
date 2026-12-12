import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第九条（节选）　责任区的责任人应当按照本条例的规定，维护好责任区的市容环境卫生。
依规办理核对
-/
def check_8c7b31f3f7b5_9 : Rule := ⟨"责任区的责任人", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "维护好责任区的市容环境卫生"⟩
theorem rule_8c7b31f3f7b5_9 (e : Evidence) :
    review check_8c7b31f3f7b5_9 e = .unmet ↔ gap check_8c7b31f3f7b5_9 e :=
  gap_iff check_8c7b31f3f7b5_9 e
example : tests check_8c7b31f3f7b5_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
