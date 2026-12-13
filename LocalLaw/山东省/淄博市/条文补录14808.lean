import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二十九条（节选）　从事燃气燃烧器具安装、维修的企业，应当依法取得企业登记所在地住房城乡建设主管部门颁发的相应建筑业企业资质证书后，方可从事安装、维修业务。
指定事件之后的办理记录
-/
def check_01e3bef050d1_29 : Rule :=
  ⟨"从事燃气燃烧器具安装、维修的企业，应当依法取得企业登记所在地住房城乡建设主管部门颁发的相应建筑业企业资质证书", "方可从事安装、维修业务", .after⟩
theorem rule_01e3bef050d1_29 (e : Evidence) :
    recordedInPhase check_01e3bef050d1_29 e = true ↔ e.sameCase = true ∧
    e.context check_01e3bef050d1_29.anchor = .yes ∧ e.occurrence check_01e3bef050d1_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_01e3bef050d1_29.mode e = true :=
  timing_iff check_01e3bef050d1_29 e
example : tests check_01e3bef050d1_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
