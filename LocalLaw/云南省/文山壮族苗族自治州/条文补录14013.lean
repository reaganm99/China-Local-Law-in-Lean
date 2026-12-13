import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十二条（节选）　新建住宅小区配建的养老服务设施用房竣工后，住房城乡建设部门应当会同民政部门参加联合验收。
指定事件之后的办理记录
-/
def check_c051385cd0d4_12 : Rule :=
  ⟨"新建住宅小区配建的养老服务设施用房竣工", "住房城乡建设部门应当会同民政部门参加联合验收", .after⟩
theorem rule_c051385cd0d4_12 (e : Evidence) :
    recordedInPhase check_c051385cd0d4_12 e = true ↔ e.sameCase = true ∧
    e.context check_c051385cd0d4_12.anchor = .yes ∧ e.occurrence check_c051385cd0d4_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c051385cd0d4_12.mode e = true :=
  timing_iff check_c051385cd0d4_12 e
example : tests check_c051385cd0d4_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
