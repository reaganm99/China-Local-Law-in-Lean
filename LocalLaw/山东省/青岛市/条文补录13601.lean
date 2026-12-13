import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第二十条（节选）　特种作业人员应当接受与其所从事的特种作业相应的安全技术理论培训和实际操作培训，取得特种作业相关资格证书后，方可上岗作业。
指定事件之后的办理记录
-/
def check_95956739203e_20 : Rule :=
  ⟨"特种作业人员应当接受与其所从事的特种作业相应的安全技术理论培训和实际操作培训，取得特种作业相关资格证书", "方可上岗作业", .after⟩
theorem rule_95956739203e_20 (e : Evidence) :
    recordedInPhase check_95956739203e_20 e = true ↔ e.sameCase = true ∧
    e.context check_95956739203e_20.anchor = .yes ∧ e.occurrence check_95956739203e_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_95956739203e_20.mode e = true :=
  timing_iff check_95956739203e_20 e
example : tests check_95956739203e_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第四十一条（节选）　换届小组应当在业主委员会任期届满前，组织召开业主大会会议，选举产生新一届业主委员会。
指定事件之前的办理记录
-/
def check_8eaa158c8689_41 : Rule :=
  ⟨"换届小组应当在业主委员会任期届满", "组织召开业主大会会议，选举产生新一届业主委员会", .before⟩
theorem rule_8eaa158c8689_41 (e : Evidence) :
    recordedInPhase check_8eaa158c8689_41 e = true ↔ e.sameCase = true ∧
    e.context check_8eaa158c8689_41.anchor = .yes ∧ e.occurrence check_8eaa158c8689_41.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8eaa158c8689_41.mode e = true :=
  timing_iff check_8eaa158c8689_41 e
example : tests check_8eaa158c8689_41 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
