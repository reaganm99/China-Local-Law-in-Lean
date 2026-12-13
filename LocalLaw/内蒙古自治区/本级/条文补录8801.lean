import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十五条（节选）　候选人的提名人或者推荐人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_f3c0ede61e6b_45 : Rule :=
  ⟨"候选人的提名人或者推荐人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_f3c0ede61e6b_45 (e : Evidence) :
    review check_f3c0ede61e6b_45 e = .both ↔ e.scope = .yes ∧ e.record check_f3c0ede61e6b_45.first = .yes ∧
    e.record check_f3c0ede61e6b_45.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f3c0ede61e6b_45 e
example : tests check_f3c0ede61e6b_45 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十四条（节选）　燃气经营者应当按照安全保护方案的约定履行监护职责，并进行现场指导。
明示并列义务同案核对
-/
def check_ef5ac17367ca_44 : Rule :=
  ⟨"燃气经营者应当", "按照安全保护方案的约定履行监护职责", "进行现场指导"⟩
theorem rule_ef5ac17367ca_44 (e : Evidence) :
    review check_ef5ac17367ca_44 e = .both ↔ e.scope = .yes ∧ e.record check_ef5ac17367ca_44.first = .yes ∧
    e.record check_ef5ac17367ca_44.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_ef5ac17367ca_44 e
example : tests check_ef5ac17367ca_44 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第八条（节选）　从事制造、修理计量器具的企业、事业单位和个体工商户，应当具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备等，并满足安全要求。
明示并列义务同案核对
-/
def check_67c8054eef66_8 : Rule :=
  ⟨"从事制造、修理计量器具的企业、事业单位和个体工商户，应当", "具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备等", "满足安全要求"⟩
theorem rule_67c8054eef66_8 (e : Evidence) :
    review check_67c8054eef66_8 e = .both ↔ e.scope = .yes ∧ e.record check_67c8054eef66_8.first = .yes ∧
    e.record check_67c8054eef66_8.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_67c8054eef66_8 e
example : tests check_67c8054eef66_8 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
