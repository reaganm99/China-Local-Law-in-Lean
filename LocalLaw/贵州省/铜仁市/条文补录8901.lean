import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第五十条（节选）　违反本条例第三十五条第二款规定，未取得相关证书擅自作业的，由县级人民政府交通运输、渔业渔政等主管部门责令停止作业；
责令停止事项核对
-/
def check_93fc3bbf704f_50 : Rule :=
  ⟨"违反本条例第三十五条第二款规定，未取得相关证书擅自作业的", "县级人民政府交通运输、渔业渔政等主管部门", "停止作业", .unspecified⟩
theorem rule_93fc3bbf704f_50 (e : Evidence) :
    review check_93fc3bbf704f_50 e = .matched ↔ confirmed check_93fc3bbf704f_50 e :=
  matched_iff check_93fc3bbf704f_50 e
example : tests check_93fc3bbf704f_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
