import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十条（节选）　城镇各类建设项目附属的绿化工程竣工后，竣工验收由建设单位自行负责，并接受园林绿化行政主管部门的监督检查。
指定事件之后的办理记录
-/
def check_3b0caa63b752_20 : Rule :=
  ⟨"城镇各类建设项目附属的绿化工程竣工", "竣工验收由建设单位自行负责，并接受园林绿化行政主管部门的监督检查", .after⟩
theorem rule_3b0caa63b752_20 (e : Evidence) :
    recordedInPhase check_3b0caa63b752_20 e = true ↔ e.sameCase = true ∧
    e.context check_3b0caa63b752_20.anchor = .yes ∧ e.occurrence check_3b0caa63b752_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3b0caa63b752_20.mode e = true :=
  timing_iff check_3b0caa63b752_20 e
example : tests check_3b0caa63b752_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
