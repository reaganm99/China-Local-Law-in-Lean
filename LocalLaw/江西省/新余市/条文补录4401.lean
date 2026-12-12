import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第二十五条（节选）　生态环境主管部门应当会同水行政、住房和城乡建设、城市管理等部门，对孔目江沿岸排污口定期排查。
会同办理义务核对
-/
def check_44f06a5d86ea_25 : Rule := ⟨"", "生态环境主管部门", .duty, .joint, "水行政、住房和城乡建设、城市管理等部门", "对孔目江沿岸排污口定期排查"⟩
theorem rule_44f06a5d86ea_25 (e : Evidence) :
    review check_44f06a5d86ea_25 e = outcome .duty (e check_44f06a5d86ea_25).performed ∧
      outcome .duty (e check_44f06a5d86ea_25).performed ≠ .pending ↔
    corresponds check_44f06a5d86ea_25 e ∧ outcome .duty (e check_44f06a5d86ea_25).performed ≠ .pending :=
  review_iff check_44f06a5d86ea_25 e
example : tests check_44f06a5d86ea_25 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
