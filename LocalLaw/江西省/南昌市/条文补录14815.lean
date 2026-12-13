import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四十八条（节选）　违反本条例第十六条规定，未经水主管部门对其工程建设方案审查同意，或者未按照水主管部门审查批准的位置、界限在河道、湖泊管理范围内进行工程设施建设活动的，由水主管部门责令停止违法行为，
责令停止事项核对
-/
def check_0baf3510cd0c_48 : Rule :=
  ⟨"违反本条例第十六条规定，未经水主管部门对其工程建设方案审查同意，或者未按照水主管部门审查批准的位置、界限在河道、湖泊管理范围内进行工程设施建设活动的", "水主管部门", "停止违法行为", .unspecified⟩
theorem rule_0baf3510cd0c_48 (e : Evidence) :
    review check_0baf3510cd0c_48 e = .matched ↔ confirmed check_0baf3510cd0c_48 e :=
  matched_iff check_0baf3510cd0c_48 e
example : tests check_0baf3510cd0c_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十九条（节选）　违反本条例规定，擅自挖掘城市道路的，由市政行政管理部门或者其他有关部门责令限期改正，
责令限期改正事项核对
-/
def check_626236e74fa5_39 : Rule :=
  ⟨"违反本条例规定，擅自挖掘城市道路的", "市政行政管理部门或者其他有关部门", "改正", .deadline⟩
theorem rule_626236e74fa5_39 (e : Evidence) :
    review check_626236e74fa5_39 e = .matched ↔ confirmed check_626236e74fa5_39 e :=
  matched_iff check_626236e74fa5_39 e
example : tests check_626236e74fa5_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
