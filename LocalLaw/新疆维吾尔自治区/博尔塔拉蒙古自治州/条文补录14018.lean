import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第九条（节选）　常务委员会会议闭会后，主任会议应当及时确定举行下一次常务委员会会议的时间，并初步拟定会议议题。
指定事件之后的办理记录
-/
def check_f49b044c4245_9 : Rule :=
  ⟨"常务委员会会议闭会", "主任会议应当及时确定举行下一次常务委员会会议的时间，并初步拟定会议议题", .after⟩
theorem rule_f49b044c4245_9 (e : Evidence) :
    recordedInPhase check_f49b044c4245_9 e = true ↔ e.sameCase = true ∧
    e.context check_f49b044c4245_9.anchor = .yes ∧ e.occurrence check_f49b044c4245_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f49b044c4245_9.mode e = true :=
  timing_iff check_f49b044c4245_9 e
example : tests check_f49b044c4245_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十二条（节选）　根据主任会议安排，自治州人民代表大会专门委员会或者常务委员会工作机构负责组织常务委员会组成人员在常务委员会会议举行前，围绕会议议题进行执法检查、视察、调查研究。
指定事件之前的办理记录
-/
def check_f49b044c4245_12 : Rule :=
  ⟨"根据主任会议安排，自治州人民代表大会专门委员会或者常务委员会工作机构负责组织常务委员会组成人员在常务委员会会议举行", "围绕会议议题进行执法检查、视察、调查研究", .before⟩
theorem rule_f49b044c4245_12 (e : Evidence) :
    recordedInPhase check_f49b044c4245_12 e = true ↔ e.sameCase = true ∧
    e.context check_f49b044c4245_12.anchor = .yes ∧ e.occurrence check_f49b044c4245_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f49b044c4245_12.mode e = true :=
  timing_iff check_f49b044c4245_12 e
example : tests check_f49b044c4245_12 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十二条（节选）　罢免案经常务委员会会议审议后，由主任会议提请常务委员会全体会议表决。
指定事件之后的办理记录
-/
def check_f49b044c4245_42 : Rule :=
  ⟨"罢免案经常务委员会会议审议", "由主任会议提请常务委员会全体会议表决", .after⟩
theorem rule_f49b044c4245_42 (e : Evidence) :
    recordedInPhase check_f49b044c4245_42 e = true ↔ e.sameCase = true ∧
    e.context check_f49b044c4245_42.anchor = .yes ∧ e.occurrence check_f49b044c4245_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f49b044c4245_42.mode e = true :=
  timing_iff check_f49b044c4245_42 e
example : tests check_f49b044c4245_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
