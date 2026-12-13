import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十五条（节选）　从事互联网宗教信息服务，应当经省宗教事务部门审核同意后，按照国家和省互联网信息服务管理有关规定办理。
指定事件之后的办理记录
-/
def check_438661073c0e_25 : Rule :=
  ⟨"从事互联网宗教信息服务，应当经省宗教事务部门审核同意", "按照国家和省互联网信息服务管理有关规定办理", .after⟩
theorem rule_438661073c0e_25 (e : Evidence) :
    recordedInPhase check_438661073c0e_25 e = true ↔ e.sameCase = true ∧
    e.context check_438661073c0e_25.anchor = .yes ∧ e.occurrence check_438661073c0e_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_438661073c0e_25.mode e = true :=
  timing_iff check_438661073c0e_25 e
example : tests check_438661073c0e_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
