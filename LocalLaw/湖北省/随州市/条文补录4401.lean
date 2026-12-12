import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第十一条（节选）　历史文化街区的确定由市住房和城乡建设部门会同自然资源和规划、文化和旅游等部门研究提出建议名单，并征求所在地县（市、区）人民政府和社会公众的意见，经专家委员会评审后按照法定程序报请省人民政府批准。
会同分工核对
-/
def check_9c8f83b0b965_11 : Rule := ⟨"历史文化街区的确定", "市住房和城乡建设部门", .assignment, .joint, "自然资源和规划、文化和旅游等部门", "研究提出建议名单，并征求所在地县（市、区）人民政府和社会公众的意见，经专家委员会评审后按照法定程序报请省人民政府批准"⟩
theorem rule_9c8f83b0b965_11 (e : Evidence) :
    review check_9c8f83b0b965_11 e = outcome .assignment (e check_9c8f83b0b965_11).performed ∧
      outcome .assignment (e check_9c8f83b0b965_11).performed ≠ .pending ↔
    corresponds check_9c8f83b0b965_11 e ∧ outcome .assignment (e check_9c8f83b0b965_11).performed ≠ .pending :=
  review_iff check_9c8f83b0b965_11 e
example : tests check_9c8f83b0b965_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
