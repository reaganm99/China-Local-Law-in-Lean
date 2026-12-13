import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第五条（节选）　应当有适当数量的妇女代表，并逐步提高妇女代表的比例。
明示并列义务同案核对
-/
def check_85a0262c198f_5 : Rule :=
  ⟨"应当", "有适当数量的妇女代表", "逐步提高妇女代表的比例"⟩
theorem rule_85a0262c198f_5 (e : Evidence) :
    review check_85a0262c198f_5 e = .both ↔ e.scope = .yes ∧ e.record check_85a0262c198f_5.first = .yes ∧
    e.record check_85a0262c198f_5.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_85a0262c198f_5 e
example : tests check_85a0262c198f_5 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十三条（节选）　在河道管理范围内采砂、取土等，应当依法报经批准，并按照批准的范围、时间、地点和作业方式开采，
明示并列义务同案核对
-/
def check_3744af96fb70_13 : Rule :=
  ⟨"在河道管理范围内采砂、取土等，应当", "依法报经批准", "按照批准的范围、时间、地点和作业方式开采"⟩
theorem rule_3744af96fb70_13 (e : Evidence) :
    review check_3744af96fb70_13 e = .both ↔ e.scope = .yes ∧ e.record check_3744af96fb70_13.first = .yes ∧
    e.record check_3744af96fb70_13.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_3744af96fb70_13 e
example : tests check_3744af96fb70_13 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
