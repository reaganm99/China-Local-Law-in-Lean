import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三十一条（节选）　其他燃气设施的保护范围由市、县（区）人民政府燃气主管部门会同自然资源等部门按照国家有关标准和规定划定。
会同分工核对
-/
def check_481862debaf4_31 : Rule := ⟨"其他燃气设施的保护范围", "市、县（区）人民政府燃气主管部门", .assignment, .joint, "自然资源等部门", "按照国家有关标准和规定划定"⟩
theorem rule_481862debaf4_31 (e : Evidence) :
    review check_481862debaf4_31 e = outcome .assignment (e check_481862debaf4_31).performed ∧
      outcome .assignment (e check_481862debaf4_31).performed ≠ .pending ↔
    corresponds check_481862debaf4_31 e ∧ outcome .assignment (e check_481862debaf4_31).performed ≠ .pending :=
  review_iff check_481862debaf4_31 e
example : tests check_481862debaf4_31 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
