import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十二条（节选）　市司法行政部门应当会同数据管理、市场监督管理等部门建立涉企行政检查公示与备案系统，
会同机构与办理环节
-/
def check_a7fbb1ecba24_12 : Rule :=
  ⟨"市司法行政部门应当", "数据管理、市场监督管理等部门", "建立涉企行政检查公示与备案系统", false⟩
theorem rule_a7fbb1ecba24_12 (e : Evidence) :
    review check_a7fbb1ecba24_12 e = .matched ↔ confirmed check_a7fbb1ecba24_12 e :=
  matched_iff check_a7fbb1ecba24_12 e
example : tests check_a7fbb1ecba24_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
