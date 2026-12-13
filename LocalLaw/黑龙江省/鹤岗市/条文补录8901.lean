import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第三十六条（节选）　公园广场行政主管部门、政府管理的公园广场管理机构及其工作人员违反本条例的，由其上级管理部门或者所在单位责令改正；
责令改正事项核对
-/
def check_2908e4d3bf54_36 : Rule :=
  ⟨"公园广场行政主管部门、政府管理的公园广场管理机构及其工作人员违反本条例的", "其上级管理部门或者所在单位", "改正", .unspecified⟩
theorem rule_2908e4d3bf54_36 (e : Evidence) :
    review check_2908e4d3bf54_36 e = .matched ↔ confirmed check_2908e4d3bf54_36 e :=
  matched_iff check_2908e4d3bf54_36 e
example : tests check_2908e4d3bf54_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
