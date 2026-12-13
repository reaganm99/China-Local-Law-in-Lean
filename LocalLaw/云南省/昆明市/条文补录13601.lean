import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十一条（节选）　从事城市供水经营活动的单位经市场监督管理机关登记注册后，方可从事经营活动。
指定事件之后的办理记录
-/
def check_bc9b53592022_11 : Rule :=
  ⟨"从事城市供水经营活动的单位经市场监督管理机关登记注册", "方可从事经营活动", .after⟩
theorem rule_bc9b53592022_11 (e : Evidence) :
    recordedInPhase check_bc9b53592022_11 e = true ↔ e.sameCase = true ∧
    e.context check_bc9b53592022_11.anchor = .yes ∧ e.occurrence check_bc9b53592022_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bc9b53592022_11.mode e = true :=
  timing_iff check_bc9b53592022_11 e
example : tests check_bc9b53592022_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第十八条（节选）　符合条件的驾驶员按照规定向相应的客运出租汽车管理机构申请取得相应从业资格证并注册后，方可从事客运出租汽车经营服务。
指定事件之后的办理记录
-/
def check_b8e5cba23f30_18 : Rule :=
  ⟨"符合条件的驾驶员按照规定向相应的客运出租汽车管理机构申请取得相应从业资格证并注册", "方可从事客运出租汽车经营服务", .after⟩
theorem rule_b8e5cba23f30_18 (e : Evidence) :
    recordedInPhase check_b8e5cba23f30_18 e = true ↔ e.sameCase = true ∧
    e.context check_b8e5cba23f30_18.anchor = .yes ∧ e.occurrence check_b8e5cba23f30_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b8e5cba23f30_18.mode e = true :=
  timing_iff check_b8e5cba23f30_18 e
example : tests check_b8e5cba23f30_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
