import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第四条（节选）　在市人民代表大会闭会期间，根据市人大常委会主任会议提名，市人大常委会任免市人民代表大会专门委员会的个别副主任委员、部分委员。
活动期间的办理记录
-/
def check_fd803b1c39d5_4 : Rule :=
  ⟨"在市人民代表大会闭会", "根据市人大常委会主任会议提名，市人大常委会任免市人民代表大会专门委员会的个别副主任委员、部分委员", .within⟩
theorem rule_fd803b1c39d5_4 (e : Evidence) :
    recordedInPhase check_fd803b1c39d5_4 e = true ↔ e.sameCase = true ∧
    e.context check_fd803b1c39d5_4.anchor = .yes ∧ e.occurrence check_fd803b1c39d5_4.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fd803b1c39d5_4.mode e = true :=
  timing_iff check_fd803b1c39d5_4 e
example : tests check_fd803b1c39d5_4 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
