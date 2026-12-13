import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第二十五条（节选）　违反本条例第十五条、第十六条规定，餐饮服务业经营者未按照规定安装油烟净化等污染防治设施，未保持油烟净化等污染防治设施正常使用，或者未采取有效措施，致使超过排放标准排放油烟污染物的，由城市管理主管部门责令改正，
责令改正事项核对
-/
def check_641d34ee6e63_25 : Rule :=
  ⟨"违反本条例第十五条、第十六条规定，餐饮服务业经营者未按照规定安装油烟净化等污染防治设施，未保持油烟净化等污染防治设施正常使用，或者未采取有效措施，致使超过排放标准排放油烟污染物的", "城市管理主管部门", "改正", .unspecified⟩
theorem rule_641d34ee6e63_25 (e : Evidence) :
    review check_641d34ee6e63_25 e = .matched ↔ confirmed check_641d34ee6e63_25 e :=
  matched_iff check_641d34ee6e63_25 e
example : tests check_641d34ee6e63_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
