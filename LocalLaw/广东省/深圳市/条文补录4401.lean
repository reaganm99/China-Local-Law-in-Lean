import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十九条（节选）　市、区主管部门应当会同相关部门合理安排生活垃圾运输车辆的作业时间和路线，避免交通拥堵和噪声扰民。
会同办理义务核对
-/
def check_c9757f2a337c_29 : Rule := ⟨"", "市、区主管部门", .duty, .joint, "相关部门", "合理安排生活垃圾运输车辆的作业时间和路线，避免交通拥堵和噪声扰民"⟩
theorem rule_c9757f2a337c_29 (e : Evidence) :
    review check_c9757f2a337c_29 e = outcome .duty (e check_c9757f2a337c_29).performed ∧
      outcome .duty (e check_c9757f2a337c_29).performed ≠ .pending ↔
    corresponds check_c9757f2a337c_29 e ∧ outcome .duty (e check_c9757f2a337c_29).performed ≠ .pending :=
  review_iff check_c9757f2a337c_29 e
example : tests check_c9757f2a337c_29 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
