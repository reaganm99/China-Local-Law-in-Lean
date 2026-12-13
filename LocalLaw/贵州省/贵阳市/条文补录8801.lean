import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第二十三条（节选）　本条例施行前已为犬只强制免疫、已办理养犬证登记的，养犬人应当在本条例施行后及时植入电子标识，并登陆养犬管理信息系统，
明示并列义务同案核对
-/
def check_36189ff49cb2_23 : Rule :=
  ⟨"本条例施行前已为犬只强制免疫、已办理养犬证登记的，养犬人应当", "在本条例施行后及时植入电子标识", "登陆养犬管理信息系统"⟩
theorem rule_36189ff49cb2_23 (e : Evidence) :
    review check_36189ff49cb2_23 e = .both ↔ e.scope = .yes ∧ e.record check_36189ff49cb2_23.first = .yes ∧
    e.record check_36189ff49cb2_23.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_36189ff49cb2_23 e
example : tests check_36189ff49cb2_23 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
