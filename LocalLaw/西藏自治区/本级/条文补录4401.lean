import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第十二条（节选）　建设、城乡规划行政主管部门应当会同有关部门，实施城市道路、桥梁、停车场和道路配套设施的规划、设计和建设，负责城市道路交通安全设施的设置、维护和管理，保障城市道路畅通。
会同办理义务核对
-/
def check_cd73cbb174f5_12 : Rule := ⟨"", "建设、城乡规划行政主管部门", .duty, .joint, "有关部门", "实施城市道路、桥梁、停车场和道路配套设施的规划、设计和建设，负责城市道路交通安全设施的设置、维护和管理，保障城市道路畅通"⟩
theorem rule_cd73cbb174f5_12 (e : Evidence) :
    review check_cd73cbb174f5_12 e = outcome .duty (e check_cd73cbb174f5_12).performed ∧
      outcome .duty (e check_cd73cbb174f5_12).performed ≠ .pending ↔
    corresponds check_cd73cbb174f5_12 e ∧ outcome .duty (e check_cd73cbb174f5_12).performed ≠ .pending :=
  review_iff check_cd73cbb174f5_12 e
example : tests check_cd73cbb174f5_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
