import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十六条（节选）　国家综合性消防救援队、专职消防队参加火灾以外的其他重大灾害事故的应急救援工作，由市人民政府或者灾害事故发生地县（市、区）人民政府统一领导。
事项与原文指定办理方
-/
def check_3c46f8904565_36 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队参加火灾以外的其他重大灾害事故的应急救援工作，", "由市人民政府或者灾害事故发生地县（市、区）人民政府统一领导", .assignment⟩
theorem rule_3c46f8904565_36 (e : Evidence) :
    applyRule check_3c46f8904565_36 e = result check_3c46f8904565_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3c46f8904565_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3c46f8904565_36.response = .yes :=
  triggered_iff check_3c46f8904565_36 e
example : tests check_3c46f8904565_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十七条（节选）　企业事业单位专职消防队、志愿消防队、微型消防站参加扑救外单位火灾，或者乡镇专职消防队参加扑救辖区外火灾，所损耗的燃料、灭火剂和器材、装备等，由火灾发生地的县（市、区）人民政府给予补偿。
事项与原文指定办理方
-/
def check_3c46f8904565_37 : Rule :=
  ⟨"企业事业单位专职消防队、志愿消防队、微型消防站参加扑救外单位火灾，或者乡镇专职消防队参加扑救辖区外火灾，所损耗的燃料、灭火剂和器材、装备等，", "由火灾发生地的县（市、区）人民政府给予补偿", .assignment⟩
theorem rule_3c46f8904565_37 (e : Evidence) :
    applyRule check_3c46f8904565_37 e = result check_3c46f8904565_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3c46f8904565_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3c46f8904565_37.response = .yes :=
  triggered_iff check_3c46f8904565_37 e
example : tests check_3c46f8904565_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
