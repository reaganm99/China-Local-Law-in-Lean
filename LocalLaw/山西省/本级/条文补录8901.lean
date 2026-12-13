import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第四十六条（节选）　违反本条例规定，建设单位对不符合民用建筑节能强制性标准的民用建筑项目出具竣工验收合格报告的，由县级以上人民政府建设主管部门责令改正，
责令改正事项核对
-/
def check_fe8bf1208709_46 : Rule :=
  ⟨"违反本条例规定，建设单位对不符合民用建筑节能强制性标准的民用建筑项目出具竣工验收合格报告的", "县级以上人民政府建设主管部门", "改正", .unspecified⟩
theorem rule_fe8bf1208709_46 (e : Evidence) :
    review check_fe8bf1208709_46 e = .matched ↔ confirmed check_fe8bf1208709_46 e :=
  matched_iff check_fe8bf1208709_46 e
example : tests check_fe8bf1208709_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
