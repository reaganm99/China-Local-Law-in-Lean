import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第十六条（节选）　市、县（区）人民政府环境卫生治理应当注重保持自然景观和人文风貌，并充分利用区域地理优势，
明示并列义务同案核对
-/
def check_872408d1a3ee_16 : Rule :=
  ⟨"市、县（区）人民政府环境卫生治理应当", "注重保持自然景观和人文风貌", "充分利用区域地理优势"⟩
theorem rule_872408d1a3ee_16 (e : Evidence) :
    review check_872408d1a3ee_16 e = .both ↔ e.scope = .yes ∧ e.record check_872408d1a3ee_16.first = .yes ∧
    e.record check_872408d1a3ee_16.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_872408d1a3ee_16 e
example : tests check_872408d1a3ee_16 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
