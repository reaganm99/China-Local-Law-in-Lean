import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五十一条（节选）　市市场监管行政主管部门应当建立全市统一的电梯应急处置平台，并接入智慧电梯平台，
明示并列义务同案核对
-/
def check_f55a0c3ff2b0_51 : Rule :=
  ⟨"市市场监管行政主管部门应当", "建立全市统一的电梯应急处置平台", "接入智慧电梯平台"⟩
theorem rule_f55a0c3ff2b0_51 (e : Evidence) :
    review check_f55a0c3ff2b0_51 e = .both ↔ e.scope = .yes ∧ e.record check_f55a0c3ff2b0_51.first = .yes ∧
    e.record check_f55a0c3ff2b0_51.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f55a0c3ff2b0_51 e
example : tests check_f55a0c3ff2b0_51 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
