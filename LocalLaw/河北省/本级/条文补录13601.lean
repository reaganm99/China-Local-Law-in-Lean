import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十一条（节选）　试用期满后，根据考察结果决定是否聘任及担任何种教师职务。
指定事件之后的办理记录
-/
def check_63b1c111e238_11 : Rule :=
  ⟨"试用期满", "根据考察结果决定是否聘任及担任何种教师职务", .after⟩
theorem rule_63b1c111e238_11 (e : Evidence) :
    recordedInPhase check_63b1c111e238_11 e = true ↔ e.sameCase = true ∧
    e.context check_63b1c111e238_11.anchor = .yes ∧ e.occurrence check_63b1c111e238_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_63b1c111e238_11.mode e = true :=
  timing_iff check_63b1c111e238_11 e
example : tests check_63b1c111e238_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十七条（节选）　投票结束后，集中所有票箱，由唱票人、计票人、监票人当时当众开箱，公开验票、唱票、计票，当场公布选举结果，并当众封存选票。
指定事件之后的办理记录
-/
def check_861609c9625e_27 : Rule :=
  ⟨"投票结束", "集中所有票箱，由唱票人、计票人、监票人当时当众开箱，公开验票、唱票、计票，当场公布选举结果，并当众封存选票", .after⟩
theorem rule_861609c9625e_27 (e : Evidence) :
    recordedInPhase check_861609c9625e_27 e = true ↔ e.sameCase = true ∧
    e.context check_861609c9625e_27.anchor = .yes ∧ e.occurrence check_861609c9625e_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_861609c9625e_27.mode e = true :=
  timing_iff check_861609c9625e_27 e
example : tests check_861609c9625e_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
