import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十三条（节选）　未利用地、复垦土地等拟开垦为耕地的，由市、县（区）人民政府农业农村部门会同生态环境、自然资源和规划部门进行土壤污染状况调查，依法进行分类管理。
会同分工核对
-/
def check_b2a94ee0afa3_13 : Rule := ⟨"未利用地、复垦土地等拟开垦为耕地的，", "市、县（区）人民政府农业农村部门", .assignment, .joint, "生态环境、自然资源和规划部门", "进行土壤污染状况调查，依法进行分类管理"⟩
theorem rule_b2a94ee0afa3_13 (e : Evidence) :
    review check_b2a94ee0afa3_13 e = outcome .assignment (e check_b2a94ee0afa3_13).performed ∧
      outcome .assignment (e check_b2a94ee0afa3_13).performed ≠ .pending ↔
    corresponds check_b2a94ee0afa3_13 e ∧ outcome .assignment (e check_b2a94ee0afa3_13).performed ≠ .pending :=
  review_iff check_b2a94ee0afa3_13 e
example : tests check_b2a94ee0afa3_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
