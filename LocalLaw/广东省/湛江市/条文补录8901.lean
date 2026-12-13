import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第四十条（节选）　违反本条例第二十六条规定，机关、企业事业单位、社会团体未及时制止在楼梯间、楼道、疏散通道、安全出口等区域停放电动自行车及充电行为的，由有关部门责令限期改正；
责令限期改正事项核对
-/
def check_78d00f07eaef_40 : Rule :=
  ⟨"违反本条例第二十六条规定，机关、企业事业单位、社会团体未及时制止在楼梯间、楼道、疏散通道、安全出口等区域停放电动自行车及充电行为的", "有关部门", "改正", .deadline⟩
theorem rule_78d00f07eaef_40 (e : Evidence) :
    review check_78d00f07eaef_40 e = .matched ↔ confirmed check_78d00f07eaef_40 e :=
  matched_iff check_78d00f07eaef_40 e
example : tests check_78d00f07eaef_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
