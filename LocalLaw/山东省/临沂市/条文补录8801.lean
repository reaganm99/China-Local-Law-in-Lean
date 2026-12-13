import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十九条（节选）　修改总体规划前，原组织编制机关应当对规划实施情况进行总结，并向原审批机关提出专题报告，
明示并列义务同案核对
-/
def check_d85671a16a8c_19 : Rule :=
  ⟨"修改总体规划前，原组织编制机关应当", "对规划实施情况进行总结", "向原审批机关提出专题报告"⟩
theorem rule_d85671a16a8c_19 (e : Evidence) :
    review check_d85671a16a8c_19 e = .both ↔ e.scope = .yes ∧ e.record check_d85671a16a8c_19.first = .yes ∧
    e.record check_d85671a16a8c_19.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d85671a16a8c_19 e
example : tests check_d85671a16a8c_19 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
