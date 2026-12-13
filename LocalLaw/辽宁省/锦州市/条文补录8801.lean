import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十八条（节选）　经允许进入公园的车辆，应当按照限定的速度和路线行驶并在指定的地点有序停放。
明示并列义务同案核对
-/
def check_d9fef56c45ff_18 : Rule :=
  ⟨"经允许进入公园的车辆，应当", "按照限定的速度和路线行驶", "在指定的地点有序停放"⟩
theorem rule_d9fef56c45ff_18 (e : Evidence) :
    review check_d9fef56c45ff_18 e = .both ↔ e.scope = .yes ∧ e.record check_d9fef56c45ff_18.first = .yes ∧
    e.record check_d9fef56c45ff_18.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d9fef56c45ff_18 e
example : tests check_d9fef56c45ff_18 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
