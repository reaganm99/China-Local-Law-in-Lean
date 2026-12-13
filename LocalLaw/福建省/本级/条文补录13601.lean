import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十四条（节选）　常务委员会听取和审议专项工作报告前，有关专门委员会或者常务委员会有关工作机构应当将各方面对该项工作的意见汇总，由常务委员会办事机构交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中提出相关处理意见或者作出说明。
指定事件之前的办理记录
-/
def check_0b08bedcdc43_14 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告", "有关专门委员会或者常务委员会有关工作机构应当将各方面对该项工作的意见汇总，由常务委员会办事机构交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中提出相关处理意见或者作出说明", .before⟩
theorem rule_0b08bedcdc43_14 (e : Evidence) :
    recordedInPhase check_0b08bedcdc43_14 e = true ↔ e.sameCase = true ∧
    e.context check_0b08bedcdc43_14.anchor = .yes ∧ e.occurrence check_0b08bedcdc43_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0b08bedcdc43_14.mode e = true :=
  timing_iff check_0b08bedcdc43_14 e
example : tests check_0b08bedcdc43_14 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
