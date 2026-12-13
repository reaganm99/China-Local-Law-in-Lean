import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十一条（节选）　市人民政府住房和城乡建设主管部门会同同级文物主管部门和城乡规划主管部门负责开展市辖区内历史建筑的普查工作。
会同机构与办理环节
-/
def check_08d775fd3901_11 : Rule :=
  ⟨"市人民政府住房和城乡建设主管部门", "同级文物主管部门和城乡规划主管部门", "负责开展市辖区内历史建筑的普查工作", false⟩
theorem rule_08d775fd3901_11 (e : Evidence) :
    review check_08d775fd3901_11 e = .matched ↔ confirmed check_08d775fd3901_11 e :=
  matched_iff check_08d775fd3901_11 e
example : tests check_08d775fd3901_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
