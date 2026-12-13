import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十三条（节选）　农村村民在村庄规划范围内使用原有宅基地、村内空闲地、荒山荒地和其他未利用地建设住房的，按程序报乡镇人民政府审批。
完整前件与适用依据分支
-/
def check_26d9d4c6c0ea_13 : Rule :=
  ⟨"农村村民在村庄规划范围内使用原有宅基地、村内空闲地、荒山荒地和其他未利用地建设住房的", "按程序报乡镇人民政府审批", .referral⟩
theorem rule_26d9d4c6c0ea_13 (e : Evidence) :
    applyRule check_26d9d4c6c0ea_13 e = result check_26d9d4c6c0ea_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_26d9d4c6c0ea_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_26d9d4c6c0ea_13.response = .yes :=
  triggered_iff check_26d9d4c6c0ea_13 e
example : tests check_26d9d4c6c0ea_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十二条（节选）　对从事公益活动表现突出的，按照规定给予表彰和奖励。
完整前件与适用依据分支
-/
def check_41ac4967feaa_22 : Rule :=
  ⟨"对从事公益活动表现突出的", "按照规定给予表彰和奖励", .referral⟩
theorem rule_41ac4967feaa_22 (e : Evidence) :
    applyRule check_41ac4967feaa_22 e = result check_41ac4967feaa_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41ac4967feaa_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41ac4967feaa_22.response = .yes :=
  triggered_iff check_41ac4967feaa_22 e
example : tests check_41ac4967feaa_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第九条（节选）　业主对公示内容有异议的，物业服务企业应当及时答复。
完整前件与应办分支
-/
def check_e38925bb941b_9 : Rule :=
  ⟨"业主对公示内容有异议的", "物业服务企业应当及时答复", .duty⟩
theorem rule_e38925bb941b_9 (e : Evidence) :
    applyRule check_e38925bb941b_9 e = result check_e38925bb941b_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e38925bb941b_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e38925bb941b_9.response = .yes :=
  triggered_iff check_e38925bb941b_9 e
example : tests check_e38925bb941b_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
