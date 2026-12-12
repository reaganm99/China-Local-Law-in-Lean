import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第六条（节选）　非居民用户的室内温度应当符合设计规范标准要求。
符合要求核对
-/
def check_1ea02266a5bf_6 : Rule := ⟨"非居民用户的室内温度", none, .matchRule, "设计规范标准要求",
    "设计规范标准要求", [], none⟩
theorem rule_1ea02266a5bf_6 (e : Evidence) :
    review check_1ea02266a5bf_6 e = .unmet ↔ gap check_1ea02266a5bf_6 e :=
  gap_iff check_1ea02266a5bf_6 e
example : tests check_1ea02266a5bf_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
