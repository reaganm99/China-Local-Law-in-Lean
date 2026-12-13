import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十六条（节选）　违反本条例第九条第一款规定，乡（镇）人民政府（街道办事处）委托不具有相应资质等级的单位编制村庄规划的，由上级人民政府责令改正，
责令改正事项核对
-/
def check_f1fafba5e8d3_36 : Rule :=
  ⟨"违反本条例第九条第一款规定，乡（镇）人民政府（街道办事处）委托不具有相应资质等级的单位编制村庄规划的", "上级人民政府", "改正", .unspecified⟩
theorem rule_f1fafba5e8d3_36 (e : Evidence) :
    review check_f1fafba5e8d3_36 e = .matched ↔ confirmed check_f1fafba5e8d3_36 e :=
  matched_iff check_f1fafba5e8d3_36 e
example : tests check_f1fafba5e8d3_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
