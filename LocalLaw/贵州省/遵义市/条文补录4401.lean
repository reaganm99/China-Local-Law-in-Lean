import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十七条（节选）　有关法规具体问题的询问，由法制工作机构会同有关专门委员会进行研究，予以答复；
会同分工核对
-/
def check_125278d274f5_57 : Rule := ⟨"有关法规具体问题的询问，", "法制工作机构", .assignment, .joint, "有关专门委员会", "进行研究，予以答复"⟩
theorem rule_125278d274f5_57 (e : Evidence) :
    review check_125278d274f5_57 e = outcome .assignment (e check_125278d274f5_57).performed ∧
      outcome .assignment (e check_125278d274f5_57).performed ≠ .pending ↔
    corresponds check_125278d274f5_57 e ∧ outcome .assignment (e check_125278d274f5_57).performed ≠ .pending :=
  review_iff check_125278d274f5_57 e
example : tests check_125278d274f5_57 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
