import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第四条（节选）　在省人民代表大会闭会期间，常务委员会依法决定撤销个别副省长和省人民政府其他组成人员的职务。
活动期间的办理记录
-/
def check_6b30b4b9e108_4 : Rule :=
  ⟨"在省人民代表大会闭会", "常务委员会依法决定撤销个别副省长和省人民政府其他组成人员的职务", .within⟩
theorem rule_6b30b4b9e108_4 (e : Evidence) :
    recordedInPhase check_6b30b4b9e108_4 e = true ↔ e.sameCase = true ∧
    e.context check_6b30b4b9e108_4.anchor = .yes ∧ e.occurrence check_6b30b4b9e108_4.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6b30b4b9e108_4.mode e = true :=
  timing_iff check_6b30b4b9e108_4 e
example : tests check_6b30b4b9e108_4 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第七条（节选）　省人民代表大会会议举行前，召开预备会议。
指定事件之前的办理记录
-/
def check_af71b7de1f3a_7 : Rule :=
  ⟨"省人民代表大会会议举行", "召开预备会议", .before⟩
theorem rule_af71b7de1f3a_7 (e : Evidence) :
    recordedInPhase check_af71b7de1f3a_7 e = true ↔ e.sameCase = true ∧
    e.context check_af71b7de1f3a_7.anchor = .yes ∧ e.occurrence check_af71b7de1f3a_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_af71b7de1f3a_7.mode e = true :=
  timing_iff check_af71b7de1f3a_7 e
example : tests check_af71b7de1f3a_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十二条（节选）　财政经济委员会应当根据各代表团的审查意见，向主席团提出审查结果的报告，经主席团通过后，印发会议，并在《湖南日报》、湖南人大网等本省主要媒体上公布。
指定事件之后的办理记录
-/
def check_af71b7de1f3a_32 : Rule :=
  ⟨"财政经济委员会应当根据各代表团的审查意见，向主席团提出审查结果的报告，经主席团通过", "印发会议，并在《湖南日报》、湖南人大网等本省主要媒体上公布", .after⟩
theorem rule_af71b7de1f3a_32 (e : Evidence) :
    recordedInPhase check_af71b7de1f3a_32 e = true ↔ e.sameCase = true ∧
    e.context check_af71b7de1f3a_32.anchor = .yes ∧ e.occurrence check_af71b7de1f3a_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_af71b7de1f3a_32.mode e = true :=
  timing_iff check_af71b7de1f3a_32 e
example : tests check_af71b7de1f3a_32 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
