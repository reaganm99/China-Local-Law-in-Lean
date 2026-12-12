import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第十七条（节选）　建设控制地带与经自治区人民政府批准，由自治区人民政府文物行政部门会同城乡规划行政部门划定并公布的建设控制地带相一致。
会同分工核对
-/
def check_d6eb366b492e_17 : Rule := ⟨"建设控制地带与经自治区人民政府批准，", "自治区人民政府文物行政部门", .assignment, .joint, "城乡规划行政部门", "划定并公布的建设控制地带相一致"⟩
theorem rule_d6eb366b492e_17 (e : Evidence) :
    review check_d6eb366b492e_17 e = outcome .assignment (e check_d6eb366b492e_17).performed ∧
      outcome .assignment (e check_d6eb366b492e_17).performed ≠ .pending ↔
    corresponds check_d6eb366b492e_17 e ∧ outcome .assignment (e check_d6eb366b492e_17).performed ≠ .pending :=
  review_iff check_d6eb366b492e_17 e
example : tests check_d6eb366b492e_17 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
