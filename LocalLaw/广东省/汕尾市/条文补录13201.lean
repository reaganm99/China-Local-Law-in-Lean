import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十七条（节选）　三线运营企业未履行法定义务，或者不配合三线管理工作的，由其主管部门按照有关规定予以处理。
完整前件与指定办理分支
-/
def check_7ff37d4643af_37 : Rule :=
  ⟨"三线运营企业未履行法定义务，或者不配合三线管理工作的", "由其主管部门按照有关规定予以处理", .assignment⟩
theorem rule_7ff37d4643af_37 (e : Evidence) :
    applyRule check_7ff37d4643af_37 e = result check_7ff37d4643af_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ff37d4643af_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ff37d4643af_37.response = .yes :=
  triggered_iff check_7ff37d4643af_37 e
example : tests check_7ff37d4643af_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
