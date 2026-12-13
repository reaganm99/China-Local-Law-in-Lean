import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第十三条（节选）　住房城乡建设主管部门会同文物行政主管部门组织开展历史建筑的普查工作并作初步评审。
会同机构与办理环节
-/
def check_cea88217bc4f_13 : Rule :=
  ⟨"住房城乡建设主管部门", "文物行政主管部门", "组织开展历史建筑的普查工作并作初步评审", false⟩
theorem rule_cea88217bc4f_13 (e : Evidence) :
    review check_cea88217bc4f_13 e = .matched ↔ confirmed check_cea88217bc4f_13 e :=
  matched_iff check_cea88217bc4f_13 e
example : tests check_cea88217bc4f_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
