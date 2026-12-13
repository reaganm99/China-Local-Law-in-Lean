import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四十三条（节选）　物业服务合同期限届满，业主大会已经选聘新的物业服务企业的，原物业服务企业应当在物业服务合同终止之日退出物业管理区域，并配合新选聘的物业服务企业办理交接手续，
明示并列义务同案核对
-/
def check_515ba591fc22_43 : Rule :=
  ⟨"物业服务合同期限届满，业主大会已经选聘新的物业服务企业的，原物业服务企业应当", "在物业服务合同终止之日退出物业管理区域", "配合新选聘的物业服务企业办理交接手续"⟩
theorem rule_515ba591fc22_43 (e : Evidence) :
    review check_515ba591fc22_43 e = .both ↔ e.scope = .yes ∧ e.record check_515ba591fc22_43.first = .yes ∧
    e.record check_515ba591fc22_43.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_515ba591fc22_43 e
example : tests check_515ba591fc22_43 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
