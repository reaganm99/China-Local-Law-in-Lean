import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第四十五条（节选）　公民、法人和其他组织有下列阻碍城市管理部门工作人员依法执行职务情形之一，构成治安违法行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_574d7433afa3_45 : Rule :=
  ⟨"公民、法人和其他组织有下列阻碍城市管理部门工作人员依法执行职务情形之一，构成治安违法行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .assignment⟩
theorem rule_574d7433afa3_45 (e : Evidence) :
    applyRule check_574d7433afa3_45 e = result check_574d7433afa3_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_574d7433afa3_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_574d7433afa3_45.response = .yes :=
  triggered_iff check_574d7433afa3_45 e
example : tests check_574d7433afa3_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
