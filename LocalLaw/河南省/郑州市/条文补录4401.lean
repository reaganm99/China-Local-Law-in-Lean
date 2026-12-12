import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十七条（节选）　贾鲁河水域的船舶种类、数量、活动时间和区域，由市交通运输部门会同市水行政、生态环境等主管部门根据水域承载能力和保护管理工作需要确定并向社会公布。
会同分工核对
-/
def check_630ed554cab9_27 : Rule := ⟨"贾鲁河水域的船舶种类、数量、活动时间和区域，", "市交通运输部门", .assignment, .joint, "市水行政、生态环境等主管部门", "根据水域承载能力和保护管理工作需要确定并向社会公布"⟩
theorem rule_630ed554cab9_27 (e : Evidence) :
    review check_630ed554cab9_27 e = outcome .assignment (e check_630ed554cab9_27).performed ∧
      outcome .assignment (e check_630ed554cab9_27).performed ≠ .pending ↔
    corresponds check_630ed554cab9_27 e ∧ outcome .assignment (e check_630ed554cab9_27).performed ≠ .pending :=
  review_iff check_630ed554cab9_27 e
example : tests check_630ed554cab9_27 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
