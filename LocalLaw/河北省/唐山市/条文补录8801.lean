import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十三条（节选）　超限车辆或者履带车需要通过城市桥涵的，应当经行政审批部门批准，并按照规定在市政工程设施管理部门监护下通行，
明示并列义务同案核对
-/
def check_935e61382b9c_23 : Rule :=
  ⟨"超限车辆或者履带车需要通过城市桥涵的，应当", "经行政审批部门批准", "按照规定在市政工程设施管理部门监护下通行"⟩
theorem rule_935e61382b9c_23 (e : Evidence) :
    review check_935e61382b9c_23 e = .both ↔ e.scope = .yes ∧ e.record check_935e61382b9c_23.first = .yes ∧
    e.record check_935e61382b9c_23.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_935e61382b9c_23 e
example : tests check_935e61382b9c_23 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
