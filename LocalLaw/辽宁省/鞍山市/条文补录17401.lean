import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第四十一条（节选）　违反治安管理的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_320040013689_41 : Rule :=
  ⟨"违反治安管理的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_320040013689_41 (e : Evidence) :
    applyRule check_320040013689_41 e = result check_320040013689_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_320040013689_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_320040013689_41.response = .yes :=
  triggered_iff check_320040013689_41 e
example : tests check_320040013689_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五十四条（节选）　燃气突发事件发生后，由市、县（市）区人民政府及其相关部门启动调查程序，确定事件性质，做出结论意见。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8474f0cee302_54 : Rule :=
  ⟨"燃气突发事件发生后", "由市、县（市）区人民政府及其相关部门启动调查程序，确定事件性质，做出结论意见", .assignment⟩
theorem rule_8474f0cee302_54 (e : Evidence) :
    applyRule check_8474f0cee302_54 e = result check_8474f0cee302_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8474f0cee302_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8474f0cee302_54.response = .yes :=
  triggered_iff check_8474f0cee302_54 e
example : tests check_8474f0cee302_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
