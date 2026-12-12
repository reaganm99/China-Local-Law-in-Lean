import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三十五条（节选）　相关行政管理部门应当协同城市管理部门做好城市管理综合行政执法工作，协助城市管理部门依法收集、调取相关证据。
协同办理义务核对
-/
def check_936d43f730bf_35 : Rule := ⟨"", "相关行政管理部门", .duty, .coordinate, "城市管理部门", "做好城市管理综合行政执法工作，协助城市管理部门依法收集、调取相关证据"⟩
theorem rule_936d43f730bf_35 (e : Evidence) :
    review check_936d43f730bf_35 e = outcome .duty (e check_936d43f730bf_35).performed ∧
      outcome .duty (e check_936d43f730bf_35).performed ≠ .pending ↔
    corresponds check_936d43f730bf_35 e ∧ outcome .duty (e check_936d43f730bf_35).performed ≠ .pending :=
  review_iff check_936d43f730bf_35 e
example : tests check_936d43f730bf_35 =
    [.otherArrangement, .otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第九条（节选）　实施轨道交通线网专项规划时，由市发展和改革行政主管部门会同有关单位组织编制轨道交通分期建设规划。
会同分工核对
-/
def check_22e2bec29548_9 : Rule := ⟨"实施轨道交通线网专项规划时，", "市发展和改革行政主管部门", .assignment, .joint, "有关单位", "组织编制轨道交通分期建设规划"⟩
theorem rule_22e2bec29548_9 (e : Evidence) :
    review check_22e2bec29548_9 e = outcome .assignment (e check_22e2bec29548_9).performed ∧
      outcome .assignment (e check_22e2bec29548_9).performed ≠ .pending ↔
    corresponds check_22e2bec29548_9 e ∧ outcome .assignment (e check_22e2bec29548_9).performed ≠ .pending :=
  review_iff check_22e2bec29548_9 e
example : tests check_22e2bec29548_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
