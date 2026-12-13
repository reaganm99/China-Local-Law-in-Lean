import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第四十四条（节选）　国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由相应主管机关按照相关规定处理。
完整前件与指定办理分支
-/
def check_7db97db6278d_44 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "由相应主管机关按照相关规定处理", .assignment⟩
theorem rule_7db97db6278d_44 (e : Evidence) :
    applyRule check_7db97db6278d_44 e = result check_7db97db6278d_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7db97db6278d_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7db97db6278d_44.response = .yes :=
  triggered_iff check_7db97db6278d_44 e
example : tests check_7db97db6278d_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第十八条（节选）　交通运输主管部门或者其他有关部门及其工作人员在查处道路非法客运工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由相应主管机关按照相关规定处理。
完整前件与指定办理分支
-/
def check_5c099da75f33_18 : Rule :=
  ⟨"交通运输主管部门或者其他有关部门及其工作人员在查处道路非法客运工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "由相应主管机关按照相关规定处理", .assignment⟩
theorem rule_5c099da75f33_18 (e : Evidence) :
    applyRule check_5c099da75f33_18 e = result check_5c099da75f33_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c099da75f33_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c099da75f33_18.response = .yes :=
  triggered_iff check_5c099da75f33_18 e
example : tests check_5c099da75f33_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第三十二条（节选）　国家机关及其工作人员在残疾人社会保障工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由相应主管机关按照相关规定处理。
完整前件与指定办理分支
-/
def check_4df25df5a7c3_32 : Rule :=
  ⟨"国家机关及其工作人员在残疾人社会保障工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "由相应主管机关按照相关规定处理", .assignment⟩
theorem rule_4df25df5a7c3_32 (e : Evidence) :
    applyRule check_4df25df5a7c3_32 e = result check_4df25df5a7c3_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4df25df5a7c3_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4df25df5a7c3_32.response = .yes :=
  triggered_iff check_4df25df5a7c3_32 e
example : tests check_4df25df5a7c3_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
