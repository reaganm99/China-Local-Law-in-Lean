import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第二十一条（节选）　对按照世界文化遗产申报相关要求和程序，补充列入大运河遗产的，依照本条例予以保护。
完整前件与适用依据分支
-/
def check_0731239c3c7e_21 : Rule :=
  ⟨"对按照世界文化遗产申报相关要求和程序，补充列入大运河遗产的", "依照本条例予以保护", .referral⟩
theorem rule_0731239c3c7e_21 (e : Evidence) :
    applyRule check_0731239c3c7e_21 e = result check_0731239c3c7e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0731239c3c7e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0731239c3c7e_21.response = .yes :=
  triggered_iff check_0731239c3c7e_21 e
example : tests check_0731239c3c7e_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第二十条（节选）　市、县（市、区）有关部门（单位）及其工作人员，在科创金融促进工作中不履行或者不正确履行本条例规定职责的，由有权机关对负有责任的领导人员和直接责任人员依法予以处理。
完整前件与指定办理分支
-/
def check_5af9795e48ed_20 : Rule :=
  ⟨"市、县（市、区）有关部门（单位）及其工作人员，在科创金融促进工作中不履行或者不正确履行本条例规定职责的", "由有权机关对负有责任的领导人员和直接责任人员依法予以处理", .assignment⟩
theorem rule_5af9795e48ed_20 (e : Evidence) :
    applyRule check_5af9795e48ed_20 e = result check_5af9795e48ed_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5af9795e48ed_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5af9795e48ed_20.response = .yes :=
  triggered_iff check_5af9795e48ed_20 e
example : tests check_5af9795e48ed_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
