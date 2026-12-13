import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十八条（节选）　发生故障影响供热实施紧急抢修，供热单位应当在抢修施工的同时向有关行政主管部门报告，并按照规定补办手续，
明示并列义务同案核对
-/
def check_9320edbd03ef_48 : Rule :=
  ⟨"发生故障影响供热实施紧急抢修，供热单位应当", "在抢修施工的同时向有关行政主管部门报告", "按照规定补办手续"⟩
theorem rule_9320edbd03ef_48 (e : Evidence) :
    review check_9320edbd03ef_48 e = .both ↔ e.scope = .yes ∧ e.record check_9320edbd03ef_48.first = .yes ∧
    e.record check_9320edbd03ef_48.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_9320edbd03ef_48 e
example : tests check_9320edbd03ef_48 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
