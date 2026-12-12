import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二条（节选）　本市行政区域内城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_f83da281729f_2 : Rule := ⟨"本市行政区域内城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f83da281729f_2 (e : Evidence) :
    review check_f83da281729f_2 e = .unmet ↔ gap check_f83da281729f_2 e :=
  gap_iff check_f83da281729f_2 e
example : tests check_f83da281729f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
