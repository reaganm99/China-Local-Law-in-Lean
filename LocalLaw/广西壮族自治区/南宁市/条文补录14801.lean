import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第九条（节选）　无名尸体或依法强制火化的尸体的骨灰，超过六个月无人认领或拒绝认领的，由殡葬服务单位处理。
完整前件与指定办理分支
-/
def check_cb2c1575f409_9 : Rule :=
  ⟨"无名尸体或依法强制火化的尸体的骨灰，超过六个月无人认领或拒绝认领的", "由殡葬服务单位处理", .assignment⟩
theorem rule_cb2c1575f409_9 (e : Evidence) :
    applyRule check_cb2c1575f409_9 e = result check_cb2c1575f409_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb2c1575f409_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb2c1575f409_9.response = .yes :=
  triggered_iff check_cb2c1575f409_9 e
example : tests check_cb2c1575f409_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
