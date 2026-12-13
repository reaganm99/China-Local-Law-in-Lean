import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十五条（节选）　违反本条例第十二条规定的，在特定区域外开展游览活动的，由赛里木湖管理机构责令改正；
责令改正事项核对
-/
def check_3f5eb158991d_35 : Rule :=
  ⟨"违反本条例第十二条规定的，在特定区域外开展游览活动的", "赛里木湖管理机构", "改正", .unspecified⟩
theorem rule_3f5eb158991d_35 (e : Evidence) :
    review check_3f5eb158991d_35 e = .matched ↔ confirmed check_3f5eb158991d_35 e :=
  matched_iff check_3f5eb158991d_35 e
example : tests check_3f5eb158991d_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
