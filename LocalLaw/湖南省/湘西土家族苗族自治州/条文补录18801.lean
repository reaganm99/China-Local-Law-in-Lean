import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三十二条（节选）　违反本条例规定，属于城市综合管理范围内的违法行为，由城市管理部门处罚。
事项与原文指定办理方
-/
def check_e88c8f675ce4_32 : Rule :=
  ⟨"违反本条例规定，属于城市综合管理范围内的违法行为，", "由城市管理部门处罚", .assignment⟩
theorem rule_e88c8f675ce4_32 (e : Evidence) :
    applyRule check_e88c8f675ce4_32 e = result check_e88c8f675ce4_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e88c8f675ce4_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e88c8f675ce4_32.response = .yes :=
  triggered_iff check_e88c8f675ce4_32 e
example : tests check_e88c8f675ce4_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第六条（节选）　对生物多样性保护成绩显著的单位和个人，由州人民政府给予奖励和表彰。
事项与原文指定办理方
-/
def check_a95818d1caca_6 : Rule :=
  ⟨"对生物多样性保护成绩显著的单位和个人，", "由州人民政府给予奖励和表彰", .assignment⟩
theorem rule_a95818d1caca_6 (e : Evidence) :
    applyRule check_a95818d1caca_6 e = result check_a95818d1caca_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a95818d1caca_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a95818d1caca_6.response = .yes :=
  triggered_iff check_a95818d1caca_6 e
example : tests check_a95818d1caca_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第二十五条（节选）　违反本条例规定的其他行为，由有关主管部门依照相关法律法规的规定处理。
事项与原文指定办理方
-/
def check_a95818d1caca_25 : Rule :=
  ⟨"违反本条例规定的其他行为，", "由有关主管部门依照相关法律法规的规定处理", .assignment⟩
theorem rule_a95818d1caca_25 (e : Evidence) :
    applyRule check_a95818d1caca_25 e = result check_a95818d1caca_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a95818d1caca_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a95818d1caca_25.response = .yes :=
  triggered_iff check_a95818d1caca_25 e
example : tests check_a95818d1caca_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
