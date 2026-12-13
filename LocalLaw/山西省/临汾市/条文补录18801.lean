import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十七条（节选）　对危及旅游资源的开发行为，由旅游资源主管部门以及相关部门责令建设、经营单位采取限期保护措施；
事项与原文指定办理方
-/
def check_02a3183be6c9_27 : Rule :=
  ⟨"对危及旅游资源的开发行为，", "由旅游资源主管部门以及相关部门责令建设、经营单位采取限期保护措施", .assignment⟩
theorem rule_02a3183be6c9_27 (e : Evidence) :
    applyRule check_02a3183be6c9_27 e = result check_02a3183be6c9_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02a3183be6c9_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02a3183be6c9_27.response = .yes :=
  triggered_iff check_02a3183be6c9_27 e
example : tests check_02a3183be6c9_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十八条（节选）　跨县（市、区）的饮用水水源保护的监督管理工作，由市人民政府按照属地管理原则，明确到有关县（市、区）或者有关单位；
事项与原文指定办理方
-/
def check_95c4083e6d74_28 : Rule :=
  ⟨"跨县（市、区）的饮用水水源保护的监督管理工作，", "由市人民政府按照属地管理原则，明确到有关县（市、区）或者有关单位", .assignment⟩
theorem rule_95c4083e6d74_28 (e : Evidence) :
    applyRule check_95c4083e6d74_28 e = result check_95c4083e6d74_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95c4083e6d74_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95c4083e6d74_28.response = .yes :=
  triggered_iff check_95c4083e6d74_28 e
example : tests check_95c4083e6d74_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
