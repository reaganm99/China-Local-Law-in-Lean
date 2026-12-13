import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第三十四条（节选）　饮用水水源地供水单位供水水质不符合国家规定标准的，由住房和城乡建设主管部门责令改正，
责令改正事项核对
-/
def check_98f323d8612d_34 : Rule :=
  ⟨"饮用水水源地供水单位供水水质不符合国家规定标准的", "住房和城乡建设主管部门", "改正", .unspecified⟩
theorem rule_98f323d8612d_34 (e : Evidence) :
    review check_98f323d8612d_34 e = .matched ↔ confirmed check_98f323d8612d_34 e :=
  matched_iff check_98f323d8612d_34 e
example : tests check_98f323d8612d_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
