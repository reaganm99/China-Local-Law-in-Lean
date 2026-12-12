import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十二条（节选）　城市分区规划，在市人民政府组织领导下，由市城市规划行政主管部门会同有关区人民政府共同组织编制。
会同分工核对
-/
def check_2665932de1b0_12 : Rule := ⟨"城市分区规划，在市人民政府组织领导下，", "市城市规划行政主管部门", .assignment, .joint, "有关区人民政府", "共同组织编制"⟩
theorem rule_2665932de1b0_12 (e : Evidence) :
    review check_2665932de1b0_12 e = outcome .assignment (e check_2665932de1b0_12).performed ∧
      outcome .assignment (e check_2665932de1b0_12).performed ≠ .pending ↔
    corresponds check_2665932de1b0_12 e ∧ outcome .assignment (e check_2665932de1b0_12).performed ≠ .pending :=
  review_iff check_2665932de1b0_12 e
example : tests check_2665932de1b0_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三十六条（节选）　殡仪服务中心（站）、殡仪馆的收费项目和收费标准，由市、自治县民政部门会同物价部门制定，并向社会公布。
会同分工核对
-/
def check_8e4aec44149c_36 : Rule := ⟨"殡仪服务中心（站）、殡仪馆的收费项目和收费标准，", "市、自治县民政部门", .assignment, .joint, "物价部门", "制定，并向社会公布"⟩
theorem rule_8e4aec44149c_36 (e : Evidence) :
    review check_8e4aec44149c_36 e = outcome .assignment (e check_8e4aec44149c_36).performed ∧
      outcome .assignment (e check_8e4aec44149c_36).performed ≠ .pending ↔
    corresponds check_8e4aec44149c_36 e ∧ outcome .assignment (e check_8e4aec44149c_36).performed ≠ .pending :=
  review_iff check_8e4aec44149c_36 e
example : tests check_8e4aec44149c_36 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
