import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十条（节选）　水资源综合科学考察和调查评价，由县级以上人民政府水行政主管部门会同同级有关部门组织进行。
会同分工核对
-/
def check_c434f227a4e4_10 : Rule := ⟨"水资源综合科学考察和调查评价，", "县级以上人民政府水行政主管部门", .assignment, .joint, "同级有关部门", "组织进行"⟩
theorem rule_c434f227a4e4_10 (e : Evidence) :
    review check_c434f227a4e4_10 e = outcome .assignment (e check_c434f227a4e4_10).performed ∧
      outcome .assignment (e check_c434f227a4e4_10).performed ≠ .pending ↔
    corresponds check_c434f227a4e4_10 e ∧ outcome .assignment (e check_c434f227a4e4_10).performed ≠ .pending :=
  review_iff check_c434f227a4e4_10 e
example : tests check_c434f227a4e4_10 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十一条（节选）　轨道交通线网规划、用地控制规划由市轨道交通管理机构会同市自然资源和规划部门组织编制，按照国家有关规定审批、备案。
会同分工核对
-/
def check_a4c2352d23d0_11 : Rule := ⟨"轨道交通线网规划、用地控制规划", "市轨道交通管理机构", .assignment, .joint, "市自然资源和规划部门", "组织编制，按照国家有关规定审批、备案"⟩
theorem rule_a4c2352d23d0_11 (e : Evidence) :
    review check_a4c2352d23d0_11 e = outcome .assignment (e check_a4c2352d23d0_11).performed ∧
      outcome .assignment (e check_a4c2352d23d0_11).performed ≠ .pending ↔
    corresponds check_a4c2352d23d0_11 e ∧ outcome .assignment (e check_a4c2352d23d0_11).performed ≠ .pending :=
  review_iff check_a4c2352d23d0_11 e
example : tests check_a4c2352d23d0_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
