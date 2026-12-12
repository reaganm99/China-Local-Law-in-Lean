import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十三条（节选）　主要街道和重点区域的范围，由市、县级城市市容和环境卫生行政主管部门会同自然资源和规划、住房和城乡建设等部门划定，经本级人民政府批准后公布实施。
会同分工核对
-/
def check_b29cbe1416e3_13 : Rule := ⟨"主要街道和重点区域的范围，", "市、县级城市市容和环境卫生行政主管部门", .assignment, .joint, "自然资源和规划、住房和城乡建设等部门", "划定，经本级人民政府批准后公布实施"⟩
theorem rule_b29cbe1416e3_13 (e : Evidence) :
    review check_b29cbe1416e3_13 e = outcome .assignment (e check_b29cbe1416e3_13).performed ∧
      outcome .assignment (e check_b29cbe1416e3_13).performed ≠ .pending ↔
    corresponds check_b29cbe1416e3_13 e ∧ outcome .assignment (e check_b29cbe1416e3_13).performed ≠ .pending :=
  review_iff check_b29cbe1416e3_13 e
example : tests check_b29cbe1416e3_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
