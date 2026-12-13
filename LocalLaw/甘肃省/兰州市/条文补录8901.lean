import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十九条（节选）　违反本条例，抄袭、剽窃他人科学技术成果，或者在科学技术活动中弄虚作假的，由科学技术人员所在单位或者单位主管机关责令改正，
责令改正事项核对
-/
def check_7e245bdd920b_49 : Rule :=
  ⟨"违反本条例，抄袭、剽窃他人科学技术成果，或者在科学技术活动中弄虚作假的", "科学技术人员所在单位或者单位主管机关", "改正", .unspecified⟩
theorem rule_7e245bdd920b_49 (e : Evidence) :
    review check_7e245bdd920b_49 e = .matched ↔ confirmed check_7e245bdd920b_49 e :=
  matched_iff check_7e245bdd920b_49 e
example : tests check_7e245bdd920b_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
