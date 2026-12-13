import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十五条（节选）　违反本条例第十四条第一项、第二项、第三项、第四项、第六项规定的，由县级以上市场监督管理部门责令停止违法行为，
责令停止事项核对
-/
def check_b37d833d52df_35 : Rule :=
  ⟨"违反本条例第十四条第一项、第二项、第三项、第四项、第六项规定的", "县级以上市场监督管理部门", "停止违法行为", .unspecified⟩
theorem rule_b37d833d52df_35 (e : Evidence) :
    review check_b37d833d52df_35 e = .matched ↔ confirmed check_b37d833d52df_35 e :=
  matched_iff check_b37d833d52df_35 e
example : tests check_b37d833d52df_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十条（节选）　违反本条例第二十五条第一项、第三项规定的，由被委托机构责令限期整改，
责令限期改正事项核对
-/
def check_b37d833d52df_40 : Rule :=
  ⟨"违反本条例第二十五条第一项、第三项规定的", "被委托机构", "整改", .deadline⟩
theorem rule_b37d833d52df_40 (e : Evidence) :
    review check_b37d833d52df_40 e = .matched ↔ confirmed check_b37d833d52df_40 e :=
  matched_iff check_b37d833d52df_40 e
example : tests check_b37d833d52df_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
