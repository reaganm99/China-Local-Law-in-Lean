import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十七条（节选）　在航道范围内组织影响通航的水上活动，由市交通运输主管部门划定活动区域，发布禁航公告，并按照有关规定设置警示标志。
事项与原文指定办理方
-/
def check_4f5ac9f18c67_27 : Rule :=
  ⟨"在航道范围内组织影响通航的水上活动，", "由市交通运输主管部门划定活动区域，发布禁航公告，并按照有关规定设置警示标志", .assignment⟩
theorem rule_4f5ac9f18c67_27 (e : Evidence) :
    applyRule check_4f5ac9f18c67_27 e = result check_4f5ac9f18c67_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f5ac9f18c67_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f5ac9f18c67_27.response = .yes :=
  triggered_iff check_4f5ac9f18c67_27 e
example : tests check_4f5ac9f18c67_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第三十一条（节选）　高新区内设置的户外广告、牌匾和标识由高新区管委会会同有关部门按统一规划和设置标准进行管理。
事项与原文指定办理方
-/
def check_946244cafcce_31 : Rule :=
  ⟨"高新区内设置的户外广告、牌匾和标识", "由高新区管委会会同有关部门按统一规划和设置标准进行管理", .assignment⟩
theorem rule_946244cafcce_31 (e : Evidence) :
    applyRule check_946244cafcce_31 e = result check_946244cafcce_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_946244cafcce_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_946244cafcce_31.response = .yes :=
  triggered_iff check_946244cafcce_31 e
example : tests check_946244cafcce_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
