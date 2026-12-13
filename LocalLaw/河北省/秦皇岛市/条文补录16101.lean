import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第四十二条（节选）　本条例规定的政府相关部门对停车场的监督管理和行政处罚等职权，按照国家、省推进城市管理体制改革的安排作出调整的，由调整后的相关部门行使相应职权。
分句明示条件·完整前件与指定办理分支
-/
def check_3a606ca755fe_42 : Rule :=
  ⟨"本条例规定的政府相关部门对停车场的监督管理和行政处罚等职权，按照国家、省推进城市管理体制改革的安排作出调整的", "由调整后的相关部门行使相应职权", .assignment⟩
theorem rule_3a606ca755fe_42 (e : Evidence) :
    applyRule check_3a606ca755fe_42 e = result check_3a606ca755fe_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a606ca755fe_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a606ca755fe_42.response = .yes :=
  triggered_iff check_3a606ca755fe_42 e
example : tests check_3a606ca755fe_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第十条（节选）　养犬人违反本条例规定的，相关部门可以根据违法情节和社会影响程度，采取适当方式，在适当范围和时限内，依法向社会公布违法行为事实、证据等信息。
分句明示条件·完整前件与可选分支
-/
def check_f0827efcffa1_10 : Rule :=
  ⟨"养犬人违反本条例规定的", "相关部门可以根据违法情节和社会影响程度，采取适当方式，在适当范围和时限内，依法向社会公布违法行为事实、证据等信息", .option⟩
theorem rule_f0827efcffa1_10 (e : Evidence) :
    applyRule check_f0827efcffa1_10 e = result check_f0827efcffa1_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0827efcffa1_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0827efcffa1_10.response = .yes :=
  triggered_iff check_f0827efcffa1_10 e
example : tests check_f0827efcffa1_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十二条（节选）　物业管理区域内未成立业主大会，发生物业服务企业停止服务或者其他重大、紧急物业管理事件，需要业主共同决定解聘、选聘物业服务企业或者其他事项的，由街道办事处、乡（镇）人民政府和居（村）民委员会指导并协助业主共同依法表决有关事项。
分句明示条件·完整前件与指定办理分支
-/
def check_a896823fe225_32 : Rule :=
  ⟨"物业管理区域内未成立业主大会，发生物业服务企业停止服务或者其他重大、紧急物业管理事件，需要业主共同决定解聘、选聘物业服务企业或者其他事项的", "由街道办事处、乡（镇）人民政府和居（村）民委员会指导并协助业主共同依法表决有关事项", .assignment⟩
theorem rule_a896823fe225_32 (e : Evidence) :
    applyRule check_a896823fe225_32 e = result check_a896823fe225_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a896823fe225_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a896823fe225_32.response = .yes :=
  triggered_iff check_a896823fe225_32 e
example : tests check_a896823fe225_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
