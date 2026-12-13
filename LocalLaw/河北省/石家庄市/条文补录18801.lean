import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第二十条（节选）　居民住宅项目配建医疗卫生设施经验收合格后，按照有关规定或者合同约定移交辖区人民政府，由卫生健康主管部门管理使用。
事项与原文指定办理方
-/
def check_8dcbb980fafe_20 : Rule :=
  ⟨"居民住宅项目配建医疗卫生设施经验收合格后，按照有关规定或者合同约定移交辖区人民政府，", "由卫生健康主管部门管理使用", .assignment⟩
theorem rule_8dcbb980fafe_20 (e : Evidence) :
    applyRule check_8dcbb980fafe_20 e = result check_8dcbb980fafe_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8dcbb980fafe_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8dcbb980fafe_20.response = .yes :=
  triggered_iff check_8dcbb980fafe_20 e
example : tests check_8dcbb980fafe_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十六条（节选）　违反本条例规定,城市环境卫生未达到标准的,由城市管理综合执法等有关行政主管部门或者有关乡镇人民政府、街道办事处责令限期改正,对违法行为依法予以处罚。
事项与原文指定办理方
-/
def check_b79d3df4ead1_36 : Rule :=
  ⟨"违反本条例规定,城市环境卫生未达到标准的,", "由城市管理综合执法等有关行政主管部门或者有关乡镇人民政府、街道办事处责令限期改正,对违法行为依法予以处罚", .assignment⟩
theorem rule_b79d3df4ead1_36 (e : Evidence) :
    applyRule check_b79d3df4ead1_36 e = result check_b79d3df4ead1_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b79d3df4ead1_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b79d3df4ead1_36.response = .yes :=
  triggered_iff check_b79d3df4ead1_36 e
example : tests check_b79d3df4ead1_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
