import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第二十一条（节选）　非国有公益林管护责任主体无管护能力或者拒不履行管护责任的，由县（市、区）林草主管部门进行统一管护。
完整前件与指定办理分支
-/
def check_9fe9c63433b4_21 : Rule :=
  ⟨"非国有公益林管护责任主体无管护能力或者拒不履行管护责任的", "由县（市、区）林草主管部门进行统一管护", .assignment⟩
theorem rule_9fe9c63433b4_21 (e : Evidence) :
    applyRule check_9fe9c63433b4_21 e = result check_9fe9c63433b4_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fe9c63433b4_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fe9c63433b4_21.response = .yes :=
  triggered_iff check_9fe9c63433b4_21 e
example : tests check_9fe9c63433b4_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二条（节选）　作为非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的有关规定。
完整前件与适用依据分支
-/
def check_ee9e0fdf7f8b_2 : Rule :=
  ⟨"作为非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律、法规的有关规定", .referral⟩
theorem rule_ee9e0fdf7f8b_2 (e : Evidence) :
    applyRule check_ee9e0fdf7f8b_2 e = result check_ee9e0fdf7f8b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee9e0fdf7f8b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee9e0fdf7f8b_2.response = .yes :=
  triggered_iff check_ee9e0fdf7f8b_2 e
example : tests check_ee9e0fdf7f8b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
