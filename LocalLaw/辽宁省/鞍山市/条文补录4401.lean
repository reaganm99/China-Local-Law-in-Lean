import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十二条（节选）　市管理中心的管理费用标准，由省人民政府建设行政主管部门会同省财政部门按照略高于国家规定的事业单位费用标准制定。
会同分工核对
-/
def check_ed219cc9e0fa_32 : Rule := ⟨"市管理中心的管理费用标准，", "省人民政府建设行政主管部门", .assignment, .joint, "省财政部门", "按照略高于国家规定的事业单位费用标准制定"⟩
theorem rule_ed219cc9e0fa_32 (e : Evidence) :
    review check_ed219cc9e0fa_32 e = outcome .assignment (e check_ed219cc9e0fa_32).performed ∧
      outcome .assignment (e check_ed219cc9e0fa_32).performed ≠ .pending ↔
    corresponds check_ed219cc9e0fa_32 e ∧ outcome .assignment (e check_ed219cc9e0fa_32).performed ≠ .pending :=
  review_iff check_ed219cc9e0fa_32 e
example : tests check_ed219cc9e0fa_32 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
