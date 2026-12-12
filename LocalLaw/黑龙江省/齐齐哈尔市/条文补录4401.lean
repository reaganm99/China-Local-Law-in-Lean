import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第十八条（节选）　绿地占用挖掘赔偿费和树木赔偿费的标准由市、县（市）城市绿化行政主管部门会同有关部门制定，并通过市、县（市）人民政府网站向社会公布。
会同分工核对
-/
def check_cfa8b89b2fd6_18 : Rule := ⟨"绿地占用挖掘赔偿费和树木赔偿费的标准", "市、县（市）城市绿化行政主管部门", .assignment, .joint, "有关部门", "制定，并通过市、县（市）人民政府网站向社会公布"⟩
theorem rule_cfa8b89b2fd6_18 (e : Evidence) :
    review check_cfa8b89b2fd6_18 e = outcome .assignment (e check_cfa8b89b2fd6_18).performed ∧
      outcome .assignment (e check_cfa8b89b2fd6_18).performed ≠ .pending ↔
    corresponds check_cfa8b89b2fd6_18 e ∧ outcome .assignment (e check_cfa8b89b2fd6_18).performed ≠ .pending :=
  review_iff check_cfa8b89b2fd6_18 e
example : tests check_cfa8b89b2fd6_18 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
