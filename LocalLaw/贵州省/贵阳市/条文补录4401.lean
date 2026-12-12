import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第二十条（节选）　因地质条件或者其他特殊情况，需要调整线路安全控制保护区和线路安全重点保护区范围的，由市自然资源和规划主管部门会同市交通等相关主管部门审核确定。
会同分工核对
-/
def check_eb030e4753ed_20 : Rule := ⟨"因地质条件或者其他特殊情况，需要调整线路安全控制保护区和线路安全重点保护区范围的，", "市自然资源和规划主管部门", .assignment, .joint, "市交通等相关主管部门", "审核确定"⟩
theorem rule_eb030e4753ed_20 (e : Evidence) :
    review check_eb030e4753ed_20 e = outcome .assignment (e check_eb030e4753ed_20).performed ∧
      outcome .assignment (e check_eb030e4753ed_20).performed ≠ .pending ↔
    corresponds check_eb030e4753ed_20 e ∧ outcome .assignment (e check_eb030e4753ed_20).performed ≠ .pending :=
  review_iff check_eb030e4753ed_20 e
example : tests check_eb030e4753ed_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
