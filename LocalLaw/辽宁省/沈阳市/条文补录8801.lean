import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第八条（节选）　公共体育设施的建设用地应当不低于国家对公共体育设施用地定额规定的指标，并纳入土地利用总体规划。
明示并列义务同案核对
-/
def check_e2642e249346_8 : Rule :=
  ⟨"公共体育设施的建设用地应当", "不低于国家对公共体育设施用地定额规定的指标", "纳入土地利用总体规划"⟩
theorem rule_e2642e249346_8 (e : Evidence) :
    review check_e2642e249346_8 e = .both ↔ e.scope = .yes ∧ e.record check_e2642e249346_8.first = .yes ∧
    e.record check_e2642e249346_8.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_e2642e249346_8 e
example : tests check_e2642e249346_8 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十四条（节选）　区、县（市）城建档案馆（室）应当于每年六月底前向市城建档案馆移交新增的城建档案目录，并备份新增的城建档案数据。
明示并列义务同案核对
-/
def check_0567c9cbefc0_14 : Rule :=
  ⟨"区、县（市）城建档案馆（室）应当", "于每年六月底前向市城建档案馆移交新增的城建档案目录", "备份新增的城建档案数据"⟩
theorem rule_0567c9cbefc0_14 (e : Evidence) :
    review check_0567c9cbefc0_14 e = .both ↔ e.scope = .yes ∧ e.record check_0567c9cbefc0_14.first = .yes ∧
    e.record check_0567c9cbefc0_14.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0567c9cbefc0_14 e
example : tests check_0567c9cbefc0_14 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
