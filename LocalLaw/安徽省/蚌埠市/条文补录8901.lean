import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十九条（节选）　保护单位不履行规定职责或者代表性传承人不履行规定义务的，由市、县、区人民政府文化行政主管部门责令限期改正；
责令限期改正事项核对
-/
def check_c1217b4f2188_29 : Rule :=
  ⟨"保护单位不履行规定职责或者代表性传承人不履行规定义务的", "市、县、区人民政府文化行政主管部门", "改正", .deadline⟩
theorem rule_c1217b4f2188_29 (e : Evidence) :
    review check_c1217b4f2188_29 e = .matched ↔ confirmed check_c1217b4f2188_29 e :=
  matched_iff check_c1217b4f2188_29 e
example : tests check_c1217b4f2188_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
