import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第七条（节选）　所有权人与管理人、使用人之间对建筑外立面维护管理责任有约定的，从其约定。
完整前件与适用依据分支
-/
def check_d2c355d8f302_7 : Rule :=
  ⟨"所有权人与管理人、使用人之间对建筑外立面维护管理责任有约定的", "从其约定", .referral⟩
theorem rule_d2c355d8f302_7 (e : Evidence) :
    applyRule check_d2c355d8f302_7 e = result check_d2c355d8f302_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c355d8f302_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c355d8f302_7.response = .yes :=
  triggered_iff check_d2c355d8f302_7 e
example : tests check_d2c355d8f302_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第三十九条（节选）　国家机关及其工作人员在市政设施管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对主管人员和直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_d42ab9f75bbe_39 : Rule :=
  ⟨"国家机关及其工作人员在市政设施管理工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关对主管人员和直接责任人员依法处理", .assignment⟩
theorem rule_d42ab9f75bbe_39 (e : Evidence) :
    applyRule check_d42ab9f75bbe_39 e = result check_d42ab9f75bbe_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d42ab9f75bbe_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d42ab9f75bbe_39.response = .yes :=
  triggered_iff check_d42ab9f75bbe_39 e
example : tests check_d42ab9f75bbe_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
