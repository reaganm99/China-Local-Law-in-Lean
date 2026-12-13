import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第二十五条（节选）　非居民燃气用户与燃气经营企业另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_20b1da958355_25 : Rule :=
  ⟨"非居民燃气用户与燃气经营企业另有约定的", "从其约定", .referral⟩
theorem rule_20b1da958355_25 (e : Evidence) :
    applyRule check_20b1da958355_25 e = result check_20b1da958355_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20b1da958355_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20b1da958355_25.response = .yes :=
  triggered_iff check_20b1da958355_25 e
example : tests check_20b1da958355_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十八条（节选）　违反本条例规定，不配合人民政府依法采取的应急处置措施，构成违反治安管理行为的，由公安机关依法给予处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a05c95beddff_38 : Rule :=
  ⟨"违反本条例规定，不配合人民政府依法采取的应急处置措施，构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_a05c95beddff_38 (e : Evidence) :
    applyRule check_a05c95beddff_38 e = result check_a05c95beddff_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a05c95beddff_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a05c95beddff_38.response = .yes :=
  triggered_iff check_a05c95beddff_38 e
example : tests check_a05c95beddff_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
