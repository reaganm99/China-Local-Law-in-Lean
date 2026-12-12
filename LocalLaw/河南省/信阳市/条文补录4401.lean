import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十一条（节选）　市容和环境卫生责任区的具体范围，由市、县（区）人民政府市容环境卫生行政主管部门会同有关部门按照规定划分。
会同分工核对
-/
def check_e96b4b3ef705_11 : Rule := ⟨"市容和环境卫生责任区的具体范围，", "市、县（区）人民政府市容环境卫生行政主管部门", .assignment, .joint, "有关部门", "按照规定划分"⟩
theorem rule_e96b4b3ef705_11 (e : Evidence) :
    review check_e96b4b3ef705_11 e = outcome .assignment (e check_e96b4b3ef705_11).performed ∧
      outcome .assignment (e check_e96b4b3ef705_11).performed ≠ .pending ↔
    corresponds check_e96b4b3ef705_11 e ∧ outcome .assignment (e check_e96b4b3ef705_11).performed ≠ .pending :=
  review_iff check_e96b4b3ef705_11 e
example : tests check_e96b4b3ef705_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
