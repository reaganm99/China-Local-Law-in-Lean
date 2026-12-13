import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三十三条（节选）　情节严重的，依照有关法律、法规的规定给予处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_a34320c337fa_33 : Rule :=
  ⟨"情节严重的", "依照有关法律、法规的规定给予处罚", .referral⟩
theorem rule_a34320c337fa_33 (e : Evidence) :
    applyRule check_a34320c337fa_33 e = result check_a34320c337fa_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a34320c337fa_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a34320c337fa_33.response = .yes :=
  triggered_iff check_a34320c337fa_33 e
example : tests check_a34320c337fa_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第十六条（节选）　市级、县级、镇级河长未履行职责的，由同级或者上级总河长进行约谈。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_11feb2690c8f_16 : Rule :=
  ⟨"市级、县级、镇级河长未履行职责的", "由同级或者上级总河长进行约谈", .assignment⟩
theorem rule_11feb2690c8f_16 (e : Evidence) :
    applyRule check_11feb2690c8f_16 e = result check_11feb2690c8f_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11feb2690c8f_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11feb2690c8f_16.response = .yes :=
  triggered_iff check_11feb2690c8f_16 e
example : tests check_11feb2690c8f_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十八条（节选）　对周边环境造成污染的，按照规定进行修复。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_bf401be61809_28 : Rule :=
  ⟨"对周边环境造成污染的", "按照规定进行修复", .referral⟩
theorem rule_bf401be61809_28 (e : Evidence) :
    applyRule check_bf401be61809_28 e = result check_bf401be61809_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf401be61809_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf401be61809_28.response = .yes :=
  triggered_iff check_bf401be61809_28 e
example : tests check_bf401be61809_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
