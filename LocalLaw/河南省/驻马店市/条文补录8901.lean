import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十八条（节选）　违反本条例第十九条第三项规定，未建立燃气管网地理信息系统的，由燃气主管部门或者其他负有监督管理职责的部门责令限期改正；
责令限期改正事项核对
-/
def check_7a125f218c58_38 : Rule :=
  ⟨"违反本条例第十九条第三项规定，未建立燃气管网地理信息系统的", "燃气主管部门或者其他负有监督管理职责的部门", "改正", .deadline⟩
theorem rule_7a125f218c58_38 (e : Evidence) :
    review check_7a125f218c58_38 e = .matched ↔ confirmed check_7a125f218c58_38 e :=
  matched_iff check_7a125f218c58_38 e
example : tests check_7a125f218c58_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第四十二条（节选）　违反本条例第三十四条第一款规定，未安装使用燃气泄漏安全保护装置或者未按照规定检测的，由燃气主管部门或者其他负有监督管理职责的部门责令限期改正；
责令限期改正事项核对
-/
def check_7a125f218c58_42 : Rule :=
  ⟨"违反本条例第三十四条第一款规定，未安装使用燃气泄漏安全保护装置或者未按照规定检测的", "燃气主管部门或者其他负有监督管理职责的部门", "改正", .deadline⟩
theorem rule_7a125f218c58_42 (e : Evidence) :
    review check_7a125f218c58_42 e = .matched ↔ confirmed check_7a125f218c58_42 e :=
  matched_iff check_7a125f218c58_42 e
example : tests check_7a125f218c58_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
