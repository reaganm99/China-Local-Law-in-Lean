import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十一条（节选）　市和县（市）自然资源主管部门会同同级城市绿化主管部门编制绿地系统规划，
会同机构与办理环节
-/
def check_a1efe5e31b9a_11 : Rule :=
  ⟨"市和县（市）自然资源主管部门", "同级城市绿化主管部门", "编制绿地系统规划", false⟩
theorem rule_a1efe5e31b9a_11 (e : Evidence) :
    review check_a1efe5e31b9a_11 e = .matched ↔ confirmed check_a1efe5e31b9a_11 e :=
  matched_iff check_a1efe5e31b9a_11 e
example : tests check_a1efe5e31b9a_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十四条（节选）　市和区、县（市）气象主管机构应当会同有关部门对气象灾害防御重点单位的防御准备工作进行指导和监督检查，
会同机构与办理环节
-/
def check_2fdd046dfc54_14 : Rule :=
  ⟨"市和区、县（市）气象主管机构应当", "有关部门", "对气象灾害防御重点单位的防御准备工作进行指导和监督检查", false⟩
theorem rule_2fdd046dfc54_14 (e : Evidence) :
    review check_2fdd046dfc54_14 e = .matched ↔ confirmed check_2fdd046dfc54_14 e :=
  matched_iff check_2fdd046dfc54_14 e
example : tests check_2fdd046dfc54_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
