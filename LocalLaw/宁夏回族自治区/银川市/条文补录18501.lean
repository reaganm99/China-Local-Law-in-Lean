import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十二条（节选）　应当履行植树义务的单位或者个人，确实不能直接参加义务植树的，可以通过抚育管护、认建认养、捐资捐物等尽责形式履行植树义务。
按条内指引核对完整前件与可选分支
-/
def check_dee6175aa738_12 : Rule :=
  ⟨"应当履行植树义务的单位或者个人，确实不能直接参加义务植树的", "可以通过抚育管护、认建认养、捐资捐物等尽责形式履行植树义务", .option⟩
theorem rule_dee6175aa738_12 (e : Evidence) :
    applyRule check_dee6175aa738_12 e = result check_dee6175aa738_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dee6175aa738_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dee6175aa738_12.response = .yes :=
  triggered_iff check_dee6175aa738_12 e
example : tests check_dee6175aa738_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第三十条（节选）　引进后，应当至少隔离观察30天，其间发现异常时，应当及时向所在地动物卫生监督机构报告。
按条内指引核对完整前件与应办分支
-/
def check_16373920787c_30 : Rule :=
  ⟨"引进后，应当至少隔离观察30天，其间发现异常时", "应当及时向所在地动物卫生监督机构报告", .duty⟩
theorem rule_16373920787c_30 (e : Evidence) :
    applyRule check_16373920787c_30 e = result check_16373920787c_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16373920787c_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16373920787c_30.response = .yes :=
  triggered_iff check_16373920787c_30 e
example : tests check_16373920787c_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十七条（节选）　确需实施前款第一至三项所列行为的，应当经市政设施主管部门批准。
按条内指引核对完整前件与应办分支
-/
def check_bf4c1a855f11_27 : Rule :=
  ⟨"确需实施前款第一至三项所列行为的", "应当经市政设施主管部门批准", .duty⟩
theorem rule_bf4c1a855f11_27 (e : Evidence) :
    applyRule check_bf4c1a855f11_27 e = result check_bf4c1a855f11_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf4c1a855f11_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf4c1a855f11_27.response = .yes :=
  triggered_iff check_bf4c1a855f11_27 e
example : tests check_bf4c1a855f11_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
