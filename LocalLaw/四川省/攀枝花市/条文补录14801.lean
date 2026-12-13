import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十八条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
指定事件之后的办理记录
-/
def check_9f0735402250_28 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议", "由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过", .after⟩
theorem rule_9f0735402250_28 (e : Evidence) :
    recordedInPhase check_9f0735402250_28 e = true ↔ e.sameCase = true ∧
    e.context check_9f0735402250_28.anchor = .yes ∧ e.occurrence check_9f0735402250_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9f0735402250_28.mode e = true :=
  timing_iff check_9f0735402250_28 e
example : tests check_9f0735402250_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第四十五条（节选）　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
指定事件之后的办理记录
-/
def check_9f0735402250_45 : Rule :=
  ⟨"地方性法规草案修改稿经常务委员会会议审议", "由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过", .after⟩
theorem rule_9f0735402250_45 (e : Evidence) :
    recordedInPhase check_9f0735402250_45 e = true ↔ e.sameCase = true ∧
    e.context check_9f0735402250_45.anchor = .yes ∧ e.occurrence check_9f0735402250_45.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9f0735402250_45.mode e = true :=
  timing_iff check_9f0735402250_45 e
example : tests check_9f0735402250_45 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
