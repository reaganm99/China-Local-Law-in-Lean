import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十条（节选）　实行政府指导价的，物业服务收费基准价以及浮动幅度由价格主管部门会同物业主管部门依法制定。
会同分工核对
-/
def check_72c390d7a7aa_50 : Rule := ⟨"实行政府指导价的，物业服务收费基准价以及浮动幅度", "价格主管部门", .assignment, .joint, "物业主管部门", "依法制定"⟩
theorem rule_72c390d7a7aa_50 (e : Evidence) :
    review check_72c390d7a7aa_50 e = outcome .assignment (e check_72c390d7a7aa_50).performed ∧
      outcome .assignment (e check_72c390d7a7aa_50).performed ≠ .pending ↔
    corresponds check_72c390d7a7aa_50 e ∧ outcome .assignment (e check_72c390d7a7aa_50).performed ≠ .pending :=
  review_iff check_72c390d7a7aa_50 e
example : tests check_72c390d7a7aa_50 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
