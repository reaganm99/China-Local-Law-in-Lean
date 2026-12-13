import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第二十三条（节选）　海绵城市建设单位和勘察、设计、施工、监理、工程质量检测、施工图审查、运行维护等企业违反本条例规定的，应当纳入建筑市场主体信用档案，住房和城乡建设、发展和改革、市场监管等部门依法实施信用监管。
分句明示条件·完整前件与应办分支
-/
def check_68bf4bd9a833_23 : Rule :=
  ⟨"海绵城市建设单位和勘察、设计、施工、监理、工程质量检测、施工图审查、运行维护等企业违反本条例规定的", "应当纳入建筑市场主体信用档案，住房和城乡建设、发展和改革、市场监管等部门依法实施信用监管", .duty⟩
theorem rule_68bf4bd9a833_23 (e : Evidence) :
    applyRule check_68bf4bd9a833_23 e = result check_68bf4bd9a833_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68bf4bd9a833_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68bf4bd9a833_23.response = .yes :=
  triggered_iff check_68bf4bd9a833_23 e
example : tests check_68bf4bd9a833_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
