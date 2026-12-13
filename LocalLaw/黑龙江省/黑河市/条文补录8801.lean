import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十三条（节选）　产生的油污、污水，经营者应当自行收集，并排放到指定的地点，
明示并列义务同案核对
-/
def check_0667f4dd3dec_43 : Rule :=
  ⟨"产生的油污、污水，经营者应当", "自行收集", "排放到指定的地点"⟩
theorem rule_0667f4dd3dec_43 (e : Evidence) :
    review check_0667f4dd3dec_43 e = .both ↔ e.scope = .yes ∧ e.record check_0667f4dd3dec_43.first = .yes ∧
    e.record check_0667f4dd3dec_43.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0667f4dd3dec_43 e
example : tests check_0667f4dd3dec_43 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
