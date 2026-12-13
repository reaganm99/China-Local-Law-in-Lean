import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第四十条（节选）　违反本条例第十二条第九项规定，不配合所在地人民政府采取的应急处置措施，构成违反治安管理行为的，由公安机关依法给予处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_144c768c5c3d_40 : Rule :=
  ⟨"违反本条例第十二条第九项规定，不配合所在地人民政府采取的应急处置措施，构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_144c768c5c3d_40 (e : Evidence) :
    applyRule check_144c768c5c3d_40 e = result check_144c768c5c3d_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_144c768c5c3d_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_144c768c5c3d_40.response = .yes :=
  triggered_iff check_144c768c5c3d_40 e
example : tests check_144c768c5c3d_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
