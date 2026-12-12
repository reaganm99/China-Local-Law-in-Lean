import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第三条（节选）　从事保护区保护、规划、管理、利用和建设活动，应当遵守本条例。
遵守执行核对
-/
def check_8b0ce4593f62_3 : Rule := ⟨"从事保护区保护、规划、管理、利用和建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8b0ce4593f62_3 (e : Evidence) :
    review check_8b0ce4593f62_3 e = .unmet ↔ gap check_8b0ce4593f62_3 e :=
  gap_iff check_8b0ce4593f62_3 e
example : tests check_8b0ce4593f62_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
