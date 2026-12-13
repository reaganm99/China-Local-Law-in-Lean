import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十七条（节选）　法律法规实施机关属于本办法第二条规定的实行垂直领导的部门或者机构的，市人大常委会还可以将审议意见向其上一级主管机关通报。
完整前件与可选分支
-/
def check_a9f430f5395c_17 : Rule :=
  ⟨"法律法规实施机关属于本办法第二条规定的实行垂直领导的部门或者机构的", "市人大常委会还可以将审议意见向其上一级主管机关通报", .option⟩
theorem rule_a9f430f5395c_17 (e : Evidence) :
    applyRule check_a9f430f5395c_17 e = result check_a9f430f5395c_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9f430f5395c_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9f430f5395c_17.response = .yes :=
  triggered_iff check_a9f430f5395c_17 e
example : tests check_a9f430f5395c_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第二条（节选）　法律、法规对森林、湿地、自然保护区、风景名胜区等另有规定的，依照有关法律、法规执行。
完整前件与适用依据分支
-/
def check_8d4a2f4ec2d1_2 : Rule :=
  ⟨"法律、法规对森林、湿地、自然保护区、风景名胜区等另有规定的", "依照有关法律、法规执行", .referral⟩
theorem rule_8d4a2f4ec2d1_2 (e : Evidence) :
    applyRule check_8d4a2f4ec2d1_2 e = result check_8d4a2f4ec2d1_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d4a2f4ec2d1_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d4a2f4ec2d1_2.response = .yes :=
  triggered_iff check_8d4a2f4ec2d1_2 e
example : tests check_8d4a2f4ec2d1_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第三条（节选）　对淮海战役红色资源中的文物、英雄烈士纪念设施、历史建筑、档案和非物质文化遗产的保护管理，法律、法规另有规定的，还应当依照其规定执行。
完整前件与应办分支
-/
def check_735915ceab09_3 : Rule :=
  ⟨"对淮海战役红色资源中的文物、英雄烈士纪念设施、历史建筑、档案和非物质文化遗产的保护管理，法律、法规另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_735915ceab09_3 (e : Evidence) :
    applyRule check_735915ceab09_3 e = result check_735915ceab09_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_735915ceab09_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_735915ceab09_3.response = .yes :=
  triggered_iff check_735915ceab09_3 e
example : tests check_735915ceab09_3 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十九条（节选）　国有企业事业单位相关人员在调解过程中勤勉尽责、未牟取私利，出现结果未达预期效果或者造成一定损失的，依照有关规定不作负面评价。
完整前件与适用依据分支
-/
def check_a94ebaa7eec6_49 : Rule :=
  ⟨"国有企业事业单位相关人员在调解过程中勤勉尽责、未牟取私利，出现结果未达预期效果或者造成一定损失的", "依照有关规定不作负面评价", .referral⟩
theorem rule_a94ebaa7eec6_49 (e : Evidence) :
    applyRule check_a94ebaa7eec6_49 e = result check_a94ebaa7eec6_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a94ebaa7eec6_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a94ebaa7eec6_49.response = .yes :=
  triggered_iff check_a94ebaa7eec6_49 e
example : tests check_a94ebaa7eec6_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
