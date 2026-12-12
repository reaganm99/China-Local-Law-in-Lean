import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十五条（节选）　地方性法规制定机关或者起草单位召开公众参与的座谈会等立法工作会议，应当在会议召开十五日前，将会议的主要内容和具体要求通知参加人，并提供相关的立法参考资料。
日数提前量核对
-/
def check_cd1a8c50214a_15 : Rule := ⟨"地方性法规制定机关或者起草单位召开公众参与的座谈会等立法工作会议，", "会议召开", "将会议的主要内容和具体要求通知参加人，并提供相关的立法参考资料", .days, 15, false⟩
theorem rule_cd1a8c50214a_15 (e : Evidence) :
    review check_cd1a8c50214a_15 e = .met ↔ fulfilled check_cd1a8c50214a_15 e :=
  met_iff check_cd1a8c50214a_15 e
example : tests check_cd1a8c50214a_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
