import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十一条（节选）　森林火灾扑救费用包括误工补贴和生活补助以及扑救森林火灾所发生的其他费用，具体标准由省人民政府林业主管部门会同财政等有关行政管理部门制定，并报省人民政府批准后实施。
会同分工核对
-/
def check_7241dc953955_31 : Rule := ⟨"森林火灾扑救费用包括误工补贴和生活补助以及扑救森林火灾所发生的其他费用，具体标准", "省人民政府林业主管部门", .assignment, .joint, "财政等有关行政管理部门", "制定，并报省人民政府批准后实施"⟩
theorem rule_7241dc953955_31 (e : Evidence) :
    review check_7241dc953955_31 e = outcome .assignment (e check_7241dc953955_31).performed ∧
      outcome .assignment (e check_7241dc953955_31).performed ≠ .pending ↔
    corresponds check_7241dc953955_31 e ∧ outcome .assignment (e check_7241dc953955_31).performed ≠ .pending :=
  review_iff check_7241dc953955_31 e
example : tests check_7241dc953955_31 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
