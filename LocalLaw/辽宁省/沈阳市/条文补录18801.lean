import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第十二条（节选）　养犬许可证的年检时间、地点及要求，由公安机关予以公告。
事项与原文指定办理方
-/
def check_c11c48ceb4c5_12 : Rule :=
  ⟨"养犬许可证的年检时间、地点及要求，", "由公安机关予以公告", .assignment⟩
theorem rule_c11c48ceb4c5_12 (e : Evidence) :
    applyRule check_c11c48ceb4c5_12 e = result check_c11c48ceb4c5_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c11c48ceb4c5_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c11c48ceb4c5_12.response = .yes :=
  triggered_iff check_c11c48ceb4c5_12 e
example : tests check_c11c48ceb4c5_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第九条（节选）　各县（市）范围内的公共汽车客运发展规划由县（市）交通主管部门会同县（市）发展和改革、规划国土、公安、建设等管理部门组织编制，报本级人民政府批准，并报市交通主管部门备案。
事项与原文指定办理方
-/
def check_d2495461dbe2_9 : Rule :=
  ⟨"各县（市）范围内的公共汽车客运发展规划", "由县（市）交通主管部门会同县（市）发展和改革、规划国土、公安、建设等管理部门组织编制，报本级人民政府批准，并报市交通主管部门备案", .assignment⟩
theorem rule_d2495461dbe2_9 (e : Evidence) :
    applyRule check_d2495461dbe2_9 e = result check_d2495461dbe2_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2495461dbe2_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2495461dbe2_9.response = .yes :=
  triggered_iff check_d2495461dbe2_9 e
example : tests check_d2495461dbe2_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十五条（节选）　对福利企业年退税总额低于企业为残疾人职工缴纳基本养老、医疗、失业、工伤和生育保险费的，其企业缴纳部分的差额，由市和区、县（市）人民政府给予社会保险补贴。
事项与原文指定办理方
-/
def check_b8507bae058c_15 : Rule :=
  ⟨"对福利企业年退税总额低于企业为残疾人职工缴纳基本养老、医疗、失业、工伤和生育保险费的，其企业缴纳部分的差额，", "由市和区、县（市）人民政府给予社会保险补贴", .assignment⟩
theorem rule_b8507bae058c_15 (e : Evidence) :
    applyRule check_b8507bae058c_15 e = result check_b8507bae058c_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8507bae058c_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8507bae058c_15.response = .yes :=
  triggered_iff check_b8507bae058c_15 e
example : tests check_b8507bae058c_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第十四条（节选）　协商代表履行职责的期限由被代表方确定。
事项与原文指定办理方
-/
def check_eb56fef7b0da_14 : Rule :=
  ⟨"协商代表履行职责的期限", "由被代表方确定", .assignment⟩
theorem rule_eb56fef7b0da_14 (e : Evidence) :
    applyRule check_eb56fef7b0da_14 e = result check_eb56fef7b0da_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb56fef7b0da_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb56fef7b0da_14.response = .yes :=
  triggered_iff check_eb56fef7b0da_14 e
example : tests check_eb56fef7b0da_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
