import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十八条（节选）　在专项检查中发现农贸市场存在食品安全隐患的，由市场监督管理部门对农贸市场开办者进行责任约谈。
分句明示条件·完整前件与指定办理分支
-/
def check_c4557adc36ee_28 : Rule :=
  ⟨"在专项检查中发现农贸市场存在食品安全隐患的", "由市场监督管理部门对农贸市场开办者进行责任约谈", .assignment⟩
theorem rule_c4557adc36ee_28 (e : Evidence) :
    applyRule check_c4557adc36ee_28 e = result check_c4557adc36ee_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4557adc36ee_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4557adc36ee_28.response = .yes :=
  triggered_iff check_c4557adc36ee_28 e
example : tests check_c4557adc36ee_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第三十四条（节选）　对不文明行为的劝阻人、举报人、投诉人进行威胁、侮辱、殴打，违反治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_d2315485ce1c_34 : Rule :=
  ⟨"对不文明行为的劝阻人、举报人、投诉人进行威胁、侮辱、殴打，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_d2315485ce1c_34 (e : Evidence) :
    applyRule check_d2315485ce1c_34 e = result check_d2315485ce1c_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2315485ce1c_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2315485ce1c_34.response = .yes :=
  triggered_iff check_d2315485ce1c_34 e
example : tests check_d2315485ce1c_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
