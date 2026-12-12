import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第十五条（节选）　公共绿地等级标准由市建设主管部门会同有关部门，依法根据规模、区位、人流量等制定。
会同分工核对
-/
def check_410af4dcbffe_15 : Rule := ⟨"公共绿地等级标准", "市建设主管部门", .assignment, .joint, "有关部门", "依法根据规模、区位、人流量等制定"⟩
theorem rule_410af4dcbffe_15 (e : Evidence) :
    review check_410af4dcbffe_15 e = outcome .assignment (e check_410af4dcbffe_15).performed ∧
      outcome .assignment (e check_410af4dcbffe_15).performed ≠ .pending ↔
    corresponds check_410af4dcbffe_15 e ∧ outcome .assignment (e check_410af4dcbffe_15).performed ≠ .pending :=
  review_iff check_410af4dcbffe_15 e
example : tests check_410af4dcbffe_15 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
