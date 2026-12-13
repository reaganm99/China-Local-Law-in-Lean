import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十五条（节选）　违反本条例规定，餐饮经营者未在显著位置设置预防和制止餐饮浪费宣传标识的，由市、县（区）人民政府市场监督管理部门或者商务主管部门责令限期改正，
责令限期改正事项核对
-/
def check_4a9ba984cbda_35 : Rule :=
  ⟨"违反本条例规定，餐饮经营者未在显著位置设置预防和制止餐饮浪费宣传标识的", "市、县（区）人民政府市场监督管理部门或者商务主管部门", "改正", .deadline⟩
theorem rule_4a9ba984cbda_35 (e : Evidence) :
    review check_4a9ba984cbda_35 e = .matched ↔ confirmed check_4a9ba984cbda_35 e :=
  matched_iff check_4a9ba984cbda_35 e
example : tests check_4a9ba984cbda_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
