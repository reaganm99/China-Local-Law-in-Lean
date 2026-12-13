import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十三条（节选）　乡（镇）人民政府、县（市）人民政府自然资源主管部门在作出规划许可审批决定前，应当征求县级人民政府住房城乡建设主管部门对建筑环境、风貌影响的意见。
指定事件之前的办理记录
-/
def check_1a9fd1a0ccfc_23 : Rule :=
  ⟨"乡（镇）人民政府、县（市）人民政府自然资源主管部门在作出规划许可审批决定", "应当征求县级人民政府住房城乡建设主管部门对建筑环境、风貌影响的意见", .before⟩
theorem rule_1a9fd1a0ccfc_23 (e : Evidence) :
    recordedInPhase check_1a9fd1a0ccfc_23 e = true ↔ e.sameCase = true ∧
    e.context check_1a9fd1a0ccfc_23.anchor = .yes ∧ e.occurrence check_1a9fd1a0ccfc_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1a9fd1a0ccfc_23.mode e = true :=
  timing_iff check_1a9fd1a0ccfc_23 e
example : tests check_1a9fd1a0ccfc_23 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十条（节选）　县（市）人民政府批准后，应当报州人民政府备案。
指定事件之后的办理记录
-/
def check_723ccc214c44_20 : Rule :=
  ⟨"县（市）人民政府批准", "应当报州人民政府备案", .after⟩
theorem rule_723ccc214c44_20 (e : Evidence) :
    recordedInPhase check_723ccc214c44_20 e = true ↔ e.sameCase = true ∧
    e.context check_723ccc214c44_20.anchor = .yes ∧ e.occurrence check_723ccc214c44_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_723ccc214c44_20.mode e = true :=
  timing_iff check_723ccc214c44_20 e
example : tests check_723ccc214c44_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
