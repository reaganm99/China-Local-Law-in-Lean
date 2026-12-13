import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十二条（节选）　违反本条例规定，收集、运输生活垃圾的车辆未采取密闭或者其他措施防止遗撒的，由县级以上人民政府环境卫生主管部门责令改正，
责令改正事项核对
-/
def check_1710a407b6c0_32 : Rule :=
  ⟨"违反本条例规定，收集、运输生活垃圾的车辆未采取密闭或者其他措施防止遗撒的", "县级以上人民政府环境卫生主管部门", "改正", .unspecified⟩
theorem rule_1710a407b6c0_32 (e : Evidence) :
    review check_1710a407b6c0_32 e = .matched ↔ confirmed check_1710a407b6c0_32 e :=
  matched_iff check_1710a407b6c0_32 e
example : tests check_1710a407b6c0_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十三条（节选）　违反本条例规定，从事生活垃圾经营性清扫、收集、运输的企业未在规定的时间内及时清扫、收运生活垃圾的，或者作业完成后未及时对收集设施保洁复位、清理作业场地的，由县级以上人民政府环境卫生主管部门责令限期改正，
责令限期改正事项核对
-/
def check_1710a407b6c0_33 : Rule :=
  ⟨"违反本条例规定，从事生活垃圾经营性清扫、收集、运输的企业未在规定的时间内及时清扫、收运生活垃圾的，或者作业完成后未及时对收集设施保洁复位、清理作业场地的", "县级以上人民政府环境卫生主管部门", "改正", .deadline⟩
theorem rule_1710a407b6c0_33 (e : Evidence) :
    review check_1710a407b6c0_33 e = .matched ↔ confirmed check_1710a407b6c0_33 e :=
  matched_iff check_1710a407b6c0_33 e
example : tests check_1710a407b6c0_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十四条（节选）　生活垃圾经营性处置企业未履行本条例第十九条规定的义务，由县级以上人民政府环境卫生主管部门责令限期改正，
责令限期改正事项核对
-/
def check_1710a407b6c0_34 : Rule :=
  ⟨"生活垃圾经营性处置企业未履行本条例第十九条规定的义务", "县级以上人民政府环境卫生主管部门", "改正", .deadline⟩
theorem rule_1710a407b6c0_34 (e : Evidence) :
    review check_1710a407b6c0_34 e = .matched ↔ confirmed check_1710a407b6c0_34 e :=
  matched_iff check_1710a407b6c0_34 e
example : tests check_1710a407b6c0_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
