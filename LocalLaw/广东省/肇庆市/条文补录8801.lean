import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十条（节选）　市、县（市、区）人民政府相关部门应当密切关注本行业领域暴雨引发的次生灾害风险，并依照法定职责适时发布本行业相关预警，
明示并列义务同案核对
-/
def check_05738ec084b0_30 : Rule :=
  ⟨"市、县（市、区）人民政府相关部门应当", "密切关注本行业领域暴雨引发的次生灾害风险", "依照法定职责适时发布本行业相关预警"⟩
theorem rule_05738ec084b0_30 (e : Evidence) :
    review check_05738ec084b0_30 e = .both ↔ e.scope = .yes ∧ e.record check_05738ec084b0_30.first = .yes ∧
    e.record check_05738ec084b0_30.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_05738ec084b0_30 e
example : tests check_05738ec084b0_30 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
