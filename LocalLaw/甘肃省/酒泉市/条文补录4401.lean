import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第十一条（节选）　收费标准由价格主管部门会同住房和城乡建设主管部门按照有关规定确定。
会同分工核对
-/
def check_331d1c6e4aec_11 : Rule := ⟨"收费标准", "价格主管部门", .assignment, .joint, "住房和城乡建设主管部门", "按照有关规定确定"⟩
theorem rule_331d1c6e4aec_11 (e : Evidence) :
    review check_331d1c6e4aec_11 e = outcome .assignment (e check_331d1c6e4aec_11).performed ∧
      outcome .assignment (e check_331d1c6e4aec_11).performed ≠ .pending ↔
    corresponds check_331d1c6e4aec_11 e ∧ outcome .assignment (e check_331d1c6e4aec_11).performed ≠ .pending :=
  review_iff check_331d1c6e4aec_11 e
example : tests check_331d1c6e4aec_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
