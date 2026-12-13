import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十二条（节选）　违反本条例第十三条第三项规定，产生社会生活噪声干扰他人正常生活、工作、学习的，经基层群众性自治组织、业主委员会、物业服务人、有关部门依法劝阻、调解和处理未能制止，继续干扰他人正常生活、工作和学习的，由公安机关、生态环境、文化和旅游、住房城乡建设部门（城市管理部门）依照各自职责依法执法或者联合执法。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_99fc2cf806ac_22 : Rule :=
  ⟨"违反本条例第十三条第三项规定，产生社会生活噪声干扰他人正常生活、工作、学习的，经基层群众性自治组织、业主委员会、物业服务人、有关部门依法劝阻、调解和处理未能制止，继续干扰他人正常生活、工作和学习的", "由公安机关、生态环境、文化和旅游、住房城乡建设部门（城市管理部门）依照各自职责依法执法或者联合执法", .assignment⟩
theorem rule_99fc2cf806ac_22 (e : Evidence) :
    applyRule check_99fc2cf806ac_22 e = result check_99fc2cf806ac_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99fc2cf806ac_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99fc2cf806ac_22.response = .yes :=
  triggered_iff check_99fc2cf806ac_22 e
example : tests check_99fc2cf806ac_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十三条（节选）　违反本条例第二十一条规定情形之一的，由景区管委会批评责令改正、给予警告，并处二百元以上一千元以下的罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_aa508585ef3c_23 : Rule :=
  ⟨"违反本条例第二十一条规定情形之一的", "由景区管委会批评责令改正、给予警告，并处二百元以上一千元以下的罚款", .assignment⟩
theorem rule_aa508585ef3c_23 (e : Evidence) :
    applyRule check_aa508585ef3c_23 e = result check_aa508585ef3c_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa508585ef3c_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa508585ef3c_23.response = .yes :=
  triggered_iff check_aa508585ef3c_23 e
example : tests check_aa508585ef3c_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
