import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十六条（节选）　网格指导员一般由负责联系村、社区的机关干部和国有企业事业单位管理人员兼任。
事项与原文指定办理方
-/
def check_17ccaf099dbb_16 : Rule :=
  ⟨"网格指导员一般", "由负责联系村、社区的机关干部和国有企业事业单位管理人员兼任", .assignment⟩
theorem rule_17ccaf099dbb_16 (e : Evidence) :
    applyRule check_17ccaf099dbb_16 e = result check_17ccaf099dbb_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17ccaf099dbb_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17ccaf099dbb_16.response = .yes :=
  triggered_iff check_17ccaf099dbb_16 e
example : tests check_17ccaf099dbb_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第四十四条（节选）　违反本条例第二十一条规定,任何单位或者个人阻碍网格化服务管理人员依法履职,违反《中华人民共和国治安管理处罚法》的行为,由公安机关依法处罚。
事项与原文指定办理方
-/
def check_17ccaf099dbb_44 : Rule :=
  ⟨"违反本条例第二十一条规定,任何单位或者个人阻碍网格化服务管理人员依法履职,违反《中华人民共和国治安管理处罚法》的行为,", "由公安机关依法处罚", .assignment⟩
theorem rule_17ccaf099dbb_44 (e : Evidence) :
    applyRule check_17ccaf099dbb_44 e = result check_17ccaf099dbb_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17ccaf099dbb_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17ccaf099dbb_44.response = .yes :=
  triggered_iff check_17ccaf099dbb_44 e
example : tests check_17ccaf099dbb_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
