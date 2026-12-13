import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第五十八条（节选）　市人民政府报送备案的规章，由法制工作委员会分送有关专门委员会、常务委员会有关工作机构进行审查，提出意见；
事项与原文指定办理方
-/
def check_b974e8d83f89_58 : Rule :=
  ⟨"市人民政府报送备案的规章，", "由法制工作委员会分送有关专门委员会、常务委员会有关工作机构进行审查，提出意见", .assignment⟩
theorem rule_b974e8d83f89_58 (e : Evidence) :
    applyRule check_b974e8d83f89_58 e = result check_b974e8d83f89_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b974e8d83f89_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b974e8d83f89_58.response = .yes :=
  triggered_iff check_b974e8d83f89_58 e
example : tests check_b974e8d83f89_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第四十五条（节选）　单位或者个人违反市容环境卫生规定，由城市管理行政执法部门依照《福建省城市市容和环境卫生管理办法》处罚。
事项与原文指定办理方
-/
def check_6e514d429798_45 : Rule :=
  ⟨"单位或者个人违反市容环境卫生规定，", "由城市管理行政执法部门依照《福建省城市市容和环境卫生管理办法》处罚", .assignment⟩
theorem rule_6e514d429798_45 (e : Evidence) :
    applyRule check_6e514d429798_45 e = result check_6e514d429798_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e514d429798_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e514d429798_45.response = .yes :=
  triggered_iff check_6e514d429798_45 e
example : tests check_6e514d429798_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
