import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十五条（节选）　县（市、区）住房和城乡建设主管部门应当会同城乡规划、文化（文物）旅游、档案等部门，建立传统村落和传统建筑档案。
会同办理义务核对
-/
def check_7902e4e621f0_15 : Rule := ⟨"", "县（市、区）住房和城乡建设主管部门", .duty, .joint, "城乡规划、文化（文物）旅游、档案等部门", "建立传统村落和传统建筑档案"⟩
theorem rule_7902e4e621f0_15 (e : Evidence) :
    review check_7902e4e621f0_15 e = outcome .duty (e check_7902e4e621f0_15).performed ∧
      outcome .duty (e check_7902e4e621f0_15).performed ≠ .pending ↔
    corresponds check_7902e4e621f0_15 e ∧ outcome .duty (e check_7902e4e621f0_15).performed ≠ .pending :=
  review_iff check_7902e4e621f0_15 e
example : tests check_7902e4e621f0_15 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第三十条（节选）　县（市、区）文化主管部门应当会同有关部门，对传统村落中留存的民俗文化、耕读文化、地名文化、传统技艺等传统文化进行调查、收集、整理、研究，推动传统文化保护、传承和传播。
会同办理义务核对
-/
def check_7902e4e621f0_30 : Rule := ⟨"", "县（市、区）文化主管部门", .duty, .joint, "有关部门", "对传统村落中留存的民俗文化、耕读文化、地名文化、传统技艺等传统文化进行调查、收集、整理、研究，推动传统文化保护、传承和传播"⟩
theorem rule_7902e4e621f0_30 (e : Evidence) :
    review check_7902e4e621f0_30 e = outcome .duty (e check_7902e4e621f0_30).performed ∧
      outcome .duty (e check_7902e4e621f0_30).performed ≠ .pending ↔
    corresponds check_7902e4e621f0_30 e ∧ outcome .duty (e check_7902e4e621f0_30).performed ≠ .pending :=
  review_iff check_7902e4e621f0_30 e
example : tests check_7902e4e621f0_30 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
