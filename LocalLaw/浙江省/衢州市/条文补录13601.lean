import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十六条（节选）　建房村民在农村住房用地和规划核实以及竣工验收后，依法向不动产登记机构申请不动产登记。
指定事件之后的办理记录
-/
def check_b7005fb61a04_36 : Rule :=
  ⟨"建房村民在农村住房用地和规划核实以及竣工验收", "依法向不动产登记机构申请不动产登记", .after⟩
theorem rule_b7005fb61a04_36 (e : Evidence) :
    recordedInPhase check_b7005fb61a04_36 e = true ↔ e.sameCase = true ∧
    e.context check_b7005fb61a04_36.anchor = .yes ∧ e.occurrence check_b7005fb61a04_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b7005fb61a04_36.mode e = true :=
  timing_iff check_b7005fb61a04_36 e
example : tests check_b7005fb61a04_36 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
