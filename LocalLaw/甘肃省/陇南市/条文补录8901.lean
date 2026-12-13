import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第三十七条（节选）　违反本条例第十七条规定，擅自改变公共停车场、专用停车场用途、缩小使用范围或者改变公共停车位为专用停车位，或者违法施划停车位的，由市、县（区）住建部门或者城市管理部门责令限期改正，
责令限期改正事项核对
-/
def check_0eab1c420efe_37 : Rule :=
  ⟨"违反本条例第十七条规定，擅自改变公共停车场、专用停车场用途、缩小使用范围或者改变公共停车位为专用停车位，或者违法施划停车位的", "市、县（区）住建部门或者城市管理部门", "改正", .deadline⟩
theorem rule_0eab1c420efe_37 (e : Evidence) :
    review check_0eab1c420efe_37 e = .matched ↔ confirmed check_0eab1c420efe_37 e :=
  matched_iff check_0eab1c420efe_37 e
example : tests check_0eab1c420efe_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
