import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三十七条（节选）　国有不可移动文物的使用人、非国有不可移动文物的所有人违反本条例第二十二条规定，拒不承担保护维修责任的，由市、区（市）县文物主管部门责令改正；
责令改正事项核对
-/
def check_188a14e6b874_37 : Rule :=
  ⟨"国有不可移动文物的使用人、非国有不可移动文物的所有人违反本条例第二十二条规定，拒不承担保护维修责任的", "市、区（市）县文物主管部门", "改正", .unspecified⟩
theorem rule_188a14e6b874_37 (e : Evidence) :
    review check_188a14e6b874_37 e = .matched ↔ confirmed check_188a14e6b874_37 e :=
  matched_iff check_188a14e6b874_37 e
example : tests check_188a14e6b874_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
