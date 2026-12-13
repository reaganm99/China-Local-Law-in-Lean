import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十六条（节选）　国家机关及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，由其上级主管部门、监察机关或者所在单位责令改正，并视情节轻重，对负有责任的领导人员和直接责任人员给予处分或者处理。
分句明示条件·完整前件与指定办理分支
-/
def check_41ac4967feaa_36 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", "由其上级主管部门、监察机关或者所在单位责令改正，并视情节轻重，对负有责任的领导人员和直接责任人员给予处分或者处理", .assignment⟩
theorem rule_41ac4967feaa_36 (e : Evidence) :
    applyRule check_41ac4967feaa_36 e = result check_41ac4967feaa_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41ac4967feaa_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41ac4967feaa_36.response = .yes :=
  triggered_iff check_41ac4967feaa_36 e
example : tests check_41ac4967feaa_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
