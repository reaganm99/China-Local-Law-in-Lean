import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三十三条（节选）　违反本条例第六条第二款规定，侵占、挪用文物保护管理专项资金的，由上级机关责令限期归还，
责令限期改正事项核对
-/
def check_43395950b01d_33 : Rule :=
  ⟨"违反本条例第六条第二款规定，侵占、挪用文物保护管理专项资金的", "上级机关", "归还", .deadline⟩
theorem rule_43395950b01d_33 (e : Evidence) :
    review check_43395950b01d_33 e = .matched ↔ confirmed check_43395950b01d_33 e :=
  matched_iff check_43395950b01d_33 e
example : tests check_43395950b01d_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第二十一条（节选）　违反本条例第六条第二款规定，侵占、挪用学前教育经费的，由上级机关责令限期归还，
责令限期改正事项核对
-/
def check_fc7537a5f477_21 : Rule :=
  ⟨"违反本条例第六条第二款规定，侵占、挪用学前教育经费的", "上级机关", "归还", .deadline⟩
theorem rule_fc7537a5f477_21 (e : Evidence) :
    review check_fc7537a5f477_21 e = .matched ↔ confirmed check_fc7537a5f477_21 e :=
  matched_iff check_fc7537a5f477_21 e
example : tests check_fc7537a5f477_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第二十二条（节选）　违反本条例第十条第四款规定，未经许可擅自设立幼儿园的，由教育行政部门责令限期改正。
责令限期改正事项核对
-/
def check_fc7537a5f477_22 : Rule :=
  ⟨"违反本条例第十条第四款规定，未经许可擅自设立幼儿园的", "教育行政部门", "改正", .deadline⟩
theorem rule_fc7537a5f477_22 (e : Evidence) :
    review check_fc7537a5f477_22 e = .matched ↔ confirmed check_fc7537a5f477_22 e :=
  matched_iff check_fc7537a5f477_22 e
example : tests check_fc7537a5f477_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
