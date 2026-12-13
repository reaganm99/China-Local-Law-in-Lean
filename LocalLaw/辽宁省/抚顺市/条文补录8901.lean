import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第四十条（节选）　违反本条例第二十条规定，建设工程施工对市政供水设施安全造成危害的，由市城市供水、用水行政主管部门责令停止危害行为；
责令停止事项核对
-/
def check_80292d0d0b18_40 : Rule :=
  ⟨"违反本条例第二十条规定，建设工程施工对市政供水设施安全造成危害的", "市城市供水、用水行政主管部门", "停止危害行为", .unspecified⟩
theorem rule_80292d0d0b18_40 (e : Evidence) :
    review check_80292d0d0b18_40 e = .matched ↔ confirmed check_80292d0d0b18_40 e :=
  matched_iff check_80292d0d0b18_40 e
example : tests check_80292d0d0b18_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十六条（节选）　违反本条例第二十二条第一款规定，拒不缴纳水土保持补偿费的，由县级以上人民政府水行政主管部门责令限期缴纳；
责令限期改正事项核对
-/
def check_6a6006ead327_26 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，拒不缴纳水土保持补偿费的", "县级以上人民政府水行政主管部门", "缴纳", .deadline⟩
theorem rule_6a6006ead327_26 (e : Evidence) :
    review check_6a6006ead327_26 e = .matched ↔ confirmed check_6a6006ead327_26 e :=
  matched_iff check_6a6006ead327_26 e
example : tests check_6a6006ead327_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
