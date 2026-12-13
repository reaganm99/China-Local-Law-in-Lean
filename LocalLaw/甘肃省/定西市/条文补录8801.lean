import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四十三条（节选）　街道办事处、乡镇人民政府应当对本辖区内物业服务人进行督促检查并进行年度综合评定。
明示并列义务同案核对
-/
def check_a5538cdc7801_43 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当", "对本辖区内物业服务人进行督促检查", "进行年度综合评定"⟩
theorem rule_a5538cdc7801_43 (e : Evidence) :
    review check_a5538cdc7801_43 e = .both ↔ e.scope = .yes ∧ e.record check_a5538cdc7801_43.first = .yes ∧
    e.record check_a5538cdc7801_43.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a5538cdc7801_43 e
example : tests check_a5538cdc7801_43 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
