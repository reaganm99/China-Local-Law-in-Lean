import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第二十五条（节选）　工会、共青团、妇联等群团组织以及各类公益基金会、社会福利机构应当会同教育行政主管部门，共同策划组织中小学生参与社会服务和劳动志愿活动。
会同办理义务核对
-/
def check_5861900f2674_25 : Rule := ⟨"", "工会、共青团、妇联等群团组织以及各类公益基金会、社会福利机构", .duty, .joint, "教育行政主管部门", "共同策划组织中小学生参与社会服务和劳动志愿活动"⟩
theorem rule_5861900f2674_25 (e : Evidence) :
    review check_5861900f2674_25 e = outcome .duty (e check_5861900f2674_25).performed ∧
      outcome .duty (e check_5861900f2674_25).performed ≠ .pending ↔
    corresponds check_5861900f2674_25 e ∧ outcome .duty (e check_5861900f2674_25).performed ≠ .pending :=
  review_iff check_5861900f2674_25 e
example : tests check_5861900f2674_25 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
