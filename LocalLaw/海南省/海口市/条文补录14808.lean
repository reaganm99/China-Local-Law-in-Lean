import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十四条（节选）　城市供水、排水、节约用水工程设施竣工后，应当按照国家有关规定组织验收。
指定事件之后的办理记录
-/
def check_e7d249ff2f7c_14 : Rule :=
  ⟨"城市供水、排水、节约用水工程设施竣工", "应当按照国家有关规定组织验收", .after⟩
theorem rule_e7d249ff2f7c_14 (e : Evidence) :
    recordedInPhase check_e7d249ff2f7c_14 e = true ↔ e.sameCase = true ∧
    e.context check_e7d249ff2f7c_14.anchor = .yes ∧ e.occurrence check_e7d249ff2f7c_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e7d249ff2f7c_14.mode e = true :=
  timing_iff check_e7d249ff2f7c_14 e
example : tests check_e7d249ff2f7c_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十六条（节选）　工程完成后，应当及时通知相关部门。
指定事件之后的办理记录
-/
def check_e7d249ff2f7c_36 : Rule :=
  ⟨"工程完成", "应当及时通知相关部门", .after⟩
theorem rule_e7d249ff2f7c_36 (e : Evidence) :
    recordedInPhase check_e7d249ff2f7c_36 e = true ↔ e.sameCase = true ∧
    e.context check_e7d249ff2f7c_36.anchor = .yes ∧ e.occurrence check_e7d249ff2f7c_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e7d249ff2f7c_36.mode e = true :=
  timing_iff check_e7d249ff2f7c_36 e
example : tests check_e7d249ff2f7c_36 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
