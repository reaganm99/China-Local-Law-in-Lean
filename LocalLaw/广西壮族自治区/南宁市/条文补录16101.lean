import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第三十六条（节选）　养犬人因违反本条例，被没收犬只的，由公安机关注销其养犬登记证，并在三年内不予其办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_858182c09009_36 : Rule :=
  ⟨"养犬人因违反本条例，被没收犬只的", "由公安机关注销其养犬登记证，并在三年内不予其办理养犬登记", .exclusion⟩
theorem rule_858182c09009_36 (e : Evidence) :
    applyRule check_858182c09009_36 e = result check_858182c09009_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_858182c09009_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_858182c09009_36.response = .yes :=
  triggered_iff check_858182c09009_36 e
example : tests check_858182c09009_36 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第四十四条（节选）　对违反本条例规定的行为，不能当场处理的，市、县交通运输主管部门可以暂扣出租汽车车辆营运证件，并责令当事人限期接受处理。
分句明示条件·完整前件与可选分支
-/
def check_402b60b11e76_44 : Rule :=
  ⟨"对违反本条例规定的行为，不能当场处理的", "市、县交通运输主管部门可以暂扣出租汽车车辆营运证件，并责令当事人限期接受处理", .option⟩
theorem rule_402b60b11e76_44 (e : Evidence) :
    applyRule check_402b60b11e76_44 e = result check_402b60b11e76_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_402b60b11e76_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_402b60b11e76_44.response = .yes :=
  triggered_iff check_402b60b11e76_44 e
example : tests check_402b60b11e76_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第四十八条（节选）　违反本条例第三十条第二款规定，乘客无票或者持无效票证乘车的，由城市轨道交通运营单位按照全程票价收取票款；
分句明示条件·完整前件与指定办理分支
-/
def check_809b243de5be_48 : Rule :=
  ⟨"违反本条例第三十条第二款规定，乘客无票或者持无效票证乘车的", "由城市轨道交通运营单位按照全程票价收取票款", .assignment⟩
theorem rule_809b243de5be_48 (e : Evidence) :
    applyRule check_809b243de5be_48 e = result check_809b243de5be_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_809b243de5be_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_809b243de5be_48.response = .yes :=
  triggered_iff check_809b243de5be_48 e
example : tests check_809b243de5be_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
