import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十八条（节选）　市、县（市、区）人民政府水行政主管部门应当会同生态环境、农业农村等主管部门，根据生活、生产经营和生态环境用水以及防汛抗旱等需要，科学核定府澴河流域水库等水利工程的下泄流量和泄流时段。
会同办理义务核对
-/
def check_8876d6ab3c17_18 : Rule := ⟨"", "市、县（市、区）人民政府水行政主管部门", .duty, .joint, "生态环境、农业农村等主管部门", "根据生活、生产经营和生态环境用水以及防汛抗旱等需要，科学核定府澴河流域水库等水利工程的下泄流量和泄流时段"⟩
theorem rule_8876d6ab3c17_18 (e : Evidence) :
    review check_8876d6ab3c17_18 e = outcome .duty (e check_8876d6ab3c17_18).performed ∧
      outcome .duty (e check_8876d6ab3c17_18).performed ≠ .pending ↔
    corresponds check_8876d6ab3c17_18 e ∧ outcome .duty (e check_8876d6ab3c17_18).performed ≠ .pending :=
  review_iff check_8876d6ab3c17_18 e
example : tests check_8876d6ab3c17_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
