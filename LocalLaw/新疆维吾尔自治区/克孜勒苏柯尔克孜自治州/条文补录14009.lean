import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十五条（节选）　供热企业违反本条例第二十三条第一款规定，未按规定时间供热的，由县（市）人民政府住房和城乡建设主管部门责令限期改正，
责令限期改正事项核对
-/
def check_787e04958ef7_35 : Rule :=
  ⟨"供热企业违反本条例第二十三条第一款规定，未按规定时间供热的", "县（市）人民政府住房和城乡建设主管部门", "改正", .deadline⟩
theorem rule_787e04958ef7_35 (e : Evidence) :
    review check_787e04958ef7_35 e = .matched ↔ confirmed check_787e04958ef7_35 e :=
  matched_iff check_787e04958ef7_35 e
example : tests check_787e04958ef7_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
