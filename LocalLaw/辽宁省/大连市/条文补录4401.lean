import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十条（节选）　桥梁、隧道设施安全保护区由城市市政设施行政主管部门会同市规划行政主管部门按照国家、省、市的规定划定。
会同分工核对
-/
def check_ab2ca66d99b5_20 : Rule := ⟨"桥梁、隧道设施安全保护区", "城市市政设施行政主管部门", .assignment, .joint, "市规划行政主管部门", "按照国家、省、市的规定划定"⟩
theorem rule_ab2ca66d99b5_20 (e : Evidence) :
    review check_ab2ca66d99b5_20 e = outcome .assignment (e check_ab2ca66d99b5_20).performed ∧
      outcome .assignment (e check_ab2ca66d99b5_20).performed ≠ .pending ↔
    corresponds check_ab2ca66d99b5_20 e ∧ outcome .assignment (e check_ab2ca66d99b5_20).performed ≠ .pending :=
  review_iff check_ab2ca66d99b5_20 e
example : tests check_ab2ca66d99b5_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
