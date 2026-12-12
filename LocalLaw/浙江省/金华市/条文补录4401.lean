import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十七条（节选）　市级首台（套）装备、首批次新材料、首版次软件推广应用目录由市经济和信息化主管部门会同财政、科学技术等部门定期发布。
会同分工核对
-/
def check_c1dca7bc2f89_17 : Rule := ⟨"市级首台（套）装备、首批次新材料、首版次软件推广应用目录", "市经济和信息化主管部门", .assignment, .joint, "财政、科学技术等部门", "定期发布"⟩
theorem rule_c1dca7bc2f89_17 (e : Evidence) :
    review check_c1dca7bc2f89_17 e = outcome .assignment (e check_c1dca7bc2f89_17).performed ∧
      outcome .assignment (e check_c1dca7bc2f89_17).performed ≠ .pending ↔
    corresponds check_c1dca7bc2f89_17 e ∧ outcome .assignment (e check_c1dca7bc2f89_17).performed ≠ .pending :=
  review_iff check_c1dca7bc2f89_17 e
example : tests check_c1dca7bc2f89_17 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十二条（节选）　县（市、区）传统村落保护主管部门应当会同自然资源和规划、农业农村、文化（文物）旅游等部门，及时编制传统村落保护发展总体规划，统筹推进传统村落保护工作。
会同办理义务核对
-/
def check_caf39de3900f_12 : Rule := ⟨"", "县（市、区）传统村落保护主管部门", .duty, .joint, "自然资源和规划、农业农村、文化（文物）旅游等部门", "及时编制传统村落保护发展总体规划，统筹推进传统村落保护工作"⟩
theorem rule_caf39de3900f_12 (e : Evidence) :
    review check_caf39de3900f_12 e = outcome .duty (e check_caf39de3900f_12).performed ∧
      outcome .duty (e check_caf39de3900f_12).performed ≠ .pending ↔
    corresponds check_caf39de3900f_12 e ∧ outcome .duty (e check_caf39de3900f_12).performed ≠ .pending :=
  review_iff check_caf39de3900f_12 e
example : tests check_caf39de3900f_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
