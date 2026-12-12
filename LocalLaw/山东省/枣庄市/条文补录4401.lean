import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十一条（节选）　市、区（市）水利渔业部门应当会同环境保护、住房城乡建设、国土资源、卫生计生等部门，对水资源条件、用水需求和污染风险等进行科学论证，提出饮用水水源地名录方案，报本级人民政府核准后向社会公布。
会同办理义务核对
-/
def check_c4070f56d359_11 : Rule := ⟨"", "市、区（市）水利渔业部门", .duty, .joint, "环境保护、住房城乡建设、国土资源、卫生计生等部门", "对水资源条件、用水需求和污染风险等进行科学论证，提出饮用水水源地名录方案，报本级人民政府核准后向社会公布"⟩
theorem rule_c4070f56d359_11 (e : Evidence) :
    review check_c4070f56d359_11 e = outcome .duty (e check_c4070f56d359_11).performed ∧
      outcome .duty (e check_c4070f56d359_11).performed ≠ .pending ↔
    corresponds check_c4070f56d359_11 e ∧ outcome .duty (e check_c4070f56d359_11).performed ≠ .pending :=
  review_iff check_c4070f56d359_11 e
example : tests check_c4070f56d359_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
