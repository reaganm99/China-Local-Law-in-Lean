import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十六条（节选）　位于镇总体规划确定的建设用地范围内的村庄，不编制村庄规划，由市、县城乡规划主管部门或者镇人民政府依据城市总体规划、镇总体规划组织编制该区域的控制性详细规划。
事项与原文指定办理方
-/
def check_a3a759068a4b_16 : Rule :=
  ⟨"位于镇总体规划确定的建设用地范围内的村庄，不编制村庄规划，", "由市、县城乡规划主管部门或者镇人民政府依据城市总体规划、镇总体规划组织编制该区域的控制性详细规划", .assignment⟩
theorem rule_a3a759068a4b_16 (e : Evidence) :
    applyRule check_a3a759068a4b_16 e = result check_a3a759068a4b_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3a759068a4b_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3a759068a4b_16.response = .yes :=
  triggered_iff check_a3a759068a4b_16 e
example : tests check_a3a759068a4b_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十三条（节选）　环境卫生专业单位以及各单位自备的垃圾清运车辆，由市、县、区市容环境卫生行政主管部门统一登记编号，公安、交通行政主管部门按照审批权限审核发放通行、运输证件。
事项与原文指定办理方
-/
def check_093afb1bf54f_33 : Rule :=
  ⟨"环境卫生专业单位以及各单位自备的垃圾清运车辆，", "由市、县、区市容环境卫生行政主管部门统一登记编号，公安、交通行政主管部门按照审批权限审核发放通行、运输证件", .assignment⟩
theorem rule_093afb1bf54f_33 (e : Evidence) :
    applyRule check_093afb1bf54f_33 e = result check_093afb1bf54f_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_093afb1bf54f_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_093afb1bf54f_33.response = .yes :=
  triggered_iff check_093afb1bf54f_33 e
example : tests check_093afb1bf54f_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五十七条（节选）　具体分值由市公安机关交通管理部门确定，并向社会公布。
事项与原文指定办理方
-/
def check_1a070ede4f66_57 : Rule :=
  ⟨"具体分值", "由市公安机关交通管理部门确定，并向社会公布", .assignment⟩
theorem rule_1a070ede4f66_57 (e : Evidence) :
    applyRule check_1a070ede4f66_57 e = result check_1a070ede4f66_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a070ede4f66_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a070ede4f66_57.response = .yes :=
  triggered_iff check_1a070ede4f66_57 e
example : tests check_1a070ede4f66_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
